import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第二十条（节选）　在中小学校、幼儿园周边不得进行下列建设活动：（一）周边五十米范围内建设废弃物分类、收集、转运设施；（二）校园门口五十米范围内摆设流动摊点；
按引导语核对前两项禁止事项
-/
def check_1854fdbb75aa_20 : Rule :=
  ⟨"在中小学校、幼儿园周边不得进行下列建设活动", .ban, "周边五十米范围内建设废弃物分类、收集、转运设施", "校园门口五十米范围内摆设流动摊点"⟩
theorem rule_1854fdbb75aa_20 (e : Evidence) (i : Position) :
    review check_1854fdbb75aa_20 e i = .prohibited ↔
    e.applies check_1854fdbb75aa_20 i (words check_1854fdbb75aa_20 i) = .yes ∧
    e.fact check_1854fdbb75aa_20 i (words check_1854fdbb75aa_20 i) = .yes :=
  positive_iff check_1854fdbb75aa_20 e i
example : tests check_1854fdbb75aa_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第十二条（节选）　公民应当爱护环境，自觉遵守下列规定：（一）增强环境保护意识，履行环境保护义务，参与生态文明建设，保护大气、水、土壤等环境；（二）不随地吐痰、便溺；
按引导语核对前两项义务
-/
def check_72fe52c6eb0c_12 : Rule :=
  ⟨"公民应当爱护环境，自觉遵守下列规定", .must, "增强环境保护意识，履行环境保护义务，参与生态文明建设，保护大气、水、土壤等环境", "不随地吐痰、便溺"⟩
theorem rule_72fe52c6eb0c_12 (e : Evidence) (i : Position) :
    review check_72fe52c6eb0c_12 e i = .fulfilled ↔
    e.applies check_72fe52c6eb0c_12 i (words check_72fe52c6eb0c_12 i) = .yes ∧
    e.fact check_72fe52c6eb0c_12 i (words check_72fe52c6eb0c_12 i) = .yes :=
  positive_iff check_72fe52c6eb0c_12 e i
example : tests check_72fe52c6eb0c_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第十五条（节选）　公民应当文明生活，参与文明社区、文明乡村建设，自觉遵守下列规定：（一）厉行节约，抵制餐饮浪费行为；（二）公共场所衣着得体，不袒胸露背；
按引导语核对前两项义务
-/
def check_72fe52c6eb0c_15 : Rule :=
  ⟨"公民应当文明生活，参与文明社区、文明乡村建设，自觉遵守下列规定", .must, "厉行节约，抵制餐饮浪费行为", "公共场所衣着得体，不袒胸露背"⟩
theorem rule_72fe52c6eb0c_15 (e : Evidence) (i : Position) :
    review check_72fe52c6eb0c_15 e i = .fulfilled ↔
    e.applies check_72fe52c6eb0c_15 i (words check_72fe52c6eb0c_15 i) = .yes ∧
    e.fact check_72fe52c6eb0c_15 i (words check_72fe52c6eb0c_15 i) = .yes :=
  positive_iff check_72fe52c6eb0c_15 e i
example : tests check_72fe52c6eb0c_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第十八条（节选）　倡导和鼓励下列行为：（一）参与志愿服务、慈善募捐等公益活动；（二）关爱困难家庭、空巢老人、留守儿童和残障人士等群体；
按引导语核对前两项的归属
-/
def check_72fe52c6eb0c_18 : Rule :=
  ⟨"倡导和鼓励下列行为", .member, "参与志愿服务、慈善募捐等公益活动", "关爱困难家庭、空巢老人、留守儿童和残障人士等群体"⟩
theorem rule_72fe52c6eb0c_18 (e : Evidence) (i : Position) :
    review check_72fe52c6eb0c_18 e i = .listed ↔
    e.applies check_72fe52c6eb0c_18 i (words check_72fe52c6eb0c_18 i) = .yes ∧
    e.fact check_72fe52c6eb0c_18 i (words check_72fe52c6eb0c_18 i) = .yes :=
  positive_iff check_72fe52c6eb0c_18 e i
example : tests check_72fe52c6eb0c_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
