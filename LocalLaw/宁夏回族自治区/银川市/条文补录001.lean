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

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文
第二十五条　在中小学校、幼儿园用地周围新建、改建、扩建建筑物、构筑物以及其他设施，有下列情形之一的，由规划主管部门责令停止建设，恢复原状：
（一）在中小学校、幼儿园围墙外倚建各种建筑物、构筑物以及其他设施的；
（二）影响中小学校、幼儿园建设规划的实施的；
（三）不符合国家规定的间距要求的；
（四）妨碍教学用房采光、通风或者危害学校环境和师生身心健康的。
任一情形 · 「在中小学校、幼儿园用地周围新建、改建、扩建建筑物、构筑物以及其他设施，有下列情形之一的，由规划主管部门责令停止建设，恢复原状：」
-/
def check_913ff38b5243_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_913ff38b5243_25 (x1 x2 x3 x4 : Bool) :
    check_913ff38b5243_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_913ff38b5243_25, and_assoc]
example : (check_913ff38b5243_25 false false false false, check_913ff38b5243_25 false false false true, check_913ff38b5243_25 true false false false) =
    (false, true, true) := by decide

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文
第二十四条　有下列情形之一，学校已履行相应的职责，行为并无过错的，学校不承担法律责任：
(一)因不可抗力造成事故的；
(二)学生对自己实施人身伤害的；
(三)学校不知或难于知道学生有特异体质或者疾病，在教育教学活动中发生事故的；
(四)在对抗性或者具有风险性的体育活动中发生意外伤害的；
(五)学生在学校教育教学活动期间擅自外出发生事故的；
(六)在教育教学活动期间，学校和学生以外的第三人造成事故的；
(七)学生自行上学、放学、返校、离校途中发生事故的；
(八)学生在非教育教学活动期间自行到校活动，或者放学自行滞留学校期间发生事故的；
(九)其他在学校管理职责范围之外发生事故的。
任一情形 · 「有下列情形之一，学校已履行相应的职责，行为并无过错的，学校不承担法律责任：」
-/
def check_77ce52110c66_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_77ce52110c66_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_77ce52110c66_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_77ce52110c66_24, and_assoc]
example : (check_77ce52110c66_24 false false false false false false false false false, check_77ce52110c66_24 false false false false false false false false true, check_77ce52110c66_24 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文
第十四条　市人大常委会作出重大事项的决议、决定，市人民政府、市中级人民法院、市人民检察院应当执行，并在决议、决定规定的时间内或者决议、决定生效后6个月内向市人大常委会书面报告执行情况；需要较长时间完成的，经主任会议同意可以分阶段报告。市人大常委会应当将书面报告印发常委会组成人员。必要时，可以向社会公布。
市人大常委会审议重大事项报告，不作决议、决定的，市人大常委会有关工作机构应当在闭会后七日内将审议意见转送报告机关。报告机关应当按照市人大常委会审议意见办理的相关规定报告办理情况。
日数余量 · 「七日内」
-/
def check_65b9e3a65d68_14 := remaining .day 7
theorem rule_65b9e3a65d68_14 (used : Nat) :
    (∃ r : Int, check_65b9e3a65d68_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_65b9e3a65d68_14 .day 6, check_65b9e3a65d68_14 .day 7, check_65b9e3a65d68_14 .day 8, check_65b9e3a65d68_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市人民防空警报通信管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
原文
第十六条　设置防空警报通信设施的建筑物权属发生变更的，其防空警报通信设施的维护管理责任进行相应变更，单位或者个人应当在权属变更之日起15日内，就设施及维护管理责任等移交事项，到市、县（市）人民防空主管部门备案。
日数余量 · 「15日内」
-/
def check_fd5faff8e381_16 := remaining .day 15
theorem rule_fd5faff8e381_16 (used : Nat) :
    (∃ r : Int, check_fd5faff8e381_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fd5faff8e381_16 .day 14, check_fd5faff8e381_16 .day 15, check_fd5faff8e381_16 .day 16, check_fd5faff8e381_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市人民防空警报通信管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
原文
第二十八条　本条例自2005年9月1日起施行。
施行日 · 「本条例自2005年9月1日起施行。」
-/
def check_fd5faff8e381_28 := reached 20050901
theorem rule_fd5faff8e381_28 (d : Nat) (h : check_fd5faff8e381_28 d) (later : Nat) (le : d ≤ later) :
    check_fd5faff8e381_28 later := reached_later h le
example : ¬ check_fd5faff8e381_28 20050831 ∧ check_fd5faff8e381_28 20050901 := by
  unfold check_fd5faff8e381_28 reached
  decide

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文
第四十一条　本条例自2004年5月1日起施行。
施行日 · 「本条例自2004年5月1日起施行。」
-/
def check_00995239f6f3_41 := reached 20040501
theorem rule_00995239f6f3_41 (d : Nat) (h : check_00995239f6f3_41 d) (later : Nat) (le : d ≤ later) :
    check_00995239f6f3_41 later := reached_later h le
example : ¬ check_00995239f6f3_41 20040430 ∧ check_00995239f6f3_41 20040501 := by
  unfold check_00995239f6f3_41 reached
  decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文
第四十五条　违反本条例规定，擅自占用道路或者利用其他公共场地收取机动车停车费的，由公安机关交通管理部门责令停止违法行为，没收违法所得；拒不改正的，处二百元以上二千元以下的罚款。
违反本条例规定，擅自改变停车场功能或者擅自将停车泊位挪作他用的，由公安机关交通管理部门从停用或者改变之日起按每日每平方米五元处以罚款，并责令限期恢复，逾期不恢复的，申请人民法院强制执行。
违反本条例规定，擅自设置或者撤除道路临时停车泊位，或者设置障碍影响临时停车泊位使用的，由公安机关交通管理部门处五百元的罚款。
违反本条例规定，在道路和其他公共区域设置地桩、地锁或者其他障碍物影响机动车停放和行人通行的，由城市管理主管部门责令限期拆除，逾期未拆除的，处五千元以上二万元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_ed070bb04c60_45 := inBand 20000 200000
theorem rule_ed070bb04c60_45 (fen : Nat) :
    check_ed070bb04c60_45 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ed070bb04c60_45 19999, check_ed070bb04c60_45 20000, check_ed070bb04c60_45 200000, check_ed070bb04c60_45 200001) =
    (false, true, true, false) := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文
第四十六条　违反本条例规定，经营性停车场经营管理者或者相关责任人有下列情形之一的，由公安机关交通管理部门责令改正，视其情节轻重，处一千元以上五千元以下的罚款：
（一）未按照规定配置停车场设施或者配置设施不完善的；
（二）明知车辆装载易燃、易爆、有毒、有害等危险品而允许其进入停车场或者未及时向公安机关交通管理部门报告的；
（三）未按照规定划定停车泊位的；
（四）出售或者以专用车位形式出租利用公共资源设置的停车场、停车泊位的。
任一情形 · 「违反本条例规定，经营性停车场经营管理者或者相关责任人有下列情形之一的，由公安机关交通管理部门责令改正，视其情节轻重，处一千元以上五千元以下的罚款：」
-/
def check_ed070bb04c60_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ed070bb04c60_46 (x1 x2 x3 x4 : Bool) :
    check_ed070bb04c60_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ed070bb04c60_46, and_assoc]
example : (check_ed070bb04c60_46 false false false false, check_ed070bb04c60_46 false false false true, check_ed070bb04c60_46 true false false false) =
    (false, true, true) := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文
第四十八条　违反本条例规定，机动车驾驶人驾驶装载易燃、易爆、有毒、有害等危险物品的车辆进入停车场的，公安机关交通管理部门应当责令立即驶离，处一千元以上二千元以下的罚款。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def check_ed070bb04c60_48 := inBand 100000 200000
theorem rule_ed070bb04c60_48 (fen : Nat) :
    check_ed070bb04c60_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_ed070bb04c60_48 99999, check_ed070bb04c60_48 100000, check_ed070bb04c60_48 200000, check_ed070bb04c60_48 200001) =
    (false, true, true, false) := by decide

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文
第十六条　组织或者参加全民健身活动的，应当遵守法律法规的规定，遵守社会公德、公共秩序和健身场所的制度，不得有下列行为：
（一）损毁、破坏全民健身设施；
（二）从事封建迷信、邪教、色情、暴力和赌博活动；
（三）制造噪声、阻碍交通等；
（四）法律法规禁止的其他行为。
禁止行为 · 「组织或者参加全民健身活动的，应当遵守法律法规的规定，遵守社会公德、公共秩序和健身场所的制度，不得有下列行为：」
-/
def check_4e84499d2e10_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4e84499d2e10_16 (x1 x2 x3 x4 : Bool) :
    check_4e84499d2e10_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4e84499d2e10_16, and_assoc]
example : (check_4e84499d2e10_16 false false false false, check_4e84499d2e10_16 false false false true, check_4e84499d2e10_16 true false false false) =
    (false, true, true) := by decide

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文
第四十七条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_4e84499d2e10_47 := reached 20190901
theorem rule_4e84499d2e10_47 (d : Nat) (h : check_4e84499d2e10_47 d) (later : Nat) (le : d ≤ later) :
    check_4e84499d2e10_47 later := reached_later h le
example : ¬ check_4e84499d2e10_47 20190831 ∧ check_4e84499d2e10_47 20190901 := by
  unfold check_4e84499d2e10_47 reached
  decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文
第十七条　因客观条件发生变化，不再属于本条例第八条第一款规定应当建设监控报警系统的范围的，建设或使用单位可以拆除有关设施、设备，但应当在拆除后十五日内报所在地公安机关备案。
日数余量 · 「十五日内」
-/
def check_e87cadd6622b_17 := remaining .day 15
theorem rule_e87cadd6622b_17 (used : Nat) :
    (∃ r : Int, check_e87cadd6622b_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e87cadd6622b_17 .day 14, check_e87cadd6622b_17 .day 15, check_e87cadd6622b_17 .day 16, check_e87cadd6622b_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文
第二十条　监控报警系统的使用单位及其监看和管理人员不得有下列行为：
（一）改变监控报警系统的用途，将其用于采集涉及国家秘密、商业秘密或者个人隐私及其他合法权益的信息；
（二）删改、破坏留存期限内的监控报警系统信息资料的原始记录；
（三）故意隐匿、毁弃监控报警系统采集的涉及违法犯罪活动的信息资料；
（四）拒绝、阻碍有关行政管理部门依法使用监控报警系统及其信息资料；
（五）向本条例规定以外的单位、个人提供监控报警系统的信息资料。
禁止行为 · 「监控报警系统的使用单位及其监看和管理人员不得有下列行为：」
-/
def check_e87cadd6622b_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e87cadd6622b_20 (x1 x2 x3 x4 x5 : Bool) :
    check_e87cadd6622b_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e87cadd6622b_20, and_assoc]
example : (check_e87cadd6622b_20 false false false false false, check_e87cadd6622b_20 false false false false true, check_e87cadd6622b_20 true false false false false) =
    (false, true, true) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文
第二十一条　任何单位和个人不得有下列行为：
（一）盗窃、损毁监控报警系统的设施、设备；
（二）买卖、非法复制、传播监控报警系统的信息资料；
（三）其他影响监控报警系统正常运行的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_e87cadd6622b_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e87cadd6622b_21 (x1 x2 x3 : Bool) :
    check_e87cadd6622b_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e87cadd6622b_21, and_assoc]
example : (check_e87cadd6622b_21 false false false, check_e87cadd6622b_21 false false true, check_e87cadd6622b_21 true false false) =
    (false, true, true) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文
第二十六条　违反本条例规定，有下列行为之一的，由公安机关给予警告，责令限期改正；逾期不改正的，对单位处二千元以上一万元以下罚款，对直接负责的主管人员和其他直接责任人员处五百元以上一千元以下罚款：
（一）应当建设监控报警系统而不建设的；
（二）不按时将监控报警系统建设的有关资料报送备案的；
（三）拆除监控报警系统有关设施、设备后不按时报送备案的；
（四）未采取保障监控报警系统安全运行的管理措施，影响系统安全运行的；
（五）未建立或者违反信息资料安全管理制度的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e87cadd6622b_26 := inBand 200000 1000000
theorem rule_e87cadd6622b_26 (fen : Nat) :
    check_e87cadd6622b_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e87cadd6622b_26 199999, check_e87cadd6622b_26 200000, check_e87cadd6622b_26 1000000, check_e87cadd6622b_26 1000001) =
    (false, true, true, false) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文
第二十七条　违反本条例第九条、第十条第二款规定安装监控报警系统的，由公安机关责令限期拆除；拒不拆除的，由公安机关强制拆除。单位设置的，对单位处二千元以上一万元以下罚款，对直接负责的主管人员和其他直接责任人员处二百元以上五百元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e87cadd6622b_27 := inBand 200000 1000000
theorem rule_e87cadd6622b_27 (fen : Nat) :
    check_e87cadd6622b_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e87cadd6622b_27 199999, check_e87cadd6622b_27 200000, check_e87cadd6622b_27 1000000, check_e87cadd6622b_27 1000001) =
    (false, true, true, false) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文
第二十八条　违反本条例规定，监控报警系统建成后，未经验收或者验收不合格投入使用的，由公安机关责令限期改正；逾期不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_e87cadd6622b_28 := inBand 200000 500000
theorem rule_e87cadd6622b_28 (fen : Nat) :
    check_e87cadd6622b_28 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_e87cadd6622b_28 199999, check_e87cadd6622b_28 200000, check_e87cadd6622b_28 500000, check_e87cadd6622b_28 500001) =
    (false, true, true, false) := by decide

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文
第十六条　任何单位和个人不得有下列行为：
（一）擅自开启公共消火栓；
（二）埋压、圈占、遮挡公共消火栓、消防车取水设施；
（三）在公共消火栓、消防车取水设施5米范围内堆物、设摊、停车和建造建（构）筑物等影响灭火救援；
（四）其他妨害灭火救援使用公共消火栓、消防车取水设施的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_4396f13557cf_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4396f13557cf_16 (x1 x2 x3 x4 : Bool) :
    check_4396f13557cf_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4396f13557cf_16, and_assoc]
example : (check_4396f13557cf_16 false false false false, check_4396f13557cf_16 false false false true, check_4396f13557cf_16 true false false false) =
    (false, true, true) := by decide

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文
第十二条　公园建设设计方案应当符合下列条件：
（一）承担设计的单位应当具备相应的资质；
（二）符合批准的公园的总体规划；
（三）符合国家有关规定、技术标准和规范要求。
全部条件 · 「公园建设设计方案应当符合下列条件：」
-/
def check_136b1c01fea5_12 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_136b1c01fea5_12 (x1 x2 x3 : Bool) :
    check_136b1c01fea5_12 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_136b1c01fea5_12, and_assoc]
example : (check_136b1c01fea5_12 true true true, check_136b1c01fea5_12 true true false, check_136b1c01fea5_12 false true true) =
    (true, false, false) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第十条　申请养犬应当符合下列条件：
（一）个人申请养犬的，应当具有完全民事行为能力和固定住所且独户居住；
（二）治安重点保护单位申请养犬的，应当具备健全的养犬安全管理制度、设有安全牢固的犬笼、犬舍等设施，并与其所在社区居（村）民委员会签订安全责任保证书。
全部条件 · 「申请养犬应当符合下列条件：」
-/
def check_16373920787c_10 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_16373920787c_10 (x1 x2 : Bool) :
    check_16373920787c_10 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_16373920787c_10]
example : (check_16373920787c_10 true true, check_16373920787c_10 true false, check_16373920787c_10 false true) =
    (true, false, false) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第三十四条　违反本条例第十二条第一款规定，涂改、伪造、转让、买卖《犬只准养证》的，由县（市）区人民政府综合执法部门处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_16373920787c_34 := inBand 20000 50000
theorem rule_16373920787c_34 (fen : Nat) :
    check_16373920787c_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_16373920787c_34 19999, check_16373920787c_34 20000, check_16373920787c_34 50000, check_16373920787c_34 50001) =
    (false, true, true, false) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第三十五条　违反本条例第十四条第一款规定，养犬人未在规定的时间内处理幼犬的，由县（市）区人民政府综合执法部门予以没收。
