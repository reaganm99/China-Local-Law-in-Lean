import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第四十三条（节选）　乡、镇人民代表大会代表在出席乡、镇人民代表大会会议和参加代表活动时，其所在单位和有关部门，应当依照法律规定，给予时间、工资、奖金和其他福利待遇等各项保障，
依明示要求办理
-/
def check_5b8472ceeae1_43 : Rule := ⟨"乡、镇人民代表大会代表在出席乡、镇人民代表大会会议和参加代表活动时，其所在单位和有关部门，", .instruction, "依照法律规定", "给予时间、工资、奖金和其他福利待遇等各项保障"⟩
theorem rule_5b8472ceeae1_43 (e : Evidence) :
    review check_5b8472ceeae1_43 e = .missing ↔ gap check_5b8472ceeae1_43 e :=
  gap_iff check_5b8472ceeae1_43 e
example : tests check_5b8472ceeae1_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第十二条（节选）　涉及大型市政基础设施的，详细规划应当根据相关规划、行业标准，明确安全保护区范围和保护要求。
依明示要求办理
-/
def check_d8950c058a24_12 : Rule := ⟨"涉及大型市政基础设施的，详细规划", .instruction, "根据相关规划、行业标准", "明确安全保护区范围和保护要求"⟩
theorem rule_d8950c058a24_12 (e : Evidence) :
    review check_d8950c058a24_12 e = .missing ↔ gap check_d8950c058a24_12 e :=
  gap_iff check_d8950c058a24_12 e
example : tests check_d8950c058a24_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第三十条（节选）　市、县、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度实施计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_f61218c63b89_30 : Rule := ⟨"市、县、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度实施计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_f61218c63b89_30 (e : Evidence) :
    review check_f61218c63b89_30 e = .missing ↔ gap check_f61218c63b89_30 e :=
  gap_iff check_f61218c63b89_30 e
example : tests check_f61218c63b89_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第十二条（节选）　市、流域内县人民政府规划和自然资源主管部门应当根据大清河流域内野生动植物资源状况，健全生物多样性保护监督管理制度，
根据实际情况办理
-/
def check_347b81e41c5a_12 : Rule := ⟨"市、流域内县人民政府规划和自然资源主管部门", .circumstance, "根据大清河流域内野生动植物资源状况", "健全生物多样性保护监督管理制度"⟩
theorem rule_347b81e41c5a_12 (e : Evidence) :
    review check_347b81e41c5a_12 e = .missing ↔ gap check_347b81e41c5a_12 e :=
  gap_iff check_347b81e41c5a_12 e
example : tests check_347b81e41c5a_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第十一条（节选）　新建、改建、扩建市政设施，应当按照国家有关规定，同步建设市政设施安全运行的信息监控设施，
依明示要求办理
-/
def check_945a181b61ed_11 : Rule := ⟨"新建、改建、扩建市政设施，", .instruction, "按照国家有关规定", "同步建设市政设施安全运行的信息监控设施"⟩
theorem rule_945a181b61ed_11 (e : Evidence) :
    review check_945a181b61ed_11 e = .missing ↔ gap check_945a181b61ed_11 e :=
  gap_iff check_945a181b61ed_11 e
example : tests check_945a181b61ed_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第八条（节选）　市、县（区）人民政府应当根据御河流域生态保护规划，统筹山、水、林、田、湖、草综合治理，
依明示要求办理
-/
def check_d55b51104188_8 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据御河流域生态保护规划", "统筹山、水、林、田、湖、草综合治理"⟩
theorem rule_d55b51104188_8 (e : Evidence) :
    review check_d55b51104188_8 e = .missing ↔ gap check_d55b51104188_8 e :=
  gap_iff check_d55b51104188_8 e
example : tests check_d55b51104188_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第八条（节选）　市、县（区）人民政府应当按照气象设施建设规划的要求，依法安排气象设施建设用地，
依明示要求办理
-/
def check_1559e72d6e75_8 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照气象设施建设规划的要求", "依法安排气象设施建设用地"⟩
theorem rule_1559e72d6e75_8 (e : Evidence) :
    review check_1559e72d6e75_8 e = .missing ↔ gap check_1559e72d6e75_8 e :=
  gap_iff check_1559e72d6e75_8 e
example : tests check_1559e72d6e75_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第十九条（节选）　对不符合气象探测环境保护要求的现有建筑物、构筑物、干扰源等，气象主管机构应当根据实际情况，提出治理方案，
根据实际情况办理
-/
def check_1559e72d6e75_19 : Rule := ⟨"对不符合气象探测环境保护要求的现有建筑物、构筑物、干扰源等，气象主管机构", .circumstance, "根据实际情况", "提出治理方案"⟩
theorem rule_1559e72d6e75_19 (e : Evidence) :
    review check_1559e72d6e75_19 e = .missing ↔ gap check_1559e72d6e75_19 e :=
  gap_iff check_1559e72d6e75_19 e
