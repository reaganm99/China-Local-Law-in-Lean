import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第五十四条（节选）　常务委员会法制工作机构应当对报送备案的规章进行审查。
应为事项正反记录核对
-/
def check_73c48b1aaf1b_54 : Rule :=
  ⟨"常务委员会法制工作机构", .duty, "对报送备案的规章进行审查"⟩
theorem rule_73c48b1aaf1b_54 (e : Evidence) :
    (review check_73c48b1aaf1b_54 e = present check_73c48b1aaf1b_54.mode ↔ eligible check_73c48b1aaf1b_54 e ∧
      e.confirms check_73c48b1aaf1b_54.conduct = .yes ∧ e.refutes check_73c48b1aaf1b_54.conduct = .no) ∧
    (review check_73c48b1aaf1b_54 e = absent check_73c48b1aaf1b_54.mode ↔ eligible check_73c48b1aaf1b_54 e ∧
      e.confirms check_73c48b1aaf1b_54.conduct = .no ∧ e.refutes check_73c48b1aaf1b_54.conduct = .yes) ∧
    (review check_73c48b1aaf1b_54 e = .conflict ↔ eligible check_73c48b1aaf1b_54 e ∧
      e.confirms check_73c48b1aaf1b_54.conduct = .yes ∧ e.refutes check_73c48b1aaf1b_54.conduct = .yes) :=
  outcomes check_73c48b1aaf1b_54 e
example : tests check_73c48b1aaf1b_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第三十九条（节选）　自治州人民政府可以依据本条例制定实施办法。
可选事项正反记录核对
-/
def check_13bff76714e9_39 : Rule :=
  ⟨"自治州人民政府", .choice, "依据本条例制定实施办法"⟩
theorem rule_13bff76714e9_39 (e : Evidence) :
    (review check_13bff76714e9_39 e = present check_13bff76714e9_39.mode ↔ eligible check_13bff76714e9_39 e ∧
      e.confirms check_13bff76714e9_39.conduct = .yes ∧ e.refutes check_13bff76714e9_39.conduct = .no) ∧
    (review check_13bff76714e9_39 e = absent check_13bff76714e9_39.mode ↔ eligible check_13bff76714e9_39 e ∧
      e.confirms check_13bff76714e9_39.conduct = .no ∧ e.refutes check_13bff76714e9_39.conduct = .yes) ∧
    (review check_13bff76714e9_39 e = .conflict ↔ eligible check_13bff76714e9_39 e ∧
      e.confirms check_13bff76714e9_39.conduct = .yes ∧ e.refutes check_13bff76714e9_39.conduct = .yes) :=
  outcomes check_13bff76714e9_39 e
example : tests check_13bff76714e9_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
