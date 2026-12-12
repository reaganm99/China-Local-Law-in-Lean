import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第二十五条（节选）　展览会、展销会、博览会、交易会、展示会等展会组织者，应当依法维护专利权人的合法权益，
行动合法性核对
-/
def check_917fbf72c0e2_25 : Rule := ⟨"展览会、展销会、博览会、交易会、展示会等展会组织者，", .lawful, "依法", "维护专利权人的合法权益"⟩
theorem rule_917fbf72c0e2_25 (e : Evidence) :
    review check_917fbf72c0e2_25 e = .met ↔ fulfilled check_917fbf72c0e2_25 e :=
  met_iff check_917fbf72c0e2_25 e
example : tests check_917fbf72c0e2_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第二十四条（节选）　省人民代表大会专门委员会、常务委员会工作机构和办事机构在立法、监督等工作中，应当认真听取和采纳提议案代表的合理意见；
办理程度核对
-/
def check_fdab52b8d9b8_24 : Rule := ⟨"省人民代表大会专门委员会、常务委员会工作机构和办事机构在立法、监督等工作中，", .quality, "认真", "听取和采纳提议案代表的合理意见"⟩
theorem rule_fdab52b8d9b8_24 (e : Evidence) :
    review check_fdab52b8d9b8_24 e = .met ↔ fulfilled check_fdab52b8d9b8_24 e :=
  met_iff check_fdab52b8d9b8_24 e
example : tests check_fdab52b8d9b8_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第七条（节选）　常委会组成人员必须切实履行职责，
办理程度核对
-/
def check_a752b9a72230_7 : Rule := ⟨"常委会组成人员", .quality, "切实", "履行职责"⟩
theorem rule_a752b9a72230_7 (e : Evidence) :
    review check_a752b9a72230_7 e = .met ↔ fulfilled check_a752b9a72230_7 e :=
  met_iff check_a752b9a72230_7 e
example : tests check_a752b9a72230_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_b7c33371cae0_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_b7c33371cae0_5 (e : Evidence) :
    review check_b7c33371cae0_5 e = .met ↔ fulfilled check_b7c33371cae0_5 e :=
  met_iff check_b7c33371cae0_5 e
example : tests check_b7c33371cae0_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第五条（节选）　省人民代表大会代表（以下简称代表）应当依法行使代表职权，
行动合法性核对
-/
def check_0e2a86c0d302_5 : Rule := ⟨"省人民代表大会代表（以下简称代表）", .lawful, "依法", "行使代表职权"⟩
theorem rule_0e2a86c0d302_5 (e : Evidence) :
    review check_0e2a86c0d302_5 e = .met ↔ fulfilled check_0e2a86c0d302_5 e :=
  met_iff check_0e2a86c0d302_5 e
example : tests check_0e2a86c0d302_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第十条（节选）　代表大会举行会议应当合理安排会期、议程和日程，
办理程度核对
-/
def check_0e2a86c0d302_10 : Rule := ⟨"代表大会举行会议", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_0e2a86c0d302_10 (e : Evidence) :
    review check_0e2a86c0d302_10 e = .met ↔ fulfilled check_0e2a86c0d302_10 e :=
  met_iff check_0e2a86c0d302_10 e
example : tests check_0e2a86c0d302_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第三十五条（节选）　公司制企业的董事会和监事会，应当依照公司法的规定设立职工董事和职工监事。
行动与明示依据核对
-/
def check_eae9ad3893a9_35 : Rule := ⟨"公司制企业的董事会和监事会，", .reference, "依照公司法的规定", "设立职工董事和职工监事"⟩
theorem rule_eae9ad3893a9_35 (e : Evidence) :
    review check_eae9ad3893a9_35 e = .met ↔ fulfilled check_eae9ad3893a9_35 e :=
  met_iff check_eae9ad3893a9_35 e