example : tests check_1559e72d6e75_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第七条（节选）　市、县（区）人民政府应当依据水土流失调查结果和上级水土流失重点预防区、重点治理区划定情况，划定本级水土流失重点预防区和重点治理区，
根据实际情况办理
-/
def check_361576ddd06d_7 : Rule := ⟨"市、县（区）人民政府", .circumstance, "依据水土流失调查结果和上级水土流失重点预防区、重点治理区划定情况", "划定本级水土流失重点预防区和重点治理区"⟩
theorem rule_361576ddd06d_7 (e : Evidence) :
    review check_361576ddd06d_7 e = .missing ↔ gap check_361576ddd06d_7 e :=
  gap_iff check_361576ddd06d_7 e
example : tests check_361576ddd06d_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第十条（节选）　市、县（区）人民政府应当根据水土保持规划，制定年度水土流失治理计划，
依明示要求办理
-/
def check_361576ddd06d_10 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据水土保持规划", "制定年度水土流失治理计划"⟩
theorem rule_361576ddd06d_10 (e : Evidence) :
    review check_361576ddd06d_10 e = .missing ↔ gap check_361576ddd06d_10 e :=
  gap_iff check_361576ddd06d_10 e
example : tests check_361576ddd06d_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第十二条（节选）　市人民政府应当根据水环境质量改善目标需要，确定水污染防治任务，
根据实际情况办理
-/
def check_e3b261dde8e6_12 : Rule := ⟨"市人民政府", .circumstance, "根据水环境质量改善目标需要", "确定水污染防治任务"⟩
theorem rule_e3b261dde8e6_12 (e : Evidence) :
    review check_e3b261dde8e6_12 e = .missing ↔ gap check_e3b261dde8e6_12 e :=
  gap_iff check_e3b261dde8e6_12 e
example : tests check_e3b261dde8e6_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第二十七条（节选）　垃圾填埋场应当根据建设规模、填埋容量、年限、作业方式、自然地理及气象等条件，建设具备适当处理工艺、规模的渗滤液处理厂（站），
根据实际情况办理
-/
def check_e3b261dde8e6_27 : Rule := ⟨"垃圾填埋场", .circumstance, "根据建设规模、填埋容量、年限、作业方式、自然地理及气象等条件", "建设具备适当处理工艺、规模的渗滤液处理厂（站）"⟩
theorem rule_e3b261dde8e6_27 (e : Evidence) :
    review check_e3b261dde8e6_27 e = .missing ↔ gap check_e3b261dde8e6_27 e :=
  gap_iff check_e3b261dde8e6_27 e
example : tests check_e3b261dde8e6_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第八条（节选）　市、县（区）人民政府应当按照统筹兼顾、科学合理、适应经济和社会发展的原则，编制城乡消防规划，
依明示要求办理
-/
def check_117594f21418_8 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照统筹兼顾、科学合理、适应经济和社会发展的原则", "编制城乡消防规划"⟩
theorem rule_117594f21418_8 (e : Evidence) :
    review check_117594f21418_8 e = .missing ↔ gap check_117594f21418_8 e :=
  gap_iff check_117594f21418_8 e
example : tests check_117594f21418_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第十条（节选）　机关、团体、企业、事业等单位应当按照国家标准、行业标准，配置火灾自动报警系统、固定灭火系统和防排烟系统等消防设施。
依明示要求办理
-/
def check_117594f21418_10 : Rule := ⟨"机关、团体、企业、事业等单位", .instruction, "按照国家标准、行业标准", "配置火灾自动报警系统、固定灭火系统和防排烟系统等消防设施"⟩
theorem rule_117594f21418_10 (e : Evidence) :
    review check_117594f21418_10 e = .missing ↔ gap check_117594f21418_10 e :=
  gap_iff check_117594f21418_10 e
example : tests check_117594f21418_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第十四条（节选）　浑源县人民政府应当根据《恒山风景名胜区总体规划》制订景区生态保护实施方案，加强景区生态保护；
依明示要求办理
-/
def check_3c85cd6c83a1_14 : Rule := ⟨"浑源县人民政府", .instruction, "根据《恒山风景名胜区总体规划》制订景区生态保护实施方案", "加强景区生态保护"⟩
theorem rule_3c85cd6c83a1_14 (e : Evidence) :
    review check_3c85cd6c83a1_14 e = .missing ↔ gap check_3c85cd6c83a1_14 e :=
  gap_iff check_3c85cd6c83a1_14 e
example : tests check_3c85cd6c83a1_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
