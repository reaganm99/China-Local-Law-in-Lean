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

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文
第二十七条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_937947e8bcaf_27 := reached 20231101
theorem rule_937947e8bcaf_27 (d : Nat) (h : check_937947e8bcaf_27 d) (later : Nat) (le : d ≤ later) :
    check_937947e8bcaf_27 later := reached_later h le
example : ¬ check_937947e8bcaf_27 20231031 ∧ check_937947e8bcaf_27 20231101 := by
  unfold check_937947e8bcaf_27 reached
  decide

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文
第二十五条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_9fe9c63433b4_25 := reached 20240501
theorem rule_9fe9c63433b4_25 (d : Nat) (h : check_9fe9c63433b4_25 d) (later : Nat) (le : d ≤ later) :
    check_9fe9c63433b4_25 later := reached_later h le
example : ¬ check_9fe9c63433b4_25 20240430 ∧ check_9fe9c63433b4_25 20240501 := by
  unfold check_9fe9c63433b4_25 reached
  decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第十五条　住宅物业所在地的街道办事处、乡镇人民政府应当自收到召开首次业主大会会议的报告之日起三十日内，组织成立首次业主大会会议筹备组。
首次业主大会会议筹备组成员由业主代表，街道办事处、乡镇人民政府代表，社区党组织、居（村）民委员会代表和建设单位代表组成，业主代表人数不低于总人数的二分之一。
筹备组应当将成员名单和工作职责在物业服务区域内显著位置进行公示。业主对筹备组成员有异议的，由街道办事处、乡镇人民政府协调解决。
日数余量 · 「自收到召开首次业主大会会议的报告之日起三十日内」
-/
def check_704841aea4cf_15 := remaining .day 30
theorem rule_704841aea4cf_15 (used : Nat) :
    (∃ r : Int, check_704841aea4cf_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_704841aea4cf_15 .day 29, check_704841aea4cf_15 .day 30, check_704841aea4cf_15 .day 31, check_704841aea4cf_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第十六条　筹备组应当自成立之日起九十日内完成下列筹备工作，并组织业主召开首次业主大会会议：
（一）确定首次业主大会会议召开的时间、地点、内容和形式；
（二）确认业主身份、业主人数以及所拥有的专有部分面积；
（三）拟定管理规约、业主大会议事规则等草案；
（四）拟定业主委员会委员候选人条件和选举办法，确定候选人名单；
（五）确定首次业主大会会议的召开方案、表决规则；
（六）召开首次业主大会会议的其他筹备工作。
前款规定应当在首次业主大会会议召开十五日前在物业服务区域内显著位置公告，公告时间不少于七日。业主对公告内容有异议的，应当在公告期内向筹备组提出，筹备组应当记录，并在七日内答复。
筹备组完成筹备工作后，应当组织召开首次业主大会会议。逾期未能召开的，经街道办事处、乡镇人民政府同意，延期三十日。
筹备组在业主大会成立后解散。
日数余量 · 「自成立之日起九十日内」
-/
def check_704841aea4cf_16 := remaining .day 90
theorem rule_704841aea4cf_16 (used : Nat) :
    (∃ r : Int, check_704841aea4cf_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_704841aea4cf_16 .day 89, check_704841aea4cf_16 .day 90, check_704841aea4cf_16 .day 91, check_704841aea4cf_16 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第二十条　业主委员会由业主大会会议选举产生，由五至十三人单数组成，每届任期不超过五年，委员可以连选连任。业主委员会应当自选举产生之日起七日内召开首次会议，推选主任、副主任。
业主委员会任期内，委员出现空缺时，应当及时补足。业主委员会委员候补办法由业主大会决定或者在业主大会议事规则中规定。
鼓励业主中的党代表、人大代表、政协委员、社区支部委员、居（村）民委员会成员、退休党员等通过法定程序担任业主委员会委员。
日数余量 · 「自选举产生之日起七日内」
-/
def check_704841aea4cf_20 := remaining .day 7
theorem rule_704841aea4cf_20 (used : Nat) :
    (∃ r : Int, check_704841aea4cf_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_704841aea4cf_20 .day 6, check_704841aea4cf_20 .day 7, check_704841aea4cf_20 .day 8, check_704841aea4cf_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第二十一条　业主委员会应当自产生之日起三十日内，向住宅物业所在地的县（市、区）人民政府住房和城乡建设主管部门和街道办事处、乡镇人民政府备案，按规定提交相关材料。
业主委员会可以持备案证明，依法刻制、使用、管理印章和开立账户。
管理规约、业主大会议事规则修改，或者业主委员会委员更换的，业主委员会应当自变更之日起三十日内办理变更备案。
日数余量 · 「自产生之日起三十日内」
-/
def check_704841aea4cf_21 := remaining .day 30
theorem rule_704841aea4cf_21 (used : Nat) :
    (∃ r : Int, check_704841aea4cf_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_704841aea4cf_21 .day 29, check_704841aea4cf_21 .day 30, check_704841aea4cf_21 .day 31, check_704841aea4cf_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第二十三条　业主委员会应当建立信息公开制度，及时将下列信息在住宅物业服务区域的显著位置公示：
（一）业主委员会委员名单、职责分工；
（二）管理规约、业主大会议事规则；
（三）业主大会、业主委员会的决定；
（四）物业服务合同；
（五）业主大会、业主委员会工作经费收支情况；
（六）物业共有部分、共用设施设备的使用和收益情况；
（七）住宅专项维修资金的筹集、使用情况；
（八）其他应当向业主公示的资料和信息。
前款第一项内容应当长期公示，第二项至第八项内容公示时间不得少于九十日。前款规定的信息有变更的，业主委员会应当自变更之日起七日内公示。
业主委员会未按照规定公示相关资料和信息的，由街道办事处、乡镇人民政府责令其限期公示，并通告全体业主。
日数余量 · 「自变更之日起七日内」
-/
def check_704841aea4cf_23 := remaining .day 7
theorem rule_704841aea4cf_23 (used : Nat) :
    (∃ r : Int, check_704841aea4cf_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_704841aea4cf_23 .day 6, check_704841aea4cf_23 .day 7, check_704841aea4cf_23 .day 8, check_704841aea4cf_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第二十五条　业主委员会任期届满前九十日，应当召开业主大会会议进行换届选举。未按照规定进行新一届业主委员会选举的，由物业所在地街道办事处、乡镇人民政府督促其限期完成；逾期仍未进行换届选举的，由物业所在地街道办事处、乡镇人民政府组织换届选举。
业主委员会应当在任期届满之日起十日内，将其保管和使用的印章、资金、办公用房、物品和资料等移交新一届业主委员会。
业主委员会任期届满后，其组成人员委员资格终止。
日数余量 · 「十日内」
-/
def check_704841aea4cf_25 := remaining .day 10
theorem rule_704841aea4cf_25 (used : Nat) :
    (∃ r : Int, check_704841aea4cf_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_704841aea4cf_25 .day 9, check_704841aea4cf_25 .day 10, check_704841aea4cf_25 .day 11, check_704841aea4cf_25 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第二十六条　物业管理委员会作为临时机构，组织业主共同决定物业管理事项，代行业主委员会部分职责，并推动符合条件的物业服务区域成立业主大会、选举产生业主委员会。有下列情形之一的，街道办事处或者乡镇人民政府负责组建物业管理委员会：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件，但是确有困难未成立的；
（三）业主大会会议未能选举产生业主委员会的。
符合前款条件的，街道办事处或者乡镇人民政府应当对拟组建物业管理委员会事项进行公告，自公告之日起三十日内完成组建。
日数余量 · 「自公告之日起三十日内」
-/
def check_704841aea4cf_26 := remaining .day 30
theorem rule_704841aea4cf_26 (used : Nat) :
    (∃ r : Int, check_704841aea4cf_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_704841aea4cf_26 .day 29, check_704841aea4cf_26 .day 30, check_704841aea4cf_26 .day 31, check_704841aea4cf_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第三十二条　物业服务合同和项目负责人实行报备登记制度。
建设单位应当在签订前期物业服务合同之日起三十日内，向住宅物业所在地的县（市、区）住房和城乡建设主管部门申请前期物业服务合同和项目负责人报备登记。前期物业服务合同终止后，业主大会重新选聘物业服务人的，物业服务人应当自签订物业服务合同之日起三十日内，申请物业服务合同和项目负责人报备登记。项目负责人发生变动的，自变动之日起十五日内申请变更登记。
物业服务项目负责人应在完成报备登记后的二日内，将报备登记证明材料交至项目所属街道办事处、乡镇人民政府，接受属地监管。
日数余量 · 「自签订物业服务合同之日起三十日内」
-/
def check_704841aea4cf_32 := remaining .day 30
theorem rule_704841aea4cf_32 (used : Nat) :
    (∃ r : Int, check_704841aea4cf_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_704841aea4cf_32 .day 29, check_704841aea4cf_32 .day 30, check_704841aea4cf_32 .day 31, check_704841aea4cf_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第三十四条　物业服务人不得有下列行为：
（一）采取停止供水、供电、供气、供热，限制业主及其车辆出入等方式催交物业费；
（二）以业主拖欠物业费、不配合管理等理由，减少服务内容，降低服务质量；
（三）抬高、虚增、截留或者挪用、侵占住宅专项维修资金等其他费用；
（四）强行向业主、物业使用人指定特定服务企业或者推销商品；
（五）擅自改变绿地使用性质和人防工程用途或者结构；
（六）泄露业主、物业使用人信息或者将其用于与物业服务无关的活动；
（七）以不正当理由拒绝业主查看监控视频或者应当公开的资料，妨碍业主行使知情权；
（八）隐匿、转移、毁损有关财物和资料，以业主欠交物业费、对业主共同决定有异议等为由拒绝退出，阻挠新物业服务人进场；
（九）法律、法规禁止的，或者损害业主合法权益的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_704841aea4cf_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_704841aea4cf_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_704841aea4cf_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_704841aea4cf_34, and_assoc]
example : (check_704841aea4cf_34 false false false false false false false false false, check_704841aea4cf_34 false false false false false false false false true, check_704841aea4cf_34 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第五十四条　违反本条例规定，建设单位有下列情形之一的，由市或者县（市、区）人民政府有关住宅物业管理行政执法部门给予处罚：
（一）未通过招投标方式或者未经批准擅自采用协议方式选聘物业服务人的，责令限期改正，给予警告，可以并处十万元以下的罚款；
（二）不移交有关资料的，责令限期改正；逾期仍不移交的，给予通报，并处一万元以上十万元以下的罚款；
（三）在物业服务区域内不按照规定配置物业服务管理用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下的罚款。
任一情形 · 「违反本条例规定，建设单位有下列情形之一的，由市或者县（市、区）人民政府有关住宅物业管理行政执法部门给予处罚：」
-/
def check_704841aea4cf_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_704841aea4cf_54 (x1 x2 x3 : Bool) :
    check_704841aea4cf_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_704841aea4cf_54, and_assoc]
example : (check_704841aea4cf_54 false false false, check_704841aea4cf_54 false false true, check_704841aea4cf_54 true false false) =
    (false, true, true) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第五十五条　违反本条例规定，物业服务人有下列情形之一的，由市或者县（市、区）人民政府有关住宅物业管理行政执法部门给予处罚：
（一）物业服务人将其应当提供的全部物业服务转委托或者支解后分别转委托给第三人的，责令限期改正，处委托合同价款百分之三十以上百分之五十以下的罚款；给业主造成损失的，依法承担赔偿责任；
（二）采取停止供水、供电、供气、供热，限制业主及其车辆出入等方式催交物业费的，给予警告，并责令限期改正；逾期未改正的，处二千元以上一万元以下的罚款；
（三）未按规定在物业服务区域显著位置公布相关信息的，责令限期改正；逾期不改正的，给予通报，并处一千元以上五千元以下的罚款；
（四）物业服务合同终止后，不按规定移交有关资料的，责令限期改正；逾期仍不移交的，给予通报，并处一万元以上十万元以下的罚款；
（五）未经业主大会同意，擅自改变物业服务用房用途的，责令限期改正，给予警告，并处一万元以上十万元以下的罚款。
实施前款第一项、第五项行为有收益的，所得收益用于物业服务区域内物业共有部分、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_704841aea4cf_55 := inBand 200000 1000000
theorem rule_704841aea4cf_55 (fen : Nat) :
    check_704841aea4cf_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_704841aea4cf_55 199999, check_704841aea4cf_55 200000, check_704841aea4cf_55 1000000, check_704841aea4cf_55 1000001) =
    (false, true, true, false) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文
第六十条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_704841aea4cf_60 := reached 20250501
theorem rule_704841aea4cf_60 (d : Nat) (h : check_704841aea4cf_60 d) (later : Nat) (le : d ≤ later) :
    check_704841aea4cf_60 later := reached_later h le
example : ¬ check_704841aea4cf_60 20250430 ∧ check_704841aea4cf_60 20250501 := by
  unfold check_704841aea4cf_60 reached
  decide

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文
第三十五条　违反本条例规定，擅自改变建筑物配建停车设施和依规划独立建设的公共停车设施的用途的，由规划和自然资源管理部门责令限期改正，恢复原状，没收违法所得，并处改变面积每平方米五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_c0ab153d938a_35 := inBand 50000 100000
theorem rule_c0ab153d938a_35 (fen : Nat) :
    check_c0ab153d938a_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c0ab153d938a_35 49999, check_c0ab153d938a_35 50000, check_c0ab153d938a_35 100000, check_c0ab153d938a_35 100001) =
    (false, true, true, false) := by decide

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文
第三十六条　违反本条例规定，停车设施经营者未按照规定办理备案的，由城市管理部门责令限期办理备案手续；在规定的期限内仍未办理备案的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_c0ab153d938a_36 := inBand 200000 500000
theorem rule_c0ab153d938a_36 (fen : Nat) :
    check_c0ab153d938a_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_c0ab153d938a_36 199999, check_c0ab153d938a_36 200000, check_c0ab153d938a_36 500000, check_c0ab153d938a_36 500001) =
    (false, true, true, false) := by decide

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文
第三十八条　违反本条例规定，擅自在公共区域设置停车设施，或者设置地桩、地锁以及其他障碍物的，由城市管理部门责令改正，恢复原状，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_c0ab153d938a_38 := inBand 50000 100000
theorem rule_c0ab153d938a_38 (fen : Nat) :
    check_c0ab153d938a_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_c0ab153d938a_38 49999, check_c0ab153d938a_38 50000, check_c0ab153d938a_38 100000, check_c0ab153d938a_38 100001) =
    (false, true, true, false) := by decide

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文
第四十条　违反本条例规定，在公共通行区域互联网租赁车辆经营企业未按规定管理车辆停放的，由公安机关交通管理部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_c0ab153d938a_40 := inBand 1000000 3000000
theorem rule_c0ab153d938a_40 (fen : Nat) :
    check_c0ab153d938a_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c0ab153d938a_40 999999, check_c0ab153d938a_40 1000000, check_c0ab153d938a_40 3000000, check_c0ab153d938a_40 3000001) =
    (false, true, true, false) := by decide

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文
第四十三条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_c0ab153d938a_43 := reached 20230101
theorem rule_c0ab153d938a_43 (d : Nat) (h : check_c0ab153d938a_43 d) (later : Nat) (le : d ≤ later) :
    check_c0ab153d938a_43 later := reached_later h le
example : ¬ check_c0ab153d938a_43 20221231 ∧ check_c0ab153d938a_43 20230101 := by
  unfold check_c0ab153d938a_43 reached
  decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文
第二十六条　禁止下列损害古树名木的行为：
（一）在树上刻划、张贴或者悬挂物品；
（二）在施工等作业时借树木作为支撑物或者固定物；
（三）攀树、折枝、挖根摘采果实种子或者剥损树枝、树干、 树皮；
（四）距树冠垂直投影五米的范围内堆放物料、挖坑取土、
兴建临时设施建筑、倾倒有害污水、污物垃圾，动用明火或者排 放烟气；
（五）砍伐、转让买卖、擅自移植；
（六）其他损害古树名木正常生长的行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_b1187f136563_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_b1187f136563_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_b1187f136563_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_b1187f136563_26, and_assoc]
example : (check_b1187f136563_26 false false false false false false, check_b1187f136563_26 false false false false false true, check_b1187f136563_26 true false false false false false) =
    (false, true, true) := by decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文
第三十四条　违反本条例规定，砍伐、转让买卖、擅自移植
古树名木的，由市、县（市、区）人民政府古树名木主管部门责
令停止违法行为，没收违法砍伐或者转让买卖的古树名木和违法
所得，并按照下列规定处以罚款：
（一）砍伐、转让买卖一级古树或者名木的，每株处十万元
以上三十万元以下罚款；砍伐、转让买卖二级古树的，每株处五万元以上十万元以下罚款；砍伐、转让买卖三级古树的，每株处二万元以上五万元以下罚款。
（二）擅自移植一级古树或者名木的，每株处五万元以上十万元以下罚款；擅自移植二级古树的，每株处三万元以上五万元以下罚款；擅自移植三级古树的，每株处一万元以上三万元以下罚款；擅自移植古树名木造成死亡的，依照第一项规定处罚。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_b1187f136563_34 := inBand 10000000 30000000
theorem rule_b1187f136563_34 (fen : Nat) :
    check_b1187f136563_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_b1187f136563_34 9999999, check_b1187f136563_34 10000000, check_b1187f136563_34 30000000, check_b1187f136563_34 30000001) =
    (false, true, true, false) := by decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文
