import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文
第十四条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知之日起三日内，向同级人民政府申请复议，人民政府应当自接到申请复议书之日起三日内作出决定。
期限余量 · 「自接到决定通知之日起三日内」
-/
def left_4028abcc6127779301612837464776c6 := remaining .day 3
theorem rule_4028abcc6127779301612837464776c6 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612837464776c6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612837464776c6 .day 2, left_4028abcc6127779301612837464776c6 .day 3, left_4028abcc6127779301612837464776c6 .day 4, left_4028abcc6127779301612837464776c6 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文
第四十条　违反本条例第二十六条第二款规定，侵权人继续侵犯同一专利权、扰乱市场秩序的，由负责专利执法的部门责令改正，没收违法所得，可以并处违法所得二倍以上四倍以下的罚款；没有违法所得的，可以处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181927f09310192acdd9e576c8f := inBand 1000000 10000000
theorem rule_ff808181927f09310192acdd9e576c8f (fen : Nat) :
    fine_ff808181927f09310192acdd9e576c8f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f09310192acdd9e576c8f 999999, fine_ff808181927f09310192acdd9e576c8f 1000000, fine_ff808181927f09310192acdd9e576c8f 10000000, fine_ff808181927f09310192acdd9e576c8f 10000001) =
    (false, true, true, false) := by decide

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文
第六十二条　违反本条例规定，经考核取得医师资格的中医（专长）医师超出注册的执业范围从事医疗活动的，由县级以上人民政府中医药主管部门责令改正，没收违法所得，并处一万元以上三万元以下罚款；情节严重的，责令暂停六个月以上一年以下执业活动直至吊销医师执业证书。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818180a22501818e9ee8dd666b := inBand 1000000 3000000
theorem rule_ff8081818180a22501818e9ee8dd666b (fen : Nat) :
    fine_ff8081818180a22501818e9ee8dd666b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818180a22501818e9ee8dd666b 999999, fine_ff8081818180a22501818e9ee8dd666b 1000000, fine_ff8081818180a22501818e9ee8dd666b 3000000, fine_ff8081818180a22501818e9ee8dd666b 3000001) =
    (false, true, true, false) := by decide

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文
第二十条　在云台山景区重点保护区内进行下列活动，应当经云台山景区管理委员会审核后，依照有关法律、法规的规定，报有关行政主管部门批准：
（一）摆摊设点；
（二）从事餐饮、住宿、运输经营活动；
（三）采伐林木、采集物种标本和野生药材；
（四）攀岩、滑翔活动或者拍摄影视剧、广告；
（五）拓印碑碣石刻；
（六）其他影响生态和景观的活动。
云台山景区管理委员会应当自受理活动申请之日起十五个工作日内作出审核决定。
在云台山景区建设控制区内进行本条第一款第（一）至（六）项活动的，按照国家有关规定执行。
期限余量 · 「自受理活动申请之日起十五个工作日内」
-/
def left_ff8081819ff541ea01a040e2766e531a := remaining .workday 15
theorem rule_ff8081819ff541ea01a040e2766e531a (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a040e2766e531a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819ff541ea01a040e2766e531a .workday 14, left_ff8081819ff541ea01a040e2766e531a .workday 15, left_ff8081819ff541ea01a040e2766e531a .workday 16, left_ff8081819ff541ea01a040e2766e531a .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文
第十四条　产品质量监督检查所需样品由被检验方按照国家和省有关规定提供。
产品质量监督部门应当自检验报告作出或收到之日起五个工作日内通知被检验方，也可以委托质量检验机构通知被检验方，并告知其申请复检的权利。
被检验方对检验结果有异议的，可在收到检验结果之日起十五日内，向实施监督检查的产品质量监督部门或者其上级部门申请复检。受理申请的部门可以指定原产品质量检验机构复检，申请人要求更换检验机构的，受理申请的部门应当指定其他法定产品质量检验机构复检。复检使用原抽样备用样品，复检结论为终局检验结论。所需费用由申请人预付，最终由责任方承担。
对检验结果如无异议，样品除检验损耗部分外，应当在前款规定的异议期满之日起七日内通知被检验方取回。
期限余量 · 「自检验报告作出或收到之日起五个工作日内」
-/
def left_4028abcc612777930161284031007fb0 := remaining .workday 5
theorem rule_4028abcc612777930161284031007fb0 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284031007fb0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161284031007fb0 .workday 4, left_4028abcc612777930161284031007fb0 .workday 5, left_4028abcc612777930161284031007fb0 .workday 6, left_4028abcc612777930161284031007fb0 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文
第二十二条　经营性人力资源服务机构设立分支机构的，应当自登记办理完毕之日起十五日内，书面报告分支机构所在地县级以上人民政府人力资源社会保障部门。
经营性人力资源服务机构变更名称、住所、法定代表人或者终止经营活动的，应当自变更登记或者注销登记办理完毕之日起十五日内，书面报告登记地县级以上人民政府人力资源社会保障部门。
期限余量 · 「自变更登记或者注销登记办理完毕之日起十五日内」
-/
def left_ff808181844230ec01847ad060c233cb := remaining .day 15
theorem rule_ff808181844230ec01847ad060c233cb (used : Nat) :
    (∃ r : Int, left_ff808181844230ec01847ad060c233cb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181844230ec01847ad060c233cb .day 14, left_ff808181844230ec01847ad060c233cb .day 15, left_ff808181844230ec01847ad060c233cb .day 16, left_ff808181844230ec01847ad060c233cb .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文
第二十条　人工影响天气作业和试验用的专用装备（含高射炮、火箭发射装置、炮弹、火箭弹、焰弹及其发射装置和催化剂播撒装置等），必须符合国家有关强制性技术标准，并由省气象主管机构按照政府采购的有关规定统一组织采购。
禁止将人工影响天气专用装备转让给非人工影响天气作业组织和个人；禁止将人工影响天气专用装备用于与人工影响天气无关的活动；作业组织之间转让人工影响天气专用装备应当自转让之日起三十日内向省气象主管机构备案。
期限余量 · 「自转让之日起三十日内」
-/
def left_ff808181971b897301975ddbe25a7154 := remaining .day 30
theorem rule_ff808181971b897301975ddbe25a7154 (used : Nat) :
    (∃ r : Int, left_ff808181971b897301975ddbe25a7154 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b897301975ddbe25a7154 .day 29, left_ff808181971b897301975ddbe25a7154 .day 30, left_ff808181971b897301975ddbe25a7154 .day 31, left_ff808181971b897301975ddbe25a7154 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文
第二十二条　代表收到建议、批评和意见办理情况的答复，应当在十个工作日内，通过代表建议、批评和意见网上处理系统或者信函等方式向省人大常委会代表工作机构和承办单位反馈意见。
代表对答复不满意的，应当说明理由，并提出具体的意见和要求，承办单位应当在一个月内再次办理并答复代表。
代表对承办单位的再次答复仍不满意的，省人大常委会代表工作机构应当组织有关单位及相关专家进行评估，承办单位应当根据评估意见进行处理。
期限余量 · 「十个工作日内」
-/
def left_4028abcc612777930161282ed230723b := remaining .workday 10
theorem rule_4028abcc612777930161282ed230723b (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282ed230723b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161282ed230723b .workday 9, left_4028abcc612777930161282ed230723b .workday 10, left_4028abcc612777930161282ed230723b .workday 11, left_4028abcc612777930161282ed230723b .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文
第十一条　省人大常委会主任会议提出的重大事项的议案、报告，直接提请省人大常委会会议审议。
省人民政府、省监察委员会、省高级人民法院、省人民检察院提出的重大事项的议案、报告，由省人大常委会主任会议决定提请省人大常委会会议审议，或者先交省人大有关专门委员会审议、省人大常委会有关工作机构和办事机构办理，提出报告，再提请省人大常委会会议审议。
省人大专门委员会，受省人大常委会主任会议委托的省人大常委会工作机构、办事机构提出的重大事项的议案、报告，由省人大常委会主任会议决定提请省人大常委会会议审议。
省人大常委会组成人员五人以上联名提出的重大事项的议案，由省人大常委会主任会议决定是否提请省人大常委会会议审议，或者先交省人大有关专门委员会审议、省人大常委会有关工作机构和办事机构办理，提出报告，再决定是否提请省人大常委会会议审议。
省人大有关专门委员会，省人大常委会有关工作机构、办事机构在接到省人大常委会主任会议交付的重大事项的议案、报告后三十日内审议或者办理完毕，并将审议或者办理意见向省人大常委会主任会议报告。
期限余量 · 「三十日内」
-/
def left_ff80818187c296200187c5d0b46b12e2 := remaining .day 30
theorem rule_ff80818187c296200187c5d0b46b12e2 (used : Nat) :
    (∃ r : Int, left_ff80818187c296200187c5d0b46b12e2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818187c296200187c5d0b46b12e2 .day 29, left_ff80818187c296200187c5d0b46b12e2 .day 30, left_ff80818187c296200187c5d0b46b12e2 .day 31, left_ff80818187c296200187c5d0b46b12e2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文
第二十五条　价格监督检查机构实施行政处罚，应当作出《处罚决定书》。《处罚决定书》应当在宣告后当场交付当事人。当事人不在场的，应当在七日内将《处罚决定书》直接送达当事人。当事人拒收的，送达人应当邀请有关人员到场，在送达回证上写明情况，由送达人、见证人签名或盖章，把《处罚决定书》留在当事人住处或收发部门，即视为送达。
被处罚单位和个人应当自接到《处罚决定书》之日起十五日内，将罚没款上缴指定的罚没帐户。
期限余量 · 「自接到《处罚决定书》之日起十五日内」
-/
def left_ff8081818e750883018f03c76a011eee := remaining .day 15
theorem rule_ff8081818e750883018f03c76a011eee (used : Nat) :
    (∃ r : Int, left_ff8081818e750883018f03c76a011eee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818e750883018f03c76a011eee .day 14, left_ff8081818e750883018f03c76a011eee .day 15, left_ff8081818e750883018f03c76a011eee .day 16, left_ff8081818e750883018f03c76a011eee .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第三十条　企业应当自工资专项集体合同生效之日起五日内以适当方式向全体职工公布；企业工会应当及时将合同文本等相关资料报送上一级工会。
期限余量 · 「自工资专项集体合同生效之日起五日内」
-/
def left_4028abcc61277793016127ec05092bb6 := remaining .day 5
theorem rule_4028abcc61277793016127ec05092bb6 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ec05092bb6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127ec05092bb6 .day 4, left_4028abcc61277793016127ec05092bb6 .day 5, left_4028abcc61277793016127ec05092bb6 .day 6, left_4028abcc61277793016127ec05092bb6 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文
第十九条　企业应当自集体合同生效之日起十日内向全体职工公布集体合同文本。
期限余量 · 「自集体合同生效之日起十日内」
-/
def left_4028abcc61277793016127dc5d9c1b26 := remaining .day 10
theorem rule_4028abcc61277793016127dc5d9c1b26 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dc5d9c1b26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127dc5d9c1b26 .day 9, left_4028abcc61277793016127dc5d9c1b26 .day 10, left_4028abcc61277793016127dc5d9c1b26 .day 11, left_4028abcc61277793016127dc5d9c1b26 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文
第二十三条　供水、供电、供气、供热、排水、污水处理、通信、邮政等公用企业事业单位，应当公开服务范围、服务标准、服务流程、办理时限、资费标准等信息。鼓励公用企业事业单位全面实施网上办理业务，推广应用互联网提供线上咨询、报装、查询、缴费、联合报装、报修等服务，推行不动产登记与供水、供电、供气等公用服务事项变更联动办理。公用企业事业单位不得强迫经营主体接受不合理的服务条件，不得以任何名义收取不合理费用。
鼓励公用企业事业单位为经营主体提供全程代办服务，优化办理流程、简化报装材料、压减办理时限。公用企业事业单位对供水、供气、低压用户供电、供热服务事项，应当自报装之日起三个工作日内办结。
有关部门应当加强对公用企业事业单位服务可靠性的监管，确保公用企业事业单位服务设施正常、稳定运行，供应质量符合规定。
县级以上人民政府自然资源、住房城乡建设、公安、城市管理、园林绿化、交通运输等有关部门应当优化水电气热等相关行政审批流程，实行并联审批，提高审批效率，为公用企业事业单位便民服务提供便利。
期限余量 · 「自报装之日起三个工作日内」
-/
def left_ff8081819aedd63e019b4e05f1ab0e20 := remaining .workday 3
theorem rule_ff8081819aedd63e019b4e05f1ab0e20 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b4e05f1ab0e20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081819aedd63e019b4e05f1ab0e20 .workday 2, left_ff8081819aedd63e019b4e05f1ab0e20 .workday 3, left_ff8081819aedd63e019b4e05f1ab0e20 .workday 4, left_ff8081819aedd63e019b4e05f1ab0e20 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第三十一条　职工应当持提取证明向住房公积金管理中心申请提取住房公积金。住房公积金管理中心应当自受理之日起二个工作日内作出准予提取或者不准提取的决定。符合本条例第二十八条规定准予提取的，通知受委托银行办理支付手续；不准予提取的，书面通知申请人，并说明理由。
期限余量 · 「自受理之日起二个工作日内」
-/
def left_4028abcc61277793016127df1e481df4 := remaining .workday 2
theorem rule_4028abcc61277793016127df1e481df4 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127df1e481df4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_4028abcc61277793016127df1e481df4 .workday 1, left_4028abcc61277793016127df1e481df4 .workday 2, left_4028abcc61277793016127df1e481df4 .workday 3, left_4028abcc61277793016127df1e481df4 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文
第三十九条　经营高危险性体育项目的，应当向县级以上人民政府体育行政部门提出申请。
体育行政部门应当自受理申请之日起三十日内进行实地核查，并作出批准或者不予批准的决定，予以批准的，应当发给许可证；不予批准的，应当书面通知申请人并说明理由。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_ff8081819aedd494019b4e0f059f30e1 := remaining .day 30
theorem rule_ff8081819aedd494019b4e0f059f30e1 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b4e0f059f30e1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd494019b4e0f059f30e1 .day 29, left_ff8081819aedd494019b4e0f059f30e1 .day 30, left_ff8081819aedd494019b4e0f059f30e1 .day 31, left_ff8081819aedd494019b4e0f059f30e1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第十六条　用电人对供电需求、供电质量、电价执行、电费收取等有异议的，有权向供电企业查询；供电企业应当自受理查询之日起五个工作日内答复。逾期不答复或者用电人对答复有异议的，用电人可以向当地电力行政管理、价格主管部门、电力监管机构或者市场监管部门投诉，有关部门应当按照各自职责依法处理。
期限余量 · 「自受理查询之日起五个工作日内」
-/
def left_ff8081819aedd63e019b4e0e1f8a0ea2 := remaining .workday 5
theorem rule_ff8081819aedd63e019b4e0e1f8a0ea2 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b4e0e1f8a0ea2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819aedd63e019b4e0e1f8a0ea2 .workday 4, left_ff8081819aedd63e019b4e0e1f8a0ea2 .workday 5, left_ff8081819aedd63e019b4e0e1f8a0ea2 .workday 6, left_ff8081819aedd63e019b4e0e1f8a0ea2 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文
第十二条　供销合作社社员（代表）大会是供销合作社的权力机构，由各级供销合作社理事会召集。召开社员（代表）大会，应当有全体社员（代表）总数三分之二以上出席。
基层供销合作社社员大会由本社全体社员组成，每年至少召开一次。有下列情形之一的，应当在二十日内召开临时社员大会：
（一）三分之一以上的社员提议；
（二）监事会提议；
（三）理事会决定；
（四）章程规定的其他情形。
供销合作社联合社代表大会每五年召开一次。理事会认为必要或者三分之一以上成员社提出请求的，可以决定提前或者延期举行代表大会。代表大会代表由成员社和成员单位选举或者推荐，每届任期五年。
期限余量 · 「二十日内」
-/
def left_ff8081819e48b3aa019ed885cf6447ea := remaining .day 20
theorem rule_ff8081819e48b3aa019ed885cf6447ea (used : Nat) :
    (∃ r : Int, left_ff8081819e48b3aa019ed885cf6447ea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819e48b3aa019ed885cf6447ea .day 19, left_ff8081819e48b3aa019ed885cf6447ea .day 20, left_ff8081819e48b3aa019ed885cf6447ea .day 21, left_ff8081819e48b3aa019ed885cf6447ea .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文
第五十七条　骗取高新技术产业发展项目资金和高新技术企业资格，享受相关优惠政策的，由认定的行政主管部门取消该项目和其资格，有违法所得的，没收其违法所得，并处违法所得一倍以上五倍以下罚款；没有违法所得的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127d883b11777 := inBand 2000000 5000000
theorem rule_4028abcc61277793016127d883b11777 (fen : Nat) :
    fine_4028abcc61277793016127d883b11777 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127d883b11777 1999999, fine_4028abcc61277793016127d883b11777 2000000, fine_4028abcc61277793016127d883b11777 5000000, fine_4028abcc61277793016127d883b11777 5000001) =
    (false, true, true, false) := by decide

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文
第四十二条　违反本条例第十二条第二款规定，未取得相应资质从事计算机信息系统工程设计、施工或者监理的，由信息化主管部门责令改正，没收违法所得，并处违法所得一倍以上三倍以下的罚款；没有违法所得的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127efefe62fc0 := inBand 200000 1000000
theorem rule_4028abcc61277793016127efefe62fc0 (fen : Nat) :
    fine_4028abcc61277793016127efefe62fc0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127efefe62fc0 199999, fine_4028abcc61277793016127efefe62fc0 200000, fine_4028abcc61277793016127efefe62fc0 1000000, fine_4028abcc61277793016127efefe62fc0 1000001) =
    (false, true, true, false) := by decide

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文
第三十条　违反本条例第十七条第一款规定，由市生态环境主管部门按照权限责令限期治理，处一万元以上十万元以下罚款；逾期未完成治理任务的，报经有批准权的人民政府批准，责令关闭。
违反本条例第十七条第二款规定，由信阳市人民政府依法取缔。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a040e2250046dd := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a040e2250046dd (fen : Nat) :
    fine_ff8081819ff54ab801a040e2250046dd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a040e2250046dd 999999, fine_ff8081819ff54ab801a040e2250046dd 1000000, fine_ff8081819ff54ab801a040e2250046dd 10000000, fine_ff8081819ff54ab801a040e2250046dd 10000001) =
    (false, true, true, false) := by decide

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文
第十四条　违反本条例第八条第一款规定，其大型活动尚未举办的，由公安机关责令限期补办手续，逾期不补办的，责令停止举办；未经公安机关批准而擅自举办活动的，责令停止活动，没收违法所得，可并处三千元以上五千元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def fine_4028abcc612777930161283cbbea7c32 := inBand 300000 500000
theorem rule_4028abcc612777930161283cbbea7c32 (fen : Nat) :
    fine_4028abcc612777930161283cbbea7c32 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_4028abcc612777930161283cbbea7c32 299999, fine_4028abcc612777930161283cbbea7c32 300000, fine_4028abcc612777930161283cbbea7c32 500000, fine_4028abcc612777930161283cbbea7c32 500001) =
    (false, true, true, false) := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文
第十二条　技防系统的设计、安装，应当符合技防系统防护风险等级和防护级别的要求，符合有关国家标准、行业标准或者地方标准，应当具备同公安机关联网的条件。
本条例第七条、第八条规定安装的技防系统的设计方案，按照国家规定应当经县级以上公安机关审核的，县级以上公安机关应当自收到设计方案之日起十五个工作日内组织专家对设计方案进行论证，提出审核意见。
期限余量 · 「自收到设计方案之日起十五个工作日内」
-/
def left_4028abcc6127779301612842e3a2025f := remaining .workday 15
theorem rule_4028abcc6127779301612842e3a2025f (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612842e3a2025f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc6127779301612842e3a2025f .workday 14, left_4028abcc6127779301612842e3a2025f .workday 15, left_4028abcc6127779301612842e3a2025f .workday 16, left_4028abcc6127779301612842e3a2025f .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文
第三十二条　公路标志由交通运输主管部门按照规定设置和管理；公路安全标志由公安交通管理部门按照规定设置和管理。
在公路及公路用地范围内设置广告牌（架）、宣传牌（架）及其他非公路标志和公路安全标志的，应当事先报经当地交通运输主管部门同意。对擅自设置的，应在五日内拆除。
期限余量 · 「五日内」
-/
def left_ff8081819aedd759019b4e0dfe41389b := remaining .day 5
theorem rule_ff8081819aedd759019b4e0dfe41389b (used : Nat) :
    (∃ r : Int, left_ff8081819aedd759019b4e0dfe41389b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819aedd759019b4e0dfe41389b .day 4, left_ff8081819aedd759019b4e0dfe41389b .day 5, left_ff8081819aedd759019b4e0dfe41389b .day 6, left_ff8081819aedd759019b4e0dfe41389b .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文
第十九条　新建城镇居住区配套建设社区养老服务设施，土地出让合同明确该设施权属归政府的，建设单位应当按照约定的移交方式，自竣工验收合格之日起九十日内将设施以及有关建设资料无偿移交所在地县级人民政府民政部门，用于开展非营利性养老服务。民政部门应当依法办理不动产权属转移登记并履行监管职责，确保养老服务用途。
期限余量 · 「自竣工验收合格之日起九十日内」
-/
def left_ff80818182ee363f0182ee60df8f0071 := remaining .day 90
theorem rule_ff80818182ee363f0182ee60df8f0071 (used : Nat) :
    (∃ r : Int, left_ff80818182ee363f0182ee60df8f0071 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff80818182ee363f0182ee60df8f0071 .day 89, left_ff80818182ee363f0182ee60df8f0071 .day 90, left_ff80818182ee363f0182ee60df8f0071 .day 91, left_ff80818182ee363f0182ee60df8f0071 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文
第七十九条　违反本条例第三十一条第五项规定，危害航道通航安全的，由交通运输主管部门责令限期改正，对单位处五千元以上五万元以下罚款，对个人处二百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819cf9f588019d99382ada1913 := inBand 20000 200000
theorem rule_ff8081819cf9f588019d99382ada1913 (fen : Nat) :
    fine_ff8081819cf9f588019d99382ada1913 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819cf9f588019d99382ada1913 19999, fine_ff8081819cf9f588019d99382ada1913 20000, fine_ff8081819cf9f588019d99382ada1913 200000, fine_ff8081819cf9f588019d99382ada1913 200001) =
    (false, true, true, false) := by decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文
第十四条　军人获得功勋荣誉表彰，退役军人事务部门收到转来的喜报后，应当在二十日内按照下列方式为其家庭送喜报：
（一）获得勋章、荣誉称号、一等战功、国家级表彰和军队一级表彰的，由省人民政府退役军人事务部门和省军区共同送达；
（二）获得二等战功、一等功、省部级表彰和军队二级表彰的，由设区的市人民政府退役军人事务部门和军分区（警备区）共同送达；
（三）获得三等战功、四等战功、二等功、三等功和军队三级表彰的，由县级人民政府退役军人事务部门和县（市、区）人民武装部共同送达。
军人获得功勋荣誉表彰的，当地人民政府可以结合实际情况发放奖励金。
期限余量 · 「二十日内」
-/
def left_ff8081818c24da9e018ca50d80906a91 := remaining .day 20
theorem rule_ff8081818c24da9e018ca50d80906a91 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018ca50d80906a91 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818c24da9e018ca50d80906a91 .day 19, left_ff8081818c24da9e018ca50d80906a91 .day 20, left_ff8081818c24da9e018ca50d80906a91 .day 21, left_ff8081818c24da9e018ca50d80906a91 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文
第五十五条　违反本条例规定，有第四十一条规定行为之一的，由县级交通运输主管部门责令停止违法行为，限期改正；逾期不改正的，处二百元以上二千元以下的罚款；给他人造成损害的，应当依法予以赔偿。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def fine_ff8081819aedd63e019b4e0e91060eb2 := inBand 20000 200000
theorem rule_ff8081819aedd63e019b4e0e91060eb2 (fen : Nat) :
    fine_ff8081819aedd63e019b4e0e91060eb2 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819aedd63e019b4e0e91060eb2 19999, fine_ff8081819aedd63e019b4e0e91060eb2 20000, fine_ff8081819aedd63e019b4e0e91060eb2 200000, fine_ff8081819aedd63e019b4e0e91060eb2 200001) =
    (false, true, true, false) := by decide

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文
第十六条　农民专业合作社应当置备成员名册，并报登记机关。成员名册载明的成员应当与实有成员一致。
农民专业合作社成员发生变更的，应当自本会计年度终了之日起九十日内向登记机关办理备案。
期限余量 · 「自本会计年度终了之日起九十日内」
-/
def left_ff80818198a7eafa0198ef818ff756c6 := remaining .day 90
theorem rule_ff80818198a7eafa0198ef818ff756c6 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198ef818ff756c6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff80818198a7eafa0198ef818ff756c6 .day 89, left_ff80818198a7eafa0198ef818ff756c6 .day 90, left_ff80818198a7eafa0198ef818ff756c6 .day 91, left_ff80818198a7eafa0198ef818ff756c6 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文
第十六条　劳动保障行政部门对违法行为的查处，应当自立案之日起三十日内结案，情况复杂确实需要延长的，经劳动保障行政部门负责人批准，可以适当延长，但延长时间最多不得超过三十日。
期限余量 · 「自立案之日起三十日内」
-/
def left_4028abcc6127779301612840a4e10026 := remaining .day 30
theorem rule_4028abcc6127779301612840a4e10026 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612840a4e10026 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612840a4e10026 .day 29, left_4028abcc6127779301612840a4e10026 .day 30, left_4028abcc6127779301612840a4e10026 .day 31, left_4028abcc6127779301612840a4e10026 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第六十四条　违反本条例规定，从事拦汊筑坝、围网和网箱养殖的，责令拆除，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a040e1cbc646d3 := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a040e1cbc646d3 (fen : Nat) :
    fine_ff8081819ff54ab801a040e1cbc646d3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a040e1cbc646d3 1999999, fine_ff8081819ff54ab801a040e1cbc646d3 2000000, fine_ff8081819ff54ab801a040e1cbc646d3 10000000, fine_ff8081819ff54ab801a040e1cbc646d3 10000001) =
    (false, true, true, false) := by decide

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文
第二十七条　有本条例第二十条第（一）项规定行为、不涉及文物的，由城市规划行政主管部门责令其停止损害，限期改正，并可处一万元以上五万元以下的罚款。造成损失的，应当赔偿损失。
有本条例第二十条第（二）项规定行为的，由文物行政主管部门责令其停止违法行为，限期采取补救措施，并依法处罚。
有本条例第二十条第（三）项规定行为的，由城市规划行政主管部门责令其停止违法行为，限期采取补救措施，并可处五千元以上二万元以下的罚款。
有本条例第二十条第（四）、（五）、（六）项规定行为的，由城市规划行政主管部门或者有关行政主管部门责令其停止违法行为，限期改正，并依法处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc6127779301612850cf2e108e := inBand 1000000 5000000
theorem rule_4028abcc6127779301612850cf2e108e (fen : Nat) :
    fine_4028abcc6127779301612850cf2e108e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612850cf2e108e 999999, fine_4028abcc6127779301612850cf2e108e 1000000, fine_4028abcc6127779301612850cf2e108e 5000000, fine_4028abcc6127779301612850cf2e108e 5000001) =
    (false, true, true, false) := by decide

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文
第三十条　在市场竞争中，经营者的合法权益遭受不法侵害时，有权向监督检查部门投诉。监督检查部门自收到当事人查处不正当竞争行为的请求之日起十日内，应当作出是否受理的决定，并通知请求人。
监督检查部门应当自决定受理查处之日起三十日内作出处理决定；情况复杂的，经上一级监督检查部门批准，可以适应延长处理时限。
期限余量 · 「自决定受理查处之日起三十日内」
-/
def left_ff8081818e750883018f03c5dbea1ecc := remaining .day 30
theorem rule_ff8081818e750883018f03c5dbea1ecc (used : Nat) :
    (∃ r : Int, left_ff8081818e750883018f03c5dbea1ecc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818e750883018f03c5dbea1ecc .day 29, left_ff8081818e750883018f03c5dbea1ecc .day 30, left_ff8081818e750883018f03c5dbea1ecc .day 31, left_ff8081818e750883018f03c5dbea1ecc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文
第十八条　发展规划草案在提请本级人民代表大会审查和批准前，发展规划主管部门应当按照规定将发展规划草案及编制说明等相关材料报送上一级发展规划主管部门，与上级发展规划进行衔接。
省、设区的市发展规划主管部门应当重点就约束性指标、重大战略、重大政策、重大工程项目等进行衔接，并在三十个工作日内出具衔接意见。
期限余量 · 「三十个工作日内」
-/
def left_ff8081819ff54ab801a14276acf65a73 := remaining .workday 30
theorem rule_ff8081819ff54ab801a14276acf65a73 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a14276acf65a73 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081819ff54ab801a14276acf65a73 .workday 29, left_ff8081819ff54ab801a14276acf65a73 .workday 30, left_ff8081819ff54ab801a14276acf65a73 .workday 31, left_ff8081819ff54ab801a14276acf65a73 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文
第三十条　司法鉴定机构应在受理鉴定委托之日起三十日内作出鉴定结论，复杂疑难的应在六十日内作出鉴定结论。因特殊情况不能在上述时限内完成的，可以与委托人协商，约定完成期限。法律、法规另有规定的除外。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127cb3a6b0b8d := remaining .day 30
theorem rule_4028abcc61277793016127cb3a6b0b8d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cb3a6b0b8d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127cb3a6b0b8d .day 29, left_4028abcc61277793016127cb3a6b0b8d .day 30, left_4028abcc61277793016127cb3a6b0b8d .day 31, left_4028abcc61277793016127cb3a6b0b8d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文
第十二条　规范性文件应当自公布之日起三十日内报送备案。
备案材料包括备案报告、规范性文件正式文本、修改或者废止的决定、起草说明、制定依据等。制定机关应当按照格式标准和要求，报送电子文本和纸质备案材料。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff808181927f0e7b019402286b2f1501 := remaining .day 30
theorem rule_ff808181927f0e7b019402286b2f1501 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019402286b2f1501 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b019402286b2f1501 .day 29, left_ff808181927f0e7b019402286b2f1501 .day 30, left_ff808181927f0e7b019402286b2f1501 .day 31, left_ff808181927f0e7b019402286b2f1501 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文
第六十六条　违反本条例第二十八条第一款规定，农业投入品生产者、销售者拒收其销售的非全生物降解废弃农用薄膜或者农业投入品包装废弃物的，由县级以上农业农村部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a040dcec2c466c := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a040dcec2c466c (fen : Nat) :
    fine_ff8081819ff54ab801a040dcec2c466c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a040dcec2c466c 999999, fine_ff8081819ff54ab801a040dcec2c466c 1000000, fine_ff8081819ff54ab801a040dcec2c466c 10000000, fine_ff8081819ff54ab801a040dcec2c466c 10000001) =
    (false, true, true, false) := by decide

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文
第十九条　被检查单位违反本条例第十三条规定，拒不落实技术保卫措施的，由国家安全机关责令改正，可并处一千元以上五千元以下罚款；被检查单位属于国家机关的，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181857bca5e018594c8793d3301 := inBand 100000 500000
theorem rule_ff808181857bca5e018594c8793d3301 (fen : Nat) :
    fine_ff808181857bca5e018594c8793d3301 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181857bca5e018594c8793d3301 99999, fine_ff808181857bca5e018594c8793d3301 100000, fine_ff808181857bca5e018594c8793d3301 500000, fine_ff808181857bca5e018594c8793d3301 500001) =
    (false, true, true, false) := by decide

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文
第二十二条　土地管理部门办理土地违法案件，应在批准立案之日起三十日内作出处理决定。因特殊情况不能按期作出处理决定的，经本级土地管理部门负责人批准，可以适当延长办案期限，一般延长期限不得超过三十日。
期限余量 · 「三十日内」
-/
def left_ff8081818e750aac018f03c823564b08 := remaining .day 30
theorem rule_ff8081818e750aac018f03c823564b08 (used : Nat) :
    (∃ r : Int, left_ff8081818e750aac018f03c823564b08 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818e750aac018f03c823564b08 .day 29, left_ff8081818e750aac018f03c823564b08 .day 30, left_ff8081818e750aac018f03c823564b08 .day 31, left_ff8081818e750aac018f03c823564b08 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文
第六十五条　违反本条例规定，新建、改建、扩建有色金属选矿、有色金属冶炼、石油加工、化工、焦化、电镀、制革、危险废物处理处置等项目，未对建设厂区进行防渗处理，或者新建、改建、扩建加油站和储油库项目，未对地下油罐设施进行防渗处理的，由生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处二十万元以上一百万元以下罚款；逾期不采取治理措施的，生态环境主管部门可以委托有治理能力的单位代为履行，所需费用由违法者承担。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff54a6401a040dc92fc7ebc := inBand 20000000 100000000
theorem rule_ff8081819ff54a6401a040dc92fc7ebc (fen : Nat) :
    fine_ff8081819ff54a6401a040dc92fc7ebc fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040dc92fc7ebc 19999999, fine_ff8081819ff54a6401a040dc92fc7ebc 20000000, fine_ff8081819ff54a6401a040dc92fc7ebc 100000000, fine_ff8081819ff54a6401a040dc92fc7ebc 100000001) =
    (false, true, true, false) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文
第八十九条　地方性法规、地方政府规章应当在公布后的三十日内依照下列规定报有关机关备案：
（一）省人民代表大会及其常务委员会制定的地方性法规，报全国人民代表大会常务委员会和国务院备案；
（二）设区的市人民代表大会及其常务委员会制定的地方性法规，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案；
（三）省人民政府制定的规章，报国务院和省人民代表大会常务委员会备案；
（四）设区的市人民政府制定的规章应当同时报国务院和省人民代表大会常务委员会、省人民政府以及本级人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff8081818d736dae018dc48c44085066 := remaining .day 30
theorem rule_ff8081818d736dae018dc48c44085066 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018dc48c44085066 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d736dae018dc48c44085066 .day 29, left_ff8081818d736dae018dc48c44085066 .day 30, left_ff8081818d736dae018dc48c44085066 .day 31, left_ff8081818d736dae018dc48c44085066 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文
第三十九条　违反本条例第十三条规定，采矿权人未按期如实报送矿山地质环境监测资料的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff8081819aedd63e019b4e0d29aa0e8d := inBand 500000 3000000
theorem rule_ff8081819aedd63e019b4e0d29aa0e8d (fen : Nat) :
    fine_ff8081819aedd63e019b4e0d29aa0e8d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819aedd63e019b4e0d29aa0e8d 499999, fine_ff8081819aedd63e019b4e0d29aa0e8d 500000, fine_ff8081819aedd63e019b4e0d29aa0e8d 3000000, fine_ff8081819aedd63e019b4e0d29aa0e8d 3000001) =
    (false, true, true, false) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文
