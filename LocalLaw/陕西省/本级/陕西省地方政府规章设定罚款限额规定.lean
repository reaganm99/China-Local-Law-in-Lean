import Std

/- 《陕西省地方政府规章设定罚款限额规定》
陕西省人民代表大会常务委员会 · 索引公布日 2017-03-30，施行日 2017-03-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ffd5c7384
-/

namespace LocalLaw.«陕西省».«本级».«陕西省地方政府规章设定罚款限额规定»

/- 原文
第二条　地方政府规章依法设定罚款应当遵循过罚相当原则，根据违法行为的性质、社会危害程度等因素，确定合理的罚款额度。\
-/

/- 设定罚款时的比例及考量因素。设定罚款应当遵循过罚相当原则，确定额度时应当考量违法行为性质和社会危害程度等因素。本模型覆盖原则及明示的两项因素。 -/
def fineCriteriaMet (proportionate consideredNature consideredSocialHarm : Bool) : Bool :=
  proportionate && consideredNature && consideredSocialHarm

theorem omittingSocialHarmFailsFineCriteria (proportionate consideredNature : Bool) :
    fineCriteriaMet proportionate consideredNature false = false := by
  simp [fineCriteriaMet]

example : fineCriteriaMet true true true = true := by decide
example : fineCriteriaMet false true true = false := by decide
example : fineCriteriaMet true false true = false := by decide

/- 原文
第三条　地方政府规章可以在法律、行政法规或者地方性法规规定的给予作出处罚的行为、种类和幅度的范围内作出具体规定；尚未制定法律、行政法规或者地方性法规的，对违反行政管理秩序的行为，可以依法设定警告和一定数量罚款的行政处罚，设定罚款的限额为：\
（一）对公民设定的罚款不得超过一千元；但对涉及公共安全、生态环境保护、有限自然资源开发利用以及直接关系人身健康、生命财产安全方面的，可以设定不超过一万元的罚款。\
（二）对法人或者其他组织设定的罚款不得超过三万元；但对涉及公共安全、生态环境保护、有限自然资源开发利用以及直接关系人身健康、生命财产安全方面的，可以设定不超过十万元的罚款。
-/

/- 尚无相关上位规范时对普通及生态环境保护事项的罚款上限。在尚未制定相关法律、行政法规、地方性法规的前提下，普通事项与生态环境保护事项按受罚主体分别适用相应限额。普通事项指未涉及本条列举例外的事项。 -/
inductive FineSubject where
  | citizen
  | organization

inductive ModeledFineTopic where
  | ordinary
  | ecologicalProtection

def fineCeiling (subject : FineSubject) (topic : ModeledFineTopic) : Nat :=
  match subject, topic with
  | .citizen, .ordinary => 1000
  | .citizen, .ecologicalProtection => 10000
  | .organization, .ordinary => 30000
  | .organization, .ecologicalProtection => 100000

def withinFineCeiling (subject : FineSubject) (topic : ModeledFineTopic) (amount : Nat) : Bool :=
  decide (amount ≤ fineCeiling subject topic)

theorem ecologicalFineAtOrganizationLimit :
    withinFineCeiling .organization .ecologicalProtection 100000 = true ∧
      withinFineCeiling .citizen .ecologicalProtection 100000 = false := by decide

example : withinFineCeiling .citizen .ordinary 1000 = true := by decide
example : withinFineCeiling .citizen .ordinary 1001 = false := by decide
example : withinFineCeiling .organization .ordinary 30001 = false := by decide
example : withinFineCeiling .organization .ecologicalProtection 100001 = false := by decide

end LocalLaw.«陕西省».«本级».«陕西省地方政府规章设定罚款限额规定»
