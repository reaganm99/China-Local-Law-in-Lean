import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第十九条（节选）　市、县（市、区）人民政府电力管理部门应当指导供电设施产权单位或者管理单位开展供电设施安全管理工作，
正向行为及其限定核对
-/
def check_0ce5bdf6fc37_19 : Rule :=
  ⟨"市、县（市、区）人民政府电力管理部门", .duty, none, "指导", "供电设施产权单位或者管理单位开展供电设施安全管理工作"⟩
theorem rule_0ce5bdf6fc37_19 (e : Evidence) :
    review check_0ce5bdf6fc37_19 e = .fulfilled ∨ review check_0ce5bdf6fc37_19 e = .exercised ∨
      review check_0ce5bdf6fc37_19 e = .prohibited ↔ occurred check_0ce5bdf6fc37_19 e :=
  event_iff check_0ce5bdf6fc37_19 e
example : tests check_0ce5bdf6fc37_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_b2c79f8cedf7_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_b2c79f8cedf7_5 (e : Evidence) :
    review check_b2c79f8cedf7_5 e = .fulfilled ∨ review check_b2c79f8cedf7_5 e = .exercised ∨
      review check_b2c79f8cedf7_5 e = .prohibited ↔ occurred check_b2c79f8cedf7_5 e :=
  event_iff check_b2c79f8cedf7_5 e
example : tests check_b2c79f8cedf7_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第八条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_b2c79f8cedf7_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_b2c79f8cedf7_8 (e : Evidence) :
    review check_b2c79f8cedf7_8 e = .fulfilled ∨ review check_b2c79f8cedf7_8 e = .exercised ∨
      review check_b2c79f8cedf7_8 e = .prohibited ↔ occurred check_b2c79f8cedf7_8 e :=
  event_iff check_b2c79f8cedf7_8 e
example : tests check_b2c79f8cedf7_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第二十六条（节选）　国家机关、国有企事业单位和使用财政性资金的其他组织等应当实行绿色办公，
正向行为及其限定核对
-/
def check_6b16d6615c3e_26 : Rule :=
  ⟨"国家机关、国有企事业单位和使用财政性资金的其他组织等", .duty, none, "实行", "绿色办公"⟩
theorem rule_6b16d6615c3e_26 (e : Evidence) :
    review check_6b16d6615c3e_26 e = .fulfilled ∨ review check_6b16d6615c3e_26 e = .exercised ∨
      review check_6b16d6615c3e_26 e = .prohibited ↔ occurred check_6b16d6615c3e_26 e :=
  event_iff check_6b16d6615c3e_26 e
example : tests check_6b16d6615c3e_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第十条（节选）　广播、电视、报刊和网络媒体等应当做好文明行为促进的宣传工作，
正向行为及其限定核对
-/
def check_72aa8655c830_10 : Rule :=
  ⟨"广播、电视、报刊和网络媒体等", .duty, none, "做好", "文明行为促进的宣传工作"⟩
theorem rule_72aa8655c830_10 (e : Evidence) :
    review check_72aa8655c830_10 e = .fulfilled ∨ review check_72aa8655c830_10 e = .exercised ∨
      review check_72aa8655c830_10 e = .prohibited ↔ occurred check_72aa8655c830_10 e :=
  event_iff check_72aa8655c830_10 e
example : tests check_72aa8655c830_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第二十七条（节选）　七星岩景区实行规定时间开放，进入景区的游览者和其他人员，应当服从景区管理机构的统一管理，
正向行为及其限定核对
-/
def check_ee056cda4e03_27 : Rule :=
  ⟨"七星岩景区实行规定时间开放，进入景区的游览者和其他人员，", .duty, none, "服从", "景区管理机构的统一管理"⟩
theorem rule_ee056cda4e03_27 (e : Evidence) :
    review check_ee056cda4e03_27 e = .fulfilled ∨ review check_ee056cda4e03_27 e = .exercised ∨
      review check_ee056cda4e03_27 e = .prohibited ↔ occurred check_ee056cda4e03_27 e :=
  event_iff check_ee056cda4e03_27 e
example : tests check_ee056cda4e03_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
