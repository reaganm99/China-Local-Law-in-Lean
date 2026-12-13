import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第五条（节选）　国际单位制计量单位和国家选定的其他计量单位，为国家法定计量单位。
公共事项、地方职责及规范适用范围
-/
-- 法定计量单位的两类来源。第一项取「国际单位制计量单位」这类主体或条件，第二项取「国家法定计量单位」这类对应事项。
def listedPair_f7b27afeea21_5 (scope item : String) : Bool :=
  (["国际单位制计量单位", "国家选定的其他计量单位"] : List String).contains scope && (["国家法定计量单位"] : List String).contains item
theorem rule_f7b27afeea21_5 (s i : String) :
    listedPair_f7b27afeea21_5 s i = true ↔ s ∈ (["国际单位制计量单位", "国家选定的其他计量单位"] : List String) ∧ i ∈ (["国家法定计量单位"] : List String) := by
  simp only [listedPair_f7b27afeea21_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f7b27afeea21_5 "国际单位制计量单位" "国家法定计量单位" = true := by decide
example : listedPair_f7b27afeea21_5 "国家选定的其他计量单位" "国家法定计量单位" = true := by decide
example : listedPair_f7b27afeea21_5 "国际单位制计量单位" "未列事项" = false := by decide
example : listedPair_f7b27afeea21_5 "未列对象" "国家法定计量单位" = false := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第二十二条（节选）　本章规定适用于边境地区的船舶管理。
公共事项、地方职责及规范适用范围
-/
-- 本章适用的地区与事务。第一项取「边境地区」这类主体或条件，第二项取「船舶管理」这类对应事项。
def listedPair_3f707828146f_22 (scope item : String) : Bool :=
  (["边境地区"] : List String).contains scope && (["船舶管理"] : List String).contains item
theorem rule_3f707828146f_22 (s i : String) :
    listedPair_3f707828146f_22 s i = true ↔ s ∈ (["边境地区"] : List String) ∧ i ∈ (["船舶管理"] : List String) := by
  simp only [listedPair_3f707828146f_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3f707828146f_22 "边境地区" "船舶管理" = true := by decide
example : listedPair_3f707828146f_22 "边境地区" "船舶管理" = true := by decide
example : listedPair_3f707828146f_22 "边境地区" "未列事项" = false := by decide
example : listedPair_3f707828146f_22 "未列对象" "船舶管理" = false := by decide

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府交通运输主管部门（以下简称交通运输主管部门）是本行政区域内道路运输的主管部门，履行具体管理职责。
公共事项、地方职责及规范适用范围
-/
-- 各级政府交通运输主管部门在本行政区域内管理的事项。第一项取「省」这类主体或条件，第二项取「道路运输」这类对应事项。
def listedPair_6d5bdf5144eb_4 (scope item : String) : Bool :=
  (["省", "市", "县"] : List String).contains scope && (["道路运输"] : List String).contains item
theorem rule_6d5bdf5144eb_4 (s i : String) :
    listedPair_6d5bdf5144eb_4 s i = true ↔ s ∈ (["省", "市", "县"] : List String) ∧ i ∈ (["道路运输"] : List String) := by
  simp only [listedPair_6d5bdf5144eb_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6d5bdf5144eb_4 "省" "道路运输" = true := by decide
example : listedPair_6d5bdf5144eb_4 "县" "道路运输" = true := by decide
example : listedPair_6d5bdf5144eb_4 "省" "未列事项" = false := by decide
example : listedPair_6d5bdf5144eb_4 "未列对象" "道路运输" = false := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第十三条（节选）　邮政企业应当在其营业场所或者以其他方式公示其服务种类、营业时间、资费标准、邮件和汇款的查询及损失赔偿办法、关于禁止寄递或者限制寄递物品的规定，以及用户对其服务质量的投诉办法。
公共事项、地方职责及规范适用范围
-/
-- 应当公示的部分内容。第一项取「邮政企业」这类主体或条件，第二项取「服务种类」这类对应事项。
def listedPair_d654b16c1caf_13 (scope item : String) : Bool :=
  (["邮政企业"] : List String).contains scope && (["服务种类", "营业时间", "资费标准", "邮件和汇款的查询及损失赔偿办法"] : List String).contains item
theorem rule_d654b16c1caf_13 (s i : String) :
    listedPair_d654b16c1caf_13 s i = true ↔ s ∈ (["邮政企业"] : List String) ∧ i ∈ (["服务种类", "营业时间", "资费标准", "邮件和汇款的查询及损失赔偿办法"] : List String) := by
  simp only [listedPair_d654b16c1caf_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d654b16c1caf_13 "邮政企业" "服务种类" = true := by decide
example : listedPair_d654b16c1caf_13 "邮政企业" "邮件和汇款的查询及损失赔偿办法" = true := by decide
example : listedPair_d654b16c1caf_13 "邮政企业" "未列事项" = false := by decide
example : listedPair_d654b16c1caf_13 "未列对象" "邮件和汇款的查询及损失赔偿办法" = false := by decide

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第一条（节选）　根据《中华人民共和国宪法》第九条、第二十二条、第二十六条和国家有关规定，为了加强我省风景名胜的保护管理工作，特制定本条例。
公共事项、地方职责及规范适用范围
-/
-- 所引宪法条文和地方立法目的。第一项取「第九条」这类主体或条件，第二项取「风景名胜的保护管理」这类对应事项。
def listedPair_0fb4fa168b77_1 (scope item : String) : Bool :=
  (["第九条", "第二十二条", "第二十六条"] : List String).contains scope && (["风景名胜的保护管理"] : List String).contains item
theorem rule_0fb4fa168b77_1 (s i : String) :
    listedPair_0fb4fa168b77_1 s i = true ↔ s ∈ (["第九条", "第二十二条", "第二十六条"] : List String) ∧ i ∈ (["风景名胜的保护管理"] : List String) := by
  simp only [listedPair_0fb4fa168b77_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0fb4fa168b77_1 "第九条" "风景名胜的保护管理" = true := by decide
example : listedPair_0fb4fa168b77_1 "第二十六条" "风景名胜的保护管理" = true := by decide
example : listedPair_0fb4fa168b77_1 "第九条" "未列事项" = false := by decide
example : listedPair_0fb4fa168b77_1 "未列对象" "风景名胜的保护管理" = false := by decide

end LocalLaw.Supplement
