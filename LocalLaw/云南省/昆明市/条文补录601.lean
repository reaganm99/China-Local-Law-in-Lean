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

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二十六条（节选）　确因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对民营经济组织因此受到的损失予以补偿。
条件下的两项义务
-/
def check_f4e1f81339bd_26 : Branch := ⟨.dd, "确因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对民营经济组织因此受到的损失予以补偿"⟩
theorem rule_f4e1f81339bd_26 (e) :
    evaluate check_f4e1f81339bd_26 e = .opposed ↔ Violated check_f4e1f81339bd_26 e :=
  conflict_iff _ _
example : tests check_f4e1f81339bd_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c909689477dbf
原文节选
第十九条（节选）　单位和个人应当服从统一安排，不得阻挠、干扰和拖延人民防空工程的使用。
义务与禁止
-/
def check_f9dae1a85e8b_19 : Branch := ⟨.db, "", "单位和个人", "服从统一安排", "阻挠、干扰和拖延人民防空工程的使用"⟩
theorem rule_f9dae1a85e8b_19 (e) :
    evaluate check_f9dae1a85e8b_19 e = .opposed ↔ Violated check_f9dae1a85e8b_19 e :=
  conflict_iff _ _
example : tests check_f9dae1a85e8b_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第三十九条（节选）　公共汽车客运管理机构依法对公共汽车客运活动进行监督检查时，应当出示执法证件，并有2名以上的执法人员参加。
条件下的两项义务
-/
def check_d63762267307_39 : Branch := ⟨.dd, "公共汽车客运管理机构依法对公共汽车客运活动进行监督检查时", "", "出示执法证件", "有2名以上的执法人员参加"⟩
theorem rule_d63762267307_39 (e) :
    evaluate check_d63762267307_39 e = .opposed ↔ Violated check_d63762267307_39 e :=
  conflict_iff _ _
example : tests check_d63762267307_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第四十七条（节选）　养老服务机构及其从业人员应当尊重收住老年人的人格尊严和民族风俗，不得歧视、侮辱、虐待、遗弃老年人。
义务与禁止
-/
def check_314241a8136c_47 : Branch := ⟨.db, "", "养老服务机构及其从业人员", "尊重收住老年人的人格尊严和民族风俗", "歧视、侮辱、虐待、遗弃老年人"⟩
theorem rule_314241a8136c_47 (e) :
    evaluate check_314241a8136c_47 e = .opposed ↔ Violated check_314241a8136c_47 e :=
  conflict_iff _ _
example : tests check_314241a8136c_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第二十一条（节选）　保护规划报送审批前，保护规划的组织编制机关应当广泛征求有关部门、专家和公众的意见；
分句条件义务
-/
def check_1fb030bb8a9d_21 : Branch := ⟨.d, "保护规划报送审批前", "保护规划的组织编制机关", "广泛征求有关部门、专家和公众的意见", ""⟩
theorem rule_1fb030bb8a9d_21 (e) :
    evaluate check_1fb030bb8a9d_21 e = .opposed ↔ Violated check_1fb030bb8a9d_21 e :=
  conflict_iff _ _
example : tests check_1fb030bb8a9d_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第三十二条（节选）　保护范围内的公共基础设施建设达不到现行规范标准的，住房城乡建设行政主管部门应当确定公共基础设施建设方案；
分句条件义务
-/
def check_1fb030bb8a9d_32 : Branch := ⟨.d, "保护范围内的公共基础设施建设达不到现行规范标准的", "住房城乡建设行政主管部门", "确定公共基础设施建设方案", ""⟩
theorem rule_1fb030bb8a9d_32 (e) :
    evaluate check_1fb030bb8a9d_32 e = .opposed ↔ Violated check_1fb030bb8a9d_32 e :=
  conflict_iff _ _
example : tests check_1fb030bb8a9d_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第四十八条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_56aa018d56cd_48 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_56aa018d56cd_48 (e) :
    evaluate check_56aa018d56cd_48 e = .opposed ↔ Violated check_56aa018d56cd_48 e :=
  conflict_iff _ _
