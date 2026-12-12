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

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文
第九条　义工应当具备下列条件：
（一）自愿从事义工服务；
（二）具有相应的民事行为能力；
（三）符合义工服务活动要求的身体条件；
（四）具有相应的服务能力；
（五）团体义工的条件由市义工联的章程规定。
全部条件 · 「义工应当具备下列条件：」
-/
def check_859ead5dff3e_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_859ead5dff3e_9 (x1 x2 x3 x4 x5 : Bool) :
    check_859ead5dff3e_9 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_859ead5dff3e_9, and_assoc]
example : (check_859ead5dff3e_9 true true true true true, check_859ead5dff3e_9 true true true true false, check_859ead5dff3e_9 false true true true true) =
    (true, false, false) := by decide

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文
第十条　代表要求撤回本人提出的建议、批评和意见，应当自提出之日起七日内以书面形式向选联任工委提出。
联名提出建议、批评和意见的代表对撤回意见不一致的，不予撤回。
建议、批评和意见一经撤回，其办理工作即行终止。
日数余量 · 「自提出之日起七日内」
-/
def check_abd9cb42a643_10 := remaining .day 7
theorem rule_abd9cb42a643_10 (used : Nat) :
    (∃ r : Int, check_abd9cb42a643_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_abd9cb42a643_10 .day 6, check_abd9cb42a643_10 .day 7, check_abd9cb42a643_10 .day 8, check_abd9cb42a643_10 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文
第二十二条　提出建议、批评和意见的代表应当自收到承办单位答复之日起十五日内填写办理情况征求意见表，分别寄送选联任工委和承办单位。领衔代表在反馈意见时应当就答复情况征求其他联名代表的意见并统一反馈。
代表对办理工作不满意，应当说明理由，并提出具体的意见和要求。
日数余量 · 「自收到承办单位答复之日起十五日内」
-/
def check_abd9cb42a643_22 := remaining .day 15
theorem rule_abd9cb42a643_22 (used : Nat) :
    (∃ r : Int, check_abd9cb42a643_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_abd9cb42a643_22 .day 14, check_abd9cb42a643_22 .day 15, check_abd9cb42a643_22 .day 16, check_abd9cb42a643_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文
第二十九条　重点建议、批评和意见应当具备下列条件：
（一）代表反映比较强烈；
（二）问题比较突出；
（三）代表意见比较统一；
（四）在一定时间内可以解决或者取得明显的阶段性成果。
全部条件 · 「重点建议、批评和意见应当具备下列条件：」
-/
def check_abd9cb42a643_29 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_abd9cb42a643_29 (x1 x2 x3 x4 : Bool) :
    check_abd9cb42a643_29 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_abd9cb42a643_29, and_assoc]
example : (check_abd9cb42a643_29 true true true true, check_abd9cb42a643_29 true true true false, check_abd9cb42a643_29 false true true true) =
    (true, false, false) := by decide

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文
第六条　常委会、专门委员会和工作委员会在立法或者其他工作中，有下列情形之一的，可以举行听证会：
（一）涉及社会普遍关注的热点、难点问题的；
（二）涉及对特定组织和个人的权利和义务或者对公共利益有影响的；
（三）常委会、专门委员会和工作委员会组成人员之间出现较大意见分歧的；
（四）需要广泛听取意见、搜集信息的；
（五）其他需要举行听证会的。
任一情形 · 「常委会、专门委员会和工作委员会在立法或者其他工作中，有下列情形之一的，可以举行听证会：」
-/
def check_4c4d338f2d56_6 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4c4d338f2d56_6 (x1 x2 x3 x4 x5 : Bool) :
    check_4c4d338f2d56_6 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4c4d338f2d56_6, and_assoc]
example : (check_4c4d338f2d56_6 false false false false false, check_4c4d338f2d56_6 false false false false true, check_4c4d338f2d56_6 true false false false false) =
    (false, true, true) := by decide

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文
第三十条　有下列情形之一的，可以延期举行听证会：
（一）主要的陈述人没有出席听证会的；
（二）需要增加新的陈述人或者调查、补充新的证据材料的；
（三）陈述人临时提出回避申请被接受的；
（四）其他需要延期的情况。
任一情形 · 「有下列情形之一的，可以延期举行听证会：」
-/
def check_4c4d338f2d56_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4c4d338f2d56_30 (x1 x2 x3 x4 : Bool) :
    check_4c4d338f2d56_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4c4d338f2d56_30, and_assoc]
example : (check_4c4d338f2d56_30 false false false false, check_4c4d338f2d56_30 false false false true, check_4c4d338f2d56_30 true false false false) =
    (false, true, true) := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文
第四十二条　购买保障性住房的家庭或者单身居民在取得完全产权前有下列情形之一的，其所购保障性住房由市主管部门按照在原销售价格基础上综合考虑住房折旧和物价水平等因素后确定的价格予以收回：
（一）已另行购买拥有住房的；
（二）全部家庭成员户籍均迁出本市的；
（三）因银行实现抵押权而处置保障性住房的；
（四）需要转让所购保障性住房的。
任一情形 · 「购买保障性住房的家庭或者单身居民在取得完全产权前有下列情形之一的，其所购保障性住房由市主管部门按照在原销售价格基础上综合考虑住房折旧和物价水平等因素后确定的价格予以收回：」
-/
def check_7257f4aa1490_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7257f4aa1490_42 (x1 x2 x3 x4 : Bool) :
    check_7257f4aa1490_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7257f4aa1490_42, and_assoc]
example : (check_7257f4aa1490_42 false false false false, check_7257f4aa1490_42 false false false true, check_7257f4aa1490_42 true false false false) =
    (false, true, true) := by decide

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文
第四十六条　保障性住房被主管部门收回或者按照在原销售价格基础上综合考虑住房折旧和物价水平等因素后确定的价格有偿收回的，原租赁或者购买保障性住房的家庭或者单身居民应当自收到解除合同或者终止合同通知之日起三十日内搬迁，并办理相关手续。
有正当理由无法按期搬迁的，可以向主管部门申请临时延长居住期限，临时延长的期限不得超过六十日。在延长的限期内应当按照相关部门发布的同期同区域同类型普通商品住房的市场租赁指导价缴纳相应的租金。
无正当理由逾期不搬迁的，主管部门应当责令其搬迁，并按照相关部门发布的同期同区域同类型普通商品住房的市场租赁指导价收取逾期的租金；拒不执行的，主管部门可以依法申请人民法院强制搬迁。
日数余量 · 「自收到解除合同或者终止合同通知之日起三十日内」
-/
def check_7257f4aa1490_46 := remaining .day 30
theorem rule_7257f4aa1490_46 (used : Nat) :
    (∃ r : Int, check_7257f4aa1490_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7257f4aa1490_46 .day 29, check_7257f4aa1490_46 .day 30, check_7257f4aa1490_46 .day 31, check_7257f4aa1490_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文
第十六条　申请《深圳市经营性停车场许可证》的，应当提供下列材料：
（一）有效的土地使用权证明；
（二）停车场建设工程竣工验收合格证明；
（三）符合规定要求的停车场设施清单和与停车场相关的图则；
（四）相应的停车场管理制度和专业巡查人员名单；
（五）法律、法规规定的其他材料。
市公安交管部门应当自受理申请之日起七个工作日内，作出是否许可的书面决定。
工作日数余量 · 「自受理申请之日起七个工作日内」
-/
def check_e77d893e5646_16 := remaining .workday 7
theorem rule_e77d893e5646_16 (used : Nat) :
    (∃ r : Int, check_e77d893e5646_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_e77d893e5646_16 .workday 6, check_e77d893e5646_16 .workday 7, check_e77d893e5646_16 .workday 8, check_e77d893e5646_16 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文
第四十六条　违反本条例第十五条规定，未取得《深圳市经营性停车场许可证》而擅自提供机动车有偿停放服务的，市公安交管部门应当责令其停止有偿停放服务、限期申请许可证，没收违法所得；逾期不改正的，可以对停车场管理单位或者住宅区停车场管理单位处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e77d893e5646_46 := inBand 500000 2000000
theorem rule_e77d893e5646_46 (fen : Nat) :
    check_e77d893e5646_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e77d893e5646_46 499999, check_e77d893e5646_46 500000, check_e77d893e5646_46 2000000, check_e77d893e5646_46 2000001) =
    (false, true, true, false) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文
第四十八条　有下列情形之一的，市公安交管部门应当责令改正，并视其情节轻重，对停车场管理单位或者相关责任人处二千元以上一万元以下罚款；情节严重的，可以吊销其《深圳市经营性停车场许可证》：
（一）违反本条例第十七条规定，未按照规定配置停车场设施或者已配置设施不完善的；
（二）违反本条例第二十五条、第三十九条规定，非专用停车场明知其装载化学危险品而允许其进入停车场或者未及时向市公安交管部门报告的；
（三）违反本条例第三十七条规定，未按照规定划定停车位的；
（四）其他未履行本条例规定职责行为的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e77d893e5646_48 := inBand 200000 1000000
theorem rule_e77d893e5646_48 (fen : Nat) :
    check_e77d893e5646_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e77d893e5646_48 199999, check_e77d893e5646_48 200000, check_e77d893e5646_48 1000000, check_e77d893e5646_48 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文
第五十条　违反本条例第二十五条和第三十九条规定，机动车驾驶人驾驶装载危险品的机动车辆进入非专用停车场的，停车场管理单位应当责令其立即驶离；拒不驶离的，可以报请市公安交管部门将其车辆拖离停放地，并对其处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_e77d893e5646_50 := inBand 50000 100000
theorem rule_e77d893e5646_50 (fen : Nat) :
    check_e77d893e5646_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_e77d893e5646_50 49999, check_e77d893e5646_50 50000, check_e77d893e5646_50 100000, check_e77d893e5646_50 100001) =
    (false, true, true, false) := by decide

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文
第五十一条　违反本条例第三十二条规定，擅自占用市政道路设置停车位的，市公安交管部门应当责令限期改正，没收违法所得；逾期不改正的，可以处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e77d893e5646_51 := inBand 1000000 3000000
theorem rule_e77d893e5646_51 (fen : Nat) :
    check_e77d893e5646_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e77d893e5646_51 999999, check_e77d893e5646_51 1000000, check_e77d893e5646_51 3000000, check_e77d893e5646_51 3000001) =
    (false, true, true, false) := by decide

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文
第十三条　申请特许经营权应当具备下列条件：
（一）依法成立的企业法人；
（二）有相应的从业经历和良好的企业声誉；
（三）有切实可行的经营方案；
（四）具备招标、拍卖、招募文件规定的相关条件；
（五）法律、法规、规章规定的其他条件。
全部条件 · 「申请特许经营权应当具备下列条件：」
-/
def check_0549520b35d8_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_0549520b35d8_13 (x1 x2 x3 x4 x5 : Bool) :
    check_0549520b35d8_13 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_0549520b35d8_13, and_assoc]