违反本条例第十四条第二款至四款规定，养犬人未办理注销或者变更登记手续的，由县（市）区人民政府综合执法部门责令限期办理，逾期不办理的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_16373920787c_35 := inBand 10000 50000
theorem rule_16373920787c_35 (fen : Nat) :
    check_16373920787c_35 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_16373920787c_35 9999, check_16373920787c_35 10000, check_16373920787c_35 50000, check_16373920787c_35 50001) =
    (false, true, true, false) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第三十六条　违反本条例第二十条规定，按照下列规定处罚：
违反第一款第一项、第二项规定的，由公安机关给予警告，警告后不改正的，处二百元以上五百元以下罚款；
（二）违反第一款第三项规定的，由动物卫生监督机构给予警告，拒不改正的，由动物卫生监督机构依法代作处理，处理所需费用由养犬人承担，可以处一千元以下罚款；
（三）违反第一款第四项至九项规定的，由县（市）区人民政府综合执法部门予以警告，处五十元罚款。情节严重的，没收犬只；
（四）违反第一款第十项规定的，由县（市）区人民政府综合执法部门责令改正，拒不改正的，处一千元以上二千元以下罚款，收容被遗弃犬只，注销《犬只准养证》；
（五）违反第三款规定的，由县（市）区人民政府综合执法部门予以警告，可以处二百元以下罚款；造成他人或者公共利益损失的，应当依法承担赔偿责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_16373920787c_36 := inBand 20000 50000
theorem rule_16373920787c_36 (fen : Nat) :
    check_16373920787c_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_16373920787c_36 19999, check_16373920787c_36 20000, check_16373920787c_36 50000, check_16373920787c_36 50001) =
    (false, true, true, false) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第三十七条　违反本条例第二十三条规定的，由县（市）区人民政府综合执法部门予以警告，责令携犬人立即携犬只离开限养区；携犬人拒绝离开的，处五百元以上一千元以下罚款。情节严重的，没收犬只。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_16373920787c_37 := inBand 50000 100000
theorem rule_16373920787c_37 (fen : Nat) :
    check_16373920787c_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_16373920787c_37 49999, check_16373920787c_37 50000, check_16373920787c_37 100000, check_16373920787c_37 100001) =
    (false, true, true, false) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第三十九条　违反本条例第二十九条、第三十一条第二款规定的，由县（市）区人民政府综合执法部门责令改正，拒不改正的，处一千元以上五千元以下罚款，并没收犬只。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_16373920787c_39 := inBand 100000 500000
theorem rule_16373920787c_39 (fen : Nat) :
    check_16373920787c_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_16373920787c_39 99999, check_16373920787c_39 100000, check_16373920787c_39 500000, check_16373920787c_39 500001) =
    (false, true, true, false) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第四十条　违反本条例第三十二条第一款规定的，由县（市）区人民政府综合执法部门责令其停办，可以处三千元以下罚款。
违反本条例第三十二条第二款规定的，由动物卫生监督机构责令改正，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_16373920787c_40 := inBand 100000 300000
theorem rule_16373920787c_40 (fen : Nat) :
    check_16373920787c_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_16373920787c_40 99999, check_16373920787c_40 100000, check_16373920787c_40 300000, check_16373920787c_40 300001) =
    (false, true, true, false) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第四十四条　本条例自2019年11月1日起施行。
施行日 · 「本条例自2019年11月1日起施行。」
-/
def check_16373920787c_44 := reached 20191101
theorem rule_16373920787c_44 (d : Nat) (h : check_16373920787c_44 d) (later : Nat) (le : d ≤ later) :
    check_16373920787c_44 later := reached_later h le
example : ¬ check_16373920787c_44 20191031 ∧ check_16373920787c_44 20191101 := by
  unfold check_16373920787c_44 reached
  decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第十九条　人力资源和社会保障主管部门对举报、投诉用人单位和劳动中介与服务机构有违反劳动法律法规规章行为的，应当在接到举报、投诉之日起五个工作日内决定是否立案查处。
工作日数余量 · 「五个工作日内」
-/
def check_c4e0bfa237bb_19 := remaining .workday 5
theorem rule_c4e0bfa237bb_19 (used : Nat) :
    (∃ r : Int, check_c4e0bfa237bb_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c4e0bfa237bb_19 .workday 4, check_c4e0bfa237bb_19 .workday 5, check_c4e0bfa237bb_19 .workday 6, check_c4e0bfa237bb_19 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第二十条　劳动保障监察应当按照下列程序进行：
（一）劳动保障监察机构在履行劳动保障监察职务时，应当由两名以上劳动保障监察员共同进行，并出示劳动保障监察执法证件；
（二）告知被检查单位监察的内容、要求、方法、法律、法规依据；
（三）制作现场监察笔录，并由劳动保障监察员和被检查用人单位、劳动中介与服务机构有关负责人签名或者盖章。被检查单位负责人或者被询问人拒绝签名盖章的，劳动保障监察员应当注明拒签事由；
（四）发现用人单位有违反劳动保障法律、法规行为的，应当登记立案。及时收集证据，查明事实真相；
（五）依法作出处理决定或者处罚决定，并自签发之日起七日内送达用人单位。
日数余量 · 「自签发之日起七日内」
-/
def check_c4e0bfa237bb_20 := remaining .day 7
theorem rule_c4e0bfa237bb_20 (used : Nat) :
    (∃ r : Int, check_c4e0bfa237bb_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c4e0bfa237bb_20 .day 6, check_c4e0bfa237bb_20 .day 7, check_c4e0bfa237bb_20 .day 8, check_c4e0bfa237bb_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第二十二条　人力资源和社会保障主管部门在查处劳动保障违法行为时，证据可能灭失或者事后难以取得的，可以先行登记保存，并应当在七日内依法作出处理决定。当事人不得销毁或者转移登记保存的证据。
日数余量 · 「七日内」
-/
def check_c4e0bfa237bb_22 := remaining .day 7
theorem rule_c4e0bfa237bb_22 (used : Nat) :
    (∃ r : Int, check_c4e0bfa237bb_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c4e0bfa237bb_22 .day 6, check_c4e0bfa237bb_22 .day 7, check_c4e0bfa237bb_22 .day 8, check_c4e0bfa237bb_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第二十六条　用人单位和劳动中介机构违反本条例规定，有下列行为之一的，由人力资源和社会保障主管部门责令改正；有第一项、第二项规定行为的处以二千元以上二万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：
（一）无理抗拒、阻挠、拒绝人力资源和社会保障主管部门执行公务的；
（二）不按要求提供资料、提供虚假材料、出具伪证或者隐匿、毁灭有关证据的；
（三）打击报复举报人，投诉人的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c4e0bfa237bb_26 := inBand 200000 2000000
theorem rule_c4e0bfa237bb_26 (fen : Nat) :
    check_c4e0bfa237bb_26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c4e0bfa237bb_26 199999, check_c4e0bfa237bb_26 200000, check_c4e0bfa237bb_26 2000000, check_c4e0bfa237bb_26 2000001) =
    (false, true, true, false) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第二十七条　违反劳动合同法有关规定，用人单位有下列行为之一的，由人力资源和社会保障主管部门责令改正，并依法承担赔偿责任：
（一）未按规定与招用的劳动者订立书面劳动合同或者擅自变更、解除劳动合同的；
（二）用人单位提供的劳动合同文本未载明必备条款的或者未将劳动合同文本交付劳动者的；
（三）用人单位在解除或者终止劳动合同时未向劳动者出具解除或者终止劳动合同证明的；
（四）拒绝或者故意拖延平等协商签订集体合同或者不提供、不如实提供平等协商签订集体合同所需资料的。
任一情形 · 「违反劳动合同法有关规定，用人单位有下列行为之一的，由人力资源和社会保障主管部门责令改正，并依法承担赔偿责任：」
-/
def check_c4e0bfa237bb_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c4e0bfa237bb_27 (x1 x2 x3 x4 : Bool) :
    check_c4e0bfa237bb_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c4e0bfa237bb_27, and_assoc]
example : (check_c4e0bfa237bb_27 false false false false, check_c4e0bfa237bb_27 false false false true, check_c4e0bfa237bb_27 true false false false) =
    (false, true, true) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第二十八条　用人单位违反规定，延长劳动者工作时间的，由人力资源和社会保障主管部门责令改正，给予警告，并可以按照延长劳动者工作时间的人数，每人处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_c4e0bfa237bb_28 := inBand 10000 50000
theorem rule_c4e0bfa237bb_28 (fen : Nat) :
    check_c4e0bfa237bb_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_c4e0bfa237bb_28 9999, check_c4e0bfa237bb_28 10000, check_c4e0bfa237bb_28 50000, check_c4e0bfa237bb_28 50001) =
    (false, true, true, false) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第三十条　用人单位有下列行为之一的，由人力资源和社会保障主管部门责令整改，给予警告；逾期不整改的，处以二千元以上二万元以下罚款：
（一）未建立劳动用工规章制度或劳动规章制度违反法律、法规规定的；
（二）未建立职工名册的或职工名册项目内容不齐全的；
（三）未建立工资支付表册的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c4e0bfa237bb_30 := inBand 200000 2000000
theorem rule_c4e0bfa237bb_30 (fen : Nat) :
    check_c4e0bfa237bb_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c4e0bfa237bb_30 199999, check_c4e0bfa237bb_30 200000, check_c4e0bfa237bb_30 2000000, check_c4e0bfa237bb_30 2000001) =
    (false, true, true, false) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第三十一条　用人单位违反法律、法规对女职工和未成年工的特殊保护规定的，由人力资源和社会保障主管部门责令改正，并按每侵害一人处以一千元以上五千元以下罚款；对女职工或者未成年工造成损害的，由用人单位承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c4e0bfa237bb_31 := inBand 100000 500000
theorem rule_c4e0bfa237bb_31 (fen : Nat) :
    check_c4e0bfa237bb_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c4e0bfa237bb_31 99999, check_c4e0bfa237bb_31 100000, check_c4e0bfa237bb_31 500000, check_c4e0bfa237bb_31 500001) =
    (false, true, true, false) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第三十二条　从事劳动中介与服务的机构有下列行为之一的，由人力资源和社会保障主管部门责令改正，没收违法所得，并处以一万元以上五万元以下罚款；情节严重的予以取缔、吊销许可证：
（一）未经批准，擅自从事劳动中介与服务活动的；
（二）以欺诈方式进行劳动中介与服务活动的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c4e0bfa237bb_32 := inBand 1000000 5000000
theorem rule_c4e0bfa237bb_32 (fen : Nat) :
    check_c4e0bfa237bb_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c4e0bfa237bb_32 999999, check_c4e0bfa237bb_32 1000000, check_c4e0bfa237bb_32 5000000, check_c4e0bfa237bb_32 5000001) =
    (false, true, true, false) := by decide

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文
第三十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_c0619fd4103b_38 := reached 20240101
theorem rule_c0619fd4103b_38 (d : Nat) (h : check_c0619fd4103b_38 d) (later : Nat) (le : d ≤ later) :
    check_c0619fd4103b_38 later := reached_later h le
