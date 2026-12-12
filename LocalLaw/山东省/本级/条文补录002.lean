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

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文
第二十三条　违反本条例规定，有第十四条和第十五条第(一)、(二)、(三)、(四)、(五)、(六)、(八)项规定行为之一的，由县级以上人民政府地震行政主管部门给予警告，责令停止违法行为，恢复原状或者采取其他补救措施，对个人可以处五千元以下的罚款，对单位处二万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_ea48909bb21a_23 := inBand 2000000 10000000
theorem rule_ea48909bb21a_23 (fen : Nat) :
    check_ea48909bb21a_23 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ea48909bb21a_23 1999999, check_ea48909bb21a_23 2000000, check_ea48909bb21a_23 10000000, check_ea48909bb21a_23 10000001) =
    (false, true, true, false) := by decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文
第二十一条　有下列情形之一的，经城乡规划审批机关批准，规划组织编制机关可以按照规定的权限和程序，对省域和区域性城镇体系规划、城市总体规划、县城总体规划、镇总体规划进行修改：
（一）上位城乡规划发生变更，提出修改规划要求的；
（二）行政区划调整确需修改规划的；
（三）经评估确需修改规划的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，经城乡规划审批机关批准，规划组织编制机关可以按照规定的权限和程序，对省域和区域性城镇体系规划、城市总体规划、县城总体规划、镇总体规划进行修改：」
-/
def check_7633544400d9_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7633544400d9_21 (x1 x2 x3 x4 : Bool) :
    check_7633544400d9_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7633544400d9_21, and_assoc]
example : (check_7633544400d9_21 false false false false, check_7633544400d9_21 false false false true, check_7633544400d9_21 true false false false) =
    (false, true, true) := by decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文
第二十七条　城乡规划编制单位应当在规划编制委托合同签订后十日内，将合同报项目所在地城乡规划主管部门备案。
日数余量 · 「十日内」
-/
def check_7633544400d9_27 := remaining .day 10
theorem rule_7633544400d9_27 (used : Nat) :
    (∃ r : Int, check_7633544400d9_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_7633544400d9_27 .day 9, check_7633544400d9_27 .day 10, check_7633544400d9_27 .day 11, check_7633544400d9_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文
第七十四条　未经城乡规划主管部门批准，擅自改变已经建成并投入使用的建筑物、构筑物使用性质的，由城乡规划主管部门责令限期改正，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_7633544400d9_74 := inBand 3000000 10000000
theorem rule_7633544400d9_74 (fen : Nat) :
    check_7633544400d9_74 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_7633544400d9_74 2999999, check_7633544400d9_74 3000000, check_7633544400d9_74 10000000, check_7633544400d9_74 10000001) =
    (false, true, true, false) := by decide

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文
第三十八条　违反本条例规定，有下列行为之一的，由城市建设主管部门或者其他有关部门责令其限期改正，可以处二千元以上二万元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）占用城市主要道路作为集贸市场和停车场及摆摊设点的；
（二）擅自挖掘城市道路的，或者经批准挖掘城市道路后，未及时清理现场并恢复城市道路原状的；
（三）未对设置在城市道路上的各种管线的检查井、箱盖及城市道路附属设施出现的破损、移位或者丢失及时修复、正位或者补缺的；
（四）在公共供水管道上直接装泵抽水的；
（五）擅自在城市供水、排水、供气、供热管道及设施安全距离范围内修筑建筑物、构筑物和堆放物品的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_64e2ab4459f9_38 := inBand 200000 2000000
theorem rule_64e2ab4459f9_38 (fen : Nat) :
    check_64e2ab4459f9_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_64e2ab4459f9_38 199999, check_64e2ab4459f9_38 200000, check_64e2ab4459f9_38 2000000, check_64e2ab4459f9_38 2000001) =
    (false, true, true, false) := by decide

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文
第五十二条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_039a7bf182e0_52 := reached 20220101
theorem rule_039a7bf182e0_52 (d : Nat) (h : check_039a7bf182e0_52 d) (later : Nat) (le : d ≤ later) :
    check_039a7bf182e0_52 later := reached_later h le
example : ¬ check_039a7bf182e0_52 20211231 ∧ check_039a7bf182e0_52 20220101 := by
  unfold check_039a7bf182e0_52 reached
  decide

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文
第四十七条　违反本条例规定，排放工业废气或者有毒有害大气污染物的排污单位未按照规定和监测规范设置监测点位和采样监测平台的，由生态环境主管部门责令改正，拒不改正的，处二万元以上二十万元以下的罚款；情节严重的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_3a96df763123_47 := inBand 2000000 20000000
theorem rule_3a96df763123_47 (fen : Nat) :
    check_3a96df763123_47 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_3a96df763123_47 1999999, check_3a96df763123_47 2000000, check_3a96df763123_47 20000000, check_3a96df763123_47 20000001) =
    (false, true, true, false) := by decide

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文
第四十八条　违反本条例规定，排污单位未按照规定对不经过排气筒集中排放的大气污染物采取必要的污染防治措施的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
排污单位有前款规定行为，受到罚款处罚，经责令改正拒不改正的，作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_3a96df763123_48 := inBand 2000000 20000000
theorem rule_3a96df763123_48 (fen : Nat) :
    check_3a96df763123_48 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_3a96df763123_48 1999999, check_3a96df763123_48 2000000, check_3a96df763123_48 20000000, check_3a96df763123_48 20000001) =
    (false, true, true, false) := by decide

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文
第十五条　妇女享有与男子平等的人身和人格权益。
妇女的生命权、身体权、健康权不受侵犯，妇女的人身自由不受侵犯。禁止下列行为：
（一）虐待、遗弃、残害、强奸妇女；
（二）拐卖、绑架妇女，收买被拐卖、绑架的妇女，阻碍解救被拐卖、绑架的妇女；
（三）遗弃、残害、买卖女婴；
（四）非法拘禁或者以威胁、恐吓等其他非法手段剥夺、限制妇女的人身自由；
（五）非法搜查妇女的身体；
（六）其他侵害妇女生命权、身体权、健康权的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_4a21d4f72ac0_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4a21d4f72ac0_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4a21d4f72ac0_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4a21d4f72ac0_15, and_assoc]
example : (check_4a21d4f72ac0_15 false false false false false false, check_4a21d4f72ac0_15 false false false false false true, check_4a21d4f72ac0_15 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文
第十六条　妇女的姓名权、肖像权、名誉权、荣誉权、隐私权和个人信息等受法律保护。禁止下列行为：
（一）广播、电视、报刊、网络等媒体通过夸大事实、过度渲染等方式贬损妇女人格权益；
（二）在网络上针对妇女个人肆意发布谩骂侮辱、造谣诽谤等信息的网络暴力；
（三）利用生成式人工智能技术发布贬损妇女人格尊严的信息；
（四）在广告等商业经营活动中贬损妇女人格尊严；
（五）以刺探、侵扰、泄露、公开等方式侵害妇女的隐私权；
（六）歧视生育女婴或者残疾婴儿的妇女和不育妇女；
（七）在健康体检、孕产期保健以及其他医疗活动中侮辱、猥亵妇女；
（八）其他侵害妇女人格权益的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_4a21d4f72ac0_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_4a21d4f72ac0_16 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_4a21d4f72ac0_16 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_4a21d4f72ac0_16, and_assoc]
example : (check_4a21d4f72ac0_16 false false false false false false false false, check_4a21d4f72ac0_16 false false false false false false false true, check_4a21d4f72ac0_16 true false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文
第二十三条　设立幼儿园应当具备下列条件：
（一）符合幼儿园布局规划和学前教育发展需要；
（二）有章程、组织机构和规范的名称；
（三）有符合规定的场所、设施和设备；
（四）有符合规定的园长、教师和保育、卫生保健、财务、安全保卫等人员；
（五）有必备的办学资金和稳定的经费来源；
（六）法律、法规规定的其他条件。
全部条件 · 「设立幼儿园应当具备下列条件：」
-/
def check_1aa457435d95_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_1aa457435d95_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1aa457435d95_23 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_1aa457435d95_23, and_assoc]
example : (check_1aa457435d95_23 true true true true true true, check_1aa457435d95_23 true true true true true false, check_1aa457435d95_23 false true true true true true) =
    (true, false, false) := by decide

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文
第七十四条　违反本条例规定，幼儿园有下列行为之一的，由县级以上人民政府教育行政部门给予警告，责令限期改正，通报批评,处五千元以上三万元以下罚款；有违法所得的，没收违法所得：
（一）组织儿童参加商业活动和无安全保障的活动的；
（二）歧视或者拒绝接收具有接受普通教育能力的残疾儿童入园的；
（三）在儿童入园前违反规定对儿童进行考试或者测查的；
（四）使用小学化教育方式、教授小学教育内容、布置小学教育内容的作业或者组织与小学教育内容有关的考试、测验的；
（五）使用或者要求家长购买幼儿教材和教辅资料，向家长推销或者变相推销玩具、教具、图书的；
（六）使用包含色情、暴力、网络游戏以及违背保育教育规律等内容的应用软件以及其他相关物品的；
（七）允许商业广告、商业活动进入幼儿园的。
公办幼儿园有前款规定行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_1aa457435d95_74 := inBand 500000 3000000
theorem rule_1aa457435d95_74 (fen : Nat) :
    check_1aa457435d95_74 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_1aa457435d95_74 499999, check_1aa457435d95_74 500000, check_1aa457435d95_74 3000000, check_1aa457435d95_74 3000001) =
    (false, true, true, false) := by decide

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文
第六十三条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_a9a199b748f7_63 := reached 20190101
theorem rule_a9a199b748f7_63 (d : Nat) (h : check_a9a199b748f7_63 d) (later : Nat) (le : d ≤ later) :
    check_a9a199b748f7_63 later := reached_later h le
example : ¬ check_a9a199b748f7_63 20181231 ∧ check_a9a199b748f7_63 20190101 := by
  unfold check_a9a199b748f7_63 reached
  decide

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文
第五十四条　本条例自2018年11月1日起施行。
施行日 · 「本条例自2018年11月1日起施行。」
-/
def check_a63d5fe1ef8c_54 := reached 20181101
theorem rule_a63d5fe1ef8c_54 (d : Nat) (h : check_a63d5fe1ef8c_54 d) (later : Nat) (le : d ≤ later) :
    check_a63d5fe1ef8c_54 later := reached_later h le
example : ¬ check_a63d5fe1ef8c_54 20181031 ∧ check_a63d5fe1ef8c_54 20181101 := by
  unfold check_a63d5fe1ef8c_54 reached
  decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第七十四条　违反本条例规定，生产经营单位的安全总监未履行安全生产管理工作职责的，责令限期改正，处一万元以上三万元以下的罚款；导致发生生产安全事故的，暂停或者吊销其与安全生产有关的资格，并处上一年年收入百分之二十以上百分之五十以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_f2944509df6c_74 := inBand 1000000 3000000
theorem rule_f2944509df6c_74 (fen : Nat) :
    check_f2944509df6c_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_f2944509df6c_74 999999, check_f2944509df6c_74 1000000, check_f2944509df6c_74 3000000, check_f2944509df6c_74 3000001) =
    (false, true, true, false) := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第七十五条　违反本条例规定，生产经营单位有下列情形之一的，责令限期改正，处三万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款：
（一）未按照规定建立全员安全生产责任制的；
（二）未按照规定设置安全总监的；
（三）未按照规定建立安全生产委员会的；
（四）未按照规定提取和使用安全生产费用的；
（五）高危生产经营单位的主要负责人、分管安全生产的负责人或者安全总监、安全生产管理人员未按照规定经考核合格的；
（六）未按照规定对从业人员在上岗前进行安全生产教育和培训的；
（七）高危生产经营单位未按照规定执行单位负责人现场带班制度的；
（八）未按照规定对常驻协作单位进行安全管理的。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_f2944509df6c_75 := inBand 3000000 10000000
theorem rule_f2944509df6c_75 (fen : Nat) :
    check_f2944509df6c_75 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f2944509df6c_75 2999999, check_f2944509df6c_75 3000000, check_f2944509df6c_75 10000000, check_f2944509df6c_75 10000001) =
    (false, true, true, false) := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第七十六条　生产经营单位违反本条例第三十条第一款规定的，责令限期改正，处三万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
生产经营单位违反本条例第三十条第一款规定，导致发生生产安全事故的，依照法律规定处以罚款，并对直接负责的主管人员和其他直接责任人员处五万元以上二十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_f2944509df6c_76 := inBand 3000000 10000000
theorem rule_f2944509df6c_76 (fen : Nat) :
    check_f2944509df6c_76 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f2944509df6c_76 2999999, check_f2944509df6c_76 3000000, check_f2944509df6c_76 10000000, check_f2944509df6c_76 10000001) =
    (false, true, true, false) := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第七十七条　生产经营单位进行危险作业，违反本条例第三十五条第一款规定的，责令限期改正，处三万元以上十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_f2944509df6c_77 := inBand 3000000 10000000
theorem rule_f2944509df6c_77 (fen : Nat) :
    check_f2944509df6c_77 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f2944509df6c_77 2999999, check_f2944509df6c_77 3000000, check_f2944509df6c_77 10000000, check_f2944509df6c_77 10000001) =
    (false, true, true, false) := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第七十八条　违反本条例规定，承担安全评价、认证、检测、检验职责的机构违法更改或者简化安全评价、认证、检测、检验程序和内容，或者转让、转包承接的服务项目的，没收违法所得，并处违法所得一倍以上三倍以下的罚款；没有违法所得的，处三万元以上十万元以下的罚款；对直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_f2944509df6c_78 := inBand 3000000 10000000
theorem rule_f2944509df6c_78 (fen : Nat) :
    check_f2944509df6c_78 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f2944509df6c_78 2999999, check_f2944509df6c_78 3000000, check_f2944509df6c_78 10000000, check_f2944509df6c_78 10000001) =
    (false, true, true, false) := by decide

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文
第八十条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_f2944509df6c_80 := reached 20220301
theorem rule_f2944509df6c_80 (d : Nat) (h : check_f2944509df6c_80 d) (later : Nat) (le : d ≤ later) :
    check_f2944509df6c_80 later := reached_later h le
example : ¬ check_f2944509df6c_80 20220228 ∧ check_f2944509df6c_80 20220301 := by
  unfold check_f2944509df6c_80 reached
  decide

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文
第五十二条　违反本条例规定，有下列行为之一的，由县级以上宗教事务部门会同有关部门责令改正：
（一）干扰正常宗教活动开展；
（二）歧视信教公民或者不信教公民，造成不良后果；
（三）在不同宗教之间、同一宗教内部以及信教公民与不信教公民之间制造矛盾与冲突；
（四）强制公民信仰宗教或者不信仰宗教。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上宗教事务部门会同有关部门责令改正：」
-/
def check_7c497a7af6eb_52 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7c497a7af6eb_52 (x1 x2 x3 x4 : Bool) :
    check_7c497a7af6eb_52 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7c497a7af6eb_52, and_assoc]
example : (check_7c497a7af6eb_52 false false false false, check_7c497a7af6eb_52 false false false true, check_7c497a7af6eb_52 true false false false) =
    (false, true, true) := by decide

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文
第五十五条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_7c497a7af6eb_55 := reached 20191001
theorem rule_7c497a7af6eb_55 (d : Nat) (h : check_7c497a7af6eb_55 d) (later : Nat) (le : d ≤ later) :
    check_7c497a7af6eb_55 later := reached_later h le
