import Std

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国工会法》办法»

/- 原文
第十条　基层工会、地方各级总工会、地方产业工会组织的建立，必须报上一级工会批准。
对未建立工会的单位，上级工会可以指导和帮助建立工会，任何组织和个人不得阻挠。未依照《中华人民共和国工会法》组建的任何组织或者未取得工会授权的个人，不得以工会名义开展活动，不得代替工会行使职权。
-/

/- 基层工会、地方各级总工会与地方产业工会组织的建立。三类组织建立均须报上一级工会批准。 -/
inductive UnionKind where
  | grassroots | localFederation | localIndustry | other

def hasRequiredHigherApproval (kind : UnionKind) (approved : Bool) : Bool :=
  match kind with
  | .grassroots | .localFederation | .localIndustry => approved
  | .other => true

theorem formation_requires_higher_union_approval (approved : Bool) :
    hasRequiredHigherApproval .grassroots approved = approved ∧
    hasRequiredHigherApproval .localFederation approved = approved ∧
    hasRequiredHigherApproval .localIndustry approved = approved :=
  ⟨rfl, rfl, rfl⟩

example : hasRequiredHigherApproval .grassroots true = true := rfl
example : hasRequiredHigherApproval .localIndustry false = false := rfl

/- 原文
第十七条　基层工会专职主席、副主席或者委员，自任职之日起，其劳动合同期限自动延长，延长期限相当于其任职期间；任职期满后，原劳动合同剩余期限继续履行，用人单位应当为其安排相应的工作。
非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的，劳动合同期限自动延长至任职期满。但是，任职期间个人严重过失或者达到法定退休年龄的除外。
-/

/- 基层工会非专职主席、副主席或者委员的合同延长。未履行合同期限短于任期且任职期间没有个人严重过失、未达到法定退休年龄时，合同自动延长至任职期满。 -/
def extendsThroughTerm (remaining term : Nat) (seriousFault retirementAge : Bool) : Bool :=
  decide (remaining < term) && !seriousFault && !retirementAge

theorem serious_fault_excludes_extension (remaining term : Nat) (retirementAge : Bool) :
    extendsThroughTerm remaining term true retirementAge = false := by
  simp [extendsThroughTerm]

example : extendsThroughTerm 2 3 false false = true := by decide
example : extendsThroughTerm 2 3 false true = false := by decide
example : extendsThroughTerm 3 3 false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国工会法》办法»
