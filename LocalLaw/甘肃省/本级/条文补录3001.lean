import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第二十四条（节选）　管理专利工作的部门调解专利纠纷，达成协议的，应当制作调解书，
文书及材料核对
-/
def check_a8fc664d59d5_24 : Rule := ⟨"管理专利工作的部门调解专利纠纷，达成协议的，", .submit, none, "制作", "调解书", []⟩
theorem rule_a8fc664d59d5_24 (e : Evidence) :
    review check_a8fc664d59d5_24 e = .unmet ↔ deficient check_a8fc664d59d5_24 e :=
  gap_iff check_a8fc664d59d5_24 e
example : tests check_a8fc664d59d5_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第二十三条（节选）　对列入常务委员会会议议程的议案，提议案的机关、有关专门委员会和常务委员会工作机构应当提供相关资料。
文书及材料核对
-/
def check_98e040e8498d_23 : Rule := ⟨"对列入常务委员会会议议程的议案，提议案的机关、有关专门委员会和常务委员会工作机构", .submit, none, "提供", "相关资料", []⟩
theorem rule_98e040e8498d_23 (e : Evidence) :
    review check_98e040e8498d_23 e = .unmet ↔ deficient check_98e040e8498d_23 e :=
  gap_iff check_98e040e8498d_23 e
example : tests check_98e040e8498d_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第四十二条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_98e040e8498d_42 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_98e040e8498d_42 (e : Evidence) :
    review check_98e040e8498d_42 e = .unmet ↔ deficient check_98e040e8498d_42 e :=
  gap_iff check_98e040e8498d_42 e
example : tests check_98e040e8498d_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四十三条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_12b985e4e692_43 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_12b985e4e692_43 (e : Evidence) :
    review check_12b985e4e692_43 e = .unmet ↔ deficient check_12b985e4e692_43 e :=
  gap_iff check_12b985e4e692_43 e
example : tests check_12b985e4e692_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四十九条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_12b985e4e692_49 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_12b985e4e692_49 (e : Evidence) :
    review check_12b985e4e692_49 e = .unmet ↔ deficient check_12b985e4e692_49 e :=
  gap_iff check_12b985e4e692_49 e
example : tests check_12b985e4e692_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第二十一条（节选）　标示牌应当标明该项工程的作业内容，
明示记载内容核对
-/
def check_85b302223cfa_21 : Rule := ⟨"标示牌", .record, none, "标明", "该项工程的作业内容", []⟩
theorem rule_85b302223cfa_21 (e : Evidence) :
    review check_85b302223cfa_21 e = .unmet ↔ deficient check_85b302223cfa_21 e :=
  gap_iff check_85b302223cfa_21 e
example : tests check_85b302223cfa_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第十四条（节选）　罢免案应当写明罢免的理由，
明示记载内容核对
-/
def check_261e897a005c_14 : Rule := ⟨"罢免案", .record, none, "写明", "罢免的理由", []⟩
theorem rule_261e897a005c_14 (e : Evidence) :
    review check_261e897a005c_14 e = .unmet ↔ deficient check_261e897a005c_14 e :=
  gap_iff check_261e897a005c_14 e
example : tests check_261e897a005c_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六十五条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_e774851a4655_65 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_e774851a4655_65 (e : Evidence) :
    review check_e774851a4655_65 e = .unmet ↔ deficient check_e774851a4655_65 e :=
  gap_iff check_e774851a4655_65 e
example : tests check_e774851a4655_65 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第十条（节选）　湿地名录应当包括湿地的名称、类型、面积、四至范围、管护单位、主管部门等信息。
明确事项核对
-/
def check_33c0bf768101_10 : Rule := ⟨"湿地名录", .specify, none, "包括", "湿地的名称、类型、面积、四至范围、管护单位、主管部门等信息", []⟩
theorem rule_33c0bf768101_10 (e : Evidence) :
    review check_33c0bf768101_10 e = .unmet ↔ deficient check_33c0bf768101_10 e :=
  gap_iff check_33c0bf768101_10 e
example : tests check_33c0bf768101_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第二十二条（节选）　广告主、广告经营者、广告发布者、广告代言人等广告参与者从事广告活动，应当依法订立书面合同，
签署事项核对
-/
def check_78669e779933_22 : Rule := ⟨"广告主、广告经营者、广告发布者、广告代言人等广告参与者从事广告活动，", .sign, some "依法", "订立", "书面合同", []⟩
theorem rule_78669e779933_22 (e : Evidence) :
    review check_78669e779933_22 e = .unmet ↔ deficient check_78669e779933_22 e :=
  gap_iff check_78669e779933_22 e
example : tests check_78669e779933_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第十二条（节选）　县级以上人民政府编制国民经济和社会发展规划及年度计划，县级以上人民政府有关部门编制环境保护、科学技术等规划，应当包括发展循环经济的内容。
明确事项核对
-/
def check_4a43c0af6082_12 : Rule := ⟨"县级以上人民政府编制国民经济和社会发展规划及年度计划，县级以上人民政府有关部门编制环境保护、科学技术等规划，", .specify, none, "包括", "发展循环经济的内容", []⟩
theorem rule_4a43c0af6082_12 (e : Evidence) :
    review check_4a43c0af6082_12 e = .unmet ↔ deficient check_4a43c0af6082_12 e :=
  gap_iff check_4a43c0af6082_12 e
