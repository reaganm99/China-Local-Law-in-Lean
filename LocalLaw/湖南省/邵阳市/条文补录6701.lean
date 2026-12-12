import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第五条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》的规定、原则和精神，
同一记录办理事项核对
-/
def check_75fba41cc3e6_5 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》的规定、原则和精神"⟩
theorem rule_75fba41cc3e6_5 (e : Evidence) :
    review check_75fba41cc3e6_5 e = .matched ↔ backed check_75fba41cc3e6_5 e :=
  matched_iff check_75fba41cc3e6_5 e
example : tests check_75fba41cc3e6_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第二十四条（节选）　邵水流域县级以上人民政府水行政主管部门应当制定邵水流域河道清淤计划，
同一记录办理事项核对
-/
def check_324d4842daa0_24 : Rule :=
  ⟨"邵水流域县级以上人民政府水行政主管部门应当", false, .actMake, "邵水流域河道清淤计划"⟩
theorem rule_324d4842daa0_24 (e : Evidence) :
    review check_324d4842daa0_24 e = .matched ↔ backed check_324d4842daa0_24 e :=
  matched_iff check_324d4842daa0_24 e
example : tests check_324d4842daa0_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
