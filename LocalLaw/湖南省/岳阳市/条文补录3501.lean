import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第二十三条（节选）　在文物保护单位保护范围和建设控制地带进行建设的，建设单位应当根据文物保护单位的级别向同级文物主管部门提出申请，经法定程序审查同意后，方可办理规划建设审批手续。
事前手续条件分支
-/
def check_6327cbbf263b_23 : Rule := ⟨"在文物保护单位保护范围和建设控制地带进行建设的，建设单位应当根据文物保护单位的级别向同级文物主管部门提出申请，", .prerequisite, "法定程序审查同意", .examinationConsent, "办理规划建设审批手续"⟩
theorem rule_6327cbbf263b_23 (e : Evidence) :
    review check_6327cbbf263b_23 e = .satisfied ↔ completed check_6327cbbf263b_23 e :=
  completed_iff check_6327cbbf263b_23 e
example : tests check_6327cbbf263b_23 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
原文节选
第七条（节选）　新建、改建、扩建的城市道路交付使用后五年内，大修的城市道路竣工验收后三年内，未经市、县（市、区）人民政府同意，不得挖掘道路进行铺设施工。
未办手续禁止分支
-/
def check_6c7936260416_7 : Rule := ⟨"新建、改建、扩建的城市道路交付使用后五年内，大修的城市道路竣工验收后三年内，", .prohibition, "市、县（市、区）人民政府同意", .consent, "挖掘道路进行铺设施工"⟩
theorem rule_6c7936260416_7 (e : Evidence) :
    review check_6c7936260416_7 e = .satisfied ↔ completed check_6c7936260416_7 e :=
  completed_iff check_6c7936260416_7 e
example : tests check_6c7936260416_7 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
