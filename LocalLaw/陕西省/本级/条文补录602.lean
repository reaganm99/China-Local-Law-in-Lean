import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第五十五条（节选）　遇自然灾害、恶劣气象条件以及施工或者发生交通事故等严重影响交通安全的情形时，高速公路管理机构与公安机关交通管理部门应当及时相互通报情况；
分句条件义务
-/
def check_d4eb0b0ee6bd_55 : Branch := ⟨.d, "遇自然灾害、恶劣气象条件以及施工或者发生交通事故等严重影响交通安全的情形时", "高速公路管理机构与公安机关交通管理部门", "及时相互通报情况", ""⟩
theorem rule_d4eb0b0ee6bd_55 (e) :
    evaluate check_d4eb0b0ee6bd_55 e = .opposed ↔ Violated check_d4eb0b0ee6bd_55 e :=
  conflict_iff _ _
example : tests check_d4eb0b0ee6bd_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六十条（节选）　交通事故发生后，当事人应当按照交通警察的指令，将车辆移至不妨碍交通的地点并配合清理现场。
分句条件义务
-/
def check_d4eb0b0ee6bd_60 : Branch := ⟨.d, "交通事故发生后", "当事人", "按照交通警察的指令，将车辆移至不妨碍交通的地点并配合清理现场", ""⟩
theorem rule_d4eb0b0ee6bd_60 (e) :
    evaluate check_d4eb0b0ee6bd_60 e = .opposed ↔ Violated check_d4eb0b0ee6bd_60 e :=
  conflict_iff _ _
example : tests check_d4eb0b0ee6bd_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六十四条（节选）　公安机关交通管理部门经过调查后，应当根据当事人的行为在交通事故中所起的作用以及过错的严重程度，确定当事人的责任。
分句条件义务
-/
def check_d4eb0b0ee6bd_64 : Branch := ⟨.d, "公安机关交通管理部门经过调查后", "", "根据当事人的行为在交通事故中所起的作用以及过错的严重程度，确定当事人的责任", ""⟩
theorem rule_d4eb0b0ee6bd_64 (e) :
    evaluate check_d4eb0b0ee6bd_64 e = .opposed ↔ Violated check_d4eb0b0ee6bd_64 e :=
  conflict_iff _ _
example : tests check_d4eb0b0ee6bd_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第一百零三条（节选）　公安机关交通管理部门及其交通警察当场收缴罚款的，应当向当事人出具省财政部门统一制发的罚款收据；
分句条件义务
-/
def check_d4eb0b0ee6bd_103 : Branch := ⟨.d, "公安机关交通管理部门及其交通警察当场收缴罚款的", "", "向当事人出具省财政部门统一制发的罚款收据", ""⟩
theorem rule_d4eb0b0ee6bd_103 (e) :
    evaluate check_d4eb0b0ee6bd_103 e = .opposed ↔ Violated check_d4eb0b0ee6bd_103 e :=
  conflict_iff _ _
example : tests check_d4eb0b0ee6bd_103 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第十一条（节选）　涉及省重点保护野生动物的，应当征求省野生动物保护主管部门意见。
分句条件义务
-/
def check_0c9f6a7a60d7_11 : Branch := ⟨.d, "涉及省重点保护野生动物的", "", "征求省野生动物保护主管部门意见", ""⟩
theorem rule_0c9f6a7a60d7_11 (e) :
    evaluate check_0c9f6a7a60d7_11 e = .opposed ↔ Violated check_0c9f6a7a60d7_11 e :=
  conflict_iff _ _
example : tests check_0c9f6a7a60d7_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第六条（节选）　未完成防沙治沙年度目标任务的，应当向上一级人民政府书面报告，并采取必要的补救措施。
条件下的两项义务
-/
def check_b330a62c6896_6 : Branch := ⟨.dd, "未完成防沙治沙年度目标任务的", "", "向上一级人民政府书面报告", "采取必要的补救措施"⟩
theorem rule_b330a62c6896_6 (e) :
    evaluate check_b330a62c6896_6 e = .opposed ↔ Violated check_b330a62c6896_6 e :=
  conflict_iff _ _
example : tests check_b330a62c6896_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第十七条（节选）　在沙化土地范围内从事开发建设活动的，应当依法提交环境影响报告；
分句条件义务
-/
def check_b330a62c6896_17 : Branch := ⟨.d, "在沙化土地范围内从事开发建设活动的", "", "依法提交环境影响报告", ""⟩
theorem rule_b330a62c6896_17 (e) :
    evaluate check_b330a62c6896_17 e = .opposed ↔ Violated check_b330a62c6896_17 e :=
  conflict_iff _ _
example : tests check_b330a62c6896_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第二十五条（节选）　在安排扶贫、农业、水利、林业、道路、矿产、能源、农业综合开发等项目时，应当根据具体情况，设立若干防沙治沙子项目。
分句条件义务
-/
def check_b330a62c6896_25 : Branch := ⟨.d, "在安排扶贫、农业、水利、林业、道路、矿产、能源、农业综合开发等项目时", "", "根据具体情况，设立若干防沙治沙子项目", ""⟩
theorem rule_b330a62c6896_25 (e) :
    evaluate check_b330a62c6896_25 e = .opposed ↔ Violated check_b330a62c6896_25 e :=
  conflict_iff _ _
example : tests check_b330a62c6896_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第十七条（节选）　安排施工时，应当按照审查批准的位置和界限进行。
分句条件义务
-/
def check_0fe6b905fee2_17 : Branch := ⟨.d, "安排施工时", "", "按照审查批准的位置和界限进行", ""⟩
theorem rule_0fe6b905fee2_17 (e) :
    evaluate check_0fe6b905fee2_17 e = .opposed ↔ Violated check_0fe6b905fee2_17 e :=
  conflict_iff _ _
example : tests check_0fe6b905fee2_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第八条（节选）　以国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威的，必须经本单位负责人签名批准，并在申请书上加盖该组织的公章。
条件下的两项义务
-/
def check_a67d45cffd37_8 : Branch := ⟨.dd, "以国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威的", "", "经本单位负责人签名批准", "在申请书上加盖该组织的公章"⟩
theorem rule_a67d45cffd37_8 (e) :
    evaluate check_a67d45cffd37_8 e = .opposed ↔ Violated check_a67d45cffd37_8 e :=
  conflict_iff _ _
example : tests check_a67d45cffd37_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第十六条（节选）　有条件的，应当在课外向未成年人开放校内网络设施。
分句条件义务
-/
def check_77f92a76a749_16 : Branch := ⟨.d, "有条件的", "", "在课外向未成年人开放校内网络设施", ""⟩
theorem rule_77f92a76a749_16 (e) :
    evaluate check_77f92a76a749_16 e = .opposed ↔ Violated check_77f92a76a749_16 e :=
  conflict_iff _ _
example : tests check_77f92a76a749_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第二十条（节选）　未成年人的父母或者其他监护人发现未成年人有不良行为或者参加实施不良行为的团伙的，应当及时制止并加强管教；
分句条件义务
-/
def check_77f92a76a749_20 : Branch := ⟨.d, "未成年人的父母或者其他监护人发现未成年人有不良行为或者参加实施不良行为的团伙的", "", "及时制止并加强管教", ""⟩
theorem rule_77f92a76a749_20 (e) :
    evaluate check_77f92a76a749_20 e = .opposed ↔ Violated check_77f92a76a749_20 e :=
  conflict_iff _ _
example : tests check_77f92a76a749_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第二十九条（节选）　未成年服刑人员的父母或者其他监护人拒不探视、配合的，其所在单位、乡镇人民政府、街道办事处、村民委员会、居民委员会应当对其进行批评教育，要求其改正。
分句条件义务
-/
def check_77f92a76a749_29 : Branch := ⟨.d, "未成年服刑人员的父母或者其他监护人拒不探视、配合的", "其所在单位、乡镇人民政府、街道办事处、村民委员会、居民委员会", "对其进行批评教育，要求其改正", ""⟩
theorem rule_77f92a76a749_29 (e) :
    evaluate check_77f92a76a749_29 e = .opposed ↔ Violated check_77f92a76a749_29 e :=
  conflict_iff _ _
example : tests check_77f92a76a749_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三十五条（节选）　可能存在犯罪行为或者未成年人遭受不法侵害的，应当立即向公安机关报告。
分句条件义务
-/
def check_77f92a76a749_35 : Branch := ⟨.d, "可能存在犯罪行为或者未成年人遭受不法侵害的", "", "立即向公安机关报告", ""⟩
theorem rule_77f92a76a749_35 (e) :
    evaluate check_77f92a76a749_35 e = .opposed ↔ Violated check_77f92a76a749_35 e :=
  conflict_iff _ _
example : tests check_77f92a76a749_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第十条（节选）　县级以上人民政府在安排政府投资和确定重大建设项目时，应当将促进就业影响作为立项的评估内容，发挥投资和重大建设项目带动就业的作用。
分句条件义务
-/
def check_561be661a124_10 : Branch := ⟨.d, "县级以上人民政府在安排政府投资和确定重大建设项目时", "", "将促进就业影响作为立项的评估内容，发挥投资和重大建设项目带动就业的作用", ""⟩
theorem rule_561be661a124_10 (e) :
    evaluate check_561be661a124_10 e = .opposed ↔ Violated check_561be661a124_10 e :=
  conflict_iff _ _
example : tests check_561be661a124_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第二十条（节选）　用人单位对录用的人员应当同工同酬，不得因性别、户籍等原因设置不同的薪酬标准。
义务与禁止
-/
def check_561be661a124_20 : Branch := ⟨.db, "", "用人单位对录用的人员", "同工同酬", "因性别、户籍等原因设置不同的薪酬标准"⟩
theorem rule_561be661a124_20 (e) :
    evaluate check_561be661a124_20 e = .opposed ↔ Violated check_561be661a124_20 e :=
  conflict_iff _ _
