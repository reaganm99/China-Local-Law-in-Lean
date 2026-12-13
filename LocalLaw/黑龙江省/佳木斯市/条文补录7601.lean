import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_90be3d8a3bbb_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_90be3d8a3bbb_5 (e : Evidence) :
    review check_90be3d8a3bbb_5 e = .fulfilled ∨ review check_90be3d8a3bbb_5 e = .exercised ∨
      review check_90be3d8a3bbb_5 e = .prohibited ↔ occurred check_90be3d8a3bbb_5 e :=
  event_iff check_90be3d8a3bbb_5 e
example : tests check_90be3d8a3bbb_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_90be3d8a3bbb_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_90be3d8a3bbb_6 (e : Evidence) :
    review check_90be3d8a3bbb_6 e = .fulfilled ∨ review check_90be3d8a3bbb_6 e = .exercised ∨
      review check_90be3d8a3bbb_6 e = .prohibited ↔ occurred check_90be3d8a3bbb_6 e :=
  event_iff check_90be3d8a3bbb_6 e
example : tests check_90be3d8a3bbb_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第九条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_90be3d8a3bbb_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_90be3d8a3bbb_9 (e : Evidence) :
    review check_90be3d8a3bbb_9 e = .fulfilled ∨ review check_90be3d8a3bbb_9 e = .exercised ∨
      review check_90be3d8a3bbb_9 e = .prohibited ↔ occurred check_90be3d8a3bbb_9 e :=
  event_iff check_90be3d8a3bbb_9 e
example : tests check_90be3d8a3bbb_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第十四条（节选）　立法经费应当列入财政预算。
正向行为及其限定核对
-/
def check_90be3d8a3bbb_14 : Rule :=
  ⟨"立法经费", .duty, none, "列入", "财政预算"⟩
theorem rule_90be3d8a3bbb_14 (e : Evidence) :
    review check_90be3d8a3bbb_14 e = .fulfilled ∨ review check_90be3d8a3bbb_14 e = .exercised ∨
      review check_90be3d8a3bbb_14 e = .prohibited ↔ occurred check_90be3d8a3bbb_14 e :=
  event_iff check_90be3d8a3bbb_14 e
example : tests check_90be3d8a3bbb_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第二十二条（节选）　列入常务委员会年度立法计划的正式项目，应当确定法规草案的提案人和提请时间。
正向行为及其限定核对
-/
def check_90be3d8a3bbb_22 : Rule :=
  ⟨"列入常务委员会年度立法计划的正式项目，", .duty, none, "确定", "法规草案的提案人和提请时间"⟩
theorem rule_90be3d8a3bbb_22 (e : Evidence) :
    review check_90be3d8a3bbb_22 e = .fulfilled ∨ review check_90be3d8a3bbb_22 e = .exercised ∨
      review check_90be3d8a3bbb_22 e = .prohibited ↔ occurred check_90be3d8a3bbb_22 e :=
  event_iff check_90be3d8a3bbb_22 e
example : tests check_90be3d8a3bbb_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第六十条（节选）　地方性法规草案有关内容与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_90be3d8a3bbb_60 : Rule :=
  ⟨"地方性法规草案有关内容与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_90be3d8a3bbb_60 (e : Evidence) :
    review check_90be3d8a3bbb_60 e = .fulfilled ∨ review check_90be3d8a3bbb_60 e = .exercised ∨
      review check_90be3d8a3bbb_60 e = .prohibited ↔ occurred check_90be3d8a3bbb_60 e :=
  event_iff check_90be3d8a3bbb_60 e
example : tests check_90be3d8a3bbb_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第二十六条（节选）　在城市道路运输砂石、渣土、水泥等散装货物或者液体、垃圾、粪便等的车辆，应当保持车容整洁，
正向行为及其限定核对
-/
def check_a084b2183d8e_26 : Rule :=
  ⟨"在城市道路运输砂石、渣土、水泥等散装货物或者液体、垃圾、粪便等的车辆，", .duty, none, "保持", "车容整洁"⟩
theorem rule_a084b2183d8e_26 (e : Evidence) :
    review check_a084b2183d8e_26 e = .fulfilled ∨ review check_a084b2183d8e_26 e = .exercised ∨
      review check_a084b2183d8e_26 e = .prohibited ↔ occurred check_a084b2183d8e_26 e :=
  event_iff check_a084b2183d8e_26 e
example : tests check_a084b2183d8e_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第三十三条（节选）　从事物业管理活动的企业应当具有独立的法人资格，
正向行为及其限定核对
-/
def check_1e496df3e292_33 : Rule :=
  ⟨"从事物业管理活动的企业", .duty, none, "具有", "独立的法人资格"⟩
theorem rule_1e496df3e292_33 (e : Evidence) :
    review check_1e496df3e292_33 e = .fulfilled ∨ review check_1e496df3e292_33 e = .exercised ∨
      review check_1e496df3e292_33 e = .prohibited ↔ occurred check_1e496df3e292_33 e :=
  event_iff check_1e496df3e292_33 e
example : tests check_1e496df3e292_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第二十六条（节选）　红色文化资源的展览展示内容和解说词应当具有准确性、完整性和权威性，
正向行为及其限定核对
-/
def check_1215724c5a0a_26 : Rule :=
  ⟨"红色文化资源的展览展示内容和解说词", .duty, none, "具有", "准确性、完整性和权威性"⟩
theorem rule_1215724c5a0a_26 (e : Evidence) :
    review check_1215724c5a0a_26 e = .fulfilled ∨ review check_1215724c5a0a_26 e = .exercised ∨
      review check_1215724c5a0a_26 e = .prohibited ↔ occurred check_1215724c5a0a_26 e :=
  event_iff check_1215724c5a0a_26 e
example : tests check_1215724c5a0a_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
