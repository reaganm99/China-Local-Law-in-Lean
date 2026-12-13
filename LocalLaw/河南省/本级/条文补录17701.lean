import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第七十二条（节选）　各级人民政府、监察委员会、人民法院、人民检察院应当依法平等保护经营主体的经营自主权，对经营主体以及其他当事人反映的问题，应当按照职责及时查处并予以回应，最大限度减少对经营主体正常生产经营活动的影响。
相邻行为分别核对义务与义务
-/
def check_691b26ad3739_72 : Rule :=
  ⟨⟨"各级人民政府、监察委员会、人民法院、人民检察院", .duty, "依法平等保护经营主体的经营自主权，对经营主体以及其他当事人反映的问题"⟩, ⟨"", .duty, "按照职责及时查处并予以回应，最大限度减少对经营主体正常生产经营活动的影响"⟩⟩
theorem rule_691b26ad3739_72 (a b : Evidence) :
    review check_691b26ad3739_72 a b =
      (interpret check_691b26ad3739_72.first.mode .yes, interpret check_691b26ad3739_72.second.mode .yes) ↔
      (a.applies check_691b26ad3739_72.first = .yes ∧ a.occurrence check_691b26ad3739_72.first = .yes) ∧
      (b.applies check_691b26ad3739_72.second = .yes ∧ b.occurrence check_691b26ad3739_72.second = .yes) :=
  review_iff check_691b26ad3739_72 a b
example : tests check_691b26ad3739_72 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第二十三条（节选）　公安机关及其工作人员不得向安装技防产品或者建设技防系统的单位、个人指定技防产品或者技防系统的设计、安装、运营、维修单位，不得在履行本条例规定职责时收取任何费用。
相邻行为分别核对禁止与禁止
-/
def check_c5560bdb8e23_23 : Rule :=
  ⟨⟨"公安机关及其工作人员", .ban, "向安装技防产品或者建设技防系统的单位、个人指定技防产品或者技防系统的设计、安装、运营、维修单位"⟩, ⟨"", .ban, "在履行本条例规定职责时收取任何费用"⟩⟩
theorem rule_c5560bdb8e23_23 (a b : Evidence) :
    review check_c5560bdb8e23_23 a b =
      (interpret check_c5560bdb8e23_23.first.mode .yes, interpret check_c5560bdb8e23_23.second.mode .yes) ↔
      (a.applies check_c5560bdb8e23_23.first = .yes ∧ a.occurrence check_c5560bdb8e23_23.first = .yes) ∧
      (b.applies check_c5560bdb8e23_23.second = .yes ∧ b.occurrence check_c5560bdb8e23_23.second = .yes) :=
  review_iff check_c5560bdb8e23_23 a b
example : tests check_c5560bdb8e23_23 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三十八条（节选）　人民法院作出人身安全保护令后，应当在二十四小时内送达申请人、被申请人、公安派出所、村（居）民委员会，可以送达妇女联合会、学校、未成年人保护组织、残疾人联合会等，在向相关单位送达人身安全保护令的同时可一并送达协助执行通知书，协助执行通知书应载明协助事项。
相邻行为分别核对义务与可选行为
-/
def check_88c8522c2377_38 : Rule :=
  ⟨⟨"人民法院作出人身安全保护令后，", .duty, "在二十四小时内送达申请人、被申请人、公安派出所、村（居）民委员会"⟩, ⟨"", .option, "送达妇女联合会、学校、未成年人保护组织、残疾人联合会等，在向相关单位送达人身安全保护令的同时可一并送达协助执行通知书，协助执行通知书应载明协助事项"⟩⟩
theorem rule_88c8522c2377_38 (a b : Evidence) :
    review check_88c8522c2377_38 a b =
      (interpret check_88c8522c2377_38.first.mode .yes, interpret check_88c8522c2377_38.second.mode .yes) ↔
      (a.applies check_88c8522c2377_38.first = .yes ∧ a.occurrence check_88c8522c2377_38.first = .yes) ∧
      (b.applies check_88c8522c2377_38.second = .yes ∧ b.occurrence check_88c8522c2377_38.second = .yes) :=
  review_iff check_88c8522c2377_38 a b
example : tests check_88c8522c2377_38 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第二十九条（节选）　企业、事业单位、社会组织发生非法扣留职工居民身份证等合法证件，强迫职工提供担保或者以其他名义向职工收取财物，以及对职工侮辱、虐待、体罚、非法搜身等侵犯人身权利的，工会有权予以制止，要求纠正，并可以提请有关部门依法处理或者支持职工提起诉讼。
相邻行为分别核对权利与可选行为
-/
def check_7ed7c9915be5_29 : Rule :=
  ⟨⟨"企业、事业单位、社会组织发生非法扣留职工居民身份证等合法证件，强迫职工提供担保或者以其他名义向职工收取财物，以及对职工侮辱、虐待、体罚、非法搜身等侵犯人身权利的，工会", .right, "予以制止，要求纠正"⟩, ⟨"并", .option, "提请有关部门依法处理或者支持职工提起诉讼"⟩⟩