example : tests check_561be661a124_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第六条（节选）　在处理重大疑难劳动违法案件时，应当听取同级总工会意见。
分句条件义务
-/
def check_30978083a6d0_6 : Branch := ⟨.d, "在处理重大疑难劳动违法案件时", "", "听取同级总工会意见", ""⟩
theorem rule_30978083a6d0_6 (e) :
    evaluate check_30978083a6d0_6 e = .opposed ↔ Violated check_30978083a6d0_6 e :=
  conflict_iff _ _
example : tests check_30978083a6d0_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第二十条（节选）　确实无法达到消防技术标准的，设区的市、县（市）负责建筑保护的部门应当会同消防救援机构制定相应的消防安全措施。
分句条件义务
-/
def check_08393770acca_20 : Branch := ⟨.d, "确实无法达到消防技术标准的", "设区的市、县（市）负责建筑保护的部门", "会同消防救援机构制定相应的消防安全措施", ""⟩
theorem rule_08393770acca_20 (e) :
    evaluate check_08393770acca_20 e = .opposed ↔ Violated check_08393770acca_20 e :=
  conflict_iff _ _
example : tests check_08393770acca_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第二十一条（节选）　迁移、拆除和复建重点保护建筑的，应当在实施过程中做好建筑的详细测绘、信息记录和档案资料保存工作，并及时报送负责建筑保护的部门和城建档案工作管理机构。
条件下的两项义务
-/
def check_08393770acca_21 : Branch := ⟨.dd, "迁移、拆除和复建重点保护建筑的", "", "在实施过程中做好建筑的详细测绘、信息记录和档案资料保存工作", "及时报送负责建筑保护的部门和城建档案工作管理机构"⟩
theorem rule_08393770acca_21 (e) :
    evaluate check_08393770acca_21 e = .opposed ↔ Violated check_08393770acca_21 e :=
  conflict_iff _ _
example : tests check_08393770acca_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第二十八条（节选）　经评估不能继续使用的，应当停止使用或者予以拆除。
分句条件义务
-/
def check_08393770acca_28 : Branch := ⟨.d, "经评估不能继续使用的", "", "停止使用或者予以拆除", ""⟩
theorem rule_08393770acca_28 (e) :
    evaluate check_08393770acca_28 e = .opposed ↔ Violated check_08393770acca_28 e :=
  conflict_iff _ _
example : tests check_08393770acca_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第十四条（节选）　注册地在省外的工程勘察设计、建筑施工、工程监理企业及中介服务机构来陕从事建筑活动的，应当登录陕西省建筑市场监管与诚信信息一体化平台录入企业基本信息，并持有关材料到省住房和城乡建设主管部门确认登记。
条件下的两项义务
-/
def check_7e62a9b07b49_14 : Branch := ⟨.dd, "注册地在省外的工程勘察设计、建筑施工、工程监理企业及中介服务机构来陕从事建筑活动的", "", "登录陕西省建筑市场监管与诚信信息一体化平台录入企业基本信息", "持有关材料到省住房和城乡建设主管部门确认登记"⟩
theorem rule_7e62a9b07b49_14 (e) :
    evaluate check_7e62a9b07b49_14 e = .opposed ↔ Violated check_7e62a9b07b49_14 e :=
  conflict_iff _ _
example : tests check_7e62a9b07b49_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第三十条（节选）　施工单位项目负责人不得同时承担两个及两个以上的建设工程项目，不得委托他人代行职责。
两项禁止
-/
def check_942a65b11222_30 : Branch := ⟨.bb, "", "施工单位项目负责人", "同时承担两个及两个以上的建设工程项目", "委托他人代行职责"⟩
theorem rule_942a65b11222_30 (e) :
    evaluate check_942a65b11222_30 e = .opposed ↔ Violated check_942a65b11222_30 e :=
  conflict_iff _ _
example : tests check_942a65b11222_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第三十六条（节选）　未经检验或者检验不合格的，不得使用。
分句条件禁止
-/
def check_942a65b11222_36 : Branch := ⟨.b, "未经检验或者检验不合格的", "", "使用", ""⟩
theorem rule_942a65b11222_36 (e) :
    evaluate check_942a65b11222_36 e = .opposed ↔ Violated check_942a65b11222_36 e :=
  conflict_iff _ _
example : tests check_942a65b11222_36 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第五十一条（节选）　工程质量检测单位不得转包检测业务，不得伪造数据出具虚假的检测报告。
两项禁止
-/
def check_942a65b11222_51 : Branch := ⟨.bb, "", "工程质量检测单位", "转包检测业务", "伪造数据出具虚假的检测报告"⟩
theorem rule_942a65b11222_51 (e) :
    evaluate check_942a65b11222_51 e = .opposed ↔ Violated check_942a65b11222_51 e :=
  conflict_iff _ _
example : tests check_942a65b11222_51 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第五十九条（节选）　发生建设工程质量或者安全生产事故时，施工单位应当立即报告建设工程质量安全监督机构，并依照国家规定向有关部门如实报告。
条件下的两项义务
-/
def check_942a65b11222_59 : Branch := ⟨.dd, "发生建设工程质量或者安全生产事故时", "施工单位", "立即报告建设工程质量安全监督机构", "依照国家规定向有关部门如实报告"⟩
theorem rule_942a65b11222_59 (e) :
    evaluate check_942a65b11222_59 e = .opposed ↔ Violated check_942a65b11222_59 e :=
  conflict_iff _ _
example : tests check_942a65b11222_59 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第四十三条（节选）　不具备条件的，应当委托具备条件的生产经营者进行无害化处理或者综合利用。
分句条件义务
-/
def check_3d8e0b707c23_43 : Branch := ⟨.d, "不具备条件的", "", "委托具备条件的生产经营者进行无害化处理或者综合利用", ""⟩
theorem rule_3d8e0b707c23_43 (e) :
    evaluate check_3d8e0b707c23_43 e = .opposed ↔ Violated check_3d8e0b707c23_43 e :=
  conflict_iff _ _
example : tests check_3d8e0b707c23_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第十九条（节选）　志愿服务组织开展特定志愿服务项目招募志愿者时，应当公告志愿服务项目、招募条件等相关信息，并附有风险提示。
条件下的两项义务
-/
def check_9a8640773da2_19 : Branch := ⟨.dd, "志愿服务组织开展特定志愿服务项目招募志愿者时", "", "公告志愿服务项目、招募条件等相关信息", "附有风险提示"⟩
theorem rule_9a8640773da2_19 (e) :
    evaluate check_9a8640773da2_19 e = .opposed ↔ Violated check_9a8640773da2_19 e :=
  conflict_iff _ _
example : tests check_9a8640773da2_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第二十二条（节选）　派遣的志愿者无法继续从事志愿服务活动时，应当及时告知志愿服务组织，并办理交接手续。
条件下的两项义务
-/
def check_9a8640773da2_22 : Branch := ⟨.dd, "派遣的志愿者无法继续从事志愿服务活动时", "", "及时告知志愿服务组织", "办理交接手续"⟩
theorem rule_9a8640773da2_22 (e) :
    evaluate check_9a8640773da2_22 e = .opposed ↔ Violated check_9a8640773da2_22 e :=
  conflict_iff _ _
example : tests check_9a8640773da2_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第十六条（节选）　对不符合条件的，应当书面通知申请人并说明理由。
分句条件义务
-/
def check_0dc05f45e9b9_16 : Branch := ⟨.d, "对不符合条件的", "", "书面通知申请人并说明理由", ""⟩
theorem rule_0dc05f45e9b9_16 (e) :
    evaluate check_0dc05f45e9b9_16 e = .opposed ↔ Violated check_0dc05f45e9b9_16 e :=
  conflict_iff _ _
example : tests check_0dc05f45e9b9_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第三十四条（节选）　企业事业单位为推介、宣传产品等经营活动需要组织旅游的，应当通过依法设立的旅行社进行，不得自行开展旅游活动从事旅行社业务。
条件下的义务与禁止
-/
def check_115f71d614de_34 : Branch := ⟨.db, "企业事业单位为推介、宣传产品等经营活动需要组织旅游的", "", "通过依法设立的旅行社进行", "自行开展旅游活动从事旅行社业务"⟩
theorem rule_115f71d614de_34 (e) :
    evaluate check_115f71d614de_34 e = .opposed ↔ Violated check_115f71d614de_34 e :=
  conflict_iff _ _
example : tests check_115f71d614de_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第十六条（节选）　变更许可事项的，应当向作出许可决定的省无线电主管部门或者其派出机构办理变更手续。
分句条件义务
-/
def check_7b73e7fdc556_16 : Branch := ⟨.d, "变更许可事项的", "", "向作出许可决定的省无线电主管部门或者其派出机构办理变更手续", ""⟩
theorem rule_7b73e7fdc556_16 (e) :
    evaluate check_7b73e7fdc556_16 e = .opposed ↔ Violated check_7b73e7fdc556_16 e :=
  conflict_iff _ _
example : tests check_7b73e7fdc556_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第三十六条（节选）　在市场监管执法中发现违法生产、销售无线电发射设备的，应当及时向省无线电主管部门或者其派出机构通报。
分句条件义务
-/
def check_7b73e7fdc556_36 : Branch := ⟨.d, "在市场监管执法中发现违法生产、销售无线电发射设备的", "", "及时向省无线电主管部门或者其派出机构通报", ""⟩
theorem rule_7b73e7fdc556_36 (e) :
    evaluate check_7b73e7fdc556_36 e = .opposed ↔ Violated check_7b73e7fdc556_36 e :=
  conflict_iff _ _
example : tests check_7b73e7fdc556_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第十五条（节选）　单位和个人发现森林、林木、林业植物及其产品发生林业有害生物危害时，应当及时报告当地县级林业行政主管部门，并按照有关规定予以奖励。
条件下的两项义务
-/
def check_c71534bd0c83_15 : Branch := ⟨.dd, "单位和个人发现森林、林木、林业植物及其产品发生林业有害生物危害时", "", "及时报告当地县级林业行政主管部门", "按照有关规定予以奖励"⟩
theorem rule_c71534bd0c83_15 (e) :
    evaluate check_c71534bd0c83_15 e = .opposed ↔ Violated check_c71534bd0c83_15 e :=
  conflict_iff _ _
