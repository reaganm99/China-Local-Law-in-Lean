import Std

/- 《防城港市京族文化保护条例》
防城港市人民代表大会常务委员会 · 索引公布日 2026-06-11，施行日 2026-08-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«防城港市京族文化保护条例»

/- 原文
第三条　本条例所保护的京族文化，是指由京族人民世代相传的以物质文化遗产和非物质文化遗产表现的优秀传统文化，是中华文化的组成部分。
-/

/- 京族文化的范围。保护对象具有京族人民世代相传、优秀传统文化属性，以物质或非物质文化遗产表现 -/
def protectedJingCulture (transmitted traditionalExcellence tangible intangible : Bool) : Bool :=
  transmitted && traditionalExcellence && (tangible || intangible)

theorem intangibleHeritageSuffices (tangible : Bool) :
    protectedJingCulture true true tangible true = true := by
  simp [protectedJingCulture]

example : protectedJingCulture true true true false = true := by decide
example : protectedJingCulture false true false true = false := by decide

/- 原文
第十条　市、东兴市人民政府文化主管部门应当建立健全京族文化信息共享机制，除依法应当保密的信息外，京族文化档案以及相关信息应当予以公开。
-/

/- 京族文化档案及相关信息公开。京族文化档案或者相关信息应予公开，依法应当保密的除外 -/
def mustPublishJingInformation (archive related legallyConfidential : Bool) : Bool :=
  (archive || related) && !legallyConfidential

theorem confidentialInformationExempt (archive related : Bool) :
    mustPublishJingInformation archive related true = false := by
  simp [mustPublishJingInformation]

example : mustPublishJingInformation false true false = true := by decide
example : mustPublishJingInformation true false true = false := by decide

/- 原文
第十四条　对具有生产性质和社会需求的京族传统技艺、传统医药药物炮制技艺等非物质文化遗产代表性项目，实行生产性保护。
文化主管部门应当会同有关部门采取协助宣传、展示、推介产品等措施，将京族传统文化资源转化为文化产品。
-/

/- 传统技艺类代表性项目的生产性保护。普通传统技艺类非遗代表性项目具有生产性质且有社会需求时实行生产性保护 -/
def productiveSafeguardingForCraft (representative productive socialDemand : Bool) : Bool :=
  representative && productive && socialDemand

theorem productiveSafeguardingRequiresDemand (representative productive : Bool) :
    productiveSafeguardingForCraft representative productive false = false := by
  simp [productiveSafeguardingForCraft]

example : productiveSafeguardingForCraft true true true = true := by decide
example : productiveSafeguardingForCraft false true true = false := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«防城港市京族文化保护条例»
