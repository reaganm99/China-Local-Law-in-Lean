import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第十五条（节选）　行政机关制定的规定，不得限制其他地区的个人或者企业到本地区从事生产经营和提供服务，不得限制其他地区的商品进入本地区市场。
同句分段核对禁止与禁止
-/
def check_f9422a839238_15 : Rule :=
  ⟨⟨"行政机关制定的规定，", .ban, "限制其他地区的个人或者企业到本地区从事生产经营和提供服务"⟩, ⟨"", .ban, "限制其他地区的商品进入本地区市场"⟩⟩
theorem rule_f9422a839238_15 (a b : Evidence) :
    review check_f9422a839238_15 a b =
      (interpret check_f9422a839238_15.first.mode .yes, interpret check_f9422a839238_15.second.mode .yes) ↔
      (a.applies check_f9422a839238_15.first = .yes ∧ a.occurrence check_f9422a839238_15.first = .yes) ∧
      (b.applies check_f9422a839238_15.second = .yes ∧ b.occurrence check_f9422a839238_15.second = .yes) :=
  review_iff check_f9422a839238_15 a b
example : tests check_f9422a839238_15 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第三十九条（节选）　市价格行政管理部门、财政部门应当编制行政事业性收费项目目录，并向社会公布；行政事业性收费项目或者征收标准发生变化的，应当及时公布。
同句分段核对义务与义务
-/
def check_f9422a839238_39 : Rule :=
  ⟨⟨"市价格行政管理部门、财政部门", .duty, "编制行政事业性收费项目目录，并向社会公布"⟩, ⟨"行政事业性收费项目或者征收标准发生变化的，", .duty, "及时公布"⟩⟩
theorem rule_f9422a839238_39 (a b : Evidence) :
    review check_f9422a839238_39 a b =
      (interpret check_f9422a839238_39.first.mode .yes, interpret check_f9422a839238_39.second.mode .yes) ↔
      (a.applies check_f9422a839238_39.first = .yes ∧ a.occurrence check_f9422a839238_39.first = .yes) ∧
      (b.applies check_f9422a839238_39.second = .yes ∧ b.occurrence check_f9422a839238_39.second = .yes) :=
  review_iff check_f9422a839238_39 a b
example : tests check_f9422a839238_39 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第十条（节选）　常务委员会向市人民代表大会提出的法规案或者主任会议向常务委员会提出的法规案，经主任会议决定，可以由有关专门委员会或者常务委员会工作机构起草，也可以委托其他机关或者大专院校、科研机构、学术团体以及专家、学者起草。
同句分段核对可选行为与可选行为
-/
def check_3147a4f1ca12_10 : Rule :=
  ⟨⟨"常务委员会向市人民代表大会提出的法规案或者主任会议向常务委员会提出的法规案，经主任会议决定，", .option, "由有关专门委员会或者常务委员会工作机构起草"⟩, ⟨"也", .option, "委托其他机关或者大专院校、科研机构、学术团体以及专家、学者起草"⟩⟩
theorem rule_3147a4f1ca12_10 (a b : Evidence) :
    review check_3147a4f1ca12_10 a b =
      (interpret check_3147a4f1ca12_10.first.mode .yes, interpret check_3147a4f1ca12_10.second.mode .yes) ↔
      (a.applies check_3147a4f1ca12_10.first = .yes ∧ a.occurrence check_3147a4f1ca12_10.first = .yes) ∧
      (b.applies check_3147a4f1ca12_10.second = .yes ∧ b.occurrence check_3147a4f1ca12_10.second = .yes) :=
  review_iff check_3147a4f1ca12_10 a b
example : tests check_3147a4f1ca12_10 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第八条（节选）　城市总体规划和公共汽车电车客运发展规划确定的公共汽车电车客运服务设施用地，市城乡规划主管部门应当按照规划预留，任何单位和个人不得侵占或者改变其使用性质。
同句分段核对义务与禁止
-/
def check_abe2e8cb0423_8 : Rule :=
  ⟨⟨"城市总体规划和公共汽车电车客运发展规划确定的公共汽车电车客运服务设施用地，市城乡规划主管部门", .duty, "按照规划预留"⟩, ⟨"任何单位和个人", .ban, "侵占或者改变其使用性质"⟩⟩
theorem rule_abe2e8cb0423_8 (a b : Evidence) :
    review check_abe2e8cb0423_8 a b =
      (interpret check_abe2e8cb0423_8.first.mode .yes, interpret check_abe2e8cb0423_8.second.mode .yes) ↔
      (a.applies check_abe2e8cb0423_8.first = .yes ∧ a.occurrence check_abe2e8cb0423_8.first = .yes) ∧
      (b.applies check_abe2e8cb0423_8.second = .yes ∧ b.occurrence check_abe2e8cb0423_8.second = .yes) :=
  review_iff check_abe2e8cb0423_8 a b
