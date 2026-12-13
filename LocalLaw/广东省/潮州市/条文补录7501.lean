import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第五条（节选）　市、县（区）人民政府住房城乡建设主管部门会同文物主管部门负责全市历史文化名城、名镇、名村保护利用工作的指导、监督和管理，
会同机构与办理环节
-/
def check_c36883064121_5 : Rule :=
  ⟨"市、县（区）人民政府住房城乡建设主管部门", "文物主管部门", "负责全市历史文化名城、名镇、名村保护利用工作的指导、监督和管理", false⟩
theorem rule_c36883064121_5 (e : Evidence) :
    review check_c36883064121_5 e = .matched ↔ confirmed check_c36883064121_5 e :=
  matched_iff check_c36883064121_5 e
example : tests check_c36883064121_5 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