第三十五条　违反本条例规定，有下列行为之一的，由市、
县（市、区）人民政府古树名木主管部门责令停止违法行为，限
期恢复原状或者采取补救措施，并根据古树名木等级按照下列规 定处以罚款：
（一）攀树、折枝、挖根摘采果实种子或者剥损树枝、树干、
树皮的，处二千元以上一万元以下罚款；
（二）距树冠垂直投影五米的范围内堆放物料、 挖坑取土、
兴建临时设施建筑、倾倒有害污水、污物垃圾，动用明火或者排
放烟气的，处一千元以上五千元以下罚款；
（三）在树上刻划、张贴或者悬挂物品，在施工等作业时借
树木作为支撑物或者固定物以及其他损害古树名木正常生长的行为的，处五百元以上三千元以下罚款。
有前款违法行为造成古树名木死亡的，依照本条例第三十四 条第一项规定处罚。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b1187f136563_35 := inBand 200000 1000000
theorem rule_b1187f136563_35 (fen : Nat) :
    check_b1187f136563_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b1187f136563_35 199999, check_b1187f136563_35 200000, check_b1187f136563_35 1000000, check_b1187f136563_35 1000001) =
    (false, true, true, false) := by decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文
第三十六条　违反本条例规定，建设单位未采取避让或者保
护措施的，由市、县（市、区）人民政府古树名木主管部门责令
限期改正，并根据古树名木等级处二千元以上二万元以下罚款；
造成古树名木死亡的，依照本条例第三十四条第一项规定处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b1187f136563_36 := inBand 200000 2000000
theorem rule_b1187f136563_36 (fen : Nat) :
    check_b1187f136563_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b1187f136563_36 199999, check_b1187f136563_36 200000, check_b1187f136563_36 2000000, check_b1187f136563_36 2000001) =
    (false, true, true, false) := by decide

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文
第三十九条　本条例自 2021 年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_b1187f136563_39 := reached 20211001
theorem rule_b1187f136563_39 (d : Nat) (h : check_b1187f136563_39 d) (later : Nat) (le : d ≤ later) :
    check_b1187f136563_39 later := reached_later h le
