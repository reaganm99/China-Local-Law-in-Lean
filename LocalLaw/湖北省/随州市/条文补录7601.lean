import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第八条（节选）　公民应当维护公共秩序，
正向行为及其限定核对
-/
def check_33408a3b4faf_8 : Rule :=
  ⟨"公民", .duty, none, "维护", "公共秩序"⟩
theorem rule_33408a3b4faf_8 (e : Evidence) :
    review check_33408a3b4faf_8 e = .fulfilled ∨ review check_33408a3b4faf_8 e = .exercised ∨
      review check_33408a3b4faf_8 e = .prohibited ↔ occurred check_33408a3b4faf_8 e :=
  event_iff check_33408a3b4faf_8 e
example : tests check_33408a3b4faf_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第十三条（节选）　独立建设的停车设施应当进行交通影响评价，
正向行为及其限定核对
-/
def check_daadd49ada24_13 : Rule :=
  ⟨"独立建设的停车设施", .duty, none, "进行", "交通影响评价"⟩
theorem rule_daadd49ada24_13 (e : Evidence) :
    review check_daadd49ada24_13 e = .fulfilled ∨ review check_daadd49ada24_13 e = .exercised ∨
      review check_daadd49ada24_13 e = .prohibited ↔ occurred check_daadd49ada24_13 e :=
  event_iff check_daadd49ada24_13 e
example : tests check_daadd49ada24_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第十六条（节选）　建设机械式或者自走式立体停车设施的，应当符合相关安全规定，
正向行为及其限定核对
-/
def check_daadd49ada24_16 : Rule :=
  ⟨"建设机械式或者自走式立体停车设施的，", .duty, none, "符合", "相关安全规定"⟩
theorem rule_daadd49ada24_16 (e : Evidence) :
    review check_daadd49ada24_16 e = .fulfilled ∨ review check_daadd49ada24_16 e = .exercised ∨
      review check_daadd49ada24_16 e = .prohibited ↔ occurred check_daadd49ada24_16 e :=
  event_iff check_daadd49ada24_16 e
example : tests check_daadd49ada24_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《随州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
原文节选
第二十九条（节选）　国家机关、社会团体、企事业组织等单位及个体工商户，可以协助开展门前停车秩序维护工作，
可选行为及其限定核对
-/
def check_daadd49ada24_29 : Rule :=
  ⟨"国家机关、社会团体、企事业组织等单位及个体工商户，", .option, none, "协助", "开展门前停车秩序维护工作"⟩
theorem rule_daadd49ada24_29 (e : Evidence) :
    review check_daadd49ada24_29 e = .fulfilled ∨ review check_daadd49ada24_29 e = .exercised ∨
      review check_daadd49ada24_29 e = .prohibited ↔ occurred check_daadd49ada24_29 e :=
  event_iff check_daadd49ada24_29 e
example : tests check_daadd49ada24_29 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
