import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文
第二十七条　有关部门应当公布依法确需保留的证明事项清单，逐项列明设定依据、索要单位、开具单位、办理指南等。清单之外，政府部门、公用企事业单位和服务机构不得索要证明。新证明事项实施或者原有证明事项取消之日起七个工作日内，有关部门应当完成清单更新。
市、县级市（区）人民政府及其有关部门应当加强证明的互认共享，不得重复向市场主体索要证明。
按照国家和省有关规定，全面推行证明事项和涉企经营许可事项告知承诺制。有关部门应当编制职责范围内实行告知承诺制的事项目录和办事指南，制作承诺书格式文本，并在本部门对外服务场所、政务服务中心以及相关网站进行公布，方便申请人查阅、下载和索取。
有关部门应当在国家和省规定的期限内，对承诺人的承诺履行情况进行核查。在核查或者日常监管中发现承诺人故意隐瞒真实情况，提供虚假承诺的，有关部门应当依法终止办理、责令限期整改、撤销行政决定或者予以行政处罚，并按照规定纳入信用记录。构成犯罪的，依法追究刑事责任。
期限余量 · 「七个工作日内」
-/
def left_ff808181927f127601967be706871d6f := remaining .workday 7
theorem rule_ff808181927f127601967be706871d6f (used : Nat) :
    (∃ r : Int, left_ff808181927f127601967be706871d6f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181927f127601967be706871d6f .workday 6, left_ff808181927f127601967be706871d6f .workday 7, left_ff808181927f127601967be706871d6f .workday 8, left_ff808181927f127601967be706871d6f .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文
第二十八条　建设单位在销售物业前，应当参照市住宅物业管理主管部门提供的范本制定前期物业服务合同和临时管理规约；建设单位修改范本的，不得侵害物业买受人的合法权益。
建设单位在销售物业时，应当向物业买受人明示前期物业服务合同和临时管理规约，并予以说明。
建设单位应当自前期物业服务合同签订之日起十五日内，将前期物业服务合同和临时管理规约报送县级市（区）住宅物业管理主管部门备案。
期限余量 · 「自前期物业服务合同签订之日起十五日内」
-/
def left_ff808181971b83ab0197c4b5ea7e42c9 := remaining .day 15
theorem rule_ff808181971b83ab0197c4b5ea7e42c9 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab0197c4b5ea7e42c9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181971b83ab0197c4b5ea7e42c9 .day 14, left_ff808181971b83ab0197c4b5ea7e42c9 .day 15, left_ff808181971b83ab0197c4b5ea7e42c9 .day 16, left_ff808181971b83ab0197c4b5ea7e42c9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文
第四十四条　违反本条例第二十三条规定，资助建设的体育场地设施、捐赠的体育场地设施、居民住宅区体育场地设施、经营性体育场地设施管理维护单位未履行职责的，由体育主管部门责令限期改正；逾期不改正的，给予警告，可以并处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff808181857bc62f018585396669132e := inBand 500000 3000000
theorem rule_ff808181857bc62f018585396669132e (fen : Nat) :
    fine_ff808181857bc62f018585396669132e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181857bc62f018585396669132e 499999, fine_ff808181857bc62f018585396669132e 500000, fine_ff808181857bc62f018585396669132e 3000000, fine_ff808181857bc62f018585396669132e 3000001) =
    (false, true, true, false) := by decide

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文
第五十条　违反本条例第十条第三款规定，侵占住宅区养老服务设施或者擅自改变其用途的，由民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，处三万元以上十万元以下罚款。
违反本条例第十条第三款规定，擅自拆除住宅区养老服务设施的，由民政部门责令限期改正；逾期不改正的，责令退还建设补贴和有关费用，处五万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081819b697249019b73968b770412 := inBand 3000000 10000000
theorem rule_ff8081819b697249019b73968b770412 (fen : Nat) :
    fine_ff8081819b697249019b73968b770412 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819b697249019b73968b770412 2999999, fine_ff8081819b697249019b73968b770412 3000000, fine_ff8081819b697249019b73968b770412 10000000, fine_ff8081819b697249019b73968b770412 10000001) =
    (false, true, true, false) := by decide

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文
第三十七条　违反本条例第十八条第二款规定，畜禽养殖户未建设与养殖规模相适应的污染防治配套设施，也未委托其他生产经营主体对畜禽养殖废弃物进行综合利用和无害化处理，或者建设的污染防治配套设施未正常运行的，由生态环境主管部门责令限期改正，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181a1440cda01a19a98ec307f07 := inBand 100000 1000000
theorem rule_ff808181a1440cda01a19a98ec307f07 (fen : Nat) :
    fine_ff808181a1440cda01a19a98ec307f07 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181a1440cda01a19a98ec307f07 99999, fine_ff808181a1440cda01a19a98ec307f07 100000, fine_ff808181a1440cda01a19a98ec307f07 1000000, fine_ff808181a1440cda01a19a98ec307f07 1000001) =
    (false, true, true, false) := by decide

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文
第五十八条　市人民代表大会及其常务委员会制定的地方性法规，应当自通过之日起十五日内报请省人民代表大会常务委员会批准。
报请批准时，应当按照格式和数量要求提交报请批准地方性法规的书面报告、地方性法规文本及其说明、必要的参阅资料。报请批准地方性法规的书面报告，应当由常务委员会主任签署。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff8081818f19d3bc018f61f1d4535e7c := remaining .day 15
theorem rule_ff8081818f19d3bc018f61f1d4535e7c (used : Nat) :
    (∃ r : Int, left_ff8081818f19d3bc018f61f1d4535e7c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818f19d3bc018f61f1d4535e7c .day 14, left_ff8081818f19d3bc018f61f1d4535e7c .day 15, left_ff8081818f19d3bc018f61f1d4535e7c .day 16, left_ff8081818f19d3bc018f61f1d4535e7c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文
第十七条　保护规划报送审批前，组织编制机关应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求有关部门、专家和公众的意见。公告的时间不得少于三十日。
保护规划应当自批准之日起三十日内，在政府网站和当地主要新闻媒体上公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_2c90e5bb65c68cfd0167e01672444421 := remaining .day 30
theorem rule_2c90e5bb65c68cfd0167e01672444421 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167e01672444421 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb65c68cfd0167e01672444421 .day 29, left_2c90e5bb65c68cfd0167e01672444421 .day 30, left_2c90e5bb65c68cfd0167e01672444421 .day 31, left_2c90e5bb65c68cfd0167e01672444421 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文
第二十六条　违反本条例第十一条第二款规定，掩盖或者擅自移动垛田保护界桩或者标识牌的，由农业农村主管部门责令限期改正，处以五百元以上二千元以下罚款；涂改或者损毁垛田保护界桩或者标识牌的，由农业农村主管部门责令限期改正，处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff808181a1440cda01a19a98a5a27f00 := inBand 200000 500000
theorem rule_ff808181a1440cda01a19a98a5a27f00 (fen : Nat) :
    fine_ff808181a1440cda01a19a98a5a27f00 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181a1440cda01a19a98a5a27f00 199999, fine_ff808181a1440cda01a19a98a5a27f00 200000, fine_ff808181a1440cda01a19a98a5a27f00 500000, fine_ff808181a1440cda01a19a98a5a27f00 500001) =
    (false, true, true, false) := by decide