example : tests check_56aa018d56cd_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第八条（节选）　城市供水工程竣工后，应当按照有关规定组织验收；
分句条件义务
-/
def check_bc9b53592022_8 : Branch := ⟨.d, "城市供水工程竣工后", "", "按照有关规定组织验收", ""⟩
theorem rule_bc9b53592022_8 (e) :
    evaluate check_bc9b53592022_8 e = .opposed ↔ Violated check_bc9b53592022_8 e :=
  conflict_iff _ _
example : tests check_bc9b53592022_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第九条（节选）　属于地下管线的，自然资源规划管理部门应当将其纳入到城市地下管线信息库管理。
分句条件义务
-/
def check_bc9b53592022_9 : Branch := ⟨.d, "属于地下管线的", "自然资源规划管理部门", "将其纳入到城市地下管线信息库管理", ""⟩
theorem rule_bc9b53592022_9 (e) :
    evaluate check_bc9b53592022_9 e = .opposed ↔ Violated check_bc9b53592022_9 e :=
  conflict_iff _ _
example : tests check_bc9b53592022_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第三十条（节选）　建设工程在开工前，建设和施工单位应当向城市公共供水单位查明地下供水设施设备情况，并与城市公共供水单位商定有效的保护措施；
条件下的两项义务
-/
def check_bc9b53592022_30 : Branch := ⟨.dd, "建设工程在开工前", "建设和施工单位", "向城市公共供水单位查明地下供水设施设备情况", "与城市公共供水单位商定有效的保护措施"⟩
theorem rule_bc9b53592022_30 (e) :
    evaluate check_bc9b53592022_30 e = .opposed ↔ Violated check_bc9b53592022_30 e :=
  conflict_iff _ _
example : tests check_bc9b53592022_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第三十一条（节选）　建设工程需改装、拆除或者迁移城市公共供水设施设备的，应当报经自然资源规划行政管理部门、城市供水用水行政主管部门批准；
分句条件义务
-/
def check_bc9b53592022_31 : Branch := ⟨.d, "建设工程需改装、拆除或者迁移城市公共供水设施设备的", "", "报经自然资源规划行政管理部门、城市供水用水行政主管部门批准", ""⟩
theorem rule_bc9b53592022_31 (e) :
    evaluate check_bc9b53592022_31 e = .opposed ↔ Violated check_bc9b53592022_31 e :=
  conflict_iff _ _
example : tests check_bc9b53592022_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第十一条（节选）　对建筑物进行外立面修缮的，应当按照建设工程报建的法定程序，报自然资源规划、住房城乡建设等部门批准后实施。
分句条件义务
-/
def check_b2c1eed80d09_11 : Branch := ⟨.d, "对建筑物进行外立面修缮的", "", "按照建设工程报建的法定程序，报自然资源规划、住房城乡建设等部门批准后实施", ""⟩
theorem rule_b2c1eed80d09_11 (e) :
    evaluate check_b2c1eed80d09_11 e = .opposed ↔ Violated check_b2c1eed80d09_11 e :=
  conflict_iff _ _
example : tests check_b2c1eed80d09_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第十五条（节选）　城市管理综合行政执法人员从事行政执法活动时，应当两人以上共同进行，并向当事人出示行政执法证件。
条件下的两项义务
-/
def check_e0b7f11ad147_15 : Branch := ⟨.dd, "城市管理综合行政执法人员从事行政执法活动时", "", "两人以上共同进行", "向当事人出示行政执法证件"⟩
theorem rule_e0b7f11ad147_15 (e) :
    evaluate check_e0b7f11ad147_15 e = .opposed ↔ Violated check_e0b7f11ad147_15 e :=
  conflict_iff _ _
example : tests check_e0b7f11ad147_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第二十三条（节选）　城市管理综合行政执法部门采取行政强制措施的，应当依法选择适当的方式，最大限度的减少当事人的损失。
分句条件义务
-/
def check_e0b7f11ad147_23 : Branch := ⟨.d, "城市管理综合行政执法部门采取行政强制措施的", "", "依法选择适当的方式，最大限度的减少当事人的损失", ""⟩
theorem rule_e0b7f11ad147_23 (e) :
    evaluate check_e0b7f11ad147_23 e = .opposed ↔ Violated check_e0b7f11ad147_23 e :=
  conflict_iff _ _
