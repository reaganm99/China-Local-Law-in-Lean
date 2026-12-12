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

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第二十四条（节选）　在特定水域确有必要使用时，应当按照有关规定办理审批手续。
分句条件义务
-/
def check_10943c2a2fd2_24 : Branch := ⟨.d, "在特定水域确有必要使用时", "", "按照有关规定办理审批手续", ""⟩
theorem rule_10943c2a2fd2_24 (e) :
    evaluate check_10943c2a2fd2_24 e = .opposed ↔ Violated check_10943c2a2fd2_24 e :=
  conflict_iff _ _
example : tests check_10943c2a2fd2_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第十四条（节选）　印制者承接印制产品标识、标签、名优标志、认证标志、防伪标识、生产许可证（准产证）标志、条形码或者含以上标志（标识）的包装物、产品说明、铭牌时，应当查验有关合法的证明文件，并复印留存。
条件下的两项义务
-/
def check_6c9af649edd1_14 : Branch := ⟨.dd, "印制者承接印制产品标识、标签、名优标志、认证标志、防伪标识、生产许可证（准产证）标志、条形码或者含以上标志（标识）的包装物、产品说明、铭牌时", "", "查验有关合法的证明文件", "复印留存"⟩
theorem rule_6c9af649edd1_14 (e) :
    evaluate check_6c9af649edd1_14 e = .opposed ↔ Violated check_6c9af649edd1_14 e :=
  conflict_iff _ _
example : tests check_6c9af649edd1_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第十九条（节选）　市人大常委会会议表决前，拟任命人员应当到会与常委会组成人员见面，并作任职陈述。
条件下的两项义务
-/
def check_fd803b1c39d5_19 : Branch := ⟨.dd, "市人大常委会会议表决前", "拟任命人员", "到会与常委会组成人员见面", "作任职陈述"⟩
theorem rule_fd803b1c39d5_19 (e) :
    evaluate check_fd803b1c39d5_19 e = .opposed ↔ Violated check_fd803b1c39d5_19 e :=
  conflict_iff _ _
example : tests check_fd803b1c39d5_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第六条（节选）　市人民政府、市人民法院或者市人民检察院建议市人大常委会对有关法律、法规的实施情况进行检查的，应当在上一年十一月底前以书面报告的方式提出。
分句条件义务
-/
def check_f1fee392650e_6 : Branch := ⟨.d, "市人民政府、市人民法院或者市人民检察院建议市人大常委会对有关法律、法规的实施情况进行检查的", "", "在上一年十一月底前以书面报告的方式提出", ""⟩
theorem rule_f1fee392650e_6 (e) :
    evaluate check_f1fee392650e_6 e = .opposed ↔ Violated check_f1fee392650e_6 e :=
  conflict_iff _ _
example : tests check_f1fee392650e_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第十四条（节选）　执法检查组发现违法行为的，应当转交有关机关依法处理；
分句条件义务
-/
def check_f1fee392650e_14 : Branch := ⟨.d, "执法检查组发现违法行为的", "", "转交有关机关依法处理", ""⟩
theorem rule_f1fee392650e_14 (e) :
    evaluate check_f1fee392650e_14 e = .opposed ↔ Violated check_f1fee392650e_14 e :=
  conflict_iff _ _
example : tests check_f1fee392650e_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第二十三条（节选）　确需变更或者取消的，应当依法办理相关手续，及时向社会公布并告知参展单位、场馆单位及会展业主管部门。
分句条件义务
-/
def check_4043a63a668d_23 : Branch := ⟨.d, "确需变更或者取消的", "", "依法办理相关手续，及时向社会公布并告知参展单位、场馆单位及会展业主管部门", ""⟩
theorem rule_4043a63a668d_23 (e) :
    evaluate check_4043a63a668d_23 e = .opposed ↔ Violated check_4043a63a668d_23 e :=
  conflict_iff _ _
example : tests check_4043a63a668d_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第二十四条（节选）　住房租赁企业利用他人住房从事住房租赁经营的，应当按照规定设立住房租赁资金监管账户，并通过该账户办理住房租赁资金收付业务。
条件下的两项义务
-/
def check_5fd4f1b8ea7f_24 : Branch := ⟨.dd, "住房租赁企业利用他人住房从事住房租赁经营的", "", "按照规定设立住房租赁资金监管账户", "通过该账户办理住房租赁资金收付业务"⟩
theorem rule_5fd4f1b8ea7f_24 (e) :
    evaluate check_5fd4f1b8ea7f_24 e = .opposed ↔ Violated check_5fd4f1b8ea7f_24 e :=
  conflict_iff _ _
example : tests check_5fd4f1b8ea7f_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第三十条（节选）　镇人民政府、街道办事处、居（村）民委员会发现租赁住房中有违法行为的，应当及时进行劝阻、制止，并报告有关部门处理。
条件下的两项义务
-/
def check_5fd4f1b8ea7f_30 : Branch := ⟨.dd, "镇人民政府、街道办事处、居（村）民委员会发现租赁住房中有违法行为的", "", "及时进行劝阻、制止", "报告有关部门处理"⟩
theorem rule_5fd4f1b8ea7f_30 (e) :
    evaluate check_5fd4f1b8ea7f_30 e = .opposed ↔ Violated check_5fd4f1b8ea7f_30 e :=
  conflict_iff _ _
example : tests check_5fd4f1b8ea7f_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四十七条（节选）　对已建成且有条件的学校进行体育设施安全隔离改造的，市和县（市、区）教育、体育、财政、规划和自然资源、住建等部门应当给予支持和指导。
分句条件义务
-/
def check_96e70077625b_47 : Branch := ⟨.d, "对已建成且有条件的学校进行体育设施安全隔离改造的", "市和县（市、区）教育、体育、财政、规划和自然资源、住建等部门", "给予支持和指导", ""⟩
theorem rule_96e70077625b_47 (e) :
    evaluate check_96e70077625b_47 e = .opposed ↔ Violated check_96e70077625b_47 e :=
  conflict_iff _ _
example : tests check_96e70077625b_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第十二条（节选）　占用农用地的，应当依法办理农用地转用审批手续；
分句条件义务
-/
def check_2b41c3236617_12 : Branch := ⟨.d, "占用农用地的", "", "依法办理农用地转用审批手续", ""⟩
theorem rule_2b41c3236617_12 (e) :
    evaluate check_2b41c3236617_12 e = .opposed ↔ Violated check_2b41c3236617_12 e :=
  conflict_iff _ _
example : tests check_2b41c3236617_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第十八条（节选）　施工作业可能影响供水设施安全的，建设单位或者施工单位应当与供水单位商定相应的保护措施，并履行相应的安全保护义务。
条件下的两项义务
-/
def check_2b41c3236617_18 : Branch := ⟨.dd, "施工作业可能影响供水设施安全的", "建设单位或者施工单位", "与供水单位商定相应的保护措施", "履行相应的安全保护义务"⟩
theorem rule_2b41c3236617_18 (e) :
    evaluate check_2b41c3236617_18 e = .opposed ↔ Violated check_2b41c3236617_18 e :=
  conflict_iff _ _
