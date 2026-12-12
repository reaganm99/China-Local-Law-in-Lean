import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第八条（节选）　代表建议、批评和意见需由两个以上单位共同办理的，交办时应当明确主办单位和会办单位。
明确事项核对
-/
def check_78973d791531_8 : Rule := ⟨"代表建议、批评和意见需由两个以上单位共同办理的，交办时", .specify, none, "明确", "主办单位和会办单位", []⟩
theorem rule_78973d791531_8 (e : Evidence) :
    review check_78973d791531_8 e = .unmet ↔ deficient check_78973d791531_8 e :=
  gap_iff check_78973d791531_8 e
example : tests check_78973d791531_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第二十条（节选）　主席团、常务委员会、各专门委员会、省人民政府依法提出的议案，应当写明案由、案据和方案。
明示记载内容核对
-/
def check_af71b7de1f3a_20 : Rule := ⟨"主席团、常务委员会、各专门委员会、省人民政府依法提出的议案，", .record, none, "写明", "案由、案据和方案", []⟩
theorem rule_af71b7de1f3a_20 (e : Evidence) :
    review check_af71b7de1f3a_20 e = .unmet ↔ deficient check_af71b7de1f3a_20 e :=
  gap_iff check_af71b7de1f3a_20 e
example : tests check_af71b7de1f3a_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第四十八条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_af71b7de1f3a_48 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_af71b7de1f3a_48 (e : Evidence) :
    review check_af71b7de1f3a_48 e = .unmet ↔ deficient check_af71b7de1f3a_48 e :=
  gap_iff check_af71b7de1f3a_48 e
example : tests check_af71b7de1f3a_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三十三条（节选）　工资集体协议文本应当包括协商主体、协商内容、协议有效期限、变更条件、违约责任等事项，
明确事项核对
-/
def check_89b834292f78_33 : Rule := ⟨"工资集体协议文本", .specify, none, "包括", "协商主体、协商内容、协议有效期限、变更条件、违约责任等事项", []⟩
theorem rule_89b834292f78_33 (e : Evidence) :
    review check_89b834292f78_33 e = .unmet ↔ deficient check_89b834292f78_33 e :=
  gap_iff check_89b834292f78_33 e
example : tests check_89b834292f78_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第三十七条（节选）　执法检查应当明确检查重点，
明确事项核对
-/
def check_937e2cef25da_37 : Rule := ⟨"执法检查", .specify, none, "明确", "检查重点", []⟩
theorem rule_937e2cef25da_37 (e : Evidence) :
    review check_937e2cef25da_37 e = .unmet ↔ deficient check_937e2cef25da_37 e :=
  gap_iff check_937e2cef25da_37 e
example : tests check_937e2cef25da_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第四十九条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_937e2cef25da_49 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_937e2cef25da_49 (e : Evidence) :
    review check_937e2cef25da_49 e = .unmet ↔ deficient check_937e2cef25da_49 e :=
  gap_iff check_937e2cef25da_49 e
example : tests check_937e2cef25da_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第十七条（节选）　土地利用年度计划应当明确本行政区域计划年度内新增建设用地计划指标、土地开发整理计划指标和耕地保有量计划指标。
明确事项核对
-/
def check_7d17c1adf523_17 : Rule := ⟨"土地利用年度计划", .specify, none, "明确", "本行政区域计划年度内新增建设用地计划指标、土地开发整理计划指标和耕地保有量计划指标", []⟩
theorem rule_7d17c1adf523_17 (e : Evidence) :
    review check_7d17c1adf523_17 e = .unmet ↔ deficient check_7d17c1adf523_17 e :=
  gap_iff check_7d17c1adf523_17 e
