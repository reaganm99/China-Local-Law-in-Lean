import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文
第十七条　登记机构应当自受理登记申请之日起五个工作日内办结不动产登记手续，其中查封登记、异议登记即时办结。 
政府组织开展的农村不动产登记和非公证的继承、受遗赠等复杂的不动产登记以及大宗批量不动产登记三十个工作日内办结。
期限余量 · 「自受理登记申请之日起五个工作日内」
-/
def left_ff80808175265dd40175881c53af5134 := remaining .workday 5
theorem rule_ff80808175265dd40175881c53af5134 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40175881c53af5134 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80808175265dd40175881c53af5134 .workday 4, left_ff80808175265dd40175881c53af5134 .workday 5, left_ff80808175265dd40175881c53af5134 .workday 6, left_ff80808175265dd40175881c53af5134 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文
第三十一条　违反本条例第五条第二款、第十二条规定的，责令限期改正，并处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161288ad879418f := inBand 1000000 3000000
theorem rule_4028abcc612777930161288ad879418f (fen : Nat) :
    fine_4028abcc612777930161288ad879418f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161288ad879418f 999999, fine_4028abcc612777930161288ad879418f 1000000, fine_4028abcc612777930161288ad879418f 3000000, fine_4028abcc612777930161288ad879418f 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文
第二十六条　企业方应当自工资协议生效之日起十日内，将工资协议向全体职工公布。
期限余量 · 「自工资协议生效之日起十日内」
-/
def left_4028abcc61277793016127cdc7180dcb := remaining .day 10
theorem rule_4028abcc61277793016127cdc7180dcb (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cdc7180dcb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127cdc7180dcb .day 9, left_4028abcc61277793016127cdc7180dcb .day 10, left_4028abcc61277793016127cdc7180dcb .day 11, left_4028abcc61277793016127cdc7180dcb .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文
第四十二条　有关部门应当公布依法确需保留的证明事项清单，逐项列明设定依据、索要单位、开具单位、办理指南等。清单之外，政府部门、公用企事业单位和服务机构不得索要证明。新证明事项实施或者原有证明事项取消之日起七个工作日内，有关部门应当完成清单更新。
市、县级市、区人民政府及其有关部门应当加强证明的互认共享，不得重复向市场主体索要证明。按照国家和省有关规定，全面推行证明事项告知承诺制。
期限余量 · 「七个工作日内」
-/
def left_ff808181927f0e7b01967ba584e74a60 := remaining .workday 7
theorem rule_ff808181927f0e7b01967ba584e74a60 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01967ba584e74a60 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181927f0e7b01967ba584e74a60 .workday 6, left_ff808181927f0e7b01967ba584e74a60 .workday 7, left_ff808181927f0e7b01967ba584e74a60 .workday 8, left_ff808181927f0e7b01967ba584e74a60 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文
第十一条　经营者采取发行单用途预付卡方式进行体育经营活动的，应当遵守国家和省、市有关单用途预付卡管理的规定，并与消费者签订书面协议。
经营者发行预付卡，应当在发行后三十日内向县级市、区体育行政部门办理备案。
期限余量 · 「三十日内」
-/
def left_ff8081819b697249019b723bddec4cf2 := remaining .day 30
theorem rule_ff8081819b697249019b723bddec4cf2 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b723bddec4cf2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697249019b723bddec4cf2 .day 29, left_ff8081819b697249019b723bddec4cf2 .day 30, left_ff8081819b697249019b723bddec4cf2 .day 31, left_ff8081819b697249019b723bddec4cf2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文
第五十七条　违反本条例第四十七条规定，计划用水户未依法开展水平衡测试工作的，由供水行政主管部门责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081817cbadfae017cc60e47a93b07 := inBand 1000000 3000000
theorem rule_ff8081817cbadfae017cc60e47a93b07 (fen : Nat) :
    fine_ff8081817cbadfae017cc60e47a93b07 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817cbadfae017cc60e47a93b07 999999, fine_ff8081817cbadfae017cc60e47a93b07 1000000, fine_ff8081817cbadfae017cc60e47a93b07 3000000, fine_ff8081817cbadfae017cc60e47a93b07 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文
第四十八条　各级人民政府和有关部门应当建立和完善中小企业投诉、举报渠道，听取中小企业对政府相关管理工作的意见和建议，依法查处侵犯中小企业合法权益的行为。
工业和信息化部门对受理的投诉和举报，应当在三个工作日内作出自办、会办、转办或者督办的处理决定。自办的应当在十个工作日内办结；会办和转办、督办的，有关部门应当在自会办之日或者接到转办、督办通知之日起二十个工作日内办结。法律、法规另有规定的除外。
期限余量 · 「自会办之日或者接到转办、督办通知之日起二十个工作日内」
-/
def left_ff80808175265dd40176d544a8014b81 := remaining .workday 20
theorem rule_ff80808175265dd40176d544a8014b81 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176d544a8014b81 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80808175265dd40176d544a8014b81 .workday 19, left_ff80808175265dd40176d544a8014b81 .workday 20, left_ff80808175265dd40176d544a8014b81 .workday 21, left_ff80808175265dd40176d544a8014b81 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文
第五十五条　违反本条例第十九条第五项规定，公共汽车经营企业智能化信息管理系统未按照要求与行业信息管理系统实时连通的，由道路运输管理机构责令改正，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_4028abcc61277793016127cdb8a80dbf := inBand 500000 2000000
theorem rule_4028abcc61277793016127cdb8a80dbf (fen : Nat) :
    fine_4028abcc61277793016127cdb8a80dbf fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127cdb8a80dbf 499999, fine_4028abcc61277793016127cdb8a80dbf 500000, fine_4028abcc61277793016127cdb8a80dbf 2000000, fine_4028abcc61277793016127cdb8a80dbf 2000001) =
    (false, true, true, false) := by decide

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文
第六十二条　违反本条例第三十七条第二款规定，修建或者扩建建筑物和构筑物的，由交通运输主管部门责令限期拆除，可以处五千元以上五万元以下罚款；逾期不拆除的，由交通运输主管部门拆除，有关费用由建筑者、构筑者承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80818187aa33300187bb15ed1049a5 := inBand 500000 5000000
theorem rule_ff80818187aa33300187bb15ed1049a5 (fen : Nat) :
    fine_ff80818187aa33300187bb15ed1049a5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818187aa33300187bb15ed1049a5 499999, fine_ff80818187aa33300187bb15ed1049a5 500000, fine_ff80818187aa33300187bb15ed1049a5 5000000, fine_ff80818187aa33300187bb15ed1049a5 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文
