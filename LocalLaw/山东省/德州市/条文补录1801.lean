import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第三十六条（节选）　行政机关应当按照有关法律、法规、规章的规定，落实轻微违法行为不予行政处罚和一般违法行为减轻行政处罚事项清单。
依明示要求办理
-/
def check_8c5dca763ec2_36 : Rule := ⟨"行政机关", .instruction, "按照有关法律、法规、规章的规定", "落实轻微违法行为不予行政处罚和一般违法行为减轻行政处罚事项清单"⟩
theorem rule_8c5dca763ec2_36 (e : Evidence) :
    review check_8c5dca763ec2_36 e = .missing ↔ gap check_8c5dca763ec2_36 e :=
  gap_iff check_8c5dca763ec2_36 e
example : tests check_8c5dca763ec2_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第三十四条（节选）　物业服务企业、水电专营企业等单位应当根据各自职责，做好供热设施用房、水电等供热配套设施的维修维护工作，
依明示要求办理
-/
def check_43aa2e61ea56_34 : Rule := ⟨"物业服务企业、水电专营企业等单位", .instruction, "根据各自职责", "做好供热设施用房、水电等供热配套设施的维修维护工作"⟩
theorem rule_43aa2e61ea56_34 (e : Evidence) :
    review check_43aa2e61ea56_34 e = .missing ↔ gap check_43aa2e61ea56_34 e :=
  gap_iff check_43aa2e61ea56_34 e
example : tests check_43aa2e61ea56_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第三十二条（节选）　举办大型全民健身活动，应当按照国家有关大型群众性活动安全管理规定，做好安全工作。
依明示要求办理
-/
def check_01a8c92a13f5_32 : Rule := ⟨"举办大型全民健身活动，", .instruction, "按照国家有关大型群众性活动安全管理规定", "做好安全工作"⟩
theorem rule_01a8c92a13f5_32 (e : Evidence) :
    review check_01a8c92a13f5_32 e = .missing ↔ gap check_01a8c92a13f5_32 e :=
  gap_iff check_01a8c92a13f5_32 e
example : tests check_01a8c92a13f5_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第五十六条（节选）　市、县（市、区）人民政府应当按照国家和省有关规定，建立完善养老服务组织资金补助政策。
依明示要求办理
-/
def check_ea2533851d58_56 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家和省有关规定", "建立完善养老服务组织资金补助政策"⟩
theorem rule_ea2533851d58_56 (e : Evidence) :
    review check_ea2533851d58_56 e = .missing ↔ gap check_ea2533851d58_56 e :=
  gap_iff check_ea2533851d58_56 e
example : tests check_ea2533851d58_56 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第十六条（节选）　有关部门、单位应当按照年度立法计划，做好地方性法规草案起草工作。
依明示要求办理
-/
def check_36473c9b213a_16 : Rule := ⟨"有关部门、单位", .instruction, "按照年度立法计划", "做好地方性法规草案起草工作"⟩
theorem rule_36473c9b213a_16 (e : Evidence) :
    review check_36473c9b213a_16 e = .missing ↔ gap check_36473c9b213a_16 e :=
  gap_iff check_36473c9b213a_16 e
example : tests check_36473c9b213a_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市引黄干渠保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a
原文节选
第五条（节选）　发展改革、公安、财政、自然资源、生态环境、农业农村、审批服务等部门应当按照职责分工，做好引黄干渠建设、管理和保护相关工作。
依明示要求办理
-/
def check_84f50167c1c4_5 : Rule := ⟨"发展改革、公安、财政、自然资源、生态环境、农业农村、审批服务等部门", .instruction, "按照职责分工", "做好引黄干渠建设、管理和保护相关工作"⟩
theorem rule_84f50167c1c4_5 (e : Evidence) :
    review check_84f50167c1c4_5 e = .missing ↔ gap check_84f50167c1c4_5 e :=
  gap_iff check_84f50167c1c4_5 e
