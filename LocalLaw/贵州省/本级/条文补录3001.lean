import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第十四条（节选）　交通运输主管部门及其综合行政执法机构依法开展行政检查，应当制作检查记录，
文书及材料核对
-/
def check_b9bc408a4d77_14 : Rule := ⟨"交通运输主管部门及其综合行政执法机构依法开展行政检查，", .submit, none, "制作", "检查记录", []⟩
theorem rule_b9bc408a4d77_14 (e : Evidence) :
    review check_b9bc408a4d77_14 e = .unmet ↔ deficient check_b9bc408a4d77_14 e :=
  gap_iff check_b9bc408a4d77_14 e
example : tests check_b9bc408a4d77_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三十六条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_8e9648ee3ad4_36 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_8e9648ee3ad4_36 (e : Evidence) :
    review check_8e9648ee3ad4_36 e = .unmet ↔ deficient check_8e9648ee3ad4_36 e :=
  gap_iff check_8e9648ee3ad4_36 e
example : tests check_8e9648ee3ad4_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四十条（节选）　省人民代表大会会议听取和审议各项工作报告后应当作出相应的决议。
文书及材料核对
-/
def check_98c09cfc92aa_40 : Rule := ⟨"省人民代表大会会议听取和审议各项工作报告后", .submit, none, "作出", "相应的决议", []⟩
theorem rule_98c09cfc92aa_40 (e : Evidence) :
    review check_98c09cfc92aa_40 e = .unmet ↔ deficient check_98c09cfc92aa_40 e :=
  gap_iff check_98c09cfc92aa_40 e
example : tests check_98c09cfc92aa_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四十五条（节选）　省人民代表大会会议对关于全省上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，关于上一年度预算执行情况和本年度预算草案的报告、预算草案进行审查后，应当作出相应的决议。
文书及材料核对
-/
def check_98c09cfc92aa_45 : Rule := ⟨"省人民代表大会会议对关于全省上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，关于上一年度预算执行情况和本年度预算草案的报告、预算草案进行审查后，", .submit, none, "作出", "相应的决议", []⟩
theorem rule_98c09cfc92aa_45 (e : Evidence) :
    review check_98c09cfc92aa_45 e = .unmet ↔ deficient check_98c09cfc92aa_45 e :=
  gap_iff check_98c09cfc92aa_45 e
example : tests check_98c09cfc92aa_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五十三条（节选）　提出罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_98c09cfc92aa_53 : Rule := ⟨"提出罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_98c09cfc92aa_53 (e : Evidence) :
    review check_98c09cfc92aa_53 e = .unmet ↔ deficient check_98c09cfc92aa_53 e :=
  gap_iff check_98c09cfc92aa_53 e
example : tests check_98c09cfc92aa_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第五十八条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_98c09cfc92aa_58 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_98c09cfc92aa_58 (e : Evidence) :
    review check_98c09cfc92aa_58 e = .unmet ↔ deficient check_98c09cfc92aa_58 e :=
  gap_iff check_98c09cfc92aa_58 e
example : tests check_98c09cfc92aa_58 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第二十六条（节选）　工资集体合同文本应当包括协商主体、协议内容、协议期限、变更条件、违约责任等事项。
明确事项核对
-/
def check_4b1ba96c0783_26 : Rule := ⟨"工资集体合同文本", .specify, none, "包括", "协商主体、协议内容、协议期限、变更条件、违约责任等事项", []⟩
theorem rule_4b1ba96c0783_26 (e : Evidence) :
    review check_4b1ba96c0783_26 e = .unmet ↔ deficient check_4b1ba96c0783_26 e :=
  gap_iff check_4b1ba96c0783_26 e
