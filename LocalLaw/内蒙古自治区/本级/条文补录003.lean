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

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文
第五十六条　违反本条例规定，有下列行为之一的，由旗县级以上人民政府地震工作主管部门或者机构责令停止违法行为，恢复原状或者采取其他补救措施；造成损失的，依法承担赔偿责任：
(一)侵占、损毁、拆除或者擅自移动地震监测设施的；
(二)危害地震观测环境的。
单位有前款所列违法行为，情节严重的，处2万元以上20万元以下的罚款。个人有前款所列违法行为，情节严重的，处2000元以下的罚款。构成违反治安管理行为的，由公安机关依法给予处罚。
罚款区间 · 「2万元以上20万元以下的罚款」
-/
def check_92768b507d8b_56 := inBand 2000000 20000000
theorem rule_92768b507d8b_56 (fen : Nat) :
    check_92768b507d8b_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_92768b507d8b_56 1999999, check_92768b507d8b_56 2000000, check_92768b507d8b_56 20000000, check_92768b507d8b_56 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892362148d6
原文
第五十七条　违反本条例规定，未按照要求增建抗干扰设施或者新建地震监测设施的，由旗县级以上人民政府地震工作主管部门或者机构责令限期改正。逾期不改正的，处2万元以上20万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「2万元以上20万元以下的罚款」
-/
def check_92768b507d8b_57 := inBand 2000000 20000000
theorem rule_92768b507d8b_57 (fen : Nat) :
    check_92768b507d8b_57 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_92768b507d8b_57 1999999, check_92768b507d8b_57 2000000, check_92768b507d8b_57 20000000, check_92768b507d8b_57 20000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文
第十一条　旗县级以上人民政府应当建立本级非物质文化遗产代表性项目名录。
列入代表性项目名录的非物质文化遗产项目应当符合下列条件：
（一）具有突出的历史、文学、艺术、科学价值；
（二）具有优秀传统文化的典型性、代表性；
（三）具有在一定群体或者地域范围内世代传承、传播，至今仍以活态形式存在的特点；
（四）具有鲜明的原生态特点。
全部条件 · 「列入代表性项目名录的非物质文化遗产项目应当符合下列条件：」
-/
def check_6aff1fe5dfaf_11 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_6aff1fe5dfaf_11 (x1 x2 x3 x4 : Bool) :
    check_6aff1fe5dfaf_11 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_6aff1fe5dfaf_11, and_assoc]
example : (check_6aff1fe5dfaf_11 true true true true, check_6aff1fe5dfaf_11 true true true false, check_6aff1fe5dfaf_11 false true true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文
第十九条　保护单位应当符合下列条件：
（一）在所申报的非物质文化遗产项目分布区域内；
（二）具有独立法人资格；
（三）有该项目的传承人或者相对完整的资料；
（四）有开展传承、展示活动的场所和条件；
（五）有实施该项目保护的意愿与能力；
（六）得到该项目传承人或者传承群体的认可。
全部条件 · 「保护单位应当符合下列条件：」
-/
def check_6aff1fe5dfaf_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_6aff1fe5dfaf_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_6aff1fe5dfaf_19 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_6aff1fe5dfaf_19, and_assoc]
example : (check_6aff1fe5dfaf_19 true true true true true true, check_6aff1fe5dfaf_19 true true true true true false, check_6aff1fe5dfaf_19 false true true true true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文
第二十五条　代表性传承人应当符合下列条件：
（一）熟练掌握其传承的非物质文化遗产代表性项目；
（二）在特定领域内具有代表性，并在一定区域内有较大影响；
（三）积极开展传承、传播活动。
全部条件 · 「代表性传承人应当符合下列条件：」
-/
def check_6aff1fe5dfaf_25 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_6aff1fe5dfaf_25 (x1 x2 x3 : Bool) :
    check_6aff1fe5dfaf_25 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_6aff1fe5dfaf_25, and_assoc]
