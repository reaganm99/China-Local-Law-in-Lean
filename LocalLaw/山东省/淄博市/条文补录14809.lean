import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第二十二条（节选）　天然气销售价格，应当根据购气成本、经营成本和本市经济社会发展水平合理确定，并适时调整。
义务中的两项关联记录
-/
def check_01e3bef050d1_22 : Rule :=
  ⟨"天然气销售价格，应当根据购气成本、经营成本和本市经济社会发展水平合理确定，并适时调整。", .duty, "根据购气成本、经营成本和本市经济社会发展水平合理确定", "适时调整"⟩
theorem rule_01e3bef050d1_22 (e : Evidence)
    (hs : e.scope check_01e3bef050d1_22.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_01e3bef050d1_22 e = .both ↔
      e.recorded check_01e3bef050d1_22.first = .yes ∧ e.recorded check_01e3bef050d1_22.second = .yes :=
  complete_iff check_01e3bef050d1_22 e hs hm
example : tests check_01e3bef050d1_22 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
