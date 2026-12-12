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

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第八条（节选）　总体规划报批前，应当提请市人民代表大会常务委员会审议；
分句条件义务
-/
def check_af72032b615f_8 : Branch := ⟨.d, "总体规划报批前", "", "提请市人民代表大会常务委员会审议", ""⟩
theorem rule_af72032b615f_8 (e) :
    evaluate check_af72032b615f_8 e = .opposed ↔ Violated check_af72032b615f_8 e :=
  conflict_iff _ _
example : tests check_af72032b615f_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四十二条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并对人才受到的损失依法给予补偿。
条件下的两项义务
-/
def check_fd0676113048_42 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "对人才受到的损失依法给予补偿"⟩
theorem rule_fd0676113048_42 (e) :
    evaluate check_fd0676113048_42 e = .opposed ↔ Violated check_fd0676113048_42 e :=
  conflict_iff _ _
example : tests check_fd0676113048_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第四十二条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_9873515ea450_42 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_9873515ea450_42 (e) :
    evaluate check_9873515ea450_42 e = .opposed ↔ Violated check_9873515ea450_42 e :=
  conflict_iff _ _
example : tests check_9873515ea450_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第六十二条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_ba56b5dabdff_62 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_ba56b5dabdff_62 (e) :
    evaluate check_ba56b5dabdff_62 e = .opposed ↔ Violated check_ba56b5dabdff_62 e :=
  conflict_iff _ _
example : tests check_ba56b5dabdff_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第十六条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对经营主体受到的损失予以补偿。
条件下的两项义务
-/
def check_45549668c7df_16 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对经营主体受到的损失予以补偿"⟩
theorem rule_45549668c7df_16 (e) :
    evaluate check_45549668c7df_16 e = .opposed ↔ Violated check_45549668c7df_16 e :=
  conflict_iff _ _
example : tests check_45549668c7df_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第二十条（节选）　突发事件处置中临时征用经营主体的动产或者不动产的，应当依法给予补偿，并及时返还。
条件下的两项义务
-/
def check_45549668c7df_20 : Branch := ⟨.dd, "突发事件处置中临时征用经营主体的动产或者不动产的", "", "依法给予补偿", "及时返还"⟩
theorem rule_45549668c7df_20 (e) :
    evaluate check_45549668c7df_20 e = .opposed ↔ Violated check_45549668c7df_20 e :=
  conflict_iff _ _
example : tests check_45549668c7df_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941090209147d3
原文节选
第三十五条（节选）　任何单位不得阻挠、拒绝市住房公积金管理中心的监督检查，不得谎报、瞒报相关信息。
两项禁止
-/
def check_d5befb561a8b_35 : Branch := ⟨.bb, "", "任何单位", "阻挠、拒绝市住房公积金管理中心的监督检查", "谎报、瞒报相关信息"⟩
theorem rule_d5befb561a8b_35 (e) :
    evaluate check_d5befb561a8b_35 e = .opposed ↔ Violated check_d5befb561a8b_35 e :=
  conflict_iff _ _
example : tests check_d5befb561a8b_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第四十条（节选）　任何单位不得对中小企业执行目录清单之外的行政事业性收费，不得对中小企业擅自提高收费标准、扩大收费范围。
两项禁止
-/
def check_4fb0b796d6ac_40 : Branch := ⟨.bb, "", "任何单位", "对中小企业执行目录清单之外的行政事业性收费", "对中小企业擅自提高收费标准、扩大收费范围"⟩
theorem rule_4fb0b796d6ac_40 (e) :
    evaluate check_4fb0b796d6ac_40 e = .opposed ↔ Violated check_4fb0b796d6ac_40 e :=
  conflict_iff _ _
example : tests check_4fb0b796d6ac_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666a630757c52
原文节选
第四十一条（节选）　市、县（市）区人民政府及其有关部门应当履行向中小企业依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约。
义务与禁止
-/
def check_4fb0b796d6ac_41 : Branch := ⟨.db, "", "市、县（市）区人民政府及其有关部门", "履行向中小企业依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约"⟩
theorem rule_4fb0b796d6ac_41 (e) :
    evaluate check_4fb0b796d6ac_41 e = .opposed ↔ Violated check_4fb0b796d6ac_41 e :=
  conflict_iff _ _
example : tests check_4fb0b796d6ac_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第十三条（节选）　任何单位或者个人不得擅自改变体育设施的建设项目和功能，不得缩小其建设规模和降低其用地指标。
两项禁止
-/
def check_a12901c45cbf_13 : Branch := ⟨.bb, "", "任何单位或者个人", "擅自改变体育设施的建设项目和功能", "缩小其建设规模和降低其用地指标"⟩
theorem rule_a12901c45cbf_13 (e) :
    evaluate check_a12901c45cbf_13 e = .opposed ↔ Violated check_a12901c45cbf_13 e :=
  conflict_iff _ _
example : tests check_a12901c45cbf_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第十九条（节选）　公共体育设施管理单位不得开展与公共体育设施功能、特点不相适应的服务，不得将公共体育设施的主体部分用于非体育活动。
两项禁止
-/
def check_a12901c45cbf_19 : Branch := ⟨.bb, "", "公共体育设施管理单位", "开展与公共体育设施功能、特点不相适应的服务", "将公共体育设施的主体部分用于非体育活动"⟩
theorem rule_a12901c45cbf_19 (e) :
    evaluate check_a12901c45cbf_19 e = .opposed ↔ Violated check_a12901c45cbf_19 e :=
  conflict_iff _ _
example : tests check_a12901c45cbf_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666afb4227d8a
原文节选
第二十八条（节选）　公共交通经营者及其从业人员发现公共交通工具、场站范围内发生侵害他人人身或者财产安全的违法犯罪行为的，应当制止，并及时向公安机关报告。
条件下的两项义务
-/
def check_9f34d4ba9c4c_28 : Branch := ⟨.dd, "公共交通经营者及其从业人员发现公共交通工具、场站范围内发生侵害他人人身或者财产安全的违法犯罪行为的", "", "制止", "及时向公安机关报告"⟩
theorem rule_9f34d4ba9c4c_28 (e) :
    evaluate check_9f34d4ba9c4c_28 e = .opposed ↔ Violated check_9f34d4ba9c4c_28 e :=
  conflict_iff _ _
example : tests check_9f34d4ba9c4c_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第三十八条（节选）　造成损失的，应当赔偿，并处以造成损失金额三至五倍的罚款。
条件下的两项义务
-/
def check_5dd8178d2b35_38 : Branch := ⟨.dd, "造成损失的", "", "赔偿", "处以造成损失金额三至五倍的罚款"⟩
theorem rule_5dd8178d2b35_38 (e) :
    evaluate check_5dd8178d2b35_38 e = .opposed ↔ Violated check_5dd8178d2b35_38 e :=
  conflict_iff _ _
example : tests check_5dd8178d2b35_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第十六条（节选）　携带外地犬只进入养犬重点管理区停留七日以上六个月以内的，应当自进入养犬重点管理区起三日内到公安机关备案，提供养犬人的身份证明、居所证明、犬只免疫证明。
分句条件义务
-/
def check_f608e370159b_16 : Branch := ⟨.d, "携带外地犬只进入养犬重点管理区停留七日以上六个月以内的", "", "自进入养犬重点管理区起三日内到公安机关备案，提供养犬人的身份证明、居所证明、犬只免疫证明", ""⟩
theorem rule_f608e370159b_16 (e) :
    evaluate check_f608e370159b_16 e = .opposed ↔ Violated check_f608e370159b_16 e :=
  conflict_iff _ _
example : tests check_f608e370159b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第四十一条（节选）　在老年人突发危重疾病时，应当及时转送医疗机构救治并通知其联系人；
分句条件义务
-/
def check_1f7058b70cb9_41 : Branch := ⟨.d, "在老年人突发危重疾病时", "", "及时转送医疗机构救治并通知其联系人", ""⟩
theorem rule_1f7058b70cb9_41 (e) :
    evaluate check_1f7058b70cb9_41 e = .opposed ↔ Violated check_1f7058b70cb9_41 e :=
  conflict_iff _ _
