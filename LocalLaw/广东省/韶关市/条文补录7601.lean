import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第二十五条（节选）　镇、民族乡人民政府应当指导农村村民选用政府提供的农村住房设计图样建设，
正向行为及其限定核对
-/
def check_3b9c2e28eaf3_25 : Rule :=
  ⟨"镇、民族乡人民政府", .duty, none, "指导", "农村村民选用政府提供的农村住房设计图样建设"⟩
theorem rule_3b9c2e28eaf3_25 (e : Evidence) :
    review check_3b9c2e28eaf3_25 e = .fulfilled ∨ review check_3b9c2e28eaf3_25 e = .exercised ∨
      review check_3b9c2e28eaf3_25 e = .prohibited ↔ occurred check_3b9c2e28eaf3_25 e :=
  event_iff check_3b9c2e28eaf3_25 e
example : tests check_3b9c2e28eaf3_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第十四条（节选）　任何单位和个人引水、截(蓄)水不得损害公共利益和他人的合法权益，
禁止行为与对象同案核对
-/
def check_8221f45b0d5c_14 : Rule :=
  ⟨"任何单位和个人引水、截(蓄)水", .ban, none, "损害", "公共利益和他人的合法权益"⟩
theorem rule_8221f45b0d5c_14 (e : Evidence) :
    review check_8221f45b0d5c_14 e = .fulfilled ∨ review check_8221f45b0d5c_14 e = .exercised ∨
      review check_8221f45b0d5c_14 e = .prohibited ↔ occurred check_8221f45b0d5c_14 e :=
  event_iff check_8221f45b0d5c_14 e
example : tests check_8221f45b0d5c_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第二十六条（节选）　农村饮用水供水企业应当做好取水口和出水口的水质日常检测工作，
正向行为及其限定核对
-/
def check_8221f45b0d5c_26 : Rule :=
  ⟨"农村饮用水供水企业", .duty, none, "做好", "取水口和出水口的水质日常检测工作"⟩
theorem rule_8221f45b0d5c_26 (e : Evidence) :
    review check_8221f45b0d5c_26 e = .fulfilled ∨ review check_8221f45b0d5c_26 e = .exercised ∨
      review check_8221f45b0d5c_26 e = .prohibited ↔ occurred check_8221f45b0d5c_26 e :=
  event_iff check_8221f45b0d5c_26 e
example : tests check_8221f45b0d5c_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第三十三条（节选）　地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_a8ca1805338b_33 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_a8ca1805338b_33 (e : Evidence) :
    review check_a8ca1805338b_33 e = .fulfilled ∨ review check_a8ca1805338b_33 e = .exercised ∨
      review check_a8ca1805338b_33 e = .prohibited ↔ occurred check_a8ca1805338b_33 e :=
  event_iff check_a8ca1805338b_33 e
example : tests check_a8ca1805338b_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第十五条（节选）　农村居民建设房屋应当做好建筑工地现场管理，
正向行为及其限定核对
-/
def check_48c968b262ab_15 : Rule :=
  ⟨"农村居民建设房屋", .duty, none, "做好", "建筑工地现场管理"⟩
theorem rule_48c968b262ab_15 (e : Evidence) :
    review check_48c968b262ab_15 e = .fulfilled ∨ review check_48c968b262ab_15 e = .exercised ∨
      review check_48c968b262ab_15 e = .prohibited ↔ occurred check_48c968b262ab_15 e :=
  event_iff check_48c968b262ab_15 e
example : tests check_48c968b262ab_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第十六条（节选）　珠玑古巷本体和传统村落应当实行整体保护，
正向行为及其限定核对
-/
def check_53ddcadd0308_16 : Rule :=
  ⟨"珠玑古巷本体和传统村落", .duty, none, "实行", "整体保护"⟩
theorem rule_53ddcadd0308_16 (e : Evidence) :
    review check_53ddcadd0308_16 e = .fulfilled ∨ review check_53ddcadd0308_16 e = .exercised ∨
      review check_53ddcadd0308_16 e = .prohibited ↔ occurred check_53ddcadd0308_16 e :=
  event_iff check_53ddcadd0308_16 e
example : tests check_53ddcadd0308_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第十九条（节选）　乌迳古驿道、梅关古驿道保护应当实行整体保护，
正向行为及其限定核对
-/
def check_53ddcadd0308_19 : Rule :=
  ⟨"乌迳古驿道、梅关古驿道保护", .duty, none, "实行", "整体保护"⟩
theorem rule_53ddcadd0308_19 (e : Evidence) :
    review check_53ddcadd0308_19 e = .fulfilled ∨ review check_53ddcadd0308_19 e = .exercised ∨
      review check_53ddcadd0308_19 e = .prohibited ↔ occurred check_53ddcadd0308_19 e :=
  event_iff check_53ddcadd0308_19 e
example : tests check_53ddcadd0308_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第三十三条（节选）　国家机关、企业事业单位、教育机构、社会组织等应当利用红色资源开展爱国主义和革命传统教育。
正向行为及其限定核对
-/
def check_6ed8869a1378_33 : Rule :=
  ⟨"国家机关、企业事业单位、教育机构、社会组织等", .duty, none, "利用", "红色资源开展爱国主义和革命传统教育"⟩
theorem rule_6ed8869a1378_33 (e : Evidence) :
    review check_6ed8869a1378_33 e = .fulfilled ∨ review check_6ed8869a1378_33 e = .exercised ∨
      review check_6ed8869a1378_33 e = .prohibited ↔ occurred check_6ed8869a1378_33 e :=
  event_iff check_6ed8869a1378_33 e
example : tests check_6ed8869a1378_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
