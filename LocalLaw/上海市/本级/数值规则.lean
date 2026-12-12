import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《上海口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e715700b375e
原文
第十三条　在口岸开放范围内，码头、航站楼、车站等作业区需要对外开通启用的，由作业区运营单位向市口岸服务部门提出。对外开通启用的作业区，应当符合上海口岸开放规划，具备相关主管部门认可的工程立项手续及生产运行条件，其口岸查验配套设施等查验和监管条件应当符合口岸查验监管要求。
市口岸服务部门应当自受理之日起二十个工作日内牵头，会同口岸查验机构对作业区生产、安全、查验和监管条件等进行验收，并应当在验收合格后五个工作日内报市人民政府，由市人民政府批准对外开通启用，并报国家口岸主管部门备案。
经市人民政府批准对外开通启用的码头、航站楼、车站等作业区扩建、改建的，应当按照前两款规定办理对外开通启用手续。
期限余量 · 「自受理之日起二十个工作日内」
-/
def left_ff808081736bb19d0173e715700b375e := remaining .workday 20
theorem rule_ff808081736bb19d0173e715700b375e (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0173e715700b375e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808081736bb19d0173e715700b375e .workday 19, left_ff808081736bb19d0173e715700b375e .workday 20, left_ff808081736bb19d0173e715700b375e .workday 21, left_ff808081736bb19d0173e715700b375e .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文
第三十一条　权利人、利害关系人认为不动产登记簿记载的事项有错误，可以申请更正登记。
不动产登记机构受理更正登记申请后，应当中止办理相关的不动产抵押、转移、变更等登记，并暂缓受理新的登记申请；更正登记完成后，应当恢复办理。
行政机关作出撤销不动产登记的行政复议决定或者人民法院作出撤销不动产登记的判决的，不动产登记机构应当自行政复议决定或者判决发生法律效力之日起三日内予以更正；但在错误登记之后已经办理了涉及不动产权利处分的登记、预告登记和查封登记的除外。
原权利人死亡或者终止无法恢复原登记状态的，应当在不动产登记簿中注明相关事实，不颁发不动产权属证书。
期限余量 · 「自行政复议决定或者判决发生法律效力之日起三日内」
-/
def left_ff80808177e75f88017887c31fbc3c10 := remaining .day 3
theorem rule_ff80808177e75f88017887c31fbc3c10 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f88017887c31fbc3c10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80808177e75f88017887c31fbc3c10 .day 2, left_ff80808177e75f88017887c31fbc3c10 .day 3, left_ff80808177e75f88017887c31fbc3c10 .day 4, left_ff80808177e75f88017887c31fbc3c10 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文
第十九条　市知识产权局应当自收到专利侵权纠纷处理请求书和有关证据之日起五日内，作出是否受理的决定，并书面通知请求人。提交的材料不全的，市知识产权局可以要求请求人在规定的时间内予以补全。
期限余量 · 「自收到专利侵权纠纷处理请求书和有关证据之日起五日内」
-/
def left_4028abcc61277793016127ec3d072bf2 := remaining .day 5
theorem rule_4028abcc61277793016127ec3d072bf2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ec3d072bf2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127ec3d072bf2 .day 4, left_4028abcc61277793016127ec3d072bf2 .day 5, left_4028abcc61277793016127ec3d072bf2 .day 6, left_4028abcc61277793016127ec3d072bf2 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文
第二十九条　生产者、销售者对检验结论有异议的，可以自收到检验结论之日起十五日内，按照国家规定提出书面复检申请。复检结论与原结论一致的，复检费用由提出异议的生产者、销售者承担；复检结论与原结论不一致的，复检费用由委托检验的行政管理部门承担。
生产者、销售者逾期不提出复检申请的，视为承认检验结论。
期限余量 · 「自收到检验结论之日起十五日内」
-/
def left_4028abcc61277793016127f471923487 := remaining .day 15
theorem rule_4028abcc61277793016127f471923487 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f471923487 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127f471923487 .day 14, left_4028abcc61277793016127f471923487 .day 15, left_4028abcc61277793016127f471923487 .day 16, left_4028abcc61277793016127f471923487 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文
第二十七条　符合本条例第二十三条规定的夫妻，要求安排再生育子女的，应当按照下列程序办理：
（一）向女方户籍地的乡、镇人民政府或者街道办事处提交再生育申请表，并提供本条例规定的材料。
（二）乡、镇人民政府或者街道办事处应当自收到再生育申请表及本条例规定的全部材料之日起七个工作日内提出受理意见，并将受理意见及全部申请材料报区卫生健康部门。
（三）区卫生健康部门应当自收到乡、镇人民政府或者街道办事处报送的受理意见和全部申请材料之日起十个工作日内审查完毕。对符合条件的，发给再生育告知书；对不符合条件的，应当书面通知申请人，并说明理由。
依据本条例第二十五条规定，选择适用本条例规定要求安排再生育子女的，向本市一方户籍地的乡、镇人民政府或者街道办事处按照前款规定的程序办理。
期限余量 · 「自收到乡、镇人民政府或者街道办事处报送的受理意见和全部申请材料之日起十个工作日内」
-/
def left_ff8081817f3b9178017f4f90542e04f4 := remaining .workday 10
theorem rule_ff8081817f3b9178017f4f90542e04f4 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f4f90542e04f4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817f3b9178017f4f90542e04f4 .workday 9, left_ff8081817f3b9178017f4f90542e04f4 .workday 10, left_ff8081817f3b9178017f4f90542e04f4 .workday 11, left_ff8081817f3b9178017f4f90542e04f4 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文
第十五条　承办单位对不属于本单位职权范围的代表建议、批评和意见，应当在收到之日起七个工作日内，向市人民代表大会常务委员会代表工作委员会或者市人民政府办公厅说明情况，经同意后退回，不得滞留或者自行转办。
市人民代表大会常务委员会代表工作委员会或者市人民政府办公厅应当对承办单位退回的代表建议、批评和意见及时研究并交办。
代表对交办或者分办有意见的，可以向市人民代表大会常务委员会代表工作委员会提出。市人民代表大会常务委员会代表工作委员会会同有关机关、组织研究后及时向代表反馈处理情况。
期限余量 · 「七个工作日内」
-/
def left_ff8081819a7c97b2019ac9c3259f1c87 := remaining .workday 7
theorem rule_ff8081819a7c97b2019ac9c3259f1c87 (used : Nat) :
    (∃ r : Int, left_ff8081819a7c97b2019ac9c3259f1c87 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819a7c97b2019ac9c3259f1c87 .workday 6, left_ff8081819a7c97b2019ac9c3259f1c87 .workday 7, left_ff8081819a7c97b2019ac9c3259f1c87 .workday 8, left_ff8081819a7c97b2019ac9c3259f1c87 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文
第十七条　市人民代表大会专门委员会审议代表议案，涉及需要先征求本市有关机关、组织的意见，再进行审议的事项时，应当在大会闭会之日起十五日内，将代表议案交由本市有关机关、组织进行研究。本市有关机关、组织应当在大会闭会之日起三十日内提出意见。
本市有关机关、组织在研究代表议案时，应当先听取领衔代表对议案的说明和对议案的办理建议。
期限余量 · 「三十日内」
-/
def left_ff8081819a7c97b2019ac9c29eb31c82 := remaining .day 30
theorem rule_ff8081819a7c97b2019ac9c29eb31c82 (used : Nat) :
    (∃ r : Int, left_ff8081819a7c97b2019ac9c29eb31c82 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819a7c97b2019ac9c29eb31c82 .day 29, left_ff8081819a7c97b2019ac9c29eb31c82 .day 30, left_ff8081819a7c97b2019ac9c29eb31c82 .day 31, left_ff8081819a7c97b2019ac9c29eb31c82 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
原文
第十七条　区人民政府应当将发布的决定、命令、规定、细则、办法等规范性文件，自公布之日起三十日内报送本级人民代表大会常务委员会备案。区人民代表大会法制委员会会同人民代表大会有关专门委员会或者常务委员会工作机构进行审查，提出审查意见。
对规范性文件进行审查，主要审查是否存在下列情形：
（一）同宪法、法律、行政法规和本市地方性法规相抵触；
（二）同本级或者上级人民代表大会及其常务委员会的决议、决定相抵触；
（三）超越法定权限，限制或者剥夺公民、法人和其他组织合法权利，或者增加公民、法人和其他组织义务；
（四）违背法定程序；
（五）其他依法应当予以撤销的情形。
区人民代表大会专门委员会、常务委员会工作机构应当自收到规范性文件之日起三十日内提出书面审查意见。经过审查，认为规范性文件存在前款所列情形之一的，区人民代表大会常务委员会应当书面告知制定机关，并要求制定机关在指定期限内提出处理意见。制定机关在指定期限内对规范性文件仍不予修改或者废止的，区人民代表大会常务委员会可以依法撤销和纠正违法的规范性文件。
区人民代表大会常务委员会可以参照上海市人民代表大会常务委员会关于规范性文件备案审查的有关规定，制定规范性文件备案审查的实施办法。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff8081818d736e08018d784e528412d5 := remaining .day 30
theorem rule_ff8081818d736e08018d784e528412d5 (used : Nat) :
    (∃ r : Int, left_ff8081818d736e08018d784e528412d5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d736e08018d784e528412d5 .day 29, left_ff8081818d736e08018d784e528412d5 .day 30, left_ff8081818d736e08018d784e528412d5 .day 31, left_ff8081818d736e08018d784e528412d5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文
第十条　规范性文件应当自公布之日起三十日内报送备案。
报送备案，应当按要求一并报送备案报告、规范性文件正式文本及相关说明材料的纸质文本一式三份和电子文本。
报送单位应当通过市人大常委会备案审查信息系统报送全部备案文件的电子文本，报送的电子文本应当符合全国人大常委会工作机构印发的格式标准和要求。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff808181927f0e7b0193f2d77a4a4fed := remaining .day 30
theorem rule_ff808181927f0e7b0193f2d77a4a4fed (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193f2d77a4a4fed .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0193f2d77a4a4fed .day 29, left_ff808181927f0e7b0193f2d77a4a4fed .day 30, left_ff808181927f0e7b0193f2d77a4a4fed .day 31, left_ff808181927f0e7b0193f2d77a4a4fed .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文
第三十三条　违反本条例规定，由价格监督检查机构依照下列规定实施处罚：
（一）违反第十八条第二款规定的，责令消除影响，处一千元以上一万元以下罚款；
（二）违反第十九条第二款规定的，没收违法所得，处违法所得一倍以上三倍以下或者一千元以上一万元以下罚款；情节严重的，处违法所得三倍以上五倍以下或者一万元以上三万元以下罚款；
（三）违反第二十条规定的，对市场的主办者给予通报批评或者由其所在单位、上级主管部门给予行政处分；
（四）违反第二十一条第一款、第三款规定的，没收违法所得，处违法所得一倍以上三倍以下或者一千元以上一万元以下罚款；情节严重的，处违法所得三倍以上五倍以下或者一万元以上五万元以下罚款；
（五）违反第二十二条第一款规定的，责令改正，没收违法所得，可以并处一千元以上五千元以下罚款。违反第二十二条第二款规定的，处一百元以上二千元以下罚款。违反第二十二条第三款、第四款规定的，没收违法所得，责令改正，可以处违法所得一倍以上三倍以下或者一千元以上一万元以下罚款；情节严重的，处违法所得三倍以上五倍以下或者一万元以上三万元以下罚款，可以提请工商行政管理部门依法责令停业整顿、吊销营业执照；
（六）违反第二十三条第一款、第二款规定的，没收违法所得，处违法所得一倍以上三倍以下罚款。违反第二十三条第三款规定的，处一千元以上一万元以下罚款。违反第二十三条第一款、第三款规定，情节严重的，处违法所得三倍以上五倍以下或者一万元以上三万元以下罚款，可以提请工商行政管理部门依法责令停业整顿、吊销营业执照；
（七）违反第二十四条第二款规定的，没收违法所得，处违法所得一倍以上三倍以下或者一千元以上一万元以下罚款；情节严重的，处违法所得三倍以上五倍以下或者一万元以上三万元以下罚款；
（八）违反第二十五条第一款规定的，处一千元以上一万元以下罚款；情节严重的，处一万元以上三万元以下罚款。违反第二十五条第二款规定的，处低于成本价销售商品总额一倍以上二倍以下的罚款；情节严重的，处二倍以上三倍以下的罚款。
上款所列，凡情节严重的，应当分别对主管负责人员和直接责任人处三百元以上三千元以下罚款，并由其所在单位或者上级主管部门给予行政处分。
违反本条例规定给消费者造成损失或者损害的，应当给予补偿或者赔偿；构成犯罪的，依法追究刑事责任。
法律、法规对行使行政处罚权的机关另有规定的，从其规定。
对同一价格违法行为不得作两次以上的罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161285cc89f1c03 := inBand 1000000 5000000
theorem rule_4028abcc612777930161285cc89f1c03 (fen : Nat) :
    fine_4028abcc612777930161285cc89f1c03 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161285cc89f1c03 999999, fine_4028abcc612777930161285cc89f1c03 1000000, fine_4028abcc612777930161285cc89f1c03 5000000, fine_4028abcc612777930161285cc89f1c03 5000001) =
    (false, true, true, false) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文
第三十二条　本市实施政务服务“好差评”制度，提高政务服务水平。“好差评”制度覆盖本市全部政务服务事项、被评价对象、服务渠道。评价和回复应当公开。
本市各级人民政府及其有关部门应当建立差评和投诉问题调查核实、督促整改和反馈机制。对实名差评事项，业务办理单位应当在一个工作日内联系核实。对于情况清楚、诉求合理的事项，立即整改；对于情况复杂、一时难以解决的事项，限期整改。整改情况及时向企业和群众反馈。政务服务主管部门应当对实名差评整改情况进行跟踪回访。
期限余量 · 「一个工作日内」
-/
def left_ff8081819c46fcc5019c51574b614bc1 := remaining .workday 1
theorem rule_ff8081819c46fcc5019c51574b614bc1 (used : Nat) :
    (∃ r : Int, left_ff8081819c46fcc5019c51574b614bc1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081819c46fcc5019c51574b614bc1 .workday 0, left_ff8081819c46fcc5019c51574b614bc1 .workday 1, left_ff8081819c46fcc5019c51574b614bc1 .workday 2, left_ff8081819c46fcc5019c51574b614bc1 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文
第五十条　物业服务企业应当自物业服务合同终止之日起十日内，向建设单位或者业主委员会移交下列资料和财物：
（一）本规定第十一条第一款、第四十七条规定的资料；
（二）物业服务期间形成的物业共用部分运行、维修、更新、改造和养护的有关资料；
（三）公共收益的结余；
（四）采用酬金制计费方式的，产生的物业服务资金结余以及用物业服务资金购置的财物；
（五）物业管理用房；
（六）应当移交的其他资料和财物。
期限余量 · 「自物业服务合同终止之日起十日内」
-/
def left_ff8081818d736dae018d786cda671707 := remaining .day 10
theorem rule_ff8081818d736dae018d786cda671707 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018d786cda671707 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818d736dae018d786cda671707 .day 9, left_ff8081818d736dae018d786cda671707 .day 10, left_ff8081818d736dae018d786cda671707 .day 11, left_ff8081818d736dae018d786cda671707 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efb55a2f83
原文
第十条　申请住房公积金贷款的职工，应当向市公积金管理中心提交贷款申请书和相关证明材料。
市公积金管理中心应当自受理住房公积金贷款申请之日起十五日内作出准予贷款或者不准贷款的决定，并书面通知申请人。准予贷款的，由受托银行办理贷款手续；不准贷款的，市公积金管理中心应当说明理由。
期限余量 · 「自受理住房公积金贷款申请之日起十五日内」
-/
def left_4028abcc61277793016127efb55a2f83 := remaining .day 15
theorem rule_4028abcc61277793016127efb55a2f83 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127efb55a2f83 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127efb55a2f83 .day 14, left_4028abcc61277793016127efb55a2f83 .day 15, left_4028abcc61277793016127efb55a2f83 .day 16, left_4028abcc61277793016127efb55a2f83 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文
第二十三条　住房租赁企业、房地产经纪机构应当自领取营业执照之日起三十日内，向区房屋管理部门备案，报送开业信息。
住房租赁企业、房地产经纪机构应当具备与经营规模相适应的自有资金、专业人员、管理制度和风险防控能力。
期限余量 · 「自领取营业执照之日起三十日内」
-/
def left_ff8081819c46fdc3019c51843f8b4d51 := remaining .day 30
theorem rule_ff8081819c46fdc3019c51843f8b4d51 (used : Nat) :
    (∃ r : Int, left_ff8081819c46fdc3019c51843f8b4d51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819c46fdc3019c51843f8b4d51 .day 29, left_ff8081819c46fdc3019c51843f8b4d51 .day 30, left_ff8081819c46fdc3019c51843f8b4d51 .day 31, left_ff8081819c46fdc3019c51843f8b4d51 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文
第六十六条　违反本条例第六十条第二款规定，开展高危险性体育项目未按照要求备案的，由体育部门责令限期改正，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818c24da9e018cebe351d85720 := inBand 100000 1000000
theorem rule_ff8081818c24da9e018cebe351d85720 (fen : Nat) :
    fine_ff8081818c24da9e018cebe351d85720 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818c24da9e018cebe351d85720 99999, fine_ff8081818c24da9e018cebe351d85720 100000, fine_ff8081818c24da9e018cebe351d85720 1000000, fine_ff8081818c24da9e018cebe351d85720 1000001) =
    (false, true, true, false) := by decide

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文
第三十六条　违反本条例规定，有下列行为之一的，由市水务局或者区供水行政主管部门责令其停止违法行为，并处以五千元以上五万元以下的罚款；造成损失的，由责任方依法赔偿损失；对负有直接责任的主管人员和其他直接责任人员，由其所在单位或者上级机关给予处分：
（一）违反供水发展规划及其年度建设计划的；
（二）无证或者超越资质证书规定的经营范围进行供水工程的设计或者施工的；
（三）未按照国家规定的技术标准和规范进行供水工程设计或者施工的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8081817f420ac8017f4f61691001f0 := inBand 500000 5000000
theorem rule_ff8081817f420ac8017f4f61691001f0 (fen : Nat) :
    fine_ff8081817f420ac8017f4f61691001f0 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817f420ac8017f4f61691001f0 499999, fine_ff8081817f420ac8017f4f61691001f0 500000, fine_ff8081817f420ac8017f4f61691001f0 5000000, fine_ff8081817f420ac8017f4f61691001f0 5000001) =
    (false, true, true, false) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文
第三十九条　违反本条例第二十八条的规定，制造、销售盗窃电能装置的，由市电力运行主管部门责令改正，没收违法所得和盗窃电能装置及其专用生产工具，并处以一万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebc2caa0a3600 := inBand 1000000 10000000
theorem rule_ff8080816eb1afb8016ebc2caa0a3600 (fen : Nat) :
    fine_ff8080816eb1afb8016ebc2caa0a3600 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebc2caa0a3600 999999, fine_ff8080816eb1afb8016ebc2caa0a3600 1000000, fine_ff8080816eb1afb8016ebc2caa0a3600 10000000, fine_ff8080816eb1afb8016ebc2caa0a3600 10000001) =
    (false, true, true, false) := by decide

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文
第十三条　使用财政资金出资购置、建设大型科学仪器设施的管理单位，应当自完成安装、调试验收之日起三十日内，将购置、建设的大型科学仪器设施的名称、类别、型号、应用范围、共享时段和方式、收费标准等信息，通过市共享服务平台向市科技行政管理部门报送。鼓励管理单位将使用非财政资金出资购置、建设的大型科学仪器设施的相关信息，按照前述规定进行报送。
市科技行政管理部门应当将管理单位报送的信息汇总、分类后，在市共享服务平台上发布。
期限余量 · 「自完成安装、调试验收之日起三十日内」
-/
def left_ff8081817f3b2e8d017f4f84ed113012 := remaining .day 30
theorem rule_ff8081817f3b2e8d017f4f84ed113012 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b2e8d017f4f84ed113012 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817f3b2e8d017f4f84ed113012 .day 29, left_ff8081817f3b2e8d017f4f84ed113012 .day 30, left_ff8081817f3b2e8d017f4f84ed113012 .day 31, left_ff8081817f3b2e8d017f4f84ed113012 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文
第二十条　违反本规定的行为，法律、法规有处罚规定的，依照法律、法规的规定处罚。
从事电子商务的企业违反本规定有下列情形之一的，由工商行政管理部门责令限期改正，可以处以警告；逾期不改正的，处以一千元以上一万元以下的罚款：
（一）未按规定在其经营网页上公开营业执照信息的。
（二）未按规定提供购货凭证或者服务单据的。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127fe68a33f8e := inBand 100000 1000000
theorem rule_4028abcc61277793016127fe68a33f8e (fen : Nat) :
    fine_4028abcc61277793016127fe68a33f8e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127fe68a33f8e 99999, fine_4028abcc61277793016127fe68a33f8e 100000, fine_4028abcc61277793016127fe68a33f8e 1000000, fine_4028abcc61277793016127fe68a33f8e 1000001) =
    (false, true, true, false) := by decide

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文
第十八条　电力企业违反本规定第八条第三款规定，未按时提供安全施工建议或者未按照要求派员到现场实施安全监护，造成后果的，由市电力行政管理部门处以一万元以上十万元以下的罚款。
电力企业违反本规定，影响电力用户正常用电或者造成他人人身财产损害的，应当依法承担相应的民事责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_4028abcc61277793016127fe65a83f8a := inBand 1000000 10000000
theorem rule_4028abcc61277793016127fe65a83f8a (fen : Nat) :
    fine_4028abcc61277793016127fe65a83f8a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127fe65a83f8a 999999, fine_4028abcc61277793016127fe65a83f8a 1000000, fine_4028abcc61277793016127fe65a83f8a 10000000, fine_4028abcc61277793016127fe65a83f8a 10000001) =
    (false, true, true, false) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文
第三十七条　信访事项应当自受理之日起六十日内办结；情况复杂的，经本行政机关负责人批准，可以适当延长信访处理期限，但延长期限不得超过三十日，并告知信访人延期理由。法律、行政法规另有规定的，从其规定。
期限余量 · 「自受理之日起六十日内」
-/
def left_ff8080816eb1afb8016ebc0a8d7932d4 := remaining .day 60
theorem rule_ff8080816eb1afb8016ebc0a8d7932d4 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebc0a8d7932d4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8080816eb1afb8016ebc0a8d7932d4 .day 59, left_ff8080816eb1afb8016ebc0a8d7932d4 .day 60, left_ff8080816eb1afb8016ebc0a8d7932d4 .day 61, left_ff8080816eb1afb8016ebc0a8d7932d4 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文
第十七条　在本市依法登记注册的出版单位应当自图书、报纸、期刊、音像制品等正式出版物出版之日起六十日内，向上海图书馆交存一册（套、件）正式出版物。上海图书馆应当出具交存凭证，并依法妥善保存、管理和使用。
上海图书馆应当定期编制正式出版物交存本目录并向社会公布。
期限余量 · 「自图书、报纸、期刊、音像制品等正式出版物出版之日起六十日内」
-/
def left_ff808181927f09310193f2d0494b4028 := remaining .day 60
theorem rule_ff808181927f09310193f2d0494b4028 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193f2d0494b4028 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181927f09310193f2d0494b4028 .day 59, left_ff808181927f09310193f2d0494b4028 .day 60, left_ff808181927f09310193f2d0494b4028 .day 61, left_ff808181927f09310193f2d0494b4028 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869272ed1b7e85
原文
第十九条　个人在禁止吸烟场所吸烟且不听劝阻的，由本条例第十六条规定的有关部门责令改正，并处以五十元以上两百元以下的罚款。
罚款区间 · 「五十元以上两百元以下的罚款」
-/
def fine_ff808181868d680801869272ed1b7e85 := inBand 5000 20000
theorem rule_ff808181868d680801869272ed1b7e85 (fen : Nat) :
    fine_ff808181868d680801869272ed1b7e85 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181868d680801869272ed1b7e85 4999, fine_ff808181868d680801869272ed1b7e85 5000, fine_ff808181868d680801869272ed1b7e85 20000, fine_ff808181868d680801869272ed1b7e85 20001) =
    (false, true, true, false) := by decide

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文
第四十四条　经营者应当自受理乘客投诉之日起十个工作日内作出答复。乘客对经营者的答复有异议的，可以向市运输管理处或者区运输管理机构申诉。
市运输管理处或者区运输管理机构应当自受理乘客投诉或者申诉之日起二十个工作日内作出答复。
期限余量 · 「自受理乘客投诉之日起十个工作日内」
-/
def left_ff808081736ba7420173e6cc44b63647 := remaining .workday 10
theorem rule_ff808081736ba7420173e6cc44b63647 (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420173e6cc44b63647 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736ba7420173e6cc44b63647 .workday 9, left_ff808081736ba7420173e6cc44b63647 .workday 10, left_ff808081736ba7420173e6cc44b63647 .workday 11, left_ff808081736ba7420173e6cc44b63647 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文
第四十一条　违反本条例规定，非法制造、销售辅警制式服装、标识的，由公安机关予以没收，并处一千元以上五千元以下罚款；非法购买、使用辅警制式服装、标识的，由公安机关予以没收，处警告或者二百元以上一千元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181842c261c0184e007d4bc477d := inBand 100000 500000
theorem rule_ff808181842c261c0184e007d4bc477d (fen : Nat) :
    fine_ff808181842c261c0184e007d4bc477d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181842c261c0184e007d4bc477d 99999, fine_ff808181842c261c0184e007d4bc477d 100000, fine_ff808181842c261c0184e007d4bc477d 500000, fine_ff808181842c261c0184e007d4bc477d 500001) =
    (false, true, true, false) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文
