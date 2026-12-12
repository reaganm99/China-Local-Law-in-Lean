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

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文
第六十八条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_2def7840c361_68 := reached 20240301
theorem rule_2def7840c361_68 (d : Nat) (h : check_2def7840c361_68 d) (later : Nat) (le : d ≤ later) :
    check_2def7840c361_68 later := reached_later h le
example : ¬ check_2def7840c361_68 20240229 ∧ check_2def7840c361_68 20240301 := by
  unfold check_2def7840c361_68 reached
  decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第十一条　符合成立业主大会条件的，街道办事处（镇人民政府）应当在收到建设单位或者十人以上业主公开联名提出筹备业主大会书面申请后六十日内，组织成立首次业主大会筹备组。
筹备组由业主、建设单位、街道办事处（镇人民政府）、居（村）民委员会、公安派出所等派员组成。筹备组中的业主成员由街道办事处（镇人民政府）组织业主协商推荐产生。筹备组人数应当为五至十一人的单数，其中业主成员不少于百分之六十。
筹备组成员名单应当在物业管理区域内显著位置公示，公示时间不得少于十五日。
建设单位应当按照《江苏省物业管理条例》的规定向物业管理区域所在地的街道办事处（镇人民政府）报送筹备首次业主大会会议所需的文件资料。
筹备召开首次业主大会会议所需费用由建设单位承担。建设单位应当在办理房屋所有权首次登记前，将筹备经费交至街道办事处（镇人民政府）指定的账户。经费标准由市物业管理主管部门根据物业管理区域规模、业主户数和建筑面积等因素确定。
日数余量 · 「六十日内」
-/
def check_2af68e9d832a_11 := remaining .day 60
theorem rule_2af68e9d832a_11 (used : Nat) :
    (∃ r : Int, check_2af68e9d832a_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_2af68e9d832a_11 .day 59, check_2af68e9d832a_11 .day 60, check_2af68e9d832a_11 .day 61, check_2af68e9d832a_11 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第十九条　业主委员会应当自换届工作小组成立之日起十日内，将其保管的财务账簿凭证、业主名册、会议记录、文书档案等资料、印章以及其他属于业主所有的财物移交街道办事处（镇人民政府）保管，业主大会、业主委员会依法需要使用上述物品的，街道办事处（镇人民政府）应当及时提供。业主委员会不按时移交的，街道办事处（镇人民政府）应当责令其限期移交；拒不移交的，公安机关应当协助移交。
街道办事处（镇人民政府）应当在新一届业主委员会备案后十日内，将其保管的前款所列资料、印章、财物等移交新一届业主委员会。
日数余量 · 「自换届工作小组成立之日起十日内」
-/
def check_2af68e9d832a_19 := remaining .day 10
theorem rule_2af68e9d832a_19 (used : Nat) :
    (∃ r : Int, check_2af68e9d832a_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2af68e9d832a_19 .day 9, check_2af68e9d832a_19 .day 10, check_2af68e9d832a_19 .day 11, check_2af68e9d832a_19 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第二十二条　物业管理委员会应当自成立之日起三十日内向县级物业管理主管部门备案，并可以持备案回执刻制印章。备案事项变更的，物业管理委员会应当自变更之日起十五日内书面报告备案单位。
物业管理委员会成员名单、备案以及变更情况应当及时在物业管理区域内显著位置公示，公示时间不得少于十五日。
日数余量 · 「自成立之日起三十日内」
-/
def check_2af68e9d832a_22 := remaining .day 30
theorem rule_2af68e9d832a_22 (used : Nat) :
    (∃ r : Int, check_2af68e9d832a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2af68e9d832a_22 .day 29, check_2af68e9d832a_22 .day 30, check_2af68e9d832a_22 .day 31, check_2af68e9d832a_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第二十三条　物业管理委员会自新的业主委员会产生或者原业主委员会恢复履行职责之日起停止履行职责，并于十日内向业主委员会移交相关资料和财物，移交后自动解散。
日数余量 · 「十日内」
-/
def check_2af68e9d832a_23 := remaining .day 10
theorem rule_2af68e9d832a_23 (used : Nat) :
    (∃ r : Int, check_2af68e9d832a_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2af68e9d832a_23 .day 9, check_2af68e9d832a_23 .day 10, check_2af68e9d832a_23 .day 11, check_2af68e9d832a_23 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第二十四条　单体物业或者规模较小的物业，业主或者业主大会决定对物业实施自行管理的，应当在街道办事处（镇人民政府）的监督指导下制定自行管理方案，对下列事项作出决定：
（一）自行管理的内容、标准、费用和期限；
（二）聘请专业机构的方案；
（三）业主、业主委员会的权利和义务；
（四）其他自行管理的内容。
电梯、消防、人民防空、技术安全防范等涉及人身、财产安全以及其他有特定要求的设施设备，应当按照有关规定维修和养护。
自行管理方案通过之日起三十日内应当告知街道办事处（镇人民政府），并在物业管理区域内显著位置长期公示。
日数余量 · 「自行管理方案通过之日起三十日内」
-/
def check_2af68e9d832a_24 := remaining .day 30
theorem rule_2af68e9d832a_24 (used : Nat) :
    (∃ r : Int, check_2af68e9d832a_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2af68e9d832a_24 .day 29, check_2af68e9d832a_24 .day 30, check_2af68e9d832a_24 .day 31, check_2af68e9d832a_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第二十五条　建设单位应当通过招投标的方式选聘物业服务企业。投标人少于三个或者住宅规模建筑面积小于三万平方米的，经县级物业管理主管部门批准，可以采取协议方式选聘。
建设单位应当自前期物业服务合同签订之日起三十日内，将合同报县级物业管理主管部门和发展改革部门备案。
日数余量 · 「自前期物业服务合同签订之日起三十日内」
-/
def check_2af68e9d832a_25 := remaining .day 30
theorem rule_2af68e9d832a_25 (used : Nat) :
    (∃ r : Int, check_2af68e9d832a_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2af68e9d832a_25 .day 29, check_2af68e9d832a_25 .day 30, check_2af68e9d832a_25 .day 31, check_2af68e9d832a_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第二十七条　建设单位应当在物业交付使用十五日前，与选聘的物业服务企业完成物业共用部位、共用设施设备的承接查验。物业服务企业应当按照规定履行承接查验义务。承接查验可以委托第三方专业机构进行，可以邀请业主代表以及物业管理主管部门和街道办事处（镇人民政府）派员参加。承接查验费用的承担由前期物业服务合同约定，没有约定或者约定不明的，由建设单位承担。
承接查验后，建设单位应当与物业服务企业签订物业承接查验协议，对承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等作出约定。
承接查验协议签订后十日内应当办理物业交接手续。物业服务企业应当自物业交接后三十日内向县级物业管理主管部门办理备案手续。
物业交接后，发现存在隐蔽工程质量问题，影响房屋结构安全和正常使用的，建设单位应当负责修复；给业主造成损失的，依法承担赔偿责任。物业服务企业擅自承接未经查验的物业，因物业共用部位、共用设施设备缺陷给业主造成损害的，依法承担相应的责任。
日数余量 · 「三十日内」
-/
def check_2af68e9d832a_27 := remaining .day 30
theorem rule_2af68e9d832a_27 (used : Nat) :
    (∃ r : Int, check_2af68e9d832a_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2af68e9d832a_27 .day 29, check_2af68e9d832a_27 .day 30, check_2af68e9d832a_27 .day 31, check_2af68e9d832a_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第二十九条　前期物业管理期间，有下列情形之一的，建设单位应当按照规定程序重新选聘物业服务企业：
（一）物业服务企业擅自退出的；
（二）物业服务不符合约定，建设单位要求限期整改，拒不整改或者达不到整改要求，建设单位依法提前解除合同的；
（三）物业服务企业被吊销营业执照的；
（四）法律、法规规定的其他情形。
任一情形 · 「前期物业管理期间，有下列情形之一的，建设单位应当按照规定程序重新选聘物业服务企业：」
-/
def check_2af68e9d832a_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2af68e9d832a_29 (x1 x2 x3 x4 : Bool) :
    check_2af68e9d832a_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2af68e9d832a_29, and_assoc]
example : (check_2af68e9d832a_29 false false false false, check_2af68e9d832a_29 false false false true, check_2af68e9d832a_29 true false false false) =
    (false, true, true) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第五十五条　违反本条例规定，建设单位有下列情形的，按照以下规定处理：
（一）违反本条例第十一条第四款规定，未按照规定报送文件资料的，由县级物业管理主管部门责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
（二）违反本条例第十一条第五款规定，不承担首次业主大会筹备费用的，由县级物业管理主管部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
（三）违反本条例第二十八条第一款规定，未按照规定配置必要的物业服务用房的，由县级物业管理主管部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_2af68e9d832a_55 := inBand 300000 3000000
theorem rule_2af68e9d832a_55 (fen : Nat) :
    check_2af68e9d832a_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_2af68e9d832a_55 299999, check_2af68e9d832a_55 300000, check_2af68e9d832a_55 3000000, check_2af68e9d832a_55 3000001) =
    (false, true, true, false) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第五十六条　违反本条例第十五条第一款规定，业主委员会成员侵犯业主合法权益的，按照以下规定处理：
（一）违反第二项、第三项、第四项、第六项、第七项规定的，由县级物业管理主管部门责令限期改正；逾期不改正的，给予通报批评，可以并处一千元以上三千元以下罚款。
（二）违反第五项规定，挪用、侵占物业公共收益等业主共有财产的，由县级物业管理主管部门责令退还，给予通报批评，没收违法所得，可以并处挪用、侵占数额二倍以下罚款。
（三）违反第八项规定，挪用住宅专项维修资金的，由县级物业管理主管部门依法处理。
（四）构成违反治安管理行为的，由县级公安机关依法处理。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_2af68e9d832a_56 := inBand 100000 300000
theorem rule_2af68e9d832a_56 (fen : Nat) :
    check_2af68e9d832a_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_2af68e9d832a_56 99999, check_2af68e9d832a_56 100000, check_2af68e9d832a_56 300000, check_2af68e9d832a_56 300001) =
    (false, true, true, false) := by decide

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文
第五十八条　违反本条例规定，物业服务企业有下列情形的，按照以下规定处理：
（一）违反本条例第二十七条第一款规定，承接物业未进行查验的，由县级物业管理主管部门责令限期改正。
（二）违反本条例第四十二条第一款第二项、第四项、第五项规定，未公示物业服务内容等信息或者公示失实信息的，由县级市场监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
（三）违反本条例第四十二条第一款第七项规定，未公示物业承接查验情况的，由县级物业管理主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
（四）违反本条例第四十三条第一款规定，退出物业管理未按照规定履行交接义务的，由县级物业管理主管部门责令限期改正；逾期不改正的，对物业服务企业予以通报批评，处一万元以上十万元以下罚款。
（五）违反本条例第四十三条第三款规定，被解聘的物业服务企业拒不撤出物业管理区域的，由县级物业管理主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_2af68e9d832a_58 := inBand 1000000 5000000
theorem rule_2af68e9d832a_58 (fen : Nat) :
    check_2af68e9d832a_58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2af68e9d832a_58 999999, check_2af68e9d832a_58 1000000, check_2af68e9d832a_58 5000000, check_2af68e9d832a_58 5000001) =
    (false, true, true, false) := by decide

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文
第五十三条　违反本条例第四十六条第一款第三项规定，在标价之外加价出售商品或者提供服务，收取未予标明的费用的，由市场监督管理部门责令改正，没收违法所得，可以并处五千元以下罚款。
违反本条例第四十六条第一款第四项规定，以拦截车辆、纠缠、围堵、尾随等方式向旅游者推销商品或者服务，构成违反道路交通安全管理或者治安管理行为的，由公安机关依法给予处罚。
违反本条例第四十六条第二款规定，未取得旅行社业务经营许可，从事旅行社经营业务的，由旅游主管部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b5ae21e98051_53 := inBand 1000000 10000000
theorem rule_b5ae21e98051_53 (fen : Nat) :
    check_b5ae21e98051_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b5ae21e98051_53 999999, check_b5ae21e98051_53 1000000, check_b5ae21e98051_53 10000000, check_b5ae21e98051_53 10000001) =
    (false, true, true, false) := by decide

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文
第五十五条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_0b0128ef2a8e_55 := reached 20250301
theorem rule_0b0128ef2a8e_55 (d : Nat) (h : check_0b0128ef2a8e_55 d) (later : Nat) (le : d ≤ later) :
    check_0b0128ef2a8e_55 later := reached_later h le
example : ¬ check_0b0128ef2a8e_55 20250228 ∧ check_0b0128ef2a8e_55 20250301 := by
  unfold check_0b0128ef2a8e_55 reached
  decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文
第十三条　立法规划应当在每届第一年度，年度立法计划应当在上一年十二月三十一日前，专项立法计划应当在通过之日起十日内书面报送省人民代表大会常务委员会。
制定、调整立法规划、立法计划，应当在通过前征求省人民代表大会常务委员会的意见。
调整立法规划、立法计划的，应当及时书面报送省人民代表大会常务委员会。
日数余量 · 「十日内」
-/
def check_87603b381bc0_13 := remaining .day 10
theorem rule_87603b381bc0_13 (used : Nat) :
    (∃ r : Int, check_87603b381bc0_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_87603b381bc0_13 .day 9, check_87603b381bc0_13 .day 10, check_87603b381bc0_13 .day 11, check_87603b381bc0_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文
第五十七条　市人民代表大会常务委员会对地方性法规的解释，应当在公布后三十日内报省人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_87603b381bc0_57 := remaining .day 30
theorem rule_87603b381bc0_57 (used : Nat) :
    (∃ r : Int, check_87603b381bc0_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_87603b381bc0_57 .day 29, check_87603b381bc0_57 .day 30, check_87603b381bc0_57 .day 31, check_87603b381bc0_57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第十四条　拆除工程的施工单位应当配备施工现场建筑垃圾管理人员，采取污染防治措施，按照下列规定加强施工现场管理：
（一）按照分类方案分类收集、堆放建筑垃圾。
（二）对可以回收利用的建筑垃圾落实回收利用措施。
（三）及时清运各类垃圾；不能及时清运的，采取防尘、防渗、防滑坡等措施。
（四）拆除工程完成后三十日内将建筑垃圾清运完毕。
（五）法律、法规规定的其他要求。
动迁地块拆除工程完成、垃圾清运完毕，由相关责任单位或者项目所在地镇人民政府、街道办事处负责后续环境卫生管理工作。
拆除化工、金属冶炼、农药、电镀和危险化学品生产、储存、使用等企业的建筑物、构筑物，应当严格落实污染防治责任。
日数余量 · 「三十日内」
-/
def check_3024b1473153_14 := remaining .day 30
theorem rule_3024b1473153_14 (used : Nat) :
    (∃ r : Int, check_3024b1473153_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3024b1473153_14 .day 29, check_3024b1473153_14 .day 30, check_3024b1473153_14 .day 31, check_3024b1473153_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第三十二条　本市按照国家、省有关规定实行建筑垃圾电子转移联单管理制度。
产生、收集、贮存、运输、利用、处置建筑垃圾的单位和个人转移建筑垃圾的，应当按照规定如实、实时通过固体废物污染防治信息平台填报、确认电子转移联单信息。确因特殊原因无法使用电子转移联单的，可以先使用纸质联单，并于转移行为完成后五个工作日内补录。
工作日数余量 · 「五个工作日内」
-/
def check_3024b1473153_32 := remaining .workday 5
theorem rule_3024b1473153_32 (used : Nat) :
    (∃ r : Int, check_3024b1473153_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_3024b1473153_32 .workday 4, check_3024b1473153_32 .workday 5, check_3024b1473153_32 .workday 6, check_3024b1473153_32 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第三十三条　城市管理部门应当在接到建设单位、建筑垃圾运输单位核准申请之日起二十日内，对申请事项进行审核，符合规定的，予以核准；不符合规定的，作出不予核准决定，并书面告知理由。
日数余量 · 「二十日内」
-/
def check_3024b1473153_33 := remaining .day 20
theorem rule_3024b1473153_33 (used : Nat) :
    (∃ r : Int, check_3024b1473153_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_3024b1473153_33 .day 19, check_3024b1473153_33 .day 20, check_3024b1473153_33 .day 21, check_3024b1473153_33 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第三十八条　违反本条例规定处理建筑垃圾，由城市管理部门责令改正，按照下列规定予以处罚：
（一）违反本条例第十一条第二款规定，未取得建筑垃圾处置核准，施工单位将建筑垃圾交由运输单位运输的，没收违法所得，处一万元以上十万元以下罚款。
（二）违反本条例第十一条第三款规定，施工单位未按照报备案的建筑垃圾处理方案交运建筑垃圾的，没收违法所得，处一万元以上十万元以下罚款。
（三）违反本条例第十二条规定，施工单位将建筑垃圾交由个人或者未经核准的运输单位运输的，没收违法所得，处一万元以上十万元以下罚款。
（四）违反本条例第十三条第一项、第十四条第一款第一项规定，施工单位未对建筑垃圾进行分类的，处五千元以上二万元以下罚款。
（五）违反本条例第十五条第二款规定，装修垃圾投放管理责任人委托个人或者未经核准的运输单位运输装修垃圾的，处二千元以上二万元以下罚款。
（六）违反本条例第十五条第三款规定，产生装修垃圾的单位和个人未将装修垃圾分类、袋装的，对单位处一千元以上一万元以下罚款，对个人处一百元以上一千元以下罚款；委托个人或者未经核准的运输单位运输的，对单位处二千元以上二万元以下罚款，对个人处二百元以上二千元以下罚款。
（七）违反本条例第十六条规定，将工业固体废物、生活垃圾混入建筑垃圾的，对单位处一千元以上一万元以下罚款，对个人处一百元以上五百元以下罚款。为擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧建筑垃圾提供帮助或者便利条件的，没收违法所得，可以处违法所得一倍以上五倍以下罚款；没有违法所得的，可以处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_3024b1473153_38 := inBand 500000 2000000
theorem rule_3024b1473153_38 (fen : Nat) :
    check_3024b1473153_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3024b1473153_38 499999, check_3024b1473153_38 500000, check_3024b1473153_38 2000000, check_3024b1473153_38 2000001) =
    (false, true, true, false) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第三十九条　违反本条例第十七条第三款规定，运输单位未取得建筑垃圾处置（运输）核准，擅自运输建筑垃圾的，由城市管理部门责令改正，没收违法所得，处一万元以上十万元以下罚款；个人承运建筑垃圾的，由城市管理部门责令改正，没收违法所得，处一千元以上一万元以下罚款。
违反本条例第十七条第四款规定，取得建筑垃圾处置（运输）核准的运输单位将建筑垃圾交由个人或者未经核准的运输单位运输的，由城市管理部门责令改正，没收违法所得，处一万元以上十万元以下罚款。
取得建筑垃圾处置（运输）核准的运输单位违反本条例规定运输建筑垃圾，由城市管理部门责令改正，按照下列规定对运输单位予以处罚：
（一）违反本条例第十八条第一项、第二项规定，使用不符合要求的运输车辆的，处二千元以上二万元以下罚款；
（二）违反本条例第十九条第二项规定，运输车辆未分类运输建筑垃圾的，处五百元以上五千元以下罚款；
（三）违反本条例第十九条第三项规定，沿途泄漏建筑垃圾的，处五千元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_3024b1473153_39 := inBand 100000 1000000
theorem rule_3024b1473153_39 (fen : Nat) :
    check_3024b1473153_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3024b1473153_39 99999, check_3024b1473153_39 100000, check_3024b1473153_39 1000000, check_3024b1473153_39 1000001) =
    (false, true, true, false) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第四十条　建筑垃圾贮存、利用、处置场所违反本条例规定，有下列行为，由城市管理部门责令改正，予以处罚：
（一）中转调配场所违反本条例第二十三条第一款第一项至第四项规定的，处一万元以上十万元以下罚款；
（二）港口码头违反本条例第二十三条第二款规定，不符合第一款第一项至第四项要求的，处一万元以上十万元以下罚款；
（三）资源化利用场所违反本条例第二十四条规定，不符合第二十三条第一款第一项至第四项要求的，处一万元以上十万元以下罚款；
（四）固定填埋场所违反本条例第二十五条第一款第一项至第五项规定的，处一万元以上十万元以下罚款；
（五）固定填埋场所违反本条例第二十五条第二款规定的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3024b1473153_40 := inBand 500000 5000000
theorem rule_3024b1473153_40 (fen : Nat) :
    check_3024b1473153_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3024b1473153_40 499999, check_3024b1473153_40 500000, check_3024b1473153_40 5000000, check_3024b1473153_40 5000001) =
    (false, true, true, false) := by decide

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文
第四十二条　违反本条例第三十二条第二款规定，产生、收集、贮存、运输、利用、处置建筑垃圾的单位未按照规定使用或者补录电子转移联单的，由城市管理部门责令限期改正；逾期未改正的，可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3024b1473153_42 := inBand 200000 2000000
theorem rule_3024b1473153_42 (fen : Nat) :
    check_3024b1473153_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3024b1473153_42 199999, check_3024b1473153_42 200000, check_3024b1473153_42 2000000, check_3024b1473153_42 2000001) =
    (false, true, true, false) := by decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文
第二十六条　房屋使用安全责任人违反本条例第十三条第一款规定，在装饰装修开工前未按照规定办理登记的，由住房和城乡建设部门责令改正；拒不改正的，处以五百元以上一千元以下罚款。
物业服务人违反本条例第十三条第二款规定，对危害房屋使用安全的行为劝阻、制止无效后未及时报告的，由住房和城乡建设部门责令改正，对物业服务企业处以五千元以上二万元以下罚款，对其他管理人予以通报批评。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_e2a012d66b7d_26 := inBand 50000 100000
theorem rule_e2a012d66b7d_26 (fen : Nat) :
    check_e2a012d66b7d_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_e2a012d66b7d_26 49999, check_e2a012d66b7d_26 50000, check_e2a012d66b7d_26 100000, check_e2a012d66b7d_26 100001) =
    (false, true, true, false) := by decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文
第二十七条　房屋使用安全责任人违反本条例第十六条第一款规定、建设单位违反本条例第十七条规定，不委托鉴定的，由住房和城乡建设部门责令限期改正；逾期仍不委托鉴定的，对个人可以处三千元以上一万元以下罚款，对单位可以处一万元以上五万元以下罚款；造成严重后果的，对个人处以一万元以上五万元以下罚款，对单位处以五万元以上二十万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_e2a012d66b7d_27 := inBand 300000 1000000
theorem rule_e2a012d66b7d_27 (fen : Nat) :
    check_e2a012d66b7d_27 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_e2a012d66b7d_27 299999, check_e2a012d66b7d_27 300000, check_e2a012d66b7d_27 1000000, check_e2a012d66b7d_27 1000001) =
    (false, true, true, false) := by decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文
第二十八条　鉴定单位及其鉴定人员违反本条例第十八条第二款规定，出具虚假鉴定报告的，由住房和城乡建设部门责令改正，没收违法所得，并对鉴定单位处以一万元以上十万元以下罚款，对鉴定人员处以三千元以上一万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e2a012d66b7d_28 := inBand 1000000 10000000
theorem rule_e2a012d66b7d_28 (fen : Nat) :
    check_e2a012d66b7d_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e2a012d66b7d_28 999999, check_e2a012d66b7d_28 1000000, check_e2a012d66b7d_28 10000000, check_e2a012d66b7d_28 10000001) =
    (false, true, true, false) := by decide

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文
第二十九条　房屋使用安全责任人违反本条例第二十条第一款规定，拒绝或者怠于治理危险房屋的，由住房和城乡建设部门责令限期治理；逾期仍不治理的，对个人处以五千元以上三万元以下罚款，对单位处以三万元以上十万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_e2a012d66b7d_29 := inBand 500000 3000000
theorem rule_e2a012d66b7d_29 (fen : Nat) :
    check_e2a012d66b7d_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_e2a012d66b7d_29 499999, check_e2a012d66b7d_29 500000, check_e2a012d66b7d_29 3000000, check_e2a012d66b7d_29 3000001) =
    (false, true, true, false) := by decide

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文
第三十九条　违反本条例第二十二条第一款第一项至第六项规定的行为，按照下列规定予以处罚：
（一）携犬出户不系犬绳的，由公安机关责令改正，可以处五十元以上五百元以下罚款；
（二）携犬出户不即时清除犬只粪便的，由城市管理部门责令改正，可以处二十元以上二百元以下罚款；
（三）养犬人未采取有效措施制止犬吠干扰他人正常生活的，由公安机关处警告，警告后不改正的，处二百元以上五百元以下罚款；
（四）携犬进入学校、医院、文化艺术场馆、体育场馆、商场、饭店、农贸市场等人员密集场所或者乘坐公共汽车等公共交通工具的，由公安机关责令改正，可以处警告或者五十元以上二百元以下罚款；
（五）携犬乘坐电梯不采取怀抱犬只、为犬戴嘴套或者将犬装入犬笼、犬袋等措施避让他人的，由公安机关责令改正，可以处警告或者五十元以上二百元以下罚款；
（六）在禁养区内饲养禁养犬只的，由公安机关责令限期改正，逾期不改正的，没收犬只，可以并处五百元以上五千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_1aff33edb91e_39 := inBand 5000 50000
theorem rule_1aff33edb91e_39 (fen : Nat) :
    check_1aff33edb91e_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1aff33edb91e_39 4999, check_1aff33edb91e_39 5000, check_1aff33edb91e_39 50000, check_1aff33edb91e_39 50001) =
    (false, true, true, false) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第五十七条　违反本条例第二十二条第三款规定，通过擅自设置地桩、地锁等方式，侵占城市道路规划红线与建筑物之间属于建设单位所有或者业主共有的开放式场地上的停车泊位的，由城市管理部门责令限期改正，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_ce0b4a0c23b1_57 := inBand 5000 50000
