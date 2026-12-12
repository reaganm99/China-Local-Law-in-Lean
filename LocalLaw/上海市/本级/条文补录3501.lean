import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第二十七条（节选）　本市公共供水的用水单位自行建设供水进户计量水表以外的供水输配管道及其附属设施，经公共供水企业验收合格后，方可投入使用，
事前手续条件分支
-/
def check_40a5d7374c2c_27 : Rule := ⟨"本市公共供水的用水单位自行建设供水进户计量水表以外的供水输配管道及其附属设施，", .prerequisite, "公共供水企业验收合格", .acceptance, "投入使用"⟩
theorem rule_40a5d7374c2c_27 (e : Evidence) :
    review check_40a5d7374c2c_27 e = .satisfied ↔ completed check_40a5d7374c2c_27 e :=
  completed_iff check_40a5d7374c2c_27 e
example : tests check_40a5d7374c2c_27 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第二十二条（节选）　公园应当每天开放，因特殊情况需要停闭的，须经区绿化行政管理部门批准。
必经手续要求
-/
def check_90f9289fdf52_22 : Rule := ⟨"公园应当每天开放，因特殊情况需要停闭的，", .duty, "区绿化行政管理部门批准", .approval, ""⟩
theorem rule_90f9289fdf52_22 (e : Evidence) :
    review check_90f9289fdf52_22 e = .satisfied ↔ completed check_90f9289fdf52_22 e :=
  completed_iff check_90f9289fdf52_22 e
example : tests check_90f9289fdf52_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第十三条（节选）　填没属市管商品鱼生产基地的精养鱼塘，须经市渔业行政管理部门批准；
必经手续要求
-/
def check_9902f1bb7bab_13 : Rule := ⟨"填没属市管商品鱼生产基地的精养鱼塘，", .duty, "市渔业行政管理部门批准", .approval, ""⟩
theorem rule_9902f1bb7bab_13 (e : Evidence) :
    review check_9902f1bb7bab_13 e = .satisfied ↔ completed check_9902f1bb7bab_13 e :=
  completed_iff check_9902f1bb7bab_13 e
example : tests check_9902f1bb7bab_13 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第十五条（节选）　因养殖和其他特殊需要，必须捕捞沿江、沿海的蟹苗、鳗苗等资源的，须经市渔业行政管理部门批准，
必经手续要求
-/
def check_9902f1bb7bab_15 : Rule := ⟨"因养殖和其他特殊需要，必须捕捞沿江、沿海的蟹苗、鳗苗等资源的，", .duty, "市渔业行政管理部门批准", .approval, ""⟩
theorem rule_9902f1bb7bab_15 (e : Evidence) :
    review check_9902f1bb7bab_15 e = .satisfied ↔ completed check_9902f1bb7bab_15 e :=
  completed_iff check_9902f1bb7bab_15 e
example : tests check_9902f1bb7bab_15 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第十一条（节选）　承担测绘任务的单位应当经国家有关部门或者市测绘管理部门审查合格，
必经手续要求
-/
def check_8babb139263a_11 : Rule := ⟨"承担测绘任务的单位", .duty, "国家有关部门或者市测绘管理部门审查合格", .qualification, ""⟩
theorem rule_8babb139263a_11 (e : Evidence) :
    review check_8babb139263a_11 e = .satisfied ↔ completed check_8babb139263a_11 e :=
  completed_iff check_8babb139263a_11 e
example : tests check_8babb139263a_11 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第三十四条（节选）　职工代表大会在其职权范围内审议通过的事项对本单位以及全体职工具有约束力，未经职工代表大会重新审议通过不得变更。
未办手续禁止分支
-/
def check_2e3e8cbd58a1_34 : Rule := ⟨"职工代表大会在其职权范围内审议通过的事项对本单位以及全体职工具有约束力，", .prohibition, "职工代表大会重新审议通过", .deliberation, "变更"⟩
theorem rule_2e3e8cbd58a1_34 (e : Evidence) :
    review check_2e3e8cbd58a1_34 e = .satisfied ↔ completed check_2e3e8cbd58a1_34 e :=
  completed_iff check_2e3e8cbd58a1_34 e
example : tests check_2e3e8cbd58a1_34 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
