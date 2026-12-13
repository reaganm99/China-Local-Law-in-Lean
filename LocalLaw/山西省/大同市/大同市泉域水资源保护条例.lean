import Std

/- 《大同市泉域水资源保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2022-01-17，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
-/

namespace LocalLaw.«山西省».«大同市».«大同市泉域水资源保护条例»

/- 原文
第七条　重点保护区以外的泉域范围，应当遵守下列规定：
控制岩溶地下水开采；
（二）合理开发孔隙裂隙地下水；
（三）严格控制兴建耗水量大或者对水资源有污染的建设项目；
（四）不得利用河道、渗坑、渗井、溶洞、废弃钻孔、裂隙等排放工业废水、生活污水等废水，倾倒废渣、生活垃圾和其他废弃物；
（五）在超采区和公共供水管网覆盖区域禁止擅自打井取水；
（六）其他可能危害泉域水资源的行为。
-/

/- 第三项建设项目。重点保护区以外的泉域内，兴建耗水量大或者污染水资源的建设项目应严格控制 -/
def projectSubjectToStrictControl (inSpringDomain inKeyZone highWaterUse
    pollutesWater : Bool) : Bool :=
  inSpringDomain && !inKeyZone && (highWaterUse || pollutesWater)

theorem projectStrictControlInOuterSpringDomain (highUse pollutes : Bool) :
    projectSubjectToStrictControl true false highUse pollutes = true ↔
      highUse = true ∨ pollutes = true := by
  simp [projectSubjectToStrictControl]

example : projectSubjectToStrictControl true false false true = true := by decide
example : projectSubjectToStrictControl true false false false = false := by decide

/- 原文
第八条　重点保护区内，除遵守第七条规定外，还不得有下列行为:
（一）擅自打井、挖泉、截流、引水；
（二）将已污染含水层与未污染含水层的地下水混合开采；
（三）在泉水出露带进行采煤、开矿、开山采石和兴建地下工程；
（四）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（五）倾倒、排放工业废渣和生活垃圾、污水及其他废弃物；
（六）在泉水集中出露带从事畜禽水产养殖、餐饮等经营活动。
前款第（四）项规定的建设项目，属国家、省大型建设项目和重点工程因地形原因无法避让，确实需要经过泉域重点保护区的，应当报请省水行政主管部门组织专家论证，项目建设在采取严格保护措施后不会对岩溶泉域造成影响的除外。
-/

/- 第一款第二项地下水混合开采。重点保护区内禁止混合开采已污染含水层与未污染含水层的地下水 -/
def mixedExtractionProhibited (inKeyZone extractingTogether
    firstPolluted secondPolluted : Bool) : Bool :=
  inKeyZone && extractingTogether && (firstPolluted != secondPolluted)

theorem mixedExtractionRuleSymmetric (inZone together first second : Bool) :
    mixedExtractionProhibited inZone together first second =
      mixedExtractionProhibited inZone together second first := by
  cases first <;> cases second <;> rfl

example : mixedExtractionProhibited true true true false = true := by decide
example : mixedExtractionProhibited true true true true = false := by decide

end LocalLaw.«山西省».«大同市».«大同市泉域水资源保护条例»
