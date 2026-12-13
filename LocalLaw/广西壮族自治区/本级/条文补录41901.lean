import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（广西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fcbb6f41fab
原文节选
第四十七条（节选）　自贸试验区应当积极与“一带一路”沿线国家和地区开展海关监管、认证认可、标准计量、运输安全、环境保护、
地方条文中可独立核对的职责、事项和对象
-/
-- 与一带一路沿线国家及地区开展交流的领域。第一项取「自贸试验区」这类主体或条件，第二项取「海关监管」这类对应事项。
def listedPair_c0adb6b0108b_47 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["海关监管", "认证认可", "标准计量", "运输安全", "环境保护"] : List String).contains item
theorem rule_c0adb6b0108b_47 (s i : String) :
    listedPair_c0adb6b0108b_47 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["海关监管", "认证认可", "标准计量", "运输安全", "环境保护"] : List String) := by
  simp only [listedPair_c0adb6b0108b_47, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c0adb6b0108b_47 "自贸试验区" "海关监管" = true := by decide
example : listedPair_c0adb6b0108b_47 "自贸试验区" "环境保护" = true := by decide
example : listedPair_c0adb6b0108b_47 "自贸试验区" "未列事项" = false := by decide
example : listedPair_c0adb6b0108b_47 "未列对象" "环境保护" = false := by decide

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三条（节选）　本条例所称工资集体协商，是指职工方和企业方
地方条文中可独立核对的职责、事项和对象
-/
-- 定义明列的协商双方。第一项取「工资集体协商」这类主体或条件，第二项取「职工方」这类对应事项。
def listedPair_666f3d3ea3ae_3 (scope item : String) : Bool :=
  (["工资集体协商"] : List String).contains scope && (["职工方", "企业方"] : List String).contains item
theorem rule_666f3d3ea3ae_3 (s i : String) :
    listedPair_666f3d3ea3ae_3 s i = true ↔ s ∈ (["工资集体协商"] : List String) ∧ i ∈ (["职工方", "企业方"] : List String) := by
  simp only [listedPair_666f3d3ea3ae_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_666f3d3ea3ae_3 "工资集体协商" "职工方" = true := by decide
example : listedPair_666f3d3ea3ae_3 "工资集体协商" "企业方" = true := by decide
example : listedPair_666f3d3ea3ae_3 "工资集体协商" "未列事项" = false := by decide
example : listedPair_666f3d3ea3ae_3 "未列对象" "企业方" = false := by decide

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第十条（节选）　文职警务辅助人员可以协助从事下列工作：（一）文书助理、档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；
地方条文中可独立核对的职责、事项和对象
-/
-- 可协助办理的行政管理事项。第一项取「文职警务辅助人员」这类主体或条件，第二项取「文书助理」这类对应事项。
def listedPair_0725ff15442c_10 (scope item : String) : Bool :=
  (["文职警务辅助人员"] : List String).contains scope && (["文书助理", "档案管理", "接线查询", "窗口服务", "证件办理", "信息采集与录入"] : List String).contains item
theorem rule_0725ff15442c_10 (s i : String) :
    listedPair_0725ff15442c_10 s i = true ↔ s ∈ (["文职警务辅助人员"] : List String) ∧ i ∈ (["文书助理", "档案管理", "接线查询", "窗口服务", "证件办理", "信息采集与录入"] : List String) := by
  simp only [listedPair_0725ff15442c_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0725ff15442c_10 "文职警务辅助人员" "文书助理" = true := by decide
example : listedPair_0725ff15442c_10 "文职警务辅助人员" "信息采集与录入" = true := by decide
example : listedPair_0725ff15442c_10 "文职警务辅助人员" "未列事项" = false := by decide
example : listedPair_0725ff15442c_10 "未列对象" "信息采集与录入" = false := by decide

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第七条（节选）　森林防火区的森林、林木、林地经营单位和个人，按照谁经营谁负责的原则，承担其经营范围内的森林防火责任。
地方条文中可独立核对的职责、事项和对象
-/
-- 限森林防火区经营单位和个人在经营范围内承担的责任。第一项取「森林」这类主体或条件，第二项取「森林防火责任」这类对应事项。
def listedPair_5b45c14116b7_7 (scope item : String) : Bool :=
  (["森林", "林木", "林地"] : List String).contains scope && (["森林防火责任"] : List String).contains item
theorem rule_5b45c14116b7_7 (s i : String) :
    listedPair_5b45c14116b7_7 s i = true ↔ s ∈ (["森林", "林木", "林地"] : List String) ∧ i ∈ (["森林防火责任"] : List String) := by
  simp only [listedPair_5b45c14116b7_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5b45c14116b7_7 "森林" "森林防火责任" = true := by decide
example : listedPair_5b45c14116b7_7 "林地" "森林防火责任" = true := by decide
example : listedPair_5b45c14116b7_7 "森林" "未列事项" = false := by decide
example : listedPair_5b45c14116b7_7 "未列对象" "森林防火责任" = false := by decide

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第十八条（节选）　鼓励森林防火区的村（居）民委员会以及森林、林木、林地的经营单位和个人组建群众性森林防火协作组织，
地方条文中可独立核对的职责、事项和对象
-/
-- 限森林防火区内村居组织和林业经营主体，属于鼓励组建。第一项取「村（居）民委员会」这类主体或条件，第二项取「群众性森林防火协作组织」这类对应事项。
def listedPair_5b45c14116b7_18 (scope item : String) : Bool :=
  (["村（居）民委员会", "经营单位和个人"] : List String).contains scope && (["群众性森林防火协作组织"] : List String).contains item
theorem rule_5b45c14116b7_18 (s i : String) :
    listedPair_5b45c14116b7_18 s i = true ↔ s ∈ (["村（居）民委员会", "经营单位和个人"] : List String) ∧ i ∈ (["群众性森林防火协作组织"] : List String) := by
  simp only [listedPair_5b45c14116b7_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5b45c14116b7_18 "村（居）民委员会" "群众性森林防火协作组织" = true := by decide
example : listedPair_5b45c14116b7_18 "经营单位和个人" "群众性森林防火协作组织" = true := by decide
example : listedPair_5b45c14116b7_18 "村（居）民委员会" "未列事项" = false := by decide
example : listedPair_5b45c14116b7_18 "未列对象" "群众性森林防火协作组织" = false := by decide

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第三十五条（节选）　禁止向漓江源头、干流、支流和水库等水体倾倒矿渣、有毒有害物质、垃圾、农业投入品废弃物以及其他污染水体的废弃物，
地方条文中可独立核对的职责、事项和对象
-/
-- 禁止向相应水体倾倒的废弃物。第一项取「漓江源头」这类主体或条件，第二项取「矿渣」这类对应事项。
def listedPair_7f50d9566151_35 (scope item : String) : Bool :=
  (["漓江源头", "干流", "支流", "水库"] : List String).contains scope && (["矿渣", "有毒有害物质", "垃圾", "农业投入品废弃物"] : List String).contains item
theorem rule_7f50d9566151_35 (s i : String) :
    listedPair_7f50d9566151_35 s i = true ↔ s ∈ (["漓江源头", "干流", "支流", "水库"] : List String) ∧ i ∈ (["矿渣", "有毒有害物质", "垃圾", "农业投入品废弃物"] : List String) := by
  simp only [listedPair_7f50d9566151_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7f50d9566151_35 "漓江源头" "矿渣" = true := by decide
example : listedPair_7f50d9566151_35 "水库" "农业投入品废弃物" = true := by decide
example : listedPair_7f50d9566151_35 "漓江源头" "未列事项" = false := by decide
example : listedPair_7f50d9566151_35 "未列对象" "农业投入品废弃物" = false := by decide

end LocalLaw.Supplement
