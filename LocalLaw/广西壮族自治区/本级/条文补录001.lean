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

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文
第十七条　单位和个人应当自觉维护乡村环境卫生，不得有下列行为：
（一）在公共场所、公路、乡村道路、田间倾倒渣土、垃圾，排放污水，堆放杂物，丢弃农药、化肥包装物和农业废弃物、畜禽尸体；
（二）在公共场所、公路、乡村道路堆存粪便；
（三）在公路、乡村道路晾晒谷物、秸秆等物品；
（四）向沟渠、池塘、河流、湖泊、水库、海洋等水体直接排放畜禽养殖粪便、污水，丢弃畜禽尸体，倾倒垃圾和其他废弃物；
（五）在人民政府划定的禁烧区域露天焚烧秸秆、落叶等产生烟尘污染的物质；
（六）其他影响乡村环境卫生的行为。
禁止行为 · 「单位和个人应当自觉维护乡村环境卫生，不得有下列行为：」
-/
def check_72bb4eca39cd_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_72bb4eca39cd_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_72bb4eca39cd_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_72bb4eca39cd_17, and_assoc]
example : (check_72bb4eca39cd_17 false false false false false false, check_72bb4eca39cd_17 false false false false false true, check_72bb4eca39cd_17 true false false false false false) =
    (false, true, true) := by decide

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文
第四十条　违反本条例第十七条第一项、第二项、第三项、第六项规定，有下列行为之一的，由乡镇人民政府或者其委托的乡镇综合执法机构给予警告，并责令限期改正；逾期未改正的，对单位处五十元以上五百元以下罚款，对个人处五十元以下罚款；多次有下列行为之一的，对单位处五百元以上五千元以下罚款，对个人处五十元以上二百元以下罚款：
（一）在公共场所、公路、乡村道路、田间倾倒渣土、垃圾，排放污水，堆放杂物，丢弃农药、化肥包装物和农业废弃物、畜禽尸体的；
（二）在公共场所、公路、乡村道路堆存粪便的；
（三）在公路、乡村道路晾晒谷物、秸秆等物品的；
（四）有其他影响乡村环境卫生行为的。
有前款规定的行为，在公路倾倒渣土、垃圾，排放污水，堆放杂物，丢弃农药、化肥包装物和农业废弃物、畜禽尸体，堆存粪便，晾晒谷物、秸秆等物品，造成公路路面损坏、污染或者影响公路畅通的，依照《中华人民共和国公路法》的规定予以处罚。
违反本条例第十七条第四项规定，向沟渠、池塘、河流、湖泊、水库、海洋等水体直接排放畜禽养殖粪便、污水，丢弃畜禽尸体，倾倒垃圾和其他废弃物的，依照《中华人民共和国水污染防治法》《中华人民共和国海洋环境保护法》的规定予以处罚。
违反本条例第十七条第五项规定，在人民政府划定的禁烧区域露天焚烧秸秆、落叶等产生烟尘污染的物质的，依照《中华人民共和国大气污染防治法》的规定予以处罚。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_72bb4eca39cd_40 := inBand 5000 50000
theorem rule_72bb4eca39cd_40 (fen : Nat) :
    check_72bb4eca39cd_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_72bb4eca39cd_40 4999, check_72bb4eca39cd_40 5000, check_72bb4eca39cd_40 50000, check_72bb4eca39cd_40 50001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文
第四十一条　违反本条例第十九条第三款规定，在非指定地点倾倒、抛撒或者堆放建筑垃圾的，由乡镇人民政府或者其委托的乡镇综合执法机构责令限期改正；逾期未改正的，对单位处一千元以上一万元以下罚款，对个人处二十元以上二百元以下罚款；情节严重的，对单位处一万元以上五万元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_72bb4eca39cd_41 := inBand 100000 1000000
theorem rule_72bb4eca39cd_41 (fen : Nat) :
    check_72bb4eca39cd_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_72bb4eca39cd_41 99999, check_72bb4eca39cd_41 100000, check_72bb4eca39cd_41 1000000, check_72bb4eca39cd_41 1000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文
第三十一条　违反本条例第二十一条第二款第一项规定，在平陆运河航道内通行排筏的，由海事管理机构责令停止通行；拒不停止的，处二百元以上二千元以下罚款；情节严重的，处二千元以上二万元以下罚款。
违反本条例第二十一条第二款第二项、第四项规定，在平陆运河航道内进行船舶试航、过驳作业、水上流动加油的，或者设置浮船坞等浮动设施的，由海事管理机构责令停止航行或者作业，处五千元以上五万元以下罚款。
违反本条例第二十一条第二款第三项规定，在平陆运河航道内船舶违反通航规定掉头的，由海事管理机构责令改正，处一千元以上一万元以下罚款；情节严重的，对责任船员给予暂扣适任证书或者其他适任证件三个月至六个月直至吊销适任证书或者其他适任证件的处罚。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_f953ef1d4022_31 := inBand 20000 200000
theorem rule_f953ef1d4022_31 (fen : Nat) :
    check_f953ef1d4022_31 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_f953ef1d4022_31 19999, check_f953ef1d4022_31 20000, check_f953ef1d4022_31 200000, check_f953ef1d4022_31 200001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文
