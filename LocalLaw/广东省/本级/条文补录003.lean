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

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文
第三十三条　违反本条例第二十一条规定，擅自使用具有无线电信号阻断能力的设备的，由无线电主管部门责令改正，没收从事违法活动的设备和违法所得，可以并处五万元以下的罚款；拒不改正的，并处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_ef99b9ac4dbb_33 := inBand 5000000 20000000
theorem rule_ef99b9ac4dbb_33 (fen : Nat) :
    check_ef99b9ac4dbb_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ef99b9ac4dbb_33 4999999, check_ef99b9ac4dbb_33 5000000, check_ef99b9ac4dbb_33 20000000, check_ef99b9ac4dbb_33 20000001) =
    (false, true, true, false) := by decide

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文
第三十四条　违反本条例第二十六条第三款规定，危及固定无线电监测台（站）的安全或者妨碍其正常使用的，由无线电主管部门责令改正；拒不改正的，处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_ef99b9ac4dbb_34 := inBand 100000 1000000
theorem rule_ef99b9ac4dbb_34 (fen : Nat) :
    check_ef99b9ac4dbb_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_ef99b9ac4dbb_34 99999, check_ef99b9ac4dbb_34 100000, check_ef99b9ac4dbb_34 1000000, check_ef99b9ac4dbb_34 1000001) =
    (false, true, true, false) := by decide

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文
第三十七条　本条例自2019年7月1日起施行。
施行日 · 「本条例自2019年7月1日起施行。」
-/
def check_ef99b9ac4dbb_37 := reached 20190701
theorem rule_ef99b9ac4dbb_37 (d : Nat) (h : check_ef99b9ac4dbb_37 d) (later : Nat) (le : d ≤ later) :
    check_ef99b9ac4dbb_37 later := reached_later h le
example : ¬ check_ef99b9ac4dbb_37 20190630 ∧ check_ef99b9ac4dbb_37 20190701 := by
  unfold check_ef99b9ac4dbb_37 reached
  decide

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文
第四十四条　公安机关、人民检察院、人民法院办理未成年人案件，应当依法及时告知其本人或者其监护人有权聘请律师和申请法律援助的途径、程序。
对于无法联系其监护人或者没有聘请律师的未成年犯罪嫌疑人，侦查机关在进行第一次讯问或者采取强制措施之日起三日内，应当通知当地法律援助机构为其提供法律援助。
对于申请法律援助或者司法救助的未成年人，法律援助机构、人民法院应当给予帮助，依法为其提供法律援助或者司法救助。
日数余量 · 「三日内」
-/
def check_a2efe1393b67_44 := remaining .day 3
theorem rule_a2efe1393b67_44 (used : Nat) :
    (∃ r : Int, check_a2efe1393b67_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_a2efe1393b67_44 .day 2, check_a2efe1393b67_44 .day 3, check_a2efe1393b67_44 .day 4, check_a2efe1393b67_44 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文
第四十九条　未成年人应当遵守法律法规和社会公德，养成良好的生活习惯，珍惜生命。
未成年人不得有下列行为：
（一）吸烟、酗酒、滥用药物；
（二）沉迷网络或者电子游戏；
（三）驾驶机动车辆或者参与道路竞驶、竞技等危险活动；
（四）在没有安全保障的情况下，进行攀岩、蹦极、游泳等高危险性的体育和娱乐活动；
（五）其他危及或者损害身心健康的行为。
禁止行为 · 「未成年人不得有下列行为：」
-/
def check_a2efe1393b67_49 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a2efe1393b67_49 (x1 x2 x3 x4 x5 : Bool) :
    check_a2efe1393b67_49 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a2efe1393b67_49, and_assoc]
example : (check_a2efe1393b67_49 false false false false false, check_a2efe1393b67_49 false false false false true, check_a2efe1393b67_49 true false false false false) =
    (false, true, true) := by decide

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文
第三十一条　违反本条例第十四条规定，新建加油站未按照国家标准配套安装油气回收系统的，或者已建加油站未在国家标准规定的期限内完成油气回收综合治理设施安装的；新登记油罐车未完成油气回收系统安装的，或者在用油罐车未在国家标准规定的期限内完成油气回收综合治理设施安装的，由县级以上生态环境主管部门责令限期改正，并处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_648788fd1c7e_31 := inBand 2000000 20000000
theorem rule_648788fd1c7e_31 (fen : Nat) :
    check_648788fd1c7e_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_648788fd1c7e_31 1999999, check_648788fd1c7e_31 2000000, check_648788fd1c7e_31 20000000, check_648788fd1c7e_31 20000001) =
    (false, true, true, false) := by decide

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文
第三十二条　违反本条例第十五条规定，机动车所有人或者驾驶人擅自拆除、闲置、更改在用机动车排气污染控制装置，造成装置失效使机动车排气污染超过规定标准的，由生态环境主管部门责令改正，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_648788fd1c7e_32 := inBand 50000 100000
theorem rule_648788fd1c7e_32 (fen : Nat) :
    check_648788fd1c7e_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_648788fd1c7e_32 49999, check_648788fd1c7e_32 50000, check_648788fd1c7e_32 100000, check_648788fd1c7e_32 100001) =
    (false, true, true, false) := by decide

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文
第三十三条　机动车排放检验机构违反本条例第十八条第一项、第二项、第四项至第六项规定的，由县级以上生态环境主管部门或者其他有关主管部门责令其停止违法行为，限期改正，并可以处一万元以上五万元以下罚款；情节严重的，由资质认定部门取消其检验资质，并向社会公告。
机动车排放检验机构违反本条例第十八条第三项规定的，由县级以上生态环境主管部门依法予以处罚。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_648788fd1c7e_33 := inBand 1000000 5000000
theorem rule_648788fd1c7e_33 (fen : Nat) :
    check_648788fd1c7e_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_648788fd1c7e_33 999999, check_648788fd1c7e_33 1000000, check_648788fd1c7e_33 5000000, check_648788fd1c7e_33 5000001) =
    (false, true, true, false) := by decide

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文
第三十四条　违反本条例第二十一条规定，机动车所有人逾期未进行机动车排气污染定期检测的，由县级以上公安机关交通管理部门责令限期改正，处警告或者二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_648788fd1c7e_34 := inBand 20000 50000
theorem rule_648788fd1c7e_34 (fen : Nat) :
    check_648788fd1c7e_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_648788fd1c7e_34 19999, check_648788fd1c7e_34 20000, check_648788fd1c7e_34 50000, check_648788fd1c7e_34 50001) =
    (false, true, true, false) := by decide

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文
第三十五条　违反本条例第二十三条规定，已实施与排气有关的维修后待出厂的机动车经生态环境主管部门抽检，排气污染物超过机动车注册登记时国家规定的机动车污染物排放标准的，由生态环境主管部门责令维修机构限期整改，并可以处每车次五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_648788fd1c7e_35 := inBand 50000 100000
theorem rule_648788fd1c7e_35 (fen : Nat) :
    check_648788fd1c7e_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_648788fd1c7e_35 49999, check_648788fd1c7e_35 50000, check_648788fd1c7e_35 100000, check_648788fd1c7e_35 100001) =
    (false, true, true, false) := by decide

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文
第八条　按照本条例第七条规定应当公开的事项，涉及工作目标执行情况的，应当每年公布一次；涉及财务、集体经济、政府专项资金情况事项应当每月公开；涉及村民切身利益的重大事项、重大决策和村民普遍关心的事项，应当及时公开。法律法规另有规定的除外。
定期公开的村务，应当在每年度结束之日起十五日内、每月结束之日起十日内公布；及时公开的村务，应当在公开事项发生之日起五日内公布；遇到特殊情况无法按时公布的，应当及时作出说明。
日数余量 · 「十五日内」
-/
def check_1cfec205f617_8 := remaining .day 15
theorem rule_1cfec205f617_8 (used : Nat) :
    (∃ r : Int, check_1cfec205f617_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1cfec205f617_8 .day 14, check_1cfec205f617_8 .day 15, check_1cfec205f617_8 .day 16, check_1cfec205f617_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第十五条　有下列情形之一的，经村民选举委员会确认，不列入参加选举的村民名单：
（一）依照法律被剥夺政治权利的；
（二）因精神疾病或者智力残疾等原因无法行使选举权利的；
（三）本人书面明确表示不参加选举的；
（四）登记期间不在本村居住，村民选举委员会依法告知后，在规定期限内未表示参加选举的。
任一情形 · 「有下列情形之一的，经村民选举委员会确认，不列入参加选举的村民名单：」
-/
def check_d7af62f10d57_15 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d7af62f10d57_15 (x1 x2 x3 x4 : Bool) :
    check_d7af62f10d57_15 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d7af62f10d57_15, and_assoc]
example : (check_d7af62f10d57_15 false false false false, check_d7af62f10d57_15 false false false true, check_d7af62f10d57_15 true false false false) =
    (false, true, true) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第十六条　村民选举委员会应当在选举日二十日前在村民委员会和各村民小组所在地公布登记参加选举的村民名单。
