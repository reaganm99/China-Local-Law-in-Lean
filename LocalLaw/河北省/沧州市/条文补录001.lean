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

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文
第十九条　有下列情形之一的，应当免收车辆停放服务费：
（一）停放时间不足三十分钟的车辆；
（二）在医疗机构公共停车场停放时间不足六十分钟的车辆；
（三）军车，执行任务的警车、消防车、救护车、救灾抢险车、行政执法车、邮递车、环卫车、市政设施维护维修车，殡葬车；
（四）残疾人代步用车辆；
（五）法律、法规规定的应当免收车辆停放服务费的其他车辆。
任一情形 · 「有下列情形之一的，应当免收车辆停放服务费：」
-/
def check_86ce3c6480e9_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_86ce3c6480e9_19 (x1 x2 x3 x4 x5 : Bool) :
    check_86ce3c6480e9_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_86ce3c6480e9_19, and_assoc]
example : (check_86ce3c6480e9_19 false false false false false, check_86ce3c6480e9_19 false false false false true, check_86ce3c6480e9_19 true false false false false) =
    (false, true, true) := by decide

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文
第二十二条　经营性公共停车场有下列情形之一的，车辆驾驶人有权拒付停放服务费：
（一）工作人员未佩戴统一服务标识；
（二）不按照规定出具税务部门监制的发票；
（三）不按照公示价格收取停放服务费。
任一情形 · 「经营性公共停车场有下列情形之一的，车辆驾驶人有权拒付停放服务费：」
-/
def check_86ce3c6480e9_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_86ce3c6480e9_22 (x1 x2 x3 : Bool) :
    check_86ce3c6480e9_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_86ce3c6480e9_22, and_assoc]
example : (check_86ce3c6480e9_22 false false false, check_86ce3c6480e9_22 false false true, check_86ce3c6480e9_22 true false false) =
    (false, true, true) := by decide

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文
第三十条　本规定自2022年10月15日起施行。
施行日 · 「本规定自2022年10月15日起施行。」
-/
def check_86ce3c6480e9_30 := reached 20221015
theorem rule_86ce3c6480e9_30 (d : Nat) (h : check_86ce3c6480e9_30 d) (later : Nat) (le : d ≤ later) :
    check_86ce3c6480e9_30 later := reached_later h le
example : ¬ check_86ce3c6480e9_30 20221014 ∧ check_86ce3c6480e9_30 20221015 := by
  unfold check_86ce3c6480e9_30 reached
  decide

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文
第十一条　禁止下列破坏南大港湿地及其生态功能的行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）其他破坏湿地及其生态功能的行为。
禁止行为 · 「禁止下列破坏南大港湿地及其生态功能的行为：」
-/
def check_cfa38e4c2242_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cfa38e4c2242_11 (x1 x2 x3 x4 x5 : Bool) :
    check_cfa38e4c2242_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cfa38e4c2242_11, and_assoc]
example : (check_cfa38e4c2242_11 false false false false false, check_cfa38e4c2242_11 false false false false true, check_cfa38e4c2242_11 true false false false false) =
    (false, true, true) := by decide

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文
第十八条　违反本规定，建设项目擅自占用南大港湿地的，由市、县级人民政府林业草原等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米三千元以上一万元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_cfa38e4c2242_18 := inBand 300000 1000000
theorem rule_cfa38e4c2242_18 (fen : Nat) :
    check_cfa38e4c2242_18 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_cfa38e4c2242_18 299999, check_cfa38e4c2242_18 300000, check_cfa38e4c2242_18 1000000, check_cfa38e4c2242_18 1000001) =
    (false, true, true, false) := by decide

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文
第二十一条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_cfa38e4c2242_21 := reached 20260101
theorem rule_cfa38e4c2242_21 (d : Nat) (h : check_cfa38e4c2242_21 d) (later : Nat) (le : d ≤ later) :
    check_cfa38e4c2242_21 later := reached_later h le
