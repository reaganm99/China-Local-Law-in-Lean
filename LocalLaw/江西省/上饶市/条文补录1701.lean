import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对物业管理工作的组织领导，
加强工作
-/
def check_59faf37ad97a_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对物业管理工作的组织领导"⟩
theorem rule_59faf37ad97a_5 (e : Evidence) :
    review check_59faf37ad97a_5 e = .missing ↔ gap check_59faf37ad97a_5 e :=
  gap_iff check_59faf37ad97a_5 e
example : tests check_59faf37ad97a_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第五条（节选）　市、弋阳县人民政府应当加强对弋阳腔保护传承工作的组织领导，
加强工作
-/
def check_40f0c8934f18_5 : Rule := ⟨"市、弋阳县人民政府", .strengthen, "对弋阳腔保护传承工作的组织领导"⟩
theorem rule_40f0c8934f18_5 (e : Evidence) :
    review check_40f0c8934f18_5 e = .missing ↔ gap check_40f0c8934f18_5 e :=
  gap_iff check_40f0c8934f18_5 e
example : tests check_40f0c8934f18_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第十四条（节选）　市、弋阳县人民政府应当加强弋阳腔排练、演出、展示、收藏、研究场所建设，
加强工作
-/
def check_40f0c8934f18_14 : Rule := ⟨"市、弋阳县人民政府", .strengthen, "弋阳腔排练、演出、展示、收藏、研究场所建设"⟩
theorem rule_40f0c8934f18_14 (e : Evidence) :
    review check_40f0c8934f18_14 e = .missing ↔ gap check_40f0c8934f18_14 e :=
  gap_iff check_40f0c8934f18_14 e
example : tests check_40f0c8934f18_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当组织城市管理部门以及市场监督管理、应急管理、消防救援等有关部门和机构，
组织活动
-/
def check_b5f1390bb0a3_21 : Rule := ⟨"市、县（市、区）人民政府", .organize, "城市管理部门以及市场监督管理、应急管理、消防救援等有关部门和机构"⟩
theorem rule_b5f1390bb0a3_21 (e : Evidence) :
    review check_b5f1390bb0a3_21 e = .missing ↔ gap check_b5f1390bb0a3_21 e :=
  gap_iff check_b5f1390bb0a3_21 e
example : tests check_b5f1390bb0a3_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强智慧交通建设，
加强工作
-/
def check_5d7f81370d13_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "智慧交通建设"⟩
theorem rule_5d7f81370d13_6 (e : Evidence) :
    review check_5d7f81370d13_6 e = .missing ↔ gap check_5d7f81370d13_6 e :=
  gap_iff check_5d7f81370d13_6 e
example : tests check_5d7f81370d13_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第十七条（节选）　市、县（市、区）人民政府应当组织交通运输、城市管理、公安机关交通管理等部门，
组织活动
-/
def check_5d7f81370d13_17 : Rule := ⟨"市、县（市、区）人民政府", .organize, "交通运输、城市管理、公安机关交通管理等部门"⟩
theorem rule_5d7f81370d13_17 (e : Evidence) :
    review check_5d7f81370d13_17 e = .missing ↔ gap check_5d7f81370d13_17 e :=
  gap_iff check_5d7f81370d13_17 e
example : tests check_5d7f81370d13_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第三十条（节选）　乡（镇）人民政府应当加强商业区、客运集散地、集贸市场等场所的停车设施管理。
加强工作
-/
def check_5d7f81370d13_30 : Rule := ⟨"乡（镇）人民政府", .strengthen, "商业区、客运集散地、集贸市场等场所的停车设施管理"⟩
theorem rule_5d7f81370d13_30 (e : Evidence) :
    review check_5d7f81370d13_30 e = .missing ↔ gap check_5d7f81370d13_30 e :=
  gap_iff check_5d7f81370d13_30 e
example : tests check_5d7f81370d13_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
