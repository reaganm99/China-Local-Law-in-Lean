import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_2a8025cadf57_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_2a8025cadf57_5 (e : Evidence) :
    review check_2a8025cadf57_5 e = .fulfilled ∨ review check_2a8025cadf57_5 e = .exercised ∨
      review check_2a8025cadf57_5 e = .prohibited ↔ occurred check_2a8025cadf57_5 e :=
  event_iff check_2a8025cadf57_5 e
example : tests check_2a8025cadf57_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第八条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_2a8025cadf57_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_2a8025cadf57_8 (e : Evidence) :
    review check_2a8025cadf57_8 e = .fulfilled ∨ review check_2a8025cadf57_8 e = .exercised ∨
      review check_2a8025cadf57_8 e = .prohibited ↔ occurred check_2a8025cadf57_8 e :=
  event_iff check_2a8025cadf57_8 e
example : tests check_2a8025cadf57_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第十七条（节选）　年度立法计划应当明确法规草案拟提请市人民代表大会或者常务委员会会议审议的时间。
正向行为及其限定核对
-/
def check_2a8025cadf57_17 : Rule :=
  ⟨"年度立法计划", .duty, none, "明确", "法规草案拟提请市人民代表大会或者常务委员会会议审议的时间"⟩
theorem rule_2a8025cadf57_17 (e : Evidence) :
    review check_2a8025cadf57_17 e = .fulfilled ∨ review check_2a8025cadf57_17 e = .exercised ∨
      review check_2a8025cadf57_17 e = .prohibited ↔ occurred check_2a8025cadf57_17 e :=
  event_iff check_2a8025cadf57_17 e
example : tests check_2a8025cadf57_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第六十三条（节选）　地方性法规草案与本市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_2a8025cadf57_63 : Rule :=
  ⟨"地方性法规草案与本市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_2a8025cadf57_63 (e : Evidence) :
    review check_2a8025cadf57_63 e = .fulfilled ∨ review check_2a8025cadf57_63 e = .exercised ∨
      review check_2a8025cadf57_63 e = .prohibited ↔ occurred check_2a8025cadf57_63 e :=
  event_iff check_2a8025cadf57_63 e
example : tests check_2a8025cadf57_63 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第二十条（节选）　市、县（市、区）人民政府和工业园区管理机构应当依法落实工业园区土地使用退出机制，
正向行为及其限定核对
-/
def check_116f64bd05ae_20 : Rule :=
  ⟨"市、县（市、区）人民政府和工业园区管理机构", .duty, (some "依法"), "落实", "工业园区土地使用退出机制"⟩
theorem rule_116f64bd05ae_20 (e : Evidence) :
    review check_116f64bd05ae_20 e = .fulfilled ∨ review check_116f64bd05ae_20 e = .exercised ∨
      review check_116f64bd05ae_20 e = .prohibited ↔ occurred check_116f64bd05ae_20 e :=
  event_iff check_116f64bd05ae_20 e
example : tests check_116f64bd05ae_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第二十条（节选）　产生粉尘等大气污染物的石材生产加工应当采用湿法作业等清洁生产工艺，
正向行为及其限定核对
-/
def check_4f588c050059_20 : Rule :=
  ⟨"产生粉尘等大气污染物的石材生产加工", .duty, none, "采用", "湿法作业等清洁生产工艺"⟩
theorem rule_4f588c050059_20 (e : Evidence) :
    review check_4f588c050059_20 e = .fulfilled ∨ review check_4f588c050059_20 e = .exercised ∨
      review check_4f588c050059_20 e = .prohibited ↔ occurred check_4f588c050059_20 e :=
  event_iff check_4f588c050059_20 e
example : tests check_4f588c050059_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
