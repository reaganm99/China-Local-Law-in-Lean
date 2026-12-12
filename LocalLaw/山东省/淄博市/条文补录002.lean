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

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第十七条　电梯使用管理单位按照下列规定确定：
（一）新安装电梯未移交所有权人的，项目建设单位为使用管理单位;
（二）委托物业服务人或者其他单位管理的，受委托单位为使用管理单位;
（三）业主自行管理的，电梯所有权人为使用管理单位。电梯属于共有的，共有人应当协商确定责任人代为履行使用管理单位义务，无法确定的，由所在地镇人民政府、街道办事处协调确定。电梯未确定责任人的，不得使用;
（四）出租、出借场所配有电梯的，应当约定电梯使用管理单位;没有约定的，出租方、出借方为使用管理单位;
（五）既有住宅加装电梯的，应当在投入使用前落实使用管理单位。
使用管理单位变更的，电梯所有权人或者业主委员会应当保证安全管理工作的连续性。新的使用管理单位应当自变更之日起五个工作日内向特种设备安全监督管理部门办理变更登记。
工作日数余量 · 「自变更之日起五个工作日内」
-/
def check_67190466cbb5_17 := remaining .workday 5
theorem rule_67190466cbb5_17 (used : Nat) :
    (∃ r : Int, check_67190466cbb5_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_67190466cbb5_17 .workday 4, check_67190466cbb5_17 .workday 5, check_67190466cbb5_17 .workday 6, check_67190466cbb5_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第十八条　电梯使用管理单位应当对电梯使用安全负责，履行下列义务：
（一）按照相关法律、法规、规章和安全技术规范，建立使用安全和责任制度、制定操作规程;
（二）按照有关规定配备安全管理人员，并对其进行必要的安全教育和技能培训;
（三）电梯投入使用前，向特种设备安全监督管理部门办理使用登记;电梯改造的，在改造后三十日内办理变更登记;
（四）将使用标志、警示标志、安全注意事项固定在电梯轿厢内、自动扶梯或者自动人行道出入口显著位置;
（五）保持电梯应急照明和紧急报警装置正常运行，落实值班人员负责电梯运行期间的应急响应;
（六）按照有关规定定期对电梯自行检查，如实记录检查情况;
（七）劝阻不安全、不文明乘用电梯行为;
（八）按照规定使用和管理电梯钥匙;
（九）电梯停用前，应当对轿厢进行检查，防止轿厢内滞留乘客;
（十）运载物品可能造成电梯故障或者损坏的，应当采取有效安全防护措施或者安排人员进行现场管理;
（十一）电梯出现故障或者发生异常情况的，应当立即停止使用，并在出入口显著位置设置停用标志和采取安全防护措施;
（十二）委托具有相应资质的单位按照规定时限对电梯进行维护保养并对维护保养过程进行监督;
（十三）及时消除事故隐患并作出记录;
（十四）电梯停止运行，应当及时公告停止运行原因和恢复运行时间。
日数余量 · 「三十日内」
-/
def check_67190466cbb5_18 := remaining .day 30
theorem rule_67190466cbb5_18 (used : Nat) :
    (∃ r : Int, check_67190466cbb5_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_67190466cbb5_18 .day 29, check_67190466cbb5_18 .day 30, check_67190466cbb5_18 .day 31, check_67190466cbb5_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第二十九条　更换电梯维护保养单位的，电梯使用管理单位应当自更换之日起五个工作日内，持电梯检验合格报告和更换后的维护保养单位资质证书复印件、维护保养合同原件到原电梯检验机构申请变更特种设备使用标志。检验机构应当自收到申请材料之日起两个工作日内出具新的使用标志，并及时向办理使用登记的特种设备安全监督管理部门报送更换后的电梯维护保养单位信息。
工作日数余量 · 「自更换之日起五个工作日内」
-/
def check_67190466cbb5_29 := remaining .workday 5
theorem rule_67190466cbb5_29 (used : Nat) :
    (∃ r : Int, check_67190466cbb5_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_67190466cbb5_29 .workday 4, check_67190466cbb5_29 .workday 5, check_67190466cbb5_29 .workday 6, check_67190466cbb5_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第四十一条　接到维护保养单位关于电梯存在严重事故隐患的报告后，特种设备安全监督管理部门应当及时到达现场，并视情况发出停止使用电梯的安全监察指令、责令使用管理单位采取必要措施予以处理或者作出需要进一步技术鉴定的决定。
接到检验机构关于电梯未进行监督检验即交付使用、使用未定期检验或者检验不合格电梯的报告后，特种设备安全监督管理部门应当在五个工作日内对检验意见通知书落实情况进行检查。
工作日数余量 · 「五个工作日内」
-/
def check_67190466cbb5_41 := remaining .workday 5
theorem rule_67190466cbb5_41 (used : Nat) :
    (∃ r : Int, check_67190466cbb5_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_67190466cbb5_41 .workday 4, check_67190466cbb5_41 .workday 5, check_67190466cbb5_41 .workday 6, check_67190466cbb5_41 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第四十九条　违反本条例第八条第二款规定，施工图审查机构对电梯设置、选型不符合有关规定和国家强制性标准仍出具施工图设计文件审查合格书的，由住房城乡建设部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_67190466cbb5_49 := inBand 1000000 3000000
theorem rule_67190466cbb5_49 (fen : Nat) :
    check_67190466cbb5_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_67190466cbb5_49 999999, check_67190466cbb5_49 1000000, check_67190466cbb5_49 3000000, check_67190466cbb5_49 3000001) =
    (false, true, true, false) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第五十条　违反本条例第十二条第一款、第三十条第五项规定，施工记录、自检记录、维护保养记录造假或者严重失实的，由特种设备安全监督管理部门责令限期改正，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_67190466cbb5_50 := inBand 5000000 20000000
theorem rule_67190466cbb5_50 (fen : Nat) :
    check_67190466cbb5_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_67190466cbb5_50 4999999, check_67190466cbb5_50 5000000, check_67190466cbb5_50 20000000, check_67190466cbb5_50 20000001) =
    (false, true, true, false) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第五十一条　违反本条例第十四条规定，电梯改造、修理或者维护保养单位使用不符合安全技术规范和标准的主要零部件或者安全保护装置的，由特种设备安全监督管理部门责令改正，处三万元以上十万元以下罚款;有违法所得的，没收违法所得。
使用管理单位指使电梯改造、修理或者维护保养单位使用不符合安全技术规范和标准的主要零部件或者安全保护装置的，依照前款规定处罚。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_67190466cbb5_51 := inBand 3000000 10000000
theorem rule_67190466cbb5_51 (fen : Nat) :
    check_67190466cbb5_51 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_67190466cbb5_51 2999999, check_67190466cbb5_51 3000000, check_67190466cbb5_51 10000000, check_67190466cbb5_51 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第五十二条　违反本条例第十五条规定，在电梯控制系统中设置限制电梯运行技术障碍的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_67190466cbb5_52 := inBand 1000000 5000000
theorem rule_67190466cbb5_52 (fen : Nat) :
    check_67190466cbb5_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_67190466cbb5_52 999999, check_67190466cbb5_52 1000000, check_67190466cbb5_52 5000000, check_67190466cbb5_52 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第五十三条　违反本条例第十八条第十二项规定，电梯使用管理单位未委托维护保养单位或者委托不具备相应资质的单位对电梯进行维护保养的，由特种设备安全监督管理部门责令限期改正;逾期不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_67190466cbb5_53 := inBand 1000000 10000000
theorem rule_67190466cbb5_53 (fen : Nat) :
    check_67190466cbb5_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_67190466cbb5_53 999999, check_67190466cbb5_53 1000000, check_67190466cbb5_53 10000000, check_67190466cbb5_53 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第五十四条　违反本条例规定，电梯使用管理单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正;逾期不改正的，责令停止使用电梯，处一万元以上五万元以下罚款：
（一）未按照规定建立电梯使用安全管理制度、制定操作规程的;
（二）未按照规定使用和管理电梯钥匙的;
（三）未按照规定移交电梯安全技术档案的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_67190466cbb5_54 := inBand 1000000 5000000
theorem rule_67190466cbb5_54 (fen : Nat) :
    check_67190466cbb5_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_67190466cbb5_54 999999, check_67190466cbb5_54 1000000, check_67190466cbb5_54 5000000, check_67190466cbb5_54 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第五十五条　违反本条例第三十七条规定，电梯安全评估机构出具虚假安全评估报告或者安全评估报告严重失实的，由特种设备安全监督管理部门责令改正，处五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_67190466cbb5_55 := inBand 5000000 20000000
theorem rule_67190466cbb5_55 (fen : Nat) :
    check_67190466cbb5_55 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_67190466cbb5_55 4999999, check_67190466cbb5_55 5000000, check_67190466cbb5_55 20000000, check_67190466cbb5_55 20000001) =
    (false, true, true, false) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第五十六条　违反本条例规定，使用管理单位或者维护保养单位有下列情形之一影响应急处置或者救援的，由特种设备安全监督管理部门处五千元以上一万元以下罚款：
（一）未落实值班人员或者值班人员接到报警不履行职责的;
（二）紧急报警装置不能正常运行的;
（三）维护保养人员未按照规定时间赶到现场的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_67190466cbb5_56 := inBand 500000 1000000
theorem rule_67190466cbb5_56 (fen : Nat) :
    check_67190466cbb5_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_67190466cbb5_56 499999, check_67190466cbb5_56 500000, check_67190466cbb5_56 1000000, check_67190466cbb5_56 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文
第二十一条　违反本规定第八条、第九条规定，在禁止燃放烟花爆竹的区域、场所燃放烟花爆竹，以及不按照限制燃放烟花爆竹的时间、地点和种类燃放烟花爆竹的，由公安机关责令停止燃放，并处一百元以上五百元以下的罚款；违反第十条规定，在禁止燃放的时间内燃放烟花爆竹的，由公安机关责令停止燃放，并处五百元罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_61b347cb2aa0_21 := inBand 10000 50000
theorem rule_61b347cb2aa0_21 (fen : Nat) :
    check_61b347cb2aa0_21 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_61b347cb2aa0_21 9999, check_61b347cb2aa0_21 10000, check_61b347cb2aa0_21 50000, check_61b347cb2aa0_21 50001) =
    (false, true, true, false) := by decide

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文
第二十六条　本规定自2021年5月1日起施行。
施行日 · 「本规定自2021年5月1日起施行。」
-/
def check_61b347cb2aa0_26 := reached 20210501
theorem rule_61b347cb2aa0_26 (d : Nat) (h : check_61b347cb2aa0_26 d) (later : Nat) (le : d ≤ later) :
    check_61b347cb2aa0_26 later := reached_later h le
