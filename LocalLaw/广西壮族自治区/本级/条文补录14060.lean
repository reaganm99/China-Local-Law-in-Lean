import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第三十八条（节选）　当主席因故不能担任职务或者缺位时，由主席团在副主席中推选一人代理主席的职务，直到主席恢复工作或者本级人民代表大会选出新的主席为止。
所列场合的承办核对
-/
def check_d4a1151fe19d_38 : Rule :=
  ⟨"当主席因故不能担任职务或者缺位时", .atOccasion, "主席团在副主席中推选一人代理主席的职务，直到主席恢复工作或者本级人民代表大会选出新的主席为止"⟩
theorem rule_d4a1151fe19d_38 (e : Evidence) :
    review check_d4a1151fe19d_38 e = .recorded ↔ e.scope check_d4a1151fe19d_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d4a1151fe19d_38 e = .yes ∧ e.office check_d4a1151fe19d_38.handling = .yes ∧
      e.action check_d4a1151fe19d_38.handling = .yes :=
  recorded_iff check_d4a1151fe19d_38 e
example : tests check_d4a1151fe19d_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第二十条（节选）　自治区人民代表大会授权自治区人民代表大会常务委员会审议的代表议案、自治区人民代表大会主席团决定交有关专门委员会在闭会期间审议的代表议案，由自治区人民代表大会常务委员会办公厅将有关材料交有关专门委员会研究办理。
明列事项的承办核对
-/
def check_e269e9779c04_20 : Rule :=
  ⟨"自治区人民代表大会授权自治区人民代表大会常务委员会审议的代表议案、自治区人民代表大会主席团决定交有关专门委员会在闭会期间审议的代表议案", .matter, "自治区人民代表大会常务委员会办公厅将有关材料交有关专门委员会研究办理"⟩
theorem rule_e269e9779c04_20 (e : Evidence) :
    review check_e269e9779c04_20 e = .recorded ↔ e.scope check_e269e9779c04_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e269e9779c04_20 e = .yes ∧ e.office check_e269e9779c04_20.handling = .yes ∧
      e.action check_e269e9779c04_20.handling = .yes :=
  recorded_iff check_e269e9779c04_20 e
example : tests check_e269e9779c04_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四十三条（节选）　行业性、区域性工资集体协商的职工方协商代表，由行业、区域工会选派，并经公示后产生。
明列事项的承办核对
-/
def check_666f3d3ea3ae_43 : Rule :=
  ⟨"行业性、区域性工资集体协商的职工方协商代表", .matter, "行业、区域工会选派，并经公示后产生"⟩
theorem rule_666f3d3ea3ae_43 (e : Evidence) :
    review check_666f3d3ea3ae_43 e = .recorded ↔ e.scope check_666f3d3ea3ae_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_666f3d3ea3ae_43 e = .yes ∧ e.office check_666f3d3ea3ae_43.handling = .yes ∧
      e.action check_666f3d3ea3ae_43.handling = .yes :=
  recorded_iff check_666f3d3ea3ae_43 e
example : tests check_666f3d3ea3ae_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第九条（节选）　自治区地方农业环境质量标准，由自治区人民政府农业行政主管部门会同自治区人民政府环境保护行政主管部门和有关部门拟订，报自治区人民政府批准执行。
明列事项的承办核对
-/
def check_38c2bb4ab0e1_9 : Rule :=
  ⟨"自治区地方农业环境质量标准", .matter, "自治区人民政府农业行政主管部门会同自治区人民政府环境保护行政主管部门和有关部门拟订，报自治区人民政府批准执行"⟩
theorem rule_38c2bb4ab0e1_9 (e : Evidence) :
    review check_38c2bb4ab0e1_9 e = .recorded ↔ e.scope check_38c2bb4ab0e1_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_38c2bb4ab0e1_9 e = .yes ∧ e.office check_38c2bb4ab0e1_9.handling = .yes ∧
      e.action check_38c2bb4ab0e1_9.handling = .yes :=
  recorded_iff check_38c2bb4ab0e1_9 e
example : tests check_38c2bb4ab0e1_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第十三条（节选）　外商投资企业工会的专职工作人员的工资、奖金、补贴，由所在企业行政支付。
明列事项的承办核对
-/
def check_56290dbb403d_13 : Rule :=
  ⟨"外商投资企业工会的专职工作人员的工资、奖金、补贴", .matter, "所在企业行政支付"⟩
theorem rule_56290dbb403d_13 (e : Evidence) :
    review check_56290dbb403d_13 e = .recorded ↔ e.scope check_56290dbb403d_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_56290dbb403d_13 e = .yes ∧ e.office check_56290dbb403d_13.handling = .yes ∧
      e.action check_56290dbb403d_13.handling = .yes :=
  recorded_iff check_56290dbb403d_13 e