theorem rule_ce0b4a0c23b1_57 (fen : Nat) :
    check_ce0b4a0c23b1_57 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ce0b4a0c23b1_57 4999, check_ce0b4a0c23b1_57 5000, check_ce0b4a0c23b1_57 50000, check_ce0b4a0c23b1_57 50001) =
    (false, true, true, false) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第五十九条　违反本条例第三十五条第一款规定，公共停车场、公共建筑物配建的专用停车场、经营性专用停车场的经营管理者，未按照要求配备信息化管理设施，未接入城市智慧停车管理系统，或者未实时、准确上传和更新停车数据的，由城市管理部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_ce0b4a0c23b1_59 := inBand 200000 1000000
theorem rule_ce0b4a0c23b1_59 (fen : Nat) :
    check_ce0b4a0c23b1_59 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ce0b4a0c23b1_59 199999, check_ce0b4a0c23b1_59 200000, check_ce0b4a0c23b1_59 1000000, check_ce0b4a0c23b1_59 1000001) =
    (false, true, true, false) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第六十条　违反本条例第三十六条第一项至第三项规定，公共停车场、经营性专用停车场的经营管理者未遵守服务规定的，由城市管理部门责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_ce0b4a0c23b1_60 := inBand 50000 200000
theorem rule_ce0b4a0c23b1_60 (fen : Nat) :
    check_ce0b4a0c23b1_60 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_ce0b4a0c23b1_60 49999, check_ce0b4a0c23b1_60 50000, check_ce0b4a0c23b1_60 200000, check_ce0b4a0c23b1_60 200001) =
    (false, true, true, false) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第六十一条　违反本条例第三十七条第一款规定，擅自停止使用公共停车场、专用停车场或者擅自改变用途的，由公安机关交通管理部门从停用或者改变之日起按每日每平方米五元处以罚款，责令限期恢复。