example : tests check_4b1ba96c0783_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第八条（节选）　供销合作社章程应当明确供销合作社的组织结构、职责、议事制度、财务审计、设立与解散、社员资格及权利义务等主要内容。
明确事项核对
-/
def check_8cb4a4378733_8 : Rule := ⟨"供销合作社章程", .specify, none, "明确", "供销合作社的组织结构、职责、议事制度、财务审计、设立与解散、社员资格及权利义务等主要内容", []⟩
theorem rule_8cb4a4378733_8 (e : Evidence) :
    review check_8cb4a4378733_8 e = .unmet ↔ deficient check_8cb4a4378733_8 e :=
  gap_iff check_8cb4a4378733_8 e
example : tests check_8cb4a4378733_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第二十五条（节选）　进行农业技术转让、技术服务和技术承包，当事人应当订立合同，
签署事项核对
-/
def check_84fb2e1917f4_25 : Rule := ⟨"进行农业技术转让、技术服务和技术承包，当事人", .sign, none, "订立", "合同", []⟩
theorem rule_84fb2e1917f4_25 (e : Evidence) :
    review check_84fb2e1917f4_25 e = .unmet ↔ deficient check_84fb2e1917f4_25 e :=
  gap_iff check_84fb2e1917f4_25 e
example : tests check_84fb2e1917f4_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第十一条（节选）　古树名木大树名录应当包含古树名木大树所在地，
明确事项核对
-/
def check_e79eae5b1b8a_11 : Rule := ⟨"古树名木大树名录", .specify, none, "包含", "古树名木大树所在地", []⟩
theorem rule_e79eae5b1b8a_11 (e : Evidence) :
    review check_e79eae5b1b8a_11 e = .unmet ↔ deficient check_e79eae5b1b8a_11 e :=
  gap_iff check_e79eae5b1b8a_11 e
example : tests check_e79eae5b1b8a_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第五十条（节选）　罢免案必须写明罢免的对象和理由。
明示记载内容核对
-/
def check_e5d95655f0a8_50 : Rule := ⟨"罢免案", .record, none, "写明", "罢免的对象和理由", []⟩
theorem rule_e5d95655f0a8_50 (e : Evidence) :
    review check_e5d95655f0a8_50 e = .unmet ↔ deficient check_e5d95655f0a8_50 e :=
  gap_iff check_e5d95655f0a8_50 e
example : tests check_e5d95655f0a8_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四十二条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_dd21c7ed0347_42 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_dd21c7ed0347_42 (e : Evidence) :
    review check_dd21c7ed0347_42 e = .unmet ↔ deficient check_dd21c7ed0347_42 e :=
  gap_iff check_dd21c7ed0347_42 e
example : tests check_dd21c7ed0347_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第三十七条（节选）　属于工业用地的，还应当明确投资总额、投资强度、产出强度、能耗、环境等指标。
明确事项核对
-/
def check_8fb18be3bb51_37 : Rule := ⟨"属于工业用地的，还", .specify, none, "明确", "投资总额、投资强度、产出强度、能耗、环境等指标", []⟩
theorem rule_8fb18be3bb51_37 (e : Evidence) :
    review check_8fb18be3bb51_37 e = .unmet ↔ deficient check_8fb18be3bb51_37 e :=
  gap_iff check_8fb18be3bb51_37 e
example : tests check_8fb18be3bb51_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五十八条（节选）　地方性法规标题的题注应当载明制定机关、通过日期。
明示记载内容核对
-/
def check_3f94a88eb82f_58 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期", []⟩
theorem rule_3f94a88eb82f_58 (e : Evidence) :
    review check_3f94a88eb82f_58 e = .unmet ↔ deficient check_3f94a88eb82f_58 e :=
  gap_iff check_3f94a88eb82f_58 e
example : tests check_3f94a88eb82f_58 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第二十八条（节选）　出让地块的规划条件应当依法明确使用性质、建筑高度、建筑密度、容积率、绿地率、公共设施配套要求、交通出入口方位、停车泊位、建筑后退红线距离、防灾等内容，
明确事项核对
-/
def check_92bb440979f4_28 : Rule := ⟨"出让地块的规划条件", .specify, some "依法", "明确", "使用性质、建筑高度、建筑密度、容积率、绿地率、公共设施配套要求、交通出入口方位、停车泊位、建筑后退红线距离、防灾等内容", []⟩
theorem rule_92bb440979f4_28 (e : Evidence) :
    review check_92bb440979f4_28 e = .unmet ↔ deficient check_92bb440979f4_28 e :=
  gap_iff check_92bb440979f4_28 e
