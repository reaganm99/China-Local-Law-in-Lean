import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第二十一条（节选）　免费强制检定的工作计量器具范围，由省计量主管部门会同省财政、价格部门提出，
会同机构与办理环节
-/
def check_1bc26374fed5_21 : Rule :=
  ⟨"免费强制检定的工作计量器具范围，由省计量主管部门", "省财政、价格部门", "提出", false⟩
theorem rule_1bc26374fed5_21 (e : Evidence) :
    review check_1bc26374fed5_21 e = .matched ↔ confirmed check_1bc26374fed5_21 e :=
  matched_iff check_1bc26374fed5_21 e
example : tests check_1bc26374fed5_21 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
