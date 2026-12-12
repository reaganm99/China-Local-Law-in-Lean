import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第十九条（节选）　向常务委员会提出议案，应当同时报送议案文本和说明。
文书及材料核对
-/
def check_fa0928595963_19 : Rule := ⟨"向常务委员会提出议案，", .submit, some "同时", "报送", "议案文本和说明", []⟩
theorem rule_fa0928595963_19 (e : Evidence) :
    review check_fa0928595963_19 e = .unmet ↔ deficient check_fa0928595963_19 e :=
  gap_iff check_fa0928595963_19 e
example : tests check_fa0928595963_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第三十一条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_fa0928595963_31 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_fa0928595963_31 (e : Evidence) :
    review check_fa0928595963_31 e = .unmet ↔ deficient check_fa0928595963_31 e :=
  gap_iff check_fa0928595963_31 e
example : tests check_fa0928595963_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第四十五条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_e0f536742ce6_45 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_e0f536742ce6_45 (e : Evidence) :
    review check_e0f536742ce6_45 e = .unmet ↔ deficient check_e0f536742ce6_45 e :=
  gap_iff check_e0f536742ce6_45 e
example : tests check_e0f536742ce6_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第四十八条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_e0f536742ce6_48 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_e0f536742ce6_48 (e : Evidence) :
    review check_e0f536742ce6_48 e = .unmet ↔ deficient check_e0f536742ce6_48 e :=
  gap_iff check_e0f536742ce6_48 e
example : tests check_e0f536742ce6_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第十八条（节选）　通过加盟等形式从事商业特许经营的经营者，应当标明特许人和被特许人的真实名称和标记。
明示记载内容核对
-/
def check_eb986fca3ed3_18 : Rule := ⟨"通过加盟等形式从事商业特许经营的经营者，", .record, none, "标明", "特许人和被特许人的真实名称和标记", []⟩
theorem rule_eb986fca3ed3_18 (e : Evidence) :
    review check_eb986fca3ed3_18 e = .unmet ↔ deficient check_eb986fca3ed3_18 e :=
  gap_iff check_eb986fca3ed3_18 e
example : tests check_eb986fca3ed3_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第十四条（节选）　承包经营草原，发包方和承包方应当签定书面合同。
签署事项核对
-/
def check_8d22e6f31869_14 : Rule := ⟨"承包经营草原，发包方和承包方", .sign, none, "签定", "书面合同", []⟩
theorem rule_8d22e6f31869_14 (e : Evidence) :
    review check_8d22e6f31869_14 e = .unmet ↔ deficient check_8d22e6f31869_14 e :=
  gap_iff check_8d22e6f31869_14 e
example : tests check_8d22e6f31869_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第三十条（节选）　达成一致意见的，应当签订借用草原合同，
签署事项核对
-/
def check_8d22e6f31869_30 : Rule := ⟨"达成一致意见的，", .sign, none, "签订", "借用草原合同", []⟩
theorem rule_8d22e6f31869_30 (e : Evidence) :
    review check_8d22e6f31869_30 e = .unmet ↔ deficient check_8d22e6f31869_30 e :=
  gap_iff check_8d22e6f31869_30 e
example : tests check_8d22e6f31869_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第二十六条（节选）　县级以上人民政府野生动物行政主管部门或其授权单位决定的行政处罚必须出具处罚决定书。
文书及材料核对
-/
def check_87584af74f84_26 : Rule := ⟨"县级以上人民政府野生动物行政主管部门或其授权单位决定的行政处罚", .submit, none, "出具", "处罚决定书", []⟩
theorem rule_87584af74f84_26 (e : Evidence) :
    review check_87584af74f84_26 e = .unmet ↔ deficient check_87584af74f84_26 e :=
  gap_iff check_87584af74f84_26 e
example : tests check_87584af74f84_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第六条（节选）　申请书中应当载明集会、游行、示威的目的、方式、标语、口号、人数、车辆、使用音响设备的种类与数量、起止时间、地点（包括集合地和解散地）、路线和维持秩序人的数量及负责人的姓名、职业、单位、住址。
明示记载内容核对
-/
def check_c081b77cdcfa_6 : Rule := ⟨"申请书中", .record, none, "载明", "集会、游行、示威的目的、方式、标语、口号、人数、车辆、使用音响设备的种类与数量、起止时间、地点（包括集合地和解散地）、路线和维持秩序人的数量及负责人的姓名、职业、单位、住址", []⟩
theorem rule_c081b77cdcfa_6 (e : Evidence) :
    review check_c081b77cdcfa_6 e = .unmet ↔ deficient check_c081b77cdcfa_6 e :=
  gap_iff check_c081b77cdcfa_6 e
