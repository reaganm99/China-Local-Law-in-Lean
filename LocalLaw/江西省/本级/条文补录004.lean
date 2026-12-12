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

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第二十八条　业主委员会成员有下列情形之一的，由业主委员会三分之一以上成员或者百分之二十以上业主提议，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员资格：
（一）以书面方式向业主大会提出辞职请求的；
（二）不履行成员职责的；
（三）利用成员资格谋取私利的；
（四）违法搭建建筑物和构筑物以及有其他违反管理规约和侵害其他业主合法权益行为的；
（五）因其他原因不适合继续担任业主委员会成员的。
任一情形 · 「业主委员会成员有下列情形之一的，由业主委员会三分之一以上成员或者百分之二十以上业主提议，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员资格：」
-/
def check_6f620ce6e5e2_28 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_6f620ce6e5e2_28 (x1 x2 x3 x4 x5 : Bool) :
    check_6f620ce6e5e2_28 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_6f620ce6e5e2_28, and_assoc]
example : (check_6f620ce6e5e2_28 false false false false false, check_6f620ce6e5e2_28 false false false false true, check_6f620ce6e5e2_28 true false false false false) =
    (false, true, true) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第三十二条　建设单位出售新建房屋之前，应当制定临时管理规约，并在售房时向购房人明示前期物业服务合同和临时管理规约。购房人在购买新建房屋时，应当对前期物业服务合同和临时管理规约予以书面确认，并受其约束。
建设单位制定的临时管理规约，不得损害购房人的合法权益。
省人民政府住房和城乡建设主管部门应当制定、公布物业服务合同和临时管理规约示范文本。建设单位、物业服务企业应当自签订物业服务合同和制定临时管理规约之日起十日内，向物业所在地的市、县（区）人民政府房地产主管部门备案。
日数余量 · 「自签订物业服务合同和制定临时管理规约之日起十日内」
-/
def check_6f620ce6e5e2_32 := remaining .day 10
theorem rule_6f620ce6e5e2_32 (used : Nat) :
    (∃ r : Int, check_6f620ce6e5e2_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6f620ce6e5e2_32 .day 9, check_6f620ce6e5e2_32 .day 10, check_6f620ce6e5e2_32 .day 11, check_6f620ce6e5e2_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第四十一条　业主委员会应当与业主大会选聘的物业服务企业签订书面的物业服务合同。
物业服务合同签订后，业主委员会应当向业主公示或者印发给业主，物业服务企业应当向业主提供物业服务手册。
只有一个业主或者业主人数较少且经全体业主一致同意的，业主可以直接选聘物业服务企业并签订物业服务合同。
物业服务企业应当自签订物业服务合同之日起十日内，向物业所在地的市、县（区）人民政府房地产主管部门备案。
日数余量 · 「自签订物业服务合同之日起十日内」
-/
def check_6f620ce6e5e2_41 := remaining .day 10
theorem rule_6f620ce6e5e2_41 (used : Nat) :
    (∃ r : Int, check_6f620ce6e5e2_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6f620ce6e5e2_41 .day 9, check_6f620ce6e5e2_41 .day 10, check_6f620ce6e5e2_41 .day 11, check_6f620ce6e5e2_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第六十五条　业主、物业使用人应当合理、正当地使用物业，禁止下列行为：
（一）违反法律、法规以及管理规约，改变房屋用途，将住宅改变为经营性用房；
（二）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品，或者存放、铺设超负荷物品；
（三）排放有毒、有害物质；
（四）发出超过规定标准的噪声或者影响邻居通风、采光；
（五）乱设摊点或者乱倒垃圾，堆放杂物，高空抛物；
（六）违反规定饲养动物，影响物业管理区域的卫生和业主正常生活；
（七）占用消防车通道、妨碍消防车通行；
（八）法律、法规和管理规约禁止的其他行为。
禁止行为 · 「业主、物业使用人应当合理、正当地使用物业，禁止下列行为：」
-/
def check_6f620ce6e5e2_65 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6f620ce6e5e2_65 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6f620ce6e5e2_65 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6f620ce6e5e2_65, and_assoc]
example : (check_6f620ce6e5e2_65 false false false false false false false false, check_6f620ce6e5e2_65 false false false false false false false true, check_6f620ce6e5e2_65 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第七十条　建设单位违反本条例第十二条第一款规定，未将物业管理区域符合业主大会成立条件的情况书面报告物业所在地的街道办事处、乡镇人民政府，或者未按照规定提供有关资料的，由市、县（区）人民政府房地产主管部门责令限期改正；逾期不改正的，处两千元以上一万元以下罚款。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def check_6f620ce6e5e2_70 := inBand 200000 1000000
theorem rule_6f620ce6e5e2_70 (fen : Nat) :
    check_6f620ce6e5e2_70 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6f620ce6e5e2_70 199999, check_6f620ce6e5e2_70 200000, check_6f620ce6e5e2_70 1000000, check_6f620ce6e5e2_70 1000001) =
    (false, true, true, false) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第七十一条　违反本条例第三十二条第三款和第四十一条第四款规定，建设单位、物业服务企业未按时将物业服务合同和临时管理规约报送备案的，由市、县（区）人民政府房地产主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_6f620ce6e5e2_71 := inBand 500000 1000000
theorem rule_6f620ce6e5e2_71 (fen : Nat) :
    check_6f620ce6e5e2_71 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6f620ce6e5e2_71 499999, check_6f620ce6e5e2_71 500000, check_6f620ce6e5e2_71 1000000, check_6f620ce6e5e2_71 1000001) =
    (false, true, true, false) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第七十二条　违反本条例第五十二条第二款规定，物业服务企业不履行物业服务合同约定擅自停止服务的，由市、县（区）人民政府房地产主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6f620ce6e5e2_72 := inBand 5000000 10000000
theorem rule_6f620ce6e5e2_72 (fen : Nat) :
    check_6f620ce6e5e2_72 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6f620ce6e5e2_72 4999999, check_6f620ce6e5e2_72 5000000, check_6f620ce6e5e2_72 10000000, check_6f620ce6e5e2_72 10000001) =
    (false, true, true, false) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第七十三条　物业服务合同终止后，物业服务企业拒不退出的，由市、县（区）人民政府房地产主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6f620ce6e5e2_73 := inBand 5000000 10000000
theorem rule_6f620ce6e5e2_73 (fen : Nat) :
    check_6f620ce6e5e2_73 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6f620ce6e5e2_73 4999999, check_6f620ce6e5e2_73 5000000, check_6f620ce6e5e2_73 10000000, check_6f620ce6e5e2_73 10000001) =
    (false, true, true, false) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第七十五条　违反本条例第五十九条第一款规定，擅自利用物业共用部位、共用设施设备进行经营的，由县级以上人民政府房地产主管部门责令限期改正，给予警告，并对个人处一千元以上一万元以下罚款，对单位处五万元以上二十万元以下罚款；所得收益，用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_6f620ce6e5e2_75 := inBand 100000 1000000
theorem rule_6f620ce6e5e2_75 (fen : Nat) :
    check_6f620ce6e5e2_75 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_6f620ce6e5e2_75 99999, check_6f620ce6e5e2_75 100000, check_6f620ce6e5e2_75 1000000, check_6f620ce6e5e2_75 1000001) =
    (false, true, true, false) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第七十六条　违反本条例第六十三条和第六十五条规定，业主、物业使用人有下列行为之一的，按照下列规定给予处罚；给他人造成损失的，责任人应当依法予以赔偿：
（一）损坏或者擅自变动房屋承重结构、主体结构的，由县级以上人民政府住房和城乡建设主管部门责令限期改正，处五万元以上十万元以下罚款；
（二）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定违法搭建建筑物、构筑物的，由县级以上人民政府自然资源主管部门责令停止建设；尚可采取改正措施消除影响的，限期改正，处违法搭建建筑物、构筑物造价百分之五以上百分之十以下罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处违法搭建建筑物、构筑物造价百分之十以下罚款；
（三）破坏或者擅自改变房屋外观，不符合城市容貌标准、环境卫生标准的，由县级以上人民政府市容环境卫生主管部门会同自然资源主管部门责令限期改造或者拆除；逾期不改造或者拆除的，处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款；
（四）擅自改变物业使用性质的，由县级以上人民政府住房和城乡建设主管部门责令限期改正，恢复原状；逾期不改正、恢复原状的，处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6f620ce6e5e2_76 := inBand 5000000 10000000
theorem rule_6f620ce6e5e2_76 (fen : Nat) :
    check_6f620ce6e5e2_76 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6f620ce6e5e2_76 4999999, check_6f620ce6e5e2_76 5000000, check_6f620ce6e5e2_76 10000000, check_6f620ce6e5e2_76 10000001) =
    (false, true, true, false) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第十二条　特种设备安装、改造、修理的施工单位应当遵守下列规定：
（一）在施工前将拟进行的特种设备安装、改造、修理情况书面告知设区的市人民政府特种设备安全监督管理部门；
（二）制定特种设备安装、改造、修理施工方案，落实现场安全防护措施；
（三）按照国家安全技术规范要求，接受特种设备检验机构的监督检验，未经监督检验合格的特种设备，不得交付使用；
（四）特种设备验收合格后三十日内，将相关技术资料和文件移交特种设备使用单位，高耗能特种设备还应当按照国家安全技术规范要求移交能效测试报告。
设区的市人民政府特种设备安全监督管理部门书面授权县级特种设备安全监督管理部门接受前款第一项告知工作的，特种设备安装、改造、修理的施工单位应当书面告知县级人民政府特种设备安全监督管理部门。
日数余量 · 「三十日内」
-/
def check_b111b306bc3f_12 := remaining .day 30
theorem rule_b111b306bc3f_12 (used : Nat) :
    (∃ r : Int, check_b111b306bc3f_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b111b306bc3f_12 .day 29, check_b111b306bc3f_12 .day 30, check_b111b306bc3f_12 .day 31, check_b111b306bc3f_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第三十一条　电梯安装、改造、修理单位应当按照法律、法规以及国家安全技术规范要求进行施工，真实记录施工过程，并在竣工验收后三十日内将监督检验证明、质量证明文件、隐蔽工程资料以及施工过程记录、重大技术问题处理文件等技术资料移交给电梯使用管理人。电梯使用管理人应当将其存入电梯的安全技术档案。
电梯安装、改造、重大修理工程经检验合格并竣工验收后，施工单位将电梯钥匙以及技术资料移交给电梯使用管理人的，应当书面记录交付的人员、时间，电梯钥匙的数量以及技术资料的内容，并由交付双方签字确认。在交付使用前，施工单位应当采取措施防止电梯被他人使用。
日数余量 · 「三十日内」
-/
def check_b111b306bc3f_31 := remaining .day 30
theorem rule_b111b306bc3f_31 (used : Nat) :
    (∃ r : Int, check_b111b306bc3f_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b111b306bc3f_31 .day 29, check_b111b306bc3f_31 .day 30, check_b111b306bc3f_31 .day 31, check_b111b306bc3f_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第四十三条　被检单位对特种设备检验机构的检验结果有异议的，可以自收到检验结果之日起十五日内向特种设备所在地的设区的市人民政府特种设备安全监督管理部门提出书面异议。特种设备所在地的设区的市人民政府特种设备安全监督管理部门应当在十五日内，另行指定检验机构重新检验或者组织专家对原检验结果进行鉴定。
重新检验或者鉴定所需费用，由提出异议的单位先行支付；原检验结果错误的，费用由原检验机构承担。
日数余量 · 「自收到检验结果之日起十五日内」
-/
def check_b111b306bc3f_43 := remaining .day 15
theorem rule_b111b306bc3f_43 (used : Nat) :
    (∃ r : Int, check_b111b306bc3f_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b111b306bc3f_43 .day 14, check_b111b306bc3f_43 .day 15, check_b111b306bc3f_43 .day 16, check_b111b306bc3f_43 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第五十八条　违反本条例第十九条规定的，由县级以上人民政府特种设备安全监督管理部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_b111b306bc3f_58 := inBand 200000 1000000
theorem rule_b111b306bc3f_58 (fen : Nat) :
    check_b111b306bc3f_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_b111b306bc3f_58 199999, check_b111b306bc3f_58 200000, check_b111b306bc3f_58 1000000, check_b111b306bc3f_58 1000001) =
    (false, true, true, false) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第五十九条　违反本条例第二十三条第一款规定的，由县级以上人民政府特种设备安全监督管理部门责令改正，处二万元以上二十万元以下罚款；情节严重的，吊销充装许可证。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_b111b306bc3f_59 := inBand 2000000 20000000
theorem rule_b111b306bc3f_59 (fen : Nat) :
    check_b111b306bc3f_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_b111b306bc3f_59 1999999, check_b111b306bc3f_59 2000000, check_b111b306bc3f_59 20000000, check_b111b306bc3f_59 20000001) =
    (false, true, true, false) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第六十条　违反本条例第三十五条第一款第六项规定的，由县级以上人民政府特种设备安全监督管理部门给予警告；六个月内发生二次以上的，处五千元以上二万元以下罚款。
违反本条例第三十五条第一款第八项规定的，由县级以上人民政府特种设备安全监督管理部门责令限期改正，处二万元以上十万元以下罚款；情节严重的，吊销维修许可证；造成人身损害、财产损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b111b306bc3f_60 := inBand 500000 2000000
theorem rule_b111b306bc3f_60 (fen : Nat) :
    check_b111b306bc3f_60 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b111b306bc3f_60 499999, check_b111b306bc3f_60 500000, check_b111b306bc3f_60 2000000, check_b111b306bc3f_60 2000001) =
    (false, true, true, false) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第六十一条　违反本条例第三十六条规定的，由县级以上人民政府特种设备安全监督管理部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b111b306bc3f_61 := inBand 500000 1000000
theorem rule_b111b306bc3f_61 (fen : Nat) :
    check_b111b306bc3f_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b111b306bc3f_61 499999, check_b111b306bc3f_61 500000, check_b111b306bc3f_61 1000000, check_b111b306bc3f_61 1000001) =
    (false, true, true, false) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第六十二条　违反本条例第四十二条第一款规定的，由县级以上人民政府特种设备安全监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；延误检验造成损害的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b111b306bc3f_62 := inBand 1000000 5000000
theorem rule_b111b306bc3f_62 (fen : Nat) :
    check_b111b306bc3f_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b111b306bc3f_62 999999, check_b111b306bc3f_62 1000000, check_b111b306bc3f_62 5000000, check_b111b306bc3f_62 5000001) =
    (false, true, true, false) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第五十九条　违反本条例第十七条规定，有下列情形之一的，由环保部门责令限期改正；逾期不改正的，按下列规定处罚：
（一）未按规定安装污染物排放在线监测设备的，处二万元以上八万元以下罚款；
（二）在线监测设备未按规定与环保部门监控中心联网的，处一万元以上五万元以下罚款；
（三）采取擅自拆除、改动或者故意损坏等方式致使在线监测设备不正常运行的，处五万元以上十万元以下罚款。
罚款区间 · 「二万元以上八万元以下罚款」
-/
def check_d9d8aef24565_59 := inBand 2000000 8000000
theorem rule_d9d8aef24565_59 (fen : Nat) :
    check_d9d8aef24565_59 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 6000000 :=
  offset_iff 2000000 8000000 fen (by decide)
example : (check_d9d8aef24565_59 1999999, check_d9d8aef24565_59 2000000, check_d9d8aef24565_59 8000000, check_d9d8aef24565_59 8000001) =
    (false, true, true, false) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第六十条　违反本条例第二十五条第五款规定，在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整顿。
除前款规定外，违反法律、行政法规和国务院环保部门的规定设置排污口或者私设暗管的，由环保部门责令限期拆除，处二万元以
上十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处十万元以上五十万元以下的罚款；私设暗管或者有其他严重情节的，环保部门可以提请本级人民政府责令停产整顿。
未经水利部门同意，在江河、湖泊新建、改建、扩建排污口的，由水利部门依据职权，依照前款规定采取措施、给予处罚。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_d9d8aef24565_60 := inBand 50000000 100000000
theorem rule_d9d8aef24565_60 (fen : Nat) :
    check_d9d8aef24565_60 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_d9d8aef24565_60 49999999, check_d9d8aef24565_60 50000000, check_d9d8aef24565_60 100000000, check_d9d8aef24565_60 100000001) =
    (false, true, true, false) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第六十一条　有下列行为之一的，由环保部门责令限期改正，处五百元以上二千元以下罚款：
（一）违反本条例第二十四条第二款、第二十五条第四款规定，擅自改变、损坏生态功能保护区或者生活饮用水水源保护区标志的；
（二）违反本条例第三十三条规定，在市政排水管网收集范围内的饮食、车辆清洗等服务业，其排放污水设施不与市政排水管网相连接的;
（三）违反本条例第四十一条第一款规定，使用原煤散烧或者露天燃用煤炭、木柴加工食品或者油烟未经净化处理直接排放的；
（四）违反本条例第四十九条第一款规定，使用以聚苯乙烯、聚乙烯或者聚丙烯为原料的不可降解的一次性食品容器的；
（五）违反本条例第五十八条规定安装空调器室外机的。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_d9d8aef24565_61 := inBand 50000 200000
theorem rule_d9d8aef24565_61 (fen : Nat) :
    check_d9d8aef24565_61 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d9d8aef24565_61 49999, check_d9d8aef24565_61 50000, check_d9d8aef24565_61 200000, check_d9d8aef24565_61 200001) =
    (false, true, true, false) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第六十二条　有下列行为之一的，由环保部门责令限期改正；逾期不改正的，处二百元以上一千元以下罚款：
