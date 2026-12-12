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

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第十四条　从事城市公共汽车客运运营的驾驶员，应当符合下列条件：
（一）取得相应的机动车驾驶证；
（二）三年内无重大以上交通责任事故记录；
（三）身心健康，无传染性疾病，无癫痫、精神病等可能危及行车安全的疾病病史；
（四）法律、法规规定的其他条件。
全部条件 · 「从事城市公共汽车客运运营的驾驶员，应当符合下列条件：」
-/
def check_6a7ae0dcc4db_14 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_6a7ae0dcc4db_14 (x1 x2 x3 x4 : Bool) :
    check_6a7ae0dcc4db_14 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_6a7ae0dcc4db_14, and_assoc]
example : (check_6a7ae0dcc4db_14 true true true true, check_6a7ae0dcc4db_14 true true true false, check_6a7ae0dcc4db_14 false true true true) =
    (true, false, false) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第三十八条　违反本条例第八条第一款、第十条第三款规定，占用公共汽车专用道，或者在公共汽车站点及距离站点三十米以内的路段停靠其他车辆的，由公安机关交通管理部门依法处罚。
违反本条例第十条第二款规定，擅自占用、移动、拆除城市公共汽车客运服务设施，或者经同意占用、移动、拆除城市公共汽车客运服务设施未及时恢复重建的，由道路运输管理机构责令限期改正，对单位处一千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款。
违反本条例第十条第三款规定，污损、涂改、覆盖城市公共汽车客运服务标志、设施，或者摆摊设点、堆积物品妨碍公共汽车站点使用的，由市容环境卫生管理部门依法处罚。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6a7ae0dcc4db_38 := inBand 100000 500000
theorem rule_6a7ae0dcc4db_38 (fen : Nat) :
    check_6a7ae0dcc4db_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6a7ae0dcc4db_38 99999, check_6a7ae0dcc4db_38 100000, check_6a7ae0dcc4db_38 500000, check_6a7ae0dcc4db_38 500001) =
    (false, true, true, false) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第三十九条　违反本条例第十五条第一款、第三款、第十八条、第二十二条第七项规定，城市公共汽车客运经营企业有下列行为之一的，由道路运输管理机构责令限期改正，处一万元以上三万元以下罚款；有违法所得的，没收违法所得：
（一）未取得城市公共汽车客运经营权擅自从事运营的；
（二）转让或者以承包、出租等方式变相转让城市公共汽车客运经营权的；
（三）未按照规定的线路、站点、班次及时间组织运营的；
（四）擅自停业、歇业或者终止运营的。
有前款第二至四项规定情形之一，经责令限期改正而拒不改正、情节严重的，道路运输管理机构可以终止运营协议。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_6a7ae0dcc4db_39 := inBand 1000000 3000000
theorem rule_6a7ae0dcc4db_39 (fen : Nat) :
    check_6a7ae0dcc4db_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_6a7ae0dcc4db_39 999999, check_6a7ae0dcc4db_39 1000000, check_6a7ae0dcc4db_39 3000000, check_6a7ae0dcc4db_39 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第四十条　违反本条例第十三条、第十四条、第二十二条第六项规定，城市公共汽车客运经营企业有下列行为之一的，由道路运输管理机构责令限期改正，处一千元以上五千元以下罚款：
（一）聘用不符合本条例规定条件的驾驶员驾驶运营车辆的；
（二）使用不符合本条例规定条件的车辆从事运营，或者未按照国家有关规定加强对运营车辆的维护和检测，影响安全运行的；
（三）强迫从业人员违反安全生产制度作业的。
任一情形 · 「违反本条例第十三条、第十四条、第二十二条第六项规定，城市公共汽车客运经营企业有下列行为之一的，由道路运输管理机构责令限期改正，处一千元以上五千元以下罚款：」
-/
def check_6a7ae0dcc4db_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6a7ae0dcc4db_40 (x1 x2 x3 : Bool) :
    check_6a7ae0dcc4db_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6a7ae0dcc4db_40, and_assoc]
example : (check_6a7ae0dcc4db_40 false false false, check_6a7ae0dcc4db_40 false false true, check_6a7ae0dcc4db_40 true false false) =
    (false, true, true) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第四十一条　违反本条例第二十二条第三项、第五项、第八项规定，城市公共汽车客运经营企业有下列行为之一的，由道路运输管理机构责令限期改正；拒不改正的，处一千元以上五千元以下罚款：
（一）未在车厢内显著位置公布服务监督电话，张贴线路走向示意图，以及设置老、弱、病、残、孕专用座位和禁烟标志的；
（二）运营车辆因故障不能正常行驶，未组织乘客免费转乘同线路的其他车辆或者调派车辆，以及后续车辆驾驶员和乘务员拒载的；
（三）未处理乘客投诉的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6a7ae0dcc4db_41 := inBand 100000 500000
theorem rule_6a7ae0dcc4db_41 (fen : Nat) :
    check_6a7ae0dcc4db_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6a7ae0dcc4db_41 99999, check_6a7ae0dcc4db_41 100000, check_6a7ae0dcc4db_41 500000, check_6a7ae0dcc4db_41 500001) =
    (false, true, true, false) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第四十二条　违反本条例第二十六条规定，公共汽车驾驶员、乘务员有下列行为之一，由道路运输管理机构责令限期改正，处警告或者五十元以上二百元以下罚款：
（一）到站不停、滞站揽客、中途甩客或者在站点外随意停车上下乘客的；
（二）未按照核准的收费标准收费的；
（三）未及时准确报清线路名称、行驶方向和停靠站点名称，提示安全注意事项的。
任一情形 · 「违反本条例第二十六条规定，公共汽车驾驶员、乘务员有下列行为之一，由道路运输管理机构责令限期改正，处警告或者五十元以上二百元以下罚款：」
-/
def check_6a7ae0dcc4db_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6a7ae0dcc4db_42 (x1 x2 x3 : Bool) :
    check_6a7ae0dcc4db_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6a7ae0dcc4db_42, and_assoc]
example : (check_6a7ae0dcc4db_42 false false false, check_6a7ae0dcc4db_42 false false true, check_6a7ae0dcc4db_42 true false false) =
    (false, true, true) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第四十八条　本条例自2016年6月1日起施行。
施行日 · 「本条例自2016年6月1日起施行。」
-/
def check_6a7ae0dcc4db_48 := reached 20160601
theorem rule_6a7ae0dcc4db_48 (d : Nat) (h : check_6a7ae0dcc4db_48 d) (later : Nat) (le : d ≤ later) :
    check_6a7ae0dcc4db_48 later := reached_later h le
example : ¬ check_6a7ae0dcc4db_48 20160531 ∧ check_6a7ae0dcc4db_48 20160601 := by
  unfold check_6a7ae0dcc4db_48 reached
  decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文
第十条　居民选举委员会的主要职责是：
（一）做好选举的宣传发动工作；
（二）依法制定选举工作方案和选举办法，经居民会议或者居民代表会议讨论通过，报街道居民委员会选举工作指导机构备案后公告；
（三）组织居民代表推选工作；
（四）登记、审核并公布参加选举的居民名单，发放选民证；
（五）组织居民委员会成员候选人的提名，审查居民委员会成员候选人的资格，公布候选人名单；
（六）确定并公布选举日期、投票时间、地点、投票方法；
（七）做好投票选举前的准备工作；
（八）主持召开选举大会，组织投票选举，公布并上报选举结果；
（九）处理选举工作中出现的问题；
（十）总结选举工作，填报有关数据、材料，整理、建立选举工作档案；
（十一）主持上一届居民委员会自新一届居民委员会产生之日起十日内向新一届居民委员会移交财物、公章、档案资料等。
居民选举委员会履行职责至上一届居民委员会与新一届居民委员会完成交接止。
日数余量 · 「自新一届居民委员会产生之日起十日内」
-/
def check_3dc27f4d1066_10 := remaining .day 10
theorem rule_3dc27f4d1066_10 (used : Nat) :
    (∃ r : Int, check_3dc27f4d1066_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_3dc27f4d1066_10 .day 9, check_3dc27f4d1066_10 .day 10, check_3dc27f4d1066_10 .day 11, check_3dc27f4d1066_10 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文
第二十六条　居民委员会成员接受居民监督。
本社区十分之一以上有选举权的居民或者户的代表，或者三分之一以上的居民代表联名，可以向居民委员会或者所在街道办事处提出罢免居民委员会成员的要求，并说明要求罢免的理由。居民委员会应当在收到罢免要求之日起三十日内召开会议，进行投票表决。
召开会议讨论表决罢免要求时，被提出罢免的居民委员会成员有权提出申辩意见。
罢免居民委员会成员，应当按照产生时的选举方式组织进行投票，须有选民或者户的代表过半数或者超过三分之二的居民代表投票，并须经投票的人员过半数通过。
居民委员会逾期不召开会议投票表决罢免要求的，由街道办事处督促居民委员会召开会议投票表决。
日数余量 · 「三十日内」
-/
def check_3dc27f4d1066_26 := remaining .day 30
theorem rule_3dc27f4d1066_26 (used : Nat) :
    (∃ r : Int, check_3dc27f4d1066_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3dc27f4d1066_26 .day 29, check_3dc27f4d1066_26 .day 30, check_3dc27f4d1066_26 .day 31, check_3dc27f4d1066_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文
第二十八条　居民委员会成员在职期间有下列情形之一的，其职务自行终止：
（一）丧失行为能力的；
（二）被判处刑罚的；
（三）被居民会议或者居民代表会议民主评议连续两次不称职的。
任一情形 · 「居民委员会成员在职期间有下列情形之一的，其职务自行终止：」
-/
def check_3dc27f4d1066_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3dc27f4d1066_28 (x1 x2 x3 : Bool) :
    check_3dc27f4d1066_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3dc27f4d1066_28, and_assoc]
example : (check_3dc27f4d1066_28 false false false, check_3dc27f4d1066_28 false false true, check_3dc27f4d1066_28 true false false) =
    (false, true, true) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文
第三十一条　居民委员会选举工作中，有下列行为之一的，居民有权向县级人民代表大会常务委员会举报，也可以向街道办事处或者县级人民政府及其有关主管部门举报，由街道办事处或者县级人民政府负责调查并依法处理：
（一）以暴力、威胁、欺骗、贿赂、诬告陷害、恶意举报、编造和传播不实信息、伪造选票、虚报选举票数等不正当手段，妨害居民行使选举权、被选举权，破坏居民委员会选举的；
（二）违反本办法规定进行选举的；
（三）违反本办法规定指定、调整、变更居民委员会成员候选人或者指定、委派、撤换居民委员会成员的；
（四）对检举居民委员会选举中违法行为的居民或者提出要求罢免居民委员会成员的居民打击报复的；
（五）破坏居民委员会选举的其他行为。
任一情形 · 「居民委员会选举工作中，有下列行为之一的，居民有权向县级人民代表大会常务委员会举报，也可以向街道办事处或者县级人民政府及其有关主管部门举报，由街道办事处或者县级人民政府负责调查并依法处理：」
-/
def check_3dc27f4d1066_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3dc27f4d1066_31 (x1 x2 x3 x4 x5 : Bool) :
    check_3dc27f4d1066_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3dc27f4d1066_31, and_assoc]
example : (check_3dc27f4d1066_31 false false false false false, check_3dc27f4d1066_31 false false false false true, check_3dc27f4d1066_31 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文
第三十四条　本办法自2026年8月15日起施行。
施行日 · 「本办法自2026年8月15日起施行。」
-/
def check_3dc27f4d1066_34 := reached 20260815
theorem rule_3dc27f4d1066_34 (d : Nat) (h : check_3dc27f4d1066_34 d) (later : Nat) (le : d ≤ later) :
    check_3dc27f4d1066_34 later := reached_later h le
example : ¬ check_3dc27f4d1066_34 20260814 ∧ check_3dc27f4d1066_34 20260815 := by
  unfold check_3dc27f4d1066_34 reached
  decide

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文
第四十一条　城市人民政府市容环境卫生行政主管部门应当建立市容环境卫生行政执法监督举报制度，公布举报电话。
任何单位和个人发现破坏市容和环境卫生与损坏环境卫生设施以及市容环境卫生行政执法人员违法执法的行为，可以向城市人民政府市容环境卫生行政主管部门举报。城市人民政府市容环境卫生行政主管部门接到举报事项应及时进行调查，并于5个工作日内将处理情况告知举报人。
工作日数余量 · 「5个工作日内」
-/
def check_1c86b9f9bc44_41 := remaining .workday 5
theorem rule_1c86b9f9bc44_41 (used : Nat) :
    (∃ r : Int, check_1c86b9f9bc44_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1c86b9f9bc44_41 .workday 4, check_1c86b9f9bc44_41 .workday 5, check_1c86b9f9bc44_41 .workday 6, check_1c86b9f9bc44_41 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文
第四十二条　有下列行为之一的，城市人民政府市容环境卫生行政主管部门除责令纠正违法行为、采取补救措施外，可以给予警告，并可按照下列规定处以罚款：
（一）违反第十二条第二款规定，在主要街道临街建筑物的阳台和平台上长期堆放、吊挂有碍市容的物品，拒不改正的，处以20元以上50元以下的罚款；
（二）违反第十三条规定，未按照规定在主要临街城市建筑物上安装空调室外机、排气扇（管）、防盗窗（网）、遮阳篷、太阳能热水器，拒不改正的，处以50元以上200元以下的罚款；
（三）违反第十四条第二款的规定，擅自设置大型户外广告，影响市容的，处以500元以上2500元以下的罚款；
（四）违反第十五条第一款、第二款规定，在城市建筑物、构筑物、其他设施以及树木上涂写、刻画或者未经批准悬挂、张贴宣传品的，处以100元以上500元以下的罚款；
（五）违反第十七条规定，未经批准擅自在街道两侧和公共场地堆放物料，影响市容的，处以100元以上500元以下的罚款；未经批准搭建建筑物、构筑物或者其他设施，影响市容的，处以500元以上2500元以下的罚款；
（六）违反第十八条规定，城市施工现场不符合规定，影响市容和环境卫生的，处以500元以上1000元以下的罚款；
（七）违反第十九条规定，运输液体、散装货物不作密封、包扎、覆盖，造成泄漏、遗撒的，处以200元以上1000元以下的罚款；
（八）违反第二十一条规定，未履行卫生责任区清扫保洁义务或者未按照规定清运、处理垃圾、粪便的，处以200元以上1000元以下的罚款。
任一情形 · 「有下列行为之一的，城市人民政府市容环境卫生行政主管部门除责令纠正违法行为、采取补救措施外，可以给予警告，并可按照下列规定处以罚款：」
-/
def check_1c86b9f9bc44_42 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1c86b9f9bc44_42 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1c86b9f9bc44_42 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1c86b9f9bc44_42, and_assoc]
example : (check_1c86b9f9bc44_42 false false false false false false false false, check_1c86b9f9bc44_42 false false false false false false false true, check_1c86b9f9bc44_42 true false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文
第四十三条　违反第九条第一款、第二十条第一款规定，不符合城市容貌标准、环境卫生标准的建筑物、构筑物或者其他设施，由城市人民政府市容环境卫生行政主管部门会同城市规划行政主管部门，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经县级以上地方人民政府批准，由城市人民政府市容环境卫生行政主管部门或者城市规划行政主管部门组织强制拆除，并可处以1000元以上5000元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def check_1c86b9f9bc44_43 := inBand 100000 500000
theorem rule_1c86b9f9bc44_43 (fen : Nat) :
    check_1c86b9f9bc44_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_1c86b9f9bc44_43 99999, check_1c86b9f9bc44_43 100000, check_1c86b9f9bc44_43 500000, check_1c86b9f9bc44_43 500001) =
    (false, true, true, false) := by decide

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文
第四十四条　违反第二十四条规定，破坏公共环境卫生的，城市人民政府市容环境卫生行政主管部门除责令纠正违法行为，采取补救措施外，可以给予警告，并可按照下列规定处罚：
（一）随地吐痰、乱扔果皮、纸屑和烟头的，处以5元以上25元以下的罚款；随地便溺、乱扔其他废弃物、焚烧冥纸的，处以10元以上50元以下的罚款；
（二）未按照规定的地点、方式倾倒污水、粪便的，对个人处以50元以下的罚款，对单位处以1000元以下的罚款。
（三）随意倾倒、抛撒、堆放、焚烧生活垃圾或者未在指定的地点分类投放生活垃圾的，按照有关法律、法规的规定予以处罚。
违反第二十四条第（五）项规定，占用城市道路、街巷经营机动车辆修理、清洗业务，影响环境卫生的，由市容或者有关行政主管部门依法处以200元以上1000元以下的罚款。
罚款区间 · 「5元以上25元以下的罚款」
-/
def check_1c86b9f9bc44_44 := inBand 500 2500
theorem rule_1c86b9f9bc44_44 (fen : Nat) :
    check_1c86b9f9bc44_44 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 2000 :=
  offset_iff 500 2500 fen (by decide)
example : (check_1c86b9f9bc44_44 499, check_1c86b9f9bc44_44 500, check_1c86b9f9bc44_44 2500, check_1c86b9f9bc44_44 2501) =
    (false, true, true, false) := by decide

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文
第四十六条　违反第三十七条第二款的规定，损坏各类环境卫生设施及其附属设施的，城市人民政府市容环境卫生行政主管部门除责令恢复原状外，可并处以500元以上1000元以下的罚款；擅自拆除、迁移环境卫生设施或者未按批准的拆迁方案进行拆迁的，由城市人民政府市容环境卫生行政主管部门责令停止违法行为，限期清理或者采取其他补救措施，并可处以1000元以上5000元以下的罚款；盗窃、损坏各类环境卫生设施及其附属设施，应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「500元以上1000元以下的罚款」
-/
def check_1c86b9f9bc44_46 := inBand 50000 100000
theorem rule_1c86b9f9bc44_46 (fen : Nat) :
    check_1c86b9f9bc44_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_1c86b9f9bc44_46 49999, check_1c86b9f9bc44_46 50000, check_1c86b9f9bc44_46 100000, check_1c86b9f9bc44_46 100001) =
    (false, true, true, false) := by decide

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文
第七条　建设监察组织应当符合下列条件：
（一）县（市）以上人民政府批准设立的管理公共事务的事业组织；
（二）具有熟悉建设法律、法规和业务的工作人员；
（三）具有从事行政执法活动所需的经费；
（四）具有对违法行为进行技术检查或者技术鉴定的能力；
（五）法律、法规规定的其他条件。
全部条件 · 「建设监察组织应当符合下列条件：」
-/
def check_3ba6a20c9171_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_3ba6a20c9171_7 (x1 x2 x3 x4 x5 : Bool) :
    check_3ba6a20c9171_7 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_3ba6a20c9171_7, and_assoc]
