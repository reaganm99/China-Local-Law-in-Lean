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

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文
第十七条　有下列情形之一的项目，可以优先列入年度立法计划：
（一）涉及推动本市高质量发展或者重点领域、新兴领域等亟需法规规范的；
（二）涉及重大民生事项或者社会关注度较高，亟需法规规范的；
（三）相应的法律、行政法规、省地方性法规已作修改，或者本市现行地方性法规已经不适应高质量发展需要，亟待修改的；
（四）其他需要优先列入的情形。
任一情形 · 「有下列情形之一的项目，可以优先列入年度立法计划：」
-/
def check_5d22049e413e_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5d22049e413e_17 (x1 x2 x3 x4 : Bool) :
    check_5d22049e413e_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5d22049e413e_17, and_assoc]
example : (check_5d22049e413e_17 false false false false, check_5d22049e413e_17 false false false true, check_5d22049e413e_17 true false false false) =
    (false, true, true) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文
第三十一条　实行分户供热且供热设施保修期已满的用户，要求暂停供热或者恢复供热的，应当于供热期开始三十日前向供热单位提出申请并办理手续。
对暂停供热的供热设施，供热单位应当及时采取关闭措施，用户应当给予配合。对恢复供热的供热设施，供热单位应当及时开启系统，保证用户正常用热。
未按照规定办理暂停供热手续，供热期开始后也未交纳热费的，供热单位可以停止供热。停止供热的，供热单位应当于供热期开始后二十日内采取停止供热措施，用户应当承担供热期开始到停止供热阶段的热费。
暂停或者停止供热的用户应当采取保温等措施，确保室内供热及给排水设施正常使用。因用户原因给供热单位或者相邻用户造成损失的，由该用户承担赔偿责任。
供热单位应当设立窗口，专人办理暂停供热或者恢复供热手续，登记备案信息。供热单位不得对暂停供热或者恢复供热设置前置条件。
日数余量 · 「二十日内」
-/
def check_f36863c622a0_31 := remaining .day 20
theorem rule_f36863c622a0_31 (used : Nat) :
    (∃ r : Int, check_f36863c622a0_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_f36863c622a0_31 .day 19, check_f36863c622a0_31 .day 20, check_f36863c622a0_31 .day 21, check_f36863c622a0_31 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文
第三十二条　供热单位不得有下列行为：
（一）不执行人民政府提前或者延长供热决定；
（二）间歇供热、低温运行，造成用户室内温度不达标；
（三）未按规定测温、给用户退费；
（四）发生供热设施故障不及时抢修；
（五）其他损害用户合法权益的行为。
禁止行为 · 「供热单位不得有下列行为：」
-/
def check_f36863c622a0_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f36863c622a0_32 (x1 x2 x3 x4 x5 : Bool) :
    check_f36863c622a0_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f36863c622a0_32, and_assoc]
example : (check_f36863c622a0_32 false false false false false, check_f36863c622a0_32 false false false false true, check_f36863c622a0_32 true false false false false) =
    (false, true, true) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文
第四十一条　供热行政主管部门应当建立城市供热信息平台管理制度，实现供热信息共享和网络化监督管理，对供热项目的建设、供热单位运营和供热设施运行情况实行实时远程监控，采集供热相关数据信息，并向社会公开。
供热行政主管部门应当建立供热质量综合评价制度，对供热单位的供热设施运行、维护服务以及安全管理等情况进行检查和考核，并建立诚信档案。供热期满后三十日内，对供热单位进行供热质量综合评价，并将评价结果向社会公布。
供热行政主管部门应当建立供用热举报和投诉制度，依托“8890综合服务平台”，接受举报和投诉，依法调查处理，并将处理结果于五个工作日内告知举报人或者投诉人。
日数余量 · 「三十日内」
-/
def check_f36863c622a0_41 := remaining .day 30
theorem rule_f36863c622a0_41 (used : Nat) :
    (∃ r : Int, check_f36863c622a0_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f36863c622a0_41 .day 29, check_f36863c622a0_41 .day 30, check_f36863c622a0_41 .day 31, check_f36863c622a0_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文
第十二条　在本条例适用区域内禁止下列行为：
（一）擅自搭建建筑物、构筑物和其他设施；
（二）擅自对建筑物立面进行改建、装修；
（三）擅自改建窗门、阳台；
（四）在临街建筑物立面上安装突出墙体的护栏；
（五）在房顶搭棚、设架、堆放杂物或者在临街建筑外墙吊挂有碍市容观瞻的物品；
（六）在主要街路两侧建筑物周围设置实体围墙。
禁止行为 · 「在本条例适用区域内禁止下列行为：」
-/
def check_91534527b6ac_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_91534527b6ac_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_91534527b6ac_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_91534527b6ac_12, and_assoc]
example : (check_91534527b6ac_12 false false false false false false, check_91534527b6ac_12 false false false false false true, check_91534527b6ac_12 true false false false false false) =
    (false, true, true) := by decide

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文
第二十四条　禁止下列损坏城市绿化及其设施的行为：
（一）破坏、擅自占用城市绿地；
（二）损坏、擅自砍伐、移植城市树木；
（三）损坏花草、攀折树木；
（四）其他损坏城市绿化及其设施的行为。
禁止行为 · 「禁止下列损坏城市绿化及其设施的行为：」
-/
def check_91534527b6ac_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_91534527b6ac_24 (x1 x2 x3 x4 : Bool) :
    check_91534527b6ac_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_91534527b6ac_24, and_assoc]
