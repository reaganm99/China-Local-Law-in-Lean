import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第四十条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_30daabc5cd8f_40 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_30daabc5cd8f_40 (e : Evidence) :
    review check_30daabc5cd8f_40 e = .matched ↔ backed check_30daabc5cd8f_40 e :=
  matched_iff check_30daabc5cd8f_40 e
example : tests check_30daabc5cd8f_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第六条（节选）　市、县级人民政府及其有关部门，乡（镇）人民政府、街道办事处应当开展畜禽、水产养殖污染防治的法律法规普法宣传，
同一记录办理事项核对
-/
def check_5e7772b01814_6 : Rule :=
  ⟨"市、县级人民政府及其有关部门，乡（镇）人民政府、街道办事处应当", false, .actCarryOut, "畜禽、水产养殖污染防治的法律法规普法宣传"⟩
theorem rule_5e7772b01814_6 (e : Evidence) :
    review check_5e7772b01814_6 e = .matched ↔ backed check_5e7772b01814_6 e :=
  matched_iff check_5e7772b01814_6 e
example : tests check_5e7772b01814_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
