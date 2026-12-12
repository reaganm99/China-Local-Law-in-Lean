import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文节选
第三十七条（节选）　生活垃圾处理实行收费制度，产生生活垃圾的单位和个人应当缴纳垃圾处理费。
同一记录办理事项核对
-/
def check_8c7b31f3f7b5_37 : Rule :=
  ⟨"生活垃圾处理实行收费制度，产生生活垃圾的单位和个人应当", false, .actPay, "垃圾处理费"⟩
theorem rule_8c7b31f3f7b5_37 (e : Evidence) :
    review check_8c7b31f3f7b5_37 e = .matched ↔ backed check_8c7b31f3f7b5_37 e :=
  matched_iff check_8c7b31f3f7b5_37 e
example : tests check_8c7b31f3f7b5_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第七条（节选）　全社会应当遵守殡葬管理法律、法规，
同一记录办理事项核对
-/
def check_2015f1aeed8e_7 : Rule :=
  ⟨"全社会应当", false, .actObserve, "殡葬管理法律、法规"⟩
theorem rule_2015f1aeed8e_7 (e : Evidence) :
    review check_2015f1aeed8e_7 e = .matched ↔ backed check_2015f1aeed8e_7 e :=
  matched_iff check_2015f1aeed8e_7 e
example : tests check_2015f1aeed8e_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》规定的立法原则，
同一记录办理事项核对
-/
def check_66c67b599b06_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》规定的立法原则"⟩
theorem rule_66c67b599b06_3 (e : Evidence) :
    review check_66c67b599b06_3 e = .matched ↔ backed check_66c67b599b06_3 e :=
  matched_iff check_66c67b599b06_3 e
example : tests check_66c67b599b06_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