example : tests check_eae9ad3893a9_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第四十条（节选）　职工董事、职工监事应当依法履行职责，
行动合法性核对
-/
def check_eae9ad3893a9_40 : Rule := ⟨"职工董事、职工监事", .lawful, "依法", "履行职责"⟩
theorem rule_eae9ad3893a9_40 (e : Evidence) :
    review check_eae9ad3893a9_40 e = .met ↔ fulfilled check_eae9ad3893a9_40 e :=
  met_iff check_eae9ad3893a9_40 e
example : tests check_eae9ad3893a9_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第五十四条（节选）　举办高危险性体育赛事活动、经营高危险性体育项目，应当依法办理相关的审批手续。
行动合法性核对
-/
def check_87760d182a8a_54 : Rule := ⟨"举办高危险性体育赛事活动、经营高危险性体育项目，", .lawful, "依法", "办理相关的审批手续"⟩
theorem rule_87760d182a8a_54 (e : Evidence) :
    review check_87760d182a8a_54 e = .met ↔ fulfilled check_87760d182a8a_54 e :=
  met_iff check_87760d182a8a_54 e
example : tests check_87760d182a8a_54 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第三十四条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府自然资源主管部门应当按照国家规定将畜禽养殖废弃物处置设施、畜禽圈舍、储草棚、临时农机库棚等用地纳入设施农用地管理。
行动与明示依据核对
-/
def check_a060a236c9e1_34 : Rule := ⟨"雁门关农牧交错带内设区的市、县（市、区）人民政府自然资源主管部门", .reference, "按照国家规定", "将畜禽养殖废弃物处置设施、畜禽圈舍、储草棚、临时农机库棚等用地纳入设施农用地管理"⟩
theorem rule_a060a236c9e1_34 (e : Evidence) :
    review check_a060a236c9e1_34 e = .met ↔ fulfilled check_a060a236c9e1_34 e :=
  met_iff check_a060a236c9e1_34 e
example : tests check_a060a236c9e1_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第七条（节选）　县级医疗集团应当依法办理事业单位法人登记。
行动合法性核对
-/
def check_1f56b77b9fd0_7 : Rule := ⟨"县级医疗集团", .lawful, "依法", "办理事业单位法人登记"⟩
theorem rule_1f56b77b9fd0_7 (e : Evidence) :
    review check_1f56b77b9fd0_7 e = .met ↔ fulfilled check_1f56b77b9fd0_7 e :=
  met_iff check_1f56b77b9fd0_7 e
example : tests check_1f56b77b9fd0_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第十二条（节选）　开展备案审查工作，应当充分发挥专家学者的作用，
办理程度核对
-/
def check_53cb005f1437_12 : Rule := ⟨"开展备案审查工作，", .quality, "充分", "发挥专家学者的作用"⟩
theorem rule_53cb005f1437_12 (e : Evidence) :
    review check_53cb005f1437_12 e = .met ↔ fulfilled check_53cb005f1437_12 e :=
  met_iff check_53cb005f1437_12 e
example : tests check_53cb005f1437_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文节选
第二十九条（节选）　对建设用地土壤污染风险管控和修复名录中需要实施修复的地块，土壤污染责任人应当按照要求编制修复方案，
行动与明示依据核对
-/
def check_a3f3f8843a0e_29 : Rule := ⟨"对建设用地土壤污染风险管控和修复名录中需要实施修复的地块，土壤污染责任人", .reference, "按照要求", "编制修复方案"⟩
theorem rule_a3f3f8843a0e_29 (e : Evidence) :
    review check_a3f3f8843a0e_29 e = .met ↔ fulfilled check_a3f3f8843a0e_29 e :=
  met_iff check_a3f3f8843a0e_29 e
example : tests check_a3f3f8843a0e_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第二十条（节选）　省人民代表大会专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作。
行动时效性核对
-/
def check_5801dd930fe3_20 : Rule := ⟨"省人民代表大会专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_5801dd930fe3_20 (e : Evidence) :
    review check_5801dd930fe3_20 e = .met ↔ fulfilled check_5801dd930fe3_20 e :=
  met_iff check_5801dd930fe3_20 e
