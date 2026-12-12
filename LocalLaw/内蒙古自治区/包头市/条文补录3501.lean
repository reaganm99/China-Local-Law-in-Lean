import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第十七条（节选）　配套商业网点应当用于从事本条例第三条第二款规定的经营项目，未经商业网点行政主管部门批准，不得改变用途。
未办手续禁止分支
-/
def check_16cacf10d39e_17 : Rule := ⟨"配套商业网点应当用于从事本条例第三条第二款规定的经营项目，", .prohibition, "商业网点行政主管部门批准", .approval, "改变用途"⟩
theorem rule_16cacf10d39e_17 (e : Evidence) :
    review check_16cacf10d39e_17 e = .satisfied ↔ completed check_16cacf10d39e_17 e :=
  completed_iff check_16cacf10d39e_17 e
example : tests check_16cacf10d39e_17 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第二十条（节选）　新建、改建和扩建商业中心、商业街区和建筑面积五千平方米以上或者占地面积一万平方米以上商业网点的单位和个人，必须向商业网点行政主管部门提出申请，经市人民政府批准后，方可办理有关手续。
事前手续条件分支
-/
def check_16cacf10d39e_20 : Rule := ⟨"新建、改建和扩建商业中心、商业街区和建筑面积五千平方米以上或者占地面积一万平方米以上商业网点的单位和个人，必须向商业网点行政主管部门提出申请，", .prerequisite, "市人民政府批准", .approval, "办理有关手续"⟩
theorem rule_16cacf10d39e_20 (e : Evidence) :
    review check_16cacf10d39e_20 e = .satisfied ↔ completed check_16cacf10d39e_20 e :=
  completed_iff check_16cacf10d39e_20 e
example : tests check_16cacf10d39e_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第十九条（节选）　因城市建设确需迁移、拆除、改造或者占用城市公共汽车客运服务设施的，应当经城市公共交通主管部门同意，
必经手续要求
-/
def check_843d252c2bb0_19 : Rule := ⟨"因城市建设确需迁移、拆除、改造或者占用城市公共汽车客运服务设施的，", .duty, "城市公共交通主管部门同意", .consent, ""⟩
theorem rule_843d252c2bb0_19 (e : Evidence) :
    review check_843d252c2bb0_19 e = .satisfied ↔ completed check_843d252c2bb0_19 e :=
  completed_iff check_843d252c2bb0_19 e
example : tests check_843d252c2bb0_19 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第五十五条（节选）　因建设工程需要移动、拆卸以及封堵排水设施，须经市政设施主管部门批准后方可实施。
事前手续条件分支
-/
def check_2adbdcce9b70_55 : Rule := ⟨"因建设工程需要移动、拆卸以及封堵排水设施，", .prerequisite, "市政设施主管部门批准", .approval, "实施"⟩
theorem rule_2adbdcce9b70_55 (e : Evidence) :
    review check_2adbdcce9b70_55 e = .satisfied ↔ completed check_2adbdcce9b70_55 e :=
  completed_iff check_2adbdcce9b70_55 e
example : tests check_2adbdcce9b70_55 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
