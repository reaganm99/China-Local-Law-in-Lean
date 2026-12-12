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

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文
第三十六条　违反本条例规定，有下列行为之一的单位或者个人，依照本条例行使监督管理权的部门应当责令其停止或者改正违法行为，并给予警告；情节严重的，处五百元以上五千元以下罚款：
（一）进入核心区从事与保护区保护和管理无关行为的；
（二）未经批准进入核心区从事科学研究观测、调查活动的；
（三）未经批准进入缓冲区从事科学研究、教学实习或者标本采集等活动，或者经批准进入缓冲区但未按照有关要求从事此类活动的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_6c24c17b7428_36 := inBand 50000 500000
theorem rule_6c24c17b7428_36 (fen : Nat) :
    check_6c24c17b7428_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6c24c17b7428_36 49999, check_6c24c17b7428_36 50000, check_6c24c17b7428_36 500000, check_6c24c17b7428_36 500001) =
    (false, true, true, false) := by decide

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文
第三十七条　违反本条例规定，依照本条例行使监督管理权的部门按照下列规定予以处罚；构成犯罪的，依法移送司法机关追究刑事责任：
（一）经营水上餐饮以及在湿地洲滩越野、野营、野炊等破坏保护区生态环境的，没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对保护区造成破坏的，可以处以三百元以上一万元以下的罚款；
（二）以损害受保护野生植物物种再生能力或者受保护野生动物的主要生息繁衍场所的方式进行植物采集的，责令停止危害行为；非法采集国家重点保护野生植物的，没收所采集的野生植物和违法所得，可以并处违法所得十倍以下的罚款；
（三）候鸟越冬、越夏期，在候鸟主要栖息地捕鱼，捡拾鸟蛋、雏鸟，捣毁鸟巢，以鸣笛、轰赶方式惊吓鸟类等危及鸟类生存、繁衍的，责令停止危害行为；情节严重的，可以处一千元以上一万元以下罚款；
（四）破坏受保护野生动物的主要生息繁衍场所的，责令停止破坏行为，限期恢复原状，并按照恢复原状所需费用一倍以上三倍以下的标准处以罚款；
（五）非法采集、出售、收购、运输国家或者本省重点保护野生动植物及其制品的，没收实物和违法所得，并处相当于实物价值十倍以下的罚款；
（六）破坏或者擅自移动保护区界碑、界标、宣传警示标牌、相关管护设施或者科研设备的，处五百元以上五千元以下罚款。
前款规定限期恢复原状，当事人拒不恢复或者恢复不符合国家有关规定的，有关部门可以指定有能力的单位代为恢复，所需费用由当事人承担。
罚款区间 · 「三百元以上一万元以下的罚款」
-/
def check_6c24c17b7428_37 := inBand 30000 1000000
theorem rule_6c24c17b7428_37 (fen : Nat) :
    check_6c24c17b7428_37 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (check_6c24c17b7428_37 29999, check_6c24c17b7428_37 30000, check_6c24c17b7428_37 1000000, check_6c24c17b7428_37 1000001) =
    (false, true, true, false) := by decide

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文
第四十一条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_6c24c17b7428_41 := reached 20190301
theorem rule_6c24c17b7428_41 (d : Nat) (h : check_6c24c17b7428_41 d) (later : Nat) (le : d ≤ later) :
    check_6c24c17b7428_41 later := reached_later h le
example : ¬ check_6c24c17b7428_41 20190228 ∧ check_6c24c17b7428_41 20190301 := by
  unfold check_6c24c17b7428_41 reached
  decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文
