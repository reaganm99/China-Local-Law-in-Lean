import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文节选
第五条（节选）　养犬人应当具有完全民事行为能力，
正向行为及其限定核对
-/
def check_02590ca1111b_5 : Rule :=
  ⟨"养犬人", .duty, none, "具有", "完全民事行为能力"⟩
theorem rule_02590ca1111b_5 (e : Evidence) :
    review check_02590ca1111b_5 e = .fulfilled ∨ review check_02590ca1111b_5 e = .exercised ∨
      review check_02590ca1111b_5 e = .prohibited ↔ occurred check_02590ca1111b_5 e :=
  event_iff check_02590ca1111b_5 e
example : tests check_02590ca1111b_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二十四条（节选）　列入民间传世铜鼓区域性保护的乡（镇）、村应当结合当地民俗、节庆举办民间传世铜鼓展示、展演等活动。
正向行为及其限定核对
-/
def check_f16056c8603f_24 : Rule :=
  ⟨"列入民间传世铜鼓区域性保护的乡（镇）、村", .duty, none, "结合", "当地民俗、节庆举办民间传世铜鼓展示、展演等活动"⟩
theorem rule_f16056c8603f_24 (e : Evidence) :
    review check_f16056c8603f_24 e = .fulfilled ∨ review check_f16056c8603f_24 e = .exercised ∨
      review check_f16056c8603f_24 e = .prohibited ↔ occurred check_f16056c8603f_24 e :=
  event_iff check_f16056c8603f_24 e
example : tests check_f16056c8603f_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第五条（节选）　立法所需经费，应当列入市本级预算。
正向行为及其限定核对
-/
def check_905f717b5231_5 : Rule :=
  ⟨"立法所需经费，", .duty, none, "列入", "市本级预算"⟩
theorem rule_905f717b5231_5 (e : Evidence) :
    review check_905f717b5231_5 e = .fulfilled ∨ review check_905f717b5231_5 e = .exercised ∨
      review check_905f717b5231_5 e = .prohibited ↔ occurred check_905f717b5231_5 e :=
  event_iff check_905f717b5231_5 e
example : tests check_905f717b5231_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第六十六条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_905f717b5231_66 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_905f717b5231_66 (e : Evidence) :
    review check_905f717b5231_66 e = .fulfilled ∨ review check_905f717b5231_66 e = .exercised ∨
      review check_905f717b5231_66 e = .prohibited ↔ occurred check_905f717b5231_66 e :=
  event_iff check_905f717b5231_66 e
example : tests check_905f717b5231_66 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第十三条（节选）　讲解的内容应当具有准确性、完整性、专业性。
正向行为及其限定核对
-/
def check_53e49207fe77_13 : Rule :=
  ⟨"讲解的内容", .duty, none, "具有", "准确性、完整性、专业性"⟩
theorem rule_53e49207fe77_13 (e : Evidence) :
    review check_53e49207fe77_13 e = .fulfilled ∨ review check_53e49207fe77_13 e = .exercised ∨
      review check_53e49207fe77_13 e = .prohibited ↔ occurred check_53e49207fe77_13 e :=
  event_iff check_53e49207fe77_13 e
example : tests check_53e49207fe77_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第二十二条（节选）　开展非物质文化遗产的保护、保存、传承、利用等活动，不得扰乱社会秩序，
禁止行为与对象同案核对
-/
def check_7554250bfca3_22 : Rule :=
  ⟨"开展非物质文化遗产的保护、保存、传承、利用等活动，", .ban, none, "扰乱", "社会秩序"⟩
theorem rule_7554250bfca3_22 (e : Evidence) :
    review check_7554250bfca3_22 e = .fulfilled ∨ review check_7554250bfca3_22 e = .exercised ∨
      review check_7554250bfca3_22 e = .prohibited ↔ occurred check_7554250bfca3_22 e :=
  event_iff check_7554250bfca3_22 e
example : tests check_7554250bfca3_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
