import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_2b25cd94db11_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_2b25cd94db11_4 (e : Evidence) :
    review check_2b25cd94db11_4 e = .fulfilled ∨ review check_2b25cd94db11_4 e = .exercised ∨
      review check_2b25cd94db11_4 e = .prohibited ↔ occurred check_2b25cd94db11_4 e :=
  event_iff check_2b25cd94db11_4 e
example : tests check_2b25cd94db11_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第六条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_2b25cd94db11_6 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_2b25cd94db11_6 (e : Evidence) :
    review check_2b25cd94db11_6 e = .fulfilled ∨ review check_2b25cd94db11_6 e = .exercised ∨
      review check_2b25cd94db11_6 e = .prohibited ↔ occurred check_2b25cd94db11_6 e :=
  event_iff check_2b25cd94db11_6 e
example : tests check_2b25cd94db11_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第五十一条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_2b25cd94db11_51 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_2b25cd94db11_51 (e : Evidence) :
    review check_2b25cd94db11_51 e = .fulfilled ∨ review check_2b25cd94db11_51 e = .exercised ∨
      review check_2b25cd94db11_51 e = .prohibited ↔ occurred check_2b25cd94db11_51 e :=
  event_iff check_2b25cd94db11_51 e
example : tests check_2b25cd94db11_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第十四条（节选）　政府投资建设的机动车公共停车场应当确定运营维护主体，
正向行为及其限定核对
-/
def check_fe72df39421f_14 : Rule :=
  ⟨"政府投资建设的机动车公共停车场", .duty, none, "确定", "运营维护主体"⟩
theorem rule_fe72df39421f_14 (e : Evidence) :
    review check_fe72df39421f_14 e = .fulfilled ∨ review check_fe72df39421f_14 e = .exercised ∨
      review check_fe72df39421f_14 e = .prohibited ↔ occurred check_fe72df39421f_14 e :=
  event_iff check_fe72df39421f_14 e
example : tests check_fe72df39421f_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第八条（节选）　单位、家庭和个人应当承担生活垃圾产生者责任，
正向行为及其限定核对
-/
def check_b6a3b6533ec8_8 : Rule :=
  ⟨"单位、家庭和个人", .duty, none, "承担", "生活垃圾产生者责任"⟩
theorem rule_b6a3b6533ec8_8 (e : Evidence) :
    review check_b6a3b6533ec8_8 e = .fulfilled ∨ review check_b6a3b6533ec8_8 e = .exercised ∨
      review check_b6a3b6533ec8_8 e = .prohibited ↔ occurred check_b6a3b6533ec8_8 e :=
  event_iff check_b6a3b6533ec8_8 e
example : tests check_b6a3b6533ec8_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
