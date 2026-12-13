import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第十六条（节选）　供热设施的维修、养护责任按下列规定划分：（一）供热企业的热源、管网、交换站及交换站出口的配套管网，由供热企业养护、维修和改造，并承担费用；（二）热用户投资建设的供热交换站，工程竣工验收合格后交由供热企业管理，养护、维修费用由供热企业承担，高层建筑供热二次加压的电费和运行维护费用由供热企业承担；（三）居民热用户以分户入户阀门为分界点，分界点外（不含入户阀门）的供热设施由供热企业负责，分界点内的供热设施由热用户负责；（四）非居民热用户以入户阀门井为分界点，分界点外（不含入户阀门）的供热设施由供热企业负责，分界点内的供热设施由热用户负责。
按项核对办理规定
-/
def check_787e04958ef7_16 : Rule :=
  ⟨"供热设施的维修、养护责任按下列规定划分：", .standard, ["供热企业的热源、管网、交换站及交换站出口的配套管网，由供热企业养护、维修和改造，并承担费用", "热用户投资建设的供热交换站，工程竣工验收合格后交由供热企业管理，养护、维修费用由供热企业承担，高层建筑供热二次加压的电费和运行维护费用由供热企业承担", "居民热用户以分户入户阀门为分界点，分界点外（不含入户阀门）的供热设施由供热企业负责，分界点内的供热设施由热用户负责", "非居民热用户以入户阀门井为分界点，分界点外（不含入户阀门）的供热设施由供热企业负责，分界点内的供热设施由热用户负责"]⟩
theorem rule_787e04958ef7_16 (i : Nat) (e : Evidence) :
    review check_787e04958ef7_16 i e = positive check_787e04958ef7_16.mode ↔
    e.scope check_787e04958ef7_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_787e04958ef7_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_787e04958ef7_16 i e
example : tests check_787e04958ef7_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
