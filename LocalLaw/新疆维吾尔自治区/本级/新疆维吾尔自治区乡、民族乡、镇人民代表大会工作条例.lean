import Std

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2020-10-28，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例»

/- 原文
第十四条　乡、民族乡、镇人民代表大会会议举行前，主席团应当安排代表开展调研、视察，听取选民意见，起草议案、建议、批评和意见，做好会前审议准备工作。
乡、民族乡、镇人民代表大会会议举行十五日前，由主席团将会议日期和建议议程通知代表，并至少提前一天将会议文件送达代表。
临时召集的乡、民族乡、镇人民代表大会会议不适用前款的规定。
-/

/- 第二、三款的会前通知和文件送达。常规会议须提前至少十五日通知代表会议日期和建议议程，并提前至少一日送达会议文件。临时召集的会议豁免这两项时限。 -/
def advanceDeadlinesMet (temporary : Bool)
    (noticeLeadDays documentLeadDays : Nat) : Prop :=
  temporary = true ∨ (15 ≤ noticeLeadDays ∧ 1 ≤ documentLeadDays)

theorem temporaryMeetingExemptFromAdvanceDeadlines (noticeLeadDays documentLeadDays : Nat) :
    advanceDeadlinesMet true noticeLeadDays documentLeadDays := by
  exact Or.inl rfl

example : advanceDeadlinesMet false 15 1 := by
  unfold advanceDeadlinesMet
  decide

example : ¬ advanceDeadlinesMet false 15 0 := by
  unfold advanceDeadlinesMet
  decide

/- 原文
第二十二条　乡、民族乡、镇人民代表大会代表向本级人民代表大会提出的对各方面工作的建议、批评和意见，由主席团交本级人民政府和有关单位、组织研究办理并在三个月内答复代表；确需延长办理期限的，不得超过六个月。对代表反映比较集中或者涉及人民群众切身利益的，应当由主席团确定为重点办理的代表建议、批评和意见。
-/

/- 代表建议、批评和意见办理答复期限。一般三个月内答复代表，确需延长时以六个月为上限。 -/
def responseTimely (extensionNecessary : Bool) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ (if extensionNecessary then 6 else 3)

theorem responseDeadlineNeverExceedsSixMonths (extensionNecessary : Bool)
    (elapsedMonths : Nat) (h : responseTimely extensionNecessary elapsedMonths) :
    elapsedMonths ≤ 6 := by
  cases extensionNecessary
  · have ordinary : elapsedMonths ≤ 3 := h
    exact Nat.le_trans ordinary (by decide)
  · exact h

example : responseTimely true 6 := by
  unfold responseTimely
  decide

example : ¬ responseTimely false 4 := by
  unfold responseTimely
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例»
