import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第九条（节选）　倡导下列文明行为：（一）遵守公共礼仪，衣着整洁，举止得体，用语礼貌，不在公共场所喧哗；（二）厉行节约，按需消费，反对餐饮浪费；
按引导语核对前两项的归属
-/
def check_380079c54302_9 : Rule :=
  ⟨"倡导下列文明行为", .member, "遵守公共礼仪，衣着整洁，举止得体，用语礼貌，不在公共场所喧哗", "厉行节约，按需消费，反对餐饮浪费"⟩
theorem rule_380079c54302_9 (e : Evidence) (i : Position) :
    review check_380079c54302_9 e i = .listed ↔
    e.applies check_380079c54302_9 i (words check_380079c54302_9 i) = .yes ∧
    e.fact check_380079c54302_9 i (words check_380079c54302_9 i) = .yes :=
  positive_iff check_380079c54302_9 e i
example : tests check_380079c54302_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第二十五条（节选）　任何单位和个人不得有以下行为：(一)不按规定缴纳水费;(二)盗用或转供地热水;
按引导语核对前两项禁止事项
-/
def check_5d64c4002b64_25 : Rule :=
  ⟨"任何单位和个人不得有以下行为", .ban, "不按规定缴纳水费", "盗用或转供地热水"⟩
theorem rule_5d64c4002b64_25 (e : Evidence) (i : Position) :
    review check_5d64c4002b64_25 e i = .prohibited ↔
    e.applies check_5d64c4002b64_25 i (words check_5d64c4002b64_25 i) = .yes ∧
    e.fact check_5d64c4002b64_25 i (words check_5d64c4002b64_25 i) = .yes :=
  positive_iff check_5d64c4002b64_25 e i
example : tests check_5d64c4002b64_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第六条（节选）　除应当由市人民代表大会制定地方性法规以外的下列事项，市人民代表大会常务委员会可以制定地方性法规：（一）市城乡建设与管理、环境保护、历史文化保护等方面需要具体规定的事项；（二）市人民代表大会依法授权常务委员会作出规定的事项；
按引导语核对前两项的归属
-/
def check_c51bdda93d44_6 : Rule :=
  ⟨"除应当由市人民代表大会制定地方性法规以外的下列事项，市人民代表大会常务委员会可以制定地方性法规", .member, "市城乡建设与管理、环境保护、历史文化保护等方面需要具体规定的事项", "市人民代表大会依法授权常务委员会作出规定的事项"⟩
theorem rule_c51bdda93d44_6 (e : Evidence) (i : Position) :
    review check_c51bdda93d44_6 e i = .listed ↔
    e.applies check_c51bdda93d44_6 i (words check_c51bdda93d44_6 i) = .yes ∧
    e.fact check_c51bdda93d44_6 i (words check_c51bdda93d44_6 i) = .yes :=
  positive_iff check_c51bdda93d44_6 e i
example : tests check_c51bdda93d44_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
