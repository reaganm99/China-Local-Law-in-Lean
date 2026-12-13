import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第十五条（节选）　对不符合以上要求的地方性法规案，有关工作机构可以建议提案人补充完善后重新报送。
可选事项正反记录核对
-/
def check_ce7feb9a3e25_15 : Rule :=
  ⟨"对不符合以上要求的地方性法规案，有关工作机构", .choice, "建议提案人补充完善后重新报送"⟩
theorem rule_ce7feb9a3e25_15 (e : Evidence) :
    (review check_ce7feb9a3e25_15 e = present check_ce7feb9a3e25_15.mode ↔ eligible check_ce7feb9a3e25_15 e ∧
      e.confirms check_ce7feb9a3e25_15.conduct = .yes ∧ e.refutes check_ce7feb9a3e25_15.conduct = .no) ∧
    (review check_ce7feb9a3e25_15 e = absent check_ce7feb9a3e25_15.mode ↔ eligible check_ce7feb9a3e25_15 e ∧
      e.confirms check_ce7feb9a3e25_15.conduct = .no ∧ e.refutes check_ce7feb9a3e25_15.conduct = .yes) ∧
    (review check_ce7feb9a3e25_15 e = .conflict ↔ eligible check_ce7feb9a3e25_15 e ∧
      e.confirms check_ce7feb9a3e25_15.conduct = .yes ∧ e.refutes check_ce7feb9a3e25_15.conduct = .yes) :=
  outcomes check_ce7feb9a3e25_15 e
example : tests check_ce7feb9a3e25_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第五十七条（节选）　拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_ce7feb9a3e25_57 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会", .choice, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_ce7feb9a3e25_57 (e : Evidence) :
    (review check_ce7feb9a3e25_57 e = present check_ce7feb9a3e25_57.mode ↔ eligible check_ce7feb9a3e25_57 e ∧
      e.confirms check_ce7feb9a3e25_57.conduct = .yes ∧ e.refutes check_ce7feb9a3e25_57.conduct = .no) ∧
    (review check_ce7feb9a3e25_57 e = absent check_ce7feb9a3e25_57.mode ↔ eligible check_ce7feb9a3e25_57 e ∧
      e.confirms check_ce7feb9a3e25_57.conduct = .no ∧ e.refutes check_ce7feb9a3e25_57.conduct = .yes) ∧
    (review check_ce7feb9a3e25_57 e = .conflict ↔ eligible check_ce7feb9a3e25_57 e ∧
      e.confirms check_ce7feb9a3e25_57.conduct = .yes ∧ e.refutes check_ce7feb9a3e25_57.conduct = .yes) :=
  outcomes check_ce7feb9a3e25_57 e
example : tests check_ce7feb9a3e25_57 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第三条（节选）　集中式饮用水水源地保护应当坚持保护优先、科学规划，政府主导、社会参与，综合治理、确保安全的原则。
应为事项正反记录核对
-/
def check_c3ea6ddcb00c_3 : Rule :=
  ⟨"集中式饮用水水源地保护", .duty, "坚持保护优先、科学规划，政府主导、社会参与，综合治理、确保安全的原则"⟩
theorem rule_c3ea6ddcb00c_3 (e : Evidence) :
    (review check_c3ea6ddcb00c_3 e = present check_c3ea6ddcb00c_3.mode ↔ eligible check_c3ea6ddcb00c_3 e ∧
      e.confirms check_c3ea6ddcb00c_3.conduct = .yes ∧ e.refutes check_c3ea6ddcb00c_3.conduct = .no) ∧
    (review check_c3ea6ddcb00c_3 e = absent check_c3ea6ddcb00c_3.mode ↔ eligible check_c3ea6ddcb00c_3 e ∧
      e.confirms check_c3ea6ddcb00c_3.conduct = .no ∧ e.refutes check_c3ea6ddcb00c_3.conduct = .yes) ∧
    (review check_c3ea6ddcb00c_3 e = .conflict ↔ eligible check_c3ea6ddcb00c_3 e ∧
      e.confirms check_c3ea6ddcb00c_3.conduct = .yes ∧ e.refutes check_c3ea6ddcb00c_3.conduct = .yes) :=
  outcomes check_c3ea6ddcb00c_3 e
example : tests check_c3ea6ddcb00c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
