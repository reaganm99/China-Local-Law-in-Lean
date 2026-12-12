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

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第十三条　饲养犬龄满三个月的犬只，养犬人应当自取得犬只狂犬病免疫证明之日起十五日内，向居住地公安机关申请办理养犬登记。
居民申请养犬登记，应当提供下列资料：
（一）居民身份证、户口本等身份证明；
（二）不动产权属证明或者房屋租赁合同；
（三）犬只免疫证明。
护卫犬饲养单位申请养犬登记，应当提供下列资料：
（一）营业执照或者统一社会信用代码证书等身份证明；
（二）法定代表人身份证明；
（三）犬只护卫场所证明；
（四）犬只免疫证明。
日数余量 · 「自取得犬只狂犬病免疫证明之日起十五日内」
-/
def check_12861f829f4b_13 := remaining .day 15
theorem rule_12861f829f4b_13 (used : Nat) :
    (∃ r : Int, check_12861f829f4b_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_12861f829f4b_13 .day 14, check_12861f829f4b_13 .day 15, check_12861f829f4b_13 .day 16, check_12861f829f4b_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第十七条　养犬人住所地或者居所地、犬只护卫场所等发生变更的，养犬人应当自变更之日起三十日内申请办理养犬变更登记。
犬只死亡、转让或者送交收容的，养犬人应当在三十日内办理养犬登记注销手续。
犬只被没收的，公安机关应当及时注销养犬登记。
养犬登记证、犬牌、犬只电子身份标识遗失或者毁损的，养犬人应当在十五日内向原登记机关申请补发、补植。
日数余量 · 「自变更之日起三十日内」
-/
def check_12861f829f4b_17 := remaining .day 30
theorem rule_12861f829f4b_17 (used : Nat) :
    (∃ r : Int, check_12861f829f4b_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_12861f829f4b_17 .day 29, check_12861f829f4b_17 .day 30, check_12861f829f4b_17 .day 31, check_12861f829f4b_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第三十三条　违反本条例第十二条规定，未对犬龄满三个月或者免疫间隔期满的犬只进行狂犬病免疫接种的，由农业农村部门责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_12861f829f4b_33 := inBand 100000 500000
theorem rule_12861f829f4b_33 (fen : Nat) :
    check_12861f829f4b_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_12861f829f4b_33 99999, check_12861f829f4b_33 100000, check_12861f829f4b_33 500000, check_12861f829f4b_33 500001) =
    (false, true, true, false) := by decide

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第三十四条　违反本条例第十三条、第十五条规定，养犬未经登记的，由公安机关责令限期申请办理登记手续；逾期不申请的，对个人处以五百元以下罚款，对单位处以二千元以上五千元以下罚款，并没收犬只。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_12861f829f4b_34 := inBand 200000 500000
theorem rule_12861f829f4b_34 (fen : Nat) :
    check_12861f829f4b_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_12861f829f4b_34 199999, check_12861f829f4b_34 200000, check_12861f829f4b_34 500000, check_12861f829f4b_34 500001) =
    (false, true, true, false) := by decide

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第三十五条　违反本条例第十六条、第十七条规定，养犬人逾期不办理养犬年检、变更、注销、补办、补植手续的，由公安机关责令限期改正；逾期不改正的，对个人处以二百元以下罚款，对单位处以五百元以上二千元以下罚款，可以收容犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_12861f829f4b_35 := inBand 50000 200000
theorem rule_12861f829f4b_35 (fen : Nat) :
    check_12861f829f4b_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_12861f829f4b_35 49999, check_12861f829f4b_35 50000, check_12861f829f4b_35 200000, check_12861f829f4b_35 200001) =
    (false, true, true, false) := by decide

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第三十六条　违反本条例第二十条第二款规定，养犬人未采取有效措施制止犬吠干扰他人正常生活的，由公安机关处以警告； 警告后不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_12861f829f4b_36 := inBand 20000 50000
theorem rule_12861f829f4b_36 (fen : Nat) :
    check_12861f829f4b_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_12861f829f4b_36 19999, check_12861f829f4b_36 20000, check_12861f829f4b_36 50000, check_12861f829f4b_36 50001) =
    (false, true, true, false) := by decide

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文
第三十九条　养犬人未按照本条例规定有效约束犬只致使犬只伤人的，由公安机关对个人处以一千元以上二千元以下罚款，对单位处以二千元以上五千元以下罚款；两次以上伤害他人或者一次伤害两人以上的，由公安机关没收犬只，注销养犬登记，对个人处以三千元以上五千元以下罚款，对单位处以五千元以上一万元以下罚款，对违法行为人五年内不予办理养犬登记。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_12861f829f4b_39 := inBand 100000 200000
theorem rule_12861f829f4b_39 (fen : Nat) :
    check_12861f829f4b_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_12861f829f4b_39 99999, check_12861f829f4b_39 100000, check_12861f829f4b_39 200000, check_12861f829f4b_39 200001) =
    (false, true, true, false) := by decide

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文
第二十三条　养老机构的设立应当符合国家有关规定，依法办理登记等相关手续，并在收住老年人后十个工作日内依法办理备案。
数据和政务服务部门应当与民政部门建立数据共享机制，定期向民政部门推送登记的养老机构信息。
民政部门应当依法核查养老机构运营状况、服务资质及安全条件，引导符合条件的养老机构依法依规备案。
工作日数余量 · 「十个工作日内」
-/
def check_43f60a68e5f4_23 := remaining .workday 10
theorem rule_43f60a68e5f4_23 (used : Nat) :
    (∃ r : Int, check_43f60a68e5f4_23 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_43f60a68e5f4_23 .workday 9, check_43f60a68e5f4_23 .workday 10, check_43f60a68e5f4_23 .workday 11, check_43f60a68e5f4_23 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文
第二十五条　禁止下列污染或者可能污染地下水的行为：
（一）利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物；
（二）利用岩层孔隙、裂隙、溶洞、废弃矿坑等贮存石化原料及产品、农药、危险废物、城镇污水处理设施产生的污泥和处理后的污泥或者其他有毒有害物质；
（三）利用无防渗漏措施的沟渠、坑塘等输送或者贮存含有毒污染物的废水、含病原体的污水和其他废弃物；
（四）法律、法规禁止的其他污染或者可能污染地下水的行为。
禁止行为 · 「禁止下列污染或者可能污染地下水的行为：」
-/
def check_c03a27a1bde6_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c03a27a1bde6_25 (x1 x2 x3 x4 : Bool) :
    check_c03a27a1bde6_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c03a27a1bde6_25, and_assoc]
example : (check_c03a27a1bde6_25 false false false false, check_c03a27a1bde6_25 false false false true, check_c03a27a1bde6_25 true false false false) =
    (false, true, true) := by decide

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文
第四十七条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_c03a27a1bde6_47 := reached 20250701
theorem rule_c03a27a1bde6_47 (d : Nat) (h : check_c03a27a1bde6_47 d) (later : Nat) (le : d ≤ later) :
    check_c03a27a1bde6_47 later := reached_later h le
