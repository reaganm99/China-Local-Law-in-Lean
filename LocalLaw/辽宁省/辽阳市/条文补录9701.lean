import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第四条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化辽阳实践提供法治保障。
应为事项正反记录核对
-/
def check_4aa6790e2e10_4 : Rule :=
  ⟨"立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化辽阳实践提供法治保障"⟩
theorem rule_4aa6790e2e10_4 (e : Evidence) :
    (review check_4aa6790e2e10_4 e = present check_4aa6790e2e10_4.mode ↔ eligible check_4aa6790e2e10_4 e ∧
      e.confirms check_4aa6790e2e10_4.conduct = .yes ∧ e.refutes check_4aa6790e2e10_4.conduct = .no) ∧
    (review check_4aa6790e2e10_4 e = absent check_4aa6790e2e10_4.mode ↔ eligible check_4aa6790e2e10_4 e ∧
      e.confirms check_4aa6790e2e10_4.conduct = .no ∧ e.refutes check_4aa6790e2e10_4.conduct = .yes) ∧
    (review check_4aa6790e2e10_4 e = .conflict ↔ eligible check_4aa6790e2e10_4 e ∧
      e.confirms check_4aa6790e2e10_4.conduct = .yes ∧ e.refutes check_4aa6790e2e10_4.conduct = .yes) :=
  outcomes check_4aa6790e2e10_4 e
example : tests check_4aa6790e2e10_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第七条（节选）　立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_4aa6790e2e10_7 : Rule :=
  ⟨"立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_4aa6790e2e10_7 (e : Evidence) :
    (review check_4aa6790e2e10_7 e = present check_4aa6790e2e10_7.mode ↔ eligible check_4aa6790e2e10_7 e ∧
      e.confirms check_4aa6790e2e10_7.conduct = .yes ∧ e.refutes check_4aa6790e2e10_7.conduct = .no) ∧
    (review check_4aa6790e2e10_7 e = absent check_4aa6790e2e10_7.mode ↔ eligible check_4aa6790e2e10_7 e ∧
      e.confirms check_4aa6790e2e10_7.conduct = .no ∧ e.refutes check_4aa6790e2e10_7.conduct = .yes) ∧
    (review check_4aa6790e2e10_7 e = .conflict ↔ eligible check_4aa6790e2e10_7 e ∧
      e.confirms check_4aa6790e2e10_7.conduct = .yes ∧ e.refutes check_4aa6790e2e10_7.conduct = .yes) :=
  outcomes check_4aa6790e2e10_7 e
example : tests check_4aa6790e2e10_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第九条（节选）　立法应当和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用。
应为事项正反记录核对
-/
def check_4aa6790e2e10_9 : Rule :=
  ⟨"立法", .duty, "和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用"⟩
theorem rule_4aa6790e2e10_9 (e : Evidence) :
    (review check_4aa6790e2e10_9 e = present check_4aa6790e2e10_9.mode ↔ eligible check_4aa6790e2e10_9 e ∧
      e.confirms check_4aa6790e2e10_9.conduct = .yes ∧ e.refutes check_4aa6790e2e10_9.conduct = .no) ∧
    (review check_4aa6790e2e10_9 e = absent check_4aa6790e2e10_9.mode ↔ eligible check_4aa6790e2e10_9 e ∧
      e.confirms check_4aa6790e2e10_9.conduct = .no ∧ e.refutes check_4aa6790e2e10_9.conduct = .yes) ∧
    (review check_4aa6790e2e10_9 e = .conflict ↔ eligible check_4aa6790e2e10_9 e ∧
      e.confirms check_4aa6790e2e10_9.conduct = .yes ∧ e.refutes check_4aa6790e2e10_9.conduct = .yes) :=
  outcomes check_4aa6790e2e10_9 e
example : tests check_4aa6790e2e10_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第七十八条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_4aa6790e2e10_78 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_4aa6790e2e10_78 (e : Evidence) :
    (review check_4aa6790e2e10_78 e = present check_4aa6790e2e10_78.mode ↔ eligible check_4aa6790e2e10_78 e ∧
      e.confirms check_4aa6790e2e10_78.conduct = .yes ∧ e.refutes check_4aa6790e2e10_78.conduct = .no) ∧
    (review check_4aa6790e2e10_78 e = absent check_4aa6790e2e10_78.mode ↔ eligible check_4aa6790e2e10_78 e ∧
      e.confirms check_4aa6790e2e10_78.conduct = .no ∧ e.refutes check_4aa6790e2e10_78.conduct = .yes) ∧
    (review check_4aa6790e2e10_78 e = .conflict ↔ eligible check_4aa6790e2e10_78 e ∧
      e.confirms check_4aa6790e2e10_78.conduct = .yes ∧ e.refutes check_4aa6790e2e10_78.conduct = .yes) :=
  outcomes check_4aa6790e2e10_78 e
example : tests check_4aa6790e2e10_78 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
