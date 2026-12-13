import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第十条（节选）　从事河道采砂的单位或者个人，应当依法缴纳河道砂石资源费和履约保证金。
正向行为及其限定核对
-/
def check_6a4b5f84a57c_10 : Rule :=
  ⟨"从事河道采砂的单位或者个人，", .duty, (some "依法"), "缴纳", "河道砂石资源费和履约保证金"⟩
theorem rule_6a4b5f84a57c_10 (e : Evidence) :
    review check_6a4b5f84a57c_10 e = .fulfilled ∨ review check_6a4b5f84a57c_10 e = .exercised ∨
      review check_6a4b5f84a57c_10 e = .prohibited ↔ occurred check_6a4b5f84a57c_10 e :=
  event_iff check_6a4b5f84a57c_10 e
example : tests check_6a4b5f84a57c_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
