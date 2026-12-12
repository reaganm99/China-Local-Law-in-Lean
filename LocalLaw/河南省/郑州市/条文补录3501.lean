import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第十八条（节选）　未经公路路政管理机构批准，不得在公路用地范围内设置广告牌、招牌、非交通安全宣传牌（架），
未办手续禁止分支
-/
def check_af0f8ff53a8a_18 : Rule := ⟨"", .prohibition, "公路路政管理机构批准", .approval, "在公路用地范围内设置广告牌、招牌、非交通安全宣传牌（架）"⟩
theorem rule_af0f8ff53a8a_18 (e : Evidence) :
    review check_af0f8ff53a8a_18 e = .satisfied ↔ completed check_af0f8ff53a8a_18 e :=
  completed_iff check_af0f8ff53a8a_18 e
example : tests check_af0f8ff53a8a_18 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第十八条（节选）　中小学校、幼儿园现有校舍的改建、扩建或者部分拆除，须经教育行政主管部门同意，
必经手续要求
-/
def check_8967444abba4_18 : Rule := ⟨"中小学校、幼儿园现有校舍的改建、扩建或者部分拆除，", .duty, "教育行政主管部门同意", .consent, ""⟩
theorem rule_8967444abba4_18 (e : Evidence) :
    review check_8967444abba4_18 e = .satisfied ↔ completed check_8967444abba4_18 e :=
  completed_iff check_8967444abba4_18 e
example : tests check_8967444abba4_18 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第三十八条（节选）　具有重要历史意义和文化艺术、科学研究价值的公有房屋，未经有关部门批准，不得拆除或改变原状。
未办手续禁止分支
-/
def check_412aa4014a8c_38 : Rule := ⟨"具有重要历史意义和文化艺术、科学研究价值的公有房屋，", .prohibition, "有关部门批准", .approval, "拆除或改变原状"⟩
theorem rule_412aa4014a8c_38 (e : Evidence) :
    review check_412aa4014a8c_38 e = .satisfied ↔ completed check_412aa4014a8c_38 e :=
  completed_iff check_412aa4014a8c_38 e
example : tests check_412aa4014a8c_38 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第二十条（节选）　实施方案应当经物业权利人同意，
必经手续要求
-/
def check_acfc08276f16_20 : Rule := ⟨"实施方案", .duty, "物业权利人同意", .consent, ""⟩
theorem rule_acfc08276f16_20 (e : Evidence) :
    review check_acfc08276f16_20 e = .satisfied ↔ completed check_acfc08276f16_20 e :=
  completed_iff check_acfc08276f16_20 e
example : tests check_acfc08276f16_20 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第十九条（节选）　禁止擅自从滨河公园河内引水，确需引水的，应当经滨河公园管理机构同意，
必经手续要求
-/
def check_2e5743afd033_19 : Rule := ⟨"禁止擅自从滨河公园河内引水，确需引水的，", .duty, "滨河公园管理机构同意", .consent, ""⟩
theorem rule_2e5743afd033_19 (e : Evidence) :
    review check_2e5743afd033_19 e = .satisfied ↔ completed check_2e5743afd033_19 e :=
  completed_iff check_2e5743afd033_19 e
example : tests check_2e5743afd033_19 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第十七条（节选）　因特殊情况确需掘动的，须经市或者区人民政府批准，
必经手续要求
-/
def check_dacd27a390c5_17 : Rule := ⟨"因特殊情况确需掘动的，", .duty, "市或者区人民政府批准", .approval, ""⟩
theorem rule_dacd27a390c5_17 (e : Evidence) :
    review check_dacd27a390c5_17 e = .satisfied ↔ completed check_dacd27a390c5_17 e :=
  completed_iff check_dacd27a390c5_17 e
example : tests check_dacd27a390c5_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第二十八条（节选）　迁建或者改建工程完工，经市市政工程管理机构验收合格后，方可拆除原有城市排水设施。
事前手续条件分支
-/
def check_dacd27a390c5_28 : Rule := ⟨"迁建或者改建工程完工，", .prerequisite, "市市政工程管理机构验收合格", .acceptance, "拆除原有城市排水设施"⟩
theorem rule_dacd27a390c5_28 (e : Evidence) :
    review check_dacd27a390c5_28 e = .satisfied ↔ completed check_dacd27a390c5_28 e :=
  completed_iff check_dacd27a390c5_28 e
example : tests check_dacd27a390c5_28 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第十九条（节选）　临时离开现场的，应当经建设单位、监理单位项目负责人和本单位负责人同意，
必经手续要求
-/
def check_679eae8673c3_19 : Rule := ⟨"临时离开现场的，", .duty, "建设单位、监理单位项目负责人和本单位负责人同意", .consent, ""⟩
theorem rule_679eae8673c3_19 (e : Evidence) :
    review check_679eae8673c3_19 e = .satisfied ↔ completed check_679eae8673c3_19 e :=
  completed_iff check_679eae8673c3_19 e
example : tests check_679eae8673c3_19 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
