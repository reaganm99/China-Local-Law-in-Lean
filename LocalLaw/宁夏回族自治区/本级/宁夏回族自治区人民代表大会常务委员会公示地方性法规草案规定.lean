import Std

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定»

/- 原文
第三条　列入自治区人大常委会会议议程的地方性法规草案中涉及下列内容，应当将法规草案及其起草、修改的说明等向社会公示，征求意见，但是经自治区人大常委会主任会议决定不公示的除外：
（一）涉及全区经济、社会发展重大问题的；
（二） 对公民、法人或者其他组织权利、义务有重大影响的；
（三）设置行政许可事项或者行政收费项目的；
（四）设置行政处罚或者行政强制措施较多的；
（五）其他需要广泛听取意见、搜集信息的。
-/

/- 列入会议议程的地方性法规草案的公示条件。五类事项满足其一时原则上应公示征求意见，主任会议决定不公示的除外 -/
def publicationRequired (onAgenda majorDevelopment majorRights licensingOrFees
    manySanctionsOrMeasures broadInput withholdingDecision : Bool) : Bool :=
  onAgenda && (majorDevelopment || majorRights || licensingOrFees ||
    manySanctionsOrMeasures || broadInput) && !withholdingDecision

theorem withholdingDecisionPreventsDuty (a b c d e f : Bool) :
    publicationRequired a b c d e f true = false := by
  simp [publicationRequired]

example : publicationRequired true false false true false false false = true := by decide
example : publicationRequired true false false true false false true = false := by decide
example : publicationRequired false false false true false false false = false := by decide

/- 原文
第七条　公示地方性法规草案的载体主要是《宁夏日报》等新闻媒体或者宁夏人大常委会网站。
新闻单位或者宁夏人大常委会网站应当自收到地方性法规草案文本之日起五日内免费刊登、发表。
-/

/- 新闻单位或自治区人大常委会网站收到草案文本后的刊发义务。按自收文之日起的期限日数检查是否在五日内免费刊发 -/
def timelyFreePublication (dayFromReceipt : Nat) (published freeOfCharge : Bool) : Bool :=
  decide (dayFromReceipt ≤ 5) && published && freeOfCharge

theorem publicationAfterDeadlineFails (day : Nat) (published freeOfCharge : Bool)
    (late : 5 < day) : timelyFreePublication day published freeOfCharge = false := by
  simp [timelyFreePublication, Nat.not_le.mpr late]

example : timelyFreePublication 5 true true = true := by decide
example : timelyFreePublication 6 true true = false := by decide
example : timelyFreePublication 5 true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定»
