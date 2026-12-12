import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第十三条（节选）　人体器官捐献登记系统应当包括人体器官捐献的捐献登记、器官获取、器官分配、器官移植等相关信息。
明确事项核对
-/
def check_d49b3a6daff5_13 : Rule := ⟨"人体器官捐献登记系统", .specify, none, "包括", "人体器官捐献的捐献登记、器官获取、器官分配、器官移植等相关信息", []⟩
theorem rule_d49b3a6daff5_13 (e : Evidence) :
    review check_d49b3a6daff5_13 e = .unmet ↔ deficient check_d49b3a6daff5_13 e :=
  gap_iff check_d49b3a6daff5_13 e
example : tests check_d49b3a6daff5_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第十九条（节选）　承办单位办理代表建议、批评和意见，应当明确负责人和具体承办人员，
明确事项核对
-/
def check_6d1388a5ca37_19 : Rule := ⟨"承办单位办理代表建议、批评和意见，", .specify, none, "明确", "负责人和具体承办人员", []⟩
theorem rule_6d1388a5ca37_19 (e : Evidence) :
    review check_6d1388a5ca37_19 e = .unmet ↔ deficient check_6d1388a5ca37_19 e :=
  gap_iff check_6d1388a5ca37_19 e
example : tests check_6d1388a5ca37_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第十七条（节选）　审议结果的报告应当包括议案的主要内容，
明确事项核对
-/
def check_8b7fb74b7800_17 : Rule := ⟨"审议结果的报告", .specify, none, "包括", "议案的主要内容", []⟩
theorem rule_8b7fb74b7800_17 (e : Evidence) :
    review check_8b7fb74b7800_17 e = .unmet ↔ deficient check_8b7fb74b7800_17 e :=
  gap_iff check_8b7fb74b7800_17 e
example : tests check_8b7fb74b7800_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第二十一条（节选）　市人大常委会会议表决人事任免案前，提请人要求撤回人事任免案的，应当说明理由，
说明与告知内容核对
-/
def check_989fe93b7488_21 : Rule := ⟨"市人大常委会会议表决人事任免案前，提请人要求撤回人事任免案的，", .explain, none, "说明", "理由", []⟩
theorem rule_989fe93b7488_21 (e : Evidence) :
    review check_989fe93b7488_21 e = .unmet ↔ deficient check_989fe93b7488_21 e :=
  gap_iff check_989fe93b7488_21 e
example : tests check_989fe93b7488_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第九条（节选）　人民政府、监察委员会、人民法院和人民检察院提出的专项工作报告应当包括工作的现状，
明确事项核对
-/
def check_cbb8d993db2b_9 : Rule := ⟨"人民政府、监察委员会、人民法院和人民检察院提出的专项工作报告", .specify, none, "包括", "工作的现状", []⟩
theorem rule_cbb8d993db2b_9 (e : Evidence) :
    review check_cbb8d993db2b_9 e = .unmet ↔ deficient check_cbb8d993db2b_9 e :=
  gap_iff check_cbb8d993db2b_9 e
example : tests check_cbb8d993db2b_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第三十三条（节选）　书面处理意见应当包括处理方式、完成时限和责任单位等内容。
明确事项核对
-/
def check_0c36f6d1d318_33 : Rule := ⟨"书面处理意见", .specify, none, "包括", "处理方式、完成时限和责任单位等内容", []⟩
theorem rule_0c36f6d1d318_33 (e : Evidence) :
    review check_0c36f6d1d318_33 e = .unmet ↔ deficient check_0c36f6d1d318_33 e :=
  gap_iff check_0c36f6d1d318_33 e
example : tests check_0c36f6d1d318_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第七条（节选）　年度执法检查议题草案应当包括执法检查的项目、理由、重点、时间安排以及负责组织实施的责任主体等内容。
明确事项核对
-/
def check_9b878f7b56ad_7 : Rule := ⟨"年度执法检查议题草案", .specify, none, "包括", "执法检查的项目、理由、重点、时间安排以及负责组织实施的责任主体等内容", []⟩
theorem rule_9b878f7b56ad_7 (e : Evidence) :
    review check_9b878f7b56ad_7 e = .unmet ↔ deficient check_9b878f7b56ad_7 e :=
  gap_iff check_9b878f7b56ad_7 e
example : tests check_9b878f7b56ad_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五十四条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_afc2181346ad_54 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_afc2181346ad_54 (e : Evidence) :
    review check_afc2181346ad_54 e = .unmet ↔ deficient check_afc2181346ad_54 e :=
  gap_iff check_afc2181346ad_54 e
