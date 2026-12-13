import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第七条（节选）　编制村庄规划应当严守生态保护红线，明确自然保护、村民建房管理要求、配套设施建设等基本内容。
应为事项正反记录核对
-/
def check_ae0edef0af31_7 : Rule :=
  ⟨"编制村庄规划", .duty, "严守生态保护红线，明确自然保护、村民建房管理要求、配套设施建设等基本内容"⟩
theorem rule_ae0edef0af31_7 (e : Evidence) :
    (review check_ae0edef0af31_7 e = present check_ae0edef0af31_7.mode ↔ eligible check_ae0edef0af31_7 e ∧
      e.confirms check_ae0edef0af31_7.conduct = .yes ∧ e.refutes check_ae0edef0af31_7.conduct = .no) ∧
    (review check_ae0edef0af31_7 e = absent check_ae0edef0af31_7.mode ↔ eligible check_ae0edef0af31_7 e ∧
      e.confirms check_ae0edef0af31_7.conduct = .no ∧ e.refutes check_ae0edef0af31_7.conduct = .yes) ∧
    (review check_ae0edef0af31_7 e = .conflict ↔ eligible check_ae0edef0af31_7 e ∧
      e.confirms check_ae0edef0af31_7.conduct = .yes ∧ e.refutes check_ae0edef0af31_7.conduct = .yes) :=
  outcomes check_ae0edef0af31_7 e
example : tests check_ae0edef0af31_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第三十九条（节选）　携犬只出户时，应当采取系好牵引带等约束性措施。
应为事项正反记录核对
-/
def check_28ac0bec9152_39 : Rule :=
  ⟨"携犬只出户时，", .duty, "采取系好牵引带等约束性措施"⟩
theorem rule_28ac0bec9152_39 (e : Evidence) :
    (review check_28ac0bec9152_39 e = present check_28ac0bec9152_39.mode ↔ eligible check_28ac0bec9152_39 e ∧
      e.confirms check_28ac0bec9152_39.conduct = .yes ∧ e.refutes check_28ac0bec9152_39.conduct = .no) ∧
    (review check_28ac0bec9152_39 e = absent check_28ac0bec9152_39.mode ↔ eligible check_28ac0bec9152_39 e ∧
      e.confirms check_28ac0bec9152_39.conduct = .no ∧ e.refutes check_28ac0bec9152_39.conduct = .yes) ∧
    (review check_28ac0bec9152_39 e = .conflict ↔ eligible check_28ac0bec9152_39 e ∧
      e.confirms check_28ac0bec9152_39.conduct = .yes ∧ e.refutes check_28ac0bec9152_39.conduct = .yes) :=
  outcomes check_28ac0bec9152_39 e
example : tests check_28ac0bec9152_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第十条（节选）　本条第一款和第二款所列窗口单位、经营场所、公共场所文明行为促进工作成效明显的，有关行业主管部门应当结合工作实际，给予鼓励和支持。
应为事项正反记录核对
-/
def check_f4e8343e0238_10 : Rule :=
  ⟨"本条第一款和第二款所列窗口单位、经营场所、公共场所文明行为促进工作成效明显的，有关行业主管部门", .duty, "结合工作实际，给予鼓励和支持"⟩
theorem rule_f4e8343e0238_10 (e : Evidence) :
    (review check_f4e8343e0238_10 e = present check_f4e8343e0238_10.mode ↔ eligible check_f4e8343e0238_10 e ∧
      e.confirms check_f4e8343e0238_10.conduct = .yes ∧ e.refutes check_f4e8343e0238_10.conduct = .no) ∧
    (review check_f4e8343e0238_10 e = absent check_f4e8343e0238_10.mode ↔ eligible check_f4e8343e0238_10 e ∧
      e.confirms check_f4e8343e0238_10.conduct = .no ∧ e.refutes check_f4e8343e0238_10.conduct = .yes) ∧
    (review check_f4e8343e0238_10 e = .conflict ↔ eligible check_f4e8343e0238_10 e ∧
      e.confirms check_f4e8343e0238_10.conduct = .yes ∧ e.refutes check_f4e8343e0238_10.conduct = .yes) :=
  outcomes check_f4e8343e0238_10 e
example : tests check_f4e8343e0238_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
