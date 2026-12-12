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

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第四十条　采购人员及相关人员明知与供应商有利害关系而不依法回避的，给予警告，可并处以2000元以上2万元以下的罚款，由其所在单位，上级行政主管部门或者有关机关依法给予处分；情节严重的，取消其从事政府采购执业资格。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def check_fcd4a79e07d1_40 := inBand 200000 2000000
theorem rule_fcd4a79e07d1_40 (fen : Nat) :
    check_fcd4a79e07d1_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_fcd4a79e07d1_40 199999, check_fcd4a79e07d1_40 200000, check_fcd4a79e07d1_40 2000000, check_fcd4a79e07d1_40 2000001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第四十二条　采购代理机构违反本办法第十六条，第十七条的，由财政部门责令改正，给予警告，可并处以1000元以上2万元以下的罚款；情节严重的，可以责令停业整顿；对集中采购机构的主要负责人和直接责任人，由监察机关或者任免机关依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上2万元以下的罚款」
-/
def check_fcd4a79e07d1_42 := inBand 100000 2000000
theorem rule_fcd4a79e07d1_42 (fen : Nat) :
    check_fcd4a79e07d1_42 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 1900000 :=
  offset_iff 100000 2000000 fen (by decide)
example : (check_fcd4a79e07d1_42 99999, check_fcd4a79e07d1_42 100000, check_fcd4a79e07d1_42 2000000, check_fcd4a79e07d1_42 2000001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文
第四十三条　参加政府采购评审工作的人员违反本办法第二十四条规定的，由财政部门给予警告，没收收受的财物，并可视情节轻重处以3000元以上5万元以下的罚款；构成犯罪的，依法追究刑事责任。
属于国家公务员或者国家行政机关任命的其他工作人员的，还应由监察机关或者任免机关依法给予处分。属于政府采购评审专家的，还应由财政部门取消其政府采购评审专家资格，并在指定的政府采购信息发布媒体上予以公告。对其他人员，还应由其所在单位或者上级主管部门给予处分。
罚款区间 · 「3000元以上5万元以下的罚款」
-/
def check_fcd4a79e07d1_43 := inBand 300000 5000000
theorem rule_fcd4a79e07d1_43 (fen : Nat) :
    check_fcd4a79e07d1_43 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (check_fcd4a79e07d1_43 299999, check_fcd4a79e07d1_43 300000, check_fcd4a79e07d1_43 5000000, check_fcd4a79e07d1_43 5000001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第十七条　村民小组设组长一人，根据工作需要，也可以设副组长一至二人，协助组长工作。组长或者副组长由村民委员会召集本村民小组会议推选产生。新一届村民小组组长、副组长（以下简称村民小组长），应当在村民委员会换届选举完成后的三十日内推选完成。
村民小组长的任期与村民委员会成员的任期相同，可以连选连任。任何组织和个人不得指定、委派或者撤换。村民委员会成员可以兼任村民小组长。
村民小组长的推选、罢免、辞职、职务终止、补选办法参照《海南省村民委员会选举办法》有关规定执行。
日数余量 · 「三十日内」
-/
def check_c0a2890281fb_17 := remaining .day 30
theorem rule_c0a2890281fb_17 (used : Nat) :
    (∃ r : Int, check_c0a2890281fb_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c0a2890281fb_17 .day 29, check_c0a2890281fb_17 .day 30, check_c0a2890281fb_17 .day 31, check_c0a2890281fb_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第二十四条　村民委员会实行村务公开制度。村民委员会应当公开下列村务，接受村民的监督：
（一）村民会议或者村民代表会议决定的事项及其执行情况；
（二）村财务收支情况，包括水电费收缴、各项费用、收益分配、债权债务等情况；
（三）政府拨付和接受社会捐赠的救灾救助、补贴补助等资金、物资的管理使用情况以及享受政府或者社会救助的人员名单；
（四）村民委员会年度工作目标执行情况；
（五）重大治安案件和民事纠纷的处理情况；
（六）民主评议村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员情况；
（七）村民委员会协助人民政府开展工作的情况；
（八）村民委员会组织协商确定的事项及其落实情况；
（九）十分之一以上的村民或者三分之一以上的村民代表要求公开的村务；
（十）涉及本村村民利益，村民普遍关心的其他事项。
前款规定事项中，一般事项至少每季度公布一次；财务往来较多的，财务收支情况应当每月公布一次；涉及村民利益的重大事项应当随时公布。
村民委员会应当保证所公布事项的真实性。村民对公布的村务内容有疑问的，可以直接向村民委员会询问或者提出意见，也可以通过村务监督委员会要求村民委员会作出解答。村民委员会应当在十五日内作出解答。
村民小组的组务公开，参照本条规定执行。
日数余量 · 「十五日内」
-/
def check_c0a2890281fb_24 := remaining .day 15
theorem rule_c0a2890281fb_24 (used : Nat) :
    (∃ r : Int, check_c0a2890281fb_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c0a2890281fb_24 .day 14, check_c0a2890281fb_24 .day 15, check_c0a2890281fb_24 .day 16, check_c0a2890281fb_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文
第二十六条　村应当建立村务监督委员会。村务监督委员会由三至五人组成，其成员由村民会议或者村民代表会议在村民中推选产生，其中应当有具备财会、管理知识的人员。
村务监督委员会向村民会议和村民代表会议负责，其成员可以列席村民委员会会议和村民代表会议，参与各项协商活动。
村务监督委员会任期与村民委员会相同。新一届村务监督委员会应当在新一届村民委员会产生后三十日内推选产生。村民委员会成员及其近亲属不得担任村务监督委员会成员。
本条第三款规定的近亲属是指配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女和外孙子女。
日数余量 · 「三十日内」
-/
def check_c0a2890281fb_26 := remaining .day 30
theorem rule_c0a2890281fb_26 (used : Nat) :
    (∃ r : Int, check_c0a2890281fb_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c0a2890281fb_26 .day 29, check_c0a2890281fb_26 .day 30, check_c0a2890281fb_26 .day 31, check_c0a2890281fb_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文
第十九条　依法应当编制水土保持方案的生产建设项目，生产建设单位未编制水土保持方案或者编制的水土保持方案未经批准的，生产建设项目不得开工建设。
生产建设单位应当在项目开工建设后的七个工作日内，向水土保持方案审批机关报告开工信息。
工作日数余量 · 「七个工作日内」
-/
def check_1a0fea2e80a9_19 := remaining .workday 7
theorem rule_1a0fea2e80a9_19 (used : Nat) :
    (∃ r : Int, check_1a0fea2e80a9_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_1a0fea2e80a9_19 .workday 6, check_1a0fea2e80a9_19 .workday 7, check_1a0fea2e80a9_19 .workday 8, check_1a0fea2e80a9_19 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文
第三十四条　违反本办法，有下列行为之一的，由县级以上水行政主管部门责令停止违法行为，限期补办手续；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分：
（一）依法应当编制水土保持方案的，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的；
（二）生产建设项目的地点、规模发生重大变化，未补充、修改水土保持方案或者补充、修改的水土保持方案未经原审批机关批准的；
（三）水土保持方案实施过程中，未经原审批机关批准，对水土保持措施作出重大变更的。
违反前款规定，逾期不补办手续的，按照以下标准处罚：
（一）占地面积一万平方米以下或者挖填土石方总量一万立方米以下的生产建设项目，处五万元的罚款；
（二）占地面积一万平方米以上五万平方米以下或者挖填土石方总量一万立方米以上五万立方米以下的生产建设项目，处五万元以上十五万元以下的罚款；
（三）占地面积五万平方米以上十万平方米以下或者挖填土石方总量五万立方米以上十万立方米以下的生产建设项目，处十五万元以上三十万元以下的罚款；
（四）占地面积十万平方米以上或者挖填土石方总量十万立方米以上的生产建设项目，处三十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_1a0fea2e80a9_34 := inBand 5000000 15000000
theorem rule_1a0fea2e80a9_34 (fen : Nat) :
    check_1a0fea2e80a9_34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_1a0fea2e80a9_34 4999999, check_1a0fea2e80a9_34 5000000, check_1a0fea2e80a9_34 15000000, check_1a0fea2e80a9_34 15000001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文
第三十五条　违反本办法，水土保持设施未经验收或者验收不合格将生产建设项目投产使用的，由县级以上水行政主管部门责令停止生产或者使用，直至验收合格，并按照下列规定处罚：
（一）占地面积一万平方米以下或者挖填土石方总量一万立方米以下的生产建设项目，处五万元的罚款；
（二）占地面积一万平方米以上五万平方米以下或者挖填土石方总量一万立方米以上五万立方米以下的生产建设项目，处五万元以上十五万元以下的罚款；
（三）占地面积五万平方米以上十万平方米以下或者挖填土石方总量五万立方米以上十万立方米以下的生产建设项目，处十五万元以上三十万元以下的罚款；
（四）占地面积十万平方米以上或者挖填土石方总量十万立方米以上的生产建设项目，处三十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上十五万元以下的罚款」
-/
def check_1a0fea2e80a9_35 := inBand 5000000 15000000
theorem rule_1a0fea2e80a9_35 (fen : Nat) :
    check_1a0fea2e80a9_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_1a0fea2e80a9_35 4999999, check_1a0fea2e80a9_35 5000000, check_1a0fea2e80a9_35 15000000, check_1a0fea2e80a9_35 15000001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文
第十六条　有下列情形之一的，不得批准使用海域：
（一）不符合国土空间规划的；
（二）严重破坏海域资源或者损害海洋生态环境的；
（三）影响海上交通安全、海岸及其他海洋工程安全的；
（四）损害国防安全和国家海洋权益的；
（五）法律、法规禁止使用海域的其他情形。
任一情形 · 「有下列情形之一的，不得批准使用海域：」
-/
def check_8cd26a304bbc_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8cd26a304bbc_16 (x1 x2 x3 x4 x5 : Bool) :
    check_8cd26a304bbc_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8cd26a304bbc_16, and_assoc]
example : (check_8cd26a304bbc_16 false false false false false, check_8cd26a304bbc_16 false false false false true, check_8cd26a304bbc_16 true false false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文
第二十九条　有下列情形之一的，由沿海市、县、自治县人民政府不动产登记机构依法办理海域使用权注销登记，收回海域使用权不动产权属证书或者公告作废：
（一）依法收回海域使用权的；
（二）海域使用权期限届满，未申请续期或者申请续期未获批准的；
（三）填海项目形成的土地已换发国有土地使用权不动产权属证书的。
任一情形 · 「有下列情形之一的，由沿海市、县、自治县人民政府不动产登记机构依法办理海域使用权注销登记，收回海域使用权不动产权属证书或者公告作废：」
-/
def check_8cd26a304bbc_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8cd26a304bbc_29 (x1 x2 x3 : Bool) :
    check_8cd26a304bbc_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8cd26a304bbc_29, and_assoc]
example : (check_8cd26a304bbc_29 false false false, check_8cd26a304bbc_29 false false true, check_8cd26a304bbc_29 true false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文
第十七条　实行"三包"的商品，有下列情形之一的，消费者有权选择退货，销售者应当按发票价格一次退清货款，并不得收取任何费用：
(一)自售出之日起7日内发生性能故障的；
(二)在保修期内两次修理仍不能正常使用的；
(三)在"三包"有效期内，符合换货条件，但销售者无同型号同规格商品可调换的；
(四)依法经有关部门认定为不合格的。
任一情形 · 「实行"三包"的商品，有下列情形之一的，消费者有权选择退货，销售者应当按发票价格一次退清货款，并不得收取任何费用：」
-/
def check_f748abf5ed92_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f748abf5ed92_17 (x1 x2 x3 x4 : Bool) :
    check_f748abf5ed92_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f748abf5ed92_17, and_assoc]
example : (check_f748abf5ed92_17 false false false false, check_f748abf5ed92_17 false false false true, check_f748abf5ed92_17 true false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文
第三十一条　消费者组织应当自收到消费者投诉之日起10日内作出是否受理的决定。决定受理的一般投诉，应当在15日内作出办理意见；决定受理的重大复杂投诉，应当在30日内作出办理意见。决定不受理的应当向消费者说明理由。
有关管理部门对消费者的申诉或者消费者组织提请处理的案件，应当在接到申诉书或者消费者组织的建议书之日起5日内作出是否受理的决定。决定受理的，应当在60日内作出处理决定；决定不受理的，应当向消费者或者消费者组织说明理由。
日数余量 · 「自收到消费者投诉之日起10日内」
-/
def check_f748abf5ed92_31 := remaining .day 10
theorem rule_f748abf5ed92_31 (used : Nat) :
    (∃ r : Int, check_f748abf5ed92_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_f748abf5ed92_31 .day 9, check_f748abf5ed92_31 .day 10, check_f748abf5ed92_31 .day 11, check_f748abf5ed92_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文
第三十五条　对在职业教育工作中有下列情形之一的，县级以上人民政府应当给予表彰和奖励：
（一）在职业教育的统筹规划、经费筹措，职业学校及职业培训机构的举办和建设，职业技术人才的培养和培训等方面做出显著成绩的；
（二）在职业教育的教学实践、教材建设，职业教育的改革和科研方面做出显著成绩的；
（三）在捐资助学、提供贷款、提供教学设备和条件、优先安排征地和基建计划及舆论宣传等方面作出显著成绩的。
任一情形 · 「对在职业教育工作中有下列情形之一的，县级以上人民政府应当给予表彰和奖励：」
-/
def check_467d15cffff0_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_467d15cffff0_35 (x1 x2 x3 : Bool) :
    check_467d15cffff0_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_467d15cffff0_35, and_assoc]
example : (check_467d15cffff0_35 false false false, check_467d15cffff0_35 false false true, check_467d15cffff0_35 true false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第十四条　机动车所有人有下列情形之一的，不予办理其新购置机动车注册和转移登记：
（一）依法应当办理机动车注销登记而未办理的；
（二）连续两个检验周期未按规定办理其所有的机动车检验手续的；
（三）其他不符合登记的情形。
任一情形 · 「机动车所有人有下列情形之一的，不予办理其新购置机动车注册和转移登记：」
-/
def check_e83476478a4d_14 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e83476478a4d_14 (x1 x2 x3 : Bool) :
    check_e83476478a4d_14 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e83476478a4d_14, and_assoc]
example : (check_e83476478a4d_14 false false false, check_e83476478a4d_14 false false true, check_e83476478a4d_14 true false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第十七条　机动车学习或者实习驾驶人不得有下列行为：
（一）学习驾驶人在教练不随车指导下，上道路驾驶车辆；
（二）学习驾驶人使用非教练车上道路驾驶；
（三）实习期内驾驶公共汽车、营运客车；
（四）实习期内驾驶执行任务的特种车辆或者载有危险物品的机动车；
（五）实习期内驾驶机动车牵引挂车；
（六）实习期内机动车未粘贴或者悬挂实习标志。
禁止行为 · 「机动车学习或者实习驾驶人不得有下列行为：」
-/
def check_e83476478a4d_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e83476478a4d_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e83476478a4d_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e83476478a4d_17, and_assoc]
example : (check_e83476478a4d_17 false false false false false false, check_e83476478a4d_17 false false false false false true, check_e83476478a4d_17 true false false false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第二十六条　公安机关交通管理部门每年应当对道路临时停车泊位进行评估，并根据评估结果进行调整。
有下列情形之一的，公安机关交通管理部门应当及时调整或者撤销道路临时停车泊位：
（一）道路交通状况发生变化，使用道路临时停车泊位已经影响行人、车辆正常通行的；
（二）道路周边停车场已经能够满足车辆停放需求的；
（三）因城市基础设施或者其他公共设施建设需要的；
（四）其他需要调整或者撤销的情形。
任一情形 · 「有下列情形之一的，公安机关交通管理部门应当及时调整或者撤销道路临时停车泊位：」
-/
def check_e83476478a4d_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_e83476478a4d_26 (x1 x2 x3 x4 : Bool) :
    check_e83476478a4d_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_e83476478a4d_26, and_assoc]
example : (check_e83476478a4d_26 false false false false, check_e83476478a4d_26 false false false true, check_e83476478a4d_26 true false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第四十四条　交通事故当事人具有下列情形之一的，应当认定为交通肇事逃逸行为：
（一）明知发生交通事故，仍驾车逃离事故现场或者为逃避法律责任弃车离开事故现场的；
（二）报案后不履行现场听候处理义务，弃车离开事故现场的；
（三）为逃避法律追究而逃跑的其他情形。
任一情形 · 「交通事故当事人具有下列情形之一的，应当认定为交通肇事逃逸行为：」
-/
def check_e83476478a4d_44 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e83476478a4d_44 (x1 x2 x3 : Bool) :
    check_e83476478a4d_44 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e83476478a4d_44, and_assoc]
example : (check_e83476478a4d_44 false false false, check_e83476478a4d_44 false false true, check_e83476478a4d_44 true false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第四十九条　未造成人员伤亡的交通事故，有下列情形之一的，当事人可以直接向保险公司报告，保险公司应当依法理赔：
（一）当事人依法自行协商处理的交通事故；
（二）仅造成自身车辆物品损失的单方交通事故；
（三）车辆在道路以外通行时发生的事故。
任一情形 · 「未造成人员伤亡的交通事故，有下列情形之一的，当事人可以直接向保险公司报告，保险公司应当依法理赔：」
-/
def check_e83476478a4d_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e83476478a4d_49 (x1 x2 x3 : Bool) :
    check_e83476478a4d_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e83476478a4d_49, and_assoc]
example : (check_e83476478a4d_49 false false false, check_e83476478a4d_49 false false true, check_e83476478a4d_49 true false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第五十六条　公安机关交通管理部门应当建立健全投诉、举报制度，公布投诉、举报电话、信箱或者电子邮箱。接到投诉、举报之日起15日内决定是否受理，并告知投诉、举报人；对决定受理的，应当及时组织调查并将处理结果告知投诉、举报人。
日数余量 · 「15日内」
-/
def check_e83476478a4d_56 := remaining .day 15
theorem rule_e83476478a4d_56 (used : Nat) :
    (∃ r : Int, check_e83476478a4d_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_e83476478a4d_56 .day 14, check_e83476478a4d_56 .day 15, check_e83476478a4d_56 .day 16, check_e83476478a4d_56 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第六十一条　行人有下列行为之一的，处警告或者50元罚款：
（一）违反交通信号、不服从交通警察现场指挥通行；
（二）有人行横道或者过街设施，横过道路不走人行横道或者过街设施；
（三）跨越道路隔离设施；
（四）在机动车道上拦乘机动车或者在车行道内坐卧、停留、嬉闹；
（五）不按规定通过铁路道口；
（六）追车、扒车、强行拦车等妨碍道路交通安全行为；
（七）抛物击车等妨碍道路交通安全行为；
（八）进入高速公路或者禁止行人通行的立交桥及其他桥梁；
（九）在机动车道内穿行，兜售、发送物品。
任一情形 · 「行人有下列行为之一的，处警告或者50元罚款：」
-/
def check_e83476478a4d_61 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_e83476478a4d_61 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_e83476478a4d_61 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_e83476478a4d_61, and_assoc]
example : (check_e83476478a4d_61 false false false false false false false false false, check_e83476478a4d_61 false false false false false false false false true, check_e83476478a4d_61 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文
第六十二条　乘车人有下列行为之一的，处警告或者50元罚款：
（一）未按规定使用安全带；
（二）未按规定佩戴安全头盔；
（三）乘坐摩托车未正向骑坐；
（四）向车外抛撒物品；
（五）车辆未停稳时下车。
任一情形 · 「乘车人有下列行为之一的，处警告或者50元罚款：」
-/
def check_e83476478a4d_62 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e83476478a4d_62 (x1 x2 x3 x4 x5 : Bool) :
    check_e83476478a4d_62 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e83476478a4d_62, and_assoc]
example : (check_e83476478a4d_62 false false false false false, check_e83476478a4d_62 false false false false true, check_e83476478a4d_62 true false false false false) =
    (false, true, true) := by decide

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文
第十二条　以电捕、药捕等方式非法捕杀野生蚯蚓，破坏生态环境的，由市、县、自治县人民政府林业、农业农村主管部门和有关自然保护地管理机构按照职责分工没收猎获物、猎捕工具和违法所得，并处猎获物价值一倍以上三倍以下罚款；没有猎获物或者猎获物价值不足一千元的，并处一千元以上三千元以下罚款；构成犯罪的，依法追究刑事责任。
通过声诱、模拟营造野生动物栖息环境等方式擅自将爪哇金丝燕等陆生野生动物招引到指定地点，妨碍野生动物生息繁衍的，由市、县、自治县人民政府野生动物保护主管部门责令停止违法行为，并处野生动物价值一倍以上三倍以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_a98e0f40762a_12 := inBand 100000 300000
theorem rule_a98e0f40762a_12 (fen : Nat) :
    check_a98e0f40762a_12 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_a98e0f40762a_12 99999, check_a98e0f40762a_12 100000, check_a98e0f40762a_12 300000, check_a98e0f40762a_12 300001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文
第十四条　以食用为目的猎捕、交易、运输省重点保护野生动物的，按照《中华人民共和国野生动物保护法》的有关规定从重处罚。
以禁止食用的野生动物的名称、别称、图案制作菜谱招徕、诱导顾客食用的，由市、县、自治县人民政府市场监督管理部门责令停止违法行为，限期改正，没收违法所得，并处违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足五千元的，处一万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_a98e0f40762a_14 := inBand 1000000 10000000
theorem rule_a98e0f40762a_14 (fen : Nat) :
    check_a98e0f40762a_14 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a98e0f40762a_14 999999, check_a98e0f40762a_14 1000000, check_a98e0f40762a_14 10000000, check_a98e0f40762a_14 10000001) =
    (false, true, true, false) := by decide

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文
第十八条　本办法自2023年5月1日起施行。
施行日 · 「本办法自2023年5月1日起施行。」
-/
def check_a98e0f40762a_18 := reached 20230501
theorem rule_a98e0f40762a_18 (d : Nat) (h : check_a98e0f40762a_18 d) (later : Nat) (le : d ≤ later) :
    check_a98e0f40762a_18 later := reached_later h le
example : ¬ check_a98e0f40762a_18 20230430 ∧ check_a98e0f40762a_18 20230501 := by
  unfold check_a98e0f40762a_18 reached
  decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文
第二十五条　审计机关在预算执行情况审计中发现经批准的预算有下列情形之一的，可以向本级人民政府提出处理建议：
（一）编制不符合实际需要的；
（二）情况发生变化难以执行的；
（三）审计机关认为应当进行调整的情形；
（四）法律、法规规定的其他情形。
任一情形 · 「审计机关在预算执行情况审计中发现经批准的预算有下列情形之一的，可以向本级人民政府提出处理建议：」
-/
def check_c1ad6430e66b_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c1ad6430e66b_25 (x1 x2 x3 x4 : Bool) :
    check_c1ad6430e66b_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c1ad6430e66b_25, and_assoc]
example : (check_c1ad6430e66b_25 false false false false, check_c1ad6430e66b_25 false false false true, check_c1ad6430e66b_25 true false false false) =
    (false, true, true) := by decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文
第二十七条　各级财政部门应当自下列文件获得批准或者制定之日起20日内报送本级和上一级审计机关：
（一）本级人民代表大会批准的预算；
（二）本级人民代表大会常务委员会批准调整的预算；
（三）本级人民代表大会常务委员会批准的决算；
（四）本级财政季度和年度预算执行情况分析报告。
日数余量 · 「自下列文件获得批准或者制定之日起20日内」
-/
def check_c1ad6430e66b_27 := remaining .day 20
theorem rule_c1ad6430e66b_27 (used : Nat) :
    (∃ r : Int, check_c1ad6430e66b_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_c1ad6430e66b_27 .day 19, check_c1ad6430e66b_27 .day 20, check_c1ad6430e66b_27 .day 21, check_c1ad6430e66b_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文
第三十三条　各级人民政府有关部门应当将本级人民政府确定的重点政府投资建设项目规划、计划、立项、可行性研究报告、初步设计和概算总投资、开工批准文件、竣工验收文件等资料在文件制定之日起10个工作日内报送同级审计机关。
工作日数余量 · 「10个工作日内」
-/
def check_c1ad6430e66b_33 := remaining .workday 10
theorem rule_c1ad6430e66b_33 (used : Nat) :
    (∃ r : Int, check_c1ad6430e66b_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_c1ad6430e66b_33 .workday 9, check_c1ad6430e66b_33 .workday 10, check_c1ad6430e66b_33 .workday 11, check_c1ad6430e66b_33 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文
第十六条　少数民族文化被批准列入非物质文化遗产代表性项目名录的，可以命名代表性传承人。代表性传承人应当符合下列条件：
（一）熟练掌握其传承的本民族非物质文化遗产；
（二）在特定领域内具有代表性，并在一定区域内具有较大影响；
（三）积极开展传承活动。
全部条件 · 「代表性传承人应当符合下列条件：」
-/
def check_a301548b3d4d_16 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_a301548b3d4d_16 (x1 x2 x3 : Bool) :
    check_a301548b3d4d_16 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_a301548b3d4d_16, and_assoc]
example : (check_a301548b3d4d_16 true true true, check_a301548b3d4d_16 true true false, check_a301548b3d4d_16 false true true) =
    (true, false, false) := by decide

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文
第十四条　缓缴、减缴、免缴政府非税收入的，缴款人应当向执收单位提出书面申请。执收单位应当自受理之日起5个工作日内审核，对不符合缓缴、减缴、免缴规定的，直接答复并说明理由；对符合缓缴、减缴、免缴规定的，报同级财政部门审批。财政部门应当自受理之日起10个工作日内按照审批权限办理。国家和本省另有规定的，从其规定。
前款规定的缓缴、减缴、免缴事项的审批，只适用于本级政府非税收入。
经批准缓缴、减缴、免缴政府非税收入的，财政部门应当即时予以公示。
任何单位和个人不得擅自决定缓缴、减缴、免缴政府非税收入。
工作日数余量 · 「自受理之日起5个工作日内」
-/
def check_0c926f0b3f59_14 := remaining .workday 5
theorem rule_0c926f0b3f59_14 (used : Nat) :
    (∃ r : Int, check_0c926f0b3f59_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0c926f0b3f59_14 .workday 4, check_0c926f0b3f59_14 .workday 5, check_0c926f0b3f59_14 .workday 6, check_0c926f0b3f59_14 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文
第三十一条　任何单位和个人有权监督和举报政府非税收入管理中的违法行为。
财政、监察、审计、价格等部门和人民银行应当按照各自职责受理、调查、处理有关举报或者投诉，将处理结果及时反馈举报人、投诉人，并为举报人、投诉人保密。受理举报或者投诉的部门认为举报或者投诉事项不属于本部门职责范围的，应当在5个工作日内移交有权处理的部门。
工作日数余量 · 「5个工作日内」
-/
def check_0c926f0b3f59_31 := remaining .workday 5
theorem rule_0c926f0b3f59_31 (used : Nat) :
    (∃ r : Int, check_0c926f0b3f59_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0c926f0b3f59_31 .workday 4, check_0c926f0b3f59_31 .workday 5, check_0c926f0b3f59_31 .workday 6, check_0c926f0b3f59_31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文
第三十七条　有本条例第二十七条规定情形之一的，由县级以上人民政府财政部门或者法律、法规规定的其他部门没收违法所得、作案工具及非法票据，对单位处5000元以上5万元以下罚款；情节严重的，处5万元以上10万元以下罚款；对直接负责的主管人员和其他直接责任人员处3000元以上2万元以下罚款；情节严重的，处2万元以上5万元以下罚款；属于国家工作人员的，还应当依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def check_0c926f0b3f59_37 := inBand 500000 5000000
theorem rule_0c926f0b3f59_37 (fen : Nat) :
    check_0c926f0b3f59_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_0c926f0b3f59_37 499999, check_0c926f0b3f59_37 500000, check_0c926f0b3f59_37 5000000, check_0c926f0b3f59_37 5000001) =
    (false, true, true, false) := by decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文
第四十五条　违反本条例第十一条规定，有下列行为之一的，由公安机关等相关行政执法部门予以处罚：
（一）在公共场所赤膊的，责令改正；拒不改正的，处五十元以上二百元以下罚款；
（二）在公共海滩、公共浴场裸晒、裸泳的，责令改正；拒不改正的，处二百元以上五百元以下罚款；
（三）等候公共服务、使用公共设施、参加公共活动、乘坐公共交通工具时插队、抢占座位的，责令改正，可处五十元以上二百元以下罚款；
（四）在应当保持安静的公共场所大声喧哗或者制造噪音的，责令改正，可处五十元以上二百元以下罚款。
任一情形 · 「违反本条例第十一条规定，有下列行为之一的，由公安机关等相关行政执法部门予以处罚：」
-/
def check_d75aef215379_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d75aef215379_45 (x1 x2 x3 x4 : Bool) :
    check_d75aef215379_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d75aef215379_45, and_assoc]
example : (check_d75aef215379_45 false false false false, check_d75aef215379_45 false false false true, check_d75aef215379_45 true false false false) =
    (false, true, true) := by decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文
第四十六条　违反本条例第十一条、第十五条规定，有下列违反环境噪声管理行为的，由公安机关等相关行政执法部门责令改正；拒不改正的，处二百元以上五百元以下罚款：
（一）在公共场所进行娱乐、集会、经营等活动，使用音响器材音量过大干扰他人工作和生活的；
（二）在室内进行装修装饰作业、居家娱乐、体育锻炼等活动，不遵守作业、作息时间，发出严重干扰周围居民生活的环境噪声的。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d75aef215379_46 := inBand 20000 50000
theorem rule_d75aef215379_46 (fen : Nat) :
    check_d75aef215379_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d75aef215379_46 19999, check_d75aef215379_46 20000, check_d75aef215379_46 50000, check_d75aef215379_46 50001) =
    (false, true, true, false) := by decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文
第四十七条　违反本条例第十二条规定，有下列影响公共环境卫生行为的，由综合行政执法部门予以处罚：
（一）随地吐痰、吐槟榔渣汁、吐甘蔗渣、吐口香糖、便溺、乱扔废弃物的，责令清除，处五十元罚款；
（二）在室内公共场所、公共交通工具内以及学校、幼儿园、医疗卫生机构等特殊场所内吸烟（含电子烟）的，责令改正，并处五十元罚款；拒不改正的，处二百元以上五百元以下罚款；
（三）在公共场所和公共设施涂写、刻画、粘贴、喷涂，污损公共场所标示物的，责令清除，处二百元以上一千元以下罚款；情节严重的，处一千元以上二千元以下罚款；
（四）从建筑物、构筑物及其他设施内向外抛洒物品的，责令清除，处五百元罚款；造成他人损害的，依法承担法律责任；
（五）临路临街的单位、门店、住户不履行“门前三包”责任的，处五百元以上一千元以下罚款；情节严重的，处一千元以上三千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_d75aef215379_47 := inBand 20000 50000
theorem rule_d75aef215379_47 (fen : Nat) :
    check_d75aef215379_47 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d75aef215379_47 19999, check_d75aef215379_47 20000, check_d75aef215379_47 50000, check_d75aef215379_47 50001) =
    (false, true, true, false) := by decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文
第五十条　违反本条例第十五条规定，有下列行为之一的，由综合行政执法部门责令改正；拒不改正的，处五十元以上二百元以下罚款：
（一）占用公共区域和设施、乱搭乱建，影响他人生活、危害他人安全的；
（二）在建筑物的公共通道、楼梯间、安全出口等区域停放电动车或者为电动车充电的。
有前款第一项规定情形，属于违法建筑的，依照有关法律、法规规定处罚。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_d75aef215379_50 := inBand 5000 20000
theorem rule_d75aef215379_50 (fen : Nat) :
    check_d75aef215379_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_d75aef215379_50 4999, check_d75aef215379_50 5000, check_d75aef215379_50 20000, check_d75aef215379_50 20001) =
    (false, true, true, false) := by decide

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文
第五十一条　违反本条例第十五条规定，有下列行为之一的，由相关行政执法部门责令改正；拒不改正的，处五十元以上三百元以下罚款：
（一）不及时清理宠物在公共场所排泄物的；
（二）携带宠物（导盲犬除外）进入室内公共场所和人口密集区域的；
（三）携犬出户时，未由成年人用束犬链（绳）牵领的。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def check_d75aef215379_51 := inBand 5000 30000
theorem rule_d75aef215379_51 (fen : Nat) :
    check_d75aef215379_51 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_d75aef215379_51 4999, check_d75aef215379_51 5000, check_d75aef215379_51 30000, check_d75aef215379_51 30001) =
    (false, true, true, false) := by decide

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文
第二十八条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_de2f62edfbfe_28 := reached 20250301
theorem rule_de2f62edfbfe_28 (d : Nat) (h : check_de2f62edfbfe_28 d) (later : Nat) (le : d ≤ later) :
    check_de2f62edfbfe_28 later := reached_later h le
example : ¬ check_de2f62edfbfe_28 20250228 ∧ check_de2f62edfbfe_28 20250301 := by
  unfold check_de2f62edfbfe_28 reached
  decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文
第二十八条　旅游景区经营者及其从业人员应当向旅游者宣传旅游生态环境保护知识和文明旅游行为规范，引导旅游者文明旅游，及时劝阻旅游者的不文明行为。旅游景区从业人员不得有下列行为：
（一）不尊重旅游景区所在地或者旅游者的宗教信仰、民族习惯和风俗禁忌；
（二）向旅游者提供本规定第二十七条禁止的游览项目；
（三）误导、纠缠、诱骗或者胁迫旅游者消费；
（四）传播淫秽、低俗、迷信思想；
（五）侮辱、殴打旅游者；
（六）造成严重社会不良影响的其他行为。
禁止行为 · 「旅游景区从业人员不得有下列行为：」
-/
def check_1b2cdf90fd3b_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_1b2cdf90fd3b_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_1b2cdf90fd3b_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_1b2cdf90fd3b_28, and_assoc]
example : (check_1b2cdf90fd3b_28 false false false false false false, check_1b2cdf90fd3b_28 false false false false false true, check_1b2cdf90fd3b_28 true false false false false false) =
    (false, true, true) := by decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文
第二十九条　旅游者在旅游景区进行游览活动时，应当遵守有关法律法规的规定和文明旅游行为规范，不得有下列行为：
（一）破坏公共环境卫生、公共设施； 
（二）违反旅游景区所在地社会风俗、民族生活习惯；
（三）破坏自然资源、生态环境，违反野生动植物保护法律法规； 
（四）刻划、涂污或者以其他方式损毁、破坏文物古迹；
（五）不顾劝阻、警示从事危及自身以及他人人身财产安全的活动；
（六）参与赌博、色情、涉毒等活动；
（七）造成严重社会不良影响的其他行为。
禁止行为 · 「旅游者在旅游景区进行游览活动时，应当遵守有关法律法规的规定和文明旅游行为规范，不得有下列行为：」
-/
def check_1b2cdf90fd3b_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_1b2cdf90fd3b_29 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_1b2cdf90fd3b_29 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_1b2cdf90fd3b_29, and_assoc]
example : (check_1b2cdf90fd3b_29 false false false false false false false, check_1b2cdf90fd3b_29 false false false false false false true, check_1b2cdf90fd3b_29 true false false false false false false) =
    (false, true, true) := by decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文
