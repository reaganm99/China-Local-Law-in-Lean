import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《自贡市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0
原文节选
第三十三条（节选）　本条例下列用语的含义：（一）实体化石，是指包括恐龙骨骼和牙齿等经过石化作用保存下来的全部或者部分遗体化石。（二）遗迹化石，是指包括恐龙足迹、恐龙蛋和恐龙粪便等保存在岩层中的恐龙活动留下来的痕迹和遗物化石。
按引导语核对前两项的归属
-/
def check_270f8c71081a_33 : Rule :=
  ⟨"本条例下列用语的含义", .member, "实体化石，是指包括恐龙骨骼和牙齿等经过石化作用保存下来的全部或者部分遗体化石", "遗迹化石，是指包括恐龙足迹、恐龙蛋和恐龙粪便等保存在岩层中的恐龙活动留下来的痕迹和遗物化石"⟩
theorem rule_270f8c71081a_33 (e : Evidence) (i : Position) :
    review check_270f8c71081a_33 e i = .listed ↔
    e.applies check_270f8c71081a_33 i (words check_270f8c71081a_33 i) = .yes ∧
    e.fact check_270f8c71081a_33 i (words check_270f8c71081a_33 i) = .yes :=
  positive_iff check_270f8c71081a_33 e i
example : tests check_270f8c71081a_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第九条（节选）　公民应当爱护公共环境卫生，自觉遵守下列行为规范：（一）不随地吐痰、便溺、丢垃圾、倒污水；（二）不在楼道、消防安全通道等公共区域堆放杂物，不向室外抛掷物品；
按引导语核对前两项义务
-/
def check_268e43b731d9_9 : Rule :=
  ⟨"公民应当爱护公共环境卫生，自觉遵守下列行为规范", .must, "不随地吐痰、便溺、丢垃圾、倒污水", "不在楼道、消防安全通道等公共区域堆放杂物，不向室外抛掷物品"⟩
theorem rule_268e43b731d9_9 (e : Evidence) (i : Position) :
    review check_268e43b731d9_9 e i = .fulfilled ↔
    e.applies check_268e43b731d9_9 i (words check_268e43b731d9_9 i) = .yes ∧
    e.fact check_268e43b731d9_9 i (words check_268e43b731d9_9 i) = .yes :=
  positive_iff check_268e43b731d9_9 e i
example : tests check_268e43b731d9_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第十一条（节选）　公民应当维护公共秩序，自觉遵守下列行为规范：（一）在公共场所言行举止文明，不高声喧哗，依次排队等候；（二）不占用医疗卫生机构绿色窗口、通道，尊重医务人员和医学规律，配合开展诊疗活动，遵守医疗秩序；
按引导语核对前两项义务
-/
def check_268e43b731d9_11 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列行为规范", .must, "在公共场所言行举止文明，不高声喧哗，依次排队等候", "不占用医疗卫生机构绿色窗口、通道，尊重医务人员和医学规律，配合开展诊疗活动，遵守医疗秩序"⟩
theorem rule_268e43b731d9_11 (e : Evidence) (i : Position) :
    review check_268e43b731d9_11 e i = .fulfilled ↔
    e.applies check_268e43b731d9_11 i (words check_268e43b731d9_11 i) = .yes ∧
    e.fact check_268e43b731d9_11 i (words check_268e43b731d9_11 i) = .yes :=
  positive_iff check_268e43b731d9_11 e i
example : tests check_268e43b731d9_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第二十条（节选）　市、区县人民政府应当采取下列治理措施：（一）对集中式饮用水水源地一级、二级保护区内工业、服务业和畜禽养殖等污染源的整治，应当依法采取关停、搬迁或者取缔等治理方式；（二）将集中式饮用水水源地一级保护区外五十米但不超过第一重山脊的区域划定为生态缓冲带，依法采取限制种植等措施；
按引导语核对前两项义务
-/
def check_82603b88909e_20 : Rule :=
  ⟨"市、区县人民政府应当采取下列治理措施", .must, "对集中式饮用水水源地一级、二级保护区内工业、服务业和畜禽养殖等污染源的整治，应当依法采取关停、搬迁或者取缔等治理方式", "将集中式饮用水水源地一级保护区外五十米但不超过第一重山脊的区域划定为生态缓冲带，依法采取限制种植等措施"⟩
theorem rule_82603b88909e_20 (e : Evidence) (i : Position) :
    review check_82603b88909e_20 e i = .fulfilled ↔
    e.applies check_82603b88909e_20 i (words check_82603b88909e_20 i) = .yes ∧
    e.fact check_82603b88909e_20 i (words check_82603b88909e_20 i) = .yes :=
  positive_iff check_82603b88909e_20 e i
example : tests check_82603b88909e_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