example : tests check_7d17c1adf523_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第四十二条（节选）　报请批准地方性法规和自治条例、单行条例，报请批准机关应当提交报请批准的书面报告、法规文本及其说明和有关参阅资料。
文书及材料核对
-/
def check_fc8a9b27dd84_42 : Rule := ⟨"报请批准地方性法规和自治条例、单行条例，报请批准机关", .submit, none, "提交", "报请批准的书面报告、法规文本及其说明和有关参阅资料", []⟩
theorem rule_fc8a9b27dd84_42 (e : Evidence) :
    review check_fc8a9b27dd84_42 e = .unmet ↔ deficient check_fc8a9b27dd84_42 e :=
  gap_iff check_fc8a9b27dd84_42 e
example : tests check_fc8a9b27dd84_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第五十二条（节选）　向省人民代表大会及其常务委员会提出地方性法规案，应当包括法规草案及其说明。
明确事项核对
-/
def check_fc8a9b27dd84_52 : Rule := ⟨"向省人民代表大会及其常务委员会提出地方性法规案，", .specify, none, "包括", "法规草案及其说明", []⟩
theorem rule_fc8a9b27dd84_52 (e : Evidence) :
    review check_fc8a9b27dd84_52 e = .unmet ↔ deficient check_fc8a9b27dd84_52 e :=
  gap_iff check_fc8a9b27dd84_52 e
example : tests check_fc8a9b27dd84_52 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第六条（节选）　农村签订农业承包合同应当包括基本农田保护责任的内容。
明确事项核对
-/
def check_4dcc74973216_6 : Rule := ⟨"农村签订农业承包合同", .specify, none, "包括", "基本农田保护责任的内容", []⟩
theorem rule_4dcc74973216_6 (e : Evidence) :
    review check_4dcc74973216_6 e = .unmet ↔ deficient check_4dcc74973216_6 e :=
  gap_iff check_4dcc74973216_6 e
example : tests check_4dcc74973216_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第三十九条（节选）　对因大中型水库建设和运行形成的山体滑坡、河堤塌岸和泥沙淤积等，项目法人应当作出规划，
文书及材料核对
-/
def check_154248f7cd84_39 : Rule := ⟨"对因大中型水库建设和运行形成的山体滑坡、河堤塌岸和泥沙淤积等，项目法人", .submit, none, "作出", "规划", []⟩
theorem rule_154248f7cd84_39 (e : Evidence) :
    review check_154248f7cd84_39 e = .unmet ↔ deficient check_154248f7cd84_39 e :=
  gap_iff check_154248f7cd84_39 e
example : tests check_154248f7cd84_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第六条（节选）　乡镇人民政府和街道办事处，以及开发区、工业园区、港区、风景区等各类园区应当明确负责安全生产监督管理的有关工作机构、人员及其职责，
明确事项核对
-/
def check_a33ab50857a3_6 : Rule := ⟨"乡镇人民政府和街道办事处，以及开发区、工业园区、港区、风景区等各类园区", .specify, none, "明确", "负责安全生产监督管理的有关工作机构、人员及其职责", []⟩
theorem rule_a33ab50857a3_6 (e : Evidence) :
    review check_a33ab50857a3_6 e = .unmet ↔ deficient check_a33ab50857a3_6 e :=
  gap_iff check_a33ab50857a3_6 e
example : tests check_a33ab50857a3_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第十七条（节选）　合同应当包括约定的标的、酬金、履行期限、履行方式、分成比例、违约责任和风险分担责任等内容。
明确事项核对
-/
def check_0850954ee4bd_17 : Rule := ⟨"合同", .specify, none, "包括", "约定的标的、酬金、履行期限、履行方式、分成比例、违约责任和风险分担责任等内容", []⟩
theorem rule_0850954ee4bd_17 (e : Evidence) :
    review check_0850954ee4bd_17 e = .unmet ↔ deficient check_0850954ee4bd_17 e :=
  gap_iff check_0850954ee4bd_17 e
example : tests check_0850954ee4bd_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第十八条（节选）　城市规划和县城规划应当包括地下空间的开发战略、规划目标、重点地区建设范围、平面布局等内容。
明确事项核对
-/
def check_b1c5fb2e22f5_18 : Rule := ⟨"城市规划和县城规划", .specify, none, "包括", "地下空间的开发战略、规划目标、重点地区建设范围、平面布局等内容", []⟩
theorem rule_b1c5fb2e22f5_18 (e : Evidence) :
    review check_b1c5fb2e22f5_18 e = .unmet ↔ deficient check_b1c5fb2e22f5_18 e :=
  gap_iff check_b1c5fb2e22f5_18 e
