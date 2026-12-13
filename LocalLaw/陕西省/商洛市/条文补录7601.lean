import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第二十一条（节选）　业主大会会议可以采用集体讨论或者书面征求意见的形式召开。
可选行为及其限定核对
-/
def check_fce4f4cb8ec2_21 : Rule :=
  ⟨"业主大会会议", .option, none, "采用", "集体讨论或者书面征求意见的形式召开"⟩
theorem rule_fce4f4cb8ec2_21 (e : Evidence) :
    review check_fce4f4cb8ec2_21 e = .fulfilled ∨ review check_fce4f4cb8ec2_21 e = .exercised ∨
      review check_fce4f4cb8ec2_21 e = .prohibited ↔ occurred check_fce4f4cb8ec2_21 e :=
  event_iff check_fce4f4cb8ec2_21 e
example : tests check_fce4f4cb8ec2_21 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第六十九条（节选）　专项维修资金属于业主所有，专项用于物业共用部位、共用设施设备保修期满后的维修和更新、改造，不得挪作他用。
禁止行为与对象同案核对
-/
def check_fce4f4cb8ec2_69 : Rule :=
  ⟨"专项维修资金属于业主所有，专项用于物业共用部位、共用设施设备保修期满后的维修和更新、改造，", .ban, none, "挪作", "他用"⟩
theorem rule_fce4f4cb8ec2_69 (e : Evidence) :
    review check_fce4f4cb8ec2_69 e = .fulfilled ∨ review check_fce4f4cb8ec2_69 e = .exercised ∨
      review check_fce4f4cb8ec2_69 e = .prohibited ↔ occurred check_fce4f4cb8ec2_69 e :=
  event_iff check_fce4f4cb8ec2_69 e
example : tests check_fce4f4cb8ec2_69 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文节选
第三十二条（节选）　农村居民饮水水质应当达到国家《生活饮用水卫生标准》。
正向行为及其限定核对
-/
def check_fa45f9e20bd7_32 : Rule :=
  ⟨"农村居民饮水水质", .duty, none, "达到", "国家《生活饮用水卫生标准》"⟩
theorem rule_fa45f9e20bd7_32 (e : Evidence) :
    review check_fa45f9e20bd7_32 e = .fulfilled ∨ review check_fa45f9e20bd7_32 e = .exercised ∨
      review check_fa45f9e20bd7_32 e = .prohibited ↔ occurred check_fa45f9e20bd7_32 e :=
  event_iff check_fa45f9e20bd7_32 e
example : tests check_fa45f9e20bd7_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第六十三条（节选）　市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_00137d7bc0d4_63 : Rule :=
  ⟨"市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_00137d7bc0d4_63 (e : Evidence) :
    review check_00137d7bc0d4_63 e = .fulfilled ∨ review check_00137d7bc0d4_63 e = .exercised ∨
      review check_00137d7bc0d4_63 e = .prohibited ↔ occurred check_00137d7bc0d4_63 e :=
  event_iff check_00137d7bc0d4_63 e
example : tests check_00137d7bc0d4_63 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第四条（节选）　城市排水管理应当贯彻绿色低碳发展理念，
正向行为及其限定核对
-/
def check_25738959af5e_4 : Rule :=
  ⟨"城市排水管理", .duty, none, "贯彻", "绿色低碳发展理念"⟩
theorem rule_25738959af5e_4 (e : Evidence) :
    review check_25738959af5e_4 e = .fulfilled ∨ review check_25738959af5e_4 e = .exercised ∨
      review check_25738959af5e_4 e = .prohibited ↔ occurred check_25738959af5e_4 e :=
  event_iff check_25738959af5e_4 e
example : tests check_25738959af5e_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第十条（节选）　公民应当维护公共秩序，
正向行为及其限定核对
-/
def check_230b6b215b5e_10 : Rule :=
  ⟨"公民", .duty, none, "维护", "公共秩序"⟩
theorem rule_230b6b215b5e_10 (e : Evidence) :
    review check_230b6b215b5e_10 e = .fulfilled ∨ review check_230b6b215b5e_10 e = .exercised ∨
      review check_230b6b215b5e_10 e = .prohibited ↔ occurred check_230b6b215b5e_10 e :=
  event_iff check_230b6b215b5e_10 e
example : tests check_230b6b215b5e_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第二十一条（节选）　使用非物质文化遗产，利用非物质文化遗产代表性项目进行创作、改编、出版、表演、展示、产品开发、旅游等活动，应当尊重其形式和内涵，
正向行为及其限定核对
-/
def check_3a9cfdb4771e_21 : Rule :=
  ⟨"使用非物质文化遗产，利用非物质文化遗产代表性项目进行创作、改编、出版、表演、展示、产品开发、旅游等活动，", .duty, none, "尊重", "其形式和内涵"⟩
theorem rule_3a9cfdb4771e_21 (e : Evidence) :
    review check_3a9cfdb4771e_21 e = .fulfilled ∨ review check_3a9cfdb4771e_21 e = .exercised ∨
      review check_3a9cfdb4771e_21 e = .prohibited ↔ occurred check_3a9cfdb4771e_21 e :=
  event_iff check_3a9cfdb4771e_21 e
example : tests check_3a9cfdb4771e_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
