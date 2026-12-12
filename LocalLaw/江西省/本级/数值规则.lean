import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文
第四十条　在三清山风景名胜区内修坟立碑的，由三清山管委会责令其停止违法行为，限期恢复环境原貌，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80818191d60d410191d9d6426c0b33 := inBand 200000 1000000
theorem rule_ff80818191d60d410191d9d6426c0b33 (fen : Nat) :
    fine_ff80818191d60d410191d9d6426c0b33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818191d60d410191d9d6426c0b33 199999, fine_ff80818191d60d410191d9d6426c0b33 200000, fine_ff80818191d60d410191d9d6426c0b33 1000000, fine_ff80818191d60d410191d9d6426c0b33 1000001) =
    (false, true, true, false) := by decide

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文
第二十八条　当事人请求省、设区的市人民政府管理专利工作的部门处理专利侵权纠纷，应当提交书面请求书和相关证据，并按照被请求人的数量提供请求书副本。
省、设区的市人民政府管理专利工作的部门应当自收到请求书之日起五个工作日内决定是否受理，并书面通知请求人。决定受理的，应当自受理之日起五个工作日内将请求书副本送达被请求人。
被请求人应当自收到请求书副本之日起十五日内提交答辩书和相关证据。被请求人未按时提交或者不提交答辩书的，不影响省、设区的市人民政府管理专利工作的部门对专利侵权纠纷的处理。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_ff8081819b697220019bc4de32681496 := remaining .workday 5
theorem rule_ff8081819b697220019bc4de32681496 (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019bc4de32681496 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819b697220019bc4de32681496 .workday 4, left_ff8081819b697220019bc4de32681496 .workday 5, left_ff8081819b697220019bc4de32681496 .workday 6, left_ff8081819b697220019bc4de32681496 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文
第二十条　中小企业以应收账款申请担保融资时，其应收账款的付款方，应当及时确认债权债务关系，支持中小企业融资。应收账款的付款方为机关、事业单位和大型企业的，应当自中小企业提出确权请求之日起三十日内确认债权债务关系。
鼓励中小企业及付款方通过应收账款融资服务平台确认债权债务关系，提高融资效率，降低融资成本。
期限余量 · 「自中小企业提出确权请求之日起三十日内」
-/
def left_ff80808175265dd40176ac3104cc29a0 := remaining .day 30
theorem rule_ff80808175265dd40176ac3104cc29a0 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176ac3104cc29a0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd40176ac3104cc29a0 .day 29, left_ff80808175265dd40176ac3104cc29a0 .day 30, left_ff80808175265dd40176ac3104cc29a0 .day 31, left_ff80808175265dd40176ac3104cc29a0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文
第三十八条　违反本条例规定，在井冈山风景名胜区内从事经营活动的单位和个人，强行揽客、兜售商品或者提供服务的，由井冈山管理局责令停止违法行为，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80818191d616940191d9d4763d0b1d := inBand 5000 20000
theorem rule_ff80818191d616940191d9d4763d0b1d (fen : Nat) :
    fine_ff80818191d616940191d9d4763d0b1d fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80818191d616940191d9d4763d0b1d 4999, fine_ff80818191d616940191d9d4763d0b1d 5000, fine_ff80818191d616940191d9d4763d0b1d 20000, fine_ff80818191d616940191d9d4763d0b1d 20001) =
    (false, true, true, false) := by decide

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文
第四十七条　违反本条例第十六条第二款规定，勘察单位对不良地质、特殊性岩土、有害物质等可能引发工程质量与生产安全事故，未提出防治建议的，责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_ff8081818bd2739d018bdc0d50ba33d6 := inBand 10000000 30000000
theorem rule_ff8081818bd2739d018bdc0d50ba33d6 (fen : Nat) :
    fine_ff8081818bd2739d018bdc0d50ba33d6 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8081818bd2739d018bdc0d50ba33d6 9999999, fine_ff8081818bd2739d018bdc0d50ba33d6 10000000, fine_ff8081818bd2739d018bdc0d50ba33d6 30000000, fine_ff8081818bd2739d018bdc0d50ba33d6 30000001) =
    (false, true, true, false) := by decide

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文
第十四条　产品质量行政执法机构对被查封或者被扣押的产品，应当在三十日内作出处理决定。因案情复杂需要延长期限的，应当经市场监督管理部门负责人批准，并书面通知产品的被查封者或者被扣押者。但最长不得超过三十日。
对被查封或者被扣押的产品，有容易变质或者污染环境的，应当及时处理；经鉴定合格的，必须及时退还。
期限余量 · 「三十日内」
-/
def left_ff80818191d60d410191d9950edf0872 := remaining .day 30
theorem rule_ff80818191d60d410191d9950edf0872 (used : Nat) :
    (∃ r : Int, left_ff80818191d60d410191d9950edf0872 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818191d60d410191d9950edf0872 .day 29, left_ff80818191d60d410191d9950edf0872 .day 30, left_ff80818191d60d410191d9950edf0872 .day 31, left_ff80818191d60d410191d9950edf0872 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文
第二十八条　经营性人力资源服务机构设立分支机构的，应当自分支机构登记办理完毕之日起十五日内，书面报告分支机构所在地县级人民政府人力资源和社会保障主管部门。
县级人民政府人力资源和社会保障主管部门应当自收到经营性人力资源服务机构设立分支机构的书面报告之日起三个工作日内向社会公示，不得要求重复申请人力资源服务行政许可。
期限余量 · 「自分支机构登记办理完毕之日起十五日内」
-/
def left_ff808181864a5d9101864a6709ac0025 := remaining .day 15
theorem rule_ff808181864a5d9101864a6709ac0025 (used : Nat) :
    (∃ r : Int, left_ff808181864a5d9101864a6709ac0025 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181864a5d9101864a6709ac0025 .day 14, left_ff808181864a5d9101864a6709ac0025 .day 15, left_ff808181864a5d9101864a6709ac0025 .day 16, left_ff808181864a5d9101864a6709ac0025 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文
第二十七条　企业工会应当督促企业依法建立和实行厂务公开制度，组织企业职工对本企业执行厂务公开制度的情况实行民主监督，并将职工的意见和建议及时反馈给负责厂务公开的机构和企业厂务公开责任人。
企业的厂务公开责任人对企业工会反馈的意见和建议应当在三十日内给予答复或者说明，对其中需要整改的事项应当采取措施及时整改。
期限余量 · 「三十日内」
-/
def left_ff8081818364d9f6018369a86bc71072 := remaining .day 30
theorem rule_ff8081818364d9f6018369a86bc71072 (used : Nat) :
    (∃ r : Int, left_ff8081818364d9f6018369a86bc71072 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818364d9f6018369a86bc71072 .day 29, left_ff8081818364d9f6018369a86bc71072 .day 30, left_ff8081818364d9f6018369a86bc71072 .day 31, left_ff8081818364d9f6018369a86bc71072 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第二十二条　企业应当自工资集体合同签订之日起七日内,将工资集体合同文本以及相关材料报送县级以上人民政府人力资源和社会保障主管部门。
期限余量 · 「自工资集体合同签订之日起七日内」
-/
def left_4028abcc6127779301612804bf6e465e := remaining .day 7
theorem rule_4028abcc6127779301612804bf6e465e (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612804bf6e465e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc6127779301612804bf6e465e .day 6, left_4028abcc6127779301612804bf6e465e .day 7, left_4028abcc6127779301612804bf6e465e .day 8, left_4028abcc6127779301612804bf6e465e .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文
第二十二条　县级以上人民政府有关部门对企业作出的下列重大行政执法行为，应当在作出之日起十五日内将处理决定送本级人民政府和上一级主管部门备案：
（一）对公民、法人或者其他组织处以的罚款、没收违法所得、没收非法财物达到可以依法要求听证的数额或者价值的；
（二）降低资质等级、吊销许可证件、限制开展生产经营活动、责令停产停业、责令关闭、限制从业的；
（三）作出涉及企业的行政审批决定，可能影响社会稳定或者引发群体性事件的；
（四）对企业实施行政审批应当听证的；
（五）强制拆除对企业的生产、经营有重大影响的建筑物、构筑物或者设施的；
（六）法律、法规规定的其他重大具体行政行为。
备案机关经审查发现行政执法行为违法的，应当作出责令纠正或者撤销的决定。
期限余量 · 「十五日内」
-/
def left_ff808181927f12760194a554b9811872 := remaining .day 15
theorem rule_ff808181927f12760194a554b9811872 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760194a554b9811872 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f12760194a554b9811872 .day 14, left_ff808181927f12760194a554b9811872 .day 15, left_ff808181927f12760194a554b9811872 .day 16, left_ff808181927f12760194a554b9811872 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文
第二十三条　县级以上人民政府企业负担监督主管部门，或者有关行政机关应当自受理投诉、举报之日起三十个工作日内作出处理决定，并书面答复投诉、举报人。有关行政机关应当同时将处理决定抄送本级人民政府企业负担监督主管部门。有特殊原因需要延长的，延长时间不得超过十五个工作日。
期限余量 · 「自受理投诉、举报之日起三十个工作日内」
-/
def left_ff80818191d6169401920ad7d2c50d10 := remaining .workday 30
theorem rule_ff80818191d6169401920ad7d2c50d10 (used : Nat) :
    (∃ r : Int, left_ff80818191d6169401920ad7d2c50d10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff80818191d6169401920ad7d2c50d10 .workday 29, left_ff80818191d6169401920ad7d2c50d10 .workday 30, left_ff80818191d6169401920ad7d2c50d10 .workday 31, left_ff80818191d6169401920ad7d2c50d10 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文
第四十条　县级以上人民政府应当依托江西政务服务网、"赣服通"等平台设立企业服务专区，提供政策咨询、政策推送、免费订阅、政策兑现等服务。涉企政策制定部门应当自政策印发之日起五日内在企业服务专区公布，并通过宣传、解读和接受咨询等形式，及时为市场主体提供高效、便捷的涉企政策服务。
政务服务大厅应当设立政策兑现代办窗口，实现线上线下融合办理。
期限余量 · 「自政策印发之日起五日内」
-/
def left_ff80808175265dd40176647cb2026de8 := remaining .day 5
theorem rule_ff80808175265dd40176647cb2026de8 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176647cb2026de8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80808175265dd40176647cb2026de8 .day 4, left_ff80808175265dd40176647cb2026de8 .day 5, left_ff80808175265dd40176647cb2026de8 .day 6, left_ff80808175265dd40176647cb2026de8 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文
第二十八条　县级人民政府应当在传统村落主要出入口设置标志牌。标志牌应当自保护发展规划批准之日起九十日内设置完毕。
任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
期限余量 · 「自保护发展规划批准之日起九十日内」
-/
def left_ff80818191d616940191d9d2a0330b09 := remaining .day 90
theorem rule_ff80818191d616940191d9d2a0330b09 (used : Nat) :
    (∃ r : Int, left_ff80818191d616940191d9d2a0330b09 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff80818191d616940191d9d2a0330b09 .day 89, left_ff80818191d616940191d9d2a0330b09 .day 90, left_ff80818191d616940191d9d2a0330b09 .day 91, left_ff80818191d616940191d9d2a0330b09 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文
第十一条　设区的市新型墙体材料主管部门应当自收到申请书之日起十个工作日内初审完毕，对符合条件的，报省新型墙体材料主管部门认定；对不符合条件的，应当书面通知当事人并说明理由。
省新型墙体材料主管部门应当自收到申请书之日起二十日内进行认定，对符合条件的，发给认定证书；对不符合条件的，应当书面通知当事人并说明理由。
对新型墙体材料产品的认定不得收取任何费用。
期限余量 · 「自收到申请书之日起二十日内」
-/
def left_ff80818191d62db00191d9959d7e07bd := remaining .day 20
theorem rule_ff80818191d62db00191d9959d7e07bd (used : Nat) :
    (∃ r : Int, left_ff80818191d62db00191d9959d7e07bd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818191d62db00191d9959d7e07bd .day 19, left_ff80818191d62db00191d9959d7e07bd .day 20, left_ff80818191d62db00191d9959d7e07bd .day 21, left_ff80818191d62db00191d9959d7e07bd .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文
第三十二条　违反本条例规定，以唆使窃取、利诱胁迫等手段侵占他人的科技成果，侵犯他人合法权益的，责令其停止违法行为，并视情节轻重处以一万元以上十万元以下罚款；给他人造成经济损失的，依法承担民事赔偿责任。构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80818191d62db001920ac73a9f2496 := inBand 1000000 10000000
theorem rule_ff80818191d62db001920ac73a9f2496 (fen : Nat) :
    fine_ff80818191d62db001920ac73a9f2496 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818191d62db001920ac73a9f2496 999999, fine_ff80818191d62db001920ac73a9f2496 1000000, fine_ff80818191d62db001920ac73a9f2496 10000000, fine_ff80818191d62db001920ac73a9f2496 10000001) =
    (false, true, true, false) := by decide

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文
第八条　受理举报机关接到举报后，应逐件登记，如实记录，及时决定是否受理。
对属于职权范围内的，应当受理，并自收到举报后六个月内，将调查情况或处理结果告知举报人；逾期不能告知的，应当向举报人说明原因。
对不属于职权范围内的，应自收到举报后十日内，将不予受理的原因告知举报人，并告知受理机关；需要代转或移送有关机关和单位办理的，应告知举报人所转送单位和转办时间。
举报人未署真实姓名、地址，无法告知的，不适用前两款规定。
期限余量 · 「十日内」
-/
def left_4028abcc612777930161286e043f2c49 := remaining .day 10
theorem rule_4028abcc612777930161286e043f2c49 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286e043f2c49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161286e043f2c49 .day 9, left_4028abcc612777930161286e043f2c49 .day 10, left_4028abcc612777930161286e043f2c49 .day 11, left_4028abcc612777930161286e043f2c49 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文
第二十二条　违反本条例第十二条第一款规定，未经批准擅自压覆保护性矿种矿床的，由县级以上人民政府自然资源主管部门责令改正，逾期不改的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818191d616940191d9936e7c0833 := inBand 1000000 3000000
theorem rule_ff80818191d616940191d9936e7c0833 (fen : Nat) :
    fine_ff80818191d616940191d9936e7c0833 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818191d616940191d9936e7c0833 999999, fine_ff80818191d616940191d9936e7c0833 1000000, fine_ff80818191d616940191d9936e7c0833 3000000, fine_ff80818191d616940191d9936e7c0833 3000001) =
    (false, true, true, false) := by decide

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文
第四十七条　违反本条例规定，擅自移动、损坏鄱阳湖国家级自然保护区核心区的最低水位线标志桩的，或者在湖水低于最低水位线时擅自引水出湖的，由鄱阳湖国家级自然保护区管理机构责令改正，并根据情节轻重处一百元以上五千元以下的罚款。
罚款区间 · 「一百元以上五千元以下的罚款」
-/
def fine_ff8081817f3b2e8d017f52a5835a77ad := inBand 10000 500000
theorem rule_ff8081817f3b2e8d017f52a5835a77ad (fen : Nat) :
    fine_ff8081817f3b2e8d017f52a5835a77ad fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (fine_ff8081817f3b2e8d017f52a5835a77ad 9999, fine_ff8081817f3b2e8d017f52a5835a77ad 10000, fine_ff8081817f3b2e8d017f52a5835a77ad 500000, fine_ff8081817f3b2e8d017f52a5835a77ad 500001) =
    (false, true, true, false) := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文
第十六条　公路调整为城市道路的，应当由所在地设区的市或者县（市、区）人民政府提出调整意见，按照国家和省有关规定办理。
公路调整为城市道路的，应当自调整之日起三十日内办理交接手续，由设区的市或者县（市、区）人民政府确定的部门接收并履行管理、养护及行政执法工作职责。
期限余量 · 「自调整之日起三十日内」
-/
def left_ff808181927f1276019556d74576451e := remaining .day 30
theorem rule_ff808181927f1276019556d74576451e (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019556d74576451e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f1276019556d74576451e .day 29, left_ff808181927f1276019556d74576451e .day 30, left_ff808181927f1276019556d74576451e .day 31, left_ff808181927f1276019556d74576451e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第二十五条　本章规定的审批权限涉及国道、省道的，由设区的市人民政府交通运输主管部门行使；涉及县道、乡道的，由县（市、区）人民政府交通运输主管部门行使。
前款规定的审批机关应当自受理申请之日起二十日内作出是否许可的决定。影响交通安全的，应当征得公安机关交通管理部门的同意；涉及普通国道、省道的，应当征求公路事务性机构意见；涉及收费公路的，应当征求收费公路经营管理者的意见。予以许可的，办理许可手续；不予以许可的，书面告知申请人并说明理由。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8081818bd27b26018bdc0cdb373adb := remaining .day 20
theorem rule_ff8081818bd27b26018bdc0cdb373adb (used : Nat) :
    (∃ r : Int, left_ff8081818bd27b26018bdc0cdb373adb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818bd27b26018bdc0cdb373adb .day 19, left_ff8081818bd27b26018bdc0cdb373adb .day 20, left_ff8081818bd27b26018bdc0cdb373adb .day 21, left_ff8081818bd27b26018bdc0cdb373adb .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4ba9b261739
原文
第三十四条　违反本条例第十五条第二款规定，未经批准在军事禁区、军事管理区以及周边一定范围依法划设的管制空域内实施无人驾驶航空器飞行活动的，由公安机关依法责令停止飞行，可以处五百元以下的罚款；情节严重的，依法没收实施违规飞行的无人驾驶航空器，并处一千元以上一万元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181971b86bf0197c4ba9b261739 := inBand 100000 1000000
theorem rule_ff808181971b86bf0197c4ba9b261739 (fen : Nat) :
    fine_ff808181971b86bf0197c4ba9b261739 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181971b86bf0197c4ba9b261739 99999, fine_ff808181971b86bf0197c4ba9b261739 100000, fine_ff808181971b86bf0197c4ba9b261739 1000000, fine_ff808181971b86bf0197c4ba9b261739 1000001) =
    (false, true, true, false) := by decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文
第三十七条　领取定期抚恤金、残疾抚恤金、享受定期定量补助和生活补助的抚恤优待对象户口迁移时，应当同时办理抚恤优待关系迁移手续。
在本省行政区域内迁移的，户口迁出地的县级人民政府退役军人事务主管部门应当自受理申请之日起三个工作日内办结，并负责当年的抚恤优待。户口迁入地的县级人民政府退役军人事务主管部门应当凭落户证明、抚恤关系转移证明和档案等材料予以接收，自次年一月起予以抚恤优待。
跨省迁移的，按照国家有关规定办理。
期限余量 · 「自受理申请之日起三个工作日内」
-/
def left_ff80818191d60d410191d9d4cdbe0b1f := remaining .workday 3
theorem rule_ff80818191d60d410191d9d4cdbe0b1f (used : Nat) :
    (∃ r : Int, left_ff80818191d60d410191d9d4cdbe0b1f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80818191d60d410191d9d4cdbe0b1f .workday 2, left_ff80818191d60d410191d9d4cdbe0b1f .workday 3, left_ff80818191d60d410191d9d4cdbe0b1f .workday 4, left_ff80818191d60d410191d9d4cdbe0b1f .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文
第四十九条　从事农业机械维修经营不符合本条例第三十一条规定的，由县级以上地方人民政府农业农村主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081818364d9030183776bddf520d2 := inBand 500000 1000000
theorem rule_ff8081818364d9030183776bddf520d2 (fen : Nat) :
    fine_ff8081818364d9030183776bddf520d2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081818364d9030183776bddf520d2 499999, fine_ff8081818364d9030183776bddf520d2 500000, fine_ff8081818364d9030183776bddf520d2 1000000, fine_ff8081818364d9030183776bddf520d2 1000001) =
    (false, true, true, false) := by decide

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文
第五十七条　违反本条例规定，不及时回收农药、肥料的包装物和难降解的残留废弃农膜的，由县级以上人民政府负责农业投入品废弃物回收和处理的主管部门责令限期改正；逾期不改正造成农业生态环境污染的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_2c90e5bb6200722a01644f0198ed78bc := inBand 20000 200000
theorem rule_2c90e5bb6200722a01644f0198ed78bc (fen : Nat) :
    fine_2c90e5bb6200722a01644f0198ed78bc fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_2c90e5bb6200722a01644f0198ed78bc 19999, fine_2c90e5bb6200722a01644f0198ed78bc 20000, fine_2c90e5bb6200722a01644f0198ed78bc 200000, fine_2c90e5bb6200722a01644f0198ed78bc 200001) =
    (false, true, true, false) := by decide

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文
第四十七条　违反本条例第二十六条第二项规定，种植影响基地制种的其他同类农作物的，由县级以上人民政府农业农村主管部门责令改正；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081818d6d9042018d71f4a72c09ad := inBand 200000 2000000
theorem rule_ff8081818d6d9042018d71f4a72c09ad (fen : Nat) :
    fine_ff8081818d6d9042018d71f4a72c09ad fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081818d6d9042018d71f4a72c09ad 199999, fine_ff8081818d6d9042018d71f4a72c09ad 200000, fine_ff8081818d6d9042018d71f4a72c09ad 2000000, fine_ff8081818d6d9042018d71f4a72c09ad 2000001) =
    (false, true, true, false) := by decide

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文
第十八条　县（市、区）市场监督管理部门应当自农民专业合作社设立、变更或者注销登记之日起二十日内，将农民专业合作社的有关登记信息通过政府网站向社会公布。
期限余量 · 「自农民专业合作社设立、变更或者注销登记之日起二十日内」
-/
def left_ff80818191d616940191d9a2491808ca := remaining .day 20
theorem rule_ff80818191d616940191d9a2491808ca (used : Nat) :
    (∃ r : Int, left_ff80818191d616940191d9a2491808ca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818191d616940191d9a2491808ca .day 19, left_ff80818191d616940191d9a2491808ca .day 20, left_ff80818191d616940191d9a2491808ca .day 21, left_ff80818191d616940191d9a2491808ca .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第十六条　出版单位应当自出版物出版之日起三十日内，向省人民政府出版行政部门免费送交出版物样本。
期限余量 · 「自出版物出版之日起三十日内」
-/
def left_4028abcc612777930161280d4bd24dc0 := remaining .day 30
theorem rule_4028abcc612777930161280d4bd24dc0 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280d4bd24dc0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161280d4bd24dc0 .day 29, left_4028abcc612777930161280d4bd24dc0 .day 30, left_4028abcc612777930161280d4bd24dc0 .day 31, left_4028abcc612777930161280d4bd24dc0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文
第四十九条　违反本条例第三十七条规定，未建立无害化处理台账、未进行视频监控或者未按照要求保存台账、监控影像资料的，由县级以上人民政府农业农村主管部门责令改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff80818194a5cf29019556dd867c3395 := inBand 200000 2000000
theorem rule_ff80818194a5cf29019556dd867c3395 (fen : Nat) :
    fine_ff80818194a5cf29019556dd867c3395 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80818194a5cf29019556dd867c3395 199999, fine_ff80818194a5cf29019556dd867c3395 200000, fine_ff80818194a5cf29019556dd867c3395 2000000, fine_ff80818194a5cf29019556dd867c3395 2000001) =
    (false, true, true, false) := by decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文
第二十九条　人力资源和社会保障主管部门对违反劳动保障法律、法规或者规章的行为的调查，应当自立案之日起六十个工作日内完成；对情况复杂的，经人力资源和社会保障主管部门负责人批准，可以延长三十个工作日。
期限余量 · 「自立案之日起六十个工作日内」
-/
def left_ff80818191d60d4101920ad7b1493c06 := remaining .workday 60
theorem rule_ff80818191d60d4101920ad7b1493c06 (used : Nat) :
    (∃ r : Int, left_ff80818191d60d4101920ad7b1493c06 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (left_ff80818191d60d4101920ad7b1493c06 .workday 59, left_ff80818191d60d4101920ad7b1493c06 .workday 60, left_ff80818191d60d4101920ad7b1493c06 .workday 61, left_ff80818191d60d4101920ad7b1493c06 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第三十九条　医疗纠纷人民调解委员会应当自受理调解申请之日起三十个工作日内调解终结。调解期限不包含鉴定时间。
因特殊情况需要延长调解期限的，医患双方当事人可以约定延长期限；超过约定期限仍未达成调解协议的，视为调解不成。
调解不成的，应当书面告知医患双方当事人并说明理由。
期限余量 · 「自受理调解申请之日起三十个工作日内」
-/
def left_ff80818191d60d4101920ad830a23c1d := remaining .workday 30
theorem rule_ff80818191d60d4101920ad830a23c1d (used : Nat) :
    (∃ r : Int, left_ff80818191d60d4101920ad830a23c1d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff80818191d60d4101920ad830a23c1d .workday 29, left_ff80818191d60d4101920ad830a23c1d .workday 30, left_ff80818191d60d4101920ad830a23c1d .workday 31, left_ff80818191d60d4101920ad830a23c1d .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文
第十三条　企业、事业单位和民办非企业单位的工会应当采取多种形式组织职工对本单位执行厂务公开制度的情况进行经常性监督，并将职工的意见和建议及时反馈给负责厂务公开的机构和单位厂务公开责任人。
企业、事业单位和民办非企业单位的厂务公开责任人对工会反馈的意见和建议应当在三十日内给予答复或者说明，对其中需要整改的事项应当采取措施及时整改。
负责厂务公开的机构或者专人应当将厂务公开内容的资料备案、存档。
期限余量 · 「三十日内」
-/
def left_ff80818191d60d4101920aa3cb4b3b57 := remaining .day 30
theorem rule_ff80818191d60d4101920aa3cb4b3b57 (used : Nat) :
    (∃ r : Int, left_ff80818191d60d4101920aa3cb4b3b57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818191d60d4101920aa3cb4b3b57 .day 29, left_ff80818191d60d4101920aa3cb4b3b57 .day 30, left_ff80818191d60d4101920aa3cb4b3b57 .day 31, left_ff80818191d60d4101920aa3cb4b3b57 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文
第十八条　承办单位对代表建议、批评和意见应当及时研究。对不属于本单位职责范围内的代表建议、批评和意见，应当在收到之日起七个工作日内，向交办机关书面说明情况，交办机关同意退回的，由交办机关重新确定承办单位并交办。本级人民代表大会常务委员会代表工作机构应当会同有关部门及时做好交办协调工作。
期限余量 · 「七个工作日内」
-/
def left_ff808081752b7d430176adbb98f73947 := remaining .workday 7
theorem rule_ff808081752b7d430176adbb98f73947 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176adbb98f73947 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808081752b7d430176adbb98f73947 .workday 6, left_ff808081752b7d430176adbb98f73947 .workday 7, left_ff808081752b7d430176adbb98f73947 .workday 8, left_ff808081752b7d430176adbb98f73947 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文
第二十六条　有下列行为之一的，由电力主管部门没收违法所得，处以两千元以上一万元以下罚款：
（一）教唆他人窃电的；
（二）向他人传授窃电方法的；
（三）为他人窃电提供条件的。
电力主管部门和供电企业工作人员有前款规定行为的，由电力主管部门没收违法所得，处以五千元以上一万元以下罚款。
罚款区间 · 「两千元以上一万元以下罚款」
-/
def fine_ff80818191d62db00191d9989e3407dd := inBand 200000 1000000
theorem rule_ff80818191d62db00191d9989e3407dd (fen : Nat) :
    fine_ff80818191d62db00191d9989e3407dd fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818191d62db00191d9989e3407dd 199999, fine_ff80818191d62db00191d9989e3407dd 200000, fine_ff80818191d62db00191d9989e3407dd 1000000, fine_ff80818191d62db00191d9989e3407dd 1000001) =
    (false, true, true, false) := by decide

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文
第三十二条　个体工商户、私营企业及其从业人员的合法权益受到侵害时，有权向有关部门投诉。有关部门应当在法律、法规规定期限内处理，法律、法规没有规定的，应当自接到投诉之日起十五个工作日内作出处理，并书面告知投诉人；对不属于本部门职权范围内的投诉事项，应当自接到投诉之日起五个工作日内移送有关部门，并告知投诉人，不得以非本部门职责为由拒绝接受投诉；个体工商户、私营企业及其从业人员也可以依法申请行政复议或者向人民法院起诉。
期限余量 · 「自接到投诉之日起五个工作日内」
-/
def left_4028abcc612777930161286e5dd32c9c := remaining .workday 5
theorem rule_4028abcc612777930161286e5dd32c9c (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286e5dd32c9c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161286e5dd32c9c .workday 4, left_4028abcc612777930161286e5dd32c9c .workday 5, left_4028abcc612777930161286e5dd32c9c .workday 6, left_4028abcc612777930161286e5dd32c9c .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文
第二十六条　违反本条例第十一条第三款规定，擅自移动或者破坏古树名木保护牌的，由林业、城市绿化行政主管部门责令限期改正；逾期不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff80818191d616940191d999beed0875 := inBand 20000 50000
theorem rule_ff80818191d616940191d999beed0875 (fen : Nat) :
    fine_ff80818191d616940191d999beed0875 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff80818191d616940191d999beed0875 19999, fine_ff80818191d616940191d999beed0875 20000, fine_ff80818191d616940191d999beed0875 50000, fine_ff80818191d616940191d999beed0875 50001) =
    (false, true, true, false) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第三十四条　鉴定机构应当自司法鉴定委托书生效之日起三十个工作日内完成鉴定。
鉴定事项涉及复杂、疑难、特殊技术问题或者鉴定过程需要较长时间的，经本机构负责人批准，完成鉴定的时限可以延长，延长时限一般不得超过三十个工作日。鉴定时限延长的，应当及时告知委托人。
在鉴定过程中补充或者重新提取鉴定材料所需的时间，不计入鉴定时限，但鉴定机构应当及时告知委托人。
鉴定机构与委托人对鉴定时限另有约定的，从其约定。
期限余量 · 「自司法鉴定委托书生效之日起三十个工作日内」
-/
def left_2c90e5ba6a291d8f016e1539723e09f2 := remaining .workday 30
theorem rule_2c90e5ba6a291d8f016e1539723e09f2 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016e1539723e09f2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_2c90e5ba6a291d8f016e1539723e09f2 .workday 29, left_2c90e5ba6a291d8f016e1539723e09f2 .workday 30, left_2c90e5ba6a291d8f016e1539723e09f2 .workday 31, left_2c90e5ba6a291d8f016e1539723e09f2 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文
第二十五条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会申诉。选举委员会对申诉意见，应当在三日内作出处理决定并书面送达申诉人。申诉人如果对处理决定不服，可以在选举日的五日以前向当地人民法院起诉。人民法院应当在选举日以前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff808081777d0c940177dd48acb6623a := remaining .day 3
theorem rule_ff808081777d0c940177dd48acb6623a (used : Nat) :
    (∃ r : Int, left_ff808081777d0c940177dd48acb6623a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808081777d0c940177dd48acb6623a .day 2, left_ff808081777d0c940177dd48acb6623a .day 3, left_ff808081777d0c940177dd48acb6623a .day 4, left_ff808081777d0c940177dd48acb6623a .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文
第七条　规范性文件应当自公布或者印发之日起三十日内由制定机关报送备案。
报送规范性文件备案，应当提交备案报告、正式文本以及说明等书面材料。说明应当包括制定、修改、废止的必要性和依据、规范的主要内容。报送备案的材料应当一式五份，并附电子文本。
期限余量 · 「自公布或者印发之日起三十日内」
-/
def left_4028abcc61277793016128071ad848de := remaining .day 30
theorem rule_4028abcc61277793016128071ad848de (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128071ad848de .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128071ad848de .day 29, left_4028abcc61277793016128071ad848de .day 30, left_4028abcc61277793016128071ad848de .day 31, left_4028abcc61277793016128071ad848de .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文
第十二条　对需要作出决议、决定的重大事项，常务委员会应当在提案机关或者提案人提请的三个月内审议，并作出决议或者决定。
常务委员会有关工作机构应当在常务委员会会议结束后七日内，将审议意见交由本级人民政府、人民法院、人民检察院研究处理。
常务委员会作出的重大事项决议、决定，本级人民政府和人民法院、人民检察院应当遵守和执行，并在规定的期限内向常务委员会报告贯彻实施情况。对需要较长时间执行的，可以分阶段报告。
期限余量 · 「七日内」
-/
def left_4028abcc61277793016127ee26c52df2 := remaining .day 7
theorem rule_4028abcc61277793016127ee26c52df2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ee26c52df2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127ee26c52df2 .day 6, left_4028abcc61277793016127ee26c52df2 .day 7, left_4028abcc61277793016127ee26c52df2 .day 8, left_4028abcc61277793016127ee26c52df2 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文
第四十八条　违反本条例第三十九条第三款规定，侵占、损毁、损坏防治地质灾害警示标志、监测设施和工程设施的，由县级以上人民政府地质灾害防治主管部门责令停止违法行为，限期恢复原状或者采取补救措施，处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818191d6169401920ac7648c0cba := inBand 1000000 5000000
theorem rule_ff80818191d6169401920ac7648c0cba (fen : Nat) :
    fine_ff80818191d6169401920ac7648c0cba fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818191d6169401920ac7648c0cba 999999, fine_ff80818191d6169401920ac7648c0cba 1000000, fine_ff80818191d6169401920ac7648c0cba 5000000, fine_ff80818191d6169401920ac7648c0cba 5000001) =
    (false, true, true, false) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第五十五条　建设工程开工前，建设单位或者个人应当按照建设工程规划许可证或者乡村建设规划许可证的要求，进行建设工程放线，并提出验线书面申请。城市、县人民政府城乡规划主管部门或者乡、镇人民政府应当自接到书面申请之日起三个工作日内，到现场进行验线。经验线合格的，出具验线单。
期限余量 · 「自接到书面申请之日起三个工作日内」
-/
def left_4028abcc6127779301612874b4a3329d := remaining .workday 3
theorem rule_4028abcc6127779301612874b4a3329d (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612874b4a3329d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc6127779301612874b4a3329d .workday 2, left_4028abcc6127779301612874b4a3329d .workday 3, left_4028abcc6127779301612874b4a3329d .workday 4, left_4028abcc6127779301612874b4a3329d .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文
第十八条　控制性详细规划应当经城市、县人民政府常务会议或者全体会议讨论决定。讨论通过的，由城市、县人民政府公布实施。
控制性详细规划讨论通过后三十日内，由城市、县人民政府在当地主要新闻媒体或者政府网站上公告。公告应当包括控制性详细规划的具体范围、实施时间和查询方式等内容。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161280637b847e9 := remaining .day 30
theorem rule_4028abcc612777930161280637b847e9 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280637b847e9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161280637b847e9 .day 29, left_4028abcc612777930161280637b847e9 .day 30, left_4028abcc612777930161280637b847e9 .day 31, left_4028abcc612777930161280637b847e9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文
第三十条　土地使用权证书发证机关应当在接到当事人申请登记之日起三十日内核发或者更改。
对不符合规定的申请，人民政府土地主管部门应当在接到当事人申请登记之日起十日内书面通知申请人，并告知不予登记的理由。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161286f1f962d4f := remaining .day 30
theorem rule_4028abcc612777930161286f1f962d4f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286f1f962d4f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161286f1f962d4f .day 29, left_4028abcc612777930161286f1f962d4f .day 30, left_4028abcc612777930161286f1f962d4f .day 31, left_4028abcc612777930161286f1f962d4f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文
第三十一条　违反本条例规定，未取得资质等级证书或者超越资质等级从事房地产开发经营的，由县级以上人民政府房产主管部门责令限期改正，处五万元以上十万元以下的罚款；逾期不改正的，由工商行政管理机关吊销营业执照。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_4028abcc612777930161286f23a12d54 := inBand 5000000 10000000
theorem rule_4028abcc612777930161286f23a12d54 (fen : Nat) :
    fine_4028abcc612777930161286f23a12d54 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc612777930161286f23a12d54 4999999, fine_4028abcc612777930161286f23a12d54 5000000, fine_4028abcc612777930161286f23a12d54 10000000, fine_4028abcc612777930161286f23a12d54 10000001) =
    (false, true, true, false) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第五十六条　排污单位排污许可证有效期届满需要继续排污的，应当在国家规定的期限内申请延续或者重新申领。生态环境主管部门应当根据本行政区域重点大气污染物排放总量控制指标、产业发展规划、清洁生产要求以及排污单位现有排污量，重新核定其重点大气污染物排放总量控制指标。
排污单位对核定的重点大气污染物排放总量控制指标有异议的，应当在规定期限内向生态环境主管部门提出复核申请，生态环境主管部门应当自收到申请之日起五个工作日内予以复核并答复申请人。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_ff808181905e6917019072bfd0753c9b := remaining .workday 5
theorem rule_ff808181905e6917019072bfd0753c9b (used : Nat) :
    (∃ r : Int, left_ff808181905e6917019072bfd0753c9b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181905e6917019072bfd0753c9b .workday 4, left_ff808181905e6917019072bfd0753c9b .workday 5, left_ff808181905e6917019072bfd0753c9b .workday 6, left_ff808181905e6917019072bfd0753c9b .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第三十一条　学生人身伤害事故纠纷发生后，当事人可以请求学校主管部门组织行政调解。
学校主管部门收到调解申请后，应当指派专人调解，并自受理申请之日起三十日内调解终结。调解应当遵循自愿、合法、公正的原则。双方当事人达成一致意见的，可以签订调解协议书；调解不成或者人民法院已经受理当事人起诉的，应当终止调解，并书面通知当事人。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_4028abcc612777930161281294dd531e := remaining .day 30
theorem rule_4028abcc612777930161281294dd531e (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281294dd531e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161281294dd531e .day 29, left_4028abcc612777930161281294dd531e .day 30, left_4028abcc612777930161281294dd531e .day 31, left_4028abcc612777930161281294dd531e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文
第四十九条　对生产经营单位发生的生产安全事故，应当按照法律、法规和国务院有关规定进行调查处理。
有下列情形之一的，上级人民政府可以调查由下级人民政府负责调查的生产安全事故：
（一）下级人民政府及其有关部门瞒报、谎报事故情况的；
（二）下级人民政府组织的事故调查处理对事故发生的主要事实没有查清、主要原因没有查明的；
（三）下级人民政府事故调查组主要成员与事故发生单位有利害关系，应当回避而没有回避的；
（四）其他有必要由上级人民政府进行调查的。
自事故发生之日起三十日内，因事故伤亡人数变化导致事故等级发生变化，应当由上级人民政府负责调查的，上级人民政府可以另行组织事故调查组进行调查。
期限余量 · 「自事故发生之日起三十日内」
-/
def left_ff8081818a1cb546018a4e9a020d595d := remaining .day 30
theorem rule_ff8081818a1cb546018a4e9a020d595d (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a4e9a020d595d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a1cb546018a4e9a020d595d .day 29, left_ff8081818a1cb546018a4e9a020d595d .day 30, left_ff8081818a1cb546018a4e9a020d595d .day 31, left_ff8081818a1cb546018a4e9a020d595d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文
第八条　宗教事务部门应当自收到成立宗教团体的申请之日起二十个工作日内予以审查，并作出是否同意的书面决定。经审查作出不同意决定的，宗教事务部门应当以书面形式向申请人说明理由。
期限余量 · 「自收到成立宗教团体的申请之日起二十个工作日内」
-/
def left_4028abcc61277793016128630f71221b := remaining .workday 20
theorem rule_4028abcc61277793016128630f71221b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128630f71221b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016128630f71221b .workday 19, left_4028abcc61277793016128630f71221b .workday 20, left_4028abcc61277793016128630f71221b .workday 21, left_4028abcc61277793016128630f71221b .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文
第三十七条　违反本办法规定，新建城市民用建筑时不修建防空地下室的，由县级以上人民政府人民防空主管部门对当事人给予警告，责令限期修建或者补建。限期内未修建或者未补建的，除按照应建面积和规定的收费标准全额补缴防空地下室易地建设费外，并可按照下列规定处以罚款：
（一）应修建防空地下室总面积在一千平方米以上的，处以十万元罚款；
（二）应修建防空地下室总面积在五百平方米以上一千平方米以下的，处以五万元以上十万元以下罚款；
（三）应修建防空地下室总面积在五百平方米以下的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818191d60d4101920ad8117e3c1b := inBand 1000000 5000000
theorem rule_ff80818191d60d4101920ad8117e3c1b (fen : Nat) :
    fine_ff80818191d60d4101920ad8117e3c1b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818191d60d4101920ad8117e3c1b 999999, fine_ff80818191d60d4101920ad8117e3c1b 1000000, fine_ff80818191d60d4101920ad8117e3c1b 5000000, fine_ff80818191d60d4101920ad8117e3c1b 5000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文
第二十一条　会计机构、会计人员对违反《会计法》和会计制度规定的下列会计事项，有权拒绝办理或者按照职权予以纠正：
（一）以不真实、不合法的原始凭证作为会计核算的依据；
（二）伪造、变造、隐匿或者故意销毁会计凭证、会计账簿、财务会计报告和其他会计资料；
（三）提供虚假的财务会计报告；
（四）私设会计账簿登记、核算；
（五）擅自开立账户；
（六）违反《会计法》和会计制度规定的其他会计事项。
会计机构、会计人员对前款所列的会计事项难以拒绝或者无权纠正的，应当向单位负责人提出书面报告，请求处理；单位负责人应当自收到书面报告之日起十个工作日内作出书面处理决定；单位负责人在规定的期限内不处理或者处理错误的，会计机构、会计人员有权向财政、审计、税务等部门报告；前款所列的会计事项系单位负责人要求办理的，会计机构、会计人员有权直接向财政、审计、税务等部门报告，有关部门在接到报告后应当及时作出处理。
期限余量 · 「自收到书面报告之日起十个工作日内」
-/
def left_ff8080816eb1afb8016ebb7bc22312a4 := remaining .workday 10
theorem rule_ff8080816eb1afb8016ebb7bc22312a4 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebb7bc22312a4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8080816eb1afb8016ebb7bc22312a4 .workday 9, left_ff8080816eb1afb8016ebb7bc22312a4 .workday 10, left_ff8080816eb1afb8016ebb7bc22312a4 .workday 11, left_ff8080816eb1afb8016ebb7bc22312a4 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文
第八条　农村集体经济组织成员不分年龄、性别、民族、宗教信仰、劳动能力等，均依法享有平等的土地承包权。
集体经济组织成员自愿放弃承包土地权利的，应当在土地承包方案公布后十五日内书面告知发包方。
期限余量 · 「十五日内」
-/
def left_ff80818191d62db00191d9d75d0f0a8b := remaining .day 15
theorem rule_ff80818191d62db00191d9d75d0f0a8b (used : Nat) :
    (∃ r : Int, left_ff80818191d62db00191d9d75d0f0a8b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818191d62db00191d9d75d0f0a8b .day 14, left_ff80818191d62db00191d9d75d0f0a8b .day 15, left_ff80818191d62db00191d9d75d0f0a8b .day 16, left_ff80818191d62db00191d9d75d0f0a8b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文
第三十七条　常务委员会应当建立健全财政预算以及国有资产等事项备案审查制度，强化人大预算决算审查监督和国有资产管理、政府债务管理监督。人民政府有关部门应当自财政预算以及国有资产等事项文件制发之日起三十日内报送本级人民代表大会常务委员会备案。
期限余量 · 「自财政预算以及国有资产等事项文件制发之日起三十日内」
-/
def left_ff8081819b697220019b738836e20dff := remaining .day 30
theorem rule_ff8081819b697220019b738836e20dff (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019b738836e20dff .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697220019b738836e20dff .day 29, left_ff8081819b697220019b738836e20dff .day 30, left_ff8081819b697220019b738836e20dff .day 31, left_ff8081819b697220019b738836e20dff .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文
第五十九条　依照《土地管理法》第七十四条、第七十七条，县级以上人民政府自然资源主管部门没收在非法转让或者非法占用的土地上新建的建筑物和其他设施的，应当在行政处罚生效后九十日内移交本级人民政府或者其指定的财政、国有资产管理等部门依法管理和处置，县级以上人民政府可以根据情况决定拆除或者保留。决定保留的，应当依法办理土地使用手续。
期限余量 · 「九十日内」
-/
def left_ff808181864a5e45018652a99f573a3a := remaining .day 90
theorem rule_ff808181864a5e45018652a99f573a3a (used : Nat) :
    (∃ r : Int, left_ff808181864a5e45018652a99f573a3a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff808181864a5e45018652a99f573a3a .day 89, left_ff808181864a5e45018652a99f573a3a .day 90, left_ff808181864a5e45018652a99f573a3a .day 91, left_ff808181864a5e45018652a99f573a3a .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文
第十四条　工会指导、帮助职工与企业、实行企业化管理的事业单位签订劳动合同。政府有关部门在制定劳动合同样本时，应当事先征求本级工会的意见。
工会代表职工与企业、实行企业化管理的事业单位进行平等协商，签订集体合同。集体合同经职工代表大会或者职工大会讨论通过后，由工会和企业、实行企业化管理的事业单位的法定代表人签名并加盖公章，报劳动保障行政部门；劳动保障行政部门自收到集体合同文本之日起十五日内未提出异议的，集体合同即行生效。
工会有权对违法招用职工和不签、拒签劳动合同、集体合同以及不履行劳动合同、集体合同的情况进行监督。
期限余量 · 「自收到集体合同文本之日起十五日内」
-/
def left_4028abcc612777930161286c599e2ac3 := remaining .day 15
theorem rule_4028abcc612777930161286c599e2ac3 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286c599e2ac3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161286c599e2ac3 .day 14, left_4028abcc612777930161286c599e2ac3 .day 15, left_4028abcc612777930161286c599e2ac3 .day 16, left_4028abcc612777930161286c599e2ac3 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文
第二十二条　归侨、侨眷申请出境，其所在单位应当在三个工作日内提出意见，公安出入境管理部门应当在收到归侨、侨眷申请后的五个工作日内办结证照。
归侨、侨眷因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境的，公安机关应当根据申请人提供的有效证明，及时办理审批手续。交通、海关、边检等有关部门应当为其出境提供便利。
期限余量 · 「三个工作日内」
-/
def left_4028abcc6127779301612866ff2525c2 := remaining .workday 3
theorem rule_4028abcc6127779301612866ff2525c2 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612866ff2525c2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc6127779301612866ff2525c2 .workday 2, left_4028abcc6127779301612866ff2525c2 .workday 3, left_4028abcc6127779301612866ff2525c2 .workday 4, left_4028abcc6127779301612866ff2525c2 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文
第十四条　具有公开募捐资格的慈善组织应当在开展公开募捐活动十日前将募捐方案报送登记的民政部门备案。募捐方案内容齐备的，民政部门应当及时予以备案；内容不齐备的，应当及时告知慈善组织，慈善组织应当在十日内予以补正。
公开募捐活动进行中，募捐方案的有关事项发生变化的，慈善组织应当自事项发生变化之日起十日内向其登记的民政部门补正并说明理由。
期限余量 · 「自事项发生变化之日起十日内」
-/
def left_2c90e5b96a292396016afbfc859d148f := remaining .day 10
theorem rule_2c90e5b96a292396016afbfc859d148f (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016afbfc859d148f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5b96a292396016afbfc859d148f .day 9, left_2c90e5b96a292396016afbfc859d148f .day 10, left_2c90e5b96a292396016afbfc859d148f .day 11, left_2c90e5b96a292396016afbfc859d148f .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第四十三条　依法必须进行招标的项目，招标人应当自确定中标人之日起十五日内，向有关行政监督部门提交招标投标情况的书面报告。
提交书面报告时，应当同时附送下列文件或者文件的复印件：
（一）招标方式和招标组织形式等基本情况；
（二）资格审查文件及审查结果；
（三）评标委员会的书面评标报告；
（四）中标结果及中标人的投标文件。
期限余量 · 「自确定中标人之日起十五日内」
-/
def left_2c90e5ba6200715a01644f2ec1bb78dd := remaining .day 15
theorem rule_2c90e5ba6200715a01644f2ec1bb78dd (used : Nat) :
    (∃ r : Int, left_2c90e5ba6200715a01644f2ec1bb78dd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba6200715a01644f2ec1bb78dd .day 14, left_2c90e5ba6200715a01644f2ec1bb78dd .day 15, left_2c90e5ba6200715a01644f2ec1bb78dd .day 16, left_2c90e5ba6200715a01644f2ec1bb78dd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文
第二十三条　违反本办法规定，有下列情形之一的，村民有权提出询问，并可以向乡、民族乡、镇的人民政府或者县级以上人民政府及其有关主管部门反映；有关人民政府或者主管部门应当在二十日内调查核实，责令纠正，并予以答复；经查证确有违法行为的，有关人员应当依法承担责任：
（一）应当经村民会议或者村民代表会议讨论决定的事项，未经村民会议或者村民代表会议讨论就作出决定或者处理的；
（二）无正当理由擅自更改或者不执行村民会议或者村民代表会议决定的；
（三）村务不公开、公开不及时或者公布的事项不真实的。
期限余量 · 「二十日内」
-/
def left_ff80818191d62db00191d9a6847908a2 := remaining .day 20
theorem rule_ff80818191d62db00191d9a6847908a2 (used : Nat) :
    (∃ r : Int, left_ff80818191d62db00191d9a6847908a2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818191d62db00191d9a6847908a2 .day 19, left_ff80818191d62db00191d9a6847908a2 .day 20, left_ff80818191d62db00191d9a6847908a2 .day 21, left_ff80818191d62db00191d9a6847908a2 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文
第二十九条　未取得母婴保健技术许可的医疗、保健机构或者人员，有下列行为之一的，由县级以上人民政府卫生健康主管部门给予警告，责令停止违法行为，没收违法所得；违法所得五千元以上的，并处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五千元的，并处五千元以上二万元以下的罚款：
（一）从事婚前医学检查、遗传病诊断、产前诊断、医学技术鉴定；
（二）施行终止妊娠手术的；
（三）出具有关医学证明的。
前款第三项出具的有关医学证明无效。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff808181905e6917019072c2ca163ccd := inBand 500000 2000000
theorem rule_ff808181905e6917019072c2ca163ccd (fen : Nat) :
    fine_ff808181905e6917019072c2ca163ccd fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181905e6917019072c2ca163ccd 499999, fine_ff808181905e6917019072c2ca163ccd 500000, fine_ff808181905e6917019072c2ca163ccd 2000000, fine_ff808181905e6917019072c2ca163ccd 2000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文
第三十一条　违反本办法规定，有下列行为之一的，由有关气象主管机构按照权限予以处罚：
（一）违反第十五条第一款、第十八条第一款、第二十九条第二款规定的，责令改正，给予警告，可以并处一万元以上二万元以下罚款；情节严重的，可以并处二万元以上五万元以下罚款；
（二）违反第二十二条第二款规定，不具备省气象主管机构规定的条件实施人工影响天气作业，或者使用不符合国务院气象主管机构要求的设备、器材、弹药的，责令改正，给予警告，可以并处一万元以上十万元以下罚款；
（三）违反第二十六条第一款规定，防雷装置应当接受定期检测的单位拒绝接受法定检测机构检测的，责令改正，给予警告；拒不改正的，可以并处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_ff808181907350630190774b5c2b0c7b := inBand 1000000 2000000
theorem rule_ff808181907350630190774b5c2b0c7b (fen : Nat) :
    fine_ff808181907350630190774b5c2b0c7b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff808181907350630190774b5c2b0c7b 999999, fine_ff808181907350630190774b5c2b0c7b 1000000, fine_ff808181907350630190774b5c2b0c7b 2000000, fine_ff808181907350630190774b5c2b0c7b 2000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文
第四十一条　违反本办法第二十二条规定，有下列行为之一的，由县级以上人民政府水行政主管部门责令停止违法行为，限期补办手续；逾期不补办手续的，处五万元以上五十万元以下的罚款；对生产建设单位直接负责的主管人员和其他直接责任人员依法给予处分：
（一）依法应当编制水土保持方案的生产建设项目，未编制水土保持方案或者编制的水土保持方案未经批准而开工建设的；
（二）生产建设项目的地点、规模发生重大变化，未补充、修改水土保持方案或者补充、修改的水土保持方案未经原审批机关批准的；
（三）水土保持方案实施过程中，未经原审批机关批准，对水土保持措施作出重大变更的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808181905e6917019072c3637f3cd6 := inBand 5000000 50000000
theorem rule_ff808181905e6917019072c3637f3cd6 (fen : Nat) :
    fine_ff808181905e6917019072c3637f3cd6 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181905e6917019072c3637f3cd6 4999999, fine_ff808181905e6917019072c3637f3cd6 5000000, fine_ff808181905e6917019072c3637f3cd6 50000000, fine_ff808181905e6917019072c3637f3cd6 50000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第五十八条　消费者权益保护委员会和其他消费者组织可以就有关消费者合法权益的问题，向有关行政主管部门查询。采用书面形式查询的，应当写明查询事由和要求答复的问题。
被查询单位应当自收到书面查询之日起十五日内作出书面答复。
被查询单位拒绝接受查询的，消费者权益保护委员会和其他消费者组织可以向被查询单位的上级机关反映，也可以公开披露、批评。
期限余量 · 「自收到书面查询之日起十五日内」
-/
def left_ff80818191d6169401920ac946c00cd2 := remaining .day 15
theorem rule_ff80818191d6169401920ac946c00cd2 (used : Nat) :
    (∃ r : Int, left_ff80818191d6169401920ac946c00cd2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818191d6169401920ac946c00cd2 .day 14, left_ff80818191d6169401920ac946c00cd2 .day 15, left_ff80818191d6169401920ac946c00cd2 .day 16, left_ff80818191d6169401920ac946c00cd2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文
第三十条　违反本办法第十七条第二款的规定，使用无煤矿安全标志的设备、器材、火工产品和安全仪器的，由省煤矿安全监察机构责令改正，可以并处五千元以上一万元以下的罚款；使用无生产许可证、质量合格证、防爆合格证的设备、器材、火工产品和安全仪器的，由有关部门依照法律、法规的有关规定予以处罚。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff80818191d62db00191d9a8d36108cb := inBand 500000 1000000
theorem rule_ff80818191d62db00191d9a8d36108cb (fen : Nat) :
    fine_ff80818191d62db00191d9a8d36108cb fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff80818191d62db00191d9a8d36108cb 499999, fine_ff80818191d62db00191d9a8d36108cb 500000, fine_ff80818191d62db00191d9a8d36108cb 1000000, fine_ff80818191d62db00191d9a8d36108cb 1000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文
第四十一条　矿山安全监管部门按本办法第三十三条、第三十五条、第三十六条、第三十七条、第三十九条规定提请县级以上人民政府决定有关事项的，应当书面请示县级以上人民政府。县级以上人民政府接到请示后，应当在十五日内作出答复。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016128689441273b := remaining .day 15
theorem rule_4028abcc61277793016128689441273b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128689441273b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128689441273b .day 14, left_4028abcc61277793016128689441273b .day 15, left_4028abcc61277793016128689441273b .day 16, left_4028abcc61277793016128689441273b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文
第六十一条　养老机构违反本办法第四十二条第二款第五项规定未经批准擅自暂停或者终止养老服务的，由县级以上人民政府民政主管部门责令改正；情节严重的，处五千元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任。
养老机构未与老年人或者其代理人签订服务协议、协议不符合国家和本省有关规定或者不履行协议的，应当承担相应的民事责任。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff80818191d60d410191d9a7fc890958 := inBand 500000 3000000
theorem rule_ff80818191d60d410191d9a7fc890958 (fen : Nat) :
    fine_ff80818191d60d410191d9a7fc890958 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff80818191d60d410191d9a7fc890958 499999, fine_ff80818191d60d410191d9a7fc890958 500000, fine_ff80818191d60d410191d9a7fc890958 3000000, fine_ff80818191d60d410191d9a7fc890958 3000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文
第四十一条　违反本办法第十八条规定的，由县级以上人民政府管理节能工作的部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff80818191d60d410191d9a74366094c := inBand 5000000 10000000
theorem rule_ff80818191d60d410191d9a74366094c (fen : Nat) :
    fine_ff80818191d60d410191d9a74366094c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80818191d60d410191d9a74366094c 4999999, fine_ff80818191d60d410191d9a74366094c 5000000, fine_ff80818191d60d410191d9a74366094c 10000000, fine_ff80818191d60d410191d9a74366094c 10000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第一百零五条　公安机关交通管理部门依法实施罚款的行政处罚，应当依照有关法律、行政法规的规定，实施罚款决定与罚款收缴分离。有下列情形之一的，交通警察可以当场收缴罚款：
（一）对行人、乘车人和非机动车驾驶人的罚款，当事人无异议的；
（二）适用行政处罚简易程序当场作出罚款决定，且不当场收缴罚款事后难以执行的；
（三）对高速公路上或者夜间过境的非本辖区内机动车驾驶人处二百元以下罚款，以及对边远、交通不便地区的机动车驾驶人罚款，机动车驾驶人到违法行为发生地代收机构缴款确有困难，主动提出当场缴付罚款的。
交通警察当场收缴罚款的，应当出具省财政主管部门统一制发的罚款收据，自收缴罚款之日起二日内，交至公安机关交通管理部门；公安机关交通管理部门应当在二日内将罚款缴付指定的银行。
期限余量 · 「自收缴罚款之日起二日内」
-/
def left_ff8081819222d4750192237540890ca1 := remaining .day 2
theorem rule_ff8081819222d4750192237540890ca1 (used : Nat) :
    (∃ r : Int, left_ff8081819222d4750192237540890ca1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (left_ff8081819222d4750192237540890ca1 .day 1, left_ff8081819222d4750192237540890ca1 .day 2, left_ff8081819222d4750192237540890ca1 .day 3, left_ff8081819222d4750192237540890ca1 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文
第三十七条　伪造、倒卖、转让本办法规定的运输证明、驯养繁殖许可证、野生动物经营许可证的，吊销证件，没收违法所得，并处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_4028abcc612777930161286f11752d40 := inBand 100000 300000
theorem rule_4028abcc612777930161286f11752d40 (fen : Nat) :
    fine_4028abcc612777930161286f11752d40 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_4028abcc612777930161286f11752d40 99999, fine_4028abcc612777930161286f11752d40 100000, fine_4028abcc612777930161286f11752d40 300000, fine_4028abcc612777930161286f11752d40 300001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文
第四十八条　违反本办法第十五条、第十六条规定的，由水行政主管部门责令其停止违法行为，排除阻碍或者采取其他补救措施，可处一千元以上一万元以下罚款；严重影响防洪的，可处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb77cc3610e5 := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016ebb77cc3610e5 (fen : Nat) :
    fine_ff8080816eb1afb8016ebb77cc3610e5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb77cc3610e5 999999, fine_ff8080816eb1afb8016ebb77cc3610e5 1000000, fine_ff8080816eb1afb8016ebb77cc3610e5 5000000, fine_ff8080816eb1afb8016ebb77cc3610e5 5000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文
第十四条　集会、游行、示威的负责人对主管机关不许可决定不服的，可以自接到决定通知书之日起三日内，向同级人民政府申请复议，人民政府应当自接到申请复议书之日起三日内作出决定，并书面通知申请人和作出不许可决定的主管机关。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_4028abcc6127779301612853e3d21374 := remaining .day 3
theorem rule_4028abcc6127779301612853e3d21374 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612853e3d21374 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612853e3d21374 .day 2, left_4028abcc6127779301612853e3d21374 .day 3, left_4028abcc6127779301612853e3d21374 .day 4, left_4028abcc6127779301612853e3d21374 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文
第五十二条　被审计单位违反本条例的规定，拒绝、拖延提供与审计事项有关的资料，或者提供的资料不真实、不完整，或者拒绝和阻碍检查的，由审计机关责令改正，可以通报批评，给予警告。拒不改正的，对被审计单位可以处五千元以上二万元以下罚款，情节严重的，可以处二万元以上五万元以下罚款；对直接负责的主管人员和其他直接责任人员，可以处二千元以上一万元以下罚款，情节严重的，可以处一万元以上二万元以下罚款。审计机关认为应当给予处分的，向有关主管机关、单位提出给予处分的建议；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_2c90e5bb6200722a01644f12a02d78d0 := inBand 1000000 2000000
theorem rule_2c90e5bb6200722a01644f12a02d78d0 (fen : Nat) :
    fine_2c90e5bb6200722a01644f12a02d78d0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_2c90e5bb6200722a01644f12a02d78d0 999999, fine_2c90e5bb6200722a01644f12a02d78d0 1000000, fine_2c90e5bb6200722a01644f12a02d78d0 2000000, fine_2c90e5bb6200722a01644f12a02d78d0 2000001) =
    (false, true, true, false) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第四十九条　违反本条例规定，为未经定点违法从事家畜屠宰活动的单位和个人提供屠宰场所、产品储存设施，或者为对家畜、家畜产品注水或者注入其他物质的单位和个人提供场所的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff80818199e72c4f019a2ec046f2258e := inBand 5000000 10000000
theorem rule_ff80818199e72c4f019a2ec046f2258e (fen : Nat) :
    fine_ff80818199e72c4f019a2ec046f2258e fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80818199e72c4f019a2ec046f2258e 4999999, fine_ff80818199e72c4f019a2ec046f2258e 5000000, fine_ff80818199e72c4f019a2ec046f2258e 10000000, fine_ff80818199e72c4f019a2ec046f2258e 10000001) =
    (false, true, true, false) := by decide

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文
第五十九条　违反本条例规定，职业中介机构未在服务场所醒目位置放置许可证，公示从业人员姓名、照片等信息，公布投诉举报电话，或者未建立服务台账及虽建立服务台账但未记录服务对象、服务过程、服务结果和收费情况的，由人力资源和社会保障主管部门或者其他主管部门责令限期改正；拒不改正的，处二百元以上一千元以下罚款。未在服务场所醒目位置标明服务项目、收费标准的，或者未在服务场所醒目位置放置营业执照的，由市场监督管理部门依法予以处罚。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80818191d62db001920ac8c62b249d := inBand 20000 100000
theorem rule_ff80818191d62db001920ac8c62b249d (fen : Nat) :
    fine_ff80818191d62db001920ac8c62b249d fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818191d62db001920ac8c62b249d 19999, fine_ff80818191d62db001920ac8c62b249d 20000, fine_ff80818191d62db001920ac8c62b249d 100000, fine_ff80818191d62db001920ac8c62b249d 100001) =
    (false, true, true, false) := by decide

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文
第十三条　乡（镇）人民政府或自然资源主管部门应当在收到申请书之日起十五日内决定是否受理。决定受理的，应当在决定受理之日起五日内将申请书副本发送对方当事人。当事人应在收到申请书副本之日起一个月内提交答辩书和证据材料；逾期不提交答辩书又不说明理由的，不影响作出处理决定。决定不受理的，应当书面通知申请人，并说明理由。
对决定不受理的山林权属争议，上一级自然资源主管部门根据当事人的申请进行审查后，符合下列情况之一的，可指定受理，或直接受理：
（一）依照本办法应该受理而没有受理的；
（二）当事人双方的协议违反第四条规定的；
（三）上级人民政府及其自然资源主管部门认为处理决定有误的和其他认为应当受理的。
期限余量 · 「自然资源主管部门应当在收到申请书之日起十五日内」
-/
def left_ff808181927f0e7b0193ddd270a90e76 := remaining .day 15
theorem rule_ff808181927f0e7b0193ddd270a90e76 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193ddd270a90e76 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0193ddd270a90e76 .day 14, left_ff808181927f0e7b0193ddd270a90e76 .day 15, left_ff808181927f0e7b0193ddd270a90e76 .day 16, left_ff808181927f0e7b0193ddd270a90e76 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文
第二十五条　违反本条例第九条规定的，由价格主管部门责令其限期改正；拒不改正的，对其主要负责人和直接责任人处以一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_4028abcc612777930161285b434b1a9c := inBand 10000 100000
theorem rule_4028abcc612777930161285b434b1a9c (fen : Nat) :
    fine_4028abcc612777930161285b434b1a9c fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_4028abcc612777930161285b434b1a9c 9999, fine_4028abcc612777930161285b434b1a9c 10000, fine_4028abcc612777930161285b434b1a9c 100000, fine_4028abcc612777930161285b434b1a9c 100001) =
    (false, true, true, false) := by decide

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文
第三十七条　违反本条例第三十二条第二款规定的，由广播电视行政部门没收其违法所得，并对该单位处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff80818191d60d410191d999ff6208ac := inBand 200000 1000000
theorem rule_ff80818191d60d410191d999ff6208ac (fen : Nat) :
    fine_ff80818191d60d410191d999ff6208ac fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818191d60d410191d999ff6208ac 199999, fine_ff80818191d60d410191d999ff6208ac 200000, fine_ff80818191d60d410191d999ff6208ac 1000000, fine_ff80818191d60d410191d999ff6208ac 1000001) =
    (false, true, true, false) := by decide

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文
第三十五条　违反本条例第三十一条第三款规定，擅自进入未开发、未开放区域以及擅自探险、攀岩陷入困境或者危险状态需要救援的，相关组织和机构完成救援后，由游览活动组织者以及被救助人承担相应的救援费用。
违反本条例第三十一条第三款规定，擅自进入未开发、未开放区域进行游览活动，或者擅自进行探险、攀岩等影响风景名胜资源安全和人身安全活动的，由风景区管理机构责令改正；拒不改正的，给予警告或者处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081818d1708e0018d2f92e61d60dc := inBand 50000 200000
theorem rule_ff8081818d1708e0018d2f92e61d60dc (fen : Nat) :
    fine_ff8081818d1708e0018d2f92e61d60dc fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818d1708e0018d2f92e61d60dc 49999, fine_ff8081818d1708e0018d2f92e61d60dc 50000, fine_ff8081818d1708e0018d2f92e61d60dc 200000, fine_ff8081818d1708e0018d2f92e61d60dc 200001) =
    (false, true, true, false) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第二十五条　建设单位收到建筑工程竣工报告后，应当组织设计、施工、工程监理、消防等有关单位进行竣工验收，建筑工程经验收合格的方可交付使用。建设单位应当自建筑工程竣工验收合格之日起十五日内，将建筑工程竣工验收报告等文件报县级以上人民政府住房和城乡建设主管部门备案。
期限余量 · 「自建筑工程竣工验收合格之日起十五日内」
-/
def left_ff808181927f09310194a54e59c54e61 := remaining .day 15
theorem rule_ff808181927f09310194a54e59c54e61 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310194a54e59c54e61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f09310194a54e59c54e61 .day 14, left_ff808181927f09310194a54e59c54e61 .day 15, left_ff808181927f09310194a54e59c54e61 .day 16, left_ff808181927f09310194a54e59c54e61 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文
第二十九条　适龄男性公民拒绝、逃避兵役登记的，由县级人民政府责令限期改正；逾期不改的，由县级人民政府强制其履行兵役义务，并可以处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_4028abcc6127779301612847e58106f6 := inBand 200000 500000
theorem rule_4028abcc6127779301612847e58106f6 (fen : Nat) :
    fine_4028abcc6127779301612847e58106f6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc6127779301612847e58106f6 199999, fine_4028abcc6127779301612847e58106f6 200000, fine_4028abcc6127779301612847e58106f6 500000, fine_4028abcc6127779301612847e58106f6 500001) =
    (false, true, true, false) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文
第十九条　征收土地申请经依法批准后，设区的市、县（市、区）人民政府应当自收到征收土地批准文件之日起十五个工作日内在拟征收土地所在的乡（镇）、街道和村、村民小组范围内，以在公共场所张贴等有利于社会公众知晓的方式发布征收土地公告，并在当地人民政府门户网站公布。公告时间不少于十个工作日。
征收土地公告应当包括征收土地批准机关、批准文号、批准时间以及征收土地范围、征收时间等具体工作安排、救济渠道和期限等内容。
期限余量 · 「自收到征收土地批准文件之日起十五个工作日内」
-/
def left_ff8081817fd9834101803b7488c553ce := remaining .workday 15
theorem rule_ff8081817fd9834101803b7488c553ce (used : Nat) :
    (∃ r : Int, left_ff8081817fd9834101803b7488c553ce .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817fd9834101803b7488c553ce .workday 14, left_ff8081817fd9834101803b7488c553ce .workday 15, left_ff8081817fd9834101803b7488c553ce .workday 16, left_ff8081817fd9834101803b7488c553ce .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文
第十四条　户外广告设施设置的审批部门在办理户外广告设施设置的审批手续时，应当自受理申请之日起五日内办结审批手续，作出书面答复；逾期未作书面答复的，视为同意。
期限余量 · 「自受理申请之日起五日内」
-/
def left_4028abcc612777930161286748712608 := remaining .day 5
theorem rule_4028abcc612777930161286748712608 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286748712608 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc612777930161286748712608 .day 4, left_4028abcc612777930161286748712608 .day 5, left_4028abcc612777930161286748712608 .day 6, left_4028abcc612777930161286748712608 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文
第十九条　对申请认定登记的技术合同，技术合同登记机构应当自收到申请之日起七日内完成审核工作；有特殊情况的，不得超过三十日。
期限余量 · 「自收到申请之日起七日内」
-/
def left_ff80818191d6169401920ac7a4d50cbe := remaining .day 7
theorem rule_ff80818191d6169401920ac7a4d50cbe (used : Nat) :
    (∃ r : Int, left_ff80818191d6169401920ac7a4d50cbe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818191d6169401920ac7a4d50cbe .day 6, left_ff80818191d6169401920ac7a4d50cbe .day 7, left_ff80818191d6169401920ac7a4d50cbe .day 8, left_ff80818191d6169401920ac7a4d50cbe .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文
第四十六条　违反本条例规定，水库、水电站、拦河闸坝等水工程的管理单位以及其他水工程设施的经营者拒不服从统一调度和指挥的，由县级以上人民政府水行政主管部门责令改正，给予警告；拒不改正的，强制执行，处一万元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016128265e7168e8 := inBand 1000000 3000000
theorem rule_4028abcc61277793016128265e7168e8 (fen : Nat) :
    fine_4028abcc61277793016128265e7168e8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016128265e7168e8 999999, fine_4028abcc61277793016128265e7168e8 1000000, fine_4028abcc61277793016128265e7168e8 3000000, fine_4028abcc61277793016128265e7168e8 3000001) =
    (false, true, true, false) := by decide

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文
第四十四条　违反本条例规定，伪造、变造、买卖、转借、串用、虚开或者擅自销毁政府非税收入票据的，由县级以上人民政府财政主管部门或者法律、法规规定的其他部门收缴并销毁违法票据、没收作案工具和违法所得，对单位处一万元以上五万元以下罚款，情节严重的，处五万元以上十万元以下的罚款；对直接负责的主管人员和其他直接责任人员处五千元以上一万元以下罚款，情节严重的，处一万元以上五万元以下的罚款，属于国家工作人员的，还应当依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818bd2739d018bdc11cd86340a := inBand 1000000 5000000
theorem rule_ff8081818bd2739d018bdc11cd86340a (fen : Nat) :
    fine_ff8081818bd2739d018bdc11cd86340a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818bd2739d018bdc11cd86340a 999999, fine_ff8081818bd2739d018bdc11cd86340a 1000000, fine_ff8081818bd2739d018bdc11cd86340a 5000000, fine_ff8081818bd2739d018bdc11cd86340a 5000001) =
    (false, true, true, false) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文
第三十五条　文物商店、文物拍卖企业应当分别自购买或者销售文物之日、文物拍卖活动结束之日起三十个工作日内，按照《中华人民共和国文物保护法实施条例》第四十三条第一款规定的内容，将所购买或者销售、拍卖文物的记录报省人民政府文物主管部门备案。
期限余量 · 「自购买或者销售文物之日、文物拍卖活动结束之日起三十个工作日内」
-/
def left_ff80818191d60d410191d9ad1b2a098a := remaining .workday 30
theorem rule_ff80818191d60d410191d9ad1b2a098a (used : Nat) :
    (∃ r : Int, left_ff80818191d60d410191d9ad1b2a098a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff80818191d60d410191d9ad1b2a098a .workday 29, left_ff80818191d60d410191d9ad1b2a098a .workday 30, left_ff80818191d60d410191d9ad1b2a098a .workday 31, left_ff80818191d60d410191d9ad1b2a098a .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第六十四条　县级以上人民政府文化和旅游主管部门应当建立旅游投诉制度，在旅游景区景点公布投诉电话，依法受理和处理旅游者的投诉。文化和旅游主管部门对旅游者的投诉，应当自接到投诉之日起五个工作日内作出受理或者不予受理的决定；不予受理的，应当书面告知投诉者不予受理的理由；经审查，属于其他有关部门处理的，应当及时移送。
文化和旅游主管部门受理的投诉，应当自受理之日起十五个工作日内作出处理决定。情况复杂的，经本部门负责人批准可以延长，但最长不得超过三十日。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_ff8081819b697220019bc4d239ac13c5 := remaining .workday 15
theorem rule_ff8081819b697220019bc4d239ac13c5 (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019bc4d239ac13c5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819b697220019bc4d239ac13c5 .workday 14, left_ff8081819b697220019bc4d239ac13c5 .workday 15, left_ff8081819b697220019bc4d239ac13c5 .workday 16, left_ff8081819b697220019bc4d239ac13c5 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文
第四十条　县级以上人民政府应当指定或者设立统一的旅游投诉受理机构，公布旅游投诉监督电话和网站等信息。
县级以上人民政府旅游投诉受理机构应当自接到投诉之日起三个工作日内作出受理或者不予受理的决定。投诉受理属于职权范围内的，应当及时进行处理；不属于职权范围内的，受理后当日内移交相关职能部门处理。不予受理的，应当及时告知投诉者不予受理的理由。
相关职能部门应当自投诉受理之日起七个工作日内作出处理决定，并反馈旅游投诉受理机构。情况复杂的，经本部门负责人批准可以延长，但最长不得超过三十日。法律另有规定的从其规定。旅游投诉受理机构应当统一将处理情况向旅游者反馈。
期限余量 · 「自投诉受理之日起七个工作日内」
-/
def left_ff8080816f3cbb3c016f4654d18928af := remaining .workday 7
theorem rule_ff8080816f3cbb3c016f4654d18928af (used : Nat) :
    (∃ r : Int, left_ff8080816f3cbb3c016f4654d18928af .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8080816f3cbb3c016f4654d18928af .workday 6, left_ff8080816f3cbb3c016f4654d18928af .workday 7, left_ff8080816f3cbb3c016f4654d18928af .workday 8, left_ff8080816f3cbb3c016f4654d18928af .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文
第八条　使用无线电频率应当取得许可的，依法向省无线电管理机构提出申请，许可的范围、条件、程序等按照国家有关规定执行。
对于符合条件的申请，省无线电管理机构在综合考虑国家安全需要和可用频率的情况下，应当自受理之日起十二个工作日内作出许可或者不予许可的决定。予以许可的，颁发无线电频率使用许可证；不予许可的，书面通知申请人并说明理由。
无线电频率使用人拟变更无线电频率使用许可证所载事项的，应当向省无线电管理机构提出申请。符合法定条件的，省无线电管理机构应当依法办理变更手续。
期限余量 · 「自受理之日起十二个工作日内」
-/
def left_ff808181844232f701853ccefe09085f := remaining .workday 12
theorem rule_ff808181844232f701853ccefe09085f (used : Nat) :
    (∃ r : Int, left_ff808181844232f701853ccefe09085f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 12 :=
  remaining_iff .workday 12 used
example : (left_ff808181844232f701853ccefe09085f .workday 11, left_ff808181844232f701853ccefe09085f .workday 12, left_ff808181844232f701853ccefe09085f .workday 13, left_ff808181844232f701853ccefe09085f .day 12) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文
第三十八条　违反本条例规定，机动车所有人、驾驶人拆除或者擅自改装机动车排气污染控制装置，造成机动车排气污染超过规定标准的，由县级以上生态环境主管部门责令改正，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff80818191d62db00191d9d364ec0a4c := inBand 50000 200000
theorem rule_ff80818191d62db00191d9d364ec0a4c (fen : Nat) :
    fine_ff80818191d62db00191d9d364ec0a4c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80818191d62db00191d9d364ec0a4c 49999, fine_ff80818191d62db00191d9d364ec0a4c 50000, fine_ff80818191d62db00191d9d364ec0a4c 200000, fine_ff80818191d62db00191d9d364ec0a4c 200001) =
    (false, true, true, false) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第三十六条　上一届村民委员会应当自新一届村民委员会产生之日起十日内，将印章、办公场所、办公用具、集体财务账目、固定资产、债权债务及其他事项，移交给新一届村民委员会。工作移交由村民选举委员会主持，乡、民族乡、镇人民政府监督。
期限余量 · 「自新一届村民委员会产生之日起十日内」
-/
def left_ff80818191d62db00191d996344f07c4 := remaining .day 10
theorem rule_ff80818191d62db00191d996344f07c4 (used : Nat) :
    (∃ r : Int, left_ff80818191d62db00191d996344f07c4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818191d62db00191d996344f07c4 .day 9, left_ff80818191d62db00191d996344f07c4 .day 10, left_ff80818191d62db00191d996344f07c4 .day 11, left_ff80818191d62db00191d996344f07c4 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文
第三十九条　违反本条例第十六条规定，在村镇广场、街道、集贸市场、车站等公共场所修建临时建筑物、构筑物和其他设施的，由乡（镇）人民政府责令限期拆除，恢复原貌；拒不改正的，可以依法申请人民法院强制执行，并可处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_4028abcc61277793016128678b672642 := inBand 10000 100000
theorem rule_4028abcc61277793016128678b672642 (fen : Nat) :
    fine_4028abcc61277793016128678b672642 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_4028abcc61277793016128678b672642 9999, fine_4028abcc61277793016128678b672642 10000, fine_4028abcc61277793016128678b672642 100000, fine_4028abcc61277793016128678b672642 100001) =
    (false, true, true, false) := by decide

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文
第四十三条　违反本条例规定，将松科植物及其制品调入防治松材线虫病的重点预防区的，由林业防治机构予以封存、没收、销毁或者责令改变用途，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80818191d62db00191d9a034dd0845 := inBand 500000 2000000
theorem rule_ff80818191d62db00191d9a034dd0845 (fen : Nat) :
    fine_ff80818191d62db00191d9a034dd0845 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80818191d62db00191d9a034dd0845 499999, fine_ff80818191d62db00191d9a034dd0845 500000, fine_ff80818191d62db00191d9a034dd0845 2000000, fine_ff80818191d62db00191d9a034dd0845 2000001) =
    (false, true, true, false) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文
第三十三条　林产品生产者对监督抽查检验结果有异议的，可以自收到检验结果之日起十五日内，向组织实施林产品质量安全监督抽查的林业主管部门或者其上级林业主管部门申请复检。受理复检申请的林业主管部门应当委托具有相应资质的其他检验检测机构进行检验，并在十五日内将复检结论告知当事人。
期限余量 · 「自收到检验结果之日起十五日内」
-/
def left_ff80818191d60d410191d99b640108b1 := remaining .day 15
theorem rule_ff80818191d60d410191d99b640108b1 (used : Nat) :
    (∃ r : Int, left_ff80818191d60d410191d99b640108b1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818191d60d410191d99b640108b1 .day 14, left_ff80818191d60d410191d99b640108b1 .day 15, left_ff80818191d60d410191d99b640108b1 .day 16, left_ff80818191d60d410191d99b640108b1 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文
第四十七条　违反本条例第十四条第二款、第十五条第二款规定，作为良种推广、销售应当审定未经审定的林木品种，或者推广、销售应当停止推广、销售的林木良种的，由县级以上人民政府林业主管部门责令停止违法行为，没收违法所得和林木种子，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081818bd27b26018bdc0dcfef3ae2 := inBand 2000000 20000000
theorem rule_ff8081818bd27b26018bdc0dcfef3ae2 (fen : Nat) :
    fine_ff8081818bd27b26018bdc0dcfef3ae2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081818bd27b26018bdc0dcfef3ae2 1999999, fine_ff8081818bd27b26018bdc0dcfef3ae2 2000000, fine_ff8081818bd27b26018bdc0dcfef3ae2 20000000, fine_ff8081818bd27b26018bdc0dcfef3ae2 20000001) =
    (false, true, true, false) := by decide

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文
第三十二条　单位和个人持有介绍信或者身份证、工作证等合法证明，可以利用档案馆已经开放的档案。档案馆不按照规定开放利用的，单位和个人可以向同级档案主管部门投诉，档案主管部门应当及时调查处理，并在接到投诉之日起十个工作日内将处理结果告知投诉人。
鼓励档案形成单位或者保管单位为社会利用档案创造条件，提供服务。
期限余量 · 「十个工作日内」
-/
def left_ff80818199e72d6e019a382cbe9d4ded := remaining .workday 10
theorem rule_ff80818199e72d6e019a382cbe9d4ded (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a382cbe9d4ded .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818199e72d6e019a382cbe9d4ded .workday 9, left_ff80818199e72d6e019a382cbe9d4ded .workday 10, left_ff80818199e72d6e019a382cbe9d4ded .workday 11, left_ff80818199e72d6e019a382cbe9d4ded .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文
第四十二条　违反本条例第二十七条第二款规定的，由县级以上人民政府林业主管部门责令停止违法行为，给予警告，对个人并处二百元以上三千元以下罚款，对单位并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818191d60d410191d9d702670b3c := inBand 1000000 5000000
theorem rule_ff80818191d60d410191d9d702670b3c (fen : Nat) :
    fine_ff80818191d60d410191d9d702670b3c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818191d60d410191d9d702670b3c 999999, fine_ff80818191d60d410191d9d702670b3c 1000000, fine_ff80818191d60d410191d9d702670b3c 5000000, fine_ff80818191d60d410191d9d702670b3c 5000001) =
    (false, true, true, false) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第四十五条　运输木材应当依法办理木材运输证件，凭证运输。
申请木材运输证件，应当提交采伐许可证或者其他合法来源证明、检疫证明和省人民政府林业主管部门规定的其他文件。县级以上人民政府林业主管部门应当自受理申请之日起三个工作日内依法作出行政许可决定。
期限余量 · 「自受理申请之日起三个工作日内」
-/
def left_4028abcc6127779301612864bb8f23a9 := remaining .workday 3
theorem rule_4028abcc6127779301612864bb8f23a9 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612864bb8f23a9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc6127779301612864bb8f23a9 .workday 2, left_4028abcc6127779301612864bb8f23a9 .workday 3, left_4028abcc6127779301612864bb8f23a9 .workday 4, left_4028abcc6127779301612864bb8f23a9 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文
第十六条　受理转让申请的林业主管部门应当自收到申请材料之日起五个工作日内，将申请转让的森林资源的基本情况，在转让的森林资源所在地及相邻乡镇，通过新闻媒体或者布告的形式予以公告，公告期不得少于三十日。
期限余量 · 「自收到申请材料之日起五个工作日内」
-/
def left_ff80818191d616940191d9a4199208f0 := remaining .workday 5
theorem rule_ff80818191d616940191d9a4199208f0 (used : Nat) :
    (∃ r : Int, left_ff80818191d616940191d9a4199208f0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818191d616940191d9a4199208f0 .workday 4, left_ff80818191d616940191d9a4199208f0 .workday 5, left_ff80818191d616940191d9a4199208f0 .workday 6, left_ff80818191d616940191d9a4199208f0 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文
第二十条　森林防火重点期内，禁止在森林防火区烧荒、烧田埂草、烧草木灰、焚烧秸秆、吸烟、烤火、野炊、焚香烧纸、燃放烟花爆竹等一切野外用火。
因造林整地、烧除疫木等特殊情况确需野外用火的，必须经县级人民政府批准。
申请野外用火的，按照下列程序办理：
（一）向县级人民政府林业主管部门提交包括用火目的、地点、面积以及防火安全措施等内容的书面用火申请。
（二）县级人民政府林业主管部门应当实地核查用火单位或者个人的防火安全措施。
（三）县级人民政府林业主管部门应当自受理之日起五个工作日内提出是否予以批准的意见，报本级人民政府决定。予以批准的，应当报上一级人民政府森林防火指挥机构备案；不予批准的，应当将不予批准的理由书面告知用火单位或者个人。
经批准野外用火的，县级人民政府林业主管部门应当书面告知所在地的乡（镇）人民政府，由所在地的乡（镇）人民政府有计划地组织实施，并派员配合县级人民政府林业主管部门到现场进行指导。
经批准野外用火的，用火单位或者个人应当指定专人负责，事先开好防火隔离带，组织扑火人员，在森林火险等级三级以下天气条件下用火；用火结束后，应当检查清理火场，确保火种彻底熄灭，严防失火。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_4028abcc612777930161285919651879 := remaining .workday 5
theorem rule_4028abcc612777930161285919651879 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285919651879 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161285919651879 .workday 4, left_4028abcc612777930161285919651879 .workday 5, left_4028abcc612777930161285919651879 .workday 6, left_4028abcc612777930161285919651879 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文
第三十三条　违反本条例第十六条规定，非法发布农业有害生物预报防治信息的，由农业农村部门责令其停止违法行为，没收违法所得；情节严重的，处五千元以上三万元以下罚款；造成他人损失的，由责任人依法赔偿。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff80818191d60d410191d9aeb89209b4 := inBand 500000 3000000
theorem rule_ff80818191d60d410191d9aeb89209b4 (fen : Nat) :
    fine_ff80818191d60d410191d9aeb89209b4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff80818191d60d410191d9aeb89209b4 499999, fine_ff80818191d60d410191d9aeb89209b4 500000, fine_ff80818191d60d410191d9aeb89209b4 3000000, fine_ff80818191d60d410191d9aeb89209b4 3000001) =
    (false, true, true, false) := by decide

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文
第五十九条　违反本条例第二十五条第一款规定，擅自进入武夷山国家公园核心保护区的，由武夷山国家公园管理机构责令改正，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff80818191d60d410191e53d5046491c := inBand 100000 1000000
theorem rule_ff80818191d60d410191e53d5046491c (fen : Nat) :
    fine_ff80818191d60d410191e53d5046491c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818191d60d410191e53d5046491c 99999, fine_ff80818191d60d410191e53d5046491c 100000, fine_ff80818191d60d410191e53d5046491c 1000000, fine_ff80818191d60d410191e53d5046491c 1000001) =
    (false, true, true, false) := by decide

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文
第五十七条　对擅自占用盲道、坡道等无障碍设施，改变无障碍设施用途的，由市政工程主管部门或者其他有关部门责令限期改正；逾期未改正的，对个人处以五百元以上一千元以下罚款；对单位处以三千元以上一万元以下罚款。造成无障碍设施毁损的，应当及时修复，并依法承担赔偿责任。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff8081818364d9f60183776a6ace2088 := inBand 300000 1000000
theorem rule_ff8081818364d9f60183776a6ace2088 (fen : Nat) :
    fine_ff8081818364d9f60183776a6ace2088 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8081818364d9f60183776a6ace2088 299999, fine_ff8081818364d9f60183776a6ace2088 300000, fine_ff8081818364d9f60183776a6ace2088 1000000, fine_ff8081818364d9f60183776a6ace2088 1000001) =
    (false, true, true, false) := by decide

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文
第二十八条　民办学校侵犯受教育者合法权益的，受教育者及其亲属有权向教育、劳动和社会保障行政部门和其他有关部门申诉。受理申诉的部门应当自接到申诉之日起三十日内作出处理决定，并书面答复申诉人。
期限余量 · 「自接到申诉之日起三十日内」
-/
def left_4028abcc61277793016127fe77583f9f := remaining .day 30
theorem rule_4028abcc61277793016127fe77583f9f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fe77583f9f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fe77583f9f .day 29, left_4028abcc61277793016127fe77583f9f .day 30, left_4028abcc61277793016127fe77583f9f .day 31, left_4028abcc61277793016127fe77583f9f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文
第二十一条　支持银行业金融机构等依法接受符合贷款业务需要的担保方式，拓展贷款抵押质押物范围，为民营经济组织提供应收账款、仓单、股权、知识产权等权利质押贷款。
县级以上人民政府及其发展改革、公安、市场监督管理等有关部门应当为民营经济组织动产和权利质押登记、估值、交易流通、信息共享等提供支持和便利。
中小民营经济组织因融资需要向国家机关、事业单位和大型企业提出应收账款确权请求的，有关国家机关、事业单位和大型企业应当自确权请求提出之日起三十日内确认债权债务关系。鼓励、支持产业链核心企业通过供应链金融平台及时确认对民营经济组织供应商的应付账款，为核心企业供应链上下游民营经济组织融资提供便利。
期限余量 · 「自确权请求提出之日起三十日内」
-/
def left_ff808181a1cf04ce01a21c366b2a44a6 := remaining .day 30
theorem rule_ff808181a1cf04ce01a21c366b2a44a6 (used : Nat) :
    (∃ r : Int, left_ff808181a1cf04ce01a21c366b2a44a6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181a1cf04ce01a21c366b2a44a6 .day 29, left_ff808181a1cf04ce01a21c366b2a44a6 .day 30, left_ff808181a1cf04ce01a21c366b2a44a6 .day 31, left_ff808181a1cf04ce01a21c366b2a44a6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文
第三十二条　违反本条例规定，未汇交所获得的气候资源探测资料的，由县级以上气象主管机构责令改正，拒不改正的，给予警告，可以并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818364d9030183776c42cb20df := inBand 1000000 3000000
theorem rule_ff8081818364d9030183776c42cb20df (fen : Nat) :
    fine_ff8081818364d9030183776c42cb20df fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818364d9030183776c42cb20df 999999, fine_ff8081818364d9030183776c42cb20df 1000000, fine_ff8081818364d9030183776c42cb20df 3000000, fine_ff8081818364d9030183776c42cb20df 3000001) =
    (false, true, true, false) := by decide

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文
第四十二条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告，可以处一万元以上二万元以下的罚款；情节严重的，可以处二万元以上五万元以下的罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任：
（一）擅自向社会发布灾害性天气警报、气象灾害预警信息的；
（二）广播、电视、报纸、通信等单位未按照要求播发或者刊登灾害性天气警报和气象灾害预警信息的；
（三）传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def fine_ff8081818364da140183776ca66a3d78 := inBand 1000000 2000000
theorem rule_ff8081818364da140183776ca66a3d78 (fen : Nat) :
    fine_ff8081818364da140183776ca66a3d78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff8081818364da140183776ca66a3d78 999999, fine_ff8081818364da140183776ca66a3d78 1000000, fine_ff8081818364da140183776ca66a3d78 2000000, fine_ff8081818364da140183776ca66a3d78 2000001) =
    (false, true, true, false) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文
第十七条　渔业主管部门应当自收到申请之日起二十日内作出许可或者不许可的决定。对不予许可的，应当说明理由，并告知申请人有申请复议和提起诉讼的权利。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff80818191d616940191d9aad5d40964 := remaining .day 20
theorem rule_ff80818191d616940191d9aad5d40964 (used : Nat) :
    (∃ r : Int, left_ff80818191d616940191d9aad5d40964 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818191d616940191d9aad5d40964 .day 19, left_ff80818191d616940191d9aad5d40964 .day 20, left_ff80818191d616940191d9aad5d40964 .day 21, left_ff80818191d616940191d9aad5d40964 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第二十六条　在水利工程管理范围内兴建其他建设项目，其建设方案应当经有管辖权的水行政主管部门同意。水行政主管部门应当自受理建设方案申请之日起二十日内，作出同意或者不同意建设的书面决定。
项目建设过程中，建设单位应当接受水行政主管部门的监督；工程竣工后，有管辖权的水行政主管部门应当参加验收。
期限余量 · 「自受理建设方案申请之日起二十日内」
-/
def left_ff80818191d616940191d9ab32ba0965 := remaining .day 20
theorem rule_ff80818191d616940191d9ab32ba0965 (used : Nat) :
    (∃ r : Int, left_ff80818191d616940191d9ab32ba0965 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818191d616940191d9ab32ba0965 .day 19, left_ff80818191d616940191d9ab32ba0965 .day 20, left_ff80818191d616940191d9ab32ba0965 .day 21, left_ff80818191d616940191d9ab32ba0965 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文
第二十八条　违反本条例第二十条第一款规定，个人使用竹筏、橡皮艇、皮划艇、摩托艇、舢板、桨板、帆板、水上自行车、脚踏船、水上气球等工具进行水上休闲娱乐活动超越划定水域范围的，由县级以上人民政府确定的部门责令改正；拒不改正的，对违法行为人处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819e48b493019eca441e743feb := inBand 20000 200000
theorem rule_ff8081819e48b493019eca441e743feb (fen : Nat) :
    fine_ff8081819e48b493019eca441e743feb fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819e48b493019eca441e743feb 19999, fine_ff8081819e48b493019eca441e743feb 20000, fine_ff8081819e48b493019eca441e743feb 200000, fine_ff8081819e48b493019eca441e743feb 200001) =
    (false, true, true, false) := by decide

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文
第二十一条　县级以上人民政府应当自水功能区划批准之日起二十日内将其向社会公布。县级以上人民政府水行政主管部门应当在水功能区设立地理界标和警示标志。任何单位和个人不得破坏、擅自移动水功能区标志。废弃的水功能区标志，县级以上人民政府水行政主管部门应当及时拆除。
水功能区划不得擅自变更。社会经济条件和水资源开发利用条件发生重大变化，需要对水功能区划进行调整时，应当按照制定程序报批、备案，并向社会公布。
期限余量 · 「自水功能区划批准之日起二十日内」
-/
def left_ff8081818bd2739d018bdc1136eb3402 := remaining .day 20
theorem rule_ff8081818bd2739d018bdc1136eb3402 (used : Nat) :
    (∃ r : Int, left_ff8081818bd2739d018bdc1136eb3402 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818bd2739d018bdc1136eb3402 .day 19, left_ff8081818bd2739d018bdc1136eb3402 .day 20, left_ff8081818bd2739d018bdc1136eb3402 .day 21, left_ff8081818bd2739d018bdc1136eb3402 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文
第五十八条　违反本条例规定，港口经营人装载超过最大营运总质量的集装箱，或者超出船舶和车辆载货定额装载货物的，责令改正，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818bd266a3018bdc0fd4163de9 := inBand 1000000 3000000
theorem rule_ff8081818bd266a3018bdc0fd4163de9 (fen : Nat) :
    fine_ff8081818bd266a3018bdc0fd4163de9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818bd266a3018bdc0fd4163de9 999999, fine_ff8081818bd266a3018bdc0fd4163de9 1000000, fine_ff8081818bd266a3018bdc0fd4163de9 3000000, fine_ff8081818bd266a3018bdc0fd4163de9 3000001) =
    (false, true, true, false) := by decide

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文
第二十条　违反本条例规定，运行维护机构、生态环境监测机构实施篡改、伪造监测数据或者干扰自动监测设备行为的，由生态环境主管部门责令改正，没收违法所得，处五万元以上五十万元以下罚款；对直接负责的主管人员和其他直接责任人员给予警告，并处一万元以上十万元以下罚款，有关责任人员五年内不得从事自动监测设备运行维护、生态环境监测服务工作。依法应当吊销资质认定证书的，由市场监督管理等资质认定部门予以吊销。
违反本条例规定，单位或者个人指使运行维护机构、生态环境监测机构实施篡改、伪造监测数据或者干扰自动监测设备行为的，由生态环境主管部门责令改正，处五万元以上五十万元以下罚款；对单位直接负责的主管人员和其他直接责任人员给予警告，并处一万元以上十万元以下罚款。
违反本条例规定，运行维护机构未按照规定保存原始监测记录、未保证自动监测设备正常运行，对造成的环境污染和生态破坏负有责任的，或者拒不配合生态环境主管部门监督检查、在接受监督检查时弄虚作假的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff808181927f0e7b01960f2a513731ec := inBand 2000000 20000000
theorem rule_ff808181927f0e7b01960f2a513731ec (fen : Nat) :
    fine_ff808181927f0e7b01960f2a513731ec fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181927f0e7b01960f2a513731ec 1999999, fine_ff808181927f0e7b01960f2a513731ec 2000000, fine_ff808181927f0e7b01960f2a513731ec 20000000, fine_ff808181927f0e7b01960f2a513731ec 20000001) =
    (false, true, true, false) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文
第四十九条　违反本条例规定，有下列行为之一的，责令其停止违法行为，赔偿损失或者采取补救措施，并可按下列规定予以处罚：
（一）损毁堤防、护岸、闸坝等水工程及其设施和防汛、水文监测以及通信、照明等设施，情节较轻的，处以二百元以上五百元以下罚款，后果严重的，按经济损失的三倍至五倍处以罚款，但最高不得超过五万元；
（二）非管理人员操作河道上的涵闸闸门的，处以二百元以下罚款，造成经济损失的，按经济损失的一倍至三倍处以罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff80818191d62db001920ad7799d24ce := inBand 20000 50000
theorem rule_ff80818191d62db001920ad7799d24ce (fen : Nat) :
    fine_ff80818191d62db001920ad7799d24ce fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff80818191d62db001920ad7799d24ce 19999, fine_ff80818191d62db001920ad7799d24ce 20000, fine_ff80818191d62db001920ad7799d24ce 50000, fine_ff80818191d62db001920ad7799d24ce 50001) =
    (false, true, true, false) := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第二十二条　有许可权的人民政府水行政主管部门，应当自收到采砂申请书等材料之日起五日内，对申请材料进行审查，并作出是否受理的决定。对申请材料不齐全或者不符合法定形式的，一次告知申请人应当补正的全部内容；申请人应当自收到补正通知之日起十五日内补正。
期限余量 · 「自收到补正通知之日起十五日内」
-/
def left_ff8081819b697249019bc4cdbb9035a0 := remaining .day 15
theorem rule_ff8081819b697249019bc4cdbb9035a0 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019bc4cdbb9035a0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819b697249019bc4cdbb9035a0 .day 14, left_ff8081819b697249019bc4cdbb9035a0 .day 15, left_ff8081819b697249019bc4cdbb9035a0 .day 16, left_ff8081819b697249019bc4cdbb9035a0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文
第三十四条　法律援助人员应当自法律援助案件办结后三十日内，向法律援助机构提交有关的法律文书副本和结案报告等材料。
法律援助机构应当自收到前款规定的材料之日起三十日内进行审查。经审查发现不符合规定的，应当通知法律援助人员及时进行补正。
期限余量 · 「自收到前款规定的材料之日起三十日内」
-/
def left_ff8081818bd266a3018bdc0b516f3db3 := remaining .day 30
theorem rule_ff8081818bd266a3018bdc0b516f3db3 (used : Nat) :
    (∃ r : Int, left_ff8081818bd266a3018bdc0b516f3db3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818bd266a3018bdc0b516f3db3 .day 29, left_ff8081818bd266a3018bdc0b516f3db3 .day 30, left_ff8081818bd266a3018bdc0b516f3db3 .day 31, left_ff8081818bd266a3018bdc0b516f3db3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文
第二十六条　使用财政资金的测绘项目和涉及测绘的其他使用财政资金的项目，有关部门在批准立项前应当书面征求本级人民政府自然资源主管部门的意见，自然资源主管部门应当自收到征求意见材料之日起十日内反馈意见。有适宜测绘成果的，应当充分利用已有的测绘成果，避免重复测绘。
使用财政资金的测绘项目和涉及测绘的其他使用财政资金的项目完成后，有关部门应当及时向本级人民政府自然资源主管部门共享测绘成果。
期限余量 · 「自然资源主管部门应当自收到征求意见材料之日起十日内」
-/
def left_ff8081818d736dae018dee65762a3d13 := remaining .day 10
theorem rule_ff8081818d736dae018dee65762a3d13 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018dee65762a3d13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818d736dae018dee65762a3d13 .day 9, left_ff8081818d736dae018dee65762a3d13 .day 10, left_ff8081818d736dae018dee65762a3d13 .day 11, left_ff8081818d736dae018dee65762a3d13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文
第七十条　消防救援机构应当在临时查封期限内，对临时查封的危险部位或者场所进行检查。检查确认火灾隐患已消除的，应当作出解除临时查封的决定。
火灾隐患消除后，当事人可以向作出临时查封决定的消防救援机构申请解除临时查封。消防救援机构应当自收到申请之日起三个工作日内进行检查，自检查之日起三个工作日内作出是否解除临时查封的决定，并送达当事人。
期限余量 · 「自收到申请之日起三个工作日内」
-/
def left_ff80818191d6169401920ac966740cd3 := remaining .workday 3
theorem rule_ff80818191d6169401920ac966740cd3 (used : Nat) :
    (∃ r : Int, left_ff80818191d6169401920ac966740cd3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80818191d6169401920ac966740cd3 .workday 2, left_ff80818191d6169401920ac966740cd3 .workday 3, left_ff80818191d6169401920ac966740cd3 .workday 4, left_ff80818191d6169401920ac966740cd3 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文
第十七条　涉案物品价格鉴证机构应当自接受委托之日起七个工作日内，作出补充鉴证或者复核结论，出具鉴证或者复核结论书。双方另有约定的除外。
负责复核的涉案物品价格鉴证机构，应当将复核结论书抄送原涉案物品价格鉴证机构。
期限余量 · 「自接受委托之日起七个工作日内」
-/
def left_ff80818191d6169401920ac92bc90ccf := remaining .workday 7
theorem rule_ff80818191d6169401920ac92bc90ccf (used : Nat) :
    (∃ r : Int, left_ff80818191d6169401920ac92bc90ccf .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818191d6169401920ac92bc90ccf .workday 6, left_ff80818191d6169401920ac92bc90ccf .workday 7, left_ff80818191d6169401920ac92bc90ccf .workday 8, left_ff80818191d6169401920ac92bc90ccf .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文
第二十二条　具备下列条件的，县级以上人民政府渔业主管部门应当自受理捕捞申请之日起十个工作日内，批准发放捕捞许可证：
（一）有渔业船舶检验证书；
（二）有渔业船舶登记证书；
（三）符合国务院渔业主管部门规定的其他条件。
县级以上人民政府渔业主管部门批准发放的捕捞许可证，应当与上级人民政府渔业主管部门下达的捕捞限额指标相适应。
期限余量 · 「自受理捕捞申请之日起十个工作日内」
-/
def left_ff8081818364da1401837770fbec3da5 := remaining .workday 10
theorem rule_ff8081818364da1401837770fbec3da5 (used : Nat) :
    (∃ r : Int, left_ff8081818364da1401837770fbec3da5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818364da1401837770fbec3da5 .workday 9, left_ff8081818364da1401837770fbec3da5 .workday 10, left_ff8081818364da1401837770fbec3da5 .workday 11, left_ff8081818364da1401837770fbec3da5 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文
第四十四条　违反本条例规定，损毁、涂改、擅自移动、破坏湖泊保护标志的，由县级以上人民政府湖泊保护主管部门责令停止违法行为，限期恢复原状，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80818191d60d4101920ad794f93bfe := inBand 100000 500000
theorem rule_ff80818191d60d4101920ad794f93bfe (fen : Nat) :
    fine_ff80818191d60d4101920ad794f93bfe fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818191d60d4101920ad794f93bfe 99999, fine_ff80818191d60d4101920ad794f93bfe 100000, fine_ff80818191d60d4101920ad794f93bfe 500000, fine_ff80818191d60d4101920ad794f93bfe 500001) =
    (false, true, true, false) := by decide

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文
第十八条　申请建立省级、设区的市级或者县级湿地自然保护区的，应当组织专家对建立湿地自然保护区的必要性和可行性进行论证，并按规定提交下列材料：
（一）建立湿地自然保护区的申报书；
（二）拟建湿地自然保护区的总体规划；
（三）拟建湿地自然保护区的科学考察报告；
（四）拟建湿地自然保护区土地权属证明材料；
（五）拟建湿地自然保护区管理机构及技术、管理人员配置情况等说明材料；
（六）法律、法规、规章规定的其他材料。
省人民政府生态环境主管部门自收到申报材料之日起十个工作日内，完成申报材料的审查。对申报材料不完备的，应当及时要求申请单位补充申报材料；对不符合评审条件的，应当退回申请单位并说明理由。
期限余量 · 「自收到申报材料之日起十个工作日内」
-/
def left_ff80818191d62db00191d9a4a4c8087d := remaining .workday 10
theorem rule_ff80818191d62db00191d9a4a4c8087d (used : Nat) :
    (∃ r : Int, left_ff80818191d62db00191d9a4a4c8087d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818191d62db00191d9a4a4c8087d .workday 9, left_ff80818191d62db00191d9a4a4c8087d .workday 10, left_ff80818191d62db00191d9a4a4c8087d .workday 11, left_ff80818191d62db00191d9a4a4c8087d .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文
第十七条　查处违反烟草专卖法律、法规的案件，烟草专卖主管部门调查取证应当自批准立案之日起三十日内终结，案情重大、复杂需要延长调查取证期限的，应当经本烟草专卖主管部门负责人批准，并书面告知当事人。
期限余量 · 「自批准立案之日起三十日内」
-/
def left_ff808181922891870192796cfcd31063 := remaining .day 30
theorem rule_ff808181922891870192796cfcd31063 (used : Nat) :
    (∃ r : Int, left_ff808181922891870192796cfcd31063 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181922891870192796cfcd31063 .day 29, left_ff808181922891870192796cfcd31063 .day 30, left_ff808181922891870192796cfcd31063 .day 31, left_ff808181922891870192796cfcd31063 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文
第四十二条　违反本条例第十九条第二款规定，不及时清理宠物粪便的，由城市市容环境卫生主管部门责令改正；拒不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff808181927f09310194a1a8934f455c := inBand 20000 50000
theorem rule_ff808181927f09310194a1a8934f455c (fen : Nat) :
    fine_ff808181927f09310194a1a8934f455c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808181927f09310194a1a8934f455c 19999, fine_ff808181927f09310194a1a8934f455c 20000, fine_ff808181927f09310194a1a8934f455c 50000, fine_ff808181927f09310194a1a8934f455c 50001) =
    (false, true, true, false) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第五十六条　县级以上人民政府房地产主管部门应当建立物业管理投诉受理制度，对业主、业主委员会、物业使用人和物业服务企业在物业管理活动中的投诉，应当自受理之日起十五日内进行调查、处理，并将调查或者处理结果答复投诉人；属于其他部门、单位职责的，应当及时转交有关部门或者单位并告知投诉人。
期限余量 · 「自受理之日起十五日内」
-/
def left_ff8081819b697220019bc4daf9611464 := remaining .day 15
theorem rule_ff8081819b697220019bc4daf9611464 (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019bc4daf9611464 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819b697220019bc4daf9611464 .day 14, left_ff8081819b697220019bc4daf9611464 .day 15, left_ff8081819b697220019bc4daf9611464 .day 16, left_ff8081819b697220019bc4daf9611464 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第三十七条　电梯有下列情形之一的，使用管理人应当自符合情形之日起三十日内，委托电梯制造单位或者特种设备检验、检测机构实施安全评估：
（一）自首次办理使用登记之日起满十五年或者安全评估后继续使用满五年的；
（二）发生一般事故以上的。
电梯制造单位或者特种设备检验、检测机构应当对其安全评估结论负责。安全评估结论可以作为电梯修理、改造、更新经费申请的依据。
期限余量 · 「自符合情形之日起三十日内」
-/
def left_ff80818191d62db00191d9acb03608ef := remaining .day 30
theorem rule_ff80818191d62db00191d9acb03608ef (used : Nat) :
    (∃ r : Int, left_ff80818191d62db00191d9acb03608ef .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818191d62db00191d9acb03608ef .day 29, left_ff80818191d62db00191d9acb03608ef .day 30, left_ff80818191d62db00191d9acb03608ef .day 31, left_ff80818191d62db00191d9acb03608ef .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文
第二十四条　血站应当征得献血者自愿同意后，方可对其采血，并提供安全、卫生、便利的献血环境。血站采集血液时应当遵守下列规定：
（一）告知献血者自愿献血的原则、献血的种类、数量、献血流程、注意事项以及献血者享有的权利。
（二）对献血者每人次采全血或者单采血小板等血液成分的采集量和间隔期，应当遵守国家规定。
（三）按照国务院卫生健康主管部门制定的献血者健康检查标准为献血者免费进行必要的健康检查；对身体状况不符合献血条件的献血者，向其说明情况，不得采血。
（四）采血应当由具有采血资格的医务人员进行，并严格执行有关操作规程和制度，一次性采血器材用后必须销毁。
（五）在采血后向献血者发放无偿献血证；根据实际情况给予献血者误餐、交通等适当补贴，向献血者发放献血纪念品。
（六）在献血后经检测血液不合格的，血站应当自采集血液之日起十个工作日内将检测结果告知献血者。
（七）对献血者个人信息予以保护。
（八）国家和本省的其他有关规定。
对违反前款规定的行为，可以向县级以上人民政府卫生健康主管部门投诉举报。
期限余量 · 「自采集血液之日起十个工作日内」
-/
def left_ff808181922894c501922d75a2850c03 := remaining .workday 10
theorem rule_ff808181922894c501922d75a2850c03 (used : Nat) :
    (∃ r : Int, left_ff808181922894c501922d75a2850c03 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181922894c501922d75a2850c03 .workday 9, left_ff808181922894c501922d75a2850c03 .workday 10, left_ff808181922894c501922d75a2850c03 .workday 11, left_ff808181922894c501922d75a2850c03 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文
第六十七条　违反本条例第五十四条第一款规定，在城市市区噪声敏感建筑物集中区域内，夜间或者午间进行产生环境噪声污染作业的，由环保部门责令限期改正，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_4028abcc6127779301612853c2c91356 := inBand 500000 2000000
theorem rule_4028abcc6127779301612853c2c91356 (fen : Nat) :
    fine_4028abcc6127779301612853c2c91356 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc6127779301612853c2c91356 499999, fine_4028abcc6127779301612853c2c91356 500000, fine_4028abcc6127779301612853c2c91356 2000000, fine_4028abcc6127779301612853c2c91356 2000001) =
    (false, true, true, false) := by decide

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文
第六十三条　违反本条例第三十条规定，生活垃圾分类投放管理责任人未履行责任的，由设区的市、县（市、区）人民政府生活垃圾管理部门责令改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081817d7e729d017d7f3e58e50333 := inBand 50000 500000
theorem rule_ff8081817d7e729d017d7f3e58e50333 (fen : Nat) :
    fine_ff8081817d7e729d017d7f3e58e50333 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081817d7e729d017d7f3e58e50333 49999, fine_ff8081817d7e729d017d7f3e58e50333 50000, fine_ff8081817d7e729d017d7f3e58e50333 500000, fine_ff8081817d7e729d017d7f3e58e50333 500001) =
    (false, true, true, false) := by decide

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文
第四十二条　电信服务应当接受公众的监督。电信业务经营者提供的电信服务达不到国家规定的电信服务标准或者其公布的企业标准的，或者电信用户对交纳电信费用持有异议的，电信用户有权向电信业务经营者投诉。
电信业务经营者应当公布投诉电话，设立电信服务投诉机构或者指定专人受理电信用户投诉，自收到电信用户投诉之日起十五日内作出处理决定并告知投诉者。
电信业务经营者拒不处理或者电信用户对处理结果不满意的，电信用户有权向省通信管理机构申诉。省通信管理机构应当自收到申诉之日起五个工作日内作出是否受理的决定，并通知申诉人。对决定受理的，应当自收到申诉之日起三十日作出处理并将结果告知申诉人；对不予受理的，应当说明理由。
电信用户认为电信业务经营者违反电信监督管理有关规定侵害其合法权益的，可以向省通信管理机构举报。省通信管理机构应当自收到举报材料之日起十五日内审查决定是否受理。对决定受理的，应当自收到举报之日起六十日内作出答复，六十日内无法作出答复的，经负责人批准可以延长三十日；对不予受理的，应当书面告知并说明理由，十五日内未告知的视为受理。
期限余量 · 「自收到举报之日起六十日内」
-/
def left_ff8081818bd27b26018bdc0772b63aa0 := remaining .day 60
theorem rule_ff8081818bd27b26018bdc0772b63aa0 (used : Nat) :
    (∃ r : Int, left_ff8081818bd27b26018bdc0772b63aa0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818bd27b26018bdc0772b63aa0 .day 59, left_ff8081818bd27b26018bdc0772b63aa0 .day 60, left_ff8081818bd27b26018bdc0772b63aa0 .day 61, left_ff8081818bd27b26018bdc0772b63aa0 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd44f06946a1f
原文
第二十四条　违反本条例第十九条第一款规定的，由县级以上人民政府消防救援机构责令改正；拒不改正的，处三百元以上二千元以下罚款。
罚款区间 · 「三百元以上二千元以下罚款」
-/
def fine_ff8081819b697220019bd44f06946a1f := inBand 30000 200000
theorem rule_ff8081819b697220019bd44f06946a1f (fen : Nat) :
    fine_ff8081819b697220019bd44f06946a1f fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 170000 :=
  offset_iff 30000 200000 fen (by decide)
example : (fine_ff8081819b697220019bd44f06946a1f 29999, fine_ff8081819b697220019bd44f06946a1f 30000, fine_ff8081819b697220019bd44f06946a1f 200000, fine_ff8081819b697220019bd44f06946a1f 200001) =
    (false, true, true, false) := by decide

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文
第四十条　申请司法确认调解协议，由双方当事人依照人民调解法等法律，自调解协议生效之日起三十日内，共同向调解组织所在地基层人民法院提出。
鼓励基层人民法院与人民调解委员会联合开辟司法确认快速通道，便利当事人依法申请司法确认。
期限余量 · 「自调解协议生效之日起三十日内」
-/
def left_ff8081817dc68a44017ddb01c44922ce := remaining .day 30
theorem rule_ff8081817dc68a44017ddb01c44922ce (used : Nat) :
    (∃ r : Int, left_ff8081817dc68a44017ddb01c44922ce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817dc68a44017ddb01c44922ce .day 29, left_ff8081817dc68a44017ddb01c44922ce .day 30, left_ff8081817dc68a44017ddb01c44922ce .day 31, left_ff8081817dc68a44017ddb01c44922ce .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文
第四十一条　地质矿产主管部门应当自收到申请之日起二十八个工作日内，作出准予登记或者不予登记的书面决定，并通知申请人。
准予登记的，申请人应当自收到通知之日起三十日内，按照国家规定缴纳采矿权使用费、国家出资勘查形成的采矿权价款，领取采矿许可证，成为采矿权人。不予登记的，地质矿产主管部门应当说明理由。
期限余量 · 「自收到申请之日起二十八个工作日内」
-/
def left_4028abcc61277793016127ef13e72ee7 := remaining .workday 28
theorem rule_4028abcc61277793016127ef13e72ee7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ef13e72ee7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 28 :=
  remaining_iff .workday 28 used
example : (left_4028abcc61277793016127ef13e72ee7 .workday 27, left_4028abcc61277793016127ef13e72ee7 .workday 28, left_4028abcc61277793016127ef13e72ee7 .workday 29, left_4028abcc61277793016127ef13e72ee7 .day 28) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162f104ccfb3b75
原文
第四十三条　对依法可以提前解除强制隔离戒毒或者需要延长强制隔离戒毒期限的，由强制隔离戒毒场所提出意见，报原决定公安机关批准。原决定公安机关应当自接到报告之日起七日内作出是否批准的决定；作出不批准或者变更决定的，应当书面说明原因。
期限余量 · 「自接到报告之日起七日内」
-/
def left_2c90e5bb6200722a0162f104ccfb3b75 := remaining .day 7
theorem rule_2c90e5bb6200722a0162f104ccfb3b75 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6200722a0162f104ccfb3b75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_2c90e5bb6200722a0162f104ccfb3b75 .day 6, left_2c90e5bb6200722a0162f104ccfb3b75 .day 7, left_2c90e5bb6200722a0162f104ccfb3b75 .day 8, left_2c90e5bb6200722a0162f104ccfb3b75 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文
第二十五条　税务机关在税费征管过程中，按照国家和省有关规定需要有关部门、单位提出鉴定、认定、复核意见的，有关部门、单位应当予以协助，并在十五个工作日内出具鉴定、认定、复核意见，国家和省另有规定的除外。
期限余量 · 「十五个工作日内」
-/
def left_ff80818199e72aa4019a32d6db084433 := remaining .workday 15
theorem rule_ff80818199e72aa4019a32d6db084433 (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a32d6db084433 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818199e72aa4019a32d6db084433 .workday 14, left_ff80818199e72aa4019a32d6db084433 .workday 15, left_ff80818199e72aa4019a32d6db084433 .workday 16, left_ff80818199e72aa4019a32d6db084433 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文
第八十一条　省人民代表大会及其常务委员会制定或者批准的地方性法规，由省人民代表大会常务委员会办事机构在法规公布后的三十日内报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「三十日内」
-/
def left_ff808181927f0e7b01960f19f7e73062 := remaining .day 30
theorem rule_ff808181927f0e7b01960f19f7e73062 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01960f19f7e73062 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b01960f19f7e73062 .day 29, left_ff808181927f0e7b01960f19f7e73062 .day 30, left_ff808181927f0e7b01960f19f7e73062 .day 31, left_ff808181927f0e7b01960f19f7e73062 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文
第十三条　统计调查对象应当自批准设立、迁入、变更之日起三十日内，到所在地的县级以上人民政府统计机构领取统计报表，并按照统计制度规定报送统计资料。
期限余量 · 「自批准设立、迁入、变更之日起三十日内」
-/
def left_ff80818199e72d6e019a2f8ea4bc26ee := remaining .day 30
theorem rule_ff80818199e72d6e019a2f8ea4bc26ee (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a2f8ea4bc26ee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72d6e019a2f8ea4bc26ee .day 29, left_ff80818199e72d6e019a2f8ea4bc26ee .day 30, left_ff80818199e72d6e019a2f8ea4bc26ee .day 31, left_ff80818199e72d6e019a2f8ea4bc26ee .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文
第四十三条　劳动保障行政部门应当自受理职业资格证书申请之日起二十个工作日内作出是否核发的决定。对考核鉴定成绩合格的，应当自作出决定之日起十个工作日内核发国家统一的职业资格证书；对考核鉴定成绩不合格的，不予核发职业资格证书，并说明理由，告知其享有依法申请行政复议或者提起行政诉讼的权利。
期限余量 · 「自作出决定之日起十个工作日内」
-/
def left_4028abcc61277793016128266c2968f5 := remaining .workday 10
theorem rule_4028abcc61277793016128266c2968f5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128266c2968f5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016128266c2968f5 .workday 9, left_4028abcc61277793016128266c2968f5 .workday 10, left_4028abcc61277793016128266c2968f5 .workday 11, left_4028abcc61277793016128266c2968f5 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文
第十三条　实行股份合作制的企业，应当向工商行政管理机关办理登记手续，并在领取营业执照之日起三十日内向当地税务机关办理税务登记。
登记机关应当在营业执照中的企业性质栏内注明"股份合作"字样。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016128701be42e38 := remaining .day 30
theorem rule_4028abcc61277793016128701be42e38 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128701be42e38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128701be42e38 .day 29, left_4028abcc61277793016128701be42e38 .day 30, left_4028abcc61277793016128701be42e38 .day 31, left_4028abcc61277793016128701be42e38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文
第三十一条　违反本条例的规定，有关单位和个人在封洲禁牧区放牧的，由乡镇人民政府责令改正。拒不改正的，对单位处以二千元以上一万元以下罚款；对个人处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff80818191d60d410191d9adc8b70996 := inBand 10000 50000
theorem rule_ff80818191d60d410191d9adc8b70996 (fen : Nat) :
    fine_ff80818191d60d410191d9adc8b70996 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff80818191d60d410191d9adc8b70996 9999, fine_ff80818191d60d410191d9adc8b70996 10000, fine_ff80818191d60d410191d9adc8b70996 50000, fine_ff80818191d60d410191d9adc8b70996 50001) =
    (false, true, true, false) := by decide

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文
第二十六条　行政执法监督机构作出处理结果之前，可以要求有关行政执法机关作出情况说明；行政执法机关应当予以配合，并在七个工作日内说明情况，行政执法监督机构应当自收到说明情况之日起十五日内予以处理。
行政执法机关对行政执法监督机构作出的处理结果有异议的，可以向其提出并说明理由，行政执法监督机构应当及时处理。
期限余量 · 「自收到说明情况之日起十五日内」
-/
def left_ff808181a144173201a186e86e727b57 := remaining .day 15
theorem rule_ff808181a144173201a186e86e727b57 (used : Nat) :
    (∃ r : Int, left_ff808181a144173201a186e86e727b57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181a144173201a186e86e727b57 .day 14, left_ff808181a144173201a186e86e727b57 .day 15, left_ff808181a144173201a186e86e727b57 .day 16, left_ff808181a144173201a186e86e727b57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文
第三十三条　违反本条例第十六条第一款、第十七条规定之一的，责令停止检验，限期整改，可并处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff80818191d60d410191d9d3c4a30b0e := inBand 10000 100000
theorem rule_ff80818191d60d410191d9d3c4a30b0e (fen : Nat) :
    fine_ff80818191d60d410191d9d3c4a30b0e fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff80818191d60d410191d9d3c4a30b0e 9999, fine_ff80818191d60d410191d9d3c4a30b0e 10000, fine_ff80818191d60d410191d9d3c4a30b0e 100000, fine_ff80818191d60d410191d9d3c4a30b0e 100001) =
    (false, true, true, false) := by decide

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文
第十九条　财政监督检查工作结束前，检查组应当就检查工作的基本情况、被监督对象存在的问题及相关证据材料等事项书面征求被监督对象的意见。被监督对象应当自收到书面征求意见之日起十个工作日内，提出书面意见或者说明；在规定期限内未提出书面意见或者说明的，视为无异议。
被监督对象在前款规定的期限内提出书面意见或者说明的，财政监督检查人员应当核实后答复被监督对象。
期限余量 · 「自收到书面征求意见之日起十个工作日内」
-/
def left_ff80818191d62db00191d993d61f0799 := remaining .workday 10
theorem rule_ff80818191d62db00191d993d61f0799 (used : Nat) :
    (∃ r : Int, left_ff80818191d62db00191d993d61f0799 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818191d62db00191d993d61f0799 .workday 9, left_ff80818191d62db00191d993d61f0799 .workday 10, left_ff80818191d62db00191d993d61f0799 .workday 11, left_ff80818191d62db00191d993d61f0799 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文
第二十六条　资源综合利用主管部门应当自收到申请之日起二十个工作日内认定完毕；特殊情况下，经本行政机关负责人批准，可适当延长，但延长时间不得超过十个工作日。
经认定，符合条件的发给认定证书；不符合条件的，应当及时通知并说明理由。
期限余量 · 「自收到申请之日起二十个工作日内」
-/
def left_4028abcc612777930161286d2a322b88 := remaining .workday 20
theorem rule_4028abcc612777930161286d2a322b88 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286d2a322b88 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc612777930161286d2a322b88 .workday 19, left_4028abcc612777930161286d2a322b88 .workday 20, left_4028abcc612777930161286d2a322b88 .workday 21, left_4028abcc612777930161286d2a322b88 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文
第三十条　违反本条例第十四条、第十六条第二款规定，且防洪法未作规定的，由水行政主管部门责令停止违法行为，采取补救措施，赔偿损失，处一万元以上五万元以下罚款；违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818191d62db001920ad73dd024c7 := inBand 1000000 5000000
theorem rule_ff80818191d62db001920ad73dd024c7 (fen : Nat) :
    fine_ff80818191d62db001920ad73dd024c7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818191d62db001920ad73dd024c7 999999, fine_ff80818191d62db001920ad73dd024c7 1000000, fine_ff80818191d62db001920ad73dd024c7 5000000, fine_ff80818191d62db001920ad73dd024c7 5000001) =
    (false, true, true, false) := by decide

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文
第十九条　申请城市公共汽（电）车客运经营许可的，应当具备下列条件，并向市、县道路运输管理机构提交相应材料：
（一）有企业法人营业执照；
（二）有符合国家标准和规定的车辆；
（三）有与其经营业务相适应的驾驶员、乘务员和其他从业人员；
（四）有客运服务、安全生产管理和从业人员安全操作规程等方面的制度;
（五）法律、法规规定的其他条件。
市、县道路运输管理机构应当自受理申请之日起二十日内审查完毕，作出许可或者不予许可的决定。予以许可的，向申请人颁发道路运输经营许可证，并向申请人投入运输的车辆配发车辆营运证；不予许可的，应当书面通知申请人并说明理由。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_4028abcc612777930161288c164f42b3 := remaining .day 20
theorem rule_4028abcc612777930161288c164f42b3 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288c164f42b3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161288c164f42b3 .day 19, left_4028abcc612777930161288c164f42b3 .day 20, left_4028abcc612777930161288c164f42b3 .day 21, left_4028abcc612777930161288c164f42b3 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文
第三十条　违反本条例规定，未经省人民政府卫生主管部门备案，擅自接受遗体的，由县级以上人民政府卫生主管部门责令停止违法行为，处以二十万元以上三十万元以下罚款。
罚款区间 · 「二十万元以上三十万元以下罚款」
-/
def fine_4028abcc6127779301612803e5eb4586 := inBand 20000000 30000000
theorem rule_4028abcc6127779301612803e5eb4586 (fen : Nat) :
    fine_4028abcc6127779301612803e5eb4586 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 10000000 :=
  offset_iff 20000000 30000000 fen (by decide)
example : (fine_4028abcc6127779301612803e5eb4586 19999999, fine_4028abcc6127779301612803e5eb4586 20000000, fine_4028abcc6127779301612803e5eb4586 30000000, fine_4028abcc6127779301612803e5eb4586 30000001) =
    (false, true, true, false) := by decide

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文
第十七条　新建居民住宅区、新设立的单位，由产权所有者或者管理者告知所在地邮政企业通邮。邮政企业应当自告知之日起七日内安排投递；对尚未具备通邮条件的，邮政企业应当将邮件投递至与产权所有者或者管理者商定的已通邮的邮件代收点或者信报箱。
用户变更名称、投递地址的，应当在变更的十日前书面告知邮政企业。
期限余量 · 「自告知之日起七日内」
-/
def left_ff80818191d62db001920ad84c1224e2 := remaining .day 7
theorem rule_ff80818191d62db001920ad84c1224e2 (used : Nat) :
    (∃ r : Int, left_ff80818191d62db001920ad84c1224e2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818191d62db001920ad84c1224e2 .day 6, left_ff80818191d62db001920ad84c1224e2 .day 7, left_ff80818191d62db001920ad84c1224e2 .day 8, left_ff80818191d62db001920ad84c1224e2 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省鄱阳湖流域总磷污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce85d9b1b6287
原文
第二十六条　违反本条例第十五条第二款规定，列入重点排污单位的涉磷工业企业、规模化畜禽养殖场和城镇污水处理厂未按照规定安装含总磷指标的水污染物排放自动监测设备，未按照规定与生态环境主管部门的监控设备联网，或者未保证监测设备正常运行的，由县级以上人民政府生态环境主管部门责令限期改正，处二万元以上二十万元以下的罚款；逾期不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081818c24e05b018ce85d9b1b6287 := inBand 2000000 20000000
theorem rule_ff8081818c24e05b018ce85d9b1b6287 (fen : Nat) :
    fine_ff8081818c24e05b018ce85d9b1b6287 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081818c24e05b018ce85d9b1b6287 1999999, fine_ff8081818c24e05b018ce85d9b1b6287 2000000, fine_ff8081818c24e05b018ce85d9b1b6287 20000000, fine_ff8081818c24e05b018ce85d9b1b6287 20000001) =
    (false, true, true, false) := by decide

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文
第二十一条　违反本办法第十五条第二款规定，将废渣、剥离的泥土向江河、湖泊、水库、沟渠倾倒的，由县级人民政府水行政主管部门责令停止违法行为，限期采取补救措施；造成严重后果的，处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80818191d616940191d99424390835 := inBand 500000 5000000
theorem rule_ff80818191d616940191d99424390835 (fen : Nat) :
    fine_ff80818191d616940191d99424390835 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818191d616940191d99424390835 499999, fine_ff80818191d616940191d99424390835 500000, fine_ff80818191d616940191d99424390835 5000000, fine_ff80818191d616940191d99424390835 5000001) =
    (false, true, true, false) := by decide

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文
第三十六条　违反本条例第十八条第二款规定，燃料供应单位未向船舶提供燃料供受单证的，由船舶污染防治主管部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819dfcb2df019e163398d67bf2 := inBand 200000 1000000
theorem rule_ff8081819dfcb2df019e163398d67bf2 (fen : Nat) :
    fine_ff8081819dfcb2df019e163398d67bf2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819dfcb2df019e163398d67bf2 199999, fine_ff8081819dfcb2df019e163398d67bf2 200000, fine_ff8081819dfcb2df019e163398d67bf2 1000000, fine_ff8081819dfcb2df019e163398d67bf2 1000001) =
    (false, true, true, false) := by decide

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文
第二十八条　地震安全性评价单位必须严格按照国家标准及技术规范对建设工程进行地震安全性评价，并编制该建设工程的地震安全性评价报告。
省地震工作主管部门应当自收到地震安全性评价报告之日起十五日内，对地震安全性评价报告进行评审，结合建设工程特性和其他综合因素，确定建设工程的抗震设防要求。
抗震设防要求确定后，省地震工作主管部门应当以书面形式通知建设单位，并告知建设工程所在地的市、县人民政府负责管理地震工作的部门或者机构。
期限余量 · 「自收到地震安全性评价报告之日起十五日内」
-/
def left_ff8081818bd27b26018bdc0bf1733acd := remaining .day 15
theorem rule_ff8081818bd27b26018bdc0bf1733acd (used : Nat) :
    (∃ r : Int, left_ff8081818bd27b26018bdc0bf1733acd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818bd27b26018bdc0bf1733acd .day 14, left_ff8081818bd27b26018bdc0bf1733acd .day 15, left_ff8081818bd27b26018bdc0bf1733acd .day 16, left_ff8081818bd27b26018bdc0bf1733acd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文
第三十四条　企业违反本条例规定，有下列情形之一的，由人力资源和社会保障主管部门给予警告，并责令限期改正；拒不改正的，给予通报批评：
（一）拒绝职工一方签约要求的；
（二）不提供或者不如实向职工一方提供有关的情况和所需资料，不给予协商代表履行职责必要的时间，造成无法签订、履行、变更和解除集体合同的；
（三）不按规定报送集体合同的。
有前款第一、二项情形之一，情节严重且拒不改正的，人力资源和社会保障主管部门可对企业处以二千元以上二万元以下罚款，并可以对其直接负责的主管人员和其他直接责任人员处以一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff8081818364da14018369a7cffb1c68 := inBand 100000 200000
theorem rule_ff8081818364da14018369a7cffb1c68 (fen : Nat) :
    fine_ff8081818364da14018369a7cffb1c68 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081818364da14018369a7cffb1c68 99999, fine_ff8081818364da14018369a7cffb1c68 100000, fine_ff8081818364da14018369a7cffb1c68 200000, fine_ff8081818364da14018369a7cffb1c68 200001) =
    (false, true, true, false) := by decide

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文
第十八条　县级以上人民政府文化主管部门应当将拟列入本级非物质文化遗产代表性项目名录的项目通过报刊、网络、电视等新闻媒体予以公示，征求公众意见。公示期不得少于二十日。
公示期间，公民、法人和其他组织有异议的，应当书面提出。县级以上人民政府文化主管部门经过核查，认为异议不成立的，应当自收到异议之日起三十日内书面告知异议人并说明理由；认为异议成立的，应当按照规定程序重新组织评审。
期限余量 · 「自收到异议之日起三十日内」
-/
def left_4028abcc61277793016127faa0003b71 := remaining .day 30
theorem rule_4028abcc61277793016127faa0003b71 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127faa0003b71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127faa0003b71 .day 29, left_4028abcc61277793016127faa0003b71 .day 30, left_4028abcc61277793016127faa0003b71 .day 31, left_4028abcc61277793016127faa0003b71 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文
第六条　本省非道路移动机械实行信息登记制度。省人民政府生态环境主管部门应当建立非道路移动机械信息管理平台，会同有关主管部门制定本省非道路移动机械信息登记管理规定。设区的市人民政府生态环境主管部门或者其派出机构提供信息登记服务不得收取费用。
县级以上人民政府住房和城乡建设、交通运输、城市管理、农业农村、水利、采砂管理、自然资源、林业等部门应当组织、督促本行业使用的非道路移动机械开展信息登记。
新增的非道路移动机械所有人应当自获得所有权之日起三十日内，通过互联网或者现场等方式向设区的市人民政府生态环境主管部门或者其派出机构提供登记信息。
现有的非道路移动机械未进行信息登记的，所有人应当自本条例实施之日起六个月内，按照前款规定提供登记信息。
期限余量 · 「自获得所有权之日起三十日内」
-/
def left_ff808181864a5e4501864f26209317ff := remaining .day 30
theorem rule_ff808181864a5e4501864f26209317ff (used : Nat) :
    (∃ r : Int, left_ff808181864a5e4501864f26209317ff .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181864a5e4501864f26209317ff .day 29, left_ff808181864a5e4501864f26209317ff .day 30, left_ff808181864a5e4501864f26209317ff .day 31, left_ff808181864a5e4501864f26209317ff .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文
第三十七条　决算经批准后，县级以上人民政府财政部门应当在二十日内向本级各部门批复决算。
期限余量 · 「二十日内」
-/
def left_ff8081818a1cb546018a2c20faa54356 := remaining .day 20
theorem rule_ff8081818a1cb546018a2c20faa54356 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a2c20faa54356 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818a1cb546018a2c20faa54356 .day 19, left_ff8081818a1cb546018a2c20faa54356 .day 20, left_ff8081818a1cb546018a2c20faa54356 .day 21, left_ff8081818a1cb546018a2c20faa54356 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文
第二十七条　县级人民政府市场监督管理部门的派出机构收到申请材料后，应当进行审核，需要对申请材料的实质内容进行核实的，应当进行现场核查。符合条件的，应当自受理之日起十个工作日内颁发食品经营登记证，并向社会公布；不符合条件的，不予登记，并书面告知申请人理由。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_ff8081818bd27b26018bdc0f63d03aec := remaining .workday 10
theorem rule_ff8081818bd27b26018bdc0f63d03aec (used : Nat) :
    (∃ r : Int, left_ff8081818bd27b26018bdc0f63d03aec .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818bd27b26018bdc0f63d03aec .workday 9, left_ff8081818bd27b26018bdc0f63d03aec .workday 10, left_ff8081818bd27b26018bdc0f63d03aec .workday 11, left_ff8081818bd27b26018bdc0f63d03aec .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文
第三十六条　违反本条例规定，个人在龙虎山和龟峰风景名胜区内进行开荒、修坟立碑等破坏景观、植被、地形地貌的活动的，由龙虎山管委会或者龟峰管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818191d616940191d9a0d01b08c2 := inBand 100000 1000000
theorem rule_ff80818191d616940191d9a0d01b08c2 (fen : Nat) :
    fine_ff80818191d616940191d9a0d01b08c2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818191d616940191d9a0d01b08c2 99999, fine_ff80818191d616940191d9a0d01b08c2 100000, fine_ff80818191d616940191d9a0d01b08c2 1000000, fine_ff80818191d616940191d9a0d01b08c2 1000001) =
    (false, true, true, false) := by decide

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文
第五十条　违反本条例第二十二条规定，在鄱阳湖禁采区、禁采期进行采砂活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得和非法财物，并处十万元以上三十万元以下的罚款；情节严重、危害堤防安全的，没收其采砂船舶、机具；造成损失的，责令其赔偿损失。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_ff80818191d62db00191d9d9ba080aa8 := inBand 10000000 30000000
theorem rule_ff80818191d62db00191d9d9ba080aa8 (fen : Nat) :
    fine_ff80818191d62db00191d9d9ba080aa8 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff80818191d62db00191d9d9ba080aa8 9999999, fine_ff80818191d62db00191d9d9ba080aa8 10000000, fine_ff80818191d62db00191d9d9ba080aa8 30000000, fine_ff80818191d62db00191d9d9ba080aa8 30000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