example : ¬ check_cfa38e4c2242_21 20251231 ∧ check_cfa38e4c2242_21 20260101 := by
  unfold check_cfa38e4c2242_21 reached
  decide

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文
第二十八条　违反本条例规定，以监测、勘探为目的的地下水取水工程在施工前应当备案而未备案的，由水行政主管部门责令限期补办备案手续；逾期不补办备案手续的，责令限期封井或者回填，处五万元以上十万元以下罚款；逾期不封井或者回填的，由水行政主管部门组织封井或者回填，所需费用由违法行为人承担。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f5e44d2c5062_28 := inBand 5000000 10000000
theorem rule_f5e44d2c5062_28 (fen : Nat) :
    check_f5e44d2c5062_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f5e44d2c5062_28 4999999, check_f5e44d2c5062_28 5000000, check_f5e44d2c5062_28 10000000, check_f5e44d2c5062_28 10000001) =
    (false, true, true, false) := by decide

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文
第三十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_f5e44d2c5062_32 := reached 20240101
theorem rule_f5e44d2c5062_32 (d : Nat) (h : check_f5e44d2c5062_32 d) (later : Nat) (le : d ≤ later) :
    check_f5e44d2c5062_32 later := reached_later h le
example : ¬ check_f5e44d2c5062_32 20231231 ∧ check_f5e44d2c5062_32 20240101 := by
  unfold check_f5e44d2c5062_32 reached
  decide

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文
第十四条　有下列情形之一的，城市公共汽车客运经营企业应当服从市、县级人民政府或者有关部门的统一调度、指挥，及时组织车辆、人员进行运输：
（一）主要客运集散地运力严重不足的；
（二）举行重大社会活动的；
（三）发生交通事故、自然灾害以及其他突发事件需要应急疏散的；
（四）法律、法规规定的其他需要应急运输的情形。
任一情形 · 「有下列情形之一的，城市公共汽车客运经营企业应当服从市、县级人民政府或者有关部门的统一调度、指挥，及时组织车辆、人员进行运输：」
-/
def check_d18274ccfc10_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d18274ccfc10_14 (x1 x2 x3 x4 : Bool) :
    check_d18274ccfc10_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d18274ccfc10_14, and_assoc]
example : (check_d18274ccfc10_14 false false false false, check_d18274ccfc10_14 false false false true, check_d18274ccfc10_14 true false false false) =
    (false, true, true) := by decide

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文
第十八条　违反本条例规定，除工程施工单位外，其他单位和个人随意倾倒、抛撒或者堆放建筑垃圾的，由城市管理行政主管部门责令限期改正，给予警告，并对单位处以二万元以上五万元以下罚款，对个人处以一百元以上二百元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_449bf207f876_18 := inBand 2000000 5000000
theorem rule_449bf207f876_18 (fen : Nat) :
    check_449bf207f876_18 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_449bf207f876_18 1999999, check_449bf207f876_18 2000000, check_449bf207f876_18 5000000, check_449bf207f876_18 5000001) =
    (false, true, true, false) := by decide

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文
第十九条　违反本条例规定，施工现场建筑垃圾处置责任单位将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位处置的，由城市管理行政主管部门责令限期改正，给予警告，并处以二万元以上五万元以下罚款；处置建筑垃圾在十立方米以上的，处以五万元以上十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_449bf207f876_19 := inBand 2000000 5000000
theorem rule_449bf207f876_19 (fen : Nat) :
    check_449bf207f876_19 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_449bf207f876_19 1999999, check_449bf207f876_19 2000000, check_449bf207f876_19 5000000, check_449bf207f876_19 5000001) =
    (false, true, true, false) := by decide

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文
第二十三条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_449bf207f876_23 := reached 20210101
theorem rule_449bf207f876_23 (d : Nat) (h : check_449bf207f876_23 d) (later : Nat) (le : d ≤ later) :
    check_449bf207f876_23 later := reached_later h le
example : ¬ check_449bf207f876_23 20201231 ∧ check_449bf207f876_23 20210101 := by
  unfold check_449bf207f876_23 reached
  decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文
