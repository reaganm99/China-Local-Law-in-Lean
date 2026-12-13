import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第三十九条（节选）　建设单位应当向建筑业企业提供与施工现场相关的地下管线等设施资料，建筑业企业应当采取措施加以保护。
同句分段核对义务与义务
-/
def check_270a545e5fe5_39 : Rule :=
  ⟨⟨"建设单位", .duty, "向建筑业企业提供与施工现场相关的地下管线等设施资料"⟩, ⟨"建筑业企业", .duty, "采取措施加以保护"⟩⟩
theorem rule_270a545e5fe5_39 (a b : Evidence) :
    review check_270a545e5fe5_39 a b =
      (interpret check_270a545e5fe5_39.first.mode .yes, interpret check_270a545e5fe5_39.second.mode .yes) ↔
      (a.applies check_270a545e5fe5_39.first = .yes ∧ a.occurrence check_270a545e5fe5_39.first = .yes) ∧
      (b.applies check_270a545e5fe5_39.second = .yes ∧ b.occurrence check_270a545e5fe5_39.second = .yes) :=
  review_iff check_270a545e5fe5_39 a b
example : tests check_270a545e5fe5_39 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第四十九条（节选）　建设单位不得擅自更改设计文件，建筑工程承包单位应当按照设计文件组织施工，并对所承包的工程质量负责。
同句分段核对禁止与义务
-/
def check_270a545e5fe5_49 : Rule :=
  ⟨⟨"建设单位", .ban, "擅自更改设计文件"⟩, ⟨"建筑工程承包单位", .duty, "按照设计文件组织施工，并对所承包的工程质量负责"⟩⟩
theorem rule_270a545e5fe5_49 (a b : Evidence) :
    review check_270a545e5fe5_49 a b =
      (interpret check_270a545e5fe5_49.first.mode .yes, interpret check_270a545e5fe5_49.second.mode .yes) ↔
      (a.applies check_270a545e5fe5_49.first = .yes ∧ a.occurrence check_270a545e5fe5_49.first = .yes) ∧
      (b.applies check_270a545e5fe5_49.second = .yes ∧ b.occurrence check_270a545e5fe5_49.second = .yes) :=
  review_iff check_270a545e5fe5_49 a b
example : tests check_270a545e5fe5_49 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第十条（节选）　自治区建设行政主管部门应当组织相关部门对标龄满五年的造价依据进行复审；需要修订的，应当及时组织修订。
同句分段核对义务与义务
-/
def check_dc8ed44634e3_10 : Rule :=
  ⟨⟨"自治区建设行政主管部门", .duty, "组织相关部门对标龄满五年的造价依据进行复审"⟩, ⟨"需要修订的，", .duty, "及时组织修订"⟩⟩
theorem rule_dc8ed44634e3_10 (a b : Evidence) :
    review check_dc8ed44634e3_10 a b =
      (interpret check_dc8ed44634e3_10.first.mode .yes, interpret check_dc8ed44634e3_10.second.mode .yes) ↔
      (a.applies check_dc8ed44634e3_10.first = .yes ∧ a.occurrence check_dc8ed44634e3_10.first = .yes) ∧
      (b.applies check_dc8ed44634e3_10.second = .yes ∧ b.occurrence check_dc8ed44634e3_10.second = .yes) :=
  review_iff check_dc8ed44634e3_10 a b
example : tests check_dc8ed44634e3_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第十八条（节选）　设计单位应当依法编制投资估算、初步设计概算，不得擅自提高或者降低定额标准编制建设工程造价。
同句分段核对义务与禁止
-/
def check_dc8ed44634e3_18 : Rule :=
  ⟨⟨"设计单位", .duty, "依法编制投资估算、初步设计概算"⟩, ⟨"", .ban, "擅自提高或者降低定额标准编制建设工程造价"⟩⟩
theorem rule_dc8ed44634e3_18 (a b : Evidence) :
    review check_dc8ed44634e3_18 a b =
      (interpret check_dc8ed44634e3_18.first.mode .yes, interpret check_dc8ed44634e3_18.second.mode .yes) ↔
      (a.applies check_dc8ed44634e3_18.first = .yes ∧ a.occurrence check_dc8ed44634e3_18.first = .yes) ∧
      (b.applies check_dc8ed44634e3_18.second = .yes ∧ b.occurrence check_dc8ed44634e3_18.second = .yes) :=
  review_iff check_dc8ed44634e3_18 a b
example : tests check_dc8ed44634e3_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第二十一条（节选）　依法进行招标的建设工程，合同价应当与中标价一致，发包人和承包人不得另行签订与招标投标文件不符的协议。
同句分段核对义务与禁止
-/
def check_dc8ed44634e3_21 : Rule :=
  ⟨⟨"依法进行招标的建设工程，合同价", .duty, "与中标价一致"⟩, ⟨"发包人和承包人", .ban, "另行签订与招标投标文件不符的协议"⟩⟩
theorem rule_dc8ed44634e3_21 (a b : Evidence) :
    review check_dc8ed44634e3_21 a b =
      (interpret check_dc8ed44634e3_21.first.mode .yes, interpret check_dc8ed44634e3_21.second.mode .yes) ↔
      (a.applies check_dc8ed44634e3_21.first = .yes ∧ a.occurrence check_dc8ed44634e3_21.first = .yes) ∧
      (b.applies check_dc8ed44634e3_21.second = .yes ∧ b.occurrence check_dc8ed44634e3_21.second = .yes) :=
  review_iff check_dc8ed44634e3_21 a b
example : tests check_dc8ed44634e3_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第二十五条（节选）　发包人和承包人对建设工程造价有争议的，可以依照合同约定申请调解，也可以申请仲裁或者向人民法院提起诉讼。
同句分段核对可选行为与可选行为
-/
def check_dc8ed44634e3_25 : Rule :=
  ⟨⟨"发包人和承包人对建设工程造价有争议的，", .option, "依照合同约定申请调解"⟩, ⟨"也", .option, "申请仲裁或者向人民法院提起诉讼"⟩⟩
theorem rule_dc8ed44634e3_25 (a b : Evidence) :
    review check_dc8ed44634e3_25 a b =
      (interpret check_dc8ed44634e3_25.first.mode .yes, interpret check_dc8ed44634e3_25.second.mode .yes) ↔
      (a.applies check_dc8ed44634e3_25.first = .yes ∧ a.occurrence check_dc8ed44634e3_25.first = .yes) ∧
      (b.applies check_dc8ed44634e3_25.second = .yes ∧ b.occurrence check_dc8ed44634e3_25.second = .yes) :=
  review_iff check_dc8ed44634e3_25 a b
example : tests check_dc8ed44634e3_25 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第二十六条（节选）　从事建设工程造价咨询业务的专业人员，应当依照国家有关规定取得执业资格；未取得执业资格的人员，不得从事建设工程造价咨询业务。
同句分段核对义务与禁止
-/
def check_dc8ed44634e3_26 : Rule :=
  ⟨⟨"从事建设工程造价咨询业务的专业人员，", .duty, "依照国家有关规定取得执业资格"⟩, ⟨"未取得执业资格的人员，", .ban, "从事建设工程造价咨询业务"⟩⟩
theorem rule_dc8ed44634e3_26 (a b : Evidence) :
    review check_dc8ed44634e3_26 a b =
      (interpret check_dc8ed44634e3_26.first.mode .yes, interpret check_dc8ed44634e3_26.second.mode .yes) ↔
      (a.applies check_dc8ed44634e3_26.first = .yes ∧ a.occurrence check_dc8ed44634e3_26.first = .yes) ∧
      (b.applies check_dc8ed44634e3_26.second = .yes ∧ b.occurrence check_dc8ed44634e3_26.second = .yes) :=
  review_iff check_dc8ed44634e3_26 a b
example : tests check_dc8ed44634e3_26 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第十一条（节选）　引黄古灌区遗产保护规划经批准后，不得擅自变更；确需变更的，应当按照原批准程序报请批准。
同句分段核对禁止与义务
-/
def check_12ea20c4d814_11 : Rule :=
  ⟨⟨"引黄古灌区遗产保护规划经批准后，", .ban, "擅自变更"⟩, ⟨"确需变更的，", .duty, "按照原批准程序报请批准"⟩⟩
theorem rule_12ea20c4d814_11 (a b : Evidence) :
    review check_12ea20c4d814_11 a b =
      (interpret check_12ea20c4d814_11.first.mode .yes, interpret check_12ea20c4d814_11.second.mode .yes) ↔
      (a.applies check_12ea20c4d814_11.first = .yes ∧ a.occurrence check_12ea20c4d814_11.first = .yes) ∧
      (b.applies check_12ea20c4d814_11.second = .yes ∧ b.occurrence check_12ea20c4d814_11.second = .yes) :=
  review_iff check_12ea20c4d814_11 a b
example : tests check_12ea20c4d814_11 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第十二条（节选）　引黄古灌区遗产保护名录经批准后，不得擅自变更；确需变更的，应当按照原批准程序报请批准。
同句分段核对禁止与义务
-/
def check_12ea20c4d814_12 : Rule :=
  ⟨⟨"引黄古灌区遗产保护名录经批准后，", .ban, "擅自变更"⟩, ⟨"确需变更的，", .duty, "按照原批准程序报请批准"⟩⟩
theorem rule_12ea20c4d814_12 (a b : Evidence) :
    review check_12ea20c4d814_12 a b =
      (interpret check_12ea20c4d814_12.first.mode .yes, interpret check_12ea20c4d814_12.second.mode .yes) ↔
      (a.applies check_12ea20c4d814_12.first = .yes ∧ a.occurrence check_12ea20c4d814_12.first = .yes) ∧
      (b.applies check_12ea20c4d814_12.second = .yes ∧ b.occurrence check_12ea20c4d814_12.second = .yes) :=
  review_iff check_12ea20c4d814_12 a b
example : tests check_12ea20c4d814_12 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第二十五条（节选）　图书馆、文化馆、博物馆、科技馆等公共文化机构应当配合做好与引黄灌溉相关的非物质文化遗产的展示和传播工作；有条件的公共文化机构可以设立专题展示中心。
同句分段核对义务与可选行为
-/
def check_12ea20c4d814_25 : Rule :=
  ⟨⟨"图书馆、文化馆、博物馆、科技馆等公共文化机构", .duty, "配合做好与引黄灌溉相关的非物质文化遗产的展示和传播工作"⟩, ⟨"有条件的公共文化机构", .option, "设立专题展示中心"⟩⟩
theorem rule_12ea20c4d814_25 (a b : Evidence) :
    review check_12ea20c4d814_25 a b =
      (interpret check_12ea20c4d814_25.first.mode .yes, interpret check_12ea20c4d814_25.second.mode .yes) ↔
      (a.applies check_12ea20c4d814_25.first = .yes ∧ a.occurrence check_12ea20c4d814_25.first = .yes) ∧
      (b.applies check_12ea20c4d814_25.second = .yes ∧ b.occurrence check_12ea20c4d814_25.second = .yes) :=
  review_iff check_12ea20c4d814_25 a b
example : tests check_12ea20c4d814_25 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第九条（节选）　志愿者可以通过志愿服务信息系统自行注册，也可以通过志愿服务组织注册。
同句分段核对可选行为与可选行为
-/
def check_2ee503995010_9 : Rule :=
  ⟨⟨"志愿者", .option, "通过志愿服务信息系统自行注册"⟩, ⟨"也", .option, "通过志愿服务组织注册"⟩⟩
theorem rule_2ee503995010_9 (a b : Evidence) :
    review check_2ee503995010_9 a b =
      (interpret check_2ee503995010_9.first.mode .yes, interpret check_2ee503995010_9.second.mode .yes) ↔
      (a.applies check_2ee503995010_9.first = .yes ∧ a.occurrence check_2ee503995010_9.first = .yes) ∧
      (b.applies check_2ee503995010_9.second = .yes ∧ b.occurrence check_2ee503995010_9.second = .yes) :=
  review_iff check_2ee503995010_9 a b
example : tests check_2ee503995010_9 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第十条（节选）　志愿服务组织应当依法登记，县级以上人民政府民政部门应当为志愿服务组织登记提供便利。
同句分段核对义务与义务
-/
def check_2ee503995010_10 : Rule :=
  ⟨⟨"志愿服务组织", .duty, "依法登记"⟩, ⟨"县级以上人民政府民政部门", .duty, "为志愿服务组织登记提供便利"⟩⟩
theorem rule_2ee503995010_10 (a b : Evidence) :
    review check_2ee503995010_10 a b =
      (interpret check_2ee503995010_10.first.mode .yes, interpret check_2ee503995010_10.second.mode .yes) ↔
      (a.applies check_2ee503995010_10.first = .yes ∧ a.occurrence check_2ee503995010_10.first = .yes) ∧
      (b.applies check_2ee503995010_10.second = .yes ∧ b.occurrence check_2ee503995010_10.second = .yes) :=
  review_iff check_2ee503995010_10 a b
example : tests check_2ee503995010_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第十六条（节选）　志愿者可以参与志愿服务组织开展的志愿服务活动，也可以自行依法开展志愿服务活动。
同句分段核对可选行为与可选行为
-/
def check_2ee503995010_16 : Rule :=
  ⟨⟨"志愿者", .option, "参与志愿服务组织开展的志愿服务活动"⟩, ⟨"也", .option, "自行依法开展志愿服务活动"⟩⟩
theorem rule_2ee503995010_16 (a b : Evidence) :
    review check_2ee503995010_16 a b =
      (interpret check_2ee503995010_16.first.mode .yes, interpret check_2ee503995010_16.second.mode .yes) ↔
      (a.applies check_2ee503995010_16.first = .yes ∧ a.occurrence check_2ee503995010_16.first = .yes) ∧
      (b.applies check_2ee503995010_16.second = .yes ∧ b.occurrence check_2ee503995010_16.second = .yes) :=
  review_iff check_2ee503995010_16 a b
