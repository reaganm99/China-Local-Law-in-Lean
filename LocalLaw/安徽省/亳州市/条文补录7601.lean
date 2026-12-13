import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第二十条（节选）　历史城区的保护，应当体现历史风貌，
正向行为及其限定核对
-/
def check_58af7047817d_20 : Rule :=
  ⟨"历史城区的保护，", .duty, none, "体现", "历史风貌"⟩
theorem rule_58af7047817d_20 (e : Evidence) :
    review check_58af7047817d_20 e = .fulfilled ∨ review check_58af7047817d_20 e = .exercised ∨
      review check_58af7047817d_20 e = .prohibited ↔ occurred check_58af7047817d_20 e :=
  event_iff check_58af7047817d_20 e
example : tests check_58af7047817d_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第五条（节选）　起草小组应当进行调查研究，
正向行为及其限定核对
-/
def check_e7a6107746f6_5 : Rule :=
  ⟨"起草小组", .duty, none, "进行", "调查研究"⟩
theorem rule_e7a6107746f6_5 (e : Evidence) :
    review check_e7a6107746f6_5 e = .fulfilled ∨ review check_e7a6107746f6_5 e = .exercised ∨
      review check_e7a6107746f6_5 e = .prohibited ↔ occurred check_e7a6107746f6_5 e :=
  event_iff check_e7a6107746f6_5 e
example : tests check_e7a6107746f6_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第十四条（节选）　行道树应当选择适宜本地的树种，
正向行为及其限定核对
-/
def check_cf94f0279985_14 : Rule :=
  ⟨"行道树", .duty, none, "选择", "适宜本地的树种"⟩
theorem rule_cf94f0279985_14 (e : Evidence) :
    review check_cf94f0279985_14 e = .fulfilled ∨ review check_cf94f0279985_14 e = .exercised ∨
      review check_cf94f0279985_14 e = .prohibited ↔ occurred check_cf94f0279985_14 e :=
  event_iff check_cf94f0279985_14 e
example : tests check_cf94f0279985_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第十六条（节选）　城市绿化工程的设计，应当体现亳州历史和人文元素，
正向行为及其限定核对
-/
def check_cf94f0279985_16 : Rule :=
  ⟨"城市绿化工程的设计，", .duty, none, "体现", "亳州历史和人文元素"⟩
theorem rule_cf94f0279985_16 (e : Evidence) :
    review check_cf94f0279985_16 e = .fulfilled ∨ review check_cf94f0279985_16 e = .exercised ∨
      review check_cf94f0279985_16 e = .prohibited ↔ occurred check_cf94f0279985_16 e :=
  event_iff check_cf94f0279985_16 e
example : tests check_cf94f0279985_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
