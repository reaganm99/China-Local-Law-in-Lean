import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文
第二十三条　违反本条例第八条第二款规定，擅自移动、拆除、损毁延安革命遗址保护标志说明的，由延安市文物行政管理机构责令恢复原状，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_4028abcc6127779301612839d8697946 := inBand 50000 100000
theorem rule_4028abcc6127779301612839d8697946 (fen : Nat) :
    fine_4028abcc6127779301612839d8697946 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_4028abcc6127779301612839d8697946 49999, fine_4028abcc6127779301612839d8697946 50000, fine_4028abcc6127779301612839d8697946 100000, fine_4028abcc6127779301612839d8697946 100001) =
    (false, true, true, false) := by decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文
第二十二条　请求管理专利工作的部门处理专利侵权纠纷的，应当符合下列条件：
（一）请求人是专利权人或者利害关系人；
（二）有明确的被请求人、请求事项和具体事实；
（三）当事人之间无仲裁协议且未向人民法院提起诉讼；
（四）属于受理管理专利工作的部门的受案和管辖范围。
管理专利工作的部门应专利权人或者利害关系人请求处理专利侵权纠纷，对在本行政区域内侵犯其同一专利权的案件可以合并处理；对跨区域侵犯其同一专利权的案件可以请求上级人民政府管理专利工作的部门处理。
管理专利工作的部门应当自收到请求书之日起五个工作日内，作出是否受理的决定。作出不予受理决定的，应当书面告知请求人，并说明理由；决定受理的，应当自受理之日起五个工作日内，将请求书副本发送被请求人，被请求人自收到请求书副本之日起十五日内，应当提交答辩书，逾期未提交的，不影响管理理专利工作的部门处理。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_ff8081818d170bdb018d1b7ec7b31242 := remaining .workday 5
theorem rule_ff8081818d170bdb018d1b7ec7b31242 (used : Nat) :
    (∃ r : Int, left_ff8081818d170bdb018d1b7ec7b31242 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818d170bdb018d1b7ec7b31242 .workday 4, left_ff8081818d170bdb018d1b7ec7b31242 .workday 5, left_ff8081818d170bdb018d1b7ec7b31242 .workday 6, left_ff8081818d170bdb018d1b7ec7b31242 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文
第十二条　公民从事个体工商业经营和开办私营企业，必须依照法律、法规规定的条件和程序向工商行政管理部门申请登记注册，领取营业执照，并向税务机关办理税务登记。
登记主管机关和负责专项审批或者核发许可证的部门，应当在接到从事个体经营和开办私营企业的申请后十五日内办完审批手续；对不符合开办条件的，应当说明理由，并书面通知申请人。
期限余量 · 「十五日内」
-/
def left_ff8080816eb1afb8016eba4248a863bc := remaining .day 15
theorem rule_ff8080816eb1afb8016eba4248a863bc (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016eba4248a863bc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016eba4248a863bc .day 14, left_ff8080816eb1afb8016eba4248a863bc .day 15, left_ff8080816eb1afb8016eba4248a863bc .day 16, left_ff8080816eb1afb8016eba4248a863bc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文
第六十条　违反本条例规定，广播、电视、报刊、互联网等媒体变相发布中医医疗广告、中药药品广告的，由市场监督管理部门责令改正，处五万元以上十万元以下的罚款，并告知当事人有要求举行听证的权利。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff808081736ba7420173c2d47cb926ff := inBand 5000000 10000000
theorem rule_ff808081736ba7420173c2d47cb926ff (fen : Nat) :
    fine_ff808081736ba7420173c2d47cb926ff fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808081736ba7420173c2d47cb926ff 4999999, fine_ff808081736ba7420173c2d47cb926ff 5000000, fine_ff808081736ba7420173c2d47cb926ff 10000000, fine_ff808081736ba7420173c2d47cb926ff 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文
第五十一条　违反本条例第四十二条第二款规定，在乡村公共饮用水源地建厕所、畜禽圈、污染型企业或者排放污水以及堆放垃圾和其他废弃物的，由县级建设行政主管部门责令改正，予以警告，可并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_4028abcc61277793016128470cd90627 := inBand 20000 200000
theorem rule_4028abcc61277793016128470cd90627 (fen : Nat) :
    fine_4028abcc61277793016128470cd90627 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_4028abcc61277793016128470cd90627 19999, fine_4028abcc61277793016128470cd90627 20000, fine_4028abcc61277793016128470cd90627 200000, fine_4028abcc61277793016128470cd90627 200001) =
    (false, true, true, false) := by decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文
第二十九条　出租场地或设备者明知承租人生产、销售本条例禁止生产、销售的产品不举报的，可对出租人处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081817fc0f3b7017fd50953f60966 := inBand 100000 500000
theorem rule_ff8081817fc0f3b7017fd50953f60966 (fen : Nat) :
    fine_ff8081817fc0f3b7017fd50953f60966 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817fc0f3b7017fd50953f60966 99999, fine_ff8081817fc0f3b7017fd50953f60966 100000, fine_ff8081817fc0f3b7017fd50953f60966 500000, fine_ff8081817fc0f3b7017fd50953f60966 500001) =
    (false, true, true, false) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第二十三条　经营性人力资源服务机构设立分支机构的，应当自工商登记办理完毕之日起十五日内，书面报告分支机构登记注册地的县（市、区）或者设区的市人力资源社会保障行政部门。
