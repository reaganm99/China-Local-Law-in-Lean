import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第二十三条（节选）　提案人组织起草地方性法规草案，应当邀请市人民代表大会有关专门委员会、常务委员会法制工作机构提前参与。
同一记录办理事项核对
-/
def check_90be3d8a3bbb_23 : Rule :=
  ⟨"提案人组织起草地方性法规草案，应当", false, .actInvite, "市人民代表大会有关专门委员会、常务委员会法制工作机构提前参与"⟩
theorem rule_90be3d8a3bbb_23 (e : Evidence) :
    review check_90be3d8a3bbb_23 e = .matched ↔ backed check_90be3d8a3bbb_23 e :=
  matched_iff check_90be3d8a3bbb_23 e
example : tests check_90be3d8a3bbb_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第十二条（节选）　适宜绿化的城市立交桥、道路隔离带等市政公用设施和高架道路下用地，应当实施绿化。
同一记录办理事项核对
-/
def check_ef3f9f89286a_12 : Rule :=
  ⟨"适宜绿化的城市立交桥、道路隔离带等市政公用设施和高架道路下用地，应当", false, .actApply, "绿化"⟩
theorem rule_ef3f9f89286a_12 (e : Evidence) :
    review check_ef3f9f89286a_12 e = .matched ↔ backed check_ef3f9f89286a_12 e :=
  matched_iff check_ef3f9f89286a_12 e
example : tests check_ef3f9f89286a_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第二十二条（节选）　县（市）区物业管理行政主管部门、街道办事处或者乡（镇）人民政府应当组织业主委员会委员、候补委员岗前培训和定期培训，
同一记录办理事项核对
-/
def check_1e496df3e292_22 : Rule :=
  ⟨"县（市）区物业管理行政主管部门、街道办事处或者乡（镇）人民政府应当", false, .actOrganize, "业主委员会委员、候补委员岗前培训和定期培训"⟩
theorem rule_1e496df3e292_22 (e : Evidence) :
    review check_1e496df3e292_22 e = .matched ↔ backed check_1e496df3e292_22 e :=
  matched_iff check_1e496df3e292_22 e
example : tests check_1e496df3e292_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第十一条（节选）　电梯所有权人应当配合电梯使用管理单位的电梯安全管理工作，
同一记录办理事项核对
-/
def check_f9bdb0fbea7b_11 : Rule :=
  ⟨"电梯所有权人应当", false, .actAssist, "电梯使用管理单位的电梯安全管理工作"⟩
theorem rule_f9bdb0fbea7b_11 (e : Evidence) :
    review check_f9bdb0fbea7b_11 e = .matched ↔ backed check_f9bdb0fbea7b_11 e :=
  matched_iff check_f9bdb0fbea7b_11 e
example : tests check_f9bdb0fbea7b_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第二十条（节选）　红色文化资源管理部门应当建立可移动红色文化资源档案。
同一记录办理事项核对
-/
def check_1215724c5a0a_20 : Rule :=
  ⟨"红色文化资源管理部门应当", false, .actBuild, "可移动红色文化资源档案"⟩
theorem rule_1215724c5a0a_20 (e : Evidence) :
    review check_1215724c5a0a_20 e = .matched ↔ backed check_1215724c5a0a_20 e :=
  matched_iff check_1215724c5a0a_20 e
example : tests check_1215724c5a0a_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