example : ¬ check_c0619fd4103b_38 20231231 ∧ check_c0619fd4103b_38 20240101 := by
  unfold check_c0619fd4103b_38 reached
  decide

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文
第二十一条　违反本条例第十二条第（一）、（二）、（三）、（四）项规定之一，损坏古树名木的，由古树名木管理部门责令改正，并处以罚款：
（一）对古树名木损坏较轻的，每株处以五十元至二千元的罚款；
（二）损伤古树名木枝干或者根系的，处以二千元至一万元的罚款；
（三）造成古树名木死亡的，处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_43ae04c9d50b_21 := inBand 500000 3000000
theorem rule_43ae04c9d50b_21 (fen : Nat) :
    check_43ae04c9d50b_21 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_43ae04c9d50b_21 499999, check_43ae04c9d50b_21 500000, check_43ae04c9d50b_21 3000000, check_43ae04c9d50b_21 3000001) =
    (false, true, true, false) := by decide

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文
第四十四条　违反本条例规定，有下列情形之一的，由生态环境主管部门予以处罚：
（一）在噪声敏感建筑物集中区域新建排放噪声的工业企业的，责令停止违法行为，处十万元以上五十万元以下的罚款，报经有批准权的人民政府批准，责令停业、关闭；
（二）在噪声敏感建筑物集中区域改建、扩建工业企业，未采取有效措施防止噪声污染的，责令改正，处十万元以上五十万元以下的罚款，拒不改正的，报经有批准权的人民政府批准，责令停业、关闭；
（三）实行排污许可管理的企业事业单位和其他生产经营者，未依法取得排污许可证排放工业噪声的，责令改正，处二万元以上二十万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（四）实行排污许可管理的企业事业单位和其他生产经营者，超过排污许可证载明排放限值排放工业噪声的，责令改正，处二万元以上二十万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，吊销排污许可证，报经有批准权的人民政府批准，责令停业、关闭；
（五）实行排污许可管理的企业事业单位和其他生产经营者，未按照规定对工业噪声开展自行监测，未建立管理台账，未保存原始监测记录和管理台账，以及未如实报告的，责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治；
（六）实行噪声排污许可重点管理的企业事业单位和其他生产经营者，未按照国家规定安装、使用、维护、正常运行噪声自动监测设备，未与生态环境部门监控设备联网，未保存原始监测记录，以及未如实报告的，责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
任一情形 · 「违反本条例规定，有下列情形之一的，由生态环境主管部门予以处罚：」
-/
def check_7ce56fcc2d7c_44 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7ce56fcc2d7c_44 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7ce56fcc2d7c_44 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7ce56fcc2d7c_44, and_assoc]
example : (check_7ce56fcc2d7c_44 false false false false false false, check_7ce56fcc2d7c_44 false false false false false true, check_7ce56fcc2d7c_44 true false false false false false) =
    (false, true, true) := by decide

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文
第四十五条　违反本条例规定，有下列情形之一的，由市、县（市、区）人民政府依法指定的部门予以处罚：
（一）建设单位、施工单位超过噪声排放标准排放建筑施工噪声的，责令改正，处一万元以上十万元以下的罚款；拒不改正的，可以责令暂停施工；
（二）建设单位、施工单位未依法取得连续施工作业证明，在噪声敏感建筑物集中区域二十二时至次日六时进行产生噪声的建筑施工作业的，责令改正，处一万元以上十万元以下的罚款；拒不改正的，可以责令暂停施工；
（三）施工单位未按照规定制定噪声污染防治实施方案，或者未采取有效措施减少振动、降低噪声的，责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款；
（四）建设单位未监督施工单位落实噪声污染防治实施方案的，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款；
（五）建设单位、施工单位依法取得连续施工作业证明但未按照规定公告附近居民的，责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款；
（六）居民住宅区安装共用设施设备，设置不合理或者未采取减少振动、降低噪声的措施，不符合民用建筑隔声设计相关标准要求的，责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款；
（七）对已建成使用的居民住宅区共用设施设备，未进行维护管理，不符合民用建筑隔声设计相关标准要求的，责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由市、县（市、区）人民政府依法指定的部门予以处罚：」
-/
def check_7ce56fcc2d7c_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_7ce56fcc2d7c_45 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_7ce56fcc2d7c_45 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_7ce56fcc2d7c_45, and_assoc]
example : (check_7ce56fcc2d7c_45 false false false false false false false, check_7ce56fcc2d7c_45 false false false false false false true, check_7ce56fcc2d7c_45 true false false false false false false) =
    (false, true, true) := by decide

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文
第四十六条　违反本条例规定，建设单位未按照规定将噪声污染防治费用列入工程造价的，由生态环境主管部门责令改正，处二万元以上十万元以下的罚款；拒不改正的，处十万元以上一百万元以下的罚款，责令停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_7ce56fcc2d7c_46 := inBand 2000000 10000000
theorem rule_7ce56fcc2d7c_46 (fen : Nat) :
    check_7ce56fcc2d7c_46 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_7ce56fcc2d7c_46 1999999, check_7ce56fcc2d7c_46 2000000, check_7ce56fcc2d7c_46 10000000, check_7ce56fcc2d7c_46 10000001) =
    (false, true, true, false) := by decide

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文
第四十七条　违反本条例规定，有下列情形之一的，由公安机关责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业：
（一）在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；
（二）未对商业活动中产生其他噪声污染采取有效措施。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_7ce56fcc2d7c_47 := inBand 500000 5000000
theorem rule_7ce56fcc2d7c_47 (fen : Nat) :
    check_7ce56fcc2d7c_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_7ce56fcc2d7c_47 499999, check_7ce56fcc2d7c_47 500000, check_7ce56fcc2d7c_47 5000000, check_7ce56fcc2d7c_47 5000001) =
    (false, true, true, false) := by decide

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文
第四十八条　违反本条例规定，有下列情形之一的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处二百元以上一千元以下的罚款，对单位可以处二千元以上二万元以下的罚款：
（一）在公共场所组织或者开展娱乐、健身等活动，未遵守公共场所管理者相关要求，未采取有效措施造成噪声污染，或者违反规定使用音响器材产生过大音量；
（二）在噪声敏感建筑物集中区域使用高音广播喇叭；
（三）对已竣工交付使用的建筑物进行室内装修活动，未按照限定的作业时间内进行，或者未采取有效措施造成噪声污染。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_7ce56fcc2d7c_48 := inBand 20000 100000
theorem rule_7ce56fcc2d7c_48 (fen : Nat) :
    check_7ce56fcc2d7c_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_7ce56fcc2d7c_48 19999, check_7ce56fcc2d7c_48 20000, check_7ce56fcc2d7c_48 100000, check_7ce56fcc2d7c_48 100001) =
    (false, true, true, false) := by decide

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文
第四十九条　违反本条例规定，驾驶拆除或者损坏消声器、加装排气管等擅自改装的机动车轰鸣、疾驶，机动车运行时未按照规定使用声响装置，或者违反禁止机动车行驶和使用声响装置的路段和时间规定的，由公安机关交通管理部门给予警告，处二百元以上二千元以下的罚款、暂扣机动车驾驶证等处罚。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_7ce56fcc2d7c_49 := inBand 20000 200000
theorem rule_7ce56fcc2d7c_49 (fen : Nat) :
    check_7ce56fcc2d7c_49 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_7ce56fcc2d7c_49 19999, check_7ce56fcc2d7c_49 20000, check_7ce56fcc2d7c_49 200000, check_7ce56fcc2d7c_49 200001) =
    (false, true, true, false) := by decide

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文
第五十一条　违反本条例规定，以拖延、围堵、滞留执法人员等方式拒绝、阻挠监督检查，或者在接受监督检查和调查处理时弄虚作假或者拒不提供必要资料的，由生态环境主管部门或者其他负有噪声污染防治监督管理职责的部门责令改正，处五万元以上二十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关按照职责分工依法予以处罚。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_7ce56fcc2d7c_51 := inBand 5000000 20000000
theorem rule_7ce56fcc2d7c_51 (fen : Nat) :
    check_7ce56fcc2d7c_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7ce56fcc2d7c_51 4999999, check_7ce56fcc2d7c_51 5000000, check_7ce56fcc2d7c_51 20000000, check_7ce56fcc2d7c_51 20000001) =
    (false, true, true, false) := by decide

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文
第十四条　地下管线工程开工前，建设单位应当到规划主管部门办理放验线手续。规划主管部门应当在七日内放验线，并对批准建设的地下管线工程进行跟踪监察。
日数余量 · 「七日内」
-/
def check_42b2fb308f78_14 := remaining .day 7
theorem rule_42b2fb308f78_14 (used : Nat) :
    (∃ r : Int, check_42b2fb308f78_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_42b2fb308f78_14 .day 6, check_42b2fb308f78_14 .day 7, check_42b2fb308f78_14 .day 8, check_42b2fb308f78_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文
第二十三条　建设单位应当在新建、改建、扩建的地下管线工程竣工验收合格后九十日内，向城市建设档案管理机构移交以下档案资料：
（一）地下管线竣工测量成果；
（二）地下管线工程项目准备阶段文件、监理文件、施工文件、竣工验收文件和竣工图；
（三）其他应当归档的文件资料（电子文件、工程照片、录像等）。
日数余量 · 「九十日内」
-/
def check_42b2fb308f78_23 := remaining .day 90
theorem rule_42b2fb308f78_23 (used : Nat) :
    (∃ r : Int, check_42b2fb308f78_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_42b2fb308f78_23 .day 89, check_42b2fb308f78_23 .day 90, check_42b2fb308f78_23 .day 91, check_42b2fb308f78_23 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文
第三十条　违反本条例规定，建设单位有下列情形之一的，由规划主管部门责令改正，处建设工程造价百分之一以上百分之三以下的罚款：
（一）未经验线擅自开工建设的；
（二）未按规定对地下管线进行竣工测量即覆土的；
（三）未经规划核实将地下管线工程投入使用的。
任一情形 · 「违反本条例规定，建设单位有下列情形之一的，由规划主管部门责令改正，处建设工程造价百分之一以上百分之三以下的罚款：」
-/
def check_42b2fb308f78_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_42b2fb308f78_30 (x1 x2 x3 : Bool) :
    check_42b2fb308f78_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_42b2fb308f78_30, and_assoc]
example : (check_42b2fb308f78_30 false false false, check_42b2fb308f78_30 false false true, check_42b2fb308f78_30 true false false) =
    (false, true, true) := by decide

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文
第三十一条　违反本条例第二十二条规定，危及地下管线安全的，由建设主管部门责令限期改正；逾期不改正的，对责任者处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_42b2fb308f78_31 := inBand 1000000 5000000
theorem rule_42b2fb308f78_31 (fen : Nat) :
    check_42b2fb308f78_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_42b2fb308f78_31 999999, check_42b2fb308f78_31 1000000, check_42b2fb308f78_31 5000000, check_42b2fb308f78_31 5000001) =
    (false, true, true, false) := by decide

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文
第三十二条　违反本条例规定，建设单位在地下管线工程竣工验收合格后未向城市建设档案管理机构移交地下管线工程档案的，由规划主管部门责令限期移交，逾期不移交的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_42b2fb308f78_32 := inBand 1000000 5000000
theorem rule_42b2fb308f78_32 (fen : Nat) :
    check_42b2fb308f78_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_42b2fb308f78_32 999999, check_42b2fb308f78_32 1000000, check_42b2fb308f78_32 5000000, check_42b2fb308f78_32 5000001) =
    (false, true, true, false) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第十九条　以划拨方式提供国有土地使用权的建设项目，经有关部门批准、核准、备案后，在办理划拨土地批准手续前，建设单位或者个人应当持书面申请、选址意见书、现状地形图和建设项目批准、核准、备案文件等材料，向自然资源主管部门申请办理建设用地规划许可证。自然资源主管部门依据控制性详细规划核定建设用地的位置、面积、允许建设的范围，对符合规划要求的，自受理之日起二十日内审查完毕，并核发建设用地规划许可证；对不符合规划要求的，书面答复并说明理由。
建设单位在取得建设用地规划许可证后，方可向县级以上地方人民政府自然资源主管部门申请用地，经县级以上人民政府审批后，由自然资源主管部门划拨土地。
日数余量 · 「自受理之日起二十日内」
-/
def check_1b8f1ea5abd0_19 := remaining .day 20
theorem rule_1b8f1ea5abd0_19 (used : Nat) :
    (∃ r : Int, check_1b8f1ea5abd0_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1b8f1ea5abd0_19 .day 19, check_1b8f1ea5abd0_19 .day 20, check_1b8f1ea5abd0_19 .day 21, check_1b8f1ea5abd0_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第二十一条　在签订国有土地使用权出让合同后，建设单位或者个人应当持书面申请、宗地图、勘测定界报告、国有土地使用权出让合同和建设项目批准、核准、备案文件等材料向自然资源主管部门申领建设用地规划许可证。
自然资源主管部门应当自受理之日起二十日内审查完毕。对符合规划条件的，核发建设用地规划许可证；对不符合规划条件的，书面答复并说明理由。
日数余量 · 「自然资源主管部门应当自受理之日起二十日内」
-/
def check_1b8f1ea5abd0_21 := remaining .day 20
theorem rule_1b8f1ea5abd0_21 (used : Nat) :
    (∃ r : Int, check_1b8f1ea5abd0_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1b8f1ea5abd0_21 .day 19, check_1b8f1ea5abd0_21 .day 20, check_1b8f1ea5abd0_21 .day 21, check_1b8f1ea5abd0_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第二十二条　国有土地使用权出让合同中已经确定的规划条件不得擅自变更。有下列情形之一的，可以变更：
（一）城市总体规划、控制性详细规划和专项规划发生变更造成规划设计条件变化的；
（二）因城市基础设施、公益性公共设施建设等公共利益需要，导致已出让的地块及相关建设条件发生变化的；
（三）经市城乡规划专家委员会评估或者论证确需变更的。
任一情形 · 「有下列情形之一的，可以变更：」
-/
def check_1b8f1ea5abd0_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1b8f1ea5abd0_22 (x1 x2 x3 : Bool) :
    check_1b8f1ea5abd0_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1b8f1ea5abd0_22, and_assoc]
example : (check_1b8f1ea5abd0_22 false false false, check_1b8f1ea5abd0_22 false false true, check_1b8f1ea5abd0_22 true false false) =
    (false, true, true) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第二十七条　在规划区内进行新建、改建建筑物、构筑物、道路、管线等工程的，建设单位或者个人应当持下列文件向自然资源主管部门申请核发建设工程规划许可证：
（一）书面申请；
（二）建设用地规划许可证和使用土地的有关证明文件；
（三）建设项目批准、核准或者备案文件；
（四）建设工程总平面图、建筑设计方案等图件；
（五）法律、法规规定的其他文件。
自然资源主管部门应当在接到申请之日起二十日内审查完毕。对符合规划条件的，核发建设工程规划许可证；对不符合规划条件的，书面答复并说明理由。
日数余量 · 「自然资源主管部门应当在接到申请之日起二十日内」
-/
def check_1b8f1ea5abd0_27 := remaining .day 20
theorem rule_1b8f1ea5abd0_27 (used : Nat) :
    (∃ r : Int, check_1b8f1ea5abd0_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_1b8f1ea5abd0_27 .day 19, check_1b8f1ea5abd0_27 .day 20, check_1b8f1ea5abd0_27 .day 21, check_1b8f1ea5abd0_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第三十七条　自然资源主管部门应当对建设工程是否符合规划予以核实。
建设工程竣工后三十日内，建设单位或者个人应当向自然资源主管部门申请规划核实。自然资源主管部门对符合规划条件的，应当在十日内出具核实意见；对不符合规划条件的，提出书面处理意见。
未经核实或者经核实不符合规划条件的，建设单位不得组织工程竣工验收，住房和城乡建设主管部门不得予以竣工验收备案，房屋登记机构不得为其办理房屋产权登记。
日数余量 · 「三十日内」
-/
def check_1b8f1ea5abd0_37 := remaining .day 30
theorem rule_1b8f1ea5abd0_37 (used : Nat) :
    (∃ r : Int, check_1b8f1ea5abd0_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1b8f1ea5abd0_37 .day 29, check_1b8f1ea5abd0_37 .day 30, check_1b8f1ea5abd0_37 .day 31, check_1b8f1ea5abd0_37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第四十一条　市、县（市）自然资源主管部门有下列行为之一的，由本级人民政府、上级人民政府自然资源主管部门或者监察机关依法责令改正、通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未依法组织编制市、县（市）的控制性详细规划的；
（二）超越职权或者对不符合法定条件的申请人核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的；
（三）未在法定期限内，对符合法定条件的申请人核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的；
（四）将未经审定的修建性详细规划、建设工程设计方案的总平面图予以公布的；
（五）未依法听取利害关系人的意见，同意修改修建性详细规划、建设工程设计方案总平面图的；
（六）在规划区内发现未取得规划许可或者违反规划许可的建设行为，而不予查处或者接到举报后不依法处理的。
任一情形 · 「市、县（市）自然资源主管部门有下列行为之一的，由本级人民政府、上级人民政府自然资源主管部门或者监察机关依法责令改正、通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_1b8f1ea5abd0_41 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1b8f1ea5abd0_41 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1b8f1ea5abd0_41 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1b8f1ea5abd0_41, and_assoc]
example : (check_1b8f1ea5abd0_41 false false false false false false, check_1b8f1ea5abd0_41 false false false false false true, check_1b8f1ea5abd0_41 true false false false false false) =
    (false, true, true) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第四十六条　建设单位或者个人未在建设工程竣工验收后六个月内向城建档案资料管理部门报送有关竣工验收资料的，由所在地市、县（市）自然资源主管部门责令限期补报；逾期不补报的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_1b8f1ea5abd0_46 := inBand 1000000 5000000
theorem rule_1b8f1ea5abd0_46 (fen : Nat) :
    check_1b8f1ea5abd0_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1b8f1ea5abd0_46 999999, check_1b8f1ea5abd0_46 1000000, check_1b8f1ea5abd0_46 5000000, check_1b8f1ea5abd0_46 5000001) =
    (false, true, true, false) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第四十七条　有下列行为之一的，市、县（市）人民政府自然资源主管部门可以暂停核发建设单位或者个人的相关规划许可或者撤回已作出的规划许可：
(一)妨碍、阻挠城乡规划监督检查活动；
(二)拒不执行城乡规划监督检查意见；
(三)逾期不履行自然资源主管部门作出的行政处理决定。
任一情形 · 「有下列行为之一的，市、县（市）人民政府自然资源主管部门可以暂停核发建设单位或者个人的相关规划许可或者撤回已作出的规划许可：」
-/
def check_1b8f1ea5abd0_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1b8f1ea5abd0_47 (x1 x2 x3 : Bool) :
    check_1b8f1ea5abd0_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1b8f1ea5abd0_47, and_assoc]
example : (check_1b8f1ea5abd0_47 false false false, check_1b8f1ea5abd0_47 false false true, check_1b8f1ea5abd0_47 true false false) =
    (false, true, true) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文
第二十八条　任何单位和个人不得有下列行为：
（一）改装、损坏注册水表影响注册水表正常计量的；
（二）擅自在公共供水管道上或者注册水表后装泵抽水的；
（三）其他危害城市供水安全和盗窃公共水资源的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_148f56f02fb0_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_148f56f02fb0_28 (x1 x2 x3 : Bool) :
    check_148f56f02fb0_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_148f56f02fb0_28, and_assoc]
example : (check_148f56f02fb0_28 false false false, check_148f56f02fb0_28 false false true, check_148f56f02fb0_28 true false false) =
    (false, true, true) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文
第三十六条　用水单位根据生产和事业发展需要增加用水计划指标的，市城市用水管理机构或者县（市）城市供水节水主管部门应当予以调整，但有下列情形之一的，不予调整：
（一）水的重复利用率未达到国家有关规定的；
（二）实际用水超过行业综合用水定额或者单位用水定额的；
（三）使用间接冷却水的单位，间接冷却水循环率低于百分之九十五的；
（四）单位用水设备、卫生洁具设备漏失率高于百分之二的；
（五）未按照规定开展节水评估或者水平衡测试工作的。
任一情形 · 「用水单位根据生产和事业发展需要增加用水计划指标的，市城市用水管理机构或者县（市）城市供水节水主管部门应当予以调整，但有下列情形之一的，不予调整：」
-/
def check_148f56f02fb0_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_148f56f02fb0_36 (x1 x2 x3 x4 x5 : Bool) :
    check_148f56f02fb0_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_148f56f02fb0_36, and_assoc]
example : (check_148f56f02fb0_36 false false false false false, check_148f56f02fb0_36 false false false false true, check_148f56f02fb0_36 true false false false false) =
    (false, true, true) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文
第五十三条　违反本条例第十五条规定，未按照规定配套建设二次供水设施的，由市、县（市）城市供水节水主管部门责令限期改正，逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_148f56f02fb0_53 := inBand 1000000 3000000
theorem rule_148f56f02fb0_53 (fen : Nat) :
    check_148f56f02fb0_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_148f56f02fb0_53 999999, check_148f56f02fb0_53 1000000, check_148f56f02fb0_53 3000000, check_148f56f02fb0_53 3000001) =
    (false, true, true, false) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文
第五十四条　违反本条例第三十一条规定，供水企业估表收费的，由市、县（市）城市供水节水主管部门责令改正，可以处以二千元以上五千元以下的罚款，并退回多收水费。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_148f56f02fb0_54 := inBand 200000 500000
theorem rule_148f56f02fb0_54 (fen : Nat) :
    check_148f56f02fb0_54 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_148f56f02fb0_54 199999, check_148f56f02fb0_54 200000, check_148f56f02fb0_54 500000, check_148f56f02fb0_54 500001) =
    (false, true, true, false) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文