example : ¬ check_7c497a7af6eb_55 20190930 ∧ check_7c497a7af6eb_55 20191001 := by
  unfold check_7c497a7af6eb_55 reached
  decide

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文
第十一条　实施产品质量监督检查的工作人员执行公务时，必须出示检查凭证。需要抽取检验样品的，应当填写抽样单，并按照国家或者省质量技术监督部门规定或者确认的抽样标准，确定抽样数量。所需检验样品，由被检查者提供。
检验过的样品，除已合理损耗和有关部门依法决定没收的产品外，应当在检验工作结束且被检查者无异议后三十日内返还。
日数余量 · 「三十日内」
-/
def check_cc2341f87d88_11 := remaining .day 30
theorem rule_cc2341f87d88_11 (used : Nat) :
    (∃ r : Int, check_cc2341f87d88_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_cc2341f87d88_11 .day 29, check_cc2341f87d88_11 .day 30, check_cc2341f87d88_11 .day 31, check_cc2341f87d88_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文
第十三条　产品质量监督检查的检验结果应当告知被检查者。被检查者对检验结果有异议的，可以自接到检验结果之日起十五日内书面向实施监督检查的质量技术监督部门或者其上级质量技术监督部门提出复检申请。质量技术监督部门应当组织调查，需要重新进行检验的，应当于十日内另行指定检验机构对原样品或者备用样品重新进行检验，并做出复检结论。不具备重新检验条件的，应当在复检结论中载明。复检费用由责任方承担。
日数余量 · 「自接到检验结果之日起十五日内」
-/
def check_cc2341f87d88_13 := remaining .day 15
theorem rule_cc2341f87d88_13 (used : Nat) :
    (∃ r : Int, check_cc2341f87d88_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_cc2341f87d88_13 .day 14, check_cc2341f87d88_13 .day 15, check_cc2341f87d88_13 .day 16, check_cc2341f87d88_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文
第十五条　涉嫌违法的产品需要检验或者鉴定的，有关部门应当按照规定抽取样品，送法定机构进行检验或者鉴定；涉嫌冒用他人厂名、厂址以及其他侵权行为的产品，质量技术监督部门或者有关部门可以送被侵权者进行鉴别和举证，被侵权者应当自收到样品之日起七日内出具鉴别报告，并对报告的真实性负责。鉴别报告和举证内容经质量技术监督部门或者有关部门核实后，可以依法作出处理决定。
因涉嫌违法被查封、扣押的产品经检验或者鉴定不属于违法产品的，应当自收到检验或者鉴定结论之日起三日内解除查封、扣押并返还原主。
日数余量 · 「自收到样品之日起七日内」
-/
def check_cc2341f87d88_15 := remaining .day 7
theorem rule_cc2341f87d88_15 (used : Nat) :
    (∃ r : Int, check_cc2341f87d88_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cc2341f87d88_15 .day 6, check_cc2341f87d88_15 .day 7, check_cc2341f87d88_15 .day 8, check_cc2341f87d88_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文
第二十七条　任何单位和个人不得为国家禁止生产、销售的产品的生产、销售者提供便利条件。
知道或者应当知道他人生产、销售国家禁止生产、销售的产品，并有下列情形之一的，属于为其提供便利条件：
（一）提供场地、设备或者仓储、保管及运输等服务的；
（二）提供票据、帐号、虚假证明或者代签合同的；
（三）制作、销售或者提供标识、包装物的；
（四）提供其他便利条件的。
任一情形 · 「知道或者应当知道他人生产、销售国家禁止生产、销售的产品，并有下列情形之一的，属于为其提供便利条件：」
-/
def check_cc2341f87d88_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cc2341f87d88_27 (x1 x2 x3 x4 : Bool) :
    check_cc2341f87d88_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cc2341f87d88_27, and_assoc]
example : (check_cc2341f87d88_27 false false false false, check_cc2341f87d88_27 false false false true, check_cc2341f87d88_27 true false false false) =
    (false, true, true) := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文
第十条　承包方和土地经营权人应当依法保护并合理利用土地，不得有下列行为：
（一）在承包地上建窑、建坟；
（二）擅自在承包地上建房、挖砂、采石、采矿、取土等；
（三）破坏原有的灌溉、排涝、道路等生产设施；
（四）法律、法规禁止的其他行为。
禁止行为 · 「承包方和土地经营权人应当依法保护并合理利用土地，不得有下列行为：」
-/
def check_8d42223c7d3d_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8d42223c7d3d_10 (x1 x2 x3 x4 : Bool) :
    check_8d42223c7d3d_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8d42223c7d3d_10, and_assoc]
example : (check_8d42223c7d3d_10 false false false false, check_8d42223c7d3d_10 false false false true, check_8d42223c7d3d_10 true false false false) =
    (false, true, true) := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文
第十六条　承包方转让土地承包经营权的，应当征得发包方同意，由发包方在转让合同上签署意见并加盖公章。
本集体经济组织内部，承包方之间互换全部或者部分土地承包经营权的，应当自互换合同签订之日起三十日内，向发包方备案。
土地承包经营权转让、互换的，发包方与承包方应当变更或者解除原土地承包合同。当事人可以向登记机构申请登记。未经登记，不得对抗善意第三人。
日数余量 · 「自互换合同签订之日起三十日内」
-/
def check_8d42223c7d3d_16 := remaining .day 30
theorem rule_8d42223c7d3d_16 (used : Nat) :
    (∃ r : Int, check_8d42223c7d3d_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8d42223c7d3d_16 .day 29, check_8d42223c7d3d_16 .day 30, check_8d42223c7d3d_16 .day 31, check_8d42223c7d3d_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文
第三十条　任何组织或者个人投诉、举报农村土地承包行为的，乡镇人民政府、有关街道办事处或者县级以上人民政府农业农村、林业等主管部门应当在收到投诉、举报之日起十五日内决定是否受理；不予受理的，应当书面告知投诉人或者举报人，并说明理由。
日数余量 · 「十五日内」
-/
def check_8d42223c7d3d_30 := remaining .day 15
theorem rule_8d42223c7d3d_30 (used : Nat) :
    (∃ r : Int, check_8d42223c7d3d_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d42223c7d3d_30 .day 14, check_8d42223c7d3d_30 .day 15, check_8d42223c7d3d_30 .day 16, check_8d42223c7d3d_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文
第三十七条　本办法自2021年10月1日起施行。
施行日 · 「本办法自2021年10月1日起施行。」
-/
def check_8d42223c7d3d_37 := reached 20211001
theorem rule_8d42223c7d3d_37 (d : Nat) (h : check_8d42223c7d3d_37 d) (later : Nat) (le : d ≤ later) :
    check_8d42223c7d3d_37 later := reached_later h le
example : ¬ check_8d42223c7d3d_37 20210930 ∧ check_8d42223c7d3d_37 20211001 := by
  unfold check_8d42223c7d3d_37 reached
  decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第十六条　居民委员会成员的选举应当实行差额选举。
居民委员会成员候选人由社区党组织或者十名以上选民联合提名推荐。提名推荐候选人，应当从全体居民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的人为候选人。
被开除中国共产党党籍，因犯罪受过刑事处罚，利用黑恶势力从事非法活动，组织或者参加非法宗教活动或者邪教活动的，不得作为候选人。
提名推荐的候选人人数较多时，经居民选举委员会讨论决定，可以对提名推荐的候选人进行预选，并按照得票数确定候选人。经预选确定的候选人人数应当多于居民委员会成员应选名额二至三人。
候选人产生后，居民选举委员会应当按照候选人姓氏笔画顺序张榜公布，并在五日内举行选举。
日数余量 · 「五日内」
-/
def check_4af06e34dada_16 := remaining .day 5
theorem rule_4af06e34dada_16 (used : Nat) :
    (∃ r : Int, check_4af06e34dada_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_4af06e34dada_16 .day 4, check_4af06e34dada_16 .day 5, check_4af06e34dada_16 .day 6, check_4af06e34dada_16 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第十九条　候选人或者另选的选民获得参加投票的人员过半数的选票，始得当选。另选的选民应当符合候选人的条件。当选人数不足应选名额的，应当在三十日内就不足的名额另行选举。另行选举不重新进行选民登记。
另行选举的，以第一次投票未当选的人员得票多的为候选人，候选人以得票多的当选，但是所得票数不得少于已投选票总数的三分之一。
主任、副主任按照职务票数依次确定当选；职务票数相等时，以总得票数多的当选。统计副主任职务票数时，应当将其获得的主任票数和副主任票数相加；统计委员总得票数时，应当将其获得的主任票数、副主任票数和委员票数相加。
得票数相等不能确定当选人时，应当就得票相等的人员再次投票，以得票多的当选。
日数余量 · 「三十日内」
-/
def check_4af06e34dada_19 := remaining .day 30
theorem rule_4af06e34dada_19 (used : Nat) :
    (∃ r : Int, check_4af06e34dada_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4af06e34dada_19 .day 29, check_4af06e34dada_19 .day 30, check_4af06e34dada_19 .day 31, check_4af06e34dada_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第二十二条　罢免居民委员会成员，应当依法向居民委员会和街道办事处、乡镇人民政府提出，并书面说明要求罢免的理由。居民委员会应当自接到符合条件的罢免要求之日起三十日内，按照其选举产生的方式组织进行投票表决；逾期未组织投票的，街道办事处、乡镇人民政府应当自接到罢免要求之日起六十日内组织进行投票表决。罢免未获通过，一年内以同一事实和理由再次对该成员提出罢免要求的，不再启动罢免程序。
日数余量 · 「自接到符合条件的罢免要求之日起三十日内」
-/
def check_4af06e34dada_22 := remaining .day 30
theorem rule_4af06e34dada_22 (used : Nat) :
    (∃ r : Int, check_4af06e34dada_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4af06e34dada_22 .day 29, check_4af06e34dada_22 .day 30, check_4af06e34dada_22 .day 31, check_4af06e34dada_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第三十六条　居民委员会主任依法实行任期和离任经济责任审计。经济责任审计由县（市、区）人民政府财政部门、审计部门指导，街道办事处、乡镇人民政府负责组织。届中离任经济责任审计结果应当自离任之日起三十日内完成并公布，届满离任经济责任审计结果应当在下一届居民委员会选举之前完成并公布。
日数余量 · 「自离任之日起三十日内」
-/
def check_4af06e34dada_36 := remaining .day 30
theorem rule_4af06e34dada_36 (used : Nat) :
    (∃ r : Int, check_4af06e34dada_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4af06e34dada_36 .day 29, check_4af06e34dada_36 .day 30, check_4af06e34dada_36 .day 31, check_4af06e34dada_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文
第四十三条　本办法自2026年4月1日起施行。
施行日 · 「本办法自2026年4月1日起施行。」
-/
def check_4af06e34dada_43 := reached 20260401
theorem rule_4af06e34dada_43 (d : Nat) (h : check_4af06e34dada_43 d) (later : Nat) (le : d ≤ later) :
    check_4af06e34dada_43 later := reached_later h le
example : ¬ check_4af06e34dada_43 20260331 ∧ check_4af06e34dada_43 20260401 := by
  unfold check_4af06e34dada_43 reached
  decide

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文
第四十四条　本办法自2025年5月1日起施行。
施行日 · 「本办法自2025年5月1日起施行。」
-/
def check_b99f33e7e036_44 := reached 20250501
theorem rule_b99f33e7e036_44 (d : Nat) (h : check_b99f33e7e036_44 d) (later : Nat) (le : d ≤ later) :
    check_b99f33e7e036_44 later := reached_later h le
example : ¬ check_b99f33e7e036_44 20250430 ∧ check_b99f33e7e036_44 20250501 := by
  unfold check_b99f33e7e036_44 reached
  decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第十八条　村民委员会成员的选举应当实行差额选举。
村民委员会成员候选人由村党组织或者登记参加选举的村民提名推荐。提名推荐候选人，应当从全体村民利益出发，推荐拥护中国共产党的领导、奉公守法、品行良好、公道正派、热心公益、具有一定文化水平和工作能力的村民为候选人。提名推荐的候选人中，妇女应当占一定比例。
被开除中国共产党党籍，因犯罪受过刑事处罚，利用宗族或者黑恶势力从事非法活动，组织或者参加非法宗教活动或者邪教活动的，不得作为候选人。
提名推荐的候选人人数较多时，经村民选举委员会讨论决定，可以对提名推荐的候选人进行预选，并按照得票数确定候选人。经预选确定的候选人人数应当多于村民委员会成员应选名额二至三人。其中，候选人中应当至少有一名妇女；没有妇女候选人的，以得票最多的妇女为候选人。
候选人产生后，村民选举委员会应当按照候选人姓氏笔画顺序张榜公布，并在五日内举行选举。
候选人放弃参选资格的，应当向村民选举委员会提出书面申请，由村民选举委员会确认并公布。由此造成候选人人数不足的，应当就不足名额另行提名；采取预选方式确定候选人的，按照预选得票数依次递补。
日数余量 · 「五日内」
-/
def check_6b19ac689f38_18 := remaining .day 5
theorem rule_6b19ac689f38_18 (used : Nat) :
    (∃ r : Int, check_6b19ac689f38_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6b19ac689f38_18 .day 4, check_6b19ac689f38_18 .day 5, check_6b19ac689f38_18 .day 6, check_6b19ac689f38_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第二十四条　当选人数不足应选名额的，不足的名额另行选举。当选人数达到三人以上并且有妇女当选的，经村民会议或者村民代表会议同意，可以不再另行选举。
另行选举的，应当自前一次投票产生选举结果之日起三十日内完成。另行选举时，以前一次投票未当选的人员得票多的为候选人，候选人以得票多的当选，但是所得票数不得少于已投选票总数的三分之一。
另行选举不重新对参加选举的村民进行登记。
日数余量 · 「自前一次投票产生选举结果之日起三十日内」
-/
def check_6b19ac689f38_24 := remaining .day 30
theorem rule_6b19ac689f38_24 (used : Nat) :
    (∃ r : Int, check_6b19ac689f38_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6b19ac689f38_24 .day 29, check_6b19ac689f38_24 .day 30, check_6b19ac689f38_24 .day 31, check_6b19ac689f38_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第二十七条　村民委员会下属委员会成员、村民小组组长、村民代表，自村民委员会成立后十五日内组织推选产生，其任期与村民委员会任期相同，可以连选连任。
日数余量 · 「十五日内」
-/
def check_6b19ac689f38_27 := remaining .day 15
theorem rule_6b19ac689f38_27 (used : Nat) :
    (∃ r : Int, check_6b19ac689f38_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_6b19ac689f38_27 .day 14, check_6b19ac689f38_27 .day 15, check_6b19ac689f38_27 .day 16, check_6b19ac689f38_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第二十九条　罢免村民委员会成员，应当依法向村民委员会和乡镇人民政府、街道办事处提出，并书面说明要求罢免的理由。村民委员会应当自接到符合条件的罢免要求之日起三十日内，按照其选举产生的方式组织进行投票表决；逾期未组织投票的，乡镇人民政府、街道办事处应当自接到罢免要求之日起六十日内组织进行投票表决。罢免未获通过，一年内以同一事实和理由再次对该成员提出罢免要求的，不再启动罢免程序。
日数余量 · 「自接到符合条件的罢免要求之日起三十日内」
-/
def check_6b19ac689f38_29 := remaining .day 30
theorem rule_6b19ac689f38_29 (used : Nat) :
    (∃ r : Int, check_6b19ac689f38_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6b19ac689f38_29 .day 29, check_6b19ac689f38_29 .day 30, check_6b19ac689f38_29 .day 31, check_6b19ac689f38_29 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文
第四十八条　村民委员会成员依法实行任期和离任经济责任审计。经济责任审计由县（市、区）人民政府农业农村部门、财政部门或者乡镇人民政府、街道办事处负责组织。届中离任经济责任审计结果应当自离任之日起三十日内完成并公布，届满离任经济责任审计结果应当在下一届村民委员会选举之前完成并公布。
实行村级会计委托代理服务的，可以由县（市、区）人民政府农业农村部门、财政部门对乡镇人民政府、街道办事处有关管理机构的代理服务事项进行审计。审计结果应当在有关村进行公布。
日数余量 · 「自离任之日起三十日内」
-/
def check_6b19ac689f38_48 := remaining .day 30
theorem rule_6b19ac689f38_48 (used : Nat) :
    (∃ r : Int, check_6b19ac689f38_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6b19ac689f38_48 .day 29, check_6b19ac689f38_48 .day 30, check_6b19ac689f38_48 .day 31, check_6b19ac689f38_48 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文
第三十三条　违反本办法规定，使用国家规定的禁用药物进行渔业生产的，由县级以上人民政府渔业行政主管部门给予警告，责令停止使用，没收其药物，可以并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_18009cbf8e22_33 := inBand 1000000 5000000
theorem rule_18009cbf8e22_33 (fen : Nat) :
    check_18009cbf8e22_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_18009cbf8e22_33 999999, check_18009cbf8e22_33 1000000, check_18009cbf8e22_33 5000000, check_18009cbf8e22_33 5000001) =
    (false, true, true, false) := by decide

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文
第二十五条　违反本办法，雇佣他人冒名献血的，由县级以上人民政府卫生行政部门视情节轻重，对单位处以五千元以上五万元以下的罚款，对个人处以五百元以上五千元以下的罚款。
违反本办法，伪造、涂改、出租、买卖、转借《无偿献血证》的，由县级以上人民政府卫生行政部门没收该证件，并处以五百元以上五千元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_0a7041358959_25 := inBand 500000 5000000
theorem rule_0a7041358959_25 (fen : Nat) :
    check_0a7041358959_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0a7041358959_25 499999, check_0a7041358959_25 500000, check_0a7041358959_25 5000000, check_0a7041358959_25 5000001) =
    (false, true, true, false) := by decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文
第十一条　申请举行的集会、游行、示威要求解决具体问题的，主管机关接到申请书后，可以通知有关机关或者单位同集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。
有关机关或者单位应在接到通知后一日内作出同意协商或者不同意协商的答复，同意协商的应在五日内将协商情况告知主管机关。
日数余量 · 「一日内」
-/
def check_97c81e100efc_11 := remaining .day 1
theorem rule_97c81e100efc_11 (used : Nat) :
    (∃ r : Int, check_97c81e100efc_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (check_97c81e100efc_11 .day 0, check_97c81e100efc_11 .day 1, check_97c81e100efc_11 .day 2, check_97c81e100efc_11 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文
第十七条　游行在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线：
（一）发生重大交通事故或交通堵塞的；
（二）发生火灾事故的；
（三）发生严重治安、刑事案件的；
（四）遇有其他不可预料情况的。
任一情形 · 「游行在行进中遇有下列情形之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线：」
-/
def check_97c81e100efc_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_97c81e100efc_17 (x1 x2 x3 x4 : Bool) :
    check_97c81e100efc_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_97c81e100efc_17, and_assoc]
example : (check_97c81e100efc_17 false false false false, check_97c81e100efc_17 false false false true, check_97c81e100efc_17 true false false false) =
    (false, true, true) := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第三十三条　被审计单位对审计机关作出的有关财政收支的审计决定不服的，可以自审计决定送达之日起六十日内提出书面申请，提请审计机关的本级人民政府裁决。本级人民政府的裁决为最终决定。
裁决由本级人民政府法制机构办理，具体办法由省人民政府制定。
日数余量 · 「自审计决定送达之日起六十日内」
-/
def check_a35c85e95ada_33 := remaining .day 60
theorem rule_a35c85e95ada_33 (used : Nat) :
    (∃ r : Int, check_a35c85e95ada_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a35c85e95ada_33 .day 59, check_a35c85e95ada_33 .day 60, check_a35c85e95ada_33 .day 61, check_a35c85e95ada_33 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第三十五条　依法接受审计的单位主要负责人对经济责任审计报告有异议的，可以自收到审计报告之日起三十日内向出具审计报告的审计机关申诉，审计机关应当自收到申诉之日起三十日内作出复查决定；对复查决定仍有异议的，可以自收到复查决定之日起三十日内向上一级审计机关申请复核，上一级审计机关应当自收到复核申请之日起六十日内作出复核决定。上一级审计机关的复核决定为最终决定。
日数余量 · 「自收到审计报告之日起三十日内」
-/
def check_a35c85e95ada_35 := remaining .day 30
theorem rule_a35c85e95ada_35 (used : Nat) :
    (∃ r : Int, check_a35c85e95ada_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a35c85e95ada_35 .day 29, check_a35c85e95ada_35 .day 30, check_a35c85e95ada_35 .day 31, check_a35c85e95ada_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文
第四十条　审计决定中涉及上缴财政资金，追缴税款、滞纳金，收缴国有资产收益的，审计机关可以向财政、税务、国有资产监督管理等部门发送审计建议书，建议收缴落实。有关部门应当予以协助，并自收到审计建议书之日起六十日内，将协助落实情况书面告知审计机关。
日数余量 · 「自收到审计建议书之日起六十日内」
-/
def check_a35c85e95ada_40 := remaining .day 60
theorem rule_a35c85e95ada_40 (used : Nat) :
    (∃ r : Int, check_a35c85e95ada_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a35c85e95ada_40 .day 59, check_a35c85e95ada_40 .day 60, check_a35c85e95ada_40 .day 61, check_a35c85e95ada_40 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文
第五十三条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_472da91e071c_53 := reached 20241201
theorem rule_472da91e071c_53 (d : Nat) (h : check_472da91e071c_53 d) (later : Nat) (le : d ≤ later) :
    check_472da91e071c_53 later := reached_later h le
example : ¬ check_472da91e071c_53 20241130 ∧ check_472da91e071c_53 20241201 := by
  unfold check_472da91e071c_53 reached
  decide

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文
第三十七条　职业中介机构不得有下列行为：
（一）提供虚假就业信息；
（二）为无合法证照的用人单位提供职业中介服务；
（三）伪造、涂改、转让职业中介许可证；
（四）扣押劳动者的居民身份证和其他证件，或者向劳动者收取押金；
（五）发布包含歧视性内容的就业信息；
（六）介绍未满十六周岁的未成年人就业；
（七）为无合法身份证件的劳动者提供职业中介服务；
（八）介绍劳动者从事法律、法规禁止的职业；
（九）以暴力、胁迫、欺诈等方式进行职业中介活动；
（十）超出核准的业务范围经营；
（十一）其他违反法律、法规规定的行为。
禁止行为 · 「职业中介机构不得有下列行为：」
-/
def check_b44000a27e24_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_b44000a27e24_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_b44000a27e24_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_b44000a27e24_37, and_assoc]
example : (check_b44000a27e24_37 false false false false false false false false false false false, check_b44000a27e24_37 false false false false false false false false false false true, check_b44000a27e24_37 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文
第五十七条　建立就业实习制度，鼓励尚未毕（结）业的在校学生参加就业实习，提高其就业能力。
职业院校、技工院校、职业技能培训机构组织尚未毕（结）业的在校学生到用人单位实习的，实习时间不得超过在校学习时间的百分之三十。
用人单位使用实习生的，应当与实习生所在的职业院校、技工院校、职业技能培训机构签订实习协议。实习协议应当载明三方的权利和义务。用人单位应当自实习协议签订之日起十五日内向实习所在地的县（市、区）人民政府人力资源社会保障部门备案。用人单位使用实习生的数量不得超过本单位在职职工总数的百分之三十。实习期间，用人单位应当发给实习生一定数额的生活费。
日数余量 · 「自实习协议签订之日起十五日内」
-/
def check_b44000a27e24_57 := remaining .day 15
theorem rule_b44000a27e24_57 (used : Nat) :
    (∃ r : Int, check_b44000a27e24_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b44000a27e24_57 .day 14, check_b44000a27e24_57 .day 15, check_b44000a27e24_57 .day 16, check_b44000a27e24_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文
第十八条　用人单位应当自收到《工会劳动法律监督意见书》之日起十五个工作日内，向发出《工会劳动法律监督意见书》的工会作出书面答复，说明情况并提出整改措施。存有异议的，应当在五个工作日内书面说明理由。
用人单位拒绝接收《工会劳动法律监督意见书》、逾期未作出书面答复或者无正当理由拒不整改的，地方总工会可以向同级人民政府人力资源社会保障等有关部门发出《工会劳动法律监督建议书》。
县级以上人民政府人力资源社会保障等有关部门收到《工会劳动法律监督建议书》后，应当依法处理，并在办结后十五个工作日内向发出《工会劳动法律监督建议书》的工会反馈调查处理结果。
工作日数余量 · 「自收到《工会劳动法律监督意见书》之日起十五个工作日内」
-/
def check_6d6846166020_18 := remaining .workday 15
theorem rule_6d6846166020_18 (used : Nat) :
    (∃ r : Int, check_6d6846166020_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_6d6846166020_18 .workday 14, check_6d6846166020_18 .workday 15, check_6d6846166020_18 .workday 16, check_6d6846166020_18 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文
第二十九条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_6d6846166020_29 := reached 20211001
theorem rule_6d6846166020_29 (d : Nat) (h : check_6d6846166020_29 d) (later : Nat) (le : d ≤ later) :
    check_6d6846166020_29 later := reached_later h le
example : ¬ check_6d6846166020_29 20210930 ∧ check_6d6846166020_29 20211001 := by
  unfold check_6d6846166020_29 reached
  decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文
第十二条　建设工程勘察、设计企业的名称、地址、注册资本、法定代表人等发生变化的，应当在市场监督管理部门办理变更手续后三十日内，到原发证机关办理资质证书变更手续。
日数余量 · 「三十日内」
-/
def check_a1f0a083c243_12 := remaining .day 30
theorem rule_a1f0a083c243_12 (used : Nat) :
    (∃ r : Int, check_a1f0a083c243_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a1f0a083c243_12 .day 29, check_a1f0a083c243_12 .day 30, check_a1f0a083c243_12 .day 31, check_a1f0a083c243_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文
第十四条　建设工程勘察、设计企业不得有下列行为：
（一）超越资质等级许可范围承揽业务；
（二）伪造、出借、转让、出卖资质证书或者证书专用章；
（三）以其他建设工程勘察、设计企业的名义承揽业务；
（四）法律、法规禁止的其他行为。
禁止行为 · 「建设工程勘察、设计企业不得有下列行为：」
-/
def check_a1f0a083c243_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a1f0a083c243_14 (x1 x2 x3 x4 : Bool) :
    check_a1f0a083c243_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a1f0a083c243_14, and_assoc]
example : (check_a1f0a083c243_14 false false false false, check_a1f0a083c243_14 false false false true, check_a1f0a083c243_14 true false false false) =
    (false, true, true) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文
第十六条　施工图审查机构不得有下列行为：
（一）超出认定的业务范围从事施工图审查；
（二）使用不具备执业资格的人员进行审查；
（三）未按照规定的审查内容进行审查；
（四）出具虚假的施工图审查合格书；
（五）发现违法违规行为不及时上报住房城乡建设主管部门；
（六）法律、法规禁止的其他行为。
禁止行为 · 「施工图审查机构不得有下列行为：」
-/
def check_a1f0a083c243_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a1f0a083c243_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a1f0a083c243_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a1f0a083c243_16, and_assoc]
example : (check_a1f0a083c243_16 false false false false false false, check_a1f0a083c243_16 false false false false false true, check_a1f0a083c243_16 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文
第五十条　违反本条例规定，建设工程勘察、设计企业有下列行为之一的，由住房城乡建设主管部门予以处罚：
（一）不及时办理资质证书变更手续的，由资质证书许可机关责令限期办理；逾期不办理的，处以一千元以上一万元以下罚款； 
（二）伪造、出借、转让、出卖资质证书或者证书专用章的，责令改正，给予警告，并处以一万元以上三万元以下罚款； 
（三）未按照规定向住房城乡建设主管部门报送统计报表和信用档案信息的，责令限期改正；逾期不改正的，处以一千元以上一万元以下罚款； 
（四）国家机关办公建筑和大型公共建筑设计未包含用电分项计量装置和节能监测系统的，责令改正，并处以十万元以上三十万元以下罚款；
（五）对实行集中供热的居住建筑未设计分户用热计量装置的，责令改正，并处以十万元以上三十万元以下罚款；
（六）对具备太阳能利用条件的城镇住宅建筑和集中供应热水的公共建筑，未按照规定进行一体化同步设计的，责令改正，并处以十万元以上三十万元以下罚款。
任一情形 · 「违反本条例规定，建设工程勘察、设计企业有下列行为之一的，由住房城乡建设主管部门予以处罚：」
-/
def check_a1f0a083c243_50 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a1f0a083c243_50 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a1f0a083c243_50 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a1f0a083c243_50, and_assoc]
example : (check_a1f0a083c243_50 false false false false false false, check_a1f0a083c243_50 false false false false false true, check_a1f0a083c243_50 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文
第十一条　城市、县城的主城区和规划区建设用地面积超过十平方千米的镇，有下列情形之一的，当地人民政府应当组织开展地震小区划：
（一）跨地震动参数区划分界线的；
（二）跨地震活动断层的；
（三）跨不同工程地质单元的。
任一情形 · 「城市、县城的主城区和规划区建设用地面积超过十平方千米的镇，有下列情形之一的，当地人民政府应当组织开展地震小区划：」
-/
def check_6d8e39b17234_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6d8e39b17234_11 (x1 x2 x3 : Bool) :
    check_6d8e39b17234_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6d8e39b17234_11, and_assoc]
example : (check_6d8e39b17234_11 false false false, check_6d8e39b17234_11 false false true, check_6d8e39b17234_11 true false false) =
    (false, true, true) := by decide

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文
第四十三条　违反本条例规定，擅自变动、损坏或者拆除建设工程抗震构件、隔震沟、隔震缝、隔震减震装置以及隔震标识的，由县级以上人民政府住房城乡建设、交通运输、水行政等有关主管部门按照职责分工责令停止违法行为，恢复原状或者采取其他补救措施，对个人处五万元以上十万元以下的罚款，对单位处十万元以上三十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_6d8e39b17234_43 := inBand 5000000 10000000
theorem rule_6d8e39b17234_43 (fen : Nat) :
    check_6d8e39b17234_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6d8e39b17234_43 4999999, check_6d8e39b17234_43 5000000, check_6d8e39b17234_43 10000000, check_6d8e39b17234_43 10000001) =
    (false, true, true, false) := by decide

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文
第四十七条　违反本条例规定，快递经营企业未按照规定处理无法投递又无法退回的快件的，由邮政管理机构予以警告或者通报批评，可以并处一千元以上三千元以下罚款；情节严重的，并处三千元以上一万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_95a1acd2776b_47 := inBand 100000 300000
theorem rule_95a1acd2776b_47 (fen : Nat) :
    check_95a1acd2776b_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_95a1acd2776b_47 99999, check_95a1acd2776b_47 100000, check_95a1acd2776b_47 300000, check_95a1acd2776b_47 300001) =
    (false, true, true, false) := by decide

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文
第四十八条　违反本条例规定，快递经营企业未按照规定时限处理投诉的，由邮政管理机构责令限期改正；逾期未改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_95a1acd2776b_48 := inBand 100000 300000
theorem rule_95a1acd2776b_48 (fen : Nat) :
    check_95a1acd2776b_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_95a1acd2776b_48 99999, check_95a1acd2776b_48 100000, check_95a1acd2776b_48 300000, check_95a1acd2776b_48 300001) =
    (false, true, true, false) := by decide

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文
第五十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_95a1acd2776b_52 := reached 20250101
theorem rule_95a1acd2776b_52 (d : Nat) (h : check_95a1acd2776b_52 d) (later : Nat) (le : d ≤ later) :
    check_95a1acd2776b_52 later := reached_later h le
example : ¬ check_95a1acd2776b_52 20241231 ∧ check_95a1acd2776b_52 20250101 := by
  unfold check_95a1acd2776b_52 reached
  decide

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文
第七十二条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_5f75e283cdf8_72 := reached 20210701
theorem rule_5f75e283cdf8_72 (d : Nat) (h : check_5f75e283cdf8_72 d) (later : Nat) (le : d ≤ later) :
    check_5f75e283cdf8_72 later := reached_later h le
example : ¬ check_5f75e283cdf8_72 20210630 ∧ check_5f75e283cdf8_72 20210701 := by
  unfold check_5f75e283cdf8_72 reached
  decide

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文
第六条　设立技术贸易机构，应当具备下列条件：
（一）有明确的业务方向和范围；
（二）有与业务范围相适应的资金；
（三）有固定的专业技术人员和管理人员；
（四）有固定的场所和必要的设施；
（五）有独立的名称和组织机构。
全部条件 · 「设立技术贸易机构，应当具备下列条件：」
-/
def check_65ecae6791f3_6 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_65ecae6791f3_6 (x1 x2 x3 x4 x5 : Bool) :
    check_65ecae6791f3_6 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_65ecae6791f3_6, and_assoc]
example : (check_65ecae6791f3_6 true true true true true, check_65ecae6791f3_6 true true true true false, check_65ecae6791f3_6 false true true true true) =
    (true, false, false) := by decide

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文
第九条　督学应当具备下列条件：
（一）坚持中国共产党的基本路线，热爱社会主义教育事业；
（二）熟悉有关教育法律、法规，有较高理论水平和实际工作能力；
（三）具有大学本科以上学历或者高级专业技术职务，有十年以上教育工作经历；
（四）坚持原则，秉公执法；
（五）身体健康，能坚持正常工作。
全部条件 · 「督学应当具备下列条件：」
-/
def check_f565d27448f3_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_f565d27448f3_9 (x1 x2 x3 x4 x5 : Bool) :
    check_f565d27448f3_9 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_f565d27448f3_9, and_assoc]
example : (check_f565d27448f3_9 true true true true true, check_f565d27448f3_9 true true true true false, check_f565d27448f3_9 false true true true true) =
    (true, false, false) := by decide

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文
第六十三条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_81e5af9cff7a_63 := reached 20260101
theorem rule_81e5af9cff7a_63 (d : Nat) (h : check_81e5af9cff7a_63 d) (later : Nat) (le : d ≤ later) :
    check_81e5af9cff7a_63 later := reached_later h le
example : ¬ check_81e5af9cff7a_63 20251231 ∧ check_81e5af9cff7a_63 20260101 := by
  unfold check_81e5af9cff7a_63 reached
  decide

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文
第三十一条　从事考古发掘的单位结束考古发掘后，应当向省人民政府文物行政部门申请验收，在验收后十五个工作日内向县级以上人民政府文物行政部门提交考古发掘工作总结和出土、出水文物清单，并自考古发掘工作结束之日起三年内向省人民政府文物行政部门提交考古发掘报告。
工作日数余量 · 「十五个工作日内」
-/
def check_bf4fbe9dcf81_31 := remaining .workday 15
theorem rule_bf4fbe9dcf81_31 (used : Nat) :
    (∃ r : Int, check_bf4fbe9dcf81_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_bf4fbe9dcf81_31 .workday 14, check_bf4fbe9dcf81_31 .workday 15, check_bf4fbe9dcf81_31 .workday 16, check_bf4fbe9dcf81_31 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文
第六十七条　违反本条例规定，有下列行为之一的，由县级以上人民政府文物行政部门责令改正，给予警告或者通报批评，没收违法所得；违法所得五千元以上的，并处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足五千元的，可以并处五万元以下的罚款：
（一）文物收藏单位未按照规定记录馆藏文物调取、借用、调拨、交换、退出或者未对库存馆藏文物定期进行清点、核验的；
（二）国有文物收藏单位未按照规定程序将馆藏文物退出藏品序列的。
单位违反前款规定受到行政处罚，情节严重的，对单位直接负责的主管人员和其他直接责任人员处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_bf4fbe9dcf81_67 := inBand 500000 5000000
theorem rule_bf4fbe9dcf81_67 (fen : Nat) :
    check_bf4fbe9dcf81_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_bf4fbe9dcf81_67 499999, check_bf4fbe9dcf81_67 500000, check_bf4fbe9dcf81_67 5000000, check_bf4fbe9dcf81_67 5000001) =
    (false, true, true, false) := by decide

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文
第七十条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_bf4fbe9dcf81_70 := reached 20260301
theorem rule_bf4fbe9dcf81_70 (d : Nat) (h : check_bf4fbe9dcf81_70 d) (later : Nat) (le : d ≤ later) :
    check_bf4fbe9dcf81_70 later := reached_later h le
example : ¬ check_bf4fbe9dcf81_70 20260228 ∧ check_bf4fbe9dcf81_70 20260301 := by
  unfold check_bf4fbe9dcf81_70 reached
  decide

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文
第三十条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_1de61ddd5cf9_30 := reached 20191001
theorem rule_1de61ddd5cf9_30 (d : Nat) (h : check_1de61ddd5cf9_30 d) (later : Nat) (le : d ≤ later) :
    check_1de61ddd5cf9_30 later := reached_later h le
example : ¬ check_1de61ddd5cf9_30 20190930 ∧ check_1de61ddd5cf9_30 20191001 := by
  unfold check_1de61ddd5cf9_30 reached
  decide

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文
第六十五条　违反本条例，旅游经营者有下列情形之一的，由县级以上人民政府旅游主管部门或者有关部门责令改正，根据情节单处或者并处警告、没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，处一千元以上一万元以下的罚款：
（一）未标明其真实名称、经营范围、服务项目、价格或者收费标准的；
（二）向旅游者提供不符合国家规定的旅游产品和服务项目的；
（三）未依法提供真实、准确、完整的统计信息的。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_09bd5585ebde_65 := inBand 100000 1000000
theorem rule_09bd5585ebde_65 (fen : Nat) :
    check_09bd5585ebde_65 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_09bd5585ebde_65 99999, check_09bd5585ebde_65 100000, check_09bd5585ebde_65 1000000, check_09bd5585ebde_65 1000001) =
    (false, true, true, false) := by decide

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文
第六十六条　违反本条例，未被评定等级的景区、旅游饭店、旅行社等旅游经营者使用或者变相使用等级称谓从事经营活动的，由县级以上人民政府旅游主管部门责令改正，并处五千元以上五万元以下的罚款。
被评定等级的景区、旅游饭店、旅行社等旅游经营者，经检查不符合相应等级标准的，由县级以上人民政府旅游主管部门责令限期整改；经整改仍不符合标准的，降低或者取消其已经获得的质量等级。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_09bd5585ebde_66 := inBand 500000 5000000
theorem rule_09bd5585ebde_66 (fen : Nat) :
    check_09bd5585ebde_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_09bd5585ebde_66 499999, check_09bd5585ebde_66 500000, check_09bd5585ebde_66 5000000, check_09bd5585ebde_66 5000001) =
    (false, true, true, false) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文
第四十七条　违反本条例规定，擅自出租、出借无线电频率的，由无线电管理机构责令改正，没收违法所得；拒不改正的，并处违法所得一倍以上三倍以下的罚款；没有违法所得或者违法所得不足十万元的，处一万元以上十万元以下的罚款；造成严重后果的，吊销无线电频率使用许可证。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_64bbfdf49564_47 := inBand 1000000 10000000
theorem rule_64bbfdf49564_47 (fen : Nat) :
    check_64bbfdf49564_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_64bbfdf49564_47 999999, check_64bbfdf49564_47 1000000, check_64bbfdf49564_47 10000000, check_64bbfdf49564_47 10000001) =
    (false, true, true, false) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文
第四十八条　违反本条例规定，设置、使用业余无线电台擅自发送和接收其专用频率范围外的信号，或者利用业余无线电台从事营利性活动的，由无线电管理机构责令改正，没收违法所得，可以并处五千元以上三万元以下的罚款；造成严重后果的，吊销无线电台执照，并处三万元以上十万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_64bbfdf49564_48 := inBand 500000 3000000
theorem rule_64bbfdf49564_48 (fen : Nat) :
    check_64bbfdf49564_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_64bbfdf49564_48 499999, check_64bbfdf49564_48 500000, check_64bbfdf49564_48 3000000, check_64bbfdf49564_48 3000001) =
    (false, true, true, false) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文
第四十九条　违反本条例规定，为他人擅自设置、使用无线电台（站）提供场所、设备的，由无线电管理机构责令改正；拒不改正的，没收违法所得，可以并处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_64bbfdf49564_49 := inBand 500000 3000000
theorem rule_64bbfdf49564_49 (fen : Nat) :
    check_64bbfdf49564_49 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_64bbfdf49564_49 499999, check_64bbfdf49564_49 500000, check_64bbfdf49564_49 3000000, check_64bbfdf49564_49 3000001) =
    (false, true, true, false) := by decide

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文
第五十一条　违反本条例规定，对蓝牙设备、模型无线电遥控设备、无线局域网设备等微功率短距离无线电发射设备加装发射天线或者射频功率放大器的，由无线电管理机构责令改正；拒不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_64bbfdf49564_51 := inBand 100000 1000000
theorem rule_64bbfdf49564_51 (fen : Nat) :
    check_64bbfdf49564_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_64bbfdf49564_51 99999, check_64bbfdf49564_51 100000, check_64bbfdf49564_51 1000000, check_64bbfdf49564_51 1000001) =
    (false, true, true, false) := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文
第七十六条　违反本条例规定，未经未成年人的父母或者其他监护人同意，向未成年人提供医疗美容服务的，由卫生健康部门责令改正，给予警告，并处一万元以上三万元以下罚款；拒不改正或者造成严重后果的，处三万元以上三十万元以下罚款，对有关医务人员可以责令暂停一个月以上六个月以下执业活动；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_bb709dcc5de3_76 := inBand 1000000 3000000
theorem rule_bb709dcc5de3_76 (fen : Nat) :
    check_bb709dcc5de3_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_bb709dcc5de3_76 999999, check_bb709dcc5de3_76 1000000, check_bb709dcc5de3_76 3000000, check_bb709dcc5de3_76 3000001) =
    (false, true, true, false) := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文
第七十八条　违反本条例规定，向未成年人提供、销售一氧化二氮等危害未成年人人身安全和身心健康的危险化学品的，由应急管理、文化和旅游、市场监督管理、公安等部门按照职责分工责令改正，给予警告，并处一万元以上三万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿，并处三万元以上三十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_bb709dcc5de3_78 := inBand 1000000 3000000
theorem rule_bb709dcc5de3_78 (fen : Nat) :
    check_bb709dcc5de3_78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_bb709dcc5de3_78 999999, check_bb709dcc5de3_78 1000000, check_bb709dcc5de3_78 3000000, check_bb709dcc5de3_78 3000001) =
    (false, true, true, false) := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文
第八十一条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_bb709dcc5de3_81 := reached 20231001
theorem rule_bb709dcc5de3_81 (d : Nat) (h : check_bb709dcc5de3_81 d) (later : Nat) (le : d ≤ later) :
    check_bb709dcc5de3_81 later := reached_later h le
example : ¬ check_bb709dcc5de3_81 20230930 ∧ check_bb709dcc5de3_81 20231001 := by
  unfold check_bb709dcc5de3_81 reached
  decide

/- 《山东省机动车非法改装治理和噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecc566340c8
原文
第六条　县级以上人民政府生态环境主管部门会同公安机关根据噪声污染防治的需要，可以划定禁止机动车行驶和使用喇叭等声响装置的路段和时间，向社会公告，并由公安机关交通管理部门依法设置相关标志、标线。机动车驾驶人应当按照规定使用喇叭等声响装置。
禁止驾驶拆除或者损坏消声器、加装排气管等擅自改装的机动车轰鸣、疾驶。
驾驶拆除或者损坏消声器、加装排气管等擅自改装的机动车轰鸣、疾驶，机动车运行时未按照规定使用声响装置，或者违反禁止机动车行驶和使用声响装置的路段和时间规定的，由公安机关交通管理部门给予警告，处二百元以上二千元以下的罚款、暂扣机动车驾驶证等处罚。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_41acd6323a87_6 := inBand 20000 200000
theorem rule_41acd6323a87_6 (fen : Nat) :
    check_41acd6323a87_6 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_41acd6323a87_6 19999, check_41acd6323a87_6 20000, check_41acd6323a87_6 200000, check_41acd6323a87_6 200001) =
    (false, true, true, false) := by decide

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文
第十五条　举办重大经济、政治、科学、文化、教育、体育、民族、宗教等活动的，主办单位应当事前通知同级档案行政管理部门。主办或者承办单位应当收集和保护活动中形成的档案。新闻媒体应当妥善保管活动中通过摄影、录像、录音等方式形成的档案。主办或者承办单位和新闻媒体应当在活动结束之日起六十日内，到同级档案行政管理部门办理档案登记备案；不具备保管档案条件的，应当在活动结束之日起九十日内向同级综合档案管移交档案。
日数余量 · 「六十日内」
-/
def check_053f8eff7652_15 := remaining .day 60
theorem rule_053f8eff7652_15 (used : Nat) :
    (∃ r : Int, check_053f8eff7652_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_053f8eff7652_15 .day 59, check_053f8eff7652_15 .day 60, check_053f8eff7652_15 .day 61, check_053f8eff7652_15 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文
第二十六条　需要出境的档案，按照规定须经省档案行政管理部门批准的，有关单位或者个人应当在出境日三十日前向省档案行政管理部门提出申请，省档案行政管理部门应当在收到申请之日起七日内决定是否批准。不予批准的，应当向申请人说明理由。
日数余量 · 「七日内」
-/
def check_053f8eff7652_26 := remaining .day 7
theorem rule_053f8eff7652_26 (used : Nat) :
    (∃ r : Int, check_053f8eff7652_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_053f8eff7652_26 .day 6, check_053f8eff7652_26 .day 7, check_053f8eff7652_26 .day 8, check_053f8eff7652_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文
第六十六条　违反本条例规定，各级人民政府和有关部门、残疾人联合会有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定标准规划设置专业化残疾人康复机构的；
（二）未按照规定实施残疾儿童和孤独症儿童康复救助的；
（三）未按照规定对残疾人康复机构履行监督管理职责的。
任一情形 · 「违反本条例规定，各级人民政府和有关部门、残疾人联合会有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_3fb46c567450_66 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3fb46c567450_66 (x1 x2 x3 : Bool) :
    check_3fb46c567450_66 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3fb46c567450_66, and_assoc]
example : (check_3fb46c567450_66 false false false, check_3fb46c567450_66 false false true, check_3fb46c567450_66 true false false) =
    (false, true, true) := by decide

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文
第六十七条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_3fb46c567450_67 := reached 20230101
theorem rule_3fb46c567450_67 (d : Nat) (h : check_3fb46c567450_67 d) (later : Nat) (le : d ≤ later) :
    check_3fb46c567450_67 later := reached_later h le
example : ¬ check_3fb46c567450_67 20221231 ∧ check_3fb46c567450_67 20230101 := by
  unfold check_3fb46c567450_67 reached
  decide

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文
第四十三条　违反本条例规定，有下列情形之一的，由县级以上人民政府有关部门责令改正，并依法予以处理：
（一）使用对少数民族带有歧视或者侮辱性质的称谓、地名的；
（二）在出版物、电影、电视、网络、音像制品、演出以及其他活动中歧视或者侮辱少数民族的；
（三）在广告、商标、产品外观设计、展销展示、各种标记标识以及各种习俗、礼仪、娱乐、庆典等活动中，出现歧视或者侮辱少数民族的情形的；
（四）机场、车站、港口、商场、宾馆、饭店、旅游景区等公共场所，以地域、民族成份、民族习俗为由拒绝接待少数民族公民的；
（五）其他歧视或者侮辱少数民族的情形。
任一情形 · 「违反本条例规定，有下列情形之一的，由县级以上人民政府有关部门责令改正，并依法予以处理：」
-/
def check_a9a5c0a9a0a5_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a9a5c0a9a0a5_43 (x1 x2 x3 x4 x5 : Bool) :
    check_a9a5c0a9a0a5_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a9a5c0a9a0a5_43, and_assoc]
example : (check_a9a5c0a9a0a5_43 false false false false false, check_a9a5c0a9a0a5_43 false false false false true, check_a9a5c0a9a0a5_43 true false false false false) =
    (false, true, true) := by decide

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文
第四十五条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_a9a5c0a9a0a5_45 := reached 20201001
theorem rule_a9a5c0a9a0a5_45 (d : Nat) (h : check_a9a5c0a9a0a5_45 d) (later : Nat) (le : d ≤ later) :
    check_a9a5c0a9a0a5_45 later := reached_later h le
example : ¬ check_a9a5c0a9a0a5_45 20200930 ∧ check_a9a5c0a9a0a5_45 20201001 := by
  unfold check_a9a5c0a9a0a5_45 reached
  decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文
第五十一条　违反本条例规定，建设单位、设计企业、施工企业在建筑活动中使用列入禁止使用目录的技术与产品的，由住房城乡建设主管部门责令改正，处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_0962f592862f_51 := inBand 10000000 20000000
theorem rule_0962f592862f_51 (fen : Nat) :
    check_0962f592862f_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_0962f592862f_51 9999999, check_0962f592862f_51 10000000, check_0962f592862f_51 20000000, check_0962f592862f_51 20000001) =
    (false, true, true, false) := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文
