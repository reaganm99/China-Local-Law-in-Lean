import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第三十七条（节选）　住房和城乡建设、发展改革等有关部门应当根据工程建设项目审批制度改革规定，开展工程建设项目施工图设计联合审查，
依明示要求办理
-/
def check_6933ba02e798_37 : Rule := ⟨"住房和城乡建设、发展改革等有关部门", .instruction, "根据工程建设项目审批制度改革规定", "开展工程建设项目施工图设计联合审查"⟩
theorem rule_6933ba02e798_37 (e : Evidence) :
    review check_6933ba02e798_37 e = .missing ↔ gap check_6933ba02e798_37 e :=
  gap_iff check_6933ba02e798_37 e
example : tests check_6933ba02e798_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第四十条（节选）　市、县（市、区）人民政府有关部门应当按照各自职责，支持经营主体发展对外贸易、参与境外投资活动，
依明示要求办理
-/
def check_6933ba02e798_40 : Rule := ⟨"市、县（市、区）人民政府有关部门", .instruction, "按照各自职责", "支持经营主体发展对外贸易、参与境外投资活动"⟩
theorem rule_6933ba02e798_40 (e : Evidence) :
    review check_6933ba02e798_40 e = .missing ↔ gap check_6933ba02e798_40 e :=
  gap_iff check_6933ba02e798_40 e
example : tests check_6933ba02e798_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当根据本行政区域人口、经济社会发展水平，合理设置教育、医疗、养老和托幼等机构，
根据实际情况办理
-/
def check_6933ba02e798_45 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本行政区域人口、经济社会发展水平", "合理设置教育、医疗、养老和托幼等机构"⟩
theorem rule_6933ba02e798_45 (e : Evidence) :
    review check_6933ba02e798_45 e = .missing ↔ gap check_6933ba02e798_45 e :=
  gap_iff check_6933ba02e798_45 e
example : tests check_6933ba02e798_45 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第八条（节选）　自然资源和规划部门在组织编制详细规划时，应当依据经批准的停车专项规划，落实停车场的布点位置、用地和建设规模，
依明示要求办理
-/
def check_03b784ddc9c4_8 : Rule := ⟨"自然资源和规划部门在组织编制详细规划时，", .instruction, "依据经批准的停车专项规划", "落实停车场的布点位置、用地和建设规模"⟩
theorem rule_03b784ddc9c4_8 (e : Evidence) :
    review check_03b784ddc9c4_8 e = .missing ↔ gap check_03b784ddc9c4_8 e :=
  gap_iff check_03b784ddc9c4_8 e
example : tests check_03b784ddc9c4_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第二十一条（节选）　实行政府定价、政府指导价的，应当根据国家、省有关规定，统筹考虑停车设施建设运营成本、供需状况、社会承受能力以及促进公共交通优先发展和停车资源集约利用等因素，
依明示要求办理
-/
def check_03b784ddc9c4_21 : Rule := ⟨"实行政府定价、政府指导价的，", .instruction, "根据国家、省有关规定", "统筹考虑停车设施建设运营成本、供需状况、社会承受能力以及促进公共交通优先发展和停车资源集约利用等因素"⟩
theorem rule_03b784ddc9c4_21 (e : Evidence) :
    review check_03b784ddc9c4_21 e = .missing ↔ gap check_03b784ddc9c4_21 e :=
  gap_iff check_03b784ddc9c4_21 e
example : tests check_03b784ddc9c4_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第九条（节选）　市、县（市、区）人民政府应当按照资源互补、信息互通、市场共享、协调发展的原则，开展长三角区域养老合作，
依明示要求办理
-/
def check_b2f8fe3a0bd9_9 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照资源互补、信息互通、市场共享、协调发展的原则", "开展长三角区域养老合作"⟩
theorem rule_b2f8fe3a0bd9_9 (e : Evidence) :
    review check_b2f8fe3a0bd9_9 e = .missing ↔ gap check_b2f8fe3a0bd9_9 e :=
  gap_iff check_b2f8fe3a0bd9_9 e
example : tests check_b2f8fe3a0bd9_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第十六条（节选）　市、县（市、区）人民政府自然资源和规划部门应当根据国土空间规划和养老服务设施专项规划，保障养老服务设施建设用地。
依明示要求办理
-/
def check_b2f8fe3a0bd9_16 : Rule := ⟨"市、县（市、区）人民政府自然资源和规划部门", .instruction, "根据国土空间规划和养老服务设施专项规划", "保障养老服务设施建设用地"⟩
theorem rule_b2f8fe3a0bd9_16 (e : Evidence) :
    review check_b2f8fe3a0bd9_16 e = .missing ↔ gap check_b2f8fe3a0bd9_16 e :=
  gap_iff check_b2f8fe3a0bd9_16 e
