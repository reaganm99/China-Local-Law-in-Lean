import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第三十六条（节选）　专门委员会审议法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_344d81a25f43_36 : Rule :=
  ⟨"专门委员会审议法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_344d81a25f43_36 (e : Evidence) :
    review check_344d81a25f43_36 e = .matched ↔ backed check_344d81a25f43_36 e :=
  matched_iff check_344d81a25f43_36 e
example : tests check_344d81a25f43_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第十二条（节选）　父母或者其他监护人应当参加政府提供的科学家庭教育相关培训，
同一记录办理事项核对
-/
def check_6181c52bb955_12 : Rule :=
  ⟨"父母或者其他监护人应当", false, .actAttend, "政府提供的科学家庭教育相关培训"⟩
theorem rule_6181c52bb955_12 (e : Evidence) :
    review check_6181c52bb955_12 e = .matched ↔ backed check_6181c52bb955_12 e :=
  matched_iff check_6181c52bb955_12 e
example : tests check_6181c52bb955_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第十七条（节选）　哈达铺红军长征旧址内的文物建筑物、历史建筑物、藏品和有关设施应当明确保护管理责任人，
同一记录办理事项核对
-/
def check_df932d460ccb_17 : Rule :=
  ⟨"哈达铺红军长征旧址内的文物建筑物、历史建筑物、藏品和有关设施应当", false, .actSpecify, "保护管理责任人"⟩
theorem rule_df932d460ccb_17 (e : Evidence) :
    review check_df932d460ccb_17 e = .matched ↔ backed check_df932d460ccb_17 e :=
  matched_iff check_df932d460ccb_17 e
example : tests check_df932d460ccb_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第二十一条（节选）　哈达铺红军长征旧址内从事经营活动的任何组织或者个人，应当遵守法律、法规相关规定，
同一记录办理事项核对
-/
def check_df932d460ccb_21 : Rule :=
  ⟨"哈达铺红军长征旧址内从事经营活动的任何组织或者个人，应当", false, .actObserve, "法律、法规相关规定"⟩
theorem rule_df932d460ccb_21 (e : Evidence) :
    review check_df932d460ccb_21 e = .matched ↔ backed check_df932d460ccb_21 e :=
  matched_iff check_df932d460ccb_21 e
example : tests check_df932d460ccb_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