第五十五条　违反本条例第十七条第四款规定，阻碍、干扰城市供水企业对供水设施进行抢修的，由市、县（市）城市供水节水主管部门责令改正，拒不改正的，处以五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_148f56f02fb0_55 := inBand 50000 200000
theorem rule_148f56f02fb0_55 (fen : Nat) :
    check_148f56f02fb0_55 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_148f56f02fb0_55 49999, check_148f56f02fb0_55 50000, check_148f56f02fb0_55 200000, check_148f56f02fb0_55 200001) =
    (false, true, true, false) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文
第五十六条　违反本条例第五十条第二款规定，将再生水管道、水箱等与自来水管道、水箱连接的，由市、县（市）城市供水节水主管部门责令限期改正，处以三万元以上五万元以下的罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_148f56f02fb0_56 := inBand 3000000 5000000
theorem rule_148f56f02fb0_56 (fen : Nat) :
    check_148f56f02fb0_56 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_148f56f02fb0_56 2999999, check_148f56f02fb0_56 3000000, check_148f56f02fb0_56 5000000, check_148f56f02fb0_56 5000001) =
    (false, true, true, false) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文
第九条　需要纳入供热管网且符合入网条件的，供热单位必须与入网申请人签订入网协议。协议签订后三十日内由供热单位向供热行政主管部门备案。
供热入网协议主要包括入网面积、费用标准、供热计量设备、验收移交约定、保修期内的维修责任、双方的权利和义务及违约责任等内容。
日数余量 · 「三十日内」
-/
def check_7643bc850a98_9 := remaining .day 30
theorem rule_7643bc850a98_9 (used : Nat) :
    (∃ r : Int, check_7643bc850a98_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7643bc850a98_9 .day 29, check_7643bc850a98_9 .day 30, check_7643bc850a98_9 .day 31, check_7643bc850a98_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文
第十一条　供热工程竣工后，建设单位应当依法组织竣工验收，供热单位应当参加。建设单位应当于验收合格之日起十五日内将竣工验收资料以及有关部门的验收意见报供热行政主管部门备案。供热工程未经验收或者验收不合格的不得投入使用。
日数余量 · 「十五日内」
-/
def check_7643bc850a98_11 := remaining .day 15
theorem rule_7643bc850a98_11 (used : Nat) :
    (∃ r : Int, check_7643bc850a98_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7643bc850a98_11 .day 14, check_7643bc850a98_11 .day 15, check_7643bc850a98_11 .day 16, check_7643bc850a98_11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文
第三十六条　违反本条例规定，供热单位擅自变更供热规划确定的供热范围的，由供热行政主管部门责令改正，并处以一万元以上三万元以下的罚款；供热单位擅自终止城市集中供热生产经营的，由供热行政主管部门责令限期恢复生产经营；逾期仍不恢复的，由供热行政主管部门委托具有相应资质的供热单位管理，并处以五万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_7643bc850a98_36 := inBand 1000000 3000000
theorem rule_7643bc850a98_36 (fen : Nat) :
    check_7643bc850a98_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7643bc850a98_36 999999, check_7643bc850a98_36 1000000, check_7643bc850a98_36 3000000, check_7643bc850a98_36 3000001) =
    (false, true, true, false) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文
第三十七条　违反本条例规定，供热单位擅自推迟或停止供热达二十四小时以上的，由供热行政主管部门责令限期改正，并可以对供热单位处以一万元以上五万元以下的罚款；经供热行政主管部门核准，并通知热用户，热用户可以免缴停暖天数二倍的采暖费。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7643bc850a98_37 := inBand 1000000 5000000
theorem rule_7643bc850a98_37 (fen : Nat) :
    check_7643bc850a98_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7643bc850a98_37 999999, check_7643bc850a98_37 1000000, check_7643bc850a98_37 5000000, check_7643bc850a98_37 5000001) =
    (false, true, true, false) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文
第三十八条　热用户违反本条例第二十一条（一）至（五）项之一的，由供热行政主管部门责令改正，并对个人处以三百元以上五百元以下的罚款，单位处以三千元以上一万元以下的罚款，造成损失的承担赔偿责任。
罚款区间 · 「三百元以上五百元以下的罚款」
-/
def check_7643bc850a98_38 := inBand 30000 50000
theorem rule_7643bc850a98_38 (fen : Nat) :
    check_7643bc850a98_38 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_7643bc850a98_38 29999, check_7643bc850a98_38 30000, check_7643bc850a98_38 50000, check_7643bc850a98_38 50001) =
    (false, true, true, false) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文
第四十一条　违反本条例规定，供热单位不将供热增容费纳入供热行政主管部门监管的，由供热行政主管部门责令改正，拒不改正的，处一万元以上三万元以下罚款；供热单位将供热增容费挪做它用的，由供热行政主管部门责令改正，拒不改正的，处挪用金额二倍的罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_7643bc850a98_41 := inBand 1000000 3000000
theorem rule_7643bc850a98_41 (fen : Nat) :
    check_7643bc850a98_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_7643bc850a98_41 999999, check_7643bc850a98_41 1000000, check_7643bc850a98_41 3000000, check_7643bc850a98_41 3000001) =
    (false, true, true, false) := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第七条　出租汽车驾驶员应当符合下列条件：
（一）身体健康，无职业禁忌病；
（二）取得相应的机动车驾驶证；
（三）有三年以上的驾龄；
（四）三年内无重大以上交通责任事故记录；
（五）经业务知识考试合格，依法取得相应从业资格；
（六）法律、法规规定的其他条件。
全部条件 · 「出租汽车驾驶员应当符合下列条件：」
-/
def check_c8cff48f3701_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_c8cff48f3701_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c8cff48f3701_7 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_c8cff48f3701_7, and_assoc]
example : (check_c8cff48f3701_7 true true true true true true, check_c8cff48f3701_7 true true true true true false, check_c8cff48f3701_7 false true true true true true) =
    (true, false, false) := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第二十一条　交通运输主管部门受理投诉后，应当在受理之日起15日内作出处理决定；情况复杂的，应当在30日内处理完毕。
日数余量 · 「15日内」
-/
def check_c8cff48f3701_21 := remaining .day 15
theorem rule_c8cff48f3701_21 (used : Nat) :
    (∃ r : Int, check_c8cff48f3701_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c8cff48f3701_21 .day 14, check_c8cff48f3701_21 .day 15, check_c8cff48f3701_21 .day 16, check_c8cff48f3701_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第二十三条　未取得经营许可，擅自从事出租汽车客运经营活动的，由市、县（市）交通运输主管部门处三千元以上二万元以下的罚款。
罚款区间 · 「三千元以上二万元以下的罚款」
-/
def check_c8cff48f3701_23 := inBand 300000 2000000
theorem rule_c8cff48f3701_23 (fen : Nat) :
    check_c8cff48f3701_23 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_c8cff48f3701_23 299999, check_c8cff48f3701_23 300000, check_c8cff48f3701_23 2000000, check_c8cff48f3701_23 2000001) =
    (false, true, true, false) := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第二十四条　出租汽车经营者聘用无相应从业资格证的人员营运的，由市、县（市）交通运输主管部门责令改正，处二百元以上二千元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_c8cff48f3701_24 := inBand 20000 200000
theorem rule_c8cff48f3701_24 (fen : Nat) :
    check_c8cff48f3701_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c8cff48f3701_24 19999, check_c8cff48f3701_24 20000, check_c8cff48f3701_24 200000, check_c8cff48f3701_24 200001) =
    (false, true, true, false) := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第二十五条　倒卖、擅自转让出租汽车经营权的，由市、县（市）交通运输主管部门责令停止经营，处二千元以上一万元以下的罚款；有违法所得的，没收违法所得；情节严重的，由原许可机构吊销道路运输经营许可证。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_c8cff48f3701_25 := inBand 200000 1000000
theorem rule_c8cff48f3701_25 (fen : Nat) :
    check_c8cff48f3701_25 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_c8cff48f3701_25 199999, check_c8cff48f3701_25 200000, check_c8cff48f3701_25 1000000, check_c8cff48f3701_25 1000001) =
    (false, true, true, false) := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第二十六条　出租汽车驾驶员有下列行为之一的，由市、县（市）交通运输主管部门责令改正，处二百元以上二千元以下的罚款：
（一）拒载乘客或者未经乘客同意绕道行驶，或者营运途中无正当理由中断服务的；
（二）不按照规定使用顶灯、计程计价设备等客运服务设施的。
任一情形 · 「出租汽车驾驶员有下列行为之一的，由市、县（市）交通运输主管部门责令改正，处二百元以上二千元以下的罚款：」
-/
def check_c8cff48f3701_26 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c8cff48f3701_26 (x1 x2 : Bool) :
    check_c8cff48f3701_26 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c8cff48f3701_26]
example : (check_c8cff48f3701_26 false false, check_c8cff48f3701_26 false true, check_c8cff48f3701_26 true false) =
    (false, true, true) := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第二十七条　出租汽车异地驻点营运的，由市、县（市）交通运输主管部门责令改正，处五千元以上二万元以下的罚款；拒不改正的，责令停业整顿。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_c8cff48f3701_27 := inBand 500000 2000000
theorem rule_c8cff48f3701_27 (fen : Nat) :
    check_c8cff48f3701_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c8cff48f3701_27 499999, check_c8cff48f3701_27 500000, check_c8cff48f3701_27 2000000, check_c8cff48f3701_27 2000001) =
    (false, true, true, false) := by decide

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文
第二十三条　禁止下列影响环境卫生的行为：
（一）在公共场所随地吐痰、擤鼻涕、便溺；
（二）在公共场所乱扔烟头、纸屑、果皮（核）、口香糖、饮料瓶、废旧电池和一次性餐具、塑料等废弃物；
（三）在街巷和居住区焚烧垃圾、枯枝树叶和冥纸或者抛撒冥纸；
（四）乱倒垃圾、污水、渣土、粪便等污物；
（五）在街巷和居住区从事屠宰家畜家禽和加工肉类、水产品等影响公共环境卫生的经营活动；
（六）在街道两侧从事经营性废品收购和废弃物接纳作业；
（七）影响环境卫生的其他行为。
禁止行为 · 「禁止下列影响环境卫生的行为：」
-/
def check_0375b653bad7_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_0375b653bad7_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_0375b653bad7_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_0375b653bad7_23, and_assoc]
example : (check_0375b653bad7_23 false false false false false false false, check_0375b653bad7_23 false false false false false false true, check_0375b653bad7_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第八条　在本市设立房地产开发企业的，应当向市、县（市）审批服务部门申请登记。审批服务部门在对设立房地产开发企业申请登记进行审查时，应当征求同级房地产开发主管部门的意见。
房地产开发企业应当自领取营业执照之日起30日内，提交下列纸质或者电子材料，向登记机关所在地的房地产开发主管部门备案：
（一）营业执照复印件；
（二）企业章程；
（三）专业技术人员的资格证书和聘用合同。
日数余量 · 「自领取营业执照之日起30日内」
-/
def check_1b968d79ad37_8 := remaining .day 30
theorem rule_1b968d79ad37_8 (used : Nat) :
    (∃ r : Int, check_1b968d79ad37_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1b968d79ad37_8 .day 29, check_1b968d79ad37_8 .day 30, check_1b968d79ad37_8 .day 31, check_1b968d79ad37_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第九条　房地产开发企业分立、合并，变更名称、地址、法定代表人的，应当在营业执照变更后30日内，向原资质审批部门办理变更手续。
房地产开发企业终止业务活动的，应当向原资质审批部门办理注销资质证书。
日数余量 · 「30日内」
-/
def check_1b968d79ad37_9 := remaining .day 30
theorem rule_1b968d79ad37_9 (used : Nat) :
    (∃ r : Int, check_1b968d79ad37_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1b968d79ad37_9 .day 29, check_1b968d79ad37_9 .day 30, check_1b968d79ad37_9 .day 31, check_1b968d79ad37_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第二十一条　房地产开发企业应当收集、整理房地产开发项目各环节的文件资料，建立、健全房地产开发项目档案，并在房地产开发项目验收合格后15日内，向项目所在地城建档案馆移交房地产开发项目档案。
日数余量 · 「15日内」
-/
def check_1b968d79ad37_21 := remaining .day 15
theorem rule_1b968d79ad37_21 (used : Nat) :
    (∃ r : Int, check_1b968d79ad37_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1b968d79ad37_21 .day 14, check_1b968d79ad37_21 .day 15, check_1b968d79ad37_21 .day 16, check_1b968d79ad37_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第二十三条　转让房地产开发项目，转让人和受让人应当自土地使用权变更登记手续办理完毕之日起30日内，持房地产开发项目转让合同到房地产开发主管部门备案。
转让房地产开发项目时，尚未完成拆迁补偿安置的，原拆迁补偿安置合同中有关权利、义务随之转移。项目转让人应当书面通知被拆迁人。
日数余量 · 「自土地使用权变更登记手续办理完毕之日起30日内」
-/
def check_1b968d79ad37_23 := remaining .day 30
theorem rule_1b968d79ad37_23 (used : Nat) :
    (∃ r : Int, check_1b968d79ad37_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1b968d79ad37_23 .day 29, check_1b968d79ad37_23 .day 30, check_1b968d79ad37_23 .day 31, check_1b968d79ad37_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第二十八条　市、县（市）审批服务部门应当在受理商品房预售申请后10日内对审查合格的核发商品房预售许可证。不同意预售的，应当说明理由。
日数余量 · 「10日内」
-/
def check_1b968d79ad37_28 := remaining .day 10
theorem rule_1b968d79ad37_28 (used : Nat) :
    (∃ r : Int, check_1b968d79ad37_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_1b968d79ad37_28 .day 9, check_1b968d79ad37_28 .day 10, check_1b968d79ad37_28 .day 11, check_1b968d79ad37_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第三十条　房地产开发企业预售商品房，应当在签订商品房预售合同之日起三十日内，将预售合同报市、县（市）房地产开发主管部门和自然资源主管部门备案。
日数余量 · 「三十日内」
-/
def check_1b968d79ad37_30 := remaining .day 30
theorem rule_1b968d79ad37_30 (used : Nat) :
    (∃ r : Int, check_1b968d79ad37_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1b968d79ad37_30 .day 29, check_1b968d79ad37_30 .day 30, check_1b968d79ad37_30 .day 31, check_1b968d79ad37_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第三十一条　现售商品房，应当符合下列条件：
（一）具有企业法人营业执照和房地产开发企业资质证书；
（二）取得土地使用权证书；
（三）持有建设工程规划许可证和施工许可证；
（四）已通过竣工验收；
（五）配套基础设施和公共设施具备交付使用条件或者已确定施工进度和交付日期；
（六）前期物业管理方案已经落实；
（七）法律、法规规定的其他条件。
全部条件 · 「现售商品房，应当符合下列条件：」
-/
def check_1b968d79ad37_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_1b968d79ad37_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1b968d79ad37_31 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_1b968d79ad37_31, and_assoc]
example : (check_1b968d79ad37_31 true true true true true true true, check_1b968d79ad37_31 true true true true true true false, check_1b968d79ad37_31 false true true true true true true) =
    (true, false, false) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第四十条　违反本条例规定，未取得资质等级证书或者超越资质等级从事房地产开发经营的，由房地产开发主管部门根据国务院《城市房地产开发经营管理条例》的规定责令限期改正，处五万元以上十万元以下的罚款；逾期不改正的，由市场监管主管部门依法吊销营业执照。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_1b968d79ad37_40 := inBand 5000000 10000000
theorem rule_1b968d79ad37_40 (fen : Nat) :
    check_1b968d79ad37_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1b968d79ad37_40 4999999, check_1b968d79ad37_40 5000000, check_1b968d79ad37_40 10000000, check_1b968d79ad37_40 10000001) =
    (false, true, true, false) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第四十三条　违反本条例规定，未在销售场所公示或者公示虚假的商品房预售许可证、预售方案、销售进度控制表、商品房明码标价公示表、商品房买卖合同示范文本的，由房地产开发主管部门责令限期改正，并处五万元以上十万元以下的罚款；缺少其中一项或者其中一项是虚假的，由房地产开发主管部门责令限期改正，并处三万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_1b968d79ad37_43 := inBand 5000000 10000000
theorem rule_1b968d79ad37_43 (fen : Nat) :
    check_1b968d79ad37_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_1b968d79ad37_43 4999999, check_1b968d79ad37_43 5000000, check_1b968d79ad37_43 10000000, check_1b968d79ad37_43 10000001) =
    (false, true, true, false) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第四十六条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_1b968d79ad37_46 := reached 20250101
theorem rule_1b968d79ad37_46 (d : Nat) (h : check_1b968d79ad37_46 d) (later : Nat) (le : d ≤ later) :
    check_1b968d79ad37_46 later := reached_later h le
example : ¬ check_1b968d79ad37_46 20241231 ∧ check_1b968d79ad37_46 20250101 := by
  unfold check_1b968d79ad37_46 reached
  decide

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文
第三十七条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_919a965d6b6f_37 := reached 20250901
theorem rule_919a965d6b6f_37 (d : Nat) (h : check_919a965d6b6f_37 d) (later : Nat) (le : d ≤ later) :
    check_919a965d6b6f_37 later := reached_later h le
example : ¬ check_919a965d6b6f_37 20250831 ∧ check_919a965d6b6f_37 20250901 := by
  unfold check_919a965d6b6f_37 reached
  decide

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文
第二十一条　违反本条例规定，有下列情形之一的，由县（市、区）城市绿化行政主管部门责令停止侵害，可以处二百元以上二千元以下的罚款；造成损失的，依法赔偿损失；构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：
（一）擅自砍伐城市树木的；
（二）擅自移植城市树木的；
（三）擅自截除树木主干、去除树冠的。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_9a474c6cf8a8_21 := inBand 20000 200000
theorem rule_9a474c6cf8a8_21 (fen : Nat) :
    check_9a474c6cf8a8_21 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_9a474c6cf8a8_21 19999, check_9a474c6cf8a8_21 20000, check_9a474c6cf8a8_21 200000, check_9a474c6cf8a8_21 200001) =
    (false, true, true, false) := by decide

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文
第二十四条　本条例自2026年12月1日起施行。
施行日 · 「本条例自2026年12月1日起施行。」
-/
def check_9a474c6cf8a8_24 := reached 20261201
theorem rule_9a474c6cf8a8_24 (d : Nat) (h : check_9a474c6cf8a8_24 d) (later : Nat) (le : d ≤ later) :
    check_9a474c6cf8a8_24 later := reached_later h le
example : ¬ check_9a474c6cf8a8_24 20261130 ∧ check_9a474c6cf8a8_24 20261201 := by
  unfold check_9a474c6cf8a8_24 reached
  decide

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文
第四十六条　违反本条例第十四条第一项、第二项、第五项、第六项、第七项、第八项规定的，由市政设施主管部门责令限期改正，可以处二万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第十四条第九项规定的，由市政设施主管部门责令限期改正，给予警告，可以并处五十元以上五百元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def check_bf4c1a855f11_46 := inBand 5000 50000
theorem rule_bf4c1a855f11_46 (fen : Nat) :
    check_bf4c1a855f11_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_bf4c1a855f11_46 4999, check_bf4c1a855f11_46 5000, check_bf4c1a855f11_46 50000, check_bf4c1a855f11_46 50001) =
    (false, true, true, false) := by decide

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文
第四十八条　违反本条例第二十七条规定的行为之一的，由市政设施主管部门责令限期改正，逾期不改正的，处二百元以上一千元以下的罚款；有违法所得的，处一万元以上三万元以下的罚款；造成损失的，依法承担赔偿责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_bf4c1a855f11_48 := inBand 20000 100000
theorem rule_bf4c1a855f11_48 (fen : Nat) :
    check_bf4c1a855f11_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_bf4c1a855f11_48 19999, check_bf4c1a855f11_48 20000, check_bf4c1a855f11_48 100000, check_bf4c1a855f11_48 100001) =
    (false, true, true, false) := by decide

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文
第四十九条　违反本条例第三十四条第一至三项规定的，由市政设施主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；拒不改正的，对单位处五万元以上十万元以下的罚款，对个人处一万元以上二万元以下的罚款；造成严重后果的，对单位处十万元以上三十万元以下的罚款，对个人处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十四条第四项规定的，由市政设施主管部门责令限期改正，恢复原状；拒不改正的，处五千元以上一万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十四条第五项、第六项规定的，由市政设施主管部门责令限期改正，给予警告，并可以处五十元以上五百元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_bf4c1a855f11_49 := inBand 1000000 2000000
theorem rule_bf4c1a855f11_49 (fen : Nat) :
    check_bf4c1a855f11_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_bf4c1a855f11_49 999999, check_bf4c1a855f11_49 1000000, check_bf4c1a855f11_49 2000000, check_bf4c1a855f11_49 2000001) =
    (false, true, true, false) := by decide

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文
第五十二条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_bf4c1a855f11_52 := reached 20211101
theorem rule_bf4c1a855f11_52 (d : Nat) (h : check_bf4c1a855f11_52 d) (later : Nat) (le : d ≤ later) :
    check_bf4c1a855f11_52 later := reached_later h le