example : tests check_92bb440979f4_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第十八条（节选）　代表提出罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_e614d2d8eabb_18 : Rule := ⟨"代表提出罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_e614d2d8eabb_18 (e : Evidence) :
    review check_e614d2d8eabb_18 e = .unmet ↔ deficient check_e614d2d8eabb_18 e :=
  gap_iff check_e614d2d8eabb_18 e
example : tests check_e614d2d8eabb_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第五条（节选）　与华侨、归侨有5年以上扶养关系的其他亲属，申请确认侨眷身份的，应当提供公证机构出具的扶养关系公证书。
文书及材料核对
-/
def check_a0ab15c35129_5 : Rule := ⟨"与华侨、归侨有5年以上扶养关系的其他亲属，申请确认侨眷身份的，", .submit, none, "提供", "公证机构出具的扶养关系公证书", []⟩
theorem rule_a0ab15c35129_5 (e : Evidence) :
    review check_a0ab15c35129_5 e = .unmet ↔ deficient check_a0ab15c35129_5 e :=
  gap_iff check_a0ab15c35129_5 e
example : tests check_a0ab15c35129_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第八条（节选）　行政权力事项和公共服务事项实行清单管理,应当明确事项类型、名称、编码、依据和行使层级等基本要素。
明确事项核对
-/
def check_8c04426c8c57_8 : Rule := ⟨"行政权力事项和公共服务事项实行清单管理,", .specify, none, "明确", "事项类型、名称、编码、依据和行使层级等基本要素", []⟩
theorem rule_8c04426c8c57_8 (e : Evidence) :
    review check_8c04426c8c57_8 e = .unmet ↔ deficient check_8c04426c8c57_8 e :=
  gap_iff check_8c04426c8c57_8 e
example : tests check_8c04426c8c57_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第十条（节选）　保护措施应当包括不可移动文物的保护规划、修缮、安全、利用、保护设施、环境整治等内容。
明确事项核对
-/
def check_75e862d2e613_10 : Rule := ⟨"保护措施", .specify, none, "包括", "不可移动文物的保护规划、修缮、安全、利用、保护设施、环境整治等内容", []⟩
theorem rule_75e862d2e613_10 (e : Evidence) :
    review check_75e862d2e613_10 e = .unmet ↔ deficient check_75e862d2e613_10 e :=
  gap_iff check_75e862d2e613_10 e
example : tests check_75e862d2e613_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第六十条（节选）　旅游者参加高空、高速、水上、潜水、探险等高风险旅游项目时，经营者应当明确告知相关风险，
说明与告知内容核对
-/
def check_c368abf7ef45_60 : Rule := ⟨"旅游者参加高空、高速、水上、潜水、探险等高风险旅游项目时，经营者", .explain, some "明确", "告知", "相关风险", []⟩
theorem rule_c368abf7ef45_60 (e : Evidence) :
    review check_c368abf7ef45_60 e = .unmet ↔ deficient check_c368abf7ef45_60 e :=
  gap_iff check_c368abf7ef45_60 e
example : tests check_c368abf7ef45_60 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第十三条（节选）　设计单位编制的建设工程设计方案应当包括民用建筑节能设计专项说明，
明确事项核对
-/
def check_0149c14be79d_13 : Rule := ⟨"设计单位编制的建设工程设计方案", .specify, none, "包括", "民用建筑节能设计专项说明", []⟩
theorem rule_0149c14be79d_13 (e : Evidence) :
    review check_0149c14be79d_13 e = .unmet ↔ deficient check_0149c14be79d_13 e :=
  gap_iff check_0149c14be79d_13 e
