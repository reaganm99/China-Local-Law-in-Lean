import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第十九条（节选）　本条例规定的制定城市建筑外立面风貌标准和城市照明规划，应当自本条例实施之日起一年内编制完成并公布。
义务中的两项关联记录
-/
def check_d2c355d8f302_19 : Rule :=
  ⟨"本条例规定的制定城市建筑外立面风貌标准和城市照明规划，应当自本条例实施之日起一年内编制完成并公布。", .duty, "自本条例实施之日起一年内编制完成", "公布"⟩
theorem rule_d2c355d8f302_19 (e : Evidence)
    (hs : e.scope check_d2c355d8f302_19.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_d2c355d8f302_19 e = .both ↔
      e.recorded check_d2c355d8f302_19.first = .yes ∧ e.recorded check_d2c355d8f302_19.second = .yes :=
  complete_iff check_d2c355d8f302_19 e hs hm
example : tests check_d2c355d8f302_19 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