对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并书面告知有关村民；村民对处理决定不服的，可以自收到告知书之日起三日内向乡、民族乡、镇村民委员会换届选举工作指导小组申诉，该指导小组应当在选举日七日前作出决定，书面答复申诉人，并告知该村村民选举委员会。
日数余量 · 「自名单公布之日起五日内」
-/
def check_d7af62f10d57_16 := remaining .day 5
theorem rule_d7af62f10d57_16 (used : Nat) :
    (∃ r : Int, check_d7af62f10d57_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d7af62f10d57_16 .day 4, check_d7af62f10d57_16 .day 5, check_d7af62f10d57_16 .day 6, check_d7af62f10d57_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第二十三条　村民选举委员会确认提名有效并在不设区的市、市辖区、县、自治县和乡、民族乡、镇村民委员会换届选举工作指导小组指导帮助下进行资格审查后，应当在选举日五日前在村民委员会和各村民小组所在地以姓名笔划为序或者得票多少的顺序公布正式候选人名单。
本人不愿意被列为候选人的，应当自名单公布之日起两日内向村民选举委员会书面说明，并在村民委员会和各村民小组所在地公布。候选人的缺额按照提名得票多少的顺序依次递补。
日数余量 · 「自名单公布之日起两日内」
-/
def check_d7af62f10d57_23 := remaining .day 2
theorem rule_d7af62f10d57_23 (used : Nat) :
    (∃ r : Int, check_d7af62f10d57_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_d7af62f10d57_23 .day 1, check_d7af62f10d57_23 .day 2, check_d7af62f10d57_23 .day 3, check_d7af62f10d57_23 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第二十八条　登记参加选举的村民在选举期间外出不能参加投票的，可以书面委托本村有选举权的近亲属或者其他村民代为投票，但每一村民接受委托投票不得超过三人，受托人不得转委托。候选人不得接受委托投票。
委托投票应当自登记参加选举的村民名单公布之日起六日内到村民选举委员会办理，村民选举委员会应当对委托投票的村民进行审核，并在两日内在村民委员会和各村民小组所在地予以公告。
日数余量 · 「自登记参加选举的村民名单公布之日起六日内」
-/
def check_d7af62f10d57_28 := remaining .day 6
theorem rule_d7af62f10d57_28 (used : Nat) :
    (∃ r : Int, check_d7af62f10d57_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 6 :=
  remaining_iff .day 6 used
example : (check_d7af62f10d57_28 .day 5, check_d7af62f10d57_28 .day 6, check_d7af62f10d57_28 .day 7, check_d7af62f10d57_28 .workday 6) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第三十二条　村民委员会成员候选人或者本村其他登记参加选举的村民获得参加投票村民的过半数赞成票，始得当选。主任、副主任的当选人按照得票多少的顺序确定。主任、副主任的当选人中有妇女的，委员的当选人按照得票多少的顺序确定；没有妇女的，委员的当选人按照下列原则确定：
（一）有妇女获得过半数赞成票的，应当首先确定得票最多的妇女当选，其他当选人按照得票多少的顺序确定；
（二）没有妇女获得过半数赞成票的，应当在委员的应选名额中确定一个名额另行选举妇女成员，其他当选人按照得票多少的顺序确定。
得票数相同不能确定当选人时，应当在三日内对得票数相同的人再次投票选举，以得票多的当选。
当选人数不足应选名额的，不足的名额应当另行选举。
日数余量 · 「三日内」
-/
def check_d7af62f10d57_32 := remaining .day 3
theorem rule_d7af62f10d57_32 (used : Nat) :
    (∃ r : Int, check_d7af62f10d57_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_d7af62f10d57_32 .day 2, check_d7af62f10d57_32 .day 3, check_d7af62f10d57_32 .day 4, check_d7af62f10d57_32 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第四十条　村民委员会成员有下列情形之一的，乡、民族乡、镇人民政府可以提出罢免建议：
（一）违反法律、法规和政策，不适合继续担任村民委员会成员的；
（二）失职渎职造成村民利益重大损失的；
（三）连续三个月以上无正当理由不参加村民委员会工作的。
任一情形 · 「村民委员会成员有下列情形之一的，乡、民族乡、镇人民政府可以提出罢免建议：」
-/
def check_d7af62f10d57_40 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d7af62f10d57_40 (x1 x2 x3 : Bool) :
    check_d7af62f10d57_40 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d7af62f10d57_40, and_assoc]
example : (check_d7af62f10d57_40 false false false, check_d7af62f10d57_40 false false true, check_d7af62f10d57_40 true false false) =
    (false, true, true) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第四十一条　对罢免要求或者罢免建议，村民委员会应当在三十日内召开村民会议进行无记名投票表决。罢免村民委员会成员，须有登记参加选举的村民过半数投票，并须经投票的村民过半数通过。罢免村民委员会成员不得实行委托投票。
罢免村民委员会主任或者全体村民委员会成员的，应当在不设区的市、市辖区、县、自治县基层群众自治指导监督部门和乡、民族乡、镇人民政府的指导下，由重新推选产生的村民选举委员会主持。
日数余量 · 「三十日内」
-/
def check_d7af62f10d57_41 := remaining .day 30
theorem rule_d7af62f10d57_41 (used : Nat) :
    (∃ r : Int, check_d7af62f10d57_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d7af62f10d57_41 .day 29, check_d7af62f10d57_41 .day 30, check_d7af62f10d57_41 .day 31, check_d7af62f10d57_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第四十三条　村民委员会成员因故辞职，应当书面向村民委员会提出，村民委员会应当自收到辞职申请之日起三十日内召开村民会议或者村民代表会议进行审议，决定是否接受其辞职。
村民委员会成员辞职的，其职务自村民会议或者村民代表会议审议通过之日起终止。
日数余量 · 「自收到辞职申请之日起三十日内」
-/
def check_d7af62f10d57_43 := remaining .day 30
theorem rule_d7af62f10d57_43 (used : Nat) :
    (∃ r : Int, check_d7af62f10d57_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d7af62f10d57_43 .day 29, check_d7af62f10d57_43 .day 30, check_d7af62f10d57_43 .day 31, check_d7af62f10d57_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第四十六条　有下列行为之一的，由上一级人民政府责令改正，对直接责任人依法处理：
（一）指定村民委员会成员候选人的；
（二）指定、委派或者撤换村民委员会成员的；
（三）无正当理由不组织或者拖延村民委员会换届选举的；
（四）以不正当手段妨害村民委员会成员履行职责的。
任一情形 · 「有下列行为之一的，由上一级人民政府责令改正，对直接责任人依法处理：」
-/
def check_d7af62f10d57_46 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d7af62f10d57_46 (x1 x2 x3 x4 : Bool) :
    check_d7af62f10d57_46 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d7af62f10d57_46, and_assoc]
example : (check_d7af62f10d57_46 false false false false, check_d7af62f10d57_46 false false false true, check_d7af62f10d57_46 true false false false) =
    (false, true, true) := by decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文
第二十九条　调处机构收到《林木林地权属争议调解处理申请书》和有关证明材料后，应当在三十日内进行审查，对符合受理条件的予以受理，出具加盖专门印章的受理通知书，并在林木林地所在地予以公告，公告期为三十日。
对不符合受理条件的，由人民政府下达《林木林地权属争议不予受理决定书》，加盖印章，书面告知申请人不予受理的理由。
对不属于本调处机构受理的，应当同时告知申请人可以向有权机关提出申请。
申请人对人民政府作出的不予受理决定不服的，可以依法申请行政复议或者提起行政诉讼。
日数余量 · 「三十日内」
-/
def check_49b213a3db02_29 := remaining .day 30
theorem rule_49b213a3db02_29 (used : Nat) :
    (∃ r : Int, check_49b213a3db02_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_49b213a3db02_29 .day 29, check_49b213a3db02_29 .day 30, check_49b213a3db02_29 .day 31, check_49b213a3db02_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文
第二十五条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_bbca3833c592_25 := reached 20250101
theorem rule_bbca3833c592_25 (d : Nat) (h : check_bbca3833c592_25 d) (later : Nat) (le : d ≤ later) :
    check_bbca3833c592_25 later := reached_later h le
example : ¬ check_bbca3833c592_25 20241231 ∧ check_bbca3833c592_25 20250101 := by
  unfold check_bbca3833c592_25 reached
  decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文
第十二条　有下列情形之一的，属于为生产、销售假冒伪劣商品提供服务：
（一）知道或者应当知道他人生产、销售假冒伪劣商品，而为其提供场地、设备、物资、资金等生产经营条件或者仓储、保管、运输及网络平台服务的；
（二）传授、提供生产、销售假冒伪劣商品技术和方法或者为生产假冒伪劣商品提供监制服务的；
（三）知道或者应当知道他人生产、销售假冒伪劣商品，而以设计、制作、代理、发布或者其他方式为其提供广告服务的；
（四）知道或者应当知道他人生产、销售假冒伪劣商品，而为其提供票据、账户、合同或者虚假证明材料的；
（五）知道或者应当知道他人生产、销售假冒伪劣商品，而为其制作或者提供商品标识、包装、说明书的；
（六）展销会的举办者未履行审查等责任，致使假冒伪劣商品进入展销场所的；
（七）为他人隐匿、转移、销毁被查封、扣押的假冒伪劣商品的。
任一情形 · 「有下列情形之一的，属于为生产、销售假冒伪劣商品提供服务：」
-/
def check_cc1bc7fc310f_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_cc1bc7fc310f_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_cc1bc7fc310f_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_cc1bc7fc310f_12, and_assoc]
example : (check_cc1bc7fc310f_12 false false false false false false false, check_cc1bc7fc310f_12 false false false false false false true, check_cc1bc7fc310f_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文
第二十一条　涉嫌假冒伪劣的商品需要检测的，监督管理部门应当按规定抽取样品，由法定的检测机构进行检测，检测机构应当在规定的期限内作出书面检测报告；涉嫌假冒他人商标或者厂名厂址的，可由被侵权人进行鉴别。
检测费和样品费由送检的监督管理部门在办案经费中列支或者按国家有关规定开支。
查封、扣押的商品经检测、鉴别不属于假冒伪劣商品的，监督管理部门应当依法及时作出解除查封、扣押决定并立即退还；因监督管理部门过错造成损失的，应当依法予以赔偿。
生产者、销售者对检测结果有异议的，可以自收到检测结果之日起十五日内向监督管理部门或者其上级部门申请复检，由受理复检的部门作出复检结论；法律、法规另有规定的，从其规定。
日数余量 · 「自收到检测结果之日起十五日内」
-/
def check_cc1bc7fc310f_21 := remaining .day 15
theorem rule_cc1bc7fc310f_21 (used : Nat) :
    (∃ r : Int, check_cc1bc7fc310f_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cc1bc7fc310f_21 .day 14, check_cc1bc7fc310f_21 .day 15, check_cc1bc7fc310f_21 .day 16, check_cc1bc7fc310f_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文
第二十四条　监督管理部门依法查处案件，发现违法行为涉嫌犯罪的，应当在七日内移送公安机关查处，并抄送同级人民检察院和监察机关。
公安机关依法查处案件，对未构成犯罪的违法行为，应当在三日内移送有关监督管理部门查处。
接到移送的案件后，有关机关或者部门应当在案件移送书的回执上签字；决定受理的，应当将查处结果书面告知移送部门；不受理的，应当书面说明理由，并通知移送案件的部门。移送案件时，应当将调查材料和查封扣押财物一并移送，不得将涉案人员和财物分开处理。
日数余量 · 「七日内」
-/
def check_cc1bc7fc310f_24 := remaining .day 7
theorem rule_cc1bc7fc310f_24 (used : Nat) :
    (∃ r : Int, check_cc1bc7fc310f_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cc1bc7fc310f_24 .day 6, check_cc1bc7fc310f_24 .day 7, check_cc1bc7fc310f_24 .day 8, check_cc1bc7fc310f_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文
第六十一条　违法行为人有下列情形之一的，按照法律、法规的规定，从重处罚，并可以依法责令停业整顿、关闭、吊销许可证：
（一）大规模批量生产、销售假冒伪劣商品的；
（二）以生产、销售假冒伪劣商品为常业或者生产、销售假冒伪劣商品被查处后再犯的；
（三）以贿赂、回扣等方式推销假冒伪劣商品的；
（四）生产、销售假冒伪劣商品数额较大或者有其他严重情节的。
任一情形 · 「违法行为人有下列情形之一的，按照法律、法规的规定，从重处罚，并可以依法责令停业整顿、关闭、吊销许可证：」
-/
def check_cc1bc7fc310f_61 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cc1bc7fc310f_61 (x1 x2 x3 x4 : Bool) :
    check_cc1bc7fc310f_61 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cc1bc7fc310f_61, and_assoc]
example : (check_cc1bc7fc310f_61 false false false false, check_cc1bc7fc310f_61 false false false true, check_cc1bc7fc310f_61 true false false false) =
    (false, true, true) := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文
第六十二条　违法行为人有下列情形之一的，依法从轻、减轻处罚：
（一）主动停止违法行为并召回假冒伪劣商品的；
（二）检举其他违法犯罪行为，有立功表现的；
（三）销售者有充分证据证明其不知道该商品为本条例第十条所列的商品并如实说明其进货渠道的；
（四）采取有效措施防止假冒伪劣商品造成危害的。
任一情形 · 「违法行为人有下列情形之一的，依法从轻、减轻处罚：」
-/
def check_cc1bc7fc310f_62 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cc1bc7fc310f_62 (x1 x2 x3 x4 : Bool) :
    check_cc1bc7fc310f_62 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cc1bc7fc310f_62, and_assoc]
example : (check_cc1bc7fc310f_62 false false false false, check_cc1bc7fc310f_62 false false false true, check_cc1bc7fc310f_62 true false false false) =
    (false, true, true) := by decide

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文
第十七条　地方标准送审稿经技术审查后，起草单位应当将地方标准报批稿、编制说明、技术审查意见等材料报省人民政府有关行政主管部门审核，并由省人民政府有关行政主管部门报送同级标准化行政主管部门。
省人民政府标准化行政主管部门应当自收到地方标准报批材料之日起三十日内，对地方标准报批材料的完整性、制定程序的合法性进行审核，符合要求的，按规定予以编号发布；不符合要求的，退回补正并说明理由。
地级以上市人民政府标准化行政主管部门、有关行政主管部门组织制定本行政区域的地方标准的立项、起草、征求意见、技术审查、报批、编号发布，参照本条例有关规定执行。
日数余量 · 「自收到地方标准报批材料之日起三十日内」
-/
def check_847b7b9ab5dc_17 := remaining .day 30
theorem rule_847b7b9ab5dc_17 (used : Nat) :
    (∃ r : Int, check_847b7b9ab5dc_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_847b7b9ab5dc_17 .day 29, check_847b7b9ab5dc_17 .day 30, check_847b7b9ab5dc_17 .day 31, check_847b7b9ab5dc_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文
第二十条　地方标准应当定期复审，复审周期一般不超过五年。
复审周期届满六个月前，省、地级以上市人民政府有关行政主管部门应当向同级标准化行政主管部门提出地方标准继续有效、修订或者废止的建议，由同级标准化行政主管部门确认并向社会公告复审结论。
复审结论为修订的，省、地级以上市人民政府有关行政主管部门应当于复审结论公告后三十日内参照地方标准制定程序启动修订程序。
日数余量 · 「三十日内」
-/
def check_847b7b9ab5dc_20 := remaining .day 30
theorem rule_847b7b9ab5dc_20 (used : Nat) :
    (∃ r : Int, check_847b7b9ab5dc_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_847b7b9ab5dc_20 .day 29, check_847b7b9ab5dc_20 .day 30, check_847b7b9ab5dc_20 .day 31, check_847b7b9ab5dc_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文
第二十一条　地方标准发布后，有下列情形之一的，应当及时开展评估，并根据评估结果启动复审：
（一）相关法律法规修改或者废止，影响标准有效实施的；
（二）相关国家政策发生重大调整，影响标准有效实施的；
（三）相关国家标准、行业标准、地方标准修订或者废止，影响标准有效实施的；
（四）涉及的关键技术、使用条件等发生重大变化的；
（五）行业反映标准的技术要求过高或者过低的；
（六）其他需要及时复审的。
任一情形 · 「地方标准发布后，有下列情形之一的，应当及时开展评估，并根据评估结果启动复审：」
-/
def check_847b7b9ab5dc_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_847b7b9ab5dc_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_847b7b9ab5dc_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_847b7b9ab5dc_21, and_assoc]
example : (check_847b7b9ab5dc_21 false false false false false false, check_847b7b9ab5dc_21 false false false false false true, check_847b7b9ab5dc_21 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文
第五十条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_847b7b9ab5dc_50 := reached 20201001
theorem rule_847b7b9ab5dc_50 (d : Nat) (h : check_847b7b9ab5dc_50 d) (later : Nat) (le : d ≤ later) :
    check_847b7b9ab5dc_50 later := reached_later h le
example : ¬ check_847b7b9ab5dc_50 20200930 ∧ check_847b7b9ab5dc_50 20201001 := by
  unfold check_847b7b9ab5dc_50 reached
  decide

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文
第五十七条　古树名木受到损害或者长势衰弱的，养护责任主体应当及时报告所在地县级以上人民政府古树名木主管部门。
县级以上人民政府古树名木主管部门应当在接到报告后五个工作日内，组织专家和技术人员进行现场调查，查明原因和责任，对受损害或者长势衰弱的古树名木实施分类施治，通过地上环境综合治理、地下土壤改良、有害生物防治、树洞防腐修补、树体支撑加固等措施，科学开展复壮工作。
古树名木死亡的，养护责任主体应当及时报告县级以上人民政府古树名木主管部门。县级以上人民政府古树名木主管部门在接到报告后十五个工作日内按照有关规定进行确认，查明原因和责任，提出处置意见，并报省人民政府古树名木主管部门同意。对于需采伐处置的，由古树名木主管部门在古树名木名录中注销、出具注销文书并向社会公布；对于现状保留的，由古树名木主管部门在古树名木名录中备注。
已死亡的古树名木，凭注销文书依法向县级人民政府古树名木主管部门申请办理采伐许可证后进行采伐和处置。
工作日数余量 · 「十五个工作日内」
-/
def check_3dc273cf44ae_57 := remaining .workday 15
theorem rule_3dc273cf44ae_57 (used : Nat) :
    (∃ r : Int, check_3dc273cf44ae_57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_3dc273cf44ae_57 .workday 14, check_3dc273cf44ae_57 .workday 15, check_3dc273cf44ae_57 .workday 16, check_3dc273cf44ae_57 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文
第六十三条　违反本条例第五十八条第一项规定，砍伐古树名木的，由县级以上人民政府古树名木主管部门处砍伐古树名木价值五倍以上十倍以下的罚款；构成犯罪的，依法追究刑事责任。
违反本条例第五十八条第二项规定，擅自迁移古树名木的，由县级以上人民政府古树名木主管部门处擅自迁移古树名木价值三倍以上五倍以下的罚款；造成古树名木死亡的，依据本条第一款规定处罚；构成犯罪的，依法追究刑事责任。
违反本条例第五十八条第三项至第八项规定，影响古树名木正常生长的，由县级以上人民政府古树名木主管部门责令停止违法行为，处以五千元以上三万元以下罚款；造成古树名木死亡的，依据本条第一款规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_3dc273cf44ae_63 := inBand 500000 3000000
theorem rule_3dc273cf44ae_63 (fen : Nat) :
    check_3dc273cf44ae_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3dc273cf44ae_63 499999, check_3dc273cf44ae_63 500000, check_3dc273cf44ae_63 3000000, check_3dc273cf44ae_63 3000001) =
    (false, true, true, false) := by decide

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文
第二十四条　在森林防火区野外禁止下列行为：
（一）上坟烧纸、烧香点烛等；
（二）燃放烟花爆竹、孔明灯等；
（三）携带易燃易爆物品；
（四）吸烟、野炊、烧烤、烤火取暖；
（五）烧黄蜂、熏蛇鼠、烧山狩猎；
（六）炼山、烧杂、烧灰积肥、烧荒烧炭或者烧田基草、甘蔗叶、稻草、果园草等；
（七）其他容易引起森林火灾的用火行为。
禁止行为 · 「在森林防火区野外禁止下列行为：」
-/
def check_c93d9065b1c4_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c93d9065b1c4_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c93d9065b1c4_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c93d9065b1c4_24, and_assoc]
example : (check_c93d9065b1c4_24 false false false false false false false, check_c93d9065b1c4_24 false false false false false false true, check_c93d9065b1c4_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文
第三十四条　发生森林火灾，各级人民政府森林防灭火指挥机构应当按照规定逐级上报。有下列情形之一的，地级以上市人民政府森林防灭火指挥机构，应当立即报告省人民政府森林防灭火指挥机构，由省人民政府森林防灭火指挥机构报告省人民政府：
（一）二十四小时尚未扑灭明火的；
（二）造成两人以上死亡或者五人以上重伤的；
（三）威胁居民区或者重要设施的；
（四）发生在省际或者地级以上市交界地区的；
（五）发生在国家级自然保护区、风景名胜区、森林公园、湿地公园、地质公园等特殊保护区域的；
（六）受害森林面积达到一百公顷的；
（七）需要省人民政府组织支援扑救的；
（八）其他需要报告的情形。
任一情形 · 「有下列情形之一的，地级以上市人民政府森林防灭火指挥机构，应当立即报告省人民政府森林防灭火指挥机构，由省人民政府森林防灭火指挥机构报告省人民政府：」
-/
def check_c93d9065b1c4_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c93d9065b1c4_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c93d9065b1c4_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c93d9065b1c4_34, and_assoc]
example : (check_c93d9065b1c4_34 false false false false false false false false, check_c93d9065b1c4_34 false false false false false false false true, check_c93d9065b1c4_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文
第三十七条　县级以上人民政府[应急管理]{.mark}部门应当会同有关部门对森林火灾发生原因、肇事者、事故责任和损失情况等进行调查和评估，并在森林火灾扑灭后十个工作日内向本级人民政府和上一级人民政府林业主管部门提交调查报告。本级人民政府一般应当在二十个工作日内，根据调查报告确定森林火灾责任单位和责任人，并交有关机关依法处理。
发生在行政区域交界地着火点位置不清的森林火灾，由上一级[应急管理]{.mark}部门会同有关部门进行调查并提交调查报告。
工作日数余量 · 「二十个工作日内」
-/
def check_c93d9065b1c4_37 := remaining .workday 20
theorem rule_c93d9065b1c4_37 (used : Nat) :
    (∃ r : Int, check_c93d9065b1c4_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c93d9065b1c4_37 .workday 19, check_c93d9065b1c4_37 .workday 20, check_c93d9065b1c4_37 .workday 21, check_c93d9065b1c4_37 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文
第四十三条　违反本条例第二十四条、第二十五条规定，未引起森林火灾的，由县级以上人民政府林业主管部门责令停止违法行为，给予警告，对个人并处两百元以上两千元以下罚款，对单位并处一万元以上三万元以下罚款；引起森林火灾的，对个人并处两千元以上三千元以下罚款，对单位并处三万元以上五万元以下罚款；造成损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「两百元以上两千元以下罚款」
-/
def check_c93d9065b1c4_43 := inBand 20000 200000
theorem rule_c93d9065b1c4_43 (fen : Nat) :
    check_c93d9065b1c4_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_c93d9065b1c4_43 19999, check_c93d9065b1c4_43 20000, check_c93d9065b1c4_43 200000, check_c93d9065b1c4_43 200001) =
    (false, true, true, false) := by decide

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文
第四十五条　违反本条例第三十条规定，破坏、侵占森林防火通道、标志、宣传牌、瞭望台、隔离带、生物防火林带、视频监控、通讯设备等，干扰森林防火专用电台频率正常使用的，由县级以上人民政府林业主管部门责令停止违法行为、赔偿损失，并对个人处五百元以上两千元以下罚款，对单位处一万元以上两万元以下罚款；[构成犯罪的，]{.mark}依法追究刑事责任。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_c93d9065b1c4_45 := inBand 50000 200000
theorem rule_c93d9065b1c4_45 (fen : Nat) :
    check_c93d9065b1c4_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_c93d9065b1c4_45 49999, check_c93d9065b1c4_45 50000, check_c93d9065b1c4_45 200000, check_c93d9065b1c4_45 200001) =
    (false, true, true, false) := by decide

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文
第二十五条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_fadcd7aa31ed_25 := reached 20230601
theorem rule_fadcd7aa31ed_25 (d : Nat) (h : check_fadcd7aa31ed_25 d) (later : Nat) (le : d ≤ later) :
    check_fadcd7aa31ed_25 later := reached_later h le
example : ¬ check_fadcd7aa31ed_25 20230531 ∧ check_fadcd7aa31ed_25 20230601 := by
  unfold check_fadcd7aa31ed_25 reached
  decide

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文
第二十四条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_c7da45bb7b2d_24 := reached 20240901
theorem rule_c7da45bb7b2d_24 (d : Nat) (h : check_c7da45bb7b2d_24 d) (later : Nat) (le : d ≤ later) :
    check_c7da45bb7b2d_24 later := reached_later h le
example : ¬ check_c7da45bb7b2d_24 20240831 ∧ check_c7da45bb7b2d_24 20240901 := by
  unfold check_c7da45bb7b2d_24 reached
  decide

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文
第三十四条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_c97c41010556_34 := reached 20230301
theorem rule_c97c41010556_34 (d : Nat) (h : check_c97c41010556_34 d) (later : Nat) (le : d ≤ later) :
    check_c97c41010556_34 later := reached_later h le
example : ¬ check_c97c41010556_34 20230228 ∧ check_c97c41010556_34 20230301 := by
  unfold check_c97c41010556_34 reached
  decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第二十条　气瓶检验机构对气瓶的检验工作和检验报告负责，应当遵守以下规定：
（一）建立满足特种设备动态管理要求的气瓶检验数据交换系统，对所检验的气瓶进行建档管理；
（二）检验结束后及时出具客观、真实的检验报告，并按照送检的气瓶充装单位的要求反馈气瓶检验信息；
（三）按照规定在经检验合格的气瓶显著位置涂敷下次检验日期以及使用截止日期或者终止使用日期；
（四）因检验需要消除气瓶瓶体涂敷信息的，应当在检验完成时予以恢复，并确保涂敷信息清晰完整；
（五）对已设置电子标签的气瓶进行检验时，应当确保检验完成后气瓶的电子标签完好且与气瓶瓶体相对应，并按照要求更新电子标签中的气瓶检验信息；
（六）检验时发现存在影响气瓶安全的倾向性问题，应当及时报告本辖区内特种设备安全监督管理部门；
（七）自检验报告出具之日起十个工作日内，依法对检验不合格或者报废的气瓶进行破坏性处理，并记录处理后的气瓶流向。
工作日数余量 · 「自检验报告出具之日起十个工作日内」
-/
def check_77abbe477540_20 := remaining .workday 10
theorem rule_77abbe477540_20 (used : Nat) :
    (∃ r : Int, check_77abbe477540_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_77abbe477540_20 .workday 9, check_77abbe477540_20 .workday 10, check_77abbe477540_20 .workday 11, check_77abbe477540_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第二十八条　瓶装气体使用人应当按照有关气瓶安全使用规定正确使用气瓶，不得有下列行为：
（一）将气瓶内的气体向其他气瓶倒装；
（二）向已充气气瓶充装其他物质；
（三）自行处理气瓶内的残液；
（四）用明火试验是否漏气；
（五）在不具备安全条件的场所储存和使用燃气；
（六）使用未按照规定涂敷信息或者超过检验合格有效期的气瓶盛装气体；
（七）对已充气气瓶进行加热；
（八）法律、法规规定禁止的其他行为。
禁止行为 · 「瓶装气体使用人应当按照有关气瓶安全使用规定正确使用气瓶，不得有下列行为：」
-/
def check_77abbe477540_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_77abbe477540_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_77abbe477540_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_77abbe477540_28, and_assoc]
example : (check_77abbe477540_28 false false false false false false false false, check_77abbe477540_28 false false false false false false false true, check_77abbe477540_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第三十二条　气瓶充装单位违反本条例第十二条第一项、第二项、第三项、第四项规定，由特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款。
气瓶充装单位违反本条例第十二条第五项规定，由特种设备安全监督管理部门责令停止充装，没收违法充装的气体，处二万元以上十万元以下罚款；情节严重的，吊销充装许可证；有违法所得的，没收违法所得。
气瓶充装单位违反本条例第十二条第六项规定，未按照要求实施充装前后检查、记录的，由特种设备安全监督管理部门责令改正，处二万元以上二十万元以下罚款；情节严重的，吊销气瓶充装许可证。
气瓶充装单位违反本条例第十二条第七项规定，未按照规定在所充装的气瓶上设置警示标签和充装标签的，由特种设备安全监督管理部门责令改正，处一万元以上三万元以下罚款；情节严重的，吊销气瓶充装许可证。
气瓶充装单位违反本条例第十二条第八项、第九项规定，由特种设备安全监督管理部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_77abbe477540_32 := inBand 1000000 10000000
theorem rule_77abbe477540_32 (fen : Nat) :
    check_77abbe477540_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_77abbe477540_32 999999, check_77abbe477540_32 1000000, check_77abbe477540_32 10000000, check_77abbe477540_32 10000001) =
    (false, true, true, false) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第三十三条　违反本条例第十四条、第十六条规定，气瓶充装单位未按照规定登记气瓶信息、未按照要求上传气瓶登记信息或者上传信息不真实的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_77abbe477540_33 := inBand 1000000 10000000
theorem rule_77abbe477540_33 (fen : Nat) :
    check_77abbe477540_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_77abbe477540_33 999999, check_77abbe477540_33 1000000, check_77abbe477540_33 10000000, check_77abbe477540_33 10000001) =
    (false, true, true, false) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第三十四条　违反本条例第十七条规定，气瓶充装单位违法充装的，由特种设备安全监督管理部门责令改正，处二万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销气瓶充装许可证。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_77abbe477540_34 := inBand 2000000 20000000
theorem rule_77abbe477540_34 (fen : Nat) :
    check_77abbe477540_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_77abbe477540_34 1999999, check_77abbe477540_34 2000000, check_77abbe477540_34 20000000, check_77abbe477540_34 20000001) =
    (false, true, true, false) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第三十五条　违反本条例第十八条第一款规定，气瓶充装单位未按照规定将气瓶送交气瓶检验机构进行检验或者报废处理的，由特种设备安全监督管理部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_77abbe477540_35 := inBand 1000000 10000000
theorem rule_77abbe477540_35 (fen : Nat) :
    check_77abbe477540_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_77abbe477540_35 999999, check_77abbe477540_35 1000000, check_77abbe477540_35 10000000, check_77abbe477540_35 10000001) =
    (false, true, true, false) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第三十六条　气瓶检验机构违反本条例第二十条规定，由特种设备安全监督管理部门责令改正，处五万元以上二十万元以下罚款；情节严重的，吊销相应的检验许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_77abbe477540_36 := inBand 5000000 20000000
theorem rule_77abbe477540_36 (fen : Nat) :
    check_77abbe477540_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_77abbe477540_36 4999999, check_77abbe477540_36 5000000, check_77abbe477540_36 20000000, check_77abbe477540_36 20000001) =
    (false, true, true, false) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第三十七条　违反本条例第二十一条第一项、第三项规定，伪造或者违法更改气瓶唯一识别编号或者制造信息，违法对气瓶进行焊接、挖补改造或者将报废气瓶翻新的，由特种设备安全监督管理部门责令停止有关违法行为，没收违法行为涉及的气瓶及用于实施违法行为的生产工具，处三万元以上三十万元以下罚款；情节严重的，吊销气瓶充装、检验许可证。
违反本条例第二十一条第二项规定，伪造或者违法更改电子标签或者涂敷信息的，由特种设备安全监督管理部门责令停止有关违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
违反本条例第二十一条第四项规定，伪造或者冒用他人的气瓶检验标志从事气瓶或者瓶装气体经营活动的，由特种设备安全监督管理部门或者其他有关行政主管部门依照有关法律、法规的规定进行处罚。
违反本条例第二十一条第五项规定，将达到报废条件或者已经报废但未经检验机构破坏性处理的气瓶交予除气瓶检验机构以外的其他人的，由特种设备安全监督管理部门责令改正，处二万元以上十万元以下罚款；情节严重的，吊销气瓶充装、检验许可证。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_77abbe477540_37 := inBand 3000000 30000000
theorem rule_77abbe477540_37 (fen : Nat) :
    check_77abbe477540_37 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_77abbe477540_37 2999999, check_77abbe477540_37 3000000, check_77abbe477540_37 30000000, check_77abbe477540_37 30000001) =
    (false, true, true, false) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第三十八条　违反本条例第二十二条规定，瓶装气体托运人和承运人托运或者承运已充气但未按照规定涂敷、未设置警示标签或者充装标签的气瓶，由交通运输主管部门责令改正，处五万元以上十万元以下罚款；拒不改正的，责令停产停业整顿。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_77abbe477540_38 := inBand 5000000 10000000
theorem rule_77abbe477540_38 (fen : Nat) :
    check_77abbe477540_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_77abbe477540_38 4999999, check_77abbe477540_38 5000000, check_77abbe477540_38 10000000, check_77abbe477540_38 10000001) =
    (false, true, true, false) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第三十九条　违反本条例第二十四条第一款规定，瓶装燃气销售单位未建立瓶装气体进货验收制度和销售台账制度的，由燃气行政主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
