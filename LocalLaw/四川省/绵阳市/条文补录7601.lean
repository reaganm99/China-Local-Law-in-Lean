import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第六条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_72594047bd5b_6 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_72594047bd5b_6 (e : Evidence) :
    review check_72594047bd5b_6 e = .fulfilled ∨ review check_72594047bd5b_6 e = .exercised ∨
      review check_72594047bd5b_6 e = .prohibited ↔ occurred check_72594047bd5b_6 e :=
  event_iff check_72594047bd5b_6 e
example : tests check_72594047bd5b_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第八条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_72594047bd5b_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_72594047bd5b_8 (e : Evidence) :
    review check_72594047bd5b_8 e = .fulfilled ∨ review check_72594047bd5b_8 e = .exercised ∨
      review check_72594047bd5b_8 e = .prohibited ↔ occurred check_72594047bd5b_8 e :=
  event_iff check_72594047bd5b_8 e
example : tests check_72594047bd5b_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第五十一条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_72594047bd5b_51 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_72594047bd5b_51 (e : Evidence) :
    review check_72594047bd5b_51 e = .fulfilled ∨ review check_72594047bd5b_51 e = .exercised ∨
      review check_72594047bd5b_51 e = .prohibited ↔ occurred check_72594047bd5b_51 e :=
  event_iff check_72594047bd5b_51 e
example : tests check_72594047bd5b_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第三十七条（节选）　在历史文化街区建设控制地带内新建、扩建、改建建（构）筑物或者其他设施的，应当符合保护规划，
正向行为及其限定核对
-/
def check_08d775fd3901_37 : Rule :=
  ⟨"在历史文化街区建设控制地带内新建、扩建、改建建（构）筑物或者其他设施的，", .duty, none, "符合", "保护规划"⟩
theorem rule_08d775fd3901_37 (e : Evidence) :
    review check_08d775fd3901_37 e = .fulfilled ∨ review check_08d775fd3901_37 e = .exercised ∨
      review check_08d775fd3901_37 e = .prohibited ↔ occurred check_08d775fd3901_37 e :=
  event_iff check_08d775fd3901_37 e
example : tests check_08d775fd3901_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第十七条（节选）　新建架空管线应当符合城市容貌标准及其他有关规范要求，
正向行为及其限定核对
-/
def check_76429ab315e3_17 : Rule :=
  ⟨"新建架空管线", .duty, none, "符合", "城市容貌标准及其他有关规范要求"⟩
theorem rule_76429ab315e3_17 (e : Evidence) :
    review check_76429ab315e3_17 e = .fulfilled ∨ review check_76429ab315e3_17 e = .exercised ∨
      review check_76429ab315e3_17 e = .prohibited ↔ occurred check_76429ab315e3_17 e :=
  event_iff check_76429ab315e3_17 e
example : tests check_76429ab315e3_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第三十五条（节选）　新建、改建、扩建城市道路项目的功能照明装灯率应当达到百分之百。
正向行为及其限定核对
-/
def check_76429ab315e3_35 : Rule :=
  ⟨"新建、改建、扩建城市道路项目的功能照明装灯率", .duty, none, "达到", "百分之百"⟩
theorem rule_76429ab315e3_35 (e : Evidence) :
    review check_76429ab315e3_35 e = .fulfilled ∨ review check_76429ab315e3_35 e = .exercised ∨
      review check_76429ab315e3_35 e = .prohibited ↔ occurred check_76429ab315e3_35 e :=
  event_iff check_76429ab315e3_35 e
example : tests check_76429ab315e3_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