example : ¬ check_b1187f136563_39 20210930 ∧ check_b1187f136563_39 20211001 := by
  unfold check_b1187f136563_39 reached
  decide

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文
第三十二条　违反本条例规定，擅自占用城市绿化用地或者改变绿地使用性质的，由城市绿化主管部门责令限期退还、恢复原状，可以并处一万元以上三万元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a7dab256e405_32 := inBand 1000000 3000000
theorem rule_a7dab256e405_32 (fen : Nat) :
    check_a7dab256e405_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a7dab256e405_32 999999, check_a7dab256e405_32 1000000, check_a7dab256e405_32 3000000, check_a7dab256e405_32 3000001) =
    (false, true, true, false) := by decide

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文
第三十三条　违反本条例规定，擅自砍伐、移植树木的，修剪城市道路树木的，由城市绿化主管部门责令停止侵害，并处每株一千元以上三千元以下罚款；造成损失的，应当承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
违反本条例规定，擅自砍伐、移植城市大树的，按照前款规定从重处罚。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_a7dab256e405_33 := inBand 100000 300000
theorem rule_a7dab256e405_33 (fen : Nat) :
    check_a7dab256e405_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_a7dab256e405_33 99999, check_a7dab256e405_33 100000, check_a7dab256e405_33 300000, check_a7dab256e405_33 300001) =
    (false, true, true, false) := by decide

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文
第三十四条　违反本条例规定，有下列行为之一的，由城市绿化主管部门责令停止侵害，可以并处罚款;造成损失的，应当负赔偿责任;应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚;构成犯罪的，依法追究刑事责任:
（一）损坏花坛、绿篱、草坪，攀折树木，剥刮树皮的，处一百元以上三百元以下罚款；
（二）在树上牵绳挂物、架设电线、悬挂广告、刻划钉钉的，处二百元以上五百元以下罚款；
（三）在绿地内移动座椅、果皮箱，攀登建筑和雕塑的，处五十元以上二百元以下罚款；
（四）在绿地内堆放物料、挖坑取土、开垦种植、倾倒垃圾渣土、燃烧物品、排放污水的，处损坏绿地面积每平方米一百元罚款；
（五）在绿地内停放车辆，放牧捕猎的，处二百元以上五百元以下罚款；
（六）在绿地内擅自搭建建筑物、构筑物和其他设施的，处五百元以上三千以下罚款；
（七）在绿地内未按指定地点摆摊设点，处五百元以上一千元以下罚款；情节严重的，可以提请市场监督管理部门吊销营业执照；
（八）损坏城市绿化设施的，按造价的一至二倍处以罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_a7dab256e405_34 := inBand 10000 30000
theorem rule_a7dab256e405_34 (fen : Nat) :
    check_a7dab256e405_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_a7dab256e405_34 9999, check_a7dab256e405_34 10000, check_a7dab256e405_34 30000, check_a7dab256e405_34 30001) =
    (false, true, true, false) := by decide

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文
第三十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_a7dab256e405_39 := reached 20230101
theorem rule_a7dab256e405_39 (d : Nat) (h : check_a7dab256e405_39 d) (later : Nat) (le : d ≤ later) :
    check_a7dab256e405_39 later := reached_later h le
example : ¬ check_a7dab256e405_39 20221231 ∧ check_a7dab256e405_39 20230101 := by
  unfold check_a7dab256e405_39 reached
  decide

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文
第十九条　本条例自 2021 年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_05e8330a2d58_19 := reached 20210101
theorem rule_05e8330a2d58_19 (d : Nat) (h : check_05e8330a2d58_19 d) (later : Nat) (le : d ≤ later) :
    check_05e8330a2d58_19 later := reached_later h le
example : ¬ check_05e8330a2d58_19 20201231 ∧ check_05e8330a2d58_19 20210101 := by
  unfold check_05e8330a2d58_19 reached
  decide

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文
第二十条　违反本条例规定，有关企业事业单位和其他生产经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由城市管理部门责令限期改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_b0b99f4349c8_20 := inBand 500000 5000000
theorem rule_b0b99f4349c8_20 (fen : Nat) :
    check_b0b99f4349c8_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b0b99f4349c8_20 499999, check_b0b99f4349c8_20 500000, check_b0b99f4349c8_20 5000000, check_b0b99f4349c8_20 5000001) =
    (false, true, true, false) := by decide

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文
第二十一条　违反本条例规定，在城市建成区内露天焚烧秸秆、树枝、落叶等产生烟尘污染物的，由城市管理部门责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_b0b99f4349c8_21 := inBand 50000 200000
theorem rule_b0b99f4349c8_21 (fen : Nat) :
    check_b0b99f4349c8_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b0b99f4349c8_21 49999, check_b0b99f4349c8_21 50000, check_b0b99f4349c8_21 200000, check_b0b99f4349c8_21 200001) =
    (false, true, true, false) := by decide

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文
第二十二条　违反本条例规定，在城市建成区内露天焚烧垃圾、油毡、橡胶、塑料、皮革、沥青的，由城市管理部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b0b99f4349c8_22 := inBand 1000000 10000000
theorem rule_b0b99f4349c8_22 (fen : Nat) :
    check_b0b99f4349c8_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b0b99f4349c8_22 999999, check_b0b99f4349c8_22 1000000, check_b0b99f4349c8_22 10000000, check_b0b99f4349c8_22 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文
第二十三条　违反本条例规定，在政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def check_b0b99f4349c8_23 := inBand 50000 2000000
theorem rule_b0b99f4349c8_23 (fen : Nat) :
    check_b0b99f4349c8_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_b0b99f4349c8_23 49999, check_b0b99f4349c8_23 50000, check_b0b99f4349c8_23 2000000, check_b0b99f4349c8_23 2000001) =
    (false, true, true, false) := by decide

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文
第二十四条　违反本条例规定，在人民政府禁止的时段和区域内燃放烟花爆竹的，由公安机关责令停止燃放，并处一百元以上二百元以下罚款；情节严重的或者在重污染天气预警期间燃放烟花爆竹的，处二百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_b0b99f4349c8_24 := inBand 10000 20000
theorem rule_b0b99f4349c8_24 (fen : Nat) :
    check_b0b99f4349c8_24 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_b0b99f4349c8_24 9999, check_b0b99f4349c8_24 10000, check_b0b99f4349c8_24 20000, check_b0b99f4349c8_24 20001) =
    (false, true, true, false) := by decide

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文
第二十三条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_f4bb120028fc_23 := reached 20250901
theorem rule_f4bb120028fc_23 (d : Nat) (h : check_f4bb120028fc_23 d) (later : Nat) (le : d ≤ later) :
    check_f4bb120028fc_23 later := reached_later h le
example : ¬ check_f4bb120028fc_23 20250831 ∧ check_f4bb120028fc_23 20250901 := by
  unfold check_f4bb120028fc_23 reached
  decide

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文
第十六条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_7909668449e0_16 := reached 20251001
theorem rule_7909668449e0_16 (d : Nat) (h : check_7909668449e0_16 d) (later : Nat) (le : d ≤ later) :
    check_7909668449e0_16 later := reached_later h le