第二十一条　禁止下列损害城市绿地和园林设施的行为：
（一）在树木上设置广告牌、标语牌或者牵拉绳索、架设电线；
（二）在绿地内放养牲畜、家禽；
（三）在绿地内擅自搭棚建屋、停放车辆，以及硬化和圈占小区绿地；
（四）践踏绿地，损伤树木花草，在绿地内堆放杂物、燃烧物品、倾倒垃圾污水；
（五）在绿地内挖坑取土（沙）；
（六）盗窃、损毁园林设施；
（七）在绿地内倾倒有毒有害物质；
（八）擅自采挖树木；
（九）其他损坏城市绿化及设施的行为。
禁止行为 · 「禁止下列损害城市绿地和园林设施的行为：」
-/
def check_aa8f62a46f6d_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_aa8f62a46f6d_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_aa8f62a46f6d_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_aa8f62a46f6d_21, and_assoc]
example : (check_aa8f62a46f6d_21 false false false false false false false false false, check_aa8f62a46f6d_21 false false false false false false false false true, check_aa8f62a46f6d_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文
第二十三条　禁止擅自移植树木。有下列情形之一的，经城市绿化行政审批部门批准后可以移植，并保证移植成活率：
（一）对人身安全或者其他设施构成威胁的；
（二）严重影响居住安全的；
（三）因城市建设或者其他特殊需要的。
任一情形 · 「有下列情形之一的，经城市绿化行政审批部门批准后可以移植，并保证移植成活率：」
-/
def check_aa8f62a46f6d_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_aa8f62a46f6d_23 (x1 x2 x3 : Bool) :
    check_aa8f62a46f6d_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_aa8f62a46f6d_23, and_assoc]
example : (check_aa8f62a46f6d_23 false false false, check_aa8f62a46f6d_23 false false true, check_aa8f62a46f6d_23 true false false) =
    (false, true, true) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文
第二十四条　禁止擅自砍伐树木。有下列情形之一的，经城市绿化行政审批部门批准后可以砍伐：
（一）妨碍交通、对人身安全或者其他设施构成威胁，且无移植价值的；
（二）因城市建设、居住安全和设施安全等特殊原因确需移植但无法移植或者无移植价值的；
（三）发生检疫性病虫害无保留价值的。
任一情形 · 「有下列情形之一的，经城市绿化行政审批部门批准后可以砍伐：」
-/
def check_aa8f62a46f6d_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_aa8f62a46f6d_24 (x1 x2 x3 : Bool) :
    check_aa8f62a46f6d_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_aa8f62a46f6d_24, and_assoc]
example : (check_aa8f62a46f6d_24 false false false, check_aa8f62a46f6d_24 false false true, check_aa8f62a46f6d_24 true false false) =
    (false, true, true) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文
第三十六条　违反本条例第二十一条规定的，由城市绿化行政执法部门视情节轻重给予警告、责令停止违法行为、限期改正、赔偿损失，并按下列规定处以罚款；构成犯罪的，依法追究刑事责任：
（一）违反第（一）项、第（二）项、第（三）项、第（九）项规定的，处二百元以上五百元以下罚款；
（二）违反第（四）项、第（五）项规定的，处三百元以上五百元以下罚款；
（三）违反第（六）项规定的，处五百元以上一千元以下罚款；
（四）违反第（七）项规定的，处一千元以上三千元以下罚款;
（五）违反第（八）项规定的，处树木、花草价值一倍以上三倍以下的罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_aa8f62a46f6d_36 := inBand 20000 50000
theorem rule_aa8f62a46f6d_36 (fen : Nat) :
    check_aa8f62a46f6d_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_aa8f62a46f6d_36 19999, check_aa8f62a46f6d_36 20000, check_aa8f62a46f6d_36 50000, check_aa8f62a46f6d_36 50001) =
    (false, true, true, false) := by decide

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文
第四十二条　本条例自2018年6月1日起施行。
施行日 · 「本条例自2018年6月1日起施行。」
-/
def check_aa8f62a46f6d_42 := reached 20180601
theorem rule_aa8f62a46f6d_42 (d : Nat) (h : check_aa8f62a46f6d_42 d) (later : Nat) (le : d ≤ later) :
    check_aa8f62a46f6d_42 later := reached_later h le
