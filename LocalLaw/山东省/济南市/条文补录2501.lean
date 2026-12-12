import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第二十二条（节选）　工作流转单应当全面记录来电人基本信息，
办理程度核对
-/
def check_55188a4fd589_22 : Rule := ⟨"工作流转单", .quality, "全面", "记录来电人基本信息"⟩
theorem rule_55188a4fd589_22 (e : Evidence) :
    review check_55188a4fd589_22 e = .met ↔ fulfilled check_55188a4fd589_22 e :=
  met_iff check_55188a4fd589_22 e
example : tests check_55188a4fd589_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第六条（节选）　市、县（市、区）人民政府及有关部门，应当按照各自职责支持企业实行民主管理，
行动与明示依据核对
-/
def check_441b8cf717e2_6 : Rule := ⟨"市、县（市、区）人民政府及有关部门，", .reference, "按照各自职责", "支持企业实行民主管理"⟩
theorem rule_441b8cf717e2_6 (e : Evidence) :
    review check_441b8cf717e2_6 e = .met ↔ fulfilled check_441b8cf717e2_6 e :=
  met_iff check_441b8cf717e2_6 e
example : tests check_441b8cf717e2_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第二十条（节选）　因突发事件造成市场主体普遍性生产经营困难的，市、区县人民政府应当依法采取帮扶措施，
行动合法性核对
-/
def check_3f81740941e3_20 : Rule := ⟨"因突发事件造成市场主体普遍性生产经营困难的，市、区县人民政府", .lawful, "依法", "采取帮扶措施"⟩
theorem rule_3f81740941e3_20 (e : Evidence) :
    review check_3f81740941e3_20 e = .met ↔ fulfilled check_3f81740941e3_20 e :=
  met_iff check_3f81740941e3_20 e
example : tests check_3f81740941e3_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第十八条（节选）　财政、审计等部门应当依法加强对乡镇企业发展基金和乡镇企业科技开发资金管理、使用情况的监督。
行动合法性核对
-/
def check_e36ff1fd41be_18 : Rule := ⟨"财政、审计等部门", .lawful, "依法", "加强对乡镇企业发展基金和乡镇企业科技开发资金管理、使用情况的监督"⟩
theorem rule_e36ff1fd41be_18 (e : Evidence) :
    review check_e36ff1fd41be_18 e = .met ↔ fulfilled check_e36ff1fd41be_18 e :=
  met_iff check_e36ff1fd41be_18 e
example : tests check_e36ff1fd41be_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第三十条（节选）　财政、审计等部门应当依法依规加强对促进企业技术进步相关资金使用情况的监督检查。
行动合法性核对
-/
def check_0a7fa5f7b162_30 : Rule := ⟨"财政、审计等部门", .lawful, "依法依规", "加强对促进企业技术进步相关资金使用情况的监督检查"⟩
theorem rule_0a7fa5f7b162_30 (e : Evidence) :
    review check_0a7fa5f7b162_30 e = .met ↔ fulfilled check_0a7fa5f7b162_30 e :=
  met_iff check_0a7fa5f7b162_30 e
example : tests check_0a7fa5f7b162_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第十五条（节选）　市、区县人民政府应当全面实施残疾儿童、少年免费义务教育，
办理程度核对
-/
def check_1f90cda263ef_15 : Rule := ⟨"市、区县人民政府", .quality, "全面", "实施残疾儿童、少年免费义务教育"⟩
theorem rule_1f90cda263ef_15 (e : Evidence) :
    review check_1f90cda263ef_15 e = .met ↔ fulfilled check_1f90cda263ef_15 e :=
  met_iff check_1f90cda263ef_15 e
example : tests check_1f90cda263ef_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第二十七条（节选）　人民法院应当优先受理、优先审理、优先执行涉及老年人的案件。
行动优先性核对
-/
def check_a7c6648bb08a_27 : Rule := ⟨"人民法院", .priority, "优先", "受理、优先审理、优先执行涉及老年人的案件"⟩
theorem rule_a7c6648bb08a_27 (e : Evidence) :
    review check_a7c6648bb08a_27 e = .met ↔ fulfilled check_a7c6648bb08a_27 e :=
  met_iff check_a7c6648bb08a_27 e
