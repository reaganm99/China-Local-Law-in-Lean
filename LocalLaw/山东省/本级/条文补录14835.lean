import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第七条（节选）　任何单位和个人有权对破坏南水北调工程、污染水质等违法行为进行检举，有关部门和机构收到检举后应当及时调查处理。
同句分段核对权利与义务
-/
def check_fc34e37477a7_7 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对破坏南水北调工程、污染水质等违法行为进行检举"⟩, ⟨"有关部门和机构收到检举后", .duty, "及时调查处理"⟩⟩
theorem rule_fc34e37477a7_7 (a b : Evidence) :
    review check_fc34e37477a7_7 a b =
      (interpret check_fc34e37477a7_7.first.mode .yes, interpret check_fc34e37477a7_7.second.mode .yes) ↔
      (a.applies check_fc34e37477a7_7.first = .yes ∧ a.occurrence check_fc34e37477a7_7.first = .yes) ∧
      (b.applies check_fc34e37477a7_7.second = .yes ∧ b.occurrence check_fc34e37477a7_7.second = .yes) :=
  review_iff check_fc34e37477a7_7 a b
example : tests check_fc34e37477a7_7 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第二十一条（节选）　基本农田保护区划定前已建的非农业建筑设施不得重建、扩建，并应当按照土地利用总体规划要求逐步迁出。
同句分段核对禁止与义务
-/
def check_8b9c7bb76098_21 : Rule :=
  ⟨⟨"基本农田保护区划定前已建的非农业建筑设施", .ban, "重建、扩建"⟩, ⟨"并", .duty, "按照土地利用总体规划要求逐步迁出"⟩⟩
theorem rule_8b9c7bb76098_21 (a b : Evidence) :
    review check_8b9c7bb76098_21 a b =
      (interpret check_8b9c7bb76098_21.first.mode .yes, interpret check_8b9c7bb76098_21.second.mode .yes) ↔
      (a.applies check_8b9c7bb76098_21.first = .yes ∧ a.occurrence check_8b9c7bb76098_21.first = .yes) ∧
      (b.applies check_8b9c7bb76098_21.second = .yes ∧ b.occurrence check_8b9c7bb76098_21.second = .yes) :=
  review_iff check_8b9c7bb76098_21 a b
example : tests check_8b9c7bb76098_21 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第二十二条（节选）　当事人可以向调解组织或者有关人员申请调解，调解组织和有关人员也可以主动调解。
同句分段核对可选行为与可选行为
-/
def check_9c7edd3960be_22 : Rule :=
  ⟨⟨"当事人", .option, "向调解组织或者有关人员申请调解"⟩, ⟨"调解组织和有关人员也", .option, "主动调解"⟩⟩
theorem rule_9c7edd3960be_22 (a b : Evidence) :
    review check_9c7edd3960be_22 a b =
      (interpret check_9c7edd3960be_22.first.mode .yes, interpret check_9c7edd3960be_22.second.mode .yes) ↔
      (a.applies check_9c7edd3960be_22.first = .yes ∧ a.occurrence check_9c7edd3960be_22.first = .yes) ∧
      (b.applies check_9c7edd3960be_22.second = .yes ∧ b.occurrence check_9c7edd3960be_22.second = .yes) :=
  review_iff check_9c7edd3960be_22 a b
example : tests check_9c7edd3960be_22 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第九条（节选）　从事招标代理业务的机构，应当取得相应的招标代理资格，并应当在核准的范围内依法从事招标代理业务。
同句分段核对义务与义务
-/
def check_6abcebca8cd5_9 : Rule :=
  ⟨⟨"从事招标代理业务的机构，", .duty, "取得相应的招标代理资格"⟩, ⟨"并", .duty, "在核准的范围内依法从事招标代理业务"⟩⟩
theorem rule_6abcebca8cd5_9 (a b : Evidence) :
    review check_6abcebca8cd5_9 a b =
      (interpret check_6abcebca8cd5_9.first.mode .yes, interpret check_6abcebca8cd5_9.second.mode .yes) ↔
      (a.applies check_6abcebca8cd5_9.first = .yes ∧ a.occurrence check_6abcebca8cd5_9.first = .yes) ∧
      (b.applies check_6abcebca8cd5_9.second = .yes ∧ b.occurrence check_6abcebca8cd5_9.second = .yes) :=
  review_iff check_6abcebca8cd5_9 a b
