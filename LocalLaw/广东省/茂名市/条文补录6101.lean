import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第十三条（节选）　村庄规划应当包括：（一）村庄发展目标；（二）建设空间、生态空间、农业空间及其控制线；
列举前两项分别核对
-/
def check_666a5303770d_13 : Rule :=
  ⟨"村庄规划应当包括", .must, "村庄发展目标", "建设空间、生态空间、农业空间及其控制线"⟩
theorem rule_666a5303770d_13 (e : Evidence) (i : Position) :
    review check_666a5303770d_13 e i = .fulfilled ↔
    e.applies check_666a5303770d_13 i (words check_666a5303770d_13 i) = .yes ∧
    e.fact check_666a5303770d_13 i (words check_666a5303770d_13 i) = .yes :=
  positive_iff check_666a5303770d_13 e i
example : tests check_666a5303770d_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第十四条（节选）　接到森林火灾所在镇（街道）或者上一级林长的森林火灾通知后，毗邻镇（街道）林长应当立即组织开展以下工作：（一）评估森林火灾对本行政区域可能造成的影响；（二）研究相关区域群众疏散和火灾防控方案；
列举前两项分别核对
-/
def check_5b644322a57e_14 : Rule :=
  ⟨"接到森林火灾所在镇（街道）或者上一级林长的森林火灾通知后，毗邻镇（街道）林长应当立即组织开展以下工作", .must, "评估森林火灾对本行政区域可能造成的影响", "研究相关区域群众疏散和火灾防控方案"⟩
theorem rule_5b644322a57e_14 (e : Evidence) (i : Position) :
    review check_5b644322a57e_14 e i = .fulfilled ↔
    e.applies check_5b644322a57e_14 i (words check_5b644322a57e_14 i) = .yes ∧
    e.fact check_5b644322a57e_14 i (words check_5b644322a57e_14 i) = .yes :=
  positive_iff check_5b644322a57e_14 e i
example : tests check_5b644322a57e_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第十一条（节选）　市、区（县级市）人民政府设立畜禽养殖污染防治专项资金，专项资金的来源包括：（一）上级财政专项补助的资金；（二）本级财政预算安排的资金；
列举前两项归类核对
-/
def check_4f70fd66c3ac_11 : Rule :=
  ⟨"市、区（县级市）人民政府设立畜禽养殖污染防治专项资金，专项资金的来源包括", .member, "上级财政专项补助的资金", "本级财政预算安排的资金"⟩
theorem rule_4f70fd66c3ac_11 (e : Evidence) (i : Position) :
    review check_4f70fd66c3ac_11 e i = .listed ↔
    e.applies check_4f70fd66c3ac_11 i (words check_4f70fd66c3ac_11 i) = .yes ∧
    e.fact check_4f70fd66c3ac_11 i (words check_4f70fd66c3ac_11 i) = .yes :=
  positive_iff check_4f70fd66c3ac_11 e i
example : tests check_4f70fd66c3ac_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
