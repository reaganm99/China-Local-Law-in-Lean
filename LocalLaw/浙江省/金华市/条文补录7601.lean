import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当推进科技、金融和管理改革创新，
正向行为及其限定核对
-/
def check_c1dca7bc2f89_22 : Rule :=
  ⟨"市、县（市、区）人民政府", .duty, none, "推进", "科技、金融和管理改革创新"⟩
theorem rule_c1dca7bc2f89_22 (e : Evidence) :
    review check_c1dca7bc2f89_22 e = .fulfilled ∨ review check_c1dca7bc2f89_22 e = .exercised ∨
      review check_c1dca7bc2f89_22 e = .prohibited ↔ occurred check_c1dca7bc2f89_22 e :=
  event_iff check_c1dca7bc2f89_22 e
example : tests check_c1dca7bc2f89_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第三条（节选）　传统村落保护应当遵循保护优先、合理利用，
正向行为及其限定核对
-/
def check_caf39de3900f_3 : Rule :=
  ⟨"传统村落保护", .duty, none, "遵循", "保护优先、合理利用"⟩
theorem rule_caf39de3900f_3 (e : Evidence) :
    review check_caf39de3900f_3 e = .fulfilled ∨ review check_caf39de3900f_3 e = .exercised ∨
      review check_caf39de3900f_3 e = .prohibited ↔ occurred check_caf39de3900f_3 e :=
  event_iff check_caf39de3900f_3 e
example : tests check_caf39de3900f_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第十五条（节选）　村（居）民委员会应当督促垃圾分拣员或者垃圾收集、运输经营者按照合同约定每日到村（居）民住宅、驻村（社区）单位和公共区域等生活垃圾投放点，
正向行为及其限定核对
-/
def check_d597e9f794cd_15 : Rule :=
  ⟨"村（居）民委员会", .duty, none, "督促", "垃圾分拣员或者垃圾收集、运输经营者按照合同约定每日到村（居）民住宅、驻村（社区）单位和公共区域等生活垃圾投放点"⟩
theorem rule_d597e9f794cd_15 (e : Evidence) :
    review check_d597e9f794cd_15 e = .fulfilled ∨ review check_d597e9f794cd_15 e = .exercised ∨
      review check_d597e9f794cd_15 e = .prohibited ↔ occurred check_d597e9f794cd_15 e :=
  event_iff check_d597e9f794cd_15 e
example : tests check_d597e9f794cd_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》确定的立法原则，
正向行为及其限定核对
-/
def check_9b09218cc756_3 : Rule :=
  ⟨"制定地方性法规", .duty, none, "遵循", "《中华人民共和国立法法》确定的立法原则"⟩
theorem rule_9b09218cc756_3 (e : Evidence) :
    review check_9b09218cc756_3 e = .fulfilled ∨ review check_9b09218cc756_3 e = .exercised ∨
      review check_9b09218cc756_3 e = .prohibited ↔ occurred check_9b09218cc756_3 e :=
  event_iff check_9b09218cc756_3 e
example : tests check_9b09218cc756_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第六十一条（节选）　地方性法规应当明确规定施行日期。
正向行为及其限定核对
-/
def check_9b09218cc756_61 : Rule :=
  ⟨"地方性法规", .duty, none, "明确", "规定施行日期"⟩
theorem rule_9b09218cc756_61 (e : Evidence) :
    review check_9b09218cc756_61 e = .fulfilled ∨ review check_9b09218cc756_61 e = .exercised ∨
      review check_9b09218cc756_61 e = .prohibited ↔ occurred check_9b09218cc756_61 e :=
  event_iff check_9b09218cc756_61 e
example : tests check_9b09218cc756_61 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第六十三条（节选）　地方性法规草案有关内容与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_9b09218cc756_63 : Rule :=
  ⟨"地方性法规草案有关内容与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_9b09218cc756_63 (e : Evidence) :
    review check_9b09218cc756_63 e = .fulfilled ∨ review check_9b09218cc756_63 e = .exercised ∨
      review check_9b09218cc756_63 e = .prohibited ↔ occurred check_9b09218cc756_63 e :=
  event_iff check_9b09218cc756_63 e
example : tests check_9b09218cc756_63 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第十一条（节选）　城市绿化应当选择适宜本市生长的优良植物，
正向行为及其限定核对
-/
def check_76c62f684cd1_11 : Rule :=
  ⟨"城市绿化", .duty, none, "选择", "适宜本市生长的优良植物"⟩