第十五条　有下列情形之一的，养犬人应当到公安部门办理相关手续：
（一）住所地变更的，自变更之日起三十日内办理变更登记；
（二）转让犬只的，自转让之日起十五日内出让人与受让人共同办理变更登记；
（三）犬只死亡的，自死亡之日起十五日内办理注销登记；
（四）放弃所养犬的，应当将犬只送犬只留检所，并在七日内办理注销登记；
（五）养犬登记证或者犬牌遗失的，自遗失之日起十五日内申请补发；
（六）犬只失踪的，自失踪之日起七日内办理备案手续。
期限余量 · 「自变更之日起三十日内」
-/
def left_4028abcc6127779301612888fea34003 := remaining .day 30
theorem rule_4028abcc6127779301612888fea34003 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612888fea34003 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612888fea34003 .day 29, left_4028abcc6127779301612888fea34003 .day 30, left_4028abcc6127779301612888fea34003 .day 31, left_4028abcc6127779301612888fea34003 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文
第四十条　违反本条例第十五条第三款规定，在非客运、货运出租汽车上装置顶灯、计价器等出租汽车标志和设施的，由运输管理机构没收有关标志和设施，处以一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_4028abcc61277793016127c40db504f2 := inBand 100000 200000
theorem rule_4028abcc61277793016127c40db504f2 (fen : Nat) :
    fine_4028abcc61277793016127c40db504f2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_4028abcc61277793016127c40db504f2 99999, fine_4028abcc61277793016127c40db504f2 100000, fine_4028abcc61277793016127c40db504f2 200000, fine_4028abcc61277793016127c40db504f2 200001) =
    (false, true, true, false) := by decide

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文
第五十条　经江苏省人民代表大会常务委员会批准的地方性法规，由常务委员会发布公告予以公布。
常务委员会公告和地方性法规文本、草案的说明、审议结果报告等应当及时在《无锡市人民代表大会常务委员会公报》和无锡人大网上刊载，并自法规批准之日起十个工作日内将文本在《无锡日报》上刊载。《无锡市人民代表大会常务委员会公报》上刊载的文本为标准文本。
期限余量 · 「自法规批准之日起十个工作日内」
-/
def left_ff8081818f19d612018f618fa40f2b4a := remaining .workday 10
theorem rule_ff8081818f19d612018f618fa40f2b4a (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f618fa40f2b4a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818f19d612018f618fa40f2b4a .workday 9, left_ff8081818f19d612018f618fa40f2b4a .workday 10, left_ff8081818f19d612018f618fa40f2b4a .workday 11, left_ff8081818f19d612018f618fa40f2b4a .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文
第二十二条　发展规划以及专项规划、区域规划应当自批准或者决定之日起二十个工作日内向社会公布，法律、法规另有规定或者涉及国家秘密的除外。
县级市、区发展规划应当自公布之日起二十个工作日内，由县级市、区发展改革部门报市发展改革部门；重点专项规划、区域规划应当自公布之日起二十个工作日内，由拟订部门报送同级发展改革部门；一般专项规划应当自公布之日起二十个工作日内，由编制部门报送同级发展改革部门。
期限余量 · 「自批准或者决定之日起二十个工作日内」
-/
def left_ff8081819b697220019b723431a3571f := remaining .workday 20
theorem rule_ff8081819b697220019b723431a3571f (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019b723431a3571f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819b697220019b723431a3571f .workday 19, left_ff8081819b697220019b723431a3571f .workday 20, left_ff8081819b697220019b723431a3571f .workday 21, left_ff8081819b697220019b723431a3571f .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文
第十条　镇人民政府组织编制多规合一的村庄规划。
编制村庄规划应当从农村实际出发，适应人口发展、产业发展趋势，统筹各类生产生活要素，优化国土空间和生态格局，加强空间营造，保护村庄自然历史风貌，突出地域特色、文化特点和时代特征。
编制村庄规划应当广泛听取村民委员会、村民和其他利益相关方以及专家等方面的意见，按照法定程序和要求审批。村庄规划应当在批准后二十个工作日内向社会公布。
期限余量 · 「二十个工作日内」
-/
def left_ff8081818d736dae018dc448680c30f7 := remaining .workday 20
theorem rule_ff8081818d736dae018dc448680c30f7 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018dc448680c30f7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081818d736dae018dc448680c30f7 .workday 19, left_ff8081818d736dae018dc448680c30f7 .workday 20, left_ff8081818d736dae018dc448680c30f7 .workday 21, left_ff8081818d736dae018dc448680c30f7 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文
第二十三条　市、县级市地名主管部门应当自受理地名命名申请之日起二十日内提出书面审核意见报审批机关；组织专家论证或者向社会征求意见的，最长不得超过六十日。
市、县级市、区公安机关应当自受理门牌号编排申请之日起二十日内完成编排和审定工作。
期限余量 · 「自受理地名命名申请之日起二十日内」
-/
def left_ff8081818c24df58018ca3fabcdf39f2 := remaining .day 20
theorem rule_ff8081818c24df58018ca3fabcdf39f2 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018ca3fabcdf39f2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818c24df58018ca3fabcdf39f2 .day 19, left_ff8081818c24df58018ca3fabcdf39f2 .day 20, left_ff8081818c24df58018ca3fabcdf39f2 .day 21, left_ff8081818c24df58018ca3fabcdf39f2 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文
第四十五条　违反本条例第二十三条规定，城市照明设施发生故障未在规定时间内处理完毕的，由城市照明行政主管部门责令改正，并处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127c6b3c30783 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127c6b3c30783 (fen : Nat) :
    fine_4028abcc61277793016127c6b3c30783 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127c6b3c30783 999999, fine_4028abcc61277793016127c6b3c30783 1000000, fine_4028abcc61277793016127c6b3c30783 5000000, fine_4028abcc61277793016127c6b3c30783 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文
第二十四条　城市绿化行政主管部门受理树木移伐、截干或者临时占用城市绿化用地的申请后，应当在十日内审批完毕。
期限余量 · 「十日内」
-/
def left_ff808181842c27da0184329641ca1389 := remaining .day 10
theorem rule_ff808181842c27da0184329641ca1389 (used : Nat) :
    (∃ r : Int, left_ff808181842c27da0184329641ca1389 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181842c27da0184329641ca1389 .day 9, left_ff808181842c27da0184329641ca1389 .day 10, left_ff808181842c27da0184329641ca1389 .day 11, left_ff808181842c27da0184329641ca1389 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文
第二十三条　未经市政行政主管部门和公安交通管理部门批准，任何单位或者个人不得占用或者挖掘城市道路。
需要占用或者挖掘城市道路的，应当向市政行政主管部门和公安交通管理部门提出书面申请。市政行政主管部门和公安交通管理部门应当自受理申请之日起十个工作日内，作出批准或者不予批准的书面决定。不予批准的，书面说明理由。
埋设在城市道路下的管线发生故障需要紧急抢修的，可以先行破路抢修，并同时通知市政行政主管部门和公安交通管理部门，在二十四小时内按照规定补办审批手续。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff8081818c24e05b018ca3f8a5126a90 := remaining .workday 10
theorem rule_ff8081818c24e05b018ca3f8a5126a90 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ca3f8a5126a90 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818c24e05b018ca3f8a5126a90 .workday 9, left_ff8081818c24e05b018ca3f8a5126a90 .workday 10, left_ff8081818c24e05b018ca3f8a5126a90 .workday 11, left_ff8081818c24e05b018ca3f8a5126a90 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文
第二十三条　违反本规定，有下列情形之一的，责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证：
（一）外送快餐生产加工场所面积与每餐次最大加工份数不相适应的；
（二）不具有符合有关卫生标准和要求的外送快餐生产加工专用场所的；
（三）外送快餐生产加工场所及其设备设施不符合卫生要求的；
（四）外送快餐的原料、半成品和食用农产品采购不符合要求的；
（五）外送快餐生产加工过程不符合要求的；
（六）不使用封闭式专用车辆或者容器运输外送快餐的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_4028abcc6127779301612884de373cdf := inBand 500000 5000000
theorem rule_4028abcc6127779301612884de373cdf (fen : Nat) :
    fine_4028abcc6127779301612884de373cdf fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612884de373cdf 499999, fine_4028abcc6127779301612884de373cdf 500000, fine_4028abcc6127779301612884de373cdf 5000000, fine_4028abcc6127779301612884de373cdf 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文
第四十六条　违反本条例第三十二条第五项规定，擅自占用城市绿化用地的，由城市绿化行政主管部门责令限期退还、恢复原状，可以并处占用绿化用地面积每平方米五百元以上一千元以下的罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff80818186548a90018657e030176671 := inBand 50000 100000
theorem rule_ff80818186548a90018657e030176671 (fen : Nat) :
    fine_ff80818186548a90018657e030176671 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff80818186548a90018657e030176671 49999, fine_ff80818186548a90018657e030176671 50000, fine_ff80818186548a90018657e030176671 100000, fine_ff80818186548a90018657e030176671 100001) =
    (false, true, true, false) := by decide

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文
第十八条　县级市、区公安机关应当自收到见义勇为人员申报之日起十五日内作出确认或者不予确认的决定，并告知申报人；情况复杂、争议较大的，可以延长至六十日。
期限余量 · 「自收到见义勇为人员申报之日起十五日内」
-/
def left_2c90e5ba688825240168ac1775150a05 := remaining .day 15
theorem rule_2c90e5ba688825240168ac1775150a05 (used : Nat) :
    (∃ r : Int, left_2c90e5ba688825240168ac1775150a05 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba688825240168ac1775150a05 .day 14, left_2c90e5ba688825240168ac1775150a05 .day 15, left_2c90e5ba688825240168ac1775150a05 .day 16, left_2c90e5ba688825240168ac1775150a05 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文
第七十八条　违反本条例第十四条第一款规定，生产经营单位专职安全生产分管负责人未按照规定履行安全生产职责的，责令限期改正，处以一万元以上三万元以下罚款；导致发生生产安全事故的，暂停或者吊销其与安全生产有关的资格，并处上一年年收入百分之二十以上百分之五十以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818188c8b06b0189293694344693 := inBand 1000000 3000000
theorem rule_ff80818188c8b06b0189293694344693 (fen : Nat) :
    fine_ff80818188c8b06b0189293694344693 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818188c8b06b0189293694344693 999999, fine_ff80818188c8b06b0189293694344693 1000000, fine_ff80818188c8b06b0189293694344693 3000000, fine_ff80818188c8b06b0189293694344693 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文
第五十五条　违反本条例第二十八条第三款规定，居家养老服务机构从业人员侵害老年人人身和财产权益的，居家养老服务机构应当予以处理；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
居家养老服务机构履行管理教育责任不到位，多次出现从业人员侵害老年人人身和财产权益行为的，由民政部门责令限期改正，给予警告；逾期不改正或者情节严重的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818f19d70e018f617130cf56a7 := inBand 1000000 3000000
theorem rule_ff8081818f19d70e018f617130cf56a7 (fen : Nat) :
    fine_ff8081818f19d70e018f617130cf56a7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818f19d70e018f617130cf56a7 999999, fine_ff8081818f19d70e018f617130cf56a7 1000000, fine_ff8081818f19d70e018f617130cf56a7 3000000, fine_ff8081818f19d70e018f617130cf56a7 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文
第五十一条　违反本条例第二十七条第二款规定，户外广告和招牌设施出现损毁、污染或者出现图案、文字灯光等内容显示不完整等影响市容情形以及存在安全隐患，未及时修复、更换、清洗或者拆除的，由城市管理部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a0805fab9270b9 := inBand 20000 200000
theorem rule_ff8081819ff54a6401a0805fab9270b9 (fen : Nat) :
    fine_ff8081819ff54a6401a0805fab9270b9 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a0805fab9270b9 19999, fine_ff8081819ff54a6401a0805fab9270b9 20000, fine_ff8081819ff54a6401a0805fab9270b9 200000, fine_ff8081819ff54a6401a0805fab9270b9 200001) =
    (false, true, true, false) := by decide

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文
第四十条　违反本条例第十八条第二款第一项、第二项、第四项规定，装修垃圾投放管理责任人未公布装修垃圾收集点的位置以及开放时间、监督投诉方式等信息，未保持装修垃圾收集点的整洁，或者将装修垃圾交由未经依法核准的运输单位运输的，由城市管理部门责令限期改正；逾期不改正的，给予警告，可以并处二百元以上二千元以下罚款。
违反本条例第十八条第二款第二项规定，装修垃圾投放管理责任人未保持装修垃圾收集点正常使用的，由城市管理部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a08060baba70c8 := inBand 20000 200000
theorem rule_ff8081819ff54a6401a08060baba70c8 (fen : Nat) :
    fine_ff8081819ff54a6401a08060baba70c8 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a08060baba70c8 19999, fine_ff8081819ff54a6401a08060baba70c8 20000, fine_ff8081819ff54a6401a08060baba70c8 200000, fine_ff8081819ff54a6401a08060baba70c8 200001) =
    (false, true, true, false) := by decide

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文
第五十二条　违反本条例第三十六条第二款规定，施工单位拆除三层以上建（构）筑物未采用机械或者爆破方式拆除的，住房城乡建设部门应当责令改正，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808181842c27da0184329772081394 := inBand 1000000 3000000
theorem rule_ff808181842c27da0184329772081394 (fen : Nat) :
    fine_ff808181842c27da0184329772081394 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181842c27da0184329772081394 999999, fine_ff808181842c27da0184329772081394 1000000, fine_ff808181842c27da0184329772081394 3000000, fine_ff808181842c27da0184329772081394 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文
第六十六条　违反本条例第二十条规定，预拌混凝土生产单位未对原材料、配合比、混凝土质量等进行检验，或者未向采购方提供真实、有效和完整的质量证明文件的，由住房城乡建设部门责令改正，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80808172b5f6e30172f8f118351e31 := inBand 1000000 3000000
theorem rule_ff80808172b5f6e30172f8f118351e31 (fen : Nat) :
    fine_ff80808172b5f6e30172f8f118351e31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808172b5f6e30172f8f118351e31 999999, fine_ff80808172b5f6e30172f8f118351e31 1000000, fine_ff80808172b5f6e30172f8f118351e31 3000000, fine_ff80808172b5f6e30172f8f118351e31 3000001) =
    (false, true, true, false) := by decide

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文
第二十六条　鉴定委托人、利害关系人对房屋安全鉴定报告有异议的，可以向县级市、区住房城乡建设部门申请复核。
县级市、区住房城乡建设部门应当自收到复核申请之日起三十日内组织相关专家进行复核，并出具复核意见。
期限余量 · 「自收到复核申请之日起三十日内」
-/
def left_ff8081817cbae136017cc5f38035384b := remaining .day 30
theorem rule_ff8081817cbae136017cc5f38035384b (used : Nat) :
    (∃ r : Int, left_ff8081817cbae136017cc5f38035384b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817cbae136017cc5f38035384b .day 29, left_ff8081817cbae136017cc5f38035384b .day 30, left_ff8081817cbae136017cc5f38035384b .day 31, left_ff8081817cbae136017cc5f38035384b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文
第十四条　排水设施建设单位应当建立完整的排水设施建设项目竣工档案资料，并自竣工验收合格之日起十五日内，将排水设施建设项目竣工档案资料报排水管理机构备案。
排水设施建设项目竣工档案应当包括工程竣工验收报告、工程质量监督报告以及排水设施地理信息、排水管道内部视频检测等排水隐蔽工程竣工资料。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081819ff54ab801a0805f487d0ec7 := remaining .day 15
theorem rule_ff8081819ff54ab801a0805f487d0ec7 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0805f487d0ec7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54ab801a0805f487d0ec7 .day 14, left_ff8081819ff54ab801a0805f487d0ec7 .day 15, left_ff8081819ff54ab801a0805f487d0ec7 .day 16, left_ff8081819ff54ab801a0805f487d0ec7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文
第十九条　综合督导和专项督导按照下列程序和要求实施：
（一）确定督导事项，成立由三名以上督学组成的督导组；
（二）向被督导单位发出书面督导通知，向社会发布督导公告，明示督导时间、内容和要求等，采取暗访等方式的除外；
（三）被督导单位在规定时间内提交自评报告和相关材料；
（四）督导组审核被督导单位的自评报告和相关材料，确定督导重点；
（五）督导组通过听取汇报、查阅资料、教育活动观察、随堂听课、现场测试等方式实施现场考察；
（六）督导组采取座谈会、随机访谈、问卷调查等形式听取学生及其家长、教师和社会公众的意见；
（七）督导组进行评议，形成初步督导意见，向被督导单位反馈，被督导单位可以进行申辩；
（八）教育督导主管部门根据初步督导意见和被督导单位的申辩进行综合分析，自督导结束之日起三十日内向被督导单位发出督导意见书。
被督导单位对督导意见书有异议的，可以在收到督导意见书之日起十五日内，向上一级教育督导主管部门申请复核。
期限余量 · 「自督导结束之日起三十日内」
-/
def left_ff8081818d736dae018dc44d9e663186 := remaining .day 30
theorem rule_ff8081818d736dae018dc44d9e663186 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018dc44d9e663186 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d736dae018dc44d9e663186 .day 29, left_ff8081818d736dae018dc44d9e663186 .day 30, left_ff8081818d736dae018dc44d9e663186 .day 31, left_ff8081818d736dae018dc44d9e663186 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文
第三十八条　违反本条例第十三条第一款规定，未取得旅行社业务经营许可，以行业协会、俱乐部、车友会、驴友会以及其他名义或者利用网络社交工具等手段从事旅游经营活动的，由旅游主管部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080816fbc57c1017098ea270b251b := inBand 1000000 10000000
theorem rule_ff8080816fbc57c1017098ea270b251b (fen : Nat) :
    fine_ff8080816fbc57c1017098ea270b251b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816fbc57c1017098ea270b251b 999999, fine_ff8080816fbc57c1017098ea270b251b 1000000, fine_ff8080816fbc57c1017098ea270b251b 10000000, fine_ff8080816fbc57c1017098ea270b251b 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文
第三十七条　有下列行为之一的，由档案行政管理部门或者有关主管部门予以警告，根据有关档案的价值和数量，对单位可以处一万元以上十万元以下的罚款；对个人可以处五百元以上五千元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）违反本条例第二十九条第二款规定，在利用档案馆的档案中，擅自提供、抄录、复制、公布、销毁属于国家所有的档案的；
（二）违反本条例第三十三条第三款规定，将档案出售、赠送给外国人的。
前款第二项有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_4028abcc61277793016128873a8d3eab := inBand 1000000 10000000
theorem rule_4028abcc61277793016128873a8d3eab (fen : Nat) :
    fine_4028abcc61277793016128873a8d3eab fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128873a8d3eab 999999, fine_4028abcc61277793016128873a8d3eab 1000000, fine_4028abcc61277793016128873a8d3eab 10000000, fine_4028abcc61277793016128873a8d3eab 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文
第十七条　水土保持技术服务机构违反本规定，伪造、篡改、虚报、瞒报数据，或者出具虚假报告的，由水行政主管部门责令改正，并处以五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8081819b697249019b722cbad449d1 := inBand 500000 5000000
theorem rule_ff8081819b697249019b722cbad449d1 (fen : Nat) :
    fine_ff8081819b697249019b722cbad449d1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819b697249019b722cbad449d1 499999, fine_ff8081819b697249019b722cbad449d1 500000, fine_ff8081819b697249019b722cbad449d1 5000000, fine_ff8081819b697249019b722cbad449d1 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文
第六十四条　违反本条例第五十六条第二款规定，实行排污许可管理的企业事业单位和其他生产经营者未对所排放的水污染物开展自行监测，或者未保存原始监测记录和管理台账的，由生态环境部门责令改正，处以二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0805e65c40ec0 := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a0805e65c40ec0 (fen : Nat) :
    fine_ff8081819ff54ab801a0805e65c40ec0 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0805e65c40ec0 1999999, fine_ff8081819ff54ab801a0805e65c40ec0 2000000, fine_ff8081819ff54ab801a0805e65c40ec0 20000000, fine_ff8081819ff54ab801a0805e65c40ec0 20000001) =
    (false, true, true, false) := by decide

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文
第四十八条　违反本条例第三十九条第一款规定，未按照防汛指挥机构的紧急处理决定处置施工围堰、临时阻水设施，或者施工结束后未及时清理现场、清除施工围堰等遗留物的，由水行政主管部门责令限期改正，处以一万元以上十万元以下罚款；逾期不改正的，由水行政主管部门代为实施，所需费用由违法者承担。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181927f09310192b30218130802 := inBand 1000000 10000000
theorem rule_ff808181927f09310192b30218130802 (fen : Nat) :
    fine_ff808181927f09310192b30218130802 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f09310192b30218130802 999999, fine_ff808181927f09310192b30218130802 1000000, fine_ff808181927f09310192b30218130802 10000000, fine_ff808181927f09310192b30218130802 10000001) =
    (false, true, true, false) := by decide

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文
第十四条　使用财政资金的测绘项目和使用财政资金的建设工程测绘项目，发展改革部门在批准立项前应当征求同级测绘主管部门的意见；财政部门在审核未经立项的测绘项目、购置遥感影像资料或者进行测绘航空摄影的预算支出时，应当征求同级测绘主管部门的意见。测绘主管部门应当自收到征求意见材料之日起五个工作日内反馈意见。
已有适宜测绘成果可供利用，不需进行测绘或者购置的，相关部门应当加强协调，避免重复投入。
期限余量 · 「自收到征求意见材料之日起五个工作日内」
-/
def left_ff8081818c24e05b018ca3fbd8cb6adc := remaining .workday 5
theorem rule_ff8081818c24e05b018ca3fbd8cb6adc (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ca3fbd8cb6adc .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818c24e05b018ca3fbd8cb6adc .workday 4, left_ff8081818c24e05b018ca3fbd8cb6adc .workday 5, left_ff8081818c24e05b018ca3fbd8cb6adc .workday 6, left_ff8081818c24e05b018ca3fbd8cb6adc .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文
第四十条　违反本条例第二十一条规定，建设单位在海绵城市建设过程中违反相关强制性标准降低工程质量，或者擅自变更经施工图审查机构或者专家评审委员会审查通过的海绵城市设施设计内容进行施工的，由住房城乡建设或者其他有关部门责令改正，处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_ff8081818c24df58018ca3e8783938f7 := inBand 20000000 50000000
theorem rule_ff8081818c24df58018ca3e8783938f7 (fen : Nat) :
    fine_ff8081818c24df58018ca3e8783938f7 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8081818c24df58018ca3e8783938f7 19999999, fine_ff8081818c24df58018ca3e8783938f7 20000000, fine_ff8081818c24df58018ca3e8783938f7 50000000, fine_ff8081818c24df58018ca3e8783938f7 50000001) =
    (false, true, true, false) := by decide

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文
第五十七条　违反本条例第三十四条第二款规定，民宿、农家乐等场所未在客房内设置逃生路线示意图，配备逃生器材及其使用说明，并设置明显标识或者放置在醒目位置的，由消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819150415e01919d62bae86f53 := inBand 100000 500000
theorem rule_ff8081819150415e01919d62bae86f53 (fen : Nat) :
    fine_ff8081819150415e01919d62bae86f53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819150415e01919d62bae86f53 99999, fine_ff8081819150415e01919d62bae86f53 100000, fine_ff8081819150415e01919d62bae86f53 500000, fine_ff8081819150415e01919d62bae86f53 500001) =
    (false, true, true, false) := by decide

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文
第五十三条　违反本条例第三十九条第二款、第四十条第一款规定，擅自占用或者改变湿地用途的，由湿地行政主管部门责令限期恢复原状，处以非法占用或者改变用途湿地每平方米一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff808081777d07c501777f814214030a := inBand 10000 20000
theorem rule_ff808081777d07c501777f814214030a (fen : Nat) :
    fine_ff808081777d07c501777f814214030a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff808081777d07c501777f814214030a 9999, fine_ff808081777d07c501777f814214030a 10000, fine_ff808081777d07c501777f814214030a 20000, fine_ff808081777d07c501777f814214030a 20001) =
    (false, true, true, false) := by decide

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文
第十七条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内，将竣工验收情况按照国家有关规定报燃气主管部门备案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081818a1cb709018a2505a6942139 := remaining .day 15
theorem rule_ff8081818a1cb709018a2505a6942139 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb709018a2505a6942139 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818a1cb709018a2505a6942139 .day 14, left_ff8081818a1cb709018a2505a6942139 .day 15, left_ff8081818a1cb709018a2505a6942139 .day 16, left_ff8081818a1cb709018a2505a6942139 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文
第十一条　业主委员会成员应当由热心公益事业、责任心强、具有一定组织能力的业主担任。业主委员会成员候选人的资格应当符合法律、法规的规定和业主大会议事规则的约定。业主委员会成员候选人名单应当予以公示，当选人名单应当予以公布。
业主委员会成员资格终止的，应当自终止之日起三日内将其保管的档案资料、印章以及其他属于全体业主所有的财物移交业主委员会。
期限余量 · 「自终止之日起三日内」
-/
def left_ff8081817cbadfae017cc5fc5d783a3d := remaining .day 3
theorem rule_ff8081817cbadfae017cc5fc5d783a3d (used : Nat) :
    (∃ r : Int, left_ff8081817cbadfae017cc5fc5d783a3d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817cbadfae017cc5fc5d783a3d .day 2, left_ff8081817cbadfae017cc5fc5d783a3d .day 3, left_ff8081817cbadfae017cc5fc5d783a3d .day 4, left_ff8081817cbadfae017cc5fc5d783a3d .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文
第十六条　生态补偿资金申报的审核结果应当通过政务网站、公示栏等进行公示；公示时间不少于十五日。
对审核结果有异议的，应当在公示期内向审核部门书面提出申请；审核部门收到异议申请后应当会同有关部门进行复核，并自公示结束之日起十五日内将复核结果书面告知申请人。
生态补偿资金申报的审核结果应当在公示结束后或者异议处理完毕后报送同级财政部门。
期限余量 · 「自公示结束之日起十五日内」
-/
def left_2c90e5ba6a291d8f016a68cda3cd0784 := remaining .day 15
theorem rule_2c90e5ba6a291d8f016a68cda3cd0784 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016a68cda3cd0784 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba6a291d8f016a68cda3cd0784 .day 14, left_2c90e5ba6a291d8f016a68cda3cd0784 .day 15, left_2c90e5ba6a291d8f016a68cda3cd0784 .day 16, left_2c90e5ba6a291d8f016a68cda3cd0784 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文
第五十八条　违反本条例第二十四条、第二十五条规定，将已经分类的生活垃圾混合收集、运输的，由环境卫生行政管理部门责令改正，处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab801a080601d340ed1 := inBand 500000 5000000
theorem rule_ff8081819ff54ab801a080601d340ed1 (fen : Nat) :
    fine_ff8081819ff54ab801a080601d340ed1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a080601d340ed1 499999, fine_ff8081819ff54ab801a080601d340ed1 500000, fine_ff8081819ff54ab801a080601d340ed1 5000000, fine_ff8081819ff54ab801a080601d340ed1 5000001) =
    (false, true, true, false) := by decide

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文
第二十二条　电梯使用单位应当依法办理电梯使用登记；电梯使用单位发生变更的，自变更之日起三十日内向市场监督管理部门办理变更登记。
电梯使用单位变更时，应当移交完整的电梯安全技术档案等相关资料。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081817e008eb5017e0a48f8f02661 := remaining .day 30
theorem rule_ff8081817e008eb5017e0a48f8f02661 (used : Nat) :
    (∃ r : Int, left_ff8081817e008eb5017e0a48f8f02661 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e008eb5017e0a48f8f02661 .day 29, left_ff8081817e008eb5017e0a48f8f02661 .day 30, left_ff8081817e008eb5017e0a48f8f02661 .day 31, left_ff8081817e008eb5017e0a48f8f02661 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文
第十七条　社区戒毒康复人员应当自收到决定书之日起十五日内，到执行地镇人民政府、街道办事处报到；无正当理由逾期不报到的，视为拒绝接受社区戒毒康复。
社区戒毒康复期限自社区戒毒康复人员向执行地镇人民政府、街道办事处报到之日起计算。
期限余量 · 「自收到决定书之日起十五日内」
-/
def left_4028abcc61277793016127c6abfb077b := remaining .day 15
theorem rule_4028abcc61277793016127c6abfb077b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c6abfb077b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127c6abfb077b .day 14, left_4028abcc61277793016127c6abfb077b .day 15, left_4028abcc61277793016127c6abfb077b .day 16, left_4028abcc61277793016127c6abfb077b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文
第十二条　违反本条例第九条规定，从事婚丧喜庆服务的单位或者个人在禁止燃放烟花爆竹的区域内提供代为购买、燃放烟花爆竹相关服务的，由公安机关责令改正，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a0805edb900ec5 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a0805edb900ec5 (fen : Nat) :
    fine_ff8081819ff54ab801a0805edb900ec5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a0805edb900ec5 99999, fine_ff8081819ff54ab801a0805edb900ec5 100000, fine_ff8081819ff54ab801a0805edb900ec5 500000, fine_ff8081819ff54ab801a0805edb900ec5 500001) =
    (false, true, true, false) := by decide

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文
第三十四条　违反本条例第二十三条第二款规定，损坏和擅自移动蔬菜基地标志的，由农业行政部门责令恢复原状，并可以处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_4028abcc61277793016127cf88ba0f65 := inBand 20000 100000
theorem rule_4028abcc61277793016127cf88ba0f65 (fen : Nat) :
    fine_4028abcc61277793016127cf88ba0f65 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc61277793016127cf88ba0f65 19999, fine_4028abcc61277793016127cf88ba0f65 20000, fine_4028abcc61277793016127cf88ba0f65 100000, fine_4028abcc61277793016127cf88ba0f65 100001) =
    (false, true, true, false) := by decide

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文
第三十一条　违反本条例第十七条第二款规定，擅自搭棚、设摊、设点、扩大经营面积的，由景区管理机构责令限期改正，逾期不改正的，处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebf3ae22844d4 := inBand 50000 500000
theorem rule_ff8080816eb1afb8016ebf3ae22844d4 (fen : Nat) :
    fine_ff8080816eb1afb8016ebf3ae22844d4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf3ae22844d4 49999, fine_ff8080816eb1afb8016ebf3ae22844d4 50000, fine_ff8080816eb1afb8016ebf3ae22844d4 500000, fine_ff8080816eb1afb8016ebf3ae22844d4 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
