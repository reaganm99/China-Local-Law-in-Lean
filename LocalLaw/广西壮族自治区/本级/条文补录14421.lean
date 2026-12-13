import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第十六条（节选）　任何部门、团体、单位与国外签署涉及国家自然保护区的协议，必须征得国家林业主管部门的同意；涉及地方自然保护区的，必须征得自治区林业主管部门的同意。
同句分段核对义务与义务
-/
def check_ad12079c27ff_16 : Rule :=
  ⟨⟨"任何部门、团体、单位与国外签署涉及国家自然保护区的协议，", .duty, "征得国家林业主管部门的同意"⟩, ⟨"涉及地方自然保护区的，", .duty, "征得自治区林业主管部门的同意"⟩⟩
theorem rule_ad12079c27ff_16 (a b : Evidence) :
    review check_ad12079c27ff_16 a b =
      (interpret check_ad12079c27ff_16.first.mode .yes, interpret check_ad12079c27ff_16.second.mode .yes) ↔
      (a.applies check_ad12079c27ff_16.first = .yes ∧ a.occurrence check_ad12079c27ff_16.first = .yes) ∧
      (b.applies check_ad12079c27ff_16.second = .yes ∧ b.occurrence check_ad12079c27ff_16.second = .yes) :=
  review_iff check_ad12079c27ff_16 a b
example : tests check_ad12079c27ff_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
