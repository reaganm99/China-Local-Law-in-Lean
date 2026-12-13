import Std

/- 《大连市城镇燃气管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2023-10-09，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市城镇燃气管理条例»

/- 原文
第二条　本市城镇范围内燃气的规划建设与设施保护、经营与服务、使用、安全事故预防与处置及其相关管理活动，适用本条例。
本条例所称燃气，是指作为燃料使用并符合国家标准的气体燃料，包括天然气和液化石油气等。
天然气、液化石油气的生产和进口，本市天然气门站以外的天然气管道输送，燃气作为工业生产原料的使用，以及沼气、秸秆气的生产和使用，不适用本条例。
-/

/- 第一款及第三款中经营服务与工业原料用途的边界。城镇范围内的燃气经营服务属于条文列举活动，燃气作为工业生产原料的使用被排除 -/
def passesSelectedGasScope (inCityUrbanArea serviceActivity industrialFeedstockUse : Bool) :
    Bool :=
  inCityUrbanArea && serviceActivity && !industrialFeedstockUse

theorem urbanGasServiceScope (inCityUrbanArea serviceActivity : Bool) :
    passesSelectedGasScope inCityUrbanArea serviceActivity false =
      (inCityUrbanArea && serviceActivity) := by
  simp [passesSelectedGasScope]

example : passesSelectedGasScope true true false = true := rfl
example : passesSelectedGasScope true true true = false := rfl

/- 原文
第十九条　管道和瓶装燃气经营者应当按照法律法规和国家有关标准、规范，向燃气用户提供服务，并遵守下列规定：
（一）在服务营业场所公示服务项目、业务流程、服务承诺时限、收费标准、二十四小时报修投诉电话等内容；
（二）对燃气用户申请用气、增加用气量、暂停用气、终止用气、安装、改装燃气设施等服务事项，应当按公开承诺的时限完成；
（三）畅通燃气用户咨询、投诉服务渠道，全天二十四小时受理燃气用户燃气故障报修，并按照其承诺的时限或者与燃气用户约定的时间派人到现场维修；对燃气泄漏的报修，应当先行告知燃气用户需采取的应急措施，并同时派人到现场抢修；
（四）建立入户安全检查工作制度并组织实施；
（五）上门服务人员应着工装，并出示有效工作证件。
-/

/- 第一项明确列举的营业场所公示内容。公示内容包括服务项目、业务流程、服务承诺时限、收费标准和二十四小时报修投诉电话 -/
def listedGasServiceDisclosures
    (services procedures deadlines charges roundTheClockPhone : Bool) : Bool :=
  services && procedures && deadlines && charges && roundTheClockPhone

theorem gasServiceDisclosureListedItems :
    listedGasServiceDisclosures true true true true true = true := rfl

example : listedGasServiceDisclosures true true true true false = false := rfl
example : listedGasServiceDisclosures true true true true true = true := rfl

end LocalLaw.«辽宁省».«大连市».«大连市城镇燃气管理条例»
