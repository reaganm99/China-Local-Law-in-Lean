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

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文
第二十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_97295f9ae7d5_27 := reached 20260101
theorem rule_97295f9ae7d5_27 (d : Nat) (h : check_97295f9ae7d5_27 d) (later : Nat) (le : d ≤ later) :
    check_97295f9ae7d5_27 later := reached_later h le
example : ¬ check_97295f9ae7d5_27 20251231 ∧ check_97295f9ae7d5_27 20260101 := by
  unfold check_97295f9ae7d5_27 reached
  decide

/- 《淮安市住宅小区电动自行车充电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4
原文
第五条　电动自行车使用人应当在符合消防要求的场所充电，遵守充电安全规定，服从管理，履行充电安全义务。
在住宅小区范围内，禁止下列行为：
（一）在建筑物的公共门厅、疏散通道、公共走道、楼梯间、安全出口等公共区域停放电动自行车或者为电动自行车充电；
（二）私拉电线和插座为电动自行车充电；
（三）携带电动自行车或者电动自行车蓄电池乘坐电梯、入户充电；
（四）损坏、挪用或者擅自拆除电动自行车集中充电设施；
（五）其他违反消防安全规定的电动自行车充电行为。
禁止行为 · 「在住宅小区范围内，禁止下列行为：」
-/
def check_2ab5bfabcb36_5 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_2ab5bfabcb36_5 (x1 x2 x3 x4 x5 : Bool) :
    check_2ab5bfabcb36_5 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_2ab5bfabcb36_5, and_assoc]
example : (check_2ab5bfabcb36_5 false false false false false, check_2ab5bfabcb36_5 false false false false true, check_2ab5bfabcb36_5 true false false false false) =
    (false, true, true) := by decide

/- 《淮安市住宅小区电动自行车充电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4
原文
第十条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_2ab5bfabcb36_10 := reached 20241101
theorem rule_2ab5bfabcb36_10 (d : Nat) (h : check_2ab5bfabcb36_10 d) (later : Nat) (le : d ≤ later) :
    check_2ab5bfabcb36_10 later := reached_later h le
example : ¬ check_2ab5bfabcb36_10 20241031 ∧ check_2ab5bfabcb36_10 20241101 := by
  unfold check_2ab5bfabcb36_10 reached
  decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第十二条　物业服务用房竣工验收后，建设单位应当自承接查验协议签订之日起十日内无偿移交，并接受物业所在地县（区）物业管理主管部门和街道办事处（镇人民政府）监督。
