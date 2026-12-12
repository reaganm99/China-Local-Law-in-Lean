import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第三十条（节选）　业主委员会应当建立信息公开制度，
同一记录办理事项核对
-/
def check_59faf37ad97a_30 : Rule :=
  ⟨"业主委员会应当", false, .actBuild, "信息公开制度"⟩
theorem rule_59faf37ad97a_30 (e : Evidence) :
    review check_59faf37ad97a_30 e = .matched ↔ backed check_59faf37ad97a_30 e :=
  matched_iff check_59faf37ad97a_30 e
example : tests check_59faf37ad97a_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第十三条（节选）　符合历史建筑条件的建筑物、构筑物，其所有权人没有申报的，县级人民政府住房和城乡建设主管部门可以提出申报建议。
同一记录可选事项核对
-/
def check_1df13cb0f7ea_13 : Rule :=
  ⟨"符合历史建筑条件的建筑物、构筑物，其所有权人没有申报的，县级人民政府住房和城乡建设主管部门可以", true, .actPropose, "申报建议"⟩
theorem rule_1df13cb0f7ea_13 (e : Evidence) :
    review check_1df13cb0f7ea_13 e = .matched ↔ backed check_1df13cb0f7ea_13 e :=
  matched_iff check_1df13cb0f7ea_13 e
example : tests check_1df13cb0f7ea_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第四条（节选）　城市管理应当遵循以人为本、依法治理、权责一致、协调创新、公众参与的原则。
同一记录办理事项核对
-/
def check_b173d151d448_4 : Rule :=
  ⟨"城市管理应当", false, .actFollow, "以人为本、依法治理、权责一致、协调创新、公众参与的原则"⟩
theorem rule_b173d151d448_4 (e : Evidence) :
    review check_b173d151d448_4 e = .matched ↔ backed check_b173d151d448_4 e :=
  matched_iff check_b173d151d448_4 e
example : tests check_b173d151d448_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第四十三条（节选）　村（居）民委员会、物业服务企业应当设置建筑垃圾收集点，
同一记录办理事项核对
-/
def check_b173d151d448_43 : Rule :=
  ⟨"村（居）民委员会、物业服务企业应当", false, .actSetUp, "建筑垃圾收集点"⟩
theorem rule_b173d151d448_43 (e : Evidence) :
    review check_b173d151d448_43 e = .matched ↔ backed check_b173d151d448_43 e :=
  matched_iff check_b173d151d448_43 e
example : tests check_b173d151d448_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第三条（节选）　本市立法应当遵循《中华人民共和国立法法》规定的立法原则，
同一记录办理事项核对
-/
def check_fd807b6b9127_3 : Rule :=
  ⟨"本市立法应当", false, .actFollow, "《中华人民共和国立法法》规定的立法原则"⟩
theorem rule_fd807b6b9127_3 (e : Evidence) :
    review check_fd807b6b9127_3 e = .matched ↔ backed check_fd807b6b9127_3 e :=
  matched_iff check_fd807b6b9127_3 e
example : tests check_fd807b6b9127_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第二十八条（节选）　在城市道路上占道施工时，施工单位应当设置施工围挡，
同一记录办理事项核对
-/
def check_5d7f81370d13_28 : Rule :=
  ⟨"在城市道路上占道施工时，施工单位应当", false, .actSetUp, "施工围挡"⟩
theorem rule_5d7f81370d13_28 (e : Evidence) :
    review check_5d7f81370d13_28 e = .matched ↔ backed check_5d7f81370d13_28 e :=
  matched_iff check_5d7f81370d13_28 e
example : tests check_5d7f81370d13_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
