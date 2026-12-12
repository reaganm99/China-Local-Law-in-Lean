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

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文
第二十八条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《蚌埠日报》上全文公布，并在蚌埠人大网站、《蚌埠市人民代表大会常务委员会公报》上全文刊登。
在《蚌埠市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_8ec3d3110e81_28 := remaining .day 20
theorem rule_8ec3d3110e81_28 (used : Nat) :
    (∃ r : Int, check_8ec3d3110e81_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_8ec3d3110e81_28 .day 19, check_8ec3d3110e81_28 .day 20, check_8ec3d3110e81_28 .day 21, check_8ec3d3110e81_28 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文
第三十五条　本规定自2016年6月1日起施行。
施行日 · 「本规定自2016年6月1日起施行。」
-/
def check_8ec3d3110e81_35 := reached 20160601
theorem rule_8ec3d3110e81_35 (d : Nat) (h : check_8ec3d3110e81_35 d) (later : Nat) (le : d ≤ later) :
    check_8ec3d3110e81_35 later := reached_later h le
example : ¬ check_8ec3d3110e81_35 20160531 ∧ check_8ec3d3110e81_35 20160601 := by
  unfold check_8ec3d3110e81_35 reached
  decide

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文
第三十二条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_5888c4d61225_32 := reached 20240101
theorem rule_5888c4d61225_32 (d : Nat) (h : check_5888c4d61225_32 d) (later : Nat) (le : d ≤ later) :
    check_5888c4d61225_32 later := reached_later h le
example : ¬ check_5888c4d61225_32 20231231 ∧ check_5888c4d61225_32 20240101 := by
  unfold check_5888c4d61225_32 reached
  decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第五十条　违反本条例第三十五条第一款、第四款规定，物业服务企业未在约定期限或者合理期限退出，或者擅自撤离、停止物业服务的，由县级人民政府城市管理部门责令限期改正；逾期不改正的，由县级人民政府城市管理部门处以五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_95f0f617c283_50 := inBand 5000000 20000000
theorem rule_95f0f617c283_50 (fen : Nat) :
    check_95f0f617c283_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_95f0f617c283_50 4999999, check_95f0f617c283_50 5000000, check_95f0f617c283_50 20000000, check_95f0f617c283_50 20000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第五十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_95f0f617c283_52 := reached 20250701
theorem rule_95f0f617c283_52 (d : Nat) (h : check_95f0f617c283_52 d) (later : Nat) (le : d ≤ later) :
    check_95f0f617c283_52 later := reached_later h le
example : ¬ check_95f0f617c283_52 20250630 ∧ check_95f0f617c283_52 20250701 := by
  unfold check_95f0f617c283_52 reached
  decide

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文
第二十三条　任何单位和个人不得擅自改变建筑物配建停车设施和依规划独立建设的公共停车设施的用途。确需改变的，应当充分听取公众意见，报原审批机关批准，并向社会公布。原审批机关批准后应当抄告城市管理行政执法部门。
市、县、区人民政府应当组织城市管理行政执法、自然资源和规划、住房和城乡建设等部门，对擅自改变用途的停车设施进行清理整顿。
违反第一款规定，擅自改变建筑物配建停车设施和依规划独立建设的公共停车设施用途的，由城市管理行政执法部门责令限期改正、恢复原状，没收违法所得，处每平方米五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_ee42c72bc1f9_23 := inBand 50000 100000
theorem rule_ee42c72bc1f9_23 (fen : Nat) :
    check_ee42c72bc1f9_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_ee42c72bc1f9_23 49999, check_ee42c72bc1f9_23 50000, check_ee42c72bc1f9_23 100000, check_ee42c72bc1f9_23 100001) =
    (false, true, true, false) := by decide

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文
第二十四条　任何单位和个人不得有下列行为：
（一）占用无专属使用权的停车泊位从事车辆销售、租赁、维修、清洗等经营活动；
（二）擅自涂改停车泊位标志、标线；
（三）擅自拆除、移动、损毁共用停车设备；
（四）擅自占用道路和公共区域设置停车设施；
（五）在无专属使用权的停车泊位上设置地桩、地锁以及其他障碍物阻碍车辆停放；
（六）其他影响停车设施正常使用的行为。
违反第一项规定的，由城市管理行政执法部门责令改正，处二百元以上一千元以下罚款。
违反第二至第五项规定的，由城市管理行政执法部门、公安机关交通管理部门按照管理职责，责令限期改正，处五百元以上二千元以下罚款。
违反第一款规定有违法所得的，没收违法所得。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ee42c72bc1f9_24 := inBand 20000 100000
theorem rule_ee42c72bc1f9_24 (fen : Nat) :
    check_ee42c72bc1f9_24 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ee42c72bc1f9_24 19999, check_ee42c72bc1f9_24 20000, check_ee42c72bc1f9_24 100000, check_ee42c72bc1f9_24 100001) =
    (false, true, true, false) := by decide

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文
第八条　公共资源交易项目实施主体应当建立健全内部程序控制和决策约束机制，依法制定、发布招标计划或者意向，落实项目决策、交易组织、信息公开、答复质疑异议、确定中标或者成交结果、合同签订、合同履行、组织验收等主体责任。
公共资源交易项目实施主体不得有下列行为：
（一）在招标文件中套用特定竞争主体的条件、技术标准，歧视、排斥其他竞争主体或者潜在竞争主体；
（二）私下接触投标人、潜在投标人、评标评审专家或者相关利害关系人；
（三）委托没有资质或者不符合条件的项目代理机构从事代理行为；
（四）选派或者委托的代表发表带有倾向性、诱导性言论或者暗示性意见建议，影响其他评标评审委员会成员公正独立评标评审；
（五）处理质疑、异议时，故意拖延、敷衍、回避实质性答复；
（六）指使、纵容、默许竞争主体串通投标；
（七）以不正当理由迫使竞得人放弃竞得资格；
（八）法律、法规禁止的其他行为。
禁止行为 · 「公共资源交易项目实施主体不得有下列行为：」
-/
def check_394f4cc1c28f_8 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_394f4cc1c28f_8 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_394f4cc1c28f_8 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_394f4cc1c28f_8, and_assoc]
example : (check_394f4cc1c28f_8 false false false false false false false false, check_394f4cc1c28f_8 false false false false false false false true, check_394f4cc1c28f_8 true false false false false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文
第九条　公共资源交易项目代理机构不得有下列行为：
（一）在招标文件中设置不合理条件，排斥其他竞争主体或者潜在竞争主体；
（二）私自邀请潜在竞争主体参与其代理项目的投标；
（三）泄露评标评审委员会成员名单、评标评审情况等应当保密的信息、资料；
（四）收受交易项目利害相关方财物或者谋取其他不正当利益；
（五）法律、法规禁止的其他行为。
禁止行为 · 「公共资源交易项目代理机构不得有下列行为：」
-/
def check_394f4cc1c28f_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_394f4cc1c28f_9 (x1 x2 x3 x4 x5 : Bool) :
    check_394f4cc1c28f_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_394f4cc1c28f_9, and_assoc]