example : (check_0549520b35d8_13 true true true true true, check_0549520b35d8_13 true true true true false, check_0549520b35d8_13 false true true true true) =
    (true, false, false) := by decide

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文
第五十五条　经营者有下列情形之一的，市政府应当责令其限期改正，逾期未改正的，撤销其特许经营权：
（一）未经市政府同意，以转让、出租、质押等方式处分特许经营权的；
（二）因转让股权而出现不符合特许经营协议约定的授权资格条件的；
（三）达不到公用事业产品、服务的标准和要求，严重影响公众利益的；
（四）因经营管理不善，造成重大安全责任事故的；
（五）因经营管理不善，财务状况严重恶化，危及公众利益的；
（六）不按城市规划建设、改造和维护公用设施的；
（七）擅自停业、歇业的；
（八）不履行法律、法规和授权书规定义务以及特许经营协议约定义务的；
（九）法律、法规规定的其他情形。
任一情形 · 「经营者有下列情形之一的，市政府应当责令其限期改正，逾期未改正的，撤销其特许经营权：」
-/
def check_0549520b35d8_55 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_0549520b35d8_55 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_0549520b35d8_55 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_0549520b35d8_55, and_assoc]
example : (check_0549520b35d8_55 false false false false false false false false false, check_0549520b35d8_55 false false false false false false false false true, check_0549520b35d8_55 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文
第十三条　养犬人的姓名、地址、联系方式变更的，应当自变更之日起三十日内，持养犬登记证到住所所在地的区主管部门办理变更登记。
日数余量 · 「自变更之日起三十日内」
-/
def check_34e6d804f432_13 := remaining .day 30
theorem rule_34e6d804f432_13 (used : Nat) :
    (∃ r : Int, check_34e6d804f432_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_34e6d804f432_13 .day 29, check_34e6d804f432_13 .day 30, check_34e6d804f432_13 .day 31, check_34e6d804f432_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文
第十四条　将登记犬只出售或者赠与他人的，原养犬人、购犬人或者受赠人应当在三十日内到区主管部门办理过户登记。
日数余量 · 「三十日内」
-/
def check_34e6d804f432_14 := remaining .day 30
theorem rule_34e6d804f432_14 (used : Nat) :
    (∃ r : Int, check_34e6d804f432_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_34e6d804f432_14 .day 29, check_34e6d804f432_14 .day 30, check_34e6d804f432_14 .day 31, check_34e6d804f432_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文
第十六条　犬只死亡或者丢失的，养犬人应当自犬只死亡或者丢失之日起三十日内到原登记机构办理注销登记。
养犬人放弃所饲养犬只且无法自行安置的，应当将犬只送交犬只收容场所，并到原登记机构办理注销登记。
日数余量 · 「自犬只死亡或者丢失之日起三十日内」
-/
def check_34e6d804f432_16 := remaining .day 30
theorem rule_34e6d804f432_16 (used : Nat) :
    (∃ r : Int, check_34e6d804f432_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_34e6d804f432_16 .day 29, check_34e6d804f432_16 .day 30, check_34e6d804f432_16 .day 31, check_34e6d804f432_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文
第三十七条　违反本条例第十九条、二十条规定，有下列情形之一的，依照有关法律、法规的规定予以处罚：
（一）发现犬只患有、疑似患有狂犬病或者其他严重人畜共患传染性疫病，未立即向畜牧兽医行政管理部门报告的；
（二）从事犬只经营活动，不符合国家规定的动物防疫条件的；
（三）参加展览、演出和比赛的犬只，未按规定取得畜牧兽医行政管理部门出具的检疫证明的。
任一情形 · 「违反本条例第十九条、二十条规定，有下列情形之一的，依照有关法律、法规的规定予以处罚：」
-/
def check_34e6d804f432_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_34e6d804f432_37 (x1 x2 x3 : Bool) :
    check_34e6d804f432_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_34e6d804f432_37, and_assoc]
example : (check_34e6d804f432_37 false false false, check_34e6d804f432_37 false false true, check_34e6d804f432_37 true false false) =
    (false, true, true) := by decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文
第四十条　违反本条例第二十六条规定，未对犬只实行拴养或者圈养的，由区主管部门责令改正，并处以五千元以上一万元以下罚款；携带烈性犬出户未按规定采取约束措施的，由区主管部门责令改正，并处以一千元以上五千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_34e6d804f432_40 := inBand 500000 1000000
theorem rule_34e6d804f432_40 (fen : Nat) :
    check_34e6d804f432_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_34e6d804f432_40 499999, check_34e6d804f432_40 500000, check_34e6d804f432_40 1000000, check_34e6d804f432_40 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文
第四十二条　违反本条例第二十九条规定，举办犬只展览活动未向活动所在地的区主管部门备案的，由区主管部门对组织者处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_34e6d804f432_42 := inBand 200000 500000
theorem rule_34e6d804f432_42 (fen : Nat) :
    check_34e6d804f432_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_34e6d804f432_42 199999, check_34e6d804f432_42 200000, check_34e6d804f432_42 500000, check_34e6d804f432_42 500001) =
    (false, true, true, false) := by decide

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文
第四十三条　违反本条例第三十条规定，在住宅区、写字楼设立犬只养殖、销售场所的，由区主管部门予以取缔，并处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_34e6d804f432_43 := inBand 500000 1000000
theorem rule_34e6d804f432_43 (fen : Nat) :
    check_34e6d804f432_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_34e6d804f432_43 499999, check_34e6d804f432_43 500000, check_34e6d804f432_43 1000000, check_34e6d804f432_43 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文
第三十九条　负责初审工作的市人民代表大会专门委员会、常务委员会工作机构应当在常务委员会会议第一次审议结束后三个工作日内，将初审意见报告以及其他与法规案有关的材料移送常务委员会法制工作机构。
工作日数余量 · 「三个工作日内」
-/
def check_eed50226ea34_39 := remaining .workday 3
theorem rule_eed50226ea34_39 (used : Nat) :
    (∃ r : Int, check_eed50226ea34_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_eed50226ea34_39 .workday 2, check_eed50226ea34_39 .workday 3, check_eed50226ea34_39 .workday 4, check_eed50226ea34_39 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文
第六十一条　市人民代表大会及其常务委员会制定的法规，有下列情形之一的，由常务委员会解释：
（一）法规的规定需要进一步明确具体含义的；
（二）法规制定后出现新的情况，需要明确适用法规依据的。
任一情形 · 「市人民代表大会及其常务委员会制定的法规，有下列情形之一的，由常务委员会解释：」
-/
def check_eed50226ea34_61 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_eed50226ea34_61 (x1 x2 : Bool) :
    check_eed50226ea34_61 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_eed50226ea34_61]
example : (check_eed50226ea34_61 false false, check_eed50226ea34_61 false true, check_eed50226ea34_61 true false) =
    (false, true, true) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文
第七十条　市人民代表大会及其常务委员会通过的法规和有关法规问题的决定以及法规解释由常务委员会发布公告予以公布。作出修改法规决定的，应当同时公布修改后的法规文本。
深圳市法规应当在广东省人民代表大会常务委员会批准之日起十个工作日内，或者根据批准所附修改意见进行修改并报告主任会议之日起五个工作日内发布公告予以公布；深圳经济特区法规应当在通过之日起五个工作日内发布公告予以公布。
公布法规和有关法规问题的决定以及法规解释，其文本以及草案的说明、审议结果报告等应当及时在常务委员会公报、深圳人大网和《深圳特区报》上刊载。常务委员会办事机构应当于公布之日在深圳人大网上刊载电子文本。
在常务委员会公报上刊登的法规文本为标准文本。
工作日数余量 · 「十个工作日内」
-/
def check_eed50226ea34_70 := remaining .workday 10
theorem rule_eed50226ea34_70 (used : Nat) :
    (∃ r : Int, check_eed50226ea34_70 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_eed50226ea34_70 .workday 9, check_eed50226ea34_70 .workday 10, check_eed50226ea34_70 .workday 11, check_eed50226ea34_70 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文
第七十二条　深圳经济特区法规应当在公布之日起三十日内报全国人民代表大会常务委员会、国务院和广东省人民代表大会常务委员会备案。
常务委员会对深圳经济特区法规作出解释的，应当按照前款规定报送备案。
深圳经济特区法规报送备案时，应当说明对法律、行政法规、广东省地方性法规作出变通的情况。
日数余量 · 「三十日内」
-/
def check_eed50226ea34_72 := remaining .day 30
theorem rule_eed50226ea34_72 (used : Nat) :
    (∃ r : Int, check_eed50226ea34_72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_eed50226ea34_72 .day 29, check_eed50226ea34_72 .day 30, check_eed50226ea34_72 .day 31, check_eed50226ea34_72 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文
第十八条　用人单位有下列情形之一的，应当按照下列标准支付员工加班工资：
（一）安排员工在正常工作时间以外工作的，按照不低于员工本人正常工作时间工资的百分之一百五十支付；
（二）安排员工在休息日工作，又不能安排补休的，按照不低于员工本人正常工作时间工资的百分之二百支付；
（三）安排员工在法定休假节日工作的，按照不低于员工本人正常工作时间工资的百分之三百支付。
任一情形 · 「用人单位有下列情形之一的，应当按照下列标准支付员工加班工资：」
-/
def check_6ddc9235b69d_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6ddc9235b69d_18 (x1 x2 x3 : Bool) :
    check_6ddc9235b69d_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6ddc9235b69d_18, and_assoc]
example : (check_6ddc9235b69d_18 false false false, check_6ddc9235b69d_18 false false true, check_6ddc9235b69d_18 true false false) =
    (false, true, true) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文
第二十七条　员工在正常工作时间内，有下列情形之一的，用人单位应当视为提供正常劳动并支付工资：
（一）依法行使选举权或者被选举权；
（二）当选代表或者委员出席区以上人民代表大会及其常务委员会、政府、党派、工会、共青团、妇联等组织召开的会议；
（三）作为人民陪审员参加审判活动或者作为证人参加诉讼、仲裁活动；
（四）《中华人民共和国工会法》规定的不脱产工会基层委员会委员参加工会活动；
（五）法律、法规规定的其他情形。
任一情形 · 「员工在正常工作时间内，有下列情形之一的，用人单位应当视为提供正常劳动并支付工资：」
-/
def check_6ddc9235b69d_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6ddc9235b69d_27 (x1 x2 x3 x4 x5 : Bool) :
    check_6ddc9235b69d_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6ddc9235b69d_27, and_assoc]
example : (check_6ddc9235b69d_27 false false false false false, check_6ddc9235b69d_27 false false false false true, check_6ddc9235b69d_27 true false false false false) =
    (false, true, true) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文
第四十五条　员工认为用人单位有下列情形之一，侵犯其合法工资报酬权益的，有权向人力资源主管部门投诉：
（一）支付的工资低于最低工资标准的；
（二）克扣或者无故拖欠员工工资的；
（三）法定代表人或者经营负责人转移财产或者逃避、隐匿，可能影响员工工资支付的；
（四）其他可能影响员工工资支付的。
任一情形 · 「员工认为用人单位有下列情形之一，侵犯其合法工资报酬权益的，有权向人力资源主管部门投诉：」
-/
def check_6ddc9235b69d_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6ddc9235b69d_45 (x1 x2 x3 x4 : Bool) :
    check_6ddc9235b69d_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6ddc9235b69d_45, and_assoc]
example : (check_6ddc9235b69d_45 false false false false, check_6ddc9235b69d_45 false false false true, check_6ddc9235b69d_45 true false false false) =
    (false, true, true) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文
第五十二条　用人单位有下列情形之一的，由人力资源主管部门给予警告，责令限期改正；逾期未改正的，可以处二万元以上五万元以下的罚款：
（一）未按照本条例规定制作或者保存工资支付表的；
（二）未按照本条例规定向员工提供工资清单的；
（三）以现金方式支付工资，未将工资支付表提供给员工签收的。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_6ddc9235b69d_52 := inBand 2000000 5000000
theorem rule_6ddc9235b69d_52 (fen : Nat) :
    check_6ddc9235b69d_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_6ddc9235b69d_52 1999999, check_6ddc9235b69d_52 2000000, check_6ddc9235b69d_52 5000000, check_6ddc9235b69d_52 5000001) =
    (false, true, true, false) := by decide

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文
第五十三条　用人单位有下列情形之一的，由人力资源主管部门责令限期改正；逾期未改正的，可以视情节轻重处三万元以上五万元以下的罚款：
（一）支付员工工资低于最低工资标准的；
（二）克扣或者无故拖欠员工工资的；
（三）以实物等非货币形式支付员工工资的。
有前款第一项、第二项规定情形的，人力资源主管部门还应当依法责令用人单位向员工加付赔偿金。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_6ddc9235b69d_53 := inBand 3000000 5000000
theorem rule_6ddc9235b69d_53 (fen : Nat) :
    check_6ddc9235b69d_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_6ddc9235b69d_53 2999999, check_6ddc9235b69d_53 3000000, check_6ddc9235b69d_53 5000000, check_6ddc9235b69d_53 5000001) =
    (false, true, true, false) := by decide

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文
第二十九条　学校可以配备校车或者由符合条件的校车服务提供者提供校车服务。
使用校车按照国家规定的条件取得许可。
教育部门应当自收到校车使用许可申请之日起三个工作日内，分别征求公安机关交通管理部门、交通运输行政管理部门的意见，公安机关交通管理部门、交通运输行政管理部门应当在三个工作日内回复意见。市教育部门应当自收到回复意见之日起五个工作日内作出批准或者不予批准的决定；决定批准的，由公安机关交通管理部门在三个工作日内发给校车标牌；不予批准的，应当书面说明理由。
禁止使用未取得校车标牌的车辆提供校车服务。校车标牌不得转让，不得挪用于其他车辆。
工作日数余量 · 「自收到校车使用许可申请之日起三个工作日内」
-/
def check_63f3a9233628_29 := remaining .workday 3
theorem rule_63f3a9233628_29 (used : Nat) :
    (∃ r : Int, check_63f3a9233628_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_63f3a9233628_29 .workday 2, check_63f3a9233628_29 .workday 3, check_63f3a9233628_29 .workday 4, check_63f3a9233628_29 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文
第三十四条　在公园、旅游景区、广场、公共道路、体育场馆、会场、展览馆等场所，举办下列单场次预计参加人数在一千人以上大型活动的，承办者应当按照国家有关规定向公安机关提出书面申请，经公安机关批准后方可举行，公安机关应当在七个工作日内作出决定：
（一）体育比赛、民间竞技等体育活动；
（二）演唱会、音乐会等文艺演出活动；
（三）产品展览、商品展销等活动；
（四）游园、灯会、庙会、花会、焰火晚会等民间传统活动；
（五）庆祝、庆典、人才招聘会等活动；
（六）名人签名等宣传活动；
（七）现场开奖的彩票发行活动；
（八）其他大型活动。
影剧院、音乐厅、公园、娱乐场所等在日常业务范围内举办的活动不适用前款规定。
工作日数余量 · 「七个工作日内」
-/
def check_622b7411ad0a_34 := remaining .workday 7
theorem rule_622b7411ad0a_34 (used : Nat) :
    (∃ r : Int, check_622b7411ad0a_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_622b7411ad0a_34 .workday 6, check_622b7411ad0a_34 .workday 7, check_622b7411ad0a_34 .workday 8, check_622b7411ad0a_34 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文
第五十三条　违反本条例第三十三条规定未履行安全管理职责的，由公安机关给予警告并责令限期改正；逾期未改正的，处三千元以上一万元以下罚款；情节严重的，责令停产停业整顿，并处一万元以上二万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_622b7411ad0a_53 := inBand 300000 1000000
theorem rule_622b7411ad0a_53 (fen : Nat) :
    check_622b7411ad0a_53 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_622b7411ad0a_53 299999, check_622b7411ad0a_53 300000, check_622b7411ad0a_53 1000000, check_622b7411ad0a_53 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文
第五十四条　违反本条例第三十八条规定燃放烟花、爆竹或者使用火炮的，由公安机关责令停止燃放和使用，并处一万元以上五万元以下的罚款；造成严重后果，涉嫌犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_622b7411ad0a_54 := inBand 1000000 5000000
theorem rule_622b7411ad0a_54 (fen : Nat) :
    check_622b7411ad0a_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_622b7411ad0a_54 999999, check_622b7411ad0a_54 1000000, check_622b7411ad0a_54 5000000, check_622b7411ad0a_54 5000001) =
    (false, true, true, false) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文
第五十五条　违反本条例第四十一条第一款规定破坏城市道路上设置的各种井盖、沟盖、交通指示牌及其他市政设施的，由有关部门处二千元以上五千元以下罚款；非法销售上述物品的，由有关部门对企业处一万元以上三万元以下罚款，对个人处二千元以上五千元以下罚款；盗窃、非法收购上述物品的，由公安机关依照有关法律、法规的规定给予处罚；涉嫌犯罪的，依法追究刑事责任。
违反本条例第四十一条第二款规定未及时更换、补缺或者正位各种井盖、沟盖的，每处处一千元罚款；造成损害的，依法承担民事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_622b7411ad0a_55 := inBand 1000000 3000000
theorem rule_622b7411ad0a_55 (fen : Nat) :
    check_622b7411ad0a_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_622b7411ad0a_55 999999, check_622b7411ad0a_55 1000000, check_622b7411ad0a_55 3000000, check_622b7411ad0a_55 3000001) =
    (false, true, true, false) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文
