import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第四十九条（节选）　市、县（区）人民政府水行政主管部门会同生态环境和电力主管部门监督已建水电站限期完成最小下泄流量整改措施。
会同机构与办理环节
-/
def check_8eb83104e554_49 : Rule :=
  ⟨"市、县（区）人民政府水行政主管部门", "生态环境和电力主管部门", "监督已建水电站限期完成最小下泄流量整改措施", false⟩
theorem rule_8eb83104e554_49 (e : Evidence) :
    review check_8eb83104e554_49 e = .matched ↔ confirmed check_8eb83104e554_49 e :=
  matched_iff check_8eb83104e554_49 e
example : tests check_8eb83104e554_49 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
