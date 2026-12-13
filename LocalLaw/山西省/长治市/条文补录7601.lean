import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第三条（节选）　中小学校、幼儿园规划建设，应当贯彻教育优先发展理念，
正向行为及其限定核对
-/
def check_0262f14c67f1_3 : Rule :=
  ⟨"中小学校、幼儿园规划建设，", .duty, none, "贯彻", "教育优先发展理念"⟩
theorem rule_0262f14c67f1_3 (e : Evidence) :
    review check_0262f14c67f1_3 e = .fulfilled ∨ review check_0262f14c67f1_3 e = .exercised ∨
      review check_0262f14c67f1_3 e = .prohibited ↔ occurred check_0262f14c67f1_3 e :=
  event_iff check_0262f14c67f1_3 e
example : tests check_0262f14c67f1_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第三条（节选）　农村自建房应当适应村民现代化生活需要，
正向行为及其限定核对
-/
def check_c6a002628e8d_3 : Rule :=
  ⟨"农村自建房", .duty, none, "适应", "村民现代化生活需要"⟩
theorem rule_c6a002628e8d_3 (e : Evidence) :
    review check_c6a002628e8d_3 e = .fulfilled ∨ review check_c6a002628e8d_3 e = .exercised ∨
      review check_c6a002628e8d_3 e = .prohibited ↔ occurred check_c6a002628e8d_3 e :=
  event_iff check_c6a002628e8d_3 e
example : tests check_c6a002628e8d_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第十八条（节选）　建房人应当选择符合要求的设计图、施工方和监理方，
正向行为及其限定核对
-/
def check_c6a002628e8d_18 : Rule :=
  ⟨"建房人", .duty, none, "选择", "符合要求的设计图、施工方和监理方"⟩
theorem rule_c6a002628e8d_18 (e : Evidence) :
    review check_c6a002628e8d_18 e = .fulfilled ∨ review check_c6a002628e8d_18 e = .exercised ∨
      review check_c6a002628e8d_18 e = .prohibited ↔ occurred check_c6a002628e8d_18 e :=
  event_iff check_c6a002628e8d_18 e
example : tests check_c6a002628e8d_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第五条（节选）　地方立法应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_ff67299ea24b_5 : Rule :=
  ⟨"地方立法", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_ff67299ea24b_5 (e : Evidence) :
    review check_ff67299ea24b_5 e = .fulfilled ∨ review check_ff67299ea24b_5 e = .exercised ∨
      review check_ff67299ea24b_5 e = .prohibited ↔ occurred check_ff67299ea24b_5 e :=
  event_iff check_ff67299ea24b_5 e
example : tests check_ff67299ea24b_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第三十七条（节选）　在城市照明专项规划划定的城市黑天空保护区内，不得设置景观照明设施，
禁止行为与对象同案核对
-/
def check_d4a65dce4aa6_37 : Rule :=
  ⟨"在城市照明专项规划划定的城市黑天空保护区内，", .ban, none, "设置", "景观照明设施"⟩
theorem rule_d4a65dce4aa6_37 (e : Evidence) :
    review check_d4a65dce4aa6_37 e = .fulfilled ∨ review check_d4a65dce4aa6_37 e = .exercised ∨
      review check_d4a65dce4aa6_37 e = .prohibited ↔ occurred check_d4a65dce4aa6_37 e :=
  event_iff check_d4a65dce4aa6_37 e
example : tests check_d4a65dce4aa6_37 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织、其他组织和个人，应当结合自身实际积极参与文明行为促进工作。
正向行为及其限定核对
-/
def check_44829883b391_9 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织、其他组织和个人，", .duty, none, "结合", "自身实际积极参与文明行为促进工作"⟩
theorem rule_44829883b391_9 (e : Evidence) :
    review check_44829883b391_9 e = .fulfilled ∨ review check_44829883b391_9 e = .exercised ∨
      review check_44829883b391_9 e = .prohibited ↔ occurred check_44829883b391_9 e :=
  event_iff check_44829883b391_9 e
example : tests check_44829883b391_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第十条（节选）　生活垃圾分类管理应当纳入基层社会治理体系，
正向行为及其限定核对
-/
def check_49cfae28f287_10 : Rule :=
  ⟨"生活垃圾分类管理", .duty, none, "纳入", "基层社会治理体系"⟩
theorem rule_49cfae28f287_10 (e : Evidence) :
    review check_49cfae28f287_10 e = .fulfilled ∨ review check_49cfae28f287_10 e = .exercised ∨
      review check_49cfae28f287_10 e = .prohibited ↔ occurred check_49cfae28f287_10 e :=
  event_iff check_49cfae28f287_10 e
example : tests check_49cfae28f287_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