第五十七条　违反本条例第四十三条规定未履行安全管理职责的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用或者停产停业整顿，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_622b7411ad0a_57 := inBand 1000000 5000000
theorem rule_622b7411ad0a_57 (fen : Nat) :
    check_622b7411ad0a_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_622b7411ad0a_57 999999, check_622b7411ad0a_57 1000000, check_622b7411ad0a_57 5000000, check_622b7411ad0a_57 5000001) =
    (false, true, true, false) := by decide

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文
第五十八条　违反本条例第四十四条规定未履行安全管理职责致使户外广告存在安全隐患的，由城管和综合执法部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_622b7411ad0a_58 := inBand 100000 500000
theorem rule_622b7411ad0a_58 (fen : Nat) :
    check_622b7411ad0a_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_622b7411ad0a_58 99999, check_622b7411ad0a_58 100000, check_622b7411ad0a_58 500000, check_622b7411ad0a_58 500001) =
    (false, true, true, false) := by decide

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文
第十九条　人民防空主管部门应当在收到易地建设书面申请后十个工作日内，作出是否批准的决定。
不符合本办法第十八条规定情形的，不得批准易地建设。
工作日数余量 · 「十个工作日内」
-/
def check_e0607738a13c_19 := remaining .workday 10
theorem rule_e0607738a13c_19 (used : Nat) :
    (∃ r : Int, check_e0607738a13c_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e0607738a13c_19 .workday 9, check_e0607738a13c_19 .workday 10, check_e0607738a13c_19 .workday 11, check_e0607738a13c_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文
第五十条　有下列行为之一，危害人民防空工程的安全和使用效能的，人民防空等部门应当对当事人给予警告，责令限期改正，并可以对个人处一千元以上三千元以下罚款，对单位处一万元以上三万元以下罚款；造成损失的，责任人或者责任单位应当负责恢复或者重建，并依法赔偿损失：
（一）在人民防空工程的出入口和安全范围内设置障碍、堆放物品的；
（二）对人民防空工程维护管理不善的；
（三）其他危害人民防空工程安全和使用效能的行为。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_e0607738a13c_50 := inBand 100000 300000
theorem rule_e0607738a13c_50 (fen : Nat) :
    check_e0607738a13c_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_e0607738a13c_50 99999, check_e0607738a13c_50 100000, check_e0607738a13c_50 300000, check_e0607738a13c_50 300001) =
    (false, true, true, false) := by decide

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文
第五十一条　有下列行为之一的，人民防空等部门应当对当事人给予警告，责令限期改正，并可以对个人处三千元以上五千元以下罚款，对单位处二万元以上五万元以下罚款；造成损失的，责任人或者责任单位应当负责恢复或者重建，并依法赔偿损失；构成犯罪的，依法追究刑事责任：
（一）侵占人民防空工程和专用配套工程的；
（二）擅自改变、拆除人民防空工程的；
（三）在人民防空工程内生产、储存爆炸、剧毒、易燃、放射性等危险品的；
（四）占用人民防空通信专用频率或者擅自拆除、损坏人民防空通信、警报设施的；
（五）未经有关部门审批，在人民防空工程安全保护范围内进行采石、取土、爆破、挖洞、开沟等作业，危害人民防空工程安全和使用效能的；
（六）其他严重危害人民防空工程安全和使用效能的行为。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_e0607738a13c_51 := inBand 300000 500000
theorem rule_e0607738a13c_51 (fen : Nat) :
    check_e0607738a13c_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_e0607738a13c_51 299999, check_e0607738a13c_51 300000, check_e0607738a13c_51 500000, check_e0607738a13c_51 500001) =
    (false, true, true, false) := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文