example : tests check_56290dbb403d_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第十八条（节选）　代表参加视察、专题调研活动形成的报告，由本级人民代表大会常务委员会办事机构或者乡、民族乡、镇人民代表大会主席团转交有关机关、组织研究处理。
明列事项的承办核对
-/
def check_ffa403c61c12_18 : Rule :=
  ⟨"代表参加视察、专题调研活动形成的报告", .matter, "本级人民代表大会常务委员会办事机构或者乡、民族乡、镇人民代表大会主席团转交有关机关、组织研究处理"⟩
theorem rule_ffa403c61c12_18 (e : Evidence) :
    review check_ffa403c61c12_18 e = .recorded ↔ e.scope check_ffa403c61c12_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ffa403c61c12_18 e = .yes ∧ e.office check_ffa403c61c12_18.handling = .yes ∧
      e.action check_ffa403c61c12_18.handling = .yes :=
  recorded_iff check_ffa403c61c12_18 e
example : tests check_ffa403c61c12_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第十条（节选）　现有的碍航闸坝，由县级以上人民政府责成原建设单位限期采取补救措施。
明列事项的承办核对
-/
def check_1082d7ebd9a5_10 : Rule :=
  ⟨"现有的碍航闸坝", .matter, "县级以上人民政府责成原建设单位限期采取补救措施"⟩
theorem rule_1082d7ebd9a5_10 (e : Evidence) :
    review check_1082d7ebd9a5_10 e = .recorded ↔ e.scope check_1082d7ebd9a5_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1082d7ebd9a5_10 e = .yes ∧ e.office check_1082d7ebd9a5_10.handling = .yes ∧
      e.action check_1082d7ebd9a5_10.handling = .yes :=
  recorded_iff check_1082d7ebd9a5_10 e
example : tests check_1082d7ebd9a5_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第十四条（节选）　受益范围跨越两个以上行政区域的水利工程，由其共同的上一级人民政府水行政主管部门或者该部门委托的单位负责管理。
明列事项的承办核对
-/
def check_2a70b631d5a6_14 : Rule :=
  ⟨"受益范围跨越两个以上行政区域的水利工程", .matter, "其共同的上一级人民政府水行政主管部门或者该部门委托的单位负责管理"⟩
theorem rule_2a70b631d5a6_14 (e : Evidence) :
    review check_2a70b631d5a6_14 e = .recorded ↔ e.scope check_2a70b631d5a6_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2a70b631d5a6_14 e = .yes ∧ e.office check_2a70b631d5a6_14.handling = .yes ∧
      e.action check_2a70b631d5a6_14.handling = .yes :=
  recorded_iff check_2a70b631d5a6_14 e
example : tests check_2a70b631d5a6_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第七条（节选）　对提供邮政普遍服务的邮政营业场所或者邮件处理场所的建设用地，由县级以上人民政府按照国家有关规定划拨，所划拨的建设用地依法减免城镇土地使用税。
明列事项的承办核对
-/
def check_395b168e7eb3_7 : Rule :=
  ⟨"对提供邮政普遍服务的邮政营业场所或者邮件处理场所的建设用地", .matter, "县级以上人民政府按照国家有关规定划拨，所划拨的建设用地依法减免城镇土地使用税"⟩
theorem rule_395b168e7eb3_7 (e : Evidence) :
    review check_395b168e7eb3_7 e = .recorded ↔ e.scope check_395b168e7eb3_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_395b168e7eb3_7 e = .yes ∧ e.office check_395b168e7eb3_7.handling = .yes ∧
      e.action check_395b168e7eb3_7.handling = .yes :=
  recorded_iff check_395b168e7eb3_7 e
example : tests check_395b168e7eb3_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第十三条（节选）　开发钟乳石洞穴进行旅游活动，由开发地设区的市自然资源主管部门征求设区的市文化和旅游主管部门的意见后批准。
明列事项的承办核对
-/
def check_411729dea105_13 : Rule :=
  ⟨"开发钟乳石洞穴进行旅游活动", .matter, "开发地设区的市自然资源主管部门征求设区的市文化和旅游主管部门的意见后批准"⟩
theorem rule_411729dea105_13 (e : Evidence) :
    review check_411729dea105_13 e = .recorded ↔ e.scope check_411729dea105_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_411729dea105_13 e = .yes ∧ e.office check_411729dea105_13.handling = .yes ∧
      e.action check_411729dea105_13.handling = .yes :=
  recorded_iff check_411729dea105_13 e
example : tests check_411729dea105_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