example : ¬ check_aa8f62a46f6d_42 20180531 ∧ check_aa8f62a46f6d_42 20180601 := by
  unfold check_aa8f62a46f6d_42 reached
  decide

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文
第十四条　违反本规定第七条，产生含挥发性有机物废气的生产和服务活动未采取密闭方式，未按照规定安装、使用污染防治设施的，或者未采取减少废气排放措施的；由生态环境主管部门责令改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_c1b8c3268ce2_14 := inBand 2000000 5000000
theorem rule_c1b8c3268ce2_14 (fen : Nat) :
    check_c1b8c3268ce2_14 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_c1b8c3268ce2_14 1999999, check_c1b8c3268ce2_14 2000000, check_c1b8c3268ce2_14 5000000, check_c1b8c3268ce2_14 5000001) =
    (false, true, true, false) := by decide

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文
第十五条　违反本规定第八条，从事产生含挥发性有机物废气的生产和服务活动的企业未按照规定建立、保存环境管理台账或者台账记录内容不完整、弄虚作假的，由生态环境主管部门责令改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_c1b8c3268ce2_15 := inBand 2000000 5000000
theorem rule_c1b8c3268ce2_15 (fen : Nat) :
    check_c1b8c3268ce2_15 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_c1b8c3268ce2_15 1999999, check_c1b8c3268ce2_15 2000000, check_c1b8c3268ce2_15 5000000, check_c1b8c3268ce2_15 5000001) =
    (false, true, true, false) := by decide

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文
第十六条　违反本规定第十条，钢铁、建材、有色金属、石油、化工、制药、矿产开采等企业，未采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物排放的，由生态环境主管部门责令改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_c1b8c3268ce2_16 := inBand 2000000 5000000
theorem rule_c1b8c3268ce2_16 (fen : Nat) :
    check_c1b8c3268ce2_16 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_c1b8c3268ce2_16 1999999, check_c1b8c3268ce2_16 2000000, check_c1b8c3268ce2_16 5000000, check_c1b8c3268ce2_16 5000001) =
    (false, true, true, false) := by decide

/- 《沧州市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0
原文
第十八条　本规定自2021年5月1日起施行。
施行日 · 「本规定自2021年5月1日起施行。」
-/
def check_c1b8c3268ce2_18 := reached 20210501
theorem rule_c1b8c3268ce2_18 (d : Nat) (h : check_c1b8c3268ce2_18 d) (later : Nat) (le : d ≤ later) :
    check_c1b8c3268ce2_18 later := reached_later h le
example : ¬ check_c1b8c3268ce2_18 20210430 ∧ check_c1b8c3268ce2_18 20210501 := by
  unfold check_c1b8c3268ce2_18 reached
  decide

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文
第三十五条　本规定自2022年8月1日起施行。
施行日 · 「本规定自2022年8月1日起施行。」
-/
def check_123e0dc55969_35 := reached 20220801
theorem rule_123e0dc55969_35 (d : Nat) (h : check_123e0dc55969_35 d) (later : Nat) (le : d ≤ later) :
    check_123e0dc55969_35 later := reached_later h le
example : ¬ check_123e0dc55969_35 20220731 ∧ check_123e0dc55969_35 20220801 := by
  unfold check_123e0dc55969_35 reached
  decide

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文
第二十三条　违反本条例第十二条规定，未向市邮政管理部门备案的，由市邮政管理部门责令改正，可以处以五千元以上一万元以下罚款；情节严重的，处以两万元以上五万元以下罚款，并可以责令停业整顿。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_0f20c2466ad0_23 := inBand 500000 1000000
theorem rule_0f20c2466ad0_23 (fen : Nat) :
    check_0f20c2466ad0_23 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0f20c2466ad0_23 499999, check_0f20c2466ad0_23 500000, check_0f20c2466ad0_23 1000000, check_0f20c2466ad0_23 1000001) =
    (false, true, true, false) := by decide

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文
第二十四条　违反本条例第十七条规定，存在抛扔、踩踏等野蛮分拣行为的，由市邮政管理部门责令改正，处以一万元罚款；造成快件损毁的，由市邮政管理部门责令改正，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0f20c2466ad0_24 := inBand 1000000 3000000
theorem rule_0f20c2466ad0_24 (fen : Nat) :
    check_0f20c2466ad0_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0f20c2466ad0_24 999999, check_0f20c2466ad0_24 1000000, check_0f20c2466ad0_24 3000000, check_0f20c2466ad0_24 3000001) =
    (false, true, true, false) := by decide

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文
第二十七条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_0f20c2466ad0_27 := reached 20200101
theorem rule_0f20c2466ad0_27 (d : Nat) (h : check_0f20c2466ad0_27 d) (later : Nat) (le : d ≤ later) :
    check_0f20c2466ad0_27 later := reached_later h le
