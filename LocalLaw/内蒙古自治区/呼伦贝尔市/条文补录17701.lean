import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第七条（节选）　任何组织和个人都应当爱护城镇绿化成果，对破坏城镇树木、绿化设施、侵占绿地的行为，有权进行劝阻、投诉和举报。
相邻行为分别核对义务与权利
-/
def check_716b915a4f5e_7 : Rule :=
  ⟨⟨"任何组织和个人都", .duty, "爱护城镇绿化成果，对破坏城镇树木、绿化设施、侵占绿地的行为"⟩, ⟨"", .right, "进行劝阻、投诉和举报"⟩⟩
theorem rule_716b915a4f5e_7 (a b : Evidence) :
    review check_716b915a4f5e_7 a b =
      (interpret check_716b915a4f5e_7.first.mode .yes, interpret check_716b915a4f5e_7.second.mode .yes) ↔
      (a.applies check_716b915a4f5e_7.first = .yes ∧ a.occurrence check_716b915a4f5e_7.first = .yes) ∧
      (b.applies check_716b915a4f5e_7.second = .yes ∧ b.occurrence check_716b915a4f5e_7.second = .yes) :=
  review_iff check_716b915a4f5e_7 a b
example : tests check_716b915a4f5e_7 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第十二条（节选）　保护英雄烈士纪念设施和爱国主义教育基地，不得破坏爱国主义教育基地设施，不得从事有损纪念英雄烈士氛围的活动；
相邻行为分别核对禁止与禁止
-/
def check_f609c299a580_12 : Rule :=
  ⟨⟨"保护英雄烈士纪念设施和爱国主义教育基地，", .ban, "破坏爱国主义教育基地设施"⟩, ⟨"", .ban, "从事有损纪念英雄烈士氛围的活动"⟩⟩
theorem rule_f609c299a580_12 (a b : Evidence) :
    review check_f609c299a580_12 a b =
      (interpret check_f609c299a580_12.first.mode .yes, interpret check_f609c299a580_12.second.mode .yes) ↔
      (a.applies check_f609c299a580_12.first = .yes ∧ a.occurrence check_f609c299a580_12.first = .yes) ∧
      (b.applies check_f609c299a580_12.second = .yes ∧ b.occurrence check_f609c299a580_12.second = .yes) :=
  review_iff check_f609c299a580_12 a b
example : tests check_f609c299a580_12 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
