import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四十条（节选）　城乡社区综合服务设施用房按照下列标准规划建设：（一）城镇的社区和易地搬迁集中居住点的综合服务设施用房，按照国家标准，可以采取新建、改造、购买、租赁、项目配套和整合共享等方式解决。（二）新建住宅小区、旧城连片改造居民区的社区综合服务设施用房，应当按照每百户居民不低于建筑面积三十平方米的标准纳入建设工程规划，与建设项目同步设计、同步施工、同步验收、同步交付使用。（三）其他社区综合服务设施用房，按照国家标准建设。
按项核对办理规定
-/
def check_d296dc6e4d52_40 : Rule :=
  ⟨"城乡社区综合服务设施用房按照下列标准规划建设：", .standard, ["城镇的社区和易地搬迁集中居住点的综合服务设施用房，按照国家标准，可以采取新建、改造、购买、租赁、项目配套和整合共享等方式解决", "新建住宅小区、旧城连片改造居民区的社区综合服务设施用房，应当按照每百户居民不低于建筑面积三十平方米的标准纳入建设工程规划，与建设项目同步设计、同步施工、同步验收、同步交付使用", "其他社区综合服务设施用房，按照国家标准建设"]⟩
theorem rule_d296dc6e4d52_40 (i : Nat) (e : Evidence) :
    review check_d296dc6e4d52_40 i e = positive check_d296dc6e4d52_40.mode ↔
    e.scope check_d296dc6e4d52_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d296dc6e4d52_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d296dc6e4d52_40 i e
example : tests check_d296dc6e4d52_40 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