example : ¬ check_7909668449e0_16 20250930 ∧ check_7909668449e0_16 20251001 := by
  unfold check_7909668449e0_16 reached
  decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第三十条　违反本条例第十六条规定，拒不接受现场检查或者被检查时弄虚作假的，由市、县（市、区）负有扬尘污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_c3575f281dbf_30 := inBand 2000000 20000000
theorem rule_c3575f281dbf_30 (fen : Nat) :
    check_c3575f281dbf_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_c3575f281dbf_30 1999999, check_c3575f281dbf_30 2000000, check_c3575f281dbf_30 20000000, check_c3575f281dbf_30 20000001) =
    (false, true, true, false) := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第三十一条　违反本条例第二十一条所列行为规定之一的，由市、县（市、区）住房和城乡建设主管部门责令限期改正，处一万元以上五万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_c3575f281dbf_31 := inBand 1000000 5000000
theorem rule_c3575f281dbf_31 (fen : Nat) :
    check_c3575f281dbf_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c3575f281dbf_31 999999, check_c3575f281dbf_31 1000000, check_c3575f281dbf_31 5000000, check_c3575f281dbf_31 5000001) =
    (false, true, true, false) := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第三十二条　违反本条例第二十二条所列行为规定之一的，由市、县（市、区）住房和城乡建设主管部门责令限期改正，可以处一万元以上三万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_c3575f281dbf_32 := inBand 1000000 3000000
theorem rule_c3575f281dbf_32 (fen : Nat) :
    check_c3575f281dbf_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_c3575f281dbf_32 999999, check_c3575f281dbf_32 1000000, check_c3575f281dbf_32 3000000, check_c3575f281dbf_32 3000001) =
    (false, true, true, false) := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第三十三条　违反本条例第二十三条所列行为规定之一的，由市、县（市、区）住房和城乡建设主管部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c3575f281dbf_33 := inBand 1000000 10000000
theorem rule_c3575f281dbf_33 (fen : Nat) :
    check_c3575f281dbf_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c3575f281dbf_33 999999, check_c3575f281dbf_33 1000000, check_c3575f281dbf_33 10000000, check_c3575f281dbf_33 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第三十五条　违反本条例规定，运输煤碳、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆未采取密封或者其他措施防止物料遗撒的，由市、县（市、区）交通运输主管部门责令改正，对承运人处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c3575f281dbf_35 := inBand 200000 2000000
theorem rule_c3575f281dbf_35 (fen : Nat) :
    check_c3575f281dbf_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c3575f281dbf_35 199999, check_c3575f281dbf_35 200000, check_c3575f281dbf_35 2000000, check_c3575f281dbf_35 2000001) =
    (false, true, true, false) := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第三十六条　违反本条例第二十六条规定，物料堆放场所、预拌混凝土生产场所未按要求采取扬尘污染防治措施的，由市、县（市、区）环境保护主管部门对物料堆放场所责任单位责令改正，处一万元以上十万元以下罚款；对预拌混凝土生产场所责任单位责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c3575f281dbf_36 := inBand 1000000 10000000
theorem rule_c3575f281dbf_36 (fen : Nat) :
    check_c3575f281dbf_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c3575f281dbf_36 999999, check_c3575f281dbf_36 1000000, check_c3575f281dbf_36 10000000, check_c3575f281dbf_36 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第三十七条　违反本条例第二十八条规定，矿山企业未采取清扫、洒水等除尘防尘抑尘措施的，由市、县（市、区）环境保护主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c3575f281dbf_37 := inBand 1000000 10000000
theorem rule_c3575f281dbf_37 (fen : Nat) :
    check_c3575f281dbf_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c3575f281dbf_37 999999, check_c3575f281dbf_37 1000000, check_c3575f281dbf_37 10000000, check_c3575f281dbf_37 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第三十九条　违反本条例规定，未按照规定安装、使用大气污染物排放自动监测设备或者未按照规定与环境保护主管部门的监控设备联网，并保证监测设备正常运行的，由市、县（市、区）环境保护主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_c3575f281dbf_39 := inBand 2000000 20000000
theorem rule_c3575f281dbf_39 (fen : Nat) :
    check_c3575f281dbf_39 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_c3575f281dbf_39 1999999, check_c3575f281dbf_39 2000000, check_c3575f281dbf_39 20000000, check_c3575f281dbf_39 20000001) =
    (false, true, true, false) := by decide

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文
第四十二条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_c3575f281dbf_42 := reached 20180101
theorem rule_c3575f281dbf_42 (d : Nat) (h : check_c3575f281dbf_42 d) (later : Nat) (le : d ≤ later) :
    check_c3575f281dbf_42 later := reached_later h le
example : ¬ check_c3575f281dbf_42 20171231 ∧ check_c3575f281dbf_42 20180101 := by
  unfold check_c3575f281dbf_42 reached
  decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文
第二十五条　违反本条例规定，供水、供电、供气、供热单位为违法建设工程提供相关服务或者未按要求停止提供服务的，由规划主管部门责令改正；逾期不改正的，处一万元以上五万元以下罚款。其他单位和个人向违法建设提供水、电接驳的，由规划主管部门处二千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_100b8614b602_25 := inBand 1000000 5000000
theorem rule_100b8614b602_25 (fen : Nat) :
    check_100b8614b602_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_100b8614b602_25 999999, check_100b8614b602_25 1000000, check_100b8614b602_25 5000000, check_100b8614b602_25 5000001) =
    (false, true, true, false) := by decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文
第二十六条　违反本条例规定，建设工程设计、施工、监理单位承揽违法建设工程设计、施工作业或者监理业务的，由住房和城乡建设主管部门责令停止违法行为，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_100b8614b602_26 := inBand 1000000 10000000
theorem rule_100b8614b602_26 (fen : Nat) :
    check_100b8614b602_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_100b8614b602_26 999999, check_100b8614b602_26 1000000, check_100b8614b602_26 10000000, check_100b8614b602_26 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文
第二十七条　违反本条例规定，商品混凝土供应企业向认定的违法建设工程供应混凝土的，由规划主管部门责令停止违法行为，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_100b8614b602_27 := inBand 2000000 10000000
theorem rule_100b8614b602_27 (fen : Nat) :
    check_100b8614b602_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_100b8614b602_27 1999999, check_100b8614b602_27 2000000, check_100b8614b602_27 10000000, check_100b8614b602_27 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文
第三十一条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_100b8614b602_31 := reached 20230501
theorem rule_100b8614b602_31 (d : Nat) (h : check_100b8614b602_31 d) (later : Nat) (le : d ≤ later) :
    check_100b8614b602_31 later := reached_later h le
