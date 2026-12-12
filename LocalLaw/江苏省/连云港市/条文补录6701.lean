import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第二十二条（节选）　养犬人是养犬管理的责任主体，饲养犬只应当遵守有关法律、法规，
同一记录办理事项核对
-/
def check_16c8fa65eeb1_22 : Rule :=
  ⟨"养犬人是养犬管理的责任主体，饲养犬只应当", false, .actObserve, "有关法律、法规"⟩
theorem rule_16c8fa65eeb1_22 (e : Evidence) :
    review check_16c8fa65eeb1_22 e = .matched ↔ backed check_16c8fa65eeb1_22 e :=
  matched_iff check_16c8fa65eeb1_22 e
example : tests check_16c8fa65eeb1_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第七条（节选）　报刊、广播、电视、网络等新闻媒体，应当开展残疾人权益保护、爱心助残、创业就业先进事迹等方面的公益宣传。
同一记录办理事项核对
-/
def check_7040f54ed273_7 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体，应当", false, .actCarryOut, "残疾人权益保护、爱心助残、创业就业先进事迹等方面的公益宣传"⟩
theorem rule_7040f54ed273_7 (e : Evidence) :
    review check_7040f54ed273_7 e = .matched ↔ backed check_7040f54ed273_7 e :=
  matched_iff check_7040f54ed273_7 e
example : tests check_7040f54ed273_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第二十条（节选）　在节假日等客流高峰时段，电梯使用单位应当安排专人值守，
同一记录办理事项核对
-/
def check_27f5de6fba15_20 : Rule :=
  ⟨"在节假日等客流高峰时段，电梯使用单位应当", false, .actArrange, "专人值守"⟩
theorem rule_27f5de6fba15_20 (e : Evidence) :
    review check_27f5de6fba15_20 e = .matched ↔ backed check_27f5de6fba15_20 e :=
  matched_iff check_27f5de6fba15_20 e
example : tests check_27f5de6fba15_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第七条（节选）　石刻所在地的景区景点、公园、宗教活动场所等的经营管理者，应当建立石刻安全责任制度，
同一记录办理事项核对
-/
def check_8d82ef973d90_7 : Rule :=
  ⟨"石刻所在地的景区景点、公园、宗教活动场所等的经营管理者，应当", false, .actBuild, "石刻安全责任制度"⟩
theorem rule_8d82ef973d90_7 (e : Evidence) :
    review check_8d82ef973d90_7 e = .matched ↔ backed check_8d82ef973d90_7 e :=
  matched_iff check_8d82ef973d90_7 e
example : tests check_8d82ef973d90_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第十六条（节选）　市、县（区）文物行政主管部门应当完善东连岛东海琅琊郡界域刻石的物防设施，
同一记录办理事项核对
-/
def check_8d82ef973d90_16 : Rule :=
  ⟨"市、县（区）文物行政主管部门应当", false, .actImprove, "东连岛东海琅琊郡界域刻石的物防设施"⟩
theorem rule_8d82ef973d90_16 (e : Evidence) :
    review check_8d82ef973d90_16 e = .matched ↔ backed check_8d82ef973d90_16 e :=
  matched_iff check_8d82ef973d90_16 e
example : tests check_8d82ef973d90_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
