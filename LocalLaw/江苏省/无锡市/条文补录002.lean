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

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文
第五十七条　违反本条例第二十一条规定，有下列情形之一的，由环境卫生行政管理部门责令限期改正；逾期未改正的，按照下列规定进行处罚：
（一）违反第三项规定，生活垃圾分类投放管理责任人未按照有关规定设置生活垃圾分类收集点和收集容器的，处以一千元以上一万元以下罚款；
（二）违反第五项规定，生活垃圾分类投放管理责任人未将分类投放的生活垃圾交由符合规定条件的生活垃圾收集、运输单位收集、运输的，处以二千元以上二万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9e42d22ba14c_57 := inBand 100000 1000000
theorem rule_9e42d22ba14c_57 (fen : Nat) :
    check_9e42d22ba14c_57 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9e42d22ba14c_57 99999, check_9e42d22ba14c_57 100000, check_9e42d22ba14c_57 1000000, check_9e42d22ba14c_57 1000001) =
    (false, true, true, false) := by decide

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文
第五十九条　违反本条例第二十九条规定，有下列情形之一的，由环境卫生行政管理部门处以五千元以上三万元以下罚款：
（一）未配备相应的收集、运输设备和作业人员的；
（二）运输工具不符合规定要求的；
（三）未将生活垃圾收集容器复位，清扫作业场地的；
（四）未按照规定的时间、路线和要求分类收集、运输生活垃圾，或者滴漏污水的。
任一情形 · 「违反本条例第二十九条规定，有下列情形之一的，由环境卫生行政管理部门处以五千元以上三万元以下罚款：」
-/
def check_9e42d22ba14c_59 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9e42d22ba14c_59 (x1 x2 x3 x4 : Bool) :
    check_9e42d22ba14c_59 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9e42d22ba14c_59, and_assoc]
example : (check_9e42d22ba14c_59 false false false false, check_9e42d22ba14c_59 false false false true, check_9e42d22ba14c_59 true false false false) =
    (false, true, true) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第二十七条　电梯使用单位停用电梯的，应当采取必要的安全防护措施。
电梯拟停用时间超过一年的，电梯使用单位应当自停用之日起三十日内书面告知市场监督管理部门。重新启用的，电梯使用单位应当按照国家和省有关规定进行检验，检验合格后方可启用，并书面告知市场监督管理部门。
日数余量 · 「自停用之日起三十日内」
-/
def check_899c1a097606_27 := remaining .day 30
theorem rule_899c1a097606_27 (used : Nat) :
    (∃ r : Int, check_899c1a097606_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_899c1a097606_27 .day 29, check_899c1a097606_27 .day 30, check_899c1a097606_27 .day 31, check_899c1a097606_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第三十一条　开展电梯维护保养业务的单位，应当符合相应资质要求，设置固定的办公场所，配备具有相应资格的作业人员，并在首次开展电梯维护保养工作前，书面告知市场监督管理部门。信息发生变更的，应当在变更之日起十五日内，告知市场监督管理部门。
日数余量 · 「十五日内」
-/
def check_899c1a097606_31 := remaining .day 15
theorem rule_899c1a097606_31 (used : Nat) :
    (∃ r : Int, check_899c1a097606_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_899c1a097606_31 .day 14, check_899c1a097606_31 .day 15, check_899c1a097606_31 .day 16, check_899c1a097606_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第三十四条　电梯维护保养单位发现有下列情形之一的，应当书面向电梯使用单位提出停用电梯的意见，配合电梯使用单位采取有效的安全措施，并向市场监督管理部门报告：
（一）使用未经检验或者检验不合格的电梯的；
（二）使用已经停用或者报废的电梯的；
（三）违规进行电梯改造、修理、更新的；
（四）其他严重危及电梯使用安全的情形。
任一情形 · 「电梯维护保养单位发现有下列情形之一的，应当书面向电梯使用单位提出停用电梯的意见，配合电梯使用单位采取有效的安全措施，并向市场监督管理部门报告：」
-/
def check_899c1a097606_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_899c1a097606_34 (x1 x2 x3 x4 : Bool) :
    check_899c1a097606_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_899c1a097606_34, and_assoc]
example : (check_899c1a097606_34 false false false false, check_899c1a097606_34 false false false true, check_899c1a097606_34 true false false false) =
    (false, true, true) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第五十五条　违反本条例第十五条第一款规定，电梯制造单位、维护保养单位未将电梯安全运行数据实时传输至市人民政府统一建立的物联网智慧监管平台的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_899c1a097606_55 := inBand 1000000 3000000
theorem rule_899c1a097606_55 (fen : Nat) :
    check_899c1a097606_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_899c1a097606_55 999999, check_899c1a097606_55 1000000, check_899c1a097606_55 3000000, check_899c1a097606_55 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第五十六条　违反本条例第二十三条第五项规定，电梯使用单位未对维护保养作业进行现场监督和签字确认的，由市场监督管理部门责令限期改正；逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_899c1a097606_56 := inBand 200000 2000000
theorem rule_899c1a097606_56 (fen : Nat) :
    check_899c1a097606_56 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_899c1a097606_56 199999, check_899c1a097606_56 200000, check_899c1a097606_56 2000000, check_899c1a097606_56 2000001) =
    (false, true, true, false) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第五十七条　违反本条例第二十八条规定，电梯存在严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件，电梯使用单位未依法履行报废义务并办理使用登记证书注销手续的，由市场监督管理部门责令停止使用电梯，处三万元以上三十万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_899c1a097606_57 := inBand 3000000 30000000