example : tests check_b1c5fb2e22f5_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第三十七条（节选）　同一建设期的建设内容应当包括相应的配套设施和绿地。
明确事项核对
-/
def check_b1c5fb2e22f5_37 : Rule := ⟨"同一建设期的建设内容", .specify, none, "包括", "相应的配套设施和绿地", []⟩
theorem rule_b1c5fb2e22f5_37 (e : Evidence) :
    review check_b1c5fb2e22f5_37 e = .unmet ↔ deficient check_b1c5fb2e22f5_37 e :=
  gap_iff check_b1c5fb2e22f5_37 e
example : tests check_b1c5fb2e22f5_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第五条（节选）　司法所应当明确工作人员负责本辖区的法治宣传教育工作。
明确事项核对
-/
def check_2eaf0377d442_5 : Rule := ⟨"司法所", .specify, none, "明确", "工作人员负责本辖区的法治宣传教育工作", []⟩
theorem rule_2eaf0377d442_5 (e : Evidence) :
    review check_2eaf0377d442_5 e = .unmet ↔ deficient check_2eaf0377d442_5 e :=
  gap_iff check_2eaf0377d442_5 e
example : tests check_2eaf0377d442_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第十二条（节选）　防洪工程设施应当明确管理单位，
明确事项核对
-/
def check_ec2268f15ef2_12 : Rule := ⟨"防洪工程设施", .specify, none, "明确", "管理单位", []⟩
theorem rule_ec2268f15ef2_12 (e : Evidence) :
    review check_ec2268f15ef2_12 e = .unmet ↔ deficient check_ec2268f15ef2_12 e :=
  gap_iff check_ec2268f15ef2_12 e
example : tests check_ec2268f15ef2_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第二十三条（节选）　具有分包资格的承包单位将其承包工程部分业务分包给其他单位，应当签订分包合同。
签署事项核对
-/
def check_67368b9b6757_23 : Rule := ⟨"具有分包资格的承包单位将其承包工程部分业务分包给其他单位，", .sign, none, "签订", "分包合同", []⟩
theorem rule_67368b9b6757_23 (e : Evidence) :
    review check_67368b9b6757_23 e = .unmet ↔ deficient check_67368b9b6757_23 e :=
  gap_iff check_67368b9b6757_23 e
example : tests check_67368b9b6757_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第二十条（节选）　生产企业申请新型墙体材料产品认定，应当提供经法定质量检验机构检验合格的产品质量检验报告、环境保护合格证明、生产规模等资料。
文书及材料核对
-/
def check_3c67da2c6372_20 : Rule := ⟨"生产企业申请新型墙体材料产品认定，", .submit, none, "提供", "经法定质量检验机构检验合格的产品质量检验报告、环境保护合格证明、生产规模等资料", []⟩
theorem rule_3c67da2c6372_20 (e : Evidence) :
    review check_3c67da2c6372_20 e = .unmet ↔ deficient check_3c67da2c6372_20 e :=
  gap_iff check_3c67da2c6372_20 e
example : tests check_3c67da2c6372_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第十二条（节选）　实行承包经营和联合经营的水面，有关各方应当签订合同或协议，
签署事项核对
-/
def check_120c656d809b_12 : Rule := ⟨"实行承包经营和联合经营的水面，有关各方", .sign, none, "签订", "合同或协议", []⟩
theorem rule_120c656d809b_12 (e : Evidence) :
    review check_120c656d809b_12 e = .unmet ↔ deficient check_120c656d809b_12 e :=
  gap_iff check_120c656d809b_12 e