（一）违反本条例第四十一条第二款规定，在城市建成区无公共烟道或者未配建专用排烟道的综合楼、住宅楼内新建、扩建餐饮项目的；
（二）违反本条例第五十四条第三款规定，在人口集中区域从事经营性的产生噪声污染的切割作业的；
（三）违反本条例第五十七条第二款规定，在人口集中区域从事经营性的产生光污染的露天电焊的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_d9d8aef24565_62 := inBand 20000 100000
theorem rule_d9d8aef24565_62 (fen : Nat) :
    check_d9d8aef24565_62 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_d9d8aef24565_62 19999, check_d9d8aef24565_62 20000, check_d9d8aef24565_62 100000, check_d9d8aef24565_62 100001) =
    (false, true, true, false) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第六十三条　有下列行为之一的，由环保部门责令限期改正，处一万元以上五万元以下罚款：
（一）违反本条例第三十二条第二款规定，将各类污染物直接排入城区湖泊的；
（二）
违反本条例第五十六条第二款规定，产生放射性废物的单位擅自处置放射性废物和废放射源的。
任一情形 · 「有下列行为之一的，由环保部门责令限期改正，处一万元以上五万元以下罚款：」
-/
def check_d9d8aef24565_63 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_d9d8aef24565_63 (x1 x2 : Bool) :
    check_d9d8aef24565_63 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_d9d8aef24565_63]
example : (check_d9d8aef24565_63 false false, check_d9d8aef24565_63 false true, check_d9d8aef24565_63 true false) =
    (false, true, true) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第六十四条　违反本条例第四十条第一款规定，在建筑施工中未采取有效措施，产生扬尘污染的，由建设行政主管部门责令限期改正，处五千元以上二万元以下罚款；对逾期仍未达到环保要求的，可以责令停工整顿。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_d9d8aef24565_64 := inBand 500000 2000000
theorem rule_d9d8aef24565_64 (fen : Nat) :
    check_d9d8aef24565_64 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_d9d8aef24565_64 499999, check_d9d8aef24565_64 500000, check_d9d8aef24565_64 2000000, check_d9d8aef24565_64 2000001) =
    (false, true, true, false) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第六十五条　违反本条例第四十五条第二款的规定，为非法转移进入本省的固体废物提供堆放场地，或者销售、加工、使用的，由县级以上环保部门责令改正，处一万元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_d9d8aef24565_65 := inBand 1000000 5000000
theorem rule_d9d8aef24565_65 (fen : Nat) :
    check_d9d8aef24565_65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d9d8aef24565_65 999999, check_d9d8aef24565_65 1000000, check_d9d8aef24565_65 5000000, check_d9d8aef24565_65 5000001) =
    (false, true, true, false) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第六十六条　违反本条例第四十九条第二款规定，超市、商场、集贸市场等商品零售场所免费提供塑料购物袋的，由工商行政管理部门责令开办者或者出租单位改正，并可处五百元以上二千元以下的罚款；情节严重的，可处二千元以上一万元以下罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_d9d8aef24565_66 := inBand 50000 200000
theorem rule_d9d8aef24565_66 (fen : Nat) :
    check_d9d8aef24565_66 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_d9d8aef24565_66 49999, check_d9d8aef24565_66 50000, check_d9d8aef24565_66 200000, check_d9d8aef24565_66 200001) =
    (false, true, true, false) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第六十八条　有下列行为之一的，由公安部门责令改正；拒不改正的，处二百元以上五百元以下的罚款：
（一）违反本条例第五十四条第二款规定，夜间和午间在竣工交付使用的住宅楼进行产生噪声污染的室内装修活动的；
（二）违反本条例第五十五条第一款规定，产生生活噪声、干扰他人正常生活的活动的。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_d9d8aef24565_68 := inBand 20000 50000
theorem rule_d9d8aef24565_68 (fen : Nat) :
    check_d9d8aef24565_68 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_d9d8aef24565_68 19999, check_d9d8aef24565_68 20000, check_d9d8aef24565_68 50000, check_d9d8aef24565_68 50001) =
    (false, true, true, false) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第六十九条　有下列情形之一的，上级环保部门可以责成下级环保部门予以纠正，也可以撤销下级环保部门的不当决定，或者直接处理：
（一）违法实施环境保护审批的；
（二）对违反环境保护法律、法规、规章的违法行为，应当查处而不予查处或者处理不当的；
（三）不依法征收排污费的。
任一情形 · 「有下列情形之一的，上级环保部门可以责成下级环保部门予以纠正，也可以撤销下级环保部门的不当决定，或者直接处理：」
-/
def check_d9d8aef24565_69 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d9d8aef24565_69 (x1 x2 x3 : Bool) :
    check_d9d8aef24565_69 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d9d8aef24565_69, and_assoc]
example : (check_d9d8aef24565_69 false false false, check_d9d8aef24565_69 false false true, check_d9d8aef24565_69 true false false) =
    (false, true, true) := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文
第六十二条　违反本条例第二十八条规定，单位和个人未按照要求将生活垃圾投入对应容器的，由设区的市、县（市、区）人民政府生活垃圾管理部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_65e1f07e5d9b_62 := inBand 5000000 50000000
theorem rule_65e1f07e5d9b_62 (fen : Nat) :
    check_65e1f07e5d9b_62 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_65e1f07e5d9b_62 4999999, check_65e1f07e5d9b_62 5000000, check_65e1f07e5d9b_62 50000000, check_65e1f07e5d9b_62 50000001) =
    (false, true, true, false) := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文
第六十四条　生活垃圾收集、运输单位违反本条例第三十四条规定的，由设区的市、县（市、区）人民政府生活垃圾管理部门责令改正；逾期不改正的，按照下列规定处罚：
（一）运输工具未按照国家和本省有关规定保持密闭、整洁、完好的，处二千元以上二万元以下罚款；
（二）未按照要求收集、运输生活垃圾做到日产日清，或者将已分类投放的生活垃圾混合收集、运输的，处五千元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款；
（三）随意倾倒、丢弃、遗撒生活垃圾或者滴漏渗滤液的，处五万元以上五十万元以下罚款；
（四）未建立或者伪造管理台账的，处五百元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_65e1f07e5d9b_64 := inBand 200000 2000000
theorem rule_65e1f07e5d9b_64 (fen : Nat) :
    check_65e1f07e5d9b_64 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_65e1f07e5d9b_64 199999, check_65e1f07e5d9b_64 200000, check_65e1f07e5d9b_64 2000000, check_65e1f07e5d9b_64 2000001) =
    (false, true, true, false) := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文
第六十五条　生活垃圾处理单位违反本条例第三十七条第一项、第二项、第四项规定的，由设区的市、县（市、区）人民政府生活垃圾管理部门责令改正；逾期不改正的，按照下列规定处罚：
（一）未按照规定配备生活垃圾管理员、操作员和处理设施，保持生活垃圾处理设施正常运转的，处三万元以上十万元以下罚款；
（二）未按照规定接收生活垃圾，将已分类的生活垃圾混合处理的，处三万元以上十万元以下罚款；
（三）未建立台账定期记录生活垃圾处理数量、类别、去向和处理过程中产生的废物，或者未按照国家和本省有关规定向设区的市、县（市、区）人民政府生活垃圾管理部门报送台账信息的，处二千元以上二万元以下罚款；情节严重的，处二万元以上三万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_65e1f07e5d9b_65 := inBand 200000 2000000
theorem rule_65e1f07e5d9b_65 (fen : Nat) :
    check_65e1f07e5d9b_65 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_65e1f07e5d9b_65 199999, check_65e1f07e5d9b_65 200000, check_65e1f07e5d9b_65 2000000, check_65e1f07e5d9b_65 2000001) =
    (false, true, true, false) := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文
第六十九条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_65e1f07e5d9b_69 := reached 20220301
theorem rule_65e1f07e5d9b_69 (d : Nat) (h : check_65e1f07e5d9b_69 d) (later : Nat) (le : d ≤ later) :
    check_65e1f07e5d9b_69 later := reached_later h le
example : ¬ check_65e1f07e5d9b_69 20220228 ∧ check_65e1f07e5d9b_69 20220301 := by
  unfold check_65e1f07e5d9b_69 reached
  decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第十六条　电信业务经营者在经营活动中，不得有下列行为：
（一）恶意对其他电信业务经营者的服务或者产品实施不兼容；
（二）为未取得许可的互联网上网场所提供接入服务；
（三）捏造、散布虚假事实损害其他电信业务经营者的合法权益或者贬低、诋毁其他电信业务经营者的企业形象、商业信誉、业务品牌；
（四）排挤竞争对手，实施垄断电信服务；
（五）其他破坏电信市场秩序的行为。
禁止行为 · 「电信业务经营者在经营活动中，不得有下列行为：」
-/
def check_e12f1ac97a7b_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e12f1ac97a7b_16 (x1 x2 x3 x4 x5 : Bool) :
    check_e12f1ac97a7b_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e12f1ac97a7b_16, and_assoc]
example : (check_e12f1ac97a7b_16 false false false false false, check_e12f1ac97a7b_16 false false false false true, check_e12f1ac97a7b_16 true false false false false) =
    (false, true, true) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第二十八条　禁止下列危害电信设施安全的行为：
（一）哄抢、侵占、盗窃、破坏、损毁电信设施；
（二）擅自切断电信设施电源或者擅自接入电信设施供电系统取电；
（三）在国家规定的电信设施安全保护范围内采石、取土、挖沟、烧荒，储存易燃易爆物品，设置粪池、牲畜圈、沼气池等；
（四）在设有地下管道、光（电）缆等电信设施标识的地域内倾倒含酸、碱、盐等腐蚀性的废液、废渣；
（五）在设有水底光缆等电信设施标识的水域内抛锚、拖网、挖沙等；
（六）向电信设施射击、抛掷物体；
（七）拆除、挪动、损坏或者涂改电信业务经营者设置的标识或者警示标志；
（八）攀爬、进入电信设施或者在电信设施上擅自搭挂管线和物件、攀附农作物、拴系牲口；
（九）其他危害电信设施安全的行为。
禁止行为 · 「禁止下列危害电信设施安全的行为：」
-/
def check_e12f1ac97a7b_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_e12f1ac97a7b_28 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_e12f1ac97a7b_28 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_e12f1ac97a7b_28, and_assoc]
example : (check_e12f1ac97a7b_28 false false false false false false false false false, check_e12f1ac97a7b_28 false false false false false false false false true, check_e12f1ac97a7b_28 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第四十八条　电信业务经营者在经营过程中发生重大事故影响通信的，应当在重大事故发生后的一小时内向省通信管理机构作出口头报告，二十四小时内作出简要书面报告，事故处理结束后的五日内作出专题书面报告。
发生通信事故可能对电信用户产生影响的，应当及时告知相关电信用户。
日数余量 · 「五日内」
-/
def check_e12f1ac97a7b_48 := remaining .day 5
theorem rule_e12f1ac97a7b_48 (used : Nat) :
    (∃ r : Int, check_e12f1ac97a7b_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_e12f1ac97a7b_48 .day 4, check_e12f1ac97a7b_48 .day 5, check_e12f1ac97a7b_48 .day 6, check_e12f1ac97a7b_48 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第五十一条　违反本条例规定，电信业务经营者对网间通信设置障碍的，由省通信管理机构责令改正，并处十万元以上二十万元以下罚款；情节严重的，责令停业整顿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_e12f1ac97a7b_51 := inBand 10000000 20000000
theorem rule_e12f1ac97a7b_51 (fen : Nat) :
    check_e12f1ac97a7b_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_e12f1ac97a7b_51 9999999, check_e12f1ac97a7b_51 10000000, check_e12f1ac97a7b_51 20000000, check_e12f1ac97a7b_51 20000001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第五十二条　违反本条例规定，电信业务经营者为未取得许可的互联网上网场所提供接入服务的，由省通信管理机构责令改正，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_e12f1ac97a7b_52 := inBand 3000000 10000000
theorem rule_e12f1ac97a7b_52 (fen : Nat) :
    check_e12f1ac97a7b_52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_e12f1ac97a7b_52 2999999, check_e12f1ac97a7b_52 3000000, check_e12f1ac97a7b_52 10000000, check_e12f1ac97a7b_52 10000001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第五十三条　违反本条例规定，公共机构办公场所、商务楼宇、住宅小区的建设单位未按照国家标准设置光纤入户电信设施的，由住房和城乡建设主管部门责令限期改正；逾期不改正的，处十万元以上三十万元以下罚款。
电信业务经营者为未按照国家标准设置光纤入户电信设施的公共机构办公场所、商务楼宇、住宅小区提供公用电信网接入的，由省通信管理机构责令改正，并对电信业务经营者处二十万元以上三十万元以下罚款。
罚款区间 · 「二十万元以上三十万元以下罚款」
-/
def check_e12f1ac97a7b_53 := inBand 20000000 30000000
theorem rule_e12f1ac97a7b_53 (fen : Nat) :
    check_e12f1ac97a7b_53 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 10000000 :=
  offset_iff 20000000 30000000 fen (by decide)
example : (check_e12f1ac97a7b_53 19999999, check_e12f1ac97a7b_53 20000000, check_e12f1ac97a7b_53 30000000, check_e12f1ac97a7b_53 30000001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第五十四条　本条例第二十一条第一款规定的建设项目的所有人或者管理人有下列行为之一的，由省通信管理机构责令改正，处一万元以上十万元以下罚款：
（一）未为电信业务经营者提供平等接入和使用配套电信设施条件的；
（二）与任何电信业务经营者签订具有排他性条款的协议，阻碍其他电信业务经营者进入区域提供服务的；
（三）采取向电信业务经营者直接或者变相收取入场费、接入费等方式阻止或者妨碍电信业务经营者向电信用户提供电信服务的。
任一情形 · 「本条例第二十一条第一款规定的建设项目的所有人或者管理人有下列行为之一的，由省通信管理机构责令改正，处一万元以上十万元以下罚款：」
-/
def check_e12f1ac97a7b_54 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_e12f1ac97a7b_54 (x1 x2 x3 : Bool) :
    check_e12f1ac97a7b_54 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_e12f1ac97a7b_54, and_assoc]
example : (check_e12f1ac97a7b_54 false false false, check_e12f1ac97a7b_54 false false true, check_e12f1ac97a7b_54 true false false) =
    (false, true, true) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第五十五条　违反本条例规定，电信业务经营者有下列行为之一的，由省通信管理机构责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）未按规定与电信用户签订协议的；
（二）窃听、窃用电信用户电话的；
（三）向实施监督检查的省通信管理机构提供虚假资料的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e12f1ac97a7b_55 := inBand 1000000 3000000
theorem rule_e12f1ac97a7b_55 (fen : Nat) :
    check_e12f1ac97a7b_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e12f1ac97a7b_55 999999, check_e12f1ac97a7b_55 1000000, check_e12f1ac97a7b_55 3000000, check_e12f1ac97a7b_55 3000001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第五十六条　违反本条例规定，电信业务经营者有下列行为之一的，由省通信管理机构责令改正，并向电信用户赔礼道歉，赔偿电信用户损失，处以警告，并处一万元以上十万元以下罚款；情节严重的，责令停业整顿：
（一）伪造、篡改与电信用户订立的服务协议的；
（二）未经电信用户同意，擅自变更或者终止与电信用户订立的服务协议或者为电信用户提供服务协议以外的电信服务的；
（三）未经电信用户书面同意或者短信确认，将免费试用的电信业务转为收费项目的；
（四）伪造、篡改计费数据或者其他与计费有关的记录的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e12f1ac97a7b_56 := inBand 1000000 10000000
theorem rule_e12f1ac97a7b_56 (fen : Nat) :
    check_e12f1ac97a7b_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e12f1ac97a7b_56 999999, check_e12f1ac97a7b_56 1000000, check_e12f1ac97a7b_56 10000000, check_e12f1ac97a7b_56 10000001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第五十七条　违反本条例规定，电信业务经营者无正当理由，对电信用户限制、拖延或者拒绝办理号码携转、入网、变更、退网等电信服务的，由省通信管理机构责令改正，并向电信用户赔礼道歉，赔偿电信用户损失；拒不改正并赔礼道歉、赔偿损失的，处以警告，并处一万元以上十万元以下的罚款；情节严重的，责令停业整顿。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_e12f1ac97a7b_57 := inBand 1000000 10000000
theorem rule_e12f1ac97a7b_57 (fen : Nat) :
    check_e12f1ac97a7b_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e12f1ac97a7b_57 999999, check_e12f1ac97a7b_57 1000000, check_e12f1ac97a7b_57 10000000, check_e12f1ac97a7b_57 10000001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第五十八条　违反本条例规定，电信业务经营者不当场开具纸质税务发票的，由税务机关责令改正，可以处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_e12f1ac97a7b_58 := inBand 500000 1000000
theorem rule_e12f1ac97a7b_58 (fen : Nat) :
    check_e12f1ac97a7b_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_e12f1ac97a7b_58 499999, check_e12f1ac97a7b_58 500000, check_e12f1ac97a7b_58 1000000, check_e12f1ac97a7b_58 1000001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第五十九条　违反本条例规定，电信业务经营者有下列行为之一的，由省通信管理机构责令改正，并处一万元以上十万元以下罚款：
（一）发现违法拨打商业性电话或者发送商业性电子信息，不暂停或者停止为其提供相关电信资源或者服务的；
（二）擅自转接国际来话或者为非法互联网电话、改号电话提供接入服务的。
任一情形 · 「违反本条例规定，电信业务经营者有下列行为之一的，由省通信管理机构责令改正，并处一万元以上十万元以下罚款：」
-/
def check_e12f1ac97a7b_59 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_e12f1ac97a7b_59 (x1 x2 : Bool) :
    check_e12f1ac97a7b_59 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_e12f1ac97a7b_59]
example : (check_e12f1ac97a7b_59 false false, check_e12f1ac97a7b_59 false true, check_e12f1ac97a7b_59 true false) =
    (false, true, true) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第六十条　电信业务经营者违反法律、行政法规的规定和双方的约定收集、使用个人信息，或者泄露、毁损、篡改、丢失其收集的电信用户个人信息的，由省通信管理机构等有关主管部门责令改正，可以根据情节单处或者并处警告、没收违法所得、处违法所得一倍以上十倍以下罚款；没有违法所得的，处一百万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款；情节严重的，并可以责令暂停相关业务、停业整顿、关闭网站、吊销相关业务许可证或者吊销营业执照。
任何单位和个人窃取或者以其他非法方式获取、非法出售或者非法向他人提供电信用户个人信息，尚不构成犯罪的，由公安机关没收违法所得，并处违法所得一倍以上十倍以下罚款；没有违法所得的，处一百万元以下罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e12f1ac97a7b_60 := inBand 1000000 10000000
theorem rule_e12f1ac97a7b_60 (fen : Nat) :
    check_e12f1ac97a7b_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e12f1ac97a7b_60 999999, check_e12f1ac97a7b_60 1000000, check_e12f1ac97a7b_60 10000000, check_e12f1ac97a7b_60 10000001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第六十一条　违反本条例规定，电信业务经营者擅自向他人提供电信用户通过电信网络传输的信息内容的，由省通信管理机构依据职权责令改正，没收违法所得，处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足一万元的，处一万元以上十万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e12f1ac97a7b_61 := inBand 1000000 10000000
theorem rule_e12f1ac97a7b_61 (fen : Nat) :
    check_e12f1ac97a7b_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e12f1ac97a7b_61 999999, check_e12f1ac97a7b_61 1000000, check_e12f1ac97a7b_61 10000000, check_e12f1ac97a7b_61 10000001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第六十二条　违反本条例规定，电信业务经营者发现危害网络与信息安全的系统漏洞、计算机病毒、网络攻击、网络侵入等安全风险，未采取必要措施防止危害的发生或者扩大，并留存技术性证据的，由省通信管理机构责令改正，予以警告；拒不改正或者导致危害网络安全等后果的，处一万元以上十万元以下罚款，对直接负责的主管人员处五千元以上五万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e12f1ac97a7b_62 := inBand 1000000 10000000
theorem rule_e12f1ac97a7b_62 (fen : Nat) :
    check_e12f1ac97a7b_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e12f1ac97a7b_62 999999, check_e12f1ac97a7b_62 1000000, check_e12f1ac97a7b_62 10000000, check_e12f1ac97a7b_62 10000001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第六十三条　违反本条例规定，电信业务经营者发现发布或者传输法律、行政法规禁止发布和传播的信息，未停止传输、采取技术措施予以消除等处置措施、保存有关记录的，由省通信管理机构等有关主管部门责令改正，给予警告，没收违法所得；拒不改正或者情节严重的，处十万元以上五十万元以下罚款，并可以责令暂停相关业务、停业整顿、关闭网站、吊销相关业务许可证或者吊销营业执照，对直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_e12f1ac97a7b_63 := inBand 10000000 50000000
theorem rule_e12f1ac97a7b_63 (fen : Nat) :
    check_e12f1ac97a7b_63 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_e12f1ac97a7b_63 9999999, check_e12f1ac97a7b_63 10000000, check_e12f1ac97a7b_63 50000000, check_e12f1ac97a7b_63 50000001) =
    (false, true, true, false) := by decide

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文
第二十二条　违反本条例第九条第一款规定，实施经营性拼装活动的，由县级以上人民政府市场监督管理部门依照《中华人民共和国产品质量法》、《中华人民共和国认证认可条例》的有关规定处罚。
违反本条例第九条第二款规定，实施经营性非法改装活动的，由县级以上人民政府市场监督管理部门责令改正，处五百元以上二千元以下罚款；有违法所得的，并处没收违法所得。
违反本条例第九条第三款规定的，由县级以上人民政府公安机关交通管理部门按照下列规定处理：
（一）驾驶拼装的电动自行车上道路行驶的，收缴拼装的电动自行车；
（二）驾驶非法改装的电动自行车上道路行驶的，责令限期恢复原状，处五十元罚款；逾期未恢复原状的，可以扣留非法改装的电动自行车。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_f06651661462_22 := inBand 50000 200000
theorem rule_f06651661462_22 (fen : Nat) :
    check_f06651661462_22 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f06651661462_22 49999, check_f06651661462_22 50000, check_f06651661462_22 200000, check_f06651661462_22 200001) =
    (false, true, true, false) := by decide

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文
第二十七条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_f06651661462_27 := reached 20260301
theorem rule_f06651661462_27 (d : Nat) (h : check_f06651661462_27 d) (later : Nat) (le : d ≤ later) :
    check_f06651661462_27 later := reached_later h le