第六条　房地产开发企业应当自领取营业执照之日起三十日内，向登记机关所在地的住房城乡建设主管部门备案，并按照规定申请核定资质等级。
期限余量 · 「自领取营业执照之日起三十日内」
-/
def left_ff808181971b86bf01975dd71cf06c9e := remaining .day 30
theorem rule_ff808181971b86bf01975dd71cf06c9e (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf01975dd71cf06c9e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b86bf01975dd71cf06c9e .day 29, left_ff808181971b86bf01975dd71cf06c9e .day 30, left_ff808181971b86bf01975dd71cf06c9e .day 31, left_ff808181971b86bf01975dd71cf06c9e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文
第二十三条　土地使用权转让是指土地使用者将土地使用权再转移的行为，包括出售、交换、赠与和土地使用权入股及一方提供土地使用权，另一方提供资金合作建房。
土地使用权转让应当签订转让合同。
土地使用权转让双方应从转让合同签订之日起三十日内办理过户手续和权属变更登记。
期限余量 · 「三十日内」
-/
def left_ff8081818e750bc6018f03c7ed6c4f32 := remaining .day 30
theorem rule_ff8081818e750bc6018f03c7ed6c4f32 (used : Nat) :
    (∃ r : Int, left_ff8081818e750bc6018f03c7ed6c4f32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818e750bc6018f03c7ed6c4f32 .day 29, left_ff8081818e750bc6018f03c7ed6c4f32 .day 30, left_ff8081818e750bc6018f03c7ed6c4f32 .day 31, left_ff8081818e750bc6018f03c7ed6c4f32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文
第五十二条　违反本条例第四十五条规定，城镇污水处理设施维护运营单位或者污泥处理处置单位对产生的污泥以及处理处置后的污泥的去向、用途、用量等未进行跟踪、记录的，或者处理处置后的污泥不符合国家有关标准的，由城镇排水与污水处理主管部门责令改正，给予警告；造成严重后果的，并处十万元以上二十万元以下罚款；拒不改正的，城镇排水与污水处理主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def fine_ff8081819ff541ea01a040e1550252ff := inBand 10000000 20000000
theorem rule_ff8081819ff541ea01a040e1550252ff (fen : Nat) :
    fine_ff8081819ff541ea01a040e1550252ff fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff8081819ff541ea01a040e1550252ff 9999999, fine_ff8081819ff541ea01a040e1550252ff 10000000, fine_ff8081819ff541ea01a040e1550252ff 20000000, fine_ff8081819ff541ea01a040e1550252ff 20000001) =
    (false, true, true, false) := by decide

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文
第七十五条　违反本条例第五十二条第三款规定，在禁止焚烧的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质的，由县级以上人民政府农业农村、城市管理等主管部门按照职责分工责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a040cee9ad7d67 := inBand 50000 200000
theorem rule_ff8081819ff54a6401a040cee9ad7d67 (fen : Nat) :
    fine_ff8081819ff54a6401a040cee9ad7d67 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a040cee9ad7d67 49999, fine_ff8081819ff54a6401a040cee9ad7d67 50000, fine_ff8081819ff54a6401a040cee9ad7d67 200000, fine_ff8081819ff54a6401a040cee9ad7d67 200001) =
    (false, true, true, false) := by decide

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文
第二十五条　社会保险经办机构应当自收到失业人员申请之日起十个工作日内办理完毕。对符合领取失业保险金条件的，核定其领取失业保险金的期限和标准，于次月起按月发放至失业人员社会保障卡或者银行账户；对不符合领取失业保险金条件的，应当向失业人员说明原因。
期限余量 · 「自收到失业人员申请之日起十个工作日内」
-/
def left_ff808181927f127601944e3471db145f := remaining .workday 10
theorem rule_ff808181927f127601944e3471db145f (used : Nat) :
    (∃ r : Int, left_ff808181927f127601944e3471db145f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f127601944e3471db145f .workday 9, left_ff808181927f127601944e3471db145f .workday 10, left_ff808181927f127601944e3471db145f .workday 11, left_ff808181927f127601944e3471db145f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文
第五十七条　生产经营单位的其他负责人、安全生产管理人员未履行本条例规定的安全生产管理职责的，责令限期改正，处一万元以上三万元以下的罚款；导致发生生产安全事故的，暂停或者吊销其与安全生产有关的资格，并处上一年年收入百分之二十以上百分之五十以下的罚款；构成犯罪的，依照刑法有关规定追究刑事责任。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80818187c29b500187c5bb30701280 := inBand 1000000 3000000
theorem rule_ff80818187c29b500187c5bb30701280 (fen : Nat) :
    fine_ff80818187c29b500187c5bb30701280 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818187c29b500187c5bb30701280 999999, fine_ff80818187c29b500187c5bb30701280 1000000, fine_ff80818187c29b500187c5bb30701280 3000000, fine_ff80818187c29b500187c5bb30701280 3000001) =
    (false, true, true, false) := by decide

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文
第三十五条　违反本条例第十五条规定的，按照下列规定处罚；构成犯罪的，依法追究刑事责任：
（一）刻划、涂污、损坏文物尚不严重的，由公安机关或者安阳殷墟保护管理机构给予警告，可以并处二百元罚款；
（二）擅自移动、拆除保护标志和界桩的，依法赔偿，由公安机关或者安阳殷墟保护管理机构给予警告，可以并处二百元罚款；
（三）损坏文物保护设施的，依法赔偿，文物主管部门可以处二百元以上二千元以下罚款；
（四）擅自打井、深翻土地、平整土丘、开挖沟渠池塘、采砂、取土、种植危害安阳殷墟安全的植物的，由文物主管部门责令改正，可以处一千元以上一万元以下罚款；
（五）毁林危害安阳殷墟安全的，由林业主管部门依法给予处罚。
（六）建设污染安阳殷墟及其环境的设施，违规排放污染物的，由生态环境主管部门依法给予处罚。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081817b2f45b2017b33409fdc0704 := inBand 100000 1000000
theorem rule_ff8081817b2f45b2017b33409fdc0704 (fen : Nat) :
    fine_ff8081817b2f45b2017b33409fdc0704 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081817b2f45b2017b33409fdc0704 99999, fine_ff8081817b2f45b2017b33409fdc0704 100000, fine_ff8081817b2f45b2017b33409fdc0704 1000000, fine_ff8081817b2f45b2017b33409fdc0704 1000001) =
    (false, true, true, false) := by decide

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文
第四十二条　跨省举行超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行大型宗教活动，应当由主办的宗教团体、寺观教堂在拟举办日的三十日前，向举办地的省辖市人民政府宗教事务部门提出申请。省辖市人民政府宗教事务部门应当自接到申请之日起十五日内，在征求同级公安机关意见后，作出批准或者不予批准的决定。
大型宗教活动应当按照批准通知书载明的要求依宗教仪轨进行，不得违反法律、法规规定。主办的宗教团体、寺观教堂应当采取有效措施防止意外事故的发生，保证宗教活动安全、有序进行。大型宗教活动举办地的乡镇人民政府、街道办事处和县级以上人民政府有关部门应当依据各自职责实施必要的管理和指导。
期限余量 · 「自接到申请之日起十五日内」
-/
def left_ff8080816fbc57c1016fcc4a49ce1e9a := remaining .day 15
theorem rule_ff8080816fbc57c1016fcc4a49ce1e9a (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fcc4a49ce1e9a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816fbc57c1016fcc4a49ce1e9a .day 14, left_ff8080816fbc57c1016fcc4a49ce1e9a .day 15, left_ff8080816fbc57c1016fcc4a49ce1e9a .day 16, left_ff8080816fbc57c1016fcc4a49ce1e9a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文
第二十八条　城市新建民用建筑，违反《人民防空法》和本办法第十二条规定不修建战时可用于防空的地下室、又不缴纳易地建设费的，由县级以上人民防空主管部门对当事人给予警告，责令限期修建或补缴易地建设费，可以并处应当修建防空地下室建筑面积每平方米三十元以上五十元以下的罚款，但罚款最高不超过十万元。
罚款区间 · 「三十元以上五十元以下的罚款」
-/
def fine_ff808081736ba74201736bf93abd00e6 := inBand 3000 5000
theorem rule_ff808081736ba74201736bf93abd00e6 (fen : Nat) :
    fine_ff808081736ba74201736bf93abd00e6 fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (fine_ff808081736ba74201736bf93abd00e6 2999, fine_ff808081736ba74201736bf93abd00e6 3000, fine_ff808081736ba74201736bf93abd00e6 5000, fine_ff808081736ba74201736bf93abd00e6 5001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文
第三十一条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应当在选举日以前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff8081817ca258e9017ca71998200ff0 := remaining .day 3
theorem rule_ff8081817ca258e9017ca71998200ff0 (used : Nat) :
    (∃ r : Int, left_ff8081817ca258e9017ca71998200ff0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817ca258e9017ca71998200ff0 .day 2, left_ff8081817ca258e9017ca71998200ff0 .day 3, left_ff8081817ca258e9017ca71998200ff0 .day 4, left_ff8081817ca258e9017ca71998200ff0 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文
第三十九条　违反本办法第十三条规定，擅自移动、损毁标示牌的，由县级以上人民政府农产品质量安全监督管理部门责令限期改正，可以处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_4028abcc61277793016127c677450740 := inBand 50000 100000
theorem rule_4028abcc61277793016127c677450740 (fen : Nat) :
    fine_4028abcc61277793016127c677450740 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_4028abcc61277793016127c677450740 49999, fine_4028abcc61277793016127c677450740 50000, fine_4028abcc61277793016127c677450740 100000, fine_4028abcc61277793016127c677450740 100001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文
第三十八条　违反本办法第三十一条规定，不符合动物防疫条件的，由动物防疫监督机构给予警告、责令改正；拒不改正的，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_4028abcc6127779301612843d5c20351 := inBand 1000000 3000000
theorem rule_4028abcc6127779301612843d5c20351 (fen : Nat) :
    fine_4028abcc6127779301612843d5c20351 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc6127779301612843d5c20351 999999, fine_4028abcc6127779301612843d5c20351 1000000, fine_4028abcc6127779301612843d5c20351 3000000, fine_4028abcc6127779301612843d5c20351 3000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文
第四十三条　违反本办法第二十八条规定，散装汽油、瓶装燃气销售等业务经营者、服务提供者未如实登记购买人信息，或者对身份不明、拒绝身份查验的客户提供服务的，由主管部门责令改正；拒不改正的，处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818c24da9e018ca5091be56a5d := inBand 1000000 10000000
theorem rule_ff8081818c24da9e018ca5091be56a5d (fen : Nat) :
    fine_ff8081818c24da9e018ca5091be56a5d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818c24da9e018ca5091be56a5d 999999, fine_ff8081818c24da9e018ca5091be56a5d 1000000, fine_ff8081818c24da9e018ca5091be56a5d 10000000, fine_ff8081818c24da9e018ca5091be56a5d 10000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文
第五条　台湾同胞投资者主体资格的确认，须由投资者向省、设区的市人民政府台湾事务主管部门提出申请，并出具国家规定的有效证件。
省、设区的市人民政府台湾事务主管部门应当自接到申请之日起十五日内审核完毕，核发《台湾同胞投资证书》。台湾同胞投资者凭《台湾同胞投资证书》，可以享受国家和本省规定的优惠待遇。
《台湾同胞投资证书》由省台湾事务主管部门统一制定。
期限余量 · 「自接到申请之日起十五日内」
-/
def left_4028abcc612777930161283913c5788b := remaining .day 15
theorem rule_4028abcc612777930161283913c5788b (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283913c5788b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161283913c5788b .day 14, left_4028abcc612777930161283913c5788b .day 15, left_4028abcc612777930161283913c5788b .day 16, left_4028abcc612777930161283913c5788b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文
第二十八条　常务委员会根据《中华人民共和国预算法》和全国人民代表大会常务委员会的有关决定以及《河南省预算审查监督条例》等，确定对决算草案和本年度上一阶段预算执行情况报告的重点审查内容。
决算经本级人民代表大会常务委员会批准后，人民政府财政部门应当在二十日内向本级各部门批复决算。县级以上人民政府按照规定将下一级人民政府的决算汇总后，报本级人民代表大会常务委员会备案。
期限余量 · 「二十日内」
-/
def left_ff80818198a7ecd40198eecff867741d := remaining .day 20
theorem rule_ff80818198a7ecd40198eecff867741d (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198eecff867741d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818198a7ecd40198eecff867741d .day 19, left_ff80818198a7ecd40198eecff867741d .day 20, left_ff80818198a7ecd40198eecff867741d .day 21, left_ff80818198a7ecd40198eecff867741d .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文
第六十八条　未经批准或者采取欺骗手段骗取批准、非法占用土地的，由县级以上人民政府自然资源主管部门责令退还非法占用的土地，对违反国土空间规划擅自将农用地改为建设用地的，限期拆除在非法占用的土地上新建的建筑物和其他设施，恢复土地原状；对符合国土空间规划的，没收在非法占用的土地上新建的建筑物和其他设施，并按照下列标准处以罚款：
（一）占用永久基本农田的，处每平方米一千元的罚款；
（二）占用永久基本农田以外的耕地的，处每平方米三百元以上五百元以下的罚款；
（三）占用其他土地的，处每平方米一百元以上三百元以下的罚款。
罚款区间 · 「一百元以上三百元以下的罚款」
-/
def fine_ff8081818c24df58018ca3f57671398e := inBand 10000 30000
theorem rule_ff8081818c24df58018ca3f57671398e (fen : Nat) :
    fine_ff8081818c24df58018ca3f57671398e fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (fine_ff8081818c24df58018ca3f57671398e 9999, fine_ff8081818c24df58018ca3f57671398e 10000, fine_ff8081818c24df58018ca3f57671398e 30000, fine_ff8081818c24df58018ca3f57671398e 30001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文
第四十七条　在乡、村庄规划区内村民使用原有宅基地或者村内空闲地进行住宅建设的，应向村民委员会提出申请，经村民委员会同意后报乡、镇人民政府。经审查符合规划的，乡、镇人民政府应当自接到申请之日起十日内核发乡村建设规划许可证。
期限余量 · 「自接到申请之日起十日内」
-/
def left_4028abcc61277793016127e9acf72914 := remaining .day 10
theorem rule_4028abcc61277793016127e9acf72914 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e9acf72914 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127e9acf72914 .day 9, left_4028abcc61277793016127e9acf72914 .day 10, left_4028abcc61277793016127e9acf72914 .day 11, left_4028abcc61277793016127e9acf72914 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文
第二十七条　居民委员会应当自新一届居民委员会产生之日起十日内完成工作移交。工作移交由居民选举委员会主持，由街道办事处监督。
期限余量 · 「自新一届居民委员会产生之日起十日内」
-/
def left_ff8081819ff541ea01a040f236ce5633 := remaining .day 10
theorem rule_ff8081819ff541ea01a040f236ce5633 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a040f236ce5633 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff541ea01a040f236ce5633 .day 9, left_ff8081819ff541ea01a040f236ce5633 .day 10, left_ff8081819ff541ea01a040f236ce5633 .day 11, left_ff8081819ff541ea01a040f236ce5633 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文
第二十六条　归侨、侨眷合法权益受到侵犯的，归侨、侨眷有权要求有关主管部门依法处理，或者依法向人民法院提起诉讼。
有关主管部门在接到归侨、侨眷的申诉后，应当在法定的时限内作出答复。未规定时限的，应当于三十日内作出答复。人民法院对归侨、侨眷提起诉讼的案件，符合受理条件的，应当及时受理。
对确有经济困难的归侨、侨眷，当地法律援助机构应当依法为其提供法律援助。归国华侨联合会应当给予支持和帮助。
期限余量 · 「三十日内」
-/
def left_ff808181857bca5e018594c9aabf3323 := remaining .day 30
theorem rule_ff808181857bca5e018594c9aabf3323 (used : Nat) :
    (∃ r : Int, left_ff808181857bca5e018594c9aabf3323 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181857bca5e018594c9aabf3323 .day 29, left_ff808181857bca5e018594c9aabf3323 .day 30, left_ff808181857bca5e018594c9aabf3323 .day 31, left_ff808181857bca5e018594c9aabf3323 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文
第四十八条　依法必须进行招标的项目，招标人应当自确定中标人之日起十五日内，向有关行政监督部门提交招标投标情况的书面报告。书面报告应当包括以下内容：
（一）招标方式和发布招标公告的媒介；
（二）招标文件的主要内容；
（三）评标委员会成员名单和评标报告；
（四）中标结果；
（五）招标投标活动中其他应说明的重要事项。
期限余量 · 「自确定中标人之日起十五日内」
-/
def left_4028abcc61277793016127dc981f1b61 := remaining .day 15
theorem rule_4028abcc61277793016127dc981f1b61 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dc981f1b61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127dc981f1b61 .day 14, left_4028abcc61277793016127dc981f1b61 .day 15, left_4028abcc61277793016127dc981f1b61 .day 16, left_4028abcc61277793016127dc981f1b61 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文
第四十条　非国有文物收藏单位的珍贵文物收藏情况发生变动的，应当自变动之日起三十日内将变动情况向原备案的文物行政部门报告。
期限余量 · 「自变动之日起三十日内」
-/
def left_4028abcc61277793016128508f17104c := remaining .day 30
theorem rule_4028abcc61277793016128508f17104c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128508f17104c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128508f17104c .day 29, left_4028abcc61277793016128508f17104c .day 30, left_4028abcc61277793016128508f17104c .day 31, left_4028abcc61277793016128508f17104c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文
第二十条　登记参加选举的村民名单应当在选举日的二十日前由村民选举委员会公布。
对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff8081819ff54a6401a040f988c7031e := remaining .day 5
theorem rule_ff8081819ff54a6401a040f988c7031e (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a040f988c7031e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819ff54a6401a040f988c7031e .day 4, left_ff8081819ff54a6401a040f988c7031e .day 5, left_ff8081819ff54a6401a040f988c7031e .day 6, left_ff8081819ff54a6401a040f988c7031e .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文
第四十三条　骗取林木采伐许可证的，由县级以上人民政府林业主管部门没收骗取的证件和违法所得，并处二千元以上一万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a040dd640a52ae := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a040dd640a52ae (fen : Nat) :
    fine_ff8081819ff541ea01a040dd640a52ae fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a040dd640a52ae 199999, fine_ff8081819ff541ea01a040dd640a52ae 200000, fine_ff8081819ff541ea01a040dd640a52ae 1000000, fine_ff8081819ff541ea01a040dd640a52ae 1000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文
第四十五条　违反本办法第十五条规定，在崩塌、滑坡危险区和泥石流、山洪易发区从事取土、挖砂、采石等活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，并按下列标准处以罚款：
（一）个人取土、挖砂、采石等十立方米以下的处一千元的罚款，十立方米以上五十立方米以下的处二千元以上五千元以下的罚款，五十立方米以上的处五千元以上一万元以下的罚款；
（二）单位取土、挖砂、采石等十立方米以下的处二万元的罚款，十立方米以上五十立方米以下的处二万元以上十万元以下的罚款，五十立方米以上的处十万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081817a332fe2017a37ebeb9806c5 := inBand 2000000 10000000
theorem rule_ff8081817a332fe2017a37ebeb9806c5 (fen : Nat) :
    fine_ff8081817a332fe2017a37ebeb9806c5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817a332fe2017a37ebeb9806c5 1999999, fine_ff8081817a332fe2017a37ebeb9806c5 2000000, fine_ff8081817a332fe2017a37ebeb9806c5 10000000, fine_ff8081817a332fe2017a37ebeb9806c5 10000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文
第四十三条　违反本办法第二十六条第六款规定，未经批准利用河道、国有水库从事养殖、旅游、餐饮等活动的，责令限期改正；逾期不改正的，处以一百元以上五百元以下罚款。情节严重，造成严重后果的，处以五百元以上五千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819ff54ab801a040df6e1c46af := inBand 10000 50000
theorem rule_ff8081819ff54ab801a040df6e1c46af (fen : Nat) :
    fine_ff8081819ff54ab801a040df6e1c46af fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a040df6e1c46af 9999, fine_ff8081819ff54ab801a040df6e1c46af 10000, fine_ff8081819ff54ab801a040df6e1c46af 50000, fine_ff8081819ff54ab801a040df6e1c46af 50001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文
第四十四条　矿山建设工程的安全设施未经验收或者验收不合格擅自投入生产的，由劳动行政主管部门会同管理矿山企业的主管部门责令停止生产，并由劳动行政主管部门处以五万元以上八万元以下的罚款；拒不停止生产的，由劳动行政主管部门提请县级以上人民政府决定由有关主管部门吊销其采矿许可证和营业执照。
罚款区间 · 「五万元以上八万元以下的罚款」
-/
def fine_ff8081818e750bc6018f03c580384ef0 := inBand 5000000 8000000
theorem rule_ff8081818e750bc6018f03c580384ef0 (fen : Nat) :
    fine_ff8081818e750bc6018f03c580384ef0 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 3000000 :=
  offset_iff 5000000 8000000 fen (by decide)
example : (fine_ff8081818e750bc6018f03c580384ef0 4999999, fine_ff8081818e750bc6018f03c580384ef0 5000000, fine_ff8081818e750bc6018f03c580384ef0 8000000, fine_ff8081818e750bc6018f03c580384ef0 8000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文
第二十五条　违反本办法第十条规定，由县级以上农业、林业行政主管部门责令停止推广应用，没收种子和违法所得，可以并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc612777930161284e0f340cc3 := inBand 100000 1000000
theorem rule_4028abcc612777930161284e0f340cc3 (fen : Nat) :
    fine_4028abcc612777930161284e0f340cc3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161284e0f340cc3 99999, fine_4028abcc612777930161284e0f340cc3 100000, fine_4028abcc612777930161284e0f340cc3 1000000, fine_4028abcc612777930161284e0f340cc3 1000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文
第四十四条　违反本办法第三十条规定的经营者，在防汛期间拒不服从水行政主管部门的监督管理和防汛调度的，责令限期改正，处一千元以上五千元以下的罚款；造成严重后果，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161284288980203 := inBand 100000 500000
theorem rule_4028abcc612777930161284288980203 (fen : Nat) :
    fine_4028abcc612777930161284288980203 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161284288980203 99999, fine_4028abcc612777930161284288980203 100000, fine_4028abcc612777930161284288980203 500000, fine_4028abcc612777930161284288980203 500001) =
    (false, true, true, false) := by decide

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文
第九十七条　违反本办法第三十八条规定，修建凸出滩岸的浮桥桥头建筑物、构筑物等，以风雨廊桥等名义开发建设房屋的，由县级以上人民政府水行政主管部门或者黄河河务部门责令停止违法行为，限期拆除或者恢复原状，处五万元以上五十万元以下的罚款；逾期不拆除或者不恢复原状的，强制拆除或者代为恢复原状，所需费用由违法者承担。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a040dfd8d852e6 := inBand 5000000 50000000
theorem rule_ff8081819ff541ea01a040dfd8d852e6 (fen : Nat) :
    fine_ff8081819ff541ea01a040dfd8d852e6 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff541ea01a040dfd8d852e6 4999999, fine_ff8081819ff541ea01a040dfd8d852e6 5000000, fine_ff8081819ff541ea01a040dfd8d852e6 50000000, fine_ff8081819ff541ea01a040dfd8d852e6 50000001) =
    (false, true, true, false) := by decide

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文
第五十五条　未经批准，采矿权人自行核减矿产储量的，由地质矿产管理部门责令改正，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161283e24b97da1 := inBand 100000 500000
theorem rule_4028abcc612777930161283e24b97da1 (fen : Nat) :
    fine_4028abcc612777930161283e24b97da1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161283e24b97da1 99999, fine_4028abcc612777930161283e24b97da1 100000, fine_4028abcc612777930161283e24b97da1 500000, fine_4028abcc612777930161283e24b97da1 500001) =
    (false, true, true, false) := by decide

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文
第五十一条　当事人对行政处罚决定不服的，可以自知道该处罚通知之日起六十日内，向作出处罚决定机关的同级人民政府或上一级主管机关申请复议；对复议决定不服的，可以在接到复议决定之日起十五日内向人民法院起诉。当事人也可以直接向人民法院起诉。当事人逾期不申请复议、不向人民法院起诉、又不履行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
期限余量 · 「自知道该处罚通知之日起六十日内」
-/
def left_4028abcc6127779301612839545578ce := remaining .day 60
theorem rule_4028abcc6127779301612839545578ce (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612839545578ce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612839545578ce .day 59, left_4028abcc6127779301612839545578ce .day 60, left_4028abcc6127779301612839545578ce .day 61, left_4028abcc6127779301612839545578ce .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文
第三十条　用人单位应当在用工之日起三十日内为劳动者办理就业登记手续。用人单位与劳动者终止或者解除劳动关系的，应当及时出具终止或者解除劳动关系的证明，据实填报终止或者解除劳动关系的原因。
劳动者从事个体经营或者灵活就业的，由本人在街道、乡（镇）的公共就业服务机构办理就业登记。
期限余量 · 「三十日内」
-/
def left_ff8081819aedd63e019b4e0e73e90eb0 := remaining .day 30
theorem rule_ff8081819aedd63e019b4e0e73e90eb0 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019b4e0e73e90eb0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd63e019b4e0e73e90eb0 .day 29, left_ff8081819aedd63e019b4e0e73e90eb0 .day 30, left_ff8081819aedd63e019b4e0e73e90eb0 .day 31, left_ff8081819aedd63e019b4e0e73e90eb0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文
第二十九条　设区的市劳动能力鉴定委员会应当按照国务院《工伤保险条例》的规定作出劳动能力鉴定结论，劳动能力鉴定结论应当自作出鉴定结论之日起十五日内及时送达申请鉴定的单位和个人。
对设区的市劳动能力鉴定委员会作出的鉴定结论不服的，可以向省劳动能力鉴定委员会提出再次鉴定申请。省劳动能力鉴定委员会作出的劳动能力鉴定结论为最终结论。
期限余量 · 「自作出鉴定结论之日起十五日内」
-/
def left_ff8081819ff54a6401a040fd57680354 := remaining .day 15
theorem rule_ff8081819ff54a6401a040fd57680354 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a040fd57680354 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54a6401a040fd57680354 .day 14, left_ff8081819ff54a6401a040fd57680354 .day 15, left_ff8081819ff54a6401a040fd57680354 .day 16, left_ff8081819ff54a6401a040fd57680354 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文
第五十一条　违反本条例规定，广播电台、电视台、广播电视网工程未经验收合格投入使用的，由县（市）以上广播电视行政部门责令限期改正、给予其警告，可并处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_4028abcc6127779301612834f46674ff := inBand 500000 2000000
theorem rule_4028abcc6127779301612834f46674ff (fen : Nat) :
    fine_4028abcc6127779301612834f46674ff fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc6127779301612834f46674ff 499999, fine_4028abcc6127779301612834f46674ff 500000, fine_4028abcc6127779301612834f46674ff 2000000, fine_4028abcc6127779301612834f46674ff 2000001) =
    (false, true, true, false) := by decide

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文
第三十五条　承包单位应当在提交竣工报告后，按照合同约定向发包单位递交竣工结算报告和相关资料。
发包单位应当自收到竣工结算报告和相关资料之日起二十八日内进行核实，并出具核实意见。情况复杂，经发包单位、承包单位双方协商一致的，可以适当延长核实期限，但最长不超过六十日，合同另有约定的除外。
期限余量 · 「自收到竣工结算报告和相关资料之日起二十八日内」
-/
def left_ff8081819b5e2525019b67e5c3b0247c := remaining .day 28
theorem rule_ff8081819b5e2525019b67e5c3b0247c (used : Nat) :
    (∃ r : Int, left_ff8081819b5e2525019b67e5c3b0247c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 28 :=
  remaining_iff .day 28 used
example : (left_ff8081819b5e2525019b67e5c3b0247c .day 27, left_ff8081819b5e2525019b67e5c3b0247c .day 28, left_ff8081819b5e2525019b67e5c3b0247c .day 29, left_ff8081819b5e2525019b67e5c3b0247c .workday 28) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文
第四十一条　建设工程在保修期内出现质量缺陷，建设单位或者用户有权向建设行政主管部门或者其他有关部门投诉。建设行政主管部门或者其他有关部门应当自接到投诉之日起二十日内认定、通知质量保修责任方，并通知原施工单位维修。质量保修责任方和原施工单位应当自接到通知书之日起七日内到达现场与原设计单位、建设单位或者用户确定维修方案，限期维修；紧急情况下，建设单位应当先行维修。维修费用由质量保修责任方承担。
建设工程在保修期内因维修给用户造成损失的，由质量保修责任方承担相应的赔偿责任。
建设工程维修部位的保修期限自最后一次维修完工之日起重新计算。
期限余量 · 「自接到投诉之日起二十日内」
-/
def left_4028abcc612777930161283924d5789d := remaining .day 20
theorem rule_4028abcc612777930161283924d5789d (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283924d5789d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161283924d5789d .day 19, left_4028abcc612777930161283924d5789d .day 20, left_4028abcc612777930161283924d5789d .day 21, left_4028abcc612777930161283924d5789d .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文
第六十五条　县级以上人民政府开发区工作统筹管理部门应当建立健全投诉举报机制，通过便民服务专线、政务服务平台等渠道，接受投诉举报。对属于本部门职权范围内的投诉举报，应当在三十日内办结并答复，情况复杂的案件，经行政机关负责人同意可以延长三十日。对不属于本部门职权范围内的投诉举报，应当在三日内转有关部门办理，有关部门在上述时间内办结并答复投诉人、举报人。
开发区应当建立健全投诉举报协调机制，及时受理企业和投资者反映的诉求。
期限余量 · 「三十日内」
-/
def left_ff8081818c24df58018ca50562ea51d0 := remaining .day 30
theorem rule_ff8081818c24df58018ca50562ea51d0 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018ca50562ea51d0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24df58018ca50562ea51d0 .day 29, left_ff8081818c24df58018ca50562ea51d0 .day 30, left_ff8081818c24df58018ca50562ea51d0 .day 31, left_ff8081818c24df58018ca50562ea51d0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文
第二十五条　违反本条例第十五条、第十七条规定，由开封市文物行政部门责令改正，造成严重后果的，处以五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_4028abcc61277793016127d87942176f := inBand 5000000 50000000
theorem rule_4028abcc61277793016127d87942176f (fen : Nat) :
    fine_4028abcc61277793016127d87942176f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_4028abcc61277793016127d87942176f 4999999, fine_4028abcc61277793016127d87942176f 5000000, fine_4028abcc61277793016127d87942176f 50000000, fine_4028abcc61277793016127d87942176f 50000001) =
    (false, true, true, false) := by decide

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文
第四十六条　有服兵役义务的公民拒绝、逃避兵役登记的，由县（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府依法强制其履行兵役义务，并处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819aedd759019b4e0129bc37e2 := inBand 200000 1000000
theorem rule_ff8081819aedd759019b4e0129bc37e2 (fen : Nat) :
    fine_ff8081819aedd759019b4e0129bc37e2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819aedd759019b4e0129bc37e2 199999, fine_ff8081819aedd759019b4e0129bc37e2 200000, fine_ff8081819aedd759019b4e0129bc37e2 1000000, fine_ff8081819aedd759019b4e0129bc37e2 1000001) =
    (false, true, true, false) := by decide

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文
第二十九条　当事人对技术市场管理部门所作的具体行政行为不服的，可自知道该行政处理决定之日起六十日内，向作出处理决定机关的同级人民政府或上一级行政机关申请复议，也可以直接向人民法院起诉。逾期不申请复议、不起诉又不履行的，由作出处理决定的技术市场管理部门申请人民法院强制执行。
期限余量 · 「自知道该行政处理决定之日起六十日内」
-/
def left_4028abcc612777930161283e592d7dd4 := remaining .day 60
theorem rule_4028abcc612777930161283e592d7dd4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283e592d7dd4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161283e592d7dd4 .day 59, left_4028abcc612777930161283e592d7dd4 .day 60, left_4028abcc612777930161283e592d7dd4 .day 61, left_4028abcc612777930161283e592d7dd4 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文
第三十条　政府投资建设项目主管部门或者建设单位应当对政府投资建设项目进行内部审计，并自审计结束之日起十五个工作日内将审计结果报审计机关备案。
期限余量 · 「自审计结束之日起十五个工作日内」
-/
def left_4028abcc61277793016127d36a51129b := remaining .workday 15
theorem rule_4028abcc61277793016127d36a51129b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d36a51129b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127d36a51129b .workday 14, left_4028abcc61277793016127d36a51129b .workday 15, left_4028abcc61277793016127d36a51129b .workday 16, left_4028abcc61277793016127d36a51129b .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文
第四十四条　违反本条例第三十二条规定行为之一的，由县级以上财政部门或者法律、法规规定的其他部门收缴并销毁非法印制的票据，没收违法所得和作案工具。对单位处五千元以上五万元以下罚款，并对其直接负责的主管人员和其他责任人员处三千元以上三万元以下罚款；对个人处三千元以上三万元以下罚款。情节严重或者造成重大损失的，对单位处五万元以上十万元以下罚款，并对其直接负责的主管人员和其他责任人员处三万元以上五万元以下罚款；对个人处三万元以上五万元以下罚款。属于国家公务员的，还应当给予降级或者撤职处分；情节严重的，给予开除处分。构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127ebf8e32baa := inBand 5000000 10000000
theorem rule_4028abcc61277793016127ebf8e32baa (fen : Nat) :
    fine_4028abcc61277793016127ebf8e32baa fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127ebf8e32baa 4999999, fine_4028abcc61277793016127ebf8e32baa 5000000, fine_4028abcc61277793016127ebf8e32baa 10000000, fine_4028abcc61277793016127ebf8e32baa 10000001) =
    (false, true, true, false) := by decide

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文
第二十五条　被督导单位对专项督导、综合督导意见有异议的，按照下列程序处理：
（一）被督导单位对初步督导意见有异议的，应当自收到初步督导意见之日起十个工作日内向教育督导机构提交书面申辩意见；
（二）根据初步督导意见，综合分析被督导单位的申辩意见，向被督导单位发出书面督导意见书，对存在的问题提出限期整改要求和建议；
（三）被督导单位对督导意见书有异议的，应当自收到督导意见书之日起十个工作日内向上一级教育督导机构申请复核，上一级教育督导机构应当在十个工作日内作出答复；
（四）被督导单位应当根据督导意见书进行限期整改，并将整改情况报告教育督导机构。
期限余量 · 「自收到初步督导意见之日起十个工作日内」
-/
def left_ff8081817dfa1225017e0019e93f19fa := remaining .workday 10
theorem rule_ff8081817dfa1225017e0019e93f19fa (used : Nat) :
    (∃ r : Int, left_ff8081817dfa1225017e0019e93f19fa .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817dfa1225017e0019e93f19fa .workday 9, left_ff8081817dfa1225017e0019e93f19fa .workday 10, left_ff8081817dfa1225017e0019e93f19fa .workday 11, left_ff8081817dfa1225017e0019e93f19fa .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文
第七十四条　违反本条例第五十八条第二款规定，平台经营者未对数字经济新业态从业人员提供商业保险保障的，由人力资源社会保障部门责令改正；拒不改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081817e9b1ec8017ed3a72f9f4ebd := inBand 5000000 10000000
theorem rule_ff8081817e9b1ec8017ed3a72f9f4ebd (fen : Nat) :
    fine_ff8081817e9b1ec8017ed3a72f9f4ebd fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817e9b1ec8017ed3a72f9f4ebd 4999999, fine_ff8081817e9b1ec8017ed3a72f9f4ebd 5000000, fine_ff8081817e9b1ec8017ed3a72f9f4ebd 10000000, fine_ff8081817e9b1ec8017ed3a72f9f4ebd 10000001) =
    (false, true, true, false) := by decide

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文
第四十七条　违反本条例规定，在禁烟场所吸烟的，由卫生健康部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54a6401a040e324537f74 := inBand 5000 20000
theorem rule_ff8081819ff54a6401a040e324537f74 (fen : Nat) :
    fine_ff8081819ff54a6401a040e324537f74 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a040e324537f74 4999, fine_ff8081819ff54a6401a040e324537f74 5000, fine_ff8081819ff54a6401a040e324537f74 20000, fine_ff8081819ff54a6401a040e324537f74 20001) =
    (false, true, true, false) := by decide

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文
第二十条　擅自移动或者破坏潞简王墓保护标志或者界桩的，由公安机关或者文物行政管理部门责令限期恢复原状或者赔偿损失，可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_4028abcc61277793016127df6d3a1e4c := inBand 5000 20000
theorem rule_4028abcc61277793016127df6d3a1e4c (fen : Nat) :
    fine_4028abcc61277793016127df6d3a1e4c fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc61277793016127df6d3a1e4c 4999, fine_4028abcc61277793016127df6d3a1e4c 5000, fine_4028abcc61277793016127df6d3a1e4c 20000, fine_4028abcc61277793016127df6d3a1e4c 20001) =
    (false, true, true, false) := by decide

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文
第九十八条　违反本条例第八十二条第二款规定的，由县级以上人民政府文化和旅游主管部门责令改正，对景区处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff8080816fbc57c1016fcc3d289d1e05 := inBand 300000 1000000
theorem rule_ff8080816fbc57c1016fcc3d289d1e05 (fen : Nat) :
    fine_ff8080816fbc57c1016fcc3d289d1e05 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8080816fbc57c1016fcc3d289d1e05 299999, fine_ff8080816fbc57c1016fcc3d289d1e05 300000, fine_ff8080816fbc57c1016fcc3d289d1e05 1000000, fine_ff8080816fbc57c1016fcc3d289d1e05 1000001) =
    (false, true, true, false) := by decide

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文
第二十二条　房屋出租人违反本条例第十九条第（一）至（三）项规定之一，经通知拒不改正的，由县（市、区）公安机关视其情节轻重处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818e750883018f03c64c5c1ed7 := inBand 50000 200000
theorem rule_ff8081818e750883018f03c64c5c1ed7 (fen : Nat) :
    fine_ff8081818e750883018f03c64c5c1ed7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818e750883018f03c64c5c1ed7 49999, fine_ff8081818e750883018f03c64c5c1ed7 50000, fine_ff8081818e750883018f03c64c5c1ed7 200000, fine_ff8081818e750883018f03c64c5c1ed7 200001) =
    (false, true, true, false) := by decide

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文
第六十五条　违反本条例第二十八条第一款规定，向未成年人提供文身服务的，由市场监督管理部门责令改正，没收违法所得，并处五千元以上三万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿，可以并处三万元以上十万元以下罚款。
医疗美容机构向未成年人提供文身服务的，由卫生健康部门按照前款规定予以处罚。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081819014ec3f01902a53450f5263 := inBand 3000000 10000000
theorem rule_ff8081819014ec3f01902a53450f5263 (fen : Nat) :
    fine_ff8081819014ec3f01902a53450f5263 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819014ec3f01902a53450f5263 2999999, fine_ff8081819014ec3f01902a53450f5263 3000000, fine_ff8081819014ec3f01902a53450f5263 10000000, fine_ff8081819014ec3f01902a53450f5263 10000001) =
    (false, true, true, false) := by decide

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文
第三十六条　违反本条例第十八条规定，破坏林地植被和地貌的，由县级以上人民政府林业主管部门责令其恢复种植条件，依法赔偿损失，限期造林，并处以每平方米二十元以上三十元以下罚款；逾期不造林的，由县级以上人民政府林业主管部门组织造林，费用由违法者承担。
罚款区间 · 「二十元以上三十元以下罚款」
-/
def fine_ff8081819ff54ab801a040de085b468f := inBand 2000 3000
theorem rule_ff8081819ff54ab801a040de085b468f (fen : Nat) :
    fine_ff8081819ff54ab801a040de085b468f fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 1000 :=
  offset_iff 2000 3000 fen (by decide)