example : tests check_5801dd930fe3_20 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第十六条（节选）　设区的市、县（市、区）人民政府市容环境卫生主管部门应当按照相关标准建设生活垃圾转运设施，
行动与明示依据核对
-/
def check_87fdbc05e6f0_16 : Rule := ⟨"设区的市、县（市、区）人民政府市容环境卫生主管部门", .reference, "按照相关标准", "建设生活垃圾转运设施"⟩
theorem rule_87fdbc05e6f0_16 (e : Evidence) :
    review check_87fdbc05e6f0_16 e = .met ↔ fulfilled check_87fdbc05e6f0_16 e :=
  met_iff check_87fdbc05e6f0_16 e
example : tests check_87fdbc05e6f0_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第三十条（节选）　生产者、销售者应当严格执行国家和本省对限制产品过度包装的标准和要求，
办理程度核对
-/
def check_87fdbc05e6f0_30 : Rule := ⟨"生产者、销售者", .quality, "严格", "执行国家和本省对限制产品过度包装的标准和要求"⟩
theorem rule_87fdbc05e6f0_30 (e : Evidence) :
    review check_87fdbc05e6f0_30 e = .met ↔ fulfilled check_87fdbc05e6f0_30 e :=
  met_iff check_87fdbc05e6f0_30 e
example : tests check_87fdbc05e6f0_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第四十二条（节选）　在城镇区域内建筑工程施工现场应当按照规定设置围挡、施工标志牌和警示标志；
行动与明示依据核对
-/
def check_6a364033d690_42 : Rule := ⟨"在城镇区域内建筑工程施工现场", .reference, "按照规定", "设置围挡、施工标志牌和警示标志"⟩
theorem rule_6a364033d690_42 (e : Evidence) :
    review check_6a364033d690_42 e = .met ↔ fulfilled check_6a364033d690_42 e :=
  met_iff check_6a364033d690_42 e
example : tests check_6a364033d690_42 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第四十八条（节选）　畜禽养殖场、养殖小区应当按照规定对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理；
行动与明示依据核对
-/
def check_224eedd27f0b_48 : Rule := ⟨"畜禽养殖场、养殖小区", .reference, "按照规定", "对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理"⟩
theorem rule_224eedd27f0b_48 (e : Evidence) :
    review check_224eedd27f0b_48 e = .met ↔ fulfilled check_224eedd27f0b_48 e :=
  met_iff check_224eedd27f0b_48 e
example : tests check_224eedd27f0b_48 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第十五条（节选）　县（市、区）人民政府教育行政部门应当按照就近入学的原则统筹安排。
行动与明示依据核对
-/
def check_2a9cad52974b_15 : Rule := ⟨"县（市、区）人民政府教育行政部门", .reference, "按照就近入学的原则", "统筹安排"⟩
theorem rule_2a9cad52974b_15 (e : Evidence) :
    review check_2a9cad52974b_15 e = .met ↔ fulfilled check_2a9cad52974b_15 e :=
  met_iff check_2a9cad52974b_15 e
example : tests check_2a9cad52974b_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第二十一条（节选）　教师应当依法履行教育教学职责，
行动合法性核对
-/
def check_2a9cad52974b_21 : Rule := ⟨"教师", .lawful, "依法", "履行教育教学职责"⟩
theorem rule_2a9cad52974b_21 (e : Evidence) :
    review check_2a9cad52974b_21 e = .met ↔ fulfilled check_2a9cad52974b_21 e :=
  met_iff check_2a9cad52974b_21 e
example : tests check_2a9cad52974b_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第二十四条（节选）　各级国家农业技术推广机构及其专业技术人员、乡镇农业技术服务岗人员应当认真履行公益性职责，
办理程度核对
-/
def check_fee73ff7866d_24 : Rule := ⟨"各级国家农业技术推广机构及其专业技术人员、乡镇农业技术服务岗人员", .quality, "认真", "履行公益性职责"⟩
theorem rule_fee73ff7866d_24 (e : Evidence) :
    review check_fee73ff7866d_24 e = .met ↔ fulfilled check_fee73ff7866d_24 e :=
  met_iff check_fee73ff7866d_24 e
