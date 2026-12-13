import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第五条（节选）　起草小组应当进行调查研究，
正向行为及其限定核对
-/
def check_abeffa6fad7c_5 : Rule :=
  ⟨"起草小组", .duty, none, "进行", "调查研究"⟩
theorem rule_abeffa6fad7c_5 (e : Evidence) :
    review check_abeffa6fad7c_5 e = .fulfilled ∨ review check_abeffa6fad7c_5 e = .exercised ∨
      review check_abeffa6fad7c_5 e = .prohibited ↔ occurred check_abeffa6fad7c_5 e :=
  event_iff check_abeffa6fad7c_5 e
example : tests check_abeffa6fad7c_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第八条（节选）　传统村落保护应当尊重村民意愿，
正向行为及其限定核对
-/
def check_e9ff96859dd0_8 : Rule :=
  ⟨"传统村落保护", .duty, none, "尊重", "村民意愿"⟩
theorem rule_e9ff96859dd0_8 (e : Evidence) :
    review check_e9ff96859dd0_8 e = .fulfilled ∨ review check_e9ff96859dd0_8 e = .exercised ∨
      review check_e9ff96859dd0_8 e = .prohibited ↔ occurred check_e9ff96859dd0_8 e :=
  event_iff check_e9ff96859dd0_8 e
example : tests check_e9ff96859dd0_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第八条（节选）　市管理处应当做好渠系绿化，
正向行为及其限定核对
-/
def check_0ce4f9a2b610_8 : Rule :=
  ⟨"市管理处", .duty, none, "做好", "渠系绿化"⟩
theorem rule_0ce4f9a2b610_8 (e : Evidence) :
    review check_0ce4f9a2b610_8 e = .fulfilled ∨ review check_0ce4f9a2b610_8 e = .exercised ∨
      review check_0ce4f9a2b610_8 e = .prohibited ↔ occurred check_0ce4f9a2b610_8 e :=
  event_iff check_0ce4f9a2b610_8 e
example : tests check_0ce4f9a2b610_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第三十六条（节选）　宣纸生产经营者的产品质量、环保信用评价、地理标志产品专用标志和地理标志商标的使用等，应当纳入信用信息管理系统。
正向行为及其限定核对
-/
def check_408092141103_36 : Rule :=
  ⟨"宣纸生产经营者的产品质量、环保信用评价、地理标志产品专用标志和地理标志商标的使用等，", .duty, none, "纳入", "信用信息管理系统"⟩
theorem rule_408092141103_36 (e : Evidence) :
    review check_408092141103_36 e = .fulfilled ∨ review check_408092141103_36 e = .exercised ∨
      review check_408092141103_36 e = .prohibited ↔ occurred check_408092141103_36 e :=
  event_iff check_408092141103_36 e
example : tests check_408092141103_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
