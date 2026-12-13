import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三十六条（节选）　无堤防的河道，其管理范围应当根据历史最高洪水位或者设计洪水位确定。
义务中的两个备选分支
-/
def check_4cc19201a494_36 : Rule :=
  ⟨"无堤防的河道，其管理范围应当根据历史最高洪水位或者设计洪水位确定。", .duty, "根据历史最高洪水位", "设计洪水位确定"⟩
theorem rule_4cc19201a494_36 (e : Evidence)
    (hs : e.scope check_4cc19201a494_36.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_4cc19201a494_36 e = .dutyBranch ↔
      e.branch check_4cc19201a494_36.left = .yes ∨ e.branch check_4cc19201a494_36.right = .yes :=
  match_iff check_4cc19201a494_36 e hs hm ht
example : tests check_4cc19201a494_36 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
