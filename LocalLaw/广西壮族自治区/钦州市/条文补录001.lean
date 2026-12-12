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

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文
第十条　市自然资源主管部门应当按照相关标准规范，在国土空间规划中划定城市绿线，按照法定程序批准后实施。
城市绿线不得擅自调整。因规划调整、城市重大基础设施建设等确需调整的，市自然资源主管部门应当按照原批准程序报批。
调整城市绿线不得降低规划绿地的总量、质量和均衡性。因调整城市绿线减少规划绿地的，市自然资源主管部门应当补足相同类别、相同面积的规划绿地。
城市绿线调整后，市自然资源主管部门应当在十个工作日内将调整结果向市绿化主管部门备案。
工作日数余量 · 「十个工作日内」
-/
def check_e36e2f459f74_10 := remaining .workday 10
theorem rule_e36e2f459f74_10 (used : Nat) :
    (∃ r : Int, check_e36e2f459f74_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e36e2f459f74_10 .workday 9, check_e36e2f459f74_10 .workday 10, check_e36e2f459f74_10 .workday 11, check_e36e2f459f74_10 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文
第二十一条　绿化工程竣工验收合格后，建设单位应当在十个工作日内与绿化管理养护主体办理移交手续，绿化主管部门应当监督做好工程移交。
工作日数余量 · 「十个工作日内」
-/
def check_e36e2f459f74_21 := remaining .workday 10
theorem rule_e36e2f459f74_21 (used : Nat) :
    (∃ r : Int, check_e36e2f459f74_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_e36e2f459f74_21 .workday 9, check_e36e2f459f74_21 .workday 10, check_e36e2f459f74_21 .workday 11, check_e36e2f459f74_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文
第二十七条　在应对不可抗力、突发事件、抢险救灾时需要修剪、砍伐、移植树木或者临时占用绿地的，相关单位或者个人可以先行处理，并及时报告绿化主管部门和绿化管理责任人。砍伐树木、临时占用绿地的，在险情排除后五个工作日内向行政审批主管部门补办有关手续。
工作日数余量 · 「五个工作日内」
-/
def check_e36e2f459f74_27 := remaining .workday 5
theorem rule_e36e2f459f74_27 (used : Nat) :
    (∃ r : Int, check_e36e2f459f74_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_e36e2f459f74_27 .workday 4, check_e36e2f459f74_27 .workday 5, check_e36e2f459f74_27 .workday 6, check_e36e2f459f74_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文
第二十八条　禁止下列损坏绿化以及绿化设施的行为：
（一）擅自借树木作为支撑物或者固定物，攀折、刻划树木，擅自采摘花果，剥损树皮、破坏地被植物、植物根系等；
（二）在绿地内挖沙取土、种菜、用火，倾倒渣土等；
（三）损坏树木支架、护栏、座椅、园灯、建筑小品、给排水设施等绿地内设施；
（四）其他损坏绿化以及绿化设施的行为。
禁止行为 · 「禁止下列损坏绿化以及绿化设施的行为：」
-/
def check_e36e2f459f74_28 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e36e2f459f74_28 (x1 x2 x3 x4 : Bool) :
    check_e36e2f459f74_28 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e36e2f459f74_28, and_assoc]
example : (check_e36e2f459f74_28 false false false false, check_e36e2f459f74_28 false false false true, check_e36e2f459f74_28 true false false false) =
    (false, true, true) := by decide

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文
第三十一条　违反本条例第十八条第二款规定，附属绿化工程未与主体工程同步设计、同步施工、同步验收的，且超过主体工程交付使用后六个月仍未能完成的，由绿化主管部门责令限期改正；逾期未改正的，处以警告、通报批评，可以并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e36e2f459f74_31 := inBand 1000000 5000000
theorem rule_e36e2f459f74_31 (fen : Nat) :
    check_e36e2f459f74_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e36e2f459f74_31 999999, check_e36e2f459f74_31 1000000, check_e36e2f459f74_31 5000000, check_e36e2f459f74_31 5000001) =
    (false, true, true, false) := by decide

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文
第三十二条　违反本条例第二十三条第一款第一项至第三项规定，绿化管理责任人未按照规定履行绿化管理职责的，由绿化主管部门责令限期改正；逾期未改正的，处以警告、通报批评，可以并处两百元以上二千元以下罚款。
罚款区间 · 「两百元以上二千元以下罚款」
-/
def check_e36e2f459f74_32 := inBand 20000 200000
theorem rule_e36e2f459f74_32 (fen : Nat) :
    check_e36e2f459f74_32 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e36e2f459f74_32 19999, check_e36e2f459f74_32 20000, check_e36e2f459f74_32 200000, check_e36e2f459f74_32 200001) =
    (false, true, true, false) := by decide

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文
第三十五条　有本条例第二十八条规定行为之一的，由绿化主管部门责令停止侵害，可以处二百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_e36e2f459f74_35 := inBand 20000 200000
theorem rule_e36e2f459f74_35 (fen : Nat) :
    check_e36e2f459f74_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_e36e2f459f74_35 19999, check_e36e2f459f74_35 20000, check_e36e2f459f74_35 200000, check_e36e2f459f74_35 200001) =
    (false, true, true, false) := by decide

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文
第二十五条　在传统村落保护范围内禁止下列行为：
（一）开山、采石、开矿、取土、填塘等危害传统村落安全、破坏传统格局和传统风貌的行为；
（二）占用传统村落保护发展规划确定保留的林地、耕地、河塘水系、道路等；
（三）修建生产、储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
（四）在公共场所、村落道路、巷道、水域倾倒渣土、垃圾，排放污水，堆存粪便、杂物，丢弃农药、化肥包装物等农业废弃物和畜禽尸体的行为；
（五）法律法规禁止的其他行为。
禁止行为 · 「在传统村落保护范围内禁止下列行为：」
-/
def check_7e4f1afb9755_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7e4f1afb9755_25 (x1 x2 x3 x4 x5 : Bool) :
    check_7e4f1afb9755_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7e4f1afb9755_25, and_assoc]