example : ¬ check_c03a27a1bde6_47 20250630 ∧ check_c03a27a1bde6_47 20250701 := by
  unfold check_c03a27a1bde6_47 reached
  decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文
第三十八条　供水单位应当建立咨询、投诉专线和投诉处理机制，及时答复、处理用户反映的供水问题。
供水单位在受理用户咨询与投诉后，应当在两小时内作出答复，并在五个工作日内处理完毕，在处理期限内不能解决的，应当向用户说明原因，提出处理方案，并在承诺的时限内处理完毕。
工作日数余量 · 「五个工作日内」
-/
def check_08883c70dd4b_38 := remaining .workday 5
theorem rule_08883c70dd4b_38 (used : Nat) :
    (∃ r : Int, check_08883c70dd4b_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_08883c70dd4b_38 .workday 4, check_08883c70dd4b_38 .workday 5, check_08883c70dd4b_38 .workday 6, check_08883c70dd4b_38 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文
第四十六条　  供水单位违反本条例第十条第二款、第十二条、第二十四条第一款、第三十二条、第三十三条、第三十四条、第三十七条第一款的，由城市供水行政主管部门或者卫生健康行政主管部门按照各自职责，责令限期改正；逾期不改正的，可以处一万元以上三万元以下罚款；情节严重的，可以处三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_08883c70dd4b_46 := inBand 1000000 3000000
theorem rule_08883c70dd4b_46 (fen : Nat) :
    check_08883c70dd4b_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_08883c70dd4b_46 999999, check_08883c70dd4b_46 1000000, check_08883c70dd4b_46 3000000, check_08883c70dd4b_46 3000001) =
    (false, true, true, false) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文
第四十八条　违反本条例第二十七条第三款规定，未经验收或者验收不合格，擅自将二次供水设施与城市公共供水管网连接使用的，由城市供水行政主管部门责令限期改正；逾期不改正的，可以处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_08883c70dd4b_48 := inBand 3000000 5000000
theorem rule_08883c70dd4b_48 (fen : Nat) :
    check_08883c70dd4b_48 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_08883c70dd4b_48 2999999, check_08883c70dd4b_48 3000000, check_08883c70dd4b_48 5000000, check_08883c70dd4b_48 5000001) =
    (false, true, true, false) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文
第四十九条　二次供水设施管理单位违反本条例第三十条规定的，由城市供水或者卫生健康行政主管部门按照各自职责，责令限期改正，按照下列规定处以罚款；造成损失的，依法赔偿损失；构成犯罪的，依法追究刑事责任：
（一）未定期对二次供水设施清洗消毒的，处一万元以上三万元以下罚款；
（二）清洗消毒三日前未在供水区域内发布公告的，处一千元以上三千元以下罚款；
（三）未将水质检测结果公示的，处五千元以上一万元以下罚款；
（四）水质受到污染没有及时向有关管理部门报告的，处五千元以上一万元以下罚款；
（五）水质受到污染没有采取措施消除污染或者没有经过检验合格即恢复供水的，处一万元以上三万元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_08883c70dd4b_49 := inBand 100000 300000
theorem rule_08883c70dd4b_49 (fen : Nat) :
    check_08883c70dd4b_49 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_08883c70dd4b_49 99999, check_08883c70dd4b_49 100000, check_08883c70dd4b_49 300000, check_08883c70dd4b_49 300001) =
    (false, true, true, false) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文
第五十条　单位和个人违反本条例第二十条第二款、第二十二条第一款、第二十六条规定的，由城市供水行政主管部门责令限期改正，可以处三万元以上五万元以下罚款；造成损失的，依法赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_08883c70dd4b_50 := inBand 3000000 5000000
theorem rule_08883c70dd4b_50 (fen : Nat) :
    check_08883c70dd4b_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_08883c70dd4b_50 2999999, check_08883c70dd4b_50 3000000, check_08883c70dd4b_50 5000000, check_08883c70dd4b_50 5000001) =
    (false, true, true, false) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文
第五十一条　单位和个人违反本条例第四十四条规定的，由城市供水行政主管部门责令限期改正，按照下列规定处以罚款；造成损失的，依法赔偿损失；构成犯罪的，依法追究刑事责任：
（一）擅自在城市公共供水管网或者庭院供水管网系统上取水的，可以处五千元以上一万元以下罚款；
（二）擅自转供城市公共供水或者改变用水性质的，可以处三千元以上一万元以下罚款；
（三）擅自拆装及调整结算水表、毁坏结算水表及附属设施、干扰结算水表及附属设施正常计量、绕过结算水表接管取水的，可以处一千元以上三千元以下罚款;
（四）在与城市公共供水管道相连的管道上直接装泵抽水或者安装影响正常供水的其他设施的，可以处三千元以上一万元以下罚款；情节较重的，处一万元以上三万元以下罚款；
（五）擅自在水表井、阀门井内接装水管或穿插其他管道的，可以处三千元以上一万元以下罚款；情节较重的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_08883c70dd4b_51 := inBand 500000 1000000
theorem rule_08883c70dd4b_51 (fen : Nat) :
    check_08883c70dd4b_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_08883c70dd4b_51 499999, check_08883c70dd4b_51 500000, check_08883c70dd4b_51 1000000, check_08883c70dd4b_51 1000001) =
    (false, true, true, false) := by decide

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文
第五十五条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_08883c70dd4b_55 := reached 20230101
theorem rule_08883c70dd4b_55 (d : Nat) (h : check_08883c70dd4b_55 d) (later : Nat) (le : d ≤ later) :
    check_08883c70dd4b_55 later := reached_later h le
example : ¬ check_08883c70dd4b_55 20221231 ∧ check_08883c70dd4b_55 20230101 := by
  unfold check_08883c70dd4b_55 reached
  decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第十五条　沿街门店经营者不得有下列行为：
（一）超出门窗、外墙进行店外经营、作业、展示商品或者堆放、吊挂、晾晒物品；
（二）占压城市道路、私接道路斜坡或者未经许可增设户外步梯、电梯；
（三）未经许可在沿街建（构）筑物外立面增改门、窗；
（四）将抽油烟口、排污水口、排尘口等排污口直接面向街道排放；
（五）法律、法规规定的其他影响城市市容的行为。
禁止行为 · 「沿街门店经营者不得有下列行为：」
-/
def check_9967c2792ecc_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9967c2792ecc_15 (x1 x2 x3 x4 x5 : Bool) :
    check_9967c2792ecc_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9967c2792ecc_15, and_assoc]
