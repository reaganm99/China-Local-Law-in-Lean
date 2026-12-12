import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第二十九条（节选）　以其他方式承包农村土地的，应当签订承包合同，
签署事项核对
-/
def check_80fe59cdfa5f_29 : Rule := ⟨"以其他方式承包农村土地的，", .sign, none, "签订", "承包合同", []⟩
theorem rule_80fe59cdfa5f_29 (e : Evidence) :
    review check_80fe59cdfa5f_29 e = .unmet ↔ deficient check_80fe59cdfa5f_29 e :=
  gap_iff check_80fe59cdfa5f_29 e
example : tests check_80fe59cdfa5f_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第十条（节选）　监督工作计划应当明确监督议题、监督形式、承办机构、实施时间等内容。
明确事项核对
-/
def check_c8f68368cb0a_10 : Rule := ⟨"监督工作计划", .specify, none, "明确", "监督议题、监督形式、承办机构、实施时间等内容", []⟩
theorem rule_c8f68368cb0a_10 (e : Evidence) :
    review check_c8f68368cb0a_10 e = .unmet ↔ deficient check_c8f68368cb0a_10 e :=
  gap_iff check_c8f68368cb0a_10 e
example : tests check_c8f68368cb0a_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五十四条（节选）　执法检查组应当提出执法检查报告，
文书及材料核对
-/
def check_c8f68368cb0a_54 : Rule := ⟨"执法检查组", .submit, none, "提出", "执法检查报告", []⟩
theorem rule_c8f68368cb0a_54 (e : Evidence) :
    review check_c8f68368cb0a_54 e = .unmet ↔ deficient check_c8f68368cb0a_54 e :=
  gap_iff check_c8f68368cb0a_54 e
example : tests check_c8f68368cb0a_54 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第三十条（节选）　代表对办理答复不满意的，应当说明具体意见，
说明与告知内容核对
-/
def check_fd90b509d8b8_30 : Rule := ⟨"代表对办理答复不满意的，", .explain, none, "说明", "具体意见", []⟩
theorem rule_fd90b509d8b8_30 (e : Evidence) :
    review check_fd90b509d8b8_30 e = .unmet ↔ deficient check_fd90b509d8b8_30 e :=
  gap_iff check_fd90b509d8b8_30 e
example : tests check_fd90b509d8b8_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第四十条（节选）　有关的专门委员会的审议意见应当包括制定该法规的必要性，
明确事项核对
-/
def check_1760ab9b4aa8_40 : Rule := ⟨"有关的专门委员会的审议意见", .specify, none, "包括", "制定该法规的必要性", []⟩
theorem rule_1760ab9b4aa8_40 (e : Evidence) :
    review check_1760ab9b4aa8_40 e = .unmet ↔ deficient check_1760ab9b4aa8_40 e :=
  gap_iff check_1760ab9b4aa8_40 e
example : tests check_1760ab9b4aa8_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第六十八条（节选）　省人民代表大会常务委员会在对报请批准的地方性法规进行审查时，发现其同省人民政府的规章相抵触的，应当作出处理决定。
文书及材料核对
-/
def check_1760ab9b4aa8_68 : Rule := ⟨"省人民代表大会常务委员会在对报请批准的地方性法规进行审查时，发现其同省人民政府的规章相抵触的，", .submit, none, "作出", "处理决定", []⟩
theorem rule_1760ab9b4aa8_68 (e : Evidence) :
    review check_1760ab9b4aa8_68 e = .unmet ↔ deficient check_1760ab9b4aa8_68 e :=
  gap_iff check_1760ab9b4aa8_68 e
example : tests check_1760ab9b4aa8_68 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七十条（节选）　报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，
明确事项核对
-/
def check_1760ab9b4aa8_70 : Rule := ⟨"报送备案的文件，", .specify, none, "包括", "备案报告、规章正式文本和说明等文件", []⟩
theorem rule_1760ab9b4aa8_70 (e : Evidence) :
    review check_1760ab9b4aa8_70 e = .unmet ↔ deficient check_1760ab9b4aa8_70 e :=
  gap_iff check_1760ab9b4aa8_70 e
example : tests check_1760ab9b4aa8_70 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第二十三条（节选）　向常务委员会提出的任免案，应当附有拟任免人员的基本情况和任免理由。
附件内容核对
-/
def check_ccd1be703674_23 : Rule := ⟨"向常务委员会提出的任免案，", .attach, none, "附有", "拟任免人员的基本情况和任免理由", []⟩
theorem rule_ccd1be703674_23 (e : Evidence) :
    review check_ccd1be703674_23 e = .unmet ↔ deficient check_ccd1be703674_23 e :=
  gap_iff check_ccd1be703674_23 e
example : tests check_ccd1be703674_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第二十五条（节选）　向常务委员会提出补选出缺的全国人民代表大会个别代表的候选人，有关单位应当提供候选人的情况。
文书及材料核对
-/
def check_ccd1be703674_25 : Rule := ⟨"向常务委员会提出补选出缺的全国人民代表大会个别代表的候选人，有关单位", .submit, none, "提供", "候选人的情况", []⟩
theorem rule_ccd1be703674_25 (e : Evidence) :
    review check_ccd1be703674_25 e = .unmet ↔ deficient check_ccd1be703674_25 e :=
  gap_iff check_ccd1be703674_25 e
