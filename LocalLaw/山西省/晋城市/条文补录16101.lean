import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第四十四条（节选）　农村集体建设用于办公室、警务室、卫生室、便民服务点、农产品加工作坊等低层房屋建筑的，参照本条例执行。
分句明示条件·完整前件与适用依据分支
-/
def check_f22978287496_44 : Rule :=
  ⟨"农村集体建设用于办公室、警务室、卫生室、便民服务点、农产品加工作坊等低层房屋建筑的", "参照本条例执行", .referral⟩
theorem rule_f22978287496_44 (e : Evidence) :
    applyRule check_f22978287496_44 e = result check_f22978287496_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f22978287496_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f22978287496_44.response = .yes :=
  triggered_iff check_f22978287496_44 e
example : tests check_f22978287496_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第四十条（节选）　电动自行车所有人以欺骗等不正当手段取得电动车登记的，由公安机关交通管理部门收缴电动车号牌和行驶证，撤销电动自行车登记，处五十元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_148d9875ddd9_40 : Rule :=
  ⟨"电动自行车所有人以欺骗等不正当手段取得电动车登记的", "由公安机关交通管理部门收缴电动车号牌和行驶证，撤销电动自行车登记，处五十元罚款", .assignment⟩
theorem rule_148d9875ddd9_40 (e : Evidence) :
    applyRule check_148d9875ddd9_40 e = result check_148d9875ddd9_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_148d9875ddd9_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_148d9875ddd9_40.response = .yes :=
  triggered_iff check_148d9875ddd9_40 e
example : tests check_148d9875ddd9_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第四十五条（节选）　电动自行车驾驶人、乘坐人未佩戴安全头盔的，由公安机关交通管理部门处警告或者二十元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_148d9875ddd9_45 : Rule :=
  ⟨"电动自行车驾驶人、乘坐人未佩戴安全头盔的", "由公安机关交通管理部门处警告或者二十元罚款", .assignment⟩
theorem rule_148d9875ddd9_45 (e : Evidence) :
    applyRule check_148d9875ddd9_45 e = result check_148d9875ddd9_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_148d9875ddd9_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_148d9875ddd9_45.response = .yes :=
  triggered_iff check_148d9875ddd9_45 e
example : tests check_148d9875ddd9_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