违反本条例第二十四条第二款规定，瓶装燃气销售单位继续销售不符合规定的瓶装气体的，由有关行政主管部门责令改正并依法查处。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_77abbe477540_39 := inBand 1000000 5000000
theorem rule_77abbe477540_39 (fen : Nat) :
    check_77abbe477540_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_77abbe477540_39 999999, check_77abbe477540_39 1000000, check_77abbe477540_39 5000000, check_77abbe477540_39 5000001) =
    (false, true, true, false) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第四十一条　违反本条例第二十六条规定，瓶装燃气销售单位或者气瓶充装单位未按照规定对用户进行入户安全使用指导检查的，由燃气行政主管部门责令限期改正并给予警告，并可处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_77abbe477540_41 := inBand 1000000 3000000
theorem rule_77abbe477540_41 (fen : Nat) :
    check_77abbe477540_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_77abbe477540_41 999999, check_77abbe477540_41 1000000, check_77abbe477540_41 3000000, check_77abbe477540_41 3000001) =
    (false, true, true, false) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第四十二条　违反本条例第二十七条规定的，按照以下规定处罚：
（一）向未依法取得燃气经营许可的单位或者个人提供用于经营的瓶装燃气的，由燃气行政主管部门责令限期改正，并可处五万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，由燃气行政主管部门吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
（二）未依法取得危险化学品经营许可证从事瓶装危险化学品经营的，由安全生产监督管理部门责令停止经营活动，没收违法经营的危险化学品以及违法所得，并处十万元以上二十万元以下罚款；构成犯罪的，依法追究刑事责任。
（三）经营不能提供合法来源的瓶装气体的，由有关行政主管部门责令改正，并可处二万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_77abbe477540_42 := inBand 5000000 10000000
theorem rule_77abbe477540_42 (fen : Nat) :
    check_77abbe477540_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_77abbe477540_42 4999999, check_77abbe477540_42 5000000, check_77abbe477540_42 10000000, check_77abbe477540_42 10000001) =
    (false, true, true, false) := by decide

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文
第二十一条　禁止在水产品生产过程中实施下列行为：
（一）使用假冒、劣质的渔用饲料和饲料添加剂、渔药；
（二）使用国家禁用的渔用饲料和饲料添加剂、渔药以及其他化合物；
（三）使用人用药品，超剂量、超范围使用渔药，使用过期渔药，或者违反渔药休药期规定；
（四）使用含有违禁药物的水质改良剂、底质改良剂；
（五）使用对人体具有直接或者潜在危害的其他物质；
（六）其他违反法律、法规、规章和强制性标准的行为。
禁止行为 · 「禁止在水产品生产过程中实施下列行为：」
-/
def check_60ca16bfb4cf_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_60ca16bfb4cf_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_60ca16bfb4cf_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_60ca16bfb4cf_21, and_assoc]
example : (check_60ca16bfb4cf_21 false false false false false false, check_60ca16bfb4cf_21 false false false false false true, check_60ca16bfb4cf_21 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文
第二十二条　在水利工程管理范围内禁止下列行为：
（一）兴建影响水利工程安全与正常运行的建筑物和其他设施；
（二）围库造地；
（三）爆破、打井、采石、取土、挖矿、葬坟以及在输水渠道或管道上决口、阻水、挖洞等危害水利工程安全的活动；
（四）倾倒土、石、矿渣、垃圾等废弃物；
（五）在江河、水库水域内炸鱼、毒鱼、电鱼和排放污染物；
（六）损毁、破坏水利工程设施及其附属设施和设备；
（七）在坝顶、堤顶、闸坝交通桥行驶履带拖拉机、硬轮车及超重车辆，在没有路面的坝顶、堤顶雨后行驶机动车辆；
（八）在堤坝、渠道上垦植、铲草、破坏或砍伐防护林；
（九）其他有碍水利工程安全运行的行为。
禁止行为 · 「在水利工程管理范围内禁止下列行为：」
-/
def check_986893156eb5_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_986893156eb5_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_986893156eb5_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_986893156eb5_22, and_assoc]
example : (check_986893156eb5_22 false false false false false false false false false, check_986893156eb5_22 false false false false false false false false true, check_986893156eb5_22 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文
第十九条　除应急抢险项目和本条例规定可以免予办理水土保持方案审批手续的项目外，依法应当编制水土保持方案的生产建设项目，水土保持方案未经水行政主管部门批准的，生产建设项目的主体工程、附属配套工程以及前期建设工程等不得开工建设。
生产建设项目开工建设后十五个工作日内，生产建设单位应当向水土保持方案审批机关书面报告开工信息。
工作日数余量 · 「十五个工作日内」
-/
def check_ffbf3ebc24fb_19 := remaining .workday 15
theorem rule_ffbf3ebc24fb_19 (used : Nat) :
    (∃ r : Int, check_ffbf3ebc24fb_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ffbf3ebc24fb_19 .workday 14, check_ffbf3ebc24fb_19 .workday 15, check_ffbf3ebc24fb_19 .workday 16, check_ffbf3ebc24fb_19 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文
第三十九条　违反本条例第十七条第三款规定，水土保持方案编制单位或者个人有下列行为之一的，由县级以上人民政府水行政主管部门责令改正，可以处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任：
（一）未根据实地勘察成果文件进行编制的；
（二）未按照强制性标准进行编制的；
（三）伪造数据、资料或者提供虚假报告的。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_ffbf3ebc24fb_39 := inBand 10000000 20000000
theorem rule_ffbf3ebc24fb_39 (fen : Nat) :
    check_ffbf3ebc24fb_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_ffbf3ebc24fb_39 9999999, check_ffbf3ebc24fb_39 10000000, check_ffbf3ebc24fb_39 20000000, check_ffbf3ebc24fb_39 20000001) =
    (false, true, true, false) := by decide

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文
第四十条　违反本条例第二十一条规定堆放渣土的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清理，并按照堆放数量处每立方米十元以上二十元以下罚款；逾期不清理的，县级以上人民政府水行政主管部门可以指定有清理能力的单位代为清理，所需费用由违法行为人承担；造成损失的，依法承担赔偿责任。
罚款区间 · 「十元以上二十元以下罚款」
-/
def check_ffbf3ebc24fb_40 := inBand 1000 2000
theorem rule_ffbf3ebc24fb_40 (fen : Nat) :
    check_ffbf3ebc24fb_40 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_ffbf3ebc24fb_40 999, check_ffbf3ebc24fb_40 1000, check_ffbf3ebc24fb_40 2000, check_ffbf3ebc24fb_40 2001) =
    (false, true, true, false) := by decide

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文
第四十二条　违反本条例第二十八条规定，未采取水土保持措施的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，依法应当编制水土保持方案而未编制或者方案未经批准的，责令限期补办手续；逾期不补办手续或者不采取补救措施的，处五万元以上五十万元以下的罚款；造成水土流失不进行治理的，由县级以上人民政府水行政主管部门责令限期治理；逾期仍不治理的，县级以上人民政府水行政主管部门可以指定有治理能力的单位代为治理，所需费用由违法行为人承担。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_ffbf3ebc24fb_42 := inBand 5000000 50000000
theorem rule_ffbf3ebc24fb_42 (fen : Nat) :
    check_ffbf3ebc24fb_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_ffbf3ebc24fb_42 4999999, check_ffbf3ebc24fb_42 5000000, check_ffbf3ebc24fb_42 50000000, check_ffbf3ebc24fb_42 50000001) =
    (false, true, true, false) := by decide

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文
第六十二条　违反本条例第四十二条第一款规定，按照以下规定处罚：
（一）在饮用水水源保护区内设置油类及其他有毒有害物品的储存罐、仓库、堆栈和废弃物回收场、加工场的，由所在地生态环境主管部门责令停止违法行为，处十万元以上一百万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
（二）在饮用水水源保护区内利用码头等设施或者船舶装卸油类、垃圾、粪便、煤、有毒有害物品的，由所在地生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源保护区内从事上述活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下的罚款。
违反本条例第四十二条第二款规定，在饮用水水源一级保护区内停泊与保护水源无关的船舶、木排、竹排的，由海事管理机构、农业农村、渔业渔政主管部门或者其他负有水污染防治监督管理职责的部门责令改正，可以处二千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_fa0ffd2b5a0f_62 := inBand 10000000 100000000
theorem rule_fa0ffd2b5a0f_62 (fen : Nat) :
    check_fa0ffd2b5a0f_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_fa0ffd2b5a0f_62 9999999, check_fa0ffd2b5a0f_62 10000000, check_fa0ffd2b5a0f_62 100000000, check_fa0ffd2b5a0f_62 100000001) =
    (false, true, true, false) := by decide

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文
第六十三条　违反本条例第四十七条第一款规定，在异地引水工程的管理和保护范围内，从事爆破、打井、采石、取土、陡坡开荒、排放或者堆放污染物等活动，危害异地引水工程安全的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任。
违反本条例第四十七条第二款规定，侵占、损毁输水管道、阀门、泵站等异地引水工程设施的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任。
违反本条例第四十七条第三款规定，在未采取加固措施的输水管道上方行驶或者停放车辆以及大量堆放砂石、砖瓦、金属、木材等物品，在异地引水工程管理范围内敷设可能对输水管道及其附属设施产生侵蚀的管道或者其他构筑物以及种植根系发达、可能损坏输水管道防腐层的植物，危害异地引水工程安全的，由县级以上人民政府水行政主管部门责令停止违法行为，恢复原状或者赔偿损失，并对个人处一千元罚款，对单位处二万元以上五万元以下的罚款，对单位直接负责的主管人员和其他直接责任人员处二千元以上五千元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_fa0ffd2b5a0f_63 := inBand 2000000 5000000
theorem rule_fa0ffd2b5a0f_63 (fen : Nat) :
    check_fa0ffd2b5a0f_63 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_fa0ffd2b5a0f_63 1999999, check_fa0ffd2b5a0f_63 2000000, check_fa0ffd2b5a0f_63 5000000, check_fa0ffd2b5a0f_63 5000001) =
    (false, true, true, false) := by decide

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文
第六十五条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_fa0ffd2b5a0f_65 := reached 20260815
theorem rule_fa0ffd2b5a0f_65 (d : Nat) (h : check_fa0ffd2b5a0f_65 d) (later : Nat) (le : d ≤ later) :
    check_fa0ffd2b5a0f_65 later := reached_later h le
