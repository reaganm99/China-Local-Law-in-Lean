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

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文
第十一条　电动自行车使用者应当遵守消防安全有关法律、法规等规定，不得有下列行为：
（一）在既有多层建筑、高层建筑内的公共门厅、楼梯间、疏散通道、安全出口、楼道、走道等公共区域停放电动自行车或者充电；
（二）在非集中充电的室内充电；
（三）在不符合消防安全条件的架空层、地下车库和地下室内停放充电；
（四）违反安全用电规定乱拉电线和插座充电；
（五）携带电动自行车或者其蓄电池进入乘客电梯；
（六）携带电动自行车或者其蓄电池进入公交、地铁等公共交通工具；
（七）其他违反消防安全法律、法规规定的行为。
禁止行为 · 「电动自行车使用者应当遵守消防安全有关法律、法规等规定，不得有下列行为：」
-/
def check_34e99ad760b3_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_34e99ad760b3_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_34e99ad760b3_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_34e99ad760b3_11, and_assoc]
example : (check_34e99ad760b3_11 false false false false false false false, check_34e99ad760b3_11 false false false false false false true, check_34e99ad760b3_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文
第十六条　违反本规定，生产、销售不符合有关国家标准、行业标准或者未获得强制性产品认证的电动自行车及其蓄电池、充电器，由市场监督管理部门依照《中华人民共和国产品质量法》《中华人民共和国认证认可条例》等有关法律、法规予以处罚。
违反法律、法规或者强制性国家标准要求，从事拼装、改装、加装电动自行车、蓄电池及充电器经营性活动的，由市场监督管理部门处以五千元以上五万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_34e99ad760b3_16 := inBand 500000 5000000
theorem rule_34e99ad760b3_16 (fen : Nat) :
    check_34e99ad760b3_16 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_34e99ad760b3_16 499999, check_34e99ad760b3_16 500000, check_34e99ad760b3_16 5000000, check_34e99ad760b3_16 5000001) =
    (false, true, true, false) := by decide

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文
第十八条　违反本规定第十一条规定，由消防救援部门责令改正；拒不改正的，按照下列规定进行处罚：
（一）违反第一项规定的，对单位处以五千元以上五万元以下罚款，对个人处以警告或者一百元以上五百元以下罚款；
（二）违反第二项至第五项规定的，对单位处以五百元以上一千元以下罚款，对个人处以警告或者五十元以上二百元以下罚款。
构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人人身、财产损害的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_34e99ad760b3_18 := inBand 500000 5000000
theorem rule_34e99ad760b3_18 (fen : Nat) :
    check_34e99ad760b3_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_34e99ad760b3_18 499999, check_34e99ad760b3_18 500000, check_34e99ad760b3_18 5000000, check_34e99ad760b3_18 5000001) =
    (false, true, true, false) := by decide

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文
第二十一条　本规定自2025年10月1日起施行。
施行日 · 「本规定自2025年10月1日起施行。」
-/
def check_34e99ad760b3_21 := reached 20251001
theorem rule_34e99ad760b3_21 (d : Nat) (h : check_34e99ad760b3_21 d) (later : Nat) (le : d ≤ later) :
    check_34e99ad760b3_21 later := reached_later h le
example : ¬ check_34e99ad760b3_21 20250930 ∧ check_34e99ad760b3_21 20251001 := by
  unfold check_34e99ad760b3_21 reached
  decide

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文
第五十四条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_dab875d950e5_54 := reached 20250301
theorem rule_dab875d950e5_54 (d : Nat) (h : check_dab875d950e5_54 d) (later : Nat) (le : d ≤ later) :
    check_dab875d950e5_54 later := reached_later h le
