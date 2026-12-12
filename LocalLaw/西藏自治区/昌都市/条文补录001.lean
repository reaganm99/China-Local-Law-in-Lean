import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文
第六十五条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_b1817d99a17d_65 := reached 20250601
theorem rule_b1817d99a17d_65 (d : Nat) (h : check_b1817d99a17d_65 d) (later : Nat) (le : d ≤ later) :
    check_b1817d99a17d_65 later := reached_later h le
example : ¬ check_b1817d99a17d_65 20250531 ∧ check_b1817d99a17d_65 20250601 := by
  unfold check_b1817d99a17d_65 reached
  decide

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文
第二十二条　禁止下列破坏城市绿化和绿化设施的行为：
（一）损坏城市树木花草，在树木上刻字、钉钉、搭棚、拴系牲畜、架设电线、设置广告牌（标示牌）、晾晒衣物或其他物品；
（二）损坏绿化设施；
（三）擅自修剪或者砍伐城市树木、擅自采摘花果枝叶、采收种条、采挖种苗；
（四）在绿地内饲养牲畜、种植农作物、挖坑取土、搭建（构）筑物、燃放鞭炮、摆摊设点、停放车辆；
（五）在树木旁或者绿地内焚烧物品、堆放垃圾、倾倒影响植物生长的物质；
（六）砍伐、擅自迁移古树名木，或者因养护不善致使古树名木受到损伤或者死亡；
（七）其他破坏城市绿化及其设施的行为。
禁止行为 · 「禁止下列破坏城市绿化和绿化设施的行为：」
-/
def check_31bf17b1427c_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_31bf17b1427c_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_31bf17b1427c_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_31bf17b1427c_22, and_assoc]
example : (check_31bf17b1427c_22 false false false false false false false, check_31bf17b1427c_22 false false false false false false true, check_31bf17b1427c_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文
第二十七条　个人未经同意擅自占用城市绿化用地的，由城市绿化主管部门责令限期退还、恢复原状，占用面积十平方米以下的，可以并处五十元以上两百元以下的罚款；占用面积十平方米以上二十平方米以下的，可以并处两百元以上五百元以下的罚款；占用面积二十平方米以上五十平方米以下的，可以并处五百元以上一千元以下的罚款；占用面积五十平方米以上的，可以并处一千元以上两千元以下的罚款，造成损失的，应当依法承担赔偿责任。
法人和其他组织未经同意擅自占用城市绿化用地的，由城市绿化主管部门责令限期退还、恢复原状，占用面积十平方米以下的，可以并处五百元以上两千元以下的罚款；占用面积十平方米以上二十平方米以下的，可以并处两千元以上一万元以下的罚款；占用面积二十平方米以上五十平方米以下的，可以并处一万元以上五万元以下的罚款；占用面积五十平方米以上的，可以并处五万元以上十万元以下的罚款，造成损失的，应当依法承担赔偿责任。
罚款区间 · 「五十元以上两百元以下的罚款」
-/
def check_31bf17b1427c_27 := inBand 5000 20000
theorem rule_31bf17b1427c_27 (fen : Nat) :
    check_31bf17b1427c_27 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_31bf17b1427c_27 4999, check_31bf17b1427c_27 5000, check_31bf17b1427c_27 20000, check_31bf17b1427c_27 20001) =
    (false, true, true, false) := by decide

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文
第三十三条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_31bf17b1427c_33 := reached 20201201
theorem rule_31bf17b1427c_33 (d : Nat) (h : check_31bf17b1427c_33 d) (later : Nat) (le : d ≤ later) :
    check_31bf17b1427c_33 later := reached_later h le