example : tests check_2b41c3236617_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第三十四条（节选）　不具备相应水质检测能力的，应当委托有检测能力的机构进行检测。
分句条件义务
-/
def check_2b41c3236617_34 : Branch := ⟨.d, "不具备相应水质检测能力的", "", "委托有检测能力的机构进行检测", ""⟩
theorem rule_2b41c3236617_34 (e) :
    evaluate check_2b41c3236617_34 e = .opposed ↔ Violated check_2b41c3236617_34 e :=
  conflict_iff _ _
example : tests check_2b41c3236617_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第二十七条（节选）　旅游景区管理机构不得强制旅游者接受讲解服务，不得限制带团导游进行讲解活动。
两项禁止
-/
def check_81eb5e09953f_27 : Branch := ⟨.bb, "", "旅游景区管理机构", "强制旅游者接受讲解服务", "限制带团导游进行讲解活动"⟩
theorem rule_81eb5e09953f_27 (e) :
    evaluate check_81eb5e09953f_27 e = .opposed ↔ Violated check_81eb5e09953f_27 e :=
  conflict_iff _ _
example : tests check_81eb5e09953f_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第十三条（节选）　未出示的，不得向其销售烟草制品。
分句条件禁止
-/
def check_c70095156d47_13 : Branch := ⟨.b, "未出示的", "", "向其销售烟草制品", ""⟩
theorem rule_c70095156d47_13 (e) :
    evaluate check_c70095156d47_13 e = .opposed ↔ Violated check_c70095156d47_13 e :=
  conflict_iff _ _
example : tests check_c70095156d47_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第十一条（节选）　市和区（市）县人民政府在组织编制国土空间规划时，应当按照人均用地不少于0.1平方米的标准，分区分级设置养老服务设施。
分句条件义务
-/
def check_f429f881d0e9_11 : Branch := ⟨.d, "市和区（市）县人民政府在组织编制国土空间规划时", "", "按照人均用地不少于0.1平方米的标准，分区分级设置养老服务设施", ""⟩
theorem rule_f429f881d0e9_11 (e) :
    evaluate check_f429f881d0e9_11 e = .opposed ↔ Violated check_f429f881d0e9_11 e :=
  conflict_iff _ _
example : tests check_f429f881d0e9_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第十二条（节选）　已建成的居住（小）区无养老服务设施或者现有设施不能满足养老服务需要的，区（市）县人民政府应当按照社区养老服务设施规划，通过购置、置换、租赁等方式设置养老服务设施。
分句条件义务
-/
def check_f429f881d0e9_12 : Branch := ⟨.d, "已建成的居住（小）区无养老服务设施或者现有设施不能满足养老服务需要的", "区（市）县人民政府", "按照社区养老服务设施规划，通过购置、置换、租赁等方式设置养老服务设施", ""⟩
theorem rule_f429f881d0e9_12 (e) :
    evaluate check_f429f881d0e9_12 e = .opposed ↔ Violated check_f429f881d0e9_12 e :=
  conflict_iff _ _
example : tests check_f429f881d0e9_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第二十七条（节选）　备案信息发生变化的，应当及时办理变更手续。
分句条件义务
-/
def check_f429f881d0e9_27 : Branch := ⟨.d, "备案信息发生变化的", "", "及时办理变更手续", ""⟩
theorem rule_f429f881d0e9_27 (e) :
    evaluate check_f429f881d0e9_27 e = .opposed ↔ Violated check_f429f881d0e9_27 e :=
  conflict_iff _ _
example : tests check_f429f881d0e9_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第二十五条（节选）　在历史建筑上设置招牌、景观照明、空调外机、遮雨（阳）篷等外部设施的，应当符合历史建筑保护图则的要求，并与历史建筑的外部风貌相协调。
条件下的两项义务
-/
def check_25e98c4a04dc_25 : Branch := ⟨.dd, "在历史建筑上设置招牌、景观照明、空调外机、遮雨（阳）篷等外部设施的", "", "符合历史建筑保护图则的要求", "与历史建筑的外部风貌相协调"⟩
theorem rule_25e98c4a04dc_25 (e) :
    evaluate check_25e98c4a04dc_25 e = .opposed ↔ Violated check_25e98c4a04dc_25 e :=
  conflict_iff _ _
example : tests check_25e98c4a04dc_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第十八条（节选）　古树名木日常养护责任人发生变更的，应当向古树名木主管部门办理养护责任转移手续，重新签订养护责任书。
分句条件义务
-/
def check_986f4c53a5f9_18 : Branch := ⟨.d, "古树名木日常养护责任人发生变更的", "", "向古树名木主管部门办理养护责任转移手续，重新签订养护责任书", ""⟩
theorem rule_986f4c53a5f9_18 (e) :
    evaluate check_986f4c53a5f9_18 e = .opposed ↔ Violated check_986f4c53a5f9_18 e :=
  conflict_iff _ _
example : tests check_986f4c53a5f9_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第二十四条（节选）　建设项目影响古树名木正常生长的，建设单位应当在建设项目的选址、方案设计等环节采取避让措施；
分句条件义务
-/
def check_986f4c53a5f9_24 : Branch := ⟨.d, "建设项目影响古树名木正常生长的", "建设单位", "在建设项目的选址、方案设计等环节采取避让措施", ""⟩
theorem rule_986f4c53a5f9_24 (e) :
    evaluate check_986f4c53a5f9_24 e = .opposed ↔ Violated check_986f4c53a5f9_24 e :=
  conflict_iff _ _
example : tests check_986f4c53a5f9_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第二十九条（节选）　移植、砍伐城镇公共绿地上树木的，应当将移植、砍伐原因、株数及行政许可在现场公示，接受公众监督。
分句条件义务
-/
def check_09c8087cfe6e_29 : Branch := ⟨.d, "移植、砍伐城镇公共绿地上树木的", "", "将移植、砍伐原因、株数及行政许可在现场公示，接受公众监督", ""⟩
theorem rule_09c8087cfe6e_29 (e) :
    evaluate check_09c8087cfe6e_29 e = .opposed ↔ Violated check_09c8087cfe6e_29 e :=
  conflict_iff _ _
example : tests check_09c8087cfe6e_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二十四条（节选）　连通方案不符合规划条件要求的，规划和自然资源主管部门不得核发建设工程规划许可证。
分句条件禁止
-/
def check_0b453f2f8185_24 : Branch := ⟨.b, "连通方案不符合规划条件要求的", "规划和自然资源主管部门", "核发建设工程规划许可证", ""⟩
theorem rule_0b453f2f8185_24 (e) :
    evaluate check_0b453f2f8185_24 e = .opposed ↔ Violated check_0b453f2f8185_24 e :=
  conflict_iff _ _
example : tests check_0b453f2f8185_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第三十三条（节选）　突发事件发生时，应当立即采取应急处置措施，并向有关部门报告。
条件下的两项义务
-/
def check_0b453f2f8185_33 : Branch := ⟨.dd, "突发事件发生时", "", "立即采取应急处置措施", "向有关部门报告"⟩
theorem rule_0b453f2f8185_33 (e) :
    evaluate check_0b453f2f8185_33 e = .opposed ↔ Violated check_0b453f2f8185_33 e :=
  conflict_iff _ _
