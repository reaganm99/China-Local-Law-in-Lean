import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第十六条（节选）　公园建设项目竣工后，经建设单位组织验收合格，方可投入使用，
事前手续条件分支
-/
def check_150ddaea0c1c_16 : Rule := ⟨"公园建设项目竣工后，", .prerequisite, "建设单位组织验收合格", .acceptance, "投入使用"⟩
theorem rule_150ddaea0c1c_16 (e : Evidence) :
    review check_150ddaea0c1c_16 e = .satisfied ↔ completed check_150ddaea0c1c_16 e :=
  completed_iff check_150ddaea0c1c_16 e
example : tests check_150ddaea0c1c_16 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二十六条（节选）　修改总体规划的，原组织编制机关应当对原规划的实施情况进行总结，并向原审批机关提出专题报告，经同意后，方可编制修改方案。
事前手续条件分支
-/
def check_e8fa2328d344_26 : Rule := ⟨"修改总体规划的，原组织编制机关应当对原规划的实施情况进行总结，并向原审批机关提出专题报告，", .prerequisite, "同意", .consent, "编制修改方案"⟩
theorem rule_e8fa2328d344_26 (e : Evidence) :
    review check_e8fa2328d344_26 e = .satisfied ↔ completed check_e8fa2328d344_26 e :=
  completed_iff check_e8fa2328d344_26 e
example : tests check_e8fa2328d344_26 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二十六条（节选）　在城区主要道路及其他公共场所设置建筑小品、雕塑等建筑景观，应当经建设主管部门同意，
必经手续要求
-/
def check_20990d653258_26 : Rule := ⟨"在城区主要道路及其他公共场所设置建筑小品、雕塑等建筑景观，", .duty, "建设主管部门同意", .consent, ""⟩
theorem rule_20990d653258_26 (e : Evidence) :
    review check_20990d653258_26 e = .satisfied ↔ completed check_20990d653258_26 e :=
  completed_iff check_20990d653258_26 e
example : tests check_20990d653258_26 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第十一条（节选）　列入城乡规划的燃气设施建设用地，未经法定程序批准不得改变土地使用性质和用途。
未办手续禁止分支
-/
def check_4188d2d5268c_11 : Rule := ⟨"列入城乡规划的燃气设施建设用地，", .prohibition, "法定程序批准", .approval, "改变土地使用性质和用途"⟩
theorem rule_4188d2d5268c_11 (e : Evidence) :
    review check_4188d2d5268c_11 e = .satisfied ↔ completed check_4188d2d5268c_11 e :=
  completed_iff check_4188d2d5268c_11 e
example : tests check_4188d2d5268c_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第十八条（节选）　建设项目应当在完成拆旧地块的整理和复垦后，经土地行政主管部门验收合格方可依法办理建设项目用地手续。
事前手续条件分支
-/
def check_ab30fc61aa5b_18 : Rule := ⟨"建设项目应当在完成拆旧地块的整理和复垦后，", .prerequisite, "土地行政主管部门验收合格", .acceptance, "依法办理建设项目用地手续"⟩
theorem rule_ab30fc61aa5b_18 (e : Evidence) :
    review check_ab30fc61aa5b_18 e = .satisfied ↔ completed check_ab30fc61aa5b_18 e :=
  completed_iff check_ab30fc61aa5b_18 e
example : tests check_ab30fc61aa5b_18 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
