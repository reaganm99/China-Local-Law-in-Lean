import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第十七条（节选）　凡公民、法人或者其他组织利用河流、湖泊、水库等水域(水体)及水利工程管理范围内的岸地、岛屿、林草、建筑等风景资源，组织开展旅游、观光、娱乐、休闲、度假等活动的涉水旅游项目，应当经县级以上人民政府水行政主管部门批准，
必经手续要求
-/
def check_5c1e708df34f_17 : Rule := ⟨"凡公民、法人或者其他组织利用河流、湖泊、水库等水域(水体)及水利工程管理范围内的岸地、岛屿、林草、建筑等风景资源，组织开展旅游、观光、娱乐、休闲、度假等活动的涉水旅游项目，", .duty, "县级以上人民政府水行政主管部门批准", .approval, ""⟩
theorem rule_5c1e708df34f_17 (e : Evidence) :
    review check_5c1e708df34f_17 e = .satisfied ↔ completed check_5c1e708df34f_17 e :=
  completed_iff check_5c1e708df34f_17 e
example : tests check_5c1e708df34f_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第十七条（节选）　公民、法人或者其他组织利用水网等水域(水体)及水利工程管理范围内的岸地、岛屿、林草、建筑等风景资源，组织开展旅游、观光、娱乐、休闲、度假等活动的涉水旅游项目，须经市人民政府水行政主管部门批准。
必经手续要求
-/
def check_f6018a5a9fe2_17 : Rule := ⟨"公民、法人或者其他组织利用水网等水域(水体)及水利工程管理范围内的岸地、岛屿、林草、建筑等风景资源，组织开展旅游、观光、娱乐、休闲、度假等活动的涉水旅游项目，", .duty, "市人民政府水行政主管部门批准", .approval, ""⟩
theorem rule_f6018a5a9fe2_17 (e : Evidence) :
    review check_f6018a5a9fe2_17 e = .satisfied ↔ completed check_f6018a5a9fe2_17 e :=
  completed_iff check_f6018a5a9fe2_17 e
example : tests check_f6018a5a9fe2_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第二十五条（节选）　建设项目的节水设施竣工后，经验收合格方可投入使用。
事前手续条件分支
-/
def check_f0d16e0372f3_25 : Rule := ⟨"建设项目的节水设施竣工后，", .prerequisite, "验收合格", .acceptance, "投入使用"⟩
theorem rule_f0d16e0372f3_25 (e : Evidence) :
    review check_f0d16e0372f3_25 e = .satisfied ↔ completed check_f0d16e0372f3_25 e :=
  completed_iff check_f0d16e0372f3_25 e
example : tests check_f0d16e0372f3_25 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第二十一条（节选）　燃气经营者停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向所在地燃气行政主管部门报告，经批准方可停业、歇业。
事前手续条件分支
-/
def check_d2e797ab5d2c_21 : Rule := ⟨"燃气经营者停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向所在地燃气行政主管部门报告，", .prerequisite, "批准", .approval, "停业、歇业"⟩
theorem rule_d2e797ab5d2c_21 (e : Evidence) :
    review check_d2e797ab5d2c_21 e = .satisfied ↔ completed check_d2e797ab5d2c_21 e :=
  completed_iff check_d2e797ab5d2c_21 e
example : tests check_d2e797ab5d2c_21 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
