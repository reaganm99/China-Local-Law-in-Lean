import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第十九条（节选）　任免案、撤职案、罢免案应当附有拟任免、撤职、罢免人员的基本情况和任免、撤职、罢免理由；
附件内容核对
-/
def check_eeb93629a5ec_19 : Rule := ⟨"任免案、撤职案、罢免案", .attach, none, "附有", "拟任免、撤职、罢免人员的基本情况和任免、撤职、罢免理由", []⟩
theorem rule_eeb93629a5ec_19 (e : Evidence) :
    review check_eeb93629a5ec_19 e = .unmet ↔ deficient check_eeb93629a5ec_19 e :=
  gap_iff check_eeb93629a5ec_19 e
example : tests check_eeb93629a5ec_19 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第三十八条（节选）　质询案必须写明质询对象、问题和内容。
明示记载内容核对
-/
def check_eeb93629a5ec_38 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、问题和内容", []⟩
theorem rule_eeb93629a5ec_38 (e : Evidence) :
    review check_eeb93629a5ec_38 e = .unmet ↔ deficient check_eeb93629a5ec_38 e :=
  gap_iff check_eeb93629a5ec_38 e
example : tests check_eeb93629a5ec_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三十条（节选）　向省人民代表大会提出议案，应当写明案由、案据和方案。
明示记载内容核对
-/
def check_f58f26040028_30 : Rule := ⟨"向省人民代表大会提出议案，", .record, none, "写明", "案由、案据和方案", []⟩
theorem rule_f58f26040028_30 (e : Evidence) :
    review check_f58f26040028_30 e = .unmet ↔ deficient check_f58f26040028_30 e :=
  gap_iff check_f58f26040028_30 e
example : tests check_f58f26040028_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第五十六条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_f58f26040028_56 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_f58f26040028_56 (e : Evidence) :
    review check_f58f26040028_56 e = .unmet ↔ deficient check_f58f26040028_56 e :=
  gap_iff check_f58f26040028_56 e
example : tests check_f58f26040028_56 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第六十条（节选）　质询案必须写明质询的对象、质询的问题和内容。
明示记载内容核对
-/
def check_f58f26040028_60 : Rule := ⟨"质询案", .record, none, "写明", "质询的对象、质询的问题和内容", []⟩
theorem rule_f58f26040028_60 (e : Evidence) :
    review check_f58f26040028_60 e = .unmet ↔ deficient check_f58f26040028_60 e :=
  gap_iff check_f58f26040028_60 e
example : tests check_f58f26040028_60 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第四十条（节选）　供电企业与用电人建立供用电关系应当订立书面供用电合同，
签署事项核对
-/
def check_257d9f1ff3e6_40 : Rule := ⟨"供电企业与用电人建立供用电关系", .sign, none, "订立", "书面供用电合同", []⟩
theorem rule_257d9f1ff3e6_40 (e : Evidence) :
    review check_257d9f1ff3e6_40 e = .unmet ↔ deficient check_257d9f1ff3e6_40 e :=
  gap_iff check_257d9f1ff3e6_40 e
example : tests check_257d9f1ff3e6_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文节选
第三十一条（节选）　司法鉴定机构和司法鉴定人完成鉴定后，应当出具鉴定结论或鉴定意见，
文书及材料核对
-/
def check_d3a4547c00b5_31 : Rule := ⟨"司法鉴定机构和司法鉴定人完成鉴定后，", .submit, none, "出具", "鉴定结论或鉴定意见", []⟩
theorem rule_d3a4547c00b5_31 (e : Evidence) :
    review check_d3a4547c00b5_31 e = .unmet ↔ deficient check_d3a4547c00b5_31 e :=
  gap_iff check_d3a4547c00b5_31 e
