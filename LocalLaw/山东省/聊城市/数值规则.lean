import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文
第四十二条　举办高危险性体育赛事活动的组织者，应当向市、县（市、区）人民政府教育和体育部门提出申请。市、县（市、区）人民政府教育和体育部门应当自收到申请之日起三十日内进行实地核查，并作出批准或者不予批准的决定。批准举办的，应当作出书面决定；不予批准的，应当书面通知申请人并说明理由。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff80818198a7eafa0198f58c44cd7f08 := remaining .day 30
theorem rule_ff80818198a7eafa0198f58c44cd7f08 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198f58c44cd7f08 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7eafa0198f58c44cd7f08 .day 29, left_ff80818198a7eafa0198f58c44cd7f08 .day 30, left_ff80818198a7eafa0198f58c44cd7f08 .day 31, left_ff80818198a7eafa0198f58c44cd7f08 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文
第二十八条　供热企业不得擅自停业。确需停业的，应当在采暖供热期开始六个月前向有审批权限的部门提出申请，有审批权限的部门应当自收到申请之日起二十日内作出是否批准的决定。
经批准停业的供热企业应当对供热范围内相关用户、设施管理以及热费等事宜作出妥善安排，在当年采暖供热期开始三个月前与承接的供热企业完成交接，并向供热主管部门提交书面报告。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff80818199e72aa4019a104f56dd2f21 := remaining .day 20
theorem rule_ff80818199e72aa4019a104f56dd2f21 (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a104f56dd2f21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818199e72aa4019a104f56dd2f21 .day 19, left_ff80818199e72aa4019a104f56dd2f21 .day 20, left_ff80818199e72aa4019a104f56dd2f21 .day 21, left_ff80818199e72aa4019a104f56dd2f21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文
第十条　重点管理区和一般管理区均实行犬只狂犬病免疫制度。
犬只自出生满三个月之日起十五日内或者免疫间隔期满前，应当接受狂犬病免疫接种，取得狂犬病免疫证。
重点管理区的犬只在狂犬病免疫接种时植入电子芯片。
期限余量 · 「自出生满三个月之日起十五日内」
-/
def left_ff8080817321d55601732d66580c097e := remaining .day 15
theorem rule_ff8080817321d55601732d66580c097e (used : Nat) :
    (∃ r : Int, left_ff8080817321d55601732d66580c097e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080817321d55601732d66580c097e .day 14, left_ff8080817321d55601732d66580c097e .day 15, left_ff8080817321d55601732d66580c097e .day 16, left_ff8080817321d55601732d66580c097e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文
第十条　市市场监督管理部门负责建设全市统一的预付卡协同服务平台（以下简称"协同服务平台"）。协同服务平台应当具备业务办理、信息查询等功能，同时归集有关预付卡发行、兑付、预收资金存管等信息，为经营者、消费者提供便利化信息服务。
纳入预收资金存管的经营者应当自首次发行预付卡之日起十日内，将经营者名称、经营场所、注册资本、发卡形式、存管银行账号等信息准确、完整地录入协同服务平台，不得延迟录入信息或者录入虚假信息。
鼓励未纳入预收资金存管的经营者将经营者名称、经营场所、注册资本、发卡形式等信息录入协同服务平台。
按规定应当纳入预收资金存管范围的经营者在本条例施行前已经发行预付卡的，应当于本条例施行之日起九十日内，将本条第二款所列信息录入协同服务平台。
协同服务平台应当与本市政务服务平台、一体化大数据平台、公共信用平台等信息系统实现互联互通。
期限余量 · 「自首次发行预付卡之日起十日内」
-/
def left_ff808181869cd6290186a11df8045d0c := remaining .day 10
theorem rule_ff808181869cd6290186a11df8045d0c (used : Nat) :
    (∃ r : Int, left_ff808181869cd6290186a11df8045d0c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181869cd6290186a11df8045d0c .day 9, left_ff808181869cd6290186a11df8045d0c .day 10, left_ff808181869cd6290186a11df8045d0c .day 11, left_ff808181869cd6290186a11df8045d0c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第三十二条　保护规划报送审批前，组织编制机关应当公开征求意见，征求意见时间不得少于三十日。
历史文化名村、传统村落保护规划报送审批前，组织编制机关应当征得村民会议或者村民代表会议研究同意。
组织编制机关应当自保护规划批准之日起三十日内，通过政府官方网站、报刊、新闻媒体等平台，向社会公布保护规划主要内容。
期限余量 · 「自保护规划批准之日起三十日内」
-/
def left_ff80808175265dd4017586fa728c4e85 := remaining .day 30
theorem rule_ff80808175265dd4017586fa728c4e85 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd4017586fa728c4e85 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd4017586fa728c4e85 .day 29, left_ff80808175265dd4017586fa728c4e85 .day 30, left_ff80808175265dd4017586fa728c4e85 .day 31, left_ff80808175265dd4017586fa728c4e85 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文
第二十条　古树名木死亡的，养护责任人应当及时报告县（市、区）人民政府古树名木主管部门；古树名木主管部门接到报告后，应当在十个工作日内组织人员进行核实，并查明古树名木死亡原因；确认古树名木死亡的，应当依法报上级古树名木主管部门备案。
古树名木死亡后，仍然具有重要景观、文化、科研价值的，可以采取防腐、防倒伏等相应措施予以保留。
禁止擅自处理死亡的古树名木。
期限余量 · 「十个工作日内」
-/
def left_ff808181927f12760193f799ac115fe3 := remaining .workday 10
theorem rule_ff808181927f12760193f799ac115fe3 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760193f799ac115fe3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f12760193f799ac115fe3 .workday 9, left_ff808181927f12760193f799ac115fe3 .workday 10, left_ff808181927f12760193f799ac115fe3 .workday 11, left_ff808181927f12760193f799ac115fe3 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文
第五十八条　违反本条例第五十四条第二款规定，在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，由城市管理（综合行政执法）主管部门或者生态环境主管部门责令改正，可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff541ea01a0242d901c6ace := inBand 50000 200000
theorem rule_ff8081819ff541ea01a0242d901c6ace (fen : Nat) :
    fine_ff8081819ff541ea01a0242d901c6ace fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a0242d901c6ace 49999, fine_ff8081819ff541ea01a0242d901c6ace 50000, fine_ff8081819ff541ea01a0242d901c6ace 200000, fine_ff8081819ff541ea01a0242d901c6ace 200001) =
    (false, true, true, false) := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第四十三条　违反本条例第二十七条第一款规定设置招牌的，由城市管理（综合行政执法）部门责令限期拆除、清理；逾期不拆除或者清理的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817e008eb5017e0a488bc3264a := inBand 100000 500000
theorem rule_ff8081817e008eb5017e0a488bc3264a (fen : Nat) :
    fine_ff8081817e008eb5017e0a488bc3264a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817e008eb5017e0a488bc3264a 99999, fine_ff8081817e008eb5017e0a488bc3264a 100000, fine_ff8081817e008eb5017e0a488bc3264a 500000, fine_ff8081817e008eb5017e0a488bc3264a 500001) =
    (false, true, true, false) := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文
第四十四条　在本市行政区域内燃放孔明灯，违反治安管理规定的，由公安机关责令改正，处三百元以上五百元以下罚款；违反森林消防安全、民用机场管理等相关规定的，由相关部门依据有关法律法规予以处罚。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def fine_ff8081817b5e8945017b6280f56c093e := inBand 30000 50000
theorem rule_ff8081817b5e8945017b6280f56c093e (fen : Nat) :
    fine_ff8081817b5e8945017b6280f56c093e fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (fine_ff8081817b5e8945017b6280f56c093e 29999, fine_ff8081817b5e8945017b6280f56c093e 30000, fine_ff8081817b5e8945017b6280f56c093e 50000, fine_ff8081817b5e8945017b6280f56c093e 50001) =
    (false, true, true, false) := by decide

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文
第五十六条　违反本条例第四十九条第一款规定，在特殊水体水域内（含水中小岛、绿地）开展餐饮加工经营活动的，由市、县（市、区）人民政府城市管理（综合行政执法）部门责令改正，可以处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0a8040dfd6830 := inBand 2000000 5000000
theorem rule_ff8081819ff54a6401a0a8040dfd6830 (fen : Nat) :
    fine_ff8081819ff54a6401a0a8040dfd6830 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0a8040dfd6830 1999999, fine_ff8081819ff54a6401a0a8040dfd6830 2000000, fine_ff8081819ff54a6401a0a8040dfd6830 5000000, fine_ff8081819ff54a6401a0a8040dfd6830 5000001) =
    (false, true, true, false) := by decide

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文
第四十六条　机关、团体、企业、事业等单位违反本条例第二十七条规定，未对消防车通道、消防登高操作面设置标志和标线标识的，由消防救援部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff808181927f09310192bc867f934c1a := inBand 500000 1000000
theorem rule_ff808181927f09310192bc867f934c1a (fen : Nat) :
    fine_ff808181927f09310192bc867f934c1a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808181927f09310192bc867f934c1a 499999, fine_ff808181927f09310192bc867f934c1a 500000, fine_ff808181927f09310192bc867f934c1a 1000000, fine_ff808181927f09310192bc867f934c1a 1000001) =
    (false, true, true, false) := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第十八条　建设单位应当自业主大会筹备组成立之日起七日内，向筹备组提供以下资料：
