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

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文
第三十五条　违反本条例规定，气候资源开发利用项目建设单位有下列行为之一的，由县级以上人民政府气象主管机构责令停止违法行为和限期改正；逾期不改正的，处三万元以上九万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）应当进行气候可行性论证的建设项目未论证的；
（二）委托不具备气候可行性论证能力的机构进行气候可行性论证的；
（三）伪造或者擅自涂改气候可行性论证报告的；
（四）与未经批准的境外组织和个人进行联合开发的；
（五）向未经批准的境外组织和个人提供、泄露气象资料的。
罚款区间 · 「三万元以上九万元以下罚款」
-/
def check_bae668b900a5_35 := inBand 3000000 9000000
theorem rule_bae668b900a5_35 (fen : Nat) :
    check_bae668b900a5_35 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 6000000 :=
  offset_iff 3000000 9000000 fen (by decide)
example : (check_bae668b900a5_35 2999999, check_bae668b900a5_35 3000000, check_bae668b900a5_35 9000000, check_bae668b900a5_35 9000001) =
    (false, true, true, false) := by decide

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文
第二十二条　本省依法保护气象探测环境，任何组织和个人都有保护气象探测环境的义务。
县级以上人民政府应当依照国家标准划定气象探测环境的具体保护范围。
禁止下列危害气象探测环境的行为：
（一）在气象探测环境保护范围内设置障碍物、进行爆破和采石；
（二）在气象探测环境保护范围内设置影响气象探测设施工作效能的高频电磁辐射装置；
（三）在气象探测环境保护范围内从事其他影响气象探测的行为。
禁止行为 · 「禁止下列危害气象探测环境的行为：」
-/
def check_e597296f2b7a_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e597296f2b7a_22 (x1 x2 x3 : Bool) :
    check_e597296f2b7a_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e597296f2b7a_22, and_assoc]
example : (check_e597296f2b7a_22 false false false, check_e597296f2b7a_22 false false true, check_e597296f2b7a_22 true false false) =
    (false, true, true) := by decide

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文
第四十四条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_e597296f2b7a_44 := reached 20260901
theorem rule_e597296f2b7a_44 (d : Nat) (h : check_e597296f2b7a_44 d) (later : Nat) (le : d ≤ later) :
    check_e597296f2b7a_44 later := reached_later h le
example : ¬ check_e597296f2b7a_44 20260831 ∧ check_e597296f2b7a_44 20260901 := by
  unfold check_e597296f2b7a_44 reached
  decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文
第十五条　为维护水利工程的管理秩序，禁止下列行为：
（一）干预和阻挠工程管理人员履行职责；
（二）拦截、抢占水源、破坏供水、用水、排水秩序；
（三）非工程管理人员操作闸门及各项设备。
禁止行为 · 「为维护水利工程的管理秩序，禁止下列行为：」
-/
def check_7c2b09fcee1e_15 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7c2b09fcee1e_15 (x1 x2 x3 : Bool) :
    check_7c2b09fcee1e_15 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7c2b09fcee1e_15, and_assoc]
example : (check_7c2b09fcee1e_15 false false false, check_7c2b09fcee1e_15 false false true, check_7c2b09fcee1e_15 true false false) =
    (false, true, true) := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文
第二十五条　为保护水利工程及其附属设施的安全完整，禁止下列行为：
（一）毁坏堤、坝、水电站、渠道、水闸、机井、泵站等水利工程建筑物及其附属设施；
（二）在堤、坝、渠坡上放牧或者擅自垦植、铲草、移动护坡砂石及砍伐林木；
（三）在堤、坝的顶、坡、戗台设置有碍安全管理的建筑物及障碍物；
（四）侵占、毁坏通讯、报汛线路、台站、供用电设施及水利物资、器材、设备；
（五）在安全保护范围内进行爆破、炸鱼、烧窑、采石、采矿、挖砂、取土等危及工程安全的活动；
（六）毁坏、盗窃、擅自移动水文、测量、监测设施及界桩、标牌。
禁止行为 · 「为保护水利工程及其附属设施的安全完整，禁止下列行为：」
-/
def check_7c2b09fcee1e_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7c2b09fcee1e_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7c2b09fcee1e_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7c2b09fcee1e_25, and_assoc]
example : (check_7c2b09fcee1e_25 false false false false false false, check_7c2b09fcee1e_25 false false false false false true, check_7c2b09fcee1e_25 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文
第二十六条　为维护水利工程效能，禁止下列行为：
（一）在河道、渠道内修建碍航、阻水及有危害的导流、挑流工程和种植高秆作物或者林木；
（二）在河滩、行洪区、淀泊、蓄滞洪区、水库库区及河流入海口任意围垦和修建阻水建筑物；
（三）在水库、河道、渠道、淀泊内倾倒垃圾、废渣。
禁止行为 · 「为维护水利工程效能，禁止下列行为：」
-/
def check_7c2b09fcee1e_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7c2b09fcee1e_26 (x1 x2 x3 : Bool) :
    check_7c2b09fcee1e_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7c2b09fcee1e_26, and_assoc]
example : (check_7c2b09fcee1e_26 false false false, check_7c2b09fcee1e_26 false false true, check_7c2b09fcee1e_26 true false false) =
    (false, true, true) := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文
第四十条　违反本条例第十五条、第二十七条规定的，责令其停止违法行为，可以并处五十元以上五百元以下的罚款；造成工程设施损害的，应当赔偿损失。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_7c2b09fcee1e_40 := inBand 5000 50000
theorem rule_7c2b09fcee1e_40 (fen : Nat) :
    check_7c2b09fcee1e_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_7c2b09fcee1e_40 4999, check_7c2b09fcee1e_40 5000, check_7c2b09fcee1e_40 50000, check_7c2b09fcee1e_40 50001) =
    (false, true, true, false) := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文
第四十一条　违反本条例第十七条规定，擅自在水利工程管理范围内兴建建设项目的，责令其纠正违法行为，采取补救措施，可以并处一万元以上五万元以下的罚款；工程设施严重影响防洪的，责令限期拆除，逾期不拆除的强行拆除，所需费用由违法者承担。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7c2b09fcee1e_41 := inBand 1000000 5000000
theorem rule_7c2b09fcee1e_41 (fen : Nat) :
    check_7c2b09fcee1e_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7c2b09fcee1e_41 999999, check_7c2b09fcee1e_41 1000000, check_7c2b09fcee1e_41 5000000, check_7c2b09fcee1e_41 5000001) =
    (false, true, true, false) := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文
第四十三条　违反本条例第二十四条规定的，责令其纠正违法行为，没收违法所得，限期排除障碍或者采取补救措施，可以并处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_7c2b09fcee1e_43 := inBand 50000 500000
theorem rule_7c2b09fcee1e_43 (fen : Nat) :
    check_7c2b09fcee1e_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7c2b09fcee1e_43 49999, check_7c2b09fcee1e_43 50000, check_7c2b09fcee1e_43 500000, check_7c2b09fcee1e_43 500001) =
    (false, true, true, false) := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文
第四十五条　违反本条例第二十六条规定的，责令其纠正违法行为，采取补救措施，可以并处五百元以上五万元以下的罚款；严重影响防洪的，限期拆除，逾期不拆除的强行拆除，所需费用由违法者承担；对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「五百元以上五万元以下的罚款」
-/
def check_7c2b09fcee1e_45 := inBand 50000 5000000
theorem rule_7c2b09fcee1e_45 (fen : Nat) :
    check_7c2b09fcee1e_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 4950000 :=
  offset_iff 50000 5000000 fen (by decide)
example : (check_7c2b09fcee1e_45 49999, check_7c2b09fcee1e_45 50000, check_7c2b09fcee1e_45 5000000, check_7c2b09fcee1e_45 5000001) =
    (false, true, true, false) := by decide

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文
第二十二条　禁止下列污染水环境的行为：
（一）向水体排放油类、酸液、碱液或者剧毒废液；
（二）在水体清洗装贮过油类或者有毒有害污染物的车辆和容器；
（三）向水体排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水；
（四）向水体排放含有不符合国家有关放射性污染防治规定和标准的低放射性物质的废水；
（五）排放未经消毒处理或者虽经消毒处理仍不符合国家有关标准的含病原体的污水；
（六）向水体倾倒、排放工业废渣、城镇垃圾和其他废弃物；
（七）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（八）在河流、湖泊、运河、渠道、淀库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、存贮固体废弃物和其他污染物；
（九）通过渗井、渗坑、灌注、裂隙、溶洞、暗管，篡改、伪造监测数据，以逃避现场检查为目的的临时停产，非紧急情况下开启应急排放通道或者不正常运行水污染防治设施等逃避监管的方式排放水污染物；
（十）有关法律法规规定的其他污染水体的行为。
禁止行为 · 「禁止下列污染水环境的行为：」
-/
def check_2fc163dd2369_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_2fc163dd2369_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_2fc163dd2369_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_2fc163dd2369_22, and_assoc]
example : (check_2fc163dd2369_22 false false false false false false false false false false, check_2fc163dd2369_22 false false false false false false false false false true, check_2fc163dd2369_22 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文
第十九条　禁止在永定河流域开展下列行为：
（一）在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物；
（二）在河道、湖泊管理范围内倾倒垃圾、渣土，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
（三）在行洪河道内种植阻碍行洪的林木和高秆作物；
（四）法律、法规规定的其他禁止性行为。
禁止行为 · 「禁止在永定河流域开展下列行为：」
-/
def check_6f3c9167d9fc_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6f3c9167d9fc_19 (x1 x2 x3 x4 : Bool) :
    check_6f3c9167d9fc_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6f3c9167d9fc_19, and_assoc]
example : (check_6f3c9167d9fc_19 false false false false, check_6f3c9167d9fc_19 false false false true, check_6f3c9167d9fc_19 true false false false) =
    (false, true, true) := by decide

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文
第六十一条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_6f3c9167d9fc_61 := reached 20260101
theorem rule_6f3c9167d9fc_61 (d : Nat) (h : check_6f3c9167d9fc_61 d) (later : Nat) (le : d ≤ later) :
    check_6f3c9167d9fc_61 later := reached_later h le
