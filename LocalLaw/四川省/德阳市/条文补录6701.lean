import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第四十四条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_bf0f55f0c6b3_44 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_bf0f55f0c6b3_44 (e : Evidence) :
    review check_bf0f55f0c6b3_44 e = .matched ↔ backed check_bf0f55f0c6b3_44 e :=
  matched_iff check_bf0f55f0c6b3_44 e
example : tests check_bf0f55f0c6b3_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第六十条（节选）　常务委员会应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_bf0f55f0c6b3_60 : Rule :=
  ⟨"常务委员会应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_bf0f55f0c6b3_60 (e : Evidence) :
    review check_bf0f55f0c6b3_60 e = .matched ↔ backed check_bf0f55f0c6b3_60 e :=
  matched_iff check_bf0f55f0c6b3_60 e
example : tests check_bf0f55f0c6b3_60 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第十六条（节选）　市和区（市、县）人民政府及其有关部门应当落实外商投资准入前国民待遇加负面清单管理制度，
同一记录办理事项核对
-/
def check_493a3e7989c6_16 : Rule :=
  ⟨"市和区（市、县）人民政府及其有关部门应当", false, .actImplement, "外商投资准入前国民待遇加负面清单管理制度"⟩
theorem rule_493a3e7989c6_16 (e : Evidence) :
    review check_493a3e7989c6_16 e = .matched ↔ backed check_493a3e7989c6_16 e :=
  matched_iff check_493a3e7989c6_16 e
example : tests check_493a3e7989c6_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第九条（节选）　市和区（市、县）人民政府及有关部门、社会团体、学校、新闻媒体等，应当开展大气污染防治法治宣传教育，
同一记录办理事项核对
-/
def check_2f28138581ab_9 : Rule :=
  ⟨"市和区（市、县）人民政府及有关部门、社会团体、学校、新闻媒体等，应当", false, .actCarryOut, "大气污染防治法治宣传教育"⟩
theorem rule_2f28138581ab_9 (e : Evidence) :
    review check_2f28138581ab_9 e = .matched ↔ backed check_2f28138581ab_9 e :=
  matched_iff check_2f28138581ab_9 e
example : tests check_2f28138581ab_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文节选
第七条（节选）　市和区（市、县）人民政府及其相关部门、新闻媒体等，应当开展海绵城市建设宣传，
同一记录办理事项核对
-/
def check_6807aac419f3_7 : Rule :=
  ⟨"市和区（市、县）人民政府及其相关部门、新闻媒体等，应当", false, .actCarryOut, "海绵城市建设宣传"⟩
theorem rule_6807aac419f3_7 (e : Evidence) :
    review check_6807aac419f3_7 e = .matched ↔ backed check_6807aac419f3_7 e :=
  matched_iff check_6807aac419f3_7 e
example : tests check_6807aac419f3_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
