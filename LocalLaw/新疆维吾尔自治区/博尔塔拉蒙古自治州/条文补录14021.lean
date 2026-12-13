import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第二十四条（节选）　在赛里木湖范围内进行下列活动的，应当经赛里木湖管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）举办大型游乐、文化、体育、宣传等活动；（二）拍摄电影、电视、广告、宣传片；（三）设置、张贴商业广告；（四）法律法规规定的影响生态和景观的活动。
按项核对办理要求
-/
def check_3f5eb158991d_24 : Rule :=
  ⟨"在赛里木湖范围内进行下列活动的，应当经赛里木湖管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["举办大型游乐、文化、体育、宣传等活动", "拍摄电影、电视、广告、宣传片", "设置、张贴商业广告", "法律法规规定的影响生态和景观的活动"]⟩
theorem rule_3f5eb158991d_24 (i : Nat) (e : Evidence) :
    review check_3f5eb158991d_24 i e = positive check_3f5eb158991d_24.mode ↔
    e.scope check_3f5eb158991d_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f5eb158991d_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f5eb158991d_24 i e
example : tests check_3f5eb158991d_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