example : ¬ check_dab875d950e5_54 20250228 ∧ check_dab875d950e5_54 20250301 := by
  unfold check_dab875d950e5_54 reached
  decide

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文
第十四条　市国土资源主管部门颁发采矿许可证后,对确定的矿区范围,应当在十日内通知矿区所在地的县、区人民政府;县、区国土资源主管部门颁发采矿许可证后,对确定的矿区范围,应当在七日内通知矿区所在地的镇人民政府。
县、区和镇人民政府应当自接到通知书之日起三十日内,对矿区范围予以公告,并责成有关部门和矿山企业设置界桩或地面标志。对界桩和地面标志,任何人不得破坏或移动。
日数余量 · 「七日内」
-/
def check_beff04350110_14 := remaining .day 7
theorem rule_beff04350110_14 (used : Nat) :
    (∃ r : Int, check_beff04350110_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_beff04350110_14 .day 6, check_beff04350110_14 .day 7, check_beff04350110_14 .day 8, check_beff04350110_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文
第二十五条　当事人对行政处罚决定不服的,可以自接到处罚决定书之日起十五日内,向作出处罚决定机关的上一级行政机关申请复议;对上一级机关的复议决定不服的,可以自接到复议决定书之日起十五日内向人民法院起诉。当事人也可以自接到处罚决定书之日起十五日内直接向人民法院起诉。当事人逾期不申请复议,也不向人民法院起诉又不履行处罚决定的,由作出处罚决定的机关申请人民法院强制执行。
日数余量 · 「自接到复议决定书之日起十五日内」
-/
def check_beff04350110_25 := remaining .day 15
theorem rule_beff04350110_25 (used : Nat) :
    (∃ r : Int, check_beff04350110_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_beff04350110_25 .day 14, check_beff04350110_25 .day 15, check_beff04350110_25 .day 16, check_beff04350110_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文
第十三条　违反本规定第五条、第六条、第七条规定，在禁止燃放烟花爆竹区域燃放烟花爆竹的，由公安部门责令改正，并视情节轻重处以一百元以上五百元以下罚款。
违反本规定第八条规定，在重污染天气期间燃放烟花爆竹的，由公安部门责令改正，处以五百元罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_ce7f697be9e7_13 := inBand 10000 50000
theorem rule_ce7f697be9e7_13 (fen : Nat) :
    check_ce7f697be9e7_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_ce7f697be9e7_13 9999, check_ce7f697be9e7_13 10000, check_ce7f697be9e7_13 50000, check_ce7f697be9e7_13 50001) =
    (false, true, true, false) := by decide

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文
第十一条　绩效责任单位每年应当自本级人民代表大会闭会之日起三十日内将年度绩效目标报绩效管理工作机构。
绩效管理工作机构应当依据国民经济和社会发展计划、财政预算计划、市政府工作报告等要求进行审核；认为年度绩效目标不符合上述要求或者绩效责任单位职责的，应当向其反馈意见，由绩效责任单位进行修改；涉及重大事项的，可以组织专项论证。
年度绩效目标由绩效管理工作机构报绩效管理委员会审定后，依法统一向社会公布。
日数余量 · 「自本级人民代表大会闭会之日起三十日内」
-/
def check_183554a0a20c_11 := remaining .day 30
theorem rule_183554a0a20c_11 (used : Nat) :
    (∃ r : Int, check_183554a0a20c_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_183554a0a20c_11 .day 29, check_183554a0a20c_11 .day 30, check_183554a0a20c_11 .day 31, check_183554a0a20c_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文
第十五条　绩效管理工作机构应当建立绩效监测工作制度，对绩效责任单位的年度绩效目标执行情况进行监督检查，加强日常监控，督促绩效责任单位提高工作效能和服务质量。
发现目标推进不力、进展严重滞后的，绩效管理工作机构向绩效责任单位下发绩效督促通知单，对执行目标和履行职责情况进行预警，督促其按期完成绩效目标。绩效责任单位应当自收到通知单之日起十个工作日内作出情况说明，提出处理意见，反馈处理结果。
工作日数余量 · 「自收到通知单之日起十个工作日内」
-/
def check_183554a0a20c_15 := remaining .workday 10
theorem rule_183554a0a20c_15 (used : Nat) :
    (∃ r : Int, check_183554a0a20c_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_183554a0a20c_15 .workday 9, check_183554a0a20c_15 .workday 10, check_183554a0a20c_15 .workday 11, check_183554a0a20c_15 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文
第三十六条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_183554a0a20c_36 := reached 20181201
theorem rule_183554a0a20c_36 (d : Nat) (h : check_183554a0a20c_36 d) (later : Nat) (le : d ≤ later) :
    check_183554a0a20c_36 later := reached_later h le
example : ¬ check_183554a0a20c_36 20181130 ∧ check_183554a0a20c_36 20181201 := by
  unfold check_183554a0a20c_36 reached
  decide

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文
第四十二条　禁止下列损害绿化的行为：
（一）采石、采砂、采土；
（二）堆放杂物、停放车辆，用火、猎捕、放牧；
（三）倾倒、排放废弃物、有毒有害物质；
（四）在树木上悬挂广告牌或者其他物品；
（五）踩踏、刻划、攀折树木花草或者滥采花果枝叶；
（六）违反修剪技术规程截除树木主干、去除树冠；
（七）其他损害绿化成果及绿化设施的行为。
禁止行为 · 「禁止下列损害绿化的行为：」
-/
def check_d875caf8823f_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d875caf8823f_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d875caf8823f_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d875caf8823f_42, and_assoc]
example : (check_d875caf8823f_42 false false false false false false false, check_d875caf8823f_42 false false false false false false true, check_d875caf8823f_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文
第五十四条　违反本条例规定，擅自占用城市绿地的，责令限期退还、恢复原状，可以并处一万元以上十万元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_d875caf8823f_54 := inBand 1000000 10000000
theorem rule_d875caf8823f_54 (fen : Nat) :
    check_d875caf8823f_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_d875caf8823f_54 999999, check_d875caf8823f_54 1000000, check_d875caf8823f_54 10000000, check_d875caf8823f_54 10000001) =
    (false, true, true, false) := by decide

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文
第五十六条　违反本条例规定，损害绿化成果及绿化设施的，责令停止侵害、恢复原状。情节较轻的，可以并处一百元以上五百元以下罚款；情节严重的，并处损害价值一倍以上三倍以下罚款；造成损失的，应当承担赔偿责任。法律、法规另有规定的，从其规定。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_d875caf8823f_56 := inBand 10000 50000
theorem rule_d875caf8823f_56 (fen : Nat) :
    check_d875caf8823f_56 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_d875caf8823f_56 9999, check_d875caf8823f_56 10000, check_d875caf8823f_56 50000, check_d875caf8823f_56 50001) =
    (false, true, true, false) := by decide

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文
第二十四条　市劳动行政部门于考核结束后十五日内，公布考核成绩，对合格者颁发职业资格证书。
日数余量 · 「十五日内」
-/
def check_55e8a2cee520_24 := remaining .day 15
theorem rule_55e8a2cee520_24 (used : Nat) :
    (∃ r : Int, check_55e8a2cee520_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_55e8a2cee520_24 .day 14, check_55e8a2cee520_24 .day 15, check_55e8a2cee520_24 .day 16, check_55e8a2cee520_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文
第二十六条　违反本条例规定，有下列行为之一的，由市劳动行政部门给予处罚：
（一）未取得《许可证》，擅自实施职业技能鉴定的，责令停止鉴定、退还被鉴定人所交鉴定费用，宣布鉴定结果无效，并处以所收鉴定费用总额一倍以上三倍以下罚款；
（二）职业技能鉴定机构超出《许可证》规定的范围进行职业技能鉴定的，责令停止违法行为，退还被鉴定人所交鉴定费用，宣布鉴定结果无效，暂扣《许可证》，并处以所收鉴定费用总额一倍以上三倍以下罚款；情节严重的，吊销《许可证》；
（三）出租或转让《许可证》的，没收违法所得，并处以五千元以上三万元以下罚款，吊销《许可证》；
（四）鉴定机构在鉴定过程中弄虚作假、徇私舞弊的，责令限期改正，并视情节轻重给予警告、暂扣或吊销《许可证》；
（五）考评人员徇私舞弊、滥用职权的，吊销资格证书。
任一情形 · 「违反本条例规定，有下列行为之一的，由市劳动行政部门给予处罚：」
-/
def check_55e8a2cee520_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_55e8a2cee520_26 (x1 x2 x3 x4 x5 : Bool) :
    check_55e8a2cee520_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_55e8a2cee520_26, and_assoc]
example : (check_55e8a2cee520_26 false false false false false, check_55e8a2cee520_26 false false false false true, check_55e8a2cee520_26 true false false false false) =
    (false, true, true) := by decide

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文
第三十六条　违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正的，处二万元以上十万元以下罚款：
（一）供水企业报送供用水状况内容不实的；
（二）用水单位未按照规定申请用水计划擅自用水的；
（三）用水单位未按照规定开展水平衡测试或者未及时整改的；
（四）洗车、洗浴、洗涤、高尔夫球场、游泳馆、水（雪）上娱乐、宾馆等行业未采用节水技术、未安装使用节水设施设备和器具的;
（五）以水为原料生产纯净水、饮料等产品的企业，未采用节水工艺和技术、产水率低于国家标准的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_284707f7a9b2_36 := inBand 2000000 10000000
theorem rule_284707f7a9b2_36 (fen : Nat) :
    check_284707f7a9b2_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_284707f7a9b2_36 1999999, check_284707f7a9b2_36 2000000, check_284707f7a9b2_36 10000000, check_284707f7a9b2_36 10000001) =
    (false, true, true, false) := by decide

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文
第三十八条　违反本条例规定，再生水水质未达到国家标准要求的，责令限期改正，处二万元以上十万元以下罚款；情节严重的，报经所在地人民政府批准，责令停业整改；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_284707f7a9b2_38 := inBand 2000000 10000000
theorem rule_284707f7a9b2_38 (fen : Nat) :
    check_284707f7a9b2_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_284707f7a9b2_38 1999999, check_284707f7a9b2_38 2000000, check_284707f7a9b2_38 10000000, check_284707f7a9b2_38 10000001) =
    (false, true, true, false) := by decide

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文
第十条　行政审批服务部门与监督管理部门协同联动，实行“推送即认领”工作制度，建立信息互通共享和双向反馈机制。
行政审批服务部门应当将行政审批信息实时推送至监督管理部门，监督管理部门应当即时接收，并启动监督管理程序。
监督管理部门应当将可能对行政审批产生影响的行业管理、行政执法检查、行政处罚等信息同步推送至行政审批服务部门，行政审批服务部门应当即时接收，依法作出处理，并将处理决定于作出后三个工作日内推送至监督管理部门。
工作日数余量 · 「三个工作日内」
-/
def check_a9954c042f91_10 := remaining .workday 3
theorem rule_a9954c042f91_10 (used : Nat) :
    (∃ r : Int, check_a9954c042f91_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a9954c042f91_10 .workday 2, check_a9954c042f91_10 .workday 3, check_a9954c042f91_10 .workday 4, check_a9954c042f91_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文
第十七条　监督管理部门在日常监管过程中，发现行政许可需要变更、撤回、撤销、注销的，应当及时函告行政审批服务部门，并提供相关材料。行政审批服务部门依法作出决定，并于作出决定后三个工作日内函告监督管理部门。
行政审批服务部门在工作中发现申请人可能存在违法行为的，应当及时函告监督管理部门。
工作日数余量 · 「三个工作日内」
-/
def check_a9954c042f91_17 := remaining .workday 3
theorem rule_a9954c042f91_17 (used : Nat) :
    (∃ r : Int, check_a9954c042f91_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a9954c042f91_17 .workday 2, check_a9954c042f91_17 .workday 3, check_a9954c042f91_17 .workday 4, check_a9954c042f91_17 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《济南市行政审批与监督管理协同联动规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f48aacb1113
原文
第二十三条　本规定自2023年10月1日起施行。
施行日 · 「本规定自2023年10月1日起施行。」
-/
def check_a9954c042f91_23 := reached 20231001
theorem rule_a9954c042f91_23 (d : Nat) (h : check_a9954c042f91_23 d) (later : Nat) (le : d ≤ later) :
    check_a9954c042f91_23 later := reached_later h le
example : ¬ check_a9954c042f91_23 20230930 ∧ check_a9954c042f91_23 20231001 := by
  unfold check_a9954c042f91_23 reached
  decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文
第三十三条　机动车上道路行驶，有下列情形之一的，应当开启前照灯、示廓灯和后位灯：
（一）傍晚至清晨前；
（二）遇有雨、雪、雾、霾、沙尘等能见度低时；
（三）行经隧道、涵洞时。
任一情形 · 「机动车上道路行驶，有下列情形之一的，应当开启前照灯、示廓灯和后位灯：」
-/
def check_4e3e1f2a03cc_33 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4e3e1f2a03cc_33 (x1 x2 x3 : Bool) :
    check_4e3e1f2a03cc_33 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4e3e1f2a03cc_33, and_assoc]
example : (check_4e3e1f2a03cc_33 false false false, check_4e3e1f2a03cc_33 false false true, check_4e3e1f2a03cc_33 true false false) =
    (false, true, true) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文
第三十四条　机动车上道路行驶，有下列情形之一的，不得使用远光灯：
（一）照明状况良好时；
（二）可能影响同向机动车行驶时；
（三）与对向行驶的车辆会车时；
（四）车辆停止行驶时。
任一情形 · 「机动车上道路行驶，有下列情形之一的，不得使用远光灯：」
-/
def check_4e3e1f2a03cc_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4e3e1f2a03cc_34 (x1 x2 x3 x4 : Bool) :
    check_4e3e1f2a03cc_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4e3e1f2a03cc_34, and_assoc]
