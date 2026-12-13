import Std

/- 《白山市石人血泪山保护条例》
白山市人民代表大会常务委员会 · 索引公布日 2024-04-07，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
-/

namespace LocalLaw.«吉林省».«白山市».«白山市石人血泪山保护条例»

/- 原文
第十条　石人血泪山保护范围内不得进行与保护、管理和利用无关的建设工程或者爆破、钻探、挖掘等作业。保护性维修、恢复原有纪念性建筑以及因特殊情况需要进行的其他建设工程或者爆破、钻探、挖掘等作业的，应当依照相关法律法规以及有关规定报经批准。
-/

/- 保护性维修审批。保护范围内的保护性维修依法依规报经批准。 -/
def meetsConservationApprovalProcess (submittedUnderRules approved : Bool) : Bool :=
  submittedUnderRules && approved
theorem meetsConservationApprovalProcessCheck (approved : Bool) : meetsConservationApprovalProcess false approved = false := by rfl
example : meetsConservationApprovalProcess true true = true := by decide
example : meetsConservationApprovalProcess false false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市石人血泪山保护条例»
