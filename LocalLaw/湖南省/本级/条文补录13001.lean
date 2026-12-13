import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第二十八条（节选）　乡镇人民代表大会设专职主席，并可以设副主席一人至二人，有条件的地方可以配备专职副主席。
同句分段核对可选行为与可选行为
-/
def check_42ec4a660a56_28 : Rule :=
  ⟨⟨"乡镇人民代表大会设专职主席，并", .option, "设副主席一人至二人"⟩, ⟨"有条件的地方", .option, "配备专职副主席"⟩⟩
theorem rule_42ec4a660a56_28 (a b : Evidence) :
    review check_42ec4a660a56_28 a b =
      (interpret check_42ec4a660a56_28.first.mode .yes, interpret check_42ec4a660a56_28.second.mode .yes) ↔
      (a.applies check_42ec4a660a56_28.first = .yes ∧ a.occurrence check_42ec4a660a56_28.first = .yes) ∧
      (b.applies check_42ec4a660a56_28.second = .yes ∧ b.occurrence check_42ec4a660a56_28.second = .yes) :=
  review_iff check_42ec4a660a56_28 a b
example : tests check_42ec4a660a56_28 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第二十三条（节选）　男女双方对婚姻关系存续期间夫妻共同财产享有知情权，一方有权了解财产状况，另一方不得隐瞒。
同句分段核对权利与禁止
-/
def check_e1ec24e0b964_23 : Rule :=
  ⟨⟨"男女双方对婚姻关系存续期间夫妻共同财产享有知情权，一方", .right, "了解财产状况"⟩, ⟨"另一方", .ban, "隐瞒"⟩⟩
theorem rule_e1ec24e0b964_23 (a b : Evidence) :
    review check_e1ec24e0b964_23 a b =
      (interpret check_e1ec24e0b964_23.first.mode .yes, interpret check_e1ec24e0b964_23.second.mode .yes) ↔
      (a.applies check_e1ec24e0b964_23.first = .yes ∧ a.occurrence check_e1ec24e0b964_23.first = .yes) ∧
      (b.applies check_e1ec24e0b964_23.second = .yes ∧ b.occurrence check_e1ec24e0b964_23.second = .yes) :=
  review_iff check_e1ec24e0b964_23 a b
example : tests check_e1ec24e0b964_23 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第二十八条（节选）　承担施工阶段监理业务的监理机构应当进驻施工现场，派驻施工现场的监理工程师应当具备与该工程施工阶段技术要求相适应的专业知识和管理能力。
同句分段核对义务与义务
-/
def check_abcd02e455d4_28 : Rule :=
  ⟨⟨"承担施工阶段监理业务的监理机构", .duty, "进驻施工现场"⟩, ⟨"派驻施工现场的监理工程师", .duty, "具备与该工程施工阶段技术要求相适应的专业知识和管理能力"⟩⟩
theorem rule_abcd02e455d4_28 (a b : Evidence) :
    review check_abcd02e455d4_28 a b =
      (interpret check_abcd02e455d4_28.first.mode .yes, interpret check_abcd02e455d4_28.second.mode .yes) ↔
      (a.applies check_abcd02e455d4_28.first = .yes ∧ a.occurrence check_abcd02e455d4_28.first = .yes) ∧
      (b.applies check_abcd02e455d4_28.second = .yes ∧ b.occurrence check_abcd02e455d4_28.second = .yes) :=
  review_iff check_abcd02e455d4_28 a b
example : tests check_abcd02e455d4_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第四十条（节选）　电力行政主管部门执法人员依法进行监督检查时，应当有两名以上人员参加，并主动出示行政执法证件，电力企业和用户应当予以配合。
同句分段核对义务与义务
-/
def check_bde946273f03_40 : Rule :=
  ⟨⟨"电力行政主管部门执法人员依法进行监督检查时，", .duty, "有两名以上人员参加，并主动出示行政执法证件"⟩, ⟨"电力企业和用户", .duty, "予以配合"⟩⟩
theorem rule_bde946273f03_40 (a b : Evidence) :
    review check_bde946273f03_40 a b =
      (interpret check_bde946273f03_40.first.mode .yes, interpret check_bde946273f03_40.second.mode .yes) ↔
      (a.applies check_bde946273f03_40.first = .yes ∧ a.occurrence check_bde946273f03_40.first = .yes) ∧
      (b.applies check_bde946273f03_40.second = .yes ∧ b.occurrence check_bde946273f03_40.second = .yes) :=
  review_iff check_bde946273f03_40 a b
example : tests check_bde946273f03_40 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
