import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第二十三条（节选）　各级人民政府授予个体工商户和私营企业先进单位及从业人员劳动模范、先进个人等称号的,由工商行政管理部门会同有关部门初审后,报同级人民政府批准。
会同机构与办理环节
-/
def check_f5bed2c6b44f_23 : Rule :=
  ⟨"各级人民政府授予个体工商户和私营企业先进单位及从业人员劳动模范、先进个人等称号的,由工商行政管理部门", "有关部门初审后,报同级人民政府", "批准", false⟩
theorem rule_f5bed2c6b44f_23 (e : Evidence) :
    review check_f5bed2c6b44f_23 e = .matched ↔ confirmed check_f5bed2c6b44f_23 e :=
  matched_iff check_f5bed2c6b44f_23 e
example : tests check_f5bed2c6b44f_23 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