example : tests check_c71534bd0c83_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第三十六条（节选）　发生林业有害生物灾害时，林业生产经营单位或者个人、管护单位应当按照林业行政主管部门的要求，及时开展除治工作。
分句条件义务
-/
def check_c71534bd0c83_36 : Branch := ⟨.d, "发生林业有害生物灾害时", "林业生产经营单位或者个人、管护单位", "按照林业行政主管部门的要求，及时开展除治工作", ""⟩
theorem rule_c71534bd0c83_36 (e) :
    evaluate check_c71534bd0c83_36 e = .opposed ↔ Violated check_c71534bd0c83_36 e :=
  conflict_iff _ _
example : tests check_c71534bd0c83_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第十二条（节选）　档案中介服务机构注册登记后，应当向注册机关所在地的档案行政管理部门备案，并接受档案行政管理部门的监督和指导。
条件下的两项义务
-/
def check_39788490fa08_12 : Branch := ⟨.dd, "档案中介服务机构注册登记后", "", "向注册机关所在地的档案行政管理部门备案", "接受档案行政管理部门的监督和指导"⟩
theorem rule_39788490fa08_12 (e) :
    evaluate check_39788490fa08_12 e = .opposed ↔ Violated check_39788490fa08_12 e :=
  conflict_iff _ _
example : tests check_39788490fa08_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第二十二条（节选）　国家档案馆接受社会组织和个人捐赠档案的，应当对捐赠者颁发捐赠证书，并给予奖励。
条件下的两项义务
-/
def check_39788490fa08_22 : Branch := ⟨.dd, "国家档案馆接受社会组织和个人捐赠档案的", "", "对捐赠者颁发捐赠证书", "给予奖励"⟩
theorem rule_39788490fa08_22 (e) :
    evaluate check_39788490fa08_22 e = .opposed ↔ Violated check_39788490fa08_22 e :=
  conflict_iff _ _
example : tests check_39788490fa08_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第十七条（节选）　确需占用林地的，应当按照有关规定由县级以上林业主管部门审核同意，依法办理相关用地审批手续。
分句条件义务
-/
def check_d5a3e04a9e1a_17 : Branch := ⟨.d, "确需占用林地的", "", "按照有关规定由县级以上林业主管部门审核同意，依法办理相关用地审批手续", ""⟩
theorem rule_d5a3e04a9e1a_17 (e) :
    evaluate check_d5a3e04a9e1a_17 e = .opposed ↔ Violated check_d5a3e04a9e1a_17 e :=
  conflict_iff _ _
example : tests check_d5a3e04a9e1a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第十七条（节选）　民办学校学生入学后提出退学的，学校应当按照省有关主管部门的规定，办理退学、退费手续。
分句条件义务
-/
def check_87562f6119c7_17 : Branch := ⟨.d, "民办学校学生入学后提出退学的", "学校", "按照省有关主管部门的规定，办理退学、退费手续", ""⟩
theorem rule_87562f6119c7_17 (e) :
    evaluate check_87562f6119c7_17 e = .opposed ↔ Violated check_87562f6119c7_17 e :=
  conflict_iff _ _
example : tests check_87562f6119c7_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第二十三条（节选）　县级人民政府与民办学校签订承担普惠性学前教育、义务教育或者其他公共教育任务委托协议的，应当根据相关教育阶段的委托协议，拨付相应的教育经费。
分句条件义务
-/
def check_87562f6119c7_23 : Branch := ⟨.d, "县级人民政府与民办学校签订承担普惠性学前教育、义务教育或者其他公共教育任务委托协议的", "", "根据相关教育阶段的委托协议，拨付相应的教育经费", ""⟩
theorem rule_87562f6119c7_23 (e) :
    evaluate check_87562f6119c7_23 e = .opposed ↔ Violated check_87562f6119c7_23 e :=
  conflict_iff _ _
example : tests check_87562f6119c7_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第二十六条（节选）　民办学校终止时，应当依照国家有关法律、法规的规定进行财务清算，依法处置剩余资产。
分句条件义务
-/
def check_87562f6119c7_26 : Branch := ⟨.d, "民办学校终止时", "", "依照国家有关法律、法规的规定进行财务清算，依法处置剩余资产", ""⟩
theorem rule_87562f6119c7_26 (e) :
    evaluate check_87562f6119c7_26 e = .opposed ↔ Violated check_87562f6119c7_26 e :=
  conflict_iff _ _
example : tests check_87562f6119c7_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第十七条（节选）　确需跨年度实施的，应当明确年度阶段性目标及完成时限。
分句条件义务
-/
def check_5eb254539494_17 : Branch := ⟨.d, "确需跨年度实施的", "", "明确年度阶段性目标及完成时限", ""⟩
theorem rule_5eb254539494_17 (e) :
    evaluate check_5eb254539494_17 e = .opposed ↔ Violated check_5eb254539494_17 e :=
  conflict_iff _ _
example : tests check_5eb254539494_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第二十一条（节选）　县（市、区）人民代表大会常务委员会、乡（镇）人民代表大会主席团在民生实事项目实施情况监督工作中发现问题的，应当向本级人民政府、有关部门提出整改意见建议；
分句条件义务
-/
def check_5eb254539494_21 : Branch := ⟨.d, "县（市、区）人民代表大会常务委员会、乡（镇）人民代表大会主席团在民生实事项目实施情况监督工作中发现问题的", "", "向本级人民政府、有关部门提出整改意见建议", ""⟩
theorem rule_5eb254539494_21 (e) :
    evaluate check_5eb254539494_21 e = .opposed ↔ Violated check_5eb254539494_21 e :=
  conflict_iff _ _
example : tests check_5eb254539494_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第三十九条（节选）　在暴雨（雪）、道路结冰、冰冻、冻雨、大雾、大风、雷电等突发气象灾害严重影响交通安全时，应当依法采取相应管制措施，并为受困人员提供基本生活保障。
条件下的两项义务
-/
def check_12e4d23439a2_39 : Branch := ⟨.dd, "在暴雨（雪）、道路结冰、冰冻、冻雨、大雾、大风、雷电等突发气象灾害严重影响交通安全时", "", "依法采取相应管制措施", "为受困人员提供基本生活保障"⟩
theorem rule_12e4d23439a2_39 (e) :
    evaluate check_12e4d23439a2_39 e = .opposed ↔ Violated check_12e4d23439a2_39 e :=
  conflict_iff _ _
example : tests check_12e4d23439a2_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第九条（节选）　水行政主管部门收到举报后，应当及时查处，并将查处情况向举报人反馈。
条件下的两项义务
-/
def check_882d21ad74e2_9 : Branch := ⟨.dd, "水行政主管部门收到举报后", "", "及时查处", "将查处情况向举报人反馈"⟩
theorem rule_882d21ad74e2_9 (e) :
    evaluate check_882d21ad74e2_9 e = .opposed ↔ Violated check_882d21ad74e2_9 e :=
  conflict_iff _ _
example : tests check_882d21ad74e2_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二十六条（节选）　确因国家发展战略和国计民生需要建设的，应当进行科学论证，并依法办理审批手续。
条件下的两项义务
-/
def check_882d21ad74e2_26 : Branch := ⟨.dd, "确因国家发展战略和国计民生需要建设的", "", "进行科学论证", "依法办理审批手续"⟩
theorem rule_882d21ad74e2_26 (e) :
    evaluate check_882d21ad74e2_26 e = .opposed ↔ Violated check_882d21ad74e2_26 e :=
  conflict_iff _ _
example : tests check_882d21ad74e2_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第四十七条（节选）　单位之间、个人之间、单位和个人之间发生水土流失纠纷的，应当协商解决；
分句条件义务
-/
def check_882d21ad74e2_47 : Branch := ⟨.d, "单位之间、个人之间、单位和个人之间发生水土流失纠纷的", "", "协商解决", ""⟩
theorem rule_882d21ad74e2_47 (e) :
    evaluate check_882d21ad74e2_47 e = .opposed ↔ Violated check_882d21ad74e2_47 e :=
  conflict_iff _ _
example : tests check_882d21ad74e2_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第十五条（节选）　在施工中造成水工程其他损坏的，应当采取补救措施，并赔偿相应的损失。
条件下的两项义务
-/
def check_7b5cea3799a4_15 : Branch := ⟨.dd, "在施工中造成水工程其他损坏的", "", "采取补救措施", "赔偿相应的损失"⟩
theorem rule_7b5cea3799a4_15 (e) :
    evaluate check_7b5cea3799a4_15 e = .opposed ↔ Violated check_7b5cea3799a4_15 e :=
  conflict_iff _ _
example : tests check_7b5cea3799a4_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第九条（节选）　建设项目竣工后，建设单位应当按照国家规定组织竣工验收；
分句条件义务
-/
def check_6a6d80b280cc_9 : Branch := ⟨.d, "建设项目竣工后", "建设单位", "按照国家规定组织竣工验收", ""⟩
theorem rule_6a6d80b280cc_9 (e) :
    evaluate check_6a6d80b280cc_9 e = .opposed ↔ Violated check_6a6d80b280cc_9 e :=
  conflict_iff _ _
example : tests check_6a6d80b280cc_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第二十四条（节选）　需要办理船舶转籍的，船舶所有人应当到原船籍港所在地设区的市级交通运输主管部门办理船籍港变更登记，并持原船籍港所在地设区的市级交通运输主管部门出具的转籍证明文件到新船舶登记港所在地设区的市级交通运输主管部门办理转籍登记。
条件下的两项义务
-/
def check_6a6d80b280cc_24 : Branch := ⟨.dd, "需要办理船舶转籍的", "船舶所有人", "到原船籍港所在地设区的市级交通运输主管部门办理船籍港变更登记", "持原船籍港所在地设区的市级交通运输主管部门出具的转籍证明文件到新船舶登记港所在地设区的市级交通运输主管部门办理转籍登记"⟩
theorem rule_6a6d80b280cc_24 (e) :
    evaluate check_6a6d80b280cc_24 e = .opposed ↔ Violated check_6a6d80b280cc_24 e :=
  conflict_iff _ _
