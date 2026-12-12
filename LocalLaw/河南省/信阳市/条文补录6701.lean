import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第三条（节选）　本市城市排水应当遵循生态优先、统筹规划、建管并重、保障安全、综合利用的原则，
同一记录办理事项核对
-/
def check_667813961dc9_3 : Rule :=
  ⟨"本市城市排水应当", false, .actFollow, "生态优先、统筹规划、建管并重、保障安全、综合利用的原则"⟩
theorem rule_667813961dc9_3 (e : Evidence) :
    review check_667813961dc9_3 e = .matched ↔ backed check_667813961dc9_3 e :=
  matched_iff check_667813961dc9_3 e
example : tests check_667813961dc9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第十五条（节选）　市、县、区政务服务中心应当设置二十四小时自助服务区。
同一记录办理事项核对
-/
def check_1b4553b9c3f5_15 : Rule :=
  ⟨"市、县、区政务服务中心应当", false, .actSetUp, "二十四小时自助服务区"⟩
theorem rule_1b4553b9c3f5_15 (e : Evidence) :
    review check_1b4553b9c3f5_15 e = .matched ↔ backed check_1b4553b9c3f5_15 e :=
  matched_iff check_1b4553b9c3f5_15 e
example : tests check_1b4553b9c3f5_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第二十九条（节选）　政务服务中心、便民服务中心应当设置帮办代办窗口，
同一记录办理事项核对
-/
def check_1b4553b9c3f5_29 : Rule :=
  ⟨"政务服务中心、便民服务中心应当", false, .actSetUp, "帮办代办窗口"⟩
theorem rule_1b4553b9c3f5_29 (e : Evidence) :
    review check_1b4553b9c3f5_29 e = .matched ↔ backed check_1b4553b9c3f5_29 e :=
  matched_iff check_1b4553b9c3f5_29 e
example : tests check_1b4553b9c3f5_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第三十五条（节选）　市、县、区政务服务中心应当设置专门窗口，
同一记录办理事项核对
-/
def check_1b4553b9c3f5_35 : Rule :=
  ⟨"市、县、区政务服务中心应当", false, .actSetUp, "专门窗口"⟩
theorem rule_1b4553b9c3f5_35 (e : Evidence) :
    review check_1b4553b9c3f5_35 e = .matched ↔ backed check_1b4553b9c3f5_35 e :=
  matched_iff check_1b4553b9c3f5_35 e
example : tests check_1b4553b9c3f5_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第二十一条（节选）　不可移动红色资源应当实施原址保护，
同一记录办理事项核对
-/
def check_9d14e8868137_21 : Rule :=
  ⟨"不可移动红色资源应当", false, .actApply, "原址保护"⟩
theorem rule_9d14e8868137_21 (e : Evidence) :
    review check_9d14e8868137_21 e = .matched ↔ backed check_9d14e8868137_21 e :=
  matched_iff check_9d14e8868137_21 e
example : tests check_9d14e8868137_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