example : ¬ check_bf4c1a855f11_52 20211031 ∧ check_bf4c1a855f11_52 20211101 := by
  unfold check_bf4c1a855f11_52 reached
  decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文
第十条　从事建筑垃圾运输经营活动的单位，应当具备下列条件：
（一）依法注册的营利法人，有固定的办公场所、满足需要的停车场及与经营业务相适应的配套设施；
（二）依法取得《道路运输经营许可证》、《车辆营运证》，有符合道路货物运输规定条件的驾驶人员；
（三）运输车辆安装全密闭运输机械装置，并按照建筑垃圾运输车辆管理规范的要求，喷涂车身颜色、车辆标识，安装智能管控系统；
（四）有健全的企业管理制度。
市城市管理部门应当在接到申请之日起十五个工作日内作出决定。对符合条件的，核发建筑垃圾处置（运输）证和建筑垃圾运输车辆专用牌；不符合条件的，说明原因。
工作日数余量 · 「十五个工作日内」
-/
def check_254ddd4837d0_10 := remaining .workday 15
theorem rule_254ddd4837d0_10 (used : Nat) :
    (∃ r : Int, check_254ddd4837d0_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_254ddd4837d0_10 .workday 14, check_254ddd4837d0_10 .workday 15, check_254ddd4837d0_10 .workday 16, check_254ddd4837d0_10 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文
第二十九条　违反本条例规定，施工单位有下列情形之一的，由城市管理部门予以处罚：
（一）未在施工工地配备建筑垃圾管理人员的，责令限期改正；逾期不改正的，处五百元以上一千元以下的罚款；
（二）施工工地未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施的，责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治；
（三）建筑土方未及时清运，或者在场地内堆存时未采用密闭式防尘网遮盖的，责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
任一情形 · 「违反本条例规定，施工单位有下列情形之一的，由城市管理部门予以处罚：」
-/
def check_254ddd4837d0_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_254ddd4837d0_29 (x1 x2 x3 : Bool) :
    check_254ddd4837d0_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_254ddd4837d0_29, and_assoc]
example : (check_254ddd4837d0_29 false false false, check_254ddd4837d0_29 false false true, check_254ddd4837d0_29 true false false) =
    (false, true, true) := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文
第三十一条　违反本条例规定，施工单位将建筑垃圾交给个人或者未取得建筑垃圾处置（运输）证的单位处置的，由城市管理部门责令限期改正，给予警告，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_254ddd4837d0_31 := inBand 1000000 10000000
theorem rule_254ddd4837d0_31 (fen : Nat) :
    check_254ddd4837d0_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_254ddd4837d0_31 999999, check_254ddd4837d0_31 1000000, check_254ddd4837d0_31 10000000, check_254ddd4837d0_31 10000001) =
    (false, true, true, false) := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文
第三十二条　违反本条例规定，运输建筑垃圾的单位有下列情形之一的，由城市管理部门责令改正，处以罚款：
（一）运输车辆未采取密闭或者其他措施防止物料遗撒，或者未按照规定路线行驶的，责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶；
（二）运输过程中丢弃、抛撒、遗撒或者随意倾倒建筑垃圾的，责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担；
（三）承运的建筑垃圾未经核准处置的，给予警告，并处五千元以上三万元以下的罚款；
（四）将建筑垃圾运输至未经核准的消纳场的，按每车次处一万元的罚款；
（五）运输车辆未悬挂建筑垃圾运输车辆专用牌或者未随车携带建筑垃圾处置（运输）证的，按每车次处五百元的罚款。
任一情形 · 「违反本条例规定，运输建筑垃圾的单位有下列情形之一的，由城市管理部门责令改正，处以罚款：」
-/
def check_254ddd4837d0_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_254ddd4837d0_32 (x1 x2 x3 x4 x5 : Bool) :
    check_254ddd4837d0_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_254ddd4837d0_32, and_assoc]
example : (check_254ddd4837d0_32 false false false false false, check_254ddd4837d0_32 false false false false true, check_254ddd4837d0_32 true false false false false) =
    (false, true, true) := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文
第三十三条　违反本条例规定，建筑垃圾消纳场的管理单位有下列情形之一的，由城市管理部门责令限期改正；逾期不改正的，处五百元以上一千元以下的罚款：
（一）未保持消纳场设备、设施正常使用的；
（二）未对进入消纳场的运输车辆和建筑垃圾进行记录和数据汇总的。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_254ddd4837d0_33 := inBand 50000 100000
theorem rule_254ddd4837d0_33 (fen : Nat) :
    check_254ddd4837d0_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_254ddd4837d0_33 49999, check_254ddd4837d0_33 50000, check_254ddd4837d0_33 100000, check_254ddd4837d0_33 100001) =
    (false, true, true, false) := by decide

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文
第三十五条　违反本条例规定，建设单位有下列行为之一的，由县级以上人民政府建设或者住房保障主管部门责令限期改正，并处三万元以上五万元以下的罚款：
（一）未经设计单位确认，未经施工图设计文件审查机构重新审查，擅自变更建筑工程节能设计的；
（二）未按规定在施工现场、房屋销售现场公示建筑工程的节能信息的。
任一情形 · 「违反本条例规定，建设单位有下列行为之一的，由县级以上人民政府建设或者住房保障主管部门责令限期改正，并处三万元以上五万元以下的罚款：」
-/
def check_7a9044e63150_35 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7a9044e63150_35 (x1 x2 : Bool) :
    check_7a9044e63150_35 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7a9044e63150_35]
example : (check_7a9044e63150_35 false false, check_7a9044e63150_35 false true, check_7a9044e63150_35 true false) =
    (false, true, true) := by decide

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文
第三十六条　违反本条例规定，设计单位有下列行为之一的，由县级以上人民政府建设主管部门责令限期改正，并处二万元以上三万元以下的罚款：
（一）未按规定在施工图设计文件中编制建筑节能专篇的；
（二）建筑物各围护结构传热系数设计值不符合节能设计标准，且不能提供合理依据的；
（三）施工图设计文件中建筑节能设计数据与设计建筑不符的。
任一情形 · 「违反本条例规定，设计单位有下列行为之一的，由县级以上人民政府建设主管部门责令限期改正，并处二万元以上三万元以下的罚款：」
-/
def check_7a9044e63150_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7a9044e63150_36 (x1 x2 x3 : Bool) :
    check_7a9044e63150_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7a9044e63150_36, and_assoc]
example : (check_7a9044e63150_36 false false false, check_7a9044e63150_36 false false true, check_7a9044e63150_36 true false false) =
    (false, true, true) := by decide

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文
第三十七条　违反本条例规定，施工图设计文件审查机构有下列行为之一的，由县级以上人民政府建设主管部门责令限期改正，并处一万元以上二万元以下的罚款：
（一）对设计单位出现本条例第三十六条（一）至（三）项所列行为，仍出具施工图审查合格书的；
（二）出具的施工图审查报告中节能数据同施工图设计文件中节能数据不符的。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_7a9044e63150_37 := inBand 1000000 2000000
theorem rule_7a9044e63150_37 (fen : Nat) :
    check_7a9044e63150_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_7a9044e63150_37 999999, check_7a9044e63150_37 1000000, check_7a9044e63150_37 2000000, check_7a9044e63150_37 2000001) =
    (false, true, true, false) := by decide

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文
第三十九条　违反本条例规定，监理单位有下列行为之一的，由县级以上人民政府建设主管部门责令限期改正，并处一万元以上三万元以下的罚款：
（一）未对施工单位编制的建筑节能工程施工技术方案进行审查，同意其进行建筑节能工程施工的；
（二）施工单位不按照施工图设计文件的要求施工，未要求施工单位改正或者施工单位拒不改正，未及时向建设单位和工程所在地建设主管部门报告的；
（三）对达不到施工图设计文件要求的建筑工程出具建筑节能工程质量评估报告的。
任一情形 · 「违反本条例规定，监理单位有下列行为之一的，由县级以上人民政府建设主管部门责令限期改正，并处一万元以上三万元以下的罚款：」
-/
def check_7a9044e63150_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7a9044e63150_39 (x1 x2 x3 : Bool) :
    check_7a9044e63150_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7a9044e63150_39, and_assoc]
example : (check_7a9044e63150_39 false false false, check_7a9044e63150_39 false false true, check_7a9044e63150_39 true false false) =
    (false, true, true) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第十二条　因举办大型文化、旅游、体育、经贸以及节日庆典等活动需要临时设置户外广告设施的，设置者应当提前七日向市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门提出申请，并提供下列材料：
（一）设置户外广告设施申请表；
（二）营业执照或者组织机构代码证等复印件；
（三）设置户外广告设施的位置示意图及效果图；
（四）活动批准文件；
（五）法律、法规规定的其他材料。
临时户外广告设施设置期限应当与批准的活动期限一致，设置者应当于设置期满后三日内自行拆除，逾期不拆除的，由市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门代为拆除，费用由设置者承担。
日数余量 · 「三日内」
-/
def check_eb1a1ed4a351_12 := remaining .day 3
theorem rule_eb1a1ed4a351_12 (used : Nat) :
    (∃ r : Int, check_eb1a1ed4a351_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_eb1a1ed4a351_12 .day 2, check_eb1a1ed4a351_12 .day 3, check_eb1a1ed4a351_12 .day 4, check_eb1a1ed4a351_12 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第十九条　有下列情形之一的，禁止设置户外广告：
（一）利用交通标志、道路隔离栏等交通安全设施和消防设施的；
（二）影响交通安全设施、交通标志、市政公共设施、消防设施、无障碍设施使用的；
（三）影响道路交通安全畅通的；
（四）妨碍生产生活、影响观瞻，损害城市容貌或者设置后可能产生不良影响的；
（五）危及建（构）筑物安全、公共安全的；
（六）遮挡建筑物玻璃窗的；
（七）占用城市湿地、绿地，影响城市绿化景观、树木生长的；
（八）户外广告设置规划规定的其他禁止设置情形。
任一情形 · 「有下列情形之一的，禁止设置户外广告：」
-/
def check_eb1a1ed4a351_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_eb1a1ed4a351_19 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_eb1a1ed4a351_19 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_eb1a1ed4a351_19, and_assoc]
example : (check_eb1a1ed4a351_19 false false false false false false false false, check_eb1a1ed4a351_19 false false false false false false false true, check_eb1a1ed4a351_19 true false false false false false false false) =
    (false, true, true) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第二十三条　户外广告设施应当经验收合格后，方可投入使用。