example : ¬ check_fa0ffd2b5a0f_65 20260814 ∧ check_fa0ffd2b5a0f_65 20260815 := by
  unfold check_fa0ffd2b5a0f_65 reached
  decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文
第十条　开发利用河口滩涂必须具备下列条件：
（一）符合河口滩涂开发利用规划；
（二）河口滩涂高程已较稳定，处于淤涨扩宽状态；
（三）符合河道行洪纳潮，生态环境、渔业资源保护，航道、河势稳定，防汛工程设施安全的要求。
全部条件 · 「开发利用河口滩涂必须具备下列条件：」
-/
def check_1097b28602ee_10 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_1097b28602ee_10 (x1 x2 x3 : Bool) :
    check_1097b28602ee_10 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_1097b28602ee_10, and_assoc]
example : (check_1097b28602ee_10 true true true, check_1097b28602ee_10 true true false, check_1097b28602ee_10 false true true) =
    (true, false, false) := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文
第二十六条　违反本条例第十二条、第十三条、第十七条规定，未经批准或未重新办理审批手续而进行开发利用活动的，由水行政主管部门责令停止违法行为，限期恢复原状或采取其他补救措施，可以处一万元以上五万元以下罚款；对负有直接责任的主管人员和其他直接责任人员依法追究责任。对既不恢复原状也不采取其他补救措施的，代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1097b28602ee_26 := inBand 1000000 5000000
theorem rule_1097b28602ee_26 (fen : Nat) :
    check_1097b28602ee_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1097b28602ee_26 999999, check_1097b28602ee_26 1000000, check_1097b28602ee_26 5000000, check_1097b28602ee_26 5000001) =
    (false, true, true, false) := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文
第二十八条　违反本条例第十八条、第十九条规定，未按批准的位置和界限施工又不改正，或擅自改变开发利用项目的用途、范围的，可以处一万元以上十万元以下罚款；影响行洪纳潮但尚可采取补救措施的，责令采取补救措施；严重影响行洪纳潮的，责令限期拆除，逾期不拆除的，强行拆除，所需费用由开发利用单位或个人承担。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1097b28602ee_28 := inBand 1000000 10000000
theorem rule_1097b28602ee_28 (fen : Nat) :
    check_1097b28602ee_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1097b28602ee_28 999999, check_1097b28602ee_28 1000000, check_1097b28602ee_28 10000000, check_1097b28602ee_28 10000001) =
    (false, true, true, false) := by decide

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文
第二十九条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_acca8ae37184_29 := reached 20250501
theorem rule_acca8ae37184_29 (d : Nat) (h : check_acca8ae37184_29 d) (later : Nat) (le : d ≤ later) :
    check_acca8ae37184_29 later := reached_later h le
example : ¬ check_acca8ae37184_29 20250430 ∧ check_acca8ae37184_29 20250501 := by
  unfold check_acca8ae37184_29 reached
  decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第十六条　河道采砂投标人应当具备下列条件：
（一）有经营河砂业务的营业执照；
（二）有符合规定的采砂作业方式和作业工具；
（三）无非法采砂记录；
（四）用船舶采砂的，船舶检验证书、船舶国籍证书齐全。
全部条件 · 「河道采砂投标人应当具备下列条件：」
-/
def check_bdb86caab565_16 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_bdb86caab565_16 (x1 x2 x3 x4 : Bool) :
    check_bdb86caab565_16 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_bdb86caab565_16, and_assoc]
example : (check_bdb86caab565_16 true true true true, check_bdb86caab565_16 true true true false, check_bdb86caab565_16 false true true true) =
    (true, false, false) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第二十一条　因不可抗力而中止采砂的，采砂人可以在河道采砂许可证有效期届满三十日前或者不可抗力因素消除后十日内，向原河道采砂许可机关提出采砂期限变更申请。
原河道采砂许可机关应当向社会公示变更理由和期限，公示时间不少于七个工作日。
变更采砂期限应当由原河道采砂许可机关负责人集体讨论决定，变更后延长的采砂期限不得超过因不可抗力而中止采砂的期限。河道采砂许可证规定的其他事项不得变更。
日数余量 · 「十日内」
-/
def check_bdb86caab565_21 := remaining .day 10
theorem rule_bdb86caab565_21 (used : Nat) :
    (∃ r : Int, check_bdb86caab565_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_bdb86caab565_21 .day 9, check_bdb86caab565_21 .day 10, check_bdb86caab565_21 .day 11, check_bdb86caab565_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第四十一条　违反本条例第十三条规定，无河道采砂许可证采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，扣押非法采砂作业工具，没收违法开采的砂石和违法所得，并处五万元以上五十万元以下罚款。
无河道采砂许可证采砂，且有下列情形之一的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法开采的砂石和违法所得，并处五十万元以上一百万元以下罚款，可以没收非法采砂作业工具；危害防洪安全、损坏工程设施、损害水生态环境、破坏矿产资源，构成犯罪的，依法追究刑事责任：
（一）在可采区非法采砂两次以上的；
（二）在禁采区、临时禁采区采砂的；
（三）在禁采期、禁止采砂作业的时段采砂的；
（四）无正当理由擅自离开停泊区并实施非法采砂的。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_bdb86caab565_41 := inBand 5000000 50000000
theorem rule_bdb86caab565_41 (fen : Nat) :
    check_bdb86caab565_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_bdb86caab565_41 4999999, check_bdb86caab565_41 5000000, check_bdb86caab565_41 50000000, check_bdb86caab565_41 50000001) =
    (false, true, true, false) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第四十二条　违反本条例第二十五条规定，不按照河道采砂许可证规定采砂或者在禁采期、禁止采砂作业的时段采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，扣押非法采砂作业工具，没收违法开采的砂石和违法所得，并处五万元以上二十万元以下罚款；情节严重的，并处二十万元以上五十万元以下罚款，并吊销河道采砂许可证；构成犯罪的，依法追究刑事责任。
违反本条例第二十三条规定，防洪吹填加固堤防、清淤、疏浚、整治河道和航道等活动在经批准的方案规定的工程平面控制和高程控制范围外进行采砂作业，或者所采河砂不按照经批准的方案进行处置的，依照前款规定处理。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_bdb86caab565_42 := inBand 5000000 20000000
theorem rule_bdb86caab565_42 (fen : Nat) :
    check_bdb86caab565_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_bdb86caab565_42 4999999, check_bdb86caab565_42 5000000, check_bdb86caab565_42 20000000, check_bdb86caab565_42 20000001) =
    (false, true, true, false) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第四十三条　违反本条例第二十五条第五项规定，变造河道采砂许可证，或者以买卖、出租、出借等方式非法转让河道采砂许可证的，由县级以上人民政府水行政主管部门吊销河道采砂许可证，没收违法所得，并处三万元以上三十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_bdb86caab565_43 := inBand 3000000 30000000
theorem rule_bdb86caab565_43 (fen : Nat) :
    check_bdb86caab565_43 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_bdb86caab565_43 2999999, check_bdb86caab565_43 3000000, check_bdb86caab565_43 30000000, check_bdb86caab565_43 30000001) =
    (false, true, true, false) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第四十四条　违反本条例第二十六条第三款规定，监理单位及其监理人员与采砂人、运砂人串通，弄虚作假，损害国家利益或者社会公共利益的，由县级以上人民政府水行政主管部门责令改正，对监理单位处以一万元以上十万元以下罚款，对监理人员处以一千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_bdb86caab565_44 := inBand 1000000 10000000
theorem rule_bdb86caab565_44 (fen : Nat) :
    check_bdb86caab565_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bdb86caab565_44 999999, check_bdb86caab565_44 1000000, check_bdb86caab565_44 10000000, check_bdb86caab565_44 10000001) =
    (false, true, true, false) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第四十五条　在河道管理范围内运输河砂有下列行为之一的，由县级以上人民政府水行政主管部门扣押违法运输工具，没收违法运输的河砂或者责令其卸到指定水域，并处五千元以上五万元以下罚款：
（一）违反本条例第二十七条规定，无河砂合法来源证明运输河砂的；
（二）违反本条例第二十八条第一项规定，使用超过有效次数或者有效期限的河砂合法来源证明的；
（三）违反本条例第二十八条第二项规定，伪造、变造河砂合法来源证明，或者以买卖、出租、出借等方式非法转让河砂合法来源证明的；
（四）违反本条例第二十八条第三项规定，运载数量明显不符合河砂合法来源证明记载数量的。
任一情形 · 「在河道管理范围内运输河砂有下列行为之一的，由县级以上人民政府水行政主管部门扣押违法运输工具，没收违法运输的河砂或者责令其卸到指定水域，并处五千元以上五万元以下罚款：」
-/
def check_bdb86caab565_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bdb86caab565_45 (x1 x2 x3 x4 : Bool) :
    check_bdb86caab565_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bdb86caab565_45, and_assoc]
example : (check_bdb86caab565_45 false false false false, check_bdb86caab565_45 false false false true, check_bdb86caab565_45 true false false false) =
    (false, true, true) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第四十六条　违反本条例第三十条规定，采砂船舶未在作业区或者指定的停泊区停泊、无正当理由擅自离开作业区或者指定的停泊区的，由县级以上人民政府水行政主管部门责令限期到达作业区或者指定的停泊区；逾期不到达的，扣押违法停泊船舶，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_bdb86caab565_46 := inBand 1000000 5000000
theorem rule_bdb86caab565_46 (fen : Nat) :
    check_bdb86caab565_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bdb86caab565_46 999999, check_bdb86caab565_46 1000000, check_bdb86caab565_46 5000000, check_bdb86caab565_46 5000001) =
    (false, true, true, false) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第四十七条　违反本条例第三十三条第三款规定，采砂人、采砂船舶所有人或者经营人拒绝配合安装采砂专用监控设备，或者损毁、拆除设备，妨碍设备正常运行的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正；逾期不改正的，处以一万元以上五万元以下罚款。损毁专用监控设备的，应当承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_bdb86caab565_47 := inBand 1000000 5000000
theorem rule_bdb86caab565_47 (fen : Nat) :
    check_bdb86caab565_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bdb86caab565_47 999999, check_bdb86caab565_47 1000000, check_bdb86caab565_47 5000000, check_bdb86caab565_47 5000001) =
    (false, true, true, false) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第四十八条　违反本条例第三十八条规定，拒绝或者阻碍监督检查人员依法执行职务的，由县级以上人民政府水行政主管部门责令停止违法行为，处以五千元以上二万元以下罚款；构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》给予处罚。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_bdb86caab565_48 := inBand 500000 2000000
theorem rule_bdb86caab565_48 (fen : Nat) :
    check_bdb86caab565_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_bdb86caab565_48 499999, check_bdb86caab565_48 500000, check_bdb86caab565_48 2000000, check_bdb86caab565_48 2000001) =
    (false, true, true, false) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第二十五条　被羁押的犯罪嫌疑人、被告人、服刑人员，以及强制隔离戒毒人员，可以通过办案机关或者监管场所提出法律援助申请，也可以由其法定代理人或者近亲属代为提出。
相关单位应当在收到法律援助申请后二十四小时内，将申请转交有受理权的法律援助机构，并于三日内通知申请人的法定代理人、近亲属或者委托代理人协助向法律援助机构提供有关证件、证明等材料。
犯罪嫌疑人、被告人、服刑人员、强制隔离戒毒人员没有法定代理人、近亲属，或者其法定代理人、近亲属无法通知的，相关单位应当在转交法律援助申请材料时一并告知有受理权的法律援助机构。
日数余量 · 「三日内」
-/
def check_722b769ff7dd_25 := remaining .day 3
theorem rule_722b769ff7dd_25 (used : Nat) :
    (∃ r : Int, check_722b769ff7dd_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_722b769ff7dd_25 .day 2, check_722b769ff7dd_25 .day 3, check_722b769ff7dd_25 .day 4, check_722b769ff7dd_25 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第三十五条　负责审查法律援助申请的法律援助机构工作人员有下列情形之一的，应当回避：
（一）是法律援助事项的申请人、相对人或者申请人、相对人的近亲属；
（二）本人或者其近亲属与申请法律援助事项有直接利害关系。
任一情形 · 「负责审查法律援助申请的法律援助机构工作人员有下列情形之一的，应当回避：」
-/
def check_722b769ff7dd_35 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_722b769ff7dd_35 (x1 x2 : Bool) :
    check_722b769ff7dd_35 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_722b769ff7dd_35]
example : (check_722b769ff7dd_35 false false, check_722b769ff7dd_35 false true, check_722b769ff7dd_35 true false) =
    (false, true, true) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第三十六条　法律援助机构应当自作出给予法律援助决定之日起三日内指派法律援助人员，并将确定的法律援助人员姓名、联系方式告知受援人。
人民法院、人民检察院、公安机关通知法律援助机构指派律师的，法律援助机构应当自收到通知之日起三日内指派律师并通知相关机关。
对于可能被判处无期徒刑、死刑的人，以及死刑复核案件的被告人，法律援助机构应当指派具有三年以上刑事辩护执业经历的律师担任辩护人。
对于刑事案件的未成年犯罪嫌疑人、被告人及其他未成年受援人，法律援助机构应当指派熟悉未成年人身心特点的律师担任辩护人或者代理人。
日数余量 · 「自作出给予法律援助决定之日起三日内」
-/
def check_722b769ff7dd_36 := remaining .day 3
theorem rule_722b769ff7dd_36 (used : Nat) :
    (∃ r : Int, check_722b769ff7dd_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_722b769ff7dd_36 .day 2, check_722b769ff7dd_36 .day 3, check_722b769ff7dd_36 .day 4, check_722b769ff7dd_36 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第三十八条　法律援助人员有下列情形之一的，法律援助机构应当另行指派法律援助人员：
（一）与承办的法律援助事项有利害关系；
（二）依法丧失辩护人或者代理人资格；
（三）因承办法律援助事项过程中的违法违规行为被处罚或者处分；
（四）因疾病、出国留学、长期外出等特殊原因，无法继续承办法律援助事项；
（五）有本条例第四十四条规定的行为之一，法律援助机构决定更换法律援助人员；
（六）其他有必要另行指派法律援助人员的情形。
任一情形 · 「法律援助人员有下列情形之一的，法律援助机构应当另行指派法律援助人员：」
-/
def check_722b769ff7dd_38 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_722b769ff7dd_38 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_722b769ff7dd_38 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_722b769ff7dd_38, and_assoc]
example : (check_722b769ff7dd_38 false false false false false false, check_722b769ff7dd_38 false false false false false true, check_722b769ff7dd_38 true false false false false false) =
    (false, true, true) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第四十条　申请人、受援人对法律援助机构不予法律援助、终止法律援助决定有异议的，可以自收到决定之日起十五日内向设立该法律援助机构的司法行政部门提出。
