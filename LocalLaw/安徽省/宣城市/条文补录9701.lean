import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第七条（节选）　城市管理委员会对城市管理重要事项作出的决议，政府相关部门和单位应当遵守和执行。
应为事项正反记录核对
-/
def check_48202f8019e7_7 : Rule :=
  ⟨"城市管理委员会对城市管理重要事项作出的决议，政府相关部门和单位", .duty, "遵守和执行"⟩
theorem rule_48202f8019e7_7 (e : Evidence) :
    (review check_48202f8019e7_7 e = present check_48202f8019e7_7.mode ↔ eligible check_48202f8019e7_7 e ∧
      e.confirms check_48202f8019e7_7.conduct = .yes ∧ e.refutes check_48202f8019e7_7.conduct = .no) ∧
    (review check_48202f8019e7_7 e = absent check_48202f8019e7_7.mode ↔ eligible check_48202f8019e7_7 e ∧
      e.confirms check_48202f8019e7_7.conduct = .no ∧ e.refutes check_48202f8019e7_7.conduct = .yes) ∧
    (review check_48202f8019e7_7 e = .conflict ↔ eligible check_48202f8019e7_7 e ∧
      e.confirms check_48202f8019e7_7.conduct = .yes ∧ e.refutes check_48202f8019e7_7.conduct = .yes) :=
  outcomes check_48202f8019e7_7 e
example : tests check_48202f8019e7_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第十二条（节选）　国有建设用地使用权竞得人签订出让合同时，应当同时与县级民政部门签订新建居住区项目养老服务设施移交协议。
应为事项正反记录核对
-/
def check_045075261cb0_12 : Rule :=
  ⟨"国有建设用地使用权竞得人签订出让合同时，", .duty, "同时与县级民政部门签订新建居住区项目养老服务设施移交协议"⟩
theorem rule_045075261cb0_12 (e : Evidence) :
    (review check_045075261cb0_12 e = present check_045075261cb0_12.mode ↔ eligible check_045075261cb0_12 e ∧
      e.confirms check_045075261cb0_12.conduct = .yes ∧ e.refutes check_045075261cb0_12.conduct = .no) ∧
    (review check_045075261cb0_12 e = absent check_045075261cb0_12.mode ↔ eligible check_045075261cb0_12 e ∧
      e.confirms check_045075261cb0_12.conduct = .no ∧ e.refutes check_045075261cb0_12.conduct = .yes) ∧
    (review check_045075261cb0_12 e = .conflict ↔ eligible check_045075261cb0_12 e ∧
      e.confirms check_045075261cb0_12.conduct = .yes ∧ e.refutes check_045075261cb0_12.conduct = .yes) :=
  outcomes check_045075261cb0_12 e
example : tests check_045075261cb0_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第二十三条（节选）　在风景区内从事经营服务活动的单位和个人，应当在指定的地点，按照核定的营业范围从事经营活动。
应为事项正反记录核对
-/
def check_44669932dc69_23 : Rule :=
  ⟨"在风景区内从事经营服务活动的单位和个人，", .duty, "在指定的地点，按照核定的营业范围从事经营活动"⟩
theorem rule_44669932dc69_23 (e : Evidence) :
    (review check_44669932dc69_23 e = present check_44669932dc69_23.mode ↔ eligible check_44669932dc69_23 e ∧
      e.confirms check_44669932dc69_23.conduct = .yes ∧ e.refutes check_44669932dc69_23.conduct = .no) ∧
    (review check_44669932dc69_23 e = absent check_44669932dc69_23.mode ↔ eligible check_44669932dc69_23 e ∧
      e.confirms check_44669932dc69_23.conduct = .no ∧ e.refutes check_44669932dc69_23.conduct = .yes) ∧
    (review check_44669932dc69_23 e = .conflict ↔ eligible check_44669932dc69_23 e ∧
      e.confirms check_44669932dc69_23.conduct = .yes ∧ e.refutes check_44669932dc69_23.conduct = .yes) :=
  outcomes check_44669932dc69_23 e
example : tests check_44669932dc69_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文节选
第十一条（节选）　电梯未明确使用单位的，不得投入使用。
禁止事项正反记录核对
-/
def check_4bb4480c8135_11 : Rule :=
  ⟨"电梯未明确使用单位的，", .ban, "投入使用"⟩
theorem rule_4bb4480c8135_11 (e : Evidence) :
    (review check_4bb4480c8135_11 e = present check_4bb4480c8135_11.mode ↔ eligible check_4bb4480c8135_11 e ∧
      e.confirms check_4bb4480c8135_11.conduct = .yes ∧ e.refutes check_4bb4480c8135_11.conduct = .no) ∧
    (review check_4bb4480c8135_11 e = absent check_4bb4480c8135_11.mode ↔ eligible check_4bb4480c8135_11 e ∧
      e.confirms check_4bb4480c8135_11.conduct = .no ∧ e.refutes check_4bb4480c8135_11.conduct = .yes) ∧
    (review check_4bb4480c8135_11 e = .conflict ↔ eligible check_4bb4480c8135_11 e ∧
      e.confirms check_4bb4480c8135_11.conduct = .yes ∧ e.refutes check_4bb4480c8135_11.conduct = .yes) :=
  outcomes check_4bb4480c8135_11 e
example : tests check_4bb4480c8135_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文节选
第十三条（节选）　安全评估后继续使用满五年的，应当再次进行安全评估。
应为事项正反记录核对
-/
def check_4bb4480c8135_13 : Rule :=
  ⟨"安全评估后继续使用满五年的，", .duty, "再次进行安全评估"⟩
theorem rule_4bb4480c8135_13 (e : Evidence) :
    (review check_4bb4480c8135_13 e = present check_4bb4480c8135_13.mode ↔ eligible check_4bb4480c8135_13 e ∧
      e.confirms check_4bb4480c8135_13.conduct = .yes ∧ e.refutes check_4bb4480c8135_13.conduct = .no) ∧
    (review check_4bb4480c8135_13 e = absent check_4bb4480c8135_13.mode ↔ eligible check_4bb4480c8135_13 e ∧
      e.confirms check_4bb4480c8135_13.conduct = .no ∧ e.refutes check_4bb4480c8135_13.conduct = .yes) ∧
    (review check_4bb4480c8135_13 e = .conflict ↔ eligible check_4bb4480c8135_13 e ∧
      e.confirms check_4bb4480c8135_13.conduct = .yes ∧ e.refutes check_4bb4480c8135_13.conduct = .yes) :=
  outcomes check_4bb4480c8135_13 e
example : tests check_4bb4480c8135_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
