import Std

/- 《十堰市社会保障卡一卡通服务管理条例》
十堰市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
-/

namespace LocalLaw.«湖北省».«十堰市».«十堰市社会保障卡一卡通服务管理条例»

/- 原文
第七条　国家和省、市人民政府确定依托社会保障卡整合的政务服务、公共服务、社会治理等领域，有关部门不再发放功能重复的卡证。国家和省、市另有发卡证要求的，融合使用。已经发放其他卡证的，逐步实现过渡融合。
前款规定以外的领域适合使用社会保障卡的，经市人力资源和社会保障部门与有关部门协商一致，可以使用社会保障卡替代有关部门发放的卡证。
-/

/- 第二款。整合范围外适用社保卡且部门协商一致，可以替代原卡证。 -/
def maySubstitute (outside suitable agreed : Bool) : Bool :=
  outside && suitable && agreed

theorem agreementRequired (outside suitable : Bool) :
    maySubstitute outside suitable false = false := by
  simp [maySubstitute]

example : maySubstitute true true true = true := by decide
example : maySubstitute true true false = false := by decide

end LocalLaw.«湖北省».«十堰市».«十堰市社会保障卡一卡通服务管理条例»
