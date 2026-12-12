import Std

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会常务委员会立法听证条例»

/- 原文
第十一条　听证机构应当在举行立法听证会十五日前发布公告，公布立法听证会的时间、地点、听证内容及陈述人报名的条件、办法等。
立法听证会公告应当在自治区级新闻媒体及网站上刊播。
-/

/- 立法听证会公告。公告须至少提前十五日发布，载明听证时间、地点、内容及陈述人报名条件、办法，并在自治区级新闻媒体及网站刊播。 -/
def noticeComplies (daysBefore : Nat) (hasRequiredContents media website : Bool) : Bool :=
  decide (15 ≤ daysBefore) && hasRequiredContents && media && website

theorem short_notice_fails {daysBefore : Nat} (h : daysBefore < 15)
    (contents media website : Bool) :
    noticeComplies daysBefore contents media website = false := by
  simp [noticeComplies, Nat.not_le_of_lt h]

example : noticeComplies 15 true true true = true := by decide
example : noticeComplies 14 true true true = false := by decide
example : noticeComplies 15 true true false = false := by decide

/- 原文
第二十二条　立法听证会工作人员应当制作书面听证记录。听证记录由主持人、记录人签名并存档备查。
-/

/- 立法听证会书面记录。工作人员制作书面记录，由主持人和记录人签名并存档备查。 -/
def hearingRecordComplies (written chairSigned recorderSigned archived : Bool) : Bool :=
  written && chairSigned && recorderSigned && archived

theorem missing_recorder_signature_fails (written chairSigned archived : Bool) :
    hearingRecordComplies written chairSigned false archived = false := by
  simp [hearingRecordComplies]

example : hearingRecordComplies true true true true = true := by decide
example : hearingRecordComplies true true false true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会常务委员会立法听证条例»