example : ¬ check_6f3c9167d9fc_61 20251231 ∧ check_6f3c9167d9fc_61 20260101 := by
  unfold check_6f3c9167d9fc_61 reached
  decide

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文
第三十九条　在河湖管理范围内禁止下列行为：
（一）建设妨碍行洪的建筑物、构筑物，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪活动；
（二）在行洪河道内种植阻碍行洪的林木和高秆作物；
（三）破坏、侵占、毁损水库大坝、堤防、水闸、护岸、抽水站、排水渠系等防洪工程和水文、通信设施以及防汛备用器材、物料等物资；
（四）在水工程保护范围内从事影响水工程运行或者危害水工程安全的爆破、打井、采石、取土等活动；
（五）围湖造地或者擅自围垦河道；
（六）在饮用水水源保护区内设置排污口；
（七）违法向河湖排放、倾倒废水、废液、废渣和其他废弃物；
（八）其他依法禁止的行为。
禁止行为 · 「在河湖管理范围内禁止下列行为：」
-/
def check_35e914854612_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_35e914854612_39 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_35e914854612_39 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_35e914854612_39, and_assoc]
example : (check_35e914854612_39 false false false false false false false false, check_35e914854612_39 false false false false false false false true, check_35e914854612_39 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文
第八条　有下列情形之一的，公安边防机关不予发放出海边防证件：
（一）未满十六周岁的；
（二）是刑事案件的被告人、犯罪嫌疑人的；
（三）被判处管制、有期徒刑缓刑或者实施假释、保外就医、监（所）外执行的；
（四）人民法院通知有未了结的民事案件不准出境的；
（五）被吊销出海边防证件未满六个月的；
（六）法律、法规规定不得从事出海生产作业的其他情形。
任一情形 · 「有下列情形之一的，公安边防机关不予发放出海边防证件：」
-/
def check_5fe9abf6c46b_8 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5fe9abf6c46b_8 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5fe9abf6c46b_8 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5fe9abf6c46b_8, and_assoc]
example : (check_5fe9abf6c46b_8 false false false false false false, check_5fe9abf6c46b_8 false false false false false true, check_5fe9abf6c46b_8 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文
第九条　公安边防机关收到申请人提交的申请材料后，应当在十五日内进行审核，并对符合条件的发放出海边防证件；对不符合条件的，依法作出不予发放出海边防证件的书面决定。
日数余量 · 「十五日内」
-/
def check_5fe9abf6c46b_9 := remaining .day 15
theorem rule_5fe9abf6c46b_9 (used : Nat) :
    (∃ r : Int, check_5fe9abf6c46b_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5fe9abf6c46b_9 .day 14, check_5fe9abf6c46b_9 .day 15, check_5fe9abf6c46b_9 .day 16, check_5fe9abf6c46b_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文
第十二条　出海船舶进行更新改造或者改变用途、买卖、转让、租借、报废、灭失的，出海船舶所有人或者船长应当在依法办理相关手续后十日内，向船舶所在地公安边防机关申请办理船舶出海边防证件的变更或者注销手续。
出海生产作业人员发生变更的，出海船舶所有人或者船长应当在船舶出海前，向船舶所在地公安边防机关申请办理船舶出海边防证件的变更手续。
日数余量 · 「十日内」
-/
def check_5fe9abf6c46b_12 := remaining .day 10
theorem rule_5fe9abf6c46b_12 (used : Nat) :
    (∃ r : Int, check_5fe9abf6c46b_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5fe9abf6c46b_12 .day 9, check_5fe9abf6c46b_12 .day 10, check_5fe9abf6c46b_12 .day 11, check_5fe9abf6c46b_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文
第十六条　船舶修造企业或者个人建造、改造、拆解出海船舶，应当在依法办理有关手续后十日内，向所在地公安边防机关备案。
日数余量 · 「十日内」
-/
def check_5fe9abf6c46b_16 := remaining .day 10
theorem rule_5fe9abf6c46b_16 (used : Nat) :
    (∃ r : Int, check_5fe9abf6c46b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5fe9abf6c46b_16 .day 9, check_5fe9abf6c46b_16 .day 10, check_5fe9abf6c46b_16 .day 11, check_5fe9abf6c46b_16 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文
第二十七条　出海船舶违反本条例规定，有下列情形之一的，由公安边防机关处以一千元以上五千元以下罚款：
（一）未申请领取、未随船携带或者涂改、伪造、冒用、出借《出海船舶户口簿》的；
（二）未申请办理《出海船舶户口簿》的变更或者注销手续的；
（三）未标明船名、船号、船籍港和悬挂船名牌，或者标明的船名、船号、船籍港和悬挂的船名牌字迹不清晰的；
（四）进出港口、码头或者其他停泊点未办理签证手续的；
（五）因紧急避险或者不可抗力的原因，进入国家、本省禁止或者限制进入的海域和临时性警戒区域，或者搭靠外国籍以及香港、澳门特别行政区和台湾地区的船舶，事后未在规定时限内向公安边防机关报告的。
任一情形 · 「出海船舶违反本条例规定，有下列情形之一的，由公安边防机关处以一千元以上五千元以下罚款：」
-/
def check_5fe9abf6c46b_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5fe9abf6c46b_27 (x1 x2 x3 x4 x5 : Bool) :
    check_5fe9abf6c46b_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5fe9abf6c46b_27, and_assoc]
example : (check_5fe9abf6c46b_27 false false false false false, check_5fe9abf6c46b_27 false false false false true, check_5fe9abf6c46b_27 true false false false false) =
    (false, true, true) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文
第二十八条　出海船舶及其生产作业人员有下列情形之一的，由公安边防机关处以五千元以上二万元以下罚款；情节严重的，可以并处吊销出海边防证件：
（一）遮盖、涂改、伪造或者擅自拆换船名、船号、船籍港、船名牌的；
（二）违反规定进入国家、本省禁止或者限制进入的海域和临时性警戒区域经劝阻拒绝离开的；
（三）违反规定擅自搭靠外国籍或者香港、澳门特别行政区和台湾地区船舶的；
（四）非客运船舶载客出海的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_5fe9abf6c46b_28 := inBand 500000 2000000
theorem rule_5fe9abf6c46b_28 (fen : Nat) :
    check_5fe9abf6c46b_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_5fe9abf6c46b_28 499999, check_5fe9abf6c46b_28 500000, check_5fe9abf6c46b_28 2000000, check_5fe9abf6c46b_28 2000001) =
    (false, true, true, false) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文
第二十九条　发生海事、渔事纠纷或者其他纠纷后，非法限制他人人身自由或者扣押他人的船舶、船上物品或者其他财物的，由公安边防机关处以一万元以上三万元以下罚款；情节严重的，可以并处吊销出海边防证件；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_5fe9abf6c46b_29 := inBand 1000000 3000000
theorem rule_5fe9abf6c46b_29 (fen : Nat) :
    check_5fe9abf6c46b_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_5fe9abf6c46b_29 999999, check_5fe9abf6c46b_29 1000000, check_5fe9abf6c46b_29 3000000, check_5fe9abf6c46b_29 3000001) =
    (false, true, true, false) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第二十三条　有下列情形之一的，当事人申请法律援助不受经济困难条件的限制：
（一）英雄烈士近亲属为维护英雄烈士的人格权益；
（二）因见义勇为行为主张相关民事权益；
（三）再审改判无罪请求国家赔偿；
（四）遭受虐待、遗弃或者家庭暴力的受害人主张相关权益；
（五）独生子女伤残或者死亡、未再生育或者收养子女的家庭成员，主张相关民事权益；
（六）七十周岁以上老年人就本条例第二十二条规定事项，主张相关权益；
（七）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一的，当事人申请法律援助不受经济困难条件的限制：」
-/
def check_78fa0e06bc4f_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_78fa0e06bc4f_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_78fa0e06bc4f_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_78fa0e06bc4f_23, and_assoc]
example : (check_78fa0e06bc4f_23 false false false false false false false, check_78fa0e06bc4f_23 false false false false false false true, check_78fa0e06bc4f_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第二十六条　法律援助机构应当自作出给予法律援助决定之日起三日内依法指派法律援助人员，并将确定的法律援助人员姓名、联系方式告知受援人。
人民法院、人民检察院、公安机关通知法律援助机构指派律师的，法律援助机构应当自收到通知之日起三日内指派律师并通知相关机关。
日数余量 · 「自作出给予法律援助决定之日起三日内」
-/
def check_78fa0e06bc4f_26 := remaining .day 3
theorem rule_78fa0e06bc4f_26 (used : Nat) :
    (∃ r : Int, check_78fa0e06bc4f_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_78fa0e06bc4f_26 .day 2, check_78fa0e06bc4f_26 .day 3, check_78fa0e06bc4f_26 .day 4, check_78fa0e06bc4f_26 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第三十一条　法律援助机构收到法律援助申请后，应当在七日内进行审查，作出是否给予法律援助的决定。经审查认为申请人提交的材料不齐全的，应当一次性告知申请人需要补充的材料或者要求申请人作出说明，申请人未按照要求补充材料或者作出说明的，视为撤回申请。申请人提交的材料需要查证的，应当向有关单位或者个人查证，有关单位或者个人应当如实提供有关情况和材料。
对符合法律援助条件的，法律援助机构应当指派法律援助人员为受援人提供法律援助；对不符合法律援助条件的，应当以书面形式告知申请人理由。
日数余量 · 「七日内」
-/
def check_78fa0e06bc4f_31 := remaining .day 7
theorem rule_78fa0e06bc4f_31 (used : Nat) :
    (∃ r : Int, check_78fa0e06bc4f_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_78fa0e06bc4f_31 .day 6, check_78fa0e06bc4f_31 .day 7, check_78fa0e06bc4f_31 .day 8, check_78fa0e06bc4f_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第三十四条　申请人、受援人对法律援助机构不予法律援助、终止法律援助的决定有异议的，可以自收到决定之日起十五日内向设立该法律援助机构的司法行政部门提出。
司法行政部门应当自收到异议之日起五日内作出维持法律援助机构决定或者责令法律援助机构改正的决定，并书面告知申请人、受援人。
申请人、受援人对司法行政部门维持法律援助机构决定不服的，可以依法申请行政复议或者提起行政诉讼。
日数余量 · 「自收到决定之日起十五日内」
-/
def check_78fa0e06bc4f_34 := remaining .day 15
theorem rule_78fa0e06bc4f_34 (used : Nat) :
    (∃ r : Int, check_78fa0e06bc4f_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_78fa0e06bc4f_34 .day 14, check_78fa0e06bc4f_34 .day 15, check_78fa0e06bc4f_34 .day 16, check_78fa0e06bc4f_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第五十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_78fa0e06bc4f_50 := reached 20250101
theorem rule_78fa0e06bc4f_50 (d : Nat) (h : check_78fa0e06bc4f_50 d) (later : Nat) (le : d ≤ later) :
    check_78fa0e06bc4f_50 later := reached_later h le
example : ¬ check_78fa0e06bc4f_50 20241231 ∧ check_78fa0e06bc4f_50 20250101 := by
  unfold check_78fa0e06bc4f_50 reached
  decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文
第十八条　省人民政府自然资源主管部门按照职责负责相关测绘资质审查，发放测绘资质证书。省人民政府自然资源主管部门受理测绘资质申请后，应当在十五个工作日内作出批准或者不予批准测绘资质的决定。作出批准决定的，应当在十个工作日内，向申请单位颁发测绘资质证书；作出不予批准决定的，应当告知申请单位享有依法申请行政复议或者提起行政诉讼的权利，并说明不予批准的理由。因特殊情况不能按期作出决定的，经主要负责人批准，可以延长十个工作日。
工作日数余量 · 「十五个工作日内」
-/
def check_cd176c1254da_18 := remaining .workday 15
theorem rule_cd176c1254da_18 (used : Nat) :
    (∃ r : Int, check_cd176c1254da_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_cd176c1254da_18 .workday 14, check_cd176c1254da_18 .workday 15, check_cd176c1254da_18 .workday 16, check_cd176c1254da_18 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文
第四十九条　违反本条例规定，卫星导航定位基准站建设单位未报备案的，给予警告，责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。
卫星导航定位基准站的建设和运行、维护不符合国家标准、要求的，给予警告，责令限期改正，没收违法所得和测绘成果，并处三十万元以上五十万元以下的罚款；逾期不改正的，没收相关设备；对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_cd176c1254da_49 := inBand 10000000 30000000
theorem rule_cd176c1254da_49 (fen : Nat) :
    check_cd176c1254da_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_cd176c1254da_49 9999999, check_cd176c1254da_49 10000000, check_cd176c1254da_49 30000000, check_cd176c1254da_49 30000001) =
    (false, true, true, false) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文
第十八条　有批准权的人民政府海洋行政主管部门应当根据海洋功能区划和海域使用规划，对海域使用申请进行审核，征求本级生态环境、交通运输、渔业等部门和海事管理机构的意见后，提出审核意见，报本级人民政府批准。
有批准权的人民政府应当自本级海洋行政主管部门受理海域使用申请之日起二十个工作日内，作出批准或者不予批准项目用海的决定。在作出批准项目用海的决定前需要由下级人民政府签署意见的，下级人民政府应当自收到海域使用申请之日起十个工作日内签署意见。
前款规定的时间不包括依法需要进行海域勘测、专家评审、听证和招标、拍卖出让的时间。
工作日数余量 · 「自本级海洋行政主管部门受理海域使用申请之日起二十个工作日内」
-/
def check_67c069c82dd8_18 := remaining .workday 20
theorem rule_67c069c82dd8_18 (used : Nat) :
    (∃ r : Int, check_67c069c82dd8_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_67c069c82dd8_18 .workday 19, check_67c069c82dd8_18 .workday 20, check_67c069c82dd8_18 .workday 21, check_67c069c82dd8_18 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文
第十九条　有批准权的人民政府批准项目用海申请的，应当自作出批准项目用海决定之日起十个工作日内登记造册，向海域使用申请人颁发海域使用权证书，并向社会公告；不予批准项目用海申请的，应当作出书面决定，说明理由，并在作出决定之日起十个工作日内送达申请人。
工作日数余量 · 「自作出批准项目用海决定之日起十个工作日内」
-/
def check_67c069c82dd8_19 := remaining .workday 10
theorem rule_67c069c82dd8_19 (used : Nat) :
    (∃ r : Int, check_67c069c82dd8_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_67c069c82dd8_19 .workday 9, check_67c069c82dd8_19 .workday 10, check_67c069c82dd8_19 .workday 11, check_67c069c82dd8_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文
第二十条　海域使用申请有下列情形之一的，不予批准：
（一）不符合海洋功能区划和海域使用规划的；
（二）严重影响或者破坏海洋资源、环境、自然景观和生态平衡的；
（三）造成航道、港区堵塞、淤积，影响锚地、港口生产作业，或者临近港区使用海域影响港口安全的；
（四）对妨碍国防安全和军事用海需要有重大影响的；
（五）妨碍海上交通安全的；
（六）造成岸滩侵蚀或者危害海堤等海岸工程安全的；
（七）对海洋自然保护区有不利影响的；
（八）申请使用海域的界址、面积不准确的；
（九）申请使用的海域存在使用权纠纷的；
（十）提供虚假材料的；
（十一）法律、法规禁止使用海域的其他情形。
任一情形 · 「海域使用申请有下列情形之一的，不予批准：」
-/
def check_67c069c82dd8_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_67c069c82dd8_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_67c069c82dd8_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_67c069c82dd8_20, and_assoc]
example : (check_67c069c82dd8_20 false false false false false false false false false false false, check_67c069c82dd8_20 false false false false false false false false false false true, check_67c069c82dd8_20 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文
第四十二条　违反本条例第三十五条的规定非法采砂的，责令停止违法行为，没收违法所得，并处五千元以上五万元以下的罚款；情节严重的，除没收违法所得外，并处五万元以上十万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_67c069c82dd8_42 := inBand 500000 5000000
theorem rule_67c069c82dd8_42 (fen : Nat) :
    check_67c069c82dd8_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_67c069c82dd8_42 499999, check_67c069c82dd8_42 500000, check_67c069c82dd8_42 5000000, check_67c069c82dd8_42 5000001) =
    (false, true, true, false) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第十六条　经营者提供商品或者服务有下列情形之一的，属于欺诈行为：
（一）在销售的商品中掺杂、掺假，以假充真，以次充好，以不合格商品冒充合格商品的；
（二）销售国家明令淘汰并停止销售的商品的；
（三）使用不合格计量器具或者破坏计量器具准确度的；
（四）骗取消费者价款、费用而不提供或者不按照约定提供商品、服务的；
（五）用虚假或者引人误解的宣传误导消费者的；
（六）开展预收款服务的经营者终止服务，未事先通知消费者又无法联络的；
（七）为消费者提供修理、加工、安装、装饰装修等服务时谎报用工用料，损坏、偷换零部件或者材料，使用不合格或者与约定不相符的零部件或者材料，更换不需要更换的零部件，或者偷工减料、加收费用的；
（八）从事职业介绍、婚姻介绍、房屋租售、出境出国、家政服务等中介服务时提供虚假信息或者采取欺骗、恶意串通等手段损害消费者权益的。
任一情形 · 「经营者提供商品或者服务有下列情形之一的，属于欺诈行为：」
-/
def check_e832468b6ebf_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_e832468b6ebf_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_e832468b6ebf_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_e832468b6ebf_16, and_assoc]
example : (check_e832468b6ebf_16 false false false false false false false false, check_e832468b6ebf_16 false false false false false false false true, check_e832468b6ebf_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第二十三条　经营者因提供的商品或者服务不符合质量要求，履行退货、退款、更换、重作、修理等义务，不得故意拖延或者无理拒绝。
有下列行为之一的，视为故意拖延或者无理拒绝：
（一）自消费者提出承担责任要求后，十五日内不作答复的；
（二）接到有关行政部门或者消费者权益保护委员会要求处理消费者投诉的通知后，十五日内不作答复的；
（三）经有关行政部门依法认定为不合格商品，自消费者提出退货要求之日起超过十五日未退货的；
（四）自国家规定、当事人约定期满之日或者不符合质量要求的自消费者提出要求之日起，无正当理由拒不履行退货、退款、更换、重作、修理、补足商品数量或者服务次数、赔偿损失等义务超过十五日的；
（五）法律、法规规定的其他行为。
任一情形 · 「有下列行为之一的，视为故意拖延或者无理拒绝：」
-/
def check_e832468b6ebf_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e832468b6ebf_23 (x1 x2 x3 x4 x5 : Bool) :
    check_e832468b6ebf_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e832468b6ebf_23, and_assoc]
example : (check_e832468b6ebf_23 false false false false false, check_e832468b6ebf_23 false false false false true, check_e832468b6ebf_23 true false false false false) =
    (false, true, true) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第四十条　营利性非学历教育培训服务经营者，应当如实告知消费者教育培训内容设置、师资状况、费用标准等情况。法律、行政法规对其有资质资格要求的，应当依法取得资质资格。
营利性非学历教育培训服务经营者有下列情形之一，消费者提出退学要求的，经营者应当自消费者提出要求之日起五日内退还全部教育培训费用，并承担相应的赔偿责任：
（一）以虚假的教育培训成果、就业保证等诱导消费者的；
（二）安排不合格人员从事教学活动的；
（三）教育培训场所、设备设施不符合安全规定的；
（四）以不正当手段迫使消费者终止学业的；
（五）擅自变更教育培训地址的。
任一情形 · 「营利性非学历教育培训服务经营者有下列情形之一，消费者提出退学要求的，经营者应当自消费者提出要求之日起五日内退还全部教育培训费用，并承担相应的赔偿责任：」
-/
def check_e832468b6ebf_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e832468b6ebf_40 (x1 x2 x3 x4 x5 : Bool) :
    check_e832468b6ebf_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e832468b6ebf_40, and_assoc]
example : (check_e832468b6ebf_40 false false false false false, check_e832468b6ebf_40 false false false false true, check_e832468b6ebf_40 true false false false false) =
    (false, true, true) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第五十五条　消费者向有关行政部门投诉后，有关行政部门应当在收到消费者投诉之日起七个工作日内作出是否受理的决定。决定予以受理且争议双方同意调解的，应当组织调解并告知调解的时间、地点、调解人员等事项；决定不予受理的，应当告知消费者不予受理的理由。
工作日数余量 · 「七个工作日内」
-/
def check_e832468b6ebf_55 := remaining .workday 7
theorem rule_e832468b6ebf_55 (used : Nat) :
    (∃ r : Int, check_e832468b6ebf_55 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_e832468b6ebf_55 .workday 6, check_e832468b6ebf_55 .workday 7, check_e832468b6ebf_55 .workday 8, check_e832468b6ebf_55 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第五十六条　组织调解的行政部门应当在六十日内终结调解。达成调解协议的，应当制作书面调解协议书，当事人应当按照调解协议履行；未能达成调解协议的，应当终止调解。
当事人认为无需制作书面调解协议书的，经当事人同意，调解协议可以采取口头形式，调解人员应当予以记录备查。
日数余量 · 「六十日内」
-/
def check_e832468b6ebf_56 := remaining .day 60
theorem rule_e832468b6ebf_56 (used : Nat) :
    (∃ r : Int, check_e832468b6ebf_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_e832468b6ebf_56 .day 59, check_e832468b6ebf_56 .day 60, check_e832468b6ebf_56 .day 61, check_e832468b6ebf_56 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第六十七条　经营者有下列行为之一的，由工商行政管理部门或者其他有关行政部门责令改正；逾期不改正的，处以一万元以上三万元以下的罚款：
（一）违反第二十五条、第二十六条规定，超额发放预付凭证、额外收取费用、拒绝挂失的；
（二）违反第三十二条规定，物业服务经营者侵害业主权益的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_e832468b6ebf_67 := inBand 1000000 3000000
theorem rule_e832468b6ebf_67 (fen : Nat) :
    check_e832468b6ebf_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e832468b6ebf_67 999999, check_e832468b6ebf_67 1000000, check_e832468b6ebf_67 3000000, check_e832468b6ebf_67 3000001) =
    (false, true, true, false) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第二十八条　开展消防设施维护保养检测、消防安全评估等业务的消防技术服务机构，应当符合国家规定的从业条件，依法从事消防技术服务，并对服务质量负责。
消防技术服务机构承接业务应当依法与委托人签订消防技术服务合同，并按照合同约定履行义务。
消防技术服务机构应当在消防技术服务项目完成后五日内，按照国家有关规定通过社会消防技术服务信息系统将服务项目以及出具的书面文件向社会公开，接受监督。
消防救援机构对消防技术服务机构的从业活动实施监督管理。
日数余量 · 「五日内」
-/
def check_7f6d626aee9b_28 := remaining .day 5
theorem rule_7f6d626aee9b_28 (used : Nat) :
    (∃ r : Int, check_7f6d626aee9b_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_7f6d626aee9b_28 .day 4, check_7f6d626aee9b_28 .day 5, check_7f6d626aee9b_28 .day 6, check_7f6d626aee9b_28 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第七十一条　违反本条例第二十四条规定的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7f6d626aee9b_71 := inBand 100000 500000
theorem rule_7f6d626aee9b_71 (fen : Nat) :
    check_7f6d626aee9b_71 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7f6d626aee9b_71 99999, check_7f6d626aee9b_71 100000, check_7f6d626aee9b_71 500000, check_7f6d626aee9b_71 500001) =
    (false, true, true, false) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第七十二条　违反本条例第二十八条第三款规定的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_7f6d626aee9b_72 := inBand 100000 300000
theorem rule_7f6d626aee9b_72 (fen : Nat) :
    check_7f6d626aee9b_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_7f6d626aee9b_72 99999, check_7f6d626aee9b_72 100000, check_7f6d626aee9b_72 300000, check_7f6d626aee9b_72 300001) =
    (false, true, true, false) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第七十三条　违反本条例规定，有下列行为之一的，由住房和城乡建设主管部门、消防救援机构按照各自职权责令停止施工或者停产停业，并处三万元以上三十万元以下罚款：
（一）经住房和城乡建设主管部门消防设计审查合格的建设工程，变更消防设计未重新申报审查或者审查不合格，擅自施工；
（二）经消防安全检查合格的公众聚集场所，变更场所名称、地址、消防安全责任人、使用性质或者扩建、改建、装修，未重新申请消防安全检查或者经检查不合格，擅自投入使用、营业。
任一情形 · 「违反本条例规定，有下列行为之一的，由住房和城乡建设主管部门、消防救援机构按照各自职权责令停止施工或者停产停业，并处三万元以上三十万元以下罚款：」
-/
def check_7f6d626aee9b_73 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7f6d626aee9b_73 (x1 x2 : Bool) :
    check_7f6d626aee9b_73 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7f6d626aee9b_73]
example : (check_7f6d626aee9b_73 false false, check_7f6d626aee9b_73 false true, check_7f6d626aee9b_73 true false) =
    (false, true, true) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第七十四条　违反本条例规定，大型商业综合体、高层公共建筑、地下公共建筑和人员密集场所未采取在显著位置设置疏散示意图或者通过张贴图画、广播、视像等方式告知公众火灾危险、自救逃生方法以及安全出口、疏散通道、灭火器材位置的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_7f6d626aee9b_74 := inBand 100000 1000000
theorem rule_7f6d626aee9b_74 (fen : Nat) :
    check_7f6d626aee9b_74 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7f6d626aee9b_74 99999, check_7f6d626aee9b_74 100000, check_7f6d626aee9b_74 1000000, check_7f6d626aee9b_74 1000001) =
    (false, true, true, false) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第七十五条　违反本条例规定，人员密集场所在使用、营业期间进行电焊、气焊、气割、砂轮切割、油漆等具有火灾、爆炸危险作业的，由消防救援机构责令停止违法行为，对单位处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7f6d626aee9b_75 := inBand 500000 5000000
theorem rule_7f6d626aee9b_75 (fen : Nat) :
    check_7f6d626aee9b_75 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7f6d626aee9b_75 499999, check_7f6d626aee9b_75 500000, check_7f6d626aee9b_75 5000000, check_7f6d626aee9b_75 5000001) =
    (false, true, true, false) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第七十六条　单位违反本条例规定，有下列行为之一的，责令改正，处一千元以上五千元以下罚款；情节严重的，处五千元以上五万元以下罚款：
