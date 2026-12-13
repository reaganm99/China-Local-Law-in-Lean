import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第二十四条（节选）　数据流通交易主体发生合并、分立、解散、被宣告破产，相关权利和义务依法依规转移。
数据流通交易主体变动事由
-/
-- 只判定依法依规转移相关权利义务的触发事由。未列明项不作扩大推断。
def transferEvent_10153274ecca_24 (dataTradingParticipant : Bool) (item : String) : Bool :=
  dataTradingParticipant && (["合并", "分立", "解散", "被宣告破产"] : List String).contains item
theorem rule_10153274ecca_24 : transferEvent_10153274ecca_24 true "合并" = true ∧ transferEvent_10153274ecca_24 false "合并" = false := by decide
example : transferEvent_10153274ecca_24 true "合并" = true := by decide
example : transferEvent_10153274ecca_24 true "被宣告破产" = true := by decide
example : transferEvent_10153274ecca_24 false "合并" = false := by decide
example : transferEvent_10153274ecca_24 true "未列项目" = false := by decide

end LocalLaw.Supplement