example : ¬ check_f06651661462_27 20260228 ∧ check_f06651661462_27 20260301 := by
  unfold check_f06651661462_27 reached
  decide

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文
第三十六条　调解组织收到当事人调解申请的，应当在三个工作日内决定是否受理，法律法规另有规定的除外；决定受理的，及时答复当事人；不予受理的，应当书面通知当事人并说明理由。
调解组织应当自受理申请之日起三十日内调解终结，法律法规另有规定的除外。
工作日数余量 · 「三个工作日内」
-/
def check_0c592052d1b8_36 := remaining .workday 3
theorem rule_0c592052d1b8_36 (used : Nat) :
    (∃ r : Int, check_0c592052d1b8_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_0c592052d1b8_36 .workday 2, check_0c592052d1b8_36 .workday 3, check_0c592052d1b8_36 .workday 4, check_0c592052d1b8_36 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文
第五十四条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_0c592052d1b8_54 := reached 20210701
theorem rule_0c592052d1b8_54 (d : Nat) (h : check_0c592052d1b8_54 d) (later : Nat) (le : d ≤ later) :
    check_0c592052d1b8_54 later := reached_later h le
example : ¬ check_0c592052d1b8_54 20210630 ∧ check_0c592052d1b8_54 20210701 := by
  unfold check_0c592052d1b8_54 reached
  decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第十九条　新设探矿权有下列情形之一的，地质矿产主管部门应当采取招标、拍卖、挂牌的方式实施行政许可：
（一）国家出资勘查并已探明可供进一步勘查的矿产地；
（二）探矿权灭失的矿产地；
（三）国家和本省矿产资源规划划定的勘查区块；
（四）国务院和省人民政府地质矿产主管部门规定的其他情形。
任一情形 · 「新设探矿权有下列情形之一的，地质矿产主管部门应当采取招标、拍卖、挂牌的方式实施行政许可：」
-/
def check_bf45389dc0e3_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bf45389dc0e3_19 (x1 x2 x3 x4 : Bool) :
    check_bf45389dc0e3_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bf45389dc0e3_19, and_assoc]
example : (check_bf45389dc0e3_19 false false false false, check_bf45389dc0e3_19 false false false true, check_bf45389dc0e3_19 true false false false) =
    (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第二十条　新设采矿权有下列情形之一的，地质矿产主管部门应当采取招标、拍卖、挂牌的方式实施行政许可：
（一）国家出资勘查并已探明可供开采的矿产地；
（二）采矿权灭失的矿产地；
（三）探矿权灭失的可供开采的矿产地；
（四）地质矿产主管部门规定无需勘查即可直接开采的矿产；
（五）国务院和省人民政府地质矿产主管部门规定的其他情形。
任一情形 · 「新设采矿权有下列情形之一的，地质矿产主管部门应当采取招标、拍卖、挂牌的方式实施行政许可：」
-/
def check_bf45389dc0e3_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bf45389dc0e3_20 (x1 x2 x3 x4 x5 : Bool) :
    check_bf45389dc0e3_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bf45389dc0e3_20, and_assoc]
example : (check_bf45389dc0e3_20 false false false false false, check_bf45389dc0e3_20 false false false false true, check_bf45389dc0e3_20 true false false false false) =
    (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第二十一条　符合本条例第十九条、第二十条规定的范围，有下列情形之一的，地质矿产主管部门应当以招标的方式实施行政许可：
（一）共伴生组分多、综合利用技术水平要求高的矿产地；
（二）根据法律、法规规定，可以新设探矿权、采矿权的环境敏感地区和未达到国家规定的环境质量标准的地区；
（三）矿产资源规划规定的其他情形。
任一情形 · 「符合本条例第十九条、第二十条规定的范围，有下列情形之一的，地质矿产主管部门应当以招标的方式实施行政许可：」
-/
def check_bf45389dc0e3_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bf45389dc0e3_21 (x1 x2 x3 : Bool) :
    check_bf45389dc0e3_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bf45389dc0e3_21, and_assoc]
example : (check_bf45389dc0e3_21 false false false, check_bf45389dc0e3_21 false false true, check_bf45389dc0e3_21 true false false) =
    (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第二十二条　符合本条例第十九条、第二十条规定的范围，有下列情形之一的，地质矿产主管部门应当以拍卖的方式实施行政许可：
（一）勘查已达到普查以上程度的金属矿产地；
（二）勘查、开采已探明储量规模达到中型以上的金属矿产地；
（三）开采技术要求低、市场条件较好且投资者竞买意向集中的矿产资源；
（四）矿产资源规划规定的其他情形。
任一情形 · 「符合本条例第十九条、第二十条规定的范围，有下列情形之一的，地质矿产主管部门应当以拍卖的方式实施行政许可：」
-/
def check_bf45389dc0e3_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bf45389dc0e3_22 (x1 x2 x3 x4 : Bool) :
    check_bf45389dc0e3_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bf45389dc0e3_22, and_assoc]
