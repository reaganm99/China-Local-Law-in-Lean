import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第十三条（节选）　无人继承又无人受遗赠的成员股份归本集体经济组织所有，可以转增集体股或者公积公益金。
可选行为中的两个分支
-/
def check_dfdb2f762c2a_13 : Rule :=
  ⟨"无人继承又无人受遗赠的成员股份归本集体经济组织所有，可以转增集体股或者公积公益金。", .option, "转增集体股", "公积公益金"⟩
theorem rule_dfdb2f762c2a_13 (e : Evidence)
    (hs : e.scope check_dfdb2f762c2a_13.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_dfdb2f762c2a_13 e = .optionUsed ↔
      e.branch check_dfdb2f762c2a_13.left = .yes ∨ e.branch check_dfdb2f762c2a_13.right = .yes :=
  match_iff check_dfdb2f762c2a_13 e hs hm ht
example : tests check_dfdb2f762c2a_13 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第二十六条（节选）　档案馆和机关、团体、企业事业单位以及其他组织为了收集、交换散失在国外的档案、进行国际文化交流，以及适应经济建设、科学研究和科技成果推广等的需要，经省级以上档案主管部门依据职权审查批准，可以向国内外的单位或者个人赠送、交换、出售属于国家所有的档案的复制件。
可选行为中的两个分支
-/
def check_ed81c7c294a7_26 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织为了收集、交换散失在国外的档案、进行国际文化交流，以及适应经济建设、科学研究和科技成果推广等的需要，经省级以上档案主管部门依据职权审查批准，可以向国内外的单位或者个人赠送、交换、出售属于国家所有的档案的复制件。", .option, "向国内外的单位", "个人赠送、交换、出售属于国家所有的档案的复制件"⟩
theorem rule_ed81c7c294a7_26 (e : Evidence)
    (hs : e.scope check_ed81c7c294a7_26.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_ed81c7c294a7_26 e = .optionUsed ↔
      e.branch check_ed81c7c294a7_26.left = .yes ∨ e.branch check_ed81c7c294a7_26.right = .yes :=
  match_iff check_ed81c7c294a7_26 e hs hm ht
example : tests check_ed81c7c294a7_26 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