example : (check_7e4f1afb9755_25 false false false false false, check_7e4f1afb9755_25 false false false false true, check_7e4f1afb9755_25 true false false false false) =
    (false, true, true) := by decide

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文
第三十六条　违反本条例第二十条第二款规定，擅自设置、移动、涂改或者损毁标志牌的，由县（区）住房城乡建设部门责令限期改正；逾期不改正的，处五百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_7e4f1afb9755_36 := inBand 50000 100000
theorem rule_7e4f1afb9755_36 (fen : Nat) :
    check_7e4f1afb9755_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_7e4f1afb9755_36 49999, check_7e4f1afb9755_36 50000, check_7e4f1afb9755_36 100000, check_7e4f1afb9755_36 100001) =
    (false, true, true, false) := by decide

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文
第三十七条　违反本条例第二十一条规定，在传统村落保护范围内设置户外广告、标语牌、指路牌、橱窗等不符合传统村落保护发展规划要求的，由县（区）住房城乡建设部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_7e4f1afb9755_37 := inBand 50000 200000
theorem rule_7e4f1afb9755_37 (fen : Nat) :
    check_7e4f1afb9755_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7e4f1afb9755_37 49999, check_7e4f1afb9755_37 50000, check_7e4f1afb9755_37 200000, check_7e4f1afb9755_37 200001) =
    (false, true, true, false) := by decide

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文
第三十八条　违反本条例第二十六条第一项规定，拆卸传统建筑构件的，由县（区）住房城乡建设部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十六条第二项规定，在传统建筑上刻划、涂污的，由县（区）住房城乡建设部门责令恢复原状或者采取其他补救措施，可以处五十元以上二百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_7e4f1afb9755_38 := inBand 1000000 5000000
theorem rule_7e4f1afb9755_38 (fen : Nat) :
    check_7e4f1afb9755_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7e4f1afb9755_38 999999, check_7e4f1afb9755_38 1000000, check_7e4f1afb9755_38 5000000, check_7e4f1afb9755_38 5000001) =
    (false, true, true, false) := by decide

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文
第四十条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_7e4f1afb9755_40 := reached 20210801
theorem rule_7e4f1afb9755_40 (d : Nat) (h : check_7e4f1afb9755_40 d) (later : Nat) (le : d ≤ later) :
    check_7e4f1afb9755_40 later := reached_later h le
example : ¬ check_7e4f1afb9755_40 20210731 ∧ check_7e4f1afb9755_40 20210801 := by
  unfold check_7e4f1afb9755_40 reached
  decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文
第二十七条　有下列情形之一的，设置部门应当及时调整或者撤除道路停车泊位：
（一）道路交通状况发生变化，道路停车已妨碍行人、车辆正常通行的；
（二）道路需要改建、扩建或者维修、养护的；
（三）周边公共停车场能够满足日常停车需要的；
（四）妨碍市政设施安全运行的；
（五）占用堵塞消防通道、消防车登高操作场地、安全出口、疏散通道，或者妨碍消防设施正常使用的；
（六）影响建筑物防火防烟分区发挥功能的；
（七）其他应当调整或者撤除的情形。
任一情形 · 「有下列情形之一的，设置部门应当及时调整或者撤除道路停车泊位：」
-/
def check_4110ab6fce75_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_4110ab6fce75_27 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_4110ab6fce75_27 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_4110ab6fce75_27, and_assoc]
example : (check_4110ab6fce75_27 false false false false false false false, check_4110ab6fce75_27 false false false false false false true, check_4110ab6fce75_27 true false false false false false false) =
    (false, true, true) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文
第三十六条　违反本条例第二十九条第二款规定，在免费道路车行道停车泊位上车辆持续停放时间超过四十八小时的，由公安机关交通管理部门对机动车所有人或者驾驶人处二十元以上二百元以下罚款，对非机动车所有人或者驾驶人处五元以上五十元以下罚款，可以将该车辆拖移至不妨碍交通的地点或者指定地点停放，并及时告知车辆所有人或者驾驶人申领。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_4110ab6fce75_36 := inBand 2000 20000
theorem rule_4110ab6fce75_36 (fen : Nat) :
    check_4110ab6fce75_36 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_4110ab6fce75_36 1999, check_4110ab6fce75_36 2000, check_4110ab6fce75_36 20000, check_4110ab6fce75_36 20001) =
    (false, true, true, false) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文
第三十七条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_4110ab6fce75_37 := reached 20231001
theorem rule_4110ab6fce75_37 (d : Nat) (h : check_4110ab6fce75_37 d) (later : Nat) (le : d ≤ later) :
    check_4110ab6fce75_37 later := reached_later h le
example : ¬ check_4110ab6fce75_37 20230930 ∧ check_4110ab6fce75_37 20231001 := by
  unfold check_4110ab6fce75_37 reached
  decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文
第十一条　自然资源部门对农贸市场建设项目进行规划核实时，应当邀请市场监督管理、商务等部门，共同核查农贸市场执行建设标准和规划条件的情况。市场监督管理、商务等部门应当在现场规划核实后一个工作日内，将核查意见反馈自然资源部门。
工作日数余量 · 「一个工作日内」
-/
def check_9e8259f8f749_11 := remaining .workday 1
theorem rule_9e8259f8f749_11 (used : Nat) :
    (∃ r : Int, check_9e8259f8f749_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_9e8259f8f749_11 .workday 0, check_9e8259f8f749_11 .workday 1, check_9e8259f8f749_11 .workday 2, check_9e8259f8f749_11 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文
第二十六条　开办者违反本条例第十五条、第十六条规定，有下列情形之一的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款：
（一）违反第十五条第一项规定，未建立或者落实食品安全管理制度的；
（二）违反第十五条第二项规定，未查验并留存经营者的证照信息、食品合格证明、产地证明或者购货凭证等的；
（三）违反第十五条第四项规定，未规范设置商品分类经营区域、市场摊位，或者未实行生熟分开、干湿分离的；
（四）违反第十六条第一项规定，未按照规定配备或者培训食品安全管理人员、食品安全专业技术人员的；
（五）违反第十六条第二项规定，未制定食品安全事故处置预案的；
（六）违反第十六条第三项规定，未如实记录或者及时更新食品经营者的身份信息、联系方式以及食用农产品的主要品种、进货渠道、产地证明或者购货凭证、合格证明等信息，或者信息保存期限少于食品经营者停止经营之日起六个月的；
（七）违反第十六条第四项规定，未按照规定完成蔬菜农药残留、肉类兽药残留等食品安全检测的，未经抽样检验或者快速检测合格，允许无产地证明或者购货凭证、合格证明文件的食用农产品入场销售的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_9e8259f8f749_26 := inBand 500000 3000000
theorem rule_9e8259f8f749_26 (fen : Nat) :
    check_9e8259f8f749_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9e8259f8f749_26 499999, check_9e8259f8f749_26 500000, check_9e8259f8f749_26 3000000, check_9e8259f8f749_26 3000001) =
    (false, true, true, false) := by decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文