第四十条　违反本规定第八条规定，新建、改建、扩建旅游景区及其配套设施，未经法定程序报批的，由县级以上人民政府有关主管部门责令停止建设，并处五万元以上五十万元以下的罚款。形成既成事实，造成重复建设的，依法予以拆除。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_1b2cdf90fd3b_40 := inBand 5000000 50000000
theorem rule_1b2cdf90fd3b_40 (fen : Nat) :
    check_1b2cdf90fd3b_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_1b2cdf90fd3b_40 4999999, check_1b2cdf90fd3b_40 5000000, check_1b2cdf90fd3b_40 50000000, check_1b2cdf90fd3b_40 50000001) =
    (false, true, true, false) := by decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文
第四十二条　违反本规定第十六条第二款规定，旅游景区经营者不按照规定向旅游主管部门及有关部门报送经营和财务信息等统计资料，提供虚假数据或者伪造统计资料的，由县级以上人民政府统计机构给予警告，责令改正；拒不改正的，处五千元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_1b2cdf90fd3b_42 := inBand 500000 5000000
theorem rule_1b2cdf90fd3b_42 (fen : Nat) :
    check_1b2cdf90fd3b_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_1b2cdf90fd3b_42 499999, check_1b2cdf90fd3b_42 500000, check_1b2cdf90fd3b_42 5000000, check_1b2cdf90fd3b_42 5000001) =
    (false, true, true, false) := by decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文