example : ¬ check_100b8614b602_31 20230430 ∧ check_100b8614b602_31 20230501 := by
  unfold check_100b8614b602_31 reached
  decide

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文
第四十四条　违反本条例规定，在公共场所组织集会、娱乐、广场舞等活动，使用高音喇叭或者采用其他发出高噪声的方法从事经营活动，制造噪声干扰他人正常生活的，由公安机关给予警告,可以并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_bc072e6bf9dd_44 := inBand 20000 50000
theorem rule_bc072e6bf9dd_44 (fen : Nat) :
    check_bc072e6bf9dd_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_bc072e6bf9dd_44 19999, check_bc072e6bf9dd_44 20000, check_bc072e6bf9dd_44 50000, check_bc072e6bf9dd_44 50001) =
    (false, true, true, false) := by decide

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文
第四十五条　违反本条例规定，在城镇道路、建筑物、构筑物、树木、市政及其他设施上涂写、刻画，擅自张贴广告、墙报、标语和海报等宣传品的，由城市管理部门或者政府确定的主管部门给予警告，并责令改正或者限期清理；拒不改正或者清理的，对单位处一千元以上五千元以下罚款，对个人处一百元以上二百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_bc072e6bf9dd_45 := inBand 100000 500000
theorem rule_bc072e6bf9dd_45 (fen : Nat) :
    check_bc072e6bf9dd_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_bc072e6bf9dd_45 99999, check_bc072e6bf9dd_45 100000, check_bc072e6bf9dd_45 500000, check_bc072e6bf9dd_45 500001) =
    (false, true, true, false) := by decide

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文
第四十七条　违反本条例规定，在公共场所随地吐痰的，由城市管理部门或者其依法委托的单位责令清除痰渍，并可以给予警告；拒不清除的，可以按照下列规定予以处罚：
（一）在室外公共场所随地吐痰的，处一百元以上二百元以下罚款；
（二）在室内公共场所随地吐痰的，处二百元以上三百元以下罚款；
（三）在公共交通工具、电梯轿厢等公共密闭空间内随地吐痰的，处三百元以上五百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_bc072e6bf9dd_47 := inBand 10000 20000
theorem rule_bc072e6bf9dd_47 (fen : Nat) :
    check_bc072e6bf9dd_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_bc072e6bf9dd_47 9999, check_bc072e6bf9dd_47 10000, check_bc072e6bf9dd_47 20000, check_bc072e6bf9dd_47 20001) =
    (false, true, true, false) := by decide

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文
第五十条　违反本条例规定，露天焚烧秸秆、落叶等产生烟尘污染物质的，由政府确定的主管部门责令改正，并可以处五百元以上二千元以下罚款。
违反本条例规定，在政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由政府确定的主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_bc072e6bf9dd_50 := inBand 50000 200000
theorem rule_bc072e6bf9dd_50 (fen : Nat) :
    check_bc072e6bf9dd_50 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_bc072e6bf9dd_50 49999, check_bc072e6bf9dd_50 50000, check_bc072e6bf9dd_50 200000, check_bc072e6bf9dd_50 200001) =
    (false, true, true, false) := by decide

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文
第五十二条　违反本条例规定，在城市建成区范围内饲养烈性犬只、大型犬只的，由公安机关没收犬只，对养犬单位并处二千元以上五千元以下罚款，对养犬人并处二百元以上二千元以下罚款。
违反本条例规定，饲养犬只干扰他人正常生活的，由公安机关给予警告；警告后不改正的，或者放任犬只恐吓他人的，由公安机关处二百元以上五百元以下罚款；驱使犬只伤害他人的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚;构成犯罪的，依法追究刑事责任。
违反本条例规定，在城市建成区范围内携带犬只外出，未由完全民事行为能力人用牵引带牵领或者装入笼内的，由公安机关或者政府确定的主管部门责令改正，拒不改正的，处五十元以上二百元以下罚款。
违反本条例规定，在城市建成区范围内携带犬只外出，未即时清理犬只排泄粪便的，由城市管理部门责令清理，拒不清理的，处五十元以上二百元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_bc072e6bf9dd_52 := inBand 200000 500000
theorem rule_bc072e6bf9dd_52 (fen : Nat) :
    check_bc072e6bf9dd_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_bc072e6bf9dd_52 199999, check_bc072e6bf9dd_52 200000, check_bc072e6bf9dd_52 500000, check_bc072e6bf9dd_52 500001) =
    (false, true, true, false) := by decide

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文
第五十四条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_bc072e6bf9dd_54 := reached 20211001
theorem rule_bc072e6bf9dd_54 (d : Nat) (h : check_bc072e6bf9dd_54 d) (later : Nat) (le : d ≤ later) :
    check_bc072e6bf9dd_54 later := reached_later h le
example : ¬ check_bc072e6bf9dd_54 20210930 ∧ check_bc072e6bf9dd_54 20211001 := by
  unfold check_bc072e6bf9dd_54 reached
  decide

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文
第三十三条　本条例自2018年11月1日起施行。
施行日 · 「本条例自2018年11月1日起施行。」
-/
def check_5b4100ec8d2b_33 := reached 20181101
theorem rule_5b4100ec8d2b_33 (d : Nat) (h : check_5b4100ec8d2b_33 d) (later : Nat) (le : d ≤ later) :
    check_5b4100ec8d2b_33 later := reached_later h le
example : ¬ check_5b4100ec8d2b_33 20181031 ∧ check_5b4100ec8d2b_33 20181101 := by
  unfold check_5b4100ec8d2b_33 reached
  decide

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文
第十三条　村民自建房用作经营场所有下列情形之一的，房屋所有权人应当向有资质的鉴定机构进行房屋质量安全技术鉴定：
（一）房屋达到或者超过合理使用年限继续使用；
（二）房屋承重构件出现结构裂缝、变形、腐蚀等结构损失；
（三）房屋出现地基不均匀沉降，导致房屋倾斜或者承重结构受损；
（四）因火灾、爆炸、垮塌等突发事件或者地震、洪水、大风等自然灾害造成房屋出现裂缝、变形、不均匀沉降等损坏情形；
（五）其他可能危及房屋质量安全的情形。
任一情形 · 「村民自建房用作经营场所有下列情形之一的，房屋所有权人应当向有资质的鉴定机构进行房屋质量安全技术鉴定：」
-/
def check_5dbc1ac5490f_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_5dbc1ac5490f_13 (x1 x2 x3 x4 x5 : Bool) :
    check_5dbc1ac5490f_13 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_5dbc1ac5490f_13, and_assoc]
example : (check_5dbc1ac5490f_13 false false false false false, check_5dbc1ac5490f_13 false false false false true, check_5dbc1ac5490f_13 true false false false false) =
    (false, true, true) := by decide

/- 《吕梁市村民自建房用作经营场所质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd39cf3f35870
原文
第十八条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_5dbc1ac5490f_18 := reached 20220301
theorem rule_5dbc1ac5490f_18 (d : Nat) (h : check_5dbc1ac5490f_18 d) (later : Nat) (le : d ≤ later) :
    check_5dbc1ac5490f_18 later := reached_later h le
example : ¬ check_5dbc1ac5490f_18 20220228 ∧ check_5dbc1ac5490f_18 20220301 := by
  unfold check_5dbc1ac5490f_18 reached
  decide

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文
第十一条　一级保护区为柳林县下白霜至康家沟三川河河谷段，属于重点保护区。
上述区域内，禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）擅自挖泉、截流、引水；
（三）将不同含水层的地下水混合开采；
（四）新开凿用于农村生活饮用水以外的岩溶水井；
（五）矿井直接排放岩溶水；
（六）倾倒、排放工业废渣和城市生活垃圾、污水及其他废弃物；
（七）衬砌封闭河道底板；
（八）在泉水出露带进行采煤、开矿、开山采石和兴建地下工程。
禁止行为 · 「上述区域内，禁止下列行为：」
-/
def check_df5ebb7a5476_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_df5ebb7a5476_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_df5ebb7a5476_11 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_df5ebb7a5476_11, and_assoc]
example : (check_df5ebb7a5476_11 false false false false false false false false, check_df5ebb7a5476_11 false false false false false false false true, check_df5ebb7a5476_11 true false false false false false false false) =
    (false, true, true) := by decide

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文
第二十二条　有下列情形之一，原审批机关可以对取水许可水量予以核减：
（一）严重超采地下水的；
（二）水井分布过密的；
（三）发生特大干旱的；
（四）有替代水源的；
（五）影响柳林泉域水资源保护的其他情形。
任一情形 · 「有下列情形之一，原审批机关可以对取水许可水量予以核减：」
-/
def check_df5ebb7a5476_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_df5ebb7a5476_22 (x1 x2 x3 x4 x5 : Bool) :
    check_df5ebb7a5476_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_df5ebb7a5476_22, and_assoc]
example : (check_df5ebb7a5476_22 false false false false false, check_df5ebb7a5476_22 false false false false true, check_df5ebb7a5476_22 true false false false false) =
    (false, true, true) := by decide

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文
第二十九条　违反本条例规定，有下列情形之一的，由水行政主管部门责令停止违法行为，限期采取补救措施，赔偿损失，并可处五千元以上五万元以下的罚款：
（一）擅自挖泉、截流、引水的；
（二）将不同含水层的地下水混合开采的；
（三）擅自将勘探孔变更为水源井的；
（四）在泉水出露带进行采煤、开矿、开山采石和兴建地下工程的。
任一情形 · 「违反本条例规定，有下列情形之一的，由水行政主管部门责令停止违法行为，限期采取补救措施，赔偿损失，并可处五千元以上五万元以下的罚款：」
-/
def check_df5ebb7a5476_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_df5ebb7a5476_29 (x1 x2 x3 x4 : Bool) :
    check_df5ebb7a5476_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_df5ebb7a5476_29, and_assoc]
example : (check_df5ebb7a5476_29 false false false false, check_df5ebb7a5476_29 false false false true, check_df5ebb7a5476_29 true false false false) =
    (false, true, true) := by decide

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文
第三十一条　违反本条例第二十条和第二十一条第一款规定的，由水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款；情节严重的，吊销其取水许可证；给他人造成妨碍或者损失的，应当排除妨碍、赔偿损失。
违反本条例第二十一条第二款规定的，由水行政主管部门责令停止违法行为，可并处五千元以上三万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_df5ebb7a5476_31 := inBand 2000000 10000000
theorem rule_df5ebb7a5476_31 (fen : Nat) :
    check_df5ebb7a5476_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_df5ebb7a5476_31 1999999, check_df5ebb7a5476_31 2000000, check_df5ebb7a5476_31 10000000, check_df5ebb7a5476_31 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文
第三十五条　本条例自2017年3月1日起施行。
施行日 · 「本条例自2017年3月1日起施行。」
-/
def check_df5ebb7a5476_35 := reached 20170301
theorem rule_df5ebb7a5476_35 (d : Nat) (h : check_df5ebb7a5476_35 d) (later : Nat) (le : d ≤ later) :
    check_df5ebb7a5476_35 later := reached_later h le