example : (check_bf45389dc0e3_22 false false false false, check_bf45389dc0e3_22 false false false true, check_bf45389dc0e3_22 true false false false) =
    (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第二十七条　评标委员会完成资格审查和评标后，应当向地质矿产主管部门提出书面评标报告，并推荐合格的中标候选人。地质矿产主管部门应当在十五日内确定中标人，也可以委托评标委员会直接确定中标人。有效投标不足三个使得投标明显缺乏竞争或者所有投标均未能在实质性要求和条件方面响应招标文件的，评标委员会应当否决所有投标。
中标结果应当通知所有投标人，并向社会公示。
日数余量 · 「十五日内」
-/
def check_bf45389dc0e3_27 := remaining .day 15
theorem rule_bf45389dc0e3_27 (used : Nat) :
    (∃ r : Int, check_bf45389dc0e3_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bf45389dc0e3_27 .day 14, check_bf45389dc0e3_27 .day 15, check_bf45389dc0e3_27 .day 16, check_bf45389dc0e3_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第三十三条　新设探矿权、采矿权有下列情形之一的，省人民政府地质矿产主管部门可以采取协议的方式实施行政许可：
（一）国务院批准的重点矿产资源开发项目和为国务院批准的重点建设项目提供配套资源的矿产地；
（二）为列入国家专项的老矿山（危机矿山）寻找接替资源的找矿项目；
（三）省人民政府批准的储量规模为大中型的矿产资源开发项目；
（四）已设采矿权需要整合或者利用原有生产系统扩大勘查、开采范围的毗邻区域；
（五）已设探矿权需要整合或者因整体勘查扩大勘查范围涉及周边零星资源的。
任一情形 · 「新设探矿权、采矿权有下列情形之一的，省人民政府地质矿产主管部门可以采取协议的方式实施行政许可：」
-/
def check_bf45389dc0e3_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_bf45389dc0e3_33 (x1 x2 x3 x4 x5 : Bool) :
    check_bf45389dc0e3_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_bf45389dc0e3_33, and_assoc]
example : (check_bf45389dc0e3_33 false false false false false, check_bf45389dc0e3_33 false false false false true, check_bf45389dc0e3_33 true false false false false) =
    (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第三十四条　采取协议方式实施行政许可的，探矿权、采矿权申请人应当向省人民政府地质矿产主管部门提出有关申请，由省人民政府地质矿产主管部门集体决定。
省人民政府地质矿产主管部门作出批准决定前，应当进行资格审查，并通过国家规定的公示公开系统进行为期不得少于七个工作日的公示。
对符合条件，并经公示无异议或者异议不成立的，省人民政府地质矿产主管部门应当在二十个工作日内出具批准文件。不予批准的，应当书面说明理由。
工作日数余量 · 「二十个工作日内」
-/
def check_bf45389dc0e3_34 := remaining .workday 20
theorem rule_bf45389dc0e3_34 (used : Nat) :
    (∃ r : Int, check_bf45389dc0e3_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bf45389dc0e3_34 .workday 19, check_bf45389dc0e3_34 .workday 20, check_bf45389dc0e3_34 .workday 21, check_bf45389dc0e3_34 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第三十五条　新设探矿权、采矿权有下列情形之一的，省人民政府地质矿产主管部门可以采取申请在先的方式实施行政许可：
（一）国家和省财政全额出资的勘查项目的探矿权；
（二）探矿权人依法申请其勘查区块范围内的采矿权。
任一情形 · 「新设探矿权、采矿权有下列情形之一的，省人民政府地质矿产主管部门可以采取申请在先的方式实施行政许可：」
-/
def check_bf45389dc0e3_35 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_bf45389dc0e3_35 (x1 x2 : Bool) :
    check_bf45389dc0e3_35 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_bf45389dc0e3_35]
example : (check_bf45389dc0e3_35 false false, check_bf45389dc0e3_35 false true, check_bf45389dc0e3_35 true false) =
    (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第三十七条　省人民政府地质矿产主管部门应当自收到申请之日起二十八个工作日内，作出准予登记或者不予登记的书面决定，并通知申请人。
准予登记的，申请人应当自收到通知之日起三十日内，依照国家规定缴纳探矿权使用费、国家出资勘查形成的探矿权价款，领取勘查许可证，成为探矿权人。不予登记的，省人民政府地质矿产主管部门应当说明理由。
工作日数余量 · 「自收到申请之日起二十八个工作日内」
-/
def check_bf45389dc0e3_37 := remaining .workday 28
theorem rule_bf45389dc0e3_37 (used : Nat) :
    (∃ r : Int, check_bf45389dc0e3_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 28 :=
  remaining_iff .workday 28 used
example : (check_bf45389dc0e3_37 .workday 27, check_bf45389dc0e3_37 .workday 28, check_bf45389dc0e3_37 .workday 29, check_bf45389dc0e3_37 .day 28) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第四十五条　在勘查许可证有效期内有下列情形之一的，探矿权人应当依法向省人民政府地质矿产主管部门申请办理勘查许可证变更登记：
（一）扩大或者缩小勘查区块范围的；
（二）改变勘查工作对象的；
（三）经依法批准转让探矿权的；
（四）探矿权人变更名称或者地址的。
任一情形 · 「在勘查许可证有效期内有下列情形之一的，探矿权人应当依法向省人民政府地质矿产主管部门申请办理勘查许可证变更登记：」
-/
def check_bf45389dc0e3_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bf45389dc0e3_45 (x1 x2 x3 x4 : Bool) :
    check_bf45389dc0e3_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bf45389dc0e3_45, and_assoc]
example : (check_bf45389dc0e3_45 false false false false, check_bf45389dc0e3_45 false false false true, check_bf45389dc0e3_45 true false false false) =
    (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第四十八条　有下列情形之一的，探矿权人应当自发生之日起二十日内向省人民政府地质矿产主管部门申请办理勘查许可证注销登记：
（一）勘查许可证有效期届满，不办理延续登记或者不申请保留探矿权的；
（二）已依法取得采矿权的；
（三）国家和省财政全额出资已完成勘查工作或者项目终止的；
（四）因故需要撤销勘查项目的。
任一情形 · 「有下列情形之一的，探矿权人应当自发生之日起二十日内向省人民政府地质矿产主管部门申请办理勘查许可证注销登记：」
-/
def check_bf45389dc0e3_48 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bf45389dc0e3_48 (x1 x2 x3 x4 : Bool) :
    check_bf45389dc0e3_48 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bf45389dc0e3_48, and_assoc]
example : (check_bf45389dc0e3_48 false false false false, check_bf45389dc0e3_48 false false false true, check_bf45389dc0e3_48 true false false false) =
    (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第四十九条　地质矿产主管部门在颁发采矿许可证后，应当通知矿区范围所在地的县级人民政府。县级人民政府应当自收到通知之日起九十日内，对矿区范围予以公告，并可以根据采矿权人的申请，组织埋设界桩或者设置地面标志。
采矿权人取得采矿许可证后，应当按照省人民政府地质矿产主管部门规定，在矿区主要入口处设置采矿权标识牌。
禁止任何单位和个人破坏或者擅自移动矿区范围界桩或者地面标志。
日数余量 · 「自收到通知之日起九十日内」
-/
def check_bf45389dc0e3_49 := remaining .day 90
theorem rule_bf45389dc0e3_49 (used : Nat) :
    (∃ r : Int, check_bf45389dc0e3_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_bf45389dc0e3_49 .day 89, check_bf45389dc0e3_49 .day 90, check_bf45389dc0e3_49 .day 91, check_bf45389dc0e3_49 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第五十条　采矿权人领取采矿许可证后，中型以上矿山在两年内，小型矿山在一年内，应当进行建设或者生产。逾期不进行建设或者生产的，原颁发采矿许可证的地质矿产主管部门有权收回采矿许可证；因特殊情况需要延期建设或者生产的，可以在期满三十日前向地质矿产主管部门提出延期申请。地质矿产主管部门应当自收到延期申请之日起二十日内，作出准予延期或者不予延期的决定。
采矿权人应当按照采矿许可证规定的开采范围和期限从事开采活动，不得越界、越层开采。
禁止任何单位和个人进入他人依法划定的矿区范围内采矿。
日数余量 · 「自收到延期申请之日起二十日内」
-/
def check_bf45389dc0e3_50 := remaining .day 20
theorem rule_bf45389dc0e3_50 (used : Nat) :
    (∃ r : Int, check_bf45389dc0e3_50 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bf45389dc0e3_50 .day 19, check_bf45389dc0e3_50 .day 20, check_bf45389dc0e3_50 .day 21, check_bf45389dc0e3_50 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第五十四条　采矿许可证有效期限按照矿山建设规模确定：
（一）大型以上的最长三十年；
（二）中型的最长二十年；
（三）小型的最长十年。
采矿许可证有效期满，需要继续采矿的，采矿权人应当在采矿许可证有效期届满的三十日前，向原颁发采矿许可证的地质矿产主管部门提出申请。
地质矿产主管部门应当自受理延续申请之日起二十八个工作日内作出准予延续或者不予延续的决定。准予延续的，延续期限从采矿许可证有效期届满次日起计算。
因自然灾害等原因，致使采矿权不能按期延续的，提供相关证明文件后，经原颁发采矿许可证的地质矿产主管部门审核同意，准予延续。
工作日数余量 · 「自受理延续申请之日起二十八个工作日内」
-/
def check_bf45389dc0e3_54 := remaining .workday 28
theorem rule_bf45389dc0e3_54 (used : Nat) :
    (∃ r : Int, check_bf45389dc0e3_54 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 28 :=
  remaining_iff .workday 28 used
example : (check_bf45389dc0e3_54 .workday 27, check_bf45389dc0e3_54 .workday 28, check_bf45389dc0e3_54 .workday 29, check_bf45389dc0e3_54 .day 28) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第五十五条　在采矿许可证有效期内有下列情形之一的，采矿权人应当依法向有审批登记权限的地质矿产主管部门申请办理采矿许可证变更登记：
（一）变更矿区范围的；
（二）变更主要开采矿种的；
（三）变更开采方式的；
（四）变更开采规模的；
（五）经依法批准转让采矿权的；
（六）采矿权人变更名称的。
任一情形 · 「在采矿许可证有效期内有下列情形之一的，采矿权人应当依法向有审批登记权限的地质矿产主管部门申请办理采矿许可证变更登记：」
-/
def check_bf45389dc0e3_55 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_bf45389dc0e3_55 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_bf45389dc0e3_55 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_bf45389dc0e3_55, and_assoc]
example : (check_bf45389dc0e3_55 false false false false false false, check_bf45389dc0e3_55 false false false false false true, check_bf45389dc0e3_55 true false false false false false) =
    (false, true, true) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第五十六条　采矿权人在采矿许可证有效期内或者有效期届满，停办、关闭矿山的，应当自决定停办或者关闭矿山之日起三十日内，持下列资料到原颁发采矿许可证的地质矿产主管部门申请采矿许可证注销登记：
（一）矿山闭坑报告；
（二）停办或者关闭矿山前采掘工程进行情况及安全隐患的说明；
（三）尾矿处理、污染治理、水土保持等环境保护情况；
（四）矿山地质环境恢复治理验收合格批复、土地复垦验收合格确认书。
日数余量 · 「自决定停办或者关闭矿山之日起三十日内」
-/
def check_bf45389dc0e3_56 := remaining .day 30
theorem rule_bf45389dc0e3_56 (used : Nat) :
    (∃ r : Int, check_bf45389dc0e3_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bf45389dc0e3_56 .day 29, check_bf45389dc0e3_56 .day 30, check_bf45389dc0e3_56 .day 31, check_bf45389dc0e3_56 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第七十一条　违反本条例有关矿产资源勘查活动规定的，由县级以上人民政府地质矿产主管部门依照下列规定予以处罚：
（一）未取得勘查许可证擅自进行勘查活动、超越批准的勘查区块范围进行勘查活动的，责令停止违法行为，予以警告，可以并处一万元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款。
（二）未完成最低勘查投入的，责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款；情节严重的，由原发证机关吊销勘查许可证。
（三）应当办理勘查许可证变更登记或者注销登记而未办理的，责令限期改正；逾期不改正的，由原发证机关吊销勘查许可证。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_bf45389dc0e3_71 := inBand 5000000 10000000
theorem rule_bf45389dc0e3_71 (fen : Nat) :
    check_bf45389dc0e3_71 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bf45389dc0e3_71 4999999, check_bf45389dc0e3_71 5000000, check_bf45389dc0e3_71 10000000, check_bf45389dc0e3_71 10000001) =
    (false, true, true, false) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第七十六条　违反本条例，开采矿产资源造成矿山地质环境破坏未进行恢复治理或者治理未达到规定标准的，由县级以上人民政府地质矿产主管部门责令限期治理；逾期不治理，经催告仍不治理或者治理仍未达到规定标准的，处十万元以上三十万元以下的罚款，并由县级以上人民政府地质矿产主管部门会同同级环保部门组织治理，恢复治理费用由采矿权人全额承担。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_bf45389dc0e3_76 := inBand 10000000 30000000
theorem rule_bf45389dc0e3_76 (fen : Nat) :
    check_bf45389dc0e3_76 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_bf45389dc0e3_76 9999999, check_bf45389dc0e3_76 10000000, check_bf45389dc0e3_76 30000000, check_bf45389dc0e3_76 30000001) =
    (false, true, true, false) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第七十七条　违反本条例，探矿权、采矿权人未按照国家有关规定报送勘查储量报告、矿产资源储量年报和矿山地质环境保护与恢复治理统计年报或者弄虚作假的，由县级以上人民政府地质矿产主管部门责令限期改正，予以警告；逾期不改正的，处一万元以上五万元以下的罚款;情节严重的，由原发证机关吊销采矿许可证。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_bf45389dc0e3_77 := inBand 1000000 5000000
theorem rule_bf45389dc0e3_77 (fen : Nat) :
    check_bf45389dc0e3_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_bf45389dc0e3_77 999999, check_bf45389dc0e3_77 1000000, check_bf45389dc0e3_77 5000000, check_bf45389dc0e3_77 5000001) =
    (false, true, true, false) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第七十八条　负责矿产资源勘查、开采监督管理工作的国家工作人员和其他有关国家工作人员有下列行为之一的，依法给以处分：
（一）违法办理勘查许可证、采矿许可证的；
（二）对违法行为不依法予以制止、处罚的；
（三）以投资、入股等方式从事或者参与矿产资源勘查、开采经营活动的；
（四）其他徇私舞弊、滥用职权或者玩忽职守的行为。
任一情形 · 「负责矿产资源勘查、开采监督管理工作的国家工作人员和其他有关国家工作人员有下列行为之一的，依法给以处分：」
-/
def check_bf45389dc0e3_78 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bf45389dc0e3_78 (x1 x2 x3 x4 : Bool) :
    check_bf45389dc0e3_78 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bf45389dc0e3_78, and_assoc]
example : (check_bf45389dc0e3_78 false false false false, check_bf45389dc0e3_78 false false false true, check_bf45389dc0e3_78 true false false false) =
    (false, true, true) := by decide

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文
第二十二条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_d885dd701812_22 := reached 20221001
theorem rule_d885dd701812_22 (d : Nat) (h : check_d885dd701812_22 d) (later : Nat) (le : d ≤ later) :
    check_d885dd701812_22 later := reached_later h le
example : ¬ check_d885dd701812_22 20220930 ∧ check_d885dd701812_22 20221001 := by
  unfold check_d885dd701812_22 reached
  decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第四十七条　社区戒毒人员和社区康复人员，应当自收到责令社区戒毒、社区康复决定书之日起二日内到社区戒毒、社区康复执行地乡镇人民政府、街道办事处报到，签订社区戒毒、社区康复协议；路途较远、交通不便的，最迟应当在十五日内报到。
变更执行地的，社区戒毒、社区康复人员应当自收到变更执行地通知之日起二日内到变更后的乡镇人民政府、街道办事处报到；路途较远、交通不便的，最迟应当在十五日内报到。
日数余量 · 「自收到责令社区戒毒、社区康复决定书之日起二日内」
-/
def check_e7b1b9dea823_47 := remaining .day 2
theorem rule_e7b1b9dea823_47 (used : Nat) :
    (∃ r : Int, check_e7b1b9dea823_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_e7b1b9dea823_47 .day 1, check_e7b1b9dea823_47 .day 2, check_e7b1b9dea823_47 .day 3, check_e7b1b9dea823_47 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第五十九条　各级人民政府和有关部门违反本条例规定，有下列行为之一的，按照管理权限，由同级禁毒委员会或者上级机关、主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未在期限内完成重点整治地区的整治工作目标的；
（二）未对举报人的身份信息予以保密，造成严重后果的；
（三）未依法对戒毒人员身份信息予以保密，造成严重后果的；
（四）未按照规定建立或者落实禁毒工作责任制，导致发生制造毒品、非法生产制毒物品、非法种植毒品原植物、聚众吸食毒品、吸毒人员严重肇事肇祸等违法犯罪案件的；
（五）违反规定提前解除强制隔离戒毒，或者未在规定时间内对提前解除强制隔离戒毒或者延长强制隔离戒毒期限的申请作出决定的；
（六）其他未依法履行禁毒工作职责的。
任一情形 · 「各级人民政府和有关部门违反本条例规定，有下列行为之一的，按照管理权限，由同级禁毒委员会或者上级机关、主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_e7b1b9dea823_59 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e7b1b9dea823_59 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e7b1b9dea823_59 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e7b1b9dea823_59, and_assoc]
example : (check_e7b1b9dea823_59 false false false false false false, check_e7b1b9dea823_59 false false false false false true, check_e7b1b9dea823_59 true false false false false false) =
    (false, true, true) := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第六十条　违反本条例第二十一条第一款、第二款规定，药品零售企业发现含麻黄碱类复方制剂异常销售情形，未及时报告的，由食品药品监督管理部门予以警告；违法购销麻黄素单方制剂的，由县级以上食品药品监督管理部门给予警告，责令限期改正，可以处一万元以上三万元以下罚款。
违反本条例第二十一条第二款规定，医疗机构未按照规定使用麻黄素单方制剂或者违反规定销售麻黄素单方制剂的，由卫生部门予以警告，可以处一万元以上五万元以下罚款。
违反本条例第二十一条第三款规定，药品生产、批发企业发现含麻黄碱类复方制剂被用于非法目的，未立即停止销售并向相关部门报告的，由食品药品监督管理部门处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_e7b1b9dea823_60 := inBand 1000000 3000000
theorem rule_e7b1b9dea823_60 (fen : Nat) :
    check_e7b1b9dea823_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_e7b1b9dea823_60 999999, check_e7b1b9dea823_60 1000000, check_e7b1b9dea823_60 3000000, check_e7b1b9dea823_60 3000001) =
    (false, true, true, false) := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第六十一条　娱乐场所和经营服务场所未按照本条例第二十四条规定建立和落实禁毒管理制度的，由公安机关责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
违反本条例第二十四条规定，致使娱乐场所内发生毒品违法行为的，由公安机关没收违法所得和非法财物，责令停业整顿三个月至六个月；情节严重的，由原发证机关依法吊销经营许可证，对直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款。
娱乐场所因违反本条例规定，被吊销或者撤销娱乐经营许可证的，自被吊销或者撤销之日起，其法定代表人、负责人五年内不得担任娱乐场所的法定代表人、负责人。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e7b1b9dea823_61 := inBand 200000 1000000
theorem rule_e7b1b9dea823_61 (fen : Nat) :
    check_e7b1b9dea823_61 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e7b1b9dea823_61 199999, check_e7b1b9dea823_61 200000, check_e7b1b9dea823_61 1000000, check_e7b1b9dea823_61 1000001) =
    (false, true, true, false) := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第六十二条　物流企业违反本条例第二十五条规定，未建立健全或者未严格执行禁毒管理制度的，由公安机关责令限期改正；逾期不改正，导致承运毒品的，由公安机关处一万元以上五万元以下罚款。
邮政、快递企业违反本条例第二十五条规定，未建立健全或者未严格执行禁毒管理制度的，由邮政管理部门责令限期改正；导致收寄毒品的，对邮政企业直接负责的主管人员和其他直接责任人员给予处分；对快递企业，邮政管理部门可以责令停业整顿，情节严重的，可以依法吊销其快递业务经营许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e7b1b9dea823_62 := inBand 1000000 5000000
theorem rule_e7b1b9dea823_62 (fen : Nat) :
    check_e7b1b9dea823_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e7b1b9dea823_62 999999, check_e7b1b9dea823_62 1000000, check_e7b1b9dea823_62 5000000, check_e7b1b9dea823_62 5000001) =
    (false, true, true, false) := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第六十三条　违反本条例第二十九条规定，明知或者应当明知是吸毒人员仍向其提供吸食、注射毒品用具的，由公安机关处一千元以上三千元以下罚款。经营者发现吸毒人员购买相关用品用于制作吸食、注射毒品用具，未及时向公安机关报告并发生了吸毒违法行为的，由公安机关对经营者予以警告；警告后不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_e7b1b9dea823_63 := inBand 100000 300000
theorem rule_e7b1b9dea823_63 (fen : Nat) :
    check_e7b1b9dea823_63 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_e7b1b9dea823_63 99999, check_e7b1b9dea823_63 100000, check_e7b1b9dea823_63 300000, check_e7b1b9dea823_63 300001) =
    (false, true, true, false) := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第六十四条　违反本条例第三十条第一款、第二款规定的，由公安机关予以警告，没收违法所得，对单位处一万元以上五万元以下罚款，对个人处二千元以上一万元以下罚款；情节严重的，对单位处五万元以上二十万元以下罚款，对个人处一万元以上五万元以下罚款，对互联网信息服务提供者可以责令停业整顿。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_e7b1b9dea823_64 := inBand 200000 1000000
theorem rule_e7b1b9dea823_64 (fen : Nat) :
    check_e7b1b9dea823_64 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_e7b1b9dea823_64 199999, check_e7b1b9dea823_64 200000, check_e7b1b9dea823_64 1000000, check_e7b1b9dea823_64 1000001) =
    (false, true, true, false) := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第六十五条　违反本条例第三十五条第三款规定，交通运输企业及相关单位未建立客运、货运驾驶人员吸毒筛查机制的，由相关部门责令限期改正，逾期不改正的，处五千元以上二万元以下罚款；交通运输企业及相关单位发现驾驶人员有吸毒行为，未责令其停止驾驶并向相关部门报告的，由相关部门处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_e7b1b9dea823_65 := inBand 500000 2000000
theorem rule_e7b1b9dea823_65 (fen : Nat) :
    check_e7b1b9dea823_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_e7b1b9dea823_65 499999, check_e7b1b9dea823_65 500000, check_e7b1b9dea823_65 2000000, check_e7b1b9dea823_65 2000001) =
    (false, true, true, false) := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第六十八条　本条例自2018年9月1日起施行。
施行日 · 「本条例自2018年9月1日起施行。」
-/
def check_e7b1b9dea823_68 := reached 20180901
theorem rule_e7b1b9dea823_68 (d : Nat) (h : check_e7b1b9dea823_68 d) (later : Nat) (le : d ≤ later) :
    check_e7b1b9dea823_68 later := reached_later h le
example : ¬ check_e7b1b9dea823_68 20180831 ∧ check_e7b1b9dea823_68 20180901 := by
  unfold check_e7b1b9dea823_68 reached
  decide

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文
第三十五条　有下列情形之一的，由各级人民政府、科学技术协会或者有关单位给予表彰、奖励：
（一）认真执行、宣传科普法律法规成绩显著的；
（二）积极普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神，成绩显著的；
（三）为发展科普事业捐赠财产或者投资，有突出贡献的；
（四）科普著作、科普成果等产生重大社会效益的；
（五）在科普工作中做出显著成绩的其他情形。
任一情形 · 「有下列情形之一的，由各级人民政府、科学技术协会或者有关单位给予表彰、奖励：」
-/
def check_3e9b7ef3c1a1_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3e9b7ef3c1a1_35 (x1 x2 x3 x4 x5 : Bool) :
    check_3e9b7ef3c1a1_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3e9b7ef3c1a1_35, and_assoc]