example : tests check_2ee503995010_16 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第十七条（节选）　需要志愿服务的组织或者个人可以通过志愿服务信息系统发布需求信息，也可以向志愿服务组织提出口头或者书面申请，并告知需要志愿服务的真实、准确、完整信息以及可能发生的风险。
同句分段核对可选行为与可选行为
-/
def check_2ee503995010_17 : Rule :=
  ⟨⟨"需要志愿服务的组织或者个人", .option, "通过志愿服务信息系统发布需求信息"⟩, ⟨"也", .option, "向志愿服务组织提出口头或者书面申请，并告知需要志愿服务的真实、准确、完整信息以及可能发生的风险"⟩⟩
theorem rule_2ee503995010_17 (a b : Evidence) :
    review check_2ee503995010_17 a b =
      (interpret check_2ee503995010_17.first.mode .yes, interpret check_2ee503995010_17.second.mode .yes) ↔
      (a.applies check_2ee503995010_17.first = .yes ∧ a.occurrence check_2ee503995010_17.first = .yes) ∧
      (b.applies check_2ee503995010_17.second = .yes ∧ b.occurrence check_2ee503995010_17.second = .yes) :=
  review_iff check_2ee503995010_17 a b
example : tests check_2ee503995010_17 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二十七条（节选）　高等学校、中等职业学校应当鼓励学生参加相应的志愿服务活动，可以将学生参与志愿服务活动纳入教学实践。
同句分段核对义务与可选行为
-/
def check_2ee503995010_27 : Rule :=
  ⟨⟨"高等学校、中等职业学校", .duty, "鼓励学生参加相应的志愿服务活动"⟩, ⟨"", .option, "将学生参与志愿服务活动纳入教学实践"⟩⟩
theorem rule_2ee503995010_27 (a b : Evidence) :
    review check_2ee503995010_27 a b =
      (interpret check_2ee503995010_27.first.mode .yes, interpret check_2ee503995010_27.second.mode .yes) ↔
      (a.applies check_2ee503995010_27.first = .yes ∧ a.occurrence check_2ee503995010_27.first = .yes) ∧
      (b.applies check_2ee503995010_27.second = .yes ∧ b.occurrence check_2ee503995010_27.second = .yes) :=
  review_iff check_2ee503995010_27 a b
example : tests check_2ee503995010_27 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第三十二条（节选）　志愿服务信息系统的运营者、管理者应当依法管理志愿者、志愿服务组织和志愿服务对象的信息，不得侵害个人隐私。
同句分段核对义务与禁止
-/
def check_2ee503995010_32 : Rule :=
  ⟨⟨"志愿服务信息系统的运营者、管理者", .duty, "依法管理志愿者、志愿服务组织和志愿服务对象的信息"⟩, ⟨"", .ban, "侵害个人隐私"⟩⟩
theorem rule_2ee503995010_32 (a b : Evidence) :
    review check_2ee503995010_32 a b =
      (interpret check_2ee503995010_32.first.mode .yes, interpret check_2ee503995010_32.second.mode .yes) ↔
      (a.applies check_2ee503995010_32.first = .yes ∧ a.occurrence check_2ee503995010_32.first = .yes) ∧
      (b.applies check_2ee503995010_32.second = .yes ∧ b.occurrence check_2ee503995010_32.second = .yes) :=
  review_iff check_2ee503995010_32 a b
example : tests check_2ee503995010_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第三十三条（节选）　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以通过协商、调解、仲裁等途径解决，也可以依法向人民法院提起诉讼。
同句分段核对可选行为与可选行为
-/
def check_2ee503995010_33 : Rule :=
  ⟨⟨"志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，", .option, "通过协商、调解、仲裁等途径解决"⟩, ⟨"也", .option, "依法向人民法院提起诉讼"⟩⟩
theorem rule_2ee503995010_33 (a b : Evidence) :
    review check_2ee503995010_33 a b =
      (interpret check_2ee503995010_33.first.mode .yes, interpret check_2ee503995010_33.second.mode .yes) ↔
      (a.applies check_2ee503995010_33.first = .yes ∧ a.occurrence check_2ee503995010_33.first = .yes) ∧
      (b.applies check_2ee503995010_33.second = .yes ∧ b.occurrence check_2ee503995010_33.second = .yes) :=
  review_iff check_2ee503995010_33 a b
example : tests check_2ee503995010_33 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第十一条（节选）　慈善组织确定慈善受益人应当坚持公开、公平、公正的原则，不得指定或者变相指定慈善组织管理人员的利害关系人作为受益人。
同句分段核对义务与禁止
-/
def check_7d1cdf90eea6_11 : Rule :=
  ⟨⟨"慈善组织确定慈善受益人", .duty, "坚持公开、公平、公正的原则"⟩, ⟨"", .ban, "指定或者变相指定慈善组织管理人员的利害关系人作为受益人"⟩⟩
theorem rule_7d1cdf90eea6_11 (a b : Evidence) :
    review check_7d1cdf90eea6_11 a b =
      (interpret check_7d1cdf90eea6_11.first.mode .yes, interpret check_7d1cdf90eea6_11.second.mode .yes) ↔
      (a.applies check_7d1cdf90eea6_11.first = .yes ∧ a.occurrence check_7d1cdf90eea6_11.first = .yes) ∧
      (b.applies check_7d1cdf90eea6_11.second = .yes ∧ b.occurrence check_7d1cdf90eea6_11.second = .yes) :=
  review_iff check_7d1cdf90eea6_11 a b
example : tests check_7d1cdf90eea6_11 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第十四条（节选）　慈善组织开展慈善服务，可以自己提供或者招募志愿者提供，也可以委托有服务专长的其他组织提供。
同句分段核对可选行为与可选行为
-/
def check_7d1cdf90eea6_14 : Rule :=
  ⟨⟨"慈善组织开展慈善服务，", .option, "自己提供或者招募志愿者提供"⟩, ⟨"也", .option, "委托有服务专长的其他组织提供"⟩⟩
theorem rule_7d1cdf90eea6_14 (a b : Evidence) :
    review check_7d1cdf90eea6_14 a b =
      (interpret check_7d1cdf90eea6_14.first.mode .yes, interpret check_7d1cdf90eea6_14.second.mode .yes) ↔
      (a.applies check_7d1cdf90eea6_14.first = .yes ∧ a.occurrence check_7d1cdf90eea6_14.first = .yes) ∧
      (b.applies check_7d1cdf90eea6_14.second = .yes ∧ b.occurrence check_7d1cdf90eea6_14.second = .yes) :=
  review_iff check_7d1cdf90eea6_14 a b
example : tests check_7d1cdf90eea6_14 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第十六条（节选）　慈善组织安排志愿者参与慈善服务，应当与志愿者的年龄、文化程度、技能和身体状况相适应，不得要求志愿者提供超出能力的慈善服务。
同句分段核对义务与禁止
-/
def check_7d1cdf90eea6_16 : Rule :=
  ⟨⟨"慈善组织安排志愿者参与慈善服务，", .duty, "与志愿者的年龄、文化程度、技能和身体状况相适应"⟩, ⟨"", .ban, "要求志愿者提供超出能力的慈善服务"⟩⟩
theorem rule_7d1cdf90eea6_16 (a b : Evidence) :
    review check_7d1cdf90eea6_16 a b =
      (interpret check_7d1cdf90eea6_16.first.mode .yes, interpret check_7d1cdf90eea6_16.second.mode .yes) ↔
      (a.applies check_7d1cdf90eea6_16.first = .yes ∧ a.occurrence check_7d1cdf90eea6_16.first = .yes) ∧
      (b.applies check_7d1cdf90eea6_16.second = .yes ∧ b.occurrence check_7d1cdf90eea6_16.second = .yes) :=
  review_iff check_7d1cdf90eea6_16 a b
example : tests check_7d1cdf90eea6_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二十一条（节选）　慈善组织通过互联网开展公开募捐的，应当在国务院民政部门指定的互联网公开募捐服务平台进行，并可以同时在其网站进行。
同句分段核对义务与可选行为
-/
def check_7d1cdf90eea6_21 : Rule :=
  ⟨⟨"慈善组织通过互联网开展公开募捐的，", .duty, "在国务院民政部门指定的互联网公开募捐服务平台进行"⟩, ⟨"并", .option, "同时在其网站进行"⟩⟩
theorem rule_7d1cdf90eea6_21 (a b : Evidence) :
    review check_7d1cdf90eea6_21 a b =
      (interpret check_7d1cdf90eea6_21.first.mode .yes, interpret check_7d1cdf90eea6_21.second.mode .yes) ↔
      (a.applies check_7d1cdf90eea6_21.first = .yes ∧ a.occurrence check_7d1cdf90eea6_21.first = .yes) ∧
      (b.applies check_7d1cdf90eea6_21.second = .yes ∧ b.occurrence check_7d1cdf90eea6_21.second = .yes) :=
  review_iff check_7d1cdf90eea6_21 a b
example : tests check_7d1cdf90eea6_21 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二十四条（节选）　捐赠人可以通过慈善组织捐赠，也可以直接向受益人捐赠。
同句分段核对可选行为与可选行为
-/
def check_7d1cdf90eea6_24 : Rule :=
  ⟨⟨"捐赠人", .option, "通过慈善组织捐赠"⟩, ⟨"也", .option, "直接向受益人捐赠"⟩⟩
theorem rule_7d1cdf90eea6_24 (a b : Evidence) :
    review check_7d1cdf90eea6_24 a b =
      (interpret check_7d1cdf90eea6_24.first.mode .yes, interpret check_7d1cdf90eea6_24.second.mode .yes) ↔
      (a.applies check_7d1cdf90eea6_24.first = .yes ∧ a.occurrence check_7d1cdf90eea6_24.first = .yes) ∧
      (b.applies check_7d1cdf90eea6_24.second = .yes ∧ b.occurrence check_7d1cdf90eea6_24.second = .yes) :=
  review_iff check_7d1cdf90eea6_24 a b
example : tests check_7d1cdf90eea6_24 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第十五条（节选）　从事技术交易活动的单位和个人，必须向技术市场主管部门如实提供技术市场统计资料，不得迟报、拒报、虚报、瞒报。
同句分段核对义务与禁止
-/
def check_3a00ab540ea8_15 : Rule :=
  ⟨⟨"从事技术交易活动的单位和个人，", .duty, "向技术市场主管部门如实提供技术市场统计资料"⟩, ⟨"", .ban, "迟报、拒报、虚报、瞒报"⟩⟩
theorem rule_3a00ab540ea8_15 (a b : Evidence) :
    review check_3a00ab540ea8_15 a b =
      (interpret check_3a00ab540ea8_15.first.mode .yes, interpret check_3a00ab540ea8_15.second.mode .yes) ↔
      (a.applies check_3a00ab540ea8_15.first = .yes ∧ a.occurrence check_3a00ab540ea8_15.first = .yes) ∧
      (b.applies check_3a00ab540ea8_15.second = .yes ∧ b.occurrence check_3a00ab540ea8_15.second = .yes) :=
  review_iff check_3a00ab540ea8_15 a b
example : tests check_3a00ab540ea8_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三十条（节选）　被转移人员应当服从统一安排，在转移指令解除前不得擅自返回原住地。
同句分段核对义务与禁止
-/
def check_d4cfe08f06ad_30 : Rule :=
  ⟨⟨"被转移人员", .duty, "服从统一安排"⟩, ⟨"在转移指令解除前", .ban, "擅自返回原住地"⟩⟩
theorem rule_d4cfe08f06ad_30 (a b : Evidence) :
    review check_d4cfe08f06ad_30 a b =
      (interpret check_d4cfe08f06ad_30.first.mode .yes, interpret check_d4cfe08f06ad_30.second.mode .yes) ↔
      (a.applies check_d4cfe08f06ad_30.first = .yes ∧ a.occurrence check_d4cfe08f06ad_30.first = .yes) ∧
      (b.applies check_d4cfe08f06ad_30.second = .yes ∧ b.occurrence check_d4cfe08f06ad_30.second = .yes) :=
  review_iff check_d4cfe08f06ad_30 a b
example : tests check_d4cfe08f06ad_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三十五条（节选）　有关部门和单位应当予以配合，不得虚报、瞒报。
同句分段核对义务与禁止
-/
def check_d4cfe08f06ad_35 : Rule :=
  ⟨⟨"有关部门和单位", .duty, "予以配合"⟩, ⟨"", .ban, "虚报、瞒报"⟩⟩
theorem rule_d4cfe08f06ad_35 (a b : Evidence) :
    review check_d4cfe08f06ad_35 a b =
      (interpret check_d4cfe08f06ad_35.first.mode .yes, interpret check_d4cfe08f06ad_35.second.mode .yes) ↔
      (a.applies check_d4cfe08f06ad_35.first = .yes ∧ a.occurrence check_d4cfe08f06ad_35.first = .yes) ∧
      (b.applies check_d4cfe08f06ad_35.second = .yes ∧ b.occurrence check_d4cfe08f06ad_35.second = .yes) :=
  review_iff check_d4cfe08f06ad_35 a b
example : tests check_d4cfe08f06ad_35 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第十三条（节选）　自然人、法人和非法人组织发现公共数据不真实、不完整或者不准确的，有权向数据提供单位提出校核申请，数据提供单位应当自收到校核申请之日起十个工作日内予以核实、更正并反馈校核处理结果。
同句分段核对权利与义务
-/
def check_a517d136b85e_13 : Rule :=
  ⟨⟨"自然人、法人和非法人组织发现公共数据不真实、不完整或者不准确的，", .right, "向数据提供单位提出校核申请"⟩, ⟨"数据提供单位", .duty, "自收到校核申请之日起十个工作日内予以核实、更正并反馈校核处理结果"⟩⟩