example : ¬ check_df5ebb7a5476_35 20170228 ∧ check_df5ebb7a5476_35 20170301 := by
  unfold check_df5ebb7a5476_35 reached
  decide

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文
第十四条　在准保护区内禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建增加排污量的建设项目；
（三）建设易溶性、有毒有害废弃物暂存和转运站；
（四）从事采砂、毁林等活动。
禁止行为 · 「在准保护区内禁止下列行为：」
-/
def check_d1f860fe7ac5_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d1f860fe7ac5_14 (x1 x2 x3 x4 : Bool) :
    check_d1f860fe7ac5_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d1f860fe7ac5_14, and_assoc]
example : (check_d1f860fe7ac5_14 false false false false, check_d1f860fe7ac5_14 false false false true, check_d1f860fe7ac5_14 true false false false) =
    (false, true, true) := by decide

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文
第二十七条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
在一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
在二级保护区内新建、改建、扩建排放污染物的建设项目；
在准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_d1f860fe7ac5_27 := inBand 10000000 50000000
theorem rule_d1f860fe7ac5_27 (fen : Nat) :
    check_d1f860fe7ac5_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d1f860fe7ac5_27 9999999, check_d1f860fe7ac5_27 10000000, check_d1f860fe7ac5_27 50000000, check_d1f860fe7ac5_27 50000001) =
    (false, true, true, false) := by decide

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文
第二十八条　违反本条例规定，在饮用水水源准保护区建设易溶性、有毒有害废弃物暂存和转运站，或者在饮用水水源二级保护区内有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款：
（一）处置城镇生活垃圾；
（二）建设未采取防渗漏措施的城镇生活垃圾转运站；
（三）建设易溶性、有毒有害废弃物暂存和转运站，或者化工原料、危险化学品、矿物油类及有毒有害矿产品的堆放场所。
有前款第二、三项情形之一的，还应当报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_d1f860fe7ac5_28 := inBand 10000000 50000000
theorem rule_d1f860fe7ac5_28 (fen : Nat) :
    check_d1f860fe7ac5_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_d1f860fe7ac5_28 9999999, check_d1f860fe7ac5_28 10000000, check_d1f860fe7ac5_28 50000000, check_d1f860fe7ac5_28 50000001) =
    (false, true, true, false) := by decide

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文
第二十九条　在一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_d1f860fe7ac5_29 := inBand 2000000 10000000
theorem rule_d1f860fe7ac5_29 (fen : Nat) :
    check_d1f860fe7ac5_29 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_d1f860fe7ac5_29 1999999, check_d1f860fe7ac5_29 2000000, check_d1f860fe7ac5_29 10000000, check_d1f860fe7ac5_29 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文
第三十二条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_d1f860fe7ac5_32 := reached 20200101
theorem rule_d1f860fe7ac5_32 (d : Nat) (h : check_d1f860fe7ac5_32 d) (later : Nat) (le : d ≤ later) :
    check_d1f860fe7ac5_32 later := reached_later h le
example : ¬ check_d1f860fe7ac5_32 20191231 ∧ check_d1f860fe7ac5_32 20200101 := by
  unfold check_d1f860fe7ac5_32 reached
  decide

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文
第三十八条　违反本条例规定，在禁止开垦坡度以上陡坡地开垦种植农作物的，由市、县（市、区）人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦面积，可以对个人处每平方米二元以上二十元以下罚款、对单位处每平方米十元以上一百元以下罚款。
罚款区间 · 「二元以上二十元以下罚款」
-/
def check_c433522ff25f_38 := inBand 200 2000
theorem rule_c433522ff25f_38 (fen : Nat) :
    check_c433522ff25f_38 fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 1800 :=
  offset_iff 200 2000 fen (by decide)
example : (check_c433522ff25f_38 199, check_c433522ff25f_38 200, check_c433522ff25f_38 2000, check_c433522ff25f_38 2001) =
    (false, true, true, false) := by decide

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文
第三十九条　违反本条例规定，损坏淤地坝的，由市、县（市、区）人民政府水行政主管部门责令停止违法行为，限期治理或者采取补救措施，并按照下列情形予以处罚：
（一）损坏小型坝，造成坝体等主体工程损毁，失去原有功能；损坏中型坝，造成安全隐患，影响工程安全运行或者功能正常发挥，处十万元以上二十万元以下罚款。
（二）损坏中型坝，造成坝体、放水建筑物或者溢洪建筑物任一枢纽组成损毁，失去原有功能；损坏骨干坝，造成安全隐患，影响工程安全运行或者功能正常发挥，处二十万元以上五十万元以下罚款。
（三）损坏骨干坝，造成坝体、放水建筑物或者溢洪建筑物任一枢纽组成损毁，失去原有功能，处五十万元以上一百万元以下罚款。
逾期不治理或者不采取补救措施的，依照《中华人民共和国黄河保护法》第一百一十条的规定处理。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_c433522ff25f_39 := inBand 10000000 20000000
theorem rule_c433522ff25f_39 (fen : Nat) :
    check_c433522ff25f_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_c433522ff25f_39 9999999, check_c433522ff25f_39 10000000, check_c433522ff25f_39 20000000, check_c433522ff25f_39 20000001) =
    (false, true, true, false) := by decide

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文
第四十条　违反本条例规定，擅自占用淤地坝的，由市、县（市、区）人民政府水行政主管部门责令停止违法行为，限期治理或者采取补救措施，并按照下列情形予以处罚：
（一）擅自占用小型坝，导致其失去原有功能；侵占中型坝库容或者在其管理和保护范围内违规开发、建设固定建筑物等，危害工程安全运行，处十万元以上二十万元以下罚款。
（二）侵占骨干坝库容或者在其管理和保护范围内违规开发、建设固定建筑物等，危害工程安全运行，处二十万元以上五十万元以下罚款。
逾期不治理或者不采取补救措施的，依照《中华人民共和国黄河保护法》第一百一十条的规定处理。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_c433522ff25f_40 := inBand 10000000 20000000
theorem rule_c433522ff25f_40 (fen : Nat) :
    check_c433522ff25f_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_c433522ff25f_40 9999999, check_c433522ff25f_40 10000000, check_c433522ff25f_40 20000000, check_c433522ff25f_40 20000001) =
    (false, true, true, false) := by decide

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文
第二十四条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令限期改正，并处二万元以上二十万元以下罚款；逾期不改正的，责令停产整治：
（一）未按照规定对所排放的水污染物自行监测，或者未保存原始监测记录；
（二）未按照规定安装水污染物排放自动监测设备，未按照规定与生态环境主管部门的监控设备联网，或者未保证监测设备正常运行；
（三）未按照规定对有毒有害水污染物的排污口和周边环境进行监测，或者未公开有毒有害水污染物信息。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_f9920f949fbf_24 := inBand 2000000 20000000
theorem rule_f9920f949fbf_24 (fen : Nat) :
    check_f9920f949fbf_24 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_f9920f949fbf_24 1999999, check_f9920f949fbf_24 2000000, check_f9920f949fbf_24 20000000, check_f9920f949fbf_24 20000001) =
    (false, true, true, false) := by decide

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文
第二十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
未依法取得排污许可证排放水污染物；
超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物；
利用渗井、渗坑、裂隙、溶洞私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物；
未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_f9920f949fbf_25 := inBand 10000000 100000000
theorem rule_f9920f949fbf_25 (fen : Nat) :
    check_f9920f949fbf_25 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_f9920f949fbf_25 9999999, check_f9920f949fbf_25 10000000, check_f9920f949fbf_25 100000000, check_f9920f949fbf_25 100000001) =
    (false, true, true, false) := by decide

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文
第二十七条　生态环境主管部门和其他负有监督管理职责的部门及其工作人员在水污染防治工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违法作出行政许可决定或者办理批准文件；
（二）接到对污染水环境行为的举报，不依法查处或者泄露举报人信息；
（三）违反规定不公开水环境相关信息；
（四）其他滥用职权、玩忽职守、徇私舞弊行为。
任一情形 · 「生态环境主管部门和其他负有监督管理职责的部门及其工作人员在水污染防治工作中，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_f9920f949fbf_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f9920f949fbf_27 (x1 x2 x3 x4 : Bool) :
    check_f9920f949fbf_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f9920f949fbf_27, and_assoc]
example : (check_f9920f949fbf_27 false false false false, check_f9920f949fbf_27 false false false true, check_f9920f949fbf_27 true false false false) =
    (false, true, true) := by decide

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文
第二十八条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_f9920f949fbf_28 := reached 20200101
theorem rule_f9920f949fbf_28 (d : Nat) (h : check_f9920f949fbf_28 d) (later : Nat) (le : d ≤ later) :
    check_f9920f949fbf_28 later := reached_later h le
example : ¬ check_f9920f949fbf_28 20191231 ∧ check_f9920f949fbf_28 20200101 := by
  unfold check_f9920f949fbf_28 reached
  decide

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文
第四十一条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_18b4a453138b_41 := reached 20201001
theorem rule_18b4a453138b_41 (d : Nat) (h : check_18b4a453138b_41 d) (later : Nat) (le : d ≤ later) :
    check_18b4a453138b_41 later := reached_later h le
