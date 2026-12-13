import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第六十一条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_84393de6381b_61 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_84393de6381b_61 (e : Evidence) :
    (review check_84393de6381b_61 e = present check_84393de6381b_61.mode ↔ eligible check_84393de6381b_61 e ∧
      e.confirms check_84393de6381b_61.conduct = .yes ∧ e.refutes check_84393de6381b_61.conduct = .no) ∧
    (review check_84393de6381b_61 e = absent check_84393de6381b_61.mode ↔ eligible check_84393de6381b_61 e ∧
      e.confirms check_84393de6381b_61.conduct = .no ∧ e.refutes check_84393de6381b_61.conduct = .yes) ∧
    (review check_84393de6381b_61 e = .conflict ↔ eligible check_84393de6381b_61 e ∧
      e.confirms check_84393de6381b_61.conduct = .yes ∧ e.refutes check_84393de6381b_61.conduct = .yes) :=
  outcomes check_84393de6381b_61 e
example : tests check_84393de6381b_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第十九条（节选）　从业人员应当恪守职业道德，爱岗敬业，遵守工作制度和操作规范，提高服务水平。
应为事项正反记录核对
-/
def check_f609c299a580_19 : Rule :=
  ⟨"从业人员", .duty, "恪守职业道德，爱岗敬业，遵守工作制度和操作规范，提高服务水平"⟩
theorem rule_f609c299a580_19 (e : Evidence) :
    (review check_f609c299a580_19 e = present check_f609c299a580_19.mode ↔ eligible check_f609c299a580_19 e ∧
      e.confirms check_f609c299a580_19.conduct = .yes ∧ e.refutes check_f609c299a580_19.conduct = .no) ∧
    (review check_f609c299a580_19 e = absent check_f609c299a580_19.mode ↔ eligible check_f609c299a580_19 e ∧
      e.confirms check_f609c299a580_19.conduct = .no ∧ e.refutes check_f609c299a580_19.conduct = .yes) ∧
    (review check_f609c299a580_19 e = .conflict ↔ eligible check_f609c299a580_19 e ∧
      e.confirms check_f609c299a580_19.conduct = .yes ∧ e.refutes check_f609c299a580_19.conduct = .yes) :=
  outcomes check_f609c299a580_19 e
example : tests check_f609c299a580_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第十二条（节选）　受委托单位不得转包、分包或者变相转包、分包电梯安装、改造、修理业务。
禁止事项正反记录核对
-/
def check_cfd7fc1dd184_12 : Rule :=
  ⟨"受委托单位", .ban, "转包、分包或者变相转包、分包电梯安装、改造、修理业务"⟩
theorem rule_cfd7fc1dd184_12 (e : Evidence) :
    (review check_cfd7fc1dd184_12 e = present check_cfd7fc1dd184_12.mode ↔ eligible check_cfd7fc1dd184_12 e ∧
      e.confirms check_cfd7fc1dd184_12.conduct = .yes ∧ e.refutes check_cfd7fc1dd184_12.conduct = .no) ∧
    (review check_cfd7fc1dd184_12 e = absent check_cfd7fc1dd184_12.mode ↔ eligible check_cfd7fc1dd184_12 e ∧
      e.confirms check_cfd7fc1dd184_12.conduct = .no ∧ e.refutes check_cfd7fc1dd184_12.conduct = .yes) ∧
    (review check_cfd7fc1dd184_12 e = .conflict ↔ eligible check_cfd7fc1dd184_12 e ∧
      e.confirms check_cfd7fc1dd184_12.conduct = .yes ∧ e.refutes check_cfd7fc1dd184_12.conduct = .yes) :=
  outcomes check_cfd7fc1dd184_12 e
example : tests check_cfd7fc1dd184_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第二十六条（节选）　电梯使用单位应当将评估结果在该电梯显著位置公示。
应为事项正反记录核对
-/
def check_cfd7fc1dd184_26 : Rule :=
  ⟨"电梯使用单位", .duty, "将评估结果在该电梯显著位置公示"⟩
theorem rule_cfd7fc1dd184_26 (e : Evidence) :
    (review check_cfd7fc1dd184_26 e = present check_cfd7fc1dd184_26.mode ↔ eligible check_cfd7fc1dd184_26 e ∧
      e.confirms check_cfd7fc1dd184_26.conduct = .yes ∧ e.refutes check_cfd7fc1dd184_26.conduct = .no) ∧
    (review check_cfd7fc1dd184_26 e = absent check_cfd7fc1dd184_26.mode ↔ eligible check_cfd7fc1dd184_26 e ∧
      e.confirms check_cfd7fc1dd184_26.conduct = .no ∧ e.refutes check_cfd7fc1dd184_26.conduct = .yes) ∧
    (review check_cfd7fc1dd184_26 e = .conflict ↔ eligible check_cfd7fc1dd184_26 e ∧
      e.confirms check_cfd7fc1dd184_26.conduct = .yes ∧ e.refutes check_cfd7fc1dd184_26.conduct = .yes) :=
  outcomes check_cfd7fc1dd184_26 e
example : tests check_cfd7fc1dd184_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第七条（节选）　绿色矿山建设应当贯穿矿产资源规划、勘查，矿山设计、建设、生产、闭坑全过程，引领和带动传统矿业转型升级，实现矿业经济高质量发展。
应为事项正反记录核对
-/
def check_9440267c77ff_7 : Rule :=
  ⟨"绿色矿山建设", .duty, "贯穿矿产资源规划、勘查，矿山设计、建设、生产、闭坑全过程，引领和带动传统矿业转型升级，实现矿业经济高质量发展"⟩
theorem rule_9440267c77ff_7 (e : Evidence) :
    (review check_9440267c77ff_7 e = present check_9440267c77ff_7.mode ↔ eligible check_9440267c77ff_7 e ∧
      e.confirms check_9440267c77ff_7.conduct = .yes ∧ e.refutes check_9440267c77ff_7.conduct = .no) ∧
    (review check_9440267c77ff_7 e = absent check_9440267c77ff_7.mode ↔ eligible check_9440267c77ff_7 e ∧
      e.confirms check_9440267c77ff_7.conduct = .no ∧ e.refutes check_9440267c77ff_7.conduct = .yes) ∧
    (review check_9440267c77ff_7 e = .conflict ↔ eligible check_9440267c77ff_7 e ∧
      e.confirms check_9440267c77ff_7.conduct = .yes ∧ e.refutes check_9440267c77ff_7.conduct = .yes) :=
  outcomes check_9440267c77ff_7 e
example : tests check_9440267c77ff_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
