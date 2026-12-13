import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第二十五条（节选）　偏远、贫困地区的散居少数民族农户，在规定用地标准以内新建住宅纳税有困难的，经所在地乡（镇）人民政府审核，报经县级以上人民政府批准，可以减征或者免征耕地占用税。
可选行为中的两个分支
-/
def check_510bd08061f5_25 : Rule :=
  ⟨"偏远、贫困地区的散居少数民族农户，在规定用地标准以内新建住宅纳税有困难的，经所在地乡（镇）人民政府审核，报经县级以上人民政府批准，可以减征或者免征耕地占用税。", .option, "减征", "免征耕地占用税"⟩
theorem rule_510bd08061f5_25 (e : Evidence)
    (hs : e.scope check_510bd08061f5_25.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_510bd08061f5_25 e = .optionUsed ↔
      e.branch check_510bd08061f5_25.left = .yes ∨ e.branch check_510bd08061f5_25.right = .yes :=
  match_iff check_510bd08061f5_25 e hs hm ht
example : tests check_510bd08061f5_25 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