第三十六条　报请批准的地方性法规在省人民代表大会常务委员会批准后三十日内，由市人民代表大会常务委员会发布公告予以公布。
地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，应当由市人民代表大会常务委员会发布公告予以公布。
地方性法规公布之日起十日内，市人民代表大会常务委员会应当将有关地方性法规标准文本和公告等书面报送省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_0cdb35d78054_36 := remaining .day 30
theorem rule_0cdb35d78054_36 (used : Nat) :
    (∃ r : Int, check_0cdb35d78054_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0cdb35d78054_36 .day 29, check_0cdb35d78054_36 .day 30, check_0cdb35d78054_36 .day 31, check_0cdb35d78054_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文
第三十九条　法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过。法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_0cdb35d78054_39 := remaining .day 30
theorem rule_0cdb35d78054_39 (used : Nat) :
    (∃ r : Int, check_0cdb35d78054_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0cdb35d78054_39 .day 29, check_0cdb35d78054_39 .day 30, check_0cdb35d78054_39 .day 31, check_0cdb35d78054_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文
第十三条　物业服务人有下列行为之一的，按照下列规定处罚：
（一）违反本规定第六条第一项至第三项，未按要求公示或者备案相关信息的，由住房和城乡建设部门，街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，由住房和城乡建设部门按照法律、法规及相关规定纳入物业服务信用评价，城市管理和综合执法部门处五千元以上二万元以下罚款；
（二）违反本规定第六条第四项，物业服务合同终止后拒不退出住宅物业管理区域的，由住房和城乡建设部门按照法律、法规及相关规定纳入物业服务信用评价，采取失信惩戒措施；违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任；
（三）违反本规定第七条第一款，未提供质价相符服务的，由住房和城乡建设部门责令限期改正；逾期不改正的，按照法律、法规及相关规定纳入物业服务信用评价，采取失信惩戒措施。
违反本规定的其他行为，法律、法规已有处罚规定的，从其规定。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_a526aa6d5d14_13 := inBand 500000 2000000
theorem rule_a526aa6d5d14_13 (fen : Nat) :
    check_a526aa6d5d14_13 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_a526aa6d5d14_13 499999, check_a526aa6d5d14_13 500000, check_a526aa6d5d14_13 2000000, check_a526aa6d5d14_13 2000001) =
    (false, true, true, false) := by decide

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文
第十五条　本规定自2025年7月1日起施行。
施行日 · 「本规定自2025年7月1日起施行。」
-/
def check_a526aa6d5d14_15 := reached 20250701
theorem rule_a526aa6d5d14_15 (d : Nat) (h : check_a526aa6d5d14_15 d) (later : Nat) (le : d ≤ later) :
    check_a526aa6d5d14_15 later := reached_later h le
example : ¬ check_a526aa6d5d14_15 20250630 ∧ check_a526aa6d5d14_15 20250701 := by
  unfold check_a526aa6d5d14_15 reached
  decide

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文
第五条　养犬人应当在以下时限内，为犬只接种狂犬病疫苗，取得免疫证明：
（一）幼犬自出生满三个月之日起三十日内；
（二）已经免疫的犬只在免疫间隔期满前。
动物诊疗机构应当如实记录免疫接种信息，并报农业农村部门备案。
日数余量 · 「自出生满三个月之日起三十日内」
-/
def check_76c4aca612f7_5 := remaining .day 30
theorem rule_76c4aca612f7_5 (used : Nat) :
    (∃ r : Int, check_76c4aca612f7_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_76c4aca612f7_5 .day 29, check_76c4aca612f7_5 .day 30, check_76c4aca612f7_5 .day 31, check_76c4aca612f7_5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文
第七条　重点管理区内实行养犬登记制度。养犬人应当自取得犬只初次免疫证明之日起十日内向公安机关申请养犬登记，取得养犬登记证。养犬人条件由市级公安机关规定并向社会公布。
养犬信息变更、犬只死亡或者送交收容的，养犬人应当自相关情形发生之日起十日内向公安机关申请办理变更或者注销手续。
公安机关应当向社会公布养犬登记办理场所，通过政务服务平台等形式为养犬人办理养犬登记、变更、注销等手续提供便利。
重点管理区内养犬人应当为犬只配备智能犬牌，植入电子标识或者录入生物特征识别信息。
日数余量 · 「自取得犬只初次免疫证明之日起十日内」
-/
def check_76c4aca612f7_7 := remaining .day 10
theorem rule_76c4aca612f7_7 (used : Nat) :
    (∃ r : Int, check_76c4aca612f7_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_76c4aca612f7_7 .day 9, check_76c4aca612f7_7 .day 10, check_76c4aca612f7_7 .day 11, check_76c4aca612f7_7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文
第十五条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_76c4aca612f7_15 := reached 20241201
theorem rule_76c4aca612f7_15 (d : Nat) (h : check_76c4aca612f7_15 d) (later : Nat) (le : d ≤ later) :
    check_76c4aca612f7_15 later := reached_later h le
example : ¬ check_76c4aca612f7_15 20241130 ∧ check_76c4aca612f7_15 20241201 := by
  unfold check_76c4aca612f7_15 reached
  decide

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文
第十五条　有下列情形之一的，村民住房建设申请不予批准：
（一）不符合国土空间规划和村庄规划的；
（二）申请建房的宅基地存在权属争议的；
（三）原有住房被征收已得到住房安置的；
（四）出卖、出租、赠与住宅后，再申请宅基地的；
（五）将现有住房改作非生活居住用房的；
（六）有违法住房建设行为未处理结案的；
（七）不符合用地和建设规划的其他情形。
任一情形 · 「有下列情形之一的，村民住房建设申请不予批准：」
-/
def check_381442d90b91_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_381442d90b91_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_381442d90b91_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_381442d90b91_15, and_assoc]
example : (check_381442d90b91_15 false false false false false false false, check_381442d90b91_15 false false false false false false true, check_381442d90b91_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文
第十六条　村民住房建设应当按下列程序办理审批手续：
（一）建房申请人向户口所在地村民委员会提交申请。经村民委员会审核符合建房条件的，由村民委员会负责张榜公示，公示期为七日。公示期满无异议的，经村民委员会签署意见后由建房申请人向乡镇人民政府提交申请；
（二）乡镇人民政府接受申请后，应当及时组织现场选址踏勘，经审核符合批准条件的，在接受申请后二十个工作日内核发乡村建设规划许可证；不符合批准条件的，退回申请材料，并书面告知不予批准的理由。
申请占用农用地和未利用地建房的，应当依法办理土地转用审批手续。
工作日数余量 · 「二十个工作日内」
-/
def check_381442d90b91_16 := remaining .workday 20
theorem rule_381442d90b91_16 (used : Nat) :
    (∃ r : Int, check_381442d90b91_16 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_381442d90b91_16 .workday 19, check_381442d90b91_16 .workday 20, check_381442d90b91_16 .workday 21, check_381442d90b91_16 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文
第十八条　乡镇人民政府应当在核发乡村建设规划许可证后五个工作日内，组织有关人员到现场定位放线，实地确认宅基地内建筑物的平面位置、层数和风貌，设立村民新建房屋施工公示牌，并根据建设施工进度组织验线。
工作日数余量 · 「五个工作日内」
-/
def check_381442d90b91_18 := remaining .workday 5
theorem rule_381442d90b91_18 (used : Nat) :
    (∃ r : Int, check_381442d90b91_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_381442d90b91_18 .workday 4, check_381442d90b91_18 .workday 5, check_381442d90b91_18 .workday 6, check_381442d90b91_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文
第二十一条　乡镇人民政府应当在收到村民住房竣工验收申请后五个工作日内进行宅基地用地和建设规划核实。未经核实或者经核实不符合的，不得办理权属登记。
工作日数余量 · 「五个工作日内」
-/
def check_381442d90b91_21 := remaining .workday 5
theorem rule_381442d90b91_21 (used : Nat) :
    (∃ r : Int, check_381442d90b91_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_381442d90b91_21 .workday 4, check_381442d90b91_21 .workday 5, check_381442d90b91_21 .workday 6, check_381442d90b91_21 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文
第二十八条　县（市、区）人民政府有关部门和乡镇人民政府有下列情形之一的依法追究责任；相关工作人员有下列情形之一的依法给予处分，构成犯罪的，依法追究刑事责任：
（一）未依法组织编制、审批、修订村庄规划的；
（二）未依法进行建设规划审批和用地审批的；
（三）未按照本条例规定进行定位放线、验线、宅基地用地和建设规划核实的；
（四）对村民住房建设违法行为巡查不到位、制止查处不力的；
（五）在村民住房建设管理工作中有玩忽职守、滥用职权、徇私舞弊等失职渎职行为的。
任一情形 · 「相关工作人员有下列情形之一的依法给予处分，构成犯罪的，依法追究刑事责任：」
-/
def check_381442d90b91_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_381442d90b91_28 (x1 x2 x3 x4 x5 : Bool) :
    check_381442d90b91_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_381442d90b91_28, and_assoc]
example : (check_381442d90b91_28 false false false false false, check_381442d90b91_28 false false false false true, check_381442d90b91_28 true false false false false) =
    (false, true, true) := by decide

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文
第三十条　村民未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由市、县（市、区）人民政府自然资源和规划部门或者乡镇人民政府责令停止建设，限期改正，当事人应当自接到停止建设通知书之日起立即停止建设，并在十五日内采取改正措施，消除对规划实施的影响；对逾期不改正或者无法采取改正措施消除影响的，可以责令限期拆除。
日数余量 · 「十五日内」
-/
def check_381442d90b91_30 := remaining .day 15
theorem rule_381442d90b91_30 (used : Nat) :
    (∃ r : Int, check_381442d90b91_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_381442d90b91_30 .day 14, check_381442d90b91_30 .day 15, check_381442d90b91_30 .day 16, check_381442d90b91_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文
第三十条　违反本条例第二十二条规定，危及地下管线安全或者妨碍地下管线正常使用的，由城市管理和综合执法部门责令限期改正、恢复原状或者采取其他补救措施；逾期未改正的，对单位处二万元以上十万元以下的罚款，对个人处五千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_3e4fb5724ef6_30 := inBand 2000000 10000000
theorem rule_3e4fb5724ef6_30 (fen : Nat) :
    check_3e4fb5724ef6_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3e4fb5724ef6_30 1999999, check_3e4fb5724ef6_30 2000000, check_3e4fb5724ef6_30 10000000, check_3e4fb5724ef6_30 10000001) =
    (false, true, true, false) := by decide

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文
第三十一条　违反本条例第二十三条规定，地下管线权属单位未按照规定拆除废弃管线或者进行无害化处理的，由管线行业主管部门责令限期改正；逾期未改正的，城市管理和综合执法部门可以处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_3e4fb5724ef6_31 := inBand 2000000 10000000
theorem rule_3e4fb5724ef6_31 (fen : Nat) :
    check_3e4fb5724ef6_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3e4fb5724ef6_31 1999999, check_3e4fb5724ef6_31 2000000, check_3e4fb5724ef6_31 10000000, check_3e4fb5724ef6_31 10000001) =
    (false, true, true, false) := by decide

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文
第三十二条　违反本条例第二十六条规定，未按照规定移交、报送地下管线数据档案资料的，由住房和城乡建设部门责令限期改正；逾期未改正的，城市管理和综合执法部门可以处二万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_3e4fb5724ef6_32 := inBand 2000000 5000000
theorem rule_3e4fb5724ef6_32 (fen : Nat) :
    check_3e4fb5724ef6_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_3e4fb5724ef6_32 1999999, check_3e4fb5724ef6_32 2000000, check_3e4fb5724ef6_32 5000000, check_3e4fb5724ef6_32 5000001) =
    (false, true, true, false) := by decide

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文
第二十六条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_aa3aadd37932_26 := reached 20240301
theorem rule_aa3aadd37932_26 (d : Nat) (h : check_aa3aadd37932_26 d) (later : Nat) (le : d ≤ later) :
    check_aa3aadd37932_26 later := reached_later h le
example : ¬ check_aa3aadd37932_26 20240229 ∧ check_aa3aadd37932_26 20240301 := by
  unfold check_aa3aadd37932_26 reached
  decide

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文
第三十条　违反本条例规定，由住房和城乡建设主管部门按照下列规定处理：
（一）违反本条例第十六条规定，未履行扬尘污染监理责任的，责令改正，并处三千元以上一万元以下罚款。
（二）违反本条例第十八条、第二十条规定，未落实工程施工扬尘污染防治要求的，责令改正，并处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
（三）违反本条例第十九条规定，未落实装饰装修工程施工扬尘污染防治要求的，责令改正，并处二千元以上二万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_0aa6eda68f80_30 := inBand 300000 1000000
theorem rule_0aa6eda68f80_30 (fen : Nat) :
    check_0aa6eda68f80_30 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_0aa6eda68f80_30 299999, check_0aa6eda68f80_30 300000, check_0aa6eda68f80_30 1000000, check_0aa6eda68f80_30 1000001) =
    (false, true, true, false) := by decide

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文
第三十一条　违反本条例规定，由城市管理主管部门按照下列规定处理：
（一）违反本条例第二十二条第一项至第四项规定，未落实园林绿化施工扬尘污染防治要求的，责令改正，并处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
（二）违反本条例第二十三条第一款第五项规定，造成扬尘污染的，限期清理或者采取其他补救措施，并可处一百元以上一千元以下罚款。
（三）违反本条例第二十四条规定，未落实运输散装、流体物料扬尘污染防治要求的，责令改正，并处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0aa6eda68f80_31 := inBand 1000000 10000000
theorem rule_0aa6eda68f80_31 (fen : Nat) :
    check_0aa6eda68f80_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0aa6eda68f80_31 999999, check_0aa6eda68f80_31 1000000, check_0aa6eda68f80_31 10000000, check_0aa6eda68f80_31 10000001) =
    (false, true, true, false) := by decide

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文
第三十三条　违反本条例第十七条第二项至第八项、第二十一条、第二十三条第一款第一项至第四项和第二款规定，未落实扬尘污染防治要求的，由相关主管部门根据职责责令改正，并处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0aa6eda68f80_33 := inBand 1000000 10000000
theorem rule_0aa6eda68f80_33 (fen : Nat) :
    check_0aa6eda68f80_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0aa6eda68f80_33 999999, check_0aa6eda68f80_33 1000000, check_0aa6eda68f80_33 10000000, check_0aa6eda68f80_33 10000001) =
    (false, true, true, false) := by decide

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文
第三十四条　违反本条例规定，企业事业单位或其他生产经营者有下列行为之一，受到罚款处罚，被责令改正后，拒不改正的，依法作出处罚决定的主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）未设置硬质围挡，或者未采取覆盖、分段作业、择时施工、洒水防尘、冲洗地面和车辆等有效防尘降尘措施的；建筑土方、工程渣土、建筑垃圾未及时清运或者未采用密闭式防尘网遮盖的；
（二）未对暂时不能开工的建设用地的裸露泥地进行覆盖或者未对超过三个月不能开工的建设用地的裸露泥地进行绿化、铺装或者遮盖的；
（三）未密闭煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等易产生扬尘的物料，或者对不能密闭的易产生扬尘的物料，未设置不低于堆放物高度的严密围挡，或者未采取有效覆盖措施防治扬尘污染的。
任一情形 · 「违反本条例规定，企业事业单位或其他生产经营者有下列行为之一，受到罚款处罚，被责令改正后，拒不改正的，依法作出处罚决定的主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：」
-/
def check_0aa6eda68f80_34 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0aa6eda68f80_34 (x1 x2 x3 : Bool) :
    check_0aa6eda68f80_34 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0aa6eda68f80_34, and_assoc]