example : tests check_b2f8fe3a0bd9_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第十条（节选）　排水主管部门应当根据排水规划制定实施计划，加强公共排水设施的建设和改造，
依明示要求办理
-/
def check_3f62efd9da1e_10 : Rule := ⟨"排水主管部门", .instruction, "根据排水规划制定实施计划", "加强公共排水设施的建设和改造"⟩
theorem rule_3f62efd9da1e_10 (e : Evidence) :
    review check_3f62efd9da1e_10 e = .missing ↔ gap check_3f62efd9da1e_10 e :=
  gap_iff check_3f62efd9da1e_10 e
example : tests check_3f62efd9da1e_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第十三条（节选）　市、县（市、区）人民政府应当按照排涝要求，加强排涝设施建设，
依明示要求办理
-/
def check_3f62efd9da1e_13 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照排涝要求", "加强排涝设施建设"⟩
theorem rule_3f62efd9da1e_13 (e : Evidence) :
    review check_3f62efd9da1e_13 e = .missing ↔ gap check_3f62efd9da1e_13 e :=
  gap_iff check_3f62efd9da1e_13 e
example : tests check_3f62efd9da1e_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当根据当地水资源和水环境状况，合理确定再生水利用的规模，
根据实际情况办理
-/
def check_3f62efd9da1e_34 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据当地水资源和水环境状况", "合理确定再生水利用的规模"⟩
theorem rule_3f62efd9da1e_34 (e : Evidence) :
    review check_3f62efd9da1e_34 e = .missing ↔ gap check_3f62efd9da1e_34 e :=
  gap_iff check_3f62efd9da1e_34 e
example : tests check_3f62efd9da1e_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第二十三条（节选）　教育、财政、人力资源和社会保障等部门应当结合本地区实际，落实国家和省特殊教育教职工配置要求，
结合特定情况办理
-/
def check_2b8fd40a3316_23 : Rule := ⟨"教育、财政、人力资源和社会保障等部门", .consider, "结合本地区实际", "落实国家和省特殊教育教职工配置要求"⟩
theorem rule_2b8fd40a3316_23 (e : Evidence) :
    review check_2b8fd40a3316_23 e = .missing ↔ gap check_2b8fd40a3316_23 e :=
  gap_iff check_2b8fd40a3316_23 e
example : tests check_2b8fd40a3316_23 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第四条（节选）　市、沿海县（市、区）人民政府应当根据国家和省海洋经济发展规划，制定并组织实施海洋经济发展专项规划。
依明示要求办理
-/
def check_a50627bafb6b_4 : Rule := ⟨"市、沿海县（市、区）人民政府", .instruction, "根据国家和省海洋经济发展规划", "制定并组织实施海洋经济发展专项规划"⟩
theorem rule_a50627bafb6b_4 (e : Evidence) :
    review check_a50627bafb6b_4 e = .missing ↔ gap check_a50627bafb6b_4 e :=
  gap_iff check_a50627bafb6b_4 e
example : tests check_a50627bafb6b_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第四十条（节选）　市、沿海县（市、区）自然资源和规划部门应当按照国家和省有关规定，开展海洋经济统计、监测、评估、核算等工作，
依明示要求办理
-/
def check_a50627bafb6b_40 : Rule := ⟨"市、沿海县（市、区）自然资源和规划部门", .instruction, "按照国家和省有关规定", "开展海洋经济统计、监测、评估、核算等工作"⟩
theorem rule_a50627bafb6b_40 (e : Evidence) :
    review check_a50627bafb6b_40 e = .missing ↔ gap check_a50627bafb6b_40 e :=
  gap_iff check_a50627bafb6b_40 e
example : tests check_a50627bafb6b_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第六条（节选）　机关、团体、企业、事业等单位应当按照国家和省有关规定，依法履行单位消防安全职责，
依明示要求办理
-/
def check_95551916b0be_6 : Rule := ⟨"机关、团体、企业、事业等单位", .instruction, "按照国家和省有关规定", "依法履行单位消防安全职责"⟩
theorem rule_95551916b0be_6 (e : Evidence) :
    review check_95551916b0be_6 e = .missing ↔ gap check_95551916b0be_6 e :=
  gap_iff check_95551916b0be_6 e
example : tests check_95551916b0be_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第二十三条（节选）　密室逃脱、剧本娱乐等新业态经营场所应当按照国家和省关于公共娱乐场所的消防安全管理要求，开展火灾风险自查整改，
依明示要求办理
-/
def check_95551916b0be_23 : Rule := ⟨"密室逃脱、剧本娱乐等新业态经营场所", .instruction, "按照国家和省关于公共娱乐场所的消防安全管理要求", "开展火灾风险自查整改"⟩
theorem rule_95551916b0be_23 (e : Evidence) :
    review check_95551916b0be_23 e = .missing ↔ gap check_95551916b0be_23 e :=
  gap_iff check_95551916b0be_23 e
