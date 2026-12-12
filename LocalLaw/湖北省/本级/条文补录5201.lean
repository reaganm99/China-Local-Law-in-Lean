import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第十九条（节选）　省人民政府授权管委会负责对示范区内企业进行高新技术企业资格认定和复审，并按照国家有关规定申报备案。
单类引用要求核对
-/
def check_db4bbb9103b7_19 : Rule :=
  ⟨"省人民政府授权管委会负责对示范区内企业进行高新技术企业资格认定和复审，并", "按照国家有关规定", .national, none, "申报备案"⟩
theorem rule_db4bbb9103b7_19 (e : Evidence) :
    review check_db4bbb9103b7_19 e = .conforms ↔ aligned check_db4bbb9103b7_19 e :=
  aligned_iff check_db4bbb9103b7_19 e
example : tests check_db4bbb9103b7_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第二十二条（节选）　涉及国家安全、国家利益和重大社会公共利益的项目，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_db4bbb9103b7_22 : Rule :=
  ⟨"涉及国家安全、国家利益和重大社会公共利益的项目，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_db4bbb9103b7_22 (e : Evidence) :
    review check_db4bbb9103b7_22 e = .conforms ↔ aligned check_db4bbb9103b7_22 e :=
  aligned_iff check_db4bbb9103b7_22 e
example : tests check_db4bbb9103b7_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第三十条（节选）　拓宽自贸试验区内企业资本项下外币资金结汇用途，企业资本项目外汇收入实行意愿结汇，境外投资者的投资收益可以按照国家规定自由转移。
单类引用要求核对
-/
def check_42a3bf1a96dd_30 : Rule :=
  ⟨"拓宽自贸试验区内企业资本项下外币资金结汇用途，企业资本项目外汇收入实行意愿结汇，境外投资者的投资收益可以", "按照国家规定", .national, none, "自由转移"⟩
theorem rule_42a3bf1a96dd_30 (e : Evidence) :
    review check_42a3bf1a96dd_30 e = .conforms ↔ aligned check_42a3bf1a96dd_30 e :=
  aligned_iff check_42a3bf1a96dd_30 e
example : tests check_42a3bf1a96dd_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第五十二条（节选）　省人民政府按照国家规定，结合本省经济和社会发展状况，制定不低于国家标准的学生人均公用经费标准。
单类引用要求核对
-/
def check_ff0a24b463c4_52 : Rule :=
  ⟨"省人民政府", "按照国家规定", .national, none, "结合本省经济和社会发展状况，制定不低于国家标准的学生人均公用经费标准"⟩
theorem rule_ff0a24b463c4_52 (e : Evidence) :
    review check_ff0a24b463c4_52 e = .conforms ↔ aligned check_ff0a24b463c4_52 e :=
  aligned_iff check_ff0a24b463c4_52 e
example : tests check_ff0a24b463c4_52 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文节选
第一条（节选）　为规范湖北省人民代表大会代表（以下简称代表）约见国家机关负责人的活动，支持和保障代表履行职责、充分发挥代表作用，根据有关法律法规的规定，结合本省实际，制定本办法。
两类引用要求核对
-/
def check_72a3a43f4e28_1 : Rule :=
  ⟨"为规范湖北省人民代表大会代表（以下简称代表）约见国家机关负责人的活动，支持和保障代表履行职责、充分发挥代表作用，", "根据有关法律法规的规定", .laws, (some .regulations), "结合本省实际，制定本办法"⟩
theorem rule_72a3a43f4e28_1 (e : Evidence) :
    review check_72a3a43f4e28_1 e = .conforms ↔ aligned check_72a3a43f4e28_1 e :=
  aligned_iff check_72a3a43f4e28_1 e
example : tests check_72a3a43f4e28_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第二十条（节选）　定价听证程序和其他事项，按照国家相关规定执行。
单类引用要求核对
-/
def check_6de1381e0511_20 : Rule :=
  ⟨"定价听证程序和其他事项，", "按照国家相关规定", .national, none, "执行"⟩
theorem rule_6de1381e0511_20 (e : Evidence) :
    review check_6de1381e0511_20 e = .conforms ↔ aligned check_6de1381e0511_20 e :=
  aligned_iff check_6de1381e0511_20 e
example : tests check_6de1381e0511_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第十五条（节选）　国家出资企业依照法律规定，通过职工代表大会、工会或者其他形式，实行民主管理，维护职工合法权益。
单类引用要求核对
-/
def check_1607f82761db_15 : Rule :=
  ⟨"国家出资企业", "依照法律规定", .laws, none, "通过职工代表大会、工会或者其他形式，实行民主管理，维护职工合法权益"⟩
