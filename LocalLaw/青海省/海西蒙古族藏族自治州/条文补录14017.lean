import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第十条（节选）　木里矿区内依法禁止下列行为：（一）非法开采以及借保护、修复、地质勘查之名盗采煤炭、石料、泥炭、砂石、粘土等矿产资源；（二）违法修建水库、水电站、引（取）水工程等水利设施；（三）开（围）垦、排干、填埋自然湿地、永久性截断湿地水源，改变自然水系状态；（四）违法采挖植物和其他从事破坏草原植被的活动；（五）非法采集、收购、出售国家重点保护野生植物；（六）破坏草原标志和围栏等草原保护设施，擅自占用或者改变实施用途；（七）随意倾倒、抛撒、堆放或者焚烧生活垃圾；（八）擅自引进和投放外来物种；（九）其他破坏生态环境的行为。
按项核对明列禁止
-/
def check_7316a843c8e0_10 : Rule :=
  ⟨"木里矿区内依法禁止下列行为：", .ban, ["非法开采以及借保护、修复、地质勘查之名盗采煤炭、石料、泥炭、砂石、粘土等矿产资源", "违法修建水库、水电站、引（取）水工程等水利设施", "开（围）垦、排干、填埋自然湿地、永久性截断湿地水源，改变自然水系状态", "违法采挖植物和其他从事破坏草原植被的活动", "非法采集、收购、出售国家重点保护野生植物", "破坏草原标志和围栏等草原保护设施，擅自占用或者改变实施用途", "随意倾倒、抛撒、堆放或者焚烧生活垃圾", "擅自引进和投放外来物种", "其他破坏生态环境的行为"]⟩
theorem rule_7316a843c8e0_10 (i : Nat) (e : Evidence) :
    review check_7316a843c8e0_10 i e = positive check_7316a843c8e0_10.mode ↔
    e.scope check_7316a843c8e0_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7316a843c8e0_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7316a843c8e0_10 i e
example : tests check_7316a843c8e0_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
