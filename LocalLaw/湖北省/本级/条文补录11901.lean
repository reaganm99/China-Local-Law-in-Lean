import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第十五条（节选）　在公共场所安装图像采集、个人身份识别设备，应当为维护公共安全所必需，遵守国家有关规定，并设置显著标识。
义务中的两项关联记录
-/
def check_20f8718c0a5b_15 : Rule :=
  ⟨"在公共场所安装图像采集、个人身份识别设备，应当为维护公共安全所必需，遵守国家有关规定，并设置显著标识。", .duty, "为维护公共安全所必需，遵守国家有关规定", "设置显著标识"⟩
theorem rule_20f8718c0a5b_15 (e : Evidence)
    (hs : e.scope check_20f8718c0a5b_15.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_20f8718c0a5b_15 e = .both ↔
      e.recorded check_20f8718c0a5b_15.first = .yes ∧ e.recorded check_20f8718c0a5b_15.second = .yes :=
  complete_iff check_20f8718c0a5b_15 e hs hm
example : tests check_20f8718c0a5b_15 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
