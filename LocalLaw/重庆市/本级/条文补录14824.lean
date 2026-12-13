import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第四十六条（节选）　在供水设施的周围应当按照国家或者本市有关规定划定安全保护范围。
义务中的两个备选分支
-/
def check_53c41b5a7915_46 : Rule :=
  ⟨"在供水设施的周围应当按照国家或者本市有关规定划定安全保护范围。", .duty, "按照国家", "本市有关规定划定安全保护范围"⟩
theorem rule_53c41b5a7915_46 (e : Evidence)
    (hs : e.scope check_53c41b5a7915_46.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_53c41b5a7915_46 e = .dutyBranch ↔
      e.branch check_53c41b5a7915_46.left = .yes ∨ e.branch check_53c41b5a7915_46.right = .yes :=
  match_iff check_53c41b5a7915_46 e hs hm ht
example : tests check_53c41b5a7915_46 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
