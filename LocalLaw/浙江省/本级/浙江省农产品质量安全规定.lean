import Std

/- 《浙江省农产品质量安全规定》
浙江省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
-/

namespace LocalLaw.«浙江省».«本级».«浙江省农产品质量安全规定»

/- 原文
第十六条　规模农产品生产者和从事农产品收购的单位、个人销售的农产品，应当按照规定对农产品进行包装或者附加标识。包装销售的农产品，应当在包装物上标注农产品名称、产地、生产者或者销售者名称、生产日期；未包装的农产品，应当采取附加标签、标识牌、标识带、说明书等形式标明农产品名称、产地、生产者或者销售者名称、生产日期。
规模农产品生产者、农产品经营企业应当使用条形码、二维码等现代电子信息技术对农产品进行标识。鼓励其他农产品生产经营者使用条形码、二维码等现代电子信息技术对农产品进行标识。
纳入浙江省数字化追溯品种目录的农产品的标识要求，依照《浙江省食品安全数字化追溯规定》执行。
-/

/- 普通销售标识的内容和载体。规模农产品生产者、收购单位和个人销售的非目录农产品，包装销售须在包装物标注，未包装须通过附加标识等形式标明，均须标明四项内容 -/
structure ProductLabelFields where
  name : Bool
  origin : Bool
  producerOrSeller : Bool
  productionDate : Bool

def ordinarySaleLabelComplete (packaged markedOnPackage attachedMark : Bool)
    (fields : ProductLabelFields) : Bool :=
  (if packaged then markedOnPackage else attachedMark) &&
    fields.name && fields.origin && fields.producerOrSeller && fields.productionDate

theorem article16_packagedLabelFields (markedOnPackage attachedMark : Bool)
    (fields : ProductLabelFields) :
    ordinarySaleLabelComplete true markedOnPackage attachedMark fields =
      (markedOnPackage && fields.name && fields.origin &&
        fields.producerOrSeller && fields.productionDate) := rfl

example : ordinarySaleLabelComplete false false true ⟨true, true, true, true⟩ = true := rfl
example : ordinarySaleLabelComplete true true false ⟨true, true, true, false⟩ = false := rfl
example : ordinarySaleLabelComplete true false true ⟨true, true, true, true⟩ = false := rfl

/- 原文
第二十四条　农产品质量监督管理部门、市场监督管理部门应当采取重点检查与随机抽取被检查对象、随机选派检查人员抽查相结合的方式，对农产品进行监督抽查，并依法向社会公布抽查结果。
农产品质量监督管理部门、市场监督管理部门应当在主要农产品集中上市季节和农产品主要生产区域，对有关农产品重点开展监督抽查。
县级以上人民政府可以根据需要，组织农产品质量监督管理、市场监督管理、公安等部门开展农产品质量安全联合执法、跨区域执法、交叉执法。
-/

/- 农产品监督抽查方式及结果公布。主管部门将重点检查与随机抽取被检查对象、随机选派检查人员相结合，并依法公布结果 -/
def supervisionSamplingComplete (targeted randomSubjects randomInspectors publishedLawfully : Bool) :
    Bool :=
  targeted && randomSubjects && randomInspectors && publishedLawfully

theorem article24_missingRandomProcedure (randomSubjects randomInspectors : Bool)
    (missing : randomSubjects = false ∨ randomInspectors = false) :
    supervisionSamplingComplete true randomSubjects randomInspectors true = false := by
  cases randomSubjects <;> cases randomInspectors <;> simp_all [supervisionSamplingComplete]

example : supervisionSamplingComplete true true true true = true := rfl
example : supervisionSamplingComplete true true false true = false := rfl
example : supervisionSamplingComplete true true true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省农产品质量安全规定»
