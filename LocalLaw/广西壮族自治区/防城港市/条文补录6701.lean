import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第九条（节选）　海岸带具体界线范围应当设立保护界标。
同一记录办理事项核对
-/
def check_dde4cba85065_9 : Rule :=
  ⟨"海岸带具体界线范围应当", false, .actCreate, "保护界标"⟩
theorem rule_dde4cba85065_9 (e : Evidence) :
    review check_dde4cba85065_9 e = .matched ↔ backed check_dde4cba85065_9 e :=
  matched_iff check_dde4cba85065_9 e
example : tests check_dde4cba85065_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第十一条（节选）　编制立法规划应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_738e59bdae18_11 : Rule :=
  ⟨"编制立法规划应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_738e59bdae18_11 (e : Evidence) :
    review check_738e59bdae18_11 e = .matched ↔ backed check_738e59bdae18_11 e :=
  matched_iff check_738e59bdae18_11 e
example : tests check_738e59bdae18_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
