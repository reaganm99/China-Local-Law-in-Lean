import Std

/- 《宁德市霍童溪流域保护条例》
宁德市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市霍童溪流域保护条例»

/- 原文
第十三条　严格防治工业、城镇生活、农业面源等环境污染。
向流域排放的工业废水不得低于《污水综合排放标准》一级标准和行业相关水污染物排放标准；向流域排放的城镇集中式生活污水不得低于国家或地方要求的排放标准。
-/

/- 向霍童溪流域排放工业废水。工业废水须同时达到综合一级标准和行业相关排放标准 -/
def industrialDischargeViolatesArticle
    (toBasin meetsGradeOne meetsIndustryStandard : Bool) : Bool :=
  toBasin && !(meetsGradeOne && meetsIndustryStandard)

theorem general_standard_alone_is_insufficient (meetsIndustryStandard : Bool)
    (hIndustry : meetsIndustryStandard = false) :
    industrialDischargeViolatesArticle true true meetsIndustryStandard = true := by
  simp [industrialDischargeViolatesArticle, hIndustry]

example : industrialDischargeViolatesArticle true true false = true := by decide
example : industrialDischargeViolatesArticle true true true = false := by decide
example : industrialDischargeViolatesArticle false false false = false := by decide

/- 原文
第十五条　流域内水电站应当按照生态环境保护要求，保障河流生态用水：
（一）在规定的时限内建成或者改造完成生态泄流设施；
（二）安装下泄流量在线监控装置并与生态环境主管部门监控平台联网；
（三）除特殊规定之外，每天二十四小时不间断放水，落实最小生态下泄流量。
流域内水电站已建成但无法落实生态下泄流量且只有单一发电功能的水电站，应当分批有序退出，具体办法由市人民政府制定。
-/

/- 霍童溪流域已建水电站分批退出。已建且无法落实生态下泄流量并且只有单一发电功能的流域水电站应分批有序退出 -/
def phasedExitRequired (inBasin built canProvideFlow generationOnly : Bool) : Bool :=
  inBasin && built && !canProvideFlow && generationOnly

theorem exit_requires_single_generation_function
    (inBasin built canProvideFlow generationOnly : Bool)
    (h : phasedExitRequired inBasin built canProvideFlow generationOnly = true) :
    generationOnly = true := by
  cases generationOnly <;> simp_all [phasedExitRequired]

example : phasedExitRequired true true false true = true := by decide
example : phasedExitRequired true true false false = false := by decide
example : phasedExitRequired true true true true = false := by decide

end LocalLaw.«福建省».«宁德市».«宁德市霍童溪流域保护条例»


/- 《宁德市霍童溪流域保护条例》
宁德市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市霍童溪流域保护条例».Extra10

/- 原文
第十条　市、相关县（区）人民政府每年向同级人民代表大会常务委员会报告流域保护工作情况。
-/

/- 全条。市和相关县（区）人民政府每年向同级人大常委会报告流域保护工作情况。 -/
inductive GovernmentLevel where
  | city
  | relevantCountyOrDistrict
  | other
  deriving DecidableEq

def AnnualReportCompliant (government committee : GovernmentLevel)
    (reportCount : Nat) (reportsBasinProtection : Bool) : Prop :=
  (government = .city ∨ government = .relevantCountyOrDistrict) ∧
  committee = government ∧ 1 ≤ reportCount ∧ reportsBasinProtection = true

theorem annualReportRequirements (government committee : GovernmentLevel)
    (reportCount : Nat) (reportsBasinProtection : Bool)
    (h : AnnualReportCompliant government committee reportCount reportsBasinProtection) :
    committee = government ∧ 1 ≤ reportCount ∧ reportsBasinProtection = true :=
  h.2

example : AnnualReportCompliant .relevantCountyOrDistrict .relevantCountyOrDistrict 1 true := by
  unfold AnnualReportCompliant
  decide

example : ¬ AnnualReportCompliant .relevantCountyOrDistrict .city 1 true := by
  unfold AnnualReportCompliant
  decide

example : ¬ AnnualReportCompliant .city .city 0 true := by
  unfold AnnualReportCompliant
  decide

/- 原文
第三十六条　本条例所称流域干流为：棠口溪、霍童溪；主要一级支流为：赤溪、北溪、吴松溪、三涧溪、西山溪、金造溪、后垄溪、梅溪、前溪、双溪、洋中溪、白玉溪、黛溪、金山溪、桃源溪等河流。
-/

/- 全条中的干流定义与具名主要一级支流。干流为棠口溪和霍童溪。主要一级支流名录含十五条具名河流，等字保留将其他河流纳入的可能。 -/
def IsMainStem (river : String) : Prop :=
  river = "棠口溪" ∨ river = "霍童溪"

def namedPrimaryTributaries : List String :=
  ["赤溪", "北溪", "吴松溪", "三涧溪", "西山溪", "金造溪", "后垄溪", "梅溪",
   "前溪", "双溪", "洋中溪", "白玉溪", "黛溪", "金山溪", "桃源溪"]

def IsMainPrimaryTributary (additional : String → Prop) (river : String) : Prop :=
  river ∈ namedPrimaryTributaries ∨ additional river

theorem namedTributaryIncluded (additional : String → Prop) (river : String)
    (h : river ∈ namedPrimaryTributaries) : IsMainPrimaryTributary additional river :=
  Or.inl h

example : IsMainStem "棠口溪" := by
  unfold IsMainStem
  decide

example : ¬ IsMainStem "白玉溪" := by
  unfold IsMainStem
  decide

example (additional : String → Prop) : IsMainPrimaryTributary additional "桃源溪" := by
  apply namedTributaryIncluded
  decide

example : ¬ ("霍童溪" ∈ namedPrimaryTributaries) := by decide

end LocalLaw.«福建省».«宁德市».«宁德市霍童溪流域保护条例».Extra10