期限余量 · 「自工商登记办理完毕之日起十五日内」
-/
def left_2c90e5b9681cdbbd01684f0daf100b67 := remaining .day 15
theorem rule_2c90e5b9681cdbbd01684f0daf100b67 (used : Nat) :
    (∃ r : Int, left_2c90e5b9681cdbbd01684f0daf100b67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5b9681cdbbd01684f0daf100b67 .day 14, left_2c90e5b9681cdbbd01684f0daf100b67 .day 15, left_2c90e5b9681cdbbd01684f0daf100b67 .day 16, left_2c90e5b9681cdbbd01684f0daf100b67 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文
第十条　列入省人民代表大会常务委员会年度工作计划的重大事项议题、报告应当在常务委员会会议举行的二十日前报送常务委员会办事机构；因特殊情况不能按期报送的，应当经常务委员会办事机构同意。
应当备案的重大事项，应当在有关该事项的工作结束后十日内报送常务委员会办事机构，法律、法规另有规定除外。
期限余量 · 「十日内」
-/
def left_ff808081736bb19d0174345966427e1e := remaining .day 10
theorem rule_ff808081736bb19d0174345966427e1e (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174345966427e1e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081736bb19d0174345966427e1e .day 9, left_ff808081736bb19d0174345966427e1e .day 10, left_ff808081736bb19d0174345966427e1e .day 11, left_ff808081736bb19d0174345966427e1e .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文
第五十一条　常务委员会会议通过的地方性法规、决议、决定和批准的设区的市地方性法规，应当在公布后三十日内，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「三十日内」
-/
def left_ff80818186024df301860b6c278f3b97 := remaining .day 30
theorem rule_ff80818186024df301860b6c278f3b97 (used : Nat) :
    (∃ r : Int, left_ff80818186024df301860b6c278f3b97 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818186024df301860b6c278f3b97 .day 29, left_ff80818186024df301860b6c278f3b97 .day 30, left_ff80818186024df301860b6c278f3b97 .day 31, left_ff80818186024df301860b6c278f3b97 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第五十二条　经营者违反本条例第十一条禁止低价倾销规定的，由价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处十万元以上一百万元以下罚款；情节严重的，责令停业整顿，或者由工商行政管理机关吊销营业执照。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_4028abcc6127779301612851e698119f := inBand 10000000 100000000
theorem rule_4028abcc6127779301612851e698119f (fen : Nat) :
    fine_4028abcc6127779301612851e698119f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_4028abcc6127779301612851e698119f 9999999, fine_4028abcc6127779301612851e698119f 10000000, fine_4028abcc6127779301612851e698119f 100000000, fine_4028abcc6127779301612851e698119f 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文
第三十二条　劳动者有权向人力资源和社会保障行政部门举报投诉用人单位的工资支付违法行为。
人力资源和社会保障行政部门接到举报投诉后,应当在五个工作日内决定是否立案,并告知举报人;立案后对违法行为的查处,应当自立案之日起三十日内结案;情况复杂确需延长的,经人力资源和社会保障行政部门负责人批准后,延长期限最长不得超过三十日。
期限余量 · 「自立案之日起三十日内」
-/
def left_4028abcc61277793016128441e040393 := remaining .day 30
theorem rule_4028abcc61277793016128441e040393 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128441e040393 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128441e040393 .day 29, left_4028abcc61277793016128441e040393 .day 30, left_4028abcc61277793016128441e040393 .day 31, left_4028abcc61277793016128441e040393 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第二十九条　人力资源和社会保障行政主管部门自收到工资专项集体合同文本之日起十五日内未提出异议的，工资专项集体合同即行生效；提出异议的，应当将明确的修改意见书面告知企业方。经双方再次协商修改的工资专项集体合同文本，按规定重新报送。
期限余量 · 「自收到工资专项集体合同文本之日起十五日内」
-/
def left_2c90e5ba681ce0d40168500364bb0bb7 := remaining .day 15
theorem rule_2c90e5ba681ce0d40168500364bb0bb7 (used : Nat) :
    (∃ r : Int, left_2c90e5ba681ce0d40168500364bb0bb7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba681ce0d40168500364bb0bb7 .day 14, left_2c90e5ba681ce0d40168500364bb0bb7 .day 15, left_2c90e5ba681ce0d40168500364bb0bb7 .day 16, left_2c90e5ba681ce0d40168500364bb0bb7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文
第二十八条　履行集体合同发生争议，可以向劳动争议仲裁委员会申请仲裁；对仲裁裁决不服的，可以自收到仲裁裁决书之日起十五日内向人民法院提起诉讼。
期限余量 · 「自收到仲裁裁决书之日起十五日内」
-/
def left_4028abcc61277793016128455f0504ad := remaining .day 15
theorem rule_4028abcc61277793016128455f0504ad (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128455f0504ad .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128455f0504ad .day 14, left_4028abcc61277793016128455f0504ad .day 15, left_4028abcc61277793016128455f0504ad .day 16, left_4028abcc61277793016128455f0504ad .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文
第十五条　省人民政府应当建立健全营商环境投诉举报机制，建立统一的市场主体维权服务平台，公布营商环境投诉热线、电子邮箱等投诉举报方式。有关部门接到投诉举报后应当及时调查处理,并在七个工作日内予以答复。
政府有关部门应当畅通部门电话、政府网站、政务新媒体等投诉举报反馈渠道，保障市场主体合理合法诉求得到及时处理。
期限余量 · 「七个工作日内」
-/
def left_ff80808175265dd401769974b1141ef2 := remaining .workday 7
theorem rule_ff80808175265dd401769974b1141ef2 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401769974b1141ef2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808175265dd401769974b1141ef2 .workday 6, left_ff80808175265dd401769974b1141ef2 .workday 7, left_ff80808175265dd401769974b1141ef2 .workday 8, left_ff80808175265dd401769974b1141ef2 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文
第十八条　违反本条例，依照下列规定处理：
（一）未向体育行政管理部门备案的，由县级以上体育行政管理部门责令改正，并可处以五百元以上二千元以下罚款。
（二）临时使用公共体育场馆，不按期归还的，由体育行政管理部门责令归还和补交体育场馆使用费，并可处以使用费的二倍以上五倍以下罚款。
（三）侵占、破坏公共体育场馆的，由县级以上体育行政管理部门责令改正，并可处以一千元以上一万元以下罚款；造成体育场馆损坏的，依法承担民事责任；违反治安管理规定的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚；需要追究刑事责任的，由司法机关依法予以追究。
（四）未经批准擅自改变公共体育场馆使用性质的，由县级以上体育行政管理部门责令改正，并可处以二千元以上二万元以下罚款；有违法所得的，没收违法所得；造成损失的，应予赔偿。
（五）公共体育场馆管理单位及其管理人员未按规定对体育场馆进行维修、养护，致使体育场馆受到严重损坏的，由所在单位或上级主管部门对责任人给予行政处分；给使用人造成人身伤害和财产损失的，应当依法承担相应的法律责任。
侵占、破坏学校体育场馆或未经批准擅自改变学校体育场馆用途的，由县级以上教育行政管理部门依照有关法律、法规的规定进行处理。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016128435b1e02d3 := inBand 100000 1000000
theorem rule_4028abcc61277793016128435b1e02d3 (fen : Nat) :
    fine_4028abcc61277793016128435b1e02d3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016128435b1e02d3 99999, fine_4028abcc61277793016128435b1e02d3 100000, fine_4028abcc61277793016128435b1e02d3 1000000, fine_4028abcc61277793016128435b1e02d3 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第十七条　省食品药品监督管理部门自收到评审委员会评审意见之日起二十日内完成审查工作，决定是否准予注册。准予注册的，核发保健用品生产批准证书，向社会公布；不予注册的，书面通知申请人并说明理由。
保健用品注册不收取费用，所需经费列入省级财政预算。
期限余量 · 「自收到评审委员会评审意见之日起二十日内」
-/
def left_4028abcc6127779301612846cd8d05e8 := remaining .day 20
theorem rule_4028abcc6127779301612846cd8d05e8 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612846cd8d05e8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc6127779301612846cd8d05e8 .day 19, left_4028abcc6127779301612846cd8d05e8 .day 20, left_4028abcc6127779301612846cd8d05e8 .day 21, left_4028abcc6127779301612846cd8d05e8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文
第六十条　违反本条例规定，未经公安机关安全许可举办大型全民健身赛事活动的，由公安机关予以取缔，对承办者处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff8081817f420ac8017f79ef57fb07b7 := inBand 10000000 30000000
theorem rule_ff8081817f420ac8017f79ef57fb07b7 (fen : Nat) :
    fine_ff8081817f420ac8017f79ef57fb07b7 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8081817f420ac8017f79ef57fb07b7 9999999, fine_ff8081817f420ac8017f79ef57fb07b7 10000000, fine_ff8081817f420ac8017f79ef57fb07b7 30000000, fine_ff8081817f420ac8017f79ef57fb07b7 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文
第三十四条　〔异议信息处理〕公共信用信息工作机构收到异议申请后应当在三个工作日内进行核查，因自身原因造成错误的立即更正，并将更正结果在二个工作日内告知申请人。
对非其自身原因造成的异议信息，公共信用信息工作机构应当通知提供该信息的有关机关和组织核查，有关机关和组织自收到核查通知之日起十五个工作日内回复是否更正的核查结果，公共信用信息工作机构应当在二个工作日内将核查结果告知申请人。
期限余量 · 「自收到核查通知之日起十五个工作日内」
-/
def left_4028abcc61277793016127e8f1352841 := remaining .workday 15
theorem rule_4028abcc61277793016127e8f1352841 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e8f1352841 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127e8f1352841 .workday 14, left_4028abcc61277793016127e8f1352841 .workday 15, left_4028abcc61277793016127e8f1352841 .workday 16, left_4028abcc61277793016127e8f1352841 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文
第三十三条　新建、改建公路的建筑控制区的范围，应当自公路初步设计批准之日起三十日内，由公路沿线县级以上人民政府依法划定并向社会公告；自公告之日起，公路建筑控制区内不得再审批建筑物、构筑物的规划和建设。
期限余量 · 「自公路初步设计批准之日起三十日内」
-/
def left_ff80818199e72d6e019a29a503ba74bf := remaining .day 30
theorem rule_ff80818199e72d6e019a29a503ba74bf (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a29a503ba74bf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72d6e019a29a503ba74bf .day 29, left_ff80818199e72d6e019a29a503ba74bf .day 30, left_ff80818199e72d6e019a29a503ba74bf .day 31, left_ff80818199e72d6e019a29a503ba74bf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文
第三十四条　违反本条例第二十九条、第三十条规定的，责令停止违法行为；属违章建筑的，责令限期拆除，并可处以二万元以上五万元以下罚款；逾期不拆除的，由交通运输主管部门拆除，有关费用由建筑者、构筑者承担。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff80818199e72aa4019a3427fd1a5115 := inBand 2000000 5000000
theorem rule_ff80818199e72aa4019a3427fd1a5115 (fen : Nat) :
    fine_ff80818199e72aa4019a3427fd1a5115 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff80818199e72aa4019a3427fd1a5115 1999999, fine_ff80818199e72aa4019a3427fd1a5115 2000000, fine_ff80818199e72aa4019a3427fd1a5115 5000000, fine_ff80818199e72aa4019a3427fd1a5115 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文
第三十条　养老机构的设立应当符合国家有关规定，依法办理登记、备案等相关手续。
县（市、区）民政部门对已经备案的养老机构，应当自备案之日起二十个工作日内进行现场检查，并核实备案信息；对未备案的养老机构，服务场所所在地的县（市、区）民政部门应当自发现其收住老年人之日起二十个工作日内进行现场检查，并督促及时备案。
期限余量 · 「自发现其收住老年人之日起二十个工作日内」
-/
def left_ff80818186024df301860bd25d4a4041 := remaining .workday 20
theorem rule_ff80818186024df301860bd25d4a4041 (used : Nat) :
    (∃ r : Int, left_ff80818186024df301860bd25d4a4041 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80818186024df301860bd25d4a4041 .workday 19, left_ff80818186024df301860bd25d4a4041 .workday 20, left_ff80818186024df301860bd25d4a4041 .workday 21, left_ff80818186024df301860bd25d4a4041 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第四十九条　乘客认为出租汽车经营者、驾驶员侵犯其合法权益的，可以向当地出租汽车行业管理机构或者消费者协会投诉。
出租汽车行业管理机构受理投诉后，应当自受理之日起十五日内予以处理，并将处理结果告知投诉人。
期限余量 · 「自受理之日起十五日内」
-/
def left_4028abcc61277793016128454c7a049f := remaining .day 15
theorem rule_4028abcc61277793016128454c7a049f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128454c7a049f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128454c7a049f .day 14, left_4028abcc61277793016128454c7a049f .day 15, left_4028abcc61277793016128454c7a049f .day 16, left_4028abcc61277793016128454c7a049f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文
第三十二条　劳动保障行政部门对违法行为的查处，应当自立案之日起三十日内结案；情况复杂确需延长的，经劳动保障行政部门负责人批准，可以适当延长，但延长期限不得超过三十日。
期限余量 · 「自立案之日起三十日内」
-/
def left_4028abcc6127779301612847d0b106e1 := remaining .day 30
theorem rule_4028abcc6127779301612847d0b106e1 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612847d0b106e1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612847d0b106e1 .day 29, left_4028abcc6127779301612847d0b106e1 .day 30, left_4028abcc6127779301612847d0b106e1 .day 31, left_4028abcc6127779301612847d0b106e1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文
第四十条　违反本条例第二十条规定，个人在华山风景名胜区内进行开荒、修坟立碑等破坏景观、植被、地形地貌的活动的，由华山风景名胜区管理机构责令停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181a1440bbc01a15dd24707778d := inBand 100000 1000000
theorem rule_ff808181a1440bbc01a15dd24707778d (fen : Nat) :
    fine_ff808181a1440bbc01a15dd24707778d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181a1440bbc01a15dd24707778d 99999, fine_ff808181a1440bbc01a15dd24707778d 100000, fine_ff808181a1440bbc01a15dd24707778d 1000000, fine_ff808181a1440bbc01a15dd24707778d 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第二十三条　历史文化名城、名镇、名村保护规划由省人民政府审批；历史文化街区、历史地段、传统村落保护规划由设区的市人民政府审批。保护规划应当自批准之日起三十日内公布，并报省住房和城乡建设主管部门、省文物主管部门和省自然资源主管部门备案。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8081818c24df58018c328040221284 := remaining .day 30
theorem rule_ff8081818c24df58018c328040221284 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018c328040221284 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24df58018c328040221284 .day 29, left_ff8081818c24df58018c328040221284 .day 30, left_ff8081818c24df58018c328040221284 .day 31, left_ff8081818c24df58018c328040221284 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文
第四十四条　有本条例第二十四条第（一）项、第（二）项、第（三）项、第（四）项规定行为之一的，由县级以上古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，并处一万元以上十万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处五万元以上二十万元以下的罚款。
有本条例第二十四条第（五）项、第（六）项、第（七）项规定行为之一的，由县级以上古树名木主管部门责令停止违法行为、采取补救措施，没收违法所得，可以并处一万元以下的罚款；拒不停止违法行为、不采取补救措施或者造成严重后果的，并处一万元以上十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff808181a144173201a15d9f929e0cf9 := inBand 5000000 20000000
theorem rule_ff808181a144173201a15d9f929e0cf9 (fen : Nat) :
    fine_ff808181a144173201a15d9f929e0cf9 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff808181a144173201a15d9f929e0cf9 4999999, fine_ff808181a144173201a15d9f929e0cf9 5000000, fine_ff808181a144173201a15d9f929e0cf9 20000000, fine_ff808181a144173201a15d9f929e0cf9 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第二十四条　司法鉴定机构应当自收到委托之日起七个工作日内按照有关规定进行审查，并作出是否受理的决定。决定受理的，应当与委托人签订司法鉴定委托书；决定不予受理的，应当向委托人书面说明理由并退还鉴定材料。
期限余量 · 「自收到委托之日起七个工作日内」
-/
def left_ff808181971b83ab01975e8f8f010865 := remaining .workday 7
theorem rule_ff808181971b83ab01975e8f8f010865 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab01975e8f8f010865 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181971b83ab01975e8f8f010865 .workday 6, left_ff808181971b83ab01975e8f8f010865 .workday 7, left_ff808181971b83ab01975e8f8f010865 .workday 8, left_ff808181971b83ab01975e8f8f010865 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文
第六条　下列规范性文件，应当自发布之日起三十日内由制定机关报送本级人大常委会备案：
（一）省、设区的市人民政府的规章；
（二）县级以上人民政府及其办公厅（室）的规范性文件；
（三）县级以上监察委员会的规范性文件；
（四）县级以上人民法院、人民检察院的规范性文件；
（五）地方性法规授权省、设区的市人民政府及其部门制定的规范性文件；
（六）其他依法应当报送备案的涉及公民、法人和其他组织权利义务，具有普遍约束力，在一定时期内反复适用的文件。
设区的市人民政府的规章、省地方性法规授权设区的市人民政府制定的规范性文件还应当同时报送省人大常委会备案。
期限余量 · 「自发布之日起三十日内」
-/
def left_ff8081818def4e1c018e549a38597aaf := remaining .day 30
theorem rule_ff8081818def4e1c018e549a38597aaf (used : Nat) :
    (∃ r : Int, left_ff8081818def4e1c018e549a38597aaf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818def4e1c018e549a38597aaf .day 29, left_ff8081818def4e1c018e549a38597aaf .day 30, left_ff8081818def4e1c018e549a38597aaf .day 31, left_ff8081818def4e1c018e549a38597aaf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文
第十三条　产生工业固体废物或者危险废物的单位应当建立固体废物管理台账。
产生工业固体废物的单位应当向县级生态环境主管部门提供工业固体废物的种类、数量、流向、贮存、利用、处置等有关资料，以及减少工业固体废物产生、促进综合利用的具体措施，并执行排污许可管理制度的相关规定。
产生危险废物的单位，应当向县级生态环境主管部门申报危险废物的种类、产生量、流向、贮存、利用、处置等有关资料。
提供或者申报事项发生重大改变的，应当自发生改变之日起十个工作日内进行变更。
期限余量 · 「自发生改变之日起十个工作日内」
-/
def left_ff8081819fad31e2019fc6ef6aaf6530 := remaining .workday 10
theorem rule_ff8081819fad31e2019fc6ef6aaf6530 (used : Nat) :
    (∃ r : Int, left_ff8081819fad31e2019fc6ef6aaf6530 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819fad31e2019fc6ef6aaf6530 .workday 9, left_ff8081819fad31e2019fc6ef6aaf6530 .workday 10, left_ff8081819fad31e2019fc6ef6aaf6530 .workday 11, left_ff8081819fad31e2019fc6ef6aaf6530 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文
第二十条　审计组向审计机关提出审计报告前，应当书面征求项目法人或者建设单位的意见。项目法人或者建设单位应当自接到审计组的审计报告之日起十日内，提出书面意见；十日内未提出书面意见的，视同无异议。
期限余量 · 「自接到审计组的审计报告之日起十日内」
-/
def left_ff808181927f0e7b019400cb493b073b := remaining .day 10
theorem rule_ff808181927f0e7b019400cb493b073b (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019400cb493b073b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f0e7b019400cb493b073b .day 9, left_ff808181927f0e7b019400cb493b073b .day 10, left_ff808181927f0e7b019400cb493b073b .day 11, left_ff808181927f0e7b019400cb493b073b .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文
第十五条　出让成交后，保证金和定金可抵充出让金。竟买未成或未中标者所交保证金，出让方应在决标或拍卖之日后七日内原数退还。
期限余量 · 「七日内」
-/
def left_4028abcc6127779301612837680176e8 := remaining .day 7
theorem rule_4028abcc6127779301612837680176e8 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612837680176e8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc6127779301612837680176e8 .day 6, left_4028abcc6127779301612837680176e8 .day 7, left_4028abcc6127779301612837680176e8 .day 8, left_4028abcc6127779301612837680176e8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文
第二十四条　地下水取水工程建成并试运行满三十日的，取水单位或者个人应当向取水许可审批机关申请取水验收。
取水许可审批机关应当自收到取水单位或者个人提交的取水工程核验申请及资料之日起十五日内，对地下水取水工程进行现场核验，出具核验意见。核验合格的，核发取水许可证。
期限余量 · 「自收到取水单位或者个人提交的取水工程核验申请及资料之日起十五日内」
-/
def left_ff808181a1440bbc01a15dd2041f778a := remaining .day 15
theorem rule_ff808181a1440bbc01a15dd2041f778a (used : Nat) :
    (∃ r : Int, left_ff808181a1440bbc01a15dd2041f778a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181a1440bbc01a15dd2041f778a .day 14, left_ff808181a1440bbc01a15dd2041f778a .day 15, left_ff808181a1440bbc01a15dd2041f778a .day 16, left_ff808181a1440bbc01a15dd2041f778a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文
第九十条　省和设区的市的人民政府制定的规章应当在公布后的三十日内报国务院备案，同时报本级人民代表大会常务委员会备案；设区的市人民政府规章应当同时报省人民代表大会常务委员会和省人民政府备案。
期限余量 · 「三十日内」
-/
def left_ff8081818def4e1c018e54bafd227c98 := remaining .day 30
theorem rule_ff8081818def4e1c018e54bafd227c98 (used : Nat) :
    (∃ r : Int, left_ff8081818def4e1c018e54bafd227c98 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818def4e1c018e54bafd227c98 .day 29, left_ff8081818def4e1c018e54bafd227c98 .day 30, left_ff8081818def4e1c018e54bafd227c98 .day 31, left_ff8081818def4e1c018e54bafd227c98 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第五十四条　违反本条例第三十七条规定，地方金融组织未按照规定报送材料的，由地方金融监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818345fada01835a0c4d0538fe := inBand 1000000 5000000
theorem rule_ff8081818345fada01835a0c4d0538fe (fen : Nat) :
    fine_ff8081818345fada01835a0c4d0538fe fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818345fada01835a0c4d0538fe 999999, fine_ff8081818345fada01835a0c4d0538fe 1000000, fine_ff8081818345fada01835a0c4d0538fe 5000000, fine_ff8081818345fada01835a0c4d0538fe 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文
第四十六条　违反本条例第二十二条规定，在地质灾害危险区内，爆破、削坡、进行工程建设和实施可能引发、加剧地质灾害行为的，由县级以上自然资源主管部门责令停止违法行为，对单位处五万元以上二十万元以下的罚款，对个人处一万元以上五万元以下的罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817fc0f0f0017fd5084e9f15d5 := inBand 1000000 5000000
theorem rule_ff8081817fc0f0f0017fd5084e9f15d5 (fen : Nat) :
    fine_ff8081817fc0f0f0017fd5084e9f15d5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817fc0f0f0017fd5084e9f15d5 999999, fine_ff8081817fc0f0f0017fd5084e9f15d5 1000000, fine_ff8081817fc0f0f0017fd5084e9f15d5 5000000, fine_ff8081817fc0f0f0017fd5084e9f15d5 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第四十一条　违反本条例规定，未按指定期限关闭城镇公共供水覆盖区域内自备水源工程的，由县级以上水行政主管部门处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127d216ba118d := inBand 2000000 10000000
theorem rule_4028abcc61277793016127d216ba118d (fen : Nat) :
    fine_4028abcc61277793016127d216ba118d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127d216ba118d 1999999, fine_4028abcc61277793016127d216ba118d 2000000, fine_4028abcc61277793016127d216ba118d 10000000, fine_4028abcc61277793016127d216ba118d 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文
第四十四条　建设单位应当按照规划条件进行建设，确需变更规划条件的，必须向设区的市、县（市）城乡规划主管部门提出申请。变更内容不符合控制性详细规划和总体规划强制性内容、国家规定的强制性内容要求的，城乡规划主管部门不得批准。
设区的市、县（市）城乡规划主管部门应当将批准变更的规划条件及时通报同级土地主管部门并公示。
建设单位应当自规划条件经批准变更之日起十日内，将变更后的规划条件报有关土地主管部门备案。
期限余量 · 「自规划条件经批准变更之日起十日内」
-/
def left_4028abcc61277793016127e59cf724ac := remaining .day 10
theorem rule_4028abcc61277793016127e59cf724ac (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e59cf724ac .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127e59cf724ac .day 9, left_4028abcc61277793016127e59cf724ac .day 10, left_4028abcc61277793016127e59cf724ac .day 11, left_4028abcc61277793016127e59cf724ac .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文
第四十五条　违反本条例第三十七条第三款规定，未按要求设置门头牌匾的，由城市公共空间主管部门责令限期改正，逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819c46fdc3019c4f9bb96f3509 := inBand 100000 500000
theorem rule_ff8081819c46fdc3019c4f9bb96f3509 (fen : Nat) :
    fine_ff8081819c46fdc3019c4f9bb96f3509 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819c46fdc3019c4f9bb96f3509 99999, fine_ff8081819c46fdc3019c4f9bb96f3509 100000, fine_ff8081819c46fdc3019c4f9bb96f3509 500000, fine_ff8081819c46fdc3019c4f9bb96f3509 500001) =
    (false, true, true, false) := by decide

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文
第五十二条　地下管线迁移、变更或者废弃的，地下管线产权、管理单位应当将迁移、变更、废弃部分的地下管线工程档案修改、补充到本单位的地下管线专业图上，并自地下管线迁移、变更、废弃之日起三十日内，将修改后的专业图及有关档案向城市城建档案管理机构移交。
期限余量 · 「自地下管线迁移、变更、废弃之日起三十日内」
-/
def left_ff8081819c46f9bb019c4f9bc85c2df2 := remaining .day 30
theorem rule_ff8081819c46f9bb019c4f9bc85c2df2 (used : Nat) :
    (∃ r : Int, left_ff8081819c46f9bb019c4f9bc85c2df2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819c46f9bb019c4f9bc85c2df2 .day 29, left_ff8081819c46f9bb019c4f9bc85c2df2 .day 30, left_ff8081819c46f9bb019c4f9bc85c2df2 .day 31, left_ff8081819c46f9bb019c4f9bc85c2df2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文
第二十八条　禁止在道路两侧的护栏、电线杆、树木、绿篱和公共场所等处晾晒、吊挂杂物。违反规定的，责令停止违法行为，并处以二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_4028abcc612777930161284625d8054f := inBand 2000 5000
theorem rule_4028abcc612777930161284625d8054f (fen : Nat) :
    fine_4028abcc612777930161284625d8054f fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_4028abcc612777930161284625d8054f 1999, fine_4028abcc612777930161284625d8054f 2000, fine_4028abcc612777930161284625d8054f 5000, fine_4028abcc612777930161284625d8054f 5001) =
    (false, true, true, false) := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文
第十四条　市政公用设施工程竣工时，建设单位应当自工程竣工验收合格之日起十五日内向县级以上市政公用设施主管部门备案，并在工程竣工验收合格后三个月内向城市建设档案管理机构移交设施工程的全部资料。
期限余量 · 「自工程竣工验收合格之日起十五日内」
-/
def left_ff8081819c46fdc3019c4f9cad273544 := remaining .day 15
theorem rule_ff8081819c46fdc3019c4f9cad273544 (used : Nat) :
    (∃ r : Int, left_ff8081819c46fdc3019c4f9cad273544 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819c46fdc3019c4f9cad273544 .day 14, left_ff8081819c46fdc3019c4f9cad273544 .day 15, left_ff8081819c46fdc3019c4f9cad273544 .day 16, left_ff8081819c46fdc3019c4f9cad273544 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文
第三十条　房地产抵押期满，债务清偿完毕，抵押合同即告终结，双方当事人应当在二十日内到房产管理部门和土地管理部门办理抵押注销手续。
期限余量 · 「二十日内」
-/
def left_ff8081818def4e1c018e54d75a537db8 := remaining .day 20
theorem rule_ff8081818def4e1c018e54d75a537db8 (used : Nat) :
    (∃ r : Int, left_ff8081818def4e1c018e54d75a537db8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818def4e1c018e54d75a537db8 .day 19, left_ff8081818def4e1c018e54d75a537db8 .day 20, left_ff8081818def4e1c018e54d75a537db8 .day 21, left_ff8081818def4e1c018e54d75a537db8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文
第十五条　企业分立、合并、破产、撤销或者与职工解除劳动关系的，应当自发生变动之日起三十日内，向其登记的社会保险经办机构办理基本养老保险关系变更登记或者注销登记。
期限余量 · 「自发生变动之日起三十日内」
-/
def left_4028abcc61277793016127d86a0e1763 := remaining .day 30
theorem rule_4028abcc61277793016127d86a0e1763 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d86a0e1763 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d86a0e1763 .day 29, left_4028abcc61277793016127d86a0e1763 .day 30, left_4028abcc61277793016127d86a0e1763 .day 31, left_4028abcc61277793016127d86a0e1763 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文
第二十八条　城镇绿化主管部门或者镇人民政府应当自受理移植树木申请之日起10个工作日内，对符合规定的，予以批准；对不符合规定的，不予批准，书面告知申请人并说明理由。
期限余量 · 「自受理移植树木申请之日起10个工作日内」
-/
def left_ff8081819c46fcc5019c4f9c884b2c7b := remaining .workday 10
theorem rule_ff8081819c46fcc5019c4f9c884b2c7b (used : Nat) :
    (∃ r : Int, left_ff8081819c46fcc5019c4f9c884b2c7b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819c46fcc5019c4f9c884b2c7b .workday 9, left_ff8081819c46fcc5019c4f9c884b2c7b .workday 10, left_ff8081819c46fcc5019c4f9c884b2c7b .workday 11, left_ff8081819c46fcc5019c4f9c884b2c7b .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文
第七十五条　违反本条例第三十七条规定，侵害交易相对人合法权益的，由县级以上市场监督管理部门或者相关行业主管部门按照职责责令改正，没收违法所得；拒不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80818186024faf01860c3258fb42a3 := inBand 1000000 10000000
theorem rule_ff80818186024faf01860c3258fb42a3 (fen : Nat) :
    fine_ff80818186024faf01860c3258fb42a3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818186024faf01860c3258fb42a3 999999, fine_ff80818186024faf01860c3258fb42a3 1000000, fine_ff80818186024faf01860c3258fb42a3 10000000, fine_ff80818186024faf01860c3258fb42a3 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文
第六十五条　违反本条例第二十八条第二款、第二十九条第二款规定，有下列行为之一的，由生态环境主管部门没收燃用高污染燃料的设施、燃煤供热锅炉并组织拆除，处二万元以上二十万元以下的罚款：
（一）在禁燃区内新建、扩建燃用高污染燃料的设施的或者未按照规定停止燃用高污染燃料；
（二）在城市集中供热管网覆盖地区新建、扩建分散燃煤供热锅炉；
（三）未在要求期限内拆除已建成的不能达标排放的燃煤供热锅炉。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819fad4019019fc6ed701871ed := inBand 2000000 20000000
theorem rule_ff8081819fad4019019fc6ed701871ed (fen : Nat) :
    fine_ff8081819fad4019019fc6ed701871ed fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819fad4019019fc6ed701871ed 1999999, fine_ff8081819fad4019019fc6ed701871ed 2000000, fine_ff8081819fad4019019fc6ed701871ed 20000000, fine_ff8081819fad4019019fc6ed701871ed 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文
第五十一条　违反本条例第十五条规定，擅自移动、损坏界桩和标牌的，由县级以上林业行政主管部门责令恢复原状；逾期不恢复的，处二百元以上一千元以下的罚款，由林业行政主管部门代为恢复，所需费用由违法者承担。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081817fa5e48f017fa6c6848f062c := inBand 20000 100000
theorem rule_ff8081817fa5e48f017fa6c6848f062c (fen : Nat) :
    fine_ff8081817fa5e48f017fa6c6848f062c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081817fa5e48f017fa6c6848f062c 19999, fine_ff8081817fa5e48f017fa6c6848f062c 20000, fine_ff8081817fa5e48f017fa6c6848f062c 100000, fine_ff8081817fa5e48f017fa6c6848f062c 100001) =
    (false, true, true, false) := by decide

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文
第十条　经调查核实，拟确认为见义勇为人员的，县（市、区）见义勇为工作机构应当将人员及其主要事迹在本行政区域内向社会公示，公示期限为五个工作日，公示期满无异议或者经核查异议不成立的，应当予以确认。
核实确认应当在收到举荐、申报或者自行调查核实之日起二十个工作日内完成，情况复杂需要延长的，最长不得超过四十个工作日，并将核实确认结果书面通知举荐人、申报人。
举荐人、申报人对不予确认有异议的，可以在收到通知之日起十个工作日内向上一级见义勇为工作机构申请复核，复核决定应当在二十个工作日内作出。
期限余量 · 「自行调查核实之日起二十个工作日内」
-/
def left_2c90e5ba65c68cf70166f0c559eb126b := remaining .workday 20
theorem rule_2c90e5ba65c68cf70166f0c559eb126b (used : Nat) :
    (∃ r : Int, left_2c90e5ba65c68cf70166f0c559eb126b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_2c90e5ba65c68cf70166f0c559eb126b .workday 19, left_2c90e5ba65c68cf70166f0c559eb126b .workday 20, left_2c90e5ba65c68cf70166f0c559eb126b .workday 21, left_2c90e5ba65c68cf70166f0c559eb126b .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文
第六十二条　生产经营单位进行危险作业，违反本条例第二十一条第一款规定的，责令限期改正，处十万元以下罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081818c24da9e018c328488b812a4 := inBand 2000000 5000000
theorem rule_ff8081818c24da9e018c328488b812a4 (fen : Nat) :
    fine_ff8081818c24da9e018c328488b812a4 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081818c24da9e018c328488b812a4 1999999, fine_ff8081818c24da9e018c328488b812a4 2000000, fine_ff8081818c24da9e018c328488b812a4 5000000, fine_ff8081818c24da9e018c328488b812a4 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文
第二十六条　设立宗教院校，应当具备国务院《宗教事务条例》规定的宗教院校设立的条件，并由全省性宗教团体向省宗教事务行政管理部门提出书面申请。省宗教事务行政管理部门应当自收到申请之日起三十日内提出审查意见。对拟同意的，报国务院宗教事务行政管理部门审批；不同意的，应当予以答复。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_4028abcc612777930161283d12407c89 := remaining .day 30
theorem rule_4028abcc612777930161283d12407c89 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283d12407c89 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161283d12407c89 .day 29, left_4028abcc612777930161283d12407c89 .day 30, left_4028abcc612777930161283d12407c89 .day 31, left_4028abcc612777930161283d12407c89 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文
第二十九条　中小企业破产重整前与金融机构发生的债务，按照人民法院裁定批准的重整计划予以调整，且中小企业已经按照调整后债务履行清偿义务的，有关金融机构应当自清偿完毕之日起十日内，向国家金融信用信息基础数据库上传债务调整和清偿情况。
期限余量 · 「自清偿完毕之日起十日内」
-/
def left_ff8081817fa5e01d017fa6ccfe830636 := remaining .day 10
theorem rule_ff8081817fa5e01d017fa6ccfe830636 (used : Nat) :
    (∃ r : Int, left_ff8081817fa5e01d017fa6ccfe830636 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817fa5e01d017fa6ccfe830636 .day 9, left_ff8081817fa5e01d017fa6ccfe830636 .day 10, left_ff8081817fa5e01d017fa6ccfe830636 .day 11, left_ff8081817fa5e01d017fa6ccfe830636 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文
第二十七条　违反本办法规定，有下列行为之一的，由县级以上人民政府人民防空主管部门责令当事人限期改正违法行为，给予警告，可以按照下列规定并处罚款；造成损失的，应当依法承担民事责任：
（一）侵占人民防空工程面积不足一百平方米的，对个人处以五百元以上二千元以下罚款，对单位处以五千元以上二万元以下罚款；面积在一百平方米以上的，对个人处以二千元以上四千元以下罚款，对单位处以二万元以上四万元以下罚款；
（二）不按照国家规定的防护标准和质量标准修建人民防空工程的，对单位处以五千元以上五万元以下罚款；防空地下室不符合标准而又无法改建，或者改建后经鉴定仍达不到标准，不能使用的，在依照本项规定给予行政处罚后，由建设单位按照规定缴纳人民防空工程易地建设费，人民防空主管部门组织易地建设；
（三）违反国家规定，改变人民防空工程主体结构、拆除人民防空工程设备设施，或者采用采石、取土、爆破等方法危害人民防空工程安全和使用效能的，对个人处以五百元以上二千元以下罚款，对单位处以五千元以上二万元以下罚款，情节严重的处以二万元以上五万元以下罚款；
（四）拆除人民防空工程后拒不补建，面积不足一百平方米的，对个人处以五百元以上二千元以下罚款，对单位处以五千元以上二万元以下罚款；面积在一百平方米以上的，对个人处以二千元以上五千元以下罚款，对单位处以二万元以上五万元以下罚款；
（五）占用人民防空通信专用频率、使用与防空警报相同的音响信号或者擅自拆除人民防空通信、警报设备设施的，对个人处以五百元以上二千元以下罚款，情节严重的，处以二千元以上五千元以下罚款；对单位处以五千元以上二万元以下罚款，情节严重的，处以二万元以上五万元以下罚款；
（六）阻挠安装人民防空通信、警报设施，拒不改正的，对个人处以五百元以上二千元以下罚款，对单位处以五千元以上二万元以下罚款；
（七）向人民防空工程内排水、排放有害气体或者倾倒废弃物的，对个人处以五百元以上二千元以下罚款，情节严重的，处以二千元以上五千元以下罚款；对单位处以五千元以上二万元以下罚款，情节严重的，处以二万元以上五万元以下罚款。
罚款区间 · 「二万元以上四万元以下罚款」
-/
def fine_4028abcc6127779301612841eb74016e := inBand 2000000 4000000
theorem rule_4028abcc6127779301612841eb74016e (fen : Nat) :
    fine_4028abcc6127779301612841eb74016e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 2000000 :=
  offset_iff 2000000 4000000 fen (by decide)
example : (fine_4028abcc6127779301612841eb74016e 1999999, fine_4028abcc6127779301612841eb74016e 2000000, fine_4028abcc6127779301612841eb74016e 4000000, fine_4028abcc6127779301612841eb74016e 4000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文
第十条　实行家庭承包的，依法向登记机构申请土地承包经营权登记；以其他方式承包的，依法向登记机构申请土地经营权登记。
实行家庭承包的土地承包合同生效后，发包方应在三十个工作日内，将土地承包方案、承包方及承包土地的详细情况、土地承包合同等材料报乡（镇）人民政府、街道办事处初审后，报县级农村土地承包主管部门审核。经审核合格的，设区的市或者县（市、区）不动产登记机构依法向承包方颁发不动产权属证书，并登记造册，确认土地承包经营权。不动产权属证书应当列明享有土地承包经营权的全部家庭成员。
不动产权属证书应当发到农户，任何单位和个人不得代为保管或者扣留。
流转期限为五年以上的土地经营权，以及互换、转让土地承包经营权，当事人可以向登记机构申请登记；未经登记，不得对抗善意第三人。
不动产权属证书丢失、损毁，需要补发、换发证书的，设区的市或者县（市、区）不动产登记机构应当按规定予以办理。
期限余量 · 「三十个工作日内」
-/
def left_ff8081818def544c018e54a8366a3c09 := remaining .workday 30
theorem rule_ff8081818def544c018e54a8366a3c09 (used : Nat) :
    (∃ r : Int, left_ff8081818def544c018e54a8366a3c09 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff8081818def544c018e54a8366a3c09 .workday 29, left_ff8081818def544c018e54a8366a3c09 .workday 30, left_ff8081818def544c018e54a8366a3c09 .workday 31, left_ff8081818def544c018e54a8366a3c09 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文
第五十七条　违反本办法第三十四条第二款、第三款，未按照规定处理或者随意弃置病死动物、病害动物产品的，由县级以上农业农村行政主管部门责令改正，处五千元以上三万元以下罚款；情节严重的，责令停业整顿，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081818345fb9201835a2a619747bc := inBand 5000000 10000000
theorem rule_ff8081818345fb9201835a2a619747bc (fen : Nat) :
    fine_ff8081818345fb9201835a2a619747bc fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818345fb9201835a2a619747bc 4999999, fine_ff8081818345fb9201835a2a619747bc 5000000, fine_ff8081818345fb9201835a2a619747bc 10000000, fine_ff8081818345fb9201835a2a619747bc 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文
第三十七条　省、设区的市人民政府规章应当在公布之日起三十日内报国务院备案，同时报本级人民代表大会常务委员会备案。设区的市人民政府制定的规章应当同时报省人民代表大会常务委员会和省人民政府备案。
期限余量 · 「三十日内」
-/
def left_ff808181989c88400198a105a8842346 := remaining .day 30
theorem rule_ff808181989c88400198a105a8842346 (used : Nat) :
    (∃ r : Int, left_ff808181989c88400198a105a8842346 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181989c88400198a105a8842346 .day 29, left_ff808181989c88400198a105a8842346 .day 30, left_ff808181989c88400198a105a8842346 .day 31, left_ff808181989c88400198a105a8842346 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文
第十一条　国土空间规划的组织编制机关应当自收到批准文件之日起三十日内，通过门户网站等形式依法向社会公开，其中城镇开发边界外的乡村地区的村庄规划还应当在政务公开栏、村务公开栏等显著位置向社会公开。
期限余量 · 「自收到批准文件之日起三十日内」
-/
def left_ff80818186024faf01860b0c6afd3ab6 := remaining .day 30
theorem rule_ff80818186024faf01860b0c6afd3ab6 (used : Nat) :
    (∃ r : Int, left_ff80818186024faf01860b0c6afd3ab6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818186024faf01860b0c6afd3ab6 .day 29, left_ff80818186024faf01860b0c6afd3ab6 .day 30, left_ff80818186024faf01860b0c6afd3ab6 .day 31, left_ff80818186024faf01860b0c6afd3ab6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文
第四条　归侨、侨眷的身份，由其常住户口所在地的县级以上人民政府负责侨务工作的机构根据本人申请审核认定。
申请认定归侨、侨眷身份的，应当提供书面申请、档案资料、有效证件、亲属关系证明等有关材料。县级以上人民政府负责侨务工作的机构应当在十个工作日内，对符合条件的申请出具归侨、侨眷身份认定书面材料；对不符合条件的申请书面告知申请人。
期限余量 · 「十个工作日内」
-/
def left_4028abcc6127779301612844caa00435 := remaining .workday 10
theorem rule_4028abcc6127779301612844caa00435 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612844caa00435 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc6127779301612844caa00435 .workday 9, left_4028abcc6127779301612844caa00435 .workday 10, left_4028abcc6127779301612844caa00435 .workday 11, left_4028abcc6127779301612844caa00435 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文
第三十二条　受托人违反慈善信托文件义务，或者出现依法解散、法定资格丧失、被依法撤销、被宣告破产或者其他难以履行职责的情形的，委托人可以变更受托人。
根据慈善信托文件的约定或者经委托人同意，可以增加新的委托人、信托财产，或者变更受益人范围及其选定程序和方法等信托事项。
按照前两款规定变更受托人或者信托事项的，受托人应当自变更之日起七日内向原备案的民政部门重新备案。
期限余量 · 「自变更之日起七日内」
-/
def left_ff8080816fbc57c10171295dfc6e3abe := remaining .day 7
theorem rule_ff8080816fbc57c10171295dfc6e3abe (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c10171295dfc6e3abe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8080816fbc57c10171295dfc6e3abe .day 6, left_ff8080816fbc57c10171295dfc6e3abe .day 7, left_ff8080816fbc57c10171295dfc6e3abe .day 8, left_ff8080816fbc57c10171295dfc6e3abe .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第五十六条　招标人应当自中标通知书发出之日起三十日内，与中标人按照招标文件、投标文件订立书面合同。
订立合同时，招标人和中标人均不得向对方提出招标文件以外的要求；不得另外订立违反招标文件、投标文件实质性内容的协议；不得对招标文件、投标文件中质量、报价等实质性内容进行修改。
期限余量 · 「自中标通知书发出之日起三十日内」
-/
def left_4028abcc61277793016127d4f42113f9 := remaining .day 30
theorem rule_4028abcc61277793016127d4f42113f9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d4f42113f9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d4f42113f9 .day 29, left_4028abcc61277793016127d4f42113f9 .day 30, left_4028abcc61277793016127d4f42113f9 .day 31, left_4028abcc61277793016127d4f42113f9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文
第三十五条　师范学校的毕业生服务期未满自行从事非教育教学工作的，由教育行政部门责令改正；拒不改正的，追缴其在校期间的培养费和专业奖学金，并对其离开教育教学岗位以后的聘用单位处三万元以上五万元以下的罚款。追缴资金和罚款上缴同级财政，用于发展教育事业。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161283606d275ec := inBand 3000000 5000000
theorem rule_4028abcc612777930161283606d275ec (fen : Nat) :
    fine_4028abcc612777930161283606d275ec fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161283606d275ec 2999999, fine_4028abcc612777930161283606d275ec 3000000, fine_4028abcc612777930161283606d275ec 5000000, fine_4028abcc612777930161283606d275ec 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文
第六十五条　密切接触未成年人的单位违反本办法第二十七条规定，未履行查询义务，或者招用、继续聘用具有相关违法犯罪记录人员的，由教育、人力资源和社会保障、市场监督管理等部门按照职责分工责令限期改正，给予警告，并处五万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿或者吊销营业执照、吊销相关许可证，并处五万元以上五十万元以下罚款，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819014ec3f019058903a5f3d34 := inBand 5000000 50000000
theorem rule_ff8081819014ec3f019058903a5f3d34 (fen : Nat) :
    fine_ff8081819014ec3f019058903a5f3d34 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819014ec3f019058903a5f3d34 4999999, fine_ff8081819014ec3f019058903a5f3d34 5000000, fine_ff8081819014ec3f019058903a5f3d34 50000000, fine_ff8081819014ec3f019058903a5f3d34 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文
第十五条　村民委员会应当自新一届村民委员会产生之日起十日内，完成工作移交。移交工作由村民选举委员会主持，乡镇人民政府监督。
期限余量 · 「自新一届村民委员会产生之日起十日内」
-/
def left_ff8081817fbb5c82017fd50321f048a1 := remaining .day 10
theorem rule_ff8081817fbb5c82017fd50321f048a1 (used : Nat) :
    (∃ r : Int, left_ff8081817fbb5c82017fd50321f048a1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817fbb5c82017fd50321f048a1 .day 9, left_ff8081817fbb5c82017fd50321f048a1 .day 10, left_ff8081817fbb5c82017fd50321f048a1 .day 11, left_ff8081817fbb5c82017fd50321f048a1 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文
第三十九条　母婴保健服务机构违反本办法规定，未按规定报告孕产妇死亡、婴儿死亡以及新生儿出生缺陷情况的，由县级以上卫生健康主管部门责令改正，并对直接负责的主管人员和其他直接责任人员处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff80818199e72aa4019a342a2b7d5136 := inBand 10000 50000
theorem rule_ff80818199e72aa4019a342a2b7d5136 (fen : Nat) :
    fine_ff80818199e72aa4019a342a2b7d5136 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff80818199e72aa4019a342a2b7d5136 9999, fine_ff80818199e72aa4019a342a2b7d5136 10000, fine_ff80818199e72aa4019a342a2b7d5136 50000, fine_ff80818199e72aa4019a342a2b7d5136 50001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文
第十三条　县级以上水行政主管部门应当自受理水工程建设规划同意书申请之日起二十个工作日内审查完毕，并将审查结果书面通知建设单位。二十个工作日内不能作出决定的，经本机关负责人批准，可以延长十个工作日，并应当将延长期限的理由告知建设单位。
期限余量 · 「自受理水工程建设规划同意书申请之日起二十个工作日内」
-/
def left_ff8081818e750bc6018ee0a3294716e2 := remaining .workday 20
theorem rule_ff8081818e750bc6018ee0a3294716e2 (used : Nat) :
    (∃ r : Int, left_ff8081818e750bc6018ee0a3294716e2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081818e750bc6018ee0a3294716e2 .workday 19, left_ff8081818e750bc6018ee0a3294716e2 .workday 20, left_ff8081818e750bc6018ee0a3294716e2 .workday 21, left_ff8081818e750bc6018ee0a3294716e2 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文
第十一条　渔业行政主管部门应当自受理养殖申请之日起二十日内，做出是否提交本级人民政府核发养殖证的意见。
县级以上人民政府应当自收到渔业行政主管部门的意见之日起二十日内，做出是否核发养殖证的决定；不予核发养殖证的，应当书面告知申请人。
期限余量 · 「自受理养殖申请之日起二十日内」
-/
def left_ff8081818e750aac018eb676a65a487c := remaining .day 20
theorem rule_ff8081818e750aac018eb676a65a487c (used : Nat) :
    (∃ r : Int, left_ff8081818e750aac018eb676a65a487c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818e750aac018eb676a65a487c .day 19, left_ff8081818e750aac018eb676a65a487c .day 20, left_ff8081818e750aac018eb676a65a487c .day 21, left_ff8081818e750aac018eb676a65a487c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文
第三十四条　医疗机构为用血者提供虚假用血证明的，由县级以上卫生行政部门责令改正，处以一千元以上五千元以下的罚款，对直接负责的主管人员和其他直接责任人员，依法给予行政处分。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_4028abcc61277793016127dbb53e1a88 := inBand 100000 500000
theorem rule_4028abcc61277793016127dbb53e1a88 (fen : Nat) :
    fine_4028abcc61277793016127dbb53e1a88 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127dbb53e1a88 99999, fine_4028abcc61277793016127dbb53e1a88 100000, fine_4028abcc61277793016127dbb53e1a88 500000, fine_4028abcc61277793016127dbb53e1a88 500001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文
第三十七条　社区戒毒、社区康复人员应当自收到公安机关社区戒毒决定书、社区康复决定书之日起十五日内，到执行地乡（镇）人民政府、街道办事处的社区戒毒、社区康复工作机构报到。
社区戒毒、社区康复人员无正当理由逾期不报到的，视为拒绝接受社区戒毒、社区康复。社区戒毒、社区康复工作机构应当在其报到时限逾期后三日内通报作出社区戒毒、社区康复决定的公安机关以及执行地公安机关。
期限余量 · 「自收到公安机关社区戒毒决定书、社区康复决定书之日起十五日内」
-/
def left_ff80818186024faf01860af93dc438a0 := remaining .day 15
theorem rule_ff80818186024faf01860af93dc438a0 (used : Nat) :
    (∃ r : Int, left_ff80818186024faf01860af93dc438a0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818186024faf01860af93dc438a0 .day 14, left_ff80818186024faf01860af93dc438a0 .day 15, left_ff80818186024faf01860af93dc438a0 .day 16, left_ff80818186024faf01860af93dc438a0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文
第三十五条　违反本办法第二十七条第二款规定的，由县级以上农业农村行政主管部门责令改正，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff80808177e75f8801785e8fa1fd0363 := inBand 200000 2000000
theorem rule_ff80808177e75f8801785e8fa1fd0363 (fen : Nat) :
    fine_ff80808177e75f8801785e8fa1fd0363 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80808177e75f8801785e8fa1fd0363 199999, fine_ff80808177e75f8801785e8fa1fd0363 200000, fine_ff80808177e75f8801785e8fa1fd0363 2000000, fine_ff80808177e75f8801785e8fa1fd0363 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文
第十七条　国家行政机关、社会团体有虚报、瞒报、伪造、篡改、拒报或屡次迟报统计资料行为之一的，由县级以上人民政府统计机构责令改正，予以通报批评，情节严重的，提请监察部门对负有直接责任的主管人员和其他直接责任人员依法给予行政处分。
企业事业组织、个体工商户有前款违法行为之一的，由县级以上人民政府统计机构予以警告，并可对企业事业组织处以五百元以上五千元以下罚款，情节严重的处五千元以上五万元以下罚款；对个体工商户视情节轻重处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_4028abcc61277793016127c510b105e5 := inBand 20000 200000
theorem rule_4028abcc61277793016127c510b105e5 (fen : Nat) :
    fine_4028abcc61277793016127c510b105e5 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_4028abcc61277793016127c510b105e5 19999, fine_4028abcc61277793016127c510b105e5 20000, fine_4028abcc61277793016127c510b105e5 200000, fine_4028abcc61277793016127c510b105e5 200001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文
第五十二条　违反本办法第四十三条规定，破坏用于草原建设的围栏、引水工程和草原保护标志等设施的，由县级草原行政主管部门责令限期修复，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181907350630190ed1e3b0e26d1 := inBand 100000 500000
theorem rule_ff808181907350630190ed1e3b0e26d1 (fen : Nat) :
    fine_ff808181907350630190ed1e3b0e26d1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181907350630190ed1e3b0e26d1 99999, fine_ff808181907350630190ed1e3b0e26d1 100000, fine_ff808181907350630190ed1e3b0e26d1 500000, fine_ff808181907350630190ed1e3b0e26d1 500001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第八条　已注册登记的机动车更换发动机、加装其他燃料系统、更换车身或者车架、改变车身颜色、改变营运或者非营运性质的，机动车所有人应当在变更后十日内，向县级以上公安机关交通管理部门申请变更登记、交验机动车。
县级以上公安机关交通管理部门自受理申请之日起一日内确认机动车，审查相关证明文件，收回原行驶证，核发新行驶证。
变更后的机动车未按期限换领新行驶证的，不得继续行驶。
期限余量 · 「自受理申请之日起一日内」
-/
def left_4028abcc6127779301612842311b01b4 := remaining .day 1
theorem rule_4028abcc6127779301612842311b01b4 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612842311b01b4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (left_4028abcc6127779301612842311b01b4 .day 0, left_4028abcc6127779301612842311b01b4 .day 1, left_4028abcc6127779301612842311b01b4 .day 2, left_4028abcc6127779301612842311b01b4 .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文
第三十三条　违反本办法第二十一条规定，进行营利性治沙活动，造成土地沙化加重的，由县级以上林业行政主管部门责令停止违法行为，可以并处每公顷五千元以上五万元以下的罚款；造成固定、半固定沙地退化为流动沙地的，由县级以上林业行政主管部门责令停止违法行为，并处每公顷三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def fine_ff8081817fc0f0f0017fd5014bfe1497 := inBand 3000000 5000000
theorem rule_ff8081817fc0f0f0017fd5014bfe1497 (fen : Nat) :
    fine_ff8081817fc0f0f0017fd5014bfe1497 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8081817fc0f0f0017fd5014bfe1497 2999999, fine_ff8081817fc0f0f0017fd5014bfe1497 3000000, fine_ff8081817fc0f0f0017fd5014bfe1497 5000000, fine_ff8081817fc0f0f0017fd5014bfe1497 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文
第十二条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知书之日起三日内，向同级人民政府申请复议。人民政府应当自接到申请复议书之日起三日内做出决定，答复申请人并同时告知主管机关。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_4028abcc612777930161283e3d767dba := remaining .day 3
theorem rule_4028abcc612777930161283e3d767dba (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283e3d767dba .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161283e3d767dba .day 2, left_4028abcc612777930161283e3d767dba .day 3, left_4028abcc612777930161283e3d767dba .day 4, left_4028abcc612777930161283e3d767dba .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文
第二十条　违反本条例第十二条第（二）项规定，损坏、擅自移动封山禁牧区域界桩、围栏和标牌的，由县级以上林业行政主管部门或者其他有行政处罚权的机构责令恢复原状；逾期不恢复的，处二百元以上一千元以下的罚款，由林业行政主管部门代为恢复，所需费用由违法者支付。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff808081736ba74201743438e3467a63 := inBand 20000 100000
theorem rule_ff808081736ba74201743438e3467a63 (fen : Nat) :
    fine_ff808081736ba74201743438e3467a63 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808081736ba74201743438e3467a63 19999, fine_ff808081736ba74201743438e3467a63 20000, fine_ff808081736ba74201743438e3467a63 100000, fine_ff808081736ba74201743438e3467a63 100001) =
    (false, true, true, false) := by decide

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文
第六十一条　违反本条例第三十条第（四）项规定，为无合法身份证明的劳动者提供人力资源中介服务的，由人力资源和社会保障行政部门予以警告，没收违法所得；情节严重的，可并处五千元以上一万元以下罚款。
违反本条例第三十条第（七）项规定，以暴力、胁迫、欺诈等方式进行人力资源中介服务活动的，由人力资源和社会保障行政部门责令改正，没收违法所得，并处一万元以上五万元以下的罚款；情节严重的，吊销人力资源中介服务许可证，并处五万元以上十万元以下的罚款；给劳动者造成人身损害的，应当依法予以赔偿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817fc0f0f0017fd50af097164f := inBand 1000000 5000000
theorem rule_ff8081817fc0f0f0017fd50af097164f (fen : Nat) :
    fine_ff8081817fc0f0f0017fd50af097164f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817fc0f0f0017fd50af097164f 999999, fine_ff8081817fc0f0f0017fd50af097164f 1000000, fine_ff8081817fc0f0f0017fd50af097164f 5000000, fine_ff8081817fc0f0f0017fd50af097164f 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文
第十八条　工会劳动法律监督委员会、工会劳动法律监督员发现用人单位违反劳动法律法规，侵害职工合法权益的线索应当登记，属于工会劳动法律监督范围的，自登记之日起三十日内完成调查。
工会劳动法律监督委员会、工会劳动法律监督员发现用人单位违反劳动法律法规，侵害职工合法权益，应当组织用人单位和职工进行协商，经协商解决不成的，由其所属工会向用人单位发出《工会劳动法律监督提示函》，根据需要也可以由该工会提请上一级工会发出《工会劳动法律监督提示函》，用人单位在收到《工会劳动法律监督提示函》之日起十日内应当作出书面说明。
经《工会劳动法律监督提示函》提示或者协商无效的，由其所属工会向用人单位发出《工会劳动法律监督意见书》，根据需要也可以由该工会提请上一级工会向用人单位发出《工会劳动法律监督意见书》。
用人单位收到或者应当收到《工会劳动法律监督意见书》之日起三十日内，应当作出书面答复。未在规定期限内答复或者无正当理由拒不改正的，由县级以上总工会向同级人力资源社会保障部门等相关部门发出《工会劳动法律监督建议书》，并移交相关资料。
县级以上总工会就本行政区域劳动领域存在的普遍性问题或者可能存在的风险，可以发布《工会劳动法律监督提示函》。
期限余量 · 「自登记之日起三十日内」
-/
def left_ff808181927f0931019347a4d6c67480 := remaining .day 30
theorem rule_ff808181927f0931019347a4d6c67480 (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019347a4d6c67480 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0931019347a4d6c67480 .day 29, left_ff808181927f0931019347a4d6c67480 .day 30, left_ff808181927f0931019347a4d6c67480 .day 31, left_ff808181927f0931019347a4d6c67480 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文
第三十六条　违反本条例第二十条第（二）项规定，在延安革命旧址保护范围内排放污水、挖砂取土取石、修建坟墓、倾倒垃圾及其他废弃物的，由县级以上文物行政主管部门责令限期改正或者恢复原状，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff808081736bb19d0173c33012842859 := inBand 20000 100000
theorem rule_ff808081736bb19d0173c33012842859 (fen : Nat) :
    fine_ff808081736bb19d0173c33012842859 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808081736bb19d0173c33012842859 19999, fine_ff808081736bb19d0173c33012842859 20000, fine_ff808081736bb19d0173c33012842859 100000, fine_ff808081736bb19d0173c33012842859 100001) =
    (false, true, true, false) := by decide

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文
第三十一条　违反本条例第十八条第二款规定，保护管理责任人未按重点保护建筑保护类别要求进行修缮、保养的，由设区的市、县（市）负责建筑保护的部门责令改正，可以处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819c46fcc5019c4f9bae2b2c35 := inBand 1000000 10000000
theorem rule_ff8081819c46fcc5019c4f9bae2b2c35 (fen : Nat) :
    fine_ff8081819c46fcc5019c4f9bae2b2c35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819c46fcc5019c4f9bae2b2c35 999999, fine_ff8081819c46fcc5019c4f9bae2b2c35 1000000, fine_ff8081819c46fcc5019c4f9bae2b2c35 10000000, fine_ff8081819c46fcc5019c4f9bae2b2c35 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文
第三十三条　建设单位应当自建设工程竣工验收合格之日起十五日内，向住房和城乡建设主管部门或者其他有关部门备案。
住房和城乡建设主管部门或者其他有关部门发现建设单位在竣工验收过程中有违反国家有关建设工程质量管理规定行为的，责令停止使用，重新组织竣工验收。
期限余量 · 「自建设工程竣工验收合格之日起十五日内」
-/
def left_ff808181927f0931019400cb53d07f96 := remaining .day 15
theorem rule_ff808181927f0931019400cb53d07f96 (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019400cb53d07f96 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0931019400cb53d07f96 .day 14, left_ff808181927f0931019400cb53d07f96 .day 15, left_ff808181927f0931019400cb53d07f96 .day 16, left_ff808181927f0931019400cb53d07f96 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第十九条　建设工程竣工验收由建设单位组织。建设单位应当自收到建设工程竣工报告之日起二十日内组织勘察、设计、施工、工程监理等单位进行验收。
建筑工程竣工验收合格后，建设单位应当在建筑物明显部位设置永久性标牌，载明建设、勘察、设计、施工、监理单位名称和项目负责人姓名。
建设工程经验收合格的，方可交付使用。
期限余量 · 「自收到建设工程竣工报告之日起二十日内」
-/
def left_ff808181907350630190ed1e3b0126c8 := remaining .day 20
theorem rule_ff808181907350630190ed1e3b0126c8 (used : Nat) :
    (∃ r : Int, left_ff808181907350630190ed1e3b0126c8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181907350630190ed1e3b0126c8 .day 19, left_ff808181907350630190ed1e3b0126c8 .day 20, left_ff808181907350630190ed1e3b0126c8 .day 21, left_ff808181907350630190ed1e3b0126c8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文
第四十二条　机关、团体、企业事业组织拒绝完成征兵任务的，阻挠公民履行兵役义务的，或者有其他妨害征兵工作行为的，由县级以上人民政府责令改正，并可以处以一万元以上五万元以下罚款；对单位负有责任的领导人员、直接负责的主管人员和其他直接责任人员，依法给予警告或者通报批评，并可以处以一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819fad4019019fc6b1817c6f70 := inBand 1000000 5000000
theorem rule_ff8081819fad4019019fc6b1817c6f70 (fen : Nat) :
    fine_ff8081819fad4019019fc6b1817c6f70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819fad4019019fc6b1817c6f70 999999, fine_ff8081819fad4019019fc6b1817c6f70 1000000, fine_ff8081819fad4019019fc6b1817c6f70 5000000, fine_ff8081819fad4019019fc6b1817c6f70 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第五十条　人民法院、人民检察院、公安机关、国家安全机关或者其他有关部门对律师的违法违规行为向司法行政部门、律师协会提出处罚、处分建议的，司法行政部门、律师协会应当自作出处理决定之日起七日内通报提出建议的机关。
期限余量 · 「自作出处理决定之日起七日内」
-/
def left_ff80818186024faf01860b04b2583a2b := remaining .day 7
theorem rule_ff80818186024faf01860b04b2583a2b (used : Nat) :
    (∃ r : Int, left_ff80818186024faf01860b04b2583a2b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818186024faf01860b04b2583a2b .day 6, left_ff80818186024faf01860b04b2583a2b .day 7, left_ff80818186024faf01860b04b2583a2b .day 8, left_ff80818186024faf01860b04b2583a2b .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文
第五十八条　违反本条例规定，商品包装超过国家和本省规定标准的，由市场监督管理部门责令生产者限期改正；逾期未改的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817fc0f0f0017fd4fae0a7133e := inBand 500000 5000000
theorem rule_ff8081817fc0f0f0017fd4fae0a7133e (fen : Nat) :
    fine_ff8081817fc0f0f0017fd4fae0a7133e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817fc0f0f0017fd4fae0a7133e 499999, fine_ff8081817fc0f0f0017fd4fae0a7133e 500000, fine_ff8081817fc0f0f0017fd4fae0a7133e 5000000, fine_ff8081817fc0f0f0017fd4fae0a7133e 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文
第三十八条　违反本条例第十五条第二款规定，调试单位未按规定要求进行调试，导致工作人员和公众受到意外照射，尚未造成辐射事故的，由县级以上生态环境主管部门责令改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819fad31e2019fc6ef6a79652f := inBand 1000000 5000000
theorem rule_ff8081819fad31e2019fc6ef6a79652f (fen : Nat) :
    fine_ff8081819fad31e2019fc6ef6a79652f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819fad31e2019fc6ef6a79652f 999999, fine_ff8081819fad31e2019fc6ef6a79652f 1000000, fine_ff8081819fad31e2019fc6ef6a79652f 5000000, fine_ff8081819fad31e2019fc6ef6a79652f 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文
第二十三条　违反本条例第十六条第四款规定，伪造、转让、出租、涂改新型墙体材料产品认定证书的，由建设行政主管部门处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff8081817fbb5c82017fd4fbdf49477b := inBand 3000000 5000000
theorem rule_ff8081817fbb5c82017fd4fbdf49477b (fen : Nat) :
    fine_ff8081817fbb5c82017fd4fbdf49477b fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8081817fbb5c82017fd4fbdf49477b 2999999, fine_ff8081817fbb5c82017fd4fbdf49477b 3000000, fine_ff8081817fbb5c82017fd4fbdf49477b 5000000, fine_ff8081817fbb5c82017fd4fbdf49477b 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第七十八条　旅游客运经营者及其从业人员违反本条例第四十二条第二款规定的，由县级以上交通运输部门责令改正，处一千元以上三千元以下罚款；情节严重的由原许可机关吊销道路运输经营许可证。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff808081736bb19d017434b9cef97fe3 := inBand 100000 300000
theorem rule_ff808081736bb19d017434b9cef97fe3 (fen : Nat) :
    fine_ff808081736bb19d017434b9cef97fe3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808081736bb19d017434b9cef97fe3 99999, fine_ff808081736bb19d017434b9cef97fe3 100000, fine_ff808081736bb19d017434b9cef97fe3 300000, fine_ff808081736bb19d017434b9cef97fe3 300001) =
    (false, true, true, false) := by decide

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文
第四十条　违反本条例规定，妨碍无线电监测设施正常运行的，由省无线电主管部门或者其派出机构责令改正；拒不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819aedd494019b2169e94e6295 := inBand 100000 1000000
theorem rule_ff8081819aedd494019b2169e94e6295 (fen : Nat) :
    fine_ff8081819aedd494019b2169e94e6295 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819aedd494019b2169e94e6295 99999, fine_ff8081819aedd494019b2169e94e6295 100000, fine_ff8081819aedd494019b2169e94e6295 1000000, fine_ff8081819aedd494019b2169e94e6295 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第十五条　〔选民名单公布〕登记参加选举的村民名单应当在选举日的二十日前由村民选举委员会公布。村民对公布的选民名单有异议的，应当自名单公布之日起五日内向村民选举委员会提出，村民选举委员会应当自收到异议之日起三日内做出处理决定，并公布处理结果。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff8081818def4e1c018e54d75a4e7db6 := remaining .day 5
theorem rule_ff8081818def4e1c018e54d75a4e7db6 (used : Nat) :
    (∃ r : Int, left_ff8081818def4e1c018e54d75a4e7db6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818def4e1c018e54d75a4e7db6 .day 4, left_ff8081818def4e1c018e54d75a4e7db6 .day 5, left_ff8081818def4e1c018e54d75a4e7db6 .day 6, left_ff8081818def4e1c018e54d75a4e7db6 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文
第五十四条　违反本条例第三十条第二款规定，从疫区或者经疫区运输林木种苗及其繁殖材料、松木及其制品的车辆，途经本省中途驶离高速公路的，对货物进行销毁处理，对运输工具及包装物进行除害处理，费用由货主或者承运人承担，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808081752b7d4301768a635e2f1b42 := inBand 1000000 5000000
theorem rule_ff808081752b7d4301768a635e2f1b42 (fen : Nat) :
    fine_ff808081752b7d4301768a635e2f1b42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081752b7d4301768a635e2f1b42 999999, fine_ff808081752b7d4301768a635e2f1b42 1000000, fine_ff808081752b7d4301768a635e2f1b42 5000000, fine_ff808081752b7d4301768a635e2f1b42 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文
第五十四条　违反本条例第三十七条第二款规定，使用保鲜剂、防腐剂、着色剂、调香调味剂等添加剂、添加物或者使用对果品质量安全造成危害的非法方法和手段贮藏、加工果品的，由农业、食品药品监督管理部门依据各自职责，责令停止违法行为，对被污染的果品进行无害化处理，对不能进行无害化处理的监督销毁；没收违法所得，并处五千元以上二万元以下罚款；给消费者造成损害的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_2c90e5ba64fa82060165b1b9305411fa := inBand 500000 2000000
theorem rule_2c90e5ba64fa82060165b1b9305411fa (fen : Nat) :
    fine_2c90e5ba64fa82060165b1b9305411fa fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_2c90e5ba64fa82060165b1b9305411fa 499999, fine_2c90e5ba64fa82060165b1b9305411fa 500000, fine_2c90e5ba64fa82060165b1b9305411fa 2000000, fine_2c90e5ba64fa82060165b1b9305411fa 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文
第三十六条　违反本条例规定，有下列行为之一的，由有关主管部门对直接责任人员给予处分；并由县级以上档案行政管理部门对单位处以一万元以上十万元以下罚款；对个人处以五百元以上五千元以下罚款，责令赔偿损失；构成犯罪的，依法追究刑事责任：
（一）在利用档案馆、档案机构的档案中，损毁、丢失属于国家所有的档案的；
（二）在利用档案馆、档案机构的档案中，擅自提供、公布、销毁属于国家所有的档案的；
（三）在利用档案馆、档案机构的档案中，涂改、抽取、伪造或者擅自抄录、复制属于国家所有的档案的；
（四）擅自交换、转让属于国家所有的档案的；
（五）擅自将档案出卖、赠送给境外组织和个人的。
社会组织或者个人有前款所列第四项、第五项违法行为的，县级以上档案行政管理部门除给予罚款外，对有违法所得的应当没收违法所得，并可以依法征购所出卖、转让、交换或者赠送的档案。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808081736bb19d01743413e92f7cff := inBand 1000000 10000000
theorem rule_ff808081736bb19d01743413e92f7cff (fen : Nat) :
    fine_ff808081736bb19d01743413e92f7cff fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808081736bb19d01743413e92f7cff 999999, fine_ff808081736bb19d01743413e92f7cff 1000000, fine_ff808081736bb19d01743413e92f7cff 10000000, fine_ff808081736bb19d01743413e92f7cff 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文
第四十一条　  违反本条例第十二条第二款规定未经批准擅自设立森林公园的，由县级以上林业行政主管部门责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808081736ba742017434bafbbc7d5d := inBand 1000000 5000000
theorem rule_ff808081736ba742017434bafbbc7d5d (fen : Nat) :
    fine_ff808081736ba742017434bafbbc7d5d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081736ba742017434bafbbc7d5d 999999, fine_ff808081736ba742017434bafbbc7d5d 1000000, fine_ff808081736ba742017434bafbbc7d5d 5000000, fine_ff808081736ba742017434bafbbc7d5d 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文
第十一条　林木、林地的所有权或者使用权发生争议时，按下列权限依法处理：
（一）个人之间、个人与单位之间的争议由乡镇人民政府或者县级以上人民政府处理；
（二）单位之间的争议由县级以上人民政府处理，其中，省、设区的市所属林业单位与当地国有单位或者集体所有单位之间的争议，分别由省、设区的市人民政府处理；
（三）跨行政区域的争议，由争议各方共同的上一级人民政府处理。
当事人对有关人民政府处理决定不服的，可以在接到处理决定之日起三十日内，向人民法院起诉。
除因森林防火、林业有害生物防治、国家重大基础设施建设等需要外，在森林、林木、林地权属争议解决以前，不得砍伐有争议的林木或者改变林地现状。
期限余量 · 「三十日内」
-/
def left_ff808181971b83ab01975e8a761b0843 := remaining .day 30
theorem rule_ff808181971b83ab01975e8a761b0843 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab01975e8a761b0843 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b83ab01975e8a761b0843 .day 29, left_ff808181971b83ab01975e8a761b0843 .day 30, left_ff808181971b83ab01975e8a761b0843 .day 31, left_ff808181971b83ab01975e8a761b0843 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文
第四十五条　机关、团体、企业事业单位违反本条例规定，有下列行为之一的，由县级人民政府责令改正，并可处以三千元以上八千元以下的罚款：
（一）应当建立民兵组织、预备役部队而拒绝建立的；
（二）应当设立基层人民武装部而拒绝设立或者擅自撤销、合并基层人民武装机构的；
（三）拒绝完成民兵、预备役工作任务的；
（四）阻挠公民履行兵役义务的。
有前款行为之一的单位，其直接负责的主管人员和其他直接责任人属国家工作人员的，由其主管部门或者行政监察机关给予行政处分。
罚款区间 · 「三千元以上八千元以下的罚款」
-/
def fine_4028abcc612777930161283a3923799f := inBand 300000 800000
theorem rule_4028abcc612777930161283a3923799f (fen : Nat) :
    fine_4028abcc612777930161283a3923799f fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 500000 :=
  offset_iff 300000 800000 fen (by decide)
example : (fine_4028abcc612777930161283a3923799f 299999, fine_4028abcc612777930161283a3923799f 300000, fine_4028abcc612777930161283a3923799f 800000, fine_4028abcc612777930161283a3923799f 800001) =
    (false, true, true, false) := by decide

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文
第五十条　违反本条例规定，公共建筑所有权人、使用权人擅自改动或者损坏建筑围护结构和用能系统的，由住房城乡建设主管部门责令改正；逾期不改正的，对单位处三万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181927f1276019348c2e183426b := inBand 100000 1000000
theorem rule_ff808181927f1276019348c2e183426b (fen : Nat) :
    fine_ff808181927f1276019348c2e183426b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f1276019348c2e183426b 99999, fine_ff808181927f1276019348c2e183426b 100000, fine_ff808181927f1276019348c2e183426b 1000000, fine_ff808181927f1276019348c2e183426b 1000001) =
    (false, true, true, false) := by decide

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文
第十三条　公民、法人和其他组织获取未公开的气候资源探测资料，应当按照国家有关规定向县级以上气象主管机构提出申请。
县级以上气象主管机构应当自收到申请之日起十五日内向申请人免费提供；涉及保密内容不予提供的，应当予以说明。
期限余量 · 「自收到申请之日起十五日内」
-/
def left_2c90e5b9681cdbbd01684f1d5efc0b77 := remaining .day 15
theorem rule_2c90e5b9681cdbbd01684f1d5efc0b77 (used : Nat) :
    (∃ r : Int, left_2c90e5b9681cdbbd01684f1d5efc0b77 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5b9681cdbbd01684f1d5efc0b77 .day 14, left_2c90e5b9681cdbbd01684f1d5efc0b77 .day 15, left_2c90e5b9681cdbbd01684f1d5efc0b77 .day 16, left_2c90e5b9681cdbbd01684f1d5efc0b77 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文
第三十五条　违反本条例规定，不具备国家规定的资质从事雷电防护装置检测的，由县级以上气象主管机构责令改正，给予警告，可以处五万元以上十万元以下的罚款；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081818d170a71018d1b7e22261039 := inBand 5000000 10000000
theorem rule_ff8081818d170a71018d1b7e22261039 (fen : Nat) :
    fine_ff8081818d170a71018d1b7e22261039 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818d170a71018d1b7e22261039 4999999, fine_ff8081818d170a71018d1b7e22261039 5000000, fine_ff8081818d170a71018d1b7e22261039 10000000, fine_ff8081818d170a71018d1b7e22261039 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文
第四十六条　违反本条例规定，编造、传播虚假气象灾害信息的，由县级以上气象主管机构责令改正，给予警告，可以处二万元以上五万元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081819150458d0191970f7d5d2478 := inBand 2000000 5000000
theorem rule_ff8081819150458d0191970f7d5d2478 (fen : Nat) :
    fine_ff8081819150458d0191970f7d5d2478 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819150458d0191970f7d5d2478 1999999, fine_ff8081819150458d0191970f7d5d2478 2000000, fine_ff8081819150458d0191970f7d5d2478 5000000, fine_ff8081819150458d0191970f7d5d2478 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文
第四十九条　违反本条例规定，在专门存放地未采取防护措施倾倒砂、石、土、矸石、尾矿、废渣等的，由县级以上水行政主管部门责令停止违法行为，采取补救措施，造成水土流失的，按照倾倒数量处每立方米五元以上十元以下的罚款。
罚款区间 · 「五元以上十元以下的罚款」
-/
def fine_ff8081819014e99a01905d002c652a0d := inBand 500 1000
theorem rule_ff8081819014e99a01905d002c652a0d (fen : Nat) :
    fine_ff8081819014e99a01905d002c652a0d fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 500 :=
  offset_iff 500 1000 fen (by decide)
example : (fine_ff8081819014e99a01905d002c652a0d 499, fine_ff8081819014e99a01905d002c652a0d 500, fine_ff8081819014e99a01905d002c652a0d 1000, fine_ff8081819014e99a01905d002c652a0d 1001) =
    (false, true, true, false) := by decide

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文
第二十五条　违反本条例第十一条第一款、第十二条第二款规定，擅自开工建设水工程的，由水行政主管部门或者流域管理机构依据职权，责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除违法建筑物、构筑物；逾期不拆除的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_2c90e5ba64fa82060165b1e9563112e5 := inBand 1000000 10000000
theorem rule_2c90e5ba64fa82060165b1e9563112e5 (fen : Nat) :
    fine_2c90e5ba64fa82060165b1e9563112e5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5ba64fa82060165b1e9563112e5 999999, fine_2c90e5ba64fa82060165b1e9563112e5 1000000, fine_2c90e5ba64fa82060165b1e9563112e5 10000000, fine_2c90e5ba64fa82060165b1e9563112e5 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文
第三十三条　违反本条例第十七条、第二十一条规定，非法向社会传播水文情报预报，造成严重经济损失和不良影响，以及拒不汇交水文监测资料的，由水文机构责令停止违法行为，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808081736ba7420173f00e3d333d93 := inBand 1000000 5000000
theorem rule_ff808081736ba7420173f00e3d333d93 (fen : Nat) :
    fine_ff808081736ba7420173f00e3d333d93 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081736ba7420173f00e3d333d93 999999, fine_ff808081736ba7420173f00e3d333d93 1000000, fine_ff808081736ba7420173f00e3d333d93 5000000, fine_ff808081736ba7420173f00e3d333d93 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文
第二十九条　依法取得许可的水路运输经营者终止经营的，应当自终止经营之日起十五个工作日内向原许可机关办理注销许可手续，交回水路运输业务经营许可证件。
期限余量 · 「自终止经营之日起十五个工作日内」
-/
def left_ff80818199e72d6e019a3428dc3b3fd7 := remaining .workday 15
theorem rule_ff80818199e72d6e019a3428dc3b3fd7 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a3428dc3b3fd7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818199e72d6e019a3428dc3b3fd7 .workday 14, left_ff80818199e72d6e019a3428dc3b3fd7 .workday 15, left_ff80818199e72d6e019a3428dc3b3fd7 .workday 16, left_ff80818199e72d6e019a3428dc3b3fd7 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文
第二十九条　违反本条例规定，有下列行为之一的，由县级以上水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物或者恢复原状，处五万元以上五十万元以下罚款；逾期不拆除或者不恢复原状的，由水行政主管部门强制拆除或者代为恢复原状，所需费用由违法者承担：
（一）在河道、湖泊管理范围内建设妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；
（二）违法利用、占用河道、湖泊水域和岸线；
（三）建设跨河、穿河、穿堤、临河的工程设施，降低行洪和调蓄能力或者缩小水域面积，未建设等效替代工程或者采取其他功能补救措施。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819014efb401905cfbd164515d := inBand 5000000 50000000
theorem rule_ff8081819014efb401905cfbd164515d (fen : Nat) :
    fine_ff8081819014efb401905cfbd164515d fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819014efb401905cfbd164515d 4999999, fine_ff8081819014efb401905cfbd164515d 5000000, fine_ff8081819014efb401905cfbd164515d 50000000, fine_ff8081819014efb401905cfbd164515d 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文
第三十八条　货物运输车辆违反本条例第二十九条规定，扰乱检测秩序或者逃避检测的，由县级以上交通运输综合执法机构强制拖离或者扣留车辆，处一万元以上三万元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818199e72c4f019a342975b74144 := inBand 1000000 3000000
theorem rule_ff80818199e72c4f019a342975b74144 (fen : Nat) :
    fine_ff80818199e72c4f019a342975b74144 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818199e72c4f019a342975b74144 999999, fine_ff80818199e72c4f019a342975b74144 1000000, fine_ff80818199e72c4f019a342975b74144 3000000, fine_ff80818199e72c4f019a342975b74144 3000001) =
    (false, true, true, false) := by decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文
第三十二条　申请人或者受援人对法律援助机构不予法律援助、终止法律援助的决定有异议的，可以向设立该法律援助机构的司法行政部门提出。
司法行政部门应当自收到异议之日起五日内进行审查，作出维持法律援助机构决定或者责令法律援助机构改正的决定。
申请人或者受援人对司法行政部门维持法律援助机构决定不服的，可以依法申请行政复议或者提起行政诉讼。
期限余量 · 「自收到异议之日起五日内」
-/
def left_ff80818194a5cf290194e4b4937e1c48 := remaining .day 5
theorem rule_ff80818194a5cf290194e4b4937e1c48 (used : Nat) :
    (∃ r : Int, left_ff80818194a5cf290194e4b4937e1c48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80818194a5cf290194e4b4937e1c48 .day 4, left_ff80818194a5cf290194e4b4937e1c48 .day 5, left_ff80818194a5cf290194e4b4937e1c48 .day 6, left_ff80818194a5cf290194e4b4937e1c48 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文
第十八条　申请利用属于国家秘密基础测绘成果，提交的申请材料齐全的，测绘地理信息主管部门应当自受理之日起十日内作出是否准予提供的决定。
测绘地理信息主管部门决定准予提供的，应当以书面形式告知测绘成果的秘密等级、保密要求以及相关著作权保护要求；决定不予提供的，应当以书面形式告知理由。
期限余量 · 「自受理之日起十日内」
-/
def left_ff808181907350630190ed8de1112953 := remaining .day 10
theorem rule_ff808181907350630190ed8de1112953 (used : Nat) :
    (∃ r : Int, left_ff808181907350630190ed8de1112953 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181907350630190ed8de1112953 .day 9, left_ff808181907350630190ed8de1112953 .day 10, left_ff808181907350630190ed8de1112953 .day 11, left_ff808181907350630190ed8de1112953 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文
第五十一条　违反本条例规定，卫星导航定位基准站建设单位未报备案的，给予警告，责令限期改正；逾期不改正的，处十万元以上三十万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_ff808081736ba7420174342c3c287a3c := inBand 10000000 30000000
theorem rule_ff808081736ba7420174342c3c287a3c (fen : Nat) :
    fine_ff808081736ba7420174342c3c287a3c fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff808081736ba7420174342c3c287a3c 9999999, fine_ff808081736ba7420174342c3c287a3c 10000000, fine_ff808081736ba7420174342c3c287a3c 30000000, fine_ff808081736ba7420174342c3c287a3c 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文
第六十六条　消费者向有关行政主管部门投诉的，该部门应当自收到投诉之日起七个工作日内，予以处理并告知消费者。法律、行政法规对投诉处理时限和程序另有规定的，从其规定。
争议双方同意调解的，有关行政主管部门应当自受理投诉之日起六十日内完成调解；达成调解协议的，应当制作调解协议书。
有关行政主管部门在处理消费投诉调解过程中，发现经营者有违法行为的，应当依法作出处理决定。
期限余量 · 「自受理投诉之日起六十日内」
-/
def left_ff8081817fd98625017fe9cfc54b7de2 := remaining .day 60
theorem rule_ff8081817fd98625017fe9cfc54b7de2 (used : Nat) :
    (∃ r : Int, left_ff8081817fd98625017fe9cfc54b7de2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817fd98625017fe9cfc54b7de2 .day 59, left_ff8081817fd98625017fe9cfc54b7de2 .day 60, left_ff8081817fd98625017fe9cfc54b7de2 .day 61, left_ff8081817fd98625017fe9cfc54b7de2 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文
第七十九条　违反本条例规定，敷设电线、使用电器产品和燃气用具不符合消防安全规定，存在安全隐患的，责令限期改正，逾期未改正的，责令停止使用，可以并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181a144173201a15d9905390c99 := inBand 100000 500000
theorem rule_ff808181a144173201a15d9905390c99 (fen : Nat) :
    fine_ff808181a144173201a15d9905390c99 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181a144173201a15d9905390c99 99999, fine_ff808181a144173201a15d9905390c99 100000, fine_ff808181a144173201a15d9905390c99 500000, fine_ff808181a144173201a15d9905390c99 500001) =
    (false, true, true, false) := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文
第二十七条　价格认定机构应当自受理复核之日起三十日内出具价格认定复核决定书。另有约定的，在约定期限内作出复核决定。
期限余量 · 「自受理复核之日起三十日内」
-/
def left_ff8081818a1cb709018a2bcfb5e64e97 := remaining .day 30
theorem rule_ff8081818a1cb709018a2bcfb5e64e97 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb709018a2bcfb5e64e97 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a1cb709018a2bcfb5e64e97 .day 29, left_ff8081818a1cb709018a2bcfb5e64e97 .day 30, left_ff8081818a1cb709018a2bcfb5e64e97 .day 31, left_ff8081818a1cb709018a2bcfb5e64e97 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文
第二十一条　违反本条例第十五条规定的，由县级以上民族事务行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_4028abcc61277793016127dcba261b82 := inBand 5000 20000
theorem rule_4028abcc61277793016127dcba261b82 (fen : Nat) :
    fine_4028abcc61277793016127dcba261b82 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc61277793016127dcba261b82 4999, fine_4028abcc61277793016127dcba261b82 5000, fine_4028abcc61277793016127dcba261b82 20000, fine_4028abcc61277793016127dcba261b82 20001) =
    (false, true, true, false) := by decide

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文
第一百一十条　违反本条例第六十二条规定，未依法取得排污许可证排放水污染物的，由县级以上生态环境主管部门责令改正，处二十万元以上一百万元以下的罚款，并可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def fine_ff808181a1440cda01a15dd28c7c7a6e := inBand 20000000 100000000
theorem rule_ff808181a1440cda01a15dd28c7c7a6e (fen : Nat) :
    fine_ff808181a1440cda01a15dd28c7c7a6e fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (fine_ff808181a1440cda01a15dd28c7c7a6e 19999999, fine_ff808181a1440cda01a15dd28c7c7a6e 20000000, fine_ff808181a1440cda01a15dd28c7c7a6e 100000000, fine_ff808181a1440cda01a15dd28c7c7a6e 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文
第五十二条　建设项目占用重要湿地，未依照本条例第二十条规定恢复、重建湿地的，由县级以上林业主管部门责令限期恢复、重建湿地；逾期未改正的，由县级以上林业主管部门委托他人代为履行，所需费用由违法行为人承担，并按照占用湿地的面积，处每平方米五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819fad31e2019fc6f16409654a := inBand 50000 200000
theorem rule_ff8081819fad31e2019fc6f16409654a (fen : Nat) :
    fine_ff8081819fad31e2019fc6f16409654a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819fad31e2019fc6f16409654a 49999, fine_ff8081819fad31e2019fc6f16409654a 50000, fine_ff8081819fad31e2019fc6f16409654a 200000, fine_ff8081819fad31e2019fc6f16409654a 200001) =
    (false, true, true, false) := by decide

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文
第四十四条　违反本条例第二十五条第一款规定，外排矿井水主要水污染物未达到地表水环境质量标准的，由县级以上生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有审批权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819fad31e2019fee64eb760ead := inBand 10000000 100000000
theorem rule_ff8081819fad31e2019fee64eb760ead (fen : Nat) :
    fine_ff8081819fad31e2019fee64eb760ead fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819fad31e2019fee64eb760ead 9999999, fine_ff8081819fad31e2019fee64eb760ead 10000000, fine_ff8081819fad31e2019fee64eb760ead 100000000, fine_ff8081819fad31e2019fee64eb760ead 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第十九条　申请燃气经营许可的企业，应当向设区的市以上燃气管理部门提出书面申请。燃气管理部门应当自受理申请之日起二十日内做出决定。不予许可的，应当书面通知申请人并说明理由。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8081819c46f9bb019c4f9b92282def := remaining .day 20
theorem rule_ff8081819c46f9bb019c4f9b92282def (used : Nat) :
    (∃ r : Int, left_ff8081819c46f9bb019c4f9b92282def .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819c46f9bb019c4f9b92282def .day 19, left_ff8081819c46f9bb019c4f9b92282def .day 20, left_ff8081819c46f9bb019c4f9b92282def .day 21, left_ff8081819c46f9bb019c4f9b92282def .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文
第三十一条　违反本条例第十八条禁止吸烟场所所在单位对吸烟管理不力的，由县级以上卫生和计划生育行政主管部门对管理单位处以一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8080816eb1afb8016eba1e28836106 := inBand 10000 100000
theorem rule_ff8080816eb1afb8016eba1e28836106 (fen : Nat) :
    fine_ff8080816eb1afb8016eba1e28836106 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8080816eb1afb8016eba1e28836106 9999, fine_ff8080816eb1afb8016eba1e28836106 10000, fine_ff8080816eb1afb8016eba1e28836106 100000, fine_ff8080816eb1afb8016eba1e28836106 100001) =
    (false, true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第三十七条　业主大会筹备组应当自成立之日起九十日内，组织召开首次业主大会会议，并选举产生业主委员会。因特殊情况未能在九十日内组织召开首次业主大会会议的，可以延长三十日。
业主大会筹备组应当自业主委员会选举产生之日起，向业主委员会移交本条例第三十三条规定的资料，并终止活动。
期限余量 · 「自成立之日起九十日内」
-/
def left_ff8081817f420ac8017f79dd2f0b0753 := remaining .day 90
theorem rule_ff8081817f420ac8017f79dd2f0b0753 (used : Nat) :
    (∃ r : Int, left_ff8081817f420ac8017f79dd2f0b0753 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081817f420ac8017f79dd2f0b0753 .day 89, left_ff8081817f420ac8017f79dd2f0b0753 .day 90, left_ff8081817f420ac8017f79dd2f0b0753 .day 91, left_ff8081817f420ac8017f79dd2f0b0753 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文
第二十四条　特种设备存在严重事故隐患，无改造、维修价值，或者超过安全技术规范规定使用年限的，特种设备使用单位应当及时予以报废。
特种设备不符合能效指标的，特种设备使用单位应当进行整改，经整改仍不符合能效指标的，应当予以报废。
特种设备使用单位应当按照国家有关规定对报废的特种设备进行破坏性处理，并自报废之日起三十日内向原登记机关办理注销手续。
期限余量 · 「自报废之日起三十日内」
-/
def left_4028abcc61277793016128501dca0fea := remaining .day 30
theorem rule_4028abcc61277793016128501dca0fea (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128501dca0fea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128501dca0fea .day 29, left_4028abcc61277793016128501dca0fea .day 30, left_4028abcc61277793016128501dca0fea .day 31, left_4028abcc61277793016128501dca0fea .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文
第二十一条　生态环境监测服务机构使用不符合法律、行政法规规定和国家标准的监测设施、设备，或者未遵守监测规范导致监测数据失真的，由县级以上生态环境主管部门或者其他负有生态环境监测服务监督管理职责的部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款；拒不改正的，有许可证的吊销许可证，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819fad4019019fee6514672aab := inBand 2000000 20000000
theorem rule_ff8081819fad4019019fee6514672aab (fen : Nat) :
    fine_ff8081819fad4019019fee6514672aab fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819fad4019019fee6514672aab 1999999, fine_ff8081819fad4019019fee6514672aab 2000000, fine_ff8081819fad4019019fee6514672aab 20000000, fine_ff8081819fad4019019fee6514672aab 20000001) =
    (false, true, true, false) := by decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文
第三十二条　县级以上电力行政主管部门委托的电力设施和电能保护监察机构的具体职责是：
（一）宣传、贯彻电力设施和电能保护方面的法律、法规；
（二）受理对违反电力设施和电能保护法律、法规行为的投诉和举报；
（三）查处危及电力设施安全的违法行为；
（四）查处窃电行为；
（五）法律、法规规定的其他职责。
电力设施和电能保护监察机构对投诉、举报应当在七日内决定是否立案，并告知投诉人或者举报人；对违法行为的查处，应当自立案之日起三十日内结案；情况复杂、确需延长的，经电力设施和电能保护监察机构负责人批准，可以适当延长，但延长期限不得超过三十日。
期限余量 · 「自立案之日起三十日内」
-/
def left_4028abcc61277793016127d64f9b154d := remaining .day 30
theorem rule_4028abcc61277793016127d64f9b154d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d64f9b154d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d64f9b154d .day 29, left_4028abcc61277793016127d64f9b154d .day 30, left_4028abcc61277793016127d64f9b154d .day 31, left_4028abcc61277793016127d64f9b154d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文
第四十四条　违反本条例有关定点屠宰管理规定从事牲畜屠宰活动的，由县级以上畜牧兽医主管部门责令关闭，没收牲畜、牲畜产品、屠宰工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819aedd494019b267193b208f4 := inBand 5000000 10000000
theorem rule_ff8081819aedd494019b267193b208f4 (fen : Nat) :
    fine_ff8081819aedd494019b267193b208f4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819aedd494019b267193b208f4 4999999, fine_ff8081819aedd494019b267193b208f4 5000000, fine_ff8081819aedd494019b267193b208f4 10000000, fine_ff8081819aedd494019b267193b208f4 10000001) =
    (false, true, true, false) := by decide

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文
第三十三条　违反本条例第十九条第三项规定的，由神木市文物行政主管部门责令限期改正或者恢复原状，可以并处二百元以上一千元以下罚款。
违反第四项规定的，由神木市人民政府责令限期整改。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_4028abcc612777930161282d565d7094 := inBand 20000 100000
theorem rule_4028abcc612777930161282d565d7094 (fen : Nat) :
    fine_4028abcc612777930161282d565d7094 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_4028abcc612777930161282d565d7094 19999, fine_4028abcc612777930161282d565d7094 20000, fine_4028abcc612777930161282d565d7094 100000, fine_4028abcc612777930161282d565d7094 100001) =
    (false, true, true, false) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文
第三十条　自然资源行政主管部门在划定矿区范围和颁发采矿许可证后，应当分别于十日内向上一级自然资源行政主管部门备案，同时通知矿区范围所在地的下级自然资源行政主管部门、有关主管部门，并通知或者报告矿区范围所在地的市（地区）、县（市、区）人民政府。
矿区范围所在地的县（市、区）人民政府应当自收到通知或者报告之日起九十日内，对矿区范围予以公告；并可以根据采矿权人的申请，组织埋设界桩或者设置地面标志。
期限余量 · 「自收到通知或者报告之日起九十日内」
-/
def left_ff808081736bb19d0174348461867eea := remaining .day 90
theorem rule_ff808081736bb19d0174348461867eea (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174348461867eea .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff808081736bb19d0174348461867eea .day 89, left_ff808081736bb19d0174348461867eea .day 90, left_ff808081736bb19d0174348461867eea .day 91, left_ff808081736bb19d0174348461867eea .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文
第四十二条　信用信息工作机构自收到异议申请之日起一个工作日内作出异议标注，并按照下列规定进行处理：
（一）属于信用信息工作机构更正范围的，应当自收到申请之日起三个工作日内更正或者取消异议标注，并将处理结果告知异议提出人。
（二）属于信用信息提供单位更正范围的，信用信息工作机构应当自收到申请之日起二个工作日内转交信用信息提供单位办理；信用信息提供单位应当自收到转交的异议申请之日起三个工作日内作出是否更正的决定，并告知信用信息工作机构；信用信息工作机构应当自收到信用信息提供单位决定之日起二个工作日内更正或者取消异议标注，并将处理结果告知异议提出人。
已共享到其他系统、网站的信用信息，按照前款规定进行更正后，有关单位应当自收到更正信息之日起三个工作日内进行处理。
异议处理需要进行检验、检测、检疫、鉴定或者专家评审的，所需时间不计入异议申请办理时间。
期限余量 · 「自收到信用信息提供单位决定之日起二个工作日内」
-/
def left_ff8081817f3b2e8d017f7a1c62ce5f25 := remaining .workday 2
theorem rule_ff8081817f3b2e8d017f7a1c62ce5f25 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b2e8d017f7a1c62ce5f25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff8081817f3b2e8d017f7a1c62ce5f25 .workday 1, left_ff8081817f3b2e8d017f7a1c62ce5f25 .workday 2, left_ff8081817f3b2e8d017f7a1c62ce5f25 .workday 3, left_ff8081817f3b2e8d017f7a1c62ce5f25 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文
第三十四条　违反本条例第十八条规定，未经批准在保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，由临潼区文物行政主管部门责令改正，造成严重后果的，处十万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff808181a1cf04ce01a1ec98d0fe7226 := inBand 10000000 50000000
theorem rule_ff808181a1cf04ce01a1ec98d0fe7226 (fen : Nat) :
    fine_ff808181a1cf04ce01a1ec98d0fe7226 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a1ec98d0fe7226 9999999, fine_ff808181a1cf04ce01a1ec98d0fe7226 10000000, fine_ff808181a1cf04ce01a1ec98d0fe7226 50000000, fine_ff808181a1cf04ce01a1ec98d0fe7226 50000001) =
    (false, true, true, false) := by decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文
第十条　企业登记机关应当在接到股份合作企业设立登记申请之日起三十日内，根据本条例规定的条件做出核准登记或者不予核准登记的决定。企业登记机关对核准登记的，发给企业营业执照。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127cbda000c25 := remaining .day 30
theorem rule_4028abcc61277793016127cbda000c25 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cbda000c25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127cbda000c25 .day 29, left_4028abcc61277793016127cbda000c25 .day 30, left_4028abcc61277793016127cbda000c25 .day 31, left_4028abcc61277793016127cbda000c25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文
第六十二条　违反本条例第二十四条第一款、第二款规定，未设立艾滋病检测实验室或者未经批准擅自设立艾滋病检测实验室以及设立后达不到规定要求的，由县级以上卫生和计划生育行政部门责令限期改正，通报批评；逾期未改正的，处以五千元以上二万元以下罚款；对负有责任的主管人员依法给予行政处分。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808081736bb19d017433fd38357ca1 := inBand 500000 2000000
theorem rule_ff808081736bb19d017433fd38357ca1 (fen : Nat) :
    fine_ff808081736bb19d017433fd38357ca1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808081736bb19d017433fd38357ca1 499999, fine_ff808081736bb19d017433fd38357ca1 500000, fine_ff808081736bb19d017433fd38357ca1 2000000, fine_ff808081736bb19d017433fd38357ca1 2000001) =
    (false, true, true, false) := by decide

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文
第三十八条　违反本条例第十九条第一款规定，建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由县级以上人民政府有关部门或者流域管理机构依据职权，责令停止使用，限期改正，处五万元以上八万元以下罚款；情节严重的，处八万元以上十万元以下罚款。
罚款区间 · 「五万元以上八万元以下罚款」
-/
def fine_ff808181927f0e7b0193fce9f6d277f7 := inBand 5000000 8000000
theorem rule_ff808181927f0e7b0193fce9f6d277f7 (fen : Nat) :
    fine_ff808181927f0e7b0193fce9f6d277f7 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 3000000 :=
  offset_iff 5000000 8000000 fen (by decide)
example : (fine_ff808181927f0e7b0193fce9f6d277f7 4999999, fine_ff808181927f0e7b0193fce9f6d277f7 5000000, fine_ff808181927f0e7b0193fce9f6d277f7 8000000, fine_ff808181927f0e7b0193fce9f6d277f7 8000001) =
    (false, true, true, false) := by decide

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文
第五十七条　重点用能单位无正当理由拒不落实本条例第三十八条规定的整改要求或者整改没有达到要求的，由发展改革行政主管部门处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff808181907350630190ed1e3b1126d2 := inBand 10000000 30000000
theorem rule_ff808181907350630190ed1e3b1126d2 (fen : Nat) :
    fine_ff808181907350630190ed1e3b1126d2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff808181907350630190ed1e3b1126d2 9999999, fine_ff808181907350630190ed1e3b1126d2 10000000, fine_ff808181907350630190ed1e3b1126d2 30000000, fine_ff808181907350630190ed1e3b1126d2 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文
第十三条　省财政部门、价格主管部门应当自受理设立收费项目或者制定、调整收费标准的申请之日起60个工作日内，做出是否批准的决定或者审核后报省人民政府决定；需要举行听证会的可以顺延30个工作日。
期限余量 · 「自受理设立收费项目或者制定、调整收费标准的申请之日起60个工作日内」
-/
def left_4028abcc61277793016128914f2d47f8 := remaining .workday 60
theorem rule_4028abcc61277793016128914f2d47f8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128914f2d47f8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (left_4028abcc61277793016128914f2d47f8 .workday 59, left_4028abcc61277793016128914f2d47f8 .workday 60, left_4028abcc61277793016128914f2d47f8 .workday 61, left_4028abcc61277793016128914f2d47f8 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文
第三十条　计量监督管理实行以抽查为主要方式的监督检查制度。下一级计量行政管理部门的监督抽查计划应当报上一级计量行政管理部门审批。监督抽查时，不得向被检查人收取检验或者检定费用，监督检查所需费用由财政列支。被检查人有提供所需抽查样品的义务。检查后仍可销售、使用的样品，应当在保质期内及时退还被检查者。
对监督抽查结论有异议的，被检查人可以自收到监督抽查结论之日起十五日内向实施监督抽查的计量行政管理部门或者上一级计量行政管理部门申请复检。受理复检申请的计量行政管理部门应当在三十日内做出复检结论。
被抽查的产（商）品不合格的，责令被检查人限期整改。逾期不改的，由省或者设区的市人民政府计量行政管理部门予以公告。
期限余量 · 「自收到监督抽查结论之日起十五日内」
-/
def left_ff8081819ff54ab8019ffa8d093e1acc := remaining .day 15
theorem rule_ff8081819ff54ab8019ffa8d093e1acc (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab8019ffa8d093e1acc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54ab8019ffa8d093e1acc .day 14, left_ff8081819ff54ab8019ffa8d093e1acc .day 15, left_ff8081819ff54ab8019ffa8d093e1acc .day 16, left_ff8081819ff54ab8019ffa8d093e1acc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文
第十三条　审计部门应当在法定职权范围内，依法对财政部门、地方税务部门和其他预算执行部门在预算执行和其他财政收支活动中违反国家规定和违反预算的行为，出具审计意见书或者做出审计决定。
被审计单位应当按照审计意见书或者审计决定的要求，做好整改工作，在审计决定生效之日起三十日内将执行情况书面报告审计部门。
期限余量 · 「三十日内」
-/
def left_ff8081818def4e1c018e54d75a417db4 := remaining .day 30
theorem rule_ff8081818def4e1c018e54d75a417db4 (used : Nat) :
    (∃ r : Int, left_ff8081818def4e1c018e54d75a417db4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818def4e1c018e54d75a417db4 .day 29, left_ff8081818def4e1c018e54d75a417db4 .day 30, left_ff8081818def4e1c018e54d75a417db4 .day 31, left_ff8081818def4e1c018e54d75a417db4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文
第三十二条　委托方对质量检验有异议的，可以自收到数据和结果之日起十五日内向质量检验机构提出，质量检验机构应当及时予以答复。
委托方对质量检验机构的答复仍有异议的，可以向当地有关行政管理部门提出，有关行政管理部门应当予以答复或者另行委托质量检验机构复检，但复检条件灭失的不予委托。
期限余量 · 「自收到数据和结果之日起十五日内」
-/
def left_ff808081736bb19d017434d20ef400e4 := remaining .day 15
theorem rule_ff808081736bb19d017434d20ef400e4 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d017434d20ef400e4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081736bb19d017434d20ef400e4 .day 14, left_ff808081736bb19d017434d20ef400e4 .day 15, left_ff808081736bb19d017434d20ef400e4 .day 16, left_ff808081736bb19d017434d20ef400e4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文
第六十一条　邮政企业、快递企业应当及时、妥善处理用户对服务质量提出的异议。省邮政管理部门建立申诉、举报制度，及时查处申诉、举报的事项。用户对投诉处理结果不满意的，可以向省邮政管理部门申诉，省邮政管理部门自接到申诉之日起三十日内处理申诉事项，并书面答复申诉人。
期限余量 · 「自接到申诉之日起三十日内」
-/
def left_ff808081736bb19d0174348e27aa7f34 := remaining .day 30
theorem rule_ff808081736bb19d0174348e27aa7f34 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174348e27aa7f34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736bb19d0174348e27aa7f34 .day 29, left_ff808081736bb19d0174348e27aa7f34 .day 30, left_ff808081736bb19d0174348e27aa7f34 .day 31, left_ff808081736bb19d0174348e27aa7f34 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文
第二十五条　出口国家重点保护野生植物及其制品的，按照国家有关规定办理。
出口省重点保护野生植物及其制品的，应当向省野生植物保护主管部门提出申请。省野生植物保护主管部门自接到申请之日起十五个工作日内，对符合规定的予以批准；对不符合规定的不予批准，书面告知申请人并说明理由。
经省野生植物保护主管部门批准的，按照有关规定办理出口手续。
禁止出口未定名的或者新发现并有重要价值的野生植物及其制品。
期限余量 · 「自接到申请之日起十五个工作日内」
-/
def left_ff8081819fad31e2019fee65512a0efa := remaining .workday 15
theorem rule_ff8081819fad31e2019fee65512a0efa (used : Nat) :
    (∃ r : Int, left_ff8081819fad31e2019fee65512a0efa .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819fad31e2019fee65512a0efa .workday 14, left_ff8081819fad31e2019fee65512a0efa .workday 15, left_ff8081819fad31e2019fee65512a0efa .workday 16, left_ff8081819fad31e2019fee65512a0efa .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文
第七十六条　违反本条例规定，未进行地震安全性评价或者未按照地震安全性评价报告确定的抗震设防要求进行抗震设防的，由县级以上地震工作主管部门责令限期改正；逾期不改的，处三万元以上三十万元以下罚款。
罚款区间 · 「三万元以上三十万元以下罚款」
-/
def fine_ff8081818d170a71018d1b7d90281034 := inBand 3000000 30000000
theorem rule_ff8081818d170a71018d1b7d90281034 (fen : Nat) :
    fine_ff8081818d170a71018d1b7d90281034 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff8081818d170a71018d1b7d90281034 2999999, fine_ff8081818d170a71018d1b7d90281034 3000000, fine_ff8081818d170a71018d1b7d90281034 30000000, fine_ff8081818d170a71018d1b7d90281034 30000001) =
    (false, true, true, false) := by decide

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文
第十条　境外组织或者个人在本省进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行，并向省文化主管部门提出申请，省文化主管部门应当自受理申请之日起二十日内作出是否批准的书面决定。
境外组织或者个人申请在本省进行非物质文化遗产调查，应当提交下列材料：
（一）调查的内容、对象、时间和地点；
（二）调查组织和调查人员的信息资料及相关法律证明；
（三）境内非物质文化遗产学术研究合作机构情况；
（四）法律、法规规定的其他材料。
境外组织或者个人在非物质文化遗产调查结束后，应当按照国家规定向省文化主管部门提交调查报告和调查中取得的实物图片、资料复制件以及电子档案。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_4028abcc61277793016127de59031d1c := remaining .day 20
theorem rule_4028abcc61277793016127de59031d1c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127de59031d1c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127de59031d1c .day 19, left_4028abcc61277793016127de59031d1c .day 20, left_4028abcc61277793016127de59031d1c .day 21, left_4028abcc61277793016127de59031d1c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文
第十三条　省、设区的市人民代表大会财政经济委员会、县（市、区）人民代表大会常务委员会，应当在收到本级预算草案初步方案之日起十个工作日内提出初步审查意见，反馈本级人民政府财政部门处理。财政部门应当在收到初步审查意见五个工作日内反馈处理情况。
期限余量 · 「十个工作日内」
-/
def left_ff808081736ba7420173c34a0cc82922 := remaining .workday 10
theorem rule_ff808081736ba7420173c34a0cc82922 (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420173c34a0cc82922 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736ba7420173c34a0cc82922 .workday 9, left_ff808081736ba7420173c34a0cc82922 .workday 10, left_ff808081736ba7420173c34a0cc82922 .workday 11, left_ff808081736ba7420173c34a0cc82922 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文
第五十五条　食品摊贩未按照本条例第三十五条第一款规定从事经营活动的，由县级以上城市管理综合行政执法部门或者市容环境卫生部门予以警告，责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081817fbb5c82017fd4f3f89c4642 := inBand 5000 20000
theorem rule_ff8081817fbb5c82017fd4f3f89c4642 (fen : Nat) :
    fine_ff8081817fbb5c82017fd4f3f89c4642 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817fbb5c82017fd4f3f89c4642 4999, fine_ff8081817fbb5c82017fd4f3f89c4642 5000, fine_ff8081817fbb5c82017fd4f3f89c4642 20000, fine_ff8081817fbb5c82017fd4f3f89c4642 20001) =
    (false, true, true, false) := by decide

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文
第三十八条　违反本条例第十五条规定，未按食品安全要求贮存、运输食盐的，由县级以上市场监督管理部门责令改正，给予警告；拒不改正的，责令停产停业，并处一万元以上五万元以下罚款；情节严重的，由县级以上盐业主管部门提请省盐业主管部门吊销食盐定点生产企业证书或者食盐定点批发企业证书。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818345fada01835a3ca4463e8e := inBand 1000000 5000000
theorem rule_ff8081818345fada01835a3ca4463e8e (fen : Nat) :
    fine_ff8081818345fada01835a3ca4463e8e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818345fada01835a3ca4463e8e 999999, fine_ff8081818345fada01835a3ca4463e8e 1000000, fine_ff8081818345fada01835a3ca4463e8e 5000000, fine_ff8081818345fada01835a3ca4463e8e 5000001) =
    (false, true, true, false) := by decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文
第四十四条　违反本条例规定，在饮用水水源保护区内设置排污口的，由县级以上人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def fine_ff8081819fad3f6e019fee656f350f36 := inBand 50000000 100000000
theorem rule_ff8081819fad3f6e019fee656f350f36 (fen : Nat) :
    fine_ff8081819fad3f6e019fee656f350f36 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff8081819fad3f6e019fee656f350f36 49999999, fine_ff8081819fad3f6e019fee656f350f36 50000000, fine_ff8081819fad3f6e019fee656f350f36 100000000, fine_ff8081819fad3f6e019fee656f350f36 100000001) =
    (false, true, true, false) := by decide

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文
第四十八条　弄虚作假骗取高新技术产业发展项目和高新技术企业认定的，由认定部门或者认定管理机构取消认定，责令退回已经享受的优惠所得，处十万元以上五十万元以下的罚款；涉及税收优惠的，由税务部门依照国家税法有关规定处理；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff8081817fbb5c82017fd50637634907 := inBand 10000000 50000000
theorem rule_ff8081817fbb5c82017fd50637634907 (fen : Nat) :
    fine_ff8081817fbb5c82017fd50637634907 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081817fbb5c82017fd50637634907 9999999, fine_ff8081817fbb5c82017fd50637634907 10000000, fine_ff8081817fbb5c82017fd50637634907 50000000, fine_ff8081817fbb5c82017fd50637634907 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