第四十四条　违反本规定第二十四条和第三十三条第四款规定，有下列行为之一的，由县级以上人民政府有关主管部门依照有关法律、法规的规定处罚：
（一）旅游景区经营者未按照规划设置店铺、摊位的；
（二）旅游景区经营者未公开服务项目和收费标准，未对所出售的商品和提供的服务实行统一标签、明码标价，或者误导、纠缠、诱骗或者胁迫旅游者消费的；
（三）公民、法人和其他组织擅自在旅游景区内摆摊、设点的；
（四）通过网络出售旅游景区门票未明码标价，违反国家和本省有关门票价格规定的。
任一情形 · 「违反本规定第二十四条和第三十三条第四款规定，有下列行为之一的，由县级以上人民政府有关主管部门依照有关法律、法规的规定处罚：」
-/
def check_1b2cdf90fd3b_44 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1b2cdf90fd3b_44 (x1 x2 x3 x4 : Bool) :
    check_1b2cdf90fd3b_44 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1b2cdf90fd3b_44, and_assoc]
example : (check_1b2cdf90fd3b_44 false false false false, check_1b2cdf90fd3b_44 false false false true, check_1b2cdf90fd3b_44 true false false false) =
    (false, true, true) := by decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文
第四十五条　旅游景区违反本规定第二十七条规定提供游览项目的，由县级以上人民政府旅游主管部门责令改正，没收违法所得，责令停业整顿，并处二万元以上二十万元以下罚款；有违反治安管理行为的，由公安机关依法给予处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_1b2cdf90fd3b_45 := inBand 2000000 20000000
theorem rule_1b2cdf90fd3b_45 (fen : Nat) :
    check_1b2cdf90fd3b_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_1b2cdf90fd3b_45 1999999, check_1b2cdf90fd3b_45 2000000, check_1b2cdf90fd3b_45 20000000, check_1b2cdf90fd3b_45 20000001) =
    (false, true, true, false) := by decide

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文
第四十六条　违反本规定第三十三条规定，旅游景区有下列行为之一的，由县级以上人民政府价格主管部门责令改正，并依照《海南经济特区旅游价格管理规定》的规定处罚：
（一）强行向旅游者出售联票、套票的；
（二）旅游者使用旅游经营者提供的唯一交通工具通达游览目的地或者在旅游景区进行游览，交通工具费用未计入门票价格另外收取的，或者旅游景区内由旅游者自主选择使用的交通工具的费用与门票捆绑出售的；
（三）出售的团体票价优惠幅度高于散客票价百分之二十的。
任一情形 · 「违反本规定第三十三条规定，旅游景区有下列行为之一的，由县级以上人民政府价格主管部门责令改正，并依照《海南经济特区旅游价格管理规定》的规定处罚：」
-/
def check_1b2cdf90fd3b_46 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1b2cdf90fd3b_46 (x1 x2 x3 : Bool) :
    check_1b2cdf90fd3b_46 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1b2cdf90fd3b_46, and_assoc]
example : (check_1b2cdf90fd3b_46 false false false, check_1b2cdf90fd3b_46 false false true, check_1b2cdf90fd3b_46 true false false) =
    (false, true, true) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文
第十二条　使用无线电频率应当取得许可的，应当向省人民政府无线电主管部门提出书面申请。但依法应当向国家无线电管理机构和有关部门申请的除外。
省人民政府无线电主管部门应当自受理申请之日起八个工作日内作出许可或者不予许可的决定。予以许可的，颁发无线电频率使用许可证；不予许可的，应当书面说明理由。
对商用无线电频率，省人民政府无线电主管部门可以依法采用招标、拍卖等方式进行许可。
工作日数余量 · 「自受理申请之日起八个工作日内」
-/
def check_f42452526143_12 := remaining .workday 8
theorem rule_f42452526143_12 (used : Nat) :
    (∃ r : Int, check_f42452526143_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 8 :=
  remaining_iff .workday 8 used
example : (check_f42452526143_12 .workday 7, check_f42452526143_12 .workday 8, check_f42452526143_12 .workday 9, check_f42452526143_12 .day 8) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文
第十四条　省人民政府无线电主管部门许可的无线电频率，使用期限不超过十年。
无线电频率使用期限届满需要延期的，应当在期限届满三十个工作日前向省人民政府无线电主管部门提出申请。省人民政府无线电主管部门应当自受理申请之日起八个工作日内作出准予延期或者不予延期的决定。不予延期的，应当书面说明理由。申请未获延期批准或者逾期未申请的，省人民政府无线电主管部门应当办理注销手续并收回无线电频率。
除因不可抗力外，取得无线电频率使用许可后超过两年不使用或者使用率达不到许可证规定要求的，省人民政府无线电主管部门有权撤销无线电频率使用许可，收回无线电频率。
临时使用无线电频率的，使用期限不超过十二个月。
工作日数余量 · 「自受理申请之日起八个工作日内」
-/
def check_f42452526143_14 := remaining .workday 8
theorem rule_f42452526143_14 (used : Nat) :
    (∃ r : Int, check_f42452526143_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 8 :=
  remaining_iff .workday 8 used
example : (check_f42452526143_14 .workday 7, check_f42452526143_14 .workday 8, check_f42452526143_14 .workday 9, check_f42452526143_14 .day 8) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文
第二十七条　停用或者被撤销的无线电台（站），其设置、使用单位或者个人应当自停用或者被撤销之日起三十日内，到省人民政府无线电主管部门办理无线电台执照注销手续，并交回无线电台执照。
无线电台执照被依法吊销的，持照者应当自被吊销之日起三十日内交回无线电台执照。
无线电台执照注销或者被依法吊销的，无线电台（站）的设置、使用单位或者个人应当及时拆除无线电台（站）的天线、电缆及其他附属设施，并向省人民政府无线电主管部门书面报告处理情况。
日数余量 · 「自停用或者被撤销之日起三十日内」
-/
def check_f42452526143_27 := remaining .day 30
theorem rule_f42452526143_27 (used : Nat) :
    (∃ r : Int, check_f42452526143_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f42452526143_27 .day 29, check_f42452526143_27 .day 30, check_f42452526143_27 .day 31, check_f42452526143_27 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文
第五十三条　违反本条例第十三条规定，擅自转让、出租、变相出租、以入股的形式参与经营无线电频率，或者扩大无线电频率使用范围、改变无线电频率使用用途的，由省人民政府无线电主管部门责令改正，没收违法所得；拒不改正的，并处违法所得一倍以上三倍以下的罚款；没有违法所得或者违法所得不足十万元的，处一万元以上十万元以下的罚款；造成严重后果的，吊销无线电频率使用许可证。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f42452526143_53 := inBand 1000000 10000000
theorem rule_f42452526143_53 (fen : Nat) :
    check_f42452526143_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f42452526143_53 999999, check_f42452526143_53 1000000, check_f42452526143_53 10000000, check_f42452526143_53 10000001) =
    (false, true, true, false) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文
第五十五条　违反本条例第二十三条第三款规定，未按照规定携带或者配备无线电通信设备、艇载定位识别等装置，或者配备后擅自关闭、拆卸的，由海事主管部门责令改正，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_f42452526143_55 := inBand 500000 3000000
theorem rule_f42452526143_55 (fen : Nat) :
    check_f42452526143_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_f42452526143_55 499999, check_f42452526143_55 500000, check_f42452526143_55 3000000, check_f42452526143_55 3000001) =
    (false, true, true, false) := by decide

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文
第五十六条　违反本条例第四十六条规定，擅自购买、设置、使用公众移动通信干扰器和屏蔽器或者未按批准的发射频率、功率、时间、地点和屏蔽范围使用的，由省人民政府无线电主管部门查封或者没收设备，可并处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_f42452526143_56 := inBand 500000 2000000
theorem rule_f42452526143_56 (fen : Nat) :
    check_f42452526143_56 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f42452526143_56 499999, check_f42452526143_56 500000, check_f42452526143_56 2000000, check_f42452526143_56 2000001) =
    (false, true, true, false) := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文
第二十七条　违反本条例第二十一条第二款规定，引入省外动物、动物产品，不依照规定报检，或者报检的货物与实际不符的，由县级以上人民政府农业农村主管部门处二千元以上一万元以下的罚款；情节严重的，处一万元以上十万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_3a76c6a7c110_27 := inBand 200000 1000000
theorem rule_3a76c6a7c110_27 (fen : Nat) :
    check_3a76c6a7c110_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_3a76c6a7c110_27 199999, check_3a76c6a7c110_27 200000, check_3a76c6a7c110_27 1000000, check_3a76c6a7c110_27 1000001) =
    (false, true, true, false) := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文
第二十八条　违反本条例第二十三条规定，从省外疫情有关区域引入本省禁止或者限制的特定动物、动物产品的，由县级以上人民政府农业农村主管部门没收动物、动物产品及违法所得，并处五千元以上三万元以下的罚款；违法所得超过三万元的，处违法所得一倍以上三倍以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_3a76c6a7c110_28 := inBand 500000 3000000
theorem rule_3a76c6a7c110_28 (fen : Nat) :
    check_3a76c6a7c110_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3a76c6a7c110_28 499999, check_3a76c6a7c110_28 500000, check_3a76c6a7c110_28 3000000, check_3a76c6a7c110_28 3000001) =
    (false, true, true, false) := by decide

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文
第三十一条　违反本条例第二十四条规定，破坏、侵占无障碍设施或者改变无障碍设施用途的，由有关部门责令限期改正，赔偿损失，并可以对个人处五百元以上一千元以下罚款，对单位处三千元以上三万元以下罚款；构成治安管理处罚的，由公安机关依照《中华人民共和国治安管理处罚法》处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_a5a87b670d7f_31 := inBand 50000 100000
theorem rule_a5a87b670d7f_31 (fen : Nat) :
    check_a5a87b670d7f_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_a5a87b670d7f_31 49999, check_a5a87b670d7f_31 50000, check_a5a87b670d7f_31 100000, check_a5a87b670d7f_31 100001) =
    (false, true, true, false) := by decide

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文
第二十条　违反本规定第十四条第一项、第二项规定，未使用符合法律、行政法规规定和国家标准的设施、设备，或者未遵守有关技术规范导致数据失真的，由县级以上人民政府生态环境主管部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款；拒不改正的，报经本级人民政府批准，责令停业。
违反本规定第十四条第三项、第四项规定的，由县级以上人民政府生态环境主管部门没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，并处五十万元以上二百万元以下的罚款，由授予其资质的部门吊销其资质证书，禁止从事机动车排放检验业务，报经本级人民政府批准，责令停业、关闭。
有前款规定情形的，由县级以上人民政府生态环境主管部门对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下的罚款，五年内禁止从事前款规定的业务；情节严重的，十年内禁止从事前款规定的业务。
违反本规定第十四条第五项、第六项规定的，由县级以上人民政府生态环境主管部门责令改正，处一万元以上五万元以下的罚款。
违反本规定第十四条第七项规定的，由县级以上人民政府生态环境主管部门责令改正，没收违法所得，处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_020c32d3a2f5_20 := inBand 2000000 20000000
theorem rule_020c32d3a2f5_20 (fen : Nat) :
    check_020c32d3a2f5_20 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_020c32d3a2f5_20 1999999, check_020c32d3a2f5_20 2000000, check_020c32d3a2f5_20 20000000, check_020c32d3a2f5_20 20000001) =
    (false, true, true, false) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第九条　村民对以暴力、威胁、欺骗、贿赂、伪造选票、虚报选举票数等不正当手段，妨害村民行使选举权、被选举权，破坏村民委员会选举的行为，以及其他违反《中华人民共和国村民委员会组织法》和本办法的行为，有权向乡镇人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及其有关主管部门举报。乡级或者县级人民政府应当在十五日内负责调查并依法处理。