example : tests check_afc2181346ad_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五十九条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_afc2181346ad_59 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_afc2181346ad_59 (e : Evidence) :
    review check_afc2181346ad_59 e = .unmet ↔ deficient check_afc2181346ad_59 e :=
  gap_iff check_afc2181346ad_59 e
example : tests check_afc2181346ad_59 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第二十六条（节选）　工资集体协议文本应当包括协商主体、协议内容、协议期限、变更条件、违约责任等事项。
明确事项核对
-/
def check_47fa301e08d2_26 : Rule := ⟨"工资集体协议文本", .specify, none, "包括", "协商主体、协议内容、协议期限、变更条件、违约责任等事项", []⟩
theorem rule_47fa301e08d2_26 (e : Evidence) :
    review check_47fa301e08d2_26 e = .unmet ↔ deficient check_47fa301e08d2_26 e :=
  gap_iff check_47fa301e08d2_26 e
example : tests check_47fa301e08d2_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第三十六条（节选）　供电、供气、供水、供热、通信等公用企业，应当公开服务标准、资费标准和相关条件，
公示材料内容核对
-/
def check_f1fa9058ea0b_36 : Rule := ⟨"供电、供气、供水、供热、通信等公用企业，", .publish, none, "公开", "服务标准、资费标准和相关条件", []⟩
theorem rule_f1fa9058ea0b_36 (e : Evidence) :
    review check_f1fa9058ea0b_36 e = .unmet ↔ deficient check_f1fa9058ea0b_36 e :=
  gap_iff check_f1fa9058ea0b_36 e
example : tests check_f1fa9058ea0b_36 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第二十四条（节选）　售楼说明书应当包括位置图示、布局图、平面图、装修、公用设施、交付使用日期、物业管理方案等内容。
明确事项核对
-/
def check_9e9379235293_24 : Rule := ⟨"售楼说明书", .specify, none, "包括", "位置图示、布局图、平面图、装修、公用设施、交付使用日期、物业管理方案等内容", []⟩
theorem rule_9e9379235293_24 (e : Evidence) :
    review check_9e9379235293_24 e = .unmet ↔ deficient check_9e9379235293_24 e :=
  gap_iff check_9e9379235293_24 e
example : tests check_9e9379235293_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第十一条（节选）　编制地下空间规划，应当明确地下空间的分层以及各类项目之间的同层、相邻、联通规则。
明确事项核对
-/
def check_d03b7849f840_11 : Rule := ⟨"编制地下空间规划，", .specify, none, "明确", "地下空间的分层以及各类项目之间的同层、相邻、联通规则", []⟩
theorem rule_d03b7849f840_11 (e : Evidence) :
    review check_d03b7849f840_11 e = .unmet ↔ deficient check_d03b7849f840_11 e :=
  gap_iff check_d03b7849f840_11 e
example : tests check_d03b7849f840_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第十五条（节选）　城市更新片区策划方案应当明确更新片区目标定位、主要功能和业态产业，
明确事项核对
-/
def check_b8083ba54a43_15 : Rule := ⟨"城市更新片区策划方案", .specify, none, "明确", "更新片区目标定位、主要功能和业态产业", []⟩
theorem rule_b8083ba54a43_15 (e : Evidence) :
    review check_b8083ba54a43_15 e = .unmet ↔ deficient check_b8083ba54a43_15 e :=
  gap_iff check_b8083ba54a43_15 e
example : tests check_b8083ba54a43_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第九条（节选）　再生水利用规划应当明确再生水利用的目标与标准，
明确事项核对
-/
def check_4973dc53ebc4_9 : Rule := ⟨"再生水利用规划", .specify, none, "明确", "再生水利用的目标与标准", []⟩
theorem rule_4973dc53ebc4_9 (e : Evidence) :
    review check_4973dc53ebc4_9 e = .unmet ↔ deficient check_4973dc53ebc4_9 e :=
  gap_iff check_4973dc53ebc4_9 e
example : tests check_4973dc53ebc4_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第六十二条（节选）　事故调查组应当明确事故调查组各成员单位职责，
明确事项核对
-/
def check_7628bfb9f148_62 : Rule := ⟨"事故调查组", .specify, none, "明确", "事故调查组各成员单位职责", []⟩
theorem rule_7628bfb9f148_62 (e : Evidence) :
    review check_7628bfb9f148_62 e = .unmet ↔ deficient check_7628bfb9f148_62 e :=
  gap_iff check_7628bfb9f148_62 e