example : tests check_0b453f2f8185_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第十条（节选）　住建主管部门在项目竣工验收备案和发放商品房预售许可时，应当将项目业主取得的建筑物名称备案文件作为申请要件，并纳入办事指南对社会公开。
条件下的两项义务
-/
def check_9d4a7a2729ee_10 : Branch := ⟨.dd, "住建主管部门在项目竣工验收备案和发放商品房预售许可时", "", "将项目业主取得的建筑物名称备案文件作为申请要件", "纳入办事指南对社会公开"⟩
theorem rule_9d4a7a2729ee_10 (e) :
    evaluate check_9d4a7a2729ee_10 e = .opposed ↔ Violated check_9d4a7a2729ee_10 e :=
  conflict_iff _ _
example : tests check_9d4a7a2729ee_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第二十七条（节选）　提案人确不能按照年度立法计划确定的时间提出法规案的，应当作出书面说明，并会同有关专门委员会向主任会议报告。
条件下的两项义务
-/
def check_13842227fe27_27 : Branch := ⟨.dd, "提案人确不能按照年度立法计划确定的时间提出法规案的", "", "作出书面说明", "会同有关专门委员会向主任会议报告"⟩
theorem rule_13842227fe27_27 (e) :
    evaluate check_13842227fe27_27 e = .opposed ↔ Violated check_13842227fe27_27 e :=
  conflict_iff _ _
example : tests check_13842227fe27_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第四十五条（节选）　建设单位或个人在取得集体建设用地使用权批准文件后，应当依法申请乡村建设规划许可证，并按照法律、法规有关规定办理许可手续。
条件下的两项义务
-/
def check_e8fa2328d344_45 : Branch := ⟨.dd, "建设单位或个人在取得集体建设用地使用权批准文件后", "", "依法申请乡村建设规划许可证", "按照法律、法规有关规定办理许可手续"⟩
theorem rule_e8fa2328d344_45 (e) :
    evaluate check_e8fa2328d344_45 e = .opposed ↔ Violated check_e8fa2328d344_45 e :=
  conflict_iff _ _
example : tests check_e8fa2328d344_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第十九条（节选）　运营企业不得转让、出租、质押线路经营权，不得将线路经营权交与其他单位或者个人经营。
两项禁止
-/
def check_dcffcea8d02f_19 : Branch := ⟨.bb, "", "运营企业", "转让、出租、质押线路经营权", "将线路经营权交与其他单位或者个人经营"⟩
theorem rule_dcffcea8d02f_19 (e) :
    evaluate check_dcffcea8d02f_19 e = .opposed ↔ Violated check_dcffcea8d02f_19 e :=
  conflict_iff _ _
example : tests check_dcffcea8d02f_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第二十四条（节选）　运营企业应当按照核准的线路、站点、运营间隔、首末班次时间、票价等组织运营，不得擅自调整核准事项或者停止运营。
义务与禁止
-/
def check_dcffcea8d02f_24 : Branch := ⟨.db, "", "运营企业", "按照核准的线路、站点、运营间隔、首末班次时间、票价等组织运营", "擅自调整核准事项或者停止运营"⟩
theorem rule_dcffcea8d02f_24 (e) :
    evaluate check_dcffcea8d02f_24 e = .opposed ↔ Violated check_dcffcea8d02f_24 e :=
  conflict_iff _ _
example : tests check_dcffcea8d02f_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第十六条（节选）　确需修改的，不得缩小保护范围、减少城市景观风貌要素。
分句条件禁止
-/
def check_9bd4cf5abcf3_16 : Branch := ⟨.b, "确需修改的", "", "缩小保护范围、减少城市景观风貌要素", ""⟩
theorem rule_9bd4cf5abcf3_16 (e) :
    evaluate check_9bd4cf5abcf3_16 e = .opposed ↔ Violated check_9bd4cf5abcf3_16 e :=
  conflict_iff _ _
example : tests check_9bd4cf5abcf3_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第二十九条（节选）　任何单位或者个人不得擅自改变城市园林绿地使用性质，不得擅自占用城市园林绿地进行建设。
两项禁止
-/
def check_9bd4cf5abcf3_29 : Branch := ⟨.bb, "", "任何单位或者个人", "擅自改变城市园林绿地使用性质", "擅自占用城市园林绿地进行建设"⟩
theorem rule_9bd4cf5abcf3_29 (e) :
    evaluate check_9bd4cf5abcf3_29 e = .opposed ↔ Violated check_9bd4cf5abcf3_29 e :=
  conflict_iff _ _
example : tests check_9bd4cf5abcf3_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第三十九条（节选）　既有建筑风貌不符合城市景观风貌控制要求的，市和区（市）县人民政府应当进行统一规划，并依法进行改造。
条件下的两项义务
-/
def check_9bd4cf5abcf3_39 : Branch := ⟨.dd, "既有建筑风貌不符合城市景观风貌控制要求的", "市和区（市）县人民政府", "进行统一规划", "依法进行改造"⟩
theorem rule_9bd4cf5abcf3_39 (e) :
    evaluate check_9bd4cf5abcf3_39 e = .opposed ↔ Violated check_9bd4cf5abcf3_39 e :=
  conflict_iff _ _
example : tests check_9bd4cf5abcf3_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第十八条（节选）　国家机关、国有企业事业单位作为物业权利人的，应当主动进行城市更新；
分句条件义务
-/
def check_8b551e7085db_18 : Branch := ⟨.d, "国家机关、国有企业事业单位作为物业权利人的", "", "主动进行城市更新", ""⟩
theorem rule_8b551e7085db_18 (e) :
    evaluate check_8b551e7085db_18 e = .opposed ↔ Violated check_8b551e7085db_18 e :=
  conflict_iff _ _
example : tests check_8b551e7085db_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第二十二条（节选）　城市更新活动涉及城市历史文化遗产资源的，应当以保留原有历史风貌、地域文化、典型建构特色为基础，加强保护传承与活化利用。
分句条件义务
-/
def check_8b551e7085db_22 : Branch := ⟨.d, "城市更新活动涉及城市历史文化遗产资源的", "", "以保留原有历史风貌、地域文化、典型建构特色为基础，加强保护传承与活化利用", ""⟩
theorem rule_8b551e7085db_22 (e) :
    evaluate check_8b551e7085db_22 e = .opposed ↔ Violated check_8b551e7085db_22 e :=
  conflict_iff _ _
example : tests check_8b551e7085db_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第八条（节选）　管理部门接到举报投诉或者情况反映后，应当根据职责及时处理，并将处理结果予以反馈。
条件下的两项义务
-/
def check_3c7f56a488ab_8 : Branch := ⟨.dd, "管理部门接到举报投诉或者情况反映后", "", "根据职责及时处理", "将处理结果予以反馈"⟩
theorem rule_3c7f56a488ab_8 (e) :
    evaluate check_3c7f56a488ab_8 e = .opposed ↔ Violated check_3c7f56a488ab_8 e :=
  conflict_iff _ _