theorem rule_7ed7c9915be5_29 (a b : Evidence) :
    review check_7ed7c9915be5_29 a b =
      (interpret check_7ed7c9915be5_29.first.mode .yes, interpret check_7ed7c9915be5_29.second.mode .yes) ↔
      (a.applies check_7ed7c9915be5_29.first = .yes ∧ a.occurrence check_7ed7c9915be5_29.first = .yes) ∧
      (b.applies check_7ed7c9915be5_29.second = .yes ∧ b.occurrence check_7ed7c9915be5_29.second = .yes) :=
  review_iff check_7ed7c9915be5_29 a b
example : tests check_7ed7c9915be5_29 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第十二条（节选）　工伤保险基金应当专款专用，任何单位或者个人不得将工伤保险基金用于投资运营、兴建或者改建办公场所、发放奖金，或者挪作其他用途。
相邻行为分别核对义务与禁止
-/
def check_8c347c7af640_12 : Rule :=
  ⟨⟨"工伤保险基金", .duty, "专款专用"⟩, ⟨"任何单位或者个人", .ban, "将工伤保险基金用于投资运营、兴建或者改建办公场所、发放奖金，或者挪作其他用途"⟩⟩
theorem rule_8c347c7af640_12 (a b : Evidence) :
    review check_8c347c7af640_12 a b =
      (interpret check_8c347c7af640_12.first.mode .yes, interpret check_8c347c7af640_12.second.mode .yes) ↔
      (a.applies check_8c347c7af640_12.first = .yes ∧ a.occurrence check_8c347c7af640_12.first = .yes) ∧
      (b.applies check_8c347c7af640_12.second = .yes ∧ b.occurrence check_8c347c7af640_12.second = .yes) :=
  review_iff check_8c347c7af640_12 a b
example : tests check_8c347c7af640_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第二十六条（节选）　县级以上人民政府水行政主管部门应当加强对水利工程安全运行的监督检查，对检查中发现的问题，应当责令水利工程管理单位限期整改。
相邻行为分别核对义务与义务
-/
def check_f39e607db339_26 : Rule :=
  ⟨⟨"县级以上人民政府水行政主管部门", .duty, "加强对水利工程安全运行的监督检查，对检查中发现的问题"⟩, ⟨"", .duty, "责令水利工程管理单位限期整改"⟩⟩
theorem rule_f39e607db339_26 (a b : Evidence) :
    review check_f39e607db339_26 a b =
      (interpret check_f39e607db339_26.first.mode .yes, interpret check_f39e607db339_26.second.mode .yes) ↔
      (a.applies check_f39e607db339_26.first = .yes ∧ a.occurrence check_f39e607db339_26.first = .yes) ∧
      (b.applies check_f39e607db339_26.second = .yes ∧ b.occurrence check_f39e607db339_26.second = .yes) :=
  review_iff check_f39e607db339_26 a b
example : tests check_f39e607db339_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第十八条（节选）　司法机关和有关行政管理部门依法查获、没收的盐产品不得自行处理，应当按照有关规定由当地盐业行政主管部门予以处理。
相邻行为分别核对禁止与义务
-/
def check_8dffd0848354_18 : Rule :=
  ⟨⟨"司法机关和有关行政管理部门依法查获、没收的盐产品", .ban, "自行处理"⟩, ⟨"", .duty, "按照有关规定由当地盐业行政主管部门予以处理"⟩⟩
theorem rule_8dffd0848354_18 (a b : Evidence) :
    review check_8dffd0848354_18 a b =
      (interpret check_8dffd0848354_18.first.mode .yes, interpret check_8dffd0848354_18.second.mode .yes) ↔
      (a.applies check_8dffd0848354_18.first = .yes ∧ a.occurrence check_8dffd0848354_18.first = .yes) ∧
      (b.applies check_8dffd0848354_18.second = .yes ∧ b.occurrence check_8dffd0848354_18.second = .yes) :=
  review_iff check_8dffd0848354_18 a b
example : tests check_8dffd0848354_18 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第二条（节选）　维护社会治安是全社会应当长期坚持的共同任务，必须动员和组织全社会力量，运用政治的、法律的、行政的、经济的、文化的、教育的等多种手段，进行综合治理，从根本上预防和减少违法犯罪，维护社会秩序，保障社会稳定。
相邻行为分别核对义务与义务
-/
def check_e3c15382db1c_2 : Rule :=
  ⟨⟨"维护社会治安是全社会", .duty, "长期坚持的共同任务"⟩, ⟨"", .duty, "动员和组织全社会力量，运用政治的、法律的、行政的、经济的、文化的、教育的等多种手段，进行综合治理，从根本上预防和减少违法犯罪，维护社会秩序，保障社会稳定"⟩⟩
