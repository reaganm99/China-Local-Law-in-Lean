import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第二十四条（节选）　对河道堤防、护岸、闸、坝等水工程及其堤防管理房、界桩、公示牌、堤防里程桩、堤顶（坝顶、闸代桥）限重限宽限高等相关设施，各类防汛设施，水文水质监测、测量和控制设施，以及其他相关环保、通信、照明、河岸地质监测等设施，应当严加保护，任何单位和个人不得侵占、毁坏。
并列分句核对义务与禁止
-/
def check_75e68386fdae_24 : Rule :=
  ⟨⟨"对河道堤防、护岸、闸、坝等水工程及其堤防管理房、界桩、公示牌、堤防里程桩、堤顶（坝顶、闸代桥）限重限宽限高等相关设施，各类防汛设施，水文水质监测、测量和控制设施，以及其他相关环保、通信、照明、河岸地质监测等设施，", .duty, "严加保护"⟩, ⟨"任何单位和个人", .ban, "侵占、毁坏"⟩⟩
theorem rule_75e68386fdae_24 (a b : Evidence) :
    review check_75e68386fdae_24 a b =
      (interpret check_75e68386fdae_24.first.mode .yes, interpret check_75e68386fdae_24.second.mode .yes) ↔
      (a.applies check_75e68386fdae_24.first = .yes ∧ a.occurrence check_75e68386fdae_24.first = .yes) ∧
      (b.applies check_75e68386fdae_24.second = .yes ∧ b.occurrence check_75e68386fdae_24.second = .yes) :=
  review_iff check_75e68386fdae_24 a b
example : tests check_75e68386fdae_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