example : ¬ check_61b347cb2aa0_26 20210430 ∧ check_61b347cb2aa0_26 20210501 := by
  unfold check_61b347cb2aa0_26 reached
  decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文
第十四条　发展改革部门或者有关部门对固定资产投资项目进行节能审查时，有下列情形之一的，不得审查通过：
（一）使用国家、省明令淘汰的用能设备、生产工艺的；
（二）用能设备不符合强制性能源效率标准的；
（三）单位产品能耗不符合限额标准的；
（四）超出区县能源消费总量控制指标的；
（五）不符合国家、省规定的其他节能要求的。
任一情形 · 「发展改革部门或者有关部门对固定资产投资项目进行节能审查时，有下列情形之一的，不得审查通过：」
-/
def check_95c5e029e881_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_95c5e029e881_14 (x1 x2 x3 x4 x5 : Bool) :
    check_95c5e029e881_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_95c5e029e881_14, and_assoc]
example : (check_95c5e029e881_14 false false false false false, check_95c5e029e881_14 false false false false true, check_95c5e029e881_14 true false false false false) =
    (false, true, true) := by decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文
第三十三条　发展改革部门应当对重点用能单位报送的年度能源利用状况报告和能源月度信息进行审查。发现重点用能单位有下列情形之一的，应当责令其实施能源审计，并根据能源审计情况提出书面整改要求，限期整改：
（一）未如实报送能源利用状况报告的；
（二）未完成年度节能目标的；
（三）能源计量数据、统计数据有明显错误的；
（四）节能管理制度不健全、节能措施不落实、能源利用效率低于标准的。
任一情形 · 「发现重点用能单位有下列情形之一的，应当责令其实施能源审计，并根据能源审计情况提出书面整改要求，限期整改：」
-/
def check_95c5e029e881_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_95c5e029e881_33 (x1 x2 x3 x4 : Bool) :
    check_95c5e029e881_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_95c5e029e881_33, and_assoc]