example : (fine_ff8081819ff54ab801a040de085b468f 1999, fine_ff8081819ff54ab801a040de085b468f 2000, fine_ff8081819ff54ab801a040de085b468f 3000, fine_ff8081819ff54ab801a040de085b468f 3001) =
    (false, true, true, false) := by decide

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文
第十七条　起草单位应当根据技术审查意见修改完善地方标准，并在规定时限内将地方标准报批稿等材料报送同级标准化行政主管部门。
省、设区的市人民政府标准化行政主管部门应当对地方标准报批稿进行审核，并按照国务院标准化行政主管部门的规定统一编号、发布和备案。
地方标准应当自发布之日起六十日内，由省人民政府标准化行政主管部门统一报国务院标准化行政主管部门备案。市地方标准应当自批准发布之日起三十日内，由设区的市人民政府标准化行政主管部门报省人民政府标准化行政主管部门，由其统一报送备案。
期限余量 · 「自发布之日起六十日内」
-/
def left_ff8081818c24e05b018ca4fd7b617fb3 := remaining .day 60
theorem rule_ff8081818c24e05b018ca4fd7b617fb3 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ca4fd7b617fb3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818c24e05b018ca4fd7b617fb3 .day 59, left_ff8081818c24e05b018ca4fd7b617fb3 .day 60, left_ff8081818c24e05b018ca4fd7b617fb3 .day 61, left_ff8081818c24e05b018ca4fd7b617fb3 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文
第六十三条　档案服务企业在提供服务过程中明知存在档案安全隐患而不采取措施的，档案主管部门可以采取约谈、责令限期改正等措施。
档案服务企业在提供服务过程中有本条例第六十二条规定的违法行为的，由县级以上档案主管部门给予警告，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819150458d01919327a5531b13 := inBand 2000000 20000000
theorem rule_ff8081819150458d01919327a5531b13 (fen : Nat) :
    fine_ff8081819150458d01919327a5531b13 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819150458d01919327a5531b13 1999999, fine_ff8081819150458d01919327a5531b13 2000000, fine_ff8081819150458d01919327a5531b13 20000000, fine_ff8081819150458d01919327a5531b13 20000001) =
    (false, true, true, false) := by decide

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文
第四十五条　违反本条例规定，穿越林区的铁路、公路、电力、电信线路、石油天然气管道的经营或者建设单位，未按要求在森林火灾危险地段设置固定的森林防火安全警示标志的，由县级以上人民政府林业主管部门责令限期改正，并处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a040ddb21b7edc := inBand 200000 1000000
theorem rule_ff8081819ff54a6401a040ddb21b7edc (fen : Nat) :
    fine_ff8081819ff54a6401a040ddb21b7edc fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040ddb21b7edc 199999, fine_ff8081819ff54a6401a040ddb21b7edc 200000, fine_ff8081819ff54a6401a040ddb21b7edc 1000000, fine_ff8081819ff54a6401a040ddb21b7edc 1000001) =
    (false, true, true, false) := by decide

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文
第二十六条　当事人对植物检疫机构的行政处罚决定不服的，可自接到行政处罚决定书之日起六十日内，依法申请行政复议；对复议决定不服的，可以依法向人民法院提起行政诉讼。
期限余量 · 「自接到行政处罚决定书之日起六十日内」
-/
def left_4028abcc61277793016127ddaca31c73 := remaining .day 60
theorem rule_4028abcc61277793016127ddaca31c73 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ddaca31c73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127ddaca31c73 .day 59, left_4028abcc61277793016127ddaca31c73 .day 60, left_4028abcc61277793016127ddaca31c73 .day 61, left_4028abcc61277793016127ddaca31c73 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文
第二十七条　母婴保健医学技术鉴定委员会分为省、市、县三级。
当事人对鉴定结论不服的，可在接到鉴定结论之日起十五日内向上一级母婴保健医学技术鉴定委员会申请重新鉴定。
期限余量 · 「十五日内」
-/
def left_ff808181971b86bf01975dd98e366cc3 := remaining .day 15
theorem rule_ff808181971b86bf01975dd98e366cc3 (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf01975dd98e366cc3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181971b86bf01975dd98e366cc3 .day 14, left_ff808181971b86bf01975dd98e366cc3 .day 15, left_ff808181971b86bf01975dd98e366cc3 .day 16, left_ff808181971b86bf01975dd98e366cc3 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文
第二十条　机关、团体、企业事业单位拒绝完成民兵、预备役工作任务，阻挠公民履行民兵、预备役义务，或者有其他妨害民兵、预备役工作行为的，由县级人民政府委托其兵役机关责令改正，并可以处二千元以上五千元以下罚款；对单位主管人员和其他直接责任人员，依法给予处罚。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_4028abcc612777930161283d0da67c85 := inBand 200000 500000
theorem rule_4028abcc612777930161283d0da67c85 (fen : Nat) :
    fine_4028abcc612777930161283d0da67c85 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc612777930161283d0da67c85 199999, fine_4028abcc612777930161283d0da67c85 200000, fine_4028abcc612777930161283d0da67c85 500000, fine_4028abcc612777930161283d0da67c85 500001) =
    (false, true, true, false) := by decide

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文
第三十五条　机场管理机构、航空运输企业以及有关驻场生产经营单位应当建立投诉处理制度，对旅客、货主的投诉及时予以处理答复，难以及时处理答复的，应当自受理之日起十个工作日内作出处理并给予书面答复。
机场管理机构应当对有关驻场生产经营单位处理投诉的情况进行监督，及时提出监督建议并督促改进。
有关行政机关和社会组织应当公布本部门受理投诉的时间、地点和方式，对接到的投诉依照法律、法规、规章的规定作出处理、答复。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_ff8081819ff54a6401a040e2d4347f6f := remaining .workday 10
theorem rule_ff8081819ff54a6401a040e2d4347f6f (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a040e2d4347f6f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819ff54a6401a040e2d4347f6f .workday 9, left_ff8081819ff54a6401a040e2d4347f6f .workday 10, left_ff8081819ff54a6401a040e2d4347f6f .workday 11, left_ff8081819ff54a6401a040e2d4347f6f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文
第三十八条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构按照权限责令改正；拒不改正的，处一万元以上三万元以下的罚款：
（一）新建气候资源探测站（点）提供虚假备案材料的；
（二）气候资源探测使用未经审查合格的气象专用技术装备或者未经检定合格的气象计量器具的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_2c90e5b96214c5010164d43074736f9e := inBand 1000000 3000000
theorem rule_2c90e5b96214c5010164d43074736f9e (fen : Nat) :
    fine_2c90e5b96214c5010164d43074736f9e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5b96214c5010164d43074736f9e 999999, fine_2c90e5b96214c5010164d43074736f9e 1000000, fine_2c90e5b96214c5010164d43074736f9e 3000000, fine_2c90e5b96214c5010164d43074736f9e 3000001) =
    (false, true, true, false) := by decide

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文
第二十六条　开展气象信息服务活动损害国家利益、公共利益和他人合法权益的，由县级以上气象主管机构责令限期改正；拒不改正的，给予通报批评，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff80818182ee363f0182ee99448100c8 := inBand 300000 3000000
theorem rule_ff80818182ee363f0182ee99448100c8 (fen : Nat) :
    fine_ff80818182ee363f0182ee99448100c8 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff80818182ee363f0182ee99448100c8 299999, fine_ff80818182ee363f0182ee99448100c8 300000, fine_ff80818182ee363f0182ee99448100c8 3000000, fine_ff80818182ee363f0182ee99448100c8 3000001) =
    (false, true, true, false) := by decide

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文
第三十八条　违反本条例第二十四条第一款规定，由气象主管机构责令改正，给予警告；拒不改正或者造成严重后果的，可以并处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808081736bb19d01736bf334430053 := inBand 500000 5000000
theorem rule_ff808081736bb19d01736bf334430053 (fen : Nat) :
    fine_ff808081736bb19d01736bf334430053 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808081736bb19d01736bf334430053 499999, fine_ff808081736bb19d01736bf334430053 500000, fine_ff808081736bb19d01736bf334430053 5000000, fine_ff808081736bb19d01736bf334430053 5000001) =
    (false, true, true, false) := by decide

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文
第四十一条　违反本条例规定，未经有管理权的水行政主管部门同意，或者未按照有管理权的水行政主管部门同意的工程建设方案，擅自在水利工程管理范围内从事影响水利工程运行安全的建设活动的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，影响水利工程运行安全但尚可采取补救措施减轻或者消除安全影响的，责令限期改正，处一万元以上五万元以下罚款；严重影响水利工程运行安全的，责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818b2884d0018b407ab303512c := inBand 1000000 5000000
theorem rule_ff8081818b2884d0018b407ab303512c (fen : Nat) :
    fine_ff8081818b2884d0018b407ab303512c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818b2884d0018b407ab303512c 999999, fine_ff8081818b2884d0018b407ab303512c 1000000, fine_ff8081818b2884d0018b407ab303512c 5000000, fine_ff8081818b2884d0018b407ab303512c 5000001) =
    (false, true, true, false) := by decide

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文
第二十八条　违反本条例规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，并可按照以下规定处以罚款：
（一）擅自操作、移动水文监测设施的，处一千元以下罚款；
（二）在水文测验河段保护范围内种植林木或者高秆作物、堆放物料影响水文监测活动，拒不改正的，处五百元以下罚款；
（三）在水文测验河段保护范围内，从事影响水文监测和危害监测设施安全的爆破、打井、采石、取土、挖沙、淘金等活动的，处一千元以上五千元以下罚款；
前款行为给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc6127779301612841c4bf0145 := inBand 100000 500000
theorem rule_4028abcc6127779301612841c4bf0145 (fen : Nat) :
    fine_4028abcc6127779301612841c4bf0145 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc6127779301612841c4bf0145 99999, fine_4028abcc6127779301612841c4bf0145 100000, fine_4028abcc6127779301612841c4bf0145 500000, fine_4028abcc6127779301612841c4bf0145 500001) =
    (false, true, true, false) := by decide

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文
第七十八条　违反本条例第四十八条规定，高速公路服务区、机场等相对封闭区域未建设或者未正常运营相应的污水处理设施的，由生态环境主管部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819ff54a6401a040dc2f6e7ea8 := inBand 1000000 3000000
theorem rule_ff8081819ff54a6401a040dc2f6e7ea8 (fen : Nat) :
    fine_ff8081819ff54a6401a040dc2f6e7ea8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040dc2f6e7ea8 999999, fine_ff8081819ff54a6401a040dc2f6e7ea8 1000000, fine_ff8081819ff54a6401a040dc2f6e7ea8 3000000, fine_ff8081819ff54a6401a040dc2f6e7ea8 3000001) =
    (false, true, true, false) := by decide

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文
第二十五条　违反本条例第八条规定情形之一的，由交通运输综合执法机构责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5ba6200715a0164d433ad4a066c := inBand 1000000 3000000
theorem rule_2c90e5ba6200715a0164d433ad4a066c (fen : Nat) :
    fine_2c90e5ba6200715a0164d433ad4a066c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5ba6200715a0164d433ad4a066c 999999, fine_2c90e5ba6200715a0164d433ad4a066c 1000000, fine_2c90e5ba6200715a0164d433ad4a066c 3000000, fine_2c90e5ba6200715a0164d433ad4a066c 3000001) =
    (false, true, true, false) := by decide

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文
第三十二条　法律援助案件办理结束后，法律援助人员应当及时向法律援助机构报告，并自结案之日起三十日内向法律援助机构提交结案归档材料。
法律援助机构应当自收到结案归档材料之日起三十日内进行审查，对结案归档材料齐全规范的，应当及时向法律援助人员支付法律援助补贴。
期限余量 · 「自收到结案归档材料之日起三十日内」
-/
def left_ff80818199e72aa40199e733a3df0077 := remaining .day 30
theorem rule_ff80818199e72aa40199e733a3df0077 (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa40199e733a3df0077 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72aa40199e733a3df0077 .day 29, left_ff80818199e72aa40199e733a3df0077 .day 30, left_ff80818199e72aa40199e733a3df0077 .day 31, left_ff80818199e72aa40199e733a3df0077 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文
第三十五条　需要利用属于国家秘密的基础测绘成果的，应当提出明确的利用目的和范围，报测绘成果所在地的测绘地理信息主管部门审批。测绘地理信息主管部门应当自受理申请之日起五个工作日内作出决定。
测绘地理信息主管部门审查同意的，应当以书面形式告知测绘成果的秘密等级、保密要求以及相关著作权保护要求。
期限余量 · 「自受理申请之日起五个工作日内」
-/
def left_ff8081819951068f0199516af1670720 := remaining .workday 5
theorem rule_ff8081819951068f0199516af1670720 (used : Nat) :
    (∃ r : Int, left_ff8081819951068f0199516af1670720 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819951068f0199516af1670720 .workday 4, left_ff8081819951068f0199516af1670720 .workday 5, left_ff8081819951068f0199516af1670720 .workday 6, left_ff8081819951068f0199516af1670720 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文
第四十五条　有关行政部门应当自接到申诉之日起五日内，做出受理或者不受理的决定，并通知申诉人。
对消费者的申诉，如果事实清楚、证据确实充分、权利义务明确，被申诉人同意调解的，有关行政部门应当及时调解处理。不同意调解或调解不成的，有关行政部门应当依法对争议的问题及时进行调查，并于三十日内做出处理决定；情况复杂的，经上一级行政部门批准，可以在六十日内做出处理决定。法律、法规另有规定的除外。调查处理中需要进行检验、鉴定等工作的，检验、鉴定期间不计入处理时限。
期限余量 · 「自接到申诉之日起五日内」
-/
def left_4028abcc61277793016127d360fc1293 := remaining .day 5
theorem rule_4028abcc61277793016127d360fc1293 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d360fc1293 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127d360fc1293 .day 4, left_4028abcc61277793016127d360fc1293 .day 5, left_4028abcc61277793016127d360fc1293 .day 6, left_4028abcc61277793016127d360fc1293 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文
第六十二条　质量技术监督部门、工商部门和公安机关消防机构，应当在法定职责范围内依法查处违法生产、销售、使用不合格消防产品和国家明令淘汰的消防产品的行为。
质量技术监督部门、工商部门应当将存在重大质量问题的消防产品以及公安机关消防机构移交的消防产品案件的查处情况，自案件处理结束之日起十日内向同级公安机关消防机构通报。
期限余量 · 「自案件处理结束之日起十日内」
-/
def left_4028abcc612777930161283e38867db6 := remaining .day 10
theorem rule_4028abcc612777930161283e38867db6 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283e38867db6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161283e38867db6 .day 9, left_4028abcc612777930161283e38867db6 .day 10, left_4028abcc612777930161283e38867db6 .day 11, left_4028abcc612777930161283e38867db6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文
第二十七条　提出机关应当依法将价格认定结论告知当事人，当事人对价格认定结论有异议的，应当自收到价格认定结论之日起十日内向提出机关提出复核申请，并提供相关的理由和依据，经提出机关认可后，由提出机关按照规定提出复核。国家对当事人提出复核申请时间另有规定的，从其规定。
提出机关对价格认定结论有异议的，应当自收到价格认定结论之日起二十日内，向上一级价格认定机构提出复核。
期限余量 · 「自收到价格认定结论之日起二十日内」
-/
def left_ff80818198a7eafa0198ef848ba456f2 := remaining .day 20
theorem rule_ff80818198a7eafa0198ef848ba456f2 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198ef848ba456f2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818198a7eafa0198ef848ba456f2 .day 19, left_ff80818198a7eafa0198ef848ba456f2 .day 20, left_ff80818198a7eafa0198ef848ba456f2 .day 21, left_ff80818198a7eafa0198ef848ba456f2 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文
第四十一条　违反本条例第三十四条规定，擅自建造建筑物、构筑物的，责令停止违法行为、限期恢复原状，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081819ff54ab801a040de5e004692 := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a040de5e004692 (fen : Nat) :
    fine_ff8081819ff54ab801a040de5e004692 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a040de5e004692 1999999, fine_ff8081819ff54ab801a040de5e004692 2000000, fine_ff8081819ff54ab801a040de5e004692 20000000, fine_ff8081819ff54ab801a040de5e004692 20000001) =
    (false, true, true, false) := by decide

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文
第三十六条　违反本条例第二十条第二款规定，伪造、冒用、擅自买卖货源识别标识的，由烟草专卖行政主管部门没收违法所得和货源识别标识，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819b5e1d61019b67e8821b2408 := inBand 200000 2000000
theorem rule_ff8081819b5e1d61019b67e8821b2408 (fen : Nat) :
    fine_ff8081819b5e1d61019b67e8821b2408 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819b5e1d61019b67e8821b2408 199999, fine_ff8081819b5e1d61019b67e8821b2408 200000, fine_ff8081819b5e1d61019b67e8821b2408 2000000, fine_ff8081819b5e1d61019b67e8821b2408 2000001) =
    (false, true, true, false) := by decide

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文
第十一条　开办煤矿企业，应当向省煤炭管理部门提出申请并报送下列材料：
（一）开办煤矿企业申请书；
（二）项目核准文件、可行性研究报告或者开采方案；
（三）地质、测量、水文资料；
（四）环境影响评价报告；
（五）开采范围资料、资源综合利用方案和省国土资源部门划定的矿区范围批复；
（六）符合煤矿安全生产、环境保护和省人民政府规定的年生产能力要求的矿山设计；
（七）与项目建设所需资本金相应的资信证明；
（八）与煤矿生产规模相适应的技术人员、安全生产管理人员的相关证明文件；
（九）法律、法规规定的其他材料。
省煤炭管理部门应当自受理申请之日起六十日内审查完毕，根据煤炭法律、法规规定的条件作出批准或者不予批准的决定；不予批准的，应当书面通知申请人并说明理由。
经批准开办的煤矿企业，申请人凭批准文件向国土资源部门申请颁发采矿许可证。
期限余量 · 「自受理申请之日起六十日内」
-/
def left_4028abcc6127779301612847c7a406d9 := remaining .day 60
theorem rule_4028abcc6127779301612847c7a406d9 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612847c7a406d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612847c7a406d9 .day 59, left_4028abcc6127779301612847c7a406d9 .day 60, left_4028abcc6127779301612847c7a406d9 .day 61, left_4028abcc6127779301612847c7a406d9 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文
第十三条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内将竣工验收情况报燃气管理部门备案。未经验收或者验收不合格的，不得交付使用。
燃气设施建设工程竣工验收后，建设单位应当按照国家和本省有关城建档案管理的规定，向所在地城建档案管理机构移交建设工程档案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff808181927f12760194024608a42082 := remaining .day 15
theorem rule_ff808181927f12760194024608a42082 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760194024608a42082 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f12760194024608a42082 .day 14, left_ff808181927f12760194024608a42082 .day 15, left_ff808181927f12760194024608a42082 .day 16, left_ff808181927f12760194024608a42082 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文
第三十一条　业主委员会应当自选举产生之日起三十日内，向物业所在地街道办事处、乡镇人民政府备案。街道办事处、乡镇人民政府应当将备案情况抄送县（市、区）人民政府物业管理行政主管部门。
业主委员会持街道办事处、乡镇人民政府备案证明向公安机关申请刻制业主大会印章和业主委员会印章。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff8081817b2f490f017b3356cd8c0612 := remaining .day 30
theorem rule_ff8081817b2f490f017b3356cd8c0612 (used : Nat) :
    (∃ r : Int, left_ff8081817b2f490f017b3356cd8c0612 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817b2f490f017b3356cd8c0612 .day 29, left_ff8081817b2f490f017b3356cd8c0612 .day 30, left_ff8081817b2f490f017b3356cd8c0612 .day 31, left_ff8081817b2f490f017b3356cd8c0612 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文
第三十八条　临床用血的包装、储存、运输，不符合国家规定的卫生标准和要求的，由县级以上人民政府卫生健康部门责令改正，给予警告，可以并处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819cf9f588019d993323e518e0 := inBand 100000 1000000
theorem rule_ff8081819cf9f588019d993323e518e0 (fen : Nat) :
    fine_ff8081819cf9f588019d993323e518e0 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819cf9f588019d993323e518e0 99999, fine_ff8081819cf9f588019d993323e518e0 100000, fine_ff8081819cf9f588019d993323e518e0 1000000, fine_ff8081819cf9f588019d993323e518e0 1000001) =
    (false, true, true, false) := by decide

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文
第二十条　在本省经营电信业务，应当依法取得行政许可。在本省经营基础电信业务，应当取得国务院电信主管部门颁发的基础电信业务经营许可证；在本省经营增值电信业务的，应当取得国务院电信主管部门颁发的跨地区增值电信业务经营许可证或者省电信管理机构颁发的增值电信业务经营许可证。
开展未列入电信业务目录的新型电信业务以及非经营性互联网信息服务的，应当向省电信管理机构备案。电信业务经营者备案事项发生变更的，应当自变更之日起三十日内向原备案机关办理变更手续。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff808081736ba74201736bd8da6d000a := remaining .day 30
theorem rule_ff808081736ba74201736bd8da6d000a (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201736bd8da6d000a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736ba74201736bd8da6d000a .day 29, left_ff808081736ba74201736bd8da6d000a .day 30, left_ff808081736ba74201736bd8da6d000a .day 31, left_ff808081736ba74201736bd8da6d000a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文
第五十五条　违反本条例规定，转让、伪造或者变造检疫证明、检疫标志或者畜禽标识的，由县级以上人民政府农业农村主管部门没收违法所得和检疫证明、检疫标志、畜禽标识，并处五千元以上五万元以下罚款。
持有、使用伪造或者变造的检疫证明、检疫标志或者畜禽标识的，由县级以上人民政府农业农村主管部门没收检疫证明、检疫标志、畜禽标识和对应的畜禽、畜禽产品，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff808181927f12760192acdaa0677fea := inBand 300000 3000000
theorem rule_ff808181927f12760192acdaa0677fea (fen : Nat) :
    fine_ff808181927f12760192acdaa0677fea fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff808181927f12760192acdaa0677fea 299999, fine_ff808181927f12760192acdaa0677fea 300000, fine_ff808181927f12760192acdaa0677fea 3000000, fine_ff808181927f12760192acdaa0677fea 3000001) =
    (false, true, true, false) := by decide

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文
第二十四条　乡镇（街道）、村（居）民委员会应当设立人民调解组织，配齐配强专职、兼职人民调解员；企业事业单位、社会组织可以根据需要设立人民调解组织。
有关行业主管部门应当推动本领域行业性、专业性人民调解组织建设，支持有条件的商会、行业协会、社会组织等设立人民调解组织。
人民调解组织应当自设立之日起三十个工作日内向所在地县级以上司法行政部门备案。司法行政部门应当定期向人民法院及其他相关矛盾纠纷预防化解责任主体通报备案情况。
期限余量 · 「自设立之日起三十个工作日内」
-/
def left_ff8081817fd986250180506950253cae := remaining .workday 30
theorem rule_ff8081817fd986250180506950253cae (used : Nat) :
    (∃ r : Int, left_ff8081817fd986250180506950253cae .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081817fd986250180506950253cae .workday 29, left_ff8081817fd986250180506950253cae .workday 30, left_ff8081817fd986250180506950253cae .workday 31, left_ff8081817fd986250180506950253cae .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文
第四十一条　信用主体认为信用信息共享平台和社会信用信息提供单位在社会信用信息的采集、归集、披露、使用等过程中存在错误、遗漏等情形或者侵犯其合法权益的，可以提出异议申请，并提交相关证明材料。
信用信息共享平台收到异议申请后，应当作出异议标注，属于本单位处理范围的，应当自收到异议申请之日起三个工作日内完成处理并将结果告知异议申请人；如需向社会信用信息提供单位核查信息的，应当自收到异议申请之日起七个工作日内完成核查和处理，并将结果告知异议申请人。接到核查通知的单位应当在三个工作日内处理完毕，并将核实后的信息记录同步至信用信息共享平台。
异议处理需要进行检验、检测、检疫、鉴定或者专家评审的，所需时间不计入异议申请办理时间。
期限余量 · 「自收到异议申请之日起七个工作日内」
-/
def left_ff80808177e75f880178c89826c17b46 := remaining .workday 7
theorem rule_ff80808177e75f880178c89826c17b46 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178c89826c17b46 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808177e75f880178c89826c17b46 .workday 6, left_ff80808177e75f880178c89826c17b46 .workday 7, left_ff80808177e75f880178c89826c17b46 .workday 8, left_ff80808177e75f880178c89826c17b46 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文
第十五条　违反本规定第三条规定，在经营活动过程中使用或者提供使用列入禁止、限制名录的不可降解一次性塑料制品的，由县级以上人民政府城市管理、商务、市场监督管理、邮政管理等部门根据职责分工责令改正，对企业事业单位处一万元以上十万元以下的罚款，对其他生产经营者处五百元以上五千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a040e0e7157f18 := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a040e0e7157f18 (fen : Nat) :
    fine_ff8081819ff54a6401a040e0e7157f18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a040e0e7157f18 999999, fine_ff8081819ff54a6401a040e0e7157f18 1000000, fine_ff8081819ff54a6401a040e0e7157f18 10000000, fine_ff8081819ff54a6401a040e0e7157f18 10000001) =
    (false, true, true, false) := by decide

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文
第十二条　有下列行为之一的，依照《中华人民共和国治安管理处罚法》的规定，处十五日以下拘留，可以单处或者并处以下罚款：
（一）个人参赌在三十元以上不满一百元的，处以一百元以上五百元以下罚款；
（二）个人参赌在一百元以上不满五百元的，处以五百元以上一千元以下罚款；
（三）个人参赌在五百元以上不满一千元的，处以一千元以上三千元以下罚款；
（四）为赌博提供场所、赌资、赌具、交通、通讯工具的或为赌博放哨、通风报信、护场的，处以一千元以上三千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081818e750aac018f03c51c414ab0 := inBand 10000 50000
theorem rule_ff8081818e750aac018f03c51c414ab0 (fen : Nat) :
    fine_ff8081818e750aac018f03c51c414ab0 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818e750aac018f03c51c414ab0 9999, fine_ff8081818e750aac018f03c51c414ab0 10000, fine_ff8081818e750aac018f03c51c414ab0 50000, fine_ff8081818e750aac018f03c51c414ab0 50001) =
    (false, true, true, false) := by decide

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文
第十九条　违反本条例规定，销售终止妊娠药品的，由县级以上药品监督管理部门予以没收；有违法所得的，没收违法所得；并处三千元以上二万元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def fine_ff808181857bbb76018594c95f892c35 := inBand 300000 2000000
theorem rule_ff808181857bbb76018594c95f892c35 (fen : Nat) :
    fine_ff808181857bbb76018594c95f892c35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (fine_ff808181857bbb76018594c95f892c35 299999, fine_ff808181857bbb76018594c95f892c35 300000, fine_ff808181857bbb76018594c95f892c35 2000000, fine_ff808181857bbb76018594c95f892c35 2000001) =
    (false, true, true, false) := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文