第五十二条　违反本条例规定，建设单位未在施工现场公示建筑节能信息的，由住房城乡建设主管部门责令改正；逾期不改正的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_0962f592862f_52 := inBand 3000000 5000000
theorem rule_0962f592862f_52 (fen : Nat) :
    check_0962f592862f_52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_0962f592862f_52 2999999, check_0962f592862f_52 3000000, check_0962f592862f_52 5000000, check_0962f592862f_52 5000001) =
    (false, true, true, false) := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文
第五十三条　违反本条例规定，建设单位未按照规定组织建筑节能专项验收的，由住房城乡建设主管部门责令改正，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_0962f592862f_53 := inBand 3000000 5000000
theorem rule_0962f592862f_53 (fen : Nat) :
    check_0962f592862f_53 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_0962f592862f_53 2999999, check_0962f592862f_53 3000000, check_0962f592862f_53 5000000, check_0962f592862f_53 5000001) =
    (false, true, true, false) := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文
第五十四条　违反本条例规定，建设单位未按照规定安装用能分项计量装置、节能监测系统、用热分户计量装置或者配置太阳能热水系统的，由住房城乡建设主管部门责令改正，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_0962f592862f_54 := inBand 10000000 30000000
theorem rule_0962f592862f_54 (fen : Nat) :
    check_0962f592862f_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_0962f592862f_54 9999999, check_0962f592862f_54 10000000, check_0962f592862f_54 30000000, check_0962f592862f_54 30000001) =
    (false, true, true, false) := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文