example : tests check_abe2e8cb0423_8 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第十一条（节选）　需从事客运服务或者车辆租赁服务的企业或者个体工商户应当向客运管理机构提出申请，并且提供有关的证明文件和资料，客运管理机构应当在7日内根据本市出租汽车发展计划和申请人的条件作出审核决定。
同句分段核对义务与义务
-/
def check_0f9b0e745a36_11 : Rule :=
  ⟨⟨"需从事客运服务或者车辆租赁服务的企业或者个体工商户", .duty, "向客运管理机构提出申请，并且提供有关的证明文件和资料"⟩, ⟨"客运管理机构", .duty, "在7日内根据本市出租汽车发展计划和申请人的条件作出审核决定"⟩⟩
theorem rule_0f9b0e745a36_11 (a b : Evidence) :
    review check_0f9b0e745a36_11 a b =
      (interpret check_0f9b0e745a36_11.first.mode .yes, interpret check_0f9b0e745a36_11.second.mode .yes) ↔
      (a.applies check_0f9b0e745a36_11.first = .yes ∧ a.occurrence check_0f9b0e745a36_11.first = .yes) ∧
      (b.applies check_0f9b0e745a36_11.second = .yes ∧ b.occurrence check_0f9b0e745a36_11.second = .yes) :=
  review_iff check_0f9b0e745a36_11 a b
example : tests check_0f9b0e745a36_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二十五条（节选）　出租汽车驾驶员发现乘客遗失物品应当及时归还；无法归还的，应当及时上交经营者或者客运管理机构。
同句分段核对义务与义务
-/
def check_0f9b0e745a36_25 : Rule :=
  ⟨⟨"出租汽车驾驶员发现乘客遗失物品", .duty, "及时归还"⟩, ⟨"无法归还的，", .duty, "及时上交经营者或者客运管理机构"⟩⟩
theorem rule_0f9b0e745a36_25 (a b : Evidence) :
    review check_0f9b0e745a36_25 a b =
      (interpret check_0f9b0e745a36_25.first.mode .yes, interpret check_0f9b0e745a36_25.second.mode .yes) ↔
      (a.applies check_0f9b0e745a36_25.first = .yes ∧ a.occurrence check_0f9b0e745a36_25.first = .yes) ∧
      (b.applies check_0f9b0e745a36_25.second = .yes ∧ b.occurrence check_0f9b0e745a36_25.second = .yes) :=
  review_iff check_0f9b0e745a36_25 a b
example : tests check_0f9b0e745a36_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第十二条（节选）　城市内河、湖泊等水体岸边应当进行绿化，重点地段应当逐步建成河滨公园、湖滨公园。
同句分段核对义务与义务
-/
def check_a6ecceefda9d_12 : Rule :=
  ⟨⟨"城市内河、湖泊等水体岸边", .duty, "进行绿化"⟩, ⟨"重点地段", .duty, "逐步建成河滨公园、湖滨公园"⟩⟩
theorem rule_a6ecceefda9d_12 (a b : Evidence) :
    review check_a6ecceefda9d_12 a b =
      (interpret check_a6ecceefda9d_12.first.mode .yes, interpret check_a6ecceefda9d_12.second.mode .yes) ↔
      (a.applies check_a6ecceefda9d_12.first = .yes ∧ a.occurrence check_a6ecceefda9d_12.first = .yes) ∧
      (b.applies check_a6ecceefda9d_12.second = .yes ∧ b.occurrence check_a6ecceefda9d_12.second = .yes) :=
  review_iff check_a6ecceefda9d_12 a b
example : tests check_a6ecceefda9d_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第三十七条（节选）　百年以上的大树和稀有、名贵树种以及具有历史价值和纪念意义的树木为古树名木，必须重点保护，不得损害、砍伐或者随意修剪。
同句分段核对义务与禁止
-/
def check_a6ecceefda9d_37 : Rule :=
  ⟨⟨"百年以上的大树和稀有、名贵树种以及具有历史价值和纪念意义的树木为古树名木，", .duty, "重点保护"⟩, ⟨"", .ban, "损害、砍伐或者随意修剪"⟩⟩
