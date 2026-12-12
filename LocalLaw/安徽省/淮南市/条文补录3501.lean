import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第二十九条（节选）　建设单位在工程建设过程中，确需在城市供热设施安全距离范围内施工的，应当经供热企业同意，
必经手续要求
-/
def check_3915041743a0_29 : Rule := ⟨"建设单位在工程建设过程中，确需在城市供热设施安全距离范围内施工的，", .duty, "供热企业同意", .consent, ""⟩
theorem rule_3915041743a0_29 (e : Evidence) :
    review check_3915041743a0_29 e = .satisfied ↔ completed check_3915041743a0_29 e :=
  completed_iff check_3915041743a0_29 e
example : tests check_3915041743a0_29 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第二十七条（节选）　已经举办的企业、事业单位学前教育机构未经教育行政部门批准，不得擅自停止办学或者改作他用。
未办手续禁止分支
-/
def check_ce006ee71984_27 : Rule := ⟨"已经举办的企业、事业单位学前教育机构", .prohibition, "教育行政部门批准", .approval, "擅自停止办学或者改作他用"⟩
theorem rule_ce006ee71984_27 (e : Evidence) :
    review check_ce006ee71984_27 e = .satisfied ↔ completed check_ce006ee71984_27 e :=
  completed_iff check_ce006ee71984_27 e
example : tests check_ce006ee71984_27 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第四十五条（节选）　因工程建设需要拆除、迁移、改动城市照明设施的，应当经城乡建设行政主管部门批准，
必经手续要求
-/
def check_060a05c4725d_45 : Rule := ⟨"因工程建设需要拆除、迁移、改动城市照明设施的，", .duty, "城乡建设行政主管部门批准", .approval, ""⟩
theorem rule_060a05c4725d_45 (e : Evidence) :
    review check_060a05c4725d_45 e = .satisfied ↔ completed check_060a05c4725d_45 e :=
  completed_iff check_060a05c4725d_45 e
example : tests check_060a05c4725d_45 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