example : tests check_a7c6648bb08a_27 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第十七条（节选）　预付服务平台应当依法建立健全资金安全管理、数据安全保护、风险预警等机制，
行动合法性核对
-/
def check_d69e5555fb81_17 : Rule := ⟨"预付服务平台", .lawful, "依法", "建立健全资金安全管理、数据安全保护、风险预警等机制"⟩
theorem rule_d69e5555fb81_17 (e : Evidence) :
    review check_d69e5555fb81_17 e = .met ↔ fulfilled check_d69e5555fb81_17 e :=
  met_iff check_d69e5555fb81_17 e
example : tests check_d69e5555fb81_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第二十二条（节选）　市、县（区）人民政府应当严格执行历史文化名城保护规划，
办理程度核对
-/
def check_bf198918c95b_22 : Rule := ⟨"市、县（区）人民政府", .quality, "严格", "执行历史文化名城保护规划"⟩
theorem rule_bf198918c95b_22 (e : Evidence) :
    review check_bf198918c95b_22 e = .met ↔ fulfilled check_bf198918c95b_22 e :=
  met_iff check_bf198918c95b_22 e
example : tests check_bf198918c95b_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第二十五条（节选）　市自然资源和规划部门应当严格控制地上地下叠加建筑密度，
办理程度核对
-/
def check_c423a8a4710f_25 : Rule := ⟨"市自然资源和规划部门", .quality, "严格", "控制地上地下叠加建筑密度"⟩
theorem rule_c423a8a4710f_25 (e : Evidence) :
    review check_c423a8a4710f_25 e = .met ↔ fulfilled check_c423a8a4710f_25 e :=
  met_iff check_c423a8a4710f_25 e
example : tests check_c423a8a4710f_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第二十八条（节选）　在泉水汇集出露区保护范围内的建设项目，建设单位应当按照市名泉保护主管部门提出的措施和要求组织建设和施工。
行动与明示依据核对
-/
def check_c423a8a4710f_28 : Rule := ⟨"在泉水汇集出露区保护范围内的建设项目，建设单位", .reference, "按照市名泉保护主管部门提出的措施和要求", "组织建设和施工"⟩
theorem rule_c423a8a4710f_28 (e : Evidence) :
    review check_c423a8a4710f_28 e = .met ↔ fulfilled check_c423a8a4710f_28 e :=
  met_iff check_c423a8a4710f_28 e
example : tests check_c423a8a4710f_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第七十四条（节选）　济南市城市新区的开发和建设，应当合理确定建设规模和时序。
办理程度核对
-/
def check_e171b07aa5df_74 : Rule := ⟨"济南市城市新区的开发和建设，", .quality, "合理", "确定建设规模和时序"⟩
theorem rule_e171b07aa5df_74 (e : Evidence) :
    review check_e171b07aa5df_74 e = .met ↔ fulfilled check_e171b07aa5df_74 e :=
  met_iff check_e171b07aa5df_74 e
example : tests check_e171b07aa5df_74 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第七十六条（节选）　城市地下空间开发利用应当依法办理规划手续。
行动合法性核对
-/
def check_e171b07aa5df_76 : Rule := ⟨"城市地下空间开发利用", .lawful, "依法", "办理规划手续"⟩
theorem rule_e171b07aa5df_76 (e : Evidence) :
    review check_e171b07aa5df_76 e = .met ↔ fulfilled check_e171b07aa5df_76 e :=
  met_iff check_e171b07aa5df_76 e
example : tests check_e171b07aa5df_76 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第七十八条（节选）　市、县、镇人民政府和城乡规划主管部门应当依法加强对城乡规划编制、实施、许可、修改的监督检查。
行动合法性核对
-/
def check_e171b07aa5df_78 : Rule := ⟨"市、县、镇人民政府和城乡规划主管部门", .lawful, "依法", "加强对城乡规划编制、实施、许可、修改的监督检查"⟩
theorem rule_e171b07aa5df_78 (e : Evidence) :
    review check_e171b07aa5df_78 e = .met ↔ fulfilled check_e171b07aa5df_78 e :=
  met_iff check_e171b07aa5df_78 e
example : tests check_e171b07aa5df_78 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第十四条（节选）　位于城市重要地块的建（构）筑物和自然资源和规划主管部门在审批时对建（构）筑物的外立面造型、色彩有明确规划要求的，确需变更的，应当依法办理规划变更手续。
行动合法性核对
-/
def check_62465ef20e47_14 : Rule := ⟨"位于城市重要地块的建（构）筑物和自然资源和规划主管部门在审批时对建（构）筑物的外立面造型、色彩有明确规划要求的，确需变更的，", .lawful, "依法", "办理规划变更手续"⟩
theorem rule_62465ef20e47_14 (e : Evidence) :
    review check_62465ef20e47_14 e = .met ↔ fulfilled check_62465ef20e47_14 e :=
  met_iff check_62465ef20e47_14 e