example : (check_3e9b7ef3c1a1_35 false false false false false, check_3e9b7ef3c1a1_35 false false false false true, check_3e9b7ef3c1a1_35 true false false false false) =
    (false, true, true) := by decide

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文
第六十四条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_c0971a342a03_64 := reached 20240101
theorem rule_c0971a342a03_64 (d : Nat) (h : check_c0971a342a03_64 d) (later : Nat) (le : d ≤ later) :
    check_c0971a342a03_64 later := reached_later h le
example : ¬ check_c0971a342a03_64 20231231 ∧ check_c0971a342a03_64 20240101 := by
  unfold check_c0971a342a03_64 reached
  decide

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文
第三十三条　本条例自2026年10月1日起施行。
施行日 · 「本条例自2026年10月1日起施行。」
-/
def check_1732def05704_33 := reached 20261001
theorem rule_1732def05704_33 (d : Nat) (h : check_1732def05704_33 d) (later : Nat) (le : d ≤ later) :
    check_1732def05704_33 later := reached_later h le
example : ¬ check_1732def05704_33 20260930 ∧ check_1732def05704_33 20261001 := by
  unfold check_1732def05704_33 reached
  decide

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文
第三十一条　作为统计调查对象的国家机关、企业事业单位或者其他组织有下列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以予以通报；其负有责任的领导人员和直接责任人员属于公职人员的，由任免机关、单位或者监察机关依法给予处分：
（一）拒绝提供统计资料或者经催报后仍未按时提供统计资料的；
（二）提供不真实或者不完整的统计资料的；
（三）拒绝答复或者不如实答复统计检查查询书的；
（四）拒绝、阻碍统计调查、统计检查的；
（五）转移、隐匿、篡改、毁弃或者拒绝提供原始记录和凭证、统计台账、统计调查表及其他相关证明和资料的。
企业事业单位或者其他组织有前款所列行为之一的，可以并处十万元以下罚款；情节严重的，并处十万元以上五十万元以下罚款。
个体工商户有本条第一款所列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以并处一万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a56f8a6a5c0d_31 := inBand 10000000 50000000
theorem rule_a56f8a6a5c0d_31 (fen : Nat) :
    check_a56f8a6a5c0d_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a56f8a6a5c0d_31 9999999, check_a56f8a6a5c0d_31 10000000, check_a56f8a6a5c0d_31 50000000, check_a56f8a6a5c0d_31 50000001) =
    (false, true, true, false) := by decide

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文
第十五条　劳动保障行政部门应当对申请人提交的申请材料进行审查，并自受理之日起二十个工作日内作出行政许可决定。同意设立的，应当自作出决定之日起十个工作日内向申请人颁发许可证，明确考核鉴定的职业、等级等事项；不同意设立的，应当在书面决定中向申请人说明理由，并告知申请人享有依法申请行政复议或者提起行政诉讼的权利。
劳动保障行政部门在作出行政许可决定前，可以组织有关专家进行评审。评审工作应当在二十个工作日内完成，所需时间不计算在前款规定的期限内。劳动保障行政部门应当在专家选定后的三个工作日内，将评审所需时间书面告知申请人。申请人不承担评审所需费用。
工作日数余量 · 「自受理之日起二十个工作日内」
-/
def check_1ca409835cf5_15 := remaining .workday 20
theorem rule_1ca409835cf5_15 (used : Nat) :
    (∃ r : Int, check_1ca409835cf5_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_1ca409835cf5_15 .workday 19, check_1ca409835cf5_15 .workday 20, check_1ca409835cf5_15 .workday 21, check_1ca409835cf5_15 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文
第三十八条　考核鉴定结束后，考核鉴定机构应当向参加考核鉴定的人员出具加盖本机构印章的考核鉴定成绩通知书，并妥善保存参加考核鉴定人员的理论知识考试卷、操作技能考核评分表、考场记录等材料。考评人员应当在有关评分材料上签名。
参加考核鉴定的人员对考核鉴定成绩有异议的，可以向考核鉴定机构提出。考核鉴定机构应当在七个工作日内进行复核，并将复核结果书面通知申请人。参加考核鉴定的人员对复核结果仍有异议的，可以向劳动保障行政部门投诉。
工作日数余量 · 「七个工作日内」
-/
def check_1ca409835cf5_38 := remaining .workday 7
theorem rule_1ca409835cf5_38 (used : Nat) :
    (∃ r : Int, check_1ca409835cf5_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_1ca409835cf5_38 .workday 6, check_1ca409835cf5_38 .workday 7, check_1ca409835cf5_38 .workday 8, check_1ca409835cf5_38 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文
第四十九条　考核鉴定机构涂改、倒卖、出租、出借或者以其他形式非法转让许可证的，由发证机关吊销许可证，处一万元以上五万元以下罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_1ca409835cf5_49 := inBand 1000000 5000000
theorem rule_1ca409835cf5_49 (fen : Nat) :
    check_1ca409835cf5_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_1ca409835cf5_49 999999, check_1ca409835cf5_49 1000000, check_1ca409835cf5_49 5000000, check_1ca409835cf5_49 5000001) =
    (false, true, true, false) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文
第十一条　新设立股份合作企业的，必须具备下列条件：
(一)有三人以上作为发起人；
(二)注册资本不得少于五万元；
(三)有固定的生产经营场所和必要的生产经营条件；
(四)有股份合作企业章程。
全部条件 · 「新设立股份合作企业的，必须具备下列条件：」
-/
def check_05dc7d1961b0_11 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_05dc7d1961b0_11 (x1 x2 x3 x4 : Bool) :
    check_05dc7d1961b0_11 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_05dc7d1961b0_11, and_assoc]
example : (check_05dc7d1961b0_11 true true true true, check_05dc7d1961b0_11 true true true false, check_05dc7d1961b0_11 false true true true) =
    (true, false, false) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文
第四十八条　股份合作企业有下列行为之一的，由工商行政管理机关依照企业登记法律、法规规定给予处罚：
(一)登记中隐瞒真实情况或者未经核准登记注册擅自开业的；
(二)不按规定办理变更登记、违反核准登记事项或者超越核准登记的经营范围从事经营活动的；
(三)利用分立、合并、终止和清算等行为抽逃资金、隐匿和私分财产，逃避债务的。
任一情形 · 「股份合作企业有下列行为之一的，由工商行政管理机关依照企业登记法律、法规规定给予处罚：」
-/
def check_05dc7d1961b0_48 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_05dc7d1961b0_48 (x1 x2 x3 : Bool) :
    check_05dc7d1961b0_48 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_05dc7d1961b0_48, and_assoc]
example : (check_05dc7d1961b0_48 false false false, check_05dc7d1961b0_48 false false true, check_05dc7d1961b0_48 true false false) =
    (false, true, true) := by decide

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文
第十六条　设区的市、县级人民政府在自然资源管理工作中，有下列行为之一的，由有权机关追究其主要领导人员和其他负有责任的领导人员的责任：
（一）自然资源管理秩序混乱，造成恶劣影响或者其他严重后果；
（二）发生自然资源违法案件造成严重后果；
（三）对严重违反自然资源管理规定行为不制止、不组织查处；
（四）对严重违反自然资源管理规定行为隐瞒不报、压案不查。
任一情形 · 「设区的市、县级人民政府在自然资源管理工作中，有下列行为之一的，由有权机关追究其主要领导人员和其他负有责任的领导人员的责任：」
-/
def check_b5ac868be2cc_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b5ac868be2cc_16 (x1 x2 x3 x4 : Bool) :
    check_b5ac868be2cc_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b5ac868be2cc_16, and_assoc]
example : (check_b5ac868be2cc_16 false false false false, check_b5ac868be2cc_16 false false false true, check_b5ac868be2cc_16 true false false false) =
    (false, true, true) := by decide

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文
第四条　对有下列情形之一的单位或者个人，血防区人民政府、有关部门应当给予表彰、奖励：
（一）防治血吸虫病效果显著的；
（二）血防科研工作取得显著成绩的；
（三）在血防区从事血防工作满十五年的；
（四）在非血防区发现疫情并证实为新血防区的；
（五）其他需要给予表彰、奖励的情形。
任一情形 · 「对有下列情形之一的单位或者个人，血防区人民政府、有关部门应当给予表彰、奖励：」
-/
def check_aa4bd11ffd86_4 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_aa4bd11ffd86_4 (x1 x2 x3 x4 x5 : Bool) :
    check_aa4bd11ffd86_4 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_aa4bd11ffd86_4, and_assoc]
example : (check_aa4bd11ffd86_4 false false false false false, check_aa4bd11ffd86_4 false false false false true, check_aa4bd11ffd86_4 true false false false false) =
    (false, true, true) := by decide

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文
第十三条　行政执法监督机构应当加强对行政检查计划的备案审查。行政执法机关应当在每年三月底前将年度行政检查计划依托行政执法监督信息平台报行政执法监督机构备案，联合实施行政检查的，由牵头组织检查的行政执法机关负责报备。行政检查计划需要调整的，应当自调整之日起三十日内报备。
行政执法监督机构对报备的行政检查计划，应当就下列内容进行审查：
（一）检查事项是否超越实施主体的法定权限；
（二）检查对象是否超出明显必要范围；
（三）检查内容、检查方式是否违反法律、法规、规章及国家和省相关规定；
（四）在同一年度内对同一检查对象的检查次数是否超过本领域公布的频次上限；
（五）开展异地检查是否符合相关规定；
（六）依法应当审查的其他内容。
经审查发现行政检查计划存在前款所列问题的，行政执法监督机构应当向有关行政执法机关提出处理意见，行政执法机关应当及时纠正。
因投诉举报、上级部署或者其他原因需要实施临时性行政检查的，组织检查的行政执法机关应当在每季度末将临时性行政检查有关情况报送本级人民政府行政执法监督机构。
日数余量 · 「自调整之日起三十日内」
-/
def check_a6f93a69e05a_13 := remaining .day 30
theorem rule_a6f93a69e05a_13 (used : Nat) :
    (∃ r : Int, check_a6f93a69e05a_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a6f93a69e05a_13 .day 29, check_a6f93a69e05a_13 .day 30, check_a6f93a69e05a_13 .day 31, check_a6f93a69e05a_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文
第十四条　行政执法监督机构应当加强对行政执法机关落实扫码入企制度情况的监督。行政执法机关能够通过书面核查、信息共享、智慧监管等方式监管的，不得入企实施现场检查；开展现场检查应当落实扫码入企制度。涉及安全生产、食品药品、生态环境、公共卫生等紧急情况、需要当场实施检查的，应当及时向行政执法机关负责人报告，并在实施检查后两个工作日内在行政执法监督信息平台补录相关信息。
工作日数余量 · 「两个工作日内」
-/
def check_a6f93a69e05a_14 := remaining .workday 2
theorem rule_a6f93a69e05a_14 (used : Nat) :
    (∃ r : Int, check_a6f93a69e05a_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_a6f93a69e05a_14 .workday 1, check_a6f93a69e05a_14 .workday 2, check_a6f93a69e05a_14 .workday 3, check_a6f93a69e05a_14 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文
第十六条　行政执法监督机构可以根据工作需要，采取问卷调查、个别访谈、实地调研等方式，对行政执法机关执行法律、法规、规章情况进行评估。评估事项包括：
（一）行政执法人员对法律、法规、规章的熟悉情况；
（二）行政执法工作配套制度的建立情况；
（三）法律、法规、规章重要制度规范的实施效果；
（四）行政执法中存在的问题和改进的意见；
（五）其他需要评估的事项。
行政执法监督机构应当在评估结束后三十日内，向本级人民政府提交评估报告。
省人民政府有关部门根据工作需要，可以自行组织对法律、法规、规章执行情况的评估，评估报告报送省人民政府行政执法监督机构。
日数余量 · 「三十日内」
-/
def check_a6f93a69e05a_16 := remaining .day 30
theorem rule_a6f93a69e05a_16 (used : Nat) :
    (∃ r : Int, check_a6f93a69e05a_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a6f93a69e05a_16 .day 29, check_a6f93a69e05a_16 .day 30, check_a6f93a69e05a_16 .day 31, check_a6f93a69e05a_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文
第二十二条　行政执法监督机构发现行政执法机关有下列情形之一的，可以制发行政执法监督建议书：
（一）行政执法人员、执法装备配备等执法保障不到位；
（二）行政执法文书制作、档案管理等不规范；
（三）行政执法信息化滞后、执法数据归集共享缓慢；
（四）其他具有普遍性、倾向性、苗头性的需要提出监督建议的情形。
行政执法机关应当按照行政执法监督建议书的要求及时改进，并自收到建议书之日起六十日内向行政执法监督机构报送改进情况。
日数余量 · 「自收到建议书之日起六十日内」
-/
def check_a6f93a69e05a_22 := remaining .day 60
theorem rule_a6f93a69e05a_22 (used : Nat) :
    (∃ r : Int, check_a6f93a69e05a_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a6f93a69e05a_22 .day 59, check_a6f93a69e05a_22 .day 60, check_a6f93a69e05a_22 .day 61, check_a6f93a69e05a_22 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文
第二十三条　行政执法监督机构发现行政执法机关有下列情形之一的，可以制发行政执法监督督办函：
（一）未落实行政执法标准制度、行政执法责任追究制度等重要制度；
（二）行政执法过程中存在有案不立、压案不办、超期办案、拖延执行、推诿扯皮等行为；
（三）行政执法事项清单、行政检查计划应当报送备案而未报送；
（四）其他应当履行而未履行行政执法职责的情形。
行政执法机关应当按照行政执法监督督办函的要求及时履行职责，并自收到督办函之日起六十日内向行政执法监督机构报送纠正情况。
日数余量 · 「自收到督办函之日起六十日内」
-/
def check_a6f93a69e05a_23 := remaining .day 60
theorem rule_a6f93a69e05a_23 (used : Nat) :
    (∃ r : Int, check_a6f93a69e05a_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a6f93a69e05a_23 .day 59, check_a6f93a69e05a_23 .day 60, check_a6f93a69e05a_23 .day 61, check_a6f93a69e05a_23 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文
第二十四条　行政执法监督机构发现行政执法机关有下列情形之一的，可以制发行政执法监督意见书：
（一）行政执法主体、权限、内容、程序不合法；
（二）行政执法决定不合法或者明显不当；
（三）简单粗暴等不文明执法；
（四）其他违反法律、法规、规章的情形。
行政执法机关应当按照行政执法监督意见书的要求及时纠正，并自收到意见书之日起六十日内向行政执法监督机构报送纠正情况。
日数余量 · 「自收到意见书之日起六十日内」
-/
def check_a6f93a69e05a_24 := remaining .day 60
theorem rule_a6f93a69e05a_24 (used : Nat) :
    (∃ r : Int, check_a6f93a69e05a_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_a6f93a69e05a_24 .day 59, check_a6f93a69e05a_24 .day 60, check_a6f93a69e05a_24 .day 61, check_a6f93a69e05a_24 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文
第三十三条　本条例自2026年12月1日起施行。
施行日 · 「本条例自2026年12月1日起施行。」
-/
def check_a6f93a69e05a_33 := reached 20261201
theorem rule_a6f93a69e05a_33 (d : Nat) (h : check_a6f93a69e05a_33 d) (later : Nat) (le : d ≤ later) :
    check_a6f93a69e05a_33 later := reached_later h le
example : ¬ check_a6f93a69e05a_33 20261130 ∧ check_a6f93a69e05a_33 20261201 := by
  unfold check_a6f93a69e05a_33 reached
  decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文
第十条　生产、经营中使用计量器具不得有下列行为：
（一）破坏计量器具准确度、防作弊装置或者检定封缄；
（二）伪造或者破坏计量检定、校准印、证；
（三）使用未经检定，超过检定周期或者经检定不合格，校准、测试不符合要求的计量器具；
（四）使用国家明令淘汰、禁止使用或者不符合国家有关准确度要求的计量器具；
（五）使用无制造企业名称、地址的计量器具。
禁止行为 · 「生产、经营中使用计量器具不得有下列行为：」
-/
def check_43fb2cfbb66b_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_43fb2cfbb66b_10 (x1 x2 x3 x4 x5 : Bool) :
    check_43fb2cfbb66b_10 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_43fb2cfbb66b_10, and_assoc]
example : (check_43fb2cfbb66b_10 false false false false false, check_43fb2cfbb66b_10 false false false false true, check_43fb2cfbb66b_10 true false false false false) =
    (false, true, true) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文
第二十条　法定计量检定机构接到受检计量器具或者受检申请时，应当在十五日内完成检定、校准工作；如因客观情况需要延长检定、校准时间的，法定计量检定机构应当向送检单位说明情况，并征得送检单位同意。
日数余量 · 「十五日内」
-/
def check_43fb2cfbb66b_20 := remaining .day 15
theorem rule_43fb2cfbb66b_20 (used : Nat) :
    (∃ r : Int, check_43fb2cfbb66b_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_43fb2cfbb66b_20 .day 14, check_43fb2cfbb66b_20 .day 15, check_43fb2cfbb66b_20 .day 16, check_43fb2cfbb66b_20 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文
第二十九条　违反本条例第五条规定，使用非法定计量单位的，责令其限期改正；属经营性行为的，可并处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_43fb2cfbb66b_29 := inBand 10000 100000
theorem rule_43fb2cfbb66b_29 (fen : Nat) :
    check_43fb2cfbb66b_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_43fb2cfbb66b_29 9999, check_43fb2cfbb66b_29 10000, check_43fb2cfbb66b_29 100000, check_43fb2cfbb66b_29 100001) =
    (false, true, true, false) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文
第三十条　违反本条例规定，制造、修理、销售或者进口计量器具的，责令其停止违法行为，并按以下规定进行处罚：
（一）违反第七条规定的，责令停止制造，依法封存新产品样机，没收违法所得，可并处三百元以上三千元以下罚款；
（二）违反第八条规定的，依法封存计量器具，责令停止销售并补办型式批准手续，可并处进口额或者销售额百分之十以上百分之五十以下罚款；
（三）违反第九条第一项规定的，依法没收计量器具和违法所得，可并处违法所得百分之十以上百分之五十以下罚款；
（四）违反第九条第二项、第四项、第五项、第十五条规定之一的，依法封存计量器具，没收违法所得，可并处违法所得百分之十以上百分之五十以下罚款；没有违法所得或者违法所得难以计算的，处以二千元以上二万元以下罚款。
罚款区间 · 「三百元以上三千元以下罚款」
-/
def check_43fb2cfbb66b_30 := inBand 30000 300000
theorem rule_43fb2cfbb66b_30 (fen : Nat) :
    check_43fb2cfbb66b_30 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (check_43fb2cfbb66b_30 29999, check_43fb2cfbb66b_30 30000, check_43fb2cfbb66b_30 300000, check_43fb2cfbb66b_30 300001) =
    (false, true, true, false) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文
第三十二条　违反本条例第十一条、第十四条第一款规定之一的，责令停止使用计量器具，限期整改；逾期不改的，可并处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_43fb2cfbb66b_32 := inBand 10000 100000
theorem rule_43fb2cfbb66b_32 (fen : Nat) :
    check_43fb2cfbb66b_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_43fb2cfbb66b_32 9999, check_43fb2cfbb66b_32 10000, check_43fb2cfbb66b_32 100000, check_43fb2cfbb66b_32 100001) =
    (false, true, true, false) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文
第三十四条　违反本条例第二十二条规定，损害国家和消费者利益的，责令停止违法行为，没收违法所得，可并处违法所得一倍以上三倍以下罚款；违法所得难以计算的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_43fb2cfbb66b_34 := inBand 200000 2000000
theorem rule_43fb2cfbb66b_34 (fen : Nat) :
    check_43fb2cfbb66b_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_43fb2cfbb66b_34 199999, check_43fb2cfbb66b_34 200000, check_43fb2cfbb66b_34 2000000, check_43fb2cfbb66b_34 2000001) =
    (false, true, true, false) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文
第三十五条　违反本条例第二十三条规定，生产、销售未标明净含量的定量包装商品的，责令限期整改；逾期不改的，可并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_43fb2cfbb66b_35 := inBand 20000 200000
theorem rule_43fb2cfbb66b_35 (fen : Nat) :
    check_43fb2cfbb66b_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_43fb2cfbb66b_35 19999, check_43fb2cfbb66b_35 20000, check_43fb2cfbb66b_35 200000, check_43fb2cfbb66b_35 200001) =
    (false, true, true, false) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文
第三十六条　擅自处理、转移被责令停止使用的计量器具或者封存的计量器具的，处以该计量器具价值一倍以上五倍以下罚款；对主要责任者处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_43fb2cfbb66b_36 := inBand 20000 200000
theorem rule_43fb2cfbb66b_36 (fen : Nat) :
    check_43fb2cfbb66b_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_43fb2cfbb66b_36 19999, check_43fb2cfbb66b_36 20000, check_43fb2cfbb66b_36 200000, check_43fb2cfbb66b_36 200001) =
    (false, true, true, false) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文
第三十七条　违反本条例第九条第三项、第十条第二项、第十三条第二款规定之一的，没收其非法印、证和违法所得，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_43fb2cfbb66b_37 := inBand 20000 200000
theorem rule_43fb2cfbb66b_37 (fen : Nat) :
    check_43fb2cfbb66b_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_43fb2cfbb66b_37 19999, check_43fb2cfbb66b_37 20000, check_43fb2cfbb66b_37 200000, check_43fb2cfbb66b_37 200001) =
    (false, true, true, false) := by decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文
