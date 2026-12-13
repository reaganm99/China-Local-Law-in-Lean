import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第六十二条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_9b09218cc756_62 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_9b09218cc756_62 (e : Evidence) :
    (review check_9b09218cc756_62 e = present check_9b09218cc756_62.mode ↔ eligible check_9b09218cc756_62 e ∧
      e.confirms check_9b09218cc756_62.conduct = .yes ∧ e.refutes check_9b09218cc756_62.conduct = .no) ∧
    (review check_9b09218cc756_62 e = absent check_9b09218cc756_62.mode ↔ eligible check_9b09218cc756_62 e ∧
      e.confirms check_9b09218cc756_62.conduct = .no ∧ e.refutes check_9b09218cc756_62.conduct = .yes) ∧
    (review check_9b09218cc756_62 e = .conflict ↔ eligible check_9b09218cc756_62 e ∧
      e.confirms check_9b09218cc756_62.conduct = .yes ∧ e.refutes check_9b09218cc756_62.conduct = .yes) :=
  outcomes check_9b09218cc756_62 e
example : tests check_9b09218cc756_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第十三条（节选）　承担机动车排放控制系统维修的单位应当与交通运输主管部门联网，实时报送车辆排放控制系统维修信息。
应为事项正反记录核对
-/
def check_ff0cf2901f4f_13 : Rule :=
  ⟨"承担机动车排放控制系统维修的单位", .duty, "与交通运输主管部门联网，实时报送车辆排放控制系统维修信息"⟩
theorem rule_ff0cf2901f4f_13 (e : Evidence) :
    (review check_ff0cf2901f4f_13 e = present check_ff0cf2901f4f_13.mode ↔ eligible check_ff0cf2901f4f_13 e ∧
      e.confirms check_ff0cf2901f4f_13.conduct = .yes ∧ e.refutes check_ff0cf2901f4f_13.conduct = .no) ∧
    (review check_ff0cf2901f4f_13 e = absent check_ff0cf2901f4f_13.mode ↔ eligible check_ff0cf2901f4f_13 e ∧
      e.confirms check_ff0cf2901f4f_13.conduct = .no ∧ e.refutes check_ff0cf2901f4f_13.conduct = .yes) ∧
    (review check_ff0cf2901f4f_13 e = .conflict ↔ eligible check_ff0cf2901f4f_13 e ∧
      e.confirms check_ff0cf2901f4f_13.conduct = .yes ∧ e.refutes check_ff0cf2901f4f_13.conduct = .yes) :=
  outcomes check_ff0cf2901f4f_13 e
example : tests check_ff0cf2901f4f_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第十八条（节选）　建筑装饰装修行业应当推广使用符合环境标志产品技术要求的建筑涂料及产品，减少挥发性有机物排放。
应为事项正反记录核对
-/
def check_ff0cf2901f4f_18 : Rule :=
  ⟨"建筑装饰装修行业", .duty, "推广使用符合环境标志产品技术要求的建筑涂料及产品，减少挥发性有机物排放"⟩
theorem rule_ff0cf2901f4f_18 (e : Evidence) :
    (review check_ff0cf2901f4f_18 e = present check_ff0cf2901f4f_18.mode ↔ eligible check_ff0cf2901f4f_18 e ∧
      e.confirms check_ff0cf2901f4f_18.conduct = .yes ∧ e.refutes check_ff0cf2901f4f_18.conduct = .no) ∧
    (review check_ff0cf2901f4f_18 e = absent check_ff0cf2901f4f_18.mode ↔ eligible check_ff0cf2901f4f_18 e ∧
      e.confirms check_ff0cf2901f4f_18.conduct = .no ∧ e.refutes check_ff0cf2901f4f_18.conduct = .yes) ∧
    (review check_ff0cf2901f4f_18 e = .conflict ↔ eligible check_ff0cf2901f4f_18 e ∧
      e.confirms check_ff0cf2901f4f_18.conduct = .yes ∧ e.refutes check_ff0cf2901f4f_18.conduct = .yes) :=
  outcomes check_ff0cf2901f4f_18 e
example : tests check_ff0cf2901f4f_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第四条（节选）　婺剧保护传承发展应当以社会主义核心价值观为引领，坚持政府主导、社会参与、守正创新、服务人民的原则。
应为事项正反记录核对
-/
def check_cf9ac6fcf076_4 : Rule :=
  ⟨"婺剧保护传承发展", .duty, "以社会主义核心价值观为引领，坚持政府主导、社会参与、守正创新、服务人民的原则"⟩
theorem rule_cf9ac6fcf076_4 (e : Evidence) :
    (review check_cf9ac6fcf076_4 e = present check_cf9ac6fcf076_4.mode ↔ eligible check_cf9ac6fcf076_4 e ∧
      e.confirms check_cf9ac6fcf076_4.conduct = .yes ∧ e.refutes check_cf9ac6fcf076_4.conduct = .no) ∧
    (review check_cf9ac6fcf076_4 e = absent check_cf9ac6fcf076_4.mode ↔ eligible check_cf9ac6fcf076_4 e ∧
      e.confirms check_cf9ac6fcf076_4.conduct = .no ∧ e.refutes check_cf9ac6fcf076_4.conduct = .yes) ∧
    (review check_cf9ac6fcf076_4 e = .conflict ↔ eligible check_cf9ac6fcf076_4 e ∧
      e.confirms check_cf9ac6fcf076_4.conduct = .yes ∧ e.refutes check_cf9ac6fcf076_4.conduct = .yes) :=
  outcomes check_cf9ac6fcf076_4 e
example : tests check_cf9ac6fcf076_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、分工负责、社会参与、系统推进、奖惩结合的原则，形成文明建设长效机制。
应为事项正反记录核对
-/
def check_801df106f9dd_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持以人为本、分工负责、社会参与、系统推进、奖惩结合的原则，形成文明建设长效机制"⟩
theorem rule_801df106f9dd_3 (e : Evidence) :
    (review check_801df106f9dd_3 e = present check_801df106f9dd_3.mode ↔ eligible check_801df106f9dd_3 e ∧
      e.confirms check_801df106f9dd_3.conduct = .yes ∧ e.refutes check_801df106f9dd_3.conduct = .no) ∧
    (review check_801df106f9dd_3 e = absent check_801df106f9dd_3.mode ↔ eligible check_801df106f9dd_3 e ∧
      e.confirms check_801df106f9dd_3.conduct = .no ∧ e.refutes check_801df106f9dd_3.conduct = .yes) ∧
    (review check_801df106f9dd_3 e = .conflict ↔ eligible check_801df106f9dd_3 e ∧
      e.confirms check_801df106f9dd_3.conduct = .yes ∧ e.refutes check_801df106f9dd_3.conduct = .yes) :=
  outcomes check_801df106f9dd_3 e
example : tests check_801df106f9dd_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