第二十七条　开办者违反本条例第十五条第八项规定，未规范农贸市场车辆停放秩序，对违反规定停放车辆等行为不予以劝阻、制止的，由市场监督管理部门责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_9e8259f8f749_27 := inBand 10000 100000
theorem rule_9e8259f8f749_27 (fen : Nat) :
    check_9e8259f8f749_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9e8259f8f749_27 9999, check_9e8259f8f749_27 10000, check_9e8259f8f749_27 100000, check_9e8259f8f749_27 100001) =
    (false, true, true, false) := by decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文
第二十八条　开办者违反本条例第十八条规定情形的，依照下列规定处罚：
（一）违反第一项规定，活禽经营场所不具备动物防疫条件，或者未实行存放区、宰杀区、售卖区分区域物理隔离管理的，由农业农村部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款；
（二）违反第二项规定，未指定人员负责病媒生物预防控制工作或者未完善和落实防范、消除病媒生物的制度和措施的，由卫生健康部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_9e8259f8f749_28 := inBand 300000 3000000
theorem rule_9e8259f8f749_28 (fen : Nat) :
    check_9e8259f8f749_28 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_9e8259f8f749_28 299999, check_9e8259f8f749_28 300000, check_9e8259f8f749_28 3000000, check_9e8259f8f749_28 3000001) =
    (false, true, true, false) := by decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文
第二十九条　开办者违反本条例第二十条规定，未及时维修、维护农贸市场内的通风、采光、给排水、消防、供电、卫生、停车等基础设施，保持其正常使用的，由市场监督管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9e8259f8f749_29 := inBand 100000 1000000
theorem rule_9e8259f8f749_29 (fen : Nat) :
    check_9e8259f8f749_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9e8259f8f749_29 99999, check_9e8259f8f749_29 100000, check_9e8259f8f749_29 1000000, check_9e8259f8f749_29 1000001) =
    (false, true, true, false) := by decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文
第三十条　经营者违反本条例第二十一条规定情形的，由市场监督管理部门依照下列规定处罚：
（一）违反第七项规定，未在划定的区域内经营或者占道经营、扩摊经营、流动经营的，责令限期改正；逾期不改正的，处五十元以上二百元以下罚款；
（二）违反第八项规定，在农贸市场内乱泼乱倒或者乱扔垃圾的，责令立即改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_9e8259f8f749_30 := inBand 5000 20000
theorem rule_9e8259f8f749_30 (fen : Nat) :
    check_9e8259f8f749_30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9e8259f8f749_30 4999, check_9e8259f8f749_30 5000, check_9e8259f8f749_30 20000, check_9e8259f8f749_30 20001) =
    (false, true, true, false) := by decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文
第三十一条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_9e8259f8f749_31 := reached 20221001
theorem rule_9e8259f8f749_31 (d : Nat) (h : check_9e8259f8f749_31 d) (later : Nat) (le : d ≤ later) :
    check_9e8259f8f749_31 later := reached_later h le
example : ¬ check_9e8259f8f749_31 20220930 ∧ check_9e8259f8f749_31 20221001 := by
  unfold check_9e8259f8f749_31 reached
  decide

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文
第二十条　在坭兴陶土资源保护区内禁止下列行为：
（一）擅自开采坭兴陶土；
（二）故意损毁坭兴陶土资源保护区标志；
（三）擅自建设建（构）筑物；
（四）随意堆放固体废弃物或者排放污水等污染坭兴陶土资源的行为；
（五）其他破坏坭兴陶土资源的行为。
禁止行为 · 「在坭兴陶土资源保护区内禁止下列行为：」
-/
def check_5dae1cc927b7_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5dae1cc927b7_20 (x1 x2 x3 x4 x5 : Bool) :
    check_5dae1cc927b7_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5dae1cc927b7_20, and_assoc]
example : (check_5dae1cc927b7_20 false false false false false, check_5dae1cc927b7_20 false false false false true, check_5dae1cc927b7_20 true false false false false) =
    (false, true, true) := by decide

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文
第二十八条　违反本条例第二十条第一项的规定，未取得采矿许可证，擅自开采坭兴陶土的，由市、县（区）人民政府国土资源主管部门按照管理权限责令停止开采、赔偿损失，没收采出的坭兴陶土和违法所得，可以并处二千元以上十万元以下的罚款；对违法开采矿产资源的采矿设备，责令限期拆除。
罚款区间 · 「二千元以上十万元以下的罚款」
-/
def check_5dae1cc927b7_28 := inBand 200000 10000000
theorem rule_5dae1cc927b7_28 (fen : Nat) :
    check_5dae1cc927b7_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 9800000 :=
  offset_iff 200000 10000000 fen (by decide)