第二十条　检查组应当在财政监督检查工作结束后十五个工作日内，向本级财政主管部门提交书面财政监督检查报告；特殊情况下，经本级财政主管部门负责人批准，提交财政监督检查报告的时间可以延长，但最长不得超过三十日。
工作日数余量 · 「十五个工作日内」
-/
def check_423aa4a7cf33_20 := remaining .workday 15
theorem rule_423aa4a7cf33_20 (used : Nat) :
    (∃ r : Int, check_423aa4a7cf33_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_423aa4a7cf33_20 .workday 14, check_423aa4a7cf33_20 .workday 15, check_423aa4a7cf33_20 .workday 16, check_423aa4a7cf33_20 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文
第三十条　违反本条例第十二条、第十四条第二款规定，本企业不利用又阻碍其他企业利用工业废物或者不掺用粉煤灰、煤矸石的，由资源综合利用主管部门责令其限期改正；拒不改正的，处以一万元以上三万元以下的罚款，并对直接负责的主管人员和其他直接责任人员由其所在单位或者上级主管机关给予行政处分。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_2df9c29578e6_30 := inBand 1000000 3000000
theorem rule_2df9c29578e6_30 (fen : Nat) :
    check_2df9c29578e6_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_2df9c29578e6_30 999999, check_2df9c29578e6_30 1000000, check_2df9c29578e6_30 3000000, check_2df9c29578e6_30 3000001) =
    (false, true, true, false) := by decide

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文
第三十二条　采取弄虚作假等不正当手段，骗取资源综合利用认定证书和政策优惠的，由资源综合利用主管部门收缴证书，取消资格，并处以一万元以上五万元以下的罚款；由税务、财政等有关部门依法追缴其骗取的优惠税(费)款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_2df9c29578e6_32 := inBand 1000000 5000000
theorem rule_2df9c29578e6_32 (fen : Nat) :
    check_2df9c29578e6_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_2df9c29578e6_32 999999, check_2df9c29578e6_32 1000000, check_2df9c29578e6_32 5000000, check_2df9c29578e6_32 5000001) =
    (false, true, true, false) := by decide

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文
第二十八条　违反本条例第十三条规定，未经批准或者不按照批准的位置、界限、范围，从事工程设施建设活动的，由水行政主管部门责令停止违法行为，补办审批手续；工程设施严重影响防洪的，责令限期拆除，逾期不拆除的，强行拆除，所需费用由建设单位承担；影响行洪但尚可采取补救措施的，责令限期采取补救措施，并可处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_8b6d3b098901_28 := inBand 1000000 5000000
theorem rule_8b6d3b098901_28 (fen : Nat) :
    check_8b6d3b098901_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8b6d3b098901_28 999999, check_8b6d3b098901_28 1000000, check_8b6d3b098901_28 5000000, check_8b6d3b098901_28 5000001) =
    (false, true, true, false) := by decide

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文
第二十九条　违反本条例第十五条第一款、第二款规定的，由水行政主管部门责令停止违法行为，排除阻碍、恢复原状或者采取补救措施，并可处一千元以上一万元以下罚款；严重危害水利工程安全的，可处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8b6d3b098901_29 := inBand 100000 1000000
theorem rule_8b6d3b098901_29 (fen : Nat) :
    check_8b6d3b098901_29 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8b6d3b098901_29 99999, check_8b6d3b098901_29 100000, check_8b6d3b098901_29 1000000, check_8b6d3b098901_29 1000001) =
    (false, true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第八条　从事班线客运、包车客运经营，应当依法取得营业执照和道路运输经营许可证，并在许可的经营范围内从事经营活动。班线客运、包车客运不得挂靠经营。
县级以上道路运输管理机构应当向取得许可的班线客运、包车客运经营者申请投入运输的车辆配发车辆营运证。班线客运、包车客运车辆应当随车携带车辆营运证。
班线客运、包车客运驾驶员应当按照国家规定取得相应的从业资格，从事道路客运经营活动时随身携带从业资格证。
班线客运、包车客运经营者更换客运车辆的，应当选择符合国家规定的客运车辆，并向原许可机构提出申请；原许可机构应当在受理申请后三个工作日内作出是否核发车辆营运证的决定。
工作日数余量 · 「三个工作日内」
-/
def check_27675f8628bd_8 := remaining .workday 3
theorem rule_27675f8628bd_8 (used : Nat) :
    (∃ r : Int, check_27675f8628bd_8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_27675f8628bd_8 .workday 2, check_27675f8628bd_8 .workday 3, check_27675f8628bd_8 .workday 4, check_27675f8628bd_8 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第四十九条　从事汽车租赁经营的，应当在依法取得营业执照之日起三十日内将营业执照和车辆信息，报送当地县级道路运输管理机构备案。
备案事项发生变化的，应当在十五日内告知原备案的道路运输管理机构。
日数余量 · 「三十日内」
-/
def check_27675f8628bd_49 := remaining .day 30
theorem rule_27675f8628bd_49 (used : Nat) :
    (∃ r : Int, check_27675f8628bd_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_27675f8628bd_49 .day 29, check_27675f8628bd_49 .day 30, check_27675f8628bd_49 .day 31, check_27675f8628bd_49 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第七十条　违反本条例规定，县级以上人民政府交通运输主管部门、道路运输管理机构及其他有关部门的工作人员有下列行为之一的，依法给予处分：
（一）未依照法定条件、程序和期限实施行政许可的；
（二）参与或者变相参与道路运输及相关业务经营的；
（三）发现违法行为不及时查处的；
（四）违反规定拦截、检查正常行驶的道路运输车辆的；
（五）违法扣留运输车辆、车辆营运证的；
（六）索取、收受他人财物，或者谋取其他利益的；
（七）其他违法行为。
任一情形 · 「违反本条例规定，县级以上人民政府交通运输主管部门、道路运输管理机构及其他有关部门的工作人员有下列行为之一的，依法给予处分：」
-/
def check_27675f8628bd_70 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_27675f8628bd_70 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_27675f8628bd_70 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_27675f8628bd_70, and_assoc]
example : (check_27675f8628bd_70 false false false false false false false, check_27675f8628bd_70 false false false false false false true, check_27675f8628bd_70 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第七十一条　违反本条例规定，未经许可擅自从事城市公共汽（电）车客运经营的，由县级以上道路运输管理机构责令停止经营；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足二万元的，处三万元以上十万元以下罚款。
违反本条例规定，出租汽车客运经营者超越核定的经营范围运营的，由县级以上道路运输管理机构责令改正，处五千元以上二万元以下罚款；情节严重的，由原许可机构吊销其经营许可证。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_27675f8628bd_71 := inBand 3000000 10000000
theorem rule_27675f8628bd_71 (fen : Nat) :
    check_27675f8628bd_71 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_27675f8628bd_71 2999999, check_27675f8628bd_71 3000000, check_27675f8628bd_71 10000000, check_27675f8628bd_71 10000001) =
    (false, true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第七十二条　违反本条例规定，道路运输经营者未随车携带车辆营运证的，由县级以上道路运输管理机构责令改正，处警告或者二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_27675f8628bd_72 := inBand 2000 20000
theorem rule_27675f8628bd_72 (fen : Nat) :
    check_27675f8628bd_72 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_27675f8628bd_72 1999, check_27675f8628bd_72 2000, check_27675f8628bd_72 20000, check_27675f8628bd_72 20001) =
    (false, true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第七十三条　违反本条例规定，客运经营者擅自转让客运班线、城市公共汽（电）车线路、巡游车车辆经营权的，由县级以上道路运输管理机构没收违法所得，处一万元以上五万元以下罚款，并由原许可机构吊销其经营许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_27675f8628bd_73 := inBand 1000000 5000000
theorem rule_27675f8628bd_73 (fen : Nat) :
    check_27675f8628bd_73 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_27675f8628bd_73 999999, check_27675f8628bd_73 1000000, check_27675f8628bd_73 5000000, check_27675f8628bd_73 5000001) =
    (false, true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第七十五条　违反本条例规定，总质量为十二吨以上的普通货物运输车辆、牵引车辆、危险货物运输车辆和客运车辆未按照规定安装或者正常使用车载终端实时监控设备的，由县级以上道路运输管理机构责令经营者改正，处三千元以上八千元以下罚款。
罚款区间 · 「三千元以上八千元以下罚款」
-/
def check_27675f8628bd_75 := inBand 300000 800000
theorem rule_27675f8628bd_75 (fen : Nat) :
    check_27675f8628bd_75 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 500000 :=
  offset_iff 300000 800000 fen (by decide)
example : (check_27675f8628bd_75 299999, check_27675f8628bd_75 300000, check_27675f8628bd_75 800000, check_27675f8628bd_75 800001) =
    (false, true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第七十六条　违反本条例规定，道路运输经营者未按照规定维护和检测运输车辆的，由县级以上道路运输管理机构责令改正，处一千元以上五千元以下罚款。
违反本条例规定，道路运输经营者使用检测不合格、擅自改装已取得车辆营运证的车辆的，由县级以上道路运输管理机构责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_27675f8628bd_76 := inBand 100000 500000
theorem rule_27675f8628bd_76 (fen : Nat) :
    check_27675f8628bd_76 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_27675f8628bd_76 99999, check_27675f8628bd_76 100000, check_27675f8628bd_76 500000, check_27675f8628bd_76 500001) =
    (false, true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第七十七条　违反本条例规定，机动车维修经营者使用假冒伪劣配件维修机动车，承修已报废机动车或者擅自改装机动车的，由县级以上道路运输管理机构责令改正；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足一万元的，处二万元以上五万元以下罚款，没收报废车辆；情节严重的，由原许可机构吊销其经营许可证。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_27675f8628bd_77 := inBand 2000000 5000000
theorem rule_27675f8628bd_77 (fen : Nat) :
    check_27675f8628bd_77 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_27675f8628bd_77 1999999, check_27675f8628bd_77 2000000, check_27675f8628bd_77 5000000, check_27675f8628bd_77 5000001) =
    (false, true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第七十八条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，处五千元以上二万元以下罚款；情节严重的，由原许可机构吊销其经营许可证：
（一）城市公共汽（电）车客运经营者擅自暂停、终止线路运输服务的；
（二）道路危险货物运输经营者使用危险货物专用车辆运输普通货物，或者将危险货物与普通货物混装的；
（三）机动车驾驶员培训机构未使用符合国家技术规范的计时培训系统，或者未按规定使用系统如实记录、储存培训信息和上传培训记录的；
（四）机动车驾驶员培训机构未在核定的教练场地进行驾驶培训的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_27675f8628bd_78 := inBand 500000 2000000
theorem rule_27675f8628bd_78 (fen : Nat) :
    check_27675f8628bd_78 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_27675f8628bd_78 499999, check_27675f8628bd_78 500000, check_27675f8628bd_78 2000000, check_27675f8628bd_78 2000001) =
    (false, true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第七十九条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令限期改正；逾期未改正的，处一千元以上三千元以下罚款：
（一）班线客运、包车客运车辆因故障不能正常行驶，需要更换其他车辆或者将旅客移交他人运输而加收费用的；
（二）城市公共汽（电）车客运经营者未按照核定的线路、站点、车次和时间运营的；
（三）二级以上客运站未按照规定配备并使用行李包裹安全检测设备的；
（四）机动车维修经营者未按照规定公布维修标志牌、工时定额和收费标准的；
（五）机动车维修经营者未按照规定建立机动车维修电子档案或者执行维修质量保证的；
（六）机动车维修经营者未按照规定执行维修配件追溯制度的；
（七）机动车驾驶员培训机构使用不符合要求的教学车辆的；
（八）汽车租赁经营者未按照规定报送营业执照和车辆信息备案的，或者提供的租赁车辆不符合本条例规定的。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_27675f8628bd_79 := inBand 100000 300000
theorem rule_27675f8628bd_79 (fen : Nat) :
    check_27675f8628bd_79 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_27675f8628bd_79 99999, check_27675f8628bd_79 100000, check_27675f8628bd_79 300000, check_27675f8628bd_79 300001) =
    (false, true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第八十条　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，处二百元以上二千元以下罚款：
（一）城市公共汽（电）车驾驶员、乘务员无故拒载、中途甩客、滞站揽客、到站不停或者擅自改变线路的；
（二）出租汽车驾驶员无故拒载、中途甩客、未经乘客同意搭乘他人或者绕道行驶的；
（三）巡游车驾驶员未按照规定使用顶灯、空车待租、计程计价等设施设备的；
（四）网约车驾驶员巡游揽客的。
任一情形 · 「违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，处二百元以上二千元以下罚款：」
-/
def check_27675f8628bd_80 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_27675f8628bd_80 (x1 x2 x3 x4 : Bool) :
    check_27675f8628bd_80 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_27675f8628bd_80, and_assoc]
example : (check_27675f8628bd_80 false false false false, check_27675f8628bd_80 false false false true, check_27675f8628bd_80 true false false false) =
    (false, true, true) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第八十五条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_27675f8628bd_85 := reached 20180101
theorem rule_27675f8628bd_85 (d : Nat) (h : check_27675f8628bd_85 d) (later : Nat) (le : d ≤ later) :
    check_27675f8628bd_85 later := reached_later h le
example : ¬ check_27675f8628bd_85 20171231 ∧ check_27675f8628bd_85 20180101 := by
  unfold check_27675f8628bd_85 reached
  decide

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文
第十二条　登记机构在进行遗体捐献登记时，应当告知有下列情形之一的，不宜捐献：
(一)捐献人患有有关法律规定必须特殊处理的传染性疾病的；
(二)遗体毁损不能利用的；
(三)失去移植条件的；
(四)法律、行政法规规定的其他情形。
任一情形 · 「登记机构在进行遗体捐献登记时，应当告知有下列情形之一的，不宜捐献：」
-/
def check_81daaf1c6ef2_12 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_81daaf1c6ef2_12 (x1 x2 x3 x4 : Bool) :
    check_81daaf1c6ef2_12 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_81daaf1c6ef2_12, and_assoc]
example : (check_81daaf1c6ef2_12 false false false false, check_81daaf1c6ef2_12 false false false true, check_81daaf1c6ef2_12 true false false false) =
    (false, true, true) := by decide

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文
第三十一条　违反本条例规定，遗体接受单位有下列行为之一的，由省人民政府卫生主管部门撤销其备案，三年内不得再从事该项活动。医务人员有下列行为之一的，由原发证部门吊销其执业证书：
（一）未接到法定的捐献人死亡证明和红十字会的遗体捐献执行通知，擅自接受遗体或者摘取器官、组织的；
（二）未经见证擅自接受遗体或者摘取器官、组织的；
（三）违背临床移植技术需要摘取器官、组织的；
（四）违背捐献意愿接受遗体或者摘取器官、组织的。
任一情形 · 「医务人员有下列行为之一的，由原发证部门吊销其执业证书：」
-/
def check_81daaf1c6ef2_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_81daaf1c6ef2_31 (x1 x2 x3 x4 : Bool) :
    check_81daaf1c6ef2_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_81daaf1c6ef2_31, and_assoc]
example : (check_81daaf1c6ef2_31 false false false false, check_81daaf1c6ef2_31 false false false true, check_81daaf1c6ef2_31 true false false false) =
    (false, true, true) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第八条　邮政设施应当按照国家规定的标准设置。
较大的车站、机场、港口、高等院校和宾馆应当设置提供邮政普遍服务的邮政营业场所。
邮政企业设置、撤销邮政营业场所，应当事先书面告知邮政管理部门。
邮政企业撤销提供邮政普遍服务的邮政营业场所应当向邮政管理部门提出书面申请。邮政管理部门应当自受理申请之日起二十日内作出批准决定，并予以公告；作出不予批准决定的，应当以书面形式说明理由。
邮政企业撤销邮政营业场所后，提供的邮政普遍服务不得低于国家规定的标准。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_16f0dc247c9c_8 := remaining .day 20
theorem rule_16f0dc247c9c_8 (used : Nat) :
    (∃ r : Int, check_16f0dc247c9c_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_16f0dc247c9c_8 .day 19, check_16f0dc247c9c_8 .day 20, check_16f0dc247c9c_8 .day 21, check_16f0dc247c9c_8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第十八条　邮政企业对用户交寄的邮件，应当按照规定的服务标准，及时、准确、安全投递。对同一城市市区内互寄的信件，应当在两日内完成投递；对本省设区的市人民政府所在地间互寄的信件，应当在三日内完成投递；对本省同一设区的市县际互寄的信件，应当在五日内完成投递；对本省不同设区的市县际互寄的普通信件，应当在七日内完成投递。
邮政企业对乡、镇人民政府所在地每周邮件的投递频次应当不少于五次；对村民委员会所在地每周邮件的投递频次应当不少于三次；对交通不便的边远地区，应当按照邮政管理部门规定的频次投递。
日数余量 · 「两日内」
-/
def check_16f0dc247c9c_18 := remaining .day 2
theorem rule_16f0dc247c9c_18 (used : Nat) :
    (∃ r : Int, check_16f0dc247c9c_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_16f0dc247c9c_18 .day 1, check_16f0dc247c9c_18 .day 2, check_16f0dc247c9c_18 .day 3, check_16f0dc247c9c_18 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第二十三条　邮政业务代办单位和个人，城镇居民住宅区或者单位收发人员，以及村民委员会或者村邮站负责投递的人员接收邮件时，应当当面核对，妥善保管和及时传递邮件。对接收的给据邮件应当签收。对误收和无法投递的邮件，应当在二十四小时内告知邮政企业取回。
用户误收的邮件应当在三日内通过拨打统一的客服电话或者联系投递员等方式告知邮政企业取回；用户误拆的邮件应当在二十四小时内重封签章出具证明后，通过拨打统一的客服电话或者联系投递员等方式告知邮政企业取回，并对误拆邮件的内容保守秘密。
对前两款规定的邮件，邮政企业应当立即重新处理，并注明原因、时间及处理机构。
日数余量 · 「三日内」
-/
def check_16f0dc247c9c_23 := remaining .day 3
theorem rule_16f0dc247c9c_23 (used : Nat) :
    (∃ r : Int, check_16f0dc247c9c_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_16f0dc247c9c_23 .day 2, check_16f0dc247c9c_23 .day 3, check_16f0dc247c9c_23 .day 4, check_16f0dc247c9c_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第三十条　任何单位和个人不得有下列行为：
（一）盗窃、破坏邮政设施；
（二）隐匿、毁弃、非法开拆他人邮件；
（三）伪造、变造、非法撕揭邮票；
（四）在邮政企业和邮政通信车辆的出入通道上摆摊、堆物；
（五）非法拦截邮政运输工具、非法阻碍邮件运递或者强行登乘邮政运输工具；
（六）伪造、冒用邮政专用名称、邮政专用标志、标志服及邮政用品用具；
（七）向邮筒（箱）、信报箱、信报箱间（群）投掷杂物、污物；
（八）妨碍邮政通信工作正常进行的其他行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_16f0dc247c9c_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_16f0dc247c9c_30 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_16f0dc247c9c_30 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_16f0dc247c9c_30, and_assoc]
example : (check_16f0dc247c9c_30 false false false false false false false false, check_16f0dc247c9c_30 false false false false false false false true, check_16f0dc247c9c_30 true false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第三十二条　《快递业务经营许可证》的有效期限为五年。经营快递业务的企业，应当在《快递业务经营许可证》有效期届满的三十日前向颁发许可证的邮政管理部门提出申请，换领许可证。
《快递业务经营许可证》管理实行年度报告制度。经营快递业务的企业应当在每年4月30日前向颁发许可证的邮政管理部门提交年度经营情况报告书。
《快递业务经营许可证》企业名称、企业类型、股权关系、注册资本、经营范围、经营地域和分支机构等事项发生变更的，应当在变更后十日内向颁发许可证的邮政管理部门办理变更手续，并换领许可证。
日数余量 · 「十日内」
-/
def check_16f0dc247c9c_32 := remaining .day 10
theorem rule_16f0dc247c9c_32 (used : Nat) :
    (∃ r : Int, check_16f0dc247c9c_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_16f0dc247c9c_32 .day 9, check_16f0dc247c9c_32 .day 10, check_16f0dc247c9c_32 .day 11, check_16f0dc247c9c_32 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第三十四条　有下列情形之一的，邮政管理部门应当依法办理快递业务经营许可的注销手续：
（一）《快递业务经营许可证》有效期届满未延续的；
（二）企业法人资格依法终止的；
（三）申请人自取得《快递业务经营许可证》后无正当理由超过六个月未经营快递业务的，或者自行连续停业六个月以上的；
（四）在《快递业务经营许可证》有效期内停止经营的；
（五）《快递业务经营许可证》依法被撤销、撤回的，或者《快递业务经营许可证》被依法吊销的；
（六）法律、行政法规规定的其他情形。
任一情形 · 「有下列情形之一的，邮政管理部门应当依法办理快递业务经营许可的注销手续：」
-/
def check_16f0dc247c9c_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_16f0dc247c9c_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_16f0dc247c9c_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_16f0dc247c9c_34, and_assoc]
example : (check_16f0dc247c9c_34 false false false false false false, check_16f0dc247c9c_34 false false false false false true, check_16f0dc247c9c_34 true false false false false false) =
    (false, true, true) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第四十六条　邮政管理部门依法行使下列监督检查职责：
（一）对邮政企业和快递企业执行法律、法规、规章的情况实施监督检查；
（二）对邮政企业履行普遍服务义务的情况实施监督检查；
（三）对邮政市场进行监督管理；
（四）对邮政用品用具生产实行监制；
（五）协助审计机关、财政主管部门对邮政普遍服务补贴资金的使用情况进行监督；
（六）对违反邮政法律、法规、规章的行为进行查处；
（七）法律、法规、规章规定的其他职责。
邮政管理部门受理用户对邮政企业、快递企业提出的申诉，应当自接到申诉之日起三十日内作出答复。
日数余量 · 「自接到申诉之日起三十日内」
-/
def check_16f0dc247c9c_46 := remaining .day 30
theorem rule_16f0dc247c9c_46 (used : Nat) :
    (∃ r : Int, check_16f0dc247c9c_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_16f0dc247c9c_46 .day 29, check_16f0dc247c9c_46 .day 30, check_16f0dc247c9c_46 .day 31, check_16f0dc247c9c_46 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第五十二条　违反本条例第八条第四款规定，邮政企业擅自撤销提供邮政普遍服务的邮政营业场所的，由邮政管理部门责令改正，可以处二万元以下罚款；情节严重的，处二万元以上十万元以下罚款；对直接负责的主管人员和其他责任人员给予处分。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_16f0dc247c9c_52 := inBand 2000000 10000000
theorem rule_16f0dc247c9c_52 (fen : Nat) :
    check_16f0dc247c9c_52 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_16f0dc247c9c_52 1999999, check_16f0dc247c9c_52 2000000, check_16f0dc247c9c_52 10000000, check_16f0dc247c9c_52 10000001) =
    (false, true, true, false) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第五十三条　违反本条例第二十四条第一款第三项、第四项规定的，由邮政管理部门责令邮政企业改正，可以处一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；对直接负责的主管人员和其他责任人员给予处分。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_16f0dc247c9c_53 := inBand 1000000 5000000
theorem rule_16f0dc247c9c_53 (fen : Nat) :
    check_16f0dc247c9c_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_16f0dc247c9c_53 999999, check_16f0dc247c9c_53 1000000, check_16f0dc247c9c_53 5000000, check_16f0dc247c9c_53 5000001) =
    (false, true, true, false) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第五十四条　违反本条例第四十二条第三款规定的，由邮政管理部门给予警告、责令改正，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_16f0dc247c9c_54 := inBand 500000 3000000
theorem rule_16f0dc247c9c_54 (fen : Nat) :
    check_16f0dc247c9c_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_16f0dc247c9c_54 499999, check_16f0dc247c9c_54 500000, check_16f0dc247c9c_54 3000000, check_16f0dc247c9c_54 3000001) =
    (false, true, true, false) := by decide

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文
第三十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_cee3b18c0e6e_30 := reached 20240101
theorem rule_cee3b18c0e6e_30 (d : Nat) (h : check_cee3b18c0e6e_30 d) (later : Nat) (le : d ≤ later) :
    check_cee3b18c0e6e_30 later := reached_later h le
example : ¬ check_cee3b18c0e6e_30 20231231 ∧ check_cee3b18c0e6e_30 20240101 := by
  unfold check_cee3b18c0e6e_30 reached
  decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文
第三十三条　违反本条例第十二条第三款规定，内河船舶通往舷外的污水排放管路未拆除、盲断或者铅封阀门，或者擅自恢复的，由船舶污染防治主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9105903affcf_33 := inBand 100000 1000000
theorem rule_9105903affcf_33 (fen : Nat) :
    check_9105903affcf_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9105903affcf_33 99999, check_9105903affcf_33 100000, check_9105903affcf_33 1000000, check_9105903affcf_33 1000001) =
    (false, true, true, false) := by decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文
第三十四条　违反本条例第十四条第二款规定，船舶污染物接收单位未按照规定接收船舶污染物的，由船舶污染防治主管部门责令改正；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_9105903affcf_34 := inBand 500000 3000000
theorem rule_9105903affcf_34 (fen : Nat) :
    check_9105903affcf_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9105903affcf_34 499999, check_9105903affcf_34 500000, check_9105903affcf_34 3000000, check_9105903affcf_34 3000001) =
    (false, true, true, false) := by decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文