第五十五条　违反本条例规定，建筑所有权人、使用权人擅自改动或者损坏建筑围护结构和用能系统的，由住房城乡建设主管部门责令改正；逾期不改正的，对单位处三万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_0962f592862f_55 := inBand 3000000 5000000
theorem rule_0962f592862f_55 (fen : Nat) :
    check_0962f592862f_55 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_0962f592862f_55 2999999, check_0962f592862f_55 3000000, check_0962f592862f_55 5000000, check_0962f592862f_55 5000001) =
    (false, true, true, false) := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文
第五十六条　违反本条例规定，建筑所有权人、使用权人有下列行为之一的，由住房城乡建设主管部门责令改正；逾期不改正的，处一万元以上五万元以下罚款：
（一）国家机关办公建筑和大型公共建筑所有权人、使用权人未按照规定报送能耗情况或者上传分项能耗数据的；
（二）高能耗的国家机关办公建筑和大型公共建筑所有权人、使用权人未按照规定进行节能改造的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_0962f592862f_56 := inBand 1000000 5000000
theorem rule_0962f592862f_56 (fen : Nat) :
    check_0962f592862f_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_0962f592862f_56 999999, check_0962f592862f_56 1000000, check_0962f592862f_56 5000000, check_0962f592862f_56 5000001) =
    (false, true, true, false) := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文
