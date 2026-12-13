import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_739ad2d3b121_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_739ad2d3b121_4 (e : Evidence) :
    review check_739ad2d3b121_4 e = .fulfilled ∨ review check_739ad2d3b121_4 e = .exercised ∨
      review check_739ad2d3b121_4 e = .prohibited ↔ occurred check_739ad2d3b121_4 e :=
  event_iff check_739ad2d3b121_4 e
example : tests check_739ad2d3b121_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第五条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_739ad2d3b121_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_739ad2d3b121_5 (e : Evidence) :
    review check_739ad2d3b121_5 e = .fulfilled ∨ review check_739ad2d3b121_5 e = .exercised ∨
      review check_739ad2d3b121_5 e = .prohibited ↔ occurred check_739ad2d3b121_5 e :=
  event_iff check_739ad2d3b121_5 e
example : tests check_739ad2d3b121_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第五十七条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_739ad2d3b121_57 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_739ad2d3b121_57 (e : Evidence) :
    review check_739ad2d3b121_57 e = .fulfilled ∨ review check_739ad2d3b121_57 e = .exercised ∨
      review check_739ad2d3b121_57 e = .prohibited ↔ occurred check_739ad2d3b121_57 e :=
  event_iff check_739ad2d3b121_57 e
example : tests check_739ad2d3b121_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
