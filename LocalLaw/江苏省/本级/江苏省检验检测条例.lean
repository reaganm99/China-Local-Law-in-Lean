import Std

/- 《江苏省检验检测条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
-/

namespace LocalLaw.«江苏省».«本级».«江苏省检验检测条例»

/- 原文
第二十八条　向社会公布检验检测数据、结果，或者在网络直播营销、广告宣传等商业活动中展示、引用检验检测数据、结果的，应当保证检验检测数据、结果真实、完整，不得作虚假或者引人误解的宣传。
-/

/- 公开或者商业展示、引用数据结果的宣传要求。公开发布或者在商业活动中展示、引用时，结果须真实、完整，宣传不得虚假或者引人误解。 -/
def MeetsPublicationDuty
    (publicRelease commercialUse truthful complete falsePromotion misleading : Bool) : Bool :=
  !(publicRelease || commercialUse) ||
    (truthful && complete && !falsePromotion && !misleading)

theorem commercialCitationWithIncompleteResultsFails
    (publicRelease falsePromotion misleading : Bool) :
    MeetsPublicationDuty publicRelease true true false falsePromotion misleading = false := by
  cases publicRelease <;> rfl

example : MeetsPublicationDuty false true true true false false = true := by decide
example : MeetsPublicationDuty true false true true false true = false := by decide

/- 原文
第四十四条　省市场监管部门应当会同有关部门开展检验检测服务业统计分析，定期发布检验检测服务业发展报告，报告内容包括：
（一）检验检测机构的数量、分布、种类；
（二）检验检测服务业业务开展情况；
（三）检验检测服务业存在的问题、原因及相应对策；
（四）其他需要进行服务业统计的情况。
检验检测机构应当依法报送相关统计信息。能够通过公共数据共享获得的信息，不得要求检验检测机构重复提供。
-/

/- 统计信息重复报送。机构依法报送统计信息，已经可通过公共数据共享获取的信息不得要求重复提供。 -/
def DuplicateSubmissionProhibited
    (statisticalInformation availableThroughPublicSharing duplicateRequest : Bool) : Bool :=
  statisticalInformation && availableThroughPublicSharing && duplicateRequest

theorem sharedInformationBarsDuplicateRequest (duplicateRequest : Bool) :
    DuplicateSubmissionProhibited true true duplicateRequest = duplicateRequest := by
  rfl

example : DuplicateSubmissionProhibited true true true = true := by decide
example : DuplicateSubmissionProhibited true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省检验检测条例»
