import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第二十一条（节选）　越城区人民政府应当按照整体保护的要求，完善街巷、步道、桥梁等市政设施，推进各历史文化街区和历史地段之间风貌、形态、文化等元素的联系。
应为事项正反记录核对
-/
def check_d94837381a7b_21 : Rule :=
  ⟨"越城区人民政府", .duty, "按照整体保护的要求，完善街巷、步道、桥梁等市政设施，推进各历史文化街区和历史地段之间风貌、形态、文化等元素的联系"⟩
theorem rule_d94837381a7b_21 (e : Evidence) :
    (review check_d94837381a7b_21 e = present check_d94837381a7b_21.mode ↔ eligible check_d94837381a7b_21 e ∧
      e.confirms check_d94837381a7b_21.conduct = .yes ∧ e.refutes check_d94837381a7b_21.conduct = .no) ∧
    (review check_d94837381a7b_21 e = absent check_d94837381a7b_21.mode ↔ eligible check_d94837381a7b_21 e ∧
      e.confirms check_d94837381a7b_21.conduct = .no ∧ e.refutes check_d94837381a7b_21.conduct = .yes) ∧
    (review check_d94837381a7b_21 e = .conflict ↔ eligible check_d94837381a7b_21 e ∧
      e.confirms check_d94837381a7b_21.conduct = .yes ∧ e.refutes check_d94837381a7b_21.conduct = .yes) :=
  outcomes check_d94837381a7b_21 e
example : tests check_d94837381a7b_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第四十六条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_1d643f0b43b8_46 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_1d643f0b43b8_46 (e : Evidence) :
    (review check_1d643f0b43b8_46 e = present check_1d643f0b43b8_46.mode ↔ eligible check_1d643f0b43b8_46 e ∧
      e.confirms check_1d643f0b43b8_46.conduct = .yes ∧ e.refutes check_1d643f0b43b8_46.conduct = .no) ∧
    (review check_1d643f0b43b8_46 e = absent check_1d643f0b43b8_46.mode ↔ eligible check_1d643f0b43b8_46 e ∧
      e.confirms check_1d643f0b43b8_46.conduct = .no ∧ e.refutes check_1d643f0b43b8_46.conduct = .yes) ∧
    (review check_1d643f0b43b8_46 e = .conflict ↔ eligible check_1d643f0b43b8_46 e ∧
      e.confirms check_1d643f0b43b8_46.conduct = .yes ∧ e.refutes check_1d643f0b43b8_46.conduct = .yes) :=
  outcomes check_1d643f0b43b8_46 e
example : tests check_1d643f0b43b8_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第二十五条（节选）　业主委员会应当在任期届满前六十日组织召开业主大会会议进行换届选举，并书面报告街道办事处、乡镇人民政府。
应为事项正反记录核对
-/
def check_c234ef54cf3c_25 : Rule :=
  ⟨"业主委员会", .duty, "在任期届满前六十日组织召开业主大会会议进行换届选举，并书面报告街道办事处、乡镇人民政府"⟩
theorem rule_c234ef54cf3c_25 (e : Evidence) :
    (review check_c234ef54cf3c_25 e = present check_c234ef54cf3c_25.mode ↔ eligible check_c234ef54cf3c_25 e ∧
      e.confirms check_c234ef54cf3c_25.conduct = .yes ∧ e.refutes check_c234ef54cf3c_25.conduct = .no) ∧
    (review check_c234ef54cf3c_25 e = absent check_c234ef54cf3c_25.mode ↔ eligible check_c234ef54cf3c_25 e ∧
      e.confirms check_c234ef54cf3c_25.conduct = .no ∧ e.refutes check_c234ef54cf3c_25.conduct = .yes) ∧
    (review check_c234ef54cf3c_25 e = .conflict ↔ eligible check_c234ef54cf3c_25 e ∧
      e.confirms check_c234ef54cf3c_25.conduct = .yes ∧ e.refutes check_c234ef54cf3c_25.conduct = .yes) :=
  outcomes check_c234ef54cf3c_25 e
example : tests check_c234ef54cf3c_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
