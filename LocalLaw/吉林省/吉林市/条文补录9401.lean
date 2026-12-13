import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第四十八条（节选）　转让、出租、抵押划拨土地使用权的，按前条第四项补交出让金或者租金后，分别依照本条例第四章、第五章、第六章的规定办理。
按明文援引核对办理
-/
def check_a7efacf4f037_48 : Rule :=
  ⟨"转让、出租、抵押划拨土地使用权的，按前条第四项补交出让金或者租金后，分别", "依照", "本条例第四章、第五章、第六章的规定", "办理", .direct⟩
theorem rule_a7efacf4f037_48 (e : Evidence) :
    review check_a7efacf4f037_48 e = success check_a7efacf4f037_48.mode ↔
    e.scope check_a7efacf4f037_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a7efacf4f037_48.authority = .yes ∧ e.version check_a7efacf4f037_48.authority = .yes ∧
    route check_a7efacf4f037_48 e = .yes ∧ e.performed check_a7efacf4f037_48.act = .yes ∧
    e.conformity check_a7efacf4f037_48.authority check_a7efacf4f037_48.act = .yes :=
  success_iff check_a7efacf4f037_48 e
example : tests check_a7efacf4f037_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第十二条（节选）　民办教育机构风险保证金的提取和管理参照本条第一款、第二款规定执行。
按参照援引核对办理
-/
def check_a3f4c0a03ef0_12 : Rule :=
  ⟨"民办教育机构风险保证金的提取和管理", "参照", "本条第一款、第二款规定", "执行", .analogous⟩
theorem rule_a3f4c0a03ef0_12 (e : Evidence) :
    review check_a3f4c0a03ef0_12 e = success check_a3f4c0a03ef0_12.mode ↔
    e.scope check_a3f4c0a03ef0_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a3f4c0a03ef0_12.authority = .yes ∧ e.version check_a3f4c0a03ef0_12.authority = .yes ∧
    route check_a3f4c0a03ef0_12 e = .yes ∧ e.performed check_a3f4c0a03ef0_12.act = .yes ∧
    e.conformity check_a3f4c0a03ef0_12.authority check_a3f4c0a03ef0_12.act = .yes :=
  success_iff check_a3f4c0a03ef0_12 e
example : tests check_a3f4c0a03ef0_12 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第六十九条（节选）　物业专项维修资金的交存范围按照国家有关规定执行。
按明文援引核对办理
-/
def check_eb7a7c354e0f_69 : Rule :=
  ⟨"物业专项维修资金的交存范围", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_eb7a7c354e0f_69 (e : Evidence) :
    review check_eb7a7c354e0f_69 e = success check_eb7a7c354e0f_69.mode ↔
    e.scope check_eb7a7c354e0f_69.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_eb7a7c354e0f_69.authority = .yes ∧ e.version check_eb7a7c354e0f_69.authority = .yes ∧
    route check_eb7a7c354e0f_69 e = .yes ∧ e.performed check_eb7a7c354e0f_69.act = .yes ∧
    e.conformity check_eb7a7c354e0f_69.authority check_eb7a7c354e0f_69.act = .yes :=
  success_iff check_eb7a7c354e0f_69 e
example : tests check_eb7a7c354e0f_69 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