违反本条例第三十七条第二款规定，停车场停止使用，经营管理者未按照要求向社会公告，或者未即时拆除停车场标志牌的，由城市管理部门责令限期改正；逾期未改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ce0b4a0c23b1_61 := inBand 20000 100000
theorem rule_ce0b4a0c23b1_61 (fen : Nat) :
    check_ce0b4a0c23b1_61 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ce0b4a0c23b1_61 19999, check_ce0b4a0c23b1_61 20000, check_ce0b4a0c23b1_61 100000, check_ce0b4a0c23b1_61 100001) =
    (false, true, true, false) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第六十二条　违反本条例第四十六条第四款规定，在住宅小区业主共有的停车泊位、道路或者其他场地擅自设置地桩、地锁等障碍物，影响停车或者车辆通行的，由城市管理部门责令限期改正；逾期未改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_ce0b4a0c23b1_62 := inBand 5000 50000
theorem rule_ce0b4a0c23b1_62 (fen : Nat) :
    check_ce0b4a0c23b1_62 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ce0b4a0c23b1_62 4999, check_ce0b4a0c23b1_62 5000, check_ce0b4a0c23b1_62 50000, check_ce0b4a0c23b1_62 50001) =
    (false, true, true, false) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第六十三条　违反本条例第四十七条规定，有下列行为之一的，由城市管理部门责令改正，并按照以下规定处罚：