example : tests check_3c7f56a488ab_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第十六条（节选）　城市照明专项规划确定的重点建设区域内的国有建设用地使用权划拨或者出让时，城市照明主管部门应当在建设条件中明确城市照明相关要求，纳入国有建设用地划拨文件或者出让合同。
分句条件义务
-/
def check_3c7f56a488ab_16 : Branch := ⟨.d, "城市照明专项规划确定的重点建设区域内的国有建设用地使用权划拨或者出让时", "城市照明主管部门", "在建设条件中明确城市照明相关要求，纳入国有建设用地划拨文件或者出让合同", ""⟩
theorem rule_3c7f56a488ab_16 (e) :
    evaluate check_3c7f56a488ab_16 e = .opposed ↔ Violated check_3c7f56a488ab_16 e :=
  conflict_iff _ _
example : tests check_3c7f56a488ab_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第十七条（节选）　已建成的建（构）筑物需要增设景观照明设施的，应当按照城市照明规划及技术规范进行设计和施工，并接受城市照明主管部门的指导和监督。
条件下的两项义务
-/
def check_3c7f56a488ab_17 : Branch := ⟨.dd, "已建成的建（构）筑物需要增设景观照明设施的", "", "按照城市照明规划及技术规范进行设计和施工", "接受城市照明主管部门的指导和监督"⟩
theorem rule_3c7f56a488ab_17 (e) :
    evaluate check_3c7f56a488ab_17 e = .opposed ↔ Violated check_3c7f56a488ab_17 e :=
  conflict_iff _ _
example : tests check_3c7f56a488ab_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第十二条（节选）　市城市管理综合行政执法部门对区（市）县城市管理综合行政执法部门应当查处而未予查处的违法行为，应当责令其查处。
两项明确义务
-/
def check_0828bd8d83dc_12 : Branch := ⟨.dd, "", "市城市管理综合行政执法部门对区（市）县城市管理综合行政执法部门", "查处而未予查处的违法行为", "责令其查处"⟩
theorem rule_0828bd8d83dc_12 (e) :
    evaluate check_0828bd8d83dc_12 e = .opposed ↔ Violated check_0828bd8d83dc_12 e :=
  conflict_iff _ _
example : tests check_0828bd8d83dc_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第二十一条（节选）　当事人拒绝签名、盖章或者不在现场的，应当由无利害关系的见证人签名或者盖章；
分句条件义务
-/
def check_0828bd8d83dc_21 : Branch := ⟨.d, "当事人拒绝签名、盖章或者不在现场的", "", "由无利害关系的见证人签名或者盖章", ""⟩
theorem rule_0828bd8d83dc_21 (e) :
    evaluate check_0828bd8d83dc_21 e = .opposed ↔ Violated check_0828bd8d83dc_21 e :=
  conflict_iff _ _
example : tests check_0828bd8d83dc_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第二十六条（节选）　对于经调查核实没有违法行为或者不再需要采取查封、扣押措施以及其他符合法定解除查封、扣押情形的，应当及时作出解除查封、扣押措施的决定，并退还财物。
条件下的两项义务
-/
def check_0828bd8d83dc_26 : Branch := ⟨.dd, "对于经调查核实没有违法行为或者不再需要采取查封、扣押措施以及其他符合法定解除查封、扣押情形的", "", "及时作出解除查封、扣押措施的决定", "退还财物"⟩
theorem rule_0828bd8d83dc_26 (e) :
    evaluate check_0828bd8d83dc_26 e = .opposed ↔ Violated check_0828bd8d83dc_26 e :=
  conflict_iff _ _
example : tests check_0828bd8d83dc_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第三十六条（节选）　在城市轨道交通车站范围内设置商业设施、拍摄影视资料或者从事其他可能影响行车安全、客运服务活动的，应当符合有关规定，并经城市轨道交通运营单位同意。
条件下的两项义务
-/
def check_41d7b33bcc53_36 : Branch := ⟨.dd, "在城市轨道交通车站范围内设置商业设施、拍摄影视资料或者从事其他可能影响行车安全、客运服务活动的", "", "符合有关规定", "经城市轨道交通运营单位同意"⟩
theorem rule_41d7b33bcc53_36 (e) :
    evaluate check_41d7b33bcc53_36 e = .opposed ↔ Violated check_41d7b33bcc53_36 e :=
  conflict_iff _ _
example : tests check_41d7b33bcc53_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第五十条（节选）　突发事件发生后，市交通运输主管部门等相关部门应当根据突发事件的严重程度和影响范围，启动应急预案并组织实施。
分句条件义务
-/
def check_41d7b33bcc53_50 : Branch := ⟨.d, "突发事件发生后", "市交通运输主管部门等相关部门", "根据突发事件的严重程度和影响范围，启动应急预案并组织实施", ""⟩
theorem rule_41d7b33bcc53_50 (e) :
    evaluate check_41d7b33bcc53_50 e = .opposed ↔ Violated check_41d7b33bcc53_50 e :=
  conflict_iff _ _
example : tests check_41d7b33bcc53_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第二十五条（节选）　施工降水需排入雨水管网的，建设单位应当征得排水主管部门同意，并按照要求采取预处理措施后排放。
条件下的两项义务
-/
def check_c61c57343173_25 : Branch := ⟨.dd, "施工降水需排入雨水管网的", "建设单位", "征得排水主管部门同意", "按照要求采取预处理措施后排放"⟩
theorem rule_c61c57343173_25 (e) :
    evaluate check_c61c57343173_25 e = .opposed ↔ Violated check_c61c57343173_25 e :=
  conflict_iff _ _
example : tests check_c61c57343173_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第二十七条（节选）　非道路移动机械使用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的，应当保留购买凭证，并接受相关主管部门的监督检查。
条件下的两项义务
-/
def check_e5d34c41c2db_27 : Branch := ⟨.dd, "非道路移动机械使用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的", "", "保留购买凭证", "接受相关主管部门的监督检查"⟩
theorem rule_e5d34c41c2db_27 (e) :
    evaluate check_e5d34c41c2db_27 e = .opposed ↔ Violated check_e5d34c41c2db_27 e :=
  conflict_iff _ _
example : tests check_e5d34c41c2db_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三十四条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖；
分句条件义务
-/
def check_e5d34c41c2db_34 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_e5d34c41c2db_34 (e) :
    evaluate check_e5d34c41c2db_34 e = .opposed ↔ Violated check_e5d34c41c2db_34 e :=
  conflict_iff _ _
example : tests check_e5d34c41c2db_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三十六条（节选）　建设单位在商品住房或者商业用房销售过程中，应当对所销售的楼盘有无专用烟道进行告知、公示，并在销售合同中予以标注。
条件下的两项义务
-/
def check_e5d34c41c2db_36 : Branch := ⟨.dd, "建设单位在商品住房或者商业用房销售过程中", "", "对所销售的楼盘有无专用烟道进行告知、公示", "在销售合同中予以标注"⟩
theorem rule_e5d34c41c2db_36 (e) :
    evaluate check_e5d34c41c2db_36 e = .opposed ↔ Violated check_e5d34c41c2db_36 e :=
  conflict_iff _ _
