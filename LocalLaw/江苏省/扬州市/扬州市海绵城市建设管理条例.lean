import Std

/- 《扬州市海绵城市建设管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市海绵城市建设管理条例»

/- 原文
第十一条　市、县（市、区）人民政府应当结合本地实际对海绵城市建设项目实行分类管控，下列建设项目可以在建设审批环节对其海绵城市建设管控指标不作强制性要求，因地制宜实施海绵城市建设：
（一）位于地质灾害易发区、特殊污染区的建设项目；
（二）桥梁、隧道、清淤工程等类型的建设项目；
（三）文物保护、抢险救灾、临时性建筑等建设项目；
（四）其他经主管部门认定的建设项目。
其他经主管部门认定的建设项目，由住房和城乡建设主管部门会同相关部门组织专家论证后公布实施。
-/

/- 第十一条建设审批分类管控。列举区域和工程类别可不强制要求指标；其他项目须经认定并由主管部门会同相关部门组织专家论证后公布实施 -/
def mayWaiveMandatoryIndicators
    (listedArea listedWork listedPurpose recognized expertReviewed published : Bool) : Bool :=
  listedArea || listedWork || listedPurpose || (recognized && expertReviewed && published)

theorem unlistedProjectWithoutExpertReview (recognized published : Bool) :
    mayWaiveMandatoryIndicators false false false recognized false published = false := by
  cases recognized <;> rfl

example : mayWaiveMandatoryIndicators true false false false false false = true := rfl
example : mayWaiveMandatoryIndicators false false false true true true = true := rfl
example : mayWaiveMandatoryIndicators false false false true true false = false := rfl

/- 原文
第二十三条　违反本条例规定，危害公共安全，损害国家利益、社会公共利益的，检察机关可以依法提起公益诉讼。
-/

/- 第二十三条检察机关公益诉讼。将违反本条例、危害公共安全以及条文所述公益损害作为触发要件 -/
def prosecutionGround (violatesRegulation threatensPublicSafety harmsProtectedInterests : Bool) :
    Bool :=
  violatesRegulation && threatensPublicSafety && harmsProtectedInterests

theorem publicInterestHarmRequired (violatesRegulation threatensPublicSafety : Bool) :
    prosecutionGround violatesRegulation threatensPublicSafety false = false := by
  cases violatesRegulation <;> cases threatensPublicSafety <;> rfl

example : prosecutionGround true true true = true := rfl
example : prosecutionGround true false true = false := rfl

end LocalLaw.«江苏省».«扬州市».«扬州市海绵城市建设管理条例»
