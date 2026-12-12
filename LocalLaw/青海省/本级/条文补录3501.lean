import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第四十二条（节选）　确需改变土地用途的，应当经有关人民政府自然资源主管部门同意，
必经手续要求
-/
def check_97e01ac587f5_42 : Rule := ⟨"确需改变土地用途的，", .duty, "有关人民政府自然资源主管部门同意", .consent, ""⟩
theorem rule_97e01ac587f5_42 (e : Evidence) :
    review check_97e01ac587f5_42 e = .satisfied ↔ completed check_97e01ac587f5_42 e :=
  completed_iff check_97e01ac587f5_42 e
example : tests check_97e01ac587f5_42 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第二十条（节选）　在河道、湖泊新建、改建或者扩大排污口的，应当经有管辖权的水行政管理部门或者其授权的水工程管理机构审查同意，
必经手续要求
-/
def check_df3cae04d503_20 : Rule := ⟨"在河道、湖泊新建、改建或者扩大排污口的，", .duty, "有管辖权的水行政管理部门或者其授权的水工程管理机构审查同意", .examinationConsent, ""⟩
theorem rule_df3cae04d503_20 (e : Evidence) :
    review check_df3cae04d503_20 e = .satisfied ↔ completed check_df3cae04d503_20 e :=
  completed_iff check_df3cae04d503_20 e
example : tests check_df3cae04d503_20 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第二十一条（节选）　制造、购置、更新改造渔业船舶，须经省渔业行政主管部门批准，
必经手续要求
-/
def check_a0f29f0a6fec_21 : Rule := ⟨"制造、购置、更新改造渔业船舶，", .duty, "省渔业行政主管部门批准", .approval, ""⟩
theorem rule_a0f29f0a6fec_21 (e : Evidence) :
    review check_a0f29f0a6fec_21 e = .satisfied ↔ completed check_a0f29f0a6fec_21 e :=
  completed_iff check_a0f29f0a6fec_21 e
example : tests check_a0f29f0a6fec_21 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第十三条（节选）　水污染防治设施经建设单位验收合格后，方可投入生产或者使用；
事前手续条件分支
-/
def check_886bc59cec07_13 : Rule := ⟨"水污染防治设施", .prerequisite, "建设单位验收合格", .acceptance, "投入生产或者使用"⟩
theorem rule_886bc59cec07_13 (e : Evidence) :
    review check_886bc59cec07_13 e = .satisfied ↔ completed check_886bc59cec07_13 e :=
  completed_iff check_886bc59cec07_13 e
example : tests check_886bc59cec07_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第二十四条（节选）　邮政企业停止办理或者限制办理邮政普遍服务和特殊服务业务，应当经邮政管理部门批准。
必经手续要求
-/
def check_66dc5d6ff3a0_24 : Rule := ⟨"邮政企业停止办理或者限制办理邮政普遍服务和特殊服务业务，", .duty, "邮政管理部门批准", .approval, ""⟩
theorem rule_66dc5d6ff3a0_24 (e : Evidence) :
    review check_66dc5d6ff3a0_24 e = .satisfied ↔ completed check_66dc5d6ff3a0_24 e :=
  completed_iff check_66dc5d6ff3a0_24 e
example : tests check_66dc5d6ff3a0_24 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
