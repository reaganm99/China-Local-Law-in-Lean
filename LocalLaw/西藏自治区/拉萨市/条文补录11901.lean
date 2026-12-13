import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第三十七条（节选）　代表建议、批评和意见应当一事一议，使用统一印制的代表建议、批评和意见专用纸，并亲笔签名。
义务中的两项关联记录
-/
def check_fc288d91b5cd_37 : Rule :=
  ⟨"代表建议、批评和意见应当一事一议，使用统一印制的代表建议、批评和意见专用纸，并亲笔签名。", .duty, "一事一议，使用统一印制的代表建议、批评和意见专用纸", "亲笔签名"⟩
theorem rule_fc288d91b5cd_37 (e : Evidence)
    (hs : e.scope check_fc288d91b5cd_37.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_fc288d91b5cd_37 e = .both ↔
      e.recorded check_fc288d91b5cd_37.first = .yes ∧ e.recorded check_fc288d91b5cd_37.second = .yes :=
  complete_iff check_fc288d91b5cd_37 e hs hm
example : tests check_fc288d91b5cd_37 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
