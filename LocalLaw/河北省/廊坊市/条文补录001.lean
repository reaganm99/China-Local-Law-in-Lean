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

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文
第七十条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_e6dcb20bf463_70 := reached 20231201
theorem rule_e6dcb20bf463_70 (d : Nat) (h : check_e6dcb20bf463_70 d) (later : Nat) (le : d ≤ later) :
    check_e6dcb20bf463_70 later := reached_later h le
example : ¬ check_e6dcb20bf463_70 20231130 ∧ check_e6dcb20bf463_70 20231201 := by
  unfold check_e6dcb20bf463_70 reached
  decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第八条　本市养犬实行狂犬病强制免疫制度。养犬人应当在犬只出生满三个月后十五日内或者免疫间隔期满前，携带犬只到狂犬病免疫点进行狂犬病疫苗接种，为犬只植入电子身份标识，取得犬只狂犬病免疫证明，免疫一年一次。
农业农村部门应当按照科学布局、方便接种的原则合理设置犬只狂犬病免疫点，并向社会公布。
外地犬只进入本市的，携犬人应当持动物检疫合格证；没有动物检疫合格证的，应当到停留地县级农业农村部门动物检疫机构申报检疫。
日数余量 · 「十五日内」
-/
def check_c37eababe586_8 := remaining .day 15
theorem rule_c37eababe586_8 (used : Nat) :
    (∃ r : Int, check_c37eababe586_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c37eababe586_8 .day 14, check_c37eababe586_8 .day 15, check_c37eababe586_8 .day 16, check_c37eababe586_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第九条　重点管理区内，实行养犬登记制度。养犬人应当自取得犬只狂犬病免疫证明之日起十五日内，到公安机关确定的场所办理养犬登记，领取养犬登记证和犬牌。未经登记，养犬人不得在重点管理区内饲养犬龄超过四个月的犬只。
公安机关应当向社会公布养犬登记办理场所。
重点管理区以外的犬只在重点管理区逗留时间超过一个月的，携犬人应当按照本条例规定办理养犬登记手续。
日数余量 · 「自取得犬只狂犬病免疫证明之日起十五日内」
-/
def check_c37eababe586_9 := remaining .day 15
theorem rule_c37eababe586_9 (used : Nat) :
    (∃ r : Int, check_c37eababe586_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c37eababe586_9 .day 14, check_c37eababe586_9 .day 15, check_c37eababe586_9 .day 16, check_c37eababe586_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第十二条　单位因护卫或者其他合理用途需要饲养犬只的，应当具备下列条件：
（一）有犬笼、犬舍或者围墙等圈养设施以及养犬标识；
（二）有看管犬只的专门人员；
（三）有健全的养犬安全管理制度；
（四）在住宅楼、商住楼、办公楼以外；
（五）法律、法规规定的其他条件。
全部条件 · 「单位因护卫或者其他合理用途需要饲养犬只的，应当具备下列条件：」
-/
def check_c37eababe586_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_c37eababe586_12 (x1 x2 x3 x4 x5 : Bool) :
    check_c37eababe586_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_c37eababe586_12, and_assoc]
example : (check_c37eababe586_12 true true true true true, check_c37eababe586_12 true true true true false, check_c37eababe586_12 false true true true true) =
    (true, false, false) := by decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第十六条　养犬人的居住地或者住所地变更的，应当自变更之日起十五日内持养犬登记证到公安机关办理变更登记。
犬只死亡、遗失、转让他人或者送交收留场所的，养犬人应当在三十日内办理注销登记。犬只受让人应当依照本条例规定申请养犬登记，取得养犬登记证。
犬只被没收的，公安机关应当及时注销养犬登记。
养犬登记证、犬牌、犬只电子身份标识遗失或者损毁的，养犬人应当在十五日内申请补发、补植。
日数余量 · 「自变更之日起十五日内」
-/
def check_c37eababe586_16 := remaining .day 15
theorem rule_c37eababe586_16 (used : Nat) :
    (∃ r : Int, check_c37eababe586_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c37eababe586_16 .day 14, check_c37eababe586_16 .day 15, check_c37eababe586_16 .day 16, check_c37eababe586_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第二十七条　公安机关应当及时通知养犬人认领走失的犬只，养犬人应当自收到通知之日起五日内凭养犬登记证到犬只留检所认领。
无主犬只、逾期不认领的走失犬只、养犬人送交的犬只和因养犬人违反本条例规定被没收的犬只，经检疫合格的，可以由符合本条例规定条件的个人或者单位在七日内领养。无人领养的，由犬只留检所按照有关规定处理。
日数余量 · 「自收到通知之日起五日内」
-/
def check_c37eababe586_27 := remaining .day 5
theorem rule_c37eababe586_27 (used : Nat) :
    (∃ r : Int, check_c37eababe586_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_c37eababe586_27 .day 4, check_c37eababe586_27 .day 5, check_c37eababe586_27 .day 6, check_c37eababe586_27 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第三十条　养犬人违反本条例规定，有下列情形之一的，由公安机关责令改正，按个人每只处五十元以上二百元以下罚款，单位每只处二百元以上五百元以下罚款，并可以扣押犬只；拒不改正的，可以没收犬只：
（一）未按规定办理养犬登记的；
（二）超出数量饲养犬只的；
（三）逾期未办理年检、变更、注销、补办手续的；
（四）在禁止养犬区域养犬的；
（五）违反本条例第二十条第一款第一项、第三项、第四项规定携带犬只外出的；
（六）经劝阻无效仍然携带犬只进入经营者、管理者决定禁止进入的场所的；
（七）养犬人携带犬只违反规定时间进入政府具体划定并公布的犬只禁入区域的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_c37eababe586_30 := inBand 5000 20000
theorem rule_c37eababe586_30 (fen : Nat) :
    check_c37eababe586_30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_c37eababe586_30 4999, check_c37eababe586_30 5000, check_c37eababe586_30 20000, check_c37eababe586_30 20001) =
    (false, true, true, false) := by decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第三十一条　养犬人违反本条例规定，有下列情形之一的，由公安机关责令限期改正，并处五百元以上五千元以下罚款；拒不改正的，没收犬只：
（一）重点管理区内，个人饲养大型犬、烈性犬的；
（二）放任单位饲养的护卫犬离开护卫场所或者因免疫、登记、诊疗等原因确需离开护卫场所未装入犬袋犬笼的；
（三）虐待、遗弃犬只的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_c37eababe586_31 := inBand 50000 500000
theorem rule_c37eababe586_31 (fen : Nat) :
    check_c37eababe586_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c37eababe586_31 49999, check_c37eababe586_31 50000, check_c37eababe586_31 500000, check_c37eababe586_31 500001) =
    (false, true, true, false) := by decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文
第三十四条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_c37eababe586_34 := reached 20210801
theorem rule_c37eababe586_34 (d : Nat) (h : check_c37eababe586_34 d) (later : Nat) (le : d ≤ later) :
    check_c37eababe586_34 later := reached_later h le
example : ¬ check_c37eababe586_34 20210731 ∧ check_c37eababe586_34 20210801 := by
  unfold check_c37eababe586_34 reached
  decide

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文
第八条　设立养老机构应当在登记管理机关依法办理相应的登记。养老机构登记后即可开展服务活动，并向县级以上人民政府民政部门备案。
登记管理机关办理养老服务机构登记时应当主动告知养老服务机构备案要求，并于五个工作日内将养老机构登记基本信息告知同级民政部门。
工作日数余量 · 「五个工作日内」
-/
def check_33cafc872240_8 := remaining .workday 5
theorem rule_33cafc872240_8 (used : Nat) :
    (∃ r : Int, check_33cafc872240_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_33cafc872240_8 .workday 4, check_33cafc872240_8 .workday 5, check_33cafc872240_8 .workday 6, check_33cafc872240_8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文
第四十二条　养老机构有下列行为之一的，由民政部门责令限期改正，给予警告；情节严重的，处以一万元以上三万元以下的罚款：
（一）未建立入院评估制度或者未按照规定开展评估活动的；
（二）未与老年人或者其代理人签订服务协议，或者未按照协议约定提供服务的；
（三）未按照规定的标准提供服务的；
（四）从事医疗、康复、消防等服务的工作人员资格不符合规定的；
（五）利用养老机构的房屋、场地、设施开展与养老服务宗旨无关的活动的；
（六）未依照本条例规定预防和处置突发事件的；
（七）歧视、侮辱、虐待老年人以及其他侵害老年人人身和财产权益行为的；
（八）向负责监督检查的民政部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的；
（九）法律、法规规定的其他违法行为。
养老机构及其工作人员违反本条例有关规定，构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_33cafc872240_42 := inBand 1000000 3000000
theorem rule_33cafc872240_42 (fen : Nat) :
    check_33cafc872240_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_33cafc872240_42 999999, check_33cafc872240_42 1000000, check_33cafc872240_42 3000000, check_33cafc872240_42 3000001) =
    (false, true, true, false) := by decide

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文
第四十四条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_863980df5f08_44 := reached 20240701
theorem rule_863980df5f08_44 (d : Nat) (h : check_863980df5f08_44 d) (later : Nat) (le : d ≤ later) :
    check_863980df5f08_44 later := reached_later h le
example : ¬ check_863980df5f08_44 20240630 ∧ check_863980df5f08_44 20240701 := by
  unfold check_863980df5f08_44 reached
  decide

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文
第十六条　农村公路建筑控制区的范围按照有关法律、法规执行。具体范围由县（市、区）人民政府组织自然资源和规划、行政审批、交通运输等部门确定并向社会公告。
新建、改建农村公路自施工图设计批复后30日内，项目业主应当书面通知自然资源和规划、行政审批等部门和沿线乡镇人民政府，不得在新建、改建农村公路建筑控制区内审批建筑物、构筑物的规划和建设。
日数余量 · 「30日内」
-/
def check_3fee6be7c462_16 := remaining .day 30
theorem rule_3fee6be7c462_16 (used : Nat) :
    (∃ r : Int, check_3fee6be7c462_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3fee6be7c462_16 .day 29, check_3fee6be7c462_16 .day 30, check_3fee6be7c462_16 .day 31, check_3fee6be7c462_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文
第十八条　在县道、乡道及其用地范围内的禁止行为按照有关法律、法规执行。
在村道及其用地范围内禁止下列行为：
（一）摆摊设点、堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、采空作业、焚烧物品、利用公路边沟排放污物或者其他损坏、污染公路和影响公路畅通的行为；
（二）利用桥梁、涵洞堆放物品，搭建设施以及铺设高压电线和输送易燃、易爆或者其他有毒有害气体、液体的管道；
（三）损坏、擅自移动、涂改、遮挡公路附属设施或者利用公路附属设施架设管道、悬挂物品。
禁止行为 · 「在村道及其用地范围内禁止下列行为：」
-/
def check_3fee6be7c462_18 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3fee6be7c462_18 (x1 x2 x3 : Bool) :
    check_3fee6be7c462_18 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3fee6be7c462_18, and_assoc]
example : (check_3fee6be7c462_18 false false false, check_3fee6be7c462_18 false false true, check_3fee6be7c462_18 true false false) =
    (false, true, true) := by decide

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文
第四十九条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_3fee6be7c462_49 := reached 20230301
theorem rule_3fee6be7c462_49 (d : Nat) (h : check_3fee6be7c462_49 d) (later : Nat) (le : d ≤ later) :
    check_3fee6be7c462_49 later := reached_later h le
example : ¬ check_3fee6be7c462_49 20230228 ∧ check_3fee6be7c462_49 20230301 := by
  unfold check_3fee6be7c462_49 reached
  decide

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文
第十八条　违反本规定第十条规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，在城市建成区内由城市管理综合行政执法部门责令改正，处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。在城市建成区外由交通运输部门按照上述规定予以处罚。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_e3cf3aa6b199_18 := inBand 200000 500000
theorem rule_e3cf3aa6b199_18 (fen : Nat) :
    check_e3cf3aa6b199_18 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_e3cf3aa6b199_18 199999, check_e3cf3aa6b199_18 200000, check_e3cf3aa6b199_18 500000, check_e3cf3aa6b199_18 500001) =
    (false, true, true, false) := by decide

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文
第二十条　违反本规定第十三条规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由生态环境主管部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e3cf3aa6b199_20 := inBand 1000000 10000000
theorem rule_e3cf3aa6b199_20 (fen : Nat) :
    check_e3cf3aa6b199_20 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e3cf3aa6b199_20 999999, check_e3cf3aa6b199_20 1000000, check_e3cf3aa6b199_20 10000000, check_e3cf3aa6b199_20 10000001) =
    (false, true, true, false) := by decide

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文
第二十一条　违反本规定第十四条规定，未按照规定安装、使用大气污染物排放自动监测设备或者未按照规定与生态环境主管部门的监控设备联网，并保证监测设备正常运行的，由生态环境主管部门责令限期改正，处二万元以上五万元以下罚款；情节较重的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_e3cf3aa6b199_21 := inBand 2000000 5000000
theorem rule_e3cf3aa6b199_21 (fen : Nat) :
    check_e3cf3aa6b199_21 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_e3cf3aa6b199_21 1999999, check_e3cf3aa6b199_21 2000000, check_e3cf3aa6b199_21 5000000, check_e3cf3aa6b199_21 5000001) =
    (false, true, true, false) := by decide

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文
第二十三条　本规定自2020年6月1日起施行。
施行日 · 「本规定自2020年6月1日起施行。」
-/
def check_e3cf3aa6b199_23 := reached 20200601
theorem rule_e3cf3aa6b199_23 (d : Nat) (h : check_e3cf3aa6b199_23 d) (later : Nat) (le : d ≤ later) :
    check_e3cf3aa6b199_23 later := reached_later h le
