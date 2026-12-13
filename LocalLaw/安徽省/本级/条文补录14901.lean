import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第十九条（节选）　人民调解委员会可以接受人民法院、公安机关和其他机关的委托，调解委托机关受理的民间纠纷。
明示主体的整句选择办理
-/
def check_d4b4f63cb8ab_19 : Rule :=
  ⟨"人民调解委员会", "人民调解委员会", "", "接受人民法院、公安机关和其他机关的委托，调解委托机关受理的民间纠纷", .choice⟩
theorem rule_d4b4f63cb8ab_19 (e : Evidence) :
    review check_d4b4f63cb8ab_19 e = outcome check_d4b4f63cb8ab_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4b4f63cb8ab_19.context = .yes ∧ e.party check_d4b4f63cb8ab_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4b4f63cb8ab_19.action = .yes ∧ qualification check_d4b4f63cb8ab_19 e = .yes :=
  review_iff check_d4b4f63cb8ab_19 e
example : tests check_d4b4f63cb8ab_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第三十二条（节选）　公安机关交通管理部门应当及时办理。
明示主体的整句履行义务
-/
def check_ac211aa3058c_32 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "及时办理", .duty⟩
theorem rule_ac211aa3058c_32 (e : Evidence) :
    review check_ac211aa3058c_32 e = outcome check_ac211aa3058c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac211aa3058c_32.context = .yes ∧ e.party check_ac211aa3058c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac211aa3058c_32.action = .yes ∧ qualification check_ac211aa3058c_32 e = .yes :=
  review_iff check_ac211aa3058c_32 e
example : tests check_ac211aa3058c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第二十六条（节选）　设区的市和台湾同胞投资集中的县（市、区）人民政府应当指定医疗保健服务定点医院，为台湾同胞就诊提供便利。
明示主体的整句履行义务
-/
def check_e4eaec802e44_26 : Rule :=
  ⟨"设区的市和台湾同胞投资集中的县（市、区）人民政府", "设区的市和台湾同胞投资集中的县（市、区）人民政府", "", "指定医疗保健服务定点医院，为台湾同胞就诊提供便利", .duty⟩
theorem rule_e4eaec802e44_26 (e : Evidence) :
    review check_e4eaec802e44_26 e = outcome check_e4eaec802e44_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4eaec802e44_26.context = .yes ∧ e.party check_e4eaec802e44_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4eaec802e44_26.action = .yes ∧ qualification check_e4eaec802e44_26 e = .yes :=
  review_iff check_e4eaec802e44_26 e
example : tests check_e4eaec802e44_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第四十三条（节选）　省、设区的市人民政府司法行政部门应当会同人民法院、人民检察院、公安机关、国家安全机关建立沟通协调和信息共享机制。
明示主体的整句履行义务
-/
def check_f750bbe7913a_43 : Rule :=
  ⟨"省、设区的市人民政府司法行政部门", "省、设区的市人民政府司法行政部门", "", "会同人民法院、人民检察院、公安机关、国家安全机关建立沟通协调和信息共享机制", .duty⟩
theorem rule_f750bbe7913a_43 (e : Evidence) :
    review check_f750bbe7913a_43 e = outcome check_f750bbe7913a_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_f750bbe7913a_43.context = .yes ∧ e.party check_f750bbe7913a_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f750bbe7913a_43.action = .yes ∧ qualification check_f750bbe7913a_43 e = .yes :=
  review_iff check_f750bbe7913a_43 e
example : tests check_f750bbe7913a_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第十三条（节选）　医疗保健机构应当宣传科学育儿知识，推行和支持母乳喂养，为母乳喂养提供服务。
明示主体的整句履行义务
-/
def check_69b69d4a2061_13 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "宣传科学育儿知识，推行和支持母乳喂养，为母乳喂养提供服务", .duty⟩
theorem rule_69b69d4a2061_13 (e : Evidence) :
    review check_69b69d4a2061_13 e = outcome check_69b69d4a2061_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_69b69d4a2061_13.context = .yes ∧ e.party check_69b69d4a2061_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69b69d4a2061_13.action = .yes ∧ qualification check_69b69d4a2061_13 e = .yes :=
  review_iff check_69b69d4a2061_13 e
example : tests check_69b69d4a2061_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第十四条（节选）　医疗保健机构应当为新生儿建立儿童保健手册，对新生儿进行访视，对婴幼儿进行健康检查和预防接种。
明示主体的整句履行义务
-/
def check_69b69d4a2061_14 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "为新生儿建立儿童保健手册，对新生儿进行访视，对婴幼儿进行健康检查和预防接种", .duty⟩
theorem rule_69b69d4a2061_14 (e : Evidence) :
    review check_69b69d4a2061_14 e = outcome check_69b69d4a2061_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_69b69d4a2061_14.context = .yes ∧ e.party check_69b69d4a2061_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69b69d4a2061_14.action = .yes ∧ qualification check_69b69d4a2061_14 e = .yes :=
  review_iff check_69b69d4a2061_14 e
example : tests check_69b69d4a2061_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第十条（节选）　卫生健康部门以及采供血机构应当支持造血干细胞血样采集工作。
明示主体的整句履行义务
-/
def check_91d7f8d04b25_10 : Rule :=
  ⟨"卫生健康部门以及采供血机构", "卫生健康部门以及采供血机构", "", "支持造血干细胞血样采集工作", .duty⟩