theorem rule_e3c15382db1c_2 (a b : Evidence) :
    review check_e3c15382db1c_2 a b =
      (interpret check_e3c15382db1c_2.first.mode .yes, interpret check_e3c15382db1c_2.second.mode .yes) ↔
      (a.applies check_e3c15382db1c_2.first = .yes ∧ a.occurrence check_e3c15382db1c_2.first = .yes) ∧
      (b.applies check_e3c15382db1c_2.second = .yes ∧ b.occurrence check_e3c15382db1c_2.second = .yes) :=
  review_iff check_e3c15382db1c_2 a b
example : tests check_e3c15382db1c_2 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第五十八条（节选）　单位、个人有权对粮食安全保障工作进行监督，对违反本条例的行为向县级以上人民政府有关部门进行投诉、举报，接到投诉、举报的部门应当按照规定及时处理。
相邻行为分别核对权利与义务
-/
def check_0ff8642d12ef_58 : Rule :=
  ⟨⟨"单位、个人", .right, "对粮食安全保障工作进行监督，对违反本条例的行为向县级以上人民政府有关部门进行投诉、举报"⟩, ⟨"接到投诉、举报的部门", .duty, "按照规定及时处理"⟩⟩
theorem rule_0ff8642d12ef_58 (a b : Evidence) :
    review check_0ff8642d12ef_58 a b =
      (interpret check_0ff8642d12ef_58.first.mode .yes, interpret check_0ff8642d12ef_58.second.mode .yes) ↔
      (a.applies check_0ff8642d12ef_58.first = .yes ∧ a.occurrence check_0ff8642d12ef_58.first = .yes) ∧
      (b.applies check_0ff8642d12ef_58.second = .yes ∧ b.occurrence check_0ff8642d12ef_58.second = .yes) :=
  review_iff check_0ff8642d12ef_58 a b
example : tests check_0ff8642d12ef_58 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二十三条（节选）　机动车、非机动车、行人在道路通行前方遇有障碍或者机动车转弯、会车、超车、掉头时，可以短暂借道通行，但不得妨碍所借车道内行人和车辆的正常通行。
相邻行为分别核对可选行为与禁止
-/
def check_3964195a0ce9_23 : Rule :=
  ⟨⟨"机动车、非机动车、行人在道路通行前方遇有障碍或者机动车转弯、会车、超车、掉头时，", .option, "短暂借道通行"⟩, ⟨"但", .ban, "妨碍所借车道内行人和车辆的正常通行"⟩⟩
theorem rule_3964195a0ce9_23 (a b : Evidence) :
    review check_3964195a0ce9_23 a b =
      (interpret check_3964195a0ce9_23.first.mode .yes, interpret check_3964195a0ce9_23.second.mode .yes) ↔
      (a.applies check_3964195a0ce9_23.first = .yes ∧ a.occurrence check_3964195a0ce9_23.first = .yes) ∧
      (b.applies check_3964195a0ce9_23.second = .yes ∧ b.occurrence check_3964195a0ce9_23.second = .yes) :=
  review_iff check_3964195a0ce9_23 a b
example : tests check_3964195a0ce9_23 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第三十八条（节选）　自主创新示范区内的高等院校、科研机构可以自主公开招聘高层次人才，对急需紧缺的高层次人才，可以采取协议工资、项目工资或者年薪制等方式引进，所需报酬不计入绩效工资总额基数。
相邻行为分别核对可选行为与可选行为
-/
def check_031ee4911312_38 : Rule :=
  ⟨⟨"自主创新示范区内的高等院校、科研机构", .option, "自主公开招聘高层次人才，对急需紧缺的高层次人才"⟩, ⟨"", .option, "采取协议工资、项目工资或者年薪制等方式引进，所需报酬不计入绩效工资总额基数"⟩⟩
theorem rule_031ee4911312_38 (a b : Evidence) :
    review check_031ee4911312_38 a b =
      (interpret check_031ee4911312_38.first.mode .yes, interpret check_031ee4911312_38.second.mode .yes) ↔
      (a.applies check_031ee4911312_38.first = .yes ∧ a.occurrence check_031ee4911312_38.first = .yes) ∧
      (b.applies check_031ee4911312_38.second = .yes ∧ b.occurrence check_031ee4911312_38.second = .yes) :=
  review_iff check_031ee4911312_38 a b
example : tests check_031ee4911312_38 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