example : (check_5dae1cc927b7_28 199999, check_5dae1cc927b7_28 200000, check_5dae1cc927b7_28 10000000, check_5dae1cc927b7_28 10000001) =
    (false, true, true, false) := by decide

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文
第二十九条　违反本条例第二十条第四项的规定，随意堆放固体废弃物或者排放污水等，造成坭兴陶土资源污染的，由市、县（区）人民政府环境保护主管部门按照管理权限处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_5dae1cc927b7_29 := inBand 200000 2000000
theorem rule_5dae1cc927b7_29 (fen : Nat) :
    check_5dae1cc927b7_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_5dae1cc927b7_29 199999, check_5dae1cc927b7_29 200000, check_5dae1cc927b7_29 2000000, check_5dae1cc927b7_29 2000001) =
    (false, true, true, false) := by decide

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文
第三十三条　本条例自2017年10月1日起施行。
施行日 · 「本条例自2017年10月1日起施行。」
-/
def check_5dae1cc927b7_33 := reached 20171001
theorem rule_5dae1cc927b7_33 (d : Nat) (h : check_5dae1cc927b7_33 d) (later : Nat) (le : d ≤ later) :
    check_5dae1cc927b7_33 later := reached_later h le
example : ¬ check_5dae1cc927b7_33 20170930 ∧ check_5dae1cc927b7_33 20171001 := by
  unfold check_5dae1cc927b7_33 reached
  decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第六条　个人饲养犬只的，每户不得超过二只。准养的犬只繁殖幼犬的，养犬人应当自幼犬出生之日起九十日内，自行妥善处理超过限养数量的犬只。
本规定适用范围内禁止饲养危险犬只。危险犬只的品种名录和标准，由市公安机关会同市农业农村部门确定并向社会公布。
日数余量 · 「自幼犬出生之日起九十日内」
-/
def check_ac45902f3a66_6 := remaining .day 90
theorem rule_ac45902f3a66_6 (used : Nat) :
    (∃ r : Int, check_ac45902f3a66_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_ac45902f3a66_6 .day 89, check_ac45902f3a66_6 .day 90, check_ac45902f3a66_6 .day 91, check_ac45902f3a66_6 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第九条　本市依法对饲养的犬只实施狂犬病全面免疫。养犬人应当在下列期限内，携带犬只到动物诊疗机构进行狂犬病免疫接种：
（一）幼犬自出生满九十日起十五日内；
（二）已经免疫的犬只在免疫有效期届满前；
（三）其他未实施狂犬病免疫接种的犬只，自养犬人取得犬只之日起十五日内。
农业农村部门应当按照合理布局、方便接种的原则设置狂犬病免疫点，并向社会公布。
日数余量 · 「自养犬人取得犬只之日起十五日内」
-/
def check_ac45902f3a66_9 := remaining .day 15
theorem rule_ac45902f3a66_9 (used : Nat) :
    (∃ r : Int, check_ac45902f3a66_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ac45902f3a66_9 .day 14, check_ac45902f3a66_9 .day 15, check_ac45902f3a66_9 .day 16, check_ac45902f3a66_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第十条　养犬人应当自取得犬只免疫证明之日起十五日内，向所在县（区）公安机关申请办理养犬登记。未经登记，不得饲养犬只。
县（区）公安机关应当自收到养犬登记申请之日起五个工作日内进行审核。符合条件的，予以登记，并发放养犬登记证和犬牌；对不符合条件的，不予登记并说明理由。
日数余量 · 「自取得犬只免疫证明之日起十五日内」
-/
def check_ac45902f3a66_10 := remaining .day 15
theorem rule_ac45902f3a66_10 (used : Nat) :
    (∃ r : Int, check_ac45902f3a66_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ac45902f3a66_10 .day 14, check_ac45902f3a66_10 .day 15, check_ac45902f3a66_10 .day 16, check_ac45902f3a66_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第十一条　养犬登记证有效期根据犬只狂犬病免疫有效期确定。养犬人应当在养犬登记证有效期届满前三十日内，持犬只免疫证明等申请办理养犬续期登记。未办理的，注销养犬登记证。
养犬登记证、犬牌遗失或者损毁的，养犬人应当自遗失或者损毁之日起十五日内申请补办。
日数余量 · 「自遗失或者损毁之日起十五日内」
-/
def check_ac45902f3a66_11 := remaining .day 15
theorem rule_ac45902f3a66_11 (used : Nat) :
    (∃ r : Int, check_ac45902f3a66_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ac45902f3a66_11 .day 14, check_ac45902f3a66_11 .day 15, check_ac45902f3a66_11 .day 16, check_ac45902f3a66_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第十二条　有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，向公安机关申请办理变更或者注销登记：
（一）养犬人、养犬人居所变更的；
（二）犬只死亡、失踪的；
（三）将犬只转让、赠与他人或者送交犬只收容救助场所的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，向公安机关申请办理变更或者注销登记：」
-/
def check_ac45902f3a66_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ac45902f3a66_12 (x1 x2 x3 x4 : Bool) :
    check_ac45902f3a66_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ac45902f3a66_12, and_assoc]
example : (check_ac45902f3a66_12 false false false false, check_ac45902f3a66_12 false false false true, check_ac45902f3a66_12 true false false false) =
    (false, true, true) := by decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第二十条　违反本规定第六条第一款规定，超过限养数量饲养犬只，由公安机关责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
违反本规定第七条规定，在禁止养犬区域内饲养犬只的，由公安机关责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_ac45902f3a66_20 := inBand 10000 100000
theorem rule_ac45902f3a66_20 (fen : Nat) :
    check_ac45902f3a66_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_ac45902f3a66_20 9999, check_ac45902f3a66_20 10000, check_ac45902f3a66_20 100000, check_ac45902f3a66_20 100001) =
    (false, true, true, false) := by decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第二十一条　违反本规定第十条第一款、第十一条第一款规定，未经登记养犬，或者不办理养犬续期登记继续养犬的，由公安机关责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ac45902f3a66_21 := inBand 20000 100000
theorem rule_ac45902f3a66_21 (fen : Nat) :
    check_ac45902f3a66_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ac45902f3a66_21 19999, check_ac45902f3a66_21 20000, check_ac45902f3a66_21 100000, check_ac45902f3a66_21 100001) =
    (false, true, true, false) := by decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第二十二条　违反本规定第十五条规定，虐待、遗弃所饲养的犬只的，由公安机关处以警告；情节恶劣或者造成严重后果的，处二百元以上五百元以下的罚款。虐待、遗弃犬只被行政处罚两次以上的，三年内不予办理养犬登记。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_ac45902f3a66_22 := inBand 20000 50000
theorem rule_ac45902f3a66_22 (fen : Nat) :
    check_ac45902f3a66_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ac45902f3a66_22 19999, check_ac45902f3a66_22 20000, check_ac45902f3a66_22 50000, check_ac45902f3a66_22 50001) =
    (false, true, true, false) := by decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第二十三条　违反本规定第十六条第一项、第三项规定，未由完全民事行为能力人使用长度不超过1.5米的犬绳（链）牵引或者将犬只装入犬笼（袋），在公共楼道、电梯以及其他狭窄空间或者人员密集场所未为犬只佩戴嘴套、爪套，未怀抱犬只或者采取其他安全措施的，由公安机关责令改正；拒不改正的，处以警告，或者处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_ac45902f3a66_23 := inBand 10000 50000