第五十七条　违反本条例规定，将未经认定的技术与产品作为建筑节能技术与产品宣传推广的，由住房城乡建设主管部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0962f592862f_57 := inBand 5000000 10000000
theorem rule_0962f592862f_57 (fen : Nat) :
    check_0962f592862f_57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0962f592862f_57 4999999, check_0962f592862f_57 5000000, check_0962f592862f_57 10000000, check_0962f592862f_57 10000001) =
    (false, true, true, false) := by decide

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文
第四十二条　县级以上人民政府及其有关部门应当加大对民营经济组织科技创新的政策引导，民营经济组织有下列情形之一的，按照有关规定给予激励：
（一）获批建设国家级和省级创新平台的；
（二）自主创新进行技术研究和开发，或者与各类高等学校和科研院所联合进行技术研究和开发，取得重大科技成果或者促进重大科技成果转化的；
（三）参与国家重大科技项目攻关和重点领域产业关键共性技术研发的；
（四）主导制定或者修订高水平国际标准、国家标准和省级地方标准的。
任一情形 · 「县级以上人民政府及其有关部门应当加大对民营经济组织科技创新的政策引导，民营经济组织有下列情形之一的，按照有关规定给予激励：」
-/
def check_84990a8038d7_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_84990a8038d7_42 (x1 x2 x3 x4 : Bool) :
    check_84990a8038d7_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_84990a8038d7_42, and_assoc]
example : (check_84990a8038d7_42 false false false false, check_84990a8038d7_42 false false false true, check_84990a8038d7_42 true false false false) =
    (false, true, true) := by decide

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文
第二十九条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_a4432ed75afa_29 := reached 20261001
theorem rule_a4432ed75afa_29 (d : Nat) (h : check_a4432ed75afa_29 d) (later : Nat) (le : d ≤ later) :
    check_a4432ed75afa_29 later := reached_later h le
example : ¬ check_a4432ed75afa_29 20260930 ∧ check_a4432ed75afa_29 20261001 := by
  unfold check_a4432ed75afa_29 reached
  decide

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文
第十六条　禁止在气象探测环境保护范围内实施下列行为：
（一）修建高度不符合要求的建筑物、构筑物以及距离不符合要求的公路、铁路、水塘等；
（二）设置影响气象探测设施工作效能和使用功能的高频电磁辐射装置以及垃圾场、排污口等干扰源；
（三）种植生长高度不符合要求的作物、树木；
（四）其他危害气象探测环境的行为。
禁止行为 · 「禁止在气象探测环境保护范围内实施下列行为：」
-/
def check_ccd185ade6df_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ccd185ade6df_16 (x1 x2 x3 x4 : Bool) :
    check_ccd185ade6df_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ccd185ade6df_16, and_assoc]
example : (check_ccd185ade6df_16 false false false false, check_ccd185ade6df_16 false false false true, check_ccd185ade6df_16 true false false false) =
    (false, true, true) := by decide

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文
第二十四条　违反本条例规定，危害气象设施的，由气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期拒不恢复原状或者采取其他补救措施的，由气象主管机构依法申请人民法院强制执行，并对违法单位处一万元以上五万元以下罚款，对违法个人处一百元以上一千元以下罚款；造成损害的，依法承担赔偿责任；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ccd185ade6df_24 := inBand 1000000 5000000
theorem rule_ccd185ade6df_24 (fen : Nat) :
    check_ccd185ade6df_24 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ccd185ade6df_24 999999, check_ccd185ade6df_24 1000000, check_ccd185ade6df_24 5000000, check_ccd185ade6df_24 5000001) =
    (false, true, true, false) := by decide

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文
第二十五条　违反本条例规定，危害气象探测环境的，由气象主管机构责令停止违法行为，限期拆除或者恢复原状；情节严重的，对违法单位处二万元以上五万元以下罚款，对违法个人处二百元以上五千元以下罚款；逾期拒不拆除或者恢复原状的，由气象主管机构依法申请人民法院强制执行；造成损害的，依法承担赔偿责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_ccd185ade6df_25 := inBand 2000000 5000000
theorem rule_ccd185ade6df_25 (fen : Nat) :
    check_ccd185ade6df_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_ccd185ade6df_25 1999999, check_ccd185ade6df_25 2000000, check_ccd185ade6df_25 5000000, check_ccd185ade6df_25 5000001) =
    (false, true, true, false) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文
第四十二条　向城镇污水集中处理设施排放工业废水的，应当达到国家和省规定的标准。有下列情形之一的，应当按照要求进行预处理，达到集中处理设施处理工艺要求后，方可排放：
（一）医疗卫生机构产生的含病原体的污水和含放射性物质的废水；
（二）含难以生物降解的有机污染物的废水；
（三）含高盐、高氟的工业废水；
（四）含重金属和不易生物降解有毒污染物的废水；
（五）超过或者不能稳定达到规定标准需要预处理的其他污水、废水。
任一情形 · 「有下列情形之一的，应当按照要求进行预处理，达到集中处理设施处理工艺要求后，方可排放：」
-/
def check_8979e7549857_42 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8979e7549857_42 (x1 x2 x3 x4 x5 : Bool) :
    check_8979e7549857_42 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8979e7549857_42, and_assoc]
example : (check_8979e7549857_42 false false false false false, check_8979e7549857_42 false false false false true, check_8979e7549857_42 true false false false false) =
    (false, true, true) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文
第六十二条　在饮用水水源准保护区内，禁止从事下列行为：
（一）新建、扩建对水体污染严重的建设项目或者改建增加排污量的建设项目；
（二）使用剧毒、高毒、高残留农药；
（三）使用炸药捕杀鱼类；
（四）破坏湿地、毁林开荒、损坏植被和非更新性砍伐水源涵养林、护岸林等破坏水环境生态平衡的行为；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，禁止从事下列行为：」
-/
def check_8979e7549857_62 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8979e7549857_62 (x1 x2 x3 x4 x5 : Bool) :
    check_8979e7549857_62 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8979e7549857_62, and_assoc]
example : (check_8979e7549857_62 false false false false false, check_8979e7549857_62 false false false false true, check_8979e7549857_62 true false false false false) =
    (false, true, true) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文
第七十五条　违反本条例规定，有下列情形之一的，由生态环境主管部门、城市管理部门或者其他负有监督管理职责的部门责令停止违法行为，对单位处二万元以上十万元以下的罚款，对个人处一千元以上一万元以下的罚款：
（一）向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物的；
（二）餐饮、洗浴、洗涤、洗车经营者直接向雨水排放系统、河道等外环境排放污水的；
（三）餐饮业经营者未设置隔油设施或者其他油污废水处理设施的。
任一情形 · 「违反本条例规定，有下列情形之一的，由生态环境主管部门、城市管理部门或者其他负有监督管理职责的部门责令停止违法行为，对单位处二万元以上十万元以下的罚款，对个人处一千元以上一万元以下的罚款：」
-/
def check_8979e7549857_75 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8979e7549857_75 (x1 x2 x3 : Bool) :
    check_8979e7549857_75 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8979e7549857_75, and_assoc]
example : (check_8979e7549857_75 false false false, check_8979e7549857_75 false false true, check_8979e7549857_75 true false false) =
    (false, true, true) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文
第七十六条　违反本条例规定，在农业种植中直接利用工业废水、医疗废水、未达到农田灌溉水质标准的城镇污水灌溉的，由县级以上人民政府农业农村主管部门责令停止违法行为，对单位处一万元以上五万元以下的罚款，对个人处一千元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8979e7549857_76 := inBand 1000000 5000000
theorem rule_8979e7549857_76 (fen : Nat) :
    check_8979e7549857_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8979e7549857_76 999999, check_8979e7549857_76 1000000, check_8979e7549857_76 5000000, check_8979e7549857_76 5000001) =
    (false, true, true, false) := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文
第七十七条　违反本条例规定，有下列情形之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源保护区内建设工业固体废物集中贮存、处置设施、场所或者生活垃圾填埋场的；
（二）在饮用水水源保护区设置装卸垃圾、粪便、油类及有毒有害物品的码头的；
（三）在饮用水水源一级保护区建设畜禽养殖场的；
（四）在饮用水水源一级保护区设置与供水需要无关的码头的。
在饮用水水源一级保护区内从事前款第三项规定以外的畜禽养殖活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_8979e7549857_77 := inBand 10000000 50000000
theorem rule_8979e7549857_77 (fen : Nat) :
    check_8979e7549857_77 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_8979e7549857_77 9999999, check_8979e7549857_77 10000000, check_8979e7549857_77 50000000, check_8979e7549857_77 50000001) =
    (false, true, true, false) := by decide

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文
第四十六条　违反本条例规定，未经批准擅自在河道、湖泊、水库、人工水道、蓄滞洪区等管理范围内采砂、取土、淘金或者未按照批准的范围和方式作业的，由设区的市、县（市、区）人民政府有关主管部门责令其纠正违法行为、采取补救措施，没收违法所得，并处违法所得三倍以上五倍以下的罚款；没有违法所得的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_c2914e3a6f34_46 := inBand 100000 1000000
theorem rule_c2914e3a6f34_46 (fen : Nat) :
    check_c2914e3a6f34_46 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_c2914e3a6f34_46 99999, check_c2914e3a6f34_46 100000, check_c2914e3a6f34_46 1000000, check_c2914e3a6f34_46 1000001) =
    (false, true, true, false) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文
第三十八条　船员应当遵守水上交通法律、法规，不得有下列行为：
（一）驾驶不具备载客条件的船舶载运旅客；
（二）超限、超载、超速驾驶船舶；
（三）在恶劣天气或者其他达不到适航要求的条件下航行、作业；
（四）饮酒、服用国家管制的精神药品或者麻醉药品后驾驶船舶；
（五）其他危害船舶航行安全的行为。
禁止行为 · 「船员应当遵守水上交通法律、法规，不得有下列行为：」
-/
def check_be691cf34257_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_be691cf34257_38 (x1 x2 x3 x4 x5 : Bool) :
    check_be691cf34257_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_be691cf34257_38, and_assoc]
example : (check_be691cf34257_38 false false false false false, check_be691cf34257_38 false false false false true, check_be691cf34257_38 true false false false false) =
    (false, true, true) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文
第五十一条　违反本条例规定，船舶进出闸擅自滞留、抢位或者超越其他船舶的，由交通运输主管部门给予警告，并处二百元以上五百元以下的罚款；造成航道堵塞或者有其他严重情节的，处五百元以上二千元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_be691cf34257_51 := inBand 20000 50000
theorem rule_be691cf34257_51 (fen : Nat) :
    check_be691cf34257_51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_be691cf34257_51 19999, check_be691cf34257_51 20000, check_be691cf34257_51 50000, check_be691cf34257_51 50001) =
    (false, true, true, false) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文
第五十二条　违反本条例规定，船舶违反限航、禁航规定强行通过的，由海事管理机构责令改正，处五千元以上五万元以下的罚款；情节严重的，禁止船舶进出港口或者责令停航，并可以对责任船员给予暂扣适任证书或者其他适任证件三个月至六个月的处罚。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_be691cf34257_52 := inBand 500000 5000000
theorem rule_be691cf34257_52 (fen : Nat) :
    check_be691cf34257_52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_be691cf34257_52 499999, check_be691cf34257_52 500000, check_be691cf34257_52 5000000, check_be691cf34257_52 5000001) =
    (false, true, true, false) := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文
第五十四条　违反本条例规定，未经许可在通航水域内使用载客十二人以下的船舶从事经营性运输，或者使用浮桥从事经营性运输的，由交通运输主管部门责令停止经营，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得不足三万元的，处三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_be691cf34257_54 := inBand 3000000 5000000
theorem rule_be691cf34257_54 (fen : Nat) :
    check_be691cf34257_54 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_be691cf34257_54 2999999, check_be691cf34257_54 3000000, check_be691cf34257_54 5000000, check_be691cf34257_54 5000001) =
    (false, true, true, false) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文
第十六条　货物装载、配载源头单位不得有下列行为：
（一）为无号牌或者无合法有效证件的货物运输车辆装载、配载货物；
（二）超过标准装载、配载货物；
（三）允许违法超限超载货物运输车辆驶离。
禁止行为 · 「货物装载、配载源头单位不得有下列行为：」
-/
def check_766ff4c17d8e_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_766ff4c17d8e_16 (x1 x2 x3 : Bool) :
    check_766ff4c17d8e_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_766ff4c17d8e_16, and_assoc]
example : (check_766ff4c17d8e_16 false false false, check_766ff4c17d8e_16 false false true, check_766ff4c17d8e_16 true false false) =
    (false, true, true) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文
第二十五条　货物运输车辆行经超限检测技术监控区域时，应当按照交通标志、标线行驶，不得有下列行为：
（一）超低速行驶、急刹车、多车辆并排或者首尾紧随；
（二）偏离称重装置边轮通过；
（三）不按照规定车道行驶；
（四）遮挡、污损机动车号牌，或者使用伪造、变造的机动车号牌；
（五）违法驶入禁行区域；
（六）逃避、干扰检测的其他行为。
禁止行为 · 「货物运输车辆行经超限检测技术监控区域时，应当按照交通标志、标线行驶，不得有下列行为：」
-/
def check_766ff4c17d8e_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_766ff4c17d8e_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_766ff4c17d8e_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_766ff4c17d8e_25, and_assoc]
example : (check_766ff4c17d8e_25 false false false false false false, check_766ff4c17d8e_25 false false false false false true, check_766ff4c17d8e_25 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文
第三十八条　违反本条例规定，货物装载、配载源头单位有下列行为之一的，由县级以上人民政府负有货物装载、配载源头单位安全生产监督管理职责的部门责令改正，处一千元以上五千元以下的罚款：
（一）未明确本单位有关从业人员职责，或者未建立并落实责任追究制度的；
（二）未建立货物装载、配载制度，或者未公示法定装载、配载标准的；
（三）未安装符合标准的称重设备和监控设备的；
（四）对驶离装载、配载地点的货物运输车辆未如实计重、检测，或者未如实出具装载、配载证明的；
（五）未建立货物装载、配载台账，或者未按照规定对货物运输车辆的证件、驾驶人和货物名称、重量、尺寸等货物装载、配载信息如实登记、保存的。
任一情形 · 「违反本条例规定，货物装载、配载源头单位有下列行为之一的，由县级以上人民政府负有货物装载、配载源头单位安全生产监督管理职责的部门责令改正，处一千元以上五千元以下的罚款：」
-/
def check_766ff4c17d8e_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_766ff4c17d8e_38 (x1 x2 x3 x4 x5 : Bool) :
    check_766ff4c17d8e_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_766ff4c17d8e_38, and_assoc]