第十二条　有下列情形之一的，上级工会可以在充分听取会员和职工意见的基础上，提出工会主席、副主席候选人：
（一）工会委员会或者筹备机构没有提出主席、副主席候选人的；
（二）工会委员会或者筹备机构提出的主席、副主席候选人不符合法律、法规和章程规定条件的；
（三）工会委员会或者筹备机构提出的主席、副主席候选人书面提出不愿意担任主席或者副主席的；
（四）工会委员会或者筹备机构提出的主席、副主席候选人，按照本办法规定工作考核不合格的。
任一情形 · 「有下列情形之一的，上级工会可以在充分听取会员和职工意见的基础上，提出工会主席、副主席候选人：」
-/
def check_9e380eab44db_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9e380eab44db_12 (x1 x2 x3 x4 : Bool) :
    check_9e380eab44db_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9e380eab44db_12, and_assoc]
example : (check_9e380eab44db_12 false false false false, check_9e380eab44db_12 false false false true, check_9e380eab44db_12 true false false false) =
    (false, true, true) := by decide

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文
第五十二条　用人单位有下列情形之一的，视为阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会，依照《工会法》第五十条处理：
（一）以胁迫、利诱、欺骗等手段妨碍职工加入工会；
（二）无法定理由解除工会筹建发起人劳动关系；
（三）无正当理由调整工会筹建发起人的工作岗位、降低工资待遇；
（四）拒绝提供工会筹备机构办公条件；
（五）用人单位法定代表人、主要负责人拒绝与上级工会组织就建立工会进行协商。
任一情形 · 「用人单位有下列情形之一的，视为阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会，依照《工会法》第五十条处理：」
-/
def check_9e380eab44db_52 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9e380eab44db_52 (x1 x2 x3 x4 x5 : Bool) :
    check_9e380eab44db_52 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9e380eab44db_52, and_assoc]
example : (check_9e380eab44db_52 false false false false false, check_9e380eab44db_52 false false false false true, check_9e380eab44db_52 true false false false false) =
    (false, true, true) := by decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文
第八条　执法检查计划应当在每年人民代表大会闭会后一个月内提请市、区人大常委会主任会议（以下简称主任会议）讨论决定。
执法检查计划决定后，市、区人大常委会办公厅（室）应当在十个工作日内将执法检查计划书面告知本级人民政府、人民法院和人民检察院。
执法检查计划应当印发常委会组成人员并向社会公布。
工作日数余量 · 「十个工作日内」
-/
def check_8fc50242d53c_8 := remaining .workday 10
theorem rule_8fc50242d53c_8 (used : Nat) :
    (∃ r : Int, check_8fc50242d53c_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_8fc50242d53c_8 .workday 9, check_8fc50242d53c_8 .workday 10, check_8fc50242d53c_8 .workday 11, check_8fc50242d53c_8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文
第二十一条　执法检查报告提请本级人大常委会审议后，市、区人大常委会办公厅（室）应当在会议闭会之日起十个工作日内，将人大常委会组成人员对执法检查报告的审议意见连同执法检查报告一并交由本级人民政府、人民法院或者人民检察院研究处理。
工作日数余量 · 「十个工作日内」
-/
def check_8fc50242d53c_21 := remaining .workday 10
theorem rule_8fc50242d53c_21 (used : Nat) :
    (∃ r : Int, check_8fc50242d53c_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_8fc50242d53c_21 .workday 9, check_8fc50242d53c_21 .workday 10, check_8fc50242d53c_21 .workday 11, check_8fc50242d53c_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文
第六条　工程建设项目投标人有下列情形之一的，按照串通投标处理，由住房建设部门依法给予处罚：
（一）不同投标人投标文件内容存在非正常一致的；
（二）不同投标人的投标报价或者报价组成存在非正常一致或者呈规律性变化的；
（三）不同投标人的投标文件由同一单位或者同一人编制或者提供咨询服务并对投标文件形成具有实质性影响的；
（四）不同投标人的投标文件载明的项目管理人员出现同一人的；
（五）不同投标人的投标文件相互混装的；
（六）不同投标人使用同一人或者同一单位的资金交纳投标保证金或者作为投标保函的反担保的；
（七）不同投标人的投标文件由同一台电脑编制或者同一台附属设备打印的；
（八）不同投标人委托同一人办理投标事务的；
（九）住房建设部门依法认定的其他串通投标行为。
任一情形 · 「工程建设项目投标人有下列情形之一的，按照串通投标处理，由住房建设部门依法给予处罚：」
-/
def check_74ddd4c36ca9_6 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_74ddd4c36ca9_6 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_74ddd4c36ca9_6 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_74ddd4c36ca9_6, and_assoc]
example : (check_74ddd4c36ca9_6 false false false false false false false false false, check_74ddd4c36ca9_6 false false false false false false false false true, check_74ddd4c36ca9_6 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文
第七条　施工单位有下列情形之一，经有关部门查实认定，并催告后，仍不付清劳务工工资的，由市住房建设部门暂扣其资质证书直至付清工资：
（一）拖欠工资三个月以上的；
（二）拖欠工资数额五万元以上的；
（三）拖欠工资人数达十人以上的。
任一情形 · 「施工单位有下列情形之一，经有关部门查实认定，并催告后，仍不付清劳务工工资的，由市住房建设部门暂扣其资质证书直至付清工资：」
-/
def check_74ddd4c36ca9_7 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_74ddd4c36ca9_7 (x1 x2 x3 : Bool) :
    check_74ddd4c36ca9_7 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_74ddd4c36ca9_7, and_assoc]
example : (check_74ddd4c36ca9_7 false false false, check_74ddd4c36ca9_7 false false true, check_74ddd4c36ca9_7 true false false) =
    (false, true, true) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第十四条　住房建设部门、专业工程主管部门以及质监机构履行质量监督检查职责时，有权采取下列措施：
（一）要求被检查的单位提供有关工程质量的文件和资料；
（二）进入施工现场进行检查；
（三）发现有影响工程质量的问题时，责令改正或者停工整改；
（四）查封、扣押施工现场存在质量问题的建筑材料、建筑构配件和设备，并在三日内作出责令销毁或者降级使用的处理决定。
日数余量 · 「三日内」
-/
def check_0fff5969e256_14 := remaining .day 3
theorem rule_0fff5969e256_14 (used : Nat) :
    (∃ r : Int, check_0fff5969e256_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0fff5969e256_14 .day 2, check_0fff5969e256_14 .day 3, check_0fff5969e256_14 .day 4, check_0fff5969e256_14 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第五十七条　建设单位组织房屋建筑工程竣工验收，应当提前三日通知质监机构到场监督。
质监机构应当于验收之日到场监督，发现有违反工程质量管理规定的行为或者工程质量不合格的，应当责令建设单位进行整改；必要时责令建设单位重新组织验收。质监机构应当在竣工验收合格后三日内向住房建设部门提交工程质量监督报告。
日数余量 · 「三日内」
-/
def check_0fff5969e256_57 := remaining .day 3
theorem rule_0fff5969e256_57 (used : Nat) :
    (∃ r : Int, check_0fff5969e256_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0fff5969e256_57 .day 2, check_0fff5969e256_57 .day 3, check_0fff5969e256_57 .day 4, check_0fff5969e256_57 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第五十九条　建设单位应当自房屋建筑工程竣工验收和消防、电梯、燃气等工程验收合格之日起十五日内，将竣工验收报告和有关合格证明文件或者准许使用文件报住房建设部门备案。
住房建设部门发现建设单位违反建设工程质量管理法律、法规的，应当责令工程停止使用、重新组织验收、重新办理备案手续。
日数余量 · 「自房屋建筑工程竣工验收和消防、电梯、燃气等工程验收合格之日起十五日内」
-/
def check_0fff5969e256_59 := remaining .day 15
theorem rule_0fff5969e256_59 (used : Nat) :
    (∃ r : Int, check_0fff5969e256_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0fff5969e256_59 .day 14, check_0fff5969e256_59 .day 15, check_0fff5969e256_59 .day 16, check_0fff5969e256_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第六十四条　保修期内出现的质量缺陷，由该工程的施工单位负责保修，保修费用由责任单位承担。具体保修程序为：
（一）工程的使用权人或者所有权人向该工程的建设单位或者建设单位委托的物业管理机构提出保修申请，或者直接向该工程的施工单位提出保修要求；
（二）建设单位或者建设单位委托的物业管理机构应当立即通知该工程的施工单位保修；
（三）施工单位应当自接到保修通知之日起五日内到达现场核查情况，并予以保修。发生涉及结构安全或者严重影响使用功能的紧急事故的，应当立即抢修。
施工单位未能按期到达现场保修的，建设单位可以委托具有相应资质的施工单位维修，所产生的费用由责任单位承担。
日数余量 · 「自接到保修通知之日起五日内」
-/
def check_0fff5969e256_64 := remaining .day 5
theorem rule_0fff5969e256_64 (used : Nat) :
    (∃ r : Int, check_0fff5969e256_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_0fff5969e256_64 .day 4, check_0fff5969e256_64 .day 5, check_0fff5969e256_64 .day 6, check_0fff5969e256_64 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第六十九条　有下列行为之一的，责令改正，并按照以下规定给予处罚：
（一）违反本条例第二十七条规定，对未取得施工许可证的工程擅自进场施工的，对建设单位处工程合同价款百分之一以上百分之二以下罚款，对施工单位处一万元以上三万元以下的罚款；
（二）违反本条例第三十三条规定，对不符合标准或者要求的建筑材料、建筑构配件和设备，未就地封存、擅自转移或者挪作他用的，对施工单位处一万元以上三万元以下的罚款；
（三）违反本条例第三十四条规定，发生工程质量事故未按时报告的，对施工单位主要负责人依法追究责任。
任一情形 · 「有下列行为之一的，责令改正，并按照以下规定给予处罚：」
-/
def check_0fff5969e256_69 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0fff5969e256_69 (x1 x2 x3 : Bool) :
    check_0fff5969e256_69 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0fff5969e256_69, and_assoc]
example : (check_0fff5969e256_69 false false false, check_0fff5969e256_69 false false true, check_0fff5969e256_69 true false false) =
    (false, true, true) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第七十一条　检测单位有下列行为之一的，责令改正，并按照以下规定给予处罚：
（一）违反本条例第五条规定，未依法取得检测资质证书承接检测业务的，予以取缔，没收违法所得，并处五千元以上三万元以下罚款；
（二）违反本条例第四十二条规定，检测单位以其他检测单位的名义或者允许其他单位、个人以本单位的名义承接检测业务，或者转让检测业务的，责令改正，没收违法所得，并处五千元以上三万元以下罚款；
（三）违反本条例第四十四条第三款规定，伪造检测数据和检测结论的，出具虚假证明的，吊销其资质证书，没收违法所得，并处一万元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
任一情形 · 「检测单位有下列行为之一的，责令改正，并按照以下规定给予处罚：」
-/
def check_0fff5969e256_71 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0fff5969e256_71 (x1 x2 x3 : Bool) :
    check_0fff5969e256_71 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0fff5969e256_71, and_assoc]
example : (check_0fff5969e256_71 false false false, check_0fff5969e256_71 false false true, check_0fff5969e256_71 true false false) =
    (false, true, true) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第七十二条　违反本条例第四十七条、第四十八条规定，未依法注册而以注册执业人员名义执业或者允许他人以本人名义执业的，责令改正，没收违法所得，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_0fff5969e256_72 := inBand 500000 3000000
theorem rule_0fff5969e256_72 (fen : Nat) :
    check_0fff5969e256_72 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0fff5969e256_72 499999, check_0fff5969e256_72 500000, check_0fff5969e256_72 3000000, check_0fff5969e256_72 3000001) =
    (false, true, true, false) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第七十四条　违反本条例第五十二条规定，检测人员对检测数据和检测结论弄虚作假的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0fff5969e256_74 := inBand 1000000 5000000
theorem rule_0fff5969e256_74 (fen : Nat) :
    check_0fff5969e256_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0fff5969e256_74 999999, check_0fff5969e256_74 1000000, check_0fff5969e256_74 5000000, check_0fff5969e256_74 5000001) =
    (false, true, true, false) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第七十六条　违反本条例第六十四条规定，建设单位拒绝受理保修申请或者拖延通知施工单位保修，或者施工单位拒绝保修或者延误保修，造成损失的，依法承担赔偿责任，对施工单位处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_0fff5969e256_76 := inBand 10000000 20000000
theorem rule_0fff5969e256_76 (fen : Nat) :
    check_0fff5969e256_76 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_0fff5969e256_76 9999999, check_0fff5969e256_76 10000000, check_0fff5969e256_76 20000000, check_0fff5969e256_76 20000001) =
    (false, true, true, false) := by decide

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文
第七十七条　违反本条例第六十六条规定，未取得相应资质从事工程结构安全性鉴定的，予以取缔，没收违法所得；质量鉴定机构弄虚作假出具虚假鉴定结论的，吊销资质证书，没收违法所得，并处一万元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_0fff5969e256_77 := inBand 1000000 2000000
theorem rule_0fff5969e256_77 (fen : Nat) :
    check_0fff5969e256_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_0fff5969e256_77 999999, check_0fff5969e256_77 1000000, check_0fff5969e256_77 2000000, check_0fff5969e256_77 2000001) =
    (false, true, true, false) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第二十一条　刑事诉讼中有下列情形之一的，有关机关应当告知犯罪嫌疑人、被告人或者自诉人及其法定代理人，如果经济困难，可以向法律援助机构申请法律援助：