theorem rule_a517d136b85e_13 (a b : Evidence) :
    review check_a517d136b85e_13 a b =
      (interpret check_a517d136b85e_13.first.mode .yes, interpret check_a517d136b85e_13.second.mode .yes) ↔
      (a.applies check_a517d136b85e_13.first = .yes ∧ a.occurrence check_a517d136b85e_13.first = .yes) ∧
      (b.applies check_a517d136b85e_13.second = .yes ∧ b.occurrence check_a517d136b85e_13.second = .yes) :=
  review_iff check_a517d136b85e_13 a b
example : tests check_a517d136b85e_13 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三十一条（节选）　个人信息相关数据的流通使用应当遵守《中华人民共和国个人信息保护法》等法律、法规的规定，依法取得个人同意或者经过匿名化处理，不得侵害个人信息权益。
同句分段核对义务与禁止
-/
def check_a517d136b85e_31 : Rule :=
  ⟨⟨"个人信息相关数据的流通使用", .duty, "遵守《中华人民共和国个人信息保护法》等法律、法规的规定，依法取得个人同意或者经过匿名化处理"⟩, ⟨"", .ban, "侵害个人信息权益"⟩⟩
theorem rule_a517d136b85e_31 (a b : Evidence) :
    review check_a517d136b85e_31 a b =
      (interpret check_a517d136b85e_31.first.mode .yes, interpret check_a517d136b85e_31.second.mode .yes) ↔
      (a.applies check_a517d136b85e_31.first = .yes ∧ a.occurrence check_a517d136b85e_31.first = .yes) ∧
      (b.applies check_a517d136b85e_31.second = .yes ∧ b.occurrence check_a517d136b85e_31.second = .yes) :=
  review_iff check_a517d136b85e_31 a b
example : tests check_a517d136b85e_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第二条（节选）　村民委员会成员中应当有妇女成员，多民族村民居住的村应当有人数较少的民族的成员。
同句分段核对义务与义务
-/
def check_03e8974e4416_2 : Rule :=
  ⟨⟨"村民委员会成员中", .duty, "有妇女成员"⟩, ⟨"多民族村民居住的村", .duty, "有人数较少的民族的成员"⟩⟩
theorem rule_03e8974e4416_2 (a b : Evidence) :
    review check_03e8974e4416_2 a b =
      (interpret check_03e8974e4416_2.first.mode .yes, interpret check_03e8974e4416_2.second.mode .yes) ↔
      (a.applies check_03e8974e4416_2.first = .yes ∧ a.occurrence check_03e8974e4416_2.first = .yes) ∧
      (b.applies check_03e8974e4416_2.second = .yes ∧ b.occurrence check_03e8974e4416_2.second = .yes) :=
  review_iff check_03e8974e4416_2 a b
example : tests check_03e8974e4416_2 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第十七条（节选）　村民委员会成员的选举，可以采取有候选人的选举方式，也可以采取无候选人的选举方式。
同句分段核对可选行为与可选行为
-/
def check_03e8974e4416_17 : Rule :=
  ⟨⟨"村民委员会成员的选举，", .option, "采取有候选人的选举方式"⟩, ⟨"也", .option, "采取无候选人的选举方式"⟩⟩
theorem rule_03e8974e4416_17 (a b : Evidence) :
    review check_03e8974e4416_17 a b =
      (interpret check_03e8974e4416_17.first.mode .yes, interpret check_03e8974e4416_17.second.mode .yes) ↔
      (a.applies check_03e8974e4416_17.first = .yes ∧ a.occurrence check_03e8974e4416_17.first = .yes) ∧
      (b.applies check_03e8974e4416_17.second = .yes ∧ b.occurrence check_03e8974e4416_17.second = .yes) :=
  review_iff check_03e8974e4416_17 a b
example : tests check_03e8974e4416_17 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第十九条（节选）　提名时，全体登记参加选举的村民可以集中提名，也可以由登记参加选举的村民过半数人员参加的村民小组会议提名。
同句分段核对可选行为与可选行为
-/
def check_03e8974e4416_19 : Rule :=
  ⟨⟨"提名时，全体登记参加选举的村民", .option, "集中提名"⟩, ⟨"也", .option, "由登记参加选举的村民过半数人员参加的村民小组会议提名"⟩⟩
theorem rule_03e8974e4416_19 (a b : Evidence) :
    review check_03e8974e4416_19 a b =
      (interpret check_03e8974e4416_19.first.mode .yes, interpret check_03e8974e4416_19.second.mode .yes) ↔
      (a.applies check_03e8974e4416_19.first = .yes ∧ a.occurrence check_03e8974e4416_19.first = .yes) ∧
      (b.applies check_03e8974e4416_19.second = .yes ∧ b.occurrence check_03e8974e4416_19.second = .yes) :=
  review_iff check_03e8974e4416_19 a b
example : tests check_03e8974e4416_19 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第二十八条（节选）　村民对正式候选人、竞选人可以投赞成票、反对票或者弃权票，也可以另选本村其他村民。
同句分段核对可选行为与可选行为
-/
def check_03e8974e4416_28 : Rule :=
  ⟨⟨"村民对正式候选人、竞选人", .option, "投赞成票、反对票或者弃权票"⟩, ⟨"也", .option, "另选本村其他村民"⟩⟩
theorem rule_03e8974e4416_28 (a b : Evidence) :
    review check_03e8974e4416_28 a b =
      (interpret check_03e8974e4416_28.first.mode .yes, interpret check_03e8974e4416_28.second.mode .yes) ↔
      (a.applies check_03e8974e4416_28.first = .yes ∧ a.occurrence check_03e8974e4416_28.first = .yes) ∧
      (b.applies check_03e8974e4416_28.second = .yes ∧ b.occurrence check_03e8974e4416_28.second = .yes) :=
  review_iff check_03e8974e4416_28 a b
example : tests check_03e8974e4416_28 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第三十二条（节选）　当选人数少于应选名额时，不足的名额应当在没有当选的候选人中另行选举，另行选举应当在第一次投票选举日当日或者次日举行。
同句分段核对义务与义务
-/
def check_03e8974e4416_32 : Rule :=
  ⟨⟨"当选人数少于应选名额时，不足的名额", .duty, "在没有当选的候选人中另行选举"⟩, ⟨"另行选举", .duty, "在第一次投票选举日当日或者次日举行"⟩⟩
theorem rule_03e8974e4416_32 (a b : Evidence) :
    review check_03e8974e4416_32 a b =
      (interpret check_03e8974e4416_32.first.mode .yes, interpret check_03e8974e4416_32.second.mode .yes) ↔
      (a.applies check_03e8974e4416_32.first = .yes ∧ a.occurrence check_03e8974e4416_32.first = .yes) ∧
      (b.applies check_03e8974e4416_32.second = .yes ∧ b.occurrence check_03e8974e4416_32.second = .yes) :=
  review_iff check_03e8974e4416_32 a b
example : tests check_03e8974e4416_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第三十八条（节选）　新一届村民委员会产生后，上一届村民委员会应当在十日内完成办公设施、财务账目、固定资产、档案资料等移交工作，不得无故拖延或者擅自损毁。
同句分段核对义务与禁止
-/
def check_03e8974e4416_38 : Rule :=
  ⟨⟨"新一届村民委员会产生后，上一届村民委员会", .duty, "在十日内完成办公设施、财务账目、固定资产、档案资料等移交工作"⟩, ⟨"", .ban, "无故拖延或者擅自损毁"⟩⟩
theorem rule_03e8974e4416_38 (a b : Evidence) :
    review check_03e8974e4416_38 a b =
      (interpret check_03e8974e4416_38.first.mode .yes, interpret check_03e8974e4416_38.second.mode .yes) ↔
      (a.applies check_03e8974e4416_38.first = .yes ∧ a.occurrence check_03e8974e4416_38.first = .yes) ∧
      (b.applies check_03e8974e4416_38.second = .yes ∧ b.occurrence check_03e8974e4416_38.second = .yes) :=
  review_iff check_03e8974e4416_38 a b
example : tests check_03e8974e4416_38 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第十五条（节选）　列入档案馆收集范围的，应当全部向档案馆移交，不得分散保管。
同句分段核对义务与禁止
-/
def check_ebb54f093d10_15 : Rule :=
  ⟨⟨"列入档案馆收集范围的，", .duty, "全部向档案馆移交"⟩, ⟨"", .ban, "分散保管"⟩⟩
theorem rule_ebb54f093d10_15 (a b : Evidence) :
    review check_ebb54f093d10_15 a b =
      (interpret check_ebb54f093d10_15.first.mode .yes, interpret check_ebb54f093d10_15.second.mode .yes) ↔
      (a.applies check_ebb54f093d10_15.first = .yes ∧ a.occurrence check_ebb54f093d10_15.first = .yes) ∧
      (b.applies check_ebb54f093d10_15.second = .yes ∧ b.occurrence check_ebb54f093d10_15.second = .yes) :=
  review_iff check_ebb54f093d10_15 a b
example : tests check_ebb54f093d10_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第二十条（节选）　任何单位和个人不得侵占、挪用国家档案馆的馆舍，不得擅自改变馆舍的功能和用途。
同句分段核对禁止与禁止
-/
def check_ebb54f093d10_20 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "侵占、挪用国家档案馆的馆舍"⟩, ⟨"", .ban, "擅自改变馆舍的功能和用途"⟩⟩
theorem rule_ebb54f093d10_20 (a b : Evidence) :
    review check_ebb54f093d10_20 a b =
      (interpret check_ebb54f093d10_20.first.mode .yes, interpret check_ebb54f093d10_20.second.mode .yes) ↔
      (a.applies check_ebb54f093d10_20.first = .yes ∧ a.occurrence check_ebb54f093d10_20.first = .yes) ∧
      (b.applies check_ebb54f093d10_20.second = .yes ∧ b.occurrence check_ebb54f093d10_20.second = .yes) :=
  review_iff check_ebb54f093d10_20 a b
example : tests check_ebb54f093d10_20 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第三十二条（节选）　机关、团体、企业事业单位和其他组织以及公民利用档案馆未开放的档案，应当经保管该档案的档案馆同意，必要时档案馆应当征得档案形成单位或者移交单位的同意。
同句分段核对义务与义务
-/
def check_ebb54f093d10_32 : Rule :=
  ⟨⟨"机关、团体、企业事业单位和其他组织以及公民利用档案馆未开放的档案，", .duty, "经保管该档案的档案馆同意"⟩, ⟨"必要时档案馆", .duty, "征得档案形成单位或者移交单位的同意"⟩⟩
theorem rule_ebb54f093d10_32 (a b : Evidence) :
    review check_ebb54f093d10_32 a b =
      (interpret check_ebb54f093d10_32.first.mode .yes, interpret check_ebb54f093d10_32.second.mode .yes) ↔
      (a.applies check_ebb54f093d10_32.first = .yes ∧ a.occurrence check_ebb54f093d10_32.first = .yes) ∧
      (b.applies check_ebb54f093d10_32.second = .yes ∧ b.occurrence check_ebb54f093d10_32.second = .yes) :=
  review_iff check_ebb54f093d10_32 a b
example : tests check_ebb54f093d10_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第十七条（节选）　取用水应当计量，对不同水源、不同用途的水应当分别计量。
同句分段核对义务与义务
-/
def check_6c459d7cdb52_17 : Rule :=
  ⟨⟨"取用水", .duty, "计量"⟩, ⟨"对不同水源、不同用途的水", .duty, "分别计量"⟩⟩
theorem rule_6c459d7cdb52_17 (a b : Evidence) :
    review check_6c459d7cdb52_17 a b =
      (interpret check_6c459d7cdb52_17.first.mode .yes, interpret check_6c459d7cdb52_17.second.mode .yes) ↔
      (a.applies check_6c459d7cdb52_17.first = .yes ∧ a.occurrence check_6c459d7cdb52_17.first = .yes) ∧
      (b.applies check_6c459d7cdb52_17.second = .yes ∧ b.occurrence check_6c459d7cdb52_17.second = .yes) :=
  review_iff check_6c459d7cdb52_17 a b
example : tests check_6c459d7cdb52_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第三十条（节选）　在水功能区内从事工程建设或者旅游、养殖、水上运动等开发利用活动的，不得影响本水功能区及相邻水功能区的使用功能，不得降低水功能区的水质标准。
同句分段核对禁止与禁止
-/
def check_6c459d7cdb52_30 : Rule :=
  ⟨⟨"在水功能区内从事工程建设或者旅游、养殖、水上运动等开发利用活动的，", .ban, "影响本水功能区及相邻水功能区的使用功能"⟩, ⟨"", .ban, "降低水功能区的水质标准"⟩⟩
theorem rule_6c459d7cdb52_30 (a b : Evidence) :
    review check_6c459d7cdb52_30 a b =
      (interpret check_6c459d7cdb52_30.first.mode .yes, interpret check_6c459d7cdb52_30.second.mode .yes) ↔
      (a.applies check_6c459d7cdb52_30.first = .yes ∧ a.occurrence check_6c459d7cdb52_30.first = .yes) ∧
      (b.applies check_6c459d7cdb52_30.second = .yes ∧ b.occurrence check_6c459d7cdb52_30.second = .yes) :=
  review_iff check_6c459d7cdb52_30 a b
example : tests check_6c459d7cdb52_30 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第三十一条（节选）　新设、改设、扩大入河排污口，应当报经有管辖权的生态环境主管部门批准；新设、改设或者扩大可能影响防洪、供水、堤防安全、河势稳定的排污口的，审批时应当征求水行政主管部门的意见。
同句分段核对义务与义务
-/
def check_6c459d7cdb52_31 : Rule :=
  ⟨⟨"新设、改设、扩大入河排污口，", .duty, "报经有管辖权的生态环境主管部门批准"⟩, ⟨"新设、改设或者扩大可能影响防洪、供水、堤防安全、河势稳定的排污口的，审批时", .duty, "征求水行政主管部门的意见"⟩⟩