户外广告设施竣工后，户外广告设置者应当组织设计、施工、监理等机构，依据有关国家标准、技术规范对工程质量进行验收。户外广告设置者应当自验收合格之日起十五日内将验收报告报送市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门备案。户外广告验收报告应当载明户外广告设施的安全使用期限。
日数余量 · 「自验收合格之日起十五日内」
-/
def check_eb1a1ed4a351_23 := remaining .day 15
theorem rule_eb1a1ed4a351_23 (used : Nat) :
    (∃ r : Int, check_eb1a1ed4a351_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_eb1a1ed4a351_23 .day 14, check_eb1a1ed4a351_23 .day 15, check_eb1a1ed4a351_23 .day 16, check_eb1a1ed4a351_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第三十一条　市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门应当自核发、撤销、注销户外广告设施设置许可证之日起七日内，书面告知工商行政管理部门。
工商行政管理部门应当自核发、撤销、注销户外广告登记证之日起七日内，书面告知市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门。
建（构）筑物外立面预留户外广告规划位置的，规划主管部门应当自核发建设工程规划许可证之日起七日内，将有关户外广告预留位置的规划要求书面告知市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门。
日数余量 · 「自核发、撤销、注销户外广告设施设置许可证之日起七日内」
-/
def check_eb1a1ed4a351_31 := remaining .day 7
theorem rule_eb1a1ed4a351_31 (used : Nat) :
    (∃ r : Int, check_eb1a1ed4a351_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_eb1a1ed4a351_31 .day 6, check_eb1a1ed4a351_31 .day 7, check_eb1a1ed4a351_31 .day 8, check_eb1a1ed4a351_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第三十四条　市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门应当建立户外广告设施设置举报、投诉受理制度，对属于其职责范围内的事项，应当自接到举报或者投诉之日起五日内进行核查、处理、反馈；对不属于其职责范围内的事项，应当及时移送有关部门。
受理举报、投诉和受理移送举报、投诉的部门及其工作人员，应当为举报人、投诉人保密。
日数余量 · 「自接到举报或者投诉之日起五日内」
-/
def check_eb1a1ed4a351_34 := remaining .day 5
theorem rule_eb1a1ed4a351_34 (used : Nat) :
    (∃ r : Int, check_eb1a1ed4a351_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_eb1a1ed4a351_34 .day 4, check_eb1a1ed4a351_34 .day 5, check_eb1a1ed4a351_34 .day 6, check_eb1a1ed4a351_34 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第三十六条　违反本条例规定，有下列情形之一的，由市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门责令限期改正；逾期不改正的，予以拆除，处一万元以上五万元以下罚款：
（一）未经批准擅自设置户外广告设施的;
（二）户外广告设置许可期满，未申请办理延期手续且未拆除户外广告设施的；
（三）经批准的临时户外广告设施，设置期满后不按照规定时间拆除的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_eb1a1ed4a351_36 := inBand 1000000 5000000
theorem rule_eb1a1ed4a351_36 (fen : Nat) :
    check_eb1a1ed4a351_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_eb1a1ed4a351_36 999999, check_eb1a1ed4a351_36 1000000, check_eb1a1ed4a351_36 5000000, check_eb1a1ed4a351_36 5000001) =
    (false, true, true, false) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第三十七条　违反本条例规定，有下列情形之一的，由市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门责令限期改正；逾期不改正的，予以拆除，可以处五千元以上一万元以下罚款：
(一)未经批准擅自变更户外广告设施的规格、结构、色彩、材质等许可事项的；
(二)违反户外广告设置技术规范设置的；
(三)户外广告设施存在安全隐患，户外广告设置者未在限期内采取措施排除安全隐患的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_eb1a1ed4a351_37 := inBand 500000 1000000
theorem rule_eb1a1ed4a351_37 (fen : Nat) :
    check_eb1a1ed4a351_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_eb1a1ed4a351_37 499999, check_eb1a1ed4a351_37 500000, check_eb1a1ed4a351_37 1000000, check_eb1a1ed4a351_37 1000001) =
    (false, true, true, false) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第三十八条　违反本条例规定，未按规定报备户外广告设施验收报告和提交检测报告的，由市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门责令限期改正；逾期不改正的，处五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_eb1a1ed4a351_38 := inBand 50000 300000
theorem rule_eb1a1ed4a351_38 (fen : Nat) :
    check_eb1a1ed4a351_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_eb1a1ed4a351_38 49999, check_eb1a1ed4a351_38 50000, check_eb1a1ed4a351_38 300000, check_eb1a1ed4a351_38 300001) =
    (false, true, true, false) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第三十九条　违反本条例规定，以虚假文件或者以其他欺骗手段取得户外广告设置许可的以及涂改、出租、出借、转让户外广告设置许可证的，由市城市管理部门或者县（市）人民政府负责户外广告设施设置管理的部门撤销户外广告设置许可，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_eb1a1ed4a351_39 := inBand 300000 3000000
theorem rule_eb1a1ed4a351_39 (fen : Nat) :
    check_eb1a1ed4a351_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_eb1a1ed4a351_39 299999, check_eb1a1ed4a351_39 300000, check_eb1a1ed4a351_39 3000000, check_eb1a1ed4a351_39 3000001) =
    (false, true, true, false) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第四十条　违反本条例规定，设置户外广告影响交通安全设施和交通标志使用以及妨碍安全视距、影响通行的，由公安机关交通管理部门责令行为人排除妨碍；拒不执行的，处二百元以上二千元以下罚款，并强制排除妨碍，所需费用由行为人承担。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_eb1a1ed4a351_40 := inBand 20000 200000
theorem rule_eb1a1ed4a351_40 (fen : Nat) :
    check_eb1a1ed4a351_40 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_eb1a1ed4a351_40 19999, check_eb1a1ed4a351_40 20000, check_eb1a1ed4a351_40 200000, check_eb1a1ed4a351_40 200001) =
    (false, true, true, false) := by decide

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文
第四条　房地产经纪机构自取得营业执照之日起三十日内，应当持下列资料到经营场所所在地的房产行政主管部门登记备案：
（一）营业执照；
（二）固定经营场所的房屋所有权证书或者房屋租赁证明；
（三）注册资本或者出资额的验资证明；
（四）法定代表人或者负责人的身份证明；
（五）从业人员的专业资格证明资料、劳动合同。
房产行政主管部门应当自受理备案申请之日起三个工作日内，审查完毕，对符合备案条件的，应当出具备案证明，并向社会公示。
本条例施行前设立的房地产经纪机构，应当在本条例实施后三个月内，到所在地房产行政主管部门办理备案手续。
外省、市房地产经纪机构在本市开展房地产经纪活动的，应当持第一款所列资料，到市房产行政主管部门办理备案。
日数余量 · 「自取得营业执照之日起三十日内」
-/
def check_8ceb8cde86d1_4 := remaining .day 30
theorem rule_8ceb8cde86d1_4 (used : Nat) :
    (∃ r : Int, check_8ceb8cde86d1_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8ceb8cde86d1_4 .day 29, check_8ceb8cde86d1_4 .day 30, check_8ceb8cde86d1_4 .day 31, check_8ceb8cde86d1_4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文
第十六条　房地产经纪机构及其从业人员，在房地产经纪活动中不得有下列行为：
（一）恶意串通，损害委托人合法权益；
（二）以虚假信息骗取经纪费、服务费等费用；
（三）代收房屋交易价款；
（四）谋取合同约定以外的酬金或者其他财物；
（五）利用工作之便直接或者协助他人炒卖房号、囤房惜售；
（六）允许他人以自己的名义从事房地产经纪业务。
禁止行为 · 「房地产经纪机构及其从业人员，在房地产经纪活动中不得有下列行为：」
-/
def check_8ceb8cde86d1_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8ceb8cde86d1_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8ceb8cde86d1_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8ceb8cde86d1_16, and_assoc]
example : (check_8ceb8cde86d1_16 false false false false false false, check_8ceb8cde86d1_16 false false false false false true, check_8ceb8cde86d1_16 true false false false false false) =
    (false, true, true) := by decide

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文
第十七条　有下列情形之一的，房地产经纪机构不得提供经纪服务：
（一）擅自转租、转借、转让公有住房或者公有住房使用权的；
（二）未依法登记领取权属证书或者未取得商品房预售许可证；
（三）房屋权属有争议或者权属证书内容与标的物不符的；
（四）共有房产租售未经其他共有人书面同意的；
（五）被依法收回土地使用权的；
（六）司法机关或者行政机关依法限制房产权利的；
（七）代管的房产无法定所有人签署委托书的；
（八）其他依法禁止房屋权属转移的。
任一情形 · 「有下列情形之一的，房地产经纪机构不得提供经纪服务：」
-/
def check_8ceb8cde86d1_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_8ceb8cde86d1_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_8ceb8cde86d1_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_8ceb8cde86d1_17, and_assoc]
example : (check_8ceb8cde86d1_17 false false false false false false false false, check_8ceb8cde86d1_17 false false false false false false false true, check_8ceb8cde86d1_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文
第二十条　违反本条例第四条规定，房地产经纪机构未按规定备案的，由房产行政主管部门责令改正，逾期不改正的，处以三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_8ceb8cde86d1_20 := inBand 300000 500000
theorem rule_8ceb8cde86d1_20 (fen : Nat) :
    check_8ceb8cde86d1_20 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_8ceb8cde86d1_20 299999, check_8ceb8cde86d1_20 300000, check_8ceb8cde86d1_20 500000, check_8ceb8cde86d1_20 500001) =
    (false, true, true, false) := by decide

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文
第二十一条　违反本条例规定，房地产经纪机构及其从业人员有本条例第十六条规定行为之一的，由房产行政主管部门责令停止违法行为，没收违法所得，并处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8ceb8cde86d1_21 := inBand 1000000 3000000
theorem rule_8ceb8cde86d1_21 (fen : Nat) :
    check_8ceb8cde86d1_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8ceb8cde86d1_21 999999, check_8ceb8cde86d1_21 1000000, check_8ceb8cde86d1_21 3000000, check_8ceb8cde86d1_21 3000001) =
    (false, true, true, false) := by decide

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文
第二十二条　违反本条例规定，房地产经纪机构为本条例第十七条所列情形之一提供服务的，由房产行政主管部门责令限期改正，逾期不改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_8ceb8cde86d1_22 := inBand 500000 1000000
theorem rule_8ceb8cde86d1_22 (fen : Nat) :
    check_8ceb8cde86d1_22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8ceb8cde86d1_22 499999, check_8ceb8cde86d1_22 500000, check_8ceb8cde86d1_22 1000000, check_8ceb8cde86d1_22 1000001) =
    (false, true, true, false) := by decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文
第四条　有下列情形之一的，应当纳入房屋租赁管理：
（一）以联营、承包等名义提供非住宅房屋给他人使用，取得固定收益或者分成收入而不承担经营风险的；
（二）将非住宅房屋以隔间、柜台、摊位等方式分割提供给他人使用，由使用人支付约定价金的。
任一情形 · 「有下列情形之一的，应当纳入房屋租赁管理：」
-/
def check_a5bef903a226_4 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a5bef903a226_4 (x1 x2 : Bool) :
    check_a5bef903a226_4 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a5bef903a226_4]
example : (check_a5bef903a226_4 false false, check_a5bef903a226_4 false true, check_a5bef903a226_4 true false) =
    (false, true, true) := by decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文
第七条　房产管理部门应当在收到房屋租赁登记资料之日起三日内，对符合本条例规定的，开具房屋租赁登记备案证明。
日数余量 · 「三日内」
-/
def check_a5bef903a226_7 := remaining .day 3
theorem rule_a5bef903a226_7 (used : Nat) :
    (∃ r : Int, check_a5bef903a226_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a5bef903a226_7 .day 2, check_a5bef903a226_7 .day 3, check_a5bef903a226_7 .day 4, check_a5bef903a226_7 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文
第十二条　有下列情形之一的，房屋不得出租：
（一）属于违法建筑的；
（二）已公告列入房屋征收范围的；
（三）不符合安全、防灾等工程建设强制性标准的；
（四）违反规定改变房屋使用性质的；
（五）其他法律、法规规定禁止租赁的房屋。
任一情形 · 「有下列情形之一的，房屋不得出租：」
-/
def check_a5bef903a226_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a5bef903a226_12 (x1 x2 x3 x4 x5 : Bool) :
    check_a5bef903a226_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a5bef903a226_12, and_assoc]
example : (check_a5bef903a226_12 false false false false false, check_a5bef903a226_12 false false false false true, check_a5bef903a226_12 true false false false false) =
    (false, true, true) := by decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文
第二十六条　违反本条例规定，未办理房屋租赁登记备案的，由房产管理部门责令限期改正，个人逾期不改正的，处以一千元以下罚款；单位逾期不改的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_a5bef903a226_26 := inBand 100000 1000000
theorem rule_a5bef903a226_26 (fen : Nat) :
    check_a5bef903a226_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a5bef903a226_26 99999, check_a5bef903a226_26 100000, check_a5bef903a226_26 1000000, check_a5bef903a226_26 1000001) =
    (false, true, true, false) := by decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文
第二十九条　违反本条例规定，通过经纪机构订立房屋租赁合同的，经纪机构未代为办理房屋租赁登记备案的，由房产管理部门，责令限期改正，记入信用档案，逾期不改正的，对经纪机构处以一万元以上三万元以下罚款。
经纪机构代理不符合出租条件房屋的，由房产管理部门，责令限期改正，记入信用档案，逾期不改正的，对经纪机构处以五千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a5bef903a226_29 := inBand 1000000 3000000
theorem rule_a5bef903a226_29 (fen : Nat) :
    check_a5bef903a226_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a5bef903a226_29 999999, check_a5bef903a226_29 1000000, check_a5bef903a226_29 3000000, check_a5bef903a226_29 3000001) =
    (false, true, true, false) := by decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文
第三十条　房屋出租人违反本条例规定，有下列行为之一的，由公安机关依照职权予以处理：
（一）将房屋出租给无身份证件的人居住，或者不按规定登记承租人姓名、身份证件种类和号码的；
（二）明知承租人利用出租房屋进行犯罪活动，不向公安机关报告的。
任一情形 · 「房屋出租人违反本条例规定，有下列行为之一的，由公安机关依照职权予以处理：」
-/
def check_a5bef903a226_30 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a5bef903a226_30 (x1 x2 : Bool) :
    check_a5bef903a226_30 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a5bef903a226_30]
example : (check_a5bef903a226_30 false false, check_a5bef903a226_30 false true, check_a5bef903a226_30 true false) =
    (false, true, true) := by decide

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文
第十九条　违反本条例规定，机动车排放检验机构在机动车排放检验过程中弄虚作假、出具虚假报告的，由生态环境主管部门没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，并处五十万元以上二百万元以下的罚款，有许可证的吊销许可证，禁止从事上述业务，报经有批准权的人民政府批准，责令停业、关闭。
有前款规定情形的，由生态环境主管部门对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款，五年内禁止从事前款规定的业务；情节严重的，十年内禁止从事前款规定的业务。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_ea280a278b33_19 := inBand 10000000 50000000
theorem rule_ea280a278b33_19 (fen : Nat) :
    check_ea280a278b33_19 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_ea280a278b33_19 9999999, check_ea280a278b33_19 10000000, check_ea280a278b33_19 50000000, check_ea280a278b33_19 50000001) =
    (false, true, true, false) := by decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文
第三十八条　有下列情形之一的，对取用地下水的取水许可申请不予批准：
（一）不符合地下水取水总量控制、地下水水位控制要求；
（二）不符合限制开采区取用水规定；
（三）不符合行业用水定额和节水规定；
（四）不符合强制性国家标准；
（五）水资源紧缺或者生态脆弱地区新建、改建、扩建高耗水项目；
（六）违反法律、法规的规定开垦种植而取用地下水。
任一情形 · 「有下列情形之一的，对取用地下水的取水许可申请不予批准：」
-/
def check_7a952116babf_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7a952116babf_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7a952116babf_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7a952116babf_38, and_assoc]
example : (check_7a952116babf_38 false false false false false false, check_7a952116babf_38 false false false false false true, check_7a952116babf_38 true false false false false false) =
    (false, true, true) := by decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文
第四十七条　取水单位和个人不按照规定报送年度取水情况，拒绝接受监督检查或者弄虚作假的，由县（市、区）人民政府水行政主管部门责令停止违法行为，限期改正，处五千元以上二万元以下的罚款；情节严重的，依法吊销取水许可证。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_7a952116babf_47 := inBand 500000 2000000
theorem rule_7a952116babf_47 (fen : Nat) :
    check_7a952116babf_47 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_7a952116babf_47 499999, check_7a952116babf_47 500000, check_7a952116babf_47 2000000, check_7a952116babf_47 2000001) =
    (false, true, true, false) := by decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文
