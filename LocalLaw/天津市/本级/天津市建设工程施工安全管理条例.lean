import Std

/- 《天津市建设工程施工安全管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
-/

namespace LocalLaw.«天津市».«本级».«天津市建设工程施工安全管理条例»

/- 原文
第三十二条　施工单位可以对危险性较大的分部分项工程施工进行视频监控，监控资料应当保存至工程验收合格。
-/

/- 危险性较大分项监控资料保存。施工单位实施视频监控时，记录保存至竣工工程验收合格 -/
def constructionRecordingRetention (constructionContractor higherRiskSubproject videoRecordsCreated acceptancePassed : Bool) : Bool :=
  constructionContractor && higherRiskSubproject && videoRecordsCreated && !acceptancePassed

theorem constructionRecordingRetentionBoundary :
    constructionRecordingRetention true true true false = true ∧ constructionRecordingRetention true true true true = false := by decide

example : constructionRecordingRetention true true true false = true := by decide
example : constructionRecordingRetention true true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市建设工程施工安全管理条例»