example : ¬ check_0f20c2466ad0_27 20191231 ∧ check_0f20c2466ad0_27 20200101 := by
  unfold check_0f20c2466ad0_27 reached
  decide

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文
第三十四条　违反本条例规定，排水户未取得污水排入排水管网许可证，向城镇排水设施排放污水的，由排水行政主管部门责令停止违法行为，限期采取治理措施，补办污水排入排水管网许可证，可以处五十万元以下罚款；对列入重点排污单位名录的排水户，可以处三十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三十万元以上五十万元以下罚款」
-/
def check_f9432a4443f3_34 := inBand 30000000 50000000
theorem rule_f9432a4443f3_34 (fen : Nat) :
    check_f9432a4443f3_34 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (check_f9432a4443f3_34 29999999, check_f9432a4443f3_34 30000000, check_f9432a4443f3_34 50000000, check_f9432a4443f3_34 50000001) =
    (false, true, true, false) := by decide

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文
第三十五条　违反本条例规定，排水户未按照污水排入排水管网许可证的要求，向城镇排水设施排放污水的，由排水行政主管部门责令停止违法行为，限期改正，可以处五万元以下罚款；造成严重后果的，吊销污水排入排水管网许可证，处五万元以上五十万元以下罚款，对列入重点排污单位名录的排水户，处三十万元以上五十万元以下罚款，并将有关情况通知同级生态环境主管部门，可以向社会予以通报；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_f9432a4443f3_35 := inBand 5000000 50000000
theorem rule_f9432a4443f3_35 (fen : Nat) :
    check_f9432a4443f3_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f9432a4443f3_35 4999999, check_f9432a4443f3_35 5000000, check_f9432a4443f3_35 50000000, check_f9432a4443f3_35 50000001) =
    (false, true, true, false) := by decide

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文
第三十六条　违反本条例规定，新建、改建、扩建排水设施未在接入公共排水设施点前井口处设置标识的或者在非排水功能的井口使用标有雨水功能或者污水功能统一标识的排水井盖的，由排水行政主管部门责令限期改正，逾期不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_f9432a4443f3_36 := inBand 100000 300000
theorem rule_f9432a4443f3_36 (fen : Nat) :
    check_f9432a4443f3_36 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_f9432a4443f3_36 99999, check_f9432a4443f3_36 100000, check_f9432a4443f3_36 300000, check_f9432a4443f3_36 300001) =
    (false, true, true, false) := by decide

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文
第三十八条　违反本条例规定，运营单位使用在线监测设备，未与生态环境主管部门的监控设备联网，或者未保证监测设备正常运行的，由生态环境主管部门责令限期改正，处三万元以上十万元以下的罚款；情节较重的，处十万元以上二十万元以下的罚款；逾期不改正的，责令停产整治。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_f9432a4443f3_38 := inBand 3000000 10000000
theorem rule_f9432a4443f3_38 (fen : Nat) :
    check_f9432a4443f3_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f9432a4443f3_38 2999999, check_f9432a4443f3_38 3000000, check_f9432a4443f3_38 10000000, check_f9432a4443f3_38 10000001) =
    (false, true, true, false) := by decide

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文
第三十九条　违反本条例规定，运营单位未按照规定编制应急预案的，或者未按照规定定期组织应急预案演练的。由市、县级人民政府应急管理部门责令限期改正，可以处二万元以上五万元以下罚款；逾期未改正的，责令停产停业整顿，并处五万元以上十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_f9432a4443f3_39 := inBand 2000000 5000000
theorem rule_f9432a4443f3_39 (fen : Nat) :
    check_f9432a4443f3_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_f9432a4443f3_39 1999999, check_f9432a4443f3_39 2000000, check_f9432a4443f3_39 5000000, check_f9432a4443f3_39 5000001) =
    (false, true, true, false) := by decide

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文
第四十条　违反本条例规定，从事危及排水与污水处理设施安全的活动的，由排水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_f9432a4443f3_40 := inBand 10000000 30000000
theorem rule_f9432a4443f3_40 (fen : Nat) :
    check_f9432a4443f3_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_f9432a4443f3_40 9999999, check_f9432a4443f3_40 10000000, check_f9432a4443f3_40 30000000, check_f9432a4443f3_40 30000001) =
    (false, true, true, false) := by decide

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文
第四十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_f9432a4443f3_42 := reached 20230101
theorem rule_f9432a4443f3_42 (d : Nat) (h : check_f9432a4443f3_42 d) (later : Nat) (le : d ≤ later) :
    check_f9432a4443f3_42 later := reached_later h le