example : (check_91534527b6ac_24 false false false false, check_91534527b6ac_24 false false false true, check_91534527b6ac_24 true false false false) =
    (false, true, true) := by decide

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文
第三十六条　禁止下列破坏城市公共环境卫生的行为：
（一）随地吐痰、便溺、乱扔果皮（核）、纸屑、烟头、玻璃瓶（渣）、饮料瓶（罐）、包装品、宣传品、口香糖等废弃物；
（二）宠物携带者未及时清除犬类等宠物在公共场所产生的排泄物；
（三）乱倒污水、污油、粪便及乱扔动物尸体等废弃物；
（四）在城市道路、广场等公共场所和环卫设施内焚烧树叶、秸秆、塑料制品、垃圾或者其他废弃物；
（五）焚烧冥币、纸钱等丧葬用品；
（六）从建（构）筑物内向外泼水、抛掷废弃物；
（七）将责任区内的垃圾等废弃物清扫或堆放至公共场所；
（八）法律、法规规定的其他影响城市环境卫生的行为。
禁止行为 · 「禁止下列破坏城市公共环境卫生的行为：」
-/
def check_91534527b6ac_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_91534527b6ac_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_91534527b6ac_36 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_91534527b6ac_36, and_assoc]
example : (check_91534527b6ac_36 false false false false false false false false, check_91534527b6ac_36 false false false false false false false true, check_91534527b6ac_36 true false false false false false false false) =
    (false, true, true) := by decide

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文
第四十一条　违反本条例第二十七条第一项规定，使用互联网租赁自行车不按规定停放的，由环境卫生主管部门责令改正；拒不改正的，处五十元以下罚款。
违反本条例第二十七条第二项规定，互联网租赁自行车运营企业不及时回收故障、破损、废弃的车辆，不及时清理乱停放和重点区域内大面积堆压的车辆的，环境卫生主管部门可以约谈企业负责人，责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_23b6aaa64ac6_41 := inBand 1000000 3000000
theorem rule_23b6aaa64ac6_41 (fen : Nat) :
    check_23b6aaa64ac6_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_23b6aaa64ac6_41 999999, check_23b6aaa64ac6_41 1000000, check_23b6aaa64ac6_41 3000000, check_23b6aaa64ac6_41 3000001) =
    (false, true, true, false) := by decide

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文
第四十三条　国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由其上级主管部门、监察机关或者所在单位责令改正，并视情节轻重，对负有责任的领导人员和直接责任人员给予处分或者处理：
（一）对有关设施、场所疏于规划、建设、管理、维护，致使供给严重不足、设施严重残缺或者丧失功能的；
（二）未依法及时受理投诉举报或者未及时调查、处理的；
（三）未依法实施监督管理的；
（四）推进本辖区、本行业文明行为促进工作明显不力的；
（五）其他不履行或者不正确履行职责的行为。
任一情形 · 「国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由其上级主管部门、监察机关或者所在单位责令改正，并视情节轻重，对负有责任的领导人员和直接责任人员给予处分或者处理：」
-/
def check_23b6aaa64ac6_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_23b6aaa64ac6_43 (x1 x2 x3 x4 x5 : Bool) :
    check_23b6aaa64ac6_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_23b6aaa64ac6_43, and_assoc]
example : (check_23b6aaa64ac6_43 false false false false false, check_23b6aaa64ac6_43 false false false false true, check_23b6aaa64ac6_43 true false false false false) =
    (false, true, true) := by decide

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文
第三十七条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_5ddcb8b48d9d_37 := reached 20240701
theorem rule_5ddcb8b48d9d_37 (d : Nat) (h : check_5ddcb8b48d9d_37 d) (later : Nat) (le : d ≤ later) :
    check_5ddcb8b48d9d_37 later := reached_later h le
example : ¬ check_5ddcb8b48d9d_37 20240630 ∧ check_5ddcb8b48d9d_37 20240701 := by
  unfold check_5ddcb8b48d9d_37 reached
  decide

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文
第三十八条　本条例自2018年3月1日起施行。
施行日 · 「本条例自2018年3月1日起施行。」
-/
def check_2973d5493536_38 := reached 20180301
theorem rule_2973d5493536_38 (d : Nat) (h : check_2973d5493536_38 d) (later : Nat) (le : d ≤ later) :
    check_2973d5493536_38 later := reached_later h le