example : ¬ check_e3cf3aa6b199_23 20200531 ∧ check_e3cf3aa6b199_23 20200601 := by
  unfold check_e3cf3aa6b199_23 reached
  decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文
第二十六条　禁止下列损害绿化的行为：
（一）毁林开垦和毁林采石、采砂、采土；
（二）踩踏、刻划、拴挂、攀折树木花草或者掘取树根树皮、非法采摘花果枝叶；
（三）擅自在绿地内排放污水或者倾倒有毒有害物质；
（四）在绿地内乱搭乱建建筑物、构筑物，占用绿地种植蔬菜、农作物或者饲养家畜家禽、堆放物品或者未经批准在绿地内设置广告牌、线杆及其他设施；
（五）损坏、刻画绿地内建筑物、构筑物、雕塑及其他绿化设施；
（六）其他损害绿化的行为。
禁止行为 · 「禁止下列损害绿化的行为：」
-/
def check_ed712c418b8c_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ed712c418b8c_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ed712c418b8c_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ed712c418b8c_26, and_assoc]
example : (check_ed712c418b8c_26 false false false false false false, check_ed712c418b8c_26 false false false false false true, check_ed712c418b8c_26 true false false false false false) =
    (false, true, true) := by decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文
第三十三条　本条例自2021年9月1日起施行。
施行日 · 「本条例自2021年9月1日起施行。」
-/
def check_ed712c418b8c_33 := reached 20210901
theorem rule_ed712c418b8c_33 (d : Nat) (h : check_ed712c418b8c_33 d) (later : Nat) (le : d ≤ later) :
    check_ed712c418b8c_33 later := reached_later h le
