import Std

/- 《茂名市城市市容和环境卫生管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市城市市容和环境卫生管理条例»

/- 原文
第六条　本条例规定的行政处罚以及相关的行政强制措施，除本条例有特别规定的外，依法由城市管理和综合执法部门实施。
-/

/- 处罚及相关强制措施的默认实施机关。本条例未作特别规定时，由城市管理和综合执法部门依法实施。 -/
def usesDefaultCityEnforcement (withinProvision specialProvision : Bool) : Bool :=
  withinProvision && !specialProvision
theorem specialRuleDisplacesDefault : usesDefaultCityEnforcement true true = false := rfl
example : usesDefaultCityEnforcement true false = true := rfl
example : usesDefaultCityEnforcement false false = false := rfl

/- 原文
第十五条　责任人应当履行如下义务：
（一）保持责任区市容整洁，无乱设摊、乱丢吐、乱张贴、乱涂画、乱开挖、乱堆放、乱拉挂、乱晒晾、乱搭建、违法设置广告、出店经营、店外作业等行为；
（二）保持责任区环境卫生整洁，按要求规范垃圾收集和投倒，无暴露垃圾、粪便、污水、污迹、渣土，无鼠蝇蚊蟑等病媒生物孳生地，无违法饲养畜禽；
（三）按规定设置环境卫生设施，并保持其整洁、完好。
责任人在其责任区内的市容和环境卫生职责，可以自行履行，也可以委托其他服务单位履行。
责任人对责任区内违反市容和环境卫生管理规定的行为，有权予以制止，并可以向市容和环境卫生主管部门投诉或者举报。
-/

/- 责任区义务的履行方式。责任人可以自行履行或委托其他服务单位履行。 -/
inductive PerformanceMode | self | serviceProvider | noPerformance
def listedPerformanceMode : PerformanceMode → Bool
  | .self | .serviceProvider => true
  | .noPerformance => false
theorem serviceProviderDelegationAllowed : listedPerformanceMode .serviceProvider = true := rfl
example : listedPerformanceMode .self = true := rfl
example : listedPerformanceMode .noPerformance = false := rfl

/- 原文
第三十五条　餐饮经营者应当规范经营，服从市容和环境卫生主管部门管理，噪声、油烟、污水排放应当符合要求，不得影响市容和环境卫生。
-/

/- 三类排放合规与市容环境卫生影响。餐饮经营中噪声、油烟、污水排放应符合要求，并不得影响市容环境卫生。 -/
def restaurantEmissionsCompliant (noise fumes sewage impactsSanitation : Bool) : Bool :=
  noise && fumes && sewage && !impactsSanitation
theorem cookingFumesComplianceRequired : restaurantEmissionsCompliant true false true false = false := rfl
example : restaurantEmissionsCompliant true true true false = true := rfl
example : restaurantEmissionsCompliant true true true true = false := rfl

end LocalLaw.«广东省».«茂名市».«茂名市城市市容和环境卫生管理条例»