日数余量 · 「十五日内」
-/
def check_95be9d924bec_9 := remaining .day 15
theorem rule_95be9d924bec_9 (used : Nat) :
    (∃ r : Int, check_95be9d924bec_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_95be9d924bec_9 .day 14, check_95be9d924bec_9 .day 15, check_95be9d924bec_9 .day 16, check_95be9d924bec_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第十七条　村民选举委员会应当在选举日的二十日前完成选民登记，张榜公布选民名单，发放选民证。
村民对公布的选民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。村民对处理决定不服的，可以自处理结果公布之日起三日内向乡镇人民政府选举工作指导机构申诉，乡镇人民政府选举工作指导机构应当自收到申诉之日起三日内作出处理决定，书面答复申诉人，并告知该村村民选举委员会。
村民委员会选举延期进行的，选举前应当对选民名单进行核实并重新公布。
日数余量 · 「自名单公布之日起五日内」
-/
def check_95be9d924bec_17 := remaining .day 5
theorem rule_95be9d924bec_17 (used : Nat) :
    (∃ r : Int, check_95be9d924bec_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_95be9d924bec_17 .day 4, check_95be9d924bec_17 .day 5, check_95be9d924bec_17 .day 6, check_95be9d924bec_17 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第二十一条　村民选举委员会应当在市、县、自治县、市辖区和乡镇人民政府选举工作指导机构的指导帮助下，按照国家和本省有关规定对候选人进行资格审查，有关部门应当提供必要的协助。村民选举委员会应当在候选人提名后七日内完成审查并张榜公布审查结果。
候选人对审查结果有异议的，可以在审查结果公布之日起三日内向村民选举委员会提出。村民选举委员会应当在接到异议之日起三日内进行复核，将复核结果答复提出异议的候选人并张榜公布。
日数余量 · 「七日内」
-/
def check_95be9d924bec_21 := remaining .day 7
theorem rule_95be9d924bec_21 (used : Nat) :
    (∃ r : Int, check_95be9d924bec_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_95be9d924bec_21 .day 6, check_95be9d924bec_21 .day 7, check_95be9d924bec_21 .day 8, check_95be9d924bec_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第二十二条　村民选举委员会应当在选举日的五日前按提名职务和提名得票多少的顺序，张榜公布经审核符合法定条件的候选人名单及其简历。
依法确定的候选人，任何组织和个人不得变更。但是，候选人在参选过程中实施或者指使他人实施暴力、威胁、欺骗、贿赂、伪造选票、虚报选举票数等行为的，取消其候选人资格。
候选人自愿放弃被选举权的，应当在候选人确定后三日内向村民选举委员会书面提出。
日数余量 · 「三日内」
-/
def check_95be9d924bec_22 := remaining .day 3
theorem rule_95be9d924bec_22 (used : Nat) :
    (∃ r : Int, check_95be9d924bec_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_95be9d924bec_22 .day 2, check_95be9d924bec_22 .day 3, check_95be9d924bec_22 .day 4, check_95be9d924bec_22 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第三十四条　当选村民委员会成员的人数少于三人的，应当在十五日内就空缺的职位另行选举，具体时间由村民选举委员会确定。另行选举应当按照本办法第二十条规定的差额数，从前次选举时该类职位未当选的被选人中按得票多少依次确定候选人。候选人以得票多的当选，但得票数不得少于已投选票总数的三分之一。
当选村民委员会成员的人数已足三人，但少于应选人数，主任职位无人当选的，应当按照前款规定另行选举；如果主任职位已有人当选，副主任或者委员缺额的，是否另行选举，由村民选举委员会提请村民会议或者村民代表会议决定。
日数余量 · 「十五日内」
-/
def check_95be9d924bec_34 := remaining .day 15
theorem rule_95be9d924bec_34 (used : Nat) :
    (∃ r : Int, check_95be9d924bec_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_95be9d924bec_34 .day 14, check_95be9d924bec_34 .day 15, check_95be9d924bec_34 .day 16, check_95be9d924bec_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第三十五条　村民选举委员会应当根据本办法的规定确定选举结果是否有效，并当场宣布，同时公布所有候选人和被选人所得票数。
候选人所得票数符合当选要求的，由村民选举委员会确认，并在完成计票的当日或者次日张榜公布当选人名单。
被选人所得票数符合当选要求但尚未经过资格审查的，村民选举委员会应当在完成计票后七日内按照本办法第二十一条规定进行资格审查，并公布当选人名单。
村民选举委员会应当将当选的村民委员会成员名单报乡镇人民政府备案。
日数余量 · 「七日内」
-/
def check_95be9d924bec_35 := remaining .day 7
theorem rule_95be9d924bec_35 (used : Nat) :
    (∃ r : Int, check_95be9d924bec_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_95be9d924bec_35 .day 6, check_95be9d924bec_35 .day 7, check_95be9d924bec_35 .day 8, check_95be9d924bec_35 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第三十八条　上一届村民委员会应当在新一届村民委员会产生当日，向新一届村民委员会移交印章，并在十日内将村民委员会办公场所、办公用具、集体财务账册、固定资产、工作档案、债权债务及其他相关资料等移交完毕。工作移交由村民选举委员会主持，由乡镇人民政府监督。
上一届村民委员会拒不按照前款规定移交的，乡镇人民政府应当督促交接或者由有关部门依法处理。不移交造成村集体或者村民财产损失的，由相关责任人依法承担赔偿责任。
日数余量 · 「十日内」
-/
def check_95be9d924bec_38 := remaining .day 10
theorem rule_95be9d924bec_38 (used : Nat) :
    (∃ r : Int, check_95be9d924bec_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_95be9d924bec_38 .day 9, check_95be9d924bec_38 .day 10, check_95be9d924bec_38 .day 11, check_95be9d924bec_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第四十一条　村民委员会成员有下列情形之一的，乡镇人民政府可以向村民委员会提出书面罢免建议，并说明罢免理由：
（一）违反法律、法规，不适合继续担任村民委员会成员的；
（二）失职、渎职造成村民利益重大损失的；
（三）连续三个月以上无正当理由不参加村民委员会工作的。
任一情形 · 「村民委员会成员有下列情形之一的，乡镇人民政府可以向村民委员会提出书面罢免建议，并说明罢免理由：」
-/
def check_95be9d924bec_41 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_95be9d924bec_41 (x1 x2 x3 : Bool) :
    check_95be9d924bec_41 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_95be9d924bec_41, and_assoc]
example : (check_95be9d924bec_41 false false false, check_95be9d924bec_41 false false true, check_95be9d924bec_41 true false false) =
    (false, true, true) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第四十二条　村民委员会应当在接到罢免要求或者罢免建议之日起三十日内召开村民会议，进行投票表决。要求或者建议罢免村民委员会主任的，由副主任主持村民会议投票表决。村民委员会逾期不召开村民会议投票表决的，或者应当主持会议的村民委员会成员声明不主持的，由乡镇人民政府派员召集村民会议投票表决。
村民委员会或者乡镇人民政府应当提前十日公告投票表决罢免要求或者建议的时间、地点。
被提出罢免的村民委员会成员有权在村民会议上进行申辩。
罢免村民委员会成员，有登记参加选举的村民过半数投票，表决有效；投票的村民过半数同意，始得罢免。
日数余量 · 「三十日内」
-/
def check_95be9d924bec_42 := remaining .day 30
theorem rule_95be9d924bec_42 (used : Nat) :
    (∃ r : Int, check_95be9d924bec_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_95be9d924bec_42 .day 29, check_95be9d924bec_42 .day 30, check_95be9d924bec_42 .day 31, check_95be9d924bec_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文
第五十条　新一届村民代表，应当在新一届村民选举委员会产生前推选产生，由乡镇人民政府颁发村民代表证。村民代表的具体名额，由乡镇人民政府提出建议，交由村民会议讨论决定。
新一届村民小组组长、副组长，应当在村民委员会换届选举完成后的三十日内推选产生。推选村民小组组长、副组长，由村民委员会召集本村民小组会议，有本村民小组参加本届村民委员会选举登记的村民三分之二以上参加，并获得参加投票的选民过半数选票，始得当选。村民小组组长、副组长候选人的条件和具体推选程序参照本办法关于村民委员会选举的规定办理。
村民小组组长、副组长的罢免、辞职、职务终止、补选，参照本办法关于村民委员会成员罢免、辞职、职务终止、补选的规定办理。
对村民小组组长、副组长，根据工作情况，给予适当补贴。村民小组组长、副组长的工作补贴列入各市县财政预算。
日数余量 · 「三十日内」
-/
def check_95be9d924bec_50 := remaining .day 30
theorem rule_95be9d924bec_50 (used : Nat) :
    (∃ r : Int, check_95be9d924bec_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_95be9d924bec_50 .day 29, check_95be9d924bec_50 .day 30, check_95be9d924bec_50 .day 31, check_95be9d924bec_50 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第十条　在松涛水库管理范围内除第九条禁止的行为外，还禁止下列行为：
（一）建设畜禽养殖场；
（二）设置装卸垃圾、粪便、油类和有毒物品的码头；
（三）在滩地或者岸边倾倒、堆放、存储土、石、矿渣、垃圾和其他固体废弃物；
（四）在正常水位线（190米等高线）以下种植农作物；
（五）炸鱼、毒鱼、电鱼；
（六）擅自捕捞长臀鮠（白骨鱼）、大鳍鳅、鳗鲡等珍稀鱼类、渔业资源幼体；
（七）清洗装贮过有毒有污染物的车辆、容器及其他物品；
（八）未经批准的车辆在坝顶、堤顶、闸坝上行驶；
（九）违反法律法规的其他行为。
禁止行为 · 「在松涛水库管理范围内除第九条禁止的行为外，还禁止下列行为：」
-/
def check_112288aac7f6_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_112288aac7f6_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_112288aac7f6_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_112288aac7f6_10, and_assoc]
example : (check_112288aac7f6_10 false false false false false false false false false, check_112288aac7f6_10 false false false false false false false false true, check_112288aac7f6_10 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第三十条　违反本规定第九条第一款第一项、第九条第二款的，由县级以上人民政府水行政主管部门责令停止违法行为，采取其他补救措施，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_112288aac7f6_30 := inBand 1000000 5000000
theorem rule_112288aac7f6_30 (fen : Nat) :
    check_112288aac7f6_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_112288aac7f6_30 999999, check_112288aac7f6_30 1000000, check_112288aac7f6_30 5000000, check_112288aac7f6_30 5000001) =
    (false, true, true, false) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第三十一条　违反本规定第九条第一款第二项的，由县级以上人民政府环境保护主管部门责令停止违法行为，限期采取治理措施，消除污染，处十万元以上一百万元以下的罚款；逾期不采取治理措施的，环境保护主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_112288aac7f6_31 := inBand 10000000 100000000
theorem rule_112288aac7f6_31 (fen : Nat) :
    check_112288aac7f6_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_112288aac7f6_31 9999999, check_112288aac7f6_31 10000000, check_112288aac7f6_31 100000000, check_112288aac7f6_31 100000001) =
    (false, true, true, false) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第三十二条　违反本规定第九条第一款第三项，第十条第二项、第三项、第七项的，由县级以上人民政府环境保护主管部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，环境保护主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_112288aac7f6_32 := inBand 2000000 20000000
theorem rule_112288aac7f6_32 (fen : Nat) :
    check_112288aac7f6_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_112288aac7f6_32 1999999, check_112288aac7f6_32 2000000, check_112288aac7f6_32 20000000, check_112288aac7f6_32 20000001) =
    (false, true, true, false) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第三十四条　违反本规定第九条第一款第五项的，由县级以上人民政府环境保护主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_112288aac7f6_34 := inBand 10000000 100000000
theorem rule_112288aac7f6_34 (fen : Nat) :
    check_112288aac7f6_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_112288aac7f6_34 9999999, check_112288aac7f6_34 10000000, check_112288aac7f6_34 100000000, check_112288aac7f6_34 100000001) =
    (false, true, true, false) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第三十五条　违反本规定第十条第一项规定的，由县级以上人民政府环境保护主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报县级以上人民政府责令拆除或者关闭。在饮用水水源保护区建设畜禽养殖场的，由县级以上人民政府环境保护主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_112288aac7f6_35 := inBand 3000000 10000000
theorem rule_112288aac7f6_35 (fen : Nat) :
    check_112288aac7f6_35 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_112288aac7f6_35 2999999, check_112288aac7f6_35 3000000, check_112288aac7f6_35 10000000, check_112288aac7f6_35 10000001) =
    (false, true, true, false) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第三十七条　违反本规定第十条第五项、第六项的，由县级以上人民政府渔业主管部门没收渔获物和违法所得，处五千元以上五万元以下的罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_112288aac7f6_37 := inBand 500000 5000000
theorem rule_112288aac7f6_37 (fen : Nat) :
    check_112288aac7f6_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_112288aac7f6_37 499999, check_112288aac7f6_37 500000, check_112288aac7f6_37 5000000, check_112288aac7f6_37 5000001) =
    (false, true, true, false) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第三十九条　违反本规定第十九条第二款、第二十一条的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施；造成水土流失的，责令限期治理；逾期不治理的，可按开垦面积或者水土流失面积处每平方米二元以上五元以下的罚款。
罚款区间 · 「二元以上五元以下的罚款」
-/
def check_112288aac7f6_39 := inBand 200 500
theorem rule_112288aac7f6_39 (fen : Nat) :
    check_112288aac7f6_39 fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 300 :=
  offset_iff 200 500 fen (by decide)
example : (check_112288aac7f6_39 199, check_112288aac7f6_39 200, check_112288aac7f6_39 500, check_112288aac7f6_39 501) =
    (false, true, true, false) := by decide

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文
第四十一条　违反本规定第二十四条第二款规定，船舶未持有合法有效的防止水域环境污染的证书与文书，或者未配置相应的防污设备和器材的，由海事管理机构、渔业主管部门按照职责分工责令限期改正，处二千元以上二万元以下的罚款；逾期不改正的，责令船舶临时停航。
违反本规定第二十四条第二款规定，船舶向松涛水库水体排放残油、废油或者倾倒垃圾的，由海事管理机构、渔业主管部门按照职责分工责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的，责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，海事管理机构、渔业主管部门按照职责分工可以指定有治理能力的单位代为治理，所需费用由船舶承担。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_112288aac7f6_41 := inBand 200000 2000000
theorem rule_112288aac7f6_41 (fen : Nat) :
    check_112288aac7f6_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_112288aac7f6_41 199999, check_112288aac7f6_41 200000, check_112288aac7f6_41 2000000, check_112288aac7f6_41 2000001) =
    (false, true, true, false) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文
第十六条　在本省通过审定的主要林木品种有下列情形之一的，经省林木品种审定委员会审核后，应当撤销审定，由省人民政府林业主管部门公告：
（一）在使用过程中出现不可克服的严重缺陷的；
（二）种性严重退化或者失去生产利用价值的；
（三）以欺骗、伪造试验数据等不正当方式通过审定的；
（四）其他不宜继续推广、销售情形的。
任一情形 · 「在本省通过审定的主要林木品种有下列情形之一的，经省林木品种审定委员会审核后，应当撤销审定，由省人民政府林业主管部门公告：」
-/
def check_b74b4ce88ee8_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b74b4ce88ee8_16 (x1 x2 x3 x4 : Bool) :
    check_b74b4ce88ee8_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b74b4ce88ee8_16, and_assoc]
example : (check_b74b4ce88ee8_16 false false false false, check_b74b4ce88ee8_16 false false false true, check_b74b4ce88ee8_16 true false false false) =
    (false, true, true) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文
第四十五条　违反本条例第十条第二款规定，擅自移动或者破坏林木种质资源库、种质资源保护区、种质资源保护地保护设施、保护标志的，由县级以上人民政府林业主管部门责令停止违法行为，并可根据不同情节，处五百元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_b74b4ce88ee8_45 := inBand 50000 500000
theorem rule_b74b4ce88ee8_45 (fen : Nat) :
    check_b74b4ce88ee8_45 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_b74b4ce88ee8_45 49999, check_b74b4ce88ee8_45 50000, check_b74b4ce88ee8_45 500000, check_b74b4ce88ee8_45 500001) =
    (false, true, true, false) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文
第四十六条　违反本条例第二十二条第一款规定，受委托生产、代销林木种子的单位或者个人，超出委托协议范围生产、代销林木种子的，由县级以上人民政府林业主管部门责令改正，没收违法所得和林木种子；违法生产经营的货值金额不足一万元的，并处三千元以上三万元以下罚款；货值金额一万元以上的，并处货值金额三倍以上五倍以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_b74b4ce88ee8_46 := inBand 300000 3000000
theorem rule_b74b4ce88ee8_46 (fen : Nat) :
    check_b74b4ce88ee8_46 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_b74b4ce88ee8_46 299999, check_b74b4ce88ee8_46 300000, check_b74b4ce88ee8_46 3000000, check_b74b4ce88ee8_46 3000001) =
    (false, true, true, false) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文
第四十八条　违反本条例第二十六条规定，通过信息网络销售林木种子，电子商务经营者未建立和保存林木种子生产经营档案的，由县级以上人民政府市场监督管理部门责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b74b4ce88ee8_48 := inBand 200000 2000000
theorem rule_b74b4ce88ee8_48 (fen : Nat) :
    check_b74b4ce88ee8_48 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b74b4ce88ee8_48 199999, check_b74b4ce88ee8_48 200000, check_b74b4ce88ee8_48 2000000, check_b74b4ce88ee8_48 2000001) =
    (false, true, true, false) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文
第四十九条　违反本条例第二十七条第一款、第二款规定，通过信息网络销售林木种子，电子商务经营者未在其网页公示营业执照、林木种子生产经营许可证、检疫证明、种子标签的，由县级以上人民政府市场监督管理部门责令限期改正，对电子商务经营者可以处一万元以下罚款。
电子商务平台经营者对违反前款规定的平台内经营者未依照本条例第二十七条第三款的规定采取必要措施的，由县级以上人民政府市场监督管理部门责令限期改正，可以处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b74b4ce88ee8_49 := inBand 2000000 10000000
theorem rule_b74b4ce88ee8_49 (fen : Nat) :
    check_b74b4ce88ee8_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b74b4ce88ee8_49 1999999, check_b74b4ce88ee8_49 2000000, check_b74b4ce88ee8_49 10000000, check_b74b4ce88ee8_49 10000001) =
    (false, true, true, false) := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文
第五十四条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_b74b4ce88ee8_54 := reached 20190901
theorem rule_b74b4ce88ee8_54 (d : Nat) (h : check_b74b4ce88ee8_54 d) (later : Nat) (le : d ≤ later) :
    check_b74b4ce88ee8_54 later := reached_later h le