第四十九条　违反本条例第二十四条规定，交通运输经营者、管理者发现驾驶人员有吸毒行为，未按照规定停止驾驶人员驾驶行为并向公安机关报告的，由公安机关给予警告或者通报批评；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817ca258e9017ca70f41140fa2 := inBand 1000000 5000000
theorem rule_ff8081817ca258e9017ca70f41140fa2 (fen : Nat) :
    fine_ff8081817ca258e9017ca70f41140fa2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817ca258e9017ca70f41140fa2 999999, fine_ff8081817ca258e9017ca70f41140fa2 1000000, fine_ff8081817ca258e9017ca70f41140fa2 5000000, fine_ff8081817ca258e9017ca70f41140fa2 5000001) =
    (false, true, true, false) := by decide

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文
第二十一条　除涉及国家秘密的以外，统计调查项目及其统计调查制度应当向社会公布。经县级以上人民政府统计机构批准的统计调查项目及其统计调查制度的主要内容，由批准机关自批准之日起十日内通过统计信息网站向社会公布。
期限余量 · 「自批准之日起十日内」
-/
def left_ff808181971b83ab01975dddc9ae02da := remaining .day 10
theorem rule_ff808181971b83ab01975dddc9ae02da (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab01975dddc9ae02da .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181971b83ab01975dddc9ae02da .day 9, left_ff808181971b83ab01975dddc9ae02da .day 10, left_ff808181971b83ab01975dddc9ae02da .day 11, left_ff808181971b83ab01975dddc9ae02da .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文
第三十六条　违反本条例第十三条规定，建设单位明示或者暗示其委托的单位违反绿色建筑等级和标准进行项目设计、施工、监理的，由县级以上人民政府住房城乡建设主管部门责令改正，处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff8081817e9b1ec8017ed3ad56714ecb := inBand 20000000 50000000
theorem rule_ff8081817e9b1ec8017ed3ad56714ecb (fen : Nat) :
    fine_ff8081817e9b1ec8017ed3ad56714ecb fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8081817e9b1ec8017ed3ad56714ecb 19999999, fine_ff8081817e9b1ec8017ed3ad56714ecb 20000000, fine_ff8081817e9b1ec8017ed3ad56714ecb 50000000, fine_ff8081817e9b1ec8017ed3ad56714ecb 50000001) =
    (false, true, true, false) := by decide

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文
第四十九条　违反本条例第二十三条第一款规定，重要信息系统运营者未履行安全保护义务的，由县级以上网信、公安部门根据管理权限责令改正，给予警告；拒不改正或者导致危害网络安全等后果的，处五万元以上十万元以下罚款，对直接负责的主管人员处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181857bbb76018594676d0f2a7d := inBand 1000000 5000000
theorem rule_ff808181857bbb76018594676d0f2a7d (fen : Nat) :
    fine_ff808181857bbb76018594676d0f2a7d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181857bbb76018594676d0f2a7d 999999, fine_ff808181857bbb76018594676d0f2a7d 1000000, fine_ff808181857bbb76018594676d0f2a7d 5000000, fine_ff808181857bbb76018594676d0f2a7d 5000001) =
    (false, true, true, false) := by decide

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文
第五十八条　养老机构有下列行为之一的，由民政部门责令改正；逾期不改正的，处以一万元以上五万元以下罚款；情节严重的，处以五万元以上二十万元以下罚款：
（一）未与老年人或者其代理人签订服务协议的；
（二）擅自暂停或者终止养老服务的；
（三）利用养老机构的房屋、场地、设施等开展与养老服务无关的活动的。
（四）歧视、虐待、遗弃老年人的。
侮辱、诽谤老年人，构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5ba65c68cf70165d0eed8020053 := inBand 1000000 5000000
theorem rule_2c90e5ba65c68cf70165d0eed8020053 (fen : Nat) :
    fine_2c90e5ba65c68cf70165d0eed8020053 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70165d0eed8020053 999999, fine_2c90e5ba65c68cf70165d0eed8020053 1000000, fine_2c90e5ba65c68cf70165d0eed8020053 5000000, fine_2c90e5ba65c68cf70165d0eed8020053 5000001) =
    (false, true, true, false) := by decide

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文
第四十条　违反本条例第二十四条规定，企业未按照规定提取和使用职工教育经费的，由县级以上人民政府人力资源社会保障部门责令改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161282af9de6dee := inBand 1000000 5000000
theorem rule_4028abcc612777930161282af9de6dee (fen : Nat) :
    fine_4028abcc612777930161282af9de6dee fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282af9de6dee 999999, fine_4028abcc612777930161282af9de6dee 1000000, fine_4028abcc612777930161282af9de6dee 5000000, fine_4028abcc612777930161282af9de6dee 5000001) =
    (false, true, true, false) := by decide

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文
第三十二条　违反本条例规定，有下列行为之一的，由县以上卫生行政部门给予警告、责令限期改正，并可处以二千元以上三万元以下罚款；情节严重的，提请同级人民政府决定停产整顿，对主管人员和直接责任人员由所在单位或上级主管部门给予行政处分；构成犯罪的，依法追究其刑事责任：
（一）涉及有害作业的建设项目未经卫生行政部门审查同意擅自施工的，或者未经卫生行政部门验收擅自投产的；
（二）有害作业场所的有害因素指标超过国家卫生标准，逾期不改的；
（三）未经审查同意擅自生产、引进或使用新的化学物品的；
（四）不按规定对劳动者进行职业健康检查或者违反规定安排有职业禁忌症的劳动者从事所禁忌的作业的；
（五）发生急性职业中毒和其他急性职业病造成重大影响的。
罚款一律上缴国库。
罚款区间 · 「二千元以上三万元以下罚款」
-/
def fine_4028abcc612777930161283d0a177c81 := inBand 200000 3000000
theorem rule_4028abcc612777930161283d0a177c81 (fen : Nat) :
    fine_4028abcc612777930161283d0a177c81 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 2800000 :=
  offset_iff 200000 3000000 fen (by decide)
