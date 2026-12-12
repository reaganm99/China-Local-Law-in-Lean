import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第十一条（节选）　建设工程绿化用地面积因客观环境限制达不到本条例第十条规定的标准，又确需进行建设的，应当经市城市绿化主管部门同意，
必经手续要求
-/
def check_5b060620975d_11 : Rule := ⟨"建设工程绿化用地面积因客观环境限制达不到本条例第十条规定的标准，又确需进行建设的，", .duty, "市城市绿化主管部门同意", .consent, ""⟩
theorem rule_5b060620975d_11 (e : Evidence) :
    review check_5b060620975d_11 e = .satisfied ↔ completed check_5b060620975d_11 e :=
  completed_iff check_5b060620975d_11 e
example : tests check_5b060620975d_11 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第十五条（节选）　因基本建设等需要临时增加用水的，应当向市城市节约用水行政主管部门申请临时用水计划指标，经批准后方可用水，
事前手续条件分支
-/
def check_f0669015943f_15 : Rule := ⟨"因基本建设等需要临时增加用水的，应当向市城市节约用水行政主管部门申请临时用水计划指标，", .prerequisite, "批准", .approval, "用水"⟩
theorem rule_f0669015943f_15 (e : Evidence) :
    review check_f0669015943f_15 e = .satisfied ↔ completed check_f0669015943f_15 e :=
  completed_iff check_f0669015943f_15 e
example : tests check_f0669015943f_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第二十二条（节选）　依附于城市道路建设各种管线、杆线等设施的，应当经市政设施主管部门批准后，方可建设。
事前手续条件分支
-/
def check_945a181b61ed_22 : Rule := ⟨"依附于城市道路建设各种管线、杆线等设施的，", .prerequisite, "市政设施主管部门批准", .approval, "建设"⟩
theorem rule_945a181b61ed_22 (e : Evidence) :
    review check_945a181b61ed_22 e = .satisfied ↔ completed check_945a181b61ed_22 e :=
  completed_iff check_945a181b61ed_22 e
example : tests check_945a181b61ed_22 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第十一条（节选）　未经批准，不得擅自抽取地下水、截留地表水和开凿集水井，
未办手续禁止分支
-/
def check_49f911ba85e6_11 : Rule := ⟨"", .prohibition, "批准", .approval, "擅自抽取地下水、截留地表水和开凿集水井"⟩
theorem rule_49f911ba85e6_11 (e : Evidence) :
    review check_49f911ba85e6_11 e = .satisfied ↔ completed check_49f911ba85e6_11 e :=
  completed_iff check_49f911ba85e6_11 e
example : tests check_49f911ba85e6_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第十二条（节选）　河流的故道、旧堤、原有工程设施等，未经水行政主管部门批准，不得填堵、占用或者拆毁。
未办手续禁止分支
-/
def check_3d83fec97de0_12 : Rule := ⟨"河流的故道、旧堤、原有工程设施等，", .prohibition, "水行政主管部门批准", .approval, "填堵、占用或者拆毁"⟩
theorem rule_3d83fec97de0_12 (e : Evidence) :
    review check_3d83fec97de0_12 e = .satisfied ↔ completed check_3d83fec97de0_12 e :=
  completed_iff check_3d83fec97de0_12 e
example : tests check_3d83fec97de0_12 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第十五条（节选）　大同火山群内从事科学研究、教学实习、标本化石采集等活动的，应当向管理机构提出申请，经批准后方可进行。
事前手续条件分支
-/
def check_1fa4be074cf1_15 : Rule := ⟨"大同火山群内从事科学研究、教学实习、标本化石采集等活动的，应当向管理机构提出申请，", .prerequisite, "批准", .approval, "进行"⟩
theorem rule_1fa4be074cf1_15 (e : Evidence) :
    review check_1fa4be074cf1_15 e = .satisfied ↔ completed check_1fa4be074cf1_15 e :=
  completed_iff check_1fa4be074cf1_15 e
example : tests check_1fa4be074cf1_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