example : tests check_0149c14be79d_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第十七条（节选）　工程质量监督报告中应当包含民用建筑节能专章。
明确事项核对
-/
def check_0149c14be79d_17 : Rule := ⟨"工程质量监督报告中", .specify, none, "包含", "民用建筑节能专章", []⟩
theorem rule_0149c14be79d_17 (e : Evidence) :
    review check_0149c14be79d_17 e = .unmet ↔ deficient check_0149c14be79d_17 e :=
  gap_iff check_0149c14be79d_17 e
example : tests check_0149c14be79d_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第三十三条（节选）　绿色建筑项目设计、施工合同中应当明确绿色建筑等级、指标；
明确事项核对
-/
def check_0149c14be79d_33 : Rule := ⟨"绿色建筑项目设计、施工合同中", .specify, none, "明确", "绿色建筑等级、指标", []⟩
theorem rule_0149c14be79d_33 (e : Evidence) :
    review check_0149c14be79d_33 e = .unmet ↔ deficient check_0149c14be79d_33 e :=
  gap_iff check_0149c14be79d_33 e
example : tests check_0149c14be79d_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第七条（节选）　乡镇、街道司法所应当明确专人负责本辖区内的法治宣传教育工作。
明确事项核对
-/
def check_5b26eb0e5cc7_7 : Rule := ⟨"乡镇、街道司法所", .specify, none, "明确", "专人负责本辖区内的法治宣传教育工作", []⟩
theorem rule_5b26eb0e5cc7_7 (e : Evidence) :
    review check_5b26eb0e5cc7_7 e = .unmet ↔ deficient check_5b26eb0e5cc7_7 e :=
  gap_iff check_5b26eb0e5cc7_7 e
example : tests check_5b26eb0e5cc7_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第八条（节选）　畜禽屠宰行业发展规划应当包括发展目标、屠宰场（点）设置原则、政策措施等内容。
明确事项核对
-/
def check_a05095de9da9_8 : Rule := ⟨"畜禽屠宰行业发展规划", .specify, none, "包括", "发展目标、屠宰场（点）设置原则、政策措施等内容", []⟩
theorem rule_a05095de9da9_8 (e : Evidence) :
    review check_a05095de9da9_8 e = .unmet ↔ deficient check_a05095de9da9_8 e :=
  gap_iff check_a05095de9da9_8 e
example : tests check_a05095de9da9_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第十六条（节选）　自然灾害防治规划应当包括自然灾害风险的现状、发展趋势预测和评估，
明确事项核对
-/
def check_46c6e8b741f1_16 : Rule := ⟨"自然灾害防治规划", .specify, none, "包括", "自然灾害风险的现状、发展趋势预测和评估", []⟩
theorem rule_46c6e8b741f1_16 (e : Evidence) :
    review check_46c6e8b741f1_16 e = .unmet ↔ deficient check_46c6e8b741f1_16 e :=
  gap_iff check_46c6e8b741f1_16 e
example : tests check_46c6e8b741f1_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第十四条（节选）　赤水河流域保护综合规划应当包括流域功能定位，
明确事项核对
-/
def check_346715be7abf_14 : Rule := ⟨"赤水河流域保护综合规划", .specify, none, "包括", "流域功能定位", []⟩
theorem rule_346715be7abf_14 (e : Evidence) :
    review check_346715be7abf_14 e = .unmet ↔ deficient check_346715be7abf_14 e :=
  gap_iff check_346715be7abf_14 e
example : tests check_346715be7abf_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第六十一条（节选）　将不同生产日期的散装食品混装销售，应当标注最早的生产日期和最短的保质期限。
明示记载内容核对
-/
def check_fe71c29d6ed8_61 : Rule := ⟨"将不同生产日期的散装食品混装销售，", .record, none, "标注", "最早的生产日期和最短的保质期限", []⟩
theorem rule_fe71c29d6ed8_61 (e : Evidence) :
    review check_fe71c29d6ed8_61 e = .unmet ↔ deficient check_fe71c29d6ed8_61 e :=
  gap_iff check_fe71c29d6ed8_61 e
example : tests check_fe71c29d6ed8_61 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