theorem rule_1607f82761db_15 (e : Evidence) :
    review check_1607f82761db_15 e = .conforms ↔ aligned check_1607f82761db_15 e :=
  aligned_iff check_1607f82761db_15 e
example : tests check_1607f82761db_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第二十条（节选）　国家出资企业中应当由职工代表出任的董事、监事，依照有关法律、法规的规定由职工民主选举产生。
两类引用要求核对
-/
def check_1607f82761db_20 : Rule :=
  ⟨"国家出资企业中应当由职工代表出任的董事、监事，", "依照有关法律、法规的规定", .laws, (some .regulations), "由职工民主选举产生"⟩
theorem rule_1607f82761db_20 (e : Evidence) :
    review check_1607f82761db_20 e = .conforms ↔ aligned check_1607f82761db_20 e :=
  aligned_iff check_1607f82761db_20 e
example : tests check_1607f82761db_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第三十六条（节选）　企业工会经费依照法律规定取得，其中企业按每月全部职工工资总额的百分之二拨缴的经费和工会筹备金，按属地原则由地方总工会委托所在地税务部门依法收缴。
单类引用要求核对
-/
def check_a5e0560f81e7_36 : Rule :=
  ⟨"企业工会经费", "依照法律规定", .laws, none, "取得，其中企业按每月全部职工工资总额的百分之二拨缴的经费和工会筹备金，按属地原则由地方总工会委托所在地税务部门依法收缴"⟩
theorem rule_a5e0560f81e7_36 (e : Evidence) :
    review check_a5e0560f81e7_36 e = .conforms ↔ aligned check_a5e0560f81e7_36 e :=
  aligned_iff check_a5e0560f81e7_36 e
example : tests check_a5e0560f81e7_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第三十八条（节选）　从事茶叶初加工的，用电按照国家规定执行农业生产用电价格。
单类引用要求核对
-/
def check_77bfe32ea24e_38 : Rule :=
  ⟨"从事茶叶初加工的，用电", "按照国家规定", .national, none, "执行农业生产用电价格"⟩
theorem rule_77bfe32ea24e_38 (e : Evidence) :
    review check_77bfe32ea24e_38 e = .conforms ↔ aligned check_77bfe32ea24e_38 e :=
  aligned_iff check_77bfe32ea24e_38 e
example : tests check_77bfe32ea24e_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第六十二条（节选）　安装、使用和维护固定电话、有线（数字）电视、宽带互联网以及垃圾处理费等，按照国家和本省有关规定享受优惠。
两类引用要求核对
-/
def check_1fe3565e0c3c_62 : Rule :=
  ⟨"安装、使用和维护固定电话、有线（数字）电视、宽带互联网以及垃圾处理费等，", "按照国家和本省有关规定", .national, (some .provincial), "享受优惠"⟩
theorem rule_1fe3565e0c3c_62 (e : Evidence) :
    review check_1fe3565e0c3c_62 e = .conforms ↔ aligned check_1fe3565e0c3c_62 e :=
  aligned_iff check_1fe3565e0c3c_62 e
example : tests check_1fe3565e0c3c_62 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第四十条（节选）　中央财政扶贫资金的项目管理费按照国家规定提取；
单类引用要求核对
-/
def check_26c40f5c1c83_40 : Rule :=
  ⟨"中央财政扶贫资金的项目管理费", "按照国家规定", .national, none, "提取"⟩
theorem rule_26c40f5c1c83_40 (e : Evidence) :
    review check_26c40f5c1c83_40 e = .conforms ↔ aligned check_26c40f5c1c83_40 e :=
  aligned_iff check_26c40f5c1c83_40 e
example : tests check_26c40f5c1c83_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第四十三条（节选）　罚款收缴方式依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_9cd7a1ce2d4c_43 : Rule :=
  ⟨"罚款收缴方式", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_9cd7a1ce2d4c_43 (e : Evidence) :
    review check_9cd7a1ce2d4c_43 e = .conforms ↔ aligned check_9cd7a1ce2d4c_43 e :=
  aligned_iff check_9cd7a1ce2d4c_43 e
example : tests check_9cd7a1ce2d4c_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第三十三条（节选）　供水单位的净水、水泵运行、水质检测等岗位人员应当按照国家有关规定经健康体检和专业培训合格，持证上岗。
单类引用要求核对
-/
def check_8d89cff50cae_33 : Rule :=
  ⟨"供水单位的净水、水泵运行、水质检测等岗位人员应当", "按照国家有关规定", .national, none, "经健康体检和专业培训合格，持证上岗"⟩
theorem rule_8d89cff50cae_33 (e : Evidence) :
    review check_8d89cff50cae_33 e = .conforms ↔ aligned check_8d89cff50cae_33 e :=
  aligned_iff check_8d89cff50cae_33 e