example : (check_394f4cc1c28f_9 false false false false false, check_394f4cc1c28f_9 false false false false true, check_394f4cc1c28f_9 true false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文
第十一条　评标评审委员会成员不得有下列行为：
（一）故意透露本人参加评标评审的时间、地点或者在确定竞得人前泄露评标评审委员会成员名单等保密信息；
（二）评标评审过程中擅自离开评标评审现场或者与外界进行接触和联系；
（三）对无法作出合理说明的异常低价行为不提出否决意见；
（四）互相串通，或者诱导、暗示、干扰其他成员评标评审；
（五）故意拖延评标评审时间，或者敷衍塞责随意评标评审；
（六）在合法劳务费之外索取、接受报酬或者其他好处；
（七）组建或者加入可能影响公正评标评审的网络通讯群组；
（八）法律、法规禁止的其他行为。
禁止行为 · 「评标评审委员会成员不得有下列行为：」
-/
def check_394f4cc1c28f_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_394f4cc1c28f_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_394f4cc1c28f_11 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_394f4cc1c28f_11, and_assoc]
example : (check_394f4cc1c28f_11 false false false false false false false false, check_394f4cc1c28f_11 false false false false false false false true, check_394f4cc1c28f_11 true false false false false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文
第二十四条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_394f4cc1c28f_24 := reached 20230301
theorem rule_394f4cc1c28f_24 (d : Nat) (h : check_394f4cc1c28f_24 d) (later : Nat) (le : d ≤ later) :
    check_394f4cc1c28f_24 later := reached_later h le
example : ¬ check_394f4cc1c28f_24 20230228 ∧ check_394f4cc1c28f_24 20230301 := by
  unfold check_394f4cc1c28f_24 reached
  decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第九条　任何单位和个人有权对违法养犬行为进行劝阻，并可以向有关管理部门或者12345政务服务热线进行举报、投诉。
有关管理部门接到举报、投诉后，对属于本部门管辖的，应当及时调查处理，并在五个工作日内将处理情况告知举报人、投诉人；对不属于本部门管辖的，应当及时移送有管辖权的部门。
有关管理部门应当公布受理举报、投诉的电话等方式。
工作日数余量 · 「五个工作日内」
-/
def check_43cdc5e12ee2_9 := remaining .workday 5
theorem rule_43cdc5e12ee2_9 (used : Nat) :
    (∃ r : Int, check_43cdc5e12ee2_9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_43cdc5e12ee2_9 .workday 4, check_43cdc5e12ee2_9 .workday 5, check_43cdc5e12ee2_9 .workday 6, check_43cdc5e12ee2_9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第十二条　单位养犬应当符合下列条件：
（一）工作职责或者经营活动涉及公共安全；
（二）具有健全的养犬管理制度，配备管理人员；
（三）具有犬笼、犬舍等圈养设施；
（四）取得合法有效的犬只免疫证。
全部条件 · 「单位养犬应当符合下列条件：」
-/
def check_43cdc5e12ee2_12 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_43cdc5e12ee2_12 (x1 x2 x3 x4 : Bool) :
    check_43cdc5e12ee2_12 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_43cdc5e12ee2_12, and_assoc]
example : (check_43cdc5e12ee2_12 true true true true, check_43cdc5e12ee2_12 true true true false, check_43cdc5e12ee2_12 false true true true) =
    (true, false, false) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第十四条　公安部门受理养犬人申请后，经审查，对符合条件的，应当在五个工作日内予以登记，发放养犬登记证；对不符合条件的，不予登记，书面说明理由并告知申请人在三十日内将犬只妥善处置或者送交犬只收留场所。
公安部门对犬只实行智能犬牌、电子标识管理制度。经登记的犬只，由动物诊疗机构植入电子标识，公安部门发放智能犬牌。
养犬登记证、智能犬牌、电子标识损毁或者遗失的，养犬人应当及时补办、补植。
电子标识的费用由养犬人承担。
公安部门应当通过公开、公平、公正的方式，确定智能犬牌、电子标识的提供者。
工作日数余量 · 「五个工作日内」
-/
def check_43cdc5e12ee2_14 := remaining .workday 5
theorem rule_43cdc5e12ee2_14 (used : Nat) :
    (∃ r : Int, check_43cdc5e12ee2_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_43cdc5e12ee2_14 .workday 4, check_43cdc5e12ee2_14 .workday 5, check_43cdc5e12ee2_14 .workday 6, check_43cdc5e12ee2_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第十五条　养犬登记证有效期为一年，养犬人应当在有效期届满前三十日内，持有效的犬只免疫证和养犬登记证，申请办理延续登记。
有下列情形之一的，养犬人应当在三十日内变更或者注销养犬登记：
（一）养犬人住所、联系方式等信息发生变化的；
（二）犬只出售或者赠与他人的；
（三）犬只送交收留场所的；
（四）犬只死亡或者下落不明的；
（五）其他情形。
任一情形 · 「有下列情形之一的，养犬人应当在三十日内变更或者注销养犬登记：」
-/
def check_43cdc5e12ee2_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_43cdc5e12ee2_15 (x1 x2 x3 x4 x5 : Bool) :
    check_43cdc5e12ee2_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_43cdc5e12ee2_15, and_assoc]
example : (check_43cdc5e12ee2_15 false false false false false, check_43cdc5e12ee2_15 false false false false true, check_43cdc5e12ee2_15 true false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第二十条　养犬人和犬只经营机构不得有下列行为：
（一）放任犬只吠叫干扰他人正常生活；
（二）放任犬只恐吓他人或者驱使犬只伤害他人；
（三）放任犬只攻击他人；
（四）放任犬只扰乱公共秩序，影响环境卫生。
禁止行为 · 「养犬人和犬只经营机构不得有下列行为：」
-/
def check_43cdc5e12ee2_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_43cdc5e12ee2_20 (x1 x2 x3 x4 : Bool) :
    check_43cdc5e12ee2_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_43cdc5e12ee2_20, and_assoc]
example : (check_43cdc5e12ee2_20 false false false false, check_43cdc5e12ee2_20 false false false true, check_43cdc5e12ee2_20 true false false false) =
    (false, true, true) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第三十一条　有下列情形之一的，由公安部门予以处罚：
（一）未经登记养犬的，责令十日内办理登记；逾期未登记的，对个人处二百元以上一千元以下罚款，对单位处一千元以上五千元以下罚款。
（二）未按规定办理延续、变更、注销登记的，责令养犬人十日内办理；逾期未办理的，对个人处一百元以上五百元以下罚款，对单位处五百元以上一千元以下罚款。
（三）犬只吠叫干扰他人正常生活的，放任犬只恐吓他人的，驱使犬只伤害他人的，依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
（四）在限养区内从事犬只经营性养殖活动的，予以取缔，没收违法所得，并处违法所得三倍以上五倍以下罚款。
（五）饲养犬只超过限养数量的，责令十日内改正；逾期不改正的，处每只五百元罚款。
（六）限养区内个人违反规定饲养大型犬、烈性犬的，责令十日内改正；逾期不改正的，没收犬只，并处每只一千元以上三千元以下罚款。
（七）携带大型犬、烈性犬进入限养区的，责令立即改正；拒不改正的，处一千元以上三千元以下罚款。
（八）在限养区内携带单位饲养的大型犬、烈性犬外出遛犬的，放任单位饲养的犬只离开本单位的, 责令立即改正，对养犬单位处一千元以上三千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_43cdc5e12ee2_31 := inBand 20000 100000
theorem rule_43cdc5e12ee2_31 (fen : Nat) :
    check_43cdc5e12ee2_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_43cdc5e12ee2_31 19999, check_43cdc5e12ee2_31 20000, check_43cdc5e12ee2_31 100000, check_43cdc5e12ee2_31 100001) =
    (false, true, true, false) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第三十二条　有下列情形之一的，由城市管理部门予以处罚：
（一）携带犬只出户未佩戴智能犬牌、未束犬绳的，责令立即改正，处五十元以上一百元以下罚款。
（二）占用道路、桥梁、人行天桥、地下通道等场所从事犬只养殖、销售、诊疗、美容等经营活动的，责令改正，处一百元以上五百元以下罚款。
（三）占用楼顶、楼道、架空层、绿地等物业共用部位养犬的，责令五日内改正、恢复原状，处一百元以上五百元以下罚款。
（四）携带犬只出户时未即时清除犬只粪便等排泄物的，处五十元以上二百元以下罚款。
（五）携带犬只进入第三十条第一款规定的禁止进入的场所的，责令改正；拒不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_43cdc5e12ee2_32 := inBand 5000 20000
theorem rule_43cdc5e12ee2_32 (fen : Nat) :
    check_43cdc5e12ee2_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_43cdc5e12ee2_32 4999, check_43cdc5e12ee2_32 5000, check_43cdc5e12ee2_32 20000, check_43cdc5e12ee2_32 20001) =
    (false, true, true, false) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第三十三条　养犬管理有关部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）对符合规定条件的养犬人不予办理养犬登记，或者无正当理由未在规定期限内办理的；
