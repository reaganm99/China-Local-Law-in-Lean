import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第十七条（节选）　建设控制地带内的建设工程项目，应当符合保护规划的要求，经文物行政部门审查同意后，方可办理规划建设审批手续。
事前手续条件分支
-/
def check_277ff1d04d15_17 : Rule := ⟨"建设控制地带内的建设工程项目，应当符合保护规划的要求，", .prerequisite, "文物行政部门审查同意", .examinationConsent, "办理规划建设审批手续"⟩
theorem rule_277ff1d04d15_17 (e : Evidence) :
    review check_277ff1d04d15_17 e = .satisfied ↔ completed check_277ff1d04d15_17 e :=
  completed_iff check_277ff1d04d15_17 e
example : tests check_277ff1d04d15_17 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第二十五条（节选）　职工购买、建造、翻建、大修自住住房时，提取本人住房公积金账户中存储余额不足，需要提取配偶、子女或者父母住房公积金帐户存储余额的，应当经本人书面同意。
必经手续要求
-/
def check_aa3fb0c3dd9d_25 : Rule := ⟨"职工购买、建造、翻建、大修自住住房时，提取本人住房公积金账户中存储余额不足，需要提取配偶、子女或者父母住房公积金帐户存储余额的，", .duty, "本人书面同意", .consent, ""⟩
theorem rule_aa3fb0c3dd9d_25 (e : Evidence) :
    review check_aa3fb0c3dd9d_25 e = .satisfied ↔ completed check_aa3fb0c3dd9d_25 e :=
  completed_iff check_aa3fb0c3dd9d_25 e
example : tests check_aa3fb0c3dd9d_25 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第二十二条（节选）　因城市建设等需要，确需迁移、拆除或者占用公共汽车客运服务设施的，相关单位应当经公共汽车客运服务设施管理单位同意，
必经手续要求
-/
def check_deb1de553f84_22 : Rule := ⟨"因城市建设等需要，确需迁移、拆除或者占用公共汽车客运服务设施的，相关单位", .duty, "公共汽车客运服务设施管理单位同意", .consent, ""⟩
theorem rule_deb1de553f84_22 (e : Evidence) :
    review check_deb1de553f84_22 e = .satisfied ↔ completed check_deb1de553f84_22 e :=
  completed_iff check_deb1de553f84_22 e
example : tests check_deb1de553f84_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第六十三条（节选）　对重要问题的答复，应当经常务委员会主任会议同意。
必经手续要求
-/
def check_3c64ec771c33_63 : Rule := ⟨"对重要问题的答复，", .duty, "常务委员会主任会议同意", .consent, ""⟩
theorem rule_3c64ec771c33_63 (e : Evidence) :
    review check_3c64ec771c33_63 e = .satisfied ↔ completed check_3c64ec771c33_63 e :=
  completed_iff check_3c64ec771c33_63 e
example : tests check_3c64ec771c33_63 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第十七条（节选）　在城市街道和公共场地张贴、悬挂标语和宣传品的，须经区县城市管理部门批准，
必经手续要求
-/
def check_1ea097c8c981_17 : Rule := ⟨"在城市街道和公共场地张贴、悬挂标语和宣传品的，", .duty, "区县城市管理部门批准", .approval, ""⟩
theorem rule_1ea097c8c981_17 (e : Evidence) :
    review check_1ea097c8c981_17 e = .satisfied ↔ completed check_1ea097c8c981_17 e :=
  completed_iff check_1ea097c8c981_17 e
example : tests check_1ea097c8c981_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第二十条（节选）　出租人在房屋租赁期限内，未经承租人同意不得提前收回出租的房屋。
未办手续禁止分支
-/
def check_43c3ff0b4ddb_20 : Rule := ⟨"出租人在房屋租赁期限内，", .prohibition, "承租人同意", .consent, "提前收回出租的房屋"⟩
theorem rule_43c3ff0b4ddb_20 (e : Evidence) :
    review check_43c3ff0b4ddb_20 e = .satisfied ↔ completed check_43c3ff0b4ddb_20 e :=
  completed_iff check_43c3ff0b4ddb_20 e
example : tests check_43c3ff0b4ddb_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第二十四条（节选）　承租人在房屋租赁期限内，未经出租人同意，不得将承租的房屋转借或者与他人调换使用。
未办手续禁止分支
-/
def check_43c3ff0b4ddb_24 : Rule := ⟨"承租人在房屋租赁期限内，", .prohibition, "出租人同意", .consent, "将承租的房屋转借或者与他人调换使用"⟩
theorem rule_43c3ff0b4ddb_24 (e : Evidence) :
    review check_43c3ff0b4ddb_24 e = .satisfied ↔ completed check_43c3ff0b4ddb_24 e :=
  completed_iff check_43c3ff0b4ddb_24 e
example : tests check_43c3ff0b4ddb_24 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第二十九条（节选）　在城市饮用水源保护区及周围新建、扩建、改建的建设项目，必须进行环境保护影响评价，经生态环境行政主管部门同意后，方可办理建设项目的其他审批手续。
事前手续条件分支
-/
def check_db0e6432d667_29 : Rule := ⟨"在城市饮用水源保护区及周围新建、扩建、改建的建设项目，必须进行环境保护影响评价，", .prerequisite, "生态环境行政主管部门同意", .consent, "办理建设项目的其他审批手续"⟩
theorem rule_db0e6432d667_29 (e : Evidence) :
    review check_db0e6432d667_29 e = .satisfied ↔ completed check_db0e6432d667_29 e :=
  completed_iff check_db0e6432d667_29 e
example : tests check_db0e6432d667_29 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第四十一条（节选）　任何单位和个人未经批准不得擅自占用湿地或者改变湿地用途。
未办手续禁止分支
-/
def check_216763adea20_41 : Rule := ⟨"任何单位和个人", .prohibition, "批准", .approval, "擅自占用湿地或者改变湿地用途"⟩
theorem rule_216763adea20_41 (e : Evidence) :
    review check_216763adea20_41 e = .satisfied ↔ completed check_216763adea20_41 e :=
  completed_iff check_216763adea20_41 e
example : tests check_216763adea20_41 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第二十六条（节选）　管道燃气经营企业停业或者歇业的，应当在九十日前向燃气行政主管部门提出申请，经批准后方可停业、歇业。
事前手续条件分支
-/
def check_4e370f67cd8c_26 : Rule := ⟨"管道燃气经营企业停业或者歇业的，应当在九十日前向燃气行政主管部门提出申请，", .prerequisite, "批准", .approval, "停业、歇业"⟩
theorem rule_4e370f67cd8c_26 (e : Evidence) :
    review check_4e370f67cd8c_26 e = .satisfied ↔ completed check_4e370f67cd8c_26 e :=
  completed_iff check_4e370f67cd8c_26 e
example : tests check_4e370f67cd8c_26 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第十四条（节选）　水库大坝坝顶确需兼作公路的，须经科学论证和市水行政主管部门批准，
必经手续要求
-/
def check_f1c3fa3435d7_14 : Rule := ⟨"水库大坝坝顶确需兼作公路的，", .duty, "科学论证和市水行政主管部门批准", .approval, ""⟩
theorem rule_f1c3fa3435d7_14 (e : Evidence) :
    review check_f1c3fa3435d7_14 e = .satisfied ↔ completed check_f1c3fa3435d7_14 e :=
  completed_iff check_f1c3fa3435d7_14 e
example : tests check_f1c3fa3435d7_14 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