（一）违反消防安全管理规定在博物馆和文物保护单位及其周边举办活动；
（二）施工现场未设置与建设进度相适应的临时消防给水管道、消防水源或者消防车通道；
（三）施工现场搭建的临时建筑、临时设施不符合消防技术标准和管理规定。
前款第一项行为，由消防救援机构作出处罚；前款第二项、第三项行为，由有关部门移交消防救援机构作出处罚。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_7f6d626aee9b_76 := inBand 100000 500000
theorem rule_7f6d626aee9b_76 (fen : Nat) :
    check_7f6d626aee9b_76 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7f6d626aee9b_76 99999, check_7f6d626aee9b_76 100000, check_7f6d626aee9b_76 500000, check_7f6d626aee9b_76 500001) =
    (false, true, true, false) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第七十八条　单位违反本条例规定，导致火灾发生或者损失扩大的，由消防救援机构处五千元以上五万元以下罚款。
单位存有火灾隐患经消防救援机构、住房和城乡建设主管部门、乡镇人民政府、街道办事处、公安派出所责令改正后，不及时采取措施消除，导致火灾发生或者损失扩大的，依照前款从重处罚。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_7f6d626aee9b_78 := inBand 500000 5000000
theorem rule_7f6d626aee9b_78 (fen : Nat) :
    check_7f6d626aee9b_78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7f6d626aee9b_78 499999, check_7f6d626aee9b_78 500000, check_7f6d626aee9b_78 5000000, check_7f6d626aee9b_78 5000001) =
    (false, true, true, false) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第七十九条　违反本条例第四十三条第二款规定，危害消防公共安全的，由消防救援机构责令改正，拒不改正的，对经营性单位处二千元以上一万元以下罚款，对个人处警告或者一百元以上五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_7f6d626aee9b_79 := inBand 200000 1000000
theorem rule_7f6d626aee9b_79 (fen : Nat) :
    check_7f6d626aee9b_79 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7f6d626aee9b_79 199999, check_7f6d626aee9b_79 200000, check_7f6d626aee9b_79 1000000, check_7f6d626aee9b_79 1000001) =
    (false, true, true, false) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第八十三条　本条例自2024年11月9日起施行。
施行日 · 「本条例自2024年11月9日起施行。」
-/
def check_7f6d626aee9b_83 := reached 20241109
theorem rule_7f6d626aee9b_83 (d : Nat) (h : check_7f6d626aee9b_83 d) (later : Nat) (le : d ≤ later) :
    check_7f6d626aee9b_83 later := reached_later h le
example : ¬ check_7f6d626aee9b_83 20241108 ∧ check_7f6d626aee9b_83 20241109 := by
  unfold check_7f6d626aee9b_83 reached
  decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第二十二条　价格主管部门应当自受理之日起七个工作日内作出价格认定结论；涉案财物属于鲜活易腐物品的，价格主管部门应当在二十四小时内作出价格认定结论；另有约定的，应当在约定期限内作出价格认定结论。
价格认定过程中补充或者重新提取认定材料所需时间，不计入价格认定时限。
提出机关收到价格认定结论书后，应当及时告知当事人。
工作日数余量 · 「自受理之日起七个工作日内」
-/
def check_a2ba1dbb9968_22 := remaining .workday 7
theorem rule_a2ba1dbb9968_22 (used : Nat) :
    (∃ r : Int, check_a2ba1dbb9968_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_a2ba1dbb9968_22 .workday 6, check_a2ba1dbb9968_22 .workday 7, check_a2ba1dbb9968_22 .workday 8, check_a2ba1dbb9968_22 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第二十九条　有下列情形之一的，价格主管部门不予受理复核：
（一）提出机关对该案件已经依照当时的法律、法规规定审理结案，且未进入其他司法、行政程序的；
（二）超出复核申请期限的；
（三）价格认定完成后，涉案财物灭失或者实物形态发生较大变化，提出机关或者有关机关不能确认价格认定标的在价格认定基准日时的基本情况和实物形态的；
（四）价格认定复核申请书所提异议事项不属于价格认定范围的；
（五）提出机关或者有关机关没有明确提出复核的事实依据和具体理由的；
（六）对影响价格认定结论的事实存在争议，提出机关或者有关机关无法确认或者缺少相关专业部门出具的审核、检测、鉴定报告或者意见的；
（七）提出复核的价格认定事项中，价格认定标的、基准日或者价格内涵与原价格认定协助书或者复核申请书所载内容不一致的；
（八）不予受理复核的其他情形。
任一情形 · 「有下列情形之一的，价格主管部门不予受理复核：」
-/
def check_a2ba1dbb9968_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a2ba1dbb9968_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a2ba1dbb9968_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a2ba1dbb9968_29, and_assoc]
example : (check_a2ba1dbb9968_29 false false false false false false false false, check_a2ba1dbb9968_29 false false false false false false false true, check_a2ba1dbb9968_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第三十二条　有下列情形之一的，价格主管部门应当撤销原价格认定结论或者复核决定，并作出新的价格认定结论或者复核决定：
（一）程序不符合规定的；
（二）适用依据错误的；
（三）选用方法不当的；
（四）采用参数不合理的；
（五）测算错误的；
（六）应当予以撤销的其他情形。
任一情形 · 「有下列情形之一的，价格主管部门应当撤销原价格认定结论或者复核决定，并作出新的价格认定结论或者复核决定：」
-/
def check_a2ba1dbb9968_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a2ba1dbb9968_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a2ba1dbb9968_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a2ba1dbb9968_32, and_assoc]
example : (check_a2ba1dbb9968_32 false false false false false false, check_a2ba1dbb9968_32 false false false false false true, check_a2ba1dbb9968_32 true false false false false false) =
    (false, true, true) := by decide

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文
第六条　生产经营清真食品的单位应当具备下列条件：
（一）从业人员中有清真饮食习惯的少数民族人员应占一定比例，具体比例由各设区市人民政府视情况确定；
（二）主要管理人员中必须配备有清真饮食习惯的少数民族人员；
（三）原料采购、主要烹饪、仓库保管等关键岗位必须配备有清真饮食习惯的少数民族人员；
（四）清真食品的运输车辆、计量器具、检验工具、储藏容器和加工、出售场地必须专用。
全部条件 · 「生产经营清真食品的单位应当具备下列条件：」
-/
def check_68f1d18be020_6 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_68f1d18be020_6 (x1 x2 x3 x4 : Bool) :
    check_68f1d18be020_6 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_68f1d18be020_6, and_assoc]
example : (check_68f1d18be020_6 true true true true, check_68f1d18be020_6 true true true false, check_68f1d18be020_6 false true true true) =
    (true, false, false) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第十八条　申请水产苗种生产许可证应当具备下列条件：
（一）有固定的生产场所，水源充足，水质符合渔业用水标准；
（二）生产条件和设施符合水产苗种生产技术操作规程的要求；
（三）有与水产苗种生产、质量检验相适应的专业技术人员；
（四）繁殖用的亲体来源于原种场、良种场，符合种质标准。
全部条件 · 「申请水产苗种生产许可证应当具备下列条件：」
-/
def check_02a90266dee8_18 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_02a90266dee8_18 (x1 x2 x3 x4 : Bool) :
    check_02a90266dee8_18 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_02a90266dee8_18, and_assoc]
example : (check_02a90266dee8_18 true true true true, check_02a90266dee8_18 true true true false, check_02a90266dee8_18 false true true true) =
    (true, false, false) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第二十七条　申领捕捞许可证应当具备下列条件：
（一）有渔业船舶检验证书；
（二）有渔业船舶登记证书；
（三）国务院渔业行政主管部门规定的其他条件。
全部条件 · 「申领捕捞许可证应当具备下列条件：」
-/
def check_02a90266dee8_27 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_02a90266dee8_27 (x1 x2 x3 : Bool) :
    check_02a90266dee8_27 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_02a90266dee8_27, and_assoc]
example : (check_02a90266dee8_27 true true true, check_02a90266dee8_27 true true false, check_02a90266dee8_27 false true true) =
    (true, false, false) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第五十条　县级以上人民政府渔业行政主管部门和其所属的渔政监督管理机构及其工作人员有下列行为之一的，依法给予行政处分：
（一）不按规定核发许可证、分配捕捞限额的；
（二）不按规定颁发苗种质量合格证的；
（三）参与和从事渔业生产经营活动的；
（四）养殖水域遭到重大污染不采取措施，造成严重后果的；
（五）其他玩忽职守不履行法定义务、滥用职权的。
任一情形 · 「县级以上人民政府渔业行政主管部门和其所属的渔政监督管理机构及其工作人员有下列行为之一的，依法给予行政处分：」
-/
def check_02a90266dee8_50 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_02a90266dee8_50 (x1 x2 x3 x4 x5 : Bool) :
    check_02a90266dee8_50 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_02a90266dee8_50, and_assoc]
example : (check_02a90266dee8_50 false false false false false, check_02a90266dee8_50 false false false false true, check_02a90266dee8_50 true false false false false) =
    (false, true, true) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第五十八条　违反本条例第四十五条规定，伪造、变造、冒用、转让、涂改、出租、买卖无公害水产品产地认定证书、产品认证证书和标志。由县级以上人民政府有关部门，依照各自职责，责令限期改正，没收违法所得，并处两千元以上二万元以下罚款。
罚款区间 · 「两千元以上二万元以下罚款」
-/
def check_02a90266dee8_58 := inBand 200000 2000000
theorem rule_02a90266dee8_58 (fen : Nat) :
    check_02a90266dee8_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_02a90266dee8_58 199999, check_02a90266dee8_58 200000, check_02a90266dee8_58 2000000, check_02a90266dee8_58 2000001) =
    (false, true, true, false) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第十九条　有下列情形之一的，渔业船舶所有者或者经营者应当向渔业船舶检验机构申报临时检验：
（一）因不符合水上交通安全或者生态环境保护法律、法规的有关要求被责令检验的；
（二）因发生事故而影响船舶安全航行、作业技术条件的；
（三）改变检验证书所限定的航区或者用途的；
（四）检验证书失效的；
（五）涉及渔业船舶安全的维修或者改装的；
（六）变更渔业船舶检验机构、船名、船籍港的；
（七）国家规定的其他情形。
任一情形 · 「有下列情形之一的，渔业船舶所有者或者经营者应当向渔业船舶检验机构申报临时检验：」
-/
def check_aadfa7586b43_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_aadfa7586b43_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_aadfa7586b43_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_aadfa7586b43_19, and_assoc]
example : (check_aadfa7586b43_19 false false false false false false false, check_aadfa7586b43_19 false false false false false false true, check_aadfa7586b43_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第三十二条　渔业船舶有下列情形之一的，县级以上人民政府渔业行政主管部门可以禁止其离港，或者责令其停航、改航、停止作业：
（一）处于不适航或者不适拖状态的；
（二）发生交通事故后正在调查处理尚未结案的；
（三）未依法向负有行政管理职责的部门缴纳应当承担的费用，也未提供担保的；
（四）法律、法规规定的其他情形。
任一情形 · 「渔业船舶有下列情形之一的，县级以上人民政府渔业行政主管部门可以禁止其离港，或者责令其停航、改航、停止作业：」
-/
def check_aadfa7586b43_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_aadfa7586b43_32 (x1 x2 x3 x4 : Bool) :
    check_aadfa7586b43_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_aadfa7586b43_32, and_assoc]
example : (check_aadfa7586b43_32 false false false false, check_aadfa7586b43_32 false false false true, check_aadfa7586b43_32 true false false false) =
    (false, true, true) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第五十七条　违反本条例规定，未取得渔业船网工具指标批准书制造、改造海洋捕捞渔业船舶的，由县级以上人民政府渔业行政主管部门责令限期改正，没收制造、改造的船舶及其设备、部件；对委托制造者和委托改造者，处十万元以上五十万元以下的罚款；对制造者和改造者，责令停产停业，没收违法所得，并处二十万元以上一百万元以下的罚款。
未按照渔业船网工具指标批准书确定的内容制造、改造海洋捕捞渔业船舶的，由县级以上人民政府渔业行政主管部门责令停止制造、改造，限期改正；逾期不改正的，没收制造、改造的船舶及其设备、部件；对委托制造者和委托改造者，处五万元以上三十万元以下的罚款；对制造者和改造者，没收违法所得，并处十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_aadfa7586b43_57 := inBand 20000000 100000000
theorem rule_aadfa7586b43_57 (fen : Nat) :
    check_aadfa7586b43_57 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_aadfa7586b43_57 19999999, check_aadfa7586b43_57 20000000, check_aadfa7586b43_57 100000000, check_aadfa7586b43_57 100000001) =
    (false, true, true, false) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第五十八条　违反本条例规定，渔业船舶未按规定悬挂船名牌的，由县级以上人民政府渔业行政主管部门责令限期改正；逾期不改正的，对渔业船舶所有者或者经营者处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_aadfa7586b43_58 := inBand 20000 100000
theorem rule_aadfa7586b43_58 (fen : Nat) :
    check_aadfa7586b43_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_aadfa7586b43_58 19999, check_aadfa7586b43_58 20000, check_aadfa7586b43_58 100000, check_aadfa7586b43_58 100001) =
    (false, true, true, false) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第五十九条　违反本条例规定，海洋渔业船舶未配备或者未正常使用安全通信导航和船位监测终端设备的，由县级以上人民政府渔业行政主管部门禁止其离港，责令限期改正，并对违法船舶的所有者或者经营者处二万元以上二十万元以下的罚款，对船长或者责任船员处二千元以上二万元以下的罚款，暂扣船长或者责任船员的船员证书三个月至十二个月；情节严重的，吊销船长或者责任船员的船员证书。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_aadfa7586b43_59 := inBand 2000000 20000000