example : ¬ check_b74b4ce88ee8_54 20190831 ∧ check_b74b4ce88ee8_54 20190901 := by
  unfold check_b74b4ce88ee8_54 reached
  decide

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文
第二十六条　本规定自2024年11月1日起施行。
施行日 · 「本规定自2024年11月1日起施行。」
-/
def check_6da3d22aaf0e_26 := reached 20241101
theorem rule_6da3d22aaf0e_26 (d : Nat) (h : check_6da3d22aaf0e_26 d) (later : Nat) (le : d ≤ later) :
    check_6da3d22aaf0e_26 later := reached_later h le
example : ¬ check_6da3d22aaf0e_26 20241031 ∧ check_6da3d22aaf0e_26 20241101 := by
  unfold check_6da3d22aaf0e_26 reached
  decide

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文
第六条　任何单位和个人都应当遵守本规定，服从城乡规划管理。
任何单位和个人有权就涉及其利害关系的建设活动是否符合规划要求向城乡规划主管部门查询，并就发现的城镇违法建筑向负有查处职责的机关举报。
负有查处职责的机关应当对举报及时调查处理，在受理举报后30个工作日内将处理情况反馈举报人，并在处理结束后7个工作日内将处理结果书面告知举报人。负有查处职责的机关应当为举报人保密。
市、县（区）、自治县人民政府应当建立和完善城镇违法建筑举报制度，向社会公布电子邮箱和统一的举报电话。举报经查证属实的，对举报人给予表彰、奖励。
工作日数余量 · 「30个工作日内」
-/
def check_6d3e15d1f6f2_6 := remaining .workday 30
theorem rule_6d3e15d1f6f2_6 (used : Nat) :
    (∃ r : Int, check_6d3e15d1f6f2_6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_6d3e15d1f6f2_6 .workday 29, check_6d3e15d1f6f2_6 .workday 30, check_6d3e15d1f6f2_6 .workday 31, check_6d3e15d1f6f2_6 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文
第十条　城镇违法建筑当事人逾期不拆除的，负有查处职责的机关应当在5个工作日内，将逾期未拆除的情况报告城镇违法建筑所在地市、县（区）、自治县人民政府。市、县（区）、自治县人民政府应当在10个工作日内责成有关行政执法机关实施强制拆除。
对城镇违法建筑实施强制拆除前，市、县（区）、自治县人民政府及其有关行政执法机关应当制订工作方案、应急预案，并确定公安机关、乡镇人民政府、街道办事处、居（村）民委员会等单位的职责。
工作日数余量 · 「5个工作日内」
-/
def check_6d3e15d1f6f2_10 := remaining .workday 5
theorem rule_6d3e15d1f6f2_10 (used : Nat) :
    (∃ r : Int, check_6d3e15d1f6f2_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_6d3e15d1f6f2_10 .workday 4, check_6d3e15d1f6f2_10 .workday 5, check_6d3e15d1f6f2_10 .workday 6, check_6d3e15d1f6f2_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省查处违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e6604794
原文
第二十条　供水、供电企业违反本规定对违法建筑提供服务的，由负有查处职责的机关责令停止服务行为，没收违法所得；拒不停止服务行为的，处以5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def check_6d3e15d1f6f2_20 := inBand 5000000 10000000
theorem rule_6d3e15d1f6f2_20 (fen : Nat) :
    check_6d3e15d1f6f2_20 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6d3e15d1f6f2_20 4999999, check_6d3e15d1f6f2_20 5000000, check_6d3e15d1f6f2_20 10000000, check_6d3e15d1f6f2_20 10000001) =
    (false, true, true, false) := by decide

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文
第十八条　校外托管机构违反本规定第六条第一款第一项至第四项的，由消防救援机构依法予以查处。
校外托管机构不符合本规定第六条第一款第五项和第二款规定条件的，由住房城乡建设部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款。
校外托管机构违反本规定第六条第一款第六项、第七项的，由市场监督管理部门责令改正，给予警告；拒不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_07ca87ca45ce_18 := inBand 500000 3000000
theorem rule_07ca87ca45ce_18 (fen : Nat) :
    check_07ca87ca45ce_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_07ca87ca45ce_18 499999, check_07ca87ca45ce_18 500000, check_07ca87ca45ce_18 3000000, check_07ca87ca45ce_18 3000001) =
    (false, true, true, false) := by decide

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文
第二十条　校外托管机构违反本规定第九条第一款，未履行查询义务，或者聘用具有相关违法犯罪记录人员的；违反第十一条第一款第五项，没有及时向公安机关、教育行政部门报告严重侵害行为的，由有关部门依据《中华人民共和国未成年人保护法》相关规定予以查处。
校外托管机构违反本规定第九条第二款，聘用未取得健康证明的工作人员的，由卫生健康部门责令改正，给予警告；拒不改正的，处二千元以上五千元以下罚款；情节严重的，处五千元以上一万元以下罚款。依法取得食品经营许可的校外托管机构安排未取得健康证明或者患有国务院卫生行政部门规定的有碍食品安全疾病的人员从事接触直接入口食品的工作，依据食品安全管理相关法律、法规的规定处理。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_07ca87ca45ce_20 := inBand 200000 500000
theorem rule_07ca87ca45ce_20 (fen : Nat) :
    check_07ca87ca45ce_20 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_07ca87ca45ce_20 199999, check_07ca87ca45ce_20 200000, check_07ca87ca45ce_20 500000, check_07ca87ca45ce_20 500001) =
    (false, true, true, false) := by decide

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文
第二十一条　校外托管机构违反本规定第十条的，由市场监督管理部门责令改正，给予警告；拒不改正的，处二千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_07ca87ca45ce_21 := inBand 200000 500000
theorem rule_07ca87ca45ce_21 (fen : Nat) :
    check_07ca87ca45ce_21 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_07ca87ca45ce_21 199999, check_07ca87ca45ce_21 200000, check_07ca87ca45ce_21 500000, check_07ca87ca45ce_21 500001) =
    (false, true, true, false) := by decide

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文
第二十七条　本规定自2025年3月1日起施行。
施行日 · 「本规定自2025年3月1日起施行。」
-/
def check_07ca87ca45ce_27 := reached 20250301
theorem rule_07ca87ca45ce_27 (d : Nat) (h : check_07ca87ca45ce_27 d) (later : Nat) (le : d ≤ later) :
    check_07ca87ca45ce_27 later := reached_later h le
example : ¬ check_07ca87ca45ce_27 20250228 ∧ check_07ca87ca45ce_27 20250301 := by
  unfold check_07ca87ca45ce_27 reached
  decide

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文
第十一条　有下列情形之一的，有关单位和个人应当及时通知当地的档案主管部门，档案主管部门应当指导和监督有关单位和个人收集和整理档案：
（一）行政区划发生变动的；
（二）县级以上人民政府批准设立、变更和撤销机构的；
（三）列入县级以上重点建设项目（工程）、重大科学技术研究和技术改造项目以及普查项目的；
（四）举办或者承办在县级以上行政区域内具有重大影响活动的；
（五）国有企业产权发生变动的；
（六）本行政区域内发生其他重大事件的；
（七）发现重要、珍贵档案和资料的。
任一情形 · 「有下列情形之一的，有关单位和个人应当及时通知当地的档案主管部门，档案主管部门应当指导和监督有关单位和个人收集和整理档案：」
-/
def check_68bc4ca3ed03_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_68bc4ca3ed03_11 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_68bc4ca3ed03_11 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_68bc4ca3ed03_11, and_assoc]
example : (check_68bc4ca3ed03_11 false false false false false false false, check_68bc4ca3ed03_11 false false false false false false true, check_68bc4ca3ed03_11 true false false false false false false) =
    (false, true, true) := by decide

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文
第五十六条　违反本条例规定，森林、林木、林地的经营单位或者个人未履行森林防火责任的，由县级以上人民政府林业主管部门责令改正，对个人处500元以上5000元以下罚款，对单位处1万元以上5万元以下罚款；造成森林火灾，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，除依照上述规定追究法律责任外，可以责令责任人补种树木，并应当依法承担民事赔偿责任。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_e9152350f818_56 := inBand 50000 500000
theorem rule_e9152350f818_56 (fen : Nat) :
    check_e9152350f818_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e9152350f818_56 49999, check_e9152350f818_56 50000, check_e9152350f818_56 500000, check_e9152350f818_56 500001) =
    (false, true, true, false) := by decide

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文
第五十七条　违反本条例规定，有下列行为之一的，由县级以上人民政府林业主管部门责令停止违法行为，给予警告，对个人并处200元以上3000元以下罚款，对单位并处1万元以上5万元以下罚款；造成森林火灾，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，除依照上述规定追究法律责任外，可以责令责任人补种树木，并应当依法承担民事赔偿责任：
（一）森林防火期内未经批准擅自在森林防火区内野外用火的；
（二）森林防火期内经批准在森林防火区内野外用火，但未按批准要求用火的；
（三）野外用火禁止命令发布期间在森林防火区内野外用火的。
罚款区间 · 「200元以上3000元以下罚款」
-/
def check_e9152350f818_57 := inBand 20000 300000
theorem rule_e9152350f818_57 (fen : Nat) :
    check_e9152350f818_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 280000 :=
  offset_iff 20000 300000 fen (by decide)
example : (check_e9152350f818_57 19999, check_e9152350f818_57 20000, check_e9152350f818_57 300000, check_e9152350f818_57 300001) =
    (false, true, true, false) := by decide

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文
第五十八条　违反本条例规定，有下列行为之一，未引起森林火灾的，由县级以上人民政府林业主管部门责令停止违法行为，给予警告，对个人并处500元以上5000元以下罚款，对单位并处1万元以上5万元以下罚款；造成森林火灾，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，对个人处5000元以上1万元以下罚款，对单位处5万元以上10万元以下罚款，可以责令责任人补种树木，并应当依法承担民事赔偿责任：
（一）森林高火险期内销售或者燃放孔明灯的；
（二）森林高火险期内在森林高火险区野外用火的；
（三）未在森林火灾危险地段开设防火隔离带的；
（四）架设电力、通信管线和铺设油气管道穿越林区未采取防火措施的。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_e9152350f818_58 := inBand 50000 500000
theorem rule_e9152350f818_58 (fen : Nat) :
    check_e9152350f818_58 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_e9152350f818_58 49999, check_e9152350f818_58 50000, check_e9152350f818_58 500000, check_e9152350f818_58 500001) =
    (false, true, true, false) := by decide

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文
第五十一条　违反本条例规定，广播、电视、报纸等媒体和基础电信运营企业未按照要求播发或者刊登灾害性天气警报和气象灾害预警信息的，由县级以上气象主管机构责令改正，给予警告，可以处一万元以上五万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8dff7c4621df_51 := inBand 1000000 5000000
theorem rule_8dff7c4621df_51 (fen : Nat) :
    check_8dff7c4621df_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8dff7c4621df_51 999999, check_8dff7c4621df_51 1000000, check_8dff7c4621df_51 5000000, check_8dff7c4621df_51 5000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第十六条　禁止下列污染水体的行为：
（一）向水体排放油类、酸液、碱液或者剧毒废液；
（二） 在水体清洗装贮过油类或者有毒污染物的车辆和容器；
（三）向水体排放、倾倒放射性固体废物或者含有高放射性和中放射性物质的废水；
（四） 向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（五）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
（六）在江河、湖泊、渠道、水库最高水位线以下的滩地和岸坡堆放、存贮固体废弃物和其他污染物；
（七）向水体排放船舶的残油、废油；
（八）向水体倾倒船舶垃圾；
（九）采取冲滩方式进行船舶拆解作业；
（十）有关法律法规规定的其他污染水体的行为。
禁止行为 · 「禁止下列污染水体的行为：」
-/
def check_92329498e39f_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_92329498e39f_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_92329498e39f_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_92329498e39f_16, and_assoc]
example : (check_92329498e39f_16 false false false false false false false false false false, check_92329498e39f_16 false false false false false false false false false true, check_92329498e39f_16 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第五十五条　以拖延、围堵、滞留执法人员等方式拒绝、阻挠环境保护主管部门或者其他依照本条例规定行使监督管理权的部门的监督检查，或者在接受监督检查时弄虚作假的，由县级以上人民政府环境保护主管部门或者其他依照本条例规定行使监督管理权的部门责令改正，处二万元以上二十万元以下的罚款。构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_92329498e39f_55 := inBand 2000000 20000000
theorem rule_92329498e39f_55 (fen : Nat) :
    check_92329498e39f_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_92329498e39f_55 1999999, check_92329498e39f_55 2000000, check_92329498e39f_55 20000000, check_92329498e39f_55 20000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第五十六条　有下列行为之一的，由县级以上人民政府环境保护主管部门责令停止违法行为，限期采取治理措施，消除污染，处以罚款；逾期不采取治理措施的，环境保护主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
（一）向水体排放油类、酸液、碱液的；
（二）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下的；
（三）在水体清洗装贮过油类、有毒污染物的车辆或者容器的；
（四）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在江河、湖泊、渠道、水库最高水位线以下的滩地、岸坡堆放、存贮固体废弃物或者其他污染物的；
（五）向水体排放、倾倒放射性固体废物或者含有高放射性、中放射性物质的废水的；
（六）违反国家有关规定或者标准，向水体排放含低放射性物质的废水、热废水或者含病原体的污水的。
有前款第三项、第四项、第六项行为之一的，处二万元以上二十万元以下的罚款。有前款第一项、第二项、第五项行为之一的，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_92329498e39f_56 := inBand 2000000 20000000
theorem rule_92329498e39f_56 (fen : Nat) :
    check_92329498e39f_56 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_92329498e39f_56 1999999, check_92329498e39f_56 2000000, check_92329498e39f_56 20000000, check_92329498e39f_56 20000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第五十七条　违反本条例规定，有下列行为之一的，由县级以上人民政府环境保护主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的；
（二）利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物的；
(三)未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水的。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_92329498e39f_57 := inBand 10000000 100000000
theorem rule_92329498e39f_57 (fen : Nat) :
    check_92329498e39f_57 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_92329498e39f_57 9999999, check_92329498e39f_57 10000000, check_92329498e39f_57 100000000, check_92329498e39f_57 100000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第五十八条　城镇污水集中处理设施的运营单位或者污泥处理处置单位，处理处置后的污泥不符合国家标准，或者对污泥去向等未进行记录的，由城镇排水主管部门责令限期采取治理措施，给予警告；造成严重后果的，处十万元以上二十万元以下的罚款；逾期不采取治理措施的，城镇排水主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_92329498e39f_58 := inBand 10000000 20000000
theorem rule_92329498e39f_58 (fen : Nat) :
    check_92329498e39f_58 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_92329498e39f_58 9999999, check_92329498e39f_58 10000000, check_92329498e39f_58 20000000, check_92329498e39f_58 20000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第六十条　违反本条例规定，畜禽养殖场、养殖小区未配套建设粪便、污水的贮存、综合利用或者无害化处理设施或者建设的污染防治配套设施未正常运转的，由县级以上人民政府环境保护主管部门责令停止生产或者使用，可以处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_92329498e39f_60 := inBand 1000000 10000000
theorem rule_92329498e39f_60 (fen : Nat) :
    check_92329498e39f_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_92329498e39f_60 999999, check_92329498e39f_60 1000000, check_92329498e39f_60 10000000, check_92329498e39f_60 10000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第六十一条　违反本条例规定，有下列行为之一的，由海事管理机构、渔业主管部门按照职责分工责令停止违法行为，处一万元以上十万元以下的罚款；造成水污染的,责令限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款；逾期不采取治理措施的，海事管理机构、渔业主管部门按照职责分工可以指定有治理能力的单位代为治理，所需费用由船舶承担：
（一）向水体倾倒船舶垃圾或者排放船舶的残油、废油的；
（二）未经作业地海事管理机构批准，船舶进行散装液体污染危害性货物的过驳作业的；
（三）船舶及有关作业单位从事有污染风险的作业活动，未按照规定采取污染防治措施的；
（四）以冲滩方式进行船舶拆解的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_92329498e39f_61 := inBand 1000000 10000000
theorem rule_92329498e39f_61 (fen : Nat) :
    check_92329498e39f_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_92329498e39f_61 999999, check_92329498e39f_61 1000000, check_92329498e39f_61 10000000, check_92329498e39f_61 10000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第六十二条　在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整治。
除前款规定外，违反法律、行政法规和国务院环境保护主管部门的规定设置排污口的，由县级以上人民政府环境保护主管部门责令限期拆除，处二万元以上十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下的罚款；情节严重的，可以责令停产整治。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_92329498e39f_62 := inBand 50000000 100000000
theorem rule_92329498e39f_62 (fen : Nat) :
    check_92329498e39f_62 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_92329498e39f_62 49999999, check_92329498e39f_62 50000000, check_92329498e39f_62 100000000, check_92329498e39f_62 100000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第六十三条　有下列行为之一的，由县级以上地方人民政府环境保护主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由县级以上地方人民政府环境保护主管部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由县级以上地方人民政府环境保护主管部门责令停止违法行为，可以处五百元以下的罚款。
损毁、涂改或者擅自移动饮用水水源保护区及准保护区地理界标、宣传牌、警示标志的，由县级以上人民政府环境保护主管部门责令改正，处一千元以上五千元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_92329498e39f_63 := inBand 10000000 50000000
theorem rule_92329498e39f_63 (fen : Nat) :
    check_92329498e39f_63 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_92329498e39f_63 9999999, check_92329498e39f_63 10000000, check_92329498e39f_63 50000000, check_92329498e39f_63 50000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第六十四条　饮用水供水单位供水水质不符合国家规定标准的，由所在地市、县级人民政府供水主管部门责令改正，处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_92329498e39f_64 := inBand 2000000 20000000
theorem rule_92329498e39f_64 (fen : Nat) :
    check_92329498e39f_64 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_92329498e39f_64 1999999, check_92329498e39f_64 2000000, check_92329498e39f_64 20000000, check_92329498e39f_64 20000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第六十五条　违反本条例规定，有下列行为之一的，由县级以上人民政府环境保护主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产整治：
（一）未按照规定对所排放的水污染物自行监测，或者未保存原始监测记录的；
（二）未按照规定安装水污染物排放自动监测设备，未按照规定与环境保护主管部门的监控设备联网，或者未保证监测设备正常运行的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_92329498e39f_65 := inBand 2000000 20000000
theorem rule_92329498e39f_65 (fen : Nat) :
    check_92329498e39f_65 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_92329498e39f_65 1999999, check_92329498e39f_65 2000000, check_92329498e39f_65 20000000, check_92329498e39f_65 20000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第六十六条　企业事业单位有下列行为之一的，由县级以上人民政府环境保护主管部门责令改正；情节严重的，处二万元以上十万元以下的罚款：
（一）不按照规定制定水污染事故的应急方案的；
（二）水污染事故发生后，未及时启动水污染事故的应急方案，采取有关应急措施的。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_92329498e39f_66 := inBand 2000000 10000000
theorem rule_92329498e39f_66 (fen : Nat) :
    check_92329498e39f_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_92329498e39f_66 1999999, check_92329498e39f_66 2000000, check_92329498e39f_66 10000000, check_92329498e39f_66 10000001) =
    (false, true, true, false) := by decide

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文
第七十条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_92329498e39f_70 := reached 20180101
theorem rule_92329498e39f_70 (d : Nat) (h : check_92329498e39f_70 d) (later : Nat) (le : d ≤ later) :
    check_92329498e39f_70 later := reached_later h le