theorem rule_76c62f684cd1_11 (e : Evidence) :
    review check_76c62f684cd1_11 e = .fulfilled ∨ review check_76c62f684cd1_11 e = .exercised ∨
      review check_76c62f684cd1_11 e = .prohibited ↔ occurred check_76c62f684cd1_11 e :=
  event_iff check_76c62f684cd1_11 e
example : tests check_76c62f684cd1_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第十二条（节选）　城市绿化用水、景观用水应当采用节水技术，
正向行为及其限定核对
-/
def check_76c62f684cd1_12 : Rule :=
  ⟨"城市绿化用水、景观用水", .duty, none, "采用", "节水技术"⟩
theorem rule_76c62f684cd1_12 (e : Evidence) :
    review check_76c62f684cd1_12 e = .fulfilled ∨ review check_76c62f684cd1_12 e = .exercised ∨
      review check_76c62f684cd1_12 e = .prohibited ↔ occurred check_76c62f684cd1_12 e :=
  event_iff check_76c62f684cd1_12 e
example : tests check_76c62f684cd1_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第八条（节选）　赡养人、扶养人应当履行对老年人经济供养、生活照料、健康照护和精神慰藉等义务。
正向行为及其限定核对
-/
def check_1c4d12b4644d_8 : Rule :=
  ⟨"赡养人、扶养人", .duty, none, "履行", "对老年人经济供养、生活照料、健康照护和精神慰藉等义务"⟩
theorem rule_1c4d12b4644d_8 (e : Evidence) :
    review check_1c4d12b4644d_8 e = .fulfilled ∨ review check_1c4d12b4644d_8 e = .exercised ∨
      review check_1c4d12b4644d_8 e = .prohibited ↔ occurred check_1c4d12b4644d_8 e :=
  event_iff check_1c4d12b4644d_8 e
example : tests check_1c4d12b4644d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第十三条（节选）　业主大会会议可以采用集体讨论或者书面征求意见的形式召开。
可选行为及其限定核对
-/
def check_9d30557dfcb1_13 : Rule :=
  ⟨"业主大会会议", .option, none, "采用", "集体讨论或者书面征求意见的形式召开"⟩
theorem rule_9d30557dfcb1_13 (e : Evidence) :
    review check_9d30557dfcb1_13 e = .fulfilled ∨ review check_9d30557dfcb1_13 e = .exercised ∨
      review check_9d30557dfcb1_13 e = .prohibited ↔ occurred check_9d30557dfcb1_13 e :=
  event_iff check_9d30557dfcb1_13 e
example : tests check_9d30557dfcb1_13 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第三十八条（节选）　占用业主共用道路和其他公共场地设置车位以及对车位的管理、收费等事项由业主共同决定，但不得侵害业主合法权益，
禁止行为与对象同案核对
-/
def check_9d30557dfcb1_38 : Rule :=
  ⟨"占用业主共用道路和其他公共场地设置车位以及对车位的管理、收费等事项由业主共同决定，但", .ban, none, "侵害", "业主合法权益"⟩
theorem rule_9d30557dfcb1_38 (e : Evidence) :
    review check_9d30557dfcb1_38 e = .fulfilled ∨ review check_9d30557dfcb1_38 e = .exercised ∨
      review check_9d30557dfcb1_38 e = .prohibited ↔ occurred check_9d30557dfcb1_38 e :=
  event_iff check_9d30557dfcb1_38 e
example : tests check_9d30557dfcb1_38 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第六条（节选）　供电、供水、供气、通信、排水等相关单位，应当保障轨道交通正常运营的需要。
正向行为及其限定核对
-/
def check_f0df844969d1_6 : Rule :=
  ⟨"供电、供水、供气、通信、排水等相关单位，", .duty, none, "保障", "轨道交通正常运营的需要"⟩
theorem rule_f0df844969d1_6 (e : Evidence) :
    review check_f0df844969d1_6 e = .fulfilled ∨ review check_f0df844969d1_6 e = .exercised ∨
      review check_f0df844969d1_6 e = .prohibited ↔ occurred check_f0df844969d1_6 e :=
  event_iff check_f0df844969d1_6 e
example : tests check_f0df844969d1_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