example : tests check_4a43c0af6082_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第十三条（节选）　因重大活动、突发事件等设立的临时机构应当明确专人负责收集、整理、保管和移交本机构的档案，
明确事项核对
-/
def check_bc9a48e43f00_13 : Rule := ⟨"因重大活动、突发事件等设立的临时机构", .specify, none, "明确", "专人负责收集、整理、保管和移交本机构的档案", []⟩
theorem rule_bc9a48e43f00_13 (e : Evidence) :
    review check_bc9a48e43f00_13 e = .unmet ↔ deficient check_bc9a48e43f00_13 e :=
  gap_iff check_bc9a48e43f00_13 e
example : tests check_bc9a48e43f00_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第十三条（节选）　水土保持规划应当包括水土流失状况及评价、类型区划分、防治目标、任务和措施、投资和效益分析等内容。
明确事项核对
-/
def check_bf5fd5d5fa35_13 : Rule := ⟨"水土保持规划", .specify, none, "包括", "水土流失状况及评价、类型区划分、防治目标、任务和措施、投资和效益分析等内容", []⟩
theorem rule_bf5fd5d5fa35_13 (e : Evidence) :
    review check_bf5fd5d5fa35_13 e = .unmet ↔ deficient check_bf5fd5d5fa35_13 e :=
  gap_iff check_bf5fd5d5fa35_13 e
example : tests check_bf5fd5d5fa35_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第二十五条（节选）　租用他人柜台、场地从事经营活动的经营者，应当标明其真实名称和标记。
明示记载内容核对
-/
def check_f0d85173c229_25 : Rule := ⟨"租用他人柜台、场地从事经营活动的经营者，", .record, none, "标明", "其真实名称和标记", []⟩
theorem rule_f0d85173c229_25 (e : Evidence) :
    review check_f0d85173c229_25 e = .unmet ↔ deficient check_f0d85173c229_25 e :=
  gap_iff check_f0d85173c229_25 e
example : tests check_f0d85173c229_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第十四条（节选）　控制性水工程管理单位、重要取用水户应当明确调度实施责任人，
明确事项核对
-/
def check_ae6cbba6408a_14 : Rule := ⟨"控制性水工程管理单位、重要取用水户", .specify, none, "明确", "调度实施责任人", []⟩
theorem rule_ae6cbba6408a_14 (e : Evidence) :
    review check_ae6cbba6408a_14 e = .unmet ↔ deficient check_ae6cbba6408a_14 e :=
  gap_iff check_ae6cbba6408a_14 e
example : tests check_ae6cbba6408a_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第十二条（节选）　防震减灾规划应当明确地震监测预报预警、震害防御、应急救援、科技创新、保障措施等方面的重点项目。
明确事项核对
-/
def check_6f8d478bc6cb_12 : Rule := ⟨"防震减灾规划", .specify, none, "明确", "地震监测预报预警、震害防御、应急救援、科技创新、保障措施等方面的重点项目", []⟩
theorem rule_6f8d478bc6cb_12 (e : Evidence) :
    review check_6f8d478bc6cb_12 e = .unmet ↔ deficient check_6f8d478bc6cb_12 e :=
  gap_iff check_6f8d478bc6cb_12 e
example : tests check_6f8d478bc6cb_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第二十三条（节选）　预算调整方案应当说明预算调整的理由、项目和数额。
说明与告知内容核对
-/
def check_82d8b8c1f167_23 : Rule := ⟨"预算调整方案", .explain, none, "说明", "预算调整的理由、项目和数额", []⟩
theorem rule_82d8b8c1f167_23 (e : Evidence) :
    review check_82d8b8c1f167_23 e = .unmet ↔ deficient check_82d8b8c1f167_23 e :=
  gap_iff check_82d8b8c1f167_23 e
example : tests check_82d8b8c1f167_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第二十二条（节选）　食品小作坊向食品经营者销售其生产加工的包装食品，应当提供登记证和食品检验合格证明文件。
文书及材料核对
-/
def check_7331dedaea1a_22 : Rule := ⟨"食品小作坊向食品经营者销售其生产加工的包装食品，", .submit, none, "提供", "登记证和食品检验合格证明文件", []⟩
theorem rule_7331dedaea1a_22 (e : Evidence) :
    review check_7331dedaea1a_22 e = .unmet ↔ deficient check_7331dedaea1a_22 e :=
  gap_iff check_7331dedaea1a_22 e
example : tests check_7331dedaea1a_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第十条（节选）　高标准农田建设规划应当明确高标准农田建设的区域布局、任务目标、建设质量等内容。
明确事项核对
-/
def check_49d6357abb60_10 : Rule := ⟨"高标准农田建设规划", .specify, none, "明确", "高标准农田建设的区域布局、任务目标、建设质量等内容", []⟩
theorem rule_49d6357abb60_10 (e : Evidence) :
    review check_49d6357abb60_10 e = .unmet ↔ deficient check_49d6357abb60_10 e :=
  gap_iff check_49d6357abb60_10 e
example : tests check_49d6357abb60_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