example : (fine_4028abcc612777930161283d0a177c81 199999, fine_4028abcc612777930161283d0a177c81 200000, fine_4028abcc612777930161283d0a177c81 3000000, fine_4028abcc612777930161283d0a177c81 3000001) =
    (false, true, true, false) := by decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文
第五十一条　违反本条例规定，公共供水企业发现供水管网漏损或者接到漏损报告后超过二小时未赶赴现场处理的，由城市供水主管部门责令改正，可以处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081819aedd759019b4e0e39c738a0 := inBand 1000000 3000000
theorem rule_ff8081819aedd759019b4e0e39c738a0 (fen : Nat) :
    fine_ff8081819aedd759019b4e0e39c738a0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819aedd759019b4e0e39c738a0 999999, fine_ff8081819aedd759019b4e0e39c738a0 1000000, fine_ff8081819aedd759019b4e0e39c738a0 3000000, fine_ff8081819aedd759019b4e0e39c738a0 3000001) =
    (false, true, true, false) := by decide

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文
第四十三条　违反本条例第十一条第三款规定，被监督检查单位妨碍节能监督检查的，由县级以上人民政府发展改革部门或者有关节能管理部门予以警告，责令限期整改；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161282fe4cb7368 := inBand 1000000 3000000
theorem rule_4028abcc612777930161282fe4cb7368 (fen : Nat) :
    fine_4028abcc612777930161282fe4cb7368 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161282fe4cb7368 999999, fine_4028abcc612777930161282fe4cb7368 1000000, fine_4028abcc612777930161282fe4cb7368 3000000, fine_4028abcc612777930161282fe4cb7368 3000001) =
    (false, true, true, false) := by decide

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文
第十二条　对事实清楚、证明材料齐全的举荐、申报，评定委员会应当受理，并进行调查核实。
对事实不清、证明材料不齐全的举荐、申报，评定委员会应当自收到举荐、申报材料之日起五日内，一次性告知举荐人、申报人需要补齐的证明材料；必要时，评定委员会可以组织协调有关部门进行调查核实，收集证明材料。有关单位和个人应当积极配合，如实提供相关证明材料。
评定委员会应当自收到举荐、申报或者自行调查核实情况之日起三十日内作出是否确认的意见；情况复杂的，可以延长至六十日；需要以有关部门的处理、鉴定结论作为确认依据的，所需时间不计入确认期限。
期限余量 · 「自收到举荐、申报或者自行调查核实情况之日起三十日内」
-/
def left_4028abcc612777930161282afcfb6df2 := remaining .day 30
theorem rule_4028abcc612777930161282afcfb6df2 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282afcfb6df2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282afcfb6df2 .day 29, left_4028abcc612777930161282afcfb6df2 .day 30, left_4028abcc612777930161282afcfb6df2 .day 31, left_4028abcc612777930161282afcfb6df2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文
第三十七条　违反本条例第二十九条第三款规定，非法制造、贩卖辅警证件、制式服装或者标识的，由公安机关予以没收，处货值三倍以上五倍以下罚款，有违法所得的没收违法所得；非法使用辅警证件、制式服装或者标识的，由公安机关予以没收，并处三千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff80808175265dd4017670c405f076ac := inBand 300000 1000000
theorem rule_ff80808175265dd4017670c405f076ac (fen : Nat) :
    fine_ff80808175265dd4017670c405f076ac fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff80808175265dd4017670c405f076ac 299999, fine_ff80808175265dd4017670c405f076ac 300000, fine_ff80808175265dd4017670c405f076ac 1000000, fine_ff80808175265dd4017670c405f076ac 1000001) =
    (false, true, true, false) := by decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文