theorem rule_a6ecceefda9d_37 (a b : Evidence) :
    review check_a6ecceefda9d_37 a b =
      (interpret check_a6ecceefda9d_37.first.mode .yes, interpret check_a6ecceefda9d_37.second.mode .yes) ↔
      (a.applies check_a6ecceefda9d_37.first = .yes ∧ a.occurrence check_a6ecceefda9d_37.first = .yes) ∧
      (b.applies check_a6ecceefda9d_37.second = .yes ∧ b.occurrence check_a6ecceefda9d_37.second = .yes) :=
  review_iff check_a6ecceefda9d_37 a b
example : tests check_a6ecceefda9d_37 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第八条（节选）　市政工程设施的建设资金可以由政府投资，也可以采取贷款和其他方式筹措。
同句分段核对可选行为与可选行为
-/
def check_626236e74fa5_8 : Rule :=
  ⟨⟨"市政工程设施的建设资金", .option, "由政府投资"⟩, ⟨"也", .option, "采取贷款和其他方式筹措"⟩⟩
theorem rule_626236e74fa5_8 (a b : Evidence) :
    review check_626236e74fa5_8 a b =
      (interpret check_626236e74fa5_8.first.mode .yes, interpret check_626236e74fa5_8.second.mode .yes) ↔
      (a.applies check_626236e74fa5_8.first = .yes ∧ a.occurrence check_626236e74fa5_8.first = .yes) ∧
      (b.applies check_626236e74fa5_8.second = .yes ∧ b.occurrence check_626236e74fa5_8.second = .yes) :=
  review_iff check_626236e74fa5_8 a b
example : tests check_626236e74fa5_8 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第十四条（节选）　利用市政工程设施从事广告等经营活动，应当经产权单位同意，并依法办理相关手续，其活动不得影响市政工程设施的结构、安全和正常使用。
同句分段核对义务与禁止
-/
def check_626236e74fa5_14 : Rule :=
  ⟨⟨"利用市政工程设施从事广告等经营活动，", .duty, "经产权单位同意，并依法办理相关手续"⟩, ⟨"其活动", .ban, "影响市政工程设施的结构、安全和正常使用"⟩⟩
theorem rule_626236e74fa5_14 (a b : Evidence) :
    review check_626236e74fa5_14 a b =
      (interpret check_626236e74fa5_14.first.mode .yes, interpret check_626236e74fa5_14.second.mode .yes) ↔
      (a.applies check_626236e74fa5_14.first = .yes ∧ a.occurrence check_626236e74fa5_14.first = .yes) ∧
      (b.applies check_626236e74fa5_14.second = .yes ∧ b.occurrence check_626236e74fa5_14.second = .yes) :=
  review_iff check_626236e74fa5_14 a b
example : tests check_626236e74fa5_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二十五条（节选）　修复挖掘市政行政管理部门管理的道路路面，由市政行政管理部门通知专业单位施工，主干道应当在7日内完成，其他道路应当在15日内完成。
同句分段核对义务与义务
-/
def check_626236e74fa5_25 : Rule :=
  ⟨⟨"修复挖掘市政行政管理部门管理的道路路面，由市政行政管理部门通知专业单位施工，主干道", .duty, "在7日内完成"⟩, ⟨"其他道路", .duty, "在15日内完成"⟩⟩
theorem rule_626236e74fa5_25 (a b : Evidence) :
    review check_626236e74fa5_25 a b =
      (interpret check_626236e74fa5_25.first.mode .yes, interpret check_626236e74fa5_25.second.mode .yes) ↔
      (a.applies check_626236e74fa5_25.first = .yes ∧ a.occurrence check_626236e74fa5_25.first = .yes) ∧
      (b.applies check_626236e74fa5_25.second = .yes ∧ b.occurrence check_626236e74fa5_25.second = .yes) :=
  review_iff check_626236e74fa5_25 a b
example : tests check_626236e74fa5_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第三十条（节选）　新建、改建、扩建城市排水设施，应当持建设工程规划许可证和有关设计文件向市政行政管理部门提出申请，市政行政管理部门应当在收到申请之日起7个工作日内作出批准或者不批准的书面答复。
同句分段核对义务与义务
-/
def check_626236e74fa5_30 : Rule :=
  ⟨⟨"新建、改建、扩建城市排水设施，", .duty, "持建设工程规划许可证和有关设计文件向市政行政管理部门提出申请"⟩, ⟨"市政行政管理部门", .duty, "在收到申请之日起7个工作日内作出批准或者不批准的书面答复"⟩⟩
theorem rule_626236e74fa5_30 (a b : Evidence) :
    review check_626236e74fa5_30 a b =
      (interpret check_626236e74fa5_30.first.mode .yes, interpret check_626236e74fa5_30.second.mode .yes) ↔
      (a.applies check_626236e74fa5_30.first = .yes ∧ a.occurrence check_626236e74fa5_30.first = .yes) ∧
      (b.applies check_626236e74fa5_30.second = .yes ∧ b.occurrence check_626236e74fa5_30.second = .yes) :=
  review_iff check_626236e74fa5_30 a b
