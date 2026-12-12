import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第十五条（节选）　市、县（市、区）人民政府应当组织教育、公安机关交通管理、住房城乡建设、城市管理等部门，
组织活动
-/
def check_b2fa615ae99b_15 : Rule := ⟨"市、县（市、区）人民政府", .organize, "教育、公安机关交通管理、住房城乡建设、城市管理等部门"⟩
theorem rule_b2fa615ae99b_15 (e : Evidence) :
    review check_b2fa615ae99b_15 e = .missing ↔ gap check_b2fa615ae99b_15 e :=
  gap_iff check_b2fa615ae99b_15 e
example : tests check_b2fa615ae99b_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强农村、山区气象灾害预报预警信息接收和传播终端建设。
加强工作
-/
def check_fb081004fcea_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "农村、山区气象灾害预报预警信息接收和传播终端建设"⟩
theorem rule_fb081004fcea_14 (e : Evidence) :
    review check_fb081004fcea_14 e = .missing ↔ gap check_fb081004fcea_14 e :=
  gap_iff check_fb081004fcea_14 e
example : tests check_fb081004fcea_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域物业管理工作的组织领导，
加强工作
-/
def check_834934156f6d_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域物业管理工作的组织领导"⟩
theorem rule_834934156f6d_4 (e : Evidence) :
    review check_834934156f6d_4 e = .missing ↔ gap check_834934156f6d_4 e :=
  gap_iff check_834934156f6d_4 e
example : tests check_834934156f6d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