第九条　制造、修理计量器具的单位和个人，应当按照许可证批准的项目、种类、测量范围、准确度等级进行制造、修理。
企业名称、地址发生变化的，应当自营业执照变更之日起三十日内到原发证机关办理许可证变更手续。计量行政主管部门应当在十日内办理完毕。
许可证批准的项目、种类、测量范围、准确度等级和制造、修理场所等内容发生变化的，应当重新办理许可证审批手续。
期限余量 · 「自营业执照变更之日起三十日内」
-/
def left_4028abcc612777930161283d7f717cfb := remaining .day 30
theorem rule_4028abcc612777930161283d7f717cfb (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283d7f717cfb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161283d7f717cfb .day 29, left_4028abcc612777930161283d7f717cfb .day 30, left_4028abcc612777930161283d7f717cfb .day 31, left_4028abcc612777930161283d7f717cfb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文
第五十条　用人单位未按照规定为务工人员办理社会保险登记、变更登记或者注销登记，或者未按照规定申报应缴纳的社会保险费数额的，由劳动保障行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员可以处一千元以上五千元以下的罚款；情节特别严重的，对直接负责的主管人员和其他直接责任人员可以处五千元以上一万元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819aedd494019b4e0e529330d2 := inBand 100000 500000
theorem rule_ff8081819aedd494019b4e0e529330d2 (fen : Nat) :
    fine_ff8081819aedd494019b4e0e529330d2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819aedd494019b4e0e529330d2 99999, fine_ff8081819aedd494019b4e0e529330d2 100000, fine_ff8081819aedd494019b4e0e529330d2 500000, fine_ff8081819aedd494019b4e0e529330d2 500001) =
    (false, true, true, false) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第五十二条　机动车驾驶人违反道路交通安全法律、法规关于道路通行规定的，处警告或者二十元以上五十元以下罚款。法律、法规和本条例另有规定的除外。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_4028abcc61277793016127df35d91e10 := inBand 2000 5000