theorem rule_91d7f8d04b25_10 (e : Evidence) :
    review check_91d7f8d04b25_10 e = outcome check_91d7f8d04b25_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_91d7f8d04b25_10.context = .yes ∧ e.party check_91d7f8d04b25_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91d7f8d04b25_10.action = .yes ∧ qualification check_91d7f8d04b25_10 e = .yes :=
  review_iff check_91d7f8d04b25_10 e
example : tests check_91d7f8d04b25_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第四十九条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当联合网信、教育、民政等部门以及共产主义青年团、妇女联合会等人民团体，建立未成年人司法保护工作机制，研究解决未成年人司法保护中的重大疑难问题，加强工作衔接和信息资源共享。
明示主体的整句履行义务
-/
def check_c64f875be52e_49 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门", "公安机关、人民检察院、人民法院和司法行政部门", "", "联合网信、教育、民政等部门以及共产主义青年团、妇女联合会等人民团体，建立未成年人司法保护工作机制，研究解决未成年人司法保护中的重大疑难问题，加强工作衔接和信息资源共享", .duty⟩
theorem rule_c64f875be52e_49 (e : Evidence) :
    review check_c64f875be52e_49 e = outcome check_c64f875be52e_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_c64f875be52e_49.context = .yes ∧ e.party check_c64f875be52e_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c64f875be52e_49.action = .yes ∧ qualification check_c64f875be52e_49 e = .yes :=
  review_iff check_c64f875be52e_49 e
example : tests check_c64f875be52e_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第三十七条（节选）　森林公园经营者应当对森林公园内经营设施等进行定期检查维修，及时消除事故隐患。
明示主体的整句履行义务
-/
def check_e7ee7db05ead_37 : Rule :=
  ⟨"森林公园经营者", "森林公园经营者", "", "对森林公园内经营设施等进行定期检查维修，及时消除事故隐患", .duty⟩
theorem rule_e7ee7db05ead_37 (e : Evidence) :
    review check_e7ee7db05ead_37 e = outcome check_e7ee7db05ead_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7ee7db05ead_37.context = .yes ∧ e.party check_e7ee7db05ead_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7ee7db05ead_37.action = .yes ∧ qualification check_e7ee7db05ead_37 e = .yes :=
  review_iff check_e7ee7db05ead_37 e
example : tests check_e7ee7db05ead_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第六十七条（节选）　居（村）民委员会可以在街道办事处（乡镇人民政府）指导和监督下，根据应急管理的需要负责组织基本保洁、秩序维护、电梯运行等服务，费用由业主承担。
明示主体的整句选择办理
-/
def check_4e5abe519af4_67 : Rule :=
  ⟨"居（村）民委员会", "居（村）民委员会", "", "在街道办事处（乡镇人民政府）指导和监督下，根据应急管理的需要负责组织基本保洁、秩序维护、电梯运行等服务，费用由业主承担", .choice⟩
theorem rule_4e5abe519af4_67 (e : Evidence) :
    review check_4e5abe519af4_67 e = outcome check_4e5abe519af4_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e5abe519af4_67.context = .yes ∧ e.party check_4e5abe519af4_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e5abe519af4_67.action = .yes ∧ qualification check_4e5abe519af4_67 e = .yes :=
  review_iff check_4e5abe519af4_67 e
example : tests check_4e5abe519af4_67 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文节选
第二十一条（节选）　公安机关应当将记分等级情况及时告知经营者，并通过其部门信息网站等形式向社会公布，为公众查询提供便利。
明示主体的整句履行义务
-/
def check_87282fd196db_21 : Rule :=
  ⟨"公安机关", "公安机关", "", "将记分等级情况及时告知经营者，并通过其部门信息网站等形式向社会公布，为公众查询提供便利", .duty⟩
theorem rule_87282fd196db_21 (e : Evidence) :
    review check_87282fd196db_21 e = outcome check_87282fd196db_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_87282fd196db_21.context = .yes ∧ e.party check_87282fd196db_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87282fd196db_21.action = .yes ∧ qualification check_87282fd196db_21 e = .yes :=
  review_iff check_87282fd196db_21 e
example : tests check_87282fd196db_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第五十条（节选）　铁路沿线设区的市、县级人民政府应当与铁路运输企业建立应急协调机制，在运输高峰期或者恶劣气象条件下，组织应急管理、公安、交通运输等有关部门以及轨道交通、公共汽（电）车等公共交通运营企业，做好交通疏解工作。
明示主体的整句履行义务
-/
def check_312269b9ddcc_50 : Rule :=
  ⟨"铁路沿线设区的市、县级人民政府", "铁路沿线设区的市、县级人民政府", "", "与铁路运输企业建立应急协调机制，在运输高峰期或者恶劣气象条件下，组织应急管理、公安、交通运输等有关部门以及轨道交通、公共汽（电）车等公共交通运营企业，做好交通疏解工作", .duty⟩
theorem rule_312269b9ddcc_50 (e : Evidence) :
    review check_312269b9ddcc_50 e = outcome check_312269b9ddcc_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_312269b9ddcc_50.context = .yes ∧ e.party check_312269b9ddcc_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_312269b9ddcc_50.action = .yes ∧ qualification check_312269b9ddcc_50 e = .yes :=
  review_iff check_312269b9ddcc_50 e
example : tests check_312269b9ddcc_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
