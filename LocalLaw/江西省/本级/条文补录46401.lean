import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第九条（节选）　军事设施保护范围包括军事禁区及其外围安全控制范围、军事管理区以及未划入军事禁区、军事管理区的军事设施的保护范围。
条文明列的对象与对应事项
-/
-- 仅译条文明列的两类区域，未列入两类区域的保护范围另核。第一项取「军事设施保护范围」这类主体或条件，第二项取「军事禁区」这类对应事项。
def listedPair_1e6ac418b375_9 (scope item : String) : Bool :=
  (["军事设施保护范围"] : List String).contains scope && (["军事禁区", "军事管理区"] : List String).contains item
theorem rule_1e6ac418b375_9 (s i : String) :
    listedPair_1e6ac418b375_9 s i = true ↔ s ∈ (["军事设施保护范围"] : List String) ∧ i ∈ (["军事禁区", "军事管理区"] : List String) := by
  simp only [listedPair_1e6ac418b375_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1e6ac418b375_9 "军事设施保护范围" "军事禁区" = true := by decide
example : listedPair_1e6ac418b375_9 "军事设施保护范围" "军事管理区" = true := by decide
example : listedPair_1e6ac418b375_9 "军事设施保护范围" "未列事项" = false := by decide
example : listedPair_1e6ac418b375_9 "未列对象" "军事管理区" = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第十条（节选）　兼顾当地经济建设、生态环境保护和当地居民的生产生活。
条文明列的对象与对应事项
-/
-- 只译本条第二句划定或调整范围时须兼顾的三项公共利益，原句前提另行核实。第一项取「兼顾」这类主体或条件，第二项取「当地经济建设」这类对应事项。
def listedPair_1e6ac418b375_10 (scope item : String) : Bool :=
  (["兼顾"] : List String).contains scope && (["当地经济建设", "生态环境保护", "当地居民的生产生活"] : List String).contains item
theorem rule_1e6ac418b375_10 (s i : String) :
    listedPair_1e6ac418b375_10 s i = true ↔ s ∈ (["兼顾"] : List String) ∧ i ∈ (["当地经济建设", "生态环境保护", "当地居民的生产生活"] : List String) := by
  simp only [listedPair_1e6ac418b375_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1e6ac418b375_10 "兼顾" "当地经济建设" = true := by decide
example : listedPair_1e6ac418b375_10 "兼顾" "当地居民的生产生活" = true := by decide
example : listedPair_1e6ac418b375_10 "兼顾" "未列事项" = false := by decide
example : listedPair_1e6ac418b375_10 "未列对象" "当地居民的生产生活" = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第十八条（节选）　在陆地、水域军事禁区外围安全控制范围内，当地居民可以照常生产生活，
条文明列的对象与对应事项
-/
-- 只译条文所列范围内居民可以照常进行的两类日常活动，后续禁止项独立适用。第一项取「居民」这类主体或条件，第二项取「生产」这类对应事项。
def listedPair_1e6ac418b375_18 (scope item : String) : Bool :=
  (["居民"] : List String).contains scope && (["生产", "生活"] : List String).contains item
theorem rule_1e6ac418b375_18 (s i : String) :
    listedPair_1e6ac418b375_18 s i = true ↔ s ∈ (["居民"] : List String) ∧ i ∈ (["生产", "生活"] : List String) := by
  simp only [listedPair_1e6ac418b375_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1e6ac418b375_18 "居民" "生产" = true := by decide
example : listedPair_1e6ac418b375_18 "居民" "生活" = true := by decide
example : listedPair_1e6ac418b375_18 "居民" "未列事项" = false := by decide
example : listedPair_1e6ac418b375_18 "未列对象" "生活" = false := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文节选
第十九条（节选）　当地居民可以照常生产生活，
条文明列的对象与对应事项
-/
-- 限本条所列范围的居民生产生活，另有禁止行为的仍应单独核对。第一项取「当地居民」这类主体或条件，第二项取「生产」这类对应事项。
def listedPair_1e6ac418b375_19 (scope item : String) : Bool :=
  (["当地居民"] : List String).contains scope && (["生产", "生活"] : List String).contains item
theorem rule_1e6ac418b375_19 (s i : String) :
    listedPair_1e6ac418b375_19 s i = true ↔ s ∈ (["当地居民"] : List String) ∧ i ∈ (["生产", "生活"] : List String) := by
  simp only [listedPair_1e6ac418b375_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1e6ac418b375_19 "当地居民" "生产" = true := by decide
example : listedPair_1e6ac418b375_19 "当地居民" "生活" = true := by decide
example : listedPair_1e6ac418b375_19 "当地居民" "未列事项" = false := by decide
example : listedPair_1e6ac418b375_19 "未列对象" "生活" = false := by decide

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第三条（节选）　反间谍工作坚持党中央集中统一领导，坚持总体国家安全观，
条文明列的对象与对应事项
-/
-- 仅核对本条前两项工作原则。第一项取「反间谍工作」这类主体或条件，第二项取「党中央集中统一领导」这类对应事项。
def listedPair_a2d805f53855_3 (scope item : String) : Bool :=
  (["反间谍工作"] : List String).contains scope && (["党中央集中统一领导", "总体国家安全观"] : List String).contains item
theorem rule_a2d805f53855_3 (s i : String) :
    listedPair_a2d805f53855_3 s i = true ↔ s ∈ (["反间谍工作"] : List String) ∧ i ∈ (["党中央集中统一领导", "总体国家安全观"] : List String) := by
  simp only [listedPair_a2d805f53855_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a2d805f53855_3 "反间谍工作" "党中央集中统一领导" = true := by decide
example : listedPair_a2d805f53855_3 "反间谍工作" "总体国家安全观" = true := by decide
example : listedPair_a2d805f53855_3 "反间谍工作" "未列事项" = false := by decide
example : listedPair_a2d805f53855_3 "未列对象" "总体国家安全观" = false := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第二十三条（节选）　捡蛋、捣巢以及其他禁止使用的狩猎工具和方法狩猎。
条文明列的对象与对应事项
-/
-- 只译本条禁止采用捡蛋、捣巢方式狩猎的分支。第一项取「捡蛋」这类主体或条件，第二项取「狩猎」这类对应事项。
def listedPair_ef334dbfde52_23 (scope item : String) : Bool :=
  (["捡蛋", "捣巢"] : List String).contains scope && (["狩猎"] : List String).contains item
theorem rule_ef334dbfde52_23 (s i : String) :
    listedPair_ef334dbfde52_23 s i = true ↔ s ∈ (["捡蛋", "捣巢"] : List String) ∧ i ∈ (["狩猎"] : List String) := by
  simp only [listedPair_ef334dbfde52_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ef334dbfde52_23 "捡蛋" "狩猎" = true := by decide
example : listedPair_ef334dbfde52_23 "捣巢" "狩猎" = true := by decide
example : listedPair_ef334dbfde52_23 "捡蛋" "未列事项" = false := by decide
example : listedPair_ef334dbfde52_23 "未列对象" "狩猎" = false := by decide

end LocalLaw.Supplement
