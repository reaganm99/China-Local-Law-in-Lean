import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_6a796ffe9ec2_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_6a796ffe9ec2_5 (e : Evidence) :
    review check_6a796ffe9ec2_5 e = .fulfilled ∨ review check_6a796ffe9ec2_5 e = .exercised ∨
      review check_6a796ffe9ec2_5 e = .prohibited ↔ occurred check_6a796ffe9ec2_5 e :=
  event_iff check_6a796ffe9ec2_5 e
example : tests check_6a796ffe9ec2_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第七条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_6a796ffe9ec2_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_6a796ffe9ec2_7 (e : Evidence) :
    review check_6a796ffe9ec2_7 e = .fulfilled ∨ review check_6a796ffe9ec2_7 e = .exercised ∨
      review check_6a796ffe9ec2_7 e = .prohibited ↔ occurred check_6a796ffe9ec2_7 e :=
  event_iff check_6a796ffe9ec2_7 e
example : tests check_6a796ffe9ec2_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第六十二条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_6a796ffe9ec2_62 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_6a796ffe9ec2_62 (e : Evidence) :
    review check_6a796ffe9ec2_62 e = .fulfilled ∨ review check_6a796ffe9ec2_62 e = .exercised ∨
      review check_6a796ffe9ec2_62 e = .prohibited ↔ occurred check_6a796ffe9ec2_62 e :=
  event_iff check_6a796ffe9ec2_62 e
example : tests check_6a796ffe9ec2_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第十五条（节选）　制定居民管理公约，应当尊重社会公德，
正向行为及其限定核对
-/
def check_4242d7f52e37_15 : Rule :=
  ⟨"制定居民管理公约，", .duty, none, "尊重", "社会公德"⟩
theorem rule_4242d7f52e37_15 (e : Evidence) :
    review check_4242d7f52e37_15 e = .fulfilled ∨ review check_4242d7f52e37_15 e = .exercised ∨
      review check_4242d7f52e37_15 e = .prohibited ↔ occurred check_4242d7f52e37_15 e :=
  event_iff check_4242d7f52e37_15 e
example : tests check_4242d7f52e37_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第十六条（节选）　村级河（湖）长向乡级河长制办公室报告的事项，乡级河长制办公室应当做好记录并及时报告县（区）人民政府相关主管部门、乡（镇）人民政府或者街道办事处。
正向行为及其限定核对
-/
def check_8ed7f38ad01a_16 : Rule :=
  ⟨"村级河（湖）长向乡级河长制办公室报告的事项，乡级河长制办公室", .duty, none, "做好", "记录并及时报告县（区）人民政府相关主管部门、乡（镇）人民政府或者街道办事处"⟩
theorem rule_8ed7f38ad01a_16 (e : Evidence) :
    review check_8ed7f38ad01a_16 e = .fulfilled ∨ review check_8ed7f38ad01a_16 e = .exercised ∨
      review check_8ed7f38ad01a_16 e = .prohibited ↔ occurred check_8ed7f38ad01a_16 e :=
  event_iff check_8ed7f38ad01a_16 e
example : tests check_8ed7f38ad01a_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第十五条（节选）　农业生产主体在全国有机农产品基地范围内从事农事活动，应当使用有机植物生产中的植物保护产品目录、有机植物生产中的土壤培肥和改良物质目录以内的物质。
正向行为及其限定核对
-/
def check_93b4615cd526_15 : Rule :=
  ⟨"农业生产主体在全国有机农产品基地范围内从事农事活动，", .duty, none, "使用", "有机植物生产中的植物保护产品目录、有机植物生产中的土壤培肥和改良物质目录以内的物质"⟩
theorem rule_93b4615cd526_15 (e : Evidence) :
    review check_93b4615cd526_15 e = .fulfilled ∨ review check_93b4615cd526_15 e = .exercised ∨
      review check_93b4615cd526_15 e = .prohibited ↔ occurred check_93b4615cd526_15 e :=
  event_iff check_93b4615cd526_15 e
example : tests check_93b4615cd526_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