example : (check_0aa6eda68f80_34 false false false, check_0aa6eda68f80_34 false false true, check_0aa6eda68f80_34 true false false) =
    (false, true, true) := by decide

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文
第二十七条　违反本条例第十一条规定，占用、堵塞和封闭安全出口、疏散通道、消防车通道的，由消防救援机构或者市人民政府确定的行政执法部门按照各自职责责令改正，对单位处以五千元以上五万元以下的罚款，对个人处以警告或者五百元以下的罚款。
上述违法行为经责令改正拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b11a3c6d4e53_27 := inBand 500000 5000000
theorem rule_b11a3c6d4e53_27 (fen : Nat) :
    check_b11a3c6d4e53_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b11a3c6d4e53_27 499999, check_b11a3c6d4e53_27 500000, check_b11a3c6d4e53_27 5000000, check_b11a3c6d4e53_27 5000001) =
    (false, true, true, false) := by decide

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文
第二十八条　违反本条例第十一条规定，未经批准在街道两侧和公共场地区域堆放物料，搭建建（构）筑物或者其他设施，影响市容的，由城市管理综合执法部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可处以一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_b11a3c6d4e53_28 := inBand 10000 100000
theorem rule_b11a3c6d4e53_28 (fen : Nat) :
    check_b11a3c6d4e53_28 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_b11a3c6d4e53_28 9999, check_b11a3c6d4e53_28 10000, check_b11a3c6d4e53_28 100000, check_b11a3c6d4e53_28 100001) =
    (false, true, true, false) := by decide

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文
第二十九条　违反本条例第十一条规定，携带犬只外出时未使用犬链牵引、未自觉清理宠物户外粪便或者携带犬只到公共汽车或者到学校、医院、体育场馆等公共场所，给他人造成影响的，由公安机关处以警告；警告后拒不改正的，处二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_b11a3c6d4e53_29 := inBand 20000 50000
theorem rule_b11a3c6d4e53_29 (fen : Nat) :
    check_b11a3c6d4e53_29 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_b11a3c6d4e53_29 19999, check_b11a3c6d4e53_29 20000, check_b11a3c6d4e53_29 50000, check_b11a3c6d4e53_29 50001) =
    (false, true, true, false) := by decide

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文
第三十条　违反本条例第十二条规定，有下列行为之一的，由城市管理和综合执法部门处以警告并责令当场清理，拒不清理的，处以五元以上一百元以下的罚款。
（一）随地吐痰、便溺；
（二）乱扔果皮纸屑、烟头等废弃物；
（三）擅自在建（构）筑物、设备设施及树木上张贴、涂写、刻画和张挂物品；
（四）在市区抛撒、焚烧冥纸、遗物和其他丧葬祭奠物品。
罚款区间 · 「五元以上一百元以下的罚款」
-/
def check_b11a3c6d4e53_30 := inBand 500 10000
theorem rule_b11a3c6d4e53_30 (fen : Nat) :
    check_b11a3c6d4e53_30 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 9500 :=
  offset_iff 500 10000 fen (by decide)