example : tests check_fee73ff7866d_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第三十九条（节选）　退出的宅基地应当优先保障本集体经济组织成员的居住需求。
行动优先性核对
-/
def check_d2a70db78af1_39 : Rule := ⟨"退出的宅基地", .priority, "优先", "保障本集体经济组织成员的居住需求"⟩
theorem rule_d2a70db78af1_39 (e : Evidence) :
    review check_d2a70db78af1_39 e = .met ↔ fulfilled check_d2a70db78af1_39 e :=
  met_iff check_d2a70db78af1_39 e
example : tests check_d2a70db78af1_39 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第十条（节选）　政府及其有关部门应当优先安排符合条件的归侨、侨眷在各类社会公益岗位上就业。
行动优先性核对
-/
def check_17149e0ce26b_10 : Rule := ⟨"政府及其有关部门", .priority, "优先", "安排符合条件的归侨、侨眷在各类社会公益岗位上就业"⟩
theorem rule_17149e0ce26b_10 (e : Evidence) :
    review check_17149e0ce26b_10 e = .met ↔ fulfilled check_17149e0ce26b_10 e :=
  met_iff check_17149e0ce26b_10 e
example : tests check_17149e0ce26b_10 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文节选
第十一条（节选）　机关、团体、企业、事业单位应当依法保障归侨、侨眷职工出境探亲的权利。
行动合法性核对
-/
def check_17149e0ce26b_11 : Rule := ⟨"机关、团体、企业、事业单位", .lawful, "依法", "保障归侨、侨眷职工出境探亲的权利"⟩
theorem rule_17149e0ce26b_11 (e : Evidence) :
    review check_17149e0ce26b_11 e = .met ↔ fulfilled check_17149e0ce26b_11 e :=
  met_iff check_17149e0ce26b_11 e
example : tests check_17149e0ce26b_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第三条（节选）　教师必须认真履行《中华人民共和国教师法》规定的义务，
办理程度核对
-/
def check_5f6d882f3b18_3 : Rule := ⟨"教师", .quality, "认真", "履行《中华人民共和国教师法》规定的义务"⟩
theorem rule_5f6d882f3b18_3 (e : Evidence) :
    review check_5f6d882f3b18_3 e = .met ↔ fulfilled check_5f6d882f3b18_3 e :=
  met_iff check_5f6d882f3b18_3 e
example : tests check_5f6d882f3b18_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第十二条（节选）　新闻媒体和职业教育有关方面应当积极开展职业教育公益宣传，
办理程度核对
-/
def check_aece02b685da_12 : Rule := ⟨"新闻媒体和职业教育有关方面", .quality, "积极", "开展职业教育公益宣传"⟩
theorem rule_aece02b685da_12 (e : Evidence) :
    review check_aece02b685da_12 e = .met ↔ fulfilled check_aece02b685da_12 e :=
  met_iff check_aece02b685da_12 e
example : tests check_aece02b685da_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第十条（节选）　各级人民政府及其有关部门、社会团体、学校、新闻媒体等应当积极开展生态环境保护和公共卫生安全的宣传教育，
办理程度核对
-/
def check_d9f667b498b0_10 : Rule := ⟨"各级人民政府及其有关部门、社会团体、学校、新闻媒体等", .quality, "积极", "开展生态环境保护和公共卫生安全的宣传教育"⟩
theorem rule_d9f667b498b0_10 (e : Evidence) :
    review check_d9f667b498b0_10 e = .met ↔ fulfilled check_d9f667b498b0_10 e :=
  met_iff check_d9f667b498b0_10 e
example : tests check_d9f667b498b0_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第二条（节选）　公民依法行使集会、游行、示威的权利，各级人民政府应当依法予以保障。
行动合法性核对
-/
def check_0e4272cdcfeb_2 : Rule := ⟨"公民依法行使集会、游行、示威的权利，各级人民政府", .lawful, "依法", "予以保障"⟩
theorem rule_0e4272cdcfeb_2 (e : Evidence) :
    review check_0e4272cdcfeb_2 e = .met ↔ fulfilled check_0e4272cdcfeb_2 e :=
  met_iff check_0e4272cdcfeb_2 e
