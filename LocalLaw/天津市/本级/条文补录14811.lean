import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第四十五条（节选）　未成年犯管教所应当对未成年犯加强法治教育，并根据实际情况对其进行职业教育。
义务中的两项关联记录
-/
def check_7748fcb17c58_45 : Rule :=
  ⟨"未成年犯管教所应当对未成年犯加强法治教育，并根据实际情况对其进行职业教育。", .duty, "对未成年犯加强法治教育", "根据实际情况对其进行职业教育"⟩
theorem rule_7748fcb17c58_45 (e : Evidence)
    (hs : e.scope check_7748fcb17c58_45.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_7748fcb17c58_45 e = .both ↔
      e.recorded check_7748fcb17c58_45.first = .yes ∧ e.recorded check_7748fcb17c58_45.second = .yes :=
  complete_iff check_7748fcb17c58_45 e hs hm
example : tests check_7748fcb17c58_45 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