example : (check_95c5e029e881_33 false false false false, check_95c5e029e881_33 false false false true, check_95c5e029e881_33 true false false false) =
    (false, true, true) := by decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文
第四十四条　违反本条例规定，从事节能咨询、设计、评估、检测、认证、能源审计等服务的机构提供虚假信息的，由发展改革部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_95c5e029e881_44 := inBand 5000000 10000000
theorem rule_95c5e029e881_44 (fen : Nat) :
    check_95c5e029e881_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_95c5e029e881_44 4999999, check_95c5e029e881_44 5000000, check_95c5e029e881_44 10000000, check_95c5e029e881_44 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文
第四十六条　违反本条例规定，重点用能单位未按照规定报送年度能源利用状况报告或者报告内容不实的，由发展改革部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_95c5e029e881_46 := inBand 1000000 5000000
theorem rule_95c5e029e881_46 (fen : Nat) :
    check_95c5e029e881_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_95c5e029e881_46 999999, check_95c5e029e881_46 1000000, check_95c5e029e881_46 5000000, check_95c5e029e881_46 5000001) =
    (false, true, true, false) := by decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文
第四十七条　违反本条例规定，重点用能单位未按照规定报送能源月度信息或者信息内容明显不实的，由发展改革部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_95c5e029e881_47 := inBand 500000 1000000
theorem rule_95c5e029e881_47 (fen : Nat) :
    check_95c5e029e881_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_95c5e029e881_47 499999, check_95c5e029e881_47 500000, check_95c5e029e881_47 1000000, check_95c5e029e881_47 1000001) =
    (false, true, true, false) := by decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文