建设单位在办理商品房预售许可、现房销售备案时，应当注明物业服务用房的位置和建筑面积，不得将物业服务用房计入公摊面积。
业主委员会办公、议事用房在物业服务用房中安排，具体位置由业主委员会与物业服务企业协商确定，一般按照建筑面积二十至四十平方米配置。
未经业主大会同意，物业服务企业、业主委员会不得改变物业服务用房的用途。
日数余量 · 「自承接查验协议签订之日起十日内」
-/
def check_103ab5ba880e_12 := remaining .day 10
theorem rule_103ab5ba880e_12 (used : Nat) :
    (∃ r : Int, check_103ab5ba880e_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_103ab5ba880e_12 .day 9, check_103ab5ba880e_12 .day 10, check_103ab5ba880e_12 .day 11, check_103ab5ba880e_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第二十条　符合召开首次业主大会会议条件的，建设单位应当向物业所在地街道办事处（镇人民政府）报送下列材料：
（一）住宅物业管理区域证明；
（二）房屋及建筑物面积清册；
（三）业主名册；
（四）建筑规划总平面图；
（五）交付使用共用设施设备的证明；
（六）物业服务用房配置证明；
（七）其他有关的文件资料。
建设单位或者十人以上的业主公开联名书面提出召开首次业主大会会议申请的，街道办事处（镇人民政府）应当及时审核是否符合召开首次业主大会会议条件，并在十个工作日内予以答复。
街道办事处（镇人民政府）可以向不动产登记机构查阅、复制相关材料，或者要求建设单位、物业服务企业提供相关材料，不动产登记机构、建设单位或者物业服务企业应当予以协助。
工作日数余量 · 「十个工作日内」
-/
def check_103ab5ba880e_20 := remaining .workday 10
theorem rule_103ab5ba880e_20 (used : Nat) :
    (∃ r : Int, check_103ab5ba880e_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_103ab5ba880e_20 .workday 9, check_103ab5ba880e_20 .workday 10, check_103ab5ba880e_20 .workday 11, check_103ab5ba880e_20 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第二十一条　符合成立业主大会条件的，街道办事处（镇人民政府）应当在收到建设单位或者十人以上的业主公开联名提出筹备业主大会书面申请后六十日内，组织成立首次业主大会筹备组。
首次业主大会筹备组由业主以及街道办事处（镇人民政府）、社区居（村）民委员会、建设单位等委派人员共同组成；建设单位不委派人员参加的，不影响筹备组的成立。
筹备组成员人数应当为五至十一人的单数，其中业主成员不少于筹备组成员的百分之六十，筹备组组长由街道办事处（镇人民政府）指定人员担任。
日数余量 · 「六十日内」
-/
def check_103ab5ba880e_21 := remaining .day 60
theorem rule_103ab5ba880e_21 (used : Nat) :
    (∃ r : Int, check_103ab5ba880e_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_103ab5ba880e_21 .day 59, check_103ab5ba880e_21 .day 60, check_103ab5ba880e_21 .day 61, check_103ab5ba880e_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第二十四条　首次业主大会筹备组履行下列职责：
（一）确定首次业主大会会议召开的时间、地点和内容；
（二）拟订管理规约、业主大会议事规则、业主委员会工作规则草案；
（三）确认业主身份，确定业主在首次业主大会会议上的投票权数；
（四）提出首届业主委员会成员候选人条件、名单和选举办法；
（五）依法确定首次业主大会会议表决规则；
（六）召开首次业主大会会议的其他准备工作。
对前款规定的内容，筹备组应当在首次业主大会会议召开十五日前，在住宅物业管理区域内显著位置公告，并书面通知全体业主。业主对业主身份和投票权数等提出异议的，筹备组应当予以复核并告知异议人复核结果。
筹备组应当自成立之日起九十日内组织召开首次业主大会会议。未能按时完成筹备工作的，经街道办事处（镇人民政府）同意，可以延长，延长期限不超过三十日。
日数余量 · 「自成立之日起九十日内」
-/
def check_103ab5ba880e_24 := remaining .day 90
theorem rule_103ab5ba880e_24 (used : Nat) :
    (∃ r : Int, check_103ab5ba880e_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_103ab5ba880e_24 .day 89, check_103ab5ba880e_24 .day 90, check_103ab5ba880e_24 .day 91, check_103ab5ba880e_24 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第三十条　业主委员会应当自选举产生之日起三十日内，持下列材料向物业所在地街道办事处（镇人民政府）办理业主大会和业主委员会备案：
（一）备案申请书；
（二）业主委员会成员名单；
（三）业主大会议事规则、管理规约；
（四）业主大会会议记录；
（五）其他应当提供的材料。
备案材料齐全的，街道办事处（镇人民政府）应当在十个工作日内出具业主大会、业主委员会备案证明；备案材料不齐全的，街道办事处（镇人民政府）应当自接受材料之日起五个工作日内一次性书面告知需要补正的材料。
街道办事处（镇人民政府）应当在出具业主大会、业主委员会备案证明后十个工作日内，将备案材料抄送县（区）物业管理主管部门。
备案内容依法发生变更的，业主委员会应当自变更之日起十五日内重新办理备案。
业主大会和业主委员会取得备案证明后，可以依法申请刻制印章、开立业主大会的银行账户。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_103ab5ba880e_30 := remaining .day 30
theorem rule_103ab5ba880e_30 (used : Nat) :
    (∃ r : Int, check_103ab5ba880e_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_103ab5ba880e_30 .day 29, check_103ab5ba880e_30 .day 30, check_103ab5ba880e_30 .day 31, check_103ab5ba880e_30 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第三十二条　业主委员会成员有下列情形之一，经核实后其成员职务终止，由业主委员会予以公告：
（一）因物业转让、灭失等原因不再是本住宅物业管理区域业主的；
（二）因疾病等原因丧失民事行为能力的；
（三）被依法限制人身自由，无法履行成员职责的；
（四）以书面形式向业主大会或者业主委员会提出辞职的；
（五）法律、法规以及业主大会议事规则、管理规约规定的其他情形。
业主委员会成员职务终止，应当自终止之日起七日内移交其使用保管的文书、印章以及其他属于全体业主所有的财物。
日数余量 · 「自终止之日起七日内」
-/
def check_103ab5ba880e_32 := remaining .day 7
theorem rule_103ab5ba880e_32 (used : Nat) :
    (∃ r : Int, check_103ab5ba880e_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_103ab5ba880e_32 .day 6, check_103ab5ba880e_32 .day 7, check_103ab5ba880e_32 .day 8, check_103ab5ba880e_32 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第三十六条　业主委员会应当自换届工作小组成立之日起十日内，将其保管的财务账簿凭证、业主名册、会议记录、文书档案等资料、印章及其他属于全体业主所有的财物移交物业所在地街道办事处（镇人民政府）保管。不按时移交的，街道办事处（镇人民政府）应当责令其限期移交；拒不移交的，辖区内的公安机关应当协助移交。
物业所在地街道办事处（镇人民政府）应当在新一届业主委员会备案后十日内，将其保管的前款所列资料、印章、财物移交新一届业主委员会。
日数余量 · 「自换届工作小组成立之日起十日内」
-/
def check_103ab5ba880e_36 := remaining .day 10
theorem rule_103ab5ba880e_36 (used : Nat) :
    (∃ r : Int, check_103ab5ba880e_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_103ab5ba880e_36 .day 9, check_103ab5ba880e_36 .day 10, check_103ab5ba880e_36 .day 11, check_103ab5ba880e_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第三十八条　物业管理委员会由业主以及街道办事处（镇人民政府）、公安派出所、社区居（村）民委员会、建设单位等委派人员组成。
物业管理委员会人数应当为九至十三人的单数。物业管理委员会中的业主成员应当不少于百分之六十，由街道办事处（镇人民政府）在业主中推荐产生。物业管理委员会中的业主成员资格应当符合本条例规定的业主委员会成员条件。物业管理委员会主任一般由业主成员担任；由非业主成员担任的，应当在业主成员中明确一名副主任，承担日常事务。
物业管理委员会成员名单应当在住宅物业管理区域内显著位置公示，公示时间不少于十五日。业主对物业管理委员会成员有异议的，由街道办事处（镇人民政府）或者县（区）物业管理主管部门协调处理。
物业管理委员会应当自成立之日起三十日内，向物业所在地县（区）物业管理主管部门备案。
日数余量 · 「自成立之日起三十日内」
-/
def check_103ab5ba880e_38 := remaining .day 30
theorem rule_103ab5ba880e_38 (used : Nat) :
    (∃ r : Int, check_103ab5ba880e_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_103ab5ba880e_38 .day 29, check_103ab5ba880e_38 .day 30, check_103ab5ba880e_38 .day 31, check_103ab5ba880e_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第四十八条　物业承接查验档案资料属于全体业主所有，物业服务企业应当建立档案，业主有权免费查询。前期物业服务合同期满或者终止的，物业服务企业应当自合同期满或者终止之日起十日内，向业主委员会移交物业承接查验档案资料，或者在业主委员会监督下向新选聘的物业服务企业移交。物业所在地县（区）物业管理主管部门予以指导、协助。
建设单位、物业服务企业应当妥善保存档案资料，不得遗失、泄露业主信息资料，不得将业主信息资料用于与物业管理服务无关的活动。
日数余量 · 「自合同期满或者终止之日起十日内」
-/
def check_103ab5ba880e_48 := remaining .day 10
theorem rule_103ab5ba880e_48 (used : Nat) :
    (∃ r : Int, check_103ab5ba880e_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_103ab5ba880e_48 .day 9, check_103ab5ba880e_48 .day 10, check_103ab5ba880e_48 .day 11, check_103ab5ba880e_48 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第五十二条　物业服务企业不得有下列行为：
（一）违反物业服务合同约定，减少物业服务内容、降低物业服务质量和标准；
（二）违反物业服务合同约定，将物业费、汽车停放费、公共水电费等捆绑收费；
（三）擅自增加收费项目、提高收费标准，超期收取费用；
（四）擅自处分属于业主的物业共用部分、共用设施设备的所有权或者使用权；
（五）擅自拆除、损坏住宅物业管理区域内的建（构）筑物及其设施设备；
（六）擅自撤离或者拒不退出住宅物业管理区域；
（七）终止服务撤离时，拒不移交属于业主的档案资料、物品、资金等；
（八）将其应当提供的全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（九）采取停止供电、供水、供热、供燃气等方式催交物业费；
（十）法律、法规禁止的其他情形。
禁止行为 · 「物业服务企业不得有下列行为：」
-/
def check_103ab5ba880e_52 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_103ab5ba880e_52 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_103ab5ba880e_52 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_103ab5ba880e_52, and_assoc]
example : (check_103ab5ba880e_52 false false false false false false false false false false, check_103ab5ba880e_52 false false false false false false false false false true, check_103ab5ba880e_52 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第八十四条　建设单位违反本条例规定，有下列情形之一的，由县（区）物业管理主管部门按照下列规定进行处罚：
（一）违反本条例第十一条第二款规定，未按照规定配置必要的物业服务用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下罚款。
（二）违反本条例第二十条第一款规定，未报送相应材料的，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
（三）违反本条例第二十三条第一款规定，未按照规定交纳首次业主大会会议筹备费用的，责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
（四）违反本条例第四十三条第四款规定，在承接查验中恶意串通、弄虚作假，侵害业主利益的，处三万元以上五万元以下罚款。
（五）违反本条例第六十三条第一款规定，对业主要求承租的车位、车库只售不租的，责令限期改正，逾期不改正的，处十万元以上五十万元以下罚款；违反第二款规定，将空余车位、车库出租给住宅物业管理区域外单位、个人的租赁期限超过六个月的，责令限期改正，没收违法所得；逾期不改正的，处五万元以上十万元以下罚款；违反第三款规定，未公告信息的，责令限期改正，逾期不改正的，处一万元以上五万元以下罚款。
（六）违反本条例第六十九条第二款规定，未按照要求交纳住宅专项维修资金的，责令限期改正；逾期不改正的，处应交纳住宅专项维修资金数额的百分之十以上百分之三十以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_103ab5ba880e_84 := inBand 3000000 5000000
theorem rule_103ab5ba880e_84 (fen : Nat) :
    check_103ab5ba880e_84 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_103ab5ba880e_84 2999999, check_103ab5ba880e_84 3000000, check_103ab5ba880e_84 5000000, check_103ab5ba880e_84 5000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第八十五条　物业服务企业违反本条例规定，有下列情形之一的，由县（区）物业管理主管部门按照下列规定进行处罚：
（一）违反本条例第十二条第四款规定，未经业主大会同意，擅自改变物业服务用房用途的，责令限期改正，给予警告，并处一万元以上十万元以下罚款；有收益的，所得收益用于住宅物业管理区域内物业共用部分、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
（二）违反本条例第十四条第二款、第六十一条第三款规定，未公告或者未公示信息的，责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
（三）违反本条例第四十三条第四款规定，在承接查验中恶意串通、弄虚作假，侵害业主利益的，处三万元以上五万元以下罚款。
（四）违反本条例第四十七条第二款规定，未公告承接查验情况的，责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
（五）违反本条例第四十八条第一款、第五十二条第七项规定，未移交物业承接查验档案资料，或者拒不移交属于业主的档案资料、物品、资金等的，责令限期改正；逾期仍不移交的，对物业服务企业予以通报，处一万元以上十万元以下罚款。
（六）违反本条例第五十二条第四项规定的，责令限期改正，逾期不改正的，处五万元以上二十万元以下罚款，造成损失的，承担相应的赔偿责任；违反第六项规定的，责令限期改正，逾期不改正的，处五万元以上二十万元以下罚款。
（七）违反本条例第六十一条第一款规定，对其管理的公共收益未单独建账的，责令限期改正；逾期不改正的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_103ab5ba880e_85 := inBand 1000000 5000000
theorem rule_103ab5ba880e_85 (fen : Nat) :
    check_103ab5ba880e_85 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_103ab5ba880e_85 999999, check_103ab5ba880e_85 1000000, check_103ab5ba880e_85 5000000, check_103ab5ba880e_85 5000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第八十六条　违反本条例第六十四条第二款规定，平时用作停车位的人民防空工程不向业主开放、出租停车位的租赁期限超过三年或者将停车位出售、附赠的，由市、县（区）人防主管部门责令限期改正，没收违法所得；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_103ab5ba880e_86 := inBand 5000000 20000000
theorem rule_103ab5ba880e_86 (fen : Nat) :
    check_103ab5ba880e_86 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_103ab5ba880e_86 4999999, check_103ab5ba880e_86 5000000, check_103ab5ba880e_86 20000000, check_103ab5ba880e_86 20000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文
第八十八条　第三方机构违反本条例规定，在物业评估项目专业服务中，出具有虚假内容、误导性陈述、重大遗漏的评估报告的，由县（区）物业管理主管部门责令限期改正，没收违法所得，处三万元以上五万元以下罚款；造成当事人损失的，依法承担赔偿责任。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_103ab5ba880e_88 := inBand 3000000 5000000
theorem rule_103ab5ba880e_88 (fen : Nat) :
    check_103ab5ba880e_88 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_103ab5ba880e_88 2999999, check_103ab5ba880e_88 3000000, check_103ab5ba880e_88 5000000, check_103ab5ba880e_88 5000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第十四条　住宅电梯使用单位应当在电梯投入使用前或者自投入使用之日起三十日内，向特种设备安全监督管理部门办理电梯使用登记，取得使用登记证书。
住宅电梯使用单位变更的，变更后的使用单位应当自变更之日起三十日内向特种设备安全监督管理部门办理变更登记。
住宅电梯报废的，使用单位应当自报废之日起三十日内向原登记部门办理注销手续。逾期未办理的，特种设备安全监督管理部门可以公告注销。
住宅电梯拟停用一年以上的，使用单位应当自电梯停用之日起三十日内书面告知原登记部门。重新启用的，使用单位应当按照国家和省有关规定申请检验，检验合格后方可启用，同时书面告知特种设备安全监督管理部门。
日数余量 · 「自投入使用之日起三十日内」
-/
def check_ff2e9311b668_14 := remaining .day 30
theorem rule_ff2e9311b668_14 (used : Nat) :
    (∃ r : Int, check_ff2e9311b668_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_ff2e9311b668_14 .day 29, check_ff2e9311b668_14 .day 30, check_ff2e9311b668_14 .day 31, check_ff2e9311b668_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第二十二条　住宅电梯使用单位禁止下列行为：
（一）拆除或者损毁电梯零部件、通话装置、报警装置；
（二）将属于住宅电梯维护保养范围的项目冒充住宅电梯维修、改造项目骗取住宅专项维修资金；
（三）非电梯故障等安全原因，擅自停用住宅电梯。
禁止行为 · 「住宅电梯使用单位禁止下列行为：」
-/
def check_ff2e9311b668_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ff2e9311b668_22 (x1 x2 x3 : Bool) :
    check_ff2e9311b668_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ff2e9311b668_22, and_assoc]
example : (check_ff2e9311b668_22 false false false, check_ff2e9311b668_22 false false true, check_ff2e9311b668_22 true false false) =
    (false, true, true) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第二十三条　住宅电梯维护保养单位禁止下列行为：
（一）将电梯维护保养业务转包、分包或者以授权、委托、合作、挂靠等方式变相转包、分包；
（二）使用不合格的电梯零部件；
（三）拆除电梯安全保护装置；
（四）采用更改软件程序、变动硬件设施等方式设置技术障碍，干扰电梯的正常运行和安全使用。
禁止行为 · 「住宅电梯维护保养单位禁止下列行为：」
-/
def check_ff2e9311b668_23 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ff2e9311b668_23 (x1 x2 x3 x4 : Bool) :
    check_ff2e9311b668_23 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ff2e9311b668_23, and_assoc]
example : (check_ff2e9311b668_23 false false false false, check_ff2e9311b668_23 false false false true, check_ff2e9311b668_23 true false false false) =
    (false, true, true) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第二十四条　乘客应当安全使用住宅电梯，禁止下列行为：
（一）强行开启电梯层门、轿厢门或者阻挡其正常关闭；
（二）拆除、损毁电梯零部件和各类标志；
（三）使用明示处于停用状态的电梯；
（四）超过电梯额定载荷使用电梯；
（五）在电梯内吸烟、打闹、蹦跳；
（六）其他影响住宅电梯安全运行的行为。
禁止行为 · 「乘客应当安全使用住宅电梯，禁止下列行为：」
-/
def check_ff2e9311b668_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ff2e9311b668_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ff2e9311b668_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ff2e9311b668_24, and_assoc]
example : (check_ff2e9311b668_24 false false false false false false, check_ff2e9311b668_24 false false false false false true, check_ff2e9311b668_24 true false false false false false) =
    (false, true, true) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第二十五条　住宅电梯使用单位负责落实电梯的维护保养、检验检测等日常运行费用。电梯使用单位为物业服务企业的，电梯日常运行费用在公摊电费和物业服务费中列支。
住宅电梯的维修、改造和更新费用，可以从住宅专项维修资金中列支，列支程序按照住宅专项维修资金使用的有关规定执行；未交存住宅专项维修资金或者住宅专项维修资金交存不足的，由电梯所有权人承担。
住宅电梯发生故障危及人身安全，需要动用住宅专项维修资金进行应急维修、改造和更新的，业主大会或者业主委员会可以提出应急处置方案和住宅专项维修资金使用申请，住房和城乡建设主管部门应当自受理申请之日起三个工作日内完成复核并告知申请人。
工作日数余量 · 「自受理申请之日起三个工作日内」
-/
def check_ff2e9311b668_25 := remaining .workday 3
theorem rule_ff2e9311b668_25 (used : Nat) :
    (∃ r : Int, check_ff2e9311b668_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_ff2e9311b668_25 .workday 2, check_ff2e9311b668_25 .workday 3, check_ff2e9311b668_25 .workday 4, check_ff2e9311b668_25 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第三十五条　违反本条例第八条第三项规定，未组织查验或者查验不合格安装电梯的，由住房和城乡建设行政主管部门责令停止违法行为，限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ff2e9311b668_35 := inBand 2000000 10000000
theorem rule_ff2e9311b668_35 (fen : Nat) :
    check_ff2e9311b668_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ff2e9311b668_35 1999999, check_ff2e9311b668_35 2000000, check_ff2e9311b668_35 10000000, check_ff2e9311b668_35 10000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第三十六条　违反本条例第十五条第三项、第四项、第五项规定，未履行安全管理义务的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ff2e9311b668_36 := inBand 1000000 3000000
theorem rule_ff2e9311b668_36 (fen : Nat) :
    check_ff2e9311b668_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ff2e9311b668_36 999999, check_ff2e9311b668_36 1000000, check_ff2e9311b668_36 3000000, check_ff2e9311b668_36 3000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第三十七条　违反本条例第十六条第二项、第三项规定的，由物业管理行政主管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
违反本条例第十六条第四项规定的，由物业管理行政主管部门责令限期改正；逾期未改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_ff2e9311b668_37 := inBand 1000000 5000000
theorem rule_ff2e9311b668_37 (fen : Nat) :
    check_ff2e9311b668_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_ff2e9311b668_37 999999, check_ff2e9311b668_37 1000000, check_ff2e9311b668_37 5000000, check_ff2e9311b668_37 5000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第三十八条　违反本条例第十七条规定，未对电梯进行维护保养，或者明知其委托的电梯维护保养单位未按照要求实施维护保养未及时纠正的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ff2e9311b668_38 := inBand 1000000 3000000
theorem rule_ff2e9311b668_38 (fen : Nat) :
    check_ff2e9311b668_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ff2e9311b668_38 999999, check_ff2e9311b668_38 1000000, check_ff2e9311b668_38 3000000, check_ff2e9311b668_38 3000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第三十九条　违反本条例第十八条第二项、第三项规定的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ff2e9311b668_39 := inBand 1000000 3000000
theorem rule_ff2e9311b668_39 (fen : Nat) :
    check_ff2e9311b668_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ff2e9311b668_39 999999, check_ff2e9311b668_39 1000000, check_ff2e9311b668_39 3000000, check_ff2e9311b668_39 3000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第四十条　违反本条例第十九条第二款规定的，由特种设备安全监督管理部门处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_ff2e9311b668_40 := inBand 1000000 3000000
theorem rule_ff2e9311b668_40 (fen : Nat) :
    check_ff2e9311b668_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_ff2e9311b668_40 999999, check_ff2e9311b668_40 1000000, check_ff2e9311b668_40 3000000, check_ff2e9311b668_40 3000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第四十一条　违反本条例第二十二条第一项规定的，由特种设备安全监督管理部门责令改正；逾期未改正的，处二万元以上十万元以下罚款。
违反本条例第二十二条第二项规定的，由住房和城乡建设行政主管部门追回骗取的住宅专项维修资金，没收违法所得，可以并处骗取金额二倍以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第二十二条第三项规定的，由特种设备安全监督管理部门给予警告，责令改正；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_ff2e9311b668_41 := inBand 2000000 10000000
theorem rule_ff2e9311b668_41 (fen : Nat) :
    check_ff2e9311b668_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_ff2e9311b668_41 1999999, check_ff2e9311b668_41 2000000, check_ff2e9311b668_41 10000000, check_ff2e9311b668_41 10000001) =
    (false, true, true, false) := by decide

/- 《淮安市住宅电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de
原文
第四十二条　违反本条例第二十三条规定的，由特种设备安全监督管理部门责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_ff2e9311b668_42 := inBand 1000000 10000000
theorem rule_ff2e9311b668_42 (fen : Nat) :
    check_ff2e9311b668_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_ff2e9311b668_42 999999, check_ff2e9311b668_42 1000000, check_ff2e9311b668_42 10000000, check_ff2e9311b668_42 10000001) =
    (false, true, true, false) := by decide

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文
第三十五条　违反本条例第二十九条第二项规定，在消防车通道停放车辆，妨碍消防车通行的，由消防救援机构责令改正，处以警告或者五百元以下罚款，拒不改正的，强制执行；在人行道、停车场出入口停放车辆的，由公安机关交通管理部门视情节轻重处以警告或者处以二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_abb0fd635a27_35 := inBand 2000 20000
theorem rule_abb0fd635a27_35 (fen : Nat) :
    check_abb0fd635a27_35 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_abb0fd635a27_35 1999, check_abb0fd635a27_35 2000, check_abb0fd635a27_35 20000, check_abb0fd635a27_35 20001) =
    (false, true, true, false) := by decide

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文
第三十六条　违反本条例第三十条规定，擅自占用公共场地作为停车泊位使用的，由城市管理部门责令停止违法行为，限期改正，没收违法所得，并处以三百元以上三千元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_abb0fd635a27_36 := inBand 30000 300000
theorem rule_abb0fd635a27_36 (fen : Nat) :
    check_abb0fd635a27_36 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_abb0fd635a27_36 29999, check_abb0fd635a27_36 30000, check_abb0fd635a27_36 300000, check_abb0fd635a27_36 300001) =
    (false, true, true, false) := by decide

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文
第三十七条　在公共停车场违反本条例第三十一条第一项规定的，由城市管理部门责令改正；拒不改正的，处以二百元以上一千元以下罚款。违反第二项规定的，由城市管理部门责令停止违法行为，恢复原状；拒不改正的，处以五百元以上二千元以下罚款。
在道路停车泊位违反本条例第三十一条第一项、第二项规定的，由公安机关交通管理部门责令停止违法行为，恢复原状，处以五百元罚款。违反第四项规定的，由公安机关交通管理部门责令改正；拒不改正的，处以二百元罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_abb0fd635a27_37 := inBand 20000 100000
theorem rule_abb0fd635a27_37 (fen : Nat) :
    check_abb0fd635a27_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_abb0fd635a27_37 19999, check_abb0fd635a27_37 20000, check_abb0fd635a27_37 100000, check_abb0fd635a27_37 100001) =
    (false, true, true, false) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第十一条　重点管理区内每户限养一只犬。犬只繁殖幼犬的，养犬人应当自幼犬出生满三个月之日起三十日内妥善处置超过限养数量的犬只或者送交犬只收容留检场所。
本条例施行前已经饲养的超过限养数量的准养犬只，养犬人自本条例施行前已经办理登记的，可以继续饲养。
日数余量 · 「自幼犬出生满三个月之日起三十日内」
-/
def check_325438a1a8eb_11 := remaining .day 30
theorem rule_325438a1a8eb_11 (used : Nat) :
    (∃ r : Int, check_325438a1a8eb_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_325438a1a8eb_11 .day 29, check_325438a1a8eb_11 .day 30, check_325438a1a8eb_11 .day 31, check_325438a1a8eb_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第十三条　本市实行犬只狂犬病强制免疫制度。养犬人应当按照下列规定，定期为犬只接种狂犬病疫苗，并取得狂犬病免疫证明：
（一）新生犬只，出生满三个月之日起三十日内接种；
（二）已经免疫的犬只，在免疫有效期届满前接种；
（三）第一项和第二项以外的其他犬只，自养犬人取得犬只之日起三十日内接种。
犬只应当在动物诊疗机构或者动物防疫社会化服务组织接种狂犬病疫苗，并取得狂犬病免疫证明。农业农村部门应当定期公布可以免疫接种狂犬病疫苗的动物诊疗机构名录。实施犬只狂犬病免疫的动物诊疗机构或者动物防疫社会化服务组织应当按规定登记犬只的免疫接种相关信息。
任何单位和个人不得出租、出借、伪造或者变造犬只狂犬病免疫证明，不得使用伪造、变造的犬只狂犬病免疫证明。
日数余量 · 「自养犬人取得犬只之日起三十日内」
-/
def check_325438a1a8eb_13 := remaining .day 30
theorem rule_325438a1a8eb_13 (used : Nat) :
    (∃ r : Int, check_325438a1a8eb_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_325438a1a8eb_13 .day 29, check_325438a1a8eb_13 .day 30, check_325438a1a8eb_13 .day 31, check_325438a1a8eb_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第十五条　本市实行犬只登记管理制度。养犬人自犬只取得狂犬病免疫证明之日起十五日内，向县（区）公安机关申请办理养犬登记。未经登记，任何单位和个人不得饲养犬龄超过四个月的犬只。
公安机关应当向社会公布养犬登记办理地址，并会同农业农村部门按照合理布点、方便群众的原则，推行犬只免疫登记一站式服务。
日数余量 · 「自犬只取得狂犬病免疫证明之日起十五日内」
-/
def check_325438a1a8eb_15 := remaining .day 15
theorem rule_325438a1a8eb_15 (used : Nat) :
    (∃ r : Int, check_325438a1a8eb_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_325438a1a8eb_15 .day 14, check_325438a1a8eb_15 .day 15, check_325438a1a8eb_15 .day 16, check_325438a1a8eb_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第十八条　公安机关自收到养犬登记申请材料之日起七个工作日内完成审核。符合养犬登记条件的，予以登记并发放养犬登记证及犬牌。不符合登记条件的，不予登记，说明理由，并告知申请人十五日内将犬只自行妥善处置或者送交犬只收容留检场所。
工作日数余量 · 「自收到养犬登记申请材料之日起七个工作日内」
-/
def check_325438a1a8eb_18 := remaining .workday 7
theorem rule_325438a1a8eb_18 (used : Nat) :
    (∃ r : Int, check_325438a1a8eb_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_325438a1a8eb_18 .workday 6, check_325438a1a8eb_18 .workday 7, check_325438a1a8eb_18 .workday 8, check_325438a1a8eb_18 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第十九条　养犬登记有效期为一年。期满需要继续养犬的，养犬人应当在有效期届满前三十日内，凭有效的犬只狂犬病免疫证明申请办理延续登记。养犬人及其饲养犬只的客观情况发生变化，已不符合养犬条件或者养犬登记要求的，公安机关不予办理延续登记，收回养犬登记证、犬牌。
养犬人、犬只饲养地变更的，养犬人应当在变更之日起十五日内办理变更登记。
犬只死亡或者丢失无法找回的，养犬人应当自犬只死亡或者丢失之日起十五日内申请办理注销登记。放弃饲养的，养犬人应当自行妥善处置犬只或者送交犬只收容留检场所，并在十五日内申请办理变更或者注销登记。
延续、变更、注销登记，应当到养犬登记办理场所或者通过养犬管理服务信息系统办理。
日数余量 · 「自犬只死亡或者丢失之日起十五日内」
-/
def check_325438a1a8eb_19 := remaining .day 15
theorem rule_325438a1a8eb_19 (used : Nat) :
    (∃ r : Int, check_325438a1a8eb_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_325438a1a8eb_19 .day 14, check_325438a1a8eb_19 .day 15, check_325438a1a8eb_19 .day 16, check_325438a1a8eb_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第二十一条　养犬人不得有下列行为：
（一）放任犬吠等干扰他人正常生活；
（二）放任、驱使犬只恐吓、伤害他人；
（三）影响环境卫生、破坏公共设施；
（四）中小学以及幼儿园上学、放学时，在校园周边遛犬；
（五）在住宅楼、办公楼的公共楼道、楼顶、架空层、地下车库等共有部分饲养犬只；
（六）虐待、遗弃犬只；
（七）随意弃置犬只尸体；
（八）法律、法规禁止的其他行为。
禁止行为 · 「养犬人不得有下列行为：」
-/
def check_325438a1a8eb_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_325438a1a8eb_21 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_325438a1a8eb_21 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_325438a1a8eb_21, and_assoc]
example : (check_325438a1a8eb_21 false false false false false false false false, check_325438a1a8eb_21 false false false false false false false true, check_325438a1a8eb_21 true false false false false false false false) =
    (false, true, true) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第二十九条　对收容留检的流浪犬只，收容留检场所应当及时核查养犬人的信息，能够查明养犬人的，应当及时通知养犬人认领。养犬人应当在收到通知之日起十日内凭有效证件到犬只收容留检场所认领犬只。养犬人应当承担犬只在收容留检场所产生的饲养、免疫、医疗等费用。
日数余量 · 「十日内」
-/
def check_325438a1a8eb_29 := remaining .day 10
theorem rule_325438a1a8eb_29 (used : Nat) :
    (∃ r : Int, check_325438a1a8eb_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_325438a1a8eb_29 .day 9, check_325438a1a8eb_29 .day 10, check_325438a1a8eb_29 .day 11, check_325438a1a8eb_29 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第三十二条　违反本条例第十一条第一款规定，重点管理区内饲养犬只超出限养数量的，由公安机关责令养犬人限期改正，可以处警告或者三百元以上二千元以下罚款；逾期不改正的，没收超过限养数量的犬只。
违反本条例第十二条第一款规定，在重点管理区内饲养、出售大型犬的，由公安机关责令养犬人限期改正，可以处警告或者五百元以上一千元以下罚款；逾期不改正的，没收犬只。
罚款区间 · 「三百元以上二千元以下罚款」
-/
def check_325438a1a8eb_32 := inBand 30000 200000
theorem rule_325438a1a8eb_32 (fen : Nat) :
    check_325438a1a8eb_32 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 170000 :=
  offset_iff 30000 200000 fen (by decide)
example : (check_325438a1a8eb_32 29999, check_325438a1a8eb_32 30000, check_325438a1a8eb_32 200000, check_325438a1a8eb_32 200001) =
    (false, true, true, false) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第三十三条　违反本条例第十三条第一款规定，养犬人未按照规定定期为犬只接种狂犬病疫苗的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_325438a1a8eb_33 := inBand 100000 500000
theorem rule_325438a1a8eb_33 (fen : Nat) :
    check_325438a1a8eb_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_325438a1a8eb_33 99999, check_325438a1a8eb_33 100000, check_325438a1a8eb_33 500000, check_325438a1a8eb_33 500001) =
    (false, true, true, false) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第三十四条　违反本条例第十五条第一款规定，养犬未经登记的，由公安机关责令养犬人在三个工作日内改正；逾期不改正的，对单位处以二千元以上一万元以下罚款，对个人处以二百元以上一千元以下罚款，并没收犬只。
违反本条例第十九条第一款、第二款规定，未办理养犬延续、变更手续的，由公安机关责令养犬人在三个工作日内补办手续；逾期不补办的，对单位处以五百元以上二千元以下罚款，对个人处以一百元以上五百元以下罚款，并没收犬只，注销养犬登记。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_325438a1a8eb_34 := inBand 200000 1000000
theorem rule_325438a1a8eb_34 (fen : Nat) :
    check_325438a1a8eb_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_325438a1a8eb_34 199999, check_325438a1a8eb_34 200000, check_325438a1a8eb_34 1000000, check_325438a1a8eb_34 1000001) =
    (false, true, true, false) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第三十五条　违反本条例第二十一条第五项规定，在住宅楼、办公楼的公共楼道、楼顶、架空层、地下车库等共有部分饲养犬只的，由公安机关责令限期改正；逾期不改正的，处二百元以上一千元以下罚款；情节严重的，没收犬只。
违反本条例第二十一条第六项规定，遗弃犬只的，由公安机关处五百元以上二千元以下罚款，并将犬只送交犬只收容留检场所。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_325438a1a8eb_35 := inBand 20000 100000
theorem rule_325438a1a8eb_35 (fen : Nat) :
    check_325438a1a8eb_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_325438a1a8eb_35 19999, check_325438a1a8eb_35 20000, check_325438a1a8eb_35 100000, check_325438a1a8eb_35 100001) =
    (false, true, true, false) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第三十六条　违反本条例第二十二条第二款第二项、第五项规定，携带犬只外出不使用牵引带（链）牵引，或者不即时清理犬只粪便等排泄物的，由城市管理行政执法部门责令改正；拒不改正的，处以一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_325438a1a8eb_36 := inBand 10000 20000
theorem rule_325438a1a8eb_36 (fen : Nat) :
    check_325438a1a8eb_36 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_325438a1a8eb_36 9999, check_325438a1a8eb_36 10000, check_325438a1a8eb_36 20000, check_325438a1a8eb_36 20001) =
    (false, true, true, false) := by decide

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文
第三十七条　违反本条例第二十四条第一款规定，养犬人或者携犬人在犬只伤人后未将伤人犬只送至犬只收容留检场所医学留验观察的，由公安机关收容留检犬只，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_325438a1a8eb_37 := inBand 20000 200000
theorem rule_325438a1a8eb_37 (fen : Nat) :
    check_325438a1a8eb_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_325438a1a8eb_37 19999, check_325438a1a8eb_37 20000, check_325438a1a8eb_37 200000, check_325438a1a8eb_37 200001) =
    (false, true, true, false) := by decide

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文
第二十条　违反本条例第十六条规定，市场开办者有下列行为之一的，由市场监督管理部门按照下列规定处罚：
（一）违反第一项规定，未建立场内经营者档案或者未及时更新场内经营者信息的，责令限期改正，给予警告；逾期不改正的，处五千元以上一万元以下罚款。
（二）违反第二项、第五项规定，未经抽样检验或者快速检测合格允许无产地证明或者购货凭证、合格证明文件的食用农产品入场销售，或者未按照规定实行分区销售的，责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
（三）违反第六项规定，未在市场显著位置设置合格计量器具的，责令限期改正；逾期不改正的，处五百元以上一千元以下罚款。
（四）违反第十项规定，未在市场出入口或者场内显著位置设置公示栏，公示市场各项管理制度以及管理责任人员、租赁方式、收费标准、举报方式、纠纷处理方式等事项的，责令限期改正，给予警告；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_be9b66173cfc_20 := inBand 500000 1000000
theorem rule_be9b66173cfc_20 (fen : Nat) :
    check_be9b66173cfc_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_be9b66173cfc_20 499999, check_be9b66173cfc_20 500000, check_be9b66173cfc_20 1000000, check_be9b66173cfc_20 1000001) =
    (false, true, true, false) := by decide

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文
第二十一条　违反本条例第十六条第四项规定，市场开办者未落实病媒生物预防控制制度，未设置病媒生物预防设施，或者未明确专人负责病媒生物预防控制工作的，由卫生健康部门责令限期改正；逾期不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_be9b66173cfc_21 := inBand 300000 1000000
theorem rule_be9b66173cfc_21 (fen : Nat) :
    check_be9b66173cfc_21 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_be9b66173cfc_21 299999, check_be9b66173cfc_21 300000, check_be9b66173cfc_21 1000000, check_be9b66173cfc_21 1000001) =
    (false, true, true, false) := by decide

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文
第二十三条　违反本条例第十八条规定，市场开办者未印制统一格式的批发产品销售凭证供场内经营者批发经营使用，或者场内经营者拒绝向购货者提供批发产品销售凭证的，由市场监督管理部门责令改正，给予警告；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_be9b66173cfc_23 := inBand 1000000 3000000
theorem rule_be9b66173cfc_23 (fen : Nat) :
    check_be9b66173cfc_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_be9b66173cfc_23 999999, check_be9b66173cfc_23 1000000, check_be9b66173cfc_23 3000000, check_be9b66173cfc_23 3000001) =
    (false, true, true, false) := by decide

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文
第二十条　古淮河饮用水水源二级保护区内除禁止本条例第十九条规定的行为外，禁止下列行为：
（一）从事危险化学品装卸作业或者煤炭、矿砂、水泥等散货装卸作业；
（二）设置水上餐饮、娱乐设施（场所），从事船舶或者机动车等修造、拆解作业；
（三）围垦河道和滩地，从事圈圩、围网、网箱养殖；
（四）新建、改建、扩建排放污染物的其他建设项目，或者从事法律、法规禁止的其他活动。
禁止行为 · 「古淮河饮用水水源二级保护区内除禁止本条例第十九条规定的行为外，禁止下列行为：」
-/
def check_886a0c835495_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_886a0c835495_20 (x1 x2 x3 x4 : Bool) :
    check_886a0c835495_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_886a0c835495_20, and_assoc]
