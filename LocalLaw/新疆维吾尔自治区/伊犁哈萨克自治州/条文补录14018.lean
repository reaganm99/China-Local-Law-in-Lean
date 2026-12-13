import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四十七条（节选）　河谷内开发、利用、节约、保护、管理地表水和地下水，应当兼顾上下游、左右岸和有关县（市、团场）及各取水单位之间的利益，并服从防洪的总体安排。
义务中的两项关联记录
-/
def check_b9019dab9155_47 : Rule :=
  ⟨"河谷内开发、利用、节约、保护、管理地表水和地下水，应当兼顾上下游、左右岸和有关县（市、团场）及各取水单位之间的利益，并服从防洪的总体安排。", .duty, "兼顾上下游、左右岸和有关县（市、团场）及各取水单位之间的利益", "服从防洪的总体安排"⟩
theorem rule_b9019dab9155_47 (e : Evidence)
    (hs : e.scope check_b9019dab9155_47.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_b9019dab9155_47 e = .both ↔
      e.recorded check_b9019dab9155_47.first = .yes ∧ e.recorded check_b9019dab9155_47.second = .yes :=
  complete_iff check_b9019dab9155_47 e hs hm
example : tests check_b9019dab9155_47 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