example : tests check_e0b7f11ad147_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第二十七条（节选）　在城市轨道交通车站、车厢、区间范围内设置广告的，应当符合相关规定，不得影响城市轨道交通运营。
条件下的义务与禁止
-/
def check_9fe057337e06_27 : Branch := ⟨.db, "在城市轨道交通车站、车厢、区间范围内设置广告的", "", "符合相关规定", "影响城市轨道交通运营"⟩
theorem rule_9fe057337e06_27 (e) :
    evaluate check_9fe057337e06_27 e = .opposed ↔ Violated check_9fe057337e06_27 e :=
  conflict_iff _ _
example : tests check_9fe057337e06_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第五十四条（节选）　因城市轨道交通运营造成他人损害的，城市轨道交通建设经营单位应当依法承担赔偿责任；
分句条件义务
-/
def check_9fe057337e06_54 : Branch := ⟨.d, "因城市轨道交通运营造成他人损害的", "城市轨道交通建设经营单位", "依法承担赔偿责任", ""⟩
theorem rule_9fe057337e06_54 (e) :
    evaluate check_9fe057337e06_54 e = .opposed ↔ Violated check_9fe057337e06_54 e :=
  conflict_iff _ _
example : tests check_9fe057337e06_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第十三条（节选）　新建、改建城市道路工程完工并通过验收后，建设单位应当按照规定在一个月内移交城市道路行政主管部门及附属设施管养单位进行管养维护；
分句条件义务
-/
def check_683f3652a228_13 : Branch := ⟨.d, "新建、改建城市道路工程完工并通过验收后", "建设单位", "按照规定在一个月内移交城市道路行政主管部门及附属设施管养单位进行管养维护", ""⟩
theorem rule_683f3652a228_13 (e) :
    evaluate check_683f3652a228_13 e = .opposed ↔ Violated check_683f3652a228_13 e :=
  conflict_iff _ _
example : tests check_683f3652a228_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第二十五条（节选）　确需挖掘的，应当报经市人民政府批准，并按照规定标准的5倍收取城市道路挖掘修复费。
条件下的两项义务
-/
def check_683f3652a228_25 : Branch := ⟨.dd, "确需挖掘的", "", "报经市人民政府批准", "按照规定标准的5倍收取城市道路挖掘修复费"⟩
theorem rule_683f3652a228_25 (e) :
    evaluate check_683f3652a228_25 e = .opposed ↔ Violated check_683f3652a228_25 e :=
  conflict_iff _ _
example : tests check_683f3652a228_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第十条（节选）　未建设连接管网等设施的，不得投入使用。
分句条件禁止
-/
def check_b731d81dfe0d_10 : Branch := ⟨.b, "未建设连接管网等设施的", "", "投入使用", ""⟩
theorem rule_b731d81dfe0d_10 (e) :
    evaluate check_b731d81dfe0d_10 e = .opposed ↔ Violated check_b731d81dfe0d_10 e :=
  conflict_iff _ _
example : tests check_b731d81dfe0d_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第十五条（节选）　城镇排水与污水处理设施竣工验收后，建设单位应当向城镇排水与污水处理设施维护运营单位办理移交手续，并向城镇排水主管部门报告；
条件下的两项义务
-/
def check_b731d81dfe0d_15 : Branch := ⟨.dd, "城镇排水与污水处理设施竣工验收后", "建设单位", "向城镇排水与污水处理设施维护运营单位办理移交手续", "向城镇排水主管部门报告"⟩
theorem rule_b731d81dfe0d_15 (e) :
    evaluate check_b731d81dfe0d_15 e = .opposed ↔ Violated check_b731d81dfe0d_15 e :=
  conflict_iff _ _
example : tests check_b731d81dfe0d_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第十一条（节选）　绿地系统规划编制过程中，应当将规划方案予以公示，并公开征求意见。
条件下的两项义务
-/
def check_9068056a7dfd_11 : Branch := ⟨.dd, "绿地系统规划编制过程中", "", "将规划方案予以公示", "公开征求意见"⟩
theorem rule_9068056a7dfd_11 (e) :
    evaluate check_9068056a7dfd_11 e = .opposed ↔ Violated check_9068056a7dfd_11 e :=
  conflict_iff _ _