example : ¬ check_2973d5493536_38 20180228 ∧ check_2973d5493536_38 20180301 := by
  unfold check_2973d5493536_38 reached
  decide

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文
第十六条　海洋渔业船舶所有者、经营者或者指定代理人应当向船籍港或船舶所在地公安派出所报备船舶照片、船名船号、吨位、船籍港、作业类型和船主、船上负责人姓名以及联系方式等海洋渔业船舶信息。
未取得《中华人民共和国海员证》或者《船舶服务簿》的出海船员、渔民，应当向船籍港或船舶所在地公安派出所报备姓名、公民身份号码、相片、户籍地址、现住地址、联系方式、紧急联系人以及联系方式等人员信息。
海洋渔业船舶和人员信息发生变更的，应当在变更后七日内，报备变更信息。
日数余量 · 「七日内」
-/
def check_2a5e490a7b2b_16 := remaining .day 7
theorem rule_2a5e490a7b2b_16 (used : Nat) :
    (∃ r : Int, check_2a5e490a7b2b_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_2a5e490a7b2b_16 .day 6, check_2a5e490a7b2b_16 .day 7, check_2a5e490a7b2b_16 .day 8, check_2a5e490a7b2b_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文
第三十六条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_2a5e490a7b2b_36 := reached 20230801
theorem rule_2a5e490a7b2b_36 (d : Nat) (h : check_2a5e490a7b2b_36 d) (later : Nat) (le : d ≤ later) :
    check_2a5e490a7b2b_36 later := reached_later h le
example : ¬ check_2a5e490a7b2b_36 20230731 ∧ check_2a5e490a7b2b_36 20230801 := by
  unfold check_2a5e490a7b2b_36 reached
  decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第十四条　电动自行车所有人应当按照下列规定期限，向居住地公安机关交通管理部门申请注册登记：
（一）本条例施行后购置的电动自行车，自购买之日起三十日内申请注册登记。申请注册登记前，可持有效购车发票或者其他合法来源凭证，临时上道路行驶；
（二）本条例施行前购置的符合强制性国家标准、获得强制性产品认证的电动自行车，自本条例施行之日起九十日内申请注册登记。
日数余量 · 「自购买之日起三十日内」
-/
def check_0e10219e9434_14 := remaining .day 30
theorem rule_0e10219e9434_14 (used : Nat) :
    (∃ r : Int, check_0e10219e9434_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e10219e9434_14 .day 29, check_0e10219e9434_14 .day 30, check_0e10219e9434_14 .day 31, check_0e10219e9434_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第十九条　有下列情形之一的，电动自行车所有人应当在三十日内向原登记机关申请注销登记：
（一）车辆遗失、灭失的；
（二）因质量问题退车的；
（三）车辆损毁或者不再使用的；
（四）车辆迁出本市的；
（五）其他需要注销的情形。
注册登记被依法撤销的，原登记机关应当予以注销。
日数余量 · 「三十日内」
-/
def check_0e10219e9434_19 := remaining .day 30
theorem rule_0e10219e9434_19 (used : Nat) :
    (∃ r : Int, check_0e10219e9434_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0e10219e9434_19 .day 29, check_0e10219e9434_19 .day 30, check_0e10219e9434_19 .day 31, check_0e10219e9434_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第二十四条　驾驶电动自行车，不得有下列行为：
（一）醉酒或者服用国家管制的精神药品、麻醉药品后驾驶；
（二）不按交通信号指示通行、逆向行驶、超速行驶，不服从交通警察指挥或者交通协管人员引导；
（三）进入高速公路、城市快速路；
（四）违反限制通行、禁止通行或者交通管制规定；
（五）牵引动物或者不使用容器搭载动物；
（六）牵引、攀扶车辆或者被其他车辆牵引；
（七）驾驶拼装、改装和加装妨碍交通安全装置的电动自行车上道路行驶；
（八）在道路上学习驾驶电动自行车；
（九）扶身并行、互相追逐或者曲折竞驶；
（十）浏览、使用手持电话或者其他电子通讯设备等妨碍驾驶安全的行为；
（十一）从事道路客运经营活动；
（十二）法律、法规禁止的其他行为。
禁止行为 · 「驾驶电动自行车，不得有下列行为：」
-/
def check_0e10219e9434_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_0e10219e9434_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_0e10219e9434_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_0e10219e9434_24, and_assoc]
example : (check_0e10219e9434_24 false false false false false false false false false false false false, check_0e10219e9434_24 false false false false false false false false false false false true, check_0e10219e9434_24 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第四十二条　违反本条例规定，买卖、伪造、变造电动自行车号牌、行驶证的，由公安机关交通管理部门责令改正，收缴买卖、伪造、变造的号牌、行驶证，处一千元以上两千元以下罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上两千元以下罚款」
-/
def check_0e10219e9434_42 := inBand 100000 200000
theorem rule_0e10219e9434_42 (fen : Nat) :
    check_0e10219e9434_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_0e10219e9434_42 99999, check_0e10219e9434_42 100000, check_0e10219e9434_42 200000, check_0e10219e9434_42 200001) =
    (false, true, true, false) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第四十三条　单位或者个人违反本条例规定，在建筑物首层门厅、共用走道、楼梯间、疏散通道、安全出口等共用部位停放电动自行车或者为电动自行车充电的，由消防救援机构或者公安派出所责令改正，由消防救援机构对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_0e10219e9434_43 := inBand 500000 5000000
theorem rule_0e10219e9434_43 (fen : Nat) :
    check_0e10219e9434_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0e10219e9434_43 499999, check_0e10219e9434_43 500000, check_0e10219e9434_43 5000000, check_0e10219e9434_43 5000001) =
    (false, true, true, false) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第四十五条　本条例施行之前购置的不符合强制性国家标准的电动自行车，其所有人应当自本条例施行之日起九十日内向公安机关交通管理部门申请过渡期登记，由公安机关交通管理部门参照本条例第十五条、第十六条的规定办理临时登记，并发放临时通行标识。
过渡期限为三年，自本条例施行之日起算。期满后临时通行标识失效，不得上道路行驶。
日数余量 · 「自本条例施行之日起九十日内」
-/
def check_0e10219e9434_45 := remaining .day 90
theorem rule_0e10219e9434_45 (used : Nat) :
    (∃ r : Int, check_0e10219e9434_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_0e10219e9434_45 .day 89, check_0e10219e9434_45 .day 90, check_0e10219e9434_45 .day 91, check_0e10219e9434_45 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第四十六条　本条例自2022年9月1日起施行。
施行日 · 「本条例自2022年9月1日起施行。」
-/
def check_0e10219e9434_46 := reached 20220901
theorem rule_0e10219e9434_46 (d : Nat) (h : check_0e10219e9434_46 d) (later : Nat) (le : d ≤ later) :
    check_0e10219e9434_46 later := reached_later h le
example : ¬ check_0e10219e9434_46 20220831 ∧ check_0e10219e9434_46 20220901 := by
  unfold check_0e10219e9434_46 reached
  decide

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文
第三十一条　违反本条例第十三条第一款规定，在禁养区内建设畜禽养殖场的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。在饮用水水源保护区建设畜禽养殖场的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
违反本条例第十三条第一款规定，在禁养区内以养殖专业户的形式从事畜禽养殖活动的，由生态环境主管部门责令限期改正；逾期拒不改正的，处五千元以上三万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。
违反本条例第十三条第二款规定，在限养区内新建、扩建或者改建畜禽养殖场导致污染物排放量增加的，由生态环境主管部门责令限期改正；逾期拒不改正的，处三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_52fbd9d273eb_31 := inBand 3000000 10000000
theorem rule_52fbd9d273eb_31 (fen : Nat) :
    check_52fbd9d273eb_31 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_52fbd9d273eb_31 2999999, check_52fbd9d273eb_31 3000000, check_52fbd9d273eb_31 10000000, check_52fbd9d273eb_31 10000001) =
    (false, true, true, false) := by decide

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文
第三十二条　违反本条例第十七条、第二十一条规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，限期采取措施消除污染，依照《中华人民共和国生态环境法典》等有关法律、法规规定予以处罚：
（一）向环境直接排放未经处理的畜禽养殖废弃物的；
（二）未依法取得排污许可证排放畜禽养殖废弃物的；
（三）超过污染物排放标准或者超过重点污染物排放总量控制指标排放畜禽养殖废弃物的；
（四）通过私设暗管、渗井、渗坑、裂隙、溶洞，篡改或者伪造监测数据或者不正常运行污染防治配套设施等逃避监管的方式违法排放畜禽养殖污染物的；
（五）粪肥用量超出土地消纳能力，造成环境污染的。
任一情形 · 「违反本条例第十七条、第二十一条规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，限期采取措施消除污染，依照《中华人民共和国生态环境法典》等有关法律、法规规定予以处罚：」
-/
def check_52fbd9d273eb_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_52fbd9d273eb_32 (x1 x2 x3 x4 x5 : Bool) :
    check_52fbd9d273eb_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_52fbd9d273eb_32, and_assoc]
example : (check_52fbd9d273eb_32 false false false false false, check_52fbd9d273eb_32 false false false false true, check_52fbd9d273eb_32 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
