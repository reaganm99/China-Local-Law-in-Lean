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

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文
第四十二条　违反本条例第二十九条第三款规定，有下列行为之一的，由公安机关交通管理部门或者城市管理主管部门按照各自权限责令限期改正或者恢复原状，并按照下列规定进行处罚：
（一）在道路范围内擅自设置停车泊位、停车指示标志的，处二百元以上二千元以下罚款；逾期不履行的，依法实施代履行；
（二）引导他人占用道路非停车泊位区域停放机动车的，按照现场停车数处每辆车二百元罚款；
（三）引导他人占用道路非停车泊位区域停放非机动车的，按照现场停车数处每辆车二十元罚款。
任一情形 · 「违反本条例第二十九条第三款规定，有下列行为之一的，由公安机关交通管理部门或者城市管理主管部门按照各自权限责令限期改正或者恢复原状，并按照下列规定进行处罚：」
-/
def check_e272a4ac54cd_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e272a4ac54cd_42 (x1 x2 x3 : Bool) :
    check_e272a4ac54cd_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e272a4ac54cd_42, and_assoc]
example : (check_e272a4ac54cd_42 false false false, check_e272a4ac54cd_42 false false true, check_e272a4ac54cd_42 true false false) =
    (false, true, true) := by decide

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文
第四十七条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_e272a4ac54cd_47 := reached 20221001
theorem rule_e272a4ac54cd_47 (d : Nat) (h : check_e272a4ac54cd_47 d) (later : Nat) (le : d ≤ later) :
    check_e272a4ac54cd_47 later := reached_later h le
example : ¬ check_e272a4ac54cd_47 20220930 ∧ check_e272a4ac54cd_47 20221001 := by
  unfold check_e272a4ac54cd_47 reached
  decide

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文
第十三条　政府直接投资建设的公共文化体育设施，建设单位应当在工程竣工验收合格后三十日内，将公共文化体育设施及其相关资料移交给设施所在地市、县（市、区）人民政府文化行政主管部门、体育行政主管部门。由市、县（市、区）人民政府文化行政主管部门、体育行政主管部门依法指定有关机构进行管理或者委托管理人进行管理。
日数余量 · 「三十日内」
-/
def check_95eacf9f6f5d_13 := remaining .day 30
theorem rule_95eacf9f6f5d_13 (used : Nat) :
    (∃ r : Int, check_95eacf9f6f5d_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_95eacf9f6f5d_13 .day 29, check_95eacf9f6f5d_13 .day 30, check_95eacf9f6f5d_13 .day 31, check_95eacf9f6f5d_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文
第二十三条　任何单位和个人使用公共文化体育设施时，应当遵守设施的各项管理规定，除法律、法规规定禁止的行为以外，还禁止下列行为：
（一）不按照公共文化体育设施性质、功能、用途使用设施，妨碍其正常运行；
（二）妨碍他人正常使用公共文化体育设施；
（三）妨碍公共文化体育设施安全和卫生管理。
禁止行为 · 「任何单位和个人使用公共文化体育设施时，应当遵守设施的各项管理规定，除法律、法规规定禁止的行为以外，还禁止下列行为：」
-/
def check_95eacf9f6f5d_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_95eacf9f6f5d_23 (x1 x2 x3 : Bool) :
    check_95eacf9f6f5d_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_95eacf9f6f5d_23, and_assoc]
example : (check_95eacf9f6f5d_23 false false false, check_95eacf9f6f5d_23 false false true, check_95eacf9f6f5d_23 true false false) =
    (false, true, true) := by decide

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文
第二十九条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_95eacf9f6f5d_29 := reached 20210101
theorem rule_95eacf9f6f5d_29 (d : Nat) (h : check_95eacf9f6f5d_29 d) (later : Nat) (le : d ≤ later) :
    check_95eacf9f6f5d_29 later := reached_later h le