example : tests check_1f7058b70cb9_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第五十二条（节选）　当事人要求听证的，农业机械管理部门应当组织听证。
分句条件义务
-/
def check_9a302beea501_52 : Branch := ⟨.d, "当事人要求听证的", "农业机械管理部门", "组织听证", ""⟩
theorem rule_9a302beea501_52 (e) :
    evaluate check_9a302beea501_52 e = .opposed ↔ Violated check_9a302beea501_52 e :=
  conflict_iff _ _
example : tests check_9a302beea501_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市动物诊疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755465c62550
原文节选
第十七条（节选）　动物诊疗机构应当在当地人民政府的组织和指导监督下开展动物免疫工作，不得擅自从事国家强制免疫计划项目的免疫以及治疗活动。
义务与禁止
-/
def check_05eda03d566b_17 : Branch := ⟨.db, "", "动物诊疗机构", "在当地人民政府的组织和指导监督下开展动物免疫工作", "擅自从事国家强制免疫计划项目的免疫以及治疗活动"⟩
theorem rule_05eda03d566b_17 (e) :
    evaluate check_05eda03d566b_17 e = .opposed ↔ Violated check_05eda03d566b_17 e :=
  conflict_iff _ _
example : tests check_05eda03d566b_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a339ea5078
原文节选
第十三条（节选）　无自行利用、处置能力的，应当根据就近的原则，委托持有危险废物经营许可证的单位进行收集、贮存、利用、处置。
分句条件义务
-/
def check_2f418fe841d4_13 : Branch := ⟨.d, "无自行利用、处置能力的", "", "根据就近的原则，委托持有危险废物经营许可证的单位进行收集、贮存、利用、处置", ""⟩
theorem rule_2f418fe841d4_13 (e) :
    evaluate check_2f418fe841d4_13 e = .opposed ↔ Violated check_2f418fe841d4_13 e :=
  conflict_iff _ _
example : tests check_2f418fe841d4_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第二十条（节选）　保护规划报送审批前，保护规划的组织编制机关应当广泛征求有关部门、专家和公众的意见；
分句条件义务
-/
def check_f7ea3c4dc2b8_20 : Branch := ⟨.d, "保护规划报送审批前", "保护规划的组织编制机关", "广泛征求有关部门、专家和公众的意见", ""⟩
theorem rule_f7ea3c4dc2b8_20 (e) :
    evaluate check_f7ea3c4dc2b8_20 e = .opposed ↔ Violated check_f7ea3c4dc2b8_20 e :=
  conflict_iff _ _
example : tests check_f7ea3c4dc2b8_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第十一条（节选）　通过网络餐饮平台提供餐饮外卖服务的，应当在平台页面上向消费者提供餐品分量、规格或者建议消费人数等信息；
分句条件义务
-/
def check_30883d445a01_11 : Branch := ⟨.d, "通过网络餐饮平台提供餐饮外卖服务的", "", "在平台页面上向消费者提供餐品分量、规格或者建议消费人数等信息", ""⟩
theorem rule_30883d445a01_11 (e) :
    evaluate check_30883d445a01_11 e = .opposed ↔ Violated check_30883d445a01_11 e :=
  conflict_iff _ _
example : tests check_30883d445a01_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第十二条（节选）　保障性安居工程建设、旧城区改建征收房屋的，应当纳入市、区国民经济和社会发展年度计划；
分句条件义务
-/
def check_71d2fef7b361_12 : Branch := ⟨.d, "保障性安居工程建设、旧城区改建征收房屋的", "", "纳入市、区国民经济和社会发展年度计划", ""⟩
theorem rule_71d2fef7b361_12 (e) :
    evaluate check_71d2fef7b361_12 e = .opposed ↔ Violated check_71d2fef7b361_12 e :=
  conflict_iff _ _
example : tests check_71d2fef7b361_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第四十三条（节选）　列入协助政府工作事项清单的，市、县（市）区人民政府有关部门应当提供与事项任务匹配的工作经费、条件和信息支持，并负责业务指导。
条件下的两项义务
-/
def check_913c11d90d70_43 : Branch := ⟨.dd, "列入协助政府工作事项清单的", "市、县（市）区人民政府有关部门", "提供与事项任务匹配的工作经费、条件和信息支持", "负责业务指导"⟩
theorem rule_913c11d90d70_43 (e) :
    evaluate check_913c11d90d70_43 e = .opposed ↔ Violated check_913c11d90d70_43 e :=
  conflict_iff _ _
example : tests check_913c11d90d70_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第二十三条（节选）　市、县（市）人民政府在批准县（市）、镇总体规划、乡规划前，应当组织专家论证，并征求相关部门意见。
条件下的两项义务
-/
def check_5152916e18a2_23 : Branch := ⟨.dd, "市、县（市）人民政府在批准县（市）、镇总体规划、乡规划前", "", "组织专家论证", "征求相关部门意见"⟩
theorem rule_5152916e18a2_23 (e) :
    evaluate check_5152916e18a2_23 e = .opposed ↔ Violated check_5152916e18a2_23 e :=
  conflict_iff _ _
example : tests check_5152916e18a2_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第三十六条（节选）　因修改规划给利害关系人合法权益造成损失的，应当依法给予补偿。
分句条件义务
-/
def check_5152916e18a2_36 : Branch := ⟨.d, "因修改规划给利害关系人合法权益造成损失的", "", "依法给予补偿", ""⟩
theorem rule_5152916e18a2_36 (e) :
    evaluate check_5152916e18a2_36 e = .opposed ↔ Violated check_5152916e18a2_36 e :=
  conflict_iff _ _
example : tests check_5152916e18a2_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第六十八条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_5152916e18a2_68 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_5152916e18a2_68 (e) :
    evaluate check_5152916e18a2_68 e = .opposed ↔ Violated check_5152916e18a2_68 e :=
  conflict_iff _ _
example : tests check_5152916e18a2_68 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第十五条（节选）　城市供热管线需要穿越单位庭院、厂区或者住宅小区时，相关单位和个人应当提供必要的便利；
分句条件义务
-/
def check_50454684dd2d_15 : Branch := ⟨.d, "城市供热管线需要穿越单位庭院、厂区或者住宅小区时", "相关单位和个人", "提供必要的便利", ""⟩
theorem rule_50454684dd2d_15 (e) :
    evaluate check_50454684dd2d_15 e = .opposed ↔ Violated check_50454684dd2d_15 e :=
  conflict_iff _ _
example : tests check_50454684dd2d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第二十八条（节选）　发现共用供热设施存在隐患的，应当及时消除；
分句条件义务
-/
def check_50454684dd2d_28 : Branch := ⟨.d, "发现共用供热设施存在隐患的", "", "及时消除", ""⟩
theorem rule_50454684dd2d_28 (e) :
    evaluate check_50454684dd2d_28 e = .opposed ↔ Violated check_50454684dd2d_28 e :=
  conflict_iff _ _
example : tests check_50454684dd2d_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第四十九条（节选）　对供热经营企业的供热设施实施应急接管的，应当听取被接管企业的陈述申辩，并在供热范围内公告。
条件下的两项义务
-/
def check_50454684dd2d_49 : Branch := ⟨.dd, "对供热经营企业的供热设施实施应急接管的", "", "听取被接管企业的陈述申辩", "在供热范围内公告"⟩
theorem rule_50454684dd2d_49 (e) :
    evaluate check_50454684dd2d_49 e = .opposed ↔ Violated check_50454684dd2d_49 e :=
  conflict_iff _ _
example : tests check_50454684dd2d_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第十条（节选）　建设项目批准、核准文件要求配套建设城市公共汽电车客运服务设施的，建设单位应当按照要求建设相关设施并同步投入使用。
分句条件义务
-/
def check_73c706626289_10 : Branch := ⟨.d, "建设项目批准、核准文件要求配套建设城市公共汽电车客运服务设施的", "建设单位", "按照要求建设相关设施并同步投入使用", ""⟩
theorem rule_73c706626289_10 (e) :
    evaluate check_73c706626289_10 e = .opposed ↔ Violated check_73c706626289_10 e :=
  conflict_iff _ _
