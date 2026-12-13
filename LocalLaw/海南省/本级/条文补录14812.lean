import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第十四条（节选）　省气象主管机构应当会同省农业农村、广播电视、信息产业等行政管理部门建立本省海域专业气象信息预报服务网络，
会同机构与办理环节
-/
def check_39ea35ecfdcb_14 : Rule :=
  ⟨"省气象主管机构应当", "省农业农村、广播电视、信息产业等行政管理部门", "建立本省海域专业气象信息预报服务网络", false⟩
theorem rule_39ea35ecfdcb_14 (e : Evidence) :
    review check_39ea35ecfdcb_14 e = .matched ↔ confirmed check_39ea35ecfdcb_14 e :=
  matched_iff check_39ea35ecfdcb_14 e
example : tests check_39ea35ecfdcb_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
