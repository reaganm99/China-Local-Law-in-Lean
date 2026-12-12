import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《江门市华侨华人文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978
原文节选
第十八条（节选）　市和县（市、区）人民政府应当完善为侨公共服务，包括：（一）推进华侨华人公共服务中心建设，为华侨华人在本市工作、生活、旅游等提供便利；（二）建立离岸公共法律服务、域外法律查明等机制，设立国际仲裁合作平台，为华侨华人提供法律咨询和服务；
列举前两项归类核对
-/
def check_145441482432_18 : Rule :=
  ⟨"市和县（市、区）人民政府应当完善为侨公共服务，包括", .member, "推进华侨华人公共服务中心建设，为华侨华人在本市工作、生活、旅游等提供便利", "建立离岸公共法律服务、域外法律查明等机制，设立国际仲裁合作平台，为华侨华人提供法律咨询和服务"⟩
theorem rule_145441482432_18 (e : Evidence) (i : Position) :
    review check_145441482432_18 e i = .listed ↔
    e.applies check_145441482432_18 i (words check_145441482432_18 i) = .yes ∧
    e.fact check_145441482432_18 i (words check_145441482432_18 i) = .yes :=
  positive_iff check_145441482432_18 e i
example : tests check_145441482432_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第二十九条（节选）　设置招牌应当遵守以下规定：（一）内容限于标明招牌设置人的名称、字号、标识；（二）历史文化保护区、历史建筑核心保护范围等重点区域以及城市主要道路两侧的招牌应当统一规划，体现特有的文化或者风格特色；
列举前两项分别核对
-/
def check_4b2525276af1_29 : Rule :=
  ⟨"设置招牌应当遵守以下规定", .must, "内容限于标明招牌设置人的名称、字号、标识", "历史文化保护区、历史建筑核心保护范围等重点区域以及城市主要道路两侧的招牌应当统一规划，体现特有的文化或者风格特色"⟩
theorem rule_4b2525276af1_29 (e : Evidence) (i : Position) :
    review check_4b2525276af1_29 e i = .fulfilled ↔
    e.applies check_4b2525276af1_29 i (words check_4b2525276af1_29 i) = .yes ∧
    e.fact check_4b2525276af1_29 i (words check_4b2525276af1_29 i) = .yes :=
  positive_iff check_4b2525276af1_29 e i
example : tests check_4b2525276af1_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