example : tests check_8d89cff50cae_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第二十八条（节选）　县级以上人民政府应当引导中小企业加大自主创新产业化投入与成果转化，对自主研发或者通过知识产权转让、许可的方式引进科技成果并转化应用的中小企业，其研究开发费用可以按照国家有关规定在计算应纳税所得额时加计扣除。
单类引用要求核对
-/
def check_d76a19df33c5_28 : Rule :=
  ⟨"县级以上人民政府应当引导中小企业加大自主创新产业化投入与成果转化，对自主研发或者通过知识产权转让、许可的方式引进科技成果并转化应用的中小企业，其研究开发费用可以", "按照国家有关规定", .national, none, "在计算应纳税所得额时加计扣除"⟩
theorem rule_d76a19df33c5_28 (e : Evidence) :
    review check_d76a19df33c5_28 e = .conforms ↔ aligned check_d76a19df33c5_28 e :=
  aligned_iff check_d76a19df33c5_28 e
example : tests check_d76a19df33c5_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第十七条（节选）　回避的具体范围按照国家有关规定执行。
单类引用要求核对
-/
def check_b2205d435db5_17 : Rule :=
  ⟨"回避的具体范围", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_b2205d435db5_17 (e : Evidence) :
    review check_b2205d435db5_17 e = .conforms ↔ aligned check_b2205d435db5_17 e :=
  aligned_iff check_b2205d435db5_17 e
example : tests check_b2205d435db5_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第二条（节选）　本省地方各级人民代表大会代表依照法律规定选举产生，是地方各级国家权力机关组成人员。
单类引用要求核对
-/
def check_8ce4bcdbcd26_2 : Rule :=
  ⟨"本省地方各级人民代表大会代表", "依照法律规定", .laws, none, "选举产生，是地方各级国家权力机关组成人员"⟩
theorem rule_8ce4bcdbcd26_2 (e : Evidence) :
    review check_8ce4bcdbcd26_2 e = .conforms ↔ aligned check_8ce4bcdbcd26_2 e :=
  aligned_iff check_8ce4bcdbcd26_2 e
example : tests check_8ce4bcdbcd26_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第六条（节选）　台湾同胞在本省的投资形式和出资方式按照有关法律法规的规定执行。
两类引用要求核对
-/
def check_fad502b8d07c_6 : Rule :=
  ⟨"台湾同胞在本省的投资形式和出资方式", "按照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_fad502b8d07c_6 (e : Evidence) :
    review check_fad502b8d07c_6 e = .conforms ↔ aligned check_fad502b8d07c_6 e :=
  aligned_iff check_fad502b8d07c_6 e
example : tests check_fad502b8d07c_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第三十九条（节选）　县级以上人民政府和承担战略物资储备任务的单位应当按照国家有关规定储备战略物资。
单类引用要求核对
-/
def check_34a2ba448c9c_39 : Rule :=
  ⟨"县级以上人民政府和承担战略物资储备任务的单位应当", "按照国家有关规定", .national, none, "储备战略物资"⟩
theorem rule_34a2ba448c9c_39 (e : Evidence) :
    review check_34a2ba448c9c_39 e = .conforms ↔ aligned check_34a2ba448c9c_39 e :=
  aligned_iff check_34a2ba448c9c_39 e
example : tests check_34a2ba448c9c_39 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第十条（节选）　对保障妇女合法权益成绩显著的组织和个人，按照国家和省有关规定给予褒扬激励。
两类引用要求核对
-/
def check_404c86af48be_10 : Rule :=
  ⟨"对保障妇女合法权益成绩显著的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予褒扬激励"⟩
theorem rule_404c86af48be_10 (e : Evidence) :
    review check_404c86af48be_10 e = .conforms ↔ aligned check_404c86af48be_10 e :=
  aligned_iff check_404c86af48be_10 e
example : tests check_404c86af48be_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第十四条（节选）　归侨、侨眷接受境外亲友赠与直接用于工农业生产、加工、维修的小型生产工具，以及经批准进口的优良种苗、种畜、种禽、种蛋等，按照国家有关规定办理。
单类引用要求核对
-/
def check_51376753f2ce_14 : Rule :=
  ⟨"归侨、侨眷接受境外亲友赠与直接用于工农业生产、加工、维修的小型生产工具，以及经批准进口的优良种苗、种畜、种禽、种蛋等，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_51376753f2ce_14 (e : Evidence) :
    review check_51376753f2ce_14 e = .conforms ↔ aligned check_51376753f2ce_14 e :=
  aligned_iff check_51376753f2ce_14 e
