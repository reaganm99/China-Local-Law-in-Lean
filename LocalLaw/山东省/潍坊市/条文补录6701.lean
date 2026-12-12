import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第三十四条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_644c50a64345_34 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_644c50a64345_34 (e : Evidence) :
    review check_644c50a64345_34 e = .matched ↔ backed check_644c50a64345_34 e :=
  matched_iff check_644c50a64345_34 e
example : tests check_644c50a64345_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第三条（节选）　城市绿化应当遵循以人为本、生态优先，
同一记录办理事项核对
-/
def check_4dd4e4997210_3 : Rule :=
  ⟨"城市绿化应当", false, .actFollow, "以人为本、生态优先"⟩
theorem rule_4dd4e4997210_3 (e : Evidence) :
    review check_4dd4e4997210_3 e = .matched ↔ backed check_4dd4e4997210_3 e :=
  matched_iff check_4dd4e4997210_3 e
example : tests check_4dd4e4997210_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第七条（节选）　文化和旅游部门和教育、民政、自然资源和规划、住房城乡建设、民族宗教等部门以及新闻媒体应当开展文物保护宣传教育，
同一记录办理事项核对
-/
def check_5ff8c5397f83_7 : Rule :=
  ⟨"文化和旅游部门和教育、民政、自然资源和规划、住房城乡建设、民族宗教等部门以及新闻媒体应当", false, .actCarryOut, "文物保护宣传教育"⟩
theorem rule_5ff8c5397f83_7 (e : Evidence) :
    review check_5ff8c5397f83_7 e = .matched ↔ backed check_5ff8c5397f83_7 e :=
  matched_iff check_5ff8c5397f83_7 e
example : tests check_5ff8c5397f83_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第三条（节选）　海绵城市建设应当遵循生态优先、自然循环，
同一记录办理事项核对
-/
def check_4d56495935c9_3 : Rule :=
  ⟨"海绵城市建设应当", false, .actFollow, "生态优先、自然循环"⟩
theorem rule_4d56495935c9_3 (e : Evidence) :
    review check_4d56495935c9_3 e = .matched ↔ backed check_4d56495935c9_3 e :=
  matched_iff check_4d56495935c9_3 e
example : tests check_4d56495935c9_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第五十七条（节选）　专业经营单位委托物业服务人代收费用的，应当签订委托代收合同，
同一记录办理事项核对
-/
def check_979647aa11db_57 : Rule :=
  ⟨"专业经营单位委托物业服务人代收费用的，应当", false, .actSign, "委托代收合同"⟩
theorem rule_979647aa11db_57 (e : Evidence) :
    review check_979647aa11db_57 e = .matched ↔ backed check_979647aa11db_57 e :=
  matched_iff check_979647aa11db_57 e
example : tests check_979647aa11db_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