theorem rule_4028abcc61277793016127df35d91e10 (fen : Nat) :
    fine_4028abcc61277793016127df35d91e10 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_4028abcc61277793016127df35d91e10 1999, fine_4028abcc61277793016127df35d91e10 2000, fine_4028abcc61277793016127df35d91e10 5000, fine_4028abcc61277793016127df35d91e10 5001) =
    (false, true, true, false) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文
第六十三条　违反本条例第二十九条规定，出租车客运经营者以预设目的地等方式从事定线运输的，由县级以上人民政府交通运输主管部门责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808181927f127601966b13010d266e := inBand 500000 3000000
theorem rule_ff808181927f127601966b13010d266e (fen : Nat) :
    fine_ff808181927f127601966b13010d266e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181927f127601966b13010d266e 499999, fine_ff808181927f127601966b13010d266e 500000, fine_ff808181927f127601966b13010d266e 3000000, fine_ff808181927f127601966b13010d266e 3000001) =
    (false, true, true, false) := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文
第五十条　邮政管理部门应当按照有关规定及时处理用户投诉、申诉。
邮政企业、快递企业应当做好用户投诉和邮政管理等相关部门转办的投诉、申诉处理工作；对本企业接到的用户投诉，应当自接到之日起七日内办理完毕并将办理结果告知用户。
期限余量 · 「自接到之日起七日内」
-/
def left_ff8081819b5e239c019b67eb1e2e25e5 := remaining .day 7
theorem rule_ff8081819b5e239c019b67eb1e2e25e5 (used : Nat) :
    (∃ r : Int, left_ff8081819b5e239c019b67eb1e2e25e5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819b5e239c019b67eb1e2e25e5 .day 6, left_ff8081819b5e239c019b67eb1e2e25e5 .day 7, left_ff8081819b5e239c019b67eb1e2e25e5 .day 8, left_ff8081819b5e239c019b67eb1e2e25e5 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文
第二十二条　未按采集证的规定采集省重点保护野生植物的，由野生植物主管部门没收采集的野生植物和违法所得，并处一千元以上五千元以下罚款，并可以吊销采集证。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff54a6401a040df17a47f02 := inBand 100000 500000
theorem rule_ff8081819ff54a6401a040df17a47f02 (fen : Nat) :
    fine_ff8081819ff54a6401a040df17a47f02 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a040df17a47f02 99999, fine_ff8081819ff54a6401a040df17a47f02 100000, fine_ff8081819ff54a6401a040df17a47f02 500000, fine_ff8081819ff54a6401a040df17a47f02 500001) =
    (false, true, true, false) := by decide

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文
第三十条　建设单位应当将建设工程的地震安全性评价业务委托给具有相应资质的地震安全性评价单位。地震安全性评价单位对建设工程进行地震安全性评价后，应当编制地震安全性评价报告，并对报告的质量负责。
地震安全性评价报告须经省人民政府地震工作主管部门审定；未经审定的，不得作为审批抗震设防要求的依据。
省人民政府地震工作主管部门应当自收到地震安全性评价报告之日起十五日内进行审定，在确定建设工程的抗震设防要求后，以书面形式通知建设单位，并告知建设工程所在地的省辖市、县级人民政府地震工作主管部门。
期限余量 · 「自收到地震安全性评价报告之日起十五日内」
-/
def left_4028abcc61277793016127d87dfc1773 := remaining .day 15
theorem rule_4028abcc61277793016127d87dfc1773 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d87dfc1773 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127d87dfc1773 .day 14, left_4028abcc61277793016127d87dfc1773 .day 15, left_4028abcc61277793016127d87dfc1773 .day 16, left_4028abcc61277793016127d87dfc1773 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文
第三十三条　违反本条例规定，露天矿山企业未按照国家规定设立矿山地质环境治理恢复基金账户，提取矿山地质环境治理恢复基金的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff80818187c296200187c5efc4a013f4 := inBand 3000000 10000000
theorem rule_ff80818187c296200187c5efc4a013f4 (fen : Nat) :
    fine_ff80818187c296200187c5efc4a013f4 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff80818187c296200187c5efc4a013f4 2999999, fine_ff80818187c296200187c5efc4a013f4 3000000, fine_ff80818187c296200187c5efc4a013f4 10000000, fine_ff80818187c296200187c5efc4a013f4 10000001) =
    (false, true, true, false) := by decide

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文
第四十六条　境外组织违反本条例第十五条规定的，由县级以上人民政府文化主管部门责令改正，给予警告，没收违法所得及调查中取得的实物、资料；情节严重的，并处十万元以上五十万元以下的罚款。
境外个人违反本条例第十五条第一款规定的，由县级以上人民政府文化主管部门责令改正，给予警告，没收违法所得及调查中取得的实物、资料；情节严重的，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016127ec00542bb2 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127ec00542bb2 (fen : Nat) :
    fine_4028abcc61277793016127ec00542bb2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127ec00542bb2 999999, fine_4028abcc61277793016127ec00542bb2 1000000, fine_4028abcc61277793016127ec00542bb2 5000000, fine_4028abcc61277793016127ec00542bb2 5000001) =
    (false, true, true, false) := by decide

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文
第十四条　县级以上人民代表大会及其常务委员会批准的预算、预算调整方案和决算及其相关决议，自批准、通过之日起三十日内由本级人民代表大会常务委员会报上一级人民代表大会常务委员会备案。
期限余量 · 「自批准、通过之日起三十日内」
-/
def left_2c90e5ba68882524016903a8f16c13dc := remaining .day 30
theorem rule_2c90e5ba68882524016903a8f16c13dc (used : Nat) :
    (∃ r : Int, left_2c90e5ba68882524016903a8f16c13dc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba68882524016903a8f16c13dc .day 29, left_2c90e5ba68882524016903a8f16c13dc .day 30, left_2c90e5ba68882524016903a8f16c13dc .day 31, left_2c90e5ba68882524016903a8f16c13dc .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第四十八条　小作坊、小经营店和小摊点接触直接入口食品从业人员未取得有效健康证明的，由县级人民政府食品药品监督管理部门责令停止相关食品生产经营活动，处三百元以上五百元以下罚款。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def fine_4028abcc61277793016128303b1873c4 := inBand 30000 50000
theorem rule_4028abcc61277793016128303b1873c4 (fen : Nat) :
    fine_4028abcc61277793016128303b1873c4 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (fine_4028abcc61277793016128303b1873c4 29999, fine_4028abcc61277793016128303b1873c4 30000, fine_4028abcc61277793016128303b1873c4 50000, fine_4028abcc61277793016128303b1873c4 50001) =
    (false, true, true, false) := by decide

/- 《河南省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018050640b4028ea
原文
第八条　餐饮服务提供者未按照规定向本单位餐饮服务从业人员免费提供口罩的，由县级人民政府市场监管部门责令改正；拒不改正的，予以通报批评并处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081817fd98341018050640b4028ea := inBand 200000 500000
theorem rule_ff8081817fd98341018050640b4028ea (fen : Nat) :
    fine_ff8081817fd98341018050640b4028ea fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081817fd98341018050640b4028ea 199999, fine_ff8081817fd98341018050640b4028ea 200000, fine_ff8081817fd98341018050640b4028ea 500000, fine_ff8081817fd98341018050640b4028ea 500001) =
    (false, true, true, false) := by decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文
