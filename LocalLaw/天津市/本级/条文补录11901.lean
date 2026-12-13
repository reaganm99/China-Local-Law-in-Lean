import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第二十八条（节选）　政府投资兴办的养老机构收住本条例第二十七条规定以外的老年人，应当以失能半失能、孤寡、高龄老年人为主，并优先安排经济困难的失能半失能、孤寡、高龄老年人。
义务中的两项关联记录
-/
def check_c1f051990a50_28 : Rule :=
  ⟨"政府投资兴办的养老机构收住本条例第二十七条规定以外的老年人，应当以失能半失能、孤寡、高龄老年人为主，并优先安排经济困难的失能半失能、孤寡、高龄老年人。", .duty, "以失能半失能、孤寡、高龄老年人为主", "优先安排经济困难的失能半失能、孤寡、高龄老年人"⟩
theorem rule_c1f051990a50_28 (e : Evidence)
    (hs : e.scope check_c1f051990a50_28.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_c1f051990a50_28 e = .both ↔
      e.recorded check_c1f051990a50_28.first = .yes ∧ e.recorded check_c1f051990a50_28.second = .yes :=
  complete_iff check_c1f051990a50_28 e hs hm
example : tests check_c1f051990a50_28 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
