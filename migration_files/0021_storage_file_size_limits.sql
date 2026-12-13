-- ZoeO Allure — Migration 21: storage bucket file size limits
-- All storage buckets previously had no server-side size limit — the 5MB cap
-- lived only in client-side JS (image-upload.ts), so it could be bypassed by
-- any direct API call. This enforces limits at the bucket level instead.
-- Image buckets are capped at 2MB (plenty for web-sized product/profile
-- photos); payment-proofs stays at 5MB since it also accepts PDF receipt
-- scans and isn't part of the public storefront's repeat-view egress.

update storage.buckets set file_size_limit = 2097152, allowed_mime_types = array['image/jpeg','image/png','image/webp','image/gif']
where id in ('journal-images','product-images','review-photos','service-images','team-photos','testimonial-photos');

update storage.buckets set file_size_limit = 5242880, allowed_mime_types = array['image/jpeg','image/png','image/webp','image/gif','application/pdf']
where id = 'payment-proofs';