theorem rule_899c1a097606_57 (fen : Nat) :
    check_899c1a097606_57 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_899c1a097606_57 2999999, check_899c1a097606_57 3000000, check_899c1a097606_57 30000000, check_899c1a097606_57 30000001) =
    (false, true, true, false) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第五十八条　违反本条例第三十条第一款第一项至第八项规定，电梯乘用人有影响电梯安全运行行为的，由相关部门责令改正，依法给予处罚；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人人身、财产损害的，依法承担赔偿责任。
违反本条例第三十条第二款规定，电梯乘用人使用载人电梯运载电动自行车或者其蓄电池，拒不听从劝阻的，由消防救援机构处二百元以上一千元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人人身、财产损害的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_899c1a097606_58 := inBand 20000 100000
theorem rule_899c1a097606_58 (fen : Nat) :
    check_899c1a097606_58 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_899c1a097606_58 19999, check_899c1a097606_58 20000, check_899c1a097606_58 100000, check_899c1a097606_58 100001) =
    (false, true, true, false) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第五十九条　违反本条例第三十二条第一款第三项规定，电梯维护保养单位未使用本单位作业人员开展维护保养的，由市场监督管理部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_899c1a097606_59 := inBand 1000000 3000000
theorem rule_899c1a097606_59 (fen : Nat) :
    check_899c1a097606_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_899c1a097606_59 999999, check_899c1a097606_59 1000000, check_899c1a097606_59 3000000, check_899c1a097606_59 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第六十条　违反本条例第三十三条规定，电梯维护保养单位未经电梯使用单位同意转包、分包维护保养业务的，由市场监督管理部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_899c1a097606_60 := inBand 1000000 10000000
theorem rule_899c1a097606_60 (fen : Nat) :
    check_899c1a097606_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_899c1a097606_60 999999, check_899c1a097606_60 1000000, check_899c1a097606_60 10000000, check_899c1a097606_60 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第六十一条　违反本条例第三十七条规定，电梯检验、检测机构未按照要求通过数据信息交换系统将报告提交市场监督管理部门的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_899c1a097606_61 := inBand 1000000 3000000
theorem rule_899c1a097606_61 (fen : Nat) :
    check_899c1a097606_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_899c1a097606_61 999999, check_899c1a097606_61 1000000, check_899c1a097606_61 3000000, check_899c1a097606_61 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第六十二条　违反本条例第四十二条第一款规定，电梯使用单位未建立二十四小时值班制度或者未设立值班电话并保持畅通的，由市场监督管理部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_899c1a097606_62 := inBand 1000000 10000000
theorem rule_899c1a097606_62 (fen : Nat) :
    check_899c1a097606_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_899c1a097606_62 999999, check_899c1a097606_62 1000000, check_899c1a097606_62 10000000, check_899c1a097606_62 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第六十三条　违反本条例第四十三条规定，电梯维护保养单位接到电梯困人故障报告后，未在三十分钟内赶到现场实施救援的，由市场监督管理部门处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_899c1a097606_63 := inBand 1000000 5000000
theorem rule_899c1a097606_63 (fen : Nat) :
    check_899c1a097606_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_899c1a097606_63 999999, check_899c1a097606_63 1000000, check_899c1a097606_63 5000000, check_899c1a097606_63 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文
