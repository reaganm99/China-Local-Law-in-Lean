import Std

/- 《天津市旅游促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-07-27，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
-/

namespace LocalLaw.«天津市».«天津市旅游促进条例»

/- 原文
第四十二条　本市实行景区、宾馆饭店、旅行社、旅游民宿质量标准等级评定制度，对提出评定申请的经营者，按照有关规定予以评定并公布。
取得质量标准等级的景区、宾馆饭店、旅行社、旅游民宿，其提供的设施和服务不得低于相应标准；未取得质量标准等级的，不得使用相关质量等级的称谓和标识。
对已取得质量标准等级的单位，应当定期复核并公布。
-/

/- 第二款所列四类经营者的设施服务标准及等级称谓、标识。已取得等级的经营者所提供的设施与服务均须达到相应标准；未取得等级的经营者不得使用相关等级称谓或标识。 -/
def compliesWithRatingRule
    (hasRating facilitiesMeetStandard serviceMeetsStandard usesTitle usesMark : Bool) : Bool :=
  if hasRating then
    facilitiesMeetStandard && serviceMeetsStandard
  else
    !usesTitle && !usesMark

theorem substandardServiceFailsRatingRule (usesTitle usesMark : Bool) :
    compliesWithRatingRule true true false usesTitle usesMark = false := by
  rfl

example : compliesWithRatingRule true true true true true = true := by decide
example : compliesWithRatingRule false false false false false = true := by decide
example : compliesWithRatingRule false true true false true = false := by decide

end LocalLaw.«天津市».«天津市旅游促进条例»