第三十二条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_f953ef1d4022_32 := reached 20250501
theorem rule_f953ef1d4022_32 (d : Nat) (h : check_f953ef1d4022_32 d) (later : Nat) (le : d ≤ later) :
    check_f953ef1d4022_32 later := reached_later h le
example : ¬ check_f953ef1d4022_32 20250430 ∧ check_f953ef1d4022_32 20250501 := by
  unfold check_f953ef1d4022_32 reached
  decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第七十三条　违反本条例第十八条规定，实行排污许可管理的企业事业单位和其他生产经营者未按照规定对所排放的水污染物进行自行监测、未建立监测数据台账，或者保存原始监测记录少于三年的，由生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_3d2ad24e5d8b_73 := inBand 2000000 20000000
theorem rule_3d2ad24e5d8b_73 (fen : Nat) :
    check_3d2ad24e5d8b_73 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_3d2ad24e5d8b_73 1999999, check_3d2ad24e5d8b_73 2000000, check_3d2ad24e5d8b_73 20000000, check_3d2ad24e5d8b_73 20000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第七十四条　违反本条例第二十八条规定，按照环境影响评价文件和审批意见的要求需要进行初期雨水收集的化工、电镀等企业事业单位和其他生产经营者，未将初期雨水收集处理达标而直接排放的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停产、停业。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_3d2ad24e5d8b_74 := inBand 2000000 20000000
theorem rule_3d2ad24e5d8b_74 (fen : Nat) :
    check_3d2ad24e5d8b_74 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_3d2ad24e5d8b_74 1999999, check_3d2ad24e5d8b_74 2000000, check_3d2ad24e5d8b_74 20000000, check_3d2ad24e5d8b_74 20000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第七十五条　违反本条例第二十九条规定，企业、学校、科研院所、医疗机构、检验检疫机构等单位未按照规定单独收集实验室、检验室、化验室等产生的油类、酸液、碱液以及其他有毒有害废液并进行安全处置，直接向外排放或者排入城镇污水收集管网的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处十万元以上五十万元以下的罚款；逾期不采取治理措施的，生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_3d2ad24e5d8b_75 := inBand 10000000 50000000
theorem rule_3d2ad24e5d8b_75 (fen : Nat) :
    check_3d2ad24e5d8b_75 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_3d2ad24e5d8b_75 9999999, check_3d2ad24e5d8b_75 10000000, check_3d2ad24e5d8b_75 50000000, check_3d2ad24e5d8b_75 50000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第七十六条　违反本条例第三十条第一款规定，餐饮经营者未设置隔油设施或者其他油污废水处理设施的，由生态环境主管部门责令限期改正；逾期不改正的，对单位处二万元以上十万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_3d2ad24e5d8b_76 := inBand 2000000 10000000
theorem rule_3d2ad24e5d8b_76 (fen : Nat) :
    check_3d2ad24e5d8b_76 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3d2ad24e5d8b_76 1999999, check_3d2ad24e5d8b_76 2000000, check_3d2ad24e5d8b_76 10000000, check_3d2ad24e5d8b_76 10000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第七十七条　违反本条例第三十二条规定，依照下列规定处罚：
（一）在禁养区域从事网箱养殖的，由农业农村主管部门责令停止违法行为；拒不停止违法行为的，对单位处二万元以上十万元以下的罚款，对个人处一千元以上一万元以下的罚款；
（二）在禁养区域建设、经营养殖场、养殖小区的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，报经有批准权的人民政府批准，责令拆除或者关闭；
（三）畜禽养殖专业户在禁养区域从事畜禽养殖的，由乡镇人民政府或者其委托的综合执法机构责令停止违法行为；拒不停止违法行为的，处三千元以上三万元以下的罚款，报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_3d2ad24e5d8b_77 := inBand 2000000 10000000
theorem rule_3d2ad24e5d8b_77 (fen : Nat) :
    check_3d2ad24e5d8b_77 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_3d2ad24e5d8b_77 1999999, check_3d2ad24e5d8b_77 2000000, check_3d2ad24e5d8b_77 10000000, check_3d2ad24e5d8b_77 10000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第七十八条　违反本条例第三十三条第二款规定，由市场监督管理部门依照下列规定处罚：
（一）生产、销售含磷洗涤用品的，责令停止生产、销售，没收其违法生产、销售的产品和违法所得，并处违法生产、销售产品货值金额一倍以上三倍以下的罚款；
（二）工业企业在生产中使用含磷洗涤用品的，责令停止使用，处一万元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款；
（三）服务业经营者使用含磷洗涤用品开展经营性服务的，责令停止使用，处一千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_3d2ad24e5d8b_78 := inBand 1000000 5000000
theorem rule_3d2ad24e5d8b_78 (fen : Nat) :
    check_3d2ad24e5d8b_78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3d2ad24e5d8b_78 999999, check_3d2ad24e5d8b_78 1000000, check_3d2ad24e5d8b_78 5000000, check_3d2ad24e5d8b_78 5000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第八十条　违反本条例第三十九条第一款规定，排放工业废水的企业未将含有毒有害水污染物的工业废水分类收集和处理，采取稀释等方式违法排放的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_3d2ad24e5d8b_80 := inBand 10000000 100000000