（一）通过擅自设置地桩、地锁等障碍物、擅自施划标线等方式侵占道路以外的公共场地，作为停车泊位使用的，处五十元以上五百元以下罚款；
（二）通过擅自圈地、划片等方式侵占道路以外的公共场地，作为停车泊位收费的，没收违法所得，并处五百元以上三千元以下罚款；
（三）擅自利用免费的公共停车场、道路临时停车泊位收费的，没收违法所得，并处五百元以上三千元以下罚款。
任一情形 · 「违反本条例第四十七条规定，有下列行为之一的，由城市管理部门责令改正，并按照以下规定处罚：」
-/
def check_ce0b4a0c23b1_63 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ce0b4a0c23b1_63 (x1 x2 x3 : Bool) :
    check_ce0b4a0c23b1_63 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ce0b4a0c23b1_63, and_assoc]
example : (check_ce0b4a0c23b1_63 false false false, check_ce0b4a0c23b1_63 false false true, check_ce0b4a0c23b1_63 true false false) =
    (false, true, true) := by decide

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文
第六十五条　违反本条例第五十二条第二款规定，在免费道路临时停车泊位持续停车超过四十八小时的，由公安机关交通管理部门责令改正；拒不改正的，处二百元罚款。
违反本条例第五十二条第三款规定，在免费公共停车场持续停车超过二十日的，由城市管理部门责令改正；拒不改正的，处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_ce0b4a0c23b1_65 := inBand 5000 50000
theorem rule_ce0b4a0c23b1_65 (fen : Nat) :
    check_ce0b4a0c23b1_65 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_ce0b4a0c23b1_65 4999, check_ce0b4a0c23b1_65 5000, check_ce0b4a0c23b1_65 50000, check_ce0b4a0c23b1_65 50001) =
    (false, true, true, false) := by decide

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文
第三十条　违反本条例第十八条规定，未兴建等效替代水域工程的，由水行政主管部门责令限期改正，处一万元以上十万元以下罚款；逾期不改正的，由水行政主管部门代为实施，所需费用由违法单位和个人承担。
违反本条例第十八条规定，等效替代水域工程未经验收或者验收不合格投入使用的，由水行政主管部门责令停止违法行为，采取补救措施，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_39f3af7ad3ce_30 := inBand 1000000 10000000
theorem rule_39f3af7ad3ce_30 (fen : Nat) :
    check_39f3af7ad3ce_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_39f3af7ad3ce_30 999999, check_39f3af7ad3ce_30 1000000, check_39f3af7ad3ce_30 10000000, check_39f3af7ad3ce_30 10000001) =
    (false, true, true, false) := by decide

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文
第三十一条　违反本条例第十九条第二款规定，在涵闸、抽水站管理范围内的禁止区域或者禁止时段擅自摆摊设点、违规停放机动车辆、游泳的，由水行政主管部门责令停止违法行为，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_39f3af7ad3ce_31 := inBand 5000 20000
theorem rule_39f3af7ad3ce_31 (fen : Nat) :
    check_39f3af7ad3ce_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_39f3af7ad3ce_31 4999, check_39f3af7ad3ce_31 5000, check_39f3af7ad3ce_31 20000, check_39f3af7ad3ce_31 20001) =
    (false, true, true, false) := by decide

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文
第三十二条　违反本条例第二十四条第三款规定，阻断防汛通道的，由水行政主管部门责令限期改正；逾期不改正的，由水行政主管部门依法清除障碍，所需费用由违法单位或者个人承担，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_39f3af7ad3ce_32 := inBand 1000000 5000000
theorem rule_39f3af7ad3ce_32 (fen : Nat) :
    check_39f3af7ad3ce_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_39f3af7ad3ce_32 999999, check_39f3af7ad3ce_32 1000000, check_39f3af7ad3ce_32 5000000, check_39f3af7ad3ce_32 5000001) =
    (false, true, true, false) := by decide

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文
第三十二条　火灾事故发生后三日内，市、县级人民政府按照有关规定根据火灾事故调查处理需要组织成立调查组，或者授权消防救援部门组织调查组进行调查。造成人员死亡或者产生社会影响的一般火灾事故，市人民政府可以提级调查。
火灾事故属于生产安全事故的，按照有关法律、法规的规定调查处理。
日数余量 · 「三日内」
-/
def check_499aab650e6e_32 := remaining .day 3
theorem rule_499aab650e6e_32 (used : Nat) :
    (∃ r : Int, check_499aab650e6e_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_499aab650e6e_32 .day 2, check_499aab650e6e_32 .day 3, check_499aab650e6e_32 .day 4, check_499aab650e6e_32 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文
第三十六条　个体工商户违反本条例第十一条第一款的规定，未按照标准配置消防设施、器材或者未保持消防设施、器材完好有效的，由消防救援部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_499aab650e6e_36 := inBand 50000 500000
theorem rule_499aab650e6e_36 (fen : Nat) :
    check_499aab650e6e_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_499aab650e6e_36 49999, check_499aab650e6e_36 50000, check_499aab650e6e_36 500000, check_499aab650e6e_36 500001) =
    (false, true, true, false) := by decide

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文
第三十七条　个人违反本条例第十六条第一款的规定，有下列情形之一的，由消防救援部门责令改正，可以处警告或者五百元以下罚款：
（一）在公共门厅、楼道、楼梯间等疏散通道、安全出口、消防车通道及其两侧影响通行的区域停放电动自行车或者为其充电；
（二）携带电动自行车或者其蓄电池进入乘客电梯。
单位有前款第一项行为的，由消防救援部门责令改正，可以处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_499aab650e6e_37 := inBand 500000 5000000
theorem rule_499aab650e6e_37 (fen : Nat) :
    check_499aab650e6e_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_499aab650e6e_37 499999, check_499aab650e6e_37 500000, check_499aab650e6e_37 5000000, check_499aab650e6e_37 5000001) =
    (false, true, true, false) := by decide

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文
第三十九条　违反本条例第二十八条第二款的规定，擅自拆除或者停用联网设施或者传输网络的，由消防救援部门责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_499aab650e6e_39 := inBand 100000 500000
theorem rule_499aab650e6e_39 (fen : Nat) :
    check_499aab650e6e_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_499aab650e6e_39 99999, check_499aab650e6e_39 100000, check_499aab650e6e_39 500000, check_499aab650e6e_39 500001) =
    (false, true, true, false) := by decide

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文
第四十一条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_499aab650e6e_41 := reached 20260301
theorem rule_499aab650e6e_41 (d : Nat) (h : check_499aab650e6e_41 d) (later : Nat) (le : d ≤ later) :
    check_499aab650e6e_41 later := reached_later h le