example : tests check_0e4272cdcfeb_2 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第七条（节选）　高等学校应当依法制定章程，
行动合法性核对
-/
def check_ebe976809862_7 : Rule := ⟨"高等学校", .lawful, "依法", "制定章程"⟩
theorem rule_ebe976809862_7 (e : Evidence) :
    review check_ebe976809862_7 e = .met ↔ fulfilled check_ebe976809862_7 e :=
  met_iff check_ebe976809862_7 e
example : tests check_ebe976809862_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第十四条（节选）　投标人应当按照招标文件的要求编制投标文件。
行动与明示依据核对
-/
def check_b38087747f40_14 : Rule := ⟨"投标人", .reference, "按照招标文件的要求", "编制投标文件"⟩
theorem rule_b38087747f40_14 (e : Evidence) :
    review check_b38087747f40_14 e = .met ↔ fulfilled check_b38087747f40_14 e :=
  met_iff check_b38087747f40_14 e
example : tests check_b38087747f40_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第八条（节选）　建设工程应当按照抗震设防要求进行抗震设防。
行动与明示依据核对
-/
def check_638e27c35494_8 : Rule := ⟨"建设工程", .reference, "按照抗震设防要求", "进行抗震设防"⟩
theorem rule_638e27c35494_8 (e : Evidence) :
    review check_638e27c35494_8 e = .met ↔ fulfilled check_638e27c35494_8 e :=
  met_iff check_638e27c35494_8 e
example : tests check_638e27c35494_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第十八条（节选）　施工、监理单位应当按照施工图设计文件和工程建设强制性标准进行施工、监理。
行动与明示依据核对
-/
def check_638e27c35494_18 : Rule := ⟨"施工、监理单位", .reference, "按照施工图设计文件和工程建设强制性标准", "进行施工、监理"⟩
theorem rule_638e27c35494_18 (e : Evidence) :
    review check_638e27c35494_18 e = .met ↔ fulfilled check_638e27c35494_18 e :=
  met_iff check_638e27c35494_18 e
example : tests check_638e27c35494_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第二十条（节选）　整沟治理涉及的历史文化名镇名村、传统村落、文物保护单位、古树名木等，应当依法予以保护。
行动合法性核对
-/
def check_7fc4d16f0a1f_20 : Rule := ⟨"整沟治理涉及的历史文化名镇名村、传统村落、文物保护单位、古树名木等，", .lawful, "依法", "予以保护"⟩
theorem rule_7fc4d16f0a1f_20 (e : Evidence) :
    review check_7fc4d16f0a1f_20 e = .met ↔ fulfilled check_7fc4d16f0a1f_20 e :=
  met_iff check_7fc4d16f0a1f_20 e
example : tests check_7fc4d16f0a1f_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第三十七条（节选）　旅行社设立分社和门市部（营业部），应当按国家和本省有关规定申请办理登记和审批手续。
行动与明示依据核对
-/
def check_d1eefdaebe9d_37 : Rule := ⟨"旅行社设立分社和门市部（营业部），", .reference, "按国家和本省有关规定", "申请办理登记和审批手续"⟩
theorem rule_d1eefdaebe9d_37 (e : Evidence) :
    review check_d1eefdaebe9d_37 e = .met ↔ fulfilled check_d1eefdaebe9d_37 e :=
  met_iff check_d1eefdaebe9d_37 e
example : tests check_d1eefdaebe9d_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第二十九条（节选）　机关住宅小区物业服务应当依法实行社会化、市场化管理。
行动合法性核对
-/
def check_4f43aa8b1966_29 : Rule := ⟨"机关住宅小区物业服务", .lawful, "依法", "实行社会化、市场化管理"⟩
theorem rule_4f43aa8b1966_29 (e : Evidence) :
    review check_4f43aa8b1966_29 e = .met ↔ fulfilled check_4f43aa8b1966_29 e :=
  met_iff check_4f43aa8b1966_29 e
