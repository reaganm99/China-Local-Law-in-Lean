import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第七条（节选）　执法检查计划草案应当包括执法检查的项目、理由、重点、时间安排和组织实施责任主体等内容。
明确事项核对
-/
def check_f1fee392650e_7 : Rule := ⟨"执法检查计划草案", .specify, none, "包括", "执法检查的项目、理由、重点、时间安排和组织实施责任主体等内容", []⟩
theorem rule_f1fee392650e_7 (e : Evidence) :
    review check_f1fee392650e_7 e = .unmet ↔ deficient check_f1fee392650e_7 e :=
  gap_iff check_f1fee392650e_7 e
example : tests check_f1fee392650e_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第十五条（节选）　住房租赁实行实名交易制度，当事人及相关主体在住房租赁活动中，应当提供真实身份信息。
文书及材料核对
-/
def check_5fd4f1b8ea7f_15 : Rule := ⟨"住房租赁实行实名交易制度，当事人及相关主体在住房租赁活动中，", .submit, none, "提供", "真实身份信息", []⟩
theorem rule_5fd4f1b8ea7f_15 (e : Evidence) :
    review check_5fd4f1b8ea7f_15 e = .unmet ↔ deficient check_5fd4f1b8ea7f_15 e :=
  gap_iff check_5fd4f1b8ea7f_15 e
example : tests check_5fd4f1b8ea7f_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第十六条（节选）　新建、改建、扩建工程项目涉及供水的，其项目总投资应当包括供水工程建设资金。
明确事项核对
-/
def check_2b41c3236617_16 : Rule := ⟨"新建、改建、扩建工程项目涉及供水的，其项目总投资", .specify, none, "包括", "供水工程建设资金", []⟩
theorem rule_2b41c3236617_16 (e : Evidence) :
    review check_2b41c3236617_16 e = .unmet ↔ deficient check_2b41c3236617_16 e :=
  gap_iff check_2b41c3236617_16 e
example : tests check_2b41c3236617_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第八条（节选）　绿地系统规划应当明确园林绿化目标、规划布局、各类绿地的控制原则，
明确事项核对
-/
def check_09c8087cfe6e_8 : Rule := ⟨"绿地系统规划", .specify, none, "明确", "园林绿化目标、规划布局、各类绿地的控制原则", []⟩
theorem rule_09c8087cfe6e_8 (e : Evidence) :
    review check_09c8087cfe6e_8 e = .unmet ↔ deficient check_09c8087cfe6e_8 e :=
  gap_iff check_09c8087cfe6e_8 e
example : tests check_09c8087cfe6e_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第十七条（节选）　年度立法计划应当包含地方立法项目、提案人、起草主体、送审时间等内容。
明确事项核对
-/
def check_13842227fe27_17 : Rule := ⟨"年度立法计划", .specify, none, "包含", "地方立法项目、提案人、起草主体、送审时间等内容", []⟩
theorem rule_13842227fe27_17 (e : Evidence) :
    review check_13842227fe27_17 e = .unmet ↔ deficient check_13842227fe27_17 e :=
  gap_iff check_13842227fe27_17 e
example : tests check_13842227fe27_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第九条（节选）　城市公共汽车客运专项规划分为城市公共汽车线网规划和城市公共汽车场站建设规划，应当包含线网和场站布局、客运服务设施用地范围、专用道和中途站设置等内容。
明确事项核对
-/
def check_dcffcea8d02f_9 : Rule := ⟨"城市公共汽车客运专项规划分为城市公共汽车线网规划和城市公共汽车场站建设规划，", .specify, none, "包含", "线网和场站布局、客运服务设施用地范围、专用道和中途站设置等内容", []⟩
theorem rule_dcffcea8d02f_9 (e : Evidence) :
    review check_dcffcea8d02f_9 e = .unmet ↔ deficient check_dcffcea8d02f_9 e :=
  gap_iff check_dcffcea8d02f_9 e
example : tests check_dcffcea8d02f_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第二十一条（节选）　志愿者组织与志愿服务对象之间应当订立志愿服务协议。
签署事项核对
-/
def check_f8cb3d6c8e7b_21 : Rule := ⟨"志愿者组织与志愿服务对象之间", .sign, none, "订立", "志愿服务协议", []⟩
theorem rule_f8cb3d6c8e7b_21 (e : Evidence) :
    review check_f8cb3d6c8e7b_21 e = .unmet ↔ deficient check_f8cb3d6c8e7b_21 e :=
  gap_iff check_f8cb3d6c8e7b_21 e
example : tests check_f8cb3d6c8e7b_21 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第三十三条（节选）　学校应当制作学生乘车登记表，
文书及材料核对
-/
def check_999769ae7558_33 : Rule := ⟨"学校", .submit, none, "制作", "学生乘车登记表", []⟩
theorem rule_999769ae7558_33 (e : Evidence) :
    review check_999769ae7558_33 e = .unmet ↔ deficient check_999769ae7558_33 e :=
  gap_iff check_999769ae7558_33 e
example : tests check_999769ae7558_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
