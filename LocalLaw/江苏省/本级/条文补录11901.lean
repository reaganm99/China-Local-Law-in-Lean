import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第十七条（节选）　食品小作坊应当指定专人保管、专柜贮存食品添加剂，并标示“食品添加剂”字样。
义务中的两项关联记录
-/
def check_2a254412145f_17 : Rule :=
  ⟨"食品小作坊应当指定专人保管、专柜贮存食品添加剂，并标示“食品添加剂”字样。", .duty, "指定专人保管、专柜贮存食品添加剂", "标示“食品添加剂”字样"⟩
theorem rule_2a254412145f_17 (e : Evidence)
    (hs : e.scope check_2a254412145f_17.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_2a254412145f_17 e = .both ↔
      e.recorded check_2a254412145f_17.first = .yes ∧ e.recorded check_2a254412145f_17.second = .yes :=
  complete_iff check_2a254412145f_17 e hs hm
example : tests check_2a254412145f_17 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