theorem rule_6c459d7cdb52_31 (a b : Evidence) :
    review check_6c459d7cdb52_31 a b =
      (interpret check_6c459d7cdb52_31.first.mode .yes, interpret check_6c459d7cdb52_31.second.mode .yes) ↔
      (a.applies check_6c459d7cdb52_31.first = .yes ∧ a.occurrence check_6c459d7cdb52_31.first = .yes) ∧
      (b.applies check_6c459d7cdb52_31.second = .yes ∧ b.occurrence check_6c459d7cdb52_31.second = .yes) :=
  review_iff check_6c459d7cdb52_31 a b
example : tests check_6c459d7cdb52_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第十八条（节选）　有事实证明申请人在规定的法律援助机构申请法律援助有困难的，申请人可以向设立该法律援助机构的司法行政部门反映，设立该法律援助机构的司法行政部门应当予以协调解决。
同句分段核对可选行为与义务
-/
def check_35eb53f3edd1_18 : Rule :=
  ⟨⟨"有事实证明申请人在规定的法律援助机构申请法律援助有困难的，申请人", .option, "向设立该法律援助机构的司法行政部门反映"⟩, ⟨"设立该法律援助机构的司法行政部门", .duty, "予以协调解决"⟩⟩
theorem rule_35eb53f3edd1_18 (a b : Evidence) :
    review check_35eb53f3edd1_18 a b =
      (interpret check_35eb53f3edd1_18.first.mode .yes, interpret check_35eb53f3edd1_18.second.mode .yes) ↔
      (a.applies check_35eb53f3edd1_18.first = .yes ∧ a.occurrence check_35eb53f3edd1_18.first = .yes) ∧
      (b.applies check_35eb53f3edd1_18.second = .yes ∧ b.occurrence check_35eb53f3edd1_18.second = .yes) :=
  review_iff check_35eb53f3edd1_18 a b
example : tests check_35eb53f3edd1_18 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二十条（节选）　申请人认为法律援助机构工作人员与申请事项有利害关系或者是申请事项的当事人、近亲属的，或者有其他关系可能影响公正办理法律援助事项的，有权申请其回避；法律援助机构工作人员认为自己与申请事项有利害关系或者其他关系的，应当自行申请回避。
同句分段核对权利与义务
-/
def check_35eb53f3edd1_20 : Rule :=
  ⟨⟨"申请人认为法律援助机构工作人员与申请事项有利害关系或者是申请事项的当事人、近亲属的，或者有其他关系可能影响公正办理法律援助事项的，", .right, "申请其回避"⟩, ⟨"法律援助机构工作人员认为自己与申请事项有利害关系或者其他关系的，", .duty, "自行申请回避"⟩⟩
theorem rule_35eb53f3edd1_20 (a b : Evidence) :
    review check_35eb53f3edd1_20 a b =
      (interpret check_35eb53f3edd1_20.first.mode .yes, interpret check_35eb53f3edd1_20.second.mode .yes) ↔
      (a.applies check_35eb53f3edd1_20.first = .yes ∧ a.occurrence check_35eb53f3edd1_20.first = .yes) ∧
      (b.applies check_35eb53f3edd1_20.second = .yes ∧ b.occurrence check_35eb53f3edd1_20.second = .yes) :=
  review_iff check_35eb53f3edd1_20 a b
example : tests check_35eb53f3edd1_20 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第二十四条（节选）　法律援助机构根据需要，可以委托自治区行政区域内异地法律援助机构办理调查取证、文书送达等法律事项，受委托的法律援助机构应当予以协助。
同句分段核对可选行为与义务
-/
def check_35eb53f3edd1_24 : Rule :=
  ⟨⟨"法律援助机构根据需要，", .option, "委托自治区行政区域内异地法律援助机构办理调查取证、文书送达等法律事项"⟩, ⟨"受委托的法律援助机构", .duty, "予以协助"⟩⟩
theorem rule_35eb53f3edd1_24 (a b : Evidence) :
    review check_35eb53f3edd1_24 a b =
      (interpret check_35eb53f3edd1_24.first.mode .yes, interpret check_35eb53f3edd1_24.second.mode .yes) ↔
      (a.applies check_35eb53f3edd1_24.first = .yes ∧ a.occurrence check_35eb53f3edd1_24.first = .yes) ∧
      (b.applies check_35eb53f3edd1_24.second = .yes ∧ b.occurrence check_35eb53f3edd1_24.second = .yes) :=
  review_iff check_35eb53f3edd1_24 a b
example : tests check_35eb53f3edd1_24 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第十六条（节选）　生产、经营清真食品的企业和个体工商户，应当加强对生产、经营设备、场所的管理，其库房、生产加工设备、计量器具、运输车辆以及生产、经营场地必须专用。
同句分段核对义务与义务
-/
def check_90ce0cc03161_16 : Rule :=
  ⟨⟨"生产、经营清真食品的企业和个体工商户，", .duty, "加强对生产、经营设备、场所的管理"⟩, ⟨"其库房、生产加工设备、计量器具、运输车辆以及生产、经营场地", .duty, "专用"⟩⟩
theorem rule_90ce0cc03161_16 (a b : Evidence) :
    review check_90ce0cc03161_16 a b =
      (interpret check_90ce0cc03161_16.first.mode .yes, interpret check_90ce0cc03161_16.second.mode .yes) ↔
      (a.applies check_90ce0cc03161_16.first = .yes ∧ a.occurrence check_90ce0cc03161_16.first = .yes) ∧
      (b.applies check_90ce0cc03161_16.second = .yes ∧ b.occurrence check_90ce0cc03161_16.second = .yes) :=
  review_iff check_90ce0cc03161_16 a b
example : tests check_90ce0cc03161_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第九条（节选）　经批准的燃气发展规划，不得擅自变更或者调整；确需变更或者调整的，应当按照原程序报批备案。
同句分段核对禁止与义务
-/
def check_31dd8a21a374_9 : Rule :=
  ⟨⟨"经批准的燃气发展规划，", .ban, "擅自变更或者调整"⟩, ⟨"确需变更或者调整的，", .duty, "按照原程序报批备案"⟩⟩
theorem rule_31dd8a21a374_9 (a b : Evidence) :
    review check_31dd8a21a374_9 a b =
      (interpret check_31dd8a21a374_9.first.mode .yes, interpret check_31dd8a21a374_9.second.mode .yes) ↔
      (a.applies check_31dd8a21a374_9.first = .yes ∧ a.occurrence check_31dd8a21a374_9.first = .yes) ∧
      (b.applies check_31dd8a21a374_9.second = .yes ∧ b.occurrence check_31dd8a21a374_9.second = .yes) :=
  review_iff check_31dd8a21a374_9 a b
example : tests check_31dd8a21a374_9 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第十二条（节选）　新区建设、旧区改造工程或者道路、桥梁等市政工程，按照燃气发展规划需要配套建设管道燃气设施的，管道燃气设施应当与主体工程同时设计、同时施工、同时竣工验收；有条件的地方应当将燃气管线纳入城市地下综合管廊统一建设。
同句分段核对义务与义务
-/
def check_31dd8a21a374_12 : Rule :=
  ⟨⟨"新区建设、旧区改造工程或者道路、桥梁等市政工程，按照燃气发展规划需要配套建设管道燃气设施的，管道燃气设施", .duty, "与主体工程同时设计、同时施工、同时竣工验收"⟩, ⟨"有条件的地方", .duty, "将燃气管线纳入城市地下综合管廊统一建设"⟩⟩
theorem rule_31dd8a21a374_12 (a b : Evidence) :
    review check_31dd8a21a374_12 a b =
      (interpret check_31dd8a21a374_12.first.mode .yes, interpret check_31dd8a21a374_12.second.mode .yes) ↔
      (a.applies check_31dd8a21a374_12.first = .yes ∧ a.occurrence check_31dd8a21a374_12.first = .yes) ∧
      (b.applies check_31dd8a21a374_12.second = .yes ∧ b.occurrence check_31dd8a21a374_12.second = .yes) :=
  review_iff check_31dd8a21a374_12 a b
example : tests check_31dd8a21a374_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第二十四条（节选）　瓶装燃气经营企业应当根据购气成本、经营成本和当地经济社会发展水平合理确定燃气销售价格，不得串通涨价、变相涨价、哄抬价格或者实施其他价格违法行为。
同句分段核对义务与禁止
-/
def check_31dd8a21a374_24 : Rule :=
  ⟨⟨"瓶装燃气经营企业", .duty, "根据购气成本、经营成本和当地经济社会发展水平合理确定燃气销售价格"⟩, ⟨"", .ban, "串通涨价、变相涨价、哄抬价格或者实施其他价格违法行为"⟩⟩
theorem rule_31dd8a21a374_24 (a b : Evidence) :
    review check_31dd8a21a374_24 a b =
      (interpret check_31dd8a21a374_24.first.mode .yes, interpret check_31dd8a21a374_24.second.mode .yes) ↔
      (a.applies check_31dd8a21a374_24.first = .yes ∧ a.occurrence check_31dd8a21a374_24.first = .yes) ∧
      (b.applies check_31dd8a21a374_24.second = .yes ∧ b.occurrence check_31dd8a21a374_24.second = .yes) :=
  review_iff check_31dd8a21a374_24 a b
example : tests check_31dd8a21a374_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a90782803c2b
原文节选
第十五条（节选）　单位和个人应当按照规定分类投放生活垃圾，不得随意倾倒、抛撒、堆放或者焚烧生活垃圾。
同句分段核对义务与禁止
-/
def check_7927c0488fde_15 : Rule :=
  ⟨⟨"单位和个人", .duty, "按照规定分类投放生活垃圾"⟩, ⟨"", .ban, "随意倾倒、抛撒、堆放或者焚烧生活垃圾"⟩⟩
theorem rule_7927c0488fde_15 (a b : Evidence) :
    review check_7927c0488fde_15 a b =
      (interpret check_7927c0488fde_15.first.mode .yes, interpret check_7927c0488fde_15.second.mode .yes) ↔
      (a.applies check_7927c0488fde_15.first = .yes ∧ a.occurrence check_7927c0488fde_15.first = .yes) ∧
      (b.applies check_7927c0488fde_15.second = .yes ∧ b.occurrence check_7927c0488fde_15.second = .yes) :=
  review_iff check_7927c0488fde_15 a b
example : tests check_7927c0488fde_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四十四条（节选）　发生群体性或者重大物业管理纠纷时，房地产行政主管部门和街道办事处、乡（镇）人民政府应当进行教育疏导，及时妥善处理，并向县级以上人民政府报告，不得推诿、敷衍、拖延。
同句分段核对义务与禁止
-/
def check_165598f092ac_44 : Rule :=
  ⟨⟨"发生群体性或者重大物业管理纠纷时，房地产行政主管部门和街道办事处、乡（镇）人民政府", .duty, "进行教育疏导，及时妥善处理，并向县级以上人民政府报告"⟩, ⟨"", .ban, "推诿、敷衍、拖延"⟩⟩
theorem rule_165598f092ac_44 (a b : Evidence) :
    review check_165598f092ac_44 a b =
      (interpret check_165598f092ac_44.first.mode .yes, interpret check_165598f092ac_44.second.mode .yes) ↔
      (a.applies check_165598f092ac_44.first = .yes ∧ a.occurrence check_165598f092ac_44.first = .yes) ∧
      (b.applies check_165598f092ac_44.second = .yes ∧ b.occurrence check_165598f092ac_44.second = .yes) :=
  review_iff check_165598f092ac_44 a b
example : tests check_165598f092ac_44 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第八条（节选）　任何单位和个人都有保护生态保护红线的义务，有权对破坏、侵占生态保护红线的行为进行投诉、举报；接到投诉、举报的部门应当及时受理，依法查处。
同句分段核对权利与义务
-/
def check_b3316b2921b1_8 : Rule :=
  ⟨⟨"任何单位和个人都有保护生态保护红线的义务，", .right, "对破坏、侵占生态保护红线的行为进行投诉、举报"⟩, ⟨"接到投诉、举报的部门", .duty, "及时受理，依法查处"⟩⟩
theorem rule_b3316b2921b1_8 (a b : Evidence) :
    review check_b3316b2921b1_8 a b =
      (interpret check_b3316b2921b1_8.first.mode .yes, interpret check_b3316b2921b1_8.second.mode .yes) ↔
      (a.applies check_b3316b2921b1_8.first = .yes ∧ a.occurrence check_b3316b2921b1_8.first = .yes) ∧
      (b.applies check_b3316b2921b1_8.second = .yes ∧ b.occurrence check_b3316b2921b1_8.second = .yes) :=
  review_iff check_b3316b2921b1_8 a b
example : tests check_b3316b2921b1_8 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第三十四条（节选）　建筑材料和装修材料应当符合国家标准，不得产生污染。
同句分段核对义务与禁止
-/
def check_9caedf8acae3_34 : Rule :=
  ⟨⟨"建筑材料和装修材料", .duty, "符合国家标准"⟩, ⟨"", .ban, "产生污染"⟩⟩
theorem rule_9caedf8acae3_34 (a b : Evidence) :
    review check_9caedf8acae3_34 a b =
      (interpret check_9caedf8acae3_34.first.mode .yes, interpret check_9caedf8acae3_34.second.mode .yes) ↔
      (a.applies check_9caedf8acae3_34.first = .yes ∧ a.occurrence check_9caedf8acae3_34.first = .yes) ∧
      (b.applies check_9caedf8acae3_34.second = .yes ∧ b.occurrence check_9caedf8acae3_34.second = .yes) :=
  review_iff check_9caedf8acae3_34 a b
example : tests check_9caedf8acae3_34 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第十六条（节选）　因不可抗力导致树木倾倒、倾斜危及架空电力线路安全的，电力企业可以先行修剪或者砍伐，事后应当及时到当地林业或者园林管理部门依法办理相关树木采伐手续，并通知树木所有者或者管理者。
同句分段核对可选行为与义务
-/
def check_cde6c0e0527e_16 : Rule :=
  ⟨⟨"因不可抗力导致树木倾倒、倾斜危及架空电力线路安全的，电力企业", .option, "先行修剪或者砍伐"⟩, ⟨"事后", .duty, "及时到当地林业或者园林管理部门依法办理相关树木采伐手续，并通知树木所有者或者管理者"⟩⟩