example : tests check_73c706626289_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第三十八条（节选）　任何单位和个人不得故意损坏或者擅自移动、遮挡公交站牌、站亭、安全警示标志、监控设备、安全防护设备，不得在非紧急状态下擅自操作有安全警示标志的安全设备。
两项禁止
-/
def check_73c706626289_38 : Branch := ⟨.bb, "", "任何单位和个人", "故意损坏或者擅自移动、遮挡公交站牌、站亭、安全警示标志、监控设备、安全防护设备", "在非紧急状态下擅自操作有安全警示标志的安全设备"⟩
theorem rule_73c706626289_38 (e) :
    evaluate check_73c706626289_38 e = .opposed ↔ Violated check_73c706626289_38 e :=
  conflict_iff _ _
example : tests check_73c706626289_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第三十九条（节选）　经营企业利用城市公共汽电车客运服务设施和车辆设置广告的，应当遵守有关广告管理的法律、法规规定，不得影响城市公共交通运营安全。
条件下的义务与禁止
-/
def check_73c706626289_39 : Branch := ⟨.db, "经营企业利用城市公共汽电车客运服务设施和车辆设置广告的", "", "遵守有关广告管理的法律、法规规定", "影响城市公共交通运营安全"⟩
theorem rule_73c706626289_39 (e) :
    evaluate check_73c706626289_39 e = .opposed ↔ Violated check_73c706626289_39 e :=
  conflict_iff _ _
example : tests check_73c706626289_39 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7f5644d4
原文节选
第二十七条（节选）　管理人员在执行检查任务时，应当着统一识别服装，并出示行政执法证件。
条件下的两项义务
-/
def check_8fad988accee_27 : Branch := ⟨.dd, "管理人员在执行检查任务时", "", "着统一识别服装", "出示行政执法证件"⟩
theorem rule_8fad988accee_27 (e) :
    evaluate check_8fad988accee_27 e = .opposed ↔ Violated check_8fad988accee_27 e :=
  conflict_iff _ _
example : tests check_8fad988accee_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第十四条（节选）　凡结构和平面布置等改变的，应当重新编制建设工程档案，并在工程竣工验收合格之日起三个月内向城建档案管理机构报送。
条件下的两项义务
-/
def check_36271675561a_14 : Branch := ⟨.dd, "凡结构和平面布置等改变的", "", "重新编制建设工程档案", "在工程竣工验收合格之日起三个月内向城建档案管理机构报送"⟩
theorem rule_36271675561a_14 (e) :
    evaluate check_36271675561a_14 e = .opposed ↔ Violated check_36271675561a_14 e :=
  conflict_iff _ _
example : tests check_36271675561a_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第二十九条（节选）　住房保障和房屋管理部门应当提高房屋租赁合同备案服务水平，不得就房屋租赁合同备案收取任何费用。
义务与禁止
-/
def check_264a0976f5e9_29 : Branch := ⟨.db, "", "住房保障和房屋管理部门", "提高房屋租赁合同备案服务水平", "就房屋租赁合同备案收取任何费用"⟩
theorem rule_264a0976f5e9_29 (e) :
    evaluate check_264a0976f5e9_29 e = .opposed ↔ Violated check_264a0976f5e9_29 e :=
  conflict_iff _ _
example : tests check_264a0976f5e9_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第四十二条（节选）　属加盟类机构的，应当在机构及门店招牌上注明加盟品牌，并在经营场所内张贴品牌授权文件。
条件下的两项义务
-/
def check_264a0976f5e9_42 : Branch := ⟨.dd, "属加盟类机构的", "", "在机构及门店招牌上注明加盟品牌", "在经营场所内张贴品牌授权文件"⟩
theorem rule_264a0976f5e9_42 (e) :
    evaluate check_264a0976f5e9_42 e = .opposed ↔ Violated check_264a0976f5e9_42 e :=
  conflict_iff _ _
example : tests check_264a0976f5e9_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第十五条（节选）　房地产开发用地使用权出让或者划拨前，市住房保障和房屋管理主管部门应当对房地产开发项目的性质、规模以及开发期限提出书面意见；
分句条件义务
-/
def check_f1305c0c50b3_15 : Branch := ⟨.d, "房地产开发用地使用权出让或者划拨前", "市住房保障和房屋管理主管部门", "对房地产开发项目的性质、规模以及开发期限提出书面意见", ""⟩
theorem rule_f1305c0c50b3_15 (e) :
    evaluate check_f1305c0c50b3_15 e = .opposed ↔ Violated check_f1305c0c50b3_15 e :=
  conflict_iff _ _
example : tests check_f1305c0c50b3_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第二十三条（节选）　新建住宅小区项目整体竣工后，开发企业应当向市住房保障和房屋管理主管部门书面报告，领取《住宅质量保证书》和《住宅使用说明书》。
分句条件义务
-/
def check_f1305c0c50b3_23 : Branch := ⟨.d, "新建住宅小区项目整体竣工后", "开发企业", "向市住房保障和房屋管理主管部门书面报告，领取《住宅质量保证书》和《住宅使用说明书》", ""⟩
theorem rule_f1305c0c50b3_23 (e) :
    evaluate check_f1305c0c50b3_23 e = .opposed ↔ Violated check_f1305c0c50b3_23 e :=
  conflict_iff _ _
example : tests check_f1305c0c50b3_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第二十七条（节选）　销售现房的，应当到市不动产登记主管部门办理房屋首次登记。
分句条件义务
-/
def check_f1305c0c50b3_27 : Branch := ⟨.d, "销售现房的", "", "到市不动产登记主管部门办理房屋首次登记", ""⟩
theorem rule_f1305c0c50b3_27 (e) :
    evaluate check_f1305c0c50b3_27 e = .opposed ↔ Violated check_f1305c0c50b3_27 e :=
  conflict_iff _ _
example : tests check_f1305c0c50b3_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第十三条（节选）　发生危及房屋安全情形的，建设单位应当及时排除险情，并向房屋所在地的区房屋安全主管部门报告。
条件下的两项义务
-/
def check_f9676546c285_13 : Branch := ⟨.dd, "发生危及房屋安全情形的", "建设单位", "及时排除险情", "向房屋所在地的区房屋安全主管部门报告"⟩
theorem rule_f9676546c285_13 (e) :
    evaluate check_f9676546c285_13 e = .opposed ↔ Violated check_f9676546c285_13 e :=
  conflict_iff _ _
example : tests check_f9676546c285_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第二十二条（节选）　房屋安全责任人及使用人拒不迁出的，区人民政府应当及时按照应急预案组织相关部门采取必要措施。
分句条件义务
-/
def check_f9676546c285_22 : Branch := ⟨.d, "房屋安全责任人及使用人拒不迁出的", "区人民政府", "及时按照应急预案组织相关部门采取必要措施", ""⟩
theorem rule_f9676546c285_22 (e) :
    evaluate check_f9676546c285_22 e = .opposed ↔ Violated check_f9676546c285_22 e :=
  conflict_iff _ _
example : tests check_f9676546c285_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第二十七条（节选）　房屋安全管理人员依法履行职责时，应当两人以上参加，并出示执法证件。
条件下的两项义务
-/
def check_f9676546c285_27 : Branch := ⟨.dd, "房屋安全管理人员依法履行职责时", "", "两人以上参加", "出示执法证件"⟩
theorem rule_f9676546c285_27 (e) :
    evaluate check_f9676546c285_27 e = .opposed ↔ Violated check_f9676546c285_27 e :=
  conflict_iff _ _
example : tests check_f9676546c285_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三十五条（节选）　城市管理有关部门在执法过程中需要调查取证的，单位和个人应当予以配合；
分句条件义务
-/
def check_0b4d06f02c98_35 : Branch := ⟨.d, "城市管理有关部门在执法过程中需要调查取证的", "单位和个人", "予以配合", ""⟩
theorem rule_0b4d06f02c98_35 (e) :
    evaluate check_0b4d06f02c98_35 e = .opposed ↔ Violated check_0b4d06f02c98_35 e :=
  conflict_iff _ _
