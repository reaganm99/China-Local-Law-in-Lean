import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第二十四条（节选）　高等院校、科研院所、职业学校等事业单位对到农村开展科技创业的科技特派员，在科技创业协议约定的期限内保留其人事关系，与原单位其他在岗人员同等享有参加职称评聘、岗位等级晋升和社会保险等方面的权利，期满后可以根据本人意愿选择辞职创业或者回原单位工作。
可选行为中的两个分支
-/
def check_1337f75b0e61_24 : Rule :=
  ⟨"高等院校、科研院所、职业学校等事业单位对到农村开展科技创业的科技特派员，在科技创业协议约定的期限内保留其人事关系，与原单位其他在岗人员同等享有参加职称评聘、岗位等级晋升和社会保险等方面的权利，期满后可以根据本人意愿选择辞职创业或者回原单位工作。", .option, "根据本人意愿选择辞职创业", "回原单位工作"⟩
theorem rule_1337f75b0e61_24 (e : Evidence)
    (hs : e.scope check_1337f75b0e61_24.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_1337f75b0e61_24 e = .optionUsed ↔
      e.branch check_1337f75b0e61_24.left = .yes ∨ e.branch check_1337f75b0e61_24.right = .yes :=
  match_iff check_1337f75b0e61_24 e hs hm ht
example : tests check_1337f75b0e61_24 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
