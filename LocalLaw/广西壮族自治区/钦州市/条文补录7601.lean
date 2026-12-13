import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第十六条（节选）　传统村落应当实行整体保护，
正向行为及其限定核对
-/
def check_7e4f1afb9755_16 : Rule :=
  ⟨"传统村落", .duty, none, "实行", "整体保护"⟩
theorem rule_7e4f1afb9755_16 (e : Evidence) :
    review check_7e4f1afb9755_16 e = .fulfilled ∨ review check_7e4f1afb9755_16 e = .exercised ∨
      review check_7e4f1afb9755_16 e = .prohibited ↔ occurred check_7e4f1afb9755_16 e :=
  event_iff check_7e4f1afb9755_16 e
example : tests check_7e4f1afb9755_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文节选
第八条（节选）　养犬人应当具有完全民事行为能力，
正向行为及其限定核对
-/
def check_ac45902f3a66_8 : Rule :=
  ⟨"养犬人", .duty, none, "具有", "完全民事行为能力"⟩
theorem rule_ac45902f3a66_8 (e : Evidence) :
    review check_ac45902f3a66_8 e = .fulfilled ∨ review check_ac45902f3a66_8 e = .exercised ∨
      review check_ac45902f3a66_8 e = .prohibited ↔ occurred check_ac45902f3a66_8 e :=
  event_iff check_ac45902f3a66_8 e
example : tests check_ac45902f3a66_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第十八条（节选）　户外广告、标语牌、指路牌、画廊、橱窗等户外设施应当保持整洁美观、安全牢固和亮化功能完好，
正向行为及其限定核对
-/
def check_b837ab368e97_18 : Rule :=
  ⟨"户外广告、标语牌、指路牌、画廊、橱窗等户外设施", .duty, none, "保持", "整洁美观、安全牢固和亮化功能完好"⟩
theorem rule_b837ab368e97_18 (e : Evidence) :
    review check_b837ab368e97_18 e = .fulfilled ∨ review check_b837ab368e97_18 e = .exercised ∨
      review check_b837ab368e97_18 e = .prohibited ↔ occurred check_b837ab368e97_18 e :=
  event_iff check_b837ab368e97_18 e
example : tests check_b837ab368e97_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第二十四条（节选）　公共厕所应当设置明显、规范和统一的导向标志，
正向行为及其限定核对
-/
def check_b837ab368e97_24 : Rule :=
  ⟨"公共厕所", .duty, none, "设置", "明显、规范和统一的导向标志"⟩
theorem rule_b837ab368e97_24 (e : Evidence) :
    review check_b837ab368e97_24 e = .fulfilled ∨ review check_b837ab368e97_24 e = .exercised ∨
      review check_b837ab368e97_24 e = .prohibited ↔ occurred check_b837ab368e97_24 e :=
  event_iff check_b837ab368e97_24 e
example : tests check_b837ab368e97_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第八条（节选）　本市立法工作所需经费，应当列入市本级预算。
正向行为及其限定核对
-/
def check_43791976b6d3_8 : Rule :=
  ⟨"本市立法工作所需经费，", .duty, none, "列入", "市本级预算"⟩
theorem rule_43791976b6d3_8 (e : Evidence) :
    review check_43791976b6d3_8 e = .fulfilled ∨ review check_43791976b6d3_8 e = .exercised ∨
      review check_43791976b6d3_8 e = .prohibited ↔ occurred check_43791976b6d3_8 e :=
  event_iff check_43791976b6d3_8 e
example : tests check_43791976b6d3_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第六十五条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_43791976b6d3_65 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_43791976b6d3_65 (e : Evidence) :
    review check_43791976b6d3_65 e = .fulfilled ∨ review check_43791976b6d3_65 e = .exercised ∨
      review check_43791976b6d3_65 e = .prohibited ↔ occurred check_43791976b6d3_65 e :=
  event_iff check_43791976b6d3_65 e
example : tests check_43791976b6d3_65 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第二十四条（节选）　青年水闸东西干渠的管理利用，应当体现历史原真性和风貌完整性，
正向行为及其限定核对
-/
def check_47ceeebc13d5_24 : Rule :=
  ⟨"青年水闸东西干渠的管理利用，", .duty, none, "体现", "历史原真性和风貌完整性"⟩
theorem rule_47ceeebc13d5_24 (e : Evidence) :
    review check_47ceeebc13d5_24 e = .fulfilled ∨ review check_47ceeebc13d5_24 e = .exercised ∨
      review check_47ceeebc13d5_24 e = .prohibited ↔ occurred check_47ceeebc13d5_24 e :=
  event_iff check_47ceeebc13d5_24 e
example : tests check_47ceeebc13d5_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