example : (check_4e3e1f2a03cc_34 false false false false, check_4e3e1f2a03cc_34 false false false true, check_4e3e1f2a03cc_34 true false false false) =
    (false, true, true) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文
第六十五条　本条例自2015年5月1日起施行。
施行日 · 「本条例自2015年5月1日起施行。」
-/
def check_4e3e1f2a03cc_65 := reached 20150501
theorem rule_4e3e1f2a03cc_65 (d : Nat) (h : check_4e3e1f2a03cc_65 d) (later : Nat) (le : d ≤ later) :
    check_4e3e1f2a03cc_65 later := reached_later h le
example : ¬ check_4e3e1f2a03cc_65 20150430 ∧ check_4e3e1f2a03cc_65 20150501 := by
  unfold check_4e3e1f2a03cc_65 reached
  decide

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文
第四十七条　违反本条例规定，未依法进行地震安全性评价，或者未按照经审定的地震安全性评价报告所确定的抗震设防要求进行抗震设防的，由市、县（市、区）地震工作主管部门责令限期改正；逾期不改正的，处三万元以上三十万元以下的罚款。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def check_6130f85cc416_47 := inBand 3000000 30000000
theorem rule_6130f85cc416_47 (fen : Nat) :
    check_6130f85cc416_47 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_6130f85cc416_47 2999999, check_6130f85cc416_47 3000000, check_6130f85cc416_47 30000000, check_6130f85cc416_47 30000001) =
    (false, true, true, false) := by decide

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文
第四十条　市急救中心、急救网络医院有下列情形之一的，由县级以上卫生健康行政部门责令改正，并处以五千元以上二万元以下罚款；情节严重的，处以二万元以上五万元以下罚款；对负有责任的主管人员和其他直接责任人员依法给予处分，并按照《中华人民共和国执业医师法》《护士条例》等有关规定予以处罚：
（一）未按照规定实行二十四小时值班制度的，无正当理由拒绝或者拖延受理呼救的；
（二）未按照规定时限接听呼救电话或者发出调度指令的；
（三）未按照规定记录急救过程相关信息以及保存急救过程记录的；
（四）未按照院前医疗急救转运规定转运患者的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cbf5d8cc7190_40 := inBand 500000 2000000
theorem rule_cbf5d8cc7190_40 (fen : Nat) :
    check_cbf5d8cc7190_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cbf5d8cc7190_40 499999, check_cbf5d8cc7190_40 500000, check_cbf5d8cc7190_40 2000000, check_cbf5d8cc7190_40 2000001) =
    (false, true, true, false) := by decide

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文
第四十三条　违反本条例规定，市急救中心、急救网络医院将急救车挪作他用的，由县级以上卫生健康行政部门责令改正，并处以五千元以上二万元以下罚款；情节严重的，处以二万元以上五万元以下罚款；对负有责任的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cbf5d8cc7190_43 := inBand 500000 2000000
theorem rule_cbf5d8cc7190_43 (fen : Nat) :
    check_cbf5d8cc7190_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cbf5d8cc7190_43 499999, check_cbf5d8cc7190_43 500000, check_cbf5d8cc7190_43 2000000, check_cbf5d8cc7190_43 2000001) =
    (false, true, true, false) := by decide

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文
第四十四条　违反本条例规定，接诊医疗机构拒绝、推诿或者拖延救治急危重症患者，或者留滞院前医疗急救车辆以及车载设备、设施的，由县级以上卫生健康行政部门责令改正，并处以五千元以上二万元以下罚款；情节严重的，处以二万元以上五万元以下罚款；对负有责任的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_cbf5d8cc7190_44 := inBand 500000 2000000
theorem rule_cbf5d8cc7190_44 (fen : Nat) :
    check_cbf5d8cc7190_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_cbf5d8cc7190_44 499999, check_cbf5d8cc7190_44 500000, check_cbf5d8cc7190_44 2000000, check_cbf5d8cc7190_44 2000001) =
    (false, true, true, false) := by decide

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文
第四十六条　本条例自2021年3月1日起施行。
施行日 · 「本条例自2021年3月1日起施行。」
-/
def check_cbf5d8cc7190_46 := reached 20210301
theorem rule_cbf5d8cc7190_46 (d : Nat) (h : check_cbf5d8cc7190_46 d) (later : Nat) (le : d ≤ later) :
    check_cbf5d8cc7190_46 later := reached_later h le
example : ¬ check_cbf5d8cc7190_46 20210228 ∧ check_cbf5d8cc7190_46 20210301 := by
  unfold check_cbf5d8cc7190_46 reached
  decide

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文
第二十二条　本规定自2023年4月1日起施行。
施行日 · 「本规定自2023年4月1日起施行。」
-/
def check_52433873a7c3_22 := reached 20230401
theorem rule_52433873a7c3_22 (d : Nat) (h : check_52433873a7c3_22 d) (later : Nat) (le : d ≤ later) :
    check_52433873a7c3_22 later := reached_later h le
example : ¬ check_52433873a7c3_22 20230331 ∧ check_52433873a7c3_22 20230401 := by
  unfold check_52433873a7c3_22 reached
  decide

end LocalLaw.Supplement