theorem rule_cde6c0e0527e_16 (a b : Evidence) :
    review check_cde6c0e0527e_16 a b =
      (interpret check_cde6c0e0527e_16.first.mode .yes, interpret check_cde6c0e0527e_16.second.mode .yes) ↔
      (a.applies check_cde6c0e0527e_16.first = .yes ∧ a.occurrence check_cde6c0e0527e_16.first = .yes) ∧
      (b.applies check_cde6c0e0527e_16.second = .yes ∧ b.occurrence check_cde6c0e0527e_16.second = .yes) :=
  review_iff check_cde6c0e0527e_16 a b
example : tests check_cde6c0e0527e_16 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第十七条（节选）　电动自行车集中充电设施用电价格和充电服务费应当公示，充电设施建设运营单位不得收取未经公示的费用。
同句分段核对义务与禁止
-/
def check_780393bb079a_17 : Rule :=
  ⟨⟨"电动自行车集中充电设施用电价格和充电服务费", .duty, "公示"⟩, ⟨"充电设施建设运营单位", .ban, "收取未经公示的费用"⟩⟩
theorem rule_780393bb079a_17 (a b : Evidence) :
    review check_780393bb079a_17 a b =
      (interpret check_780393bb079a_17.first.mode .yes, interpret check_780393bb079a_17.second.mode .yes) ↔
      (a.applies check_780393bb079a_17.first = .yes ∧ a.occurrence check_780393bb079a_17.first = .yes) ∧
      (b.applies check_780393bb079a_17.second = .yes ∧ b.occurrence check_780393bb079a_17.second = .yes) :=
  review_iff check_780393bb079a_17 a b
example : tests check_780393bb079a_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742a278c66770b
原文节选
第七条（节选）　自然人生前未表示不同意捐献的，该自然人死亡后，其配偶、成年子女、父母可以共同决定捐献，决定捐献应当采取书面形式。
同句分段核对可选行为与义务
-/
def check_e5bb3bfddc0f_7 : Rule :=
  ⟨⟨"自然人生前未表示不同意捐献的，该自然人死亡后，其配偶、成年子女、父母", .option, "共同决定捐献"⟩, ⟨"决定捐献", .duty, "采取书面形式"⟩⟩
theorem rule_e5bb3bfddc0f_7 (a b : Evidence) :
    review check_e5bb3bfddc0f_7 a b =
      (interpret check_e5bb3bfddc0f_7.first.mode .yes, interpret check_e5bb3bfddc0f_7.second.mode .yes) ↔
      (a.applies check_e5bb3bfddc0f_7.first = .yes ∧ a.occurrence check_e5bb3bfddc0f_7.first = .yes) ∧
      (b.applies check_e5bb3bfddc0f_7.second = .yes ∧ b.occurrence check_e5bb3bfddc0f_7.second = .yes) :=
  review_iff check_e5bb3bfddc0f_7 a b
example : tests check_e5bb3bfddc0f_7 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三十一条（节选）　知识产权权利人或者利害关系人认为参展方侵犯其知识产权的，可以向展会主办方、承办方投诉，也可以直接向负有知识产权管理职责的部门投诉，并提交构成侵权的初步证据。
同句分段核对可选行为与可选行为
-/
def check_34823ee79c50_31 : Rule :=
  ⟨⟨"知识产权权利人或者利害关系人认为参展方侵犯其知识产权的，", .option, "向展会主办方、承办方投诉"⟩, ⟨"也", .option, "直接向负有知识产权管理职责的部门投诉，并提交构成侵权的初步证据"⟩⟩
theorem rule_34823ee79c50_31 (a b : Evidence) :
    review check_34823ee79c50_31 a b =
      (interpret check_34823ee79c50_31.first.mode .yes, interpret check_34823ee79c50_31.second.mode .yes) ↔
      (a.applies check_34823ee79c50_31.first = .yes ∧ a.occurrence check_34823ee79c50_31.first = .yes) ∧
      (b.applies check_34823ee79c50_31.second = .yes ∧ b.occurrence check_34823ee79c50_31.second = .yes) :=
  review_iff check_34823ee79c50_31 a b
example : tests check_34823ee79c50_31 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第十二条（节选）　探矿权人不得擅自扩大勘查作业区，不得擅自进行采矿活动。
同句分段核对禁止与禁止
-/
def check_c3bf56cf6a9a_12 : Rule :=
  ⟨⟨"探矿权人", .ban, "擅自扩大勘查作业区"⟩, ⟨"", .ban, "擅自进行采矿活动"⟩⟩
theorem rule_c3bf56cf6a9a_12 (a b : Evidence) :
    review check_c3bf56cf6a9a_12 a b =
      (interpret check_c3bf56cf6a9a_12.first.mode .yes, interpret check_c3bf56cf6a9a_12.second.mode .yes) ↔
      (a.applies check_c3bf56cf6a9a_12.first = .yes ∧ a.occurrence check_c3bf56cf6a9a_12.first = .yes) ∧
      (b.applies check_c3bf56cf6a9a_12.second = .yes ∧ b.occurrence check_c3bf56cf6a9a_12.second = .yes) :=
  review_iff check_c3bf56cf6a9a_12 a b
example : tests check_c3bf56cf6a9a_12 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第十六条（节选）　采矿权人应当按照经批准的开采方案进行开采作业；开采方案需要作重大调整的，应当按照规定报原采矿权出让部门批准。
同句分段核对义务与义务
-/
def check_c3bf56cf6a9a_16 : Rule :=
  ⟨⟨"采矿权人", .duty, "按照经批准的开采方案进行开采作业"⟩, ⟨"开采方案需要作重大调整的，", .duty, "按照规定报原采矿权出让部门批准"⟩⟩
theorem rule_c3bf56cf6a9a_16 (a b : Evidence) :
    review check_c3bf56cf6a9a_16 a b =
      (interpret check_c3bf56cf6a9a_16.first.mode .yes, interpret check_c3bf56cf6a9a_16.second.mode .yes) ↔
      (a.applies check_c3bf56cf6a9a_16.first = .yes ∧ a.occurrence check_c3bf56cf6a9a_16.first = .yes) ∧
      (b.applies check_c3bf56cf6a9a_16.second = .yes ∧ b.occurrence check_c3bf56cf6a9a_16.second = .yes) :=
  review_iff check_c3bf56cf6a9a_16 a b
example : tests check_c3bf56cf6a9a_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二十九条（节选）　战略性矿产资源原则上不得压覆；确需压覆的，应当依法经国务院自然资源主管部门或者自治区人民政府自然资源主管部门批准。
同句分段核对禁止与义务
-/
def check_c3bf56cf6a9a_29 : Rule :=
  ⟨⟨"战略性矿产资源原则上", .ban, "压覆"⟩, ⟨"确需压覆的，", .duty, "依法经国务院自然资源主管部门或者自治区人民政府自然资源主管部门批准"⟩⟩
theorem rule_c3bf56cf6a9a_29 (a b : Evidence) :
    review check_c3bf56cf6a9a_29 a b =
      (interpret check_c3bf56cf6a9a_29.first.mode .yes, interpret check_c3bf56cf6a9a_29.second.mode .yes) ↔
      (a.applies check_c3bf56cf6a9a_29.first = .yes ∧ a.occurrence check_c3bf56cf6a9a_29.first = .yes) ∧
      (b.applies check_c3bf56cf6a9a_29.second = .yes ∧ b.occurrence check_c3bf56cf6a9a_29.second = .yes) :=
  review_iff check_c3bf56cf6a9a_29 a b
example : tests check_c3bf56cf6a9a_29 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第十七条（节选）　审计机关有权要求被审计单位报送社会保障资金预算执行情况、决算报告和相关资料、电子数据等，被审计单位不得拒绝、拖延、谎报、瞒报。
同句分段核对权利与禁止
-/
def check_4cfc2a16b61d_17 : Rule :=
  ⟨⟨"审计机关", .right, "要求被审计单位报送社会保障资金预算执行情况、决算报告和相关资料、电子数据等"⟩, ⟨"被审计单位", .ban, "拒绝、拖延、谎报、瞒报"⟩⟩
theorem rule_4cfc2a16b61d_17 (a b : Evidence) :
    review check_4cfc2a16b61d_17 a b =
      (interpret check_4cfc2a16b61d_17.first.mode .yes, interpret check_4cfc2a16b61d_17.second.mode .yes) ↔
      (a.applies check_4cfc2a16b61d_17.first = .yes ∧ a.occurrence check_4cfc2a16b61d_17.first = .yes) ∧
      (b.applies check_4cfc2a16b61d_17.second = .yes ∧ b.occurrence check_4cfc2a16b61d_17.second = .yes) :=
  review_iff check_4cfc2a16b61d_17 a b
example : tests check_4cfc2a16b61d_17 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第二十一条（节选）　审计机关对社会保障资金审计中查出的重大问题，应当及时向本级人民政府报告；必要时，可以同时向上级审计机关报告。
同句分段核对义务与可选行为
-/
def check_4cfc2a16b61d_21 : Rule :=
  ⟨⟨"审计机关对社会保障资金审计中查出的重大问题，", .duty, "及时向本级人民政府报告"⟩, ⟨"必要时，", .option, "同时向上级审计机关报告"⟩⟩
theorem rule_4cfc2a16b61d_21 (a b : Evidence) :
    review check_4cfc2a16b61d_21 a b =
      (interpret check_4cfc2a16b61d_21.first.mode .yes, interpret check_4cfc2a16b61d_21.second.mode .yes) ↔
      (a.applies check_4cfc2a16b61d_21.first = .yes ∧ a.occurrence check_4cfc2a16b61d_21.first = .yes) ∧
      (b.applies check_4cfc2a16b61d_21.second = .yes ∧ b.occurrence check_4cfc2a16b61d_21.second = .yes) :=
  review_iff check_4cfc2a16b61d_21 a b
example : tests check_4cfc2a16b61d_21 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二十八条（节选）　公共信用信息提供单位应当按照公共信用信息目录及时、准确、完整地向信用信息共享平台提供信用信息，并对所提供信用信息的合法性、真实性、准确性负责，不得虚构、篡改、隐匿、违规删除公共信用信息。
同句分段核对义务与禁止
-/
def check_54615066a49c_28 : Rule :=
  ⟨⟨"公共信用信息提供单位", .duty, "按照公共信用信息目录及时、准确、完整地向信用信息共享平台提供信用信息，并对所提供信用信息的合法性、真实性、准确性负责"⟩, ⟨"", .ban, "虚构、篡改、隐匿、违规删除公共信用信息"⟩⟩
theorem rule_54615066a49c_28 (a b : Evidence) :
    review check_54615066a49c_28 a b =
      (interpret check_54615066a49c_28.first.mode .yes, interpret check_54615066a49c_28.second.mode .yes) ↔
      (a.applies check_54615066a49c_28.first = .yes ∧ a.occurrence check_54615066a49c_28.first = .yes) ∧
      (b.applies check_54615066a49c_28.second = .yes ∧ b.occurrence check_54615066a49c_28.second = .yes) :=
  review_iff check_54615066a49c_28 a b
example : tests check_54615066a49c_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二十九条（节选）　非公共信用信息归集单位应当按照真实、客观、全面的原则，依法记录自身生产经营、提供商品和服务过程中产生或者获取的非公共信用信息，可以按照约定向信用信息共享平台提供其记录的非公共信用信息，并对所提供信用信息的合法性、真实性、准确性负责。
同句分段核对义务与可选行为
-/
def check_54615066a49c_29 : Rule :=
  ⟨⟨"非公共信用信息归集单位", .duty, "按照真实、客观、全面的原则，依法记录自身生产经营、提供商品和服务过程中产生或者获取的非公共信用信息"⟩, ⟨"", .option, "按照约定向信用信息共享平台提供其记录的非公共信用信息，并对所提供信用信息的合法性、真实性、准确性负责"⟩⟩
theorem rule_54615066a49c_29 (a b : Evidence) :
    review check_54615066a49c_29 a b =
      (interpret check_54615066a49c_29.first.mode .yes, interpret check_54615066a49c_29.second.mode .yes) ↔
      (a.applies check_54615066a49c_29.first = .yes ∧ a.occurrence check_54615066a49c_29.first = .yes) ∧
      (b.applies check_54615066a49c_29.second = .yes ∧ b.occurrence check_54615066a49c_29.second = .yes) :=
  review_iff check_54615066a49c_29 a b
example : tests check_54615066a49c_29 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门因履职需要，可以通过共享方式获取相关公共信用信息；可以与非公共信用信息归集单位依照法律、法规规定或者通过签订共享协议的方式共享信用信息。
同句分段核对可选行为与可选行为
-/
def check_54615066a49c_32 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门因履职需要，", .option, "通过共享方式获取相关公共信用信息"⟩, ⟨"", .option, "与非公共信用信息归集单位依照法律、法规规定或者通过签订共享协议的方式共享信用信息"⟩⟩
theorem rule_54615066a49c_32 (a b : Evidence) :
    review check_54615066a49c_32 a b =
      (interpret check_54615066a49c_32.first.mode .yes, interpret check_54615066a49c_32.second.mode .yes) ↔
      (a.applies check_54615066a49c_32.first = .yes ∧ a.occurrence check_54615066a49c_32.first = .yes) ∧
      (b.applies check_54615066a49c_32.second = .yes ∧ b.occurrence check_54615066a49c_32.second = .yes) :=
  review_iff check_54615066a49c_32 a b
example : tests check_54615066a49c_32 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四十四条（节选）　国家机关以及法律法规授权的具有管理公共事务职能的组织将信用主体列入严重失信主体名单，应当出具决定文书；决定文书应当载明事由、依据、失信惩戒措施提示、移出条件和程序以及救济措施等。
同句分段核对义务与义务
-/
def check_54615066a49c_44 : Rule :=
  ⟨⟨"国家机关以及法律法规授权的具有管理公共事务职能的组织将信用主体列入严重失信主体名单，", .duty, "出具决定文书"⟩, ⟨"决定文书", .duty, "载明事由、依据、失信惩戒措施提示、移出条件和程序以及救济措施等"⟩⟩
