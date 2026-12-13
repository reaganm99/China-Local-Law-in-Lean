import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第三条（节选）　是指运用科学技术手段，预防、发现、制止盗窃、抢劫、非法入侵、破坏、爆炸等违法犯罪行为和重大治安事故的活动。
条文明列的对象与对应事项
-/
-- 只译本条技防定义的三项任务和两类对象。第一项取「预防」这类主体或条件，第二项取「违法犯罪行为」这类对应事项。
def listedPair_5f40d56fd4fe_3 (scope item : String) : Bool :=
  (["预防", "发现", "制止"] : List String).contains scope && (["违法犯罪行为", "重大治安事故"] : List String).contains item
theorem rule_5f40d56fd4fe_3 (s i : String) :
    listedPair_5f40d56fd4fe_3 s i = true ↔ s ∈ (["预防", "发现", "制止"] : List String) ∧ i ∈ (["违法犯罪行为", "重大治安事故"] : List String) := by
  simp only [listedPair_5f40d56fd4fe_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5f40d56fd4fe_3 "预防" "违法犯罪行为" = true := by decide
example : listedPair_5f40d56fd4fe_3 "制止" "重大治安事故" = true := by decide
example : listedPair_5f40d56fd4fe_3 "预防" "未列事项" = false := by decide
example : listedPair_5f40d56fd4fe_3 "未列对象" "重大治安事故" = false := by decide

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第二十八条（节选）　战时征集工作，按照国务院、中央军事委员会的命令和国家的有关规定执行。
条文明列的对象与对应事项
-/
-- 仅核对征集工作所依据命令的机关，另须遵守国家有关规定。第一项取「战时征集工作」这类主体或条件，第二项取「国务院」这类对应事项。
def listedPair_26decd41d314_28 (scope item : String) : Bool :=
  (["战时征集工作"] : List String).contains scope && (["国务院", "中央军事委员会"] : List String).contains item
theorem rule_26decd41d314_28 (s i : String) :
    listedPair_26decd41d314_28 s i = true ↔ s ∈ (["战时征集工作"] : List String) ∧ i ∈ (["国务院", "中央军事委员会"] : List String) := by
  simp only [listedPair_26decd41d314_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_26decd41d314_28 "战时征集工作" "国务院" = true := by decide
example : listedPair_26decd41d314_28 "战时征集工作" "中央军事委员会" = true := by decide
example : listedPair_26decd41d314_28 "战时征集工作" "未列事项" = false := by decide
example : listedPair_26decd41d314_28 "未列对象" "中央军事委员会" = false := by decide

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
原文节选
第三条（节选）　民兵是中国共产党领导的不脱离生产的群众武装组织，是中华人民共和国武装力量的组成部分，是中国人民解放军的助手和后备力量。
条文明列的对象与对应事项
-/
-- 仅核对本条对民兵与中国人民解放军关系的两项表述。第一项取「民兵」这类主体或条件，第二项取「助手」这类对应事项。
def listedPair_c1eca703cd1d_3 (scope item : String) : Bool :=
  (["民兵"] : List String).contains scope && (["助手", "后备力量"] : List String).contains item
theorem rule_c1eca703cd1d_3 (s i : String) :
    listedPair_c1eca703cd1d_3 s i = true ↔ s ∈ (["民兵"] : List String) ∧ i ∈ (["助手", "后备力量"] : List String) := by
  simp only [listedPair_c1eca703cd1d_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c1eca703cd1d_3 "民兵" "助手" = true := by decide
example : listedPair_c1eca703cd1d_3 "民兵" "后备力量" = true := by decide
example : listedPair_c1eca703cd1d_3 "民兵" "未列事项" = false := by decide
example : listedPair_c1eca703cd1d_3 "未列对象" "后备力量" = false := by decide

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第二条（节选）　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因
条文明列的对象与对应事项
-/
-- 限条文明示的六个名称，列举以外的法定目录、管制与用途另核。第一项取「毒品」这类主体或条件，第二项取「鸦片」这类对应事项。
def listedPair_e776f1680922_2 (scope item : String) : Bool :=
  (["毒品"] : List String).contains scope && (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String).contains item
theorem rule_e776f1680922_2 (s i : String) :
    listedPair_e776f1680922_2 s i = true ↔ s ∈ (["毒品"] : List String) ∧ i ∈ (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String) := by
  simp only [listedPair_e776f1680922_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e776f1680922_2 "毒品" "鸦片" = true := by decide
example : listedPair_e776f1680922_2 "毒品" "可卡因" = true := by decide
example : listedPair_e776f1680922_2 "毒品" "未列事项" = false := by decide
example : listedPair_e776f1680922_2 "未列对象" "可卡因" = false := by decide

end LocalLaw.Supplement