example : tests check_9068056a7dfd_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第十二条（节选）　确需调整绿地控制线的，应当依法报原审批机关批准，并向社会公布。
条件下的两项义务
-/
def check_9068056a7dfd_12 : Branch := ⟨.dd, "确需调整绿地控制线的", "", "依法报原审批机关批准", "向社会公布"⟩
theorem rule_9068056a7dfd_12 (e) :
    evaluate check_9068056a7dfd_12 e = .opposed ↔ Violated check_9068056a7dfd_12 e :=
  conflict_iff _ _
example : tests check_9068056a7dfd_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第三十六条（节选）　超过3个月仍未开工或者恢复建设的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_2de1d706e95b_36 : Branch := ⟨.d, "超过3个月仍未开工或者恢复建设的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_2de1d706e95b_36 (e) :
    evaluate check_2de1d706e95b_36 e = .opposed ↔ Violated check_2de1d706e95b_36 e :=
  conflict_iff _ _
example : tests check_2de1d706e95b_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第九条（节选）　教职工应当依法履行教育、管理和保护学生的职责，不得有侮辱、伤害学生的行为；
义务与禁止
-/
def check_fe97ab6ebb28_9 : Branch := ⟨.db, "", "教职工", "依法履行教育、管理和保护学生的职责", "有侮辱、伤害学生的行为"⟩
theorem rule_fe97ab6ebb28_9 (e) :
    evaluate check_fe97ab6ebb28_9 e = .opposed ↔ Violated check_fe97ab6ebb28_9 e :=
  conflict_iff _ _
example : tests check_fe97ab6ebb28_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第十一条（节选）　学生有特异体质、特殊疾病、其他异常生理心理情况的，应当及时告知学校；
分句条件义务
-/
def check_fe97ab6ebb28_11 : Branch := ⟨.d, "学生有特异体质、特殊疾病、其他异常生理心理情况的", "", "及时告知学校", ""⟩
theorem rule_fe97ab6ebb28_11 (e) :
    evaluate check_fe97ab6ebb28_11 e = .opposed ↔ Violated check_fe97ab6ebb28_11 e :=
  conflict_iff _ _
example : tests check_fe97ab6ebb28_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第二十条（节选）　客运出租汽车经营者停业30日以上的，应当在停业前向客运出租汽车管理机构提出申请，办理有关手续；
分句条件义务
-/
def check_b8e5cba23f30_20 : Branch := ⟨.d, "客运出租汽车经营者停业30日以上的", "", "在停业前向客运出租汽车管理机构提出申请，办理有关手续", ""⟩
theorem rule_b8e5cba23f30_20 (e) :
    evaluate check_b8e5cba23f30_20 e = .opposed ↔ Violated check_b8e5cba23f30_20 e :=
  conflict_iff _ _
example : tests check_b8e5cba23f30_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第三十条（节选）　工作岗位变动的，用人单位应当及时与其变更劳动合同的有关内容，并按变动后的岗位支付工资报酬。
条件下的两项义务
-/
def check_3aa9a383fe68_30 : Branch := ⟨.dd, "工作岗位变动的", "用人单位", "及时与其变更劳动合同的有关内容", "按变动后的岗位支付工资报酬"⟩
theorem rule_3aa9a383fe68_30 (e) :
    evaluate check_3aa9a383fe68_30 e = .opposed ↔ Violated check_3aa9a383fe68_30 e :=
  conflict_iff _ _
example : tests check_3aa9a383fe68_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第二十五条（节选）　志愿者组织安排志愿者从事应急救援等可能危及人身安全的志愿服务活动时，应当告知志愿者在志愿服务过程中可能出现的风险，并为参加活动的志愿者办理在志愿服务活动期间的人身保险。
条件下的两项义务
-/
def check_1c29325dfb70_25 : Branch := ⟨.dd, "志愿者组织安排志愿者从事应急救援等可能危及人身安全的志愿服务活动时", "", "告知志愿者在志愿服务过程中可能出现的风险", "为参加活动的志愿者办理在志愿服务活动期间的人身保险"⟩
theorem rule_1c29325dfb70_25 (e) :
    evaluate check_1c29325dfb70_25 e = .opposed ↔ Violated check_1c29325dfb70_25 e :=
  conflict_iff _ _