example : tests check_ccd1be703674_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第四十三条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_ccd1be703674_43 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_ccd1be703674_43 (e : Evidence) :
    review check_ccd1be703674_43 e = .unmet ↔ deficient check_ccd1be703674_43 e :=
  gap_iff check_ccd1be703674_43 e
example : tests check_ccd1be703674_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第五十一条（节选）　常务委员会公布的地方性法规、决定和决议公告，应当载明制定机关、通过和施行的日期，
明示记载内容核对
-/
def check_ccd1be703674_51 : Rule := ⟨"常务委员会公布的地方性法规、决定和决议公告，", .record, none, "载明", "制定机关、通过和施行的日期", []⟩
theorem rule_ccd1be703674_51 (e : Evidence) :
    review check_ccd1be703674_51 e = .unmet ↔ deficient check_ccd1be703674_51 e :=
  gap_iff check_ccd1be703674_51 e
example : tests check_ccd1be703674_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第三十七条（节选）　省人民代表大会代表对有关机关、组织的答复不满意的，应当说明具体意见，
说明与告知内容核对
-/
def check_9e9f764b8b56_37 : Rule := ⟨"省人民代表大会代表对有关机关、组织的答复不满意的，", .explain, none, "说明", "具体意见", []⟩
theorem rule_9e9f764b8b56_37 (e : Evidence) :
    review check_9e9f764b8b56_37 e = .unmet ↔ deficient check_9e9f764b8b56_37 e :=
  gap_iff check_9e9f764b8b56_37 e
example : tests check_9e9f764b8b56_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四十九条（节选）　罢免案应当写明罢免的对象和理由，
明示记载内容核对
-/
def check_9e9f764b8b56_49 : Rule := ⟨"罢免案", .record, none, "写明", "罢免的对象和理由", []⟩
theorem rule_9e9f764b8b56_49 (e : Evidence) :
    review check_9e9f764b8b56_49 e = .unmet ↔ deficient check_9e9f764b8b56_49 e :=
  gap_iff check_9e9f764b8b56_49 e
example : tests check_9e9f764b8b56_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第五十五条（节选）　提出质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_9e9f764b8b56_55 : Rule := ⟨"提出质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_9e9f764b8b56_55 (e : Evidence) :
    review check_9e9f764b8b56_55 e = .unmet ↔ deficient check_9e9f764b8b56_55 e :=
  gap_iff check_9e9f764b8b56_55 e
example : tests check_9e9f764b8b56_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第三十五条（节选）　合作各方应当签订协议，
签署事项核对
-/
def check_f0cd6d75015f_35 : Rule := ⟨"合作各方", .sign, none, "签订", "协议", []⟩
theorem rule_f0cd6d75015f_35 (e : Evidence) :
    review check_f0cd6d75015f_35 e = .unmet ↔ deficient check_f0cd6d75015f_35 e :=
  gap_iff check_f0cd6d75015f_35 e
example : tests check_f0cd6d75015f_35 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第二十一条（节选）　具有种子生产经营许可证的种子经营者委托代销种子的，委托和被委托双方应当签订书面委托代销协议。
签署事项核对
-/
def check_8eec834cef52_21 : Rule := ⟨"具有种子生产经营许可证的种子经营者委托代销种子的，委托和被委托双方", .sign, none, "签订", "书面委托代销协议", []⟩
theorem rule_8eec834cef52_21 (e : Evidence) :
    review check_8eec834cef52_21 e = .unmet ↔ deficient check_8eec834cef52_21 e :=
  gap_iff check_8eec834cef52_21 e
example : tests check_8eec834cef52_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第六条（节选）　有农村扶贫开发任务的县级以上地方人民政府应当明确农村扶贫开发行政主管部门，
明确事项核对
-/
def check_e3cbfb10407a_6 : Rule := ⟨"有农村扶贫开发任务的县级以上地方人民政府", .specify, none, "明确", "农村扶贫开发行政主管部门", []⟩
theorem rule_e3cbfb10407a_6 (e : Evidence) :
    review check_e3cbfb10407a_6 e = .unmet ↔ deficient check_e3cbfb10407a_6 e :=
  gap_iff check_e3cbfb10407a_6 e
example : tests check_e3cbfb10407a_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第二十二条（节选）　纳入年度审计项目计划的政府投资建设项目应当明确审计项目、审计方式，
明确事项核对
-/
def check_cf9894ad5548_22 : Rule := ⟨"纳入年度审计项目计划的政府投资建设项目", .specify, none, "明确", "审计项目、审计方式", []⟩
theorem rule_cf9894ad5548_22 (e : Evidence) :
    review check_cf9894ad5548_22 e = .unmet ↔ deficient check_cf9894ad5548_22 e :=
  gap_iff check_cf9894ad5548_22 e