theorem rule_54615066a49c_44 (a b : Evidence) :
    review check_54615066a49c_44 a b =
      (interpret check_54615066a49c_44.first.mode .yes, interpret check_54615066a49c_44.second.mode .yes) ↔
      (a.applies check_54615066a49c_44.first = .yes ∧ a.occurrence check_54615066a49c_44.first = .yes) ∧
      (b.applies check_54615066a49c_44.second = .yes ∧ b.occurrence check_54615066a49c_44.second = .yes) :=
  review_iff check_54615066a49c_44 a b
example : tests check_54615066a49c_44 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第五十四条（节选）　非公共信用信息归集单位应当及时核查；经核查属实的，应当及时采取更正、删除、终止公示、出具证明等必要补救措施维护信用主体合法权益。
同句分段核对义务与义务
-/
def check_54615066a49c_54 : Rule :=
  ⟨⟨"非公共信用信息归集单位", .duty, "及时核查"⟩, ⟨"经核查属实的，", .duty, "及时采取更正、删除、终止公示、出具证明等必要补救措施维护信用主体合法权益"⟩⟩
theorem rule_54615066a49c_54 (a b : Evidence) :
    review check_54615066a49c_54 a b =
      (interpret check_54615066a49c_54.first.mode .yes, interpret check_54615066a49c_54.second.mode .yes) ↔
      (a.applies check_54615066a49c_54.first = .yes ∧ a.occurrence check_54615066a49c_54.first = .yes) ∧
      (b.applies check_54615066a49c_54.second = .yes ∧ b.occurrence check_54615066a49c_54.second = .yes) :=
  review_iff check_54615066a49c_54 a b
example : tests check_54615066a49c_54 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第六十四条（节选）　信用服务机构在境内采集的信用信息，应当在境内进行整理、加工和保存；向境外组织或者个人提供信用信息，应当遵守有关法律、法规的规定。
同句分段核对义务与义务
-/
def check_54615066a49c_64 : Rule :=
  ⟨⟨"信用服务机构在境内采集的信用信息，", .duty, "在境内进行整理、加工和保存"⟩, ⟨"向境外组织或者个人提供信用信息，", .duty, "遵守有关法律、法规的规定"⟩⟩
theorem rule_54615066a49c_64 (a b : Evidence) :
    review check_54615066a49c_64 a b =
      (interpret check_54615066a49c_64.first.mode .yes, interpret check_54615066a49c_64.second.mode .yes) ↔
      (a.applies check_54615066a49c_64.first = .yes ∧ a.occurrence check_54615066a49c_64.first = .yes) ∧
      (b.applies check_54615066a49c_64.second = .yes ∧ b.occurrence check_54615066a49c_64.second = .yes) :=
  review_iff check_54615066a49c_64 a b
example : tests check_54615066a49c_64 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第二十一条（节选）　有关单位和个人应当支持和配合农牧、林业和乡（镇）人民政府监督检查人员的监督检查工作，不得拒绝或者阻碍监督检查人员依法执行职务。
同句分段核对义务与禁止
-/
def check_bc0cb4762cbd_21 : Rule :=
  ⟨⟨"有关单位和个人", .duty, "支持和配合农牧、林业和乡（镇）人民政府监督检查人员的监督检查工作"⟩, ⟨"", .ban, "拒绝或者阻碍监督检查人员依法执行职务"⟩⟩
theorem rule_bc0cb4762cbd_21 (a b : Evidence) :
    review check_bc0cb4762cbd_21 a b =
      (interpret check_bc0cb4762cbd_21.first.mode .yes, interpret check_bc0cb4762cbd_21.second.mode .yes) ↔
      (a.applies check_bc0cb4762cbd_21.first = .yes ∧ a.occurrence check_bc0cb4762cbd_21.first = .yes) ∧
      (b.applies check_bc0cb4762cbd_21.second = .yes ∧ b.occurrence check_bc0cb4762cbd_21.second = .yes) :=
  review_iff check_bc0cb4762cbd_21 a b
example : tests check_bc0cb4762cbd_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第六条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织及其他组织应当开展科普工作，可以结合全国科普月、科技活动周、科技工作者日等开展形式多样的科普活动。
同句分段核对义务与可选行为
-/
def check_01dabb1abfae_6 : Rule :=
  ⟨⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织及其他组织", .duty, "开展科普工作"⟩, ⟨"", .option, "结合全国科普月、科技活动周、科技工作者日等开展形式多样的科普活动"⟩⟩
theorem rule_01dabb1abfae_6 (a b : Evidence) :
    review check_01dabb1abfae_6 a b =
      (interpret check_01dabb1abfae_6.first.mode .yes, interpret check_01dabb1abfae_6.second.mode .yes) ↔
      (a.applies check_01dabb1abfae_6.first = .yes ∧ a.occurrence check_01dabb1abfae_6.first = .yes) ∧
      (b.applies check_01dabb1abfae_6.second = .yes ∧ b.occurrence check_01dabb1abfae_6.second = .yes) :=
  review_iff check_01dabb1abfae_6 a b
example : tests check_01dabb1abfae_6 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三十三条（节选）　新闻出版、广播影视、互联网信息服务等机构和团体应当准确发布和传播科普信息，对虚假错误信息应当及时纠正。
同句分段核对义务与义务
-/
def check_01dabb1abfae_33 : Rule :=
  ⟨⟨"新闻出版、广播影视、互联网信息服务等机构和团体", .duty, "准确发布和传播科普信息"⟩, ⟨"对虚假错误信息", .duty, "及时纠正"⟩⟩
theorem rule_01dabb1abfae_33 (a b : Evidence) :
    review check_01dabb1abfae_33 a b =
      (interpret check_01dabb1abfae_33.first.mode .yes, interpret check_01dabb1abfae_33.second.mode .yes) ↔
      (a.applies check_01dabb1abfae_33.first = .yes ∧ a.occurrence check_01dabb1abfae_33.first = .yes) ∧
      (b.applies check_01dabb1abfae_33.second = .yes ∧ b.occurrence check_01dabb1abfae_33.second = .yes) :=
  review_iff check_01dabb1abfae_33 a b
example : tests check_01dabb1abfae_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五十一条（节选）　县级以上人民政府应当加大财政科技投入，并制定产业、金融、税收、政府采购等政策，用于科学技术经费的增长幅度应当高于财政经常性收入的增长幅度。
同句分段核对义务与义务
-/
def check_898d4aa30c8c_51 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "加大财政科技投入，并制定产业、金融、税收、政府采购等政策"⟩, ⟨"用于科学技术经费的增长幅度", .duty, "高于财政经常性收入的增长幅度"⟩⟩
theorem rule_898d4aa30c8c_51 (a b : Evidence) :
    review check_898d4aa30c8c_51 a b =
      (interpret check_898d4aa30c8c_51.first.mode .yes, interpret check_898d4aa30c8c_51.second.mode .yes) ↔
      (a.applies check_898d4aa30c8c_51.first = .yes ∧ a.occurrence check_898d4aa30c8c_51.first = .yes) ∧
      (b.applies check_898d4aa30c8c_51.second = .yes ∧ b.occurrence check_898d4aa30c8c_51.second = .yes) :=
  review_iff check_898d4aa30c8c_51 a b
example : tests check_898d4aa30c8c_51 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第十条（节选）　义务教育普通学校不得拒收具有接受普通教育能力的精神障碍未成年人入读，不得擅自以学生患有精神障碍为由拒绝复课复学。
同句分段核对禁止与禁止
-/
def check_375cf2a653a3_10 : Rule :=
  ⟨⟨"义务教育普通学校", .ban, "拒收具有接受普通教育能力的精神障碍未成年人入读"⟩, ⟨"", .ban, "擅自以学生患有精神障碍为由拒绝复课复学"⟩⟩
theorem rule_375cf2a653a3_10 (a b : Evidence) :
    review check_375cf2a653a3_10 a b =
      (interpret check_375cf2a653a3_10.first.mode .yes, interpret check_375cf2a653a3_10.second.mode .yes) ↔
      (a.applies check_375cf2a653a3_10.first = .yes ∧ a.occurrence check_375cf2a653a3_10.first = .yes) ∧
      (b.applies check_375cf2a653a3_10.second = .yes ∧ b.occurrence check_375cf2a653a3_10.second = .yes) :=
  review_iff check_375cf2a653a3_10 a b
example : tests check_375cf2a653a3_10 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第十二条（节选）　设计单位应当按照绿色建筑相关强制性标准进行设计，设计文件应当包括绿色建筑设计专篇。
同句分段核对义务与义务
-/
def check_91cf92da8b5d_12 : Rule :=
  ⟨⟨"设计单位", .duty, "按照绿色建筑相关强制性标准进行设计"⟩, ⟨"设计文件", .duty, "包括绿色建筑设计专篇"⟩⟩
theorem rule_91cf92da8b5d_12 (a b : Evidence) :
    review check_91cf92da8b5d_12 a b =
      (interpret check_91cf92da8b5d_12.first.mode .yes, interpret check_91cf92da8b5d_12.second.mode .yes) ↔
      (a.applies check_91cf92da8b5d_12.first = .yes ∧ a.occurrence check_91cf92da8b5d_12.first = .yes) ∧
      (b.applies check_91cf92da8b5d_12.second = .yes ∧ b.occurrence check_91cf92da8b5d_12.second = .yes) :=
  review_iff check_91cf92da8b5d_12 a b
example : tests check_91cf92da8b5d_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第十四条（节选）　对委托他人照料、护理或者入住养老机构的老年人，赡养人以及其他家庭成员应当定期探望；未定期探望的，受委托的照料人或者养老机构应当督促其进行探望。
同句分段核对义务与义务
-/
def check_3a8c87355fcf_14 : Rule :=
  ⟨⟨"对委托他人照料、护理或者入住养老机构的老年人，赡养人以及其他家庭成员", .duty, "定期探望"⟩, ⟨"未定期探望的，受委托的照料人或者养老机构", .duty, "督促其进行探望"⟩⟩
theorem rule_3a8c87355fcf_14 (a b : Evidence) :
    review check_3a8c87355fcf_14 a b =
      (interpret check_3a8c87355fcf_14.first.mode .yes, interpret check_3a8c87355fcf_14.second.mode .yes) ↔
      (a.applies check_3a8c87355fcf_14.first = .yes ∧ a.occurrence check_3a8c87355fcf_14.first = .yes) ∧
      (b.applies check_3a8c87355fcf_14.second = .yes ∧ b.occurrence check_3a8c87355fcf_14.second = .yes) :=
  review_iff check_3a8c87355fcf_14 a b
example : tests check_3a8c87355fcf_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第十八条（节选）　赡养人以及其他家庭成员不得因老年人离婚、再婚索取、隐匿老年人的合法财产或者有关证件，不得限制老年人的合法居住权利。
同句分段核对禁止与禁止
-/
def check_3a8c87355fcf_18 : Rule :=
  ⟨⟨"赡养人以及其他家庭成员", .ban, "因老年人离婚、再婚索取、隐匿老年人的合法财产或者有关证件"⟩, ⟨"", .ban, "限制老年人的合法居住权利"⟩⟩
theorem rule_3a8c87355fcf_18 (a b : Evidence) :
    review check_3a8c87355fcf_18 a b =
      (interpret check_3a8c87355fcf_18.first.mode .yes, interpret check_3a8c87355fcf_18.second.mode .yes) ↔
      (a.applies check_3a8c87355fcf_18.first = .yes ∧ a.occurrence check_3a8c87355fcf_18.first = .yes) ∧
      (b.applies check_3a8c87355fcf_18.second = .yes ∧ b.occurrence check_3a8c87355fcf_18.second = .yes) :=
  review_iff check_3a8c87355fcf_18 a b
example : tests check_3a8c87355fcf_18 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三十六条（节选）　为老年人提供优待服务的单位，应当明示优待服务内容，在提供服务时应当向老年人告知有关优待规定，并落实对老年人的优待服务。
同句分段核对义务与义务
-/
def check_3a8c87355fcf_36 : Rule :=
  ⟨⟨"为老年人提供优待服务的单位，", .duty, "明示优待服务内容"⟩, ⟨"在提供服务时", .duty, "向老年人告知有关优待规定，并落实对老年人的优待服务"⟩⟩
theorem rule_3a8c87355fcf_36 (a b : Evidence) :
    review check_3a8c87355fcf_36 a b =
      (interpret check_3a8c87355fcf_36.first.mode .yes, interpret check_3a8c87355fcf_36.second.mode .yes) ↔
      (a.applies check_3a8c87355fcf_36.first = .yes ∧ a.occurrence check_3a8c87355fcf_36.first = .yes) ∧
      (b.applies check_3a8c87355fcf_36.second = .yes ∧ b.occurrence check_3a8c87355fcf_36.second = .yes) :=
  review_iff check_3a8c87355fcf_36 a b
example : tests check_3a8c87355fcf_36 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第十七条（节选）　县级以上人民政府应当加强农业灌溉用水计量设施建设，水资源严重短缺地区、地下水超采地区应当限期建设农业灌溉用水计量设施。
同句分段核对义务与义务
-/
def check_fb7cbc8ec7c5_17 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "加强农业灌溉用水计量设施建设"⟩, ⟨"水资源严重短缺地区、地下水超采地区", .duty, "限期建设农业灌溉用水计量设施"⟩⟩
theorem rule_fb7cbc8ec7c5_17 (a b : Evidence) :
    review check_fb7cbc8ec7c5_17 a b =
      (interpret check_fb7cbc8ec7c5_17.first.mode .yes, interpret check_fb7cbc8ec7c5_17.second.mode .yes) ↔
      (a.applies check_fb7cbc8ec7c5_17.first = .yes ∧ a.occurrence check_fb7cbc8ec7c5_17.first = .yes) ∧
      (b.applies check_fb7cbc8ec7c5_17.second = .yes ∧ b.occurrence check_fb7cbc8ec7c5_17.second = .yes) :=
  review_iff check_fb7cbc8ec7c5_17 a b