example : ¬ check_499aab650e6e_41 20260228 ∧ check_499aab650e6e_41 20260301 := by
  unfold check_499aab650e6e_41 reached
  decide

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文
第三十八条　违反本条例第十四条规定，未经风景区管理机构审核，在风景区从事建设活动的，由风景区管理机构责令停止建设、限期拆除，对个人处二万元以上五万元以下罚款，对单位处二十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_a3db6795d574_38 := inBand 2000000 5000000
theorem rule_a3db6795d574_38 (fen : Nat) :
    check_a3db6795d574_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_a3db6795d574_38 1999999, check_a3db6795d574_38 2000000, check_a3db6795d574_38 5000000, check_a3db6795d574_38 5000001) =
    (false, true, true, false) := by decide

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文
第四十条　违反本条例第二十七条第一款规定，施工单位在施工过程中，对周围景物、植被、水体和地形地貌造成破坏的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，处二万元以上十万元以下罚款；逾期未恢复原状或者采取有效措施的，由风景区管理机构责令停止施工。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_a3db6795d574_40 := inBand 2000000 10000000
theorem rule_a3db6795d574_40 (fen : Nat) :
    check_a3db6795d574_40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a3db6795d574_40 1999999, check_a3db6795d574_40 2000000, check_a3db6795d574_40 10000000, check_a3db6795d574_40 10000001) =
    (false, true, true, false) := by decide

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文
第四十一条　违反本条例第二十八条第一款规定，有下列行为之一的，由风景区管理机构责令停止违法行为、恢复原状或者采取其他补救措施，并按照以下规定处罚：
（一）炸鱼、毒鱼、电鱼、设网捕鱼、使用抛钩等危险方式捕鱼的，没收渔具和渔获物。对炸鱼、毒鱼的，并处一千元以上五千元以下罚款；对电鱼、设网捕鱼的，并处二百元以上一千元以下罚款；对使用抛钩等危险方式捕鱼的，并处五十元以上二百元以下罚款。
（二）擅自航行、停泊、水上作业或者进行水上滑板等活动的，处二百元以上一千元以下罚款。
（三）在禁止区域或者时段游泳、垂钓，经劝阻教育拒不改正的，可以处五十元以上二百元以下罚款。
（四）损坏树木花草、破坏绿化设施的，可以处损失额一倍以上五倍以下罚款；擅自占用绿地的，可以处所占绿地面积每平方米五百元以上一千元以下罚款，擅自占用广场、步道、水域的，可以处五十元以上二百元以下罚款。
（五）在景物、建（构）筑物和设施上涂写、刻画，攀爬、刻划树木，擅自张贴、悬挂、晾晒物品的，处五十元罚款；踩踏观赏草坪等禁止进入的绿地，经劝阻教育拒不改正的，可以处二十元以上五十元以下罚款。
（六）乱扔垃圾的，处五十元罚款；随地便溺的，可以处二十元以上二百元以下罚款；焚烧落叶等物质的，可以处五百元以上二千元以下罚款。
（七）在公园、绿地、广场、步道违规停放车辆的，机动车辆可以处五十元罚款，非机动车辆可以处二十元罚款。
（八）未经批准饲养家禽、家畜的，每只处二十元以上五十元以下罚款。
（九）携犬不束牵引绳的，可以处五十元以上五百元以下罚款；不清理宠物粪便的，可以处二十元以上二百元以下罚款；携犬进入禁止区域的，可以处警告或者五十元以上二百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_a3db6795d574_41 := inBand 100000 500000
theorem rule_a3db6795d574_41 (fen : Nat) :
    check_a3db6795d574_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_a3db6795d574_41 99999, check_a3db6795d574_41 100000, check_a3db6795d574_41 500000, check_a3db6795d574_41 500001) =
    (false, true, true, false) := by decide

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文
第四十二条　违反本条例第二十九条规定，未经风景区管理机构审核，在风景区内进行相关活动的，由风景区管理机构责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a3db6795d574_42 := inBand 5000000 10000000
theorem rule_a3db6795d574_42 (fen : Nat) :
    check_a3db6795d574_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a3db6795d574_42 4999999, check_a3db6795d574_42 5000000, check_a3db6795d574_42 10000000, check_a3db6795d574_42 10000001) =
    (false, true, true, false) := by decide

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文
第四十三条　违反本条例第三十五条第二款、第三款规定，经风景区管理机构同意从事经营活动的单位或者个人，未按照指定地点、区域和管理规定从事经营活动的，由风景区管理机构责令限期改正，逾期不改正的，处二百元以上二千元以下罚款；擅自在风景区内的公园、绿地、广场、步道摆摊设点的，由风景区管理机构责令改正，拒不改正的，处二十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_a3db6795d574_43 := inBand 20000 200000
theorem rule_a3db6795d574_43 (fen : Nat) :
    check_a3db6795d574_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_a3db6795d574_43 19999, check_a3db6795d574_43 20000, check_a3db6795d574_43 200000, check_a3db6795d574_43 200001) =
    (false, true, true, false) := by decide

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文
第十五条　违反本条例规定，有下列情形之一的，由公安部门责令改正，处一百元以上五百元以下罚款：
（一）违反本条例第四条、第五条第一款、第八条的规定，在禁止燃放区域、地点燃放烟花爆竹；
（二）违反本条例第七条、第八条的规定，在限制燃放区域的禁止时间燃放烟花爆竹、燃放禁止种类的烟花爆竹；
（三）违反本条例第九条第一款的规定，违反燃放要求燃放烟花爆竹。
违反本条例第六条的规定，在禁止燃放时间燃放烟花爆竹的，按照前款规定从重处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_c4bf616964bd_15 := inBand 10000 50000
theorem rule_c4bf616964bd_15 (fen : Nat) :
    check_c4bf616964bd_15 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_c4bf616964bd_15 9999, check_c4bf616964bd_15 10000, check_c4bf616964bd_15 50000, check_c4bf616964bd_15 50001) =
    (false, true, true, false) := by decide

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文
第十六条　违反本条例第十一条的规定，烟花爆竹批发企业向限制燃放区域的零售经营者供应禁止燃放种类的烟花爆竹的，由应急管理部门责令改正，处二万元以上十万元以下罚款，并没收非法经营的物品及违法所得。
违反本条例第十二条第一款的规定，限制燃放区域内的零售经营者销售禁止燃放种类的烟花爆竹的，由应急管理部门责令改正，处一千元以上五千元以下罚款，并没收非法经营的物品及违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c4bf616964bd_16 := inBand 2000000 10000000
theorem rule_c4bf616964bd_16 (fen : Nat) :
    check_c4bf616964bd_16 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c4bf616964bd_16 1999999, check_c4bf616964bd_16 2000000, check_c4bf616964bd_16 10000000, check_c4bf616964bd_16 10000001) =
    (false, true, true, false) := by decide

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文
第四条　赔偿权利人指定的部门或者机构在发现或者收到生态环境损害赔偿案件线索后，应当在三十日内完成生态环境损害初步核查。对造成生态环境损害的，应当在七个工作日内立案，启动生态环境损害赔偿程序。
赔偿权利人指定的部门或者机构发现不属于本单位职责范围的生态环境损害赔偿案件，应当在十五日内移送有关单位，受移送的单位应当接收；受移送的单位认为不属于本单位职责范围的，应当报请赔偿权利人指定。
日数余量 · 「三十日内」
-/
def check_7e454b7ad512_4 := remaining .day 30
theorem rule_7e454b7ad512_4 (used : Nat) :
    (∃ r : Int, check_7e454b7ad512_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7e454b7ad512_4 .day 29, check_7e454b7ad512_4 .day 30, check_7e454b7ad512_4 .day 31, check_7e454b7ad512_4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文
第十四条　有下列情形之一的，赔偿权利人指定的部门或者机构可以依法向人民法院提起生态环境损害赔偿诉讼：
（一）赔偿义务人明确表示不同意磋商或者赔偿；
（二）经三次磋商，或者从磋商告知书送达之日起满九十日，未能就生态环境损害赔偿达成一致意见。
任一情形 · 「有下列情形之一的，赔偿权利人指定的部门或者机构可以依法向人民法院提起生态环境损害赔偿诉讼：」
-/
def check_7e454b7ad512_14 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7e454b7ad512_14 (x1 x2 : Bool) :
    check_7e454b7ad512_14 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7e454b7ad512_14]
