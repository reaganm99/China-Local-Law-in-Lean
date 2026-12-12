import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文
第二十四条　法规经市人民代表大会或者常务委员会通过后，常务委员会法制工作委员会应当在通过后十五日内按照规定报送省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016127c61fcb06ec := remaining .day 15
theorem rule_4028abcc61277793016127c61fcb06ec (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c61fcb06ec .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127c61fcb06ec .day 14, left_4028abcc61277793016127c61fcb06ec .day 15, left_4028abcc61277793016127c61fcb06ec .day 16, left_4028abcc61277793016127c61fcb06ec .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文
第八条　市场监管和相关部门应当持续优化市场主体登记办理流程，提供市场主体登记、公章刻制、涉税业务办理、社保登记、银行预约开户、住房公积金缴存登记等一站式集成服务。除涉及前置许可外，对申请材料齐全、符合法定形式的，市场主体开办手续应当在一个工作日内办结。
探索推进一业一证改革，将一个行业准入涉及的多张许可证整合为一张行业综合许可证，实现一证准营。
市场监管和相关部门应当优化市场主体简易注销和普通注销办理流程。
期限余量 · 「一个工作日内」
-/
def left_ff80818185c455590185c79aa68a123c := remaining .workday 1
theorem rule_ff80818185c455590185c79aa68a123c (used : Nat) :
    (∃ r : Int, left_ff80818185c455590185c79aa68a123c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff80818185c455590185c79aa68a123c .workday 0, left_ff80818185c455590185c79aa68a123c .workday 1, left_ff80818185c455590185c79aa68a123c .workday 2, left_ff80818185c455590185c79aa68a123c .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文
第二十二条　对走失的犬只，犬只收留所应当自犬只被收留之日起三个工作日内通知养犬人认领。
养犬人应当自收到通知之日起十五日内携带养犬登记证前往犬只收留所认领并承担必要的犬只看管费用；逾期无人认领的，按照无主犬只处理。
期限余量 · 「自收到通知之日起十五日内」
-/
def left_ff80808175265dd40176cc5237d544ba := remaining .day 15
theorem rule_ff80808175265dd40176cc5237d544ba (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176cc5237d544ba .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd40176cc5237d544ba .day 14, left_ff80808175265dd40176cc5237d544ba .day 15, left_ff80808175265dd40176cc5237d544ba .day 16, left_ff80808175265dd40176cc5237d544ba .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文
第二十条　新建、改建、扩建餐饮服务项目，应当符合国家饮食业环境保护技术规范。
餐饮服务业经营者应当自餐饮服务项目建设完成之日起十五日内向所在地生态环境部门备案，备案信息由生态环境部门共享至有关部门。备案事项发生变更的，餐饮服务业经营者应当自变更之日起十五日内办理变更备案。
生态环境部门应当加强对餐饮服务业经营者备案情况的监督检查。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff8081819b697249019ba07ea7494d78 := remaining .day 15
theorem rule_ff8081819b697249019ba07ea7494d78 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019ba07ea7494d78 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819b697249019ba07ea7494d78 .day 14, left_ff8081819b697249019ba07ea7494d78 .day 15, left_ff8081819b697249019ba07ea7494d78 .day 16, left_ff8081819b697249019ba07ea7494d78 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文
第二十七条　建筑垃圾运输单位违反本条例第十三条第一款规定，未对建筑垃圾运输车辆采取密闭或者其他措施防止建筑垃圾遗撒的，由城市管理部门责令改正，处五千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
建筑垃圾运输车辆的驾驶人违反本条例第十三条第二款规定，未在建筑垃圾运输车辆上安装行驶及装卸记录仪的，由公安机关交通管理部门责令限期改正，处二百元罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff54a6401a08a329e43364f := inBand 500000 2000000
theorem rule_ff8081819ff54a6401a08a329e43364f (fen : Nat) :
    fine_ff8081819ff54a6401a08a329e43364f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08a329e43364f 499999, fine_ff8081819ff54a6401a08a329e43364f 500000, fine_ff8081819ff54a6401a08a329e43364f 2000000, fine_ff8081819ff54a6401a08a329e43364f 2000001) =
    (false, true, true, false) := by decide

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文
第二十二条　海绵城市设施的运营维护单位违反本条例第十九条第三项规定，未开展日常巡查、养护和维修的，由城市管理部门或者其他有关部门按照下列规定处理：
（一）对城镇排水与污水处理设施中海绵城市设施的运营维护单位，责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；
（二）对城市道路中海绵城市设施的运营维护单位，责令限期改正，给予警告；对负有直接责任的主管人员和其他直接责任人员，依法给予处分；
（三）对其他海绵城市设施的运营维护单位，责令改正，并给予警告。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff80818190735063019081aeae3a2acc := inBand 10000000 50000000
theorem rule_ff80818190735063019081aeae3a2acc (fen : Nat) :
    fine_ff80818190735063019081aeae3a2acc fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff80818190735063019081aeae3a2acc 9999999, fine_ff80818190735063019081aeae3a2acc 10000000, fine_ff80818190735063019081aeae3a2acc 50000000, fine_ff80818190735063019081aeae3a2acc 50000001) =
    (false, true, true, false) := by decide

/- 《芜湖市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1
原文
第十二条　公民、法人和其他组织有权对违反本条例的行为进行举报，接到举报的国家机关应当对举报人的信息予以保密。
公安机关、城市管理部门应当建立烟花爆竹燃放管理举报反馈制度，对相关举报及时登记、查处，并在结案后三个工作日内向举报人反馈查处结果。对查证属实的，给予举报人奖励，奖励标准由市人民政府制定。
期限余量 · 「三个工作日内」
-/
def left_2c90e5ba65c68cf70166f61a6f3c12c1 := remaining .workday 3
theorem rule_2c90e5ba65c68cf70166f61a6f3c12c1 (used : Nat) :
    (∃ r : Int, left_2c90e5ba65c68cf70166f61a6f3c12c1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_2c90e5ba65c68cf70166f61a6f3c12c1 .workday 2, left_2c90e5ba65c68cf70166f61a6f3c12c1 .workday 3, left_2c90e5ba65c68cf70166f61a6f3c12c1 .workday 4, left_2c90e5ba65c68cf70166f61a6f3c12c1 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文
第二十九条　瓶装燃气经营企业违反本条例第九条第一款第六项规定，为用户安装气瓶未进行安全检查的，由城市管理部门责令限期改正，处二万元以上十万元以下罚款；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081817dc2b0fd017dc630da38090d := inBand 2000000 10000000
theorem rule_ff8081817dc2b0fd017dc630da38090d (fen : Nat) :
    fine_ff8081817dc2b0fd017dc630da38090d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817dc2b0fd017dc630da38090d 1999999, fine_ff8081817dc2b0fd017dc630da38090d 2000000, fine_ff8081817dc2b0fd017dc630da38090d 10000000, fine_ff8081817dc2b0fd017dc630da38090d 10000001) =
    (false, true, true, false) := by decide

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文
第二十条　生活垃圾分类处理单位违反本条例第十五条规定，有下列情形之一的，由城市管理部门责令限期改正；逾期未改正的，处三万元以上十万元以下罚款：
（一）未按照规定配置生活垃圾处理设施、设备的；
（二）未按照国家有关规定和技术标准处理生活垃圾的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a08a31fe705a7c := inBand 3000000 10000000
theorem rule_ff8081819ff541ea01a08a31fe705a7c (fen : Nat) :
    fine_ff8081819ff541ea01a08a31fe705a7c fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08a31fe705a7c 2999999, fine_ff8081819ff541ea01a08a31fe705a7c 3000000, fine_ff8081819ff541ea01a08a31fe705a7c 10000000, fine_ff8081819ff541ea01a08a31fe705a7c 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