example : tests check_fb7cbc8ec7c5_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第四十二条（节选）　对浪费水资源的行为，任何单位和个人有权向有关部门举报，接到举报的部门应当依法及时处理。
同句分段核对权利与义务
-/
def check_fb7cbc8ec7c5_42 : Rule :=
  ⟨⟨"对浪费水资源的行为，任何单位和个人", .right, "向有关部门举报"⟩, ⟨"接到举报的部门", .duty, "依法及时处理"⟩⟩
theorem rule_fb7cbc8ec7c5_42 (a b : Evidence) :
    review check_fb7cbc8ec7c5_42 a b =
      (interpret check_fb7cbc8ec7c5_42.first.mode .yes, interpret check_fb7cbc8ec7c5_42.second.mode .yes) ↔
      (a.applies check_fb7cbc8ec7c5_42.first = .yes ∧ a.occurrence check_fb7cbc8ec7c5_42.first = .yes) ∧
      (b.applies check_fb7cbc8ec7c5_42.second = .yes ∧ b.occurrence check_fb7cbc8ec7c5_42.second = .yes) :=
  review_iff check_fb7cbc8ec7c5_42 a b
example : tests check_fb7cbc8ec7c5_42 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第十三条（节选）　申请人申请行政复议，可以书面申请；书面申请有困难的，也可以口头申请。
同句分段核对可选行为与可选行为
-/
def check_df8f935d28cb_13 : Rule :=
  ⟨⟨"申请人申请行政复议，", .option, "书面申请"⟩, ⟨"书面申请有困难的，也", .option, "口头申请"⟩⟩
theorem rule_df8f935d28cb_13 (a b : Evidence) :
    review check_df8f935d28cb_13 a b =
      (interpret check_df8f935d28cb_13.first.mode .yes, interpret check_df8f935d28cb_13.second.mode .yes) ↔
      (a.applies check_df8f935d28cb_13.first = .yes ∧ a.occurrence check_df8f935d28cb_13.first = .yes) ∧
      (b.applies check_df8f935d28cb_13.second = .yes ∧ b.occurrence check_df8f935d28cb_13.second = .yes) :=
  review_iff check_df8f935d28cb_13 a b
example : tests check_df8f935d28cb_13 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二十七条（节选）　上级行政机关经审查反映属实的，应当责令其限期纠正；必要时，上级行政复议机关可以直接受理行政复议案件。
同句分段核对义务与可选行为
-/
def check_df8f935d28cb_27 : Rule :=
  ⟨⟨"上级行政机关经审查反映属实的，", .duty, "责令其限期纠正"⟩, ⟨"必要时，上级行政复议机关", .option, "直接受理行政复议案件"⟩⟩
theorem rule_df8f935d28cb_27 (a b : Evidence) :
    review check_df8f935d28cb_27 a b =
      (interpret check_df8f935d28cb_27.first.mode .yes, interpret check_df8f935d28cb_27.second.mode .yes) ↔
      (a.applies check_df8f935d28cb_27.first = .yes ∧ a.occurrence check_df8f935d28cb_27.first = .yes) ∧
      (b.applies check_df8f935d28cb_27.second = .yes ∧ b.occurrence check_df8f935d28cb_27.second = .yes) :=
  review_iff check_df8f935d28cb_27 a b
example : tests check_df8f935d28cb_27 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第三十二条（节选）　适用普通程序审理的行政复议案件，行政复议机构应当当面或者通过互联网、电话等方式听取当事人的意见，并书面记录；通过互联网、电话等方式听取意见，应当同步录音或者录像。
同句分段核对义务与义务
-/
def check_df8f935d28cb_32 : Rule :=
  ⟨⟨"适用普通程序审理的行政复议案件，行政复议机构", .duty, "当面或者通过互联网、电话等方式听取当事人的意见，并书面记录"⟩, ⟨"通过互联网、电话等方式听取意见，", .duty, "同步录音或者录像"⟩⟩
theorem rule_df8f935d28cb_32 (a b : Evidence) :
    review check_df8f935d28cb_32 a b =
      (interpret check_df8f935d28cb_32.first.mode .yes, interpret check_df8f935d28cb_32.second.mode .yes) ↔
      (a.applies check_df8f935d28cb_32.first = .yes ∧ a.occurrence check_df8f935d28cb_32.first = .yes) ∧
      (b.applies check_df8f935d28cb_32.second = .yes ∧ b.occurrence check_df8f935d28cb_32.second = .yes) :=
  review_iff check_df8f935d28cb_32 a b
example : tests check_df8f935d28cb_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第三十四条（节选）　行政复议机构应当记录行政复议委员会的咨询意见，咨询意见应当作为作出行政复议决定的重要参考依据。
同句分段核对义务与义务
-/
def check_df8f935d28cb_34 : Rule :=
  ⟨⟨"行政复议机构", .duty, "记录行政复议委员会的咨询意见"⟩, ⟨"咨询意见", .duty, "作为作出行政复议决定的重要参考依据"⟩⟩
theorem rule_df8f935d28cb_34 (a b : Evidence) :
    review check_df8f935d28cb_34 a b =
      (interpret check_df8f935d28cb_34.first.mode .yes, interpret check_df8f935d28cb_34.second.mode .yes) ↔
      (a.applies check_df8f935d28cb_34.first = .yes ∧ a.occurrence check_df8f935d28cb_34.first = .yes) ∧
      (b.applies check_df8f935d28cb_34.second = .yes ∧ b.occurrence check_df8f935d28cb_34.second = .yes) :=
  review_iff check_df8f935d28cb_34 a b
example : tests check_df8f935d28cb_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第三十八条（节选）　被调查单位和人员应当配合行政复议人员的工作，不得拒绝或者阻挠。
同句分段核对义务与禁止
-/
def check_df8f935d28cb_38 : Rule :=
  ⟨⟨"被调查单位和人员", .duty, "配合行政复议人员的工作"⟩, ⟨"", .ban, "拒绝或者阻挠"⟩⟩
theorem rule_df8f935d28cb_38 (a b : Evidence) :
    review check_df8f935d28cb_38 a b =
      (interpret check_df8f935d28cb_38.first.mode .yes, interpret check_df8f935d28cb_38.second.mode .yes) ↔
      (a.applies check_df8f935d28cb_38.first = .yes ∧ a.occurrence check_df8f935d28cb_38.first = .yes) ∧
      (b.applies check_df8f935d28cb_38.second = .yes ∧ b.occurrence check_df8f935d28cb_38.second = .yes) :=
  review_iff check_df8f935d28cb_38 a b
example : tests check_df8f935d28cb_38 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第八条（节选）　行为人或者其近亲属可以向见义勇为行为发生地县（市、区）见义勇为工作机构申请确认见义勇为人员，其他单位、组织和个人可以推荐见义勇为人员。
同句分段核对可选行为与可选行为
-/
def check_d13b2347e786_8 : Rule :=
  ⟨⟨"行为人或者其近亲属", .option, "向见义勇为行为发生地县（市、区）见义勇为工作机构申请确认见义勇为人员"⟩, ⟨"其他单位、组织和个人", .option, "推荐见义勇为人员"⟩⟩
theorem rule_d13b2347e786_8 (a b : Evidence) :
    review check_d13b2347e786_8 a b =
      (interpret check_d13b2347e786_8.first.mode .yes, interpret check_d13b2347e786_8.second.mode .yes) ↔
      (a.applies check_d13b2347e786_8.first = .yes ∧ a.occurrence check_d13b2347e786_8.first = .yes) ∧
      (b.applies check_d13b2347e786_8.second = .yes ∧ b.occurrence check_d13b2347e786_8.second = .yes) :=
  review_iff check_d13b2347e786_8 a b
example : tests check_d13b2347e786_8 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第十一条（节选）　见义勇为受益人、知情人和有关单位应当提供客观真实的证明材料，不得隐瞒、歪曲事实。
同句分段核对义务与禁止
-/
def check_d13b2347e786_11 : Rule :=
  ⟨⟨"见义勇为受益人、知情人和有关单位", .duty, "提供客观真实的证明材料"⟩, ⟨"", .ban, "隐瞒、歪曲事实"⟩⟩
theorem rule_d13b2347e786_11 (a b : Evidence) :
    review check_d13b2347e786_11 a b =
      (interpret check_d13b2347e786_11.first.mode .yes, interpret check_d13b2347e786_11.second.mode .yes) ↔
      (a.applies check_d13b2347e786_11.first = .yes ∧ a.occurrence check_d13b2347e786_11.first = .yes) ∧
      (b.applies check_d13b2347e786_11.second = .yes ∧ b.occurrence check_d13b2347e786_11.second = .yes) :=
  review_iff check_d13b2347e786_11 a b
example : tests check_d13b2347e786_11 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第九条（节选）　上级财政部门可以对下级财政部门监督的事项直接实施监督，也可以将本级财政部门监督的事项委托下级财政部门实施监督。
同句分段核对可选行为与可选行为
-/
def check_19302e142b0f_9 : Rule :=
  ⟨⟨"上级财政部门", .option, "对下级财政部门监督的事项直接实施监督"⟩, ⟨"也", .option, "将本级财政部门监督的事项委托下级财政部门实施监督"⟩⟩
theorem rule_19302e142b0f_9 (a b : Evidence) :
    review check_19302e142b0f_9 a b =
      (interpret check_19302e142b0f_9.first.mode .yes, interpret check_19302e142b0f_9.second.mode .yes) ↔
      (a.applies check_19302e142b0f_9.first = .yes ∧ a.occurrence check_19302e142b0f_9.first = .yes) ∧
      (b.applies check_19302e142b0f_9.second = .yes ∧ b.occurrence check_19302e142b0f_9.second = .yes) :=
  review_iff check_19302e142b0f_9 a b
example : tests check_19302e142b0f_9 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第二十一条（节选）　驾驶机动车时，驾驶人应当同时携带机动车驾驶证和行驶证，驾驶证和行驶证的正页、副页不得分开使用。
同句分段核对义务与禁止
-/
def check_50e39f718b2e_21 : Rule :=
  ⟨⟨"驾驶机动车时，驾驶人", .duty, "同时携带机动车驾驶证和行驶证"⟩, ⟨"驾驶证和行驶证的正页、副页", .ban, "分开使用"⟩⟩
theorem rule_50e39f718b2e_21 (a b : Evidence) :
    review check_50e39f718b2e_21 a b =
      (interpret check_50e39f718b2e_21.first.mode .yes, interpret check_50e39f718b2e_21.second.mode .yes) ↔
      (a.applies check_50e39f718b2e_21.first = .yes ∧ a.occurrence check_50e39f718b2e_21.first = .yes) ∧
      (b.applies check_50e39f718b2e_21.second = .yes ∧ b.occurrence check_50e39f718b2e_21.second = .yes) :=
  review_iff check_50e39f718b2e_21 a b
example : tests check_50e39f718b2e_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三十二条（节选）　利用立交桥、人行过街天桥悬挂、张贴物品或者横跨道路设置横幅等，不得遮挡交通标志、交通信号灯，不得妨碍安全通行。
同句分段核对禁止与禁止
-/
def check_50e39f718b2e_32 : Rule :=
  ⟨⟨"利用立交桥、人行过街天桥悬挂、张贴物品或者横跨道路设置横幅等，", .ban, "遮挡交通标志、交通信号灯"⟩, ⟨"", .ban, "妨碍安全通行"⟩⟩
theorem rule_50e39f718b2e_32 (a b : Evidence) :
    review check_50e39f718b2e_32 a b =
      (interpret check_50e39f718b2e_32.first.mode .yes, interpret check_50e39f718b2e_32.second.mode .yes) ↔
      (a.applies check_50e39f718b2e_32.first = .yes ∧ a.occurrence check_50e39f718b2e_32.first = .yes) ∧
      (b.applies check_50e39f718b2e_32.second = .yes ∧ b.occurrence check_50e39f718b2e_32.second = .yes) :=
  review_iff check_50e39f718b2e_32 a b
example : tests check_50e39f718b2e_32 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第三十六条（节选）　任何组织和个人不得占用、损毁盲道及其附属设施，不得损毁或者擅自占用人行道。
同句分段核对禁止与禁止
-/
def check_50e39f718b2e_36 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "占用、损毁盲道及其附属设施"⟩, ⟨"", .ban, "损毁或者擅自占用人行道"⟩⟩
theorem rule_50e39f718b2e_36 (a b : Evidence) :
    review check_50e39f718b2e_36 a b =
      (interpret check_50e39f718b2e_36.first.mode .yes, interpret check_50e39f718b2e_36.second.mode .yes) ↔
      (a.applies check_50e39f718b2e_36.first = .yes ∧ a.occurrence check_50e39f718b2e_36.first = .yes) ∧
      (b.applies check_50e39f718b2e_36.second = .yes ∧ b.occurrence check_50e39f718b2e_36.second = .yes) :=
  review_iff check_50e39f718b2e_36 a b
example : tests check_50e39f718b2e_36 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四十一条（节选）　机动车进出非机动车道、人行道，不得妨碍非机动车、行人正常通行，不得鸣喇叭催促正常行驶的非机动车、行人。
同句分段核对禁止与禁止
-/
def check_50e39f718b2e_41 : Rule :=
  ⟨⟨"机动车进出非机动车道、人行道，", .ban, "妨碍非机动车、行人正常通行"⟩, ⟨"", .ban, "鸣喇叭催促正常行驶的非机动车、行人"⟩⟩