example : tests check_51376753f2ce_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第四条（节选）　学校和其他教育机构根据国家规定，自主进行教师管理工作。
单类引用要求核对
-/
def check_db3efb96d407_4 : Rule :=
  ⟨"学校和其他教育机构", "根据国家规定", .national, none, "自主进行教师管理工作"⟩
theorem rule_db3efb96d407_4 (e : Evidence) :
    review check_db3efb96d407_4 e = .conforms ↔ aligned check_db3efb96d407_4 e :=
  aligned_iff check_db3efb96d407_4 e
example : tests check_db3efb96d407_4 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第十九条（节选）　普通中小学教师考核办法，由省教育行政部门根据国家和省有关规定制定。
两类引用要求核对
-/
def check_db3efb96d407_19 : Rule :=
  ⟨"普通中小学教师考核办法，由省教育行政部门", "根据国家和省有关规定", .national, (some .provincial), "制定"⟩
theorem rule_db3efb96d407_19 (e : Evidence) :
    review check_db3efb96d407_19 e = .conforms ↔ aligned check_db3efb96d407_19 e :=
  aligned_iff check_db3efb96d407_19 e
example : tests check_db3efb96d407_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第十条（节选）　无法实施原址保护、必须进行迁移或者拆除的，应当依照有关法律、法规的规定进行。
两类引用要求核对
-/
def check_803b2cd5f430_10 : Rule :=
  ⟨"无法实施原址保护、必须进行迁移或者拆除的，应当", "依照有关法律、法规的规定", .laws, (some .regulations), "进行"⟩
theorem rule_803b2cd5f430_10 (e : Evidence) :
    review check_803b2cd5f430_10 e = .conforms ↔ aligned check_803b2cd5f430_10 e :=
  aligned_iff check_803b2cd5f430_10 e
example : tests check_803b2cd5f430_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第二十一条（节选）　托儿所、幼儿园儿童的健康检查和卫生保健工作，按照国家有关规定执行。
单类引用要求核对
-/
def check_55aa4e3a1c75_21 : Rule :=
  ⟨"托儿所、幼儿园儿童的健康检查和卫生保健工作，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_55aa4e3a1c75_21 (e : Evidence) :
    review check_55aa4e3a1c75_21 e = .conforms ↔ aligned check_55aa4e3a1c75_21 e :=
  aligned_iff check_55aa4e3a1c75_21 e
example : tests check_55aa4e3a1c75_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第四条（节选）　民族自治地方的自治机关要发扬自力更生、艰苦奋斗精神，根据国家的有关规定，制定经济建设和社会发展计划，自主地安排和管理地方性的经济建设和社会发展事业。
单类引用要求核对
-/
def check_b8a9cbb76102_4 : Rule :=
  ⟨"民族自治地方的自治机关要发扬自力更生、艰苦奋斗精神，", "根据国家的有关规定", .national, none, "制定经济建设和社会发展计划，自主地安排和管理地方性的经济建设和社会发展事业"⟩
theorem rule_b8a9cbb76102_4 (e : Evidence) :
    review check_b8a9cbb76102_4 e = .conforms ↔ aligned check_b8a9cbb76102_4 e :=
  aligned_iff check_b8a9cbb76102_4 e
example : tests check_b8a9cbb76102_4 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第十五条（节选）　根据国家有关规定，对民族自治地方财政实行机动金、预备费和民族补助费三项照顾。
单类引用要求核对
-/
def check_b8a9cbb76102_15 : Rule :=
  ⟨"", "根据国家有关规定", .national, none, "对民族自治地方财政实行机动金、预备费和民族补助费三项照顾"⟩
theorem rule_b8a9cbb76102_15 (e : Evidence) :
    review check_b8a9cbb76102_15 e = .conforms ↔ aligned check_b8a9cbb76102_15 e :=
  aligned_iff check_b8a9cbb76102_15 e
example : tests check_b8a9cbb76102_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第七条（节选）　因国家重点工程建设或者城乡规划变化，确需迁建气象台站的，按照国家有关规定办理。
单类引用要求核对
-/
def check_cb57d4479c58_7 : Rule :=
  ⟨"因国家重点工程建设或者城乡规划变化，确需迁建气象台站的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_cb57d4479c58_7 (e : Evidence) :
    review check_cb57d4479c58_7 e = .conforms ↔ aligned check_cb57d4479c58_7 e :=
  aligned_iff check_cb57d4479c58_7 e
example : tests check_cb57d4479c58_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第十五条（节选）　渔船船用产品经渔业船舶检验机构依照国家有关规定检验合格后，方可投入使用。
单类引用要求核对
-/
def check_0cb718d21210_15 : Rule :=
  ⟨"渔船船用产品经渔业船舶检验机构", "依照国家有关规定", .national, none, "检验合格后，方可投入使用"⟩