example : (check_b11a3c6d4e53_30 499, check_b11a3c6d4e53_30 500, check_b11a3c6d4e53_30 10000, check_b11a3c6d4e53_30 10001) =
    (false, true, true, false) := by decide

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文
第三十三条　违反本条例第十三条规定，乱穿马路、闯红灯、翻越隔离栏或者在道路上兜售小商品，散发小卡片、小广告的，由公安机关交通管理部门处以警告，并可处五元以上五十元以下的罚款。
罚款区间 · 「五元以上五十元以下的罚款」
-/
def check_b11a3c6d4e53_33 := inBand 500 5000
theorem rule_b11a3c6d4e53_33 (fen : Nat) :
    check_b11a3c6d4e53_33 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_b11a3c6d4e53_33 499, check_b11a3c6d4e53_33 500, check_b11a3c6d4e53_33 5000, check_b11a3c6d4e53_33 5001) =
    (false, true, true, false) := by decide

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文
第三十五条　违反本条例第十四条规定，在市、县（市、区）人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤提供场地的，由市、县（市、区）人民政府确定的行政执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下的罚款。
罚款区间 · 「五百元以上二万元以下的罚款」
-/
def check_b11a3c6d4e53_35 := inBand 50000 2000000
theorem rule_b11a3c6d4e53_35 (fen : Nat) :
    check_b11a3c6d4e53_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_b11a3c6d4e53_35 49999, check_b11a3c6d4e53_35 50000, check_b11a3c6d4e53_35 2000000, check_b11a3c6d4e53_35 2000001) =
    (false, true, true, false) := by decide

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文
第三十六条　违反本条例第十四条规定，在市、县（市、区）人民政府禁止的时段和区域焚烧秸秆、落叶、垃圾等产生烟尘污染和刺激性气味的物质的，由市、县（市、区）人民政府确定的行政执法部门责令改正，并可处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_b11a3c6d4e53_36 := inBand 50000 200000
theorem rule_b11a3c6d4e53_36 (fen : Nat) :
    check_b11a3c6d4e53_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b11a3c6d4e53_36 49999, check_b11a3c6d4e53_36 50000, check_b11a3c6d4e53_36 200000, check_b11a3c6d4e53_36 200001) =
    (false, true, true, false) := by decide

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文
第三十九条　违反本条例第三十一条规定，擅自设置地桩、地锁等障碍物的，由城市管理主管部门或者公安机关交通管理部门,依照各自管理权限，责令停止违法行为，限期恢复原状，逾期未恢复的处以每车位五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_32942594e3c1_39 := inBand 50000 100000
theorem rule_32942594e3c1_39 (fen : Nat) :
    check_32942594e3c1_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_32942594e3c1_39 49999, check_32942594e3c1_39 50000, check_32942594e3c1_39 100000, check_32942594e3c1_39 100001) =
    (false, true, true, false) := by decide