example : tests check_0b4d06f02c98_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第四十九条（节选）　当事人不在场的，城市管理有关部门应当在事后立即通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_0b4d06f02c98_49 : Branch := ⟨.dd, "当事人不在场的", "城市管理有关部门", "在事后立即通知当事人", "依法作出处理"⟩
theorem rule_0b4d06f02c98_49 (e) :
    evaluate check_0b4d06f02c98_49 e = .opposed ↔ Violated check_0b4d06f02c98_49 e :=
  conflict_iff _ _
example : tests check_0b4d06f02c98_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第二十五条（节选）　供电、供热、供气、电信、交通、给排水及其他城市基础设施建设项目可能影响城市绿化的，建设单位应当在设计、施工前，会同城市绿地管理单位确定保护措施。
分句条件义务
-/
def check_6bf7c35e6774_25 : Branch := ⟨.d, "供电、供热、供气、电信、交通、给排水及其他城市基础设施建设项目可能影响城市绿化的", "建设单位", "在设计、施工前，会同城市绿地管理单位确定保护措施", ""⟩
theorem rule_6bf7c35e6774_25 (e) :
    evaluate check_6bf7c35e6774_25 e = .opposed ↔ Violated check_6bf7c35e6774_25 e :=
  conflict_iff _ _
example : tests check_6bf7c35e6774_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第十三条（节选）　用水单位需要增加市政供水用水量的，应当到节约用水管理部门申请用水计划指标，并按有关规定缴纳给水工程建设费。
条件下的两项义务
-/
def check_fcab172d4a99_13 : Branch := ⟨.dd, "用水单位需要增加市政供水用水量的", "", "到节约用水管理部门申请用水计划指标", "按有关规定缴纳给水工程建设费"⟩
theorem rule_fcab172d4a99_13 (e) :
    evaluate check_fcab172d4a99_13 e = .opposed ↔ Violated check_fcab172d4a99_13 e :=
  conflict_iff _ _
example : tests check_fcab172d4a99_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第二十八条（节选）　当产品结构或工艺发生变化时，应当在半年内及时复测。
分句条件义务
-/
def check_fcab172d4a99_28 : Branch := ⟨.d, "当产品结构或工艺发生变化时", "", "在半年内及时复测", ""⟩
theorem rule_fcab172d4a99_28 (e) :
    evaluate check_fcab172d4a99_28 e = .opposed ↔ Violated check_fcab172d4a99_28 e :=
  conflict_iff _ _
example : tests check_fcab172d4a99_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第十七条（节选）　单位的工作人员出现性侵害、虐待、拐卖、暴力伤害等违法犯罪的，应当及时解聘，并按照规定报告有关部门。
条件下的两项义务
-/
def check_9f45e7c83c59_17 : Branch := ⟨.dd, "单位的工作人员出现性侵害、虐待、拐卖、暴力伤害等违法犯罪的", "", "及时解聘", "按照规定报告有关部门"⟩
theorem rule_9f45e7c83c59_17 (e) :
    evaluate check_9f45e7c83c59_17 e = .opposed ↔ Violated check_9f45e7c83c59_17 e :=
  conflict_iff _ _
example : tests check_9f45e7c83c59_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第三十九条（节选）　符合条件的，法律援助机构、司法机关应当依法提供法律援助、司法救助。
分句条件义务
-/
def check_9f45e7c83c59_39 : Branch := ⟨.d, "符合条件的", "法律援助机构、司法机关", "依法提供法律援助、司法救助", ""⟩
theorem rule_9f45e7c83c59_39 (e) :
    evaluate check_9f45e7c83c59_39 e = .opposed ↔ Violated check_9f45e7c83c59_39 e :=
  conflict_iff _ _
example : tests check_9f45e7c83c59_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第九条（节选）　居住区分期建设的，应当在首期建设配套幼儿园并同步验收。
分句条件义务
-/
def check_d9106782bc39_9 : Branch := ⟨.d, "居住区分期建设的", "", "在首期建设配套幼儿园并同步验收", ""⟩
theorem rule_d9106782bc39_9 (e) :
    evaluate check_d9106782bc39_9 e = .opposed ↔ Violated check_d9106782bc39_9 e :=
  conflict_iff _ _
example : tests check_d9106782bc39_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第二十七条（节选）　已取得中小学教师资格的，应当接受教育主管部门组织的专业培训并取得合格证书；
分句条件义务
-/
def check_d9106782bc39_27 : Branch := ⟨.d, "已取得中小学教师资格的", "", "接受教育主管部门组织的专业培训并取得合格证书", ""⟩
theorem rule_d9106782bc39_27 (e) :
    evaluate check_d9106782bc39_27 e = .opposed ↔ Violated check_d9106782bc39_27 e :=
  conflict_iff _ _
example : tests check_d9106782bc39_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第十九条（节选）　从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_df78ac8642fc_19 : Branch := ⟨.d, "从业人员在一百人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_df78ac8642fc_19 (e) :
    evaluate check_df78ac8642fc_19 e = .opposed ↔ Violated check_df78ac8642fc_19 e :=
  conflict_iff _ _
example : tests check_df78ac8642fc_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第三十三条（节选）　在城镇人口密集区从事易燃易爆物品、危险化学品经营的，应当按照有关法律、法规，采取必要的安全保障措施。
分句条件义务
-/
def check_df78ac8642fc_33 : Branch := ⟨.d, "在城镇人口密集区从事易燃易爆物品、危险化学品经营的", "", "按照有关法律、法规，采取必要的安全保障措施", ""⟩
theorem rule_df78ac8642fc_33 (e) :
    evaluate check_df78ac8642fc_33 e = .opposed ↔ Violated check_df78ac8642fc_33 e :=
  conflict_iff _ _
example : tests check_df78ac8642fc_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第五十八条（节选）　生产安全事故发生后，市、县（市）区人民政府应当按照事故等级和管理权限组织事故调查组进行调查，并做出处理。
条件下的两项义务
-/
def check_df78ac8642fc_58 : Branch := ⟨.dd, "生产安全事故发生后", "市、县（市）区人民政府", "按照事故等级和管理权限组织事故调查组进行调查", "做出处理"⟩
theorem rule_df78ac8642fc_58 (e) :
    evaluate check_df78ac8642fc_58 e = .opposed ↔ Violated check_df78ac8642fc_58 e :=
  conflict_iff _ _
example : tests check_df78ac8642fc_58 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第二十三条（节选）　经出租汽车驾驶员从业资格考试合格的，市交通运输主管部门应当向巡游出租汽车驾驶员核发巡游出租汽车驾驶员从业资格证，向网络预约出租汽车驾驶员核发网络预约出租汽车驾驶员从业资格证。
分句条件义务
-/
def check_b03e8c085231_23 : Branch := ⟨.d, "经出租汽车驾驶员从业资格考试合格的", "市交通运输主管部门", "向巡游出租汽车驾驶员核发巡游出租汽车驾驶员从业资格证，向网络预约出租汽车驾驶员核发网络预约出租汽车驾驶员从业资格证", ""⟩
theorem rule_b03e8c085231_23 (e) :
    evaluate check_b03e8c085231_23 e = .opposed ↔ Violated check_b03e8c085231_23 e :=
  conflict_iff _ _
example : tests check_b03e8c085231_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第四十条（节选）　出租汽车经营者、驾驶员以及其他单位和个人不得干扰、屏蔽出租汽车相关设备数据传输信号，不得篡改出租汽车相关设备记录和生成的数据。
两项禁止
-/
def check_b03e8c085231_40 : Branch := ⟨.bb, "", "出租汽车经营者、驾驶员以及其他单位和个人", "干扰、屏蔽出租汽车相关设备数据传输信号", "篡改出租汽车相关设备记录和生成的数据"⟩
theorem rule_b03e8c085231_40 (e) :
    evaluate check_b03e8c085231_40 e = .opposed ↔ Violated check_b03e8c085231_40 e :=
  conflict_iff _ _
