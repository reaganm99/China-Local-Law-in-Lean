import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第九条（节选）　行业协会应当加强行业自律，
加强工作
-/
def check_5888c4d61225_9 : Rule := ⟨"行业协会", .strengthen, "行业自律"⟩
theorem rule_5888c4d61225_9 (e : Evidence) :
    review check_5888c4d61225_9 e = .missing ↔ gap check_5888c4d61225_9 e :=
  gap_iff check_5888c4d61225_9 e
example : tests check_5888c4d61225_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第八条（节选）　街道办事处、乡镇人民政府应当加强对住宅小区内违法行为的巡查、检查和处理。
加强工作
-/
def check_95f0f617c283_8 : Rule := ⟨"街道办事处、乡镇人民政府", .strengthen, "对住宅小区内违法行为的巡查、检查和处理"⟩
theorem rule_95f0f617c283_8 (e : Evidence) :
    review check_95f0f617c283_8 e = .missing ↔ gap check_95f0f617c283_8 e :=
  gap_iff check_95f0f617c283_8 e
example : tests check_95f0f617c283_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第十九条（节选）　城市管理行政执法部门、公安机关交通管理部门应当加强日常巡查，
加强工作
-/
def check_ee42c72bc1f9_19 : Rule := ⟨"城市管理行政执法部门、公安机关交通管理部门", .strengthen, "日常巡查"⟩
theorem rule_ee42c72bc1f9_19 (e : Evidence) :
    review check_ee42c72bc1f9_19 e = .missing ↔ gap check_ee42c72bc1f9_19 e :=
  gap_iff check_ee42c72bc1f9_19 e
example : tests check_ee42c72bc1f9_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第二十四条（节选）　市、县区人民政府应当加强对城市管理执法工作的监督检查，
加强工作
-/
def check_4f39c0c07268_24 : Rule := ⟨"市、县区人民政府", .strengthen, "对城市管理执法工作的监督检查"⟩
theorem rule_4f39c0c07268_24 (e : Evidence) :
    review check_4f39c0c07268_24 e = .missing ↔ gap check_4f39c0c07268_24 e :=
  gap_iff check_4f39c0c07268_24 e
example : tests check_4f39c0c07268_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第九条（节选）　市、县人民政府应当组织城乡规划主管部门、城镇绿化主管部门，
组织活动
-/
def check_28538618fb8a_9 : Rule := ⟨"市、县人民政府", .organize, "城乡规划主管部门、城镇绿化主管部门"⟩
theorem rule_28538618fb8a_9 (e : Evidence) :
    review check_28538618fb8a_9 e = .missing ↔ gap check_28538618fb8a_9 e :=
  gap_iff check_28538618fb8a_9 e
example : tests check_28538618fb8a_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第十四条（节选）　市、县、区人民政府应当加强大遗址考古研究、文物修复、展览策划、旅游创意等方面专业人才的引进和培养。
加强工作
-/
def check_6d5f6a366d15_14 : Rule := ⟨"市、县、区人民政府", .strengthen, "大遗址考古研究、文物修复、展览策划、旅游创意等方面专业人才的引进和培养"⟩
theorem rule_6d5f6a366d15_14 (e : Evidence) :
    review check_6d5f6a366d15_14 e = .missing ↔ gap check_6d5f6a366d15_14 e :=
  gap_iff check_6d5f6a366d15_14 e
example : tests check_6d5f6a366d15_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第四条（节选）　市、县（区）人民政府应当加强对院前医疗急救工作的领导，
加强工作
-/
def check_58d3bbc0e1b1_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对院前医疗急救工作的领导"⟩
theorem rule_58d3bbc0e1b1_4 (e : Evidence) :
    review check_58d3bbc0e1b1_4 e = .missing ↔ gap check_58d3bbc0e1b1_4 e :=
  gap_iff check_58d3bbc0e1b1_4 e
example : tests check_58d3bbc0e1b1_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