theorem rule_3d2ad24e5d8b_80 (fen : Nat) :
    check_3d2ad24e5d8b_80 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_3d2ad24e5d8b_80 9999999, check_3d2ad24e5d8b_80 10000000, check_3d2ad24e5d8b_80 100000000, check_3d2ad24e5d8b_80 100000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第八十一条　违反本条例第四十六条规定，在城镇雨水、污水分流地区，向雨水收集口、雨水管道排放或者倾倒污水和垃圾等废弃物的，由城镇排水主管部门责令限期改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下的罚款，对个人处二万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_3d2ad24e5d8b_81 := inBand 10000000 20000000
theorem rule_3d2ad24e5d8b_81 (fen : Nat) :
    check_3d2ad24e5d8b_81 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_3d2ad24e5d8b_81 9999999, check_3d2ad24e5d8b_81 10000000, check_3d2ad24e5d8b_81 20000000, check_3d2ad24e5d8b_81 20000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第八十二条　违反本条例第五十条第二款规定，直接使用工业废水、医疗污水、含重金属污水、未达到农田灌溉水质标准的城镇污水灌溉农田的，由农业农村主管部门责令停止违法行为，对单位处五万元以上十万元以下的罚款，对个人处二千元以上一万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_3d2ad24e5d8b_82 := inBand 5000000 10000000
theorem rule_3d2ad24e5d8b_82 (fen : Nat) :
    check_3d2ad24e5d8b_82 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3d2ad24e5d8b_82 4999999, check_3d2ad24e5d8b_82 5000000, check_3d2ad24e5d8b_82 10000000, check_3d2ad24e5d8b_82 10000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第八十三条　违反本条例第五十一条第二款规定，畜禽养殖专业户、蚕养殖经营者未及时对畜禽粪便、废水和蚕沙进行收集、贮存、清运，或者未及时进行无害化处理的，由生态环境主管部门、乡镇人民政府或者其委托的综合执法机构责令限期改正；逾期不改正的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_3d2ad24e5d8b_83 := inBand 50000 200000
theorem rule_3d2ad24e5d8b_83 (fen : Nat) :
    check_3d2ad24e5d8b_83 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3d2ad24e5d8b_83 49999, check_3d2ad24e5d8b_83 50000, check_3d2ad24e5d8b_83 200000, check_3d2ad24e5d8b_83 200001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第八十四条　违反本条例第五十三条规定，向江河、湖泊、运河、渠道、水库等水体直接排放畜禽粪便、蚕沙，丢弃畜禽尸体，或者倾倒垃圾和其他废弃物的，由生态环境主管部门、乡镇人民政府或者其委托的综合执法机构责令改正，对单位处一千元以上一万元以下的罚款，对个人处二百元以上二千元以下的罚款；情节严重的，对单位处一万元以上十万元以下的罚款，对个人处二千元以上二万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_3d2ad24e5d8b_84 := inBand 100000 1000000
theorem rule_3d2ad24e5d8b_84 (fen : Nat) :
    check_3d2ad24e5d8b_84 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3d2ad24e5d8b_84 99999, check_3d2ad24e5d8b_84 100000, check_3d2ad24e5d8b_84 1000000, check_3d2ad24e5d8b_84 1000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文
