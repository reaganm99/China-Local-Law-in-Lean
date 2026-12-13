import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第十条（节选）　东江湖流域禁止新建不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目。
地方制度、责任单位和适用事项
-/
-- 限不符合国家产业政策的禁止新建项目。第一项取「东江湖流域」这类主体或条件，第二项取「小型造纸」这类对应事项。
def listedPair_1194d1dd4b28_10 (scope item : String) : Bool :=
  (["东江湖流域"] : List String).contains scope && (["小型造纸", "制革", "印染", "染料", "炼焦", "电镀", "石棉", "水泥", "玻璃", "钢铁", "火电"] : List String).contains item
theorem rule_1194d1dd4b28_10 (s i : String) :
    listedPair_1194d1dd4b28_10 s i = true ↔ s ∈ (["东江湖流域"] : List String) ∧ i ∈ (["小型造纸", "制革", "印染", "染料", "炼焦", "电镀", "石棉", "水泥", "玻璃", "钢铁", "火电"] : List String) := by
  simp only [listedPair_1194d1dd4b28_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1194d1dd4b28_10 "东江湖流域" "小型造纸" = true := by decide
example : listedPair_1194d1dd4b28_10 "东江湖流域" "火电" = true := by decide
example : listedPair_1194d1dd4b28_10 "东江湖流域" "未列事项" = false := by decide
example : listedPair_1194d1dd4b28_10 "未列对象" "火电" = false := by decide

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第十六条（节选）　向农业生产区域排放废气、粉尘或者其他含有有毒有害物质的气体，不得超过国家规定的保护农作物的大气污染物最高允许浓度标准，防止对农作物造成污染和危害。
地方制度、责任单位和适用事项
-/
-- 排向农业生产区域时适用的国家保护农作物限值。第一项取「废气」这类主体或条件，第二项取「大气污染物最高允许浓度标准」这类对应事项。
def listedPair_0da9261f43f9_16 (scope item : String) : Bool :=
  (["废气", "粉尘"] : List String).contains scope && (["大气污染物最高允许浓度标准"] : List String).contains item
theorem rule_0da9261f43f9_16 (s i : String) :
    listedPair_0da9261f43f9_16 s i = true ↔ s ∈ (["废气", "粉尘"] : List String) ∧ i ∈ (["大气污染物最高允许浓度标准"] : List String) := by
  simp only [listedPair_0da9261f43f9_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0da9261f43f9_16 "废气" "大气污染物最高允许浓度标准" = true := by decide
example : listedPair_0da9261f43f9_16 "粉尘" "大气污染物最高允许浓度标准" = true := by decide
example : listedPair_0da9261f43f9_16 "废气" "未列事项" = false := by decide
example : listedPair_0da9261f43f9_16 "未列对象" "大气污染物最高允许浓度标准" = false := by decide

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第二十四条（节选）　矿山、金属冶炼、建筑施工和危险物品的生产、经营、储存、装卸单位应当建立并实施安全生产班前会制度，在班前会上交接当班安全事项，由班组长或者交班人员向作业人员提示安全风险，讲解安全行为规范；
地方制度、责任单位和适用事项
-/
-- 须建立并实施的制度。第一项取「矿山」这类主体或条件，第二项取「安全生产班前会制度」这类对应事项。
def listedPair_a33ab50857a3_24 (scope item : String) : Bool :=
  (["矿山", "金属冶炼", "建筑施工"] : List String).contains scope && (["安全生产班前会制度"] : List String).contains item
theorem rule_a33ab50857a3_24 (s i : String) :
    listedPair_a33ab50857a3_24 s i = true ↔ s ∈ (["矿山", "金属冶炼", "建筑施工"] : List String) ∧ i ∈ (["安全生产班前会制度"] : List String) := by
  simp only [listedPair_a33ab50857a3_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a33ab50857a3_24 "矿山" "安全生产班前会制度" = true := by decide
example : listedPair_a33ab50857a3_24 "建筑施工" "安全生产班前会制度" = true := by decide
example : listedPair_a33ab50857a3_24 "矿山" "未列事项" = false := by decide
example : listedPair_a33ab50857a3_24 "未列对象" "安全生产班前会制度" = false := by decide

end LocalLaw.Supplement
