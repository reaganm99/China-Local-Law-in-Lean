import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《遵义市制止餐饮浪费行为办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a914bf88b2f84
原文节选
第十条（节选）　餐饮外卖服务经营者通过餐饮外卖平台提供服务的，应当遵守本办法第九条第一款第三项、第四项规定。
同一记录办理事项核对
-/
def check_ae4a7c487d4c_10 : Rule :=
  ⟨"餐饮外卖服务经营者通过餐饮外卖平台提供服务的，应当", false, .actObserve, "本办法第九条第一款第三项、第四项规定"⟩
theorem rule_ae4a7c487d4c_10 (e : Evidence) :
    review check_ae4a7c487d4c_10 e = .matched ↔ backed check_ae4a7c487d4c_10 e :=
  matched_iff check_ae4a7c487d4c_10 e
example : tests check_ae4a7c487d4c_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第六十六条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_125278d274f5_66 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_125278d274f5_66 (e : Evidence) :
    review check_125278d274f5_66 e = .matched ↔ backed check_125278d274f5_66 e :=
  matched_iff check_125278d274f5_66 e
example : tests check_125278d274f5_66 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第三条（节选）　城镇燃气安全管理应当遵循以人为本、生命至上，
同一记录办理事项核对
-/
def check_4d130ce14541_3 : Rule :=
  ⟨"城镇燃气安全管理应当", false, .actFollow, "以人为本、生命至上"⟩
theorem rule_4d130ce14541_3 (e : Evidence) :
    review check_4d130ce14541_3 e = .matched ↔ backed check_4d130ce14541_3 e :=
  matched_iff check_4d130ce14541_3 e
example : tests check_4d130ce14541_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第三十五条（节选）　进入海龙屯保护区域内开展讲解活动的导游、讲解员、旅游志愿者应当接受海龙屯管理机构提供的免费培训，
同一记录办理事项核对
-/
def check_8fba0bbacc4f_35 : Rule :=
  ⟨"进入海龙屯保护区域内开展讲解活动的导游、讲解员、旅游志愿者应当", false, .actUndergo, "海龙屯管理机构提供的免费培训"⟩
theorem rule_8fba0bbacc4f_35 (e : Evidence) :
    review check_8fba0bbacc4f_35 e = .matched ↔ backed check_8fba0bbacc4f_35 e :=
  matched_iff check_8fba0bbacc4f_35 e
example : tests check_8fba0bbacc4f_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第四十九条（节选）　输送、贮存污水或者其他废弃物应当采取防渗漏、防流失等措施。
同一记录办理事项核对
-/
def check_1c72648fcff6_49 : Rule :=
  ⟨"输送、贮存污水或者其他废弃物应当", false, .actTake, "防渗漏、防流失等措施"⟩
theorem rule_1c72648fcff6_49 (e : Evidence) :
    review check_1c72648fcff6_49 e = .matched ↔ backed check_1c72648fcff6_49 e :=
  matched_iff check_1c72648fcff6_49 e
example : tests check_1c72648fcff6_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第十条（节选）　红色文化遗存应当明确保护责任人，
同一记录办理事项核对
-/
def check_450d4ff73c7e_10 : Rule :=
  ⟨"红色文化遗存应当", false, .actSpecify, "保护责任人"⟩
theorem rule_450d4ff73c7e_10 (e : Evidence) :
    review check_450d4ff73c7e_10 e = .matched ↔ backed check_450d4ff73c7e_10 e :=
  matched_iff check_450d4ff73c7e_10 e
example : tests check_450d4ff73c7e_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