example : ¬ check_18b4a453138b_41 20200930 ∧ check_18b4a453138b_41 20201001 := by
  unfold check_18b4a453138b_41 reached
  decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第十五条　电动自行车所有人应当按照下列规定期限，向公安机关交通管理部门申请注册登记，逾期未注册登记的不得上道路行驶：
（一）本条例施行后购置的电动自行车，自购买之日起三十日内申请注册登记；
（二）本条例施行前购置的电动自行车，自本条例施行之日起六个月内申请注册登记；
（三）本条例施行前购置的不符合国家标准的电动自行车，自本条例施行之日起六个月内申请办理临时号牌和临时行驶证，自2024年1月1日起不得上道路行驶，国家有相关规定的从其规定。
电动自行车实行免费注册登记，所需经费纳入同级财政预算。
日数余量 · 「自购买之日起三十日内」
-/
def check_a5576143d476_15 := remaining .day 30
theorem rule_a5576143d476_15 (used : Nat) :
    (∃ r : Int, check_a5576143d476_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a5576143d476_15 .day 29, check_a5576143d476_15 .day 30, check_a5576143d476_15 .day 31, check_a5576143d476_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第二十五条　驾驶电动自行车，不得有下列行为：
（一）不按交通信号指示通行、逆向行驶、超速行驶，不服从交通警察指挥或者交通协管员引导；
（二）饮酒、醉酒或者服用国家管制的精神药品以及麻醉药品后驾驶；
（三）手离车把、手中持物、接听浏览通讯设备或者在车把上悬挂物品；
（四）牵引动物；
（五）违反限制通行、禁止通行或者交通管制规定；
（六）法律法规禁止的其他行为。
禁止行为 · 「驾驶电动自行车，不得有下列行为：」
-/
def check_a5576143d476_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_a5576143d476_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a5576143d476_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_a5576143d476_25, and_assoc]
example : (check_a5576143d476_25 false false false false false false, check_a5576143d476_25 false false false false false true, check_a5576143d476_25 true false false false false false) =
    (false, true, true) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第三十八条　电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处警告或者三十元罚款：
（一）有非机动车道不在非机动车道行驶或者没有非机动车道不靠车行道右侧行驶；
（二）驾驶时牵引动物。
任一情形 · 「电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处警告或者三十元罚款：」
-/
def check_a5576143d476_38 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a5576143d476_38 (x1 x2 : Bool) :
    check_a5576143d476_38 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a5576143d476_38]
example : (check_a5576143d476_38 false false, check_a5576143d476_38 false true, check_a5576143d476_38 true false) =
    (false, true, true) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第四十条　电动自行车驾驶人、乘坐人未佩戴安全头盔的，由公安机关交通管理部门处警告或者二十元罚款。
互联网电动自行车租赁企业未配备安全头盔的，由公安机关交通管理部门责令改正，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_a5576143d476_40 := inBand 200000 2000000
theorem rule_a5576143d476_40 (fen : Nat) :
    check_a5576143d476_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_a5576143d476_40 199999, check_a5576143d476_40 200000, check_a5576143d476_40 2000000, check_a5576143d476_40 2000001) =
    (false, true, true, false) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第四十一条　互联网租赁电动自行车停放影响行人和车辆正常通行的，公安机关交通管理部门应当责令互联网租赁电动自行车经营企业改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_a5576143d476_41 := inBand 1000000 3000000
theorem rule_a5576143d476_41 (fen : Nat) :
    check_a5576143d476_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_a5576143d476_41 999999, check_a5576143d476_41 1000000, check_a5576143d476_41 3000000, check_a5576143d476_41 3000001) =
    (false, true, true, false) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第四十二条　互联网租赁电动自行车经营企业违反本条例第二十七条第（一）项至第（七）项规定，由交通运输部门责令改正；拒不改正的，限制车辆投放，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a5576143d476_42 := inBand 1000000 5000000
theorem rule_a5576143d476_42 (fen : Nat) :
    check_a5576143d476_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a5576143d476_42 999999, check_a5576143d476_42 1000000, check_a5576143d476_42 5000000, check_a5576143d476_42 5000001) =
    (false, true, true, false) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文
第四十七条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_a5576143d476_47 := reached 20210101
theorem rule_a5576143d476_47 (d : Nat) (h : check_a5576143d476_47 d) (later : Nat) (le : d ≤ later) :
    check_a5576143d476_47 later := reached_later h le
example : ¬ check_a5576143d476_47 20201231 ∧ check_a5576143d476_47 20210101 := by
  unfold check_a5576143d476_47 reached
  decide

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文
第十条　电梯安装、改造、修理的施工单位应当在施工前书面告知电梯监督管理部门，真实记录施工过程，并在验收后三十日内将相关技术资料和文件移交电梯使用单位，办理书面交接手续。
日数余量 · 「三十日内」
-/
def check_b33ce7ed29b7_10 := remaining .day 30
theorem rule_b33ce7ed29b7_10 (used : Nat) :
    (∃ r : Int, check_b33ce7ed29b7_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b33ce7ed29b7_10 .day 29, check_b33ce7ed29b7_10 .day 30, check_b33ce7ed29b7_10 .day 31, check_b33ce7ed29b7_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文
第二十三条　违反本条例规定，电梯使用单位有下列行为之一的，由电梯监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款：
未按规定办理电梯使用登记、申报并接受检验的；
未按规定配备专职电梯安全管理人员的；
未对电梯安全管理人员进行安全教育和技能培训的；
未依法设置电梯使用登记标志、定期检验标志的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b33ce7ed29b7_23 := inBand 1000000 3000000
theorem rule_b33ce7ed29b7_23 (fen : Nat) :
    check_b33ce7ed29b7_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b33ce7ed29b7_23 999999, check_b33ce7ed29b7_23 1000000, check_b33ce7ed29b7_23 3000000, check_b33ce7ed29b7_23 3000001) =
    (false, true, true, false) := by decide

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文
第十七条　古镇风貌协调区内禁止下列行为：
（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）侵占、围填、覆盖、堵截河道；
（四）擅自在河道采沙、采石、取土、弃置沙石或者淤泥、挖筑鱼塘；
（五）在河道电鱼、毒鱼、炸鱼；
（六）在建筑物、构筑物上刻划、涂污；
（七）擅自设置标牌、喷绘或者张贴广告、招贴；
（八）随意向河道、沟渠内排放污水，倾倒垃圾、粪便、化学肥料，扔弃动物尸体等废弃物；
（九）侵占、损坏或者擅自移动、拆除公共设施；
（十）围挡、侵占、损毁园林绿地；
（十一）建设有碍古镇保护的建设项目；
（十二）法律法规禁止的其他行为。
禁止行为 · 「古镇风貌协调区内禁止下列行为：」
-/
def check_f835dac31e6c_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_f835dac31e6c_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_f835dac31e6c_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_f835dac31e6c_17, and_assoc]
example : (check_f835dac31e6c_17 false false false false false false false false false false false false, check_f835dac31e6c_17 false false false false false false false false false false false true, check_f835dac31e6c_17 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文
第十九条　古镇重点保护区内禁止下列行为：
（一）本条例第十八条所列行为；
（二）改变原有建筑的内外形式、结构、空间关系、色彩、材料和建筑格局面貌；
（三）改变原有道路格局和排水系统或者用水泥修整街道、巷道路面。
禁止行为 · 「古镇重点保护区内禁止下列行为：」
-/
def check_f835dac31e6c_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f835dac31e6c_19 (x1 x2 x3 : Bool) :
    check_f835dac31e6c_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f835dac31e6c_19, and_assoc]
example : (check_f835dac31e6c_19 false false false, check_f835dac31e6c_19 false false true, check_f835dac31e6c_19 true false false) =
    (false, true, true) := by decide

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文
第二十条　古镇核心保护区内禁止下列行为：
（一）本条例第十九条所列行为；
（二）新建、改建、扩建建筑物、构筑物或者其他设施；
（三）噪声干扰居民生活；
（四）散养家禽、家畜。
禁止行为 · 「古镇核心保护区内禁止下列行为：」
-/
def check_f835dac31e6c_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f835dac31e6c_20 (x1 x2 x3 x4 : Bool) :
    check_f835dac31e6c_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f835dac31e6c_20, and_assoc]