theorem rule_ac45902f3a66_23 (fen : Nat) :
    check_ac45902f3a66_23 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_ac45902f3a66_23 9999, check_ac45902f3a66_23 10000, check_ac45902f3a66_23 50000, check_ac45902f3a66_23 50001) =
    (false, true, true, false) := by decide

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文
第二十四条　违反本规定第十七条第一款规定，不听劝阻，携带犬只强行进入禁入区域、场所的，由公安机关责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_ac45902f3a66_24 := inBand 10000 100000
theorem rule_ac45902f3a66_24 (fen : Nat) :
    check_ac45902f3a66_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_ac45902f3a66_24 9999, check_ac45902f3a66_24 10000, check_ac45902f3a66_24 100000, check_ac45902f3a66_24 100001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第三十九条　违反本条例第十条规定，城市市容和环境卫生责任区的责任人有下列行为之一的，责令限期改正；逾期不改正的，对个人处五十元以上二百元以下罚款，对单位处一百元以上一千元以下罚款：
（一）未按照规定配备环境卫生设施，并保持完好的；
（二）未保持责任区内整洁的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b837ab368e97_39 := inBand 5000 20000
theorem rule_b837ab368e97_39 (fen : Nat) :
    check_b837ab368e97_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b837ab368e97_39 4999, check_b837ab368e97_39 5000, check_b837ab368e97_39 20000, check_b837ab368e97_39 20001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第四十条　违反本条例第十一条规定，在城市建（构）筑物、地面或者杆柱、线缆、护栏、路牌、变压器等设施上刻画、涂写以及擅自张挂、张贴宣传品的，责令限期清除、恢复原状，可以并处警告或者五十元以上五百元以下罚款。组织他人从事上述行为的，处一千元以上一万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_b837ab368e97_40 := inBand 5000 50000
theorem rule_b837ab368e97_40 (fen : Nat) :
    check_b837ab368e97_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_b837ab368e97_40 4999, check_b837ab368e97_40 5000, check_b837ab368e97_40 50000, check_b837ab368e97_40 50001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第四十一条　违反本条例第十二条规定，擅自在城市道路路缘、隔离带以及人行道上修建固定的斜坡、路阶的，由市政工程行政主管部门责令限期改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b837ab368e97_41 := inBand 20000 50000
theorem rule_b837ab368e97_41 (fen : Nat) :
    check_b837ab368e97_41 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b837ab368e97_41 19999, check_b837ab368e97_41 20000, check_b837ab368e97_41 50000, check_b837ab368e97_41 50001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第四十二条　违反本条例第十三条规定，有下列行为之一的，责令限期改正；逾期不改正的，处二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）窨井盖、渠盖出现破损、移位或者丢失，所有权人或者管理人发现或者接到报告、通知后，未及时采取设置警示标志、护栏等临时性防护措施，或者未在二十四小时内予以修复、正位或者补缺的；
（二）损坏、移位、挪用设置在城市道路和其他公共场所上的窨井盖、渠盖的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b837ab368e97_42 := inBand 200000 2000000
theorem rule_b837ab368e97_42 (fen : Nat) :
    check_b837ab368e97_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b837ab368e97_42 199999, check_b837ab368e97_42 200000, check_b837ab368e97_42 2000000, check_b837ab368e97_42 2000001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第四十三条　违反本条例第十四条第一款规定，设在城市道路和其他公共场所上的各类管、线、杆、箱、亭、体育健身器械、城市雕塑等设施，出现缺损、废弃，所有权人或者管理人未及时清理、修复或者更换的，责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
违反本条例第十四条第二款规定，在城市道路和其他公共场所设施上晾晒、吊挂物品的，责令立即改正；拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_b837ab368e97_43 := inBand 20000 200000
theorem rule_b837ab368e97_43 (fen : Nat) :
    check_b837ab368e97_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_b837ab368e97_43 19999, check_b837ab368e97_43 20000, check_b837ab368e97_43 200000, check_b837ab368e97_43 200001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第四十四条　违反本条例第十五条第一款规定，擅自占用城市道路、桥梁、广场以及其他公共场所从事摆卖、加工、修配、餐饮、表演、促销、废旧物品回收以及车辆清洗、维修、出租、销售等经营活动的，责令立即改正；拒不改正的，可以扣押经营的物品和与违法行为有关的工具，处五十元以上五百元以下罚款。
违反本条例第十五条第二款规定，重点整治区域、城市广场周边和市、县（区）人民政府规定的主要街道两侧的店铺经营者超出门（窗）经营、作业、展示商品或者摆放广告牌、灯箱的，责令立即改正；拒不改正的，可以扣押经营物品和与违法行为有关的工具，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_b837ab368e97_44 := inBand 5000 50000
theorem rule_b837ab368e97_44 (fen : Nat) :
    check_b837ab368e97_44 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_b837ab368e97_44 4999, check_b837ab368e97_44 5000, check_b837ab368e97_44 50000, check_b837ab368e97_44 50001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第四十五条　违反本条例第十七条第一款规定，在城市道路运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒或者施工车辆轮胎带泥驶入城市道路，造成城市道路污染的，可以扣押车辆，责令立即清除，并按照污染道路面积每平方米处十五元以上四十元以下罚款。当事人拒不清除或者不能清除的，可以依法代为清除，所需费用由当事人承担。在城市道路运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆未按照规定路线运输的，责令立即改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上路行驶。