example : tests check_1c29325dfb70_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第九条（节选）　利用公共交通工具以及经营者自有车辆发布车身广告的，应当经工商行政管理部门登记，并报公安部门备案。
条件下的两项义务
-/
def check_9ba129a496f0_9 : Branch := ⟨.dd, "利用公共交通工具以及经营者自有车辆发布车身广告的", "", "经工商行政管理部门登记", "报公安部门备案"⟩
theorem rule_9ba129a496f0_9 (e) :
    evaluate check_9ba129a496f0_9 e = .opposed ↔ Violated check_9ba129a496f0_9 e :=
  conflict_iff _ _
example : tests check_9ba129a496f0_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第十二条（节选）　旅游业监察人员进行监察时，应当两人以上共同进行，并出示有效执法证件；
条件下的两项义务
-/
def check_16951e37d460_12 : Branch := ⟨.dd, "旅游业监察人员进行监察时", "", "两人以上共同进行", "出示有效执法证件"⟩
theorem rule_16951e37d460_12 (e) :
    evaluate check_16951e37d460_12 e = .opposed ↔ Violated check_16951e37d460_12 e :=
  conflict_iff _ _
example : tests check_16951e37d460_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第十九条（节选）　任何组织和个人不得违法干预村务公开，不得妨碍村务公开监督小组和民主理财小组依法履行职责。
两项禁止
-/
def check_b486ba50a4e7_19 : Branch := ⟨.bb, "", "任何组织和个人", "违法干预村务公开", "妨碍村务公开监督小组和民主理财小组依法履行职责"⟩
theorem rule_b486ba50a4e7_19 (e) :
    evaluate check_b486ba50a4e7_19 e = .opposed ↔ Violated check_b486ba50a4e7_19 e :=
  conflict_iff _ _
example : tests check_b486ba50a4e7_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第二十九条（节选）　移交、报送实体档案时，应当同时移交归档电子档案，并确保与实体档案一致。
条件下的两项义务
-/
def check_89fe06818301_29 : Branch := ⟨.dd, "移交、报送实体档案时", "", "同时移交归档电子档案", "确保与实体档案一致"⟩
theorem rule_89fe06818301_29 (e) :
    evaluate check_89fe06818301_29 e = .opposed ↔ Violated check_89fe06818301_29 e :=
  conflict_iff _ _
example : tests check_89fe06818301_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第十七条（节选）　享受城乡最低生活保障的残疾人家庭申请保障性住房的，市、县（市、区）人民政府住房城乡建设行政部门应当予以保障；
分句条件义务
-/
def check_dce70bc5af7f_17 : Branch := ⟨.d, "享受城乡最低生活保障的残疾人家庭申请保障性住房的", "市、县（市、区）人民政府住房城乡建设行政部门", "予以保障", ""⟩
theorem rule_dce70bc5af7f_17 (e) :
    evaluate check_dce70bc5af7f_17 e = .opposed ↔ Violated check_dce70bc5af7f_17 e :=
  conflict_iff _ _
example : tests check_dce70bc5af7f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第十八条（节选）　在校就读的，学校应当保留学籍，并提供适当的补助。
条件下的两项义务
-/
def check_dce70bc5af7f_18 : Branch := ⟨.dd, "在校就读的", "学校", "保留学籍", "提供适当的补助"⟩
theorem rule_dce70bc5af7f_18 (e) :
    evaluate check_dce70bc5af7f_18 e = .opposed ↔ Violated check_dce70bc5af7f_18 e :=
  conflict_iff _ _