example : ¬ check_f9432a4443f3_42 20221231 ∧ check_f9432a4443f3_42 20230101 := by
  unfold check_f9432a4443f3_42 reached
  decide

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文
第二十七条　本条例自2021年12月1日起施行。
施行日 · 「本条例自2021年12月1日起施行。」
-/
def check_70fe7d2fcdf7_27 := reached 20211201
theorem rule_70fe7d2fcdf7_27 (d : Nat) (h : check_70fe7d2fcdf7_27 d) (later : Nat) (le : d ≤ later) :
    check_70fe7d2fcdf7_27 later := reached_later h le
example : ¬ check_70fe7d2fcdf7_27 20211130 ∧ check_70fe7d2fcdf7_27 20211201 := by
  unfold check_70fe7d2fcdf7_27 reached
  decide

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文
第三十三条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_bb1eab8ac1fa_33 := reached 20240701
theorem rule_bb1eab8ac1fa_33 (d : Nat) (h : check_bb1eab8ac1fa_33 d) (later : Nat) (le : d ≤ later) :
    check_bb1eab8ac1fa_33 later := reached_later h le
example : ¬ check_bb1eab8ac1fa_33 20240630 ∧ check_bb1eab8ac1fa_33 20240701 := by
  unfold check_bb1eab8ac1fa_33 reached
  decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文
第二十三条　电梯维护保养单位发现有下列情形之一的，应当及时告知电梯使用单位并向特种设备安全监督管理部门报告：
（一）使用未经检验、检测或者检验、检测不合格电梯；
（二）使用存在事故隐患或者已经报停、报废电梯；
（三）违规进行电梯修理、改造；
（四）法律、法规规定的其他严重危及电梯使用安全的行为。
任一情形 · 「电梯维护保养单位发现有下列情形之一的，应当及时告知电梯使用单位并向特种设备安全监督管理部门报告：」
-/
def check_729e86370a9c_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_729e86370a9c_23 (x1 x2 x3 x4 : Bool) :
    check_729e86370a9c_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_729e86370a9c_23, and_assoc]
example : (check_729e86370a9c_23 false false false false, check_729e86370a9c_23 false false false true, check_729e86370a9c_23 true false false false) =
    (false, true, true) := by decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文
第二十七条　有下列情形之一的，电梯使用单位可以委托电梯检验、检测机构或者电梯制造单位开展电梯安全评估，根据评估结论确定继续使用电梯的条件：
（一）电梯故障频率较高，影响正常使用的；
（二）电梯曾遭遇水浸、火灾、雷击、地震等灾害影响安全运行的；
（三）因电梯故障导致人员死亡或者严重人身伤害的；
（四）法律、法规规定的需要进行安全评估的其他情形。
任一情形 · 「有下列情形之一的，电梯使用单位可以委托电梯检验、检测机构或者电梯制造单位开展电梯安全评估，根据评估结论确定继续使用电梯的条件：」
-/
def check_729e86370a9c_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_729e86370a9c_27 (x1 x2 x3 x4 : Bool) :
    check_729e86370a9c_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_729e86370a9c_27, and_assoc]
