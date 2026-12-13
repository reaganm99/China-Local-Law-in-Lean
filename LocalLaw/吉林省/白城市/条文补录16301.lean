import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第二十一条（节选）　城市绿化养护管理，应当达到下列标准和要求：（一）绿地内无裸露地面；（二）树池内采用地被植物、有机材料、碎石等覆盖，无泥土裸露；
按引导语核对前两项义务
-/
def check_3bc1c66bd82d_21 : Rule :=
  ⟨"城市绿化养护管理，应当达到下列标准和要求", .must, "绿地内无裸露地面", "树池内采用地被植物、有机材料、碎石等覆盖，无泥土裸露"⟩
theorem rule_3bc1c66bd82d_21 (e : Evidence) (i : Position) :
    review check_3bc1c66bd82d_21 e i = .fulfilled ↔
    e.applies check_3bc1c66bd82d_21 i (words check_3bc1c66bd82d_21 i) = .yes ∧
    e.fact check_3bc1c66bd82d_21 i (words check_3bc1c66bd82d_21 i) = .yes :=
  positive_iff check_3bc1c66bd82d_21 e i
example : tests check_3bc1c66bd82d_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第三十五条（节选）　本条例中下列用语的含义：（一）居家养老服务机构，是指为居家老年人提供服务的法人或者非法人组织。（二）居家养老服务设施，是指为居家老年人提供养老服务的房屋、场地及其附属设施。
按引导语核对前两项的归属
-/
def check_9cdedb8abc3d_35 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "居家养老服务机构，是指为居家老年人提供服务的法人或者非法人组织", "居家养老服务设施，是指为居家老年人提供养老服务的房屋、场地及其附属设施"⟩
theorem rule_9cdedb8abc3d_35 (e : Evidence) (i : Position) :
    review check_9cdedb8abc3d_35 e i = .listed ↔
    e.applies check_9cdedb8abc3d_35 i (words check_9cdedb8abc3d_35 i) = .yes ∧
    e.fact check_9cdedb8abc3d_35 i (words check_9cdedb8abc3d_35 i) = .yes :=
  positive_iff check_9cdedb8abc3d_35 e i
example : tests check_9cdedb8abc3d_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第十条（节选）　倡导下列文明行为：（一）友善待人，用语礼貌，为他人提供力所能及的帮助；（二）尊老爱幼、男女平等、夫妻和睦、勤俭持家；
按引导语核对前两项的归属
-/
def check_54c40e0d3ebe_10 : Rule :=
  ⟨"倡导下列文明行为", .member, "友善待人，用语礼貌，为他人提供力所能及的帮助", "尊老爱幼、男女平等、夫妻和睦、勤俭持家"⟩
theorem rule_54c40e0d3ebe_10 (e : Evidence) (i : Position) :
    review check_54c40e0d3ebe_10 e i = .listed ↔
    e.applies check_54c40e0d3ebe_10 i (words check_54c40e0d3ebe_10 i) = .yes ∧
    e.fact check_54c40e0d3ebe_10 i (words check_54c40e0d3ebe_10 i) = .yes :=
  positive_iff check_54c40e0d3ebe_10 e i
example : tests check_54c40e0d3ebe_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第十一条（节选）　鼓励下列文明行为：（一）关爱空巢老人、留守儿童、残疾人未成年子女和外来务工人员未成年子女；（二）与自身能力相符的见义勇为；
按引导语核对前两项的归属
-/
def check_54c40e0d3ebe_11 : Rule :=
  ⟨"鼓励下列文明行为", .member, "关爱空巢老人、留守儿童、残疾人未成年子女和外来务工人员未成年子女", "与自身能力相符的见义勇为"⟩
theorem rule_54c40e0d3ebe_11 (e : Evidence) (i : Position) :
    review check_54c40e0d3ebe_11 e i = .listed ↔
    e.applies check_54c40e0d3ebe_11 i (words check_54c40e0d3ebe_11 i) = .yes ∧
    e.fact check_54c40e0d3ebe_11 i (words check_54c40e0d3ebe_11 i) = .yes :=
  positive_iff check_54c40e0d3ebe_11 e i
example : tests check_54c40e0d3ebe_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第十七条（节选）　公民应当自觉遵守下列公共秩序文明行为规范：（一）爱护公共设施，节约公共资源；（二）在公共场所衣着整洁，举止得体；
按引导语核对前两项义务
-/
def check_54c40e0d3ebe_17 : Rule :=
  ⟨"公民应当自觉遵守下列公共秩序文明行为规范", .must, "爱护公共设施，节约公共资源", "在公共场所衣着整洁，举止得体"⟩
theorem rule_54c40e0d3ebe_17 (e : Evidence) (i : Position) :
    review check_54c40e0d3ebe_17 e i = .fulfilled ↔
    e.applies check_54c40e0d3ebe_17 i (words check_54c40e0d3ebe_17 i) = .yes ∧
    e.fact check_54c40e0d3ebe_17 i (words check_54c40e0d3ebe_17 i) = .yes :=
  positive_iff check_54c40e0d3ebe_17 e i
example : tests check_54c40e0d3ebe_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第十九条（节选）　公民应当自觉遵守下列交通文明行为规范：（一）驾驶机动车和非机动车时，不拨打和接听手持电话，不随意变道、穿插、加塞，不违规使用灯光和喇叭；行经人行横道时，减速缓行，遇到行人正常通过时，礼让行人；遇有警车、消防车、救护车、工程救险车等执行紧急任务时，主动让行；（二）驾驶非机动车时，按照交通规则通行，不违反规定进入机动车道、人行道行驶，不违反规定载人、载物；
按引导语核对前两项义务
-/
def check_54c40e0d3ebe_19 : Rule :=
  ⟨"公民应当自觉遵守下列交通文明行为规范", .must, "驾驶机动车和非机动车时，不拨打和接听手持电话，不随意变道、穿插、加塞，不违规使用灯光和喇叭；行经人行横道时，减速缓行，遇到行人正常通过时，礼让行人；遇有警车、消防车、救护车、工程救险车等执行紧急任务时，主动让行", "驾驶非机动车时，按照交通规则通行，不违反规定进入机动车道、人行道行驶，不违反规定载人、载物"⟩
theorem rule_54c40e0d3ebe_19 (e : Evidence) (i : Position) :
    review check_54c40e0d3ebe_19 e i = .fulfilled ↔
    e.applies check_54c40e0d3ebe_19 i (words check_54c40e0d3ebe_19 i) = .yes ∧
    e.fact check_54c40e0d3ebe_19 i (words check_54c40e0d3ebe_19 i) = .yes :=
  positive_iff check_54c40e0d3ebe_19 e i
example : tests check_54c40e0d3ebe_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
