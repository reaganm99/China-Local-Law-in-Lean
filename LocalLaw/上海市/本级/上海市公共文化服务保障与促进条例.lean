import Std

/- 《上海市公共文化服务保障与促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-10-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
-/

namespace LocalLaw.«上海市».«上海市公共文化服务保障与促进条例»

/- 原文
第二十二条　公共文化设施管理单位应当建立服务信息公示制度，通过其网站或者服务场所等途径向社会公开服务项目、服务内容、开放时间等服务信息。
公共文化设施临时停止开放或者更改开放时间的，除突发原因外，应当提前七日向社会公告。
文化等有关主管部门应当汇集公共文化设施服务信息，纳入本市"一网通办"平台，为公众提供查询服务。
-/

/- 第二款，临时调整的公告。临时停止开放或者更改开放时间，除突发原因外，应提前七日向社会公告。 -/
def noticeRequirementMet (temporarilyClosed hoursChanged suddenReason : Bool)
    (daysOfPublicNotice : Nat) : Bool :=
  !(temporarilyClosed || hoursChanged) || suddenReason || decide (7 ≤ daysOfPublicNotice)

theorem six_days_insufficient :
    noticeRequirementMet true false false 6 = false := by decide

example : noticeRequirementMet false true false 7 = true := by decide
example : noticeRequirementMet false true false 6 = false := by decide
example : noticeRequirementMet true false true 0 = true := by decide

end LocalLaw.«上海市».«上海市公共文化服务保障与促进条例»


/- 《上海市公共文化服务保障与促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-10-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
-/

namespace LocalLaw.«上海市».«本级».«上海市公共文化服务保障与促进条例».Extra3

/- 原文
第三条　本市公共文化服务保障与促进工作，坚持社会主义先进文化前进方向，坚持以人民为中心的发展思想，按照"人民城市建设"的要求，以社会主义核心价值观为引领，遵循政府主导、社会参与，保障基本、优质均衡，开放共享、服务群众的原则，彰显海纳百川、追求卓越、开明睿智、大气谦和的城市精神。
-/

/- 公共服务原则。公共文化服务坚持政府主导和社会参与，保障基本均衡、开放共享并服务群众。 -/
def publicCulturePrinciples3 (publicCulturalServices governmentLeadership publicParticipation fundamentalsAndBalance openSharing publicService : Bool) : Bool := publicCulturalServices && governmentLeadership && publicParticipation && fundamentalsAndBalance && openSharing && publicService
theorem publicCulturePrinciples3Positive : publicCulturePrinciples3 true true true true true true = true := rfl
example : publicCulturePrinciples3 true true true true true true = true := rfl
example : publicCulturePrinciples3 true true true false true true = false := rfl

/- 原文
第三十八条　本市按照加快建设社会主义国际文化大都市的目标，坚持国家标准、突出上海特色，加强"上海文化"品牌建设，传承和发扬红色文化、海派文化、江南文化等特色文化，促进公共文化服务高质量发展。
-/

/- 全文。坚持国家标准、突出上海特色，推进品牌及各类地方文化传承与公共文化服务。 -/
def shanghaiCulturalService38 (nationalStandards shanghaiCharacteristics shanghaiCultureBrand revolutionaryCulture haipaiCulture jiangnanCulture : Bool) : Bool := nationalStandards && shanghaiCharacteristics && shanghaiCultureBrand && (revolutionaryCulture || haipaiCulture || jiangnanCulture)
theorem shanghaiCulturalService38Positive : shanghaiCulturalService38 true true true false false true = true := rfl
example : shanghaiCulturalService38 true true true false false true = true := rfl
example : shanghaiCulturalService38 true false true false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市公共文化服务保障与促进条例».Extra3