example : tests check_7628bfb9f148_62 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第十八条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_05ecc0f8c64e_18 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_05ecc0f8c64e_18 (e : Evidence) :
    review check_05ecc0f8c64e_18 e = .unmet ↔ deficient check_05ecc0f8c64e_18 e :=
  gap_iff check_05ecc0f8c64e_18 e
example : tests check_05ecc0f8c64e_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第七条（节选）　城市容貌管理规范应当包括建筑物、构筑物、道路、园林绿化、公共设施、广告标志、照明、公共场所、城市水域、居住区等方面的要求。
明确事项核对
-/
def check_d33e5e249ba3_7 : Rule := ⟨"城市容貌管理规范", .specify, none, "包括", "建筑物、构筑物、道路、园林绿化、公共设施、广告标志、照明、公共场所、城市水域、居住区等方面的要求", []⟩
theorem rule_d33e5e249ba3_7 (e : Evidence) :
    review check_d33e5e249ba3_7 e = .unmet ↔ deficient check_d33e5e249ba3_7 e :=
  gap_iff check_d33e5e249ba3_7 e
example : tests check_d33e5e249ba3_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第十六条（节选）　初步设计应当明确项目的建设内容、建设规模、建设标准、用地规模、主要材料、设备规格、技术参数和投资概算，
明确事项核对
-/
def check_b1a2fea0e82d_16 : Rule := ⟨"初步设计", .specify, none, "明确", "项目的建设内容、建设规模、建设标准、用地规模、主要材料、设备规格、技术参数和投资概算", []⟩
theorem rule_b1a2fea0e82d_16 (e : Evidence) :
    review check_b1a2fea0e82d_16 e = .unmet ↔ deficient check_b1a2fea0e82d_16 e :=
  gap_iff check_b1a2fea0e82d_16 e
example : tests check_b1a2fea0e82d_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第三十四条（节选）　由于政策调整、价格上涨、地质条件发生重大变化等原因确需增加投资概算的，项目单位应当提出调整方案及资金来源，
文书及材料核对
-/
def check_b1a2fea0e82d_34 : Rule := ⟨"由于政策调整、价格上涨、地质条件发生重大变化等原因确需增加投资概算的，项目单位", .submit, none, "提出", "调整方案及资金来源", []⟩
theorem rule_b1a2fea0e82d_34 (e : Evidence) :
    review check_b1a2fea0e82d_34 e = .unmet ↔ deficient check_b1a2fea0e82d_34 e :=
  gap_iff check_b1a2fea0e82d_34 e
example : tests check_b1a2fea0e82d_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第七条（节选）　街道办事处、乡镇人民政府应当明确部门和人员，
明确事项核对
-/
def check_d020bc3e5b24_7 : Rule := ⟨"街道办事处、乡镇人民政府", .specify, none, "明确", "部门和人员", []⟩
theorem rule_d020bc3e5b24_7 (e : Evidence) :
    review check_d020bc3e5b24_7 e = .unmet ↔ deficient check_d020bc3e5b24_7 e :=
  gap_iff check_d020bc3e5b24_7 e
example : tests check_d020bc3e5b24_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第二十三条（节选）　畜禽和畜禽产品生产者，在销售畜禽和畜禽产品时应当提供质量安全检测合格证明。
文书及材料核对
-/
def check_51f6bbf57ecc_23 : Rule := ⟨"畜禽和畜禽产品生产者，在销售畜禽和畜禽产品时", .submit, none, "提供", "质量安全检测合格证明", []⟩
theorem rule_51f6bbf57ecc_23 (e : Evidence) :
    review check_51f6bbf57ecc_23 e = .unmet ↔ deficient check_51f6bbf57ecc_23 e :=
  gap_iff check_51f6bbf57ecc_23 e
example : tests check_51f6bbf57ecc_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第十条（节选）　建设防洪抗旱工程设施，应当明确工程管理机构，
明确事项核对
-/
def check_9a1738c56eb8_10 : Rule := ⟨"建设防洪抗旱工程设施，", .specify, none, "明确", "工程管理机构", []⟩
theorem rule_9a1738c56eb8_10 (e : Evidence) :
    review check_9a1738c56eb8_10 e = .unmet ↔ deficient check_9a1738c56eb8_10 e :=
  gap_iff check_9a1738c56eb8_10 e
example : tests check_9a1738c56eb8_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