example : ¬ check_92329498e39f_70 20171231 ∧ check_92329498e39f_70 20180101 := by
  unfold check_92329498e39f_70 reached
  decide

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文
第十九条　禁止下列破坏永久基本农田的行为：
（一）建坟、建窑、建房；
（二）挖砂、采石、采矿、取土；
（三）排放造成污染的废水、废气及堆放固体废弃物；
（四）人为造成海水浸渍使永久基本农田盐碱化；
（五）侵占或者损坏永久基本农田基础设施；
（六）其他破坏永久基本农田的行为。
禁止行为 · 「禁止下列破坏永久基本农田的行为：」
-/
def check_64607af8c7d6_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_64607af8c7d6_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_64607af8c7d6_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_64607af8c7d6_19, and_assoc]
example : (check_64607af8c7d6_19 false false false false false false, check_64607af8c7d6_19 false false false false false true, check_64607af8c7d6_19 true false false false false false) =
    (false, true, true) := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第十一条　县级以上人民政府水行政主管部门设置河道采砂权的，应当征求自然资源、交通运输、航道、生态环境、海洋、农业农村、海事和铁路等部门的意见，上述部门应当在收到征求意见材料之日起十个工作日内予以书面回复。
工作日数余量 · 「十个工作日内」
-/
def check_b021d08ccdaf_11 := remaining .workday 10
theorem rule_b021d08ccdaf_11 (used : Nat) :
    (∃ r : Int, check_b021d08ccdaf_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b021d08ccdaf_11 .workday 9, check_b021d08ccdaf_11 .workday 10, check_b021d08ccdaf_11 .workday 11, check_b021d08ccdaf_11 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第二十四条　违反本规定，在通航河道采砂不按规定设立明显标志或者采砂船舶、机具未按指定地点停泊、停放的，由县级以上人民政府水行政主管部门责令停止违法行为，可以处五千元以上三万元以下罚款；情节严重的，可以处三万元以上五万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_b021d08ccdaf_24 := inBand 500000 3000000
theorem rule_b021d08ccdaf_24 (fen : Nat) :
    check_b021d08ccdaf_24 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_b021d08ccdaf_24 499999, check_b021d08ccdaf_24 500000, check_b021d08ccdaf_24 3000000, check_b021d08ccdaf_24 3000001) =
    (false, true, true, false) := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第二十五条　违反本规定，伪造、涂改采砂许可证，买卖、出租、出借或者以其他方式转让河道采砂许可证的，由县级以上人民政府水行政主管部门收缴或者吊销河道采砂许可证，没收违法所得，可以并处一万元以上五万元以下罚款；情节严重的，可以并处五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b021d08ccdaf_25 := inBand 1000000 5000000
theorem rule_b021d08ccdaf_25 (fen : Nat) :
    check_b021d08ccdaf_25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b021d08ccdaf_25 999999, check_b021d08ccdaf_25 1000000, check_b021d08ccdaf_25 5000000, check_b021d08ccdaf_25 5000001) =
    (false, true, true, false) := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第二十六条　违反本规定，不按照采砂许可证规定采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，扣押作业船舶、机具，没收违法开采的砂石和违法所得，可以并处一万元以上十万元以下罚款；情节严重的，吊销河道采砂许可证，可以并处十万元以上二十万元以下罚款；给他人造成损失的，应当依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_b021d08ccdaf_26 := inBand 1000000 10000000
theorem rule_b021d08ccdaf_26 (fen : Nat) :
    check_b021d08ccdaf_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_b021d08ccdaf_26 999999, check_b021d08ccdaf_26 1000000, check_b021d08ccdaf_26 10000000, check_b021d08ccdaf_26 10000001) =
    (false, true, true, false) := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第二十七条　违反本规定，无河道采砂许可证采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，扣押非法采砂作业船舶、机具，没收违法开采的砂石和违法所得，可以并处二万元以上十万元以下罚款；情节严重的，可以没收非法采砂作业船舶、机具，并处十万元以上三十万元以下罚款；给他人造成损失的，应当依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
在铁路、城市轨道交通线路、桥梁、隧道、涵洞处采砂的，还应当由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以拘留。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b021d08ccdaf_27 := inBand 2000000 10000000
theorem rule_b021d08ccdaf_27 (fen : Nat) :
    check_b021d08ccdaf_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b021d08ccdaf_27 1999999, check_b021d08ccdaf_27 2000000, check_b021d08ccdaf_27 10000000, check_b021d08ccdaf_27 10000001) =
    (false, true, true, false) := by decide

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文
第二十八条　违反本规定，运输、过驳、堆存没有河道砂石采运管理单的河道砂石的，由县级以上人民政府水行政主管部门扣押运输、过驳工具，没收违法运输、过驳、堆存的河砂，可以并处一万元以上三万元以下罚款；情节严重的，可以并处三万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_b021d08ccdaf_28 := inBand 1000000 3000000
theorem rule_b021d08ccdaf_28 (fen : Nat) :
    check_b021d08ccdaf_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_b021d08ccdaf_28 999999, check_b021d08ccdaf_28 1000000, check_b021d08ccdaf_28 3000000, check_b021d08ccdaf_28 3000001) =
    (false, true, true, false) := by decide

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文
第二十三条　本规定自2018年11月1日起施行。
施行日 · 「本规定自2018年11月1日起施行。」
-/
def check_74a952cfd2f9_23 := reached 20181101
theorem rule_74a952cfd2f9_23 (d : Nat) (h : check_74a952cfd2f9_23 d) (later : Nat) (le : d ≤ later) :
    check_74a952cfd2f9_23 later := reached_later h le
example : ¬ check_74a952cfd2f9_23 20181031 ∧ check_74a952cfd2f9_23 20181101 := by
  unfold check_74a952cfd2f9_23 reached
  decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第十二条　出海船舶进行更新改造或者改变用途、买卖、转让、租借、报废、灭失的，应当在依法办理有关手续后15个工作日内向原发证的公安边防机关申请办理出海边防证件变更或者注销手续。
出海船舶生产作业人员发生变更的，船舶所有人或者负责人应当在船舶出海前，向公安边防机关申请办理变更手续。
工作日数余量 · 「15个工作日内」
-/
def check_6ac0902661c9_12 := remaining .workday 15
theorem rule_6ac0902661c9_12 (used : Nat) :
    (∃ r : Int, check_6ac0902661c9_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_6ac0902661c9_12 .workday 14, check_6ac0902661c9_12 .workday 15, check_6ac0902661c9_12 .workday 16, check_6ac0902661c9_12 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第十八条　船舶修造企业或者个人建造、改造、拆解出海船舶，应当在依法办理有关手续后五日内报所在地公安边防机关备案。
日数余量 · 「五日内」
-/
def check_6ac0902661c9_18 := remaining .day 5
theorem rule_6ac0902661c9_18 (used : Nat) :
    (∃ r : Int, check_6ac0902661c9_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_6ac0902661c9_18 .day 4, check_6ac0902661c9_18 .day 5, check_6ac0902661c9_18 .day 6, check_6ac0902661c9_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第三十条　任何船舶和人员在本省管辖海域和沿海地区不得有下列行为：
（一）贩运武器弹药、贩卖毒品、走私、非法出境入境；
（二）非法携带枪支弹药、管制器具以及爆炸、剧毒、放射性等管制物品；
（三）使用电击、毒害、爆炸以及其他可能危害公共安全的方式作业；
（四）损毁海底电缆、管道和海上航标、浮标等公共设施；
（五）盗窃和故意冲撞、损毁、占用他人船舶、网具或者其他生产生活设施；
（六）非法拦截、追逐、强行靠登他人船舶；
（七）强行收购、兜售、索要、交换渔获物或者其他物品；
（八）非法打捞或者买卖海底文物、沉船沉物；
（九）非法运输、储存、买卖成品油；
（十）其他违反法律、法规的行为。
禁止行为 · 「任何船舶和人员在本省管辖海域和沿海地区不得有下列行为：」
-/
def check_6ac0902661c9_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_6ac0902661c9_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_6ac0902661c9_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_6ac0902661c9_30, and_assoc]
example : (check_6ac0902661c9_30 false false false false false false false false false false, check_6ac0902661c9_30 false false false false false false false false false true, check_6ac0902661c9_30 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第四十条　违反本条例规定，有下列情形之一的,
由公安边防机关对船舶所有人或者负责人及其直接责任人员给予警告，可处以200元以上1000元以下罚款：
（一）出海生产作业人员未申领出海边防证件的；
（二）涂改、伪造、冒用、转借、买卖出海边防证件的；
（三）出海船舶未编刷船名、船号，船名、船号模糊不清以及擅自拆换、遮盖、涂改、伪造船名、船号的；
（四）邮轮、游艇出航未将操作人员和乘员的名单及应急联系方式报备的。
任一情形 · 「违反本条例规定，有下列情形之一的,由公安边防机关对船舶所有人或者负责人及其直接责任人员给予警告，可处以200元以上1000元以下罚款：」
-/
def check_6ac0902661c9_40 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6ac0902661c9_40 (x1 x2 x3 x4 : Bool) :
    check_6ac0902661c9_40 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6ac0902661c9_40, and_assoc]
example : (check_6ac0902661c9_40 false false false false, check_6ac0902661c9_40 false false false true, check_6ac0902661c9_40 true false false false) =
    (false, true, true) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第四十一条　违反本条例规定，有下列情形之一的,由公安边防机关对船舶所有人或者负责人及其直接责任人员处1000元以上5000元以下罚款；情节严重的，处以5000元以上1万元以下罚款：
（一）出海船舶未按照规定申领出海边防证件的；
（二）出海船舶进行更新改造或者改变用途、买卖、转让、租借、报废、灭失，未申请办理变更或者注销手续的。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_6ac0902661c9_41 := inBand 100000 500000
theorem rule_6ac0902661c9_41 (fen : Nat) :
    check_6ac0902661c9_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6ac0902661c9_41 99999, check_6ac0902661c9_41 100000, check_6ac0902661c9_41 500000, check_6ac0902661c9_41 500001) =
    (false, true, true, false) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第四十二条　违反本条例规定，有下列情形之一的,由公安边防机关对船舶所有人或者负责人及其直接责任人员处以500元以上5000元以下罚款；构成犯罪的，依法追究刑事责任：
（一）雇用无出海边防证件人员或者载运未持有有效身份证件人员出海的；
（二）非法私藏、留用或者擅自处理海上漂流的违禁物品的。
罚款区间 · 「500元以上5000元以下罚款」
-/
def check_6ac0902661c9_42 := inBand 50000 500000
theorem rule_6ac0902661c9_42 (fen : Nat) :
    check_6ac0902661c9_42 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_6ac0902661c9_42 49999, check_6ac0902661c9_42 50000, check_6ac0902661c9_42 500000, check_6ac0902661c9_42 500001) =
    (false, true, true, false) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第四十三条　船舶修造企业或者个人建造、改造、拆解船舶，未按照规定报公安边防机关备案的，由公安边防机关处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_6ac0902661c9_43 := inBand 100000 500000
theorem rule_6ac0902661c9_43 (fen : Nat) :
    check_6ac0902661c9_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6ac0902661c9_43 99999, check_6ac0902661c9_43 100000, check_6ac0902661c9_43 500000, check_6ac0902661c9_43 500001) =
    (false, true, true, false) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第四十四条　违反本条例规定，有下列情形之一的,
由公安边防机关对船舶所有人或者负责人及其直接责任人员处以1000元以上5000元以下罚款；造成严重后果的，处以5000元以上1万元以下罚款，并吊销出海边防证件；构成犯罪的，依法追究刑事责任：
（一）擅自进入海上治安警戒区域等沿海边防治安特别管理区域的；
（二）非法进入或者组织他人非法进入他国海域或者香港、澳门特别行政区海域及台湾地区实际控制海域的；
（三）擅自搭靠外国籍（含无国籍）或者香港、澳门特别行政区以及台湾地区船舶的；
（四）因紧急避险及其他不可抗力的原因进入禁止或者限制进入的海域、岛屿及沿海边防治安特别管理区域或者搭靠外国籍（含无国籍）、香港及澳门特别行政区、台湾地区船舶,
未向公安边防机关报告的；
（五）将外国籍（含无国籍）、香港及澳门特别行政区、台湾地区的船舶引航到非指定或者未对上述船舶开放的港口、锚地停靠的。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def check_6ac0902661c9_44 := inBand 100000 500000
theorem rule_6ac0902661c9_44 (fen : Nat) :
    check_6ac0902661c9_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6ac0902661c9_44 99999, check_6ac0902661c9_44 100000, check_6ac0902661c9_44 500000, check_6ac0902661c9_44 500001) =
    (false, true, true, false) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文
第四十五条　在本省管辖海域航行、作业、停泊或者从事其他活动的无船名船号、无船舶证书、无船籍港的船舶,
由公安边防机关或者法律法规规定的其他有关部门责令船主限期办理有关证件，并处以5000元以上2万元以下罚款；逾期仍未办理或者拒不办理的，没收船舶，并可处以船价二倍以下的罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_6ac0902661c9_45 := inBand 500000 2000000
theorem rule_6ac0902661c9_45 (fen : Nat) :
    check_6ac0902661c9_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_6ac0902661c9_45 499999, check_6ac0902661c9_45 500000, check_6ac0902661c9_45 2000000, check_6ac0902661c9_45 2000001) =
    (false, true, true, false) := by decide

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文
第二十条　在沿海防护林带内禁止下列行为：
（一）毁林开垦、采矿、采石、采砂、采土、建坟、修建建（构）筑物；
（二）砍柴、放牧；
（三）设置固体废弃物倾倒、堆放场所；
（四）在未成林地和幼林地进行非抚育性质的修枝；
（五）其他破坏沿海防护林的行为。
禁止行为 · 「在沿海防护林带内禁止下列行为：」
-/
def check_8e65e8c1b75f_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_8e65e8c1b75f_20 (x1 x2 x3 x4 x5 : Bool) :
    check_8e65e8c1b75f_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_8e65e8c1b75f_20, and_assoc]
example : (check_8e65e8c1b75f_20 false false false false false, check_8e65e8c1b75f_20 false false false false true, check_8e65e8c1b75f_20 true false false false false) =
    (false, true, true) := by decide

