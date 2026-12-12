import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第四十一条（节选）　常务委员会会议审议地方性法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_0bcc604ae9f4_41 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_0bcc604ae9f4_41 (e : Evidence) :
    review check_0bcc604ae9f4_41 e = .matched ↔ backed check_0bcc604ae9f4_41 e :=
  matched_iff check_0bcc604ae9f4_41 e
example : tests check_0bcc604ae9f4_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第十六条（节选）　每年新增土地应当安排一定比例的土地专项指标，
同一记录办理事项核对
-/
def check_f29c50d73e8b_16 : Rule :=
  ⟨"每年新增土地应当", false, .actArrange, "一定比例的土地专项指标"⟩
theorem rule_f29c50d73e8b_16 (e : Evidence) :
    review check_f29c50d73e8b_16 e = .matched ↔ backed check_f29c50d73e8b_16 e :=
  matched_iff check_f29c50d73e8b_16 e
example : tests check_f29c50d73e8b_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第十条（节选）　每年10月为本市敬老宣传月，各级党政机关、企业事业单位、社会组织应当开展敬老爱老活动，
同一记录办理事项核对
-/
def check_55da72512b7b_10 : Rule :=
  ⟨"每年10月为本市敬老宣传月，各级党政机关、企业事业单位、社会组织应当", false, .actCarryOut, "敬老爱老活动"⟩
theorem rule_55da72512b7b_10 (e : Evidence) :
    review check_55da72512b7b_10 e = .matched ↔ backed check_55da72512b7b_10 e :=
  matched_iff check_55da72512b7b_10 e
example : tests check_55da72512b7b_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第三十九条（节选）　拆迁工地应当设置拆迁围挡，
同一记录办理事项核对
-/
def check_326ad5b7b7fa_39 : Rule :=
  ⟨"拆迁工地应当", false, .actSetUp, "拆迁围挡"⟩
theorem rule_326ad5b7b7fa_39 (e : Evidence) :
    review check_326ad5b7b7fa_39 e = .matched ↔ backed check_326ad5b7b7fa_39 e :=
  matched_iff check_326ad5b7b7fa_39 e
example : tests check_326ad5b7b7fa_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第四条（节选）　家政服务活动应当遵循自愿平等、诚实守信、安全方便的原则。
同一记录办理事项核对
-/
def check_fe5edb0236a4_4 : Rule :=
  ⟨"家政服务活动应当", false, .actFollow, "自愿平等、诚实守信、安全方便的原则"⟩
theorem rule_fe5edb0236a4_4 (e : Evidence) :
    review check_fe5edb0236a4_4 e = .matched ↔ backed check_fe5edb0236a4_4 e :=
  matched_iff check_fe5edb0236a4_4 e
example : tests check_fe5edb0236a4_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
