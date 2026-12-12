import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第二十二条（节选）　承办单位对代表联名提出的代表建议、批评和意见，应当分别答复每位代表；
说明与告知内容核对
-/
def check_a51730f02f87_22 : Rule := ⟨"承办单位对代表联名提出的代表建议、批评和意见，", .explain, some "分别", "答复", "每位代表", []⟩
theorem rule_a51730f02f87_22 (e : Evidence) :
    review check_a51730f02f87_22 e = .unmet ↔ deficient check_a51730f02f87_22 e :=
  gap_iff check_a51730f02f87_22 e
example : tests check_a51730f02f87_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三十四条（节选）　质询案必须写明质询的对象、质询的问题和内容。
明示记载内容核对
-/
def check_03894ebd38e9_34 : Rule := ⟨"质询案", .record, none, "写明", "质询的对象、质询的问题和内容", []⟩
theorem rule_03894ebd38e9_34 (e : Evidence) :
    review check_03894ebd38e9_34 e = .unmet ↔ deficient check_03894ebd38e9_34 e :=
  gap_iff check_03894ebd38e9_34 e
example : tests check_03894ebd38e9_34 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第二十六条（节选）　列入会议议程的议案，提案人和有关专门委员会、常务委员会有关工作机构应当提供相关资料。
文书及材料核对
-/
def check_0b5ffb63b6d9_26 : Rule := ⟨"列入会议议程的议案，提案人和有关专门委员会、常务委员会有关工作机构", .submit, none, "提供", "相关资料", []⟩
theorem rule_0b5ffb63b6d9_26 (e : Evidence) :
    review check_0b5ffb63b6d9_26 e = .unmet ↔ deficient check_0b5ffb63b6d9_26 e :=
  gap_iff check_0b5ffb63b6d9_26 e
example : tests check_0b5ffb63b6d9_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第四十三条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_0b5ffb63b6d9_43 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_0b5ffb63b6d9_43 (e : Evidence) :
    review check_0b5ffb63b6d9_43 e = .unmet ↔ deficient check_0b5ffb63b6d9_43 e :=
  gap_iff check_0b5ffb63b6d9_43 e
example : tests check_0b5ffb63b6d9_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第四十七条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_0b5ffb63b6d9_47 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_0b5ffb63b6d9_47 (e : Evidence) :
    review check_0b5ffb63b6d9_47 e = .unmet ↔ deficient check_0b5ffb63b6d9_47 e :=
  gap_iff check_0b5ffb63b6d9_47 e
example : tests check_0b5ffb63b6d9_47 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第三十五条（节选）　县级以上人民政府自然资源和规划主管部门在提出规划条件和土地出让条件时，应当明确配套建设的养老服务设施同步规划设计要求，
明确事项核对
-/
def check_0fd56186d8c8_35 : Rule := ⟨"县级以上人民政府自然资源和规划主管部门在提出规划条件和土地出让条件时，", .specify, none, "明确", "配套建设的养老服务设施同步规划设计要求", []⟩
theorem rule_0fd56186d8c8_35 (e : Evidence) :
    review check_0fd56186d8c8_35 e = .unmet ↔ deficient check_0fd56186d8c8_35 e :=
  gap_iff check_0fd56186d8c8_35 e
example : tests check_0fd56186d8c8_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第五十三条（节选）　罢免要求应当写明罢免理由。
明示记载内容核对
-/
def check_0c99e12c1a6d_53 : Rule := ⟨"罢免要求", .record, none, "写明", "罢免理由", []⟩
theorem rule_0c99e12c1a6d_53 (e : Evidence) :
    review check_0c99e12c1a6d_53 e = .unmet ↔ deficient check_0c99e12c1a6d_53 e :=
  gap_iff check_0c99e12c1a6d_53 e
example : tests check_0c99e12c1a6d_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第二十一条（节选）　预算调整方案应当说明预算调整的理由、项目和数额等事项。
说明与告知内容核对
-/
def check_3becb9c2f46d_21 : Rule := ⟨"预算调整方案", .explain, none, "说明", "预算调整的理由、项目和数额等事项", []⟩
theorem rule_3becb9c2f46d_21 (e : Evidence) :
    review check_3becb9c2f46d_21 e = .unmet ↔ deficient check_3becb9c2f46d_21 e :=
  gap_iff check_3becb9c2f46d_21 e
example : tests check_3becb9c2f46d_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第四十三条（节选）　数据交易应当依法订立合同，
签署事项核对
-/
def check_9693e8ff41f2_43 : Rule := ⟨"数据交易", .sign, some "依法", "订立", "合同", []⟩
theorem rule_9693e8ff41f2_43 (e : Evidence) :
    review check_9693e8ff41f2_43 e = .unmet ↔ deficient check_9693e8ff41f2_43 e :=
  gap_iff check_9693e8ff41f2_43 e
example : tests check_9693e8ff41f2_43 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第四十七条（节选）　政务部门和大数据生产经营单位销毁数据，应当明确销毁对象、流程和技术等要求，
明确事项核对
-/
def check_9693e8ff41f2_47 : Rule := ⟨"政务部门和大数据生产经营单位销毁数据，", .specify, none, "明确", "销毁对象、流程和技术等要求", []⟩
theorem rule_9693e8ff41f2_47 (e : Evidence) :
    review check_9693e8ff41f2_47 e = .unmet ↔ deficient check_9693e8ff41f2_47 e :=
  gap_iff check_9693e8ff41f2_47 e
example : tests check_9693e8ff41f2_47 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第七条（节选）　联合办学或委托办学的，应当签订合同，
签署事项核对
-/
def check_467d15cffff0_7 : Rule := ⟨"联合办学或委托办学的，", .sign, none, "签订", "合同", []⟩
theorem rule_467d15cffff0_7 (e : Evidence) :
    review check_467d15cffff0_7 e = .unmet ↔ deficient check_467d15cffff0_7 e :=
  gap_iff check_467d15cffff0_7 e
example : tests check_467d15cffff0_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
