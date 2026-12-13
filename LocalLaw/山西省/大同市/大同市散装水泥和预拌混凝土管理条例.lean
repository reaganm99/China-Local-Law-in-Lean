import Std

/- 《大同市散装水泥和预拌混凝土管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2017-12-12，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
-/

namespace LocalLaw.«山西省».«大同市».«大同市散装水泥和预拌混凝土管理条例»

/- 原文
第二十四条　违反本条例规定，建设工程使用无合法资质的企业生产的预拌混凝土的，由建设行政主管部门依照有关法律、法规的规定给予处罚，并责令进行混凝土结构实体检测，未检测或者检测不合格的，不予竣工验收备案。
-/

/- 无合法资质企业所产混凝土的竣工验收备案。建设工程使用无合法资质企业所产预拌混凝土后，未检测或者检测不合格的，不予竣工验收备案 -/
inductive StructureTest where
  | missing
  | passed
  | failed

def filingBlocked (usesConcreteFromUnqualifiedEnterprise : Bool) (test : StructureTest) : Bool :=
  usesConcreteFromUnqualifiedEnterprise &&
    (match test with
     | .missing | .failed => true
     | .passed => false)

theorem missing_or_failed_test_blocks_filing :
    filingBlocked true .missing = true ∧ filingBlocked true .failed = true := by decide

example : filingBlocked true .passed = false := by decide
example : filingBlocked false .failed = false := by decide

/- 原文
第二十五条　违反本条例规定，散装水泥和预拌混凝土生产企业、使用单位、运输车辆未采取保洁措施造成污损路面、污染环境的，由市容环境卫生行政主管部门依法予以处罚。
-/

/- 未采取保洁措施造成路面和环境污染的处罚条款。列明的企业、使用单位或运输车辆未采取保洁措施并造成条文所列污染后果时，由市容环境卫生行政主管部门依法处罚 -/
def sanitationPenaltyTrigger
    (coveredParty omittedCleaningMeasures causedSpecifiedPollution : Bool) : Bool :=
  coveredParty && omittedCleaningMeasures && causedSpecifiedPollution

theorem omission_required_under_article (omittedCleaningMeasures : Bool) :
    sanitationPenaltyTrigger true omittedCleaningMeasures true = omittedCleaningMeasures := by
  simp [sanitationPenaltyTrigger]

example : sanitationPenaltyTrigger true true true = true := by decide
example : sanitationPenaltyTrigger true false true = false := by decide
example : sanitationPenaltyTrigger true true false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市散装水泥和预拌混凝土管理条例»