（一）公安机关、人民检察院在对犯罪嫌疑人依法进行第一次讯问后或者采取强制措施之日起，在告知其有权聘请律师的同时；
（二）人民检察院自收到移送审查起诉的案件材料之日起三日内；
（三）人民法院对提起公诉的案件，自案件审查完毕之日起三日内；
（四）人民法院自受理自诉案件之日起三日内。
前款规定的告知可以采取口头或者书面形式。以口头形式告知的，有关机关应当制作笔录；以书面形式告知的，有关机关应当制作告知书。告知笔录和告知书应当由被告知人签名确认，并归入犯罪嫌疑人、被告人或者自诉人所涉案件的案卷。
日数余量 · 「自收到移送审查起诉的案件材料之日起三日内」
-/
def check_f5ff2b8418a7_21 := remaining .day 3
theorem rule_f5ff2b8418a7_21 (used : Nat) :
    (∃ r : Int, check_f5ff2b8418a7_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_f5ff2b8418a7_21 .day 2, check_f5ff2b8418a7_21 .day 3, check_f5ff2b8418a7_21 .day 4, check_f5ff2b8418a7_21 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第二十五条　本市的社区工作站、用人单位收到申请人请求出具经济状况证明的申请后，符合条件的，应当在三个工作日内出具证明；不出具证明的，应当书面告知申请人，并说明理由。
社区工作站出具的经济状况证明应当如实载明截止申请之日起前六个月申请人家庭人口、劳动能力、就业状况等详细情况。
工作日数余量 · 「三个工作日内」
-/
def check_f5ff2b8418a7_25 := remaining .workday 3
theorem rule_f5ff2b8418a7_25 (used : Nat) :
    (∃ r : Int, check_f5ff2b8418a7_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_f5ff2b8418a7_25 .workday 2, check_f5ff2b8418a7_25 .workday 3, check_f5ff2b8418a7_25 .workday 4, check_f5ff2b8418a7_25 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第二十六条　法律援助机构受理申请后，应当按照法律援助的条件进行审查，并在受理申请之日起五个工作日内作出是否提供法律援助的书面决定；对不予援助的，应当书面说明理由。
法律援助机构可以到相关部门核实申请人的经济状况，有关部门应当予以配合。
由公安机关、人民检察院、人民法院移交的法律援助申请，法律援助机构经审查不符合法律援助条件的，应当在作出不予援助决定之日起三个工作日内函告公安机关、人民检察院、人民法院。
工作日数余量 · 「五个工作日内」
-/
def check_f5ff2b8418a7_26 := remaining .workday 5
theorem rule_f5ff2b8418a7_26 (used : Nat) :
    (∃ r : Int, check_f5ff2b8418a7_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_f5ff2b8418a7_26 .workday 4, check_f5ff2b8418a7_26 .workday 5, check_f5ff2b8418a7_26 .workday 6, check_f5ff2b8418a7_26 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第二十七条　申请人对法律援助机构不提供法律援助的决定有异议的。可以在收到决定之日起五日内向主管的司法行政部门提出：司法行政部门应当在收到异议之日起五个工作日内进行审查；经审查认为申请符合法律援助条件的，应当以书面形式责令法律援助机构依法提供法律援助。
日数余量 · 「五日内」
-/
def check_f5ff2b8418a7_27 := remaining .day 5
theorem rule_f5ff2b8418a7_27 (used : Nat) :
    (∃ r : Int, check_f5ff2b8418a7_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_f5ff2b8418a7_27 .day 4, check_f5ff2b8418a7_27 .day 5, check_f5ff2b8418a7_27 .day 6, check_f5ff2b8418a7_27 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第二十八条　法律援助机构决定提供法律援助的，应当在作出决定之日起三个工作日内指派法律援助人员。
工作日数余量 · 「三个工作日内」
-/
def check_f5ff2b8418a7_28 := remaining .workday 3
theorem rule_f5ff2b8418a7_28 (used : Nat) :
    (∃ r : Int, check_f5ff2b8418a7_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_f5ff2b8418a7_28 .workday 2, check_f5ff2b8418a7_28 .workday 3, check_f5ff2b8418a7_28 .workday 4, check_f5ff2b8418a7_28 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第三十七条　有下列情形之一的，法律援助人员名册应当进行相应的变更或者调整：
（一）律师被取消执业资格的，予以除名；
（二）律师被暂停执业的，在名册中予以注明；
（三）律师经考核不合格的，不予除名，但应当在名册中予以注明；
（四）非律师的法律援助人员经考核不合格的，予以除名。
任一情形 · 「有下列情形之一的，法律援助人员名册应当进行相应的变更或者调整：」
-/
def check_f5ff2b8418a7_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f5ff2b8418a7_37 (x1 x2 x3 x4 : Bool) :
    check_f5ff2b8418a7_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f5ff2b8418a7_37, and_assoc]
example : (check_f5ff2b8418a7_37 false false false false, check_f5ff2b8418a7_37 false false false true, check_f5ff2b8418a7_37 true false false false) =
    (false, true, true) := by decide

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文
第四十三条　申请国家赔偿和工伤赔偿的案件，由法律援助机构提供法律援助的，依法负有赔偿和支付义务的单位应当在作出决定后七个工作日内，将处理结果以书面形式送达承办的法律援助人员。
工作日数余量 · 「七个工作日内」
-/
def check_f5ff2b8418a7_43 := remaining .workday 7
theorem rule_f5ff2b8418a7_43 (used : Nat) :
    (∃ r : Int, check_f5ff2b8418a7_43 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_f5ff2b8418a7_43 .workday 6, check_f5ff2b8418a7_43 .workday 7, check_f5ff2b8418a7_43 .workday 8, check_f5ff2b8418a7_43 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第十八条　有下列情形之一的，休闲船舶不得出海航行：
（一）晚上八时至次日六时；
（二）能见度低于三千米；
（三）海上风力达到六级以上；
（四）其他严重影响船舶航行安全的恶劣天气或者海况。
任一情形 · 「有下列情形之一的，休闲船舶不得出海航行：」
-/
def check_160e86615b3c_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_160e86615b3c_18 (x1 x2 x3 x4 : Bool) :
    check_160e86615b3c_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_160e86615b3c_18, and_assoc]
example : (check_160e86615b3c_18 false false false false, check_160e86615b3c_18 false false false true, check_160e86615b3c_18 true false false false) =
    (false, true, true) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第四十四条　有下列情形之一的，海事部门可以采取限时航行、限速航行、单航、封航等海上交通管制措施，并予以公告：
（一）恶劣天气；
（二）大范围海上施工作业；
（三）影响航行安全的海上交通事故；
（四）海上大型群众性活动或者体育比赛；
（五）其他严重影响航行安全的情形。
任一情形 · 「有下列情形之一的，海事部门可以采取限时航行、限速航行、单航、封航等海上交通管制措施，并予以公告：」
-/
def check_160e86615b3c_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_160e86615b3c_44 (x1 x2 x3 x4 x5 : Bool) :
    check_160e86615b3c_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_160e86615b3c_44, and_assoc]
example : (check_160e86615b3c_44 false false false false false, check_160e86615b3c_44 false false false false true, check_160e86615b3c_44 true false false false false) =
    (false, true, true) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第五十七条　海事部门对海上交通事故进行调查和取证时，应当全面、客观、公正，并在海上交通事故调查结束后三十日内作出调查结论，书面告知当事人。
日数余量 · 「三十日内」
-/
def check_160e86615b3c_57 := remaining .day 30
theorem rule_160e86615b3c_57 (used : Nat) :
    (∃ r : Int, check_160e86615b3c_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_160e86615b3c_57 .day 29, check_160e86615b3c_57 .day 30, check_160e86615b3c_57 .day 31, check_160e86615b3c_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第五十八条　有下列情形之一的，由海事部门、航道管理部门责令改正，并处一千元以上五千元以下罚款，情节严重的，暂扣有关责任船员职务证书三个月：
（一）违反本条例第十一条规定，进出船舶报告区的船舶未按照管理规定进行报告的；
（二）违反本条例第十三条第一款规定，船舶未有效表明意图或者未与有避让关系的船舶保持联系的；
（三）违反本条例第二十条第二款规定，引航员未在规定地点登、离船舶的；
（四）违反本条例第二十三条第一款规定，船舶在锚地停泊未向海事部门报告有关事项的；
（五）违反本条例第二十五条规定，作业前未向海事部门报告的；
（六）违反本条例第二十六条规定，船舶明火作业前未向海事部门报告或者未进行测爆的；
（七）违反本条例第二十七条第二款规定，进行有可能影响通航安全的活动或者作业未书面告知海事部门、航道管理部门的；
（八）违反本条例第三十二条规定，使用海上交通安全通信频率、频道进行与海上交通安全无关交流的；
（九）违反本条例第三十五条规定，设置、拆除或者调整航标未立即告知海事部门的；
（十）违反本条例第三十七条第二款规定，碰撞、损毁航标未立即向航标维护单位和海事部门报告的；
（十一）违反本条例第四十一条第三款规定，未安排专人值班或者未保持通信联络畅通的；
（十二）违反本条例第四十三条第一款规定，船舶、设施或者物品在沿海通航海域内搁浅、沉没或者漂浮，船舶、设施或者其所有人、经营人未立即向海事部门报告的；
（十三）违反本条例第五十条第三款规定，恶意拨打遇险求救专用电话、恶意发送遇险信号或者误发遇险求救信号未立即向海事部门报告的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_160e86615b3c_58 := inBand 100000 500000
theorem rule_160e86615b3c_58 (fen : Nat) :
    check_160e86615b3c_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_160e86615b3c_58 99999, check_160e86615b3c_58 100000, check_160e86615b3c_58 500000, check_160e86615b3c_58 500001) =
    (false, true, true, false) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第五十九条　有下列情形之一的，由海事部门或者渔政渔港监督管理机构责令改正，并处二千元以上五千元以下罚款：
（一）违反本条例第八条第一款规定，未取得船舶检验证书或者未按照规定配备相应的通信、救生、消防设备以及合格船员的；
（二）违反本条例第十七条、第十八条规定，未按照要求从事旅游、观光和娱乐活动的。
任一情形 · 「有下列情形之一的，由海事部门或者渔政渔港监督管理机构责令改正，并处二千元以上五千元以下罚款：」
-/
def check_160e86615b3c_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_160e86615b3c_59 (x1 x2 : Bool) :
    check_160e86615b3c_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_160e86615b3c_59]
example : (check_160e86615b3c_59 false false, check_160e86615b3c_59 false true, check_160e86615b3c_59 true false) =
    (false, true, true) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第六十条　违反本条例第二十八条规定进行养殖或者捕捞作业的，由海事部门责令限期改正，并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_160e86615b3c_60 := inBand 200000 500000
theorem rule_160e86615b3c_60 (fen : Nat) :
    check_160e86615b3c_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_160e86615b3c_60 199999, check_160e86615b3c_60 200000, check_160e86615b3c_60 500000, check_160e86615b3c_60 500001) =
    (false, true, true, false) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第六十一条　有下列情形之一的，由海事部门、航道管理部门责令改正，并处五千元以上一万元以下罚款；情节严重的，暂扣有关责任船员职务证书六个月：
（一）违反本条例第十二条第一款规定，超速航行的；
（二）违反本条例第十五条规定，船舶拖带未取得适拖证书或者未按照要求进行拖带的；
（三）违反本条例第十六条规定，超载航行、超定额载客或者未经核准载客的；
（四）违反本条例第十九条规定，船舶航行、靠泊、离泊或者移泊未申请引航的；
（五）违反本条例第二十三条第二款规定，未及时向海事部门报告，擅自在其他海域临时锚泊的；
（六）违反本条例第二十四条规定，未按照规定并靠的；
（七）违反本条例第二十七条第一款规定，未经批准擅自设置、构筑设施的；
（八）违反本条例第三十七条第一款规定，影响航标工作效能的；
（九）违反本条例第五十二条第一款、第三款规定，船舶、设施和人员不服从海救机构、海事部门统一调度和指挥或者擅自退出搜救行动的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_160e86615b3c_61 := inBand 500000 1000000
theorem rule_160e86615b3c_61 (fen : Nat) :
    check_160e86615b3c_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_160e86615b3c_61 499999, check_160e86615b3c_61 500000, check_160e86615b3c_61 1000000, check_160e86615b3c_61 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第六十二条　违反本条例第四十一条第一款规定，码头或者浮动设施未经验收合格投入使用的，由交通运输部门责令改正，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_160e86615b3c_62 := inBand 500000 1000000
theorem rule_160e86615b3c_62 (fen : Nat) :
    check_160e86615b3c_62 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_160e86615b3c_62 499999, check_160e86615b3c_62 500000, check_160e86615b3c_62 1000000, check_160e86615b3c_62 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第六十三条　违反本条例第四十二条规定，未报告测量结果或者水深资料的，由海事部门或者交通运输部门责令改正，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_160e86615b3c_63 := inBand 500000 1000000
theorem rule_160e86615b3c_63 (fen : Nat) :
    check_160e86615b3c_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_160e86615b3c_63 499999, check_160e86615b3c_63 500000, check_160e86615b3c_63 1000000, check_160e86615b3c_63 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第六十四条　有下列情形之一的，由海事部门责令改正，并处一万元以上二万元以下罚款；情节严重的，暂扣有关责任船员职务证书一年：
（一）违反本条例第十二条第二款规定，追越或者并排航行的；
（二）违反本条例第二十一条第一款规定，未申请护航的。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_160e86615b3c_64 := inBand 1000000 2000000
theorem rule_160e86615b3c_64 (fen : Nat) :
    check_160e86615b3c_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_160e86615b3c_64 999999, check_160e86615b3c_64 1000000, check_160e86615b3c_64 2000000, check_160e86615b3c_64 2000001) =
    (false, true, true, false) := by decide

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文
第六十六条　违反本条例第三十九条规定，未经批准进行作业的，由海事部门责令改正，并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_160e86615b3c_66 := inBand 2000000 5000000
theorem rule_160e86615b3c_66 (fen : Nat) :
    check_160e86615b3c_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_160e86615b3c_66 1999999, check_160e86615b3c_66 2000000, check_160e86615b3c_66 5000000, check_160e86615b3c_66 5000001) =
    (false, true, true, false) := by decide

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文
第二十七条　委托机关对价格鉴证结论有异议的，可以自收到价格鉴证结论书之日起十五日内提出复核鉴证。案件当事人或者利害关系人对价格鉴证结论有异议的，可以向原委托机关提出进行复核鉴证的申请，并说明理由和依据。委托机关收到申请后，应当受理并进行审查；如果认为不需要进行复核鉴证的，应当给予申请人书面答复。
复核鉴证包括由原价格鉴证机构进行的重新鉴证和上一级政府批准设立的价格鉴证机构作出的复核裁定。
日数余量 · 「自收到价格鉴证结论书之日起十五日内」
-/
def check_ea2de79a9e9e_27 := remaining .day 15
theorem rule_ea2de79a9e9e_27 (used : Nat) :
    (∃ r : Int, check_ea2de79a9e9e_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ea2de79a9e9e_27 .day 14, check_ea2de79a9e9e_27 .day 15, check_ea2de79a9e9e_27 .day 16, check_ea2de79a9e9e_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文
第二十九条　价格鉴证机构进行重新鉴证，应当自接受重新鉴证委托之日起五个工作日内向委托机关提交鉴证结论，价格鉴证机构与委托机关另有约定的除外。
价格鉴证机构进行重新鉴证，应当指定原鉴证人以外的两名以上的鉴证人进行。
工作日数余量 · 「自接受重新鉴证委托之日起五个工作日内」
-/
def check_ea2de79a9e9e_29 := remaining .workday 5
theorem rule_ea2de79a9e9e_29 (used : Nat) :
    (∃ r : Int, check_ea2de79a9e9e_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ea2de79a9e9e_29 .workday 4, check_ea2de79a9e9e_29 .workday 5, check_ea2de79a9e9e_29 .workday 6, check_ea2de79a9e9e_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文
第三十条　复核裁定机构受理复核裁定委托后，应当通知原价格鉴证机构。
复核裁定机构应当自受理委托之日起五个工作日内向委托机关提交复核裁定结论书，复核裁定机构和委托机关另有约定的除外。
工作日数余量 · 「自受理委托之日起五个工作日内」
-/
def check_ea2de79a9e9e_30 := remaining .workday 5
theorem rule_ea2de79a9e9e_30 (used : Nat) :
    (∃ r : Int, check_ea2de79a9e9e_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ea2de79a9e9e_30 .workday 4, check_ea2de79a9e9e_30 .workday 5, check_ea2de79a9e9e_30 .workday 6, check_ea2de79a9e9e_30 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文
第三十一条　违反本条例规定，有下列情形之一的，由市林业主管部门责令限期除治或者扑灭病虫害，并可以处五百元以上二千元以下罚款：
（一）用带有危险性病虫害的林木种苗进行育苗或者造林的；
（二）不接受森林病虫害防治机构依法进行的检疫检验，携带、运输受危险性病虫害感染的林木种苗、木材和竹材的；
（三）发生森林病虫害而不除治或者除治不力，造成森林病虫害蔓延成灾的；
（四）隐瞒或者虚报森林病虫害疫情，造成森林病虫害蔓延成灾的。
任一情形 · 「违反本条例规定，有下列情形之一的，由市林业主管部门责令限期除治或者扑灭病虫害，并可以处五百元以上二千元以下罚款：」
-/
def check_19e478816fca_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_19e478816fca_31 (x1 x2 x3 x4 : Bool) :
    check_19e478816fca_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_19e478816fca_31, and_assoc]
example : (check_19e478816fca_31 false false false false, check_19e478816fca_31 false false false true, check_19e478816fca_31 true false false false) =
    (false, true, true) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第六十六条　生活垃圾分类投放义务人违反本条例第十七条规定，未按照规定要求投放生活垃圾的，由区主管部门责令改正；拒不改正的，对个人处五十元罚款，对单位处五万元罚款；情节严重的，对个人处二百元罚款，对单位处五万元以上五十万元以下罚款。
依据前款规定应当受到处罚的个人，没有严重情节且自愿参加市、区主管部门组织的生活垃圾分类培训、宣传服务或者现场督导等活动的，不予行政处罚。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_c9757f2a337c_66 := inBand 5000000 50000000
theorem rule_c9757f2a337c_66 (fen : Nat) :
    check_c9757f2a337c_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c9757f2a337c_66 4999999, check_c9757f2a337c_66 5000000, check_c9757f2a337c_66 50000000, check_c9757f2a337c_66 50000001) =
    (false, true, true, false) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第六十七条　生活垃圾分类投放管理人违反本条例第二十条规定的，由区主管部门按照下列规定予以处罚：
（一）未按照要求设置分类投放点、配置分类收集容器，未保持投放点或者收集容器完好、整洁的，责令限期改正，逾期不改正的，处二千元以上一万元以下罚款；
（二）未配合市、区主管部门和街道办事处开展生活垃圾分类宣传、引导的，处一千元以上一万元以下罚款；
（三）未及时将生活垃圾分类移交给相应的收集、运输单位的，处五千元以上一万元以下罚款；
（四）未建立生活垃圾分类投放管理台账，未如实记录生活垃圾种类、数量、去向等情况，或者未按照有关要求向街道办事处报送台账的，责令限期改正，逾期不改正的，处二千元以上一万元以下罚款；
违反本条例第二十三条规定，在住宅区居住楼层公共区域设置生活垃圾收集容器的，处二千元以上一万元以下罚款。
生活垃圾分类投放管理人已经依法履行本条例第二十条第一款第一项、第二十三条规定的管理责任的，可以不对生活垃圾分类投放管理人进行处罚，由区主管部门对相关违法行为人处二千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c9757f2a337c_67 := inBand 100000 1000000
theorem rule_c9757f2a337c_67 (fen : Nat) :
    check_c9757f2a337c_67 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c9757f2a337c_67 99999, check_c9757f2a337c_67 100000, check_c9757f2a337c_67 1000000, check_c9757f2a337c_67 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第六十九条　生活垃圾收集、运输单位违反本条例第三十条规定的，由区主管部门按照下列规定处罚：
（一）未配备相应运输车辆、安全设备和作业人员的，责令限期改正，逾期不改正的，处二万元以上五万元以下罚款；
（二）分类收集、运输车辆未保持密闭，未喷涂分类标识，运输车辆未安装定位和监控系统并与生活垃圾分类管理信息平台联网的，责令限期改正，逾期不改正的，处二千元以上一万元以下罚款；
（三）未按照规定的时间、频次、路线和要求分类收集、运输生活垃圾的，责令限期改正，并可以处五千元以上五万元以下罚款；
（四）混合收集、运输已分类的生活垃圾的，处五万元罚款，情节严重的，处五万元以上五十万元以下罚款；
（五）未公示收集、运输电话，建立管理台账，记录生活垃圾来源、种类、数量、去向等情况，并定期向区主管部门报告的，责令限期改正，逾期不改正的，处一千元以上一万元以下罚款；
（六）未遵守安全管理相关法律、法规规定收集、运输已分类的生活垃圾，或者未制定应急预案向区主管部门备案的，责令限期改正，逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_c9757f2a337c_69 := inBand 2000000 5000000
theorem rule_c9757f2a337c_69 (fen : Nat) :
    check_c9757f2a337c_69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_c9757f2a337c_69 1999999, check_c9757f2a337c_69 2000000, check_c9757f2a337c_69 5000000, check_c9757f2a337c_69 5000001) =
    (false, true, true, false) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第七十条　违反本条例第三十五条规定，未将不能就地处理的餐厨垃圾全量交由特许经营企业收集、运输、处理的，由区主管部门责令限期改正，并对单位处十万元以上一百万元以下罚款，对个人处一百元以上五百元以下罚款，有违法所得的，没收违法所得；未经许可从事餐厨垃圾收集、运输和处理活动的，由区主管部门责令停止违法行为，处十万元以上一百万元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_c9757f2a337c_70 := inBand 10000 50000
