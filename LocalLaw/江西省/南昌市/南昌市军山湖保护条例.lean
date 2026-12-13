import Std

/- 《南昌市军山湖保护条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612874bd9932a7
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市军山湖保护条例»

/- 原文
第一条　为了实施鄱阳湖生态经济区规划，加强军山湖的保护和利用，防治污染，维护和改善生态环境，促进经济和社会可持续发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水污染防治法》以及其他有关法律、法规的规定，结合军山湖实际，制定本条例。
-/

/- 立法目的。条例旨在实施规划、保护和利用军山湖、防治污染、改善生态及促进可持续发展。 -/
def article1Rule (implementsPlan protectsLake preventsPollution improvesEcology sustainableDevelopment : Bool) : Bool :=
  implementsPlan && protectsLake && preventsPollution && improvesEcology && sustainableDevelopment

theorem sustainabilityIsPurpose (implementsPlan protectsLake preventsPollution improvesEcology sustainableDevelopment : Bool) : article1Rule implementsPlan protectsLake preventsPollution improvesEcology sustainableDevelopment = true → sustainableDevelopment = true := by
  cases sustainableDevelopment <;> simp [article1Rule, Bool.and_false]

example : article1Rule true true true true true = true := by decide
example : article1Rule true true true true false = false := by decide

/- 原文
第二条　军山湖保护范围包括保护区和控制区。
保护区是指以吴淞高程17.00米为基准线的军山湖水域及其外延五十米的区域，北至军山湖堤；控制区是指保护区外延一千米的区域。
-/

/- 湖外缓冲距离。以既定水域基线和北界为前提，保护区外延五十米，控制区自保护区再外延一千米。 -/
def article2Rule (metresFromProtectionBoundary : Nat) : Bool :=
  metresFromProtectionBoundary ≤ 1000

theorem outsideControlDistance : article2Rule 1001 = false := by
  decide

example : article2Rule 1000 = true := by decide
example : article2Rule 1001 = false := by decide

/- 原文
第七条　进贤县人民政府设立军山湖保护综合协调机构，综合协调军山湖保护和利用中的重大事项，督促有关部门依法履行军山湖保护的监督管理职责。
-/

/- 综合协调机构职责。进贤县人民政府设立协调机构协调重大事项并督促有关部门依法履职。 -/
def article7Rule (establishedByCounty coordinatesMajorMatters supervisesDepartments : Bool) : Bool :=
  establishedByCounty && coordinatesMajorMatters && supervisesDepartments

theorem departmentOversightRequired (establishedByCounty coordinatesMajorMatters supervisesDepartments : Bool) : article7Rule establishedByCounty coordinatesMajorMatters supervisesDepartments = true → supervisesDepartments = true := by
  cases supervisesDepartments <;> simp [article7Rule, Bool.and_false]

example : article7Rule true true true = true := by decide
example : article7Rule true true false = false := by decide

/- 原文
第二十二条　禁止向与军山湖相连的幸福港、下埠港、池溪港和钟陵港排放未达到排放标准的生活污水和工业废水，倾倒工业废渣及农业、医疗废弃物和生活垃圾。
-/

/- 污水排放。禁止向本条所列四港排放不达标的生活污水或工业废水。 -/
def article22Rule (listedHarbor domestic industrial meetsStandard : Bool) : Bool :=
  listedHarbor && (domestic || industrial) && !meetsStandard

theorem noncompliantIndustrialDischarge : article22Rule true false true false = true := by
  decide

example : article22Rule true false true false = true := by decide
example : article22Rule true false true true = false := by decide

/- 原文
第三十五条　违反本条例规定，在保护区内新建餐饮业项目的，由进贤县工商行政管理部门予以取缔；有违法所得的，没收违法所得。
-/

/- 取缔并没收条件。在保护区内违规新建餐饮项目由进贤县工商行政管理部门取缔，有违法所得的并予没收。 -/
def article35Rule (inProtectionArea unlawfulNewCatering unlawfulProceeds : Bool) : Bool :=
  inProtectionArea && unlawfulNewCatering && unlawfulProceeds

theorem confiscationRequiresProceeds (inProtectionArea unlawfulNewCatering unlawfulProceeds : Bool) : article35Rule inProtectionArea unlawfulNewCatering unlawfulProceeds = true → unlawfulProceeds = true := by
  cases unlawfulProceeds <;> simp [article35Rule, Bool.and_false]

example : article35Rule true true true = true := by decide
example : article35Rule true true false = false := by decide

/- 原文
第三十九条　本条例自2010年7月1日起施行。
-/

/- 施行日。按日期顺序编码，档案所示施行日为20100701。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article39Rule (day : Nat) : Bool :=
  20100701 ≤ day

theorem lakeRegulationStarts : article39Rule 20100701 = true := by
  decide

example : article39Rule 20100701 = true := by decide
example : article39Rule 20100630 = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市军山湖保护条例»