theorem rule_0cb718d21210_15 (e : Evidence) :
    review check_0cb718d21210_15 e = .conforms ↔ aligned check_0cb718d21210_15 e :=
  aligned_iff check_0cb718d21210_15 e
example : tests check_0cb718d21210_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第十八条（节选）　对职业学校学生和接受职业培训的学生按照国家有关规定经考核合格后，分别发给学历证书、培训证书。
单类引用要求核对
-/
def check_f1126cabf11c_18 : Rule :=
  ⟨"对职业学校学生和接受职业培训的学生", "按照国家有关规定", .national, none, "经考核合格后，分别发给学历证书、培训证书"⟩
theorem rule_f1126cabf11c_18 (e : Evidence) :
    review check_f1126cabf11c_18 e = .conforms ↔ aligned check_f1126cabf11c_18 e :=
  aligned_iff check_f1126cabf11c_18 e
example : tests check_f1126cabf11c_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第三十一条（节选）　鼓励社会各界和公民个人对职业教育提供资助和捐赠，企业和个人对职业教育的资助和捐赠，按照国家规定享受税收优惠政策。
单类引用要求核对
-/
def check_f1126cabf11c_31 : Rule :=
  ⟨"鼓励社会各界和公民个人对职业教育提供资助和捐赠，企业和个人对职业教育的资助和捐赠，", "按照国家规定", .national, none, "享受税收优惠政策"⟩
theorem rule_f1126cabf11c_31 (e : Evidence) :
    review check_f1126cabf11c_31 e = .conforms ↔ aligned check_f1126cabf11c_31 e :=
  aligned_iff check_f1126cabf11c_31 e
example : tests check_f1126cabf11c_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第二十一条（节选）　依法必须进行招标的工程建设项目的具体范围、规模标准和招标方式等，按照国家有关规定执行。
单类引用要求核对
-/
def check_6f4ef5f0be3e_21 : Rule :=
  ⟨"依法必须进行招标的工程建设项目的具体范围、规模标准和招标方式等，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_6f4ef5f0be3e_21 (e : Evidence) :
    review check_6f4ef5f0be3e_21 e = .conforms ↔ aligned check_6f4ef5f0be3e_21 e :=
  aligned_iff check_6f4ef5f0be3e_21 e
example : tests check_6f4ef5f0be3e_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第三十八条（节选）　征兵工作经费支出范围、管理使用按照国家和省有关规定执行，接受财政、审计等部门的监督。
两类引用要求核对
-/
def check_968c326561c4_38 : Rule :=
  ⟨"征兵工作经费支出范围、管理使用", "按照国家和省有关规定", .national, (some .provincial), "执行，接受财政、审计等部门的监督"⟩
theorem rule_968c326561c4_38 (e : Evidence) :
    review check_968c326561c4_38 e = .conforms ↔ aligned check_968c326561c4_38 e :=
  aligned_iff check_968c326561c4_38 e
example : tests check_968c326561c4_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第四十二条（节选）　散居少数民族职工参加本民族的重大节日活动，可以按照国家规定放假，并照发工资。
单类引用要求核对
-/
def check_862d13e5b518_42 : Rule :=
  ⟨"散居少数民族职工参加本民族的重大节日活动，可以", "按照国家规定", .national, none, "放假，并照发工资"⟩
theorem rule_862d13e5b518_42 (e : Evidence) :
    review check_862d13e5b518_42 e = .conforms ↔ aligned check_862d13e5b518_42 e :=
  aligned_iff check_862d13e5b518_42 e
example : tests check_862d13e5b518_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第十八条（节选）　县级人民政府对每年造林绿化任务的完成情况应当按照国家规定逐年组织检查验收，核实造林面积。
单类引用要求核对
-/
def check_f689939c800a_18 : Rule :=
  ⟨"县级人民政府对每年造林绿化任务的完成情况应当", "按照国家规定", .national, none, "逐年组织检查验收，核实造林面积"⟩
theorem rule_f689939c800a_18 (e : Evidence) :
    review check_f689939c800a_18 e = .conforms ↔ aligned check_f689939c800a_18 e :=
  aligned_iff check_f689939c800a_18 e
example : tests check_f689939c800a_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第十二条（节选）　档案馆包括综合档案馆、专门档案馆、部门档案馆和企业事业单位档案馆等，其设置、变更和管理按照国家和省有关规定执行。
两类引用要求核对
-/
def check_068a878dedaa_12 : Rule :=
  ⟨"档案馆包括综合档案馆、专门档案馆、部门档案馆和企业事业单位档案馆等，其设置、变更和管理", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_068a878dedaa_12 (e : Evidence) :
    review check_068a878dedaa_12 e = .conforms ↔ aligned check_068a878dedaa_12 e :=
  aligned_iff check_068a878dedaa_12 e
