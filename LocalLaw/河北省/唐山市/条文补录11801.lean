import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第三十二条（节选）　禁止在法律、法规外擅自扩大清单内惩戒对象范围、增设失信惩戒措施或者在法定惩戒标准上加重惩戒。
禁令中的两个并列分支
-/
def check_a34b40b41280_32 : Rule :=
  ⟨"禁止在法律、法规外擅自扩大清单内惩戒对象范围、增设失信惩戒措施或者在法定惩戒标准上加重惩戒。", .ban, "在法律、法规外擅自扩大清单内惩戒对象范围、增设失信惩戒措施", "在法定惩戒标准上加重惩戒"⟩
theorem rule_a34b40b41280_32 (e : Evidence)
    (hs : e.scope check_a34b40b41280_32.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_a34b40b41280_32 e = .prohibitedAct ↔
      e.branch check_a34b40b41280_32.left = .yes ∨ e.branch check_a34b40b41280_32.right = .yes :=
  match_iff check_a34b40b41280_32 e hs hm ht
example : tests check_a34b40b41280_32 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