第四十八条　拒不执行批准取水的部门作出的取水量限制决定的，由县（市、区）人民政府水行政主管部门责令停止违法行为，限期改正，处二万元以上十万元以下的罚款；逾期拒不改正或者情节严重的，依法吊销取水许可证。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_7a952116babf_48 := inBand 2000000 10000000
theorem rule_7a952116babf_48 (fen : Nat) :
    check_7a952116babf_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_7a952116babf_48 1999999, check_7a952116babf_48 2000000, check_7a952116babf_48 10000000, check_7a952116babf_48 10000001) =
    (false, true, true, false) := by decide

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
原文
第六条　对乱涂写、乱刻画、乱张贴的内容违反有关法律、法规的，城市管理部门应当按照下列规定处理：
（一）涉嫌伪造、变造或者买卖国家机关、社会团体、企（事）业单位或者其他组织的公文、证件、证明文件、印章的，移送公安机关依法查处；
（二）涉嫌买卖假发票的，移送税务部门依法查处；
（三）涉嫌非法行医的，移送卫生部门依法查处；
（四）涉嫌违反其他法律、法规的，移送有关部门依法查处。
对移送的案件，公安、税务、卫生等部门应当在处理完毕后十五日内将处理结果书面反馈城市管理部门。
日数余量 · 「十五日内」
-/
def check_c15825dd3461_6 := remaining .day 15
theorem rule_c15825dd3461_6 (used : Nat) :
    (∃ r : Int, check_c15825dd3461_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c15825dd3461_6 .day 14, check_c15825dd3461_6 .day 15, check_c15825dd3461_6 .day 16, check_c15825dd3461_6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
原文
第十条　违反本办法规定，行为人擅自在城市建筑物、构筑物、树木、市政设施上涂写、刻画、张贴的，由城市管理部门责令予以清除，并处以五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_c15825dd3461_10 := inBand 50000 100000
theorem rule_c15825dd3461_10 (fen : Nat) :
    check_c15825dd3461_10 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c15825dd3461_10 49999, check_c15825dd3461_10 50000, check_c15825dd3461_10 100000, check_c15825dd3461_10 100001) =
    (false, true, true, false) := by decide

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文
第二十八条　违反本条例第十八条第一款规定，单位和个人侵占、擅自挖掘、拆除、改动海绵城市设施及其配套监测设施的，由住房和城乡建设、城市管理（综合执法）等相关行政主管部门依照职权责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期未改正的，对单位处五千元以上五万元以下罚款，对个人处二百元以上二千元以下罚款；造成严重后果的，对单位处五万元以上十万元以下罚款，对个人处二千元以上五千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3d73bede9706_28 := inBand 500000 5000000
theorem rule_3d73bede9706_28 (fen : Nat) :
    check_3d73bede9706_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3d73bede9706_28 499999, check_3d73bede9706_28 500000, check_3d73bede9706_28 5000000, check_3d73bede9706_28 5000001) =
    (false, true, true, false) := by decide

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文
第三十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_3d73bede9706_32 := reached 20250101
theorem rule_3d73bede9706_32 (d : Nat) (h : check_3d73bede9706_32 d) (later : Nat) (le : d ≤ later) :
    check_3d73bede9706_32 later := reached_later h le
example : ¬ check_3d73bede9706_32 20241231 ∧ check_3d73bede9706_32 20250101 := by
  unfold check_3d73bede9706_32 reached
  decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第十七条　燃气经营实行许可证制度。从事燃气经营活动的企业，应当向市人民政府审批服务部门申请并提交相关材料，审批服务部门自受理之日起二十个工作日内对申请事项进行审查，并会同燃气管理部门进行实地勘验。符合许可条件的，作出行政许可的决定，核发燃气经营许可证，并向社会公示；不符合许可条件的，应当予以书面答复。
取得燃气经营许可的企业，应当依照许可的经营类别、区域和期限等从事燃气经营活动。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_874ad26f884a_17 := remaining .workday 20
theorem rule_874ad26f884a_17 (used : Nat) :
    (∃ r : Int, check_874ad26f884a_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_874ad26f884a_17 .workday 19, check_874ad26f884a_17 .workday 20, check_874ad26f884a_17 .workday 21, check_874ad26f884a_17 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第十九条　设立燃气经营企业应当具备下列条件：
（一）符合燃气发展规划要求；
（二）有符合国家标准的燃气气源和燃气设施；
（三）有固定的经营场所、完善的安全管理制度和健全的经营方案；
（四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
（五）法律、法规规定的其他条件。
全部条件 · 「设立燃气经营企业应当具备下列条件：」
-/
def check_874ad26f884a_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_874ad26f884a_19 (x1 x2 x3 x4 x5 : Bool) :
    check_874ad26f884a_19 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_874ad26f884a_19, and_assoc]
example : (check_874ad26f884a_19 true true true true true, check_874ad26f884a_19 true true true true false, check_874ad26f884a_19 false true true true true) =
    (true, false, false) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第二十五条　燃气经营企业不得有下列行为：
（一）在不具备安全条件的场所储存燃气；
（二）向不具备安全条件的场所供气；
（三）用贮罐、槽车直接向气瓶充装燃气或者用气瓶相互倒灌燃气；
（四）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（五）向无燃气经营许可证的企业或者个人提供用于经营的燃气；
（六）充装未经检验、检验不合格或者非自有的燃气气瓶；
（七）向餐饮及居民家庭用户提供气液两相气瓶和液相瓶；
（八）无故停止供气；
（九）要求燃气用户购买其指定的产品或者接受其提供的服务；
（十）法律、法规禁止的其他行为。
禁止行为 · 「燃气经营企业不得有下列行为：」
-/
def check_874ad26f884a_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_874ad26f884a_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_874ad26f884a_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_874ad26f884a_25, and_assoc]
example : (check_874ad26f884a_25 false false false false false false false false false false, check_874ad26f884a_25 false false false false false false false false false true, check_874ad26f884a_25 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第三十二条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）在不具备安全条件的场所储存、使用燃气；
（四）盗用燃气、改变燃气用途或者转供燃气；
（五）在同一用气场所内使用两种以上气源；
（六）实施危害室内燃气设施安全的装饰、装修活动；
（七）拒绝配合燃气经营企业对燃气设施进行巡查、检测、维修、维护和入户安全检查；
（八）自行安装、改装、拆除户内燃气设施和燃气计量装置；
（九）安装、使用不符合气源要求或者存在安全隐患的燃气燃烧器具；
（十）使用不具有熄火保护装置的燃气灶；
（十一）拒绝对燃气安全隐患及时整改；
（十二）法律、法规禁止的其他行为。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_874ad26f884a_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_874ad26f884a_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_874ad26f884a_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_874ad26f884a_32, and_assoc]
example : (check_874ad26f884a_32 false false false false false false false false false false false false, check_874ad26f884a_32 false false false false false false false false false false false true, check_874ad26f884a_32 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第三十三条　瓶装燃气用户及相关单位和个人，除应当遵守本条例第三十二条的规定外，还不得有下列行为：
（一）使用非法制造、非法改装以及报废的气瓶和超期限未检验或者检验不合格的气瓶；
（二）违规使用气液两相气瓶和瓶组供气；
（三）在高层民用建筑、地下室和半地下室、密闭空间等场所使用瓶装燃气；
（四）将气瓶放置于室内人员就餐场所；
（五）破坏或者改变电子标签、气瓶标识；
（六）擅自处理气瓶内的残液或者更换气瓶减压装置；
（七）加热、撞击、倒卧、曝晒气瓶；
（八）擅自安装可调节出口压力的调压器；
（九）法律、法规禁止的其他行为。
禁止行为 · 「瓶装燃气用户及相关单位和个人，除应当遵守本条例第三十二条的规定外，还不得有下列行为：」
-/
def check_874ad26f884a_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_874ad26f884a_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_874ad26f884a_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_874ad26f884a_33, and_assoc]
example : (check_874ad26f884a_33 false false false false false false false false false, check_874ad26f884a_33 false false false false false false false false true, check_874ad26f884a_33 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第四十一条　新建、扩建、改建建设工程，不得影响燃气设施安全。
建设单位在开工前，应当查明建设工程施工范围内燃气管线的相关情况；燃气管理部门、城建档案管理机构、燃气经营企业以及其他有关部门和单位应当在接到查询申请后三日内提供相关资料。
建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营企业共同制定燃气设施保护方案。建设单位、施工单位应当采取相应的安全保护措施，确保燃气设施运行安全；管道燃气经营企业应当派专业人员进行现场指导。法律、法规另有规定的，依照有关法律、法规的规定执行。安全保护措施所需费用由建设单位或者施工单位承担。
建设工程施工造成燃气设施损坏的，施工单位应当协助燃气经营企业进行抢修，并依法承担赔偿责任。
日数余量 · 「三日内」
-/
def check_874ad26f884a_41 := remaining .day 3
theorem rule_874ad26f884a_41 (used : Nat) :
    (∃ r : Int, check_874ad26f884a_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_874ad26f884a_41 .day 2, check_874ad26f884a_41 .day 3, check_874ad26f884a_41 .day 4, check_874ad26f884a_41 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第四十六条　违反本条例规定，未取得燃气经营许可证从事燃气经营活动的，由燃气管理部门责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任。
违反本条例规定，燃气经营企业不按照燃气经营许可证的规定从事燃气经营活动的，由燃气管理部门责令限期改正，处三万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_874ad26f884a_46 := inBand 5000000 50000000
theorem rule_874ad26f884a_46 (fen : Nat) :
    check_874ad26f884a_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_874ad26f884a_46 4999999, check_874ad26f884a_46 5000000, check_874ad26f884a_46 50000000, check_874ad26f884a_46 50000001) =
    (false, true, true, false) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第四十七条　违反本条例规定，燃气经营企业具有下列情形之一的，由燃气管理部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）向不具备安全条件的场所提供燃气的；
（二）未落实实名购气制度的；
（三）未通过电子标签等信息技术手段对气瓶进行识别和追溯的；
（四）接到燃气泄漏报修后，未立即派人到现场抢修的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_874ad26f884a_47 := inBand 1000000 10000000
theorem rule_874ad26f884a_47 (fen : Nat) :
    check_874ad26f884a_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_874ad26f884a_47 999999, check_874ad26f884a_47 1000000, check_874ad26f884a_47 10000000, check_874ad26f884a_47 10000001) =
    (false, true, true, false) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第四十八条　违反本条例规定，燃气用户及相关单位和个人有下列行为之一的，由燃气管理部门责令限期改正；逾期不改正的，对单位可以处一万元以上十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）违规使用气液两相气瓶和瓶组供气的；
（二）擅自处理气瓶内的残液或者更换气瓶减压装置的；
（三）加热、撞击、倒卧、曝晒气瓶的；
（四）实施危害室内燃气设施安全的装饰、装修活动的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_874ad26f884a_48 := inBand 1000000 10000000
theorem rule_874ad26f884a_48 (fen : Nat) :
    check_874ad26f884a_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_874ad26f884a_48 999999, check_874ad26f884a_48 1000000, check_874ad26f884a_48 10000000, check_874ad26f884a_48 10000001) =
    (false, true, true, false) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第四十九条　违反本条例规定，餐饮等行业的生产经营单位使用燃气未安装可燃气体报警装置、切断装置的，由燃气管理部门责令限期整改，处五万元以下的罚款；逾期未改正的，处五万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款；情节严重的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_874ad26f884a_49 := inBand 5000000 20000000
theorem rule_874ad26f884a_49 (fen : Nat) :
    check_874ad26f884a_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_874ad26f884a_49 4999999, check_874ad26f884a_49 5000000, check_874ad26f884a_49 20000000, check_874ad26f884a_49 20000001) =
    (false, true, true, false) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第五十三条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_874ad26f884a_53 := reached 20240701
theorem rule_874ad26f884a_53 (d : Nat) (h : check_874ad26f884a_53 d) (later : Nat) (le : d ≤ later) :
    check_874ad26f884a_53 later := reached_later h le
example : ¬ check_874ad26f884a_53 20240630 ∧ check_874ad26f884a_53 20240701 := by
  unfold check_874ad26f884a_53 reached
  decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第十条　建设单位应当与选聘的物业服务企业签订书面的前期物业服务合同。