/- 《泰州市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b
原文
第十五条　违反本条例第九条第一款第一项至第四项规定，不遵守城市快速路通行规定的，由市公安机关交通管理部门对驾驶人处二百元罚款。
违反本条例第九条第一款第六项规定，在城市快速路上下人员、装卸货物的，由市公安机关交通管理部门对驾驶人处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818d736ac1018dc561d3aa3a5b := inBand 50000 200000
theorem rule_ff8081818d736ac1018dc561d3aa3a5b (fen : Nat) :
    fine_ff8081818d736ac1018dc561d3aa3a5b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818d736ac1018dc561d3aa3a5b 49999, fine_ff8081818d736ac1018dc561d3aa3a5b 50000, fine_ff8081818d736ac1018dc561d3aa3a5b 200000, fine_ff8081818d736ac1018dc561d3aa3a5b 200001) =
    (false, true, true, false) := by decide

/- 《泰州市市区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
原文
第十九条　违反本条例第十五条规定，从事婚庆、生日、庆典等礼仪服务的经营者在禁止燃放烟花爆竹的区域内，为服务对象提供购买、燃放烟花爆竹相关服务的，由公安机关处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff808181a1440cda01a19a9935067f0a := inBand 10000 100000
theorem rule_ff808181a1440cda01a19a9935067f0a (fen : Nat) :
    fine_ff808181a1440cda01a19a9935067f0a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181a1440cda01a19a9935067f0a 9999, fine_ff808181a1440cda01a19a9935067f0a 10000, fine_ff808181a1440cda01a19a9935067f0a 100000, fine_ff808181a1440cda01a19a9935067f0a 100001) =
    (false, true, true, false) := by decide

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文
第二十一条　鉴定委托人或者与房屋安全有利害关系的公民、法人和其他组织对鉴定结论有异议的，可以自收到鉴定报告之日起十五个工作日内，向原房屋安全鉴定机构申请复核。
期限余量 · 「自收到鉴定报告之日起十五个工作日内」
-/
def left_4028abcc61277793016127ce81320e79 := remaining .workday 15
theorem rule_4028abcc61277793016127ce81320e79 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ce81320e79 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127ce81320e79 .workday 14, left_4028abcc61277793016127ce81320e79 .workday 15, left_4028abcc61277793016127ce81320e79 .workday 16, left_4028abcc61277793016127ce81320e79 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文
第四十七条　违反本条例第十五条第五项规定，从建筑物、构筑物或者其他设施向外抛掷物品的，由城市管理部门责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff808181907351a5019076221d8c0566 := inBand 10000 100000
theorem rule_ff808181907351a5019076221d8c0566 (fen : Nat) :
    fine_ff808181907351a5019076221d8c0566 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181907351a5019076221d8c0566 9999, fine_ff808181907351a5019076221d8c0566 10000, fine_ff808181907351a5019076221d8c0566 100000, fine_ff808181907351a5019076221d8c0566 100001) =
    (false, true, true, false) := by decide

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文
第三十二条　违反本条例第十六条第二款规定，未依法规范设置排污口标志牌的，由环境保护行政主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127cf52ff0f39 := inBand 200000 1000000
theorem rule_4028abcc61277793016127cf52ff0f39 (fen : Nat) :
    fine_4028abcc61277793016127cf52ff0f39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127cf52ff0f39 199999, fine_4028abcc61277793016127cf52ff0f39 200000, fine_4028abcc61277793016127cf52ff0f39 1000000, fine_4028abcc61277793016127cf52ff0f39 1000001) =
    (false, true, true, false) := by decide

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文
第三十四条　违反本条例第二十二条第四款规定，携带电动自行车或者其蓄电池进入载人电梯的，由消防救援机构责令改正，可以处警告或者一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081818793d8520187bb3df3b8439f := inBand 10000 50000
theorem rule_ff8081818793d8520187bb3df3b8439f (fen : Nat) :
    fine_ff8081818793d8520187bb3df3b8439f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818793d8520187bb3df3b8439f 9999, fine_ff8081818793d8520187bb3df3b8439f 10000, fine_ff8081818793d8520187bb3df3b8439f 50000, fine_ff8081818793d8520187bb3df3b8439f 50001) =
    (false, true, true, false) := by decide

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文
第二十三条　供电企业应当依法履行电力普遍服务义务，增强电力服务能力，减少因供电设施检修和供电系统故障对用户中断供电的次数，缩短停电持续时间。
供电企业应当指导用户安全、节约、有序用电，建立完善电力服务平台，为用户提供用电业务咨询、查询和报修等服务，受理用户投诉。
因自然灾害、人为损坏等毁坏公用供电设施造成断电事故的，供电企业应当派员到达现场抢修。维修人员到达抢修现场的时限，自接到报修之时起，城区范围不超过四十五分钟，农村地区不超过九十分钟。因天气恶劣、交通堵塞等客观原因无法在规定时限内到达现场的，应当及时向用户作出解释。
对用户的投诉，供电企业应当自接到投诉之日起七个工作日内提出处理意见并答复用户。
期限余量 · 「自接到投诉之日起七个工作日内」
-/
def left_ff80818199e72d6e019a5708594131b0 := remaining .workday 7
theorem rule_ff80818199e72d6e019a5708594131b0 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a5708594131b0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818199e72d6e019a5708594131b0 .workday 6, left_ff80818199e72d6e019a5708594131b0 .workday 7, left_ff80818199e72d6e019a5708594131b0 .workday 8, left_ff80818199e72d6e019a5708594131b0 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c
原文
第二十四条　电梯检验、检测机构应当在本市首次开展电梯检验、检测业务前，将单位名称、主要负责人、资质范围、固定办公场所和检验、检测人员等相关信息书面告知市市场监督管理部门。相关信息发生变更的，应当自变更之日起十日内，书面告知市市场监督管理部门。
期限余量 · 「自变更之日起十日内」
-/
def left_ff8081819150415e01919d8f12b4708c := remaining .day 10
theorem rule_ff8081819150415e01919d8f12b4708c (used : Nat) :
    (∃ r : Int, left_ff8081819150415e01919d8f12b4708c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819150415e01919d8f12b4708c .day 9, left_ff8081819150415e01919d8f12b4708c .day 10, left_ff8081819150415e01919d8f12b4708c .day 11, left_ff8081819150415e01919d8f12b4708c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文
第四十条　违反本条例第三十三条规定，设计或者施工绿地地下空间项目未留有符合植物生长要求的覆土层，影响树木正常生长和绿地使用功能的，由绿化行政主管部门责令限期改正；逾期不改正的，按照建设面积处每平方米五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081819ff541ea01a084fe1dbf36dc := inBand 50000 100000
theorem rule_ff8081819ff541ea01a084fe1dbf36dc (fen : Nat) :
    fine_ff8081819ff541ea01a084fe1dbf36dc fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819ff541ea01a084fe1dbf36dc 49999, fine_ff8081819ff541ea01a084fe1dbf36dc 50000, fine_ff8081819ff541ea01a084fe1dbf36dc 100000, fine_ff8081819ff541ea01a084fe1dbf36dc 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
