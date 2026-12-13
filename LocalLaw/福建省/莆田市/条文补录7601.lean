import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第四条（节选）　制定地方性法规应当严格遵循立法法规定的各项基本原则，
正向行为及其限定核对
-/
def check_2653133ec44d_4 : Rule :=
  ⟨"制定地方性法规", .duty, (some "严格"), "遵循", "立法法规定的各项基本原则"⟩
theorem rule_2653133ec44d_4 (e : Evidence) :
    review check_2653133ec44d_4 e = .fulfilled ∨ review check_2653133ec44d_4 e = .exercised ∨
      review check_2653133ec44d_4 e = .prohibited ↔ occurred check_2653133ec44d_4 e :=
  event_iff check_2653133ec44d_4 e
example : tests check_2653133ec44d_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第四十八条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_2653133ec44d_48 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_2653133ec44d_48 (e : Evidence) :
    review check_2653133ec44d_48 e = .fulfilled ∨ review check_2653133ec44d_48 e = .exercised ∨
      review check_2653133ec44d_48 e = .prohibited ↔ occurred check_2653133ec44d_48 e :=
  event_iff check_2653133ec44d_48 e
example : tests check_2653133ec44d_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第三十一条（节选）　环境卫生设施的管理或者运营单位应当做好环境卫生设施的维修、保养工作，
正向行为及其限定核对
-/
def check_eed03bb2e2ef_31 : Rule :=
  ⟨"环境卫生设施的管理或者运营单位", .duty, none, "做好", "环境卫生设施的维修、保养工作"⟩
theorem rule_eed03bb2e2ef_31 (e : Evidence) :
    review check_eed03bb2e2ef_31 e = .fulfilled ∨ review check_eed03bb2e2ef_31 e = .exercised ∨
      review check_eed03bb2e2ef_31 e = .prohibited ↔ occurred check_eed03bb2e2ef_31 e :=
  event_iff check_eed03bb2e2ef_31 e
example : tests check_eed03bb2e2ef_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第十六条（节选）　城市内河管理应当维护莆田历史文化名城风貌，
正向行为及其限定核对
-/
def check_af721c0a1854_16 : Rule :=
  ⟨"城市内河管理", .duty, none, "维护", "莆田历史文化名城风貌"⟩
theorem rule_af721c0a1854_16 (e : Evidence) :
    review check_af721c0a1854_16 e = .fulfilled ∨ review check_af721c0a1854_16 e = .exercised ∨
      review check_af721c0a1854_16 e = .prohibited ↔ occurred check_af721c0a1854_16 e :=
  event_iff check_af721c0a1854_16 e
example : tests check_af721c0a1854_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第十七条（节选）　流域干流河口区域水质应当符合水功能区划和水环境功能区划的要求，
正向行为及其限定核对
-/
def check_e0ba4add2a02_17 : Rule :=
  ⟨"流域干流河口区域水质", .duty, none, "符合", "水功能区划和水环境功能区划的要求"⟩
theorem rule_e0ba4add2a02_17 (e : Evidence) :
    review check_e0ba4add2a02_17 e = .fulfilled ∨ review check_e0ba4add2a02_17 e = .exercised ∨
      review check_e0ba4add2a02_17 e = .prohibited ↔ occurred check_e0ba4add2a02_17 e :=
  event_iff check_e0ba4add2a02_17 e
example : tests check_e0ba4add2a02_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第十九条（节选）　本市行政区域内的山体、沙滩、湿地等保护工作机制，可以参照适用本条例。
可选行为及其限定核对
-/
def check_684c6c0030a3_19 : Rule :=
  ⟨"本市行政区域内的山体、沙滩、湿地等保护工作机制，", .option, none, "参照", "适用本条例"⟩
theorem rule_684c6c0030a3_19 (e : Evidence) :
    review check_684c6c0030a3_19 e = .fulfilled ∨ review check_684c6c0030a3_19 e = .exercised ∨
      review check_684c6c0030a3_19 e = .prohibited ↔ occurred check_684c6c0030a3_19 e :=
  event_iff check_684c6c0030a3_19 e
example : tests check_684c6c0030a3_19 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