/- 《海南省法律援助规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501819391cd4108f1
原文
第十三条　法律援助机构应当自收到法律援助申请之日起五日内进行审查，作出是否给予法律援助的决定。决定给予法律援助的，应当自作出决定之日起三日内指派或者安排法律援助人员为受援人提供法律援助；决定不给予法律援助的，应当书面告知申请人，并说明理由。
对不受经济困难条件限制或者免予核查经济困难状况的法律援助申请，法律援助机构应当自收到申请之日起二日内作出是否给予法律援助的决定。
申请人提交的申请材料不齐全的，法律援助机构应当一次性告知申请人需要补充的材料或者要求申请人作出说明，申请人补充材料、作出说明的时间不计入审查期限。申请人未按要求补充材料或者作出说明的，视为撤回申请。
日数余量 · 「自收到法律援助申请之日起五日内」
-/
def check_0b01b1ab2899_13 := remaining .day 5
theorem rule_0b01b1ab2899_13 (used : Nat) :
    (∃ r : Int, check_0b01b1ab2899_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_0b01b1ab2899_13 .day 4, check_0b01b1ab2899_13 .day 5, check_0b01b1ab2899_13 .day 6, check_0b01b1ab2899_13 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文
第二十二条　有下列情形之一的，可以终止搜救行动：
（一）海上搜救行动已获得成功；
（二）海上险情已解除；
（三）所有可能存在遇险人员的区域均已经过必要的搜寻；
（四）遇险人员在当时的水温、风、浪等条件下得以生存的可能性已不存在。
任一情形 · 「有下列情形之一的，可以终止搜救行动：」
-/
def check_40a5c8f5e54a_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_40a5c8f5e54a_22 (x1 x2 x3 x4 : Bool) :
    check_40a5c8f5e54a_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_40a5c8f5e54a_22, and_assoc]
example : (check_40a5c8f5e54a_22 false false false false, check_40a5c8f5e54a_22 false false false true, check_40a5c8f5e54a_22 true false false false) =
    (false, true, true) := by decide

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文
第九条　出海船舶和人员不得有下列行为：
（一）雇用或者载运未持有有效身份证件人员出海；
（二）运输、储存、买卖无合法手续成品油；
（三）擅自将外国籍（含无国籍）或者香港及澳门特别行政区、台湾地区的船舶引领到非指定或者未对上述船舶开放的港口、锚地停靠；
（四）非法接载、运输游客出海；
（五）非法扣留他人船舶及船上物品；
（六）伪造、变造船舶证书、船员证书，买卖或者使用伪造、变造的船舶证书、船员证书，或者涂改船舶发动机号码以及遮盖、涂改、伪造船名船号，使用其他船舶号牌或者登记资料等妨害船舶治安管理的行为；
（七）非法买卖、运输、携带毒品、枪支、弹药、淫秽物品及其他违禁物品；
（八）非法买卖、运输、携带国家禁止或者未经许可的限制进出境的货物、物品，或者没有合法证明的减免税进口货物；
（九）利用船舶进行偷越国（边）境等违法犯罪活动；
（十）法律、法规规定不得实施的其他行为。
禁止行为 · 「出海船舶和人员不得有下列行为：」
-/
def check_86af813c2d78_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_86af813c2d78_9 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_86af813c2d78_9 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_86af813c2d78_9, and_assoc]
example : (check_86af813c2d78_9 false false false false false false false false false false, check_86af813c2d78_9 false false false false false false false false false true, check_86af813c2d78_9 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文
第十条　驾驶船舶或者驾驶沙滩车等陆地移动式装置，不得有下列行为：
（一）非法追逐竞驶；
（二）醉酒驾驶；
（三）驾驶非法改装、加装动力设备的船舶或者陆地移动式装置；
（四）冲闯或者故意穿行人员休闲游玩区、游泳区等安全限制区域；
（五）实施妨害海岸公共安全的其他危险行为。
禁止行为 · 「驾驶船舶或者驾驶沙滩车等陆地移动式装置，不得有下列行为：」
-/
def check_86af813c2d78_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_86af813c2d78_10 (x1 x2 x3 x4 x5 : Bool) :
    check_86af813c2d78_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_86af813c2d78_10, and_assoc]
example : (check_86af813c2d78_10 false false false false false, check_86af813c2d78_10 false false false false true, check_86af813c2d78_10 true false false false false) =
    (false, true, true) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文
第三十二条　违反本规定第十四条和第二十八条第二款规定，未制定应急预案的，由环境保护行政主管部门或者海事行政主管部门按照职责分工责令限期改正；逾期不改正的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_cf28889c0d39_32 := inBand 1000000 3000000
theorem rule_cf28889c0d39_32 (fen : Nat) :
    check_cf28889c0d39_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_cf28889c0d39_32 999999, check_cf28889c0d39_32 1000000, check_cf28889c0d39_32 3000000, check_cf28889c0d39_32 3000001) =
    (false, true, true, false) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文
第三十五条　违反本规定第二十二条规定，工程建设项目未采取海洋环境保护或者海洋生态修复措施的，由海洋行政主管部门和环境保护行政主管部门按照各自职责，依法责令停止违法作业、采取补救措施，并处以五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_cf28889c0d39_35 := inBand 5000000 20000000
theorem rule_cf28889c0d39_35 (fen : Nat) :
    check_cf28889c0d39_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_cf28889c0d39_35 4999999, check_cf28889c0d39_35 5000000, check_cf28889c0d39_35 20000000, check_cf28889c0d39_35 20000001) =
    (false, true, true, false) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文
第三十六条　有下列情形之一的，由海洋行政主管部门责令停止违法行为，处1万元以上5万元以下的罚款；拒不停止的，扣押作业工具，并处5万元以上20万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）采挖海砂、砾石和其他近岸矿产资源未采取严格生态保护措施，造成海洋生态环境破坏的；
（二）使用有毒有害物质围海、填海的；
（三）未采取先围后填方式进行围海、填海的。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def check_cf28889c0d39_36 := inBand 1000000 5000000
theorem rule_cf28889c0d39_36 (fen : Nat) :
    check_cf28889c0d39_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_cf28889c0d39_36 999999, check_cf28889c0d39_36 1000000, check_cf28889c0d39_36 5000000, check_cf28889c0d39_36 5000001) =
    (false, true, true, false) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文
第三十七条　有下列情形之一的，由县级以上人民政府海洋行政主管部门依法责令停止违法行为，并处500元以上5000元以下的罚款：
（一）依法使用海域或者海岸从事生产、经营活动的单位和个人，排放固体废弃物和废水进入海域的；
（二）在近岸海域从事海上餐饮服务和其他生产、运输、经营活动的单位和船舶，拒不将其产生的固体废弃物和废水运至陆地集中处理的。
任一情形 · 「有下列情形之一的，由县级以上人民政府海洋行政主管部门依法责令停止违法行为，并处500元以上5000元以下的罚款：」
-/
def check_cf28889c0d39_37 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_cf28889c0d39_37 (x1 x2 : Bool) :
    check_cf28889c0d39_37 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_cf28889c0d39_37]
example : (check_cf28889c0d39_37 false false, check_cf28889c0d39_37 false true, check_cf28889c0d39_37 true false) =
    (false, true, true) := by decide

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文
第二十二条　行政检查主体应当将检查结果及时告知企业。
检查结果能够当场确定的，应当立即告知；需经检验检测等程序才能确定的，应当在结果确定之日起五个工作日内告知。
工作日数余量 · 「五个工作日内」
-/
def check_ea681ae97780_22 := remaining .workday 5
theorem rule_ea681ae97780_22 (used : Nat) :
    (∃ r : Int, check_ea681ae97780_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ea681ae97780_22 .workday 4, check_ea681ae97780_22 .workday 5, check_ea681ae97780_22 .workday 6, check_ea681ae97780_22 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文
第二十七条　企业阻挠、妨碍、逃避行政检查的，由具有行政处罚权的部门根据违法性质、情节、危害程度以及主观过错等因素，按照法律、法规、规章的有关规定处理。
有下列情形之一的，应当认定为阻挠、妨碍、逃避行政检查：
（一）拒绝、限制行政检查人员进入被检查场所、区域，限制检查时间，或者检查结束后限制离场的；
（二）无正当理由不提供、延迟提供与检查相关的文件、记录、票据、凭证、电子数据等材料，或者提供虚假材料的；
（三）无正当理由拒绝或者限制拍摄、复印、抽样等取证工作的；
（四）谎称工作人员不在岗拒绝接受检查、冒名顶替应付检查或者以故意停止生产经营活动等方式欺骗、误导、逃避检查的；
（五）法律、法规、规章规定的其他情形。
任一情形 · 「有下列情形之一的，应当认定为阻挠、妨碍、逃避行政检查：」
-/
def check_ea681ae97780_27 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ea681ae97780_27 (x1 x2 x3 x4 x5 : Bool) :
    check_ea681ae97780_27 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ea681ae97780_27, and_assoc]
example : (check_ea681ae97780_27 false false false false false, check_ea681ae97780_27 false false false false true, check_ea681ae97780_27 true false false false false) =
    (false, true, true) := by decide

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文
第二十九条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_ea681ae97780_29 := reached 20250901
theorem rule_ea681ae97780_29 (d : Nat) (h : check_ea681ae97780_29 d) (later : Nat) (le : d ≤ later) :
    check_ea681ae97780_29 later := reached_later h le
example : ¬ check_ea681ae97780_29 20250831 ∧ check_ea681ae97780_29 20250901 := by
  unfold check_ea681ae97780_29 reached
  decide

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文
第二十三条　违反本条例第十二条规定，建设项目擅自占用省级重要湿地和一般湿地的，由市、县、自治县人民政府有关部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，对占用省级重要湿地的违法行为人，处每平方米五百元以上五千元以下罚款；对占用一般湿地的违法行为人，处每平方米二百元以上一千元以下罚款。对自然湿地造成破坏的，依照《中华人民共和国湿地保护法》的有关规定处罚。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_5ff4e28f3b90_23 := inBand 50000 500000
theorem rule_5ff4e28f3b90_23 (fen : Nat) :
    check_5ff4e28f3b90_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_5ff4e28f3b90_23 49999, check_5ff4e28f3b90_23 50000, check_5ff4e28f3b90_23 500000, check_5ff4e28f3b90_23 500001) =
    (false, true, true, false) := by decide

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文
第二十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_5ff4e28f3b90_26 := reached 20240101
theorem rule_5ff4e28f3b90_26 (d : Nat) (h : check_5ff4e28f3b90_26 d) (later : Nat) (le : d ≤ later) :
    check_5ff4e28f3b90_26 later := reached_later h le
example : ¬ check_5ff4e28f3b90_26 20231231 ∧ check_5ff4e28f3b90_26 20240101 := by
  unfold check_5ff4e28f3b90_26 reached
  decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文
第十条　县级以上人民政府工程建设主管部门应当依法对燃气设施工程实行建设工程质量监督管理制度。
燃气设施工程竣工后，建设单位应当依法组织竣工验收，未经验收或者验收不合格的，不得交付使用，燃气经营者不得供气。建设单位应当自竣工验收合格之日起十五日内，将竣工验收情况报燃气管理部门备案。
日数余量 · 「自竣工验收合格之日起十五日内」
-/
def check_1f668803a248_10 := remaining .day 15
theorem rule_1f668803a248_10 (used : Nat) :
    (∃ r : Int, check_1f668803a248_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1f668803a248_10 .day 14, check_1f668803a248_10 .day 15, check_1f668803a248_10 .day 16, check_1f668803a248_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文
第十九条　燃气经营者向燃气用户供气前应当对燃气用户的用气环境进行安全检查。有下列情形之一的，燃气经营者不得供气：
（一）燃气用户拒绝安全检查的；
（二）经安全检查，用气场所、燃气设施、燃气燃烧器具、气瓶及配件等不符合安全用气条件的。
任一情形 · 「有下列情形之一的，燃气经营者不得供气：」
-/
def check_1f668803a248_19 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1f668803a248_19 (x1 x2 : Bool) :
    check_1f668803a248_19 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1f668803a248_19]
example : (check_1f668803a248_19 false false, check_1f668803a248_19 false true, check_1f668803a248_19 true false) =
    (false, true, true) := by decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文
第二十九条　燃气用户及相关单位和个人不得有下列行为：
（一）擅自操作公用燃气阀门；
（二）将燃气管道作为负重支架或者接地引线；
（三）安装、使用不符合气源要求或者国家明令淘汰的燃气燃烧器具、用气设备、气瓶或者配件；
（四）擅自安装、改装、拆除户内燃气设施和燃气计量装置或者进行危害室内燃气设施安全的装饰、装修等活动；
（五）在不具备安全条件的场所使用、储存燃气；
（六）盗用燃气；
（七）改变燃气用途或者转供燃气；
（八）加热、摔砸、倒卧、曝晒气瓶或者改换气瓶检验标志、漆色；
（九）倾倒燃气残液或者用气瓶相互转充；
（十）在管道燃气设施上牵挂电线、绳索或者晾晒衣物；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「燃气用户及相关单位和个人不得有下列行为：」
-/
def check_1f668803a248_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_1f668803a248_29 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_1f668803a248_29 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_1f668803a248_29, and_assoc]
example : (check_1f668803a248_29 false false false false false false false false false false false, check_1f668803a248_29 false false false false false false false false false false true, check_1f668803a248_29 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文
第三十四条　违反本条例规定，燃气经营者向不符合安全用气条件的燃气用户供气的，由燃气管理部门责令限期改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1f668803a248_34 := inBand 1000000 10000000
theorem rule_1f668803a248_34 (fen : Nat) :
    check_1f668803a248_34 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1f668803a248_34 999999, check_1f668803a248_34 1000000, check_1f668803a248_34 10000000, check_1f668803a248_34 10000001) =
    (false, true, true, false) := by decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文
第三十七条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_1f668803a248_37 := reached 20250101
theorem rule_1f668803a248_37 (d : Nat) (h : check_1f668803a248_37 d) (later : Nat) (le : d ≤ later) :
    check_1f668803a248_37 later := reached_later h le
example : ¬ check_1f668803a248_37 20241231 ∧ check_1f668803a248_37 20250101 := by
  unfold check_1f668803a248_37 reached
  decide

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文
第三十四条　违反本条例，有下列行为之一的，由爱卫会办事机构责令限期改正；逾期不改正的，由市、县、自治县综合行政执法机构对单位处五百元以上二千元以下罚款；对个人处以五十元以上五百元以下罚款：
（一）无正当理由，不参加灭除病媒生物活动等爱国卫生专项治理活动的；
（二）卫生责任区达不到国家和省卫生标准的。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_1e8dbf9f5a46_34 := inBand 50000 200000
theorem rule_1e8dbf9f5a46_34 (fen : Nat) :
    check_1e8dbf9f5a46_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_1e8dbf9f5a46_34 49999, check_1e8dbf9f5a46_34 50000, check_1e8dbf9f5a46_34 200000, check_1e8dbf9f5a46_34 200001) =
    (false, true, true, false) := by decide

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文
第三十五条　违反本条例第十七条第一款规定，饲养未依法免疫动物的，由饲养地市、县、自治县综合行政执法机构责令改正、给予警告；拒不改正的，对单位处二千元以上五千元以下罚款，对个人处一千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_1e8dbf9f5a46_35 := inBand 200000 500000
theorem rule_1e8dbf9f5a46_35 (fen : Nat) :
    check_1e8dbf9f5a46_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_1e8dbf9f5a46_35 199999, check_1e8dbf9f5a46_35 200000, check_1e8dbf9f5a46_35 500000, check_1e8dbf9f5a46_35 500001) =
    (false, true, true, false) := by decide

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文
第三十六条　违反本条例第十八条第一款规定，在禁止吸烟场所吸烟的，由市、县、自治县综合行政执法机构给予批评教育，责令改正，并处五十元罚款；拒不改正的，处二百元以上五百元以下罚款。
违反本条例第十八条第四款规定，向未成年人出售烟草制品或者电子烟的，由市、县、自治县综合行政执法机构给予警告，处五千元以上二万元以下罚款。
中、小学生吸烟的，由其监护人与学校共同进行教育，在校生可以由学校给予纪律处分。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_1e8dbf9f5a46_36 := inBand 20000 50000
theorem rule_1e8dbf9f5a46_36 (fen : Nat) :
    check_1e8dbf9f5a46_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1e8dbf9f5a46_36 19999, check_1e8dbf9f5a46_36 20000, check_1e8dbf9f5a46_36 50000, check_1e8dbf9f5a46_36 50001) =
    (false, true, true, false) := by decide

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文
第四十二条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_1e8dbf9f5a46_42 := reached 20201101
theorem rule_1e8dbf9f5a46_42 (d : Nat) (h : check_1e8dbf9f5a46_42 d) (later : Nat) (le : d ≤ later) :
    check_1e8dbf9f5a46_42 later := reached_later h le
