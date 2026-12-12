import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第七十九条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_a4984693d1e8_79 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_a4984693d1e8_79 (e : Evidence) :
    review check_a4984693d1e8_79 e = .matched ↔ backed check_a4984693d1e8_79 e :=
  matched_iff check_a4984693d1e8_79 e
example : tests check_a4984693d1e8_79 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第三条（节选）　城市供水用水应当遵循开发与保护水源相结合、保障供水与水质安全相结合、计划用水与节约用水相结合的原则，
同一记录办理事项核对
-/
def check_5800c291cb21_3 : Rule :=
  ⟨"城市供水用水应当", false, .actFollow, "开发与保护水源相结合、保障供水与水质安全相结合、计划用水与节约用水相结合的原则"⟩
theorem rule_5800c291cb21_3 (e : Evidence) :
    review check_5800c291cb21_3 e = .matched ↔ backed check_5800c291cb21_3 e :=
  matched_iff check_5800c291cb21_3 e
example : tests check_5800c291cb21_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第四条（节选）　古堡群保护应当遵循整体保护、抢救第一、活态传承、合理利用、政府主导、社会参与的原则。
同一记录办理事项核对
-/
def check_ac4325271650_4 : Rule :=
  ⟨"古堡群保护应当", false, .actFollow, "整体保护、抢救第一、活态传承、合理利用、政府主导、社会参与的原则"⟩
theorem rule_ac4325271650_4 (e : Evidence) :
    review check_ac4325271650_4 e = .matched ↔ backed check_ac4325271650_4 e :=
  matched_iff check_ac4325271650_4 e
example : tests check_ac4325271650_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第五条（节选）　泉域水资源保护工作应当遵循生态优先、绿色发展，
同一记录办理事项核对
-/
def check_9391715c42a3_5 : Rule :=
  ⟨"泉域水资源保护工作应当", false, .actFollow, "生态优先、绿色发展"⟩
theorem rule_9391715c42a3_5 (e : Evidence) :
    review check_9391715c42a3_5 e = .matched ↔ backed check_9391715c42a3_5 e :=
  matched_iff check_9391715c42a3_5 e
example : tests check_9391715c42a3_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第二十九条（节选）　市、县（市、区）应当建立不文明行为信用惩戒和公开曝光制度。
同一记录办理事项核对
-/
def check_e810d1c5a589_29 : Rule :=
  ⟨"市、县（市、区）应当", false, .actBuild, "不文明行为信用惩戒和公开曝光制度"⟩
theorem rule_e810d1c5a589_29 (e : Evidence) :
    review check_e810d1c5a589_29 e = .matched ↔ backed check_e810d1c5a589_29 e :=
  matched_iff check_e810d1c5a589_29 e
example : tests check_e810d1c5a589_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第二十八条（节选）　实行政府定价、政府指导价的公共停车场、道路临时停车泊位应当设置一定时长的免费停放时间。
同一记录办理事项核对
-/
def check_75f9b2eea2da_28 : Rule :=
  ⟨"实行政府定价、政府指导价的公共停车场、道路临时停车泊位应当", false, .actSetUp, "一定时长的免费停放时间"⟩
theorem rule_75f9b2eea2da_28 (e : Evidence) :
    review check_75f9b2eea2da_28 e = .matched ↔ backed check_75f9b2eea2da_28 e :=
  matched_iff check_75f9b2eea2da_28 e
example : tests check_75f9b2eea2da_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第二十八条（节选）　民宿经营者应当落实污水处理相关规定，
同一记录办理事项核对
-/
def check_2f93ba61a67d_28 : Rule :=
  ⟨"民宿经营者应当", false, .actImplement, "污水处理相关规定"⟩
theorem rule_2f93ba61a67d_28 (e : Evidence) :
    review check_2f93ba61a67d_28 e = .matched ↔ backed check_2f93ba61a67d_28 e :=
  matched_iff check_2f93ba61a67d_28 e
example : tests check_2f93ba61a67d_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第二十七条（节选）　已设立但未实现污水集中处理的开发区或者集聚区，应当制定改造规划，
同一记录办理事项核对
-/
def check_597826c4111f_27 : Rule :=
  ⟨"已设立但未实现污水集中处理的开发区或者集聚区，应当", false, .actMake, "改造规划"⟩
theorem rule_597826c4111f_27 (e : Evidence) :
    review check_597826c4111f_27 e = .matched ↔ backed check_597826c4111f_27 e :=
  matched_iff check_597826c4111f_27 e
example : tests check_597826c4111f_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第三条（节选）　海绵城市建设应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_018d9e7c0ba6_3 : Rule :=
  ⟨"海绵城市建设应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_018d9e7c0ba6_3 (e : Evidence) :
    review check_018d9e7c0ba6_3 e = .matched ↔ backed check_018d9e7c0ba6_3 e :=
  matched_iff check_018d9e7c0ba6_3 e
example : tests check_018d9e7c0ba6_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第四条（节选）　电动车的管理应当遵循协同共治、保障安全、方便群众、教育与处罚相结合的原则。
同一记录办理事项核对
-/
def check_148d9875ddd9_4 : Rule :=
  ⟨"电动车的管理应当", false, .actFollow, "协同共治、保障安全、方便群众、教育与处罚相结合的原则"⟩
theorem rule_148d9875ddd9_4 (e : Evidence) :
    review check_148d9875ddd9_4 e = .matched ↔ backed check_148d9875ddd9_4 e :=
  matched_iff check_148d9875ddd9_4 e
example : tests check_148d9875ddd9_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
