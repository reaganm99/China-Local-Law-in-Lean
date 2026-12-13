import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第十三条（节选）　公园绿地的地下空间开发利用不得影响植物正常生长，
禁止行为与对象同案核对
-/
def check_556298360920_13 : Rule :=
  ⟨"公园绿地的地下空间开发利用", .ban, none, "影响", "植物正常生长"⟩
theorem rule_556298360920_13 (e : Evidence) :
    review check_556298360920_13 e = .fulfilled ∨ review check_556298360920_13 e = .exercised ∨
      review check_556298360920_13 e = .prohibited ↔ occurred check_556298360920_13 e :=
  event_iff check_556298360920_13 e
example : tests check_556298360920_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_39c4f781ddd1_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_39c4f781ddd1_4 (e : Evidence) :
    review check_39c4f781ddd1_4 e = .fulfilled ∨ review check_39c4f781ddd1_4 e = .exercised ∨
      review check_39c4f781ddd1_4 e = .prohibited ↔ occurred check_39c4f781ddd1_4 e :=
  event_iff check_39c4f781ddd1_4 e
example : tests check_39c4f781ddd1_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第五条（节选）　地方立法应当适应发展和改革需要，
正向行为及其限定核对
-/
def check_39c4f781ddd1_5 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "发展和改革需要"⟩
theorem rule_39c4f781ddd1_5 (e : Evidence) :
    review check_39c4f781ddd1_5 e = .fulfilled ∨ review check_39c4f781ddd1_5 e = .exercised ∨
      review check_39c4f781ddd1_5 e = .prohibited ↔ occurred check_39c4f781ddd1_5 e :=
  event_iff check_39c4f781ddd1_5 e
example : tests check_39c4f781ddd1_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第十八条（节选）　在漠阳江流域从事地下勘探、采矿、工程降排水、地下空间开发利用等可能干扰地下含水层的活动，应当采取措施防止污染或者破坏地下水资源。
正向行为及其限定核对
-/
def check_324fa73f4996_18 : Rule :=
  ⟨"在漠阳江流域从事地下勘探、采矿、工程降排水、地下空间开发利用等可能干扰地下含水层的活动，", .duty, none, "采取措施", "防止污染或者破坏地下水资源"⟩
theorem rule_324fa73f4996_18 (e : Evidence) :
    review check_324fa73f4996_18 e = .fulfilled ∨ review check_324fa73f4996_18 e = .exercised ∨
      review check_324fa73f4996_18 e = .prohibited ↔ occurred check_324fa73f4996_18 e :=
  event_iff check_324fa73f4996_18 e
example : tests check_324fa73f4996_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
