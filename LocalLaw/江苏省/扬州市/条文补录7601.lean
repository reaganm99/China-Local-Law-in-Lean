import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第五条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_3416fc61315e_5 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_3416fc61315e_5 (e : Evidence) :
    review check_3416fc61315e_5 e = .fulfilled ∨ review check_3416fc61315e_5 e = .exercised ∨
      review check_3416fc61315e_5 e = .prohibited ↔ occurred check_3416fc61315e_5 e :=
  event_iff check_3416fc61315e_5 e
example : tests check_3416fc61315e_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_3416fc61315e_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_3416fc61315e_6 (e : Evidence) :
    review check_3416fc61315e_6 e = .fulfilled ∨ review check_3416fc61315e_6 e = .exercised ∨
      review check_3416fc61315e_6 e = .prohibited ↔ occurred check_3416fc61315e_6 e :=
  event_iff check_3416fc61315e_6 e
example : tests check_3416fc61315e_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第九条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_3416fc61315e_9 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_3416fc61315e_9 (e : Evidence) :
    review check_3416fc61315e_9 e = .fulfilled ∨ review check_3416fc61315e_9 e = .exercised ∨
      review check_3416fc61315e_9 e = .prohibited ↔ occurred check_3416fc61315e_9 e :=
  event_iff check_3416fc61315e_9 e
example : tests check_3416fc61315e_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第十八条（节选）　对法规草案中重大分歧意见，提出地方性法规案的机关应当做好协调工作。
正向行为及其限定核对
-/
def check_3416fc61315e_18 : Rule :=
  ⟨"对法规草案中重大分歧意见，提出地方性法规案的机关", .duty, none, "做好", "协调工作"⟩
theorem rule_3416fc61315e_18 (e : Evidence) :
    review check_3416fc61315e_18 e = .fulfilled ∨ review check_3416fc61315e_18 e = .exercised ∨
      review check_3416fc61315e_18 e = .prohibited ↔ occurred check_3416fc61315e_18 e :=
  event_iff check_3416fc61315e_18 e
example : tests check_3416fc61315e_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第六十七条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_3416fc61315e_67 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_3416fc61315e_67 (e : Evidence) :
    review check_3416fc61315e_67 e = .fulfilled ∨ review check_3416fc61315e_67 e = .exercised ∨
      review check_3416fc61315e_67 e = .prohibited ↔ occurred check_3416fc61315e_67 e :=
  event_iff check_3416fc61315e_67 e
example : tests check_3416fc61315e_67 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第七十五条（节选）　基层立法联系点所在单位应当提高基层立法联系点履职能力，
正向行为及其限定核对
-/
def check_3416fc61315e_75 : Rule :=
  ⟨"基层立法联系点所在单位", .duty, none, "提高", "基层立法联系点履职能力"⟩
theorem rule_3416fc61315e_75 (e : Evidence) :
    review check_3416fc61315e_75 e = .fulfilled ∨ review check_3416fc61315e_75 e = .exercised ∨
      review check_3416fc61315e_75 e = .prohibited ↔ occurred check_3416fc61315e_75 e :=
  event_iff check_3416fc61315e_75 e
example : tests check_3416fc61315e_75 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第九条（节选）　国家机关、新闻媒体、企业事业单位和社会组织等应当宣传敬老、养老、助老传统美德，
正向行为及其限定核对
-/
def check_4c8ef561e37f_9 : Rule :=
  ⟨"国家机关、新闻媒体、企业事业单位和社会组织等", .duty, none, "宣传", "敬老、养老、助老传统美德"⟩
theorem rule_4c8ef561e37f_9 (e : Evidence) :
    review check_4c8ef561e37f_9 e = .fulfilled ∨ review check_4c8ef561e37f_9 e = .exercised ∨
      review check_4c8ef561e37f_9 e = .prohibited ↔ occurred check_4c8ef561e37f_9 e :=
  event_iff check_4c8ef561e37f_9 e
example : tests check_4c8ef561e37f_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第十五条（节选）　城市改造应当规划预留用于公共停车场建设的土地。
正向行为及其限定核对
-/
def check_0512061ac914_15 : Rule :=
  ⟨"城市改造", .duty, none, "规划", "预留用于公共停车场建设的土地"⟩