example : ¬ check_ed712c418b8c_33 20210831 ∧ check_ed712c418b8c_33 20210901 := by
  unfold check_ed712c418b8c_33 reached
  decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第二十条　临街店铺经营者不得有下列行为：
（一）超出门、窗进行店外经营、作业或者展示商品的；
（二）在店外堆放、吊挂、晾晒物品影响市容的；
（三）放置物品占用盲道、影响通行的；
（四）法律、法规规定的其他影响市容的行为。
禁止行为 · 「临街店铺经营者不得有下列行为：」
-/
def check_7b42560fa6aa_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7b42560fa6aa_20 (x1 x2 x3 x4 : Bool) :
    check_7b42560fa6aa_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7b42560fa6aa_20, and_assoc]
example : (check_7b42560fa6aa_20 false false false false, check_7b42560fa6aa_20 false false false true, check_7b42560fa6aa_20 true false false false) =
    (false, true, true) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第三十二条　违反本条例第十五条规定的，责令限期改正；逾期不改正的，对单位处五百元以上五千元以下的罚款，对个人处二百元以上一千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_7b42560fa6aa_32 := inBand 50000 500000
theorem rule_7b42560fa6aa_32 (fen : Nat) :
    check_7b42560fa6aa_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_7b42560fa6aa_32 49999, check_7b42560fa6aa_32 50000, check_7b42560fa6aa_32 500000, check_7b42560fa6aa_32 500001) =
    (false, true, true, false) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第三十三条　违反本条例第十六条第二款规定的，责令限期改正；逾期不改正的，处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_7b42560fa6aa_33 := inBand 200000 500000
