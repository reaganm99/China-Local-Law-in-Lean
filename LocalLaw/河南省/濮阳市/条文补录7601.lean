import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_8197d3d17f94_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_8197d3d17f94_4 (e : Evidence) :
    review check_8197d3d17f94_4 e = .fulfilled ∨ review check_8197d3d17f94_4 e = .exercised ∨
      review check_8197d3d17f94_4 e = .prohibited ↔ occurred check_8197d3d17f94_4 e :=
  event_iff check_8197d3d17f94_4 e
example : tests check_8197d3d17f94_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_8197d3d17f94_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_8197d3d17f94_5 (e : Evidence) :
    review check_8197d3d17f94_5 e = .fulfilled ∨ review check_8197d3d17f94_5 e = .exercised ∨
      review check_8197d3d17f94_5 e = .prohibited ↔ occurred check_8197d3d17f94_5 e :=
  event_iff check_8197d3d17f94_5 e
example : tests check_8197d3d17f94_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第七条（节选）　地方立法应当适应经济社会发展和全面深化改革需要，
正向行为及其限定核对
-/
def check_8197d3d17f94_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "经济社会发展和全面深化改革需要"⟩
theorem rule_8197d3d17f94_7 (e : Evidence) :
    review check_8197d3d17f94_7 e = .fulfilled ∨ review check_8197d3d17f94_7 e = .exercised ∨
      review check_8197d3d17f94_7 e = .prohibited ↔ occurred check_8197d3d17f94_7 e :=
  event_iff check_8197d3d17f94_7 e
example : tests check_8197d3d17f94_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第五十五条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_8197d3d17f94_55 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_8197d3d17f94_55 (e : Evidence) :
    review check_8197d3d17f94_55 e = .fulfilled ∨ review check_8197d3d17f94_55 e = .exercised ∨
      review check_8197d3d17f94_55 e = .prohibited ↔ occurred check_8197d3d17f94_55 e :=
  event_iff check_8197d3d17f94_55 e
example : tests check_8197d3d17f94_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第十条（节选）　禁煤区内，除运输电煤、集中供热和原料用煤等工业用煤以及过境运输煤炭及其制品的车辆外，禁止运输散煤。
禁止行为与对象同案核对
-/
def check_e4025a4eb01d_10 : Rule :=
  ⟨"禁煤区内，除运输电煤、集中供热和原料用煤等工业用煤以及过境运输煤炭及其制品的车辆外，", .ban, none, "运输", "散煤"⟩
theorem rule_e4025a4eb01d_10 (e : Evidence) :
    review check_e4025a4eb01d_10 e = .fulfilled ∨ review check_e4025a4eb01d_10 e = .exercised ∨
      review check_e4025a4eb01d_10 e = .prohibited ↔ occurred check_e4025a4eb01d_10 e :=
  event_iff check_e4025a4eb01d_10 e
example : tests check_e4025a4eb01d_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第十一条（节选）　运输煤炭及其制品的车辆应当使用封闭货厢或者采用其他方式封盖严密，
正向行为及其限定核对
-/
def check_e4025a4eb01d_11 : Rule :=
  ⟨"运输煤炭及其制品的车辆", .duty, none, "使用", "封闭货厢或者采用其他方式封盖严密"⟩
theorem rule_e4025a4eb01d_11 (e : Evidence) :
    review check_e4025a4eb01d_11 e = .fulfilled ∨ review check_e4025a4eb01d_11 e = .exercised ∨
      review check_e4025a4eb01d_11 e = .prohibited ↔ occurred check_e4025a4eb01d_11 e :=
  event_iff check_e4025a4eb01d_11 e
example : tests check_e4025a4eb01d_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
