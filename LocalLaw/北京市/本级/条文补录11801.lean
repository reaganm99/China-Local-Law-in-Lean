import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第三十三条（节选）　特许经营者对市和区、县人民政府及其有关行政主管部门作出的具体行政行为，认为侵犯其合法权益的，有陈述、申辩的权利，并可以依法申请行政复议或者提起行政诉讼。
可选行为中的两个分支
-/
def check_fa34ceb6e8d4_33 : Rule :=
  ⟨"特许经营者对市和区、县人民政府及其有关行政主管部门作出的具体行政行为，认为侵犯其合法权益的，有陈述、申辩的权利，并可以依法申请行政复议或者提起行政诉讼。", .option, "依法申请行政复议", "提起行政诉讼"⟩
theorem rule_fa34ceb6e8d4_33 (e : Evidence)
    (hs : e.scope check_fa34ceb6e8d4_33.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_fa34ceb6e8d4_33 e = .optionUsed ↔
      e.branch check_fa34ceb6e8d4_33.left = .yes ∨ e.branch check_fa34ceb6e8d4_33.right = .yes :=
  match_iff check_fa34ceb6e8d4_33 e hs hm ht
example : tests check_fa34ceb6e8d4_33 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第四十条（节选）　集体合同草案、企业年金方案、职工福利基金使用方案、住房公积金和社会保险费的缴纳和调整方案、劳动模范的推荐人选以及国有企业、国有控股企业、事业单位产权转让、合并、分立、改制、解散、破产实施方案中职工的裁减、分流安置方案等事项，应当提交职工代表大会或者职工大会审议通过。
义务中的两个备选分支
-/
def check_b6dee3f2f244_40 : Rule :=
  ⟨"集体合同草案、企业年金方案、职工福利基金使用方案、住房公积金和社会保险费的缴纳和调整方案、劳动模范的推荐人选以及国有企业、国有控股企业、事业单位产权转让、合并、分立、改制、解散、破产实施方案中职工的裁减、分流安置方案等事项，应当提交职工代表大会或者职工大会审议通过。", .duty, "提交职工代表大会", "职工大会审议通过"⟩
theorem rule_b6dee3f2f244_40 (e : Evidence)
    (hs : e.scope check_b6dee3f2f244_40.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_b6dee3f2f244_40 e = .dutyBranch ↔
      e.branch check_b6dee3f2f244_40.left = .yes ∨ e.branch check_b6dee3f2f244_40.right = .yes :=
  match_iff check_b6dee3f2f244_40 e hs hm ht
example : tests check_b6dee3f2f244_40 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
