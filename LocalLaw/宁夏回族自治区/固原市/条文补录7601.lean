import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第三条（节选）　制定法规应当符合地方实际需要，
正向行为及其限定核对
-/
def check_c1a3abfdb4f8_3 : Rule :=
  ⟨"制定法规", .duty, none, "符合", "地方实际需要"⟩
theorem rule_c1a3abfdb4f8_3 (e : Evidence) :
    review check_c1a3abfdb4f8_3 e = .fulfilled ∨ review check_c1a3abfdb4f8_3 e = .exercised ∨
      review check_c1a3abfdb4f8_3 e = .prohibited ↔ occurred check_c1a3abfdb4f8_3 e :=
  event_iff check_c1a3abfdb4f8_3 e
example : tests check_c1a3abfdb4f8_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第二十九条（节选）　法规草案与本市其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_c1a3abfdb4f8_29 : Rule :=
  ⟨"法规草案与本市其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_c1a3abfdb4f8_29 (e : Evidence) :
    review check_c1a3abfdb4f8_29 e = .fulfilled ∨ review check_c1a3abfdb4f8_29 e = .exercised ∨
      review check_c1a3abfdb4f8_29 e = .prohibited ↔ occurred check_c1a3abfdb4f8_29 e :=
  event_iff check_c1a3abfdb4f8_29 e
example : tests check_c1a3abfdb4f8_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第二十五条（节选）　城市公园、绿地、广场应当保持整洁美观，
正向行为及其限定核对
-/
def check_dca5e18cc380_25 : Rule :=
  ⟨"城市公园、绿地、广场", .duty, none, "保持", "整洁美观"⟩
theorem rule_dca5e18cc380_25 (e : Evidence) :
    review check_dca5e18cc380_25 e = .fulfilled ∨ review check_dca5e18cc380_25 e = .exercised ∨
      review check_dca5e18cc380_25 e = .prohibited ↔ occurred check_dca5e18cc380_25 e :=
  event_iff check_dca5e18cc380_25 e
example : tests check_dca5e18cc380_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第五条（节选）　广播、电视、报刊等大众传播媒介应当加强环境卫生方面的公益性宣传，
正向行为及其限定核对
-/
def check_e7fe43f9acce_5 : Rule :=
  ⟨"广播、电视、报刊等大众传播媒介", .duty, none, "加强", "环境卫生方面的公益性宣传"⟩
theorem rule_e7fe43f9acce_5 (e : Evidence) :
    review check_e7fe43f9acce_5 e = .fulfilled ∨ review check_e7fe43f9acce_5 e = .exercised ∨
      review check_e7fe43f9acce_5 e = .prohibited ↔ occurred check_e7fe43f9acce_5 e :=
  event_iff check_e7fe43f9acce_5 e
example : tests check_e7fe43f9acce_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第十六条（节选）　市、县（区）人民政府合理规划设置公共厕所，公共厕所应当设置统一标志，
正向行为及其限定核对
-/
def check_e7fe43f9acce_16 : Rule :=
  ⟨"市、县（区）人民政府合理规划设置公共厕所，公共厕所", .duty, none, "设置", "统一标志"⟩
theorem rule_e7fe43f9acce_16 (e : Evidence) :
    review check_e7fe43f9acce_16 e = .fulfilled ∨ review check_e7fe43f9acce_16 e = .exercised ∨
      review check_e7fe43f9acce_16 e = .prohibited ↔ occurred check_e7fe43f9acce_16 e :=
  event_iff check_e7fe43f9acce_16 e
example : tests check_e7fe43f9acce_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第十六条（节选）　城镇建设和发展不得占用河道滩地，
禁止行为与对象同案核对
-/
def check_ffc351d45fd7_16 : Rule :=
  ⟨"城镇建设和发展", .ban, none, "占用", "河道滩地"⟩
theorem rule_ffc351d45fd7_16 (e : Evidence) :
    review check_ffc351d45fd7_16 e = .fulfilled ∨ review check_ffc351d45fd7_16 e = .exercised ∨
      review check_ffc351d45fd7_16 e = .prohibited ↔ occurred check_ffc351d45fd7_16 e :=
  event_iff check_ffc351d45fd7_16 e
example : tests check_ffc351d45fd7_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