第四十八条　违反本条例规定，重点用能单位的节能管理制度不健全、节能措施不落实、能源利用效率低，无正当理由拒不落实整改要求，或者整改未达到要求的，由发展改革部门处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_95c5e029e881_48 := inBand 10000000 30000000
theorem rule_95c5e029e881_48 (fen : Nat) :
    check_95c5e029e881_48 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_95c5e029e881_48 9999999, check_95c5e029e881_48 10000000, check_95c5e029e881_48 30000000, check_95c5e029e881_48 30000001) =
    (false, true, true, false) := by decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文
第四十九条　违反本条例规定，重点用能单位未设立能源管理岗位，聘任能源管理负责人，并报发展改革部门备案的，由发展改革部门责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_95c5e029e881_49 := inBand 1000000 3000000
theorem rule_95c5e029e881_49 (fen : Nat) :
    check_95c5e029e881_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_95c5e029e881_49 999999, check_95c5e029e881_49 1000000, check_95c5e029e881_49 3000000, check_95c5e029e881_49 3000001) =
    (false, true, true, false) := by decide

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文
第五十条　违反本条例规定，有下列行为之一的，由有关部门依照相关法律、法规的规定进行处罚：
（一）生产、进口、销售国家、省明令淘汰或者不符合强制性能源效率标准的用能产品、设备的；
（二）用能单位未按照规定配备、使用能源计量器具的；
（三）建设单位、设计单位、施工单位或者监理单位违反建筑节能标准的；
（四）公共机构未优先采购列入节能产品、设备政府采购名录中的产品、设备，或者采购国家、省明令淘汰的用能产品、设备的。
任一情形 · 「违反本条例规定，有下列行为之一的，由有关部门依照相关法律、法规的规定进行处罚：」
-/
def check_95c5e029e881_50 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_95c5e029e881_50 (x1 x2 x3 x4 : Bool) :
    check_95c5e029e881_50 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_95c5e029e881_50, and_assoc]