example : tests check_b03e8c085231_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b5abd64bb9
原文节选
第十四条（节选）　任何国家机关、社会团体和个人不得强制少数民族公民信仰宗教或者不信仰宗教，不得歧视信仰宗教和不信仰宗教的少数民族公民。
两项禁止
-/
def check_0f14257b68c7_14 : Branch := ⟨.bb, "", "任何国家机关、社会团体和个人", "强制少数民族公民信仰宗教或者不信仰宗教", "歧视信仰宗教和不信仰宗教的少数民族公民"⟩
theorem rule_0f14257b68c7_14 (e) :
    evaluate check_0f14257b68c7_14 e = .opposed ↔ Violated check_0f14257b68c7_14 e :=
  conflict_iff _ _
example : tests check_0f14257b68c7_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第二十八条（节选）　尚未制定规划的，应当符合市容和环境卫生主管部门规定的位置、体量、数量等要求。
分句条件义务
-/
def check_19bd959a2791_28 : Branch := ⟨.d, "尚未制定规划的", "", "符合市容和环境卫生主管部门规定的位置、体量、数量等要求", ""⟩
theorem rule_19bd959a2791_28 (e) :
    evaluate check_19bd959a2791_28 e = .opposed ↔ Violated check_19bd959a2791_28 e :=
  conflict_iff _ _
example : tests check_19bd959a2791_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第六十二条（节选）　施工单位建设环境卫生设施时，应当按照批准的设计方案进行施工，保证工程质量。
分句条件义务
-/
def check_19bd959a2791_62 : Branch := ⟨.d, "施工单位建设环境卫生设施时", "", "按照批准的设计方案进行施工，保证工程质量", ""⟩
theorem rule_19bd959a2791_62 (e) :
    evaluate check_19bd959a2791_62 e = .opposed ↔ Violated check_19bd959a2791_62 e :=
  conflict_iff _ _
example : tests check_19bd959a2791_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第六十六条（节选）　当事人不在场的，市容和环境卫生主管部门应当在事后立即通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_19bd959a2791_66 : Branch := ⟨.dd, "当事人不在场的", "市容和环境卫生主管部门", "在事后立即通知当事人", "依法作出处理"⟩
theorem rule_19bd959a2791_66 (e) :
    evaluate check_19bd959a2791_66 e = .opposed ↔ Violated check_19bd959a2791_66 e :=
  conflict_iff _ _
example : tests check_19bd959a2791_66 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第十七条（节选）　需要封闭道路的，应当经市政设施主管部门和公安交通主管部门批准，并事先发布通告。
条件下的两项义务
-/
def check_232aed0c9b24_17 : Branch := ⟨.dd, "需要封闭道路的", "", "经市政设施主管部门和公安交通主管部门批准", "事先发布通告"⟩
theorem rule_232aed0c9b24_17 (e) :
    evaluate check_232aed0c9b24_17 e = .opposed ↔ Violated check_232aed0c9b24_17 e :=
  conflict_iff _ _
example : tests check_232aed0c9b24_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第十八条（节选）　占用城市道路设置交通标志杆、线杆、路灯杆、消火栓、井盖、邮筒、废物箱、公共交通站牌（亭）等设施的，产权单位应当建立健全档案资料，并将档案资料报送至市政设施主管部门。
条件下的两项义务
-/
def check_232aed0c9b24_18 : Branch := ⟨.dd, "占用城市道路设置交通标志杆、线杆、路灯杆、消火栓、井盖、邮筒、废物箱、公共交通站牌（亭）等设施的", "产权单位", "建立健全档案资料", "将档案资料报送至市政设施主管部门"⟩
theorem rule_232aed0c9b24_18 (e) :
    evaluate check_232aed0c9b24_18 e = .opposed ↔ Violated check_232aed0c9b24_18 e :=
  conflict_iff _ _
example : tests check_232aed0c9b24_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第二十条（节选）　经批准临时占用城市道路的，不得损坏城市道路；
分句条件禁止
-/
def check_232aed0c9b24_20 : Branch := ⟨.b, "经批准临时占用城市道路的", "", "损坏城市道路", ""⟩
theorem rule_232aed0c9b24_20 (e) :
    evaluate check_232aed0c9b24_20 e = .opposed ↔ Violated check_232aed0c9b24_20 e :=
  conflict_iff _ _
example : tests check_232aed0c9b24_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第二十一条（节选）　涉及地下管线的，应当提前通知管线产权单位或者管理单位到现场实施看护；
分句条件义务
-/
def check_232aed0c9b24_21 : Branch := ⟨.d, "涉及地下管线的", "", "提前通知管线产权单位或者管理单位到现场实施看护", ""⟩
theorem rule_232aed0c9b24_21 (e) :
    evaluate check_232aed0c9b24_21 e = .opposed ↔ Violated check_232aed0c9b24_21 e :=
  conflict_iff _ _
example : tests check_232aed0c9b24_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第四十八条（节选）　因不可抗力致使树木严重危及城市照明设施安全运行的，市政设施主管部门应当采取紧急措施组织修剪，并同时通知林业和园林主管部门。
条件下的两项义务
-/
def check_232aed0c9b24_48 : Branch := ⟨.dd, "因不可抗力致使树木严重危及城市照明设施安全运行的", "市政设施主管部门", "采取紧急措施组织修剪", "同时通知林业和园林主管部门"⟩
theorem rule_232aed0c9b24_48 (e) :
    evaluate check_232aed0c9b24_48 e = .opposed ↔ Violated check_232aed0c9b24_48 e :=
  conflict_iff _ _
example : tests check_232aed0c9b24_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第五十七条（节选）　具备公共排水功能的，应当允许其他排水设施达标接入。
分句条件义务
-/
def check_232aed0c9b24_57 : Branch := ⟨.d, "具备公共排水功能的", "", "允许其他排水设施达标接入", ""⟩
theorem rule_232aed0c9b24_57 (e) :
    evaluate check_232aed0c9b24_57 e = .opposed ↔ Violated check_232aed0c9b24_57 e :=
  conflict_iff _ _
example : tests check_232aed0c9b24_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第十七条（节选）　经登记机构审核符合登记规定的，应当将规定的登记事项记载于房屋登记簿，记载日为登记日；
分句条件义务
-/
def check_d00e61dcbfa1_17 : Branch := ⟨.d, "经登记机构审核符合登记规定的", "", "将规定的登记事项记载于房屋登记簿，记载日为登记日", ""⟩
theorem rule_d00e61dcbfa1_17 (e) :
    evaluate check_d00e61dcbfa1_17 e = .opposed ↔ Violated check_d00e61dcbfa1_17 e :=
  conflict_iff _ _
example : tests check_d00e61dcbfa1_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第六十七条（节选）　人民法院、仲裁委员会的生效法律文书确定的房屋权利归属或者权利内容与房屋登记簿记载的权利状况不一致的，登记机构应当按照当事人的申请或者有关法律文书，办理相应的登记。
分句条件义务
-/
def check_d00e61dcbfa1_67 : Branch := ⟨.d, "人民法院、仲裁委员会的生效法律文书确定的房屋权利归属或者权利内容与房屋登记簿记载的权利状况不一致的", "登记机构", "按照当事人的申请或者有关法律文书，办理相应的登记", ""⟩
theorem rule_d00e61dcbfa1_67 (e) :
    evaluate check_d00e61dcbfa1_67 e = .opposed ↔ Violated check_d00e61dcbfa1_67 e :=
  conflict_iff _ _
example : tests check_d00e61dcbfa1_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第十八条（节选）　文物保护责任人需对不可移动文物进行修缮、保养的，应当向市、县（市）文物主管部门提出申请，根据文物保护单位的级别由相应的文物主管部门批准；
分句条件义务
-/
def check_5308d29a92f2_18 : Branch := ⟨.d, "文物保护责任人需对不可移动文物进行修缮、保养的", "", "向市、县（市）文物主管部门提出申请，根据文物保护单位的级别由相应的文物主管部门批准", ""⟩
theorem rule_5308d29a92f2_18 (e) :
    evaluate check_5308d29a92f2_18 e = .opposed ↔ Violated check_5308d29a92f2_18 e :=
  conflict_iff _ _