example : tests check_62465ef20e47_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第二十八条（节选）　热用户应当按规定对用热设施采取防寒保护措施；
行动与明示依据核对
-/
def check_85792f03d51e_28 : Rule := ⟨"热用户", .reference, "按规定", "对用热设施采取防寒保护措施"⟩
theorem rule_85792f03d51e_28 (e : Evidence) :
    review check_85792f03d51e_28 e = .met ↔ fulfilled check_85792f03d51e_28 e :=
  met_iff check_85792f03d51e_28 e
example : tests check_85792f03d51e_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第八条（节选）　各级妇联组织、机关和事业单位妇女工作委员会、企业女职工委员会（以下统称妇女组织），应当依法做好妇女代表候选人的有关推荐工作。
行动合法性核对
-/
def check_579dbfe4c4c3_8 : Rule := ⟨"各级妇联组织、机关和事业单位妇女工作委员会、企业女职工委员会（以下统称妇女组织），", .lawful, "依法", "做好妇女代表候选人的有关推荐工作"⟩
theorem rule_579dbfe4c4c3_8 (e : Evidence) :
    review check_579dbfe4c4c3_8 e = .met ↔ fulfilled check_579dbfe4c4c3_8 e :=
  met_iff check_579dbfe4c4c3_8 e
example : tests check_579dbfe4c4c3_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第四条（节选）　镇人民政府、街道办事处应当按照县、区人民政府的要求做好山体保护的相关工作。
行动与明示依据核对
-/
def check_f1add642c296_4 : Rule := ⟨"镇人民政府、街道办事处", .reference, "按照县、区人民政府的要求", "做好山体保护的相关工作"⟩
theorem rule_f1add642c296_4 (e : Evidence) :
    review check_f1add642c296_4 e = .met ↔ fulfilled check_f1add642c296_4 e :=
  met_iff check_f1add642c296_4 e
example : tests check_f1add642c296_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第十四条（节选）　为保证工会正常开展工作，应当依法配备工会专职工作人员，
行动合法性核对
-/
def check_8565113714bb_14 : Rule := ⟨"为保证工会正常开展工作，", .lawful, "依法", "配备工会专职工作人员"⟩
theorem rule_8565113714bb_14 (e : Evidence) :
    review check_8565113714bb_14 e = .met ↔ fulfilled check_8565113714bb_14 e :=
  met_iff check_8565113714bb_14 e
example : tests check_8565113714bb_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第四十八条（节选）　编制时应当优先考虑综合管廊敷设模式，
行动优先性核对
-/
def check_1d68ba7b3e30_48 : Rule := ⟨"编制时", .priority, "优先", "考虑综合管廊敷设模式"⟩
theorem rule_1d68ba7b3e30_48 (e : Evidence) :
    review check_1d68ba7b3e30_48 e = .met ↔ fulfilled check_1d68ba7b3e30_48 e :=
  met_iff check_1d68ba7b3e30_48 e
example : tests check_1d68ba7b3e30_48 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第二十条（节选）　设置大型户外广告应当依法申请行政许可，
行动合法性核对
-/
def check_3dd15d4afca7_20 : Rule := ⟨"设置大型户外广告", .lawful, "依法", "申请行政许可"⟩
theorem rule_3dd15d4afca7_20 (e : Evidence) :
    review check_3dd15d4afca7_20 e = .met ↔ fulfilled check_3dd15d4afca7_20 e :=
  met_iff check_3dd15d4afca7_20 e
example : tests check_3dd15d4afca7_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第四十三条（节选）　市、区县人民政府及其有关部门应当严格落实优化营商环境法规，
办理程度核对
-/
def check_bc4d8377eac5_43 : Rule := ⟨"市、区县人民政府及其有关部门", .quality, "严格", "落实优化营商环境法规"⟩
theorem rule_bc4d8377eac5_43 (e : Evidence) :
    review check_bc4d8377eac5_43 e = .met ↔ fulfilled check_bc4d8377eac5_43 e :=
  met_iff check_bc4d8377eac5_43 e
