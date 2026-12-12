import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第八条（节选）　城市管理行政主管部门和其他负有城镇容貌和环境卫生监督管理职责的部门及其工作人员履行管理职责、实施执法活动，应当接受社会监督。
同一记录办理事项核对
-/
def check_8a8b041c14cb_8 : Rule :=
  ⟨"城市管理行政主管部门和其他负有城镇容貌和环境卫生监督管理职责的部门及其工作人员履行管理职责、实施执法活动，应当", false, .actUndergo, "社会监督"⟩
theorem rule_8a8b041c14cb_8 (e : Evidence) :
    review check_8a8b041c14cb_8 e = .matched ↔ backed check_8a8b041c14cb_8 e :=
  matched_iff check_8a8b041c14cb_8 e
example : tests check_8a8b041c14cb_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四十五条（节选）　码头、矿山、垃圾填埋场和消纳场应当实施分区作业，
同一记录办理事项核对
-/
def check_27cc98f88101_45 : Rule :=
  ⟨"码头、矿山、垃圾填埋场和消纳场应当", false, .actApply, "分区作业"⟩
theorem rule_27cc98f88101_45 (e : Evidence) :
    review check_27cc98f88101_45 e = .matched ↔ backed check_27cc98f88101_45 e :=
  matched_iff check_27cc98f88101_45 e
example : tests check_27cc98f88101_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第六条（节选）　公民应当遵守公共环境文明行为基本规范，
同一记录办理事项核对
-/
def check_a34fb5399ec2_6 : Rule :=
  ⟨"公民应当", false, .actObserve, "公共环境文明行为基本规范"⟩
theorem rule_a34fb5399ec2_6 (e : Evidence) :
    review check_a34fb5399ec2_6 e = .matched ↔ backed check_a34fb5399ec2_6 e :=
  matched_iff check_a34fb5399ec2_6 e
example : tests check_a34fb5399ec2_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第七条（节选）　公民应当遵守公共场所文明行为基本规范，
同一记录办理事项核对
-/
def check_a34fb5399ec2_7 : Rule :=
  ⟨"公民应当", false, .actObserve, "公共场所文明行为基本规范"⟩
theorem rule_a34fb5399ec2_7 (e : Evidence) :
    review check_a34fb5399ec2_7 e = .matched ↔ backed check_a34fb5399ec2_7 e :=
  matched_iff check_a34fb5399ec2_7 e
example : tests check_a34fb5399ec2_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第八条（节选）　公民应当遵守公共交通文明行为基本规范，
同一记录办理事项核对
-/
def check_a34fb5399ec2_8 : Rule :=
  ⟨"公民应当", false, .actObserve, "公共交通文明行为基本规范"⟩
theorem rule_a34fb5399ec2_8 (e : Evidence) :
    review check_a34fb5399ec2_8 e = .matched ↔ backed check_a34fb5399ec2_8 e :=
  matched_iff check_a34fb5399ec2_8 e
example : tests check_a34fb5399ec2_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第九条（节选）　公民应当遵守社区公共文明行为基本规范，
同一记录办理事项核对
-/
def check_a34fb5399ec2_9 : Rule :=
  ⟨"公民应当", false, .actObserve, "社区公共文明行为基本规范"⟩
theorem rule_a34fb5399ec2_9 (e : Evidence) :
    review check_a34fb5399ec2_9 e = .matched ↔ backed check_a34fb5399ec2_9 e :=
  matched_iff check_a34fb5399ec2_9 e
example : tests check_a34fb5399ec2_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第三条（节选）　本市旅游业发展应当遵循社会效益、经济效益和生态效益相统一的原则，
同一记录办理事项核对
-/
def check_309a301c4f9c_3 : Rule :=
  ⟨"本市旅游业发展应当", false, .actFollow, "社会效益、经济效益和生态效益相统一的原则"⟩
theorem rule_309a301c4f9c_3 (e : Evidence) :
    review check_309a301c4f9c_3 e = .matched ↔ backed check_309a301c4f9c_3 e :=
  matched_iff check_309a301c4f9c_3 e
example : tests check_309a301c4f9c_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《菏泽市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae
原文节选
第二十七条（节选）　旅游者在旅游活动中应当遵循文明旅游行为规范，
同一记录办理事项核对
-/
def check_309a301c4f9c_27 : Rule :=
  ⟨"旅游者在旅游活动中应当", false, .actFollow, "文明旅游行为规范"⟩
theorem rule_309a301c4f9c_27 (e : Evidence) :
    review check_309a301c4f9c_27 e = .matched ↔ backed check_309a301c4f9c_27 e :=
  matched_iff check_309a301c4f9c_27 e
example : tests check_309a301c4f9c_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第十条（节选）　市、县（区）、镇（乡）人民政府应当建立健全河湖长制，
同一记录办理事项核对
-/
def check_0556c9396557_10 : Rule :=
  ⟨"市、县（区）、镇（乡）人民政府应当", false, .actBuildAndImprove, "河湖长制"⟩
theorem rule_0556c9396557_10 (e : Evidence) :
    review check_0556c9396557_10 e = .matched ↔ backed check_0556c9396557_10 e :=
  matched_iff check_0556c9396557_10 e
example : tests check_0556c9396557_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