example : ¬ check_31bf17b1427c_33 20201130 ∧ check_31bf17b1427c_33 20201201 := by
  unfold check_31bf17b1427c_33 reached
  decide

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文
第五十八条　市容环境卫生主管部门应当接受社会和公民的监督，向社会公布举报电话，受理群众的投诉和举报，并应当为举报和投诉人保密。
接受群众举报和投诉后，应当在三个工作日内予以答复。
工作日数余量 · 「三个工作日内」
-/
def check_aca150766727_58 := remaining .workday 3
theorem rule_aca150766727_58 (used : Nat) :
    (∃ r : Int, check_aca150766727_58 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_aca150766727_58 .workday 2, check_aca150766727_58 .workday 3, check_aca150766727_58 .workday 4, check_aca150766727_58 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文
第五十九条　违反本条例规定，有下列行为之一的，责令改正；逾期不改正的，按照下列规定处罚：
（一）违反本条例第十四条第四项规定，逾期未改正的，由市容环境卫生主管部门申请人民法院强制执行，所需费用由责任人承担；违反本条例第十四条第二项、第三项、第五项规定的，处以一百元以上五百元以下的罚款；
（二）违反本条例第十九条规定的，处以五十元以上二百元以下的罚款。逾期拒不改正，由市政行政主管部门予以强制拆除，费用由行为人或行为单位承担；
（三）违反本条例第二十二条第三款，处以二百元以上二千元以下的罚款；
（四）违反本条例第二十三条规定，未经批准在公共场所临时张贴、悬挂、设置标语等宣传品的，处以二百元以上二千元以下的罚款；
（五）违反本条例第二十四条第二款、第三款规定的，处以二百元以上一千元以下的罚款，情节严重的，处以二千元以上一万元以下的罚款；
（六）违反本条例第二十八条第二款、第二十九条、第三十一条规定的，对个人处以五十元以上二百元以下的罚款，对单位处以一千元以上八千元以下的罚款；
（七）违反本条例第三十条、第三十五条规定的，处以二千元以上二万元以下的罚款；
（八）违反本条例第三十六条第一项、第二项规定的，给予警告，并可处十元以上五十元以下罚款；违反本条第三项、第四项、第五项、第七项规定的，对个人处以一百元以上二百元以下的罚款，对单位处以五百元以上三千元以下的罚款；违反本条第六项规定的，对个人处以五十元以上一百元以下的罚款，对单位处以一百元以上一千元以下的罚款；违反本条第七项规定的，对个人处以一百元以上二百元以下的罚款，对单位处以五百元以上三千元以下的罚款；
（九）违反本条例第三十八条规定的，处以一千元以上一万元以下的罚款；
（十）违反本条例第三十九条规定的，对施工单位未及时清运建筑垃圾，造成环境污染的，由市容环境卫生行政主管部门限期改正，给予警告，处五千元以上五万元以下罚款；施工单位将建筑垃圾交给个人或未经核准从事垃圾运输的单位处置的，由市容环境卫生行政主管部门责令限期改正，给予警告，处一万元以上十万元以下罚款。处置单位在清运过程中，沿途丢弃、遗撒建筑垃圾的，由市容环境卫生行政主管部门限期改正，给予警告，处五千元以上五万元以下罚款。
（十一）违反本条例第四十条规定，运输散体、流体物质的货运车辆未密封、包扎、覆盖的，每辆（次）处以五百元以上二千元以下罚款；造成泄露、遗撒污染路面的，处以二千元以上一万元以下罚款。
（十二）违反本条例第四十一条、第四十二条规定的，对个人处以五十元以上二百元以下的罚款，对单位处以五千元以上两万元以下的罚款；
（十三）违反本条例第四十四条规定的，处以五百元以上三千元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_aca150766727_59 := inBand 10000 50000
theorem rule_aca150766727_59 (fen : Nat) :
    check_aca150766727_59 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_aca150766727_59 9999, check_aca150766727_59 10000, check_aca150766727_59 50000, check_aca150766727_59 50001) =
    (false, true, true, false) := by decide

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文
第六十条　有下列行为之一的，由市容环境卫生主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可处以罚款：
（一）违反本条例第十八条第一款规定的，对个人处以五十元以上二百元以下的罚款，对单位处以二百元以上二千元以下的罚款。对在城市道路及其他公共场所堆放的影响市容的物品无法确认其所有人和管理人的，市容环境卫生主管部门应当先行清理，并在公共媒体以及物品所在地发布公告，公告期不得少于十五日。公告期满，如无权利人主张权利，由市容环境卫生主管部门依照相关法定程序予以处置。违反本条例第十八条第二款规定的，处以二千元以上一万元以下的罚款；违反本条例十八条第三款规定的，处以三百元以上二千元以下的罚款；
（二）凡不符合城市容貌标准、环境卫生标准的建筑物或者设施，由市容环境卫生主管部门会同城市规划行政主管部门，责令有关单位和个人限期改造或者拆除;逾期未改造或者未拆除的，经县级以上人民政府批准，由市容环境卫生主管部门或者城市规划行政主管部门组织强制拆除，并可处以二千元以上二万元以下的罚款。
（三）违反本条例第二十一条第二款第（二)项、第(三）项规定的，处以二百元以上一千元以下的罚款；
（四）违反本条例第五十条第一款、第四款，第五十一条第一款、第二款规定的，对个人处以二百元以上一千元以下的罚款，对单位处以三千元以上二万元以下的罚款；
（五）违反本条例第十七条规定的，处以五千元以上二万元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_aca150766727_60 := inBand 5000 20000
theorem rule_aca150766727_60 (fen : Nat) :
    check_aca150766727_60 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_aca150766727_60 4999, check_aca150766727_60 5000, check_aca150766727_60 20000, check_aca150766727_60 20001) =
    (false, true, true, false) := by decide

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文
第六十二条　违反本条例第三十四条规定的，由市容环境卫生行政主管部门责令限期改正，逾期未改正的，可处以四千元以上二万元以下的罚款。
罚款区间 · 「四千元以上二万元以下的罚款」
-/
def check_aca150766727_62 := inBand 400000 2000000
theorem rule_aca150766727_62 (fen : Nat) :
    check_aca150766727_62 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_aca150766727_62 399999, check_aca150766727_62 400000, check_aca150766727_62 2000000, check_aca150766727_62 2000001) =
    (false, true, true, false) := by decide

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文
第六十三条　违反本条例第四十五条规定，未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，责令改正，处五千元以上两万元以下罚款；拒不改正的，责令停业整治。封堵、改变专用烟道，以及直接向大气或者城市地下管道排放油烟的，责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「五千元以上两万元以下罚款」
-/
def check_aca150766727_63 := inBand 500000 2000000
theorem rule_aca150766727_63 (fen : Nat) :
    check_aca150766727_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_aca150766727_63 499999, check_aca150766727_63 500000, check_aca150766727_63 2000000, check_aca150766727_63 2000001) =
    (false, true, true, false) := by decide

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文
第三十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_e4ea37d0610d_36 := reached 20240101
theorem rule_e4ea37d0610d_36 (d : Nat) (h : check_e4ea37d0610d_36 d) (later : Nat) (le : d ≤ later) :
    check_e4ea37d0610d_36 later := reached_later h le