example : tests check_6a6d80b280cc_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第十条（节选）　建设项目单体处理的，应当与建设项目同时设计、同时施工、同时投入使用。
分句条件义务
-/
def check_57107dad1d56_10 : Branch := ⟨.d, "建设项目单体处理的", "", "与建设项目同时设计、同时施工、同时投入使用", ""⟩
theorem rule_57107dad1d56_10 (e) :
    evaluate check_57107dad1d56_10 e = .opposed ↔ Violated check_57107dad1d56_10 e :=
  conflict_iff _ _
example : tests check_57107dad1d56_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第十条（节选）　建设单位在施工期间损坏防洪工程、观测、管理等设施的，应当负责修复；
分句条件义务
-/
def check_5ad3c0fecc48_10 : Branch := ⟨.d, "建设单位在施工期间损坏防洪工程、观测、管理等设施的", "", "负责修复", ""⟩
theorem rule_5ad3c0fecc48_10 (e) :
    evaluate check_5ad3c0fecc48_10 e = .opposed ↔ Violated check_5ad3c0fecc48_10 e :=
  conflict_iff _ _
example : tests check_5ad3c0fecc48_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第十九条（节选）　不能自行组织护送的，应当委托作出行政许可决定的交通运输主管部门进行护送，并承担所需费用。
条件下的两项义务
-/
def check_11747e6df200_19 : Branch := ⟨.dd, "不能自行组织护送的", "", "委托作出行政许可决定的交通运输主管部门进行护送", "承担所需费用"⟩
theorem rule_11747e6df200_19 (e) :
    evaluate check_11747e6df200_19 e = .opposed ↔ Violated check_11747e6df200_19 e :=
  conflict_iff _ _
example : tests check_11747e6df200_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第二十四条（节选）　当事人有异议的，执法人员应当将超限超载车辆引导至邻近的固定超限超载检测站或者指定的卸货场，按照检测磅秤复检结果进行处理。
分句条件义务
-/
def check_11747e6df200_24 : Branch := ⟨.d, "当事人有异议的", "执法人员", "将超限超载车辆引导至邻近的固定超限超载检测站或者指定的卸货场，按照检测磅秤复检结果进行处理", ""⟩
theorem rule_11747e6df200_24 (e) :
    evaluate check_11747e6df200_24 e = .opposed ↔ Violated check_11747e6df200_24 e :=
  conflict_iff _ _
example : tests check_11747e6df200_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第十一条（节选）　测绘成果属于基础测绘成果的，应当汇交测绘成果副本；
分句条件义务
-/
def check_089c427b2d2f_11 : Branch := ⟨.d, "测绘成果属于基础测绘成果的", "", "汇交测绘成果副本", ""⟩
theorem rule_089c427b2d2f_11 (e) :
    evaluate check_089c427b2d2f_11 e = .opposed ↔ Violated check_089c427b2d2f_11 e :=
  conflict_iff _ _
example : tests check_089c427b2d2f_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第十五条（节选）　利用属于国家秘密测绘成果的，应当履行法定手续；
分句条件义务
-/
def check_089c427b2d2f_15 : Branch := ⟨.d, "利用属于国家秘密测绘成果的", "", "履行法定手续", ""⟩
theorem rule_089c427b2d2f_15 (e) :
    evaluate check_089c427b2d2f_15 e = .opposed ↔ Violated check_089c427b2d2f_15 e :=
  conflict_iff _ _
example : tests check_089c427b2d2f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第五条（节选）　向外国的组织或者个人及外商投资企业提供测绘地理信息服务的，应当遵守有关法律、法规的规定，不得涉及国家秘密和危害国家安全。
条件下的义务与禁止
-/
def check_e5abfe534a05_5 : Branch := ⟨.db, "向外国的组织或者个人及外商投资企业提供测绘地理信息服务的", "", "遵守有关法律、法规的规定", "涉及国家秘密和危害国家安全"⟩
theorem rule_e5abfe534a05_5 (e) :
    evaluate check_e5abfe534a05_5 e = .opposed ↔ Violated check_e5abfe534a05_5 e :=
  conflict_iff _ _
example : tests check_e5abfe534a05_5 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第三十二条（节选）　测绘地理信息主管部门在履行互联网地图监督管理职责中,发现互联网地图存在较大安全风险或者发生安全事件的，应当及时移送网信部门查处。
分句条件义务
-/
def check_e5abfe534a05_32 : Branch := ⟨.d, "测绘地理信息主管部门在履行互联网地图监督管理职责中,发现互联网地图存在较大安全风险或者发生安全事件的", "", "及时移送网信部门查处", ""⟩
theorem rule_e5abfe534a05_32 (e) :
    evaluate check_e5abfe534a05_32 e = .opposed ↔ Violated check_e5abfe534a05_32 e :=
  conflict_iff _ _
example : tests check_e5abfe534a05_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第六条（节选）　在制定行业规则时，应当体现对消费者合法权益的保护。
分句条件义务
-/
def check_79513a30ca8f_6 : Branch := ⟨.d, "在制定行业规则时", "", "体现对消费者合法权益的保护", ""⟩
theorem rule_79513a30ca8f_6 (e) :
    evaluate check_79513a30ca8f_6 e = .opposed ↔ Violated check_79513a30ca8f_6 e :=
  conflict_iff _ _
example : tests check_79513a30ca8f_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第八条（节选）　没有强制性标准的，应当符合安全、卫生要求。
分句条件义务
-/
def check_79513a30ca8f_8 : Branch := ⟨.d, "没有强制性标准的", "", "符合安全、卫生要求", ""⟩
theorem rule_79513a30ca8f_8 (e) :
    evaluate check_79513a30ca8f_8 e = .opposed ↔ Violated check_79513a30ca8f_8 e :=
  conflict_iff _ _
example : tests check_79513a30ca8f_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第二十条（节选）　经营者销售存在瑕疵的商品、样品时，应当在醒目位置标明，并在购货凭证上注明。
条件下的两项义务
-/
def check_79513a30ca8f_20 : Branch := ⟨.dd, "经营者销售存在瑕疵的商品、样品时", "", "在醒目位置标明", "在购货凭证上注明"⟩
theorem rule_79513a30ca8f_20 (e) :
    evaluate check_79513a30ca8f_20 e = .opposed ↔ Violated check_79513a30ca8f_20 e :=
  conflict_iff _ _
example : tests check_79513a30ca8f_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第二十四条（节选）　经营者不能即时出具的，应当按照与消费者约定的时间、地点送交消费者，因此产生的合理费用由经营者承担。
分句条件义务
-/
def check_79513a30ca8f_24 : Branch := ⟨.d, "经营者不能即时出具的", "", "按照与消费者约定的时间、地点送交消费者，因此产生的合理费用由经营者承担", ""⟩
theorem rule_79513a30ca8f_24 (e) :
    evaluate check_79513a30ca8f_24 e = .opposed ↔ Violated check_79513a30ca8f_24 e :=
  conflict_iff _ _
example : tests check_79513a30ca8f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第三十五条（节选）　公用事业的经营者因消费者未支付费用等原因停止提供商品或者服务的，应当事先告知消费者，并给予消费者必要的准备时间。
条件下的两项义务
-/
def check_79513a30ca8f_35 : Branch := ⟨.dd, "公用事业的经营者因消费者未支付费用等原因停止提供商品或者服务的", "", "事先告知消费者", "给予消费者必要的准备时间"⟩
theorem rule_79513a30ca8f_35 (e) :
    evaluate check_79513a30ca8f_35 e = .opposed ↔ Violated check_79513a30ca8f_35 e :=
  conflict_iff _ _
example : tests check_79513a30ca8f_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第三十六条（节选）　承办婚宴等活动时，不得限定消费者接受指定的婚庆公司或者其他服务公司的服务。
分句条件禁止
-/
def check_79513a30ca8f_36 : Branch := ⟨.b, "承办婚宴等活动时", "", "限定消费者接受指定的婚庆公司或者其他服务公司的服务", ""⟩
theorem rule_79513a30ca8f_36 (e) :
    evaluate check_79513a30ca8f_36 e = .opposed ↔ Violated check_79513a30ca8f_36 e :=
  conflict_iff _ _
example : tests check_79513a30ca8f_36 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第三十八条（节选）　电信业务经营者发现单位或者个人通过电信网络传输涉嫌诈骗或者其他违法活动信息的，应当保存相关记录和证据，并及时向有关行政主管部门报告。
条件下的两项义务
-/
def check_79513a30ca8f_38 : Branch := ⟨.dd, "电信业务经营者发现单位或者个人通过电信网络传输涉嫌诈骗或者其他违法活动信息的", "", "保存相关记录和证据", "及时向有关行政主管部门报告"⟩
theorem rule_79513a30ca8f_38 (e) :
    evaluate check_79513a30ca8f_38 e = .opposed ↔ Violated check_79513a30ca8f_38 e :=
  conflict_iff _ _
example : tests check_79513a30ca8f_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第四十二条（节选）　旅游经营者应当按照约定的时间、线路、景点、交通工具、食宿标准、价格等提供旅游服务，不得强迫或者变相强迫消费者购买商品接受服务。
义务与禁止
-/
def check_79513a30ca8f_42 : Branch := ⟨.db, "", "旅游经营者", "按照约定的时间、线路、景点、交通工具、食宿标准、价格等提供旅游服务", "强迫或者变相强迫消费者购买商品接受服务"⟩
theorem rule_79513a30ca8f_42 (e) :
    evaluate check_79513a30ca8f_42 e = .opposed ↔ Violated check_79513a30ca8f_42 e :=
  conflict_iff _ _