example : tests check_bc4d8377eac5_43 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第四十五条（节选）　国有企业和事业单位应当积极参与数字建设、数字技术创新、数字经济核心产业发展、企业数字化改造及数字经济营商环境营造等。
办理程度核对
-/
def check_bc4d8377eac5_45 : Rule := ⟨"国有企业和事业单位", .quality, "积极", "参与数字建设、数字技术创新、数字经济核心产业发展、企业数字化改造及数字经济营商环境营造等"⟩
theorem rule_bc4d8377eac5_45 (e : Evidence) :
    review check_bc4d8377eac5_45 e = .met ↔ fulfilled check_bc4d8377eac5_45 e :=
  met_iff check_bc4d8377eac5_45 e
example : tests check_bc4d8377eac5_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第四条（节选）　市和区县人民政府及其部门、镇人民政府、街道办事处，应当按照各自职责做好文明行为促进工作。
行动与明示依据核对
-/
def check_4a785150e67e_4 : Rule := ⟨"市和区县人民政府及其部门、镇人民政府、街道办事处，", .reference, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_4a785150e67e_4 (e : Evidence) :
    review check_4a785150e67e_4 e = .met ↔ fulfilled check_4a785150e67e_4 e :=
  met_iff check_4a785150e67e_4 e
example : tests check_4a785150e67e_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第十条（节选）　建设单位应当根据初步方案编制包括费用筹集、对利益受损业主补偿预案、后期电梯运行维护保养及大修费用分摊等内容的既有多层住宅增设电梯实施方案。
行动与明示依据核对
-/
def check_42993a6cb260_10 : Rule := ⟨"建设单位", .reference, "根据初步方案", "编制包括费用筹集、对利益受损业主补偿预案、后期电梯运行维护保养及大修费用分摊等内容的既有多层住宅增设电梯实施方案"⟩
theorem rule_42993a6cb260_10 (e : Evidence) :
    review check_42993a6cb260_10 e = .met ↔ fulfilled check_42993a6cb260_10 e :=
  met_iff check_42993a6cb260_10 e
example : tests check_42993a6cb260_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第二十五条（节选）　政府投资的建设项目应当优先使用符合最严格污染物排放标准的非道路移动机械。
行动优先性核对
-/
def check_e93ddb2ef599_25 : Rule := ⟨"政府投资的建设项目", .priority, "优先", "使用符合最严格污染物排放标准的非道路移动机械"⟩
theorem rule_e93ddb2ef599_25 (e : Evidence) :
    review check_e93ddb2ef599_25 e = .met ↔ fulfilled check_e93ddb2ef599_25 e :=
  met_iff check_e93ddb2ef599_25 e
example : tests check_e93ddb2ef599_25 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第十二条（节选）　资产与产权变动的国有企业、事业单位，在资产清理结束前，应当妥善保管全部档案资料及目录，
办理程度核对
-/
def check_ccc88742b8a6_12 : Rule := ⟨"资产与产权变动的国有企业、事业单位，在资产清理结束前，", .quality, "妥善", "保管全部档案资料及目录"⟩
theorem rule_ccc88742b8a6_12 (e : Evidence) :
    review check_ccc88742b8a6_12 e = .met ↔ fulfilled check_ccc88742b8a6_12 e :=
  met_iff check_ccc88742b8a6_12 e
example : tests check_ccc88742b8a6_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第二十条（节选）　综合档案馆的档案信息中心应当逐步实行档案信息网络化管理。
办理程度核对
-/
def check_ccc88742b8a6_20 : Rule := ⟨"综合档案馆的档案信息中心", .quality, "逐步", "实行档案信息网络化管理"⟩
theorem rule_ccc88742b8a6_20 (e : Evidence) :
    review check_ccc88742b8a6_20 e = .met ↔ fulfilled check_ccc88742b8a6_20 e :=
  met_iff check_ccc88742b8a6_20 e
example : tests check_ccc88742b8a6_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第十九条（节选）　市、区县人民政府水行政主管部门应当按照规定做好监督管理工作。
行动与明示依据核对
-/
def check_556720ee47d8_19 : Rule := ⟨"市、区县人民政府水行政主管部门", .reference, "按照规定", "做好监督管理工作"⟩
theorem rule_556720ee47d8_19 (e : Evidence) :
    review check_556720ee47d8_19 e = .met ↔ fulfilled check_556720ee47d8_19 e :=
  met_iff check_556720ee47d8_19 e