example : tests check_5308d29a92f2_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第二十三条（节选）　检测不合格的，应当按照国家有关规定处理。
分句条件义务
-/
def check_415d0b1a74dd_23 : Branch := ⟨.d, "检测不合格的", "", "按照国家有关规定处理", ""⟩
theorem rule_415d0b1a74dd_23 (e) :
    evaluate check_415d0b1a74dd_23 e = .opposed ↔ Violated check_415d0b1a74dd_23 e :=
  conflict_iff _ _
example : tests check_415d0b1a74dd_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第十六条（节选）　擅自改变的，应当自行恢复；
分句条件义务
-/
def check_a13915b9f595_16 : Branch := ⟨.d, "擅自改变的", "", "自行恢复", ""⟩
theorem rule_a13915b9f595_16 (e) :
    evaluate check_a13915b9f595_16 e = .opposed ↔ Violated check_a13915b9f595_16 e :=
  conflict_iff _ _
example : tests check_a13915b9f595_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第十九条（节选）　政府投资建设的公共停车场用于经营的，应当按照公共资源配置的有关规定，通过招投标等方式确定经营管理主体。
分句条件义务
-/
def check_a13915b9f595_19 : Branch := ⟨.d, "政府投资建设的公共停车场用于经营的", "", "按照公共资源配置的有关规定，通过招投标等方式确定经营管理主体", ""⟩
theorem rule_a13915b9f595_19 (e) :
    evaluate check_a13915b9f595_19 e = .opposed ↔ Violated check_a13915b9f595_19 e :=
  conflict_iff _ _
example : tests check_a13915b9f595_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第四十条（节选）　木材检查员在执行公务时，应当佩戴标志，并向被检查人员出示有关证件。
条件下的两项义务
-/
def check_08b28a7c83e7_40 : Branch := ⟨.dd, "木材检查员在执行公务时", "", "佩戴标志", "向被检查人员出示有关证件"⟩
theorem rule_08b28a7c83e7_40 (e) :
    evaluate check_08b28a7c83e7_40 e = .opposed ↔ Violated check_08b28a7c83e7_40 e :=
  conflict_iff _ _
example : tests check_08b28a7c83e7_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三十条（节选）　人工影响天气作业发生安全事故或者突发事件时，所在地人民政府应当及时组织救援和处置，并向上一级人民政府和气象主管机构报告。
条件下的两项义务
-/
def check_496f77c7568f_30 : Branch := ⟨.dd, "人工影响天气作业发生安全事故或者突发事件时", "所在地人民政府", "及时组织救援和处置", "向上一级人民政府和气象主管机构报告"⟩
theorem rule_496f77c7568f_30 (e) :
    evaluate check_496f77c7568f_30 e = .opposed ↔ Violated check_496f77c7568f_30 e :=
  conflict_iff _ _
example : tests check_496f77c7568f_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三十五条（节选）　其他组织和个人不得向社会发布气象灾害预警信息，不得传播虚假的或者通过非法渠道获取的气象灾害预警信息和气象灾害灾情。
两项禁止
-/
def check_496f77c7568f_35 : Branch := ⟨.bb, "", "其他组织和个人", "向社会发布气象灾害预警信息", "传播虚假的或者通过非法渠道获取的气象灾害预警信息和气象灾害灾情"⟩
theorem rule_496f77c7568f_35 (e) :
    evaluate check_496f77c7568f_35 e = .opposed ↔ Violated check_496f77c7568f_35 e :=
  conflict_iff _ _
example : tests check_496f77c7568f_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第十六条（节选）　生产建设项目主体工程竣工验收时，水土保持方案审批机关应当进行水土保持设施验收；
分句条件义务
-/
def check_1bdda1a1df97_16 : Branch := ⟨.d, "生产建设项目主体工程竣工验收时", "水土保持方案审批机关", "进行水土保持设施验收", ""⟩
theorem rule_1bdda1a1df97_16 (e) :
    evaluate check_1bdda1a1df97_16 e = .opposed ↔ Violated check_1bdda1a1df97_16 e :=
  conflict_iff _ _
example : tests check_1bdda1a1df97_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第二十一条（节选）　不能综合利用的，应当堆放在水土保持方案确定的专门存放地，不得随意废弃或者擅自堆放。
条件下的义务与禁止
-/
def check_1bdda1a1df97_21 : Branch := ⟨.db, "不能综合利用的", "", "堆放在水土保持方案确定的专门存放地", "随意废弃或者擅自堆放"⟩
theorem rule_1bdda1a1df97_21 (e) :
    evaluate check_1bdda1a1df97_21 e = .opposed ↔ Violated check_1bdda1a1df97_21 e :=
  conflict_iff _ _
example : tests check_1bdda1a1df97_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第二十二条（节选）　开发建设中无法避让的，应当推广黑土剥离技术和储存措施，并将剥离的黑土用于改造水毁地和中低产田。
条件下的两项义务
-/
def check_1bdda1a1df97_22 : Branch := ⟨.dd, "开发建设中无法避让的", "", "推广黑土剥离技术和储存措施", "将剥离的黑土用于改造水毁地和中低产田"⟩
theorem rule_1bdda1a1df97_22 (e) :
    evaluate check_1bdda1a1df97_22 e = .opposed ↔ Violated check_1bdda1a1df97_22 e :=
  conflict_iff _ _
example : tests check_1bdda1a1df97_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第十一条（节选）　市人民政府编制永久基本农田规划时，应当确定永久基本农田保护的数量指标和布局安排，并逐级分解下达。
条件下的两项义务
-/
def check_ed6aa9107147_11 : Branch := ⟨.dd, "市人民政府编制永久基本农田规划时", "", "确定永久基本农田保护的数量指标和布局安排", "逐级分解下达"⟩
theorem rule_ed6aa9107147_11 (e) :
    evaluate check_ed6aa9107147_11 e = .opposed ↔ Violated check_ed6aa9107147_11 e :=
  conflict_iff _ _
example : tests check_ed6aa9107147_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第三十一条（节选）　被检查的单位和个人应当如实提供有关情况和资料，不得拒绝。
义务与禁止
-/
def check_ed6aa9107147_31 : Branch := ⟨.db, "", "被检查的单位和个人", "如实提供有关情况和资料", "拒绝"⟩
theorem rule_ed6aa9107147_31 (e) :
    evaluate check_ed6aa9107147_31 e = .opposed ↔ Violated check_ed6aa9107147_31 e :=
  conflict_iff _ _
example : tests check_ed6aa9107147_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第二十三条（节选）　建设项目主管部门在海绵城市建设、运行、维护监督管理时，被监督检查的单位和个人应当予以配合，不得妨碍和阻挠监督检查活动。
条件下的义务与禁止
-/
def check_8538a111b5d9_23 : Branch := ⟨.db, "建设项目主管部门在海绵城市建设、运行、维护监督管理时", "被监督检查的单位和个人", "予以配合", "妨碍和阻挠监督检查活动"⟩
theorem rule_8538a111b5d9_23 (e) :
    evaluate check_8538a111b5d9_23 e = .opposed ↔ Violated check_8538a111b5d9_23 e :=
  conflict_iff _ _
example : tests check_8538a111b5d9_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第十一条（节选）　燃气经营企业因不可抗力或者发生突发性事故等紧急情况不能正常供应燃气的，应当按照燃气供应应急预案采取相应措施，并及时报告燃气主管部门。
条件下的两项义务
-/
def check_efdbfeede6b7_11 : Branch := ⟨.dd, "燃气经营企业因不可抗力或者发生突发性事故等紧急情况不能正常供应燃气的", "", "按照燃气供应应急预案采取相应措施", "及时报告燃气主管部门"⟩
theorem rule_efdbfeede6b7_11 (e) :
    evaluate check_efdbfeede6b7_11 e = .opposed ↔ Violated check_efdbfeede6b7_11 e :=
  conflict_iff _ _