example : (check_766ff4c17d8e_38 false false false false false, check_766ff4c17d8e_38 false false false false true, check_766ff4c17d8e_38 true false false false false) =
    (false, true, true) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文
第三十九条　违反本条例规定，货物装载、配载源头单位有下列行为之一的，由县级以上人民政府负有货物装载、配载源头单位安全生产监督管理职责的部门责令改正，处三千元以上三万元以下的罚款：
（一）为无号牌、无合法有效证件的车辆装载、配载货物的；
（二）超过标准装载、配载货物的；
（三）允许违法超限超载货物运输车辆驶离的。
道路货物运输站（场）经营者有前款第三项规定行为的，依照《中华人民共和国道路运输条例》的有关规定予以处理。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_766ff4c17d8e_39 := inBand 300000 3000000
theorem rule_766ff4c17d8e_39 (fen : Nat) :
    check_766ff4c17d8e_39 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_766ff4c17d8e_39 299999, check_766ff4c17d8e_39 300000, check_766ff4c17d8e_39 3000000, check_766ff4c17d8e_39 3000001) =
    (false, true, true, false) := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文
第四十四条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_766ff4c17d8e_44 := reached 20230101
theorem rule_766ff4c17d8e_44 (d : Nat) (h : check_766ff4c17d8e_44 d) (later : Nat) (le : d ≤ later) :
    check_766ff4c17d8e_44 later := reached_later h le
example : ¬ check_766ff4c17d8e_44 20221231 ∧ check_766ff4c17d8e_44 20230101 := by
  unfold check_766ff4c17d8e_44 reached
  decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文
第九条　出海船舶进行更新改造或者改变用途、买卖、转让、租借、报废、灭失的，应当在依法办理有关手续后十五日内向原发证的公安边防机关申请办理出海边防证件变更或者注销手续。
出海生产作业人员发生变更的，应当在出海作业前向公安边防机关申请办理出海边防证件变更手续。
日数余量 · 「十五日内」
-/
def check_a3551adf0959_9 := remaining .day 15
theorem rule_a3551adf0959_9 (used : Nat) :
    (∃ r : Int, check_a3551adf0959_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a3551adf0959_9 .day 14, check_a3551adf0959_9 .day 15, check_a3551adf0959_9 .day 16, check_a3551adf0959_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文
第十三条　船舶修造企业或者个人建造、改造、拆解出海船舶，应当在依法办理有关手续后五日内报所在地公安边防机关备案。
日数余量 · 「五日内」
-/
def check_a3551adf0959_13 := remaining .day 5
theorem rule_a3551adf0959_13 (used : Nat) :
    (∃ r : Int, check_a3551adf0959_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a3551adf0959_13 .day 4, check_a3551adf0959_13 .day 5, check_a3551adf0959_13 .day 6, check_a3551adf0959_13 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文
第十九条　出海船舶、人员不得有下列行为：
（一）携带毒品、非法宣传品等违禁物品；
（二）非法携带枪支弹药、管制器具以及爆炸、剧毒、放射性等管制物品；
（三）非法使用爆炸、毒害等危害公共安全的方式作业；
（四）损毁海底电缆、管道和海上航标、浮标等公共设施；
（五）非法进入或者组织他人非法进入他国海域；
（六）盗采海砂或者非法打捞海底文物、沉船沉物；
（七）非法拦截、强行靠登、冲撞或者偷开他人船舶；
（八）破坏、盗窃他人养殖设施和产品；
（九）强行收购、兜售、索要、交换渔获物或者其他物品；
（十）其他违法犯罪行为。
禁止行为 · 「出海船舶、人员不得有下列行为：」
-/
def check_a3551adf0959_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_a3551adf0959_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_a3551adf0959_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_a3551adf0959_19, and_assoc]
example : (check_a3551adf0959_19 false false false false false false false false false false, check_a3551adf0959_19 false false false false false false false false false true, check_a3551adf0959_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文
第二十一条　违反本条例，有下列情形之一的，由公安边防机关处以警告或者二百元以上一千元以下罚款：
（一）出海船舶、出海生产作业人员未按照规定携带出海边防证件的；
（二）出海生产作业人员发生变更未按照规定向公安边防机关申请办理变更手续的；
（三）出海船舶进出港口、码头或者其他停泊点，未按照规定向公安边防机关申请办理边防进出港查验手续的。
任一情形 · 「违反本条例，有下列情形之一的，由公安边防机关处以警告或者二百元以上一千元以下罚款：」
-/
def check_a3551adf0959_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a3551adf0959_21 (x1 x2 x3 : Bool) :
    check_a3551adf0959_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a3551adf0959_21, and_assoc]
example : (check_a3551adf0959_21 false false false, check_a3551adf0959_21 false false true, check_a3551adf0959_21 true false false) =
    (false, true, true) := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文
第二十二条　违反本条例，有下列情形之一的，由公安边防机关处以一千元以上五千元以下罚款：
（一）出海生产作业人员未按照规定申领出海边防证件的；
（二）出海船舶未按照规定编刷船名、船号或者船名、船号模糊不清出海的；
（三）出海船舶、人员因紧急避险或者不可抗力，进入国家禁止或者限制进入的海域、岛屿、临时性警戒区域以及搭靠外国籍或者香港、澳门特别行政区和台湾地区的船舶，未按照规定向公安边防机关报告的；
（四）船舶修造企业或者个人建造、改造、拆解出海船舶，未按照规定报所在地公安边防机关备案的。
任一情形 · 「违反本条例，有下列情形之一的，由公安边防机关处以一千元以上五千元以下罚款：」
-/
def check_a3551adf0959_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a3551adf0959_22 (x1 x2 x3 x4 : Bool) :
    check_a3551adf0959_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a3551adf0959_22, and_assoc]
example : (check_a3551adf0959_22 false false false false, check_a3551adf0959_22 false false false true, check_a3551adf0959_22 true false false false) =
    (false, true, true) := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文
第二十四条　违反本条例，出海船舶或者人员有下列情形之一的，由公安边防机关处以五千元以上三万元以下罚款，对直接责任人员可以并处吊销出海边防证件：
（一）擅自拆换、遮盖、涂改、伪造船名、船号出海的；
（二）未经批准进入临时性警戒区域经劝阻拒绝驶离的；
（三）擅自搭靠外国籍或者香港、澳门特别行政区以及台湾地区船舶的。
任一情形 · 「违反本条例，出海船舶或者人员有下列情形之一的，由公安边防机关处以五千元以上三万元以下罚款，对直接责任人员可以并处吊销出海边防证件：」
-/
def check_a3551adf0959_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a3551adf0959_24 (x1 x2 x3 : Bool) :
    check_a3551adf0959_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a3551adf0959_24, and_assoc]
example : (check_a3551adf0959_24 false false false, check_a3551adf0959_24 false false true, check_a3551adf0959_24 true false false) =
    (false, true, true) := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文
第二十五条　违反本条例，出海船舶或者人员有下列情形之一的，由公安边防机关处以一万元以上五万元以下罚款，有违法所得的，没收违法所得，对直接责任人员可以并处吊销出海边防证件：
（一）非法扣押他人的；
（二）非法扣押他人船舶或者其他财物的；
（三）非法使用爆炸、毒害等危害公共安全方式作业的。
任一情形 · 「违反本条例，出海船舶或者人员有下列情形之一的，由公安边防机关处以一万元以上五万元以下罚款，有违法所得的，没收违法所得，对直接责任人员可以并处吊销出海边防证件：」
-/
def check_a3551adf0959_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a3551adf0959_25 (x1 x2 x3 : Bool) :
    check_a3551adf0959_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a3551adf0959_25, and_assoc]
example : (check_a3551adf0959_25 false false false, check_a3551adf0959_25 false false true, check_a3551adf0959_25 true false false) =
    (false, true, true) := by decide

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文
第二十六条　违反本条例，非法进入或者组织他人非法进入他国海域的，由公安边防机关处以一万元以上五万元以下罚款；有违法所得的，没收违法所得，并处违法所得三倍以下罚款，对直接责任人员并处吊销出海边防证件；情节严重的，可以并处没收船舶。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a3551adf0959_26 := inBand 1000000 5000000
theorem rule_a3551adf0959_26 (fen : Nat) :
    check_a3551adf0959_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a3551adf0959_26 999999, check_a3551adf0959_26 1000000, check_a3551adf0959_26 5000000, check_a3551adf0959_26 5000001) =
    (false, true, true, false) := by decide

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文
第十五条　法律援助机构受理申请后，应当按照法律援助的条件进行审查，并在五个工作日内作出是否给予法律援助的书面决定。法律援助机构作出不予提供法律援助决定的，应当说明理由。
工作日数余量 · 「五个工作日内」
-/
def check_5df19917c446_15 := remaining .workday 5
theorem rule_5df19917c446_15 (used : Nat) :
    (∃ r : Int, check_5df19917c446_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_5df19917c446_15 .workday 4, check_5df19917c446_15 .workday 5, check_5df19917c446_15 .workday 6, check_5df19917c446_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文
第三十五条　本条例自2017年12月1日起施行。
施行日 · 「本条例自2017年12月1日起施行。」
-/
def check_4a81bc7ce7e2_35 := reached 20171201
theorem rule_4a81bc7ce7e2_35 (d : Nat) (h : check_4a81bc7ce7e2_35 d) (later : Nat) (le : d ≤ later) :
    check_4a81bc7ce7e2_35 later := reached_later h le
example : ¬ check_4a81bc7ce7e2_35 20171130 ∧ check_4a81bc7ce7e2_35 20171201 := by
  unfold check_4a81bc7ce7e2_35 reached
  decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文
第五十二条　违反本条例规定，在国家水准原点、附点以及参考点周围五百米范围内，有下列行为之一的，由青岛市人民政府自然资源主管部门给予警告，责令限期改正，并可以处二万元以上二十万元以下的罚款：
（一）建设加油加气站、易燃易爆物品储存场所的；
（二）实施采掘、爆破的；
（三）其他危及水准原点地基稳固或者影响正常观测的行为。
任一情形 · 「违反本条例规定，在国家水准原点、附点以及参考点周围五百米范围内，有下列行为之一的，由青岛市人民政府自然资源主管部门给予警告，责令限期改正，并可以处二万元以上二十万元以下的罚款：」
-/
def check_c01ec17fe3ce_52 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c01ec17fe3ce_52 (x1 x2 x3 : Bool) :
    check_c01ec17fe3ce_52 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c01ec17fe3ce_52, and_assoc]
example : (check_c01ec17fe3ce_52 false false false, check_c01ec17fe3ce_52 false false true, check_c01ec17fe3ce_52 true false false) =
    (false, true, true) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文
第三十四条　有下列情形之一的，海上搜救中心可以决定终止海上搜寻救助行动：
（一）可能存在遇险人员的区域均已搜寻；
（二）遇险人员在当时的气温、水温、风浪等自然条件下得以生存的可能性已完全不存在；
（三）海上突发事件的危害已彻底消除或者已被控制，不再有复发或者扩展的可能；
（四）海上搜寻救助行动已获得成功。
任一情形 · 「有下列情形之一的，海上搜救中心可以决定终止海上搜寻救助行动：」
-/
def check_b778c354ebb3_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b778c354ebb3_34 (x1 x2 x3 x4 : Bool) :
    check_b778c354ebb3_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b778c354ebb3_34, and_assoc]
example : (check_b778c354ebb3_34 false false false false, check_b778c354ebb3_34 false false false true, check_b778c354ebb3_34 true false false false) =
    (false, true, true) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文
第五十四条　违反本条例规定，承担海上搜寻救助职责的单位有下列情形之一的，由海上搜救中心予以通报，并由有关主管机关依法予以处理：
（一）接到海上搜寻救助指令后，无正当理由不立即执行的；
（二）在海上搜寻救助行动中不服从海上搜救中心或者现场指挥的协调、指挥的；
（三）未经海上搜救中心同意，擅自退出搜寻救助行动的；
（四）未建立应急值班以及通信联络制度的。
任一情形 · 「违反本条例规定，承担海上搜寻救助职责的单位有下列情形之一的，由海上搜救中心予以通报，并由有关主管机关依法予以处理：」
-/
def check_b778c354ebb3_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b778c354ebb3_54 (x1 x2 x3 x4 : Bool) :
    check_b778c354ebb3_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b778c354ebb3_54, and_assoc]
example : (check_b778c354ebb3_54 false false false false, check_b778c354ebb3_54 false false false true, check_b778c354ebb3_54 true false false false) =
    (false, true, true) := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文
第五十七条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_b778c354ebb3_57 := reached 20200101
theorem rule_b778c354ebb3_57 (d : Nat) (h : check_b778c354ebb3_57 d) (later : Nat) (le : d ≤ later) :
    check_b778c354ebb3_57 later := reached_later h le
example : ¬ check_b778c354ebb3_57 20191231 ∧ check_b778c354ebb3_57 20200101 := by
  unfold check_b778c354ebb3_57 reached
  decide

/- 《山东省海上牧场条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fe5284d3401
原文
第二十五条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_76ff1c197754_25 := reached 20260501
theorem rule_76ff1c197754_25 (d : Nat) (h : check_76ff1c197754_25 d) (later : Nat) (le : d ≤ later) :
    check_76ff1c197754_25 later := reached_later h le
