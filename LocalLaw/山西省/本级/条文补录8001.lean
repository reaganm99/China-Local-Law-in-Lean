import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第二十条（节选）　人工繁育国家重点保护野生动物的组织和个人，应当经省野生动物保护主管部门批准，取得人工繁育许可证，但国务院对批准机关另有规定的除外。
另有规定例外核对
-/
def check_d9f667b498b0_20 : Rule :=
  ⟨"人工繁育国家重点保护野生动物的组织和个人，应当经省野生动物保护主管部门批准，取得人工繁育许可证，但", "国务院对批准机关另有规定", "的除外", .stateCouncil, [], false⟩
theorem rule_d9f667b498b0_20 (e : Evidence) :
    review check_d9f667b498b0_20 e = branch check_d9f667b498b0_20 ↔ matched check_d9f667b498b0_20 e :=
  branch_iff check_d9f667b498b0_20 e
example : tests check_d9f667b498b0_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第二条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_53ed42c2849c_2 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_53ed42c2849c_2 (e : Evidence) :
    review check_53ed42c2849c_2 e = branch check_53ed42c2849c_2 ↔ matched check_53ed42c2849c_2 e :=
  branch_iff check_53ed42c2849c_2 e
example : tests check_53ed42c2849c_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第十九条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_53ed42c2849c_19 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_53ed42c2849c_19 (e : Evidence) :
    review check_53ed42c2849c_19 e = branch check_53ed42c2849c_19 ↔ matched check_53ed42c2849c_19 e :=
  branch_iff check_53ed42c2849c_19 e
example : tests check_53ed42c2849c_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第二十七条（节选）　纳入省一体化政务服务平台的事项，属于归档范围的，应当按照电子档案管理要求及时归档、备份、移交，不再以传统载体形式归档和移交，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_41982529919a_27 : Rule :=
  ⟨"纳入省一体化政务服务平台的事项，属于归档范围的，应当按照电子档案管理要求及时归档、备份、移交，不再以传统载体形式归档和移交，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_41982529919a_27 (e : Evidence) :
    review check_41982529919a_27 e = branch check_41982529919a_27 ↔ matched check_41982529919a_27 e :=
  branch_iff check_41982529919a_27 e
example : tests check_41982529919a_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第十八条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_e0be0ffad8fe_18 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_e0be0ffad8fe_18 (e : Evidence) :
    review check_e0be0ffad8fe_18 e = branch check_e0be0ffad8fe_18 ↔ matched check_e0be0ffad8fe_18 e :=
  branch_iff check_e0be0ffad8fe_18 e
example : tests check_e0be0ffad8fe_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第二十三条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_e0be0ffad8fe_23 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_e0be0ffad8fe_23 (e : Evidence) :
    review check_e0be0ffad8fe_23 e = branch check_e0be0ffad8fe_23 ↔ matched check_e0be0ffad8fe_23 e :=
  branch_iff check_e0be0ffad8fe_23 e
example : tests check_e0be0ffad8fe_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第二十一条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_bc3d1024eb4a_21 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_bc3d1024eb4a_21 (e : Evidence) :
    review check_bc3d1024eb4a_21 e = branch check_bc3d1024eb4a_21 ↔ matched check_bc3d1024eb4a_21 e :=
  branch_iff check_bc3d1024eb4a_21 e
example : tests check_bc3d1024eb4a_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

end LocalLaw.Supplement
