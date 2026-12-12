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

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文
第六十三条　本条例自2018年10月1日起施行。
施行日 · 「本条例自2018年10月1日起施行。」
-/
def check_717d784f77f3_63 := reached 20181001
theorem rule_717d784f77f3_63 (d : Nat) (h : check_717d784f77f3_63 d) (later : Nat) (le : d ≤ later) :
    check_717d784f77f3_63 later := reached_later h le
example : ¬ check_717d784f77f3_63 20180930 ∧ check_717d784f77f3_63 20181001 := by
  unfold check_717d784f77f3_63 reached
  decide

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文
第三十条　有下列情形之一的，发展改革、经济和信息化、国有资产监管等有关行政部门应当会同专利管理部门组织专利技术风险审查：
（一）涉及专利技术的政府投资的重大项目；
（二）涉及重要专利技术的国有及国有控股企业引进项目、重大合资或者合作项目；
（三）涉及重要专利技术的国有及国有控股企业并购、重组、转让、破产清算项目；
（四）国有企业、科研机构重要专利技术进出口；
（五）涉及专利技术且对本地区经济社会发展和公共利益有重大影响的其他情形。
任一情形 · 「有下列情形之一的，发展改革、经济和信息化、国有资产监管等有关行政部门应当会同专利管理部门组织专利技术风险审查：」
-/
def check_c68baed0e66b_30 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c68baed0e66b_30 (x1 x2 x3 x4 x5 : Bool) :
    check_c68baed0e66b_30 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c68baed0e66b_30, and_assoc]
example : (check_c68baed0e66b_30 false false false false false, check_c68baed0e66b_30 false false false false true, check_c68baed0e66b_30 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文
第三十二条　有下列情形之一的，有关单位和个人应当提供专利登记簿副本，属于专利权实施许可合同的被许可人，还应当同时提供专利实施许可合同等有效证明：
（一）专利技术或者专利产品申请政府奖励；
（二）专利技术产业化项目申请政府财政资金支持；
（三）在展览会、交易会等展会活动中，参展商在产品、展板或者宣传资料上标注专利标识；
（四）标注专利的商品进入商场、超市等市场流通领域销售；
（五）委托有关单位和个人设计、制作、发布专利广告；
（六）需要提供专利有效证明的其他情形。
任一情形 · 「有下列情形之一的，有关单位和个人应当提供专利登记簿副本，属于专利权实施许可合同的被许可人，还应当同时提供专利实施许可合同等有效证明：」
-/
def check_c68baed0e66b_32 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c68baed0e66b_32 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c68baed0e66b_32 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c68baed0e66b_32, and_assoc]
example : (check_c68baed0e66b_32 false false false false false false, check_c68baed0e66b_32 false false false false false true, check_c68baed0e66b_32 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文
第三十三条　违反本条例规定，有下列情形之一的，由工程沿线县以上水行政主管部门责令停止违法行为，恢复原状或者采取补救措施；逾期不恢复原状或者不采取补救措施的，由水行政主管部门组织代为恢复原状或者采取补救措施，所需费用和造成的直接经济损失由违法单位或者个人承担，并按照下列规定处罚：
（一）在工程管理范围内爆破、钻探、采矿（石、砂）、打井、挖塘、修建坟墓、堆放大宗物料的，处一万元以上三万元以下罚款；
（二）在取水口、泵站、电站、配水站、阀井、检修道、通信光缆、输变电线路等工程管理范围内，从事挖掘活动或者兴建与工程无关的建筑物、构筑物的，处一万元以上二万元以下罚款；
（三）在地下输水管道上方地面以及其外边界向外延伸至十五米地表范围内种植深根植物的，处三千元以上五千元以下罚款；
（四）侵占、拆除、损毁以及擅自动用工程设施的，处二万元以上三万元以下罚款；
（五）擅自在工程输变电线路上搭接线路的，处一万元以上二万元以下罚款；
（六）移动、覆盖、涂改、损毁界桩、标识牌等保护标志和安全警示标志的，处二千元罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_16a55e2d1ea0_33 := inBand 1000000 3000000
theorem rule_16a55e2d1ea0_33 (fen : Nat) :
    check_16a55e2d1ea0_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_16a55e2d1ea0_33 999999, check_16a55e2d1ea0_33 1000000, check_16a55e2d1ea0_33 3000000, check_16a55e2d1ea0_33 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文
第十五条　有下列情形之一的，不纳入医疗机构中药制剂管理：
（一）中药加工成细粉，临用时加水、酒、醋、蜜、麻油、饴糖等中药传统基质调配、外用；
（二）鲜药榨汁；
（三）受患者委托，按照医师处方（一人一方）应用中药传统工艺加工而成的制品；
（四）为应对突发公共卫生应急事件，政府举办的中医医疗机构根据国家和省中医药主管部门发布的指导处方，预先调配或者集中代煎的预防性中药制剂；
（五）其他不纳入医疗机构中药制剂管理的情形。
任一情形 · 「有下列情形之一的，不纳入医疗机构中药制剂管理：」
-/
def check_83c1cf6cfbdb_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_83c1cf6cfbdb_15 (x1 x2 x3 x4 x5 : Bool) :
    check_83c1cf6cfbdb_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_83c1cf6cfbdb_15, and_assoc]
