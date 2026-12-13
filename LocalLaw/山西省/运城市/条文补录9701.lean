import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第五条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市经济社会高质量发展提供法治保障。
应为事项正反记录核对
-/
def check_5da7cfe53458_5 : Rule :=
  ⟨"地方立法", .duty, "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市经济社会高质量发展提供法治保障"⟩
theorem rule_5da7cfe53458_5 (e : Evidence) :
    (review check_5da7cfe53458_5 e = present check_5da7cfe53458_5.mode ↔ eligible check_5da7cfe53458_5 e ∧
      e.confirms check_5da7cfe53458_5.conduct = .yes ∧ e.refutes check_5da7cfe53458_5.conduct = .no) ∧
    (review check_5da7cfe53458_5 e = absent check_5da7cfe53458_5.mode ↔ eligible check_5da7cfe53458_5 e ∧
      e.confirms check_5da7cfe53458_5.conduct = .no ∧ e.refutes check_5da7cfe53458_5.conduct = .yes) ∧
    (review check_5da7cfe53458_5 e = .conflict ↔ eligible check_5da7cfe53458_5 e ∧
      e.confirms check_5da7cfe53458_5.conduct = .yes ∧ e.refutes check_5da7cfe53458_5.conduct = .yes) :=
  outcomes check_5da7cfe53458_5 e
example : tests check_5da7cfe53458_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第三十九条（节选）　组成人员可以对法规草案的有关问题进行调查研究。
可选事项正反记录核对
-/
def check_5da7cfe53458_39 : Rule :=
  ⟨"组成人员", .choice, "对法规草案的有关问题进行调查研究"⟩
theorem rule_5da7cfe53458_39 (e : Evidence) :
    (review check_5da7cfe53458_39 e = present check_5da7cfe53458_39.mode ↔ eligible check_5da7cfe53458_39 e ∧
      e.confirms check_5da7cfe53458_39.conduct = .yes ∧ e.refutes check_5da7cfe53458_39.conduct = .no) ∧
    (review check_5da7cfe53458_39 e = absent check_5da7cfe53458_39.mode ↔ eligible check_5da7cfe53458_39 e ∧
      e.confirms check_5da7cfe53458_39.conduct = .no ∧ e.refutes check_5da7cfe53458_39.conduct = .yes) ∧
    (review check_5da7cfe53458_39 e = .conflict ↔ eligible check_5da7cfe53458_39 e ∧
      e.confirms check_5da7cfe53458_39.conduct = .yes ∧ e.refutes check_5da7cfe53458_39.conduct = .yes) :=
  outcomes check_5da7cfe53458_39 e
example : tests check_5da7cfe53458_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第十八条（节选）　搭载六周岁以下未成年人的，应当使用儿童安全座椅。
应为事项正反记录核对
-/
def check_d2a646298fb4_18 : Rule :=
  ⟨"搭载六周岁以下未成年人的，", .duty, "使用儿童安全座椅"⟩
theorem rule_d2a646298fb4_18 (e : Evidence) :
    (review check_d2a646298fb4_18 e = present check_d2a646298fb4_18.mode ↔ eligible check_d2a646298fb4_18 e ∧
      e.confirms check_d2a646298fb4_18.conduct = .yes ∧ e.refutes check_d2a646298fb4_18.conduct = .no) ∧
    (review check_d2a646298fb4_18 e = absent check_d2a646298fb4_18.mode ↔ eligible check_d2a646298fb4_18 e ∧
      e.confirms check_d2a646298fb4_18.conduct = .no ∧ e.refutes check_d2a646298fb4_18.conduct = .yes) ∧
    (review check_d2a646298fb4_18 e = .conflict ↔ eligible check_d2a646298fb4_18 e ∧
      e.confirms check_d2a646298fb4_18.conduct = .yes ∧ e.refutes check_d2a646298fb4_18.conduct = .yes) :=
  outcomes check_d2a646298fb4_18 e
example : tests check_d2a646298fb4_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
