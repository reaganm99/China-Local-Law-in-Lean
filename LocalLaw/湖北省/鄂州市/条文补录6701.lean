import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第九条（节选）　编制户外广告设置专项规划和技术规范，应当采取听证会、论证会、座谈会等形式广泛听取意见。
同一记录办理事项核对
-/
def check_4cf09c1a358b_9 : Rule :=
  ⟨"编制户外广告设置专项规划和技术规范，应当", false, .actTake, "听证会、论证会、座谈会等形式广泛听取意见"⟩
theorem rule_4cf09c1a358b_9 (e : Evidence) :
    review check_4cf09c1a358b_9 e = .matched ↔ backed check_4cf09c1a358b_9 e :=
  matched_iff check_4cf09c1a358b_9 e
example : tests check_4cf09c1a358b_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