example : ¬ check_95eacf9f6f5d_29 20201231 ∧ check_95eacf9f6f5d_29 20210101 := by
  unfold check_95eacf9f6f5d_29 reached
  decide

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文
第二十九条　单位违反本条例规定，有下列行为之一的，由消防救援机构责令改正，处五千元以上五万元以下罚款；个人有本款第二项行为的，由消防救援机构处警告或者五百元以下罚款：
（一）未按照规定维护市政消火栓并保持完好有效；
（二）在消防车通道设置固定隔离桩、栏杆等障碍设施或者在其净宽和净空高度四米以下设置广告牌、管线等障碍物，妨碍消防车通行。
单位未按照规定维护消防取水平台、消防水池等消防取水设施，导致不能正常使用的，由消防救援机构责令改正，处一千元以上五千元以下罚款；影响扑救火灾、抢险救援的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_db3a414dc42e_29 := inBand 500000 5000000
theorem rule_db3a414dc42e_29 (fen : Nat) :
    check_db3a414dc42e_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_db3a414dc42e_29 499999, check_db3a414dc42e_29 500000, check_db3a414dc42e_29 5000000, check_db3a414dc42e_29 5000001) =
    (false, true, true, false) := by decide

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文
第二十九条　农贸市场开办者违反本条例第十七条第一款规定的，由市场监督管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款。
农贸市场开办者违反本条例第十七条第二款规定的，由市场监督管理部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_114f15131365_29 := inBand 100000 1000000
theorem rule_114f15131365_29 (fen : Nat) :
    check_114f15131365_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_114f15131365_29 99999, check_114f15131365_29 100000, check_114f15131365_29 1000000, check_114f15131365_29 1000001) =
    (false, true, true, false) := by decide

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文
第三十条　农贸市场开办者违反本条例第十八条规定，有下列情形之一的，由市场监督管理部门责令改正；拒不改正的，处一千元以上一万元以下罚款：
（一）违反第二项规定，未在显著位置设置公示栏公布开办者基本信息、服务项目、收费标准、管理制度、投诉举报电话等信息的；
（二）违反第三项规定，未规范设置商品分类经营区域和市场摊位，或者未实行生熟分开、干湿分离的；
（三）违反第六项规定，未做好农贸市场基础设施的维护维修，或者未保持基础设施完好，导致不符合市场建设规范的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_114f15131365_30 := inBand 100000 1000000
theorem rule_114f15131365_30 (fen : Nat) :
    check_114f15131365_30 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_114f15131365_30 99999, check_114f15131365_30 100000, check_114f15131365_30 1000000, check_114f15131365_30 1000001) =
    (false, true, true, false) := by decide

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文
第三十二条　场内经营者违反本条例第二十三条规定，有下列情形之一的，由市场监督管理部门责令改正；拒不改正的，处五十元以上二百元以下罚款：
（一）违反第四项规定，超出店（摊）范围扩摊经营，或者占道经营的；
（二）违反第五项规定，擅自悬挂、张贴广告，或者未整齐堆放物品的；
（三）违反第六项规定，未及时清理经营所产生的垃圾、杂物、积水的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_114f15131365_32 := inBand 5000 20000
theorem rule_114f15131365_32 (fen : Nat) :
    check_114f15131365_32 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_114f15131365_32 4999, check_114f15131365_32 5000, check_114f15131365_32 20000, check_114f15131365_32 20001) =
    (false, true, true, false) := by decide

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文
第三十三条　农贸市场开办者违反本条例第二十四条第一款规定的，由农业农村主管部门责令改正，处三千元以上三万元以下罚款；情节严重的，责令停业整顿，并处三万元以上十万元以下罚款。
场内经营者违反第二十四条第二款规定的，由市场监督管理部门责令改正；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_114f15131365_33 := inBand 300000 3000000
theorem rule_114f15131365_33 (fen : Nat) :
    check_114f15131365_33 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_114f15131365_33 299999, check_114f15131365_33 300000, check_114f15131365_33 3000000, check_114f15131365_33 3000001) =
    (false, true, true, false) := by decide

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文
第三十五条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_114f15131365_35 := reached 20240601
theorem rule_114f15131365_35 (d : Nat) (h : check_114f15131365_35 d) (later : Nat) (le : d ≤ later) :
    check_114f15131365_35 later := reached_later h le