example : tests check_4f43aa8b1966_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第二十三条（节选）　档案馆和机关、团体、企业事业单位以及其他组织向社会提供利用的档案，应当逐步实现以复制件代替原件。
办理程度核对
-/
def check_41982529919a_23 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织向社会提供利用的档案，", .quality, "逐步", "实现以复制件代替原件"⟩
theorem rule_41982529919a_23 (e : Evidence) :
    review check_41982529919a_23 e = .met ↔ fulfilled check_41982529919a_23 e :=
  met_iff check_41982529919a_23 e
example : tests check_41982529919a_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第四十五条（节选）　公共交通工具应当逐步配置无障碍设备，
办理程度核对
-/
def check_1f7b732711b3_45 : Rule := ⟨"公共交通工具", .quality, "逐步", "配置无障碍设备"⟩
theorem rule_1f7b732711b3_45 (e : Evidence) :
    review check_1f7b732711b3_45 e = .met ↔ fulfilled check_1f7b732711b3_45 e :=
  met_iff check_1f7b732711b3_45 e
example : tests check_1f7b732711b3_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第三十三条（节选）　机关办公建筑和大型公共建筑应当充分利用自然采光，
办理程度核对
-/
def check_fe8bf1208709_33 : Rule := ⟨"机关办公建筑和大型公共建筑", .quality, "充分", "利用自然采光"⟩
theorem rule_fe8bf1208709_33 (e : Evidence) :
    review check_fe8bf1208709_33 e = .met ↔ fulfilled check_fe8bf1208709_33 e :=
  met_iff check_fe8bf1208709_33 e
example : tests check_fe8bf1208709_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第二十二条（节选）　设区的市、县（市、区）人民政府进行城镇开发和建设，应当优先安排排水与污水处理设施建设。
行动优先性核对
-/
def check_13905b1b4cad_22 : Rule := ⟨"设区的市、县（市、区）人民政府进行城镇开发和建设，", .priority, "优先", "安排排水与污水处理设施建设"⟩
theorem rule_13905b1b4cad_22 (e : Evidence) :
    review check_13905b1b4cad_22 e = .met ↔ fulfilled check_13905b1b4cad_22 e :=
  met_iff check_13905b1b4cad_22 e
example : tests check_13905b1b4cad_22 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第五十四条（节选）　各级人民政府及有关部门，可能发生水污染事故的企业事业单位，应当依法做好突发水污染事故的应急准备、应急处置和事后恢复等工作。
行动合法性核对
-/
def check_13905b1b4cad_54 : Rule := ⟨"各级人民政府及有关部门，可能发生水污染事故的企业事业单位，", .lawful, "依法", "做好突发水污染事故的应急准备、应急处置和事后恢复等工作"⟩
theorem rule_13905b1b4cad_54 (e : Evidence) :
    review check_13905b1b4cad_54 e = .met ↔ fulfilled check_13905b1b4cad_54 e :=
  met_iff check_13905b1b4cad_54 e
example : tests check_13905b1b4cad_54 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第八条（节选）　省人民政府和流域内设区的市、县（市、区）人民政府应当优先保证城乡居民生活用水，
行动优先性核对
-/
def check_e47aae4d68ce_8 : Rule := ⟨"省人民政府和流域内设区的市、县（市、区）人民政府", .priority, "优先", "保证城乡居民生活用水"⟩
theorem rule_e47aae4d68ce_8 (e : Evidence) :
    review check_e47aae4d68ce_8 e = .met ↔ fulfilled check_e47aae4d68ce_8 e :=
  met_iff check_e47aae4d68ce_8 e
example : tests check_e47aae4d68ce_8 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第六条（节选）　在汾河流域内，应当严格控制采矿，
办理程度核对
-/
def check_65a5093646bd_6 : Rule := ⟨"在汾河流域内，", .quality, "严格", "控制采矿"⟩
theorem rule_65a5093646bd_6 (e : Evidence) :
    review check_65a5093646bd_6 e = .met ↔ fulfilled check_65a5093646bd_6 e :=
  met_iff check_65a5093646bd_6 e
