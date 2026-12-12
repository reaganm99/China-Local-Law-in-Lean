import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第三条（节选）　地方立法应当遵循宪法的基本原则，
同一记录办理事项核对
-/
def check_6fd0924362eb_3 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "宪法的基本原则"⟩
theorem rule_6fd0924362eb_3 (e : Evidence) :
    review check_6fd0924362eb_3 e = .matched ↔ backed check_6fd0924362eb_3 e :=
  matched_iff check_6fd0924362eb_3 e
example : tests check_6fd0924362eb_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第四十条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_6fd0924362eb_40 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_6fd0924362eb_40 (e : Evidence) :
    review check_6fd0924362eb_40 e = .matched ↔ backed check_6fd0924362eb_40 e :=
  matched_iff check_6fd0924362eb_40 e
example : tests check_6fd0924362eb_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第九条（节选）　市、县（区）人民政府及有关部门、社会团体、行业协会、新闻媒体等，应当开展大气污染防治法治宣传教育，
同一记录办理事项核对
-/
def check_5ab7482024a3_9 : Rule :=
  ⟨"市、县（区）人民政府及有关部门、社会团体、行业协会、新闻媒体等，应当", false, .actCarryOut, "大气污染防治法治宣传教育"⟩
theorem rule_5ab7482024a3_9 (e : Evidence) :
    review check_5ab7482024a3_9 e = .matched ↔ backed check_5ab7482024a3_9 e :=
  matched_iff check_5ab7482024a3_9 e
example : tests check_5ab7482024a3_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第二十四条（节选）　空调外机应当采取隐蔽方式放置。
同一记录办理事项核对
-/
def check_97d3876da6a5_24 : Rule :=
  ⟨"空调外机应当", false, .actTake, "隐蔽方式放置"⟩
theorem rule_97d3876da6a5_24 (e : Evidence) :
    review check_97d3876da6a5_24 e = .matched ↔ backed check_97d3876da6a5_24 e :=
  matched_iff check_97d3876da6a5_24 e
example : tests check_97d3876da6a5_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第十四条（节选）　黑龙滩水库城镇规划区应当开展雨污分流管网改造，
同一记录办理事项核对
-/
def check_1b8df62c3d2f_14 : Rule :=
  ⟨"黑龙滩水库城镇规划区应当", false, .actCarryOut, "雨污分流管网改造"⟩
theorem rule_1b8df62c3d2f_14 (e : Evidence) :
    review check_1b8df62c3d2f_14 e = .matched ↔ backed check_1b8df62c3d2f_14 e :=
  matched_iff check_1b8df62c3d2f_14 e
example : tests check_1b8df62c3d2f_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