example : ¬ check_e4ea37d0610d_36 20231231 ∧ check_e4ea37d0610d_36 20240101 := by
  unfold check_e4ea37d0610d_36 reached
  decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文
第二十九条　国家机关及其工作人员违反本条例，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）不执行已批准的河道采砂规划、擅自修改河道采砂规划或者违反河道采砂规划、年度采砂实施方案批准采砂的；
（二）不按照规定审批发放河道采砂许可证的；
（三）违反规定批准销售因整治疏浚河道和涉水工程产生的砂石的；
（四）不履行河道采砂监督管理职责，造成河道采砂秩序混乱或者发生重大责任事故的；
（五）违反规定参与河道采砂经营活动或者纵容、包庇河道采砂违法行为的；
（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「国家机关及其工作人员违反本条例，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_0bb8b763f17f_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0bb8b763f17f_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0bb8b763f17f_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0bb8b763f17f_29, and_assoc]
example : (check_0bb8b763f17f_29 false false false false false false, check_0bb8b763f17f_29 false false false false false true, check_0bb8b763f17f_29 true false false false false false) =
    (false, true, true) := by decide

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文
第三十四条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_0bb8b763f17f_34 := reached 20250901
theorem rule_0bb8b763f17f_34 (d : Nat) (h : check_0bb8b763f17f_34 d) (later : Nat) (le : d ≤ later) :
    check_0bb8b763f17f_34 later := reached_later h le
example : ¬ check_0bb8b763f17f_34 20250831 ∧ check_0bb8b763f17f_34 20250901 := by
  unfold check_0bb8b763f17f_34 reached
  decide

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文
第二十五条　违反本条例规定有下列行为之一的，由有关部门按管理权限予以处罚：
（一）违反本条例第十三条第一款规定的，由爱国卫生促进中心对单位或个人给予通报批评，责令改正；
（二）违反本条例第十七条规定的，按照《医疗废物管理条例》进行处罚；构成犯罪的，依法追究刑事责任。
任一情形 · 「违反本条例规定有下列行为之一的，由有关部门按管理权限予以处罚：」
-/
def check_3f81fb051c07_25 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3f81fb051c07_25 (x1 x2 : Bool) :
    check_3f81fb051c07_25 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3f81fb051c07_25]
example : (check_3f81fb051c07_25 false false, check_3f81fb051c07_25 false true, check_3f81fb051c07_25 true false) =
    (false, true, true) := by decide

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文
第二十八条　已获得爱国卫生荣誉的单位和个人，有下列情形之一的，由授予荣誉称号的机关取消其爱国卫生荣誉称号：
（一）弄虚作假取得爱国卫生荣誉称号的；
（二）卫生质量下降，已经不符合爱国卫生荣誉称号标准的。
任一情形 · 「已获得爱国卫生荣誉的单位和个人，有下列情形之一的，由授予荣誉称号的机关取消其爱国卫生荣誉称号：」
-/
def check_3f81fb051c07_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3f81fb051c07_28 (x1 x2 : Bool) :
    check_3f81fb051c07_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3f81fb051c07_28]
