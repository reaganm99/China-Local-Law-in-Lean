import Std

/- 《深圳市安全管理条例》
深圳市人民代表大会常务委员会 · 索引公布日 2020-07-06，施行日 2020-07-06
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市安全管理条例»

/- 原文
第二十六条　矿山、交通运输、建筑施工、危险化学品等行业的生产经营单位应当按照国家和广东省规定的标准，提取安全费用，专户储存，专项用于安全生产。
-/

/- 重点行业安全费用管理。安全费用应按国家和广东省规定标准提取，专户储存并专项用于安全生产。 -/
def Article26Rule (extractedToStandard dedicatedAccount dedicatedUse : Bool) : Bool :=
  extractedToStandard && dedicatedAccount && dedicatedUse

theorem article26_required : Article26Rule true true true = true := rfl

example : Article26Rule true true true = true := rfl
example : Article26Rule true false true = false := rfl

/- 原文
第三十八条　文体娱乐场所禁止燃放烟花、爆竹，禁止使用火炮。但是经市人民政府批准的除外。
-/

/- 文体娱乐场所烟花爆竹行政例外。对文体娱乐场所燃放烟花爆竹，市人民政府批准构成本条例所列禁止的例外。 -/
def Article38Rule (entertainmentVenue municipalApproval : Bool) : Bool :=
  entertainmentVenue && municipalApproval

theorem article38_required : Article38Rule true true = true := rfl

example : Article38Rule true true = true := rfl
example : Article38Rule true false = false := rfl

/- 原文
第三十九条　举办焰火晚会以及其他大型烟花爆竹燃放活动，主办单位应当向市公安机关提出申请。
焰火晚会以及其他大型烟花爆竹燃放活动燃放作业单位和作业人员，应当按照焰火燃放安全规程和经许可的燃放作业方案进行燃放作业。
对危险等级较高的焰火晚会以及其他大型烟花爆竹燃放活动，公安机关应当加强监督检查。
-/

/- 大型燃放活动申请义务。举办焰火晚会或其他大型烟花爆竹燃放活动，由主办单位向市公安机关提出申请。 -/
def Article39Rule (organizer fireworksShow otherLargeEvent : Bool) : Bool :=
  organizer && (fireworksShow || otherLargeEvent)

theorem article39_required : Article39Rule true false true = true := rfl

example : Article39Rule true false true = true := rfl
example : Article39Rule false true true = false := rfl

end LocalLaw.«广东省».«深圳市».«深圳市安全管理条例»
