import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_66e50e816a9c_39 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_66e50e816a9c_39 (e : Evidence) :
    review check_66e50e816a9c_39 e = .matched ↔ backed check_66e50e816a9c_39 e :=
  matched_iff check_66e50e816a9c_39 e
example : tests check_66e50e816a9c_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第十三条（节选）　森林防火期内，对无民事行为能力人、限制民事行为能力人负有监护职责的单位和个人，应当履行监护职责，
同一记录办理事项核对
-/
def check_05dff3cf953a_13 : Rule :=
  ⟨"森林防火期内，对无民事行为能力人、限制民事行为能力人负有监护职责的单位和个人，应当", false, .actFulfill, "监护职责"⟩
theorem rule_05dff3cf953a_13 (e : Evidence) :
    review check_05dff3cf953a_13 e = .matched ↔ backed check_05dff3cf953a_13 e :=
  matched_iff check_05dff3cf953a_13 e
example : tests check_05dff3cf953a_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《锦州市违法建设治理规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7
原文节选
第一条（节选）　在我市行政区域内开展违法建设治理活动，应当遵守《中华人民共和国城乡规划法》等相关法律、法规和本规定。
同一记录办理事项核对
-/
def check_51c1307cb046_1 : Rule :=
  ⟨"在我市行政区域内开展违法建设治理活动，应当", false, .actObserve, "《中华人民共和国城乡规划法》等相关法律、法规和本规定"⟩
theorem rule_51c1307cb046_1 (e : Evidence) :
    review check_51c1307cb046_1 e = .matched ↔ backed check_51c1307cb046_1 e :=
  matched_iff check_51c1307cb046_1 e
example : tests check_51c1307cb046_1 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