第四十五条　本条例自2026年4月26日起施行。
施行日 · 「本条例自2026年4月26日起施行。」
-/
def check_dbbea5e914b4_45 := reached 20260426
theorem rule_dbbea5e914b4_45 (d : Nat) (h : check_dbbea5e914b4_45 d) (later : Nat) (le : d ≤ later) :
    check_dbbea5e914b4_45 later := reached_later h le
example : ¬ check_dbbea5e914b4_45 20260425 ∧ check_dbbea5e914b4_45 20260426 := by
  unfold check_dbbea5e914b4_45 reached
  decide

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文
第三十八条　镇人民政府、街道办事处负责社区戒毒康复工作的人员有下列行为之一的，依法给予处分：
（一）未与社区戒毒康复人员签订社区戒毒康复协议，不落实社区戒毒康复措施的；
（二）不履行本条例规定的报告义务的；
（三）其他不履行社区戒毒康复监督职责的行为。
任一情形 · 「镇人民政府、街道办事处负责社区戒毒康复工作的人员有下列行为之一的，依法给予处分：」
-/
def check_53e35a4c877b_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_53e35a4c877b_38 (x1 x2 x3 : Bool) :
    check_53e35a4c877b_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_53e35a4c877b_38, and_assoc]
example : (check_53e35a4c877b_38 false false false, check_53e35a4c877b_38 false false true, check_53e35a4c877b_38 true false false) =
    (false, true, true) := by decide

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文
第十三条　违反本条例第十条规定，在禁止燃放烟花爆竹区域内的酒店、宾馆经营者未履行告知、劝阻或者报告义务，并在其市容和环境卫生责任区内发生燃放烟花爆竹行为的，由公安机关对酒店、宾馆经营者处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9ef4363a3ad0_13 := inBand 20000 50000
theorem rule_9ef4363a3ad0_13 (fen : Nat) :
    check_9ef4363a3ad0_13 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9ef4363a3ad0_13 19999, check_9ef4363a3ad0_13 20000, check_9ef4363a3ad0_13 50000, check_9ef4363a3ad0_13 50001) =
    (false, true, true, false) := by decide

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文
第十八条　面向公众提供服务的心理咨询机构应当依法登记。登记机关应当同步将相关登记信息抄告卫生健康部门。
心理咨询机构开展业务应当具备下列条件：
（一）有固定的提供心理咨询服务的场所；
（二）配备必要的心理测量设施和设备；
（三）从事心理咨询的人员符合相关行业要求。
全部条件 · 「心理咨询机构开展业务应当具备下列条件：」
-/
def check_e19c0cc1029a_18 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_e19c0cc1029a_18 (x1 x2 x3 : Bool) :
    check_e19c0cc1029a_18 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_e19c0cc1029a_18, and_assoc]
example : (check_e19c0cc1029a_18 true true true, check_e19c0cc1029a_18 true true false, check_e19c0cc1029a_18 false true true) =
    (true, false, false) := by decide

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文
第四十五条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_e19c0cc1029a_45 := reached 20250301
theorem rule_e19c0cc1029a_45 (d : Nat) (h : check_e19c0cc1029a_45 d) (later : Nat) (le : d ≤ later) :
    check_e19c0cc1029a_45 later := reached_later h le
example : ¬ check_e19c0cc1029a_45 20250228 ∧ check_e19c0cc1029a_45 20250301 := by
  unfold check_e19c0cc1029a_45 reached
  decide

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文
第四十八条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_1b9d89d6a25f_48 := reached 20250501
theorem rule_1b9d89d6a25f_48 (d : Nat) (h : check_1b9d89d6a25f_48 d) (later : Nat) (le : d ≤ later) :
    check_1b9d89d6a25f_48 later := reached_later h le
example : ¬ check_1b9d89d6a25f_48 20250430 ∧ check_1b9d89d6a25f_48 20250501 := by
  unfold check_1b9d89d6a25f_48 reached
  decide

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文
第二十二条　蔬菜基地内必须从事蔬菜生产，禁止下列行为：
（一）从事其他农作物生产和发展林果业；
（二）建房、取土、挖塘养鱼、堆放固体废弃物；
（三）弃耕抛荒和破坏地力；
（四）向蔬菜基地排放污染物；
（五）其他破坏蔬菜基地的行为。
禁止行为 · 「蔬菜基地内必须从事蔬菜生产，禁止下列行为：」
-/
def check_94962c93f18d_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_94962c93f18d_22 (x1 x2 x3 x4 x5 : Bool) :
    check_94962c93f18d_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_94962c93f18d_22, and_assoc]