（二）为不符合规定条件的养犬人办理养犬登记的；
（三）对检查中发现的问题或者接到的举报、投诉，不及时依法处理或者相互推诿的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「养犬管理有关部门及其工作人员有下列行为之一的，由其所在单位、上级主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_43cdc5e12ee2_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_43cdc5e12ee2_33 (x1 x2 x3 x4 : Bool) :
    check_43cdc5e12ee2_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_43cdc5e12ee2_33, and_assoc]
example : (check_43cdc5e12ee2_33 false false false false, check_43cdc5e12ee2_33 false false false true, check_43cdc5e12ee2_33 true false false false) =
    (false, true, true) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第三十五条　本条例施行前个人已在限养区饲养的列入禁养名录的大型犬、烈性犬，养犬人应当在本条例施行之日起三十日内妥善处置或者送交犬只收留场所；已饲养的超过限养数量的非禁养犬只，养犬人已经办理养犬登记的，可以继续饲养，但应当自本条例施行之日起一年内持有效的犬只免疫证和原养犬登记证，重新办理养犬登记。
日数余量 · 「三十日内」
-/
def check_43cdc5e12ee2_35 := remaining .day 30
theorem rule_43cdc5e12ee2_35 (used : Nat) :
    (∃ r : Int, check_43cdc5e12ee2_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_43cdc5e12ee2_35 .day 29, check_43cdc5e12ee2_35 .day 30, check_43cdc5e12ee2_35 .day 31, check_43cdc5e12ee2_35 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
原文
第十九条　农药经营者违反本条例第七条第二款第三项规定，未设立回收装置回收其销售农药的包装废弃物的，由农业农村部门责令改正，处一万元以上十万元以下罚款。
农药使用者违反本条例第八条第一款规定，未及时将农药包装废弃物交回农药经营者或者投放到村级回收点的，由农业农村部门责令改正，处一万元以上十万元以下罚款；农药使用者为个人的，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_2746e1b58431_19 := inBand 20000 200000
theorem rule_2746e1b58431_19 (fen : Nat) :
    check_2746e1b58431_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_2746e1b58431_19 19999, check_2746e1b58431_19 20000, check_2746e1b58431_19 200000, check_2746e1b58431_19 200001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文
第三十八条　违反第二十条第一款规定，未按照分类要求将生活垃圾投放至相应的收集容器的，由城市管理行政执法部门责令改正；情节严重的，对个人处以五十元以上二百元以下的罚款，对单位处以五万元以上五十万元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_d3ef94b8b963_38 := inBand 5000 20000
theorem rule_d3ef94b8b963_38 (fen : Nat) :
    check_d3ef94b8b963_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d3ef94b8b963_38 4999, check_d3ef94b8b963_38 5000, check_d3ef94b8b963_38 20000, check_d3ef94b8b963_38 20001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文
第四十条　违反第二十五条第一款和第二十六条规定，生活垃圾收集、运输企业有下列行为之一的，由城市管理行政执法部门责令限期改正，并可处以五千元以上三万元以下的罚款：
（一）未对可回收物、有害垃圾实行定期或者预约收集、运输或者未对厨余垃圾和其他垃圾实行每日定时收集、运输的；
（二）未配备符合生活垃圾分类要求的运输车辆、未实行密闭方式运输或者未保持运输车辆完好、外观整洁的；
（三）未及时保洁、复位集中收集点生活垃圾分类收集容器或者未清理作业场地的；
（四）未将生活垃圾分类运输至协议约定的转运设施或者处置场所的。
任一情形 · 「违反第二十五条第一款和第二十六条规定，生活垃圾收集、运输企业有下列行为之一的，由城市管理行政执法部门责令限期改正，并可处以五千元以上三万元以下的罚款：」
-/
def check_d3ef94b8b963_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d3ef94b8b963_40 (x1 x2 x3 x4 : Bool) :
    check_d3ef94b8b963_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d3ef94b8b963_40, and_assoc]
example : (check_d3ef94b8b963_40 false false false false, check_d3ef94b8b963_40 false false false true, check_d3ef94b8b963_40 true false false false) =
    (false, true, true) := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文
第四十一条　违反第二十九条规定，生活垃圾处置企业有下列行为之一的，由城市管理行政执法部门责令限期改正，并可处以三万元以上十万元以下的罚款：
（一）未正常运行生活垃圾处置设施、设备或者未及时处置生活垃圾的；
（二）未按照技术标准处置或者混合处置已分类的生活垃圾的；
（三）未对生活垃圾处置过程中产生的废水、废气、废渣、
噪声以及导致的周边土壤污染等进行处理或者未按照规定进行环境修复的。
任一情形 · 「违反第二十九条规定，生活垃圾处置企业有下列行为之一的，由城市管理行政执法部门责令限期改正，并可处以三万元以上十万元以下的罚款：」
-/
def check_d3ef94b8b963_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d3ef94b8b963_41 (x1 x2 x3 : Bool) :
    check_d3ef94b8b963_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d3ef94b8b963_41, and_assoc]
example : (check_d3ef94b8b963_41 false false false, check_d3ef94b8b963_41 false false true, check_d3ef94b8b963_41 true false false) =
    (false, true, true) := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文
第四十二条　违反第三十条第一款规定，生活垃圾收集、运输企业擅自停业、歇业的，由城市管理行政执法部门责令限期改正，并可处以一万元以上三万元以下的罚款；生活垃圾处置企业擅自停业、歇业的，由城市管理行政执法部门责令限期改正，依据国家有关规定依法处罚。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_d3ef94b8b963_42 := inBand 1000000 3000000
theorem rule_d3ef94b8b963_42 (fen : Nat) :
    check_d3ef94b8b963_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d3ef94b8b963_42 999999, check_d3ef94b8b963_42 1000000, check_d3ef94b8b963_42 3000000, check_d3ef94b8b963_42 3000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文
第四十三条　城市管理行政执法部门和其他有关部门及其工作人员有下列行为之一的，由所在单位或者其上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定履行生活垃圾源头减量和分类投放、收集、运输、处置的监督管理职责的；
（二）未按照要求落实生活垃圾处理设施建设的；
（三）接到相关投诉、举报，未依法受理查处的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「城市管理行政执法部门和其他有关部门及其工作人员有下列行为之一的，由所在单位或者其上级主管部门对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_d3ef94b8b963_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d3ef94b8b963_43 (x1 x2 x3 x4 : Bool) :
    check_d3ef94b8b963_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d3ef94b8b963_43, and_assoc]
example : (check_d3ef94b8b963_43 false false false false, check_d3ef94b8b963_43 false false false true, check_d3ef94b8b963_43 true false false false) =
    (false, true, true) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第十条　从事车辆清洗、维修、租赁、销售的单位和个人，不得有下列行为：
（一）占用城市道路进行作业、停放车辆、堆放物品等，影响市容环境；
（二）向路面排放废水、油污等废弃物；
（三）损坏道路及其附属设施和各种管线的检查井、箱盖。
违反前款第一项、第二项规定的，责令改正，处二百元以上一千元以下罚款。违反前款第三项规定的，责令限期改正，可以处二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_06a49b6dc57f_10 := inBand 20000 100000
theorem rule_06a49b6dc57f_10 (fen : Nat) :
    check_06a49b6dc57f_10 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_06a49b6dc57f_10 19999, check_06a49b6dc57f_10 20000, check_06a49b6dc57f_10 100000, check_06a49b6dc57f_10 100001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第十一条　任何单位和个人不得有下列行为：
