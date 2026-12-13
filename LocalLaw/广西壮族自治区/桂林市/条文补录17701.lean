import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第三十三条（节选）　组织、接待老年旅游者的旅行社或者为老年旅游者提供产品和服务的其他经营者，应当对老年人旅游存在的潜在风险、健康要求等进行提示，配备具有基本医疗急救常识的导游或者工作人员，选择适合老年旅游者的旅游项目，不得安排高风险或者高强度的旅游项目。
相邻行为分别核对义务与禁止
-/
def check_21f5f5333ce7_33 : Rule :=
  ⟨⟨"组织、接待老年旅游者的旅行社或者为老年旅游者提供产品和服务的其他经营者，", .duty, "对老年人旅游存在的潜在风险、健康要求等进行提示，配备具有基本医疗急救常识的导游或者工作人员，选择适合老年旅游者的旅游项目"⟩, ⟨"", .ban, "安排高风险或者高强度的旅游项目"⟩⟩
theorem rule_21f5f5333ce7_33 (a b : Evidence) :
    review check_21f5f5333ce7_33 a b =
      (interpret check_21f5f5333ce7_33.first.mode .yes, interpret check_21f5f5333ce7_33.second.mode .yes) ↔
      (a.applies check_21f5f5333ce7_33.first = .yes ∧ a.occurrence check_21f5f5333ce7_33.first = .yes) ∧
      (b.applies check_21f5f5333ce7_33.second = .yes ∧ b.occurrence check_21f5f5333ce7_33.second = .yes) :=
  review_iff check_21f5f5333ce7_33 a b
example : tests check_21f5f5333ce7_33 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
