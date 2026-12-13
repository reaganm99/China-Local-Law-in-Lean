import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第三十一条（节选）　业主行使权利不得危及建筑物的安全，
禁止行为与对象同案核对
-/
def check_f1658a0f6288_31 : Rule :=
  ⟨"业主行使权利", .ban, none, "危及", "建筑物的安全"⟩
theorem rule_f1658a0f6288_31 (e : Evidence) :
    review check_f1658a0f6288_31 e = .fulfilled ∨ review check_f1658a0f6288_31 e = .exercised ∨
      review check_f1658a0f6288_31 e = .prohibited ↔ occurred check_f1658a0f6288_31 e :=
  event_iff check_f1658a0f6288_31 e
example : tests check_f1658a0f6288_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第三十四条（节选）　业主、物业使用人利用住宅开展培训、民宿以及其他经营性活动的，应当遵守法律法规和业主公约或者管理规约，
正向行为及其限定核对
-/
def check_f1658a0f6288_34 : Rule :=
  ⟨"业主、物业使用人利用住宅开展培训、民宿以及其他经营性活动的，", .duty, none, "遵守", "法律法规和业主公约或者管理规约"⟩
theorem rule_f1658a0f6288_34 (e : Evidence) :
    review check_f1658a0f6288_34 e = .fulfilled ∨ review check_f1658a0f6288_34 e = .exercised ∨
      review check_f1658a0f6288_34 e = .prohibited ↔ occurred check_f1658a0f6288_34 e :=
  event_iff check_f1658a0f6288_34 e
example : tests check_f1658a0f6288_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第十一条（节选）　政府投资建设的城市公共交通设施，应当采取招标或者指定方式确定日常维护单位。
正向行为及其限定核对
-/
def check_828faf43a59b_11 : Rule :=
  ⟨"政府投资建设的城市公共交通设施，", .duty, none, "采取", "招标或者指定方式确定日常维护单位"⟩
theorem rule_828faf43a59b_11 (e : Evidence) :
    review check_828faf43a59b_11 e = .fulfilled ∨ review check_828faf43a59b_11 e = .exercised ∨
      review check_828faf43a59b_11 e = .prohibited ↔ occurred check_828faf43a59b_11 e :=
  event_iff check_828faf43a59b_11 e
example : tests check_828faf43a59b_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第五条（节选）　国家机关、企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作，
正向行为及其限定核对
-/
def check_32969c8180e7_5 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、其他组织和个人", .duty, (some "积极"), "参与", "文明行为促进工作"⟩
theorem rule_32969c8180e7_5 (e : Evidence) :
    review check_32969c8180e7_5 e = .fulfilled ∨ review check_32969c8180e7_5 e = .exercised ∨
      review check_32969c8180e7_5 e = .prohibited ↔ occurred check_32969c8180e7_5 e :=
  event_iff check_32969c8180e7_5 e
example : tests check_32969c8180e7_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第三十二条（节选）　报刊、广播、电视、网络等媒体应当宣传文明行为促进工作，
正向行为及其限定核对
-/
def check_32969c8180e7_32 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体", .duty, none, "宣传", "文明行为促进工作"⟩
theorem rule_32969c8180e7_32 (e : Evidence) :
    review check_32969c8180e7_32 e = .fulfilled ∨ review check_32969c8180e7_32 e = .exercised ∨
      review check_32969c8180e7_32 e = .prohibited ↔ occurred check_32969c8180e7_32 e :=
  event_iff check_32969c8180e7_32 e
example : tests check_32969c8180e7_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第十七条（节选）　加装电梯的土建施工、设备安装、工程监理等单位应当具备相应资质，
正向行为及其限定核对
-/
def check_9b64ef0f7cd7_17 : Rule :=
  ⟨"加装电梯的土建施工、设备安装、工程监理等单位", .duty, none, "具备", "相应资质"⟩
theorem rule_9b64ef0f7cd7_17 (e : Evidence) :
    review check_9b64ef0f7cd7_17 e = .fulfilled ∨ review check_9b64ef0f7cd7_17 e = .exercised ∨
      review check_9b64ef0f7cd7_17 e = .prohibited ↔ occurred check_9b64ef0f7cd7_17 e :=
  event_iff check_9b64ef0f7cd7_17 e
example : tests check_9b64ef0f7cd7_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第十二条（节选）　现有的畜禽养殖者不得扩大养殖规模，
禁止行为与对象同案核对
-/
def check_6d3924ce6023_12 : Rule :=
  ⟨"现有的畜禽养殖者", .ban, none, "扩大", "养殖规模"⟩
theorem rule_6d3924ce6023_12 (e : Evidence) :
    review check_6d3924ce6023_12 e = .fulfilled ∨ review check_6d3924ce6023_12 e = .exercised ∨
      review check_6d3924ce6023_12 e = .prohibited ↔ occurred check_6d3924ce6023_12 e :=
  event_iff check_6d3924ce6023_12 e
example : tests check_6d3924ce6023_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