（一）物业服务区域证明；
（二）房屋以及建筑物面积清册；
（三）业主名册；
（四）规划总平面图或者建设工程设计总平面图；
（五）交付使用共用设施设备的证明；
（六）物业服务用房配置证明；
（七）依照法律、法规应当提供的其他资料。
期限余量 · 「自业主大会筹备组成立之日起七日内」
-/
def left_ff808181907351a50190ca1737c95580 := remaining .day 7
theorem rule_ff808181907351a50190ca1737c95580 (used : Nat) :
    (∃ r : Int, left_ff808181907351a50190ca1737c95580 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181907351a50190ca1737c95580 .day 6, left_ff808181907351a50190ca1737c95580 .day 7, left_ff808181907351a50190ca1737c95580 .day 8, left_ff808181907351a50190ca1737c95580 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文
第十七条　违反本条例第十一条规定，提供燃放烟花爆竹的相关服务的，由公安机关责令改正，并处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_2c90e5b9681cdbbd01686006db921306 := inBand 100000 500000
theorem rule_2c90e5b9681cdbbd01686006db921306 (fen : Nat) :
    fine_2c90e5b9681cdbbd01686006db921306 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5b9681cdbbd01686006db921306 99999, fine_2c90e5b9681cdbbd01686006db921306 100000, fine_2c90e5b9681cdbbd01686006db921306 500000, fine_2c90e5b9681cdbbd01686006db921306 500001) =
    (false, true, true, false) := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第八条　机动车经公安机关交通管理部门登记后，方可上道路行驶。
电动自行车以及其他依法应当登记的非机动车，经公安机关交通管理部门登记后，方可上道路行驶。核发临时号牌、实施过渡期管理的电动自行车，在过渡期内可以上道路行驶，过渡期满后不得再上道路行驶。新购买的电动自行车，自购车之日起三十日内可以凭购车发票和产品合格证上道路行驶。
从事道路客运经营的车辆，应当依法取得道路运输经营许可，并获取车辆营运证后，方可从事道路客运经营活动。
期限余量 · 「自购车之日起三十日内」
-/
def left_ff8081817e008eb5017e0a450bdd2611 := remaining .day 30
theorem rule_ff8081817e008eb5017e0a450bdd2611 (used : Nat) :
    (∃ r : Int, left_ff8081817e008eb5017e0a450bdd2611 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e008eb5017e0a450bdd2611 .day 29, left_ff8081817e008eb5017e0a450bdd2611 .day 30, left_ff8081817e008eb5017e0a450bdd2611 .day 31, left_ff8081817e008eb5017e0a450bdd2611 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
