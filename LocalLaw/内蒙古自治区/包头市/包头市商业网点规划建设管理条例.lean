import Std

/- 《包头市商业网点规划建设管理条例》
包头市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d7a90f16a1
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市商业网点规划建设管理条例»

/- 原文
第八条　商业网点发展规划应当根据经济社会发展需要和城市区域、地段功能，确定网点布局、行业结构、配套设施和建设规模，逐步形成大中小型结合，高中低档并举，综合与专业配套，集中与分散协调发展的商业服务网络。
-/

/- 规划确定事项。依据经济社会发展需要和城市区域、地段功能，确定布局、行业结构、配套设施及规模 -/
def coversPlanningDeterminations (development localFunctions layout industries facilities scale : Bool) : Bool :=
  development && localFunctions && layout && industries && facilities && scale

theorem planningNeedsBothBases (development localFunctions : Bool) :
    coversPlanningDeterminations development localFunctions true true true true =
      (development && localFunctions) := by
  cases development <;> cases localFunctions <;> rfl

example : coversPlanningDeterminations true true true true true true = true := rfl
example : coversPlanningDeterminations true false true true true true = false := rfl

/- 原文
第十二条　商业中心、商业街区和大中型商业网点的设计要各具特色，体现行业特点和使用功能的要求。商业字号要运用蒙汉两种文字书写，符合规范要求。
-/

/- 商业字号书写。商业字号须以蒙汉两种文字书写并符合规范要求 -/
def meetsBusinessNameWritingRule (mongolian chinese standard : Bool) : Bool :=
  mongolian && chinese && standard

theorem bilingualNameStillNeedsStandards (standard : Bool) :
    meetsBusinessNameWritingRule true true standard = standard := by
  cases standard <;> rfl

example : meetsBusinessNameWritingRule true true true = true := rfl
example : meetsBusinessNameWritingRule true false true = false := rfl
example : meetsBusinessNameWritingRule true true false = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市商业网点规划建设管理条例»


/- 《包头市商业网点规划建设管理条例》
包头市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d7a90f16a1
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市商业网点规划建设管理条例».Extra9

/- 原文
第九条　商业网点发展规划的重点是城市商业中心、商业街区和大中型商业网点以及居民住宅小区配套商业网点。
-/

/- 商业网点发展规划的重点范围。商业中心街区、大中型网点及住宅区配套网点为规划重点 -/
def commercialPlanningFocus (commercialNetworkPlan urbanCenter commercialDistrict mediumLargeOutlet residentialSupportingOutlet : Bool) : Bool :=
  commercialNetworkPlan && (urbanCenter || commercialDistrict || mediumLargeOutlet || residentialSupportingOutlet)

theorem commercialPlanningFocusBoundary :
    commercialPlanningFocus true true true true true = true ∧ commercialPlanningFocus false true true true true = false := by decide

example : commercialPlanningFocus true true true true true = true := by decide
example : commercialPlanningFocus false true true true true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市商业网点规划建设管理条例».Extra9