theorem rule_50e39f718b2e_41 (a b : Evidence) :
    review check_50e39f718b2e_41 a b =
      (interpret check_50e39f718b2e_41.first.mode .yes, interpret check_50e39f718b2e_41.second.mode .yes) ↔
      (a.applies check_50e39f718b2e_41.first = .yes ∧ a.occurrence check_50e39f718b2e_41.first = .yes) ∧
      (b.applies check_50e39f718b2e_41.second = .yes ∧ b.occurrence check_50e39f718b2e_41.second = .yes) :=
  review_iff check_50e39f718b2e_41 a b
example : tests check_50e39f718b2e_41 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第九条（节选）　从事道路运输经营的车辆，经营者应当向车籍所在地的交通运输主管部门办理道路运输证；从事班车客运的，应当办理客运标志牌。
同句分段核对义务与义务
-/
def check_3e211e1dfab8_9 : Rule :=
  ⟨⟨"从事道路运输经营的车辆，经营者", .duty, "向车籍所在地的交通运输主管部门办理道路运输证"⟩, ⟨"从事班车客运的，", .duty, "办理客运标志牌"⟩⟩
theorem rule_3e211e1dfab8_9 (a b : Evidence) :
    review check_3e211e1dfab8_9 a b =
      (interpret check_3e211e1dfab8_9.first.mode .yes, interpret check_3e211e1dfab8_9.second.mode .yes) ↔
      (a.applies check_3e211e1dfab8_9.first = .yes ∧ a.occurrence check_3e211e1dfab8_9.first = .yes) ∧
      (b.applies check_3e211e1dfab8_9.second = .yes ∧ b.occurrence check_3e211e1dfab8_9.second = .yes) :=
  review_iff check_3e211e1dfab8_9 a b
example : tests check_3e211e1dfab8_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第十八条（节选）　包车客运应当按照约定的时间、起始地、目的地和线路运行，不得招揽包车合同以外的旅客乘车。
同句分段核对义务与禁止
-/
def check_3e211e1dfab8_18 : Rule :=
  ⟨⟨"包车客运", .duty, "按照约定的时间、起始地、目的地和线路运行"⟩, ⟨"", .ban, "招揽包车合同以外的旅客乘车"⟩⟩
theorem rule_3e211e1dfab8_18 (a b : Evidence) :
    review check_3e211e1dfab8_18 a b =
      (interpret check_3e211e1dfab8_18.first.mode .yes, interpret check_3e211e1dfab8_18.second.mode .yes) ↔
      (a.applies check_3e211e1dfab8_18.first = .yes ∧ a.occurrence check_3e211e1dfab8_18.first = .yes) ∧
      (b.applies check_3e211e1dfab8_18.second = .yes ∧ b.occurrence check_3e211e1dfab8_18.second = .yes) :=
  review_iff check_3e211e1dfab8_18 a b
example : tests check_3e211e1dfab8_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第十四条（节选）　邮政企业设置、撤销邮政营业场所，应当事先书面报告邮政管理部门；撤销提供邮政普遍服务的邮政营业场所，应当经设区的市邮政管理部门批准并予以公告。
同句分段核对义务与义务
-/
def check_4014c059d9c5_14 : Rule :=
  ⟨⟨"邮政企业设置、撤销邮政营业场所，", .duty, "事先书面报告邮政管理部门"⟩, ⟨"撤销提供邮政普遍服务的邮政营业场所，", .duty, "经设区的市邮政管理部门批准并予以公告"⟩⟩
theorem rule_4014c059d9c5_14 (a b : Evidence) :
    review check_4014c059d9c5_14 a b =
      (interpret check_4014c059d9c5_14.first.mode .yes, interpret check_4014c059d9c5_14.second.mode .yes) ↔
      (a.applies check_4014c059d9c5_14.first = .yes ∧ a.occurrence check_4014c059d9c5_14.first = .yes) ∧
      (b.applies check_4014c059d9c5_14.second = .yes ∧ b.occurrence check_4014c059d9c5_14.second = .yes) :=
  review_iff check_4014c059d9c5_14 a b
example : tests check_4014c059d9c5_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第十五条（节选）　邮政企业将邮政营业网点改为委托代办网点的，应当具备办理信件、印刷品、包裹的寄递以及邮政汇兑等邮政普遍服务、特殊服务业务能力，不得降低邮政普遍服务标准，并向邮政管理部门备案。
同句分段核对义务与禁止
-/
def check_4014c059d9c5_15 : Rule :=
  ⟨⟨"邮政企业将邮政营业网点改为委托代办网点的，", .duty, "具备办理信件、印刷品、包裹的寄递以及邮政汇兑等邮政普遍服务、特殊服务业务能力"⟩, ⟨"", .ban, "降低邮政普遍服务标准，并向邮政管理部门备案"⟩⟩
theorem rule_4014c059d9c5_15 (a b : Evidence) :
    review check_4014c059d9c5_15 a b =
      (interpret check_4014c059d9c5_15.first.mode .yes, interpret check_4014c059d9c5_15.second.mode .yes) ↔
      (a.applies check_4014c059d9c5_15.first = .yes ∧ a.occurrence check_4014c059d9c5_15.first = .yes) ∧
      (b.applies check_4014c059d9c5_15.second = .yes ∧ b.occurrence check_4014c059d9c5_15.second = .yes) :=
  review_iff check_4014c059d9c5_15 a b
example : tests check_4014c059d9c5_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第十七条（节选）　用户收到误投的邮件，不得开拆、隐匿、毁弃，应当在收到邮件后及时通知邮政企业取回处理。
同句分段核对禁止与义务
-/
def check_4014c059d9c5_17 : Rule :=
  ⟨⟨"用户收到误投的邮件，", .ban, "开拆、隐匿、毁弃"⟩, ⟨"", .duty, "在收到邮件后及时通知邮政企业取回处理"⟩⟩
theorem rule_4014c059d9c5_17 (a b : Evidence) :
    review check_4014c059d9c5_17 a b =
      (interpret check_4014c059d9c5_17.first.mode .yes, interpret check_4014c059d9c5_17.second.mode .yes) ↔
      (a.applies check_4014c059d9c5_17.first = .yes ∧ a.occurrence check_4014c059d9c5_17.first = .yes) ∧
      (b.applies check_4014c059d9c5_17.second = .yes ∧ b.occurrence check_4014c059d9c5_17.second = .yes) :=
  review_iff check_4014c059d9c5_17 a b
example : tests check_4014c059d9c5_17 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第二十四条（节选）　快递企业不得经营由邮政企业专营的信件寄递业务，不得寄递国家机关公文。
同句分段核对禁止与禁止
-/
def check_4014c059d9c5_24 : Rule :=
  ⟨⟨"快递企业", .ban, "经营由邮政企业专营的信件寄递业务"⟩, ⟨"", .ban, "寄递国家机关公文"⟩⟩
theorem rule_4014c059d9c5_24 (a b : Evidence) :
    review check_4014c059d9c5_24 a b =
      (interpret check_4014c059d9c5_24.first.mode .yes, interpret check_4014c059d9c5_24.second.mode .yes) ↔
      (a.applies check_4014c059d9c5_24.first = .yes ∧ a.occurrence check_4014c059d9c5_24.first = .yes) ∧
      (b.applies check_4014c059d9c5_24.second = .yes ∧ b.occurrence check_4014c059d9c5_24.second = .yes) :=
  review_iff check_4014c059d9c5_24 a b
example : tests check_4014c059d9c5_24 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第十七条（节选）　自治区人民政府应当为本行政区域内的长城点段确定保护机构；长城点段有管理利用单位的，该管理利用单位可以确定为保护机构。
同句分段核对义务与可选行为
-/
def check_0653c7d0b8f3_17 : Rule :=
  ⟨⟨"自治区人民政府", .duty, "为本行政区域内的长城点段确定保护机构"⟩, ⟨"长城点段有管理利用单位的，该管理利用单位", .option, "确定为保护机构"⟩⟩
theorem rule_0653c7d0b8f3_17 (a b : Evidence) :
    review check_0653c7d0b8f3_17 a b =
      (interpret check_0653c7d0b8f3_17.first.mode .yes, interpret check_0653c7d0b8f3_17.second.mode .yes) ↔
      (a.applies check_0653c7d0b8f3_17.first = .yes ∧ a.occurrence check_0653c7d0b8f3_17.first = .yes) ∧
      (b.applies check_0653c7d0b8f3_17.second = .yes ∧ b.occurrence check_0653c7d0b8f3_17.second = .yes) :=
  review_iff check_0653c7d0b8f3_17 a b
example : tests check_0653c7d0b8f3_17 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第十六条（节选）　县级以上人民政府不得批准在沙漠边缘地带和林地、草原开垦耕地；已经开垦的，应当纳入防沙治沙规划。
同句分段核对禁止与义务
-/
def check_e821804081ee_16 : Rule :=
  ⟨⟨"县级以上人民政府", .ban, "批准在沙漠边缘地带和林地、草原开垦耕地"⟩, ⟨"已经开垦的，", .duty, "纳入防沙治沙规划"⟩⟩
theorem rule_e821804081ee_16 (a b : Evidence) :
    review check_e821804081ee_16 a b =
      (interpret check_e821804081ee_16.first.mode .yes, interpret check_e821804081ee_16.second.mode .yes) ↔
      (a.applies check_e821804081ee_16.first = .yes ∧ a.occurrence check_e821804081ee_16.first = .yes) ∧
      (b.applies check_e821804081ee_16.second = .yes ∧ b.occurrence check_e821804081ee_16.second = .yes) :=
  review_iff check_e821804081ee_16 a b
example : tests check_e821804081ee_16 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第三十条（节选）　农村集体经济组织及其成员对已经沙化的土地进行集中治理投入的资金和劳力，可以折算为治理项目的股份、资本金，也可以采取其他形式给予补偿。
同句分段核对可选行为与可选行为
-/
def check_e821804081ee_30 : Rule :=
  ⟨⟨"农村集体经济组织及其成员对已经沙化的土地进行集中治理投入的资金和劳力，", .option, "折算为治理项目的股份、资本金"⟩, ⟨"也", .option, "采取其他形式给予补偿"⟩⟩
theorem rule_e821804081ee_30 (a b : Evidence) :
    review check_e821804081ee_30 a b =
      (interpret check_e821804081ee_30.first.mode .yes, interpret check_e821804081ee_30.second.mode .yes) ↔
      (a.applies check_e821804081ee_30.first = .yes ∧ a.occurrence check_e821804081ee_30.first = .yes) ∧
      (b.applies check_e821804081ee_30.second = .yes ∧ b.occurrence check_e821804081ee_30.second = .yes) :=
  review_iff check_e821804081ee_30 a b
example : tests check_e821804081ee_30 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第十条（节选）　各级人民政府、各部门、各单位的支出必须以批准的预算为依据，未列入预算的不得支出。
同句分段核对义务与禁止
-/
def check_8df3b1e7bbc7_10 : Rule :=
  ⟨⟨"各级人民政府、各部门、各单位的支出", .duty, "以批准的预算为依据"⟩, ⟨"未列入预算的", .ban, "支出"⟩⟩
theorem rule_8df3b1e7bbc7_10 (a b : Evidence) :
    review check_8df3b1e7bbc7_10 a b =
      (interpret check_8df3b1e7bbc7_10.first.mode .yes, interpret check_8df3b1e7bbc7_10.second.mode .yes) ↔
      (a.applies check_8df3b1e7bbc7_10.first = .yes ∧ a.occurrence check_8df3b1e7bbc7_10.first = .yes) ∧
      (b.applies check_8df3b1e7bbc7_10.second = .yes ∧ b.occurrence check_8df3b1e7bbc7_10.second = .yes) :=
  review_iff check_8df3b1e7bbc7_10 a b
example : tests check_8df3b1e7bbc7_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第二十条（节选）　县级以上各级人民代表大会常务委员会应当加强对预算执行的监督，各级人民政府及各部门、各单位应当接受监督。
同句分段核对义务与义务
-/
def check_8df3b1e7bbc7_20 : Rule :=
  ⟨⟨"县级以上各级人民代表大会常务委员会", .duty, "加强对预算执行的监督"⟩, ⟨"各级人民政府及各部门、各单位", .duty, "接受监督"⟩⟩
theorem rule_8df3b1e7bbc7_20 (a b : Evidence) :
    review check_8df3b1e7bbc7_20 a b =
      (interpret check_8df3b1e7bbc7_20.first.mode .yes, interpret check_8df3b1e7bbc7_20.second.mode .yes) ↔
      (a.applies check_8df3b1e7bbc7_20.first = .yes ∧ a.occurrence check_8df3b1e7bbc7_20.first = .yes) ∧
      (b.applies check_8df3b1e7bbc7_20.second = .yes ∧ b.occurrence check_8df3b1e7bbc7_20.second = .yes) :=
  review_iff check_8df3b1e7bbc7_20 a b
example : tests check_8df3b1e7bbc7_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第四十一条（节选）　县级以上各级人民代表大会常务委员会应当听取和审议本级人民政府关于审计查出问题整改情况的报告，可以对审计查出的突出问题整改情况进行专题询问。
同句分段核对义务与可选行为
-/
def check_8df3b1e7bbc7_41 : Rule :=
  ⟨⟨"县级以上各级人民代表大会常务委员会", .duty, "听取和审议本级人民政府关于审计查出问题整改情况的报告"⟩, ⟨"", .option, "对审计查出的突出问题整改情况进行专题询问"⟩⟩
theorem rule_8df3b1e7bbc7_41 (a b : Evidence) :
    review check_8df3b1e7bbc7_41 a b =
      (interpret check_8df3b1e7bbc7_41.first.mode .yes, interpret check_8df3b1e7bbc7_41.second.mode .yes) ↔
      (a.applies check_8df3b1e7bbc7_41.first = .yes ∧ a.occurrence check_8df3b1e7bbc7_41.first = .yes) ∧
      (b.applies check_8df3b1e7bbc7_41.second = .yes ∧ b.occurrence check_8df3b1e7bbc7_41.second = .yes) :=
  review_iff check_8df3b1e7bbc7_41 a b
example : tests check_8df3b1e7bbc7_41 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