（一）在街道两侧的护栏、杆件、健身器材、绿化设施等处悬挂、搭放物品，影响市容的；
（二）擅自在街道、沿街楼房之间设置架空管线，影响市容的；
（三）在市、县人民政府划定的禁止露天烧烤区域内露天烧烤食品或者为露天烧烤食品提供场地；
（四）向排水和污水处理设施倾倒餐厨垃圾等废弃物。
违反前款第一项规定的，责令改正；拒不改正的，处一百元以上五百元以下罚款。违反前款第二项规定的，责令限期改正；逾期不改正的，处五百元以上二千五百元以下罚款。违反前款第三项规定的，责令改正，没收烧烤工具和违法所得，并处二千元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_06a49b6dc57f_11 := inBand 10000 50000
theorem rule_06a49b6dc57f_11 (fen : Nat) :
    check_06a49b6dc57f_11 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_06a49b6dc57f_11 9999, check_06a49b6dc57f_11 10000, check_06a49b6dc57f_11 50000, check_06a49b6dc57f_11 50001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第十三条　机动车辆应当保持外观整洁完好，标志齐全、醒目，经营性车辆还应当保持车内清洁。
在市区运载液体、散装货物的车辆应当密封、包扎、覆盖或者采取其他有效措施，不得溢漏、遗撒，并按照规定路线行驶。
违反第二款规定的，责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_06a49b6dc57f_13 := inBand 200000 2000000
theorem rule_06a49b6dc57f_13 (fen : Nat) :
    check_06a49b6dc57f_13 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_06a49b6dc57f_13 199999, check_06a49b6dc57f_13 200000, check_06a49b6dc57f_13 2000000, check_06a49b6dc57f_13 2000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第十七条　任何单位和个人不得有下列行为：
（一）行车抛物；
（二）在路侧临时停车泊位以外停放车辆；
（三）擅自涂改道路交通标识、标线，或者侵占停车泊位；
（四）擅自拆除、移动、损毁道路停车设施、设备；
（五）擅自占用道路和公共设施设置停车场或者施划停车泊位。
违反前款第一项规定的，处五十元罚款。违反前款第二项规定的，责令立即改正；机动车驾驶人不在现场或者虽在现场但拒绝立即改正，妨碍其他车辆、行人通行的，处一百元罚款，并可以将机动车拖移至指定地点停放。违反前款第三项、第四项、第五项规定的，责令限期改正，造成危害后果的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_06a49b6dc57f_17 := inBand 50000 200000
theorem rule_06a49b6dc57f_17 (fen : Nat) :
    check_06a49b6dc57f_17 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_06a49b6dc57f_17 49999, check_06a49b6dc57f_17 50000, check_06a49b6dc57f_17 200000, check_06a49b6dc57f_17 200001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第二十条　饮食摊点经营应当遵守下列规定：
（一）悬挂或者摆放信息公示卡；
（二）公示食品从业人员健康证明和食品安全承诺书；
（三）有与其经营的食品品种、数量相适应的工具、容器、工作台面以及防蝇、防雨、防尘等设施，符合食品卫生要求；
（四）经营区域铺垫防污材料，实行垃圾袋装，汤水类摊点应当配备污水桶；
（五）油烟排放应当经过处理达标；
（六）法律、法规关于饮食摊点经营的其他规定。
违反前款第一项、第二项规定的，责令限期改正；逾期不改正的，处一百元以上五百元以下罚款。违反前款第三项、第四项规定的，责令限期改正，予以警告；逾期不改正的，处二百元以上一千元以下罚款；有违法所得的，没收违法所得；情节严重的，责令停业。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_06a49b6dc57f_20 := inBand 10000 50000
theorem rule_06a49b6dc57f_20 (fen : Nat) :
    check_06a49b6dc57f_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_06a49b6dc57f_20 9999, check_06a49b6dc57f_20 10000, check_06a49b6dc57f_20 50000, check_06a49b6dc57f_20 50001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第二十二条　摊点经营禁止下列行为：
（一）在划定区域外经营；
（二）污染路面和周边环境；
（三）擅自搭建围挡、设置固定设施；
（四）使用高音广播喇叭或者采用其他持续反复发出高噪声的方法招揽顾客；
（五）私拉电线、乱设电源，影响用电安全。
违反前款第二项规定的，处一百元以上五百元以下罚款。违反前款第三项规定影响市容的，处五百元以上二千五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_06a49b6dc57f_22 := inBand 10000 50000
theorem rule_06a49b6dc57f_22 (fen : Nat) :
    check_06a49b6dc57f_22 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_06a49b6dc57f_22 9999, check_06a49b6dc57f_22 10000, check_06a49b6dc57f_22 50000, check_06a49b6dc57f_22 50001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第二十七条　未经批准，任何单位和个人不得在城市道路、建筑物、构筑物、公共设施上设置条幅、彩旗、气球等宣传物品。
经批准设置的，应当遵守下列规定：
（一）按照批准的地点、数量、规格和内容设置；
（二）保持整洁美观，无残缺破损；
（三）批准期限届满时予以拆除。
违反第一款规定的，责令改正，可以处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_06a49b6dc57f_27 := inBand 10000 50000
theorem rule_06a49b6dc57f_27 (fen : Nat) :
    check_06a49b6dc57f_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_06a49b6dc57f_27 9999, check_06a49b6dc57f_27 10000, check_06a49b6dc57f_27 50000, check_06a49b6dc57f_27 50001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第二十八条　禁止在建筑物、构筑物的外墙、楼道、电梯和杆件、公交站台等公共设施上张贴、喷涂、刻画小广告。
违反前款规定的，责令清除，可以处一百元以上五百元以下罚款。
产权人或者管理人对本区域内张贴、喷涂、刻画的小广告，应当及时组织清除。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_06a49b6dc57f_28 := inBand 10000 50000
theorem rule_06a49b6dc57f_28 (fen : Nat) :
    check_06a49b6dc57f_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_06a49b6dc57f_28 9999, check_06a49b6dc57f_28 10000, check_06a49b6dc57f_28 50000, check_06a49b6dc57f_28 50001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第二十九条　施工场地应当设置公示公告牌、警示标志、夜间照明装置、封闭围挡等安全防护设施。封闭围挡外侧不得堆放物料、机具以及其他杂物。
建筑、拆迁工地设置的封闭围挡，临主干道的，不低于二点五米；临次干道的，不低于一点八米。园林、市政工地设置的封闭围挡，临主干道的，不低于一点八米；临次干道的，不低于一点五米。
违反第一款规定，在围挡外侧堆放物料、机具以及其他杂物的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_06a49b6dc57f_29 := inBand 50000 100000
theorem rule_06a49b6dc57f_29 (fen : Nat) :
    check_06a49b6dc57f_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_06a49b6dc57f_29 49999, check_06a49b6dc57f_29 50000, check_06a49b6dc57f_29 100000, check_06a49b6dc57f_29 100001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第三十条　施工场地应当采取措施降尘，裸露地面、堆土等应当临时覆盖或者绿化。在建建筑工地应当设置排水沟和沉淀池，对裸露地面进行绿化、铺装或者遮盖。
违反前款规定的，责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_06a49b6dc57f_30 := inBand 2000000 10000000
theorem rule_06a49b6dc57f_30 (fen : Nat) :
    check_06a49b6dc57f_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_06a49b6dc57f_30 1999999, check_06a49b6dc57f_30 2000000, check_06a49b6dc57f_30 10000000, check_06a49b6dc57f_30 10000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第三十一条　施工产生的渣土、垃圾等应当定点堆放、有效覆盖，按照规定的时间、路线等要求，清运到指定的场所处理。
车辆驶离施工现场时应当冲洗清洁，不得污染城市道路。
违反第一款规定的，责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_06a49b6dc57f_31 := inBand 2000000 10000000
theorem rule_06a49b6dc57f_31 (fen : Nat) :
    check_06a49b6dc57f_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_06a49b6dc57f_31 1999999, check_06a49b6dc57f_31 2000000, check_06a49b6dc57f_31 10000000, check_06a49b6dc57f_31 10000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第三十五条　临街建筑物的外廊、阳台外和窗外不得吊挂、放置有碍市容的物品，在护栏、护墙内放置物品不得超出护栏、护墙。
