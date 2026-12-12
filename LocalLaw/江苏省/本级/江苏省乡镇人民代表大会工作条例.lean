import Std

/- 《江苏省乡镇人民代表大会工作条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-07-29
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
-/

namespace LocalLaw.«江苏省».«本级».«江苏省乡镇人民代表大会工作条例»

/- 原文
第十七条　乡镇人民代表大会举行会议时，主席团或者五分之一以上代表联名，可以提出对本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的罢免案。罢免案应当写明罢免理由。
罢免案由主席团交大会审议后，提请大会全体会议表决。
-/

/- 会议期间罢免案的提案主体和理由。主席团提出或至少五分之一代表联名，且罢免案写明理由。 -/
def recallProposal (presidium : Bool) (joint total : Nat) (reasons : Bool) : Bool :=
  (presidium || decide (total ≤ 5 * joint)) && reasons

theorem recall_requires_reasons (presidium : Bool) (joint total : Nat) :
    recallProposal presidium joint total false = false := by
  simp [recallProposal]

example : recallProposal false 10 50 true = true := by decide
example : recallProposal false 9 50 true = false := by decide
example : recallProposal true 0 50 false = false := by decide

/- 原文
第二十条　乡镇人民代表大会举行会议时，代表十人以上联名可以书面提出对本级人民政府的质询案。质询案应当写明质询对象、质询的问题和内容。
质询案由主席团决定交由受质询机关在主席团会议、大会全体会议上口头答复，或者由受质询机关书面答复。
-/

/- 会议期间对本级政府提出书面质询案。至少十名代表联名并以书面提出，载明对象、问题和内容。 -/
def inquiryProposal (joint : Nat) (written target question content : Bool) : Bool :=
  decide (10 ≤ joint) && written && target && question && content

theorem inquiry_fails_below_ten (joint : Nat) (written target question content : Bool)
    (h : joint < 10) : inquiryProposal joint written target question content = false := by
  simp [inquiryProposal, Nat.not_le.mpr h]

example : inquiryProposal 10 true true true true = true := by decide
example : inquiryProposal 10 true true true false = false := by decide
example : inquiryProposal 9 true true true true = false := by decide

/- 原文
第二十四条　在乡镇人民代表大会闭会期间，主席团会议一般每三个月召开一次，根据实际情况可以临时召开。
主席团会议有三分之二以上的主席团成员出席，始得举行。
主席团会议由乡镇人民代表大会主席主持；主席因故不能主持会议时，由其委托的副主席或者其他主席团成员主持。
主席团举行会议时，可以根据会议内容，通知乡镇人民政府和有关单位负责人列席会议，可以邀请乡镇人民代表大会代表列席会议。
-/

/- 主席团会议出席门槛。出席成员人数至少为主席团成员总数的三分之二。 -/
def presidiumQuorum (attending total : Nat) : Bool :=
  decide (2 * total ≤ 3 * attending)

theorem quorum_at_boundary (attending total : Nat) (h : 2 * total = 3 * attending) :
    presidiumQuorum attending total = true := by
  simp [presidiumQuorum, h]

example : presidiumQuorum 6 9 = true := by decide
example : presidiumQuorum 6 10 = false := by decide
example : presidiumQuorum 7 10 = true := by decide

end LocalLaw.«江苏省».«本级».«江苏省乡镇人民代表大会工作条例»
