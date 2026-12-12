import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第二十八条（节选）　民办学校法定代表人的变更，应当经学校章程规定的决策机构同意，
必经手续要求
-/
def check_03b79c1e8901_28 : Rule := ⟨"民办学校法定代表人的变更，", .duty, "学校章程规定的决策机构同意", .consent, ""⟩
theorem rule_03b79c1e8901_28 (e : Evidence) :
    review check_03b79c1e8901_28 e = .satisfied ↔ completed check_03b79c1e8901_28 e :=
  completed_iff check_03b79c1e8901_28 e
example : tests check_03b79c1e8901_28 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第十四条（节选）　旧城区内个别建设项目的绿化用地面积低于本条例第十二条规定要求，又确需建设的，在其绿化用地面积达到规定标准的百分之七十以上的前提下，经市、县（市）人民政府批准，方可建设。
事前手续条件分支
-/
def check_29311054c9b5_14 : Rule := ⟨"旧城区内个别建设项目的绿化用地面积低于本条例第十二条规定要求，又确需建设的，在其绿化用地面积达到规定标准的百分之七十以上的前提下，", .prerequisite, "市、县（市）人民政府批准", .approval, "建设"⟩
theorem rule_29311054c9b5_14 (e : Evidence) :
    review check_29311054c9b5_14 e = .satisfied ↔ completed check_29311054c9b5_14 e :=
  completed_iff check_29311054c9b5_14 e
example : tests check_29311054c9b5_14 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第十四条（节选）　市、县(市)建立实行经营性的骨灰寄存处须经县级人民政府和市民政局审批。
必经手续要求
-/
def check_76ae26ece708_14 : Rule := ⟨"市、县(市)建立实行经营性的骨灰寄存处", .duty, "县级人民政府和市民政局审批", .approvalReview, ""⟩
theorem rule_76ae26ece708_14 (e : Evidence) :
    review check_76ae26ece708_14 e = .satisfied ↔ completed check_76ae26ece708_14 e :=
  completed_iff check_76ae26ece708_14 e
example : tests check_76ae26ece708_14 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第十五条（节选）　任何单位和个人未经批准，不得擅自兴建殡葬设施。
未办手续禁止分支
-/
def check_76ae26ece708_15 : Rule := ⟨"任何单位和个人", .prohibition, "批准", .approval, "擅自兴建殡葬设施"⟩
theorem rule_76ae26ece708_15 (e : Evidence) :
    review check_76ae26ece708_15 e = .satisfied ↔ completed check_76ae26ece708_15 e :=
  completed_iff check_76ae26ece708_15 e
example : tests check_76ae26ece708_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第二十二条（节选）　通过租赁、拍卖、承包、股份合作等形式依法取得水工程经营权的单位和个人，未经水行政主管部门批准，不得改变工程原设计的主要功能。
未办手续禁止分支
-/
def check_2a1923a44b40_22 : Rule := ⟨"通过租赁、拍卖、承包、股份合作等形式依法取得水工程经营权的单位和个人，", .prohibition, "水行政主管部门批准", .approval, "改变工程原设计的主要功能"⟩
theorem rule_2a1923a44b40_22 (e : Evidence) :
    review check_2a1923a44b40_22 e = .satisfied ↔ completed check_2a1923a44b40_22 e :=
  completed_iff check_2a1923a44b40_22 e
example : tests check_2a1923a44b40_22 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第二十三条（节选）　在水工程保护范围内兴建其他工程设施或者建筑物的，其建设方案必须事先报告有管辖权的水行政主管部门审查，经审查同意后方可进行工程项目报批手续。
事前手续条件分支
-/
def check_2a1923a44b40_23 : Rule := ⟨"在水工程保护范围内兴建其他工程设施或者建筑物的，其建设方案必须事先报告有管辖权的水行政主管部门审查，", .prerequisite, "审查同意", .examinationConsent, "进行工程项目报批手续"⟩
theorem rule_2a1923a44b40_23 (e : Evidence) :
    review check_2a1923a44b40_23 e = .satisfied ↔ completed check_2a1923a44b40_23 e :=
  completed_iff check_2a1923a44b40_23 e
example : tests check_2a1923a44b40_23 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
