import Std

/- 《大庆市安肇新河流域水污染防治条例》
大庆市人民代表大会常务委员会 · 索引公布日 2026-05-19，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市安肇新河流域水污染防治条例»

/- 原文
第十五条　下列企业事业单位和其他生产经营者应当取得排污许可证，并按照排污许可证的规定和要求排放水污染物：
（一）直接或者间接向安肇新河流域水体排放工业废水、医疗污水的企业事业单位和其他生产经营者；
（二）城镇污水集中处理设施的运营单位；
（三）其他依照法律、行政法规规定实行排污许可管理的企业事业单位和其他生产经营者。
-/

/- 排污许可对象及其排放要求。用直接或间接排入流域水体与工业废水或医疗污水的组合识别第一项，并纳入其余两项许可对象。 -/
def basinPermitApplies
    (directToBasin indirectToBasin industrialWastewater medicalWastewater municipalOperator
      independentlyRegulated : Bool) : Bool :=
  ((directToBasin || indirectToBasin) && (industrialWastewater || medicalWastewater)) ||
    municipalOperator || independentlyRegulated

def basinPermitCompliant (applies hasPermit followsPermit : Bool) : Bool :=
  !applies || (hasPermit && followsPermit)

theorem basinDischargeRequiresPermit
    (direct indirect industrial medical operator regulated hasPermit followsPermit : Bool)
    (reachesBasin : (direct || indirect) = true)
    (listedEffluent : (industrial || medical) = true) :
    basinPermitCompliant (basinPermitApplies direct indirect industrial medical operator regulated)
      hasPermit followsPermit = (hasPermit && followsPermit) := by
  simp [basinPermitApplies, basinPermitCompliant, reachesBasin, listedEffluent]

example : basinPermitCompliant (basinPermitApplies false true true false false false) true true =
    true := by decide
example : basinPermitCompliant (basinPermitApplies false false false false true false) true false =
    false := by decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市安肇新河流域水污染防治条例»