example : tests check_79513a30ca8f_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第六十八条（节选）　无法鉴定、检测的，有关鉴定、检测机构应当书面说明理由。
分句条件义务
-/
def check_79513a30ca8f_68 : Branch := ⟨.d, "无法鉴定、检测的", "有关鉴定、检测机构", "书面说明理由", ""⟩
theorem rule_79513a30ca8f_68 (e) :
    evaluate check_79513a30ca8f_68 e = .opposed ↔ Violated check_79513a30ca8f_68 e :=
  conflict_iff _ _
example : tests check_79513a30ca8f_68 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第七十五条（节选）　经营者侵害消费者的人格尊严、侵犯消费者人身自由或者侵害消费者个人信息依法得到保护的权利的，应当停止侵害、恢复名誉、消除影响、赔礼道歉，并赔偿损失。
条件下的两项义务
-/
def check_79513a30ca8f_75 : Branch := ⟨.dd, "经营者侵害消费者的人格尊严、侵犯消费者人身自由或者侵害消费者个人信息依法得到保护的权利的", "", "停止侵害、恢复名誉、消除影响、赔礼道歉", "赔偿损失"⟩
theorem rule_79513a30ca8f_75 (e) :
    evaluate check_79513a30ca8f_75 e = .opposed ↔ Violated check_79513a30ca8f_75 e :=
  conflict_iff _ _
example : tests check_79513a30ca8f_75 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第五十三条（节选）　涉及航道的，应当征求交通运输主管部门意见；
分句条件义务
-/
def check_872bf1468634_53 : Branch := ⟨.d, "涉及航道的", "", "征求交通运输主管部门意见", ""⟩
theorem rule_872bf1468634_53 (e) :
    evaluate check_872bf1468634_53 e = .opposed ↔ Violated check_872bf1468634_53 e :=
  conflict_iff _ _
example : tests check_872bf1468634_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第十五条（节选）　湿地保护规划需要调整的，应当征求有关单位、专家和公众的意见，并按照原批准程序办理。
条件下的两项义务
-/
def check_ec8e9484c4d5_15 : Branch := ⟨.dd, "湿地保护规划需要调整的", "", "征求有关单位、专家和公众的意见", "按照原批准程序办理"⟩
theorem rule_ec8e9484c4d5_15 (e) :
    evaluate check_ec8e9484c4d5_15 e = .opposed ↔ Violated check_ec8e9484c4d5_15 e :=
  conflict_iff _ _
example : tests check_ec8e9484c4d5_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第十八条（节选）　涉及一般湿地的，应当征求设区的市林业主管部门的意见；
分句条件义务
-/
def check_ec8e9484c4d5_18 : Branch := ⟨.d, "涉及一般湿地的", "", "征求设区的市林业主管部门的意见", ""⟩
theorem rule_ec8e9484c4d5_18 (e) :
    evaluate check_ec8e9484c4d5_18 e = .opposed ↔ Violated check_ec8e9484c4d5_18 e :=
  conflict_iff _ _
example : tests check_ec8e9484c4d5_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第二十条（节选）　没有条件恢复、重建的，应当按照国家有关规定缴纳湿地恢复费。
分句条件义务
-/
def check_ec8e9484c4d5_20 : Branch := ⟨.d, "没有条件恢复、重建的", "", "按照国家有关规定缴纳湿地恢复费", ""⟩
theorem rule_ec8e9484c4d5_20 (e) :
    evaluate check_ec8e9484c4d5_20 e = .opposed ↔ Violated check_ec8e9484c4d5_20 e :=
  conflict_iff _ _
example : tests check_ec8e9484c4d5_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第十二条（节选）　省人民政府及其有关主管部门在编制能源产业发展规划和矿产资源开发规划时，应当按照本省国土空间规划、生态环境保护规划以及生态环境分区管控方案，合理确定煤炭、石油、天然气开发区域、规模和强度。
分句条件义务
-/
def check_92a292533651_12 : Branch := ⟨.d, "省人民政府及其有关主管部门在编制能源产业发展规划和矿产资源开发规划时", "", "按照本省国土空间规划、生态环境保护规划以及生态环境分区管控方案，合理确定煤炭、石油、天然气开发区域、规模和强度", ""⟩
theorem rule_92a292533651_12 (e) :
    evaluate check_92a292533651_12 e = .opposed ↔ Violated check_92a292533651_12 e :=
  conflict_iff _ _
example : tests check_92a292533651_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第十六条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_92a292533651_16 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_92a292533651_16 (e) :
    evaluate check_92a292533651_16 e = .opposed ↔ Violated check_92a292533651_16 e :=
  conflict_iff _ _
example : tests check_92a292533651_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第二十八条（节选）　煤炭、石油、天然气开发单位应当严格执行国家和本省有关规定，不得将危险废物交由不具备资质的单位和个人收集、贮存、运输、利用和处置。
义务与禁止
-/
def check_92a292533651_28 : Branch := ⟨.db, "", "煤炭、石油、天然气开发单位", "严格执行国家和本省有关规定", "将危险废物交由不具备资质的单位和个人收集、贮存、运输、利用和处置"⟩
theorem rule_92a292533651_28 (e) :
    evaluate check_92a292533651_28 e = .opposed ↔ Violated check_92a292533651_28 e :=
  conflict_iff _ _
example : tests check_92a292533651_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第三十五条（节选）　突发环境事件应急处置工作结束后，有关人民政府应当立即组织评估事件造成的生态环境影响和损失，并及时将评估结果向社会公布。
条件下的两项义务
-/
def check_92a292533651_35 : Branch := ⟨.dd, "突发环境事件应急处置工作结束后", "有关人民政府", "立即组织评估事件造成的生态环境影响和损失", "及时将评估结果向社会公布"⟩
theorem rule_92a292533651_35 (e) :
    evaluate check_92a292533651_35 e = .opposed ↔ Violated check_92a292533651_35 e :=
  conflict_iff _ _
example : tests check_92a292533651_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第三十九条（节选）　有关单位和个人应当配合监督检查，不得拒绝、妨碍监督检查人员依法履行职责。
义务与禁止
-/
def check_5a07a741cbbe_39 : Branch := ⟨.db, "", "有关单位和个人", "配合监督检查", "拒绝、妨碍监督检查人员依法履行职责"⟩
theorem rule_5a07a741cbbe_39 (e) :
    evaluate check_5a07a741cbbe_39 e = .opposed ↔ Violated check_5a07a741cbbe_39 e :=
  conflict_iff _ _
example : tests check_5a07a741cbbe_39 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第四十二条（节选）　燃气管理部门或者消防救援机构接到事故隐患报告后，应当通知燃气经营企业；
分句条件义务
-/
def check_5a07a741cbbe_42 : Branch := ⟨.d, "燃气管理部门或者消防救援机构接到事故隐患报告后", "", "通知燃气经营企业", ""⟩
theorem rule_5a07a741cbbe_42 (e) :
    evaluate check_5a07a741cbbe_42 e = .opposed ↔ Violated check_5a07a741cbbe_42 e :=
  conflict_iff _ _
example : tests check_5a07a741cbbe_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第八十条（节选）　物业服务区域内共有部分、共用设施设备维修养护时，相关业主或者使用人应当予以配合；
分句条件义务
-/
def check_8fbd45f5ed53_80 : Branch := ⟨.d, "物业服务区域内共有部分、共用设施设备维修养护时", "相关业主或者使用人", "予以配合", ""⟩
theorem rule_8fbd45f5ed53_80 (e) :
    evaluate check_8fbd45f5ed53_80 e = .opposed ↔ Violated check_8fbd45f5ed53_80 e :=
  conflict_iff _ _
example : tests check_8fbd45f5ed53_80 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第八十三条（节选）　物业服务区域内依法配建的人民防空工程平时用作停车位的，应当优先向业主出租，不得出售、附赠。
条件下的义务与禁止
-/
def check_8fbd45f5ed53_83 : Branch := ⟨.db, "物业服务区域内依法配建的人民防空工程平时用作停车位的", "", "优先向业主出租", "出售、附赠"⟩
theorem rule_8fbd45f5ed53_83 (e) :
    evaluate check_8fbd45f5ed53_83 e = .opposed ↔ Violated check_8fbd45f5ed53_83 e :=
  conflict_iff _ _
example : tests check_8fbd45f5ed53_83 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第二十八条（节选）　特种设备检验检测机构从事特种设备能效测试的，应当具有相关的检验检测仪器、设备和专业技术人员，并向省特种设备安全监督管理部门备案。
条件下的两项义务
-/
def check_0d63188a0bfd_28 : Branch := ⟨.dd, "特种设备检验检测机构从事特种设备能效测试的", "", "具有相关的检验检测仪器、设备和专业技术人员", "向省特种设备安全监督管理部门备案"⟩
theorem rule_0d63188a0bfd_28 (e) :
    evaluate check_0d63188a0bfd_28 e = .opposed ↔ Violated check_0d63188a0bfd_28 e :=
  conflict_iff _ _
example : tests check_0d63188a0bfd_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第二十九条（节选）　有关单位和个人应当为检验检测和能效测试工作提供必要的条件，不得拒绝检验检测机构依法开展的检验检测和能效测试。
义务与禁止
-/
def check_0d63188a0bfd_29 : Branch := ⟨.db, "", "有关单位和个人", "为检验检测和能效测试工作提供必要的条件", "拒绝检验检测机构依法开展的检验检测和能效测试"⟩
theorem rule_0d63188a0bfd_29 (e) :
    evaluate check_0d63188a0bfd_29 e = .opposed ↔ Violated check_0d63188a0bfd_29 e :=
  conflict_iff _ _
