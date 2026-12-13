import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第三十二条（节选）　自治区人民政府水行政主管部门应当会同自然资源等有关部门加强地下水动态监测，
会同机构与办理环节
-/
def check_6c459d7cdb52_32 : Rule :=
  ⟨"自治区人民政府水行政主管部门应当", "自然资源等有关部门", "加强地下水动态监测", false⟩
theorem rule_6c459d7cdb52_32 (e : Evidence) :
    review check_6c459d7cdb52_32 e = .matched ↔ confirmed check_6c459d7cdb52_32 e :=
  matched_iff check_6c459d7cdb52_32 e
example : tests check_6c459d7cdb52_32 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