example : tests check_dce70bc5af7f_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第十三条（节选）　村庄具备给水管网条件的，应当设置室外消火栓；
分句条件义务
-/
def check_30b2145e9465_13 : Branch := ⟨.d, "村庄具备给水管网条件的", "", "设置室外消火栓", ""⟩
theorem rule_30b2145e9465_13 (e) :
    evaluate check_30b2145e9465_13 e = .opposed ↔ Violated check_30b2145e9465_13 e :=
  conflict_iff _ _
example : tests check_30b2145e9465_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第十四条（节选）　建设、设计、施工、监理单位及其执业人员应当严格遵守消防法律、法规，不得降低建设工程消防安全标准。
义务与禁止
-/
def check_30b2145e9465_14 : Branch := ⟨.db, "", "建设、设计、施工、监理单位及其执业人员", "严格遵守消防法律、法规", "降低建设工程消防安全标准"⟩
theorem rule_30b2145e9465_14 (e) :
    evaluate check_30b2145e9465_14 e = .opposed ↔ Violated check_30b2145e9465_14 e :=
  conflict_iff _ _
example : tests check_30b2145e9465_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第十七条（节选）　发生火灾等突发事件时，现场工作人员应当迅速引导、协助乘客疏散、逃生。
分句条件义务
-/
def check_30b2145e9465_17 : Branch := ⟨.d, "发生火灾等突发事件时", "现场工作人员", "迅速引导、协助乘客疏散、逃生", ""⟩
theorem rule_30b2145e9465_17 (e) :
    evaluate check_30b2145e9465_17 e = .opposed ↔ Violated check_30b2145e9465_17 e :=
  conflict_iff _ _
example : tests check_30b2145e9465_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第二十四条（节选）　其他建设工程经依法抽查不合格的，应当停止使用。
分句条件义务
-/
def check_30b2145e9465_24 : Branch := ⟨.d, "其他建设工程经依法抽查不合格的", "", "停止使用", ""⟩
theorem rule_30b2145e9465_24 (e) :
    evaluate check_30b2145e9465_24 e = .opposed ↔ Violated check_30b2145e9465_24 e :=
  conflict_iff _ _
example : tests check_30b2145e9465_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第三十一条（节选）　消防救援机构对使用的消防产品和有防火性能要求的建筑材料进行监督检查时，应当现场抽样判定；
分句条件义务
-/
def check_30b2145e9465_31 : Branch := ⟨.d, "消防救援机构对使用的消防产品和有防火性能要求的建筑材料进行监督检查时", "", "现场抽样判定", ""⟩
theorem rule_30b2145e9465_31 (e) :
    evaluate check_30b2145e9465_31 e = .opposed ↔ Violated check_30b2145e9465_31 e :=
  conflict_iff _ _
example : tests check_30b2145e9465_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第十三条（节选）　因不可抗力或者发生突发性事故等紧急情况不能正常生产或者供应燃气的，应当按照燃气供应应急预案采取相应措施，并及时报告燃气管理部门。
条件下的两项义务
-/
def check_e1db376a4822_13 : Branch := ⟨.dd, "因不可抗力或者发生突发性事故等紧急情况不能正常生产或者供应燃气的", "", "按照燃气供应应急预案采取相应措施", "及时报告燃气管理部门"⟩
theorem rule_e1db376a4822_13 (e) :
    evaluate check_e1db376a4822_13 e = .opposed ↔ Violated check_e1db376a4822_13 e :=
  conflict_iff _ _
example : tests check_e1db376a4822_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二十九条（节选）　建设单位销售房屋前，应当依法公开选聘前期物业服务人，签订《前期物业服务合同》；
分句条件义务
-/
def check_d9b6de488bcc_29 : Branch := ⟨.d, "建设单位销售房屋前", "", "依法公开选聘前期物业服务人，签订《前期物业服务合同》", ""⟩
theorem rule_d9b6de488bcc_29 (e) :
    evaluate check_d9b6de488bcc_29 e = .opposed ↔ Violated check_d9b6de488bcc_29 e :=
  conflict_iff _ _
example : tests check_d9b6de488bcc_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第四十八条（节选）　拒不改正的，物业服务人应当及时向有关部门报告。
分句条件义务
-/
def check_d9b6de488bcc_48 : Branch := ⟨.d, "拒不改正的", "物业服务人", "及时向有关部门报告", ""⟩
theorem rule_d9b6de488bcc_48 (e) :
    evaluate check_d9b6de488bcc_48 e = .opposed ↔ Violated check_d9b6de488bcc_48 e :=
  conflict_iff _ _