example : (check_7e454b7ad512_14 false false, check_7e454b7ad512_14 false true, check_7e454b7ad512_14 true false) =
    (false, true, true) := by decide

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文
第十五条　违反本条例第七条第二款规定的，由生态环境主管部门责令停止违法行为、限期恢复原状，处一万元以上三万元以下的罚款。
违反本条例第七条第三款规定的，由生态环境主管部门责令停止违法行为、限期恢复原状，处二千元以上一万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_e4888f7058ec_15 := inBand 1000000 3000000
theorem rule_e4888f7058ec_15 (fen : Nat) :
    check_e4888f7058ec_15 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e4888f7058ec_15 999999, check_e4888f7058ec_15 1000000, check_e4888f7058ec_15 3000000, check_e4888f7058ec_15 3000001) =
    (false, true, true, false) := by decide

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文
第十七条　违反本条例第十条第一款规定的，由生态环境主管部门责令改正，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_e4888f7058ec_17 := inBand 100000 500000
theorem rule_e4888f7058ec_17 (fen : Nat) :
    check_e4888f7058ec_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_e4888f7058ec_17 99999, check_e4888f7058ec_17 100000, check_e4888f7058ec_17 500000, check_e4888f7058ec_17 500001) =
    (false, true, true, false) := by decide

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文
第五十二条　本条例自2025年4月26日起施行。
施行日 · 「本条例自2025年4月26日起施行。」
-/
def check_6d630212b1b1_52 := reached 20250426
theorem rule_6d630212b1b1_52 (d : Nat) (h : check_6d630212b1b1_52 d) (later : Nat) (le : d ≤ later) :
    check_6d630212b1b1_52 later := reached_later h le