example : tests check_84f50167c1c4_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第五条（节选）　扒鸡行业组织应当按照自主办会、服务为本、治理规范、行为自律的原则，开展信息交流、技术培训、信用建设、权益保护、纠纷调处等活动，
依明示要求办理
-/
def check_5203a01d21d4_5 : Rule := ⟨"扒鸡行业组织", .instruction, "按照自主办会、服务为本、治理规范、行为自律的原则", "开展信息交流、技术培训、信用建设、权益保护、纠纷调处等活动"⟩
theorem rule_5203a01d21d4_5 (e : Evidence) :
    review check_5203a01d21d4_5 e = .missing ↔ gap check_5203a01d21d4_5 e :=
  gap_iff check_5203a01d21d4_5 e
example : tests check_5203a01d21d4_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第十五条（节选）　市、有关县（市、区）人民政府应当根据扒鸡产业发展实际，引导扒鸡产业聚集，
根据实际情况办理
-/
def check_5203a01d21d4_15 : Rule := ⟨"市、有关县（市、区）人民政府", .circumstance, "根据扒鸡产业发展实际", "引导扒鸡产业聚集"⟩
theorem rule_5203a01d21d4_15 (e : Evidence) :
    review check_5203a01d21d4_15 e = .missing ↔ gap check_5203a01d21d4_15 e :=
  gap_iff check_5203a01d21d4_15 e
example : tests check_5203a01d21d4_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第十六条（节选）　市、有关县（市、区）人民政府应当根据法律、法规的有关规定，制定具体措施，
依明示要求办理
-/
def check_5203a01d21d4_16 : Rule := ⟨"市、有关县（市、区）人民政府", .instruction, "根据法律、法规的有关规定", "制定具体措施"⟩
theorem rule_5203a01d21d4_16 (e : Evidence) :
    review check_5203a01d21d4_16 e = .missing ↔ gap check_5203a01d21d4_16 e :=
  gap_iff check_5203a01d21d4_16 e
example : tests check_5203a01d21d4_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第六条（节选）　国家机关、人民团体、企业事业单位以及其他社会组织应当结合自身实际，积极支持和参与文明行为促进工作。
结合特定情况办理
-/
def check_ca88c5c4a100_6 : Rule := ⟨"国家机关、人民团体、企业事业单位以及其他社会组织", .consider, "结合自身实际", "积极支持和参与文明行为促进工作"⟩
theorem rule_ca88c5c4a100_6 (e : Evidence) :
    review check_ca88c5c4a100_6 e = .missing ↔ gap check_ca88c5c4a100_6 e :=
  gap_iff check_ca88c5c4a100_6 e
example : tests check_ca88c5c4a100_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第二十三条（节选）　沿线文物行政部门和相关部门应当按照大运河遗产德州段保护规划，依法履行职责，
依明示要求办理
-/
def check_493a620375db_23 : Rule := ⟨"沿线文物行政部门和相关部门", .instruction, "按照大运河遗产德州段保护规划", "依法履行职责"⟩
theorem rule_493a620375db_23 (e : Evidence) :
    review check_493a620375db_23 e = .missing ↔ gap check_493a620375db_23 e :=
  gap_iff check_493a620375db_23 e
example : tests check_493a620375db_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第二十六条（节选）　博物馆、纪念馆、档案馆等文物收藏单位应当按照国家规定，建立馆藏文物的接收、鉴定、登记、编目、档案等制度，
依明示要求办理
-/
def check_493a620375db_26 : Rule := ⟨"博物馆、纪念馆、档案馆等文物收藏单位", .instruction, "按照国家规定", "建立馆藏文物的接收、鉴定、登记、编目、档案等制度"⟩
theorem rule_493a620375db_26 (e : Evidence) :
    review check_493a620375db_26 e = .missing ↔ gap check_493a620375db_26 e :=
  gap_iff check_493a620375db_26 e
example : tests check_493a620375db_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
