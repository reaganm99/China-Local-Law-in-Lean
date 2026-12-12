import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第七十四条（节选）　地方性法规标题的题注应当载明制定机关、通过日期。
明示记载内容核对
-/
def check_da16ed88b4cb_74 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期", []⟩
theorem rule_da16ed88b4cb_74 (e : Evidence) :
    review check_da16ed88b4cb_74 e = .unmet ↔ deficient check_da16ed88b4cb_74 e :=
  gap_iff check_da16ed88b4cb_74 e
example : tests check_da16ed88b4cb_74 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第七十五条（节选）　公布自治条例、单行条例的自治区人民代表大会常务委员会公告应当标明该自治条例、单行条例的制定机关、通过日期和批准机关、批准日期。
明示记载内容核对
-/
def check_da16ed88b4cb_75 : Rule := ⟨"公布自治条例、单行条例的自治区人民代表大会常务委员会公告", .record, none, "标明", "该自治条例、单行条例的制定机关、通过日期和批准机关、批准日期", []⟩
theorem rule_da16ed88b4cb_75 (e : Evidence) :
    review check_da16ed88b4cb_75 e = .unmet ↔ deficient check_da16ed88b4cb_75 e :=
  gap_iff check_da16ed88b4cb_75 e
example : tests check_da16ed88b4cb_75 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第十七条（节选）　任免案、撤职案应当附有拟任免、撤职人员的基本情况和任免、撤职理由；
附件内容核对
-/
def check_b034799a37f9_17 : Rule := ⟨"任免案、撤职案", .attach, none, "附有", "拟任免、撤职人员的基本情况和任免、撤职理由", []⟩
theorem rule_b034799a37f9_17 (e : Evidence) :
    review check_b034799a37f9_17 e = .unmet ↔ deficient check_b034799a37f9_17 e :=
  gap_iff check_b034799a37f9_17 e
example : tests check_b034799a37f9_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
原文节选
第三十条（节选）　在监督检查中发现的问题，应当以书面形式提交双方首席代表，
文书及材料核对
-/
def check_71cb23cbecdd_30 : Rule := ⟨"在监督检查中发现的问题，", .submit, some "以书面形式", "提交", "双方首席代表", []⟩
theorem rule_71cb23cbecdd_30 (e : Evidence) :
    review check_71cb23cbecdd_30 e = .unmet ↔ deficient check_71cb23cbecdd_30 e :=
  gap_iff check_71cb23cbecdd_30 e
example : tests check_71cb23cbecdd_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第三十七条（节选）　修复方案应当包括修复范围、指标要求、修复方式、施工方案和地下水污染防治等内容。
明确事项核对
-/
def check_9e57b1f6a8cd_37 : Rule := ⟨"修复方案", .specify, none, "包括", "修复范围、指标要求、修复方式、施工方案和地下水污染防治等内容", []⟩
theorem rule_9e57b1f6a8cd_37 (e : Evidence) :
    review check_9e57b1f6a8cd_37 e = .unmet ↔ deficient check_9e57b1f6a8cd_37 e :=
  gap_iff check_9e57b1f6a8cd_37 e
example : tests check_9e57b1f6a8cd_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第二十条（节选）　热源单位与供热单位、供热单位与热用户之间应当分别签订供用热合同。
签署事项核对
-/
def check_bf8296c44935_20 : Rule := ⟨"热源单位与供热单位、供热单位与热用户之间", .sign, some "分别", "签订", "供用热合同", []⟩
theorem rule_bf8296c44935_20 (e : Evidence) :
    review check_bf8296c44935_20 e = .unmet ↔ deficient check_bf8296c44935_20 e :=
  gap_iff check_bf8296c44935_20 e
example : tests check_bf8296c44935_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第二十条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_527de15b9cc5_20 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_527de15b9cc5_20 (e : Evidence) :
    review check_527de15b9cc5_20 e = .unmet ↔ deficient check_527de15b9cc5_20 e :=
  gap_iff check_527de15b9cc5_20 e
example : tests check_527de15b9cc5_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第二十一条（节选）　提议应当写明调查的对象、问题、内容和要求，
明示记载内容核对
-/
def check_527de15b9cc5_21 : Rule := ⟨"提议", .record, none, "写明", "调查的对象、问题、内容和要求", []⟩
theorem rule_527de15b9cc5_21 (e : Evidence) :
    review check_527de15b9cc5_21 e = .unmet ↔ deficient check_527de15b9cc5_21 e :=
  gap_iff check_527de15b9cc5_21 e