theorem rule_aadfa7586b43_59 (fen : Nat) :
    check_aadfa7586b43_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_aadfa7586b43_59 1999999, check_aadfa7586b43_59 2000000, check_aadfa7586b43_59 20000000, check_aadfa7586b43_59 20000001) =
    (false, true, true, false) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第六十条　违反本条例规定，海洋渔业船舶出海从事捕捞养殖作业未编组的，由县级以上人民政府渔业行政主管部门责令限期改正，并可以对船长处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_aadfa7586b43_60 := inBand 200000 500000
theorem rule_aadfa7586b43_60 (fen : Nat) :
    check_aadfa7586b43_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_aadfa7586b43_60 199999, check_aadfa7586b43_60 200000, check_aadfa7586b43_60 500000, check_aadfa7586b43_60 500001) =
    (false, true, true, false) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第六十一条　违反本条例规定，利用养殖渔业船舶从事捕捞作业的，由县级以上人民政府渔业行政主管部门没收渔获物和违法所得，并处十万元以下的罚款；情节严重的，可以没收渔具和渔船。
违反本条例规定，无船名船号、无船舶证书、无船籍港的船舶从事渔业活动的，由县级以上人民政府渔业行政主管部门没收渔获物、违法所得、渔具和船舶，并处十万元以下的罚款。
违反本条例规定，明知是无船名船号、无船舶证书、无船籍港从事渔业活动的船舶，向其供油、供水、供冰或者代冻、收购、销售、转载其渔获物的，由县级以上人民政府渔业行政主管部门没收渔获物和违法所得，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_aadfa7586b43_61 := inBand 1000000 5000000
theorem rule_aadfa7586b43_61 (fen : Nat) :
    check_aadfa7586b43_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_aadfa7586b43_61 999999, check_aadfa7586b43_61 1000000, check_aadfa7586b43_61 5000000, check_aadfa7586b43_61 5000001) =
    (false, true, true, false) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第六十五条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_aadfa7586b43_65 := reached 20230901
theorem rule_aadfa7586b43_65 (d : Nat) (h : check_aadfa7586b43_65 d) (later : Nat) (le : d ≤ later) :
    check_aadfa7586b43_65 later := reached_later h le
example : ¬ check_aadfa7586b43_65 20230831 ∧ check_aadfa7586b43_65 20230901 := by
  unfold check_aadfa7586b43_65 reached
  decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第二十条　需要临时使用港口岸线的，应当向港口所在地设区的市人民政府港口行政管理部门提出书面申请。书面申请包括临时使用的期限、范围、功能、恢复措施等事项。
港口所在地设区的市人民政府港口行政管理部门应当自受理申请之日起二十个工作日内，作出批准或者不予批准的决定。作出批准决定前，应当征求海事管理机构的意见。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_eec7fa385f1c_20 := remaining .workday 20
theorem rule_eec7fa385f1c_20 (used : Nat) :
    (∃ r : Int, check_eec7fa385f1c_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_eec7fa385f1c_20 .workday 19, check_eec7fa385f1c_20 .workday 20, check_eec7fa385f1c_20 .workday 21, check_eec7fa385f1c_20 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第六十七条　违反本条例规定，具备岸电使用条件的船舶靠港不按照国家规定使用岸电的，具备岸电供应能力的港口经营人、岸电供电企业未按照国家规定为具备岸电使用条件的船舶提供岸电的，由负有生态环境保护监督管理职责的部门按照职责分工责令改正，处一万元以上十万元以下罚款，情节严重的，处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_eec7fa385f1c_67 := inBand 1000000 10000000
theorem rule_eec7fa385f1c_67 (fen : Nat) :
    check_eec7fa385f1c_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_eec7fa385f1c_67 999999, check_eec7fa385f1c_67 1000000, check_eec7fa385f1c_67 10000000, check_eec7fa385f1c_67 10000001) =
    (false, true, true, false) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第六十八条　违反本条例规定，危险货物港口经营人未经批准在港口内进行危险货物的装卸、过驳作业的，由港口所在地设区的市人民政府港口行政管理部门责令停止作业，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_eec7fa385f1c_68 := inBand 500000 5000000
theorem rule_eec7fa385f1c_68 (fen : Nat) :
    check_eec7fa385f1c_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_eec7fa385f1c_68 499999, check_eec7fa385f1c_68 500000, check_eec7fa385f1c_68 5000000, check_eec7fa385f1c_68 5000001) =
    (false, true, true, false) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第六十九条　违反本条例规定，港口作业的委托人在委托作业的普通货物中夹带危险货物，或者将危险货物谎报或者匿报为普通货物托运的，由港口所在地设区的市人民政府港口行政管理部门责令改正，处十万元以上二十万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_eec7fa385f1c_69 := inBand 10000000 20000000
theorem rule_eec7fa385f1c_69 (fen : Nat) :
    check_eec7fa385f1c_69 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_eec7fa385f1c_69 9999999, check_eec7fa385f1c_69 10000000, check_eec7fa385f1c_69 20000000, check_eec7fa385f1c_69 20000001) =
    (false, true, true, false) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第七十一条　违反本条例规定，向港口水域倾倒泥土、砂石的，未经依法批准在港口进行可能危及港口安全的采掘、爆破等活动的，由港口所在地设区的市人民政府港口行政管理部门责令停止违法行为，限期消除因此造成的安全隐患；逾期不消除的，强制消除，因此发生的费用由违法行为人承担；处五千元以上五万元以下罚款；依照有关水上交通安全的法律、行政法规的规定由海事管理机构处罚的，依照其规定；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_eec7fa385f1c_71 := inBand 500000 5000000
theorem rule_eec7fa385f1c_71 (fen : Nat) :
    check_eec7fa385f1c_71 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_eec7fa385f1c_71 499999, check_eec7fa385f1c_71 500000, check_eec7fa385f1c_71 5000000, check_eec7fa385f1c_71 5000001) =
    (false, true, true, false) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第七十二条　违反本条例规定，在安全作业区、港外锚地范围内从事养殖、种植、捕捞以及其他影响海上交通安全的作业或者活动的，由海事管理机构责令改正；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_eec7fa385f1c_72 := inBand 3000000 10000000
theorem rule_eec7fa385f1c_72 (fen : Nat) :
    check_eec7fa385f1c_72 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_eec7fa385f1c_72 2999999, check_eec7fa385f1c_72 3000000, check_eec7fa385f1c_72 10000000, check_eec7fa385f1c_72 10000001) =
    (false, true, true, false) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第七十六条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_eec7fa385f1c_76 := reached 20260901
theorem rule_eec7fa385f1c_76 (d : Nat) (h : check_eec7fa385f1c_76 d) (later : Nat) (le : d ≤ later) :
    check_eec7fa385f1c_76 later := reached_later h le
example : ¬ check_eec7fa385f1c_76 20260831 ∧ check_eec7fa385f1c_76 20260901 := by
  unfold check_eec7fa385f1c_76 reached
  decide

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文
第四十九条　违反本条例规定，码头堆放、装卸和运输易产生扬尘污染物料未采取有效措施防治扬尘污染的，由港口行政管理部门责令改正，处一万元以上三万元以下的罚款；情节较重的，处三万元以上十万元以下的罚款；拒不改正的，责令其停工停产整治。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_abfd3a490c9c_49 := inBand 1000000 3000000
theorem rule_abfd3a490c9c_49 (fen : Nat) :
    check_abfd3a490c9c_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_abfd3a490c9c_49 999999, check_abfd3a490c9c_49 1000000, check_abfd3a490c9c_49 3000000, check_abfd3a490c9c_49 3000001) =
    (false, true, true, false) := by decide

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文
第五十条　违反本条例规定，船舶污染物接收单位未将不属于危险废物的船舶垃圾转运至垃圾处置场所处置的，由环境卫生主管部门责令改正，处五万元以上五十万元以下的罚款，没收违法所得。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_abfd3a490c9c_50 := inBand 5000000 50000000
theorem rule_abfd3a490c9c_50 (fen : Nat) :
    check_abfd3a490c9c_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_abfd3a490c9c_50 4999999, check_abfd3a490c9c_50 5000000, check_abfd3a490c9c_50 50000000, check_abfd3a490c9c_50 50000001) =
    (false, true, true, false) := by decide

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文
第五十四条　违反本条例规定，建设项目擅自占用省级重要湿地的，由县级以上人民政府林业草原等有关部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米五百元以上二千元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依照法律规定申请人民法院强制执行。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_a1e3bca57542_54 := inBand 50000 200000
theorem rule_a1e3bca57542_54 (fen : Nat) :
    check_a1e3bca57542_54 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_a1e3bca57542_54 49999, check_a1e3bca57542_54 50000, check_a1e3bca57542_54 200000, check_a1e3bca57542_54 200001) =
    (false, true, true, false) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第二十条　本省对燃气经营实行许可证制度。从事燃气经营活动的单位和个人，应当向设区的市负责燃气经营许可的部门申请核发燃气经营许可证，并依照许可的经营范围、类别、期限和规模等从事燃气经营活动。其中，从事高速公路服务区附属加气站经营的，应当向省燃气管理部门申请核发燃气经营许可证。
设区的市负责燃气经营许可的部门应当自核发许可证之日起五个工作日内，将核发情况告知同级燃气管理部门。设区的市燃气管理部门应当将核发情况报省燃气管理部门，并告知燃气经营者所在地的县级人民政府燃气管理部门。
已取得燃气经营许可证的燃气经营企业，应当每年向燃气管理部门报送上一年度企业年度报告。
工作日数余量 · 「自核发许可证之日起五个工作日内」
-/
def check_b321c6bf1871_20 := remaining .workday 5
theorem rule_b321c6bf1871_20 (used : Nat) :
    (∃ r : Int, check_b321c6bf1871_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_b321c6bf1871_20 .workday 4, check_b321c6bf1871_20 .workday 5, check_b321c6bf1871_20 .workday 6, check_b321c6bf1871_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第二十二条　管道燃气特许经营实施机构应当根据特许经营协议，定期对管道燃气经营者运营情况进行监测分析，保障管道燃气质量和服务效率。
管道燃气经营者有下列情形之一的，实施机构应当报经本级人民政府批准后，终止特许经营协议，并由本级人民政府收回特许经营权：
（一）转让、出租特许经营权的；
（二）存在重大安全隐患，且拒不整改或者整改不合格的；
（三）因管理不善发生重大燃气安全责任事故的；
（四）擅自停业、歇业，严重影响社会公共利益和安全的。
任一情形 · 「管道燃气经营者有下列情形之一的，实施机构应当报经本级人民政府批准后，终止特许经营协议，并由本级人民政府收回特许经营权：」
-/
def check_b321c6bf1871_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b321c6bf1871_22 (x1 x2 x3 x4 : Bool) :
    check_b321c6bf1871_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b321c6bf1871_22, and_assoc]
example : (check_b321c6bf1871_22 false false false false, check_b321c6bf1871_22 false false false true, check_b321c6bf1871_22 true false false false) =
    (false, true, true) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第三十九条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）改变燃气用途或者转供燃气；
（七）擅自改变燃气气瓶检验标志、漆色以及自行处理燃气气瓶残液；
（八）加热、摔、砸燃气气瓶以及使用时倒卧燃气气瓶；
（九）进行危害燃气设施安全的装饰、装修活动；
（十）用气瓶相互倒灌燃气；
（十一）盗用燃气；
（十二）其他法律、法规规定的禁止的行为。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_b321c6bf1871_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_b321c6bf1871_39 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_b321c6bf1871_39 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_b321c6bf1871_39, and_assoc]
example : (check_b321c6bf1871_39 false false false false false false false false false false false false, check_b321c6bf1871_39 false false false false false false false false false false false true, check_b321c6bf1871_39 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第五十五条　违反本条例第二十条规定，未取得燃气经营许可证从事燃气经营活动的，由燃气管理部门责令停止违法行为，并处五万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
违反本条例第二十条规定，燃气经营者不按照燃气经营许可证的规定从事燃气经营活动的，由燃气管理部门责令限期改正，并处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_b321c6bf1871_55 := inBand 5000000 50000000
theorem rule_b321c6bf1871_55 (fen : Nat) :
    check_b321c6bf1871_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_b321c6bf1871_55 4999999, check_b321c6bf1871_55 5000000, check_b321c6bf1871_55 50000000, check_b321c6bf1871_55 50000001) =
    (false, true, true, false) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第五十六条　违反本条例第三十三条规定，使用超期未检验、检验不合格或者报废改装的气瓶充装燃气的，由县级以上人民政府市场监督管理部门责令改正，并处二万元以上二十万元以下罚款；情节严重的，吊销充装许可证。
违反本条例第三十三条规定，用罐车等移动式压力容器直接对气瓶充装燃气的，由县级以上人民政府市场监督管理部门责令改正，并处二万元以上十万元以下罚款;情节严重的，吊销充装许可证。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_b321c6bf1871_56 := inBand 2000000 20000000
theorem rule_b321c6bf1871_56 (fen : Nat) :
    check_b321c6bf1871_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b321c6bf1871_56 1999999, check_b321c6bf1871_56 2000000, check_b321c6bf1871_56 20000000, check_b321c6bf1871_56 20000001) =
    (false, true, true, false) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第五十七条　违反本条例第三十九条规定，燃气用户及相关单位和个人有下列行为之一的，由燃气管理部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求的燃气燃烧器具；
（四）擅自安装、改装、拆除燃气设施和燃气计量装置；
（五）在不具备安全条件的场所使用、储存燃气；
（六）改变燃气用途或者转供燃气；
（七）擅自改变燃气气瓶检验标志、漆色以及自行处理燃气气瓶残液；
（八）加热、摔、砸燃气气瓶以及使用时倒卧燃气气瓶；
（九）进行危害燃气设施安全的装饰、装修活动。
违反本条例第三十九条规定，燃气用户及相关单位和个人用气瓶相互倒灌燃气的，由燃气管理部门责令停止违法行为，限期改正；逾期不改正的，对单位处五万元以上十万元以下罚款，对个人处一千元以上三千元以下罚款。
违反本条例第三十九条规定，燃气用户及相关单位和个人盗用燃气的，依照治安管理处罚法的有关规定进行处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_b321c6bf1871_57 := inBand 5000000 10000000
theorem rule_b321c6bf1871_57 (fen : Nat) :
    check_b321c6bf1871_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_b321c6bf1871_57 4999999, check_b321c6bf1871_57 5000000, check_b321c6bf1871_57 10000000, check_b321c6bf1871_57 10000001) =
    (false, true, true, false) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第五十八条　违反本条例第四十三条规定，建设工程施工范围内有地下燃气管线等重要燃气设施，建设单位或者个人未会同施工单位与管道燃气经营者共同制定燃气设施保护方案，或者建设单位、个人、施工单位未采取相应的安全保护措施的，由燃气管理部门责令改正，并对单位处一万元以上十万元以下罚款，对个人处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b321c6bf1871_58 := inBand 1000000 10000000
theorem rule_b321c6bf1871_58 (fen : Nat) :
    check_b321c6bf1871_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b321c6bf1871_58 999999, check_b321c6bf1871_58 1000000, check_b321c6bf1871_58 10000000, check_b321c6bf1871_58 10000001) =
    (false, true, true, false) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文
第六十一条　本条例自2020年4月1日起施行。
施行日 · 「本条例自2020年4月1日起施行。」
-/
def check_b321c6bf1871_61 := reached 20200401
theorem rule_b321c6bf1871_61 (d : Nat) (h : check_b321c6bf1871_61 d) (later : Nat) (le : d ≤ later) :
    check_b321c6bf1871_61 later := reached_later h le
example : ¬ check_b321c6bf1871_61 20200331 ∧ check_b321c6bf1871_61 20200401 := by
  unfold check_b321c6bf1871_61 reached
  decide

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文
第二十八条　被授予爱国卫生先进称号的单位和个人，有下列情形之一的，由授予机关取消其先进称号：
（一）弄虚作假取得先进称号的；
（二）已不符合先进称号标准的。
任一情形 · 「被授予爱国卫生先进称号的单位和个人，有下列情形之一的，由授予机关取消其先进称号：」
-/
def check_b40629d06a8d_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b40629d06a8d_28 (x1 x2 : Bool) :
    check_b40629d06a8d_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b40629d06a8d_28]
example : (check_b40629d06a8d_28 false false, check_b40629d06a8d_28 false true, check_b40629d06a8d_28 true false) =
    (false, true, true) := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文
