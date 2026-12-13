import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第三十三条（节选）　违反本条例第十九条规定，饲养禁养犬只的，由公安机关没收犬只，并处5千元以上1万元以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_10b47653f684_33 : Rule :=
  ⟨"违反本条例第十九条规定，饲养禁养犬只的", "由公安机关没收犬只，并处5千元以上1万元以下罚款", .assignment⟩
theorem rule_10b47653f684_33 (e : Evidence) :
    applyRule check_10b47653f684_33 e = result check_10b47653f684_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_10b47653f684_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_10b47653f684_33.response = .yes :=
  triggered_iff check_10b47653f684_33 e
example : tests check_10b47653f684_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第十一条（节选）　责任人灭失或者无法确认的，由所在地市、县（市、区）人民政府组织开展矿山生态修复，并协同开展污染治理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_8b5312fe23c7_11 : Rule :=
  ⟨"责任人灭失或者无法确认的", "由所在地市、县（市、区）人民政府组织开展矿山生态修复，并协同开展污染治理", .assignment⟩
theorem rule_8b5312fe23c7_11 (e : Evidence) :
    applyRule check_8b5312fe23c7_11 e = result check_8b5312fe23c7_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b5312fe23c7_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b5312fe23c7_11.response = .yes :=
  triggered_iff check_8b5312fe23c7_11 e
example : tests check_8b5312fe23c7_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