theorem rule_7b42560fa6aa_33 (fen : Nat) :
    check_7b42560fa6aa_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_7b42560fa6aa_33 199999, check_7b42560fa6aa_33 200000, check_7b42560fa6aa_33 500000, check_7b42560fa6aa_33 500001) =
    (false, true, true, false) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第三十五条　违反本条例第十九条第一款规定的，责令改正；拒不改正的，处五十元以上一百元以下的罚款。
罚款区间 · 「五十元以上一百元以下的罚款」
-/
def check_7b42560fa6aa_35 := inBand 5000 10000
theorem rule_7b42560fa6aa_35 (fen : Nat) :
    check_7b42560fa6aa_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_7b42560fa6aa_35 4999, check_7b42560fa6aa_35 5000, check_7b42560fa6aa_35 10000, check_7b42560fa6aa_35 10001) =
    (false, true, true, false) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第三十七条　违反本条例第二十三条第一款规定的，对非机动车驾驶人处警告或者二十元罚款；对不在现场的机动车驾驶人，处一百元罚款。
违反本条例第二十三条第二款规定的，责令限期改正；逾期不改正的，对有违法所得的，处违法所得一倍以上三倍以下最高不超过三万元的罚款，对没有违法所得或者违法所得不能计算的，处五千元以上一万元以下的罚款。
违反本条例第二十三条第三款规定的，处二百元罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_7b42560fa6aa_37 := inBand 500000 1000000
theorem rule_7b42560fa6aa_37 (fen : Nat) :
    check_7b42560fa6aa_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_7b42560fa6aa_37 499999, check_7b42560fa6aa_37 500000, check_7b42560fa6aa_37 1000000, check_7b42560fa6aa_37 1000001) =
    (false, true, true, false) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第三十八条　违反本条例第二十四条第（一）项、第（二）项、第（三）项规定的，责令改正，处二十元以上五十元以下的罚款。