example : tests check_d3a4547c00b5_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第七十条（节选）　设区的市的人民代表大会及其常务委员会制定的地方性法规，报请省人民代表大会常务委员会批准时，应当附上制定该地方性法规的说明、参阅资料及其他有关材料。
附件内容核对
-/
def check_8f72b9c1c125_70 : Rule := ⟨"设区的市的人民代表大会及其常务委员会制定的地方性法规，报请省人民代表大会常务委员会批准时，", .attach, none, "附上", "制定该地方性法规的说明、参阅资料及其他有关材料", []⟩
theorem rule_8f72b9c1c125_70 (e : Evidence) :
    review check_8f72b9c1c125_70 e = .unmet ↔ deficient check_8f72b9c1c125_70 e :=
  gap_iff check_8f72b9c1c125_70 e
example : tests check_8f72b9c1c125_70 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第六十条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_139da42093eb_60 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_139da42093eb_60 (e : Evidence) :
    review check_139da42093eb_60 e = .unmet ↔ deficient check_139da42093eb_60 e :=
  gap_iff check_139da42093eb_60 e
example : tests check_139da42093eb_60 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第十条（节选）　国土空间规划应当包括国土空间开发保护格局和规划用地布局、结构、用途管制要求等内容，
明确事项核对
-/
def check_c587b7d92cc5_10 : Rule := ⟨"国土空间规划", .specify, none, "包括", "国土空间开发保护格局和规划用地布局、结构、用途管制要求等内容", []⟩
theorem rule_c587b7d92cc5_10 (e : Evidence) :
    review check_c587b7d92cc5_10 e = .unmet ↔ deficient check_c587b7d92cc5_10 e :=
  gap_iff check_c587b7d92cc5_10 e
example : tests check_c587b7d92cc5_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第三十条（节选）　涉及土地征收的，应当同时提出土地征收申请，
文书及材料核对
-/
def check_c587b7d92cc5_30 : Rule := ⟨"涉及土地征收的，", .submit, some "同时", "提出", "土地征收申请", []⟩
theorem rule_c587b7d92cc5_30 (e : Evidence) :
    review check_c587b7d92cc5_30 e = .unmet ↔ deficient check_c587b7d92cc5_30 e :=
  gap_iff check_c587b7d92cc5_30 e
example : tests check_c587b7d92cc5_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第三十六条（节选）　征地补偿安置方案应当包括征收范围、土地现状、征收目的、补偿方式和标准、安置对象、安置方式、社会保障等内容。
明确事项核对
-/
def check_c587b7d92cc5_36 : Rule := ⟨"征地补偿安置方案", .specify, none, "包括", "征收范围、土地现状、征收目的、补偿方式和标准、安置对象、安置方式、社会保障等内容", []⟩
theorem rule_c587b7d92cc5_36 (e : Evidence) :
    review check_c587b7d92cc5_36 e = .unmet ↔ deficient check_c587b7d92cc5_36 e :=
  gap_iff check_c587b7d92cc5_36 e
example : tests check_c587b7d92cc5_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第十九条（节选）　工伤认定申请表应当包括事故发生的时间、地点、原因、职工伤害程度等基本情况。
明确事项核对
-/
def check_8c347c7af640_19 : Rule := ⟨"工伤认定申请表", .specify, none, "包括", "事故发生的时间、地点、原因、职工伤害程度等基本情况", []⟩
theorem rule_8c347c7af640_19 (e : Evidence) :
    review check_8c347c7af640_19 e = .unmet ↔ deficient check_8c347c7af640_19 e :=
  gap_iff check_8c347c7af640_19 e
example : tests check_8c347c7af640_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第八条（节选）　政府投资建设项目年度审计计划应当明确审计项目、审计方式、审计内容及审计期限。
明确事项核对
-/
def check_53c7c4463d2e_8 : Rule := ⟨"政府投资建设项目年度审计计划", .specify, none, "明确", "审计项目、审计方式、审计内容及审计期限", []⟩
theorem rule_53c7c4463d2e_8 (e : Evidence) :
    review check_53c7c4463d2e_8 e = .unmet ↔ deficient check_53c7c4463d2e_8 e :=
  gap_iff check_53c7c4463d2e_8 e
