import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第十三条（节选）　住宅小区居家养老服务用房配置和管理具体办法由市民政部门会同相关部门制定。
会同机构与办理环节
-/
def check_85b183fcd6e9_13 : Rule :=
  ⟨"住宅小区居家养老服务用房配置和管理具体办法由市民政部门", "相关部门", "制定", false⟩
theorem rule_85b183fcd6e9_13 (e : Evidence) :
    review check_85b183fcd6e9_13 e = .matched ↔ confirmed check_85b183fcd6e9_13 e :=
  matched_iff check_85b183fcd6e9_13 e
example : tests check_85b183fcd6e9_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《舟山市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
原文节选
第二十九条（节选）　补贴和扶持的具体办法,由民政部门会同财政部门制定。
会同机构与办理环节
-/
def check_85b183fcd6e9_29 : Rule :=
  ⟨"补贴和扶持的具体办法,由民政部门", "财政部门", "制定", false⟩
theorem rule_85b183fcd6e9_29 (e : Evidence) :
    review check_85b183fcd6e9_29 e = .matched ↔ confirmed check_85b183fcd6e9_29 e :=
  matched_iff check_85b183fcd6e9_29 e
example : tests check_85b183fcd6e9_29 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