example : tests check_d9b6de488bcc_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第四十九条（节选）　不出售或者尚未售出的，应当提供给本物业管理区域内的业主使用。
分句条件义务
-/
def check_d9b6de488bcc_49 : Branch := ⟨.d, "不出售或者尚未售出的", "", "提供给本物业管理区域内的业主使用", ""⟩
theorem rule_d9b6de488bcc_49 (e) :
    evaluate check_d9b6de488bcc_49 e = .opposed ↔ Violated check_d9b6de488bcc_49 e :=
  conflict_iff _ _
example : tests check_d9b6de488bcc_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187c055e18f5bee
原文节选
第十三条（节选）　单位或者机构需要刻制公章的，应当委托持有特种行业许可证的公章刻制业经营者刻制，并向公章刻制业经营者提交公安机关规定的证明文件和有关证明材料。
条件下的两项义务
-/
def check_d2131391aadc_13 : Branch := ⟨.dd, "单位或者机构需要刻制公章的", "", "委托持有特种行业许可证的公章刻制业经营者刻制", "向公章刻制业经营者提交公安机关规定的证明文件和有关证明材料"⟩
theorem rule_d2131391aadc_13 (e) :
    evaluate check_d2131391aadc_13 e = .opposed ↔ Violated check_d2131391aadc_13 e :=
  conflict_iff _ _
example : tests check_d2131391aadc_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第三十二条（节选）　未经授权，任何单位和个人不得使用。
分句条件禁止
-/
def check_55771e4f3040_32 : Branch := ⟨.b, "未经授权", "任何单位和个人", "使用", ""⟩
theorem rule_55771e4f3040_32 (e) :
    evaluate check_55771e4f3040_32 e = .opposed ↔ Violated check_55771e4f3040_32 e :=
  conflict_iff _ _
example : tests check_55771e4f3040_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第三十四条（节选）　医疗保障行政部门、税务部门、医疗保障经办机构、定点医药机构等有关部门和单位及其工作人员应当加强信息安全管理，不得泄露、篡改、损毁、非法向他人提供参保单位及个人的信息和商业秘密。
义务与禁止
-/
def check_b32455d340b4_34 : Branch := ⟨.db, "", "医疗保障行政部门、税务部门、医疗保障经办机构、定点医药机构等有关部门和单位及其工作人员", "加强信息安全管理", "泄露、篡改、损毁、非法向他人提供参保单位及个人的信息和商业秘密"⟩
theorem rule_b32455d340b4_34 (e) :
    evaluate check_b32455d340b4_34 e = .opposed ↔ Violated check_b32455d340b4_34 e :=
  conflict_iff _ _
example : tests check_b32455d340b4_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第二十八条（节选）　市、县（市、区）人民政府实施农村危旧房屋改造时，应当对经济困难的老年人家庭优先安排；
分句条件义务
-/
def check_5e3c948f57b0_28 : Branch := ⟨.d, "市、县（市、区）人民政府实施农村危旧房屋改造时", "", "对经济困难的老年人家庭优先安排", ""⟩
theorem rule_5e3c948f57b0_28 (e) :
    evaluate check_5e3c948f57b0_28 e = .opposed ↔ Violated check_5e3c948f57b0_28 e :=
  conflict_iff _ _
example : tests check_5e3c948f57b0_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第十三条（节选）　已经开工建设的，应当责令停止施工、限期改正；
分句条件义务
-/
def check_961704906fb9_13 : Branch := ⟨.d, "已经开工建设的", "", "责令停止施工、限期改正", ""⟩
theorem rule_961704906fb9_13 (e) :
    evaluate check_961704906fb9_13 e = .opposed ↔ Violated check_961704906fb9_13 e :=
  conflict_iff _ _