违反本条例第二十四条第（四）项规定的，责令改正；拒不改正的，处二百元以上一千元以下的罚款。
违反本条例第二十四条第（五）项规定的，责令改正，处五百元以上二千元以下的罚款。
违反本条例第二十四条第（六）项、第（七）项规定的，依照《河北省大气污染防治条例》规定予以处罚。
罚款区间 · 「二十元以上五十元以下的罚款」
-/
def check_7b42560fa6aa_38 := inBand 2000 5000
theorem rule_7b42560fa6aa_38 (fen : Nat) :
    check_7b42560fa6aa_38 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_7b42560fa6aa_38 1999, check_7b42560fa6aa_38 2000, check_7b42560fa6aa_38 5000, check_7b42560fa6aa_38 5001) =
    (false, true, true, false) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第四十条　违反本条例第二十八条规定的，责令限期清除；逾期未清除的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_7b42560fa6aa_40 := inBand 100000 500000
theorem rule_7b42560fa6aa_40 (fen : Nat) :
    check_7b42560fa6aa_40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_7b42560fa6aa_40 99999, check_7b42560fa6aa_40 100000, check_7b42560fa6aa_40 500000, check_7b42560fa6aa_40 500001) =
    (false, true, true, false) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第四十一条　违反本条例第二十九条第一款规定的，予以警告，责令改正，不足一吨处五十元以上二百元以下的罚款;超过一吨处每吨一百元以上五百元以下的罚款。
违反本条例第二十九条第二款规定，造成化粪池、储粪池外溢的，责令立即清理，处一千元以上五千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_7b42560fa6aa_41 := inBand 5000 20000
theorem rule_7b42560fa6aa_41 (fen : Nat) :
    check_7b42560fa6aa_41 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_7b42560fa6aa_41 4999, check_7b42560fa6aa_41 5000, check_7b42560fa6aa_41 20000, check_7b42560fa6aa_41 20001) =
    (false, true, true, false) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第四十三条　违反本条例第三十一条第二款规定，占用、损毁环境卫生设施的，责令恢复原状或者赔偿损失，并处五百元以上二千元以下的罚款。擅自拆除、迁移、改建、停用环境卫生设施和改变环境卫生设施用途的，责令恢复原状或者赔偿损失，并处五千元以上一万元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_7b42560fa6aa_43 := inBand 50000 200000
theorem rule_7b42560fa6aa_43 (fen : Nat) :
    check_7b42560fa6aa_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_7b42560fa6aa_43 49999, check_7b42560fa6aa_43 50000, check_7b42560fa6aa_43 200000, check_7b42560fa6aa_43 200001) =
    (false, true, true, false) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文
