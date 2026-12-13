import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第五条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_77da23ff9927_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_77da23ff9927_5 (e : Evidence) :
    review check_77da23ff9927_5 e = .fulfilled ∨ review check_77da23ff9927_5 e = .exercised ∨
      review check_77da23ff9927_5 e = .prohibited ↔ occurred check_77da23ff9927_5 e :=
  event_iff check_77da23ff9927_5 e
example : tests check_77da23ff9927_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第八条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_77da23ff9927_8 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_77da23ff9927_8 (e : Evidence) :
    review check_77da23ff9927_8 e = .fulfilled ∨ review check_77da23ff9927_8 e = .exercised ∨
      review check_77da23ff9927_8 e = .prohibited ↔ occurred check_77da23ff9927_8 e :=
  event_iff check_77da23ff9927_8 e
example : tests check_77da23ff9927_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第十八条（节选）　年度立法计划应当明确法规草案拟提请市人民代表大会或者常务委员会会议审议的时间。
正向行为及其限定核对
-/
def check_77da23ff9927_18 : Rule :=
  ⟨"年度立法计划", .duty, none, "明确", "法规草案拟提请市人民代表大会或者常务委员会会议审议的时间"⟩
theorem rule_77da23ff9927_18 (e : Evidence) :
    review check_77da23ff9927_18 e = .fulfilled ∨ review check_77da23ff9927_18 e = .exercised ∨
      review check_77da23ff9927_18 e = .prohibited ↔ occurred check_77da23ff9927_18 e :=
  event_iff check_77da23ff9927_18 e
example : tests check_77da23ff9927_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第四十一条（节选）　地方性法规草案与本市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_77da23ff9927_41 : Rule :=
  ⟨"地方性法规草案与本市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_77da23ff9927_41 (e : Evidence) :
    review check_77da23ff9927_41 e = .fulfilled ∨ review check_77da23ff9927_41 e = .exercised ∨
      review check_77da23ff9927_41 e = .prohibited ↔ occurred check_77da23ff9927_41 e :=
  event_iff check_77da23ff9927_41 e
example : tests check_77da23ff9927_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第二十九条（节选）　从事餐饮服务的，应当依法安装油烟净化、污水收集处理设施，
正向行为及其限定核对
-/
def check_fa0e74f8f417_29 : Rule :=
  ⟨"从事餐饮服务的，", .duty, (some "依法"), "安装", "油烟净化、污水收集处理设施"⟩
theorem rule_fa0e74f8f417_29 (e : Evidence) :
    review check_fa0e74f8f417_29 e = .fulfilled ∨ review check_fa0e74f8f417_29 e = .exercised ∨
      review check_fa0e74f8f417_29 e = .prohibited ↔ occurred check_fa0e74f8f417_29 e :=
  event_iff check_fa0e74f8f417_29 e
example : tests check_fa0e74f8f417_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第十七条（节选）　洗染经营者应当使用具有净化回收装置的密闭式干洗设备，
正向行为及其限定核对
-/
def check_f323c20a92b8_17 : Rule :=
  ⟨"洗染经营者", .duty, none, "使用", "具有净化回收装置的密闭式干洗设备"⟩
theorem rule_f323c20a92b8_17 (e : Evidence) :
    review check_f323c20a92b8_17 e = .fulfilled ∨ review check_f323c20a92b8_17 e = .exercised ∨
      review check_f323c20a92b8_17 e = .prohibited ↔ occurred check_f323c20a92b8_17 e :=
  event_iff check_f323c20a92b8_17 e
example : tests check_f323c20a92b8_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第十条（节选）　公民应当维护公共卫生和公共场所干净、整齐，
正向行为及其限定核对
-/
def check_c6ed0a405891_10 : Rule :=
  ⟨"公民", .duty, none, "维护", "公共卫生和公共场所干净、整齐"⟩
theorem rule_c6ed0a405891_10 (e : Evidence) :
    review check_c6ed0a405891_10 e = .fulfilled ∨ review check_c6ed0a405891_10 e = .exercised ∨
      review check_c6ed0a405891_10 e = .prohibited ↔ occurred check_c6ed0a405891_10 e :=
  event_iff check_c6ed0a405891_10 e
example : tests check_c6ed0a405891_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第十一条（节选）　公民和有关经营者应当自觉维护城市公共形象，
正向行为及其限定核对
-/
def check_c6ed0a405891_11 : Rule :=
  ⟨"公民和有关经营者", .duty, (some "自觉"), "维护", "城市公共形象"⟩