第五十二条　违反本条例第三十九条第一款规定，高速公路经营者擅自关闭服务区的，由省交通运输主管部门责令改正，拒不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff80818187c296200187c5c8a103124d := inBand 5000000 10000000
theorem rule_ff80818187c296200187c5c8a103124d (fen : Nat) :
    fine_ff80818187c296200187c5c8a103124d fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80818187c296200187c5c8a103124d 4999999, fine_ff80818187c296200187c5c8a103124d 5000000, fine_ff80818187c296200187c5c8a103124d 10000000, fine_ff80818187c296200187c5c8a103124d 10000001) =
    (false, true, true, false) := by decide

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文
第六十三条　违反本条例第四十三条规定的，由黄河河道主管机关责令纠正违法行为、采取补救措施，可以处一万元以上五万元以下罚款、没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818187c29b140187c5f564a614e8 := inBand 1000000 5000000
theorem rule_ff80818187c29b140187c5f564a614e8 (fen : Nat) :
    fine_ff80818187c29b140187c5f564a614e8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818187c29b140187c5f564a614e8 999999, fine_ff80818187c29b140187c5f564a614e8 1000000, fine_ff80818187c29b140187c5f564a614e8 5000000, fine_ff80818187c29b140187c5f564a614e8 5000001) =
    (false, true, true, false) := by decide

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文
第四十六条　有关单位或者个人有下列行为之一的，由县级以上黄河河务部门按照下列规定进行处罚：
（一）违反本条例第三十一条规定，在黄河伏秋汛期架设新浮桥，或者未按照要求拆除浮桥的，处一万元以上三万元以下罚款；
（二）违反本条例第三十二条第二款规定，在黄河河道管理范围内采淘铁砂或者在禁采区、禁采期采砂的，责令限期改正，没收非法所得，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181927f0931019405f7e3251c18 := inBand 1000000 3000000
theorem rule_ff808181927f0931019405f7e3251c18 (fen : Nat) :
    fine_ff808181927f0931019405f7e3251c18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f0931019405f7e3251c18 999999, fine_ff808181927f0931019405f7e3251c18 1000000, fine_ff808181927f0931019405f7e3251c18 3000000, fine_ff808181927f0931019405f7e3251c18 3000001) =
    (false, true, true, false) := by decide

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文
第二十一条　违反本条例第二十条第二项、第四项、第五项规定的，由乡镇人民政府、街道办事处责令改正，对单位处一万元以上五万元以下的罚款，对个人处警告或者一百元以上五百元以下的罚款。
违反本条例第二十条第六项规定，在居民住宅楼的公共走道、楼梯间、门厅内为电动自行车、电动两轮摩托车、电动三轮车充电的，由乡镇人民政府、街道办事处或者公安派出所责令改正；拒不改正的，处二百元罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819f12cba7019f446153205cb6 := inBand 1000000 5000000
theorem rule_ff8081819f12cba7019f446153205cb6 (fen : Nat) :
    fine_ff8081819f12cba7019f446153205cb6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819f12cba7019f446153205cb6 999999, fine_ff8081819f12cba7019f446153205cb6 1000000, fine_ff8081819f12cba7019f446153205cb6 5000000, fine_ff8081819f12cba7019f446153205cb6 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