example : (check_886a0c835495_20 false false false false, check_886a0c835495_20 false false false true, check_886a0c835495_20 true false false false) =
    (false, true, true) := by decide

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文
第二十一条　古淮河饮用水水源一级保护区内除禁止本条例第十九条、第二十条规定的行为外，禁止下列行为：
（一）在滩地、堤坡种植农作物；
（二）从事渔业捕捞；
（三）停靠船舶、排筏；
（四）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（五）从事旅游、游泳、垂钓或者其他可能污染水体的活动。
禁止行为 · 「古淮河饮用水水源一级保护区内除禁止本条例第十九条、第二十条规定的行为外，禁止下列行为：」
-/
def check_886a0c835495_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_886a0c835495_21 (x1 x2 x3 x4 x5 : Bool) :
    check_886a0c835495_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_886a0c835495_21, and_assoc]
example : (check_886a0c835495_21 false false false false false, check_886a0c835495_21 false false false false true, check_886a0c835495_21 true false false false false) =
    (false, true, true) := by decide

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文
第二十六条　在古淮河保护区内禁止下列行为：
（一）排放油类、酸液、碱液或者剧毒废液；
（二）清洗装贮过油类或者有毒污染物的车辆和容器；
（三）排放或者倾倒工业废渣、放射性固体废物、含有毒污染物的废水、含病原体的污水及其他不符合排放标准的废水或者废弃物；
（四）堆放、存储、填埋垃圾和其他污染物；
（五）取土、采砂、开挖窖井、建造坟墓；
（六）设置集中式畜禽饲养场、屠宰场；
（七）使用电鱼、炸鱼、毒鱼等破坏渔业资源的方法进行捕捞；
（八）从事其他可能污染水体和生态环境的活动。
禁止行为 · 「在古淮河保护区内禁止下列行为：」
-/
def check_886a0c835495_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_886a0c835495_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_886a0c835495_26 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_886a0c835495_26, and_assoc]
example : (check_886a0c835495_26 false false false false false false false false, check_886a0c835495_26 false false false false false false false true, check_886a0c835495_26 true false false false false false false false) =
    (false, true, true) := by decide

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文
第三十八条　违反本条例第二十六条规定，依照下列规定给予处罚：
（一）违反本条例第二十六条第一项至第四项规定的，由生态环境等有关行政主管部门依照有关法律、法规规定给予处罚；
（二）取土、采砂、开挖窖井的，由水行政等有关行政主管部门责令停止违法行为，限期采取补救措施，处以二千元以上二万元以下的罚款；
（三）建造坟墓的，由民政行政主管部门责令限期搬迁或者平毁，处以每个（坟）墓穴五千元的罚款；
（四）设置集中式畜禽饲养场、屠宰场的，由县（区）人民政府责令限期关闭，处以一万元以上五万元以下的罚款；逾期不关闭的，依法强制拆除，处以五万元以上十万元以下的罚款；
（五）使用电鱼、炸鱼、毒鱼等破坏渔业资源的方法进行捕捞的，由渔业渔政等有关行政主管部门依照有关法律、法规规定给予处罚。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_886a0c835495_38 := inBand 200000 2000000
theorem rule_886a0c835495_38 (fen : Nat) :
    check_886a0c835495_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_886a0c835495_38 199999, check_886a0c835495_38 200000, check_886a0c835495_38 2000000, check_886a0c835495_38 2000001) =
    (false, true, true, false) := by decide

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文
第二十一条　纪念地保护范围内禁止下列行为：
（一）储存、使用易燃易爆危险品；
（二）损坏、挪用或者擅自拆除、停用消防设施、器材；
（三）占用、堵塞、封闭消防车通道；
（四）向纪念地水域排放未经处理或者处理后未达标的污水；
（五）吸烟、随地吐痰、乱丢废弃物；
（六）践踏草坪、采摘花果；
（七）攀爬、游泳、垂钓、携带宠物参观；
（八）刻画、涂写，擅自张挂、张贴宣传品；
（九）擅自占用道路、公共广场等摆摊设点，擅自占用道路在货运车辆上兜售物品；
（十）其他有损纪念地管理秩序和安全的行为。
禁止行为 · 「纪念地保护范围内禁止下列行为：」
-/
def check_82a6b1e7246f_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_82a6b1e7246f_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_82a6b1e7246f_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_82a6b1e7246f_21, and_assoc]
example : (check_82a6b1e7246f_21 false false false false false false false false false false, check_82a6b1e7246f_21 false false false false false false false false false true, check_82a6b1e7246f_21 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文
第二十五条　禁止对纪念设施实施下列行为：
（一）刻画、涂写；
（二）擅自张挂、张贴宣传品；
（三）擅自占用、拆除、改动、迁移；
（四）其他破坏、损害行为。
禁止行为 · 「禁止对纪念设施实施下列行为：」
-/
def check_82a6b1e7246f_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_82a6b1e7246f_25 (x1 x2 x3 x4 : Bool) :
    check_82a6b1e7246f_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_82a6b1e7246f_25, and_assoc]