example : tests check_cf9894ad5548_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第十条（节选）　机关、群团组织、国有企业事业单位应当明确本单位档案分类方案、归档范围和档案保管期限，
明确事项核对
-/
def check_0228fd29d47e_10 : Rule := ⟨"机关、群团组织、国有企业事业单位", .specify, none, "明确", "本单位档案分类方案、归档范围和档案保管期限", []⟩
theorem rule_0228fd29d47e_10 (e : Evidence) :
    review check_0228fd29d47e_10 e = .unmet ↔ deficient check_0228fd29d47e_10 e :=
  gap_iff check_0228fd29d47e_10 e
example : tests check_0228fd29d47e_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第十六条（节选）　探矿权人完成勘查项目后，必须编写勘查报告，
文书及材料核对
-/
def check_0f49f4e0d995_16 : Rule := ⟨"探矿权人完成勘查项目后，", .submit, none, "编写", "勘查报告", []⟩
theorem rule_0f49f4e0d995_16 (e : Evidence) :
    review check_0f49f4e0d995_16 e = .unmet ↔ deficient check_0f49f4e0d995_16 e :=
  gap_iff check_0f49f4e0d995_16 e
example : tests check_0f49f4e0d995_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第三十九条（节选）　纳入补充清单的失信惩戒措施，应当明确惩戒对象、惩戒内容、实施主体等内容。
明确事项核对
-/
def check_cce8bf4aba01_39 : Rule := ⟨"纳入补充清单的失信惩戒措施，", .specify, none, "明确", "惩戒对象、惩戒内容、实施主体等内容", []⟩
theorem rule_cce8bf4aba01_39 (e : Evidence) :
    review check_cce8bf4aba01_39 e = .unmet ↔ deficient check_cce8bf4aba01_39 e :=
  gap_iff check_cce8bf4aba01_39 e
example : tests check_cce8bf4aba01_39 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第四十五条（节选）　对上岗实习的，应当签订实习协议，
签署事项核对
-/
def check_3198c03cb11b_45 : Rule := ⟨"对上岗实习的，", .sign, none, "签订", "实习协议", []⟩
theorem rule_3198c03cb11b_45 (e : Evidence) :
    review check_3198c03cb11b_45 e = .unmet ↔ deficient check_3198c03cb11b_45 e :=
  gap_iff check_3198c03cb11b_45 e
example : tests check_3198c03cb11b_45 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第十三条（节选）　审定合格的新蚕品种在生产推广过程中，如发现有不可克服的弱点，家蚕品种审定委员会应当提出终止推广的建议，
文书及材料核对
-/
def check_d25c6b33b03c_13 : Rule := ⟨"审定合格的新蚕品种在生产推广过程中，如发现有不可克服的弱点，家蚕品种审定委员会", .submit, none, "提出", "终止推广的建议", []⟩
theorem rule_d25c6b33b03c_13 (e : Evidence) :
    review check_d25c6b33b03c_13 e = .unmet ↔ deficient check_d25c6b33b03c_13 e :=
  gap_iff check_d25c6b33b03c_13 e
example : tests check_d25c6b33b03c_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第二十六条（节选）　房产交易必须标注实际建筑面积和使用面积，
明示记载内容核对
-/
def check_1cb93e0d50bb_26 : Rule := ⟨"房产交易", .record, none, "标注", "实际建筑面积和使用面积", []⟩
theorem rule_1cb93e0d50bb_26 (e : Evidence) :
    review check_1cb93e0d50bb_26 e = .unmet ↔ deficient check_1cb93e0d50bb_26 e :=
  gap_iff check_1cb93e0d50bb_26 e
example : tests check_1cb93e0d50bb_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第十条（节选）　县级以上地方人民政府及其住房和城乡建设、国土资源、卫生、教育、民政、交通运输、通信、水利、农业等部门编制相关规划，应当包含地震灾害防御内容、体现防震减灾要求。
明确事项核对
-/
def check_e6dde9287e30_10 : Rule := ⟨"县级以上地方人民政府及其住房和城乡建设、国土资源、卫生、教育、民政、交通运输、通信、水利、农业等部门编制相关规划，", .specify, none, "包含", "地震灾害防御内容、体现防震减灾要求", []⟩
theorem rule_e6dde9287e30_10 (e : Evidence) :
    review check_e6dde9287e30_10 e = .unmet ↔ deficient check_e6dde9287e30_10 e :=
  gap_iff check_e6dde9287e30_10 e
example : tests check_e6dde9287e30_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第四十四条（节选）　高速公路入口加速车道后的适当位置应当标明允许通行的车型及最高、最低行驶速度，
明示记载内容核对
-/
def check_e5669cdbddaf_44 : Rule := ⟨"高速公路入口加速车道后的适当位置", .record, none, "标明", "允许通行的车型及最高", ["最低行驶速度"]⟩
theorem rule_e5669cdbddaf_44 (e : Evidence) :
    review check_e5669cdbddaf_44 e = .unmet ↔ deficient check_e5669cdbddaf_44 e :=
  gap_iff check_e5669cdbddaf_44 e
example : tests check_e5669cdbddaf_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
