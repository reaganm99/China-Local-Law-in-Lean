import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《长春市人民代表大会专门委员会工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188244188375e50
原文节选
第十七条（节选）　法制委员会负责对向市人民代表大会或者常务委员会提出的法规案进行统一审议，
分工和事项分别核对
-/
def check_0aaffe2a5415_17 : Rule :=
  ⟨"法制委员会", "", .responsible, none, "对向市人民代表大会或者常务委员会提出的法规案进行统一审议"⟩
theorem rule_0aaffe2a5415_17 (e : Evidence) :
    review check_0aaffe2a5415_17 e = .matched ↔ confirmed check_0aaffe2a5415_17 e :=
  matched_iff check_0aaffe2a5415_17 e
example : tests check_0aaffe2a5415_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第八条（节选）　市人民政府主管企业负担监督管理工作的部门组织制定涉企收费目录清单，
分工和事项分别核对
-/
def check_b9d7096a1780_8 : Rule :=
  ⟨"市人民政府", "", .inCharge, none, "企业负担监督管理工作的部门组织制定涉企收费目录清单"⟩
theorem rule_b9d7096a1780_8 (e : Evidence) :
    review check_b9d7096a1780_8 e = .matched ↔ confirmed check_b9d7096a1780_8 e :=
  matched_iff check_b9d7096a1780_8 e
example : tests check_b9d7096a1780_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文节选
第三条（节选）　市水行政主管部门负责全市节约用水工作，
分工和明示地域核对
-/
def check_3cc866b87cd9_3 : Rule :=
  ⟨"市水行政主管部门", "", .responsible, (some "全市"), "节约用水工作"⟩
theorem rule_3cc866b87cd9_3 (e : Evidence) :
    review check_3cc866b87cd9_3 e = .matched ↔ confirmed check_3cc866b87cd9_3 e :=
  matched_iff check_3cc866b87cd9_3 e
example : tests check_3cc866b87cd9_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