前期物业服务企业应当在物业服务合同签订或者变更后十五日内向县（市）区物业主管部门备案。
日数余量 · 「十五日内」
-/
def check_c722dd296872_10 := remaining .day 15
theorem rule_c722dd296872_10 (used : Nat) :
    (∃ r : Int, check_c722dd296872_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c722dd296872_10 .day 14, check_c722dd296872_10 .day 15, check_c722dd296872_10 .day 16, check_c722dd296872_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第二十二条　首次业主大会筹备组履行下列职责：
（一）确定首次业主大会会议召开的时间、地点、形式和内容；
（二）拟订管理规约、业主大会议事规则、业主委员会工作规则草案；
（三）确认业主身份，确定业主在首次业主大会会议上的投票权数；
（四）依法确定首次业主大会会议表决规则；
（五）提出首届业主委员会委员候选人产生办法，确定业主委员会委员候选人名单；
（六）草拟业主委员会选举办法；
（七）完成召开首次业主大会会议的其他准备工作。
对前款规定的内容，筹备组应当在首次业主大会会议召开十五日前以书面形式在物业管理区域内公告。业主对公告内容有异议的，筹备组应当记录并作出答复。
筹备组应当自成立之日起六十日内组织召开首次业主大会会议。
日数余量 · 「自成立之日起六十日内」
-/
def check_c722dd296872_22 := remaining .day 60
theorem rule_c722dd296872_22 (used : Nat) :
    (∃ r : Int, check_c722dd296872_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_c722dd296872_22 .day 59, check_c722dd296872_22 .day 60, check_c722dd296872_22 .day 61, check_c722dd296872_22 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第二十八条　业主委员会应当自选举产生之日起二十日内，持以下材料向物业所在地街道办事处或者乡（镇）人民政府备案：
（一）业主大会设立和业主委员会选举情况的报告；
（二）业主大会决议；
（三）管理规约、业主大会议事规则；
（四）业主委员会成员名单；
（五）相关公示材料。
街道办事处或者乡（镇）人民政府应当在五日内将备案证明复印件分送县（市）区物业主管部门和物业所在地公安派出所、社区居（村）民委员会。前款第二项至四项内容发生变更时，应当及时办理备案变更手续。
日数余量 · 「自选举产生之日起二十日内」
-/
def check_c722dd296872_28 := remaining .day 20
theorem rule_c722dd296872_28 (used : Nat) :
    (∃ r : Int, check_c722dd296872_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_c722dd296872_28 .day 19, check_c722dd296872_28 .day 20, check_c722dd296872_28 .day 21, check_c722dd296872_28 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第二十九条　业主委员会任期由业主大会议事规则确定，最长不超过五年，其成员可以连选连任，但不得超过两届。
业主委员会成员资格届内终止的，应当在终止之日起三日内向本届业主委员会移交由其保管的文件资料及财物。业主委员会应当根据业主大会议事规则及时增补委员。
日数余量 · 「三日内」
-/
def check_c722dd296872_29 := remaining .day 3
theorem rule_c722dd296872_29 (used : Nat) :
    (∃ r : Int, check_c722dd296872_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_c722dd296872_29 .day 2, check_c722dd296872_29 .day 3, check_c722dd296872_29 .day 4, check_c722dd296872_29 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第三十条　业主委员会成员有下列情形之一的，其委员资格自行终止：
（一）任职期限届满；
（二）不再是该物业管理区域内的业主；
（三）丧失民事行为能力；
（四）被依法追究刑事责任；
（五）法律、法规以及管理规约规定的其他情形。
任一情形 · 「业主委员会成员有下列情形之一的，其委员资格自行终止：」
-/
def check_c722dd296872_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c722dd296872_30 (x1 x2 x3 x4 x5 : Bool) :
    check_c722dd296872_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c722dd296872_30, and_assoc]
example : (check_c722dd296872_30 false false false false false, check_c722dd296872_30 false false false false true, check_c722dd296872_30 true false false false false) =
    (false, true, true) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第三十一条　业主委员会成员有下列情形之一的，街道办事处、乡镇人民政府调查核实后，责令其暂停履行职责，由业主大会决定终止其委员职务：
（一）不履行委员职责；
（二）挪用、侵占业主共有财产；
（三）在本物业管理区域内违法搭建、违法占用物业共有部分；
（四）利用职务之便接受减免物业服务费、停车费，以及索取、非法收受建设单位、物业服务企业或者有利害关系业主提供的利益、报酬；
（五）与为本物业管理区域提供服务的物业服务企业之间具有关联关系；
（六）打击、报复、诽谤、陷害有关投诉、举报人；
（七）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（八）违规使用业主委员会的印章；
（九）不按照管理规约或者业主大会的决定聘请专业机构对公共收益的收支情况进行审计；
（十）其他损害业主共同利益或者可能影响其公正履行职责的情形。
任一情形 · 「业主委员会成员有下列情形之一的，街道办事处、乡镇人民政府调查核实后，责令其暂停履行职责，由业主大会决定终止其委员职务：」
-/
def check_c722dd296872_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c722dd296872_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c722dd296872_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c722dd296872_31, and_assoc]
example : (check_c722dd296872_31 false false false false false false false false false false, check_c722dd296872_31 false false false false false false false false false true, check_c722dd296872_31 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第三十二条　业主委员会任期届满前三个月，应当召开业主大会会议进行换届选举。
业主委员会换届选举时，上一届业主委员会应当向业主大会提交工作报告和审计报告。
选举产生新一届业主委员会之日起十日内，上一届业主委员会应当在社区居（村）民委员会的监督下，将其保管的有关凭证、档案等文件资料、印章以及其他属于全体业主共有的财物，移交给新一届业主委员会，并完成交接工作；新一届业主委员会未选举产生的，移交给社区居（村）民委员会代管。
日数余量 · 「十日内」
-/
def check_c722dd296872_32 := remaining .day 10
theorem rule_c722dd296872_32 (used : Nat) :
    (∃ r : Int, check_c722dd296872_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_c722dd296872_32 .day 9, check_c722dd296872_32 .day 10, check_c722dd296872_32 .day 11, check_c722dd296872_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第四十二条　业主委员会应当与业主大会选聘的物业服务企业订立书面的物业服务合同。
物业服务企业应当在物业服务合同订立或者变更之日起十五日内，向县（市）区物业主管部门备案并在物业管理区域内公示。
日数余量 · 「十五日内」
-/
def check_c722dd296872_42 := remaining .day 15
theorem rule_c722dd296872_42 (used : Nat) :
    (∃ r : Int, check_c722dd296872_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c722dd296872_42 .day 14, check_c722dd296872_42 .day 15, check_c722dd296872_42 .day 16, check_c722dd296872_42 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第六十九条　有下列行为之一的，由市、县（市）人民政府确定的执法部门依照国务院《物业管理条例》、《宁夏回族自治区物业管理条例》的规定予以处罚：
（一）建设单位擅自处分属于业主的物业共用部位、共用设施设备、共有部分的所有权或者使用权；
（二）建设单位或者物业服务企业不移交有关资料；
（三）建设单位在物业管理区域内不按照规定配置必要的物业服务用房；
（四）物业服务企业擅自停止物业服务；
（五）物业服务企业将一个物业管理区域内的全部物业管理一并委托给他人；
（六）物业服务企业未经业主大会同意，擅自改变物业服务用房用途；
（七）对房屋的内外承重墙、梁、柱、楼板、阳台、天台、屋面等进行违章凿拆；
（八）擅自改变物业管理区域内按照规划建设的公共建筑和共用设施用途；
（九）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益；
（十）擅自利用物业共用部位、共用设施设备、共有部分进行经营；
（十一）挪用专项维修资金。
任一情形 · 「有下列行为之一的，由市、县（市）人民政府确定的执法部门依照国务院《物业管理条例》、《宁夏回族自治区物业管理条例》的规定予以处罚：」
-/
def check_c722dd296872_69 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_c722dd296872_69 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_c722dd296872_69 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_c722dd296872_69, and_assoc]
example : (check_c722dd296872_69 false false false false false false false false false false false, check_c722dd296872_69 false false false false false false false false false false true, check_c722dd296872_69 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第七十一条　建设单位违反本条例第六十三条第一款、第六十四条规定的，由住房和建设主管部门按照以下规定予以处罚，并纳入本市房地产信用信息管理体系：
（一）房屋销售前，未将规划用于机动车停放的车位、车库的数量、位置、面积、处置方式等向物业买受人明示，或者未在物业买卖合同中予以约定的，责令改正，处一万元以上三万元以下的罚款；
（二）拒绝出租尚未附赠、出售的车位、车库的，责令限期改正；逾期未改正的，处三万元以上十万元以下的罚款；
（三）未首先满足业主需要，将尚未处置的车位、车库出租给本物业管理区域外单位或者个人，或者出租给本物业管理区域外单位或者个人超过六个月的，责令限期改正；逾期未改正的，处以租金二倍的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_c722dd296872_71 := inBand 1000000 3000000
theorem rule_c722dd296872_71 (fen : Nat) :
    check_c722dd296872_71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c722dd296872_71 999999, check_c722dd296872_71 1000000, check_c722dd296872_71 3000000, check_c722dd296872_71 3000001) =
    (false, true, true, false) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文
第四十六条　单位和个人有权对违反生活垃圾分类管理规定的行为向生活垃圾主管部门投诉、举报。
生活垃圾主管部门应当向社会公布投诉、举报受理方式和电话。接到投诉、举报后，应当按照规定及时处置并在五个工作日内向投诉、举报人反馈处置结果。
工作日数余量 · 「五个工作日内」
-/
def check_2ca310dfe2c6_46 := remaining .workday 5
theorem rule_2ca310dfe2c6_46 (used : Nat) :
    (∃ r : Int, check_2ca310dfe2c6_46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_2ca310dfe2c6_46 .workday 4, check_2ca310dfe2c6_46 .workday 5, check_2ca310dfe2c6_46 .workday 6, check_2ca310dfe2c6_46 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文
第四十七条　违反本条例规定，未在指定的地点分类投放生活垃圾的，由县（市、区）综合执法部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_2ca310dfe2c6_47 := inBand 5000000 50000000
theorem rule_2ca310dfe2c6_47 (fen : Nat) :
    check_2ca310dfe2c6_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_2ca310dfe2c6_47 4999999, check_2ca310dfe2c6_47 5000000, check_2ca310dfe2c6_47 50000000, check_2ca310dfe2c6_47 50000001) =
    (false, true, true, false) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文
第四十九条　违反本条例规定，生活垃圾经营性处置企业未安装、使用污染物排放监测设备，实时监测污染物的排放情况并公开污染排放数据的，由生态环境主管部门责令改正，处五万元以上五十万元以下的罚款；拒不改正的，处五十万元以上一百万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_2ca310dfe2c6_49 := inBand 5000000 50000000
theorem rule_2ca310dfe2c6_49 (fen : Nat) :
    check_2ca310dfe2c6_49 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_2ca310dfe2c6_49 4999999, check_2ca310dfe2c6_49 5000000, check_2ca310dfe2c6_49 50000000, check_2ca310dfe2c6_49 50000001) =
    (false, true, true, false) := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第十六条　乘用电梯应当遵守电梯安全使用说明、安全注意事项和警示标志，并不得有下列行为：
（一）乘坐明示处于非正常状态下的电梯；
（二）采用非安全手段开启电梯层门、轿厢门；
（三）拆除、破坏电梯使用标志、电梯安全使用说明、安全注意事项和警示标志、报警装置、电梯部件及其附属设施；
（四）乘坐超过额定载重量的电梯，超载运送货物；
（五）不遵守电梯安全注意事项和警示标示的要求；
（六）其他危及电梯安全运行或者危及他人安全乘坐的行为。
禁止行为 · 「乘用电梯应当遵守电梯安全使用说明、安全注意事项和警示标志，并不得有下列行为：」
-/
def check_5d1210f9f77a_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5d1210f9f77a_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5d1210f9f77a_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5d1210f9f77a_16, and_assoc]
example : (check_5d1210f9f77a_16 false false false false false false, check_5d1210f9f77a_16 false false false false false true, check_5d1210f9f77a_16 true false false false false false) =
    (false, true, true) := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第十七条　在本市设点开展电梯维护保养经营活动的单位，应当依法取得相关资质资格。
维护保养单位在本市首次开展业务前，应当将单位名称、主要负责人、资质范围、办公地点、应急救援人员、应急救援电话号码等信息报市市场监督管理部门备案。相关信息发生变更的，应当自变更之日起十五日内，报银川市市场监督管理部门备案。
银川市市场监督管理部门开展维护保养单位考核评价管理活动，每年公布考核评价信息。
日数余量 · 「自变更之日起十五日内」
-/
def check_5d1210f9f77a_17 := remaining .day 15
theorem rule_5d1210f9f77a_17 (used : Nat) :
    (∃ r : Int, check_5d1210f9f77a_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_5d1210f9f77a_17 .day 14, check_5d1210f9f77a_17 .day 15, check_5d1210f9f77a_17 .day 16, check_5d1210f9f77a_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第二十六条　电梯检验检测机构应当自受理之日起二十个工作日内完成检验；二十个工作日内不能完成检验的，经本机构负责人批准后，可以延长十个工作日；检验完成后十个工作日内应当出具检验报告和使用标志。电梯使用单位整改期限不计入电梯检验检测机构检验期限。
检验人员和检验机构不得伪造检验数据、出具虚假报告。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_5d1210f9f77a_26 := remaining .workday 20
theorem rule_5d1210f9f77a_26 (used : Nat) :
    (∃ r : Int, check_5d1210f9f77a_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_5d1210f9f77a_26 .workday 19, check_5d1210f9f77a_26 .workday 20, check_5d1210f9f77a_26 .workday 21, check_5d1210f9f77a_26 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第二十七条　电梯检验检测机构在检验中发现电梯存在事故隐患或者严重事故隐患的，应当在一个工作日内，书面告知电梯使用单位，同时向使用单位所在地市场监督管理部门报告。
电梯检验检测机构应当对电梯使用单位整改情况进行现场核查，电梯使用单位逾期未整改或者整改后经检验不合格的，电梯检验检测机构应当作出检验不合格结论。
工作日数余量 · 「一个工作日内」
-/
def check_5d1210f9f77a_27 := remaining .workday 1
theorem rule_5d1210f9f77a_27 (used : Nat) :
    (∃ r : Int, check_5d1210f9f77a_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_5d1210f9f77a_27 .workday 0, check_5d1210f9f77a_27 .workday 1, check_5d1210f9f77a_27 .workday 2, check_5d1210f9f77a_27 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第三十三条　违反本条例规定，电梯使用单位有下列情形之一的，由市、县（市）市场监督管理部门责令改正；逾期未改正的，处一万元以上五万元以下的罚款：
（一）未建立健全安全管理制度以及操作规程或者未严格执行的；
（二）未建立日常检查记录和隐患台账或者未收集、存档安全隐患整改见证材料的；
（三）电梯发生故障等非正常状态下，未在显著位置明示乘客禁止乘用电梯的；
（四）未在电梯轿厢设置紧急呼救报警装置、应急救援电话，或者紧急呼救报警装置、应急救援电话不能正常使用的；
（五）紧急呼救报警装置和应急救援电话接收端未派人二十四小时值守的；
（六）电梯轿厢等设施设备不能正常使用的；
（七）未在规定时间内处理电梯安全投诉、回馈投诉处理情况或者对投诉处理未做记录的；
（八）发现电梯存在严重事故隐患，未向所在地市场监督管理部门报告的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_5d1210f9f77a_33 := inBand 1000000 5000000
theorem rule_5d1210f9f77a_33 (fen : Nat) :
    check_5d1210f9f77a_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_5d1210f9f77a_33 999999, check_5d1210f9f77a_33 1000000, check_5d1210f9f77a_33 5000000, check_5d1210f9f77a_33 5000001) =
    (false, true, true, false) := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第三十四条　违反本条例规定，维护保养单位未按照安全技术规范要求进行电梯维护保养的，由市、县（市）市场监督管理部门责令改正，处一万元以上十万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_5d1210f9f77a_34 := inBand 1000000 10000000
theorem rule_5d1210f9f77a_34 (fen : Nat) :
    check_5d1210f9f77a_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_5d1210f9f77a_34 999999, check_5d1210f9f77a_34 1000000, check_5d1210f9f77a_34 10000000, check_5d1210f9f77a_34 10000001) =
    (false, true, true, false) := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第三十五条　检验检测机构违反本条例规定，未按照规定期限出具检验报告和使用标志的，由市、县（市）市场监督管理部门责令限期改正，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_5d1210f9f77a_35 := inBand 200000 2000000
theorem rule_5d1210f9f77a_35 (fen : Nat) :
    check_5d1210f9f77a_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_5d1210f9f77a_35 199999, check_5d1210f9f77a_35 200000, check_5d1210f9f77a_35 2000000, check_5d1210f9f77a_35 2000001) =
    (false, true, true, false) := by decide

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文
第三十八条　本条例自2018年11月1日起施行。
施行日 · 「本条例自2018年11月1日起施行。」
-/
def check_5d1210f9f77a_38 := reached 20181101
theorem rule_5d1210f9f77a_38 (d : Nat) (h : check_5d1210f9f77a_38 d) (later : Nat) (le : d ≤ later) :
    check_5d1210f9f77a_38 later := reached_later h le
example : ¬ check_5d1210f9f77a_38 20181031 ∧ check_5d1210f9f77a_38 20181101 := by
  unfold check_5d1210f9f77a_38 reached
  decide

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文
第十七条　行政执法人员在行政执法过程中应当依法履行职责，不得有下列行为：
(一)违法要求公民、法人和其他组织履行义务；
(二)违法进行行政审批、许可、登记、收费；
(三)违法对公民、法人和其他组织的财产采取查封、扣押、冻结、收缴等强制措施；
(四)违法实施警告、罚款、暂扣或吊销许可证和执照、责令停产停业、没收财物及行政拘留等行政处罚；
(五)滥用职权，侵犯公民、法人和其他组织的合法权益；
(六)利用职权谋取私利，贪污受贿、徇私枉法；
(七)其他违法、违纪行为。
禁止行为 · 「行政执法人员在行政执法过程中应当依法履行职责，不得有下列行为：」
-/
def check_2ce60144cea6_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2ce60144cea6_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2ce60144cea6_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2ce60144cea6_17, and_assoc]
example : (check_2ce60144cea6_17 false false false false false false false, check_2ce60144cea6_17 false false false false false false true, check_2ce60144cea6_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文
第十四条　遗产区（保护范围）内禁止下列行为：
（一）涂污、刻划、张贴、踩踏、攀爬或者以其他方式故意损坏文物及保护设施；
（二）放牧、垦荒、取土、采砂，违法采集野生植物和猎捕野生动物，除消防演练以外使用明火；
（三）新建、改建、扩建坟墓或者立墓碑；
（四）种植不符合西夏陵保护管理规划的植物；
（五）倾倒、堆放固体废物、排放污水；
（六）存放易燃、易爆物品和其他危险品；
（七）擅自在限制或者未开放区域进行参观游览；
（八）擅自驾驶车辆进入；
（九）擅自开展测绘活动；
（十）其他危害西夏陵及保护设施安全的行为。
禁止行为 · 「遗产区（保护范围）内禁止下列行为：」
-/
def check_0214f6837fd9_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_0214f6837fd9_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_0214f6837fd9_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_0214f6837fd9_14, and_assoc]
example : (check_0214f6837fd9_14 false false false false false false false false false false, check_0214f6837fd9_14 false false false false false false false false false true, check_0214f6837fd9_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文
第十八条　任何单位或者个人在遗产区（保护范围）和缓冲区（建设控制地带）内发现文物或者疑似文物的，应当保护现场并立即报告当地文物行政部门。文物行政部门应当在接到报告后立即赶赴现场，并在七日内提出处理意见。文物行政部门应当采取措施保护现场，必要时可以通知公安机关协助；发现重要文物的，应当立即上报自治区和国务院文物行政部门。
任何单位或者个人不得哄抢、私分、藏匿出土文物。
日数余量 · 「七日内」
-/
def check_0214f6837fd9_18 := remaining .day 7
theorem rule_0214f6837fd9_18 (used : Nat) :
    (∃ r : Int, check_0214f6837fd9_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0214f6837fd9_18 .day 6, check_0214f6837fd9_18 .day 7, check_0214f6837fd9_18 .day 8, check_0214f6837fd9_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文
第三十四条　违反本条例规定，在遗产区（保护范围）内种植不符合西夏陵保护管理规划的植物的，由文物行政部门责令改正，可以处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_0214f6837fd9_34 := inBand 20000 100000
theorem rule_0214f6837fd9_34 (fen : Nat) :
    check_0214f6837fd9_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_0214f6837fd9_34 19999, check_0214f6837fd9_34 20000, check_0214f6837fd9_34 100000, check_0214f6837fd9_34 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
