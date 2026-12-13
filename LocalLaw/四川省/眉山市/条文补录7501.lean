import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第五十三条（节选）　市、县人民政府城乡规划主管部门和镇、乡人民政府会同相关行政管理部门建立建设行为诚信档案制度。
会同机构与办理环节
-/
def check_adfa622165bf_53 : Rule :=
  ⟨"市、县人民政府城乡规划主管部门和镇、乡人民政府", "相关行政管理部门", "建立建设行为诚信档案制度", false⟩
theorem rule_adfa622165bf_53 (e : Evidence) :
    review check_adfa622165bf_53 e = .matched ↔ confirmed check_adfa622165bf_53 e :=
  matched_iff check_adfa622165bf_53 e
example : tests check_adfa622165bf_53 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