example : tests check_e5d34c41c2db_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三十七条（节选）　在配套设立专用烟道的商住综合楼开设餐饮服务项目的，应当通过专用烟道排放油烟，不得封堵、改变专用烟道。
条件下的义务与禁止
-/
def check_e5d34c41c2db_37 : Branch := ⟨.db, "在配套设立专用烟道的商住综合楼开设餐饮服务项目的", "", "通过专用烟道排放油烟", "封堵、改变专用烟道"⟩
theorem rule_e5d34c41c2db_37 (e) :
    evaluate check_e5d34c41c2db_37 e = .opposed ↔ Violated check_e5d34c41c2db_37 e :=
  conflict_iff _ _
example : tests check_e5d34c41c2db_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第四十二条（节选）　在本市从事干洗经营项目的，应当使用具有净化回收装置的全封闭干洗机，不得使用开启式干洗机。
条件下的义务与禁止
-/
def check_e5d34c41c2db_42 : Branch := ⟨.db, "在本市从事干洗经营项目的", "", "使用具有净化回收装置的全封闭干洗机", "使用开启式干洗机"⟩
theorem rule_e5d34c41c2db_42 (e) :
    evaluate check_e5d34c41c2db_42 e = .opposed ↔ Violated check_e5d34c41c2db_42 e :=
  conflict_iff _ _
example : tests check_e5d34c41c2db_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第二十二条（节选）　被拐卖、绑架的妇女经解救回原籍后，镇（乡）人民政府或街道办事处和民政、卫生、人社等有关行政管理部门应当做好善后工作。
分句条件义务
-/
def check_02a158a1f9fd_22 : Branch := ⟨.d, "被拐卖、绑架的妇女经解救回原籍后", "镇（乡）人民政府或街道办事处和民政、卫生、人社等有关行政管理部门", "做好善后工作", ""⟩
theorem rule_02a158a1f9fd_22 (e) :
    evaluate check_02a158a1f9fd_22 e = .opposed ↔ Violated check_02a158a1f9fd_22 e :=
  conflict_iff _ _
example : tests check_02a158a1f9fd_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd
原文节选
第六条（节选）　主管机关接到集会、游行、示威申请书后，应当在申请举行时间的二日前，作出许可或者不许可的书面决定。
分句条件义务
-/
def check_d86a13c6cdcb_6 : Branch := ⟨.d, "主管机关接到集会、游行、示威申请书后", "", "在申请举行时间的二日前，作出许可或者不许可的书面决定", ""⟩
theorem rule_d86a13c6cdcb_6 (e) :
    evaluate check_d86a13c6cdcb_6 e = .opposed ↔ Violated check_d86a13c6cdcb_6 e :=
  conflict_iff _ _
example : tests check_d86a13c6cdcb_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第三十九条（节选）　因故取消的，应当及时告知相关预约服务平台。
分句条件义务
-/
def check_113683b3c590_39 : Branch := ⟨.d, "因故取消的", "", "及时告知相关预约服务平台", ""⟩
theorem rule_113683b3c590_39 (e) :
    evaluate check_113683b3c590_39 e = .opposed ↔ Violated check_113683b3c590_39 e :=
  conflict_iff _ _
example : tests check_113683b3c590_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第五十一条（节选）　两个以上交通运输主管部门因管辖权发生争议的，应当协商解决；
分句条件义务
-/
def check_113683b3c590_51 : Branch := ⟨.d, "两个以上交通运输主管部门因管辖权发生争议的", "", "协商解决", ""⟩
theorem rule_113683b3c590_51 (e) :
    evaluate check_113683b3c590_51 e = .opposed ↔ Violated check_113683b3c590_51 e :=
  conflict_iff _ _
example : tests check_113683b3c590_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第三十六条（节选）　临街经营场所的经营者应当保持周围环境卫生整洁，不得向街面倾倒、排放污水及其他废弃物。
义务与禁止
-/
def check_20990d653258_36 : Branch := ⟨.db, "", "临街经营场所的经营者", "保持周围环境卫生整洁", "向街面倾倒、排放污水及其他废弃物"⟩
theorem rule_20990d653258_36 (e) :
    evaluate check_20990d653258_36 e = .opposed ↔ Violated check_20990d653258_36 e :=
  conflict_iff _ _
example : tests check_20990d653258_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第四十条（节选）　粪便外溢时，责任人应当及时进行处理；
分句条件义务
-/
def check_20990d653258_40 : Branch := ⟨.d, "粪便外溢时", "责任人", "及时进行处理", ""⟩
theorem rule_20990d653258_40 (e) :
    evaluate check_20990d653258_40 e = .opposed ↔ Violated check_20990d653258_40 e :=
  conflict_iff _ _
example : tests check_20990d653258_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第七十条（节选）　当事人不在场的，城市管理部门应当在事后立即通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_20990d653258_70 : Branch := ⟨.dd, "当事人不在场的", "城市管理部门", "在事后立即通知当事人", "依法作出处理"⟩
theorem rule_20990d653258_70 (e) :
    evaluate check_20990d653258_70 e = .opposed ↔ Violated check_20990d653258_70 e :=
  conflict_iff _ _
example : tests check_20990d653258_70 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第十九条（节选）　建设工程开工前，施工单位应当组织完成施工现场的文明施工设施建设，并与住建主管部门签订《文明施工承诺书》。
条件下的两项义务
-/
def check_d299359a93b4_19 : Branch := ⟨.dd, "建设工程开工前", "施工单位", "组织完成施工现场的文明施工设施建设", "与住建主管部门签订《文明施工承诺书》"⟩
theorem rule_d299359a93b4_19 (e) :
    evaluate check_d299359a93b4_19 e = .opposed ↔ Violated check_d299359a93b4_19 e :=
  conflict_iff _ _
example : tests check_d299359a93b4_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第二十八条（节选）　在施工现场内使用、存储易燃、易爆危险品的，应当按照相关法律、法规、规章的规定，采取相应的消防措施。
分句条件义务
-/
def check_d299359a93b4_28 : Branch := ⟨.d, "在施工现场内使用、存储易燃、易爆危险品的", "", "按照相关法律、法规、规章的规定，采取相应的消防措施", ""⟩
theorem rule_d299359a93b4_28 (e) :
    evaluate check_d299359a93b4_28 e = .opposed ↔ Violated check_d299359a93b4_28 e :=
  conflict_iff _ _
example : tests check_d299359a93b4_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第十一条（节选）　志愿者组织在组织志愿服务活动时，应当对志愿者进行安全教育，并为权益受到侵害的志愿者提供必要的援助。
条件下的两项义务
-/
def check_f8cb3d6c8e7b_11 : Branch := ⟨.dd, "志愿者组织在组织志愿服务活动时", "", "对志愿者进行安全教育", "为权益受到侵害的志愿者提供必要的援助"⟩
theorem rule_f8cb3d6c8e7b_11 (e) :
    evaluate check_f8cb3d6c8e7b_11 e = .opposed ↔ Violated check_f8cb3d6c8e7b_11 e :=
  conflict_iff _ _
example : tests check_f8cb3d6c8e7b_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第六条（节选）　确需调整的，应当按照原审批程序报请批准。
分句条件义务
-/
def check_1d3a7abe210d_6 : Branch := ⟨.d, "确需调整的", "", "按照原审批程序报请批准", ""⟩
theorem rule_1d3a7abe210d_6 (e) :
    evaluate check_1d3a7abe210d_6 e = .opposed ↔ Violated check_1d3a7abe210d_6 e :=
  conflict_iff _ _