临街建筑物的空调外机、遮阳帐篷、太阳能等设施，应当合理设置，保证安全，保持整洁，不得影响建筑物容貌。空调外机的冷却水应当引入排水管道，不得随意排放。
新建、改建、扩建临街商业经营用房安装安全防护设施的，门窗应当采用透视的安全防护设施。
违反第一款规定的，责令限期改正；拒不改正的，处五十元罚款。违反第二款规定的，责令限期改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_06a49b6dc57f_35 := inBand 5000 20000
theorem rule_06a49b6dc57f_35 (fen : Nat) :
    check_06a49b6dc57f_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_06a49b6dc57f_35 4999, check_06a49b6dc57f_35 5000, check_06a49b6dc57f_35 20000, check_06a49b6dc57f_35 20001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第三十六条　新建、改建、扩建餐饮经营场所应当遵守下列规定：
（一）符合餐饮业总体布局规划要求；
（二）所在建筑物具备专用烟道等污染防治条件；
（三）油烟排放口、机械通风口等设计符合建筑标准规范和环境污染防治要求；
（四）与相邻的居民住宅、学校、医院等环境敏感点建筑物边界的水平距离十米以上，且其朝向应当避开可能受到影响的建筑物。
违反前款第二项、第三项规定的，责令限期改正，处一万元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_06a49b6dc57f_36 := inBand 1000000 5000000
theorem rule_06a49b6dc57f_36 (fen : Nat) :
    check_06a49b6dc57f_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_06a49b6dc57f_36 999999, check_06a49b6dc57f_36 1000000, check_06a49b6dc57f_36 5000000, check_06a49b6dc57f_36 5000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第三十七条　下列公共场所禁止吸烟：
（一）幼儿园、学校、青少年活动中心等以未成年人为主要活动人群的公共场所；
（二）医院、妇幼保健院（所）；
（三）公共交通工具及其等候区域。
违反前款第一项规定的，责令改正，给予警告，可以并处五百元以下罚款；违反前款第二项、第三项规定且不听劝阻的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_06a49b6dc57f_37 := inBand 5000 20000
theorem rule_06a49b6dc57f_37 (fen : Nat) :
    check_06a49b6dc57f_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_06a49b6dc57f_37 4999, check_06a49b6dc57f_37 5000, check_06a49b6dc57f_37 20000, check_06a49b6dc57f_37 20001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第四十七条　行政机关、履行法定公共管理事务单位直接负责的主管人员和其他直接责任人员有下列情形之一的，由所在单位或者上级主管机关给予处分：
