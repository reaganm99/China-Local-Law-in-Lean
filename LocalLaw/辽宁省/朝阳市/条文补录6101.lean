import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第九条（节选）　本市历史文化名城保护对象包括下列内容：（一）以朝阳古城等为代表的历史城区；（二）以朝阳县胜利镇、东大屯乡士毅村等为代表的历史文化名镇、历史文化名村，以北票市金岭寺村等为代表的传统村落；
列举前两项归类核对
-/
def check_5a7a2972cd09_9 : Rule :=
  ⟨"本市历史文化名城保护对象包括下列内容", .member, "以朝阳古城等为代表的历史城区", "以朝阳县胜利镇、东大屯乡士毅村等为代表的历史文化名镇、历史文化名村，以北票市金岭寺村等为代表的传统村落"⟩
theorem rule_5a7a2972cd09_9 (e : Evidence) (i : Position) :
    review check_5a7a2972cd09_9 e i = .listed ↔
    e.applies check_5a7a2972cd09_9 i (words check_5a7a2972cd09_9 i) = .yes ∧
    e.fact check_5a7a2972cd09_9 i (words check_5a7a2972cd09_9 i) = .yes :=
  positive_iff check_5a7a2972cd09_9 e i
example : tests check_5a7a2972cd09_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第三条（节选）　本条例所称户外广告设置包括以下情形：（一）利用户外场地、建（构）筑物、市政设施等载体设置展示牌、霓虹灯、发光字体、电子显示屏、电子翻板装置、灯箱、广告栏、宣传栏、实物模型等广告设施的；（二）利用建（构）筑物、车体、水上漂浮物、升空器具、充气物、亭体、工地围墙（挡）、模型等绘制、张贴、悬挂、投影、显示广告的；
列举前两项归类核对
-/
def check_7f7d1a29a307_3 : Rule :=
  ⟨"本条例所称户外广告设置包括以下情形", .member, "利用户外场地、建（构）筑物、市政设施等载体设置展示牌、霓虹灯、发光字体、电子显示屏、电子翻板装置、灯箱、广告栏、宣传栏、实物模型等广告设施的", "利用建（构）筑物、车体、水上漂浮物、升空器具、充气物、亭体、工地围墙（挡）、模型等绘制、张贴、悬挂、投影、显示广告的"⟩
theorem rule_7f7d1a29a307_3 (e : Evidence) (i : Position) :
    review check_7f7d1a29a307_3 e i = .listed ↔
    e.applies check_7f7d1a29a307_3 i (words check_7f7d1a29a307_3 i) = .yes ∧
    e.fact check_7f7d1a29a307_3 i (words check_7f7d1a29a307_3 i) = .yes :=
  positive_iff check_7f7d1a29a307_3 e i
example : tests check_7f7d1a29a307_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