example : tests check_0d63188a0bfd_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第三十条（节选）　特种设备检验检测机构发现特种设备存在严重事故隐患或者能耗严重超标的，应当及时告知特种设备使用单位，并立即向该设备登记的特种设备安全监督管理部门报告。
条件下的两项义务
-/
def check_0d63188a0bfd_30 : Branch := ⟨.dd, "特种设备检验检测机构发现特种设备存在严重事故隐患或者能耗严重超标的", "", "及时告知特种设备使用单位", "立即向该设备登记的特种设备安全监督管理部门报告"⟩
theorem rule_0d63188a0bfd_30 (e) :
    evaluate check_0d63188a0bfd_30 e = .opposed ↔ Violated check_0d63188a0bfd_30 e :=
  conflict_iff _ _
example : tests check_0d63188a0bfd_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第十四条（节选）　发现生态环境监测行为涉嫌犯罪的，应当依法及时做好案件移送、信息通报等工作。
分句条件义务
-/
def check_459b02bc5b9d_14 : Branch := ⟨.d, "发现生态环境监测行为涉嫌犯罪的", "", "依法及时做好案件移送、信息通报等工作", ""⟩
theorem rule_459b02bc5b9d_14 (e) :
    evaluate check_459b02bc5b9d_14 e = .opposed ↔ Violated check_459b02bc5b9d_14 e :=
  conflict_iff _ _
example : tests check_459b02bc5b9d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第十六条（节选）　确有必要关闭、闲置或者拆除的，应当经所在地设区的市、县（市、区）环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_8c4495325ef9_16 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经所在地设区的市、县（市、区）环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_8c4495325ef9_16 (e) :
    evaluate check_8c4495325ef9_16 e = .opposed ↔ Violated check_8c4495325ef9_16 e :=
  conflict_iff _ _
example : tests check_8c4495325ef9_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第二十九条（节选）　对拒不分类的，应当及时报告所在地环境卫生主管部门。
分句条件义务
-/
def check_8c4495325ef9_29 : Branch := ⟨.d, "对拒不分类的", "", "及时报告所在地环境卫生主管部门", ""⟩
theorem rule_8c4495325ef9_29 (e) :
    evaluate check_8c4495325ef9_29 e = .opposed ↔ Violated check_8c4495325ef9_29 e :=
  conflict_iff _ _
example : tests check_8c4495325ef9_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第十三条（节选）　任何单位和个人应当遵守国务院《电力设施保护条例》第十三条、第十四条、第十五条、第十六条和第十八条的规定，不得危害发电设施、变电设施、电力线路设施和危害电力设施建设。
义务与禁止
-/
def check_4fd6db380f87_13 : Branch := ⟨.db, "", "任何单位和个人", "遵守国务院《电力设施保护条例》第十三条、第十四条、第十五条、第十六条和第十八条的规定", "危害发电设施、变电设施、电力线路设施和危害电力设施建设"⟩
theorem rule_4fd6db380f87_13 (e) :
    evaluate check_4fd6db380f87_13 e = .opposed ↔ Violated check_4fd6db380f87_13 e :=
  conflict_iff _ _
example : tests check_4fd6db380f87_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第十四条（节选）　涉及相关部门的，应当征求相关部门的意见。
分句条件义务
-/
def check_4fd6db380f87_14 : Branch := ⟨.d, "涉及相关部门的", "", "征求相关部门的意见", ""⟩
theorem rule_4fd6db380f87_14 (e) :
    evaluate check_4fd6db380f87_14 e = .opposed ↔ Violated check_4fd6db380f87_14 e :=
  conflict_iff _ _
example : tests check_4fd6db380f87_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第四十五条（节选）　县级以上畜牧兽医主管部门发现畜禽屠宰厂（场）不再具备法律法规规定条件的，应当责令停业整顿，并限期整改；
条件下的两项义务
-/
def check_68a00af2e0b4_45 : Branch := ⟨.dd, "县级以上畜牧兽医主管部门发现畜禽屠宰厂（场）不再具备法律法规规定条件的", "", "责令停业整顿", "限期整改"⟩
theorem rule_68a00af2e0b4_45 (e) :
    evaluate check_68a00af2e0b4_45 e = .opposed ↔ Violated check_68a00af2e0b4_45 e :=
  conflict_iff _ _
example : tests check_68a00af2e0b4_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第二十八条（节选）　县级以上知识产权主管部门、负有知识产权保护职责的部门在查处涉嫌知识产权违法行为时，当事人应当予以协助、配合，不得拒绝、阻挠。
条件下的义务与禁止
-/
def check_4c67cd539f8b_28 : Branch := ⟨.db, "县级以上知识产权主管部门、负有知识产权保护职责的部门在查处涉嫌知识产权违法行为时", "当事人", "予以协助、配合", "拒绝、阻挠"⟩
theorem rule_4c67cd539f8b_28 (e) :
    evaluate check_4c67cd539f8b_28 e = .opposed ↔ Violated check_4c67cd539f8b_28 e :=
  conflict_iff _ _
example : tests check_4c67cd539f8b_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第五十条（节选）　政府投资项目、政府采购和招标投标等活动涉及知识产权的，有关主管部门应当要求参加活动的单位和个人提交未侵犯他人知识产权的书面承诺，并在签订协议时约定违背承诺的责任。
条件下的两项义务
-/
def check_4c67cd539f8b_50 : Branch := ⟨.dd, "政府投资项目、政府采购和招标投标等活动涉及知识产权的", "有关主管部门", "要求参加活动的单位和个人提交未侵犯他人知识产权的书面承诺", "在签订协议时约定违背承诺的责任"⟩
theorem rule_4c67cd539f8b_50 (e) :
    evaluate check_4c67cd539f8b_50 e = .opposed ↔ Violated check_4c67cd539f8b_50 e :=
  conflict_iff _ _
example : tests check_4c67cd539f8b_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第二十二条（节选）　逾期仍达不到治理要求的，应当依法拆除、搬迁。
分句条件义务
-/
def check_e26d9d33de57_22 : Branch := ⟨.d, "逾期仍达不到治理要求的", "", "依法拆除、搬迁", ""⟩
theorem rule_e26d9d33de57_22 (e) :
    evaluate check_e26d9d33de57_22 e = .opposed ↔ Violated check_e26d9d33de57_22 e :=
  conflict_iff _ _
example : tests check_e26d9d33de57_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第十六条（节选）　经批准分期缴纳探矿权价款的，应当在规定的期限内缴纳。
分句条件义务
-/
def check_eca64a133a9b_16 : Branch := ⟨.d, "经批准分期缴纳探矿权价款的", "", "在规定的期限内缴纳", ""⟩
theorem rule_eca64a133a9b_16 (e) :
    evaluate check_eca64a133a9b_16 e = .opposed ↔ Violated check_eca64a133a9b_16 e :=
  conflict_iff _ _
example : tests check_eca64a133a9b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第二十条（节选）　探矿权人完成勘查工作后，应当按照国家和省人民政府有关规定，向省人民政府自然资源行政主管部门汇交地质勘查成果资料。
分句条件义务
-/
def check_eca64a133a9b_20 : Branch := ⟨.d, "探矿权人完成勘查工作后", "", "按照国家和省人民政府有关规定，向省人民政府自然资源行政主管部门汇交地质勘查成果资料", ""⟩
theorem rule_eca64a133a9b_20 (e) :
    evaluate check_eca64a133a9b_20 e = .opposed ↔ Violated check_eca64a133a9b_20 e :=
  conflict_iff _ _
example : tests check_eca64a133a9b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第六十五条（节选）　在本省行政区域内从事区域性的地质、矿产、地球物理、地球化学、遥感地质、水文地质、工程地质、环境地质调查工作的，应当在开展调查工作前向省人民政府自然资源行政主管部门登记备案，领取地质调查证。
分句条件义务
-/
def check_eca64a133a9b_65 : Branch := ⟨.d, "在本省行政区域内从事区域性的地质、矿产、地球物理、地球化学、遥感地质、水文地质、工程地质、环境地质调查工作的", "", "在开展调查工作前向省人民政府自然资源行政主管部门登记备案，领取地质调查证", ""⟩
theorem rule_eca64a133a9b_65 (e) :
    evaluate check_eca64a133a9b_65 e = .opposed ↔ Violated check_eca64a133a9b_65 e :=
  conflict_iff _ _
example : tests check_eca64a133a9b_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第十条（节选）　各级人民政府及其有关部门应当履行向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_4f2315f8572f_10 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "履行向市场主体依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_4f2315f8572f_10 (e) :
    evaluate check_4f2315f8572f_10 e = .opposed ↔ Violated check_4f2315f8572f_10 e :=
  conflict_iff _ _
example : tests check_4f2315f8572f_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第四十条（节选）　向信用主体提供相关服务的，不得将该服务与信用信息采集相捆绑，强迫或者变相强迫信用主体提供与该服务无关的信用信息。
分句条件禁止
-/
def check_4f2315f8572f_40 : Branch := ⟨.b, "向信用主体提供相关服务的", "", "将该服务与信用信息采集相捆绑，强迫或者变相强迫信用主体提供与该服务无关的信用信息", ""⟩
theorem rule_4f2315f8572f_40 (e) :
    evaluate check_4f2315f8572f_40 e = .opposed ↔ Violated check_4f2315f8572f_40 e :=
  conflict_iff _ _
example : tests check_4f2315f8572f_40 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第九条（节选）　秦始皇陵保护机构应当依法管理和使用接受捐赠的财产，不得挪作他用。
义务与禁止
-/
def check_b8971c3d0208_9 : Branch := ⟨.db, "", "秦始皇陵保护机构", "依法管理和使用接受捐赠的财产", "挪作他用"⟩
theorem rule_b8971c3d0208_9 (e) :
    evaluate check_b8971c3d0208_9 e = .opposed ↔ Violated check_b8971c3d0208_9 e :=
  conflict_iff _ _
example : tests check_b8971c3d0208_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第十八条（节选）　股东转让股份时，应当向企业申报，并办理过户手续。
条件下的两项义务
-/
def check_10fc39ce3a38_18 : Branch := ⟨.dd, "股东转让股份时", "", "向企业申报", "办理过户手续"⟩
theorem rule_10fc39ce3a38_18 (e) :
    evaluate check_10fc39ce3a38_18 e = .opposed ↔ Violated check_10fc39ce3a38_18 e :=
  conflict_iff _ _
