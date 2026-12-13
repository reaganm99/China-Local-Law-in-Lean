import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第二十条（节选）　监督行政执法全过程记录制度落实情况，主要包括依法以文字、音像等形式，对执法活动的启动、调查取证、审核、决定、送达、执行等进行全过程记录并归档，全过程留痕和可回溯管理等情况。
管理人员的记录监督阶段
-/
-- 限全过程记录监督中明确列出的执法阶段，归档与留痕要求另核。未列明项不作扩大推断。
def recordStage_1f564556526d_20 (enforcementRecordReview : Bool) (item : String) : Bool :=
  enforcementRecordReview && (["启动", "调查取证", "审核", "决定", "送达", "执行"] : List String).contains item
theorem rule_1f564556526d_20 : recordStage_1f564556526d_20 true "启动" = true ∧ recordStage_1f564556526d_20 false "启动" = false := by decide
example : recordStage_1f564556526d_20 true "启动" = true := by decide
example : recordStage_1f564556526d_20 true "执行" = true := by decide
example : recordStage_1f564556526d_20 false "启动" = false := by decide
example : recordStage_1f564556526d_20 true "未列项目" = false := by decide

end LocalLaw.Supplement
