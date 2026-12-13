import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_31c058ae6067_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_31c058ae6067_4 (e : Evidence) :
    review check_31c058ae6067_4 e = .fulfilled ∨ review check_31c058ae6067_4 e = .exercised ∨
      review check_31c058ae6067_4 e = .prohibited ↔ occurred check_31c058ae6067_4 e :=
  event_iff check_31c058ae6067_4 e
example : tests check_31c058ae6067_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_31c058ae6067_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_31c058ae6067_6 (e : Evidence) :
    review check_31c058ae6067_6 e = .fulfilled ∨ review check_31c058ae6067_6 e = .exercised ∨
      review check_31c058ae6067_6 e = .prohibited ↔ occurred check_31c058ae6067_6 e :=
  event_iff check_31c058ae6067_6 e
example : tests check_31c058ae6067_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第十二条（节选）　船舶生活垃圾不得倾倒入海，
禁止行为与对象同案核对
-/
def check_1ce80707bce2_12 : Rule :=
  ⟨"船舶生活垃圾", .ban, none, "倾倒", "入海"⟩
theorem rule_1ce80707bce2_12 (e : Evidence) :
    review check_1ce80707bce2_12 e = .fulfilled ∨ review check_1ce80707bce2_12 e = .exercised ∨
      review check_1ce80707bce2_12 e = .prohibited ↔ occurred check_1ce80707bce2_12 e :=
  event_iff check_1ce80707bce2_12 e
example : tests check_1ce80707bce2_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