example : (check_82a6b1e7246f_25 false false false false, check_82a6b1e7246f_25 false false false true, check_82a6b1e7246f_25 true false false false) =
    (false, true, true) := by decide

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文
第三十五条　违反本条例第二十一条规定，在纪念地保护范围内有下列行为之一的，按照下列规定给予处罚：
（一）储存、使用易燃易爆危险品的，由公安机关依照《中华人民共和国治安管理处罚法》的规定处罚。
（二）损坏、挪用或者擅自拆除、停用消防设施、器材，占用、堵塞、封闭消防车通道，属于单位行为的，由消防救援机构责令改正，处五千元以上五万元以下罚款；属于个人行为的，由消防救援机构处警告或者五百元以下罚款。
（三）随地吐痰、乱丢废弃物的，由城市管理部门责令改正、采取补救措施，可以给予警告，并可以处二十元以上二百元以下罚款。
（四）刻画、涂写或者擅自张挂、张贴宣传品的，由城市管理部门责令限期改正，采取补救措施；逾期不改正的，给予警告，处一百元以上一千元以下罚款。其中，对有组织地利用涂写、刻画、张挂、张贴进行宣传的，可以处二千元以上二万元以下罚款。
（五）擅自占用道路、公共广场等摆摊设点的，由城市管理部门责令停止违法行为；继续违法经营的，可以依法扣押涉案的物品及其装盛器具，处二十元以上二百元以下罚款；擅自占用道路在货运车辆上兜售物品的，处五百元以上五千元以下罚款。依法决定实施扣押的，应当履行法定程序，制作并当场交付扣押决定书和清单。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_82a6b1e7246f_35 := inBand 500000 5000000
theorem rule_82a6b1e7246f_35 (fen : Nat) :
    check_82a6b1e7246f_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_82a6b1e7246f_35 499999, check_82a6b1e7246f_35 500000, check_82a6b1e7246f_35 5000000, check_82a6b1e7246f_35 5000001) =
    (false, true, true, false) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文
