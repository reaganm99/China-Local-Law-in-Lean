import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第二十二条（节选）　重大节日或者举办大型活动期间，市、县（区）人民政府或者经其授权的部门，可以划定临时禁止携带犬只进入的区域，
同一记录可选事项核对
-/
def check_c14790ea3bc6_22 : Rule :=
  ⟨"重大节日或者举办大型活动期间，市、县（区）人民政府或者经其授权的部门，可以", true, .actDemarcate, "临时禁止携带犬只进入的区域"⟩
theorem rule_c14790ea3bc6_22 (e : Evidence) :
    review check_c14790ea3bc6_22 e = .matched ↔ backed check_c14790ea3bc6_22 e :=
  matched_iff check_c14790ea3bc6_22 e
example : tests check_c14790ea3bc6_22 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第四条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》规定的基本原则，
同一记录办理事项核对
-/
def check_f74f5f7998ea_4 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》规定的基本原则"⟩
theorem rule_f74f5f7998ea_4 (e : Evidence) :
    review check_f74f5f7998ea_4 e = .matched ↔ backed check_f74f5f7998ea_4 e :=
  matched_iff check_f74f5f7998ea_4 e
example : tests check_f74f5f7998ea_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文节选
第六条（节选）　森林公园管理机构依法可以接受国（境）内外组织和个人的捐赠，
同一记录可选事项核对
-/
def check_cc1afb0255c4_6 : Rule :=
  ⟨"森林公园管理机构依法可以", true, .actUndergo, "国（境）内外组织和个人的捐赠"⟩
theorem rule_cc1afb0255c4_6 (e : Evidence) :
    review check_cc1afb0255c4_6 e = .matched ↔ backed check_cc1afb0255c4_6 e :=
  matched_iff check_cc1afb0255c4_6 e
example : tests check_cc1afb0255c4_6 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