example : (check_729e86370a9c_27 false false false false, check_729e86370a9c_27 false false false true, check_729e86370a9c_27 true false false false) =
    (false, true, true) := by decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文
第二十八条　电梯或者其主要安全部件达到设计使用年限或者次数，需要继续使用的，电梯使用单位应当按照安全技术规范的要求，委托检验、检测机构进行安全评估，确定继续使用电梯的条件，并且办理使用登记变更。
电梯拟停用一年以上或者电梯停用超过一次检验、检测周期的，电梯使用单位应当封存电梯并且设置警示标志，落实必要的防护措施，在停用之日起三十日内到原登记的县级特种设备安全监督管理部门办理停用手续。重新启用前，电梯使用单位应当进行检查并按照国家规定进行检验、检测，书面告知特种设备安全监督管理部门。
电梯经安全评估认定为报废的，电梯使用单位应当依法报废电梯，并且向行政审批部门办理使用登记证书注销手续。报废的电梯不得转让、销售或者再使用。
日数余量 · 「三十日内」
-/
def check_729e86370a9c_28 := remaining .day 30
theorem rule_729e86370a9c_28 (used : Nat) :
    (∃ r : Int, check_729e86370a9c_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_729e86370a9c_28 .day 29, check_729e86370a9c_28 .day 30, check_729e86370a9c_28 .day 31, check_729e86370a9c_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文
第三十八条　违反本条例规定，电梯使用单位未在电梯轿厢或者出入口显著位置张贴安全使用说明、安全注意事项、警示标志的，由特种设备安全监督管理部门责令限期改正，逾期未改正的，责令停止使用有关电梯或者停产停业整顿，处以二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_729e86370a9c_38 := inBand 2000000 10000000
theorem rule_729e86370a9c_38 (fen : Nat) :
    check_729e86370a9c_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_729e86370a9c_38 1999999, check_729e86370a9c_38 2000000, check_729e86370a9c_38 10000000, check_729e86370a9c_38 10000001) =
    (false, true, true, false) := by decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文
第三十九条　违反本条例规定，除不可抗力外，电梯维护保养单位接到电梯困人故障报告后，未在三十分钟内赶到现场实施救援的。由特种设备安全监督管理部门责令限期改正，可以处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_729e86370a9c_39 := inBand 300000 1000000
theorem rule_729e86370a9c_39 (fen : Nat) :
    check_729e86370a9c_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_729e86370a9c_39 299999, check_729e86370a9c_39 300000, check_729e86370a9c_39 1000000, check_729e86370a9c_39 1000001) =
    (false, true, true, false) := by decide

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文
第四十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_729e86370a9c_42 := reached 20250101
theorem rule_729e86370a9c_42 (d : Nat) (h : check_729e86370a9c_42 d) (later : Nat) (le : d ≤ later) :
    check_729e86370a9c_42 later := reached_later h le
example : ¬ check_729e86370a9c_42 20241231 ∧ check_729e86370a9c_42 20250101 := by
  unfold check_729e86370a9c_42 reached
  decide

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文
第十五条　未经许可举办焰火晚会以及其他大型焰火燃放活动，或者焰火晚会以及其他大型焰火燃放活动燃放作业单位和作业人员违反焰火燃放安全规程、燃放作业方案进行燃放作业的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5e5745a157e6_15 := inBand 1000000 5000000
theorem rule_5e5745a157e6_15 (fen : Nat) :
    check_5e5745a157e6_15 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5e5745a157e6_15 999999, check_5e5745a157e6_15 1000000, check_5e5745a157e6_15 5000000, check_5e5745a157e6_15 5000001) =
    (false, true, true, false) := by decide

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文
第十六条　违反本规定第十条规定，由公安机关对未履行告知、劝阻或者报告义务的单位或个人处二百元以上五百元以下罚款。
违反本规定第十条规定，在禁止燃放烟花爆竹区域内，提供餐饮、住宿、婚庆典礼、殡葬服务的单位或者个人提供代为燃放烟花爆竹相关服务的，由公安机关责令改正，处一千元以上三千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_5e5745a157e6_16 := inBand 20000 50000
theorem rule_5e5745a157e6_16 (fen : Nat) :
    check_5e5745a157e6_16 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_5e5745a157e6_16 19999, check_5e5745a157e6_16 20000, check_5e5745a157e6_16 50000, check_5e5745a157e6_16 50001) =
    (false, true, true, false) := by decide

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文
第十八条　本规定自2021年1月1日起施行。
施行日 · 「本规定自2021年1月1日起施行。」
-/
def check_5e5745a157e6_18 := reached 20210101
theorem rule_5e5745a157e6_18 (d : Nat) (h : check_5e5745a157e6_18 d) (later : Nat) (le : d ≤ later) :
    check_5e5745a157e6_18 later := reached_later h le
