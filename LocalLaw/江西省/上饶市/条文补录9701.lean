import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第十四条（节选）　建设单位应当将验收合格的供水、供电、供气、通信、有线电视等公用事业经营设施设备及其施工图纸，移交给相关专业经营单位维护管理。
应为事项正反记录核对
-/
def check_59faf37ad97a_14 : Rule :=
  ⟨"建设单位", .duty, "将验收合格的供水、供电、供气、通信、有线电视等公用事业经营设施设备及其施工图纸，移交给相关专业经营单位维护管理"⟩
theorem rule_59faf37ad97a_14 (e : Evidence) :
    (review check_59faf37ad97a_14 e = present check_59faf37ad97a_14.mode ↔ eligible check_59faf37ad97a_14 e ∧
      e.confirms check_59faf37ad97a_14.conduct = .yes ∧ e.refutes check_59faf37ad97a_14.conduct = .no) ∧
    (review check_59faf37ad97a_14 e = absent check_59faf37ad97a_14.mode ↔ eligible check_59faf37ad97a_14 e ∧
      e.confirms check_59faf37ad97a_14.conduct = .no ∧ e.refutes check_59faf37ad97a_14.conduct = .yes) ∧
    (review check_59faf37ad97a_14 e = .conflict ↔ eligible check_59faf37ad97a_14 e ∧
      e.confirms check_59faf37ad97a_14.conduct = .yes ∧ e.refutes check_59faf37ad97a_14.conduct = .yes) :=
  outcomes check_59faf37ad97a_14 e
example : tests check_59faf37ad97a_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第十三条（节选）　在城市建成区新建、改建、扩建主次干道，建设单位应当采用低噪声路面技术、材料，减轻噪声污染。
应为事项正反记录核对
-/
def check_8a2ee72a6d2a_13 : Rule :=
  ⟨"在城市建成区新建、改建、扩建主次干道，建设单位", .duty, "采用低噪声路面技术、材料，减轻噪声污染"⟩
theorem rule_8a2ee72a6d2a_13 (e : Evidence) :
    (review check_8a2ee72a6d2a_13 e = present check_8a2ee72a6d2a_13.mode ↔ eligible check_8a2ee72a6d2a_13 e ∧
      e.confirms check_8a2ee72a6d2a_13.conduct = .yes ∧ e.refutes check_8a2ee72a6d2a_13.conduct = .no) ∧
    (review check_8a2ee72a6d2a_13 e = absent check_8a2ee72a6d2a_13.mode ↔ eligible check_8a2ee72a6d2a_13 e ∧
      e.confirms check_8a2ee72a6d2a_13.conduct = .no ∧ e.refutes check_8a2ee72a6d2a_13.conduct = .yes) ∧
    (review check_8a2ee72a6d2a_13 e = .conflict ↔ eligible check_8a2ee72a6d2a_13 e ∧
      e.confirms check_8a2ee72a6d2a_13.conduct = .yes ∧ e.refutes check_8a2ee72a6d2a_13.conduct = .yes) :=
  outcomes check_8a2ee72a6d2a_13 e
example : tests check_8a2ee72a6d2a_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第三条（节选）　燃气安全管理工作应当坚持以人为本、生命至上，安全第一、预防为主，统筹规划、综合治理的原则。
应为事项正反记录核对
-/
def check_b5f1390bb0a3_3 : Rule :=
  ⟨"燃气安全管理工作", .duty, "坚持以人为本、生命至上，安全第一、预防为主，统筹规划、综合治理的原则"⟩
theorem rule_b5f1390bb0a3_3 (e : Evidence) :
    (review check_b5f1390bb0a3_3 e = present check_b5f1390bb0a3_3.mode ↔ eligible check_b5f1390bb0a3_3 e ∧
      e.confirms check_b5f1390bb0a3_3.conduct = .yes ∧ e.refutes check_b5f1390bb0a3_3.conduct = .no) ∧
    (review check_b5f1390bb0a3_3 e = absent check_b5f1390bb0a3_3.mode ↔ eligible check_b5f1390bb0a3_3 e ∧
      e.confirms check_b5f1390bb0a3_3.conduct = .no ∧ e.refutes check_b5f1390bb0a3_3.conduct = .yes) ∧
    (review check_b5f1390bb0a3_3 e = .conflict ↔ eligible check_b5f1390bb0a3_3 e ∧
      e.confirms check_b5f1390bb0a3_3.conduct = .yes ∧ e.refutes check_b5f1390bb0a3_3.conduct = .yes) :=
  outcomes check_b5f1390bb0a3_3 e
example : tests check_b5f1390bb0a3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第六十七条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_fd807b6b9127_67 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_fd807b6b9127_67 (e : Evidence) :
    (review check_fd807b6b9127_67 e = present check_fd807b6b9127_67.mode ↔ eligible check_fd807b6b9127_67 e ∧
      e.confirms check_fd807b6b9127_67.conduct = .yes ∧ e.refutes check_fd807b6b9127_67.conduct = .no) ∧
    (review check_fd807b6b9127_67 e = absent check_fd807b6b9127_67.mode ↔ eligible check_fd807b6b9127_67 e ∧
      e.confirms check_fd807b6b9127_67.conduct = .no ∧ e.refutes check_fd807b6b9127_67.conduct = .yes) ∧
    (review check_fd807b6b9127_67 e = .conflict ↔ eligible check_fd807b6b9127_67 e ∧
      e.confirms check_fd807b6b9127_67.conduct = .yes ∧ e.refutes check_fd807b6b9127_67.conduct = .yes) :=
  outcomes check_fd807b6b9127_67 e
example : tests check_fd807b6b9127_67 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第二十四条（节选）　建设项目应当与该项目内所配套的道路、停车场所、公交场站、人行过街设施等交通基础设施同步规划、同步设计、同步建设、同步验收、同步投入使用。
应为事项正反记录核对
-/
def check_5d7f81370d13_24 : Rule :=
  ⟨"建设项目", .duty, "与该项目内所配套的道路、停车场所、公交场站、人行过街设施等交通基础设施同步规划、同步设计、同步建设、同步验收、同步投入使用"⟩
theorem rule_5d7f81370d13_24 (e : Evidence) :
    (review check_5d7f81370d13_24 e = present check_5d7f81370d13_24.mode ↔ eligible check_5d7f81370d13_24 e ∧
      e.confirms check_5d7f81370d13_24.conduct = .yes ∧ e.refutes check_5d7f81370d13_24.conduct = .no) ∧
    (review check_5d7f81370d13_24 e = absent check_5d7f81370d13_24.mode ↔ eligible check_5d7f81370d13_24 e ∧
      e.confirms check_5d7f81370d13_24.conduct = .no ∧ e.refutes check_5d7f81370d13_24.conduct = .yes) ∧
    (review check_5d7f81370d13_24 e = .conflict ↔ eligible check_5d7f81370d13_24 e ∧
      e.confirms check_5d7f81370d13_24.conduct = .yes ∧ e.refutes check_5d7f81370d13_24.conduct = .yes) :=
  outcomes check_5d7f81370d13_24 e
example : tests check_5d7f81370d13_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