example : tests check_1d3a7abe210d_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第十五条（节选）　未经许可，任何单位和个人不得设置户外广告。
分句条件禁止
-/
def check_1d3a7abe210d_15 : Branch := ⟨.b, "未经许可", "任何单位和个人", "设置户外广告", ""⟩
theorem rule_1d3a7abe210d_15 (e) :
    evaluate check_1d3a7abe210d_15 e = .opposed ↔ Violated check_1d3a7abe210d_15 e :=
  conflict_iff _ _
example : tests check_1d3a7abe210d_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第三十二条（节选）　设置人歇业、被吊销营业执照或者被撤销的，应当自行拆除招牌，恢复附着物原状。
分句条件义务
-/
def check_1d3a7abe210d_32 : Branch := ⟨.d, "设置人歇业、被吊销营业执照或者被撤销的", "", "自行拆除招牌，恢复附着物原状", ""⟩
theorem rule_1d3a7abe210d_32 (e) :
    evaluate check_1d3a7abe210d_32 e = .opposed ↔ Violated check_1d3a7abe210d_32 e :=
  conflict_iff _ _
example : tests check_1d3a7abe210d_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第八条（节选）　新建房屋在交付使用前，开发建设单位应当向受让人提交房屋质量保证书、房屋使用说明书及其他有关文件，明确告知受让人房屋的基本情况、性能指标、使用与维护保养要求、保修范围和期限等事项。
分句条件义务
-/
def check_fdf4e9e1e583_8 : Branch := ⟨.d, "新建房屋在交付使用前", "开发建设单位", "向受让人提交房屋质量保证书、房屋使用说明书及其他有关文件，明确告知受让人房屋的基本情况、性能指标、使用与维护保养要求、保修范围和期限等事项", ""⟩
theorem rule_fdf4e9e1e583_8 (e) :
    evaluate check_fdf4e9e1e583_8 e = .opposed ↔ Violated check_fdf4e9e1e583_8 e :=
  conflict_iff _ _
example : tests check_fdf4e9e1e583_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第三十三条（节选）　在公共场所或者公共交通工具内实施不文明行为的，管理单位及其工作人员应当采取礼貌、合理、适度的方式予以劝导；
分句条件义务
-/
def check_fb6b8ec3676f_33 : Branch := ⟨.d, "在公共场所或者公共交通工具内实施不文明行为的", "管理单位及其工作人员", "采取礼貌、合理、适度的方式予以劝导", ""⟩
theorem rule_fb6b8ec3676f_33 (e) :
    evaluate check_fb6b8ec3676f_33 e = .opposed ↔ Violated check_fb6b8ec3676f_33 e :=
  conflict_iff _ _
example : tests check_fb6b8ec3676f_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第十五条（节选）　考古发掘单位需将出土文物留作标本的，应当按照有关规定办理批准手续。
分句条件义务
-/
def check_188a14e6b874_15 : Branch := ⟨.d, "考古发掘单位需将出土文物留作标本的", "", "按照有关规定办理批准手续", ""⟩
theorem rule_188a14e6b874_15 (e) :
    evaluate check_188a14e6b874_15 e = .opposed ↔ Violated check_188a14e6b874_15 e :=
  conflict_iff _ _
example : tests check_188a14e6b874_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第二十六条（节选）　单位或者个人需要直接取用水资源的，应当按照国家取水许可规定，向水行政主管部门申请办理取水许可证。
分句条件义务
-/
def check_a0564e1806c3_26 : Branch := ⟨.d, "单位或者个人需要直接取用水资源的", "", "按照国家取水许可规定，向水行政主管部门申请办理取水许可证", ""⟩
theorem rule_a0564e1806c3_26 (e) :
    evaluate check_a0564e1806c3_26 e = .opposed ↔ Violated check_a0564e1806c3_26 e :=
  conflict_iff _ _
example : tests check_a0564e1806c3_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第十一条（节选）　协助启动维修资金维修共用消防设施时，应当公示故障清单、维修计划及其预算；
分句条件义务
-/
def check_1fe73089caaf_11 : Branch := ⟨.d, "协助启动维修资金维修共用消防设施时", "", "公示故障清单、维修计划及其预算", ""⟩
theorem rule_1fe73089caaf_11 (e) :
    evaluate check_1fe73089caaf_11 e = .opposed ↔ Violated check_1fe73089caaf_11 e :=
  conflict_iff _ _
example : tests check_1fe73089caaf_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第十六条（节选）　建设单位向住建主管部门申请建设工程消防设计审查、消防验收或者备案时，应当如实提交有关材料，并对申请材料的真实性负责。
条件下的两项义务
-/
def check_1fe73089caaf_16 : Branch := ⟨.dd, "建设单位向住建主管部门申请建设工程消防设计审查、消防验收或者备案时", "", "如实提交有关材料", "对申请材料的真实性负责"⟩
theorem rule_1fe73089caaf_16 (e) :
    evaluate check_1fe73089caaf_16 e = .opposed ↔ Violated check_1fe73089caaf_16 e :=
  conflict_iff _ _
example : tests check_1fe73089caaf_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第三十五条（节选）　被认定构成重大火灾隐患的，市和县（市、区）人民政府应当及时组织相关部门、镇人民政府、街道办事处督促隐患单位（场所）进行整改、消除隐患，并在隐患单位（场所）进行公示。
条件下的两项义务
-/
def check_1fe73089caaf_35 : Branch := ⟨.dd, "被认定构成重大火灾隐患的", "市和县（市、区）人民政府", "及时组织相关部门、镇人民政府、街道办事处督促隐患单位（场所）进行整改、消除隐患", "在隐患单位（场所）进行公示"⟩
theorem rule_1fe73089caaf_35 (e) :
    evaluate check_1fe73089caaf_35 e = .opposed ↔ Violated check_1fe73089caaf_35 e :=
  conflict_iff _ _
example : tests check_1fe73089caaf_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第十一条（节选）　烟草制品批发企业应当在烟草专卖批发企业许可证注明的经营范围和地域范围内从事烟草制品批发业务，不得向无烟草专卖零售许可证的企业和个人提供烟草制品。
义务与禁止
-/
def check_ccabcc784b16_11 : Branch := ⟨.db, "", "烟草制品批发企业", "在烟草专卖批发企业许可证注明的经营范围和地域范围内从事烟草制品批发业务", "向无烟草专卖零售许可证的企业和个人提供烟草制品"⟩
theorem rule_ccabcc784b16_11 (e) :
    evaluate check_ccabcc784b16_11 e = .opposed ↔ Violated check_ccabcc784b16_11 e :=
  conflict_iff _ _
example : tests check_ccabcc784b16_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第十三条（节选）　市烟草专卖行政主管部门接到申请后，应当按照有关规定在十日内作出决定并告知申请单位；
分句条件义务
-/
def check_ccabcc784b16_13 : Branch := ⟨.d, "市烟草专卖行政主管部门接到申请后", "", "按照有关规定在十日内作出决定并告知申请单位", ""⟩
theorem rule_ccabcc784b16_13 (e) :
    evaluate check_ccabcc784b16_13 e = .opposed ↔ Violated check_ccabcc784b16_13 e :=
  conflict_iff _ _
