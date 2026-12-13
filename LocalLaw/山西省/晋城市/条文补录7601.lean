import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第二十条（节选）　建房人应当选择符合要求的单位或者个人承揽农村自建房建设业务，
正向行为及其限定核对
-/
def check_f22978287496_20 : Rule :=
  ⟨"建房人", .duty, none, "选择", "符合要求的单位或者个人承揽农村自建房建设业务"⟩
theorem rule_f22978287496_20 (e : Evidence) :
    review check_f22978287496_20 e = .fulfilled ∨ review check_f22978287496_20 e = .exercised ∨
      review check_f22978287496_20 e = .prohibited ↔ occurred check_f22978287496_20 e :=
  event_iff check_f22978287496_20 e
example : tests check_f22978287496_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第五条（节选）　地方立法应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_a4984693d1e8_5 : Rule :=
  ⟨"地方立法", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_a4984693d1e8_5 (e : Evidence) :
    review check_a4984693d1e8_5 e = .fulfilled ∨ review check_a4984693d1e8_5 e = .exercised ∨
      review check_a4984693d1e8_5 e = .prohibited ↔ occurred check_a4984693d1e8_5 e :=
  event_iff check_a4984693d1e8_5 e
example : tests check_a4984693d1e8_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第四十三条（节选）　任何单位和个人不得危害居民二次供水设施安全，
禁止行为与对象同案核对
-/
def check_5800c291cb21_43 : Rule :=
  ⟨"任何单位和个人", .ban, none, "危害", "居民二次供水设施安全"⟩
theorem rule_5800c291cb21_43 (e : Evidence) :
    review check_5800c291cb21_43 e = .fulfilled ∨ review check_5800c291cb21_43 e = .exercised ∨
      review check_5800c291cb21_43 e = .prohibited ↔ occurred check_5800c291cb21_43 e :=
  event_iff check_5800c291cb21_43 e
example : tests check_5800c291cb21_43 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第十六条（节选）　泉域水资源的利用，应当符合节水优先、总量控制和采补平衡要求，
正向行为及其限定核对
-/
def check_9391715c42a3_16 : Rule :=
  ⟨"泉域水资源的利用，", .duty, none, "符合", "节水优先、总量控制和采补平衡要求"⟩
theorem rule_9391715c42a3_16 (e : Evidence) :
    review check_9391715c42a3_16 e = .fulfilled ∨ review check_9391715c42a3_16 e = .exercised ∨
      review check_9391715c42a3_16 e = .prohibited ↔ occurred check_9391715c42a3_16 e :=
  event_iff check_9391715c42a3_16 e
example : tests check_9391715c42a3_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第十四条（节选）　停车场建设应当符合国家相关建设标准和停车场设计要求，
正向行为及其限定核对
-/
def check_75f9b2eea2da_14 : Rule :=
  ⟨"停车场建设", .duty, none, "符合", "国家相关建设标准和停车场设计要求"⟩
theorem rule_75f9b2eea2da_14 (e : Evidence) :
    review check_75f9b2eea2da_14 e = .fulfilled ∨ review check_75f9b2eea2da_14 e = .exercised ∨
      review check_75f9b2eea2da_14 e = .prohibited ↔ occurred check_75f9b2eea2da_14 e :=
  event_iff check_75f9b2eea2da_14 e
example : tests check_75f9b2eea2da_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第八条（节选）　本条例适用范围内的村庄应当编制村庄规划。
正向行为及其限定核对
-/
def check_f1fafba5e8d3_8 : Rule :=
  ⟨"本条例适用范围内的村庄", .duty, none, "编制", "村庄规划"⟩
theorem rule_f1fafba5e8d3_8 (e : Evidence) :
    review check_f1fafba5e8d3_8 e = .fulfilled ∨ review check_f1fafba5e8d3_8 e = .exercised ∨
      review check_f1fafba5e8d3_8 e = .prohibited ↔ occurred check_f1fafba5e8d3_8 e :=
  event_iff check_f1fafba5e8d3_8 e
example : tests check_f1fafba5e8d3_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第四条（节选）　民宿的发展应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_2f93ba61a67d_4 : Rule :=
  ⟨"民宿的发展", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_2f93ba61a67d_4 (e : Evidence) :
    review check_2f93ba61a67d_4 e = .fulfilled ∨ review check_2f93ba61a67d_4 e = .exercised ∨
      review check_2f93ba61a67d_4 e = .prohibited ↔ occurred check_2f93ba61a67d_4 e :=
  event_iff check_2f93ba61a67d_4 e
example : tests check_2f93ba61a67d_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第二十四条（节选）　保护区内不得新建排污口；
禁止行为与对象同案核对
-/
def check_597826c4111f_24 : Rule :=
  ⟨"保护区内", .ban, none, "新建", "排污口"⟩
theorem rule_597826c4111f_24 (e : Evidence) :
    review check_597826c4111f_24 e = .fulfilled ∨ review check_597826c4111f_24 e = .exercised ∨
      review check_597826c4111f_24 e = .prohibited ↔ occurred check_597826c4111f_24 e :=
  event_iff check_597826c4111f_24 e
example : tests check_597826c4111f_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第十一条（节选）　雨水年径流总量控制率等海绵城市技术指标应当纳入控制性详细规划，
正向行为及其限定核对
-/
def check_018d9e7c0ba6_11 : Rule :=
  ⟨"雨水年径流总量控制率等海绵城市技术指标", .duty, none, "纳入", "控制性详细规划"⟩
theorem rule_018d9e7c0ba6_11 (e : Evidence) :
    review check_018d9e7c0ba6_11 e = .fulfilled ∨ review check_018d9e7c0ba6_11 e = .exercised ∨
      review check_018d9e7c0ba6_11 e = .prohibited ↔ occurred check_018d9e7c0ba6_11 e :=
  event_iff check_018d9e7c0ba6_11 e
example : tests check_018d9e7c0ba6_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第十四条（节选）　海绵城市规划、设计、建设、运营和维护应当符合国家、省、市有关海绵城市建设的技术标准，
正向行为及其限定核对
-/
def check_018d9e7c0ba6_14 : Rule :=
  ⟨"海绵城市规划、设计、建设、运营和维护", .duty, none, "符合", "国家、省、市有关海绵城市建设的技术标准"⟩
theorem rule_018d9e7c0ba6_14 (e : Evidence) :
    review check_018d9e7c0ba6_14 e = .fulfilled ∨ review check_018d9e7c0ba6_14 e = .exercised ∨
      review check_018d9e7c0ba6_14 e = .prohibited ↔ occurred check_018d9e7c0ba6_14 e :=
  event_iff check_018d9e7c0ba6_14 e
example : tests check_018d9e7c0ba6_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第九条（节选）　湿地公园总体规划应当确定湿地公园的范围、规模、性质，
正向行为及其限定核对
-/
def check_2b42f313ba9f_9 : Rule :=
  ⟨"湿地公园总体规划", .duty, none, "确定", "湿地公园的范围、规模、性质"⟩
theorem rule_2b42f313ba9f_9 (e : Evidence) :
    review check_2b42f313ba9f_9 e = .fulfilled ∨ review check_2b42f313ba9f_9 e = .exercised ∨
      review check_2b42f313ba9f_9 e = .prohibited ↔ occurred check_2b42f313ba9f_9 e :=
  event_iff check_2b42f313ba9f_9 e
example : tests check_2b42f313ba9f_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