example : tests check_961704906fb9_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第十八条（节选）　已经建成的，不得投入生产、使用。
分句条件禁止
-/
def check_961704906fb9_18 : Branch := ⟨.b, "已经建成的", "", "投入生产、使用", ""⟩
theorem rule_961704906fb9_18 (e) :
    evaluate check_961704906fb9_18 e = .opposed ↔ Violated check_961704906fb9_18 e :=
  conflict_iff _ _
example : tests check_961704906fb9_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第十四条（节选）　公安机关交通管理部门在办理机动车和机动车驾驶证业务时，申请人应当如实提交规定的材料，并对材料来源的合法性和内容的真实性负责。
条件下的两项义务
-/
def check_fbea430a187b_14 : Branch := ⟨.dd, "公安机关交通管理部门在办理机动车和机动车驾驶证业务时", "申请人", "如实提交规定的材料", "对材料来源的合法性和内容的真实性负责"⟩
theorem rule_fbea430a187b_14 (e) :
    evaluate check_fbea430a187b_14 e = .opposed ↔ Violated check_fbea430a187b_14 e :=
  conflict_iff _ _
example : tests check_fbea430a187b_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第十九条（节选）　新建、改建、扩建道路的，建设单位应当同步编制交通工程设计方案，并征求公安机关交通管理部门的意见。
条件下的两项义务
-/
def check_fbea430a187b_19 : Branch := ⟨.dd, "新建、改建、扩建道路的", "建设单位", "同步编制交通工程设计方案", "征求公安机关交通管理部门的意见"⟩
theorem rule_fbea430a187b_19 (e) :
    evaluate check_fbea430a187b_19 e = .opposed ↔ Violated check_fbea430a187b_19 e :=
  conflict_iff _ _
example : tests check_fbea430a187b_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第二十三条（节选）　对道路进行维修、养护、清洁等作业的，应当避开交通流量高峰期，应当按照道路作业标准落实交通安全防护措施。
条件下的两项义务
-/
def check_fbea430a187b_23 : Branch := ⟨.dd, "对道路进行维修、养护、清洁等作业的", "", "避开交通流量高峰期", "按照道路作业标准落实交通安全防护措施"⟩
theorem rule_fbea430a187b_23 (e) :
    evaluate check_fbea430a187b_23 e = .opposed ↔ Violated check_fbea430a187b_23 e :=
  conflict_iff _ _
example : tests check_fbea430a187b_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第二十九条（节选）　机动车在城市道路发生故障时，驾驶人应当迅速将车辆移至不妨碍交通的地点，并按规定设置警示标志。
条件下的两项义务
-/
def check_fbea430a187b_29 : Branch := ⟨.dd, "机动车在城市道路发生故障时", "驾驶人", "迅速将车辆移至不妨碍交通的地点", "按规定设置警示标志"⟩
theorem rule_fbea430a187b_29 (e) :
    evaluate check_fbea430a187b_29 e = .opposed ↔ Violated check_fbea430a187b_29 e :=
  conflict_iff _ _
example : tests check_fbea430a187b_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第六十五条（节选）　公安机关交通管理部门因处理交通违法及交通事故需要扣留车辆的，不得向当事人收取拖车费、停车保管费，所产生费用由市、县（市、区）人民政府财政保障。
分句条件禁止
-/
def check_fbea430a187b_65 : Branch := ⟨.b, "公安机关交通管理部门因处理交通违法及交通事故需要扣留车辆的", "", "向当事人收取拖车费、停车保管费，所产生费用由市、县（市、区）人民政府财政保障", ""⟩
theorem rule_fbea430a187b_65 (e) :
    evaluate check_fbea430a187b_65 e = .opposed ↔ Violated check_fbea430a187b_65 e :=
  conflict_iff _ _
example : tests check_fbea430a187b_65 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第二十三条（节选）　涉嫌职务犯罪的，应当及时移送检察机关。
分句条件义务
-/
def check_42ecadf79dfa_23 : Branch := ⟨.d, "涉嫌职务犯罪的", "", "及时移送检察机关", ""⟩
theorem rule_42ecadf79dfa_23 (e) :
    evaluate check_42ecadf79dfa_23 e = .opposed ↔ Violated check_42ecadf79dfa_23 e :=
  conflict_iff _ _
example : tests check_42ecadf79dfa_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
