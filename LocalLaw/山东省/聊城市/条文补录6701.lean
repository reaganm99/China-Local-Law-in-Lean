import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第三十一条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_8cc1596624e5_31 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_8cc1596624e5_31 (e : Evidence) :
    review check_8cc1596624e5_31 e = .matched ↔ backed check_8cc1596624e5_31 e :=
  matched_iff check_8cc1596624e5_31 e
example : tests check_8cc1596624e5_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第五十条（节选）　城市道路绿化作业时应当采取有效措施控制扬尘，
同一记录办理事项核对
-/
def check_f51297b3b9c9_50 : Rule :=
  ⟨"城市道路绿化作业时应当", false, .actTake, "有效措施控制扬尘"⟩
theorem rule_f51297b3b9c9_50 (e : Evidence) :
    review check_f51297b3b9c9_50 e = .matched ↔ backed check_f51297b3b9c9_50 e :=
  matched_iff check_f51297b3b9c9_50 e
example : tests check_f51297b3b9c9_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第五十三条（节选）　烘干、晾晒畜禽粪便、动物皮毛等，应当采取防臭、防尘措施。
同一记录办理事项核对
-/
def check_f51297b3b9c9_53 : Rule :=
  ⟨"烘干、晾晒畜禽粪便、动物皮毛等，应当", false, .actTake, "防臭、防尘措施"⟩
theorem rule_f51297b3b9c9_53 (e : Evidence) :
    review check_f51297b3b9c9_53 e = .matched ↔ backed check_f51297b3b9c9_53 e :=
  matched_iff check_f51297b3b9c9_53 e
example : tests check_f51297b3b9c9_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第二十六条（节选）　在公共场所设置标语宣传品的，应当遵守法律、法规的相关规定，
同一记录办理事项核对
-/
def check_6686af0e959d_26 : Rule :=
  ⟨"在公共场所设置标语宣传品的，应当", false, .actObserve, "法律、法规的相关规定"⟩
theorem rule_6686af0e959d_26 (e : Evidence) :
    review check_6686af0e959d_26 e = .matched ↔ backed check_6686af0e959d_26 e :=
  matched_iff check_6686af0e959d_26 e
example : tests check_6686af0e959d_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第十条（节选）　乘坐公共交通工具，应当遵守乘坐规则，
同一记录办理事项核对
-/
def check_fe26c23acc48_10 : Rule :=
  ⟨"乘坐公共交通工具，应当", false, .actObserve, "乘坐规则"⟩
theorem rule_fe26c23acc48_10 (e : Evidence) :
    review check_fe26c23acc48_10 e = .matched ↔ backed check_fe26c23acc48_10 e :=
  matched_iff check_fe26c23acc48_10 e
example : tests check_fe26c23acc48_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第十一条（节选）　旅游者应当遵守旅游文明行为规范，
同一记录办理事项核对
-/
def check_fe26c23acc48_11 : Rule :=
  ⟨"旅游者应当", false, .actObserve, "旅游文明行为规范"⟩
theorem rule_fe26c23acc48_11 (e : Evidence) :
    review check_fe26c23acc48_11 e = .matched ↔ backed check_fe26c23acc48_11 e :=
  matched_iff check_fe26c23acc48_11 e
example : tests check_fe26c23acc48_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第三条（节选）　利用黄河水资源应当遵循量水而行、节水优先，
同一记录办理事项核对
-/
def check_6f6df8c23dc0_3 : Rule :=
  ⟨"利用黄河水资源应当", false, .actFollow, "量水而行、节水优先"⟩
theorem rule_6f6df8c23dc0_3 (e : Evidence) :
    review check_6f6df8c23dc0_3 e = .matched ↔ backed check_6f6df8c23dc0_3 e :=
  matched_iff check_6f6df8c23dc0_3 e
example : tests check_6f6df8c23dc0_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
