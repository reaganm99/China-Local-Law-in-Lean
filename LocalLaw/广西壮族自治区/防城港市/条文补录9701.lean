import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第二十条（节选）　东兴市人民政府文化旅游、教育、民族工作等相关部门，事业单位和社会团体可以根据工作需要培养和引进京族文化保护和传承发展等专门人才。
可选事项正反记录核对
-/
def check_f631fac10cb9_20 : Rule :=
  ⟨"东兴市人民政府文化旅游、教育、民族工作等相关部门，事业单位和社会团体", .choice, "根据工作需要培养和引进京族文化保护和传承发展等专门人才"⟩
theorem rule_f631fac10cb9_20 (e : Evidence) :
    (review check_f631fac10cb9_20 e = present check_f631fac10cb9_20.mode ↔ eligible check_f631fac10cb9_20 e ∧
      e.confirms check_f631fac10cb9_20.conduct = .yes ∧ e.refutes check_f631fac10cb9_20.conduct = .no) ∧
    (review check_f631fac10cb9_20 e = absent check_f631fac10cb9_20.mode ↔ eligible check_f631fac10cb9_20 e ∧
      e.confirms check_f631fac10cb9_20.conduct = .no ∧ e.refutes check_f631fac10cb9_20.conduct = .yes) ∧
    (review check_f631fac10cb9_20 e = .conflict ↔ eligible check_f631fac10cb9_20 e ∧
      e.confirms check_f631fac10cb9_20.conduct = .yes ∧ e.refutes check_f631fac10cb9_20.conduct = .yes) :=
  outcomes check_f631fac10cb9_20 e
example : tests check_f631fac10cb9_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第六十二条（节选）　地方性法规部分条文被修改的或者废止的，应当公布新的文本。
应为事项正反记录核对
-/
def check_738e59bdae18_62 : Rule :=
  ⟨"地方性法规部分条文被修改的或者废止的，", .duty, "公布新的文本"⟩
theorem rule_738e59bdae18_62 (e : Evidence) :
    (review check_738e59bdae18_62 e = present check_738e59bdae18_62.mode ↔ eligible check_738e59bdae18_62 e ∧
      e.confirms check_738e59bdae18_62.conduct = .yes ∧ e.refutes check_738e59bdae18_62.conduct = .no) ∧
    (review check_738e59bdae18_62 e = absent check_738e59bdae18_62.mode ↔ eligible check_738e59bdae18_62 e ∧
      e.confirms check_738e59bdae18_62.conduct = .no ∧ e.refutes check_738e59bdae18_62.conduct = .yes) ∧
    (review check_738e59bdae18_62 e = .conflict ↔ eligible check_738e59bdae18_62 e ∧
      e.confirms check_738e59bdae18_62.conduct = .yes ∧ e.refutes check_738e59bdae18_62.conduct = .yes) :=
  outcomes check_738e59bdae18_62 e
example : tests check_738e59bdae18_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