example : tests check_6abcebca8cd5_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第十五条（节选）　任何单位和个人不得非法以行业、地区的准入条件或者其他不合理条件限制、排斥潜在投标人，不得对潜在投标人实行歧视待遇。
同句分段核对禁止与禁止
-/
def check_6abcebca8cd5_15 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "非法以行业、地区的准入条件或者其他不合理条件限制、排斥潜在投标人"⟩, ⟨"", .ban, "对潜在投标人实行歧视待遇"⟩⟩
theorem rule_6abcebca8cd5_15 (a b : Evidence) :
    review check_6abcebca8cd5_15 a b =
      (interpret check_6abcebca8cd5_15.first.mode .yes, interpret check_6abcebca8cd5_15.second.mode .yes) ↔
      (a.applies check_6abcebca8cd5_15.first = .yes ∧ a.occurrence check_6abcebca8cd5_15.first = .yes) ∧
      (b.applies check_6abcebca8cd5_15.second = .yes ∧ b.occurrence check_6abcebca8cd5_15.second = .yes) :=
  review_iff check_6abcebca8cd5_15 a b
example : tests check_6abcebca8cd5_15 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三十四条（节选）　评标委员会要求投标人对投标文件中含义不明确的内容作出必要的澄清或者说明时，投标人应当如实澄清或者说明；投标人拒绝澄清、说明或者在澄清、说明时弄虚作假的，评标委员会可以否决其投标。
同句分段核对义务与可选行为
-/
def check_6abcebca8cd5_34 : Rule :=
  ⟨⟨"评标委员会要求投标人对投标文件中含义不明确的内容作出必要的澄清或者说明时，投标人", .duty, "如实澄清或者说明"⟩, ⟨"投标人拒绝澄清、说明或者在澄清、说明时弄虚作假的，评标委员会", .option, "否决其投标"⟩⟩
theorem rule_6abcebca8cd5_34 (a b : Evidence) :
    review check_6abcebca8cd5_34 a b =
      (interpret check_6abcebca8cd5_34.first.mode .yes, interpret check_6abcebca8cd5_34.second.mode .yes) ↔
      (a.applies check_6abcebca8cd5_34.first = .yes ∧ a.occurrence check_6abcebca8cd5_34.first = .yes) ∧
      (b.applies check_6abcebca8cd5_34.second = .yes ∧ b.occurrence check_6abcebca8cd5_34.second = .yes) :=
  review_iff check_6abcebca8cd5_34 a b
example : tests check_6abcebca8cd5_34 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第四十三条（节选）　有关行政监督部门对招标投标活动实施监督或者查处招标投标违法行为时，可以询问有关当事人和其他相关人员，并有权查阅、复制与招标投标活动有关的文件、资料。
同句分段核对可选行为与权利
-/
def check_6abcebca8cd5_43 : Rule :=
  ⟨⟨"有关行政监督部门对招标投标活动实施监督或者查处招标投标违法行为时，", .option, "询问有关当事人和其他相关人员"⟩, ⟨"并", .right, "查阅、复制与招标投标活动有关的文件、资料"⟩⟩
theorem rule_6abcebca8cd5_43 (a b : Evidence) :
    review check_6abcebca8cd5_43 a b =
      (interpret check_6abcebca8cd5_43.first.mode .yes, interpret check_6abcebca8cd5_43.second.mode .yes) ↔
      (a.applies check_6abcebca8cd5_43.first = .yes ∧ a.occurrence check_6abcebca8cd5_43.first = .yes) ∧
      (b.applies check_6abcebca8cd5_43.second = .yes ∧ b.occurrence check_6abcebca8cd5_43.second = .yes) :=
  review_iff check_6abcebca8cd5_43 a b
example : tests check_6abcebca8cd5_43 =
    [.chosen, .notExercised, .unused, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .chosen] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第四十五条（节选）　有关行政监督部门应当将监督过程中发现的问题及时通知项目审批部门，项目审批部门根据情况可以对全部或者部分使用国有资金的项目，依法暂停项目执行或者暂停资金拨付。
同句分段核对义务与可选行为
-/
def check_6abcebca8cd5_45 : Rule :=
  ⟨⟨"有关行政监督部门", .duty, "将监督过程中发现的问题及时通知项目审批部门"⟩, ⟨"项目审批部门根据情况", .option, "对全部或者部分使用国有资金的项目，依法暂停项目执行或者暂停资金拨付"⟩⟩
theorem rule_6abcebca8cd5_45 (a b : Evidence) :
    review check_6abcebca8cd5_45 a b =
      (interpret check_6abcebca8cd5_45.first.mode .yes, interpret check_6abcebca8cd5_45.second.mode .yes) ↔
      (a.applies check_6abcebca8cd5_45.first = .yes ∧ a.occurrence check_6abcebca8cd5_45.first = .yes) ∧
      (b.applies check_6abcebca8cd5_45.second = .yes ∧ b.occurrence check_6abcebca8cd5_45.second = .yes) :=
  review_iff check_6abcebca8cd5_45 a b
