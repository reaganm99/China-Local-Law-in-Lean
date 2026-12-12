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

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文
第二十九条　法规经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，于批准之日起二十日内在《淮北日报》、市人民代表大会网站全文公布，并在《淮北市人民代表大会常务委员会公报》上全文刊登。
在《淮北市人民代表大会常务委员会公报》上刊登的法规文本为标准文本。
日数余量 · 「二十日内」
-/
def check_fd452a2f425b_29 := remaining .day 20
theorem rule_fd452a2f425b_29 (used : Nat) :
    (∃ r : Int, check_fd452a2f425b_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fd452a2f425b_29 .day 19, check_fd452a2f425b_29 .day 20, check_fd452a2f425b_29 .day 21, check_fd452a2f425b_29 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第十条　一个物业管理区域成立一个业主大会。物业管理区域内，已交付的专有部分面积超过建筑物总面积百分之五十或者首批物业交付满三年，应当召开首次业主大会会议。六个月内未召开的，街道办事处、镇人民政府在接到建设单位、前期物业服务人或者业主提交的成立业主大会书面申请报告之日起四十五日内，应当组建业主大会会议筹备组。
筹备组一般由业主代表、建设单位代表、街道办事处或者镇人民政府、居民委员会或者村民委员会代表五至九人单数组成，其中业主代表由街道办事处、镇人民政府或者居（村）民委员会组织业主推荐，所占比例不得低于筹备组总人数的二分之一。筹备组组长由街道办事处或者镇人民政府代表担任。业主对筹备组成员有异议的，由街道办事处、镇人民政府协调解决。
筹备组应当自组成之日起六个月内组织召开首次业主大会会议。筹备组在业主委员会成立后自行解散。
日数余量 · 「四十五日内」
-/
def check_edf1389b5a53_10 := remaining .day 45
theorem rule_edf1389b5a53_10 (used : Nat) :
    (∃ r : Int, check_edf1389b5a53_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_edf1389b5a53_10 .day 44, check_edf1389b5a53_10 .day 45, check_edf1389b5a53_10 .day 46, check_edf1389b5a53_10 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第十八条　物业管理区域有下列情形之一的，街道办事处、镇人民政府应当组织成立物业管理委员会：
（一）老旧小区不具备成立业主大会条件的；
（二）具备成立业主大会条件，但确有困难未成立的；
（三）业主大会成立后，未能选举产生业主委员会的。
物业管理委员会可以由街道办事处、镇人民政府、居（村）民委员会、建设单位、业主代表等七至十一人单数组成，其中业主代表不少于二分之一。物业管理委员会主任由街道办事处、镇人民政府确定。
街道办事处、镇人民政府应当自物业管理委员会成立之日起五日内，在物业管理区域内显著位置公示委员名单，并告知县（区）住房和城乡建设主管部门。
物业管理委员会应当组织业主共同决定物业管理事项，推动成立业主大会、选举业主委员会。物业管理委员会履行职责一般不超过两年，业主委员会选举产生后，物业管理委员会自行解散。
日数余量 · 「自物业管理委员会成立之日起五日内」
-/
def check_edf1389b5a53_18 := remaining .day 5
theorem rule_edf1389b5a53_18 (used : Nat) :
    (∃ r : Int, check_edf1389b5a53_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_edf1389b5a53_18 .day 4, check_edf1389b5a53_18 .day 5, check_edf1389b5a53_18 .day 6, check_edf1389b5a53_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第二十一条　物业服务人不得有下列行为：
（一）违反物业服务合同减少物业服务事项、降低物业服务标准或者提高物业服务收费标准、增加收费内容；
（二）未经业主大会同意或者物业服务合同中无相关约定，处分属于业主共有的财产；
（三）擅自利用或者允许他人利用共用部位、共用设施设备从事经营活动；
（四）采取停止供水、供电、供气、供热或者限制业主及其车辆出入等方式催交物业费；
（五）违反规定对建筑物及其附属设施进行改造；
（六）出售、泄露或者非法提供、使用业主、物业使用人信息；
（七）干扰业主大会成立、业主大会会议召开和业主委员会选举；
（八）强制业主、物业使用人通过指纹、人脸识别等生物信息方式使用共用设施设备；
（九）损坏、擅自停用公共安全防护设施设备；
（十）法律、法规或者管理规约、业主大会议事规则禁止的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_edf1389b5a53_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_edf1389b5a53_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_edf1389b5a53_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_edf1389b5a53_21, and_assoc]
example : (check_edf1389b5a53_21 false false false false false false false false false false, check_edf1389b5a53_21 false false false false false false false false false true, check_edf1389b5a53_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第四十一条　违反本条例第二十二条第一项规定，物业服务人未建立和保存物业承接查验档案、资料，造成物业承接查验档案、资料遗失的，由城市管理部门责令限期改正；逾期不改正的，给予通报批评，并处二万元以上十万元以下罚款。
违反本条例第二十二条第二项、第三项、第四项、第五项、第六项规定，物业服务人不按照规定建立和保存相关档案、资料的，由城市管理部门责令限期改正；逾期不改正的，给予通报批评。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_edf1389b5a53_41 := inBand 2000000 10000000
theorem rule_edf1389b5a53_41 (fen : Nat) :
    check_edf1389b5a53_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_edf1389b5a53_41 1999999, check_edf1389b5a53_41 2000000, check_edf1389b5a53_41 10000000, check_edf1389b5a53_41 10000001) =
    (false, true, true, false) := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第四十五条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_edf1389b5a53_45 := reached 20260101
theorem rule_edf1389b5a53_45 (d : Nat) (h : check_edf1389b5a53_45 d) (later : Nat) (le : d ≤ later) :
    check_edf1389b5a53_45 later := reached_later h le
example : ¬ check_edf1389b5a53_45 20251231 ∧ check_edf1389b5a53_45 20260101 := by
  unfold check_edf1389b5a53_45 reached
  decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第三十条　在城市、镇规划区内以划拨方式取得国有土地使用权的建设项目，建设单位应当持建设项目批准、核准或者备案文件向城乡规划主管部门提出建设用地规划许可申请。城乡规划主管部门依据控制性详细规划和相关规划，核定建设用地的位置、面积、允许建设的范围，应当自收到申请之日起三十日内核发建设用地规划许可证。
建设单位在取得建设用地规划许可证后，方可申请用地。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_8f1c9dab5d9a_30 := remaining .day 30
theorem rule_8f1c9dab5d9a_30 (used : Nat) :
    (∃ r : Int, check_8f1c9dab5d9a_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8f1c9dab5d9a_30 .day 29, check_8f1c9dab5d9a_30 .day 30, check_8f1c9dab5d9a_30 .day 31, check_8f1c9dab5d9a_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第三十三条　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当持使用土地的有关证明文件、建设工程设计方案等材料，向城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证。
城乡规划主管部门或者省人民政府确定的镇人民政府对修建性详细规划、建设工程设计方案进行审核，符合规划条件的，应当自收到申请之日起三十日内核发建设工程规划许可证；对不符合要求的，不予核发建设工程规划许可证，书面告知申请人，并说明理由。
建设项目包含地下工程的，地下工程应当与地上工程同时办理建设工程规划许可证。
规划要求配置绿地、幼儿园、中小学校、停车场、菜市场、公共交通站场、消防设施、环卫设施、物业管理用房、社区办公服务用房、社区养老等配套设施的城镇建设项目，配套设施应当与主体工程统一设计、同步建设、同时交付使用。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_8f1c9dab5d9a_33 := remaining .day 30
theorem rule_8f1c9dab5d9a_33 (used : Nat) :
    (∃ r : Int, check_8f1c9dab5d9a_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8f1c9dab5d9a_33 .day 29, check_8f1c9dab5d9a_33 .day 30, check_8f1c9dab5d9a_33 .day 31, check_8f1c9dab5d9a_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第三十九条　在村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设的单位或者个人，应当在办理用地审批手续前，持村民委员会书面同意意见和项目批准、核准或者备案文件以及建设工程设计方案，向镇人民政府提出申请；确需占用农用地的，还应当提供农用地转用批准材料。
镇人民政府应当自收到申请之日起十日内提出审查意见，报市、县人民政府城乡规划主管部门。城乡规划主管部门应当自收到审查意见之日起十五日内作出决定，符合村庄规划的，核发乡村建设规划许可证；不符合村庄规划的，不予核发乡村建设规划许可证，书面告知申请人，并说明理由。
日数余量 · 「自收到申请之日起十日内」
-/
def check_8f1c9dab5d9a_39 := remaining .day 10
theorem rule_8f1c9dab5d9a_39 (used : Nat) :
    (∃ r : Int, check_8f1c9dab5d9a_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_8f1c9dab5d9a_39 .day 9, check_8f1c9dab5d9a_39 .day 10, check_8f1c9dab5d9a_39 .day 11, check_8f1c9dab5d9a_39 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第四十条　在村庄规划区内进行农村村民住宅建设的，申请人应当持村民委员会证明材料、户口簿及其复印件，向镇人民政府提出申请。
使用原有宅基地和其他非农用地的，镇人民政府应当自收到申请之日起十日内作出决定，符合村庄规划的，核发乡村建设规划许可证；不符合村庄规划的，不予核发乡村建设规划许可证，书面告知申请人，并说明理由。
确需占用农用地的，申请人还应当提供农用地转用批准材料。镇人民政府应当自收到申请之日起十日内提出审查意见，报市、县人民政府城乡规划主管部门。城乡规划主管部门应当自收到审查意见之日起十五日内做出决定，符合村庄规划的，核发乡村建设规划许可证；不符合村庄规划的，不予核发乡村建设规划许可证，书面告知申请人，并说明理由。
日数余量 · 「自收到审查意见之日起十五日内」
-/
def check_8f1c9dab5d9a_40 := remaining .day 15
theorem rule_8f1c9dab5d9a_40 (used : Nat) :
    (∃ r : Int, check_8f1c9dab5d9a_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8f1c9dab5d9a_40 .day 14, check_8f1c9dab5d9a_40 .day 15, check_8f1c9dab5d9a_40 .day 16, check_8f1c9dab5d9a_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第四十一条　建设工程竣工后，建设单位或者个人应当持建设工程规划许可证、建设工程竣工核实技术报告，向城乡规划主管部门申请办理规划核实手续。
城乡规划主管部门应当自收到申请之日起三十日内予以核实；对不符合规划条件和规划许可要求的，发放不予通过的通知并载明不予通过的理由。
未经核实或者经核实不符合规划条件和规划许可要求的，建设单位不得组织竣工验收。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_8f1c9dab5d9a_41 := remaining .day 30
theorem rule_8f1c9dab5d9a_41 (used : Nat) :
    (∃ r : Int, check_8f1c9dab5d9a_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8f1c9dab5d9a_41 .day 29, check_8f1c9dab5d9a_41 .day 30, check_8f1c9dab5d9a_41 .day 31, check_8f1c9dab5d9a_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第四十八条　市、县人民政府城乡规划主管部门应当在规划信息公开平台将以下城乡规划信息，自形成或者批准之日起十五日内向社会公开：
（一）依法制定和修改的城乡规划;
（二）规划许可的条件、程序和作出的许可决定;
（三）城乡规划实施的监督检查情况以及处理结果;
（四）其他依照法律、法规和国家有关规定应当公开的信息。
市、县人民政府城乡规划主管部门应当设立规划展示固定场所，并配备方便查询的设施、设备。
日数余量 · 「自形成或者批准之日起十五日内」
-/
def check_8f1c9dab5d9a_48 := remaining .day 15
theorem rule_8f1c9dab5d9a_48 (used : Nat) :
    (∃ r : Int, check_8f1c9dab5d9a_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8f1c9dab5d9a_48 .day 14, check_8f1c9dab5d9a_48 .day 15, check_8f1c9dab5d9a_48 .day 16, check_8f1c9dab5d9a_48 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第四十九条　任何单位和个人向城乡规划主管部门、城市管理综合执法部门或者其他有关部门举报或者控告违反城乡规划行为的，受理部门接到举报或者控告后十五日内应当作出处理，并反馈举报人或者控告人；不属于本部门职责范围的，应当及时移送有关部门处理，并将移送情况反馈举报人或者控告人。
日数余量 · 「十五日内」
-/
def check_8f1c9dab5d9a_49 := remaining .day 15
theorem rule_8f1c9dab5d9a_49 (used : Nat) :
    (∃ r : Int, check_8f1c9dab5d9a_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8f1c9dab5d9a_49 .day 14, check_8f1c9dab5d9a_49 .day 15, check_8f1c9dab5d9a_49 .day 16, check_8f1c9dab5d9a_49 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第五十六条　本条例自2017年1月1日起施行。
施行日 · 「本条例自2017年1月1日起施行。」
-/
def check_8f1c9dab5d9a_56 := reached 20170101
theorem rule_8f1c9dab5d9a_56 (d : Nat) (h : check_8f1c9dab5d9a_56 d) (later : Nat) (le : d ≤ later) :
    check_8f1c9dab5d9a_56 later := reached_later h le
example : ¬ check_8f1c9dab5d9a_56 20161231 ∧ check_8f1c9dab5d9a_56 20170101 := by
  unfold check_8f1c9dab5d9a_56 reached
  decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文
第三十二条　禁止下列危及排水设施安全的行为：
（一）损毁、盗窃城镇排水设施；
（二）穿凿、堵塞城镇排水设施；
（三）向城镇排水设施排放或者倾倒剧毒、易燃易爆、腐蚀性废渣废液，有害气体和烹饪油烟等；
（四）向城镇排水设施内排放或者倾倒垃圾、渣土、施工泥浆、油脂、污泥等易堵塞物；
（五）擅自拆卸、移动和接入城镇排水设施；
（六）擅自向城镇排水设施加压排放污水；
（七）建设占压排水设施的建筑物、构筑物或者其他设施；
（八）擅自在排水管网内敷设强、弱电线缆及其他管线；
（九）其他危及城镇排水设施安全的行为。
禁止行为 · 「禁止下列危及排水设施安全的行为：」
-/
def check_2a9b5e9f7e0f_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_2a9b5e9f7e0f_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_2a9b5e9f7e0f_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_2a9b5e9f7e0f_32, and_assoc]
example : (check_2a9b5e9f7e0f_32 false false false false false false false false false, check_2a9b5e9f7e0f_32 false false false false false false false false true, check_2a9b5e9f7e0f_32 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文
第三十五条　违反本条例第十七条第一款规定，排水户未按照排水许可证的要求排放污水的，由城市管理行政执法部门责令停止违法行为，限期改正，可以处五万元以下罚款；造成严重后果的，吊销排水许可证，并处五万元以上五十万元以下罚款，可以向社会予以通报；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_2a9b5e9f7e0f_35 := inBand 5000000 50000000
theorem rule_2a9b5e9f7e0f_35 (fen : Nat) :
    check_2a9b5e9f7e0f_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_2a9b5e9f7e0f_35 4999999, check_2a9b5e9f7e0f_35 5000000, check_2a9b5e9f7e0f_35 50000000, check_2a9b5e9f7e0f_35 50000001) =
    (false, true, true, false) := by decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文
第三十六条　违反本条例第十八条规定，公共排水设施覆盖范围内的排水单位和个人，在雨水、污水分流区域，将污水排入雨水管网的，由城市管理行政执法部门责令改正，给予警告，逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
在雨水、污水分流地区，建设单位、施工单位将雨水管网、污水管网相互混接的，由城市管理行政执法部门责令改正，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_2a9b5e9f7e0f_36 := inBand 10000000 20000000
theorem rule_2a9b5e9f7e0f_36 (fen : Nat) :
    check_2a9b5e9f7e0f_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_2a9b5e9f7e0f_36 9999999, check_2a9b5e9f7e0f_36 10000000, check_2a9b5e9f7e0f_36 20000000, check_2a9b5e9f7e0f_36 20000001) =
    (false, true, true, false) := by decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文
第三十九条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_2a9b5e9f7e0f_39 := reached 20240101
theorem rule_2a9b5e9f7e0f_39 (d : Nat) (h : check_2a9b5e9f7e0f_39 d) (later : Nat) (le : d ≤ later) :
    check_2a9b5e9f7e0f_39 later := reached_later h le
example : ¬ check_2a9b5e9f7e0f_39 20231231 ∧ check_2a9b5e9f7e0f_39 20240101 := by
  unfold check_2a9b5e9f7e0f_39 reached
  decide

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文
第三十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_3ac151d1dd43_35 := reached 20230101
theorem rule_3ac151d1dd43_35 (d : Nat) (h : check_3ac151d1dd43_35 d) (later : Nat) (le : d ≤ later) :
    check_3ac151d1dd43_35 later := reached_later h le
example : ¬ check_3ac151d1dd43_35 20221231 ∧ check_3ac151d1dd43_35 20230101 := by
  unfold check_3ac151d1dd43_35 reached
  decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文
第十六条　城市管理部门应当对大型户外广告设施设置申请人提交的申请材料进行审查，对符合设置要求的，应当在十个工作日内颁发户外广告设置许可证；对不符合设置要求的，不予批准，并说明理由。
户外广告设置许可证应当载明户外广告的设置人、位置、数量、形式、规格、许可期限以及类别（商业广告、公益广告、临时户外广告）等内容。
工作日数余量 · 「十个工作日内」
-/
def check_5ccb4ed885ae_16 := remaining .workday 10
theorem rule_5ccb4ed885ae_16 (used : Nat) :
    (∃ r : Int, check_5ccb4ed885ae_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_5ccb4ed885ae_16 .workday 9, check_5ccb4ed885ae_16 .workday 10, check_5ccb4ed885ae_16 .workday 11, check_5ccb4ed885ae_16 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文
第十七条　非大型户外广告设施应当依照设置规划、详细规划、技术规范和有关法律、法规进行设置。
设置人应当在非大型户外广告设施竣工之日起十日内，将具体位置、设置效果图及其联系方式等报县（区）城市管理部门备案。
日数余量 · 「十日内」
-/
def check_5ccb4ed885ae_17 := remaining .day 10
theorem rule_5ccb4ed885ae_17 (used : Nat) :
    (∃ r : Int, check_5ccb4ed885ae_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5ccb4ed885ae_17 .day 9, check_5ccb4ed885ae_17 .day 10, check_5ccb4ed885ae_17 .day 11, check_5ccb4ed885ae_17 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文
第十九条　大型户外广告设施的设置期限不超过三年。设置期限届满，需要继续设置的，设置人应当于期限届满三十日前向原审批机关申请延期，审批机关应当在期限届满前作出是否准予延续的决定，每次续期不得超过一年，累计续期不得超过两次。期满后不再设置或者申请延期未获得批准的，设置人应当于户外广告设施设置期限届满之日起十日内自行拆除并恢复原状。
临时大型户外广告设施的设置期限不得超过活动截止日期，且最长不超过三十日。
日数余量 · 「十日内」
-/
def check_5ccb4ed885ae_19 := remaining .day 10
theorem rule_5ccb4ed885ae_19 (used : Nat) :
    (∃ r : Int, check_5ccb4ed885ae_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5ccb4ed885ae_19 .day 9, check_5ccb4ed885ae_19 .day 10, check_5ccb4ed885ae_19 .day 11, check_5ccb4ed885ae_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文
第二十一条　牌匾标识设置人可以在取得所有权或者使用权的建（构）筑物临街立面上设置牌匾标识。
牌匾标识设置人应当在设置完成后十日内向县（区）城市管理部门备案;设置位置、规格、形式变更的，设置人应当重新备案。
日数余量 · 「十日内」
-/
def check_5ccb4ed885ae_21 := remaining .day 10
theorem rule_5ccb4ed885ae_21 (used : Nat) :
    (∃ r : Int, check_5ccb4ed885ae_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5ccb4ed885ae_21 .day 9, check_5ccb4ed885ae_21 .day 10, check_5ccb4ed885ae_21 .day 11, check_5ccb4ed885ae_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文
第二十二条　设置人搬迁、变更、歇业、被吊销营业执照的，应当在五日内自行拆除原设置的牌匾标识。
设置人未履行前款义务的，由牌匾标识附着建（构）筑物、设施的所有人或者管理人负责拆除。
日数余量 · 「五日内」
-/
def check_5ccb4ed885ae_22 := remaining .day 5
theorem rule_5ccb4ed885ae_22 (used : Nat) :
    (∃ r : Int, check_5ccb4ed885ae_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5ccb4ed885ae_22 .day 4, check_5ccb4ed885ae_22 .day 5, check_5ccb4ed885ae_22 .day 6, check_5ccb4ed885ae_22 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文
第二十九条　违反本条例第十二条规定，有下列情形之一的，由城市管理部门责令限期改正，逾期未改正的，可处以一百元以上五百元以下的罚款:
（一）牌匾标识设置不符合详细规划和技术规范要求的；
（二）利用建（构）筑物楼顶设置非镂空牌匾标识的。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_5ccb4ed885ae_29 := inBand 10000 50000
theorem rule_5ccb4ed885ae_29 (fen : Nat) :
    check_5ccb4ed885ae_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5ccb4ed885ae_29 9999, check_5ccb4ed885ae_29 10000, check_5ccb4ed885ae_29 50000, check_5ccb4ed885ae_29 50001) =
    (false, true, true, false) := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文
第三十一条　违反本条例第十七条第一款规定，非大型户外广告设施未依照设置规划、详细规划、技术规范和有关法律、法规进行设置的，由城市管理部门责令限期改正，逾期未改正的，可处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_5ccb4ed885ae_31 := inBand 10000 50000
theorem rule_5ccb4ed885ae_31 (fen : Nat) :
    check_5ccb4ed885ae_31 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_5ccb4ed885ae_31 9999, check_5ccb4ed885ae_31 10000, check_5ccb4ed885ae_31 50000, check_5ccb4ed885ae_31 50001) =
    (false, true, true, false) := by decide

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文
第三十一条　违反本条例第十条第八项规定，违规饲养烈性犬的，由公安机关责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
养犬人携带犬只外出未即时清除犬只粪便，影响环境卫生的，由城市管理部门处五十元以上二百元以下罚款。
养犬人携带犬只外出未束牵引带的，由公安机关责令改正，拒不改正的，处五十元以上二百元以下罚款。
养犬干扰他人正常生活的，由公安机关处警告；警告后不改正的，或者放任动物恐吓他人的，处二百元以上五百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b46706248e9c_31 := inBand 50000 100000
theorem rule_b46706248e9c_31 (fen : Nat) :
    check_b46706248e9c_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b46706248e9c_31 49999, check_b46706248e9c_31 50000, check_b46706248e9c_31 100000, check_b46706248e9c_31 100001) =
    (false, true, true, false) := by decide

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文
第四十四条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_d47625cdd606_44 := reached 20250701
theorem rule_d47625cdd606_44 (d : Nat) (h : check_d47625cdd606_44 d) (later : Nat) (le : d ≤ later) :
    check_d47625cdd606_44 later := reached_later h le
example : ¬ check_d47625cdd606_44 20250630 ∧ check_d47625cdd606_44 20250701 := by
  unfold check_d47625cdd606_44 reached
  decide

/- 《淮北市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
原文
第十五条　违反本条例第七条、第八条、第九条和第十二条规定，在禁止燃放烟花爆竹的时间、区域、地点燃放烟花爆竹的，或者以危害公共安全和人身、财产安全的方式燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款，构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_ce0cca7b8e26_15 := inBand 10000 50000
theorem rule_ce0cca7b8e26_15 (fen : Nat) :
    check_ce0cca7b8e26_15 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_ce0cca7b8e26_15 9999, check_ce0cca7b8e26_15 10000, check_ce0cca7b8e26_15 50000, check_ce0cca7b8e26_15 50001) =
    (false, true, true, false) := by decide

/- 《淮北市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
原文
第二十条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_3c05686791a6_20 := reached 20240801
theorem rule_3c05686791a6_20 (d : Nat) (h : check_3c05686791a6_20 d) (later : Nat) (le : d ≤ later) :
    check_3c05686791a6_20 later := reached_later h le
example : ¬ check_3c05686791a6_20 20240731 ∧ check_3c05686791a6_20 20240801 := by
  unfold check_3c05686791a6_20 reached
  decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第十五条　电梯安装、改造、修理竣工后，安装、改造、修理的施工单位应当在验收后三十日内将相关技术资料和文件移交电梯使用单位。
电梯施工单位应当在交付使用前采取措施防止电梯被他人使用。
日数余量 · 「三十日内」
-/
def check_daae9d32e122_15 := remaining .day 30
theorem rule_daae9d32e122_15 (used : Nat) :
    (∃ r : Int, check_daae9d32e122_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_daae9d32e122_15 .day 29, check_daae9d32e122_15 .day 30, check_daae9d32e122_15 .day 31, check_daae9d32e122_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第十七条　电梯所有权人应当依法承担电梯安全运行的相应义务。
电梯使用单位按照本条例第十八条的规定确定。电梯使用单位对电梯使用履行安全管理职责，承担安全主体责任。电梯未明确使用单位的，不得投入使用。
电梯使用单位应当在电梯投入使用前或者投入使用后三十日内，向所在地特种设备安全监督管理部门办理使用登记。
日数余量 · 「三十日内」
-/
def check_daae9d32e122_17 := remaining .day 30
theorem rule_daae9d32e122_17 (used : Nat) :
    (∃ r : Int, check_daae9d32e122_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_daae9d32e122_17 .day 29, check_daae9d32e122_17 .day 30, check_daae9d32e122_17 .day 31, check_daae9d32e122_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第十九条　电梯使用单位履行下列职责：
（一）按照安全技术规范的要求，设置电梯安全管理机构，落实安全责任人，或者配备取得特种设备作业人员证书的安全管理人员，并定期组织人员培训；
（二）依法办理电梯使用登记和提出定期检验申请，及时落实电梯检验机构和维护保养单位发出的电梯停止使用通知和隐患整改意见；
（三）在电梯的显著位置张贴有效的电梯使用标志、安全注意事项、警示标志、使用单位名称和安全管理人员姓名、应急救援电话、维保单位名称及投诉举报电话等，并保持其完好；保持电梯紧急报警装置有效应答紧急呼救；
（四）确保电梯安全运行的通风、温度、湿度、照度等环境要求，不得在电梯轿厢、机房、井道内安装或者放置影响电梯安全运行的设施和物品；对电梯轿厢内部进行装修，应当符合电梯安全性能要求；用于防爆场所以及建设工程等特殊环境下的电梯应当满足相应的使用管理要求；
（五）加强日常安全检查，发现隐患及时整改，对违反电梯使用规定的行为，予以劝阻；
（六）委托依法取得许可的单位实施电梯改造、修理和维护保养，监督电梯的维护保养质量，对维护保养记录进行确认；
（七）确定、更换电梯维护保养单位的，在维护保养合同生效之日起三十日内办理登记或者变更手续；
（八）电梯出现故障、发生异常情况或者存在安全隐患时，应当立即停止使用、设置警示标志，并及时组织修复；
（九）电梯需要停止运行超过二十四小时的，应当公告停止运行的原因和所需时间；非电梯故障等安全原因，住宅电梯不得长期无故停用；
（十）制定电梯安全管理制度，落实安全管理责任；建立电梯安全技术档案，并按照规定保存；使用单位发生变更的，应当及时移交电梯安全技术档案；
（十一）法律、法规和安全技术规范规定的其他电梯安全管理职责。
日数余量 · 「三十日内」
-/
def check_daae9d32e122_19 := remaining .day 30
theorem rule_daae9d32e122_19 (used : Nat) :
    (∃ r : Int, check_daae9d32e122_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_daae9d32e122_19 .day 29, check_daae9d32e122_19 .day 30, check_daae9d32e122_19 .day 31, check_daae9d32e122_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第二十八条　电梯维护保养单位履行下列职责：
（一）根据相关安全技术规范以及电梯产品安装使用维护说明书的要求，制定维护保养方案，并严格按照安全技术规范、标准进行维护保养；
（二）配备足够的、具有相应资格的电梯维护保养人员，平均每名维护保养人员维护保养的电梯不超过三十部；
（三）电梯维护保养单位进行现场维护保养和应急救援时，持证人员至少一人，并应当落实现场安全防护措施，保证施工安全；
（四）建立每部电梯维护保养档案，详细记录每部电梯维护保养及故障处置情况，在维护保养结束前对维护保养质量进行复核，并归入电梯技术档案，档案至少保存四年；
（五）设置维护保养值班电话并确保二十四小时有效应答，保证接到故障通知后及时予以排除；
（六）协助电梯使用单位制定安全管理制度，安排维护保养人员配合检验检测机构进行电梯定期检验；
（七）至少每十五日对电梯进行一次维护保养，每半年进行一次自行检查，经检查、复核和审核人员签字，形成自检记录报告；
（八）发现事故隐患及时告知电梯使用单位，并采取有效措施消除事故隐患，确保电梯安全运行。发现严重事故隐患的应当同时向特种设备安全监督管理部门报告；
（九）终止电梯维护保养时，移交的电梯应当符合安全技术规范的要求；
（十）维护保养后三日内，应当在电梯轿厢内或者出入口公布最近一次维护保养信息，信息应当包括维护保养人员、维护保养时间和内容等；
（十一）法律、法规和安全技术规范规定的其他职责。
日数余量 · 「三日内」
-/
def check_daae9d32e122_28 := remaining .day 3
theorem rule_daae9d32e122_28 (used : Nat) :
    (∃ r : Int, check_daae9d32e122_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_daae9d32e122_28 .day 2, check_daae9d32e122_28 .day 3, check_daae9d32e122_28 .day 4, check_daae9d32e122_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第三十四条　电梯检验检测机构应当自接到电梯使用单位的检验申请之日起十日内安排检验。检验完毕后，应当在十日内出具电梯检验报告。
电梯使用单位对电梯检验结果有异议的，应当在收到电梯检验报告之日起十五日内以书面形式向电梯检验检测机构提出，电梯检验检测机构应当在十五日内向电梯使用单位作出书面答复。
电梯使用单位对电梯检验检测机构的书面答复仍有异议的，可以自收到书面答复之日起十五日内，以书面形式向特种设备安全监督管理部门提出，特种设备安全监督管理部门应当在三十日内作出处理并答复，必要时可以组织复检。
日数余量 · 「自接到电梯使用单位的检验申请之日起十日内」
-/
def check_daae9d32e122_34 := remaining .day 10
theorem rule_daae9d32e122_34 (used : Nat) :
    (∃ r : Int, check_daae9d32e122_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_daae9d32e122_34 .day 9, check_daae9d32e122_34 .day 10, check_daae9d32e122_34 .day 11, check_daae9d32e122_34 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第四十七条　违反本条例第十四条第二款规定，电梯的安装、改造、重大修理，未经监督检验的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处五万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销生产许可证。
违反本条例第十五条第一款规定，电梯安装、改造、修理竣工后，未在电梯验收后三十日内将相关技术资料和文件移交电梯使用单位的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_daae9d32e122_47 := inBand 5000000 10000000
theorem rule_daae9d32e122_47 (fen : Nat) :
    check_daae9d32e122_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_daae9d32e122_47 4999999, check_daae9d32e122_47 5000000, check_daae9d32e122_47 10000000, check_daae9d32e122_47 10000001) =
    (false, true, true, false) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第四十八条　电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用，处一万元以上三万元以下罚款：
（一）违反本条例第十七条第三款规定，电梯使用单位未按照规定办理使用登记的；
（二）违反本条例第十九条第七项规定，确定或者更换电梯维护保养单位，未按规定办理登记或者变更登记的；
（三）违反本条例第十九条第十项规定，未建立电梯安全技术档案或者使用单位发生变更，未及时移交电梯安全技术档案的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_daae9d32e122_48 := inBand 1000000 3000000
theorem rule_daae9d32e122_48 (fen : Nat) :
    check_daae9d32e122_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_daae9d32e122_48 999999, check_daae9d32e122_48 1000000, check_daae9d32e122_48 3000000, check_daae9d32e122_48 3000001) =
    (false, true, true, false) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第四十九条　电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用，处二万元以上五万元以下罚款：
（一）违反本条例第十九条第一项规定，未按要求设置安全管理机构或者配备安全管理人员的；
（二）违反本条例第十九条第三项规定，未按要求设置相关标示，并保持其完好的；
（三）违反本条例第十九条第六项规定，未委托依法取得许可的单位实施电梯改造、修理和维护保养的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_daae9d32e122_49 := inBand 2000000 5000000
theorem rule_daae9d32e122_49 (fen : Nat) :
    check_daae9d32e122_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_daae9d32e122_49 1999999, check_daae9d32e122_49 2000000, check_daae9d32e122_49 5000000, check_daae9d32e122_49 5000001) =
    (false, true, true, false) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第五十条　电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令停止使用，处三万元以上三十万元以下罚款：
（一）违反本条例第二十二条第一款规定，未及时履行报废义务，并办理使用登记注销手续的；
（二）违反本条例第三十三条第二款规定，使用单位使用未经检验或者检验不合格电梯的。
任一情形 · 「电梯使用单位有下列情形之一的，由特种设备安全监督管理部门责令停止使用，处三万元以上三十万元以下罚款：」
-/
def check_daae9d32e122_50 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_daae9d32e122_50 (x1 x2 : Bool) :
    check_daae9d32e122_50 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_daae9d32e122_50]
example : (check_daae9d32e122_50 false false, check_daae9d32e122_50 false true, check_daae9d32e122_50 true false) =
    (false, true, true) := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第五十二条　电梯维护保养单位违反本条例第三十条第一款规定，转包、分包或者变相转包、分包电梯维护保养业务的，由特种设备安全监督管理部门责令改正，处一万元以上三万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_daae9d32e122_52 := inBand 1000000 3000000
theorem rule_daae9d32e122_52 (fen : Nat) :
    check_daae9d32e122_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_daae9d32e122_52 999999, check_daae9d32e122_52 1000000, check_daae9d32e122_52 3000000, check_daae9d32e122_52 3000001) =
    (false, true, true, false) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文
第三十四条　禁止在林地内从事下列行为：
（一）开山、采石、采砂、取土；
（二）砍柴、放牧；
（三）非法采摘树种、果实及接穗；
（四）违反操作技术规程挖笋、掘根、剥树皮；
（五）垦植林地；
（六）吸烟、焚烧祭祀用品等违法用火；
（七）乱搭乱建建筑物、构筑物；
（八）破坏林地和林木管理的其他行为。
禁止行为 · 「禁止在林地内从事下列行为：」
-/
def check_846c0842bf23_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_846c0842bf23_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_846c0842bf23_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_846c0842bf23_34, and_assoc]
example : (check_846c0842bf23_34 false false false false false false false false, check_846c0842bf23_34 false false false false false false false true, check_846c0842bf23_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文
第三十五条　禁止在绿地内从事下列行为：
（一）踩踏、刻划、拴挂、攀折等方式损坏树木花草或者掘取树根树皮、非法采摘花果枝叶；
（二）乱搭乱建建筑物、构筑物，占用绿地种植蔬菜、农作物或者饲养家畜家禽、堆放物品或者未经批准在绿地内设置广告、线杆；
（三）损坏、刻画绿地内建筑物、构筑物、雕塑及其他绿化设施；
（四）向树木、花草倾倒污水以及腐蚀性物质，或者在距绿地、行道树二米内设置炉灶等热源，携带火种进入防火控制区或者违章用火；
（五）在绿化行政主管部门指定的地点外摆摊设点；
（六）其他损害绿化及其设施的行为。
禁止行为 · 「禁止在绿地内从事下列行为：」
-/
def check_846c0842bf23_35 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_846c0842bf23_35 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_846c0842bf23_35 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_846c0842bf23_35, and_assoc]
example : (check_846c0842bf23_35 false false false false false false, check_846c0842bf23_35 false false false false false true, check_846c0842bf23_35 true false false false false false) =
    (false, true, true) := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文
第四十条　有下列行为之一的，由城市管理综合执法部门予以处罚：
（一）违反本条例第十五条规定，各类建设项目绿地率未达到规定标准的，责令限期改正，逾期不改正的，按照城乡规划法律法规予以处理；
（二）违反本条例第十八条规定，未经批准或者未按照批准的设计方案进行施工的，责令停止施工、限期改正或者采取其他补救措施；
（三）违反本条例第三十一条规定，擅自占用绿地或者临时占用绿地逾期未返还的，责令限期返还；造成损害的，应当依法赔偿损失，并按照占用绿地面积处以每平方米五百元以上一千元以下罚款；
（四）违反本条例第三十三条规定，擅自砍伐、移植绿地内树木的，责令停止违法行为，按照规定补植树木或者予以赔偿，并处以每株二千元以上一万元以下罚款；
（五）违反本条例第三十五条规定，责令停止侵害，未造成损害的，可以处以五十元以上五百元以下罚款；造成损害的，应当依法赔偿损失，并处以五百元以上五千元以下罚款。
任一情形 · 「有下列行为之一的，由城市管理综合执法部门予以处罚：」
-/
def check_846c0842bf23_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_846c0842bf23_40 (x1 x2 x3 x4 x5 : Bool) :
    check_846c0842bf23_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_846c0842bf23_40, and_assoc]
example : (check_846c0842bf23_40 false false false false false, check_846c0842bf23_40 false false false false true, check_846c0842bf23_40 true false false false false) =
    (false, true, true) := by decide

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文
第二十二条　违反本条例第九条、第十四条第一款规定，有下列情形之一的，由公安机关交通管理部门对驾驶人处警告或者五元以上五十元以下罚款：
（一）驾驶未经登记的电动自行车、残疾人机动轮椅车上道路行驶的；
（二）未悬挂号牌或者临时通行标志的；
（三）故意遮挡、污损号牌或者临时通行标志的；
（四）使用伪造、变造的登记证、号牌、临时通行标志，或者使用其他车辆的登记证、号牌、临时通行标志的。
任一情形 · 「违反本条例第九条、第十四条第一款规定，有下列情形之一的，由公安机关交通管理部门对驾驶人处警告或者五元以上五十元以下罚款：」
-/
def check_b6fb4ffae0f5_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b6fb4ffae0f5_22 (x1 x2 x3 x4 : Bool) :
    check_b6fb4ffae0f5_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b6fb4ffae0f5_22, and_assoc]
example : (check_b6fb4ffae0f5_22 false false false false, check_b6fb4ffae0f5_22 false false false true, check_b6fb4ffae0f5_22 true false false false) =
    (false, true, true) := by decide

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文
第二十三条　违反本条例第十四条第二款规定，电动自行车驾驶人和乘坐人未佩戴安全头盔的，由公安机关交通管理部门责令改正，处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_b6fb4ffae0f5_23 := inBand 2000 5000
theorem rule_b6fb4ffae0f5_23 (fen : Nat) :
    check_b6fb4ffae0f5_23 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_b6fb4ffae0f5_23 1999, check_b6fb4ffae0f5_23 2000, check_b6fb4ffae0f5_23 5000, check_b6fb4ffae0f5_23 5001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
