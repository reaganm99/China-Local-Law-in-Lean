import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第四条（节选）　万峰湖保护与发展应当遵循生态优先、绿色发展，
同一记录办理事项核对
-/
def check_4495c8815c41_4 : Rule :=
  ⟨"万峰湖保护与发展应当", false, .actFollow, "生态优先、绿色发展"⟩
theorem rule_4495c8815c41_4 (e : Evidence) :
    review check_4495c8815c41_4 e = .matched ↔ backed check_4495c8815c41_4 e :=
  matched_iff check_4495c8815c41_4 e
example : tests check_4495c8815c41_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第四条（节选）　市人民代表大会及其常务委员会的立法应当遵循《中华人民共和国立法法》确立的基本原则，
同一记录办理事项核对
-/
def check_79d7e9ae22cb_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会的立法应当", false, .actFollow, "《中华人民共和国立法法》确立的基本原则"⟩
theorem rule_79d7e9ae22cb_4 (e : Evidence) :
    review check_79d7e9ae22cb_4 e = .matched ↔ backed check_79d7e9ae22cb_4 e :=
  matched_iff check_79d7e9ae22cb_4 e
example : tests check_79d7e9ae22cb_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第七十一条（节选）　市人大常委会应当健全公众意见采纳情况反馈机制，
同一记录办理事项核对
-/
def check_79d7e9ae22cb_71 : Rule :=
  ⟨"市人大常委会应当", false, .actStrengthen, "公众意见采纳情况反馈机制"⟩
theorem rule_79d7e9ae22cb_71 (e : Evidence) :
    review check_79d7e9ae22cb_71 e = .matched ↔ backed check_79d7e9ae22cb_71 e :=
  matched_iff check_79d7e9ae22cb_71 e
example : tests check_79d7e9ae22cb_71 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第三条（节选）　城市管理综合行政执法应当遵循合法、公正、公开、及时的原则，
同一记录办理事项核对
-/
def check_41f9608dc501_3 : Rule :=
  ⟨"城市管理综合行政执法应当", false, .actFollow, "合法、公正、公开、及时的原则"⟩
theorem rule_41f9608dc501_3 (e : Evidence) :
    review check_41f9608dc501_3 e = .matched ↔ backed check_41f9608dc501_3 e :=
  matched_iff check_41f9608dc501_3 e
example : tests check_41f9608dc501_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《曲靖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ab68adb3448
原文节选
第十条（节选）　国家机关、企事业单位、人民团体、其他社会组织和基层群众性自治组织、公民应当遵守文明行为规范，
同一记录办理事项核对
-/
def check_d9f392250866_10 : Rule :=
  ⟨"国家机关、企事业单位、人民团体、其他社会组织和基层群众性自治组织、公民应当", false, .actObserve, "文明行为规范"⟩
theorem rule_d9f392250866_10 (e : Evidence) :
    review check_d9f392250866_10 e = .matched ↔ backed check_d9f392250866_10 e :=
  matched_iff check_d9f392250866_10 e
example : tests check_d9f392250866_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第十四条（节选）　河湖岸线应当划定外缘边界线，
同一记录办理事项核对
-/
def check_619024c77c1d_14 : Rule :=
  ⟨"河湖岸线应当", false, .actDemarcate, "外缘边界线"⟩
theorem rule_619024c77c1d_14 (e : Evidence) :
    review check_619024c77c1d_14 e = .matched ↔ backed check_619024c77c1d_14 e :=
  matched_iff check_619024c77c1d_14 e
example : tests check_619024c77c1d_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第十六条（节选）　红色资源应当明确保护责任人，
同一记录办理事项核对
-/
def check_aa0101900a5b_16 : Rule :=
  ⟨"红色资源应当", false, .actSpecify, "保护责任人"⟩
theorem rule_aa0101900a5b_16 (e : Evidence) :
    review check_aa0101900a5b_16 e = .matched ↔ backed check_aa0101900a5b_16 e :=
  matched_iff check_aa0101900a5b_16 e
example : tests check_aa0101900a5b_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