（一）未按照规定履行城市道路和公共设施管理养护职责的；
（二）未按照规定履行城市管理相关备案、审批职责的；
（三）对违反城市管理规定的行为，不依法进行调查处理的；
（四）违法实施行政处罚或者以行政处罚代替纠正违法行为的；
（五）在城市管理中违反规定收取费用或者侵占私分财物的；
（六）有其他不依法履行城市管理职责行为的。
任一情形 · 「行政机关、履行法定公共管理事务单位直接负责的主管人员和其他直接责任人员有下列情形之一的，由所在单位或者上级主管机关给予处分：」
-/
def check_06a49b6dc57f_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_06a49b6dc57f_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_06a49b6dc57f_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_06a49b6dc57f_47, and_assoc]
example : (check_06a49b6dc57f_47 false false false false false false, check_06a49b6dc57f_47 false false false false false true, check_06a49b6dc57f_47 true false false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文
第二十二条　绿化工程和建设项目的配套绿化工程完成后，建设单位应当组织竣工验收，并在验收合格之日起十五个工作日内，将竣工验收资料报送城镇绿化主管部门备案。
城镇绿化主管部门应当跟踪监督绿化工程质量，加强对绿化工程项目开工和竣工验收的监督。
工作日数余量 · 「十五个工作日内」
-/
def check_28538618fb8a_22 := remaining .workday 15
theorem rule_28538618fb8a_22 (used : Nat) :
    (∃ r : Int, check_28538618fb8a_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_28538618fb8a_22 .workday 14, check_28538618fb8a_22 .workday 15, check_28538618fb8a_22 .workday 16, check_28538618fb8a_22 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文
第三十一条　禁止下列损害绿化和绿化设施的行为：
（一）擅自采摘花果枝叶、攀折花木、剥取树皮、掘取树根；
（二）在施工等作业时借用树木作为支撑物或者固定物，就树建房或者在树木上悬挂物品，钉栓刻划树木；
（三）向树穴、树池内倾倒热水、化学物品等妨害树木正常生长的物质，或者硬化树穴、树池；
（四）在绿地内种植蔬菜等农作物或者饲养家禽、宠物；
（五）在绿地内非法设置广告或者搭建建筑物、构筑物；
（六）在绿地内取土、填埋或者焚烧物品、燃放烟花爆竹、堆放物料或者倾倒垃圾；
（七）在草坪内停放车辆、露天烧烤、在指定的地点以外摆摊设点；
（八）其他损害绿化和绿化设施的行为。
禁止行为 · 「禁止下列损害绿化和绿化设施的行为：」
-/
def check_28538618fb8a_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_28538618fb8a_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_28538618fb8a_31 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_28538618fb8a_31, and_assoc]
example : (check_28538618fb8a_31 false false false false false false false false, check_28538618fb8a_31 false false false false false false false true, check_28538618fb8a_31 true false false false false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文
第十一条　任何组织或者个人在大遗址保护范围和建设控制地带内发现文物的，应当保护好现场，并立即报告文化和旅游部门或者大遗址专门管理机构。施工单位进行工程建设发现古城址、古墓葬、古建筑遗址等文物的，应当立即停止施工。
接到报告的文化和旅游部门应当按照规定及时赶赴现场，采取紧急保护措施，并在七日内提出处理意见；根据实际需要报请当地人民政府通知公安机关协助保护现场。
日数余量 · 「七日内」
-/
def check_6d5f6a366d15_11 := remaining .day 7
theorem rule_6d5f6a366d15_11 (used : Nat) :
    (∃ r : Int, check_6d5f6a366d15_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_6d5f6a366d15_11 .day 6, check_6d5f6a366d15_11 .day 7, check_6d5f6a366d15_11 .day 8, check_6d5f6a366d15_11 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文
第二十四条　违反本条例第九条规定，有下列行为之一的，由市或者县人民政府文化和旅游部门责令停止违法行为、恢复原状，并按照下列规定予以处罚：
（一）违反第一项规定，种植危害地下文物安全的深根性树木的，处二百元以上一千元以下罚款；
（二）违反第二项规定，取土、打井、挖建沟渠池塘、平整土丘、深翻土地、建坟、修墓等可能影响大遗址安全的，可以处一千元以上五千元以下罚款；
（三）违反第三项规定，建设危害文物安全或者破坏大遗址历史风貌的农业设施的，处二千元以上一万元以下罚款。
任一情形 · 「违反本条例第九条规定，有下列行为之一的，由市或者县人民政府文化和旅游部门责令停止违法行为、恢复原状，并按照下列规定予以处罚：」
-/
def check_6d5f6a366d15_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6d5f6a366d15_24 (x1 x2 x3 : Bool) :
    check_6d5f6a366d15_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6d5f6a366d15_24, and_assoc]
example : (check_6d5f6a366d15_24 false false false, check_6d5f6a366d15_24 false false true, check_6d5f6a366d15_24 true false false) =
    (false, true, true) := by decide

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文
第三十四条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_6bc60f43a4a2_34 := reached 20231001
theorem rule_6bc60f43a4a2_34 (d : Nat) (h : check_6bc60f43a4a2_34 d) (later : Nat) (le : d ≤ later) :
    check_6bc60f43a4a2_34 later := reached_later h le
example : ¬ check_6bc60f43a4a2_34 20230930 ∧ check_6bc60f43a4a2_34 20231001 := by
  unfold check_6bc60f43a4a2_34 reached
  decide

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文
第十条　公民应当爱护市容和环境卫生，不得有下列行为：
（一）随地吐痰、便溺，乱扔烟蒂、纸屑、果皮、包装盒袋等废弃物，乱倒污水；
（二）不即时清除饲养的犬只在城市社区、道路、公园等公共场所排泄的粪便等违反养犬管理规定的行为；
（三）在城市道路、建筑物、构筑物、公共设施、树木上随意涂写、喷绘、刻画或者挂置、张贴宣传品；
（四）在城市社区、道路、公园等公共场所焚烧冥纸、遗物和其他丧葬祭祀物品；
（五）其他影响市容和环境卫生的行为。
禁止行为 · 「公民应当爱护市容和环境卫生，不得有下列行为：」
-/
def check_21fdee3ac3dc_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_21fdee3ac3dc_10 (x1 x2 x3 x4 x5 : Bool) :
    check_21fdee3ac3dc_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_21fdee3ac3dc_10, and_assoc]
example : (check_21fdee3ac3dc_10 false false false false false, check_21fdee3ac3dc_10 false false false false true, check_21fdee3ac3dc_10 true false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文
第十一条　公民应当维护公共秩序，不得有下列行为：
（一）在公共场所大声喧哗，言语粗俗，举止不雅；
（二）穿着睡衣出入公共场所；
（三）在公园、广场等公共场所健身或者从事商业宣传、装饰装修等活动时，使用音响、器具音量超标或者超过规定时间，影响他人工作、学习和生活；
（四）观看演出、比赛时，干扰他人正常观看，或者干扰演出、比赛正常进行；
（五）在医院、学校聚众闹事，侮辱、谩骂、威胁、殴打医务人员或者教职工；
（六）遇突发事件，不服从人民政府、居民委员会、村民委员会或者所属单位的指挥和安排，不配合人民政府采取的应急处置措施；
（七）等候服务时，不自觉排队，随意插队；
（八）擅自在城市道路设置停车泊位、车位锁、隔离桩、栏杆以及其他影响通行的障碍物，私占公共停车泊位；
（九）其他破坏公共秩序的行为。
禁止行为 · 「公民应当维护公共秩序，不得有下列行为：」
-/
def check_21fdee3ac3dc_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_21fdee3ac3dc_11 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_21fdee3ac3dc_11 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_21fdee3ac3dc_11, and_assoc]
example : (check_21fdee3ac3dc_11 false false false false false false false false false, check_21fdee3ac3dc_11 false false false false false false false false true, check_21fdee3ac3dc_11 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文
第十二条　公民应当遵守交通秩序，不得有下列行为：
（一）驾驶机动车时拨打接听手持电话，违反规定使用远光灯、鸣笛、变道，超速行驶、竞速追逐；
（二）驾驶机动车通过斑马线时不减速、不礼让行人；
（三）驾驶或者乘坐机动车时，向车外抛撒物品；
（四）在停车区域外或者逆向停放机动车；
（五）驾驶机动车、非机动车妨碍执行紧急任务的警车、消防车、救护车、工程救险车等通行；
（六）驾驶非机动车违反交通信号灯指示行驶、逆向行驶、超速行驶、并排行驶、在机动车道上行驶，违反规定载人载物；
（七）为电动自行车等电动车辆加装车篷；
（八）停放非机动车占用坡道、消防车通道和盲道、残疾人专用停车位等无障碍设施；
（九）闯红灯，跨越交通护栏，通过斑马线时低头看手机；
（十）在车行道内兜售物品、散发广告或者拦车乞讨；
（十一）其他妨碍交通的行为。
禁止行为 · 「公民应当遵守交通秩序，不得有下列行为：」
-/
def check_21fdee3ac3dc_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_21fdee3ac3dc_12 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_21fdee3ac3dc_12 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_21fdee3ac3dc_12, and_assoc]
example : (check_21fdee3ac3dc_12 false false false false false false false false false false false, check_21fdee3ac3dc_12 false false false false false false false false false false true, check_21fdee3ac3dc_12 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文
第十三条　公民应当保护生态环境，不得有下列行为：
（一）损坏花草树木、公共绿地和绿化设施；
（二）违反垃圾分类规定投放垃圾；
（三）在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段，露天焚烧秸杆、落叶、垃圾等产生烟尘污染的物质；
（四）在禁止区域内露天烧烤或者为其提供场地；
（五）在禁燃区、禁燃期燃放烟花爆竹；
（六）在禁渔区、禁渔期或者使用禁用的工具、方法捕捞水产品；
（七）非法猎捕、交易、运输、食用野生动物；
（八）其他破坏生态环境的行为。
禁止行为 · 「公民应当保护生态环境，不得有下列行为：」
-/
def check_21fdee3ac3dc_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_21fdee3ac3dc_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_21fdee3ac3dc_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_21fdee3ac3dc_13, and_assoc]
example : (check_21fdee3ac3dc_13 false false false false false false false false, check_21fdee3ac3dc_13 false false false false false false false true, check_21fdee3ac3dc_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文
第十四条　公民应当维护社区文明，不得有下列行为：
（一）在公共区域堆放杂物、私搭乱建或者饲养宠物、家禽等；
（二）从建筑物、构筑物向外抛掷物品、倾倒液体；
（三）在阳台外、窗外、屋顶、平台等外部空间堆放、吊挂物品；
（四）在走道、楼梯间、安全出口等处停放电动车、自行车，或者私拉电线、插座为电动车充电；
（五）其他违反社区文明的行为。
禁止行为 · 「公民应当维护社区文明，不得有下列行为：」
-/
def check_21fdee3ac3dc_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_21fdee3ac3dc_14 (x1 x2 x3 x4 x5 : Bool) :
    check_21fdee3ac3dc_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_21fdee3ac3dc_14, and_assoc]
example : (check_21fdee3ac3dc_14 false false false false false, check_21fdee3ac3dc_14 false false false false true, check_21fdee3ac3dc_14 true false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文
第十五条　经营者应当文明经营，不得有下列行为：
（一）随意摆摊设点，占道经营或者出店经营；
（二）违反规定设置门店招牌、户外广告牌、标语牌、橱窗、显示屏幕等；
（三）采用拉客或者使用高音喇叭等高噪音的方式招揽顾客；
（四）违反出租车、网约车管理规定，拒载、议价、途中甩客、故意绕道行驶；
（五）违反食品安全规定，提供未经清洗消毒的餐具、饮具；
（六）其他不文明经营的行为。
禁止行为 · 「经营者应当文明经营，不得有下列行为：」
-/
def check_21fdee3ac3dc_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_21fdee3ac3dc_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_21fdee3ac3dc_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_21fdee3ac3dc_15, and_assoc]
example : (check_21fdee3ac3dc_15 false false false false false false, check_21fdee3ac3dc_15 false false false false false true, check_21fdee3ac3dc_15 true false false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文
第十九条　本规定自2023年12月1日起施行。
施行日 · 「本规定自2023年12月1日起施行。」
-/
def check_e43c8de0c809_19 := reached 20231201
theorem rule_e43c8de0c809_19 (d : Nat) (h : check_e43c8de0c809_19 d) (later : Nat) (le : d ≤ later) :
    check_e43c8de0c809_19 later := reached_later h le
example : ¬ check_e43c8de0c809_19 20231130 ∧ check_e43c8de0c809_19 20231201 := by
  unfold check_e43c8de0c809_19 reached
  decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文
第二十四条　院前医疗急救机构应当按照就近、就急、满足专业需要、兼顾患者意愿的原则，将患者送往相应的医疗机构进行救治。
患者或者其亲属、监护人要求送往其他医疗机构的，院前医疗急救医师应当告知其可能存在的风险。
患者有下列情形之一的，应当由院前医疗急救医师决定送往相应的医疗机构进行救治，并及时通知医疗机构做好收治准备：
（一）病情危急、有生命危险的；
（二）疑似突发传染病、严重精神障碍的；
（三）法律、法规有特别规定的。
任一情形 · 「患者有下列情形之一的，应当由院前医疗急救医师决定送往相应的医疗机构进行救治，并及时通知医疗机构做好收治准备：」
-/
def check_58d3bbc0e1b1_24 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_58d3bbc0e1b1_24 (x1 x2 x3 : Bool) :
    check_58d3bbc0e1b1_24 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_58d3bbc0e1b1_24, and_assoc]
example : (check_58d3bbc0e1b1_24 false false false, check_58d3bbc0e1b1_24 false false true, check_58d3bbc0e1b1_24 true false false) =
    (false, true, true) := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文
第四十一条　违反本条例第十条第一项规定，急救网络医院、急救站不服从急救中心的指挥调度或者不承担指定的院前医疗急救任务的，由卫生健康主管部门责令限期改正，处五千元以上二万元以下罚款；造成严重后果的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_58d3bbc0e1b1_41 := inBand 500000 2000000
theorem rule_58d3bbc0e1b1_41 (fen : Nat) :
    check_58d3bbc0e1b1_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_58d3bbc0e1b1_41 499999, check_58d3bbc0e1b1_41 500000, check_58d3bbc0e1b1_41 2000000, check_58d3bbc0e1b1_41 2000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文
第四十三条　违反本条例第三十二条第一款第一项、第三项规定，冒用院前医疗急救标志图案或者假冒“120”急救车辆开展院前医疗急救活动的，由卫生健康主管部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_58d3bbc0e1b1_43 := inBand 1000000 5000000
theorem rule_58d3bbc0e1b1_43 (fen : Nat) :
    check_58d3bbc0e1b1_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_58d3bbc0e1b1_43 999999, check_58d3bbc0e1b1_43 1000000, check_58d3bbc0e1b1_43 5000000, check_58d3bbc0e1b1_43 5000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文
第四十五条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_58d3bbc0e1b1_45 := reached 20251001
theorem rule_58d3bbc0e1b1_45 (d : Nat) (h : check_58d3bbc0e1b1_45 d) (later : Nat) (le : d ≤ later) :
    check_58d3bbc0e1b1_45 later := reached_later h le
example : ¬ check_58d3bbc0e1b1_45 20250930 ∧ check_58d3bbc0e1b1_45 20251001 := by
  unfold check_58d3bbc0e1b1_45 reached
  decide

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文
第二十七条　市、县、区人民政府文化行政主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不履行或者不正确履行非物质文化遗产保护、监督、管理职责的；
（二）违反法定条件或者程序，评审非物质文化遗产代表性项目和认定代表性传承人的；
（三）采取明示或者暗示等方式干预专家评审的；
（四）截留、挪用、挤占非物质文化遗产工作经费或者专项资金的；
（五）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「市、县、区人民政府文化行政主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_c1217b4f2188_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c1217b4f2188_27 (x1 x2 x3 x4 x5 : Bool) :
    check_c1217b4f2188_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c1217b4f2188_27, and_assoc]