司法行政部门应当自收到异议之日起五日内进行审查，作出维持法律援助机构决定或者责令法律援助机构改正的决定。
申请人、受援人对司法行政部门维持法律援助机构决定不服的，可以依法申请行政复议或者提起行政诉讼。
日数余量 · 「自收到决定之日起十五日内」
-/
def check_722b769ff7dd_40 := remaining .day 15
theorem rule_722b769ff7dd_40 (used : Nat) :
    (∃ r : Int, check_722b769ff7dd_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_722b769ff7dd_40 .day 14, check_722b769ff7dd_40 .day 15, check_722b769ff7dd_40 .day 16, check_722b769ff7dd_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第四十一条　法律援助人员在办结法律援助事项后，应当自结案之日起三十日内向法律援助机构提交符合规定的结案归档文件材料。
法律援助机构应当自收到法律援助人员提交的结案归档文件材料之日起三十日内，依照有关规定向法律援助人员支付法律援助补贴。经法律援助机构负责人批准，法律援助机构也可以根据办案需要于结案前先予支付法律援助补贴。
日数余量 · 「自结案之日起三十日内」
-/
def check_722b769ff7dd_41 := remaining .day 30
theorem rule_722b769ff7dd_41 (used : Nat) :
    (∃ r : Int, check_722b769ff7dd_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_722b769ff7dd_41 .day 29, check_722b769ff7dd_41 .day 30, check_722b769ff7dd_41 .day 31, check_722b769ff7dd_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第四十四条　法律援助人员在法律援助过程中未依法履行职责，有下列情形之一的，受援人可以申请法律援助机构更换法律援助人员：
（一）拖延办理法律援助事项；
（二）擅自终止或者转交他人办理法律援助事项；
（三）泄露在办理法律援助事项中知悉的国家秘密、商业秘密和当事人的隐私；
（四）向受援人收取财物或者谋取其他不正当利益；
（五）指使、煽动、教唆、诱导受援人采取非法手段解决争议和纠纷；
（六）与他人恶意串通侵害受援人合法权益；
（七）法律、法规、规章规定的其他未依法履行职责的行为。
法律援助机构应当自受理申请之日起五日内决定是否更换法律援助人员，并告知受援人。
日数余量 · 「自受理申请之日起五日内」
-/
def check_722b769ff7dd_44 := remaining .day 5
theorem rule_722b769ff7dd_44 (used : Nat) :
    (∃ r : Int, check_722b769ff7dd_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_722b769ff7dd_44 .day 4, check_722b769ff7dd_44 .day 5, check_722b769ff7dd_44 .day 6, check_722b769ff7dd_44 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第四十七条　受援人应当协助、配合法律援助机构和法律援助人员的工作，不得有下列行为：
（一）以欺骗、虚假诚信承诺或者其他不正当手段获得法律援助；
（二）故意隐瞒与案件有关的重要事实或者提供虚假证据、材料；
（三）利用法律援助从事违法活动；
（四）无正当理由要求更换法律援助人员；
（五）要求法律援助人员提出没有事实和法律依据的请求；
（六）干扰、妨碍法律援助人员办理法律援助事项或者威胁法律援助人员；
（七）其他不配合法律援助机构和法律援助人员的行为。
禁止行为 · 「受援人应当协助、配合法律援助机构和法律援助人员的工作，不得有下列行为：」
-/
def check_722b769ff7dd_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_722b769ff7dd_47 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_722b769ff7dd_47 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_722b769ff7dd_47, and_assoc]
example : (check_722b769ff7dd_47 false false false false false false false, check_722b769ff7dd_47 false false false false false false true, check_722b769ff7dd_47 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第五十条　法律援助人员应当按照法律援助机构要求报告法律援助事项办理情况。
法律援助事项有下列情形之一的，法律援助人员应当及时向法律援助机构报告：
（一）刑事法律援助案件的受援人拒绝其辩护或者代理；
（二）有依法应当终止法律援助的情形；
（三）主要证据认定、适用法律等方面存在重大疑义；
（四）发现与本案存在利害关系或者因客观原因无法继续承办案件；
（五）涉及群体性事件；
（六）有重大社会影响；
（七）其他复杂、疑难情形。
任一情形 · 「法律援助事项有下列情形之一的，法律援助人员应当及时向法律援助机构报告：」
-/
def check_722b769ff7dd_50 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_722b769ff7dd_50 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_722b769ff7dd_50 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_722b769ff7dd_50, and_assoc]
example : (check_722b769ff7dd_50 false false false false false false false, check_722b769ff7dd_50 false false false false false false true, check_722b769ff7dd_50 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第五十八条　受援人以欺骗或者其他不正当手段获得法律援助的，由司法行政部门责令其支付已实施法律援助的费用，并处一千元以下罚款；情节严重的，并处一千元以上三千元以下罚款。
受援人同时符合纳入虚假承诺失信名单情形的，司法行政部门应当共享至同级信用信息平台。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_722b769ff7dd_58 := inBand 100000 300000
theorem rule_722b769ff7dd_58 (fen : Nat) :
    check_722b769ff7dd_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_722b769ff7dd_58 99999, check_722b769ff7dd_58 100000, check_722b769ff7dd_58 300000, check_722b769ff7dd_58 300001) =
    (false, true, true, false) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第六十三条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_722b769ff7dd_63 := reached 20240501
theorem rule_722b769ff7dd_63 (d : Nat) (h : check_722b769ff7dd_63 d) (later : Nat) (le : d ≤ later) :
    check_722b769ff7dd_63 later := reached_later h le
example : ¬ check_722b769ff7dd_63 20240430 ∧ check_722b769ff7dd_63 20240501 := by
  unfold check_722b769ff7dd_63 reached
  decide

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文
第十条　流动人口应当自到达居住地之日起三个工作日内持本人居民身份证或者户口簿、护照等其他有效身份证明、居住地住址证明向居住地公安派出所或者乡镇、街道承担流动人口服务管理工作的机构申报居住登记。
流动人口变更居住地址的，应当自变更之日起三个工作日内持本人居民身份证或者户口簿、护照等其他有效身份证明、居住地住址证明向居住地公安派出所或者乡镇、街道承担流动人口服务管理工作的机构申报居住变更登记。
流动人口申报居住登记或者居住变更登记，公安派出所或者乡镇、街道承担流动人口服务管理工作的机构应当发给相应的登记凭证。
工作日数余量 · 「自到达居住地之日起三个工作日内」
-/
def check_a6d1dc385501_10 := remaining .workday 3
theorem rule_a6d1dc385501_10 (used : Nat) :
    (∃ r : Int, check_a6d1dc385501_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_a6d1dc385501_10 .workday 2, check_a6d1dc385501_10 .workday 3, check_a6d1dc385501_10 .workday 4, check_a6d1dc385501_10 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文
第十六条　县级和不设区的地级市人民政府海洋行政主管部门受理海域使用申请后，应当征求本级人民政府有关部门的意见，进行实地调查，并自受理申请之日起二十日内审查完毕，提出审查意见。对属本级人民政府审批的，报本级人民政府；对属上级人民政府审批的，经本级人民政府审查后，逐级上报有审批权的人民政府。
县级以上人民政府应当自收到审查材料之日起二十日内完成审批。对符合条件的予以批准；对不符合条件的不予批准并书面说明理由。
依法进行听证、公示的时间不计算在审查、审批的时间内。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_fc170a2f30e4_16 := remaining .day 20
theorem rule_fc170a2f30e4_16 (used : Nat) :
    (∃ r : Int, check_fc170a2f30e4_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fc170a2f30e4_16 .day 19, check_fc170a2f30e4_16 .day 20, check_fc170a2f30e4_16 .day 21, check_fc170a2f30e4_16 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文
第五十二条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_4b047e1ff6a9_52 := reached 20231101
theorem rule_4b047e1ff6a9_52 (d : Nat) (h : check_4b047e1ff6a9_52 d) (later : Nat) (le : d ≤ later) :
    check_4b047e1ff6a9_52 later := reached_later h le
example : ¬ check_4b047e1ff6a9_52 20231031 ∧ check_4b047e1ff6a9_52 20231101 := by
  unfold check_4b047e1ff6a9_52 reached
  decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文
第二十三条　渔业船舶登记包括渔业船舶的所有权和国籍登记、光船租赁登记、抵押登记。渔业船舶登记内容需要变更的，渔业船舶所有者应当在变更发生之日起三十日内申请办理变更登记。
非法使用无船名、无船舶证书、无船籍港的船舶从事渔业生产的，由县级以上渔业主管部门依法处理。
日数余量 · 「三十日内」
-/
def check_1f04223f90c3_23 := remaining .day 30
theorem rule_1f04223f90c3_23 (used : Nat) :
    (∃ r : Int, check_1f04223f90c3_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1f04223f90c3_23 .day 29, check_1f04223f90c3_23 .day 30, check_1f04223f90c3_23 .day 31, check_1f04223f90c3_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文
第二十六条　渔业船舶有下列情形之一的，船舶所有人应当在三十日内，向船籍港渔政监督管理机构申请办理渔业船舶所有权注销登记：
（一）转移所有权；
（二）失踪满六个月；
（三）灭失；
（四）报废或者拆解；
（五）改为非渔业船舶。
逾期未申请办理渔业船舶所有权注销登记的，渔政监督管理机构应当予以公告，公告期限为三十日。公告期限届满后，应当注销渔业船舶所有权登记。
日数余量 · 「三十日内」
-/
def check_1f04223f90c3_26 := remaining .day 30
theorem rule_1f04223f90c3_26 (used : Nat) :
    (∃ r : Int, check_1f04223f90c3_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_1f04223f90c3_26 .day 29, check_1f04223f90c3_26 .day 30, check_1f04223f90c3_26 .day 31, check_1f04223f90c3_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文
第三十五条　渔业船舶有下列情形之一的，渔政监督管理机构有权禁止其离港，或者令其停航、改航、停止作业：
（一）处于不适航或者不适拖状态的；
（二）发生水上安全生产事故，有关手续未办结的；
（三）存在安全隐患，可能妨害水上航行安全的；
（四）法律、法规规定的其他情形。
任一情形 · 「渔业船舶有下列情形之一的，渔政监督管理机构有权禁止其离港，或者令其停航、改航、停止作业：」
-/
def check_1f04223f90c3_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1f04223f90c3_35 (x1 x2 x3 x4 : Bool) :
    check_1f04223f90c3_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1f04223f90c3_35, and_assoc]
example : (check_1f04223f90c3_35 false false false false, check_1f04223f90c3_35 false false false true, check_1f04223f90c3_35 true false false false) =
    (false, true, true) := by decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文
第三十九条　违反本条例，有下列行为之一的，由渔政监督管理机构责令停止违法行为，限期改正；情节严重的，可并处五千元以上二万元以下罚款；造成损失的，应当承担赔偿责任：
（一）违反本条例第十七条规定，未经批准装卸易燃、易爆、有毒等危险物品的；
（二）违反本条例第十九条规定，未经批准新建、改建、扩建各种设施或者进行其他水上、水下施工作业的；
（三）违反本条例第三十条规定，渔业船舶非法载客、擅自从事休闲渔业活动或者超过休闲渔业船舶核定的载客人数载客的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1f04223f90c3_39 := inBand 500000 2000000
theorem rule_1f04223f90c3_39 (fen : Nat) :
    check_1f04223f90c3_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1f04223f90c3_39 499999, check_1f04223f90c3_39 500000, check_1f04223f90c3_39 2000000, check_1f04223f90c3_39 2000001) =
    (false, true, true, false) := by decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文
第四十条　违反本条例第三十三条规定，雇用未取得相关职务证书人员上船作业的，由渔政监督管理机构责令停止违法行为，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_1f04223f90c3_40 := inBand 10000 50000
theorem rule_1f04223f90c3_40 (fen : Nat) :
    check_1f04223f90c3_40 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_1f04223f90c3_40 9999, check_1f04223f90c3_40 10000, check_1f04223f90c3_40 50000, check_1f04223f90c3_40 50001) =
    (false, true, true, false) := by decide

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文
第四十条　违反本条例第三十三条第一款规定，港口经营人未及时报告的，由县级以上人民政府港口行政管理部门责令限期改正；逾期不改正的，可以处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_5cb5fa1f73a2_40 := inBand 300000 3000000
theorem rule_5cb5fa1f73a2_40 (fen : Nat) :
    check_5cb5fa1f73a2_40 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_5cb5fa1f73a2_40 299999, check_5cb5fa1f73a2_40 300000, check_5cb5fa1f73a2_40 3000000, check_5cb5fa1f73a2_40 3000001) =
    (false, true, true, false) := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第二十八条　任何单位和个人不得有下列行为：
（一）用明火试验是否漏气；
（二）自行拆卸、维修、改装气瓶阀门或者清除气瓶内的残液；
（三）气瓶与气瓶互相过气；
（四）给残液量超过规定的气瓶充装燃气，用储罐、槽车直接向气瓶充装燃气；
（五）加热、摔、砸气瓶，使用燃气时倒卧气瓶；
（六）在同一用气场所安装两套供气系统或者使用两种以上燃气；
（七）使用超期限未检验、检验不合格、无技术档案或者报废的气瓶充装的燃气；
（八）法律、法规禁止的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_73217265eb57_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_73217265eb57_28 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_73217265eb57_28 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_73217265eb57_28, and_assoc]
example : (check_73217265eb57_28 false false false false false false false false, check_73217265eb57_28 false false false false false false false true, check_73217265eb57_28 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第二十九条　管道燃气的用气量，应当以燃气计量装置记录为准。燃气经营者应当按照国家规定对燃气计量装置进行检定。
居民燃气用户对管道燃气计量装置准确度有异议的，可以直接委托法定的计量检定机构检定，也可以向管道燃气经营者提出检定要求。管道燃气经营者应当在接到要求之日起十日内，委托法定的计量检定机构检定。
经检定，误差在国家规定的允差范围内的，由居民燃气用户支付检定费用；误差超过国家规定的允差范围的，燃气费实行多退少补，由管道燃气经营者支付检定费用，无偿更换合格的燃气计量装置。
日数余量 · 「十日内」
-/
def check_73217265eb57_29 := remaining .day 10
theorem rule_73217265eb57_29 (used : Nat) :
    (∃ r : Int, check_73217265eb57_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_73217265eb57_29 .day 9, check_73217265eb57_29 .day 10, check_73217265eb57_29 .day 11, check_73217265eb57_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第三十六条　违反本条例第十三条第三款规定，在管道燃气已覆盖区域内新建气化站、瓶组站的，由县级以上人民政府燃气管理部门责令停止建设，限期改正；逾期未改正的，对建设单位处三万元以上二十万元以下罚款。
罚款区间 · 「三万元以上二十万元以下罚款」
-/
def check_73217265eb57_36 := inBand 3000000 20000000
theorem rule_73217265eb57_36 (fen : Nat) :
    check_73217265eb57_36 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000 :=
  offset_iff 3000000 20000000 fen (by decide)
example : (check_73217265eb57_36 2999999, check_73217265eb57_36 3000000, check_73217265eb57_36 20000000, check_73217265eb57_36 20000001) =
    (false, true, true, false) := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第三十七条　违反本条例第二十二条规定，未按要求免费开展入户安全检查、未建立安全检查档案或者入户安全检查弄虚作假的，由县级以上人民政府燃气管理部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_73217265eb57_37 := inBand 1000000 10000000
theorem rule_73217265eb57_37 (fen : Nat) :
    check_73217265eb57_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_73217265eb57_37 999999, check_73217265eb57_37 1000000, check_73217265eb57_37 10000000, check_73217265eb57_37 10000001) =
    (false, true, true, false) := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第三十九条　违反本条例第二十七条第一款规定，生产经营单位未安装可燃气体报警装置的，由县级以上人民政府燃气管理部门责令限期改正，处五万元以下的罚款；逾期未改正的，处五万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款；情节严重的，责令停产停业整顿。
违反本条例第二十七条第一款规定，其他单位和个人未安装可燃气体报警装置的，由县级以上人民政府燃气管理部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_73217265eb57_39 := inBand 5000000 20000000
theorem rule_73217265eb57_39 (fen : Nat) :
    check_73217265eb57_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_73217265eb57_39 4999999, check_73217265eb57_39 5000000, check_73217265eb57_39 20000000, check_73217265eb57_39 20000001) =
    (false, true, true, false) := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第四十二条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_73217265eb57_42 := reached 20231201
theorem rule_73217265eb57_42 (d : Nat) (h : check_73217265eb57_42 d) (later : Nat) (le : d ≤ later) :
    check_73217265eb57_42 later := reached_later h le
example : ¬ check_73217265eb57_42 20231130 ∧ check_73217265eb57_42 20231201 := by
  unfold check_73217265eb57_42 reached
  decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文
第六十四条　单位违反本条例第十条规定，未建立卫生管理制度、确定责任人或者配备卫生设施，室内外环境卫生未达到规定标准的，由县级以上负责城市市容环境卫生工作的主管部门或者政府指定的主管部门责令限期改正；逾期不改的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_27e71cb82a11_64 := inBand 100000 500000
theorem rule_27e71cb82a11_64 (fen : Nat) :
    check_27e71cb82a11_64 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_27e71cb82a11_64 99999, check_27e71cb82a11_64 100000, check_27e71cb82a11_64 500000, check_27e71cb82a11_64 500001) =
    (false, true, true, false) := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文
第六十五条　违反本条例第十七条规定的，由县级以上负责城市市容环境卫生工作的主管部门责令限期改正，逾期不改的，处一千元以上五千元以下罚款；情节严重的，由建设主管部门责令其停工整顿。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_27e71cb82a11_65 := inBand 100000 500000
theorem rule_27e71cb82a11_65 (fen : Nat) :
    check_27e71cb82a11_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_27e71cb82a11_65 99999, check_27e71cb82a11_65 100000, check_27e71cb82a11_65 500000, check_27e71cb82a11_65 500001) =
    (false, true, true, false) := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文
第六十八条　违反本条例第二十四条第一款规定，携带未免疫饲养动物外出的，由公安机关或者政府指定的主管部门责令改正，对单位处二千元以上五千元以下罚款，对个人处五百元以上一千元以下罚款。
违反本条例第二十四条第二款规定，未即时清理动物的粪便等排泄物，污染市容环境卫生的，由县级以上负责城市市容环境卫生工作的主管部门或者政府指定的主管部门责令改正，清除污物，处五十元以上二百元以下罚款。除未即时清理动物的粪便等排泄物外，违反本条例第二十四条第二款规定的，由公安机关或者政府指定的主管部门责令改正，对单位处一千元以上二千元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_27e71cb82a11_68 := inBand 200000 500000
theorem rule_27e71cb82a11_68 (fen : Nat) :
    check_27e71cb82a11_68 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_27e71cb82a11_68 199999, check_27e71cb82a11_68 200000, check_27e71cb82a11_68 500000, check_27e71cb82a11_68 500001) =
    (false, true, true, false) := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文
第六十九条　违反本条例第四十二条规定的，由县级以上卫生健康主管部门或者政府指定的主管部门给予警告，限期改正；逾期不改的，对单位处五百元以上一千元以下罚款，对住户处五十元以上一百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_27e71cb82a11_69 := inBand 50000 100000
theorem rule_27e71cb82a11_69 (fen : Nat) :
    check_27e71cb82a11_69 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_27e71cb82a11_69 49999, check_27e71cb82a11_69 50000, check_27e71cb82a11_69 100000, check_27e71cb82a11_69 100001) =
    (false, true, true, false) := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文
第七十条　违反本条例第四十三条、第四十四条规定的，由县级以上卫生健康主管部门或者政府指定的主管部门责令限期改正；逾期不改的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_27e71cb82a11_70 := inBand 100000 1000000
theorem rule_27e71cb82a11_70 (fen : Nat) :
    check_27e71cb82a11_70 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_27e71cb82a11_70 99999, check_27e71cb82a11_70 100000, check_27e71cb82a11_70 1000000, check_27e71cb82a11_70 1000001) =
    (false, true, true, false) := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文
第七十三条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_27e71cb82a11_73 := reached 20190101
theorem rule_27e71cb82a11_73 (d : Nat) (h : check_27e71cb82a11_73 d) (later : Nat) (le : d ≤ later) :
    check_27e71cb82a11_73 later := reached_later h le
example : ¬ check_27e71cb82a11_73 20181231 ∧ check_27e71cb82a11_73 20190101 := by
  unfold check_27e71cb82a11_73 reached
  decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第十三条　百分之二十以上业主可以联名向街道办事处、乡镇人民政府提出成立业主大会的书面要求。
