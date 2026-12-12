import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第四十九条（节选）　公布地方性法规的公告应当标明该地方性法规的制定机关、批准机关，
明示记载内容核对
-/
def check_6d9f1df4566d_49 : Rule := ⟨"公布地方性法规的公告", .record, none, "标明", "该地方性法规的制定机关", ["批准机关"]⟩
theorem rule_6d9f1df4566d_49 (e : Evidence) :
    review check_6d9f1df4566d_49 e = .unmet ↔ deficient check_6d9f1df4566d_49 e :=
  gap_iff check_6d9f1df4566d_49 e
example : tests check_6d9f1df4566d_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第十七条（节选）　任免案、撤职案应当附有拟任免、撤职人员的基本情况和任免、撤职理由；
附件内容核对
-/
def check_225dcff0277c_17 : Rule := ⟨"任免案、撤职案", .attach, none, "附有", "拟任免、撤职人员的基本情况和任免、撤职理由", []⟩
theorem rule_225dcff0277c_17 (e : Evidence) :
    review check_225dcff0277c_17 e = .unmet ↔ deficient check_225dcff0277c_17 e :=
  gap_iff check_225dcff0277c_17 e
example : tests check_225dcff0277c_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第二十九条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_225dcff0277c_29 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_225dcff0277c_29 (e : Evidence) :
    review check_225dcff0277c_29 e = .unmet ↔ deficient check_225dcff0277c_29 e :=
  gap_iff check_225dcff0277c_29 e
example : tests check_225dcff0277c_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第二十八条（节选）　向市人民代表大会提出的议案，应当写明案由、案据和解决问题的方案。
明示记载内容核对
-/
def check_c55ad1cb84af_28 : Rule := ⟨"向市人民代表大会提出的议案，", .record, none, "写明", "案由、案据和解决问题的方案", []⟩
theorem rule_c55ad1cb84af_28 (e : Evidence) :
    review check_c55ad1cb84af_28 e = .unmet ↔ deficient check_c55ad1cb84af_28 e :=
  gap_iff check_c55ad1cb84af_28 e
example : tests check_c55ad1cb84af_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第四十八条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_c55ad1cb84af_48 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_c55ad1cb84af_48 (e : Evidence) :
    review check_c55ad1cb84af_48 e = .unmet ↔ deficient check_c55ad1cb84af_48 e :=
  gap_iff check_c55ad1cb84af_48 e
example : tests check_c55ad1cb84af_48 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第五十三条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_c55ad1cb84af_53 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_c55ad1cb84af_53 (e : Evidence) :
    review check_c55ad1cb84af_53 e = .unmet ↔ deficient check_c55ad1cb84af_53 e :=
  gap_iff check_c55ad1cb84af_53 e
example : tests check_c55ad1cb84af_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第二十二条（节选）　博物馆举办陈列展览应当提供准确、规范文字说明和讲解词。
文书及材料核对
-/
def check_088866b86a31_22 : Rule := ⟨"博物馆举办陈列展览", .submit, none, "提供", "准确、规范文字说明和讲解词", []⟩
theorem rule_088866b86a31_22 (e : Evidence) :
    review check_088866b86a31_22 e = .unmet ↔ deficient check_088866b86a31_22 e :=
  gap_iff check_088866b86a31_22 e
example : tests check_088866b86a31_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第九条（节选）　节约用水规划应当包括水资源状况评价、节约用水潜力分析以及节约用水目标、任务和措施等内容。
明确事项核对
-/
def check_f1a076bad943_9 : Rule := ⟨"节约用水规划", .specify, none, "包括", "水资源状况评价、节约用水潜力分析以及节约用水目标、任务和措施等内容", []⟩
theorem rule_f1a076bad943_9 (e : Evidence) :
    review check_f1a076bad943_9 e = .unmet ↔ deficient check_f1a076bad943_9 e :=
  gap_iff check_f1a076bad943_9 e
example : tests check_f1a076bad943_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