example : (check_94962c93f18d_22 false false false false false, check_94962c93f18d_22 false false false false true, check_94962c93f18d_22 true false false false false) =
    (false, true, true) := by decide

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文
第三十一条　违反本条例第十七条、第十八条规定，未建立、保存蔬菜生产记录或者伪造蔬菜生产记录的，由农业行政部门责令限期改正；逾期不改正的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_94962c93f18d_31 := inBand 50000 200000
theorem rule_94962c93f18d_31 (fen : Nat) :
    check_94962c93f18d_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_94962c93f18d_31 49999, check_94962c93f18d_31 50000, check_94962c93f18d_31 200000, check_94962c93f18d_31 200001) =
    (false, true, true, false) := by decide

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文
第三十二条　违反本条例第十九条第二款规定，生产经营者销售检测不符合质量安全标准蔬菜的，由农业行政部门责令停止销售，追回已经销售的蔬菜，对不符合质量安全标准的蔬菜进行无害化处理或者监督销毁；有违法所得的，没收违法所得，并处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_94962c93f18d_32 := inBand 200000 2000000
theorem rule_94962c93f18d_32 (fen : Nat) :
    check_94962c93f18d_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_94962c93f18d_32 199999, check_94962c93f18d_32 200000, check_94962c93f18d_32 2000000, check_94962c93f18d_32 2000001) =
    (false, true, true, false) := by decide

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文
第三十三条　违反本条例第二十二条第一项规定，在蔬菜基地内从事其他农作物生产的，由农业行政部门责令限期改正；逾期不改正的，按照占用蔬菜基地土地面积每平方米处以十元以上十五元以下的罚款。
罚款区间 · 「十元以上十五元以下的罚款」
-/
def check_94962c93f18d_33 := inBand 1000 1500
theorem rule_94962c93f18d_33 (fen : Nat) :
    check_94962c93f18d_33 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 500 :=
  offset_iff 1000 1500 fen (by decide)
example : (check_94962c93f18d_33 999, check_94962c93f18d_33 1000, check_94962c93f18d_33 1500, check_94962c93f18d_33 1501) =
    (false, true, true, false) := by decide

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文
第三十二条　违反本条例第二十一条规定，有下列情形之一的，由景区管理机构按照下列规定进行处罚：
（一）向路面或者绿地倾倒污水、采摘花果、折损或者刻划树木、倚树搭棚、践踏花坛或者封闭的绿地的，处以五十元以上五百元以下的罚款；
（二）损坏喷水设施、栏杆的，处以二百元以上二千元以下的罚款，并依法赔偿；
（三）在指定区域外烧烤、在禁火区吸烟、擅自营火的，处以一百元以上一千元以下的罚款。
任一情形 · 「违反本条例第二十一条规定，有下列情形之一的，由景区管理机构按照下列规定进行处罚：」
-/
def check_1c39d13e45bf_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1c39d13e45bf_32 (x1 x2 x3 : Bool) :
    check_1c39d13e45bf_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1c39d13e45bf_32, and_assoc]
example : (check_1c39d13e45bf_32 false false false, check_1c39d13e45bf_32 false false true, check_1c39d13e45bf_32 true false false) =
    (false, true, true) := by decide

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文
第二十五条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_dfae19bd5462_25 := reached 20251101
theorem rule_dfae19bd5462_25 (d : Nat) (h : check_dfae19bd5462_25 d) (later : Nat) (le : d ≤ later) :
    check_dfae19bd5462_25 later := reached_later h le
example : ¬ check_dfae19bd5462_25 20251031 ∧ check_dfae19bd5462_25 20251101 := by
  unfold check_dfae19bd5462_25 reached
  decide

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文
第二十八条　本条例自2001年8月1日起施行。
施行日 · 「本条例自2001年8月1日起施行。」
-/
def check_5aa3f0165e47_28 := reached 20010801
theorem rule_5aa3f0165e47_28 (d : Nat) (h : check_5aa3f0165e47_28 d) (later : Nat) (le : d ≤ later) :
    check_5aa3f0165e47_28 later := reached_later h le
example : ¬ check_5aa3f0165e47_28 20010731 ∧ check_5aa3f0165e47_28 20010801 := by
  unfold check_5aa3f0165e47_28 reached
  decide

end LocalLaw.Supplement
