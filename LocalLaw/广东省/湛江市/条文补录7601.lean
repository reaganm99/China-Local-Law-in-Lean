import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_8f14e4ea4198_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_8f14e4ea4198_4 (e : Evidence) :
    review check_8f14e4ea4198_4 e = .fulfilled ∨ review check_8f14e4ea4198_4 e = .exercised ∨
      review check_8f14e4ea4198_4 e = .prohibited ↔ occurred check_8f14e4ea4198_4 e :=
  event_iff check_8f14e4ea4198_4 e
example : tests check_8f14e4ea4198_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_8f14e4ea4198_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_8f14e4ea4198_5 (e : Evidence) :
    review check_8f14e4ea4198_5 e = .fulfilled ∨ review check_8f14e4ea4198_5 e = .exercised ∨
      review check_8f14e4ea4198_5 e = .prohibited ↔ occurred check_8f14e4ea4198_5 e :=
  event_iff check_8f14e4ea4198_5 e
example : tests check_8f14e4ea4198_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第二十七条（节选）　城市照明应当符合生态保护、环境保护的要求，
正向行为及其限定核对
-/
def check_da9342de2aa1_27 : Rule :=
  ⟨"城市照明", .duty, none, "符合", "生态保护、环境保护的要求"⟩
theorem rule_da9342de2aa1_27 (e : Evidence) :
    review check_da9342de2aa1_27 e = .fulfilled ∨ review check_da9342de2aa1_27 e = .exercised ∨
      review check_da9342de2aa1_27 e = .prohibited ↔ occurred check_da9342de2aa1_27 e :=
  event_iff check_da9342de2aa1_27 e
example : tests check_da9342de2aa1_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第四十三条（节选）　饲养宠物不得影响公共场所环境卫生，
禁止行为与对象同案核对
-/
def check_da9342de2aa1_43 : Rule :=
  ⟨"饲养宠物", .ban, none, "影响", "公共场所环境卫生"⟩
theorem rule_da9342de2aa1_43 (e : Evidence) :
    review check_da9342de2aa1_43 e = .fulfilled ∨ review check_da9342de2aa1_43 e = .exercised ∨
      review check_da9342de2aa1_43 e = .prohibited ↔ occurred check_da9342de2aa1_43 e :=
  event_iff check_da9342de2aa1_43 e
example : tests check_da9342de2aa1_43 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第四十四条（节选）　废品收购单位或者个人应当保持收购场所干净整洁，
正向行为及其限定核对
-/
def check_da9342de2aa1_44 : Rule :=
  ⟨"废品收购单位或者个人", .duty, none, "保持", "收购场所干净整洁"⟩
theorem rule_da9342de2aa1_44 (e : Evidence) :
    review check_da9342de2aa1_44 e = .fulfilled ∨ review check_da9342de2aa1_44 e = .exercised ∨
      review check_da9342de2aa1_44 e = .prohibited ↔ occurred check_da9342de2aa1_44 e :=
  event_iff check_da9342de2aa1_44 e
example : tests check_da9342de2aa1_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第十一条（节选）　湖光岩景区内的单位、个人和游客应当保护湖光岩景区的水体、火山地质遗迹、地形地貌、林草植被、文物古迹、园林建筑、石雕石刻和各项设施。
正向行为及其限定核对
-/
def check_d16a7ba4c34c_11 : Rule :=
  ⟨"湖光岩景区内的单位、个人和游客", .duty, none, "保护", "湖光岩景区的水体、火山地质遗迹、地形地貌、林草植被、文物古迹、园林建筑、石雕石刻和各项设施"⟩
theorem rule_d16a7ba4c34c_11 (e : Evidence) :
    review check_d16a7ba4c34c_11 e = .fulfilled ∨ review check_d16a7ba4c34c_11 e = .exercised ∨
      review check_d16a7ba4c34c_11 e = .prohibited ↔ occurred check_d16a7ba4c34c_11 e :=
  event_iff check_d16a7ba4c34c_11 e
example : tests check_d16a7ba4c34c_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
原文节选
第二十六条（节选）　市人民政府应当加强湖光岩景区外围保护地带的规划管理，
正向行为及其限定核对
-/
def check_d16a7ba4c34c_26 : Rule :=
  ⟨"市人民政府", .duty, none, "加强", "湖光岩景区外围保护地带的规划管理"⟩
theorem rule_d16a7ba4c34c_26 (e : Evidence) :
    review check_d16a7ba4c34c_26 e = .fulfilled ∨ review check_d16a7ba4c34c_26 e = .exercised ∨
      review check_d16a7ba4c34c_26 e = .prohibited ↔ occurred check_d16a7ba4c34c_26 e :=
  event_iff check_d16a7ba4c34c_26 e
example : tests check_d16a7ba4c34c_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
