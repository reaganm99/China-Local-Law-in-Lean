import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第十五条（节选）　利用未开放城建档案，须经城建档案管理机构同意。
必经手续要求
-/
def check_5c7b1c73ca37_15 : Rule := ⟨"利用未开放城建档案，", .duty, "城建档案管理机构同意", .consent, ""⟩
theorem rule_5c7b1c73ca37_15 (e : Evidence) :
    review check_5c7b1c73ca37_15 e = .satisfied ↔ completed check_5c7b1c73ca37_15 e :=
  completed_iff check_5c7b1c73ca37_15 e
example : tests check_5c7b1c73ca37_15 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第四十七条（节选）　在城市桥涵及其保护范围内进行施工作业应当经市政设施主管部门批准。
必经手续要求
-/
def check_1d68ba7b3e30_47 : Rule := ⟨"在城市桥涵及其保护范围内进行施工作业", .duty, "市政设施主管部门批准", .approval, ""⟩
theorem rule_1d68ba7b3e30_47 (e : Evidence) :
    review check_1d68ba7b3e30_47 e = .satisfied ↔ completed check_1d68ba7b3e30_47 e :=
  completed_iff check_1d68ba7b3e30_47 e
example : tests check_1d68ba7b3e30_47 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第十八条（节选）　电力建设企业应当按照《山东省物业管理条例》等规定，根据国家标准和行业标准进行新建住宅小区内供电经营设施、设备的建设，并经电力供应企业验收合格后方可投入使用。
事前手续条件分支
-/
def check_65a54c721f6f_18 : Rule := ⟨"电力建设企业应当按照《山东省物业管理条例》等规定，根据国家标准和行业标准进行新建住宅小区内供电经营设施、设备的建设，并", .prerequisite, "电力供应企业验收合格", .acceptance, "投入使用"⟩
theorem rule_65a54c721f6f_18 (e : Evidence) :
    review check_65a54c721f6f_18 e = .satisfied ↔ completed check_65a54c721f6f_18 e :=
  completed_iff check_65a54c721f6f_18 e
example : tests check_65a54c721f6f_18 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