example : tests check_10fc39ce3a38_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第三十六条（节选）　未达成清偿债务协议或者未提供相应担保的，企业不得合并或者分立。
分句条件禁止
-/
def check_10fc39ce3a38_36 : Branch := ⟨.b, "未达成清偿债务协议或者未提供相应担保的", "企业", "合并或者分立", ""⟩
theorem rule_10fc39ce3a38_36 (e) :
    evaluate check_10fc39ce3a38_36 e = .opposed ↔ Violated check_10fc39ce3a38_36 e :=
  conflict_iff _ _
example : tests check_10fc39ce3a38_36 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第六十五条（节选）　给劳动者造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_cd25b39cb4e5_65 : Branch := ⟨.d, "给劳动者造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_cd25b39cb4e5_65 (e) :
    evaluate check_cd25b39cb4e5_65 e = .opposed ↔ Violated check_cd25b39cb4e5_65 e :=
  conflict_iff _ _
example : tests check_cd25b39cb4e5_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第九条（节选）　省属单位申请设立收费项目的，应当由省行政主管部门向省财政部门和价格主管部门提出；
分句条件义务
-/
def check_3a6329e2eed0_9 : Branch := ⟨.d, "省属单位申请设立收费项目的", "", "由省行政主管部门向省财政部门和价格主管部门提出", ""⟩
theorem rule_3a6329e2eed0_9 (e) :
    evaluate check_3a6329e2eed0_9 e = .opposed ↔ Violated check_3a6329e2eed0_9 e :=
  conflict_iff _ _
example : tests check_3a6329e2eed0_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第十一条（节选）　省财政部门、价格主管部门收到设立收费项目或者制定、调整收费标准的申请后，应当对申请材料进行审查；
分句条件义务
-/
def check_3a6329e2eed0_11 : Branch := ⟨.d, "省财政部门、价格主管部门收到设立收费项目或者制定、调整收费标准的申请后", "", "对申请材料进行审查", ""⟩
theorem rule_3a6329e2eed0_11 (e) :
    evaluate check_3a6329e2eed0_11 e = .opposed ↔ Violated check_3a6329e2eed0_11 e :=
  conflict_iff _ _
example : tests check_3a6329e2eed0_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第二十七条（节选）　收费单位及其收费人员必须依法收费、文明收费，不得滥用职权、徇私舞弊、谋取私利。
义务与禁止
-/
def check_3a6329e2eed0_27 : Branch := ⟨.db, "", "收费单位及其收费人员", "依法收费、文明收费", "滥用职权、徇私舞弊、谋取私利"⟩
theorem rule_3a6329e2eed0_27 (e) :
    evaluate check_3a6329e2eed0_27 e = .opposed ↔ Violated check_3a6329e2eed0_27 e :=
  conflict_iff _ _
example : tests check_3a6329e2eed0_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第十九条（节选）　投诉举报事项属于行政复议、行政诉讼受案范围的，应当告知投诉举报人按照法定途径解决；
分句条件义务
-/
def check_7a14496b584e_19 : Branch := ⟨.d, "投诉举报事项属于行政复议、行政诉讼受案范围的", "", "告知投诉举报人按照法定途径解决", ""⟩
theorem rule_7a14496b584e_19 (e) :
    evaluate check_7a14496b584e_19 e = .opposed ↔ Violated check_7a14496b584e_19 e :=
  conflict_iff _ _
example : tests check_7a14496b584e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第十六条（节选）　对符合条件拟录用为辅警的，应当依法签订劳动合同，确定双方的权利和义务。
分句条件义务
-/
def check_e4fbd3fe73ca_16 : Branch := ⟨.d, "对符合条件拟录用为辅警的", "", "依法签订劳动合同，确定双方的权利和义务", ""⟩
theorem rule_e4fbd3fe73ca_16 (e) :
    evaluate check_e4fbd3fe73ca_16 e = .opposed ↔ Violated check_e4fbd3fe73ca_16 e :=
  conflict_iff _ _
example : tests check_e4fbd3fe73ca_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第二十三条（节选）　质量检验机构应当在《计量认证合格证书》界定的质量检验能力范围内从事检验活动，并应当向委托方明示。
两项明确义务
-/
def check_de5a51cdc7f9_23 : Branch := ⟨.dd, "", "质量检验机构", "在《计量认证合格证书》界定的质量检验能力范围内从事检验活动", "向委托方明示"⟩
theorem rule_de5a51cdc7f9_23 (e) :
    evaluate check_de5a51cdc7f9_23 e = .opposed ↔ Violated check_de5a51cdc7f9_23 e :=
  conflict_iff _ _
example : tests check_de5a51cdc7f9_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第二十四条（节选）　质量检验机构应当在行政管理部门颁发的资质确认证书界定的质量检验项目范围内从事检验活动，并应当向委托方明示。
两项明确义务
-/
def check_de5a51cdc7f9_24 : Branch := ⟨.dd, "", "质量检验机构", "在行政管理部门颁发的资质确认证书界定的质量检验项目范围内从事检验活动", "向委托方明示"⟩
theorem rule_de5a51cdc7f9_24 (e) :
    evaluate check_de5a51cdc7f9_24 e = .opposed ↔ Violated check_de5a51cdc7f9_24 e :=
  conflict_iff _ _
example : tests check_de5a51cdc7f9_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第二十八条（节选）　国家未作规定的，应当制定科学合理的抽样方案。
分句条件义务
-/
def check_de5a51cdc7f9_28 : Branch := ⟨.d, "国家未作规定的", "", "制定科学合理的抽样方案", ""⟩
theorem rule_de5a51cdc7f9_28 (e) :
    evaluate check_de5a51cdc7f9_28 e = .opposed ↔ Violated check_de5a51cdc7f9_28 e :=
  conflict_iff _ _
example : tests check_de5a51cdc7f9_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第三十六条（节选）　有关行政管理部门在监督检查中发现质量检验机构已不符合计量认证条件或者资质确认条件的，应当责令其限期整改；
分句条件义务
-/
def check_de5a51cdc7f9_36 : Branch := ⟨.d, "有关行政管理部门在监督检查中发现质量检验机构已不符合计量认证条件或者资质确认条件的", "", "责令其限期整改", ""⟩
theorem rule_de5a51cdc7f9_36 (e) :
    evaluate check_de5a51cdc7f9_36 e = .opposed ↔ Violated check_de5a51cdc7f9_36 e :=
  conflict_iff _ _
example : tests check_de5a51cdc7f9_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第十条（节选）　邮政企业应当保证邮政设施的正常使用，不得擅自改变邮政设施的使用性质。
义务与禁止
-/
def check_1dd78c77459d_10 : Branch := ⟨.db, "", "邮政企业", "保证邮政设施的正常使用", "擅自改变邮政设施的使用性质"⟩
theorem rule_1dd78c77459d_10 (e) :
    evaluate check_1dd78c77459d_10 e = .opposed ↔ Violated check_1dd78c77459d_10 e :=
  conflict_iff _ _
example : tests check_1dd78c77459d_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第十九条（节选）　未经省邮政管理部门批准，邮政企业不得停止办理或者限制办理邮政普遍服务业务；
分句条件禁止
-/
def check_1dd78c77459d_19 : Branch := ⟨.b, "未经省邮政管理部门批准", "邮政企业", "停止办理或者限制办理邮政普遍服务业务", ""⟩
theorem rule_1dd78c77459d_19 (e) :
    evaluate check_1dd78c77459d_19 e = .opposed ↔ Violated check_1dd78c77459d_19 e :=
  conflict_iff _ _
example : tests check_1dd78c77459d_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第二十五条（节选）　单位收发人员、村邮站代办员接收邮件时，应当面核对、签收，并负责邮件的保管、转交；
条件下的两项义务
-/
def check_1dd78c77459d_25 : Branch := ⟨.dd, "单位收发人员、村邮站代办员接收邮件时", "", "面核对、签收", "负责邮件的保管、转交"⟩
theorem rule_1dd78c77459d_25 (e) :
    evaluate check_1dd78c77459d_25 e = .opposed ↔ Violated check_1dd78c77459d_25 e :=
  conflict_iff _ _
example : tests check_1dd78c77459d_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第三十一条（节选）　运邮车辆发生重大交通事故的，公安机关交通管理部门应当迅速通知邮政企业，并协助保护邮件安全。
条件下的两项义务
-/
def check_1dd78c77459d_31 : Branch := ⟨.dd, "运邮车辆发生重大交通事故的", "公安机关交通管理部门", "迅速通知邮政企业", "协助保护邮件安全"⟩
theorem rule_1dd78c77459d_31 (e) :
    evaluate check_1dd78c77459d_31 e = .opposed ↔ Violated check_1dd78c77459d_31 e :=
  conflict_iff _ _
example : tests check_1dd78c77459d_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第三十七条（节选）　快递企业设立分支机构或者合并、分立的，应当向省邮政管理部门备案，并按规定提交有关材料；
条件下的两项义务
-/
def check_1dd78c77459d_37 : Branch := ⟨.dd, "快递企业设立分支机构或者合并、分立的", "", "向省邮政管理部门备案", "按规定提交有关材料"⟩
theorem rule_1dd78c77459d_37 (e) :
    evaluate check_1dd78c77459d_37 e = .opposed ↔ Violated check_1dd78c77459d_37 e :=
  conflict_iff _ _
example : tests check_1dd78c77459d_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第十九条（节选）　生态环境主管部门在审批生态环境影响报告书时，应当征求野生植物保护主管部门的意见。
分句条件义务
-/
def check_dfa9e110d150_19 : Branch := ⟨.d, "生态环境主管部门在审批生态环境影响报告书时", "", "征求野生植物保护主管部门的意见", ""⟩
theorem rule_dfa9e110d150_19 (e) :
    evaluate check_dfa9e110d150_19 e = .opposed ↔ Violated check_dfa9e110d150_19 e :=
  conflict_iff _ _