example : ¬ check_6d630212b1b1_52 20250425 ∧ check_6d630212b1b1_52 20250426 := by
  unfold check_6d630212b1b1_52 reached
  decide

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文
第五十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_84f95c50e780_58 := reached 20240101
theorem rule_84f95c50e780_58 (d : Nat) (h : check_84f95c50e780_58 d) (later : Nat) (le : d ≤ later) :
    check_84f95c50e780_58 later := reached_later h le
example : ¬ check_84f95c50e780_58 20231231 ∧ check_84f95c50e780_58 20240101 := by
  unfold check_84f95c50e780_58 reached
  decide

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文
第六条　入网餐饮服务提供者应当在第三方平台、自建网站的经营活动主页面显著位置公示名称、地址、电子营业执照、食品经营许可证或者小餐饮信息公示卡、食品安全量化分级信息，同时鼓励公示有无堂食、实体经营门店照片、食品加工制作场所照片等信息，相关信息应当真实、完整、清晰。
公示信息发生变更的，入网餐饮服务提供者应当在三个工作日内在自建网站更新信息或者向第三方平台提供者提交变更后的信息，第三方平台提供者应当在七个工作日内进行核验、更新。
工作日数余量 · 「三个工作日内」
-/
def check_c4a38278fade_6 := remaining .workday 3
theorem rule_c4a38278fade_6 (used : Nat) :
    (∃ r : Int, check_c4a38278fade_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c4a38278fade_6 .workday 2, check_c4a38278fade_6 .workday 3, check_c4a38278fade_6 .workday 4, check_c4a38278fade_6 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文
第十二条　存在食品安全违法行为的入网餐饮服务提供者，完成整改后向食品安全监督管理部门提出核查申请的，食品安全监督管理部门应当在收到申请之日起五个工作日内核查完毕，并将核查结果告知第三方平台提供者。
工作日数余量 · 「五个工作日内」
-/
def check_c4a38278fade_12 := remaining .workday 5
theorem rule_c4a38278fade_12 (used : Nat) :
    (∃ r : Int, check_c4a38278fade_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c4a38278fade_12 .workday 4, check_c4a38278fade_12 .workday 5, check_c4a38278fade_12 .workday 6, check_c4a38278fade_12 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文
第十五条　违反本条例第六条第一款规定，小餐饮未公示电子营业执照、小餐饮信息公示卡的，由食品安全监督管理部门责令改正；拒不改正的，处二百元以上一千元以下罚款。
违反本条例第六条第一款规定，其他入网餐饮服务提供者未公示电子营业执照、食品经营许可证的，由食品安全监督管理部门责令限期改正，可以处一万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c4a38278fade_15 := inBand 20000 100000
theorem rule_c4a38278fade_15 (fen : Nat) :
    check_c4a38278fade_15 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c4a38278fade_15 19999, check_c4a38278fade_15 20000, check_c4a38278fade_15 100000, check_c4a38278fade_15 100001) =
    (false, true, true, false) := by decide

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文
第十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_c4a38278fade_17 := reached 20250301
theorem rule_c4a38278fade_17 (d : Nat) (h : check_c4a38278fade_17 d) (later : Nat) (le : d ≤ later) :
    check_c4a38278fade_17 later := reached_later h le
example : ¬ check_c4a38278fade_17 20250228 ∧ check_c4a38278fade_17 20250301 := by
  unfold check_c4a38278fade_17 reached
  decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文
第二十四条　在控制保护区内进行下列建设（作业）活动，依法需要申请行政许可的，有关主管部门应当在行政许可前书面征求轨道交通经营单位的意见，轨道交通经营单位应当在有关主管部门规定的期限内书面答复；不需要行政许可的，建设（作业）单位应当在施工前书面征求轨道交通经营单位的意见，轨道交通经营单位应当在五个工作日内书面答复：
（一）新建、扩建、改建或者拆除建（构）筑物；
（二）挖掘、爆破、地基加固、打井取水、基坑施工、桩基础施工、钻探、灌浆、喷锚、地下顶进作业；
（三）修建塘堰、开挖河道水渠、取（弃）土、地面堆载、采石挖砂、疏浚河道（日常维护、养护、疏浚作业除外）；
（四）敷设或者搭架管线、吊装等架空作业；
（五）大面积增加或者减少建（构）筑物载荷的活动；
（六）大型起重设施的运输；
（七）其他可能危害轨道交通设施安全的活动。
工作日数余量 · 「五个工作日内」
-/
def check_512384e65fdf_24 := remaining .workday 5
theorem rule_512384e65fdf_24 (used : Nat) :
    (∃ r : Int, check_512384e65fdf_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_512384e65fdf_24 .workday 4, check_512384e65fdf_24 .workday 5, check_512384e65fdf_24 .workday 6, check_512384e65fdf_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文
第三十七条　轨道交通经营单位和交通运输主管部门应当建立乘客投诉受理制度。
轨道交通经营单位接到乘客投诉后应当及时处理，并在七个工作日内将处理结果告知乘客。乘客对答复有异议的，可以向交通运输主管部门申诉。
交通运输主管部门接到乘客投诉、申诉后应当及时处理，并在十五个工作日内将处理结果告知乘客。
工作日数余量 · 「七个工作日内」
-/
def check_512384e65fdf_37 := remaining .workday 7
theorem rule_512384e65fdf_37 (used : Nat) :
    (∃ r : Int, check_512384e65fdf_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_512384e65fdf_37 .workday 6, check_512384e65fdf_37 .workday 7, check_512384e65fdf_37 .workday 8, check_512384e65fdf_37 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文
第四十三条　禁止下列危害轨道交通设施设备安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、通风亭、冷却塔、变电站、管线、护栏护网等设施；
（二）损坏车辆、机电、电缆、自动售检票等设备，干扰通信信号、视频监控设备等系统；
（三）擅自在高架桥梁以及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（四）伪造、损坏、移动、遮盖安全标志、监测设施以及安全防护设备；
（五）在轨道交通线路上私设道口或者平交过道；
（六）其他危害轨道交通设施设备安全的行为。
禁止行为 · 「禁止下列危害轨道交通设施设备安全的行为：」
-/
def check_512384e65fdf_43 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_512384e65fdf_43 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_512384e65fdf_43 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_512384e65fdf_43, and_assoc]
example : (check_512384e65fdf_43 false false false false false false, check_512384e65fdf_43 false false false false false true, check_512384e65fdf_43 true false false false false false) =
    (false, true, true) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文
第四十四条　禁止下列危害轨道交通运营安全的行为：
（一）非法拦截列车、阻断运营；
（二）故意阻碍列车车门、站台门开启或者关闭，强行上下车；
（三）擅自进入隧道、轨道、驾驶室、控制中心、车辆基地或者其他有禁止进入标志的区域；
（四）擅自操作有警示标志的按钮、开关装置，在非紧急状态下动用紧急或者安全装置；
（五）攀爬、跨越或者钻越围墙、栏杆、护栏、护网、站台门、验票机、列车等；
（六）在轨道上放置、丢弃障碍物，向轨道、列车以及其他设施投掷物品；
（七）非法携带枪支、弹药、管制器具等进站、乘车；
（八）携带易燃、易爆、有毒、有害、腐蚀性、放射性以及传染病病原体等危险物品进站、乘车；
（九）在通风口、车站出入口五十米范围内存放前项所列的物品；
（十）其他危害轨道交通运营安全的行为。
禁止行为 · 「禁止下列危害轨道交通运营安全的行为：」
-/
def check_512384e65fdf_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_512384e65fdf_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_512384e65fdf_44 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_512384e65fdf_44, and_assoc]
example : (check_512384e65fdf_44 false false false false false false false false false false, check_512384e65fdf_44 false false false false false false false false false true, check_512384e65fdf_44 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文
第五十一条　违反本条例第二十五条第一款、第二款规定，在控制保护区进行建设（作业）活动，建设（作业）单位未制定轨道交通设施保护方案或者方案未经轨道交通经营单位同意、未按照轨道交通经营单位同意的方案实施、未按照规定进行安全监测、未及时消除安全隐患的，由住房和城乡建设主管部门责令改正，在控制保护区（不含特别保护区）发生的行为，处二万元以上十万元以下罚款；在特别保护区发生的行为，处五万元以上二十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_512384e65fdf_51 := inBand 2000000 10000000
theorem rule_512384e65fdf_51 (fen : Nat) :
    check_512384e65fdf_51 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_512384e65fdf_51 1999999, check_512384e65fdf_51 2000000, check_512384e65fdf_51 10000000, check_512384e65fdf_51 10000001) =
    (false, true, true, false) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文
第五十二条　违反本条例规定，轨道交通经营单位有下列行为之一的，由交通运输主管部门责令限期改正，逾期未改正的，处二千元以上一万元以下罚款：
（一）违反第二十七条第一款规定，未建立控制保护区日常巡查制度或者未按照要求开展日常巡查并进行全过程记录；
（二）违反第三十条第一款第一项规定，未按照要求向社会公布运营服务质量承诺事项，并在运营服务中全面履行承诺；
（三）违反第三十条第一款第五项规定，未按照规定向乘客提供运营服务和安全应急等信息，及时告知安全运输注意事项；
（四）违反第三十一条规定，未将列车运行图报市交通运输主管部门备案、调整运行图严重影响服务质量未向市交通运输主管部门说明理由；
（五）违反第三十七条第一款、第二款规定，未建立乘客投诉受理制度或者未及时处理乘客投诉并将处理结果告知乘客；
（六）违反第三十八条第一款规定，未按时向市交通运输主管部门报告上一年度运营服务质量承诺履行情况；
（七）违反第四十八条第三款规定，采取限流、甩站、封站、暂停运营等措施未及时向社会公告或者封站、暂停运营未及时向市公安机关、交通运输主管部门报告。
任一情形 · 「违反本条例规定，轨道交通经营单位有下列行为之一的，由交通运输主管部门责令限期改正，逾期未改正的，处二千元以上一万元以下罚款：」
-/
def check_512384e65fdf_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_512384e65fdf_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_512384e65fdf_52 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_512384e65fdf_52, and_assoc]
example : (check_512384e65fdf_52 false false false false false false false, check_512384e65fdf_52 false false false false false false true, check_512384e65fdf_52 true false false false false false false) =
    (false, true, true) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文
