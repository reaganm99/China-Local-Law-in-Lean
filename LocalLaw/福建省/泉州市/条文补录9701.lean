import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第三条（节选）　孤独症儿童关爱服务应当坚持最有利于儿童的原则，建立党委领导、政府主导、部门协同、家庭和机构各尽其责、全社会共同参与的工作机制，完善以早发现干预、医康教融合为重点的孤独症儿童关爱服务体系，根据经济社会发展实际情况，逐步提高关爱服务水平。
应为事项正反记录核对
-/
def check_1cb202aeb7f6_3 : Rule :=
  ⟨"孤独症儿童关爱服务", .duty, "坚持最有利于儿童的原则，建立党委领导、政府主导、部门协同、家庭和机构各尽其责、全社会共同参与的工作机制，完善以早发现干预、医康教融合为重点的孤独症儿童关爱服务体系，根据经济社会发展实际情况，逐步提高关爱服务水平"⟩
theorem rule_1cb202aeb7f6_3 (e : Evidence) :
    (review check_1cb202aeb7f6_3 e = present check_1cb202aeb7f6_3.mode ↔ eligible check_1cb202aeb7f6_3 e ∧
      e.confirms check_1cb202aeb7f6_3.conduct = .yes ∧ e.refutes check_1cb202aeb7f6_3.conduct = .no) ∧
    (review check_1cb202aeb7f6_3 e = absent check_1cb202aeb7f6_3.mode ↔ eligible check_1cb202aeb7f6_3 e ∧
      e.confirms check_1cb202aeb7f6_3.conduct = .no ∧ e.refutes check_1cb202aeb7f6_3.conduct = .yes) ∧
    (review check_1cb202aeb7f6_3 e = .conflict ↔ eligible check_1cb202aeb7f6_3 e ∧
      e.confirms check_1cb202aeb7f6_3.conduct = .yes ∧ e.refutes check_1cb202aeb7f6_3.conduct = .yes) :=
  outcomes check_1cb202aeb7f6_3 e
example : tests check_1cb202aeb7f6_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第六条（节选）　父母或者其他监护人是孤独症儿童健康第一责任人，应当关爱、鼓励、帮助孤独症儿童，为孤独症儿童提供生活、健康、安全等方面的保障，创造包容、和睦、温馨的家庭环境。
应为事项正反记录核对
-/
def check_1cb202aeb7f6_6 : Rule :=
  ⟨"父母或者其他监护人是孤独症儿童健康第一责任人，", .duty, "关爱、鼓励、帮助孤独症儿童，为孤独症儿童提供生活、健康、安全等方面的保障，创造包容、和睦、温馨的家庭环境"⟩
theorem rule_1cb202aeb7f6_6 (e : Evidence) :
    (review check_1cb202aeb7f6_6 e = present check_1cb202aeb7f6_6.mode ↔ eligible check_1cb202aeb7f6_6 e ∧
      e.confirms check_1cb202aeb7f6_6.conduct = .yes ∧ e.refutes check_1cb202aeb7f6_6.conduct = .no) ∧
    (review check_1cb202aeb7f6_6 e = absent check_1cb202aeb7f6_6.mode ↔ eligible check_1cb202aeb7f6_6 e ∧
      e.confirms check_1cb202aeb7f6_6.conduct = .no ∧ e.refutes check_1cb202aeb7f6_6.conduct = .yes) ∧
    (review check_1cb202aeb7f6_6 e = .conflict ↔ eligible check_1cb202aeb7f6_6 e ∧
      e.confirms check_1cb202aeb7f6_6.conduct = .yes ∧ e.refutes check_1cb202aeb7f6_6.conduct = .yes) :=
  outcomes check_1cb202aeb7f6_6 e
example : tests check_1cb202aeb7f6_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第二十五条（节选）　公共管理机构应当在行政审批、证明事项、信用修复等领域推行信用承诺制。
应为事项正反记录核对
-/
def check_c3f7e276aea0_25 : Rule :=
  ⟨"公共管理机构", .duty, "在行政审批、证明事项、信用修复等领域推行信用承诺制"⟩
theorem rule_c3f7e276aea0_25 (e : Evidence) :
    (review check_c3f7e276aea0_25 e = present check_c3f7e276aea0_25.mode ↔ eligible check_c3f7e276aea0_25 e ∧
      e.confirms check_c3f7e276aea0_25.conduct = .yes ∧ e.refutes check_c3f7e276aea0_25.conduct = .no) ∧
    (review check_c3f7e276aea0_25 e = absent check_c3f7e276aea0_25.mode ↔ eligible check_c3f7e276aea0_25 e ∧
      e.confirms check_c3f7e276aea0_25.conduct = .no ∧ e.refutes check_c3f7e276aea0_25.conduct = .yes) ∧
    (review check_c3f7e276aea0_25 e = .conflict ↔ eligible check_c3f7e276aea0_25 e ∧
      e.confirms check_c3f7e276aea0_25.conduct = .yes ∧ e.refutes check_c3f7e276aea0_25.conduct = .yes) :=
  outcomes check_c3f7e276aea0_25 e
example : tests check_c3f7e276aea0_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
