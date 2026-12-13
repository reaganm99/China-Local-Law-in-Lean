import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第二十二条（节选）　城市雕塑、街景艺术品以及城市道路两侧和公共场地内的各类健身、休闲设施，公交站点、候车亭、岗亭、箱式配（变）电间、线杆（桩）、电子屏、广告牌匾等设施应当保持完好、整洁。
正向行为及其限定核对
-/
def check_cb7414ef6d48_22 : Rule :=
  ⟨"城市雕塑、街景艺术品以及城市道路两侧和公共场地内的各类健身、休闲设施，公交站点、候车亭、岗亭、箱式配（变）电间、线杆（桩）、电子屏、广告牌匾等设施", .duty, none, "保持", "完好、整洁"⟩
theorem rule_cb7414ef6d48_22 (e : Evidence) :
    review check_cb7414ef6d48_22 e = .fulfilled ∨ review check_cb7414ef6d48_22 e = .exercised ∨
      review check_cb7414ef6d48_22 e = .prohibited ↔ occurred check_cb7414ef6d48_22 e :=
  event_iff check_cb7414ef6d48_22 e
example : tests check_cb7414ef6d48_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第十条（节选）　生态园内建设项目的选址、布局、高度、体量、造型、风格和色调等，应当体现龚州文化特色，
正向行为及其限定核对
-/
def check_75bb43cd6416_10 : Rule :=
  ⟨"生态园内建设项目的选址、布局、高度、体量、造型、风格和色调等，", .duty, none, "体现", "龚州文化特色"⟩
theorem rule_75bb43cd6416_10 (e : Evidence) :
    review check_75bb43cd6416_10 e = .fulfilled ∨ review check_75bb43cd6416_10 e = .exercised ∨
      review check_75bb43cd6416_10 e = .prohibited ↔ occurred check_75bb43cd6416_10 e :=
  event_iff check_75bb43cd6416_10 e
example : tests check_75bb43cd6416_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第二十七条（节选）　城市市容和环境卫生行政主管部门以及相关行政管理部门，应当加强对户外广告设施和招牌的安全监督检查，
正向行为及其限定核对
-/
def check_25818a237a10_27 : Rule :=
  ⟨"城市市容和环境卫生行政主管部门以及相关行政管理部门，", .duty, none, "加强", "对户外广告设施和招牌的安全监督检查"⟩
theorem rule_25818a237a10_27 (e : Evidence) :
    review check_25818a237a10_27 e = .fulfilled ∨ review check_25818a237a10_27 e = .exercised ∨
      review check_25818a237a10_27 e = .prohibited ↔ occurred check_25818a237a10_27 e :=
  event_iff check_25818a237a10_27 e
example : tests check_25818a237a10_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第七条（节选）　畜禽养殖专业户、散养户应当承担畜禽养殖污染防治的主体责任，
正向行为及其限定核对
-/
def check_f912e94e4d4f_7 : Rule :=
  ⟨"畜禽养殖专业户、散养户", .duty, none, "承担", "畜禽养殖污染防治的主体责任"⟩
theorem rule_f912e94e4d4f_7 (e : Evidence) :
    review check_f912e94e4d4f_7 e = .fulfilled ∨ review check_f912e94e4d4f_7 e = .exercised ∨
      review check_f912e94e4d4f_7 e = .prohibited ↔ occurred check_f912e94e4d4f_7 e :=
  event_iff check_f912e94e4d4f_7 e
example : tests check_f912e94e4d4f_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第六条（节选）　立法工作所需经费，应当列入本级预算。
正向行为及其限定核对
-/
def check_220289818c48_6 : Rule :=
  ⟨"立法工作所需经费，", .duty, none, "列入", "本级预算"⟩
theorem rule_220289818c48_6 (e : Evidence) :
    review check_220289818c48_6 e = .fulfilled ∨ review check_220289818c48_6 e = .exercised ∨
      review check_220289818c48_6 e = .prohibited ↔ occurred check_220289818c48_6 e :=
  event_iff check_220289818c48_6 e
example : tests check_220289818c48_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第七十四条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_220289818c48_74 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_220289818c48_74 (e : Evidence) :
    review check_220289818c48_74 e = .fulfilled ∨ review check_220289818c48_74 e = .exercised ∨
      review check_220289818c48_74 e = .prohibited ↔ occurred check_220289818c48_74 e :=
  event_iff check_220289818c48_74 e
example : tests check_220289818c48_74 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第二十四条（节选）　对传统村落、民族特色村寨，应当实行整体保护，
正向行为及其限定核对
-/
def check_9010004980d3_24 : Rule :=
  ⟨"对传统村落、民族特色村寨，", .duty, none, "实行", "整体保护"⟩
theorem rule_9010004980d3_24 (e : Evidence) :
    review check_9010004980d3_24 e = .fulfilled ∨ review check_9010004980d3_24 e = .exercised ∨
      review check_9010004980d3_24 e = .prohibited ↔ occurred check_9010004980d3_24 e :=
  event_iff check_9010004980d3_24 e
example : tests check_9010004980d3_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第二十七条（节选）　在鹏山保护范围内的旅游开发，县人民政府应当统一规划供水、排污、通信、电力等管网，
正向行为及其限定核对
-/
def check_9010004980d3_27 : Rule :=
  ⟨"在鹏山保护范围内的旅游开发，县人民政府", .duty, (some "统一"), "规划", "供水、排污、通信、电力等管网"⟩
theorem rule_9010004980d3_27 (e : Evidence) :
    review check_9010004980d3_27 e = .fulfilled ∨ review check_9010004980d3_27 e = .exercised ∨
      review check_9010004980d3_27 e = .prohibited ↔ occurred check_9010004980d3_27 e :=
  event_iff check_9010004980d3_27 e
example : tests check_9010004980d3_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