theorem rule_c9757f2a337c_70 (fen : Nat) :
    check_c9757f2a337c_70 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_c9757f2a337c_70 9999, check_c9757f2a337c_70 10000, check_c9757f2a337c_70 50000, check_c9757f2a337c_70 50001) =
    (false, true, true, false) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第七十一条　生活垃圾处理单位违反本条例第三十九条规定的，由区主管部门按照下列规定处罚：
（一）未配备相应处理设施设备、安全设备和作业人员的，责令限期改正，逾期不改正的，处二万元以上五万元以下罚款；
（二）混合处理已分类的生活垃圾，处五万元以上十万元以下罚款，情节严重的，处十万元以上五十万元以下罚款，违法处理生活垃圾并牟取利益的，没收违法所得；
（三）未安装计量和监控系统并与生活垃圾分类管理信息平台联网的，责令限期改正，逾期不改正的，处三万元罚款；
（四）未建立管理台账或者未按照要求报送台账的，责令限期改正，逾期不改正的，处二千元以上一万元以下罚款；
（五）擅自停止处理生活垃圾的，处十万元以上一百万元以下罚款；
（六）未定期向社会公开排放的主要污染物的名称、排放方式、排放浓度和总量，以及生活垃圾处理设施的运行情况的，责令限期改正，逾期不改正的，处十万元以上二十万元以下罚款；
（七）未遵守安全管理相关法律、法规规定处理已分类的生活垃圾，或者未制定应急预案向市、区主管部门备案的，责令限期改正，逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_c9757f2a337c_71 := inBand 2000000 5000000
theorem rule_c9757f2a337c_71 (fen : Nat) :
    check_c9757f2a337c_71 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_c9757f2a337c_71 1999999, check_c9757f2a337c_71 2000000, check_c9757f2a337c_71 5000000, check_c9757f2a337c_71 5000001) =
    (false, true, true, false) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第七十二条　违反本条例第四十五条第一款规定，商品零售经营者免费向消费者提供塑料购物袋的，由市场监管部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
