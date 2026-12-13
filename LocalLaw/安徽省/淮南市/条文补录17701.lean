import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第九条（节选）　机动车和非道路移动机械所有人或者使用人不得擅自拆除排放污染控制装置，不得破坏车载排放诊断系统等设备，保持装置和设备正常运行。
相邻行为分别核对禁止与禁止
-/
def check_f7d4b1485ddf_9 : Rule :=
  ⟨⟨"机动车和非道路移动机械所有人或者使用人", .ban, "擅自拆除排放污染控制装置"⟩, ⟨"", .ban, "破坏车载排放诊断系统等设备，保持装置和设备正常运行"⟩⟩
theorem rule_f7d4b1485ddf_9 (a b : Evidence) :
    review check_f7d4b1485ddf_9 a b =
      (interpret check_f7d4b1485ddf_9.first.mode .yes, interpret check_f7d4b1485ddf_9.second.mode .yes) ↔
      (a.applies check_f7d4b1485ddf_9.first = .yes ∧ a.occurrence check_f7d4b1485ddf_9.first = .yes) ∧
      (b.applies check_f7d4b1485ddf_9.second = .yes ∧ b.occurrence check_f7d4b1485ddf_9.second = .yes) :=
  review_iff check_f7d4b1485ddf_9 a b
example : tests check_f7d4b1485ddf_9 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
