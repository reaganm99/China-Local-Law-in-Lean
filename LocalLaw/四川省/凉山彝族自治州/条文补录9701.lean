import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第二十五条（节选）　报请主任会议决定列入常务委员会会议议程的法规案，起草单位应当在常务委员会会议举行前一个月，向有关的专门委员会报送法规草案文本及相关资料。
应为事项正反记录核对
-/
def check_c870e5fa9ef4_25 : Rule :=
  ⟨"报请主任会议决定列入常务委员会会议议程的法规案，起草单位", .duty, "在常务委员会会议举行前一个月，向有关的专门委员会报送法规草案文本及相关资料"⟩
theorem rule_c870e5fa9ef4_25 (e : Evidence) :
    (review check_c870e5fa9ef4_25 e = present check_c870e5fa9ef4_25.mode ↔ eligible check_c870e5fa9ef4_25 e ∧
      e.confirms check_c870e5fa9ef4_25.conduct = .yes ∧ e.refutes check_c870e5fa9ef4_25.conduct = .no) ∧
    (review check_c870e5fa9ef4_25 e = absent check_c870e5fa9ef4_25.mode ↔ eligible check_c870e5fa9ef4_25 e ∧
      e.confirms check_c870e5fa9ef4_25.conduct = .no ∧ e.refutes check_c870e5fa9ef4_25.conduct = .yes) ∧
    (review check_c870e5fa9ef4_25 e = .conflict ↔ eligible check_c870e5fa9ef4_25 e ∧
      e.confirms check_c870e5fa9ef4_25.conduct = .yes ∧ e.refutes check_c870e5fa9ef4_25.conduct = .yes) :=
  outcomes check_c870e5fa9ef4_25 e
example : tests check_c870e5fa9ef4_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第四十七条（节选）　常务委员会法制工作委员会应当对报送备案的规章进行审查。
应为事项正反记录核对
-/
def check_c870e5fa9ef4_47 : Rule :=
  ⟨"常务委员会法制工作委员会", .duty, "对报送备案的规章进行审查"⟩
theorem rule_c870e5fa9ef4_47 (e : Evidence) :
    (review check_c870e5fa9ef4_47 e = present check_c870e5fa9ef4_47.mode ↔ eligible check_c870e5fa9ef4_47 e ∧
      e.confirms check_c870e5fa9ef4_47.conduct = .yes ∧ e.refutes check_c870e5fa9ef4_47.conduct = .no) ∧
    (review check_c870e5fa9ef4_47 e = absent check_c870e5fa9ef4_47.mode ↔ eligible check_c870e5fa9ef4_47 e ∧
      e.confirms check_c870e5fa9ef4_47.conduct = .no ∧ e.refutes check_c870e5fa9ef4_47.conduct = .yes) ∧
    (review check_c870e5fa9ef4_47 e = .conflict ↔ eligible check_c870e5fa9ef4_47 e ∧
      e.confirms check_c870e5fa9ef4_47.conduct = .yes ∧ e.refutes check_c870e5fa9ef4_47.conduct = .yes) :=
  outcomes check_c870e5fa9ef4_47 e
example : tests check_c870e5fa9ef4_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