example : ¬ check_114f15131365_35 20240531 ∧ check_114f15131365_35 20240601 := by
  unfold check_114f15131365_35 reached
  decide

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文
第二十五条　市、北之江流域县（区）人民政府应当对北之江流域河岸、水土流失重点预防区和水土流失重点治理区采取水土保持综合防治措施，防止水土流失。以上地区除法律、法规规定禁止的行为以外，还禁止下列行为：
（一）在落石危险区及危岩区取土、挖砂、采石；
（二）进行严重影响生态的地质矿产勘查、采矿；
（三）炼山、擅自全垦整地；
（四）新种植速生桉树等轮伐期不足十年的用材林以及其他不利于涵养水源的林木。
禁止行为 · 「以上地区除法律、法规规定禁止的行为以外，还禁止下列行为：」
-/
def check_657404751534_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_657404751534_25 (x1 x2 x3 x4 : Bool) :
    check_657404751534_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_657404751534_25, and_assoc]
example : (check_657404751534_25 false false false false, check_657404751534_25 false false false true, check_657404751534_25 true false false false) =
    (false, true, true) := by decide

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文
第三十四条　市人民政府生态环境、城市管理和北之江流域县（区）人民政府住房和城乡建设行政主管部门应当加强对北之江流域地下水的保护和管理，禁止下列行为：
（一）利用渗井、渗坑、裂隙、溶洞以及私设暗管等逃避监管的方式排放水污染物；
（二）利用岩层孔隙、裂隙、溶洞、废弃矿坑等贮存石化原料及产品、农药、危险废物、城镇污水处理设施产生的污泥和处理后的污泥或者其他有毒有害物质；
（三）利用无防渗漏措施的沟渠、坑塘等输送或者贮存含有毒污染物的废水、含病原体的污水和其他废弃物；
（四）法律、法规禁止的其他污染或者可能污染地下水的行为。
禁止行为 · 「市人民政府生态环境、城市管理和北之江流域县（区）人民政府住房和城乡建设行政主管部门应当加强对北之江流域地下水的保护和管理，禁止下列行为：」
-/
def check_657404751534_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_657404751534_34 (x1 x2 x3 x4 : Bool) :
    check_657404751534_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_657404751534_34, and_assoc]
example : (check_657404751534_34 false false false false, check_657404751534_34 false false false true, check_657404751534_34 true false false false) =
    (false, true, true) := by decide

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文
第四十五条　违反本条例第二十五条第一项规定在落石危险区及危岩区取土、挖砂、采石的，由县级以上人民政府水行政主管部门责令停止违法行为、采取补救措施，有违法所得的，没收违法所得，并依照有关法律、法规处以罚款。
违反本条例第二十五条第三项规定炼山、擅自全垦整地的，由县级以上人民政府林业、农业农村等有关主管部门按照管理权限责令其停止违法行为，按照面积对个人处每平方米五元以上十元以下的罚款，对单位处每平方米十元以上五十元以下的罚款。
罚款区间 · 「五元以上十元以下的罚款」
-/
def check_657404751534_45 := inBand 500 1000
theorem rule_657404751534_45 (fen : Nat) :
    check_657404751534_45 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (check_657404751534_45 499, check_657404751534_45 500, check_657404751534_45 1000, check_657404751534_45 1001) =
    (false, true, true, false) := by decide

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文
第二十五条　违反本条例第十八条规定，有下列情形之一的，由卫生健康主管部门责令限期改正，按下列规定处以罚款：
（一）未依法取得卫生许可从事城市二次供水活动的，处五百元以上五千元以下的罚款；
（二）安排直接从事城市二次供水卫生管理、清洗消毒的人员未经体检合格、卫生知识培训的，处二百元以上二千元以下的罚款。
任一情形 · 「违反本条例第十八条规定，有下列情形之一的，由卫生健康主管部门责令限期改正，按下列规定处以罚款：」
-/
def check_e378c312b932_25 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e378c312b932_25 (x1 x2 : Bool) :
    check_e378c312b932_25 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e378c312b932_25]