第八十六条　各级人民政府、生态环境主管部门和其他负有水环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予政务处分：
（一）接到对环境违法行为的举报后，不履行执法职责的；
（二）未按照规定制定、实施流域水污染防治规划、地下水污染防治规划、限期达标规划的；
（三）未按照要求完成重点水污染物排放总量削减和控制任务的；
（四）应当依法暂停审批新增重点水污染物排放总量建设项目的环境影响评价文件而未暂停审批的；
（五）篡改、伪造或者指使篡改、伪造监测数据的；
（六）违反国家产业政策审批、核准项目的；
（七）未按照时限和要求完成黑臭水体整治的；
（八）未按照规定制定水污染事故应急预案，或者未按照应急预案的要求采取措施的；
（九）不依法履行职责，造成重大水污染事故的；
（十）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「各级人民政府、生态环境主管部门和其他负有水环境保护监督管理职责的部门及其工作人员有下列行为之一的，由其上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予政务处分：」
-/
def check_3d2ad24e5d8b_86 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_3d2ad24e5d8b_86 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_3d2ad24e5d8b_86 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_3d2ad24e5d8b_86, and_assoc]
example : (check_3d2ad24e5d8b_86 false false false false false false false false false false, check_3d2ad24e5d8b_86 false false false false false false false false false true, check_3d2ad24e5d8b_86 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文
第六十八条　违反本条例第三十七条第二款、第三款规定，餐饮服务经营者违反国家规定使用一次性塑料餐具，或者住宿服务经营者违反国家规定主动提供一次性塑料用品的，依照《中华人民共和国固体废物污染环境防治法》的有关规定处罚。
餐饮服务经营者违反自治区规定主动提供其他一次性餐具的，由县级以上人民政府市场监督管理部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
住宿服务经营者违反自治区规定主动提供其他一次性用品的，由县级以上人民政府文化和旅游主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_d8d4949f1a9a_68 := inBand 50000 500000
theorem rule_d8d4949f1a9a_68 (fen : Nat) :
    check_d8d4949f1a9a_68 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_d8d4949f1a9a_68 49999, check_d8d4949f1a9a_68 50000, check_d8d4949f1a9a_68 500000, check_d8d4949f1a9a_68 500001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文
第七十条　本条例自2024年6月1日起施行。
施行日 · 「本条例自2024年6月1日起施行。」
-/
def check_d8d4949f1a9a_70 := reached 20240601
theorem rule_d8d4949f1a9a_70 (d : Nat) (h : check_d8d4949f1a9a_70 d) (later : Nat) (le : d ≤ later) :
    check_d8d4949f1a9a_70 later := reached_later h le
example : ¬ check_d8d4949f1a9a_70 20240531 ∧ check_d8d4949f1a9a_70 20240601 := by
  unfold check_d8d4949f1a9a_70 reached
  decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文
第七十二条　设区的市人民代表大会及其常务委员会制定的地方性法规和自治县人民代表大会制定的自治条例、单行条例，分别由设区的市人民代表大会常务委员会和自治县人民代表大会常务委员会解释，并在作出解释后三十日内报自治区人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_0c4bde179be1_72 := remaining .day 30
theorem rule_0c4bde179be1_72 (used : Nat) :
    (∃ r : Int, check_0c4bde179be1_72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c4bde179be1_72 .day 29, check_0c4bde179be1_72 .day 30, check_0c4bde179be1_72 .day 31, check_0c4bde179be1_72 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文
第七十五条　自治区、设区的市人民政府规章制定程序按国务院的有关规定执行。
自治区、设区的市人民政府规章自公布之日起三十日内，报国务院和本级人民代表大会常务委员会备案；设区的市人民政府规章应当同时报自治区人民代表大会常务委员会和自治区人民政府备案。
日数余量 · 「自治区、设区的市人民政府规章自公布之日起三十日内」
-/
def check_0c4bde179be1_75 := remaining .day 30
theorem rule_0c4bde179be1_75 (used : Nat) :
    (∃ r : Int, check_0c4bde179be1_75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c4bde179be1_75 .day 29, check_0c4bde179be1_75 .day 30, check_0c4bde179be1_75 .day 31, check_0c4bde179be1_75 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文
第三十六条　违反本条例第二十三条第三项、第四项规定，入库的政府储备粮不符合收储、轮换计划规定的质量要求或者承储期间未定期对政府储备粮进行质量和品质检验的，由县级以上人民政府粮食和储备主管部门对承储政府粮食储备的企业或者其他组织责令限期改正；逾期不改正的，给予警告，可以并处二十万元以下罚款；情节严重的，并处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_81ffe1dcd294_36 := inBand 20000000 50000000
theorem rule_81ffe1dcd294_36 (fen : Nat) :
    check_81ffe1dcd294_36 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_81ffe1dcd294_36 19999999, check_81ffe1dcd294_36 20000000, check_81ffe1dcd294_36 50000000, check_81ffe1dcd294_36 50000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文
第三十七条　违反本条例第三十一条第二款规定，粮食经营者未按照规定处置被污染粮食的，由县级以上人民政府粮食和储备主管部门责令改正，没收违法所得；违法经营的粮食货值金额不足一万元的，并处一万元以上五万元以下罚款，货值金额一万元以上的，并处货值金额一倍以上五倍以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_81ffe1dcd294_37 := inBand 1000000 5000000
theorem rule_81ffe1dcd294_37 (fen : Nat) :
    check_81ffe1dcd294_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_81ffe1dcd294_37 999999, check_81ffe1dcd294_37 1000000, check_81ffe1dcd294_37 5000000, check_81ffe1dcd294_37 5000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文
第三十八条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_81ffe1dcd294_38 := reached 20260501
theorem rule_81ffe1dcd294_38 (d : Nat) (h : check_81ffe1dcd294_38 d) (later : Nat) (le : d ≤ later) :
    check_81ffe1dcd294_38 later := reached_later h le
example : ¬ check_81ffe1dcd294_38 20260430 ∧ check_81ffe1dcd294_38 20260501 := by
  unfold check_81ffe1dcd294_38 reached
  decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第六十五条　自治区设立食品安全统一投诉、举报电话和信息平台，并向社会公布。任何单位和个人发现食品安全违法行为，可以拨打该电话或者通过信息平台投诉、举报，也可以向食品安全监督管理、农业农村等部门投诉、举报。
食品安全监督管理、农业农村等部门接到投诉、举报，对属于本部门职责的，应当受理并在法定期限内及时核实、处理；对不属于本部门职责的，应当在二个工作日内移交有权处理的部门，并书面通知投诉人、举报人。有权处理的部门应当在法定期限内及时处理，不得推诿；属于食品安全事故的，应当依法进行处置。
有关部门应当对举报人的信息予以保密，保护举报人的合法权益；对举报食品安全违法行为，经查证属实的，按照有关规定给予奖励。
工作日数余量 · 「二个工作日内」
-/
def check_17b6ffb4d880_65 := remaining .workday 2
theorem rule_17b6ffb4d880_65 (used : Nat) :
    (∃ r : Int, check_17b6ffb4d880_65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_17b6ffb4d880_65 .workday 1, check_17b6ffb4d880_65 .workday 2, check_17b6ffb4d880_65 .workday 3, check_17b6ffb4d880_65 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第六十七条　违反本条例第十八条第一款规定，有下列情形之一的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂货值金额不足一万元的，并处五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销许可证、登记证：
（一）生产经营无产品名称，无生产者名称或者地址的食品、食品添加剂的；
（二）生产经营伪造产地，伪造或者冒用他人的名称、地址、生产许可证编号的食品、食品添加剂的；
（三）生产经营以假充真、以次充好的食品、食品添加剂的。
违反本条例第十八条第二款规定，使用前款规定的食品、食品添加剂作为原料，用于食品、食品添加剂的再生产或者再加工销售的，依照前款规定处罚。
违反本条例第十八条第二款规定，使用法律、行政法规禁止生产经营的食品、食品添加剂或者食品相关产品作为原料再生产、再加工销售的，依照法律、行政法规关于违法生产经营该食品、食品添加剂、食品相关产品的处罚规定执行。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_17b6ffb4d880_67 := inBand 500000 5000000
theorem rule_17b6ffb4d880_67 (fen : Nat) :
    check_17b6ffb4d880_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_17b6ffb4d880_67 499999, check_17b6ffb4d880_67 500000, check_17b6ffb4d880_67 5000000, check_17b6ffb4d880_67 5000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第六十八条　生产经营者有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处三千元以上三万元以下罚款；情节严重的，责令停产停业，直至吊销许可证、登记证：
（一）违反本条例第十九条规定，提供食品仓储和运输服务的经营者未建立食品安全管理制度，未如实记录和保存相关信息和凭证的；
（二）违反本条例第二十条第一款规定，食品生产经营者未建立并遵守临近保质期食品管理制度的；
（三）违反本条例第二十五条规定，未如实记录和保存销售、购买、使用食品添加剂相关信息和凭证，或者未按照要求贮存食品添加剂的；
（四）违反本条例第二十七条规定，食品生产企业未建立并遵守出厂食品留样制度的；
（五）违反本条例第三十条第一款规定，利用自动售货设备销售食品未按照规定标明相关信息、自动售货设备或者其放置地点不符合食品安全要求的；
（六）违反本条例第三十条第二款规定，利用电视购物销售食品未按照规定标明相关信息的；
（七）违反本条例第三十一条规定，食品经营者销售散装食品不符合要求的；
（八）违反本条例第三十五条第一款第一项规定，餐饮服务提供者在营业时段未安排食品安全管理人员开展检查工作的；
（九）违反本条例第三十五条第一款第二项规定，餐饮服务提供者未履行查验义务并按照规定保存相关凭证的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_17b6ffb4d880_68 := inBand 300000 3000000
theorem rule_17b6ffb4d880_68 (fen : Nat) :
    check_17b6ffb4d880_68 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_17b6ffb4d880_68 299999, check_17b6ffb4d880_68 300000, check_17b6ffb4d880_68 3000000, check_17b6ffb4d880_68 3000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第六十九条　食品、食品添加剂生产经营者有下列情形之一的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品、食品添加剂货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；情节严重的，吊销许可证、登记证：
（一）违反本条例第十八条第一款第一项规定，以餐厨废弃油脂等餐厨废弃物加工制作食品的；
（二）违反本条例第二十一条规定，对超过保质期的食品、食品添加剂，未采取染色、毁形等措施予以销毁或者进行无害化处理并如实记录和保存处置结果，或者以修改保质期、调换包装等任何方式销售超过保质期的食品、食品添加剂的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_17b6ffb4d880_69 := inBand 5000000 10000000
theorem rule_17b6ffb4d880_69 (fen : Nat) :
    check_17b6ffb4d880_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_17b6ffb4d880_69 4999999, check_17b6ffb4d880_69 5000000, check_17b6ffb4d880_69 10000000, check_17b6ffb4d880_69 10000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第七十条　违反本条例第二十二条第一款规定，食品生产经营者委托不具备相应生产许可资质的企业生产食品的，由县级以上人民政府食品安全监督管理部门责令改正，没收违法所得和违法生产的食品；违法生产的食品货值金额不足一万元的，并处五千元以上五万元以下罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款；情节严重的，责令停产停业，直至吊销许可证、登记证。
违反本条例第二十二条第三款规定，受委托企业未在受委托生产的食品包装上标注相关信息的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_17b6ffb4d880_70 := inBand 500000 5000000
theorem rule_17b6ffb4d880_70 (fen : Nat) :
    check_17b6ffb4d880_70 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_17b6ffb4d880_70 499999, check_17b6ffb4d880_70 500000, check_17b6ffb4d880_70 5000000, check_17b6ffb4d880_70 5000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第七十二条　违反本条例第二十八条规定，食品生产企业在食品生产许可有效期内连续停产超过六个月，复产前未履行报告义务的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_17b6ffb4d880_72 := inBand 100000 500000
theorem rule_17b6ffb4d880_72 (fen : Nat) :
    check_17b6ffb4d880_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_17b6ffb4d880_72 99999, check_17b6ffb4d880_72 100000, check_17b6ffb4d880_72 500000, check_17b6ffb4d880_72 500001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第七十三条　违反本条例第三十三条第三项规定，特殊食品销售者未在销售场所设立专柜或者专区并设置提示牌，或者未按照食品标签、说明书标注的贮藏方法存放特殊食品的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处三千元以上三万元以下罚款；情节严重的，责令停业，直至吊销许可证。
违反本条例第三十三条第五项规定，在许可的经营场所以外现场销售保健食品的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法经营的保健食品；违法经营的保健食品货值金额不足五千元的，并处一万元以上五万元以下罚款；货值金额五千元以上的，并处货值金额五倍以上十倍以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_17b6ffb4d880_73 := inBand 300000 3000000
theorem rule_17b6ffb4d880_73 (fen : Nat) :
    check_17b6ffb4d880_73 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_17b6ffb4d880_73 299999, check_17b6ffb4d880_73 300000, check_17b6ffb4d880_73 3000000, check_17b6ffb4d880_73 3000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第七十四条　餐饮配送服务提供者违反本条例第三十六条规定，有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，责令停业，并处一万元以上三万元以下罚款；情节严重的，吊销许可证、登记证：
（一）安排患有国务院卫生健康部门规定的有碍食品安全疾病的人员从事送餐活动的；
（二）未使用安全、无害的配送容器配送食品并保持容器清洁、定期进行清洗消毒的；
（三）未使用符合食品安全要求的餐具、饮具、容器和包装材料并按照规定对食品进行包装的；
（四）配送有保鲜、保温、冷藏或者冷冻等特殊要求食品，未采取能保证食品安全的保存、配送措施的；
（五）提供集中用餐配送服务时，未在食品容器或者包装显著位置标明配送单位、制作时间、保质期、贮存条件和食用方法，或者未按照规定留存配送食品样品的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_17b6ffb4d880_74 := inBand 1000000 3000000
theorem rule_17b6ffb4d880_74 (fen : Nat) :
    check_17b6ffb4d880_74 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_17b6ffb4d880_74 999999, check_17b6ffb4d880_74 1000000, check_17b6ffb4d880_74 3000000, check_17b6ffb4d880_74 3000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第七十五条　违反本条例第四十条第四款规定，为农村集体聚餐提供有偿服务的承办者未按照规定备案的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五百元以上五千元以下罚款。
违反本条例第四十一条第一款规定，博览会、美食节、食品展销会等活动的举办者未按照规定备案的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_17b6ffb4d880_75 := inBand 50000 500000
theorem rule_17b6ffb4d880_75 (fen : Nat) :
    check_17b6ffb4d880_75 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_17b6ffb4d880_75 49999, check_17b6ffb4d880_75 50000, check_17b6ffb4d880_75 500000, check_17b6ffb4d880_75 500001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第七十六条　网络食品交易第三方平台提供者、自建网站交易的食品生产经营者有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款：
（一）违反本条例第四十三条规定，未按照规定备案的；
（二）违反本条例第四十六条第一款第四项规定，未设置专门的网络食品安全管理机构或者指定专职食品安全管理人员对平台上的食品经营行为和信息进行检查的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_17b6ffb4d880_76 := inBand 500000 3000000
theorem rule_17b6ffb4d880_76 (fen : Nat) :
    check_17b6ffb4d880_76 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_17b6ffb4d880_76 499999, check_17b6ffb4d880_76 500000, check_17b6ffb4d880_76 3000000, check_17b6ffb4d880_76 3000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第七十七条　违反本条例第四十四条规定，网络食品生产经营者未在自建网站首页、所在网络食品交易第三方平台主页面醒目位置持续公示相关信息，或者信息发生变化未及时更新的，由县级以上人民政府食品安全监督管理部门责令限期改正，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_17b6ffb4d880_77 := inBand 100000 1000000
theorem rule_17b6ffb4d880_77 (fen : Nat) :
    check_17b6ffb4d880_77 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_17b6ffb4d880_77 99999, check_17b6ffb4d880_77 100000, check_17b6ffb4d880_77 1000000, check_17b6ffb4d880_77 1000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第七十八条　网络食品交易第三方平台提供者、自建网站交易的食品生产经营者有下列情形之一的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处三千元以上三万元以下罚款：
（一）违反本条例第四十五条规定，自建网站从事网络食品经营不符合要求的；
（二）违反本条例第四十六条第一款第一项规定，未明确入网食品生产经营者平台准入条件的；
（三）违反本条例第四十六条第一款第二项规定，未为入网食品生产经营者公示、更新相关信息提供技术支持和便利的。
仅为入网食品生产经营者提供信息发布服务的网络第三方平台提供者违反前款第二项、第三项规定，或者违反本条例第四十六条第二款规定，未对平台上的食品经营信息进行检查并及时删除、屏蔽违法信息的，依照前款规定处罚。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_17b6ffb4d880_78 := inBand 300000 3000000
theorem rule_17b6ffb4d880_78 (fen : Nat) :
    check_17b6ffb4d880_78 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_17b6ffb4d880_78 299999, check_17b6ffb4d880_78 300000, check_17b6ffb4d880_78 3000000, check_17b6ffb4d880_78 3000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第七十九条　违反本条例第四十七条第一款规定，通过网络销售特殊医学用途配方食品中特定全营养配方食品的，由县级以上人民政府食品安全监督管理部门处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
违反本条例第四十七条第二款规定，未按照要求公示特殊食品相关信息的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款。
违反本条例第四十七条第三款规定，通过网络销售食用农产品未按照要求标明相关内容的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_17b6ffb4d880_79 := inBand 500000 5000000
theorem rule_17b6ffb4d880_79 (fen : Nat) :
    check_17b6ffb4d880_79 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_17b6ffb4d880_79 499999, check_17b6ffb4d880_79 500000, check_17b6ffb4d880_79 5000000, check_17b6ffb4d880_79 5000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第八十条　违反本条例第五十条规定，食用农产品集中交易市场开办者的经营活动不符合要求的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_17b6ffb4d880_80 := inBand 500000 3000000
theorem rule_17b6ffb4d880_80 (fen : Nat) :
    check_17b6ffb4d880_80 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_17b6ffb4d880_80 499999, check_17b6ffb4d880_80 500000, check_17b6ffb4d880_80 3000000, check_17b6ffb4d880_80 3000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第八十一条　违反本条例第五十一条规定，食用农产品销售者存放食用农产品不符合要求的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处三千元以上三万元以下罚款。
违反本条例第五十一条规定，在食用农产品包装、清洗、保鲜、贮存、运输等过程中添加可能危害人体健康的物质的，由县级以上人民政府食品安全监督管理部门没收违法所得和违法经营的食用农产品，并可以没收用于违法经营的工具、设备、原料等物品；违法经营的食用农产品货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_17b6ffb4d880_81 := inBand 300000 3000000
theorem rule_17b6ffb4d880_81 (fen : Nat) :
    check_17b6ffb4d880_81 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_17b6ffb4d880_81 299999, check_17b6ffb4d880_81 300000, check_17b6ffb4d880_81 3000000, check_17b6ffb4d880_81 3000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第八十二条　违反本条例第五十二条第一款规定，销售食用农产品未按照规定进行包装、标注的，由县级以上人民政府食品安全监督管理部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_17b6ffb4d880_82 := inBand 500000 3000000
theorem rule_17b6ffb4d880_82 (fen : Nat) :
    check_17b6ffb4d880_82 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_17b6ffb4d880_82 499999, check_17b6ffb4d880_82 500000, check_17b6ffb4d880_82 3000000, check_17b6ffb4d880_82 3000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文
第八十三条　违反本条例第五十五条第二款规定，食品检验机构未履行报告义务的，由县级以上人民政府食品安全监督管理部门处五千元以上二万元以下罚款；造成重大食品安全事故的，处二万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_17b6ffb4d880_83 := inBand 500000 2000000
theorem rule_17b6ffb4d880_83 (fen : Nat) :
    check_17b6ffb4d880_83 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_17b6ffb4d880_83 499999, check_17b6ffb4d880_83 500000, check_17b6ffb4d880_83 2000000, check_17b6ffb4d880_83 2000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第二十六条　在地下水饮用水水源准保护区内，禁止下列行为：
（一）利用渗井、渗坑、裂隙或者溶洞排放、倾倒含有毒污染物的废水、含病原体的污水或者其他废物；
（二）利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水和其他废物；
（三）利用透水层孔隙、裂隙、溶洞和废弃矿坑储存油类、放射性物质、有毒有害化学物品、农药等；
（四）设置化工原料、矿物油类以及有毒有害矿产品的贮存场所或者生活垃圾、工业固体废物以及危险废物的堆放场所和转运站；
（五）可能严重影响水质的矿产资源勘查、开采、选冶等活动。
禁止行为 · 「在地下水饮用水水源准保护区内，禁止下列行为：」
-/
def check_7196138b4e4e_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7196138b4e4e_26 (x1 x2 x3 x4 x5 : Bool) :
    check_7196138b4e4e_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7196138b4e4e_26, and_assoc]
example : (check_7196138b4e4e_26 false false false false false, check_7196138b4e4e_26 false false false false true, check_7196138b4e4e_26 true false false false false) =
    (false, true, true) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第二十七条　在地下水饮用水水源二级保护区内，除第二十六条规定的禁止行为外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）铺设输送污水、油类、有毒有害物品的管道；
（三）修建墓地、丢弃以及掩埋动物尸体等含病原体的其他废物。
禁止行为 · 「在地下水饮用水水源二级保护区内，除第二十六条规定的禁止行为外，还禁止下列行为：」
-/
def check_7196138b4e4e_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_7196138b4e4e_27 (x1 x2 x3 : Bool) :
    check_7196138b4e4e_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_7196138b4e4e_27, and_assoc]
example : (check_7196138b4e4e_27 false false false, check_7196138b4e4e_27 false false true, check_7196138b4e4e_27 true false false) =
    (false, true, true) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第二十八条　在地下水饮用水水源一级保护区内，除第二十六条、第二十七条规定的禁止行为外，还禁止下列行为：
（一）建设与取水设施无关的建筑物或者构筑物；
（二）从事农牧业活动。
禁止行为 · 「在地下水饮用水水源一级保护区内，除第二十六条、第二十七条规定的禁止行为外，还禁止下列行为：」
-/
def check_7196138b4e4e_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7196138b4e4e_28 (x1 x2 : Bool) :
    check_7196138b4e4e_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7196138b4e4e_28]
example : (check_7196138b4e4e_28 false false, check_7196138b4e4e_28 false true, check_7196138b4e4e_28 true false) =
    (false, true, true) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第二十九条　在农村饮用水水源保护范围内，禁止下列行为：
（一）新建、扩建纸浆、印染、染料、制革、电镀、炼油、农药、化肥以及其他污染水体的企业；
（二）清洗装贮过有毒有害物品的运输工具、容器；
（三）使用高毒、高残留农药，滥用化肥；
（四）向水体倾倒工业固体废物、生活垃圾，排放有毒有害污水以及其他可能污染水体的物质；
（五）设置畜禽养殖场、肥料堆积场；
（六）堆放生活垃圾、工业固体废物；
（七）修建墓地；
（八）新种植轮伐期不足十年的用材林；
（九）毁林开垦、全垦整地、炼山；
（十）其他可能污染水源水体的行为。
禁止行为 · 「在农村饮用水水源保护范围内，禁止下列行为：」
-/
def check_7196138b4e4e_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_7196138b4e4e_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_7196138b4e4e_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_7196138b4e4e_29, and_assoc]
example : (check_7196138b4e4e_29 false false false false false false false false false false, check_7196138b4e4e_29 false false false false false false false false false true, check_7196138b4e4e_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第五十二条　违反本条例规定，损毁、涂改或者擅自移动饮用水水源保护区地理界标、宣传牌、警示标志或者防护设施的，由县级以上人民政府环境保护主管部门责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法赔偿损失，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_7196138b4e4e_52 := inBand 100000 1000000
theorem rule_7196138b4e4e_52 (fen : Nat) :
    check_7196138b4e4e_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7196138b4e4e_52 99999, check_7196138b4e4e_52 100000, check_7196138b4e4e_52 1000000, check_7196138b4e4e_52 1000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第五十三条　违反本条例规定，在饮用水水源保护区以内设置化工原料、矿物油类以及有毒有害矿产品及其废物存放场所和转运站的，由县级以上人民政府环境保护主管部门责令停止违法行为，处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_7196138b4e4e_53 := inBand 10000000 50000000
theorem rule_7196138b4e4e_53 (fen : Nat) :
    check_7196138b4e4e_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_7196138b4e4e_53 9999999, check_7196138b4e4e_53 10000000, check_7196138b4e4e_53 50000000, check_7196138b4e4e_53 50000001) =
    (false, true, true, false) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第五十四条　违反本条例规定，有下列行为之一的，由县级以上人民政府农业、林业行政主管部门按照管理权限责令改正，有违法所得的没收违法所得，并按照下列规定罚款：
