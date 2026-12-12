import Std

/- 《浙江省产品质量监督条例》
浙江省人民代表大会常务委员会 · 索引公布日 2009-11-27
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
-/

namespace LocalLaw.«浙江省».«本级».«浙江省产品质量监督条例»

/- 原文
第十四条　对产品质量有瑕疵但符合保障人体健康和人身、财产安全的标准或者要求的产品，必须在产品或者包装的明显部位清晰标明"处理品"、"残次品"、"等外品"等字样，并以产品说明书或者店堂、柜台告示等能为消费者知悉的方式如实说明产品的瑕疵或者实际质量状况后，方可出厂或者销售。
-/

/- 有瑕疵但符合安全标准或者要求的产品。出厂或者销售前，应在产品或包装明显部位清晰标注处理品等字样，并以消费者可知悉的方式如实说明瑕疵或实际质量状况。 -/
def satisfiesDefectDisclosure (clearlyMarked truthfullyDisclosed : Bool) : Bool :=
  clearlyMarked && truthfullyDisclosed

theorem defectDisclosureRequired (clearlyMarked : Bool) :
    satisfiesDefectDisclosure clearlyMarked false = false := by
  cases clearlyMarked <;> decide

example : satisfiesDefectDisclosure true true = true := by decide
example : satisfiesDefectDisclosure true false = false := by decide
example : satisfiesDefectDisclosure false true = false := by decide

/- 原文
第三十二条　销售者销售本条例第八条规定的产品，有充分证据证明其不知道该产品为禁止销售的产品并提供证明其进货来源的原始发票等单证或者如实说明进货来源的，可以从轻或者减轻处罚。
-/

/- 销售条例第八条规定的产品的销售者。有充分证据证明不知道产品禁止销售，同时提供证明进货来源的原始发票等单证或者如实说明进货来源时，可以从轻或者减轻处罚。 -/
def canMitigateSellerPenalty
    (sufficientEvidenceOfIgnorance originalSourceDocuments truthfulSourceStatement : Bool) : Bool :=
  sufficientEvidenceOfIgnorance && (originalSourceDocuments || truthfulSourceStatement)

theorem sourceDocumentsCannotReplaceEvidence (documents statement : Bool) :
    canMitigateSellerPenalty false documents statement = false := rfl

example : canMitigateSellerPenalty true true false = true := by decide
example : canMitigateSellerPenalty true false true = true := by decide
example : canMitigateSellerPenalty true false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省产品质量监督条例»