example : (check_9967c2792ecc_15 false false false false false, check_9967c2792ecc_15 false false false false true, check_9967c2792ecc_15 true false false false false) =
    (false, true, true) := by decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第三十七条　违反本条例第十三条规定，擅自在公共场地和道路上晾晒农作物及秸秆的，责令改正；拒不改正的，按占地面积每平方米处以十元以上五十元以下罚款。
违反本条例第十三条规定，擅自占用公共场地设置隔离墩、隔离栏、隔离桩等设施的，责令限期拆除，恢复原状。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_9967c2792ecc_37 := inBand 1000 5000
theorem rule_9967c2792ecc_37 (fen : Nat) :
    check_9967c2792ecc_37 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_9967c2792ecc_37 999, check_9967c2792ecc_37 1000, check_9967c2792ecc_37 5000, check_9967c2792ecc_37 5001) =
    (false, true, true, false) := by decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第三十八条　违反本条例第十四条规定，擅自在公共场地和道路上摆设摊点，或者未按批准的时间、地点和范围从事有关经营活动的，责令停止经营；拒不停止经营的，每次处以二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_9967c2792ecc_38 := inBand 2000 10000
theorem rule_9967c2792ecc_38 (fen : Nat) :
    check_9967c2792ecc_38 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_9967c2792ecc_38 1999, check_9967c2792ecc_38 2000, check_9967c2792ecc_38 10000, check_9967c2792ecc_38 10001) =
    (false, true, true, false) := by decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第三十九条　违反本条例第十五条第一项规定的，责令限期改正；逾期不改正的，可以处以五十元以上二百元以下罚款。
违反本条例第十五条第二至四项规定的，责令限期改正；拒不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_9967c2792ecc_39 := inBand 5000 20000
theorem rule_9967c2792ecc_39 (fen : Nat) :
    check_9967c2792ecc_39 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9967c2792ecc_39 4999, check_9967c2792ecc_39 5000, check_9967c2792ecc_39 20000, check_9967c2792ecc_39 20001) =
    (false, true, true, false) := by decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第四十条　违反本条例第十七条规定，擅自设置大型户外广告的，责令限期拆除，处以五千元以上一万元以下罚款；未按照批准内容设置的，责令改正。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_9967c2792ecc_40 := inBand 500000 1000000
theorem rule_9967c2792ecc_40 (fen : Nat) :
    check_9967c2792ecc_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_9967c2792ecc_40 499999, check_9967c2792ecc_40 500000, check_9967c2792ecc_40 1000000, check_9967c2792ecc_40 1000001) =
    (false, true, true, false) := by decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第四十一条　违反本条例第二十三条第三款规定，使用道路临时非收费停车泊位或者非经营性公共停车区域连续停放机动车超过规定时限的，责令车辆所有人限期驶离；逾期不驶离或者无法联系车辆所有人的，可以将车辆拖移至指定场所停放，处以五十元以上二百元以下罚款。
违反本条例第二十三条第四款规定，擅自设置地桩、地锁、升降杆等障碍物阻挠、妨碍他人正常使用公共停车泊位或者擅自设置、撤除公共停车泊位的，责令改正。对没有违法所得的，处以二百元以上五百元以下罚款；对有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下最高不超过三万元罚款；对有违法所得但不能计算的，处以五千元以上一万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_9967c2792ecc_41 := inBand 5000 20000
theorem rule_9967c2792ecc_41 (fen : Nat) :
    check_9967c2792ecc_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9967c2792ecc_41 4999, check_9967c2792ecc_41 5000, check_9967c2792ecc_41 20000, check_9967c2792ecc_41 20001) =
    (false, true, true, false) := by decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第四十三条　违反本条例第二十九条规定，未及时清除工程作业遗留废弃物的，责令限期清除；逾期未清除的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_9967c2792ecc_43 := inBand 100000 500000
theorem rule_9967c2792ecc_43 (fen : Nat) :
    check_9967c2792ecc_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_9967c2792ecc_43 99999, check_9967c2792ecc_43 100000, check_9967c2792ecc_43 500000, check_9967c2792ecc_43 500001) =
    (false, true, true, false) := by decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第四十四条　违反本条例第三十条规定，向花坛、绿化带、收水井、河道及沿岸丢弃、倾倒废弃物的，责令改正；情节轻微的，处以十元以上五十元以下罚款；情节严重、造成或者可能造成环境污染的，按照相关法律法规进行处罚。
罚款区间 · 「十元以上五十元以下罚款」
-/
def check_9967c2792ecc_44 := inBand 1000 5000
theorem rule_9967c2792ecc_44 (fen : Nat) :
    check_9967c2792ecc_44 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (check_9967c2792ecc_44 999, check_9967c2792ecc_44 1000, check_9967c2792ecc_44 5000, check_9967c2792ecc_44 5001) =
    (false, true, true, false) := by decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第四十五条　违反本条例第三十一条规定，餐厨废弃物产生单位未将餐厨废弃物交给依法设立并取得许可证书的单位收集、运输和处置的，责令改正，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9967c2792ecc_45 := inBand 300000 1000000
theorem rule_9967c2792ecc_45 (fen : Nat) :
    check_9967c2792ecc_45 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9967c2792ecc_45 299999, check_9967c2792ecc_45 300000, check_9967c2792ecc_45 1000000, check_9967c2792ecc_45 1000001) =
    (false, true, true, false) := by decide

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文
第四十六条　违反本条例第三十四条第一款规定，占用、损毁环境卫生设施的，责令恢复原状或者赔偿损失，并处以五百元以上一千元以下罚款。
违反本条例第三十四条第二款规定，擅自拆除、迁移、改建、停用环境卫生设施或者改变环境卫生设施用途的，责令恢复原状或者赔偿损失，处以五千元以上一万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_9967c2792ecc_46 := inBand 50000 100000
theorem rule_9967c2792ecc_46 (fen : Nat) :
    check_9967c2792ecc_46 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_9967c2792ecc_46 49999, check_9967c2792ecc_46 50000, check_9967c2792ecc_46 100000, check_9967c2792ecc_46 100001) =
    (false, true, true, false) := by decide

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文
第十七条　违反本规定第八条，钢铁、建材、有色金属、石油、化工、制药、矿产开采、玻璃钢、橡胶企业和其他工业生产企业，未采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物排放的，由生态环境主管部门责令改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。拒不改正的，责令停产整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_9eefe054f758_17 := inBand 2000000 5000000
theorem rule_9eefe054f758_17 (fen : Nat) :
    check_9eefe054f758_17 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_9eefe054f758_17 1999999, check_9eefe054f758_17 2000000, check_9eefe054f758_17 5000000, check_9eefe054f758_17 5000001) =
    (false, true, true, false) := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文