theorem rule_0512061ac914_15 (e : Evidence) :
    review check_0512061ac914_15 e = .fulfilled ∨ review check_0512061ac914_15 e = .exercised ∨
      review check_0512061ac914_15 e = .prohibited ↔ occurred check_0512061ac914_15 e :=
  event_iff check_0512061ac914_15 e
example : tests check_0512061ac914_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第十五条（节选）　已有的畜禽养殖场（小区）、畜禽养殖户不得扩大养殖规模，
禁止行为与对象同案核对
-/
def check_71acaa7a4db3_15 : Rule :=
  ⟨"已有的畜禽养殖场（小区）、畜禽养殖户", .ban, none, "扩大", "养殖规模"⟩
theorem rule_71acaa7a4db3_15 (e : Evidence) :
    review check_71acaa7a4db3_15 e = .fulfilled ∨ review check_71acaa7a4db3_15 e = .exercised ∨
      review check_71acaa7a4db3_15 e = .prohibited ↔ occurred check_71acaa7a4db3_15 e :=
  event_iff check_71acaa7a4db3_15 e
example : tests check_71acaa7a4db3_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第三条（节选）　老年人优待工作应当尊重老年人的意愿和需求，
正向行为及其限定核对
-/
def check_cf29c02bb1a5_3 : Rule :=
  ⟨"老年人优待工作", .duty, none, "尊重", "老年人的意愿和需求"⟩
theorem rule_cf29c02bb1a5_3 (e : Evidence) :
    review check_cf29c02bb1a5_3 e = .fulfilled ∨ review check_cf29c02bb1a5_3 e = .exercised ∨
      review check_cf29c02bb1a5_3 e = .prohibited ↔ occurred check_cf29c02bb1a5_3 e :=
  event_iff check_cf29c02bb1a5_3 e
example : tests check_cf29c02bb1a5_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第二十七条（节选）　具备条件的乡镇、街道应当建设老年学校、老年大学分校，
正向行为及其限定核对
-/
def check_cf29c02bb1a5_27 : Rule :=
  ⟨"具备条件的乡镇、街道", .duty, none, "建设", "老年学校、老年大学分校"⟩
theorem rule_cf29c02bb1a5_27 (e : Evidence) :
    review check_cf29c02bb1a5_27 e = .fulfilled ∨ review check_cf29c02bb1a5_27 e = .exercised ∨
      review check_cf29c02bb1a5_27 e = .prohibited ↔ occurred check_cf29c02bb1a5_27 e :=
  event_iff check_cf29c02bb1a5_27 e
example : tests check_cf29c02bb1a5_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第二十三条（节选）　风景名胜区应当实行雨污分流，
正向行为及其限定核对
-/
def check_d20a6d265fb1_23 : Rule :=
  ⟨"风景名胜区", .duty, none, "实行", "雨污分流"⟩
theorem rule_d20a6d265fb1_23 (e : Evidence) :
    review check_d20a6d265fb1_23 e = .fulfilled ∨ review check_d20a6d265fb1_23 e = .exercised ∨
      review check_d20a6d265fb1_23 e = .prohibited ↔ occurred check_d20a6d265fb1_23 e :=
  event_iff check_d20a6d265fb1_23 e
example : tests check_d20a6d265fb1_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第三十二条（节选）　风景名胜区管委会应当科学确定风景名胜区的环境容量、游览接待容量、游览线路和游船数量，
正向行为及其限定核对
-/
def check_d20a6d265fb1_32 : Rule :=
  ⟨"风景名胜区管委会", .duty, (some "科学"), "确定", "风景名胜区的环境容量、游览接待容量、游览线路和游船数量"⟩
theorem rule_d20a6d265fb1_32 (e : Evidence) :
    review check_d20a6d265fb1_32 e = .fulfilled ∨ review check_d20a6d265fb1_32 e = .exercised ∨
      review check_d20a6d265fb1_32 e = .prohibited ↔ occurred check_d20a6d265fb1_32 e :=
  event_iff check_d20a6d265fb1_32 e
example : tests check_d20a6d265fb1_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