example : tests check_556720ee47d8_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第十条（节选）　开发、利用水资源，应当优先满足城乡居民生活用水，
行动优先性核对
-/
def check_c2dd07cbd482_10 : Rule := ⟨"开发、利用水资源，", .priority, "优先", "满足城乡居民生活用水"⟩
theorem rule_c2dd07cbd482_10 (e : Evidence) :
    review check_c2dd07cbd482_10 e = .met ↔ fulfilled check_c2dd07cbd482_10 e :=
  met_iff check_c2dd07cbd482_10 e
example : tests check_c2dd07cbd482_10 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第十四条（节选）　景观用水、园林绿化、环境卫生、洗车业、建筑业等用水，应当优先使用符合标准要求的再生水等非常规水源。
行动优先性核对
-/
def check_c2dd07cbd482_14 : Rule := ⟨"景观用水、园林绿化、环境卫生、洗车业、建筑业等用水，", .priority, "优先", "使用符合标准要求的再生水等非常规水源"⟩
theorem rule_c2dd07cbd482_14 (e : Evidence) :
    review check_c2dd07cbd482_14 e = .met ↔ fulfilled check_c2dd07cbd482_14 e :=
  met_iff check_c2dd07cbd482_14 e
example : tests check_c2dd07cbd482_14 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第十八条（节选）　饮用水水源保护区的划定、保护和管理应当严格执行生态环境法典等法律、法规的规定，
办理程度核对
-/
def check_c2dd07cbd482_18 : Rule := ⟨"饮用水水源保护区的划定、保护和管理", .quality, "严格", "执行生态环境法典等法律、法规的规定"⟩
theorem rule_c2dd07cbd482_18 (e : Evidence) :
    review check_c2dd07cbd482_18 e = .met ↔ fulfilled check_c2dd07cbd482_18 e :=
  met_iff check_c2dd07cbd482_18 e
example : tests check_c2dd07cbd482_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第二十五条（节选）　水行政主管部门和生态环境、自然资源和规划等部门应当按照职责分工建立健全水文水资源、水环境监测预警体系，
行动与明示依据核对
-/
def check_c2dd07cbd482_25 : Rule := ⟨"水行政主管部门和生态环境、自然资源和规划等部门", .reference, "按照职责分工", "建立健全水文水资源、水环境监测预警体系"⟩
theorem rule_c2dd07cbd482_25 (e : Evidence) :
    review check_c2dd07cbd482_25 e = .met ↔ fulfilled check_c2dd07cbd482_25 e :=
  met_iff check_c2dd07cbd482_25 e
example : tests check_c2dd07cbd482_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第三十六条（节选）　不及时消除安全隐患可能严重威胁公共安全的，燃气主管部门以及其他有关部门和单位应当依法采取措施消除隐患，
行动合法性核对
-/
def check_828f9557fba9_36 : Rule := ⟨"不及时消除安全隐患可能严重威胁公共安全的，燃气主管部门以及其他有关部门和单位", .lawful, "依法", "采取措施消除隐患"⟩
theorem rule_828f9557fba9_36 (e : Evidence) :
    review check_828f9557fba9_36 e = .met ↔ fulfilled check_828f9557fba9_36 e :=
  met_iff check_828f9557fba9_36 e
example : tests check_828f9557fba9_36 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第七条（节选）　开展物业管理活动，应当依法保护业主、物业使用人的隐私和个人信息。
行动合法性核对
-/
def check_6a0924ef5b6d_7 : Rule := ⟨"开展物业管理活动，", .lawful, "依法", "保护业主、物业使用人的隐私和个人信息"⟩
theorem rule_6a0924ef5b6d_7 (e : Evidence) :
    review check_6a0924ef5b6d_7 e = .met ↔ fulfilled check_6a0924ef5b6d_7 e :=
  met_iff check_6a0924ef5b6d_7 e
example : tests check_6a0924ef5b6d_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第十二条（节选）　商品的生产者、销售者应当严格执行国家、省限制产品过度包装的标准和要求，
办理程度核对
-/
def check_5792722dfe78_12 : Rule := ⟨"商品的生产者、销售者", .quality, "严格", "执行国家、省限制产品过度包装的标准和要求"⟩
theorem rule_5792722dfe78_12 (e : Evidence) :
    review check_5792722dfe78_12 e = .met ↔ fulfilled check_5792722dfe78_12 e :=
  met_iff check_5792722dfe78_12 e