example : ¬ check_76ff1c197754_25 20260430 ∧ check_76ff1c197754_25 20260501 := by
  unfold check_76ff1c197754_25 reached
  decide

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文
第二十六条　海域使用权的取得、变更或者终止，应当按照国家规定进行登记。经登记的海域使用权，由海洋行政主管部门在登记之日起三十日内向社会公告。海域使用权登记资料可以公开查询。
经依法登记的海域使用权及他项权利受法律保护，任何单位和个人均不得侵犯。
日数余量 · 「三十日内」
-/
def check_26f07fd0c6c7_26 := remaining .day 30
theorem rule_26f07fd0c6c7_26 (used : Nat) :
    (∃ r : Int, check_26f07fd0c6c7_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_26f07fd0c6c7_26 .day 29, check_26f07fd0c6c7_26 .day 30, check_26f07fd0c6c7_26 .day 31, check_26f07fd0c6c7_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文
第二十九条　经营者采用网络、广播、电视、电话、邮购等方式销售商品，除法律、行政法规规定情形外，适用七日无理由退货制度，经营者不得故意拖延。自收到消费者退货要求之日起十五日内未办理退货手续的，视为故意拖延。
除法律、行政法规规定外的其他不适用无理由退货的商品，前款经营者应当进行明确标注，并在商品销售必经流程中设置显著的提示程序，供消费者进行确认。未经消费者在购买时确认的，经营者不得拒绝七日无理由退货。
消费者退货的商品应当完好。消费者为检查、试用商品而拆封但商品没有污损的，视为商品完好。
消费者退回商品应当同时退回该次消费获得的奖赠品或者奖赠品的等值价款，退回商品的运费由消费者承担。另有约定的，从其约定。
日数余量 · 「自收到消费者退货要求之日起十五日内」
-/
def check_4ff885f9e29d_29 := remaining .day 15
theorem rule_4ff885f9e29d_29 (used : Nat) :
    (∃ r : Int, check_4ff885f9e29d_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4ff885f9e29d_29 .day 14, check_4ff885f9e29d_29 .day 15, check_4ff885f9e29d_29 .day 16, check_4ff885f9e29d_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文
第三十九条　从事培训服务的经营者应当主动向受培训者出示培训资质的相关证件，如实告知培训目标、课程设置、师资状况、培训地址、学习时限、收费项目和标准、退费办法等情况，并与受培训者签订书面合同。
有下列行为之一的，从事培训服务的经营者应当退还有关费用，并承担赔偿责任：
（一）不具备法定资格而从事培训服务的；
（二）以虚假招生简章或者广告欺诈受培训者的；
（三）擅自提高收费标准或者增加收费项目的；
（四）擅自降低培训标准，安排不合格的教学人员从事培训活动，或者不提供相应的教学设备和设施的；
（五）以不正当理由使受培训者提前终止或者延迟学业的；
（六）法律、法规规定的其他侵害受培训者合法权益的行为。
任一情形 · 「有下列行为之一的，从事培训服务的经营者应当退还有关费用，并承担赔偿责任：」
-/
def check_4ff885f9e29d_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_4ff885f9e29d_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_4ff885f9e29d_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_4ff885f9e29d_39, and_assoc]
example : (check_4ff885f9e29d_39 false false false false false false, check_4ff885f9e29d_39 false false false false false true, check_4ff885f9e29d_39 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文
第六十九条　消费者协会对消费者权益保护问题进行查询，有关部门、行业组织和经营者应当自接到查询请求后十五日内作出明确答复。
日数余量 · 「十五日内」
-/
def check_4ff885f9e29d_69 := remaining .day 15
theorem rule_4ff885f9e29d_69 (used : Nat) :
    (∃ r : Int, check_4ff885f9e29d_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4ff885f9e29d_69 .day 14, check_4ff885f9e29d_69 .day 15, check_4ff885f9e29d_69 .day 16, check_4ff885f9e29d_69 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文
第七十四条　消费者协会或者其他消费者组织收到消费争议投诉后，应当在七个工作日内作出是否受理的决定，并告知消费者。
消费者协会或者其他消费者组织决定受理的，应当在六十日内完成调查、调解；投诉事项紧急的，应当立即进行调查、调解；不予受理或者受理后调解不成的，应当说明理由，并告知消费者可以选择的其他解决争议的途径。
工作日数余量 · 「七个工作日内」
-/
def check_4ff885f9e29d_74 := remaining .workday 7
theorem rule_4ff885f9e29d_74 (used : Nat) :
    (∃ r : Int, check_4ff885f9e29d_74 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_4ff885f9e29d_74 .workday 6, check_4ff885f9e29d_74 .workday 7, check_4ff885f9e29d_74 .workday 8, check_4ff885f9e29d_74 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文
第七十五条　消费者与经营者发生消费争议，可以向经营者所在地的人民政府有关部门投诉。
对消费者投诉实施首接负责制。有关部门收到投诉后，属于本部门处理的事项，能够当场处理的，应当当场作出处理决定；不能当场处理的，应当在七个工作日内作出受理的决定，并告知消费者。属于其他部门处理的事项，应当在七个工作日内移交有关部门，并告知消费者移交部门及其联系方式。有关部门决定受理的，应当依照法律、法规的规定及时进行处理。
消费争议双方同意调解的，应当组织调解，并在受理消费者投诉之日起六十日内完成调解，达成调解协议的，应当制作调解书；调解不成的，终止调解，并告知消费者可以选择的其他解决争议的途径。
日数余量 · 「六十日内」
-/
def check_4ff885f9e29d_75 := remaining .day 60
theorem rule_4ff885f9e29d_75 (used : Nat) :
    (∃ r : Int, check_4ff885f9e29d_75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_4ff885f9e29d_75 .day 59, check_4ff885f9e29d_75 .day 60, check_4ff885f9e29d_75 .day 61, check_4ff885f9e29d_75 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文
第七十九条　经营者有下列行为之一的，由工商行政管理部门或者其他有关部门责令改正，并按照下列规定予以处罚：
（一）违反本条例第十七条规定，未立即报告有关部门和告知消费者的，处一万元以上三万元以下罚款；
（二）违反本条例第十八条规定，未标明租赁期限、特许经营期限、经营地址、联系方式等事项的，处五千元以上一万元以下罚款；
（三）违反本条例第十九条规定，未核验销售者或者服务者的营业执照、许可证件等资料的，处一万元以上三万元以下罚款；
（四）违反本条例第二十五条规定，未设置告知程序提示消费者索要发票等购货凭证的，处五千元以下罚款；
（五）违反本条例第二十九条规定，销售不适用无理由退货商品时未设置显著的提示程序的，处五千元以下罚款；
（六）违反本条例第三十条规定，未按照规定退款的，处一万元以上三万元以下罚款；停业、歇业或者变更经营场所未按规定提前通知消费者的，处五千元以上一万元以下罚款；
（七）违反本条例第四十四条规定，未交付车辆合格证等资料的，处一万元以上三万元以下罚款；
（八）违反本条例第四十九条规定，将医疗被服与其他普通被服混洗的，处一万元以上三万元以下罚款；
（九）违反本条例第五十条规定，未按照规定设置安全警示标志、告知消费者安全注意事项、采取安全防护措施的，处一万元以上三万元以下罚款；造成严重后果的，责令停业整顿，处三万元以上十万元以下罚款；
（十）违反本条例第五十三条规定，设定最低收费，收取或者变相收取开瓶费、餐具消毒费等没有合法依据费用的，处五千元以下罚款；
（十一）违反本条例第五十四条规定，未按照规定对流量予以结转的，处三万元以上十万元以下罚款。
任一情形 · 「经营者有下列行为之一的，由工商行政管理部门或者其他有关部门责令改正，并按照下列规定予以处罚：」
-/
def check_4ff885f9e29d_79 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_4ff885f9e29d_79 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_4ff885f9e29d_79 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_4ff885f9e29d_79, and_assoc]
example : (check_4ff885f9e29d_79 false false false false false false false false false false false, check_4ff885f9e29d_79 false false false false false false false false false false true, check_4ff885f9e29d_79 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文
第七十一条　违反本条例规定，有下列情形之一的，由县级以上人民政府消防救援机构责令限期改正；逾期未改正的，处以二千元以上五千元以下的罚款：
（一）需要设置独立式火灾探测报警器的人员密集场所未按照规定设置的；
（二）设有消防控制室的单位值班人员未达到规定人数的。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_ca9dd422bfcd_71 := inBand 200000 500000
theorem rule_ca9dd422bfcd_71 (fen : Nat) :
    check_ca9dd422bfcd_71 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_ca9dd422bfcd_71 199999, check_ca9dd422bfcd_71 200000, check_ca9dd422bfcd_71 500000, check_ca9dd422bfcd_71 500001) =
    (false, true, true, false) := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文
第七十二条　违反本条例规定，在建筑物内的公共门厅、楼梯间、疏散通道、安全出口等公共区域停放或者充电的，由县级以上人民政府消防救援机构责令改正；拒不改正的，对单位处以五千元以上五万元以下的罚款，对个人处以警告或者一百元以上五百元以下的罚款。
违反本条例规定，在不符合消防安全规定的建筑物架空层、地下车库、地下室以及非集中充电的室内停放、充电，或者违反安全用电规定私拉电线和插座充电，或者携带电动自行车、蓄电池进入乘客电梯的，由县级以上人民政府消防救援机构责令改正；拒不改正的，对单位处以五百元以上一千元以下的罚款，对个人处以警告或者五十元以上二百元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_ca9dd422bfcd_72 := inBand 500000 5000000
theorem rule_ca9dd422bfcd_72 (fen : Nat) :
    check_ca9dd422bfcd_72 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ca9dd422bfcd_72 499999, check_ca9dd422bfcd_72 500000, check_ca9dd422bfcd_72 5000000, check_ca9dd422bfcd_72 5000001) =
    (false, true, true, false) := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文
第七十三条　违反本条例规定，人员密集场所未按照规定在生产、营业、使用期间进行电焊、气焊等明火作业的，由县级以上人民政府消防救援机构责令限期改正，处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_ca9dd422bfcd_73 := inBand 200000 1000000
theorem rule_ca9dd422bfcd_73 (fen : Nat) :
    check_ca9dd422bfcd_73 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ca9dd422bfcd_73 199999, check_ca9dd422bfcd_73 200000, check_ca9dd422bfcd_73 1000000, check_ca9dd422bfcd_73 1000001) =
    (false, true, true, false) := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文
第七十四条　违反本条例规定，拒报、虚报、瞒报火灾直接财产损失，影响火灾调查的，由县级以上人民政府消防救援机构对单位处以二千元以上一万元以下的罚款，对个人处以警告或者五百元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_ca9dd422bfcd_74 := inBand 200000 1000000
theorem rule_ca9dd422bfcd_74 (fen : Nat) :
    check_ca9dd422bfcd_74 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ca9dd422bfcd_74 199999, check_ca9dd422bfcd_74 200000, check_ca9dd422bfcd_74 1000000, check_ca9dd422bfcd_74 1000001) =
    (false, true, true, false) := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文
第七十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_ca9dd422bfcd_77 := reached 20260101
theorem rule_ca9dd422bfcd_77 (d : Nat) (h : check_ca9dd422bfcd_77 d) (later : Nat) (le : d ≤ later) :
    check_ca9dd422bfcd_77 later := reached_later h le
example : ¬ check_ca9dd422bfcd_77 20251231 ∧ check_ca9dd422bfcd_77 20260101 := by
  unfold check_ca9dd422bfcd_77 reached
  decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文
第八条　价格认定机构及其工作人员在涉案财物价格认定中不得有下列行为：
（一）出具虚假价格认定结论书；
（二）泄露国家秘密、工作秘密、商业秘密或者个人隐私；
（三）法律、法规禁止的其他行为。
禁止行为 · 「价格认定机构及其工作人员在涉案财物价格认定中不得有下列行为：」
-/
def check_34e1f9b0d3fe_8 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_34e1f9b0d3fe_8 (x1 x2 x3 : Bool) :
    check_34e1f9b0d3fe_8 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_34e1f9b0d3fe_8, and_assoc]
example : (check_34e1f9b0d3fe_8 false false false, check_34e1f9b0d3fe_8 false false true, check_34e1f9b0d3fe_8 true false false) =
    (false, true, true) := by decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文
