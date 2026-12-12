import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第二十一条（节选）　专利管理部门对专利纠纷进行调解，达成调解协议的，应当制作调解协议书；
文书及材料核对
-/
def check_5798946539f6_21 : Rule := ⟨"专利管理部门对专利纠纷进行调解，达成调解协议的，", .submit, none, "制作", "调解协议书", []⟩
theorem rule_5798946539f6_21 (e : Evidence) :
    review check_5798946539f6_21 e = .unmet ↔ deficient check_5798946539f6_21 e :=
  gap_iff check_5798946539f6_21 e
example : tests check_5798946539f6_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第十四条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_a5e50f10c443_14 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_a5e50f10c443_14 (e : Evidence) :
    review check_a5e50f10c443_14 e = .unmet ↔ deficient check_a5e50f10c443_14 e :=
  gap_iff check_a5e50f10c443_14 e
example : tests check_a5e50f10c443_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第二十五条（节选）　单位提出立法建议项目，应当提供法规草案初稿和立项论证报告。
文书及材料核对
-/
def check_56ec4f7d4708_25 : Rule := ⟨"单位提出立法建议项目，", .submit, none, "提供", "法规草案初稿和立项论证报告", []⟩
theorem rule_56ec4f7d4708_25 (e : Evidence) :
    review check_56ec4f7d4708_25 e = .unmet ↔ deficient check_56ec4f7d4708_25 e :=
  gap_iff check_56ec4f7d4708_25 e
example : tests check_56ec4f7d4708_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第八十四条（节选）　常务委员会在对报请批准的地方性法规进行审查时，发现其同省人民政府规章相抵触的，应当作出处理决定。
文书及材料核对
-/
def check_56ec4f7d4708_84 : Rule := ⟨"常务委员会在对报请批准的地方性法规进行审查时，发现其同省人民政府规章相抵触的，", .submit, none, "作出", "处理决定", []⟩
theorem rule_56ec4f7d4708_84 (e : Evidence) :
    review check_56ec4f7d4708_84 e = .unmet ↔ deficient check_56ec4f7d4708_84 e :=
  gap_iff check_56ec4f7d4708_84 e
example : tests check_56ec4f7d4708_84 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde
原文节选
第十六条（节选）　撤职案应当写明撤职的对象和理由，
明示记载内容核对
-/
def check_95416d903dba_16 : Rule := ⟨"撤职案", .record, none, "写明", "撤职的对象和理由", []⟩
theorem rule_95416d903dba_16 (e : Evidence) :
    review check_95416d903dba_16 e = .unmet ↔ deficient check_95416d903dba_16 e :=
  gap_iff check_95416d903dba_16 e
example : tests check_95416d903dba_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二十三条（节选）　任免案、撤职案应当附有拟任免、撤职人员的基本情况和任免、撤职理由；
附件内容核对
-/
def check_7e6495edd671_23 : Rule := ⟨"任免案、撤职案", .attach, none, "附有", "拟任免、撤职人员的基本情况和任免、撤职理由", []⟩
theorem rule_7e6495edd671_23 (e : Evidence) :
    review check_7e6495edd671_23 e = .unmet ↔ deficient check_7e6495edd671_23 e :=
  gap_iff check_7e6495edd671_23 e
example : tests check_7e6495edd671_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四十六条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_7e6495edd671_46 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_7e6495edd671_46 (e : Evidence) :
    review check_7e6495edd671_46 e = .unmet ↔ deficient check_7e6495edd671_46 e :=
  gap_iff check_7e6495edd671_46 e
example : tests check_7e6495edd671_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第八条（节选）　规范性文件制定机关（以下称制定机关）应当明确负责规范性文件报送备案工作的机构和人员，
明确事项核对
-/
def check_f488c3c61add_8 : Rule := ⟨"规范性文件制定机关（以下称制定机关）", .specify, none, "明确", "负责规范性文件报送备案工作的机构和人员", []⟩
theorem rule_f488c3c61add_8 (e : Evidence) :
    review check_f488c3c61add_8 e = .unmet ↔ deficient check_f488c3c61add_8 e :=
  gap_iff check_f488c3c61add_8 e
example : tests check_f488c3c61add_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第十四条（节选）　新建民用建筑配套建设的管道燃气设施应当包括燃气泄漏报警和自动切断装置。
明确事项核对
-/
def check_0a5e361c8c30_14 : Rule := ⟨"新建民用建筑配套建设的管道燃气设施", .specify, none, "包括", "燃气泄漏报警和自动切断装置", []⟩
theorem rule_0a5e361c8c30_14 (e : Evidence) :
    review check_0a5e361c8c30_14 e = .unmet ↔ deficient check_0a5e361c8c30_14 e :=
  gap_iff check_0a5e361c8c30_14 e
