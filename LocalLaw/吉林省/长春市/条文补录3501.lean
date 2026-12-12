import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第六十九条（节选）　在大会全体会议上临时要求发言的，经大会执行主席同意，方可发言。
事前手续条件分支
-/
def check_ba56b5dabdff_69 : Rule := ⟨"在大会全体会议上临时要求发言的，", .prerequisite, "大会执行主席同意", .consent, "发言"⟩
theorem rule_ba56b5dabdff_69 (e : Evidence) :
    review check_ba56b5dabdff_69 e = .satisfied ↔ completed check_ba56b5dabdff_69 e :=
  completed_iff check_ba56b5dabdff_69 e
example : tests check_ba56b5dabdff_69 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第二十二条（节选）　国家投资或者补贴购置的农业机械，其报废、转卖必须经当地农业机械管理部门批准。
必经手续要求
-/
def check_9a302beea501_22 : Rule := ⟨"国家投资或者补贴购置的农业机械，其报废、转卖", .duty, "当地农业机械管理部门批准", .approval, ""⟩
theorem rule_9a302beea501_22 (e : Evidence) :
    review check_9a302beea501_22 e = .satisfied ↔ completed check_9a302beea501_22 e :=
  completed_iff check_9a302beea501_22 e
example : tests check_9a302beea501_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第二十二条（节选）　确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_f7ea3c4dc2b8_22 : Rule := ⟨"确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_f7ea3c4dc2b8_22 (e : Evidence) :
    review check_f7ea3c4dc2b8_22 e = .satisfied ↔ completed check_f7ea3c4dc2b8_22 e :=
  completed_iff check_f7ea3c4dc2b8_22 e
example : tests check_f7ea3c4dc2b8_22 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第二十条（节选）　节约用水设施竣工后，必须经市节约用水管理部门验收合格，方可投入使用。
事前手续条件分支
-/
def check_fcab172d4a99_20 : Rule := ⟨"节约用水设施竣工后，", .prerequisite, "市节约用水管理部门验收合格", .acceptance, "投入使用"⟩
theorem rule_fcab172d4a99_20 (e : Evidence) :
    review check_fcab172d4a99_20 e = .satisfied ↔ completed check_fcab172d4a99_20 e :=
  completed_iff check_fcab172d4a99_20 e
example : tests check_fcab172d4a99_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第五十四条（节选）　需要铺设、迁移、改建、连接户外排水设施的，应当经市政设施、规划和自然资源主管部门批准，
必经手续要求
-/
def check_232aed0c9b24_54 : Rule := ⟨"需要铺设、迁移、改建、连接户外排水设施的，", .duty, "市政设施、规划和自然资源主管部门批准", .approval, ""⟩
theorem rule_232aed0c9b24_54 (e : Evidence) :
    review check_232aed0c9b24_54 e = .satisfied ↔ completed check_232aed0c9b24_54 e :=
  completed_iff check_232aed0c9b24_54 e
example : tests check_232aed0c9b24_54 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文节选
第十四条（节选）　新建、改建、扩建市、县（市）、区各类档案馆，必须符合《档案馆建筑设计规范》，并经市档案行政主管部门审核同意后，方可按照基本建设程序办理其他手续。
事前手续条件分支
-/
def check_9ee2f44c6a15_14 : Rule := ⟨"新建、改建、扩建市、县（市）、区各类档案馆，必须符合《档案馆建筑设计规范》，并", .prerequisite, "市档案行政主管部门审核同意", .reviewConsent, "按照基本建设程序办理其他手续"⟩
theorem rule_9ee2f44c6a15_14 (e : Evidence) :
    review check_9ee2f44c6a15_14 e = .satisfied ↔ completed check_9ee2f44c6a15_14 e :=
  completed_iff check_9ee2f44c6a15_14 e
example : tests check_9ee2f44c6a15_14 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第二十二条（节选）　燃气经营企业停业、歇业的，应当事先对供应范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向原审批部门报告，经批准后方可停业、歇业。
事前手续条件分支
-/
def check_efdbfeede6b7_22 : Rule := ⟨"燃气经营企业停业、歇业的，应当事先对供应范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向原审批部门报告，", .prerequisite, "批准", .approval, "停业、歇业"⟩
theorem rule_efdbfeede6b7_22 (e : Evidence) :
    review check_efdbfeede6b7_22 e = .satisfied ↔ completed check_efdbfeede6b7_22 e :=
  completed_iff check_efdbfeede6b7_22 e
example : tests check_efdbfeede6b7_22 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第十一条（节选）　邮政企业停止办理和限制办理邮政普遍服务和特殊服务，应当经邮政管理部门批准。
必经手续要求
-/
def check_ecc38452e79c_11 : Rule := ⟨"邮政企业停止办理和限制办理邮政普遍服务和特殊服务，", .duty, "邮政管理部门批准", .approval, ""⟩
theorem rule_ecc38452e79c_11 (e : Evidence) :
    review check_ecc38452e79c_11 e = .satisfied ↔ completed check_ecc38452e79c_11 e :=
  completed_iff check_ecc38452e79c_11 e
example : tests check_ecc38452e79c_11 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
