import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第十九条（节选）　房屋使用安全责任人履行房屋使用安全管理义务，以及住房和城乡建设等行政主管部门或者镇（乡）人民政府、街道办事处履行房屋使用安全监督管理职责时，相关所有权人、使用人应当予以配合，不得拒绝或者阻挠。
相邻行为分别核对义务与禁止
-/
def check_2106932b6914_19 : Rule :=
  ⟨⟨"房屋使用安全责任人履行房屋使用安全管理义务，以及住房和城乡建设等行政主管部门或者镇（乡）人民政府、街道办事处履行房屋使用安全监督管理职责时，相关所有权人、使用人", .duty, "予以配合"⟩, ⟨"", .ban, "拒绝或者阻挠"⟩⟩
theorem rule_2106932b6914_19 (a b : Evidence) :
    review check_2106932b6914_19 a b =
      (interpret check_2106932b6914_19.first.mode .yes, interpret check_2106932b6914_19.second.mode .yes) ↔
      (a.applies check_2106932b6914_19.first = .yes ∧ a.occurrence check_2106932b6914_19.first = .yes) ∧
      (b.applies check_2106932b6914_19.second = .yes ∧ b.occurrence check_2106932b6914_19.second = .yes) :=
  review_iff check_2106932b6914_19 a b
example : tests check_2106932b6914_19 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第三十六条（节选）　志愿服务组织、志愿服务团队应当为志愿者参与志愿服务活动提供必要的安全保障，对可能发生人身危险的志愿服务活动，应当告知可能发生的风险和防范知识，制定应急措施。
相邻行为分别核对义务与义务
-/
def check_47fe2886eb36_36 : Rule :=
  ⟨⟨"志愿服务组织、志愿服务团队", .duty, "为志愿者参与志愿服务活动提供必要的安全保障，对可能发生人身危险的志愿服务活动"⟩, ⟨"", .duty, "告知可能发生的风险和防范知识，制定应急措施"⟩⟩
theorem rule_47fe2886eb36_36 (a b : Evidence) :
    review check_47fe2886eb36_36 a b =
      (interpret check_47fe2886eb36_36.first.mode .yes, interpret check_47fe2886eb36_36.second.mode .yes) ↔
      (a.applies check_47fe2886eb36_36.first = .yes ∧ a.occurrence check_47fe2886eb36_36.first = .yes) ∧
      (b.applies check_47fe2886eb36_36.second = .yes ∧ b.occurrence check_47fe2886eb36_36.second = .yes) :=
  review_iff check_47fe2886eb36_36 a b
example : tests check_47fe2886eb36_36 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