example : tests check_527de15b9cc5_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第四十九条（节选）　边境旅游协议应当包括旅游组织形式、出入境手续、安全保障、旅游区域、旅游线路、停留期限、出入境口岸、出入境证件等内容。
明确事项核对
-/
def check_0a3696357db0_49 : Rule := ⟨"边境旅游协议", .specify, none, "包括", "旅游组织形式、出入境手续、安全保障、旅游区域、旅游线路、停留期限、出入境口岸、出入境证件等内容", []⟩
theorem rule_0a3696357db0_49 (e : Evidence) :
    review check_0a3696357db0_49 e = .unmet ↔ deficient check_0a3696357db0_49 e :=
  gap_iff check_0a3696357db0_49 e
example : tests check_0a3696357db0_49 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第二十七条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_875b7914b391_27 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_875b7914b391_27 (e : Evidence) :
    review check_875b7914b391_27 e = .unmet ↔ deficient check_875b7914b391_27 e :=
  gap_iff check_875b7914b391_27 e
example : tests check_875b7914b391_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四十条（节选）　罢免案以书面形式提出，应当写明罢免理由，
明示记载内容核对
-/
def check_b0bcb7d13d80_40 : Rule := ⟨"罢免案以书面形式提出，", .record, none, "写明", "罢免理由", []⟩
theorem rule_b0bcb7d13d80_40 (e : Evidence) :
    review check_b0bcb7d13d80_40 e = .unmet ↔ deficient check_b0bcb7d13d80_40 e :=
  gap_iff check_b0bcb7d13d80_40 e
example : tests check_b0bcb7d13d80_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
原文节选
第四十八条（节选）　建设单位报送的竣工验收资料应当包括绿色建筑专项验收报告。
明确事项核对
-/
def check_10b765ff0dd5_48 : Rule := ⟨"建设单位报送的竣工验收资料", .specify, none, "包括", "绿色建筑专项验收报告", []⟩
theorem rule_10b765ff0dd5_48 (e : Evidence) :
    review check_10b765ff0dd5_48 e = .unmet ↔ deficient check_10b765ff0dd5_48 e :=
  gap_iff check_10b765ff0dd5_48 e
example : tests check_10b765ff0dd5_48 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第八条（节选）　苏木乡镇人民政府、街道办事处应当明确负责禁毒工作的机构和人员，
明确事项核对
-/
def check_ebdd3694c9a4_8 : Rule := ⟨"苏木乡镇人民政府、街道办事处", .specify, none, "明确", "负责禁毒工作的机构和人员", []⟩
theorem rule_ebdd3694c9a4_8 (e : Evidence) :
    review check_ebdd3694c9a4_8 e = .unmet ↔ deficient check_ebdd3694c9a4_8 e :=
  gap_iff check_ebdd3694c9a4_8 e
example : tests check_ebdd3694c9a4_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第十一条（节选）　节水规划应当包括水资源状况评价、节水潜力分析、节水目标、主要任务和措施等内容。
明确事项核对
-/
def check_ca4ab8dafed7_11 : Rule := ⟨"节水规划", .specify, none, "包括", "水资源状况评价、节水潜力分析、节水目标、主要任务和措施等内容", []⟩
theorem rule_ca4ab8dafed7_11 (e : Evidence) :
    review check_ca4ab8dafed7_11 e = .unmet ↔ deficient check_ca4ab8dafed7_11 e :=
  gap_iff check_ca4ab8dafed7_11 e
example : tests check_ca4ab8dafed7_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第二十八条（节选）　保护标志应当包含名称、保护级别、史实介绍、设置机关、设置日期等内容。
明确事项核对
-/
def check_2076cf565ee9_28 : Rule := ⟨"保护标志", .specify, none, "包含", "名称、保护级别、史实介绍、设置机关、设置日期等内容", []⟩
theorem rule_2076cf565ee9_28 (e : Evidence) :
    review check_2076cf565ee9_28 e = .unmet ↔ deficient check_2076cf565ee9_28 e :=
  gap_iff check_2076cf565ee9_28 e
example : tests check_2076cf565ee9_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第三十三条（节选）　预算调整方案应当说明预算调整的内容、数额、理由及依据。
说明与告知内容核对
-/
def check_2d1d29bf5950_33 : Rule := ⟨"预算调整方案", .explain, none, "说明", "预算调整的内容、数额、理由及依据", []⟩
theorem rule_2d1d29bf5950_33 (e : Evidence) :
    review check_2d1d29bf5950_33 e = .unmet ↔ deficient check_2d1d29bf5950_33 e :=
  gap_iff check_2d1d29bf5950_33 e
example : tests check_2d1d29bf5950_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
