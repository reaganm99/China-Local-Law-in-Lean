import Std

/- 《太原市晋祠泉域水资源保护条例》
太原市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
-/

namespace LocalLaw.«山西省».«太原市».«太原市晋祠泉域水资源保护条例»

/- 原文
第七条　晋祠泉域水资源保护区按照水文地质特征和水资源保护的要求，划分为一级保护区、二级保护区、三级保护区，实行分级保护和管理。
在晋祠泉域水资源保护区范围内，应当搞好水土保持、植树造林、涵养水源工作。
-/

/- 晋祠泉域水资源保护区内的保护工作。以一、二、三级表示保护区分级，区内三项保护工作分别为水土保持、植树造林和涵养水源。 -/
inductive ProtectionZone where
  | first | second | third

def protectionWorkMet (zone : Option ProtectionZone)
    (soilConservation afforestation waterConservation : Bool) : Bool :=
  match zone with
  | none => true
  | some _ => soilConservation && afforestation && waterConservation

theorem missingAfforestationWithinZone (zone : ProtectionZone)
    (soil water : Bool) :
    protectionWorkMet (some zone) soil false water = false := by
  simp [protectionWorkMet]

example : protectionWorkMet (some .third) true true true = true := by decide
example : protectionWorkMet (some .first) true false true = false := by decide

/- 原文
第十五条　在晋祠泉域水资源保护区内进行水文地质勘探，应当持有自然资源主管部门颁发的勘查许可证，并向当地县（市、区）水行政主管部门备案。
勘探结束后，除须留作长期监测和科学实验的钻孔外，其他钻孔应当限期封闭。未经水行政主管部门批准，任何单位或者个人，不得将勘探孔变更为水源井。
-/

/- 保护区内水文地质勘探的许可、备案与勘探结束后的钻孔封闭。勘探须同时具备自然资源主管部门许可和当地水行政主管部门备案；结束后应限期封闭未保留作长期监测或科学实验的钻孔。 -/
def explorationConditionsMet (permit filed completed longTermMonitoring
    scientificExperiment closedOnTime : Bool) : Bool :=
  permit && filed &&
    (!completed || longTermMonitoring || scientificExperiment || closedOnTime)

theorem unretainedBoreholeMustClose (permit filed : Bool) :
    explorationConditionsMet permit filed true false false false = false := by
  simp [explorationConditionsMet]

example : explorationConditionsMet true true true false true false = true := by decide
example : explorationConditionsMet true true true false false false = false := by decide
example : explorationConditionsMet true false false false false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市晋祠泉域水资源保护条例»


/- 《太原市晋祠泉域水资源保护条例》
太原市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
-/

namespace LocalLaw.«山西省».«太原市».«太原市晋祠泉域水资源保护条例».Extra2

/- 原文
第二条　晋祠泉域水资源保护区范围：
东边界：沿柳林河与狮子河的分水岭向南至王封村，折向三给村，沿汾河至汾河二坝。
南边界：从汾河二坝经清徐县西高白村沿古交市与交城县的行政分界线至郭家梁村。
西边界：沿娄烦县、古交市、静乐县的交界处往南经牛头山、罗家曲村、白家滩村、康庄村到郭家梁村。
北边界：古交市与静乐县的行政分界线。
-/

/- 晋祠泉域四至。以四条边界的地名和地理段描述保护区；模型按方向记录沿线地点和分界线，不计算实际地理定位。 -/
inductive Bearing where
  | east | south | west | north

def jinciBoundary : Bearing → List String
  | .east => ["柳林河与狮子河的分水岭", "王封村", "三给村", "汾河", "汾河二坝"]
  | .south => ["汾河二坝", "清徐县西高白村", "古交市与交城县的行政分界线", "郭家梁村"]
  | .west => ["娄烦县、古交市、静乐县的交界处", "牛头山", "罗家曲村", "白家滩村", "康庄村", "郭家梁村"]
  | .north => ["古交市与静乐县的行政分界线"]

theorem westernBoundaryEndpoints :
    (jinciBoundary .west).head? = some "娄烦县、古交市、静乐县的交界处" ∧
    (jinciBoundary .west).getLast? = some "郭家梁村" := by decide

example : "汾河二坝" ∈ jinciBoundary .south := by decide
example : "汾河二坝" ∉ jinciBoundary .north := by decide

end LocalLaw.«山西省».«太原市».«太原市晋祠泉域水资源保护条例».Extra2
