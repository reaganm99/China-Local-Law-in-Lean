import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_deea71102baa_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_deea71102baa_5 (e : Evidence) :
    review check_deea71102baa_5 e = .fulfilled ∨ review check_deea71102baa_5 e = .exercised ∨
      review check_deea71102baa_5 e = .prohibited ↔ occurred check_deea71102baa_5 e :=
  event_iff check_deea71102baa_5 e
example : tests check_deea71102baa_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第六条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_deea71102baa_6 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_deea71102baa_6 (e : Evidence) :
    review check_deea71102baa_6 e = .fulfilled ∨ review check_deea71102baa_6 e = .exercised ∨
      review check_deea71102baa_6 e = .prohibited ↔ occurred check_deea71102baa_6 e :=
  event_iff check_deea71102baa_6 e
example : tests check_deea71102baa_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第七条（节选）　地方立法应当适应经济社会发展和全面深化改革的要求，
正向行为及其限定核对
-/
def check_deea71102baa_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "经济社会发展和全面深化改革的要求"⟩
theorem rule_deea71102baa_7 (e : Evidence) :
    review check_deea71102baa_7 e = .fulfilled ∨ review check_deea71102baa_7 e = .exercised ∨
      review check_deea71102baa_7 e = .prohibited ↔ occurred check_deea71102baa_7 e :=
  event_iff check_deea71102baa_7 e
example : tests check_deea71102baa_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第五十七条（节选）　市地方性法规草案与市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_deea71102baa_57 : Rule :=
  ⟨"市地方性法规草案与市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_deea71102baa_57 (e : Evidence) :
    review check_deea71102baa_57 e = .fulfilled ∨ review check_deea71102baa_57 e = .exercised ∨
      review check_deea71102baa_57 e = .prohibited ↔ occurred check_deea71102baa_57 e :=
  event_iff check_deea71102baa_57 e
example : tests check_deea71102baa_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第十七条（节选）　观看体育比赛、文艺演出，应当尊重运动员、教练员、裁判员、演职员和其他观众，
正向行为及其限定核对
-/
def check_b547e52de0d2_17 : Rule :=
  ⟨"观看体育比赛、文艺演出，", .duty, none, "尊重", "运动员、教练员、裁判员、演职员和其他观众"⟩
theorem rule_b547e52de0d2_17 (e : Evidence) :
    review check_b547e52de0d2_17 e = .fulfilled ∨ review check_b547e52de0d2_17 e = .exercised ∨
      review check_b547e52de0d2_17 e = .prohibited ↔ occurred check_b547e52de0d2_17 e :=
  event_iff check_b547e52de0d2_17 e
example : tests check_b547e52de0d2_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第二十条（节选）　国家机关、企业事业单位、窗口单位工作人员应当使用文明用语和规范用语，
正向行为及其限定核对
-/
def check_b547e52de0d2_20 : Rule :=
  ⟨"国家机关、企业事业单位、窗口单位工作人员", .duty, none, "使用", "文明用语和规范用语"⟩
theorem rule_b547e52de0d2_20 (e : Evidence) :
    review check_b547e52de0d2_20 e = .fulfilled ∨ review check_b547e52de0d2_20 e = .exercised ∨
      review check_b547e52de0d2_20 e = .prohibited ↔ occurred check_b547e52de0d2_20 e :=
  event_iff check_b547e52de0d2_20 e
example : tests check_b547e52de0d2_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三十八条（节选）　教育部门、学校和其他教育机构应当推进文明校园建设，
正向行为及其限定核对
-/
def check_b547e52de0d2_38 : Rule :=
  ⟨"教育部门、学校和其他教育机构", .duty, none, "推进", "文明校园建设"⟩
theorem rule_b547e52de0d2_38 (e : Evidence) :
    review check_b547e52de0d2_38 e = .fulfilled ∨ review check_b547e52de0d2_38 e = .exercised ∨
      review check_b547e52de0d2_38 e = .prohibited ↔ occurred check_b547e52de0d2_38 e :=
  event_iff check_b547e52de0d2_38 e
example : tests check_b547e52de0d2_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