example : tests check_65a5093646bd_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第六条（节选）　县级以上人民政府发展和改革、工业和信息化、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、文化旅游等主管部门以及集中审批、能源、林业草原、地质勘查等有关单位，应当按照各自职责做好泉域水资源保护相关工作。
行动与明示依据核对
-/
def check_24e5e4512db4_6 : Rule := ⟨"县级以上人民政府发展和改革、工业和信息化、自然资源、生态环境、住房和城乡建设、交通运输、农业农村、文化旅游等主管部门以及集中审批、能源、林业草原、地质勘查等有关单位，", .reference, "按照各自职责", "做好泉域水资源保护相关工作"⟩
theorem rule_24e5e4512db4_6 (e : Evidence) :
    review check_24e5e4512db4_6 e = .met ↔ fulfilled check_24e5e4512db4_6 e :=
  met_iff check_24e5e4512db4_6 e
example : tests check_24e5e4512db4_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第十八条（节选）　泉域水资源的开发利用，应当优先满足居民生活用水，
行动优先性核对
-/
def check_24e5e4512db4_18 : Rule := ⟨"泉域水资源的开发利用，", .priority, "优先", "满足居民生活用水"⟩
theorem rule_24e5e4512db4_18 (e : Evidence) :
    review check_24e5e4512db4_18 e = .met ↔ fulfilled check_24e5e4512db4_18 e :=
  met_iff check_24e5e4512db4_18 e
example : tests check_24e5e4512db4_18 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第二十五条（节选）　在泉域保护范围内，任何单位和个人从事生产经营活动，应当依法采取有效措施，
行动合法性核对
-/
def check_24e5e4512db4_25 : Rule := ⟨"在泉域保护范围内，任何单位和个人从事生产经营活动，", .lawful, "依法", "采取有效措施"⟩
theorem rule_24e5e4512db4_25 (e : Evidence) :
    review check_24e5e4512db4_25 e = .met ↔ fulfilled check_24e5e4512db4_25 e :=
  met_iff check_24e5e4512db4_25 e
example : tests check_24e5e4512db4_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第四条（节选）　社会信用工作应当依法保障信用主体合法权益，
行动合法性核对
-/
def check_6a9c7b1d79ed_4 : Rule := ⟨"社会信用工作", .lawful, "依法", "保障信用主体合法权益"⟩
theorem rule_6a9c7b1d79ed_4 (e : Evidence) :
    review check_6a9c7b1d79ed_4 e = .met ↔ fulfilled check_6a9c7b1d79ed_4 e :=
  met_iff check_6a9c7b1d79ed_4 e
example : tests check_6a9c7b1d79ed_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第二十七条（节选）　被认定为失信主体的，其失信信息应当依法纳入公共信用信息管理。
行动合法性核对
-/
def check_6a9c7b1d79ed_27 : Rule := ⟨"被认定为失信主体的，其失信信息", .lawful, "依法", "纳入公共信用信息管理"⟩
theorem rule_6a9c7b1d79ed_27 (e : Evidence) :
    review check_6a9c7b1d79ed_27 e = .met ↔ fulfilled check_6a9c7b1d79ed_27 e :=
  met_iff check_6a9c7b1d79ed_27 e
example : tests check_6a9c7b1d79ed_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第十九条（节选）　第十二条规定的单位应当依法采取突发事件预防措施，
行动合法性核对
-/
def check_3b529a425401_19 : Rule := ⟨"第十二条规定的单位", .lawful, "依法", "采取突发事件预防措施"⟩
theorem rule_3b529a425401_19 (e : Evidence) :
    review check_3b529a425401_19 e = .met ↔ fulfilled check_3b529a425401_19 e :=
  met_iff check_3b529a425401_19 e
