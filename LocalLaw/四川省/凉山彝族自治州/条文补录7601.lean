import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第六条（节选）　自治州立法应当体现人民意志，
正向行为及其限定核对
-/
def check_c870e5fa9ef4_6 : Rule :=
  ⟨"自治州立法", .duty, none, "体现", "人民意志"⟩
theorem rule_c870e5fa9ef4_6 (e : Evidence) :
    review check_c870e5fa9ef4_6 e = .fulfilled ∨ review check_c870e5fa9ef4_6 e = .exercised ∨
      review check_c870e5fa9ef4_6 e = .prohibited ↔ occurred check_c870e5fa9ef4_6 e :=
  event_iff check_c870e5fa9ef4_6 e
example : tests check_c870e5fa9ef4_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第二十条（节选）　宾馆、酒店、娱乐、休闲保健等公共场所的经营者应当做好场所内从业人员艾滋病防治知识宣传，
正向行为及其限定核对
-/
def check_24060305691a_20 : Rule :=
  ⟨"宾馆、酒店、娱乐、休闲保健等公共场所的经营者", .duty, none, "做好", "场所内从业人员艾滋病防治知识宣传"⟩
theorem rule_24060305691a_20 (e : Evidence) :
    review check_24060305691a_20 e = .fulfilled ∨ review check_24060305691a_20 e = .exercised ∨
      review check_24060305691a_20 e = .prohibited ↔ occurred check_24060305691a_20 e :=
  event_iff check_24060305691a_20 e
example : tests check_24060305691a_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