第四十八条　市、区交通行政管理部门按照本条例规定受理有关申请的，应当自受理之日起十五日内作出书面审批决定。
期限余量 · 「自受理之日起十五日内」
-/
def left_ff808181927f127601955fa519ff262a := remaining .day 15
theorem rule_ff808181927f127601955fa519ff262a (used : Nat) :
    (∃ r : Int, left_ff808181927f127601955fa519ff262a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f127601955fa519ff262a .day 14, left_ff808181927f127601955fa519ff262a .day 15, left_ff808181927f127601955fa519ff262a .day 16, left_ff808181927f127601955fa519ff262a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文
第三十五条　收容的犬只自被收容之日起三十日内无人领养的，视为无主犬只，由犬只收容所按照国家和本市有关规定处理。
期限余量 · 「自被收容之日起三十日内」
-/
def left_4028abcc612777930161285ce97d1c24 := remaining .day 30
theorem rule_4028abcc612777930161285ce97d1c24 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285ce97d1c24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285ce97d1c24 .day 29, left_4028abcc612777930161285ce97d1c24 .day 30, left_4028abcc612777930161285ce97d1c24 .day 31, left_4028abcc612777930161285ce97d1c24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文
第九十四条　对已备案的养老服务机构，民政部门应当自备案之日起二十个工作日内进行现场检查，并核实备案信息；对未备案的养老服务机构，民政部门应当自发现其提供服务或者收住老年人之日起二十个工作日内进行现场检查，并督促其及时备案。
民政部门应当每年对养老服务机构的服务安全和质量进行不少于一次的现场检查。
期限余量 · 「自发现其提供服务或者收住老年人之日起二十个工作日内」
-/
def left_ff8081818def544c018dfa12238e7105 := remaining .workday 20
theorem rule_ff8081818def544c018dfa12238e7105 (used : Nat) :
    (∃ r : Int, left_ff8081818def544c018dfa12238e7105 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081818def544c018dfa12238e7105 .workday 19, left_ff8081818def544c018dfa12238e7105 .workday 20, left_ff8081818def544c018dfa12238e7105 .workday 21, left_ff8081818def544c018dfa12238e7105 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文
第三十六条　任何单位和个人发现农村集体资产流失等违法行为的，可以向相关行政管理部门、农村经营管理机构投诉举报。
相关行政管理部门、农村经营管理机构对收到的投诉举报应当在十五日内作出处理，属于本单位职责的，予以核实、答复；不属于本单位职责的，应当在五日内书面通知、移交有权处理的单位，并告知投诉举报人。
期限余量 · 「十五日内」
-/
def left_ff8081817a332fe2017a388a63a308e1 := remaining .day 15
theorem rule_ff8081817a332fe2017a388a63a308e1 (used : Nat) :
    (∃ r : Int, left_ff8081817a332fe2017a388a63a308e1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817a332fe2017a388a63a308e1 .day 14, left_ff8081817a332fe2017a388a63a308e1 .day 15, left_ff8081817a332fe2017a388a63a308e1 .day 16, left_ff8081817a332fe2017a388a63a308e1 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文
第十条　市出版主管部门或者区负责出版管理的部门应当自受理从事出版物批发、零售业务的申请材料之日起二十日内，作出批准或者不予批准的决定。予以批准的，发给许可证；不予批准的，应当书面说明理由。
期限余量 · 「自受理从事出版物批发、零售业务的申请材料之日起二十日内」
-/
def left_ff8081819c46f9bb019c5183a2a94f3b := remaining .day 20
theorem rule_ff8081819c46f9bb019c5183a2a94f3b (used : Nat) :
    (∃ r : Int, left_ff8081819c46f9bb019c5183a2a94f3b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819c46f9bb019c5183a2a94f3b .day 19, left_ff8081819c46f9bb019c5183a2a94f3b .day 20, left_ff8081819c46f9bb019c5183a2a94f3b .day 21, left_ff8081819c46f9bb019c5183a2a94f3b .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文
第十六条　经营者变更工商登记项目或者歇业的，应当凭有关部门的证明，自变更或者歇业之日起十日内向市交通行政管理部门或者区交通行政管理部门办理有关手续。
期限余量 · 「自变更或者歇业之日起十日内」
-/
def left_ff8081818d736dae018d78741f571793 := remaining .day 10
theorem rule_ff8081818d736dae018d78741f571793 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018d78741f571793 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818d736dae018d78741f571793 .day 9, left_ff8081818d736dae018d78741f571793 .day 10, left_ff8081818d736dae018d78741f571793 .day 11, left_ff8081818d736dae018d78741f571793 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文
第八十二条　市人民代表大会及其常务委员会通过的地方性法规，应当在公布后的三十日内报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「三十日内」
-/
def left_ff808181927f0e7b01955f2223e93f6e := remaining .day 30
theorem rule_ff808181927f0e7b01955f2223e93f6e (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01955f2223e93f6e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b01955f2223e93f6e .day 29, left_ff808181927f0e7b01955f2223e93f6e .day 30, left_ff808181927f0e7b01955f2223e93f6e .day 31, left_ff808181927f0e7b01955f2223e93f6e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25
原文
第三十四条　违反本条例第十一条第二款规定，擅自将禁止或者限制的特定动物、动物产品调入或者调出本市的，由区动物防疫主管部门责令改正，可以处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181868d680801869264036f7d25 := inBand 1000000 10000000
theorem rule_ff808181868d680801869264036f7d25 (fen : Nat) :
    fine_ff808181868d680801869264036f7d25 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181868d680801869264036f7d25 999999, fine_ff808181868d680801869264036f7d25 1000000, fine_ff808181868d680801869264036f7d25 10000000, fine_ff808181868d680801869264036f7d25 10000001) =
    (false, true, true, false) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文
第三十二条　有下列情形之一的，用人单位可以解除劳动合同，但是应当提前三十日以书面形式通知劳动者本人：
（一）劳动者患病或者非因工负伤，医疗期满后，不能从事原工作也不能从事由用人单位另行安排的工作的；
（二）劳动者不能胜任工作，经过培训或者调整工作岗位仍不能胜任工作的；
（三）劳动合同订立时所依据的客观情况发生重大变化，致使原劳动合同无法履行，经当事人协商不能就变更劳动合同达成协议的。
用人单位解除合同未按规定提前三十日通知劳动者的，自通知之日起三十日内，用人单位应当对劳动者承担劳动合同约定的义务。
期限余量 · 「自通知之日起三十日内」
-/
def left_4028abcc61277793016127ec28ac2bdf := remaining .day 30
theorem rule_4028abcc61277793016127ec28ac2bdf (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ec28ac2bdf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127ec28ac2bdf .day 29, left_4028abcc61277793016127ec28ac2bdf .day 30, left_4028abcc61277793016127ec28ac2bdf .day 31, left_4028abcc61277793016127ec28ac2bdf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文
第二十六条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉，选举委员会对申诉意见，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向所在地的区人民法院起诉，区人民法院应当在选举日以前作出判决。区人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff8081817c63656c017c78b05bc75e9e := remaining .day 3
theorem rule_ff8081817c63656c017c78b05bc75e9e (used : Nat) :
    (∃ r : Int, left_ff8081817c63656c017c78b05bc75e9e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817c63656c017c78b05bc75e9e .day 2, left_ff8081817c63656c017c78b05bc75e9e .day 3, left_ff8081817c63656c017c78b05bc75e9e .day 4, left_ff8081817c63656c017c78b05bc75e9e .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文
第六十三条　定点医药机构违反本条例第三十二条第二款规定，存在药品、医用耗材等采购或者使用数量与医疗保障基金结算账目不符，且未发现法律法规规定的其他违法情形的，由医疗保障部门责令改正，并可以约谈有关负责人；拒不改正的，处一万元以上五万元以下的罚款。
定点医药机构违反本条例第三十二条第二款规定，将应当由医疗保障基金支付的费用要求参保人员负担的，由医疗保障部门责令改正，可以并处警告；情节严重的，处二万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181927f0e7b01954b2e425f0808 := inBand 1000000 5000000
theorem rule_ff808181927f0e7b01954b2e425f0808 (fen : Nat) :
    fine_ff808181927f0e7b01954b2e425f0808 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b01954b2e425f0808 999999, fine_ff808181927f0e7b01954b2e425f0808 1000000, fine_ff808181927f0e7b01954b2e425f0808 5000000, fine_ff808181927f0e7b01954b2e425f0808 5000001) =
    (false, true, true, false) := by decide

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文
第三十三条　经营者违反本规定第十一条第一款、第十二条规定，未履行备案手续或者报送信息不符合要求的，由行政处罚实施部门按照职责责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819c46f9bb019c5166bf244e67 := inBand 1000000 5000000
theorem rule_ff8081819c46f9bb019c5166bf244e67 (fen : Nat) :
    fine_ff8081819c46f9bb019c5166bf244e67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819c46f9bb019c5166bf244e67 999999, fine_ff8081819c46f9bb019c5166bf244e67 1000000, fine_ff8081819c46f9bb019c5166bf244e67 5000000, fine_ff8081819c46f9bb019c5166bf244e67 5000001) =
    (false, true, true, false) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文
第四十七条　违反本条例规定，对优秀历史建筑保护责任人、使用人未履行保护责任的，由区房屋管理部门责令改正；拒不改正的，对单位处一万元以上五万元以下的罚款，对个人处两千元以上一万元以下的罚款；情节严重的，对单位处五万元以上十万元以下的罚款，对个人处一万元以上五万元以下的罚款。其中，对违反房屋安全、消防安全要求的行为，按照物业管理、消防相关规定进行处理。
罚款区间 · 「两千元以上一万元以下的罚款」
-/
def fine_ff8081818d736dae018d7874e89717b0 := inBand 200000 1000000
theorem rule_ff8081818d736dae018d7874e89717b0 (fen : Nat) :
    fine_ff8081818d736dae018d7874e89717b0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818d736dae018d7874e89717b0 199999, fine_ff8081818d736dae018d7874e89717b0 200000, fine_ff8081818d736dae018d7874e89717b0 1000000, fine_ff8081818d736dae018d7874e89717b0 1000001) =
    (false, true, true, false) := by decide

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文
第三十一条　机关、人民团体、企业事业组织和其他社会组织不履行或者不正确履行法律、法规规定的反间谍安全防范义务，有下列情形之一的，国家安全机关可以依法责令其限期整改：
（一）不认真履行反间谍安全防范义务，不落实安全防范措施或者落实不到位，存在明显问题隐患的；
（二）不接受国家安全机关反间谍安全防范指导和检查的；
（三）发生间谍案件，叛逃案件，为境外窃取、刺探、收买、非法提供国家秘密、情报案件，涉及危害国家安全的商业秘密案件的；
（四）发现涉及间谍行为的可疑情况，迟报、漏报、瞒报，造成不良后果或者影响的；
（五）不配合或者阻碍国家安全机关依法执行任务的。
被责令整改单位应当于整改期限届满前向国家安全机关提交整改报告，国家安全机关应当自收到整改报告之日起十五个工作日内对整改情况进行检查。
对拒不整改或者整改后仍未达到要求的，国家安全机关可以依法约谈相关负责人，并将约谈情况通报该单位上级主管部门。经约谈仍拒不整改，或者消极应对整改造成严重后果或者影响的，依法追究法律责任。
期限余量 · 「自收到整改报告之日起十五个工作日内」
-/
def left_ff8081817f3b9178017f4f99f6d00a19 := remaining .workday 15
theorem rule_ff8081817f3b9178017f4f99f6d00a19 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f4f99f6d00a19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817f3b9178017f4f99f6d00a19 .workday 14, left_ff8081817f3b9178017f4f99f6d00a19 .workday 15, left_ff8081817f3b9178017f4f99f6d00a19 .workday 16, left_ff8081817f3b9178017f4f99f6d00a19 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文
第二十三条　发展规划草案应当在提请本级人民政府审议前，报上一级发展改革部门进行衔接审查；专项规划、区域规划草案应当与上一级和同级相关规划衔接协调，在审批前报同级发展改革部门进行与发展规划的衔接审查。报送衔接审查时，应当一并附送草案编制说明、专家论证报告等材料。
市、区发展改革部门应当以发展战略、目标指标、重大任务、重大项目和重大政策等为重点进行衔接审查，并在三十个工作日内出具衔接审查意见。规划编制部门应当按照衔接审查意见进行修改。
期限余量 · 「三十个工作日内」
-/
def left_ff80818199614e1101997a87f64e48ca := remaining .workday 30
theorem rule_ff80818199614e1101997a87f64e48ca (used : Nat) :
    (∃ r : Int, left_ff80818199614e1101997a87f64e48ca .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff80818199614e1101997a87f64e48ca .workday 29, left_ff80818199614e1101997a87f64e48ca .workday 30, left_ff80818199614e1101997a87f64e48ca .workday 31, left_ff80818199614e1101997a87f64e48ca .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文
第十三条　在古树、名木和古树后续资源保护区内，应当采取措施保持土壤的透水、透气性，不得从事挖坑取土、焚烧、倾倒有害废渣废液、新建扩建建筑物和构筑物等损害古树、名木和古树后续资源正常生长的活动。
因城市重大基础设施建设，确需在古树、名木和古树后续资源保护区内施工的，规划管理部门在核发建设工程规划许可证前，应当征求市绿化行政管理部门的意见；市绿化行政管理部门应当自收到征求意见之日起五个工作日内，提出相应的保护要求。建设单位应当根据市绿化行政管理部门的保护要求制订具体保护措施，并组织实施。
期限余量 · 「自收到征求意见之日起五个工作日内」
-/
def left_ff8080816eb1afb8016ebb50922f050c := remaining .workday 5
theorem rule_ff8080816eb1afb8016ebb50922f050c (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb50922f050c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816eb1afb8016ebb50922f050c .workday 4, left_ff8080816eb1afb8016ebb50922f050c .workday 5, left_ff8080816eb1afb8016ebb50922f050c .workday 6, left_ff8080816eb1afb8016ebb50922f050c .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文
第二十四条　市和区人民政府台湾事务主管部门或者其他有关部门接到台湾同胞、台湾同胞投资企业的投诉后，除法律、法规另有规定外，应当在六十日内将处理情况回复投诉人。
对应当由政府其他有关部门处理的投诉事项，市和区人民政府台湾事务主管部门应当在十五日内转交其他有关部门处理。其他有关部门应当依照前款规定的时限处理投诉，并在回复投诉人的同时，将处理情况书面通报同级台湾事务主管部门。
期限余量 · 「六十日内」
-/
def left_ff8080816eb1afb8016ebbefddc73026 := remaining .day 60
theorem rule_ff8080816eb1afb8016ebbefddc73026 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebbefddc73026 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8080816eb1afb8016ebbefddc73026 .day 59, left_ff8080816eb1afb8016ebbefddc73026 .day 60, left_ff8080816eb1afb8016ebbefddc73026 .day 61, left_ff8080816eb1afb8016ebbefddc73026 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文
第十三条　法人或者非法人组织、个人申请司法鉴定许可证、司法鉴定人执业证的，应当向其住所地的区司法行政部门提出申请并提交相关材料。
经核实，申请材料齐全、符合法定形式的，区司法行政部门应当受理，并自受理之日起十个工作日内将申请材料报送至市司法行政部门；申请材料不齐全、不符合法定形式的，区司法行政部门的受理人员应当给予指导。
市司法行政部门应当自收到申请材料之日起十个工作日内完成审核。对符合条件的，准予登记，并自作出准予登记决定之日起五个工作日内向申请人颁发司法鉴定许可证、司法鉴定人执业证；对不符合条件的，不予登记并书面说明理由。
市司法行政部门应当组织专家对机构申请人的仪器、设备、执业场所和检测实验室等进行评审，并对申请执业人员进行执业能力测试；必要时，市司法行政部门可以与其他相关行业主管部门进行联合评审、测试。评审、测试时间不计入登记审核时限。
期限余量 · 「自作出准予登记决定之日起五个工作日内」
-/
def left_ff8080816fbc57c1017051e1326660b9 := remaining .workday 5
theorem rule_ff8080816fbc57c1017051e1326660b9 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1017051e1326660b9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816fbc57c1017051e1326660b9 .workday 4, left_ff8080816fbc57c1017051e1326660b9 .workday 5, left_ff8080816fbc57c1017051e1326660b9 .workday 6, left_ff8080816fbc57c1017051e1326660b9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文
第十四条　市场监督管理部门根据法律、法规或者听证结果要求修改格式条款的，应当书面通知提供方。
提供方应当在接到书面通知之日起十五日内对格式条款进行修改。提供方拒不修改的，市场监督管理部门可以将该格式条款及其提供方的有关情况向社会公告。
期限余量 · 「十五日内」
-/
def left_ff808181927f0e7b01955fdf3bfb74d2 := remaining .day 15
theorem rule_ff808181927f0e7b01955fdf3bfb74d2 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01955fdf3bfb74d2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b01955fdf3bfb74d2 .day 14, left_ff808181927f0e7b01955fdf3bfb74d2 .day 15, left_ff808181927f0e7b01955fdf3bfb74d2 .day 16, left_ff808181927f0e7b01955fdf3bfb74d2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文
第三十一条　市场经营管理者违反本条例第十九条规定，发现场内经营者有违法行为，未及时向有关行政管理部门报告的，由有关行政管理部门按照各自的职责责令改正，并可处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff808081736ba7420173e70fc5af36d8 := inBand 200000 2000000
theorem rule_ff808081736ba7420173e70fc5af36d8 (fen : Nat) :
    fine_ff808081736ba7420173e70fc5af36d8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808081736ba7420173e70fc5af36d8 199999, fine_ff808081736ba7420173e70fc5af36d8 200000, fine_ff808081736ba7420173e70fc5af36d8 2000000, fine_ff808081736ba7420173e70fc5af36d8 2000001) =
    (false, true, true, false) := by decide

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
原文
第十一条　生产经营者（含销售者）违反强制性规定进行商品包装的，由市场监督管理部门责令改正；拒不改正的，处二千元以上二万元以下的罚款；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081818d736e08018d786bd28914b5 := inBand 2000000 10000000
theorem rule_ff8081818d736e08018d786bd28914b5 (fen : Nat) :
    fine_ff8081818d736e08018d786bd28914b5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818d736e08018d786bd28914b5 1999999, fine_ff8081818d736e08018d786bd28914b5 2000000, fine_ff8081818d736e08018d786bd28914b5 10000000, fine_ff8081818d736e08018d786bd28914b5 10000001) =
    (false, true, true, false) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文
第五十三条　违反本条例第三十六条第二款规定，土壤污染责任人或者土地使用权人未按照规定将风险管控或者修复方案报区生态环境部门备案的，由生态环境部门责令改正；拒不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818b288414018b5a833ccc28e7 := inBand 1000000 5000000
theorem rule_ff8081818b288414018b5a833ccc28e7 (fen : Nat) :
    fine_ff8081818b288414018b5a833ccc28e7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818b288414018b5a833ccc28e7 999999, fine_ff8081818b288414018b5a833ccc28e7 1000000, fine_ff8081818b288414018b5a833ccc28e7 5000000, fine_ff8081818b288414018b5a833ccc28e7 5000001) =
    (false, true, true, false) := by decide

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文
第二十四条　本市地名审批部门应当自受理地名申报之日起三十日内作出审批决定；由市人民政府审批的，应当在六十日内作出决定。逾期不作出决定的视为同意。
市和区、县公安部门应当自受理门弄号申请之日起三十日内作出审批决定。
本市的地名审批部门应当自审批之日起十五日内将审批的地名文件抄送市地名办备案。
期限余量 · 「自受理地名申报之日起三十日内」
-/
def left_4028abcc61277793016128534c6c12ea := remaining .day 30
theorem rule_4028abcc61277793016128534c6c12ea (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128534c6c12ea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128534c6c12ea .day 29, left_4028abcc61277793016128534c6c12ea .day 30, left_4028abcc61277793016128534c6c12ea .day 31, left_4028abcc61277793016128534c6c12ea .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文
第三十九条　市地方金融监管部门依据本条例对地方金融组织作出行政处罚的，可以同时对负有直接责任的董事、监事或者高级管理人员处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808081736bb19d01739da7ab0c1862 := inBand 5000000 50000000
theorem rule_ff808081736bb19d01739da7ab0c1862 (fen : Nat) :
    fine_ff808081736bb19d01739da7ab0c1862 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808081736bb19d01739da7ab0c1862 4999999, fine_ff808081736bb19d01739da7ab0c1862 5000000, fine_ff808081736bb19d01739da7ab0c1862 50000000, fine_ff808081736bb19d01739da7ab0c1862 50000001) =
    (false, true, true, false) := by decide

/- 《上海市地面沉降防治管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997a7fa29b429f
原文
第三十四条　违反本条例第二十五条第二款规定，施工单位未按照规定安装计量装置的，由住房城乡建设、交通行政管理部门或者其他有关部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818199614c1a01997a7fa29b429f := inBand 1000000 3000000
theorem rule_ff80818199614c1a01997a7fa29b429f (fen : Nat) :
    fine_ff80818199614c1a01997a7fa29b429f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818199614c1a01997a7fa29b429f 999999, fine_ff80818199614c1a01997a7fa29b429f 1000000, fine_ff80818199614c1a01997a7fa29b429f 3000000, fine_ff80818199614c1a01997a7fa29b429f 3000001) =
    (false, true, true, false) := by decide

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文
第六十条　违反本条例第四十四条第一款规定，未在建设工程竣工验收后六个月内向市或者区规划行政管理部门报送有关竣工资料的，由规划行政管理部门责令限期补报；逾期不补报的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8080816eb1afb8016eba34b9056295 := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016eba34b9056295 (fen : Nat) :
    fine_ff8080816eb1afb8016eba34b9056295 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016eba34b9056295 999999, fine_ff8080816eb1afb8016eba34b9056295 1000000, fine_ff8080816eb1afb8016eba34b9056295 5000000, fine_ff8080816eb1afb8016eba34b9056295 5000001) =
    (false, true, true, false) := by decide

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文
第三十条　城管执法部门以及街道办事处、乡镇人民政府查处违法行为需要向有关行政管理部门查询有关资料的，有关行政管理部门应当依照相关法律、法规规定予以配合。
城管执法部门以及街道办事处、乡镇人民政府查处违法行为时，需要有关行政管理部门认定违法行为和非法物品的，应当出具协助通知书。有关行政管理部门应当自收到协助通知书之日起十日内出具书面意见；如情况复杂需要延期的，应当以书面形式向城管执法部门以及街道办事处、乡镇人民政府说明理由并明确答复期限。
期限余量 · 「自收到协助通知书之日起十日内」
-/
def left_ff8081818d736ac1018d786c84951a9f := remaining .day 10
theorem rule_ff8081818d736ac1018d786c84951a9f (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018d786c84951a9f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818d736ac1018d786c84951a9f .day 9, left_ff8081818d736ac1018d786c84951a9f .day 10, left_ff8081818d736ac1018d786c84951a9f .day 11, left_ff8081818d736ac1018d786c84951a9f .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文
第三十条　车辆或者车辆载运货物后的总重量超过城市道路限载量或者通行条件但确需通行的，应当事先向市市管处或者区、县市政工程管理部门提出申请，经批准后方可通行。市市管处或者区、县市政工程管理部门应当自受理申请之日起十五日内作出同意或者不同意的决定。需要对城市道路采取加固措施后才能通行的，应当采取加固措施，费用由申请人承担。
期限余量 · 「自受理申请之日起十五日内」
-/
def left_4028abcc6127779301612859b3aa1915 := remaining .day 15
theorem rule_4028abcc6127779301612859b3aa1915 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612859b3aa1915 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612859b3aa1915 .day 14, left_4028abcc6127779301612859b3aa1915 .day 15, left_4028abcc6127779301612859b3aa1915 .day 16, left_4028abcc6127779301612859b3aa1915 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文
第四十七条　本市科技、出入境管理部门为外商投资企业外籍职工提供工作许可和出入境、停居留等便利，通过"外国人工作、居留单一窗口"办理工作许可和居留许可的，应当在七个工作日内一次办结。
本市科技部门对于外商投资企业引进的外籍高科技领域人才、技能型人才以及其他经认定的急需紧缺人才办理工作许可，可以适当放宽年龄、学历、工作经历等限制。
对接受外商投资企业邀请开展商务贸易的外籍人员，出入境管理、边检部门应当按照规定，给予口岸签证和过境免签便利。
期限余量 · 「七个工作日内」
-/
def left_ff808081777d07c5017786222d950e13 := remaining .workday 7
theorem rule_ff808081777d07c5017786222d950e13 (used : Nat) :
    (∃ r : Int, left_ff808081777d07c5017786222d950e13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808081777d07c5017786222d950e13 .workday 6, left_ff808081777d07c5017786222d950e13 .workday 7, left_ff808081777d07c5017786222d950e13 .workday 8, left_ff808081777d07c5017786222d950e13 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文
第八十三条　违反本条例第三十三条第一款规定，未按照规定公布单位环境信息的，由市或者区生态环境部门责令公开，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_2c90e5b9692e825301698f9331bb6738 := inBand 2000000 20000000
theorem rule_2c90e5b9692e825301698f9331bb6738 (fen : Nat) :
    fine_2c90e5b9692e825301698f9331bb6738 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_2c90e5b9692e825301698f9331bb6738 1999999, fine_2c90e5b9692e825301698f9331bb6738 2000000, fine_2c90e5b9692e825301698f9331bb6738 20000000, fine_2c90e5b9692e825301698f9331bb6738 20000001) =
    (false, true, true, false) := by decide

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文
第六十三条　托育机构违反本条例第二十一条第三款规定，未按要求进行备案或者在办理备案时隐瞒情况、提供虚假材料的，由所在地的区教育部门责令限期改正，可以处一千元以上一万元以下的罚款。
托育机构有本条例第六十二条规定的违法情形的，由教育部门或者有关主管部门责令限期改正，并予以警告；有违法所得的，退还所收费用后没收违法所得；情节严重的，责令停止托育服务。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181868d642201869789350503eb := inBand 100000 1000000
theorem rule_ff808181868d642201869789350503eb (fen : Nat) :
    fine_ff808181868d642201869789350503eb fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181868d642201869789350503eb 99999, fine_ff808181868d642201869789350503eb 100000, fine_ff808181868d642201869789350503eb 1000000, fine_ff808181868d642201869789350503eb 1000001) =
    (false, true, true, false) := by decide

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文
第八十八条　生产经营单位及其有关负责人或者其他人员违反本条例第五十六条第一项至第五项的规定，从事禁止行为的，由负有安全生产监督管理职责的部门责令改正，对生产经营单位处以一万元以上五万元以下的罚款，对其有关负责人和其他直接责任人员处以一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817f3b9178017f4d7f6cfd1801 := inBand 1000000 5000000
theorem rule_ff8081817f3b9178017f4d7f6cfd1801 (fen : Nat) :
    fine_ff8081817f3b9178017f4d7f6cfd1801 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817f3b9178017f4d7f6cfd1801 999999, fine_ff8081817f3b9178017f4d7f6cfd1801 1000000, fine_ff8081817f3b9178017f4d7f6cfd1801 5000000, fine_ff8081817f3b9178017f4d7f6cfd1801 5000001) =
    (false, true, true, false) := by decide

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文
第六条　区司法行政部门应当建立与监管场所的信息沟通和工作联系机制，了解服刑人员情况。
监管场所应当自接收服刑人员之日起三十日内，将有关情况告知相关户籍地或居住地的区司法行政部门。
期限余量 · 「自接收服刑人员之日起三十日内」
-/
def left_ff8081818d736dae018d7866b5111666 := remaining .day 30
theorem rule_ff8081818d736dae018d7866b5111666 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018d7866b5111666 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d736dae018d7866b5111666 .day 29, left_ff8081818d736dae018d7866b5111666 .day 30, left_ff8081818d736dae018d7866b5111666 .day 31, left_ff8081818d736dae018d7866b5111666 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文
第十一条　设立、变更、撤销和合并宗教院校，应当由市宗教团体向市宗教事务部门提出申请，市宗教事务部门应当自收到申请之日起三十日内提出意见，报国家宗教事务部门审批；经批准后，可以按照有关规定申请、变更或者终止法人登记。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_2c90e5bb688822730168db83708d0cda := remaining .day 30
theorem rule_2c90e5bb688822730168db83708d0cda (used : Nat) :
    (∃ r : Int, left_2c90e5bb688822730168db83708d0cda .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb688822730168db83708d0cda .day 29, left_2c90e5bb688822730168db83708d0cda .day 30, left_2c90e5bb688822730168db83708d0cda .day 31, left_2c90e5bb688822730168db83708d0cda .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文
第八条　设立农民专业合作社，应当依法向市场监管部门申请登记，领取农民专业合作社法人营业执照。未经依法登记并取得营业执照，不得以农民专业合作社的名义从事生产经营活动。
农民专业合作社名称、成员出资总额、法定代表人等法定登记事项发生变更的，应当自作出变更决议之日起三十日内，向原登记机关申请变更登记。
期限余量 · 「自作出变更决议之日起三十日内」
-/
def left_ff8080817282cc9301729bdd467c180f := remaining .day 30
theorem rule_ff8080817282cc9301729bdd467c180f (used : Nat) :
    (∃ r : Int, left_ff8080817282cc9301729bdd467c180f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080817282cc9301729bdd467c180f .day 29, left_ff8080817282cc9301729bdd467c180f .day 30, left_ff8080817282cc9301729bdd467c180f .day 31, left_ff8080817282cc9301729bdd467c180f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f49fff84047ec
原文
第五十条　违反本办法第二十条规定，二手车交易业务经营者未依照规定对客户进行身份查验和信息登记，或者对身份不明、拒绝身份查验的客户提供服务的，由商务部门责令改正；拒不改正的，由商务部门将有关信息通报市场监管部门，并由市场监管部门处十万元以上五十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081817f420ac8017f49fff84047ec := inBand 10000000 50000000
theorem rule_ff8081817f420ac8017f49fff84047ec (fen : Nat) :
    fine_ff8081817f420ac8017f49fff84047ec fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081817f420ac8017f49fff84047ec 9999999, fine_ff8081817f420ac8017f49fff84047ec 10000000, fine_ff8081817f420ac8017f49fff84047ec 50000000, fine_ff8081817f420ac8017f49fff84047ec 50000001) =
    (false, true, true, false) := by decide

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文
第四十条　违反本办法规定的行为，法律、行政法规已有处理规定的，从其规定。
违反本办法第七条规定，毁损或者擅自移动土地界桩的，由规划资源部门责令限期改正，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081818c24df58018ce8af0f104293 := inBand 20000 100000
theorem rule_ff8081818c24df58018ce8af0f104293 (fen : Nat) :
    fine_ff8081818c24df58018ce8af0f104293 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081818c24df58018ce8af0f104293 19999, fine_ff8081818c24df58018ce8af0f104293 20000, fine_ff8081818c24df58018ce8af0f104293 100000, fine_ff8081818c24df58018ce8af0f104293 100001) =
    (false, true, true, false) := by decide

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文
第二十六条　村务监督委员会应当履行下列职责：
（一）监督村级重大事项的决策程序和落实情况；
（二）监督村务公开制度的落实情况；
（三）监督村民自治章程、村规民约的执行情况；
（四）监督村民委员会成员履行职责及廉洁自律情况；
（五）监督、检查、审核村民委员会的相关资产、资金、资源的管理使用情况；
（六）参与制定村民委员会各项财务管理制度并监督制度的落实情况；
（七）村民会议或者村民代表会议赋予的其他监督职责。
村务监督委员会成员列席村民委员会会议、村民代表会议等有关会议，有权查阅与监督事项有关的资料，有权对村务事项和村民委员会成员履行职责情况进行询问。
村民委员会的决定与村民会议、村民代表会议的决定相违背或者有重大错误的，村务监督委员会应当提出改正意见。经指出后不改正的，村务监督委员会可以建议召开村民会议或者村民代表会议，村民委员会应当自收到建议之日起十五日内召集村民会议或者村民代表会议就有关事项进行审议。村民委员会逾期不召集村民会议或者村民代表会议的，由村务监督委员会召集村民会议或者村民代表会议审议有关事项，并报乡、镇人民政府备案。
期限余量 · 「自收到建议之日起十五日内」
-/
def left_ff808081736ba7420173e71b9e903742 := remaining .day 15
theorem rule_ff808081736ba7420173e71b9e903742 (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420173e71b9e903742 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081736ba7420173e71b9e903742 .day 14, left_ff808081736ba7420173e71b9e903742 .day 15, left_ff808081736ba7420173e71b9e903742 .day 16, left_ff808081736ba7420173e71b9e903742 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文
第二十条　经营快递业务应当依法取得快递业务经营许可。未经许可，任何单位和个人不得经营快递业务。
快递企业在本市行政区域内设立分支机构或者合并、分立的，应当自工商变更登记之日起三十日内向市邮政管理部门备案。
期限余量 · 「自工商变更登记之日起三十日内」
-/
def left_4028abcc61277793016127ed3c942cfd := remaining .day 30
theorem rule_4028abcc61277793016127ed3c942cfd (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ed3c942cfd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127ed3c942cfd .day 29, left_4028abcc61277793016127ed3c942cfd .day 30, left_4028abcc61277793016127ed3c942cfd .day 31, left_4028abcc61277793016127ed3c942cfd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文
第三十四条　违反本办法规定，破坏建筑物抗震构件、隔震装置、减震部件等抗震设施的，由市或者区建设管理部门责令限期改正，恢复原状，造成损失的，依法承担赔偿责任，对个人可以处五百元以上二千元以下的罚款；对单位可以处一万元以上十万元以下的罚款。其中，破坏建筑物承重结构的，由区房屋管理部门按照有关法律、法规的规定予以处理。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebb0fb68d7710 := inBand 1000000 10000000
theorem rule_ff8080816eb1afb8016ebb0fb68d7710 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb0fb68d7710 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb0fb68d7710 999999, fine_ff8080816eb1afb8016ebb0fb68d7710 1000000, fine_ff8080816eb1afb8016ebb0fb68d7710 10000000, fine_ff8080816eb1afb8016ebb0fb68d7710 10000001) =
    (false, true, true, false) := by decide

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文
第十二条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知书之日起三日内，向同级人民政府申请复议，人民政府应当自接到申请复议书之日起三日内作出决定。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_4028abcc61277793016127f47cb43496 := remaining .day 3
theorem rule_4028abcc61277793016127f47cb43496 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f47cb43496 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127f47cb43496 .day 2, left_4028abcc61277793016127f47cb43496 .day 3, left_4028abcc61277793016127f47cb43496 .day 4, left_4028abcc61277793016127f47cb43496 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文
第三十一条　被审计单位应当自收到审计报告、审计决定书之日起九十日内，将审计整改情况书面报告审计机关。
审计机关应当在规定的时间内检查或者了解被审计单位和其他有关单位的整改情况，主要包括下列内容：
（一）被审计单位对审计机关作出的处理、处罚决定的执行情况；
（二）被审计单位对审计机关要求自行纠正事项的执行情况；
（三）被审计单位和其他有关单位对审计机关建议的采纳情况；
（四）有关单位对审计机关移送事项的处理情况。
期限余量 · 「自收到审计报告、审计决定书之日起九十日内」
-/
def left_ff8080816eb1afb8016ebb86b19a16be := remaining .day 90
theorem rule_ff8080816eb1afb8016ebb86b19a16be (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb86b19a16be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8080816eb1afb8016ebb86b19a16be .day 89, left_ff8080816eb1afb8016ebb86b19a16be .day 90, left_ff8080816eb1afb8016ebb86b19a16be .day 91, left_ff8080816eb1afb8016ebb86b19a16be .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051f884766103
原文
第三十九条　家政服务机构有下列情形之一的，区商务部门应当及时开展核查，并将线索告知区市场监管部门。经查明属实的，由区市场监管部门责令限期改正；拒不改正的，处二千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款：
（一）违反本条例第十九条规定，未报送机构备案信息、未及时报送变更信息，或者报送虚假机构备案信息的；
（二）违反本条例第二十条第一款规定，未报送人员备案信息，或者报送虚假人员备案信息的；
（三）违反本条例第二十一条第一款规定，未报送家政服务信息，或者报送虚假家政服务信息的。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8080816fbc57c1017051f884766103 := inBand 2000000 5000000
theorem rule_ff8080816fbc57c1017051f884766103 (fen : Nat) :
    fine_ff8080816fbc57c1017051f884766103 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8080816fbc57c1017051f884766103 1999999, fine_ff8080816fbc57c1017051f884766103 2000000, fine_ff8080816fbc57c1017051f884766103 5000000, fine_ff8080816fbc57c1017051f884766103 5000001) =
    (false, true, true, false) := by decide

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文
第七十七条　违反本条例第四十条第四款规定，大众传播媒介为无法提供相关材料的机构或者含有歧视性内容等违法情形的招聘信息，提供信息发布服务的，由人力资源社会保障部门责令改正，并在相关范围内消除影响；拒不改正的，处一万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181889567210188b7ecc606067d := inBand 1000000 5000000
theorem rule_ff808181889567210188b7ecc606067d (fen : Nat) :
    fine_ff808181889567210188b7ecc606067d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181889567210188b7ecc606067d 999999, fine_ff808181889567210188b7ecc606067d 1000000, fine_ff808181889567210188b7ecc606067d 5000000, fine_ff808181889567210188b7ecc606067d 5000001) =
    (false, true, true, false) := by decide

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文
第三十一条　企业、事业单位、社会组织有关人员有非法扣留职工居民身份证等合法证件和对职工非法搜身、拘禁以及侮辱人格、体罚、殴打等侵害职工合法权益行为的，工会有权制止并应当提出处理建议。负责处理的部门应当在三十日内将处理意见告知工会。
期限余量 · 「三十日内」
-/
def left_ff808181842c261c0184a8bd2b8d7a6f := remaining .day 30
theorem rule_ff808181842c261c0184a8bd2b8d7a6f (used : Nat) :
    (∃ r : Int, left_ff808181842c261c0184a8bd2b8d7a6f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181842c261c0184a8bd2b8d7a6f .day 29, left_ff808181842c261c0184a8bd2b8d7a6f .day 30, left_ff808181842c261c0184a8bd2b8d7a6f .day 31, left_ff808181842c261c0184a8bd2b8d7a6f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文
第四十五条　运输水泥、砂石、垃圾等的车辆、船舶应当采取密闭、包扎、覆盖等措施，防止泄漏、遗撒。违反规定的，由城市管理综合执法部门责令改正，可以处警告，并可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808181868d6964018692527b550143 := inBand 200000 2000000
theorem rule_ff808181868d6964018692527b550143 (fen : Nat) :
    fine_ff808181868d6964018692527b550143 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181868d6964018692527b550143 199999, fine_ff808181868d6964018692527b550143 200000, fine_ff808181868d6964018692527b550143 2000000, fine_ff808181868d6964018692527b550143 2000001) =
    (false, true, true, false) := by decide

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文
第三十九条　经营高危险性体育项目的，应当按照国家有关规定取得体育行政管理部门的许可。
其他开展高危险性体育项目的，应当在提供服务后十个工作日内向所在地的区体育行政管理部门办理备案。
期限余量 · 「十个工作日内」
-/
def left_ff8081819c46fcc5019c518251134d01 := remaining .workday 10
theorem rule_ff8081819c46fcc5019c518251134d01 (used : Nat) :
    (∃ r : Int, left_ff8081819c46fcc5019c518251134d01 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819c46fcc5019c518251134d01 .workday 9, left_ff8081819c46fcc5019c518251134d01 .workday 10, left_ff8081819c46fcc5019c518251134d01 .workday 11, left_ff8081819c46fcc5019c518251134d01 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文
第四条　市人大财经委员会应当会同市人民代表大会其他有关的专门委员会，按照真实、合法、效益和具有预测性的原则，对上年度预算执行情况和本年度预算草案的主要内容进行初步审查。
初步审查时，市人民政府财政部门主要负责人及其他有关部门负责人应当到会说明情况。需要修改的，市人民政府财政部门应当在初步审查后的十日内将修改情况向市人大财经委员会通报。
期限余量 · 「十日内」
-/
def left_4028abcc61277793016127f4ee163511 := remaining .day 10
theorem rule_4028abcc61277793016127f4ee163511 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f4ee163511 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127f4ee163511 .day 9, left_4028abcc61277793016127f4ee163511 .day 10, left_4028abcc61277793016127f4ee163511 .day 11, left_4028abcc61277793016127f4ee163511 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文
第五十二条　违反本条例第九条规定，其他省市企业未按照要求报送信息的，由市建设行政管理部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808181868d696401869274dcfb081a := inBand 500000 3000000
theorem rule_ff808181868d696401869274dcfb081a (fen : Nat) :
    fine_ff808181868d696401869274dcfb081a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181868d696401869274dcfb081a 499999, fine_ff808181868d696401869274dcfb081a 500000, fine_ff808181868d696401869274dcfb081a 3000000, fine_ff808181868d696401869274dcfb081a 3000001) =
    (false, true, true, false) := by decide

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文
第十八条　违反本条例第十六条规定，建设工程总承包单位或者施工单位使用禁止使用的用于建设工程的材料的，由建设行政管理部门责令改正，处十万元以上二十万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def fine_ff808181927f127601955ff6e39c43b0 := inBand 10000000 20000000
theorem rule_ff808181927f127601955ff6e39c43b0 (fen : Nat) :
    fine_ff808181927f127601955ff6e39c43b0 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff808181927f127601955ff6e39c43b0 9999999, fine_ff808181927f127601955ff6e39c43b0 10000000, fine_ff808181927f127601955ff6e39c43b0 20000000, fine_ff808181927f127601955ff6e39c43b0 20000001) =
    (false, true, true, false) := by decide

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文
第六十七条　违反本条例第五十二条规定，监测单位未编制施工监测方案或者出具虚假监测数据的，由建设行政管理部门或者其他有关部门责令限期改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818d736ac1018d786c32501a93 := inBand 1000000 10000000
theorem rule_ff8081818d736ac1018d786c32501a93 (fen : Nat) :
    fine_ff8081818d736ac1018d786c32501a93 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818d736ac1018d786c32501a93 999999, fine_ff8081818d736ac1018d786c32501a93 1000000, fine_ff8081818d736ac1018d786c32501a93 10000000, fine_ff8081818d736ac1018d786c32501a93 10000001) =
    (false, true, true, false) := by decide

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文
第四十条　伪造兵役证的，由区、县人民政府征兵办公室处以五千元以上五万元以下罚款，伪造的兵役证予以没收。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_4028abcc612777930161285b6f3d1ac4 := inBand 500000 5000000
theorem rule_4028abcc612777930161285b6f3d1ac4 (fen : Nat) :
    fine_4028abcc612777930161285b6f3d1ac4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc612777930161285b6f3d1ac4 499999, fine_4028abcc612777930161285b6f3d1ac4 500000, fine_4028abcc612777930161285b6f3d1ac4 5000000, fine_4028abcc612777930161285b6f3d1ac4 5000001) =
    (false, true, true, false) := by decide

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文
第六十三条　违反本条例第三十五条第三款规定，院内急救机构拒绝、推诿患者交接，或者无故占用救护车的设施、设备，由卫生健康行政部门给予警告；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808081736bb19d0173e6bbc7bc367a := inBand 1000000 3000000
theorem rule_ff808081736bb19d0173e6bbc7bc367a (fen : Nat) :
    fine_ff808081736bb19d0173e6bbc7bc367a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081736bb19d0173e6bbc7bc367a 999999, fine_ff808081736bb19d0173e6bbc7bc367a 1000000, fine_ff808081736bb19d0173e6bbc7bc367a 3000000, fine_ff808081736bb19d0173e6bbc7bc367a 3000001) =
    (false, true, true, false) := by decide

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文
第三十三条　受托人应当在慈善信托文件签订之日起七日内，将相关文件向民政部门备案，并按照规定提交有关书面材料。
期限余量 · 「七日内」
-/
def left_ff8081817e00906b017e29b7de6d6605 := remaining .day 7
theorem rule_ff8081817e00906b017e29b7de6d6605 (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e29b7de6d6605 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081817e00906b017e29b7de6d6605 .day 6, left_ff8081817e00906b017e29b7de6d6605 .day 7, left_ff8081817e00906b017e29b7de6d6605 .day 8, left_ff8081817e00906b017e29b7de6d6605 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文
第二十三条　伪造、骗取技术合同认定登记证明的，由市科学技术行政部门处以五百元以上二千元以下的罚款。非法享受的税收等优惠，由有关部门追回。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081817a332fe2017a38157edb075b := inBand 50000 200000
theorem rule_ff8081817a332fe2017a38157edb075b (fen : Nat) :
    fine_ff8081817a332fe2017a38157edb075b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081817a332fe2017a38157edb075b 49999, fine_ff8081817a332fe2017a38157edb075b 50000, fine_ff8081817a332fe2017a38157edb075b 200000, fine_ff8081817a332fe2017a38157edb075b 200001) =
    (false, true, true, false) := by decide

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文
第二十二条　排水与污水处理设施建设工程竣工后，建设单位应当依法组织竣工验收。未经验收或者验收不合格的，不得交付使用。验收合格的，建设单位应当自竣工验收合格之日起十五日内，将竣工验收报告及相关图纸、资料报市或者区水务部门备案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8080816fbc57c1017051fc91cd6140 := remaining .day 15
theorem rule_ff8080816fbc57c1017051fc91cd6140 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1017051fc91cd6140 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816fbc57c1017051fc91cd6140 .day 14, left_ff8080816fbc57c1017051fc91cd6140 .day 15, left_ff8080816fbc57c1017051fc91cd6140 .day 16, left_ff8080816fbc57c1017051fc91cd6140 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文
第二十一条　督导小组应当对被督导单位的自评报告、现场考察情况和社会公众的意见进行评议，形成初步督导意见，并在督导结束时向被督导单位反馈。
被督导单位对初步督导意见有异议的，可以自教育督导结束之日起十个工作日内向督导小组提交书面申辩意见。
教育督导机构应当根据督导小组的初步督导意见，综合分析被督导单位的申辩意见，经督导小组集体评议并征得三分之二以上成员的同意，自督导结束之日起三十日内作出督导意见书。
督导意见书应当说明事实、理由和法律法规依据，就督导事项对被督导单位作出客观公正的评价；对存在的问题，应当提出限期整改要求和建议。
期限余量 · 「自教育督导结束之日起十个工作日内」
-/
def left_ff808081736ba7420173e723cb4f377c := remaining .workday 10
theorem rule_ff808081736ba7420173e723cb4f377c (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420173e723cb4f377c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736ba7420173e723cb4f377c .workday 9, left_ff808081736ba7420173e723cb4f377c .workday 10, left_ff808081736ba7420173e723cb4f377c .workday 11, left_ff808081736ba7420173e723cb4f377c .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文
第三十九条　公共管理和服务机构提出共享需求的，应当明确应用场景，并承诺其真实性、合规性、安全性。对未列入负面清单的公共数据，可以直接共享，但不得超出依法履行职责的必要范围；对未列入公共数据目录的公共数据，市级责任部门应当在收到共享需求之日起十五个工作日内进行确认后编入公共数据目录并提供共享。
公共管理和服务机构超出依法履行职责的必要范围，通过大数据资源平台获取其他机构共享数据的，市大数据中心应当在发现后立即停止其获取超出必要范围的数据。
期限余量 · 「十五个工作日内」
-/
def left_ff8081817f420ac8017f4f79964d067d := remaining .workday 15
theorem rule_ff8081817f420ac8017f4f79964d067d (used : Nat) :
    (∃ r : Int, left_ff8081817f420ac8017f4f79964d067d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817f420ac8017f4f79964d067d .workday 14, left_ff8081817f420ac8017f4f79964d067d .workday 15, left_ff8081817f420ac8017f4f79964d067d .workday 16, left_ff8081817f420ac8017f4f79964d067d .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文
第十六条　开办营业性文化娱乐场所或者从事文化娱乐经营活动的，应当按照国家有关规定向所在地的工商行政管理部门申请营业执照，并按照下列规定办理审批手续：
（一）开办涉外营业性文化娱乐场所的，应当向市文化行政管理部门提出申请。市文化行政管理部门应当在接到申请书之日起二十日内作出审批决定。对符合条件的，发给《文化经营许可证》。
（二）开办非涉外营业性文化娱乐场所的，应当向所在地的区、县文化行政管理部门提出申请。区、县文化行政管理部门应当在接到申请书之日起二十日内作出审批决定。对符合条件的，发给《文化经营许可证》。
（三）组建营业性演出队或者营业性时装表演队的，应当向市文化行政管理部门提出申请，市文化行政管理部门应当在接到申请书之日起十五日内作出审批决定。对符合条件的，发给《演出许可证》。
（四）设立文化娱乐经纪机构（中外合资、合作经营的文化娱乐经纪机构除外）的，应当向市文化行政管理部门提出申请。市文化行政管理部门应当在接到申请书之日起二十日内作出审批决定。对符合条件的，发给《文化经营许可证》。
（五）个人从事文化娱乐经纪活动的，应当自领取营业执照之日起二十日内向所在地的区、县文化行政管理部门备案。
申请开办营业性文化娱乐场所的，还应当同时向卫生行政管理部门申请卫生许可证。
期限余量 · 「自领取营业执照之日起二十日内」
-/
def left_4028abcc6127779301612852ccf31278 := remaining .day 20
theorem rule_4028abcc6127779301612852ccf31278 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612852ccf31278 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc6127779301612852ccf31278 .day 19, left_4028abcc6127779301612852ccf31278 .day 20, left_4028abcc6127779301612852ccf31278 .day 21, left_4028abcc6127779301612852ccf31278 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市新建住宅交付使用许可规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786d36d81ab1
原文
第六条　区房屋行政管理部门应当在收到申请人提出的新建住宅交付使用许可申请之日起十五日内审查完毕，对符合本规定第五条规定的交付使用条件的，准予颁发新建住宅交付使用许可证；对不符合条件的，不予颁发新建住宅交付使用许可证，并说明理由，书面通知申请人。
期限余量 · 「十五日内」
-/
def left_ff8081818d736ac1018d786d36d81ab1 := remaining .day 15
theorem rule_ff8081818d736ac1018d786d36d81ab1 (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018d786d36d81ab1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d736ac1018d786d36d81ab1 .day 14, left_ff8081818d736ac1018d786d36d81ab1 .day 15, left_ff8081818d736ac1018d786d36d81ab1 .day 16, left_ff8081818d736ac1018d786d36d81ab1 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文
第六十八条　旅行社违反本条例第四十九条第二项规定，未按照规定向旅游行政管理部门办理备案的，由旅游行政管理部门责令改正，并处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_ff808081736bb19d0173e70dc14a3733 := inBand 200000 500000
theorem rule_ff808081736bb19d0173e70dc14a3733 (fen : Nat) :
    fine_ff808081736bb19d0173e70dc14a3733 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808081736bb19d0173e70dc14a3733 199999, fine_ff808081736bb19d0173e70dc14a3733 200000, fine_ff808081736bb19d0173e70dc14a3733 500000, fine_ff808081736bb19d0173e70dc14a3733 500001) =
    (false, true, true, false) := by decide

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文
第七十四条　擅自改变无障碍设施用途或者依法应当采取必要的替代性措施却未予执行的，由交通、城管执法等相关部门责令限期改正；逾期不改正或者情节严重的，处一万元以上三万元以下罚款；造成人身损害、财产损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818187c29620018831f1c05d2633 := inBand 1000000 3000000
theorem rule_ff80818187c29620018831f1c05d2633 (fen : Nat) :
    fine_ff80818187c29620018831f1c05d2633 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818187c29620018831f1c05d2633 999999, fine_ff80818187c29620018831f1c05d2633 1000000, fine_ff80818187c29620018831f1c05d2633 3000000, fine_ff80818187c29620018831f1c05d2633 3000001) =
    (false, true, true, false) := by decide

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文
第二十五条　各级机关购买后勤服务，应当签订后勤服务合同，并在合同签订之日起六十日内报同级机关事务管理部门备案。机关事务管理部门应当会同财政部门就合同相关数据进行分析、评估，作为动态调整后勤服务项目和标准、规范购买后勤服务行为、统筹后勤服务资源、推进后勤服务资源共建共享的依据。
期限余量 · 「六十日内」
-/
def left_ff808181868d64220186978bf7310490 := remaining .day 60
theorem rule_ff808181868d64220186978bf7310490 (used : Nat) :
    (∃ r : Int, left_ff808181868d64220186978bf7310490 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181868d64220186978bf7310490 .day 59, left_ff808181868d64220186978bf7310490 .day 60, left_ff808181868d64220186978bf7310490 .day 61, left_ff808181868d64220186978bf7310490 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文
第十条　登记参加选举的村民名单，应当在选举日的二十日前由村民选举委员会公布。
对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff8081817be907d8017bee36c4b2076a := remaining .day 5
theorem rule_ff8081817be907d8017bee36c4b2076a (used : Nat) :
    (∃ r : Int, left_ff8081817be907d8017bee36c4b2076a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817be907d8017bee36c4b2076a .day 4, left_ff8081817be907d8017bee36c4b2076a .day 5, left_ff8081817be907d8017bee36c4b2076a .day 6, left_ff8081817be907d8017bee36c4b2076a .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市查处车辆非法客运若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edbe172d7e
原文
第六条　交通行政管理部门扣押从事非法客运活动的车辆后，应当依法作出行政处理决定。
无法查明违法行为人或者违法行为人逾期未接受处理的，交通行政管理部门应当及时发布公告。自公告发布之日起六十日内违法行为人仍无法查明或者仍未接受处理的，交通行政管理部门可以对扣押车辆依法作出拍卖等处理；所得款项按照规定，应当上缴国库或者划入财政专户。
期限余量 · 「自公告发布之日起六十日内」
-/
def left_4028abcc61277793016127edbe172d7e := remaining .day 60
theorem rule_4028abcc61277793016127edbe172d7e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127edbe172d7e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127edbe172d7e .day 59, left_4028abcc61277793016127edbe172d7e .day 60, left_4028abcc61277793016127edbe172d7e .day 61, left_4028abcc61277793016127edbe172d7e .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文
第三十一条　单位和个人持有身份证、护照、介绍信等合法证明，可以利用已经开放的档案。
档案馆不按规定开放利用档案的，单位和个人可以向档案主管部门投诉；档案主管部门应当及时调查处理，并在接到投诉之日起六十日内将处理结果告知投诉人。
机关、团体、企业事业单位和其他组织以及公民利用档案馆未开放的档案，应当经保存该档案的档案馆同意，档案馆可以征求档案形成单位或者移交单位的意见；利用机关、团体、企业事业单位和其他组织保管的档案，应当征得档案保管单位的同意。
期限余量 · 「六十日内」
-/
def left_ff8081817f3b9178017f4a200f0c235d := remaining .day 60
theorem rule_ff8081817f3b9178017f4a200f0c235d (used : Nat) :
    (∃ r : Int, left_ff8081817f3b9178017f4a200f0c235d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817f3b9178017f4a200f0c235d .day 59, left_ff8081817f3b9178017f4a200f0c235d .day 60, left_ff8081817f3b9178017f4a200f0c235d .day 61, left_ff8081817f3b9178017f4a200f0c235d .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文
第四十五条　违反本条例第二十条第一款规定，属于事业单位法人且面向社会接受委托的检验检测机构无正当理由拒绝提供检验检测服务的，由检验检测监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818194a5cf2901955fdc5f097a50 := inBand 1000000 5000000
theorem rule_ff80818194a5cf2901955fdc5f097a50 (fen : Nat) :
    fine_ff80818194a5cf2901955fdc5f097a50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818194a5cf2901955fdc5f097a50 999999, fine_ff80818194a5cf2901955fdc5f097a50 1000000, fine_ff80818194a5cf2901955fdc5f097a50 5000000, fine_ff80818194a5cf2901955fdc5f097a50 5000001) =
    (false, true, true, false) := by decide

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文
第二十四条　运至殡仪馆的遗体应当在十五日内火化，因特殊情况，经丧事承办人提出并说明理由，可以延期火化。丧事承办人自遗体运至殡仪馆之日起十五日内不办理火化手续，又不说明正当理由，殡仪馆应当书面通知丧事承办人限期办理并支付相关费用。丧事承办人逾期仍不办理的，殡仪馆可以依法提起民事诉讼，要求支付相关费用。
无法联系到丧事承办人的，殡仪馆应当通知公安机关协助查找。确实查找不到的，殡仪馆应当向社会公告。公告期满仍无人办理的，殡仪馆应当将相关情况报告主管的民政部门，由民政部门出具是否需要继续保留遗体意见。对于不需要继续保留遗体的，殡仪馆凭死亡证明、民政部门出具的不予继续保留遗体意见，按照相关服务规范火化遗体，并将相关资料存档。
对患传染病死亡的遗体，殡仪馆应当采取防止传染的措施。殡仪馆对高度腐败的遗体应当立即火化。
期限余量 · 「自遗体运至殡仪馆之日起十五日内」
-/
def left_ff80818192289187019275570a8e06a7 := remaining .day 15
theorem rule_ff80818192289187019275570a8e06a7 (used : Nat) :
    (∃ r : Int, left_ff80818192289187019275570a8e06a7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818192289187019275570a8e06a7 .day 14, left_ff80818192289187019275570a8e06a7 .day 15, left_ff80818192289187019275570a8e06a7 .day 16, left_ff80818192289187019275570a8e06a7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文
第四十八条　对取得《母婴保健技术服务执业许可证》的医疗保健机构聘用未取得《母婴保健技术考核合格证书》人员的或者未取得《母婴保健技术服务执业许可证》的医疗保健机构，从事本条例规定的技术服务或者出具本条例规定的有关医学证明的，卫生行政部门应当予以制止，并给予警告或者处以二千元以上五千元以下的罚款；情节严重的，处以一万元以上三万元以下的罚款。
对未取得《母婴保健技术考核合格证书》的人员从事本条例规定的技术服务或者出具本条例规定的有关医学证明的，卫生行政部门应当予以制止，并给予警告或者处以一千元以上五千元以下的罚款；情节严重的，处以五千元以上一万元以下的罚款。
对聘用未取得托儿所、幼儿园工作人员健康证明书的人员从事托儿所、幼儿园工作的，卫生行政部门应当予以制止，并给予该单位警告或者处以五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161285c95af1bd5 := inBand 1000000 3000000
theorem rule_4028abcc612777930161285c95af1bd5 (fen : Nat) :
    fine_4028abcc612777930161285c95af1bd5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161285c95af1bd5 999999, fine_4028abcc612777930161285c95af1bd5 1000000, fine_4028abcc612777930161285c95af1bd5 3000000, fine_4028abcc612777930161285c95af1bd5 3000001) =
    (false, true, true, false) := by decide

/- 《上海市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72f6337a7
原文
第三十一条　民兵预备役人员拒绝、逃避参加军事训练和执行战备执勤任务的，由区、县人民政府责令限期改正；逾期不改的，区、县人民政府除依照国家有关规定强制其履行义务外，可以给予通报批评，并可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_4028abcc61277793016127f72f6337a7 := inBand 20000 200000
theorem rule_4028abcc61277793016127f72f6337a7 (fen : Nat) :
    fine_4028abcc61277793016127f72f6337a7 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_4028abcc61277793016127f72f6337a7 19999, fine_4028abcc61277793016127f72f6337a7 20000, fine_4028abcc61277793016127f72f6337a7 200000, fine_4028abcc61277793016127f72f6337a7 200001) =
    (false, true, true, false) := by decide

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文
第四十七条　机场管理机构和其他有关驻场单位应当建立投诉受理制度，公布接受投诉的时间、地点和方式，对旅客、货主的投诉及时予以答复，难以及时答复的，应当自受理之日起十个工作日内作出书面答复。
机场管理机构应当对其他有关驻场单位处理投诉的情况及时提出改进建议。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_4028abcc612777930161285b90411ae4 := remaining .workday 10
theorem rule_4028abcc612777930161285b90411ae4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285b90411ae4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161285b90411ae4 .workday 9, left_4028abcc612777930161285b90411ae4 .workday 10, left_4028abcc612777930161285b90411ae4 .workday 11, left_4028abcc612777930161285b90411ae4 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文
第四十一条　平时利用民防工程不得影响其防空效能。
平时利用民防工程的，应当自工程投入使用之日起十日内向市或者区民防办办理备案手续。
期限余量 · 「自工程投入使用之日起十日内」
-/
def left_ff8080816eb1afb8016ebb0a2b9d7551 := remaining .day 10
theorem rule_ff8080816eb1afb8016ebb0a2b9d7551 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb0a2b9d7551 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816eb1afb8016ebb0a2b9d7551 .day 9, left_ff8080816eb1afb8016ebb0a2b9d7551 .day 10, left_ff8080816eb1afb8016ebb0a2b9d7551 .day 11, left_ff8080816eb1afb8016ebb0a2b9d7551 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文
第三十八条　违反本条例第二十八条第一款规定，应当安装雷电防护装置的建筑物、构筑物、设施、场所未安装雷电防护装置的，由气象主管机构等按照国家规定处理。
违反本条例第二十八条第二款规定，未按照国家规定定期检测雷电防护装置的，由气象主管机构责令限期改正；逾期不改正的，给予警告，可以处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181927f0931019318f20e052871 := inBand 1000000 3000000
theorem rule_ff808181927f0931019318f20e052871 (fen : Nat) :
    fine_ff808181927f0931019318f20e052871 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f0931019318f20e052871 999999, fine_ff808181927f0931019318f20e052871 1000000, fine_ff808181927f0931019318f20e052871 3000000, fine_ff808181927f0931019318f20e052871 3000001) =
    (false, true, true, false) := by decide

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文
第十二条　取水单位、用水单位应当加强取水、用水设施管理，确保水量平衡。取水量、用水量达到一定规模的单位应当每五年进行一次水平衡测试；测试过程中发现问题的，应当及时整改。水平衡测试和整改情况应当自测试整改完成之日起十五日内向水务行政管理部门备案。
水务行政管理部门应当根据取水单位、用水单位实际情况和节水管理需要，每年组织专业测试机构对部分取水单位、用水单位进行水平衡测试。
水平衡测试结果可以作为取水评估和核定用水计划的依据。
期限余量 · 「自测试整改完成之日起十五日内」
-/
def left_ff8081818d736e08018d7873bc9c1580 := remaining .day 15
theorem rule_ff8081818d736e08018d7873bc9c1580 (used : Nat) :
    (∃ r : Int, left_ff8081818d736e08018d7873bc9c1580 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d736e08018d7873bc9c1580 .day 14, left_ff8081818d736e08018d7873bc9c1580 .day 15, left_ff8081818d736e08018d7873bc9c1580 .day 16, left_ff8081818d736e08018d7873bc9c1580 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文
第十七条　本市水路运输经营者应当接受市水路运输行政管理部门或者市航务处对其经营资格的年度审验，经审验合格，方可继续经营。
市水路运输行政管理部门或者市航务处应当在收到水路运输经营者填报的年度审验表后三十日内作出书面审验决定。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127f780f83807 := remaining .day 30
theorem rule_4028abcc61277793016127f780f83807 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f780f83807 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f780f83807 .day 29, left_4028abcc61277793016127f780f83807 .day 30, left_4028abcc61277793016127f780f83807 .day 31, left_4028abcc61277793016127f780f83807 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文
第四十一条　违反本条例规定，擅自填堵河道的，由市水务执法总队或者区河道行政主管部门责令其限期改正或者采取其他补救措施，并可处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181868d696401869273ef1907f1 := inBand 1000000 5000000
theorem rule_ff808181868d696401869273ef1907f1 (fen : Nat) :
    fine_ff808181868d696401869273ef1907f1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181868d696401869273ef1907f1 999999, fine_ff808181868d696401869273ef1907f1 1000000, fine_ff808181868d696401869273ef1907f1 5000000, fine_ff808181868d696401869273ef1907f1 5000001) =
    (false, true, true, false) := by decide

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文
第三十八条　对违反本条例的行为，由市测绘管理部门按照下列规定进行处理：
（一）违反本条例第十一条规定的，责令停止违法行为，没收违法所得和测绘成果，并处测绘约定报酬一倍以上两倍以下的罚款；
（二）违反本条例第十六条规定的，责令停止测绘一至两年或者予以吊销《测绘资格证书》的处罚；
（三）违反本条例第十七条规定的，责令停止测绘，没收违法所得，可并处违法所得百分之五十至百分之一百的罚款。
（四）违反本条例第十八条第一款、第二十一条、第三十四条第一款规定的，责令停止测绘；
（五）违反本条例第二十三条第一款、第二十四条、第二十五条、第三十二条第一款规定的，责令限期改正；逾期未改正的，停止提供国家和本市的基础测绘成果；
（六）违反本条例第二十六条第二款规定的，责令测绘单位补测或者重测；情节严重的，责令停业整顿，降低资质等级直至吊销《测绘资格证书》；给用户造成损失的，依法承担赔偿责任；
（七）违反本条例第二十九条第一款规定的，责令限期改正；逾期未改正的，取消地图编制资格。违反本条例第二十九条第二款、第三款规定的，责令限期改正；逾期未改正的，并处以三百元以上一万元以下的罚款。
处以罚款应当出具市财政部门印制的统一收据，罚没款按照规定上缴国库。
罚款区间 · 「三百元以上一万元以下的罚款」
-/
def fine_4028abcc6127779301612852d29c127c := inBand 30000 1000000
theorem rule_4028abcc6127779301612852d29c127c (fen : Nat) :
    fine_4028abcc6127779301612852d29c127c fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612852d29c127c 29999, fine_4028abcc6127779301612852d29c127c 30000, fine_4028abcc6127779301612852d29c127c 1000000, fine_4028abcc6127779301612852d29c127c 1000001) =
    (false, true, true, false) := by decide

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文
第三十条　经营者对其售出的商品应当承担修理的义务，承担修理义务的期限不得少于六个月，但低值易耗商品除外。商品房、汽车等商品，国家和本市另有规定的，从其规定。
商品或者服务不符合质量要求的，消费者可以依照国家规定、当事人约定退货，或者要求经营者履行更换、重作、修理、减少价款等义务。没有国家规定和当事人约定的，消费者可以自收到商品之日起七日内退货；七日后符合法定解除合同条件的，消费者可以及时退货，不符合法定解除合同条件的，可以要求经营者履行更换、重作、修理、减少价款等义务。
经营者应当在承诺或者国家规定的期限内，及时履行前款规定的义务。依照前款规定进行退货、更换、重作、修理的，经营者应当承担运输等必要费用。
期限余量 · 「自收到商品之日起七日内」
-/
def left_ff808181844230ec0184e0d927f33617 := remaining .day 7
theorem rule_ff808181844230ec0184e0d927f33617 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec0184e0d927f33617 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181844230ec0184e0d927f33617 .day 6, left_ff808181844230ec0184e0d927f33617 .day 7, left_ff808181844230ec0184e0d927f33617 .day 8, left_ff808181844230ec0184e0d927f33617 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文
第七十四条　当事人逾期不履行停产停业、停止使用、停止施工决定的，由作出处罚决定的住房城乡建设管理部门或者消防救援机构强制执行。责令停产停业，对经济和社会生活影响较大、执行确有困难的，由住房城乡建设管理部门或者消防救援机构提出意见，并由住房城乡建设管理部门或者应急管理部门报请本级人民政府依法决定。
被责令停止施工、停止使用、停产停业的，应当在整改后向作出决定的部门或者机构报告，申请施工、使用、生产、经营，经检查合格，方可恢复。
作出决定的部门或者机构应当自收到书面申请之日起三个工作日内进行检查，自检查之日起三个工作日内作出决定，送达当事人。
期限余量 · 「自收到书面申请之日起三个工作日内」
-/
def left_ff8081818d736dae018d786659b61654 := remaining .workday 3
theorem rule_ff8081818d736dae018d786659b61654 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018d786659b61654 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818d736dae018d786659b61654 .workday 2, left_ff8081818d736dae018d786659b61654 .workday 3, left_ff8081818d736dae018d786659b61654 .workday 4, left_ff8081818d736dae018d786659b61654 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文
第十三条　市或者区、县民族事务行政主管部门应当自收到申领清真标志牌的材料之日起十个工作日内审核完毕，并作出书面答复；对符合条件的，核发清真标志牌。
生产、经营清真食品的企业和个体工商户应当在生产、经营场所的醒目位置悬挂清真标志牌。
期限余量 · 「自收到申领清真标志牌的材料之日起十个工作日内」
-/
def left_4028abcc612777930161285bb6e51b05 := remaining .workday 10
theorem rule_4028abcc612777930161285bb6e51b05 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285bb6e51b05 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161285bb6e51b05 .workday 9, left_4028abcc612777930161285bb6e51b05 .workday 10, left_4028abcc612777930161285bb6e51b05 .workday 11, left_4028abcc612777930161285bb6e51b05 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文
第二十七条　违反本条例第十八条第二款、第三款规定，携带烟花爆竹搭乘公共交通工具，或者托运、邮寄、快递烟花爆竹以及在托运、邮寄、快递的行李、包裹、邮件中夹带烟花爆竹的，由公安部门没收非法携带、托运、邮寄、快递、夹带的烟花爆竹，可以并处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_4028abcc612777930161285b73ac1ac8 := inBand 20000 100000
theorem rule_4028abcc612777930161285b73ac1ac8 (fen : Nat) :
    fine_4028abcc612777930161285b73ac1ac8 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc612777930161285b73ac1ac8 19999, fine_4028abcc612777930161285b73ac1ac8 20000, fine_4028abcc612777930161285b73ac1ac8 100000, fine_4028abcc612777930161285b73ac1ac8 100001) =
    (false, true, true, false) := by decide

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文
第五十八条　违反本条例第三十四条第一款规定，未安装燃气安全保护装置或者未保障其正常使用的，由住房城乡建设管理部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081819c46fdc3019c5169a45d4c94 := inBand 500000 5000000
theorem rule_ff8081819c46fdc3019c5169a45d4c94 (fen : Nat) :
    fine_ff8081819c46fdc3019c5169a45d4c94 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819c46fdc3019c5169a45d4c94 499999, fine_ff8081819c46fdc3019c5169a45d4c94 500000, fine_ff8081819c46fdc3019c5169a45d4c94 5000000, fine_ff8081819c46fdc3019c5169a45d4c94 5000001) =
    (false, true, true, false) := by decide

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文
第四十七条　违反本条例第十九条第一款、第二款规定，有关单位未采取有效措施控制病媒生物密度、清除病媒生物孳生环境的，由卫生健康部门责令改正，逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081818b6b5560018b6efc5f970f1b := inBand 100000 500000
theorem rule_ff8081818b6b5560018b6efc5f970f1b (fen : Nat) :
    fine_ff8081818b6b5560018b6efc5f970f1b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818b6b5560018b6efc5f970f1b 99999, fine_ff8081818b6b5560018b6efc5f970f1b 100000, fine_ff8081818b6b5560018b6efc5f970f1b 500000, fine_ff8081818b6b5560018b6efc5f970f1b 500001) =
    (false, true, true, false) := by decide

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文
第二十三条　违反本条例第九条第三项、第四项、第五项规定，未落实相关经营规范的，由公安机关处警告或者一千元以上一万元以下罚款；情节严重的，责令停业整顿一个月至六个月。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819c46f9bb019c516119054e35 := inBand 100000 1000000
theorem rule_ff8081819c46f9bb019c516119054e35 (fen : Nat) :
    fine_ff8081819c46f9bb019c516119054e35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819c46f9bb019c516119054e35 99999, fine_ff8081819c46f9bb019c516119054e35 100000, fine_ff8081819c46f9bb019c516119054e35 1000000, fine_ff8081819c46f9bb019c516119054e35 1000001) =
    (false, true, true, false) := by decide

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文
第三十三条　采供血机构违反操作规程和制度采集血液，由市或者区卫生健康部门责令改正；给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
采供血机构对医疗临床用血的检测、分离、包装、储存、运输，不符合国家规定的卫生标准和要求的，由市或者区卫生健康部门责令改正，给予警告，可以并处一千元以上一万元以下的罚款。
采供血机构向医疗机构提供不符合国家和本市规定标准的血液的，由市或者区卫生健康部门责令改正；情节严重，造成经血液途径传播的疾病传播或者有传播严重危险的，限期整顿，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081817f420ac8017f541bbcdc55fc := inBand 100000 1000000
theorem rule_ff8081817f420ac8017f541bbcdc55fc (fen : Nat) :
    fine_ff8081817f420ac8017f541bbcdc55fc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081817f420ac8017f541bbcdc55fc 99999, fine_ff8081817f420ac8017f541bbcdc55fc 100000, fine_ff8081817f420ac8017f541bbcdc55fc 1000000, fine_ff8081817f420ac8017f541bbcdc55fc 1000001) =
    (false, true, true, false) := by decide

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文
第七十七条　违反本条例第三十六条第一款规定，建设单位未依法备案的，由区生态环境部门责令备案，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808181844230ec0184e0e08477363c := inBand 500000 5000000
theorem rule_ff808181844230ec0184e0e08477363c (fen : Nat) :
    fine_ff808181844230ec0184e0e08477363c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181844230ec0184e0e08477363c 499999, fine_ff808181844230ec0184e0e08477363c 500000, fine_ff808181844230ec0184e0e08477363c 5000000, fine_ff808181844230ec0184e0e08477363c 5000001) =
    (false, true, true, false) := by decide

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文
第五十九条　违反本条例第二十八条第一款规定，擅自从事有害垃圾、湿垃圾、干垃圾经营性收集、运输，以及湿垃圾、干垃圾经营性处置活动的，由城管执法部门责令停止违法行为，并处三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_2c90e5bb692e81550169b27b26176aeb := inBand 3000000 10000000
theorem rule_2c90e5bb692e81550169b27b26176aeb (fen : Nat) :
    fine_2c90e5bb692e81550169b27b26176aeb fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_2c90e5bb692e81550169b27b26176aeb 2999999, fine_2c90e5bb692e81550169b27b26176aeb 3000000, fine_2c90e5bb692e81550169b27b26176aeb 10000000, fine_2c90e5bb692e81550169b27b26176aeb 10000001) =
    (false, true, true, false) := by decide

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文
第五十一条　市公共信用信息服务中心违反本条例第十七条规定，未尽审核义务、违规对外查询的，由市社会信用管理部门处一万元以上十万元以下罚款。
行政机关、市公共信用信息服务中心和其他企业事业单位等违反本条例第十九条规定的，由信息安全相关主管部门责令其限期改正，并依照相关管理规定予以处罚。
市公共信用信息服务中心、信用服务机构违反本条例第三十六条、第三十七条、第三十八条规定的，由市社会信用管理部门责令其限期改正，拒不改正的，可处一万元以上五万元以下罚款。
法律、行政法规对处罚主体和处罚方式另有规定的，从其规定。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161282aa9f26d97 := inBand 1000000 5000000
theorem rule_4028abcc612777930161282aa9f26d97 (fen : Nat) :
    fine_4028abcc612777930161282aa9f26d97 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282aa9f26d97 999999, fine_4028abcc612777930161282aa9f26d97 1000000, fine_4028abcc612777930161282aa9f26d97 5000000, fine_4028abcc612777930161282aa9f26d97 5000001) =
    (false, true, true, false) := by decide

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文
第三十一条　挤占、挪用社区公共文化设施的，由文化综合执法部门责令限期改正，没收违法所得，并处五千元以上三万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予行政处分。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_4028abcc61277793016127f789cc3811 := inBand 500000 3000000
theorem rule_4028abcc61277793016127f789cc3811 (fen : Nat) :
    fine_4028abcc61277793016127f789cc3811 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127f789cc3811 499999, fine_4028abcc61277793016127f789cc3811 500000, fine_4028abcc61277793016127f789cc3811 3000000, fine_4028abcc61277793016127f789cc3811 3000001) =
    (false, true, true, false) := by decide

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文
第四十条　强制隔离戒毒场所应当与强制隔离戒毒人员现居住地或者户籍所在地的有关部门和组织加强合作，开展信息对接、所内帮教、戒毒效果回访评估等活动。
强制隔离戒毒场所应当在强制隔离戒毒人员解除强制隔离戒毒的七个工作日前，告知强制隔离戒毒决定机关，并通知其家属、所在单位、现居住地或者户籍所在地公安派出所按期将其领回。
强制隔离戒毒场所应当自强制隔离戒毒人员出所之日起三个工作日内，向其现居住地或者户籍所在地的乡镇人民政府、街道办事处移交有关法律文书和诊断评估结果等材料。
期限余量 · 「自强制隔离戒毒人员出所之日起三个工作日内」
-/
def left_ff8081818364d9030183ea86403c2e00 := remaining .workday 3
theorem rule_ff8081818364d9030183ea86403c2e00 (used : Nat) :
    (∃ r : Int, left_ff8081818364d9030183ea86403c2e00 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818364d9030183ea86403c2e00 .workday 2, left_ff8081818364d9030183ea86403c2e00 .workday 3, left_ff8081818364d9030183ea86403c2e00 .workday 4, left_ff8081818364d9030183ea86403c2e00 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文
第四十七条　违反本条例第十六条第三款规定，擅自移动或者破坏种质资源库（圃）、种质资源保护区、种质资源保护地的保护设施或者保护标志的，由农业农村或者林业部门责令期限改正，逾期不改正的，可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081818d0c93b6018d16ad09ce3c8c := inBand 50000 500000
theorem rule_ff8081818d0c93b6018d16ad09ce3c8c (fen : Nat) :
    fine_ff8081818d0c93b6018d16ad09ce3c8c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818d0c93b6018d16ad09ce3c8c 49999, fine_ff8081818d0c93b6018d16ad09ce3c8c 50000, fine_ff8081818d0c93b6018d16ad09ce3c8c 500000, fine_ff8081818d0c93b6018d16ad09ce3c8c 500001) =
    (false, true, true, false) := by decide

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文
第六十八条　心理咨询机构开展心理咨询服务不符合本条例第二十三条规定要求的，由卫生计生部门责令改正，给予警告，并处以五千元以上三万元以下的罚款；有违法所得的，没收违法所得；情节严重的，责令暂停六个月以上一年以下执业活动；拒不改正的，移送工商行政管理部门或者民政部门依法予以撤销登记。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161285355ba12f4 := inBand 500000 3000000
theorem rule_4028abcc612777930161285355ba12f4 (fen : Nat) :
    fine_4028abcc612777930161285355ba12f4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc612777930161285355ba12f4 499999, fine_4028abcc612777930161285355ba12f4 500000, fine_4028abcc612777930161285355ba12f4 3000000, fine_4028abcc612777930161285355ba12f4 3000001) =
    (false, true, true, false) := by decide

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文
第五十四条　违反本条例规定，擅自设置、移动、涂污、损毁红色资源纪念或者保护标识的，由文化旅游部门责令改正，对个人处二百元以上二千元以下罚款，对单位处五百元以上五千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081817d283474017d45c38b8d6874 := inBand 20000 200000
theorem rule_ff8081817d283474017d45c38b8d6874 (fen : Nat) :
    fine_ff8081817d283474017d45c38b8d6874 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081817d283474017d45c38b8d6874 19999, fine_ff8081817d283474017d45c38b8d6874 20000, fine_ff8081817d283474017d45c38b8d6874 200000, fine_ff8081817d283474017d45c38b8d6874 200001) =
    (false, true, true, false) := by decide

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文
第二十一条　市人民政府有关部门、区人民政府统计机构及有关部门制定地方统计调查项目，应当向有审批权的市或者区人民政府统计机构提交申请文件、统计调查制度、项目论证等材料。依法应当报国家统计局审批的，按照国家有关规定办理。
申请符合条件、材料齐全的，市或者区人民政府统计机构应当在十五个工作日内予以批准；调查项目结束后需要报送统计资料的，应当在批复中明确报送资料的期限等要求。申请不符合条件的，应当不予批准并说明理由。申请材料不齐全、调查对象和调查内容相同或者相近的，应当告知申请人进行补充或者调整。
经批准的统计调查项目变更的，应当重新报请审批。
期限余量 · 「十五个工作日内」
-/
def left_4028abcc61277793016127f72b1837a2 := remaining .workday 15
theorem rule_4028abcc61277793016127f72b1837a2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f72b1837a2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127f72b1837a2 .workday 14, left_4028abcc61277793016127f72b1837a2 .workday 15, left_4028abcc61277793016127f72b1837a2 .workday 16, left_4028abcc61277793016127f72b1837a2 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文
第三十一条　因城市建设需要临时使用绿地的，应当向区绿化管理部门提出申请。
区绿化管理部门应当自受理申请之日起十五个工作日内作出审批决定；不予批准的，应当书面说明理由。
临时使用绿地期限一般不超过一年，确因建设需要延长的，应当办理延期手续，延期最长不超过一年。使用期限届满后，使用单位应当恢复绿地。
临时使用绿地需要迁移树木的，使用单位应当在申请临时使用绿地时一并提出。
临时使用公共绿地的，应当向市或者区绿化管理部门缴纳临时使用绿地补偿费。临时使用绿地补偿费应当上缴同级财政，并专门用于绿化建设、养护和管理。
期限余量 · 「自受理申请之日起十五个工作日内」
-/
def left_ff8080816eb1afb8016ebaff568f7381 := remaining .workday 15
theorem rule_ff8080816eb1afb8016ebaff568f7381 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebaff568f7381 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8080816eb1afb8016ebaff568f7381 .workday 14, left_ff8080816eb1afb8016ebaff568f7381 .workday 15, left_ff8080816eb1afb8016ebaff568f7381 .workday 16, left_ff8080816eb1afb8016ebaff568f7381 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文
第四十三条　违反本条例第二十条第一款规定，施工单位未编制绿色施工方案的，由住房城乡建设管理部门或者其他有关部门按照职责分工，责令限期改正；逾期不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181927f0e7b019318d454c439b3 := inBand 1000000 10000000
theorem rule_ff808181927f0e7b019318d454c439b3 (fen : Nat) :
    fine_ff808181927f0e7b019318d454c439b3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b019318d454c439b3 999999, fine_ff808181927f0e7b019318d454c439b3 1000000, fine_ff808181927f0e7b019318d454c439b3 10000000, fine_ff808181927f0e7b019318d454c439b3 10000001) =
    (false, true, true, false) := by decide

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文
第八条　罢免要求和罢免案应当以书面形式提出，写明罢免理由，并提供有关材料。受理机关收到罢免要求或者罢免案后，应当及时组织调查，核实情况。联名提出罢免要求的选民如提出撤回罢免要求，应当自提出罢免要求之日起的十五日内以书面形式提出，写明撤回的理由。受理机关收到撤回罢免要求后，如坚持提出罢免区人民代表大会代表要求的选民不足五十人的，罢免乡镇人民代表大会代表要求的选民不足三十人的，不再将罢免要求交原选区选民进行表决。
期限余量 · 「十五日内」
-/
def left_ff8081818d736ac1018d784e8b281887 := remaining .day 15
theorem rule_ff8081818d736ac1018d784e8b281887 (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018d784e8b281887 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d736ac1018d784e8b281887 .day 14, left_ff8081818d736ac1018d784e8b281887 .day 15, left_ff8081818d736ac1018d784e8b281887 .day 16, left_ff8081818d736ac1018d784e8b281887 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文
第三十六条　违反本条例规定的，由卫生行政管理部门责令限期改正，并根据情节轻重按照下列规定给予行政处罚：
（一）违反本条例第八条第一款的，处以二千元以上二万元以下的罚款；
（二）违反本条例第八条第二款的，处以警告；逾期不改正的，对单位的法定代表人处以五百元以上二千元以下的罚款；
（三）违反本条例第十一条的，处以三千元以上五万元以下的罚款；
（四）违反本条例第十二条的，处以二千元以上二万元以下的罚款；
（五）违反本条例第十三条的，可以处以一千元以上五千元以下的罚款；
（六）违反本条例第十四条的，可以处以一千元以上一万元以下的罚款；
（七）违反本条例第十六条、第十七条、第二十条、第二十一条的，可以分别处以五百元以上二千元以下的罚款；
（八）违反本条例第十九条第一款、第二十四条、第二十八条的，没收违法所得并分别处以一千元以上一万元以下的罚款；
（九）违反本条例第二十六条第一款、第二款，第二十七条，第三十四条的，按照每人次五百元处以罚款。
有前款所列行为之一，情节严重的，除按照前款规定处罚外，可以责令停止有害作业操作。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161285c7f741bc0 := inBand 100000 500000
theorem rule_4028abcc612777930161285c7f741bc0 (fen : Nat) :
    fine_4028abcc612777930161285c7f741bc0 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161285c7f741bc0 99999, fine_4028abcc612777930161285c7f741bc0 100000, fine_4028abcc612777930161285c7f741bc0 500000, fine_4028abcc612777930161285c7f741bc0 500001) =
    (false, true, true, false) := by decide

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文
第三十七条　企事业单位的工会应当在职工代表大会闭会之日起七个工作日内，将会议的有关情况报告上一级工会。
期限余量 · 「七个工作日内」
-/
def left_2c90e5bb617a3f0f0161ff7c13ad2fa4 := remaining .workday 7
theorem rule_2c90e5bb617a3f0f0161ff7c13ad2fa4 (used : Nat) :
    (∃ r : Int, left_2c90e5bb617a3f0f0161ff7c13ad2fa4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_2c90e5bb617a3f0f0161ff7c13ad2fa4 .workday 6, left_2c90e5bb617a3f0f0161ff7c13ad2fa4 .workday 7, left_2c90e5bb617a3f0f0161ff7c13ad2fa4 .workday 8, left_2c90e5bb617a3f0f0161ff7c13ad2fa4 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文
第三十九条　违反本条例第二十七条第一款规定，有关建设单位或者管理单位未按照规定设置警示标志、防护装置或者桥区水上航标的，由市、区交通行政管理部门或者国家海事管理机构责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8080816ecb2302016eceeebc1e0cd5 := inBand 500000 5000000
theorem rule_ff8080816ecb2302016eceeebc1e0cd5 (fen : Nat) :
    fine_ff8080816ecb2302016eceeebc1e0cd5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8080816ecb2302016eceeebc1e0cd5 499999, fine_ff8080816ecb2302016eceeebc1e0cd5 500000, fine_ff8080816ecb2302016eceeebc1e0cd5 5000000, fine_ff8080816ecb2302016eceeebc1e0cd5 5000001) =
    (false, true, true, false) := by decide

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文
第五十六条　违反本条例第二十四条第二款规定，船舶在管理水域使用焚烧炉的，由船舶污染防治主管部门责令改正，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff808181869cd6290186b59984df336a := inBand 300000 3000000
theorem rule_ff808181869cd6290186b59984df336a (fen : Nat) :
    fine_ff808181869cd6290186b59984df336a fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff808181869cd6290186b59984df336a 299999, fine_ff808181869cd6290186b59984df336a 300000, fine_ff808181869cd6290186b59984df336a 3000000, fine_ff808181869cd6290186b59984df336a 3000001) =
    (false, true, true, false) := by decide

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文
第十五条　用水单位应当加强用水设施管理，确保水量平衡。
用水量达到一定规模的单位应当按照国家标准和本市有关规定开展水平衡测试，对用水环节、用水工艺、用水设备等进行检测、分析和评价；发现问题的，及时改进。
水平衡测试和改进情况应当自测试改进完成之日起十五日内向水务部门备案。
期限余量 · 「自测试改进完成之日起十五日内」
-/
def left_ff8081819a7c97b2019ac9aebd101bea := remaining .day 15
theorem rule_ff8081819a7c97b2019ac9aebd101bea (used : Nat) :
    (∃ r : Int, left_ff8081819a7c97b2019ac9aebd101bea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819a7c97b2019ac9aebd101bea .day 14, left_ff8081819a7c97b2019ac9aebd101bea .day 15, left_ff8081819a7c97b2019ac9aebd101bea .day 16, left_ff8081819a7c97b2019ac9aebd101bea .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文
第七十二条　违反本条例第五十一条规定，重点用能单位无正当理由拒不落实整改要求或者整改没有达到要求的，由市相关行政管理部门处以十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff8081819e48b3aa019eee5e85d003cf := inBand 10000000 30000000
theorem rule_ff8081819e48b3aa019eee5e85d003cf (fen : Nat) :
    fine_ff8081819e48b3aa019eee5e85d003cf fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8081819e48b3aa019eee5e85d003cf 9999999, fine_ff8081819e48b3aa019eee5e85d003cf 10000000, fine_ff8081819e48b3aa019eee5e85d003cf 30000000, fine_ff8081819e48b3aa019eee5e85d003cf 30000001) =
    (false, true, true, false) := by decide

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文
第五十三条　违反本条例第四十条第二款规定，医疗机构未按照规定设置符合要求的场所、设备，或者未建立交接验收制度、未做好过程记录的，由药品监管部门责令限期改正；逾期未改正或者情节严重的，处一万元以上五万元以下罚款；造成严重后果的，处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818194a5cf2901954b2c646b587f := inBand 1000000 5000000
theorem rule_ff80818194a5cf2901954b2c646b587f (fen : Nat) :
    fine_ff80818194a5cf2901954b2c646b587f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818194a5cf2901954b2c646b587f 999999, fine_ff80818194a5cf2901954b2c646b587f 1000000, fine_ff80818194a5cf2901954b2c646b587f 5000000, fine_ff80818194a5cf2901954b2c646b587f 5000001) =
    (false, true, true, false) := by decide

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文
第十四条　行业协会商会变更登记事项、修改章程的，应当依法申请变更登记、核准章程。
行业协会商会出现法定注销情形的，依法向登记管理机关申请注销登记。在办理注销登记前，应当依法成立清算组，完成清算工作。未及时开展清算造成损害的，应当依法承担民事责任；业务主管单位、登记管理机关等可以依法申请人民法院指定有关人员组成清算组进行清算。
清算组应当自清算结束之日起十五日内，向登记管理机关办理注销登记。
期限余量 · 「自清算结束之日起十五日内」
-/
def left_ff8081819c46fdc3019cb175ab070f34 := remaining .day 15
theorem rule_ff8081819c46fdc3019cb175ab070f34 (used : Nat) :
    (∃ r : Int, left_ff8081819c46fdc3019cb175ab070f34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819c46fdc3019cb175ab070f34 .day 14, left_ff8081819c46fdc3019cb175ab070f34 .day 15, left_ff8081819c46fdc3019cb175ab070f34 .day 16, left_ff8081819c46fdc3019cb175ab070f34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文
第三十六条　违反本条例第二十六条规定的，给予警告，没收违法所得，并可处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808181868d6808018692768bf90004 := inBand 500000 5000000
theorem rule_ff808181868d6808018692768bf90004 (fen : Nat) :
    fine_ff808181868d6808018692768bf90004 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181868d6808018692768bf90004 499999, fine_ff808181868d6808018692768bf90004 500000, fine_ff808181868d6808018692768bf90004 5000000, fine_ff808181868d6808018692768bf90004 5000001) =
    (false, true, true, false) := by decide

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文
第三十四条　市交通行政管理部门和轨道交通企业应当建立投诉受理制度，接受乘客对违反本条例运营规定行为和服务质量的投诉。
轨道交通企业应当自接受投诉之日起十个工作日内作出答复。乘客对答复有异议的，可以向市交通行政管理部门申诉。
市交通行政管理部门应当自接受乘客投诉或者申诉之日起十个工作日内作出答复。
期限余量 · 「自接受乘客投诉或者申诉之日起十个工作日内」
-/
def left_ff8081817d283644017d4644457963b5 := remaining .workday 10
theorem rule_ff8081817d283644017d4644457963b5 (used : Nat) :
    (∃ r : Int, left_ff8081817d283644017d4644457963b5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817d283644017d4644457963b5 .workday 9, left_ff8081817d283644017d4644457963b5 .workday 10, left_ff8081817d283644017d4644457963b5 .workday 11, left_ff8081817d283644017d4644457963b5 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文
第七十七条　违反本条例第四十四条第三款规定，擅自设置道路停车泊位的，由交通行政管理部门处五百元以上五千元以下罚款，并责令立即恢复原状，拒不恢复的代为恢复，所需费用由违法行为人承担。造成道路损坏的，违法行为人应当依法予以赔偿。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_4028abcc6127779301612852dc7f1285 := inBand 50000 500000
theorem rule_4028abcc6127779301612852dc7f1285 (fen : Nat) :
    fine_4028abcc6127779301612852dc7f1285 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc6127779301612852dc7f1285 49999, fine_4028abcc6127779301612852dc7f1285 50000, fine_4028abcc6127779301612852dc7f1285 500000, fine_4028abcc6127779301612852dc7f1285 500001) =
    (false, true, true, false) := by decide

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文
第三十五条　违反本条例的下列行为，由市交通执法总队、区道路运输管理机构予以处罚：
（一）违反本条例第六条规定，未履行备案义务的，责令限期改正；逾期不改正的，处二百元以上二千元以下的罚款。
（二）违反本条例第八条第二款规定，教练员未取得上岗资格证上岗从业的，责令停止上岗，并处二百元以上二千元以下的罚款。
（三）违反本条例第十条规定，转让或者出租营运标志、机动车维修范围标志牌、机动车维修合格证的，责令停止违法行为，收缴有关证件、标志牌，并处二百元以上二千元以下的罚款；伪造或者涂改营运标志、机动车维修范围标志牌、机动车维修合格证的，收缴有关证件、标志牌，没收违法所得，可以并处二千元以上二万元以下的罚款；构成犯罪的，依法追究刑事责任。
（四）违反本条例第十九条规定，未按规定悬挂和使用营运标志的，责令改正，可以处一百元以上五百元以下的罚款。
（五）违反本条例第二十条第二款规定，未建立车辆技术档案的，责令改正，可以处三百元以上三千元以下的罚款。
（六）违反本条例第二十一条规定，未履行备案义务的，责令改正，可以处二百元以上二千元以下的罚款。
（七）违反本条例第二十三条规定，未履行公示义务的，责令限期改正；逾期不改正的，处二百元以上二千元以下的罚款。
（八）违反本条例第二十四条规定，未建立维修档案、未履行记录义务的，责令限期改正；逾期不改正的，处二百元以上二千元以下的罚款。
（九）违反本条例第二十五条第一款规定，未建立配件登记档案、未履行记录义务的，责令限期改正；逾期不改正的，处二百元以上二千元以下的罚款。
（十）违反本条例第二十六条第三款规定，未如实提供检验结果证明的，责令改正，有违法所得的，没收违法所得，并处违法所得二倍以上十倍以下的罚款；没有违法所得的，处二千元以上二万元以下的罚款；构成犯罪的，依法追究刑事责任。
（十一）违反本条例第二十九条第一款第五项规定，未做好培训记录、未建立学员档案的，责令限期改正；逾期不改正的，处二百元以上二千元以下的罚款。
（十二）违反本条例第二十九条第二款规定，教练员在培训过程中弄虚作假的，处二百元以上一千元以下的罚款；情节严重的，吊销教练员上岗资格证。
（十三）违反本条例第三十一条第三项规定，未履行及时报告义务的，处二百元以上二千元以下的罚款。
（十四）违反本条例第三十三条规定，受理运输国家规定的禁运货物或者将受理的运输业务交给不具有合格资质的货运经营者承运的，没收违法所得，并处二千元以上二万元以下的罚款；构成犯罪的，依法追究刑事责任。
（十五）道路运输经营者在经营活动过程中，因情况变化丧失或者部分丧失第五条规定的经营条件，仍从事经营活动的，责令限期改正，可以处二千元以上二万元以下的罚款；逾期不改正的，吊销其道路运输经营许可证件。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff808081736bb19d0173e6ca9016369f := inBand 10000 50000
theorem rule_ff808081736bb19d0173e6ca9016369f (fen : Nat) :
    fine_ff808081736bb19d0173e6ca9016369f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808081736bb19d0173e6ca9016369f 9999, fine_ff808081736bb19d0173e6ca9016369f 10000, fine_ff808081736bb19d0173e6ca9016369f 50000, fine_ff808081736bb19d0173e6ca9016369f 50001) =
    (false, true, true, false) := by decide

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文
第二十二条　市野生动物保护主管部门应当组织开展野生动物危害调查评估；调查评估内容主要包括野生动物活动区域、危害情形、影响程度、原因分析、防治对策等。
区野生动物保护主管部门根据调查评估结果，组织实施野生动物危害防护工作，指导有关组织、个人采取科学防护措施，有效减少对人身财产、生产活动和生态安全的影响。
区野生动物保护主管部门应当对农林生产活动中设置防护网加强指导；有关组织、个人在农田、养殖塘、经济果林等区域设置防护网的，应当自设置之日起五个工作日内，向区野生动物保护主管部门报告设置地点、数量、材质、规格等信息。
禁止以农林生产防护为名违法猎捕野生动物。
期限余量 · 「自设置之日起五个工作日内」
-/
def left_ff8081818a22132f018ab585f1a85581 := remaining .workday 5
theorem rule_ff8081818a22132f018ab585f1a85581 (used : Nat) :
    (∃ r : Int, left_ff8081818a22132f018ab585f1a85581 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818a22132f018ab585f1a85581 .workday 4, left_ff8081818a22132f018ab585f1a85581 .workday 5, left_ff8081818a22132f018ab585f1a85581 .workday 6, left_ff8081818a22132f018ab585f1a85581 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文
第十六条　铁路线路两侧依法设立铁路线路安全保护区。铁路线路安全保护区的范围，从铁路线路路堤坡脚、路堑坡顶或者铁路桥梁（含铁路、道路两用桥，下同）外侧起向外的距离分别为：
（一）城市市区高速铁路为十米，其他铁路为八米；
（二）城市郊区居民居住区高速铁路为十二米，其他铁路为十米；
（三）村镇居民居住区高速铁路为十五米，其他铁路为十二米；
（四）其他地区高速铁路为二十米，其他铁路为十五米。
铁路线路位于地下的，从地下车站、隧道外边线外侧起向外的五十米区域，纳入铁路线路安全保护区范围。
本条第一款、第二款规定距离不能满足铁路运输安全保护需要的，由铁路建设单位或者铁路运输企业提出方案，铁路安全监管部门或者区人民政府依照本条第四款规定程序划定。
在铁路用地范围内划定铁路线路安全保护区的，由铁路安全监管部门组织铁路建设单位或者铁路运输企业划定并公告。在铁路用地范围外划定铁路线路安全保护区的，由所在区人民政府根据保障铁路运输安全和节约用地的原则，组织有关部门划定并公告。
新建、改建铁路的线路安全保护区范围，应当自铁路建设工程初步设计批准之日起三十日内，由所在区人民政府依照本条第三款、第四款的规定划定并公告。铁路建设单位或者铁路运输企业应当根据工程竣工资料进行勘界，绘制铁路线路安全保护区平面图，并根据平面图设立标桩，标明安全保护区界限、范围等内容。
期限余量 · 「自铁路建设工程初步设计批准之日起三十日内」
-/
def left_ff8081817a333243017a37b34e3f0583 := remaining .day 30
theorem rule_ff8081817a333243017a37b34e3f0583 (used : Nat) :
    (∃ r : Int, left_ff8081817a333243017a37b34e3f0583 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817a333243017a37b34e3f0583 .day 29, left_ff8081817a333243017a37b34e3f0583 .day 30, left_ff8081817a333243017a37b34e3f0583 .day 31, left_ff8081817a333243017a37b34e3f0583 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文
第五十条　违反本条例规定，擅自填堵河道的，由水行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处一万元以上五万元以下罚款；既不恢复原状也不采取其他补救措施的，水行政主管部门可以代为恢复原状或者采取其他补救措施，所需费用由违法者承担。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817f3b9178017f543337602b05 := inBand 1000000 5000000
theorem rule_ff8081817f3b9178017f543337602b05 (fen : Nat) :
    fine_ff8081817f3b9178017f543337602b05 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817f3b9178017f543337602b05 999999, fine_ff8081817f3b9178017f543337602b05 1000000, fine_ff8081817f3b9178017f543337602b05 5000000, fine_ff8081817f3b9178017f543337602b05 5000001) =
    (false, true, true, false) := by decide

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文
第三十一条　行业性、区域性集体合同由企业方面代表或者工会负责将集体合同以及相关材料报送区、县人力资源社会保障部门。
人力资源社会保障部门自收到报送的集体合同之日起十五日内未提出异议的，集体合同即行生效。
期限余量 · 「自收到报送的集体合同之日起十五日内」
-/
def left_4028abcc612777930161285bdb791b29 := remaining .day 15
theorem rule_4028abcc612777930161285bdb791b29 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285bdb791b29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161285bdb791b29 .day 14, left_4028abcc612777930161285bdb791b29 .day 15, left_4028abcc612777930161285bdb791b29 .day 16, left_4028abcc612777930161285bdb791b29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文
第十四条　对本条例第十三条第一款规定的非机动车，其所有人应当自购车之日起十五日内，向公安机关申请登记上牌。
对用于快递、外卖等网约配送活动的电动自行车，公安机关应当核发专用号牌。电动自行车转用于或者停止用于快递、外卖等网约配送活动的，其所有人应当办理变更登记。
已经登记上牌的非机动车被盗、遗失、灭失或者不再使用的，其所有人应当向公安机关办理注销登记。
非机动车号牌由公安机关统一监制，不向非机动车所有人收取费用，所需费用纳入同级财政预算。
非机动车登记的具体规定，由市公安机关另行制定。
期限余量 · 「自购车之日起十五日内」
-/
def left_ff8081818fe2c823018ff218bdad3dd4 := remaining .day 15
theorem rule_ff8081818fe2c823018ff218bdad3dd4 (used : Nat) :
    (∃ r : Int, left_ff8081818fe2c823018ff218bdad3dd4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818fe2c823018ff218bdad3dd4 .day 14, left_ff8081818fe2c823018ff218bdad3dd4 .day 15, left_ff8081818fe2c823018ff218bdad3dd4 .day 16, left_ff8081818fe2c823018ff218bdad3dd4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文
第十六条　市和区、县文化行政管理部门应当将经专家评审后拟列入本级非物质文化遗产代表性项目名录的项目予以公示，征求公众意见。公示时间不得少于二十日。
公示期间，公民、法人和其他组织有异议的，可以向文化行政管理部门书面提出。文化行政管理部门应当组织专家对异议情况进行核查，认为异议不成立的，在收到异议之日起二十日内，书面告知异议人并说明理由；认为异议成立的，重新进行评审。
期限余量 · 「二十日内」
-/
def left_4028abcc61277793016127fed0404001 := remaining .day 20
theorem rule_4028abcc61277793016127fed0404001 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fed0404001 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127fed0404001 .day 19, left_4028abcc61277793016127fed0404001 .day 20, left_4028abcc61277793016127fed0404001 .day 21, left_4028abcc61277793016127fed0404001 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文
第三十七条　市、区人大常委会听取和审议本级政府关于本年度上一阶段预算执行情况报告前，人大常委会预算工委应当听取本级政府有关部门关于预算执行、管理情况的汇报，并将有关情况反馈至本级政府财政部门，政府财政部门应当在三十日内提出研究处理情况的书面报告。
期限余量 · 「三十日内」
-/
def left_ff8081817e008c43017e29bcda96638b := remaining .day 30
theorem rule_ff8081817e008c43017e29bcda96638b (used : Nat) :
    (∃ r : Int, left_ff8081817e008c43017e29bcda96638b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817e008c43017e29bcda96638b .day 29, left_ff8081817e008c43017e29bcda96638b .day 30, left_ff8081817e008c43017e29bcda96638b .day 31, left_ff8081817e008c43017e29bcda96638b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文
第五十三条　网络食品交易第三方平台提供者应当按照下列规定办理备案手续：
（一）在本市注册登记的网络食品交易第三方平台提供者，应当在通信管理部门批准后三十个工作日内，向市市场监督管理部门备案，取得备案号；
（二）在外省市注册登记的网络食品交易第三方平台提供者，应当自在本市提供网络食品交易第三方平台服务之日起三十个工作日内，将其在本市实际运营机构的地址、负责人、联系方式等相关信息向市市场监督管理部门备案。
通过自建网站交易的食品生产经营者，应当在通信管理部门批准后三十个工作日内，向所在地的区市场监督管理部门备案，取得备案号。实行统一配送经营方式的食品经营企业，可以由企业总部统一办理备案手续。
期限余量 · 「自在本市提供网络食品交易第三方平台服务之日起三十个工作日内」
-/
def left_ff8081819c46fdc3019c516dfe294cb5 := remaining .workday 30
theorem rule_ff8081819c46fdc3019c516dfe294cb5 (used : Nat) :
    (∃ r : Int, left_ff8081819c46fdc3019c516dfe294cb5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081819c46fdc3019c516dfe294cb5 .workday 29, left_ff8081819c46fdc3019c516dfe294cb5 .workday 30, left_ff8081819c46fdc3019c516dfe294cb5 .workday 31, left_ff8081819c46fdc3019c516dfe294cb5 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文
第二十九条　违反本条例第十八条第一款规定，新建、改建、扩建危险品装卸码头的，由港口行政管理部门报请同级人民政府责令限期拆除；逾期不拆除的，代为拆除，所需费用由违法行为人承担。
违反本条例第十八条第二款规定，港口经营单位未按要求采取污染防治措施的，由港口行政管理部门责令限期改正，并可以处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8081817f3b2e8d017f4f5167092407 := inBand 2000000 5000000
theorem rule_ff8081817f3b2e8d017f4f5167092407 (fen : Nat) :
    fine_ff8081817f3b2e8d017f4f5167092407 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081817f3b2e8d017f4f5167092407 1999999, fine_ff8081817f3b2e8d017f4f5167092407 2000000, fine_ff8081817f3b2e8d017f4f5167092407 5000000, fine_ff8081817f3b2e8d017f4f5167092407 5000001) =
    (false, true, true, false) := by decide

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文
第五十七条　违反本条例第四十八条第一项、第二项、第三项、第四项规定，从事相关禁止行为的，由城管执法部门或者镇人民政府、街道办事处按照职责责令改正；拒不改正的，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081817f420ac8017f4f6f8c5703a5 := inBand 10000 100000
theorem rule_ff8081817f420ac8017f4f6f8c5703a5 (fen : Nat) :
    fine_ff8081817f420ac8017f4f6f8c5703a5 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081817f420ac8017f4f6f8c5703a5 9999, fine_ff8081817f420ac8017f4f6f8c5703a5 10000, fine_ff8081817f420ac8017f4f6f8c5703a5 100000, fine_ff8081817f420ac8017f4f6f8c5703a5 100001) =
    (false, true, true, false) := by decide

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文
第八条　因港口设施建设、货物装卸等需要临时使用港口岸线的，应当向市或者区、县港口行政管理部门提出书面申请。市或者区、县港口行政管理部门应当自收到申请之日起三十日内作出审批决定。临时使用港口岸线，不得新建永久性的建筑物、构筑物和设施。
临时使用港口岸线的期限不得超过两年。期满需要续期使用的，续期最长不得超过一年。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_4028abcc6127779301612863accc22b2 := remaining .day 30
theorem rule_4028abcc6127779301612863accc22b2 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612863accc22b2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612863accc22b2 .day 29, left_4028abcc6127779301612863accc22b2 .day 30, left_4028abcc6127779301612863accc22b2 .day 31, left_4028abcc6127779301612863accc22b2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