example : (check_83c1cf6cfbdb_15 false false false false false, check_83c1cf6cfbdb_15 false false false false true, check_83c1cf6cfbdb_15 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文
第六十一条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_83c1cf6cfbdb_61 := reached 20240101
theorem rule_83c1cf6cfbdb_61 (d : Nat) (h : check_83c1cf6cfbdb_61 d) (later : Nat) (le : d ≤ later) :
    check_83c1cf6cfbdb_61 later := reached_later h le
example : ¬ check_83c1cf6cfbdb_61 20231231 ∧ check_83c1cf6cfbdb_61 20240101 := by
  unfold check_83c1cf6cfbdb_61 reached
  decide

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文
第二十六条　学校应当执行国家规定的课程计划和课程标准，开全科目，开足课时。
学校、教师不得有下列行为：
（一）设置重点班、快慢（好差）班、实验班、特长班、补习班等；
（二）招收择校生，设置校中校；
（三）组织学生参加社会举办的文化课补习班，或者对学生实行有偿补课；
（四）挤占音乐、体育、美术、团队活动课和社会实践的课时，随意增减课程门类、难度和课时；
（五）歧视学生的行为和语言；
（六）其他不利于素质教育、教育公平和损害学生身心健康的行为。
禁止行为 · 「学校、教师不得有下列行为：」
-/
def check_97cce4475a5f_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_97cce4475a5f_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_97cce4475a5f_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_97cce4475a5f_26, and_assoc]
example : (check_97cce4475a5f_26 false false false false false false, check_97cce4475a5f_26 false false false false false true, check_97cce4475a5f_26 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文
第三十一条　任何组织和个人不得有下列行为：
（一）侵占、挪用或者违法扣减义务教育经费；
（二）向学校、教师和学生非法收取、摊派费用，要求或者变相强制学校、学生订购教学辅导材料、参考书、进修资料、报纸杂志和食品等；
（三）低于国家规定的建设标准建设学校，出租、转让或者侵占学校的国有资产，或者改变学校的国有资产性质；
（四）向教育行政部门、学校或者教师下达升学指标或者规定考试成绩提高幅度，将学生升学情况和考试成绩作为评价教育行政部门、学校、教师工作或者学生的唯一标准；
（五）宣传、报道学校初中学生升学率、升学考试平均成绩和高分数学生等情况；
（六）组织或者要求学校组织学生参加与教育教学活动无关的各种庆典、集会、商业演出等活动；
（七）公布学生不良行为及其隐私。
禁止行为 · 「任何组织和个人不得有下列行为：」
-/
def check_97cce4475a5f_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_97cce4475a5f_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_97cce4475a5f_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_97cce4475a5f_31, and_assoc]
example : (check_97cce4475a5f_31 false false false false false false false, check_97cce4475a5f_31 false false false false false false true, check_97cce4475a5f_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文
第五十三条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_eb0bbe4c8b6d_53 := reached 20251201
theorem rule_eb0bbe4c8b6d_53 (d : Nat) (h : check_eb0bbe4c8b6d_53 d) (later : Nat) (le : d ≤ later) :
    check_eb0bbe4c8b6d_53 later := reached_later h le
example : ¬ check_eb0bbe4c8b6d_53 20251130 ∧ check_eb0bbe4c8b6d_53 20251201 := by
  unfold check_eb0bbe4c8b6d_53 reached
  decide

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文
第二十四条　经营性人力资源服务机构从事职业中介活动的，应当在市场主体登记办理完毕后，依法向住所地人力资源社会保障行政部门申请行政许可，取得人力资源服务许可证。人力资源服务许可条件、程序等按照国家有关规定执行。
经营性人力资源服务机构开展人力资源供求信息的收集和发布、就业和创业指导、人力资源管理咨询、人力资源测评、人力资源培训、人力资源服务外包等人力资源服务业务的，应当自开展业务之日起十五日内向住所地人力资源社会保障行政部门备案。
经营性人力资源服务机构开展劳务派遣、对外劳务合作业务的，执行国家有关劳务派遣、对外劳务合作的规定。
日数余量 · 「自开展业务之日起十五日内」
-/
def check_7dddee3249dd_24 := remaining .day 15
theorem rule_7dddee3249dd_24 (used : Nat) :
    (∃ r : Int, check_7dddee3249dd_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7dddee3249dd_24 .day 14, check_7dddee3249dd_24 .day 15, check_7dddee3249dd_24 .day 16, check_7dddee3249dd_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文
第二十六条　经营性人力资源服务机构变更名称、住所、法定代表人或者终止经营活动的，应当自市场主体变更登记或者注销登记办理完毕之日起十五日内，书面报告住所地人力资源社会保障行政部门。
日数余量 · 「自市场主体变更登记或者注销登记办理完毕之日起十五日内」
-/
def check_7dddee3249dd_26 := remaining .day 15
theorem rule_7dddee3249dd_26 (used : Nat) :
    (∃ r : Int, check_7dddee3249dd_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7dddee3249dd_26 .day 14, check_7dddee3249dd_26 .day 15, check_7dddee3249dd_26 .day 16, check_7dddee3249dd_26 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文
第四十三条　人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对直接负责的领导人员和其他直接责任人员依法给予处分：
（一）不依法作出行政许可决定的；
（二）在办理行政许可或者备案、实施监督检查中，索取或者收受他人财物，或者谋取其他利益的；
（三）不依法履行监督职责或者监督不力，造成严重后果的；
（四）不依法处理举报投诉，造成严重后果的；
（五）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「人力资源社会保障行政部门和有关主管部门及其工作人员有下列情形之一的，对直接负责的领导人员和其他直接责任人员依法给予处分：」
-/
def check_7dddee3249dd_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7dddee3249dd_43 (x1 x2 x3 x4 x5 : Bool) :
    check_7dddee3249dd_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7dddee3249dd_43, and_assoc]
example : (check_7dddee3249dd_43 false false false false false, check_7dddee3249dd_43 false false false false true, check_7dddee3249dd_43 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文
第四十五条　经营性人力资源服务机构违反本条例规定，未经许可擅自从事职业中介活动的，由人力资源社会保障行政部门予以关闭或者责令停止从事职业中介活动；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_7dddee3249dd_45 := inBand 1000000 5000000
theorem rule_7dddee3249dd_45 (fen : Nat) :
    check_7dddee3249dd_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_7dddee3249dd_45 999999, check_7dddee3249dd_45 1000000, check_7dddee3249dd_45 5000000, check_7dddee3249dd_45 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文
第七十五条　有下列情形之一的项目，可以优先列入年度立法计划：
（一）涉及推动本省高质量发展或者重点领域、新兴领域等亟需法规规范的；
（二）涉及重大民生事项或者社会关注度较高，亟需法规规范的；
（三）法律、行政法规规定由省级人民代表大会常务委员会制定实施办法的；
（四）相应的法律、行政法规已作修改，或者现行地方性法规已经不适应高质量发展需要，亟待修改的；
（五）其他需要优先列入的情形。
任一情形 · 「有下列情形之一的项目，可以优先列入年度立法计划：」
-/
def check_98337048664b_75 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_98337048664b_75 (x1 x2 x3 x4 x5 : Bool) :
    check_98337048664b_75 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_98337048664b_75, and_assoc]
example : (check_98337048664b_75 false false false false false, check_98337048664b_75 false false false false true, check_98337048664b_75 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文
第三十六条　本办法自2024年9月1日起施行。
施行日 · 「本办法自2024年9月1日起施行。」
-/
def check_8b1f4985a375_36 := reached 20240901
theorem rule_8b1f4985a375_36 (d : Nat) (h : check_8b1f4985a375_36 d) (later : Nat) (le : d ≤ later) :
    check_8b1f4985a375_36 later := reached_later h le
example : ¬ check_8b1f4985a375_36 20240831 ∧ check_8b1f4985a375_36 20240901 := by
  unfold check_8b1f4985a375_36 reached
  decide

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文
第十四条　经营者不得有下列行为：
（一）《中华人民共和国价格法》第十四条规定的不正当价格行为；
（二）不执行政府指导价、政府定价；
（三）不执行法定的价格干预措施、紧急措施；
（四）违反明码标价规定；
（五）违反价格管理规定的其他行为。
禁止行为 · 「经营者不得有下列行为：」
-/
def check_74eb9f6ab263_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_74eb9f6ab263_14 (x1 x2 x3 x4 x5 : Bool) :
    check_74eb9f6ab263_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_74eb9f6ab263_14, and_assoc]
example : (check_74eb9f6ab263_14 false false false false false, check_74eb9f6ab263_14 false false false false true, check_74eb9f6ab263_14 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文
第十五条　行政事业性单位不得有下列行为：
（一）超越管理权限制定、调整收费项目和标准及依此收费；
（二）无收费许可证或者超过规定的范围、标准收费；
（三）收费项目已取消或者停止征收，仍未停止收费，或者收费标准调整后，仍按照原标准收费；
（四）擅自将行政事业性收费转为经营服务性收费；
（五）未按照规定提供服务而收费；
（六）违反规定以保证金、抵押金、滞纳金、集资、赞助以及其他形式变相收费；
（七）利用职权或者垄断地位强行收费或者强迫接受有偿服务；
（八）违反规定代收费用；
（九）未按照规定公示收费；
（十）违反价格管理规定的其他行为。
禁止行为 · 「行政事业性单位不得有下列行为：」
-/
def check_74eb9f6ab263_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_74eb9f6ab263_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_74eb9f6ab263_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_74eb9f6ab263_15, and_assoc]
example : (check_74eb9f6ab263_15 false false false false false false false false false false, check_74eb9f6ab263_15 false false false false false false false false false true, check_74eb9f6ab263_15 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文
第二十四条　协商双方均有权以书面形式向对方提出工资集体协商要约，拟定协商的时间、地点和协商主要议题等事项。职工方的协商要约通过企业工会提出；没有建立工会的企业，职工可以在上一级工会的指导和帮助下提出集体协商要约。接受协商要约方应当自收到要约书之日起二十日内以书面形式答复，无正当理由不得拒绝、拖延。
日数余量 · 「自收到要约书之日起二十日内」
-/
def check_872e9c994410_24 := remaining .day 20
theorem rule_872e9c994410_24 (used : Nat) :
    (∃ r : Int, check_872e9c994410_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_872e9c994410_24 .day 19, check_872e9c994410_24 .day 20, check_872e9c994410_24 .day 21, check_872e9c994410_24 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文
第二十八条　双方协商代表就协商事项达成一致后七日内，由企业方制作工资专项集体合同草案。企业应当于十日内召开职工大会或者职工代表大会审议通过。
审议结果没有获得通过的，应当重新协商，直至获得职工大会或者职工代表大会通过。双方首席协商代表应当自通过之日起五日内签字盖章确认。
日数余量 · 「七日内」
-/
def check_872e9c994410_28 := remaining .day 7
theorem rule_872e9c994410_28 (used : Nat) :
    (∃ r : Int, check_872e9c994410_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_872e9c994410_28 .day 6, check_872e9c994410_28 .day 7, check_872e9c994410_28 .day 8, check_872e9c994410_28 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文
第二十九条　工资专项集体合同自确认之日起七日内，企业方应当将合同文本及相关材料报送企业所在地的人力资源和社会保障主管部门。报送的资料应包括：
（一）工资专项集体合同文本；
（二）企业营业执照复印件；
（三）协商双方授权委托书；
（四）职工（代表）大会通过工资专项集体合同草案的决议；
（五）双方协商代表名单。
人力资源和社会保障主管部门自收到工资专项集体合同之日起十五日未提出异议的，工资专项集体合同即行生效；提出修改意见的，协商双方应当就修改意见及时协商，并修改工资专项集体合同，重新报送人力资源和社会保障主管部门。
日数余量 · 「自确认之日起七日内」
-/
def check_872e9c994410_29 := remaining .day 7
theorem rule_872e9c994410_29 (used : Nat) :
    (∃ r : Int, check_872e9c994410_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_872e9c994410_29 .day 6, check_872e9c994410_29 .day 7, check_872e9c994410_29 .day 8, check_872e9c994410_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文
第三十条　工资专项集体合同生效后五日内，企业方和职工方应当向全体职工公告；企业方和职工方应当将工资专项集体合同分别报送上一级企业代表组织和上一级工会。
日数余量 · 「五日内」
-/
def check_872e9c994410_30 := remaining .day 5
theorem rule_872e9c994410_30 (used : Nat) :
    (∃ r : Int, check_872e9c994410_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_872e9c994410_30 .day 4, check_872e9c994410_30 .day 5, check_872e9c994410_30 .day 6, check_872e9c994410_30 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文
第二十四条　本条例自2020年12月1日起施行。
施行日 · 「本条例自2020年12月1日起施行。」
-/
def check_4b53a8c74d37_24 := reached 20201201
theorem rule_4b53a8c74d37_24 (d : Nat) (h : check_4b53a8c74d37_24 d) (later : Nat) (le : d ≤ later) :
    check_4b53a8c74d37_24 later := reached_later h le
example : ¬ check_4b53a8c74d37_24 20201130 ∧ check_4b53a8c74d37_24 20201201 := by
  unfold check_4b53a8c74d37_24 reached
  decide

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文
第二十七条　省、市、县人民政府及其有关部门应当优化不动产登记办事流程，精简办理环节，压缩办理时限，提高服务效率。
不动产登记主管部门办理一般登记、抵押登记业务时，在申请材料齐全并符合法定形式的情况下，应当在5个工作日内办结，不得要求申请人提交法定登记要件以外的材料。
工作日数余量 · 「5个工作日内」
-/
def check_40647c718fb4_27 := remaining .workday 5
theorem rule_40647c718fb4_27 (used : Nat) :
    (∃ r : Int, check_40647c718fb4_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_40647c718fb4_27 .workday 4, check_40647c718fb4_27 .workday 5, check_40647c718fb4_27 .workday 6, check_40647c718fb4_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文
第三十四条　行政执法机关对企业生产经营活动开展行政执法检查，应当遵守有关规定，并编制年度行政执法检查计划，经本级人民政府批准后方可开展。经批准的行政执法检查计划，应当向社会公开；未经批准的行政执法检查，不得开展。
同一行政执法机关对同一企业的执法检查，每年不得超过一次；同一系统的上级行政执法机关已对同一企业执法检查的，下级行政执法机关不得再次检查。多个行政执法机关对同一企业提出执法检查计划的，由同级司法行政部门协调，明确一个行政执法机关实行联合检查。
对法律、法规规定的食品药品安全、安全生产、公共安全、环境保护等直接涉及人民生命财产安全事项的随机检查，以及国家、省、市、县人民政府临时部署的执法检查，行政执法机关应当依法规范开展，检查结束后30日内向本级司法行政部门备案检查实施情况。
日数余量 · 「30日内」
-/
def check_40647c718fb4_34 := remaining .day 30
theorem rule_40647c718fb4_34 (used : Nat) :
    (∃ r : Int, check_40647c718fb4_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_40647c718fb4_34 .day 29, check_40647c718fb4_34 .day 30, check_40647c718fb4_34 .day 31, check_40647c718fb4_34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文
第十五条　单位应当根据实际发生的经济业务事项进行会计核算，填制会计凭证，登记会计账簿，编制财务会计报告。
单位不得以虚假的经济业务事项或者资料进行会计核算，不得有下列行为：
（一）伪造、变造会计凭证、会计账簿，编制虚假财务会计报告；隐匿或者故意销毁依法应当保存的会计凭证、会计账簿、财务会计报告；
（二）擅自改变会计要素的确认和计量标准；
（三）擅自改变财务会计报告编制基础、编制依据、编制原则和方法；
（四）设置账外账或者保留账外资金、资产；
（五）法律、法规禁止的其他行为。
禁止行为 · 「单位不得以虚假的经济业务事项或者资料进行会计核算，不得有下列行为：」
-/
def check_b2252afcbf85_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b2252afcbf85_15 (x1 x2 x3 x4 x5 : Bool) :
    check_b2252afcbf85_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b2252afcbf85_15, and_assoc]
example : (check_b2252afcbf85_15 false false false false false, check_b2252afcbf85_15 false false false false true, check_b2252afcbf85_15 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文
第三十二条　违反本条例规定，擅自改变会计要素的确认和计量标准，或者擅自改变财务会计报告编制基础、编制依据、编制原则和方法的，由财政部门责令限期改正，
对单位可以处3000元以上5万元以下的罚款；对直接负责的主管人员和其他直接责任人员，可以并处2000元以上2万元以下的罚款；情节严重的，由财政部门吊销会计人员会计从业资格证书；属于国家工作人员的，依法给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「3000元以上5万元以下的罚款」
-/
def check_b2252afcbf85_32 := inBand 300000 5000000
theorem rule_b2252afcbf85_32 (fen : Nat) :
    check_b2252afcbf85_32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_b2252afcbf85_32 299999, check_b2252afcbf85_32 300000, check_b2252afcbf85_32 5000000, check_b2252afcbf85_32 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文
第三十三条　经营者违反本条例规定，直接或者帮助其他经营者对商品、服务作虚假或者引人误解的商业宣传的，由监督检查部门责令停止违法行为，处二十万元以上一百万元以下的罚款；情节严重的，处一百万元以上二百万元以下的罚款，可以依法吊销营业执照。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_88c94f584724_33 := inBand 20000000 100000000
theorem rule_88c94f584724_33 (fen : Nat) :
    check_88c94f584724_33 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_88c94f584724_33 19999999, check_88c94f584724_33 20000000, check_88c94f584724_33 100000000, check_88c94f584724_33 100000001) =
    (false, true, true, false) := by decide

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文
第三十四条　经营者违反本条例规定，妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行的，由监督检查部门责令停止违法行为，处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上三百万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_88c94f584724_34 := inBand 10000000 50000000
theorem rule_88c94f584724_34 (fen : Nat) :
    check_88c94f584724_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_88c94f584724_34 9999999, check_88c94f584724_34 10000000, check_88c94f584724_34 50000000, check_88c94f584724_34 50000001) =
    (false, true, true, false) := by decide

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文
第三十六条　本条例自2024年2月1日起施行。
施行日 · 「本条例自2024年2月1日起施行。」
-/
def check_88c94f584724_36 := reached 20240201
theorem rule_88c94f584724_36 (d : Nat) (h : check_88c94f584724_36 d) (later : Nat) (le : d ≤ later) :
    check_88c94f584724_36 later := reached_later h le
example : ¬ check_88c94f584724_36 20240131 ∧ check_88c94f584724_36 20240201 := by
  unfold check_88c94f584724_36 reached
  decide

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文
第二十一条　对社会公共区域和技术防范重点单位的技防系统，任何单位和个人不得有下列行为：
（一）损坏或者擅自拆除技防系统；
（二）妨碍或者擅自中断技防系统的正常使用；
（三）擅自改变技防系统的用途和使用范围；
（四）删改或者破坏技防系统的运行程序和运行记录；
（五）破坏或者妨碍技防系统正常使用的其他行为。
禁止行为 · 「对社会公共区域和技术防范重点单位的技防系统，任何单位和个人不得有下列行为：」
-/
def check_e126017d3aba_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e126017d3aba_21 (x1 x2 x3 x4 x5 : Bool) :
    check_e126017d3aba_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e126017d3aba_21, and_assoc]
example : (check_e126017d3aba_21 false false false false false, check_e126017d3aba_21 false false false false true, check_e126017d3aba_21 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文
第二十二条　任何单位和个人不得有下列行为：
（一）买卖或者违法使用、传播采获信息；
（二）利用采获信息侵犯他人隐私权或者其他合法权益；
（三）擅自提供、复制、翻拍或者删改、隐匿、毁弃采获信息；
（四）违法使用采获信息的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_e126017d3aba_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e126017d3aba_22 (x1 x2 x3 x4 : Bool) :
    check_e126017d3aba_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e126017d3aba_22, and_assoc]
example : (check_e126017d3aba_22 false false false false, check_e126017d3aba_22 false false false true, check_e126017d3aba_22 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文
第十二条　具有下列情形之一的，不得招聘为辅警：
（一）曾被追究刑事责任或者涉嫌违法犯罪被立案调查、侦查、审查起诉或者审判尚未结案的；
（二）曾受到行政拘留、司法拘留处罚的；
（三）被开除公职、开除军籍或者因违纪违规被辞退解聘的；
（四）有较为严重个人不良信用记录的；
（五）从事辅警工作合同期未满擅自离职的；
（六）国家和本省规定的不适合从事警务辅助工作的其他情形。
任一情形 · 「具有下列情形之一的，不得招聘为辅警：」
-/
def check_5a79a9060513_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_5a79a9060513_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_5a79a9060513_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_5a79a9060513_12, and_assoc]
example : (check_5a79a9060513_12 false false false false false false, check_5a79a9060513_12 false false false false false true, check_5a79a9060513_12 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文
第三十七条　辅警有下列情形之一的，公安机关依法解除劳动合同：
（一）在试用期内被证明不符合录用条件或者考核不合格的；
（二）不能胜任工作，经过培训或者调整工作岗位，仍不能胜任工作的；
（三）年度考核不合格，经教育仍无明显改变，或者连续两个年度考核不合格的；
（四）严重违反公安机关管理制度的；
（五）利用辅警身份或者工作便利从事非法活动的；
（六）违反保密规定，泄露警务工作秘密的；
（七）受到行政拘留、司法拘留处罚或者有吸毒行为，或者被依法追究刑事责任的；
（八）违反法律法规、国家规定，或者劳动合同约定由公安机关解除劳动合同的其他情形。
任一情形 · 「辅警有下列情形之一的，公安机关依法解除劳动合同：」
-/
def check_5a79a9060513_37 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_5a79a9060513_37 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_5a79a9060513_37 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_5a79a9060513_37, and_assoc]
example : (check_5a79a9060513_37 false false false false false false false false, check_5a79a9060513_37 false false false false false false false true, check_5a79a9060513_37 true false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文
第四十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_5a79a9060513_43 := reached 20240101
theorem rule_5a79a9060513_43 (d : Nat) (h : check_5a79a9060513_43 d) (later : Nat) (le : d ≤ later) :
    check_5a79a9060513_43 later := reached_later h le
example : ¬ check_5a79a9060513_43 20231231 ∧ check_5a79a9060513_43 20240101 := by
  unfold check_5a79a9060513_43 reached
  decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第十四条　公路建设项目施工应当具备下列条件：
（一）项目已列入公路建设年度计划；
（二）施工图设计文件已经审批同意；
（三）建设资金已到位，并经交通运输主管部门确认；
（四）征用地、环保等手续已经审批，拆迁基本完成；
（五）施工、工程监理单位已依法确定；
（六）质量监督手续已经审批，保证质量和安全的措施已落实。
全部条件 · 「公路建设项目施工应当具备下列条件：」
-/
def check_fd7c93069473_14 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_fd7c93069473_14 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fd7c93069473_14 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_fd7c93069473_14, and_assoc]
example : (check_fd7c93069473_14 true true true true true true, check_fd7c93069473_14 true true true true true false, check_fd7c93069473_14 false true true true true true) =
    (true, false, false) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第三十一条　公路、公路用地范围内禁止下列行为：
（一）设置路障、棚屋、摊点、加油站以及维修、清洗、停放车辆场点；
（二）填塞、挖掘排水沟，在公路桥（涵）或者排水沟筑坝、设置闸门；
（三）在公路桥梁设置输送易燃、易爆、有毒气体和液体的管道；
（四）采石、取土、挖砂、烧窑、制坯；
（五）沤肥、打场、晒物、养殖、种植农产品；
（六）排放污水、倾倒堆放垃圾、淤泥、杂物或者其他非公路养护施工材料；
（七）其他损坏、污染公路和影响公路畅通的行为。
禁止行为 · 「公路、公路用地范围内禁止下列行为：」
-/
def check_fd7c93069473_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fd7c93069473_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fd7c93069473_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fd7c93069473_31, and_assoc]
example : (check_fd7c93069473_31 false false false false false false false, check_fd7c93069473_31 false false false false false false true, check_fd7c93069473_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第三十九条　违反本条例第二十三条规定，有下列行为之一的，由公路管理机构责令停止违法行为，并按照下列规定予以罚款：
（一）擅自占用、挖掘公路的，可以处3000元以上3万元以下罚款；
（二）擅自修建桥梁、渡槽或者架设、埋设管线、电缆等设施的，可以处1000元以上3万元以下罚款。
任一情形 · 「违反本条例第二十三条规定，有下列行为之一的，由公路管理机构责令停止违法行为，并按照下列规定予以罚款：」
-/
def check_fd7c93069473_39 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_fd7c93069473_39 (x1 x2 : Bool) :
    check_fd7c93069473_39 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_fd7c93069473_39]
example : (check_fd7c93069473_39 false false, check_fd7c93069473_39 false true, check_fd7c93069473_39 true false) =
    (false, true, true) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第四十条　有下列违法行为之一的，由公路管理机构责令停止违法行为，并按照下列规定予以罚款：
（一）违反本条例第二十五条规定，铁轮车、履带车和其他可能损害路面的机具擅自在公路上行驶的，可以处500元以上3万元以下罚款；
（二）违反本条例第二十六条规定，在公路上擅自超限行驶的，可以处1000元以上3万元以下罚款。
罚款区间 · 「500元以上3万元以下罚款」
-/
def check_fd7c93069473_40 := inBand 50000 3000000
theorem rule_fd7c93069473_40 (fen : Nat) :
    check_fd7c93069473_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 2950000 :=
  offset_iff 50000 3000000 fen (by decide)
example : (check_fd7c93069473_40 49999, check_fd7c93069473_40 50000, check_fd7c93069473_40 3000000, check_fd7c93069473_40 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第四十一条　违反本条例第二十九条规定，擅自在公路、公路用地范围内设置广告、标牌等非公路标志的，由公路管理机构责令限期拆除，可以处2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_fd7c93069473_41 := inBand 200000 2000000
theorem rule_fd7c93069473_41 (fen : Nat) :
    check_fd7c93069473_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fd7c93069473_41 199999, check_fd7c93069473_41 200000, check_fd7c93069473_41 2000000, check_fd7c93069473_41 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第四十二条　违反本条例第三十条规定，擅自增设道口的，由公路管理机构责令恢复原状，并按照下列规定予以罚款：
（一）在国道上增设平面交叉道口的，处1万元以上5万元以下罚款；
（二）在省道上增设平面交叉道口的，处5000元以上4万元以下罚款；
（三）在县道上增设平面交叉道口的，处3000元以上3万元以下罚款；
（四）在乡道上增设平面交叉道口的，处1000元以上2万元以下罚款；
（五）在村道上增设平面交叉道口的，处500元以上1万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def check_fd7c93069473_42 := inBand 1000000 5000000
theorem rule_fd7c93069473_42 (fen : Nat) :
    check_fd7c93069473_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fd7c93069473_42 999999, check_fd7c93069473_42 1000000, check_fd7c93069473_42 5000000, check_fd7c93069473_42 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第四十三条　违反本条例第三十一条规定，造成路面损坏、污染或者影响公路畅通的，由公路管理机构责令停止违法行为，可以处200元以上5000元以下罚款。
罚款区间 · 「200元以上5000元以下罚款」
-/
def check_fd7c93069473_43 := inBand 20000 500000
theorem rule_fd7c93069473_43 (fen : Nat) :
    check_fd7c93069473_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 480000 :=
  offset_iff 20000 500000 fen (by decide)
example : (check_fd7c93069473_43 19999, check_fd7c93069473_43 20000, check_fd7c93069473_43 500000, check_fd7c93069473_43 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文
第四十四条　违反本条例第三十二条规定，有下列行为之一的，由公路管理机构责令限期拆除，并按照下列规定予以罚款：
（一）在公路建筑控制区内修建建筑物、地面构筑物的，可以处1万元以上5万元以下罚款；
（二）擅自在公路建筑控制区内埋设管线、电缆等设施的，可以处5000元以上5万元以下罚款。
任一情形 · 「违反本条例第三十二条规定，有下列行为之一的，由公路管理机构责令限期拆除，并按照下列规定予以罚款：」
-/
def check_fd7c93069473_44 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_fd7c93069473_44 (x1 x2 : Bool) :
    check_fd7c93069473_44 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_fd7c93069473_44]
example : (check_fd7c93069473_44 false false, check_fd7c93069473_44 false true, check_fd7c93069473_44 true false) =
    (false, true, true) := by decide

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文
第十五条　超过期限无人认领的走失犬只，流浪犬只，单位或者个人自愿送交的犬只，以及除伤人外的原因被强制收容的犬只，经市、县动物卫生监督机构检疫合格的，可以由具备条件的单位或者个人领养。
自犬只被收容之日起三十日内无人领养的，视为无主犬只，由犬只收容场所会同动物保护组织等处理。
日数余量 · 「自犬只被收容之日起三十日内」
-/
def check_484b83c44705_15 := remaining .day 30
theorem rule_484b83c44705_15 (used : Nat) :
    (∃ r : Int, check_484b83c44705_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_484b83c44705_15 .day 29, check_484b83c44705_15 .day 30, check_484b83c44705_15 .day 31, check_484b83c44705_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文
第十六条　养犬的单位和个人应当遵守下列规定：
（一）携犬出户应当挂犬牌、束犬链，由完全民事行为能力人牵领或者陪伴牵领，并携带《养犬登记证》；
（二）携犬出户应当避让老年人、残疾人、孕妇和儿童；
（三）携犬乘坐电梯或者上下楼梯的，应当避开高峰时间并主动避让他人，并为犬只戴嘴套或者装入犬笼；
（四）犬只在户外排泄的粪便，应当即时清除；
（五）不得携犬乘坐除小型出租汽车以外的公共交通工具；
（六）不得妨碍、干扰他人的正常生活；
（七）不得遗弃、虐待犬只；
（八）不得转借、涂改、伪造和倒卖《养犬登记证》，遗失的应当申请补发；
（九）不得携带烈性犬进入养犬重点管理区，因免疫、诊疗等原因需要进入养犬重点管理区的，应当将其装入犬笼；
（十）不得危害他人人身安全，发生犬只伤人的，应当立即将受伤者送医疗机构诊治，并先行支付医疗费用；
（十一）犬只死亡或者转让后三十日内，应当到居住地或者单位所在地公安派出所办理有关手续；
（十二）履行养犬规定的其他义务。
日数余量 · 「三十日内」
-/
def check_484b83c44705_16 := remaining .day 30
theorem rule_484b83c44705_16 (used : Nat) :
    (∃ r : Int, check_484b83c44705_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_484b83c44705_16 .day 29, check_484b83c44705_16 .day 30, check_484b83c44705_16 .day 31, check_484b83c44705_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文
第七十八条　养老服务机构及其工作人员应当尊重老年人的人格尊严和人身财产权利，禁止有下列行为：
（一）歧视、恐吓、谩骂、侮辱、殴打、虐待、遗弃老年人；
（二）偷盗、骗取、索要或者故意损毁老年人的财物；
（三）泄露在服务活动中知悉的老年人的隐私；
（四）诱导、欺骗老年人消费和投资；
（五）其他违反法律、法规、公序良俗和职业道德的行为。
禁止行为 · 「养老服务机构及其工作人员应当尊重老年人的人格尊严和人身财产权利，禁止有下列行为：」
-/
def check_a83ad8cdf931_78 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a83ad8cdf931_78 (x1 x2 x3 x4 x5 : Bool) :
    check_a83ad8cdf931_78 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a83ad8cdf931_78, and_assoc]
example : (check_a83ad8cdf931_78 false false false false false, check_a83ad8cdf931_78 false false false false true, check_a83ad8cdf931_78 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文
第八十四条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_a83ad8cdf931_84 := reached 20261001
theorem rule_a83ad8cdf931_84 (d : Nat) (h : check_a83ad8cdf931_84 d) (later : Nat) (le : d ≤ later) :
    check_a83ad8cdf931_84 later := reached_later h le
example : ¬ check_a83ad8cdf931_84 20260930 ∧ check_a83ad8cdf931_84 20261001 := by
  unfold check_a83ad8cdf931_84 reached
  decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文
第九条　具有下列情形之一的，不予注册：
（一）刑事处罚期满后未经考试合格的；
（二）受注销、吊销兽医执业证书处罚，自注销、吊销决定之日起至申请注册之日止不满二年的；
（三）不在从事兽医活动合法单位工作的；
（四）患有人畜共患病的。
任一情形 · 「具有下列情形之一的，不予注册：」
-/
def check_dd716b4fb974_9 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_dd716b4fb974_9 (x1 x2 x3 x4 : Bool) :
    check_dd716b4fb974_9 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_dd716b4fb974_9, and_assoc]
example : (check_dd716b4fb974_9 false false false false, check_dd716b4fb974_9 false false false true, check_dd716b4fb974_9 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文
第十条　具有下列情形之一的，注销注册，废止兽医执业证书：
（一）死亡、依法被宣告失踪的；
（二）受刑事处罚的；
（三）受吊销兽医执业证书行政处罚的；
（四）暂停执业活动期满后，经考核仍不合格的；
（五）中止兽医执业活动一年以上的；
（六）逾期未申请重新注册的。
任一情形 · 「具有下列情形之一的，注销注册，废止兽医执业证书：」
-/
def check_dd716b4fb974_10 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_dd716b4fb974_10 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_dd716b4fb974_10 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_dd716b4fb974_10, and_assoc]
example : (check_dd716b4fb974_10 false false false false false false, check_dd716b4fb974_10 false false false false false true, check_dd716b4fb974_10 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文
第二十九条　违反本条例规定，具有下列情形之一的，没收违法所得，没收全部医疗器械、药物，可以并处5000元以上3万元以下罚款；违法所得超过3万元的，并处违法所得1倍以上5倍以下罚款。给他人造成损害的，依法承担赔偿责任：
（一）未取得兽医资格、执业证书和未经注册而从事兽医活动的；
（二）未取得动物诊疗许可证而从事诊疗活动的；
（三）兽医执业单位未按规定从事相关兽医活动的；
（四）非兽医执业单位从事兽医活动的。
罚款区间 · 「5000元以上3万元以下罚款」
-/
def check_dd716b4fb974_29 := inBand 500000 3000000
theorem rule_dd716b4fb974_29 (fen : Nat) :
    check_dd716b4fb974_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_dd716b4fb974_29 499999, check_dd716b4fb974_29 500000, check_dd716b4fb974_29 3000000, check_dd716b4fb974_29 3000001) =
    (false, true, true, false) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文
第三十条　违反本条例规定，具有下列行为之一的，没收违法所得，没收全部医疗器械、药物，可以并处4000元以上2万元以下罚款；违法所得超过2万元的，并处违法所得1倍以上3倍以下罚款。情节严重的，对兽医可以暂停执业活动三个月至六个月或者吊销其兽医执业证书；对动物诊疗单位、动物养殖场等单位内部设置的兽医室可以停业整顿三个月至六个月或者吊销动物诊疗许可证。给他人造成损害的，依法承担赔偿责任：
（一）未按注册和兽医执业证书规定内容从事兽医活动的；
（二）未按动物诊疗许可证规定内容从事兽医活动的；
（三）伪造、涂改、出租、转让兽医资格证书、兽医执业证书、动物诊疗许可证的；
（四）动物诊疗单位收治省以上畜牧兽医行政主管部门确定的疫病动物的；
（五）动物养殖场等单位内部设置的兽医室对外从事兽医活动的；
（六）违法使用预防兽用生物制品的。
罚款区间 · 「4000元以上2万元以下罚款」
-/
def check_dd716b4fb974_30 := inBand 400000 2000000
theorem rule_dd716b4fb974_30 (fen : Nat) :
    check_dd716b4fb974_30 fen = true ↔ 400000 ≤ fen ∧ fen - 400000 ≤ 1600000 :=
  offset_iff 400000 2000000 fen (by decide)
example : (check_dd716b4fb974_30 399999, check_dd716b4fb974_30 400000, check_dd716b4fb974_30 2000000, check_dd716b4fb974_30 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文
第三十二条　违反本条例规定，具有下列行为之一的，处2000元以上2万元以下罚款。对兽医可以并处暂停执业活动三个月至六个月，或者吊销其兽医执业证书：
（一）隐匿、伪造、转让、销毁或者出具与执业类别不相符以及与执业范围无关的证明、文书、资料的；
（二）违法公布动物疫情的；
（三）妨碍、逃避、拒绝动物防疫、防疫监督、兽医监督、考核和遇有紧急情况拒绝调遣的；
（四）未按规定使用有关药品的。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def check_dd716b4fb974_32 := inBand 200000 2000000
theorem rule_dd716b4fb974_32 (fen : Nat) :
    check_dd716b4fb974_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_dd716b4fb974_32 199999, check_dd716b4fb974_32 200000, check_dd716b4fb974_32 2000000, check_dd716b4fb974_32 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文
第三十三条　违反本条例规定，具有下列行为之一的，处500元以上2000元以下罚款。对兽医可以并处暂停执业活动一个月至三个月；情节严重的，吊销其兽医执业证书：
（一）未使用规定的病志记录、处方签、专用收据的；
（二）未按规定报告或者采取有效防治措施的；
（三）未按规定从事有关兽医活动的；
（四）未及时、如实按照规定填写、签署有关证明、文书、资料的。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_dd716b4fb974_33 := inBand 50000 200000
theorem rule_dd716b4fb974_33 (fen : Nat) :
    check_dd716b4fb974_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_dd716b4fb974_33 49999, check_dd716b4fb974_33 50000, check_dd716b4fb974_33 200000, check_dd716b4fb974_33 200001) =
    (false, true, true, false) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文
第三十六条　对不予核发兽医执业证书、注销注册和对行政处罚有异议或者不服的，可以在收到通知之日起60日内向作出决定部门的同级人民政府或者上一级畜牧兽医行政主管部门申请复议。对复议机关不予受理的裁决或者复议决定不服的，可以在接到不予受理决定书或者行政复议决定书之日起15日内依法向人民法院起诉。
不履行行政处罚决定，逾期又不申请复议、起诉的，作出处罚决定的机关可以申请
人民法院强制执行。
日数余量 · 「60日内」
-/
def check_dd716b4fb974_36 := remaining .day 60
theorem rule_dd716b4fb974_36 (used : Nat) :
    (∃ r : Int, check_dd716b4fb974_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_dd716b4fb974_36 .day 59, check_dd716b4fb974_36 .day 60, check_dd716b4fb974_36 .day 61, check_dd716b4fb974_36 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文
第二十二条　农业机械维修者应当具备与维修业务相适应的维修场地、设备和检测仪器以及具有农业机械维修职业技能的技术人员，取得县级农业机械化行政主管部门核发的《农业机械维修技术合格证》和工商行政管理部门核发的营业执照，并按照规定的技术等级和维修范围承揽业务。
办理《农业机械维修技术合格证》，应当向经营地的县级农业机械化行政主管部门提出申请，提交能够证明所具备条件的有关材料。县级农业机械化行政主管部门应当自收到申请材料之日起20日内作出是否批准的决定；不予批准的，应当书面说明理由。
日数余量 · 「自收到申请材料之日起20日内」
-/
def check_fe950581c609_22 := remaining .day 20
theorem rule_fe950581c609_22 (used : Nat) :
    (∃ r : Int, check_fe950581c609_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fe950581c609_22 .day 19, check_fe950581c609_22 .day 20, check_fe950581c609_22 .day 21, check_fe950581c609_22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文
第二十一条　农业承包合同有下列情形之一的，为无效合同：
（一）违反国家法律、法规、政策的；
（二）损害国家、集体利益和社会公共利益的；
（三）采取欺诈、胁迫或者其他不正当手段签订的；
（四）发包方无权发包或者其法定代表人违反本条例第九条、第十条规定的。
任一情形 · 「农业承包合同有下列情形之一的，为无效合同：」
-/
def check_77494c24e603_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_77494c24e603_21 (x1 x2 x3 x4 : Bool) :
    check_77494c24e603_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_77494c24e603_21, and_assoc]
example : (check_77494c24e603_21 false false false false, check_77494c24e603_21 false false false true, check_77494c24e603_21 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文
第二十六条　承包方有下列行为之一，造成合同不能履行或者不能完全履行的，应当承担违约责任：
（一）对承包的耕地、林木、果树等农业生产项目不履行合同约定义务，进行掠夺式经营或者撂荒弃管的；
（二）对承包的机械设备、运输工具等不按规定维修保养，造成机具损坏的；
（三）不按规定交纳税金和承包金，不执行承包收益分配办法的；
（四）私自改变合同约定用途的；
（五）未履行合同约定的其他义务的。
任一情形 · 「承包方有下列行为之一，造成合同不能履行或者不能完全履行的，应当承担违约责任：」
-/
def check_77494c24e603_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_77494c24e603_26 (x1 x2 x3 x4 x5 : Bool) :
    check_77494c24e603_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_77494c24e603_26, and_assoc]
example : (check_77494c24e603_26 false false false false false, check_77494c24e603_26 false false false false true, check_77494c24e603_26 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文
第二十七条　发包方有下列行为之一，造成合同不能履行或者不能完全履行的，应当承担违约责任：
（一）擅自变更或者解除合同的；
（二）不按合同约定提供生产条件和服务项目的；
（三）非法干预承包方正常生产经营造成经济损失的；
（四）未履行合同约定的其他义务的。
任一情形 · 「发包方有下列行为之一，造成合同不能履行或者不能完全履行的，应当承担违约责任：」
-/
def check_77494c24e603_27 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_77494c24e603_27 (x1 x2 x3 x4 : Bool) :
    check_77494c24e603_27 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_77494c24e603_27, and_assoc]
example : (check_77494c24e603_27 false false false false, check_77494c24e603_27 false false false true, check_77494c24e603_27 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文
第三十一条　违约金、赔偿金应当在明确责任后10日内偿付；超过规定期限的，按逾期付款处理。
日数余量 · 「10日内」
-/
def check_77494c24e603_31 := remaining .day 10
theorem rule_77494c24e603_31 (used : Nat) :
    (∃ r : Int, check_77494c24e603_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_77494c24e603_31 .day 9, check_77494c24e603_31 .day 10, check_77494c24e603_31 .day 11, check_77494c24e603_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文
第十六条　通过本省审定的主要农作物品种有下列情形之一的，经省农作物品种审定委员会审核确认后，撤销审定，由省农业农村主管部门发布公告，停止推广、销售：
（一）在使用过程中出现不可克服的严重缺陷的；
（二）种性严重退化或者失去生产利用价值的；
（三）未按照要求提供品种标准样品或者标准样品不真实的；
（四）以欺骗、伪造试验数据等不正当方式通过审定的；
（五）其他依法应当撤销审定的情形。
任一情形 · 「通过本省审定的主要农作物品种有下列情形之一的，经省农作物品种审定委员会审核确认后，撤销审定，由省农业农村主管部门发布公告，停止推广、销售：」
-/
def check_84f422e01734_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_84f422e01734_16 (x1 x2 x3 x4 x5 : Bool) :
    check_84f422e01734_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_84f422e01734_16, and_assoc]
example : (check_84f422e01734_16 false false false false false, check_84f422e01734_16 false false false false true, check_84f422e01734_16 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文
第三十八条　违反本条例规定，对已撤销引种备案的农作物品种进行推广、销售的，由农业农村主管部门责令停止违法行为，没收违法所得和种子，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_84f422e01734_38 := inBand 2000000 20000000
theorem rule_84f422e01734_38 (fen : Nat) :
    check_84f422e01734_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_84f422e01734_38 1999999, check_84f422e01734_38 2000000, check_84f422e01734_38 20000000, check_84f422e01734_38 20000001) =
    (false, true, true, false) := by decide

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文
第四十四条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_84f422e01734_44 := reached 20231201
theorem rule_84f422e01734_44 (d : Nat) (h : check_84f422e01734_44 d) (later : Nat) (le : d ≤ later) :
    check_84f422e01734_44 later := reached_later h le
example : ¬ check_84f422e01734_44 20231130 ∧ check_84f422e01734_44 20231201 := by
  unfold check_84f422e01734_44 reached
  decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文
第十七条　有下列情形之一的，动物卫生监督机构不予受理检疫申报：
（一）未按照国家和省兽医主管部门规定进行强制免疫或者不在有效保护期内的；
（二）未按照国家和省兽医主管部门规定需要进行实验室疫病监测、检测的，或者监测、检测结果不符合要求的；
（三）养殖档案相关记录不全的；
（四）国家和省兽医主管部门规定不予受理检疫申报的其他情形。
任一情形 · 「有下列情形之一的，动物卫生监督机构不予受理检疫申报：」
-/
def check_5f807ff1a5ba_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5f807ff1a5ba_17 (x1 x2 x3 x4 : Bool) :
    check_5f807ff1a5ba_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5f807ff1a5ba_17, and_assoc]
example : (check_5f807ff1a5ba_17 false false false false, check_5f807ff1a5ba_17 false false false true, check_5f807ff1a5ba_17 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文
第四十三条　违反本条例规定，有下列情形之一的，由动物卫生监督机构没收违法所得，收缴检疫证明、检疫标志或者畜禽标识，按照下列规定并处罚款：
（一）转让畜禽标识的，处五千元罚款；
（二）转让检疫证明、检疫标志的，处一万元罚款；
（三）变造检疫证明、检疫标志的，处二万元罚款；
（四）伪造检疫证明、检疫标志的，处三万元罚款。
任一情形 · 「违反本条例规定，有下列情形之一的，由动物卫生监督机构没收违法所得，收缴检疫证明、检疫标志或者畜禽标识，按照下列规定并处罚款：」
-/
def check_5f807ff1a5ba_43 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5f807ff1a5ba_43 (x1 x2 x3 x4 : Bool) :
    check_5f807ff1a5ba_43 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5f807ff1a5ba_43, and_assoc]
example : (check_5f807ff1a5ba_43 false false false false, check_5f807ff1a5ba_43 false false false true, check_5f807ff1a5ba_43 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文
第十六条　对涉嫌违反劳动法律、法规的行为，按照下列程序处理：
（一）登记立案；
（二）调查取证；
（三）经调查取证认为需要追究法律责任的，依法作出处理决定；对不能认定有违法行为的案件，予以撤销；
（四）制作处理决定书，并自签发之日起7日内送达用人单位。
日数余量 · 「自签发之日起7日内」
-/
def check_507fe8d4dca0_16 := remaining .day 7
theorem rule_507fe8d4dca0_16 (used : Nat) :
    (∃ r : Int, check_507fe8d4dca0_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_507fe8d4dca0_16 .day 6, check_507fe8d4dca0_16 .day 7, check_507fe8d4dca0_16 .day 8, check_507fe8d4dca0_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文
第十七条　劳动保障行政部门对违法行为的查处，应当自立案之日起60个工作日内结案；情况复杂需要延长的，经劳动保障行政部门负责人批准可以延长，但延长期不得超过30个工作日。
工作日数余量 · 「自立案之日起60个工作日内」
-/
def check_507fe8d4dca0_17 := remaining .workday 60
theorem rule_507fe8d4dca0_17 (used : Nat) :
    (∃ r : Int, check_507fe8d4dca0_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_507fe8d4dca0_17 .workday 59, check_507fe8d4dca0_17 .workday 60, check_507fe8d4dca0_17 .workday 61, check_507fe8d4dca0_17 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文
第二十条　用人单位非法招用未满16周岁的未成年人的，由劳动保障行政部门按招用人数处以每人2000元以上5000元以下罚款；情节严重的，由工商行政管理部门依法
吊销营业执照。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def check_507fe8d4dca0_20 := inBand 200000 500000
theorem rule_507fe8d4dca0_20 (fen : Nat) :
    check_507fe8d4dca0_20 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_507fe8d4dca0_20 199999, check_507fe8d4dca0_20 200000, check_507fe8d4dca0_20 500000, check_507fe8d4dca0_20 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文
第二十一条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_fe19e983ddc7_21 := reached 20211001
theorem rule_fe19e983ddc7_21 (d : Nat) (h : check_fe19e983ddc7_21 d) (later : Nat) (le : d ≤ later) :
    check_fe19e983ddc7_21 later := reached_later h le
example : ¬ check_fe19e983ddc7_21 20210930 ∧ check_fe19e983ddc7_21 20211001 := by
  unfold check_fe19e983ddc7_21 reached
  decide

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文
第十七条　本条例自2025年11月1日起施行。
施行日 · 「本条例自2025年11月1日起施行。」
-/
def check_d6cbd0c27456_17 := reached 20251101
theorem rule_d6cbd0c27456_17 (d : Nat) (h : check_d6cbd0c27456_17 d) (later : Nat) (le : d ≤ later) :
    check_d6cbd0c27456_17 later := reached_later h le
example : ¬ check_d6cbd0c27456_17 20251031 ∧ check_d6cbd0c27456_17 20251101 := by
  unfold check_d6cbd0c27456_17 reached
  decide

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文
第二十四条　国家机关工作人员，违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）包庇、纵容走私行为的；
（二）泄露举报人信息的；
（三）违法处理涉嫌走私货物、物品的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「国家机关工作人员，违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_cbac84cf4eac_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_cbac84cf4eac_24 (x1 x2 x3 x4 : Bool) :
    check_cbac84cf4eac_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_cbac84cf4eac_24, and_assoc]
example : (check_cbac84cf4eac_24 false false false false, check_cbac84cf4eac_24 false false false true, check_cbac84cf4eac_24 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文
第九条　单位和个人在生产建设等活动中发现化石的，应当保护现场，并及时向当地的县国土资源行政管理部门报告。县国土资源行政管理部门应当在接到报告之日起三日内提出处理意见，并将处理意见报省国土资源行政管理部门备案。遇有重大发现的，当地国土资源行政管理部门必须及时上报省国土资源行政管理部门，省国土资源行政管理部门应当在七日内提出处理意见。
依照前款规定发现的化石，任何单位或者个人不得哄抢、私分、藏匿。
日数余量 · 「三日内」
-/
def check_936531c486b1_9 := remaining .day 3
theorem rule_936531c486b1_9 (used : Nat) :
    (∃ r : Int, check_936531c486b1_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_936531c486b1_9 .day 2, check_936531c486b1_9 .day 3, check_936531c486b1_9 .day 4, check_936531c486b1_9 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文
第十五条　采掘单位在采掘活动结束后三十日内，应当将采掘获得的全部化石清单如实报采掘所在地的县国土资源行政管理部门备案。
采掘出的重点保护化石，应当交由省国土资源行政管理部门指定的国有化石博物馆或者其他符合规定条件的化石收藏单位保存；确有需要的，可以由有关科研机构或者高等院校保存。
采掘后不需收藏的非重点保护化石，由国土资源行政管理部门处置。具体办法由省国土资源行政管理部门另行制定。
日数余量 · 「三十日内」
-/
def check_936531c486b1_15 := remaining .day 30
theorem rule_936531c486b1_15 (used : Nat) :
    (∃ r : Int, check_936531c486b1_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_936531c486b1_15 .day 29, check_936531c486b1_15 .day 30, check_936531c486b1_15 .day 31, check_936531c486b1_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文
第十八条　化石科研机构利用我省化石进行科学研究的，应当在科研项目结束后三十日内向省国土资源行政管理部门提交科研报告副本；与国外组织、个人利用我省化石进行科学研究的，应当签订项目合作研究协议，合作研究中采集的化石归中方依法保存。
日数余量 · 「三十日内」
-/
def check_936531c486b1_18 := remaining .day 30
theorem rule_936531c486b1_18 (used : Nat) :
    (∃ r : Int, check_936531c486b1_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_936531c486b1_18 .day 29, check_936531c486b1_18 .day 30, check_936531c486b1_18 .day 31, check_936531c486b1_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文
第二十条　违反本条例规定，有下列行为之一的，由县级以上国土资源行政管理部门责令限期改正，并处以五百元以上两万元以下罚款；有违法所得的，予以没收：
（一）国有化石收藏单位法定代表人变更时，未办理馆藏化石移交手续的；
（二）采掘单位未将采掘获得的全部化石清单如实报国土资源行政管理部门备案的。
罚款区间 · 「五百元以上两万元以下罚款」
-/
def check_936531c486b1_20 := inBand 50000 2000000
theorem rule_936531c486b1_20 (fen : Nat) :
    check_936531c486b1_20 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_936531c486b1_20 49999, check_936531c486b1_20 50000, check_936531c486b1_20 2000000, check_936531c486b1_20 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文
第二十二条　违反本条例规定，国土资源行政管理部门及其化石管理机构的工作人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分：
（一）接到发现化石报告或者遇有重要发现不在规定时间内提出处理意见或者上报的；
（二）未按照规定审批采掘方案的；
（三）违反规定审查同意化石出国（境），给国家造成损失的；
（四）参与化石经营的；
（五）其他滥用职权、徇私舞弊的行为。
任一情形 · 「违反本条例规定，国土资源行政管理部门及其化石管理机构的工作人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分：」
-/
def check_936531c486b1_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_936531c486b1_22 (x1 x2 x3 x4 x5 : Bool) :
    check_936531c486b1_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_936531c486b1_22, and_assoc]
example : (check_936531c486b1_22 false false false false false, check_936531c486b1_22 false false false false true, check_936531c486b1_22 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第十一条　法人或者其他组织可以申请从事司法鉴定业务，设立鉴定机构。
申请设立鉴定机构应当符合下列条件：
（一）有符合规范的名称、符合司法鉴定要求的执业场所和不少于二十万元人民币的资金；
（二）有明确的业务范围；
（三）有在业务范围内进行司法鉴定所必需的仪器、设备；
（四）有在业务范围内进行司法鉴定所必需的依法通过计量认证或者实验室认可的检测实验室；
（五）每项司法鉴定业务有三名以上鉴定人；
（六）法律规定的其他条件。
全部条件 · 「申请设立鉴定机构应当符合下列条件：」
-/
def check_bd4bf52e716e_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_bd4bf52e716e_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bd4bf52e716e_11 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_bd4bf52e716e_11, and_assoc]
example : (check_bd4bf52e716e_11 true true true true true true, check_bd4bf52e716e_11 true true true true true false, check_bd4bf52e716e_11 false true true true true true) =
    (true, false, false) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第十四条　法人或者其他组织申请设立鉴定机构的，应当向所在地市司法行政部门提出申请。市司法行政部门应当自受理之日起二十日内，将申请材料报省司法行政部门审核。省司法行政部门应当自收到申请材料后二十日内，作出是否准予登记的决定。二十日内不能作出决定的，经本行政机关负责人批准，可以延长十日，并应当将延长期限的理由告知申请人。准予登记的，应当自登记之日起十日内向申请人颁发《司法鉴定许可证》；不予登记的，应当书面通知申请人并说明理由。
个人申请从事司法鉴定业务的，参照前款规定办理。准予登记的，由省司法行政部门向申请人颁发《司法鉴定人执业证》；不予登记的，书面通知申请人并说明理由。
省司法行政部门作出准予登记决定，依法需要专家评审的，所需时间不计算在前款规定的期限内。省司法行政部门应当将所需时间书面告知申请人。
日数余量 · 「自受理之日起二十日内」
-/
def check_bd4bf52e716e_14 := remaining .day 20
theorem rule_bd4bf52e716e_14 (used : Nat) :
    (∃ r : Int, check_bd4bf52e716e_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bd4bf52e716e_14 .day 19, check_bd4bf52e716e_14 .day 20, check_bd4bf52e716e_14 .day 21, check_bd4bf52e716e_14 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第十六条　鉴定机构或者鉴定人有下列情形之一的，省司法行政部门应当注销登记并予以公告：
（一）鉴定机构申请终止司法鉴定业务的；
（二）设立鉴定机构的法人或者其他组织依法终止的；
（三）鉴定机构解散的；
（四）《司法鉴定许可证》《司法鉴定人执业证》有效期届满未申请延续的；
（五）鉴定机构登记事项发生变化，不符合设立条件的；
（六）鉴定人申请终止鉴定执业的；
（七）鉴定人死亡或者丧失鉴定能力的；
（八）鉴定人个人专业技术资格被有关主管部门撤销的；
（九）无正当理由连续一年以上未开展司法鉴定业务的；
（十）法律、法规规定的其他情形。
任一情形 · 「鉴定机构或者鉴定人有下列情形之一的，省司法行政部门应当注销登记并予以公告：」
-/
def check_bd4bf52e716e_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_bd4bf52e716e_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_bd4bf52e716e_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_bd4bf52e716e_16, and_assoc]
example : (check_bd4bf52e716e_16 false false false false false false false false false false, check_bd4bf52e716e_16 false false false false false false false false false true, check_bd4bf52e716e_16 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第三十一条　鉴定机构应当在与委托人签订司法鉴定委托书生效之日起三十日内完成委托事项的鉴定。\
鉴定事项涉及复杂、疑难、特殊的技术问题或者检验过程需要较长时间的，经本机构负责人批准并书面通知委托人，完成司法鉴定的时间可以延长，延长时间不得超过三十日。\
鉴定机构与委托人对完成鉴定的时限另有约定的，从其约定。
日数余量 · 「三十日内」
-/
def check_bd4bf52e716e_31 := remaining .day 30
theorem rule_bd4bf52e716e_31 (used : Nat) :
    (∃ r : Int, check_bd4bf52e716e_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bd4bf52e716e_31 .day 29, check_bd4bf52e716e_31 .day 30, check_bd4bf52e716e_31 .day 31, check_bd4bf52e716e_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第四十三条　公民、法人和其他组织认为鉴定机构、鉴定人在执业活动中有违反本条例规定行为的，可以向市以上司法行政部门投诉。
司法行政部门应当自收到投诉材料之日起七日内，作出是否受理的决定，并书面告知投诉人或者其代理人。情况复杂的，可以适当延长作出受理决定的时间，但延长期限不得超过十五日，并应当将延长的理由告知投诉人。
市司法行政部门经调查后，认为被投诉人有应当给予行政处罚违法行为的，移送省司法行政部门依法作出处理。
司法行政部门应当自作出处理决定之日起七日内，将投诉处理结果书面告知投诉人、被投诉人。
日数余量 · 「自收到投诉材料之日起七日内」
-/
def check_bd4bf52e716e_43 := remaining .day 7
theorem rule_bd4bf52e716e_43 (used : Nat) :
    (∃ r : Int, check_bd4bf52e716e_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_bd4bf52e716e_43 .day 6, check_bd4bf52e716e_43 .day 7, check_bd4bf52e716e_43 .day 8, check_bd4bf52e716e_43 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第四十五条　鉴定机构有下列情形之一的，由省司法行政部门给予警告，责令限期改正，有违法所得的，没收违法所得，可以并处一万元以上二万元以下罚款；逾期未改正的，给予停止从事司法鉴定业务六个月以上一年以下的处罚：
（一）超出登记范围开展司法鉴定活动的;
（二）登记事项发生变化，未依法申请办理变更登记的;
（三）涂改、出借、出租、转让《司法鉴定许可证》的；
（四）不依法受理司法鉴定委托的；
（五）违反司法鉴定收费管理规定的；
（六）未按规定或者约定出具司法鉴定意见的；
（七）拒绝接受司法行政部门监督检查的；
（八）法律、法规规定的其他情形。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_bd4bf52e716e_45 := inBand 1000000 2000000
theorem rule_bd4bf52e716e_45 (fen : Nat) :
    check_bd4bf52e716e_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_bd4bf52e716e_45 999999, check_bd4bf52e716e_45 1000000, check_bd4bf52e716e_45 2000000, check_bd4bf52e716e_45 2000001) =
    (false, true, true, false) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第四十六条　鉴定人有下列情形之一的，由省司法行政部门给予警告，责令改正，有违法所得的，没收违法所得，可以并处五千元以上一万元以下罚款；情节严重的，给予停止从事司法鉴定业务六个月以上一年以下的处罚：
（一）同时在两个以上鉴定机构执业的;
（二）超出登记的执业类别从事司法鉴定业务的;
（三）涂改、出借、出租、转让《司法鉴定人执业证》的；
（四）违反鉴定程序规定或者标准、技术规范进行鉴定的；
（五）私自接受司法鉴定委托的；
（六）违反保密或者回避规定的;
（七）无正当理由，不按时或者拒绝出具司法鉴定意见的；
（八）拒绝履行司法鉴定援助义务的；
（九）法律、法规规定的其他情形。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_bd4bf52e716e_46 := inBand 500000 1000000
theorem rule_bd4bf52e716e_46 (fen : Nat) :
    check_bd4bf52e716e_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_bd4bf52e716e_46 499999, check_bd4bf52e716e_46 500000, check_bd4bf52e716e_46 1000000, check_bd4bf52e716e_46 1000001) =
    (false, true, true, false) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第四十九条　司法行政部门和有关国家机关工作人员有下列行为之一的，由其所在单位或者上级主管部门依法给予处分：
（一）违反法定条件和程序办理司法鉴定业务许可的；
（二）故意拖延或者不积极履行法定职责的；
（三）收受或者索取鉴定机构、鉴定人财物或者谋取其他不正当利益的；
（四）非法干预鉴定机构、鉴定人的司法鉴定活动的；
（五）违反规定进行司法鉴定委托的；
（六）有其他滥用职权、徇私舞弊、玩忽职守行为的。
任一情形 · 「司法行政部门和有关国家机关工作人员有下列行为之一的，由其所在单位或者上级主管部门依法给予处分：」
-/
def check_bd4bf52e716e_49 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bd4bf52e716e_49 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bd4bf52e716e_49 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bd4bf52e716e_49, and_assoc]
example : (check_bd4bf52e716e_49 false false false false false false, check_bd4bf52e716e_49 false false false false false true, check_bd4bf52e716e_49 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文
第五十一条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_bd4bf52e716e_51 := reached 20190101
theorem rule_bd4bf52e716e_51 (d : Nat) (h : check_bd4bf52e716e_51 d) (later : Nat) (le : d ≤ later) :
    check_bd4bf52e716e_51 later := reached_later h le
example : ¬ check_bd4bf52e716e_51 20181231 ∧ check_bd4bf52e716e_51 20190101 := by
  unfold check_bd4bf52e716e_51 reached
  decide

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文
第八条　规范性文件应当自公布之日起三十日内由制定机关报送备案，并提交下列备案文件：
（一）备案报告；
（二）公告或者政府令；
（三）规范性文件文本，修改或者废止决定；
（四）起草说明；
（五）依据对照表及其他参考资料。
报送备案时，应当一并报送备案文件的纸质文本和电子文本，一件一报。纸质文本应当统一格式、装订成册，一式五份。电子文本应当通过备案审查信息平台报送，符合规定的格式标准和要求。
制定机关应当在每年一月底前将上一年度制定、修改和废止的规范性文件目录报送备案审查的人民代表大会常务委员会。
日数余量 · 「自公布之日起三十日内」
-/
def check_21c4442da8a2_8 := remaining .day 30
theorem rule_21c4442da8a2_8 (used : Nat) :
    (∃ r : Int, check_21c4442da8a2_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_21c4442da8a2_8 .day 29, check_21c4442da8a2_8 .day 30, check_21c4442da8a2_8 .day 31, check_21c4442da8a2_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文
第六十四条　违反本条例规定，工程施工单位擅自倾倒、抛撒或者堆放工程施工过程中产生的建筑垃圾的，由环境卫生主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得。工程施工单位以外的单位或者个人擅自倾倒、抛撒或者堆放建筑垃圾的，由环境卫生主管部门责令改正，给予警告，并对单位处五千元以上五万元以下的罚款，对个人处二百元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_4ccffeecb6d9_64 := inBand 10000000 100000000
theorem rule_4ccffeecb6d9_64 (fen : Nat) :
    check_4ccffeecb6d9_64 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4ccffeecb6d9_64 9999999, check_4ccffeecb6d9_64 10000000, check_4ccffeecb6d9_64 100000000, check_4ccffeecb6d9_64 100000001) =
    (false, true, true, false) := by decide

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文
第六十七条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_4ccffeecb6d9_67 := reached 20241201
theorem rule_4ccffeecb6d9_67 (d : Nat) (h : check_4ccffeecb6d9_67 d) (later : Nat) (le : d ≤ later) :
    check_4ccffeecb6d9_67 later := reached_later h le
example : ¬ check_4ccffeecb6d9_67 20241130 ∧ check_4ccffeecb6d9_67 20241201 := by
  unfold check_4ccffeecb6d9_67 reached
  decide

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文
第十七条　各级人民政府及其有关部门应当加强再生水利用推广工作。鼓励单位和个人投资建设污水处理厂及再生水利用设施。
具有下列情形之一的，鼓励使用再生水：
（一）建筑施工、城市绿化、道路清扫、车辆冲洗和水冲厕所等用水；
（二）冷却、洗涤等工业生产用水；
（三）观赏性景观、湿地等环境用水；
（四）其他市政用水。
任一情形 · 「具有下列情形之一的，鼓励使用再生水：」
-/
def check_696461d51eb4_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_696461d51eb4_17 (x1 x2 x3 x4 : Bool) :
    check_696461d51eb4_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_696461d51eb4_17, and_assoc]
example : (check_696461d51eb4_17 false false false false, check_696461d51eb4_17 false false false true, check_696461d51eb4_17 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文
第二十五条　取用地下水的单位和个人擅自扩大取水指标取水的，由水行政主管部门责令改正，并处两万元以上十万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「两万元以上十万元以下罚款」
-/
def check_696461d51eb4_25 := inBand 2000000 10000000
theorem rule_696461d51eb4_25 (fen : Nat) :
    check_696461d51eb4_25 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_696461d51eb4_25 1999999, check_696461d51eb4_25 2000000, check_696461d51eb4_25 10000000, check_696461d51eb4_25 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文
第二十七条　未经批准开采地下水和在非应急情况下启用应急备用水源的地下水取水工程或者应急情况消除后未停止取水的，由水行政主管部门责令停止违法行为，限期采取补救措施，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_696461d51eb4_27 := inBand 5000000 10000000
theorem rule_696461d51eb4_27 (fen : Nat) :
    check_696461d51eb4_27 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_696461d51eb4_27 4999999, check_696461d51eb4_27 5000000, check_696461d51eb4_27 10000000, check_696461d51eb4_27 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文
第二十八条　新建、改建、扩建的建设项目需要取用地下水，有下列情形之一的，由县级以上人民政府有关部门责令限期改正，并按下列规定处以罚款：
（一）未安装节水设施取水的，处五万元以上十万元以下罚款；
（二）节水设施未验收或者验收不合格取水的，处两万元以上八万元以下罚款。
任一情形 · 「新建、改建、扩建的建设项目需要取用地下水，有下列情形之一的，由县级以上人民政府有关部门责令限期改正，并按下列规定处以罚款：」
-/
def check_696461d51eb4_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_696461d51eb4_28 (x1 x2 : Bool) :
    check_696461d51eb4_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_696461d51eb4_28]
example : (check_696461d51eb4_28 false false, check_696461d51eb4_28 false true, check_696461d51eb4_28 true false) =
    (false, true, true) := by decide

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文
第二十七条　对有下列行为之一的单位或个人，由县以上人民政府给予表彰和奖励：
（一）在地名管理工作中，取得显著成绩的；
（二）执行地名管理法律、法规、规章，做出突出贡献的；
（三）保护地名标志和检举揭发严重违反本条例行为有功的。
任一情形 · 「对有下列行为之一的单位或个人，由县以上人民政府给予表彰和奖励：」
-/
def check_30a7c90e68c7_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_30a7c90e68c7_27 (x1 x2 x3 : Bool) :
    check_30a7c90e68c7_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_30a7c90e68c7_27, and_assoc]
example : (check_30a7c90e68c7_27 false false false, check_30a7c90e68c7_27 false false true, check_30a7c90e68c7_27 true false false) =
    (false, true, true) := by decide

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文
第十九条　承储企业违反本条例，有下列行为之一的，由粮食和储备行政管理部门或者财政部门责令限期改正，给予警告，没收违法所得，处五十万元以上二百万元以下罚款；情节严重的，处二百万元以上五百万元以下罚款，并取消其承储资格；对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）虚报、瞒报地方储备粮数量、质量和品种；
（二）擅自混存或者串换地方储备粮品种、变更储存地点或者货位；
（三）因延误轮换、管理不善或者其他原因造成严重坏粮事故；
（四）通过以陈顶新、以次充好、虚假购销、虚假轮换、违规倒卖等方式，套取粮食价差和财政补贴，骗取信贷资金；
（五）挤占、挪用财政补贴和信贷资金；
（六）以地方储备粮及其相关设施设备办理抵质押贷款、提供担保或者清偿债务、进行期货实物交割；
（七）利用地方储备粮进行除政府委托的政策性任务以外的其他商业经营；
（八）擅自动用地方储备粮，拒不执行或者擅自改变地方储备粮收储、轮换计划和动用命令；
（九）其他直接或者间接影响地方储备粮安全的行为。
罚款区间 · 「五十万元以上二百万元以下罚款」
-/
def check_65ef02f4cd23_19 := inBand 50000000 200000000
theorem rule_65ef02f4cd23_19 (fen : Nat) :
    check_65ef02f4cd23_19 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (check_65ef02f4cd23_19 49999999, check_65ef02f4cd23_19 50000000, check_65ef02f4cd23_19 200000000, check_65ef02f4cd23_19 200000001) =
    (false, true, true, false) := by decide

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文
第二十一条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_65ef02f4cd23_21 := reached 20210801
theorem rule_65ef02f4cd23_21 (d : Nat) (h : check_65ef02f4cd23_21 d) (later : Nat) (le : d ≤ later) :
    check_65ef02f4cd23_21 later := reached_later h le
example : ¬ check_65ef02f4cd23_21 20210731 ∧ check_65ef02f4cd23_21 20210801 := by
  unfold check_65ef02f4cd23_21 reached
  decide

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文
第二十四条　违反本条例规定，有下列行为之一的，由县以上人民政府自然资源主管部门按照下列规定予以处罚：
（一）侵占、损毁、损坏地质环境监测设施的，责令停止违法行为，限期恢复原状或者采取补救措施，可处以3000元以上5万元以下罚款；构成犯罪的，依法追究刑事责任；
（二）擅自移动地质环境监测设施或者标志的，责令限期改正；逾期不改正的，可处以2000元以上2万元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由县以上人民政府自然资源主管部门按照下列规定予以处罚：」
-/
def check_cf5fb2bd5728_24 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_cf5fb2bd5728_24 (x1 x2 : Bool) :
    check_cf5fb2bd5728_24 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_cf5fb2bd5728_24]
example : (check_cf5fb2bd5728_24 false false, check_cf5fb2bd5728_24 false true, check_cf5fb2bd5728_24 true false) =
    (false, true, true) := by decide

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文
第二十五条　违反本条例规定，探矿权人对遗留的钻孔、探井、探槽、巷道或者形成的危岩、危坡未进行回填、封闭，或者未采取其他消除地质灾害隐患措施，造成地质环境破坏的，由县以上人民政府自然资源主管部门责令限期治理；逾期不治理或者治理达不到要求的，由县以上人民政府自然资源主管部门组织治理，费用由探矿权人承担，并可处以5000元以上5万元以下罚款；情节严重的，由原发证部门依法吊销勘查许可证。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_cf5fb2bd5728_25 := inBand 500000 5000000
theorem rule_cf5fb2bd5728_25 (fen : Nat) :
    check_cf5fb2bd5728_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cf5fb2bd5728_25 499999, check_cf5fb2bd5728_25 500000, check_cf5fb2bd5728_25 5000000, check_cf5fb2bd5728_25 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480
原文
第二十七条　违反本条例规定，采矿权人未依法履行矿山地质环境治理和恢复义务的，由县以上人民政府自然资源主管部门责令限期治理；逾期不治理的，由县以上人民政府自然资源主管部门组织治理，费用由采矿权人承担，并可以处5000元以上5万元以下罚款；情节严重的，由原发证部门依法吊销采矿许可证。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_cf5fb2bd5728_27 := inBand 500000 5000000
theorem rule_cf5fb2bd5728_27 (fen : Nat) :
    check_cf5fb2bd5728_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_cf5fb2bd5728_27 499999, check_cf5fb2bd5728_27 500000, check_cf5fb2bd5728_27 5000000, check_cf5fb2bd5728_27 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文
第二十一条　供热单位应当按照市发展改革部门核定的供热价格和计费办法收取热费，并使用税务部门统一印制的专用票据。
供热单位收取热费不得有下列行为：
（一）以分户供热前单位拖欠陈旧热费为由拒绝供热；
（二）以分户供热后原用户拖欠陈旧热费为由拒绝为新用户更名或者供热；
（三）因部分用户欠交热费，停止向相邻用户供热或者降低供热标准；
（四）实行与物业费、水电费等其他费用捆绑收取；
（五）因不交纳物业费、水电费等费用而拒收热费或者限制用热。
禁止行为 · 「供热单位收取热费不得有下列行为：」
-/
def check_0020b69fd860_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0020b69fd860_21 (x1 x2 x3 x4 x5 : Bool) :
    check_0020b69fd860_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0020b69fd860_21, and_assoc]
example : (check_0020b69fd860_21 false false false false false, check_0020b69fd860_21 false false false false true, check_0020b69fd860_21 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文
第三十九条　供热期满后三十日内，供热行政主管部门应当对供热单位的供热设施运行、维护服务以及安全管理等情况进行供热质量综合评价，将用户室温满意度测评列为评价的重要指标，并建立诚信档案。评价结果应当向社会公布。
日数余量 · 「三十日内」
-/
def check_0020b69fd860_39 := remaining .day 30
theorem rule_0020b69fd860_39 (used : Nat) :
    (∃ r : Int, check_0020b69fd860_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0020b69fd860_39 .day 29, check_0020b69fd860_39 .day 30, check_0020b69fd860_39 .day 31, check_0020b69fd860_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文
第二十八条　本条例自2022年2月1日起施行。
施行日 · 「本条例自2022年2月1日起施行。」
-/
def check_5989b6e871b5_28 := reached 20220201
theorem rule_5989b6e871b5_28 (d : Nat) (h : check_5989b6e871b5_28 d) (later : Nat) (le : d ≤ later) :
    check_5989b6e871b5_28 later := reached_later h le
example : ¬ check_5989b6e871b5_28 20220131 ∧ check_5989b6e871b5_28 20220201 := by
  unfold check_5989b6e871b5_28 reached
  decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文
第五十五条　违反本条例规定，瓶装燃气经营者有下列情形之一的，由燃气管理部门或者其他相关部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；涉嫌犯罪的，依法移送有关机关处理：
（一）未实行实名制销售的；
（二）向未签订供用气合同的燃气用户提供瓶装燃气的；
（三）违规向燃气用户提供气液双相气瓶或者液相瓶的；
（四）向不具备安全使用条件的场所提供瓶装燃气的；
（五）存放气瓶的场所与公共建筑和居民住宅建筑的距离不符合国家和省规定的安全要求的；
（六）在充装后的气瓶上未标明充装单位和服务电话的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_94644be9d427_55 := inBand 1000000 10000000
theorem rule_94644be9d427_55 (fen : Nat) :
    check_94644be9d427_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_94644be9d427_55 999999, check_94644be9d427_55 1000000, check_94644be9d427_55 10000000, check_94644be9d427_55 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文
第三十六条　禁止下列损害城镇绿化的行为：
（一）在树木上刻划、张贴或者悬挂物品；
（二）在施工等作业时借用树木作为支撑物或者固定物；
（三）剥损树皮、树干、挖根或者随意摘采果实、种子以及损毁花草；
（四）向树木旁或者绿地内排放、堆放污物垃圾、含有融雪剂的残雪，以及喷撒、倾倒或者排放有害污水、污油、融雪剂等影响植物生长的物质；
（五）在绿地内擅自设置广告牌或者搭建建筑物、构筑物；
（六）在绿地内采石、挖砂、取土、建坟、用火或者擅自种植农作物；
（七）损坏绿化设施；
（八）其他损害绿化的行为。
禁止行为 · 「禁止下列损害城镇绿化的行为：」
-/
def check_6dc80aa549da_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6dc80aa549da_36 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6dc80aa549da_36 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6dc80aa549da_36, and_assoc]
example : (check_6dc80aa549da_36 false false false false false false false false, check_6dc80aa549da_36 false false false false false false false true, check_6dc80aa549da_36 true false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文
第四十四条　违反本条例规定，有下列行为之一的，由城镇绿化行政主管部门责令停止违法行为、恢复原状，并可以按照下列规定处以罚款：
（一）在树木上刻划、贴张或者挂悬物品，以及剥损树皮、树干、挖根或者随意摘采果实、种子、损毁花草的，处一百元以上五百元以下罚款；
（二）在施工等作业时借用树木作为支撑物或者固定物的，处五百元以上一千元以下罚款；
（三）向树木旁或者绿地内排放、堆放污物垃圾、含有融雪剂的残雪，以及喷撒、倾倒或者排放有害污水、污油、融雪剂等影响植物生长物质的，处一千元以上二千元以下罚款；
（四）在绿地内擅自设置广告牌或者搭建建筑物、构筑物，以及采石、挖砂、取土、建坟、用火或者擅自种植农作物的，处二千元以上五千元以下罚款；
（五）损坏绿化设施的，处该设施价值三倍的罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由城镇绿化行政主管部门责令停止违法行为、恢复原状，并可以按照下列规定处以罚款：」
-/
def check_6dc80aa549da_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6dc80aa549da_44 (x1 x2 x3 x4 x5 : Bool) :
    check_6dc80aa549da_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6dc80aa549da_44, and_assoc]
example : (check_6dc80aa549da_44 false false false false false, check_6dc80aa549da_44 false false false false true, check_6dc80aa549da_44 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文
第四十五条　城镇绿化行政主管部门工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门依法给予行政处分：
（一）擅自变更绿线，改变绿地性质、用途的；
（二）未落实绿地保护和管理目标责任制以及履行考核责任的；
（三）违规办理临时占用绿地和砍伐、移植城镇树木以及迁移古树名木审批手续的；
（四）有其他玩忽职守、滥用职权、徇私舞弊行为的。
任一情形 · 「城镇绿化行政主管部门工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门依法给予行政处分：」
-/
def check_6dc80aa549da_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6dc80aa549da_45 (x1 x2 x3 x4 : Bool) :
    check_6dc80aa549da_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6dc80aa549da_45, and_assoc]
example : (check_6dc80aa549da_45 false false false false, check_6dc80aa549da_45 false false false true, check_6dc80aa549da_45 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省基层群众性自治组织工作清单管理规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
原文
第七条　对清单规定事项，按照法律、法规和国家、省统一规定可以进行检查考核评比的，乡镇人民政府、街道办事处应当科学设置考核指标，进行综合考核。在检查考核中不得有下列行为：
（一）设立一票否决事项；
（二）签订责任状，排名或者变相排名；
（三）以会议记录、制发文件、填报表格、台账记录、上传工作场景截图、录制视频等代替工作实绩考核；
（四）以调研、拉练等方式变相进行检查。
禁止行为 · 「在检查考核中不得有下列行为：」
-/
def check_f2ac13c1d25c_7 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f2ac13c1d25c_7 (x1 x2 x3 x4 : Bool) :
    check_f2ac13c1d25c_7 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f2ac13c1d25c_7, and_assoc]
example : (check_f2ac13c1d25c_7 false false false false, check_f2ac13c1d25c_7 false false false true, check_f2ac13c1d25c_7 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省基层群众性自治组织工作清单管理规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
原文
第八条　国家机关在履行清单管理职责时，不得有下列行为：
（一）将基层群众性自治组织作为环境整治、城市管理、行政执法、房屋征收、招商引资、安全生产、政务投诉处理等工作的责任主体；
（二）违反法律、法规或者国家、省统一规定设立村（社区）工作机制、要求专人专岗或者要求基层群众性自治组织对口挂牌；
（三）违反国家、省统一规定向基层群众性自治组织下达商业保险、报刊订阅等任务指标；
（四）未经市、县人民政府批准向基层群众性自治组织抽调或者借调工作人员；
（五）违反法律、法规或者国家、省统一规定，增加基层群众性自治组织负担的其他行为。
禁止行为 · 「国家机关在履行清单管理职责时，不得有下列行为：」
-/
def check_f2ac13c1d25c_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_f2ac13c1d25c_8 (x1 x2 x3 x4 x5 : Bool) :
    check_f2ac13c1d25c_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_f2ac13c1d25c_8, and_assoc]
example : (check_f2ac13c1d25c_8 false false false false false, check_f2ac13c1d25c_8 false false false false true, check_f2ac13c1d25c_8 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省基层群众性自治组织工作清单管理规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e
原文
第十一条　本规定自2022年10月1日起施行。
施行日 · 「本规定自2022年10月1日起施行。」
-/
def check_f2ac13c1d25c_11 := reached 20221001
theorem rule_f2ac13c1d25c_11 (d : Nat) (h : check_f2ac13c1d25c_11 d) (later : Nat) (le : d ≤ later) :
    check_f2ac13c1d25c_11 later := reached_later h le
example : ¬ check_f2ac13c1d25c_11 20220930 ∧ check_f2ac13c1d25c_11 20221001 := by
  unfold check_f2ac13c1d25c_11 reached
  decide

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文
第五十条　数据处理市场主体违反本条例规定，交易处理数据形成的数据产品和服务的，由市场监督管理部门或者相关行业主管部门按照职责责令改正，没收违法所得，交易金额不足一万元的，处五万元以上二十万元以下罚款；交易金额一万元以上的，处二十万元以上一百万元以下罚款。法律、行政法规另有规定的，从其规定。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_7cf02a14d973_50 := inBand 5000000 20000000
theorem rule_7cf02a14d973_50 (fen : Nat) :
    check_7cf02a14d973_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7cf02a14d973_50 4999999, check_7cf02a14d973_50 5000000, check_7cf02a14d973_50 20000000, check_7cf02a14d973_50 20000001) =
    (false, true, true, false) := by decide

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文
第五十四条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_7cf02a14d973_54 := reached 20220801
theorem rule_7cf02a14d973_54 (d : Nat) (h : check_7cf02a14d973_54 d) (later : Nat) (le : d ≤ later) :
    check_7cf02a14d973_54 later := reached_later h le
example : ¬ check_7cf02a14d973_54 20220731 ∧ check_7cf02a14d973_54 20220801 := by
  unfold check_7cf02a14d973_54 reached
  decide

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文
第六十四条　各级人民政府、生态环境主管部门和其他负有监督管理职责的部门，有下列情形之一的，由上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予政务处分：
（一）未按照规定制定、实施大气环境质量限期达标规划的；
（二）未依法审批建设项目环境影响评价文件的；
（三）违反规定核发排污许可证的；
（四）应当依法公开大气环境信息而未公开的；
（五）对大气环境违法行为包庇的；
（六）对重大大气环境违法案件或者突出的大气污染问题查处不力，导致严重后果的；
（七）对举报不及时处理或者泄露举报人相关信息的；
（八）应当移送公安机关立案侦查的大气污染案件不移送的；
（九）其他滥用职权、玩忽职守、徇私舞弊的。
任一情形 · 「各级人民政府、生态环境主管部门和其他负有监督管理职责的部门，有下列情形之一的，由上级主管机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予政务处分：」
-/
def check_c35d5f74b45e_64 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c35d5f74b45e_64 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c35d5f74b45e_64 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c35d5f74b45e_64, and_assoc]
example : (check_c35d5f74b45e_64 false false false false false false false false false, check_c35d5f74b45e_64 false false false false false false false false true, check_c35d5f74b45e_64 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文
第十五条　失业人员在领取失业保险金期间有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇：
（一）重新就业的；
（二）应征服兵役的；
（三）移居境外的；
（四）享受基本养老保险待遇的；
（五）被判刑收监执行或者被劳动教养的；
（六）无正当理由，拒不接受有关部门或者机构介绍的工作的；
（七）有法律、行政法规规定的其他情形的。
任一情形 · 「失业人员在领取失业保险金期间有下列情形之一的，停止领取失业保险金，并同时停止享受其他失业保险待遇：」
-/
def check_3aadb7c6210c_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3aadb7c6210c_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3aadb7c6210c_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3aadb7c6210c_15, and_assoc]
example : (check_3aadb7c6210c_15 false false false false false false false, check_3aadb7c6210c_15 false false false false false false true, check_3aadb7c6210c_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文
第七条　符合本条例第二条规定，有下列行为之一的，可以向见义勇为行为发生地的见义勇为基金会（协会）申报见义勇为行为：
（一）制止正在实施的危害国家安全、公共安全或者妨害社会管理秩序的违法犯罪行为的；
（二）制止正在实施的侵害国有财产、集体财产和他人的人身、财产安全的违法犯罪行为的；
（三）协助有关机关追捕、抓获犯罪嫌疑人、罪犯的；
（四）在抢险、救灾、救人活动中表现突出的；
（五）其他符合本条例第二条规定的行为。
任一情形 · 「符合本条例第二条规定，有下列行为之一的，可以向见义勇为行为发生地的见义勇为基金会（协会）申报见义勇为行为：」
-/
def check_d780a4c143d3_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_d780a4c143d3_7 (x1 x2 x3 x4 x5 : Bool) :
    check_d780a4c143d3_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_d780a4c143d3_7, and_assoc]
example : (check_d780a4c143d3_7 false false false false false, check_d780a4c143d3_7 false false false false true, check_d780a4c143d3_7 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文
第十条　对拟确认为见义勇为的，除确需保密外，县级见义勇为评审委员会应当将见义勇为人员及其主要事迹通过媒体或者网络向社会公示，公示期限为七日。
对公示期届满无异议或者经审查异议不成立的，由县级见义勇为评审委员会交由同级公安机关予以书面确认；不予确认为见义勇为行为的，应当向申报人书面说明。
申报人对不予确认有异议的，可以自收到不予确认书面说明之日起十个工作日内，向市级见义勇为工作主管部门申诉。市级见义勇为工作主管部门应当自收到申诉之日起三十个工作日内，完成调查、核实工作，并将核实结果书面告知申报人和县级见义勇为工作主管部门。
工作日数余量 · 「自收到不予确认书面说明之日起十个工作日内」
-/
def check_d780a4c143d3_10 := remaining .workday 10
theorem rule_d780a4c143d3_10 (used : Nat) :
    (∃ r : Int, check_d780a4c143d3_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_d780a4c143d3_10 .workday 9, check_d780a4c143d3_10 .workday 10, check_d780a4c143d3_10 .workday 11, check_d780a4c143d3_10 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文
第十一条　县级见义勇为工作主管部门对事迹比较突出的，应当向县级人民政府申报奖励。认为符合市级奖励标准的，应当向市级见义勇为工作主管部门进行申报。市级见义勇为工作主管部门认为符合省级奖励标准的，应当向省级见义勇为工作主管部门进行申报。
上一级见义勇为工作主管部门接到申报后，应当在三十个工作日内完成复核工作，符合奖励标准的，报本级人民政府批准；不符合奖励标准的，书面通知申报单位。
工作日数余量 · 「三十个工作日内」
-/
def check_d780a4c143d3_11 := remaining .workday 30
theorem rule_d780a4c143d3_11 (used : Nat) :
    (∃ r : Int, check_d780a4c143d3_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_d780a4c143d3_11 .workday 29, check_d780a4c143d3_11 .workday 30, check_d780a4c143d3_11 .workday 31, check_d780a4c143d3_11 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文
第四条　娱乐场所取得营业执照后，应当在15日内向所在地县级公安部门备案。
娱乐场所改建、扩建营业场所或者变更场地、主要设施设备、投资人员，或者变更娱乐经营许可证载明的事项的，应当依法向公安部门备案。
日数余量 · 「15日内」
-/
def check_444a3ba97230_4 := remaining .day 15
theorem rule_444a3ba97230_4 (used : Nat) :
    (∃ r : Int, check_444a3ba97230_4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_444a3ba97230_4 .day 14, check_444a3ba97230_4 .day 15, check_444a3ba97230_4 .day 16, check_444a3ba97230_4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文
第二十五条　幼儿园应当以游戏为基本活动，提供多功能的游戏材料，寓教于乐。
禁止幼儿园实施下列行为：
（一）组织入园考试或者变相考试；
（二）实行小学化教育，布置家庭作业，要求家长购买教材、教学辅导材料、参加应当由幼儿园完成的任务；
（三）举办以超前教育和定向强化训练为目的的兴趣班、特长班、实验班等；
（四）组织儿童参加营利性或者无安全保障的活动；
（五）其他有损儿童身心健康的行为。
禁止行为 · 「禁止幼儿园实施下列行为：」
-/
def check_c9f258317277_25 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c9f258317277_25 (x1 x2 x3 x4 x5 : Bool) :
    check_c9f258317277_25 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c9f258317277_25, and_assoc]
example : (check_c9f258317277_25 false false false false false, check_c9f258317277_25 false false false false true, check_c9f258317277_25 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文
第二十六条　保育教育人员和其他教职工应当尊重、关爱和平等对待儿童，保护儿童人身安全。
禁止幼儿园教职工实施下列行为：
（一）打骂、恐吓、侮辱、虐待、歧视儿童，或者指使他人实施此类体罚、变相体罚行为；
（二）向儿童宣讲有恐怖、暴力、迷信等内容的故事；
（三）播放不适宜儿童观看的影像；
（四）向家长索取财物或者要求提供其他便利，随意扣留、没收儿童物品；
（五）其他侵犯儿童人身权利或者损害儿童身心健康的行为。
禁止行为 · 「禁止幼儿园教职工实施下列行为：」
-/
def check_c9f258317277_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c9f258317277_26 (x1 x2 x3 x4 x5 : Bool) :
    check_c9f258317277_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c9f258317277_26, and_assoc]
example : (check_c9f258317277_26 false false false false false, check_c9f258317277_26 false false false false true, check_c9f258317277_26 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文
第五十条　本条例自2017年9月1日起施行。
施行日 · 「本条例自2017年9月1日起施行。」
-/
def check_c9f258317277_50 := reached 20170901
theorem rule_c9f258317277_50 (d : Nat) (h : check_c9f258317277_50 d) (later : Nat) (le : d ≤ later) :
    check_c9f258317277_50 later := reached_later h le
example : ¬ check_c9f258317277_50 20170831 ∧ check_c9f258317277_50 20170901 := by
  unfold check_c9f258317277_50 reached
  decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文
第六十二条　危险物品的生产、经营、储存单位以及矿山、金属冶炼、城市轨道交通运营、船舶修造、建筑施工单位，违反本条例规定有下列行为之一的，责令限期改正，并可处五万元以下的罚款；逾期未改正的，处五万元以上十万元以下的罚款，对直接负责的主管人员和其他直接责任人员处一万元以上二万元以下的罚款：
（一）未建立应急救援组织或者指定兼职的应急救援人员、与专职应急队伍签订应急救援协议的；
（二）未配备必要的应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转的。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_bc112a34703f_62 := inBand 5000000 10000000
theorem rule_bc112a34703f_62 (fen : Nat) :
    check_bc112a34703f_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bc112a34703f_62 4999999, check_bc112a34703f_62 5000000, check_bc112a34703f_62 10000000, check_bc112a34703f_62 10000001) =
    (false, true, true, false) := by decide

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文
第三十八条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_882c7199b59d_38 := reached 20240101
theorem rule_882c7199b59d_38 (d : Nat) (h : check_882c7199b59d_38 d) (later : Nat) (le : d ≤ later) :
    check_882c7199b59d_38 later := reached_later h le
example : ¬ check_882c7199b59d_38 20231231 ∧ check_882c7199b59d_38 20240101 := by
  unfold check_882c7199b59d_38 reached
  decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文
第二十二条　有下列行为之一的，由县以上人民政府人民防空主管部门责令限期改正，并处以罚款；造成损失的，应当依法赔偿：
（一）侵占人民防空工程或者拆除人民防空工程拒不补建，不足100平方米的，对个人处1000元以上3000元以下罚款，对单位处1万元以上3万元以下罚款；100平方米以上的，对个人处3000元以上5000元以下罚款，对单位处3万元以上5万元以下罚款；
（二）不按照国家规定的防护标准和质量标准修建人民防空工程的，对个人处3000元以上5000元以下罚款，对单位处3万元以上5万元以下罚款；
（三）违反国家规定，改变人民防空工程主体结构的、覆盖人民防空工程测量标志或者擅自在人民防空工程周围施工危害人民防空工程安全和使用效能的、向人民防空工程内排泄废水、废气或者倾倒废弃物的，对个人处1000元以上3000元以下罚款，对单位处1万元以上3万元以下罚款；
（四）占用人民防空通信专用频率、使用与防空警报相同音响信号或者擅自拆除人民防空通信、警报设备设施以及阻挠安装人民防空通信警报设备设施拒不改正的，对个人处1000元以上5000元以下罚款，对单位处1万元以上5万元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_20e410d2e192_22 := inBand 100000 500000
theorem rule_20e410d2e192_22 (fen : Nat) :
    check_20e410d2e192_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_20e410d2e192_22 99999, check_20e410d2e192_22 100000, check_20e410d2e192_22 500000, check_20e410d2e192_22 500001) =
    (false, true, true, false) := by decide

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文
第三条　有下列情形之一的项目，禁止实施转化：
（一）污染环境、浪费资源、破坏生态平衡以及危害生命健康的；
（二）国家规定限制使用、限期淘汰或者法律、法规明令禁止的；
（三）损害国家利益或者社会公共利益的。
任一情形 · 「有下列情形之一的项目，禁止实施转化：」
-/
def check_41c39ffe8a20_3 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_41c39ffe8a20_3 (x1 x2 x3 : Bool) :
    check_41c39ffe8a20_3 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_41c39ffe8a20_3, and_assoc]
example : (check_41c39ffe8a20_3 false false false, check_41c39ffe8a20_3 false false true, check_41c39ffe8a20_3 true false false) =
    (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文
第七条　以家庭承包方式取得承包地的农户，按照下列程序取得土地承包经营权证或者林权证：
（一）发包方自签订全部承包合同之日起5日内将承包合同报乡（镇）人民政府；
（二）乡（镇）人民政府自收到承包合同之日起15日内登记完毕，报县农业农村或者林业草原行政主管部门；
（三）县农业农村或者林业草原行政主管部门自收到登记材料之日起20日内审核完毕，报县人民政府；
（四）县人民政府自收到审核材料之日起20日内颁发土地承包经营权证或者林权证。
承包方家庭成员分户并分别签订承包合同的，依照前款规定办理土地承包经营权证或者林权证变更手续。
日数余量 · 「自签订全部承包合同之日起5日内」
-/
def check_06a8b8388e5b_7 := remaining .day 5
theorem rule_06a8b8388e5b_7 (used : Nat) :
    (∃ r : Int, check_06a8b8388e5b_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_06a8b8388e5b_7 .day 4, check_06a8b8388e5b_7 .day 5, check_06a8b8388e5b_7 .day 6, check_06a8b8388e5b_7 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文
第二十一条　任何单位、组织和个人均有权投诉、举报违反《土地承包法》和本办法的行为。对投诉、举报案件，乡（镇）人民政府或者县级以上农业农村、林业草原等行政主管部门应当在3日内决定是否受理；不予受理的，应当书面告知理由。
日数余量 · 「3日内」
-/
def check_06a8b8388e5b_21 := remaining .day 3
theorem rule_06a8b8388e5b_21 (used : Nat) :
    (∃ r : Int, check_06a8b8388e5b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_06a8b8388e5b_21 .day 2, check_06a8b8388e5b_21 .day 3, check_06a8b8388e5b_21 .day 4, check_06a8b8388e5b_21 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文
第三十四条　有下列行为之一的，依照《农民专业合作社法》和其他有关法律、法规追究法律责任：
（一）非法干预农民专业合作社内部事务或者农民专业合作社及其成员生产经营活动的；
（二）平调、挪用、截留、私分或者以其他方式侵占农民专业合作社及其成员合法财产的；
（三）非法向农民专业合作社及其成员集资、收费、罚款和摊派的；
（四）强迫农民专业合作社及其成员接受有偿服务的；
（五）对不符合规定条件的农民专业合作社的登记申请予以登记，或者对符合规定条件的登记申请不予登记的；
（六）其他侵害农民专业合作社及其成员合法权益的行为。
任一情形 · 「有下列行为之一的，依照《农民专业合作社法》和其他有关法律、法规追究法律责任：」
-/
def check_7ce4974ab7a9_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_7ce4974ab7a9_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_7ce4974ab7a9_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_7ce4974ab7a9_34, and_assoc]
example : (check_7ce4974ab7a9_34 false false false false false false, check_7ce4974ab7a9_34 false false false false false true, check_7ce4974ab7a9_34 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文
第七十三条　本办法自2025年8月1日起施行。
施行日 · 「本办法自2025年8月1日起施行。」
-/
def check_2f9819b82902_73 := reached 20250801
theorem rule_2f9819b82902_73 (d : Nat) (h : check_2f9819b82902_73 d) (later : Nat) (le : d ≤ later) :
    check_2f9819b82902_73 later := reached_later h le
example : ¬ check_2f9819b82902_73 20250731 ∧ check_2f9819b82902_73 20250801 := by
  unfold check_2f9819b82902_73 reached
  decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第九条　城市可以根据总体规划，编制局部地区的分区规划，控制和确定不同地段的土地使用性质、居住人口的分布与密度、建设用地的建筑容量等控制指标，以及城市道路系统与对外交通设施、城市河流和绿地系统、文物古迹与风景名胜、城镇各类工程管线及重要设施的位置和控制范围。
分区规划由所在城市城乡规划主管部门组织编制，由所在城市人民政府审批。
分区规划，应当自批准之日起30日内报本级人民代表大会常务委员会和上一级人民政府备案。
日数余量 · 「自批准之日起30日内」
-/
def check_13dc0411ae5a_9 := remaining .day 30
theorem rule_13dc0411ae5a_9 (used : Nat) :
    (∃ r : Int, check_13dc0411ae5a_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_13dc0411ae5a_9 .day 29, check_13dc0411ae5a_9 .day 30, check_13dc0411ae5a_9 .day 31, check_13dc0411ae5a_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第十六条　城乡规划报送审批前，组织编制机关应当依法将城乡规划草案予以公告，并采取召开论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
城乡规划组织编制机关应当在城乡规划批准后15日内向社会公布。法律、行政法规规定不得公开的内容除外。
经批准的城乡规划，由组织编制机关按照国家和省的有关规定，报送城乡建设档案管理机构存档。
日数余量 · 「15日内」
-/
def check_13dc0411ae5a_16 := remaining .day 15
theorem rule_13dc0411ae5a_16 (used : Nat) :
    (∃ r : Int, check_13dc0411ae5a_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_13dc0411ae5a_16 .day 14, check_13dc0411ae5a_16 .day 15, check_13dc0411ae5a_16 .day 16, check_13dc0411ae5a_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第十九条　有下列情形之一的，城乡规划组织编制机关可依照《城乡规划法》规定的权限和程序，组织修改近期建设规划、控制性详细规划：
（一）总体规划修改后，需要修改的；
（二）重大建设项目选址影响规划用地功能与布局的；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，城乡规划组织编制机关可依照《城乡规划法》规定的权限和程序，组织修改近期建设规划、控制性详细规划：」
-/
def check_13dc0411ae5a_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_13dc0411ae5a_19 (x1 x2 x3 : Bool) :
    check_13dc0411ae5a_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_13dc0411ae5a_19, and_assoc]
example : (check_13dc0411ae5a_19 false false false, check_13dc0411ae5a_19 false false true, check_13dc0411ae5a_19 true false false) =
    (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第二十七条　依法需要申请核发选址意见书的建设项目，城乡规划主管部门受理申请后，按照城乡规划要求进行审查，对项目选址符合城乡规划要求的，应当自受理申请之日起20日内核发建设项目选址意见书；对不符合城乡规划要求的，不予核发；告知申请人并书面说明理由。
日数余量 · 「自受理申请之日起20日内」
-/
def check_13dc0411ae5a_27 := remaining .day 20
theorem rule_13dc0411ae5a_27 (used : Nat) :
    (∃ r : Int, check_13dc0411ae5a_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_13dc0411ae5a_27 .day 19, check_13dc0411ae5a_27 .day 20, check_13dc0411ae5a_27 .day 21, check_13dc0411ae5a_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第三十一条　在乡、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设的，建设单位或者个人应当依法申请核发乡村建设规划许可证。
建设单位或者个人应当持经有关部门审批、核准或者备案的文件、标明拟建项目用地范围的规定比例尺地形图、建设工程设计方案（包括图纸和说明，下同）、有关村民委员会意见等材料，向所在地乡或者镇人民政府提出书面申请。乡或者镇人民政府对提交的材料进行初审。对材料齐全的，提出初审意见；对材料不齐全的，一次性告知其应当补正的有关材料。
乡、镇人民政府将初审意见及该建设项目相关材料一并报市、县城乡规划主管部门。市、县城乡规划主管部门依据乡、村庄规划对建设项目进行核查，对符合乡、村庄规划要求及国家有关规范、标准的，应当自收到初审意见及相关材料之日起20日内核发乡村建设规划许可证；对不符合乡、村庄规划要求及国家有关规范、标准的，不予核发，告知申请人并书面说明理由。
日数余量 · 「自收到初审意见及相关材料之日起20日内」
-/
def check_13dc0411ae5a_31 := remaining .day 20
theorem rule_13dc0411ae5a_31 (used : Nat) :
    (∃ r : Int, check_13dc0411ae5a_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_13dc0411ae5a_31 .day 19, check_13dc0411ae5a_31 .day 20, check_13dc0411ae5a_31 .day 21, check_13dc0411ae5a_31 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第三十二条　在乡、村庄规划区内使用空闲地和其他非农用地进行农村村民住宅建设的，建房村民应当依法申请核发乡村建设规划许可证。
建房村民持拟建住房用地的有关证明文件、村民委员会意见、房屋建筑通用图集、有效身份证件等材料向所在乡或者镇人民政府提出书面申请。乡或者镇人民政府应当自受理申请之日起10日内进行初步审查，提出初审意见，并将初审意见及有关材料报县城乡规划主管部门。
县城乡规划主管部门依据乡、村庄规划进行审查，对符合乡、村庄规划要求及国家有关规范、标准的，应当自收到初审意见及相关材料之日起20日内核发乡村建设规划许可证；对不符合乡、村庄规划要求及国家有关规范、标准的，不予核发，告知申请人并书面说明理由。
日数余量 · 「自受理申请之日起10日内」
-/
def check_13dc0411ae5a_32 := remaining .day 10
theorem rule_13dc0411ae5a_32 (used : Nat) :
    (∃ r : Int, check_13dc0411ae5a_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_13dc0411ae5a_32 .day 9, check_13dc0411ae5a_32 .day 10, check_13dc0411ae5a_32 .day 11, check_13dc0411ae5a_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第三十三条　在乡、村庄规划区内使用原有宅基地进行农村村民住宅建设的，建房村民应当依法申请核发乡村建设规划许可证。
建房村民持原有宅基地的证明文件、村民会议讨论通过的意见、身份证等材料向所在乡或者镇人民政府提出书面申请；建设两层（含两层）以上住宅的，还应当提交项目设计方案。
建设一层住宅的，乡或者镇人民政府应当自受理申请之日起10日内依据乡、村庄规
划及土地利用规划进行核查，对符合规划要求的，核发乡村建设规划许可证；对不符合规划要求的，不予核发，告知申请人并书面说明理由。建设两层（含两层）以上住宅的，经乡或者镇人民政府初审后，报县城乡规划主管部门。县城乡规划主管部门应当依据乡、村庄规划、土地利用规划及国家有关规范、标准进行核查，符合规划要求及国家有关规范、标准的，县城乡规划主管部门应当自收到初审意见及相关材料之日起10日内核发乡村建设规划许可证；对不符合规划要求及国家有关规范、标准的，不予核发，告知申请人并书面说明理由。
日数余量 · 「自受理申请之日起10日内」
-/
def check_13dc0411ae5a_33 := remaining .day 10
theorem rule_13dc0411ae5a_33 (used : Nat) :
    (∃ r : Int, check_13dc0411ae5a_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_13dc0411ae5a_33 .day 9, check_13dc0411ae5a_33 .day 10, check_13dc0411ae5a_33 .day 11, check_13dc0411ae5a_33 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第三十四条　建筑工程严重影响规划实施且无法采取改正措施消除对规划实施影响，有下列情形之一的，任何组织、单位和个人不得进行建设活动，城乡规划主管部门不得核发规划许可证：
（一）擅自改变城乡规划已经确定的道路、广场、公共绿地、文物保护区、风景名胜区及体育场、学校等重要公共设施用地的；
（二）压占堤岸、堤岸保护地、河滩地、防洪沟渠、地下管线、地下文物古迹的；
（三）在高压供电走廊规定禁建范围、水源保护区域的；
（四）危及相邻建筑物、地下工程安全，污染环境，采取措施无法消除危险的；
（五）影响航空器飞行安全、电信通道安全的；
（六）严重损害重点文物建筑、具有城市特色风貌的街区及主要街道景观的；
（七）不符合国家强制性规范的；
（八）法律、法规规定的其他行为。
任一情形 · 「建筑工程严重影响规划实施且无法采取改正措施消除对规划实施影响，有下列情形之一的，任何组织、单位和个人不得进行建设活动，城乡规划主管部门不得核发规划许可证：」
-/
def check_13dc0411ae5a_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_13dc0411ae5a_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_13dc0411ae5a_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_13dc0411ae5a_34, and_assoc]
example : (check_13dc0411ae5a_34 false false false false false false false false, check_13dc0411ae5a_34 false false false false false false false true, check_13dc0411ae5a_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第三十五条　在城市、镇规划区内进行临时建设的，建设单位应当依法申请办理临时建设规划许可证。
受理申请的市、县城乡规划主管部门应当自受理申请之日起20日内作出审查决定，对符合条件的，核发临时建设规划许可证；对不符合条件的，不予核发，告知申请人并书面说明理由。
日数余量 · 「自受理申请之日起20日内」
-/
def check_13dc0411ae5a_35 := remaining .day 20
theorem rule_13dc0411ae5a_35 (used : Nat) :
    (∃ r : Int, check_13dc0411ae5a_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_13dc0411ae5a_35 .day 19, check_13dc0411ae5a_35 .day 20, check_13dc0411ae5a_35 .day 21, check_13dc0411ae5a_35 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第三十六条　申请临时建设有下列情形之一的，市、县城乡规划主管部门不得核发临时建设规划许可证，告知申请人并书面说明理由：
（一）影响近期建设规划或者控制性详细规划实施的；
（二）影响交通、安全、市容或者其他公共利益的；
（三）侵占绿地、林地、广场、公共停车场等公共活动场地的；
（四）侵占电力、通信、人防、防洪保护区域或者压占城市地下管线的；
（五）法律、法规、规章禁止的其他情形。
任一情形 · 「申请临时建设有下列情形之一的，市、县城乡规划主管部门不得核发临时建设规划许可证，告知申请人并书面说明理由：」
-/
def check_13dc0411ae5a_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_13dc0411ae5a_36 (x1 x2 x3 x4 x5 : Bool) :
    check_13dc0411ae5a_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_13dc0411ae5a_36, and_assoc]
example : (check_13dc0411ae5a_36 false false false false false, check_13dc0411ae5a_36 false false false false true, check_13dc0411ae5a_36 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第三十七条　临时建设规划许可证批准的临时建设，使用期限不得超过2年；期满需要延期的，应当在使用期限届满30日前提出申请。市、县城乡规划主管部门应当在受理申请之日起20日内依法作出是否准予延期的决定。逾期未作出决定的，视为准予延期。延长期限不得超过2年，只能延长一次。临时建筑不得改变为永久性建筑。
临时建设规划许可期满，建设单位或者个人必须自行拆除临时建筑物、构筑物和其他设施；因国家建设需要，提前拆除的，应当依法给予补偿。
临时建设和临时用地规划管理的具体办法，由省人民政府另行制定。
日数余量 · 「20日内」
-/
def check_13dc0411ae5a_37 := remaining .day 20
theorem rule_13dc0411ae5a_37 (used : Nat) :
    (∃ r : Int, check_13dc0411ae5a_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_13dc0411ae5a_37 .day 19, check_13dc0411ae5a_37 .day 20, check_13dc0411ae5a_37 .day 21, check_13dc0411ae5a_37 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第三十九条　建设工程完成施工后，建设单位应当持建设工程规划许可证或者乡村建设规划许可证及附件、附图、竣工测绘报告、竣工图等材料，向城乡规划主管部门申请规划条件核实。
城乡规划主管部门应当在接到申请之日起5日内，派员到现场进行核实。经核实符合规划条件的，城乡规划主管部门向建设单位出具规划核实证明；对不符合规划条件的，应当依法提出处理意见。
未经规划条件核实或者经核实不符合规划条件的建设工程，建设单位不得组织竣工验收，建设行政主管部门和其他有关部门不得办理竣工验收备案，房产管理部门不得办理房屋产权登记手续。
建设单位应当在竣工验收后6个月内向城乡规划主管部门和城乡建设档案管理机构报送有关竣工验收资料。城乡规划主管部门和城乡建设档案管理机构应当出具收到竣工验收资料的证明。
日数余量 · 「5日内」
-/
def check_13dc0411ae5a_39 := remaining .day 5
theorem rule_13dc0411ae5a_39 (used : Nat) :
    (∃ r : Int, check_13dc0411ae5a_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_13dc0411ae5a_39 .day 4, check_13dc0411ae5a_39 .day 5, check_13dc0411ae5a_39 .day 6, check_13dc0411ae5a_39 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文
第五十一条　建设单位或者个人未取得临时建设规划许可证，或者未按照临时建设规划许可证的规定进行临时建设的，由城市、县城乡规划主管部门发出责令停止建设通知书，责令违法当事人自接到停止建设通知书之日起15日内自行拆除。逾期不拆除的，可以并处违法临时建设工程总造价30%以上一倍以下的罚款。临时建设超过批准期限不自行拆除的，责令违法当事人自接到拆除通知书之日起15日内自行拆除；可以并处违法临时建设工程总造价20%以上1倍以下的罚款。
日数余量 · 「自接到停止建设通知书之日起15日内」
-/
def check_13dc0411ae5a_51 := remaining .day 15
theorem rule_13dc0411ae5a_51 (used : Nat) :
    (∃ r : Int, check_13dc0411ae5a_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_13dc0411ae5a_51 .day 14, check_13dc0411ae5a_51 .day 15, check_13dc0411ae5a_51 .day 16, check_13dc0411ae5a_51 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文
第三十六条　建立工会组织的企业、实行企业化管理的事业单位、社会组织，应当依法按时足额拨缴工会经费。逾期未拨缴或者未足额拨缴的，该基层工会或者上级工会可以发出催缴通知书，被通知单位应当在接到催缴通知书之日起15日内以书面形式作出支付承诺。逾期未予答复或者未履行承诺的，工会可以依法向人民法院申请支付令；拒不执行支付令的，可以申请人民法院强制执行。
日数余量 · 「15日内」
-/
def check_d70e081f13f4_36 := remaining .day 15
theorem rule_d70e081f13f4_36 (used : Nat) :
    (∃ r : Int, check_d70e081f13f4_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d70e081f13f4_36 .day 14, check_d70e081f13f4_36 .day 15, check_d70e081f13f4_36 .day 16, check_d70e081f13f4_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文
第五条　申请认定归侨、侨眷身份，应当提交下列材料：
（一）本人的书面申请及有关材料；
（二）国外亲属的定居证明文件或者由省公安机关核发的华侨回国定居证明。
确认同华侨、归侨有长期抚养关系的侨眷身份，须有公证机关出具的公证书。
负责办理机关在收到上述材料之日起15日内办理登记手续。
对符合归侨、侨眷身份条件的，由认定机构发给省人民政府负责侨务工作的机构监制的《辽宁省归侨侨眷证》。
日数余量 · 「15日内」
-/
def check_81124c499603_5 := remaining .day 15
theorem rule_81124c499603_5 (used : Nat) :
    (∃ r : Int, check_81124c499603_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_81124c499603_5 .day 14, check_81124c499603_5 .day 15, check_81124c499603_5 .day 16, check_81124c499603_5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文
第二十一条　违反本办法第十一条、第十二条规定，有下列行为之一的，由县级以上气象主管机构按照权限责令改正，给予警告，可以并处五万元以下罚款：
（一）非法向社会发布公众气象预报、灾害性天气警报的；
（二）媒体传播气象预报和灾害性天气警报，不使用当地气象主管机构所属气象台站直接提供的适时气象信息的。
任一情形 · 「违反本办法第十一条、第十二条规定，有下列行为之一的，由县级以上气象主管机构按照权限责令改正，给予警告，可以并处五万元以下罚款：」
-/
def check_65e28550e7d9_21 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_65e28550e7d9_21 (x1 x2 : Bool) :
    check_65e28550e7d9_21 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_65e28550e7d9_21]
example : (check_65e28550e7d9_21 false false, check_65e28550e7d9_21 false true, check_65e28550e7d9_21 true false) =
    (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文
第十九条　禁止实施下列行为：
（一）毁坏或者侵占水文、水工程及其通讯、照明、电力、观测、交通等设施；
（二）在河道内修建套堤；
（三）在水库坝坡、河堤、渠堤上建房、放牧；
（四）在水库、河道、水塘、水渠及其他水域中洗刷有毒有害物品和炸鱼、毒鱼；
（五）在已经或者能够引起海水倒灌的地段开发地下水；
（六）在堤防、水源工程、渠道保护范围内爆破、打井、采石、采矿、取土、建窑、埋坟、挖筑鱼塘虾池；
（七）在生活饮用水水源地管理和保护范围内排放废水，弃置垃圾；
（八）非水工程管理人员操作水工程上的有关设施；
（九）在河道、水塘内或者在水工程及设施的管理和保护范围内弃置垃圾、煤灰、矿渣等；
（十）其他危害水工程安全的行为。
禁止行为 · 「禁止实施下列行为：」
-/
def check_4f3523a4c652_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_4f3523a4c652_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_4f3523a4c652_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_4f3523a4c652_19, and_assoc]
example : (check_4f3523a4c652_19 false false false false false false false false false false, check_4f3523a4c652_19 false false false false false false false false false true, check_4f3523a4c652_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文
第十五条　医疗机构的临床用血，必须到卫生行政部门指定的血站领取。
有下列情形之一的，可以由省卫生行政部门指定的医疗机构临时采集血液：
（一）因不可抗力致使血站血液供应不足；
（二）交通不便地区的医疗机构急需用血。
任一情形 · 「有下列情形之一的，可以由省卫生行政部门指定的医疗机构临时采集血液：」
-/
def check_cb6714bc0a13_15 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_cb6714bc0a13_15 (x1 x2 : Bool) :
    check_cb6714bc0a13_15 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_cb6714bc0a13_15]
example : (check_cb6714bc0a13_15 false false, check_cb6714bc0a13_15 false true, check_cb6714bc0a13_15 true false) =
    (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文
第五十四条　违反本办法规定，有下列行为之一的，由劳动行政主管部门责令限期改正，可处以1000元至2万元罚款：
（一）作业场所不符合安全要求的；
（二）在有冲击地压、瓦斯突出或者需要保护的建筑物、构筑物和铁路下面及水体下面开采，未编制专门设计或者专门设计未经批准的；
（三）未对设备进行定期检查、维修、保养的；
（四）矿山建设工程的安全设施未经验收或者验收不合格擅自投入生产使用的。
任一情形 · 「违反本办法规定，有下列行为之一的，由劳动行政主管部门责令限期改正，可处以1000元至2万元罚款：」
-/
def check_8b7aaf407bf8_54 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8b7aaf407bf8_54 (x1 x2 x3 x4 : Bool) :
    check_8b7aaf407bf8_54 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8b7aaf407bf8_54, and_assoc]
example : (check_8b7aaf407bf8_54 false false false false, check_8b7aaf407bf8_54 false false false true, check_8b7aaf407bf8_54 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文
第二十九条　对有下列行为之一的单位和个人，由人民政府或者野生动物主管部门给予表扬或者奖励：
（一）检举揭发违反《野生动物保护法》和本办法行为有功的；
（二）抢救或者驯养繁殖野生动物事迹突出的；
（三）对野生动物的科学研究取得重大成果的；
（四）在保护、管理野生动物的其他方面取得显著成绩的。
任一情形 · 「对有下列行为之一的单位和个人，由人民政府或者野生动物主管部门给予表扬或者奖励：」
-/
def check_031e4642103b_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_031e4642103b_29 (x1 x2 x3 x4 : Bool) :
    check_031e4642103b_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_031e4642103b_29, and_assoc]
example : (check_031e4642103b_29 false false false false, check_031e4642103b_29 false false false true, check_031e4642103b_29 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文
第四十二条　违反本办法第十八条规定，有下列行为之一的，责令停止违法行为，限期清除障碍，逾期不清除的，依法代为清除，所需费用由违法者承担，并可按照下列规定处以罚款：
（一）修建套堤、围堤、阻水渠道、阻水道路、弃置矿渣、石渣、煤灰、泥土、垃圾的，处5000元以上50000元以下罚款；
（二）种植高秆农作物、芦苇、杞柳、荻柴、树木、设置拦河渔具的，处1000元以上20000元以下罚款。
任一情形 · 「违反本办法第十八条规定，有下列行为之一的，责令停止违法行为，限期清除障碍，逾期不清除的，依法代为清除，所需费用由违法者承担，并可按照下列规定处以罚款：」
-/
def check_74cae7631d21_42 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_74cae7631d21_42 (x1 x2 : Bool) :
    check_74cae7631d21_42 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_74cae7631d21_42]
example : (check_74cae7631d21_42 false false, check_74cae7631d21_42 false true, check_74cae7631d21_42 true false) =
    (false, true, true) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第十五条　申请从事出租汽车运营服务的，应当向所在地市、县道路运输管理机构提出申请。市、县道路运输管理机构应当自受理之日起二十日内作出决定，予以许可的，核发经营许可证；不予许可的，应当书面告知理由。
取得巡游车运营服务经营许可的经营者，应当在六个月内持经营许可证、机动车行驶证等相关材料，向所在地市、县道路运输管理机构申请核发道路运输证。
取得网约车运营服务经营许可的经营者或者车辆所有人，应当按照有关规定向所在地市、县道路运输管理机构申请核发道路运输证。
日数余量 · 「自受理之日起二十日内」
-/
def check_88b55be550a7_15 := remaining .day 20
theorem rule_88b55be550a7_15 (used : Nat) :
    (∃ r : Int, check_88b55be550a7_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_88b55be550a7_15 .day 19, check_88b55be550a7_15 .day 20, check_88b55be550a7_15 .day 21, check_88b55be550a7_15 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第十八条　从事汽车租赁服务的经营者，应当具备下列条件：
（一）有十辆以上符合国家标准、行业标准的客运车辆；
（二）有与经营规模相适应的经营场所、停车场地；
（三）有与经营业务相适应的专业人员和管理人员；
（四）有健全的业务操作规程、安全生产管理制度、服务质量管理制度和应急预案；
（五）法律、法规规定的其他条件。
全部条件 · 「从事汽车租赁服务的经营者，应当具备下列条件：」
-/
def check_88b55be550a7_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_88b55be550a7_18 (x1 x2 x3 x4 x5 : Bool) :
    check_88b55be550a7_18 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_88b55be550a7_18, and_assoc]
example : (check_88b55be550a7_18 true true true true true, check_88b55be550a7_18 true true true true false, check_88b55be550a7_18 false true true true true) =
    (true, false, false) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第十九条　申请从事汽车租赁服务的，应当向所在地市、县道路运输管理机构提出申请。市、县道路运输管理机构应当自受理之日起二十日内作出决定，予以许可的，核发经营许可证，并向相应车辆配发租赁汽车证；不予许可的，应当书面告知理由。
日数余量 · 「自受理之日起二十日内」
-/
def check_88b55be550a7_19 := remaining .day 20
theorem rule_88b55be550a7_19 (used : Nat) :
    (∃ r : Int, check_88b55be550a7_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_88b55be550a7_19 .day 19, check_88b55be550a7_19 .day 20, check_88b55be550a7_19 .day 21, check_88b55be550a7_19 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第二十四条　禁止下列拒载乘客的行为：
（一）所驾驶的车辆开启待租标志灯后，遇乘客招手，停车问询后不载客；
（二）所驾驶的车辆开启待租标志灯后，在乘客集散点或者路边待租时拒绝载客；
（三）载客营运途中，无正当理由中途甩客或者倒客；
（四）接受电召服务预约后，未按照承诺提供服务。
禁止行为 · 「禁止下列拒载乘客的行为：」
-/
def check_88b55be550a7_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_88b55be550a7_24 (x1 x2 x3 x4 : Bool) :
    check_88b55be550a7_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_88b55be550a7_24, and_assoc]
example : (check_88b55be550a7_24 false false false false, check_88b55be550a7_24 false false false true, check_88b55be550a7_24 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第四十六条　乘客有下列行为之一的，驾驶员有权拒绝服务：
（一）携带易燃、易爆等危险物品乘车的；
（二）要求驾驶员违反规定行车、停车的；
（三）精神病患者无人监护，酗酒者丧失自控能力无人陪同的。
任一情形 · 「乘客有下列行为之一的，驾驶员有权拒绝服务：」
-/
def check_88b55be550a7_46 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_88b55be550a7_46 (x1 x2 x3 : Bool) :
    check_88b55be550a7_46 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_88b55be550a7_46, and_assoc]
example : (check_88b55be550a7_46 false false false, check_88b55be550a7_46 false false true, check_88b55be550a7_46 true false false) =
    (false, true, true) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第四十七条　有下列情形之一的，乘客可以拒付车费：
（一）不使用或者不按照规定使用计程计价设备的；
（二）在基价里程内因车辆故障，无法完成约定服务的；
（三）驾驶员未按照规定给付车费票据的；
（四）未经乘客同意并确认，招揽他人合乘的；
（五）在载客途中无正当理由终止服务的。
任一情形 · 「有下列情形之一的，乘客可以拒付车费：」
-/
def check_88b55be550a7_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_88b55be550a7_47 (x1 x2 x3 x4 x5 : Bool) :
    check_88b55be550a7_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_88b55be550a7_47, and_assoc]
example : (check_88b55be550a7_47 false false false false false, check_88b55be550a7_47 false false false false true, check_88b55be550a7_47 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第五十条　道路运输管理机构受理投诉后，应当在七个工作日内调查处理完毕，并将结果告知投诉人。
被投诉的出租汽车经营者或者驾驶员应当在规定的期限内到道路运输管理机构接受调查。
工作日数余量 · 「七个工作日内」
-/
def check_88b55be550a7_50 := remaining .workday 7
theorem rule_88b55be550a7_50 (used : Nat) :
    (∃ r : Int, check_88b55be550a7_50 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_88b55be550a7_50 .workday 6, check_88b55be550a7_50 .workday 7, check_88b55be550a7_50 .workday 8, check_88b55be550a7_50 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第五十三条　违反本条例规定，出租汽车经营者有下列行为之一的，由道路运输管理机构责令改正，并按照下列规定予以处罚：
（一）聘用未取得从业资格证的人员营运的，处五千元罚款；
（二）未按照规定转让出租汽车运营服务经营权的，处二万元罚款。
任一情形 · 「违反本条例规定，出租汽车经营者有下列行为之一的，由道路运输管理机构责令改正，并按照下列规定予以处罚：」
-/
def check_88b55be550a7_53 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_88b55be550a7_53 (x1 x2 : Bool) :
    check_88b55be550a7_53 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_88b55be550a7_53]
example : (check_88b55be550a7_53 false false, check_88b55be550a7_53 false true, check_88b55be550a7_53 true false) =
    (false, true, true) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第五十九条　违反本条例规定，汽车租赁服务经营者有下列行为之一的，由道路运输管理机构责令改正，并按照下列规定予以处罚：
（一）未向承租人提供技术状况良好、符合安全行驶条件车辆的，处三千元罚款；
（二）对租赁期间发生故障或者事故的车辆，未及时按照约定提供救援服务的，处二千元罚款；
（三）从事或者变相从事出租汽车运营服务、班车客运、包车客运等道路运输经营活动的，处五千元罚款。
任一情形 · 「违反本条例规定，汽车租赁服务经营者有下列行为之一的，由道路运输管理机构责令改正，并按照下列规定予以处罚：」
-/
def check_88b55be550a7_59 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_88b55be550a7_59 (x1 x2 x3 : Bool) :
    check_88b55be550a7_59 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_88b55be550a7_59, and_assoc]
example : (check_88b55be550a7_59 false false false, check_88b55be550a7_59 false false true, check_88b55be550a7_59 true false false) =
    (false, true, true) := by decide

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文
第六十一条　交通行政主管部门、道路运输管理机构的工作人员有下列行为之一的，由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）违法实施行政许可、行政处罚或者采取行政强制措施的；
（二）利用职务上的便利索取、收受他人财物或者谋取其他利益的；
（三）参与或者变相参与客运出租汽车经营活动的；
（四）不依法履行监督管理职责或者监督管理不力，造成严重后果的；
（五）其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「交通行政主管部门、道路运输管理机构的工作人员有下列行为之一的，由其所在单位或者上级主管部门、监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_88b55be550a7_61 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_88b55be550a7_61 (x1 x2 x3 x4 x5 : Bool) :
    check_88b55be550a7_61 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_88b55be550a7_61, and_assoc]
example : (check_88b55be550a7_61 false false false false false, check_88b55be550a7_61 false false false false true, check_88b55be550a7_61 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文
第十六条　用人单位招用人员，人力资源服务机构和公共就业服务机构提供就业服务，应当向劳动者提供平等的就业机会和公平的就业条件，不得有下列行为：
（一）在国家统一规定实行职业资格和就业准入制度外，设置限制性规定；
（二）以性别、年龄、体貌、户籍、民族、种族、宗教信仰、婚姻状况等为由，拒绝招用能够满足工作需要并且具有同等工作能力的求职者；
（三）发布招聘信息、广告或者签订劳动合同，含有限制女职工结婚、生育等内容；
（四）除法律、行政法规和国务院卫生部门规定的情形外，以传染病病原携带者为由拒绝录用；
（五）法律、法规禁止的其他行为。
禁止行为 · 「用人单位招用人员，人力资源服务机构和公共就业服务机构提供就业服务，应当向劳动者提供平等的就业机会和公平的就业条件，不得有下列行为：」
-/
def check_baf4a6cf44c1_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_baf4a6cf44c1_16 (x1 x2 x3 x4 x5 : Bool) :
    check_baf4a6cf44c1_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_baf4a6cf44c1_16, and_assoc]
example : (check_baf4a6cf44c1_16 false false false false false, check_baf4a6cf44c1_16 false false false false true, check_baf4a6cf44c1_16 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文
第二十五条　人力资源服务机构不得有下列行为：
（一）提供虚假就业信息；
（二）为无合法证照的用人单位提供职业介绍服务；
（三）伪造、涂改、转让人力资源服务许可证；
（四）扣押劳动者的居民身份证和其他证件，或者向劳动者收取押金；
（五）为无合法身份证件的劳动者提供就业服务；
（六）为未满十六周岁的未成年人介绍工作；
（七）以欺诈、胁迫、暴力等方式从事职业介绍活动；
（八）介绍劳动者从事法律、法规禁止的职业；
（九）与用人单位恶意串通损害劳动者权益；
（十）超出核准的业务范围经营；
（十一）违反法律、法规规定的其他行为。
禁止行为 · 「人力资源服务机构不得有下列行为：」
-/
def check_baf4a6cf44c1_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_baf4a6cf44c1_25 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_baf4a6cf44c1_25 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_baf4a6cf44c1_25, and_assoc]
example : (check_baf4a6cf44c1_25 false false false false false false false false false false false, check_baf4a6cf44c1_25 false false false false false false false false false false true, check_baf4a6cf44c1_25 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文
第十九条　中介组织及其从业人员不得有下列行为：
（一）提供可能危害国家安全及公共利益的信息、资料；
（二）对服务作虚假宣传，强行或者变相强行提供服务；
（三）提供或者代替他人提供虚假资料、信息，出具虚假报告、证明文件或者其他文件；
（四）以他人名义执业，或者允许其他组织或者个人以本组织或者本组织执业人员的名义执业；
（五）伪造、变造交易文件和凭证，对委托人采取隐瞒、欺诈、胁迫、串通等非法手段，损害委托人或者其他人利益；
（六）泄露委托人商业秘密或者个人隐私；
（七）索取、收受合同约定以外的酬金或者其他财物，利用收取的保证金、定金、预付款、样品或者其他执业之便，谋取不正当利益；
（八）以诋毁其他中介组织等不正当竞争手段承揽业务；
（九）聘用无执业资格的人员从事要求具备执业资格的中介业务；
（十）法律、法规、规章禁止的其他行为。
禁止行为 · 「中介组织及其从业人员不得有下列行为：」
-/
def check_08781e342b86_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_08781e342b86_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_08781e342b86_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_08781e342b86_19, and_assoc]
example : (check_08781e342b86_19 false false false false false false false false false false, check_08781e342b86_19 false false false false false false false false false true, check_08781e342b86_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文
第三十四条　中介组织及其从业人员违反本条例第十九条规定，法律、法规中已有处罚规定的，依照其规定执行；没有处罚规定的，由工商行政管理部门或者相关行政管理部门责令停止违法行为，限期改正，有违法所得的没收违法所得，逾期不改或者情节严重的，处以违法所得1倍以上3倍以下的罚款；没有违法所得的，处以3000元以下的罚款，逾期不改或者情节严重的，处以3000元以上5万元以下的罚款。
罚款区间 · 「3000元以上5万元以下的罚款」
-/
def check_08781e342b86_34 := inBand 300000 5000000
theorem rule_08781e342b86_34 (fen : Nat) :
    check_08781e342b86_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_08781e342b86_34 299999, check_08781e342b86_34 300000, check_08781e342b86_34 5000000, check_08781e342b86_34 5000001) =
    (false, true, true, false) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文
第八条　禁止下列损害道路设施或者影响道路设施使用功能的行为：
（一）在道路上排放残渣废液、冲刷车辆、焚烧垃圾或者擅自进行有损路面的施工作业；
（二）机动车和畜力车在铺装人行道路上行驶、停放或者碾压路边石；
（三）车辆载货拖刮路面，机动车在非指定路段上试刹车；
（四）其他损害道路设施或者影响其使用功能的行为。
禁止行为 · 「禁止下列损害道路设施或者影响道路设施使用功能的行为：」
-/
def check_af4bfef039e4_8 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_af4bfef039e4_8 (x1 x2 x3 x4 : Bool) :
    check_af4bfef039e4_8 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_af4bfef039e4_8, and_assoc]
example : (check_af4bfef039e4_8 false false false false, check_af4bfef039e4_8 false false false true, check_af4bfef039e4_8 true false false false) =
    (false, true, true) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文
第十五条　禁止下列损害桥涵设施或者影响桥涵设施使用功能的行为：
（一）占用桥涵设施；
（二）在桥涵设施管理范围内爆破、采砂、取土；
（三）修建影响桥涵设施正常使用和维修的建筑物、构筑物；
（四）在桥涵上摆设摊亭、堆放物料、倾倒垃圾和其他废弃物；
（五）利用桥涵设施进行牵引、吊装；
（六）在桥涵上试刹车、停放车；
（七）其他损害桥涵设施或者影响其使用功能的行为。
禁止行为 · 「禁止下列损害桥涵设施或者影响桥涵设施使用功能的行为：」
-/
def check_af4bfef039e4_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_af4bfef039e4_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_af4bfef039e4_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_af4bfef039e4_15, and_assoc]
example : (check_af4bfef039e4_15 false false false false false false false, check_af4bfef039e4_15 false false false false false false true, check_af4bfef039e4_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文
第十八条　禁止下列损害照明设施或者影响照明设施使用功能的行为：
（一）利用照明设施从事牵引作业；
（二）在照明设施的地下电缆、管道上方挖掘；
（三）依附照明设施修建建筑物、构筑物；
（四）在照明设施的地下管线的上方堆放物料或者进行建筑；
（五）破坏照明设施；
（六）其他损害照明设施或者影响其使用功能的行为。
禁止行为 · 「禁止下列损害照明设施或者影响照明设施使用功能的行为：」
-/
def check_af4bfef039e4_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_af4bfef039e4_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_af4bfef039e4_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_af4bfef039e4_18, and_assoc]
example : (check_af4bfef039e4_18 false false false false false false, check_af4bfef039e4_18 false false false false false true, check_af4bfef039e4_18 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文
第二十二条　禁止下列损害供水设施或者影响供水设施使用功能的行为：
（一）非管理人员私自启闭公用供水阀门；
（二）盗窃供水井盖、阀门、管道等；
（三）损坏供水水井、净配水厂、输配水管道及附属设施、加压泵站及输、变、配电设施和机泵设备；
（四）在供水管道上方堆放物料或者进行建筑；
（五）在城市输配水管道（渠）保护范围内堆放物料、采砂、取土；
（六）依附供水设施搭建棚厦、修砌构筑物；
（七）在供水管道上擅自安装用水设备；
（八）将室内供水明管砌入建筑物或者隔墙内；
（九）其他损害城市供水设施或者影响其使用功能的行为。
禁止行为 · 「禁止下列损害供水设施或者影响供水设施使用功能的行为：」
-/
def check_af4bfef039e4_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_af4bfef039e4_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_af4bfef039e4_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_af4bfef039e4_22, and_assoc]
example : (check_af4bfef039e4_22 false false false false false false false false false, check_af4bfef039e4_22 false false false false false false false false true, check_af4bfef039e4_22 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文
第二十四条　禁止下列损害排水设施或者影响排水设施使用功能的行为：
（一）盗窃排水井盖、阀门、管道等；
（二）向排水设施内倾倒、排放垃圾、残土、积雪和不符合排放标准的污水及其他有害物质；
（三）在排水管道上方堆放物料或者进行建筑；
（四）堵塞排水管渠、拦渠筑坝、设障阻水、安泵取水；
（五）在排水设施管理范围内修建建筑物、构筑物、堆放物料；
（六）其他损害排水设施或者影响其使用功能的行为。
禁止行为 · 「禁止下列损害排水设施或者影响排水设施使用功能的行为：」
-/
def check_af4bfef039e4_24 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_af4bfef039e4_24 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_af4bfef039e4_24 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_af4bfef039e4_24, and_assoc]
example : (check_af4bfef039e4_24 false false false false false false, check_af4bfef039e4_24 false false false false false true, check_af4bfef039e4_24 true false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文
第二十七条　禁止下列损害供气设施或者影响供气设施使用功能的行为：
（一）非管理人员私自启闭阀门；
（二）在供气管线上方进行建筑、堆放物料、植树；
（三）在供气设施管理范围内存放易燃易爆物品、堆放物料、采砂、取土、进行爆破作业；
（四）利用和依附供气管道拉绳挂物、搭建棚厦、牵拉作业；
（五）在供气管线上设泵抽气、私自安装燃气热水器；
（六）擅自将自建供气设施与市政公用供气管线相连接；
（七）将供气明管砌入建筑物或者隔墙内；
（八）其他损害供气设施或者影响其使用功能的行为。
禁止行为 · 「禁止下列损害供气设施或者影响供气设施使用功能的行为：」
-/
def check_af4bfef039e4_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_af4bfef039e4_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_af4bfef039e4_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_af4bfef039e4_27, and_assoc]
example : (check_af4bfef039e4_27 false false false false false false false false, check_af4bfef039e4_27 false false false false false false false true, check_af4bfef039e4_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文
第三十一条　禁止下列损害供热设施或者影响供热设施使用功能的行为：
（一）非管理人员私自启闭供热阀门、排放供热管网循环水；
（二）在供热设施管理范围内采砂、取土、爆破作业和进行其他有害作业；
（三）擅自将自建供热设施与公用供热管道相连接；
（四）依托锅炉房或者地上管网设施搭建构筑物和进行牵拉、吊装等作业；
（五）在地下管道上方进行建筑、堆放物料、植树；
（六）向供热管道地沟或者检查井内排放雨水、污水、倾倒垃圾；
（七）将室内供热明管砌入建筑物或者隔墙内；
（八）其他损害供热设施或者影响其使用功能的行为。
禁止行为 · 「禁止下列损害供热设施或者影响供热设施使用功能的行为：」
-/
def check_af4bfef039e4_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_af4bfef039e4_31 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_af4bfef039e4_31 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_af4bfef039e4_31, and_assoc]
example : (check_af4bfef039e4_31 false false false false false false false false, check_af4bfef039e4_31 false false false false false false false true, check_af4bfef039e4_31 true false false false false false false false) =
    (false, true, true) := by decide

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文
第二十三条　在开展志愿服务前，有下列情形之一的，志愿服务组织、志愿者、志愿服务对象应当签订书面志愿服务协议：
（一）对人身安全、身心健康有较高风险的；
（二）连续一个月以上专职服务的；
（三）为大型社会公益活动、应急救援等提供志愿服务的；
（四）组织志愿者在本行政区域以外开展志愿服务活动的；
（五）志愿者、志愿服务组织、志愿服务对象任何一方要求签订书面协议的。
任一情形 · 「在开展志愿服务前，有下列情形之一的，志愿服务组织、志愿者、志愿服务对象应当签订书面志愿服务协议：」
-/
def check_64cbf5323ab4_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_64cbf5323ab4_23 (x1 x2 x3 x4 x5 : Bool) :
    check_64cbf5323ab4_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_64cbf5323ab4_23, and_assoc]
example : (check_64cbf5323ab4_23 false false false false false, check_64cbf5323ab4_23 false false false false true, check_64cbf5323ab4_23 true false false false false) =
    (false, true, true) := by decide

/- 《辽宁省惩戒严重失信行为规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
原文
第十二条　本规定自2021年8月1日起施行。
施行日 · 「本规定自2021年8月1日起施行。」
-/
def check_57b5101e62f8_12 := reached 20210801
theorem rule_57b5101e62f8_12 (d : Nat) (h : check_57b5101e62f8_12 d) (later : Nat) (le : d ≤ later) :
    check_57b5101e62f8_12 later := reached_later h le
example : ¬ check_57b5101e62f8_12 20210731 ∧ check_57b5101e62f8_12 20210801 := by
  unfold check_57b5101e62f8_12 reached
  decide

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文
第十条　在技术贸易和技术贸易服务活动中禁止下列行为：
（一）窃取或者侵占他人的技术从事技术贸易或者技术贸易服务活动；
（二）以欺骗、胁迫等手段从事技术贸易和技术贸易服务活动；
（三）明知或者应当知道另一方非法占有他人技术而与之进行技术贸易和技术贸易服务；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在技术贸易和技术贸易服务活动中禁止下列行为：」
-/
def check_7edd109c8392_10 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7edd109c8392_10 (x1 x2 x3 x4 : Bool) :
    check_7edd109c8392_10 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7edd109c8392_10, and_assoc]
example : (check_7edd109c8392_10 false false false false, check_7edd109c8392_10 false false false true, check_7edd109c8392_10 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