第三十五条　违反本条例第十五条第二款规定，船舶或者船舶污染物接收单位未如实填报相关信息的，由船舶污染防治主管部门责令改正；拒不改正的，处二千元以上二万元以下罚款。船舶污染物转运、处置单位未如实填报相关信息的，由生态环境、住房城乡建设（环境卫生）等部门按照各自职责依法处理。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_9105903affcf_35 := inBand 200000 2000000
theorem rule_9105903affcf_35 (fen : Nat) :
    check_9105903affcf_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_9105903affcf_35 199999, check_9105903affcf_35 200000, check_9105903affcf_35 2000000, check_9105903affcf_35 2000001) =
    (false, true, true, false) := by decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文
第三十七条　违反本条例第二十条第一款规定，船舶应当洗舱而未洗舱或者在不具备洗舱能力的洗舱站对货物处所进行清洗的，由船舶污染防治主管部门责令改正，处一万元以上五万元以下罚款；拒不改正的，责令停航整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9105903affcf_37 := inBand 1000000 5000000
theorem rule_9105903affcf_37 (fen : Nat) :
    check_9105903affcf_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9105903affcf_37 999999, check_9105903affcf_37 1000000, check_9105903affcf_37 5000000, check_9105903affcf_37 5000001) =
    (false, true, true, false) := by decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文
第四十一条　本条例自2026年8月15日起施行。
施行日 · 「本条例自2026年8月15日起施行。」
-/
def check_9105903affcf_41 := reached 20260815
theorem rule_9105903affcf_41 (d : Nat) (h : check_9105903affcf_41 d) (later : Nat) (le : d ≤ later) :
    check_9105903affcf_41 later := reached_later h le
example : ¬ check_9105903affcf_41 20260814 ∧ check_9105903affcf_41 20260815 := by
  unfold check_9105903affcf_41 reached
  decide

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文
第五十条　违反本条例规定，不进行地震安全性评价，或者不按照地震安全性评价结果确定的抗震设防要求进行抗震设防的，由县级以上人民政府负责管理地震工作的部门或者机构责令限期改正；逾期不改正的，根据下列不同情况处以罚款：
（一）总投资额一千万元以下的，处三万元以上九万元以下罚款；
（二）总投资额一千万元以上二千万元以下的，处九万元以上十五万元以下罚款；
（三）总投资额二千万元以上一亿元以下的，处十五万元以上二十万元以下罚款；
（四）总投资额一亿元以上三亿元以下的，处二十万元以上二十五万元以下罚款；
（五）总投资额三亿元以上的，处二十五万元以上三十万元以下罚款。
罚款区间 · 「三万元以上九万元以下罚款」
-/
def check_ee0c0e3e8790_50 := inBand 3000000 9000000
theorem rule_ee0c0e3e8790_50 (fen : Nat) :
    check_ee0c0e3e8790_50 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 6000000 :=
  offset_iff 3000000 9000000 fen (by decide)
example : (check_ee0c0e3e8790_50 2999999, check_ee0c0e3e8790_50 3000000, check_ee0c0e3e8790_50 9000000, check_ee0c0e3e8790_50 9000001) =
    (false, true, true, false) := by decide

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文
第五十一条　县级以上人民政府负责管理地震工作的部门或者机构以及其他有关部门，有下列情形之一的，由上级主管机关责令改正，并对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）应当出具抗震设防要求的意见而不出具或者不按照规定出具的；
（二）超出规定的权限确定建设工程抗震设防要求，或者擅自降低抗震设防要求的；
（三）对项目可行性研究报告中未包含抗震设防要求的项目予以审批的；
（四）发现违法行为或者接到对违法行为的举报不予查处的；
（五）其他未依照本条例规定履行职责的行为。
任一情形 · 「县级以上人民政府负责管理地震工作的部门或者机构以及其他有关部门，有下列情形之一的，由上级主管机关责令改正，并对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_ee0c0e3e8790_51 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ee0c0e3e8790_51 (x1 x2 x3 x4 x5 : Bool) :
    check_ee0c0e3e8790_51 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ee0c0e3e8790_51, and_assoc]
example : (check_ee0c0e3e8790_51 false false false false false, check_ee0c0e3e8790_51 false false false false true, check_ee0c0e3e8790_51 true false false false false) =
    (false, true, true) := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文
