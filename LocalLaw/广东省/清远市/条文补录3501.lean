import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第二十条（节选）　纳入清单的网格服务管理事项确需调整的，由县（市、区）网格化联动部门提出申请，交同级城乡基层网格化服务管理工作主管部门（机构）审核，经批准后方可调整，
事前手续条件分支
-/
def check_8b3dcc4daedd_20 : Rule := ⟨"纳入清单的网格服务管理事项确需调整的，由县（市、区）网格化联动部门提出申请，交同级城乡基层网格化服务管理工作主管部门（机构）审核，", .prerequisite, "批准", .approval, "调整"⟩
theorem rule_8b3dcc4daedd_20 (e : Evidence) :
    review check_8b3dcc4daedd_20 e = .satisfied ↔ completed check_8b3dcc4daedd_20 e :=
  completed_iff check_8b3dcc4daedd_20 e
example : tests check_8b3dcc4daedd_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
