import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第七条（节选）　省人民政府生态环境主管部门会同农业农村、自然资源、住房城乡建设等有关部门建立土壤环境基础数据库，
会同机构与办理环节
-/
def check_3bab600ae07f_7 : Rule :=
  ⟨"省人民政府生态环境主管部门", "农业农村、自然资源、住房城乡建设等有关部门", "建立土壤环境基础数据库", false⟩
theorem rule_3bab600ae07f_7 (e : Evidence) :
    review check_3bab600ae07f_7 e = .matched ↔ confirmed check_3bab600ae07f_7 e :=
  matched_iff check_3bab600ae07f_7 e
example : tests check_3bab600ae07f_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三十一条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_b99f33e7e036_31 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_b99f33e7e036_31 (e : Evidence) :
    review check_b99f33e7e036_31 e = .matched ↔ confirmed check_b99f33e7e036_31 e :=
  matched_iff check_b99f33e7e036_31 e
example : tests check_b99f33e7e036_31 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第三十六条（节选）　有良好志愿服务记录的志愿者认定标准和认定办法，由省人民政府民政部门会同有关部门制定。
会同机构与办理环节
-/
def check_bc1e5508ad48_36 : Rule :=
  ⟨"有良好志愿服务记录的志愿者认定标准和认定办法，由省人民政府民政部门", "有关部门", "制定", false⟩
theorem rule_bc1e5508ad48_36 (e : Evidence) :
    review check_bc1e5508ad48_36 e = .matched ↔ confirmed check_bc1e5508ad48_36 e :=
  matched_iff check_bc1e5508ad48_36 e
example : tests check_bc1e5508ad48_36 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第二十五条（节选）　对已有的地下水取水工程，由县级以上人民政府水行政主管部门会同有关部门制定方案，
会同机构与办理环节
-/
def check_c2914e3a6f34_25 : Rule :=
  ⟨"对已有的地下水取水工程，由县级以上人民政府水行政主管部门", "有关部门", "制定方案", false⟩
theorem rule_c2914e3a6f34_25 (e : Evidence) :
    review check_c2914e3a6f34_25 e = .matched ↔ confirmed check_c2914e3a6f34_25 e :=
  matched_iff check_c2914e3a6f34_25 e
example : tests check_c2914e3a6f34_25 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