example : (check_e378c312b932_25 false false, check_e378c312b932_25 false true, check_e378c312b932_25 true false) =
    (false, true, true) := by decide

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文
第二十八条　违反本条例第二十三条规定，侵占、损坏或者擅自改装、拆除、迁移城市二次供水设施的，由二次供水主管部门责令改正，并处三千元以上三万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_e378c312b932_28 := inBand 300000 3000000
theorem rule_e378c312b932_28 (fen : Nat) :
    check_e378c312b932_28 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_e378c312b932_28 299999, check_e378c312b932_28 300000, check_e378c312b932_28 3000000, check_e378c312b932_28 3000001) =
    (false, true, true, false) := by decide

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文
第三十条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_e378c312b932_30 := reached 20230601
theorem rule_e378c312b932_30 (d : Nat) (h : check_e378c312b932_30 d) (later : Nat) (le : d ≤ later) :
    check_e378c312b932_30 later := reached_later h le
example : ¬ check_e378c312b932_30 20230531 ∧ check_e378c312b932_30 20230601 := by
  unfold check_e378c312b932_30 reached
  decide

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文
第二十八条　禁止刻划、涂污、损坏文物以及损坏文物保护设施。
在莫土司衙署保护范围内，除法律、法规规定禁止的情形以外，还禁止下列行为：
（一）破坏山形水系、地貌植被；
（二）私拉乱接电线电缆，危害文物安全。
禁止行为 · 「在莫土司衙署保护范围内，除法律、法规规定禁止的情形以外，还禁止下列行为：」
-/
def check_d6eb366b492e_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d6eb366b492e_28 (x1 x2 : Bool) :
    check_d6eb366b492e_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d6eb366b492e_28]
example : (check_d6eb366b492e_28 false false, check_d6eb366b492e_28 false true, check_d6eb366b492e_28 true false) =
    (false, true, true) := by decide

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文
第三十六条　违反本条例规定，有下列行为之一，尚不构成犯罪的，由忻城县人民政府文物行政部门责令改正，造成严重后果的，处五万元以上四十万元以下罚款；情节严重的，由原发证机关吊销资质证书：
（一）违反本条例第十九条第一款规定，擅自在莫土司衙署保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的；
（二）违反本条例第十九条第三款规定，擅自在距离莫土司衙署古建筑围墙边缘五米之内，现存官塘池岸周边二十米之内建设建筑物、构筑物或者其他设施的；
（三）违反本条例第二十条规定，在莫土司衙署的建设控制地带内进行工程建设，其工程设计方案未征得国家文物行政部门同意、未报住房和城乡建设部门批准，危及莫土司衙署安全，破坏莫土司衙署历史风貌的。
罚款区间 · 「五万元以上四十万元以下罚款」
-/
def check_d6eb366b492e_36 := inBand 5000000 40000000
theorem rule_d6eb366b492e_36 (fen : Nat) :
    check_d6eb366b492e_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 35000000 :=
  offset_iff 5000000 40000000 fen (by decide)
example : (check_d6eb366b492e_36 4999999, check_d6eb366b492e_36 5000000, check_d6eb366b492e_36 40000000, check_d6eb366b492e_36 40000001) =
    (false, true, true, false) := by decide

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文
第三十九条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_d6eb366b492e_39 := reached 20180101
theorem rule_d6eb366b492e_39 (d : Nat) (h : check_d6eb366b492e_39 d) (later : Nat) (le : d ≤ later) :
    check_d6eb366b492e_39 later := reached_later h le