已交付使用的物业建筑面积达到物业管理区域建筑面积百分之五十以上的，业主可以向街道办事处、乡镇人民政府提出成立业主大会的书面要求。
符合前两款情形之一的，街道办事处、乡镇人民政府应当在三十日内会同物业所在地的区、县人民政府住房城乡建设主管部门指导、协助业主推荐产生业主大会筹备组。
业主大会筹备组由业主代表、建设单位以及街道办事处、乡镇人民政府代表七至十五人组成，其中业主代表应当不少于首次业主大会筹备组人数的百分之六十。业主大会筹备组成员名单应当自成立之日起七日内在物业管理区域的显著位置公告。
日数余量 · 「三十日内」
-/
def check_ed8512bba398_13 := remaining .day 30
theorem rule_ed8512bba398_13 (used : Nat) :
    (∃ r : Int, check_ed8512bba398_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ed8512bba398_13 .day 29, check_ed8512bba398_13 .day 30, check_ed8512bba398_13 .day 31, check_ed8512bba398_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第二十七条　业主委员会应当自选举产生之日起三十日内，向物业所在地的区、县人民政府住房城乡建设主管部门和街道办事处、乡镇人民政府备案。备案时应提交以下材料：
（一）管理规约、业主大会议事规则；
（二）业主大会的会议记录和会议决定；
（三）业主委员会委员（候补委员）名单及其基本情况。
物业所在地的区、县人民政府住房城乡建设主管部门应当在收到上述材料后五日内发出备案回执。
业主委员会收到备案回执后，应将备案情况告知物业服务企业，并在物业管理区域的显著位置公告。
备案的有关事项发生变更的，业主委员会应当自变更之日起十五日内书面报告物业所在地的区、县人民政府住房城乡建设主管部门和街道办事处、乡镇人民政府。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_ed8512bba398_27 := remaining .day 30
theorem rule_ed8512bba398_27 (used : Nat) :
    (∃ r : Int, check_ed8512bba398_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ed8512bba398_27 .day 29, check_ed8512bba398_27 .day 30, check_ed8512bba398_27 .day 31, check_ed8512bba398_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第三十一条　业主委员会委员有下列情形之一的，其委员职务自行终止：
（一）因物业转让等原因不再是业主的；
（二）因疾病等原因丧失履行职责能力的；
（三）任职期间被依法追究刑事责任的；
（四）本人以书面形式向业主大会或者业主委员会提出辞职的；
（五）业主大会议事规则约定的其他情形。
任一情形 · 「业主委员会委员有下列情形之一的，其委员职务自行终止：」
-/
def check_ed8512bba398_31 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ed8512bba398_31 (x1 x2 x3 x4 x5 : Bool) :
    check_ed8512bba398_31 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ed8512bba398_31, and_assoc]
example : (check_ed8512bba398_31 false false false false false, check_ed8512bba398_31 false false false false true, check_ed8512bba398_31 true false false false false) =
    (false, true, true) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第三十二条　业主委员会委员职务终止，有候补委员的，由候补委员依次递补。业主委员会应当及时将业主委员会委员职务终止和候补委员递补的情况在物业管理区域的显著位置公告。
职务终止的业主委员会委员应当自公告之日起三日内将其保管的属于业主大会、业主委员会所有的资料、印章等物品交回业主委员会。
日数余量 · 「自公告之日起三日内」
-/
def check_ed8512bba398_32 := remaining .day 3
theorem rule_ed8512bba398_32 (used : Nat) :
    (∃ r : Int, check_ed8512bba398_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_ed8512bba398_32 .day 2, check_ed8512bba398_32 .day 3, check_ed8512bba398_32 .day 4, check_ed8512bba398_32 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第三十六条　前期物业管理阶段的住宅物业，建设单位应当通过招投标的方式选聘物业服务企业进行前期物业管理服务，并签订书面的前期物业服务合同。投标人少于三个或者住宅规模较小的住宅物业，经物业所在地的区、县人民政府住房城乡建设主管部门批准，可以采用协议方式选聘物业服务企业。
分期开发的物业划定为一个物业管理区域的，应当由同一物业服务企业提供服务。
物业服务企业应当于合同签订之日起十五日内将前期物业服务合同报物业所在地的区、县人民政府住房城乡建设主管部门和街道办事处、乡镇人民政府备案。
日数余量 · 「十五日内」
-/
def check_ed8512bba398_36 := remaining .day 15
theorem rule_ed8512bba398_36 (used : Nat) :
    (∃ r : Int, check_ed8512bba398_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ed8512bba398_36 .day 14, check_ed8512bba398_36 .day 15, check_ed8512bba398_36 .day 16, check_ed8512bba398_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第四十四条　业主大会成立后，业主委员会应当与业主大会选聘或者续聘的物业服务企业签订物业服务合同。签订合同时，业主委员会应当出具业主大会选聘或者续聘物业服务企业的决定和业主委员会的合法有效证明。
物业服务合同应当对物业管理范围、物业管理服务事项、服务标准、服务费用、双方的权利义务、专项维修资金的管理与使用、物业服务用房的使用、共用部位和共用设施设备的管理使用、合同期限、物业服务企业的退出、资料的移交、违约责任等内容进行约定。
物业服务企业应当于合同签订之日起十五日内将物业服务合同报物业所在地的区、县人民政府住房城乡建设主管部门和街道办事处、乡镇人民政府备案。
日数余量 · 「十五日内」
-/
def check_ed8512bba398_44 := remaining .day 15
theorem rule_ed8512bba398_44 (used : Nat) :
    (∃ r : Int, check_ed8512bba398_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ed8512bba398_44 .day 14, check_ed8512bba398_44 .day 15, check_ed8512bba398_44 .day 16, check_ed8512bba398_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第五十条　物业服务合同期限届满三个月前，业主委员会应当组织召开业主大会决定选聘或者续聘物业服务企业，并将决定书面告知物业服务企业；物业服务企业决定不再续签物业服务合同的，应当在物业服务合同期限届满三个月前书面告知业主委员会。
业主大会决定续聘的，业主委员会应当在物业服务合同期限届满一个月前与物业服务企业续签物业服务合同。
业主大会决定选聘新的物业服务企业的，原物业服务企业应当在物业服务合同终止之日起十五日内退出物业管理区域。
物业服务合同期限届满，业主大会没有作出选聘或者续聘决定，原物业服务企业自愿按照原合同约定继续提供服务的，原物业服务合同继续有效，但是服务期限为不定期。
日数余量 · 「十五日内」
-/
def check_ed8512bba398_50 := remaining .day 15
theorem rule_ed8512bba398_50 (used : Nat) :
    (∃ r : Int, check_ed8512bba398_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ed8512bba398_50 .day 14, check_ed8512bba398_50 .day 15, check_ed8512bba398_50 .day 16, check_ed8512bba398_50 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第六十二条　建设单位未按照本条例第十二条规定向物业所在地街道办事处、乡镇人民政府报告并在物业管理区域公告的，或者未按照本条例第十四条规定向业主大会筹备组提供相关文件资料的，由物业所在地县级以上人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，可以处五万元以下的罚款。
建设单位未按照本条例第三十八条规定提供物业服务用房的，由县级以上人民政府住房城乡建设主管部门责令限期提供；逾期不提供的，责令向业主大会交纳相应价款，用于解决物业服务用房，没收违法所得，并处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_ed8512bba398_62 := inBand 10000000 50000000
theorem rule_ed8512bba398_62 (fen : Nat) :
    check_ed8512bba398_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_ed8512bba398_62 9999999, check_ed8512bba398_62 10000000, check_ed8512bba398_62 50000000, check_ed8512bba398_62 50000001) =
    (false, true, true, false) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第六十三条　物业服务企业有下列情形之一的，由县级以上人民政府住房城乡建设主管部门按照以下规定予以处罚：
（一）业主大会决定选聘新的物业服务企业后，原物业服务企业不按规定退出物业管理区域的，责令限期退出；逾期拒不退出的，处五万元以上十五万元以下的罚款；
（二）损毁或者破坏属于全体业主的档案资料、财物和共用设施设备的，可处五万元以上二十万元以下的罚款。
物业服务企业违反本条例第三十七条第二款规定，擅自提高收费标准，增加收费项目的，由县级以上人民政府价格行政主管部门根据有关法律法规的规定予以处罚。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_ed8512bba398_63 := inBand 5000000 15000000
theorem rule_ed8512bba398_63 (fen : Nat) :
    check_ed8512bba398_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_ed8512bba398_63 4999999, check_ed8512bba398_63 5000000, check_ed8512bba398_63 15000000, check_ed8512bba398_63 15000001) =
    (false, true, true, false) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第六十八条　违反本条例第五十五条规定，给他人造成损害的，依法承担民事责任，并由有关行政主管部门按照下列规定予以查处；构成犯罪的，依法追究刑事责任：
（一）违反第一项规定的，由县级以上人民政府住房城乡建设主管部门责令限期改正，处五万元以上十万元以下的罚款。
（二）违反第二项、第四项、第五项规定的，由县级以上人民政府城乡规划行政主管部门依照有关法律法规的规定查处。
（三）违反第三项规定的，由县级以上人民政府住房城乡建设主管部门责令限期拆除，并对业主、物业使用人处一千元以上五千元以下的罚款，对装饰装修企业处五千元以上五万元以下的罚款；逾期未拆除的，县级以上人民政府住房城乡建设主管部门可以申请人民法院强制执行。
（四）违反第六项、第七项规定的，由县级以上人民政府住房城乡建设主管部门责令限期改正，给予警告；对个人可以处一千元以上一万元以下的罚款；对单位可以处五万元以上二十万元以下的罚款。
（五）违反第八项、第九项、第十项、第十一项、第十二项规定的，由相关行政主管部门依法查处。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_ed8512bba398_68 := inBand 5000000 10000000
theorem rule_ed8512bba398_68 (fen : Nat) :
    check_ed8512bba398_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ed8512bba398_68 4999999, check_ed8512bba398_68 5000000, check_ed8512bba398_68 10000000, check_ed8512bba398_68 10000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第十八条　特种设备安装、改造、修理竣工后，施工单位应当在验收后三十日内将有关技术资料移交给所有权人或者其委托的使用管理人，移交的技术资料包括：出厂文件、隐蔽工程资料及施工过程记录、重大技术问题处理文件；依法需要监督检验的，还需移交监督检验合格证明等。
特种设备经监督检验合格并竣工验收后，施工单位将技术资料移交给特种设备所有权人或者其委托的使用管理人的即为交付使用。在交付使用前，特种设备施工单位应当采取有效措施防止特种设备被他人使用。
日数余量 · 「三十日内」
-/
def check_ecbb29321be5_18 := remaining .day 30
theorem rule_ecbb29321be5_18 (used : Nat) :
    (∃ r : Int, check_ecbb29321be5_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ecbb29321be5_18 .day 29, check_ecbb29321be5_18 .day 30, check_ecbb29321be5_18 .day 31, check_ecbb29321be5_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第二十二条　特种设备在投入使用前，使用管理人应当向特种设备安全监督管理部门办理使用登记，取得使用登记证书。
申请特种设备的使用登记，应当具备下列条件：
（一）申请人是该特种设备的使用管理人；
（二）申请人按照规定聘用取得相应资格的人员从事该特种设备的管理、作业工作；
（三）该特种设备的设计、制造、安装、改造等符合特种设备有关法律法规、安全技术规范和标准的要求。
属于需要调试的成套设备或者机组的，使用管理人可以自投入使用之日起三十日内办理使用登记手续。
日数余量 · 「自投入使用之日起三十日内」
-/
def check_ecbb29321be5_22 := remaining .day 30
theorem rule_ecbb29321be5_22 (used : Nat) :
    (∃ r : Int, check_ecbb29321be5_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ecbb29321be5_22 .day 29, check_ecbb29321be5_22 .day 30, check_ecbb29321be5_22 .day 31, check_ecbb29321be5_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第三十八条　受检单位对检验结果有异议的，可以在收到检验报告之日起十五日内，以书面形式向检验机构提出。检验机构应当在收到书面异议之日起十五日内对受检单位提出的异议予以书面答复。
受检单位对检验机构的答复仍有异议的，可以在收到答复之日起十五日内，以书面形式向所在地特种设备安全监督管理部门提出。接到异议的特种设备安全监督管理部门应当自收到书面异议之日起三十日内组织对被提出异议的检验结果进行鉴定或者确认。鉴定或者确认的结论可以作为行政管理的依据。
上述鉴定或者确认所需费用，由提出异议的单位先行支付。鉴定或者确认结论证明原检验结果有误的，该费用由出具原检验结果的检验机构承担。
日数余量 · 「自收到书面异议之日起三十日内」
-/
def check_ecbb29321be5_38 := remaining .day 30
theorem rule_ecbb29321be5_38 (used : Nat) :
    (∃ r : Int, check_ecbb29321be5_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ecbb29321be5_38 .day 29, check_ecbb29321be5_38 .day 30, check_ecbb29321be5_38 .day 31, check_ecbb29321be5_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第五十一条　违反本条例第十三条第一款规定，伪造、变造或者使用伪造、变造的特种设备许可证书、检验检测结果、检验检测报告和鉴定结论的，责令停止违法行为，处二万元以上十万元以下罚款。
取得特种设备许可证的单位违反本条例第十三条第二款规定，涂改、倒卖、出租、出借特种设备许可证书的，责令停止违法行为，处五万元以上二十万元以下罚款；情节严重的，处二十万元以上五十万元以下罚款，并吊销相应许可证。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ecbb29321be5_51 := inBand 2000000 10000000
theorem rule_ecbb29321be5_51 (fen : Nat) :
    check_ecbb29321be5_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ecbb29321be5_51 1999999, check_ecbb29321be5_51 2000000, check_ecbb29321be5_51 10000000, check_ecbb29321be5_51 10000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第五十二条　违反本条例第十四条规定，移动式压力容器、气瓶充装单位对移动式压力容器、气瓶存在危及安全的同一性缺陷，未按规定进行处理的，责令停止充装并限期改正；逾期未改正的，处五万元以上二十万元以下罚款；情节严重的，处二十万元以上五十万元以下罚款，并吊销相应许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_ecbb29321be5_52 := inBand 5000000 20000000
theorem rule_ecbb29321be5_52 (fen : Nat) :
    check_ecbb29321be5_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ecbb29321be5_52 4999999, check_ecbb29321be5_52 5000000, check_ecbb29321be5_52 20000000, check_ecbb29321be5_52 20000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第五十三条　违反本条例第十六条规定，大型游乐设施的制造单位未明确整机或者重要部件的使用年限，未按规定书面告知使用管理人，或者未按规定组织评估的，责令限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ecbb29321be5_53 := inBand 2000000 10000000
theorem rule_ecbb29321be5_53 (fen : Nat) :
    check_ecbb29321be5_53 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ecbb29321be5_53 1999999, check_ecbb29321be5_53 2000000, check_ecbb29321be5_53 10000000, check_ecbb29321be5_53 10000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第五十四条　违反本条例第十七条规定，安装国家或者省明令淘汰、禁止制造、强制报废的特种设备及相关产品的，责令限期改正，处三万元以上三十万元以下罚款；有违法所得的，没收违法所得。\
使用不符合安全技术规范、标准的特种设备相关产品制造、安装、改造、修理特种设备的，责令改正，没收违法使用的产品，处二万元以上十万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def check_ecbb29321be5_54 := inBand 3000000 30000000
theorem rule_ecbb29321be5_54 (fen : Nat) :
    check_ecbb29321be5_54 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (check_ecbb29321be5_54 2999999, check_ecbb29321be5_54 3000000, check_ecbb29321be5_54 30000000, check_ecbb29321be5_54 30000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第五十五条　违反本条例第十八条规定，特种设备安装、改造、修理单位在交付使用前，未采取有效措施防止特种设备被他人使用，造成严重后果的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ecbb29321be5_55 := inBand 1000000 10000000
theorem rule_ecbb29321be5_55 (fen : Nat) :
    check_ecbb29321be5_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ecbb29321be5_55 999999, check_ecbb29321be5_55 1000000, check_ecbb29321be5_55 10000000, check_ecbb29321be5_55 10000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第五十六条　特种设备及相关产品的销售者违反本条例第十九条、第二十条规定的，按照以下规定处罚：
（一）未建立产品进货检查验收和销售记录制度的，责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
（二）销售未取得许可生产、未经检验或者检验不合格以及国家或者省明令淘汰、禁止制造、强制报废的特种设备及相关产品的，责令停止销售，没收违法销售的特种设备及相关产品，处三万元以上三十万元以下罚款；有违法所得的，没收违法所得。
（三）不协助制造单位或者移动式压力容器、气瓶充装单位对存在危及安全缺陷的特种设备进行处理的，责令限期改正；逾期未改正的，处二万元以上十万元以下罚款；情节严重的，责令停产停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ecbb29321be5_56 := inBand 1000000 5000000
theorem rule_ecbb29321be5_56 (fen : Nat) :
    check_ecbb29321be5_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ecbb29321be5_56 999999, check_ecbb29321be5_56 1000000, check_ecbb29321be5_56 5000000, check_ecbb29321be5_56 5000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第五十七条　违反本条例第二十条规定，特种设备出租者有下列情形之一的，责令停止出租，没收违法出租的特种设备，处三万元以上十五万元以下罚款；情节严重的，处十五万元以上三十万元以下罚款；有违法所得的，没收违法所得：
（一）出租未取得许可生产的特种设备的；
（二）出租未经检验或者检验不合格的特种设备的；
（三）出租国家或者省明令淘汰、强制报废的特种设备的；
（四）出租未按照安全技术规范、标准、使用维护保养说明的要求进行维护保养的特种设备的。
罚款区间 · 「三万元以上十五万元以下罚款」
-/
def check_ecbb29321be5_57 := inBand 3000000 15000000
theorem rule_ecbb29321be5_57 (fen : Nat) :
    check_ecbb29321be5_57 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_ecbb29321be5_57 2999999, check_ecbb29321be5_57 3000000, check_ecbb29321be5_57 15000000, check_ecbb29321be5_57 15000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第五十九条　特种设备的使用管理人违反本条例第二十六条第一款、第二十七条、第二十九条第三款规定，有下列情形之一的，责令停止使用有关特种设备，处三万元以上十五万元以下罚款；情节严重的，处十五万元以上三十万元以下罚款：
（一）在监督检验合格前将特种设备投入使用的；
2.  使用国家或者省明令淘汰或者已经报废的特种设备的；\
（三）超过允许工作参数使用特种设备的；\
（四）将非承压设备作为承压设备使用的；
（五）未按评估单位的建议完成更新、改造并经检验合格继续使用已超过使用年限的大型游乐设施的。
罚款区间 · 「三万元以上十五万元以下罚款」
-/
def check_ecbb29321be5_59 := inBand 3000000 15000000
theorem rule_ecbb29321be5_59 (fen : Nat) :
    check_ecbb29321be5_59 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 12000000 :=
  offset_iff 3000000 15000000 fen (by decide)
example : (check_ecbb29321be5_59 2999999, check_ecbb29321be5_59 3000000, check_ecbb29321be5_59 15000000, check_ecbb29321be5_59 15000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第六十条　违反本条例第二十九条第二款规定，受委托进行安全评估的单位或者机构出具虚假评估结论的，由特种设备安全监督管理部门对单位或者机构处五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_ecbb29321be5_60 := inBand 5000000 20000000
theorem rule_ecbb29321be5_60 (fen : Nat) :
    check_ecbb29321be5_60 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ecbb29321be5_60 4999999, check_ecbb29321be5_60 5000000, check_ecbb29321be5_60 20000000, check_ecbb29321be5_60 20000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第六十二条　违反本条例第三十一条第三款规定，从事锅炉清洗的单位，未在施工前将拟进行的化学清洗方案书面告知负责登记的特种设备安全监督管理部门的，责令限期改正；逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ecbb29321be5_62 := inBand 1000000 10000000
theorem rule_ecbb29321be5_62 (fen : Nat) :
    check_ecbb29321be5_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ecbb29321be5_62 999999, check_ecbb29321be5_62 1000000, check_ecbb29321be5_62 10000000, check_ecbb29321be5_62 10000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第六十三条　违反本条例第三十二条规定，移动式压力容器、气瓶充装单位有下列情形之一的，责令改正，处二万元以上二十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销充装许可证：\
（一）充装国家或者省明令淘汰、禁止制造、强制报废，以及非法制造、非法改造、过期未检验、检验不合格或者其他不能保证充装和使用安全的移动式压力容器、气瓶的；\
（二）充装非由本单位及其连锁经营单位登记的气瓶的；\
（三）超量充装的；\
（四）其他不按照安全技术规范、标准的要求进行充装的。
气瓶充装单位未在气瓶的显著位置设置可识别的充装单位或者连锁经营单位的名称或者标志的，责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_ecbb29321be5_63 := inBand 2000000 20000000
theorem rule_ecbb29321be5_63 (fen : Nat) :
    check_ecbb29321be5_63 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_ecbb29321be5_63 1999999, check_ecbb29321be5_63 2000000, check_ecbb29321be5_63 20000000, check_ecbb29321be5_63 20000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第六十四条　违反本条例第三十三条规定，移动式压力容器、气瓶充装单位未建立充装气体质量检查制度和销售记录制度的，责令改正，处一万元以上十万元以下罚款。
移动式压力容器、气瓶充装单位在其充装的气体中掺杂、掺假、以次充好，危及移动式压力容器、气瓶安全的，责令停止充装，没收违法充装的气体，处二万元以上十万元以下罚款；情节严重的，吊销充装许可证；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ecbb29321be5_64 := inBand 1000000 10000000
theorem rule_ecbb29321be5_64 (fen : Nat) :
    check_ecbb29321be5_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ecbb29321be5_64 999999, check_ecbb29321be5_64 1000000, check_ecbb29321be5_64 10000000, check_ecbb29321be5_64 10000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第六十五条　违反本条例第三十五条、第三十七条规定，特种设备检验检测机构不在经核准的检验、检测范围内从事检验、检测活动，或者未按规定受理检验申请、完成检验工作、告知检验结果的，责令限期改正；逾期未改正的，处二万元以上十万元以下罚款；延误检验、检测造成损害的，应当承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ecbb29321be5_65 := inBand 2000000 10000000
theorem rule_ecbb29321be5_65 (fen : Nat) :
    check_ecbb29321be5_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ecbb29321be5_65 1999999, check_ecbb29321be5_65 2000000, check_ecbb29321be5_65 10000000, check_ecbb29321be5_65 10000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第六十六条　违反本条例第四十二条规定，擅自启封、使用、隐匿、转移、变卖、损毁被查封、扣押的特种设备及相关物品的，处五万元以上二十万元以下罚款；情节严重的，吊销相应许可证。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_ecbb29321be5_66 := inBand 5000000 20000000
theorem rule_ecbb29321be5_66 (fen : Nat) :
    check_ecbb29321be5_66 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ecbb29321be5_66 4999999, check_ecbb29321be5_66 5000000, check_ecbb29321be5_66 20000000, check_ecbb29321be5_66 20000001) =
    (false, true, true, false) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第六十七条　违反本条例第四十三条第二款规定，接受安全监察指令的单位未按照特种设备安全监察指令改正违法行为或者消除事故隐患的，处二万元以上十万元以下罚款，法律法规另有规定的，从其规定。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ecbb29321be5_67 := inBand 2000000 10000000
theorem rule_ecbb29321be5_67 (fen : Nat) :
    check_ecbb29321be5_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ecbb29321be5_67 1999999, check_ecbb29321be5_67 2000000, check_ecbb29321be5_67 10000000, check_ecbb29321be5_67 10000001) =
    (false, true, true, false) := by decide

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文
第二十五条　违反本条例第七条第二款规定，污染物集中处理单位不正常运行或者未经生态环境主管部门同意停止运行污染物集中处理设施的，由生态环境主管部门或者环境卫生主管部门依法予以处罚。
违反本条例第七条第三款规定，污染物集中处理单位未向当地生态环境主管部门报告企业事业单位和其他生产经营者交付处理的污染物的种类、数量、浓度等信息，或者发现企业事业单位和其他生产经营者交付处理的污染物的种类、数量、浓度发生重大变化，未立即报告当地生态环境主管部门的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_64dad8361302_25 := inBand 5000000 10000000
theorem rule_64dad8361302_25 (fen : Nat) :
    check_64dad8361302_25 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_64dad8361302_25 4999999, check_64dad8361302_25 5000000, check_64dad8361302_25 10000000, check_64dad8361302_25 10000001) =
    (false, true, true, false) := by decide

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文
第二十六条　违反本条例第八条第二款规定，单位或者个人使用明知是超过农业灌溉标准和水产养殖标准的污水进行灌溉和养殖的，由县级以上人民政府农业农村主管部门责令限期改正；逾期不改正的，对个人处五千元以上一万元以下的罚款，对单位处二万元以上五万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_64dad8361302_26 := inBand 500000 1000000
theorem rule_64dad8361302_26 (fen : Nat) :
    check_64dad8361302_26 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_64dad8361302_26 499999, check_64dad8361302_26 500000, check_64dad8361302_26 1000000, check_64dad8361302_26 1000001) =
    (false, true, true, false) := by decide

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文
第二十七条　违反本条例第十条规定，在县级以上人民政府有关主管部门划定的畜禽禁养区建设畜禽养殖场的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处五万元以上十万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_64dad8361302_27 := inBand 5000000 10000000
theorem rule_64dad8361302_27 (fen : Nat) :
    check_64dad8361302_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_64dad8361302_27 4999999, check_64dad8361302_27 5000000, check_64dad8361302_27 10000000, check_64dad8361302_27 10000001) =
    (false, true, true, false) := by decide

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文
第二十九条　违反本条例第十四条规定，未采取先围后填的方式填海的，由海洋综合执法机构、海警机构按照职责分工责令其停止施工、限期改正、采取补救措施，并处五万元以上二十万元以下的罚款，必要时可以暂扣违法作业工具。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_64dad8361302_29 := inBand 5000000 20000000
theorem rule_64dad8361302_29 (fen : Nat) :
    check_64dad8361302_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_64dad8361302_29 4999999, check_64dad8361302_29 5000000, check_64dad8361302_29 20000000, check_64dad8361302_29 20000001) =
    (false, true, true, false) := by decide

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文
第三十条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_64dad8361302_30 := reached 20260815
theorem rule_64dad8361302_30 (d : Nat) (h : check_64dad8361302_30 d) (later : Nat) (le : d ≤ later) :
    check_64dad8361302_30 later := reached_later h le
example : ¬ check_64dad8361302_30 20260814 ∧ check_64dad8361302_30 20260815 := by
  unfold check_64dad8361302_30 reached
  decide

/- 《广东省现代企业制度建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48d35f800219
原文
第三十九条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_ddb64f830ec8_39 := reached 20260101
theorem rule_ddb64f830ec8_39 (d : Nat) (h : check_ddb64f830ec8_39 d) (later : Nat) (le : d ≤ later) :
    check_ddb64f830ec8_39 later := reached_later h le
example : ¬ check_ddb64f830ec8_39 20251231 ∧ check_ddb64f830ec8_39 20260101 := by
  unfold check_ddb64f830ec8_39 reached
  decide

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文
第二十一条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_0e0f04755d60_21 := reached 20240101
theorem rule_0e0f04755d60_21 (d : Nat) (h : check_0e0f04755d60_21 d) (later : Nat) (le : d ≤ later) :
    check_0e0f04755d60_21 later := reached_later h le
example : ¬ check_0e0f04755d60_21 20231231 ∧ check_0e0f04755d60_21 20240101 := by
  unfold check_0e0f04755d60_21 reached
  decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第九条　电梯使用管理人是电梯使用安全管理的首负责任人，对电梯日常使用安全负责，履行下列义务：
（一）在电梯投入使用前向特种设备安全监督管理部门办理电梯使用登记，使用管理人变更的应当自变更之日起三十日内办理变更登记；电梯属于产权共有的，可以协商确定其中一个共有人办理登记；
（二）指定或者配备电梯安全管理人员，督促其规范管理和使用电梯钥匙；
（三）健全电梯事故风险防范、应急救援等安全管理制度；
（四）在电梯的明显位置标明使用登记标志、检验标志、警示标志、安全注意事项、使用年限届满日期以及服务、投诉、救援电话；
（五）确保电梯紧急报警装置有效使用和值班人员在电梯运行期间在岗；
（六）对电梯进行经常性维护保养和定期自行检查，并作出记录；没有相应资质的，应当委托取得相应制造、安装、改造、修理资质的单位维护保养电梯；
（七）对电梯使用情况进行日常检查，发现不安全乘坐电梯行为的，及时制止；
（八）对运载建筑材料、建筑垃圾以及容易造成电梯损坏的家具、家用电器等物品的，采取有效的安全防护技术措施或者安排人员进行现场管理；
（九）电梯发生故障或者存在事故隐患的，立即停止使用，在电梯口的显著位置设置停用标志，并及时进行检修，未取得维护保养相关资质的，应当及时通知电梯维护保养单位检修；
（十）发生乘客被困故障时，立即通知电梯维护保养单位，配合电梯维护保养单位实施救援，并按规定及时报告特种设备安全监督管理部门；
（十一）对电梯轿厢进行装修可能影响电梯使用安全的，应当在电梯制造单位的指导下进行，装修完成后，应当通知电梯制造单位进行测试，经测试符合国家相关安全技术规范后方可投入使用；
（十二）协助做好电梯的更新、改造、修理、检验和风险评估工作；
（十三）对机场、车站、客运码头、商场、体育场馆、展览馆、公园、电影院、剧院等公众聚集场所使用的电梯实施实时监控，监控数据应当保存不少于一个月。
对自行管理的电梯，使用管理人可以将前款所列义务中的一项或者多项委托他人管理，受托人对受托事项履行安全管理义务。
日数余量 · 「自变更之日起三十日内」
-/
def check_14da31b3fd67_9 := remaining .day 30
theorem rule_14da31b3fd67_9 (used : Nat) :
    (∃ r : Int, check_14da31b3fd67_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_14da31b3fd67_9 .day 29, check_14da31b3fd67_9 .day 30, check_14da31b3fd67_9 .day 31, check_14da31b3fd67_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第十三条　电梯安装、改造、修理施工单位应当按照法律法规以及安全技术规范的要求进行施工，真实记录施工过程，并在竣工验收后三十日内将监督检验报告、隐蔽工程资料以及施工过程记录、重大技术问题处理文件等技术资料移交给电梯所有权人或者其委托的使用管理人。
电梯安装、改造、修理工程经监督检验合格并竣工验收后，电梯施工单位将电梯钥匙以及技术资料移交给电梯所有权人或者其委托的使用管理人的，即为交付使用。在交付使用前，电梯施工单位应当采取措施防止电梯被他人使用。
日数余量 · 「三十日内」
-/
def check_14da31b3fd67_13 := remaining .day 30
theorem rule_14da31b3fd67_13 (used : Nat) :
    (∃ r : Int, check_14da31b3fd67_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_14da31b3fd67_13 .day 29, check_14da31b3fd67_13 .day 30, check_14da31b3fd67_13 .day 31, check_14da31b3fd67_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第二十二条　受委托进行电梯安全评估的单位或者机构应当作出客观、公正、明确的评估结论，对评估结论的真实性、完整性负责，并于评估结论作出之日起五日内，向负责登记的特种设备安全监督管理部门提交评估信息。
日数余量 · 「五日内」
-/
def check_14da31b3fd67_22 := remaining .day 5
theorem rule_14da31b3fd67_22 (used : Nat) :
    (∃ r : Int, check_14da31b3fd67_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_14da31b3fd67_22 .day 4, check_14da31b3fd67_22 .day 5, check_14da31b3fd67_22 .day 6, check_14da31b3fd67_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第二十三条　电梯使用管理人对电梯评估结论有异议的，可以在收到电梯评估结论之日起十五日内以书面形式向受委托进行电梯安全评估的单位或者机构提出。受委托进行电梯安全评估的单位或者机构应当在约定时间内作出书面答复。
电梯使用管理人对书面答复仍有异议的，可以委托其他电梯制造单位或者检验检测等专业服务机构进行复评。受委托对电梯安全进行复评的单位或者机构应当在约定时间内作出复评结论。复评结论可以作为行政管理的依据。
日数余量 · 「十五日内」
-/
def check_14da31b3fd67_23 := remaining .day 15
theorem rule_14da31b3fd67_23 (used : Nat) :
    (∃ r : Int, check_14da31b3fd67_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_14da31b3fd67_23 .day 14, check_14da31b3fd67_23 .day 15, check_14da31b3fd67_23 .day 16, check_14da31b3fd67_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第二十五条　检验工作完成后，检验机构应当在规定期限内出具检验报告；检验合格的，还应当出具检验标志。
经检验不符合安全技术规范要求的，检验机构应当出具检验意见通知书，提出整改建议；存在严重事故隐患的，还应当书面向负责登记的特种设备安全监督管理部门报告，特种设备安全监督管理部门应当及时依法处理。
电梯检验机构应当自检验合格报告出具之日起五日内向负责登记的特种设备安全监督管理部门提交更新后的电梯检验信息。
日数余量 · 「自检验合格报告出具之日起五日内」
-/
def check_14da31b3fd67_25 := remaining .day 5
theorem rule_14da31b3fd67_25 (used : Nat) :
    (∃ r : Int, check_14da31b3fd67_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_14da31b3fd67_25 .day 4, check_14da31b3fd67_25 .day 5, check_14da31b3fd67_25 .day 6, check_14da31b3fd67_25 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第二十六条　电梯使用管理人对电梯检验结果有异议的，可以在收到电梯检验报告之日起十五日内以书面形式向检验机构提出。检验机构应当在十五日内向电梯使用管理人作出书面答复。
检验机构逾期未答复或者电梯使用管理人对检验机构的书面答复仍有异议的，可以自答复期届满或者收到答复之日起十五日内向负责登记的特种设备安全监督管理部门申请复验。受理复验申请的特种设备安全监督管理部门，应当组织其他检验机构进行复验，并在三十日内出具复验结论。复验结论可以作为行政管理的依据。
日数余量 · 「自答复期届满或者收到答复之日起十五日内」
-/
def check_14da31b3fd67_26 := remaining .day 15
theorem rule_14da31b3fd67_26 (used : Nat) :
    (∃ r : Int, check_14da31b3fd67_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_14da31b3fd67_26 .day 14, check_14da31b3fd67_26 .day 15, check_14da31b3fd67_26 .day 16, check_14da31b3fd67_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第三十三条　违反本条例第九条第一项、第三项、第六项、第十二项、第十条第一款规定，电梯使用管理人未履行相关义务的，责令限期改正；逾期未改正的，责令停止使用，处一万元以上十万元以下罚款。
违反本条例第九条第二项、第四项、第五项、第十一项、第十三项规定，电梯使用管理人未履行相关义务的，责令限期改正；逾期未改正的，责令停止使用，处二万元以上五万元以下罚款。
违反本条例第九条第九项、第十项、第三十二条第一款规定，电梯使用管理人对出现故障、事故隐患的电梯在消除隐患前继续使用，或者在出现故障、事故后未及时履行应急救援义务的，处五万元以上二十万元以下罚款；对主要负责人处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_14da31b3fd67_33 := inBand 1000000 10000000
theorem rule_14da31b3fd67_33 (fen : Nat) :
    check_14da31b3fd67_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_14da31b3fd67_33 999999, check_14da31b3fd67_33 1000000, check_14da31b3fd67_33 10000000, check_14da31b3fd67_33 10000001) =
    (false, true, true, false) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第三十四条　违反本条例第十条第二款、第三款规定，未向使用管理人提供或者移交相关技术资料的，责令限期改正；逾期未改正的，处二万元以上五万元以下罚款，情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_14da31b3fd67_34 := inBand 2000000 5000000
theorem rule_14da31b3fd67_34 (fen : Nat) :
    check_14da31b3fd67_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_14da31b3fd67_34 1999999, check_14da31b3fd67_34 2000000, check_14da31b3fd67_34 5000000, check_14da31b3fd67_34 5000001) =
    (false, true, true, false) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第三十五条　违反本条例第十二条第二项、第三项、第四项、第五项规定和第十六条规定，电梯制造单位未履行相关义务的，责令限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_14da31b3fd67_35 := inBand 2000000 10000000
theorem rule_14da31b3fd67_35 (fen : Nat) :
    check_14da31b3fd67_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_14da31b3fd67_35 1999999, check_14da31b3fd67_35 2000000, check_14da31b3fd67_35 10000000, check_14da31b3fd67_35 10000001) =
    (false, true, true, false) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第三十六条　违反本条例第十三条、第十四条规定，电梯安装、改造、修理施工单位有下列情形之一的，责令限期改正；逾期未改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款：
（一）未按照法律法规及安全技术规范的要求进行施工的；
（二）未对施工过程进行记录的；
（三）对施工过程记录不真实的；
（四）移装未经安全评估或者出厂文件不齐全的电梯的。
电梯安装、改造、修理施工单位在交付使用前，未采取有效措施防止电梯被他人使用，造成严重后果的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_14da31b3fd67_36 := inBand 1000000 3000000
theorem rule_14da31b3fd67_36 (fen : Nat) :
    check_14da31b3fd67_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_14da31b3fd67_36 999999, check_14da31b3fd67_36 1000000, check_14da31b3fd67_36 3000000, check_14da31b3fd67_36 3000001) =
    (false, true, true, false) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第三十七条　违反本条例第十五条第一款、第十八条、第三十二条第二款规定，电梯维护保养单位未履行相关义务的，责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_14da31b3fd67_37 := inBand 1000000 10000000
theorem rule_14da31b3fd67_37 (fen : Nat) :
    check_14da31b3fd67_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_14da31b3fd67_37 999999, check_14da31b3fd67_37 1000000, check_14da31b3fd67_37 10000000, check_14da31b3fd67_37 10000001) =
    (false, true, true, false) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第三十八条　违反本条例第十七条、第二十五条规定，电梯检验机构有下列行为之一的，责令限期改正，处二万元以上十万元以下罚款：
（一）未依法出具检验标志、检验报告的；
（二）未依法向特种设备安全监督管理部门提交更新后的电梯维护保养单位信息或者电梯检验信息的。
任一情形 · 「违反本条例第十七条、第二十五条规定，电梯检验机构有下列行为之一的，责令限期改正，处二万元以上十万元以下罚款：」
-/
def check_14da31b3fd67_38 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_14da31b3fd67_38 (x1 x2 : Bool) :
    check_14da31b3fd67_38 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_14da31b3fd67_38]
example : (check_14da31b3fd67_38 false false, check_14da31b3fd67_38 false true, check_14da31b3fd67_38 true false) =
    (false, true, true) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第三十九条　违反本条例第二十二条规定，受委托进行电梯安全评估的单位或者机构出具虚假的评估结论的，由特种设备安全监督管理部门对单位处五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_14da31b3fd67_39 := inBand 5000000 20000000
theorem rule_14da31b3fd67_39 (fen : Nat) :
    check_14da31b3fd67_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_14da31b3fd67_39 4999999, check_14da31b3fd67_39 5000000, check_14da31b3fd67_39 20000000, check_14da31b3fd67_39 20000001) =
    (false, true, true, false) := by decide

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文
第二十九条　禁止销售假冒伪劣食盐产品。有下列行为之一的，属销售假冒伪劣食盐产品：
（一）工业用盐作食盐销售的；
（二）井矿盐卤水作食盐销售的；
（三）利用井矿盐卤水晒制、熬制的盐产品作食盐销售的；
（四）不符合国家食盐标准的盐产品作食盐销售的；
（五）其他非食用盐产品作食盐销售的；
（六）非碘盐冒充碘盐销售的；
（七） 假冒商标、假冒防伪碘盐标志，假冒碘盐包装销售的。
任一情形 · 「有下列行为之一的，属销售假冒伪劣食盐产品：」
-/
def check_c7a0b5ac66f3_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c7a0b5ac66f3_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c7a0b5ac66f3_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c7a0b5ac66f3_29, and_assoc]
example : (check_c7a0b5ac66f3_29 false false false false false false false, check_c7a0b5ac66f3_29 false false false false false false true, check_c7a0b5ac66f3_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文
第四十九条　自然人、法人和非法人组织有下列情形之一的，三年内不得申请政府财政性资金项目及参与表彰奖励等活动：
（一）故意侵犯知识产权严重破坏市场公平竞争秩序的； （二）有能力履行但拒不执行生效的知识产权法律文书的； （三）侵犯知识产权构成犯罪的； （四）有其他侵犯知识产权严重失信行为的。
任一情形 · 「自然人、法人和非法人组织有下列情形之一的，三年内不得申请政府财政性资金项目及参与表彰奖励等活动：」
-/
def check_8e1f04055e97_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8e1f04055e97_49 (x1 x2 x3 x4 : Bool) :
    check_8e1f04055e97_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8e1f04055e97_49, and_assoc]
