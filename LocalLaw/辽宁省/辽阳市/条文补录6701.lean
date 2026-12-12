import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第二十三条（节选）　在考古发掘中，发现具有重大历史、艺术、科学价值的古遗址、古墓葬，需要实施原址保护的，应当实施原址保护。
同一记录办理事项核对
-/
def check_43395950b01d_23 : Rule :=
  ⟨"在考古发掘中，发现具有重大历史、艺术、科学价值的古遗址、古墓葬，需要实施原址保护的，应当", false, .actApply, "原址保护"⟩
theorem rule_43395950b01d_23 (e : Evidence) :
    review check_43395950b01d_23 e = .matched ↔ backed check_43395950b01d_23 e :=
  matched_iff check_43395950b01d_23 e
example : tests check_43395950b01d_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_4aa6790e2e10_31 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_4aa6790e2e10_31 (e : Evidence) :
    review check_4aa6790e2e10_31 e = .matched ↔ backed check_4aa6790e2e10_31 e :=
  matched_iff check_4aa6790e2e10_31 e
example : tests check_4aa6790e2e10_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第三条（节选）　旅游业发展应当遵循社会效益、经济效益和生态效益相统一原则，
同一记录办理事项核对
-/
def check_a1555adecda5_3 : Rule :=
  ⟨"旅游业发展应当", false, .actFollow, "社会效益、经济效益和生态效益相统一原则"⟩
theorem rule_a1555adecda5_3 (e : Evidence) :
    review check_a1555adecda5_3 e = .matched ↔ backed check_a1555adecda5_3 e :=
  matched_iff check_a1555adecda5_3 e
example : tests check_a1555adecda5_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