example : tests check_6abcebca8cd5_45 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第四十六条（节选）　有关行政监督部门在实施监督过程中，不得违法增加招标投标程序和审批事项，不得违法向招标人、投标人、招标代理机构等招标投标活动当事人收取任何费用。
同句分段核对禁止与禁止
-/
def check_6abcebca8cd5_46 : Rule :=
  ⟨⟨"有关行政监督部门在实施监督过程中，", .ban, "违法增加招标投标程序和审批事项"⟩, ⟨"", .ban, "违法向招标人、投标人、招标代理机构等招标投标活动当事人收取任何费用"⟩⟩
theorem rule_6abcebca8cd5_46 (a b : Evidence) :
    review check_6abcebca8cd5_46 a b =
      (interpret check_6abcebca8cd5_46.first.mode .yes, interpret check_6abcebca8cd5_46.second.mode .yes) ↔
      (a.applies check_6abcebca8cd5_46.first = .yes ∧ a.occurrence check_6abcebca8cd5_46.first = .yes) ∧
      (b.applies check_6abcebca8cd5_46.second = .yes ∧ b.occurrence check_6abcebca8cd5_46.second = .yes) :=
  review_iff check_6abcebca8cd5_46 a b
example : tests check_6abcebca8cd5_46 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二十三条（节选）　港口建设项目完工后，应当按规定进行试运行；试运行前，项目法人应当向港口所在地的交通港口管理部门办理备案手续。
同句分段核对义务与义务
-/
def check_4d5da570eeed_23 : Rule :=
  ⟨⟨"港口建设项目完工后，", .duty, "按规定进行试运行"⟩, ⟨"试运行前，项目法人", .duty, "向港口所在地的交通港口管理部门办理备案手续"⟩⟩
theorem rule_4d5da570eeed_23 (a b : Evidence) :
    review check_4d5da570eeed_23 a b =
      (interpret check_4d5da570eeed_23.first.mode .yes, interpret check_4d5da570eeed_23.second.mode .yes) ↔
      (a.applies check_4d5da570eeed_23.first = .yes ∧ a.occurrence check_4d5da570eeed_23.first = .yes) ∧
      (b.applies check_4d5da570eeed_23.second = .yes ∧ b.occurrence check_4d5da570eeed_23.second = .yes) :=
  review_iff check_4d5da570eeed_23 a b
example : tests check_4d5da570eeed_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第十七条（节选）　邮政企业应当在营业场所的明显部位公布营业时间、业务范围和国家规定的资费标准、经营资格批准文件以及邮政服务监督电话；邮筒、信箱应当标明开取的频次和时间。
同句分段核对义务与义务
-/
def check_e6384622f691_17 : Rule :=
  ⟨⟨"邮政企业", .duty, "在营业场所的明显部位公布营业时间、业务范围和国家规定的资费标准、经营资格批准文件以及邮政服务监督电话"⟩, ⟨"邮筒、信箱", .duty, "标明开取的频次和时间"⟩⟩
theorem rule_e6384622f691_17 (a b : Evidence) :
    review check_e6384622f691_17 a b =
      (interpret check_e6384622f691_17.first.mode .yes, interpret check_e6384622f691_17.second.mode .yes) ↔
      (a.applies check_e6384622f691_17.first = .yes ∧ a.occurrence check_e6384622f691_17.first = .yes) ∧
      (b.applies check_e6384622f691_17.second = .yes ∧ b.occurrence check_e6384622f691_17.second = .yes) :=
  review_iff check_e6384622f691_17 a b
example : tests check_e6384622f691_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第二十三条（节选）　用户交寄的信函、明信片，应当正确书写邮政编码，使用的信封和明信片应当符合国家标准或者通信行业标准。
同句分段核对义务与义务
-/
def check_e6384622f691_23 : Rule :=
  ⟨⟨"用户交寄的信函、明信片，", .duty, "正确书写邮政编码"⟩, ⟨"使用的信封和明信片", .duty, "符合国家标准或者通信行业标准"⟩⟩
theorem rule_e6384622f691_23 (a b : Evidence) :
    review check_e6384622f691_23 a b =
      (interpret check_e6384622f691_23.first.mode .yes, interpret check_e6384622f691_23.second.mode .yes) ↔
      (a.applies check_e6384622f691_23.first = .yes ∧ a.occurrence check_e6384622f691_23.first = .yes) ∧
      (b.applies check_e6384622f691_23.second = .yes ∧ b.occurrence check_e6384622f691_23.second = .yes) :=
  review_iff check_e6384622f691_23 a b
example : tests check_e6384622f691_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