example : tests check_53c7c4463d2e_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第十四条（节选）　调拨烟叶、复烤烟叶应当签订合同。
签署事项核对
-/
def check_c80d7d012819_14 : Rule := ⟨"调拨烟叶、复烤烟叶", .sign, none, "签订", "合同", []⟩
theorem rule_c80d7d012819_14 (e : Evidence) :
    review check_c80d7d012819_14 e = .unmet ↔ deficient check_c80d7d012819_14 e :=
  gap_iff check_c80d7d012819_14 e
example : tests check_c80d7d012819_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第二十二条（节选）　统计调查表应当标明表号、制定机关、批准文号、有效期限等标志。
明示记载内容核对
-/
def check_13b32714f667_22 : Rule := ⟨"统计调查表", .record, none, "标明", "表号、制定机关、批准文号、有效期限等标志", []⟩
theorem rule_13b32714f667_22 (e : Evidence) :
    review check_13b32714f667_22 e = .unmet ↔ deficient check_13b32714f667_22 e :=
  gap_iff check_13b32714f667_22 e
example : tests check_13b32714f667_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第十一条（节选）　节约用水规划应当包括水资源状况评价、节约用水潜力分析、节约用水目标、任务和措施等内容。
明确事项核对
-/
def check_4e4c26197269_11 : Rule := ⟨"节约用水规划", .specify, none, "包括", "水资源状况评价、节约用水潜力分析、节约用水目标、任务和措施等内容", []⟩
theorem rule_4e4c26197269_11 (e : Evidence) :
    review check_4e4c26197269_11 e = .unmet ↔ deficient check_4e4c26197269_11 e :=
  gap_iff check_4e4c26197269_11 e
example : tests check_4e4c26197269_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第十三条（节选）　用人单位与务工人员建立劳动关系应当依法订立书面劳动合同。
签署事项核对
-/
def check_22cf6d0080c0_13 : Rule := ⟨"用人单位与务工人员建立劳动关系", .sign, some "依法", "订立", "书面劳动合同", []⟩
theorem rule_22cf6d0080c0_13 (e : Evidence) :
    review check_22cf6d0080c0_13 e = .unmet ↔ deficient check_22cf6d0080c0_13 e :=
  gap_iff check_22cf6d0080c0_13 e
example : tests check_22cf6d0080c0_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第十二条（节选）　黄河防汛预案应当包括防汛任务、职责分工、指挥调度、队伍组织、防守措施、物资储备和运输、通信电力和后勤保障、滩区和滞洪区群众转移安置救护等内容。
明确事项核对
-/
def check_ae42efeacc0d_12 : Rule := ⟨"黄河防汛预案", .specify, none, "包括", "防汛任务、职责分工、指挥调度、队伍组织、防守措施、物资储备和运输、通信电力和后勤保障、滩区和滞洪区群众转移安置救护等内容", []⟩
theorem rule_ae42efeacc0d_12 (e : Evidence) :
    review check_ae42efeacc0d_12 e = .unmet ↔ deficient check_ae42efeacc0d_12 e :=
  gap_iff check_ae42efeacc0d_12 e
example : tests check_ae42efeacc0d_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第五十五条（节选）　实验区应当依法明确综合行政服务机构，
明确事项核对
-/
def check_06a9b1e47c9b_55 : Rule := ⟨"实验区", .specify, some "依法", "明确", "综合行政服务机构", []⟩
theorem rule_06a9b1e47c9b_55 (e : Evidence) :
    review check_06a9b1e47c9b_55 e = .unmet ↔ deficient check_06a9b1e47c9b_55 e :=
  gap_iff check_06a9b1e47c9b_55 e
example : tests check_06a9b1e47c9b_55 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