第四十七条　本条例自2018年12月1日起施行。
施行日 · 「本条例自2018年12月1日起施行。」
-/
def check_7b42560fa6aa_47 := reached 20181201
theorem rule_7b42560fa6aa_47 (d : Nat) (h : check_7b42560fa6aa_47 d) (later : Nat) (le : d ≤ later) :
    check_7b42560fa6aa_47 later := reached_later h le
example : ¬ check_7b42560fa6aa_47 20181130 ∧ check_7b42560fa6aa_47 20181201 := by
  unfold check_7b42560fa6aa_47 reached
  decide

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文
第二十四条　志愿者、志愿服务组织、志愿服务对象可以根据需要签订协议，明确当事人的权利和义务，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等。
志愿服务有下列情形之一的，鼓励志愿者、志愿服务组织、志愿服务对象签订书面协议：
（一）志愿服务活动对人身安全、身心健康有较高风险的；
（二）志愿服务期限在一个月以上的；
（三）为大型社会活动提供志愿服务的；
（四）组织志愿者在本市行政区域外开展志愿服务活动的；
（五）境外人员在本市行政区域内参加志愿服务组织开展的志愿服务活动的；
（六）任何一方要求签订书面协议的；
（七）法律、法规规定的其他情形。
任一情形 · 「志愿服务有下列情形之一的，鼓励志愿者、志愿服务组织、志愿服务对象签订书面协议：」
-/
def check_17ad3fe628fc_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_17ad3fe628fc_24 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_17ad3fe628fc_24 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_17ad3fe628fc_24, and_assoc]
example : (check_17ad3fe628fc_24 false false false false false false false, check_17ad3fe628fc_24 false false false false false false true, check_17ad3fe628fc_24 true false false false false false false) =
    (false, true, true) := by decide

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文
第四十二条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_17ad3fe628fc_42 := reached 20230601
theorem rule_17ad3fe628fc_42 (d : Nat) (h : check_17ad3fe628fc_42 d) (later : Nat) (le : d ≤ later) :
    check_17ad3fe628fc_42 later := reached_later h le
example : ¬ check_17ad3fe628fc_42 20230531 ∧ check_17ad3fe628fc_42 20230601 := by
  unfold check_17ad3fe628fc_42 reached
  decide

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文
第四十三条　未取得快递业务经营许可从事快递活动的，由邮政管理部门依照《中华人民共和国邮政法》的规定予以处罚。经营快递业务的企业或者其分支机构有下列行为之一的，由邮政管理部门责令改正，可以处一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款，并可以责令停业整顿：
（一）开办快递末端网点未向所在地邮政管理部门备案；
（二）停止经营快递业务，未提前十日向社会公告，未书面告知邮政管理部门并交回快递业务经营许可证，或者未依法妥善处理尚未投递的快件；
（三）因不可抗力或者其他特殊原因暂停快递服务，未及时向邮政管理部门报告并向社会公告暂停服务的原因和期限，或者未依法妥善处理尚未投递的快件。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f974640b952f_43 := inBand 1000000 5000000
theorem rule_f974640b952f_43 (fen : Nat) :
    check_f974640b952f_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f974640b952f_43 999999, check_f974640b952f_43 1000000, check_f974640b952f_43 5000000, check_f974640b952f_43 5000001) =
    (false, true, true, false) := by decide

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文
第四十四条　经营快递业务的企业有下列行为之一的，由邮政管理部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，并处五万元以上十万元以下的罚款，并可以责令停业整顿直至吊销其快递业务经营许可证：
（一）未按照规定建立快递运单及电子数据管理制度；
（二）未定期销毁快递运单；
（三）出售、泄露或者非法提供快递服务过程中知悉的用户信息；
（四）发生或者可能发生用户信息泄露的情况，未立即采取补救措施，或者未向所在地邮政管理部门报告。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f974640b952f_44 := inBand 1000000 5000000
theorem rule_f974640b952f_44 (fen : Nat) :
    check_f974640b952f_44 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f974640b952f_44 999999, check_f974640b952f_44 1000000, check_f974640b952f_44 5000000, check_f974640b952f_44 5000001) =
    (false, true, true, false) := by decide

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文
第四十七条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_f974640b952f_47 := reached 20250901
theorem rule_f974640b952f_47 (d : Nat) (h : check_f974640b952f_47 d) (later : Nat) (le : d ≤ later) :
    check_f974640b952f_47 later := reached_later h le
