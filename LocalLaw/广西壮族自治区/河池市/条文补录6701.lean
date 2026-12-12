import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第六条（节选）　编制停车场专项规划应当遵循以建筑物配建停车场为主、独立建设停车场为辅、设置道路停车泊位为补充的原则，
同一记录办理事项核对
-/
def check_73ed7a73f7ae_6 : Rule :=
  ⟨"编制停车场专项规划应当", false, .actFollow, "以建筑物配建停车场为主、独立建设停车场为辅、设置道路停车泊位为补充的原则"⟩
theorem rule_73ed7a73f7ae_6 (e : Evidence) :
    review check_73ed7a73f7ae_6 e = .matched ↔ backed check_73ed7a73f7ae_6 e :=
  matched_iff check_73ed7a73f7ae_6 e
example : tests check_73ed7a73f7ae_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》规定的基本原则，
同一记录办理事项核对
-/
def check_905f717b5231_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》规定的基本原则"⟩
theorem rule_905f717b5231_3 (e : Evidence) :
    review check_905f717b5231_3 e = .matched ↔ backed check_905f717b5231_3 e :=
  matched_iff check_905f717b5231_3 e
example : tests check_905f717b5231_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第十条（节选）　编制立法规划和拟定立法计划，应当遵循突出重点、区分轻重缓急、量力而行、积极而为的原则，
同一记录办理事项核对
-/
def check_905f717b5231_10 : Rule :=
  ⟨"编制立法规划和拟定立法计划，应当", false, .actFollow, "突出重点、区分轻重缓急、量力而行、积极而为的原则"⟩
theorem rule_905f717b5231_10 (e : Evidence) :
    review check_905f717b5231_10 e = .matched ↔ backed check_905f717b5231_10 e :=
  matched_iff check_905f717b5231_10 e
example : tests check_905f717b5231_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第十八条（节选）　对涉及重大利益调整的法规案，应当采取召开由利益相关人参加的座谈会、听证会等形式征求意见；
同一记录办理事项核对
-/
def check_905f717b5231_18 : Rule :=
  ⟨"对涉及重大利益调整的法规案，应当", false, .actTake, "召开由利益相关人参加的座谈会、听证会等形式征求意见"⟩
theorem rule_905f717b5231_18 (e : Evidence) :
    review check_905f717b5231_18 e = .matched ↔ backed check_905f717b5231_18 e :=
  matched_iff check_905f717b5231_18 e
example : tests check_905f717b5231_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第七条（节选）　市、县（区）人民政府应当建立违法建设防控和查处协调联动机制，
同一记录办理事项核对
-/
def check_1160d2022599_7 : Rule :=
  ⟨"市、县（区）人民政府应当", false, .actBuild, "违法建设防控和查处协调联动机制"⟩
theorem rule_1160d2022599_7 (e : Evidence) :
    review check_1160d2022599_7 e = .matched ↔ backed check_1160d2022599_7 e :=
  matched_iff check_1160d2022599_7 e
example : tests check_1160d2022599_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