example : tests check_120c656d809b_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第十四条（节选）　探矿权人完成勘查项目后，必须编写勘查报告，
文书及材料核对
-/
def check_f909db27834b_14 : Rule := ⟨"探矿权人完成勘查项目后，", .submit, none, "编写", "勘查报告", []⟩
theorem rule_f909db27834b_14 (e : Evidence) :
    review check_f909db27834b_14 e = .unmet ↔ deficient check_f909db27834b_14 e :=
  gap_iff check_f909db27834b_14 e
example : tests check_f909db27834b_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第三十七条（节选）　省和设区的市、自治州人民政府应当明确本行政区域管理公共数据的责任部门。
明确事项核对
-/
def check_b68416f482f4_37 : Rule := ⟨"省和设区的市、自治州人民政府", .specify, none, "明确", "本行政区域管理公共数据的责任部门", []⟩
theorem rule_b68416f482f4_37 (e : Evidence) :
    review check_b68416f482f4_37 e = .unmet ↔ deficient check_b68416f482f4_37 e :=
  gap_iff check_b68416f482f4_37 e
example : tests check_b68416f482f4_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第十六条（节选）　铁路运输企业应当公布办理相关手续的渠道和流程，
公示材料内容核对
-/
def check_ae299a7a036a_16 : Rule := ⟨"铁路运输企业", .publish, none, "公布", "办理相关手续的渠道和流程", []⟩
theorem rule_ae299a7a036a_16 (e : Evidence) :
    review check_ae299a7a036a_16 e = .unmet ↔ deficient check_ae299a7a036a_16 e :=
  gap_iff check_ae299a7a036a_16 e
example : tests check_ae299a7a036a_16 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二十七条（节选）　在自创区内依法开展规划环境影响评价，应当明确空间管控、总量管控等要求；
明确事项核对
-/
def check_92f6502760a3_27 : Rule := ⟨"在自创区内依法开展规划环境影响评价，", .specify, none, "明确", "空间管控、总量管控等要求", []⟩
theorem rule_92f6502760a3_27 (e : Evidence) :
    review check_92f6502760a3_27 e = .unmet ↔ deficient check_92f6502760a3_27 e :=
  gap_iff check_92f6502760a3_27 e
example : tests check_92f6502760a3_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第二十二条（节选）　预算调整方案应当说明调整预算的原因、依据、项目、数额以及与调整有关的事项。
说明与告知内容核对
-/
def check_7f6c61f49d03_22 : Rule := ⟨"预算调整方案", .explain, none, "说明", "调整预算的原因、依据、项目、数额以及与调整有关的事项", []⟩
theorem rule_7f6c61f49d03_22 (e : Evidence) :
    review check_7f6c61f49d03_22 e = .unmet ↔ deficient check_7f6c61f49d03_22 e :=
  gap_iff check_7f6c61f49d03_22 e
example : tests check_7f6c61f49d03_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第十四条（节选）　小作坊生产加工的预包装食品的标签，应当标明食品名称、配料表、净含量和规格，
明示记载内容核对
-/
def check_8f5076f2d086_14 : Rule := ⟨"小作坊生产加工的预包装食品的标签，", .record, none, "标明", "食品名称", ["配料表", "净含量和规格"]⟩
theorem rule_8f5076f2d086_14 (e : Evidence) :
    review check_8f5076f2d086_14 e = .unmet ↔ deficient check_8f5076f2d086_14 e :=
  gap_iff check_8f5076f2d086_14 e
example : tests check_8f5076f2d086_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第二十四条（节选）　高速公路经营者委托地方人民政府管理和养护的，应当签订管理和养护协议，
签署事项核对
-/
def check_d85874de50f2_24 : Rule := ⟨"高速公路经营者委托地方人民政府管理和养护的，", .sign, none, "签订", "管理和养护协议", []⟩
theorem rule_d85874de50f2_24 (e : Evidence) :
    review check_d85874de50f2_24 e = .unmet ↔ deficient check_d85874de50f2_24 e :=
  gap_iff check_d85874de50f2_24 e
example : tests check_d85874de50f2_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