example : ¬ check_f974640b952f_47 20250831 ∧ check_f974640b952f_47 20250901 := by
  unfold check_f974640b952f_47 reached
  decide

/- 《廊坊市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16
原文
第二十七条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_e347f538f52d_27 := reached 20250501
theorem rule_e347f538f52d_27 (d : Nat) (h : check_e347f538f52d_27 d) (later : Nat) (le : d ≤ later) :
    check_e347f538f52d_27 later := reached_later h le
example : ¬ check_e347f538f52d_27 20250430 ∧ check_e347f538f52d_27 20250501 := by
  unfold check_e347f538f52d_27 reached
  decide

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文
第三十一条　携带犬只（导盲犬、警用犬等特殊用途的除外）以及其它宠物、动物进入公园、广场、商场、医院、学校、幼儿园等公共场所、乘坐公共交通工具，以及携带犬只出户不束犬链的，由公安机关处以警告，并处五十元以上二百元以下罚款。
不及时清除在公共场所产生的排泄物的，由城市管理综合行政执法部门责令清除；拒不清除的，处二百元罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_f0b9aacd1562_31 := inBand 5000 20000
theorem rule_f0b9aacd1562_31 (fen : Nat) :
    check_f0b9aacd1562_31 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_f0b9aacd1562_31 4999, check_f0b9aacd1562_31 5000, check_f0b9aacd1562_31 20000, check_f0b9aacd1562_31 20001) =
    (false, true, true, false) := by decide

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文
第三十四条　行人有下列行为之一的，由公安机关交通管理部门按照相关法律法规的规定处罚：
（一）通过有交通信号灯或者交通警察指挥的人行横道，不遵守交通信号指示、交警指挥通行的；
（二）通过没有人行横道和过街设施的路口，在车辆临近时突然加速横穿或者中途倒退折返的；
（三）在有人行横道或者过街设施的路段，不从上述设施通行的；
（四）在车行道内坐卧、停留、嬉闹或者出售、发送物品、广告妨碍车辆合法通行的；
（五）穿越、跨越或者倚坐道路隔离设施的。
任一情形 · 「行人有下列行为之一的，由公安机关交通管理部门按照相关法律法规的规定处罚：」
-/
def check_f0b9aacd1562_34 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f0b9aacd1562_34 (x1 x2 x3 x4 x5 : Bool) :
    check_f0b9aacd1562_34 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f0b9aacd1562_34, and_assoc]
example : (check_f0b9aacd1562_34 false false false false false, check_f0b9aacd1562_34 false false false false true, check_f0b9aacd1562_34 true false false false false) =
    (false, true, true) := by decide

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文
第三十五条　驾驶机动车未按规定避让行人，有下列行为之一的，由公安机关交通管理部门按照相关法律法规的规定处罚：
（一）行经人行横道未减速行驶的；
（二）行经没有交通信号的道路时，遇行人横过道路未避让的；
（三）通过没有交通信号灯、交通标志、交通标线或者交通警察指挥的交叉路口时，未减速慢行，并让行人先行的；
（四）行经无交通信号灯控制的人行横道，遇行人正在通过时未停车让行的。
任一情形 · 「驾驶机动车未按规定避让行人，有下列行为之一的，由公安机关交通管理部门按照相关法律法规的规定处罚：」
-/
def check_f0b9aacd1562_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f0b9aacd1562_35 (x1 x2 x3 x4 : Bool) :
    check_f0b9aacd1562_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f0b9aacd1562_35, and_assoc]