example : tests check_068a878dedaa_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第二十三条（节选）　森林资源流转后，其森林、林木的采伐按照国家有关规定办理，采伐量纳入所在地的县（市、区）的年森林采伐限额。
单类引用要求核对
-/
def check_e2a8a2e390c8_23 : Rule :=
  ⟨"森林资源流转后，其森林、林木的采伐", "按照国家有关规定", .national, none, "办理，采伐量纳入所在地的县（市、区）的年森林采伐限额"⟩
theorem rule_e2a8a2e390c8_23 (e : Evidence) :
    review check_e2a8a2e390c8_23 e = .conforms ↔ aligned check_e2a8a2e390c8_23 e :=
  aligned_iff check_e2a8a2e390c8_23 e
example : tests check_e2a8a2e390c8_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第二十五条（节选）　饮用水水源保护区的划定、调整和饮用水水源的保护，按照国家有关规定执行。
单类引用要求核对
-/
def check_11584eabb1f8_25 : Rule :=
  ⟨"饮用水水源保护区的划定、调整和饮用水水源的保护，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_11584eabb1f8_25 (e : Evidence) :
    review check_11584eabb1f8_25 e = .conforms ↔ aligned check_11584eabb1f8_25 e :=
  aligned_iff check_11584eabb1f8_25 e
example : tests check_11584eabb1f8_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第四十五条（节选）　船舶应当依法进行登记和检验，按照国家规定配备持有适任证书或者其他适任证件的船员。
单类引用要求核对
-/
def check_9e49b8e8a7f1_45 : Rule :=
  ⟨"船舶应当依法进行登记和检验，", "按照国家规定", .national, none, "配备持有适任证书或者其他适任证件的船员"⟩
theorem rule_9e49b8e8a7f1_45 (e : Evidence) :
    review check_9e49b8e8a7f1_45 e = .conforms ↔ aligned check_9e49b8e8a7f1_45 e :=
  aligned_iff check_9e49b8e8a7f1_45 e
example : tests check_9e49b8e8a7f1_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第七条（节选）　外国的组织或者个人在本省行政区域内从事测绘活动，按照国家有关规定进行管理。
单类引用要求核对
-/
def check_ee0d4604dfa3_7 : Rule :=
  ⟨"外国的组织或者个人在本省行政区域内从事测绘活动，", "按照国家有关规定", .national, none, "进行管理"⟩
theorem rule_ee0d4604dfa3_7 (e : Evidence) :
    review check_ee0d4604dfa3_7 e = .conforms ↔ aligned check_ee0d4604dfa3_7 e :=
  aligned_iff check_ee0d4604dfa3_7 e
example : tests check_ee0d4604dfa3_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第十五条（节选）　从事测绘活动的单位，必须依法取得测绘资质，由省测绘行政主管部门向社会进行公告，并依照国家规定进行年度检验。
单类引用要求核对
-/
def check_ee0d4604dfa3_15 : Rule :=
  ⟨"从事测绘活动的单位，必须依法取得测绘资质，由省测绘行政主管部门向社会进行公告，并", "依照国家规定", .national, none, "进行年度检验"⟩
theorem rule_ee0d4604dfa3_15 (e : Evidence) :
    review check_ee0d4604dfa3_15 e = .conforms ↔ aligned check_ee0d4604dfa3_15 e :=
  aligned_iff check_ee0d4604dfa3_15 e
example : tests check_ee0d4604dfa3_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第三十二条（节选）　永久性测量标志按照国家规定实行有偿使用，收费标准按照国家和省有关规定执行。
单类引用要求核对
-/
def check_ee0d4604dfa3_32 : Rule :=
  ⟨"永久性测量标志", "按照国家规定", .national, none, "实行有偿使用，收费标准按照国家和省有关规定执行"⟩
theorem rule_ee0d4604dfa3_32 (e : Evidence) :
    review check_ee0d4604dfa3_32 e = .conforms ↔ aligned check_ee0d4604dfa3_32 e :=
  aligned_iff check_ee0d4604dfa3_32 e
example : tests check_ee0d4604dfa3_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第三条（节选）　县级以上人民政府价格主管部门按照国家有关规定分级受理价格认定事项。
单类引用要求核对
-/
def check_b5ad06b48b6d_3 : Rule :=
  ⟨"县级以上人民政府价格主管部门", "按照国家有关规定", .national, none, "分级受理价格认定事项"⟩
theorem rule_b5ad06b48b6d_3 (e : Evidence) :
    review check_b5ad06b48b6d_3 e = .conforms ↔ aligned check_b5ad06b48b6d_3 e :=
  aligned_iff check_b5ad06b48b6d_3 e
