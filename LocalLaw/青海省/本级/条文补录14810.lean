import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第二十条（节选）　载运不可解体物品的超限运输车辆确需在公路上行驶的，应当依法办理超限运输许可，随车携带超限运输车辆通行证，按照指定的时间、路线、速度行驶，并悬挂明显标志。
应为事项正反记录核对
-/
def check_673cae17021f_20 : Rule :=
  ⟨"载运不可解体物品的超限运输车辆确需在公路上行驶的，", .duty, "依法办理超限运输许可，随车携带超限运输车辆通行证，按照指定的时间、路线、速度行驶，并悬挂明显标志"⟩
theorem rule_673cae17021f_20 (e : Evidence) :
    (review check_673cae17021f_20 e = present check_673cae17021f_20.mode ↔ eligible check_673cae17021f_20 e ∧
      e.confirms check_673cae17021f_20.conduct = .yes ∧ e.refutes check_673cae17021f_20.conduct = .no) ∧
    (review check_673cae17021f_20 e = absent check_673cae17021f_20.mode ↔ eligible check_673cae17021f_20 e ∧
      e.confirms check_673cae17021f_20.conduct = .no ∧ e.refutes check_673cae17021f_20.conduct = .yes) ∧
    (review check_673cae17021f_20 e = .conflict ↔ eligible check_673cae17021f_20 e ∧
      e.confirms check_673cae17021f_20.conduct = .yes ∧ e.refutes check_673cae17021f_20.conduct = .yes) :=
  outcomes check_673cae17021f_20 e
example : tests check_673cae17021f_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第九条（节选）　在清真食品生产经营场所不得存放有清真饮食习惯的少数民族禁忌的食品。
禁止事项正反记录核对
-/
def check_f4a70640f0d7_9 : Rule :=
  ⟨"在清真食品生产经营场所", .ban, "存放有清真饮食习惯的少数民族禁忌的食品"⟩
theorem rule_f4a70640f0d7_9 (e : Evidence) :
    (review check_f4a70640f0d7_9 e = present check_f4a70640f0d7_9.mode ↔ eligible check_f4a70640f0d7_9 e ∧
      e.confirms check_f4a70640f0d7_9.conduct = .yes ∧ e.refutes check_f4a70640f0d7_9.conduct = .no) ∧
    (review check_f4a70640f0d7_9 e = absent check_f4a70640f0d7_9.mode ↔ eligible check_f4a70640f0d7_9 e ∧
      e.confirms check_f4a70640f0d7_9.conduct = .no ∧ e.refutes check_f4a70640f0d7_9.conduct = .yes) ∧
    (review check_f4a70640f0d7_9 e = .conflict ↔ eligible check_f4a70640f0d7_9 e ∧
      e.confirms check_f4a70640f0d7_9.conduct = .yes ∧ e.refutes check_f4a70640f0d7_9.conduct = .yes) :=
  outcomes check_f4a70640f0d7_9 e
example : tests check_f4a70640f0d7_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
