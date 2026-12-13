import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第五条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
可选事项正反记录核对
-/
def check_a97c2fdcdf8b_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .choice, "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_a97c2fdcdf8b_5 (e : Evidence) :
    (review check_a97c2fdcdf8b_5 e = present check_a97c2fdcdf8b_5.mode ↔ eligible check_a97c2fdcdf8b_5 e ∧
      e.confirms check_a97c2fdcdf8b_5.conduct = .yes ∧ e.refutes check_a97c2fdcdf8b_5.conduct = .no) ∧
    (review check_a97c2fdcdf8b_5 e = absent check_a97c2fdcdf8b_5.mode ↔ eligible check_a97c2fdcdf8b_5 e ∧
      e.confirms check_a97c2fdcdf8b_5.conduct = .no ∧ e.refutes check_a97c2fdcdf8b_5.conduct = .yes) ∧
    (review check_a97c2fdcdf8b_5 e = .conflict ↔ eligible check_a97c2fdcdf8b_5 e ∧
      e.confirms check_a97c2fdcdf8b_5.conduct = .yes ∧ e.refutes check_a97c2fdcdf8b_5.conduct = .yes) :=
  outcomes check_a97c2fdcdf8b_5 e
example : tests check_a97c2fdcdf8b_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第三条（节选）　大气污染防治应当以改善和提升大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
应为事项正反记录核对
-/
def check_63f46cd41419_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善和提升大气环境质量为目标，坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_63f46cd41419_3 (e : Evidence) :
    (review check_63f46cd41419_3 e = present check_63f46cd41419_3.mode ↔ eligible check_63f46cd41419_3 e ∧
      e.confirms check_63f46cd41419_3.conduct = .yes ∧ e.refutes check_63f46cd41419_3.conduct = .no) ∧
    (review check_63f46cd41419_3 e = absent check_63f46cd41419_3.mode ↔ eligible check_63f46cd41419_3 e ∧
      e.confirms check_63f46cd41419_3.conduct = .no ∧ e.refutes check_63f46cd41419_3.conduct = .yes) ∧
    (review check_63f46cd41419_3 e = .conflict ↔ eligible check_63f46cd41419_3 e ∧
      e.confirms check_63f46cd41419_3.conduct = .yes ∧ e.refutes check_63f46cd41419_3.conduct = .yes) :=
  outcomes check_63f46cd41419_3 e
example : tests check_63f46cd41419_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第七条（节选）　户外广告设置专项规划应当在批准后及时公布。
应为事项正反记录核对
-/
def check_5385b59c8073_7 : Rule :=
  ⟨"户外广告设置专项规划", .duty, "在批准后及时公布"⟩
theorem rule_5385b59c8073_7 (e : Evidence) :
    (review check_5385b59c8073_7 e = present check_5385b59c8073_7.mode ↔ eligible check_5385b59c8073_7 e ∧
      e.confirms check_5385b59c8073_7.conduct = .yes ∧ e.refutes check_5385b59c8073_7.conduct = .no) ∧
    (review check_5385b59c8073_7 e = absent check_5385b59c8073_7.mode ↔ eligible check_5385b59c8073_7 e ∧
      e.confirms check_5385b59c8073_7.conduct = .no ∧ e.refutes check_5385b59c8073_7.conduct = .yes) ∧
    (review check_5385b59c8073_7 e = .conflict ↔ eligible check_5385b59c8073_7 e ∧
      e.confirms check_5385b59c8073_7.conduct = .yes ∧ e.refutes check_5385b59c8073_7.conduct = .yes) :=
  outcomes check_5385b59c8073_7 e
example : tests check_5385b59c8073_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