theorem rule_c6ed0a405891_11 (e : Evidence) :
    review check_c6ed0a405891_11 e = .fulfilled ∨ review check_c6ed0a405891_11 e = .exercised ∨
      review check_c6ed0a405891_11 e = .prohibited ↔ occurred check_c6ed0a405891_11 e :=
  event_iff check_c6ed0a405891_11 e
example : tests check_c6ed0a405891_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第十三条（节选）　公民应当维护城乡社区公共秩序，
正向行为及其限定核对
-/
def check_c6ed0a405891_13 : Rule :=
  ⟨"公民", .duty, none, "维护", "城乡社区公共秩序"⟩
theorem rule_c6ed0a405891_13 (e : Evidence) :
    review check_c6ed0a405891_13 e = .fulfilled ∨ review check_c6ed0a405891_13 e = .exercised ∨
      review check_c6ed0a405891_13 e = .prohibited ↔ occurred check_c6ed0a405891_13 e :=
  event_iff check_c6ed0a405891_13 e
example : tests check_c6ed0a405891_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第十九条（节选）　公民应当维护观演观赛秩序，
正向行为及其限定核对
-/
def check_c6ed0a405891_19 : Rule :=
  ⟨"公民", .duty, none, "维护", "观演观赛秩序"⟩
theorem rule_c6ed0a405891_19 (e : Evidence) :
    review check_c6ed0a405891_19 e = .fulfilled ∨ review check_c6ed0a405891_19 e = .exercised ∨
      review check_c6ed0a405891_19 e = .prohibited ↔ occurred check_c6ed0a405891_19 e :=
  event_iff check_c6ed0a405891_19 e
example : tests check_c6ed0a405891_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第二十四条（节选）　在校学生（含校车上、寄宿）应当服从学校安排，
正向行为及其限定核对
-/
def check_5b537ffb3585_24 : Rule :=
  ⟨"在校学生（含校车上、寄宿）", .duty, none, "服从", "学校安排"⟩
theorem rule_5b537ffb3585_24 (e : Evidence) :
    review check_5b537ffb3585_24 e = .fulfilled ∨ review check_5b537ffb3585_24 e = .exercised ∨
      review check_5b537ffb3585_24 e = .prohibited ↔ occurred check_5b537ffb3585_24 e :=
  event_iff check_5b537ffb3585_24 e
example : tests check_5b537ffb3585_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第十三条（节选）　市发展改革、工业和信息化、商务等主管部门应当做好节约能源工作，
正向行为及其限定核对
-/
def check_01c1ef5b7e52_13 : Rule :=
  ⟨"市发展改革、工业和信息化、商务等主管部门", .duty, none, "做好", "节约能源工作"⟩
theorem rule_01c1ef5b7e52_13 (e : Evidence) :
    review check_01c1ef5b7e52_13 e = .fulfilled ∨ review check_01c1ef5b7e52_13 e = .exercised ∨
      review check_01c1ef5b7e52_13 e = .prohibited ↔ occurred check_01c1ef5b7e52_13 e :=
  event_iff check_01c1ef5b7e52_13 e
example : tests check_01c1ef5b7e52_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第十五条（节选）　区域性整体保护应当尊重当地居民的意愿，
正向行为及其限定核对
-/
def check_3dc571c50201_15 : Rule :=
  ⟨"区域性整体保护", .duty, none, "尊重", "当地居民的意愿"⟩
theorem rule_3dc571c50201_15 (e : Evidence) :
    review check_3dc571c50201_15 e = .fulfilled ∨ review check_3dc571c50201_15 e = .exercised ∨
      review check_3dc571c50201_15 e = .prohibited ↔ occurred check_3dc571c50201_15 e :=
  event_iff check_3dc571c50201_15 e
example : tests check_3dc571c50201_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第十六条（节选）　对列入市级、镇（街道）级非物质文化遗产代表性项目名录的项目，市文化主管部门、镇人民政府（街道办事处）可以认定本级代表性传承人。
可选行为及其限定核对
-/
def check_3dc571c50201_16 : Rule :=
  ⟨"对列入市级、镇（街道）级非物质文化遗产代表性项目名录的项目，市文化主管部门、镇人民政府（街道办事处）", .option, none, "认定", "本级代表性传承人"⟩
theorem rule_3dc571c50201_16 (e : Evidence) :
    review check_3dc571c50201_16 e = .fulfilled ∨ review check_3dc571c50201_16 e = .exercised ∨
      review check_3dc571c50201_16 e = .prohibited ↔ occurred check_3dc571c50201_16 e :=
  event_iff check_3dc571c50201_16 e
example : tests check_3dc571c50201_16 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
