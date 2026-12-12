import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第十二条（节选）　各级人民政府、有关部门、开发区管理机构应当建立健全合同履行监管机制，
同一记录办理事项核对
-/
def check_6504949c0f4e_12 : Rule :=
  ⟨"各级人民政府、有关部门、开发区管理机构应当", false, .actBuildAndImprove, "合同履行监管机制"⟩
theorem rule_6504949c0f4e_12 (e : Evidence) :
    review check_6504949c0f4e_12 e = .matched ↔ backed check_6504949c0f4e_12 e :=
  matched_iff check_6504949c0f4e_12 e
example : tests check_6504949c0f4e_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第十八条（节选）　国土资源行政主管部门应当建立举报制度，
同一记录办理事项核对
-/
def check_5c8d379578ef_18 : Rule :=
  ⟨"国土资源行政主管部门应当", false, .actBuild, "举报制度"⟩
theorem rule_5c8d379578ef_18 (e : Evidence) :
    review check_5c8d379578ef_18 e = .matched ↔ backed check_5c8d379578ef_18 e :=
  matched_iff check_5c8d379578ef_18 e
example : tests check_5c8d379578ef_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第十四条（节选）　利用非物质文化遗产资源，应当处理好保护、传承和开发、利用的关系，
同一记录办理事项核对
-/
def check_84a1fb93c52a_14 : Rule :=
  ⟨"利用非物质文化遗产资源，应当", false, .actHandle, "好保护、传承和开发、利用的关系"⟩
theorem rule_84a1fb93c52a_14 (e : Evidence) :
    review check_84a1fb93c52a_14 e = .matched ↔ backed check_84a1fb93c52a_14 e :=
  matched_iff check_84a1fb93c52a_14 e
example : tests check_84a1fb93c52a_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
