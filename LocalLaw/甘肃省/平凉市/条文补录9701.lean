import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第二十条（节选）　物料堆场、露天仓储等场所应当划分物料堆放区域与道路的界限，及时清除散落物料，保持物料堆放区域和道路整洁。
应为事项正反记录核对
-/
def check_73e2ce57868f_20 : Rule :=
  ⟨"物料堆场、露天仓储等场所", .duty, "划分物料堆放区域与道路的界限，及时清除散落物料，保持物料堆放区域和道路整洁"⟩
theorem rule_73e2ce57868f_20 (e : Evidence) :
    (review check_73e2ce57868f_20 e = present check_73e2ce57868f_20.mode ↔ eligible check_73e2ce57868f_20 e ∧
      e.confirms check_73e2ce57868f_20.conduct = .yes ∧ e.refutes check_73e2ce57868f_20.conduct = .no) ∧
    (review check_73e2ce57868f_20 e = absent check_73e2ce57868f_20.mode ↔ eligible check_73e2ce57868f_20 e ∧
      e.confirms check_73e2ce57868f_20.conduct = .no ∧ e.refutes check_73e2ce57868f_20.conduct = .yes) ∧
    (review check_73e2ce57868f_20 e = .conflict ↔ eligible check_73e2ce57868f_20 e ∧
      e.confirms check_73e2ce57868f_20.conduct = .yes ∧ e.refutes check_73e2ce57868f_20.conduct = .yes) :=
  outcomes check_73e2ce57868f_20 e
example : tests check_73e2ce57868f_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第十三条（节选）　海绵城市设施应当与建设项目主体工程同步设计、同步施工、同步交付使用。
应为事项正反记录核对
-/
def check_472b7fc01d59_13 : Rule :=
  ⟨"海绵城市设施", .duty, "与建设项目主体工程同步设计、同步施工、同步交付使用"⟩
theorem rule_472b7fc01d59_13 (e : Evidence) :
    (review check_472b7fc01d59_13 e = present check_472b7fc01d59_13.mode ↔ eligible check_472b7fc01d59_13 e ∧
      e.confirms check_472b7fc01d59_13.conduct = .yes ∧ e.refutes check_472b7fc01d59_13.conduct = .no) ∧
    (review check_472b7fc01d59_13 e = absent check_472b7fc01d59_13.mode ↔ eligible check_472b7fc01d59_13 e ∧
      e.confirms check_472b7fc01d59_13.conduct = .no ∧ e.refutes check_472b7fc01d59_13.conduct = .yes) ∧
    (review check_472b7fc01d59_13 e = .conflict ↔ eligible check_472b7fc01d59_13 e ∧
      e.confirms check_472b7fc01d59_13.conduct = .yes ∧ e.refutes check_472b7fc01d59_13.conduct = .yes) :=
  outcomes check_472b7fc01d59_13 e
example : tests check_472b7fc01d59_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