第二十七条　医疗机构应急用血，血站又不能及时供血的，医疗机构可以临时采集血液，但必须遵守采血操作规程和国家有关应急用血的规定；并在十日内逐级报省人民政府卫生健康主管部门备案。
为保障公民临床急救用血，提倡并指导择期手术的患者自身储血，动员家庭、单位及社会互助献血。
日数余量 · 「十日内」
-/
def check_f605177db084_27 := remaining .day 10
theorem rule_f605177db084_27 (used : Nat) :
    (∃ r : Int, check_f605177db084_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f605177db084_27 .day 9, check_f605177db084_27 .day 10, check_f605177db084_27 .day 11, check_f605177db084_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文
第四十四条　血站向医疗机构提供不符合国家规定标准的血液的，由县级以上人民政府卫生健康主管部门责令改正；情节严重，造成经血液途径传播的疾病传播或者有传播严重危险的，限期整顿，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
血站未按照规定报告传染病疫情，隐瞒、谎报、缓报、漏报传染病疫情，或者干预传染病疫情报告的，由县级以上人民政府疾病预防控制部门责令改正，给予警告或者通报批评，可以并处十万元以下罚款；情节严重的，可以由原发证部门依法吊销采供血机构的执业许可证，对直接负责的主管人员和其他直接责任人员依法给予处分，并可以由原发证部门责令有关责任人员暂停六个月以上一年以下执业活动直至依法吊销执业证书。
血站未执行国家有关规定，导致因输入血液引起经血液传播疾病发生的，由县级以上人民政府卫生健康主管部门依照前款规定给予行政处罚，对直接负责的主管人员和其他直接责任人员依法给予处分。
非法采集血液或者组织他人出卖血液的，由县级以上人民政府卫生健康主管部门责令停止违法行为，没收违法所得，并处五万元以上五十万元以下罚款。
医疗机构未遵守国家有关规定，导致因输入血液、使用血液制品引起经血液传播疾病发生的，按照《中华人民共和国传染病防治法》第一百零四条规定追究责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_f605177db084_44 := inBand 5000000 50000000
theorem rule_f605177db084_44 (fen : Nat) :
    check_f605177db084_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f605177db084_44 4999999, check_f605177db084_44 5000000, check_f605177db084_44 50000000, check_f605177db084_44 50000001) =
    (false, true, true, false) := by decide

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文
第五十七条　各级人民政府及有关部门在现代商贸物流发展促进工作中有下列情形之一的，由有权机关责令改正，造成不良后果或者影响的，对负有责任的领导人员和直接责任人员依法给予处分：
（一）违法设置妨碍货车通行的道路限高限宽设施、检查卡点或者无故封堵道路线路；
（二）未对在国家规定的绿色通道上运输鲜活农产品的车辆减免车辆通行费；
（三）其他滥用职权、玩忽职守、徇私舞弊行为。
任一情形 · 「各级人民政府及有关部门在现代商贸物流发展促进工作中有下列情形之一的，由有权机关责令改正，造成不良后果或者影响的，对负有责任的领导人员和直接责任人员依法给予处分：」
-/
def check_6271251644c5_57 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6271251644c5_57 (x1 x2 x3 : Bool) :
    check_6271251644c5_57 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6271251644c5_57, and_assoc]
example : (check_6271251644c5_57 false false false, check_6271251644c5_57 false false true, check_6271251644c5_57 true false false) =
    (false, true, true) := by decide

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文
第五十九条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_6271251644c5_59 := reached 20260701
theorem rule_6271251644c5_59 (d : Nat) (h : check_6271251644c5_59 d) (later : Nat) (le : d ≤ later) :
    check_6271251644c5_59 later := reached_later h le
example : ¬ check_6271251644c5_59 20260630 ∧ check_6271251644c5_59 20260701 := by
  unfold check_6271251644c5_59 reached
  decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第十九条　有下列情形之一的，省人民政府生态环境主管部门应当会同有关部门约谈该地区人民政府的主要负责人，要求其采取措施及时整改，并将约谈情况向社会公开：
（一）未完成生态环境质量改善目标的；
（二）超过重点污染物排放总量控制指标的；
（三）发生重大、特别重大突发环境事件的；
（四）存在公众反映强烈、防治污染工作不力、影响社会稳定的突出生态环境问题的；
（五）其他依法应当约谈的情形。
任一情形 · 「有下列情形之一的，省人民政府生态环境主管部门应当会同有关部门约谈该地区人民政府的主要负责人，要求其采取措施及时整改，并将约谈情况向社会公开：」
-/
def check_11bc839b1335_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_11bc839b1335_19 (x1 x2 x3 x4 x5 : Bool) :
    check_11bc839b1335_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_11bc839b1335_19, and_assoc]
example : (check_11bc839b1335_19 false false false false false, check_11bc839b1335_19 false false false false true, check_11bc839b1335_19 true false false false false) =
    (false, true, true) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第六十九条　违反本条例规定，企业事业单位和其他生产经营者未取得排污许可证排放污染物的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
实行排污登记管理的企业事业单位和其他生产经营者未按照本条例规定办理排污登记排放污染物的，由生态环境主管部门责令限期改正，处五千元以上五万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_11bc839b1335_69 := inBand 10000000 100000000
theorem rule_11bc839b1335_69 (fen : Nat) :
    check_11bc839b1335_69 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_11bc839b1335_69 9999999, check_11bc839b1335_69 10000000, check_11bc839b1335_69 100000000, check_11bc839b1335_69 100000001) =
    (false, true, true, false) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第七十二条　违反本条例规定，重点排污单位有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）未按照规定安装使用自动监测设备，或者未与生态环境主管部门的监控设备联网的；
（二）不正常运行自动监测设备的；
（三）破坏、损毁或者擅自拆除、闲置自动监测设备的；
（四）未按照规定向社会公开自动监测数据的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_11bc839b1335_72 := inBand 2000000 20000000
theorem rule_11bc839b1335_72 (fen : Nat) :
    check_11bc839b1335_72 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_11bc839b1335_72 1999999, check_11bc839b1335_72 2000000, check_11bc839b1335_72 20000000, check_11bc839b1335_72 20000001) =
    (false, true, true, false) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第七十三条　违反本条例规定，生态环境监测机构篡改、伪造监测数据或者出具虚假监测报告的，由生态环境主管部门责令改正，处十万元以上五十万元以下的罚款；情节严重的，移送相关资质认定部门依法撤销其资质认定证书。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_11bc839b1335_73 := inBand 10000000 50000000
theorem rule_11bc839b1335_73 (fen : Nat) :
    check_11bc839b1335_73 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_11bc839b1335_73 9999999, check_11bc839b1335_73 10000000, check_11bc839b1335_73 50000000, check_11bc839b1335_73 50000001) =
    (false, true, true, false) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第七十四条　违反本条例规定，排放污染物的企业事业单位和其他生产经营者未按照规定建立、保存环境管理台账或者台账记录内容不完整、弄虚作假的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
纳入生态环境保护统计调查范围的企业事业单位和其他生产经营者拒绝提供环境统计资料、提供不真实或者不完整的环境统计资料的，由县级以上人民政府统计机构责令改正，依照《中华人民共和国统计法》予以处理。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_11bc839b1335_74 := inBand 2000000 20000000
theorem rule_11bc839b1335_74 (fen : Nat) :
    check_11bc839b1335_74 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_11bc839b1335_74 1999999, check_11bc839b1335_74 2000000, check_11bc839b1335_74 20000000, check_11bc839b1335_74 20000001) =
    (false, true, true, false) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第七十五条　违反本条例规定，突发环境事件发生后，企业事业单位未及时启动突发环境事件应急预案，采取有关必要措施的，由生态环境主管部门责令改正；情节严重的,处二万元以上十万元以下的罚款；造成严重环境污染、生态破坏或者重大不良社会影响的，除承担生态环境损害赔偿责任外，依法追究直接负责的主管人员和其他直接责任人员的责任。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_11bc839b1335_75 := inBand 2000000 10000000
theorem rule_11bc839b1335_75 (fen : Nat) :
    check_11bc839b1335_75 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_11bc839b1335_75 1999999, check_11bc839b1335_75 2000000, check_11bc839b1335_75 10000000, check_11bc839b1335_75 10000001) =
    (false, true, true, false) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第七十六条　违反本条例规定，在城市市区噪声敏感建筑物集中区域内，夜间进行禁止进行的产生环境噪声污染的建筑施工作业的，由城市管理部门责令改正，可以处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_11bc839b1335_76 := inBand 5000000 10000000
theorem rule_11bc839b1335_76 (fen : Nat) :
    check_11bc839b1335_76 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_11bc839b1335_76 4999999, check_11bc839b1335_76 5000000, check_11bc839b1335_76 10000000, check_11bc839b1335_76 10000001) =
    (false, true, true, false) := by decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文
第十六条　电信设施建设单位应当在工程竣工验收合格后十五日内，向省电信主管部门提交工程验收证书，并按照规定移交工程竣工档案。
日数余量 · 「十五日内」
-/
def check_a9ba5b68939c_16 := remaining .day 15
theorem rule_a9ba5b68939c_16 (used : Nat) :
    (∃ r : Int, check_a9ba5b68939c_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a9ba5b68939c_16 .day 14, check_a9ba5b68939c_16 .day 15, check_a9ba5b68939c_16 .day 16, check_a9ba5b68939c_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文
第十九条　禁止下列危害电信设施的行为：
（一）采用截断通信线路、损毁通信设备等手段蓄意破坏电信设施；
（二）擅自改动或者迁移他人的通信线路及其他电信设施；
（三）在电信设施安全范围内点火烧荒、爆破、挖沙、采石、取土、堆土、钻探、挖沟、堆放易燃易爆物品，设置粪池、牲畜圈、沼气池等；
（四）在有地下管道、光（电）缆等电信设施标识的地面上倾倒含酸、碱、盐等腐蚀性的废液、废渣；
（五）向电信设施射击、抛掷物体，攀爬杆塔；
（六）在电信设施上附挂物体、攀附农作物、拴系牲畜；
（七）涂改、损毁、擅自移动电信设施安全警示标识及安全保护设施；
（八）其他危害电信设施的行为。
禁止行为 · 「禁止下列危害电信设施的行为：」
-/
def check_a9ba5b68939c_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_a9ba5b68939c_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_a9ba5b68939c_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_a9ba5b68939c_19, and_assoc]
example : (check_a9ba5b68939c_19 false false false false false false false false, check_a9ba5b68939c_19 false false false false false false false true, check_a9ba5b68939c_19 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文
第二十八条　省电信主管部门及其工作人员违反本条例规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：
（一）不依法履行电信设施监督检查职责的；
（二）在监督检查中或者接到举报后发现问题不依法查处的；
（三）泄露被检查单位商业秘密、技术秘密或者个人隐私的；
（四）有其他滥用职权、玩忽职守、循私舞弊行为的。
任一情形 · 「省电信主管部门及其工作人员违反本条例规定，有下列行为之一的，对负有责任的主管人员和其他直接责任人员依法给予处分：」
-/
def check_a9ba5b68939c_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a9ba5b68939c_28 (x1 x2 x3 x4 : Bool) :
    check_a9ba5b68939c_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a9ba5b68939c_28, and_assoc]
example : (check_a9ba5b68939c_28 false false false false, check_a9ba5b68939c_28 false false false true, check_a9ba5b68939c_28 true false false false) =
    (false, true, true) := by decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文
第二十九条　违反本条例规定，有下列行为之一的，由省电信主管部门责令停止违法行为和限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
（一）阻碍电信设施建设的；
（二）拒绝为电信业务经营者使用电信配套设施提供平等接入和使用条件或者收取进场费、接入费、使用费等性质类似的相关费用的；
（三）未采取必要的安全保护措施施工，造成电信设施损坏或者通信阻断的；
（四）违反电信设施共建共享有关规定的；
（五）电信业务经营者不按规定对通信基站的电磁辐射定期进行检测并公布检测结果的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a9ba5b68939c_29 := inBand 1000000 3000000
theorem rule_a9ba5b68939c_29 (fen : Nat) :
    check_a9ba5b68939c_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a9ba5b68939c_29 999999, check_a9ba5b68939c_29 1000000, check_a9ba5b68939c_29 3000000, check_a9ba5b68939c_29 3000001) =
    (false, true, true, false) := by decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文
第三十条　违反本条例规定，不依法办理电信设施建设工程质量监督手续或者不向省电信主管部门提交工程验收证书并按照规定移交工程竣工档案的，由省电信主管部门责令改正；逾期不改正的，处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_a9ba5b68939c_30 := inBand 20000000 50000000
theorem rule_a9ba5b68939c_30 (fen : Nat) :
    check_a9ba5b68939c_30 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_a9ba5b68939c_30 19999999, check_a9ba5b68939c_30 20000000, check_a9ba5b68939c_30 50000000, check_a9ba5b68939c_30 50000001) =
    (false, true, true, false) := by decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文
第三十二条　违反本条例第十九条规定的，由省电信主管部门按照下列规定予以处罚：
（一）违反第一项、第二项规定，造成电信设施损坏的，对个人处一万元以上三万元以下的罚款，对单位处五万元以上十万元以下的罚款；
（二）违反第三项、第四项规定，造成电信设施损坏的，责令限期改正，逾期不改正的，对个人可以处一千元以上三千元以下的罚款，对单位可以处五千元以上一万元以下的罚款；
（三）违反第五项、第六项、第七项规定的，予以警告，造成电信设施及其标识损坏或影响电信信号传输质量的，处五百元以上一千元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_a9ba5b68939c_32 := inBand 1000000 3000000
theorem rule_a9ba5b68939c_32 (fen : Nat) :
    check_a9ba5b68939c_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a9ba5b68939c_32 999999, check_a9ba5b68939c_32 1000000, check_a9ba5b68939c_32 3000000, check_a9ba5b68939c_32 3000001) =
    (false, true, true, false) := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文
第四十二条　供电企业应当建立完善电力服务平台，向社会公布服务和投诉电话，为电力用户提供二十四小时用电业务咨询、故障报修、投诉受理等服务。
供电企业受理投诉后，应当在七个工作日内提出处理意见，并答复电力用户。
工作日数余量 · 「七个工作日内」
-/
def check_7cba8fe9d43a_42 := remaining .workday 7
theorem rule_7cba8fe9d43a_42 (used : Nat) :
    (∃ r : Int, check_7cba8fe9d43a_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_7cba8fe9d43a_42 .workday 6, check_7cba8fe9d43a_42 .workday 7, check_7cba8fe9d43a_42 .workday 8, check_7cba8fe9d43a_42 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文
第五十二条　电力设施建设项目取得建设工程规划许可后，县级人民政府电力管理部门应当按照建设工程规划许可证和国家有关规定，对依法划定的电力设施保护区进行公告。
任何单位和个人不得在依法划定的电力设施保护区内修建可能危及电力设施安全的建筑物、构筑物，不得种植可能危及电力设施安全的植物，不得堆放可能危及电力设施安全的物品。
依法划定的电力设施保护区内可能危及电力设施安全的已有植物、建筑物、构筑物，需要修剪、砍伐或者拆除的，电力建设单位应当按照国家有关规定给予一次性经济补偿，并依法办理相关手续；在依法划定的电力设施保护区内种植的或者自然生长的可能危及电力设施安全的植物，电力设施所有权人应当依法予以修剪或者砍伐。
在依法划定的电力设施保护区外，因生产作业、交通事故等因素或者因大风、洪涝、地震、泥石流等不可抗力造成树木危及电力设施安全的，电力设施所有权人可以先行采取修剪、砍伐等必要措施进行处理，并于采取措施后十五日内书面告知树木所有权人，将砍伐树木的情况报所在地县级以上人民政府林业和草原或者绿化主管部门。其他法律、法规对砍伐树木手续有规定的，电力设施所有权人应当依法办理相关手续。
涉及古树名木和其他濒危、稀有植物的，依照有关法律、法规的规定执行。
日数余量 · 「十五日内」
-/
def check_7cba8fe9d43a_52 := remaining .day 15
theorem rule_7cba8fe9d43a_52 (used : Nat) :
    (∃ r : Int, check_7cba8fe9d43a_52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7cba8fe9d43a_52 .day 14, check_7cba8fe9d43a_52 .day 15, check_7cba8fe9d43a_52 .day 16, check_7cba8fe9d43a_52 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文
第六十二条　违反本条例规定，在架空电力线路保护区内垂钓，在架空电力线路导线两侧各三百米范围内放飞风筝、气球、孔明灯等空中漂浮物或者未经同意放飞无人机和滑翔伞、进行翼装飞行等活动，危害电力设施的，由县级以上人民政府电力管理部门责令改正；拒不改正的，处二千元以上一万元以下的罚款。
违反本条例规定，在地下电缆保护区内使用机械掘土，危及电力设施安全的，由县级以上人民政府电力管理部门责令停止作业、恢复原状并赔偿损失。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_7cba8fe9d43a_62 := inBand 200000 1000000
theorem rule_7cba8fe9d43a_62 (fen : Nat) :
    check_7cba8fe9d43a_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_7cba8fe9d43a_62 199999, check_7cba8fe9d43a_62 200000, check_7cba8fe9d43a_62 1000000, check_7cba8fe9d43a_62 1000001) =
    (false, true, true, false) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第三十九条　违反本条例规定，生产、销售不符合强制性国家标准的电动自行车的，由市场监督管理部门责令停止违法行为，没收违法生产、销售的电动自行车，并处违法生产、销售电动自行车货值金额等值以上三倍以下罚款，有违法所得的，并处没收违法所得。
电动自行车未经强制性产品认证，擅自出厂、销售、进口或者在其他经营活动中使用的，由市场监督管理部门责令改正，处五万元以上二十万元以下罚款，有违法所得的，并处没收违法所得。
电动自行车及其销售包装上标注的认证证书所含内容与强制性产品认证证书内容不一致的，由市场监督管理部门责令限期改正，逾期未改正的，处二万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_5929cc01053f_39 := inBand 5000000 20000000
theorem rule_5929cc01053f_39 (fen : Nat) :
    check_5929cc01053f_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5929cc01053f_39 4999999, check_5929cc01053f_39 5000000, check_5929cc01053f_39 20000000, check_5929cc01053f_39 20000001) =
    (false, true, true, false) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第四十条　违反本条例规定，从事经营性拼装、加装、改装等影响电动自行车安全性能行为的，由市场监督管理、综合执法等有关部门责令改正，并处五千元以上五万元以下罚款。电动自行车所有人私自拼装、加装、改装的，由有关部门责令改正，并处五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_5929cc01053f_40 := inBand 500000 5000000
