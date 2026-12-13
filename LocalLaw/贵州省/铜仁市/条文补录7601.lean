import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第三十条（节选）　铜仁古城内文物保护单位在保障文物安全和人员安全的前提下，可以结合其自身特点依法进行保护性利用。
可选行为及其限定核对
-/
def check_4e55d11009e5_30 : Rule :=
  ⟨"铜仁古城内文物保护单位在保障文物安全和人员安全的前提下，", .option, none, "结合", "其自身特点依法进行保护性利用"⟩
theorem rule_4e55d11009e5_30 (e : Evidence) :
    review check_4e55d11009e5_30 e = .fulfilled ∨ review check_4e55d11009e5_30 e = .exercised ∨
      review check_4e55d11009e5_30 e = .prohibited ↔ occurred check_4e55d11009e5_30 e :=
  event_iff check_4e55d11009e5_30 e
example : tests check_4e55d11009e5_30 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第十五条（节选）　村民确需建住宅的，应当依法取得有关建房手续，
正向行为及其限定核对
-/
def check_aa4f062b9e25_15 : Rule :=
  ⟨"村民确需建住宅的，", .duty, (some "依法"), "取得", "有关建房手续"⟩
theorem rule_aa4f062b9e25_15 (e : Evidence) :
    review check_aa4f062b9e25_15 e = .fulfilled ∨ review check_aa4f062b9e25_15 e = .exercised ∨
      review check_aa4f062b9e25_15 e = .prohibited ↔ occurred check_aa4f062b9e25_15 e :=
  event_iff check_aa4f062b9e25_15 e
example : tests check_aa4f062b9e25_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第九条（节选）　传统村落应当实行整体保护，
正向行为及其限定核对
-/
def check_04718a3f0212_9 : Rule :=
  ⟨"传统村落", .duty, none, "实行", "整体保护"⟩
theorem rule_04718a3f0212_9 (e : Evidence) :
    review check_04718a3f0212_9 e = .fulfilled ∨ review check_04718a3f0212_9 e = .exercised ∨
      review check_04718a3f0212_9 e = .prohibited ↔ occurred check_04718a3f0212_9 e :=
  event_iff check_04718a3f0212_9 e
example : tests check_04718a3f0212_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第二十一条（节选）　传统村落的保护应当保障村（居）民合法权益。
正向行为及其限定核对
-/
def check_04718a3f0212_21 : Rule :=
  ⟨"传统村落的保护", .duty, none, "保障", "村（居）民合法权益"⟩
theorem rule_04718a3f0212_21 (e : Evidence) :
    review check_04718a3f0212_21 e = .fulfilled ∨ review check_04718a3f0212_21 e = .exercised ∨
      review check_04718a3f0212_21 e = .prohibited ↔ occurred check_04718a3f0212_21 e :=
  event_iff check_04718a3f0212_21 e
example : tests check_04718a3f0212_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第十三条（节选）　管理规约应当体现公平、公正，
正向行为及其限定核对
-/
def check_adebd5adb14a_13 : Rule :=
  ⟨"管理规约", .duty, none, "体现", "公平、公正"⟩
theorem rule_adebd5adb14a_13 (e : Evidence) :
    review check_adebd5adb14a_13 e = .fulfilled ∨ review check_adebd5adb14a_13 e = .exercised ∨
      review check_adebd5adb14a_13 e = .prohibited ↔ occurred check_adebd5adb14a_13 e :=
  event_iff check_adebd5adb14a_13 e
example : tests check_adebd5adb14a_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第六条（节选）　市、县、乡级人民政府和有关部门应当加强对本条例和道路交通安全知识的宣传，
正向行为及其限定核对
-/
def check_a1ac5bac45f4_6 : Rule :=
  ⟨"市、县、乡级人民政府和有关部门", .duty, none, "加强", "对本条例和道路交通安全知识的宣传"⟩
theorem rule_a1ac5bac45f4_6 (e : Evidence) :
    review check_a1ac5bac45f4_6 e = .fulfilled ∨ review check_a1ac5bac45f4_6 e = .exercised ∨
      review check_a1ac5bac45f4_6 e = .prohibited ↔ occurred check_a1ac5bac45f4_6 e :=
  event_iff check_a1ac5bac45f4_6 e
example : tests check_a1ac5bac45f4_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