第三十一条　在地下管线保护范围内，禁止下列行为：
（一）擅自压占地下管线进行建设；
（二）损坏、擅自占用、非法挪移地下管线；
（三）损坏、擅自移动、覆盖、涂改、拆除地下管线标识；
（四）堆放、排放危险化学品；
（五）种植危及地下管线安全的深根植物；
（六）法律、法规规定的其他禁止行为。
禁止行为 · 「在地下管线保护范围内，禁止下列行为：」
-/
def check_519bd1f33e7f_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_519bd1f33e7f_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_519bd1f33e7f_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_519bd1f33e7f_31, and_assoc]
example : (check_519bd1f33e7f_31 false false false false false false, check_519bd1f33e7f_31 false false false false false true, check_519bd1f33e7f_31 true false false false false false) =
    (false, true, true) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文
第三十八条　有下列行为之一的，由自然资源和规划部门按照下列规定予以处罚：
（一）违反本条例第十三条规定，地下管线建设单位未经验线擅自开工或者未委托依法取得相应测绘资质证书的单位对地下管线工程施工进行跟踪测量的，责令停止建设，限期改正，可以处一千元以上五千元以下的罚款；
（二）违反本条例第十六条第一款规定，地下管线建设单位、其他工程建设单位未委托依法取得相应测绘资质证书的单位核查建设场地及其毗邻区域的地下管线现状的，责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
任一情形 · 「有下列行为之一的，由自然资源和规划部门按照下列规定予以处罚：」
-/
def check_519bd1f33e7f_38 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_519bd1f33e7f_38 (x1 x2 : Bool) :
    check_519bd1f33e7f_38 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_519bd1f33e7f_38]
example : (check_519bd1f33e7f_38 false false, check_519bd1f33e7f_38 false true, check_519bd1f33e7f_38 true false) =
    (false, true, true) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文
第三十九条　有下列行为之一的，由住房和城乡建设主管部门按照下列规定予以处罚：
（一）违反本条例第二十三条规定，地下管线施工单位在施工现场未设置封闭围挡、发现可能影响其他地下管线安全或者因施工损坏地下管线未采取安全防护措施的，责令限期改正，逾期未改正的，责令停业整顿，并处五万元以上十万元以下的罚款；
（二）违反本条例第二十四条第一款规定，地下管线建设单位未对地下管线工程的建设依法实行工程监理的，责令改正，处二十万元以上五十万元以下的罚款；
（三）违反本条例第二十四条第二款规定，工程监理单位未履行工程监理职责的，责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款；
（四）违反本条例第二十五条规定，地下管线工程竣工后，地下管线建设单位未组织竣工验收，擅自交付使用的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款。
任一情形 · 「有下列行为之一的，由住房和城乡建设主管部门按照下列规定予以处罚：」
-/
def check_519bd1f33e7f_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_519bd1f33e7f_39 (x1 x2 x3 x4 : Bool) :
    check_519bd1f33e7f_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_519bd1f33e7f_39, and_assoc]
example : (check_519bd1f33e7f_39 false false false false, check_519bd1f33e7f_39 false false false true, check_519bd1f33e7f_39 true false false false) =
    (false, true, true) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文
第四十条　有下列行为之一的，由地下管线相关主管部门按照下列规定予以处罚：
（一）违反本条例第二十一条规定，地下管线建设单位未按照标准和规范设置地下管线标识的，责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款，但法律、法规另有规定的从其规定；
（二）违反本条例第二十六条第二项、第三项规定，地下管线建设单位、地下管线使用单位未履行安全管理职责的，责令限期改正；逾期未改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_519bd1f33e7f_40 := inBand 1000000 5000000
theorem rule_519bd1f33e7f_40 (fen : Nat) :
    check_519bd1f33e7f_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_519bd1f33e7f_40 999999, check_519bd1f33e7f_40 1000000, check_519bd1f33e7f_40 5000000, check_519bd1f33e7f_40 5000001) =
    (false, true, true, false) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文
第四十三条　违反本条例第三十一条规定，从事危及地下管线安全活动的，由负有监督管理职责的主管部门责令停止违法行为，限期改正；造成严重后果的，对单位处五万元以上十万元以下的罚款，对个人处一万元以上五万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_519bd1f33e7f_43 := inBand 5000000 10000000
theorem rule_519bd1f33e7f_43 (fen : Nat) :
    check_519bd1f33e7f_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_519bd1f33e7f_43 4999999, check_519bd1f33e7f_43 5000000, check_519bd1f33e7f_43 10000000, check_519bd1f33e7f_43 10000001) =
    (false, true, true, false) := by decide

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文
第四十四条　违反本条例第三十二条第一款、第三款规定，地下管线建设单位未在规定的期限内报送地下管线工程项目档案资料，或者报送的地下管线工程项目档案资料不真实、不准确、不完整的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_519bd1f33e7f_44 := inBand 1000000 5000000
theorem rule_519bd1f33e7f_44 (fen : Nat) :
    check_519bd1f33e7f_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_519bd1f33e7f_44 999999, check_519bd1f33e7f_44 1000000, check_519bd1f33e7f_44 5000000, check_519bd1f33e7f_44 5000001) =
    (false, true, true, false) := by decide

/- 《淮安市地理标志促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3
原文
第十八条　本条例自2024年8月1日起施行。
施行日 · 「本条例自2024年8月1日起施行。」
-/
def check_c37894ddbe51_18 := reached 20240801
theorem rule_c37894ddbe51_18 (d : Nat) (h : check_c37894ddbe51_18 d) (later : Nat) (le : d ≤ later) :
    check_c37894ddbe51_18 later := reached_later h le