example : ¬ check_5e5745a157e6_18 20201231 ∧ check_5e5745a157e6_18 20210101 := by
  unfold check_5e5745a157e6_18 reached
  decide

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文
第二十六条　违反本条例规定，随意倾倒、抛撒、堆放或者焚烧餐厨垃圾的，由市、县级环境卫生主管部门责令改正，没收违法所得，对单位处五万元以上五十万元以下的罚款，对个人处二百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_5d81d5b50af1_26 := inBand 5000000 50000000
theorem rule_5d81d5b50af1_26 (fen : Nat) :
    check_5d81d5b50af1_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5d81d5b50af1_26 4999999, check_5d81d5b50af1_26 5000000, check_5d81d5b50af1_26 50000000, check_5d81d5b50af1_26 50000001) =
    (false, true, true, false) := by decide

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文
第二十七条　违反本条例规定，产生、收集餐厨垃圾的单位和个人未将餐厨垃圾交由具备相应资质条件的单位进行无害化处理的，由市、县级环境卫生主管部门责令改正，没收违法所得，对单位处十万元以上一百万元以下的罚款，对个人处二百元以上五百元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_5d81d5b50af1_27 := inBand 10000000 100000000
theorem rule_5d81d5b50af1_27 (fen : Nat) :
    check_5d81d5b50af1_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_5d81d5b50af1_27 9999999, check_5d81d5b50af1_27 10000000, check_5d81d5b50af1_27 100000000, check_5d81d5b50af1_27 100000001) =
    (false, true, true, false) := by decide

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文
第二十八条　违反本条例规定，餐厨垃圾收集、运输企业在运输过程中沿途丢弃、遗撒餐厨垃圾的，由市、县级环境卫生主管部门责令改正，没收违法所得，处五万元以上五十万元以下的罚款。个人有此行为，由市、县级环境卫生主管部门责令改正，没收违法所得，处二百元以上五百元以下的罚款。
违反本条例规定，餐厨垃圾收集、运输企业擅自停业、歇业的，由市、县级环境卫生主管部门责令限期改正，并可处一万元以上三万元以下罚款；餐厨垃圾处置企业擅自停业、歇业的，由市、县级环境卫生主管部门责令限期改正，并可处五万元以上十万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_5d81d5b50af1_28 := inBand 5000000 50000000
theorem rule_5d81d5b50af1_28 (fen : Nat) :
    check_5d81d5b50af1_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_5d81d5b50af1_28 4999999, check_5d81d5b50af1_28 5000000, check_5d81d5b50af1_28 50000000, check_5d81d5b50af1_28 50000001) =
    (false, true, true, false) := by decide

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文
第三十一条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_5d81d5b50af1_31 := reached 20231201
theorem rule_5d81d5b50af1_31 (d : Nat) (h : check_5d81d5b50af1_31 d) (later : Nat) (le : d ≤ later) :
    check_5d81d5b50af1_31 later := reached_later h le
example : ¬ check_5d81d5b50af1_31 20231130 ∧ check_5d81d5b50af1_31 20231201 := by
  unfold check_5d81d5b50af1_31 reached
  decide

end LocalLaw.Supplement
