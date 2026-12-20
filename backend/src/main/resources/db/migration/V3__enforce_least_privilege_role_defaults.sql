DELETE FROM role_permissions rp
USING roles r, permissions p
WHERE rp.role_id = r.id
  AND rp.permission_id = p.id
  AND r.code = 'RESEARCHER'
  AND p.code IN (
      'saved-location:manage:self',
      'search-history:manage:self',
      'feedback:create',
      'evacuation-plan:calculate');