theorem rule_5929cc01053f_40 (fen : Nat) :
    check_5929cc01053f_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_5929cc01053f_40 499999, check_5929cc01053f_40 500000, check_5929cc01053f_40 5000000, check_5929cc01053f_40 5000001) =
    (false, true, true, false) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第四十二条　违反本条例规定，买卖、伪造或者变造电动自行车号牌的，由公安机关交通管理部门收缴号牌，没收违法所得，并处一千元以上二千元以下罚款；构成犯罪的，依法追究刑事责任。
使用伪造、变造电动自行车号牌的，由公安机关交通管理部门收缴号牌，并处二百元罚款。
使用其他电动自行车号牌的，由公安机关交通管理部门收缴号牌，并处一百元罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_5929cc01053f_42 := inBand 100000 200000
theorem rule_5929cc01053f_42 (fen : Nat) :
    check_5929cc01053f_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_5929cc01053f_42 99999, check_5929cc01053f_42 100000, check_5929cc01053f_42 200000, check_5929cc01053f_42 200001) =
    (false, true, true, false) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第四十三条　违反本条例规定，电动自行车驾驶人有下列行为之一的，由公安机关交通管理部门处警告或者十元以上五十元以下罚款：
（一）未按规定悬挂或者故意遮挡、污损号牌的；
（二）互相追逐、超速行驶、逆向行驶的；
（三）醉酒驾驶或者服用国家管制的精神药品、麻醉药品后驾驶的；
（四）牵引动物或者不使用容器搭载动物的；
（五）进入高速公路、城市快速路、专供机动车通行的立交桥或者其他机动车专用道路、电动自行车限行区域的；
（六）有吸烟，饮食，使用手持电话或者其他电子通讯设备等妨碍驾驶安全行为的；
（七）违反规定载人载物，影响通行安全的；
（八）违反规定抛洒物品、垃圾的；
（九）违反规定未在非机动车道内行驶的。
任一情形 · 「违反本条例规定，电动自行车驾驶人有下列行为之一的，由公安机关交通管理部门处警告或者十元以上五十元以下罚款：」
-/
def check_5929cc01053f_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_5929cc01053f_43 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_5929cc01053f_43 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_5929cc01053f_43, and_assoc]
example : (check_5929cc01053f_43 false false false false false false false false false, check_5929cc01053f_43 false false false false false false false false true, check_5929cc01053f_43 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第四十四条　驾驶、乘坐电动自行车未佩戴安全头盔的，由公安机关交通管理部门给予口头警告，责令改正。对拒不改正、违反道路交通安全法律法规关于道路通行规定的，视情节可以处警告或者十元以上五十元以下罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_5929cc01053f_44 := inBand 1000 5000
theorem rule_5929cc01053f_44 (fen : Nat) :
    check_5929cc01053f_44 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_5929cc01053f_44 999, check_5929cc01053f_44 1000, check_5929cc01053f_44 5000, check_5929cc01053f_44 5001) =
    (false, true, true, false) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第四十六条　违反本条例规定，在建筑物的公共门厅、疏散通道、楼梯间、安全出口、人员密集场所以及居家、宿舍、办公楼等非集中充电的室内场所停放电动自行车或者为电动自行车充电，危害消防公共安全的，由消防救援机构责令改正；拒不改正的，对经营性单位处二千元以上一万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_5929cc01053f_46 := inBand 200000 1000000
theorem rule_5929cc01053f_46 (fen : Nat) :
    check_5929cc01053f_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_5929cc01053f_46 199999, check_5929cc01053f_46 200000, check_5929cc01053f_46 1000000, check_5929cc01053f_46 1000001) =
    (false, true, true, false) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第四十七条　公安机关交通管理部门和有关行政主管部门可以约谈履行道路交通安全责任制不力、交通安全隐患突出的快递、外卖的经营单位和互联网租赁电动自行车经营单位，责令限期采取改正措施。
使用电动自行车从事快递、外卖等经营活动的单位和互联网租赁经营单位，未履行本条例规定义务的，由有关行政主管部门责令改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_5929cc01053f_47 := inBand 1000000 5000000
theorem rule_5929cc01053f_47 (fen : Nat) :
    check_5929cc01053f_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5929cc01053f_47 999999, check_5929cc01053f_47 1000000, check_5929cc01053f_47 5000000, check_5929cc01053f_47 5000001) =
    (false, true, true, false) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第五十条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_5929cc01053f_50 := reached 20220501
theorem rule_5929cc01053f_50 (d : Nat) (h : check_5929cc01053f_50 d) (later : Nat) (le : d ≤ later) :
    check_5929cc01053f_50 later := reached_later h le
example : ¬ check_5929cc01053f_50 20220430 ∧ check_5929cc01053f_50 20220501 := by
  unfold check_5929cc01053f_50 reached
  decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第十条　设立畜禽定点屠宰厂应当具备下列条件：
（一）有与屠宰规模相适应、水质符合国家规定标准的水源条件；
（二）有符合国家规定的待宰间、屠宰间、急宰间、检验室以及畜禽屠宰设备和运载工具，屠宰多种畜禽的应当分别有独立的待宰间、屠宰间、急宰间；
（三）有依法取得健康证明的屠宰技术人员；
（四）有经考核合格的兽医卫生检验人员；
（五）有符合国家规定的检验设备、消毒设备设施以及符合环境保护要求的污染防治设施；
（六）有病死畜禽和病害畜禽产品无害化处理设施或者无害化处理委托协议；
（七）依法取得动物防疫条件合格证。
全部条件 · 「设立畜禽定点屠宰厂应当具备下列条件：」
-/
def check_66b50374a6d6_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_66b50374a6d6_10 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_66b50374a6d6_10 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_66b50374a6d6_10, and_assoc]
example : (check_66b50374a6d6_10 true true true true true true true, check_66b50374a6d6_10 true true true true true true false, check_66b50374a6d6_10 false true true true true true true) =
    (true, false, false) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第十四条　畜禽定点屠宰厂（点）变更生产地址的，应当依照本条例的规定，重新申请设立畜禽定点屠宰厂（点）；变更畜禽定点屠宰厂（点）名称和法定代表人（负责人）的，应当在县级以上人民政府承担市场主体登记工作的部门办理变更登记手续后十五个工作日内，向原发证机关申请变更畜禽定点屠宰证书。
工作日数余量 · 「十五个工作日内」
-/
def check_66b50374a6d6_14 := remaining .workday 15
theorem rule_66b50374a6d6_14 (used : Nat) :
    (∃ r : Int, check_66b50374a6d6_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_66b50374a6d6_14 .workday 14, check_66b50374a6d6_14 .workday 15, check_66b50374a6d6_14 .workday 16, check_66b50374a6d6_14 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第五十一条　违反本条例规定，畜禽定点屠宰厂（点）有下列情形之一的，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，责令停业整顿，对畜禽定点屠宰厂处五千元以上五万元以下的罚款，对畜禽定点屠宰点处五千元以上三万元以下的罚款，对畜禽定点屠宰厂直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌：
（一）未按照规定建立并遵守畜禽进厂（点）查验登记制度、畜禽产品出厂（点）记录制度的；
（二）未按照规定签订、保存委托屠宰协议的；
（三）屠宰畜禽不遵守国家规定的操作规程、技术要求、质量管理规范以及消毒技术规范的；
（四）未按照规定建立并遵守肉品品质检验制度的。
畜禽定点屠宰厂（点）对检验不合格的畜禽产品未按照国家有关规定处理的，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，责令停业整顿，并处五千元以上五万元以下的罚款，对直接负责的主管人员和其他直接责任人员处二千元以上二万元以下的罚款；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
发生动物疫情时，畜禽定点屠宰厂（点）未按照规定开展动物疫病检测的，由县级以上人民政府农业农村主管部门责令停业整顿，并处五千元以上五万元以下的罚款，对畜禽定点屠宰厂直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_66b50374a6d6_51 := inBand 500000 3000000
theorem rule_66b50374a6d6_51 (fen : Nat) :
    check_66b50374a6d6_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_66b50374a6d6_51 499999, check_66b50374a6d6_51 500000, check_66b50374a6d6_51 3000000, check_66b50374a6d6_51 3000001) =
    (false, true, true, false) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第五十二条　违反本条例规定，畜禽定点屠宰厂（点）出厂（点）未经肉品品质检验或者经肉品品质检验不合格的畜禽产品的，由县级以上人民政府农业农村主管部门责令停业整顿，没收畜禽产品和违法所得；货值金额不足一万元的，并处十万元以上十五万元以下的罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下的罚款；对畜禽定点屠宰厂直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；情节严重的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌。
罚款区间 · 「十万元以上十五万元以下的罚款」
-/
def check_66b50374a6d6_52 := inBand 10000000 15000000
theorem rule_66b50374a6d6_52 (fen : Nat) :
    check_66b50374a6d6_52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_66b50374a6d6_52 9999999, check_66b50374a6d6_52 10000000, check_66b50374a6d6_52 15000000, check_66b50374a6d6_52 15000001) =
    (false, true, true, false) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第五十三条　违反本条例规定，畜禽定点屠宰厂（点）屠宰的种猪、晚阉猪等肉品出厂（点）时，未加施专用检验标志或者未在肉品品质检验合格证上标明相关信息的，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，对畜禽定点屠宰厂（点）处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_66b50374a6d6_53 := inBand 500000 1000000
theorem rule_66b50374a6d6_53 (fen : Nat) :
    check_66b50374a6d6_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_66b50374a6d6_53 499999, check_66b50374a6d6_53 500000, check_66b50374a6d6_53 1000000, check_66b50374a6d6_53 1000001) =
    (false, true, true, false) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第五十六条　违反本条例规定，为未经许可从事畜禽屠宰活动的单位或者个人提供屠宰场所、产品储存设施，或者为对畜禽、畜禽产品注水或者注入其他物质的单位或者个人提供场所的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_66b50374a6d6_56 := inBand 5000000 10000000
theorem rule_66b50374a6d6_56 (fen : Nat) :
    check_66b50374a6d6_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_66b50374a6d6_56 4999999, check_66b50374a6d6_56 5000000, check_66b50374a6d6_56 10000000, check_66b50374a6d6_56 10000001) =
    (false, true, true, false) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第五十七条　畜禽定点屠宰点超出设区的市人民政府规定的销售区域销售畜禽产品的，由县级以上人民政府农业农村主管部门责令限期整改；逾期未改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_66b50374a6d6_57 := inBand 500000 1000000
theorem rule_66b50374a6d6_57 (fen : Nat) :
    check_66b50374a6d6_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_66b50374a6d6_57 499999, check_66b50374a6d6_57 500000, check_66b50374a6d6_57 1000000, check_66b50374a6d6_57 1000001) =
    (false, true, true, false) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第六十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_66b50374a6d6_63 := reached 20240101
theorem rule_66b50374a6d6_63 (d : Nat) (h : check_66b50374a6d6_63 d) (later : Nat) (le : d ≤ later) :
    check_66b50374a6d6_63 later := reached_later h le
example : ¬ check_66b50374a6d6_63 20231231 ∧ check_66b50374a6d6_63 20240101 := by
  unfold check_66b50374a6d6_63 reached
  decide

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文
第五十五条　知识产权服务机构执业不得有下列行为：
（一）伪造知识产权申请资料；
（二）以不正当手段招揽业务；
（三）就同一事项接受利益冲突的双方当事人委托；
（四）泄露委托人商业秘密；
（五）其他损害委托人合法权益的行为。
禁止行为 · 「知识产权服务机构执业不得有下列行为：」
-/
def check_e6bc2931737d_55 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e6bc2931737d_55 (x1 x2 x3 x4 x5 : Bool) :
    check_e6bc2931737d_55 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e6bc2931737d_55, and_assoc]
example : (check_e6bc2931737d_55 false false false false false, check_e6bc2931737d_55 false false false false true, check_e6bc2931737d_55 true false false false false) =
    (false, true, true) := by decide

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文
第六十四条　自然人、法人和非法人组织有下列情形之一的，三年内不得进入知识产权快速授权维权通道、不得参与知识产权表彰奖励申报：
（一）故意侵犯知识产权、受到行政处罚或者承担侵权赔偿责任的；
（二）有能力履行但拒不履行生效的知识产权法律文书的；
（三）侵犯知识产权构成犯罪的；
（四）有其他侵犯知识产权严重失信行为的。
任一情形 · 「自然人、法人和非法人组织有下列情形之一的，三年内不得进入知识产权快速授权维权通道、不得参与知识产权表彰奖励申报：」
-/
def check_e6bc2931737d_64 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e6bc2931737d_64 (x1 x2 x3 x4 : Bool) :
    check_e6bc2931737d_64 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e6bc2931737d_64, and_assoc]
example : (check_e6bc2931737d_64 false false false false, check_e6bc2931737d_64 false false false true, check_e6bc2931737d_64 true false false false) =
    (false, true, true) := by decide

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文
第六十八条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_e6bc2931737d_68 := reached 20231101
theorem rule_e6bc2931737d_68 (d : Nat) (h : check_e6bc2931737d_68 d) (later : Nat) (le : d ≤ later) :
    check_e6bc2931737d_68 later := reached_later h le
example : ¬ check_e6bc2931737d_68 20231031 ∧ check_e6bc2931737d_68 20231101 := by
  unfold check_e6bc2931737d_68 reached
  decide

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文
第四十六条　信用主体依法纠正失信行为、消除不利影响，可以向信用信息提供单位提出信用修复的申请。经审查符合信用修复条件的，信用信息提供单位应当在三个工作日内作出信用修复决定并报社会信用信息工作主管部门。信用主体的信用信息修复后，按照规定不再作为联合惩戒对象。
工作日数余量 · 「三个工作日内」
-/
def check_c80fa973b298_46 := remaining .workday 3
theorem rule_c80fa973b298_46 (used : Nat) :
    (∃ r : Int, check_c80fa973b298_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c80fa973b298_46 .workday 2, check_c80fa973b298_46 .workday 3, check_c80fa973b298_46 .workday 4, check_c80fa973b298_46 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文
第四十九条　信用服务机构、行业协会和平台企业及其工作人员，违反本条例规定，有下列行为之一的，由社会信用信息工作主管部门或者法律、法规规定的部门责令限期改正，没收违法所得，对单位并处五万元以上十万元以下罚款，情节严重的，处十万元以上三十万元以下罚款；对个人并处一万元以上三万元以下罚款，情节严重的，处三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）违法归集信用信息；
（二）违法获取和出售信用信息；
（三）篡改、虚构、泄露信用信息。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c80fa973b298_49 := inBand 5000000 10000000
theorem rule_c80fa973b298_49 (fen : Nat) :
    check_c80fa973b298_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c80fa973b298_49 4999999, check_c80fa973b298_49 5000000, check_c80fa973b298_49 10000000, check_c80fa973b298_49 10000001) =
    (false, true, true, false) := by decide

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文
第三十二条　本规定自2024年1月1日起施行。
施行日 · 「本规定自2024年1月1日起施行。」
-/
def check_6a4ee9848080_32 := reached 20240101
theorem rule_6a4ee9848080_32 (d : Nat) (h : check_6a4ee9848080_32 d) (later : Nat) (le : d ≤ later) :
    check_6a4ee9848080_32 later := reached_later h le