example : tests check_0a5e361c8c30_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第八条（节选）　被派遣职工中有女性的，劳务派遣单位与用工单位订立的劳务派遣协议应当明确女职工劳动保护内容。
明确事项核对
-/
def check_5fdd8cd342ff_8 : Rule := ⟨"被派遣职工中有女性的，劳务派遣单位与用工单位订立的劳务派遣协议", .specify, none, "明确", "女职工劳动保护内容", []⟩
theorem rule_5fdd8cd342ff_8 (e : Evidence) :
    review check_5fdd8cd342ff_8 e = .unmet ↔ deficient check_5fdd8cd342ff_8 e :=
  gap_iff check_5fdd8cd342ff_8 e
example : tests check_5fdd8cd342ff_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五十五条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_4c1bc09cc0a7_55 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_4c1bc09cc0a7_55 (e : Evidence) :
    review check_4c1bc09cc0a7_55 e = .unmet ↔ deficient check_4c1bc09cc0a7_55 e :=
  gap_iff check_4c1bc09cc0a7_55 e
example : tests check_4c1bc09cc0a7_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第六十七条（节选）　撤职案应当写明撤职的对象和理由，
明示记载内容核对
-/
def check_4c1bc09cc0a7_67 : Rule := ⟨"撤职案", .record, none, "写明", "撤职的对象和理由", []⟩
theorem rule_4c1bc09cc0a7_67 (e : Evidence) :
    review check_4c1bc09cc0a7_67 e = .unmet ↔ deficient check_4c1bc09cc0a7_67 e :=
  gap_iff check_4c1bc09cc0a7_67 e
example : tests check_4c1bc09cc0a7_67 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第十四条（节选）　按规定需要进行初步设计的建设工程项目，还应当提供初步设计文件。
文书及材料核对
-/
def check_751d72f078e2_14 : Rule := ⟨"按规定需要进行初步设计的建设工程项目，还", .submit, none, "提供", "初步设计文件", []⟩
theorem rule_751d72f078e2_14 (e : Evidence) :
    review check_751d72f078e2_14 e = .unmet ↔ deficient check_751d72f078e2_14 e :=
  gap_iff check_751d72f078e2_14 e
example : tests check_751d72f078e2_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第十一条（节选）　水土流失调查结果的公告应当包含水土流失面积、侵蚀类型、分布状况、程度、成因、危害及趋势、防治情况及其效益等内容。
明确事项核对
-/
def check_6a7349b3b443_11 : Rule := ⟨"水土流失调查结果的公告", .specify, none, "包含", "水土流失面积、侵蚀类型、分布状况、程度、成因、危害及趋势、防治情况及其效益等内容", []⟩
theorem rule_6a7349b3b443_11 (e : Evidence) :
    review check_6a7349b3b443_11 e = .unmet ↔ deficient check_6a7349b3b443_11 e :=
  gap_iff check_6a7349b3b443_11 e
example : tests check_6a7349b3b443_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第二十条（节选）　通过加盟等形式从事商业特许经营的经营者，应当标明特许人和被特许人的真实名称和标记。
明示记载内容核对
-/
def check_5f56872ff003_20 : Rule := ⟨"通过加盟等形式从事商业特许经营的经营者，", .record, none, "标明", "特许人和被特许人的真实名称和标记", []⟩
theorem rule_5f56872ff003_20 (e : Evidence) :
    review check_5f56872ff003_20 e = .unmet ↔ deficient check_5f56872ff003_20 e :=
  gap_iff check_5f56872ff003_20 e
example : tests check_5f56872ff003_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第十八条（节选）　探矿权人完成勘查项目后，必须编写勘查报告，
文书及材料核对
-/
def check_0ec45ceee83f_18 : Rule := ⟨"探矿权人完成勘查项目后，", .submit, none, "编写", "勘查报告", []⟩
theorem rule_0ec45ceee83f_18 (e : Evidence) :
    review check_0ec45ceee83f_18 e = .unmet ↔ deficient check_0ec45ceee83f_18 e :=
  gap_iff check_0ec45ceee83f_18 e
example : tests check_0ec45ceee83f_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第五条（节选）　县级以上人民代表大会常务委员会应当明确预算审查监督工作机构，
明确事项核对
-/
def check_8cc466d56f62_5 : Rule := ⟨"县级以上人民代表大会常务委员会", .specify, none, "明确", "预算审查监督工作机构", []⟩
theorem rule_8cc466d56f62_5 (e : Evidence) :
    review check_8cc466d56f62_5 e = .unmet ↔ deficient check_8cc466d56f62_5 e :=
  gap_iff check_8cc466d56f62_5 e
example : tests check_8cc466d56f62_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