example : tests check_b5ad06b48b6d_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第六十三条（节选）　住宅专项维修资金的交存、使用、管理，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_298c3d502484_63 : Rule :=
  ⟨"住宅专项维修资金的交存、使用、管理，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_298c3d502484_63 (e : Evidence) :
    review check_298c3d502484_63 e = .conforms ↔ aligned check_298c3d502484_63 e :=
  aligned_iff check_298c3d502484_63 e
example : tests check_298c3d502484_63 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第二十四条（节选）　电力设施保护范围和保护区按照国家有关规定依法确定。
单类引用要求核对
-/
def check_1bdfdbe77caf_24 : Rule :=
  ⟨"电力设施保护范围和保护区", "按照国家有关规定", .national, none, "依法确定"⟩
theorem rule_1bdfdbe77caf_24 (e : Evidence) :
    review check_1bdfdbe77caf_24 e = .conforms ↔ aligned check_1bdfdbe77caf_24 e :=
  aligned_iff check_1bdfdbe77caf_24 e
example : tests check_1bdfdbe77caf_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第五十七条（节选）　核电设施的规划、建设与保护按照国家有关规定执行。
单类引用要求核对
-/
def check_1bdfdbe77caf_57 : Rule :=
  ⟨"核电设施的规划、建设与保护", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_1bdfdbe77caf_57 (e : Evidence) :
    review check_1bdfdbe77caf_57 e = .conforms ↔ aligned check_1bdfdbe77caf_57 e :=
  aligned_iff check_1bdfdbe77caf_57 e
example : tests check_1bdfdbe77caf_57 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第五十四条（节选）　县级以上人民政府及有关部门按照国家有关规定推进知识产权归属和权益分配机制改革，充分赋予高等院校、科研机构等单位知识产权处置自主权。
单类引用要求核对
-/
def check_770b46c47394_54 : Rule :=
  ⟨"县级以上人民政府及有关部门", "按照国家有关规定", .national, none, "推进知识产权归属和权益分配机制改革，充分赋予高等院校、科研机构等单位知识产权处置自主权"⟩
theorem rule_770b46c47394_54 (e : Evidence) :
    review check_770b46c47394_54 e = .conforms ↔ aligned check_770b46c47394_54 e :=
  aligned_iff check_770b46c47394_54 e
example : tests check_770b46c47394_54 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第十四条（节选）　省和天门市人民政府及有关部门对在石家河遗址保护工作中作出突出贡献的单位和个人，按照国家有关规定给予褒扬激励。
单类引用要求核对
-/
def check_a11a0060db5d_14 : Rule :=
  ⟨"省和天门市人民政府及有关部门对在石家河遗址保护工作中作出突出贡献的单位和个人，", "按照国家有关规定", .national, none, "给予褒扬激励"⟩
theorem rule_a11a0060db5d_14 (e : Evidence) :
    review check_a11a0060db5d_14 e = .conforms ↔ aligned check_a11a0060db5d_14 e :=
  aligned_iff check_a11a0060db5d_14 e
example : tests check_a11a0060db5d_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第四十三条（节选）　省人民政府按照国家规定建立种子储备制度，主要用于发生灾害时的生产需要及余缺调剂，保障农业和林业生产安全。
单类引用要求核对
-/
def check_359a14a5b043_43 : Rule :=
  ⟨"省人民政府", "按照国家规定", .national, none, "建立种子储备制度，主要用于发生灾害时的生产需要及余缺调剂，保障农业和林业生产安全"⟩
theorem rule_359a14a5b043_43 (e : Evidence) :
    review check_359a14a5b043_43 e = .conforms ↔ aligned check_359a14a5b043_43 e :=
  aligned_iff check_359a14a5b043_43 e
example : tests check_359a14a5b043_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第二十五条（节选）　专职从事学会和科协基层组织工作的人员，按照国家、省有关规定管理。
两类引用要求核对
-/
def check_bdaaecb9f166_25 : Rule :=
  ⟨"专职从事学会和科协基层组织工作的人员，", "按照国家、省有关规定", .national, (some .provincial), "管理"⟩
theorem rule_bdaaecb9f166_25 (e : Evidence) :
    review check_bdaaecb9f166_25 e = .conforms ↔ aligned check_bdaaecb9f166_25 e :=
  aligned_iff check_bdaaecb9f166_25 e
example : tests check_bdaaecb9f166_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第十二条（节选）　政府各部门向社会公开发表本系统的统计资料，按照国家有关规定执行。
单类引用要求核对
-/
def check_a92d71086f35_12 : Rule :=
  ⟨"政府各部门向社会公开发表本系统的统计资料，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a92d71086f35_12 (e : Evidence) :
    review check_a92d71086f35_12 e = .conforms ↔ aligned check_a92d71086f35_12 e :=
  aligned_iff check_a92d71086f35_12 e
