import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第四条（节选）　流域生态保护应当贯彻黄河流域生态保护和高质量发展战略，
正向行为及其限定核对
-/
def check_48e279dddc45_4 : Rule :=
  ⟨"流域生态保护", .duty, none, "贯彻", "黄河流域生态保护和高质量发展战略"⟩
theorem rule_48e279dddc45_4 (e : Evidence) :
    review check_48e279dddc45_4 e = .fulfilled ∨ review check_48e279dddc45_4 e = .exercised ∨
      review check_48e279dddc45_4 e = .prohibited ↔ occurred check_48e279dddc45_4 e :=
  event_iff check_48e279dddc45_4 e
example : tests check_48e279dddc45_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第五十二条（节选）　流域生态保护工作应当实行领导责任制和目标责任考核制，
正向行为及其限定核对
-/
def check_48e279dddc45_52 : Rule :=
  ⟨"流域生态保护工作", .duty, none, "实行", "领导责任制和目标责任考核制"⟩
theorem rule_48e279dddc45_52 (e : Evidence) :
    review check_48e279dddc45_52 e = .fulfilled ∨ review check_48e279dddc45_52 e = .exercised ∨
      review check_48e279dddc45_52 e = .prohibited ↔ occurred check_48e279dddc45_52 e :=
  event_iff check_48e279dddc45_52 e
example : tests check_48e279dddc45_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第十四条（节选）　起草部门应当进行调查研究，
正向行为及其限定核对
-/
def check_d40e41838301_14 : Rule :=
  ⟨"起草部门", .duty, none, "进行", "调查研究"⟩
theorem rule_d40e41838301_14 (e : Evidence) :
    review check_d40e41838301_14 e = .fulfilled ∨ review check_d40e41838301_14 e = .exercised ∨
      review check_d40e41838301_14 e = .prohibited ↔ occurred check_d40e41838301_14 e :=
  event_iff check_d40e41838301_14 e
example : tests check_d40e41838301_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第六十二条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_d40e41838301_62 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_d40e41838301_62 (e : Evidence) :
    review check_d40e41838301_62 e = .fulfilled ∨ review check_d40e41838301_62 e = .exercised ∨
      review check_d40e41838301_62 e = .prohibited ↔ occurred check_d40e41838301_62 e :=
  event_iff check_d40e41838301_62 e
example : tests check_d40e41838301_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第二十四条（节选）　网约出租汽车经营者、车辆、驾驶员应当符合相关规定，
正向行为及其限定核对
-/
def check_b15b544c0e05_24 : Rule :=
  ⟨"网约出租汽车经营者、车辆、驾驶员", .duty, none, "符合", "相关规定"⟩
theorem rule_b15b544c0e05_24 (e : Evidence) :
    review check_b15b544c0e05_24 e = .fulfilled ∨ review check_b15b544c0e05_24 e = .exercised ∨
      review check_b15b544c0e05_24 e = .prohibited ↔ occurred check_b15b544c0e05_24 e :=
  event_iff check_b15b544c0e05_24 e
example : tests check_b15b544c0e05_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
