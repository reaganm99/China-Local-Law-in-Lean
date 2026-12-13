import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第二十条（节选）　管理人将其管理的公共体育设施主体部分以外的附属部分出租用于商业用途的，承租人提供的服务项目应当与群众性体育活动直接相关，并且不得影响设施主体部分的功能、用途。
同句分段核对义务与禁止
-/
def check_95eacf9f6f5d_20 : Rule :=
  ⟨⟨"管理人将其管理的公共体育设施主体部分以外的附属部分出租用于商业用途的，承租人提供的服务项目", .duty, "与群众性体育活动直接相关"⟩, ⟨"并且", .ban, "影响设施主体部分的功能、用途"⟩⟩
theorem rule_95eacf9f6f5d_20 (a b : Evidence) :
    review check_95eacf9f6f5d_20 a b =
      (interpret check_95eacf9f6f5d_20.first.mode .yes, interpret check_95eacf9f6f5d_20.second.mode .yes) ↔
      (a.applies check_95eacf9f6f5d_20.first = .yes ∧ a.occurrence check_95eacf9f6f5d_20.first = .yes) ∧
      (b.applies check_95eacf9f6f5d_20.second = .yes ∧ b.occurrence check_95eacf9f6f5d_20.second = .yes) :=
  review_iff check_95eacf9f6f5d_20 a b
example : tests check_95eacf9f6f5d_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