example : tests check_a92d71086f35_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第六条（节选）　老年教育机构的设立、变更和终止，涉及登记、注册或者备案的，按照国家和省有关规定办理。
两类引用要求核对
-/
def check_f8543bf344ec_6 : Rule :=
  ⟨"老年教育机构的设立、变更和终止，涉及登记、注册或者备案的，", "按照国家和省有关规定", .national, (some .provincial), "办理"⟩
theorem rule_f8543bf344ec_6 (e : Evidence) :
    review check_f8543bf344ec_6 e = .conforms ↔ aligned check_f8543bf344ec_6 e :=
  aligned_iff check_f8543bf344ec_6 e
example : tests check_f8543bf344ec_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第十条（节选）　对在老年教育工作中做出突出贡献的组织和个人，按照国家和省有关规定给予褒扬激励。
两类引用要求核对
-/
def check_f8543bf344ec_10 : Rule :=
  ⟨"对在老年教育工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予褒扬激励"⟩
theorem rule_f8543bf344ec_10 (e : Evidence) :
    review check_f8543bf344ec_10 e = .conforms ↔ aligned check_f8543bf344ec_10 e :=
  aligned_iff check_f8543bf344ec_10 e
example : tests check_f8543bf344ec_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第二十九条（节选）　老年教育机构按照国家和省有关规定享受税收优惠和行政事业性收费减免。
两类引用要求核对
-/
def check_f8543bf344ec_29 : Rule :=
  ⟨"老年教育机构", "按照国家和省有关规定", .national, (some .provincial), "享受税收优惠和行政事业性收费减免"⟩
theorem rule_f8543bf344ec_29 (e : Evidence) :
    review check_f8543bf344ec_29 e = .conforms ↔ aligned check_f8543bf344ec_29 e :=
  aligned_iff check_f8543bf344ec_29 e
example : tests check_f8543bf344ec_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第四十六条（节选）　公共基础设施、政府储备物资、国有文物文化等行政事业性国有资产的具体管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_c95021a4b8fc_46 : Rule :=
  ⟨"公共基础设施、政府储备物资、国有文物文化等行政事业性国有资产的具体管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_c95021a4b8fc_46 (e : Evidence) :
    review check_c95021a4b8fc_46 e = .conforms ↔ aligned check_c95021a4b8fc_46 e :=
  aligned_iff check_c95021a4b8fc_46 e
example : tests check_c95021a4b8fc_46 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第三十五条（节选）　县级以上人民代表大会常务委员会依照法律、法规的规定，对本级人民政府及其工作部门的行政执法情况实施监督。
两类引用要求核对
-/
def check_5c25e84629db_35 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "依照法律、法规的规定", .laws, (some .regulations), "对本级人民政府及其工作部门的行政执法情况实施监督"⟩
theorem rule_5c25e84629db_35 (e : Evidence) :
    review check_5c25e84629db_35 e = .conforms ↔ aligned check_5c25e84629db_35 e :=
  aligned_iff check_5c25e84629db_35 e
example : tests check_5c25e84629db_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第三条（节选）　神农架国家公园的保护和管理，应当遵循保护第一、科学规划、分区管理、社会参与、永续发展的原则，严格按照国家相关规定执行。
单类引用要求核对
-/
def check_c51764d30e3d_3 : Rule :=
  ⟨"神农架国家公园的保护和管理，应当遵循保护第一、科学规划、分区管理、社会参与、永续发展的原则，严格", "按照国家相关规定", .national, none, "执行"⟩
theorem rule_c51764d30e3d_3 (e : Evidence) :
    review check_c51764d30e3d_3 e = .conforms ↔ aligned check_c51764d30e3d_3 e :=
  aligned_iff check_c51764d30e3d_3 e
example : tests check_c51764d30e3d_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第十一条（节选）　国家公园管理机构依照国家有关规定统一履行神农架国家公园内现有的世界自然遗产地、自然保护区、湿地公园、森林公园、地质公园、风景名胜区等各类自然保护地的管理职责。
单类引用要求核对
-/
def check_c51764d30e3d_11 : Rule :=
  ⟨"国家公园管理机构", "依照国家有关规定", .national, none, "统一履行神农架国家公园内现有的世界自然遗产地、自然保护区、湿地公园、森林公园、地质公园、风景名胜区等各类自然保护地的管理职责"⟩
theorem rule_c51764d30e3d_11 (e : Evidence) :
    review check_c51764d30e3d_11 e = .conforms ↔ aligned check_c51764d30e3d_11 e :=
  aligned_iff check_c51764d30e3d_11 e
example : tests check_c51764d30e3d_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
