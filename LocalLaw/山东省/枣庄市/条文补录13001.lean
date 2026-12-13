import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第七条（节选）　任何单位和个人不得破坏、损坏、非法占用或者非法利用农村公路、公路用地以及公路附属设施，不得非法干涉农村公路建设、管理、养护、运营工作。
同句分段核对禁止与禁止
-/
def check_896bd4a8338d_7 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "破坏、损坏、非法占用或者非法利用农村公路、公路用地以及公路附属设施"⟩, ⟨"", .ban, "非法干涉农村公路建设、管理、养护、运营工作"⟩⟩
theorem rule_896bd4a8338d_7 (a b : Evidence) :
    review check_896bd4a8338d_7 a b =
      (interpret check_896bd4a8338d_7.first.mode .yes, interpret check_896bd4a8338d_7.second.mode .yes) ↔
      (a.applies check_896bd4a8338d_7.first = .yes ∧ a.occurrence check_896bd4a8338d_7.first = .yes) ∧
      (b.applies check_896bd4a8338d_7.second = .yes ∧ b.occurrence check_896bd4a8338d_7.second = .yes) :=
  review_iff check_896bd4a8338d_7 a b
example : tests check_896bd4a8338d_7 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第二十二条（节选）　规划部门应当依据山体保护专项规划对山体周边的开发建设进行控制，开发建设应当与周围山体景观、自然风貌相协调。
同句分段核对义务与义务
-/
def check_0970d1bafc92_22 : Rule :=
  ⟨⟨"规划部门", .duty, "依据山体保护专项规划对山体周边的开发建设进行控制"⟩, ⟨"开发建设", .duty, "与周围山体景观、自然风貌相协调"⟩⟩
theorem rule_0970d1bafc92_22 (a b : Evidence) :
    review check_0970d1bafc92_22 a b =
      (interpret check_0970d1bafc92_22.first.mode .yes, interpret check_0970d1bafc92_22.second.mode .yes) ↔
      (a.applies check_0970d1bafc92_22.first = .yes ∧ a.occurrence check_0970d1bafc92_22.first = .yes) ∧
      (b.applies check_0970d1bafc92_22.second = .yes ∧ b.occurrence check_0970d1bafc92_22.second = .yes) :=
  review_iff check_0970d1bafc92_22 a b
example : tests check_0970d1bafc92_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第二十四条（节选）　对电梯轿厢进行装修时，应当采用不影响电梯安全运行的材料和工艺，电梯轿厢重量的变动应当符合电梯安全技术规范和标准。
同句分段核对义务与义务
-/
def check_89b9dfa76827_24 : Rule :=
  ⟨⟨"对电梯轿厢进行装修时，", .duty, "采用不影响电梯安全运行的材料和工艺"⟩, ⟨"电梯轿厢重量的变动", .duty, "符合电梯安全技术规范和标准"⟩⟩
theorem rule_89b9dfa76827_24 (a b : Evidence) :
    review check_89b9dfa76827_24 a b =
      (interpret check_89b9dfa76827_24.first.mode .yes, interpret check_89b9dfa76827_24.second.mode .yes) ↔
      (a.applies check_89b9dfa76827_24.first = .yes ∧ a.occurrence check_89b9dfa76827_24.first = .yes) ∧
      (b.applies check_89b9dfa76827_24.second = .yes ∧ b.occurrence check_89b9dfa76827_24.second = .yes) :=
  review_iff check_89b9dfa76827_24 a b
example : tests check_89b9dfa76827_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
