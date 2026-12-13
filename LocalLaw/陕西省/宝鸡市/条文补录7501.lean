import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第十六条（节选）　保护名录经市水行政主管部门会同相关部门拟定和调整，
会同机构与办理环节
-/
def check_5fac70c1f092_16 : Rule :=
  ⟨"保护名录经市水行政主管部门", "相关部门", "拟定和调整", false⟩
theorem rule_5fac70c1f092_16 (e : Evidence) :
    review check_5fac70c1f092_16 e = .matched ↔ confirmed check_5fac70c1f092_16 e :=
  matched_iff check_5fac70c1f092_16 e
example : tests check_5fac70c1f092_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