example : (check_3ba6a20c9171_7 true true true true true, check_3ba6a20c9171_7 true true true true false, check_3ba6a20c9171_7 false true true true true) =
    (true, false, false) := by decide

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文
第三十三条　出租人有下列行为之一的，承租人有权解除租赁合同：
（一）出租人未按合同约定的时间向承租人提供房屋的；
（二）出租人向承租人收取租金以外的其他费用的；
（三）出租人妨碍承租人正常合理使用房屋；
（四）出租人没有按合同约定的责任负责检查、维修房屋及其设施，保证房屋安全的。
任一情形 · 「出租人有下列行为之一的，承租人有权解除租赁合同：」
-/
def check_3134aba95732_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3134aba95732_33 (x1 x2 x3 x4 : Bool) :
    check_3134aba95732_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3134aba95732_33, and_assoc]
example : (check_3134aba95732_33 false false false false, check_3134aba95732_33 false false false true, check_3134aba95732_33 true false false false) =
    (false, true, true) := by decide

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文
第四十二条　本条例自2000年12月1日起施行。
施行日 · 「本条例自2000年12月1日起施行。」
-/
def check_3134aba95732_42 := reached 20001201
theorem rule_3134aba95732_42 (d : Nat) (h : check_3134aba95732_42 d) (later : Nat) (le : d ≤ later) :
    check_3134aba95732_42 later := reached_later h le
example : ¬ check_3134aba95732_42 20001130 ∧ check_3134aba95732_42 20001201 := by
  unfold check_3134aba95732_42 reached
  decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第二十五条　城镇供水水源应当优先利用地表水，严格保护地下水源。
有下列情形之一的，不得新批准取用地下水：
（一）可以利用地表水供水的；
（二）在地下水禁采区域内的；
（三）在依法划定的建筑物或者构筑物安全保护区范围内的；
（四）在城镇公共供水管网覆盖范围内，取用地下水用于自建设施供水的；
（五）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，不得新批准取用地下水：」
-/
def check_d8df6690cc69_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d8df6690cc69_25 (x1 x2 x3 x4 x5 : Bool) :
    check_d8df6690cc69_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d8df6690cc69_25, and_assoc]
example : (check_d8df6690cc69_25 false false false false false, check_d8df6690cc69_25 false false false false true, check_d8df6690cc69_25 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第三十条　供水单位应当符合下列条件：
（一）依法取得企业法人资格和取水许可证、卫生许可证；
（二）有符合标准要求的供水水源和制水、输配水设施；
（三）供水水质符合国家生活饮用水卫生标准；
（四）具备水质检测能力，能够开展与供水规模相适应的原水和供水水质自检；
（五）从事净水、水泵运行、水质检验等岗位的人员应当经健康体检和专业培训合格，持证上岗；
（六）有健全的管理制度；
（七）法律、法规规定的其他条件。
全部条件 · 「供水单位应当符合下列条件：」
-/
def check_d8df6690cc69_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_d8df6690cc69_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d8df6690cc69_30 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_d8df6690cc69_30, and_assoc]
example : (check_d8df6690cc69_30 true true true true true true true, check_d8df6690cc69_30 true true true true true true false, check_d8df6690cc69_30 false true true true true true true) =
    (true, false, false) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第三十四条　供水单位应当按照合同约定为用户安装结算水表。结算水表应当经法定计量检定机构检定合格，并按照国家规定的周期进行检定。经检定不合格的，应当予以更换。
用户对结算水表计量有异议的，经法定计量检定机构校验，水表误差率超过国家规定标准的，供水单位应当负责更换水表，支付检验费，并退还多收取的水费；水表误差率不超过国家规定标准的，检验费由用户承担。
用户发现结算水表损坏的，应当及时告知供水单位。供水单位应当在接到通知后三日内予以维修或者更换。
日数余量 · 「三日内」
-/
def check_d8df6690cc69_34 := remaining .day 3
theorem rule_d8df6690cc69_34 (used : Nat) :
    (∃ r : Int, check_d8df6690cc69_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d8df6690cc69_34 .day 2, check_d8df6690cc69_34 .day 3, check_d8df6690cc69_34 .day 4, check_d8df6690cc69_34 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第四十条　获得特许经营权的供水单位应当遵守特许经营协议。在特许经营期间有下列行为之一的，城镇供水行政主管部门应当依法终止特许经营协议，取消其特许经营权，并可以实施临时接管：
（一）擅自转让、出租特许经营权的；
（二）擅自将所经营的财产进行处置或者抵押的；
（三）因管理不善，发生重大质量、生产安全事故的；
（四）擅自停业、歇业，严重影响到社会公共利益和安全的；
（五）法律、法规禁止的其他行为。
任一情形 · 「在特许经营期间有下列行为之一的，城镇供水行政主管部门应当依法终止特许经营协议，取消其特许经营权，并可以实施临时接管：」
-/
def check_d8df6690cc69_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d8df6690cc69_40 (x1 x2 x3 x4 x5 : Bool) :
    check_d8df6690cc69_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d8df6690cc69_40, and_assoc]
example : (check_d8df6690cc69_40 false false false false false, check_d8df6690cc69_40 false false false false true, check_d8df6690cc69_40 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第四十九条　违反本条例第十二条第二款、第十三条第一款规定，违反城镇供水专项规划及其年度建设计划建设城镇供水工程，无证、超越资质证书规定的经营范围或者未按国家规定的技术标准和规范进行城镇供水工程的勘察、设计、施工或者监理的，由县级以上人民政府城镇供水行政主管部门责令停止违法行为，可以处二万元以上五万元以下罚款。
违反本条例第十三条第二款规定，使用不符合标准的供水设备、管材、配件和用水器具的，由县级以上人民政府城镇供水行政主管部门责令改正，给予警告，并处三万元罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_d8df6690cc69_49 := inBand 2000000 5000000
theorem rule_d8df6690cc69_49 (fen : Nat) :
    check_d8df6690cc69_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_d8df6690cc69_49 1999999, check_d8df6690cc69_49 2000000, check_d8df6690cc69_49 5000000, check_d8df6690cc69_49 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第五十条　违反本条例第十八条第一款规定，二次供水设施管理单位未按照规定进行检测，或者清洗消毒的，由县级以上人民政府城镇供水行政主管部门责令改正，可以处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_d8df6690cc69_50 := inBand 3000000 5000000
theorem rule_d8df6690cc69_50 (fen : Nat) :
    check_d8df6690cc69_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_d8df6690cc69_50 2999999, check_d8df6690cc69_50 3000000, check_d8df6690cc69_50 5000000, check_d8df6690cc69_50 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第五十一条　违反本条例第二十九条规定，供水水质不符合国家规定标准的，由县级以上人民政府城镇供水行政主管部门责令改正，可以处五万元以上十万元以下罚款，情节严重的，报经县级以上人民政府批准，可以责令停业整顿，并采取相应的应急供水措施；未按照规定进行水质检测，或者使用未经检验或者检验不合格的供水设备、管网的，由县级以上人民政府城镇供水行政主管部门责令改正，可以处三万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d8df6690cc69_51 := inBand 5000000 10000000
theorem rule_d8df6690cc69_51 (fen : Nat) :
    check_d8df6690cc69_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d8df6690cc69_51 4999999, check_d8df6690cc69_51 5000000, check_d8df6690cc69_51 10000000, check_d8df6690cc69_51 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第五十二条　违反本条例第三十三条规定，供水水压不符合国家规定标准，擅自停止供水或者未履行停水通知义务，或者供水设施发生故障后未及时抢修的，由县级以上人民政府城镇供水行政主管部门责令改正，可以处一万元以上五万元以下罚款；情节严重的，报经县级以上人民政府批准，可以责令停业整顿，并采取相应的应急供水措施。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d8df6690cc69_52 := inBand 1000000 5000000
theorem rule_d8df6690cc69_52 (fen : Nat) :
    check_d8df6690cc69_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d8df6690cc69_52 999999, check_d8df6690cc69_52 1000000, check_d8df6690cc69_52 5000000, check_d8df6690cc69_52 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第五十三条　违反本条例第四十二条第一款第一项至五项规定的，由县级以上人民政府城镇供水行政主管部门责令改正，对单位可以处五千元以上二万元以下罚款，对个人可以处一千元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d8df6690cc69_53 := inBand 500000 2000000
theorem rule_d8df6690cc69_53 (fen : Nat) :
    check_d8df6690cc69_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d8df6690cc69_53 499999, check_d8df6690cc69_53 500000, check_d8df6690cc69_53 2000000, check_d8df6690cc69_53 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第五十五条　违反本条例第四十七条规定，产生或者使用有毒有害物质的单位将其生产用水管网系统与城镇公共供水管网系统直接连接，尚未构成犯罪的，由县级以上人民政府城镇供水行政主管部门责令改正，可以处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d8df6690cc69_55 := inBand 5000000 10000000
theorem rule_d8df6690cc69_55 (fen : Nat) :
    check_d8df6690cc69_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d8df6690cc69_55 4999999, check_d8df6690cc69_55 5000000, check_d8df6690cc69_55 10000000, check_d8df6690cc69_55 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第五十六条　违反本条例第四十八条第一款规定，擅自改装、迁移、拆除城镇公共供水设施的，由县级以上人民政府城镇供水行政主管部门责令改正，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d8df6690cc69_56 := inBand 1000000 5000000
theorem rule_d8df6690cc69_56 (fen : Nat) :
    check_d8df6690cc69_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d8df6690cc69_56 999999, check_d8df6690cc69_56 1000000, check_d8df6690cc69_56 5000000, check_d8df6690cc69_56 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第五十七条　县级以上人民政府城镇供水行政主管部门和其他有关部门的工作人员在城镇供水监督管理工作中，有下列行为之一，尚未构成犯罪的，对负有责任的主管人员和直接责任人员依法给予处分：
（一）违法批准取用地下水的；
（二）未依法履行城镇供水监督职责的；
（三）在城镇供水突发事件中，未及时采取应急措施的；
（四）在特许经营监督管理活动中，滥用职权，牟取利益的；
（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「县级以上人民政府城镇供水行政主管部门和其他有关部门的工作人员在城镇供水监督管理工作中，有下列行为之一，尚未构成犯罪的，对负有责任的主管人员和直接责任人员依法给予处分：」
-/
def check_d8df6690cc69_57 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d8df6690cc69_57 (x1 x2 x3 x4 x5 : Bool) :
    check_d8df6690cc69_57 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d8df6690cc69_57, and_assoc]
example : (check_d8df6690cc69_57 false false false false false, check_d8df6690cc69_57 false false false false true, check_d8df6690cc69_57 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第五十九条　本条例自2012年7月1日起施行。
施行日 · 「本条例自2012年7月1日起施行。」
-/
def check_d8df6690cc69_59 := reached 20120701
theorem rule_d8df6690cc69_59 (d : Nat) (h : check_d8df6690cc69_59 d) (later : Nat) (le : d ≤ later) :
    check_d8df6690cc69_59 later := reached_later h le
example : ¬ check_d8df6690cc69_59 20120630 ∧ check_d8df6690cc69_59 20120701 := by
  unfold check_d8df6690cc69_59 reached
  decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第十九条　有下列情形之一的，报经本级人民政府批准后，实施机构应当告知特许经营者终止特许经营协议，并由本级人民政府收回特许经营权：
（一）转让、出租、质押特许经营权的；
（二）存在重大安全隐患，且拒不整改或者整改不到位的；
（三）因管理不善发生重大燃气安全责任事故的；
（四）擅自停业、歇业，严重影响社会公共利益和安全的。
任一情形 · 「有下列情形之一的，报经本级人民政府批准后，实施机构应当告知特许经营者终止特许经营协议，并由本级人民政府收回特许经营权：」
-/
def check_5a97323663a8_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5a97323663a8_19 (x1 x2 x3 x4 : Bool) :
    check_5a97323663a8_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5a97323663a8_19, and_assoc]
example : (check_5a97323663a8_19 false false false false, check_5a97323663a8_19 false false false true, check_5a97323663a8_19 true false false false) =
    (false, true, true) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第三十条　燃气经营企业不得有下列行为：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的有偿服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动；
（十）法律、法规禁止的其他行为。
禁止行为 · 「燃气经营企业不得有下列行为：」
-/
def check_5a97323663a8_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_5a97323663a8_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_5a97323663a8_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_5a97323663a8_30, and_assoc]
example : (check_5a97323663a8_30 false false false false false false false false false false, check_5a97323663a8_30 false false false false false false false false false true, check_5a97323663a8_30 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第三十一条　有下列情形之一的，车用燃气经营企业不得进行加气作业：
（一）车用气瓶或者装置不符合安全条件；
（二）无车用气瓶使用登记证，或者使用登记信息与车用气瓶、汽车信息不一致；
（三）车用气瓶超期未检验、检验不合格，或者超过设计使用年限。
任一情形 · 「有下列情形之一的，车用燃气经营企业不得进行加气作业：」
-/
def check_5a97323663a8_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_5a97323663a8_31 (x1 x2 x3 : Bool) :
    check_5a97323663a8_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_5a97323663a8_31, and_assoc]
example : (check_5a97323663a8_31 false false false, check_5a97323663a8_31 false false true, check_5a97323663a8_31 true false false) =
    (false, true, true) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第三十四条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）盗用燃气；
