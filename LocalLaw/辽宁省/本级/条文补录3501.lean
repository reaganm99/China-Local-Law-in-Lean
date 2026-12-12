import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第十九条（节选）　因科学研究、教学、科普展览等需要将化石运送出境的，必须经省国土资源行政管理部门审查同意，
必经手续要求
-/
def check_936531c486b1_19 : Rule := ⟨"因科学研究、教学、科普展览等需要将化石运送出境的，", .duty, "省国土资源行政管理部门审查同意", .examinationConsent, ""⟩
theorem rule_936531c486b1_19 (e : Evidence) :
    review check_936531c486b1_19 e = .satisfied ↔ completed check_936531c486b1_19 e :=
  completed_iff check_936531c486b1_19 e
example : tests check_936531c486b1_19 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第十五条（节选）　节水设施竣工后，经验收合格，方可取水。
事前手续条件分支
-/
def check_696461d51eb4_15 : Rule := ⟨"节水设施竣工后，", .prerequisite, "验收合格", .acceptance, "取水"⟩
theorem rule_696461d51eb4_15 (e : Evidence) :
    review check_696461d51eb4_15 e = .satisfied ↔ completed check_696461d51eb4_15 e :=
  completed_iff check_696461d51eb4_15 e
example : tests check_696461d51eb4_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第二十三条（节选）　从事可能危及城市供水设施，影响城市供水正常运行的施工作业，必须经市政公用设施行政管理单位同意，
必经手续要求
-/
def check_af4bfef039e4_23 : Rule := ⟨"从事可能危及城市供水设施，影响城市供水正常运行的施工作业，", .duty, "市政公用设施行政管理单位同意", .consent, ""⟩
theorem rule_af4bfef039e4_23 (e : Evidence) :
    review check_af4bfef039e4_23 e = .satisfied ↔ completed check_af4bfef039e4_23 e :=
  completed_iff check_af4bfef039e4_23 e
example : tests check_af4bfef039e4_23 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第二十九条（节选）　在供气设施管理范围内施工，必须经市政公用设施管理单位同意，
必经手续要求
-/
def check_af4bfef039e4_29 : Rule := ⟨"在供气设施管理范围内施工，", .duty, "市政公用设施管理单位同意", .consent, ""⟩
theorem rule_af4bfef039e4_29 (e : Evidence) :
    review check_af4bfef039e4_29 e = .satisfied ↔ completed check_af4bfef039e4_29 e :=
  completed_iff check_af4bfef039e4_29 e
example : tests check_af4bfef039e4_29 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第十五条（节选）　取得相应资格证书的计量标准器具，停止使用时必须经发证的计量行政部门同意；
必经手续要求
-/
def check_f7b27afeea21_15 : Rule := ⟨"取得相应资格证书的计量标准器具，停止使用时", .duty, "发证的计量行政部门同意", .consent, ""⟩
theorem rule_f7b27afeea21_15 (e : Evidence) :
    review check_f7b27afeea21_15 e = .satisfied ↔ completed check_f7b27afeea21_15 e :=
  completed_iff check_f7b27afeea21_15 e
example : tests check_f7b27afeea21_15 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