example : (check_c1217b4f2188_27 false false false false false, check_c1217b4f2188_27 false false false false true, check_c1217b4f2188_27 true false false false false) =
    (false, true, true) := by decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文
第三十三条　违反本条例第十一条规定，在景区内从事法律、法规禁止范围以外的建设活动，未经风景名胜区管理机构审核的，由风景名胜区管理机构责令停止建设、限期拆除，对个人处二万元以上五万元以下罚款，对单位处二十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_71a5902281b4_33 := inBand 2000000 5000000
theorem rule_71a5902281b4_33 (fen : Nat) :
    check_71a5902281b4_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_71a5902281b4_33 1999999, check_71a5902281b4_33 2000000, check_71a5902281b4_33 5000000, check_71a5902281b4_33 5000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文
第三十四条　违反本条例第十五条第二款规定的，由风景名胜区管理机构责令停止侵害，补植树木或者采取其他补救措施，并处以每棵树二千元以上一万元以下罚款；造成其他损失的，依法承担赔偿责任。
违反本条例第十五条第三款规定的，由风景名胜区管理机构处二百元以上一千元以下罚款。
违反本条例第十五条第四款规定，在景区内进行开山、采石、开矿等破坏景观、植被和地形地貌的活动的，由风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款；个人在景区内进行开荒、修坟立碑等破坏景观、植被和地形地貌的活动的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下罚款。
违反本条例第十五条第五款规定的，由风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_71a5902281b4_34 := inBand 200000 1000000
theorem rule_71a5902281b4_34 (fen : Nat) :
    check_71a5902281b4_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_71a5902281b4_34 199999, check_71a5902281b4_34 200000, check_71a5902281b4_34 1000000, check_71a5902281b4_34 1000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文
第三十五条　违反本条例第十六条第一款规定，占用、围圈、填堵水体水面的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_71a5902281b4_35 := inBand 5000000 10000000
theorem rule_71a5902281b4_35 (fen : Nat) :
    check_71a5902281b4_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_71a5902281b4_35 4999999, check_71a5902281b4_35 5000000, check_71a5902281b4_35 10000000, check_71a5902281b4_35 10000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文
第三十六条　违反本条例第二十一条的规定，有下列行为的，由风景名胜区管理机构予以处罚：
（一）有第一项行为的，责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
（二）有第二项行为的，责令改正；拒不改正的，予以关闭，并处二万元以上十万元以下罚款。
（三）有第三项行为的，责令改正，并可以处五百元以上二千元以下罚款。
（四）有第四项行为的，责令改正，对个人处五百元以上二千元以下罚款，对单位处一万元以上十万元以下罚款。
（五）有第五项行为的，责令停止燃放，处一百元以上五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_71a5902281b4_36 := inBand 500000 5000000
theorem rule_71a5902281b4_36 (fen : Nat) :
    check_71a5902281b4_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_71a5902281b4_36 499999, check_71a5902281b4_36 500000, check_71a5902281b4_36 5000000, check_71a5902281b4_36 5000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文
第三十七条　违反本条例第二十二条的规定，由风景名胜区管理机构责令停止违法行为、限期改正、恢复原状或者采取其他补救措施，并按照下列规定予以处罚：
（一）有第一项行为的，处五十元以上二百元以下罚款。
（二）有第二项行为的，处五十元以上五百元以下罚款。
（三）有第三项行为的，没收捕捞工具、捕捞物和违法所得，并处二百元以上一千元以下罚款。
（四）有第四项行为的，没收渔具、渔获物和违法所得，处二千元以上一万元以下罚款。
（五）有第五项行为，有猎获物的，处相当于猎获物价值五倍以下罚款；没有猎获物的，处一千元以下罚款。
（六）有第六项行为，栽植、放生外来物种的，处五千元以上二万元以下罚款；造成严重后果的，处二万元以上二十万元以下罚款。栽植、放生破坏景区生态平衡的本地物种的，处二百元以上一千元以下罚款；造成严重后果的，处一千元以上五千元以下罚款。
（七）有第七项行为的，可以处五千元以上一万元以下罚款；有违法所得的，没收违法所得，并可以处一万元以上三万元以下罚款。
（八）有第八项行为的，处二百元以上一千元以下罚款；造成损失的，依法承担赔偿责任。
（九）有第九项行为，露天烧烤的，没收烧烤工具和违法所得，处二千元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。在山林内使用明火、丢弃火种的，对个人处三百元以上五千元以下罚款，对单位处二万元以上十万元以下罚款。
（十）有第十项行为的，处五元以上二十五元以下罚款。
（十一）有第十一项行为，在景物、设施上刻划、涂污的，处五十元罚款；悬挂、张贴影响景观的物品的，处一百元以上五百元以下罚款。
（十二）有第十二项行为的，处一百元以上五百元以下罚款。
（十三）有第十三项行为的，按照有关法律、法规的规定予以处罚。
以上违法行为中构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_71a5902281b4_37 := inBand 5000 20000
theorem rule_71a5902281b4_37 (fen : Nat) :
    check_71a5902281b4_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_71a5902281b4_37 4999, check_71a5902281b4_37 5000, check_71a5902281b4_37 20000, check_71a5902281b4_37 20001) =
    (false, true, true, false) := by decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文
