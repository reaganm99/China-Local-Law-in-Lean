import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第三十五条（节选）　对长沙市湘江库区的洲滩进行开发利用，应当尽量保持其生态原貌，并符合有关法律法规的规定。
义务中的两项关联记录
-/
def check_4f541893adba_35 : Rule :=
  ⟨"对长沙市湘江库区的洲滩进行开发利用，应当尽量保持其生态原貌，并符合有关法律法规的规定。", .duty, "尽量保持其生态原貌", "符合有关法律法规的规定"⟩
theorem rule_4f541893adba_35 (e : Evidence)
    (hs : e.scope check_4f541893adba_35.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_4f541893adba_35 e = .both ↔
      e.recorded check_4f541893adba_35.first = .yes ∧ e.recorded check_4f541893adba_35.second = .yes :=
  complete_iff check_4f541893adba_35 e hs hm
example : tests check_4f541893adba_35 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