example : tests check_dfa9e110d150_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第二十三条（节选）　出售、收购国家二级保护野生植物和省重点保护野生植物的，应当向所在地县级野生植物保护主管部门提交书面申请，内容包括出售或者收购的野生植物种类、数量、来源、用途等。
分句条件义务
-/
def check_dfa9e110d150_23 : Branch := ⟨.d, "出售、收购国家二级保护野生植物和省重点保护野生植物的", "", "向所在地县级野生植物保护主管部门提交书面申请，内容包括出售或者收购的野生植物种类、数量、来源、用途等", ""⟩
theorem rule_dfa9e110d150_23 (e) :
    evaluate check_dfa9e110d150_23 e = .opposed ↔ Violated check_dfa9e110d150_23 e :=
  conflict_iff _ _
example : tests check_dfa9e110d150_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省防灾避险人员安全转移规定》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a235c7908f5
原文节选
第四条（节选）　特别紧急情况发生时，村民委员会、居民委员会应当立即启动应急预案，并及时向乡（镇）人民政府、街道办事处报告。
条件下的两项义务
-/
def check_566e97c064b0_4 : Branch := ⟨.dd, "特别紧急情况发生时", "村民委员会、居民委员会", "立即启动应急预案", "及时向乡（镇）人民政府、街道办事处报告"⟩
theorem rule_566e97c064b0_4 (e) :
    evaluate check_566e97c064b0_4 e = .opposed ↔ Violated check_566e97c064b0_4 e :=
  conflict_iff _ _
example : tests check_566e97c064b0_4 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第六十条（节选）　地震灾害紧急救援队伍实施救援时，应当根据实际情况，首先对倒塌建筑物、构筑物压埋人员实施救援。
分句条件义务
-/
def check_0e4ea36d8450_60 : Branch := ⟨.d, "地震灾害紧急救援队伍实施救援时", "", "根据实际情况，首先对倒塌建筑物、构筑物压埋人员实施救援", ""⟩
theorem rule_0e4ea36d8450_60 (e) :
    evaluate check_0e4ea36d8450_60 e = .opposed ↔ Violated check_0e4ea36d8450_60 e :=
  conflict_iff _ _
example : tests check_0e4ea36d8450_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第六十八条（节选）　县级以上人民政府及有关部门在办理地震灾后恢复重建项目的规划、用地、建设施工等行政审批事项时，应当按照方便群众、简化手续、提高效率的原则，依法及时予以办理。
分句条件义务
-/
def check_0e4ea36d8450_68 : Branch := ⟨.d, "县级以上人民政府及有关部门在办理地震灾后恢复重建项目的规划、用地、建设施工等行政审批事项时", "", "按照方便群众、简化手续、提高效率的原则，依法及时予以办理", ""⟩
theorem rule_0e4ea36d8450_68 (e) :
    evaluate check_0e4ea36d8450_68 e = .opposed ↔ Violated check_0e4ea36d8450_68 e :=
  conflict_iff _ _
example : tests check_0e4ea36d8450_68 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第十一条（节选）　县级以上人民政府财政部门在编制预算草案前，应当会同本级人民代表大会财政经济委员会和常务委员会预算工作机构召开座谈会,就预算编制的指导思想、基本原则、收支政策、支出重点等向本级人大代表通报，并听取意见。
条件下的两项义务
-/
def check_6fa6cdae210a_11 : Branch := ⟨.dd, "县级以上人民政府财政部门在编制预算草案前", "", "会同本级人民代表大会财政经济委员会和常务委员会预算工作机构召开座谈会,就预算编制的指导思想、基本原则、收支政策、支出重点等向本级人大代表通报", "听取意见"⟩
theorem rule_6fa6cdae210a_11 (e) :
    evaluate check_6fa6cdae210a_11 e = .opposed ↔ Violated check_6fa6cdae210a_11 e :=
  conflict_iff _ _
example : tests check_6fa6cdae210a_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第二十一条（节选）　县级以上人民代表大会批准本级预算后，本级人民政府财政部门应当将批复的本级人民政府各部门预算和下达下级人民政府的转移支付预算，抄送本级人民代表大会财政经济委员会和常务委员会预算工作机构。
分句条件义务
-/
def check_6fa6cdae210a_21 : Branch := ⟨.d, "县级以上人民代表大会批准本级预算后", "本级人民政府财政部门", "将批复的本级人民政府各部门预算和下达下级人民政府的转移支付预算，抄送本级人民代表大会财政经济委员会和常务委员会预算工作机构", ""⟩
theorem rule_6fa6cdae210a_21 (e) :
    evaluate check_6fa6cdae210a_21 e = .opposed ↔ Violated check_6fa6cdae210a_21 e :=
  conflict_iff _ _
example : tests check_6fa6cdae210a_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第三十条（节选）　县级以上人民代表大会常务委员会会议审查预算调整方案时，省、设区的市人民代表大会财政经济委员会应当根据初步审查意见及财政部门反馈的处理情况，提出关于预算调整方案的审查结果报告；
分句条件义务
-/
def check_6fa6cdae210a_30 : Branch := ⟨.d, "县级以上人民代表大会常务委员会会议审查预算调整方案时", "省、设区的市人民代表大会财政经济委员会", "根据初步审查意见及财政部门反馈的处理情况，提出关于预算调整方案的审查结果报告", ""⟩
theorem rule_6fa6cdae210a_30 (e) :
    evaluate check_6fa6cdae210a_30 e = .opposed ↔ Violated check_6fa6cdae210a_30 e :=
  conflict_iff _ _
example : tests check_6fa6cdae210a_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第三十七条（节选）　县级以上人民代表大会常务委员会审查决算草案和决算报告时，省、设区的市人民代表大会财政经济委员会应当根据初步审查意见及财政部门反馈的处理情况，提出关于决算草案和决算报告的审查结果报告；
分句条件义务
-/
def check_6fa6cdae210a_37 : Branch := ⟨.d, "县级以上人民代表大会常务委员会审查决算草案和决算报告时", "省、设区的市人民代表大会财政经济委员会", "根据初步审查意见及财政部门反馈的处理情况，提出关于决算草案和决算报告的审查结果报告", ""⟩
theorem rule_6fa6cdae210a_37 (e) :
    evaluate check_6fa6cdae210a_37 e = .opposed ↔ Violated check_6fa6cdae210a_37 e :=
  conflict_iff _ _
example : tests check_6fa6cdae210a_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第四十三条（节选）　县级以上人民政府审计机关在制定年度预算执行审计项目计划时，应当征求本级人民代表大会财政经济委员会和常务委员会预算工作机构的意见，并将计划正式文本抄送本级人民代表大会财政经济委员会和常务委员会预算工作机构。
条件下的两项义务
-/
def check_6fa6cdae210a_43 : Branch := ⟨.dd, "县级以上人民政府审计机关在制定年度预算执行审计项目计划时", "", "征求本级人民代表大会财政经济委员会和常务委员会预算工作机构的意见", "将计划正式文本抄送本级人民代表大会财政经济委员会和常务委员会预算工作机构"⟩
theorem rule_6fa6cdae210a_43 (e) :
    evaluate check_6fa6cdae210a_43 e = .opposed ↔ Violated check_6fa6cdae210a_43 e :=
  conflict_iff _ _
example : tests check_6fa6cdae210a_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第五十二条（节选）　县级以上人民政府出台事关本行政区域内经济社会发展全局、涉及群众切身利益的重大财税政策前，应当征求本级人民代表大会常务委员会的意见；
分句条件义务
-/
def check_6fa6cdae210a_52 : Branch := ⟨.d, "县级以上人民政府出台事关本行政区域内经济社会发展全局、涉及群众切身利益的重大财税政策前", "", "征求本级人民代表大会常务委员会的意见", ""⟩
theorem rule_6fa6cdae210a_52 (e) :
    evaluate check_6fa6cdae210a_52 e = .opposed ↔ Violated check_6fa6cdae210a_52 e :=
  conflict_iff _ _
example : tests check_6fa6cdae210a_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第二十四条（节选）　风景名胜区管理机构不得从事以营利为目的的经营活动，不得将规划、管理和监督等行政管理职能委托给企业或者个人行使。
两项禁止
-/
def check_d47ff023e80b_24 : Branch := ⟨.bb, "", "风景名胜区管理机构", "从事以营利为目的的经营活动", "将规划、管理和监督等行政管理职能委托给企业或者个人行使"⟩
theorem rule_d47ff023e80b_24 (e) :
    evaluate check_d47ff023e80b_24 e = .opposed ↔ Violated check_d47ff023e80b_24 e :=
  conflict_iff _ _
example : tests check_d47ff023e80b_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第十条（节选）　销售无包装的直接入口食品时，应当使用无毒、无害、清洁的器具。
分句条件义务
-/
def check_24bcf4fbd2f5_10 : Branch := ⟨.d, "销售无包装的直接入口食品时", "", "使用无毒、无害、清洁的器具", ""⟩
theorem rule_24bcf4fbd2f5_10 (e) :
    evaluate check_24bcf4fbd2f5_10 e = .opposed ↔ Violated check_24bcf4fbd2f5_10 e :=
  conflict_iff _ _
example : tests check_24bcf4fbd2f5_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第五十九条（节选）　造成严重后果的，其主要负责人应当引咎辞职。
分句条件义务
-/
def check_24bcf4fbd2f5_59 : Branch := ⟨.d, "造成严重后果的", "其主要负责人", "引咎辞职", ""⟩
theorem rule_24bcf4fbd2f5_59 (e) :
    evaluate check_24bcf4fbd2f5_59 e = .opposed ↔ Violated check_24bcf4fbd2f5_59 e :=
  conflict_iff _ _
example : tests check_24bcf4fbd2f5_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
