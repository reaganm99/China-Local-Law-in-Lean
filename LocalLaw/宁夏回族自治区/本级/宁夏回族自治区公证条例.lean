import Std

/- 《宁夏回族自治区公证条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-09-24，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公证条例»

/- 原文
第二十六条　公证机构收到当事人提出的公证申请后，应当当场决定是否受理。当事人提交的证明材料不齐全或者不符合法定情形的，公证机构应当在三个工作日内一次性告知当事人需要补充的全部材料内容；逾期不告知的，自收到申请材料之日起即为受理。不予受理的，应当说明理由并书面告知当事人。
凡是能够通过有效证照证明或者部门间信息共享核验的证明材料，公证机构不得让当事人重复提供。
-/

/- 证明材料补正告知。材料不齐全或不符合法定情形时，三个工作日内未一次性告知全部需补充材料内容的，自收到申请材料之日起视为受理。 -/
def deemedAcceptedFromReceipt (complete conforms timelyFullNotice : Bool) : Bool :=
  (!complete || !conforms) && !timelyFullNotice

theorem completeMaterialsDoNotTriggerDeemedAcceptance (notice : Bool) :
    deemedAcceptedFromReceipt true true notice = false := rfl

example : deemedAcceptedFromReceipt true false false = true := by decide
example : deemedAcceptedFromReceipt false true true = false := by decide

/- 原文
第三十条　公证机构经审查，认为当事人提供的证明材料真实、合法、充分，申请公证的事项真实、合法的，应当自受理公证申请之日起十五个工作日内出具公证书。但是，因不可抗力、补充证明材料或者需要核实有关情况的，所需时间不计算在期限内，并应当及时告知当事人或者其代理人。
-/

/- 符合出证条件的公证申请。证明材料真实、合法且充分，公证事项真实、合法时，以自受理日起十五个工作日为出证期限，法定事由所需时间不计入。 -/
def issuanceRequired (evidenceTrue evidenceLawful sufficient matterTrue matterLawful : Bool) : Bool :=
  evidenceTrue && evidenceLawful && sufficient && matterTrue && matterLawful

def meetsIssuanceDeadline (elapsed excluded : Nat) : Prop :=
  elapsed - excluded ≤ 15

theorem issuanceAtAdjustedDeadline (excluded : Nat) :
    meetsIssuanceDeadline (excluded + 15) excluded := by
  unfold meetsIssuanceDeadline
  omega

example : issuanceRequired true true true true true = true ∧
    meetsIssuanceDeadline 19 4 := by
  unfold meetsIssuanceDeadline
  decide

example : issuanceRequired true true false true true = false ∧
    ¬ meetsIssuanceDeadline 20 4 := by
  unfold meetsIssuanceDeadline
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公证条例»