example : (check_f0b9aacd1562_35 false false false false, check_f0b9aacd1562_35 false false false true, check_f0b9aacd1562_35 true false false false) =
    (false, true, true) := by decide

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文
第四十条　禁止下列扰乱院前医疗急救秩序的行为：
（一）擅自设立急救中心或者冒用急救中心名称、标志从事院前医疗急救活动；
（二）擅自设置其他形式的急救服务电话，擅自从事与院前医疗急救相关的救治转送服务；
（三）假冒急救救护车名义从事院前医疗急救活动；
（四）故意拨打"120"电话提供虚假信息或者恶意呼救；
（五）阻碍执行急救任务的急救救护车通行；
（六）侮辱、殴打、阻挠急救人员，或者以其他方式妨碍施救工作；
（七）其他扰乱院前医疗急救秩序的行为。
禁止行为 · 「禁止下列扰乱院前医疗急救秩序的行为：」
-/
def check_47fff0524dc5_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_47fff0524dc5_40 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_47fff0524dc5_40 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_47fff0524dc5_40, and_assoc]
example : (check_47fff0524dc5_40 false false false false false false false, check_47fff0524dc5_40 false false false false false false true, check_47fff0524dc5_40 true false false false false false false) =
    (false, true, true) := by decide

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文
第五十四条　有下列行为之一的，由卫生健康行政主管部门责令改正，处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款：
（一）院前医疗急救机构违反本条例第二十二条第二款规定，停业、中断服务前未按照规定报告的；
（二）违反本条例第二十五条第二款规定，动用急救救护车开展非院前医疗急救活动的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_47fff0524dc5_54 := inBand 100000 1000000
theorem rule_47fff0524dc5_54 (fen : Nat) :
    check_47fff0524dc5_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_47fff0524dc5_54 99999, check_47fff0524dc5_54 100000, check_47fff0524dc5_54 1000000, check_47fff0524dc5_54 1000001) =
    (false, true, true, false) := by decide

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文
第五十五条　有下列行为之一的，由卫生健康行政主管部门责令改正，并处一万元以上三万元以下罚款；造成严重后果的，处三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）急救网络医院违反本条例第十四条第一项规定，不服从急救中心的指挥、调度，或者拒不承担院前医疗急救任务的；
（二）急救中心违反本条例第二十三条第一款规定，拒绝或者拖延受理呼救的；
（三）院内医疗机构违反本条例第三十一条第一款规定，不按照规定与院前医疗急救机构交接患者信息或者无故占用急救救护车设施、设备的；
（四）接诊医疗机构违反本条例第三十二条第二款规定，医疗机构拒绝、拖延、推诿患者交接的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_47fff0524dc5_55 := inBand 1000000 3000000
theorem rule_47fff0524dc5_55 (fen : Nat) :
    check_47fff0524dc5_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_47fff0524dc5_55 999999, check_47fff0524dc5_55 1000000, check_47fff0524dc5_55 3000000, check_47fff0524dc5_55 3000001) =
    (false, true, true, false) := by decide

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文
第五十六条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_47fff0524dc5_56 := reached 20210101
theorem rule_47fff0524dc5_56 (d : Nat) (h : check_47fff0524dc5_56 d) (later : Nat) (le : d ≤ later) :
    check_47fff0524dc5_56 later := reached_later h le
example : ¬ check_47fff0524dc5_56 20201231 ∧ check_47fff0524dc5_56 20210101 := by
  unfold check_47fff0524dc5_56 reached
  decide

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文
第十九条　从事餐厨废弃物收集和运输的企业违反本条例规定，在运输过程中沿途丢弃、遗撒餐厨废弃物的，由市容和环境卫生主管部门或者乡（镇）人民政府、街道办事处责令改正，没收违法所得，并处五万元以上五十万元以下罚款。个人有该项行为的，由市容和环境卫生主管部门或者乡（镇）人民政府、街道办事处责令改正，没收违法所得，并处二百元以上五百元以下罚款。
从事餐厨废弃物收集和运输的企业违反本条例规定，擅自停业、歇业的，由市容和环境卫生主管部门或者乡（镇）人民政府、街道办事处责令限期改正，可以处一万元以上三万元以下罚款；餐厨废弃物处置企业擅自停业、歇业的，由市容和环境卫生主管部门或者乡（镇）人民政府、街道办事处责令限期改正，可以处五万元以上十万元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_c3fdeebea18a_19 := inBand 5000000 50000000
theorem rule_c3fdeebea18a_19 (fen : Nat) :
    check_c3fdeebea18a_19 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c3fdeebea18a_19 4999999, check_c3fdeebea18a_19 5000000, check_c3fdeebea18a_19 50000000, check_c3fdeebea18a_19 50000001) =
    (false, true, true, false) := by decide

/- 《廊坊市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
原文
第二十二条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_c3fdeebea18a_22 := reached 20240501
theorem rule_c3fdeebea18a_22 (d : Nat) (h : check_c3fdeebea18a_22 d) (later : Nat) (le : d ≤ later) :
    check_c3fdeebea18a_22 later := reached_later h le
example : ¬ check_c3fdeebea18a_22 20240430 ∧ check_c3fdeebea18a_22 20240501 := by
  unfold check_c3fdeebea18a_22 reached
  decide

end LocalLaw.Supplement