example : tests check_626236e74fa5_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第三十六条（节选）　确需拆除、迁移、改动城市照明设施的，应当向市政行政管理部门提出申请，市政行政管理部门应当在收到申请之日起7个工作日内作出批准或者不批准的书面答复。
同句分段核对义务与义务
-/
def check_626236e74fa5_36 : Rule :=
  ⟨⟨"确需拆除、迁移、改动城市照明设施的，", .duty, "向市政行政管理部门提出申请"⟩, ⟨"市政行政管理部门", .duty, "在收到申请之日起7个工作日内作出批准或者不批准的书面答复"⟩⟩
theorem rule_626236e74fa5_36 (a b : Evidence) :
    review check_626236e74fa5_36 a b =
      (interpret check_626236e74fa5_36.first.mode .yes, interpret check_626236e74fa5_36.second.mode .yes) ↔
      (a.applies check_626236e74fa5_36.first = .yes ∧ a.occurrence check_626236e74fa5_36.first = .yes) ∧
      (b.applies check_626236e74fa5_36.second = .yes ∧ b.occurrence check_626236e74fa5_36.second = .yes) :=
  review_iff check_626236e74fa5_36 a b
example : tests check_626236e74fa5_36 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第十五条（节选）　任何单位和个人不得擅自采伐森林公园内的林木；确需进行抚育或者更新性质采伐的，应当按照审批权限报林业行政主管部门批准。
同句分段核对禁止与义务
-/
def check_edc15a268f3c_15 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "擅自采伐森林公园内的林木"⟩, ⟨"确需进行抚育或者更新性质采伐的，", .duty, "按照审批权限报林业行政主管部门批准"⟩⟩
theorem rule_edc15a268f3c_15 (a b : Evidence) :
    review check_edc15a268f3c_15 a b =
      (interpret check_edc15a268f3c_15.first.mode .yes, interpret check_edc15a268f3c_15.second.mode .yes) ↔
      (a.applies check_edc15a268f3c_15.first = .yes ∧ a.occurrence check_edc15a268f3c_15.first = .yes) ∧
      (b.applies check_edc15a268f3c_15.second = .yes ∧ b.occurrence check_edc15a268f3c_15.second = .yes) :=
  review_iff check_edc15a268f3c_15 a b
example : tests check_edc15a268f3c_15 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第二十五条（节选）　农村公益性墓地不得用于经营，不得向村民以外的人员提供墓穴用地。
同句分段核对禁止与禁止
-/
def check_0929beb286f5_25 : Rule :=
  ⟨⟨"农村公益性墓地", .ban, "用于经营"⟩, ⟨"", .ban, "向村民以外的人员提供墓穴用地"⟩⟩
theorem rule_0929beb286f5_25 (a b : Evidence) :
    review check_0929beb286f5_25 a b =
      (interpret check_0929beb286f5_25.first.mode .yes, interpret check_0929beb286f5_25.second.mode .yes) ↔
      (a.applies check_0929beb286f5_25.first = .yes ∧ a.occurrence check_0929beb286f5_25.first = .yes) ∧
      (b.applies check_0929beb286f5_25.second = .yes ∧ b.occurrence check_0929beb286f5_25.second = .yes) :=
  review_iff check_0929beb286f5_25 a b
example : tests check_0929beb286f5_25 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二十四条（节选）　在高新区工作的外籍人员，可以申办两年有效的外国人居留证和一年多次往返出入境签证；短期来华不能按期离境的，可以申请签证延期。
同句分段核对可选行为与可选行为
-/
def check_047e107cf487_24 : Rule :=
  ⟨⟨"在高新区工作的外籍人员，", .option, "申办两年有效的外国人居留证和一年多次往返出入境签证"⟩, ⟨"短期来华不能按期离境的，", .option, "申请签证延期"⟩⟩
theorem rule_047e107cf487_24 (a b : Evidence) :
    review check_047e107cf487_24 a b =
      (interpret check_047e107cf487_24.first.mode .yes, interpret check_047e107cf487_24.second.mode .yes) ↔
      (a.applies check_047e107cf487_24.first = .yes ∧ a.occurrence check_047e107cf487_24.first = .yes) ∧
      (b.applies check_047e107cf487_24.second = .yes ∧ b.occurrence check_047e107cf487_24.second = .yes) :=
  review_iff check_047e107cf487_24 a b
example : tests check_047e107cf487_24 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
