import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第五条（节选）　起草小组应当进行调查研究，
正向行为及其限定核对
-/
def check_abaac634bcf3_5 : Rule :=
  ⟨"起草小组", .duty, none, "进行", "调查研究"⟩
theorem rule_abaac634bcf3_5 (e : Evidence) :
    review check_abaac634bcf3_5 e = .fulfilled ∨ review check_abaac634bcf3_5 e = .exercised ∨
      review check_abaac634bcf3_5 e = .prohibited ↔ occurred check_abaac634bcf3_5 e :=
  event_iff check_abaac634bcf3_5 e
example : tests check_abaac634bcf3_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第八条（节选）　市、县（市）区人民政府及其有关部门、镇人民政府和街道办事处应当宣传普及瓶装燃气的法律、法规和安全知识，
正向行为及其限定核对
-/
def check_ad0bf28ba75d_8 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门、镇人民政府和街道办事处", .duty, none, "宣传", "普及瓶装燃气的法律、法规和安全知识"⟩
theorem rule_ad0bf28ba75d_8 (e : Evidence) :
    review check_ad0bf28ba75d_8 e = .fulfilled ∨ review check_ad0bf28ba75d_8 e = .exercised ∨
      review check_ad0bf28ba75d_8 e = .prohibited ↔ occurred check_ad0bf28ba75d_8 e :=
  event_iff check_ad0bf28ba75d_8 e
example : tests check_ad0bf28ba75d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
