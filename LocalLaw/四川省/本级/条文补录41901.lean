import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第四十一条（节选）　专利权人及其利害关系人对涉嫌侵犯专利权的进出口货物，
地方条文中可独立核对的职责、事项和对象
-/
-- 就所列货物提出请求的主体。第一项取「专利权人」这类主体或条件，第二项取「涉嫌侵犯专利权的进出口货物」这类对应事项。
def listedPair_f1f6318e690d_41 (scope item : String) : Bool :=
  (["专利权人", "利害关系人"] : List String).contains scope && (["涉嫌侵犯专利权的进出口货物"] : List String).contains item
theorem rule_f1f6318e690d_41 (s i : String) :
    listedPair_f1f6318e690d_41 s i = true ↔ s ∈ (["专利权人", "利害关系人"] : List String) ∧ i ∈ (["涉嫌侵犯专利权的进出口货物"] : List String) := by
  simp only [listedPair_f1f6318e690d_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f1f6318e690d_41 "专利权人" "涉嫌侵犯专利权的进出口货物" = true := by decide
example : listedPair_f1f6318e690d_41 "利害关系人" "涉嫌侵犯专利权的进出口货物" = true := by decide
example : listedPair_f1f6318e690d_41 "专利权人" "未列事项" = false := by decide
example : listedPair_f1f6318e690d_41 "未列对象" "涉嫌侵犯专利权的进出口货物" = false := by decide

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第三条（节选）　本条例所称酒类，是指酒精度（乙醇含量）大于0.5%vol的饮料酒，包括发酵酒、蒸馏酒、
地方条文中可独立核对的职责、事项和对象
-/
-- 仅在酒精度大于原文门槛时列举的饮料酒。第一项取「酒类」这类主体或条件，第二项取「发酵酒」这类对应事项。
def listedPair_c970b2b2d406_3 (scope item : String) : Bool :=
  (["酒类"] : List String).contains scope && (["发酵酒", "蒸馏酒"] : List String).contains item
theorem rule_c970b2b2d406_3 (s i : String) :
    listedPair_c970b2b2d406_3 s i = true ↔ s ∈ (["酒类"] : List String) ∧ i ∈ (["发酵酒", "蒸馏酒"] : List String) := by
  simp only [listedPair_c970b2b2d406_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c970b2b2d406_3 "酒类" "发酵酒" = true := by decide
example : listedPair_c970b2b2d406_3 "酒类" "蒸馏酒" = true := by decide
example : listedPair_c970b2b2d406_3 "酒类" "未列事项" = false := by decide
example : listedPair_c970b2b2d406_3 "未列对象" "蒸馏酒" = false := by decide

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第五条（节选）　城市（城镇）、近郊区、工矿区、游览区、港口、码头、车站和机场为犬只限养区。
地方条文中可独立核对的职责、事项和对象
-/
-- 首句法定区域分类。第一项取「城市（城镇）」这类主体或条件，第二项取「犬只限养区」这类对应事项。
def listedPair_875c5f4972a4_5 (scope item : String) : Bool :=
  (["城市（城镇）", "近郊区", "工矿区", "游览区", "港口", "码头", "车站", "机场"] : List String).contains scope && (["犬只限养区"] : List String).contains item
theorem rule_875c5f4972a4_5 (s i : String) :
    listedPair_875c5f4972a4_5 s i = true ↔ s ∈ (["城市（城镇）", "近郊区", "工矿区", "游览区", "港口", "码头", "车站", "机场"] : List String) ∧ i ∈ (["犬只限养区"] : List String) := by
  simp only [listedPair_875c5f4972a4_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_875c5f4972a4_5 "城市（城镇）" "犬只限养区" = true := by decide
example : listedPair_875c5f4972a4_5 "机场" "犬只限养区" = true := by decide
example : listedPair_875c5f4972a4_5 "城市（城镇）" "未列事项" = false := by decide
example : listedPair_875c5f4972a4_5 "未列对象" "犬只限养区" = false := by decide

end LocalLaw.Supplement
