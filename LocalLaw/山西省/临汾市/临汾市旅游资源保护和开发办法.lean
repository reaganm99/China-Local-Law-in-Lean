import Std

/- 《临汾市旅游资源保护和开发办法》
临汾市人民代表大会常务委员会 · 索引公布日 2017-12-14，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市旅游资源保护和开发办法»

/- 原文
第三条　保护和开发旅游资源应当坚持科学规划、保护优先、合理开发，坚持生态效益、社会效益和经济效益相统一。
-/

/- 旅游资源保护和开发的原则。以六项条件描述条文要求，三个效益以是否实现统一整体表示。 -/
def TourismPrinciples (scientificPlanning protectionFirst reasonableDevelopment
    unifiedBenefits : Bool) : Prop :=
  scientificPlanning = true ∧ protectionFirst = true ∧
    reasonableDevelopment = true ∧ unifiedBenefits = true

theorem tourismPrinciplesRequireAll (planning protection development benefits : Bool)
    (h : TourismPrinciples planning protection development benefits) :
    protection = true ∧ benefits = true :=
  ⟨h.2.1, h.2.2.2⟩

example : TourismPrinciples true true true true := by unfold TourismPrinciples; decide
example : ¬ TourismPrinciples true false true true := by unfold TourismPrinciples; decide

/- 原文
第二十三条　已开放并收费的旅游景区（点），每年应当提取一定比例的门票收入，用于景区（点）的旅游资源保护和开发。
-/

/- 已开放且收费的旅游景区（点）的年度门票收入。同时开放且收费时须每年提取部分门票收入用于本景区（点）的旅游资源保护和开发。模型记录该年度是否已按指定用途提取。 -/
def AnnualTicketRevenueRule (isOpen chargesAdmission allocatedForSiteResources : Bool) :
    Prop :=
  (isOpen = true ∧ chargesAdmission = true) → allocatedForSiteResources = true

theorem openChargingSiteRequiresAllocation (allocated : Bool)
    (h : AnnualTicketRevenueRule true true allocated) : allocated = true :=
  h ⟨rfl, rfl⟩

example : AnnualTicketRevenueRule true true true := by unfold AnnualTicketRevenueRule; decide
example : ¬ AnnualTicketRevenueRule true true false := by unfold AnnualTicketRevenueRule; decide
example : AnnualTicketRevenueRule true false false := by unfold AnnualTicketRevenueRule; decide

end LocalLaw.«山西省».«临汾市».«临汾市旅游资源保护和开发办法»
