import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第四十一条（节选）　电梯井、管道井、楼梯间、垃圾房（道）、变电室、设备间、公共门厅、过道、地下室、车库（棚）、架空层、夹层和人防工程等，以及室内层高不足2.2米的房屋，不得作为物业服务用房。
禁止行为与对象同案核对
-/
def check_9df7081475d8_41 : Rule :=
  ⟨"电梯井、管道井、楼梯间、垃圾房（道）、变电室、设备间、公共门厅、过道、地下室、车库（棚）、架空层、夹层和人防工程等，以及室内层高不足2.2米的房屋，", .ban, none, "作为", "物业服务用房"⟩
theorem rule_9df7081475d8_41 (e : Evidence) :
    review check_9df7081475d8_41 e = .fulfilled ∨ review check_9df7081475d8_41 e = .exercised ∨
      review check_9df7081475d8_41 e = .prohibited ↔ occurred check_9df7081475d8_41 e :=
  event_iff check_9df7081475d8_41 e
example : tests check_9df7081475d8_41 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第五十条（节选）　被依法、依约解聘的物业服务企业不得拒绝退出物业管理区域。
禁止行为与对象同案核对
-/
def check_9df7081475d8_50 : Rule :=
  ⟨"被依法、依约解聘的物业服务企业", .ban, none, "拒绝", "退出物业管理区域"⟩
theorem rule_9df7081475d8_50 (e : Evidence) :
    review check_9df7081475d8_50 e = .fulfilled ∨ review check_9df7081475d8_50 e = .exercised ∨
      review check_9df7081475d8_50 e = .prohibited ↔ occurred check_9df7081475d8_50 e :=
  event_iff check_9df7081475d8_50 e
example : tests check_9df7081475d8_50 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第十一条（节选）　新建、改建、扩建的农贸市场，应当符合农贸市场专项规划、建设规范和法律、法规规定的其他条件。
正向行为及其限定核对
-/
def check_713f456be461_11 : Rule :=
  ⟨"新建、改建、扩建的农贸市场，", .duty, none, "符合", "农贸市场专项规划、建设规范和法律、法规规定的其他条件"⟩
theorem rule_713f456be461_11 (e : Evidence) :
    review check_713f456be461_11 e = .fulfilled ∨ review check_713f456be461_11 e = .exercised ∨
      review check_713f456be461_11 e = .prohibited ↔ occurred check_713f456be461_11 e :=
  event_iff check_713f456be461_11 e
example : tests check_713f456be461_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第十五条（节选）　市、县中心城区原则上不得设置临时农贸市场，
禁止行为与对象同案核对
-/
def check_713f456be461_15 : Rule :=
  ⟨"市、县中心城区原则上", .ban, none, "设置", "临时农贸市场"⟩
theorem rule_713f456be461_15 (e : Evidence) :
    review check_713f456be461_15 e = .fulfilled ∨ review check_713f456be461_15 e = .exercised ∨
      review check_713f456be461_15 e = .prohibited ↔ occurred check_713f456be461_15 e :=
  event_iff check_713f456be461_15 e
example : tests check_713f456be461_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第四条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_293e5007a7be_4 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_293e5007a7be_4 (e : Evidence) :
    review check_293e5007a7be_4 e = .fulfilled ∨ review check_293e5007a7be_4 e = .exercised ∨
      review check_293e5007a7be_4 e = .prohibited ↔ occurred check_293e5007a7be_4 e :=
  event_iff check_293e5007a7be_4 e
example : tests check_293e5007a7be_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第五条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_293e5007a7be_5 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_293e5007a7be_5 (e : Evidence) :
    review check_293e5007a7be_5 e = .fulfilled ∨ review check_293e5007a7be_5 e = .exercised ∨
      review check_293e5007a7be_5 e = .prohibited ↔ occurred check_293e5007a7be_5 e :=
  event_iff check_293e5007a7be_5 e
example : tests check_293e5007a7be_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第八条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_293e5007a7be_8 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_293e5007a7be_8 (e : Evidence) :
    review check_293e5007a7be_8 e = .fulfilled ∨ review check_293e5007a7be_8 e = .exercised ∨
      review check_293e5007a7be_8 e = .prohibited ↔ occurred check_293e5007a7be_8 e :=
  event_iff check_293e5007a7be_8 e
example : tests check_293e5007a7be_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第十九条（节选）　对法规起草过程中的重大分歧意见，提出地方性法规案的机关应当做好协调工作。
正向行为及其限定核对
-/
def check_293e5007a7be_19 : Rule :=
  ⟨"对法规起草过程中的重大分歧意见，提出地方性法规案的机关", .duty, none, "做好", "协调工作"⟩
theorem rule_293e5007a7be_19 (e : Evidence) :
    review check_293e5007a7be_19 e = .fulfilled ∨ review check_293e5007a7be_19 e = .exercised ∨
      review check_293e5007a7be_19 e = .prohibited ↔ occurred check_293e5007a7be_19 e :=
  event_iff check_293e5007a7be_19 e
example : tests check_293e5007a7be_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第六十七条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_293e5007a7be_67 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_293e5007a7be_67 (e : Evidence) :
    review check_293e5007a7be_67 e = .fulfilled ∨ review check_293e5007a7be_67 e = .exercised ∨
      review check_293e5007a7be_67 e = .prohibited ↔ occurred check_293e5007a7be_67 e :=
  event_iff check_293e5007a7be_67 e
example : tests check_293e5007a7be_67 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第二十二条（节选）　依附城市道路、轨道交通同步建设管线的，城市道路、轨道交通建设单位应当合理安排管线工程建设工期，
正向行为及其限定核对
-/
def check_2321b96cf4fd_22 : Rule :=
  ⟨"依附城市道路、轨道交通同步建设管线的，城市道路、轨道交通建设单位", .duty, (some "合理"), "安排", "管线工程建设工期"⟩
theorem rule_2321b96cf4fd_22 (e : Evidence) :
    review check_2321b96cf4fd_22 e = .fulfilled ∨ review check_2321b96cf4fd_22 e = .exercised ∨
      review check_2321b96cf4fd_22 e = .prohibited ↔ occurred check_2321b96cf4fd_22 e :=
  event_iff check_2321b96cf4fd_22 e
example : tests check_2321b96cf4fd_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第十六条（节选）　建设项目的海绵城市设计应当纳入方案设计、施工图设计审查范围，
正向行为及其限定核对
-/
def check_2e2b94654fd9_16 : Rule :=
  ⟨"建设项目的海绵城市设计", .duty, none, "纳入", "方案设计、施工图设计审查范围"⟩
theorem rule_2e2b94654fd9_16 (e : Evidence) :
    review check_2e2b94654fd9_16 e = .fulfilled ∨ review check_2e2b94654fd9_16 e = .exercised ∨
      review check_2e2b94654fd9_16 e = .prohibited ↔ occurred check_2e2b94654fd9_16 e :=
  event_iff check_2e2b94654fd9_16 e
example : tests check_2e2b94654fd9_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
