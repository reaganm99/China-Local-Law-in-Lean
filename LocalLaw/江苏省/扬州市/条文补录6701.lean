import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第六十八条（节选）　常务委员会应当健全公众意见采纳情况反馈机制，
同一记录办理事项核对
-/
def check_3416fc61315e_68 : Rule :=
  ⟨"常务委员会应当", false, .actStrengthen, "公众意见采纳情况反馈机制"⟩
theorem rule_3416fc61315e_68 (e : Evidence) :
    review check_3416fc61315e_68 e = .matched ↔ backed check_3416fc61315e_68 e :=
  matched_iff check_3416fc61315e_68 e
example : tests check_3416fc61315e_68 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第二十四条（节选）　考古发掘单位开展考古调查、勘探、发掘活动，应当遵守考古技术规范和扬尘污染防治要求，
同一记录办理事项核对
-/
def check_6a78c034ec17_24 : Rule :=
  ⟨"考古发掘单位开展考古调查、勘探、发掘活动，应当", false, .actObserve, "考古技术规范和扬尘污染防治要求"⟩
theorem rule_6a78c034ec17_24 (e : Evidence) :
    review check_6a78c034ec17_24 e = .matched ↔ backed check_6a78c034ec17_24 e :=
  matched_iff check_6a78c034ec17_24 e
example : tests check_6a78c034ec17_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第三十七条（节选）　市民观察团等志愿服务组织和志愿者开展志愿服务工作，有关单位应当提供便利及保障。
同一记录办理事项核对
-/
def check_8833c3937c2f_37 : Rule :=
  ⟨"市民观察团等志愿服务组织和志愿者开展志愿服务工作，有关单位应当", false, .actSupply, "便利及保障"⟩
theorem rule_8833c3937c2f_37 (e : Evidence) :
    review check_8833c3937c2f_37 e = .matched ↔ backed check_8833c3937c2f_37 e :=
  matched_iff check_8833c3937c2f_37 e
example : tests check_8833c3937c2f_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第九条（节选）　跨行政区域的河道应当建立联合河长制，
同一记录办理事项核对
-/
def check_dbd6dfd775c8_9 : Rule :=
  ⟨"跨行政区域的河道应当", false, .actBuild, "联合河长制"⟩
theorem rule_dbd6dfd775c8_9 (e : Evidence) :
    review check_dbd6dfd775c8_9 e = .matched ↔ backed check_dbd6dfd775c8_9 e :=
  matched_iff check_dbd6dfd775c8_9 e
example : tests check_dbd6dfd775c8_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_1085ac98ba93_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_1085ac98ba93_3 (e : Evidence) :
    review check_1085ac98ba93_3 e = .matched ↔ backed check_1085ac98ba93_3 e :=
  matched_iff check_1085ac98ba93_3 e
example : tests check_1085ac98ba93_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第二十五条（节选）　候车室、候船室、候机室和不实行对号入座的公共交通工具应当设置老年人席位。
同一记录办理事项核对
-/
def check_cf29c02bb1a5_25 : Rule :=
  ⟨"候车室、候船室、候机室和不实行对号入座的公共交通工具应当", false, .actSetUp, "老年人席位"⟩
theorem rule_cf29c02bb1a5_25 (e : Evidence) :
    review check_cf29c02bb1a5_25 e = .matched ↔ backed check_cf29c02bb1a5_25 e :=
  matched_iff check_cf29c02bb1a5_25 e
example : tests check_cf29c02bb1a5_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
