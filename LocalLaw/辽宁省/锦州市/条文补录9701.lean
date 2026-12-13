import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第五条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化锦州实践提供法治保障。
应为事项正反记录核对
-/
def check_66e50e816a9c_5 : Rule :=
  ⟨"立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化锦州实践提供法治保障"⟩
theorem rule_66e50e816a9c_5 (e : Evidence) :
    (review check_66e50e816a9c_5 e = present check_66e50e816a9c_5.mode ↔ eligible check_66e50e816a9c_5 e ∧
      e.confirms check_66e50e816a9c_5.conduct = .yes ∧ e.refutes check_66e50e816a9c_5.conduct = .no) ∧
    (review check_66e50e816a9c_5 e = absent check_66e50e816a9c_5.mode ↔ eligible check_66e50e816a9c_5 e ∧
      e.confirms check_66e50e816a9c_5.conduct = .no ∧ e.refutes check_66e50e816a9c_5.conduct = .yes) ∧
    (review check_66e50e816a9c_5 e = .conflict ↔ eligible check_66e50e816a9c_5 e ∧
      e.confirms check_66e50e816a9c_5.conduct = .yes ∧ e.refutes check_66e50e816a9c_5.conduct = .yes) :=
  outcomes check_66e50e816a9c_5 e
example : tests check_66e50e816a9c_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第八条（节选）　立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_66e50e816a9c_8 : Rule :=
  ⟨"立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_66e50e816a9c_8 (e : Evidence) :
    (review check_66e50e816a9c_8 e = present check_66e50e816a9c_8.mode ↔ eligible check_66e50e816a9c_8 e ∧
      e.confirms check_66e50e816a9c_8.conduct = .yes ∧ e.refutes check_66e50e816a9c_8.conduct = .no) ∧
    (review check_66e50e816a9c_8 e = absent check_66e50e816a9c_8.mode ↔ eligible check_66e50e816a9c_8 e ∧
      e.confirms check_66e50e816a9c_8.conduct = .no ∧ e.refutes check_66e50e816a9c_8.conduct = .yes) ∧
    (review check_66e50e816a9c_8 e = .conflict ↔ eligible check_66e50e816a9c_8 e ∧
      e.confirms check_66e50e816a9c_8.conduct = .yes ∧ e.refutes check_66e50e816a9c_8.conduct = .yes) :=
  outcomes check_66e50e816a9c_8 e
example : tests check_66e50e816a9c_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第十条（节选）　立法应当和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用。
应为事项正反记录核对
-/
def check_66e50e816a9c_10 : Rule :=
  ⟨"立法", .duty, "和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用"⟩
theorem rule_66e50e816a9c_10 (e : Evidence) :
    (review check_66e50e816a9c_10 e = present check_66e50e816a9c_10.mode ↔ eligible check_66e50e816a9c_10 e ∧
      e.confirms check_66e50e816a9c_10.conduct = .yes ∧ e.refutes check_66e50e816a9c_10.conduct = .no) ∧
    (review check_66e50e816a9c_10 e = absent check_66e50e816a9c_10.mode ↔ eligible check_66e50e816a9c_10 e ∧
      e.confirms check_66e50e816a9c_10.conduct = .no ∧ e.refutes check_66e50e816a9c_10.conduct = .yes) ∧
    (review check_66e50e816a9c_10 e = .conflict ↔ eligible check_66e50e816a9c_10 e ∧
      e.confirms check_66e50e816a9c_10.conduct = .yes ∧ e.refutes check_66e50e816a9c_10.conduct = .yes) :=
  outcomes check_66e50e816a9c_10 e
example : tests check_66e50e816a9c_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第三十八条（节选）　常务委员会组成人员应当认真准备审议意见。
应为事项正反记录核对
-/
def check_66e50e816a9c_38 : Rule :=
  ⟨"常务委员会组成人员", .duty, "认真准备审议意见"⟩
theorem rule_66e50e816a9c_38 (e : Evidence) :
    (review check_66e50e816a9c_38 e = present check_66e50e816a9c_38.mode ↔ eligible check_66e50e816a9c_38 e ∧
      e.confirms check_66e50e816a9c_38.conduct = .yes ∧ e.refutes check_66e50e816a9c_38.conduct = .no) ∧
    (review check_66e50e816a9c_38 e = absent check_66e50e816a9c_38.mode ↔ eligible check_66e50e816a9c_38 e ∧
      e.confirms check_66e50e816a9c_38.conduct = .no ∧ e.refutes check_66e50e816a9c_38.conduct = .yes) ∧
    (review check_66e50e816a9c_38 e = .conflict ↔ eligible check_66e50e816a9c_38 e ∧
      e.confirms check_66e50e816a9c_38.conduct = .yes ∧ e.refutes check_66e50e816a9c_38.conduct = .yes) :=
  outcomes check_66e50e816a9c_38 e
example : tests check_66e50e816a9c_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第六十四条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_66e50e816a9c_64 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_66e50e816a9c_64 (e : Evidence) :
    (review check_66e50e816a9c_64 e = present check_66e50e816a9c_64.mode ↔ eligible check_66e50e816a9c_64 e ∧
      e.confirms check_66e50e816a9c_64.conduct = .yes ∧ e.refutes check_66e50e816a9c_64.conduct = .no) ∧
    (review check_66e50e816a9c_64 e = absent check_66e50e816a9c_64.mode ↔ eligible check_66e50e816a9c_64 e ∧
      e.confirms check_66e50e816a9c_64.conduct = .no ∧ e.refutes check_66e50e816a9c_64.conduct = .yes) ∧
    (review check_66e50e816a9c_64 e = .conflict ↔ eligible check_66e50e816a9c_64 e ∧
      e.confirms check_66e50e816a9c_64.conduct = .yes ∧ e.refutes check_66e50e816a9c_64.conduct = .yes) :=
  outcomes check_66e50e816a9c_64 e
example : tests check_66e50e816a9c_64 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
