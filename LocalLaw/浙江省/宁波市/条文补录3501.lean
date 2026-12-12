import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第十九条（节选）　度假区内设立户外广告牌、宣传画廊、标志、标识等标牌应与周围环境、自然景观相协调，需要批准的，应当经依法批准。
必经手续要求
-/
def check_12f93dcd5b03_19 : Rule := ⟨"度假区内设立户外广告牌、宣传画廊、标志、标识等标牌应与周围环境、自然景观相协调，需要批准的，", .duty, "依法批准", .approval, ""⟩
theorem rule_12f93dcd5b03_19 (e : Evidence) :
    review check_12f93dcd5b03_19 e = .satisfied ↔ completed check_12f93dcd5b03_19 e :=
  completed_iff check_12f93dcd5b03_19 e
example : tests check_12f93dcd5b03_19 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第十一条（节选）　公共汽车场站设施的设计和施工，应当执行国家有关规定和技术标准，并经公共汽车客运管理机构验收合格方可投入使用。
事前手续条件分支
-/
def check_0c395085d9ab_11 : Rule := ⟨"公共汽车场站设施的设计和施工，应当执行国家有关规定和技术标准，并", .prerequisite, "公共汽车客运管理机构验收合格", .acceptance, "投入使用"⟩
theorem rule_0c395085d9ab_11 (e : Evidence) :
    review check_0c395085d9ab_11 e = .satisfied ↔ completed check_0c395085d9ab_11 e :=
  completed_iff check_0c395085d9ab_11 e
example : tests check_0c395085d9ab_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第二十七条（节选）　因特殊情况确需挖掘的，须经市、县（市）区人民政府批准。
必经手续要求
-/
def check_d9814042bbfa_27 : Rule := ⟨"因特殊情况确需挖掘的，", .duty, "市、县（市）区人民政府批准", .approval, ""⟩
theorem rule_d9814042bbfa_27 (e : Evidence) :
    review check_d9814042bbfa_27 e = .satisfied ↔ completed check_d9814042bbfa_27 e :=
  completed_iff check_d9814042bbfa_27 e
example : tests check_d9814042bbfa_27 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第二十八条（节选）　依附于城市道路建设各种管线、杆线等设施的，应当经市政设施主管部门批准后方可建设，
事前手续条件分支
-/
def check_d9814042bbfa_28 : Rule := ⟨"依附于城市道路建设各种管线、杆线等设施的，", .prerequisite, "市政设施主管部门批准", .approval, "建设"⟩
theorem rule_d9814042bbfa_28 (e : Evidence) :
    review check_d9814042bbfa_28 e = .satisfied ↔ completed check_d9814042bbfa_28 e :=
  completed_iff check_d9814042bbfa_28 e
example : tests check_d9814042bbfa_28 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