example : tests check_95551916b0be_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当根据需要，建设设施完备的淮剧演出和传习场所，
根据实际情况办理
-/
def check_d3e36e1a80fc_22 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据需要", "建设设施完备的淮剧演出和传习场所"⟩
theorem rule_d3e36e1a80fc_22 (e : Evidence) :
    review check_d3e36e1a80fc_22 e = .missing ↔ gap check_d3e36e1a80fc_22 e :=
  gap_iff check_d3e36e1a80fc_22 e
example : tests check_d3e36e1a80fc_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第三十四条（节选）　物业服务人应当按照国家有关规定，建立物业服务人员使用和培训制度，
依明示要求办理
-/
def check_f185a5f37f86_34 : Rule := ⟨"物业服务人", .instruction, "按照国家有关规定", "建立物业服务人员使用和培训制度"⟩
theorem rule_f185a5f37f86_34 (e : Evidence) :
    review check_f185a5f37f86_34 e = .missing ↔ gap check_f185a5f37f86_34 e :=
  gap_iff check_f185a5f37f86_34 e
example : tests check_f185a5f37f86_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第十六条（节选）　市、县（市）人民政府应当根据国土空间规划、生态环境保护规划以及畜禽养殖业发展规划、畜禽养殖污染防治规划，科学合理划定禁养区、限养区。
依明示要求办理
-/
def check_7429da386683_16 : Rule := ⟨"市、县（市）人民政府", .instruction, "根据国土空间规划、生态环境保护规划以及畜禽养殖业发展规划、畜禽养殖污染防治规划", "科学合理划定禁养区、限养区"⟩
theorem rule_7429da386683_16 (e : Evidence) :
    review check_7429da386683_16 e = .missing ↔ gap check_7429da386683_16 e :=
  gap_iff check_7429da386683_16 e
example : tests check_7429da386683_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第十九条（节选）　畜禽养殖场（小区）应当根据养殖规模和污染防治需要，建设相应的畜禽粪便、污水和雨水分流设施，
根据实际情况办理
-/
def check_7429da386683_19 : Rule := ⟨"畜禽养殖场（小区）", .circumstance, "根据养殖规模和污染防治需要", "建设相应的畜禽粪便、污水和雨水分流设施"⟩
theorem rule_7429da386683_19 (e : Evidence) :
    review check_7429da386683_19 e = .missing ↔ gap check_7429da386683_19 e :=
  gap_iff check_7429da386683_19 e
example : tests check_7429da386683_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门、镇人民政府、街道办事处应当根据畜禽养殖污染防治的需要，推动建立和完善畜禽养殖废弃物综合利用社会服务体系，
根据实际情况办理
-/
def check_7429da386683_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、镇人民政府、街道办事处", .circumstance, "根据畜禽养殖污染防治的需要", "推动建立和完善畜禽养殖废弃物综合利用社会服务体系"⟩
theorem rule_7429da386683_29 (e : Evidence) :
    review check_7429da386683_29 e = .missing ↔ gap check_7429da386683_29 e :=
  gap_iff check_7429da386683_29 e
example : tests check_7429da386683_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第十四条（节选）　对具有重要纪念意义、教育意义的烈士纪念设施，应当依照《中华人民共和国文物保护法》的规定，核定公布为文物保护单位。
依明示要求办理
-/
def check_5af94f86c7f5_14 : Rule := ⟨"对具有重要纪念意义、教育意义的烈士纪念设施，", .instruction, "依照《中华人民共和国文物保护法》的规定", "核定公布为文物保护单位"⟩
theorem rule_5af94f86c7f5_14 (e : Evidence) :
    review check_5af94f86c7f5_14 e = .missing ↔ gap check_5af94f86c7f5_14 e :=
  gap_iff check_5af94f86c7f5_14 e
example : tests check_5af94f86c7f5_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第十五条（节选）　市、县（市、区）人民政府应当根据国土空间规划、黄海湿地保护规划以及其他有关规划，划定生态保护红线，
依明示要求办理
-/
def check_621d53efe274_15 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据国土空间规划、黄海湿地保护规划以及其他有关规划", "划定生态保护红线"⟩
theorem rule_621d53efe274_15 (e : Evidence) :
    review check_621d53efe274_15 e = .missing ↔ gap check_621d53efe274_15 e :=
  gap_iff check_621d53efe274_15 e
example : tests check_621d53efe274_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