example : ¬ check_c37894ddbe51_18 20240731 ∧ check_c37894ddbe51_18 20240801 := by
  unfold check_c37894ddbe51_18 reached
  decide

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文
第二十三条　禁止任何单位和个人在大运河文化遗产保护区域内实施下列行为：
（一）涂污、损坏、擅自移动或者拆除大运河文化遗产保护标识标志和界桩；
（二）损毁、破坏大运河水工设施、航运设施、市政设施；
（三）擅自占用、围圈、挖掘或者填堵、覆盖大运河河道；
（四）向大运河水体以及在大运河坡岸倾倒或者堆放垃圾、废料、泥沙、泥浆、工程渣土等废弃物；
（五）向大运河河道擅自排放污染物或者未按排污许可的要求排放污染物；
（六）在大运河航道从事圈圩、围网、网箱养殖；
（七）其他危害大运河文化遗产的行为。
禁止行为 · 「禁止任何单位和个人在大运河文化遗产保护区域内实施下列行为：」
-/
def check_6d9eb4f7537e_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_6d9eb4f7537e_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_6d9eb4f7537e_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_6d9eb4f7537e_23, and_assoc]
example : (check_6d9eb4f7537e_23 false false false false false false false, check_6d9eb4f7537e_23 false false false false false false true, check_6d9eb4f7537e_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第十二条　任何单位和个人不得实施下列行为：
（一）在主要街道两侧和重点地区的临街建（构）筑物的屋顶、阳台和窗外堆放、吊挂、晾晒有碍市容的物品，平台、阳台内堆放的物品超出护栏的高度；
（二）损坏、擅自拆除主要街道两侧和重点地区临街建（构）筑物外立面统一设置的各类设施或者改变其位置、规格、式样以及颜色；
（三）擅自在建（构）筑物外立面搭建建（构）筑物；
（四）在建（构）筑物外立面涂写、刻画，擅自张挂、张贴宣传品等；
（五）其他违反城市容貌标准的行为。
违反第一款第一项规定的，由城市管理行政执法部门责令限期改正，采取补救措施；逾期不改正的，给予警告，并可以对单位处二百元以上二千元以下罚款，对个人处五十元以上二百元以下罚款。
违反第一款第二项规定的，由城市管理行政执法部门责令限期改正；逾期不改正的，处五百元以上三千元以下罚款，造成设施损毁或者丧失使用功能的，应当依法承担赔偿责任。
违反第一款第四项规定的，由城市管理行政执法部门责令限期改正，采取补救措施；逾期不改正的，给予警告，处一百元以上一千元以下罚款。其中，对有组织地利用涂写、刻画、张挂、张贴进行宣传的，可以处二千元以上二万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3abed9de5f4e_12 := inBand 20000 200000
theorem rule_3abed9de5f4e_12 (fen : Nat) :
    check_3abed9de5f4e_12 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3abed9de5f4e_12 19999, check_3abed9de5f4e_12 20000, check_3abed9de5f4e_12 200000, check_3abed9de5f4e_12 200001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第十四条　设置户外广告设施应当遵循安全、节能和环保原则，符合城市容貌标准、技术规范、户外广告设置规划的相关规定。
有下列情形之一的，不得设置户外广告设施：
（一）利用交通安全设施、交通标志、永久性测量标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志、永久性测量标志使用的；
（三）产生噪声污染、光污染、影响居民正常生活的；
（四）妨碍相邻方通风、采光、通行等权利的；
（五）利用行道树或者损毁绿地的；
（六）危及建（构）筑物安全或者利用危房、违法建（构）筑物的；
（七）利用建（构）筑物玻璃幕墙、立柱和门窗外表的；
（八）在国家机关建设用地范围、文物保护单位保护范围和建设控制地带、风景名胜区核心景区内的；
（九）在市、县（区）人民政府禁止设置户外广告的区域内的；
（十）法律、法规禁止设置的其他情形。
设置户外广告设施应当依法取得许可，并按照许可的位置、规格、功能等要求设置。
违反第三款规定，设置户外广告设施未取得许可的，由城市管理行政执法部门责令限期改正或者拆除，并依照相关法律、法规的规定予以处罚；法律、法规没有规定的，可以处一万元以上五万元以下罚款；拒不拆除的，依法拆除。未按照许可的位置、规格、功能等要求设置的，由城市管理行政执法部门责令限期改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3abed9de5f4e_14 := inBand 1000000 5000000
theorem rule_3abed9de5f4e_14 (fen : Nat) :
    check_3abed9de5f4e_14 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3abed9de5f4e_14 999999, check_3abed9de5f4e_14 1000000, check_3abed9de5f4e_14 5000000, check_3abed9de5f4e_14 5000001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第十五条　市城市管理部门应当根据国家、省相关技术规范制定户外招牌设置的实施细则，并向社会公布。
设置户外招牌应当符合国家、省、市相关标准、规范，与周围景观相协调，与建（构）筑物本身以及相邻户外招牌的高度、造型、色彩和规格等相协调。户外招牌出现损毁、污染的，设置者应当及时修复、更换、清洗或者拆除。
违反第二款规定，设置户外招牌不符合相关标准、规范的，由城市管理行政执法部门责令限期改正；逾期未改正的，处五百元以上五千元以下罚款；户外招牌出现损毁、污染，未及时修复、更换、清洗或者拆除的，由城市管理行政执法部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_3abed9de5f4e_15 := inBand 50000 500000
theorem rule_3abed9de5f4e_15 (fen : Nat) :
    check_3abed9de5f4e_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3abed9de5f4e_15 49999, check_3abed9de5f4e_15 50000, check_3abed9de5f4e_15 500000, check_3abed9de5f4e_15 500001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第十六条　户外广告设施的设置者或者使用者应当加强户外广告设施的管理和维护，及时修复或者拆除破损的户外广告设施，对存在安全隐患的户外广告设施应当及时消除安全隐患。
违反前款规定，设置者或者使用者未及时修复、拆除破损或者存在安全隐患的户外广告设施的，由城市管理行政执法部门责令限期修复或者拆除；逾期未修复或者拆除的，处一千元以上五千元以下罚款，对存在安全隐患的依法拆除。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_3abed9de5f4e_16 := inBand 100000 500000
theorem rule_3abed9de5f4e_16 (fen : Nat) :
    check_3abed9de5f4e_16 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_3abed9de5f4e_16 99999, check_3abed9de5f4e_16 100000, check_3abed9de5f4e_16 500000, check_3abed9de5f4e_16 500001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第十七条　因举办会展、节庆、文化、体育、旅游、公益宣传等活动，在建（构）筑物以及其他设施上临时悬挂、张贴宣传品的，应当经有关部门批准，到期后及时拆除、清理。
违反前款规定，活动到期后不及时拆除、清理宣传品的，由城市管理行政执法部门责令清除，处一百元以上五百元以下罚款；逾期不拆除、清理的，代为拆除、清理，所需费用由违法行为人承担。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_3abed9de5f4e_17 := inBand 10000 50000
theorem rule_3abed9de5f4e_17 (fen : Nat) :
    check_3abed9de5f4e_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_3abed9de5f4e_17 9999, check_3abed9de5f4e_17 10000, check_3abed9de5f4e_17 50000, check_3abed9de5f4e_17 50001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第二十条　在城市道路上禁止下列行为：
（一）破坏道路及其附属设施，擅自挖掘道路；
（二）无防护设施直接在路面上搅拌建筑物料；
（三）污损道路及其附属设施；
（四）擅自沿路牙石设置实体坡道；
（五）占用和损坏无障碍设施；
（六）擅自占用城市高架桥等桥下空间；
（七）法律、法规规定的其他禁止行为。
违反前款第一项规定的，由城市管理行政执法部门责令限期改正，可以处二千元以上二万元以下罚款。违反前款第二项规定的，由城市管理行政执法部门责令改正，可以处二百元以上二千元以下罚款。违反前款第三项、第四项规定的，由城市管理行政执法部门或者有关部门责令改正，处二百元以上二千元以下罚款。违反前款第五项规定的，由住房和城乡建设、民政、交通运输等相关主管部门责令限期改正；逾期未改正的，对单位处一万元以上三万元以下罚款，对个人处一百元以上五百元以下罚款。违反前款第六项规定的，由城市管理行政执法部门或者有关部门责令改正；拒不改正的，依法处罚。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3abed9de5f4e_20 := inBand 200000 2000000
theorem rule_3abed9de5f4e_20 (fen : Nat) :
    check_3abed9de5f4e_20 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3abed9de5f4e_20 199999, check_3abed9de5f4e_20 200000, check_3abed9de5f4e_20 2000000, check_3abed9de5f4e_20 2000001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第二十一条　在城市道路绿化带内禁止下列行为：
（一）堆放物料；
（二）种植粮食、蔬菜等作物；
（三）攀折花木，损毁绿地；
（四）擅自砍伐、移植树木。
违反前款第一项、第二项规定的，由城市管理行政执法部门责令限期改正；逾期不改正的，可以处所占绿化用地面积每平方米五百元以上一千元以下罚款。违反前款第三项、第四项规定的，由城市管理行政执法部门责令停止侵害，可以处损失费一倍以上五倍以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_3abed9de5f4e_21 := inBand 50000 100000
theorem rule_3abed9de5f4e_21 (fen : Nat) :
    check_3abed9de5f4e_21 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3abed9de5f4e_21 49999, check_3abed9de5f4e_21 50000, check_3abed9de5f4e_21 100000, check_3abed9de5f4e_21 100001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第二十四条　城市管理部门应当根据市民出行需求和城市承载能力，科学设定互联网租赁车辆投放总量，加强对互联网租赁车辆运营企业和互联网租赁车辆停放秩序的监督管理。
互联网租赁车辆运营企业应当履行企业主体责任，遵守市、县（区）人民政府及其有关部门允许的投放范围、数量和相关管理要求，有序投放车辆，对车辆规范停放实施跟踪管理，加强车辆日常养护，及时回收故障、破损、废弃车辆。
互联网租赁车辆使用者应当文明骑行、爱护车辆，按照非机动车的管理要求规范停放。
违反第二款规定，影响市容环卫的，由城市管理行政执法部门责令限期改正；逾期不改正的，可以处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3abed9de5f4e_24 := inBand 500000 5000000
theorem rule_3abed9de5f4e_24 (fen : Nat) :
    check_3abed9de5f4e_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3abed9de5f4e_24 499999, check_3abed9de5f4e_24 500000, check_3abed9de5f4e_24 5000000, check_3abed9de5f4e_24 5000001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第二十五条　机动车和非机动车应当保持外观整洁，喷涂、贴附标识与图案应当符合安全驾驶和城市容貌标准要求。
违反前款规定，机动车喷涂、贴附标识与图案影响安全驾驶的，由公安机关交通管理部门处警告或者五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3abed9de5f4e_25 := inBand 5000 20000
theorem rule_3abed9de5f4e_25 (fen : Nat) :
    check_3abed9de5f4e_25 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3abed9de5f4e_25 4999, check_3abed9de5f4e_25 5000, check_3abed9de5f4e_25 20000, check_3abed9de5f4e_25 20001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第二十八条　城市管理部门应当加强对机动车清洗经营场点的管理。
机动车清洗经营场点应当配备污水、污泥收集和处理设施。
机动车清洗经营场点不得实施下列行为：
（一）占用道路、绿化带等公共设施；
（二）堵塞、损坏排水管道等市政设施；
（三）将污水排入非污水管道；
（四）向路面排放污水。
违反第三款第一项规定的，由城市管理行政执法部门责令停止违法行为，处二百元以上二千元以下罚款。违反第三款第二项规定的，由住房和城乡建设等主管部门按照职责责令赔偿损失，处五千元以上二万元以下罚款。违反第三款第三项规定的，由住房和城乡建设部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。违反第三款第四项规定的，由住房和城乡建设等主管部门按照职责责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3abed9de5f4e_28 := inBand 20000 200000
theorem rule_3abed9de5f4e_28 (fen : Nat) :
    check_3abed9de5f4e_28 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3abed9de5f4e_28 19999, check_3abed9de5f4e_28 20000, check_3abed9de5f4e_28 200000, check_3abed9de5f4e_28 200001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第三十条　市、县（区）、镇人民政府应当按照不影响市容环卫、安全、道路通行和方便居民生活的原则，设置餐饮、集市、季节性农副产品销售以及修车、缝补、配锁等临时经营场点，划定经营区域，明确经营时间、经营范围，根据需要和有关规定配套设置供水、供电和污水、垃圾收集等必要设施，确定管理责任人。临时经营场点的设置应当征求公众意见后确定，并向社会公布。
城市管理部门应当统筹配备环卫设施，加强临时经营场点的管理。
临时经营场点的经营者应当按照批准的地点、时限经营，保持场地及周围环境卫生整洁。
禁止擅自占用道路、过街天桥、地下过街通道或者其他公共场地摆摊设点，禁止擅自占用道路在货运车辆上兜售物品。
违反第三款规定的，由城市管理行政执法部门责令改正；污染环境的，对个人处五十元以上二百元以下罚款，对单位处二百元以上一千元以下罚款。违反第四款规定，擅自占用道路、过街天桥、地下过街通道或者其他公共场地摆摊设点的，由城市管理行政执法部门责令停止违法行为；继续违法经营的，可以依法扣押涉案的物品及其装盛器具，处二十元以上二百元以下罚款；擅自占用道路在货运车辆上兜售物品的，由城市管理行政执法部门处五百元以上五千元以下罚款。依法决定实施扣押的，应当履行法定程序，制作并当场交付扣押决定书和清单。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_3abed9de5f4e_30 := inBand 5000 20000
theorem rule_3abed9de5f4e_30 (fen : Nat) :
    check_3abed9de5f4e_30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_3abed9de5f4e_30 4999, check_3abed9de5f4e_30 5000, check_3abed9de5f4e_30 20000, check_3abed9de5f4e_30 20001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第三十一条　任何单位和个人不得在所在地人民政府禁止的区域和时段露天烧烤食品或者为露天烧烤食品提供场所。
违反前款规定，由城市管理行政执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_3abed9de5f4e_31 := inBand 50000 500000
theorem rule_3abed9de5f4e_31 (fen : Nat) :
    check_3abed9de5f4e_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3abed9de5f4e_31 49999, check_3abed9de5f4e_31 50000, check_3abed9de5f4e_31 500000, check_3abed9de5f4e_31 500001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第三十二条　利用广场等公共场所举办展演展销活动，举办者应当按照有关部门的要求进行，落实环境卫生、安全保卫等保障措施，活动结束时应当及时清理现场，保证场所整洁。
违反前款规定不及时清理现场的，由城市管理行政执法部门责令改正，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_3abed9de5f4e_32 := inBand 50000 500000
theorem rule_3abed9de5f4e_32 (fen : Nat) :
    check_3abed9de5f4e_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3abed9de5f4e_32 49999, check_3abed9de5f4e_32 50000, check_3abed9de5f4e_32 500000, check_3abed9de5f4e_32 500001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第三十三条　沿街和公共广场周围建（构）筑物内的经营者应当按照市容环卫责任要求履行相应责任，不得违反市容环卫、道路通行等规定，擅自超出门窗、外墙进行店外占道经营、作业或者展示商品。
违反前款规定，由城市管理行政执法部门责令限期改正；逾期不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_3abed9de5f4e_33 := inBand 10000 100000
theorem rule_3abed9de5f4e_33 (fen : Nat) :
    check_3abed9de5f4e_33 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_3abed9de5f4e_33 9999, check_3abed9de5f4e_33 10000, check_3abed9de5f4e_33 100000, check_3abed9de5f4e_33 100001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第三十八条　从事建筑垃圾运输的企业应当具备下列条件：
（一）具有独立企业法人主体资格；
（二）有适度规模的自有运输车辆、装载车辆；
（三）有健全的运输车辆运营、安全、质量、保养和监测等管理制度；
（四）有与车辆规模相适应的停车场地和车辆冲洗设备；
（五）有全密闭运输机械装置或者密闭苫盖装置，安装行驶、定位以及装卸记录仪；
（六）车辆按照规定喷印所属企业名称、标志、编号、反光标贴以及放大的号牌，车身颜色醒目并相对统一；
（七）法律、法规规定的其他条件。
全部条件 · 「从事建筑垃圾运输的企业应当具备下列条件：」
-/
def check_3abed9de5f4e_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_3abed9de5f4e_38 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3abed9de5f4e_38 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_3abed9de5f4e_38, and_assoc]
example : (check_3abed9de5f4e_38 true true true true true true true, check_3abed9de5f4e_38 true true true true true true false, check_3abed9de5f4e_38 false true true true true true true) =
    (true, false, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第三十九条　在建筑垃圾运输过程中，禁止下列行为：
（一）不按照规定的时间和路线运输；
（二）未采取密闭或者其他措施防止遗撒；
（三）在车辆运行时未正常使用卫星定位等监控设备；
（四）未按规定设置标识标志；
（五）车轮带泥行驶。
违反前款第一项、第二项规定的，由城市管理行政执法部门依照相关法律、法规的规定进行处罚。违反前款第三项、第四项规定的，由城市管理行政执法部门责令改正，可以处五百元以上三千元以下罚款。违反前款第五项规定的，由城市管理行政执法部门责令运输单位采取补救措施，处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def check_3abed9de5f4e_39 := inBand 50000 300000
theorem rule_3abed9de5f4e_39 (fen : Nat) :
    check_3abed9de5f4e_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_3abed9de5f4e_39 49999, check_3abed9de5f4e_39 50000, check_3abed9de5f4e_39 300000, check_3abed9de5f4e_39 300001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第四十一条　建设单位报批的建设项目环境影响评价文件应当包括扬尘污染防治内容。建设单位应当将扬尘污染防治费用列入工程造价，在施工合同中应当明确施工单位的扬尘污染防治责任。
施工单位应当制定建设工程施工扬尘污染防治实施方案，建立扬尘污染防治责任制，在施工场地公示扬尘污染防治措施、负责人、扬尘监督管理主管部门等信息。
监理单位应当将监理扬尘治理情况纳入日常工作，对施工单位未按照扬尘污染防治实施方案施工的，应当要求其立即改正，并及时报告建设单位。
违反第二款规定的，由有关部门责令限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；逾期不改正的，责令停工整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3abed9de5f4e_41 := inBand 1000000 5000000
theorem rule_3abed9de5f4e_41 (fen : Nat) :
    check_3abed9de5f4e_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3abed9de5f4e_41 999999, check_3abed9de5f4e_41 1000000, check_3abed9de5f4e_41 5000000, check_3abed9de5f4e_41 5000001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第四十二条　房屋建筑、市政基础设施、水利、交通等工程施工工地应当设置连续、密闭的硬质围挡。施工工地位于主要街道和重点地区的，围挡高度不低于二百五十厘米；其余区域的，围挡高度不低于一百八十厘米。应急抢修维护市政基础设施的施工区域，围挡高度不低于一百二十厘米。
拆除城市主要街道和重点地区建（构）筑物的施工区域，应当设置高度不低于二百厘米的硬质封闭围挡（栏）。
围挡的材质、色调应当统一并保持整洁。
违反第一款、第二款规定，在施工工地未设置硬质密闭围挡或者硬质封闭围挡（栏）的，由住房和城乡建设等主管部门按照职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3abed9de5f4e_42 := inBand 1000000 10000000
theorem rule_3abed9de5f4e_42 (fen : Nat) :
    check_3abed9de5f4e_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3abed9de5f4e_42 999999, check_3abed9de5f4e_42 1000000, check_3abed9de5f4e_42 10000000, check_3abed9de5f4e_42 10000001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第四十三条　施工单位应当对建设工程施工工地内的车行道路实施硬化，在出入口安装冲洗设施，将车身或者车轮带有泥土的驶出车辆冲洗干净，保持出入口通道整洁。
施工机械在挖土、装土、堆土、路面切割、破碎等作业时，应当采取洒水、喷雾等控尘防范措施。
拆除工程除不具备条件进行洒水喷淋或者采取洒水喷淋措施可能导致危及施工安全的外，施工单位应当对拆除部位采取持续加压喷淋措施，抑制扬尘产生。需爆破作业的，应当在爆破作业区外围洒水喷湿。在拆除工程施工中，禁止从高处抛洒建筑垃圾。
违反第一款、第二款、第三款规定，施工工地未采取冲洗车辆和地面、洒水抑尘等有效防尘降尘措施的，由住房和城乡建设等主管部门按照职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_3abed9de5f4e_43 := inBand 1000000 10000000
theorem rule_3abed9de5f4e_43 (fen : Nat) :
    check_3abed9de5f4e_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_3abed9de5f4e_43 999999, check_3abed9de5f4e_43 1000000, check_3abed9de5f4e_43 10000000, check_3abed9de5f4e_43 10000001) =
    (false, true, true, false) := by decide