example : tests check_c081b77cdcfa_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第十九条（节选）　建设单位与承包单位应当签订书面合同，
签署事项核对
-/
def check_06ac4c5cfcec_19 : Rule := ⟨"建设单位与承包单位", .sign, none, "签订", "书面合同", []⟩
theorem rule_06ac4c5cfcec_19 (e : Evidence) :
    review check_06ac4c5cfcec_19 e = .unmet ↔ deficient check_06ac4c5cfcec_19 e :=
  gap_iff check_06ac4c5cfcec_19 e
example : tests check_06ac4c5cfcec_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第二十八条（节选）　歌舞娱乐场所、互联网上网服务营业场所应当明确告知消费者营业时间，
说明与告知内容核对
-/
def check_b62d991f8e76_28 : Rule := ⟨"歌舞娱乐场所、互联网上网服务营业场所", .explain, some "明确", "告知", "消费者营业时间", []⟩
theorem rule_b62d991f8e76_28 (e : Evidence) :
    review check_b62d991f8e76_28 e = .unmet ↔ deficient check_b62d991f8e76_28 e :=
  gap_iff check_b62d991f8e76_28 e
example : tests check_b62d991f8e76_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第六十四条（节选）　旅游景区(点)、旅游饭店(宾馆)、旅游车(船)、旅游购物等旅游场所应当标示投诉电话，
明示记载内容核对
-/
def check_88912db05c36_64 : Rule := ⟨"旅游景区(点)、旅游饭店(宾馆)、旅游车(船)、旅游购物等旅游场所", .record, none, "标示", "投诉电话", []⟩
theorem rule_88912db05c36_64 (e : Evidence) :
    review check_88912db05c36_64 e = .unmet ↔ deficient check_88912db05c36_64 e :=
  gap_iff check_88912db05c36_64 e
example : tests check_88912db05c36_64 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第二十四条（节选）　机关、团体、企业事业单位应当明确负责流动人口管理和房屋租赁登记管理工作的部门和人员；
明确事项核对
-/
def check_485bb695aa8b_24 : Rule := ⟨"机关、团体、企业事业单位", .specify, none, "明确", "负责流动人口管理和房屋租赁登记管理工作的部门和人员", []⟩
theorem rule_485bb695aa8b_24 (e : Evidence) :
    review check_485bb695aa8b_24 e = .unmet ↔ deficient check_485bb695aa8b_24 e :=
  gap_iff check_485bb695aa8b_24 e
example : tests check_485bb695aa8b_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第五十七条（节选）　自治区人民代表大会常务委员会对报请批准的设区的市的地方性法规进行审查时，发现其同自治区人民政府的规章相抵触的，应当作出处理决定。
文书及材料核对
-/
def check_53969ad9ee78_57 : Rule := ⟨"自治区人民代表大会常务委员会对报请批准的设区的市的地方性法规进行审查时，发现其同自治区人民政府的规章相抵触的，", .submit, none, "作出", "处理决定", []⟩
theorem rule_53969ad9ee78_57 (e : Evidence) :
    review check_53969ad9ee78_57 e = .unmet ↔ deficient check_53969ad9ee78_57 e :=
  gap_iff check_53969ad9ee78_57 e
example : tests check_53969ad9ee78_57 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第三十九条（节选）　县级以上人民代表大会常务委员会听取和审议本级人民政府关于决算草案及其报告时，本级人民代表大会财政经济委员会应当提出关于决算草案的审查结果报告，
文书及材料核对
-/
def check_fff913ea8e78_39 : Rule := ⟨"县级以上人民代表大会常务委员会听取和审议本级人民政府关于决算草案及其报告时，本级人民代表大会财政经济委员会", .submit, none, "提出", "关于决算草案的审查结果报告", []⟩
theorem rule_fff913ea8e78_39 (e : Evidence) :
    review check_fff913ea8e78_39 e = .unmet ↔ deficient check_fff913ea8e78_39 e :=
  gap_iff check_fff913ea8e78_39 e
example : tests check_fff913ea8e78_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