example : tests check_efdbfeede6b7_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第十五条（节选）　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，并按照基本建设程序办理工程竣工验收备案手续。
条件下的两项义务
-/
def check_efdbfeede6b7_15 : Branch := ⟨.dd, "燃气设施建设工程竣工后", "建设单位", "依法组织竣工验收", "按照基本建设程序办理工程竣工验收备案手续"⟩
theorem rule_efdbfeede6b7_15 (e) :
    evaluate check_efdbfeede6b7_15 e = .opposed ↔ Violated check_efdbfeede6b7_15 e :=
  conflict_iff _ _
example : tests check_efdbfeede6b7_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第三十七条（节选）　任何单位和个人不得侵占、损毁、擅自拆除或者移动燃气设施，不得毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志。
两项禁止
-/
def check_efdbfeede6b7_37 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、擅自拆除或者移动燃气设施", "毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志"⟩
theorem rule_efdbfeede6b7_37 (e) :
    evaluate check_efdbfeede6b7_37 e = .opposed ↔ Violated check_efdbfeede6b7_37 e :=
  conflict_iff _ _
example : tests check_efdbfeede6b7_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第四十六条（节选）　燃气用户使用液化石油气的，应当按照液化石油气使用安全技术要求操作、使用、监管，不得利用气瓶互相倒灌及自行倾倒气瓶内残液。
条件下的义务与禁止
-/
def check_efdbfeede6b7_46 : Branch := ⟨.db, "燃气用户使用液化石油气的", "", "按照液化石油气使用安全技术要求操作、使用、监管", "利用气瓶互相倒灌及自行倾倒气瓶内残液"⟩
theorem rule_efdbfeede6b7_46 (e) :
    evaluate check_efdbfeede6b7_46 e = .opposed ↔ Violated check_efdbfeede6b7_46 e :=
  conflict_iff _ _
example : tests check_efdbfeede6b7_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第六十二条（节选）　被检查单位应当配合监督检查并提供工作方便，不得拒绝、阻碍检查人员依法履行职责。
义务与禁止
-/
def check_efdbfeede6b7_62 : Branch := ⟨.db, "", "被检查单位", "配合监督检查并提供工作方便", "拒绝、阻碍检查人员依法履行职责"⟩
theorem rule_efdbfeede6b7_62 (e) :
    evaluate check_efdbfeede6b7_62 e = .opposed ↔ Violated check_efdbfeede6b7_62 e :=
  conflict_iff _ _
example : tests check_efdbfeede6b7_62 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第二十三条（节选）　产生含油污水的，应当进行油水分离。
分句条件义务
-/
def check_37a5d2476fb6_23 : Branch := ⟨.d, "产生含油污水的", "", "进行油水分离", ""⟩
theorem rule_37a5d2476fb6_23 (e) :
    evaluate check_37a5d2476fb6_23 e = .opposed ↔ Violated check_37a5d2476fb6_23 e :=
  conflict_iff _ _
example : tests check_37a5d2476fb6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第十三条（节选）　电梯制造单位委托其他单位进行电梯安装、改造、修理的，应当对其安装、改造、修理进行安全指导和监控，并按照安全技术规范的要求进行校验和调试。
条件下的两项义务
-/
def check_e17ad2032e30_13 : Branch := ⟨.dd, "电梯制造单位委托其他单位进行电梯安装、改造、修理的", "", "对其安装、改造、修理进行安全指导和监控", "按照安全技术规范的要求进行校验和调试"⟩
theorem rule_e17ad2032e30_13 (e) :
    evaluate check_e17ad2032e30_13 e = .opposed ↔ Violated check_e17ad2032e30_13 e :=
  conflict_iff _ _
example : tests check_e17ad2032e30_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第十五条（节选）　电梯经营单位销售电梯时，应当验明电梯的设计文件、产品质量合格证明、安装及使用维修说明、主要部件型式试验报告和监督检验证明等文件，并建立检查验收和销售记录。
条件下的两项义务
-/
def check_e17ad2032e30_15 : Branch := ⟨.dd, "电梯经营单位销售电梯时", "", "验明电梯的设计文件、产品质量合格证明、安装及使用维修说明、主要部件型式试验报告和监督检验证明等文件", "建立检查验收和销售记录"⟩
theorem rule_e17ad2032e30_15 (e) :
    evaluate check_e17ad2032e30_15 e = .opposed ↔ Violated check_e17ad2032e30_15 e :=
  conflict_iff _ _
example : tests check_e17ad2032e30_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第二十一条（节选）　没有约定或者约定不明的，应当依法经业主同意。
分句条件义务
-/
def check_e17ad2032e30_21 : Branch := ⟨.d, "没有约定或者约定不明的", "", "依法经业主同意", ""⟩
theorem rule_e17ad2032e30_21 (e) :
    evaluate check_e17ad2032e30_21 e = .opposed ↔ Violated check_e17ad2032e30_21 e :=
  conflict_iff _ _
example : tests check_e17ad2032e30_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第二十七条（节选）　信息发生变更的，应当及时重新录入，并对信息的真实性、完整性负责。
条件下的两项义务
-/
def check_e17ad2032e30_27 : Branch := ⟨.dd, "信息发生变更的", "", "及时重新录入", "对信息的真实性、完整性负责"⟩
theorem rule_e17ad2032e30_27 (e) :
    evaluate check_e17ad2032e30_27 e = .opposed ↔ Violated check_e17ad2032e30_27 e :=
  conflict_iff _ _
example : tests check_e17ad2032e30_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第二十九条（节选）　电梯维护保养单位与电梯使用管理单位签订电梯维护保养合同前，应当对拟维护保养电梯的安全性、可靠性、维护保养所需的人员、技术、装备和备品备件供应等进行确认，确保其有能力保障所维护保养的电梯安全运行。
分句条件义务
-/
def check_e17ad2032e30_29 : Branch := ⟨.d, "电梯维护保养单位与电梯使用管理单位签订电梯维护保养合同前", "", "对拟维护保养电梯的安全性、可靠性、维护保养所需的人员、技术、装备和备品备件供应等进行确认，确保其有能力保障所维护保养的电梯安全运行", ""⟩
theorem rule_e17ad2032e30_29 (e) :
    evaluate check_e17ad2032e30_29 e = .opposed ↔ Violated check_e17ad2032e30_29 e :=
  conflict_iff _ _
example : tests check_e17ad2032e30_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第三十条（节选）　电梯存在安全隐患、电梯使用管理单位未及时整改的，应当及时向业主或者使用人公示告知；
分句条件义务
-/
def check_e17ad2032e30_30 : Branch := ⟨.d, "电梯存在安全隐患、电梯使用管理单位未及时整改的", "", "及时向业主或者使用人公示告知", ""⟩
theorem rule_e17ad2032e30_30 (e) :
    evaluate check_e17ad2032e30_30 e = .opposed ↔ Violated check_e17ad2032e30_30 e :=
  conflict_iff _ _
example : tests check_e17ad2032e30_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第三十五条（节选）　统计人员或者统计负责人有变化时，应当按照统计制度规定将统计资料完整移交，不得缺失。
条件下的义务与禁止
-/
def check_b878de13e74a_35 : Branch := ⟨.db, "统计人员或者统计负责人有变化时", "", "按照统计制度规定将统计资料完整移交", "缺失"⟩
theorem rule_b878de13e74a_35 (e) :
    evaluate check_b878de13e74a_35 e = .opposed ↔ Violated check_b878de13e74a_35 e :=
  conflict_iff _ _
example : tests check_b878de13e74a_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第九条（节选）　赡养人之间签订赡养协议的，居民委员会（社区）、村民委员会、老年人组织或者赡养人所在单位应当监督协议的履行。
分句条件义务
-/
def check_9463d9cc8fa7_9 : Branch := ⟨.d, "赡养人之间签订赡养协议的", "居民委员会（社区）、村民委员会、老年人组织或者赡养人所在单位", "监督协议的履行", ""⟩
theorem rule_9463d9cc8fa7_9 (e) :
    evaluate check_9463d9cc8fa7_9 e = .opposed ↔ Violated check_9463d9cc8fa7_9 e :=
  conflict_iff _ _
