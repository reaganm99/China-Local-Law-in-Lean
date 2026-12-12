import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文
第三十二条　违反本条例第十二条、第十六条第（一）、（二）、（三）项规定，情节轻微的，由敦煌莫高窟保护管理机构予以警告、责令改正或者限期恢复原状、赔偿损失，并可处以50元以上500元以下的罚款；情节严重的，可以并处500元以上5000元以下的罚款。
罚款区间 · 「500元以上5000元以下的罚款」
-/
def fine_4028abcc612777930161280cbd2f4d3a := inBand 50000 500000
theorem rule_4028abcc612777930161280cbd2f4d3a (fen : Nat) :
    fine_4028abcc612777930161280cbd2f4d3a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc612777930161280cbd2f4d3a 49999, fine_4028abcc612777930161280cbd2f4d3a 50000, fine_4028abcc612777930161280cbd2f4d3a 500000, fine_4028abcc612777930161280cbd2f4d3a 500001) =
    (false, true, true, false) := by decide

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文
第二十三条　违反本条例第十二条、第十三条第一项、第十四条第一款规定的，由省文物行政部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081817cea66e8017cf94970872ad4 := inBand 5000000 50000000
theorem rule_ff8081817cea66e8017cf94970872ad4 (fen : Nat) :
    fine_ff8081817cea66e8017cf94970872ad4 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817cea66e8017cf94970872ad4 4999999, fine_ff8081817cea66e8017cf94970872ad4 5000000, fine_ff8081817cea66e8017cf94970872ad4 50000000, fine_ff8081817cea66e8017cf94970872ad4 50000001) =
    (false, true, true, false) := by decide

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文
第二十三条　专业技术人员接受继续教育的权利受到侵害时，有权向本单位上级主管部门或者县级以上人民政府人力资源和社会保障部门提出申诉，接受申诉的部门应当在接到申诉书之日起三十日内作出处理决定，并答复申诉人。
期限余量 · 「三十日内」
-/
def left_ff80818182d3e4cf0182d40f2e12017c := remaining .day 30
theorem rule_ff80818182d3e4cf0182d40f2e12017c (used : Nat) :
    (∃ r : Int, left_ff80818182d3e4cf0182d40f2e12017c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818182d3e4cf0182d40f2e12017c .day 29, left_ff80818182d3e4cf0182d40f2e12017c .day 30, left_ff80818182d3e4cf0182d40f2e12017c .day 31, left_ff80818182d3e4cf0182d40f2e12017c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文
第二十五条　当事人请求处理专利侵权纠纷的，应当提交请求书和相关证据，并按照被请求人的数量提供请求书副本。
管理专利工作的部门应当自收到请求书之日起五个工作日内决定是否受理，并书面通知请求人。决定受理的，应当自受理之日起五个工作日内将请求书副本送达被请求人。
被请求人应当自收到请求书副本之日起十五日内提交答辩书和相关证据。被请求人不提交或者未按时提交答辩书的，不影响管理专利工作的部门对专利纠纷的处理。被请求人提交答辩书的，管理专利工作的部门应当在收到之日起五个工作日内将答辩书副本送达请求人。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_ff808181842c261c01853c9c18d045d8 := remaining .workday 5
theorem rule_ff808181842c261c01853c9c18d045d8 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01853c9c18d045d8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181842c261c01853c9c18d045d8 .workday 4, left_ff808181842c261c01853c9c18d045d8 .workday 5, left_ff808181842c261c01853c9c18d045d8 .workday 6, left_ff808181842c261c01853c9c18d045d8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文
第三十六条　乡镇人民代表大会进行选举和作出决议、决定，以全体代表的过半数通过。
乡镇人民代表大会通过决议、决定，可以采取投票、电子表决系统或者举手等方式进行表决。
乡镇人民代表大会作出的决议、决定应当自公布之日起三十日内报县级人民代表大会常务委员会备案。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff8081819e48b3aa019f021828916f4e := remaining .day 30
theorem rule_ff8081819e48b3aa019f021828916f4e (used : Nat) :
    (∃ r : Int, left_ff8081819e48b3aa019f021828916f4e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819e48b3aa019f021828916f4e .day 29, left_ff8081819e48b3aa019f021828916f4e .day 30, left_ff8081819e48b3aa019f021828916f4e .day 31, left_ff8081819e48b3aa019f021828916f4e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文
第二十二条　被抽样生产者、销售者有异议的，应当自收到检验结论书面告知之日起十五日内向组织监督抽查的市场监督管理部门提出书面异议处理申请，并提交相关材料。
收到异议处理申请的市场监督管理部门应当依法组织异议处理，并将处理结论书面告知申请人。
期限余量 · 「自收到检验结论书面告知之日起十五日内」
-/
def left_ff8081818a1cb546018a2bed0d363e6c := remaining .day 15
theorem rule_ff8081818a1cb546018a2bed0d363e6c (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a2bed0d363e6c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818a1cb546018a2bed0d363e6c .day 14, left_ff8081818a1cb546018a2bed0d363e6c .day 15, left_ff8081818a1cb546018a2bed0d363e6c .day 16, left_ff8081818a1cb546018a2bed0d363e6c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文
第十三条　省人大常委会通过人事任免案之日起十日内，以正式文件通知提请任免的机关，并在省人大常委会公报中登载，同时向社会公布。
期限余量 · 「十日内」
-/
def left_ff80818188c8adb80188dd22beec5934 := remaining .day 10
theorem rule_ff80818188c8adb80188dd22beec5934 (used : Nat) :
    (∃ r : Int, left_ff80818188c8adb80188dd22beec5934 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818188c8adb80188dd22beec5934 .day 9, left_ff80818188c8adb80188dd22beec5934 .day 10, left_ff80818188c8adb80188dd22beec5934 .day 11, left_ff80818188c8adb80188dd22beec5934 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文
第三十六条　经营者不执行政府指导价、政府定价的，责令限期改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处五万元以上五十万元以下的罚款；情节较重的处五十万元以上二百万元以下的罚款；情节严重的，责令停业整顿。
经营者不执行法定的价格干预措施、紧急措施的，责令限期改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处十万元以上一百万元以下的罚款，情节较重的处一百万元以上五百万元以下的罚款；情节严重的，责令停业整顿。
经营者违反明码标价规定的，责令限期改正，没收违法所得，可并处五千元以下的罚款。
经营者拒绝按照规定提供监督检查所需资料或者提供虚假资料的，责令限期改正，给予警告；逾期不改正的，可以处十万元以下的罚款，对直接负责的主管人员和其他直接责任人员依法给予处分。
本条第一款、第二款规定中经营者为个人的，其价格违法行为的罚款处罚，依照国务院《价格违法行为行政处罚规定》第十一条的规定执行。
罚款区间 · 「一百万元以上五百万元以下的罚款」
-/
def fine_ff80808172b5f24f017345c3a02f470a := inBand 100000000 500000000
theorem rule_ff80808172b5f24f017345c3a02f470a (fen : Nat) :
    fine_ff80808172b5f24f017345c3a02f470a fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 400000000 :=
  offset_iff 100000000 500000000 fen (by decide)
example : (fine_ff80808172b5f24f017345c3a02f470a 99999999, fine_ff80808172b5f24f017345c3a02f470a 100000000, fine_ff80808172b5f24f017345c3a02f470a 500000000, fine_ff80808172b5f24f017345c3a02f470a 500000001) =
    (false, true, true, false) := by decide

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文
第四十二条　电力用户因破产、注销等终止经营的，应当自终止经营之日起七日内向供电企业申请办理拆表销户和电费结算手续；逾期未办理的，供电企业可以依法终止供电用电关系。涉及生活用电的，应当重新办理用电手续。
参加电力市场交易的电力用户，因破产、注销等终止经营的，还应当同步向电力交易机构申请办理退出电力市场交易手续。
期限余量 · 「自终止经营之日起七日内」
-/
def left_ff8081818793d50d0187a1ac5fad73c3 := remaining .day 7
theorem rule_ff8081818793d50d0187a1ac5fad73c3 (used : Nat) :
    (∃ r : Int, left_ff8081818793d50d0187a1ac5fad73c3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818793d50d0187a1ac5fad73c3 .day 6, left_ff8081818793d50d0187a1ac5fad73c3 .day 7, left_ff8081818793d50d0187a1ac5fad73c3 .day 8, left_ff8081818793d50d0187a1ac5fad73c3 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文
第十七条　经营高危险性体育项目，应当依照法律、法规的规定办理行政许可，所使用的场所和设施器材应当符合国家相关标准。县级以上人民政府体育行政部门应当会同有关部门，加强对高危险性体育项目经营活动、场地条件和设施器材等的监督检查。
举办高危险性体育赛事活动，应当符合下列条件，并向县级以上人民政府体育行政部门提出申请：
（一）配备具有相应资格或者资质的专业技术人员；
（二）配置符合相关标准和要求的场地、器材和设施；
（三）制定通信、安全、交通、卫生健康、食品、应急救援等相关保障措施。
县级以上人民政府体育行政部门应当自收到申请之日起三十日内进行实地核查，并依法作出批准或者不予批准的决定。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff8081818c24e05b018ca0117af65f0e := remaining .day 30
theorem rule_ff8081818c24e05b018ca0117af65f0e (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018ca0117af65f0e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24e05b018ca0117af65f0e .day 29, left_ff8081818c24e05b018ca0117af65f0e .day 30, left_ff8081818c24e05b018ca0117af65f0e .day 31, left_ff8081818c24e05b018ca0117af65f0e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文
第七十七条　违反本条例第五十二条的规定，货运源头单位放行违法超限超载货运车辆驶出其经营场所的，由交通运输主管部门责令改正，处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def fine_ff8081818c24da9e018ca8c8da027ec2 := inBand 300000 3000000
theorem rule_ff8081818c24da9e018ca8c8da027ec2 (fen : Nat) :
    fine_ff8081818c24da9e018ca8c8da027ec2 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081818c24da9e018ca8c8da027ec2 299999, fine_ff8081818c24da9e018ca8c8da027ec2 300000, fine_ff8081818c24da9e018ca8c8da027ec2 3000000, fine_ff8081818c24da9e018ca8c8da027ec2 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文
第六十五条　违反本条例规定养老机构有下列行为之一的，由县级以上人民政府民政部门责令限期改正;情节严重的，处一万元以上三万元以下罚款;构成犯罪的，依法追究刑事责任：
（一）未与收住的老年人或者其代理人订立养老服务协议的;
（二）未按照有关标准和规定提供服务的;
（三）配备人员的资格不符合规定的；
（四）歧视、侮辱、虐待、遗弃老年人或者实施其他侵犯老年人合法权益行为的;
(五)利用养老机构的场地、建筑物、设施开展与养老服务宗旨无关的活动的;
(六)暂停、终止养老服务前未按照规定提交安置方案，或者暂停、终止养老服务后未妥善安置收住老年人的；
(七)法律、行政法规规定的其他违法行为。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80808171e9e1810171f205e06a0e2e := inBand 1000000 3000000
theorem rule_ff80808171e9e1810171f205e06a0e2e (fen : Nat) :
    fine_ff80808171e9e1810171f205e06a0e2e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808171e9e1810171f205e06a0e2e 999999, fine_ff80808171e9e1810171f205e06a0e2e 1000000, fine_ff80808171e9e1810171f205e06a0e2e 3000000, fine_ff80808171e9e1810171f205e06a0e2e 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文
第五十条　违反本条例规定，拒绝农产品质量安全监督管理机构现场检查或者在被检查时弄虚作假的，由县级以上人民政府农业农村行政主管部门处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_2c90e5bb6a291f86016a520257d103d7 := inBand 100000 300000
theorem rule_2c90e5bb6a291f86016a520257d103d7 (fen : Nat) :
    fine_2c90e5bb6a291f86016a520257d103d7 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_2c90e5bb6a291f86016a520257d103d7 99999, fine_2c90e5bb6a291f86016a520257d103d7 100000, fine_2c90e5bb6a291f86016a520257d103d7 300000, fine_2c90e5bb6a291f86016a520257d103d7 300001) =
    (false, true, true, false) := by decide

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文
第三十三条　违反本条例规定，在生态保护红线区域、永久基本农田集中区域和其他需要特别保护的区域内建设农村生活垃圾填埋场的，由生态环境主管部门责令改正，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0650014690ad1 := inBand 10000000 100000000
theorem rule_ff8081819ff54ab801a0650014690ad1 (fen : Nat) :
    fine_ff8081819ff54ab801a0650014690ad1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0650014690ad1 9999999, fine_ff8081819ff54ab801a0650014690ad1 10000000, fine_ff8081819ff54ab801a0650014690ad1 100000000, fine_ff8081819ff54ab801a0650014690ad1 100000001) =
    (false, true, true, false) := by decide

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文
第二十五条　农村集体经济组织依法依规对外投资或者进行集体资产资源的承包、出租、入股、出让等，应当签订书面合同，合理确定合同期限、标的，明确双方的权利义务。
农村集体经济组织应当建立健全合同台账登记制度，在合同签订、变更和解除后五个工作日内，在全省农村集体财产监督管理信息化平台登记，同时建立纸质台账。乡镇人民政府、街道办事处每年应当对合同档案资料至少检查一次。
农村集体经济组织可以依托村（居）法律顾问等开展合同审查，降低投资经营风险。
期限余量 · 「五个工作日内」
-/
def left_ff8081819aedd759019b50309fbf550b := remaining .workday 5
theorem rule_ff8081819aedd759019b50309fbf550b (used : Nat) :
    (∃ r : Int, left_ff8081819aedd759019b50309fbf550b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819aedd759019b50309fbf550b .workday 4, left_ff8081819aedd759019b50309fbf550b .workday 5, left_ff8081819aedd759019b50309fbf550b .workday 6, left_ff8081819aedd759019b50309fbf550b .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文
第三十九条　供水单位违反本条例规定，有下列情形之一的，由供水主管部门责令改正，可以处五万元以下的罚款；拒不改正或者造成严重后果的，处五万元以上五十万元以下的罚款：
（一）供水水压不符合国家规定标准的；
（二）擅自停止供水或者未履行停水通知义务的；
（三）未按照规定检修供水设施或者在供水设施发生故障后未及时组织抢修的。
供水单位供水水质不符合国家规定标准的，由供水主管部门责令改正，处二万元以上二十万元以下罚款；情节严重的，报经县级以上人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081819ff54a6401a0420775d909d8 := inBand 2000000 20000000
theorem rule_ff8081819ff54a6401a0420775d909d8 (fen : Nat) :
    fine_ff8081819ff54a6401a0420775d909d8 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0420775d909d8 1999999, fine_ff8081819ff54a6401a0420775d909d8 2000000, fine_ff8081819ff54a6401a0420775d909d8 20000000, fine_ff8081819ff54a6401a0420775d909d8 20000001) =
    (false, true, true, false) := by decide

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文
第二十三条　消费者自购买单用途预付消费卡之日起七日内未兑付商品或者服务的，除双方另有约定外，有权要求经营者退卡，经营者应当自消费者要求退卡之日起七日内一次性全额退回预收款；消费者因此获得的赠品或者赠送的服务，应当退回或者支付合理的价款。
期限余量 · 「自消费者要求退卡之日起七日内」
-/
def left_ff80818181a938250181b250c5ee56b2 := remaining .day 7
theorem rule_ff80818181a938250181b250c5ee56b2 (used : Nat) :
    (∃ r : Int, left_ff80818181a938250181b250c5ee56b2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818181a938250181b250c5ee56b2 .day 6, left_ff80818181a938250181b250c5ee56b2 .day 7, left_ff80818181a938250181b250c5ee56b2 .day 8, left_ff80818181a938250181b250c5ee56b2 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文
第二十八条　违反本条例规定，餐饮服务经营者诱导、误导消费者超量点餐造成明显浪费的，由县级以上人民政府市场监督管理部门责令改正，给予警告；拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081817cea645d017cf933d0b22bbf := inBand 100000 1000000
theorem rule_ff8081817cea645d017cf933d0b22bbf (fen : Nat) :
    fine_ff8081817cea645d017cf933d0b22bbf fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081817cea645d017cf933d0b22bbf 99999, fine_ff8081817cea645d017cf933d0b22bbf 100000, fine_ff8081817cea645d017cf933d0b22bbf 1000000, fine_ff8081817cea645d017cf933d0b22bbf 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文
第十条　县级以上各级人民政府及审计查出问题比较多的部门、单位应当在本级人大常委会举行会议听取和审议审计查出问题整改情况报告的二十日前，将报告送本级人大财政经济委员会、常委会财经预算工作机构征求意见。人大财政经济委员会、常委会财经预算工作机构应当在五个工作日内对报告提出意见。
期限余量 · 「五个工作日内」
-/
def left_4028abcc612777930161282f837d72fb := remaining .workday 5
theorem rule_4028abcc612777930161282f837d72fb (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282f837d72fb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161282f837d72fb .workday 4, left_4028abcc612777930161282f837d72fb .workday 5, left_4028abcc612777930161282f837d72fb .workday 6, left_4028abcc612777930161282f837d72fb .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文
第十一条　有关国家机关和组织依照地方性法规、自治条例、单行条例（以下统称法规）的明确要求对专门事项作出的配套规范性文件，应当自公布之日起三十日内报送法规制定机关备案；符合本条例第九条或者第十条规定的，应当同时报送本级或者上一级人民代表大会常务委员会备案。
期限余量 · 「自公布之日起三十日内」
-/
def left_ff808181927f09310193fb90a58a62d1 := remaining .day 30
theorem rule_ff808181927f09310193fb90a58a62d1 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193fb90a58a62d1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f09310193fb90a58a62d1 .day 29, left_ff808181927f09310193fb90a58a62d1 .day 30, left_ff808181927f09310193fb90a58a62d1 .day 31, left_ff808181927f09310193fb90a58a62d1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文
第七十七条　经省人民代表大会常务委员会批准的地方性法规、自治条例和单行条例，由设区的市、嘉峪关市或者自治州、自治县的人民代表大会常务委员会发布公告予以公布，并在公布之日起十五日内，将公告、法规文本、法规说明等有关备案材料送省人民代表大会常务委员会，由省人民代表大会常务委员会于该法规公布之日起三十日内报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「三十日内」
-/
def left_ff8081818a1cb546018a2c008772415d := remaining .day 30
theorem rule_ff8081818a1cb546018a2c008772415d (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a2c008772415d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a1cb546018a2c008772415d .day 29, left_ff8081818a1cb546018a2c008772415d .day 30, left_ff8081818a1cb546018a2c008772415d .day 31, left_ff8081818a1cb546018a2c008772415d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文
第二十一条　省人民政府地震工作主管部门应当自收到地震安全性评价报告之日起十五日内进行审定，确定建设工程的抗震设防要求。
在确定建设工程抗震设防要求后，应当以书面形式通知建设单位，并告知建设工程所在地的市（州）、县（市、区）人民政府地震工作主管部门或者机构。
期限余量 · 「自收到地震安全性评价报告之日起十五日内」
-/
def left_ff80818182cee7da0182d3d5848a0bdd := remaining .day 15
theorem rule_ff80818182cee7da0182d3d5848a0bdd (used : Nat) :
    (∃ r : Int, left_ff80818182cee7da0182d3d5848a0bdd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818182cee7da0182d3d5848a0bdd .day 14, left_ff80818182cee7da0182d3d5848a0bdd .day 15, left_ff80818182cee7da0182d3d5848a0bdd .day 16, left_ff80818182cee7da0182d3d5848a0bdd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文
第二十八条　违反本条例规定，房地产开发企业未取得资质证书从事房地产开发经营的，由县级以上人民政府房地产主管部门责令限期改正，处五万元以上十万元以下罚款；逾期不改正，依法应当吊销营业执照的，由房地产主管部门提请市场监督管理部门吊销营业执照。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff80818182cee92a0182d3c9a7800eb0 := inBand 5000000 10000000
theorem rule_ff80818182cee92a0182d3c9a7800eb0 (fen : Nat) :
    fine_ff80818182cee92a0182d3c9a7800eb0 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80818182cee92a0182d3c9a7800eb0 4999999, fine_ff80818182cee92a0182d3c9a7800eb0 5000000, fine_ff80818182cee92a0182d3c9a7800eb0 10000000, fine_ff80818182cee92a0182d3c9a7800eb0 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文
第十五条　县（市、区）见义勇为工作机构对不予认定的申报、推荐，应当书面告知申报人、推荐人，并说明理由。
申报人、推荐人对认定结果有异议的，可以在收到书面告知之日起十个工作日内向市（州）见义勇为工作机构提出复核申请。
市（州）见义勇为工作机构应当在收到复核申请之日起十五个工作日内作出复核决定，并书面告知申报人、推荐人和原认定机构。复核决定为最终结果。
期限余量 · 「十个工作日内」
-/
def left_ff808181844230ec01846462ec5e7b6e := remaining .workday 10
theorem rule_ff808181844230ec01846462ec5e7b6e (used : Nat) :
    (∃ r : Int, left_ff808181844230ec01846462ec5e7b6e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181844230ec01846462ec5e7b6e .workday 9, left_ff808181844230ec01846462ec5e7b6e .workday 10, left_ff808181844230ec01846462ec5e7b6e .workday 11, left_ff808181844230ec01846462ec5e7b6e .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文
第三十六条　妇女的合法权益受到侵害的，有权要求有关部门依法处理，或者依法申请调解、仲裁，或者向人民法院起诉。对符合条件的妇女，当地法律援助机构或者司法机关应当给予帮助，依法为其提供法律援助或者司法救助。
妇女联合会等妇女组织应当维护被侵害妇女的合法权益，有权要求并协助有关部门或者单位及时查处。有关部门或者单位应当依法查处，并于三十日内予以答复；不予处理或者处理不当的，县级以上人民政府负责妇女儿童工作的机构、妇女联合会可以向其提出督促处理意见，必要时可以提请同级人民政府开展督查。受害妇女进行诉讼需要帮助的，妇女联合会应当给予支持和帮助。
期限余量 · 「三十日内」
-/
def left_ff808181971b89730197a0e571457f2f := remaining .day 30
theorem rule_ff808181971b89730197a0e571457f2f (used : Nat) :
    (∃ r : Int, left_ff808181971b89730197a0e571457f2f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b89730197a0e571457f2f .day 29, left_ff808181971b89730197a0e571457f2f .day 30, left_ff808181971b89730197a0e571457f2f .day 31, left_ff808181971b89730197a0e571457f2f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文
第十四条　本省宗教院校由省宗教团体设立，其他任何组织或者个人不得设立宗教院校。
设立宗教院校，应当由省宗教团体向省宗教事务部门提出申请。省宗教事务部门应当按照法定程序，自收到申请之日起三十日内提出意见，报国家宗教事务部门审批。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_2c90e5ba6a291d8f016a521d10b3044c := remaining .day 30
theorem rule_2c90e5ba6a291d8f016a521d10b3044c (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016a521d10b3044c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba6a291d8f016a521d10b3044c .day 29, left_2c90e5ba6a291d8f016a521d10b3044c .day 30, left_2c90e5ba6a291d8f016a521d10b3044c .day 31, left_2c90e5ba6a291d8f016a521d10b3044c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文
第三十七条　违反本办法规定，阻挠安装人民防空通信、警报设施拒不改正的，由县级以上人民政府人民防空主管部门依法给予警告，责令限期改正，对个人处以一百元以上五百元以下的罚款，对单位处以二千元以上一万元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_4028abcc612777930161285d106b1c4a := inBand 10000 50000
theorem rule_4028abcc612777930161285d106b1c4a (fen : Nat) :
    fine_4028abcc612777930161285d106b1c4a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc612777930161285d106b1c4a 9999, fine_4028abcc612777930161285d106b1c4a 10000, fine_4028abcc612777930161285d106b1c4a 50000, fine_4028abcc612777930161285d106b1c4a 50001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文
第十六条　全省各级人民代表大会的代表名额，依照选举法的规定确定。代表总名额确定后，不再变动。如果由于行政区划变动或者由于重大工程建设等原因造成人口较大变动的，该级人民代表大会的代表总名额依照选举法的规定重新确定。
依照前款规定重新确定代表名额的，省人民代表大会常务委员会应当在三十日内将重新确定代表名额的情况报全国人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff808181799df6140179a28460520912 := remaining .day 30
theorem rule_ff808181799df6140179a28460520912 (used : Nat) :
    (∃ r : Int, left_ff808181799df6140179a28460520912 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181799df6140179a28460520912 .day 29, left_ff808181799df6140179a28460520912 .day 30, left_ff808181799df6140179a28460520912 .day 31, left_ff808181799df6140179a28460520912 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文
第十八条　常务委员会组成人员对专项工作报告的审议意见，经常务委员会有关工作机构整理，由常务委员会办公厅（室）在常务委员会会议结束后十日内，交由本级人民政府、监察委员会、人民法院或者人民检察院研究处理。
人民政府、监察委员会、人民法院或者人民检察院应当自收到审议意见之日起三个月内，将研究处理情况送交本级人民代表大会有关专门委员会或者常务委员会工作机构征求意见后，向常务委员会提出书面报告。
期限余量 · 「十日内」
-/
def left_ff8081819aedd759019b503e576e5583 := remaining .day 10
theorem rule_ff8081819aedd759019b503e576e5583 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd759019b503e576e5583 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819aedd759019b503e576e5583 .day 9, left_ff8081819aedd759019b503e576e5583 .day 10, left_ff8081819aedd759019b503e576e5583 .day 11, left_ff8081819aedd759019b503e576e5583 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文
第六条　居民代表由居民小组一般按每二十户至五十户推选一人产生，也可以根据实际需要在适当范围内推选产生。
居民代表严重违反居民自治章程、居民公约，或者连续三次无正当理由不参加居民代表会议的，居民小组可以终止其资格。
居民小组撤销的，由其推选的居民代表资格自行终止。
居民代表书面向居民委员会提出不再担任居民代表要求的，经居民小组同意后不再担任。
居民代表出缺的，居民小组应当及时补选。居民代表的变动情况由居民委员会自居民代表变动之日起五日内向居民公告。
期限余量 · 「自居民代表变动之日起五日内」
-/
def left_ff8081819dba0be4019dcca64a153a10 := remaining .day 5
theorem rule_ff8081819dba0be4019dcca64a153a10 (used : Nat) :
    (∃ r : Int, left_ff8081819dba0be4019dcca64a153a10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819dba0be4019dcca64a153a10 .day 4, left_ff8081819dba0be4019dcca64a153a10 .day 5, left_ff8081819dba0be4019dcca64a153a10 .day 6, left_ff8081819dba0be4019dcca64a153a10 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文
第七条　村民代表的推选应当由新一届村民委员会组织，由村民按每五户至十五户推选一人，或者由各村民小组推选若干人。村民代表应当向其推选户或者村民小组负责，接受村民监督。
村民代表严重违反村民自治章程、村规民约，或者连续三次无正当理由不参加村民代表会议的，其推选户或者村民小组可以终止其资格。
村民小组撤销的，由其推选的村民代表资格自行终止。
村民代表书面向村民委员会提出不再担任村民代表要求的，经其推选户或者村民小组同意后不再担任。
村民代表出缺的，村民小组应当及时补选。村民代表的变动情况由村民委员会自村民代表变动之日起五日内向村民公告。
期限余量 · 「自村民代表变动之日起五日内」
-/
def left_ff8081819dba1254019dccb8f6b0396c := remaining .day 5
theorem rule_ff8081819dba1254019dccb8f6b0396c (used : Nat) :
    (∃ r : Int, left_ff8081819dba1254019dccb8f6b0396c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819dba1254019dccb8f6b0396c .day 4, left_ff8081819dba1254019dccb8f6b0396c .day 5, left_ff8081819dba1254019dccb8f6b0396c .day 6, left_ff8081819dba1254019dccb8f6b0396c .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文
第五十七条　申请设立省级森林公园的，由所在地林业主管部门自收到申请材料之日起十五日内提出审核意见，报省林业主管部门。省林业主管部门应当自收到审核意见之日起二十日内作出书面决定。符合条件的，予以批准；不符合条件的，不予批准并书面说明理由。
森林公园的撤销、分立、合并或者调整区界范围、变更名称等，应当报经原批准机关批准。
期限余量 · 「自收到审核意见之日起二十日内」
-/
def left_ff80818179b8ad410179c00f74c70152 := remaining .day 20
theorem rule_ff80818179b8ad410179c00f74c70152 (used : Nat) :
    (∃ r : Int, left_ff80818179b8ad410179c00f74c70152 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818179b8ad410179c00f74c70152 .day 19, left_ff80818179b8ad410179c00f74c70152 .day 20, left_ff80818179b8ad410179c00f74c70152 .day 21, left_ff80818179b8ad410179c00f74c70152 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文
第三十一条　未取得有关合格证书，擅自从事婚前医学检查、遗传病诊断、产前诊断、医学技术鉴定、施行终止妊娠手术和助产接生或出具婚前医学证明、新生儿出生医学证明、医学技术鉴定证明的，由县级以上卫生行政部门予以制止或者责令停业，并根据情节给予警告或处以1000元以上10000元以下的罚款。
未取得有关合格证书，擅自施行终止妊娠手术或采取其他方法终止妊娠造成严重后果构成犯罪的，依法追究刑事责任。
罚款区间 · 「1000元以上10000元以下的罚款」
-/
def fine_4028abcc612777930161280580f74723 := inBand 100000 1000000
theorem rule_4028abcc612777930161280580f74723 (fen : Nat) :
    fine_4028abcc612777930161280580f74723 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161280580f74723 99999, fine_4028abcc612777930161280580f74723 100000, fine_4028abcc612777930161280580f74723 1000000, fine_4028abcc612777930161280580f74723 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文
第五十九条　违反本办法规定，建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由县级以上人民政府有关部门依据职权，责令停止使用，限期改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a04203142c4f41 := inBand 5000000 10000000
theorem rule_ff8081819ff54ab801a04203142c4f41 (fen : Nat) :
    fine_ff8081819ff54ab801a04203142c4f41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a04203142c4f41 4999999, fine_ff8081819ff54ab801a04203142c4f41 5000000, fine_ff8081819ff54ab801a04203142c4f41 10000000, fine_ff8081819ff54ab801a04203142c4f41 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文
第三十一条　违反本办法规定，建设项目擅自占用省级重要湿地的，由县级以上人民政府林业草原等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米五百元以上五千元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081819ff54a6401a0420bb5810a1f := inBand 50000 500000
theorem rule_ff8081819ff54a6401a0420bb5810a1f (fen : Nat) :
    fine_ff8081819ff54a6401a0420bb5810a1f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a0420bb5810a1f 49999, fine_ff8081819ff54a6401a0420bb5810a1f 50000, fine_ff8081819ff54a6401a0420bb5810a1f 500000, fine_ff8081819ff54a6401a0420bb5810a1f 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文
第二十六条　凡需由劳动行政主管部门与矿山企业的主管部门会同执行的事项，会同部门在接到主办部门的通知后，应在10日内作出答复，逾期不答复的，主办部门可单独执行。
期限余量 · 「10日内」
-/
def left_4028abcc61277793016127ff786940b1 := remaining .day 10
theorem rule_4028abcc61277793016127ff786940b1 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ff786940b1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127ff786940b1 .day 9, left_4028abcc61277793016127ff786940b1 .day 10, left_4028abcc61277793016127ff786940b1 .day 11, left_4028abcc61277793016127ff786940b1 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文
第二十三条　违反本办法第十六条第二款规定，人工繁育省重点保护野生动物未备案的，由县级人民政府野生动物保护主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181a1440bbc01a1667bc82f228b := inBand 50000 200000
theorem rule_ff808181a1440bbc01a1667bc82f228b (fen : Nat) :
    fine_ff808181a1440bbc01a1667bc82f228b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181a1440bbc01a1667bc82f228b 49999, fine_ff808181a1440bbc01a1667bc82f228b 50000, fine_ff808181a1440bbc01a1667bc82f228b 200000, fine_ff808181a1440bbc01a1667bc82f228b 200001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文
第四十三条　违反本办法第十二条第二款规定的，由水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817cea66e8017cf94f5d542b05 := inBand 1000000 5000000
theorem rule_ff8081817cea66e8017cf94f5d542b05 (fen : Nat) :
    fine_ff8081817cea66e8017cf94f5d542b05 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817cea66e8017cf94f5d542b05 999999, fine_ff8081817cea66e8017cf94f5d542b05 1000000, fine_ff8081817cea66e8017cf94f5d542b05 5000000, fine_ff8081817cea66e8017cf94f5d542b05 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文
第十一条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知书之日起三日内向同级人民政府申请复议。人民政府应当自接到申请复议书之日起三日内作出决定，并将复议决定书送达负责人和主管机关。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_4028abcc61277793016127f99c143a58 := remaining .day 3
theorem rule_4028abcc61277793016127f99c143a58 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f99c143a58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127f99c143a58 .day 2, left_4028abcc61277793016127f99c143a58 .day 3, left_4028abcc61277793016127f99c143a58 .day 4, left_4028abcc61277793016127f99c143a58 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文
第五十四条　违反本条例规定，未经许可和登记，擅自从事职业中介活动的，由人力资源和社会保障部门或者其他主管部门依法予以关闭；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817c92ddac017c96209d290419 := inBand 1000000 5000000
theorem rule_ff8081817c92ddac017c96209d290419 (fen : Nat) :
    fine_ff8081817c92ddac017c96209d290419 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817c92ddac017c96209d290419 999999, fine_ff8081817c92ddac017c96209d290419 1000000, fine_ff8081817c92ddac017c96209d290419 5000000, fine_ff8081817c92ddac017c96209d290419 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文
第四十一条　居民委员会成员辞职，应当书面向居民委员会提出，居民委员会应当自收到辞职申请之日起三十日内召开居民会议或者居民代表会议进行审议，决定是否接受其辞职。
期限余量 · 「自收到辞职申请之日起三十日内」
-/
def left_ff8081819aedd494019b506db251505e := remaining .day 30
theorem rule_ff8081819aedd494019b506db251505e (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b506db251505e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd494019b506db251505e .day 29, left_ff8081819aedd494019b506db251505e .day 30, left_ff8081819aedd494019b506db251505e .day 31, left_ff8081819aedd494019b506db251505e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文
第二十九条　发布医疗、药品、医疗器械、农药、兽药和保健食品广告，以及法律、行政法规规定应当进行审查的其他广告，应当在发布前由有关部门（以下称广告审查机关）对广告内容依法进行审查；未经审查，不得发布。
广告审查机关应当自作出审查决定之日起 7 日内向社会公布批准的广告批文。
期限余量 · 「自作出审查决定之日起7日内」
-/
def left_2c90e5ba65c68cf70167edb805ee4a49 := remaining .day 7
theorem rule_2c90e5ba65c68cf70167edb805ee4a49 (used : Nat) :
    (∃ r : Int, left_2c90e5ba65c68cf70167edb805ee4a49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_2c90e5ba65c68cf70167edb805ee4a49 .day 6, left_2c90e5ba65c68cf70167edb805ee4a49 .day 7, left_2c90e5ba65c68cf70167edb805ee4a49 .day 8, left_2c90e5ba65c68cf70167edb805ee4a49 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文
第三十五条　危害广播电台、电视台安全播出，破坏广播电视设施的，由县级以上广播电视行政部门责令停止违法活动；情节严重的，处2万元以上5万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「2万元以上5万元以下罚款」
-/
def fine_4028abcc61277793016127fb983b3c86 := inBand 2000000 5000000
theorem rule_4028abcc61277793016127fb983b3c86 (fen : Nat) :
    fine_4028abcc61277793016127fb983b3c86 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127fb983b3c86 1999999, fine_4028abcc61277793016127fb983b3c86 2000000, fine_4028abcc61277793016127fb983b3c86 5000000, fine_4028abcc61277793016127fb983b3c86 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文
第十九条　违反本条例规定，农膜生产者、销售者、使用者未及时回收废旧农膜的，由县级以上人民政府农业农村主管部门责令改正，处一万元以上十万元以下的罚款；农膜使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a0420ab3d05bf9 := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a0420ab3d05bf9 (fen : Nat) :
    fine_ff8081819ff541ea01a0420ab3d05bf9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0420ab3d05bf9 999999, fine_ff8081819ff541ea01a0420ab3d05bf9 1000000, fine_ff8081819ff541ea01a0420ab3d05bf9 10000000, fine_ff8081819ff541ea01a0420ab3d05bf9 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文
第十一条　建筑工程申请领取施工许可证，应当具备下列条件：
（一）已经办理该建筑工程用地批准手续；
（二）依法应当办理建设工程规划许可证的，已经取得建设工程规划许可证；
（三）需要拆迁的，其拆迁进度符合施工要求；
（四）已经确定建筑施工企业；
（五）有满足施工需要的资金安排、施工图纸及技术资料；
（六）有保证工程质量和安全的具体措施。
建设行政主管部门应当自收到申请之日起七日内，对符合条件的申请颁发施工许可证。
期限余量 · 「自收到申请之日起七日内」
-/
def left_ff808081736ba74201737fa3e84f0eeb := remaining .day 7
theorem rule_ff808081736ba74201737fa3e84f0eeb (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201737fa3e84f0eeb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808081736ba74201737fa3e84f0eeb .day 6, left_ff808081736ba74201737fa3e84f0eeb .day 7, left_ff808081736ba74201737fa3e84f0eeb .day 8, left_ff808081736ba74201737fa3e84f0eeb .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文
第三十条　违反本条例规定，建设工程施工图设计文件未经审查或者审查不合格，建设单位擅自施工的，责令改正，处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_2c90e5b96c128b4c016c8f1149ba0cd4 := inBand 20000000 50000000
theorem rule_2c90e5b96c128b4c016c8f1149ba0cd4 (fen : Nat) :
    fine_2c90e5b96c128b4c016c8f1149ba0cd4 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016c8f1149ba0cd4 19999999, fine_2c90e5b96c128b4c016c8f1149ba0cd4 20000000, fine_2c90e5b96c128b4c016c8f1149ba0cd4 50000000, fine_2c90e5b96c128b4c016c8f1149ba0cd4 50000001) =
    (false, true, true, false) := by decide

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文
第二十八条　房屋建筑及市政基础设施工程施工现场起重机械的产权单位，首次出租或者安装起重机械前，应当到本单位所在地市（州）住房和城乡建设主管部门或者建设工程质量安全监督机构办理登记。
房屋建筑及市政基础设施工程施工现场起重机械的使用单位应当自起重机械安装验收合格之日起十个工作日内，到负责监督该工程的住房和城乡建设主管部门或者建设工程质量安全监督机构办理使用登记。
不得出租、使用国家禁止出租、使用的建筑起重机械。
期限余量 · 「自起重机械安装验收合格之日起十个工作日内」
-/
def left_ff8081817c26c71c017c3487a7973150 := remaining .workday 10
theorem rule_ff8081817c26c71c017c3487a7973150 (used : Nat) :
    (∃ r : Int, left_ff8081817c26c71c017c3487a7973150 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817c26c71c017c3487a7973150 .workday 9, left_ff8081817c26c71c017c3487a7973150 .workday 10, left_ff8081817c26c71c017c3487a7973150 .workday 11, left_ff8081817c26c71c017c3487a7973150 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文
第二十六条　省外工程造价咨询企业在本省行政区域内从事建设工程造价咨询活动的，应当自承接业务之日起三十日内向省人民政府住房和城乡建设主管部门备案，并接受建设工程所在地住房和城乡建设主管部门的监督检查。
期限余量 · 「自承接业务之日起三十日内」
-/
def left_ff8081818a22132f018a2bf4568a3a52 := remaining .day 30
theorem rule_ff8081818a22132f018a2bf4568a3a52 (used : Nat) :
    (∃ r : Int, left_ff8081818a22132f018a2bf4568a3a52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a22132f018a2bf4568a3a52 .day 29, left_ff8081818a22132f018a2bf4568a3a52 .day 30, left_ff8081818a22132f018a2bf4568a3a52 .day 31, left_ff8081818a22132f018a2bf4568a3a52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文
第十九条　执法机构作出行政处罚决定前，对符合听证条件的，应当告知当事人有要求举行听证的权利；当事人要求听证的，应当自接到听证通知之日起三日内以书面或者口头方式提出，执法机构应当组织听证。
期限余量 · 「自接到听证通知之日起三日内」
-/
def left_ff80808172b5f24f017345b5109046a3 := remaining .day 3
theorem rule_ff80808172b5f24f017345b5109046a3 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f24f017345b5109046a3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff80808172b5f24f017345b5109046a3 .day 2, left_ff80808172b5f24f017345b5109046a3 .day 3, left_ff80808172b5f24f017345b5109046a3 .day 4, left_ff80808172b5f24f017345b5109046a3 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文
第二十五条　有服兵役义务的公民拒绝、逃避兵役登记的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府强制其参加兵役登记，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181a1440bbc01a161f20cda0e3e := inBand 100000 500000
theorem rule_ff808181a1440bbc01a161f20cda0e3e (fen : Nat) :
    fine_ff808181a1440bbc01a161f20cda0e3e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181a1440bbc01a161f20cda0e3e 99999, fine_ff808181a1440bbc01a161f20cda0e3e 100000, fine_ff808181a1440bbc01a161f20cda0e3e 500000, fine_ff808181a1440bbc01a161f20cda0e3e 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文
第三十条　收取投标保证金的，招标人应当自中标通知书发出之日起5日内向除中标人和中标候选人以外的投标人退还投标保证金及同期银行存款利息；自书面合同签订之日起5日内向中标人和中标候选人退还投标保证金及同期银行存款利息。
中标通知书发出后，中标人拒绝签订合同的，投标保证金不予退还。
期限余量 · 「自中标通知书发出之日起5日内」
-/
def left_2c90e5bb65c68cfd01679b0e7b401e54 := remaining .day 5
theorem rule_2c90e5bb65c68cfd01679b0e7b401e54 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd01679b0e7b401e54 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_2c90e5bb65c68cfd01679b0e7b401e54 .day 4, left_2c90e5bb65c68cfd01679b0e7b401e54 .day 5, left_2c90e5bb65c68cfd01679b0e7b401e54 .day 6, left_2c90e5bb65c68cfd01679b0e7b401e54 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文
第四十六条　违反本条例第十条第八项规定，在禁烟场所（区域）吸烟的，由相应行政主管部门责令改正，并处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081819ff54ab801a03c1dbfc333c9 := inBand 5000 20000
theorem rule_ff8081819ff54ab801a03c1dbfc333c9 (fen : Nat) :
    fine_ff8081819ff54ab801a03c1dbfc333c9 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a03c1dbfc333c9 4999, fine_ff8081819ff54ab801a03c1dbfc333c9 5000, fine_ff8081819ff54ab801a03c1dbfc333c9 20000, fine_ff8081819ff54ab801a03c1dbfc333c9 20001) =
    (false, true, true, false) := by decide

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文
第五十九条　县级以上人民政府旅游主管部门应当建立健全旅游投诉制度，公布投诉处理机构和投诉电话，受理旅游者的投诉。
县级以上人民政府旅游主管部门应当在接到旅游者投诉之日起五个工作日内，作出受理、不予受理、移交的处理决定，并告知投诉人。对符合受理条件的投诉，应当自受理旅游投诉之日起三十日内办结，情况复杂的投诉，经旅游主管部门负责人批准，可以延长三十日。
期限余量 · 「自受理旅游投诉之日起三十日内」
-/
def left_ff8081817c26c8b2017c34a05c3d36aa := remaining .day 30
theorem rule_ff8081817c26c8b2017c34a05c3d36aa (used : Nat) :
    (∃ r : Int, left_ff8081817c26c8b2017c34a05c3d36aa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817c26c8b2017c34a05c3d36aa .day 29, left_ff8081817c26c8b2017c34a05c3d36aa .day 30, left_ff8081817c26c8b2017c34a05c3d36aa .day 31, left_ff8081817c26c8b2017c34a05c3d36aa .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文
第四十一条　村民委员会成员辞职，应当书面向村民委员会提出，村民委员会应当自收到辞职申请之日起三十日内召开村民会议或者村民代表会议进行审议，决定是否接受其辞职。
期限余量 · 「自收到辞职申请之日起三十日内」
-/
def left_ff8081819aedd759019b50503d2c55e1 := remaining .day 30
theorem rule_ff8081819aedd759019b50503d2c55e1 (used : Nat) :
    (∃ r : Int, left_ff8081819aedd759019b50503d2c55e1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd759019b50503d2c55e1 .day 29, left_ff8081819aedd759019b50503d2c55e1 .day 30, left_ff8081819aedd759019b50503d2c55e1 .day 31, left_ff8081819aedd759019b50503d2c55e1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文
第二十八条　凡生产、经营森林植物及其产品的企业，应当在取得营业执照后十五日内，向县级以上林业有害生物防治检疫机构备案。
期限余量 · 「十五日内」
-/
def left_2c90e5ba64fa820601657e100c860ccc := remaining .day 15
theorem rule_2c90e5ba64fa820601657e100c860ccc (used : Nat) :
    (∃ r : Int, left_2c90e5ba64fa820601657e100c860ccc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5ba64fa820601657e100c860ccc .day 14, left_2c90e5ba64fa820601657e100c860ccc .day 15, left_2c90e5ba64fa820601657e100c860ccc .day 16, left_2c90e5ba64fa820601657e100c860ccc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文
第十八条　属本条例第九条行为的，按照下列规定处罚；构成犯罪的，依法追究刑事责任：
（一）属第九条（一）（二）项行为的，没收违法所得，没收违法物品，并处二千元以上五万元以下罚款；
（二）属第九条（三）（四）项行为的，没收全部运输、保管、仓储或者提供制假生产技术的收入，并处违法所得百分之五十以上三倍以下的罚款；
（三）属第九条（五）项行为的，依照《中华人民共和国广告法》第五十五条规定予以处罚；
（四）属第九条（六）项行为的，责令停止印制，没收有关物品及直接专门用于印制的模具、印版和其他作案工具，没收违法所得，处违法所得一倍以上三倍以下或者非法经营额百分之二十以下罚款；
（五）属第九条（七）项行为的，处被隐匿、转移、变卖、损毁商品货值金额等值以上三倍以下的罚款；有违法所得的，并处没收违法所得。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def fine_ff808081713927d10171a62cc93e0a12 := inBand 200000 5000000
theorem rule_ff808081713927d10171a62cc93e0a12 (fen : Nat) :
    fine_ff808081713927d10171a62cc93e0a12 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (fine_ff808081713927d10171a62cc93e0a12 199999, fine_ff808081713927d10171a62cc93e0a12 200000, fine_ff808081713927d10171a62cc93e0a12 5000000, fine_ff808081713927d10171a62cc93e0a12 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文
第十八条　省、市（州）人民政府标准化行政主管部门制定的地方标准，由省人民政府标准化行政主管部门自发布之日起六十日内统一报国务院标准化行政主管部门备案；备案材料包括标准发布公告、标准文本及编制说明。
期限余量 · 「自发布之日起六十日内」
-/
def left_ff8081817ddb1774017de0fec2fb09bc := remaining .day 60
theorem rule_ff8081817ddb1774017de0fec2fb09bc (used : Nat) :
    (∃ r : Int, left_ff8081817ddb1774017de0fec2fb09bc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817ddb1774017de0fec2fb09bc .day 59, left_ff8081817ddb1774017de0fec2fb09bc .day 60, left_ff8081817ddb1774017de0fec2fb09bc .day 61, left_ff8081817ddb1774017de0fec2fb09bc .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文
第三十六条　档案馆应当强化服务功能，创新服务形式，多途径、多渠道、全方位推进档案利用服务线上线下融合。
单位和个人持有身份证、护照、介绍信等合法证明，可以利用已经开放的档案。档案馆不按规定开放利用档案的，单位和个人可以向档案主管部门投诉；档案主管部门应当及时调查处理，并在接到投诉之日起六十日内将处理结果告知投诉人。
机关、团体、企业事业单位和其他组织以及公民，可以按照国家有关规定，利用档案馆未开放的档案以及有关机关、团体、企业事业单位和其他组织保管的档案。
期限余量 · 「六十日内」
-/
def left_ff808181844230ec0184643424c279d1 := remaining .day 60
theorem rule_ff808181844230ec0184643424c279d1 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec0184643424c279d1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181844230ec0184643424c279d1 .day 59, left_ff808181844230ec0184643424c279d1 .day 60, left_ff808181844230ec0184643424c279d1 .day 61, left_ff808181844230ec0184643424c279d1 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文
第四十五条　应当服预备役的公民违反本条例规定，有下列行为之一的，由县级以上人民政府责令限期改正；逾期不改的，由县级以上人民政府强制其履行义务，并可处一千元以上五千元以下罚款：
(一)拒绝、逃避预备役登记的；
(二)拒绝、逃避参加民兵组织、预备役部队的；
(三)拒绝、逃避参加军事训练和执行任务的；
(四)拒绝、逃避参战支前的。
战时有前款第(二)、(三)、(四)项行为，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016127fcc5083dbc := inBand 100000 500000
theorem rule_4028abcc61277793016127fcc5083dbc (fen : Nat) :
    fine_4028abcc61277793016127fcc5083dbc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127fcc5083dbc 99999, fine_4028abcc61277793016127fcc5083dbc 100000, fine_4028abcc61277793016127fcc5083dbc 500000, fine_4028abcc61277793016127fcc5083dbc 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文
第三十四条　违反本条例规定，未取得相应资质证书而从事升放气球活动的，由县级以上气象主管机构按照权限责令停止违法行为，处一万元以上三万元以下罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818181951ad50181b24937572ca5 := inBand 1000000 3000000
theorem rule_ff80818181951ad50181b24937572ca5 (fen : Nat) :
    fine_ff80818181951ad50181b24937572ca5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818181951ad50181b24937572ca5 999999, fine_ff80818181951ad50181b24937572ca5 1000000, fine_ff80818181951ad50181b24937572ca5 3000000, fine_ff80818181951ad50181b24937572ca5 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文
第三十七条　无资质证书或者超越其资质证书许可范围进行防雷检测的，由县级以上气象主管机构或者其他有关部门按照权限责令停止违法行为，处五万元以上十万元以下罚款；有违法所得的，没收违法所得；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff80818181a938250181b2330eab5348 := inBand 5000000 10000000
theorem rule_ff80818181a938250181b2330eab5348 (fen : Nat) :
    fine_ff80818181a938250181b2330eab5348 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80818181a938250181b2330eab5348 4999999, fine_ff80818181a938250181b2330eab5348 5000000, fine_ff80818181a938250181b2330eab5348 10000000, fine_ff80818181a938250181b2330eab5348 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文
第十八条　申请经营水路运输业务应当符合《国内水路运输管理条例》规定的条件，并经市（州）以上人民政府交通运输主管部门批准。
负责审批的部门应当自受理申请之日起三十日内审查完毕，依法作出准予许可或者不予许可的决定。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_ff8081817cea682c017cf939b7a62abb := remaining .day 30
theorem rule_ff8081817cea682c017cf939b7a62abb (used : Nat) :
    (∃ r : Int, left_ff8081817cea682c017cf939b7a62abb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817cea682c017cf939b7a62abb .day 29, left_ff8081817cea682c017cf939b7a62abb .day 30, left_ff8081817cea682c017cf939b7a62abb .day 31, left_ff8081817cea682c017cf939b7a62abb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文
第三十五条　违反本条例第二十条规定的，由县级以上人民政府水行政主管部门责令改正，可处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a04204be1009a6 := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a04204be1009a6 (fen : Nat) :
    fine_ff8081819ff54a6401a04204be1009a6 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a04204be1009a6 4999999, fine_ff8081819ff54a6401a04204be1009a6 5000000, fine_ff8081819ff54a6401a04204be1009a6 10000000, fine_ff8081819ff54a6401a04204be1009a6 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文
第十六条　法律援助机构应当自收到法律援助申请之日起七日内进行审查，作出是否提供法律援助的决定。决定给予法律援助的，应当自作出决定之日起三日内指派法律援助人员为受援人提供法律援助；决定不给予法律援助的，应当书面告知申请人，并说明理由。
法律援助机构认为申请材料的真实性需要查证的，应当向有关组织或者个人调查核实，有关组织或者个人应当予以协助。
期限余量 · 「自作出决定之日起三日内」
-/
def left_ff8081818793dad60187a190a2c6140b := remaining .day 3
theorem rule_ff8081818793dad60187a190a2c6140b (used : Nat) :
    (∃ r : Int, left_ff8081818793dad60187a190a2c6140b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081818793dad60187a190a2c6140b .day 2, left_ff8081818793dad60187a190a2c6140b .day 3, left_ff8081818793dad60187a190a2c6140b .day 4, left_ff8081818793dad60187a190a2c6140b .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文
第十一条　设立永久性测量标志，应当依照法律、法规和国家有关规定进行。
永久性测量标志建设完成之日起三十日内，建设单位应当向设置地的县（市、区）人民政府自然资源主管部门移交永久性测量标志的位置等相关资料。
期限余量 · 「三十日内」
-/
def left_ff8081817cea682c017cf94661462b19 := remaining .day 30
theorem rule_ff8081817cea682c017cf94661462b19 (used : Nat) :
    (∃ r : Int, left_ff8081817cea682c017cf94661462b19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817cea682c017cf94661462b19 .day 29, left_ff8081817cea682c017cf94661462b19 .day 30, left_ff8081817cea682c017cf94661462b19 .day 31, left_ff8081817cea682c017cf94661462b19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文
第五十六条　消费者协会就有关消费者合法权益保护问题向有关行政部门、经营者、行业协会、商会反映、查询并提出监督建议。被查询、建议单位应当自接到查询、建议之日起十日内作出答复。逾期不予答复的，消费者协会应当向人民政府和行业监管部门反映，并提出意见和建议。
消费者协会为消费者提供服务不收取费用，其公用经费和业务经费纳入同级政府财政预算。
期限余量 · 「自接到查询、建议之日起十日内」
-/
def left_ff80818181a9352f0181b24ba4577755 := remaining .day 10
theorem rule_ff80818181a9352f0181b24ba4577755 (used : Nat) :
    (∃ r : Int, left_ff80818181a9352f0181b24ba4577755 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818181a9352f0181b24ba4577755 .day 9, left_ff80818181a9352f0181b24ba4577755 .day 10, left_ff80818181a9352f0181b24ba4577755 .day 11, left_ff80818181a9352f0181b24ba4577755 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文
第三十六条　公众聚集场所在投入使用或者营业前，建设单位或者使用单位应当向县级以上人民政府消防救援机构申请消防安全检查，作出场所符合消防技术标准和管理规定的承诺，提交规定的材料，并对其承诺和材料的真实性负责。
消防救援机构对申请人提交的材料进行审查；申请材料齐全、符合法定形式的，应当予以许可。消防救援机构应当根据消防技术标准和管理规定，及时对作出承诺的公众聚集场所进行核查。
申请人选择不采用告知承诺方式办理的，消防救援机构应当自受理申请之日起十个工作日内，根据消防技术标准和管理规定，对该场所进行检查。经检查符合消防安全要求的，应当予以许可。
公众聚集场所未经消防救援机构许可的，不得投入使用、营业。
消防安全检查的具体内容和程序按照国家有关规定执行。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff8081817c26c71c017c345a5ea730f7 := remaining .workday 10
theorem rule_ff8081817c26c71c017c345a5ea730f7 (used : Nat) :
    (∃ r : Int, left_ff8081817c26c71c017c345a5ea730f7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817c26c71c017c345a5ea730f7 .workday 9, left_ff8081817c26c71c017c345a5ea730f7 .workday 10, left_ff8081817c26c71c017c345a5ea730f7 .workday 11, left_ff8081817c26c71c017c345a5ea730f7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文
第十八条　价格认定机构应当自受理涉案财物价格认定事项之日起七个工作日内向提出机关出具价格认定结论书。
对重大、疑难或者特殊的价格认定事项，价格认定机构可以在受理时与提出机关约定办理期限，并在约定期限内出具价格认定结论书。
期限余量 · 「自受理涉案财物价格认定事项之日起七个工作日内」
-/
def left_ff8081817ddb134a017ddfd4730b062d := remaining .workday 7
theorem rule_ff8081817ddb134a017ddfd4730b062d (used : Nat) :
    (∃ r : Int, left_ff8081817ddb134a017ddfd4730b062d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081817ddb134a017ddfd4730b062d .workday 6, left_ff8081817ddb134a017ddfd4730b062d .workday 7, left_ff8081817ddb134a017ddfd4730b062d .workday 8, left_ff8081817ddb134a017ddfd4730b062d .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文
第十五条　违反本条例第五条、第六条、第七条、第九条第二款规定的，由县级以上民族事务行政主管部门对当事人给予警告，责令限期改正；逾期不改的，处500元以上、2000元以下罚款。
罚款区间 · 「500元以上、2000元以下罚款」
-/
def fine_4028abcc612777930161280e6a084ece := inBand 50000 200000
theorem rule_4028abcc612777930161280e6a084ece (fen : Nat) :
    fine_4028abcc612777930161280e6a084ece fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc612777930161280e6a084ece 49999, fine_4028abcc612777930161280e6a084ece 50000, fine_4028abcc612777930161280e6a084ece 200000, fine_4028abcc612777930161280e6a084ece 200001) =
    (false, true, true, false) := by decide

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文
第十二条　违反规定向未成年人销售烟（含电子烟）的，由烟草专卖行政主管部门责令限期改正，给予警告，没收违法所得，可以并处五万元以下罚款；拒不改正或者情节严重的，责令暂停烟草专卖零售业务、进行整顿或者吊销烟草专卖零售许可证，可以并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff808181806420f3018064dd6db15ce1 := inBand 5000000 50000000
theorem rule_ff808181806420f3018064dd6db15ce1 (fen : Nat) :
    fine_ff808181806420f3018064dd6db15ce1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181806420f3018064dd6db15ce1 4999999, fine_ff808181806420f3018064dd6db15ce1 5000000, fine_ff808181806420f3018064dd6db15ce1 50000000, fine_ff808181806420f3018064dd6db15ce1 50000001) =
    (false, true, true, false) := by decide

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文
第五十四条　违反本条例规定，新建居民住宅建设单位未安装燃气泄漏报警和切断装置的，由燃气主管部门责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8081818e750883018f0dcaa6876203 := inBand 2000000 5000000
theorem rule_ff8081818e750883018f0dcaa6876203 (fen : Nat) :
    fine_ff8081818e750883018f0dcaa6876203 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081818e750883018f0dcaa6876203 1999999, fine_ff8081818e750883018f0dcaa6876203 2000000, fine_ff8081818e750883018f0dcaa6876203 5000000, fine_ff8081818e750883018f0dcaa6876203 5000001) =
    (false, true, true, false) := by decide

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文
第十六条　二次供水单位应当遵守下列规定：
（一）二次供水设施及其设计符合国家卫生标准和卫生规范；
（二）二次供水设施蓄水池或者水箱应当密闭、专用，溢流管、排空管不得与下水管道直接连通；
（三）每半年至少进行一次水质检验，自检验工作开展之日起七日内向用户公示检验结果，检验不合格的不得供水；
（四）每半年至少对储水设施进行一次清洗消毒，清洗消毒后二日内向用户公示清洗、消毒情况；
（五）法律、法规和国家卫生标准、卫生规范的其他规定。
期限余量 · 「自检验工作开展之日起七日内」
-/
def left_ff808181927f127601965c7e384119b7 := remaining .day 7
theorem rule_ff808181927f127601965c7e384119b7 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601965c7e384119b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f127601965c7e384119b7 .day 6, left_ff808181927f127601965c7e384119b7 .day 7, left_ff808181927f127601965c7e384119b7 .day 8, left_ff808181927f127601965c7e384119b7 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文
第三十六条　违反本条例第十三条的规定，非法阻止或者妨碍电信业务经营者向电信用户提供公共电信服务的，由省电信管理机构责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80818182cee7da0182d3cdad100b86 := inBand 1000000 10000000
theorem rule_ff80818182cee7da0182d3cdad100b86 (fen : Nat) :
    fine_ff80818182cee7da0182d3cdad100b86 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818182cee7da0182d3cdad100b86 999999, fine_ff80818182cee7da0182d3cdad100b86 1000000, fine_ff80818182cee7da0182d3cdad100b86 10000000, fine_ff80818182cee7da0182d3cdad100b86 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文
第二十二条　社会信用信息提供单位应当建立健全社会信用信息审核机制，并对其提供的社会信用信息的合法性、真实性、准确性负责。
省、市（州）信用信息共享平台应当在收到社会信用信息之日起五个工作日内完成数据核查。不符合要求的，通知提供单位重新提供。
期限余量 · 「五个工作日内」
-/
def left_ff8081817ddb1774017de0f84b55090d := remaining .workday 5
theorem rule_ff8081817ddb1774017de0f84b55090d (used : Nat) :
    (∃ r : Int, left_ff8081817ddb1774017de0f84b55090d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817ddb1774017de0f84b55090d .workday 4, left_ff8081817ddb1774017de0f84b55090d .workday 5, left_ff8081817ddb1774017de0f84b55090d .workday 6, left_ff8081817ddb1774017de0f84b55090d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文
第六十五条　社会救助管理部门应当建立举报投诉制度，公开举报投诉电话、电子邮箱、网络平台等联系方式，受理有关社会救助工作的举报和投诉。
任何单位、个人有权对社会救助中的违法行为进行举报、投诉。受理举报、投诉的机关应当自收到举报、投诉之日起十五日内予以核实、处理。
期限余量 · 「自收到举报、投诉之日起十五日内」
-/
def left_4028abcc61277793016127ff08194040 := remaining .day 15
theorem rule_4028abcc61277793016127ff08194040 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ff08194040 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127ff08194040 .day 14, left_4028abcc61277793016127ff08194040 .day 15, left_4028abcc61277793016127ff08194040 .day 16, left_4028abcc61277793016127ff08194040 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文
第十八条　违反本规定销售终止妊娠药品的，由县级以上食品药品监督管理部门没收药品和违法所得，并处2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_4028abcc612777930161280febd35052 := inBand 200000 1000000
theorem rule_4028abcc612777930161280febd35052 (fen : Nat) :
    fine_4028abcc612777930161280febd35052 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc612777930161280febd35052 199999, fine_4028abcc612777930161280febd35052 200000, fine_4028abcc612777930161280febd35052 1000000, fine_4028abcc612777930161280febd35052 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文
第三十九条　强制隔离戒毒场所对有严重残疾或者疾病的戒毒人员，应当给予必要的看护和治疗；对患有传染病的戒毒人员，应当依法采取必要的隔离、治疗措施；对可能发生自伤、自残等情形的戒毒人员，可以采取相应的保护性约束措施。
对于患有严重疾病不出所治疗可能危及生命的强制隔离戒毒人员，经强制隔离戒毒场所主管机关批准，并报强制隔离戒毒决定机关备案，强制隔离戒毒场所可以允许其所外就医。所外就医的费用由强制隔离戒毒人员本人承担。
所外就医期间，强制隔离戒毒人员由户籍所在地或者现居住地公安机关落实监督责任，强制隔离戒毒所应当予以配合。
对于健康状况不再适宜回所执行强制隔离戒毒的，强制隔离戒毒场所应当向强制隔离戒毒决定机关提出变更为社区戒毒的建议，强制隔离戒毒决定机关应当自收到建议之日起七日内，作出是否批准的决定。
期限余量 · 「自收到建议之日起七日内」
-/
def left_ff8081817ddb1774017de01b462d0684 := remaining .day 7
theorem rule_ff8081817ddb1774017de01b462d0684 (used : Nat) :
    (∃ r : Int, left_ff8081817ddb1774017de01b462d0684 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081817ddb1774017de01b462d0684 .day 6, left_ff8081817ddb1774017de01b462d0684 .day 7, left_ff8081817ddb1774017de01b462d0684 .day 8, left_ff8081817ddb1774017de01b462d0684 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文
第二十七条　县级以上红十字会应当加强信息化建设，建立健全信息公开制度，规范信息发布，在统一的信息平台及时向社会公布捐赠款物的收入和使用情况，接受社会监督。涉及国家秘密、商业秘密、个人隐私以及捐赠人不同意公开的，不得公开。
捐赠人有权查询、复制其捐赠财产管理使用的有关资料，接受捐赠的红十字会应当自收到捐赠人要求之日起十个工作日内如实提供，保障社会公众的知情权、监督权。
期限余量 · 「自收到捐赠人要求之日起十个工作日内」
-/
def left_ff8081817af6e6cd017b0463e6010863 := remaining .workday 10
theorem rule_ff8081817af6e6cd017b0463e6010863 (used : Nat) :
    (∃ r : Int, left_ff8081817af6e6cd017b0463e6010863 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817af6e6cd017b0463e6010863 .workday 9, left_ff8081817af6e6cd017b0463e6010863 .workday 10, left_ff8081817af6e6cd017b0463e6010863 .workday 11, left_ff8081817af6e6cd017b0463e6010863 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文
第三十六条　作为统计调查对象的国家机关、企业事业单位或者其他组织有下列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以予以通报；其直接负责的主管人员和其他直接责任人员属于国家工作人员的，由任免机关或者监察机关依法给予处分：
（一）拒绝提供统计资料或者经催报后仍未按时提供统计资料的；
（二）提供不真实或者不完整的统计资料的；
（三）拒绝、阻碍统计调查、统计检查的；
（四）转移、隐匿、篡改、毁弃或者拒绝提供原始记录和凭证、统计台账、统计调查表及其他相关证明和资料的。
企业事业单位或者其他组织有前款所列行为之一的，可以并处五万元以下的罚款；属于《中华人民共和国统计法实施条例》第五十条规定情节严重行为的，并处五万元以上二十万元以下的罚款。
个体工商户有本条第一款所列行为之一的，由县级以上人民政府统计机构责令改正，给予警告，可以并处一万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_2c90e5bb6a291f86016b62fa6b952171 := inBand 5000000 20000000
theorem rule_2c90e5bb6a291f86016b62fa6b952171 (fen : Nat) :
    fine_2c90e5bb6a291f86016b62fa6b952171 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_2c90e5bb6a291f86016b62fa6b952171 4999999, fine_2c90e5bb6a291f86016b62fa6b952171 5000000, fine_2c90e5bb6a291f86016b62fa6b952171 20000000, fine_2c90e5bb6a291f86016b62fa6b952171 20000001) =
    (false, true, true, false) := by decide

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文
第二十八条　职工代表大会议题和议案应当在会议召开七日前以书面形式送达职工代表。工会应当在闭会之日起七日内将审议通过的事项和决议的具体内容以多种形式向全体职工公布。
期限余量 · 「七日内」
-/
def left_ff808181844230ec0184645801a17ae0 := remaining .day 7
theorem rule_ff808181844230ec0184645801a17ae0 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec0184645801a17ae0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181844230ec0184645801a17ae0 .day 6, left_ff808181844230ec0184645801a17ae0 .day 7, left_ff808181844230ec0184645801a17ae0 .day 8, left_ff808181844230ec0184645801a17ae0 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文
第二十五条　违反本条例规定，有下列行为之一的单位和个人，由自然保护区管理机构责令其改正，并可以根据不同情节处以一百元以上五千元以下罚款:
（一）擅自移动或者破坏自然保护区界标的；
（二）未经批准进入自然保护区或者在自然保护区内不服从管理机构管理的；
（三）经批准在自然保护区缓冲区内从事科学研究、教学实习和标本采集，不向自然保护区管理机构提交活动成果副本的。
罚款区间 · 「一百元以上五千元以下罚款」
-/
def fine_2c90e5bb68882273016898a5707d027a := inBand 10000 500000
theorem rule_2c90e5bb68882273016898a5707d027a (fen : Nat) :
    fine_2c90e5bb68882273016898a5707d027a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 490000 :=
  offset_iff 10000 500000 fen (by decide)
example : (fine_2c90e5bb68882273016898a5707d027a 9999, fine_2c90e5bb68882273016898a5707d027a 10000, fine_2c90e5bb68882273016898a5707d027a 500000, fine_2c90e5bb68882273016898a5707d027a 500001) =
    (false, true, true, false) := by decide

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文
第四十九条　侵占、损毁、擅自移动用水计量设施，或者干扰用水计量的，由县级以上人民政府水行政、住建主管部门责令停止违法行为，限期采取补救措施，处一万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80818199e72aa4019a10ddf9473188 := inBand 1000000 10000000
theorem rule_ff80818199e72aa4019a10ddf9473188 (fen : Nat) :
    fine_ff80818199e72aa4019a10ddf9473188 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818199e72aa4019a10ddf9473188 999999, fine_ff80818199e72aa4019a10ddf9473188 1000000, fine_ff80818199e72aa4019a10ddf9473188 10000000, fine_ff80818199e72aa4019a10ddf9473188 10000001) =
    (false, true, true, false) := by decide

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文
第三十一条　用能单位无正当理由拒绝依法实施节能监测的，由节能行政主管部门或者节能监察机构责令改正，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc6127779301612804c7104668 := inBand 1000000 3000000
theorem rule_4028abcc6127779301612804c7104668 (fen : Nat) :
    fine_4028abcc6127779301612804c7104668 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc6127779301612804c7104668 999999, fine_4028abcc6127779301612804c7104668 1000000, fine_4028abcc6127779301612804c7104668 3000000, fine_4028abcc6127779301612804c7104668 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文
第九条　计量检定机构应当自受理申请之日起二十个工作日内完成检定或者校准。因特殊情况确需延长的，由计量检定机构与送检单位商定。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_ff80818180641f88018064d9414c060e := remaining .workday 20
theorem rule_ff80818180641f88018064d9414c060e (used : Nat) :
    (∃ r : Int, left_ff80818180641f88018064d9414c060e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80818180641f88018064d9414c060e .workday 19, left_ff80818180641f88018064d9414c060e .workday 20, left_ff80818180641f88018064d9414c060e .workday 21, left_ff80818180641f88018064d9414c060e .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文
第十五条　转入、转出放射性同位素的单位，应当在转让活动完成之日起二十日内向省人民政府生态环境主管部门备案。
使用放射性同位素的单位需要将放射性同位素转移到本省使用的，应当持许可证复印件向省人民政府生态环境主管部门备案，并接受市（州）以上人民政府生态环境主管部门的监督管理。
省内使用放射性同位素的单位需要将放射性同位素转移到其他市（州）使用的，应当持许可证复印件向使用地市（州）人民政府生态环境主管部门备案，并接受市（州）以上人民政府生态环境主管部门的监督管理。
期限余量 · 「二十日内」
-/
def left_ff8081819ff54ab801a041fd03f74f1d := remaining .day 20
theorem rule_ff8081819ff54ab801a041fd03f74f1d (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a041fd03f74f1d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff54ab801a041fd03f74f1d .day 19, left_ff8081819ff54ab801a041fd03f74f1d .day 20, left_ff8081819ff54ab801a041fd03f74f1d .day 21, left_ff8081819ff54ab801a041fd03f74f1d .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文
第一百零六条　非机动车驾驶人有下列行为之一的，处三十元以上五十元以下罚款：
（一）不按规定通行的；
（二）不按规定驾驶的；
（三）不按规定载人载物的；
（四）不在规定地点停车或者停车妨碍其他车辆和行人通行的；
（五）不服从交通警察指挥的；
（六）驾驶人不符合驾驶资格的；
（七）自行车、三轮车加装动力装置的；
（八）驾驶未依法登记的非机动车上道路行驶的；
（九）醉酒驾驶非机动车、驾驭畜力车的。
罚款区间 · 「三十元以上五十元以下罚款」
-/
def fine_ff8080817208270701726dbe6e982fab := inBand 3000 5000
theorem rule_ff8080817208270701726dbe6e982fab (fen : Nat) :
    fine_ff8080817208270701726dbe6e982fab fen = true ↔ 3000 ≤ fen ∧ fen - 3000 ≤ 2000 :=
  offset_iff 3000 5000 fen (by decide)
example : (fine_ff8080817208270701726dbe6e982fab 2999, fine_ff8080817208270701726dbe6e982fab 3000, fine_ff8080817208270701726dbe6e982fab 5000, fine_ff8080817208270701726dbe6e982fab 5001) =
    (false, true, true, false) := by decide

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文
第六十三条　未取得巡游出租汽车经营许可，擅自从事巡游出租汽车经营活动的，由县级以上交通运输综合行政执法机构责令改正，并处五千元以上二万元以下罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181809e38220180a68655fe1570 := inBand 500000 2000000
theorem rule_ff808181809e38220180a68655fe1570 (fen : Nat) :
    fine_ff808181809e38220180a68655fe1570 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181809e38220180a68655fe1570 499999, fine_ff808181809e38220180a68655fe1570 500000, fine_ff808181809e38220180a68655fe1570 2000000, fine_ff808181809e38220180a68655fe1570 2000001) =
    (false, true, true, false) := by decide

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文
第三十三条　快递企业设立、撤销分支机构或者分立、合并的，应当向邮政管理部门备案。
快递企业及其分支机构开办快递末端网点，应当自开办之日起二十日内向所在地邮政管理部门备案。
快递企业在快递业务经营许可有效期内停止经营的，应当提前十日向社会公告，书面告知作出行政许可决定的邮政管理部门，交回快递业务经营许可证，并对尚未投递的快件按照邮政管理部门的规定妥善处理。
期限余量 · 「自开办之日起二十日内」
-/
def left_ff808181842c261c01853c98aa3945bf := remaining .day 20
theorem rule_ff808181842c261c01853c98aa3945bf (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01853c98aa3945bf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181842c261c01853c98aa3945bf .day 19, left_ff808181842c261c01853c98aa3945bf .day 20, left_ff808181842c261c01853c98aa3945bf .day 21, left_ff808181842c261c01853c98aa3945bf .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文
第二十九条　违反本条例规定，有下列情形之一的，由县级以上人民政府文物主管部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书：
（一）在禁止工程建设的长城段落的保护范围内进行工程建设的；
（二）在长城的保护范围或者建设控制地带内进行工程建设，未依法报批的；
（三）未采取本条例规定的方式进行工程建设，或者因工程建设拆除、穿越、迁移长城的。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016b632274f820f5 := inBand 5000000 50000000
theorem rule_2c90e5ba6a291d8f016b632274f820f5 (fen : Nat) :
    fine_2c90e5ba6a291d8f016b632274f820f5 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016b632274f820f5 4999999, fine_2c90e5ba6a291d8f016b632274f820f5 5000000, fine_2c90e5ba6a291d8f016b632274f820f5 50000000, fine_2c90e5ba6a291d8f016b632274f820f5 50000001) =
    (false, true, true, false) := by decide

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文
第四十七条　人力资源和社会保障行政主管部门协调处理集体合同争议，应当自受理之日起三十日内处理完毕。情况复杂需要延期的，延长期限不得超过十五日。
期限余量 · 「自受理之日起三十日内」
-/
def left_4028abcc61277793016128121bc952a7 := remaining .day 30
theorem rule_4028abcc61277793016128121bc952a7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128121bc952a7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128121bc952a7 .day 29, left_4028abcc61277793016128121bc952a7 .day 30, left_4028abcc61277793016128121bc952a7 .day 31, left_4028abcc61277793016128121bc952a7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文
第三十六条　决算经县级以上人大常委会批准之日起，本级人民政府财政部门应当在二十日内向本级各部门批复决算。各部门应当在接到本级人民政府财政部门批复的本部门决算之日起十五日内向所属单位批复决算。
县级以上人民政府财政部门应当将批复本级各部门的决算，抄送本级人大财政经济委员会。
期限余量 · 「二十日内」
-/
def left_ff808181844232f701853c9fe75207fc := remaining .day 20
theorem rule_ff808181844232f701853c9fe75207fc (used : Nat) :
    (∃ r : Int, left_ff808181844232f701853c9fe75207fc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181844232f701853c9fe75207fc .day 19, left_ff808181844232f701853c9fe75207fc .day 20, left_ff808181844232f701853c9fe75207fc .day 21, left_ff808181844232f701853c9fe75207fc .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文
第四十条　违反本条例第二十三条第七项、第九项规定的，由风景名胜区管理机构责令停止违法行为，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a04210aeba0a51 := inBand 20000 200000
theorem rule_ff8081819ff54a6401a04210aeba0a51 (fen : Nat) :
    fine_ff8081819ff54a6401a04210aeba0a51 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a04210aeba0a51 19999, fine_ff8081819ff54a6401a04210aeba0a51 20000, fine_ff8081819ff54a6401a04210aeba0a51 200000, fine_ff8081819ff54a6401a04210aeba0a51 200001) =
    (false, true, true, false) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文
第八条　县级人民政府市场监督管理部门或者派出机构应当自收到申请之日起十个工作日内作出登记决定。符合条件的，予以登记，发放登记证（卡）；不符合条件的，不予登记，并书面说明理由。
食品小作坊、小经营店和小摊点申请办理登记证（卡），县级人民政府市场监督管理部门及其派出机构应当一次性告知其审批条件和需要提交的材料。
对食品小作坊应当进行现场核查。食品小经营店以及食品小摊点提交的申请材料齐全、符合法定形式，且书面承诺申请材料与实际一致的，县级人民政府市场监督管理部门或者派出机构免于现场核查，发放登记证（卡），并在三十个工作日内对其实施现场检查，发现申请者实际情况与承诺内容不符的，应当要求其限期整改；整改后仍不符合条件的，登记机关应当撤销登记决定，并收回登记证（卡）。
县级人民政府市场监督管理部门及其派出机构应当及时将食品小摊点登记卡的发放信息、变更信息告知同级城市管理执法部门。
期限余量 · 「自收到申请之日起十个工作日内」
-/
def left_ff8080817703add2017705265efe06de := remaining .workday 10
theorem rule_ff8080817703add2017705265efe06de (used : Nat) :
    (∃ r : Int, left_ff8080817703add2017705265efe06de .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8080817703add2017705265efe06de .workday 9, left_ff8080817703add2017705265efe06de .workday 10, left_ff8080817703add2017705265efe06de .workday 11, left_ff8080817703add2017705265efe06de .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文
第三十八条　违反本条例规定，向高标准农田排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等的，由生态环境主管部门责令改正，没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，并处五十万元以上二百万元以下的罚款，并将案件移送公安机关，依法予以处罚。
罚款区间 · 「五十万元以上二百万元以下的罚款」
-/
def fine_ff8081819ff54a6401a04209ad9a0a04 := inBand 50000000 200000000
theorem rule_ff8081819ff54a6401a04209ad9a0a04 (fen : Nat) :
    fine_ff8081819ff54a6401a04209ad9a0a04 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (fine_ff8081819ff54a6401a04209ad9a0a04 49999999, fine_ff8081819ff54a6401a04209ad9a0a04 50000000, fine_ff8081819ff54a6401a04209ad9a0a04 200000000, fine_ff8081819ff54a6401a04209ad9a0a04 200000001) =
    (false, true, true, false) := by decide

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文
第三十一条　违反本条例规定，个人在风景名胜区内进行开荒、修坟立碑等破坏景观、植被、地形地貌的活动的，由管委会责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_2c90e5b965c6ae130166bd86f7000960 := inBand 100000 1000000
theorem rule_2c90e5b965c6ae130166bd86f7000960 (fen : Nat) :
    fine_2c90e5b965c6ae130166bd86f7000960 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_2c90e5b965c6ae130166bd86f7000960 99999, fine_2c90e5b965c6ae130166bd86f7000960 100000, fine_2c90e5b965c6ae130166bd86f7000960 1000000, fine_2c90e5b965c6ae130166bd86f7000960 1000001) =
    (false, true, true, false) := by decide

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文
第九十三条　违反本条例规定，向黄河干支流沿岸农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等的，由黄河流域县级以上人民政府生态环境主管部门责令改正，没收违法所得，并处十万元以上五十万元以下的罚款；情节严重的，并处五十万元以上二百万元以下的罚款，并将案件移送公安机关，由公安机关对直接负责的主管人员和其他直接责任人员处五日以上十五日以下拘留。
罚款区间 · 「五十万元以上二百万元以下的罚款」
-/
def fine_ff8081819ff54a6401a041fac85c0960 := inBand 50000000 200000000
theorem rule_ff8081819ff54a6401a041fac85c0960 (fen : Nat) :
    fine_ff8081819ff54a6401a041fac85c0960 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (fine_ff8081819ff54a6401a041fac85c0960 49999999, fine_ff8081819ff54a6401a041fac85c0960 50000000, fine_ff8081819ff54a6401a041fac85c0960 200000000, fine_ff8081819ff54a6401a041fac85c0960 200000001) =
    (false, true, true, false) := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文
第二十五条　违反本条例第十六条规定的，由县级以上人民政府有关部门责令改正、采取补救措施，没收违法所得和动物、动物产品，并可处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161282d877970c9 := inBand 500000 3000000
theorem rule_4028abcc612777930161282d877970c9 (fen : Nat) :
    fine_4028abcc612777930161282d877970c9 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc612777930161282d877970c9 499999, fine_4028abcc612777930161282d877970c9 500000, fine_4028abcc612777930161282d877970c9 3000000, fine_4028abcc612777930161282d877970c9 3000001) =
    (false, true, true, false) := by decide

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文
第二十七条　保护区管理机构违反本条例规定，拒绝环境保护行政主管部门或者有关保护区行政主管部门监督检查，或者在被检查时弄虚作假的，由县级以上人民政府环境保护行政主管部门或者有关保护区行政主管部门给予三百元以上三千元以下的罚款。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def fine_2c90e5bb65c68cfd01679afeb11f1e43 := inBand 30000 300000
theorem rule_2c90e5bb65c68cfd01679afeb11f1e43 (fen : Nat) :
    fine_2c90e5bb65c68cfd01679afeb11f1e43 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (fine_2c90e5bb65c68cfd01679afeb11f1e43 29999, fine_2c90e5bb65c68cfd01679afeb11f1e43 30000, fine_2c90e5bb65c68cfd01679afeb11f1e43 300000, fine_2c90e5bb65c68cfd01679afeb11f1e43 300001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