（七）改变燃气用途或者转供燃气；
（八）法律、法规禁止的其他行为。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_5a97323663a8_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5a97323663a8_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5a97323663a8_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5a97323663a8_34, and_assoc]
example : (check_5a97323663a8_34 false false false false false false false false, check_5a97323663a8_34 false false false false false false false true, check_5a97323663a8_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第三十八条　燃气用户有权就燃气收费、服务等事项向燃气经营企业进行查询，燃气经营企业应当自收到查询申请之日起三个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向县级以上人民政府价格、燃气管理部门和其他有关部门投诉。相关部门应当自收到投诉之日起十个工作日内予以处理，并答复投诉者；对不属于本部门职责的，应当及时转送有关部门，并告知投诉者。
价格、燃气管理部门和其他有关部门应当公开投诉电话、信箱或者电子邮件地址，建立投诉处理制度。
工作日数余量 · 「自收到查询申请之日起三个工作日内」
-/
def check_5a97323663a8_38 := remaining .workday 3
theorem rule_5a97323663a8_38 (used : Nat) :
    (∃ r : Int, check_5a97323663a8_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_5a97323663a8_38 .workday 2, check_5a97323663a8_38 .workday 3, check_5a97323663a8_38 .workday 4, check_5a97323663a8_38 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第四十二条　新建、扩建、改建建设工程，不得影响燃气设施安全。
建设单位在开工前，应当向燃气经营企业或者城建档案管理机构查明地下燃气设施的有关情况，燃气经营企业或者城建档案管理机构应当在接到查询后三日内提供相关资料。
建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营企业共同制定燃气设施保护方案，建设单位、施工单位应当采取相应的安全保护措施，管道燃气经营企业应当派员现场指导。法律、法规另有规定的，依照有关法律、法规的规定执行。
日数余量 · 「三日内」
-/
def check_5a97323663a8_42 := remaining .day 3
theorem rule_5a97323663a8_42 (used : Nat) :
    (∃ r : Int, check_5a97323663a8_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_5a97323663a8_42 .day 2, check_5a97323663a8_42 .day 3, check_5a97323663a8_42 .day 4, check_5a97323663a8_42 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第四十九条　违反本条例第十一条第二款规定，在管道燃气供气规划区域内，新建瓶组站、小区气化站的，由县级以上人民政府城市管理部门责令停止建设、限期拆除，对建设单位处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_5a97323663a8_49 := inBand 10000000 20000000
theorem rule_5a97323663a8_49 (fen : Nat) :
    check_5a97323663a8_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_5a97323663a8_49 9999999, check_5a97323663a8_49 10000000, check_5a97323663a8_49 20000000, check_5a97323663a8_49 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第五十条　违反本条例第二十二条第二款规定，经营瓶装燃气未取得燃气经营许可证的，由县级以上人民政府城市管理部门责令停止违法行为，处十万元以上五十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_5a97323663a8_50 := inBand 10000000 50000000
theorem rule_5a97323663a8_50 (fen : Nat) :
    check_5a97323663a8_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_5a97323663a8_50 9999999, check_5a97323663a8_50 10000000, check_5a97323663a8_50 50000000, check_5a97323663a8_50 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第五十一条　违反本条例第三十条第一项至第六项规定，有下列情形之一的，由城市管理部门责令限期改正，处二万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任：
（一）拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的有偿服务。
违反本条例第三十条第七项规定，燃气经营企业擅自为非自有气瓶充装燃气的，由市场监管部门责令改正，处一万元以上三万元以下罚款；情形严重的，暂停充装，并可以吊销燃气经营许可证。
违反本条例第三十条第八项规定，燃气经营企业销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气的，由城市管理部门责令改正，可以处二千元以上一万元以下罚款。
违反本条例第三十条第九项规定，燃气经营企业冒用其他企业名称或者标识从事燃气经营、服务活动的，依照有关反不正当竞争的法律规定进行处罚。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_5a97323663a8_51 := inBand 2000000 10000000
theorem rule_5a97323663a8_51 (fen : Nat) :
    check_5a97323663a8_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_5a97323663a8_51 1999999, check_5a97323663a8_51 2000000, check_5a97323663a8_51 10000000, check_5a97323663a8_51 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第五十二条　违反本条例第四十五条第二款规定，未实行瓶装燃气配送经营的，由县级以上人民政府城市管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
违反本条例第四十五条第二款规定，配送车辆未设有明显的燃气警示标志的，由县级以上人民政府城市管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5a97323663a8_52 := inBand 1000000 5000000
theorem rule_5a97323663a8_52 (fen : Nat) :
    check_5a97323663a8_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5a97323663a8_52 999999, check_5a97323663a8_52 1000000, check_5a97323663a8_52 5000000, check_5a97323663a8_52 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第五十三条　县级以上人民政府及其燃气管理部门和其他有关部门违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）不依法作出行政许可决定或者办理批准文件的；
（二）未建立健全城镇燃气应急储备制度的；
（三）未依法划定燃气设施保护范围，设置统一的安全警示标志的；
（四）发现违法行为或者接到对违法行为的举报不予查处的；
（五）其他滥用职权、徇私舞弊、玩忽职守的情形。
任一情形 · 「县级以上人民政府及其燃气管理部门和其他有关部门违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_5a97323663a8_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5a97323663a8_53 (x1 x2 x3 x4 x5 : Bool) :
    check_5a97323663a8_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5a97323663a8_53, and_assoc]
example : (check_5a97323663a8_53 false false false false false, check_5a97323663a8_53 false false false false true, check_5a97323663a8_53 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文
第十五条　基本农田保护区内禁止下列行为：
（一）擅自将耕地改为非耕地；
（二）闲置、荒芜耕地；
（三）建窑、建房、建坟；
（四）擅自挖沙、采石、采矿、取土；
（五）排放污染性的废水、废气，堆放固体废弃物；
（六）向基本农田提供不符合国家有关标准的肥料、农药；
（七）毁坏水利排灌设施；
（八）擅自砍伐农田防护林和水土保持林；
（九）破坏或擅自改变基本农田保护区标志；
（十）其他破坏基本农田的行为。
禁止行为 · 「基本农田保护区内禁止下列行为：」
-/
def check_65c0a827f5db_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_65c0a827f5db_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_65c0a827f5db_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_65c0a827f5db_15, and_assoc]
example : (check_65c0a827f5db_15 false false false false false false false false false false, check_65c0a827f5db_15 false false false false false false false false false true, check_65c0a827f5db_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文
第二十四条　违反本条例规定，有下列行为之一的，依照《土地管理法》、《中华人民共和国土地管理法实施条例》和《安徽省实施〈中华人民共和国土地管理法〉办法》的有关规定给予处罚：
（一）未经批准或者采取不正当手段骗取批准，非法占用或超过批准面积占用基本农田保护区内耕地的；
（二）非法批准占用基本农田保护区耕地的；
（三）买卖或者以其他形式非法转让基本农田保护区耕地的。
任一情形 · 「违反本条例规定，有下列行为之一的，依照《土地管理法》、《中华人民共和国土地管理法实施条例》和《安徽省实施〈中华人民共和国土地管理法〉办法》的有关规定给予处罚：」
-/
def check_65c0a827f5db_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_65c0a827f5db_24 (x1 x2 x3 : Bool) :
    check_65c0a827f5db_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_65c0a827f5db_24, and_assoc]
example : (check_65c0a827f5db_24 false false false, check_65c0a827f5db_24 false false true, check_65c0a827f5db_24 true false false) =
    (false, true, true) := by decide

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文
第四十六条　县级以上人民政府有关部门及其工作人员违反本条例规定，有下列行为之一的，由有权机关依法给予处分：
（一）未按照规定向江淮大数据中心平台归集数据的；
（二）未按照规定共享开放公共数据的；
（三）未按照规定实现政务信息系统互联互通、数据共享和业务协同的；
（四）泄露、篡改数据的；
（五）未依法履行数据安全保护职责的；
（六）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「县级以上人民政府有关部门及其工作人员违反本条例规定，有下列行为之一的，由有权机关依法给予处分：」
-/
def check_c9e07fee6bf6_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c9e07fee6bf6_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c9e07fee6bf6_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c9e07fee6bf6_46, and_assoc]
example : (check_c9e07fee6bf6_46 false false false false false false, check_c9e07fee6bf6_46 false false false false false true, check_c9e07fee6bf6_46 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文
第六十一条　本条例自2014年6月1日起施行。
施行日 · 「本条例自2014年6月1日起施行。」
-/
def check_4a2203e96636_61 := reached 20140601
theorem rule_4a2203e96636_61 (d : Nat) (h : check_4a2203e96636_61 d) (later : Nat) (le : d ≤ later) :
    check_4a2203e96636_61 later := reached_later h le
example : ¬ check_4a2203e96636_61 20140531 ∧ check_4a2203e96636_61 20140601 := by
  unfold check_4a2203e96636_61 reached
  decide

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文
第四十五条　发生学校安全事故，学生、学生监护人、其他有关人员应当配合学校和有关部门依法进行调查处理，不得有下列行为：
（一）侮辱、恐吓、殴打、故意伤害教职工、学生及其监护人、事故调查处理人员或者限制他人人身自由；
（二）采用堵塞大门、围堵办公场所和道路、拉挂横幅等方式扰乱学校正常教育教学秩序；
（三）侵占、毁损学校校舍、场地、教学及生活设施或者其他公私财物；
（四）在网络等媒体散布谣言、传播虚假信息；
（五）其他扰乱学校教育教学和管理秩序，干扰事故调查和处理的行为。
禁止行为 · 「发生学校安全事故，学生、学生监护人、其他有关人员应当配合学校和有关部门依法进行调查处理，不得有下列行为：」
-/
def check_1e50f183f091_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1e50f183f091_45 (x1 x2 x3 x4 x5 : Bool) :
    check_1e50f183f091_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1e50f183f091_45, and_assoc]
example : (check_1e50f183f091_45 false false false false false, check_1e50f183f091_45 false false false false true, check_1e50f183f091_45 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文
第五十四条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_1e50f183f091_54 := reached 20230101
theorem rule_1e50f183f091_54 (d : Nat) (h : check_1e50f183f091_54 d) (later : Nat) (le : d ≤ later) :
    check_1e50f183f091_54 later := reached_later h le
example : ¬ check_1e50f183f091_54 20221231 ∧ check_1e50f183f091_54 20230101 := by
  unfold check_1e50f183f091_54 reached
  decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文
第四十八条　县级以上人民政府负有安全生产监督管理职责的部门应当建立安全生产违法行为信息库，如实记录生产经营单位及其有关从业人员的安全生产违法行为信息；对违法行为情节严重的生产经营单位及其有关从业人员，应当及时向社会公告，并通报行业主管部门、投资主管部门、自然资源主管部门、生态环境主管部门、证券监督管理机构以及有关金融机构。有关部门和机构应当对存在失信行为的生产经营单位及其有关从业人员采取加大执法检查频次、暂停项目审批、上调有关保险费率、行业或者职业禁入等联合惩戒措施，并向社会公示。
县级以上人民政府负有安全生产监督管理职责的部门应当加强对生产经营单位行政处罚信息的及时归集、共享、应用和公开，对生产经营单位作出处罚决定后七个工作日内在监督管理部门公示系统予以公开曝光，强化对违法失信生产经营单位及其有关从业人员的社会监督，提高全社会安全生产诚信水平。
工作日数余量 · 「七个工作日内」
-/
def check_685a58746ce8_48 := remaining .workday 7
theorem rule_685a58746ce8_48 (used : Nat) :
    (∃ r : Int, check_685a58746ce8_48 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_685a58746ce8_48 .workday 6, check_685a58746ce8_48 .workday 7, check_685a58746ce8_48 .workday 8, check_685a58746ce8_48 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文
第五十九条　各级人民政府和有关部门有下列情形之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对不符合法定安全生产条件的涉及安全生产的事项予以批准或者验收通过的；
（二）未制定并组织实施安全生产专项规划的；
（三）化工园区建设不符合国家产业政策和国土空间规划的；
（四）未建立和完善安全生产责任制度和考核制度的；
（五）对依法应予取缔或者关闭的生产经营单位，未予取缔或者关闭的；
（六）接到事故隐患或者安全生产违法行为举报或者报告后，不依法调查处理的；
（七）未能组织救援致使生产安全事故损害扩大的；
（八）对生产安全事故隐瞒不报、谎报或者迟报的；
（九）阻挠、干扰生产安全事故调查处理或者责任追究的；
（十）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府和有关部门有下列情形之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_685a58746ce8_59 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_685a58746ce8_59 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_685a58746ce8_59 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_685a58746ce8_59, and_assoc]
example : (check_685a58746ce8_59 false false false false false false false false false false, check_685a58746ce8_59 false false false false false false false false false true, check_685a58746ce8_59 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文
第六十二条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_685a58746ce8_62 := reached 20240701
theorem rule_685a58746ce8_62 (d : Nat) (h : check_685a58746ce8_62 d) (later : Nat) (le : d ≤ later) :
    check_685a58746ce8_62 later := reached_later h le
example : ¬ check_685a58746ce8_62 20240630 ∧ check_685a58746ce8_62 20240701 := by
  unfold check_685a58746ce8_62 reached
  decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文
第三十三条　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员的身份从事活动。
有下列情形之一的，应当认定丧失宗教教职人员资格：
（一）违反法律、法规、规章或者相关规定，被宗教团体取消宗教教职人员身份的；
（二）被宗教团体依照本宗教的有关规定解除宗教教职人员身份的；
（三）自动放弃宗教教职人员身份的；
（四）因其他原因丧失宗教教职人员身份的。
任一情形 · 「有下列情形之一的，应当认定丧失宗教教职人员资格：」
-/
def check_761811f510b9_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_761811f510b9_33 (x1 x2 x3 x4 : Bool) :
    check_761811f510b9_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_761811f510b9_33, and_assoc]
example : (check_761811f510b9_33 false false false false, check_761811f510b9_33 false false false true, check_761811f510b9_33 true false false false) =
    (false, true, true) := by decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文
第五十四条　为违法宗教活动提供条件的，由宗教事务主管部门给予警告，有违法所得、非法财物的，没收违法所得和非法财物，情节严重的，并处两万元以上二十万元以下的罚款。
未经批准擅自建设宗教活动场所，经批准设立但超出批准的面积建设宗教活动场所，或者为违法宗教活动提供条件，构成违法建设、非法占地等违法行为的，由宗教事务主管部门和自然资源、住房和城乡建设、城市管理等部门依法处理。
罚款区间 · 「两万元以上二十万元以下的罚款」
-/
def check_761811f510b9_54 := inBand 2000000 20000000
theorem rule_761811f510b9_54 (fen : Nat) :
    check_761811f510b9_54 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_761811f510b9_54 1999999, check_761811f510b9_54 2000000, check_761811f510b9_54 20000000, check_761811f510b9_54 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文
第四十七条　教师有下列行为之一，尚未构成犯罪的，由所在学校或者县级人民政府教育行政部门给予批评教育、处分或者解聘：
（一）对学生实施体罚、变相体罚或者其他侮辱人格尊严的行为的；
（二）在工作岗位上遇到涉及学生人身安全的紧急情况，未及时采取措施保护学生人身安全的；
（三）组织或者参与对学生的有偿补习活动，或者利用节假日和课余时间组织学生集体补课的；
（四）强制学生订购教辅材料或者报刊的。
任一情形 · 「教师有下列行为之一，尚未构成犯罪的，由所在学校或者县级人民政府教育行政部门给予批评教育、处分或者解聘：」
-/
def check_32660792da83_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_32660792da83_47 (x1 x2 x3 x4 : Bool) :
    check_32660792da83_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_32660792da83_47, and_assoc]
example : (check_32660792da83_47 false false false false, check_32660792da83_47 false false false true, check_32660792da83_47 true false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文
第五十六条　本办法自2022年12月1日起施行。
施行日 · 「本办法自2022年12月1日起施行。」
-/
def check_2a24444358fe_56 := reached 20221201
theorem rule_2a24444358fe_56 (d : Nat) (h : check_2a24444358fe_56 d) (later : Nat) (le : d ≤ later) :
    check_2a24444358fe_56 later := reached_later h le
example : ¬ check_2a24444358fe_56 20221130 ∧ check_2a24444358fe_56 20221201 := by
  unfold check_2a24444358fe_56 reached
  decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文
第二十八条　禁止下列危害人民防空工程安全和使用效能的行为：
（一）在人民防空工程内生产、储存易燃、易爆、剧毒、放射性和腐蚀性物品；
（二）在人民防空工程防护范围内进行爆破、钻探、挖掘等危及人民防空工程的作业；
（三）向人民防空工程内部及其孔、口排入废气、废水和倾倒废弃物；
（四）侵占、堵塞、毁坏人民防空工程及其出入口；
（五）违反国家有关规定，改变人民防空工程主体结构，拆除人民防空工程设备设施，擅自改变利用用途或者不维护管理人民防空工程专用设备；
（六）法律、法规禁止的其他危害人民防空工程安全和使用效能的行为。
禁止行为 · 「禁止下列危害人民防空工程安全和使用效能的行为：」
-/
def check_13a30ea78c84_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_13a30ea78c84_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_13a30ea78c84_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_13a30ea78c84_28, and_assoc]
example : (check_13a30ea78c84_28 false false false false false false, check_13a30ea78c84_28 false false false false false true, check_13a30ea78c84_28 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文
第五十四条　本办法自2026年1月1日起施行。
施行日 · 「本办法自2026年1月1日起施行。」
-/
def check_e178674ad6ff_54 := reached 20260101
theorem rule_e178674ad6ff_54 (d : Nat) (h : check_e178674ad6ff_54 d) (later : Nat) (le : d ≤ later) :
    check_e178674ad6ff_54 later := reached_later h le
example : ¬ check_e178674ad6ff_54 20251231 ∧ check_e178674ad6ff_54 20260101 := by
  unfold check_e178674ad6ff_54 reached
  decide

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文
第四十五条　本办法自2011年9月1日起施行。
施行日 · 「本办法自2011年9月1日起施行。」
-/
def check_18ed021294cb_45 := reached 20110901
theorem rule_18ed021294cb_45 (d : Nat) (h : check_18ed021294cb_45 d) (later : Nat) (le : d ≤ later) :
    check_18ed021294cb_45 later := reached_later h le
example : ¬ check_18ed021294cb_45 20110831 ∧ check_18ed021294cb_45 20110901 := by
  unfold check_18ed021294cb_45 reached
  decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第九条　在统一组织家庭承包时，农村集体经济组织成员不分年龄、性别、民族、劳动能力等，享有平等的土地承包经营权，有权依法承包本集体经济组织发包的农村土地或者自愿放弃承包土地。自愿放弃承包土地权利的，应当在土地承包方案公布后十五日内书面通知发包方。
以放弃土地承包权为条件将户口迁入本村的，不参加家庭承包。
日数余量 · 「十五日内」
-/
def check_f13257741bc5_9 := remaining .day 15
theorem rule_f13257741bc5_9 (used : Nat) :
    (∃ r : Int, check_f13257741bc5_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f13257741bc5_9 .day 14, check_f13257741bc5_9 .day 15, check_f13257741bc5_9 .day 16, check_f13257741bc5_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第十二条　发包方应当和承包方签订书面承包合同。承包合同一式三份，发包方和承包方各执一份，另一份由发包方在承包合同签订之日起三十日内报乡（镇）人民政府或者街道办事处备案。
没有签订书面承包合同的，应当自本办法实施之日起三个月内补签；家庭承包合同约定的承包期短于三十年的，其承包期视为三十年。
日数余量 · 「三十日内」
-/
def check_f13257741bc5_12 := remaining .day 30
theorem rule_f13257741bc5_12 (used : Nat) :
    (∃ r : Int, check_f13257741bc5_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f13257741bc5_12 .day 29, check_f13257741bc5_12 .day 30, check_f13257741bc5_12 .day 31, check_f13257741bc5_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第十六条　  承包期内，有下列情形之一的，应当变更承包合同和土地承包经营权证或者林权证等证书：
（一）承包方提出书面申请，自愿交回部分承包地的；
（二）承包方的部分承包地被依法征收的；
（三）承包方的部分承包地被乡（镇）村公共设施、公益事业建设依法占用的；
（四）承包方的部分承包地通过转让方式流转的；
（五）承包方的承包地通过互换方式流转的；
（六）土地调整后，承包方的承包地面积变化的；
（七）法律、法规规定的其他情形。
任一情形 · 「承包期内，有下列情形之一的，应当变更承包合同和土地承包经营权证或者林权证等证书：」
-/
def check_f13257741bc5_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f13257741bc5_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f13257741bc5_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f13257741bc5_16, and_assoc]
example : (check_f13257741bc5_16 false false false false false false false, check_f13257741bc5_16 false false false false false false true, check_f13257741bc5_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第十七条　 
 承包期内，有下列情形之一的，应当解除承包合同，并注销土地承包经营权证或者林权证等证书：
（一）承包方提出书面申请，自愿交回全部承包地的；
（二）承包方的全部承包地被依法征收的；
（三）承包方的全部承包地被乡（镇）村公共设施、公益事业建设依法占用的；
（四）承包方的全部承包地通过转让方式流转的。
承包方全家迁入设区的市，转为非农业户口的，应当自当季农作物收获后三十日内将承包的耕地或者草地交回发包方，同时解除承包合同，注销土地承包经营权证；逾期不交的，由发包方收回。
承包耕地或草地的承包方家庭成员全部死亡、承包林地的承包方家庭成员全部死亡并无继承人的，应当及时注销其土地承包经营权证或者林权证，并由发包方收回其承包地。
日数余量 · 「三十日内」
-/
def check_f13257741bc5_17 := remaining .day 30
theorem rule_f13257741bc5_17 (used : Nat) :
    (∃ r : Int, check_f13257741bc5_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f13257741bc5_17 .day 29, check_f13257741bc5_17 .day 30, check_f13257741bc5_17 .day 31, check_f13257741bc5_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第三十三条　  土地承包经营权采取转让方式流转的，应当经发包方同意。发包方应当自收到承包方书面申请后七日内答复；逾期不答复的，视为同意。
土地承包经营权采取转包、出租、互换或者其他方式流转的，双方当事人应当签订书面流转合同，并在十五日内将流转合同报发包方备案。
日数余量 · 「七日内」
-/
def check_f13257741bc5_33 := remaining .day 7
theorem rule_f13257741bc5_33 (used : Nat) :
    (∃ r : Int, check_f13257741bc5_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f13257741bc5_33 .day 6, check_f13257741bc5_33 .day 7, check_f13257741bc5_33 .day 8, check_f13257741bc5_33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第四十六条　  农村土地承包仲裁机构对其受理的案件，应当自受理之日起三十日内调解完毕。经调解达成协议的，应当制作调解书。调解书与裁决书具有同等法律效力。
调解书应当写明仲裁请求和当事人协议的结果。调解书由仲裁员签名，加盖仲裁机构印章，七日内送达双方当事人。调解书经双方当事人签收后，即发生法律效力。
调解未达成协议或者调解达成协议后，当事人一方在签收前反悔的，农村土地承包仲裁机构应当在十五日内作出仲裁裁决。
日数余量 · 「自受理之日起三十日内」
-/
def check_f13257741bc5_46 := remaining .day 30
theorem rule_f13257741bc5_46 (used : Nat) :
    (∃ r : Int, check_f13257741bc5_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f13257741bc5_46 .day 29, check_f13257741bc5_46 .day 30, check_f13257741bc5_46 .day 31, check_f13257741bc5_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第四十七条　  仲裁裁决书应当写明仲裁请求、争议事实、裁决理由、裁决结果、仲裁费用的负担和裁决日期。裁决书由仲裁员签名，加盖仲裁机构印章。
当事人对农村土地承包仲裁机构的仲裁裁决不服的，可以自收到裁决书之日起三十日内向人民法院起诉。逾期不起诉的，裁决书发生法律效力。一方当事人不履行的，对方当事人可以申请人民法院强制执行。
日数余量 · 「自收到裁决书之日起三十日内」
-/
def check_f13257741bc5_47 := remaining .day 30
theorem rule_f13257741bc5_47 (used : Nat) :
    (∃ r : Int, check_f13257741bc5_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f13257741bc5_47 .day 29, check_f13257741bc5_47 .day 30, check_f13257741bc5_47 .day 31, check_f13257741bc5_47 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文
第十八条　任何单位和个人不得有下列行为：
（一）非法干预农民专业合作社及其成员生产经营活动；
（二）侵占、挪用、截留、私分或者以其他方式侵犯农民专业合作社及其成员合法财产；
（三）向农民专业合作社及其成员摊派和非法收费；
（四）强迫或者变相强迫农民专业合作社及其成员接受有偿服务；
（五）其他侵害农民专业合作社及其成员合法权益的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_df2309c455d7_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_df2309c455d7_18 (x1 x2 x3 x4 x5 : Bool) :
    check_df2309c455d7_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_df2309c455d7_18, and_assoc]
example : (check_df2309c455d7_18 false false false false false, check_df2309c455d7_18 false false false false true, check_df2309c455d7_18 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文
第十九条　农民专业合作社的理事长、理事和管理人员不得有下列行为：
（一）侵占、挪用或者私分本社资产；
（二）弄虚作假套取财政补助资金；
（三）违反章程规定或者未经成员大会同意，将本社资金借贷给他人或者以本社资产为他人提供担保，或者对外进行投资；
（四）向本社转嫁债务；
（五）接受他人与本社交易的佣金归为己有；
（六）违反民主管理程序，侵犯成员利益；
（七）其他侵害本社及其成员合法权益的行为。
禁止行为 · 「农民专业合作社的理事长、理事和管理人员不得有下列行为：」
-/
def check_df2309c455d7_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_df2309c455d7_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_df2309c455d7_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_df2309c455d7_19, and_assoc]
example : (check_df2309c455d7_19 false false false false false false false, check_df2309c455d7_19 false false false false false false true, check_df2309c455d7_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文
第二十二条　本办法自2006年10月1日起施行。
施行日 · 「本办法自2006年10月1日起施行。」
-/
def check_b5b9dd7015e2_22 := reached 20061001
theorem rule_b5b9dd7015e2_22 (d : Nat) (h : check_b5b9dd7015e2_22 d) (later : Nat) (le : d ≤ later) :
    check_b5b9dd7015e2_22 later := reached_later h le
example : ¬ check_b5b9dd7015e2_22 20060930 ∧ check_b5b9dd7015e2_22 20061001 := by
  unfold check_b5b9dd7015e2_22 reached
  decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文
第十二条　国土空间规划的组织编制机关应当自收到批准文件之日起二十日内通过门户网站等形式向社会公开，其中城镇开发边界外的乡村地区的村庄规划还应当在政务公开栏、村务公开栏等显著位置向社会公开。
日数余量 · 「自收到批准文件之日起二十日内」
-/
def check_9f8569187095_12 := remaining .day 20
theorem rule_9f8569187095_12 (used : Nat) :
    (∃ r : Int, check_9f8569187095_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_9f8569187095_12 .day 19, check_9f8569187095_12 .day 20, check_9f8569187095_12 .day 21, check_9f8569187095_12 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文
第五十四条　申请宅基地有下列情形之一的，不予批准：
（一）宅基地选址不符合村庄规划的；
（二）占用永久基本农田的；
（三）将原有住宅出卖、出租、赠与或者改作生产经营等用途的；
（四）申请另址新建住宅，未签订退出原有宅基地协议的；
（五）在地质灾害易发区选址建住宅可能引发地质灾害的；
（六）其他不符合相关法律、法规、规章规定的情形。
任一情形 · 「申请宅基地有下列情形之一的，不予批准：」
-/
def check_9f8569187095_54 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9f8569187095_54 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9f8569187095_54 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9f8569187095_54, and_assoc]
example : (check_9f8569187095_54 false false false false false false, check_9f8569187095_54 false false false false false true, check_9f8569187095_54 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文
第六十八条　各级人民政府和自然资源、农业农村等部门工作人员玩忽职守、滥用职权、徇私舞弊，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反法定权限、程序，编制、审批、修改国土空间规划的；
（二）非法批准占用、使用土地的；
（三）违反法定权限和程序进行土地征收的；
（四）对土地违法行为依法应当给予行政处罚而不予行政处罚的；
（五）违法进行检查、采取强制措施的；
（六）其他违法行为。
任一情形 · 「各级人民政府和自然资源、农业农村等部门工作人员玩忽职守、滥用职权、徇私舞弊，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9f8569187095_68 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9f8569187095_68 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9f8569187095_68 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9f8569187095_68, and_assoc]
example : (check_9f8569187095_68 false false false false false false, check_9f8569187095_68 false false false false false true, check_9f8569187095_68 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文
第七十一条　本办法自2022年12月1日起施行。
施行日 · 「本办法自2022年12月1日起施行。」
-/
def check_9f8569187095_71 := reached 20221201
theorem rule_9f8569187095_71 (d : Nat) (h : check_9f8569187095_71 d) (later : Nat) (le : d ≤ later) :
    check_9f8569187095_71 later := reached_later h le
example : ¬ check_9f8569187095_71 20221130 ∧ check_9f8569187095_71 20221201 := by
  unfold check_9f8569187095_71 reached
  decide

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文
第四十三条　各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门，违反本办法规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法组织开展土壤污染普查、调查的；
（二）未依法制定、公开土壤污染重点监管单位名录的；
（三）违法办理建设项目环境影响评价、建设用地规划、建设用地出让和转让、建设工程规划手续的；
（四）在组织评审土壤污染状况调查、风险评估、效果评估报告过程中弄虚作假的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府、生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门，违反本办法规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_f81f171ae96c_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f81f171ae96c_43 (x1 x2 x3 x4 x5 : Bool) :
    check_f81f171ae96c_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f81f171ae96c_43, and_assoc]
example : (check_f81f171ae96c_43 false false false false false, check_f81f171ae96c_43 false false false false true, check_f81f171ae96c_43 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文
第三十八条　本办法自2025年1月1日起施行。
施行日 · 「本办法自2025年1月1日起施行。」
-/
def check_a8e4bc7c704c_38 := reached 20250101
theorem rule_a8e4bc7c704c_38 (d : Nat) (h : check_a8e4bc7c704c_38 d) (later : Nat) (le : d ≤ later) :
    check_a8e4bc7c704c_38 later := reached_later h le
example : ¬ check_a8e4bc7c704c_38 20241231 ∧ check_a8e4bc7c704c_38 20250101 := by
  unfold check_a8e4bc7c704c_38 reached
  decide

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文
第五十九条　本办法自2010年7月1日起施行。
施行日 · 「本办法自2010年7月1日起施行。」
-/
def check_f70dffa541a2_59 := reached 20100701
theorem rule_f70dffa541a2_59 (d : Nat) (h : check_f70dffa541a2_59 d) (later : Nat) (le : d ≤ later) :
    check_f70dffa541a2_59 later := reached_later h le
example : ¬ check_f70dffa541a2_59 20100630 ∧ check_f70dffa541a2_59 20100701 := by
  unfold check_f70dffa541a2_59 reached
  decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第五条　依法必须进行招标的项目，按照国家有关规定需要履行项目审批手续的，建设单位在向项目审批部门报送项目可行性研究报告时，应当同时拟定项目的招标方式、招标组织形式以及国家出资项目的招标范围，报项目审批部门核准。
项目审批后，项目审批部门应当在15日内向有关行政主管部门书面告知所确定的招标方式、招标组织形式以及招标范围等情况。
日数余量 · 「15日内」
-/
def check_a387c888d0f2_5 := remaining .day 15
theorem rule_a387c888d0f2_5 (used : Nat) :
    (∃ r : Int, check_a387c888d0f2_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a387c888d0f2_5 .day 14, check_a387c888d0f2_5 .day 15, check_a387c888d0f2_5 .day 16, check_a387c888d0f2_5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第十条　招标代理机构的资格认定，按照下列规定办理：
（一）从事各类工程建设项目招标代理业务的招标代理机构的资格，由省人民政府建设行政主管部门按国家有关规定办理；
（二）从事与工程建设有关的进口机电设备采购招标代理业务的招标代理机构的资格，由省人民政府外经贸行政主管部门按国家有关规定办理；
（三）从事其他招标代理业务的招标代理机构的资格，按管理权限分别由省人民政府有关行政主管部门依据各自职责认定。
有关行政主管部门应当在依法认定招标代理机构后的15日内向省人民政府发展计划行政主管部门通报，并向社会公布招标代理机构的相关资料。
日数余量 · 「15日内」
-/
def check_a387c888d0f2_10 := remaining .day 15
theorem rule_a387c888d0f2_10 (used : Nat) :
    (∃ r : Int, check_a387c888d0f2_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a387c888d0f2_10 .day 14, check_a387c888d0f2_10 .day 15, check_a387c888d0f2_10 .day 16, check_a387c888d0f2_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第十一条　招标人采用公开招标方式的，应当发布招标公告。依法必须进行招标项目的招标公告，应当按照项目审批权限，在国务院发展计划行政主管部门或者省人民政府发展计划行政主管部门指定的报刊、信息网络或者其他媒介发布。
指定媒介发布依法必须进行招标项目的招标公告，不得收取费用，但发布国际招标公告除外。指定媒介应当在收到文本之日起7日内发布招标公告。
日数余量 · 「7日内」
-/
def check_a387c888d0f2_11 := remaining .day 7
theorem rule_a387c888d0f2_11 (used : Nat) :
    (∃ r : Int, check_a387c888d0f2_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a387c888d0f2_11 .day 6, check_a387c888d0f2_11 .day 7, check_a387c888d0f2_11 .day 8, check_a387c888d0f2_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第十四条　禁止招标人与投标人串通投标的下列行为：
（一）招标人在开标前向投标人泄露标底；
（二）招标人在开标前，私自开启密封的投标文件，或者将投标情况告知投标人，或者协助投标人撤换投标文件、更改内容；
（三）招标人与投标人串通压低或者抬高投标报价；
（四）招标人向评标委员会成员暗示或者明示，使某投标人中标；
（五）招标人和投标人之间串通投标的其他行为。
禁止行为 · 「禁止招标人与投标人串通投标的下列行为：」
-/
def check_a387c888d0f2_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a387c888d0f2_14 (x1 x2 x3 x4 x5 : Bool) :
    check_a387c888d0f2_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a387c888d0f2_14, and_assoc]
example : (check_a387c888d0f2_14 false false false false false, check_a387c888d0f2_14 false false false false true, check_a387c888d0f2_14 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第十五条　禁止投标人相互串通投标的下列行为：
（一）一致抬高或者压低投标报价；
（二）事先约定中标者，然后以此为报价策略参加投标；
（三）相互串通投标的其他行为。
禁止行为 · 「禁止投标人相互串通投标的下列行为：」
-/
def check_a387c888d0f2_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a387c888d0f2_15 (x1 x2 x3 : Bool) :
    check_a387c888d0f2_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a387c888d0f2_15, and_assoc]
example : (check_a387c888d0f2_15 false false false, check_a387c888d0f2_15 false false true, check_a387c888d0f2_15 true false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第十九条　开标和评标过程中，有下列情形之一的，应当作为废标处理：
（一）投标文件未密封，或者关键内容字迹模糊、无法辨认的；
（二）投标文件无投标人及其法定代表人或者委托代理人印章或者签字的；
（三）投标人以联合体方式投标，无共同投标协议的；
（四）投标文件对招标文件提出的实质性要求和条件没有作出响应的；
（五）评标委员会发现投标人以他人的名义投标、串通投标、以行贿手段谋取中标或者以其他弄虚作假方式投标的；
（六）评标委员会认定投标价格低于成本报价竞标的；
（七）法律、法规和规章规定应当作为废标处理的其他情形。
任一情形 · 「开标和评标过程中，有下列情形之一的，应当作为废标处理：」
-/
def check_a387c888d0f2_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a387c888d0f2_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a387c888d0f2_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a387c888d0f2_19, and_assoc]
example : (check_a387c888d0f2_19 false false false false false false false, check_a387c888d0f2_19 false false false false false false true, check_a387c888d0f2_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第二十一条　依法必须进行招标的项目，招标人应当自确定中标人之日起15日内，向有关行政主管部门提交招标投标情况的书面报告。书面报告应当包括下列内容：
（一）招标方式和招标公告或者投标邀请书；
（二）招标文件和领取招标文件的投标人名单；
（三）开标现场记录和投标人签到名单；
（四）评标方法、评标委员会成员名单和评标报告；
（五）中标结果；
（六）法律、法规、规章规定的其他事项。
日数余量 · 「自确定中标人之日起15日内」
-/
def check_a387c888d0f2_21 := remaining .day 15
theorem rule_a387c888d0f2_21 (used : Nat) :
    (∃ r : Int, check_a387c888d0f2_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a387c888d0f2_21 .day 14, check_a387c888d0f2_21 .day 15, check_a387c888d0f2_21 .day 16, check_a387c888d0f2_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第二十二条　招标文件要求中标人提交履约保证金的，履约保证金金额为合同总价额的百分之五至百分之十。签订合同时，中标人的履约保证金，可以以银行保函的形式提交招标人。在合同条款执行完毕后30日内，招标人应当将履约保证金退还中标人；不按时退还的，应承担相应的违约责任。
中标人拒绝提交履约保证金的，视为放弃中标项目，并应承担相应的违约责任。
日数余量 · 「30日内」
-/
def check_a387c888d0f2_22 := remaining .day 30
theorem rule_a387c888d0f2_22 (used : Nat) :
    (∃ r : Int, check_a387c888d0f2_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a387c888d0f2_22 .day 29, check_a387c888d0f2_22 .day 30, check_a387c888d0f2_22 .day 31, check_a387c888d0f2_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第三十二条　本办法自2003年1月1日起施行。
施行日 · 「本办法自2003年1月1日起施行。」
-/
def check_a387c888d0f2_32 := reached 20030101
theorem rule_a387c888d0f2_32 (d : Nat) (h : check_a387c888d0f2_32 d) (later : Nat) (le : d ≤ later) :
    check_a387c888d0f2_32 later := reached_later h le
example : ¬ check_a387c888d0f2_32 20021231 ∧ check_a387c888d0f2_32 20030101 := by
  unfold check_a387c888d0f2_32 reached
  decide

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文
第三十三条　本办法自1997年3月1日起施行。
施行日 · 「本办法自1997年3月1日起施行。」
-/
def check_1c27c6e89571_33 := reached 19970301
theorem rule_1c27c6e89571_33 (d : Nat) (h : check_1c27c6e89571_33 d) (later : Nat) (le : d ≤ later) :
    check_1c27c6e89571_33 later := reached_later h le
example : ¬ check_1c27c6e89571_33 19970228 ∧ check_1c27c6e89571_33 19970301 := by
  unfold check_1c27c6e89571_33 reached
  decide

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文
第三十五条　本办法自2026年8月1日起施行。
施行日 · 「本办法自2026年8月1日起施行。」
-/
def check_13b2d9a92c3e_35 := reached 20260801
theorem rule_13b2d9a92c3e_35 (d : Nat) (h : check_13b2d9a92c3e_35 d) (later : Nat) (le : d ≤ later) :
    check_13b2d9a92c3e_35 later := reached_later h le
example : ¬ check_13b2d9a92c3e_35 20260731 ∧ check_13b2d9a92c3e_35 20260801 := by
  unfold check_13b2d9a92c3e_35 reached
  decide

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文
第十五条　省、设区的市人民政府标准化主管部门应当自地方标准发布之日起二十日内在其门户网站和标准信息公共服务平台上公布其制定的地方标准的目录及文本，提供免费的查询服务。
发布与企业生产经营、个人生产生活密切相关，或者专业性、技术性强的地方标准，提出立项申请的部门应当同步出台标准实施方案和释义。
地方标准在实施中需要解释的，由省、设区的市人民政府标准化主管部门会同有关部门解释。
日数余量 · 「自地方标准发布之日起二十日内」
-/
def check_bf4738d333a2_15 := remaining .day 20
theorem rule_bf4738d333a2_15 (used : Nat) :
    (∃ r : Int, check_bf4738d333a2_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bf4738d333a2_15 .day 19, check_bf4738d333a2_15 .day 20, check_bf4738d333a2_15 .day 21, check_bf4738d333a2_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文
第十八条　鼓励采用推荐性标准。推荐性标准有下列情形之一的，应当执行：
（一）法律、行政法规规定应当执行的；
（二）强制性标准引用的；
（三）企业声明公开执行的。
任一情形 · 「推荐性标准有下列情形之一的，应当执行：」
-/
def check_bf4738d333a2_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bf4738d333a2_18 (x1 x2 x3 : Bool) :
    check_bf4738d333a2_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bf4738d333a2_18, and_assoc]
example : (check_bf4738d333a2_18 false false false, check_bf4738d333a2_18 false false true, check_bf4738d333a2_18 true false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文
第二十五条　省、设区的市人民政府标准化主管部门应当建立地方标准实施信息反馈和评估机制，并根据反馈和评估情况，对其制定的地方标准进行复审。
地方标准复审周期一般不超过五年。复审周期届满六个月前，省、设区的市人民政府标准化主管部门应当组织地方标准复审。有下列情形之一的，应当及时复审：
（一）法律、法规、规章或者国家有关规定发生重大变化的；
（二）涉及的国家标准、行业标准发生重大变化的；
（三）关键技术、适用条件发生重大变化的；
（四）应当及时复审的其他情形。
任一情形 · 「有下列情形之一的，应当及时复审：」
-/
def check_bf4738d333a2_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bf4738d333a2_25 (x1 x2 x3 x4 : Bool) :
    check_bf4738d333a2_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bf4738d333a2_25, and_assoc]
example : (check_bf4738d333a2_25 false false false false, check_bf4738d333a2_25 false false false true, check_bf4738d333a2_25 true false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文
第四十三条　本办法自2025年3月1日起施行。
施行日 · 「本办法自2025年3月1日起施行。」
-/
def check_bf4738d333a2_43 := reached 20250301
theorem rule_bf4738d333a2_43 (d : Nat) (h : check_bf4738d333a2_43 d) (later : Nat) (le : d ≤ later) :
    check_bf4738d333a2_43 later := reached_later h le
example : ¬ check_bf4738d333a2_43 20250228 ∧ check_bf4738d333a2_43 20250301 := by
  unfold check_bf4738d333a2_43 reached
  decide

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文
第十六条　对兴办木材经营加工企业的申请，林业行政主管部门应当在二十日内作出决定。
林业行政主管部门应当对木材经营加工企业收购的木材来源进行审查。
日数余量 · 「二十日内」
-/
def check_772ad1cc7705_16 := remaining .day 20
theorem rule_772ad1cc7705_16 (used : Nat) :
    (∃ r : Int, check_772ad1cc7705_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_772ad1cc7705_16 .day 19, check_772ad1cc7705_16 .day 20, check_772ad1cc7705_16 .day 21, check_772ad1cc7705_16 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文
第八条　孕妇有下列情形之一的，医师应当对其进行产前诊断：
（一）羊水过多或者过少；
（二）胎儿发育异常或者可能有畸形；
（三）孕早期接触过可能导致胎儿先天性缺陷的物质；
（四）有遗传病家族史或者曾经分娩过先天性严重缺陷的婴儿；
（五）年龄超过三十五周岁的初产妇；
（六）国家和省卫生健康主管部门规定的应当进行产前诊断的其他情形。
任一情形 · 「孕妇有下列情形之一的，医师应当对其进行产前诊断：」
-/
def check_69b69d4a2061_8 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_69b69d4a2061_8 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_69b69d4a2061_8 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_69b69d4a2061_8, and_assoc]
example : (check_69b69d4a2061_8 false false false false false false, check_69b69d4a2061_8 false false false false false true, check_69b69d4a2061_8 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文
第二十条　当事人对医学技术鉴定结论有异议的，可以在接到鉴定结论通知书之日起十五日内向上一级母婴保健医学技术鉴定委员会申请重新鉴定。省母婴保健医学技术鉴定委员会的鉴定为最终鉴定。
日数余量 · 「十五日内」
-/
def check_69b69d4a2061_20 := remaining .day 15
theorem rule_69b69d4a2061_20 (used : Nat) :
    (∃ r : Int, check_69b69d4a2061_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_69b69d4a2061_20 .day 14, check_69b69d4a2061_20 .day 15, check_69b69d4a2061_20 .day 16, check_69b69d4a2061_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文
第二十六条　医疗保健机构或者人员未取得母婴保健技术许可，擅自从事婚前医学检查、遗传病诊断、产前诊断、终止妊娠手术和医学技术鉴定或者出具有关医学证明的，由卫生健康主管部门给予警告，责令停止违法行为，没收违法所得；违法所得五千元以上的，并处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五千元的，并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_69b69d4a2061_26 := inBand 500000 2000000
theorem rule_69b69d4a2061_26 (fen : Nat) :
    check_69b69d4a2061_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_69b69d4a2061_26 499999, check_69b69d4a2061_26 500000, check_69b69d4a2061_26 2000000, check_69b69d4a2061_26 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文
第二十七条　从事母婴保健技术服务的人员出具虚假医学证明文件的，依法给予处分；有下列情形之一的，由原发证部门撤销相应的母婴保健技术执业资格或者医师执业证书：
（一）因延误诊治，造成严重后果的；
（二）给当事人身心健康造成严重后果的；
（三）造成其他严重后果的。
任一情形 · 「有下列情形之一的，由原发证部门撤销相应的母婴保健技术执业资格或者医师执业证书：」
-/
def check_69b69d4a2061_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_69b69d4a2061_27 (x1 x2 x3 : Bool) :
    check_69b69d4a2061_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_69b69d4a2061_27, and_assoc]
example : (check_69b69d4a2061_27 false false false, check_69b69d4a2061_27 false false true, check_69b69d4a2061_27 true false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文
第五十九条　本办法自2026年11月20日起施行。
施行日 · 「本办法自2026年11月20日起施行。」
-/
def check_3156a40e9e32_59 := reached 20261120
theorem rule_3156a40e9e32_59 (d : Nat) (h : check_3156a40e9e32_59 d) (later : Nat) (le : d ≤ later) :
    check_3156a40e9e32_59 later := reached_later h le
example : ¬ check_3156a40e9e32_59 20261119 ∧ check_3156a40e9e32_59 20261120 := by
  unfold check_3156a40e9e32_59 reached
  decide

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文
第四十三条　违反本办法第十七条第一款规定，不符合水功能区划，妨碍河道行洪、影响河势稳定和水工程运行安全的，由县级以上人民政府水行政主管部门责令其停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法单位或者个人负担，并处二万元以上十万元以下的罚款。\
违反第十七条第二款规定，未经批准，利用国有水库、人工水道，从事养殖、旅游、体育、餐饮等活动的，由县级以上人民政府水行政主管部门责令限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除相关设施。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_d947b7882b46_43 := inBand 2000000 10000000
theorem rule_d947b7882b46_43 (fen : Nat) :
    check_d947b7882b46_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d947b7882b46_43 1999999, check_d947b7882b46_43 2000000, check_d947b7882b46_43 10000000, check_d947b7882b46_43 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文
第四十六条　违反本办法第二十五条规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期拆除违法建设项目、清除障碍或者采取其他补救措施；逾期不拆除、不清障的，强行拆除、清障，所需费用由违法单位或者个人负担，并处一万元以上五万元以下的罚款；有违法所得的，没收违法所得。
违反本办法第二十五条规定，在长江流域内非法侵占长江流域河湖水域，或者违法利用、占用河湖岸线的，按照《中华人民共和国长江保护法》的有关规定予以处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d947b7882b46_46 := inBand 1000000 5000000
theorem rule_d947b7882b46_46 (fen : Nat) :
    check_d947b7882b46_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d947b7882b46_46 999999, check_d947b7882b46_46 1000000, check_d947b7882b46_46 5000000, check_d947b7882b46_46 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文
第四十八条　违反本办法第三十三条规定，伪造、涂改、冒用取水许可证的，由县级以上人民政府水行政主管部门责令改正，没收违法所得和非法财物，并处二万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本办法第三十四条规定，未安装取水计量设施的，由县级以上人民政府水行政主管部门责令限期安装，并按照日最大取水能力计算的取水量计征相关费用，处五千元以上二万元以下罚款，其中地下水取水工程未安装计量设施的，处十万元以上五十万元以下罚款；情节严重的，吊销取水许可证。
违反本办法第三十六条规定，不执行审批机关作出的取水核减或者限制决定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，处二万元以上十万元以下罚款；逾期拒不改正或者情节严重的，吊销取水许可证。
违反本办法第四十条规定，拒绝接受监督检查或者弄虚作假的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，处五千元以上二万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_d947b7882b46_48 := inBand 10000000 50000000
theorem rule_d947b7882b46_48 (fen : Nat) :
    check_d947b7882b46_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d947b7882b46_48 9999999, check_d947b7882b46_48 10000000, check_d947b7882b46_48 50000000, check_d947b7882b46_48 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文
第三十七条　违反本办法第二十四条第三款规定，携带炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的装置、器具、有毒物质进入禁渔区的，由县级以上人民政府渔业行政主管部门没收装置、器具、有毒物质，并处一千元以上五千元以下罚款。
违反本办法第二十五条第二款规定，在禁渔区、禁渔期垂钓的，由县级以上人民政府渔业行政主管部门没收渔获物，可以并处二百元罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_8d566647e2ed_37 := inBand 100000 500000
theorem rule_8d566647e2ed_37 (fen : Nat) :
    check_8d566647e2ed_37 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_8d566647e2ed_37 99999, check_8d566647e2ed_37 100000, check_8d566647e2ed_37 500000, check_8d566647e2ed_37 500001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文
第十五条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏湿地及其生态功能的行为：」
-/
def check_cfc8f1578083_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cfc8f1578083_15 (x1 x2 x3 x4 x5 : Bool) :
    check_cfc8f1578083_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cfc8f1578083_15, and_assoc]
example : (check_cfc8f1578083_15 false false false false false, check_cfc8f1578083_15 false false false false true, check_cfc8f1578083_15 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文
第九条　在烟叶收购中禁止下列行为：
（一）压级压价收购烟叶；
（二）拒收合同约定的种植面积生产的烟叶；
（三）拖欠烟叶收购货款；
（四）包庇、纵容非法收购烟叶，为非法收购烟叶提供便利条件。
禁止行为 · 「在烟叶收购中禁止下列行为：」
-/
def check_88171c16cdfe_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_88171c16cdfe_9 (x1 x2 x3 x4 : Bool) :
    check_88171c16cdfe_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_88171c16cdfe_9, and_assoc]
example : (check_88171c16cdfe_9 false false false false, check_88171c16cdfe_9 false false false true, check_88171c16cdfe_9 true false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文
第十八条　在烟草专卖品的生产经营中禁止下列行为：
（一）生产、销售假冒伪劣烟草专卖品；
（二）销售走私烟草专卖品；
（三）为走私烟草专卖品或者生产、销售假冒伪劣烟草专卖品提供设备、场所、资金、帐户、运输工具等便利条件；
（四）以经营为目的，非法收购卷烟、雪茄烟。
禁止行为 · 「在烟草专卖品的生产经营中禁止下列行为：」
-/
def check_88171c16cdfe_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_88171c16cdfe_18 (x1 x2 x3 x4 : Bool) :
    check_88171c16cdfe_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_88171c16cdfe_18, and_assoc]
example : (check_88171c16cdfe_18 false false false false, check_88171c16cdfe_18 false false false true, check_88171c16cdfe_18 true false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文
第二十三条　本办法自2026年6月1日起施行。
施行日 · 「本办法自2026年6月1日起施行。」
-/
def check_b50419df9aef_23 := reached 20260601
theorem rule_b50419df9aef_23 (d : Nat) (h : check_b50419df9aef_23 d) (later : Nat) (le : d ≤ later) :
    check_b50419df9aef_23 later := reached_later h le
example : ¬ check_b50419df9aef_23 20260531 ∧ check_b50419df9aef_23 20260601 := by
  unfold check_b50419df9aef_23 reached
  decide

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文
第二十八条　规划编制机关违反本办法规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未组织环境影响评价的；
（二）组织环境影响评价时弄虚作假或者有失职行为，造成环境影响评价严重失实的；
（三）对已经批准的规划在实施范围、适用期限、规模、结构和布局等方面进行重大调整或者修订后，未依法重新或者补充进行规划环境影响评价的；
（四）未按照要求组织规划环境影响的跟踪评价，在组织跟踪评价时弄虚作假或者有失职行为造成跟踪评价严重失实，或者未落实改进措施的。
任一情形 · 「规划编制机关违反本办法规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_ae52862f7280_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ae52862f7280_28 (x1 x2 x3 x4 : Bool) :
    check_ae52862f7280_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ae52862f7280_28, and_assoc]
example : (check_ae52862f7280_28 false false false false, check_ae52862f7280_28 false false false true, check_ae52862f7280_28 true false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文
第二十九条　规划审批机关有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）对依法应当编写有关环境影响的篇章或者说明而未编写的规划草案，依法应当附送环境影响报告书和审查意见而未附送的专项规划草案，违法予以批准的；
（二）未采纳环境影响报告书结论和审查意见，且未书面说明理由的。
任一情形 · 「规划审批机关有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_ae52862f7280_29 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ae52862f7280_29 (x1 x2 : Bool) :
    check_ae52862f7280_29 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ae52862f7280_29]
example : (check_ae52862f7280_29 false false, check_ae52862f7280_29 false true, check_ae52862f7280_29 true false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文
第三十三条　本办法自2024年10月1日起施行。
施行日 · 「本办法自2024年10月1日起施行。」
-/
def check_ae52862f7280_33 := reached 20241001
theorem rule_ae52862f7280_33 (d : Nat) (h : check_ae52862f7280_33 d) (later : Nat) (le : d ≤ later) :
    check_ae52862f7280_33 later := reached_later h le
example : ¬ check_ae52862f7280_33 20240930 ∧ check_ae52862f7280_33 20241001 := by
  unfold check_ae52862f7280_33 reached
  decide

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文
第三十二条　自然灾害或者重大突发性紧急情况可能严重危及电力设施安全的，电力企业或者其他电力设施所有人可以先行采取必要的应急措施，防止和减少电力事故危害，在二十四小时内告知有关利害关系人。
因林木危及电力设施安全可能造成电力供应中断，需要采取应急措施的，应当在紧急情况结束之日起三十日内向林业或者城市绿化部门报告采伐林木的情况。
日数余量 · 「三十日内」
-/
def check_b06286f3bb1d_32 := remaining .day 30
theorem rule_b06286f3bb1d_32 (used : Nat) :
    (∃ r : Int, check_b06286f3bb1d_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b06286f3bb1d_32 .day 29, check_b06286f3bb1d_32 .day 30, check_b06286f3bb1d_32 .day 31, check_b06286f3bb1d_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文
第四十二条　供电企业应当执行国家电价政策，不得擅自设立收费项目或者变更收费标准。
供用电双方可以协商选择抄表付费、预购电、预存电费、分期结算等方式缴纳电费。
供电企业收到电力用户对电费收取的异议后，应当尽快核实，并在五个工作日内答复电力用户。异议成立的，供电企业应当及时返还多收的电费。逾期不答复或者电力用户对答复有异议的，电力用户可以向价格管理部门投诉。
工作日数余量 · 「五个工作日内」
-/
def check_b06286f3bb1d_42 := remaining .workday 5
theorem rule_b06286f3bb1d_42 (used : Nat) :
    (∃ r : Int, check_b06286f3bb1d_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b06286f3bb1d_42 .workday 4, check_b06286f3bb1d_42 .workday 5, check_b06286f3bb1d_42 .workday 6, check_b06286f3bb1d_42 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文
第六十三条　本办法自2023年3月1日起施行。
施行日 · 「本办法自2023年3月1日起施行。」
-/
def check_b06286f3bb1d_63 := reached 20230301
theorem rule_b06286f3bb1d_63 (d : Nat) (h : check_b06286f3bb1d_63 d) (later : Nat) (le : d ≤ later) :
    check_b06286f3bb1d_63 later := reached_later h le
example : ¬ check_b06286f3bb1d_63 20230228 ∧ check_b06286f3bb1d_63 20230301 := by
  unfold check_b06286f3bb1d_63 reached
  decide

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文
第四十一条　事故调查一般应在20日内完成，特殊情况不超过60日。劳动行政主管部门应在接到《事故处理意见报告书》后30日内予以批复，必要时，由省劳动行政主管部门在报请省人民政府同意后批复。
事故调查所需费用由事故发生单位承担。
日数余量 · 「20日内」
-/
def check_f641ea2e23fc_41 := remaining .day 20
theorem rule_f641ea2e23fc_41 (used : Nat) :
    (∃ r : Int, check_f641ea2e23fc_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f641ea2e23fc_41 .day 19, check_f641ea2e23fc_41 .day 20, check_f641ea2e23fc_41 .day 21, check_f641ea2e23fc_41 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文
第三十五条　本办法自2025年10月1日起施行。
施行日 · 「本办法自2025年10月1日起施行。」
-/
def check_6af9ac4b316a_35 := reached 20251001
theorem rule_6af9ac4b316a_35 (d : Nat) (h : check_6af9ac4b316a_35 d) (later : Nat) (le : d ≤ later) :
    check_6af9ac4b316a_35 later := reached_later h le
example : ¬ check_6af9ac4b316a_35 20250930 ∧ check_6af9ac4b316a_35 20251001 := by
  unfold check_6af9ac4b316a_35 reached
  decide

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文
第二十四条　本办法自2024年12月1日起施行。
施行日 · 「本办法自2024年12月1日起施行。」
-/
def check_91d7f8d04b25_24 := reached 20241201
theorem rule_91d7f8d04b25_24 (d : Nat) (h : check_91d7f8d04b25_24 d) (later : Nat) (le : d ≤ later) :
    check_91d7f8d04b25_24 later := reached_later h le
example : ¬ check_91d7f8d04b25_24 20241130 ∧ check_91d7f8d04b25_24 20241201 := by
  unfold check_91d7f8d04b25_24 reached
  decide

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文
第九条　各级人民政府、县级以上人民政府统计机构和有关部门以及各单位的负责人，不得有下列行为：
（一）自行修改统计机构和统计人员依法搜集、整理的统计资料；
（二）以任何方式要求统计机构、统计人员及其他机构、人员伪造、篡改统计资料；
（三）明示、暗示下级单位及其人员或者统计调查对象填报虚假统计数据；
（四）向统计调查对象分解统计数据任务；
（五）对依法履行职责或者拒绝、抵制统计违法行为的单位和个人打击报复；
（六）其他统计造假、弄虚作假行为。
禁止行为 · 「各级人民政府、县级以上人民政府统计机构和有关部门以及各单位的负责人，不得有下列行为：」
-/
def check_dcaaf31cb32e_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_dcaaf31cb32e_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_dcaaf31cb32e_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_dcaaf31cb32e_9, and_assoc]
example : (check_dcaaf31cb32e_9 false false false false false false, check_dcaaf31cb32e_9 false false false false false true, check_dcaaf31cb32e_9 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文
第三十八条　养老机构不得有下列行为：
（一）未建立入院评估制度或者未按照规定开展评估活动；
（二）未与老年人或者其代理人签订服务协议，或者未按照协议约定提供服务；
（三）未按照国家和省有关标准和规定开展服务；
（四）工作人员的资格不符合规定；
（五）利用养老机构的房屋、场地、设施开展与养老服务宗旨无关的活动；
（六）未按照规定预防和处置突发事件；
（七）歧视、恐吓、欺骗、侮辱、虐待、遗弃老年人或者以其他方式侵犯老年人合法权益；
（八）向负责监督检查的民政部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况的真实材料；
（九）法律、法规规定的其他违法行为。
禁止行为 · 「养老机构不得有下列行为：」
-/
def check_c7d8836680aa_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c7d8836680aa_38 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c7d8836680aa_38 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c7d8836680aa_38, and_assoc]
example : (check_c7d8836680aa_38 false false false false false false false false false, check_c7d8836680aa_38 false false false false false false false false true, check_c7d8836680aa_38 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文
第七十三条　本办法自2024年7月1日起施行。
施行日 · 「本办法自2024年7月1日起施行。」
-/
def check_c7d8836680aa_73 := reached 20240701
theorem rule_c7d8836680aa_73 (d : Nat) (h : check_c7d8836680aa_73 d) (later : Nat) (le : d ≤ later) :
    check_c7d8836680aa_73 later := reached_later h le
example : ¬ check_c7d8836680aa_73 20240630 ∧ check_c7d8836680aa_73 20240701 := by
  unfold check_c7d8836680aa_73 reached
  decide

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文
第二十四条　禁止下列危害航道通航安全的行为：
（一）在航道内设置渔具或者水产养殖设施的；
（二）在航道和航道保护范围内倾倒砂石、泥土、垃圾以及其他废弃物的；
（三）在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上加油、船舶维修、捕鱼等，影响通航建筑物正常运行的；
（四）危害航道设施安全的；
（五）其他危害航道通航安全的行为。
禁止行为 · 「禁止下列危害航道通航安全的行为：」
-/
def check_b3248b2e4633_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b3248b2e4633_24 (x1 x2 x3 x4 x5 : Bool) :
    check_b3248b2e4633_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b3248b2e4633_24, and_assoc]
example : (check_b3248b2e4633_24 false false false false false, check_b3248b2e4633_24 false false false false true, check_b3248b2e4633_24 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文
第二十五条　有下列情形之一的，县级以上人民政府交通运输主管部门应当及时发布航道通告：
（一）航道实际尺度达不到航道维护尺度的；
（二）航道养护作业影响船舶正常航行或者需要限制船舶航行的；
（三）通航建筑物不能正常运行的；
（四）其他不符合保证船舶通航安全要求的情形。
任一情形 · 「有下列情形之一的，县级以上人民政府交通运输主管部门应当及时发布航道通告：」
-/
def check_b3248b2e4633_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b3248b2e4633_25 (x1 x2 x3 x4 : Bool) :
    check_b3248b2e4633_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b3248b2e4633_25, and_assoc]
example : (check_b3248b2e4633_25 false false false false, check_b3248b2e4633_25 false false false true, check_b3248b2e4633_25 true false false false) =
    (false, true, true) := by decide

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文
第三十三条　本办法自2025年6月1日起施行。
施行日 · 「本办法自2025年6月1日起施行。」
-/
def check_b3248b2e4633_33 := reached 20250601
theorem rule_b3248b2e4633_33 (d : Nat) (h : check_b3248b2e4633_33 d) (later : Nat) (le : d ≤ later) :
    check_b3248b2e4633_33 later := reached_later h le
example : ¬ check_b3248b2e4633_33 20250531 ∧ check_b3248b2e4633_33 20250601 := by
  unfold check_b3248b2e4633_33 reached
  decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第六十四条　机动车驾驶人有下列行为之一的，处二百元罚款：\
（一）故意遮挡、污损或者未按规定安装机动车号牌的；
（二）重型、中型载货汽车及其挂车的车身或者车厢后部未按规定喷涂放大的牌号，或者放大的牌号不清晰的；
（三）载货汽车、挂车，未按规定粘贴车身反光标识的；
（四）载货汽车、挂车，未按规定安装侧面及后下部防护装置的；
（五）未放置机动车检验合格标志、保险标志的；
（六）重型载货汽车进入有明确标示禁止通行的高架桥等道路的；
（七）逆向行驶的；\
（八）违反交通信号规定的；\
（九）违反规定超车、会车、倒车的；
（十）未按规定安装、使用行驶记录仪的；
（十一）连续驾驶机动车超过四小时未停车休息或者停车休息时间少于二十分钟的；\
（十二）驾驶证丢失、损毁、超过有效期或者被依法扣留、暂扣期间以及道路交通安全违法行为累积记分分值达到十二分，仍驾驶机动车的；\
（十三）服用国家管制的精神药品、麻醉药品或者患有妨碍安全驾驶的疾病仍继续驾驶的；
（十四）违反规定运载危险物品的；\
（十五）未取得机动车号牌或者临时通行牌证逾期仍上道路行驶的；
（十六）发生轻微财产损失的交通事故，依法应当自行撤离现场而未撤离，造成交通堵塞的。
运输单位的驾驶人驾驶营运载客汽车、危险货物运输车辆、重型载货汽车、半挂牵引车，有前款第十一项所列行为，经处罚未改正的，对运输单位直接负责的主管人员处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_aef7a980b8d3_64 := inBand 200000 500000
theorem rule_aef7a980b8d3_64 (fen : Nat) :
    check_aef7a980b8d3_64 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_aef7a980b8d3_64 199999, check_aef7a980b8d3_64 200000, check_aef7a980b8d3_64 500000, check_aef7a980b8d3_64 500001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第七十二条　机动车驾驶人违反交通管制的规定强行通行，不听劝阻的，处五百元以上一千元以下罚款；情节严重的，处一千元以上二千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_aef7a980b8d3_72 := inBand 50000 100000
theorem rule_aef7a980b8d3_72 (fen : Nat) :
    check_aef7a980b8d3_72 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_aef7a980b8d3_72 49999, check_aef7a980b8d3_72 50000, check_aef7a980b8d3_72 100000, check_aef7a980b8d3_72 100001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第七十五条　非法拦截、扣留机动车辆，不听劝阻，造成交通严重阻塞或者较大财产损失的，处五百元以上一千元以下罚款；情节严重的，处一千元以上二千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_aef7a980b8d3_75 := inBand 50000 100000
theorem rule_aef7a980b8d3_75 (fen : Nat) :
    check_aef7a980b8d3_75 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_aef7a980b8d3_75 49999, check_aef7a980b8d3_75 50000, check_aef7a980b8d3_75 100000, check_aef7a980b8d3_75 100001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第七十六条　故意损毁、移动、涂改交通设施，造成危害后果的，处五百元以上一千元以下罚款；情节严重，尚不构成犯罪的，处一千元以上二千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_aef7a980b8d3_76 := inBand 50000 100000
theorem rule_aef7a980b8d3_76 (fen : Nat) :
    check_aef7a980b8d3_76 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_aef7a980b8d3_76 49999, check_aef7a980b8d3_76 50000, check_aef7a980b8d3_76 100000, check_aef7a980b8d3_76 100001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第七十七条　在道路两侧及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距的，由公安机关交通管理部门责令行为人排除妨碍。拒不执行的，处五百元以上一千元以下罚款；情节严重的，处一千元以上二千元以下罚款，并强制排除妨碍，所需费用由行为人负担。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_aef7a980b8d3_77 := inBand 50000 100000
theorem rule_aef7a980b8d3_77 (fen : Nat) :
    check_aef7a980b8d3_77 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_aef7a980b8d3_77 49999, check_aef7a980b8d3_77 50000, check_aef7a980b8d3_77 100000, check_aef7a980b8d3_77 100001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第八十一条　非法安装警报器、标志灯具的，处五百元罚款；情节严重的，处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_aef7a980b8d3_81 := inBand 100000 200000
theorem rule_aef7a980b8d3_81 (fen : Nat) :
    check_aef7a980b8d3_81 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_aef7a980b8d3_81 99999, check_aef7a980b8d3_81 100000, check_aef7a980b8d3_81 200000, check_aef7a980b8d3_81 200001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第八十七条　本办法自2006年1月1日起施行。
施行日 · 「本办法自2006年1月1日起施行。」
-/
def check_aef7a980b8d3_87 := reached 20060101
theorem rule_aef7a980b8d3_87 (d : Nat) (h : check_aef7a980b8d3_87 d) (later : Nat) (le : d ≤ later) :
    check_aef7a980b8d3_87 later := reached_later h le
example : ¬ check_aef7a980b8d3_87 20051231 ∧ check_aef7a980b8d3_87 20060101 := by
  unfold check_aef7a980b8d3_87 reached
  decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文
第三十九条　违反本办法第二十九条第一款规定，食用野生动物的，由县级以上人民政府野生动物保护主管部门或者市场监督管理部门按照职责分工责令停止违法行为，没收野生动物，并处野生动物价值二倍以上十倍以下的罚款。
违反本办法第二十九条第二款规定，以食用为目的，运输、携带、寄递国家重点保护野生动物及其制品的，由县级以上人民政府野生动物保护主管部门没收野生动物及其制品和违法所得，并处野生动物及其制品价值二倍以上十倍以下的罚款。
违反本办法第二十九条第二款规定，以食用为目的，非法购买省重点保护和有重要生态、科学、社会价值的陆生野生动物以及其他陆生野生动物及其制品的，由县级以上人民政府野生动物保护主管部门或者市场监督管理部门按照职责分工没收野生动物及其制品，并处野生动物及其制品价值一倍以上五倍以下的罚款。
违反本办法第二十九条第二款规定，以食用为目的，猎捕本办法规定的国家重点保护的陆生、水生野生动物和省重点保护的陆生、水生野生动物以及有重要生态、科学、社会价值的陆生野生动物以外的其他陆生野生动物的，由县级以上人民政府野生动物保护主管部门或者有关保护区域管理机构按照职责分工没收猎获物、猎捕工具和违法所得，并处猎获物价值一倍以上五倍以下的罚款；没有猎获物的，并处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_ef072dd92fd9_39 := inBand 200000 1000000
theorem rule_ef072dd92fd9_39 (fen : Nat) :
    check_ef072dd92fd9_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ef072dd92fd9_39 199999, check_ef072dd92fd9_39 200000, check_ef072dd92fd9_39 1000000, check_ef072dd92fd9_39 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文
第四十五条　从事家庭教育指导服务的机构有下列情形之一的，按照管理权限由有关主管部门责令改正，依法处理：
（一）未依法登记，擅自从事家庭教育活动的；
（二）违反有关规定收取家庭教育服务费用的；
（三）作虚假宣传或者宣传迷信、暴力、欺诈、色情等非法内容的；
（四）泄露未成年人及其家庭隐私或者其他个人信息的；
（五）其他侵害未成年人合法权益的情形。
任一情形 · 「从事家庭教育指导服务的机构有下列情形之一的，按照管理权限由有关主管部门责令改正，依法处理：」
-/
def check_129b2d25c469_45 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_129b2d25c469_45 (x1 x2 x3 x4 x5 : Bool) :
    check_129b2d25c469_45 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_129b2d25c469_45, and_assoc]
example : (check_129b2d25c469_45 false false false false false, check_129b2d25c469_45 false false false false true, check_129b2d25c469_45 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文
第四十六条　幼儿园、中小学等学校有下列情形之一的，由其主管部门责令改正，依法处理：
（一）设立的家长学校和家长委员会未按照要求开展家庭教育指导工作的；
（二）违反有关规定收取家庭教育指导费用的；
（三）在实施家庭教育指导活动中，不适当增加学生家长负担的；
（四）其他不履行或者不适当履行家庭教育指导工作职责的情形。
任一情形 · 「幼儿园、中小学等学校有下列情形之一的，由其主管部门责令改正，依法处理：」
-/
def check_129b2d25c469_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_129b2d25c469_46 (x1 x2 x3 x4 : Bool) :
    check_129b2d25c469_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_129b2d25c469_46, and_assoc]
example : (check_129b2d25c469_46 false false false false, check_129b2d25c469_46 false false false true, check_129b2d25c469_46 true false false false) =
    (false, true, true) := by decide

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文
第四十七条　负有家庭教育工作职责的政府部门、机构和组织违反本条例规定，有下列情形之一的，由有关机关或者主管单位责令改正，依法对直接负责的主管人员和其他责任人员给予处分：
（一）不履行家庭教育工作职责的；
（二）截留、挤占、挪用或者虚报、冒领家庭教育工作经费的；
（三）违反本条例第三十一条规定不及时救助的；
（四）其他滥用职权、玩忽职守或者徇私舞弊的情形。
任一情形 · 「负有家庭教育工作职责的政府部门、机构和组织违反本条例规定，有下列情形之一的，由有关机关或者主管单位责令改正，依法对直接负责的主管人员和其他责任人员给予处分：」
-/
def check_129b2d25c469_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_129b2d25c469_47 (x1 x2 x3 x4 : Bool) :
    check_129b2d25c469_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_129b2d25c469_47, and_assoc]
example : (check_129b2d25c469_47 false false false false, check_129b2d25c469_47 false false false true, check_129b2d25c469_47 true false false false) =
    (false, true, true) := by decide

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文
第三十四条　本条例自2010年1月1日起施行。
施行日 · 「本条例自2010年1月1日起施行。」
-/
def check_0eb8de38e23c_34 := reached 20100101
theorem rule_0eb8de38e23c_34 (d : Nat) (h : check_0eb8de38e23c_34 d) (later : Nat) (le : d ≤ later) :
    check_0eb8de38e23c_34 later := reached_later h le
example : ¬ check_0eb8de38e23c_34 20091231 ∧ check_0eb8de38e23c_34 20100101 := by
  unfold check_0eb8de38e23c_34 reached
  decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文
第十九条　工会劳动法律监督委员会接到对用人单位违反劳动法律法规的投诉或者举报，应当进行登记，及时办理。经审查，投诉或者举报事项不属于工会劳动法律监督范围或者已经进入行政执法、仲裁、诉讼程序的，工会劳动法律监督委员会不予受理，并于接到投诉或者举报之日起五个工作日内告知实名投诉人或者举报人。投诉或者举报事项属于工会劳动法律监督范围的，应当开展调查，并于接到投诉或者举报之日起三十个工作日内完成调查。
工作日数余量 · 「五个工作日内」
-/
def check_eb2a0b9854ef_19 := remaining .workday 5
theorem rule_eb2a0b9854ef_19 (used : Nat) :
    (∃ r : Int, check_eb2a0b9854ef_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_eb2a0b9854ef_19 .workday 4, check_eb2a0b9854ef_19 .workday 5, check_eb2a0b9854ef_19 .workday 6, check_eb2a0b9854ef_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文
第二十三条　县级以上人民政府人力资源社会保障等有关部门在收到《工会劳动法律监督建议书》后，应当依法处理，并在办结后十五个工作日内向发出建议书的工会反馈调查处理结果。
工作日数余量 · 「十五个工作日内」
-/
def check_eb2a0b9854ef_23 := remaining .workday 15
theorem rule_eb2a0b9854ef_23 (used : Nat) :
    (∃ r : Int, check_eb2a0b9854ef_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_eb2a0b9854ef_23 .workday 14, check_eb2a0b9854ef_23 .workday 15, check_eb2a0b9854ef_23 .workday 16, check_eb2a0b9854ef_23 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文
第二十五条　用人单位违反本条例规定，有下列情形之一的，由县级以上人民政府人力资源社会保障部门责令改正，依法进行处理：
（一）拒绝或者阻挠工会劳动法律监督的；
（二）无正当理由拒绝向工会及其劳动法律监督委员会或工会劳动法律监督员提供相关资料的；
（三）提供虚假资料或者隐匿、毁灭资料的。
任一情形 · 「用人单位违反本条例规定，有下列情形之一的，由县级以上人民政府人力资源社会保障部门责令改正，依法进行处理：」
-/
def check_eb2a0b9854ef_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_eb2a0b9854ef_25 (x1 x2 x3 : Bool) :
    check_eb2a0b9854ef_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_eb2a0b9854ef_25, and_assoc]
example : (check_eb2a0b9854ef_25 false false false, check_eb2a0b9854ef_25 false false true, check_eb2a0b9854ef_25 true false false) =
    (false, true, true) := by decide

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文
第四十四条　违反本条例第二十七条第一款规定，未经批准，擅自占用或者挖掘城市道路的，由市政设施主管部门责令限期改正，对单位可以处五千元以上二万元以下的罚款，对个人可以处一千元以上五千元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_e721475e534e_44 := inBand 500000 2000000
theorem rule_e721475e534e_44 (fen : Nat) :
    check_e721475e534e_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e721475e534e_44 499999, check_e721475e534e_44 500000, check_e721475e534e_44 2000000, check_e721475e534e_44 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文
第四十五条　违反本条例第三十条规定，擅自在城市桥梁、路灯上设置广告牌或者其它悬挂物，或者依附于城市道路敷设管线、杆线的，由市政设施主管部门或者其他有关部门责令限期改正，对单位可以处二千元以上一万元以下罚款，对个人可以处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e721475e534e_45 := inBand 200000 1000000
theorem rule_e721475e534e_45 (fen : Nat) :
    check_e721475e534e_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e721475e534e_45 199999, check_e721475e534e_45 200000, check_e721475e534e_45 1000000, check_e721475e534e_45 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文
第四十九条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_e721475e534e_49 := reached 20231201
theorem rule_e721475e534e_49 (d : Nat) (h : check_e721475e534e_49 d) (later : Nat) (le : d ≤ later) :
    check_e721475e534e_49 later := reached_later h le
example : ¬ check_e721475e534e_49 20231130 ∧ check_e721475e534e_49 20231201 := by
  unfold check_e721475e534e_49 reached
  decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文
第三十六条　违反本条例第八条、第十三条、第二十二条、第二十四条、第二十六条规定，有下列行为之一的，由县级以上人民政府广播电视行政部门责令停止违法活动，给予警告，没收违法所得，可以并处五千元以上二万元以下罚款；情节严重的，由原审批机关吊销许可证：
（一）未经批准，擅自变更台名、台标、节目设置范围或者节目套数的；
（二）出租、转让播出时段的；
（三）出租、转让频率、频段的；
（四）播放未取得制作经营许可的单位制作的广播电视节目的；
（五）播放未取得发行许可的电视剧、动画片的；
（六）播放、转播节目违反国家规定的；
（七）播放的商业广告超过国家规定时间的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a6fb4b4326b4_36 := inBand 500000 2000000
theorem rule_a6fb4b4326b4_36 (fen : Nat) :
    check_a6fb4b4326b4_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a6fb4b4326b4_36 499999, check_a6fb4b4326b4_36 500000, check_a6fb4b4326b4_36 2000000, check_a6fb4b4326b4_36 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文
第三十七条　违反本条例第十条规定，有下列行为之一的，由县级以上人民政府广播电视行政部门责令改正，给予警告，没收违法所得，可以并处五千元以上二万元以下罚款：
（一）将广播电视站改称广播电台、电视台的；
（二）将广播电视站出租、转让、承包给其他单位和个人的。
任一情形 · 「违反本条例第十条规定，有下列行为之一的，由县级以上人民政府广播电视行政部门责令改正，给予警告，没收违法所得，可以并处五千元以上二万元以下罚款：」
-/
def check_a6fb4b4326b4_37 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a6fb4b4326b4_37 (x1 x2 : Bool) :
    check_a6fb4b4326b4_37 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a6fb4b4326b4_37]
example : (check_a6fb4b4326b4_37 false false, check_a6fb4b4326b4_37 false true, check_a6fb4b4326b4_37 true false) =
    (false, true, true) := by decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文
第三十八条　违反本条例第十四条规定，拒绝向广播电视行政部门设立的监测机构提供所传送节目的完整信号，或者干扰、阻碍监测活动的，由县级以上人民政府广播电视行政部门责令改正，给予警告，可以并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a6fb4b4326b4_38 := inBand 500000 2000000
theorem rule_a6fb4b4326b4_38 (fen : Nat) :
    check_a6fb4b4326b4_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a6fb4b4326b4_38 499999, check_a6fb4b4326b4_38 500000, check_a6fb4b4326b4_38 2000000, check_a6fb4b4326b4_38 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文
第三十九条　违反本条例第十八条规定，有线广播电视网络运营单位未按照规定履行故障排除义务的，由县级以上人民政府广播电视行政部门给予警告，责令立即排除故障，可以并处五千元以上二万元以下罚款，对主管人员和直接责任人员可以给予处分；情节严重的，由原批准机关吊销许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a6fb4b4326b4_39 := inBand 500000 2000000
theorem rule_a6fb4b4326b4_39 (fen : Nat) :
    check_a6fb4b4326b4_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a6fb4b4326b4_39 499999, check_a6fb4b4326b4_39 500000, check_a6fb4b4326b4_39 2000000, check_a6fb4b4326b4_39 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文
第四十一条　违反本条例第二十七条规定，擅自从事互联网视听节目服务的，由县级以上人民政府广播电视行政部门责令改正，给予警告，可以并处一万元以上三万元以下罚款；情节严重的，没收其从事违法活动的设备，并处投资总额一倍以上二倍以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a6fb4b4326b4_41 := inBand 1000000 3000000
theorem rule_a6fb4b4326b4_41 (fen : Nat) :
    check_a6fb4b4326b4_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a6fb4b4326b4_41 999999, check_a6fb4b4326b4_41 1000000, check_a6fb4b4326b4_41 3000000, check_a6fb4b4326b4_41 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文
第四十三条　违反本条例第三十五条规定，侵占、哄抢、私分、截留、破坏广播电视设施以及危害广播电视安全播放的，由县级以上人民政府广播电视行政部门责令停止违法活动；造成损失的，依法赔偿损失；情节严重，未构成犯罪的，并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_a6fb4b4326b4_43 := inBand 2000000 5000000
theorem rule_a6fb4b4326b4_43 (fen : Nat) :
    check_a6fb4b4326b4_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_a6fb4b4326b4_43 1999999, check_a6fb4b4326b4_43 2000000, check_a6fb4b4326b4_43 5000000, check_a6fb4b4326b4_43 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文
第四十四条　违反本条例规定，有下列行为之一，未构成犯罪的，由广播电视行政部门或者行政监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按国家规定的节目设置范围开办节目的；
（二）未履行对有线广播电视网络运营单位的服务质量和经营活动进行监督检查职责的；
（三）播放、转播节目违反国家规定的；
（四）播放虚假新闻和有偿新闻的；
（五）其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「违反本条例规定，有下列行为之一，未构成犯罪的，由广播电视行政部门或者行政监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_a6fb4b4326b4_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a6fb4b4326b4_44 (x1 x2 x3 x4 x5 : Bool) :
    check_a6fb4b4326b4_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a6fb4b4326b4_44, and_assoc]
example : (check_a6fb4b4326b4_44 false false false false false, check_a6fb4b4326b4_44 false false false false true, check_a6fb4b4326b4_44 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文
第十五条　建设工程总承包、勘察、设计、施工、设备采购的发包，应当具备下列条件：
（一）发包单位为法人、非法人组织或者自然人；
（二）有满足发包所需的文件和资料；
（三）建设资金来源已经落实，建设单位能够提供建设资金落实承诺书。
全部条件 · 「建设工程总承包、勘察、设计、施工、设备采购的发包，应当具备下列条件：」
-/
def check_7e4076edc1b0_15 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_7e4076edc1b0_15 (x1 x2 x3 : Bool) :
    check_7e4076edc1b0_15 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_7e4076edc1b0_15, and_assoc]
example : (check_7e4076edc1b0_15 true true true, check_7e4076edc1b0_15 true true false, check_7e4076edc1b0_15 false true true) =
    (true, false, false) := by decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文
第五十条　各级人民政府、县级以上人民政府住房城乡建设主管部门和其他有关部门的工作人员违反本条例规定，有下列情形之一的，依法给予处分：
（一）违法实施行政许可或者行政处罚的；
（二）违法干预建设工程发包和承包的；
（三）发现建设单位未依法取得施工许可证擅自施工，施工单位未依法取得安全生产许可证擅自施工，不依法处理的；
（四）对发现的转包、违法分包行为，不及时查处的；
（五）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「各级人民政府、县级以上人民政府住房城乡建设主管部门和其他有关部门的工作人员违反本条例规定，有下列情形之一的，依法给予处分：」
-/
def check_7e4076edc1b0_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7e4076edc1b0_50 (x1 x2 x3 x4 x5 : Bool) :
    check_7e4076edc1b0_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7e4076edc1b0_50, and_assoc]
example : (check_7e4076edc1b0_50 false false false false false, check_7e4076edc1b0_50 false false false false true, check_7e4076edc1b0_50 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文
第二十三条　工程造价咨询企业不得有下列行为：
（一）同时接受招标人和投标人，或者两个以上投标人对同一工程项目的工程造价咨询业务；
（二）转包承接的工程造价咨询业务；
（三）以给予回扣、低于成本收费等方式承接业务；
（四）出具有虚假记载、误导性陈述的建设工程造价成果文件；
（五）法律、法规禁止的其他行为。
禁止行为 · 「工程造价咨询企业不得有下列行为：」
-/
def check_49976b2cb930_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_49976b2cb930_23 (x1 x2 x3 x4 x5 : Bool) :
    check_49976b2cb930_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_49976b2cb930_23, and_assoc]
example : (check_49976b2cb930_23 false false false false false, check_49976b2cb930_23 false false false false true, check_49976b2cb930_23 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文
第二十四条　工程造价专业人员不得有下列行为：
（一）出租、出借、转让注册证书；
（二）以个人名义承接工程造价咨询业务；
（三）允许他人以自己名义从事工程造价咨询业务；
（四）同时在两个或者两个以上单位执业；
（五）签署有虚假记载、误导性陈述的建设工程造价成果文件；
（六）法律、法规禁止的其他行为。
禁止行为 · 「工程造价专业人员不得有下列行为：」
-/
def check_49976b2cb930_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_49976b2cb930_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_49976b2cb930_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_49976b2cb930_24, and_assoc]
example : (check_49976b2cb930_24 false false false false false false, check_49976b2cb930_24 false false false false false true, check_49976b2cb930_24 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文
第三十一条　工程造价咨询企业违反本条例规定，有第二十三条规定行为之一的，由县级以上人民政府建设主管部门责令改正，没收违法所得，并处以违法所得三倍以下且不低于五万元的罚款；没有违法所得的，处以三万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_49976b2cb930_31 := inBand 3000000 5000000
theorem rule_49976b2cb930_31 (fen : Nat) :
    check_49976b2cb930_31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_49976b2cb930_31 2999999, check_49976b2cb930_31 3000000, check_49976b2cb930_31 5000000, check_49976b2cb930_31 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文
第三十二条　工程造价专业人员违反本条例规定，有第二十四条规定行为之一的，由县级以上人民政府建设主管部门责令改正，没收违法所得，并处以违法所得三倍以下且不低于一万元的罚款；没有违法所得的，处以五千元以上一万元以下的罚款；情节严重的，报请颁发注册证书的单位注销注册证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_49976b2cb930_32 := inBand 500000 1000000
theorem rule_49976b2cb930_32 (fen : Nat) :
    check_49976b2cb930_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_49976b2cb930_32 499999, check_49976b2cb930_32 500000, check_49976b2cb930_32 1000000, check_49976b2cb930_32 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文
第四十条　机关、团体、企业事业组织拒绝完成征兵任务的，阻挠公民履行兵役义务的，或者有其他妨害征兵工作行为的，由县级以上人民政府责令改正，并可以处以二万元以上十万元以下罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，处以警告或者通报批评，并可以处以二千元以上一万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_57076d6f3e8a_40 := inBand 2000000 10000000
theorem rule_57076d6f3e8a_40 (fen : Nat) :
    check_57076d6f3e8a_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_57076d6f3e8a_40 1999999, check_57076d6f3e8a_40 2000000, check_57076d6f3e8a_40 10000000, check_57076d6f3e8a_40 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文
第四十一条　国家工作人员在征兵工作中，有下列行为之一的，依法给予处分：
（一）贪污贿赂的；
（二）滥用职权或者玩忽职守的；
（三）徇私舞弊，将不合格人员征集入伍的；
（四）泄露或者向他人非法提供兵役个人信息的；
（五）其他违反征兵工作规定的行为。
任一情形 · 「国家工作人员在征兵工作中，有下列行为之一的，依法给予处分：」
-/
def check_57076d6f3e8a_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_57076d6f3e8a_41 (x1 x2 x3 x4 x5 : Bool) :
    check_57076d6f3e8a_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_57076d6f3e8a_41, and_assoc]
example : (check_57076d6f3e8a_41 false false false false false, check_57076d6f3e8a_41 false false false false true, check_57076d6f3e8a_41 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文
第四十三条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_57076d6f3e8a_43 := reached 20240201
theorem rule_57076d6f3e8a_43 (d : Nat) (h : check_57076d6f3e8a_43 d) (later : Nat) (le : d ≤ later) :
    check_57076d6f3e8a_43 later := reached_later h le
example : ¬ check_57076d6f3e8a_43 20240131 ∧ check_57076d6f3e8a_43 20240201 := by
  unfold check_57076d6f3e8a_43 reached
  decide

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文
第二十条　志愿者、志愿服务组织、志愿服务对象可以根据需要签订志愿服务协议。
志愿服务有下列情形之一的，志愿者与志愿服务组织、志愿服务组织与志愿服务对象应当签订志愿服务书面协议：
（一）对人身安全、身心健康有较高风险的；
（二）连续三个月以上专门从事志愿服务的；
（三）为大型社会活动提供志愿服务的；
（四）任何一方要求签订协议的；
（五）法律、法规规定应当签订协议的。
任一情形 · 「志愿服务有下列情形之一的，志愿者与志愿服务组织、志愿服务组织与志愿服务对象应当签订志愿服务书面协议：」
-/
def check_66b8747fe55b_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_66b8747fe55b_20 (x1 x2 x3 x4 x5 : Bool) :
    check_66b8747fe55b_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_66b8747fe55b_20, and_assoc]
example : (check_66b8747fe55b_20 false false false false false, check_66b8747fe55b_20 false false false false true, check_66b8747fe55b_20 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文
第九条　技术中介机构应当具备下列条件：
（一）有自己的名称和组织机构；
（二）有固定的场所；
（三）有三人以上的技术经纪人；
（四）有与业务相适应并能独立支配的财产和资金。
全部条件 · 「技术中介机构应当具备下列条件：」
-/
def check_ddacd40fa304_9 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_ddacd40fa304_9 (x1 x2 x3 x4 : Bool) :
    check_ddacd40fa304_9 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_ddacd40fa304_9, and_assoc]
example : (check_ddacd40fa304_9 true true true true, check_ddacd40fa304_9 true true true false, check_ddacd40fa304_9 false true true true) =
    (true, false, false) := by decide

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文
第十七条　    在技术交易活动中，禁止下列行为：
（一）冒充专利技术；
（二）发布虚假广告；
（三）窃取他人技术秘密，侵犯他人合法权益；
（四）以欺诈、胁迫、贿赂等手段签订技术合同；
（五）国家法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_ddacd40fa304_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ddacd40fa304_17 (x1 x2 x3 x4 x5 : Bool) :
    check_ddacd40fa304_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ddacd40fa304_17, and_assoc]
example : (check_ddacd40fa304_17 false false false false false, check_ddacd40fa304_17 false false false false true, check_ddacd40fa304_17 true false false false false) =
    (false, true, true) := by decide

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文
第四十五条　本条例自2025年8月1日起施行。
施行日 · 「本条例自2025年8月1日起施行。」
-/
def check_95cb8e645411_45 := reached 20250801
theorem rule_95cb8e645411_45 (d : Nat) (h : check_95cb8e645411_45 d) (later : Nat) (le : d ≤ later) :
    check_95cb8e645411_45 later := reached_later h le
example : ¬ check_95cb8e645411_45 20250731 ∧ check_95cb8e645411_45 20250801 := by
  unfold check_95cb8e645411_45 reached
  decide

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文
第二十四条　本规定自2022年10月1日起施行。
施行日 · 「本规定自2022年10月1日起施行。」
-/
def check_8762c8b02065_24 := reached 20221001
theorem rule_8762c8b02065_24 (d : Nat) (h : check_8762c8b02065_24 d) (later : Nat) (le : d ≤ later) :
    check_8762c8b02065_24 later := reached_later h le
example : ¬ check_8762c8b02065_24 20220930 ∧ check_8762c8b02065_24 20221001 := by
  unfold check_8762c8b02065_24 reached
  decide

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文
第九条　督学在实施督导活动中有下列情形之一的，应当回避：
（一）系被督导单位工作人员或者从被督导单位离职不满三年的；
（二）与被督导单位主要负责人存在近亲属关系的；
（三）配偶、父母或者子女在被督导单位就业或者就学的；
（四）其他可能影响客观公正实施教育督导情形的。
任一情形 · 「督学在实施督导活动中有下列情形之一的，应当回避：」
-/
def check_96c7bb66ac1e_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_96c7bb66ac1e_9 (x1 x2 x3 x4 : Bool) :
    check_96c7bb66ac1e_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_96c7bb66ac1e_9, and_assoc]
example : (check_96c7bb66ac1e_9 false false false false, check_96c7bb66ac1e_9 false false false true, check_96c7bb66ac1e_9 true false false false) =
    (false, true, true) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第十三条　美术品经营单位、营业性演出场所经营单位、演出经纪机构以外的其他文化经纪单位、营业性艺术培训以及艺术摄影摄像单位，应当在领取营业执照后20日内持营业执照副本到县级以上人民政府文化行政部门备案。
日数余量 · 「20日内」
-/
def check_fe34fe33036a_13 := remaining .day 20
theorem rule_fe34fe33036a_13 (used : Nat) :
    (∃ r : Int, check_fe34fe33036a_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fe34fe33036a_13 .day 19, check_fe34fe33036a_13 .day 20, check_fe34fe33036a_13 .day 21, check_fe34fe33036a_13 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第十四条　个体演员、个体演出经纪人应当在领取营业执照之日起20日内向所在地县级人民政府文化行政部门备案。
日数余量 · 「20日内」
-/
def check_fe34fe33036a_14 := remaining .day 20
theorem rule_fe34fe33036a_14 (used : Nat) :
    (∃ r : Int, check_fe34fe33036a_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fe34fe33036a_14 .day 19, check_fe34fe33036a_14 .day 20, check_fe34fe33036a_14 .day 21, check_fe34fe33036a_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第二十七条　从事文化经纪活动不得有下列行为：
（一）隐瞒与经纪活动有关的重要事项；
（二）签订虚假合同；
（三）采取胁迫、欺诈、贿赂和恶意串通等手段,促成交易；
（四）伪造、涂改、买卖各种商业交易文件和凭证；
（五）索取佣金以外的酬劳；
（六）法律、法规禁止的其他行为。
禁止行为 · 「从事文化经纪活动不得有下列行为：」
-/
def check_fe34fe33036a_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fe34fe33036a_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fe34fe33036a_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fe34fe33036a_27, and_assoc]
example : (check_fe34fe33036a_27 false false false false false false, check_fe34fe33036a_27 false false false false false true, check_fe34fe33036a_27 true false false false false false) =
    (false, true, true) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第三十六条　文化、新闻出版（版权）、公安、工商行政管理等部门在查处文化经营违法行为时，应当相互配合。对文化经营单位作出吊销、注销或者撤销许可证件、营业执照等决定的，应当自作出决定之日起5日内，以书面形式通报相关部门和单位。
日数余量 · 「自作出决定之日起5日内」
-/
def check_fe34fe33036a_36 := remaining .day 5
theorem rule_fe34fe33036a_36 (used : Nat) :
    (∃ r : Int, check_fe34fe33036a_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_fe34fe33036a_36 .day 4, check_fe34fe33036a_36 .day 5, check_fe34fe33036a_36 .day 6, check_fe34fe33036a_36 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第三十八条　文化、公安、工商行政管理等部门及其工作人员在文化市场管理活动中不得有下列行为：
（一）违法办理文化经营许可；
（二）对举报的文化经营违法行为不依法查处；
（三）从事、参与或者变相从事、参与文化经营活动；
（四）违反规定收费或者违法实施行政处罚；
（五）挪用、私分收缴物品或者罚没款；
（六）故意刁难、报复经营者；
（七）玩忽职守、徇私舞弊、贪污受贿；
（八）其他违法行为。
禁止行为 · 「文化、公安、工商行政管理等部门及其工作人员在文化市场管理活动中不得有下列行为：」
-/
def check_fe34fe33036a_38 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_fe34fe33036a_38 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_fe34fe33036a_38 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_fe34fe33036a_38, and_assoc]
example : (check_fe34fe33036a_38 false false false false false false false false, check_fe34fe33036a_38 false false false false false false false true, check_fe34fe33036a_38 true false false false false false false false) =
    (false, true, true) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第四十条　违反本条例第十二条第二款规定，营业性演出未经批准擅自售票的，由县级以上人民政府文化行政部门责令停止违法活动，处1万元以上3万元以下罚款。
违反本条例第十二条第三款规定，举办营业性艺术展览、文艺比赛内容未经审查的，由县级以上人民政府文化行政部门责令停止经营活动。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_fe34fe33036a_40 := inBand 1000000 3000000
theorem rule_fe34fe33036a_40 (fen : Nat) :
    check_fe34fe33036a_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_fe34fe33036a_40 999999, check_fe34fe33036a_40 1000000, check_fe34fe33036a_40 3000000, check_fe34fe33036a_40 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第四十三条　违反本条例第二十一条规定，互联网上网服务营业场所经营单位擅自停止文化行政部门、公安部门依法实施的经营管理技术措施和安全技术措施的，由县级以上人民政府文化行政部门、公安部门依照各自职责予以警告，可以并处3000元以上15000元以下罚款；情节严重的，责令停业整顿，直至吊销《网络文化经营许可证》。
罚款区间 · 「3000元以上15000元以下罚款」
-/
def check_fe34fe33036a_43 := inBand 300000 1500000
theorem rule_fe34fe33036a_43 (fen : Nat) :
    check_fe34fe33036a_43 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1200000 :=
  offset_iff 300000 1500000 fen (by decide)
example : (check_fe34fe33036a_43 299999, check_fe34fe33036a_43 300000, check_fe34fe33036a_43 1500000, check_fe34fe33036a_43 1500001) =
    (false, true, true, false) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第四十四条　违反本条例第二十二条规定，互联网接入服务提供者对未取得《网络文化经营许可证》和营业执照的互联网上网服务营业场所提供接入服务、对被吊销《网络文化经营许可证》或者营业执照或者被责令停业整顿的互联网上网服务营业场所未终止接入服务或者未暂停接入服务的，由县级以上人民政府文化行政部门或者工商行政管理部门责令互联网接入服务提供者立即终止或者暂停接入服务，并处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_fe34fe33036a_44 := inBand 500000 2000000
theorem rule_fe34fe33036a_44 (fen : Nat) :
    check_fe34fe33036a_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_fe34fe33036a_44 499999, check_fe34fe33036a_44 500000, check_fe34fe33036a_44 2000000, check_fe34fe33036a_44 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第四十五条　违反本条例第二十三条第一款规定，经营性互联网文化单位提供含有本条例第十七条所禁止内容的互联网文化产品的，由省人民政府文化行政部门责令停止提供，给予警告，没收违法所得；没有违法所得或者违法所得不足1万元的，处2000元以上1万元以下罚款；违法所得1万元以上的，处1倍以上3倍以下罚款，但最高不超过3万元；情节严重的，责令停业整顿直至吊销《网络文化经营许可证》。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_fe34fe33036a_45 := inBand 200000 1000000
theorem rule_fe34fe33036a_45 (fen : Nat) :
    check_fe34fe33036a_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_fe34fe33036a_45 199999, check_fe34fe33036a_45 200000, check_fe34fe33036a_45 1000000, check_fe34fe33036a_45 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
