import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第四十三条（节选）　基层人民武装部和民兵营、连可因地制宜地组织民兵、预备役人员开展以劳养武活动，其收入主要用于民兵、预备役工作。
地方管理事项的主体与适用清单
-/
-- 限基层人民武装部等条列组织可以因地制宜组织参加的人员范围。第一项取「民兵」这类主体或条件，第二项取「以劳养武活动」这类对应事项。
def listedPair_44d0d7093bf8_43 (scope item : String) : Bool :=
  (["民兵", "预备役人员"] : List String).contains scope && (["以劳养武活动"] : List String).contains item
theorem rule_44d0d7093bf8_43 (s i : String) :
    listedPair_44d0d7093bf8_43 s i = true ↔ s ∈ (["民兵", "预备役人员"] : List String) ∧ i ∈ (["以劳养武活动"] : List String) := by
  simp only [listedPair_44d0d7093bf8_43, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_43 "民兵" "以劳养武活动" = true := by decide
example : listedPair_44d0d7093bf8_43 "预备役人员" "以劳养武活动" = true := by decide
example : listedPair_44d0d7093bf8_43 "民兵" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_43 "未列对象" "以劳养武活动" = false := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第五十一条（节选）　驻本省行政区域的中国人民解放军、武装警察部队和国防科技工业系统的质量检验机构从事军品研制、开发、生产的质量检验，不适用本条例。
地方管理事项的主体与适用清单
-/
-- 仅指上述系统驻本省行政区域的质量检验机构开展本条军品质量检验时的排除。第一项取「中国人民解放军」这类主体或条件，第二项取「不适用本条例」这类对应事项。
def listedPair_de5a51cdc7f9_51 (scope item : String) : Bool :=
  (["中国人民解放军", "武装警察部队", "国防科技工业系统"] : List String).contains scope && (["不适用本条例"] : List String).contains item
theorem rule_de5a51cdc7f9_51 (s i : String) :
    listedPair_de5a51cdc7f9_51 s i = true ↔ s ∈ (["中国人民解放军", "武装警察部队", "国防科技工业系统"] : List String) ∧ i ∈ (["不适用本条例"] : List String) := by
  simp only [listedPair_de5a51cdc7f9_51, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_de5a51cdc7f9_51 "中国人民解放军" "不适用本条例" = true := by decide
example : listedPair_de5a51cdc7f9_51 "国防科技工业系统" "不适用本条例" = true := by decide
example : listedPair_de5a51cdc7f9_51 "中国人民解放军" "未列事项" = false := by decide
example : listedPair_de5a51cdc7f9_51 "未列对象" "不适用本条例" = false := by decide

end LocalLaw.Supplement