example : ¬ check_6a4ee9848080_32 20231231 ∧ check_6a4ee9848080_32 20240101 := by
  unfold check_6a4ee9848080_32 reached
  decide

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文
第十条　有下列行为之一的，处五日以下拘留，可以单处或者并处三百元以上一千五百元以下罚款：
（一）参与赌博，一场赌资在五百元以上二千元以下的；
（二）为赌博提供场所或者其他条件的。
任一情形 · 「有下列行为之一的，处五日以下拘留，可以单处或者并处三百元以上一千五百元以下罚款：」
-/
def check_993d59fb52a0_10 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_993d59fb52a0_10 (x1 x2 : Bool) :
    check_993d59fb52a0_10 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_993d59fb52a0_10]
example : (check_993d59fb52a0_10 false false, check_993d59fb52a0_10 false true, check_993d59fb52a0_10 true false) =
    (false, true, true) := by decide

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文
第十九条　有下列情形之一的，应当给予表扬或者奖励：
（一）检举或者制止赌博的；
（二）协助公安机关查禁赌博成绩突出的。
任一情形 · 「有下列情形之一的，应当给予表扬或者奖励：」
-/
def check_993d59fb52a0_19 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_993d59fb52a0_19 (x1 x2 : Bool) :
    check_993d59fb52a0_19 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_993d59fb52a0_19]
example : (check_993d59fb52a0_19 false false, check_993d59fb52a0_19 false true, check_993d59fb52a0_19 true false) =
    (false, true, true) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第二十四条　企业或者个人将反应釜等设施设备出租或者转让给其他企业或个人，用于化工、医药产品生产、储存的，应当按照有关规定如实记录承租或者受让企业名称、统一社会信用代码，承租人或者受让人个人信息、出租期限、转让时间以及出租或者转让设施设备的主要用途等情况，并自出租或者转让之日起五个工作日内向当地公安机关报告相关信息。
高校、科研院所、企业等核磁共振波谱仪持有者接受委托检测的，应当对委托人进行实名登记，并在检测后将委托人信息及检测结果向当地公安机关备案。
工作日数余量 · 「自出租或者转让之日起五个工作日内」
-/
def check_4797477adf6c_24 := remaining .workday 5
theorem rule_4797477adf6c_24 (used : Nat) :
    (∃ r : Int, check_4797477adf6c_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_4797477adf6c_24 .workday 4, check_4797477adf6c_24 .workday 5, check_4797477adf6c_24 .workday 6, check_4797477adf6c_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第四十二条　对依法可以提前解除强制隔离戒毒、延长强制隔离戒毒期限、变更强制隔离戒毒为社区戒毒的，由强制隔离戒毒场所提出意见或者建议，报强制隔离戒毒决定机关批准。
强制隔离戒毒决定机关应当自接到意见或者建议之日起七日内，书面作出是否批准的决定；不予批准的，应当书面说明理由。
日数余量 · 「自接到意见或者建议之日起七日内」
-/
def check_4797477adf6c_42 := remaining .day 7
theorem rule_4797477adf6c_42 (used : Nat) :
    (∃ r : Int, check_4797477adf6c_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4797477adf6c_42 .day 6, check_4797477adf6c_42 .day 7, check_4797477adf6c_42 .day 8, check_4797477adf6c_42 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第五十五条　违反本条例规定，娱乐场所和旅馆、洗浴、酒吧、网吧、会所等经营服务场所的经营者、管理者未在场所显著位置设置禁毒警示标牌，公布举报电话的，由公安机关责令限期改正，给予警告；逾期未改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_4797477adf6c_55 := inBand 300000 1000000
theorem rule_4797477adf6c_55 (fen : Nat) :
    check_4797477adf6c_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_4797477adf6c_55 299999, check_4797477adf6c_55 300000, check_4797477adf6c_55 1000000, check_4797477adf6c_55 1000001) =
    (false, true, true, false) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第五十六条　违反本条例规定，药品生产、批发企业发现含麻黄碱类复方制剂异常购买情形，未立即暂停销售并按照规定报告的，由药品监督管理部门给予警告，并处三万元以上十万元以下罚款。
违反本条例规定，药品零售企业发现含麻黄碱类复方制剂大量、多次购买，超过正常医疗需求，未按照规定报告的，由药品监督管理部门给予警告，并处二万元以上五万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_4797477adf6c_56 := inBand 3000000 10000000
theorem rule_4797477adf6c_56 (fen : Nat) :
    check_4797477adf6c_56 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_4797477adf6c_56 2999999, check_4797477adf6c_56 3000000, check_4797477adf6c_56 10000000, check_4797477adf6c_56 10000001) =
    (false, true, true, false) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第五十七条　违反本条例规定，企业或者个人将反应釜等设施设备出租或者转让给其他企业或个人用于化工、医药产品生产、储存，未按照规定报告相关信息的，由公安机关给予警告；情节严重的，并处二万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_4797477adf6c_57 := inBand 2000000 5000000
theorem rule_4797477adf6c_57 (fen : Nat) :
    check_4797477adf6c_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_4797477adf6c_57 1999999, check_4797477adf6c_57 2000000, check_4797477adf6c_57 5000000, check_4797477adf6c_57 5000001) =
    (false, true, true, false) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第五十八条　违反本条例规定，有关场所的经营者、管理者，在其场所内发现涉毒违法犯罪活动，未向公安机关报告的，由公安机关对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款，并按照下列规定对经营场所予以处罚:
（一）单次被查获贩卖、吸食、注射毒品五人以下(含五人)的，处一万元以上二万元以下罚款；
（二）单次被查获贩卖、吸食、注射毒品五人以上十人以下(含十人)的，处二万元以上五万元以下罚款；
（三）单次被查获贩卖、吸食、注射毒品十人以上二十人以下(含二十人)的，处五万元以上十万元以下罚款；
（四）单次被查获贩卖、吸食、注射毒品二十人以上的，或者一年内发生贩卖、吸食、注射毒品被查获二次以上的，处十万元以上二十万元以下罚款，并责令停业整顿三个月至六个月。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_4797477adf6c_58 := inBand 500000 2000000
theorem rule_4797477adf6c_58 (fen : Nat) :
    check_4797477adf6c_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_4797477adf6c_58 499999, check_4797477adf6c_58 500000, check_4797477adf6c_58 2000000, check_4797477adf6c_58 2000001) =
    (false, true, true, false) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第五十九条　违反本条例规定，公路、铁路、水路、航空、城市轨道交通等交通运输经营单位未建立驾驶人员吸毒筛查制度的，由其行政主管部门责令限期改正，予以警告；发现驾驶人员有吸毒行为，未按照规定停止其驾驶行为的，由公安机关给予警告；情节严重的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_4797477adf6c_59 := inBand 2000000 5000000
theorem rule_4797477adf6c_59 (fen : Nat) :
    check_4797477adf6c_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_4797477adf6c_59 1999999, check_4797477adf6c_59 2000000, check_4797477adf6c_59 5000000, check_4797477adf6c_59 5000001) =
    (false, true, true, false) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第六十一条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_4797477adf6c_61 := reached 20200101
theorem rule_4797477adf6c_61 (d : Nat) (h : check_4797477adf6c_61 d) (later : Nat) (le : d ≤ later) :
    check_4797477adf6c_61 later := reached_later h le
example : ¬ check_4797477adf6c_61 20191231 ∧ check_4797477adf6c_61 20200101 := by
  unfold check_4797477adf6c_61 reached
  decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文
第八十条　违反本条例规定，私自采集或者采伐省重点保护的天然种质资源的，由县级以上人民政府农业农村、林业草原主管部门按照职责分工责令停止违法行为，没收种质资源和违法所得，并处五千元以上三万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_072129e34398_80 := inBand 500000 3000000
theorem rule_072129e34398_80 (fen : Nat) :
    check_072129e34398_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_072129e34398_80 499999, check_072129e34398_80 500000, check_072129e34398_80 3000000, check_072129e34398_80 3000001) =
    (false, true, true, false) := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文
第八十一条　违反本条例规定，销售超过质量保证期的农作物种子的，由县级以上人民政府农业农村主管部门责令停止销售；情节严重的，没收违法所得并处二千元以上二万元以下罚款；构成生产经营假、劣种子的，依照有关法律、法规的规定予以处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_072129e34398_81 := inBand 200000 2000000
theorem rule_072129e34398_81 (fen : Nat) :
    check_072129e34398_81 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_072129e34398_81 199999, check_072129e34398_81 200000, check_072129e34398_81 2000000, check_072129e34398_81 2000001) =
    (false, true, true, false) := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文
第八十三条　违反本条例规定，养殖水生外来种、杂交种，未向县级以上人民政府渔业主管部门备案或者未制定应急处置预案的，责令限期改正；逾期不改正的，处五万元以下罚款。
违反本条例规定，养殖水生外来种、杂交种，未采取必要的防护措施，致使物种逃逸造成生态安全风险的，责令限期采取补救措施，处五万元以上十万元以下罚款；造成严重后果的，处十万元以上五十万元以下罚款。逾期未采取补救措施的，由渔业执法机构代为采取相关措施，所需费用由违法者承担。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_072129e34398_83 := inBand 5000000 10000000
theorem rule_072129e34398_83 (fen : Nat) :
    check_072129e34398_83 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_072129e34398_83 4999999, check_072129e34398_83 5000000, check_072129e34398_83 10000000, check_072129e34398_83 10000001) =
    (false, true, true, false) := by decide

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文
第八十八条　本条例自2020年8月1日起施行。
施行日 · 「本条例自2020年8月1日起施行。」
-/
def check_cbd3cffa2f55_88 := reached 20200801
theorem rule_cbd3cffa2f55_88 (d : Nat) (h : check_cbd3cffa2f55_88 d) (later : Nat) (le : d ≤ later) :
    check_cbd3cffa2f55_88 later := reached_later h le
example : ¬ check_cbd3cffa2f55_88 20200731 ∧ check_cbd3cffa2f55_88 20200801 := by
  unfold check_cbd3cffa2f55_88 reached
  decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文
第二十六条　违反本条例第九条第二款规定，出租人将不具备合法手续和居住安全条件的房屋及地下储藏室、车库、卫生间、厨房、过道、阳台等非居住空间出租用作居住的，由住房和城乡建设等有关部门责令限期改正；逾期不改正的，可以处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_4158a3f5597b_26 := inBand 500000 3000000
theorem rule_4158a3f5597b_26 (fen : Nat) :
    check_4158a3f5597b_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_4158a3f5597b_26 499999, check_4158a3f5597b_26 500000, check_4158a3f5597b_26 3000000, check_4158a3f5597b_26 3000001) =
    (false, true, true, false) := by decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文
第二十七条　违反本条例第十条、第十六条、第十八条规定，出租人、承租人未按规定报送租赁房屋和居住人信息的，由公安机关责令限期改正；逾期未改正的，由公安机关处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_4158a3f5597b_27 := inBand 20000 50000
theorem rule_4158a3f5597b_27 (fen : Nat) :
    check_4158a3f5597b_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_4158a3f5597b_27 19999, check_4158a3f5597b_27 20000, check_4158a3f5597b_27 50000, check_4158a3f5597b_27 50001) =
    (false, true, true, false) := by decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文
第二十八条　违反本条例第十四条第一项规定，出租人将房屋出租给无有效身份证件的人员的，由公安机关处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_4158a3f5597b_28 := inBand 20000 50000
theorem rule_4158a3f5597b_28 (fen : Nat) :
    check_4158a3f5597b_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_4158a3f5597b_28 19999, check_4158a3f5597b_28 20000, check_4158a3f5597b_28 50000, check_4158a3f5597b_28 50001) =
    (false, true, true, false) := by decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文
第二十九条　违反本条例第十五条规定，出租人未建立治安、消防安全管理制度，未确定安全管理人员，未落实安全管理责任，未安装使用视频监控设备，未留存监控录像资料，删改或者非法挪作他用的，由公安机关责令限期改正；逾期未改正或者造成严重后果的，由公安机关处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4158a3f5597b_29 := inBand 100000 500000
theorem rule_4158a3f5597b_29 (fen : Nat) :
    check_4158a3f5597b_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4158a3f5597b_29 99999, check_4158a3f5597b_29 100000, check_4158a3f5597b_29 500000, check_4158a3f5597b_29 500001) =
    (false, true, true, false) := by decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文
第三十条　违反本条例第十八条第三项规定，承租人留宿无有效身份证件的人员的，由公安机关处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_4158a3f5597b_30 := inBand 20000 50000
theorem rule_4158a3f5597b_30 (fen : Nat) :
    check_4158a3f5597b_30 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_4158a3f5597b_30 19999, check_4158a3f5597b_30 20000, check_4158a3f5597b_30 50000, check_4158a3f5597b_30 50001) =
    (false, true, true, false) := by decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文
第三十一条　违反本条例第十九条规定，房屋租赁中介机构及其工作人员向无有效身份证件人员介绍租赁房屋、未按规定办理租赁房屋信息登记的，由公安机关对房屋租赁中介机构处五千元以上一万元以下罚款；对工作人员处一千元以上三千元以下罚款。
违反本条例第二十条第二款规定，房屋租赁中介机构及其工作人员将获悉的租赁房屋信息出售或者非法提供给他人的，由公安机关没收违法所得，对房屋租赁中介机构处一万元以上三万元以下罚款；对工作人员，处一千元以上三千元以下罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_4158a3f5597b_31 := inBand 500000 1000000
theorem rule_4158a3f5597b_31 (fen : Nat) :
    check_4158a3f5597b_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_4158a3f5597b_31 499999, check_4158a3f5597b_31 500000, check_4158a3f5597b_31 1000000, check_4158a3f5597b_31 1000001) =
    (false, true, true, false) := by decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文
第三十二条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_4158a3f5597b_32 := reached 20200101
theorem rule_4158a3f5597b_32 (d : Nat) (h : check_4158a3f5597b_32 d) (later : Nat) (le : d ≤ later) :
    check_4158a3f5597b_32 later := reached_later h le
example : ¬ check_4158a3f5597b_32 20191231 ∧ check_4158a3f5597b_32 20200101 := by
  unfold check_4158a3f5597b_32 reached
  decide

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文
第四十七条　在突发事件应对工作中，县级以上人民政府及其有关部门、乡（镇）人民政府、街道办事处违反本条例规定，不履行法定职责的，由其上级行政机关或者监察机关责令限期改正；有下列情形之一的，根据情节对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）未按照规定制定突发事件应急预案的；
（二）未按照规定组织开展应急演练的；
（三）未按照规定对容易引发自然灾害、事故灾难、公共卫生事件的危险源、危险区域进行调查、登记及风险评估的；
（四）未按照规定建立应急救援队伍的。
任一情形 · 「有下列情形之一的，根据情节对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_1479882e7e1d_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1479882e7e1d_47 (x1 x2 x3 x4 : Bool) :
    check_1479882e7e1d_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1479882e7e1d_47, and_assoc]
example : (check_1479882e7e1d_47 false false false false, check_1479882e7e1d_47 false false false true, check_1479882e7e1d_47 true false false false) =
    (false, true, true) := by decide

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文
第四十五条　作为统计调查对象的国家机关、企业事业单位或者其他组织有下列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以予以通报；其负有责任的领导人员和直接责任人员属于公职人员的，由任免机关、单位或者监察机关依法给予处分：
（一）拒绝提供统计资料或者经催报后仍未按时提供统计资料的；
（二）提供不真实或者不完整的统计资料的；
（三）拒绝答复或者不如实答复统计检查查询书的；
（四）拒绝、阻碍统计调查、统计检查的；
（五）转移、隐匿、篡改、毁弃或者拒绝提供原始记录和凭证、统计台账、统计调查表及其他相关证明和资料的。
企业事业单位或者其他组织有前款所列行为之一的，可以并处十万元以下的罚款；情节严重的，并处十万元以上五十万元以下的罚款。
个体工商户有本条第一款所列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以并处一万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_874a5b5acecb_45 := inBand 10000000 50000000
theorem rule_874a5b5acecb_45 (fen : Nat) :
    check_874a5b5acecb_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_874a5b5acecb_45 9999999, check_874a5b5acecb_45 10000000, check_874a5b5acecb_45 50000000, check_874a5b5acecb_45 50000001) =
    (false, true, true, false) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第四十五条　禁止下列损害绿化的行为：
