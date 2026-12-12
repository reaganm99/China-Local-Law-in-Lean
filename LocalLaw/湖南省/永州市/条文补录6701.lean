import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第三条（节选）　地方立法应当遵循《中华人民共和国立法法》的规定、原则和精神，
同一记录办理事项核对
-/
def check_bb2df585d2b3_3 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》的规定、原则和精神"⟩
theorem rule_bb2df585d2b3_3 (e : Evidence) :
    review check_bb2df585d2b3_3 e = .matched ↔ backed check_bb2df585d2b3_3 e :=
  matched_iff check_bb2df585d2b3_3 e
example : tests check_bb2df585d2b3_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文节选
第四条（节选）　电动自行车充电设施产权人、管理人应当建立充电设施安全管理制度，
同一记录办理事项核对
-/
def check_eac6d953b157_4 : Rule :=
  ⟨"电动自行车充电设施产权人、管理人应当", false, .actBuild, "充电设施安全管理制度"⟩
theorem rule_eac6d953b157_4 (e : Evidence) :
    review check_eac6d953b157_4 e = .matched ↔ backed check_eac6d953b157_4 e :=
  matched_iff check_eac6d953b157_4 e
example : tests check_eac6d953b157_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文节选
第五条（节选）　村（居）民有权享有网格化服务管理工作提供的相关服务，有权对网格化服务管理相关工作提出意见、建议，应当遵守网格化服务管理相关规定，
同一记录办理事项核对
-/
def check_1fbc785466e6_5 : Rule :=
  ⟨"村（居）民有权享有网格化服务管理工作提供的相关服务，有权对网格化服务管理相关工作提出意见、建议，应当", false, .actObserve, "网格化服务管理相关规定"⟩
theorem rule_1fbc785466e6_5 (e : Evidence) :
    review check_1fbc785466e6_5 e = .matched ↔ backed check_1fbc785466e6_5 e :=
  matched_iff check_1fbc785466e6_5 e
example : tests check_1fbc785466e6_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文节选
第九条（节选）　纳入清单的网格服务管理事项，相关部门应当明确专人负责业务指导，
同一记录办理事项核对
-/
def check_1fbc785466e6_9 : Rule :=
  ⟨"纳入清单的网格服务管理事项，相关部门应当", false, .actSpecify, "专人负责业务指导"⟩
theorem rule_1fbc785466e6_9 (e : Evidence) :
    review check_1fbc785466e6_9 e = .matched ↔ backed check_1fbc785466e6_9 e :=
  matched_iff check_1fbc785466e6_9 e
example : tests check_1fbc785466e6_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
