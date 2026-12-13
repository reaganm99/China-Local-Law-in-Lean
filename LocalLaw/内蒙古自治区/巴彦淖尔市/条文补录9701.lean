import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第二十一条（节选）　市、旗县区人民政府应当严格依法保护耕地，根据耕地条件和保障耕地功能的需要，组织开展退化农用地生态修复，实施农田综合整治，加强盐碱地改良改造。
应为事项正反记录核对
-/
def check_48e279dddc45_21 : Rule :=
  ⟨"市、旗县区人民政府", .duty, "严格依法保护耕地，根据耕地条件和保障耕地功能的需要，组织开展退化农用地生态修复，实施农田综合整治，加强盐碱地改良改造"⟩
theorem rule_48e279dddc45_21 (e : Evidence) :
    (review check_48e279dddc45_21 e = present check_48e279dddc45_21.mode ↔ eligible check_48e279dddc45_21 e ∧
      e.confirms check_48e279dddc45_21.conduct = .yes ∧ e.refutes check_48e279dddc45_21.conduct = .no) ∧
    (review check_48e279dddc45_21 e = absent check_48e279dddc45_21.mode ↔ eligible check_48e279dddc45_21 e ∧
      e.confirms check_48e279dddc45_21.conduct = .no ∧ e.refutes check_48e279dddc45_21.conduct = .yes) ∧
    (review check_48e279dddc45_21 e = .conflict ↔ eligible check_48e279dddc45_21 e ∧
      e.confirms check_48e279dddc45_21.conduct = .yes ∧ e.refutes check_48e279dddc45_21.conduct = .yes) :=
  outcomes check_48e279dddc45_21 e
example : tests check_48e279dddc45_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第六十一条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_d40e41838301_61 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_d40e41838301_61 (e : Evidence) :
    (review check_d40e41838301_61 e = present check_d40e41838301_61.mode ↔ eligible check_d40e41838301_61 e ∧
      e.confirms check_d40e41838301_61.conduct = .yes ∧ e.refutes check_d40e41838301_61.conduct = .no) ∧
    (review check_d40e41838301_61 e = absent check_d40e41838301_61.mode ↔ eligible check_d40e41838301_61 e ∧
      e.confirms check_d40e41838301_61.conduct = .no ∧ e.refutes check_d40e41838301_61.conduct = .yes) ∧
    (review check_d40e41838301_61 e = .conflict ↔ eligible check_d40e41838301_61 e ∧
      e.confirms check_d40e41838301_61.conduct = .yes ∧ e.refutes check_d40e41838301_61.conduct = .yes) :=
  outcomes check_d40e41838301_61 e
example : tests check_d40e41838301_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第七条（节选）　市、旗县区人民政府应当根据本行政区域经济社会发展和水资源开发利用现状，按照优先保障居民生活饮用水的原则，统筹规划确定饮用水水源。
应为事项正反记录核对
-/
def check_53f7e8d3f7b3_7 : Rule :=
  ⟨"市、旗县区人民政府", .duty, "根据本行政区域经济社会发展和水资源开发利用现状，按照优先保障居民生活饮用水的原则，统筹规划确定饮用水水源"⟩
theorem rule_53f7e8d3f7b3_7 (e : Evidence) :
    (review check_53f7e8d3f7b3_7 e = present check_53f7e8d3f7b3_7.mode ↔ eligible check_53f7e8d3f7b3_7 e ∧
      e.confirms check_53f7e8d3f7b3_7.conduct = .yes ∧ e.refutes check_53f7e8d3f7b3_7.conduct = .no) ∧
    (review check_53f7e8d3f7b3_7 e = absent check_53f7e8d3f7b3_7.mode ↔ eligible check_53f7e8d3f7b3_7 e ∧
      e.confirms check_53f7e8d3f7b3_7.conduct = .no ∧ e.refutes check_53f7e8d3f7b3_7.conduct = .yes) ∧
    (review check_53f7e8d3f7b3_7 e = .conflict ↔ eligible check_53f7e8d3f7b3_7 e ∧
      e.confirms check_53f7e8d3f7b3_7.conduct = .yes ∧ e.refutes check_53f7e8d3f7b3_7.conduct = .yes) :=
  outcomes check_53f7e8d3f7b3_7 e
example : tests check_53f7e8d3f7b3_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