example : (check_6aff1fe5dfaf_25 true true true, check_6aff1fe5dfaf_25 true true false, check_6aff1fe5dfaf_25 false true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fcf27734f
原文
第三十四条　境外组织或者个人在自治区行政区域内进行非物质文化遗产调查，应当与中华人民共和国境内的非物质文化遗产保护工作机构或者学术研究机构合作，并报自治区人民政府文化主管部门批准。自治区人民政府文化主管部门应当自收到申请后二十日内作出是否批准的书面决定。
调查结束后，应当向自治区人民政府文化主管部门提交调查报告和调查中取得的实物图片、资料复制件。需携带实物及资料出境的，按照国家有关法律、法规规定执行。
日数余量 · 「二十日内」
-/
def check_6aff1fe5dfaf_34 := remaining .day 20
theorem rule_6aff1fe5dfaf_34 (used : Nat) :
    (∃ r : Int, check_6aff1fe5dfaf_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_6aff1fe5dfaf_34 .day 19, check_6aff1fe5dfaf_34 .day 20, check_6aff1fe5dfaf_34 .day 21, check_6aff1fe5dfaf_34 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文
第二十九条　在革命文物保护单位的保护范围内，禁止下列行为：
（一）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（二）采石、采矿、开荒、采土、采砂、采伐；
（三）生产、使用或者储存易燃、易爆、放射性、毒害性、腐蚀性等危险物品；
（四）排放污染物，随意倾倒、焚烧垃圾或者其他废物；
（五）刻划、涂污革命文物本体及其附属设施；
（六）损坏革命文物保护设施，损毁、涂污或者擅自移动、拆除革命文物保护标志；
（七）在革命文物所依存的建筑物、构筑物上设置与革命文物无关的广告设施；
（八）着装不当、言行举止不文明等违背公序良俗的行为；
（九）开展与革命文物环境氛围不相协调的经营性、娱乐性活动；
（十）法律、法规禁止的其他行为。
禁止行为 · 「在革命文物保护单位的保护范围内，禁止下列行为：」
-/
def check_2076cf565ee9_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_2076cf565ee9_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_2076cf565ee9_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_2076cf565ee9_29, and_assoc]
example : (check_2076cf565ee9_29 false false false false false false false false false false, check_2076cf565ee9_29 false false false false false false false false false true, check_2076cf565ee9_29 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f14aee22764
原文
第四十四条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_dab818efd14d_44 := reached 20241101
theorem rule_dab818efd14d_44 (d : Nat) (h : check_dab818efd14d_44 d) (later : Nat) (le : d ≤ later) :
    check_dab818efd14d_44 later := reached_later h le
example : ¬ check_dab818efd14d_44 20241031 ∧ check_dab818efd14d_44 20241101 := by
  unfold check_dab818efd14d_44 reached
  decide

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文
第十四条　有下列情形之一的，供电企业应当在二十四小时内恢复供电：
(一)被中断供电的电力用户停止窃电行为并承担了相应责任的；
(二)被中断供电的电力用户提供担保的；
(三)电力行政管理部门作出了恢复供电决定的。
任一情形 · 「有下列情形之一的，供电企业应当在二十四小时内恢复供电：」
-/
def check_e2c2f9f0e4c1_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e2c2f9f0e4c1_14 (x1 x2 x3 : Bool) :
    check_e2c2f9f0e4c1_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e2c2f9f0e4c1_14, and_assoc]
example : (check_e2c2f9f0e4c1_14 false false false, check_e2c2f9f0e4c1_14 false false true, check_e2c2f9f0e4c1_14 true false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文
第十七条　电力行政管理部门对于受理的窃电案件，违法事实确凿并有法定依据的，可以依法当场作出行政处罚决定；需要调查确认的，应当在受理之日起五日内作出是否立案的决定；决定立案的，应当在立案之日起二十日内作出下列处理：
(一)对事实不清、证据不足或者举报不实的，予以撤销；
(二)对事实清楚、证据确凿的，依法作出行政处罚决定；
(三)窃电行为情节严重，构成犯罪的，移交司法机关处理。
日数余量 · 「五日内」
-/
def check_e2c2f9f0e4c1_17 := remaining .day 5
theorem rule_e2c2f9f0e4c1_17 (used : Nat) :
    (∃ r : Int, check_e2c2f9f0e4c1_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e2c2f9f0e4c1_17 .day 4, check_e2c2f9f0e4c1_17 .day 5, check_e2c2f9f0e4c1_17 .day 6, check_e2c2f9f0e4c1_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文
第二十八条　禁止在胡杨林内实施下列行为：
（一）毁林开垦、采石、采砂、采土；
（二）在幼林地内砍柴、毁苗、放牧；
（三）采伐损毁古树、名木；
（四）损毁胡杨树根、树桩，过度修枝；
（五）燃烧冥纸、取暖、野炊等野外用火；
（六）排放有毒有害物质或者倾倒固体、液态废物；
（七）携带动植物病原体进入胡杨林；
（八）引进任何可能造成生态环境破坏的外来物种；
（九）擅自移动或者毁坏胡杨林保护设施和保护标志；
（十）法律、法规禁止的其他毁林以及破坏胡杨林生长环境的行为。
禁止行为 · 「禁止在胡杨林内实施下列行为：」
-/
def check_8a02c131fe2b_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8a02c131fe2b_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8a02c131fe2b_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8a02c131fe2b_28, and_assoc]
example : (check_8a02c131fe2b_28 false false false false false false false false false false, check_8a02c131fe2b_28 false false false false false false false false false true, check_8a02c131fe2b_28 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文
第四十一条　违反本条例规定，在胡杨林内燃烧冥纸、取暖、野炊等野外用火的，由额济纳旗人民政府林业主管部门责令停止违法行为，对个人并处300元以上3000元以下罚款，对单位并处1万元以上5万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「300元以上3000元以下罚款」
-/
def check_8a02c131fe2b_41 := inBand 30000 300000
theorem rule_8a02c131fe2b_41 (fen : Nat) :
    check_8a02c131fe2b_41 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_8a02c131fe2b_41 29999, check_8a02c131fe2b_41 30000, check_8a02c131fe2b_41 300000, check_8a02c131fe2b_41 300001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第十五条　食品小作坊、小餐饮店和小食杂店申请登记，应当提交申请人有效身份证明和申请书及相关材料。旗县级人民政府食品安全监督管理部门依法审核申请人提交的相关资料，必要时对申请人的生产经营场所进行现场核查；对符合条件的，应当自受理申请之日起五个工作日内予以登记并发放登记证；对不符合条件的，不予登记，并书面说明理由。
旗县级人民政府食品安全监督管理部门工作人员应当到食品摊位采集摊贩的身份证件、健康证件、食品及食品原料来源等监管信息，并发放备案凭证。
食品安全监督管理部门办理登记或者备案不得收取或者变相收取任何费用。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_0c1b0e5c5225_15 := remaining .workday 5
theorem rule_0c1b0e5c5225_15 (used : Nat) :
    (∃ r : Int, check_0c1b0e5c5225_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0c1b0e5c5225_15 .workday 4, check_0c1b0e5c5225_15 .workday 5, check_0c1b0e5c5225_15 .workday 6, check_0c1b0e5c5225_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第十九条　有下列情形之一的，登记部门应当依法办理食品小作坊、小餐饮店、小食杂店登记注销手续：
（一）登记证有效期届满未申请延续的；
（二）登记证被依法撤销、撤回或者吊销的；
（三）食品生产经营者主体资格被依法终止的；
（四）因不可抗力导致食品登记事项无法实现的；
（五）申请人不再从事食品生产经营且在登记证有效期内未申请注销的；
（六）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，登记部门应当依法办理食品小作坊、小餐饮店、小食杂店登记注销手续：」
-/
def check_0c1b0e5c5225_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0c1b0e5c5225_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0c1b0e5c5225_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0c1b0e5c5225_19, and_assoc]
example : (check_0c1b0e5c5225_19 false false false false false false, check_0c1b0e5c5225_19 false false false false false true, check_0c1b0e5c5225_19 true false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第二十三条　食品小作坊从事食品生产加工应当具备下列条件：
（一）具有与生产加工的食品品种、数量相适应的生产加工、包装、贮存等场所，保持该场所环境整洁，符合食品安全要求和条件；
（二）具有与生产加工的食品品种、数量相适应的生产加工设施、设备，有相应的供排水、消毒、盥洗、采光、照明、通风、防腐、防尘、防蝇、防鼠、防虫、洗涤以及存放垃圾和废弃物的设施、设备；
（三）具有合理的设备布局和工艺流程，生产区与生活区有效隔离，防止待加工食品与直接入口食品、原料与成品交叉污染，避免食品接触有毒物、不洁物；
（四）法律、法规规定的其他条件。
全部条件 · 「食品小作坊从事食品生产加工应当具备下列条件：」
-/
def check_0c1b0e5c5225_23 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_0c1b0e5c5225_23 (x1 x2 x3 x4 : Bool) :
    check_0c1b0e5c5225_23 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_0c1b0e5c5225_23, and_assoc]
example : (check_0c1b0e5c5225_23 true true true true, check_0c1b0e5c5225_23 true true true false, check_0c1b0e5c5225_23 false true true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第二十六条　小餐饮店从事餐饮服务应当具备下列条件：
（一）具有与所经营、制作供应的食品品种、数量相适应的食品原料处理和食品烹饪、贮存等场所，保持该场所环境整洁，符合食品安全要求和条件；
（二）具有与所经营、制作供应的食品品种、数量相适应的设施或者设备，有相应的供排水、冷冻冷藏、洗涤、消毒、防尘、防蝇、防鼠、防虫以及存放垃圾和废弃物的设施或者设备；
（三）加工场所布局合理，与就餐场所、卫生间有效隔离，粗加工、烹饪、餐具饮具清洗消毒、食品原料贮存等功能区分区明确，防止食品存放、制作产生交叉污染；
（四）法律、法规规定的其他条件。
全部条件 · 「小餐饮店从事餐饮服务应当具备下列条件：」
-/
def check_0c1b0e5c5225_26 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_0c1b0e5c5225_26 (x1 x2 x3 x4 : Bool) :
    check_0c1b0e5c5225_26 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_0c1b0e5c5225_26, and_assoc]
example : (check_0c1b0e5c5225_26 true true true true, check_0c1b0e5c5225_26 true true true false, check_0c1b0e5c5225_26 false true true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第二十八条　小食杂店从事经营活动应当具备下列条件：
（一）具有与所销售的食品品种、数量相适应的场所和设施，保持该场所环境整洁；
（二）用于食品经营的工具、容器、设备等保持清洁卫生，符合食品安全要求；
（三）法律、法规规定的其他条件。
全部条件 · 「小食杂店从事经营活动应当具备下列条件：」
-/
def check_0c1b0e5c5225_28 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_0c1b0e5c5225_28 (x1 x2 x3 : Bool) :
    check_0c1b0e5c5225_28 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_0c1b0e5c5225_28, and_assoc]
example : (check_0c1b0e5c5225_28 true true true, check_0c1b0e5c5225_28 true true false, check_0c1b0e5c5225_28 false true true) =
    (true, false, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第四十四条　违反本条例第十三条第一款规定，食品小作坊、小餐饮店和小食杂店违反禁止生产经营的食品目录从事生产经营活动的，由旗县级以上人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足1万元的，并处5000元以上2万元以下罚款；货值金额1万元以上的，并处货值金额二倍以上四倍以下罚款。
食品摊贩违反禁止生产经营的食品目录从事经营活动的，由旗县级以上人民政府食品安全监督管理部门责令限期改正，没收违法所得和违法经营的食品、食品添加剂，处500元以上2000元以下罚款，并可以没收用于违法经营的工具、设备、原料等物品。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_0c1b0e5c5225_44 := inBand 500000 2000000
theorem rule_0c1b0e5c5225_44 (fen : Nat) :
    check_0c1b0e5c5225_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0c1b0e5c5225_44 499999, check_0c1b0e5c5225_44 500000, check_0c1b0e5c5225_44 2000000, check_0c1b0e5c5225_44 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第四十五条　违反本条例第十四条第一款规定，食品小作坊、小餐饮店和小食杂店未经登记擅自从事生产经营活动的，由旗县级以上人民政府食品安全监督管理部门责令限期改正；逾期不改的，没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足1万元的，并处2000元以上1万元以下罚款；货值金额1万元以上的，并处货值金额二倍以上四倍以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def check_0c1b0e5c5225_45 := inBand 200000 1000000
theorem rule_0c1b0e5c5225_45 (fen : Nat) :
    check_0c1b0e5c5225_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_0c1b0e5c5225_45 199999, check_0c1b0e5c5225_45 200000, check_0c1b0e5c5225_45 1000000, check_0c1b0e5c5225_45 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第四十六条　违反本条例第十七条第三款规定，食品小作坊、小餐饮店和小食杂店以欺骗、贿赂等不正当手段取得登记证的，或者伪造、涂改、倒卖、出租、出借或者以其他形式转让登记证的，由旗县级以上人民政府食品安全监督管理部门分别撤销、吊销登记证，并处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_0c1b0e5c5225_46 := inBand 500000 2000000
theorem rule_0c1b0e5c5225_46 (fen : Nat) :
    check_0c1b0e5c5225_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0c1b0e5c5225_46 499999, check_0c1b0e5c5225_46 500000, check_0c1b0e5c5225_46 2000000, check_0c1b0e5c5225_46 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第四十七条　违反本条例第二十条第一款规定，食品小作坊、小餐饮店、小食杂店和食品摊贩未执行从业人员健康管理制度的，由旗县级以上人民政府食品安全监督管理部门责令限期改正，给予警告；逾期不改的，处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def check_0c1b0e5c5225_47 := inBand 50000 200000
theorem rule_0c1b0e5c5225_47 (fen : Nat) :
    check_0c1b0e5c5225_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_0c1b0e5c5225_47 49999, check_0c1b0e5c5225_47 50000, check_0c1b0e5c5225_47 200000, check_0c1b0e5c5225_47 200001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第五十条　违反本条例第二十四条、第二十七条、第二十九条规定，食品小作坊、小餐饮店和小食杂店不符合生产经营规定的，由旗县级以上人民政府食品安全监督管理部门责令限期改正，给予警告；逾期不改的，没收违法所得和违法生产经营的食品和食品添加剂，处1000元以上1万元以下罚款；情节严重的，并可以没收用于违法生产经营的工具、设备、原料等物品，责令停产停业，直至吊销登记证。
食品摊贩违反本条例第三十一条关于经营规定的，由旗县级以上人民政府食品安全监督管理部门责令限期改正；逾期不改的，没收违法所得和违法生产经营的食品，处500元以上2000元以下罚款；情节严重的，并可以没收用于违法生产经营的工具、设备、原料等物品。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def check_0c1b0e5c5225_50 := inBand 100000 1000000
theorem rule_0c1b0e5c5225_50 (fen : Nat) :
    check_0c1b0e5c5225_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0c1b0e5c5225_50 99999, check_0c1b0e5c5225_50 100000, check_0c1b0e5c5225_50 1000000, check_0c1b0e5c5225_50 1000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第五十一条　食品小作坊、小餐饮店和小食杂店违反本条例第三十三条规定，尚不构成犯罪的，由旗县级以上人民政府食品安全监督管理部门没收违法所得和违法生产经营的食品、食品添加剂，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足1万元的，并处5000元以上2万元以下罚款；货值金额1万元以上的，并处货值金额二倍以上四倍以下罚款；情节严重的，责令停产停业，直至吊销登记证。
食品摊贩违反本条例第三十三条规定的，由旗县级以上人民政府食品安全监督管理部门没收违法所得和违法经营的食品，可以没收用于违法经营的工具、设备、原料等物品，并处1000元以上5000元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_0c1b0e5c5225_51 := inBand 500000 2000000
theorem rule_0c1b0e5c5225_51 (fen : Nat) :
    check_0c1b0e5c5225_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_0c1b0e5c5225_51 499999, check_0c1b0e5c5225_51 500000, check_0c1b0e5c5225_51 2000000, check_0c1b0e5c5225_51 2000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第五十二条　违反本条例规定，食品小作坊、小餐饮店、小食杂店和食品摊贩拒绝、阻挠、干涉食品安全监督检查、事故调查处理的，由旗县级以上人民政府有关主管部门责令停产停业，并处2000元以上5万元以下罚款；情节严重的，吊销登记证；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「2000元以上5万元以下罚款」
-/
def check_0c1b0e5c5225_52 := inBand 200000 5000000
theorem rule_0c1b0e5c5225_52 (fen : Nat) :
    check_0c1b0e5c5225_52 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_0c1b0e5c5225_52 199999, check_0c1b0e5c5225_52 200000, check_0c1b0e5c5225_52 5000000, check_0c1b0e5c5225_52 5000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文
第五十六条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_0c1b0e5c5225_56 := reached 20240301
theorem rule_0c1b0e5c5225_56 (d : Nat) (h : check_0c1b0e5c5225_56 d) (later : Nat) (le : d ≤ later) :
    check_0c1b0e5c5225_56 later := reached_later h le
example : ¬ check_0c1b0e5c5225_56 20240229 ∧ check_0c1b0e5c5225_56 20240301 := by
  unfold check_0c1b0e5c5225_56 reached
  decide

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文
第十五条　在饮用水水源准保护区内，禁止下列行为：
（一）新建、扩建化工、生物发酵、电镀、皮革、冶炼、放射性、炼油、炼焦以及其他严重污染水体的建设项目，改建增加排污量的项目；
（二）进行可能严重影响饮用水水源水质和水量的矿产资源勘查、开采等活动；
（三）倾倒、堆放工业废渣、垃圾、粪便以及其他废弃物；
（四）破坏水源涵养林、护岸林以及水源保护相关植被的活动；
（五）法律、法规规定的其他可能污染饮用水水源的行为。
禁止行为 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_c8d78feeb680_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c8d78feeb680_15 (x1 x2 x3 x4 x5 : Bool) :
    check_c8d78feeb680_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c8d78feeb680_15, and_assoc]
example : (check_c8d78feeb680_15 false false false false false, check_c8d78feeb680_15 false false false false true, check_c8d78feeb680_15 true false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文
第十六条　在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）与饮用水供水无关的矿产资源勘查、开采活动；
（四）新建墓地；
（五）利用未经净化处理达标的污水灌溉农田；
（六）掩埋、弃置动物尸体；
（七）法律、法规规定的其他可能污染饮用水水源的行为。
禁止行为 · 「在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为外，还禁止下列行为：」
-/
def check_c8d78feeb680_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_c8d78feeb680_16 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_c8d78feeb680_16 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_c8d78feeb680_16, and_assoc]
example : (check_c8d78feeb680_16 false false false false false false false, check_c8d78feeb680_16 false false false false false false true, check_c8d78feeb680_16 true false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f151c4f7559
原文
第十七条　在饮用水水源一级保护区内，除饮用水水源准保护区、二级保护区内禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的行为。
禁止行为 · 「在饮用水水源一级保护区内，除饮用水水源准保护区、二级保护区内禁止的行为外，还禁止下列行为：」
-/
def check_c8d78feeb680_17 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c8d78feeb680_17 (x1 x2 : Bool) :
    check_c8d78feeb680_17 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c8d78feeb680_17]
example : (check_c8d78feeb680_17 false false, check_c8d78feeb680_17 false true, check_c8d78feeb680_17 true false) =
    (false, true, true) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文
第四十六条　高速公路经营者及其工作人员不得有下列行为：
（一）擅自关闭高速公路收费站、服务区；
（二）擅自设立收费项目、减免车辆通行费、提高收费标准和扩大收费范围；
（三）在车辆通行费收费标准之外加收或者代收任何其他费用；
（四）强行收取或者以其他不正当手段按车辆收取某一期间的车辆通行费；
（五）不开具收费票据或者不开具合法、有效、足额票据；
（六）刁难、勒索驾乘人员；
（七）擅离职守，影响车辆正常通行；
（八）法律法规禁止的其他行为。
禁止行为 · 「高速公路经营者及其工作人员不得有下列行为：」
-/
def check_3e52f676acb8_46 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_3e52f676acb8_46 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_3e52f676acb8_46 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_3e52f676acb8_46, and_assoc]
example : (check_3e52f676acb8_46 false false false false false false false false, check_3e52f676acb8_46 false false false false false false false true, check_3e52f676acb8_46 true false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文
第四十七条　驾驶人及同乘人员在高速公路行驶不得有下列行为：
（一）假冒减免通行费车辆；
（二）调换或者使用伪造的高速公路通行凭证、高速公路联网电子不停车收费专用卡；
（三）以跳磅、垫磅、绕磅等方式妨碍计重器具正常计重；
（四）强行冲闯或者故意滞留、堵塞收费道口；
（五）侮辱、威胁、殴打高速公路收费人员；
（六）法律法规规定的其他故意扰乱高速公路收费以及通行秩序的行为。
禁止行为 · 「驾驶人及同乘人员在高速公路行驶不得有下列行为：」
-/
def check_3e52f676acb8_47 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3e52f676acb8_47 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3e52f676acb8_47 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3e52f676acb8_47, and_assoc]
example : (check_3e52f676acb8_47 false false false false false false, check_3e52f676acb8_47 false false false false false true, check_3e52f676acb8_47 true false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文
第五十六条　违反本条例规定，高速公路经营者在高速公路入口擅自放行违法超限运输车辆驶入高速公路的，由盟行政公署、设区的市以上人民政府交通运输主管部门责令改正，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def check_3e52f676acb8_56 := inBand 1000000 3000000
theorem rule_3e52f676acb8_56 (fen : Nat) :
    check_3e52f676acb8_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3e52f676acb8_56 999999, check_3e52f676acb8_56 1000000, check_3e52f676acb8_56 3000000, check_3e52f676acb8_56 3000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c934db3275
原文
第五十七条　违反本条例规定，高速公路经营者有下列行为之一的，由盟行政公署、设区的市以上人民政府交通运输主管部门责令限期改正，处1万元以上3万元以下罚款：
（一）提供的服务设施不符合经营管理规范的；
（二）未提供连续服务或者擅自中断部分服务的。
任一情形 · 「违反本条例规定，高速公路经营者有下列行为之一的，由盟行政公署、设区的市以上人民政府交通运输主管部门责令限期改正，处1万元以上3万元以下罚款：」
-/
def check_3e52f676acb8_57 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3e52f676acb8_57 (x1 x2 : Bool) :
    check_3e52f676acb8_57 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3e52f676acb8_57]
example : (check_3e52f676acb8_57 false false, check_3e52f676acb8_57 false true, check_3e52f676acb8_57 true false) =
    (false, true, true) := by decide

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文
第四十条　禁止下列破坏黑土地资源和生态环境的行为：
（一）盗挖、滥挖和非法买卖黑土；
（二）开发黑土地造成土地荒漠化、盐渍化；
（三）向黑土地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等；
（四）在黑土地上倾倒不符合农用标准和环境保护标准的废水及倾倒、堆放、丢弃、遗撒固体废物；
（五）在黑土地上擅自建房、挖砂、采石、采矿、取土等；
（六）在黑土地上建窑、建坟；
（七）在黑土地上使用国家明令禁止的农业投入品以及其他有毒有害物质；
（八）在黑土地上使用不符合农田灌溉水质标准的灌溉用水；
（九）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列破坏黑土地资源和生态环境的行为：」
-/
def check_25dcaf5699e7_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_25dcaf5699e7_40 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_25dcaf5699e7_40 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_25dcaf5699e7_40, and_assoc]
example : (check_25dcaf5699e7_40 false false false false false false false false false, check_25dcaf5699e7_40 false false false false false false false false true, check_25dcaf5699e7_40 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文
第五十一条　违反本条例规定，向黑土地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等的，由生态环境主管部门责令改正，处10万元以上50万元以下的罚款；情节严重的，处50万元以上200万元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「10万元以上50万元以下的罚款」
-/
def check_25dcaf5699e7_51 := inBand 10000000 50000000
theorem rule_25dcaf5699e7_51 (fen : Nat) :
    check_25dcaf5699e7_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_25dcaf5699e7_51 9999999, check_25dcaf5699e7_51 10000000, check_25dcaf5699e7_51 50000000, check_25dcaf5699e7_51 50000001) =
    (false, true, true, false) := by decide

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文
第五十五条　本条例自2024年12月1日起施行。
施行日 · 「本条例自2024年12月1日起施行。」
-/
def check_25dcaf5699e7_55 := reached 20241201
theorem rule_25dcaf5699e7_55 (d : Nat) (h : check_25dcaf5699e7_55 d) (later : Nat) (le : d ≤ later) :
    check_25dcaf5699e7_55 later := reached_later h le
example : ¬ check_25dcaf5699e7_55 20241130 ∧ check_25dcaf5699e7_55 20241201 := by
  unfold check_25dcaf5699e7_55 reached
  decide

end LocalLaw.Supplement