（一）毁林开垦和毁林采石、采砂、采土；
（二）擅自改变林地用途；
（三）擅自在绿地内搭建建筑物、构筑物；
（四）在绿地内堆放杂物、焚烧物品、排放污水或者倾倒有毒有害物质；
（五）擅自采挖树木，践踏绿地，损伤树木花草；
（六）损毁绿化设施；
（七）在树木上设置广告牌、标语牌或者牵拉绳索、架设电线，以树承重；
（八）其他损害绿化的行为。
禁止行为 · 「禁止下列损害绿化的行为：」
-/
def check_9227b2ae6c0c_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9227b2ae6c0c_45 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9227b2ae6c0c_45 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9227b2ae6c0c_45, and_assoc]
example : (check_9227b2ae6c0c_45 false false false false false false false false, check_9227b2ae6c0c_45 false false false false false false false true, check_9227b2ae6c0c_45 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第五十八条　县级以上人民政府和绿化相关主管部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）擅自变更造林绿化规划或者城市绿地系统规划的；
（二）对绿化违法行为包庇、纵容的；
（三）不依法行使职权，并造成严重后果的；
（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「县级以上人民政府和绿化相关主管部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9227b2ae6c0c_58 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9227b2ae6c0c_58 (x1 x2 x3 x4 : Bool) :
    check_9227b2ae6c0c_58 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9227b2ae6c0c_58, and_assoc]
example : (check_9227b2ae6c0c_58 false false false false, check_9227b2ae6c0c_58 false false false true, check_9227b2ae6c0c_58 true false false false) =
    (false, true, true) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第七十一条　违反本条例规定，损毁绿化设施的，由绿化相关主管部门责令停止违法行为，赔偿损失，处五百元以上一千元以下的罚款；造成树木死亡的，处树木基准价值五倍以上十倍以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_9227b2ae6c0c_71 := inBand 50000 100000
theorem rule_9227b2ae6c0c_71 (fen : Nat) :
    check_9227b2ae6c0c_71 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9227b2ae6c0c_71 49999, check_9227b2ae6c0c_71 50000, check_9227b2ae6c0c_71 100000, check_9227b2ae6c0c_71 100001) =
    (false, true, true, false) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第七十二条　违反本条例规定，有下列行为之一的，由城市绿化行政主管部门给予警告或者责令停止违法行为、限期改正、赔偿损失，并处罚款：
（一）在树木上设置广告牌、标语牌或者牵拉绳索、架设电线，以树承重的，处二百元以上五百元以下的罚款；
（二）践踏绿地，损伤树木花草，在绿地内堆放杂物、焚烧物品、排放污水的，处三百元以上五百元以下的罚款；
（三）在绿地内倾倒有毒有害物质的，处一千元以上三千元以下的罚款；
（四）擅自采挖树木的，处采挖树木价值一倍以上三倍以下的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市绿化行政主管部门给予警告或者责令停止违法行为、限期改正、赔偿损失，并处罚款：」
-/
def check_9227b2ae6c0c_72 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9227b2ae6c0c_72 (x1 x2 x3 x4 : Bool) :
    check_9227b2ae6c0c_72 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9227b2ae6c0c_72, and_assoc]
example : (check_9227b2ae6c0c_72 false false false false, check_9227b2ae6c0c_72 false false false true, check_9227b2ae6c0c_72 true false false false) =
    (false, true, true) := by decide

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文
第二十四条　本规定自2025年9月1日起施行。
施行日 · 「本规定自2025年9月1日起施行。」
-/
def check_995bdd4c388d_24 := reached 20250901
theorem rule_995bdd4c388d_24 (d : Nat) (h : check_995bdd4c388d_24 d) (later : Nat) (le : d ≤ later) :
    check_995bdd4c388d_24 later := reached_later h le
example : ¬ check_995bdd4c388d_24 20250831 ∧ check_995bdd4c388d_24 20250901 := by
  unfold check_995bdd4c388d_24 reached
  decide

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文
第六十九条　违反本条例规定，未经批准擅自取用地下水的，由水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上二十万元以下罚款；其中，在地下水禁止开采区、限制开采区范围内擅自取用地下水的，处五万元以上五十万元以下罚款。
违反本条例规定，工业、农业、服务业等用水单位超过用水定额的，由县级以上人民政府有关行业主管部门责令限期改正；逾期未改正的，依法核减其用水计划。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_353a25516855_69 := inBand 2000000 20000000
theorem rule_353a25516855_69 (fen : Nat) :
    check_353a25516855_69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_353a25516855_69 1999999, check_353a25516855_69 2000000, check_353a25516855_69 20000000, check_353a25516855_69 20000001) =
    (false, true, true, false) := by decide

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文
第七十一条　违反本条例规定，有下列情形之一的，由县级以上人民政府水行政主管部门会同有关部门予以处罚：
（一）未按规定安装取用水计量设施或者监测设备的，按照《取水许可和水资源费征收管理条例》第五十三条的规定予以处罚；
（二）取用水计量设施或者监测设备运行不正常的，按照《取水许可和水资源费征收管理条例》第五十三条的规定予以处罚；
（三）在线计量监测设备未按要求与水行政主管部门的监测设备联网的，责令限期改正；逾期未改正的，处五千元以上五万元以下罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由县级以上人民政府水行政主管部门会同有关部门予以处罚：」
-/
def check_353a25516855_71 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_353a25516855_71 (x1 x2 x3 : Bool) :
    check_353a25516855_71 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_353a25516855_71, and_assoc]
example : (check_353a25516855_71 false false false, check_353a25516855_71 false false true, check_353a25516855_71 true false false) =
    (false, true, true) := by decide

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文
第七十二条　违反本条例规定，有下列行为之一的，由县级以上人民政府有关部门按照职责分工予以处罚：
（一）项目建设单位未落实建设节水设施要求的，或者建设项目擅自停用节水设施的，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款；
（二）建设项目的节水设施没有建成或者没有达到国家规定要求，擅自投入使用的，责令停止使用，限期改正，处五万元以上十万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府有关部门按照职责分工予以处罚：」
-/
def check_353a25516855_72 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_353a25516855_72 (x1 x2 : Bool) :
    check_353a25516855_72 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_353a25516855_72]
example : (check_353a25516855_72 false false, check_353a25516855_72 false true, check_353a25516855_72 true false) =
    (false, true, true) := by decide

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文
第五十五条　节能服务机构从事节能咨询、设计、评估、检测、审计、认证等活动提供虚假信息的，由节能主管部门责令改正，没收违法所得，并处八万元以上十万元以下罚款。
罚款区间 · 「八万元以上十万元以下罚款」
-/
def check_4c37fd95da13_55 := inBand 8000000 10000000
theorem rule_4c37fd95da13_55 (fen : Nat) :
    check_4c37fd95da13_55 fen = true ↔ 8000000 ≤ fen ∧ fen - 8000000 ≤ 2000000 :=
  offset_iff 8000000 10000000 fen (by decide)
example : (check_4c37fd95da13_55 7999999, check_4c37fd95da13_55 8000000, check_4c37fd95da13_55 10000000, check_4c37fd95da13_55 10000001) =
    (false, true, true, false) := by decide

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文
第五十七条　违反本条例规定，重点用能单位未按照标准和程序开展能源审计的，由县级以上人民政府节能主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_4c37fd95da13_57 := inBand 1000000 3000000
theorem rule_4c37fd95da13_57 (fen : Nat) :
    check_4c37fd95da13_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_4c37fd95da13_57 999999, check_4c37fd95da13_57 1000000, check_4c37fd95da13_57 3000000, check_4c37fd95da13_57 3000001) =
    (false, true, true, false) := by decide

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文
第二十条　行政执法监督机关发现被监督机关有下列情形之一的，应当发出《行政执法监督通知书》，责令其改正：
（一）执法主体、执法权限、执法程序不合法的；
（二）执法决定不合法或者明显不当的；
（三）不履行或者不正确履行法定职责的；
（四）落实行政执法制度不规范的；
（五）利用执法牟取不正当利益的；
（六）粗暴、野蛮等不文明执法的；
（七）其他违反法律、法规、规章的情形。
任一情形 · 「行政执法监督机关发现被监督机关有下列情形之一的，应当发出《行政执法监督通知书》，责令其改正：」
-/
def check_a9b7f9daf9b9_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a9b7f9daf9b9_20 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a9b7f9daf9b9_20 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a9b7f9daf9b9_20, and_assoc]
example : (check_a9b7f9daf9b9_20 false false false false false false false, check_a9b7f9daf9b9_20 false false false false false false true, check_a9b7f9daf9b9_20 true false false false false false false) =
    (false, true, true) := by decide

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文
第二十七条　行政执法监督机关实施行政执法监督时，发现地方性法规、政府规章和规范性文件有下列情形之一的，应当向地方性法规、政府规章和规范性文件的制定机关提出修改或者废止建议：
（一）与上位法相抵触的；
（二）与国家政策重大调整不相适应的；
（三）没有达到预期效果或者不适应经济社会发展要求的；
（四）其他原因需要修改或者废止的。
任一情形 · 「行政执法监督机关实施行政执法监督时，发现地方性法规、政府规章和规范性文件有下列情形之一的，应当向地方性法规、政府规章和规范性文件的制定机关提出修改或者废止建议：」
-/
def check_a9b7f9daf9b9_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a9b7f9daf9b9_27 (x1 x2 x3 x4 : Bool) :
    check_a9b7f9daf9b9_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a9b7f9daf9b9_27, and_assoc]
example : (check_a9b7f9daf9b9_27 false false false false, check_a9b7f9daf9b9_27 false false false true, check_a9b7f9daf9b9_27 true false false false) =
    (false, true, true) := by decide

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文
第三十二条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_a9b7f9daf9b9_32 := reached 20190701
theorem rule_a9b7f9daf9b9_32 (d : Nat) (h : check_a9b7f9daf9b9_32 d) (later : Nat) (le : d ≤ later) :
    check_a9b7f9daf9b9_32 later := reached_later h le
example : ¬ check_a9b7f9daf9b9_32 20190630 ∧ check_a9b7f9daf9b9_32 20190701 := by
  unfold check_a9b7f9daf9b9_32 reached
  decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文
第十四条　使用计量器具不得有下列行为：
（一）破坏计量器具准确度；
（二）伪造或者破坏计量检定标志、封缄；
（三）使用未经检定、超过检定周期或者检定不合格的计量器具；
（四）使用国家和本省明令禁止使用或者失去应有准确度的计量器具；
（五）使用以欺骗消费者为目的的计量器具；
（六）伪造计量数据；
（七）随意改装强制检定计量器具。
禁止行为 · 「使用计量器具不得有下列行为：」
-/
def check_e319d6a5d829_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_e319d6a5d829_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_e319d6a5d829_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_e319d6a5d829_14, and_assoc]
example : (check_e319d6a5d829_14 false false false false false false false, check_e319d6a5d829_14 false false false false false false true, check_e319d6a5d829_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文
第十五条　开展计量检定应当符合下列条件：
（一）计量标准器具应当经县级以上计量行政主管部门考核合格并取得相应的合格证书；
（二）计量检定人员必须经考核合格；
（三）在县级以上计量行政主管部门限定的检定范围内工作；
（四）执行相应的计量检定规程。
全部条件 · 「开展计量检定应当符合下列条件：」
-/
def check_e319d6a5d829_15 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_e319d6a5d829_15 (x1 x2 x3 x4 : Bool) :
    check_e319d6a5d829_15 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_e319d6a5d829_15, and_assoc]
example : (check_e319d6a5d829_15 true true true true, check_e319d6a5d829_15 true true true false, check_e319d6a5d829_15 false true true true) =
    (true, false, false) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文
第三十六条　对计量违法行为的投诉、申诉和举报，县级以上计量行政主管部门应当自接到投诉、申诉和举报之日起五日内作出是否受理的决定，并通知当事人和有关人员；不予受理的，应当向当事人说明原因。
日数余量 · 「自接到投诉、申诉和举报之日起五日内」
-/
def check_e319d6a5d829_36 := remaining .day 5
theorem rule_e319d6a5d829_36 (used : Nat) :
    (∃ r : Int, check_e319d6a5d829_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e319d6a5d829_36 .day 4, check_e319d6a5d829_36 .day 5, check_e319d6a5d829_36 .day 6, check_e319d6a5d829_36 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文
第三十八条　违反本条例第六条规定，使用非法定计量单位的，责令限期改正；属经营性行为的，责令停止并可处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_e319d6a5d829_38 := inBand 10000 100000
theorem rule_e319d6a5d829_38 (fen : Nat) :
    check_e319d6a5d829_38 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_e319d6a5d829_38 9999, check_e319d6a5d829_38 10000, check_e319d6a5d829_38 100000, check_e319d6a5d829_38 100001) =
    (false, true, true, false) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文
第三十九条　制造、修理、安装、改装、销售、进口以及使用计量器具的单位和个人，违反本条例规定的，给予下列处罚：
（一）违反第十一条、第十二条、第十八条规定的，责令停止制造、停止安装、改装业务、停止安装使用，没收违法所得，可并处二千元以上三万元以下罚款；其中利用他人计量器具申请定型鉴定或者样机试验的，没收样机，吊销许可证；
（二）违反第十三条规定的，责令停止销售，没收计量器具和违法所得，可并处违法所得一倍以上五倍以下罚款；
（三）违反第十四条规定的，责令停止使用，没收计量器具和违法所得，可并处五百元以上二千元以下罚款；造成损失的，依法赔偿；
（四）违反第十九条、第二十条规定的，责令停止使用限期改正，可并处二百元以上一千元以下罚款；
（五）违反第二十三条规定的，没收非法印、证和违法所得，可并处五百元以上二千元以下罚款。
罚款区间 · 「二千元以上三万元以下罚款」
-/
def check_e319d6a5d829_39 := inBand 200000 3000000
theorem rule_e319d6a5d829_39 (fen : Nat) :
    check_e319d6a5d829_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (check_e319d6a5d829_39 199999, check_e319d6a5d829_39 200000, check_e319d6a5d829_39 3000000, check_e319d6a5d829_39 3000001) =
    (false, true, true, false) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文
第四十条　产品质量检验机构、检测机构、社会公正计量机构和计量检定机构违反本条例规定的，给予下列处罚：
（一）违反第十五条、第十六条、第二十一条、第二十二条的，责令停止检定、检验、检测，限期改正，宣布向社会出具的数据和文件无效，没收违法所得，可并处二百元以上一千元以下罚款；
（二）违反第十七条规定，未在规定或者协商的期限内完成检定工作的，受检单位可免交检定费；损坏送检计量器具或者给受检单位造成损失的，依法承担赔偿责任；情节严重的，给予直接责任人行政处分。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_e319d6a5d829_40 := inBand 20000 100000
theorem rule_e319d6a5d829_40 (fen : Nat) :
    check_e319d6a5d829_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_e319d6a5d829_40 19999, check_e319d6a5d829_40 20000, check_e319d6a5d829_40 100000, check_e319d6a5d829_40 100001) =
    (false, true, true, false) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文
第四十一条　经营者违反本条例规定的，给予下列处罚：
（一）违反第二十四条、第二十七条规定的，责令限期改正，可并处二百元以上二千元以下罚款；
（二）违反第二十五条、第二十六条、第二十八条、第二十九条规定的，责令限期改正，没收违法所得，并处违法所得一倍以上五倍以下罚款；
（三）违反第三十一条第一款规定的，责令限期改正，没收违法所得，并处违法所得一倍以上五倍以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_e319d6a5d829_41 := inBand 20000 200000
theorem rule_e319d6a5d829_41 (fen : Nat) :
    check_e319d6a5d829_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e319d6a5d829_41 19999, check_e319d6a5d829_41 20000, check_e319d6a5d829_41 200000, check_e319d6a5d829_41 200001) =
    (false, true, true, false) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文
第四十三条　以违法所得为罚款基数，违法所得难以计算或者无违法所得的，可处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_e319d6a5d829_43 := inBand 200000 2000000
theorem rule_e319d6a5d829_43 (fen : Nat) :
    check_e319d6a5d829_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_e319d6a5d829_43 199999, check_e319d6a5d829_43 200000, check_e319d6a5d829_43 2000000, check_e319d6a5d829_43 2000001) =
    (false, true, true, false) := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文
第七十六条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_9542cafb405c_76 := reached 20230101
theorem rule_9542cafb405c_76 (d : Nat) (h : check_9542cafb405c_76 d) (later : Nat) (le : d ≤ later) :
    check_9542cafb405c_76 later := reached_later h le
example : ¬ check_9542cafb405c_76 20221231 ∧ check_9542cafb405c_76 20230101 := by
  unfold check_9542cafb405c_76 reached
  decide

end LocalLaw.Supplement
