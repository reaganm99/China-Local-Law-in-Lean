import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第十六条（节选）　主席团的组成人员应当包括常务委员会主任、副主任、秘书长，
明确事项核对
-/
def check_6dfd6f3d15ff_16 : Rule := ⟨"主席团的组成人员", .specify, none, "包括", "常务委员会主任、副主任、秘书长", []⟩
theorem rule_6dfd6f3d15ff_16 (e : Evidence) :
    review check_6dfd6f3d15ff_16 e = .unmet ↔ deficient check_6dfd6f3d15ff_16 e :=
  gap_iff check_6dfd6f3d15ff_16 e
example : tests check_6dfd6f3d15ff_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第二十八条（节选）　议案应当写明案由、案据和方案。
明示记载内容核对
-/
def check_6dfd6f3d15ff_28 : Rule := ⟨"议案", .record, none, "写明", "案由、案据和方案", []⟩
theorem rule_6dfd6f3d15ff_28 (e : Evidence) :
    review check_6dfd6f3d15ff_28 e = .unmet ↔ deficient check_6dfd6f3d15ff_28 e :=
  gap_iff check_6dfd6f3d15ff_28 e
example : tests check_6dfd6f3d15ff_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第三十九条（节选）　常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，会议应当作出相应的决议。
文书及材料核对
-/
def check_6dfd6f3d15ff_39 : Rule := ⟨"常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，会议", .submit, none, "作出", "相应的决议", []⟩
theorem rule_6dfd6f3d15ff_39 (e : Evidence) :
    review check_6dfd6f3d15ff_39 e = .unmet ↔ deficient check_6dfd6f3d15ff_39 e :=
  gap_iff check_6dfd6f3d15ff_39 e
example : tests check_6dfd6f3d15ff_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第五十七条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_6dfd6f3d15ff_57 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_6dfd6f3d15ff_57 (e : Evidence) :
    review check_6dfd6f3d15ff_57 e = .unmet ↔ deficient check_6dfd6f3d15ff_57 e :=
  gap_iff check_6dfd6f3d15ff_57 e
example : tests check_6dfd6f3d15ff_57 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第六十一条（节选）　质询案应当写明质询的对象、质询的问题和内容。
明示记载内容核对
-/
def check_6dfd6f3d15ff_61 : Rule := ⟨"质询案", .record, none, "写明", "质询的对象、质询的问题和内容", []⟩
theorem rule_6dfd6f3d15ff_61 (e : Evidence) :
    review check_6dfd6f3d15ff_61 e = .unmet ↔ deficient check_6dfd6f3d15ff_61 e :=
  gap_iff check_6dfd6f3d15ff_61 e
example : tests check_6dfd6f3d15ff_61 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第四十三条（节选）　物业服务合同应当包括双方的权利义务、服务事项、服务质量、服务费用标准和收取办法、维修资金的管理使用、物业服务用房的管理和使用、服务期限、服务交接等条款。
明确事项核对
-/
def check_038f39fadb8d_43 : Rule := ⟨"物业服务合同", .specify, none, "包括", "双方的权利义务、服务事项、服务质量、服务费用标准和收取办法、维修资金的管理使用、物业服务用房的管理和使用、服务期限、服务交接等条款", []⟩
theorem rule_038f39fadb8d_43 (e : Evidence) :
    review check_038f39fadb8d_43 e = .unmet ↔ deficient check_038f39fadb8d_43 e :=
  gap_iff check_038f39fadb8d_43 e
example : tests check_038f39fadb8d_43 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第十九条（节选）　年度立法计划应当包括立法项目、提案人、起草主体、审议时间等内容。
明确事项核对
-/
def check_c616770fb9e7_19 : Rule := ⟨"年度立法计划", .specify, none, "包括", "立法项目、提案人、起草主体、审议时间等内容", []⟩
theorem rule_c616770fb9e7_19 (e : Evidence) :
    review check_c616770fb9e7_19 e = .unmet ↔ deficient check_c616770fb9e7_19 e :=
  gap_iff check_c616770fb9e7_19 e
example : tests check_c616770fb9e7_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第六十七条（节选）　法规标题的题注应当载明制定机关、通过日期、批准机关和批准日期。
明示记载内容核对
-/
def check_c616770fb9e7_67 : Rule := ⟨"法规标题的题注", .record, none, "载明", "制定机关、通过日期、批准机关和批准日期", []⟩
theorem rule_c616770fb9e7_67 (e : Evidence) :
    review check_c616770fb9e7_67 e = .unmet ↔ deficient check_c616770fb9e7_67 e :=
  gap_iff check_c616770fb9e7_67 e
example : tests check_c616770fb9e7_67 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
