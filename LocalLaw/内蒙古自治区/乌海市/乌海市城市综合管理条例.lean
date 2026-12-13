import Std

/- 《乌海市城市综合管理条例》
乌海市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2024-12-10
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市城市综合管理条例»

/- 原文
第二十六条　对影响沿街秩序的乞讨、占卜、游医等人员，民政、公安、卫生健康等部门应当按照各自职责做好管理工作。
临时摆摊设点、流动商贩、临时务工人员应当在规定的区域、时段内开展经营活动，不得损坏公共设施，保持环境整洁。
-/

/- 临时摆摊设点、流动商贩、临时务工人员的经营活动。经营须符合规定区域和时段，且须维持公共设施及环境。 -/
def compliantTemporaryTrade (inArea inHours damagesFacilities keepsClean : Bool) : Bool :=
  inArea && inHours && !damagesFacilities && keepsClean

theorem compliantTemporaryTrade_hasAreaAndTime {a h d c : Bool}
    (complies : compliantTemporaryTrade a h d c = true) :
    a = true ∧ h = true ∧ d = false ∧ c = true := by
  cases a <;> cases h <;> cases d <;> cases c <;> simp_all [compliantTemporaryTrade]

example : compliantTemporaryTrade true true false true = true := by decide
example : compliantTemporaryTrade true false false true = false := by decide
example : compliantTemporaryTrade true true true true = false := by decide

/- 原文
第三十二条　市人民政府住房和城乡建设部门、各区城市管理综合执法部门与相关行政管理部门应当相互配合、相互监督，对不履行法定职责或者协助义务的行为提出书面行政建议，或者提请同级人民政府予以纠正。
-/

/- 相关部门对不履行法定职责或协助义务的行为。出现任一履职缺失时，书面行政建议和提请同级人民政府纠正为两条可选途径。 -/
def supervisionResponse (failsDuty failsCooperation writtenAdvice sameLevelReferral : Bool) : Bool :=
  !(failsDuty || failsCooperation) || writtenAdvice || sameLevelReferral

theorem supervisionResponse_withoutWrittenAdvice {d c r : Bool}
    (failure : (d || c) = true)
    (complies : supervisionResponse d c false r = true) : r = true := by
  simpa [supervisionResponse, failure] using complies

example : supervisionResponse false true true false = true := by decide
example : supervisionResponse true false false false = false := by decide
example : supervisionResponse true true false true = true := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市城市综合管理条例»


/- 《乌海市城市综合管理条例》
乌海市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2024-12-10
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«乌海市城市综合管理条例».Extra3

/- 原文
第三条　本条例所规范的城市综合管理的范围是：市政公用设施运行、市容环境卫生管理、园林绿化管理等方面的全部工作；市、区人民政府依法确定的与城市管理密切相关、需要纳入统一管理的公共空间秩序管理、违法建设治理、环境保护管理、交通管理、应急管理等方面的部分工作。
-/

/- 城市综合管理的范围。市政公用设施运行、市容环卫和园林绿化全量纳入。条例所列密切相关领域中的部分工作，由市、区政府依法确定并根据统一管理需要纳入。 -/
inductive WorkArea where
  | utility | sanitation | greenery | related
  deriving DecidableEq

def withinScope (area : WorkArea) (lawfullyDesignated needsUnifiedManagement : Bool) : Bool :=
  match area with
  | .utility | .sanitation | .greenery => true
  | .related => lawfullyDesignated && needsUnifiedManagement

theorem utilityWorkCovered (designated needed : Bool) :
    withinScope .utility designated needed = true := rfl

example : withinScope .greenery false false = true := rfl
example : withinScope .related true false = false := rfl

end LocalLaw.«内蒙古自治区».«乌海市».«乌海市城市综合管理条例».Extra3
