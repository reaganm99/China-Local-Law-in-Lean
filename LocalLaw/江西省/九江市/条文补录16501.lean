import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第三十八条（节选）　未取得城市道路客运经营许可或者驾驶人无道路客运从业资格的，不得从事城市道路客运经营活动，交通运输、公安机关交通管理等部门应当加强监管。
并列分句核对禁止与义务
-/
def check_b8255bb92e67_38 : Rule :=
  ⟨⟨"未取得城市道路客运经营许可或者驾驶人无道路客运从业资格的，", .ban, "从事城市道路客运经营活动"⟩, ⟨"交通运输、公安机关交通管理等部门", .duty, "加强监管"⟩⟩
theorem rule_b8255bb92e67_38 (a b : Evidence) :
    review check_b8255bb92e67_38 a b =
      (interpret check_b8255bb92e67_38.first.mode .yes, interpret check_b8255bb92e67_38.second.mode .yes) ↔
      (a.applies check_b8255bb92e67_38.first = .yes ∧ a.occurrence check_b8255bb92e67_38.first = .yes) ∧
      (b.applies check_b8255bb92e67_38.second = .yes ∧ b.occurrence check_b8255bb92e67_38.second = .yes) :=
  review_iff check_b8255bb92e67_38 a b
example : tests check_b8255bb92e67_38 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