example : tests check_3b529a425401_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第三十三条（节选）　再生水输配管网覆盖区域内的工业企业，应当优先使用符合水质要求的再生水。
行动优先性核对
-/
def check_5aade6f0fe33_33 : Rule := ⟨"再生水输配管网覆盖区域内的工业企业，", .priority, "优先", "使用符合水质要求的再生水"⟩
theorem rule_5aade6f0fe33_33 (e : Evidence) :
    review check_5aade6f0fe33_33 e = .met ↔ fulfilled check_5aade6f0fe33_33 e :=
  met_iff check_5aade6f0fe33_33 e
example : tests check_5aade6f0fe33_33 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第三十四条（节选）　城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，应当优先使用符合标准要求的再生水。
行动优先性核对
-/
def check_5aade6f0fe33_34 : Rule := ⟨"城市绿化、道路清扫、车辆冲洗、建筑施工以及生态景观等用水，", .priority, "优先", "使用符合标准要求的再生水"⟩
theorem rule_5aade6f0fe33_34 (e : Evidence) :
    review check_5aade6f0fe33_34 e = .met ↔ fulfilled check_5aade6f0fe33_34 e :=
  met_iff check_5aade6f0fe33_34 e
example : tests check_5aade6f0fe33_34 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第五条（节选）　计算机信息系统运营、使用单位，应当依法履行计算机信息系统安全保护义务。
行动合法性核对
-/
def check_8412fa87a1a9_5 : Rule := ⟨"计算机信息系统运营、使用单位，", .lawful, "依法", "履行计算机信息系统安全保护义务"⟩
theorem rule_8412fa87a1a9_5 (e : Evidence) :
    review check_8412fa87a1a9_5 e = .met ↔ fulfilled check_8412fa87a1a9_5 e :=
  met_iff check_8412fa87a1a9_5 e
example : tests check_8412fa87a1a9_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第十九条（节选）　在风景名胜区内从事各类建设活动的单位和个人，应当严格执行经过批准的风景名胜区规划。
办理程度核对
-/
def check_3b799e172a21_19 : Rule := ⟨"在风景名胜区内从事各类建设活动的单位和个人，", .quality, "严格", "执行经过批准的风景名胜区规划"⟩
theorem rule_3b799e172a21_19 (e : Evidence) :
    review check_3b799e172a21_19 e = .met ↔ fulfilled check_3b799e172a21_19 e :=
  met_iff check_3b799e172a21_19 e
example : tests check_3b799e172a21_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第三十二条（节选）　工程建设应当严格执行法律、法规有关招标投标、设计审查、质量监督和监理的规定。
办理程度核对
-/
def check_3b799e172a21_32 : Rule := ⟨"工程建设", .quality, "严格", "执行法律、法规有关招标投标、设计审查、质量监督和监理的规定"⟩
theorem rule_3b799e172a21_32 (e : Evidence) :
    review check_3b799e172a21_32 e = .met ↔ fulfilled check_3b799e172a21_32 e :=
  met_iff check_3b799e172a21_32 e
example : tests check_3b799e172a21_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第三十八条（节选）　风景名胜区内的各类经营者，都应当依法缴纳风景名胜资源有偿使用费。
行动合法性核对
-/
def check_3b799e172a21_38 : Rule := ⟨"风景名胜区内的各类经营者，都", .lawful, "依法", "缴纳风景名胜资源有偿使用费"⟩
theorem rule_3b799e172a21_38 (e : Evidence) :
    review check_3b799e172a21_38 e = .met ↔ fulfilled check_3b799e172a21_38 e :=
  met_iff check_3b799e172a21_38 e
example : tests check_3b799e172a21_38 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第四十一条（节选）　其具体管理和使用，应当严格遵守国家有关规定。
办理程度核对
-/
def check_3b799e172a21_41 : Rule := ⟨"其具体管理和使用，", .quality, "严格", "遵守国家有关规定"⟩
theorem rule_3b799e172a21_41 (e : Evidence) :
    review check_3b799e172a21_41 e = .met ↔ fulfilled check_3b799e172a21_41 e :=
  met_iff check_3b799e172a21_41 e
example : tests check_3b799e172a21_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
