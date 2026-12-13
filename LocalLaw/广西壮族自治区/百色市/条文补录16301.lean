import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第二十四条（节选）　公共停车场和专用停车场经营者应当遵守下列规定：（一）在停车场出入口的显著位置设置停车指引、停车场标志和信息公示牌。信息公示牌内容包括停车场名称、服务项目、收费项目和标准、收费依据、停车种类、车位数量、监督投诉电话以及营业执照等信息；（二）在停车场内施划停车泊位线，设置出入口标志、减速带、行驶导向标志、弯道安全照视镜、坡（通）道防滑线；
按引导语核对前两项义务
-/
def check_d8bfaac483b1_24 : Rule :=
  ⟨"公共停车场和专用停车场经营者应当遵守下列规定", .must, "在停车场出入口的显著位置设置停车指引、停车场标志和信息公示牌。信息公示牌内容包括停车场名称、服务项目、收费项目和标准、收费依据、停车种类、车位数量、监督投诉电话以及营业执照等信息", "在停车场内施划停车泊位线，设置出入口标志、减速带、行驶导向标志、弯道安全照视镜、坡（通）道防滑线"⟩
theorem rule_d8bfaac483b1_24 (e : Evidence) (i : Position) :
    review check_d8bfaac483b1_24 e i = .fulfilled ↔
    e.applies check_d8bfaac483b1_24 i (words check_d8bfaac483b1_24 i) = .yes ∧
    e.fact check_d8bfaac483b1_24 i (words check_d8bfaac483b1_24 i) = .yes :=
  positive_iff check_d8bfaac483b1_24 e i
example : tests check_d8bfaac483b1_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第二十条（节选）　旧石器时代遗址需要实施下列保护工程的，应当制定保护工程方案，并按照国家、自治区有关规定履行报批手续：（一）新建、改建、扩建遗址保护设施；（二）铺设通讯、供电、供水、供气和排水等管线；
按引导语核对前两项的归属
-/
def check_751e73347d25_20 : Rule :=
  ⟨"旧石器时代遗址需要实施下列保护工程的，应当制定保护工程方案，并按照国家、自治区有关规定履行报批手续", .member, "新建、改建、扩建遗址保护设施", "铺设通讯、供电、供水、供气和排水等管线"⟩
theorem rule_751e73347d25_20 (e : Evidence) (i : Position) :
    review check_751e73347d25_20 e i = .listed ↔
    e.applies check_751e73347d25_20 i (words check_751e73347d25_20 i) = .yes ∧
    e.fact check_751e73347d25_20 i (words check_751e73347d25_20 i) = .yes :=
  positive_iff check_751e73347d25_20 e i
example : tests check_751e73347d25_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