第十九条　快递经营企业应当向社会公布举报和投诉渠道，接受社会和用户对其服务工作和服务质量的监督和投诉，并在收到用户投诉之日起七日内予以答复。
用户对快递经营企业的投诉处理结果不满意的，或者未在七日内收到快递经营企业答复的，可以采用口头或者书面等形式向邮政管理部门申诉。 
邮政管理部门应当自接到申诉之日起三十日内向提出申诉的用户作出申诉答复。
日数余量 · 「自接到申诉之日起三十日内」
-/
def check_fcc82348d1ae_19 := remaining .day 30
theorem rule_fcc82348d1ae_19 (used : Nat) :
    (∃ r : Int, check_fcc82348d1ae_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_fcc82348d1ae_19 .day 29, check_fcc82348d1ae_19 .day 30, check_fcc82348d1ae_19 .day 31, check_fcc82348d1ae_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文
第二十二条　违反本条例第十一条第三款规定，开办快递末端网点未向邮政管理部门备案的，由邮政管理部门责令改正，可以处一万元以下罚款；情节严重的，处一万元以上五万元以下罚款，并可以责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fcc82348d1ae_22 := inBand 1000000 5000000
theorem rule_fcc82348d1ae_22 (fen : Nat) :
    check_fcc82348d1ae_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fcc82348d1ae_22 999999, check_fcc82348d1ae_22 1000000, check_fcc82348d1ae_22 5000000, check_fcc82348d1ae_22 5000001) =
    (false, true, true, false) := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文
第二十三条　违反本条例第十四条规定，经营快递业务不符合快递服务标准的，由邮政管理部门责令改正，可以处三千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_fcc82348d1ae_23 := inBand 300000 1000000
theorem rule_fcc82348d1ae_23 (fen : Nat) :
    check_fcc82348d1ae_23 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_fcc82348d1ae_23 299999, check_fcc82348d1ae_23 300000, check_fcc82348d1ae_23 1000000, check_fcc82348d1ae_23 1000001) =
    (false, true, true, false) := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文
第二十四条　违反本条例第十五条规定，在露天场地堆放和分拣快件的，由邮政管理部门责令改正，处三千元以上五千元以下罚款；存在抛扔、踩踏等野蛮分拣行为的，由邮政管理部门责令改正，处五千元以上一万元以下罚款；造成快件损毁的，由邮政管理部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def check_fcc82348d1ae_24 := inBand 300000 500000
theorem rule_fcc82348d1ae_24 (fen : Nat) :
    check_fcc82348d1ae_24 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (check_fcc82348d1ae_24 299999, check_fcc82348d1ae_24 300000, check_fcc82348d1ae_24 500000, check_fcc82348d1ae_24 500001) =
    (false, true, true, false) := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文
第二十五条　违反本条例第十八条规定，快递经营企业出售、泄露或者非法提供快递服务过程中知悉的用户信息的，由邮政管理部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；情节严重的，并处五万元以上十万元以下罚款，并可以依法责令停业整顿直至吊销其快递业务经营许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fcc82348d1ae_25 := inBand 1000000 5000000
theorem rule_fcc82348d1ae_25 (fen : Nat) :
    check_fcc82348d1ae_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fcc82348d1ae_25 999999, check_fcc82348d1ae_25 1000000, check_fcc82348d1ae_25 5000000, check_fcc82348d1ae_25 5000001) =
    (false, true, true, false) := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文
第二十六条　违反本条例第十九条第一款的规定，快递经营企业未按规定时限处理投诉的，由邮政管理部门责令限期改正，处三千元以上一万元以下罚款；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_fcc82348d1ae_26 := inBand 300000 1000000
theorem rule_fcc82348d1ae_26 (fen : Nat) :
    check_fcc82348d1ae_26 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_fcc82348d1ae_26 299999, check_fcc82348d1ae_26 300000, check_fcc82348d1ae_26 1000000, check_fcc82348d1ae_26 1000001) =
    (false, true, true, false) := by decide

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文
第二十九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_fcc82348d1ae_29 := reached 20230101
theorem rule_fcc82348d1ae_29 (d : Nat) (h : check_fcc82348d1ae_29 d) (later : Nat) (le : d ≤ later) :
    check_fcc82348d1ae_29 later := reached_later h le
example : ¬ check_fcc82348d1ae_29 20221231 ∧ check_fcc82348d1ae_29 20230101 := by
  unfold check_fcc82348d1ae_29 reached
  decide

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文
第三十六条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_a072fd6734b9_36 := reached 20230901
theorem rule_a072fd6734b9_36 (d : Nat) (h : check_a072fd6734b9_36 d) (later : Nat) (le : d ≤ later) :
    check_a072fd6734b9_36 later := reached_later h le