example : tests check_ccabcc784b16_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第四十六条（节选）　事后能够恢复原状的，应当恢复原状；
分句条件义务
-/
def check_4188d2d5268c_46 : Branch := ⟨.d, "事后能够恢复原状的", "", "恢复原状", ""⟩
theorem rule_4188d2d5268c_46 (e) :
    evaluate check_4188d2d5268c_46 e = .opposed ↔ Violated check_4188d2d5268c_46 e :=
  conflict_iff _ _
example : tests check_4188d2d5268c_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第十六条（节选）　确因客观条件所限需采取临时性排放措施的，应当经水务部门审核同意，并确定临时排放的期限；
条件下的两项义务
-/
def check_82d30cd49249_16 : Branch := ⟨.dd, "确因客观条件所限需采取临时性排放措施的", "", "经水务部门审核同意", "确定临时排放的期限"⟩
theorem rule_82d30cd49249_16 (e) :
    evaluate check_82d30cd49249_16 e = .opposed ↔ Violated check_82d30cd49249_16 e :=
  conflict_iff _ _
example : tests check_82d30cd49249_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第六十四条（节选）　建设单位向购房者承诺为其支付一定期限物业费的，应当书面告知物业服务人和购房者，并按照承诺履行支付义务。
条件下的两项义务
-/
def check_82d30cd49249_64 : Branch := ⟨.dd, "建设单位向购房者承诺为其支付一定期限物业费的", "", "书面告知物业服务人和购房者", "按照承诺履行支付义务"⟩
theorem rule_82d30cd49249_64 (e) :
    evaluate check_82d30cd49249_64 e = .opposed ↔ Violated check_82d30cd49249_64 e :=
  conflict_iff _ _
example : tests check_82d30cd49249_64 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第七十六条（节选）　在物业管理区域内使用电动自行车、电动轻便摩托车、电动摩托车的，应当遵守法律、法规、规章规定和管理规约约定，不得在公共门厅、疏散走道、楼梯间、安全出口停放或者充电。
条件下的义务与禁止
-/
def check_82d30cd49249_76 : Branch := ⟨.db, "在物业管理区域内使用电动自行车、电动轻便摩托车、电动摩托车的", "", "遵守法律、法规、规章规定和管理规约约定", "在公共门厅、疏散走道、楼梯间、安全出口停放或者充电"⟩
theorem rule_82d30cd49249_76 (e) :
    evaluate check_82d30cd49249_76 e = .opposed ↔ Violated check_82d30cd49249_76 e :=
  conflict_iff _ _
example : tests check_82d30cd49249_76 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第三十五条（节选）　投放人拒不听从劝阻的，管理责任人应当及时向城市管理部门报告。
分句条件义务
-/
def check_2a90d6335968_35 : Branch := ⟨.d, "投放人拒不听从劝阻的", "管理责任人", "及时向城市管理部门报告", ""⟩
theorem rule_2a90d6335968_35 (e) :
    evaluate check_2a90d6335968_35 e = .opposed ↔ Violated check_2a90d6335968_35 e :=
  conflict_iff _ _
example : tests check_2a90d6335968_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第三十七条（节选）　生活垃圾收集、运输单位发现收集、运输的责任区域交付的生活垃圾不符合分类要求的，应当及时告知该区域管理责任人按要求重新分拣；
分句条件义务
-/
def check_2a90d6335968_37 : Branch := ⟨.d, "生活垃圾收集、运输单位发现收集、运输的责任区域交付的生活垃圾不符合分类要求的", "", "及时告知该区域管理责任人按要求重新分拣", ""⟩
theorem rule_2a90d6335968_37 (e) :
    evaluate check_2a90d6335968_37 e = .opposed ↔ Violated check_2a90d6335968_37 e :=
  conflict_iff _ _
example : tests check_2a90d6335968_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第五十九条（节选）　市和区（市）县城市管理部门和有关单位在采购生活垃圾经营性服务时，应当将生活垃圾分类收集、运输、处置的内容、要求、标准作为服务合同的组成部分，并严格监督合同履行情况。
条件下的两项义务
-/
def check_2a90d6335968_59 : Branch := ⟨.dd, "市和区（市）县城市管理部门和有关单位在采购生活垃圾经营性服务时", "", "将生活垃圾分类收集、运输、处置的内容、要求、标准作为服务合同的组成部分", "严格监督合同履行情况"⟩
theorem rule_2a90d6335968_59 (e) :
    evaluate check_2a90d6335968_59 e = .opposed ↔ Violated check_2a90d6335968_59 e :=
  conflict_iff _ _
example : tests check_2a90d6335968_59 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第四十五条（节选）　对行政机关及其工作人员工作情况进行考核时，应当采取多种形式听取居（村）民委员会的意见，并将居（村）民委员会的意见作为考核的重要参考。
条件下的两项义务
-/
def check_67152250d4cb_45 : Branch := ⟨.dd, "对行政机关及其工作人员工作情况进行考核时", "", "采取多种形式听取居（村）民委员会的意见", "将居（村）民委员会的意见作为考核的重要参考"⟩
theorem rule_67152250d4cb_45 (e) :
    evaluate check_67152250d4cb_45 e = .opposed ↔ Violated check_67152250d4cb_45 e :=
  conflict_iff _ _
example : tests check_67152250d4cb_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第十四条（节选）　因生产技术、工艺流程和规模等发生变化的，应当及时进行新的水量平衡测试，并将测试结果报水行政主管部门备案。
条件下的两项义务
-/
def check_62f076ed3d17_14 : Branch := ⟨.dd, "因生产技术、工艺流程和规模等发生变化的", "", "及时进行新的水量平衡测试", "将测试结果报水行政主管部门备案"⟩
theorem rule_62f076ed3d17_14 (e) :
    evaluate check_62f076ed3d17_14 e = .opposed ↔ Violated check_62f076ed3d17_14 e :=
  conflict_iff _ _
example : tests check_62f076ed3d17_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第十九条（节选）　行政执法人员履行政执法职责时，应当持有合法的执法证件，并向行政管理相对人出示。
条件下的两项义务
-/
def check_007131cf00a5_19 : Branch := ⟨.dd, "行政执法人员履行政执法职责时", "", "持有合法的执法证件", "向行政管理相对人出示"⟩
theorem rule_007131cf00a5_19 (e) :
    evaluate check_007131cf00a5_19 e = .opposed ↔ Violated check_007131cf00a5_19 e :=
  conflict_iff _ _
example : tests check_007131cf00a5_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
原文节选
第三十四条（节选）　行政执法机关及其行政执法人员违法执法侵犯公民、法人和其他组织合法权益造成损害的，行政执法机关应当依法予以赔偿；
分句条件义务
-/
def check_007131cf00a5_34 : Branch := ⟨.d, "行政执法机关及其行政执法人员违法执法侵犯公民、法人和其他组织合法权益造成损害的", "行政执法机关", "依法予以赔偿", ""⟩
theorem rule_007131cf00a5_34 (e) :
    evaluate check_007131cf00a5_34 e = .opposed ↔ Violated check_007131cf00a5_34 e :=
  conflict_iff _ _
