import Std

/- 《海南省实施《中华人民共和国气象法》办法》
海南省人民代表大会常务委员会 · 索引公布日 2020-06-16，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
-/

namespace LocalLaw.«海南省».«本级».«海南省实施《中华人民共和国气象法》办法»

/- 原文
第七条　全省气象台站、大中型气象仪器设备的布局和建设应当符合全省气象建设规划，由省气象主管机构负责审查、监督和指导。\
鼓励国内外有关组织和个人通过捐赠或者技术转让以及其他方式参与本省气象事业建设。\
外国组织和个人在本省行政区域参与或者从事气象活动，必须经省气象主管机构审核后依法报请批准。\
-/

/- 第三款。外国组织和个人在海南参与或者从事气象活动，须先由省气象主管机构审核，再依法报请批准。 -/
def ForeignWeatherProcedure
    (foreignActor inHainan participates conducts reviewed applicationFiled : Bool) : Prop :=
  (foreignActor = true ∧ inHainan = true ∧
    (participates = true ∨ conducts = true)) →
  reviewed = true ∧ applicationFiled = true

theorem foreign_weather_requires_both_steps
    (participates conducts reviewed applicationFiled : Bool)
    (activity : participates = true ∨ conducts = true)
    (compliant : ForeignWeatherProcedure true true participates conducts reviewed applicationFiled) :
    reviewed = true ∧ applicationFiled = true :=
  compliant ⟨rfl, rfl, activity⟩

example : ForeignWeatherProcedure true true false true true true := by
  unfold ForeignWeatherProcedure
  decide

example : ¬ ForeignWeatherProcedure true true true false false true := by
  unfold ForeignWeatherProcedure
  decide

/- 原文
第十六条　广播电台、电视台、报纸、电信等媒体向社会传播气象预报和灾害性天气警报或者其他气象讯息，必须使用当地气象主管机构所属气象台站直接提供的适时气象信息，并标明发布时间和台站名称。\
播发单位利用气象主管机构所属气象台站发布的气象信息从事经营活动获得收益的，应当提取一部分用于发展气象事业。具体比例由气象预报制作单位与播发单位约定。\
-/

/- 第二款。播发单位利用所属台站发布的气象信息经营并获益时，应提取部分收益发展气象事业，具体比例由制作和播发单位约定。 -/
def WeatherRevenueRule
    (stationInfo commercialUse revenue allocatedForMeteorology ratioAgreed : Bool) : Prop :=
  (stationInfo = true ∧ commercialUse = true ∧ revenue = true) →
  allocatedForMeteorology = true ∧ ratioAgreed = true

theorem weather_revenue_requires_allocation_and_agreement
    (allocatedForMeteorology ratioAgreed : Bool)
    (compliant : WeatherRevenueRule true true true allocatedForMeteorology ratioAgreed) :
    allocatedForMeteorology = true ∧ ratioAgreed = true :=
  compliant ⟨rfl, rfl, rfl⟩

example : WeatherRevenueRule true true true true true := by
  unfold WeatherRevenueRule
  decide

example : ¬ WeatherRevenueRule true true true true false := by
  unfold WeatherRevenueRule
  decide

end LocalLaw.«海南省».«本级».«海南省实施《中华人民共和国气象法》办法»