第十九条　价格认定机构应当自受理之日起七个工作日内出具价格认定结论书；价格认定机构和价格认定提出机关另有约定的，从其约定。
价格认定机构应当将价格认定结论书及时送达价格认定提出机关。
工作日数余量 · 「自受理之日起七个工作日内」
-/
def check_34e1f9b0d3fe_19 := remaining .workday 7
theorem rule_34e1f9b0d3fe_19 (used : Nat) :
    (∃ r : Int, check_34e1f9b0d3fe_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_34e1f9b0d3fe_19 .workday 6, check_34e1f9b0d3fe_19 .workday 7, check_34e1f9b0d3fe_19 .workday 8, check_34e1f9b0d3fe_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文
第二十二条　价格认定提出机关对价格认定结论有异议的，可以自收到价格认定结论书之日起六十日内，向作出该价格认定结论的上一级价格认定机构提出复核申请，并提供相关理由和依据。
价格认定机构办理价格认定复核事项应当依法出具价格认定复核决定书。价格认定复核的具体程序和办法，按照国家有关规定执行。
日数余量 · 「自收到价格认定结论书之日起六十日内」
-/
def check_34e1f9b0d3fe_22 := remaining .day 60
theorem rule_34e1f9b0d3fe_22 (used : Nat) :
    (∃ r : Int, check_34e1f9b0d3fe_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_34e1f9b0d3fe_22 .day 59, check_34e1f9b0d3fe_22 .day 60, check_34e1f9b0d3fe_22 .day 61, check_34e1f9b0d3fe_22 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文
第十二条　燃气工程竣工后，建设单位应当依法组织竣工验收。未经验收或者验收不合格的，不得交付使用。
建设单位应当在燃气工程竣工验收合格之日起十五日内，按照国家有关规定向燃气管理部门备案。
日数余量 · 「十五日内」
-/
def check_ed4cfe40233d_12 := remaining .day 15
theorem rule_ed4cfe40233d_12 (used : Nat) :
    (∃ r : Int, check_ed4cfe40233d_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ed4cfe40233d_12 .day 14, check_ed4cfe40233d_12 .day 15, check_ed4cfe40233d_12 .day 16, check_ed4cfe40233d_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文
第二十五条　燃气经营企业不得有下列行为：
（一）拒绝向城乡燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（二）倒卖、抵押、出租、出借、转让、涂改燃气经营许可证；
（三）未履行必要告知义务擅自停止供气、调整供气量，或者未经审批擅自停业或者歇业；
（四）向未取得燃气经营许可证的单位或者个人提供用于经营的燃气；
（五）在不具备安全条件的场所储存燃气；
（六）要求燃气用户购买其指定的产品或者接受其提供的服务；
（七）擅自为非自有气瓶充装燃气；
（八）销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（九）冒用其他企业名称或者标识从事燃气经营、服务活动。
禁止行为 · 「燃气经营企业不得有下列行为：」
-/
def check_ed4cfe40233d_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_ed4cfe40233d_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_ed4cfe40233d_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_ed4cfe40233d_25, and_assoc]
example : (check_ed4cfe40233d_25 false false false false false false false false false, check_ed4cfe40233d_25 false false false false false false false false true, check_ed4cfe40233d_25 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文
第三十三条　建设工程开工前，建设单位或者施工单位应当向燃气经营企业或者城建档案管理机构查明地下燃气设施的相关情况，燃气经营企业或者城建档案管理机构应当在接到查询后三个工作日内给予书面答复。
建设工程施工可能影响燃气设施安全的，建设单位或者施工单位应当与燃气经营企业协商采取相应的安全保护措施，并在专业技术人员的监督下施工。
工作日数余量 · 「三个工作日内」
-/
def check_ed4cfe40233d_33 := remaining .workday 3
theorem rule_ed4cfe40233d_33 (used : Nat) :
    (∃ r : Int, check_ed4cfe40233d_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_ed4cfe40233d_33 .workday 2, check_ed4cfe40233d_33 .workday 3, check_ed4cfe40233d_33 .workday 4, check_ed4cfe40233d_33 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文
第四十三条　违反本条例规定，新建居民住宅建设单位未安装燃气泄漏报警切断装置的，由住房城乡建设主管部门责令改正，处十万元以上三十万元以下罚款。
违反本条例规定，餐饮等行业生产经营单位、单位食堂未安装燃气泄漏报警装置或者燃气泄漏报警切断装置的，由负有监督管理职责的部门责令限期改正，处五万元以下罚款；逾期未改正的，处五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款；情节严重的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_ed4cfe40233d_43 := inBand 10000000 30000000
theorem rule_ed4cfe40233d_43 (fen : Nat) :
    check_ed4cfe40233d_43 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_ed4cfe40233d_43 9999999, check_ed4cfe40233d_43 10000000, check_ed4cfe40233d_43 30000000, check_ed4cfe40233d_43 30000001) =
    (false, true, true, false) := by decide

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文
第二十三条　被授予爱国卫生荣誉称号的单位和个人有下列行为之一的，由授予荣誉称号的机关或者上一级机关取消荣誉称号：
（一）采用不正当手段骗取爱国卫生荣誉称号的；
（二）卫生质量下降已不符合爱国卫生荣誉称号标准的。
任一情形 · 「被授予爱国卫生荣誉称号的单位和个人有下列行为之一的，由授予荣誉称号的机关或者上一级机关取消荣誉称号：」
-/
def check_ed99be269c28_23 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ed99be269c28_23 (x1 x2 : Bool) :
    check_ed99be269c28_23 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ed99be269c28_23]
example : (check_ed99be269c28_23 false false, check_ed99be269c28_23 false true, check_ed99be269c28_23 true false) =
    (false, true, true) := by decide

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文
第二十四条　在爱国卫生活动中有下列行为之一的，由县级以上卫生行政部门给予警告：
（一）不参加爱国卫生活动月活动的；
（二）未建立健全必要的卫生制度或者制度不落实的；
（三）弄虚作假，搞形式主义的。
任一情形 · 「在爱国卫生活动中有下列行为之一的，由县级以上卫生行政部门给予警告：」
-/
def check_ed99be269c28_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ed99be269c28_24 (x1 x2 x3 : Bool) :
    check_ed99be269c28_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ed99be269c28_24, and_assoc]
example : (check_ed99be269c28_24 false false false, check_ed99be269c28_24 false false true, check_ed99be269c28_24 true false false) =
    (false, true, true) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第二十一条　符合首次业主大会会议召开条件的，街道办事处、乡镇人民政府应当在六十日内组建业主大会筹备组。
筹备组由七人以上单数组成，可以由建设单位、前期物业服务人、业主和街道办事处、乡镇人民政府、社区居民委员会等派员组成，其中业主所占比例不得低于筹备组总人数的二分之一。
筹备组应当自成立之日起十日内，将其成员名单和工作职责在物业服务区域内进行书面公告。
日数余量 · 「六十日内」
-/
def check_4a45af942e52_21 := remaining .day 60
theorem rule_4a45af942e52_21 (used : Nat) :
    (∃ r : Int, check_4a45af942e52_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_4a45af942e52_21 .day 59, check_4a45af942e52_21 .day 60, check_4a45af942e52_21 .day 61, check_4a45af942e52_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第二十二条　筹备组履行下列职责：
（一）确定首次业主大会会议召开的时间、地点和内容；
（二）草拟管理规约、业主大会议事规则、业主委员会工作规则；
（三）确认业主身份，确定业主在首次业主大会会议上的投票权数；
（四）提出首届业主委员会成员候选人条件、名单和选举办法；
（五）召开首次业主大会会议的其他准备工作。
对前款规定的内容，筹备组应当在首次业主大会会议召开十五日前，在物业服务区域内公告，并通过书面或者其他方式通知全体业主。业主对业主身份和投票权数等提出异议的，筹备组应当予以复核并告知异议人复核结果。
筹备组应当自成立之日起九十日内组织召开首次业主大会会议。
日数余量 · 「自成立之日起九十日内」
-/
def check_4a45af942e52_22 := remaining .day 90
theorem rule_4a45af942e52_22 (used : Nat) :
    (∃ r : Int, check_4a45af942e52_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_4a45af942e52_22 .day 89, check_4a45af942e52_22 .day 90, check_4a45af942e52_22 .day 91, check_4a45af942e52_22 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第三十条　业主委员会由业主大会会议选举产生，由五人以上单数组成。业主委员会成员应当由物业服务区域内的业主担任，每届任期不超过五年，可连选连任。
业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会成员中推选主任、副主任和执行成员，主任、副主任可以兼任执行成员。
执行成员负责业主委员会的日常事务工作，经推荐可以依照法定程序进入所在地社区居民委员会任职。
日数余量 · 「自选举产生之日起七日内」
-/
def check_4a45af942e52_30 := remaining .day 7
theorem rule_4a45af942e52_30 (used : Nat) :
    (∃ r : Int, check_4a45af942e52_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_4a45af942e52_30 .day 6, check_4a45af942e52_30 .day 7, check_4a45af942e52_30 .day 8, check_4a45af942e52_30 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第三十一条　业主委员会应当自选举产生之日起三十日内，持下列资料向物业主管部门和街道办事处、乡镇人民政府备案：
（一）业主大会会议决议；
（二）业主大会议事规则；
（三）管理规约；
（四）业主委员会成员名单和基本情况；
（五）法律、法规规定的其他资料。
物业主管部门应当自收到前款规定资料之日起十日内，对符合条件的发给业主委员会备案证明，并出具业主委员会刻制印章证明。业主委员会应当依法刻制、使用、管理印章和开立账户。
业主大会议事规则、管理规约、业主委员会成员发生变更的，业主委员会应当自变更之日起三十日内书面告知物业主管部门和街道办事处、乡镇人民政府。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_4a45af942e52_31 := remaining .day 30
theorem rule_4a45af942e52_31 (used : Nat) :
    (∃ r : Int, check_4a45af942e52_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_4a45af942e52_31 .day 29, check_4a45af942e52_31 .day 30, check_4a45af942e52_31 .day 31, check_4a45af942e52_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第三十二条　业主委员会应当按照业主大会的决定及议事规则召开会议。
业主委员会会议由主任或者执行成员负责召集，可以邀请社区居民委员会派人参加会议。
业主委员会会议应当有三分之二以上成员出席，作出决定时应当经全体成员过半数同意。
业主委员会应当自业主大会、业主委员会作出决定之日起三日内，将业主大会、业主委员会的决定以书面形式在物业服务区域内公告。
业主可以查阅业主委员会会议资料，并有权就涉及自身利益的事项向业主委员会提出询问，业主委员会应当予以答复。
日数余量 · 「自业主大会、业主委员会作出决定之日起三日内」
-/
def check_4a45af942e52_32 := remaining .day 3
theorem rule_4a45af942e52_32 (used : Nat) :
    (∃ r : Int, check_4a45af942e52_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_4a45af942e52_32 .day 2, check_4a45af942e52_32 .day 3, check_4a45af942e52_32 .day 4, check_4a45af942e52_32 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第三十四条　业主委员会成员有下列情形之一的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员资格：
（一）以书面方式向业主大会提出辞职请求的；
（二）拒不履行成员职责的；
（三）业主委员会过半数成员或者百分之二十以上业主提议撤销其成员资格的；
（四）违章搭建建筑物和构筑物等违反管理规约和侵害业主合法权益行为的；
（五）因其他原因不适合继续担任业主委员会成员的。
任一情形 · 「业主委员会成员有下列情形之一的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员资格：」
-/
def check_4a45af942e52_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4a45af942e52_34 (x1 x2 x3 x4 x5 : Bool) :
    check_4a45af942e52_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4a45af942e52_34, and_assoc]
example : (check_4a45af942e52_34 false false false false false, check_4a45af942e52_34 false false false false true, check_4a45af942e52_34 true false false false false) =
    (false, true, true) := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第五十七条　业主委员会经业主大会授权，与通过招投标或者协议方式选聘的物业服务人签订物业服务合同。
物业服务合同应当对物业服务内容、服务标准、收费标准、物业服务用房、专项维修资金的管理与使用、合同期限以及双方的权利义务、违约责任等内容进行约定。
物业服务合同应当对物业服务人在有关业主、物业使用人人身、财产安全防范方面的义务和责任作出约定。
物业服务人公开作出的有利于业主的服务承诺，为物业服务合同的组成部分。
物业服务合同签订后，业主有权进行查询。
物业服务人应当自签订物业服务合同之日起十日内，向物业主管部门备案。
日数余量 · 「自签订物业服务合同之日起十日内」
-/
def check_4a45af942e52_57 := remaining .day 10
theorem rule_4a45af942e52_57 (used : Nat) :
    (∃ r : Int, check_4a45af942e52_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_4a45af942e52_57 .day 9, check_4a45af942e52_57 .day 10, check_4a45af942e52_57 .day 11, check_4a45af942e52_57 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文
第五十八条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_8055cd1bac91_58 := reached 20260101
theorem rule_8055cd1bac91_58 (d : Nat) (h : check_8055cd1bac91_58 d) (later : Nat) (le : d ≤ later) :
    check_8055cd1bac91_58 later := reached_later h le
example : ¬ check_8055cd1bac91_58 20251231 ∧ check_8055cd1bac91_58 20260101 := by
  unfold check_8055cd1bac91_58 reached
  decide

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文
第四十三条　违反本条例规定，未在指定的地点分类投放生活垃圾的，由县级人民政府生活垃圾主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_199caf521fb5_43 := inBand 5000000 50000000
theorem rule_199caf521fb5_43 (fen : Nat) :
    check_199caf521fb5_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_199caf521fb5_43 4999999, check_199caf521fb5_43 5000000, check_199caf521fb5_43 50000000, check_199caf521fb5_43 50000001) =
    (false, true, true, false) := by decide

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文
第三十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_94236d90bf1d_33 := reached 20240101
theorem rule_94236d90bf1d_33 (d : Nat) (h : check_94236d90bf1d_33 d) (later : Nat) (le : d ≤ later) :
    check_94236d90bf1d_33 later := reached_later h le
example : ¬ check_94236d90bf1d_33 20231231 ∧ check_94236d90bf1d_33 20240101 := by
  unfold check_94236d90bf1d_33 reached
  decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文
第四十九条　违反本条例第十一条第一款规定，电力设施产权人未设立电力设施安全标志的，由电力管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
违反本条例第十一条第二款规定，破坏或者擅自移动电力设施保护标志、安全标志的，由电力管理部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_eb386d22c9e8_49 := inBand 1000000 5000000
theorem rule_eb386d22c9e8_49 (fen : Nat) :
    check_eb386d22c9e8_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_eb386d22c9e8_49 999999, check_eb386d22c9e8_49 1000000, check_eb386d22c9e8_49 5000000, check_eb386d22c9e8_49 5000001) =
    (false, true, true, false) := by decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文
第五十条　违反本条例第十二条、第十三条、第十四条第一款、第十五条规定的，由电力管理部门责令停止违法行为或者责令改正；拒不停止违法行为或者改正的，对个人处一千元以上一万元以下罚款，对单位处五千元以上一万元以下罚款。构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_eb386d22c9e8_50 := inBand 100000 1000000
theorem rule_eb386d22c9e8_50 (fen : Nat) :
    check_eb386d22c9e8_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_eb386d22c9e8_50 99999, check_eb386d22c9e8_50 100000, check_eb386d22c9e8_50 1000000, check_eb386d22c9e8_50 1000001) =
    (false, true, true, false) := by decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文
第十二条　省财政部门在省人大财经委员会对预算初步方案进行审查后十日内，将修改的情况向省人大财经委员会反馈，并提交预算草案。
省人大财经委员会在省人民代表大会举行会议十日前，向省人大常委会主任会议提交初步审查结果的报告。
日数余量 · 「十日内」
-/
def check_effea198ecce_12 := remaining .day 10
theorem rule_effea198ecce_12 (used : Nat) :
    (∃ r : Int, check_effea198ecce_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_effea198ecce_12 .day 9, check_effea198ecce_12 .day 10, check_effea198ecce_12 .day 11, check_effea198ecce_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文
第十四条　省财政部门应当在省人民代表大会批准预算之日起三十日内，批复省级各预算部门、单位预算。省级各预算部门、单位应当在省财政部门批复本部门、单位预算之日起十五日内，批复所属各单位预算。
日数余量 · 「三十日内」
-/
def check_effea198ecce_14 := remaining .day 30
theorem rule_effea198ecce_14 (used : Nat) :
    (∃ r : Int, check_effea198ecce_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_effea198ecce_14 .day 29, check_effea198ecce_14 .day 30, check_effea198ecce_14 .day 31, check_effea198ecce_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文
第二十一条　省级预算因特殊情况必须变更时，省政府应当编制预算变更方案草案，并及时提交省人大常委会审查批准。
省财政部门应当在省人大常委会举行会议审查和批准的十五日前，将预算变更方案草案提交省人大财经委员会进行初步审查，并在初步审查后七日内将修改的情况向省人大财经委员会反馈。
省人大财经委员会应当向省人大常委会提交审查报告。
日数余量 · 「七日内」
-/
def check_effea198ecce_21 := remaining .day 7
theorem rule_effea198ecce_21 (used : Nat) :
    (∃ r : Int, check_effea198ecce_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_effea198ecce_21 .day 6, check_effea198ecce_21 .day 7, check_effea198ecce_21 .day 8, check_effea198ecce_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文
第二十二条　有下列情形之一的属于本条例所称的预算变更：
（一）预计年度预算收入完不成预算计划引起赤字的；
（二）预计年度预算支出增加额超过预算收入增加额引起赤字的；
（三）重大建设项目追加预算支出在一千万元以上的；
（四）新增重大建设项目支出的；
（五）农业、教育、科技、社会保障支出预算以及省人民代表大会批准预算决议中提出确保的其它支出预算需要调减的；
（六）增加预备费。
任一情形 · 「有下列情形之一的属于本条例所称的预算变更：」
-/
def check_effea198ecce_22 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_effea198ecce_22 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_effea198ecce_22 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_effea198ecce_22, and_assoc]
example : (check_effea198ecce_22 false false false false false false, check_effea198ecce_22 false false false false false true, check_effea198ecce_22 true false false false false false) =
    (false, true, true) := by decide

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文
第十九条　管道企业应当在管道工程项目竣工验收合格之日起六十日内，将竣工测量图报管道所在地县级人民政府管道保护主管部门备案；管道跨县（市、区）或者设区的市的，还应当报上级人民政府管道保护主管部门备案。
管道保护主管部门应当将管道企业报送的管道竣工测量图及时分送同级住房城乡建设、自然资源、交通运输、铁路、水利、公安、应急管理等部门和有关军事机关。
日数余量 · 「六十日内」
-/
def check_f8adb0b432aa_19 := remaining .day 60
theorem rule_f8adb0b432aa_19 (used : Nat) :
    (∃ r : Int, check_f8adb0b432aa_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_f8adb0b432aa_19 .day 59, check_f8adb0b432aa_19 .day 60, check_f8adb0b432aa_19 .day 61, check_f8adb0b432aa_19 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文
第二十八条　在管道线路中心线两侧各五米地域范围内，禁止下列危害管道安全的行为：
（一）种植乔木、灌木、藤类、芦苇、竹子或者其他根系深达管道埋设部位可能损坏管道防腐层的深根植物；
（二）取土、采石、用火、堆放重物、排放腐蚀性物质或者使用机械工具进行挖掘施工；
（三）挖塘、修渠、修晒场、修建水产养殖场、建温室、建家畜棚圈或者建房以及修建其他建筑物、构筑物。
禁止行为 · 「在管道线路中心线两侧各五米地域范围内，禁止下列危害管道安全的行为：」
-/
def check_f8adb0b432aa_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f8adb0b432aa_28 (x1 x2 x3 : Bool) :
    check_f8adb0b432aa_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f8adb0b432aa_28, and_assoc]
example : (check_f8adb0b432aa_28 false false false, check_f8adb0b432aa_28 false false true, check_f8adb0b432aa_28 true false false) =
    (false, true, true) := by decide

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文
第四十四条　违反本条例规定，管道企业擅自重新启用已经停止运行、封存的管道的，由县级人民政府管道保护主管部门责令限期改正；逾期不改正的，处二万元以上十万元以下的罚款；对直接负责的主管人员和其他直接责任人员给予处分。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_f8adb0b432aa_44 := inBand 2000000 10000000
theorem rule_f8adb0b432aa_44 (fen : Nat) :
    check_f8adb0b432aa_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f8adb0b432aa_44 1999999, check_f8adb0b432aa_44 2000000, check_f8adb0b432aa_44 10000000, check_f8adb0b432aa_44 10000001) =
    (false, true, true, false) := by decide

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文
第四十八条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_f8adb0b432aa_48 := reached 20190301
theorem rule_f8adb0b432aa_48 (d : Nat) (h : check_f8adb0b432aa_48 d) (later : Nat) (le : d ≤ later) :
    check_f8adb0b432aa_48 later := reached_later h le
example : ¬ check_f8adb0b432aa_48 20190228 ∧ check_f8adb0b432aa_48 20190301 := by
  unfold check_f8adb0b432aa_48 reached
  decide

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文
第三十九条　信用主体认为其社会信用信息的内容存在错误、遗漏，或者信息采集、归集、披露、使用过程中存在侵犯其合法权益等情形的，可以向公共信用信息机构或者公共信用信息提供单位、市场信用信息采集单位提出异议申请。
公共信用信息机构或者公共信用信息提供单位、市场信用信息采集单位收到异议申请后，属于本单位处理范围的，应当自收到异议申请之日起三个工作日内进行审核并处理，并将处理结果通知异议申请人；需要其他单位协助核查信息的，应当自收到异议申请之日起七个工作日内进行核查并处理，并将处理结果通知异议申请人。
工作日数余量 · 「自收到异议申请之日起三个工作日内」
-/
def check_f9a29fdd18d4_39 := remaining .workday 3
theorem rule_f9a29fdd18d4_39 (used : Nat) :
    (∃ r : Int, check_f9a29fdd18d4_39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_f9a29fdd18d4_39 .workday 2, check_f9a29fdd18d4_39 .workday 3, check_f9a29fdd18d4_39 .workday 4, check_f9a29fdd18d4_39 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