违反本条例第四十五条第二款规定，旅馆业经营者主动向消费者提供客房一次性日用品的，由市场监管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
违反本条例第四十六条第一款规定，餐饮服务提供者或者餐饮配送服务提供者免费向消费者提供一次性筷子、叉子、汤匙等餐具的，由市场监管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
本条前三款涉及提供国家禁止、限制使用的一次性塑料制品的，由市场监管部门依照《中华人民共和国固体废物污染环境防治法》的规定给予处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_c9757f2a337c_72 := inBand 100000 1000000
theorem rule_c9757f2a337c_72 (fen : Nat) :
    check_c9757f2a337c_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c9757f2a337c_72 99999, check_c9757f2a337c_72 100000, check_c9757f2a337c_72 1000000, check_c9757f2a337c_72 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文
第七十五条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_c9757f2a337c_75 := reached 20200901
theorem rule_c9757f2a337c_75 (d : Nat) (h : check_c9757f2a337c_75 d) (later : Nat) (le : d ≤ later) :
    check_c9757f2a337c_75 later := reached_later h le
example : ¬ check_c9757f2a337c_75 20200831 ∧ check_c9757f2a337c_75 20200901 := by
  unfold check_c9757f2a337c_75 reached
  decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第六条　畜屠宰场的设置，由市人民政府统一规划和布局。屠宰场的具体定点由市人民政府组织市场监管、规划和自然资源、生态环境、住房建设以及其他有关部门，按照促进生产、有利流通、方便群众、便于检疫检验和管理的原则确定。
申请设立畜屠宰场的，应当向市市场监管部门提出书面申请，市市场监管部门应当在三十日内作出书面答复。
日数余量 · 「三十日内」
-/
def check_202d958cc967_6 := remaining .day 30
theorem rule_202d958cc967_6 (used : Nat) :
    (∃ r : Int, check_202d958cc967_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_202d958cc967_6 .day 29, check_202d958cc967_6 .day 30, check_202d958cc967_6 .day 31, check_202d958cc967_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第二十一条　禽屠宰点，应当具备下列条件：
（一）选址、建设应当符合环境保护和防疫要求；
（二）具有与屠宰量相适应的屠宰间，并保持清洁、光照充足、通风良好；
（三）水源充足，水质符合国家规定的饮用水标准；
（四）有符合卫生防疫要求的屠宰工具和盛器；
（五）有健全的卫生和消毒管理制度；
（六）法律、法规规定的其他条件。
全部条件 · 「禽屠宰点，应当具备下列条件：」
-/
def check_202d958cc967_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_202d958cc967_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_202d958cc967_21 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_202d958cc967_21, and_assoc]
example : (check_202d958cc967_21 true true true true true true, check_202d958cc967_21 true true true true true false, check_202d958cc967_21 false true true true true true) =
    (true, false, false) := by decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第二十六条　违反本条例第六条、第七条第一款、第九条规定，私设畜屠宰场（点）、非法屠宰畜的，由市、区市场监管部门没收非法畜、畜产品和屠宰工具并按照规定予以销毁，并处货值金额三倍以上五倍以下罚款;货值金额难以确定的，对单位并处十万元以上二十万元以下罚款，对个人并处五千元以上一万元以下罚款;构成犯罪的，依法追究刑事责任。