example : (check_f835dac31e6c_20 false false false false, check_f835dac31e6c_20 false false false true, check_f835dac31e6c_20 true false false false) =
    (false, true, true) := by decide

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文
第二十七条　违反本条例规定，有下列情形之一的，由县人民政府确定的主管部门予以警告，并责令改正或者限期清理；拒不改正或者清理的，对单位处一千元以上五千元以下罚款，对个人处五十元以上二百元以下罚款：
（一）搭建、堆放、吊挂影响古镇容貌的物品；
（二）在古镇道路、建筑物、构筑物、树木、市政及其他设施上涂写、刻画，擅自张贴广告、墙报、标语和海报等宣传品；
（三）使用高音喇叭、音响器材等发出超过国家标准的噪声干扰周围居民生活。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_f835dac31e6c_27 := inBand 100000 500000
theorem rule_f835dac31e6c_27 (fen : Nat) :
    check_f835dac31e6c_27 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_f835dac31e6c_27 99999, check_f835dac31e6c_27 100000, check_f835dac31e6c_27 500000, check_f835dac31e6c_27 500001) =
    (false, true, true, false) := by decide

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文
第三十条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_f835dac31e6c_30 := reached 20200101
theorem rule_f835dac31e6c_30 (d : Nat) (h : check_f835dac31e6c_30 d) (later : Nat) (le : d ≤ later) :
    check_f835dac31e6c_30 later := reached_later h le
example : ¬ check_f835dac31e6c_30 20191231 ∧ check_f835dac31e6c_30 20200101 := by
  unfold check_f835dac31e6c_30 reached
  decide

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文
第二十三条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_8d38ffc76a67_23 := reached 20221001
theorem rule_8d38ffc76a67_23 (d : Nat) (h : check_8d38ffc76a67_23 d) (later : Nat) (le : d ≤ later) :
    check_8d38ffc76a67_23 later := reached_later h le
example : ¬ check_8d38ffc76a67_23 20220930 ∧ check_8d38ffc76a67_23 20221001 := by
  unfold check_8d38ffc76a67_23 reached
  decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第二十九条　需要接入集中供热管网的申请人，应当在每年9月1日前向供热单位递交申请，用热建筑符合下列条件的，供热单位应当在五个工作日内为其办理入网手续：
（一）属于合法建筑；
（二）在集中供热管网覆盖范围内；
（三）在集中供热能力保障范围内；
（四）供热设施经验收合格且调试正常。
工作日数余量 · 「五个工作日内」
-/
def check_a3c4bd92e616_29 := remaining .workday 5
theorem rule_a3c4bd92e616_29 (used : Nat) :
    (∃ r : Int, check_a3c4bd92e616_29 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_a3c4bd92e616_29 .workday 4, check_a3c4bd92e616_29 .workday 5, check_a3c4bd92e616_29 .workday 6, check_a3c4bd92e616_29 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第三十一条　热用户需要暂停用热的，应当在当年9月30日之前向供热单位提出申请，供热单位应当在接到申请后五日内为热用户办理暂停供热手续。逾期未申请的，视为正常用热。有下列情形之一的，热用户不得申请暂停用热：
（一）非分户控制的；
（二）新建建筑供热设施保修期内首个供热期的；
（三）其他可能危害供热配套设施运行安全的情形。
暂停供热的期限为一个供热期，暂停用热的热用户应当交纳热费总额百分之三十的基础热费。
日数余量 · 「五日内」
-/
def check_a3c4bd92e616_31 := remaining .day 5
theorem rule_a3c4bd92e616_31 (used : Nat) :
    (∃ r : Int, check_a3c4bd92e616_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a3c4bd92e616_31 .day 4, check_a3c4bd92e616_31 .day 5, check_a3c4bd92e616_31 .day 6, check_a3c4bd92e616_31 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第三十五条　热用户逾期未交纳热费的，供热单位可以向热用户发出催告通知书，经催告后十五日内仍未交纳的，供热单位在不损害其他热用户用热权益的情况下，可以对其暂缓供热、限制供热或者停止供热。
日数余量 · 「十五日内」
-/
def check_a3c4bd92e616_35 := remaining .day 15
theorem rule_a3c4bd92e616_35 (used : Nat) :
    (∃ r : Int, check_a3c4bd92e616_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a3c4bd92e616_35 .day 14, check_a3c4bd92e616_35 .day 15, check_a3c4bd92e616_35 .day 16, check_a3c4bd92e616_35 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第三十八条　热用户有权对供热收费、供热质量、供热设施管理、供热服务等事项向供热单位、供热行政主管部门、价格主管部门查询或者投诉。相关单位和部门接到查询或者投诉后，对查询事项应当即时答复，对投诉事项应当在五日内解决。
日数余量 · 「五日内」
-/
def check_a3c4bd92e616_38 := remaining .day 5
theorem rule_a3c4bd92e616_38 (used : Nat) :
    (∃ r : Int, check_a3c4bd92e616_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_a3c4bd92e616_38 .day 4, check_a3c4bd92e616_38 .day 5, check_a3c4bd92e616_38 .day 6, check_a3c4bd92e616_38 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第四十九条　违反本条例第十九条第一款规定，热源单位以电量指标限制热电联产机组对外供热的，由供热行政主管部门给予警告，责令限期改正；逾期不改正的，处五十万元以上一百万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_a3c4bd92e616_49 := inBand 50000000 100000000
theorem rule_a3c4bd92e616_49 (fen : Nat) :
    check_a3c4bd92e616_49 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_a3c4bd92e616_49 49999999, check_a3c4bd92e616_49 50000000, check_a3c4bd92e616_49 100000000, check_a3c4bd92e616_49 100000001) =
    (false, true, true, false) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第五十条　违反本条例第二十二条第一款规定，因供热单位原因造成热用户室内温度未达标的，由供热行政主管部门责令限期改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a3c4bd92e616_50 := inBand 2000000 10000000
theorem rule_a3c4bd92e616_50 (fen : Nat) :
    check_a3c4bd92e616_50 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a3c4bd92e616_50 1999999, check_a3c4bd92e616_50 2000000, check_a3c4bd92e616_50 10000000, check_a3c4bd92e616_50 10000001) =
    (false, true, true, false) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第五十一条　违反本条例第二十四条第一款规定，供热单位擅自停业或者歇业的，由供热行政主管部门责令限期改正，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a3c4bd92e616_51 := inBand 10000000 50000000
theorem rule_a3c4bd92e616_51 (fen : Nat) :
    check_a3c4bd92e616_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a3c4bd92e616_51 9999999, check_a3c4bd92e616_51 10000000, check_a3c4bd92e616_51 50000000, check_a3c4bd92e616_51 50000001) =
    (false, true, true, false) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第五十二条　违反本条例第二十九条规定，供热单位拒绝为符合供热条件的申请人办理入网手续的，由供热行政主管部门责令限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a3c4bd92e616_52 := inBand 1000000 5000000
theorem rule_a3c4bd92e616_52 (fen : Nat) :
    check_a3c4bd92e616_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a3c4bd92e616_52 999999, check_a3c4bd92e616_52 1000000, check_a3c4bd92e616_52 5000000, check_a3c4bd92e616_52 5000001) =
    (false, true, true, false) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第五十三条　违反本条例第三十三条第（一）项规定，热用户擅自接通供热管网的，由供热行政主管部门责令停止违法行为，限期改正，对个人处二千元以上一万元以下罚款，对单位处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十三条第（二）项至第（八）项规定，热用户有损供热设施、影响供热行为的，由供热行政主管部门责令停止违法行为，限期改正；逾期未改正或者拒不改正的，对个人处二百元以上一千元以下罚款，对单位处二千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_a3c4bd92e616_53 := inBand 1000000 5000000
theorem rule_a3c4bd92e616_53 (fen : Nat) :
    check_a3c4bd92e616_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_a3c4bd92e616_53 999999, check_a3c4bd92e616_53 1000000, check_a3c4bd92e616_53 5000000, check_a3c4bd92e616_53 5000001) =
    (false, true, true, false) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第五十四条　违反本条例第四十二条第（一）项规定，任何单位和个人破坏或者擅自拆除供热管网、井盖、阀门和仪表等供热设施的，由供热行政主管部门责令限期改正，对个人处一千元以上一万元以下罚款，对单位处一万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第四十二条第（五）项规定，任何单位和个人利用供热管道和支架敷设管线、悬挂物体、安装其他设施的，由供热行政主管部门责令限期改正，对个人处五百元以上五千元以下罚款，对单位处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_a3c4bd92e616_54 := inBand 100000 1000000
theorem rule_a3c4bd92e616_54 (fen : Nat) :
    check_a3c4bd92e616_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_a3c4bd92e616_54 99999, check_a3c4bd92e616_54 100000, check_a3c4bd92e616_54 1000000, check_a3c4bd92e616_54 1000001) =
    (false, true, true, false) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文
第五十七条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_a3c4bd92e616_57 := reached 20231101
theorem rule_a3c4bd92e616_57 (d : Nat) (h : check_a3c4bd92e616_57 d) (later : Nat) (le : d ≤ later) :
    check_a3c4bd92e616_57 later := reached_later h le
example : ¬ check_a3c4bd92e616_57 20231031 ∧ check_a3c4bd92e616_57 20231101 := by
  unfold check_a3c4bd92e616_57 reached
  decide

end LocalLaw.Supplement