第三十八条　未经风景名胜区管理机构审核，从事本条例第二十八条规定的活动的，由风景名胜区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_71a5902281b4_38 := inBand 5000000 10000000
theorem rule_71a5902281b4_38 (fen : Nat) :
    check_71a5902281b4_38 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_71a5902281b4_38 4999999, check_71a5902281b4_38 5000000, check_71a5902281b4_38 10000000, check_71a5902281b4_38 10000001) =
    (false, true, true, false) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文
第十四条　电梯使用单位应当履行下列义务：
（一）在电梯投入使用前或者使用后三十日内向所在地市场监督管理部门办理使用登记，取得使用登记证书；电梯改造、修理或者使用单位变更等，按照规定需要办理变更登记的，应当向登记机关申请变更登记。
（二）在电梯检验合格有效期届满前一个月，按照安全技术规范要求向电梯检验检测机构提出定期检验申请。
（三）依法设置电梯安全管理机构或者配备专职安全管理人员。
（四）依法聘请电梯制造单位或者依法取得相应许可的单位，对电梯进行维护保养，安排安全管理人员现场监督并签字确认。
（五）开展电梯运行日常巡查，及时劝阻、制止非正常使用电梯的行为。
（六）在电梯显著位置张贴电梯使用标志、安全警示标志、应急救援电话、维护保养信息。
（七）保持电梯干净卫生，机房、井道、底坑干燥，网络信号和视频监控正常使用，视频监控数据保存时间不少于三十日。
（八）保持电梯紧急报警装置有效应答、应急救援通道畅通，按照电梯事故应急专项预案定期开展应急演练。
（九）按照一梯一档要求建立电梯选型配置、安装、改造、修理资料和日常管理台账、运行故障与事故记录等电梯安全技术档案，并在使用单位变更时完整移交相关档案。
（十）电梯出现故障或者事故隐患时立即停止使用，在电梯出入口设置显著的停用标志，采取必要的安全防护措施，并及时通知电梯维护保养单位。
（十一）法律、法规规定的其他义务。
日数余量 · 「三十日内」
-/
def check_ec22b26bd359_14 := remaining .day 30
theorem rule_ec22b26bd359_14 (used : Nat) :
    (∃ r : Int, check_ec22b26bd359_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ec22b26bd359_14 .day 29, check_ec22b26bd359_14 .day 30, check_ec22b26bd359_14 .day 31, check_ec22b26bd359_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文
第十五条　住宅小区物业服务企业除履行本条例第十四条规定的电梯使用单位的义务外，还应当履行下列义务：
（一）自签订电梯维护保养合同之日起十日内，将维护保养单位名称、维护保养人员联系方式等信息在小区显著位置公示。
（二）发现电梯存在事故隐患的，立即向业主委员会报告；未成立业主委员会的，立即向所在地乡镇人民政府、街道办事处或者社区行政事务管理中心报告。
（三）在退出物业管理前十日内，向业主委员会或者新选聘的物业服务企业完整移交电梯安全技术档案。
（四）法律、法规规定的其他义务。
日数余量 · 「自签订电梯维护保养合同之日起十日内」
-/
def check_ec22b26bd359_15 := remaining .day 10
theorem rule_ec22b26bd359_15 (used : Nat) :
    (∃ r : Int, check_ec22b26bd359_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_ec22b26bd359_15 .day 9, check_ec22b26bd359_15 .day 10, check_ec22b26bd359_15 .day 11, check_ec22b26bd359_15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文
第二十条　电梯检验检测机构应当履行下列义务：
（一）自接到定期检验申请之日起十个工作日内进行检验，检验后十个工作日内出具检验报告；检验合格的，核发电梯使用标志。
（二）发现电梯导轨支架预埋发生改变、机房控温设施不符合要求，或者出现渗水、墙体剥落、坍塌以及其他检验项目不合格、存在事故隐患的，应当书面告知电梯使用单位。
（三）发现电梯存在严重事故隐患的，应当及时告知相关单位，并立即向所在地市场监督管理部门报告。
（四）配合、协助市场监督管理部门的监督检查和事故调查工作。
（五）法律、法规规定的其他义务。
工作日数余量 · 「自接到定期检验申请之日起十个工作日内」
-/
def check_ec22b26bd359_20 := remaining .workday 10
theorem rule_ec22b26bd359_20 (used : Nat) :
    (∃ r : Int, check_ec22b26bd359_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ec22b26bd359_20 .workday 9, check_ec22b26bd359_20 .workday 10, check_ec22b26bd359_20 .workday 11, check_ec22b26bd359_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文
第二十九条　违反本条例第十四条第一项、第四项、第九项规定，电梯使用单位有下列情形之一的，由所在地市场监督管理部门责令限期改正；逾期未改正的，责令停止使用，处一万元以上十万元以下罚款：
（一）未依法办理使用登记的；
（二）未依法聘请电梯制造单位或者依法取得相应许可的单位对电梯进行维护保养的；
（三）未依法建立电梯安全技术档案或者安全技术档案不符合规定要求的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ec22b26bd359_29 := inBand 1000000 10000000
theorem rule_ec22b26bd359_29 (fen : Nat) :
    check_ec22b26bd359_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ec22b26bd359_29 999999, check_ec22b26bd359_29 1000000, check_ec22b26bd359_29 10000000, check_ec22b26bd359_29 10000001) =
    (false, true, true, false) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文
第三十条　违反本条例第十四条第三项规定，电梯使用单位未依法设置电梯安全管理机构或者配备专职安全管理人员的，由所在地市场监督管理部门责令限期改正；逾期未改正的，责令停止使用或者停产停业整顿，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ec22b26bd359_30 := inBand 2000000 10000000
theorem rule_ec22b26bd359_30 (fen : Nat) :
    check_ec22b26bd359_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ec22b26bd359_30 1999999, check_ec22b26bd359_30 2000000, check_ec22b26bd359_30 10000000, check_ec22b26bd359_30 10000001) =
    (false, true, true, false) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文
第三十二条　违反本条例第十八条第二项至第四项规定，电梯维护保养单位有下列情形之一的，由所在地市场监督管理部门责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得：
（一）发现电梯不符合安全技术规范、存在事故隐患，未及时书面告知电梯使用单位的；发现使用未经定期检验、检验不合格、已报停报废以及存在其他严重事故隐患的电梯，未及时向所在地市场监督管理部门报告的。
（二）未按要求建立维护保养记录档案并保存四年以上的。
（三）未按要求对电梯故障等情况及时详细记录的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ec22b26bd359_32 := inBand 1000000 10000000
theorem rule_ec22b26bd359_32 (fen : Nat) :
    check_ec22b26bd359_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ec22b26bd359_32 999999, check_ec22b26bd359_32 1000000, check_ec22b26bd359_32 10000000, check_ec22b26bd359_32 10000001) =
    (false, true, true, false) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文
第三十三条　违反本条例第二十条第三项规定，电梯检验检测机构发现电梯存在严重事故隐患未及时告知相关单位，并立即向所在地市场监督管理部门报告的，由所在地市场监督管理部门责令改正，对机构处五万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款；情节严重的，依法吊销机构资质和有关人员资格。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_ec22b26bd359_33 := inBand 5000000 20000000
theorem rule_ec22b26bd359_33 (fen : Nat) :
    check_ec22b26bd359_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_ec22b26bd359_33 4999999, check_ec22b26bd359_33 5000000, check_ec22b26bd359_33 20000000, check_ec22b26bd359_33 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