example : ¬ check_d6eb366b492e_39 20171231 ∧ check_d6eb366b492e_39 20180101 := by
  unfold check_d6eb366b492e_39 reached
  decide

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文
第三十二条　政府及其相关部门在秸秆露天禁烧和综合利用工作中，违反本条例规定，有下列情形之一的，由其上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未制定秸秆露天禁烧工作方案和秸秆综合利用方案，明确相关部门职责的；
（二）未按规定履行网格化秸秆露天禁烧监管职责或者未按照规定开展秸秆露天禁烧巡查督查的；
（三）未及时查处露天焚烧秸秆违法行为的；
（四）在秸秆限时禁烧区实施秸秆烧除工作中，未按照规定组织实施或者组织、管控不到位，引发区域性大气严重污染或者安全事故的；
（五）未按照规定建立甘蔗种植台账、甘蔗秸秆存量台账或者未按照规定对纳入台账的甘蔗秸秆进行网格化管理的；
（六）违反秸秆露天禁烧和综合利用规定的其他行为。
任一情形 · 「政府及其相关部门在秸秆露天禁烧和综合利用工作中，违反本条例规定，有下列情形之一的，由其上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_cc5b01ca839c_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_cc5b01ca839c_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cc5b01ca839c_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_cc5b01ca839c_32, and_assoc]
example : (check_cc5b01ca839c_32 false false false false false false, check_cc5b01ca839c_32 false false false false false true, check_cc5b01ca839c_32 true false false false false false) =
    (false, true, true) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文
