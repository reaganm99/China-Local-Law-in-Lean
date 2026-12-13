import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第十六条（节选）　市、县（区）人民政府有关部门应当简化市场主体开办流程。
主语或事项与履行记录
-/
def check_e2b28ad575cd_16 : Rule :=
  ⟨"市、县（区）人民政府有关部门", .subject, "应当简化市场主体开办流程"⟩
theorem rule_e2b28ad575cd_16 (e : Evidence) :
    review check_e2b28ad575cd_16 e = .supports ↔ e.scope check_e2b28ad575cd_16.lead = .yes ∧
      e.subject check_e2b28ad575cd_16.lead = .yes ∧ frameMatches check_e2b28ad575cd_16 e = .yes ∧ e.excepted = .no ∧
      found check_e2b28ad575cd_16 e true = true ∧ found check_e2b28ad575cd_16 e false = false :=
  support_iff check_e2b28ad575cd_16 e
example : tests check_e2b28ad575cd_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第五十五条（节选）　本市应当加强与成都市、德阳市、眉山市交流合作，协同推进其他协商确定的合作事项。
主语或事项与履行记录
-/
def check_e2b28ad575cd_55 : Rule :=
  ⟨"本市", .subject, "应当加强与成都市、德阳市、眉山市交流合作，协同推进其他协商确定的合作事项"⟩
theorem rule_e2b28ad575cd_55 (e : Evidence) :
    review check_e2b28ad575cd_55 e = .supports ↔ e.scope check_e2b28ad575cd_55.lead = .yes ∧
      e.subject check_e2b28ad575cd_55.lead = .yes ∧ frameMatches check_e2b28ad575cd_55 e = .yes ∧ e.excepted = .no ∧
      found check_e2b28ad575cd_55 e true = true ∧ found check_e2b28ad575cd_55 e false = false :=
  support_iff check_e2b28ad575cd_55 e
example : tests check_e2b28ad575cd_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第十二条（节选）　装饰装修房屋过程中产生的建筑垃圾，应当按照管理责任人指定地点统一堆放。
主语或事项与履行记录
-/
def check_5652cb56fbaf_12 : Rule :=
  ⟨"装饰装修房屋过程中产生的建筑垃圾，", .subject, "应当按照管理责任人指定地点统一堆放"⟩
theorem rule_5652cb56fbaf_12 (e : Evidence) :
    review check_5652cb56fbaf_12 e = .supports ↔ e.scope check_5652cb56fbaf_12.lead = .yes ∧
      e.subject check_5652cb56fbaf_12.lead = .yes ∧ frameMatches check_5652cb56fbaf_12 e = .yes ∧ e.excepted = .no ∧
      found check_5652cb56fbaf_12 e true = true ∧ found check_5652cb56fbaf_12 e false = false :=
  support_iff check_5652cb56fbaf_12 e
example : tests check_5652cb56fbaf_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第六条（节选）　国家机关及其工作人员、人大代表、政协委员、教育工作者、公众人物等，应当在文明行为促进工作中发挥表率作用。
主语或事项与履行记录
-/
def check_8467c397cbfe_6 : Rule :=
  ⟨"国家机关及其工作人员、人大代表、政协委员、教育工作者、公众人物等，", .subject, "应当在文明行为促进工作中发挥表率作用"⟩
theorem rule_8467c397cbfe_6 (e : Evidence) :
    review check_8467c397cbfe_6 e = .supports ↔ e.scope check_8467c397cbfe_6.lead = .yes ∧
      e.subject check_8467c397cbfe_6.lead = .yes ∧ frameMatches check_8467c397cbfe_6 e = .yes ∧ e.excepted = .no ∧
      found check_8467c397cbfe_6 e true = true ∧ found check_8467c397cbfe_6 e false = false :=
  support_iff check_8467c397cbfe_6 e
example : tests check_8467c397cbfe_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第九条（节选）　公民应当积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献为主要内容的个人品德。
主语或事项与履行记录
-/
def check_8467c397cbfe_9 : Rule :=
  ⟨"公民", .subject, "应当积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献为主要内容的个人品德"⟩
theorem rule_8467c397cbfe_9 (e : Evidence) :
    review check_8467c397cbfe_9 e = .supports ↔ e.scope check_8467c397cbfe_9.lead = .yes ∧
      e.subject check_8467c397cbfe_9.lead = .yes ∧ frameMatches check_8467c397cbfe_9 e = .yes ∧ e.excepted = .no ∧
      found check_8467c397cbfe_9 e true = true ∧ found check_8467c397cbfe_9 e false = false :=
  support_iff check_8467c397cbfe_9 e
set_option maxRecDepth 4096 in
example : tests check_8467c397cbfe_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第十二条（节选）　村级河湖长应当在村（居）民中开展河湖保护宣传，增强村（居）民保护河湖的责任意识、法治意识和参与意识。
主语或事项与履行记录
-/
def check_5ac08cec1af6_12 : Rule :=
  ⟨"村级河湖长", .subject, "应当在村（居）民中开展河湖保护宣传，增强村（居）民保护河湖的责任意识、法治意识和参与意识"⟩
theorem rule_5ac08cec1af6_12 (e : Evidence) :
    review check_5ac08cec1af6_12 e = .supports ↔ e.scope check_5ac08cec1af6_12.lead = .yes ∧
      e.subject check_5ac08cec1af6_12.lead = .yes ∧ frameMatches check_5ac08cec1af6_12 e = .yes ∧ e.excepted = .no ∧
      found check_5ac08cec1af6_12 e true = true ∧ found check_5ac08cec1af6_12 e false = false :=
  support_iff check_5ac08cec1af6_12 e
example : tests check_5ac08cec1af6_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