（一）在准保护区使用含磷洗涤剂、高毒农药或者滥用化肥的，对个人处一千元以上一万元以下罚款，对单位处一万元以上五万元以下罚款；
（二）在二级保护区使用国家和自治区限制使用的农药的，对个人处二千元以上二万元以下罚款，对单位处五万元以上十万元以下罚款；
（三）在一级保护区使用化肥、农药以及其他可能污染饮用水水源水体的化学物品的，对个人处三千元以上五万元以下罚款，对单位处十万元以上二十万元以下罚款；
（四）在农村饮用水水源保护范围使用高毒、高残留农药、滥用化肥的，对个人处一千元以上一万元以下罚款，对单位处一万元以上五万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府农业、林业行政主管部门按照管理权限责令改正，有违法所得的没收违法所得，并按照下列规定罚款：」
-/
def check_7196138b4e4e_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7196138b4e4e_54 (x1 x2 x3 x4 : Bool) :
    check_7196138b4e4e_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7196138b4e4e_54, and_assoc]
example : (check_7196138b4e4e_54 false false false false, check_7196138b4e4e_54 false false false true, check_7196138b4e4e_54 true false false false) =
    (false, true, true) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第五十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府民政部门、动物卫生监督机构按照管理权限责令改正，按照下列规定罚款：
