import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第六条（节选）　市人民代表大会常务委员会和县、区人民代表大会常务委员会应当为代表议案，质询案，建议、批评和意见工作提供必要的条件，有关工作机构应当为代表议案，质询案，建议、批评和意见工作提供必要的服务。
义务和义务分句分别核对
-/
def check_d7a4c312e6e7_6 : Rule :=
  ⟨⟨"市人民代表大会常务委员会和县、区人民代表大会常务委员会", .duty, "为代表议案，质询案，建议、批评和意见工作提供必要的条件"⟩, ⟨"有关工作机构", .duty, "为代表议案，质询案，建议、批评和意见工作提供必要的服务"⟩⟩
theorem rule_d7a4c312e6e7_6 (a b : Evidence) :
    verified check_d7a4c312e6e7_6.first a (review check_d7a4c312e6e7_6 a b).1 ∧
    verified check_d7a4c312e6e7_6.second b (review check_d7a4c312e6e7_6 a b).2 :=
  verified_pair check_d7a4c312e6e7_6 a b
example : tests check_d7a4c312e6e7_6 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第四十五条（节选）　市人民代表大会常务委员会应当对代表建议、批评和意见的办理工作进行监督检查，可以组织代表对建议、批评和意见的办理工作进行视察、检查。
义务和选项分句分别核对
-/
def check_d7a4c312e6e7_45 : Rule :=
  ⟨⟨"市人民代表大会常务委员会", .duty, "对代表建议、批评和意见的办理工作进行监督检查"⟩, ⟨"", .option, "组织代表对建议、批评和意见的办理工作进行视察、检查"⟩⟩
theorem rule_d7a4c312e6e7_45 (a b : Evidence) :
    verified check_d7a4c312e6e7_45.first a (review check_d7a4c312e6e7_45 a b).1 ∧
    verified check_d7a4c312e6e7_45.second b (review check_d7a4c312e6e7_45 a b).2 :=
  verified_pair check_d7a4c312e6e7_45 a b
example : tests check_d7a4c312e6e7_45 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第三十三条（节选）　农村公路养护工程影响车辆、行人通行时，施工单位应当在绕行路口设置明显的施工标志、安全标志；不能绕行的，应当修建临时道路，保证车辆和行人的通行。
义务和义务分句分别核对
-/
def check_fdc9dd0261d6_33 : Rule :=
  ⟨⟨"农村公路养护工程影响车辆、行人通行时，施工单位", .duty, "在绕行路口设置明显的施工标志、安全标志"⟩, ⟨"不能绕行的，", .duty, "修建临时道路，保证车辆和行人的通行"⟩⟩
theorem rule_fdc9dd0261d6_33 (a b : Evidence) :
    verified check_fdc9dd0261d6_33.first a (review check_fdc9dd0261d6_33 a b).1 ∧
    verified check_fdc9dd0261d6_33.second b (review check_fdc9dd0261d6_33 a b).2 :=
  verified_pair check_fdc9dd0261d6_33 a b
example : tests check_fdc9dd0261d6_33 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第十二条（节选）　勘察、设计单位应当按照海绵城市建设技术规范和标准进行勘察、设计，不得降低海绵城市建设管控的指标要求和海绵城市设施的建设标准，并对勘察、设计质量负责。
义务和禁令分句分别核对
-/
def check_f1fbfd5b9a98_12 : Rule :=
  ⟨⟨"勘察、设计单位", .duty, "按照海绵城市建设技术规范和标准进行勘察、设计"⟩, ⟨"", .ban, "降低海绵城市建设管控的指标要求和海绵城市设施的建设标准，并对勘察、设计质量负责"⟩⟩
theorem rule_f1fbfd5b9a98_12 (a b : Evidence) :
    verified check_f1fbfd5b9a98_12.first a (review check_f1fbfd5b9a98_12 a b).1 ∧
    verified check_f1fbfd5b9a98_12.second b (review check_f1fbfd5b9a98_12 a b).2 :=
  verified_pair check_f1fbfd5b9a98_12 a b
example : tests check_f1fbfd5b9a98_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第十七条（节选）　餐厨废弃物应当由取得特许经营权的企业集中处置，任何单位和个人不得擅自处理。
义务和禁令分句分别核对
-/
def check_484ceb686cc5_17 : Rule :=
  ⟨⟨"餐厨废弃物", .duty, "由取得特许经营权的企业集中处置"⟩, ⟨"任何单位和个人", .ban, "擅自处理"⟩⟩
theorem rule_484ceb686cc5_17 (a b : Evidence) :
    verified check_484ceb686cc5_17.first a (review check_484ceb686cc5_17 a b).1 ∧
    verified check_484ceb686cc5_17.second b (review check_484ceb686cc5_17 a b).2 :=
  verified_pair check_484ceb686cc5_17 a b
example : tests check_484ceb686cc5_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第十六条（节选）　恒山风景名胜区管理机构应当在恒山风景名胜区入口处设立风景名胜区标志，并沿划定范围设立界碑（桩），标明保护区界，任何单位和个人不得损毁或者擅自改变。
义务和禁令分句分别核对
-/
def check_3c85cd6c83a1_16 : Rule :=
  ⟨⟨"恒山风景名胜区管理机构", .duty, "在恒山风景名胜区入口处设立风景名胜区标志，并沿划定范围设立界碑（桩），标明保护区界"⟩, ⟨"任何单位和个人", .ban, "损毁或者擅自改变"⟩⟩
theorem rule_3c85cd6c83a1_16 (a b : Evidence) :
    verified check_3c85cd6c83a1_16.first a (review check_3c85cd6c83a1_16 a b).1 ∧
    verified check_3c85cd6c83a1_16.second b (review check_3c85cd6c83a1_16 a b).2 :=
  verified_pair check_3c85cd6c83a1_16 a b
example : tests check_3c85cd6c83a1_16 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