违反本条例第二十条规定，私设禽屠宰场、非法屠宰禽的，依照前款规定处罚。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_202d958cc967_26 := inBand 10000000 20000000
theorem rule_202d958cc967_26 (fen : Nat) :
    check_202d958cc967_26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_202d958cc967_26 9999999, check_202d958cc967_26 10000000, check_202d958cc967_26 20000000, check_202d958cc967_26 20000001) =
    (false, true, true, false) := by decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第二十八条　违反本条例第十一条规定，不符合畜的屠宰要求的，由市、区动物卫生监督机构对畜屠宰场给予警告，责令限期改正，并处二万元以上五万元以下罚款；逾期不改正的，责令停业整顿，对其主要负责人处五千元以上一万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_202d958cc967_28 := inBand 2000000 5000000
theorem rule_202d958cc967_28 (fen : Nat) :
    check_202d958cc967_28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_202d958cc967_28 1999999, check_202d958cc967_28 2000000, check_202d958cc967_28 5000000, check_202d958cc967_28 5000001) =
    (false, true, true, false) := by decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第二十九条　违反本条例第十二条规定，健康畜与病畜混宰的，由市、区动物卫生监督机构没收畜及其产品和违法所得，可以并处违法所得三倍以上五倍以下罚款。
违反本条例第十二条规定，不报、瞒报或者阻碍他人报告烈性传染病的，由市、区动物卫生监督机构责令改正；拒不改正的，对单位处一千元以上一万元以下罚款，对个人可以处五百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_202d958cc967_29 := inBand 100000 1000000
theorem rule_202d958cc967_29 (fen : Nat) :
    check_202d958cc967_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_202d958cc967_29 99999, check_202d958cc967_29 100000, check_202d958cc967_29 1000000, check_202d958cc967_29 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第三十二条　违反本条例第十六条第二款规定，擅自启封、转移、销售被封存的含有盐酸克伦特罗及其他有害成分的畜及其产品的，由市、区动物卫生监督机构处一万元以上二万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_202d958cc967_32 := inBand 1000000 2000000
theorem rule_202d958cc967_32 (fen : Nat) :
    check_202d958cc967_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_202d958cc967_32 999999, check_202d958cc967_32 1000000, check_202d958cc967_32 2000000, check_202d958cc967_32 2000001) =
    (false, true, true, false) := by decide

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文
第三十三条　违反本条例第十九条第一款规定，加工、销售未经检疫或者检疫不合格的畜产品的，由市、区市场监管部门或者动物卫生监督机构责令改正，处同类检疫合格动物、动物产品货值金额百分之十以上百分之五十以下罚款。
在市场外的非法经营场所销售畜禽及其产品的行为由城管和综合执法部门依法查处。
违反本条例第十九条第三款、第二十四条规定，对畜禽及其产品灌注泥沙、水或者其他物质的，由市、区市场监管部门给予警告，没收畜禽及其产品、灌注工具和设备、违法所得，并处货值金额三倍以上五倍以下罚款，对生猪定点屠宰场或者其他单位的主要负责人处一万元以上二万元以下罚款;货值金额难以确定的，对生猪定点屠宰场或者其他单位并处五万元以上十万元以下罚款，对个人并处一万元以上二万元以下罚款;构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_202d958cc967_33 := inBand 5000000 10000000
theorem rule_202d958cc967_33 (fen : Nat) :
    check_202d958cc967_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_202d958cc967_33 4999999, check_202d958cc967_33 5000000, check_202d958cc967_33 10000000, check_202d958cc967_33 10000001) =
    (false, true, true, false) := by decide

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文
第三十五条　用人单位违反本条例第二十条第二款规定，安排未取得相应职业资格的人员从事技术工种的，由劳动部门予以警告，责令限期改正；逾期未改正的，可以对用人单位处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_7dfff63d680e_35 := inBand 100000 300000
theorem rule_7dfff63d680e_35 (fen : Nat) :
    check_7dfff63d680e_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_7dfff63d680e_35 99999, check_7dfff63d680e_35 100000, check_7dfff63d680e_35 300000, check_7dfff63d680e_35 300001) =
    (false, true, true, false) := by decide

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文
第四十五条　各级人民政府应当建立节约用水奖励制度，对有下列情形之一的单位和个人，予以表彰或者奖励：
（一）重点单位用户实际用水量长期低于用水计划的；
（二）供水企业供水损耗明显低于国家标准的；
（三）在污水、中水回用和海水利用工作中做出显著成绩的；
（四）研究推广节约用水技术、工艺、设备、器具等有突出贡献的；
（五）在节约用水宣传、管理工作中表现突出的；
（六）对严重浪费用水和擅自取水行为予以举报和制止，经查证属实的。
任一情形 · 「各级人民政府应当建立节约用水奖励制度，对有下列情形之一的单位和个人，予以表彰或者奖励：」
-/
def check_cbe905faf8ac_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cbe905faf8ac_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cbe905faf8ac_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cbe905faf8ac_45, and_assoc]
example : (check_cbe905faf8ac_45 false false false false false false, check_cbe905faf8ac_45 false false false false false true, check_cbe905faf8ac_45 true false false false false false) =
    (false, true, true) := by decide

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文
第四十六条　违反本条例有关规定，有下列行为之一的，由水务主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款：
（一）单位用户未按照规定进行水量平衡测试或者报送测试结果的；
（二）供水企业、重点单位用户未按照规定向水务主管部门提供相关资料或者不建立供水、用水和节约用水数据传输系统与共享数据库的；
（三）单位用户未按照规定进行节约用水管理的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_cbe905faf8ac_46 := inBand 1000000 3000000
theorem rule_cbe905faf8ac_46 (fen : Nat) :
    check_cbe905faf8ac_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cbe905faf8ac_46 999999, check_cbe905faf8ac_46 1000000, check_cbe905faf8ac_46 3000000, check_cbe905faf8ac_46 3000001) =
    (false, true, true, false) := by decide

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文
第四十七条　违反本条例有关规定，有下列行为之一的，由水务主管部门责令改正，并处三万元以上五万元以下罚款：
（一）供水企业擅自供水的；
（二）单位用户擅自停止使用已建成的节约用水设施的；
（三）原水供应单位、单位用户、供水企业等单位对供水、用水设施管理维护不当，造成水资源严重浪费的；
（四）供水企业将管网供水漏失率、供水产销差率以及水厂生产自用水比率超过标准的用水计入水价成本的；
（五）单位用户未按照要求采取循环用水、尾水回用等节约用水措施的；
（六）供水企业未按照规定安装用水计量器具、未按照用水计量收费或者实行用水包费制的；
（七）建设单位未按照规划配套建设污水、中水或者海水利用设施的。
任一情形 · 「违反本条例有关规定，有下列行为之一的，由水务主管部门责令改正，并处三万元以上五万元以下罚款：」
-/
def check_cbe905faf8ac_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_cbe905faf8ac_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_cbe905faf8ac_47 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_cbe905faf8ac_47, and_assoc]
example : (check_cbe905faf8ac_47 false false false false false false false, check_cbe905faf8ac_47 false false false false false false true, check_cbe905faf8ac_47 true false false false false false false) =
    (false, true, true) := by decide

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文
第四十八条　违反本条例有关规定，生产、销售或者在生产经营中使用国家和省、市人民政府及其有关部门明令淘汰的工艺、设备或者产品的，由市场监管部门责令停止生产、销售或者使用，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_cbe905faf8ac_48 := inBand 5000000 10000000
theorem rule_cbe905faf8ac_48 (fen : Nat) :
    check_cbe905faf8ac_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cbe905faf8ac_48 4999999, check_cbe905faf8ac_48 5000000, check_cbe905faf8ac_48 10000000, check_cbe905faf8ac_48 10000001) =
    (false, true, true, false) := by decide

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文
第五十条　违反本条例第十四条第一款、第二款和第十六条规定，未标注可回收利用标识、再生品标识或者未注明材料型号的，由主管部门责令限期改正，逾期不改的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b8df6aa54308_50 := inBand 500000 2000000
theorem rule_b8df6aa54308_50 (fen : Nat) :
    check_b8df6aa54308_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b8df6aa54308_50 499999, check_b8df6aa54308_50 500000, check_b8df6aa54308_50 2000000, check_b8df6aa54308_50 2000001) =
    (false, true, true, false) := by decide

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文
第五十二条　违反本条例第二十一条第一款、第二款规定，未经依法设立，擅自回收生产性废旧金属、报废机动车的，由公安机关责令停业整顿，没收违法所得，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b8df6aa54308_52 := inBand 1000000 3000000
theorem rule_b8df6aa54308_52 (fen : Nat) :
    check_b8df6aa54308_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b8df6aa54308_52 999999, check_b8df6aa54308_52 1000000, check_b8df6aa54308_52 3000000, check_b8df6aa54308_52 3000001) =
    (false, true, true, false) := by decide

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文
第五十四条　知道或者应当知道是违法犯罪所得的市政公用设施或者其他物品而回收的，由公安机关按照以下规定处罚：对企业责令停业整顿，并处一万元以上三万元以下罚款；对个人处二千元以上五千元以下罚款。违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b8df6aa54308_54 := inBand 1000000 3000000
theorem rule_b8df6aa54308_54 (fen : Nat) :
    check_b8df6aa54308_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b8df6aa54308_54 999999, check_b8df6aa54308_54 1000000, check_b8df6aa54308_54 3000000, check_b8df6aa54308_54 3000001) =
    (false, true, true, false) := by decide

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文
第五十五条　违反本条例第二十七条规定，对未经加工的废渣，排放单位向综合利用单位收费或者变相收费的，由主管部门责令停止收费行为，没收违法所得，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b8df6aa54308_55 := inBand 500000 1000000
theorem rule_b8df6aa54308_55 (fen : Nat) :
    check_b8df6aa54308_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b8df6aa54308_55 499999, check_b8df6aa54308_55 500000, check_b8df6aa54308_55 1000000, check_b8df6aa54308_55 1000001) =
    (false, true, true, false) := by decide

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文
第十二条　在农产品生产活动中禁止下列行为：
（一）使用国家禁止使用的农药；
（二）使用盐酸克伦特罗、孔雀石绿以及其他被禁止使用的物质作为兽药、饲料和饲料添加剂；
（三）使用假、劣兽药，将人用药品作为兽药使用或者违反规定使用兽药；
（四）对畜禽及其产品灌注泥沙、水或者其他物质；
（五）法律、法规禁止的其他情形。
禁止行为 · 「在农产品生产活动中禁止下列行为：」
-/
def check_cff8faa8eba1_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cff8faa8eba1_12 (x1 x2 x3 x4 x5 : Bool) :
    check_cff8faa8eba1_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cff8faa8eba1_12, and_assoc]
example : (check_cff8faa8eba1_12 false false false false false, check_cff8faa8eba1_12 false false false false true, check_cff8faa8eba1_12 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
