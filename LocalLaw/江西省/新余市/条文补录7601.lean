import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第十三条（节选）　乡（镇）村公共设施、公益事业的房屋建设，可以使用农村集体所有土地，
可选行为及其限定核对
-/
def check_62e80ebdc2cd_13 : Rule :=
  ⟨"乡（镇）村公共设施、公益事业的房屋建设，", .option, none, "使用", "农村集体所有土地"⟩
theorem rule_62e80ebdc2cd_13 (e : Evidence) :
    review check_62e80ebdc2cd_13 e = .fulfilled ∨ review check_62e80ebdc2cd_13 e = .exercised ∨
      review check_62e80ebdc2cd_13 e = .prohibited ↔ occurred check_62e80ebdc2cd_13 e :=
  event_iff check_62e80ebdc2cd_13 e
example : tests check_62e80ebdc2cd_13 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第十条（节选）　公民应当维护交通文明，
正向行为及其限定核对
-/
def check_67b52c40a270_10 : Rule :=
  ⟨"公民", .duty, none, "维护", "交通文明"⟩
theorem rule_67b52c40a270_10 (e : Evidence) :
    review check_67b52c40a270_10 e = .fulfilled ∨ review check_67b52c40a270_10 e = .exercised ∨
      review check_67b52c40a270_10 e = .prohibited ↔ occurred check_67b52c40a270_10 e :=
  event_iff check_67b52c40a270_10 e
example : tests check_67b52c40a270_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第十五条（节选）　起草地方性法规草案，应当进行调查研究，
正向行为及其限定核对
-/
def check_f74f5f7998ea_15 : Rule :=
  ⟨"起草地方性法规草案，", .duty, none, "进行", "调查研究"⟩
theorem rule_f74f5f7998ea_15 (e : Evidence) :
    review check_f74f5f7998ea_15 e = .fulfilled ∨ review check_f74f5f7998ea_15 e = .exercised ∨
      review check_f74f5f7998ea_15 e = .prohibited ↔ occurred check_f74f5f7998ea_15 e :=
  event_iff check_f74f5f7998ea_15 e
example : tests check_f74f5f7998ea_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第十一条（节选）　颐养之家设施应当使用统一标识，
正向行为及其限定核对
-/
def check_0ea7872f2569_11 : Rule :=
  ⟨"颐养之家设施", .duty, none, "使用", "统一标识"⟩
theorem rule_0ea7872f2569_11 (e : Evidence) :
    review check_0ea7872f2569_11 e = .fulfilled ∨ review check_0ea7872f2569_11 e = .exercised ∨
      review check_0ea7872f2569_11 e = .prohibited ↔ occurred check_0ea7872f2569_11 e :=
  event_iff check_0ea7872f2569_11 e
example : tests check_0ea7872f2569_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