example : tests check_5792722dfe78_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第十条（节选）　本市各级人民政府及其部门对拟作出的行政规范性文件和重大行政决策、重大行政执法决定等，应当依法进行合法性审查和公平竞争审查。
行动合法性核对
-/
def check_dab875d950e5_10 : Rule := ⟨"本市各级人民政府及其部门对拟作出的行政规范性文件和重大行政决策、重大行政执法决定等，", .lawful, "依法", "进行合法性审查和公平竞争审查"⟩
theorem rule_dab875d950e5_10 (e : Evidence) :
    review check_dab875d950e5_10 e = .met ↔ fulfilled check_dab875d950e5_10 e :=
  met_iff check_dab875d950e5_10 e
example : tests check_dab875d950e5_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第十九条（节选）　市、区县人民政府应当合理设置各类城市绿地和城市绿道，
办理程度核对
-/
def check_d875caf8823f_19 : Rule := ⟨"市、区县人民政府", .quality, "合理", "设置各类城市绿地和城市绿道"⟩
theorem rule_d875caf8823f_19 (e : Evidence) :
    review check_d875caf8823f_19 e = .met ↔ fulfilled check_d875caf8823f_19 e :=
  met_iff check_d875caf8823f_19 e
example : tests check_d875caf8823f_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第四十九条（节选）　市、区县人民政府应当合理安排公共绿化建设和养护管理资金，
办理程度核对
-/
def check_d875caf8823f_49 : Rule := ⟨"市、区县人民政府", .quality, "合理", "安排公共绿化建设和养护管理资金"⟩
theorem rule_d875caf8823f_49 (e : Evidence) :
    review check_d875caf8823f_49 e = .met ↔ fulfilled check_d875caf8823f_49 e :=
  met_iff check_d875caf8823f_49 e
example : tests check_d875caf8823f_49 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第五条（节选）　地震、发展改革、城乡建设、城乡规划、国土资源等有关部门应当依法做好防震减灾规划与其他各项规划的衔接，
行动合法性核对
-/
def check_6130f85cc416_5 : Rule := ⟨"地震、发展改革、城乡建设、城乡规划、国土资源等有关部门", .lawful, "依法", "做好防震减灾规划与其他各项规划的衔接"⟩
theorem rule_6130f85cc416_5 (e : Evidence) :
    review check_6130f85cc416_5 e = .met ↔ fulfilled check_6130f85cc416_5 e :=
  met_iff check_6130f85cc416_5 e
example : tests check_6130f85cc416_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第三十二条（节选）　患者应当按照收费标准支付院前医疗急救费用。
行动与明示依据核对
-/
def check_cbf5d8cc7190_32 : Rule := ⟨"患者", .reference, "按照收费标准", "支付院前医疗急救费用"⟩
theorem rule_cbf5d8cc7190_32 (e : Evidence) :
    review check_cbf5d8cc7190_32 e = .met ↔ fulfilled check_cbf5d8cc7190_32 e :=
  met_iff check_cbf5d8cc7190_32 e
example : tests check_cbf5d8cc7190_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第八条（节选）　市、区县人民政府应当严格落实水资源刚性约束制度，
办理程度核对
-/
def check_52433873a7c3_8 : Rule := ⟨"市、区县人民政府", .quality, "严格", "落实水资源刚性约束制度"⟩
theorem rule_52433873a7c3_8 (e : Evidence) :
    review check_52433873a7c3_8 e = .met ↔ fulfilled check_52433873a7c3_8 e :=
  met_iff check_52433873a7c3_8 e
example : tests check_52433873a7c3_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第十二条（节选）　用水单位应当严格执行强制性用水定额，
办理程度核对
-/
def check_52433873a7c3_12 : Rule := ⟨"用水单位", .quality, "严格", "执行强制性用水定额"⟩
theorem rule_52433873a7c3_12 (e : Evidence) :
    review check_52433873a7c3_12 e = .met ↔ fulfilled check_52433873a7c3_12 e :=
  met_iff check_52433873a7c3_12 e
example : tests check_52433873a7c3_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第二十四条（节选）　市人民政府及其有关部门和高新区管委会应当积极创造条件，
办理程度核对
-/
def check_83f3af86cb9d_24 : Rule := ⟨"市人民政府及其有关部门和高新区管委会", .quality, "积极", "创造条件"⟩
theorem rule_83f3af86cb9d_24 (e : Evidence) :
    review check_83f3af86cb9d_24 e = .met ↔ fulfilled check_83f3af86cb9d_24 e :=
  met_iff check_83f3af86cb9d_24 e
example : tests check_83f3af86cb9d_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