第五十五条　违反本条例第三十五条第一款规定，在车站、列车或者其他轨道交通设施内，有下列影响环境卫生、运营秩序、污损设施的行为之一的，由轨道交通经营单位责令改正，按照以下规定处罚：
（一）违反第一项至第五项规定的，可以处警告或者五十元以上二百元以下罚款；
（二）违反第六项规定的，可以对单位处五百元以上二千元以下罚款，对个人处一百元以上五百元以下罚款；
（三）违反第七项、第八项规定的，处一百元以上五百元以下罚款；
（四）违反第九项规定的，可以处一百元以上一千元以下罚款；
（五）违反第十项规定的，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_512384e65fdf_55 := inBand 5000 20000
theorem rule_512384e65fdf_55 (fen : Nat) :
    check_512384e65fdf_55 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_512384e65fdf_55 4999, check_512384e65fdf_55 5000, check_512384e65fdf_55 20000, check_512384e65fdf_55 20001) =
    (false, true, true, false) := by decide

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文
第五十七条　违反本条例第四十五条规定，使用高架线路桥下空间危害轨道交通运营安全，或者地面、高架线路沿线建（构）筑物、植物妨碍行车瞭望、侵入轨道交通线路限界的，由交通运输主管部门责令相关责任人限期改正，逾期未改正的，对个人处二百元以上一千元以下罚款，对单位处二千元以上一万元以下罚款；情节严重的，对个人处一千元以上五千元以下罚款，对单位处一万元以上三万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_512384e65fdf_57 := inBand 20000 100000
theorem rule_512384e65fdf_57 (fen : Nat) :
    check_512384e65fdf_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_512384e65fdf_57 19999, check_512384e65fdf_57 20000, check_512384e65fdf_57 100000, check_512384e65fdf_57 100001) =
    (false, true, true, false) := by decide

/- 《江苏南通狼山国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401819398fbe90cf8
原文
第二十二条　违反本条例第十一条第一款规定，有下列行为之一的，由森林公园管理机构责令停止违法行为、恢复原状或者采取其他补救措施，并按照以下规定处罚：
（一）擅自采折、采挖花草、竹笋、药材等植物的，处二十元以上二百元以下罚款。
（二）燃放孔明灯或者在非指定区域焚烧香蜡纸烛的，处二百元以上一千元以下罚款；在非指定的吸烟区吸烟的，处五十元以上五百元以下罚款。
（三）在禁止水域游泳、垂钓的，处五十元以上二百元以下罚款；在禁止水域捕鱼的，没收渔具和渔获物，并处一百元以上五百元以下罚款。
（四）擅自摆摊设点、兜售物品的，处二十元以上二百元以下罚款。
（五）携犬不束牵引绳的，可以处五十元以上五百元以下罚款；不清理宠物粪便的，可以处二十元以上二百元以下罚款；携犬进入封闭区域的，可以处警告或者五十元以上二百元以下罚款。
（六）擅自在未开放区域开展野外探险、攀岩等危险活动的，处二百元以上二千元以下罚款。
（七）在道路以外违规停放车辆的，机动车处五十元罚款，非机动车处二十元罚款。
违反本条例第十一条第一款第五项规定，森林防火期内擅自在防火区野外用火的，由林业主管部门依法处理。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_8ff9306daebf_22 := inBand 20000 100000
theorem rule_8ff9306daebf_22 (fen : Nat) :
    check_8ff9306daebf_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_8ff9306daebf_22 19999, check_8ff9306daebf_22 20000, check_8ff9306daebf_22 100000, check_8ff9306daebf_22 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