违反本条例第十七条第二款规定，运输建筑垃圾的车辆未随车携带建筑垃圾处置核准文件的，处二百元以下罚款；未按照规定时间行驶的，处每车次五百元以上五千元以下罚款。
罚款区间 · 「十五元以上四十元以下罚款」
-/
def check_b837ab368e97_45 := inBand 1500 4000
theorem rule_b837ab368e97_45 (fen : Nat) :
    check_b837ab368e97_45 fen = true ↔ 1500 ≤ fen ∧ fen - 1500 ≤ 2500 :=
  offset_iff 1500 4000 fen (by decide)
example : (check_b837ab368e97_45 1499, check_b837ab368e97_45 1500, check_b837ab368e97_45 4000, check_b837ab368e97_45 4001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第四十六条　违反本条例第十八条规定，户外广告、标语牌、指路牌、画廊、橱窗等户外设施出现破损、污浊、腐蚀、陈旧或者图案、文字出现错漏、灯光断亮，经营管理者未及时修复、清洗、更换的，责令限期改正；逾期不改正的，依法组织强制拆除；对经营管理者处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b837ab368e97_46 := inBand 50000 200000
theorem rule_b837ab368e97_46 (fen : Nat) :
    check_b837ab368e97_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b837ab368e97_46 49999, check_b837ab368e97_46 50000, check_b837ab368e97_46 200000, check_b837ab368e97_46 200001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第四十七条　违反本条例第十九条规定，道路照明设施出现故障或者残缺，所有权人或者经营管理者未及时修复或者更换的，责令限期改正；逾期不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b837ab368e97_47 := inBand 20000 100000
theorem rule_b837ab368e97_47 (fen : Nat) :
    check_b837ab368e97_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b837ab368e97_47 19999, check_b837ab368e97_47 20000, check_b837ab368e97_47 100000, check_b837ab368e97_47 100001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第四十八条　违反本条例第二十条规定，由公安机关交通管理部门、市容和环境卫生行政主管部门按照法定职权责令改正，并按照以下规定进行处罚：
（一）车辆未在停放区域停放或者无序停放的，对非机动车辆所有人或者使用人处二十元以下罚款，对机动车辆所有人或者使用人处二百元以下罚款；
（二）擅自设置、占用、撤除公共停车泊位的，处五百元以上二千元以下罚款；
（三）在公共停车泊位上设置路障、锥筒、地锁等阻碍车辆停放的设施的，处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b837ab368e97_48 := inBand 50000 200000
theorem rule_b837ab368e97_48 (fen : Nat) :
    check_b837ab368e97_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b837ab368e97_48 49999, check_b837ab368e97_48 50000, check_b837ab368e97_48 200000, check_b837ab368e97_48 200001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第四十九条　违反本条例第二十一条第一项规定，擅自在海滩上摆卖、兜售、悬挂物品的，可以扣押物品和与违法行为有关的工具，可以处二百元以上二千元以下罚款。
违反本条例第二十一条第二项规定，擅自在海滩堆放物料或者其他物品的，责令限期搬离；逾期不搬离的，按占用面积每平方米处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_b837ab368e97_49 := inBand 20000 200000
theorem rule_b837ab368e97_49 (fen : Nat) :
    check_b837ab368e97_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_b837ab368e97_49 19999, check_b837ab368e97_49 20000, check_b837ab368e97_49 200000, check_b837ab368e97_49 200001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第五十条　违反本条例第二十六条规定，擅自移动垃圾收集容器等公共环境卫生设施的，责令立即改正；拒不改正的，处一百元以上五百元以下罚款。损坏垃圾收集容器等公共环境卫生设施的，责令恢复原状，可以处一百元以上一千元以下罚款；不能恢复原状的，由违法行为人依法承担赔偿责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_b837ab368e97_50 := inBand 10000 50000
theorem rule_b837ab368e97_50 (fen : Nat) :
    check_b837ab368e97_50 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_b837ab368e97_50 9999, check_b837ab368e97_50 10000, check_b837ab368e97_50 50000, check_b837ab368e97_50 50001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第五十一条　违反本条例第二十八条第二款规定，将大件垃圾投放至一般生活垃圾投放点或者随意丢弃路边、公共绿地等公共场地以及其他隐蔽位置的，责令停止违法行为，限期改正，对个人处二百元以上五百元以下罚款，对单位处五千元以上五万元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_b837ab368e97_51 := inBand 20000 50000
theorem rule_b837ab368e97_51 (fen : Nat) :
    check_b837ab368e97_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b837ab368e97_51 19999, check_b837ab368e97_51 20000, check_b837ab368e97_51 50000, check_b837ab368e97_51 50001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第五十二条　违反本条例第二十九条第一项、第二项规定，随地吐痰、便溺，乱扔口香糖残渣、瓜果皮核、纸屑、一次性餐具、塑料袋、食品包装物和烟头等废弃物的，除责令纠正违法行为、采取补救措施外，可以并处五十元以上二百元以下罚款。
违反本条例第二十九条规定，有下列行为之一的，责令立即改正；拒不改正的，处二百元以上一千元以下罚款：
（一）乱倒生活垃圾、污水，乱扔动物尸体的；
（二）从建（构）筑物向外泼撒液体、抛掷废弃物的；
（三）在城市道路、绿地、广场、垃圾收集器内焚烧树叶、垃圾或者其他废弃物的；
（四）向道路、下水道、花坛、绿化带、雨水管道、窨井等扫入或者倾倒生活垃圾的；
（五）在道路两旁遗留清掏下水道产生的污泥，维修、更换供电、通讯等设施产生的废弃物的；
（六）在街道上屠宰禽畜，加工肉类、水产品等的；
（七）在城市公共景观水系进行影响城市环境卫生的冲洗行为的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b837ab368e97_52 := inBand 5000 20000
theorem rule_b837ab368e97_52 (fen : Nat) :
    check_b837ab368e97_52 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b837ab368e97_52 4999, check_b837ab368e97_52 5000, check_b837ab368e97_52 20000, check_b837ab368e97_52 20001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第五十三条　违反本条例第三十条规定，从事废旧物品回收，车辆清洗、维修，餐饮等经营活动的单位和个人倾倒和排放污泥、污水、废油、餐饮废水等废弃物污染路面和公共场地的，责令限期改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b837ab368e97_53 := inBand 20000 100000
theorem rule_b837ab368e97_53 (fen : Nat) :
    check_b837ab368e97_53 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b837ab368e97_53 19999, check_b837ab368e97_53 20000, check_b837ab368e97_53 100000, check_b837ab368e97_53 100001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第五十五条　违反本条例第三十三条规定，封堵、改变专用烟道或者直接向大气、城市地下管道排放油烟的，责令改正，处二千元以上二万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b837ab368e97_55 := inBand 200000 2000000
theorem rule_b837ab368e97_55 (fen : Nat) :
    check_b837ab368e97_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b837ab368e97_55 199999, check_b837ab368e97_55 200000, check_b837ab368e97_55 2000000, check_b837ab368e97_55 2000001) =
    (false, true, true, false) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第五十六条　违反本条例第三十四条规定，向城市水域、干渠丢弃动物尸体的，责令改正，禽类每只处五十元以上二百元以下罚款，畜类每头处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_b837ab368e97_56 := inBand 5000 20000