example : (check_3f81fb051c07_28 false false, check_3f81fb051c07_28 false true, check_3f81fb051c07_28 true false) =
    (false, true, true) := by decide

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文
第二十一条　不可移动红色资源保护范围内，禁止下列行为：
（一）刻划、涂污、损坏红色资源；
（二）擅自拆除、移动、涂改、损毁红色资源保护标志；
（三）违法排放污染物；
（四）储存易燃、易爆、腐蚀性等危险物品；
（五）从事有损红色资源环境和氛围的活动；
（六）法律、法规禁止的其他行为。
禁止行为 · 「不可移动红色资源保护范围内，禁止下列行为：」
-/
def check_4524668c2df9_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4524668c2df9_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4524668c2df9_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4524668c2df9_21, and_assoc]
example : (check_4524668c2df9_21 false false false false false false, check_4524668c2df9_21 false false false false false true, check_4524668c2df9_21 true false false false false false) =
    (false, true, true) := by decide

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文
第二十三条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_32a775fc5d39_23 := reached 20230601
theorem rule_32a775fc5d39_23 (d : Nat) (h : check_32a775fc5d39_23 d) (later : Nat) (le : d ≤ later) :
    check_32a775fc5d39_23 later := reached_later h le
example : ¬ check_32a775fc5d39_23 20230531 ∧ check_32a775fc5d39_23 20230601 := by
  unfold check_32a775fc5d39_23 reached
  decide

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文
第十九条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目或者改建增加排污量的建设项目；
（二）倾倒、堆放、贮存固体废物；
（三）使用炸药、毒品捕杀鱼类；
（四）侵占、砍伐或者破坏水源涵养林、护岸林以及与水源保护相关的植被；
（五）法律法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_a12d7e6b2700_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a12d7e6b2700_19 (x1 x2 x3 x4 x5 : Bool) :
    check_a12d7e6b2700_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a12d7e6b2700_19, and_assoc]
example : (check_a12d7e6b2700_19 false false false false false, check_a12d7e6b2700_19 false false false false true, check_a12d7e6b2700_19 true false false false false) =
    (false, true, true) := by decide

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文
第二十二条　在分散式饮用水水源保护范围内，禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）设立有毒有害化学品仓库、堆栈；
（三）倾倒、堆放、贮存固体废物；
（四）使用农药，使用农药毒鱼、虾、鸟、兽等，以及丢弃农药、农药包装物或者清洗施药器械；
（五）建设畜禽养殖场、养殖小区；
（六）侵占、砍伐或者破坏水源涵养林、护岸林以及与水源保护相关的植被；
（七）丢弃或者掩埋动物尸体以及含病原体的其他废物；
（八）法律法规禁止的其他行为。
禁止行为 · 「在分散式饮用水水源保护范围内，禁止下列行为：」
-/
def check_a12d7e6b2700_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a12d7e6b2700_22 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a12d7e6b2700_22 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a12d7e6b2700_22, and_assoc]
example : (check_a12d7e6b2700_22 false false false false false false false false, check_a12d7e6b2700_22 false false false false false false false true, check_a12d7e6b2700_22 true false false false false false false false) =
    (false, true, true) := by decide

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文
第二十九条　违反本条例规定，涂抹、损毁或者擅自移动饮用水水源保护区以及分散式饮用水水源保护范围的地理界标、警示标志和护栏围网等隔离防护设施、宣传牌的，由生态环境主管部门责令停止违法行为，恢复原状，对个人可以处一百元以上一千元以下罚款，对单位可以处一千元以上五千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_a12d7e6b2700_29 := inBand 10000 100000
theorem rule_a12d7e6b2700_29 (fen : Nat) :
    check_a12d7e6b2700_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_a12d7e6b2700_29 9999, check_a12d7e6b2700_29 10000, check_a12d7e6b2700_29 100000, check_a12d7e6b2700_29 100001) =
    (false, true, true, false) := by decide

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文
第三十三条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_a12d7e6b2700_33 := reached 20250901
theorem rule_a12d7e6b2700_33 (d : Nat) (h : check_a12d7e6b2700_33 d) (later : Nat) (le : d ≤ later) :
    check_a12d7e6b2700_33 later := reached_later h le
example : ¬ check_a12d7e6b2700_33 20250831 ∧ check_a12d7e6b2700_33 20250901 := by
  unfold check_a12d7e6b2700_33 reached
  decide

end LocalLaw.Supplement