/- 《淮安市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa
原文
第四十八条　市容环卫责任区应当符合国家、省、市城市容貌标准和相关环境卫生服务质量标准。
城市管理部门应当按照城市容貌标准和环境卫生标准，与市容环卫责任区责任人签订市容环卫责任书。市容环卫责任人应当按照下列要求履行市容环卫责任区责任：
（一）保持责任区范围内的市容整洁，没有乱设摊、乱搭建、乱张贴、乱吊挂、乱停车、乱堆放等行为；
（二）保持责任区范围内的环境卫生整洁，无垃圾、杂物；
（三）保持责任区范围内的建（构）筑物和其他设施的外立面整洁、完好、美观。
市容环卫责任人对责任区范围内损害市容的行为，应当予以劝阻、制止；劝阻、制止无效的，向所在地城市管理等有关部门、镇人民政府或者街道办事处报告。
市容环卫责任人不履行市容环卫责任，由市、县（区）城市管理行政执法部门责令限期改正；逾期不改正的，给予警告，可以并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_3abed9de5f4e_48 := inBand 20000 200000
theorem rule_3abed9de5f4e_48 (fen : Nat) :
    check_3abed9de5f4e_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_3abed9de5f4e_48 19999, check_3abed9de5f4e_48 20000, check_3abed9de5f4e_48 200000, check_3abed9de5f4e_48 200001) =
    (false, true, true, false) := by decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文