theorem rule_b837ab368e97_56 (fen : Nat) :
    check_b837ab368e97_56 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_b837ab368e97_56 4999, check_b837ab368e97_56 5000, check_b837ab368e97_56 20000, check_b837ab368e97_56 20001) =
    (false, true, true, false) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文
第三十四条　向常务委员会提出的法规案，需先交有关的专门委员会审议的，有关的专门委员会应当在交办之日起六十日内完成审议，并提出报告。
列入常务委员会会议议程的法规案，专门委员会审议后提出审议意见，印发常务委员会会议。审议报告的内容应当包括制定该地方性法规的必要性，法规草案的可行性，有关方面在主要问题上的不同意见，有无执法主体和职责权限划分等未能协调一致的问题，有无需要研究的重大问题，本委员会对法规案是否列入常务委员会会议议程的意见。
日数余量 · 「六十日内」
-/
def check_43791976b6d3_34 := remaining .day 60
theorem rule_43791976b6d3_34 (used : Nat) :
    (∃ r : Int, check_43791976b6d3_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_43791976b6d3_34 .day 59, check_43791976b6d3_34 .day 60, check_43791976b6d3_34 .day 61, check_43791976b6d3_34 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文
第五十一条　市人民代表大会及其常务委员会通过的地方性法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准后施行。
报请批准地方性法规的书面报告、地方性法规文本及其说明、有关资料的准备和报送工作，由常务委员会法制工作机构负责。
日数余量 · 「自通过之日起三十日内」
-/
def check_43791976b6d3_51 := remaining .day 30
theorem rule_43791976b6d3_51 (used : Nat) :
    (∃ r : Int, check_43791976b6d3_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_43791976b6d3_51 .day 29, check_43791976b6d3_51 .day 30, check_43791976b6d3_51 .day 31, check_43791976b6d3_51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文
第六十六条　市人民政府制定规章的程序按照国务院有关规定执行。
市人民政府制定的规章应当自公布之日起三十日内报国务院和市人民代表大会常务委员会备案，同时报自治区人民代表大会常务委员会和自治区人民政府备案。
市人民代表大会常务委员会对市人民政府报送备案的规章，应当按照国家和自治区的有关规定进行审查。
日数余量 · 「自公布之日起三十日内」
-/
def check_43791976b6d3_66 := remaining .day 30
theorem rule_43791976b6d3_66 (used : Nat) :
    (∃ r : Int, check_43791976b6d3_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_43791976b6d3_66 .day 29, check_43791976b6d3_66 .day 30, check_43791976b6d3_66 .day 31, check_43791976b6d3_66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文
第二十二条　绩效管理工作机构负责对考核评分、满意度评价、创先争优审核等进行汇总，形成初步考评结果并反馈至责任单位，同时告知申请复核的权利和时限。
责任单位有异议的，应当自收到初步考评结果反馈之日起五个工作日内申请复核。绩效管理工作机构收到申请后应当及时组织复核，并在十五个工作日内形成复核意见。
工作日数余量 · 「自收到初步考评结果反馈之日起五个工作日内」
-/
def check_92d9d18e5196_22 := remaining .workday 5
theorem rule_92d9d18e5196_22 (used : Nat) :
    (∃ r : Int, check_92d9d18e5196_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_92d9d18e5196_22 .workday 4, check_92d9d18e5196_22 .workday 5, check_92d9d18e5196_22 .workday 6, check_92d9d18e5196_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文
第三十一条　责任单位在绩效管理中有下列情形之一的，由主管机关或者其他相关机关责令改正，对负有责任的领导人员和直接责任人员，按照管理权限依法处理：
（一）工作效率低下，服务质量差，群众反映强烈的；
（二）履行职责不力，失职失责，无正当理由未能完成绩效目标的；
（三）弄虚作假的。
任一情形 · 「责任单位在绩效管理中有下列情形之一的，由主管机关或者其他相关机关责令改正，对负有责任的领导人员和直接责任人员，按照管理权限依法处理：」
-/
def check_92d9d18e5196_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_92d9d18e5196_31 (x1 x2 x3 : Bool) :
    check_92d9d18e5196_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_92d9d18e5196_31, and_assoc]
example : (check_92d9d18e5196_31 false false false, check_92d9d18e5196_31 false false true, check_92d9d18e5196_31 true false false) =
    (false, true, true) := by decide

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文
第三十二条　绩效管理工作机构、考评单位及其工作人员在绩效管理中有下列情形之一的，由主管机关或者其他相关机关按照管理权限依法处理：
（一）不作为、慢作为、乱作为，严重影响绩效管理工作部署落实的；
（二）徇私舞弊或者滥用职权的；
（三）在处理绩效管理方面的申诉或者投诉中失职，造成严重后果或者恶劣影响的；
（四）有其他失职、渎职行为的。
任一情形 · 「绩效管理工作机构、考评单位及其工作人员在绩效管理中有下列情形之一的，由主管机关或者其他相关机关按照管理权限依法处理：」
-/
def check_92d9d18e5196_32 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_92d9d18e5196_32 (x1 x2 x3 x4 : Bool) :
    check_92d9d18e5196_32 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_92d9d18e5196_32, and_assoc]
example : (check_92d9d18e5196_32 false false false false, check_92d9d18e5196_32 false false false true, check_92d9d18e5196_32 true false false false) =
    (false, true, true) := by decide

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文
第三十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_92d9d18e5196_34 := reached 20240101
theorem rule_92d9d18e5196_34 (d : Nat) (h : check_92d9d18e5196_34 d) (later : Nat) (le : d ≤ later) :
    check_92d9d18e5196_34 later := reached_later h le
example : ¬ check_92d9d18e5196_34 20231231 ∧ check_92d9d18e5196_34 20240101 := by
  unfold check_92d9d18e5196_34 reached
  decide

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文
第十三条　在青年水闸东西干渠管理范围内禁止下列行为：
（一）擅自改变渠道走向、截断渠道、覆盖渠道，破坏、侵占、毁损堤坝、灌溉渠系及附属设施；
（二）擅自搭建构筑物、筑坝拦汊、挖渠破闸、挖堤扒口；
（三）倾倒、堆放、掩埋垃圾、渣土和废弃物，排放污水、污染物；
（四）清洗有毒、有污染的车辆和物品；
（五）饲养家禽家畜；
（六）游泳；
（七）法律、法规规定的其他禁止行为。
禁止行为 · 「在青年水闸东西干渠管理范围内禁止下列行为：」
-/
def check_47ceeebc13d5_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_47ceeebc13d5_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_47ceeebc13d5_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_47ceeebc13d5_13, and_assoc]
example : (check_47ceeebc13d5_13 false false false false false false false, check_47ceeebc13d5_13 false false false false false false true, check_47ceeebc13d5_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文
第二十八条　违反本条例第十二条的规定，擅自移动、拆除、毁损公告牌、安全护栏和警示标志等设施的，由城市管理主管部门责令停止违法行为，采取补救措施，处三百元以上三千元以下的罚款。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def check_47ceeebc13d5_28 := inBand 30000 300000
theorem rule_47ceeebc13d5_28 (fen : Nat) :
    check_47ceeebc13d5_28 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_47ceeebc13d5_28 29999, check_47ceeebc13d5_28 30000, check_47ceeebc13d5_28 300000, check_47ceeebc13d5_28 300001) =
    (false, true, true, false) := by decide

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文
第三十条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_47ceeebc13d5_30 := reached 20210101
theorem rule_47ceeebc13d5_30 (d : Nat) (h : check_47ceeebc13d5_30 d) (later : Nat) (le : d ≤ later) :
    check_47ceeebc13d5_30 later := reached_later h le
example : ¬ check_47ceeebc13d5_30 20201231 ∧ check_47ceeebc13d5_30 20210101 := by
  unfold check_47ceeebc13d5_30 reached
  decide

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文
第十五条　在饮用水水源调水工程管理范围内，除遵守法律、法规的规定外，还禁止下列行为：
（一）擅自开沟、挖塘；
（二）围垦养殖、填塞围堰；
（三）网箱养殖，投肥、投粪进行水产养殖；
（四）擅自采伐或者破坏水源涵养林、护岸林以及其他植被；
（五）在地下输水管道、暗渠管理范围内擅自搭建构筑物；
（六）在穿越河道的输水工程管理范围内擅自拦河筑坝、采砂；
（七）擅自钻探；
（八）其他影响饮用水水源调水工程运行、危害饮用水水源调水工程安全和污染饮用水水源调水水质的行为。
禁止行为 · 「在饮用水水源调水工程管理范围内，除遵守法律、法规的规定外，还禁止下列行为：」
-/
def check_6f5d7de4f754_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6f5d7de4f754_15 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6f5d7de4f754_15 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6f5d7de4f754_15, and_assoc]
example : (check_6f5d7de4f754_15 false false false false false false false false, check_6f5d7de4f754_15 false false false false false false false true, check_6f5d7de4f754_15 true false false false false false false false) =
    (false, true, true) := by decide

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文
第三十一条　违反本条例第十五条的规定，有下列行为之一的，由水行政主管部门责令停止违法行为，采取补救措施，处以罚款：
（一）在饮用水水源调水工程管理范围内擅自开沟、挖塘的，处一万元以上五万元以下的罚款；
（二）在地下输水管道、暗渠管理范围内擅自搭建构筑物的，处五千元以上三万元以下的罚款；
（三）在饮用水水源调水工程管理范围内擅自钻探的，处一万元以上五万元以下的罚款。
任一情形 · 「违反本条例第十五条的规定，有下列行为之一的，由水行政主管部门责令停止违法行为，采取补救措施，处以罚款：」
-/
def check_6f5d7de4f754_31 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6f5d7de4f754_31 (x1 x2 x3 : Bool) :
    check_6f5d7de4f754_31 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6f5d7de4f754_31, and_assoc]
example : (check_6f5d7de4f754_31 false false false, check_6f5d7de4f754_31 false false true, check_6f5d7de4f754_31 true false false) =
    (false, true, true) := by decide

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文
第三十二条　违反本条例第十七条的规定，有下列行为之一的，由水行政主管部门责令停止违法行为，采取补救措施，处以罚款：
（一）擅自挖坑、打桩的，处一万元以上五万元以下的罚款；
（二）擅自搭建与农村饮水工程设施无关构筑物的，处五千元以上三万元以下的罚款；
（三）堆填、碾压农村饮水工程主管道的，处一万元以上五万元以下的罚款。
任一情形 · 「违反本条例第十七条的规定，有下列行为之一的，由水行政主管部门责令停止违法行为，采取补救措施，处以罚款：」
-/
def check_6f5d7de4f754_32 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6f5d7de4f754_32 (x1 x2 x3 : Bool) :
    check_6f5d7de4f754_32 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6f5d7de4f754_32, and_assoc]
example : (check_6f5d7de4f754_32 false false false, check_6f5d7de4f754_32 false false true, check_6f5d7de4f754_32 true false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
