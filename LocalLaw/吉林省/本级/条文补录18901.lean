import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第三条（节选）　代表建议、批评和意见办理工作坚持以习近平新时代中国特色社会主义思想为指导，深入贯彻习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，践行全过程人民民主，广泛吸纳民意、汇集民智，着力推动解决人民群众最关心最直接最现实的利益问题。
专门事项的工作原则与地方行动
-/
def check_94d34cf9a1e6_3 : Rule :=
  ⟨"代表建议、批评和意见办理工作", ["坚持"], "以习近平新时代中国特色社会主义思想为指导，深入贯彻习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一，充分发挥人民代表大会制度优势，践行全过程人民民主，广泛吸纳民意、汇集民智，着力推动解决人民群众最关心最直接最现实的利益问题"⟩
theorem rule_94d34cf9a1e6_3 (e : Evidence) (f : String → Fact) :
    ((review check_94d34cf9a1e6_3 e).1 = .recorded ↔
      check_94d34cf9a1e6_3.verbs ≠ [] ∧ e.scope check_94d34cf9a1e6_3.context = .yes ∧
      e.sameSubject check_94d34cf9a1e6_3.subject = .yes ∧
      ∀ v ∈ check_94d34cf9a1e6_3.verbs, e.measure v check_94d34cf9a1e6_3.subject = .yes) ∧
    review check_94d34cf9a1e6_3 {e with outcome := f} = ((review check_94d34cf9a1e6_3 e).1, f check_94d34cf9a1e6_3.subject) :=
  ⟨recorded_iff check_94d34cf9a1e6_3 e, outcome_independent check_94d34cf9a1e6_3 e f⟩
example : tests check_94d34cf9a1e6_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第十八条（节选）　省人民代表大会会议设立秘书处。
专门事项的工作原则与地方行动
-/
def check_d63fdf5fb53d_18 : Rule :=
  ⟨"省人民代表大会会议", ["设立"], "秘书处"⟩
theorem rule_d63fdf5fb53d_18 (e : Evidence) (f : String → Fact) :
    ((review check_d63fdf5fb53d_18 e).1 = .recorded ↔
      check_d63fdf5fb53d_18.verbs ≠ [] ∧ e.scope check_d63fdf5fb53d_18.context = .yes ∧
      e.sameSubject check_d63fdf5fb53d_18.subject = .yes ∧
      ∀ v ∈ check_d63fdf5fb53d_18.verbs, e.measure v check_d63fdf5fb53d_18.subject = .yes) ∧
    review check_d63fdf5fb53d_18 {e with outcome := f} = ((review check_d63fdf5fb53d_18 e).1, f check_d63fdf5fb53d_18.subject) :=
  ⟨recorded_iff check_d63fdf5fb53d_18 e, outcome_independent check_d63fdf5fb53d_18 e f⟩
example : tests check_d63fdf5fb53d_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第二十九条（节选）　资金的使用和管理依法接受税务监督和会计监督，并向社会公开。
专门事项的工作原则与地方行动
-/
def check_00447b73b3b8_29 : Rule :=
  ⟨"资金的使用和管理依法", ["接受"], "税务监督和会计监督，并向社会公开"⟩
theorem rule_00447b73b3b8_29 (e : Evidence) (f : String → Fact) :
    ((review check_00447b73b3b8_29 e).1 = .recorded ↔
      check_00447b73b3b8_29.verbs ≠ [] ∧ e.scope check_00447b73b3b8_29.context = .yes ∧
      e.sameSubject check_00447b73b3b8_29.subject = .yes ∧
      ∀ v ∈ check_00447b73b3b8_29.verbs, e.measure v check_00447b73b3b8_29.subject = .yes) ∧
    review check_00447b73b3b8_29 {e with outcome := f} = ((review check_00447b73b3b8_29 e).1, f check_00447b73b3b8_29.subject) :=
  ⟨recorded_iff check_00447b73b3b8_29 e, outcome_independent check_00447b73b3b8_29 e f⟩
example : tests check_00447b73b3b8_29 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第五条（节选）　县以上卫生行政部门对性病防治工作实施统一监督管理。
专门事项的工作原则与地方行动
-/
def check_6af593f55ae3_5 : Rule :=
  ⟨"县以上卫生行政部门对性病防治工作", ["实施"], "统一监督管理"⟩
theorem rule_6af593f55ae3_5 (e : Evidence) (f : String → Fact) :
    ((review check_6af593f55ae3_5 e).1 = .recorded ↔
      check_6af593f55ae3_5.verbs ≠ [] ∧ e.scope check_6af593f55ae3_5.context = .yes ∧
      e.sameSubject check_6af593f55ae3_5.subject = .yes ∧
      ∀ v ∈ check_6af593f55ae3_5.verbs, e.measure v check_6af593f55ae3_5.subject = .yes) ∧
    review check_6af593f55ae3_5 {e with outcome := f} = ((review check_6af593f55ae3_5 e).1, f check_6af593f55ae3_5.subject) :=
  ⟨recorded_iff check_6af593f55ae3_5 e, outcome_independent check_6af593f55ae3_5 e f⟩
example : tests check_6af593f55ae3_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第五条（节选）　常务委员会有关工作机构承担前款所列事项审查监督的具体工作。
专门事项的工作原则与地方行动
-/
def check_18f635aab24a_5 : Rule :=
  ⟨"常务委员会有关工作机构", ["承担"], "前款所列事项审查监督的具体工作"⟩
theorem rule_18f635aab24a_5 (e : Evidence) (f : String → Fact) :
    ((review check_18f635aab24a_5 e).1 = .recorded ↔
      check_18f635aab24a_5.verbs ≠ [] ∧ e.scope check_18f635aab24a_5.context = .yes ∧
      e.sameSubject check_18f635aab24a_5.subject = .yes ∧
      ∀ v ∈ check_18f635aab24a_5.verbs, e.measure v check_18f635aab24a_5.subject = .yes) ∧
    review check_18f635aab24a_5 {e with outcome := f} = ((review check_18f635aab24a_5 e).1, f check_18f635aab24a_5.subject) :=
  ⟨recorded_iff check_18f635aab24a_5 e, outcome_independent check_18f635aab24a_5 e f⟩
example : tests check_18f635aab24a_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第七条（节选）　检察机关、监察机关和审计机关对预防职务犯罪工作依法履行指导、监督职责。
专门事项的工作原则与地方行动
-/
def check_8459f33416d3_7 : Rule :=
  ⟨"检察机关、监察机关和审计机关对预防职务犯罪工作依法", ["履行"], "指导、监督职责"⟩
theorem rule_8459f33416d3_7 (e : Evidence) (f : String → Fact) :
    ((review check_8459f33416d3_7 e).1 = .recorded ↔
      check_8459f33416d3_7.verbs ≠ [] ∧ e.scope check_8459f33416d3_7.context = .yes ∧
      e.sameSubject check_8459f33416d3_7.subject = .yes ∧
      ∀ v ∈ check_8459f33416d3_7.verbs, e.measure v check_8459f33416d3_7.subject = .yes) ∧
    review check_8459f33416d3_7 {e with outcome := f} = ((review check_8459f33416d3_7 e).1, f check_8459f33416d3_7.subject) :=
  ⟨recorded_iff check_8459f33416d3_7 e, outcome_independent check_8459f33416d3_7 e f⟩
example : tests check_8459f33416d3_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
