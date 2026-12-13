import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第四十条（节选）　经依法登记注册的食用农产品批发市场、经营食用农产品的生鲜超市、社区菜店的管理，参照本条例的有关规定执行。
按参照援引核对办理
-/
def check_2b7ce37ec522_40 : Rule :=
  ⟨"经依法登记注册的食用农产品批发市场、经营食用农产品的生鲜超市、社区菜店的管理，", "参照", "本条例的有关规定", "执行", .analogous⟩
theorem rule_2b7ce37ec522_40 (e : Evidence) :
    review check_2b7ce37ec522_40 e = success check_2b7ce37ec522_40.mode ↔
    e.scope check_2b7ce37ec522_40.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2b7ce37ec522_40.authority = .yes ∧ e.version check_2b7ce37ec522_40.authority = .yes ∧
    route check_2b7ce37ec522_40 e = .yes ∧ e.performed check_2b7ce37ec522_40.act = .yes ∧
    e.conformity check_2b7ce37ec522_40.authority check_2b7ce37ec522_40.act = .yes :=
  success_iff check_2b7ce37ec522_40 e
example : tests check_2b7ce37ec522_40 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第三十七条（节选）　涉及房屋共有部分的维修和治理，可以按照规定使用住宅专项维修资金。
按明文援引核对办理
-/
def check_c5fafa6f8ab2_37 : Rule :=
  ⟨"涉及房屋共有部分的维修和治理，可以", "按照", "规定", "使用住宅专项维修资金", .direct⟩
theorem rule_c5fafa6f8ab2_37 (e : Evidence) :
    review check_c5fafa6f8ab2_37 e = success check_c5fafa6f8ab2_37.mode ↔
    e.scope check_c5fafa6f8ab2_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c5fafa6f8ab2_37.authority = .yes ∧ e.version check_c5fafa6f8ab2_37.authority = .yes ∧
    route check_c5fafa6f8ab2_37 e = .yes ∧ e.performed check_c5fafa6f8ab2_37.act = .yes ∧
    e.conformity check_c5fafa6f8ab2_37.authority check_c5fafa6f8ab2_37.act = .yes :=
  success_iff check_c5fafa6f8ab2_37 e
example : tests check_c5fafa6f8ab2_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