第五十四条　市人民代表大会及其常务委员会审议通过的地方性法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准。
报请批准法规的书面报告、法规文本及其说明和有关资料的准备和报送工作，由常务委员会法制工作机构负责办理。
日数余量 · 「自通过之日起三十日内」
-/
def check_7e25c278474b_54 := remaining .day 30
theorem rule_7e25c278474b_54 (used : Nat) :
    (∃ r : Int, check_7e25c278474b_54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7e25c278474b_54 .day 29, check_7e25c278474b_54 .day 30, check_7e25c278474b_54 .day 31, check_7e25c278474b_54 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文
第五十六条　经自治区人民代表大会常务委员会批准的法规，由常务委员会在批准之日起三十日内在常务委员会公报、来宾人大网和《来宾日报》上发布公告予以公布，并在公布之日起及时将有关材料报自治区人大常委会依法备案。
在市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。
公布法规、报送法规备案材料的具体工作由常务委员会法制工作机构负责。
日数余量 · 「三十日内」
-/
def check_7e25c278474b_56 := remaining .day 30
theorem rule_7e25c278474b_56 (used : Nat) :
    (∃ r : Int, check_7e25c278474b_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7e25c278474b_56 .day 29, check_7e25c278474b_56 .day 30, check_7e25c278474b_56 .day 31, check_7e25c278474b_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文
第六十一条　地方性法规解释草案表决稿，由常务委员会全体组成人员过半数通过，由常务委员会发布公告予以公布，并在作出解释后三十日内报自治区人大常务委员会备案。
日数余量 · 「三十日内」
-/
def check_7e25c278474b_61 := remaining .day 30
theorem rule_7e25c278474b_61 (used : Nat) :
    (∃ r : Int, check_7e25c278474b_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7e25c278474b_61 .day 29, check_7e25c278474b_61 .day 30, check_7e25c278474b_61 .day 31, check_7e25c278474b_61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文
第六十六条　市人民政府规章的制定程序按国务院的有关规定执行。
市人民政府规章应当在公布之日起三十日内，报国务院和市人民代表大会常务委员会备案，同时报自治区人民代表大会常务委员会和自治区人民政府备案。市人民代表大会常务委员会对报请备案的规章的审查，依照国家和自治区有关规定执行。
日数余量 · 「三十日内」
-/
def check_7e25c278474b_66 := remaining .day 30
theorem rule_7e25c278474b_66 (used : Nat) :
    (∃ r : Int, check_7e25c278474b_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7e25c278474b_66 .day 29, check_7e25c278474b_66 .day 30, check_7e25c278474b_66 .day 31, check_7e25c278474b_66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文
第三十一条　违反本条例第十五条第二项规定，设在高层建筑内部及地下部分的公共餐饮场所的经营、管理者对厨房排油烟管道存在的火灾隐患，经消防救援机构通知后不及时采取措施消除的，由县级以上消防救援机构责令限期改正，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_414f7201db68_31 := inBand 500000 5000000
theorem rule_414f7201db68_31 (fen : Nat) :
    check_414f7201db68_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_414f7201db68_31 499999, check_414f7201db68_31 500000, check_414f7201db68_31 5000000, check_414f7201db68_31 5000001) =
    (false, true, true, false) := by decide

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文
第三十二条　违反本条例第十六条规定，高层建筑消防控制室未安排专人值班的，由县级以上消防救援机构责令改正，对个人处警告或者五百元以下的罚款；对单位处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_414f7201db68_32 := inBand 100000 1000000
theorem rule_414f7201db68_32 (fen : Nat) :
    check_414f7201db68_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_414f7201db68_32 99999, check_414f7201db68_32 100000, check_414f7201db68_32 1000000, check_414f7201db68_32 1000001) =
    (false, true, true, false) := by decide

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文
第三十三条　违反本条例第二十四条规定，单位或者个人擅自变更经验收合格并投入使用的高层建筑的使用功能导致降低其防火条件；擅自改动防火分区、消防设施等消防设计内容，降低装修材料燃烧性能等级的，由县级以上消防救援机构责令改正，逾期不改正的，处二千元以上一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_414f7201db68_33 := inBand 200000 1000000
theorem rule_414f7201db68_33 (fen : Nat) :
    check_414f7201db68_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_414f7201db68_33 199999, check_414f7201db68_33 200000, check_414f7201db68_33 1000000, check_414f7201db68_33 1000001) =
    (false, true, true, false) := by decide

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文
第三十四条　违反本条例规定，有下列行为之一的，由县级以上消防救援机构责令改正，对个人处警告或者五百元以下的罚款，对单位处五千元以上五万元以下的罚款：
（一）堵塞、封闭、占用高层建筑避难层（间）、消防防排烟系统空间或者改变其使用功能的；
（二）堵塞、封闭、占用消防车登高操作场地，以及在消防车登高操作场地上方、登高扑救面设置各类设施、障碍物妨碍消防车作业的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上消防救援机构责令改正，对个人处警告或者五百元以下的罚款，对单位处五千元以上五万元以下的罚款：」
-/
def check_414f7201db68_34 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_414f7201db68_34 (x1 x2 : Bool) :
    check_414f7201db68_34 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_414f7201db68_34]
example : (check_414f7201db68_34 false false, check_414f7201db68_34 false true, check_414f7201db68_34 true false) =
    (false, true, true) := by decide

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文
第三十五条　违反本条例第二十七条规定，在高层建筑内部及地下部分的公共区域、高层建筑外部私自拉接电线或者私自安装不符合消防安全要求的充电装置给各类机动车、助力车、电动自行车进行充电的，由县级以上消防救援机构责令限期改正；逾期不改正的，责令停止使用，可以并处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_414f7201db68_35 := inBand 100000 500000
theorem rule_414f7201db68_35 (fen : Nat) :
    check_414f7201db68_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_414f7201db68_35 99999, check_414f7201db68_35 100000, check_414f7201db68_35 500000, check_414f7201db68_35 500001) =
    (false, true, true, false) := by decide

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文
第三十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_414f7201db68_36 := reached 20200101
theorem rule_414f7201db68_36 (d : Nat) (h : check_414f7201db68_36 d) (later : Nat) (le : d ≤ later) :
    check_414f7201db68_36 later := reached_later h le
example : ¬ check_414f7201db68_36 20191231 ∧ check_414f7201db68_36 20200101 := by
  unfold check_414f7201db68_36 reached
  decide

end LocalLaw.Supplement
