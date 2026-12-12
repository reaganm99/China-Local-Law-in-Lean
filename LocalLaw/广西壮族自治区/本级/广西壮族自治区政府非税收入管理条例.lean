import Std

/- 《广西壮族自治区政府非税收入管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2012-03-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区政府非税收入管理条例»

/- 原文
第十八条　财政部门应当建立政府非税收入票据申领、使用、保管、缴销、审核等制度，保证政府非税收入票据安全和合法使用。
遗失政府非税收入票据的，应当自遗失之日起15日内书面报告原发放政府非税收入票据的财政部门，并登报公告作废。
-/

/- 遗失政府非税收入票据后的报告和公告。自遗失之日起15日内书面报告原发放票据的财政部门，并登报公告作废。日数以遗失日为第0日，公告条件单独记录。 -/
def lossNoticeCompliant (daysToReport : Nat)
    (written originalIssuer newspaperNotice : Bool) : Bool :=
  decide (daysToReport ≤ 15) && written && originalIssuer && newspaperNotice

theorem lateLossReportFails (daysToReport : Nat) (late : 15 < daysToReport) :
    lossNoticeCompliant daysToReport true true true = false := by
  simp [lossNoticeCompliant, Nat.not_le.mpr late]

example : lossNoticeCompliant 15 true true true = true := by decide
example : lossNoticeCompliant 16 true true true = false := by decide
example : lossNoticeCompliant 10 true false true = false := by decide
example : lossNoticeCompliant 10 true true false = false := by decide

/- 原文
第二十六条　违反本条例第十六条、第十九条规定的，由县级以上人民政府财政部门没收违法所得、作案工具及非法票据，对单位处五千元以上十万元以下的罚款；对直接负责的主管人员和其他责任人员处三千元以上五万元以下的罚款；属于国家公务员的，还应当依法给予行政处分；构成犯罪的，依法追究刑事责任。
-/

/- 违反第十六条或第十九条时的罚款幅度。按单位或责任人员分别检验罚款金额，区间包括上下限。金额单位取整元。 -/
def nonTaxFineInRange (violatesArt16 violatesArt19 isResponsiblePerson : Bool)
    (amountYuan : Nat) : Bool :=
  (violatesArt16 || violatesArt19) &&
    (if isResponsiblePerson then decide (3000 ≤ amountYuan ∧ amountYuan ≤ 50000)
     else decide (5000 ≤ amountYuan ∧ amountYuan ≤ 100000))

theorem unitFineWithinBounds (v16 v19 : Bool) (amount : Nat)
    (valid : nonTaxFineInRange v16 v19 false amount = true) :
    5000 ≤ amount ∧ amount ≤ 100000 := by
  simp [nonTaxFineInRange] at valid
  exact valid.2

example : nonTaxFineInRange true false false 100000 = true := by decide
example : nonTaxFineInRange false true true 50000 = true := by decide
example : nonTaxFineInRange false true true 50001 = false := by decide
example : nonTaxFineInRange false false false 5000 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区政府非税收入管理条例»
