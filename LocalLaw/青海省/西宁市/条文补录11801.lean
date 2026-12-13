import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第二十条（节选）　在城市建成区内，严格控制大气污染物排放，禁止新建、扩建严重影响或者可能严重影响大气环境质量的建设项目。
禁令中的两个并列分支
-/
def check_28e72d5853b2_20 : Rule :=
  ⟨"在城市建成区内，严格控制大气污染物排放，禁止新建、扩建严重影响或者可能严重影响大气环境质量的建设项目。", .ban, "新建、扩建严重影响", "可能严重影响大气环境质量的建设项目"⟩
theorem rule_28e72d5853b2_20 (e : Evidence)
    (hs : e.scope check_28e72d5853b2_20.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_28e72d5853b2_20 e = .prohibitedAct ↔
      e.branch check_28e72d5853b2_20.left = .yes ∨ e.branch check_28e72d5853b2_20.right = .yes :=
  match_iff check_28e72d5853b2_20 e hs hm ht
example : tests check_28e72d5853b2_20 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第二十一条（节选）　被检查者要如实反映情况，提供必要的资料，不得阻挠、延误检查或者谎报、瞒报、拒报。
禁令中的两个并列分支
-/
def check_61f8618d7f65_21 : Rule :=
  ⟨"被检查者要如实反映情况，提供必要的资料，不得阻挠、延误检查或者谎报、瞒报、拒报。", .ban, "阻挠、延误检查", "谎报、瞒报、拒报"⟩
theorem rule_61f8618d7f65_21 (e : Evidence)
    (hs : e.scope check_61f8618d7f65_21.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_61f8618d7f65_21 e = .prohibitedAct ↔
      e.branch check_61f8618d7f65_21.left = .yes ∨ e.branch check_61f8618d7f65_21.right = .yes :=
  match_iff check_61f8618d7f65_21 e hs hm ht
example : tests check_61f8618d7f65_21 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