example : ¬ check_a072fd6734b9_36 20230831 ∧ check_a072fd6734b9_36 20230901 := by
  unfold check_a072fd6734b9_36 reached
  decide

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文
第二十四条　在建设工程施工或者生产活动中发现文物的，建设单位、生产单位或者个人应当立即停止施工或者生产活动，保护现场，并向所在地人民政府文物行政主管部门报告，文物行政主管部门接到报告后，应当在十二小时内赶赴现场，并在七日内提出处理意见。
依照前款规定发现的文物属于国家所有，任何单位或者个人不得哄抢、隐匿、损毁。文物行政主管部门或者公安机关接到哄抢、隐匿、损毁文物报告的，应当立即赶赴现场进行处理。
日数余量 · 「七日内」
-/
def check_ccd1e62d2979_24 := remaining .day 7
theorem rule_ccd1e62d2979_24 (used : Nat) :
    (∃ r : Int, check_ccd1e62d2979_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_ccd1e62d2979_24 .day 6, check_ccd1e62d2979_24 .day 7, check_ccd1e62d2979_24 .day 8, check_ccd1e62d2979_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文
第三十六条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_ccd1e62d2979_36 := reached 20220101
theorem rule_ccd1e62d2979_36 (d : Nat) (h : check_ccd1e62d2979_36 d) (later : Nat) (le : d ≤ later) :
    check_ccd1e62d2979_36 later := reached_later h le
example : ¬ check_ccd1e62d2979_36 20211231 ∧ check_ccd1e62d2979_36 20220101 := by
  unfold check_ccd1e62d2979_36 reached
  decide

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文
第三十五条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_a9f786702985_35 := reached 20250701
theorem rule_a9f786702985_35 (d : Nat) (h : check_a9f786702985_35 d) (later : Nat) (le : d ≤ later) :
    check_a9f786702985_35 later := reached_later h le
example : ¬ check_a9f786702985_35 20250630 ∧ check_a9f786702985_35 20250701 := by
  unfold check_a9f786702985_35 reached
  decide

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文
第三十五条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_2373aea15ba2_35 := reached 20240501
theorem rule_2373aea15ba2_35 (d : Nat) (h : check_2373aea15ba2_35 d) (later : Nat) (le : d ≤ later) :
    check_2373aea15ba2_35 later := reached_later h le
example : ¬ check_2373aea15ba2_35 20240430 ∧ check_2373aea15ba2_35 20240501 := by
  unfold check_2373aea15ba2_35 reached
  decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第十五条　物业管理区域内，已交付的专有部分面积超过建筑物总面积百分之五十时，建设单位应当在三十日内向街道办事处（乡镇人民政府）报送下列筹备首次业主大会会议所需的文件资料：
（一）物业管理区域划分资料；
（二）房屋以及建筑物面积清册；
（三）业主名册；
（四）建筑规划总平面图；
（五）共用设施设备交付使用资料；
（六）物业服务用房配置资料；
（七）其他有关的文件资料。
建设单位未在规定期限内报送资料的，街道办事处（乡镇人民政府）可以向不动产登记机构查询筹备首次业主大会所需相关文件资料，不动产登记机构应当及时提供。
日数余量 · 「三十日内」
-/
def check_56d1cfab6dd6_15 := remaining .day 30
theorem rule_56d1cfab6dd6_15 (used : Nat) :
    (∃ r : Int, check_56d1cfab6dd6_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_56d1cfab6dd6_15 .day 29, check_56d1cfab6dd6_15 .day 30, check_56d1cfab6dd6_15 .day 31, check_56d1cfab6dd6_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第十六条　符合业主大会成立条件的，经三十名以上的业主或者占业主总人数百分之五以上的业主提出，可以向物业所在地街道办事处（乡镇人民政府）书面申请筹备业主大会。
街道办事处（乡镇人民政府）应当自接到申请之日起六十日内，组织成立首次业主大会会议筹备组。
日数余量 · 「自接到申请之日起六十日内」
-/
def check_56d1cfab6dd6_16 := remaining .day 60
theorem rule_56d1cfab6dd6_16 (used : Nat) :
    (∃ r : Int, check_56d1cfab6dd6_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_56d1cfab6dd6_16 .day 59, check_56d1cfab6dd6_16 .day 60, check_56d1cfab6dd6_16 .day 61, check_56d1cfab6dd6_16 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第十七条　筹备组由业主代表和建设单位、街道办事处（乡镇人民政府）、社区党组织、辖区公安派出所、居（村）民委员会等单位代表组成。建设单位未派代表参加筹备组的，不影响筹备组的成立。
筹备组成员人数应为单数，其中业主代表人数应当占筹备组总人数半数以上。筹备组组长由街道办事处（乡镇人民政府）代表担任。筹备组中的业主代表由街道办事处（乡镇人民政府）在民主推荐的基础上确定。
筹备组应当自成立之日起七日内将成员名单以及相关信息以书面形式在物业管理区域内显著位置公示，公示期不得少于七日，同时可以通过移动通信等电子信息方式告知全体业主。业主对筹备组成员有异议的，由街道办事处（乡镇人民政府）协调解决。
日数余量 · 「自成立之日起七日内」
-/
def check_56d1cfab6dd6_17 := remaining .day 7
theorem rule_56d1cfab6dd6_17 (used : Nat) :
    (∃ r : Int, check_56d1cfab6dd6_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_56d1cfab6dd6_17 .day 6, check_56d1cfab6dd6_17 .day 7, check_56d1cfab6dd6_17 .day 8, check_56d1cfab6dd6_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第十八条　筹备组应当自组成之日起三个月内完成筹备工作，组织召开首次业主大会会议。
业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则并选举产生业主委员会之日起成立。业主委员会选举产生后，筹备组应当在五日内向业主委员会移交筹备期间的全部资料，资料移交后筹备组自动解散。
划定为一个物业管理区域的分期开发建设项目，先期开发部分符合业主大会成立条件的，可以成立业主大会，选举产生业主委员会。首次业主大会会议应当根据分期开发的物业面积和进度等因素，在业主大会议事规则中明确增补业主委员会委员的办法。
日数余量 · 「五日内」
-/
def check_56d1cfab6dd6_18 := remaining .day 5
theorem rule_56d1cfab6dd6_18 (used : Nat) :
    (∃ r : Int, check_56d1cfab6dd6_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_56d1cfab6dd6_18 .day 4, check_56d1cfab6dd6_18 .day 5, check_56d1cfab6dd6_18 .day 6, check_56d1cfab6dd6_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第二十五条　业主委员会应当自选举产生之日起三十日内，持以下材料报物业所在地街道办事处（乡镇人民政府）备案：
（一）筹备组组长签字的业主大会成立和业主委员会选举情况的报告；
（二）成立业主委员会备案表；
（三）物业基本情况；
（四）业主委员会委员名单及基本情况；
（五）管理规约和业主大会议事规则；
（六）业主大会决议；
（七）法律、法规规定的其他材料。
街道办事处（乡镇人民政府）对材料齐全的，应当在五个工作日内予以备案。街道办事处（乡镇人民政府）应当在备案后七日内将备案材料抄送县（市、区）住房和城乡建设主管部门，同时将有关情况书面告知物业所在地公安派出所、居（村）民委员会。
业主委员会备案的有关事项发生变更的，应当及时办理备案变更手续。
日数余量 · 「自选举产生之日起三十日内」
-/
def check_56d1cfab6dd6_25 := remaining .day 30
theorem rule_56d1cfab6dd6_25 (used : Nat) :
    (∃ r : Int, check_56d1cfab6dd6_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_56d1cfab6dd6_25 .day 29, check_56d1cfab6dd6_25 .day 30, check_56d1cfab6dd6_25 .day 31, check_56d1cfab6dd6_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第二十八条　业主委员会委员资格终止的，应当自终止之日起三日内将其保管的档案资料、印章以及其他属于全体业主所有的财物移交业主委员会。
拒不移交的，业主委员会可以请求物业所在地街道办事处（乡镇人民政府）督促其移交，公安机关依法予以协助。
日数余量 · 「自终止之日起三日内」
-/
def check_56d1cfab6dd6_28 := remaining .day 3
theorem rule_56d1cfab6dd6_28 (used : Nat) :
    (∃ r : Int, check_56d1cfab6dd6_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_56d1cfab6dd6_28 .day 2, check_56d1cfab6dd6_28 .day 3, check_56d1cfab6dd6_28 .day 4, check_56d1cfab6dd6_28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第三十一条　建设单位选聘物业服务人提供前期物业服务，应当签订书面前期物业服务合同。前期物业服务合同约定服务期限一般不超过二年。
前期物业服务合同约定的服务期限届满前，业主委员会或者业主与新物业服务人签订的物业服务合同生效的，前期物业服务合同终止。
物业服务企业应当自前期物业服务合同签订之日起十五日内，将前期物业服务合同报县（市、区）住房和城乡建设主管部门备案。
日数余量 · 「自前期物业服务合同签订之日起十五日内」
-/
def check_56d1cfab6dd6_31 := remaining .day 15
theorem rule_56d1cfab6dd6_31 (used : Nat) :
    (∃ r : Int, check_56d1cfab6dd6_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_56d1cfab6dd6_31 .day 14, check_56d1cfab6dd6_31 .day 15, check_56d1cfab6dd6_31 .day 16, check_56d1cfab6dd6_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第四十四条　物业服务合同终止，原物业服务人应当按照物业服务合同约定期限退出物业管理区域，物业服务合同未约定退出期限的，应当自物业服务合同终止之日起十五日内退出物业管理区域。
物业服务合同终止前，物业服务人不得停止提供服务。物业服务合同终止时，业主尚未结清物业费的，物业服务人有权依法请求支付，但不得以业主欠交物业费或者对业主共同决定有异议为由拒不退出物业管理区域。
日数余量 · 「自物业服务合同终止之日起十五日内」
-/
def check_56d1cfab6dd6_44 := remaining .day 15
theorem rule_56d1cfab6dd6_44 (used : Nat) :
    (∃ r : Int, check_56d1cfab6dd6_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_56d1cfab6dd6_44 .day 14, check_56d1cfab6dd6_44 .day 15, check_56d1cfab6dd6_44 .day 16, check_56d1cfab6dd6_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第五十八条　建设单位违反本条例规定，有下列情形之一的，由住房和城乡建设主管部门或者城市管理综合行政执法部门根据职责分工进行处罚：
（一）违反本条例第十五条第一款规定，不按时报送筹备首次业主大会会议所需文件资料的，责令限期改正；逾期不改正的，处二万元以上五万元以下罚款；
（二）违反本条例第三十二条第一款规定，未通过招投标方式选聘物业服务企业或者未经批准擅自采用协议方式选聘物业服务企业的，责令限期改正，给予警告，可以并处十万元以下罚款；
（三）违反本条例第三十七条规定，未向物业服务人移交资料的，责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；
（四）违反本条例第五十条规定，未按照规定配置物业服务用房的，责令限期改正，给予警告，没收违法所得，并处十万元以上三十万元以下罚款。
任一情形 · 「建设单位违反本条例规定，有下列情形之一的，由住房和城乡建设主管部门或者城市管理综合行政执法部门根据职责分工进行处罚：」
-/
def check_56d1cfab6dd6_58 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_56d1cfab6dd6_58 (x1 x2 x3 x4 : Bool) :
    check_56d1cfab6dd6_58 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_56d1cfab6dd6_58, and_assoc]
example : (check_56d1cfab6dd6_58 false false false false, check_56d1cfab6dd6_58 false false false true, check_56d1cfab6dd6_58 true false false false) =
    (false, true, true) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第五十九条　物业服务企业有下列情形之一的，由住房和城乡建设主管部门或者城市管理综合行政执法部门根据职责分工责令限期改正；逾期不改正的，按照下列规定进行处罚：
（一）违反本条例第三十一条第三款、第四十条第二款规定，未将物业服务合同报送备案的，处一万元以上三万元以下罚款；
（二）违反本条例第三十八条第二款规定，采取停止供电、供水、供热、供气等方式催交物业费的，处三千元以上五千元以下罚款；采取限制业主交纳水费的方式催交物业费的，处一千元以上三千元以下罚款；
（三）违反本条例第四十五条第一款规定，拒不移交资料和财物的，处二万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_56d1cfab6dd6_59 := inBand 1000000 3000000
theorem rule_56d1cfab6dd6_59 (fen : Nat) :
    check_56d1cfab6dd6_59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_56d1cfab6dd6_59 999999, check_56d1cfab6dd6_59 1000000, check_56d1cfab6dd6_59 3000000, check_56d1cfab6dd6_59 3000001) =
    (false, true, true, false) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第六十条　业主、物业使用人有下列情形之一的，由住房和城乡建设主管部门或者城市管理综合行政执法部门根据职责分工进行处罚：
（一）违反本条例第五十二条第一款第一项规定的，责令改正，处五万元以上十万元以下罚款；
（二）违反本条例第五十二条第一款第二项至第四项规定的，责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
任一情形 · 「业主、物业使用人有下列情形之一的，由住房和城乡建设主管部门或者城市管理综合行政执法部门根据职责分工进行处罚：」
-/
def check_56d1cfab6dd6_60 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_56d1cfab6dd6_60 (x1 x2 : Bool) :
    check_56d1cfab6dd6_60 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_56d1cfab6dd6_60]
example : (check_56d1cfab6dd6_60 false false, check_56d1cfab6dd6_60 false true, check_56d1cfab6dd6_60 true false) =
    (false, true, true) := by decide

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文
第六十一条　物业服务第三方评估机构违反本条例规定，出具的评估报告含有虚假内容、误导性陈述或者出现重大遗漏的，由住房和城乡建设主管部门或者城市管理综合行政执法部门根据职责分工责令限期改正，没收违法所得，并处三万元以上五万元以下罚款；造成当事人损失的，依法承担赔偿责任。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_56d1cfab6dd6_61 := inBand 3000000 5000000
theorem rule_56d1cfab6dd6_61 (fen : Nat) :
    check_56d1cfab6dd6_61 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_56d1cfab6dd6_61 2999999, check_56d1cfab6dd6_61 3000000, check_56d1cfab6dd6_61 5000000, check_56d1cfab6dd6_61 5000001) =
    (false, true, true, false) := by decide

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文
第二十三条　本规定自2025年7月1日起施行。
施行日 · 「本规定自2025年7月1日起施行。」
-/
def check_30e576357e9a_23 := reached 20250701
theorem rule_30e576357e9a_23 (d : Nat) (h : check_30e576357e9a_23 d) (later : Nat) (le : d ≤ later) :
    check_30e576357e9a_23 later := reached_later h le
example : ¬ check_30e576357e9a_23 20250630 ∧ check_30e576357e9a_23 20250701 := by
  unfold check_30e576357e9a_23 reached
  decide

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文
第三十条　违反本条例第二十三条、第二十四条规定，拒不接受生态环境教育培训或者接受教育培训学时未达到规定要求的，由生态环境主管部门或者其他行政管理部门责令限期改正；拒不改正的，处以一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_64c2593cbcf4_30 := inBand 100000 200000
theorem rule_64c2593cbcf4_30 (fen : Nat) :
    check_64c2593cbcf4_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_64c2593cbcf4_30 99999, check_64c2593cbcf4_30 100000, check_64c2593cbcf4_30 200000, check_64c2593cbcf4_30 200001) =
    (false, true, true, false) := by decide

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文
第三十二条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_64c2593cbcf4_32 := reached 20200101
theorem rule_64c2593cbcf4_32 (d : Nat) (h : check_64c2593cbcf4_32 d) (later : Nat) (le : d ≤ later) :
    check_64c2593cbcf4_32 later := reached_later h le
example : ¬ check_64c2593cbcf4_32 20191231 ∧ check_64c2593cbcf4_32 20200101 := by
  unfold check_64c2593cbcf4_32 reached
  decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第十六条　电梯安装、改造、重大修理竣工并经监督检验合格后，电梯施工单位将钥匙、相关技术资料和文件等移交给电梯所有权人或者使用单位，即为交付使用。电梯施工单位应当在交付使用前采取措施防止电梯被他人使用。
改造非本单位制造的电梯的，应当在改造完成之日起三十日内将电梯铭牌更换为本单位相应的产品铭牌，并承担电梯制造单位责任。
电梯的一般修理，修理单位应当自行检测合格并出具修理证明书后方可交付使用。
电梯修理单位应当明确修理项目更换后的电梯部件、安全附件以及安全保护装置的质量保证期限，在质量保证期限内出现质量问题的，应当予以免费修理或者更换相关零部件。
日数余量 · 「三十日内」
-/
def check_3c3275fb22f5_16 := remaining .day 30
theorem rule_3c3275fb22f5_16 (used : Nat) :
    (∃ r : Int, check_3c3275fb22f5_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c3275fb22f5_16 .day 29, check_3c3275fb22f5_16 .day 30, check_3c3275fb22f5_16 .day 31, check_3c3275fb22f5_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第二十二条　电梯使用单位应当在电梯投入使用前或者投入使用之日起三十日内，向电梯所在地负责电梯登记的部门办理电梯使用登记，取得使用登记证书。
电梯进行改造、修理，按照规定需要变更使用登记的，应当办理变更登记，方可继续使用。
电梯使用单位发生变更的，应当自变更之日起三十日内向原登记部门办理变更登记。
日数余量 · 「自变更之日起三十日内」
-/
def check_3c3275fb22f5_22 := remaining .day 30
theorem rule_3c3275fb22f5_22 (used : Nat) :
    (∃ r : Int, check_3c3275fb22f5_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c3275fb22f5_22 .day 29, check_3c3275fb22f5_22 .day 30, check_3c3275fb22f5_22 .day 31, check_3c3275fb22f5_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第二十四条　电梯使用单位停用电梯的，应当在电梯出入口设置停用标志，并对停用电梯采取安全措施避免使用。
电梯拟停用一年以上的，电梯使用单位应当自停用之日起三十日内依法向电梯所在地市场监督管理部门办理停用手续。电梯重新启用前，电梯使用单位应当自行检查，超过定期检验、检测有效期的，应当按照定期检验、检测的有关要求进行检验、检测，并到电梯所在地的市场监督管理部门办理启用手续。
日数余量 · 「自停用之日起三十日内」
-/
def check_3c3275fb22f5_24 := remaining .day 30
theorem rule_3c3275fb22f5_24 (used : Nat) :
    (∃ r : Int, check_3c3275fb22f5_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c3275fb22f5_24 .day 29, check_3c3275fb22f5_24 .day 30, check_3c3275fb22f5_24 .day 31, check_3c3275fb22f5_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第三十二条　电梯有下列情形之一的，电梯使用单位可以委托电梯检验、检测机构或者电梯制造单位进行安全评估，并根据评估结论确定电梯是否继续使用或者对电梯进行更新、改造、修理：
（一）使用期限超过十五年的；
（二）因电梯故障导致人员伤亡的；
（三）故障频率较高、影响正常使用的；
（四）受水浸、火灾、雷击、地震等灾害影响的；
（五）主要部件达到设计使用年限或者次数的；
（六）其他需要进行安全评估的情形。
任一情形 · 「电梯有下列情形之一的，电梯使用单位可以委托电梯检验、检测机构或者电梯制造单位进行安全评估，并根据评估结论确定电梯是否继续使用或者对电梯进行更新、改造、修理：」
-/
def check_3c3275fb22f5_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3c3275fb22f5_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3c3275fb22f5_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3c3275fb22f5_32, and_assoc]
example : (check_3c3275fb22f5_32 false false false false false false, check_3c3275fb22f5_32 false false false false false true, check_3c3275fb22f5_32 true false false false false false) =
    (false, true, true) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第三十三条　电梯安全评估机构应当自现场评估结束之日起五日内按照安全评估规则作出客观、公正、明确的评估结论，对评估结论的真实性、准确性负责。
电梯安全评估机构自评估结论作出之日起五日内，向电梯所在地市场监督管理部门提交评估信息。
住宅小区电梯经安全评估后，电梯使用单位应当将评估结论张贴在电梯轿厢内或者出入口处的显著位置。
日数余量 · 「自现场评估结束之日起五日内」
-/
def check_3c3275fb22f5_33 := remaining .day 5
theorem rule_3c3275fb22f5_33 (used : Nat) :
    (∃ r : Int, check_3c3275fb22f5_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_3c3275fb22f5_33 .day 4, check_3c3275fb22f5_33 .day 5, check_3c3275fb22f5_33 .day 6, check_3c3275fb22f5_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第三十八条　电梯生产单位违反本条例规定，有下列情形之一的，由市场监督管理部门责令限期改正；逾期未改正的，处以三万元以上十万元以下罚款：
（一）违反本条例第十三条第二款规定，未明确电梯主要部件设计使用年限或者次数的；
（二）违反本条例第十六条第二款规定，电梯改造完成后未在规定时间内更换产品铭牌的；
（三）违反本条例第十八条第一款规定，在电梯控制系统中设置技术障碍的。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_3c3275fb22f5_38 := inBand 3000000 10000000
theorem rule_3c3275fb22f5_38 (fen : Nat) :
    check_3c3275fb22f5_38 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_3c3275fb22f5_38 2999999, check_3c3275fb22f5_38 3000000, check_3c3275fb22f5_38 10000000, check_3c3275fb22f5_38 10000001) =
    (false, true, true, false) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第三十九条　违反本条例第十四条第一款规定，受托单位转包、分包或者以授权、委托、挂靠等方式变相转包、分包电梯安装、改造、修理业务的，由市场监督管理部门责令改正，处以三万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_3c3275fb22f5_39 := inBand 3000000 5000000
theorem rule_3c3275fb22f5_39 (fen : Nat) :
    check_3c3275fb22f5_39 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_3c3275fb22f5_39 2999999, check_3c3275fb22f5_39 3000000, check_3c3275fb22f5_39 5000000, check_3c3275fb22f5_39 5000001) =
    (false, true, true, false) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第四十二条　电梯使用单位违反本条例规定，有下列情形之一的，由市场监督管理部门依照下列规定给予处罚：
（一）违反本条例第二十三条第四项规定，未保持电梯紧急报警装置有效运行的，责令改正，处以一万元以上三万元以下罚款；未即时响应乘客被困报警，或者接到乘客被困报警后未在规定时间内通知维护保养单位实施救援的，处以一万元以上三万元以下罚款；
（二）违反本条例第二十三条第五项规定，委托未取得相应资质的单位进行电梯维护保养，或者未对维护保养作业进行现场监督和确认的，责令改正，处以一万元以上三万元以下罚款；
（三）违反本条例第二十四条第一款规定，未对停用电梯采取安全措施避免使用的，责令改正，处以二万元以上五万元以下罚款。
任一情形 · 「电梯使用单位违反本条例规定，有下列情形之一的，由市场监督管理部门依照下列规定给予处罚：」
-/
def check_3c3275fb22f5_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3c3275fb22f5_42 (x1 x2 x3 : Bool) :
    check_3c3275fb22f5_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3c3275fb22f5_42, and_assoc]
example : (check_3c3275fb22f5_42 false false false, check_3c3275fb22f5_42 false false true, check_3c3275fb22f5_42 true false false) =
    (false, true, true) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第四十三条　电梯维护保养单位违反本条例规定，有下列情形之一的，由市场监督管理部门依照下列规定给予处罚：
（一）违反本条例第二十六条第二款第二项规定，未建立二十四小时维护保养值班制度或者未设立值班电话并保持畅通的，责令改正，处以一万元以上三万元以下罚款；
（二）违反本条例第二十六条第二款第十项规定，在电梯控制系统中设置技术障碍的，责令限期改正；逾期未改正的，处以三万元以上十万元以下罚款；
（三）违反本条例第二十七条规定，未及时向市场监督管理部门报告的，责令改正，处以一万元以上三万元以下罚款。
任一情形 · 「电梯维护保养单位违反本条例规定，有下列情形之一的，由市场监督管理部门依照下列规定给予处罚：」
-/
def check_3c3275fb22f5_43 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3c3275fb22f5_43 (x1 x2 x3 : Bool) :
    check_3c3275fb22f5_43 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3c3275fb22f5_43, and_assoc]
example : (check_3c3275fb22f5_43 false false false, check_3c3275fb22f5_43 false false true, check_3c3275fb22f5_43 true false false) =
    (false, true, true) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第四十四条　违反本条例第十八条、第二十条、第二十六条规定，将国家明令淘汰、已经报废、不符合安全技术规范和相关标准的电梯部件用于电梯生产、维护保养，或者销售国家明令淘汰、已经报废、不符合安全技术规范和相关标准的电梯部件的，由市场监督管理部门责令停止违法行为，没收违法使用、销售的电梯部件，并处以三万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_3c3275fb22f5_44 := inBand 3000000 10000000
theorem rule_3c3275fb22f5_44 (fen : Nat) :
    check_3c3275fb22f5_44 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_3c3275fb22f5_44 2999999, check_3c3275fb22f5_44 3000000, check_3c3275fb22f5_44 10000000, check_3c3275fb22f5_44 10000001) =
    (false, true, true, false) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第四十六条　违反本条例第三十七条第二款规定，电梯生产、使用、维护保养单位及电梯检验、检测机构未按照智慧监管规定的时限要求真实准确填报上传相关信息的，由市场监督管理部门责令限期改正，给予警告或者通报批评；逾期不改正的，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_3c3275fb22f5_46 := inBand 300000 1000000
theorem rule_3c3275fb22f5_46 (fen : Nat) :
    check_3c3275fb22f5_46 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_3c3275fb22f5_46 299999, check_3c3275fb22f5_46 300000, check_3c3275fb22f5_46 1000000, check_3c3275fb22f5_46 1000001) =
    (false, true, true, false) := by decide

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文
第五十二条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_3c3275fb22f5_52 := reached 20240901
theorem rule_3c3275fb22f5_52 (d : Nat) (h : check_3c3275fb22f5_52 d) (later : Nat) (le : d ≤ later) :
    check_3c3275fb22f5_52 later := reached_later h le
example : ¬ check_3c3275fb22f5_52 20240831 ∧ check_3c3275fb22f5_52 20240901 := by
  unfold check_3c3275fb22f5_52 reached
  decide

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文
第四十六条　违反本条例第十二条第三款规定，纳入取水许可管理的用水单位未按规定取得用水计划擅自取用水的，由水行政主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
违反本条例第十二条第三款规定，公共供水单位未对公共供水范围内达到国家规定取水量的用水单位核定用水计划即供水的，由水行政主管部门视情节在下一年度核减其年度用水计划，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_3c866d3e024b_46 := inBand 500000 2000000
theorem rule_3c866d3e024b_46 (fen : Nat) :
    check_3c866d3e024b_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3c866d3e024b_46 499999, check_3c866d3e024b_46 500000, check_3c866d3e024b_46 2000000, check_3c866d3e024b_46 2000001) =
    (false, true, true, false) := by decide

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文
第四十八条　违反本条例第三十二条第一款规定，以水为主要原料的生产企业未采用节水型生产工艺、技术和设备，原料水的利用率低于国家和省规定标准的，或者生产后的尾水未经回收利用直接排放的，由水行政主管部门责令限期改正；情节严重的，核减其下一年度用水计划，处三十万元以上五十万元以下罚款。
罚款区间 · 「三十万元以上五十万元以下罚款」
-/
def check_3c866d3e024b_48 := inBand 30000000 50000000
theorem rule_3c866d3e024b_48 (fen : Nat) :
    check_3c866d3e024b_48 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (check_3c866d3e024b_48 29999999, check_3c866d3e024b_48 30000000, check_3c866d3e024b_48 50000000, check_3c866d3e024b_48 50000001) =
    (false, true, true, false) := by decide

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文
第四十九条　违反本条例第三十三条第一款规定，城镇公共供水单位和自建供水设施的单位未及时维修供水、输水、用水设施，出现重大漏水事故浪费水资源，情节严重的，由公共供水主管部门会同水行政主管部门责令限期改正，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_3c866d3e024b_49 := inBand 10000000 30000000
theorem rule_3c866d3e024b_49 (fen : Nat) :
    check_3c866d3e024b_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_3c866d3e024b_49 9999999, check_3c866d3e024b_49 10000000, check_3c866d3e024b_49 30000000, check_3c866d3e024b_49 30000001) =
    (false, true, true, false) := by decide

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文
第二十九条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_21ca395ce06e_29 := reached 20230901
theorem rule_21ca395ce06e_29 (d : Nat) (h : check_21ca395ce06e_29 d) (later : Nat) (le : d ≤ later) :
    check_21ca395ce06e_29 later := reached_later h le
example : ¬ check_21ca395ce06e_29 20230831 ∧ check_21ca395ce06e_29 20230901 := by
  unfold check_21ca395ce06e_29 reached
  decide

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文
第三十五条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_d15d64d8fec7_35 := reached 20190301
theorem rule_d15d64d8fec7_35 (d : Nat) (h : check_d15d64d8fec7_35 d) (later : Nat) (le : d ≤ later) :
    check_d15d64d8fec7_35 later := reached_later h le
example : ¬ check_d15d64d8fec7_35 20190228 ∧ check_d15d64d8fec7_35 20190301 := by
  unfold check_d15d64d8fec7_35 reached
  decide

end LocalLaw.Supplement
