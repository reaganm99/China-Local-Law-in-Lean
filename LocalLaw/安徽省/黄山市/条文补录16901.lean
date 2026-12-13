import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第十六条（节选）　市、县（区）人民政府应当采取措施，鼓励、支持、引导民宿产业形成集群化、特色化、智慧化、绿色化等高质量发展格局：（一）围绕乡村振兴战略，按照因地制宜、合理布局、有序发展的原则，推动民宿集聚区在产品特色、错位发展、资源共享等方面提质升级，发挥集聚带动效益；（二）定期举办民宿产业发展大会，完善交易和推广平台，做优做强“徽州民宿”区域品牌，体现“烟雨徽州、田园徽州、村落徽州”文化特质；
按共同前提逐项核对前两项归属
-/
def check_2b9aee0fd7bf_16 : Rule :=
  ⟨"市、县（区）人民政府应当采取措施，鼓励、支持、引导民宿产业形成集群化、特色化、智慧化、绿色化等高质量发展格局", .member, "围绕乡村振兴战略，按照因地制宜、合理布局、有序发展的原则，推动民宿集聚区在产品特色、错位发展、资源共享等方面提质升级，发挥集聚带动效益", "定期举办民宿产业发展大会，完善交易和推广平台，做优做强“徽州民宿”区域品牌，体现“烟雨徽州、田园徽州、村落徽州”文化特质"⟩
theorem rule_2b9aee0fd7bf_16 (e : Evidence) (i : Position) :
    review check_2b9aee0fd7bf_16 e i = .listed ↔
    e.applies check_2b9aee0fd7bf_16 i (words check_2b9aee0fd7bf_16 i) = .yes ∧
    e.fact check_2b9aee0fd7bf_16 i (words check_2b9aee0fd7bf_16 i) = .yes :=
  positive_iff check_2b9aee0fd7bf_16 e i
example : tests check_2b9aee0fd7bf_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
