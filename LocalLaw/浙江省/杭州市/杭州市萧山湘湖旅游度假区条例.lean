import Std

/- 《杭州市萧山湘湖旅游度假区条例》
杭州市人民代表大会常务委员会 · 索引公布日 2018-10-20，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市萧山湘湖旅游度假区条例»

/- 原文
第十条　湘湖度假区总体规划应当确定核心保护区、建设控制区和风貌协调区范围，限定土地利用强度和建设规模，协调湘湖度假区保护、建设与城乡发展、居民生活的关系。
度假区管委会应当根据经批准的湘湖度假区总体规划，在核心保护区、建设控制区边界设置界桩。
-/

/- 界桩设置。应根据经批准的总体规划在核心保护区和建设控制区边界设置界桩 -/
inductive ZoneBoundary where
  | coreProtection | constructionControl | characterCoordination

def markerRequiredByPlan (planApproved : Bool) (boundary : ZoneBoundary) : Bool :=
  planApproved && match boundary with
    | .coreProtection | .constructionControl => true
    | .characterCoordination => false

theorem approved_plan_boundary_markers :
    markerRequiredByPlan true .coreProtection = true ∧
    markerRequiredByPlan true .constructionControl = true := by decide

example : markerRequiredByPlan true .constructionControl = true := by decide
example : markerRequiredByPlan true .characterCoordination = false := by decide

/- 原文
第二十五条　在湘湖度假区内从事下列活动，应当依法申请许可，法律、法规另有规定的除外：
（一）设置城市雕塑；
（二）进行临时建设；
（三）设置大中型户外广告固定设施。
-/

/- 度假区内活动的许可申请。区内的城市雕塑、临时建设及大中型户外广告固定设施原则上应依法申请许可，法律法规另有规定的除外 -/
inductive ResortActivity where
  | urbanSculpture | temporaryConstruction | largeOrMediumFixedOutdoorAd | other

def applicationRequired (inResort statutoryException : Bool) (activity : ResortActivity) :
    Bool :=
  inResort && !statutoryException && match activity with
    | .urbanSculpture | .temporaryConstruction | .largeOrMediumFixedOutdoorAd => true
    | .other => false

theorem listed_activity_requires_application :
    applicationRequired true false .urbanSculpture = true ∧
    applicationRequired true false .temporaryConstruction = true ∧
    applicationRequired true false .largeOrMediumFixedOutdoorAd = true := by decide

example : applicationRequired true false .urbanSculpture = true := by decide
example : applicationRequired true true .temporaryConstruction = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市萧山湘湖旅游度假区条例»
