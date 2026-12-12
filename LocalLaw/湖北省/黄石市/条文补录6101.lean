import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第九条（节选）　城镇排水规划包括以下内容：（一）规划范围；（二）规划目标与标准；
列举前两项归类核对
-/
def check_81ad4ce469b3_9 : Rule :=
  ⟨"城镇排水规划包括以下内容", .member, "规划范围", "规划目标与标准"⟩
theorem rule_81ad4ce469b3_9 (e : Evidence) (i : Position) :
    review check_81ad4ce469b3_9 e i = .listed ↔
    e.applies check_81ad4ce469b3_9 i (words check_81ad4ce469b3_9 i) = .yes ∧
    e.fact check_81ad4ce469b3_9 i (words check_81ad4ce469b3_9 i) = .yes :=
  positive_iff check_81ad4ce469b3_9 e i
example : tests check_81ad4ce469b3_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第十五条（节选）　采矿权人在矿产资源开采活动中应当采取下列生态修复措施：（一）对可能被损毁的耕地、林地、草地等，进行表土剥离，分层存放，分层回填，优先用于复垦土地的土壤改良，并采取治理措施避免或者减少土壤污染；（二）对植被破坏后裸露的山体、岩坑等，进行生态复绿；
列举前两项分别核对
-/
def check_8b5312fe23c7_15 : Rule :=
  ⟨"采矿权人在矿产资源开采活动中应当采取下列生态修复措施", .must, "对可能被损毁的耕地、林地、草地等，进行表土剥离，分层存放，分层回填，优先用于复垦土地的土壤改良，并采取治理措施避免或者减少土壤污染", "对植被破坏后裸露的山体、岩坑等，进行生态复绿"⟩
theorem rule_8b5312fe23c7_15 (e : Evidence) (i : Position) :
    review check_8b5312fe23c7_15 e i = .fulfilled ↔
    e.applies check_8b5312fe23c7_15 i (words check_8b5312fe23c7_15 i) = .yes ∧
    e.fact check_8b5312fe23c7_15 i (words check_8b5312fe23c7_15 i) = .yes :=
  positive_iff check_8b5312fe23c7_15 e i
example : tests check_8b5312fe23c7_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
