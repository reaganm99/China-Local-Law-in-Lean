import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第二十三条（节选）　机器设备、仪器仪表、高档耐用消费品等结构复杂的产品，应当附有安装、使用、维修和保养等内容的说明书。
附件内容核对
-/
def check_c211ec5f449d_23 : Rule := ⟨"机器设备、仪器仪表、高档耐用消费品等结构复杂的产品，", .attach, none, "附有", "安装、使用、维修和保养等内容的说明书", []⟩
theorem rule_c211ec5f449d_23 (e : Evidence) :
    review check_c211ec5f449d_23 e = .unmet ↔ deficient check_c211ec5f449d_23 e :=
  gap_iff check_c211ec5f449d_23 e
example : tests check_c211ec5f449d_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第三十二条（节选）　评估报告应当包括主要指标完成、重点任务落实、重大工程和重大项目实施等情况，
明确事项核对
-/
def check_f20523b276f8_32 : Rule := ⟨"评估报告", .specify, none, "包括", "主要指标完成、重点任务落实、重大工程和重大项目实施等情况", []⟩
theorem rule_f20523b276f8_32 (e : Evidence) :
    review check_f20523b276f8_32 e = .unmet ↔ deficient check_f20523b276f8_32 e :=
  gap_iff check_f20523b276f8_32 e
example : tests check_f20523b276f8_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第七条（节选）　负有安全生产监督管理职责的有关部门应当明确机构和专门人员，
明确事项核对
-/
def check_3f1138a69e6d_7 : Rule := ⟨"负有安全生产监督管理职责的有关部门", .specify, none, "明确", "机构和专门人员", []⟩
theorem rule_3f1138a69e6d_7 (e : Evidence) :
    review check_3f1138a69e6d_7 e = .unmet ↔ deficient check_3f1138a69e6d_7 e :=
  gap_iff check_3f1138a69e6d_7 e
example : tests check_3f1138a69e6d_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第二十二条（节选）　建设、勘察、设计、施工、监理等单位法定代表人应当签署授权委托书，
签署事项核对
-/
def check_baea46f1855e_22 : Rule := ⟨"建设、勘察、设计、施工、监理等单位法定代表人", .sign, none, "签署", "授权委托书", []⟩
theorem rule_baea46f1855e_22 (e : Evidence) :
    review check_baea46f1855e_22 e = .unmet ↔ deficient check_baea46f1855e_22 e :=
  gap_iff check_baea46f1855e_22 e
example : tests check_baea46f1855e_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第十六条（节选）　属违法违纪行为的，应当提出检察建议，
文书及材料核对
-/
def check_814abf84965b_16 : Rule := ⟨"属违法违纪行为的，", .submit, none, "提出", "检察建议", []⟩
theorem rule_814abf84965b_16 (e : Evidence) :
    review check_814abf84965b_16 e = .unmet ↔ deficient check_814abf84965b_16 e :=
  gap_iff check_814abf84965b_16 e
example : tests check_814abf84965b_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第二十九条（节选）　海绵城市设施质量保修应当明确保修范围、保修期限和保修责任等内容。
明确事项核对
-/
def check_7af869af640b_29 : Rule := ⟨"海绵城市设施质量保修", .specify, none, "明确", "保修范围、保修期限和保修责任等内容", []⟩
theorem rule_7af869af640b_29 (e : Evidence) :
    review check_7af869af640b_29 e = .unmet ↔ deficient check_7af869af640b_29 e :=
  gap_iff check_7af869af640b_29 e
example : tests check_7af869af640b_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第十五条（节选）　湿地名录应当明确湿地的名称、类型、面积、图斑、土地权属、保护级别、保护范围、主管部门、管理单位等内容。
明确事项核对
-/
def check_11af47361a40_15 : Rule := ⟨"湿地名录", .specify, none, "明确", "湿地的名称、类型、面积、图斑、土地权属、保护级别、保护范围、主管部门、管理单位等内容", []⟩
theorem rule_11af47361a40_15 (e : Evidence) :
    review check_11af47361a40_15 e = .unmet ↔ deficient check_11af47361a40_15 e :=
  gap_iff check_11af47361a40_15 e
example : tests check_11af47361a40_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第二十一条（节选）　蔬菜基地保护责任书的内容应当包括面积、范围、基础设施、权利义务、蔬菜生产质量安全和奖惩等事项。
明确事项核对
-/
def check_94962c93f18d_21 : Rule := ⟨"蔬菜基地保护责任书的内容", .specify, none, "包括", "面积、范围、基础设施、权利义务、蔬菜生产质量安全和奖惩等事项", []⟩
theorem rule_94962c93f18d_21 (e : Evidence) :
    review check_94962c93f18d_21 e = .unmet ↔ deficient check_94962c93f18d_21 e :=
  gap_iff check_94962c93f18d_21 e
example : tests check_94962c93f18d_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第八条（节选）　蠡湖景区保护管理和开发利用实施计划与景区设计应当明确旅游开发容量、功能分区、景观设计、码头泊位等内容，
明确事项核对
-/
def check_1c39d13e45bf_8 : Rule := ⟨"蠡湖景区保护管理和开发利用实施计划与景区设计", .specify, none, "明确", "旅游开发容量、功能分区、景观设计、码头泊位等内容", []⟩
theorem rule_1c39d13e45bf_8 (e : Evidence) :
    review check_1c39d13e45bf_8 e = .unmet ↔ deficient check_1c39d13e45bf_8 e :=
  gap_iff check_1c39d13e45bf_8 e
example : tests check_1c39d13e45bf_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第三十一条（节选）　市、县级市、区人民政府应当明确车联网特色产业园区的功能定位，
明确事项核对
-/
def check_1449a441bb63_31 : Rule := ⟨"市、县级市、区人民政府", .specify, none, "明确", "车联网特色产业园区的功能定位", []⟩
theorem rule_1449a441bb63_31 (e : Evidence) :
    review check_1449a441bb63_31 e = .unmet ↔ deficient check_1449a441bb63_31 e :=
  gap_iff check_1449a441bb63_31 e
example : tests check_1449a441bb63_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
