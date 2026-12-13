import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四十一条（节选）　市人民代表大会常务委员会主任、秘书长，市长，市中级人民法院院长，市人民检察院检察长的候选人数一般应当多1人，进行差额选举；如果提名的候选人只有1人，也可以等额选举。
义务和选项分句分别核对
-/
def check_04048ecbfdd0_41 : Rule :=
  ⟨⟨"市人民代表大会常务委员会主任、秘书长，市长，市中级人民法院院长，市人民检察院检察长的候选人数一般", .duty, "多1人，进行差额选举"⟩, ⟨"如果提名的候选人只有1人，也", .option, "等额选举"⟩⟩
theorem rule_04048ecbfdd0_41 (a b : Evidence) :
    verified check_04048ecbfdd0_41.first a (review check_04048ecbfdd0_41 a b).1 ∧
    verified check_04048ecbfdd0_41.second b (review check_04048ecbfdd0_41 a b).2 :=
  verified_pair check_04048ecbfdd0_41 a b
example : tests check_04048ecbfdd0_41 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》规定的基本原则，从本市的具体情况和实际需要出发，依照法定的权限和程序，不得与宪法、法律、行政法规和本省地方性法规相抵触。
义务和禁令分句分别核对
-/
def check_3147a4f1ca12_3 : Rule :=
  ⟨⟨"制定地方性法规", .duty, "遵循《中华人民共和国立法法》规定的基本原则，从本市的具体情况和实际需要出发，依照法定的权限和程序"⟩, ⟨"", .ban, "与宪法、法律、行政法规和本省地方性法规相抵触"⟩⟩
theorem rule_3147a4f1ca12_3 (a b : Evidence) :
    verified check_3147a4f1ca12_3.first a (review check_3147a4f1ca12_3 a b).1 ∧
    verified check_3147a4f1ca12_3.second b (review check_3147a4f1ca12_3 a b).2 :=
  verified_pair check_3147a4f1ca12_3 a b
example : tests check_3147a4f1ca12_3 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第十六条（节选）　市人民代表大会有关专门委员会和常务委员会工作机构应当指导地方性法规草案的起草工作，可以参与地方性法规草案起草的调查研究、论证，了解情况。
义务和选项分句分别核对
-/
def check_3147a4f1ca12_16 : Rule :=
  ⟨⟨"市人民代表大会有关专门委员会和常务委员会工作机构", .duty, "指导地方性法规草案的起草工作"⟩, ⟨"", .option, "参与地方性法规草案起草的调查研究、论证，了解情况"⟩⟩
theorem rule_3147a4f1ca12_16 (a b : Evidence) :
    verified check_3147a4f1ca12_16.first a (review check_3147a4f1ca12_16 a b).1 ∧
    verified check_3147a4f1ca12_16.second b (review check_3147a4f1ca12_16 a b).2 :=
  verified_pair check_3147a4f1ca12_16 a b
example : tests check_3147a4f1ca12_16 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第二十一条（节选）　建成的水土保持设施应当按照国家技术标准进行检查验收；验收合格的，应当建立档案，设立标志，实行管护责任制。
义务和义务分句分别核对
-/
def check_57e9a59c4355_21 : Rule :=
  ⟨⟨"建成的水土保持设施", .duty, "按照国家技术标准进行检查验收"⟩, ⟨"验收合格的，", .duty, "建立档案，设立标志，实行管护责任制"⟩⟩
theorem rule_57e9a59c4355_21 (a b : Evidence) :
    verified check_57e9a59c4355_21.first a (review check_57e9a59c4355_21 a b).1 ∧
    verified check_57e9a59c4355_21.second b (review check_57e9a59c4355_21 a b).2 :=
  verified_pair check_57e9a59c4355_21 a b
example : tests check_57e9a59c4355_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第十二条（节选）　景区门前道路必须保持畅通，禁止摆摊设点、堆物作业、乱停乱放车辆。
义务和禁令分句分别核对
-/
def check_93f65d7999e0_12 : Rule :=
  ⟨⟨"景区门前道路", .duty, "保持畅通"⟩, ⟨"", .ban, "摆摊设点、堆物作业、乱停乱放车辆"⟩⟩
theorem rule_93f65d7999e0_12 (a b : Evidence) :
    verified check_93f65d7999e0_12.first a (review check_93f65d7999e0_12 a b).1 ∧
    verified check_93f65d7999e0_12.second b (review check_93f65d7999e0_12 a b).2 :=
  verified_pair check_93f65d7999e0_12 a b
example : tests check_93f65d7999e0_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