example : (check_8e1f04055e97_49 false false false false, check_8e1f04055e97_49 false false false true, check_8e1f04055e97_49 true false false false) =
    (false, true, true) := by decide

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文
第五十一条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_8e1f04055e97_51 := reached 20220501
theorem rule_8e1f04055e97_51 (d : Nat) (h : check_8e1f04055e97_51 d) (later : Nat) (le : d ≤ later) :
    check_8e1f04055e97_51 later := reached_later h le
example : ¬ check_8e1f04055e97_51 20220430 ∧ check_8e1f04055e97_51 20220501 := by
  unfold check_8e1f04055e97_51 reached
  decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文
第十九条　医疗机构、康复机构、药品经营单位、辅助器具配置机构、社会保险待遇代发机构等社会保险服务机构应当加强内部管理，根据国家和省基本医疗保险、工伤保险和生育保险药品目录、诊疗项目、医疗服务设施标准等规定以及服务协议，为参保人提供必要合理的服务，接受并配合监督。
社会保险服务机构不得有下列行为：
（一）虚列社会保险基金支付项目，虚报社会保险基金支付金额；
（二）不按规定审核参保人身份，导致冒名享受社会保险待遇；
（三）违反规定将参保人在非协议医疗机构发生的医疗费用纳入医疗保险基金结算；
（四）出具虚假诊断证明、病历资料、鉴定意见、结算单据、发票、证明等骗取社会保险基金支出或者帮助他人骗取社会保险待遇；
（五）不按时足额发放社会保险待遇；
（六）违背诊疗规范进行过度检查、治疗、护理、康复等，造成社会保险基金不必要的支出；
（七）其他侵害社会保险基金安全的行为。
禁止行为 · 「社会保险服务机构不得有下列行为：」
-/
def check_1f31acfacfe0_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1f31acfacfe0_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1f31acfacfe0_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1f31acfacfe0_19, and_assoc]
example : (check_1f31acfacfe0_19 false false false false false false false, check_1f31acfacfe0_19 false false false false false false true, check_1f31acfacfe0_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文
第二十一条　用人单位应当按照规定办理社会保险登记，如实申报应当缴纳的社会保险费，按时全员足额缴纳社会保险费。
任何单位和个人不得有下列行为：
（一）瞒报、漏报社会保险费缴费基数、人数，或者以发放补贴、签订协议等形式拒不履行社会保险登记、缴费义务；
（二）通过虚构劳动关系、伪造证明材料等方式获取社会保险参保和缴费资格；
（三）伪造、变造个人档案材料、身份证明、病历资料、鉴定意见、支付凭证、信息数据等，骗取社会保险待遇；
（四）违反规定重复领取社会保险待遇；
（五）冒用他人身份和社会保险证明骗取社会保险待遇；
（六）出借本人社会保险证件协助他人或者单位骗取社会保险待遇；
（七）隐瞒丧失领取条件的事实，领取社会保险待遇；
（八）其他侵害社会保险基金安全的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_1f31acfacfe0_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1f31acfacfe0_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1f31acfacfe0_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1f31acfacfe0_21, and_assoc]
example : (check_1f31acfacfe0_21 false false false false false false false false, check_1f31acfacfe0_21 false false false false false false false true, check_1f31acfacfe0_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文
第三十六条　负责社会保险基金监督的行政部门发现涉嫌违反社会保险基金相关法律、法规的行为，属于本部门管辖范围，需要调查处理的，应当在发现之日起五个工作日内立案；不属于本部门管辖范围的，应当在发现之日起三个工作日内移交有权处理的部门。
工作日数余量 · 「五个工作日内」
-/
def check_1f31acfacfe0_36 := remaining .workday 5
theorem rule_1f31acfacfe0_36 (used : Nat) :
    (∃ r : Int, check_1f31acfacfe0_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1f31acfacfe0_36 .workday 4, check_1f31acfacfe0_36 .workday 5, check_1f31acfacfe0_36 .workday 6, check_1f31acfacfe0_36 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文
第三十七条　负责社会保险基金监督的行政部门在监督过程中发现存在违反社会保险基金相关法律、法规以及国家和省的规定等问题的，应当在立案之日起六十个工作日内提出整改建议，依法作出处理决定或者向有关行政部门提出处理建议；情况复杂确需延长处理时限的，经本部门负责人批准，可以延长三十个工作日。有关单位应当按照要求整改或者作出处理，并将整改、处理情况报送提出建议的行政部门。
对违法行为的处理决定应当以书面形式或者法律允许的其他方式送达。
工作日数余量 · 「六十个工作日内」
-/
def check_1f31acfacfe0_37 := remaining .workday 60
theorem rule_1f31acfacfe0_37 (used : Nat) :
    (∃ r : Int, check_1f31acfacfe0_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_1f31acfacfe0_37 .workday 59, check_1f31acfacfe0_37 .workday 60, check_1f31acfacfe0_37 .workday 61, check_1f31acfacfe0_37 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文
第五十九条　用人单位不办理社会保险登记，由社会保险费征收机构或者其行政主管部门责令改正；逾期不改正的，对用人单位处应缴社会保险费数额一倍以上三倍以下的罚款，对其直接负责的主管人员和其他直接责任人员处五百元以上三千元以下的罚款。
用人单位未按时足额缴纳社会保险费的，由社会保险费征收机构责令限期缴纳或者补足，并自欠缴之日起，按日加收万分之五的滞纳金；逾期仍不缴纳的，由社会保险费征收机构或者其行政主管部门处欠缴数额一倍以上三倍以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_1f31acfacfe0_59 := inBand 50000 300000
theorem rule_1f31acfacfe0_59 (fen : Nat) :
    check_1f31acfacfe0_59 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_1f31acfacfe0_59 49999, check_1f31acfacfe0_59 50000, check_1f31acfacfe0_59 300000, check_1f31acfacfe0_59 300001) =
    (false, true, true, false) := by decide

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文
第二十二条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_c0f52610da60_22 := reached 20241101
theorem rule_c0f52610da60_22 (d : Nat) (h : check_c0f52610da60_22 d) (later : Nat) (le : d ≤ later) :
    check_c0f52610da60_22 later := reached_later h le
example : ¬ check_c0f52610da60_22 20241031 ∧ check_c0f52610da60_22 20241101 := by
  unfold check_c0f52610da60_22 reached
  decide

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文
第五十六条　信用服务机构、信用服务行业组织、其他企事业单位、社会组织及其工作人员违反本条例规定，有下列行为之一，由县级以上人民政府社会信用主管部门或者法律、法规规定的部门责令改正，对单位处五万元以上五十万元以下的罚款；对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下的罚款；有违法所得的，没收违法所得：
（一）违反本条例第二十二条规定，采集禁止采集的个人信息或者未经同意采集个人信息的；
（二）违反本条例第二十六条规定，危害社会信用信息安全的；
（三）违反本条例第四十二条规定，提供服务或者采集、使用个人社会信用信息的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_f33edbcd2fa9_56 := inBand 5000000 50000000
theorem rule_f33edbcd2fa9_56 (fen : Nat) :
    check_f33edbcd2fa9_56 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f33edbcd2fa9_56 4999999, check_f33edbcd2fa9_56 5000000, check_f33edbcd2fa9_56 50000000, check_f33edbcd2fa9_56 50000001) =
    (false, true, true, false) := by decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文
第十七条　乡镇人民政府、街道办事处应当自出具受理通知书后的十个工作日内，对申请人家庭情况入户调查核实，提出初审意见，并将调查核实结果在村民委员会、居民委员会设置的村（居）务公开栏、社区公开栏以及乡镇人民政府、街道办事处公共服务大厅进行公示，有条件的还应当同时通过网络平台公示，公示期为七日。
公示期满无异议的，由乡镇人民政府、街道办事处于公示期满后的三个工作日内将相关材料报送县级人民政府民政部门审批；公示期间有异议且能提供有效证明材料的，乡镇人民政府、街道办事处应当组织民主评议，并将民主评议结果和相关材料一并报送县级人民政府民政部门审批。
民主评议由乡镇人民政府、街道办事处工作人员、村（居）党组织、村（居）民委员会成员和村（居）民代表等参加。
申请人户籍所在地与居住地不在同一行政区域的，受理最低生活保障申请的乡镇人民政府、街道办事处可以委托申请人居住地乡镇人民政府、街道办事处进行入户调查核实。
工作日数余量 · 「十个工作日内」
-/
def check_8df9b92c80c1_17 := remaining .workday 10
theorem rule_8df9b92c80c1_17 (used : Nat) :
    (∃ r : Int, check_8df9b92c80c1_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_8df9b92c80c1_17 .workday 9, check_8df9b92c80c1_17 .workday 10, check_8df9b92c80c1_17 .workday 11, check_8df9b92c80c1_17 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文
第二十条　最低生活保障家庭的人口状况、收入状况、财产状况发生变化的，应当自变化之日起三十日内告知乡镇人民政府、街道办事处。
县级人民政府民政部门以及乡镇人民政府、街道办事处应当对已获得最低生活保障家庭的人口状况、收入状况、财产状况进行定期复核。乡镇人民政府、街道办事处对获得最低生活保障家庭的家庭经济状况信息化核对每半年至少进行一次，入户调查核实每年至少进行一次。县级人民政府民政部门每年对已获得最低生活保障家庭的人口状况、收入状况、财产状况进行随机抽查。
日数余量 · 「自变化之日起三十日内」
-/
def check_8df9b92c80c1_20 := remaining .day 30
theorem rule_8df9b92c80c1_20 (used : Nat) :
    (∃ r : Int, check_8df9b92c80c1_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8df9b92c80c1_20 .day 29, check_8df9b92c80c1_20 .day 30, check_8df9b92c80c1_20 .day 31, check_8df9b92c80c1_20 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文
第五十七条　县级人民政府民政部门或者乡镇人民政府、街道办事处依申请或者依有关部门、社会组织、公民个人的报告，可以启动紧急程序，实施先行救助。在救助后的十个工作日内补办申请审批手续，救助情况在救助对象的户籍所在地（居住地）进行公示，公示期为一年。
工作日数余量 · 「十个工作日内」
-/
def check_8df9b92c80c1_57 := remaining .workday 10
theorem rule_8df9b92c80c1_57 (used : Nat) :
    (∃ r : Int, check_8df9b92c80c1_57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_8df9b92c80c1_57 .workday 9, check_8df9b92c80c1_57 .workday 10, check_8df9b92c80c1_57 .workday 11, check_8df9b92c80c1_57 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文
第六十四条　救助管理机构对入站后无法提供个人信息的受助人员，应当通过受助人员指纹、体貌特征等线索，及时查询比对全国救助管理信息系统中的救助信息和寻亲信息。发现疑似走失、被遗弃、被拐卖情形的，应当及时报请公安机关协查受助人员身份信息，公安机关应当及时受理、答复。
救助管理机构应当在流浪、乞讨及其走失人员入站后的二十四小时内，通过全国救助管理信息系统、全国救助寻亲网发布寻亲公告，公布受助人员照片等信息，还可以通过广播、电视、报纸等方式公开寻亲。
救助管理机构应当在流浪、乞讨及其走失人员入站后七个工作日内，报请公安机关采集DNA数据。公安机关应当在收到报告后一个月内免费采集、录入全国打拐DNA信息库，并将比对结果反馈救助管理机构。
工作日数余量 · 「七个工作日内」
-/
def check_8df9b92c80c1_64 := remaining .workday 7
theorem rule_8df9b92c80c1_64 (used : Nat) :
    (∃ r : Int, check_8df9b92c80c1_64 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_8df9b92c80c1_64 .workday 6, check_8df9b92c80c1_64 .workday 7, check_8df9b92c80c1_64 .workday 8, check_8df9b92c80c1_64 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