example : (check_95c5e029e881_50 false false false false, check_95c5e029e881_50 false false false true, check_95c5e029e881_50 true false false false) =
    (false, true, true) := by decide

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文
第十条　在本条例第八条第七项规定的水库保护范围内禁止下列行为：
（一）新建、改建、扩建直接向河道排放或者间接向河道超标排放污染物的建设项目；
（二）新建、改建、扩建对水体及环境有严重污染的建设项目；
（三）向河道排放、倾倒城镇垃圾、工业废渣、废水及其他废弃物；
（四）设置有毒有害化学物品仓库；
（五）破坏护岸林、水源涵养植被；
（六）移动或者破坏界桩、界碑、防护设施。
禁止行为 · 「在本条例第八条第七项规定的水库保护范围内禁止下列行为：」
-/
def check_8036a5a74981_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8036a5a74981_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8036a5a74981_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8036a5a74981_10, and_assoc]
example : (check_8036a5a74981_10 false false false false false false, check_8036a5a74981_10 false false false false false true, check_8036a5a74981_10 true false false false false false) =
    (false, true, true) := by decide

/- 《淄博市萌山水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0236c838b763d
原文
第二十四条　违反本条例规定，在水库管理范围内有下列行为的，由相关部门按照下列规定予以处罚：
（一）从事网箱养殖的，由生态环境部门责令停止违法行为，处二万元以上十万元以下的罚款；
（二）擅自设置餐饮、经营摊点的，由水行政管理部门责令改正；拒不改正的，处五百元以上二千元以下的罚款；
（三）违反管理规定系固浮动设施或者使用橡皮艇、皮划艇、摩托艇、桨板等进行水上休闲娱乐活动的，由水行政管理部门责令停止违法行为，处一千元以上五千元以下的罚款；
（四）违反管理规定进行水上训练、比赛等活动的，由水行政管理部门责令停止违法行为，处一千元以上五千元以下的罚款；
（五）违反管理规定垂钓的，由水行政管理部门责令停止违法行为，可以处五百元以下的罚款；违反管理规定游泳的，由水行政管理部门责令停止违法行为，可以处三百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_8036a5a74981_24 := inBand 2000000 10000000
theorem rule_8036a5a74981_24 (fen : Nat) :
    check_8036a5a74981_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8036a5a74981_24 1999999, check_8036a5a74981_24 2000000, check_8036a5a74981_24 10000000, check_8036a5a74981_24 10000001) =
    (false, true, true, false) := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文
第四十四条　 **违反本条例规定，"120"急救医院有下列情形之一的，由卫生健康主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款；造成严重后果的，处三万元以上十万元以下罚款：
（一）拒绝市医疗急救指挥机构管理、指挥、调度的；
（二）未做好院前医疗急救信息登记、汇总、统计、保管和报告工作的；
（三）未建立专业化院前医疗急救队伍，实行二十四小时值班制度的；
（四）聘用不符合规定条件的人员从事院前医疗急救工作的；
（五）未经统一调度，擅自使用"120"急救车辆的；
（六）未在规定时间内派出"120"急救车辆的；
（七）未按照规定转运患者的；
（八）拒绝救治急危重症患者的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_a3808cc90842_44 := inBand 500000 3000000
theorem rule_a3808cc90842_44 (fen : Nat) :
    check_a3808cc90842_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_a3808cc90842_44 499999, check_a3808cc90842_44 500000, check_a3808cc90842_44 3000000, check_a3808cc90842_44 3000001) =
    (false, true, true, false) := by decide

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文
第二十七条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_d51f1da6bd51_27 := reached 20250901
theorem rule_d51f1da6bd51_27 (d : Nat) (h : check_d51f1da6bd51_27 d) (later : Nat) (le : d ≤ later) :
    check_d51f1da6bd51_27 later := reached_later h le
example : ¬ check_d51f1da6bd51_27 20250831 ∧ check_d51f1da6bd51_27 20250901 := by
  unfold check_d51f1da6bd51_27 reached
  decide

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文
第二十条　本办法自2023年4月1日起施行。
施行日 · 「本办法自2023年4月1日起施行。」
-/
def check_1dbdd09f77f2_20 := reached 20230401
theorem rule_1dbdd09f77f2_20 (d : Nat) (h : check_1dbdd09f77f2_20 d) (later : Nat) (le : d ≤ later) :
    check_1dbdd09f77f2_20 later := reached_later h le
example : ¬ check_1dbdd09f77f2_20 20230331 ∧ check_1dbdd09f77f2_20 20230401 := by
  unfold check_1dbdd09f77f2_20 reached
  decide

end LocalLaw.Supplement