第二十七条　市、县（区）人民政府应当建立城市管理、生态环境、住房和城乡建设、交通运输、水利、公安等有关部门和镇人民政府、街道办事处参与的联合执法机制，及时发现和查处建筑垃圾处置活动中的违法行为。
有下列情形之一，城市管理等部门可以对违法处置的建筑垃圾及其设施、设备、场所、工具、物品依法予以查封、扣押：
（一）可能造成证据灭失、被隐匿或者非法转移的；
（二）造成或者可能造成严重环境污染的。
任一情形 · 「有下列情形之一，城市管理等部门可以对违法处置的建筑垃圾及其设施、设备、场所、工具、物品依法予以查封、扣押：」
-/
def check_34dc7f8cd778_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_34dc7f8cd778_27 (x1 x2 : Bool) :
    check_34dc7f8cd778_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_34dc7f8cd778_27]
example : (check_34dc7f8cd778_27 false false, check_34dc7f8cd778_27 false true, check_34dc7f8cd778_27 true false) =
    (false, true, true) := by decide

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文
第三十一条　违反本条例第十八条规定，装饰装修垃圾管理责任人未设置装饰装修垃圾暂存场所，或者未将装饰装修垃圾交给经城市管理部门依法核准运输建筑垃圾的单位清运的，由城市管理部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_34dc7f8cd778_31 := inBand 50000 500000
theorem rule_34dc7f8cd778_31 (fen : Nat) :
    check_34dc7f8cd778_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_34dc7f8cd778_31 49999, check_34dc7f8cd778_31 50000, check_34dc7f8cd778_31 500000, check_34dc7f8cd778_31 500001) =
    (false, true, true, false) := by decide

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文
第四十七条　违反本条例规定，携带宠物进入医院、商场、餐馆等公共场所，携带宠物乘坐公共交通工具，不清理宠物户外粪便，或者携犬外出不使用牵引带牵引的，由城市管理行政执法部门责令改正；拒不改正的，处以一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def check_da58e444018b_47 := inBand 10000 20000
theorem rule_da58e444018b_47 (fen : Nat) :
    check_da58e444018b_47 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_da58e444018b_47 9999, check_da58e444018b_47 10000, check_da58e444018b_47 20000, check_da58e444018b_47 20001) =
    (false, true, true, false) := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文
第二十八条　在工程建设或者生产经营活动中，发现文物或者疑似文物的，应当按照下列程序处置：
（一）施工单位或者生产经营者应当立即停止工程施工或者生产活动，保护好现场，并及时向所在地文物行政部门报告；
（二）文物行政部门接到报告后，应当立即赶到现场，并根据实际需要报请当地人民政府通知公安机关保护现场。公安机关接到通知后应当及时到达现场，履行保护职责；
（三）文物行政部门应当在七日内提出处理意见。需要进行考古发掘的，依法组织考古发掘；
（四）经过考古发掘发现重要文物需要原址保护的，所在地人民政府与建设单位或者生产经营者协商后，属于国有土地的，可以依法另行安排用地，或者依法收回土地使用权、退还已交纳的土地出让金；属于集体土地的，可以调整用地或者依法征收。
日数余量 · 「七日内」
-/
def check_0cf3cf18efbb_28 := remaining .day 7
theorem rule_0cf3cf18efbb_28 (used : Nat) :
    (∃ r : Int, check_0cf3cf18efbb_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_0cf3cf18efbb_28 .day 6, check_0cf3cf18efbb_28 .day 7, check_0cf3cf18efbb_28 .day 8, check_0cf3cf18efbb_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文
第四十五条　违反本条例第二十条规定，有下列行为之一的，由文物行政部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，依法由原发证机关吊销资质证书：
（一）擅自修建建筑物、构筑物或者设置户外广告设施的；
（二）擅自修建人造景点的；
（三）擅自进行爆破、钻探、挖掘等作业的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_0cf3cf18efbb_45 := inBand 5000000 50000000
theorem rule_0cf3cf18efbb_45 (fen : Nat) :
    check_0cf3cf18efbb_45 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0cf3cf18efbb_45 4999999, check_0cf3cf18efbb_45 5000000, check_0cf3cf18efbb_45 50000000, check_0cf3cf18efbb_45 50000001) =
    (false, true, true, false) := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文
第四十六条　违反本条例第二十二条第二项规定，未经考古调查、勘探，擅自在地下、水下文物埋藏区进行施工的，由文物行政部门责令改正；造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_0cf3cf18efbb_46 := inBand 5000000 50000000
theorem rule_0cf3cf18efbb_46 (fen : Nat) :
    check_0cf3cf18efbb_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0cf3cf18efbb_46 4999999, check_0cf3cf18efbb_46 5000000, check_0cf3cf18efbb_46 50000000, check_0cf3cf18efbb_46 50000001) =
    (false, true, true, false) := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文
第四十七条　违反本条例第二十八条第一项规定，发现文物或者疑似文物后仍继续施工、进行生产活动或者不保护现场的，文物行政部门应当予以制止，责令限期采取补救措施；造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_0cf3cf18efbb_47 := inBand 5000000 50000000
theorem rule_0cf3cf18efbb_47 (fen : Nat) :
    check_0cf3cf18efbb_47 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0cf3cf18efbb_47 4999999, check_0cf3cf18efbb_47 5000000, check_0cf3cf18efbb_47 50000000, check_0cf3cf18efbb_47 50000001) =
    (false, true, true, false) := by decide

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文
第四十八条　违反本条例第三十条和第三十一条第一款第二项规定，未经批准或者未按照已批准的修缮计划和工程设计方案进行施工的，由文物行政部门责令改正；造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_0cf3cf18efbb_48 := inBand 5000000 50000000
theorem rule_0cf3cf18efbb_48 (fen : Nat) :
    check_0cf3cf18efbb_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_0cf3cf18efbb_48 4999999, check_0cf3cf18efbb_48 5000000, check_0cf3cf18efbb_48 50000000, check_0cf3cf18efbb_48 50000001) =
    (false, true, true, false) := by decide

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文
第十四条　永久性绿地内禁止下列行为：
（一）擅自占用绿地；
（二）损坏绿地设施；
（三）倾倒、焚烧垃圾；
（四）擅自砍伐、移植、修剪树木；
（五）擅自取土、取水；
（六）擅自架（铺）设市政、电力、通信、消防等管线；
（七）擅自设置各类标牌、户外广告设施；
（八）其他毁坏永久性绿地的行为。
禁止行为 · 「永久性绿地内禁止下列行为：」
-/
def check_9fdb08eda5ed_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9fdb08eda5ed_14 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9fdb08eda5ed_14 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9fdb08eda5ed_14, and_assoc]
example : (check_9fdb08eda5ed_14 false false false false false false false false, check_9fdb08eda5ed_14 false false false false false false false true, check_9fdb08eda5ed_14 true false false false false false false false) =
    (false, true, true) := by decide

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文
第十九条　因公共应急抢险，需在永久性绿地内修剪或者移动树木、开挖绿地、填埋水体、改变设施的，抢险单位可以先行处理，但是应当在抢险之日起三个工作日内到市、县（区）主管城市绿化的部门补办相关手续，并在险情排除后一个月内按要求恢复原状。
工作日数余量 · 「三个工作日内」
-/
def check_9fdb08eda5ed_19 := remaining .workday 3
theorem rule_9fdb08eda5ed_19 (used : Nat) :
    (∃ r : Int, check_9fdb08eda5ed_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_9fdb08eda5ed_19 .workday 2, check_9fdb08eda5ed_19 .workday 3, check_9fdb08eda5ed_19 .workday 4, check_9fdb08eda5ed_19 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市永久性绿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d
原文
第二十五条　违反本条例规定，在永久性绿地范围内有下列行为之一的，由市、县（区）主管城市绿化的部门责令停止违法行为，造成损失的，应当赔偿损失，可以处损失额一倍以上五倍以下的罚款；未造成损失的，对个人处以一百元以上五百元以下的罚款，对单位处以一千元以上五千元以下的罚款：
（一）擅自砍伐、移植、修剪树木的；
（二）擅自取土的；
（三）擅自架（铺）设市政、电力、通信、消防等管线的。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_9fdb08eda5ed_25 := inBand 10000 50000
theorem rule_9fdb08eda5ed_25 (fen : Nat) :
    check_9fdb08eda5ed_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_9fdb08eda5ed_25 9999, check_9fdb08eda5ed_25 10000, check_9fdb08eda5ed_25 50000, check_9fdb08eda5ed_25 50001) =
    (false, true, true, false) := by decide

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文
第十三条　本市严格控制占用湿地。
国家重要湿地和省级重要湿地的占用管控，按照国家和省有关规定执行。
建设项目选址、选线应当避让湿地，确实无法避让的，应当尽量减少占用，并采取必要措施减轻对湿地生态功能的不利影响。
建设项目规划选址、选线审批或者核准时，涉及市级湿地的，应当征求市自然资源主管部门的意见；涉及其他湿地的，应当征求县（区）自然资源主管部门的意见。自然资源主管部门应当在十个工作日内出具相关意见。
工作日数余量 · 「十个工作日内」
-/
def check_bfc91567ae57_13 := remaining .workday 10
theorem rule_bfc91567ae57_13 (used : Nat) :
    (∃ r : Int, check_bfc91567ae57_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_bfc91567ae57_13 .workday 9, check_bfc91567ae57_13 .workday 10, check_bfc91567ae57_13 .workday 11, check_bfc91567ae57_13 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文
第十四条　餐厨垃圾收集、运输和处置服务企业不得有下列行为：
（一）拒绝收集、运输已签订协议的单位和个人产生的餐厨垃圾；
（二）将餐厨垃圾和其他垃圾混合收集、运输；
（三）销售废弃食用油脂；
（四）擅自拆除、关闭或者损毁监控设备；
（五）法律、法规禁止的其他行为。
禁止行为 · 「餐厨垃圾收集、运输和处置服务企业不得有下列行为：」
-/
def check_98ee892d7c26_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_98ee892d7c26_14 (x1 x2 x3 x4 x5 : Bool) :
    check_98ee892d7c26_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_98ee892d7c26_14, and_assoc]
example : (check_98ee892d7c26_14 false false false false false, check_98ee892d7c26_14 false false false false true, check_98ee892d7c26_14 true false false false false) =
    (false, true, true) := by decide

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文
第二十一条　违反本条例第九条第二款规定，未取得服务许可证的单位和个人从事餐厨垃圾经营性收集、运输、处置活动的，由城市管理部门责令改正；拒不改正的，对单位处一万元以上三万元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_98ee892d7c26_21 := inBand 1000000 3000000
theorem rule_98ee892d7c26_21 (fen : Nat) :
    check_98ee892d7c26_21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_98ee892d7c26_21 999999, check_98ee892d7c26_21 1000000, check_98ee892d7c26_21 3000000, check_98ee892d7c26_21 3000001) =
    (false, true, true, false) := by decide

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文
第二十二条　违反本条例第十一条第二项规定，未将餐厨垃圾单独存放的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_98ee892d7c26_22 := inBand 100000 1000000
theorem rule_98ee892d7c26_22 (fen : Nat) :
    check_98ee892d7c26_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_98ee892d7c26_22 99999, check_98ee892d7c26_22 100000, check_98ee892d7c26_22 1000000, check_98ee892d7c26_22 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