example : tests check_9463d9cc8fa7_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第二十三条（节选）　社会保险经办机构应当按时、足额向老年人支付养老金，不得挪用、克扣或者拖欠。
义务与禁止
-/
def check_9463d9cc8fa7_23 : Branch := ⟨.db, "", "社会保险经办机构", "按时、足额向老年人支付养老金", "挪用、克扣或者拖欠"⟩
theorem rule_9463d9cc8fa7_23 (e) :
    evaluate check_9463d9cc8fa7_23 e = .opposed ↔ Violated check_9463d9cc8fa7_23 e :=
  conflict_iff _ _
example : tests check_9463d9cc8fa7_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第二十六条（节选）　老城区和已建成居住（小）区无养老服务设施或者现有设施没有达到标准要求的，应当通过购置、置换、租赁等方式设置养老服务设施。
分句条件义务
-/
def check_9463d9cc8fa7_26 : Branch := ⟨.d, "老城区和已建成居住（小）区无养老服务设施或者现有设施没有达到标准要求的", "", "通过购置、置换、租赁等方式设置养老服务设施", ""⟩
theorem rule_9463d9cc8fa7_26 (e) :
    evaluate check_9463d9cc8fa7_26 e = .opposed ↔ Violated check_9463d9cc8fa7_26 e :=
  conflict_iff _ _
example : tests check_9463d9cc8fa7_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第四十九条（节选）　有关部门收到意见或者建议后，应当进行调查处理，并及时将处理情况书面告知老龄工作机构。
条件下的两项义务
-/
def check_9463d9cc8fa7_49 : Branch := ⟨.dd, "有关部门收到意见或者建议后", "", "进行调查处理", "及时将处理情况书面告知老龄工作机构"⟩
theorem rule_9463d9cc8fa7_49 (e) :
    evaluate check_9463d9cc8fa7_49 e = .opposed ↔ Violated check_9463d9cc8fa7_49 e :=
  conflict_iff _ _
example : tests check_9463d9cc8fa7_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第二十一条（节选）　加工、销售肉品时，应当穿戴清洁的工作衣、帽等。
分句条件义务
-/
def check_d77b6c85b624_21 : Branch := ⟨.d, "加工、销售肉品时", "", "穿戴清洁的工作衣、帽等", ""⟩
theorem rule_d77b6c85b624_21 (e) :
    evaluate check_d77b6c85b624_21 e = .opposed ↔ Violated check_d77b6c85b624_21 e :=
  conflict_iff _ _
example : tests check_d77b6c85b624_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第三十条（节选）　属于街道办事处职责范围的，应当及时查处；
分句条件义务
-/
def check_f05c7bb461dc_30 : Branch := ⟨.d, "属于街道办事处职责范围的", "", "及时查处", ""⟩
theorem rule_f05c7bb461dc_30 (e) :
    evaluate check_f05c7bb461dc_30 e = .opposed ↔ Violated check_f05c7bb461dc_30 e :=
  conflict_iff _ _
example : tests check_f05c7bb461dc_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第二十九条（节选）　轨道交通运营单位应当执行价格主管部门依法确定的票价，不得擅自上调票价、变相涨价。
义务与禁止
-/
def check_2ed894ca30c5_29 : Branch := ⟨.db, "", "轨道交通运营单位", "执行价格主管部门依法确定的票价", "擅自上调票价、变相涨价"⟩
theorem rule_2ed894ca30c5_29 (e) :
    evaluate check_2ed894ca30c5_29 e = .opposed ↔ Violated check_2ed894ca30c5_29 e :=
  conflict_iff _ _
example : tests check_2ed894ca30c5_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第三十条（节选）　乘客超出票价里程乘车的，应当补交票款。
分句条件义务
-/
def check_2ed894ca30c5_30 : Branch := ⟨.d, "乘客超出票价里程乘车的", "", "补交票款", ""⟩
theorem rule_2ed894ca30c5_30 (e) :
    evaluate check_2ed894ca30c5_30 e = .opposed ↔ Violated check_2ed894ca30c5_30 e :=
  conflict_iff _ _
example : tests check_2ed894ca30c5_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第三十八条（节选）　市城乡规划主管部门在审批安全保护区内建设项目时，应当充分考虑轨道交通设施安全保护的需要，并征求市轨道交通建设、交通运输主管部门的意见。
条件下的两项义务
-/
def check_2ed894ca30c5_38 : Branch := ⟨.dd, "市城乡规划主管部门在审批安全保护区内建设项目时", "", "充分考虑轨道交通设施安全保护的需要", "征求市轨道交通建设、交通运输主管部门的意见"⟩
theorem rule_2ed894ca30c5_38 (e) :
    evaluate check_2ed894ca30c5_38 e = .opposed ↔ Violated check_2ed894ca30c5_38 e :=
  conflict_iff _ _
example : tests check_2ed894ca30c5_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第四十六条（节选）　轨道交通运营发生一般性交通事故时，应当按照先恢复运行，后处理事故的原则处理。
分句条件义务
-/
def check_2ed894ca30c5_46 : Branch := ⟨.d, "轨道交通运营发生一般性交通事故时", "", "按照先恢复运行，后处理事故的原则处理", ""⟩
theorem rule_2ed894ca30c5_46 (e) :
    evaluate check_2ed894ca30c5_46 e = .opposed ↔ Violated check_2ed894ca30c5_46 e :=
  conflict_iff _ _
example : tests check_2ed894ca30c5_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第十六条（节选）　能够处理的，不得拖延或者搪塞；
分句条件禁止
-/
def check_b285b05dbf89_16 : Branch := ⟨.b, "能够处理的", "", "拖延或者搪塞", ""⟩
theorem rule_b285b05dbf89_16 (e) :
    evaluate check_b285b05dbf89_16 e = .opposed ↔ Violated check_b285b05dbf89_16 e :=
  conflict_iff _ _
example : tests check_b285b05dbf89_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第三十三条（节选）　涉嫌犯罪的，公安机关应当依法按照刑事案件程序办理。
分句条件义务
-/
def check_b285b05dbf89_33 : Branch := ⟨.d, "涉嫌犯罪的", "公安机关", "依法按照刑事案件程序办理", ""⟩
theorem rule_b285b05dbf89_33 (e) :
    evaluate check_b285b05dbf89_33 e = .opposed ↔ Violated check_b285b05dbf89_33 e :=
  conflict_iff _ _
example : tests check_b285b05dbf89_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第十六条（节选）　危险化学品运输穿越保护区内县级以上公路、道路、铁路、桥梁的，应当采取限制运载重量和物资种类、限定行驶线路、开展视频监控等管理措施，并完善应急处置设施。
条件下的两项义务
-/
def check_5c11ad1a5271_16 : Branch := ⟨.dd, "危险化学品运输穿越保护区内县级以上公路、道路、铁路、桥梁的", "", "采取限制运载重量和物资种类、限定行驶线路、开展视频监控等管理措施", "完善应急处置设施"⟩
theorem rule_5c11ad1a5271_16 (e) :
    evaluate check_5c11ad1a5271_16 e = .opposed ↔ Violated check_5c11ad1a5271_16 e :=
  conflict_iff _ _
example : tests check_5c11ad1a5271_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第二十七条（节选）　饮用水水源受到污染可能威胁供水安全的，生态环境部门应当责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施，并通报饮用水供水单位和供水、卫生健康、水行政等部门；
条件下的两项义务
-/
def check_5c11ad1a5271_27 : Branch := ⟨.dd, "饮用水水源受到污染可能威胁供水安全的", "生态环境部门", "责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施", "通报饮用水供水单位和供水、卫生健康、水行政等部门"⟩
theorem rule_5c11ad1a5271_27 (e) :
    evaluate check_5c11ad1a5271_27 e = .opposed ↔ Violated check_5c11ad1a5271_27 e :=
  conflict_iff _ _
example : tests check_5c11ad1a5271_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
