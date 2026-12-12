import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文
第二十一条　违反本条例第十一条第（二）、（三）项规定的，由有关行政主管部门责令改正，可并处1000元以上1万元以下罚款;造成损失的，依法承担赔偿责任。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_ff808081774c72b3017766d99eee11b7 := inBand 100000 1000000
theorem rule_ff808081774c72b3017766d99eee11b7 (fen : Nat) :
    fine_ff808081774c72b3017766d99eee11b7 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081774c72b3017766d99eee11b7 99999, fine_ff808081774c72b3017766d99eee11b7 100000, fine_ff808081774c72b3017766d99eee11b7 1000000, fine_ff808081774c72b3017766d99eee11b7 1000001) =
    (false, true, true, false) := by decide

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文
第三十二条　违反本条例规定，为假冒专利行为提供便利的，由专利行政主管部门责令改正，没收违法所得，并处一万元以下的罚款；情节严重的，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181927f0e7b0192f4f98b3b38e7 := inBand 1000000 5000000
theorem rule_ff808181927f0e7b0192f4f98b3b38e7 (fen : Nat) :
    fine_ff808181927f0e7b0192f4f98b3b38e7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b0192f4f98b3b38e7 999999, fine_ff808181927f0e7b0192f4f98b3b38e7 1000000, fine_ff808181927f0e7b0192f4f98b3b38e7 5000000, fine_ff808181927f0e7b0192f4f98b3b38e7 5000001) =
    (false, true, true, false) := by decide

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文
第三十四条　违反本条例规定，在文物古迹、人文景观或者设施上刻划、涂污的，由所在地公安机关给予警告，可以并处五十元以上二百元以下的罚款；情节较重的，按照《中华人民共和国治安管理处罚法》的规定予以处罚。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff808181907350630190a64c1a3556b3 := inBand 5000 20000
theorem rule_ff808181907350630190a64c1a3556b3 (fen : Nat) :
    fine_ff808181907350630190a64c1a3556b3 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181907350630190a64c1a3556b3 4999, fine_ff808181907350630190a64c1a3556b3 5000, fine_ff808181907350630190a64c1a3556b3 20000, fine_ff808181907350630190a64c1a3556b3 20001) =
    (false, true, true, false) := by decide

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
原文
第三十六条　违反本条例规定，经营性人力资源服务机构向求职者收取明示服务项目以外的服务费用，或者以各种名目诱导、强迫求职者参与贷款、入股、集资等活动的，由县级以上人民政府人力资源社会保障行政部门责令改正；有违法所得的，没收违法所得；拒不改正的，处一万元以上五万元以下的罚款；情节严重的，依法吊销人力资源服务许可证；给求职者造成损害的，依法承担民事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818199614c1a01997e797d3d4f8d := inBand 1000000 5000000
theorem rule_ff80818199614c1a01997e797d3d4f8d (fen : Nat) :
    fine_ff80818199614c1a01997e797d3d4f8d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818199614c1a01997e797d3d4f8d 999999, fine_ff80818199614c1a01997e797d3d4f8d 1000000, fine_ff80818199614c1a01997e797d3d4f8d 5000000, fine_ff80818199614c1a01997e797d3d4f8d 5000001) =
    (false, true, true, false) := by decide

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文
第三十三条　违反本条例规定，侵占、损毁、擅自移动人工影响天气设施、设备的，由县级以上气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181927f093101941a979b7465f5 := inBand 500000 5000000
theorem rule_ff808181927f093101941a979b7465f5 (fen : Nat) :
    fine_ff808181927f093101941a979b7465f5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f093101941a979b7465f5 499999, fine_ff808181927f093101941a979b7465f5 500000, fine_ff808181927f093101941a979b7465f5 5000000, fine_ff808181927f093101941a979b7465f5 5000001) =
    (false, true, true, false) := by decide

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文
第十一条　设立人才中介服务机构，应当向人事行政部门提出书面申请。人事行政部门应当自收到申请之日起20个工作日内，按照本条例第八条的规定予以审核，符合条件的，发给人才中介服务许可证;不符合条件的，应当书面通知申请人并说明理由。
利用互联网等公共媒体提供人才中介服务的，应当领取人才中介服务许可证。
人才中介服务许可证由省人民政府人事行政部门统一印制。
未经人事行政部门许可，任何组织和个人不得设立人才中介服务机构。
期限余量 · 「自收到申请之日起20个工作日内」
-/
def left_4028abcc61277793016127ee2af22df7 := remaining .workday 20
theorem rule_4028abcc61277793016127ee2af22df7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ee2af22df7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016127ee2af22df7 .workday 19, left_4028abcc61277793016127ee2af22df7 .workday 20, left_4028abcc61277793016127ee2af22df7 .workday 21, left_4028abcc61277793016127ee2af22df7 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文
第二十条　承办单位认为代表建议、批评和意见不属于本单位职责范围的，应当自收到之日起五日内书面向交办机构说明情况，不得自行转办。交办机构应当在承办单位说明情况之日起十日内重新确定承办单位。
期限余量 · 「自收到之日起五日内」
-/
def left_ff8081817b338e72017b37db7c1f083a := remaining .day 5
theorem rule_ff8081817b338e72017b37db7c1f083a (used : Nat) :
    (∃ r : Int, left_ff8081817b338e72017b37db7c1f083a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817b338e72017b37db7c1f083a .day 4, left_ff8081817b338e72017b37db7c1f083a .day 5, left_ff8081817b338e72017b37db7c1f083a .day 6, left_ff8081817b338e72017b37db7c1f083a .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
原文
第二十一条　人民防空工程建设单位应当在竣工验收后30日内，向提供建设项目人民防空工程设计条件表的人民防空行政主管部门移交相关建设项目档案。
期限余量 · 「30日内」
-/
def left_ff8080816ea719d7016eb015382f408e := remaining .day 30
theorem rule_ff8080816ea719d7016eb015382f408e (used : Nat) :
    (∃ r : Int, left_ff8080816ea719d7016eb015382f408e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816ea719d7016eb015382f408e .day 29, left_ff8080816ea719d7016eb015382f408e .day 30, left_ff8080816ea719d7016eb015382f408e .day 31, left_ff8080816ea719d7016eb015382f408e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文
第二十七条　劳动行政部门自收到工资集体合同文本之日起十五日内未提出异议的，工资集体合同即行生效；提出异议的，应当将明确的修改意见书面告知企业方。经双方再次协商修改的工资集体合同文本，按规定重新报送。
期限余量 · 「自收到工资集体合同文本之日起十五日内」
-/
def left_4028abcc6127779301612802a194443f := remaining .day 15
theorem rule_4028abcc6127779301612802a194443f (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612802a194443f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612802a194443f .day 14, left_4028abcc6127779301612802a194443f .day 15, left_4028abcc6127779301612802a194443f .day 16, left_4028abcc6127779301612802a194443f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文
第二十八条　劳动行政部门处理因签订集体合同发生的争议，应自决定受理之日起30日内结束。争议复杂需要延期时，延期不得超过15日。
期限余量 · 「自决定受理之日起30日内」
-/
def left_4028abcc61277793016128150b7455b8 := remaining .day 30
theorem rule_4028abcc61277793016128150b7455b8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128150b7455b8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128150b7455b8 .day 29, left_4028abcc61277793016128150b7455b8 .day 30, left_4028abcc61277793016128150b7455b8 .day 31, left_4028abcc61277793016128150b7455b8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文
第四十九条　行政机关应当定期对本机关制定的规章、规范性文件以及其他政策文件进行评估，清理违反法律法规、相互矛盾、妨碍市场公平竞争、侵害市场主体合法权益等内容。
市场主体认为现行有效的规章、规范性文件以及其他政策文件存在前款规定情形的，可以依法申请制定机关予以审查，制定机关应当在受理后三十日内作出答复。
期限余量 · 「三十日内」
-/
def left_ff8080817321d556017336bdaff81232 := remaining .day 30
theorem rule_ff8080817321d556017336bdaff81232 (used : Nat) :
    (∃ r : Int, left_ff8080817321d556017336bdaff81232 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080817321d556017336bdaff81232 .day 29, left_ff8080817321d556017336bdaff81232 .day 30, left_ff8080817321d556017336bdaff81232 .day 31, left_ff8080817321d556017336bdaff81232 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文
第十二条　传统村落保护发展规划由县（市、区）人民政府报设区的市人民政府审批。依法批准的传统村落保护发展规划不得擅自修改；确需修改的，按照原审批程序执行。
传统村落保护发展规划经设区的市人民政府批准后，应当自批准之日起三十日内在门户网站和传统村落所在地公布，并报省人民政府住房和城乡建设主管部门备案。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8081817f3b2e8d017f4d978cad2f0f := remaining .day 30
theorem rule_ff8081817f3b2e8d017f4d978cad2f0f (used : Nat) :
    (∃ r : Int, left_ff8081817f3b2e8d017f4d978cad2f0f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817f3b2e8d017f4d978cad2f0f .day 29, left_ff8081817f3b2e8d017f4d978cad2f0f .day 30, left_ff8081817f3b2e8d017f4d978cad2f0f .day 31, left_ff8081817f3b2e8d017f4d978cad2f0f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文
第十四条　体育设施管理单位应当在体育设施竣工验收后30日内，将名称、地址、服务项目等内容报所在地体育行政部门备案。
期限余量 · 「30日内」
-/
def left_4028abcc61277793016127fd016a3e02 := remaining .day 30
theorem rule_4028abcc61277793016127fd016a3e02 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fd016a3e02 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fd016a3e02 .day 29, left_4028abcc61277793016127fd016a3e02 .day 30, left_4028abcc61277793016127fd016a3e02 .day 31, left_4028abcc61277793016127fd016a3e02 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文
第二十九条　未经供热主管部门批准，热源单位、供热单位不得擅自停业。确需停业的，应当在当年采暖供热期开始六个月前向当地供热主管部门提出申请，供热主管部门应当自收到申请之日起二十个工作日内作出是否批准的决定。
经批准停业的供热单位应当在当年采暖供热期开始三个月前，与承接的供热单位完成交接，并向供热主管部门提出书面报告。
采暖供热期内，供热单位无法保障安全稳定供热或者擅自停产、停业的，县级以上人民政府应当组织其他具备条件的供热单位进行接管并实施正常供热。
期限余量 · 「自收到申请之日起二十个工作日内」
-/
def left_ff8081819e48b44c019e814e6586141e := remaining .workday 20
theorem rule_ff8081819e48b44c019e814e6586141e (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019e814e6586141e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819e48b44c019e814e6586141e .workday 19, left_ff8081819e48b44c019e814e6586141e .workday 20, left_ff8081819e48b44c019e814e6586141e .workday 21, left_ff8081819e48b44c019e814e6586141e .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2
原文
第十四条　县级以上人民政府及其有关部门应当推动本地区供应链核心企业加入依法设立的应收账款融资服务平台，支持金融机构扩大应收账款质押融资规模。
中小企业以应收账款申请担保融资，需要在应收账款融资服务平台确认债权债务关系的，应收账款的付款方应当自中小企业提出确权请求之日起30日内予以确认。
期限余量 · 「自中小企业提出确权请求之日起30日内」
-/
def left_ff80808175265dd4017669446f2370e2 := remaining .day 30
theorem rule_ff80808175265dd4017669446f2370e2 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd4017669446f2370e2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808175265dd4017669446f2370e2 .day 29, left_ff80808175265dd4017669446f2370e2 .day 30, left_ff80808175265dd4017669446f2370e2 .day 31, left_ff80808175265dd4017669446f2370e2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文
第四十条　违反本条例规定，在雁门关农牧交错带内使用剧毒、高毒农药的，由县级人民政府农业农村主管部门责令改正，农药使用者为单位的，处五万元以上十万元以下罚款；农药使用者为个人的，处一千元以上一万元以下罚款;构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80808172b5f24f0172df1a77a7141f := inBand 100000 1000000
theorem rule_ff80808172b5f24f0172df1a77a7141f (fen : Nat) :
    fine_ff80808172b5f24f0172df1a77a7141f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80808172b5f24f0172df1a77a7141f 99999, fine_ff80808172b5f24f0172df1a77a7141f 100000, fine_ff80808172b5f24f0172df1a77a7141f 1000000, fine_ff80808172b5f24f0172df1a77a7141f 1000001) =
    (false, true, true, false) := by decide

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文
第五十条　违反本条例规定，非法获取信息，非法披露、非法出售或者以其他非法方式向他人提供所获取信息的，由公安机关责令停止违法行为，没收违法所得；对单位处十万元以上五十万元以下的罚款，对个人处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016127edfb642dbd := inBand 1000000 5000000
theorem rule_4028abcc61277793016127edfb642dbd (fen : Nat) :
    fine_4028abcc61277793016127edfb642dbd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127edfb642dbd 999999, fine_4028abcc61277793016127edfb642dbd 1000000, fine_4028abcc61277793016127edfb642dbd 5000000, fine_4028abcc61277793016127edfb642dbd 5000001) =
    (false, true, true, false) := by decide

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文
第十九条　省内出版单位应当自图书、报纸、期刊、音像制品等正式出版物出版之日起三十日内，向省级公共图书馆交存两册（套、件）正式出版物。鼓励省内出版单位向所在地的市、县级公共图书馆进行交存。
接受交存的公共图书馆应当出具交存凭证，定期编制正式出版物交存本目录并向社会公布。
期限余量 · 「自图书、报纸、期刊、音像制品等正式出版物出版之日起三十日内」
-/
def left_ff8081819c46fcc5019c8edcfdfb4f9a := remaining .day 30
theorem rule_ff8081819c46fcc5019c8edcfdfb4f9a (used : Nat) :
    (∃ r : Int, left_ff8081819c46fcc5019c8edcfdfb4f9a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819c46fcc5019c8edcfdfb4f9a .day 29, left_ff8081819c46fcc5019c8edcfdfb4f9a .day 30, left_ff8081819c46fcc5019c8edcfdfb4f9a .day 31, left_ff8081819c46fcc5019c8edcfdfb4f9a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文
第十三条　公路行政等级调整或者公路调整为城市道路的，应当按照国家和省有关规定办理审批手续。交接双方自批准之日
起三十日内办理交接手续。
公路调整为城市道路的，接收的设区的市或者县（市、区）人民政府应当自办理交接手续之日起履行相关职责。
期限余量 · 「自批准之日起三十日内」
-/
def left_4028abcc61277793016127fe404c3f61 := remaining .day 30
theorem rule_4028abcc61277793016127fe404c3f61 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fe404c3f61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fe404c3f61 .day 29, left_4028abcc61277793016127fe404c3f61 .day 30, left_4028abcc61277793016127fe404c3f61 .day 31, left_4028abcc61277793016127fe404c3f61 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省农业机械化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955
原文
第三十六条　拖拉机、联合收割机以及其他自走式农业机械在投入使用前，应当按照有关规定向住所地农机安全监理机构申请登记，领取登记证书、号牌、行驶证。
涉及人身安全的农产品加工机械、脱粒机、轧棉机、植保机械所有人，应当自购买之日起30日内向住所地农机安全监理机构备案。
本条第一款规定的农业机械的变更、抵押、注销及所有权转移等登记，按照有关规定执行。
期限余量 · 「自购买之日起30日内」
-/
def left_4028abcc6127779301612807802e4955 := remaining .day 30
theorem rule_4028abcc6127779301612807802e4955 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612807802e4955 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612807802e4955 .day 29, left_4028abcc6127779301612807802e4955 .day 30, left_4028abcc6127779301612807802e4955 .day 31, left_4028abcc6127779301612807802e4955 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文
第三十五条　监督抽查检测结果表明可能存在质量安全隐患的农产品，应当暂时停止销售。
农产品生产经营者对检测结果有异议的，可以自收到检测结果之日起五个工作日内申请复检。对快速检测结果有异议的，可以自收到检测结果时起四小时内申请复检。
复检不得采用快速检测方法。复检机构与初检机构不得为同一机构。
监督抽查检测结果依法予以公布。
期限余量 · 「自收到检测结果之日起五个工作日内」
-/
def left_ff8081818bd266a3018bdca351ab4430 := remaining .workday 5
theorem rule_ff8081818bd266a3018bdca351ab4430 (used : Nat) :
    (∃ r : Int, left_ff8081818bd266a3018bdca351ab4430 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818bd266a3018bdca351ab4430 .workday 4, left_ff8081818bd266a3018bdca351ab4430 .workday 5, left_ff8081818bd266a3018bdca351ab4430 .workday 6, left_ff8081818bd266a3018bdca351ab4430 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文
第四十一条　违反本条例规定，对已撤销引种备案的农作物品种进行推广、销售的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收种子和违法所得，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff80818199e72aa4019a32e18cc244da := inBand 2000000 20000000
theorem rule_ff80818199e72aa4019a32e18cc244da (fen : Nat) :
    fine_ff80818199e72aa4019a32e18cc244da fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff80818199e72aa4019a32e18cc244da 1999999, fine_ff80818199e72aa4019a32e18cc244da 2000000, fine_ff80818199e72aa4019a32e18cc244da 20000000, fine_ff80818199e72aa4019a32e18cc244da 20000001) =
    (false, true, true, false) := by decide

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文
第四十四条　用人单位无理阻挠国家机关及其工作人员行使监督检查权的，由县级以上人民政府劳动和社会保障部门或者有关部门处以2000元以上2万元以下罚款;打击报复举报人员的，依照治安管理处罚法的有关规定处罚;构成犯罪的，依法追究刑事责任。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def fine_4028abcc612777930161285e9b3a1dd0 := inBand 200000 2000000
theorem rule_4028abcc612777930161285e9b3a1dd0 (fen : Nat) :
    fine_4028abcc612777930161285e9b3a1dd0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc612777930161285e9b3a1dd0 199999, fine_4028abcc612777930161285e9b3a1dd0 200000, fine_4028abcc612777930161285e9b3a1dd0 2000000, fine_4028abcc612777930161285e9b3a1dd0 2000001) =
    (false, true, true, false) := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文
第三十条　违反本条例规定，未按照动物检疫证明填写的目的地运输，中途转运、销售、更换动物的，由县级以上人民政府农业农村主管部门责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081819f12c6b4019f49e821b57940 := inBand 500000 3000000
theorem rule_ff8081819f12c6b4019f49e821b57940 (fen : Nat) :
    fine_ff8081819f12c6b4019f49e821b57940 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819f12c6b4019f49e821b57940 499999, fine_ff8081819f12c6b4019f49e821b57940 500000, fine_ff8081819f12c6b4019f49e821b57940 3000000, fine_ff8081819f12c6b4019f49e821b57940 3000001) =
    (false, true, true, false) := by decide

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文
第三十五条　劳务派遣单位应当自劳务派遣协议订立之日起15日内，报县级以上人民政府人力资源和社会保障部门备案。
期限余量 · 「自劳务派遣协议订立之日起15日内」
-/
def left_4028abcc61277793016127fd1c383e21 := remaining .day 15
theorem rule_4028abcc61277793016127fd1c383e21 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fd1c383e21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127fd1c383e21 .day 14, left_4028abcc61277793016127fd1c383e21 .day 15, left_4028abcc61277793016127fd1c383e21 .day 16, left_4028abcc61277793016127fd1c383e21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文
第五十二条　违反本条例第三十六条、第三十七条规定的，由城市、县人民政府城乡建设规划主管部门会同有关部门责令停止违法行为、限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，城乡建设规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161282ddf437130 := inBand 1000000 5000000
theorem rule_4028abcc612777930161282ddf437130 (fen : Nat) :
    fine_4028abcc612777930161282ddf437130 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282ddf437130 999999, fine_4028abcc612777930161282ddf437130 1000000, fine_4028abcc612777930161282ddf437130 5000000, fine_4028abcc612777930161282ddf437130 5000001) =
    (false, true, true, false) := by decide

/- 《山西省各级人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
原文
第十三条　承办机构应当在专题询问会议结束后十日内，结合审议有关报告的情况，整理提出审议意见，经主任会议研究同意后，由常务委员会办公厅（室）交由应询单位研究处理。
期限余量 · 「十日内」
-/
def left_4028abcc61277793016127edff742dc2 := remaining .day 10
theorem rule_4028abcc61277793016127edff742dc2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127edff742dc2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127edff742dc2 .day 9, left_4028abcc61277793016127edff742dc2 .day 10, left_4028abcc61277793016127edff742dc2 .day 11, left_4028abcc61277793016127edff742dc2 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文
第三十条　对备案登记的规范性文件，备案审查工作机构自备案登记之日起五日内，按照职责分工，分送相关委员会开展同步审查。
相关委员会对分送的规范性文件应当在三十日内，将书面审查意见反馈备案审查工作机构。
期限余量 · 「自备案登记之日起五日内」
-/
def left_ff808181927f0e7b0193662a60bd180d := remaining .day 5
theorem rule_ff808181927f0e7b0193662a60bd180d (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193662a60bd180d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181927f0e7b0193662a60bd180d .day 4, left_ff808181927f0e7b0193662a60bd180d .day 5, left_ff808181927f0e7b0193662a60bd180d .day 6, left_ff808181927f0e7b0193662a60bd180d .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文
第三十一条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应当在选举日以前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff80818197ef4d950197f843f3292346 := remaining .day 3
theorem rule_ff80818197ef4d950197f843f3292346 (used : Nat) :
    (∃ r : Int, left_ff80818197ef4d950197f843f3292346 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80818197ef4d950197f843f3292346 .day 2, left_ff80818197ef4d950197f843f3292346 .day 3, left_ff80818197ef4d950197f843f3292346 .day 4, left_ff80818197ef4d950197f843f3292346 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文
第四十一条　被征收人或者房屋征收部门对评估结果有异议的，可以自收到评估报告之日起十日内，向房地产价格评估机构申请复核评估。
被征收人或者房屋征收部门对复核结果有异议的，可以自收到复核结果之日起十日内，向被征收房屋所在地房地产价格评估专家委员会申请鉴定。评估专家委员会应当自收到鉴定申请之日起十日内出具书面鉴定意见。
期限余量 · 「自收到复核结果之日起十日内」
-/
def left_4028abcc61277793016127e2a1392193 := remaining .day 10
theorem rule_4028abcc61277793016127e2a1392193 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e2a1392193 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127e2a1392193 .day 9, left_4028abcc61277793016127e2a1392193 .day 10, left_4028abcc61277793016127e2a1392193 .day 11, left_4028abcc61277793016127e2a1392193 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385
原文
第四十二条　从事涉重金属行业的单位超过重金属污染物排放总量控制指标排放重金属污染物的，由生态环境主管部门责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff80808172b5fee80172df2c1a661385 := inBand 10000000 100000000
theorem rule_ff80808172b5fee80172df2c1a661385 (fen : Nat) :
    fine_ff80808172b5fee80172df2c1a661385 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff80808172b5fee80172df2c1a661385 9999999, fine_ff80808172b5fee80172df2c1a661385 10000000, fine_ff80808172b5fee80172df2c1a661385 100000000, fine_ff80808172b5fee80172df2c1a661385 100000001) =
    (false, true, true, false) := by decide

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文
第七十三条　报请批准的法规，省人民代表大会常务委员会办公厅应当在该法规表决后七日内将表决结果函告报请机关。
期限余量 · 「七日内」
-/
def left_ff80818189611b8101898c0d2c7813c4 := remaining .day 7
theorem rule_ff80818189611b8101898c0d2c7813c4 (used : Nat) :
    (∃ r : Int, left_ff80818189611b8101898c0d2c7813c4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818189611b8101898c0d2c7813c4 .day 6, left_ff80818189611b8101898c0d2c7813c4 .day 7, left_ff80818189611b8101898c0d2c7813c4 .day 8, left_ff80818189611b8101898c0d2c7813c4 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文
第三十条　违反本条例规定，除建设地质灾害防治工程外，在地质灾害危险区内新建居民点，新建、改建、扩建建设项目和矿山企业，从事爆破、削坡以及其他可能引发或者加重地质灾害活动的，由县级以上人民政府国土资源主管部门责令停止违法行为，对单位处五万元以上二十万元以下的罚款，对个人处一万元以上五万元以下的罚款;构成犯罪的，依法追究刑事责任;给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc612777930161287141342f58 := inBand 1000000 5000000
theorem rule_4028abcc612777930161287141342f58 (fen : Nat) :
    fine_4028abcc612777930161287141342f58 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161287141342f58 999999, fine_4028abcc612777930161287141342f58 1000000, fine_4028abcc612777930161287141342f58 5000000, fine_4028abcc612777930161287141342f58 5000001) =
    (false, true, true, false) := by decide

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文
第五十七条　违反本条例规定，从事建筑垃圾运输服务的单位在运输过程中沿途丢弃、遗撒建筑垃圾的，由县级以上人民政府市容环境卫生主管部门责令改正，并处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8081818c24da9e018ccd42158b0587 := inBand 500000 5000000
theorem rule_ff8081818c24da9e018ccd42158b0587 (fen : Nat) :
    fine_ff8081818c24da9e018ccd42158b0587 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081818c24da9e018ccd42158b0587 499999, fine_ff8081818c24da9e018ccd42158b0587 500000, fine_ff8081818c24da9e018ccd42158b0587 5000000, fine_ff8081818c24da9e018ccd42158b0587 5000001) =
    (false, true, true, false) := by decide

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文
第六十三条　违反本条例规定，占用公共道路和公共场所从事车辆修理、清洗、装饰和再生资源回收的，由有关主管部门责令改正，恢复原状，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8080817486163e01748ab5805703b7 := inBand 50000 200000
theorem rule_ff8080817486163e01748ab5805703b7 (fen : Nat) :
    fine_ff8080817486163e01748ab5805703b7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8080817486163e01748ab5805703b7 49999, fine_ff8080817486163e01748ab5805703b7 50000, fine_ff8080817486163e01748ab5805703b7 200000, fine_ff8080817486163e01748ab5805703b7 200001) =
    (false, true, true, false) := by decide

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文
第九条　对取用城镇开发边界地下水的取水申请，审批机关应当征求城市供水主管部门的意见，城市供水主管部门应当自收到征求意见材料之日起五个工作日内提出意见并转送取水审批机关。
在城市饮用水水源保护区内，任何单位和个人不得擅自凿井取水；对已建成的严重影响城市公共供水水源开采量的自备水源井，应当限量取水，直至关闭。
期限余量 · 「自收到征求意见材料之日起五个工作日内」
-/
def left_ff808181927f127601941be2b2ec7f1f := remaining .workday 5
theorem rule_ff808181927f127601941be2b2ec7f1f (used : Nat) :
    (∃ r : Int, left_ff808181927f127601941be2b2ec7f1f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181927f127601941be2b2ec7f1f .workday 4, left_ff808181927f127601941be2b2ec7f1f .workday 5, left_ff808181927f127601941be2b2ec7f1f .workday 6, left_ff808181927f127601941be2b2ec7f1f .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文
第三十六条　房屋租赁双方当事人应当自合同签订之日起三十日内，向房屋所在地市、县（市）人民政府建设行政主管部门办理房屋租赁登记备案。
期限余量 · 「自合同签订之日起三十日内」
-/
def left_4028abcc61277793016127f9b0543a6e := remaining .day 30
theorem rule_4028abcc61277793016127f9b0543a6e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f9b0543a6e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f9b0543a6e .day 29, left_4028abcc61277793016127f9b0543a6e .day 30, left_4028abcc61277793016127f9b0543a6e .day 31, left_4028abcc61277793016127f9b0543a6e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文
第二十二条　县级以上人民政府外来投资促进主管部门应当建立投诉、举报受理机制。接到投诉、举报的，自受理之日起3日内将投诉、举报事项交相关单位承办，承办单位应当自接到投诉、举报事项之日起30日内办结；重大、疑难投诉、举报事项经外来投资促进主管部门同意可以延长10日。承办单位于办结之日起3日内将办结情况反馈外来投资促进主管部门和投诉、举报人。
投诉、举报事项不属于承办单位职责范围的，承办单位应当自收到投诉、举报事项之日起2日内书面说明理由以及办理建议报同级人民政府，并提请外来投资促进主管部门另行交办。
投诉、举报事项存在涉及两个以上部门、超越承办单位职责范围、承办单位无法处理等重大、疑难情况的，由外来投资促进主管部门提请本级人民政府协调处理。
期限余量 · 「自受理之日起3日内」
-/
def left_ff8081817f3b2e8d017f4da6fdb73659 := remaining .day 3
theorem rule_ff8081817f3b2e8d017f4da6fdb73659 (used : Nat) :
    (∃ r : Int, left_ff8081817f3b2e8d017f4da6fdb73659 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817f3b2e8d017f4da6fdb73659 .day 2, left_ff8081817f3b2e8d017f4da6fdb73659 .day 3, left_ff8081817f3b2e8d017f4da6fdb73659 .day 4, left_ff8081817f3b2e8d017f4da6fdb73659 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文
第五十九条　违反本条例规定，施工单位未采取措施防治扬尘污染的，由县级以上人民政府住房城乡建设主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808081736bb19d0173f01d85a83e67 := inBand 1000000 10000000
theorem rule_ff808081736bb19d0173f01d85a83e67 (fen : Nat) :
    fine_ff808081736bb19d0173f01d85a83e67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808081736bb19d0173f01d85a83e67 999999, fine_ff808081736bb19d0173f01d85a83e67 1000000, fine_ff808081736bb19d0173f01d85a83e67 10000000, fine_ff808081736bb19d0173f01d85a83e67 10000001) =
    (false, true, true, false) := by decide

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文
第二十五条　用人单位违反本条例规定，侵害女职工合法权益的，县级以上地方工会可以向用人单位提出《劳动法律监督意见书》，要求其改正，用人单位应当及时改正；拒不改正的，县级以上地方工会可以向同级人民政府人力资源社会保障行政部门提出《劳动法律监督建议书》，人力资源社会保障行政部门应当受理，并在处理完毕之日起十五日内将结果书面通知工会。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016127ff47034084 := remaining .day 15
theorem rule_4028abcc61277793016127ff47034084 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ff47034084 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127ff47034084 .day 14, left_4028abcc61277793016127ff47034084 .day 15, left_4028abcc61277793016127ff47034084 .day 16, left_4028abcc61277793016127ff47034084 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文
第十七条　矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目竣工投入生产或者使用前，建设单位应当委托具有相应资质的安全技术服务机构对安全设施进行验收评价，编制建设项目安全验收评价报告。
安全设施竣工验收工作由建设单位组织。验收组应当由项目建设单位和设计、施工、监理、评价单位项目负责人以及具有相应专业资格的专家组成，按照法律、法规、规章和国家标准或者行业标准的规定组织验收。专家可以从省、设区的市人民政府负有安全生产监督管理职责的部门建立的专家库中聘请，组成专家组。
专家组应当出具安全设施竣工验收意见，建设单位应当出具安全设施竣工验收报告，验收人员应当签字确认，建设单位和验收人员应当对安全设施竣工验收结果负责。验收不合格的建设项目，不得投入生产或者使用。
建设单位应当自安全设施竣工验收合格之日起十五日内，将安全设施竣工验收报告等相关资料报送建设项目安全设施设计审查部门。负有安全生产监督管理职责的部门应当加强对建设单位验收活动和验收结果的监督核查。
期限余量 · 「自安全设施竣工验收合格之日起十五日内」
-/
def left_ff80818186024e9601860fc1742e412c := remaining .day 15
theorem rule_ff80818186024e9601860fc1742e412c (used : Nat) :
    (∃ r : Int, left_ff80818186024e9601860fc1742e412c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818186024e9601860fc1742e412c .day 14, left_ff80818186024e9601860fc1742e412c .day 15, left_ff80818186024e9601860fc1742e412c .day 16, left_ff80818186024e9601860fc1742e412c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文
第十三条　在宗教活动场所内新建或者改建建筑物，不改变宗教活动场所现有布局和功能的，应当报所在地县（市、区）宗教事务部门审批。县（市、区）宗教事务部门应当自受理之日起二十日内，作出批准或者不予批准的决定。
在宗教活动场所内新建或者改建建筑物，改变宗教活动场所现有布局和功能的，由县（市、区）宗教事务部门提出意见。属于寺观教堂的，经设区的市宗教事务部门审核，报省宗教事务部门，省宗教事务部门应当自收到材料之日起二十日内，作出批准或者不予批准的决定；属于其他固定宗教活动处所的，报设区的市宗教事务部门，设区的市宗教事务部门应当自收到材料之日起二十日内，作出批准或者不予批准的决定。
期限余量 · 「自受理之日起二十日内」
-/
def left_ff808081736ba742017409d2494450c3 := remaining .day 20
theorem rule_ff808081736ba742017409d2494450c3 (used : Nat) :
    (∃ r : Int, left_ff808081736ba742017409d2494450c3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808081736ba742017409d2494450c3 .day 19, left_ff808081736ba742017409d2494450c3 .day 20, left_ff808081736ba742017409d2494450c3 .day 21, left_ff808081736ba742017409d2494450c3 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文
第十五条　承包方转让土地承包经营权的，应当以书面形式向发包方提交申请。发包方应当在收到承包方的书面申请后十五日内，予以书面答复。
经发包方同意，承包方可以将全部或者部分土地承包经营权转让给本集体经济组织的其他农户，由该农户与发包方签订承包合同，确立新的承包关系，原承包方与发包方在该土地上的承包关系即行终止。
期限余量 · 「十五日内」
-/
def left_ff80818199614e1101997e829f585561 := remaining .day 15
theorem rule_ff80818199614e1101997e829f585561 (used : Nat) :
    (∃ r : Int, left_ff80818199614e1101997e829f585561 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818199614e1101997e829f585561 .day 14, left_ff80818199614e1101997e829f585561 .day 15, left_ff80818199614e1101997e829f585561 .day 16, left_ff80818199614e1101997e829f585561 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文
第二十七条　县级以上人民代表大会及其常务委员会作出的决议、决定，应当自公布之日起三十日内报上一级人民代表大会常务委员会备案。
县级以上人民政府发布的在本行政区域内具有普遍约束力的，涉及公民、法人和其他组织权利义务的决定、命令、意见、办法、通知等，应当自发布之日起三十日内报本级人民代表大会常务委员会备案。
期限余量 · 「自公布之日起三十日内」
-/
def left_4028abcc61277793016128079dc04976 := remaining .day 30
theorem rule_4028abcc61277793016128079dc04976 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128079dc04976 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128079dc04976 .day 29, left_4028abcc61277793016128079dc04976 .day 30, left_4028abcc61277793016128079dc04976 .day 31, left_4028abcc61277793016128079dc04976 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文
第五十二条　违反本办法规定，承担转产、扩大生产军品和维修保障任务的企业事业单位，未根据军事需求储备所需的设备、材料、配套产品和技术，或者未建立所需的专业技术队伍的，由县级以上人民政府责令限期改正；逾期不改的，强制其履行义务，并处以十万元以上二十万元以下的罚款。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def fine_4028abcc612777930161280197da4318 := inBand 10000000 20000000
theorem rule_4028abcc612777930161280197da4318 (fen : Nat) :
    fine_4028abcc612777930161280197da4318 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_4028abcc612777930161280197da4318 9999999, fine_4028abcc612777930161280197da4318 10000000, fine_4028abcc612777930161280197da4318 20000000, fine_4028abcc612777930161280197da4318 20000001) =
    (false, true, true, false) := by decide

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文
第三十条　设区的市、县（市、区）人民政府应当自征收土地预公告发布之日起一年内，提出土地征收申请，报省人民政府批准；需要国务院批准的，由省人民政府审核并转报。
征收土地申请经依法批准后，设区的市、县（市、区）人民政府应当自收到批准文件之日起十五个工作日内在拟征收土地所在的乡（镇）、街道和村、村民小组范围内依法发布征收土地公告。公告时间不得少于五个工作日。
期限余量 · 「自收到批准文件之日起十五个工作日内」
-/
def left_ff8081818f19d70e018f847252957562 := remaining .workday 15
theorem rule_ff8081818f19d70e018f847252957562 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f847252957562 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081818f19d70e018f847252957562 .workday 14, left_ff8081818f19d70e018f847252957562 .workday 15, left_ff8081818f19d70e018f847252957562 .workday 16, left_ff8081818f19d70e018f847252957562 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文
第十一条　任何组织和个人不得随意撤销、合并工会，或者把工会及其工作机构归属其他部门。但是，基层工会所在的用人单位终止或者被撤销的除外。
基层工会依法被撤销的，应当报告上一级工会。取得法人资格的，应当自撤销之日起三十日内，向原登记管理机关申请注销登记；会员的会籍按照规定予以保留或者接转。
期限余量 · 「自撤销之日起三十日内」
-/
def left_ff80818189b5c3300189d350909a4a16 := remaining .day 30
theorem rule_ff80818189b5c3300189d350909a4a16 (used : Nat) :
    (∃ r : Int, left_ff80818189b5c3300189d350909a4a16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818189b5c3300189d350909a4a16 .day 29, left_ff80818189b5c3300189d350909a4a16 .day 30, left_ff80818189b5c3300189d350909a4a16 .day 31, left_ff80818189b5c3300189d350909a4a16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
原文
第四条　归侨、侨眷的身份，根据本人申请，由其户籍所在地或者经常居住地的县级以上人民政府侨务行政主管部门按照国家有关规定审核认定。
申请认定归侨、侨眷身份的，应当提交书面申请、户籍、所在单位出具的证明、驻外使（领）馆的认证以及亲属关系证明等有关材料。县级以上人民政府侨务行政主管部门在收到书面申请和其他有关材料之日起15日内，应当发给符合条件的申请人归侨、侨眷身份认定书;对不符合条件的申请人，应当书面告知并说明理由。
期限余量 · 「15日内」
-/
def left_4028abcc61277793016127fa4dc33b11 := remaining .day 15
theorem rule_4028abcc61277793016127fa4dc33b11 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fa4dc33b11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127fa4dc33b11 .day 14, left_4028abcc61277793016127fa4dc33b11 .day 15, left_4028abcc61277793016127fa4dc33b11 .day 16, left_4028abcc61277793016127fa4dc33b11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文
第二十八条　村民委员会应当自觉接受村务监督委员会的监督，对村务监督委员会提出的意见、建议，应当在五日内作出答复。
期限余量 · 「五日内」
-/
def left_ff808081736bb19d0173f046fc253f4b := remaining .day 5
theorem rule_ff808081736bb19d0173f046fc253f4b (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0173f046fc253f4b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808081736bb19d0173f046fc253f4b .day 4, left_ff808081736bb19d0173f046fc253f4b .day 5, left_ff808081736bb19d0173f046fc253f4b .day 6, left_ff808081736bb19d0173f046fc253f4b .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文
第四十一条　违反本办法，擅自采集或者采伐国家和省重点保护的天然林木种质资源的，由县级以上人民政府林业主管部门责令停止违法行为，没收种质资源和违法所得，并处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817cea66e8017d028f97d7543d := inBand 500000 5000000
theorem rule_ff8081817cea66e8017d028f97d7543d (fen : Nat) :
    fine_ff8081817cea66e8017d028f97d7543d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817cea66e8017d028f97d7543d 499999, fine_ff8081817cea66e8017d028f97d7543d 500000, fine_ff8081817cea66e8017d028f97d7543d 5000000, fine_ff8081817cea66e8017d028f97d7543d 5000001) =
    (false, true, true, false) := by decide

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文
第十四条　民办学校取得办学许可证后，应当按照有关法律、行政法规的规定到民政部门办理登记手续。登记机关应当在5个工作日内进行登记，并予以公告。
期限余量 · 「5个工作日内」
-/
def left_4028abcc61277793016128077bfb4950 := remaining .workday 5
theorem rule_4028abcc61277793016128077bfb4950 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128077bfb4950 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016128077bfb4950 .workday 4, left_4028abcc61277793016128077bfb4950 .workday 5, left_4028abcc61277793016128077bfb4950 .workday 6, left_4028abcc61277793016128077bfb4950 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文
第四十五条　违反本办法规定，养老机构未按规定在醒目位置公示服务项目、收费依据和标准的，由实施许可的民政部门责令改正；拒不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_4028abcc6127779301612878fe413670 := inBand 100000 300000
theorem rule_4028abcc6127779301612878fe413670 (fen : Nat) :
    fine_4028abcc6127779301612878fe413670 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_4028abcc6127779301612878fe413670 99999, fine_4028abcc6127779301612878fe413670 100000, fine_4028abcc6127779301612878fe413670 300000, fine_4028abcc6127779301612878fe413670 300001) =
    (false, true, true, false) := by decide

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文
第八十条　占用道路从事经营、打场晒粮等与道路交通无关的活动的，由道路主管部门责令停止违法行为，并恢复原状;拒不停止违法行为或者恢复原状的，处一百元以上五百元以下罚款。
有前款行为，影响道路交通安全的，公安机关交通管理部门可以责令停止违法行为，迅速恢复交通。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_4028abcc612777930161287b643237a1 := inBand 10000 50000
theorem rule_4028abcc612777930161287b643237a1 (fen : Nat) :
    fine_4028abcc612777930161287b643237a1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc612777930161287b643237a1 9999, fine_4028abcc612777930161287b643237a1 10000, fine_4028abcc612777930161287b643237a1 50000, fine_4028abcc612777930161287b643237a1 50001) =
    (false, true, true, false) := by decide

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文
第二十九条　违反本办法第六条规定，猎捕陆生野生动物用于食用的，由县级以上人民政府野生动物保护主管部门或者有关保护区域管理机构按照职责分工没收猎获物、猎捕工具，吊销特许猎捕证或者狩猎证，并处猎获物价值十倍的罚款；没有猎获物或者猎获物价值不足一万元的，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808081736ba74201740ad771cb52d1 := inBand 1000000 5000000
theorem rule_ff808081736ba74201740ad771cb52d1 (fen : Nat) :
    fine_ff808081736ba74201740ad771cb52d1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081736ba74201740ad771cb52d1 999999, fine_ff808081736ba74201740ad771cb52d1 1000000, fine_ff808081736ba74201740ad771cb52d1 5000000, fine_ff808081736ba74201740ad771cb52d1 5000001) =
    (false, true, true, false) := by decide

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文
第十四条　集会、游行、示威的负责人对公安机关不许可的决定不服的，可以自接到决定通知之日起三日内，向作出决定的公安机关的同级人民政府申请复议；地区公安机关作出决定的，向地区行政公署申请复议；复议机关应当自接到申请复议书之日起三日内作出决定，并及时通知申请复议的负责人和公安机关。
期限余量 · 「自接到决定通知之日起三日内」
-/
def left_4028abcc6127779301612802b0f84450 := remaining .day 3
theorem rule_4028abcc6127779301612802b0f84450 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612802b0f84450 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612802b0f84450 .day 2, left_4028abcc6127779301612802b0f84450 .day 3, left_4028abcc6127779301612802b0f84450 .day 4, left_4028abcc6127779301612802b0f84450 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文
第二十一条　用人单位自录用劳动者之日起三十日内，以及与劳动者解除或者终止劳动关系之日起十五日内，到所在地公共就业服务机构办理登记手续。
劳动者从事个体经营或者灵活就业的，到公共就业服务机构办理就业登记手续。
在法定劳动年龄内有劳动能力、有就业需求、处于无业状态的城镇户籍人员，以及在城镇稳定就业满六个月后失业的农村劳动者和其他非本地户籍人员，到公共就业服务机构办理失业登记手续。
劳动者凭登记证明享受公共就业服务和就业扶持政策。
公共就业服务机构应当简化登记手续，提供便捷服务。
期限余量 · 「自录用劳动者之日起三十日内」
-/
def left_4028abcc61277793016127e291b12181 := remaining .day 30
theorem rule_4028abcc61277793016127e291b12181 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e291b12181 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e291b12181 .day 29, left_4028abcc61277793016127e291b12181 .day 30, left_4028abcc61277793016127e291b12181 .day 31, left_4028abcc61277793016127e291b12181 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文
第二十二条　招标人应当自接到评标委员会的书面评标报告之日起15日内确定中标人。
招标人应当按照评标委员会推荐的中标候选人排序确定中标人。排名在前的中标候选人放弃中标，或者未能按照招标文件的规定提交履约保证金或者其他形式履约担保的，招标人可以确定下一名中标候选人为中标人。
期限余量 · 「自接到评标委员会的书面评标报告之日起15日内」
-/
def left_4028abcc61277793016128076f2e4941 := remaining .day 15
theorem rule_4028abcc61277793016128076f2e4941 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128076f2e4941 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128076f2e4941 .day 14, left_4028abcc61277793016128076f2e4941 .day 15, left_4028abcc61277793016128076f2e4941 .day 16, left_4028abcc61277793016128076f2e4941 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文
第四十八条　违反本条例第二十一条规定的，由县人民政府生态环境主管部门予以警告，责令改正；拒不改正的，对生产经营者处以一千元以上五千元以下的罚款，对导游服务人员处以五十元以上二百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016ad82b6ef50de6 := inBand 100000 500000
theorem rule_2c90e5ba6a291d8f016ad82b6ef50de6 (fen : Nat) :
    fine_2c90e5ba6a291d8f016ad82b6ef50de6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016ad82b6ef50de6 99999, fine_2c90e5ba6a291d8f016ad82b6ef50de6 100000, fine_2c90e5ba6a291d8f016ad82b6ef50de6 500000, fine_2c90e5ba6a291d8f016ad82b6ef50de6 500001) =
    (false, true, true, false) := by decide

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文
第二十七条　施工单位、监理单位应当组建施工现场项目管理机构、项目监理机构，配备与工程规模和复杂程度相适应的管理人员。配备的管理人员应当与中标通知书、直接发包确认书载明的人员一致，并确保派驻的主要管理人员按照国家有关规定和合同约定到岗履职。
施工期间，施工现场配备的施工、监理管理人员不得擅自更换；确需更换的，应当符合国家和本省有关规定，并经建设单位同意。更换的施工、监理管理人员应当具备同等或者以上资格，更换人数不得超过三分之一。建设单位应当自人员更换之日起五个工作日内向项目所在地住房和城乡建设主管部门报告，住房和城乡建设主管部门应当记录并公开人员信息。
期限余量 · 「自人员更换之日起五个工作日内」
-/
def left_ff80818191d62db001920413fa5007d9 := remaining .workday 5
theorem rule_ff80818191d62db001920413fa5007d9 (used : Nat) :
    (∃ r : Int, left_ff80818191d62db001920413fa5007d9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818191d62db001920413fa5007d9 .workday 4, left_ff80818191d62db001920413fa5007d9 .workday 5, left_ff80818191d62db001920413fa5007d9 .workday 6, left_ff80818191d62db001920413fa5007d9 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文
第五条　建设工程勘察、设计单位终止勘察、设计业务的，应当自终止业务之日起三十日内，向颁发资质证书的机关或者其委托的部门报告，并妥善处理勘察、设计文件和档案，由颁发资质证书的机关注销其资质，收回资质证书。
期限余量 · 「自终止业务之日起三十日内」
-/
def left_ff80808172b5f6e30172bff0cb2805a0 := remaining .day 30
theorem rule_ff80808172b5f6e30172bff0cb2805a0 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f6e30172bff0cb2805a0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808172b5f6e30172bff0cb2805a0 .day 29, left_ff80808172b5f6e30172bff0cb2805a0 .day 30, left_ff80808172b5f6e30172bff0cb2805a0 .day 31, left_ff80808172b5f6e30172bff0cb2805a0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文
第十条　重大建设工程和可能产生严重次生灾害的建设工程，建设单位应当在项目申请前，委托地震安全性评价单位进行地震安全性评价，并将地震安全性评价报告报送省地震工作主管部门审定。省地震工作主管部门应当自收到地震安全性评价报告之日起十五日内进行审定，确定抗震设防要求。
期限余量 · 「自收到地震安全性评价报告之日起十五日内」
-/
def left_ff80808172b5f6e30172bffb50f305b9 := remaining .day 15
theorem rule_ff80808172b5f6e30172bffb50f305b9 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f6e30172bffb50f305b9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808172b5f6e30172bffb50f305b9 .day 14, left_ff80808172b5f6e30172bffb50f305b9 .day 15, left_ff80808172b5f6e30172bffb50f305b9 .day 16, left_ff80808172b5f6e30172bffb50f305b9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文
第十五条　律师为被羁押的犯罪嫌疑人申请取保候审，有决定权的机关应当在七日内作出是否同意的答复，不同意的应当说明理由。
期限余量 · 「七日内」
-/
def left_4028abcc61277793016127f85d1038f7 := remaining .day 7
theorem rule_4028abcc61277793016127f85d1038f7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f85d1038f7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127f85d1038f7 .day 6, left_4028abcc61277793016127f85d1038f7 .day 7, left_4028abcc61277793016127f85d1038f7 .day 8, left_4028abcc61277793016127f85d1038f7 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文
第三十三条　在技术贸易活动中，违反本条例有关规定的，按下列规定处理:
（一）伪造或骗取技术合同登记证明的，由技术市场主管部门没收其非法所得，处以500元以上2000以下罚款。有关部门追回其非法获得的优惠待遇。
（二）侵犯他人技术权益的，由技术市场主管部门责令停止侵害，赔偿损失。
（三）提供虚假技术或者以虚假技术信息牟利造成损失的，由技术市场主管部门会同工商行政管理部门没收其非法所得，并处500元以上2000元以下罚款;构成犯罪的，依法追究刑事责任。
（四）违反本条例第二十一条的，依照《中华人民共和国广告法》予以处理。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_4028abcc61277793016128621a08212d := inBand 50000 200000
theorem rule_4028abcc61277793016128621a08212d (fen : Nat) :
    fine_4028abcc61277793016128621a08212d fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc61277793016128621a08212d 49999, fine_4028abcc61277793016128621a08212d 50000, fine_4028abcc61277793016128621a08212d 200000, fine_4028abcc61277793016128621a08212d 200001) =
    (false, true, true, false) := by decide

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文
第三十五条　违反本条例规定，抗旱应急水源工程管理单位和抗旱物资储备单位拒不服从统一调度的，由县级以上人民政府水行政主管部门责令改正，给予警告;拒不改正的，强制执行，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016127faab923b7f := inBand 1000000 5000000
theorem rule_4028abcc61277793016127faab923b7f (fen : Nat) :
    fine_4028abcc61277793016127faab923b7f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127faab923b7f 999999, fine_4028abcc61277793016127faab923b7f 1000000, fine_4028abcc61277793016127faab923b7f 5000000, fine_4028abcc61277793016127faab923b7f 5000001) =
    (false, true, true, false) := by decide

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文
第二十一条　被督导单位可以自收到初步督导意见之日起十日内向教育督导机构提交异议申请和申辩意见。
教育督导机构应当结合被督导单位的异议申请和申辩意见，自督导结束之日起三十日内向被督导单位发出督导意见书。
期限余量 · 「自收到初步督导意见之日起十日内」
-/
def left_ff80818185c0c24e0185c417cd591ba3 := remaining .day 10
theorem rule_ff80818185c0c24e0185c417cd591ba3 (used : Nat) :
    (∃ r : Int, left_ff80818185c0c24e0185c417cd591ba3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818185c0c24e0185c417cd591ba3 .day 9, left_ff80818185c0c24e0185c417cd591ba3 .day 10, left_ff80818185c0c24e0185c417cd591ba3 .day 11, left_ff80818185c0c24e0185c417cd591ba3 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文
第六十条　违反本条例规定，在文物保护单位的保护范围内依法划设的管制空域擅自实施无人驾驶航空器飞行活动的，由公安机关责令停止飞行，可以处五百元以下罚款；情节严重的，没收实施违规飞行的无人驾驶航空器，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818197ef4c3f0197f890bb952553 := inBand 100000 1000000
theorem rule_ff80818197ef4c3f0197f890bb952553 (fen : Nat) :
    fine_ff80818197ef4c3f0197f890bb952553 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818197ef4c3f0197f890bb952553 99999, fine_ff80818197ef4c3f0197f890bb952553 100000, fine_ff80818197ef4c3f0197f890bb952553 1000000, fine_ff80818197ef4c3f0197f890bb952553 1000001) =
    (false, true, true, false) := by decide

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文
第五十二条　旅游管理部门应当建立健全旅游投诉制度，设立并公布旅游投诉的电话、互联网址，接受旅游者的投诉，并自收到投诉之日起七个工作日内予以答复。对应当由工商、价格等有关部门处理的，应当在两个工作日内转交处理，并告知投诉者。
期限余量 · 「自收到投诉之日起七个工作日内」
-/
def left_4028abcc61277793016128038bf44538 := remaining .workday 7
theorem rule_4028abcc61277793016128038bf44538 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128038bf44538 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc61277793016128038bf44538 .workday 6, left_4028abcc61277793016128038bf44538 .workday 7, left_4028abcc61277793016128038bf44538 .workday 8, left_4028abcc61277793016128038bf44538 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文
第二十三条　销售无线电发射设备的，应当自设备销售之日起三十日内向所在地无线电管理机构备案。
销售者不得销售未标注型号核准代码的无线电发射设备，不得擅自为所销售的无线电发射设备设置频率。
期限余量 · 「自设备销售之日起三十日内」
-/
def left_4028abcc612777930161282fd977735c := remaining .day 30
theorem rule_4028abcc612777930161282fd977735c (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282fd977735c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161282fd977735c .day 29, left_4028abcc612777930161282fd977735c .day 30, left_4028abcc612777930161282fd977735c .day 31, left_4028abcc612777930161282fd977735c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文
第六十条　违反本条例规定，向未成年人提供文身服务的，由市场监督管理部门责令改正，并处一万元以上三万元以下罚款；拒不改正的，责令停业，并处三万元以上三十万元以下罚款；有违法所得的，没收违法所得。医疗美容机构向未成年人提供文身服务的，由卫生健康部门按照上述规定予以处罚。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819014ec3f0190391b03a52919 := inBand 1000000 3000000
theorem rule_ff8081819014ec3f0190391b03a52919 (fen : Nat) :
    fine_ff8081819014ec3f0190391b03a52919 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819014ec3f0190391b03a52919 999999, fine_ff8081819014ec3f0190391b03a52919 1000000, fine_ff8081819014ec3f0190391b03a52919 3000000, fine_ff8081819014ec3f0190391b03a52919 3000001) =
    (false, true, true, false) := by decide

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文
第三十五条　因突发事件或者政策变化等特殊情况，需要对机关运行保障年度计划进行调整的，各级机关可以先行调整，并在调整后十五个工作日内向同级机关事务管理部门备案。
期限余量 · 「十五个工作日内」
-/
def left_ff80808177e75f880177f6f1f6b30e17 := remaining .workday 15
theorem rule_ff80808177e75f880177f6f1f6b30e17 (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880177f6f1f6b30e17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80808177e75f880177f6f1f6b30e17 .workday 14, left_ff80808177e75f880177f6f1f6b30e17 .workday 15, left_ff80808177e75f880177f6f1f6b30e17 .workday 16, left_ff80808177e75f880177f6f1f6b30e17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文
第十六条　村民选举委员会应当在选举日的二十日前将选民名单张榜公布。
村民对公布的选民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
村民选举委员会应当在选举日的三日前，将重新确定的选民名单公布，并向选民发放选民证。
期限余量 · 「自名单公布之日起五日内」
-/
def left_4028abcc612777930161287c99543828 := remaining .day 5
theorem rule_4028abcc612777930161287c99543828 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287c99543828 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc612777930161287c99543828 .day 4, left_4028abcc612777930161287c99543828 .day 5, left_4028abcc612777930161287c99543828 .day 6, left_4028abcc612777930161287c99543828 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文
第二十四条　违反本条例规定，作为良种推广、销售应当审定未经审定的林木品种的，由县级以上林业和草原主管部门责令停止违法行为，没收违法所得和种子，并处以二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff80818199e72d6e019a14272f4b6784 := inBand 2000000 20000000
theorem rule_ff80818199e72d6e019a14272f4b6784 (fen : Nat) :
    fine_ff80818199e72d6e019a14272f4b6784 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff80818199e72d6e019a14272f4b6784 1999999, fine_ff80818199e72d6e019a14272f4b6784 2000000, fine_ff80818199e72d6e019a14272f4b6784 20000000, fine_ff80818199e72d6e019a14272f4b6784 20000001) =
    (false, true, true, false) := by decide

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文
第十四条　省人民政府标准化行政主管部门应当自地方标准发布之日起三十日内，向国务院标准化行政主管部门备案。
设区的市人民政府标准化行政主管部门组织制定的地方标准，应当自发布之日起十五日内报省人民政府标准化行政主管部门。省人民政府标准化行政主管部门应当在十日内向国务院标准化行政主管部门备案。
期限余量 · 「自发布之日起十五日内」
-/
def left_ff80808175265dd40176a70084bf2402 := remaining .day 15
theorem rule_ff80808175265dd40176a70084bf2402 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176a70084bf2402 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd40176a70084bf2402 .day 14, left_ff80808175265dd40176a70084bf2402 .day 15, left_ff80808175265dd40176a70084bf2402 .day 16, left_ff80808175265dd40176a70084bf2402 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文
第十三条　申请设立森林公园，批准机关所属的林业主管部门应当组织有关专家实地考察、论证，出具书面意见。批准机关自受理申请之日起二十日内作出书面决定，符合条件的予以批准；不符合条件的，不予批准并书面说明理由。
未经批准，任何单位或者个人不得以森林公园名义开展相关活动。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_4028abcc61277793016127fce8253de4 := remaining .day 20
theorem rule_4028abcc61277793016127fce8253de4 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fce8253de4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127fce8253de4 .day 19, left_4028abcc61277793016127fce8253de4 .day 20, left_4028abcc61277793016127fce8253de4 .day 21, left_4028abcc61277793016127fce8253de4 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文
第四十九条　施工单位未按照民用建筑节能强制性标准和施工图设计文件要求进行施工的，由县级以上人民政府建设主管部门责令限期改正，处10万元以上50万元以下罚款。
罚款区间 · 「10万元以上50万元以下罚款」
-/
def fine_4028abcc612777930161281d11055e4a := inBand 10000000 50000000
theorem rule_4028abcc612777930161281d11055e4a (fen : Nat) :
    fine_4028abcc612777930161281d11055e4a fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_4028abcc612777930161281d11055e4a 9999999, fine_4028abcc612777930161281d11055e4a 10000000, fine_4028abcc612777930161281d11055e4a 50000000, fine_4028abcc612777930161281d11055e4a 50000001) =
    (false, true, true, false) := by decide