example : ¬ check_1e8dbf9f5a46_42 20201031 ∧ check_1e8dbf9f5a46_42 20201101 := by
  unfold check_1e8dbf9f5a46_42 reached
  decide

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文
第十九条　违反本规定，采挖珊瑚礁或者采挖、捕捞、杀害砗磲的，由海洋主管部门或者渔业主管部门按照职责分工责令停止违法行为，没收珊瑚礁或者砗磲、采捕工具和违法所得，并处珊瑚礁或者砗磲价值二倍以上十倍以下的罚款；没有获得物的，并处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d6b24cae87af_19 := inBand 1000000 5000000
theorem rule_d6b24cae87af_19 (fen : Nat) :
    check_d6b24cae87af_19 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d6b24cae87af_19 999999, check_d6b24cae87af_19 1000000, check_d6b24cae87af_19 5000000, check_d6b24cae87af_19 5000001) =
    (false, true, true, false) := by decide

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文
第二十条　违反本规定，以爆破、钻孔、施用有毒物质等方式破坏珊瑚礁的，由海洋主管部门责令停止违法行为，没收工具，处五千元以上五万元以下的罚款；造成珊瑚礁生态系统严重破坏的，处五万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
违反本规定，使用电击方式破坏珊瑚礁的，按照国家法律、行政法规的规定进行处罚。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_d6b24cae87af_20 := inBand 500000 5000000
theorem rule_d6b24cae87af_20 (fen : Nat) :
    check_d6b24cae87af_20 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_d6b24cae87af_20 499999, check_d6b24cae87af_20 500000, check_d6b24cae87af_20 5000000, check_d6b24cae87af_20 5000001) =
    (false, true, true, false) := by decide

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文
第二十二条　违反本规定，收寄珊瑚礁、砗磲及其制品的，由邮政管理部门责令改正，并处一万元以上三万元以下的罚款；对邮政企业直接负责的主管人员和其他直接责任人员给予处分；逾期不改正的，对快递企业，可以责令停业整顿直至吊销其快递业务经营许可证。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_d6b24cae87af_22 := inBand 1000000 3000000
theorem rule_d6b24cae87af_22 (fen : Nat) :
    check_d6b24cae87af_22 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_d6b24cae87af_22 999999, check_d6b24cae87af_22 1000000, check_d6b24cae87af_22 3000000, check_d6b24cae87af_22 3000001) =
    (false, true, true, false) := by decide

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文
第二十三条　违反本规定，为违法出售、购买、利用珊瑚礁、砗磲及其制品提供交易服务的，由工商行政管理部门责令停止违法行为，限期改正，没收违法所得，并处违法所得二倍以上五倍以下的罚款；没有违法所得的，处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d6b24cae87af_23 := inBand 1000000 5000000
theorem rule_d6b24cae87af_23 (fen : Nat) :
    check_d6b24cae87af_23 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d6b24cae87af_23 999999, check_d6b24cae87af_23 1000000, check_d6b24cae87af_23 5000000, check_d6b24cae87af_23 5000001) =
    (false, true, true, false) := by decide

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文
第十四条　  经批准的生态保护红线，不得擅自调整。有下列情形之一的，按照国家有关规定调整：
（一）因国家重大战略项目建设需要调整的；
（二）因自然保护地、饮用水水源保护区边界调整的；
（三）因省级国土空间规划评估结果调整的；
（四）其他根据国家有关规定需要调整的。
任一情形 · 「有下列情形之一的，按照国家有关规定调整：」
-/
def check_5b94af03ea2b_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5b94af03ea2b_14 (x1 x2 x3 x4 : Bool) :
    check_5b94af03ea2b_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5b94af03ea2b_14, and_assoc]
example : (check_5b94af03ea2b_14 false false false false, check_5b94af03ea2b_14 false false false true, check_5b94af03ea2b_14 true false false false) =
    (false, true, true) := by decide

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文
第二十三条　本规定自2025年11月1日起施行。
施行日 · 「本规定自2025年11月1日起施行。」
-/
def check_764739cdae21_23 := reached 20251101
theorem rule_764739cdae21_23 (d : Nat) (h : check_764739cdae21_23 d) (later : Nat) (le : d ≤ later) :
    check_764739cdae21_23 later := reached_later h le
example : ¬ check_764739cdae21_23 20251031 ∧ check_764739cdae21_23 20251101 := by
  unfold check_764739cdae21_23 reached
  decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第十六条　建设单位应当组织对光纤到户电信设施进行验收，并在验收通过后十五日内将验收文件报省电信管理机构备案。
光纤到户电信设施未按要求验收或者验收不合格的，不得接入公用电信网。
日数余量 · 「十五日内」
-/
def check_9cae984094d0_16 := remaining .day 15
theorem rule_9cae984094d0_16 (used : Nat) :
    (∃ r : Int, check_9cae984094d0_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9cae984094d0_16 .day 14, check_9cae984094d0_16 .day 15, check_9cae984094d0_16 .day 16, check_9cae984094d0_16 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第二十一条　禁止下列危及电信设施安全的行为：
（一）侵占、哄抢、盗窃、损毁电信设施；
（二）擅自改动或者迁移他人电信线路及其他电信设施；
（三）在国家规定的电信设施安全保护范围内建造房屋、挖沙、取土、堆土、钻探、挖沟，设置粪池、牲畜圈、沼气池等；
（四）在埋有地下管道、通信光（电）缆的地面上倾倒含酸、碱、盐等腐蚀性的废液、废渣；
（五）在危及电信设施安全的范围内点火烧荒、爆破、堆放或者停放易燃易爆物品；
（六）接入通信系统取电；
（七）擅自删除、修改电信网的功能或者存储、处理、传输的数据和应用程序；
（八）制作、复制、传播计算机病毒或者以其他方式攻击电信网络；
（九）法律、法规规定的其他危及电信设施安全的行为。
禁止行为 · 「禁止下列危及电信设施安全的行为：」
-/
def check_9cae984094d0_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_9cae984094d0_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_9cae984094d0_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_9cae984094d0_21, and_assoc]
example : (check_9cae984094d0_21 false false false false false false false false false, check_9cae984094d0_21 false false false false false false false false true, check_9cae984094d0_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第二十九条　违反本条例第十五条第四款规定，签订具有排他性条款的协议或者阻碍其他业务经营者提供服务的，由省电信管理机构或者市场监督管理部门依据各自职责责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9cae984094d0_29 := inBand 1000000 5000000
theorem rule_9cae984094d0_29 (fen : Nat) :
    check_9cae984094d0_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9cae984094d0_29 999999, check_9cae984094d0_29 1000000, check_9cae984094d0_29 5000000, check_9cae984094d0_29 5000001) =
    (false, true, true, false) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第三十条　违反本条例第十六条规定，将未按要求验收或者验收不合格的光纤到户电信设施接入公用电信网的，由省电信管理机构责令限期改正，处一万元以上十万元以下罚款；逾期不改正的，处十万元以上三十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9cae984094d0_30 := inBand 1000000 10000000
theorem rule_9cae984094d0_30 (fen : Nat) :
    check_9cae984094d0_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9cae984094d0_30 999999, check_9cae984094d0_30 1000000, check_9cae984094d0_30 10000000, check_9cae984094d0_30 10000001) =
    (false, true, true, false) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第三十一条　违反本条例第十八条规定，破坏建筑物的安全性、影响建筑物的正常使用或者未采取有效的安全保护措施的，由电信管理机构责令改正；逾期不改正的，对相关电信业务经营者处一万元以上五万元以下罚款；必要时，对建筑物上设置的电信设施予以拆除；造成损害的，相关业务经营者对建筑物的所有权人或者使用权人进行赔偿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9cae984094d0_31 := inBand 1000000 5000000
theorem rule_9cae984094d0_31 (fen : Nat) :
    check_9cae984094d0_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9cae984094d0_31 999999, check_9cae984094d0_31 1000000, check_9cae984094d0_31 5000000, check_9cae984094d0_31 5000001) =
    (false, true, true, false) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第三十二条　违反本条例第十九条第一款规定，拒不执行电信设施共建共享规定的，由省电信管理机构责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
公共机构、公共场所、公共设施的产权人、管理人或者使用人违反本条例第十七条第二款、第三款和第十九条第三款的规定，不向电信业务经营者开放，由其上级机关或者主管部门责令改正；拒不改正的，对负有责任的领导人员和直接责任人员按照有关规定给予处理。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9cae984094d0_32 := inBand 1000000 10000000
theorem rule_9cae984094d0_32 (fen : Nat) :
    check_9cae984094d0_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9cae984094d0_32 999999, check_9cae984094d0_32 1000000, check_9cae984094d0_32 10000000, check_9cae984094d0_32 10000001) =
    (false, true, true, false) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文
第三十三条　违反本条例第二十一条第（二）项至第（八）项、第二十二条第三款规定，危及电信设施安全的，除法律、行政法规另有规定外，由省电信管理机构责令改正，对个人处一千元以上一万元以下罚款，对单位处一万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9cae984094d0_33 := inBand 100000 1000000
theorem rule_9cae984094d0_33 (fen : Nat) :
    check_9cae984094d0_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9cae984094d0_33 99999, check_9cae984094d0_33 100000, check_9cae984094d0_33 1000000, check_9cae984094d0_33 1000001) =
    (false, true, true, false) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第三十六条　用户对供电企业中止供电有异议的，可以向发展改革部门投诉。发展改革部门应当及时调查，并在三个工作日内做出是否恢复供电的决定。用户或者供电企业对发展改革部门的决定不服的，可以依法申请行政复议或者提起行政诉讼。
工作日数余量 · 「三个工作日内」
-/
def check_b939f600d908_36 := remaining .workday 3
theorem rule_b939f600d908_36 (used : Nat) :
    (∃ r : Int, check_b939f600d908_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b939f600d908_36 .workday 2, check_b939f600d908_36 .workday 3, check_b939f600d908_36 .workday 4, check_b939f600d908_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第三十七条　违反本条例第十三条规定，破坏安全警示标志的，由县级以上人民政府发展改革部门责令改正；拒不改正的，处五百元以上二千元以下的罚款；情节严重的，处二千元以上五千元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_b939f600d908_37 := inBand 50000 200000
theorem rule_b939f600d908_37 (fen : Nat) :
    check_b939f600d908_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b939f600d908_37 49999, check_b939f600d908_37 50000, check_b939f600d908_37 200000, check_b939f600d908_37 200001) =
    (false, true, true, false) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第三十八条　违反本条例第十四条规定，危害电力线路以及其他电力设施安全的，由县级以上人民政府发展改革部门责令改正；拒不改正的，处五百元以上二千元以下的罚款；情节严重的，处二千元以上一万元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_b939f600d908_38 := inBand 50000 200000
theorem rule_b939f600d908_38 (fen : Nat) :
    check_b939f600d908_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_b939f600d908_38 49999, check_b939f600d908_38 50000, check_b939f600d908_38 200000, check_b939f600d908_38 200001) =
    (false, true, true, false) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第三十九条　违反本条例第十六条规定，未经批准或者未采取安全措施在电力线路保护区内进行作业，危害电力设施的，由县级以上人民政府发展改革部门责令改正；拒不改正的，处五百元以上五千元以下的罚款；情节严重的，处五千元以上一万元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_b939f600d908_39 := inBand 50000 500000
theorem rule_b939f600d908_39 (fen : Nat) :
    check_b939f600d908_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_b939f600d908_39 49999, check_b939f600d908_39 50000, check_b939f600d908_39 500000, check_b939f600d908_39 500001) =
    (false, true, true, false) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第四十条　违反本条例第十七条规定，未征得电力设施所有人或者管理人同意，埋设管道或者架设、安装、悬挂相关物体，危害电力设施的，由县级以上人民政府发展改革部门责令改正；拒不改正的，处三百元以上三千元以下的罚款；情节严重的，处三千元以上一万元以下的罚款；造成损失的，应当予以赔偿。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def check_b939f600d908_40 := inBand 30000 300000
theorem rule_b939f600d908_40 (fen : Nat) :
    check_b939f600d908_40 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_b939f600d908_40 29999, check_b939f600d908_40 30000, check_b939f600d908_40 300000, check_b939f600d908_40 300001) =
    (false, true, true, false) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第四十二条　违反本条例第三十一条规定，生产、销售窃电装置的，由县级以上市场监督管理部门责令停止违法行为，没收违法所得和窃电装置，并处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_b939f600d908_42 := inBand 500000 5000000
theorem rule_b939f600d908_42 (fen : Nat) :
    check_b939f600d908_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b939f600d908_42 499999, check_b939f600d908_42 500000, check_b939f600d908_42 5000000, check_b939f600d908_42 5000001) =
    (false, true, true, false) := by decide

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文
第四十五条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_b939f600d908_45 := reached 20251201
theorem rule_b939f600d908_45 (d : Nat) (h : check_b939f600d908_45 d) (later : Nat) (le : d ≤ later) :
    check_b939f600d908_45 later := reached_later h le
example : ¬ check_b939f600d908_45 20251130 ∧ check_b939f600d908_45 20251201 := by
  unfold check_b939f600d908_45 reached
  decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第二十五条　探矿权人申请延续勘查期限的，应当符合下列条件：
（一）符合矿产资源规划和国家、本省产业政策；
（二）符合安全生产、环境保护、土地和森林管理等有关法律、法规的规定；
（三）已履行缴纳矿产资源勘查有关费用等法定和约定义务；
（四）在勘查区块范围内尚未探明可供开采的矿产资源，需要进一步实施勘查；
（五）法律、法规规定的其他条件。
省人民政府自然资源主管部门应当自受理延续申请之日起四十日内作出准予延续或者不予延续的决定。准予延续的，延续期限从勘查许可证有效期届满次日起计算。
日数余量 · 「自然资源主管部门应当自受理延续申请之日起四十日内」
-/
def check_06c0be1e6aae_25 := remaining .day 40
theorem rule_06c0be1e6aae_25 (used : Nat) :
    (∃ r : Int, check_06c0be1e6aae_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_06c0be1e6aae_25 .day 39, check_06c0be1e6aae_25 .day 40, check_06c0be1e6aae_25 .day 41, check_06c0be1e6aae_25 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第二十七条　有下列情形之一的，探矿权人应当办理勘查许可证注销登记手续：
（一）勘查许可证有效期届满，不申请延续勘查期限、保留探矿权或者申请未获批准的；
（二）探矿权保留期届满的；
（三）已依法取得采矿权的；
（四）因故需要撤销勘查项目的。
探矿权人应当自前款注销情形发生之日起二十日内向省人民政府自然资源主管部门提出注销申请。逾期未提出申请的，省人民政府自然资源主管部门可以直接注销其勘查许可证。
日数余量 · 「自前款注销情形发生之日起二十日内」
-/
def check_06c0be1e6aae_27 := remaining .day 20
theorem rule_06c0be1e6aae_27 (used : Nat) :
    (∃ r : Int, check_06c0be1e6aae_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_06c0be1e6aae_27 .day 19, check_06c0be1e6aae_27 .day 20, check_06c0be1e6aae_27 .day 21, check_06c0be1e6aae_27 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第三十二条　自然资源主管部门在设置采矿权时应当委托具有环评资质的单位进行矿山环境风险评估。不符合环境保护要求的，不得设置采矿权。
省人民政府自然资源主管部门新设采矿权、采矿权扩大矿区范围、探矿权采矿权整合、采矿权延续的，应当书面征求所在市、县、自治县人民政府的意见，市、县、自治县人民政府应当在二十个工作日内予以书面回复。市、县、自治县人民政府的意见应当作为新设采矿权、采矿权扩大矿区范围、探矿权采矿权整合、采矿权延续的重要依据。
工作日数余量 · 「二十个工作日内」
-/
def check_06c0be1e6aae_32 := remaining .workday 20
theorem rule_06c0be1e6aae_32 (used : Nat) :
    (∃ r : Int, check_06c0be1e6aae_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_06c0be1e6aae_32 .workday 19, check_06c0be1e6aae_32 .workday 20, check_06c0be1e6aae_32 .workday 21, check_06c0be1e6aae_32 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文
第三十七条　探矿权人申请其勘查区块范围内采矿权的，应当先申请划定矿区范围。
申请划定矿区范围的，探矿权人应当在勘查许可证有效期内，持经备案的矿产资源储量报告，向自然资源主管部门申请划定矿区范围。
自然资源主管部门应当自受理划定矿区范围申请之日起四十日内，作出准予批准或者不予批准的决定。
日数余量 · 「自然资源主管部门应当自受理划定矿区范围申请之日起四十日内」
-/
def check_06c0be1e6aae_37 := remaining .day 40
theorem rule_06c0be1e6aae_37 (used : Nat) :
    (∃ r : Int, check_06c0be1e6aae_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (check_06c0be1e6aae_37 .day 39, check_06c0be1e6aae_37 .day 40, check_06c0be1e6aae_37 .day 41, check_06c0be1e6aae_37 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