/- 《岳阳市樟树港辣椒保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c
原文
第十五条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_fffe3d2c5382_15 := reached 20260301
theorem rule_fffe3d2c5382_15 (d : Nat) (h : check_fffe3d2c5382_15 d) (later : Nat) (le : d ≤ later) :
    check_fffe3d2c5382_15 later := reached_later h le
example : ¬ check_fffe3d2c5382_15 20260228 ∧ check_fffe3d2c5382_15 20260301 := by
  unfold check_fffe3d2c5382_15 reached
  decide

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文
第十条　在铁山水库饮用水水源保护区内，除执行《中华人民共和国水污染防治法》《中华人民共和国水法》《湖南省饮用水水源保护条例》等法律法规的相关禁止性规定外，一级保护区、二级保护区范围禁止下列行为：
（一）从事经营性餐饮；
（二）围拦库湾、分割水面；
（三）非渡轮、工作船舶等航行；
（四）采石、挖砂、取土、葬坟；
（五）新建、改建、扩建房屋；
（六）其他可能污染铁山水库水体的行为。
禁止行为 · 「在铁山水库饮用水水源保护区内，除执行《中华人民共和国水污染防治法》《中华人民共和国水法》《湖南省饮用水水源保护条例》等法律法规的相关禁止性规定外，一级保护区、二级保护区范围禁止下列行为：」
-/
def check_827314f744c9_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_827314f744c9_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_827314f744c9_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_827314f744c9_10, and_assoc]
example : (check_827314f744c9_10 false false false false false false, check_827314f744c9_10 false false false false false true, check_827314f744c9_10 true false false false false false) =
    (false, true, true) := by decide

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文
第十七条　违反本条例第八条规定，擅自移动、占用、损毁地理界标、警示标志、水源保护宣传牌的，责令停止违法行为；情节严重的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_827314f744c9_17 := inBand 100000 500000
theorem rule_827314f744c9_17 (fen : Nat) :
    check_827314f744c9_17 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_827314f744c9_17 99999, check_827314f744c9_17 100000, check_827314f744c9_17 500000, check_827314f744c9_17 500001) =
    (false, true, true, false) := by decide

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文
第十八条　违反本条例第十条第一项规定，从事经营性餐饮的，责令停业，处二万元以上十万元以下罚款；拒不停业的，并处没收专门用于经营餐饮业的设施、工具等财物。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_827314f744c9_18 := inBand 2000000 10000000
theorem rule_827314f744c9_18 (fen : Nat) :
    check_827314f744c9_18 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_827314f744c9_18 1999999, check_827314f744c9_18 2000000, check_827314f744c9_18 10000000, check_827314f744c9_18 10000001) =
    (false, true, true, false) := by decide

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文
第二十二条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_827314f744c9_22 := reached 20231201
theorem rule_827314f744c9_22 (d : Nat) (h : check_827314f744c9_22 d) (later : Nat) (le : d ≤ later) :
    check_827314f744c9_22 later := reached_later h le
example : ¬ check_827314f744c9_22 20231130 ∧ check_827314f744c9_22 20231201 := by
  unfold check_827314f744c9_22 reached
  decide

end LocalLaw.Supplement