/- 《山西省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
原文
第二十一条　气候可行性论证机构应当将气候可行性论证报告报送省气象主管机构。省气象主管机构应当自收到气候可行性论证报告之日起二十个工作日内，组织有关专家进行评审，并出具书面评审意见。
期限余量 · 「自收到气候可行性论证报告之日起二十个工作日内」
-/
def left_ff808081774c72b3017766d414401145 := remaining .workday 20
theorem rule_ff808081774c72b3017766d414401145 (used : Nat) :
    (∃ r : Int, left_ff808081774c72b3017766d414401145 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808081774c72b3017766d414401145 .workday 19, left_ff808081774c72b3017766d414401145 .workday 20, left_ff808081774c72b3017766d414401145 .workday 21, left_ff808081774c72b3017766d414401145 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文
第二十四条　违反本条例，有下列行为之一的，由县级以上气象主管部门按下列规定予以处罚:
（一）无线寻呼系统、声讯服务系统、计算机网络、电子屏幕媒体，在经营活动中传播非气象主管部门所属气象台站提供的和不是直接从气象主管部门所属气象台站取得的气象预报、灾害性天气警报的，责令停止传播行为，并处以五千元以上一万元以下罚款;
（二）不按规定安装防雷安全设施或者防雷安全设施经检测不合格的，责令限期改正;逾期不改正的，处以一千元以上三千元以下罚款;
（三）未经气象主管部门进行技术资格认定，充灌、施放经营性升空气球的，责令停止充灌、施放行为，并处以五百元以上二千元以下罚款;
（四）在气象台站探测环境保护范围内，种植树木、高秆作物，影响气象探测的，责令停止违法行为，限期改正，并可处以三十元以上一百元以下罚款。
在气象台站探测环境保护范围内，建造建筑物、构筑物，炼焦，烧砖，影响气象探测的，由县级以上气象主管部门责令停止违法行为，限期改正，并可处以一千元以上三千元以下罚款。但法律、法规规定由建设行政主管部门、土地行政主管部门、环境保护行政主管部门给予处罚的，从其规定。
罚款区间 · 「三十元以上一百元以下罚款」
-/
def fine_4028abcc6127779301612815045055af := inBand 3000 10000
theorem rule_4028abcc6127779301612815045055af (fen : Nat) :
    fine_4028abcc6127779301612815045055af fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 7000 :=
  offset_iff 3000 10000 fen (by decide)
example : (fine_4028abcc6127779301612815045055af 2999, fine_4028abcc6127779301612815045055af 3000, fine_4028abcc6127779301612815045055af 10000, fine_4028abcc6127779301612815045055af 10001) =
    (false, true, true, false) := by decide

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文
第三十二条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告，可以并处1万元以上5万元以下的罚款;对单位或者个人造成损失的，依法承担赔偿责任;构成犯罪的，依法追究刑事责任:
（一）非法向社会发布灾害性天气警报、预警信号的;
（二）传播虚假气象灾害信息的;
（三）未及时播发灾害性天气警报、预警信号的。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_4028abcc61277793016127f8e0a53988 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127f8e0a53988 (fen : Nat) :
    fine_4028abcc61277793016127f8e0a53988 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127f8e0a53988 999999, fine_4028abcc61277793016127f8e0a53988 1000000, fine_4028abcc61277793016127f8e0a53988 5000000, fine_4028abcc61277793016127f8e0a53988 5000001) =
    (false, true, true, false) := by decide

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文
第三十一条　当事人对处罚不服的，可在接到处罚通知之日起十五日内，向作出处罚决定部门的上一级主管部门申请复议，上一级主管部门应当在三十日内作出复议决定。对复议决定仍不服的，可在接到复议决定之日起十五日内向人民法院起诉。当事人也可以在接到处罚通知之日起十五日内，直接向人民法院起诉。当事人逾期不申请复议或不向人民法院起诉又不履行处罚决定的，由作出处罚决定的部门申请人民法院强制执行。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161280726de48ec := remaining .day 30
theorem rule_4028abcc612777930161280726de48ec (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280726de48ec .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161280726de48ec .day 29, left_4028abcc612777930161280726de48ec .day 30, left_4028abcc612777930161280726de48ec .day 31, left_4028abcc612777930161280726de48ec .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文
第五十六条　违反本条例规定，向工业集聚区污水集中处理设施排放的废水未按照规定进行预处理，未达到行业水污染物排放标准的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff80808172b5f6e30172f88a10281cd9 := inBand 10000000 100000000
theorem rule_ff80808172b5f6e30172f88a10281cd9 (fen : Nat) :
    fine_ff80808172b5f6e30172f88a10281cd9 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff80808172b5f6e30172f88a10281cd9 9999999, fine_ff80808172b5f6e30172f88a10281cd9 10000000, fine_ff80808172b5f6e30172f88a10281cd9 100000000, fine_ff80808172b5f6e30172f88a10281cd9 100000001) =
    (false, true, true, false) := by decide

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文
第二十七条　对取用城市规划区地下水的取水申请，审批机关应当征求城市建设主管部门的意见，城市建设主管部门应当自收到征求意见材料之日起5个工作日内提出意见并转送取水审批机关。
期限余量 · 「自收到征求意见材料之日起5个工作日内」
-/
def left_ff808181923a4d0c0192754e351244ae := remaining .workday 5
theorem rule_ff808181923a4d0c0192754e351244ae (used : Nat) :
    (∃ r : Int, left_ff808181923a4d0c0192754e351244ae .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181923a4d0c0192754e351244ae .workday 4, left_ff808181923a4d0c0192754e351244ae .workday 5, left_ff808181923a4d0c0192754e351244ae .workday 6, left_ff808181923a4d0c0192754e351244ae .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文
第十九条　违反本条例规定，在重点保护区范围内设置排污口，排放未达到国家标准的污水的，由县级以上人民政府责令限期拆除、恢复原状;逾期不拆除、不恢复原状的，强行拆除、恢复原状，并处5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def fine_4028abcc6127779301612815b9f4567e := inBand 5000000 10000000
theorem rule_4028abcc6127779301612815b9f4567e (fen : Nat) :
    fine_4028abcc6127779301612815b9f4567e fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612815b9f4567e 4999999, fine_4028abcc6127779301612815b9f4567e 5000000, fine_4028abcc6127779301612815b9f4567e 10000000, fine_4028abcc6127779301612815b9f4567e 10000001) =
    (false, true, true, false) := by decide

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文
第三十四条　违反本条例规定，排污单位未按照规定制定水污染事故防范和应急方案的，由县级以上人民政府环境保护主管部门责令改正；情节严重的，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8080816ea719d7016eafe17c793b99 := inBand 2000000 10000000
theorem rule_ff8080816ea719d7016eafe17c793b99 (fen : Nat) :
    fine_ff8080816ea719d7016eafe17c793b99 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8080816ea719d7016eafe17c793b99 1999999, fine_ff8080816ea719d7016eafe17c793b99 2000000, fine_ff8080816ea719d7016eafe17c793b99 10000000, fine_ff8080816ea719d7016eafe17c793b99 10000001) =
    (false, true, true, false) := by decide

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文
第四十六条　违反本条例规定，在引调水工程沿线保护范围内从事采石、采砂、取土、爆破等活动的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清除障碍或者采取补救措施，并处一万元以上五万元以下的罚款，有违法所得的没收违法所得。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc6127779301612829a7096c83 := inBand 1000000 5000000
theorem rule_4028abcc6127779301612829a7096c83 (fen : Nat) :
    fine_4028abcc6127779301612829a7096c83 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612829a7096c83 999999, fine_4028abcc6127779301612829a7096c83 1000000, fine_4028abcc6127779301612829a7096c83 5000000, fine_4028abcc6127779301612829a7096c83 5000001) =
    (false, true, true, false) := by decide

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文
第三十三条　违反本条例规定，在河道管理范围内修建围堤、阻水渠道、阻水道路的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，可以处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081818a1cb709018a630a77e4529e := inBand 2000000 10000000
theorem rule_ff8081818a1cb709018a630a77e4529e (fen : Nat) :
    fine_ff8081818a1cb709018a630a77e4529e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818a1cb709018a630a77e4529e 1999999, fine_ff8081818a1cb709018a630a77e4529e 2000000, fine_ff8081818a1cb709018a630a77e4529e 10000000, fine_ff8081818a1cb709018a630a77e4529e 10000001) =
    (false, true, true, false) := by decide

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文
第十五条　审批机关应当自受理申请之日起二十日内决定批准或者不予批准。二十日内不能作出决定的，经本行政机关负责人批准，可以延长十日，并应当将延长期限的理由告知申请人。但是，法律、法规另有规定的，依照其规定。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff80818185e7f7ab0185f64f492e3a4f := remaining .day 20
theorem rule_ff80818185e7f7ab0185f64f492e3a4f (used : Nat) :
    (∃ r : Int, left_ff80818185e7f7ab0185f64f492e3a4f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818185e7f7ab0185f64f492e3a4f .day 19, left_ff80818185e7f7ab0185f64f492e3a4f .day 20, left_ff80818185e7f7ab0185f64f492e3a4f .day 21, left_ff80818185e7f7ab0185f64f492e3a4f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6
原文
第十四条　强制医疗案件的被申请人或者被告人没有委托诉讼代理人的，人民法院应当自受理强制医疗申请或者发现被告人符合强制医疗条件之日起三日内，通知法律援助机构指派律师为其提供法律援助。
期限余量 · 「自受理强制医疗申请或者发现被告人符合强制医疗条件之日起三日内」
-/
def left_ff808181927f127601941a91794273a6 := remaining .day 3
theorem rule_ff808181927f127601941a91794273a6 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601941a91794273a6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181927f127601941a91794273a6 .day 2, left_ff808181927f127601941a91794273a6 .day 3, left_ff808181927f127601941a91794273a6 .day 4, left_ff808181927f127601941a91794273a6 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文
第三十八条　消费者协会收到消费者投诉后，应当在七个工作日内作出是否受理的决定并告知消费者。决定受理的，应当自受理之日起四十五个工作日内结束调查、调解；不予受理或者受理后调解不成的，应当说明理由，并告知消费者可以选择的其他解决争议的途径。
消费者协会在调查、调解过程中发现经营者涉嫌违法经营的，应当书面告知有关行政部门。
期限余量 · 「自受理之日起四十五个工作日内」
-/
def left_ff8081818c24df58018ccd5c92b15b57 := remaining .workday 45
theorem rule_ff8081818c24df58018ccd5c92b15b57 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018ccd5c92b15b57 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .workday 45 used
example : (left_ff8081818c24df58018ccd5c92b15b57 .workday 44, left_ff8081818c24df58018ccd5c92b15b57 .workday 45, left_ff8081818c24df58018ccd5c92b15b57 .workday 46, left_ff8081818c24df58018ccd5c92b15b57 .day 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文
第六十二条　依照《中华人民共和国消防法》有关规定，责令停产停业，对经济和社会生活影响较大的，由住房和城乡建设主管部门或者应急管理部门报请本级人民政府决定。人民政府应当自收到报告之日起七个工作日内依法作出同意或者不同意的决定。
期限余量 · 「自收到报告之日起七个工作日内」
-/
def left_ff808181927f12760196adf5aba039f1 := remaining .workday 7
theorem rule_ff808181927f12760196adf5aba039f1 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760196adf5aba039f1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181927f12760196adf5aba039f1 .workday 6, left_ff808181927f12760196adf5aba039f1 .workday 7, left_ff808181927f12760196adf5aba039f1 .workday 8, left_ff808181927f12760196adf5aba039f1 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文
第十七条　设区的市国家安全机关应当自受理申请之日起二十个工作日内作出许可决定。二十个工作日内不能作出决定的，经本级国家安全机关负责人批准，可以延长十个工作日，并将延长期限的理由告知申请人。
需要进行听证、检测、鉴定和专家评审的，所需时间不计入规定的许可期限内。设区的市国家安全机关应当将所需时间告知申请人。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_ff8081819c46fdc3019ca360bbd5280b := remaining .workday 20
theorem rule_ff8081819c46fdc3019ca360bbd5280b (used : Nat) :
    (∃ r : Int, left_ff8081819c46fdc3019ca360bbd5280b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819c46fdc3019ca360bbd5280b .workday 19, left_ff8081819c46fdc3019ca360bbd5280b .workday 20, left_ff8081819c46fdc3019ca360bbd5280b .workday 21, left_ff8081819c46fdc3019ca360bbd5280b .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文
第十二条　县级以上人民政府民族事务行政主管部门应当自收到申请之日起20日内，分别按照本条例第十条第一款和第三款规定的条件，作出批准或者不予批准生产经营清真食品的决定。批准的，应当发给清真食品生产经营许可证和清真标志牌;不予批准的，应当向申请人书面说明理由。
期限余量 · 「自收到申请之日起20日内」
-/
def left_4028abcc61277793016127fa3da63b03 := remaining .day 20
theorem rule_4028abcc61277793016127fa3da63b03 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fa3da63b03 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127fa3da63b03 .day 19, left_4028abcc61277793016127fa3da63b03 .day 20, left_4028abcc61277793016127fa3da63b03 .day 21, left_4028abcc61277793016127fa3da63b03 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文
第三十六条　违反本条例规定，建设项目擅自占用省级重要湿地的，由县级以上人民政府林业草原等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米五百元以上二千元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff80818187c29620018831c9c47224d8 := inBand 50000 200000
theorem rule_ff80818187c29620018831c9c47224d8 (fen : Nat) :
    fine_ff80818187c29620018831c9c47224d8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80818187c29620018831c9c47224d8 49999, fine_ff80818187c29620018831c9c47224d8 50000, fine_ff80818187c29620018831c9c47224d8 200000, fine_ff80818187c29620018831c9c47224d8 200001) =
    (false, true, true, false) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文
第十四条　燃气经营包括管道燃气经营、瓶装液化石油气经营和车用燃气经营等。
从事燃气经营活动的企业，应当向所在地设区的市有关部门申请取得燃气经营许可证。取得燃气经营许可证应当具备下列条件：
燃气经营区域、燃气种类、供应方式和规模、燃气设施布局等符合城镇燃气发展专项规划的要求；
有符合国家标准的燃气气源；
有符合国家标准的燃气供应、计量、安全等设施，竣工验收合格并依法备案；
有固定的经营场所、完善的经营方案、健全的安全管理制度；
有健全的燃气应急预案、安全评价报告、双重预防机制工作报告，具有与供气规模相适应的抢险能力；
企业主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并由燃气管理部门考核合格；
设区的市人民政府燃气管理部门出具的技术审查意见；
法律、法规规定的其他条件。
燃气经营企业从事气瓶充装活动的，应当依法取得气瓶充装许可证。
有关部门应当自受理申请之日起十二个工作日内，对符合前款规定条件的燃气经营企业核发燃气经营许可证，并自核发之日起五个工作日内将相关信息和资料移送同级人民政府燃气管理部门；对不符合条件的，书面通知申请人并说明理由。燃气经营许可证有效期限为三年。
依法取得燃气经营许可的企业，应当依照许可的经营类别、区域和期限等从事燃气经营活动。
期限余量 · 「自受理申请之日起十二个工作日内」
-/
def left_ff80818180adcc8a0180df819f3770d0 := remaining .workday 12
theorem rule_ff80818180adcc8a0180df819f3770d0 (used : Nat) :
    (∃ r : Int, left_ff80818180adcc8a0180df819f3770d0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 12 :=
  remaining_iff .workday 12 used
example : (left_ff80818180adcc8a0180df819f3770d0 .workday 11, left_ff80818180adcc8a0180df819f3770d0 .workday 12, left_ff80818180adcc8a0180df819f3770d0 .workday 13, left_ff80818180adcc8a0180df819f3770d0 .day 12) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文
第十四条　筹备组应当自成立之日起九十日内，在物业所在地的物业管理主管部门、居（村）民委员会指导下，组织召开首次业主大会会议；逾期不能召开的，筹备组自行解散。
首次业主大会会议应当通过管理规约、业主大会议事规则，选举业主委员会。
期限余量 · 「自成立之日起九十日内」
-/
def left_ff8081819c46f9bb019cb1b1dd3e5694 := remaining .day 90
theorem rule_ff8081819c46f9bb019cb1b1dd3e5694 (used : Nat) :
    (∃ r : Int, left_ff8081819c46f9bb019cb1b1dd3e5694 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081819c46f9bb019cb1b1dd3e5694 .day 89, left_ff8081819c46f9bb019cb1b1dd3e5694 .day 90, left_ff8081819c46f9bb019cb1b1dd3e5694 .day 91, left_ff8081819c46f9bb019cb1b1dd3e5694 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文
第三十条　违反本条例第十二条第二款规定的，由电力管理部门责令改正；拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_4028abcc61277793016127e34db5224e := inBand 20000 50000
theorem rule_4028abcc61277793016127e34db5224e (fen : Nat) :
    fine_4028abcc61277793016127e34db5224e fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_4028abcc61277793016127e34db5224e 19999, fine_4028abcc61277793016127e34db5224e 20000, fine_4028abcc61277793016127e34db5224e 50000, fine_4028abcc61277793016127e34db5224e 50001) =
    (false, true, true, false) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文
第十九条　已登记的电动自行车所有权发生转移的，所有人应当自车辆交付之日起三十日内，向公安机关交通管理部门申请办理转让登记，并提交原所有人和所有人的身份证明以及相关材料。
已登记的电动自行车遗失、灭失、损毁或者因质量问题退车的，所有人应当向公安机关交通管理部门申请办理注销登记。
申请办理电动自行车转让、注销登记的，电动自行车所有人应当配合将涉及该车辆的道路交通安全违法行为和交通事故处理完毕。
期限余量 · 「自车辆交付之日起三十日内」
-/
def left_ff8081819ff54ab801a12f6b417e61c2 := remaining .day 30
theorem rule_ff8081819ff54ab801a12f6b417e61c2 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a12f6b417e61c2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54ab801a12f6b417e61c2 .day 29, left_ff8081819ff54ab801a12f6b417e61c2 .day 30, left_ff8081819ff54ab801a12f6b417e61c2 .day 31, left_ff8081819ff54ab801a12f6b417e61c2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
原文
第二十五条　畜禽定点屠宰厂（场）歇业、停业预计超过三十日的，应当自歇业、停业之日起十日内向县（市、区）人民政府农业农村主管部门报告；超过一百八十日的，县（市、区）人民政府农业农村主管部门应当向设区的市人民政府农业农村主管部门报告。
畜禽定点屠宰厂（场）歇业、停业超过一百八十日拟重新开业的，由县（市、区）人民政府农业农村主管部门进行审查、提出意见，并向设区的市人民政府农业农村主管部门报告，设区的市人民政府农业农村主管部门应当在接到报告之日起十日内提出处理意见。
期限余量 · 「自歇业、停业之日起十日内」
-/
def left_ff808181907350630190954359de042f := remaining .day 10
theorem rule_ff808181907350630190954359de042f (used : Nat) :
    (∃ r : Int, left_ff808181907350630190954359de042f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181907350630190954359de042f .day 9, left_ff808181907350630190954359de042f .day 10, left_ff808181907350630190954359de042f .day 11, left_ff808181907350630190954359de042f .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文
第三十五条　采矿权人停办或者关闭矿山的，应当自决定停办或者关闭矿山之日起30日内，按照国家规定向有关部门提交闭坑地质报告，并向原发证机关办理采矿许可证注销登记手续。
期限余量 · 「自决定停办或者关闭矿山之日起30日内」
-/
def left_4028abcc6127779301612815006955aa := remaining .day 30
theorem rule_4028abcc6127779301612815006955aa (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612815006955aa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612815006955aa .day 29, left_4028abcc6127779301612815006955aa .day 30, left_4028abcc6127779301612815006955aa .day 31, left_4028abcc6127779301612815006955aa .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文
第四十二条　认定失信行为的具有法律效力的文书依法被变更、撤销或者确认无效的，有关公共信用信息提供单位应当自具有法律效力的文书被变更、撤销或者确认无效之日起五日内更正或者删除该信用信息，同时告知社会信用工作机构，社会信用工作机构应当在三日内更正或者删除该信用信息。
期限余量 · 「自具有法律效力的文书被变更、撤销或者确认无效之日起五日内」
-/
def left_ff80818182fdda2a01830ccb777f13ff := remaining .day 5
theorem rule_ff80818182fdda2a01830ccb777f13ff (used : Nat) :
    (∃ r : Int, left_ff80818182fdda2a01830ccb777f13ff .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80818182fdda2a01830ccb777f13ff .day 4, left_ff80818182fdda2a01830ccb777f13ff .day 5, left_ff80818182fdda2a01830ccb777f13ff .day 6, left_ff80818182fdda2a01830ccb777f13ff .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文
第十五条　在公共场所随地吐痰的，由县级以上人民政府城市管理行政执法部门或者其依法委托的单位责令清除痰渍，并可以予以警告；拒不清除的，可以按照下列规定予以处罚：
（一）在室外公共场所随地吐痰的，处一百元以上二百元以下的罚款；
（二）在室内公共场所随地吐痰的，处二百元以上三百元以下的罚款；
（三）在公共交通工具、电梯轿厢等公共密闭空间内随地吐痰的，处三百元以上五百元以下的罚款。
违反本规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_ff8080817486163e01748a8566ac02b4 := inBand 10000 20000
theorem rule_ff8080817486163e01748a8566ac02b4 (fen : Nat) :
    fine_ff8080817486163e01748a8566ac02b4 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8080817486163e01748a8566ac02b4 9999, fine_ff8080817486163e01748a8566ac02b4 10000, fine_ff8080817486163e01748a8566ac02b4 20000, fine_ff8080817486163e01748a8566ac02b4 20001) =
    (false, true, true, false) := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文
第二十条　出租、转让场所或者设施设备用于化工、医药产品生产、储存的，出租者、转让者应当自出租或者转让之日起五日内向所在地公安机关报告。
物业服务企业和房屋出租人、管理人发现承租人在出租房屋内有毒品违法犯罪行为的，应当及时报告所在地公安机关并配合调查取证。
期限余量 · 「自出租或者转让之日起五日内」
-/
def left_ff808081752b7d4301767365d700061e := remaining .day 5
theorem rule_ff808081752b7d4301767365d700061e (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301767365d700061e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808081752b7d4301767365d700061e .day 4, left_ff808081752b7d4301767365d700061e .day 5, left_ff808081752b7d4301767365d700061e .day 6, left_ff808081752b7d4301767365d700061e .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省禁牧轮牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863
原文
第二十二条　违反本条例第十二条规定，损毁或者擅自移动界桩、围栏、标识等设施的，由县级人民政府林业草原主管部门处五百元以上两千元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def fine_ff80818186024df301860fca3f835863 := inBand 50000 200000
theorem rule_ff80818186024df301860fca3f835863 (fen : Nat) :
    fine_ff80818186024df301860fca3f835863 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80818186024df301860fca3f835863 49999, fine_ff80818186024df301860fca3f835863 50000, fine_ff80818186024df301860fca3f835863 200000, fine_ff80818186024df301860fca3f835863 200001) =
    (false, true, true, false) := by decide

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文
第三十三条　违反本条例规定，擅自拆除、改（扩）建红色文化遗址的，由县级以上人民政府文物或者退役军人事务行政主管部门责令限期改正；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff80808172b5fee80172ca31d36c094c := inBand 5000000 50000000
theorem rule_ff80808172b5fee80172ca31d36c094c (fen : Nat) :
    fine_ff80808172b5fee80172ca31d36c094c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80808172b5fee80172ca31d36c094c 4999999, fine_ff80808172b5fee80172ca31d36c094c 5000000, fine_ff80808172b5fee80172ca31d36c094c 50000000, fine_ff80808172b5fee80172ca31d36c094c 50000001) =
    (false, true, true, false) := by decide

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文
第十四条　统计调查项目及其统计调查制度应当自批准之日起十日内，由审批机关公布，涉及国家秘密的统计调查项目除外。
地方统计调查项目及其统计调查制度未经批准或者虽经批准但未依法公布的，不得组织实施。但发生对本省经济社会发展产生重大影响的自然灾害、社会公共卫生等突发事件时，经省人民政府批准实施的临时性统计调查项目除外。
期限余量 · 「自批准之日起十日内」
-/
def left_ff808181799df6140179b1ebdd9e328d := remaining .day 10
theorem rule_ff808181799df6140179b1ebdd9e328d (used : Nat) :
    (∃ r : Int, left_ff808181799df6140179b1ebdd9e328d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181799df6140179b1ebdd9e328d .day 9, left_ff808181799df6140179b1ebdd9e328d .day 10, left_ff808181799df6140179b1ebdd9e328d .day 11, left_ff808181799df6140179b1ebdd9e328d .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文
第四十条　违反本条例规定，建设单位要求设计、施工、监理、检测单位降低绿色建筑建设指标进行设计、施工、监理、检测的，由县级以上人民政府住房和城乡建设主管部门责令改正，处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_ff80818185e7f9390185f64656b14fb4 := inBand 20000000 50000000
theorem rule_ff80818185e7f9390185f64656b14fb4 (fen : Nat) :
    fine_ff80818185e7f9390185f64656b14fb4 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff80818185e7f9390185f64656b14fb4 19999999, fine_ff80818185e7f9390185f64656b14fb4 20000000, fine_ff80818185e7f9390185f64656b14fb4 50000000, fine_ff80818185e7f9390185f64656b14fb4 50000001) =
    (false, true, true, false) := by decide

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文
第四十三条　违反本条例规定，用水单位和个人擅自停止使用节水设施的，由有关主管部门责令限期改正；逾期未改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80818197ef4c3f0197f886cebd24f4 := inBand 1000000 5000000
theorem rule_ff80818197ef4c3f0197f886cebd24f4 (fen : Nat) :
    fine_ff80818197ef4c3f0197f886cebd24f4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818197ef4c3f0197f886cebd24f4 999999, fine_ff80818197ef4c3f0197f886cebd24f4 1000000, fine_ff80818197ef4c3f0197f886cebd24f4 5000000, fine_ff80818197ef4c3f0197f886cebd24f4 5000001) =
    (false, true, true, false) := by decide

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文
第三十九条　违反本条例规定，固定资产投资项目未进行节能验收或者验收不合格擅自投入生产、使用的，由节能主管部门责令限期改正，并处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff808181907351a50191018b21cf6352 := inBand 3000000 5000000
theorem rule_ff808181907351a50191018b21cf6352 (fen : Nat) :
    fine_ff808181907351a50191018b21cf6352 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff808181907351a50191018b21cf6352 2999999, fine_ff808181907351a50191018b21cf6352 3000000, fine_ff808181907351a50191018b21cf6352 5000000, fine_ff808181907351a50191018b21cf6352 5000001) =
    (false, true, true, false) := by decide

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文
第十三条　有下列情形之一的，行政执法机关可以书面请求相关行政执法机关协助：
（一）独立行使行政执法权不能实现行政管理目的的；
（二）不能通过自行调查取得所需资料的；
（三）所需要的文书、资料、信息为其他行政执法机关所掌握，自行收集难以取得的；
（四）需要请求行政执法协助的其他情形。
实施行政执法协助的，由请求机关向协助机关发出《行政执法协助函》。发生或者遇到突发事件或者不可抗力等紧急情况的，可以口头告知需要协助的事项和要求，在紧急情况消除后的三个工作日内补办《行政执法协助函》。
被请求协助的行政执法机关应当予以配合。
期限余量 · 「三个工作日内」
-/
def left_ff80808172b5fee80172f8854c251b39 := remaining .workday 3
theorem rule_ff80808172b5fee80172f8854c251b39 (used : Nat) :
    (∃ r : Int, left_ff80808172b5fee80172f8854c251b39 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80808172b5fee80172f8854c251b39 .workday 2, left_ff80808172b5fee80172f8854c251b39 .workday 3, left_ff80808172b5fee80172f8854c251b39 .workday 4, left_ff80808172b5fee80172f8854c251b39 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文
第十条　县（市、区）人民政府确定的主管部门应当自接到申报之日起20日内完成调查、核实、确认工作，并将确认结果书面通知申报人;情况复杂的，可以延长至40日。
期限余量 · 「自接到申报之日起20日内」
-/
def left_4028abcc61277793016128077786494b := remaining .day 20
theorem rule_4028abcc61277793016128077786494b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128077786494b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016128077786494b .day 19, left_4028abcc61277793016128077786494b .day 20, left_4028abcc61277793016128077786494b .day 21, left_4028abcc61277793016128077786494b .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文
第十三条　互联单位、接入单位、使用计算机信息网络国际联网的法人和其他组织，应当自网络正式联通之日起三十日内，到全国互联网安全管理服务平台办理备案手续。
期限余量 · 「自网络正式联通之日起三十日内」
-/
def left_ff808181927f0e7b0192f4f91f2e38de := remaining .day 30
theorem rule_ff808181927f0e7b0192f4f91f2e38de (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0192f4f91f2e38de .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b0192f4f91f2e38de .day 29, left_ff808181927f0e7b0192f4f91f2e38de .day 30, left_ff808181927f0e7b0192f4f91f2e38de .day 31, left_ff808181927f0e7b0192f4f91f2e38de .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文
第九条　计量检定机构应当自接到受检计量器具之日起十日内完成检定工作;特殊情况需延长的，由检定机构与送检单位协商确定检定期限。
期限余量 · 「自接到受检计量器具之日起十日内」
-/
def left_4028abcc612777930161281a1be45b11 := remaining .day 10
theorem rule_4028abcc612777930161281a1be45b11 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281a1be45b11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161281a1be45b11 .day 9, left_4028abcc612777930161281a1be45b11 .day 10, left_4028abcc612777930161281a1be45b11 .day 11, left_4028abcc612777930161281a1be45b11 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文
第四十一条　违反本条例规定，电信业务经营者将未经验收或者验收不合格的通信设施接入公用通信网的，由省通信管理部门责令限期改正；逾期未改正的，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff80818197ef49f70197f88bd143286d := inBand 10000000 30000000
theorem rule_ff80818197ef49f70197f88bd143286d (fen : Nat) :
    fine_ff80818197ef49f70197f88bd143286d fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff80818197ef49f70197f88bd143286d 9999999, fine_ff80818197ef49f70197f88bd143286d 10000000, fine_ff80818197ef49f70197f88bd143286d 30000000, fine_ff80818197ef49f70197f88bd143286d 30000001) =
    (false, true, true, false) := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文
第四十九条　违反本条例规定，客运站经营者未按月结算并支付的，由交通运输主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818a1cb709018a62d13a8d4ff8 := inBand 1000000 5000000
theorem rule_ff8081818a1cb709018a62d13a8d4ff8 (fen : Nat) :
    fine_ff8081818a1cb709018a62d13a8d4ff8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818a1cb709018a62d13a8d4ff8 999999, fine_ff8081818a1cb709018a62d13a8d4ff8 1000000, fine_ff8081818a1cb709018a62d13a8d4ff8 5000000, fine_ff8081818a1cb709018a62d13a8d4ff8 5000001) =
    (false, true, true, false) := by decide

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文
第十六条　邮政企业对具备通邮条件的新用户，应当自其办理邮件投递登记手续之日起五个工作日内通邮。
用户变更名称、投递地址的，应当提前五个工作日书面通知邮政企业。
邮政企业对不具备通邮条件的用户，应当将邮件投递至与用户商定的地点。
期限余量 · 「自其办理邮件投递登记手续之日起五个工作日内」
-/
def left_4028abcc6127779301612815d2e9569a := remaining .workday 5
theorem rule_4028abcc6127779301612815d2e9569a (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612815d2e9569a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc6127779301612815d2e9569a .workday 4, left_4028abcc6127779301612815d2e9569a .workday 5, left_4028abcc6127779301612815d2e9569a .workday 6, left_4028abcc6127779301612815d2e9569a .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文
第四十七条　违反本条例第二十一条第四款规定提供抗震设防要求的，由县级以上地震工作主管部门责令改正，并处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80808172b5f6e30172bfe752ef0587 := inBand 1000000 5000000
theorem rule_ff80808172b5f6e30172bfe752ef0587 (fen : Nat) :
    fine_ff80808172b5f6e30172bfe752ef0587 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808172b5f6e30172bfe752ef0587 999999, fine_ff80808172b5f6e30172bfe752ef0587 1000000, fine_ff80808172b5f6e30172bfe752ef0587 5000000, fine_ff80808172b5f6e30172bfe752ef0587 5000001) =
    (false, true, true, false) := by decide

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文
第十六条　省、设区的市人民代表大会有关专门委员会、县（市、区）人民代表大会常务委员会或者省、设区的市人民代表大会常务委员会有关工作机构，应当在收到本级预算草案初步方案之日起十五日内提出初步审查意见或者研究意见，交本级人民政府财政部门研究处理。本级人民政府财政部门应当按照要求反馈研究处理情况。
前款提出的意见及其研究处理情况报告，应当在人民代表大会会议期间印发本级人大代表。
期限余量 · 「十五日内」
-/
def left_ff8081817dc68c03017dc7675f5b04ab := remaining .day 15
theorem rule_ff8081817dc68c03017dc7675f5b04ab (used : Nat) :
    (∃ r : Int, left_ff8081817dc68c03017dc7675f5b04ab .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817dc68c03017dc7675f5b04ab .day 14, left_ff8081817dc68c03017dc7675f5b04ab .day 15, left_ff8081817dc68c03017dc7675f5b04ab .day 16, left_ff8081817dc68c03017dc7675f5b04ab .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文
第二十五条　餐饮服务经营者违反本规定，设置最低消费额或者以包间费等方式变相设置最低消费额的，由县级以上人民政府市场监督管理部门或者商务主管部门责令限期改正，给予警告；逾期拒不改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80808177e75f8801788b3dca033ee1 := inBand 200000 1000000
theorem rule_ff80808177e75f8801788b3dca033ee1 (fen : Nat) :
    fine_ff80808177e75f8801788b3dca033ee1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808177e75f8801788b3dca033ee1 199999, fine_ff80808177e75f8801788b3dca033ee1 200000, fine_ff80808177e75f8801788b3dca033ee1 1000000, fine_ff80808177e75f8801788b3dca033ee1 1000001) =
    (false, true, true, false) := by decide

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文
第二十六条　检察机关、审判机关、监察机关、审计机关在依法行使职权时，发现有关单位制度不健全，管理不规范的，有权提出检察建议、司法建议、监察建议、审计建议，对重大事项应当向被建议单位的主管机关通报。
被建议单位收到检察建议、司法建议、监察建议、审计建议，应当在30日内采用书面形式向提出建议机关报告整改情况。
期限余量 · 「30日内」
-/
def left_4028abcc6127779301612815c4da5688 := remaining .day 30
theorem rule_4028abcc6127779301612815c4da5688 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612815c4da5688 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612815c4da5688 .day 29, left_4028abcc6127779301612815c4da5688 .day 30, left_4028abcc6127779301612815c4da5688 .day 31, left_4028abcc6127779301612815c4da5688 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文
第三十三条　风景名胜区内不得擅自进行临时建设。确需进行临时建设的，应当经风景名胜区管理机构审核，并报省人民政府建设行政主管部门批准。
风景名胜区内的临时性建筑物使用期限届满，该建筑物所有权人应当自届满之日起15日内拆除，但需要继续使用、不影响风景名胜区规划实施并经过原审批机关审核、批准的除外。
任何单位和个人不得在风景名胜区内临时使用的土地上建设永久性建筑物。
期限余量 · 「自届满之日起15日内」
-/
def left_4028abcc61277793016127fa41363b07 := remaining .day 15
theorem rule_4028abcc61277793016127fa41363b07 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fa41363b07 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127fa41363b07 .day 14, left_4028abcc61277793016127fa41363b07 .day 15, left_4028abcc61277793016127fa41363b07 .day 16, left_4028abcc61277793016127fa41363b07 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文
第二十八条　食品小摊点应当自开办之日起十五日内，办理食品小摊点备案卡。
期限余量 · 「自开办之日起十五日内」
-/
def left_ff8081817cea66e8017d029181675468 := remaining .day 15
theorem rule_ff8081817cea66e8017d029181675468 (used : Nat) :
    (∃ r : Int, left_ff8081817cea66e8017d029181675468 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817cea66e8017d029181675468 .day 14, left_ff8081817cea66e8017d029181675468 .day 15, left_ff8081817cea66e8017d029181675468 .day 16, left_ff8081817cea66e8017d029181675468 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文
第五十八条　违反本条例规定，高速公路经营者擅自关闭服务区的，由省人民政府交通运输主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff808181927f127601941a86f66f7311 := inBand 5000000 10000000
theorem rule_ff808181927f127601941a86f66f7311 (fen : Nat) :
    fine_ff808181927f127601941a86f66f7311 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181927f127601941a86f66f7311 4999999, fine_ff808181927f127601941a86f66f7311 5000000, fine_ff808181927f127601941a86f66f7311 10000000, fine_ff808181927f127601941a86f66f7311 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