example : tests check_007131cf00a5_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第二十二条（节选）　任何单位和个人不得拒绝监督检查，不得纵容、包庇计量违法行为。
两项禁止
-/
def check_0cf9e7f12707_22 : Branch := ⟨.bb, "", "任何单位和个人", "拒绝监督检查", "纵容、包庇计量违法行为"⟩
theorem rule_0cf9e7f12707_22 (e) :
    evaluate check_0cf9e7f12707_22 e = .opposed ↔ Violated check_0cf9e7f12707_22 e :=
  conflict_iff _ _
example : tests check_0cf9e7f12707_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第七条（节选）　新建、改建、扩建住宅小区、集中居住区、商务楼宇的，应当依据规划要求将邮政快递末端服务场所、智能快件箱纳入配套设施设备范围，做到同步规划、同步设计、同步建设、同步验收。
分句条件义务
-/
def check_a05e978f9e4b_7 : Branch := ⟨.d, "新建、改建、扩建住宅小区、集中居住区、商务楼宇的", "", "依据规划要求将邮政快递末端服务场所、智能快件箱纳入配套设施设备范围，做到同步规划、同步设计、同步建设、同步验收", ""⟩
theorem rule_a05e978f9e4b_7 (e) :
    evaluate check_a05e978f9e4b_7 e = .opposed ↔ Violated check_a05e978f9e4b_7 e :=
  conflict_iff _ _
example : tests check_a05e978f9e4b_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第十四条（节选）　快递企业不得经营由邮政企业专营的信件寄递业务，不得寄递国家机关公文。
两项禁止
-/
def check_a05e978f9e4b_14 : Branch := ⟨.bb, "", "快递企业", "经营由邮政企业专营的信件寄递业务", "寄递国家机关公文"⟩
theorem rule_a05e978f9e4b_14 (e) :
    evaluate check_a05e978f9e4b_14 e = .opposed ↔ Violated check_a05e978f9e4b_14 e :=
  conflict_iff _ _
example : tests check_a05e978f9e4b_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第二十条（节选）　使用邮政快递末端服务场所、智能快件箱投递快件的，应当征得收件人同意，并以适当方式告知提取方式、保管期限、联系渠道等相关信息。
条件下的两项义务
-/
def check_a05e978f9e4b_20 : Branch := ⟨.dd, "使用邮政快递末端服务场所、智能快件箱投递快件的", "", "征得收件人同意", "以适当方式告知提取方式、保管期限、联系渠道等相关信息"⟩
theorem rule_a05e978f9e4b_20 (e) :
    evaluate check_a05e978f9e4b_20 e = .opposed ↔ Violated check_a05e978f9e4b_20 e :=
  conflict_iff _ _
example : tests check_a05e978f9e4b_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第三十六条（节选）　已经开业但未配套污水、粪便、油烟等污染物处理设施的，灌区所在的区（市）县人民政府应当督促限期配套完善。
分句条件义务
-/
def check_54ccddac04ca_36 : Branch := ⟨.d, "已经开业但未配套污水、粪便、油烟等污染物处理设施的", "灌区所在的区（市）县人民政府", "督促限期配套完善", ""⟩
theorem rule_54ccddac04ca_36 (e) :
    evaluate check_54ccddac04ca_36 e = .opposed ↔ Violated check_54ccddac04ca_36 e :=
  conflict_iff _ _
example : tests check_54ccddac04ca_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第九条（节选）　发现平台内销售的非机动车违反相关法律、法规规定的，应当依法采取必要的处置措施，并向市场监管部门报告。
条件下的两项义务
-/
def check_096caa27ca8f_9 : Branch := ⟨.dd, "发现平台内销售的非机动车违反相关法律、法规规定的", "", "依法采取必要的处置措施", "向市场监管部门报告"⟩
theorem rule_096caa27ca8f_9 (e) :
    evaluate check_096caa27ca8f_9 e = .opposed ↔ Violated check_096caa27ca8f_9 e :=
  conflict_iff _ _
example : tests check_096caa27ca8f_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第十一条（节选）　维修经营者承接电动自行车维修业务的，应当按照产品合格证、强制性产品认证证书等载明的技术参数、安全要求等进行配件维修和更换，并保持与原装部件规格型号、技术参数一致。
条件下的两项义务
-/
def check_096caa27ca8f_11 : Branch := ⟨.dd, "维修经营者承接电动自行车维修业务的", "", "按照产品合格证、强制性产品认证证书等载明的技术参数、安全要求等进行配件维修和更换", "保持与原装部件规格型号、技术参数一致"⟩
theorem rule_096caa27ca8f_11 (e) :
    evaluate check_096caa27ca8f_11 e = .opposed ↔ Violated check_096caa27ca8f_11 e :=
  conflict_iff _ _
example : tests check_096caa27ca8f_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第十四条（节选）　公安机关对申请材料齐全、符合法定形式的，应当发放非机动车号牌和行驶证；
分句条件义务
-/
def check_096caa27ca8f_14 : Branch := ⟨.d, "公安机关对申请材料齐全、符合法定形式的", "", "发放非机动车号牌和行驶证", ""⟩
theorem rule_096caa27ca8f_14 (e) :
    evaluate check_096caa27ca8f_14 e = .opposed ↔ Violated check_096caa27ca8f_14 e :=
  conflict_iff _ _
example : tests check_096caa27ca8f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第十七条（节选）　因报废、损毁、遗失、灭失等原因不再上道路行驶的，非机动车所有人应当向公安机关申请办理注销登记。
分句条件义务
-/
def check_096caa27ca8f_17 : Branch := ⟨.d, "因报废、损毁、遗失、灭失等原因不再上道路行驶的", "非机动车所有人", "向公安机关申请办理注销登记", ""⟩
theorem rule_096caa27ca8f_17 (e) :
    evaluate check_096caa27ca8f_17 e = .opposed ↔ Violated check_096caa27ca8f_17 e :=
  conflict_iff _ _
example : tests check_096caa27ca8f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第三十一条（节选）　发生安全事故或者紧急情况时，物业服务人应当及时采取应急措施，并向相关主管部门报告并协助处理。
条件下的两项义务
-/
def check_096caa27ca8f_31 : Branch := ⟨.dd, "发生安全事故或者紧急情况时", "物业服务人", "及时采取应急措施", "向相关主管部门报告并协助处理"⟩
theorem rule_096caa27ca8f_31 (e) :
    evaluate check_096caa27ca8f_31 e = .opposed ↔ Violated check_096caa27ca8f_31 e :=
  conflict_iff _ _
example : tests check_096caa27ca8f_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第三十五条（节选）　饮用水水源保护区内的单位和个人应当遵守饮用水水源保护相关管理规定，不得从事违反法律、法规规定的活动。
义务与禁止
-/
def check_316db6803b46_35 : Branch := ⟨.db, "", "饮用水水源保护区内的单位和个人", "遵守饮用水水源保护相关管理规定", "从事违反法律、法规规定的活动"⟩
theorem rule_316db6803b46_35 (e) :
    evaluate check_316db6803b46_35 e = .opposed ↔ Violated check_316db6803b46_35 e :=
  conflict_iff _ _
example : tests check_316db6803b46_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