第八条　企业或者职工代表一方书面提出签订集体合同要求的，双方应当在十五日内就签订集体合同的有关事项进行协商。
双方从首次协商到签订集体合同的时间最长不得超过六十日，但本条例第三十二条规定的争议处理时间除外。
日数余量 · 「十五日内」
-/
def check_a9f5c93d8fb4_8 := remaining .day 15
theorem rule_a9f5c93d8fb4_8 (used : Nat) :
    (∃ r : Int, check_a9f5c93d8fb4_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a9f5c93d8fb4_8 .day 14, check_a9f5c93d8fb4_8 .day 15, check_a9f5c93d8fb4_8 .day 16, check_a9f5c93d8fb4_8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文
第二十条　集体合同草案通过后，由双方首席代表签字。企业应当在七日内将集体合同文本及其附件一式三份报送有管辖权的人力资源和社会保障主管部门。企业工会应当同时报送上一级工会。
人力资源和社会保障主管部门收到集体合同文本，应当依法进行审查，并于十五日之内审查完毕。逾期未审查或者未提出异议的，集体合同即行生效。
日数余量 · 「七日内」
-/
def check_a9f5c93d8fb4_20 := remaining .day 7
theorem rule_a9f5c93d8fb4_20 (used : Nat) :
    (∃ r : Int, check_a9f5c93d8fb4_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a9f5c93d8fb4_20 .day 6, check_a9f5c93d8fb4_20 .day 7, check_a9f5c93d8fb4_20 .day 8, check_a9f5c93d8fb4_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文
第二十一条　集体合同生效后，企业应当在十日内向全体职工公布。
日数余量 · 「十日内」
-/
def check_a9f5c93d8fb4_21 := remaining .day 10
theorem rule_a9f5c93d8fb4_21 (used : Nat) :
    (∃ r : Int, check_a9f5c93d8fb4_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a9f5c93d8fb4_21 .day 9, check_a9f5c93d8fb4_21 .day 10, check_a9f5c93d8fb4_21 .day 11, check_a9f5c93d8fb4_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文
第二十四条　有下列情形之一导致集体合同部分或者全部不能履行的，经双方协商一致，可以变更或者解除集体合同：
（一）订立集体合同所依据的法律、法规被修改或者废止；
（二）不可抗力；
（三）企业兼并、重组、解散或者破产；
（四）约定的变更或者解除条件出现；
（五）法律、法规规定的其他情形。
集体合同的变更或者解除应当以书面形式提出。提出变更或者解除集体合同的一方，应当提供相关依据。双方应当在提出后的七日内对变更或者解除的内容进行协商。
日数余量 · 「七日内」
-/
def check_a9f5c93d8fb4_24 := remaining .day 7
theorem rule_a9f5c93d8fb4_24 (used : Nat) :
    (∃ r : Int, check_a9f5c93d8fb4_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a9f5c93d8fb4_24 .day 6, check_a9f5c93d8fb4_24 .day 7, check_a9f5c93d8fb4_24 .day 8, check_a9f5c93d8fb4_24 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文
第三十条　在平等协商、签订集体合同过程中发生争议，双方不能自行协商解决的，任何一方可以申请人力资源和社会保障主管部门协调处理。人力资源和社会保障主管部门应当在七日内通知同级工会和代表企业方面的组织参加协调。
日数余量 · 「七日内」
-/
def check_a9f5c93d8fb4_30 := remaining .day 7
theorem rule_a9f5c93d8fb4_30 (used : Nat) :
    (∃ r : Int, check_a9f5c93d8fb4_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a9f5c93d8fb4_30 .day 6, check_a9f5c93d8fb4_30 .day 7, check_a9f5c93d8fb4_30 .day 8, check_a9f5c93d8fb4_30 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文
第三十二条　因履行集体合同发生争议，双方协商不成的，可依照法定程序向劳动争议仲裁机构申请仲裁；对仲裁裁决不服的，可以在收到仲裁裁决书之日起十五日内向人民法院提起诉讼。
日数余量 · 「十五日内」
-/
def check_a9f5c93d8fb4_32 := remaining .day 15
theorem rule_a9f5c93d8fb4_32 (used : Nat) :
    (∃ r : Int, check_a9f5c93d8fb4_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a9f5c93d8fb4_32 .day 14, check_a9f5c93d8fb4_32 .day 15, check_a9f5c93d8fb4_32 .day 16, check_a9f5c93d8fb4_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第十一条　境外组织或者个人在本省进行非物质文化遗产调查，应当报省人民政府文化主管部门批准。省人民政府文化主管部门应当将审批情况书面告知调查所在地人民政府文化主管部门，由其负责对境外组织或者个人的非物质文化遗产调查实施监督管理。
依法获得批准的境外组织在本省进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行。调查结束后，境外组织与合作的境内非物质文化遗产学术研究机构或者境外个人应当在二十日内，向省人民政府文化主管部门提交调查报告和调查中取得的实物图片、资料复制件。
日数余量 · 「二十日内」
-/
def check_116bace29055_11 := remaining .day 20
theorem rule_116bace29055_11 (used : Nat) :
    (∃ r : Int, check_116bace29055_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_116bace29055_11 .day 19, check_116bace29055_11 .day 20, check_116bace29055_11 .day 21, check_116bace29055_11 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第二十七条　县级以上人民政府文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目，可以认定非物质文化遗产代表性项目的代表性传承人（以下简称代表性传承人)。
代表性传承人应当符合下列条件：
（一）熟练掌握其传承的非物质文化遗产；
（二）在一定区域或者领域内被公认为具有代表性、权威性、影响力；
（三）积极开展传承活动。
全部条件 · 「代表性传承人应当符合下列条件：」
-/
def check_116bace29055_27 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_116bace29055_27 (x1 x2 x3 : Bool) :
    check_116bace29055_27 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_116bace29055_27, and_assoc]
example : (check_116bace29055_27 true true true, check_116bace29055_27 true true false, check_116bace29055_27 false true true) =
    (true, false, false) := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第五十三条　违反本条例规定，在申报非物质文化遗产代表性项目、代表性传承人过程中弄虚作假的，由县级以上人民政府文化主管部门给予警告；已列入非物质文化遗产代表性项目名录或者取得代表性传承人资格的，由县级以上人民政府文化主管部门予以撤销，责令返还项目保护经费或者传承补贴，处一千元以上五千元以下罚款，有违法所得的，没收违法所得。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_116bace29055_53 := inBand 100000 500000
theorem rule_116bace29055_53 (fen : Nat) :
    check_116bace29055_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_116bace29055_53 99999, check_116bace29055_53 100000, check_116bace29055_53 500000, check_116bace29055_53 500001) =
    (false, true, true, false) := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第五十四条　境外组织或者个人违反本条例第十一条规定，由县级以上人民政府文化主管部门责令改正，给予警告，没收调查中取得的实物、资料；情节严重的，对境外组织并处十万元以上五十万元以下的罚款，对境外个人并处一万元以上五万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_116bace29055_54 := inBand 10000000 50000000
theorem rule_116bace29055_54 (fen : Nat) :
    check_116bace29055_54 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_116bace29055_54 9999999, check_116bace29055_54 10000000, check_116bace29055_54 50000000, check_116bace29055_54 50000001) =
    (false, true, true, false) := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第五十五条　违反本条例第二十二条第一款规定，非物质文化遗产代表性项目保护单位不履行职责的，由县级以上人民政府文化主管部门责令限期改正；造成非物质文化遗产实物、资料流失或者场所损毁的，对保护单位和直接责任人处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_116bace29055_55 := inBand 1000000 3000000
theorem rule_116bace29055_55 (fen : Nat) :
    check_116bace29055_55 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_116bace29055_55 999999, check_116bace29055_55 1000000, check_116bace29055_55 3000000, check_116bace29055_55 3000001) =
    (false, true, true, false) := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第五十六条　违反本条例第三十八条第二款规定，以非物质文化遗产代表性项目名义生产文化产品或者提供文化服务，不符合该项目传统工艺流程和核心技艺，对其真实性、整体性和传承性造成破坏的，由县级以上人民政府文化主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款。有违法所得的，没收违法所得。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_116bace29055_56 := inBand 1000000 3000000
theorem rule_116bace29055_56 (fen : Nat) :
    check_116bace29055_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_116bace29055_56 999999, check_116bace29055_56 1000000, check_116bace29055_56 3000000, check_116bace29055_56 3000001) =
    (false, true, true, false) := by decide

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文
第十五条　违反本条例规定，有下列情形之一的，由设区的市人民政府生态环境主管部门或者其派出机构、县级以上人民政府住房和城乡建设、交通运输、城市管理、农业农村、水利、采砂管理、自然资源、林业等负有监督管理职责的主管部门按照职责责令改正，处五千元的罚款：
（一）使用污染物排放超过标准的非道路移动机械的；
（二）在用非道路移动机械未按照规定加装、更换符合要求的污染控制装置的。
违反本条例规定，在禁止使用高排放非道路移动机械的区域内使用高排放非道路移动机械的，由城市人民政府生态环境等主管部门责令改正，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_272ee52d9bcb_15 := inBand 50000 500000
theorem rule_272ee52d9bcb_15 (fen : Nat) :
    check_272ee52d9bcb_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_272ee52d9bcb_15 49999, check_272ee52d9bcb_15 50000, check_272ee52d9bcb_15 500000, check_272ee52d9bcb_15 500001) =
    (false, true, true, false) := by decide

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文
第十七条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_272ee52d9bcb_17 := reached 20221201
theorem rule_272ee52d9bcb_17 (d : Nat) (h : check_272ee52d9bcb_17 d) (later : Nat) (le : d ≤ later) :
    check_272ee52d9bcb_17 later := reached_later h le
example : ¬ check_272ee52d9bcb_17 20221130 ∧ check_272ee52d9bcb_17 20221201 := by
  unfold check_272ee52d9bcb_17 reached
  decide

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文
第五十九条　本条例自2023年7月1日起施行。
施行日 · 「本条例自2023年7月1日起施行。」
-/
def check_3bed69c150c6_59 := reached 20230701
theorem rule_3bed69c150c6_59 (d : Nat) (h : check_3bed69c150c6_59 d) (later : Nat) (le : d ≤ later) :
    check_3bed69c150c6_59 later := reached_later h le
example : ¬ check_3bed69c150c6_59 20230630 ∧ check_3bed69c150c6_59 20230701 := by
  unfold check_3bed69c150c6_59 reached
  decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第十九条　县级人民政府市场监督管理部门受理申请后，应当对申请人提交的申请材料进行审核，需要对申请材料的实质内容进行核实的，应当进行现场核查。符合条件的，应当自受理之日起十个工作日内颁发食品小作坊登记证，告知相关乡镇人民政府或者街道办事处，并向社会公布；不符合条件的，不予登记，并书面告知申请人理由。
县级人民政府市场监督管理部门的派出机构收到申请后，应当在三个工作日内将申请材料送所属的市场监督管理部门，由其按照前款规定的程序和时限办理。
工作日数余量 · 「自受理之日起十个工作日内」
-/
def check_b335a1bc4d0c_19 := remaining .workday 10
theorem rule_b335a1bc4d0c_19 (used : Nat) :
    (∃ r : Int, check_b335a1bc4d0c_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_b335a1bc4d0c_19 .workday 9, check_b335a1bc4d0c_19 .workday 10, check_b335a1bc4d0c_19 .workday 11, check_b335a1bc4d0c_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第二十条　食品小作坊登记证有效期五年。食品小作坊登记证有效期届满需要继续经营的，经营者应当在有效期届满三十日前到原登记部门办理延续换证。原登记部门应当在登记证有效期届满前作出是否准予延续的决定；逾期未作出决定的，视为准予延续。
食品小作坊登记信息发生变更的，应当在十日内向原登记部门报告。对确需变更的，原登记部门应当在五个工作日内办理变更手续。
日数余量 · 「十日内」
-/
def check_b335a1bc4d0c_20 := remaining .day 10
theorem rule_b335a1bc4d0c_20 (used : Nat) :
    (∃ r : Int, check_b335a1bc4d0c_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b335a1bc4d0c_20 .day 9, check_b335a1bc4d0c_20 .day 10, check_b335a1bc4d0c_20 .day 11, check_b335a1bc4d0c_20 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第二十八条　食品经营登记证有效期五年。食品经营登记证有效期届满需要继续经营的，经营者应当在有效期届满三十日前到原登记部门办理延续换证。原登记部门应当在登记证有效期满前作出是否准予延续的决定；逾期未作出决定的，视为准予延续。
食品经营登记信息发生变更的，应当在十日内向原登记部门报告。对确需变更的，原登记部门应当在五个工作日内办理变更手续。
日数余量 · 「十日内」
-/
def check_b335a1bc4d0c_28 := remaining .day 10
theorem rule_b335a1bc4d0c_28 (used : Nat) :
    (∃ r : Int, check_b335a1bc4d0c_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b335a1bc4d0c_28 .day 9, check_b335a1bc4d0c_28 .day 10, check_b335a1bc4d0c_28 .day 11, check_b335a1bc4d0c_28 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第三十一条　食品小摊贩应当持身份证明、从业人员健康证明向经营所在地的乡镇人民政府、街道办事处申请备案并领取备案卡，备案卡有效期一年。
乡镇人民政府、街道办事处对分配到了经营地点、摊位的食品小摊贩应当在三个工作日内发放备案卡并制作备案档案，记录经营者的姓名、身份证号、住址、经营种类、经营地点等信息，并在发放备案卡后的十个工作日内，将备案信息告知市场监督管理部门或者其派出机构、城市管理部门。
销售食用农产品的，无需申领备案卡。
工作日数余量 · 「三个工作日内」
-/
def check_b335a1bc4d0c_31 := remaining .workday 3
theorem rule_b335a1bc4d0c_31 (used : Nat) :
    (∃ r : Int, check_b335a1bc4d0c_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_b335a1bc4d0c_31 .workday 2, check_b335a1bc4d0c_31 .workday 3, check_b335a1bc4d0c_31 .workday 4, check_b335a1bc4d0c_31 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第四十五条　违反本条例规定，未经登记擅自从事食品小作坊、小餐饮、小食杂店生产经营活动的，由市场监督管理部门责令改正，并处一千元以上一万元以下罚款；拒不改正的，没收违法所得和违法生产经营的食品，以及用于违法生产经营的工具、设备、原料等物品。
违反本条例规定，食品小摊贩未取得备案卡从事食品经营活动的，由市场监督管理部门责令改正；拒不改正的，没收违法所得和违法经营的食品，并处二百元以上五百元以下罚款；情节严重的，没收用于违法经营的工具、设备、原料等物品。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_b335a1bc4d0c_45 := inBand 100000 1000000
theorem rule_b335a1bc4d0c_45 (fen : Nat) :
    check_b335a1bc4d0c_45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b335a1bc4d0c_45 99999, check_b335a1bc4d0c_45 100000, check_b335a1bc4d0c_45 1000000, check_b335a1bc4d0c_45 1000001) =
    (false, true, true, false) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第四十六条　违反本条例第十条、第二十二条规定的，由市场监督管理部门没收违法所得和违法生产经营的食品，并处二千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款，没收用于违法生产经营的工具、设备、原料等物品，可以责令停产停业，直至由登记或者备案机关吊销登记证、备案卡。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b335a1bc4d0c_46 := inBand 200000 2000000
theorem rule_b335a1bc4d0c_46 (fen : Nat) :
    check_b335a1bc4d0c_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b335a1bc4d0c_46 199999, check_b335a1bc4d0c_46 200000, check_b335a1bc4d0c_46 2000000, check_b335a1bc4d0c_46 2000001) =
    (false, true, true, false) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第四十七条　违反本条例第二十一条第一项、第二项、第四项或者第二十三条、第二十九条规定的，由市场监督管理部门没收违法所得和违法生产经营的食品，并处一千元以上一万元以下罚款；情节严重的，处一万元以上二万元以下罚款，可以责令停产停业，直至由登记机关吊销登记证。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_b335a1bc4d0c_47 := inBand 100000 1000000
theorem rule_b335a1bc4d0c_47 (fen : Nat) :
    check_b335a1bc4d0c_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_b335a1bc4d0c_47 99999, check_b335a1bc4d0c_47 100000, check_b335a1bc4d0c_47 1000000, check_b335a1bc4d0c_47 1000001) =
    (false, true, true, false) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第四十八条　违反本条例第十二条、第十三条、第十四条、第十五条、第二十条第二款、第二十一条第三项、第二十八条第二款、第三十二条规定的，由市场监督管理部门责令改正，给予警告；逾期不改正的或者改正后一年内又重新发生该违法行为的，处二百元以上一千元以下罚款；情节严重的，处一千元以上一万元以下罚款，可以责令停产停业，直至由登记或者备案机关吊销登记证、备案卡。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_b335a1bc4d0c_48 := inBand 20000 100000
theorem rule_b335a1bc4d0c_48 (fen : Nat) :
    check_b335a1bc4d0c_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_b335a1bc4d0c_48 19999, check_b335a1bc4d0c_48 20000, check_b335a1bc4d0c_48 100000, check_b335a1bc4d0c_48 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
