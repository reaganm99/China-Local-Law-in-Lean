import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第十一条（节选）　本条例实施后新安装的乘客电梯，建设单位应当实现电梯轿厢内公共移动通信网络信号覆盖，并在电梯机房内安装满足电梯安全运行需要的空气调节器。
应为事项正反记录核对
-/
def check_6ff06faa899d_11 : Rule :=
  ⟨"本条例实施后新安装的乘客电梯，建设单位", .duty, "实现电梯轿厢内公共移动通信网络信号覆盖，并在电梯机房内安装满足电梯安全运行需要的空气调节器"⟩
theorem rule_6ff06faa899d_11 (e : Evidence) :
    (review check_6ff06faa899d_11 e = present check_6ff06faa899d_11.mode ↔ eligible check_6ff06faa899d_11 e ∧
      e.confirms check_6ff06faa899d_11.conduct = .yes ∧ e.refutes check_6ff06faa899d_11.conduct = .no) ∧
    (review check_6ff06faa899d_11 e = absent check_6ff06faa899d_11.mode ↔ eligible check_6ff06faa899d_11 e ∧
      e.confirms check_6ff06faa899d_11.conduct = .no ∧ e.refutes check_6ff06faa899d_11.conduct = .yes) ∧
    (review check_6ff06faa899d_11 e = .conflict ↔ eligible check_6ff06faa899d_11 e ∧
      e.confirms check_6ff06faa899d_11.conduct = .yes ∧ e.refutes check_6ff06faa899d_11.conduct = .yes) :=
  outcomes check_6ff06faa899d_11 e
example : tests check_6ff06faa899d_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