（一）在二级保护区或者一级保护区修建墓地的，处每个墓穴三千元罚款；
（二）在二级保护区或者一级保护区丢弃或者掩埋畜禽尸体以及其他含病原体的废物的，处二千元以上二万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上人民政府民政部门、动物卫生监督机构按照管理权限责令改正，按照下列规定罚款：」
-/
def check_7196138b4e4e_55 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_7196138b4e4e_55 (x1 x2 : Bool) :
    check_7196138b4e4e_55 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_7196138b4e4e_55]
example : (check_7196138b4e4e_55 false false, check_7196138b4e4e_55 false true, check_7196138b4e4e_55 true false) =
    (false, true, true) := by decide

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文
第六十一条　本条例自2017年5月1日起施行。
施行日 · 「本条例自2017年5月1日起施行。」
-/
def check_7196138b4e4e_61 := reached 20170501
theorem rule_7196138b4e4e_61 (d : Nat) (h : check_7196138b4e4e_61 d) (later : Nat) (le : d ≤ later) :
    check_7196138b4e4e_61 later := reached_later h le
example : ¬ check_7196138b4e4e_61 20170430 ∧ check_7196138b4e4e_61 20170501 := by
  unfold check_7196138b4e4e_61 reached
  decide

end LocalLaw.Supplement
