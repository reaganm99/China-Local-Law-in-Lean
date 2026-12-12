import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文
第三十三条　施教机构有下列行为之一的，由人力资源和社会保障主管部门或者有关行政部门予以警告，并责令限期改正；逾期不改的，责令停止继续教育活动，并向社会公布；情节严重的，处一万元以上三万元以下罚款；有违法所得的，没收违法所得：
（一）违反本条例第十六条，未经备案擅自从事继续教育活动或者提供虚假材料备案的；
（二）违反本条例第十八条，未按照确定的科目和课程组织教学的；
（三）违反本条例第二十条，发布虚假信息的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161284734dd064a := inBand 1000000 3000000
theorem rule_4028abcc612777930161284734dd064a (fen : Nat) :
    fine_4028abcc612777930161284734dd064a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161284734dd064a 999999, fine_4028abcc612777930161284734dd064a 1000000, fine_4028abcc612777930161284734dd064a 3000000, fine_4028abcc612777930161284734dd064a 3000001) =
    (false, true, true, false) := by decide

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文
第二十八条　专利行政部门自收到专利侵权纠纷处理请求书等有关资料之日起七日内作出是否受理的决定，并书面通知请求人；不予受理的，应当说明理由。
期限余量 · 「自收到专利侵权纠纷处理请求书等有关资料之日起七日内」
-/
def left_ff80818199e72aa4019a4905d1390435 := remaining .day 7
theorem rule_ff80818199e72aa4019a4905d1390435 (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a4905d1390435 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818199e72aa4019a4905d1390435 .day 6, left_ff80818199e72aa4019a4905d1390435 .day 7, left_ff80818199e72aa4019a4905d1390435 .day 8, left_ff80818199e72aa4019a4905d1390435 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文
第二十六条　违反本条例第十九条第二款规定，不执行水量调度计划或者应急调度的，由作出调度决定的县级以上人民政府水行政主管部门或者流域管理机构责令限期改正，并处二万元以上十万元以下罚款；负有责任的主管人员和其他直接责任人员属于国家工作人员的，由其上级主管部门、单位或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_4028abcc6127779301612858f6ed1855 := inBand 2000000 10000000
theorem rule_4028abcc6127779301612858f6ed1855 (fen : Nat) :
    fine_4028abcc6127779301612858f6ed1855 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612858f6ed1855 1999999, fine_4028abcc6127779301612858f6ed1855 2000000, fine_4028abcc6127779301612858f6ed1855 10000000, fine_4028abcc6127779301612858f6ed1855 10000001) =
    (false, true, true, false) := by decide

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文
第五十七条　违反本条例第十四条第二款规定，经考核取得医师资格的中医医师超出注册的执业范围从事医疗活动的，由县级以上人民政府中医药主管部门责令暂停六个月以上一年以下执业活动，并处一万元以上三万元以下罚款；情节严重的，吊销执业证书。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817b63b679017b771d4e7926d5 := inBand 1000000 3000000
theorem rule_ff8081817b63b679017b771d4e7926d5 (fen : Nat) :
    fine_ff8081817b63b679017b771d4e7926d5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817b63b679017b771d4e7926d5 999999, fine_ff8081817b63b679017b771d4e7926d5 1000000, fine_ff8081817b63b679017b771d4e7926d5 3000000, fine_ff8081817b63b679017b771d4e7926d5 3000001) =
    (false, true, true, false) := by decide

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文
第三十七条　生产者、销售者擅自启封、转移、销毁或销售被封存的产品的，处以封存产品总值一倍以上五倍以下的罚款，并可对责任人处以一千元以上五千元以下的罚款；情节严重，扰乱公共秩序的，由公安机关依照《中华人民共和国治安管理处罚法》的相关规定处罚。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161284011ed7f8f := inBand 100000 500000
theorem rule_4028abcc612777930161284011ed7f8f (fen : Nat) :
    fine_4028abcc612777930161284011ed7f8f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc612777930161284011ed7f8f 99999, fine_4028abcc612777930161284011ed7f8f 100000, fine_4028abcc612777930161284011ed7f8f 500000, fine_4028abcc612777930161284011ed7f8f 500001) =
    (false, true, true, false) := by decide

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文
第五十五条　常务委员会通过的地方性法规、决定、决议、人事任免事项，有关说明、报告，发布的公告，应当及时在常务委员会公报、广东人大网和《南方日报》上刊载。其中，决定、决议应当自通过之日起五日内在《南方日报》刊登。
在常务委员会公报上刊登的地方性法规文本为标准文本。
期限余量 · 「自通过之日起五日内」
-/
def left_ff8081818774f54101878ce3207024fb := remaining .day 5
theorem rule_ff8081818774f54101878ce3207024fb (used : Nat) :
    (∃ r : Int, left_ff8081818774f54101878ce3207024fb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818774f54101878ce3207024fb .day 4, left_ff8081818774f54101878ce3207024fb .day 5, left_ff8081818774f54101878ce3207024fb .day 6, left_ff8081818774f54101878ce3207024fb .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文
第十二条　任何单位和个人有权向有关国家机关投诉、举报侵害企业和企业经营者合法权益的行为。
地级以上市人民政府按照全省统一的运行规则、数据规范，通过投诉举报平台，受理对侵害企业和企业经营者合法权益违法行为的投诉、举报，实行统一受理、按责转办、限时办结、统一督办、统一考核。
行政机关对于侵害企业和企业经营者合法权益行为的投诉、举报，应当依法及时处理，法律法规没有规定的，应当在六十日内核实、处理，并书面答复投诉人、举报人。
行政机关应当对投诉、举报内容以及投诉人、举报人信息严格保密，依法保护投诉人、举报人合法权益。
期限余量 · 「六十日内」
-/
def left_4028abcc612777930161288bac3f424c := remaining .day 60
theorem rule_4028abcc612777930161288bac3f424c (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288bac3f424c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161288bac3f424c .day 59, left_4028abcc612777930161288bac3f424c .day 60, left_4028abcc612777930161288bac3f424c .day 61, left_4028abcc612777930161288bac3f424c .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文
第二十七条　集体合同订立并依法生效后，对企业和企业全体职工具有约束力，双方应当严格履行。企业应当自集体合同生效之日起五日内将集体合同向全体职工公布。
期限余量 · 「自集体合同生效之日起五日内」
-/
def left_4028abcc6127779301612837cf697754 := remaining .day 5
theorem rule_4028abcc6127779301612837cf697754 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612837cf697754 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc6127779301612837cf697754 .day 4, left_4028abcc6127779301612837cf697754 .day 5, left_4028abcc6127779301612837cf697754 .day 6, left_4028abcc6127779301612837cf697754 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文
第二十三条　在依法划定的架空电力线路保护区内违法种植或者自然生长的树木、竹子等高杆植物可能危及供电设施安全的，供电设施产权人应当告知高杆植物产权人或者管理人依法及时排除障碍；拒不排除的，可以由供电设施产权人依法予以修剪或者砍伐，并不予补偿。确需修剪或者迁移重点保护野生植物、古树名木的，应当依法办理有关手续。
对架空电力线路保护区外，因不可抗力或者生产、交通等事故，造成高杆植物倾斜、倒伏严重危及电力设施安全的，供电设施产权人可以先行修剪、砍伐或者采取其他必要的安全处理措施，并应当自采取措施之日起十日内告知高杆植物产权人或者管理人，依法补办相关手续。
期限余量 · 「自采取措施之日起十日内」
-/
def left_4028abcc612777930161282e825371e5 := remaining .day 10
theorem rule_4028abcc612777930161282e825371e5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282e825371e5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161282e825371e5 .day 9, left_4028abcc612777930161282e825371e5 .day 10, left_4028abcc612777930161282e825371e5 .day 11, left_4028abcc612777930161282e825371e5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文
第六条　举报机构在接到举报后十日内答复举报人。对举报事实基本清楚，符合受理范围的，告知举报人予以受理。对不属举报机构受理范围的，应告知举报人不予受理或去何单位投诉；也可经举报人同意，代转有管辖权的单位处理。
期限余量 · 「十日内」
-/
def left_4028abcc61277793016128404e827fce := remaining .day 10
theorem rule_4028abcc61277793016128404e827fce (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128404e827fce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016128404e827fce .day 9, left_4028abcc61277793016128404e827fce .day 10, left_4028abcc61277793016128404e827fce .day 11, left_4028abcc61277793016128404e827fce .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文
第五十五条　违反本条例第四十六条第二款规定，因未开足通道造成车辆堵塞的，由县级以上人民政府交通主管部门对收费公路经营管理者处以五千元以上一万元以下罚款；负有责任的主管人员和其他直接责任人员属于国家工作人员的，依法给予处分。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081818c24df58018c5d2c313532d3 := inBand 500000 1000000
theorem rule_ff8081818c24df58018c5d2c313532d3 (fen : Nat) :
    fine_ff8081818c24df58018c5d2c313532d3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081818c24df58018c5d2c313532d3 499999, fine_ff8081818c24df58018c5d2c313532d3 500000, fine_ff8081818c24df58018c5d2c313532d3 1000000, fine_ff8081818c24df58018c5d2c313532d3 1000001) =
    (false, true, true, false) := by decide

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文
第八十二条　违反本条例第十五条规定，未经法定程序擅自改变养老服务设施建设用地用途的，由县级以上人民政府自然资源行政主管部门责令限期改正，并处非法占用土地每平方米十元以上三十元以下罚款。
擅自改变政府投资或者资助建设、配置的养老服务设施使用性质的，由县级以上人民政府民政部门责令限期改正，有违法所得的，没收违法所得；逾期不改正的，责令退赔补贴资金和有关费用，并处五万元以上十五万元以下罚款；情节严重的，处十五万元以上三十万元以下罚款，依法取消相应投标资格并予以公告。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def fine_2c90e5ba65c68cf70167f90762126a4a := inBand 5000000 15000000
theorem rule_2c90e5ba65c68cf70167f90762126a4a (fen : Nat) :
    fine_2c90e5ba65c68cf70167f90762126a4a fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167f90762126a4a 4999999, fine_2c90e5ba65c68cf70167f90762126a4a 5000000, fine_2c90e5ba65c68cf70167f90762126a4a 15000000, fine_2c90e5ba65c68cf70167f90762126a4a 15000001) =
    (false, true, true, false) := by decide

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文
第十四条　申请拖拉机、联合收割机注册登记的，应当提交以下证明、凭证：
（一）所有人的身份证明；
（二）购机发票或者其他来历证明；
（三）出厂合格证明或者进口凭证；
（四）国家规定应当提交的其他证明、凭证。
负责农业机械安全监督管理的机构应当自受理申请之日起两个工作日内审查，符合前款规定条件的，予以登记并发放登记证书、号牌和行驶证；不符合前款规定条件的，不予登记并书面说明理由。
期限余量 · 「自受理申请之日起两个工作日内」
-/
def left_ff80818199e72c4f019a4905d0c1738f := remaining .workday 2
theorem rule_ff80818199e72c4f019a4905d0c1738f (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a4905d0c1738f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff80818199e72c4f019a4905d0c1738f .workday 1, left_ff80818199e72c4f019a4905d0c1738f .workday 2, left_ff80818199e72c4f019a4905d0c1738f .workday 3, left_ff80818199e72c4f019a4905d0c1738f .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文
第三十五条　违反本条例第二十三条第二款的规定，未按照规定进行水质检测的，由县级人民政府水行政主管部门责令限期改正；逾期未改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8081818c24df58018c5d24bfe6322b := inBand 500000 2000000
theorem rule_ff8081818c24df58018c5d24bfe6322b (fen : Nat) :
    fine_ff8081818c24df58018c5d24bfe6322b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081818c24df58018c5d24bfe6322b 499999, fine_ff8081818c24df58018c5d24bfe6322b 500000, fine_ff8081818c24df58018c5d24bfe6322b 2000000, fine_ff8081818c24df58018c5d24bfe6322b 2000001) =
    (false, true, true, false) := by decide

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文
第五十二条　违反本条例第三十六条第二款规定，有下列情形之一的，由县级人民政府交通运输主管部门予以处理，造成村道及其附属设施损坏的，依法承担赔偿责任：
（一）违反第一项规定，设置障碍，损坏或者擅自移动、涂改附属设施的，责令停止违法行为，恢复原状，可以处二千元以下的罚款；
（二）违反第二项规定，擅自设置加水站、加油站、停车场、洗车场、修车厂和广告牌的，责令停止违法行为，可以处二千元以下的罚款；
（三）违反第三项规定，非法设卡、收费的，责令停止违法行为并依法拆除非法设置的关卡设施，没收违法所得，可以处违法所得三倍以下的罚款；没有违法所得的，可以处二万元以下的罚款；
（四）违反第四项规定，擅自砍伐沿线绿化树木的，责令赔偿损失；
（五）违反第五项规定，铁轮车、履带车和其他可能损害公路路面的机具擅自在村道上行驶的，责令停止违法行为，可以处五千元以下的罚款；造成公路损坏的，责令恢复原状，可以处五千元以上三万元以下的罚款，并应当依法承担赔偿责任；
（六）违反第六项规定，在村道桥梁和渡口周围二百米、隧道上方和洞口外一百米范围内挖砂、采石、取土、倾倒废弃物，进行爆破作业和其他危害村道及其附属设施安全行为的，责令限期改正；逾期不改正的，可以处三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_2c90e5b96a292396016b457286df1db2 := inBand 500000 3000000
theorem rule_2c90e5b96a292396016b457286df1db2 (fen : Nat) :
    fine_2c90e5b96a292396016b457286df1db2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_2c90e5b96a292396016b457286df1db2 499999, fine_2c90e5b96a292396016b457286df1db2 500000, fine_2c90e5b96a292396016b457286df1db2 3000000, fine_2c90e5b96a292396016b457286df1db2 3000001) =
    (false, true, true, false) := by decide

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文
第二十二条　农村集体经济组织成员对农村集体经济组织公开的事项的真实性、完整性有异议的，可以自公布之日起十五日内，向监事机构提出核实申请。监事机构应当自接到申请之日起三十日内进行核实，核实情况应当书面答复申请人并予以公布。
期限余量 · 「自公布之日起十五日内」
-/
def left_4028abcc612777930161285733a81686 := remaining .day 15
theorem rule_4028abcc612777930161285733a81686 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285733a81686 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161285733a81686 .day 14, left_4028abcc612777930161285733a81686 .day 15, left_4028abcc612777930161285733a81686 .day 16, left_4028abcc612777930161285733a81686 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文
第三十二条　违反本条例第十四条规定，未向发证机关报告上一年度动物防疫条件情况、防疫制度执行情况或者动物诊疗活动情况的，由县级以上人民政府农业农村主管部门责令改正；拒不改正的，处三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def fine_ff8081817db1b755017dbd070e3c1eeb := inBand 300000 1000000
theorem rule_ff8081817db1b755017dbd070e3c1eeb (fen : Nat) :
    fine_ff8081817db1b755017dbd070e3c1eeb fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8081817db1b755017dbd070e3c1eeb 299999, fine_ff8081817db1b755017dbd070e3c1eeb 300000, fine_ff8081817db1b755017dbd070e3c1eeb 1000000, fine_ff8081817db1b755017dbd070e3c1eeb 1000001) =
    (false, true, true, false) := by decide

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文
第四十八条　人力资源社会保障行政部门作出行政处罚、行政处理决定的，应当自决定书发出之日起十日内报送上一级人力资源社会保障行政部门备案。
期限余量 · 「自决定书发出之日起十日内」
-/
def left_2c90e5ba6a291d8f016b4575badb1e08 := remaining .day 10
theorem rule_2c90e5ba6a291d8f016b4575badb1e08 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016b4575badb1e08 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5ba6a291d8f016b4575badb1e08 .day 9, left_2c90e5ba6a291d8f016b4575badb1e08 .day 10, left_2c90e5ba6a291d8f016b4575badb1e08 .day 11, left_2c90e5ba6a291d8f016b4575badb1e08 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文
第四十六条　当事人对化妆品检验机构的检验结果有异议的，可以自收到化妆品检验结果之日起十个工作日内向原化妆品检验机构或者上一级化妆品监督管理部门设置的化妆品检验机构申请复验。复验结论为最终检验结论。
期限余量 · 「自收到化妆品检验结果之日起十个工作日内」
-/
def left_2c90e5ba6a291d8f016a2a78a45700c1 := remaining .workday 10
theorem rule_2c90e5ba6a291d8f016a2a78a45700c1 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016a2a78a45700c1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5ba6a291d8f016a2a78a45700c1 .workday 9, left_2c90e5ba6a291d8f016a2a78a45700c1 .workday 10, left_2c90e5ba6a291d8f016a2a78a45700c1 .workday 11, left_2c90e5ba6a291d8f016a2a78a45700c1 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文
第三十一条　有下列行为之一的，由县级以上人民政府卫生行政主管部门责令限期改正，给予警告，并处五千元以上一万元以下罚款；逾期不改正的，处一万元以上三万元以下罚款。给他人造成损害的，依法承担民事赔偿责任：
（一）违反本条例第十六条规定，对使用后的一次性医疗用品及一次性医疗器械不按规定进行收集、处理的；
（二）违反本条例第十七条规定，对未被病人血液、体液、排泄物污染的输液瓶回收利用时用于原用途的；
（三）违反本条例第十八条规定，不按规定处置可能造成传染病传播的产妇胎盘的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127ceddc30eca := inBand 1000000 3000000
theorem rule_4028abcc61277793016127ceddc30eca (fen : Nat) :
    fine_4028abcc61277793016127ceddc30eca fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127ceddc30eca 999999, fine_4028abcc61277793016127ceddc30eca 1000000, fine_4028abcc61277793016127ceddc30eca 3000000, fine_4028abcc61277793016127ceddc30eca 3000001) =
    (false, true, true, false) := by decide

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文
第十三条　对于需要报废的捐赠项目，受赠人应当按照国家和省的有关规定报废，并向捐赠人说明情况。
受赠人完成捐赠项目报废手续并依法办理注销登记后，应当在三十日内报捐赠项目所在地县级以上人民政府侨务主管部门和捐赠项目所属业务主管部门备案。
期限余量 · 「三十日内」
-/
def left_ff80818191504445019155098e3a07e0 := remaining .day 30
theorem rule_ff80818191504445019155098e3a07e0 (used : Nat) :
    (∃ r : Int, left_ff80818191504445019155098e3a07e0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818191504445019155098e3a07e0 .day 29, left_ff80818191504445019155098e3a07e0 .day 30, left_ff80818191504445019155098e3a07e0 .day 31, left_ff80818191504445019155098e3a07e0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文
第二十一条　违反本条例第十三条第二款规定，危险货物道路运输企业未按照规定实时上传车辆和驾驶人员动态信息的，由县级以上人民政府交通运输主管部门责令改正；拒不改正的，处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff808181900f8e94019010a5d4a607c0 := inBand 100000 300000
theorem rule_ff808181900f8e94019010a5d4a607c0 (fen : Nat) :
    fine_ff808181900f8e94019010a5d4a607c0 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181900f8e94019010a5d4a607c0 99999, fine_ff808181900f8e94019010a5d4a607c0 100000, fine_ff808181900f8e94019010a5d4a607c0 300000, fine_ff808181900f8e94019010a5d4a607c0 300001) =
    (false, true, true, false) := by decide

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文
第十条　企业工会应当采取多种方式组织职工对企业公开的事项进行监督，对企业公开的事项提出意见和建议，并将职工提出的意见和建议反馈给企业厂务公开责任人。
企业厂务公开责任人对企业工会反馈的意见和建议应当在三十日内给予答复或者说明，对其中需要整改的事项应当采取措施及时整改，并接受职工监督。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127e8c061280b := remaining .day 30
theorem rule_4028abcc61277793016127e8c061280b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e8c061280b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e8c061280b .day 29, left_4028abcc61277793016127e8c061280b .day 30, left_4028abcc61277793016127e8c061280b .day 31, left_4028abcc61277793016127e8c061280b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文
第十八条　省历史文化名城以及历史文化名镇、历史文化名村保护规划由省人民政府审批。
历史文化街区、历史建筑保护规划由所在地城市、县人民政府审批。
历史地段保护规划由所在地县级人民政府审批。
组织编制机关应当自保护规划批准之日起三十日内公布，并报送省人民政府住房城乡建设、自然资源、文物主管部门备案。
期限余量 · 「自保护规划批准之日起三十日内」
-/
def left_ff808181927f12760195fac543303ff9 := remaining .day 30
theorem rule_ff808181927f12760195fac543303ff9 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760195fac543303ff9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f12760195fac543303ff9 .day 29, left_ff808181927f12760195fac543303ff9 .day 30, left_ff808181927f12760195fac543303ff9 .day 31, left_ff808181927f12760195fac543303ff9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文
第十条　任何单位和个人不得经营无合法来源证明进口货物、物品。
因案件或者线索调查需要，有关执法部门要求提供进口货物、物品合法来源证明的，进口货物、物品经营者应当自接到通知之日起七个工作日内提供。有正当理由无法按期提供的，可以申请延期，但延长期限不超过十五个工作日。
逾期无法提供的，有关执法部门应当依法进行调查。无法查清来源且无法按照走私行为查处的，按照经营无合法来源证明进口货物、物品违法行为处理。
期限余量 · 「自接到通知之日起七个工作日内」
-/
def left_ff808181989c88400198a7db4e7e0ffe := remaining .workday 7
theorem rule_ff808181989c88400198a7db4e7e0ffe (used : Nat) :
    (∃ r : Int, left_ff808181989c88400198a7db4e7e0ffe .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181989c88400198a7db4e7e0ffe .workday 6, left_ff808181989c88400198a7db4e7e0ffe .workday 7, left_ff808181989c88400198a7db4e7e0ffe .workday 8, left_ff808181989c88400198a7db4e7e0ffe .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文
第二十七条　司法鉴定机构应当以其名义接受委托，不得将已接受委托的鉴定事项以任何形式全部或者部分转交他人承办。司法鉴定人不得私自接受委托。
司法鉴定机构自收到委托和鉴定材料之日起七个工作日内确定是否接受委托。对于复杂、疑难或者特殊鉴定事项的委托，司法鉴定机构可以与委托人协商接受委托的时间。
司法鉴定机构接受委托的，应当与委托人签订委托书；不接受委托的，应当向委托人书面说明理由，退还鉴定材料。
期限余量 · 「自收到委托和鉴定材料之日起七个工作日内」
-/
def left_ff8081817fd9859b01803bf2c1af4ee2 := remaining .workday 7
theorem rule_ff8081817fd9859b01803bf2c1af4ee2 (used : Nat) :
    (∃ r : Int, left_ff8081817fd9859b01803bf2c1af4ee2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081817fd9859b01803bf2c1af4ee2 .workday 6, left_ff8081817fd9859b01803bf2c1af4ee2 .workday 7, left_ff8081817fd9859b01803bf2c1af4ee2 .workday 8, left_ff8081817fd9859b01803bf2c1af4ee2 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文
第十六条　代表在人民代表大会会议期间提出的建议、批评和意见，交办单位应当在会议期间或者自闭会之日起十五个工作日内交承办单位办理；代表在闭会期间提出的，交办单位应当自收到代表建议、批评和意见之日起十个工作日内交承办单位办理。
期限余量 · 「自收到代表建议、批评和意见之日起十个工作日内」
-/
def left_ff808081752b7d43017554c177482327 := remaining .workday 10
theorem rule_ff808081752b7d43017554c177482327 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d43017554c177482327 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081752b7d43017554c177482327 .workday 9, left_ff808081752b7d43017554c177482327 .workday 10, left_ff808081752b7d43017554c177482327 .workday 11, left_ff808081752b7d43017554c177482327 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文
第二十条　经研究，审查建议有下列情形之一的，可以不予启动审查程序：
（一）建议审查的规范性文件已经修改或者废止；
（二）与制定机关进行沟通，制定机关对建议审查的规范性文件明确表示同意修改或者废止；
（三）对建议审查的规范性文件的同一规定进行过审查，已有审查结论；
（四）建议审查的理由不明确或者明显不成立；
（五）其他不予启动审查程序的情形。
县级以上人民代表大会常务委员会工作机构应当自作出不启动审查程序决定之日起十日内告知提出审查建议的有关机关、组织和公民，并说明理由。
期限余量 · 「自作出不启动审查程序决定之日起十日内」
-/
def left_ff808181915044450191550208ce078e := remaining .day 10
theorem rule_ff808181915044450191550208ce078e (used : Nat) :
    (∃ r : Int, left_ff808181915044450191550208ce078e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181915044450191550208ce078e .day 9, left_ff808181915044450191550208ce078e .day 10, left_ff808181915044450191550208ce078e .day 11, left_ff808181915044450191550208ce078e .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文
第二十六条　选民名单应当在选举日的二十日以前公布。\
对公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会对申诉意见，应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应当在选举日以前作出判决。人民法院的判决为最后决定。\
未列入选民名单又不申请列入的，视为放弃选举权。
期限余量 · 「三日内」
-/
def left_4028abcc6127779301612846d5c605f2 := remaining .day 3
theorem rule_4028abcc6127779301612846d5c605f2 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612846d5c605f2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612846d5c605f2 .day 2, left_4028abcc6127779301612846d5c605f2 .day 3, left_4028abcc6127779301612846d5c605f2 .day 4, left_4028abcc6127779301612846d5c605f2 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文
第二十九条　违反本条例第十三条规定，随意摆摊设点的，由市场监督管理部门责令限期改正，逾期不改正的，处以一千元以上一万元以下罚款，情节严重的，责令停业整顿。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819c46f9bb019c9938da466568 := inBand 100000 1000000
theorem rule_ff8081819c46f9bb019c9938da466568 (fen : Nat) :
    fine_ff8081819c46f9bb019c9938da466568 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819c46f9bb019c9938da466568 99999, fine_ff8081819c46f9bb019c9938da466568 100000, fine_ff8081819c46f9bb019c9938da466568 1000000, fine_ff8081819c46f9bb019c9938da466568 1000001) =
    (false, true, true, false) := by decide

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文
第二十二条　预售商品房时，预售人应当与预购人签订书面的商品房预购销合同，在该合同签订三十日内持该合同到项目所在地房地产交易登记机构办理登记备案手续；房地产交易登记机构应当自受理之日起二十日内予以登记备案。
期限余量 · 「自受理之日起二十日内」
-/
def left_4028abcc612777930161284216cf0198 := remaining .day 20
theorem rule_4028abcc612777930161284216cf0198 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284216cf0198 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161284216cf0198 .day 19, left_4028abcc612777930161284216cf0198 .day 20, left_4028abcc612777930161284216cf0198 .day 21, left_4028abcc612777930161284216cf0198 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文
第三十三条　产生危险废物的企业事业单位和其他生产经营者（以下简称危险废物产生单位）以及危险废物经营单位应当按照规定在固体废物环境信息化管理平台申报登记。
申报登记信息发生重大改变的，企业事业单位和其他生产经营者应当自改变之日起十五个工作日内在固体废物环境信息化管理平台办理变更；因不可控制因素发生紧急重大改变的，应当立即向所在地县级以上人民政府生态环境主管部门报告。
期限余量 · 「自改变之日起十五个工作日内」
-/
def left_ff808181842c261c018533f8502a3c2a := remaining .workday 15
theorem rule_ff808181842c261c018533f8502a3c2a (used : Nat) :
    (∃ r : Int, left_ff808181842c261c018533f8502a3c2a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808181842c261c018533f8502a3c2a .workday 14, left_ff808181842c261c018533f8502a3c2a .workday 15, left_ff808181842c261c018533f8502a3c2a .workday 16, left_ff808181842c261c018533f8502a3c2a .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文
第二十二条　土地权属纠纷解决后，仍故意损毁、移动界桩的，由负责调处的人民政府责令恢复界桩，并处以五千元以上一万元以下罚款；当事人造成其他经济损失的，承担民事赔偿责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081818d6d9042018d73279469140e := inBand 500000 1000000
theorem rule_ff8081818d6d9042018d73279469140e (fen : Nat) :
    fine_ff8081818d6d9042018d73279469140e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081818d6d9042018d73279469140e 499999, fine_ff8081818d6d9042018d73279469140e 500000, fine_ff8081818d6d9042018d73279469140e 1000000, fine_ff8081818d6d9042018d73279469140e 1000001) =
    (false, true, true, false) := by decide

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文
第五十三条　用地单位和个人未按照规定足额预存土地复垦费用的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，处十万元以上五十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff80818181669aeb0181709149613fb6 := inBand 10000000 50000000
theorem rule_ff80818181669aeb0181709149613fb6 (fen : Nat) :
    fine_ff80818181669aeb0181709149613fb6 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff80818181669aeb0181709149613fb6 9999999, fine_ff80818181669aeb0181709149613fb6 10000000, fine_ff80818181669aeb0181709149613fb6 50000000, fine_ff80818181669aeb0181709149613fb6 50000001) =
    (false, true, true, false) := by decide

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文
第二十四条　经批准命名、更名和销名的地名，批准机关应当自批准之日起十五个工作日内向社会公布，并按程序报省地名主管部门备案。
期限余量 · 「自批准之日起十五个工作日内」
-/
def left_4028abcc61277793016127e6ed142614 := remaining .workday 15
theorem rule_4028abcc61277793016127e6ed142614 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e6ed142614 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127e6ed142614 .workday 14, left_4028abcc61277793016127e6ed142614 .workday 15, left_4028abcc61277793016127e6ed142614 .workday 16, left_4028abcc61277793016127e6ed142614 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文
第九十八条　设区的市的地方性法规、自治县的自治条例和单行条例的解释，应当在解释作出后的十五日内报省人民代表大会常务委员会备案。
期限余量 · 「十五日内」
-/
def left_ff8081818b288414018b37b0b2101ee0 := remaining .day 15
theorem rule_ff8081818b288414018b37b0b2101ee0 (used : Nat) :
    (∃ r : Int, left_ff8081818b288414018b37b0b2101ee0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818b288414018b37b0b2101ee0 .day 14, left_ff8081818b288414018b37b0b2101ee0 .day 15, left_ff8081818b288414018b37b0b2101ee0 .day 16, left_ff8081818b288414018b37b0b2101ee0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文
第五十四条　违反本条例第二十五条规定，生活垃圾分类投放管理责任人未履行管理责任的，由县级以上人民政府环境卫生主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181a1cf04ce01a210adf2910bf0 := inBand 100000 1000000
theorem rule_ff808181a1cf04ce01a210adf2910bf0 (fen : Nat) :
    fine_ff808181a1cf04ce01a210adf2910bf0 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a210adf2910bf0 99999, fine_ff808181a1cf04ce01a210adf2910bf0 100000, fine_ff808181a1cf04ce01a210adf2910bf0 1000000, fine_ff808181a1cf04ce01a210adf2910bf0 1000001) =
    (false, true, true, false) := by decide

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文
第四十五条　建设工程开工前，建设单位或者个人应当委托具有相应测绘资质的单位放线，并向城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府申请验线。
城乡规划主管部门或者省人民政府指定的镇人民政府应当自受理申请之日起七个工作日内进行验线。
未经验线，建设工程不得开工。
期限余量 · 「自受理申请之日起七个工作日内」
-/
def left_4028abcc61277793016127eb799c2b1a := remaining .workday 7
theorem rule_4028abcc61277793016127eb799c2b1a (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127eb799c2b1a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc61277793016127eb799c2b1a .workday 6, left_4028abcc61277793016127eb799c2b1a .workday 7, left_4028abcc61277793016127eb799c2b1a .workday 8, left_4028abcc61277793016127eb799c2b1a .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文
第十七条　控制性详细规划经人民政府批准后，城市规划行政主管部门应当自批准之日起三十日内在当地主要新闻媒体和政府信息网站上公告。公告的内容应当包括该控制性详细规划的具体范围、实施时间和查询方式等。
期限余量 · 「自批准之日起三十日内」
-/
def left_4028abcc612777930161284dfb370cb1 := remaining .day 30
theorem rule_4028abcc612777930161284dfb370cb1 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284dfb370cb1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161284dfb370cb1 .day 29, left_4028abcc612777930161284dfb370cb1 .day 30, left_4028abcc612777930161284dfb370cb1 .day 31, left_4028abcc612777930161284dfb370cb1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文
第三十八条　违反本条例第二十六条第一款、第二款、第三款规定，擅自占用城市绿地、逾期临时占用城市绿地或者未按照规定的期限、质量要求恢复绿地的，由县级以上人民政府城市绿化主管部门责令限期退还、恢复原状，并可以按照占用面积处以每平方米三百元以上六百元以下罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「三百元以上六百元以下罚款」
-/
def fine_ff8081818c24df58018c5d21c55931da := inBand 30000 60000
theorem rule_ff8081818c24df58018c5d21c55931da (fen : Nat) :
    fine_ff8081818c24df58018c5d21c55931da fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 30000 :=
  offset_iff 30000 60000 fen (by decide)
example : (fine_ff8081818c24df58018c5d21c55931da 29999, fine_ff8081818c24df58018c5d21c55931da 30000, fine_ff8081818c24df58018c5d21c55931da 60000, fine_ff8081818c24df58018c5d21c55931da 60001) =
    (false, true, true, false) := by decide

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文
第二十三条　违反本条例规定，破坏或者擅自改变基本农田保护区标志的，由县级以上地方人民政府土地行政主管部门责令恢复原状，可以处五百元以上，一千元以下罚款。
罚款区间 · 「五百元以上，一千元以下罚款」
-/
def fine_4028abcc612777930161284fdc440faa := inBand 50000 100000
theorem rule_4028abcc612777930161284fdc440faa (fen : Nat) :
    fine_4028abcc612777930161284fdc440faa fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_4028abcc612777930161284fdc440faa 49999, fine_4028abcc612777930161284fdc440faa 50000, fine_4028abcc612777930161284fdc440faa 100000, fine_4028abcc612777930161284fdc440faa 100001) =
    (false, true, true, false) := by decide

/- 《广东省外商投资企业与来料加工企业直通港澳自货自运厂车行政许可规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2257c928048c
原文
第五条　企业向行政许可审批机关申请行政许可应当提交以下材料：
（一）企业申请报告、批准证书或者来料加工协议（合同）、营业执照；
（二）直通港澳自货自运厂车审批表（一式五份）；
（三）企业所在地商务主管部门的意见书等。
行政许可审批机关在收齐企业申报材料后五个工作日内作出准予或者不准予行政许可决定。准予行政许可的，报省人民政府商务主管部门备案。
期限余量 · 「五个工作日内」
-/
def left_ff8080816f21a161016f2257c928048c := remaining .workday 5
theorem rule_ff8080816f21a161016f2257c928048c (used : Nat) :
    (∃ r : Int, left_ff8080816f21a161016f2257c928048c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816f21a161016f2257c928048c .workday 4, left_ff8080816f21a161016f2257c928048c .workday 5, left_ff8080816f21a161016f2257c928048c .workday 6, left_ff8080816f21a161016f2257c928048c .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文
第七十二条　机动车排放检验机构违反本条例第三十五条第一款第六项、第七项、第八项规定的，由生态环境主管部门责令其停止违法行为，限期改正，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181a1cf000801a21098d5353a21 := inBand 1000000 5000000
theorem rule_ff808181a1cf000801a21098d5353a21 (fen : Nat) :
    fine_ff808181a1cf000801a21098d5353a21 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a1cf000801a21098d5353a21 999999, fine_ff808181a1cf000801a21098d5353a21 1000000, fine_ff808181a1cf000801a21098d5353a21 5000000, fine_ff808181a1cf000801a21098d5353a21 5000001) =
    (false, true, true, false) := by decide

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文
第三十一条　用人单位应当在终止或者解除劳动合同时为失业人员出具终止或者解除劳动关系证明，据实写明终止或者解除劳动关系的原因，告知其享有按照规定享受失业保险待遇的权利，并自终止或者解除劳动关系之日起十五日内将失业人员名单告知社会保险经办机构。
期限余量 · 「自终止或者解除劳动关系之日起十五日内」
-/
def left_ff808181927f09310194831e24d97a56 := remaining .day 15
theorem rule_ff808181927f09310194831e24d97a56 (used : Nat) :
    (∃ r : Int, left_ff808181927f09310194831e24d97a56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f09310194831e24d97a56 .day 14, left_ff808181927f09310194831e24d97a56 .day 15, left_ff808181927f09310194831e24d97a56 .day 16, left_ff808181927f09310194831e24d97a56 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文
第二十一条　宗教活动场所终止或者变更登记内容的，应当到原登记管理机关办理相应的注销或者变更登记手续。原登记管理机关应当自受理申请之日起二十日内作出批准或者不予批准的决定。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8081819b5e239c019b696903bf3a22 := remaining .day 20
theorem rule_ff8081819b5e239c019b696903bf3a22 (used : Nat) :
    (∃ r : Int, left_ff8081819b5e239c019b696903bf3a22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819b5e239c019b696903bf3a22 .day 19, left_ff8081819b5e239c019b696903bf3a22 .day 20, left_ff8081819b5e239c019b696903bf3a22 .day 21, left_ff8081819b5e239c019b696903bf3a22 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文
第四十三条　经调解达成调解协议后，人民调解委员会应当告知当事人可以自调解协议生效之日起三十日内共同向人民法院申请司法确认。
期限余量 · 「自调解协议生效之日起三十日内」
-/
def left_4028abcc61277793016127e754b42680 := remaining .day 30
theorem rule_4028abcc61277793016127e754b42680 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e754b42680 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e754b42680 .day 29, left_4028abcc61277793016127e754b42680 .day 30, left_4028abcc61277793016127e754b42680 .day 31, left_4028abcc61277793016127e754b42680 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文
第三十九条　委托机关依法向原价格鉴证机构提出重新鉴证或者向上级人民政府价格主管部门的价格鉴证机构提出复核鉴证的，接受重新鉴证或者复核鉴证的价格鉴证机构，应当自接受委托之日起七个工作日内向委托机关提交鉴证结论。价格鉴证机构与委托机关另有约定的除外。
期限余量 · 「自接受委托之日起七个工作日内」
-/
def left_ff80818199e72aa4019a4905d06a042d := remaining .workday 7
theorem rule_ff80818199e72aa4019a4905d06a042d (used : Nat) :
    (∃ r : Int, left_ff80818199e72aa4019a4905d06a042d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818199e72aa4019a4905d06a042d .workday 6, left_ff80818199e72aa4019a4905d06a042d .workday 7, left_ff80818199e72aa4019a4905d06a042d .workday 8, left_ff80818199e72aa4019a4905d06a042d .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文
第二十四条　违反本办法第十一条、第十二条规定的，监督检查部门应当责令其停止违法行为，根据情节给予三个月以上六个月以下禁止开展有奖销售活动的处罚，并可处以三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016128572f491681 := inBand 3000000 10000000
theorem rule_4028abcc61277793016128572f491681 (fen : Nat) :
    fine_4028abcc61277793016128572f491681 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128572f491681 2999999, fine_4028abcc61277793016128572f491681 3000000, fine_4028abcc61277793016128572f491681 10000000, fine_4028abcc61277793016128572f491681 10000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文
第十九条　有关单位和个人向人力资源和社会保障主管部门申请领取本办法规定的补贴、资助时，应当如实填写申请表，并按照人力资源和社会保障主管部门公布的要求提供相关证明材料。
申请人提交材料齐全的，人力资源和社会保障主管部门应当自收到相关材料之日起十个工作日内提出审核意见。符合条件的，应当自提出审核意见之日起五个工作日内移交同级财政部门复核；不符合条件的，应当书面告知申请人并说明理由。
财政部门应当在十个工作日内复核完毕并拨付资金。各级人力资源和社会保障主管部门应当在人力资源和社会保障门户网站、有关村（居）民委员会、公共就业服务机构或者社会保险经办机构公示补贴、资助的情况，接受社会监督以及监察、审计等部门的监督检查。
期限余量 · 「自提出审核意见之日起五个工作日内」
-/
def left_4028abcc61277793016127e10a581feb := remaining .workday 5
theorem rule_4028abcc61277793016127e10a581feb (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e10a581feb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127e10a581feb .workday 4, left_4028abcc61277793016127e10a581feb .workday 5, left_4028abcc61277793016127e10a581feb .workday 6, left_4028abcc61277793016127e10a581feb .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文
第十一条　工会工作人员的合法权益受法律保护。
工会主席、副主席任期未满的，不得随意调动其工作岗位。因工作需要调动时，应当事先征得本级工会委员会同意并报上一级工会。上一级工会应当在接到征求意见函后十日内作出书面答复；逾期未答复的，视为同意。
期限余量 · 「十日内」
-/
def left_ff8081818c24df58018c5d1e4fad31b8 := remaining .day 10
theorem rule_ff8081818c24df58018c5d1e4fad31b8 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018c5d1e4fad31b8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818c24df58018c5d1e4fad31b8 .day 9, left_ff8081818c24df58018c5d1e4fad31b8 .day 10, left_ff8081818c24df58018c5d1e4fad31b8 .day 11, left_ff8081818c24df58018c5d1e4fad31b8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文
第三十条　律师书面申请人民检察院、人民法院收集、调取证据的，应当列出调查提纲，并说明理由。
人民检察院、人民法院对于律师的申请应当在三日内作出是否同意的决定；认为与案件无关，决定不予收集、调取证据的，应当书面告知律师并说明理由。
期限余量 · 「三日内」
-/
def left_4028abcc6127779301612828f72b6bc9 := remaining .day 3
theorem rule_4028abcc6127779301612828f72b6bc9 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612828f72b6bc9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612828f72b6bc9 .day 2, left_4028abcc6127779301612828f72b6bc9 .day 3, left_4028abcc6127779301612828f72b6bc9 .day 4, left_4028abcc6127779301612828f72b6bc9 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文
第五十条　违反本办法第三十八条规定，公共场所的经营、管理单位，不按照要求设置生活垃圾收集器具的，由县级以上人民政府市容环境卫生部门责令改正；拒不改正的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016127e112bb1ff4 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127e112bb1ff4 (fen : Nat) :
    fine_4028abcc61277793016127e112bb1ff4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127e112bb1ff4 999999, fine_4028abcc61277793016127e112bb1ff4 1000000, fine_4028abcc61277793016127e112bb1ff4 5000000, fine_4028abcc61277793016127e112bb1ff4 5000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文
第十二条　依法必须进行招标的项目的招标公告、资格预审公告，应当按照规定在国家和省指定的媒介上发布。
省指定的媒介应当自招标人提交招标公告、资格预审公告之日起三日内发布招标公告、资格预审公告，并不得收取费用。
期限余量 · 「自招标人提交招标公告、资格预审公告之日起三日内」
-/
def left_2c90e5bb65c68cfd0167f90f274268e4 := remaining .day 3
theorem rule_2c90e5bb65c68cfd0167f90f274268e4 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167f90f274268e4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_2c90e5bb65c68cfd0167f90f274268e4 .day 2, left_2c90e5bb65c68cfd0167f90f274268e4 .day 3, left_2c90e5bb65c68cfd0167f90f274268e4 .day 4, left_2c90e5bb65c68cfd0167f90f274268e4 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文
第三十八条　违反本办法第二十九条，未进行考古调查、勘探而擅自施工的，由县级以上文物行政主管部门责令停止施工；造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8080816f21a161016f224ef41a03fe := inBand 5000000 50000000
theorem rule_ff8080816f21a161016f224ef41a03fe (fen : Nat) :
    fine_ff8080816f21a161016f224ef41a03fe fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8080816f21a161016f224ef41a03fe 4999999, fine_ff8080816f21a161016f224ef41a03fe 5000000, fine_ff8080816f21a161016f224ef41a03fe 50000000, fine_ff8080816f21a161016f224ef41a03fe 50000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文
第二十条　村民小组长可以向村民委员会书面提出辞职，由村民委员会受理。村民委员会应当自收到辞职申请之日起三十日内召开村民小组会议或者户代表会议进行审议，决定是否接收其辞职，并在五日内公告。
期限余量 · 「自收到辞职申请之日起三十日内」
-/
def left_4028abcc61277793016128401a4d7f99 := remaining .day 30
theorem rule_4028abcc61277793016128401a4d7f99 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128401a4d7f99 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128401a4d7f99 .day 29, left_4028abcc61277793016128401a4d7f99 .day 30, left_4028abcc61277793016128401a4d7f99 .day 31, left_4028abcc61277793016128401a4d7f99 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文
第六十四条　违反本办法第五十三条规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期改正，没收违法所得，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_4028abcc6127779301612845fc670530 := inBand 2000000 10000000
theorem rule_4028abcc6127779301612845fc670530 (fen : Nat) :
    fine_4028abcc6127779301612845fc670530 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612845fc670530 1999999, fine_4028abcc6127779301612845fc670530 2000000, fine_4028abcc6127779301612845fc670530 10000000, fine_4028abcc6127779301612845fc670530 10000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文
第三十条　行政部门对消费者的投诉或者消费者委员会转交的投诉，应当自收到投诉之日起七个工作日内，予以处理并告知消费者或者消费者委员会。消费者对行政部门逾期不作出是否受理的决定有异议的，先依法申请行政复议；对行政部门处理决定或者不受理的决定不服的，可依法申请行政复议或者提起行政诉讼。
期限余量 · 「自收到投诉之日起七个工作日内」
-/
def left_ff8081819150444501915518dbd50834 := remaining .workday 7
theorem rule_ff8081819150444501915518dbd50834 (used : Nat) :
    (∃ r : Int, left_ff8081819150444501915518dbd50834 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819150444501915518dbd50834 .workday 6, left_ff8081819150444501915518dbd50834 .workday 7, left_ff8081819150444501915518dbd50834 .workday 8, left_ff8081819150444501915518dbd50834 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文
第四十五条　消防控制室的管理单位违反本办法第十九条第二款规定，未落实消防控制室值班制度，或者安排不具备相应条件的人员值班的，由消防救援机构责令改正，对经营性单位处二千元以上一万元以下罚款，对非经营性单位处五百元以上一千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081817fd9834101803bfff59559a0 := inBand 200000 1000000
theorem rule_ff8081817fd9834101803bfff59559a0 (fen : Nat) :
    fine_ff8081817fd9834101803bfff59559a0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817fd9834101803bfff59559a0 199999, fine_ff8081817fd9834101803bfff59559a0 200000, fine_ff8081817fd9834101803bfff59559a0 1000000, fine_ff8081817fd9834101803bfff59559a0 1000001) =
    (false, true, true, false) := by decide

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文
第二十五条　被处罚的矿山企业和单位应在接到安监部门的行政处罚决定书后十五日内交纳罚款，对逾期不交纳的，每延期一日按罚款数额的３％加处罚款。\
当事人应当自收到行政处罚决定书之日起十五日内，到指定的银行缴纳罚款。银行应当收受罚款，并将罚款直接上缴国库。
期限余量 · 「自收到行政处罚决定书之日起十五日内」
-/
def left_4028abcc6127779301612841f0210173 := remaining .day 15
theorem rule_4028abcc6127779301612841f0210173 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612841f0210173 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612841f0210173 .day 14, left_4028abcc6127779301612841f0210173 .day 15, left_4028abcc6127779301612841f0210173 .day 16, left_4028abcc6127779301612841f0210173 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文
第四十六条　除已合理损耗或者计量行政主管部门依法决定没收的外，计量行政主管部门应当自检验、检定结果或者复检结果送达被检查者之日起二十日内返还检验、检定样品。
因计量行政主管部门或者检验、检定者的过错，造成检验、检定样品损坏或者灭失的，计量行政主管部门或者检验、检定者应当给予赔偿。
期限余量 · 「自检验、检定结果或者复检结果送达被检查者之日起二十日内」
-/
def left_4028abcc61277793016127e4fae32401 := remaining .day 20
theorem rule_4028abcc61277793016127e4fae32401 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e4fae32401 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127e4fae32401 .day 19, left_4028abcc61277793016127e4fae32401 .day 20, left_4028abcc61277793016127e4fae32401 .day 21, left_4028abcc61277793016127e4fae32401 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文
第十一条　省人民政府科学技术主管部门受理申请后，应当组织专家对申请事项进行现场评审。专家评审的时间不得超过二十个工作日，评审所需时间不计算在作出行政许可决定的期限内。
省人民政府科学技术主管部门应当自受理申请之日起二十个工作日内作出行政许可决定。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_ff8080816f21a161016f225200b60429 := remaining .workday 20
theorem rule_ff8080816f21a161016f225200b60429 (used : Nat) :
    (∃ r : Int, left_ff8080816f21a161016f225200b60429 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8080816f21a161016f225200b60429 .workday 19, left_ff8080816f21a161016f225200b60429 .workday 20, left_ff8080816f21a161016f225200b60429 .workday 21, left_ff8080816f21a161016f225200b60429 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文
第四十二条　公安机关、人民检察院、人民法院在办理案件过程中，发现未成年人存在严重不良行为或者实施犯罪行为，或者未成年人的父母或者其他监护人不正确实施家庭教育侵害未成年人合法权益的，根据情况对父母或者其他监护人予以训诫，并可以责令其接受家庭教育指导。
公安机关、人民检察院、人民法院应当以书面形式作出家庭教育指导决定，将决定送达未成年人的父母或者其他监护人，并可以根据情况通知未成年人住所地的居民委员会、村民委员会、基层妇女联合会，以及幼儿园、中小学校等密切接触未成年人的单位。
作出家庭教育指导决定的公安机关、人民检察院、人民法院可以自行开展家庭教育指导，也可以会同教育行政、民政部门和妇女联合会、关心下一代工作委员会等联合开展家庭教育指导，或者委托专业机构、专业人员开展家庭教育指导。接受委托的机构和人员，应当在家庭教育指导结束后十日内，向委托单位报告家庭教育指导情况。
未成年人的父母或者其他监护人不积极协助、配合做好涉案未成年人的考察帮教的，依照本条第一款的规定处理。
期限余量 · 「十日内」
-/
def left_ff808181927f12760195fac2954b3fcd := remaining .day 10
theorem rule_ff808181927f12760195fac2954b3fcd (used : Nat) :
    (∃ r : Int, left_ff808181927f12760195fac2954b3fcd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f12760195fac2954b3fcd .day 9, left_ff808181927f12760195fac2954b3fcd .day 10, left_ff808181927f12760195fac2954b3fcd .day 11, left_ff808181927f12760195fac2954b3fcd .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文
第二十九条　违反本条例第二十一条规定的，由县级以上林业行政主管部门或者其委托的林业工作机构责令其停止违法行为，并按照下列规定处理：
（一）违反该条第（一）项、第（二）项、第（三）项规定的，处以五十元以上二百元以下罚款；
（二）违反该条第（四）项、第（五）项规定的，处以一百元以上五百元以下罚款；
（三）违反该条第（六）项规定的，责令其限期恢复原状，并可处以二百元以上五百元以下罚款；逾期不恢复原状的，由县级以上林业行政主管部门组织代为恢复，所需费用由违法者承担。
法律、行政法规另有规定的，从其规定。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8080816f21a161016f2239fc9702aa := inBand 10000 50000
theorem rule_ff8080816f21a161016f2239fc9702aa (fen : Nat) :
    fine_ff8080816f21a161016f2239fc9702aa fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8080816f21a161016f2239fc9702aa 9999, fine_ff8080816f21a161016f2239fc9702aa 10000, fine_ff8080816f21a161016f2239fc9702aa 50000, fine_ff8080816f21a161016f2239fc9702aa 50001) =
    (false, true, true, false) := by decide

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文
第五十五条　违反本条例第二十二条规定，私自采集或者采伐岭南中药材良种繁育基地种质资源的，由县级以上人民政府农业农村或者林业主管部门处五千元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808181927f12760194831aca724fcd := inBand 500000 5000000
theorem rule_ff808181927f12760194831aca724fcd (fen : Nat) :
    fine_ff808181927f12760194831aca724fcd fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f12760194831aca724fcd 499999, fine_ff808181927f12760194831aca724fcd 500000, fine_ff808181927f12760194831aca724fcd 5000000, fine_ff808181927f12760194831aca724fcd 5000001) =
    (false, true, true, false) := by decide

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文
第九条　县级以上工会对严重违反劳动法律、法规的用人单位，可以发出劳动法律监督书，用人单位应当及时改正，并在三十日内将改正情况告知工会。用人单位拒不改正的，工会可以提请政府有关行政管理部门查处。
前款规定的劳动法律监督书应当经县级以上工会讨论决定并由工会主席签发。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127f406eb3412 := remaining .day 30
theorem rule_4028abcc61277793016127f406eb3412 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f406eb3412 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f406eb3412 .day 29, left_4028abcc61277793016127f406eb3412 .day 30, left_4028abcc61277793016127f406eb3412 .day 31, left_4028abcc61277793016127f406eb3412 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文
第二十条　工伤职工及其近亲属或者用人单位对劳动能力鉴定委员会作出的劳动能力鉴定结论不服的，可以自收到鉴定结论之日起十五日内申请复查，对复查结论不服的，可以自收到复查结论之日起十五日内向上一级劳动能力鉴定委员会申请再次鉴定；也可以自收到鉴定结论之日起十五日内向上一级劳动能力鉴定委员会申请再次鉴定。
省级劳动能力鉴定委员会作出的劳动能力鉴定结论为最终结论。
期限余量 · 「自收到复查结论之日起十五日内」
-/
def left_2c90e5b96a292396016b457b5cc91dc6 := remaining .day 15
theorem rule_2c90e5b96a292396016b457b5cc91dc6 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016b457b5cc91dc6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5b96a292396016b457b5cc91dc6 .day 14, left_2c90e5b96a292396016b457b5cc91dc6 .day 15, left_2c90e5b96a292396016b457b5cc91dc6 .day 16, left_2c90e5b96a292396016b457b5cc91dc6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文
第十二条　评审结果由认定工作社会组织向社会公示，公示时间不得少于三十日。
公示期间，任何组织和个人有权提出异议。认定工作社会组织应当进行处理，自公示期满之日起三十日内将处理情况书面告知异议提出人。
期限余量 · 「自公示期满之日起三十日内」
-/
def left_ff80818179c0e42e0179effc9ce5780e := remaining .day 30
theorem rule_ff80818179c0e42e0179effc9ce5780e (used : Nat) :
    (∃ r : Int, left_ff80818179c0e42e0179effc9ce5780e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818179c0e42e0179effc9ce5780e .day 29, left_ff80818179c0e42e0179effc9ce5780e .day 30, left_ff80818179c0e42e0179effc9ce5780e .day 31, left_ff80818179c0e42e0179effc9ce5780e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文
第五十五条　施工总承包单位、分包单位违反本条例规定，未实行用工实名管理、工资支付专户管理等制度的，由人力资源社会保障部门责令限期改正；逾期不改正的，处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_4028abcc6127779301612845bb5c04fa := inBand 5000000 10000000
theorem rule_4028abcc6127779301612845bb5c04fa (fen : Nat) :
    fine_4028abcc6127779301612845bb5c04fa fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612845bb5c04fa 4999999, fine_4028abcc6127779301612845bb5c04fa 5000000, fine_4028abcc6127779301612845bb5c04fa 10000000, fine_4028abcc6127779301612845bb5c04fa 10000001) =
    (false, true, true, false) := by decide

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文
第四十九条　监管部门发现其公开的市场主体信用信息存在错误或者遗漏的，应当及时更正或者补充。
自然人、法人和非法人组织有证据证明公开的市场主体信用信息存在错误或者遗漏的，有权向监管部门提出异议，要求予以更正或者补充。监管部门应当及时核查。经核查，发现市场主体信用信息确实存在错误的，应当及时在公开影响范围内做出更正和补充。
任何单位和个人发现公开的市场主体信用信息虚假的，可以向监管部门举报。监管部门应当自收到举报之日起二十个工作日内核查和处理，并将处理结果书面告知举报人。
期限余量 · 「自收到举报之日起二十个工作日内」
-/
def left_ff8081817ca25a70017ca5d4e60c08c6 := remaining .workday 20
theorem rule_ff8081817ca25a70017ca5d4e60c08c6 (used : Nat) :
    (∃ r : Int, left_ff8081817ca25a70017ca5d4e60c08c6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081817ca25a70017ca5d4e60c08c6 .workday 19, left_ff8081817ca25a70017ca5d4e60c08c6 .workday 20, left_ff8081817ca25a70017ca5d4e60c08c6 .workday 21, left_ff8081817ca25a70017ca5d4e60c08c6 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文
第二十二条　违反本条例第十一条第一款第二项规定，将工程渣土、工程泥浆与其他建筑垃圾混合运输的，由县级以上人民政府建筑垃圾主管部门责令改正，处三万元以上三十万元以下的罚款。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def fine_ff808181844230ec018533c077f11bb7 := inBand 3000000 30000000
theorem rule_ff808181844230ec018533c077f11bb7 (fen : Nat) :
    fine_ff808181844230ec018533c077f11bb7 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff808181844230ec018533c077f11bb7 2999999, fine_ff808181844230ec018533c077f11bb7 3000000, fine_ff808181844230ec018533c077f11bb7 30000000, fine_ff808181844230ec018533c077f11bb7 30000001) =
    (false, true, true, false) := by decide

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文
第二十七条　建设单位违反本条例规定，有下列行为之一的，责令改正，并根据情节轻重处以二十万元以上五十万元以下罚款：
（一）违反本条例第十七条规定，施工图设计文件未经审查或者审查未通过擅自施工的；
（二）违反本条例第十八条规定，修改审查合格的施工图设计文件中涉及公共安全、公共利益和工程建设强制性标准的内容，未送原审查单位重新审查的。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff8081819b5e239c019b696811f43a1e := inBand 20000000 50000000
theorem rule_ff8081819b5e239c019b696811f43a1e (fen : Nat) :
    fine_ff8081819b5e239c019b696811f43a1e fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8081819b5e239c019b696811f43a1e 19999999, fine_ff8081819b5e239c019b696811f43a1e 20000000, fine_ff8081819b5e239c019b696811f43a1e 50000000, fine_ff8081819b5e239c019b696811f43a1e 50000001) =
    (false, true, true, false) := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文
第四十七条　违反本条例第十条第五项，未根据工程施工进度告知检测的，责令改正，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081818c24df58018c8f87054e733a := inBand 5000000 10000000
theorem rule_ff8081818c24df58018c8f87054e733a (fen : Nat) :
    fine_ff8081818c24df58018c8f87054e733a fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818c24df58018c8f87054e733a 4999999, fine_ff8081818c24df58018c8f87054e733a 5000000, fine_ff8081818c24df58018c8f87054e733a 10000000, fine_ff8081818c24df58018c8f87054e733a 10000001) =
    (false, true, true, false) := by decide

/- 《广东省建设工程项目使用袋装水泥和现场搅拌混凝土行政许可规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d83e775d
原文
第六条　施工企业申请办理行政许可的，应当向建设工程项目所在地县或者市级人民政府主管机构提出，并提交以下材料：
（一）建设单位和施工企业的申请报告；
（二）施工许可证复印件；
（三）施工企业营业执照、资质证书复印件。
主管机构收到施工企业申请后，应当在五个工作日内作出准予或者不准予行政许可的决定。
期限余量 · 「五个工作日内」
-/
def left_4028abcc6127779301612837d83e775d := remaining .workday 5
theorem rule_4028abcc6127779301612837d83e775d (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612837d83e775d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc6127779301612837d83e775d .workday 4, left_4028abcc6127779301612837d83e775d .workday 5, left_4028abcc6127779301612837d83e775d .workday 6, left_4028abcc6127779301612837d83e775d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文
第十六条　归侨、侨眷申请出境，按照国家有关规定办理。
归侨、侨眷申请人认为有关单位不同意或者不批准其出境不符合国家有关规定，有权向上一级出入境管理机关提出申诉，受理单位应当自收到申诉之日起十个工作日内作出处理和答复。
归侨、侨眷依法申请出境，有关单位不得作出损害其合法权益的规定。在获得前往国家或者地区的入境签证之前，不得辞退、免职；不得令其办理停职、停薪、退学、停学或者腾退住房；不得令其办理退耕、退养；不得自行规定收取保证金、抵押金或者扣压土地权属和房屋产权证书；不得停发或者扣发离休金、退休金、退职金、养老金。
期限余量 · 「自收到申诉之日起十个工作日内」
-/
def left_4028abcc612777930161284fe24c0faf := remaining .workday 10
theorem rule_4028abcc612777930161284fe24c0faf (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284fe24c0faf .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161284fe24c0faf .workday 9, left_4028abcc612777930161284fe24c0faf .workday 10, left_4028abcc612777930161284fe24c0faf .workday 11, left_4028abcc612777930161284fe24c0faf .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文
第二十四条　有服兵役义务的公民拒绝、逃避兵役登记的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府强制其履行兵役义务，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081819dba0be4019dd21d108c6829 := inBand 50000 100000
theorem rule_ff8081819dba0be4019dd21d108c6829 (fen : Nat) :
    fine_ff8081819dba0be4019dd21d108c6829 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819dba0be4019dd21d108c6829 49999, fine_ff8081819dba0be4019dd21d108c6829 50000, fine_ff8081819dba0be4019dd21d108c6829 100000, fine_ff8081819dba0be4019dd21d108c6829 100001) =
    (false, true, true, false) := by decide

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文
第二十七条　快递经营企业应当实行快件寄递全程信息化管理，建立健全用户投诉处理制度，公布联系方式，保证与用户的联络畅通，向用户提供业务咨询、快件查询等服务。
用户对快递服务质量不满意的，可以向快递经营企业投诉；快递经营企业应当自接到投诉之日起七日内予以处理并将处理结果告知用户。
用户对处理结果不满意，或者投诉未得到及时处理的，可以向邮政管理机构提出快递服务质量申诉；邮政管理机构应当及时依法处理，并自接到申诉之日起三十日内作出答复。
邮政管理机构接到投诉、违法行为举报的，应当及时依法处理；对实名举报的，应当将处理结果告知举报人。
期限余量 · 「自接到投诉之日起七日内」
-/
def left_ff8081819dba0be4019dd217590b65d4 := remaining .day 7
theorem rule_ff8081819dba0be4019dd217590b65d4 (used : Nat) :
    (∃ r : Int, left_ff8081819dba0be4019dd217590b65d4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819dba0be4019dd217590b65d4 .day 6, left_ff8081819dba0be4019dd217590b65d4 .day 7, left_ff8081819dba0be4019dd217590b65d4 .day 8, left_ff8081819dba0be4019dd217590b65d4 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文
第三十一条　违反本条例第二十六条第二款规定，向负责监督检查的部门和机构提供虚假材料的，由负责监督检查的部门和机构责令限期改正，给予通报批评；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f1276019299cc0c8f507f := inBand 1000000 5000000
theorem rule_ff808181927f1276019299cc0c8f507f (fen : Nat) :
    fine_ff808181927f1276019299cc0c8f507f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f1276019299cc0c8f507f 999999, fine_ff808181927f1276019299cc0c8f507f 1000000, fine_ff808181927f1276019299cc0c8f507f 5000000, fine_ff808181927f1276019299cc0c8f507f 5000001) =
    (false, true, true, false) := by decide

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文
第二十条　开发经营企业在房屋竣工验收合格后三十日内，应当向县以上不动产登记机构申请不动产登记。
期限余量 · 「三十日内」
-/
def left_ff808081752b7d43017660b8c6b97752 := remaining .day 30
theorem rule_ff808081752b7d43017660b8c6b97752 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d43017660b8c6b97752 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081752b7d43017660b8c6b97752 .day 29, left_ff808081752b7d43017660b8c6b97752 .day 30, left_ff808081752b7d43017660b8c6b97752 .day 31, left_ff808081752b7d43017660b8c6b97752 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文
第三十五条　单位或者个人有下列行为之一的，由县级以上人民政府人力资源社会保障部门责令限期改正，没收违法所得，对单位处一万元以上五万元以下罚款，情节严重的，吊销许可证；对个人处一千元以上一万元以下罚款；造成财政资金、社会保险基金损失的，处损失金额二倍以上五倍以下罚款，由发放机构的同级人民政府人力资源社会保障部门责令退回已发放资金；构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
（一）伪造、变造、买卖职业技能等级证书、专项职业能力证书的；
（二）违反相关标准和规范核发职业技能等级证书、专项职业能力证书的；
（三）在参加或者开展职业技能培训、职业技能等级认定、专项职业能力考核过程中，存在弄虚作假、泄露考试试题、参与或者纵容舞弊等行为的；
（四）未经备案开展职业技能等级认定的；
（五）授权或者委托未取得备案的其他单位或者个人开展职业技能等级认定的；
（六）其他严重违反规定开展职业技能培训、职业技能等级认定、专项职业能力考核的行为。
职业技能等级认定机构存在前款规定行为的，除按照前款规定处罚外，由县级以上人民政府人力资源社会保障部门根据情节轻重，处限制开展职业技能等级认定、终止职业技能等级认定备案；对直接责任人处限制参加职业技能等级认定活动。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f0e7b01931a34839f4454 := inBand 1000000 5000000
theorem rule_ff808181927f0e7b01931a34839f4454 (fen : Nat) :
    fine_ff808181927f0e7b01931a34839f4454 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b01931a34839f4454 999999, fine_ff808181927f0e7b01931a34839f4454 1000000, fine_ff808181927f0e7b01931a34839f4454 5000000, fine_ff808181927f0e7b01931a34839f4454 5000001) =
    (false, true, true, false) := by decide

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文
第十九条　政务服务机构应当依照法律、法规、规章规定受理申请人的申请；法律、法规和规章对政务服务事项受理没有规定的，按照以下规定办理：
（一）政务服务机构可以委托政务服务中心、便民服务中　心、便民服务站接收政务服务申请材料。申请人可以通过线下窗口提交申请材料，也可以通过广东政务服务网等线上渠道提交申请材料。
（二）申请材料可以当场更正或者线上指导更正的，应当允许申请人当场或者线上更正。更正后符合要求的，应当受理。
（三）申请材料不齐全或者不符合办事指南要求的，应当当场或者线上一次性告知申请人需要补正的材料；不能当场告知的，应当在五个工作日内一次性书面告知或者线上告知，逾期不告知的，自收到申请材料之日起即为受理。申请人按照告知内容补正材料且符合要求的，应当受理。
（四）除可以当场办结的政务服务事项外，政务服务机构对受理或者不予受理的政务服务申请，应当出具加盖印章和注明日期的电子凭证或者书面凭证。
（五）涉及两个以上政务服务机构联合办理的政务服务事项，应当明确一个政务服务机构统一受理；政务服务机构通过数据共享能够获得的信息，不得要求申请人另行提供。
期限余量 · 「五个工作日内」
-/
def left_ff8081818c24e05b018c5d27703b1b96 := remaining .workday 5
theorem rule_ff8081818c24e05b018c5d27703b1b96 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018c5d27703b1b96 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818c24e05b018c5d27703b1b96 .workday 4, left_ff8081818c24e05b018c5d27703b1b96 .workday 5, left_ff8081818c24e05b018c5d27703b1b96 .workday 6, left_ff8081818c24e05b018c5d27703b1b96 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文
第三十一条　公共文化设施管理单位有下列行为之一的，由县级以上文化行政主管部门责令限期改正，没收违法所得，违法所得五千元以上的，并处违法所得二倍以上五倍以下的罚款；没有违法所得或者违法所得五千元以下的，可以处一千元以上一万元以下的罚款；对负有责任的主管人员和其他直接人员，依法给予处分：
（一）擅自改变公共文化设施性质、功能、用途的；
（二）违反本条例第二十条规定的。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8080816f21a161016f225a453904d7 := inBand 100000 1000000
theorem rule_ff8080816f21a161016f225a453904d7 (fen : Nat) :
    fine_ff8080816f21a161016f225a453904d7 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816f21a161016f225a453904d7 99999, fine_ff8080816f21a161016f225a453904d7 100000, fine_ff8080816f21a161016f225a453904d7 1000000, fine_ff8080816f21a161016f225a453904d7 1000001) =
    (false, true, true, false) := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第六十一条　违反本条例第四十二条规定，无证经营高风险旅游项目的，由负责许可的部门依法给予警告、责令限期改正、没收违法所得，并处以五千元以上二万元以下罚款；情节严重，拒不改正的，责令停止经营活动；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80808175265dd40175642168d42f92 := inBand 500000 2000000
theorem rule_ff80808175265dd40175642168d42f92 (fen : Nat) :
    fine_ff80808175265dd40175642168d42f92 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80808175265dd40175642168d42f92 499999, fine_ff80808175265dd40175642168d42f92 500000, fine_ff80808175265dd40175642168d42f92 2000000, fine_ff80808175265dd40175642168d42f92 2000001) =
    (false, true, true, false) := by decide

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文
第二十八条　无线电主管部门应当建立健全投诉举报制度，公布投诉举报电话、信箱或者电子邮箱。
无线电主管部门应当在接到投诉举报之日起十日内决定是否受理。对决定受理的，应当及时组织调查，并自受理之日起二十日内向实名投诉举报人反馈处理结果；因情况复杂不能在二十日内反馈处理结果的，经无线电主管部门负责人批准可以延长二十日，并将延长期限的理由告知实名投诉举报人。对不予受理的，应当说明理由。
期限余量 · 「自受理之日起二十日内」
-/
def left_2c90e5b9692e8253016a0a80a76170e7 := remaining .day 20
theorem rule_2c90e5b9692e8253016a0a80a76170e7 (used : Nat) :
    (∃ r : Int, left_2c90e5b9692e8253016a0a80a76170e7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5b9692e8253016a0a80a76170e7 .day 19, left_2c90e5b9692e8253016a0a80a76170e7 .day 20, left_2c90e5b9692e8253016a0a80a76170e7 .day 21, left_2c90e5b9692e8253016a0a80a76170e7 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文
第五十一条　未成年人发现本人或者其他未成年人合法权益受侵害的，可以向其父母或者其他监护人、所在学校、当地城乡基层群众性自治组织反映，或者向有关部门和单位投诉、举报。
学校、城乡基层群众性自治组织、有关部门和单位接到反映、投诉、举报后，应当及时处理，并在五个工作日内给予书面答复，法律法规另有规定的除外。
期限余量 · 「五个工作日内」
-/
def left_4028abcc6127779301612843773f02f4 := remaining .workday 5
theorem rule_4028abcc6127779301612843773f02f4 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612843773f02f4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc6127779301612843773f02f4 .workday 4, left_4028abcc6127779301612843773f02f4 .workday 5, left_4028abcc6127779301612843773f02f4 .workday 6, left_4028abcc6127779301612843773f02f4 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文
第二十七条　机动车所有人对机动车排放检验机构的排气污染定期检测结果有异议的，可以在接到检测结果通知书之日起七个工作日内，向县级以上生态环境主管部门申请复检，逾期未提出异议的，视为承认检测结果。县级以上生态环境主管部门应当自收到复检申请之日起七个工作日内通知申请人另行选定机动车环保检验机构进行复检，申请人应当自接到通知之日起七个工作日内另行选定机动车环保检验机构进行复检。
期限余量 · 「自接到通知之日起七个工作日内」
-/
def left_ff808181842c261c018533f105753c14 := remaining .workday 7
theorem rule_ff808181842c261c018533f105753c14 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c018533f105753c14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181842c261c018533f105753c14 .workday 6, left_ff808181842c261c018533f105753c14 .workday 7, left_ff808181842c261c018533f105753c14 .workday 8, left_ff808181842c261c018533f105753c14 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文
第十三条　村务监督委员会监督村民委员会实施村务公开，并向村民委员会反映涉及村务公开工作的意见和建议，督促村民委员会及时答复并予以改进。
村民对村务公开的内容、时间等有异议的，可以口头或者书面形式向村务监督委员会反映，村务监督委员会应当及时交由村民委员会在十日内予以答复；村务监督委员会发现内容有遗漏或者公开的内容不真实的，应当了解情况，并可以对有关资料进行查阅审核，以书面形式督促村民委员会改正。村民委员会应当自收到村务监督委员会书面意见之日起十日内给予书面答复，确有问题的，予以纠正并重新公布。
村务监督委员会或者村民对村民委员会的答复和纠正结果不满意的，可以书面形式向乡、民族乡、镇人民政府、县级或者不设区的地级市人民政府及其有关主管部门投诉并申请调查处理，有关部门应当自收到申请之日起六十日内调查处理并给予书面答复。
期限余量 · 「自收到村务监督委员会书面意见之日起十日内」
-/
def left_4028abcc612777930161284fcd760f9b := remaining .day 10
theorem rule_4028abcc612777930161284fcd760f9b (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284fcd760f9b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161284fcd760f9b .day 9, left_4028abcc612777930161284fcd760f9b .day 10, left_4028abcc612777930161284fcd760f9b .day 11, left_4028abcc612777930161284fcd760f9b .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第三十七条　村民委员会应当自新一届村民委员会产生之日起十日内完成工作移交。工作移交由村民选举委员会主持，由乡、民族乡、镇人民政府监督。
期限余量 · 「自新一届村民委员会产生之日起十日内」
-/
def left_ff8081819b5e1d61019b695b683c3819 := remaining .day 10
theorem rule_ff8081819b5e1d61019b695b683c3819 (used : Nat) :
    (∃ r : Int, left_ff8081819b5e1d61019b695b683c3819 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819b5e1d61019b695b683c3819 .day 9, left_ff8081819b5e1d61019b695b683c3819 .day 10, left_ff8081819b5e1d61019b695b683c3819 .day 11, left_ff8081819b5e1d61019b695b683c3819 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文
第三十二条　林权争议受理申请公告期限届满之日起十五日内，调处机构应当将提交书面答复和有关证据通知书及申请书副本送达被申请人。被申请人应当自收到通知之日起三十日内，向调处机构提交书面答复和有关证明材料，以及用于归档的经签字、盖章或者按指印的复印件。被申请人可以提出反请求。
被申请人逾期未提交书面答复和有关证明材料，不配合调处的，不影响调处机构正常调处。
期限余量 · 「自收到通知之日起三十日内」
-/
def left_ff8081818d6d9371018d73256c4111dd := remaining .day 30
theorem rule_ff8081818d6d9371018d73256c4111dd (used : Nat) :
    (∃ r : Int, left_ff8081818d6d9371018d73256c4111dd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d6d9371018d73256c4111dd .day 29, left_ff8081818d6d9371018d73256c4111dd .day 30, left_ff8081818d6d9371018d73256c4111dd .day 31, left_ff8081818d6d9371018d73256c4111dd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文
第二十条　实施查封、扣押的，必须经县级以上监督管理部门负责人批准，对被查封、扣押的商品需要检测的，应当自查封、扣押之日起七日内送检测。
未经实施查封的监督管理部门批准，任何单位和个人不得擅自启封、转移、使用、改动、销毁、销售被查封的物品。
期限余量 · 「自查封、扣押之日起七日内」
-/
def left_ff8081818c24df58018c5d2c313032d2 := remaining .day 7
theorem rule_ff8081818c24df58018c5d2c313032d2 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018c5d2c313032d2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818c24df58018c5d2c313032d2 .day 6, left_ff8081818c24df58018c5d2c313032d2 .day 7, left_ff8081818c24df58018c5d2c313032d2 .day 8, left_ff8081818c24df58018c5d2c313032d2 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文
第十八条　省人民政府标准化行政主管部门应当自地方标准批准发布之日起六十日内，向国务院标准化行政主管部门备案。
地级以上市人民政府标准化行政主管部门组织制定的地方标准，应当自发布之日起四十日内报省人民政府标准化行政主管部门，并由省人民政府标准化行政主管部门向国务院标准化行政主管部门备案。
备案材料包括标准发布公告、标准文本及编制说明。
期限余量 · 「自发布之日起四十日内」
-/
def left_ff808081736bb19d017409d5239250b2 := remaining .day 40
theorem rule_ff808081736bb19d017409d5239250b2 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d017409d5239250b2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (left_ff808081736bb19d017409d5239250b2 .day 39, left_ff808081736bb19d017409d5239250b2 .day 40, left_ff808081736bb19d017409d5239250b2 .day 41, left_ff808081736bb19d017409d5239250b2 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文
第三十九条　有《中华人民共和国档案法》第二十四条第一款所列行为之一的，由县级以上档案行政管理部门、有关主管部门对直接负责的主管人员或者其他直接责任人员依法给予处分；有违法所得的，没收违法所得；造成损失的，责令赔偿损失；构成犯罪的，依法追究刑事责任。该条规定可并处罚款的，根据档案的价值、数量、毁损程度按照以下规定罚款：
（一）所涉及的档案保存期为十年的,
对直接责任人员并处五百元以上二千元以下的罚款；对单位并处一万元以上三万元以下的罚款;
（二）所涉及的档案保存期为三十年的，对直接责任人员并处一千元以上三千元以下的罚款；对单位并处三万元以上五万元以下的罚款；
（三）所涉及的档案属于永久保存的，对直接责任人员并处二千元以上五千元以下的罚款；对单位并处五万元以上十万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161284e29fa0cdb := inBand 1000000 3000000
theorem rule_4028abcc612777930161284e29fa0cdb (fen : Nat) :
    fine_4028abcc612777930161284e29fa0cdb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161284e29fa0cdb 999999, fine_4028abcc612777930161284e29fa0cdb 1000000, fine_4028abcc612777930161284e29fa0cdb 3000000, fine_4028abcc612777930161284e29fa0cdb 3000001) =
    (false, true, true, false) := by decide

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文
第四十六条　因扑救森林火灾、防洪抢险、重大林业有害生物灾害紧急处置等紧急情况需要采伐林地上林木的，可以根据有关规定或者应急处置方案先行采伐。组织采伐的单位或者部门应当自紧急情况结束之日起三十日内，将采伐林地上林木的情况报县级以上人民政府林业主管部门备案。
期限余量 · 「自紧急情况结束之日起三十日内」
-/
def left_ff808181889567210188c1f333ec3439 := remaining .day 30
theorem rule_ff808181889567210188c1f333ec3439 (used : Nat) :
    (∃ r : Int, left_ff808181889567210188c1f333ec3439 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181889567210188c1f333ec3439 .day 29, left_ff808181889567210188c1f333ec3439 .day 30, left_ff808181889567210188c1f333ec3439 .day 31, left_ff808181889567210188c1f333ec3439 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文
第二十六条　用火单位或者个人应当向县级人民政府或者其委托的林业主管部门、乡镇人民政府、街道办事处提出野外用火申请。
申请野外用火的，按照下列程序办理：
（一）向审批单位提交包括用火目的、地点、面积以及防火安全措施等内容的书面用火申请，身份证明，林地、林木权属证明或者权利人同意用火的书面意见，以及用火范围图。
（二）审批单位收到申请后，对材料齐全的，应当予以受理，并指派两名以上工作人员现场查验防火安全措施。
（三）审批单位应当自受理申请之日起十个工作日内作出决定，对不予批准的，应当说明理由。
经批准野外用火的，用火单位或者个人应当指定专人负责，事先开设防火隔离带，组织扑救人员，在三级以下森林火险和二级风以下天气条件用火；用火结束后，应当检查清理火场，确保火种彻底熄灭，严防失火。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff8081817ca258e9017ca70bfdb90f7a := remaining .workday 10
theorem rule_ff8081817ca258e9017ca70bfdb90f7a (used : Nat) :
    (∃ r : Int, left_ff8081817ca258e9017ca70bfdb90f7a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817ca258e9017ca70bfdb90f7a .workday 9, left_ff8081817ca258e9017ca70bfdb90f7a .workday 10, left_ff8081817ca258e9017ca70bfdb90f7a .workday 11, left_ff8081817ca258e9017ca70bfdb90f7a .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文
第九条　民用核设施营运单位取得国务院核安全监督管理部门对民用核设施选址、建造、运行或者退役的许可后，应当在三十日内向省人民政府核应急管理部门报送安全分析报告。
期限余量 · 「三十日内」
-/
def left_ff8081819150415e0191550f4b5a0a92 := remaining .day 30
theorem rule_ff8081819150415e0191550f4b5a0a92 (used : Nat) :
    (∃ r : Int, left_ff8081819150415e0191550f4b5a0a92 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819150415e0191550f4b5a0a92 .day 29, left_ff8081819150415e0191550f4b5a0a92 .day 30, left_ff8081819150415e0191550f4b5a0a92 .day 31, left_ff8081819150415e0191550f4b5a0a92 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第十八条　气瓶充装单位发现存在第十七条第四项、第五项情形的气瓶，应当自发现之日起三十日内送交气瓶检验机构进行检验或者报废处理。
车用气瓶充装单位发现存在第十七条第四项、第五项、情形的气瓶，应当要求车用气瓶使用人及时送交气瓶检验机构进行检验或者报废处理。
期限余量 · 「自发现之日起三十日内」
-/
def left_ff8080816eb1afb8016ec4b00127236d := remaining .day 30
theorem rule_ff8080816eb1afb8016ec4b00127236d (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec4b00127236d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ec4b00127236d .day 29, left_ff8080816eb1afb8016ec4b00127236d .day 30, left_ff8080816eb1afb8016ec4b00127236d .day 31, left_ff8080816eb1afb8016ec4b00127236d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文
第四十七条　违反本条例第二十九条、第三十条规定，未建立进货查验记录制度、销售记录制度的，未保存或者提供销售凭证的，由县级以上人民政府市场监督管理部门责令改正，并给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec4bd27202430 := inBand 500000 5000000
theorem rule_ff8080816eb1afb8016ec4bd27202430 (fen : Nat) :
    fine_ff8080816eb1afb8016ec4bd27202430 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec4bd27202430 499999, fine_ff8080816eb1afb8016ec4bd27202430 500000, fine_ff8080816eb1afb8016ec4bd27202430 5000000, fine_ff8080816eb1afb8016ec4bd27202430 5000001) =
    (false, true, true, false) := by decide

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文
第三十二条　违反本条例第二十一条、第二十二条第一、二项、第二十七条、第二十八条的规定，未经水行政主管部门批准或者同意，擅自在水利工程管理范围和保护范围内修建工程设施、从事生产经营活动或者兴建可能污染水库水体的生产经营设施的，责令其停止违法行为，限期拆除违法建筑物或者工程设施，可处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808081752b7d4301766aba19407eea := inBand 1000000 10000000
theorem rule_ff808081752b7d4301766aba19407eea (fen : Nat) :
    fine_ff808081752b7d4301766aba19407eea fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808081752b7d4301766aba19407eea 999999, fine_ff808081752b7d4301766aba19407eea 1000000, fine_ff808081752b7d4301766aba19407eea 10000000, fine_ff808081752b7d4301766aba19407eea 10000001) =
    (false, true, true, false) := by decide

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文
第四十一条　违反本条例第二十七条规定，擅自占用、损坏水土保持设施的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127dea92f1d71 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127dea92f1d71 (fen : Nat) :
    fine_4028abcc61277793016127dea92f1d71 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127dea92f1d71 999999, fine_4028abcc61277793016127dea92f1d71 1000000, fine_4028abcc61277793016127dea92f1d71 5000000, fine_4028abcc61277793016127dea92f1d71 5000001) =
    (false, true, true, false) := by decide

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文
第三十二条　违反本条例第八条规定，不设立专用水文测站或者不配备水文监测设施的，由县级以上人民政府水行政主管部门责令限期设立；逾期不设立的，可以处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc6127779301612851baff1175 := inBand 1000000 5000000
theorem rule_4028abcc6127779301612851baff1175 (fen : Nat) :
    fine_4028abcc6127779301612851baff1175 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612851baff1175 999999, fine_4028abcc6127779301612851baff1175 1000000, fine_4028abcc6127779301612851baff1175 5000000, fine_4028abcc6127779301612851baff1175 5000001) =
    (false, true, true, false) := by decide

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文
第六十一条　违反本条例第四十一条第二款规定，拆除、覆盖、擅自移动饮用水水源保护区地理界标、警示标志、隔离防护设施或者监控设备的，由饮用水水源保护区所在地生态环境主管部门责令改正，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff808181a1cf000801a210ab6a8d3b46 := inBand 200000 1000000
theorem rule_ff808181a1cf000801a210ab6a8d3b46 (fen : Nat) :
    fine_ff808181a1cf000801a210ab6a8d3b46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181a1cf000801a210ab6a8d3b46 199999, fine_ff808181a1cf000801a210ab6a8d3b46 200000, fine_ff808181a1cf000801a210ab6a8d3b46 1000000, fine_ff808181a1cf000801a210ab6a8d3b46 1000001) =
    (false, true, true, false) := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文
第二十七条　违反本条例第十四条第二款规定的，责令其停止使用，可以处一万元以上五万元以下罚款；造成重大安全事故，构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec4a8f20222ed := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016ec4a8f20222ed (fen : Nat) :
    fine_ff8080816eb1afb8016ec4a8f20222ed fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec4a8f20222ed 999999, fine_ff8080816eb1afb8016ec4a8f20222ed 1000000, fine_ff8080816eb1afb8016ec4a8f20222ed 5000000, fine_ff8080816eb1afb8016ec4a8f20222ed 5000001) =
    (false, true, true, false) := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文
第四十五条　违反本条例第二十条规定，擅自填堵、缩减原有河道沟叉、湖塘洼淀，设置水闸、覆盖河道的，由县级以上人民政府水行政主管部门责令限期改正或者采取其他补救措施，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080816f135f46016f2146878e18e8 := inBand 1000000 10000000
theorem rule_ff8080816f135f46016f2146878e18e8 (fen : Nat) :
    fine_ff8080816f135f46016f2146878e18e8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816f135f46016f2146878e18e8 999999, fine_ff8080816f135f46016f2146878e18e8 1000000, fine_ff8080816f135f46016f2146878e18e8 10000000, fine_ff8080816f135f46016f2146878e18e8 10000001) =
    (false, true, true, false) := by decide

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文
第五十条　对依法扣押但难以查明当事人的非法采砂作业工具、违法运输工具和违法停泊的采砂船舶，县级以上人民政府水行政主管部门应当发布公告，通知当事人自公告之日起六十日内接受处理；当事人在公告后六个月内不接受处理的，水行政主管部门可依法拍卖，拍卖所得款项扣除保管、处理物品等必要支出费用后上缴同级财政。
期限余量 · 「自公告之日起六十日内」
-/
def left_ff8081818c24e05b018c81208f18581d := remaining .day 60
theorem rule_ff8081818c24e05b018c81208f18581d (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018c81208f18581d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818c24e05b018c81208f18581d .day 59, left_ff8081818c24e05b018c81208f18581d .day 60, left_ff8081818c24e05b018c81208f18581d .day 61, left_ff8081818c24e05b018c81208f18581d .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第二十九条　法律援助机构应当自收到法律援助申请材料之日起七日内进行审查。对免予核查经济困难状况和不受经济困难条件限制的法律援助申请，法律援助机构应当自收到申请材料之日起五日内进行审查。
申请人提供补充材料、作出说明和法律援助机构请求异地法律援助机构协作核查的时间，不计入审查决定期限。
期限余量 · 「自收到法律援助申请材料之日起七日内」
-/
def left_ff8081818f19d612018f7a23b72a74f7 := remaining .day 7
theorem rule_ff8081818f19d612018f7a23b72a74f7 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f7a23b72a74f7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081818f19d612018f7a23b72a74f7 .day 6, left_ff8081818f19d612018f7a23b72a74f7 .day 7, left_ff8081818f19d612018f7a23b72a74f7 .day 8, left_ff8081818f19d612018f7a23b72a74f7 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文
第十八条　流动人口按照规定申领或者补领、换领居住证，公安派出所或者乡镇、街道承担流动人口服务管理工作的机构应当自受理之日起十个工作日内予以发放。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_ff8080816f21a161016f224028cc0312 := remaining .workday 10
theorem rule_ff8080816f21a161016f224028cc0312 (used : Nat) :
    (∃ r : Int, left_ff8080816f21a161016f224028cc0312 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8080816f21a161016f224028cc0312 .workday 9, left_ff8080816f21a161016f224028cc0312 .workday 10, left_ff8080816f21a161016f224028cc0312 .workday 11, left_ff8080816f21a161016f224028cc0312 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文
第四十五条　违反本条例规定，有下列行为之一的，责令停止违法行为，并处三千元以上一万元以下的罚款：
（一）未经测绘行政主管部门审核或者审定，擅自编制、印刷、出版、展示、登载和销售地图或者附有地图的各类产品的；
（二）未按照规定将地图样图或者样品报送备案的。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def fine_4028abcc6127779301612842236201a6 := inBand 300000 1000000
theorem rule_4028abcc6127779301612842236201a6 (fen : Nat) :
    fine_4028abcc6127779301612842236201a6 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612842236201a6 299999, fine_4028abcc6127779301612842236201a6 300000, fine_4028abcc6127779301612842236201a6 1000000, fine_4028abcc6127779301612842236201a6 1000001) =
    (false, true, true, false) := by decide

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文
第八条　编制和修改的海洋功能区划，应当自批准之日起三十日内向社会公布，但涉及国家秘密的部分除外。
单位或者个人要求查阅海洋功能区划的，县级以上人民政府海洋行政主管部门应当提供便利。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8081817ca258e9017ca6fa12540ed1 := remaining .day 30
theorem rule_ff8081817ca258e9017ca6fa12540ed1 (used : Nat) :
    (∃ r : Int, left_ff8081817ca258e9017ca6fa12540ed1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817ca258e9017ca6fa12540ed1 .day 29, left_ff8081817ca258e9017ca6fa12540ed1 .day 30, left_ff8081817ca258e9017ca6fa12540ed1 .day 31, left_ff8081817ca258e9017ca6fa12540ed1 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文
第十七条　从事水产苗种生产的单位和个人必须向生产所在地县级以上人民政府渔业行政主管部门提出申请，经批准后方可从事生产。但是，渔业生产者自育、自用水产苗种的除外。渔业行政主管部门必须在收到申请后三十日内作出许可或者不予许可的决定。对不予许可的，必须书面说明理由。\
水产苗种生产许可证实行分级分类审批制度，具体办法由省人民政府渔业行政主管部门制定。
期限余量 · 「三十日内」
-/
def left_ff8080816eb1afb8016ec4bfdd5a245a := remaining .day 30
theorem rule_ff8080816eb1afb8016ec4bfdd5a245a (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec4bfdd5a245a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ec4bfdd5a245a .day 29, left_ff8080816eb1afb8016ec4bfdd5a245a .day 30, left_ff8080816eb1afb8016ec4bfdd5a245a .day 31, left_ff8080816eb1afb8016ec4bfdd5a245a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文
第三十八条　违反本条例第十条规定，擅自改变渔港的性质和功能的，由省人民政府渔业主管部门责令限期改正，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff80808175265dd40175643b8fe43044 := inBand 5000000 10000000
theorem rule_ff80808175265dd40175643b8fe43044 (fen : Nat) :
    fine_ff80808175265dd40175643b8fe43044 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff80808175265dd40175643b8fe43044 4999999, fine_ff80808175265dd40175643b8fe43044 5000000, fine_ff80808175265dd40175643b8fe43044 10000000, fine_ff80808175265dd40175643b8fe43044 10000001) =
    (false, true, true, false) := by decide

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文
第十六条　港口行政管理部门应当自收到书面申请之日起三十日内依法作出许可或者不予许可的决定。予以许可的，颁发港口经营许可证；不予许可的，应当书面通知申请人并告知理由。
期限余量 · 「自收到书面申请之日起三十日内」
-/
def left_4028abcc612777930161288d3a8d439f := remaining .day 30
theorem rule_4028abcc612777930161288d3a8d439f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288d3a8d439f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161288d3a8d439f .day 29, left_4028abcc612777930161288d3a8d439f .day 30, left_4028abcc612777930161288d3a8d439f .day 31, left_4028abcc612777930161288d3a8d439f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第二十条　燃气经营者应当在批准的经营区域内按照合同的约定提供供气服务。
需要使用管道燃气的用户，可以要求当地管道燃气经营者供气。管道燃气经营者应当检查用户燃气使用场所的安全条件。对具备条件的用户，管道燃气经营者应当自完成管道安装并办理开户手续之日起三日内供气。对不具备条件的用户，管道燃气经营者应当自收到使用申请之日起七日内予以答复并说明理由。
期限余量 · 「自完成管道安装并办理开户手续之日起三日内」
-/
def left_ff8081818b288414018b37a417571de2 := remaining .day 3
theorem rule_ff8081818b288414018b37a417571de2 (used : Nat) :
    (∃ r : Int, left_ff8081818b288414018b37a417571de2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081818b288414018b37a417571de2 .day 2, left_ff8081818b288414018b37a417571de2 .day 3, left_ff8081818b288414018b37a417571de2 .day 4, left_ff8081818b288414018b37a417571de2 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文
第六十六条　个人违反本条例第二十二条规定的，由县级以上负责城市市容环境卫生工作的主管部门或者政府指定的主管部门责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_2c90e5bb65c68cfd0167f8acdd9f6682 := inBand 10000 50000
theorem rule_2c90e5bb65c68cfd0167f8acdd9f6682 (fen : Nat) :
    fine_2c90e5bb65c68cfd0167f8acdd9f6682 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167f8acdd9f6682 9999, fine_2c90e5bb65c68cfd0167f8acdd9f6682 10000, fine_2c90e5bb65c68cfd0167f8acdd9f6682 50000, fine_2c90e5bb65c68cfd0167f8acdd9f6682 50001) =
    (false, true, true, false) := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第五十七条　业主转让或者出租物业时，应当将管理规约内容、物业服务费用标准等事项告知受让人或者承租人，并自物业转让合同或者租赁合同签订之日起十五日内，将物业转让或者出租情况告知业主委员会和物业服务企业。
期限余量 · 「自物业转让合同或者租赁合同签订之日起十五日内」
-/
def left_ff8081818c24e05b018c5d2c34971bef := remaining .day 15
theorem rule_ff8081818c24e05b018c5d2c34971bef (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018c5d2c34971bef .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24e05b018c5d2c34971bef .day 14, left_ff8081818c24e05b018c5d2c34971bef .day 15, left_ff8081818c24e05b018c5d2c34971bef .day 16, left_ff8081818c24e05b018c5d2c34971bef .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文
第三十七条　检验机构应当自收到检验申请之日起五日内与申请人约定检验时间，并在规定或者约定时限内完成检验工作，检验完成后应当在二十日内将检验结果告知申请人和负责登记的特种设备安全监督管理部门，并及时将检验报告送达申请人。
期限余量 · 「自收到检验申请之日起五日内」
-/
def left_4028abcc61277793016127d17a7a111b := remaining .day 5
theorem rule_4028abcc61277793016127d17a7a111b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d17a7a111b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127d17a7a111b .day 4, left_4028abcc61277793016127d17a7a111b .day 5, left_4028abcc61277793016127d17a7a111b .day 6, left_4028abcc61277793016127d17a7a111b .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文
第七条　企业事业单位和其他生产经营者委托污染物集中处理单位处理污染物的，应当签订协议，明确双方权利、义务及污染防治责任。
污染物集中处理单位应当保障污染物集中处理设施正常运行，并建立事故应急制度；需要停止污染物集中处理设施运行的，应当提前三个月向生态环境主管部门申请并取得同意，并通知委托其进行污染物集中处理的企业事业单位和其他生产经营者。生态环境主管部门应当自接到申请之日起三十日内作出决定。
污染物集中处理单位应当定期向当地生态环境主管部门报告企业事业单位和其他生产经营者交付处理的污染物的种类、数量、浓度等信息并向社会公布；发现企业事业单位和其他生产经营者交付处理的污染物的种类、数量、浓度发生重大变化，应当立即报告当地生态环境主管部门。生态环境主管部门接到报告后应当进行调查；发现有违法行为的，应当依法查处。
期限余量 · 「自接到申请之日起三十日内」
-/
def left_ff808181a1cf065401a210958ccf05c0 := remaining .day 30
theorem rule_ff808181a1cf065401a210958ccf05c0 (used : Nat) :
    (∃ r : Int, left_ff808181a1cf065401a210958ccf05c0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181a1cf065401a210958ccf05c0 .day 29, left_ff808181a1cf065401a210958ccf05c0 .day 30, left_ff808181a1cf065401a210958ccf05c0 .day 31, left_ff808181a1cf065401a210958ccf05c0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第十七条　变更在用电梯维护保养单位的，电梯使用管理人应当自变更之日起三十日内，凭合同原件等相关证明到电梯检验机构变更电梯检验标志相关内容，检验机构应当及时出具新的检验标志。
电梯检验机构应当自出具新的检验标志之日起五日内，向负责登记的特种设备安全监督管理部门提交更新后的电梯维护保养单位信息。
期限余量 · 「自出具新的检验标志之日起五日内」
-/
def left_4028abcc61277793016127e3ad3a22b9 := remaining .day 5
theorem rule_4028abcc61277793016127e3ad3a22b9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e3ad3a22b9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127e3ad3a22b9 .day 4, left_4028abcc61277793016127e3ad3a22b9 .day 5, left_4028abcc61277793016127e3ad3a22b9 .day 6, left_4028abcc61277793016127e3ad3a22b9 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文
第三十三条　对暂扣的盐产品或者其他物品应当在七日内作出处理决定。
期限余量 · 「七日内」
-/
def left_4028abcc612777930161285727161677 := remaining .day 7
theorem rule_4028abcc612777930161285727161677 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285727161677 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161285727161677 .day 6, left_4028abcc612777930161285727161677 .day 7, left_4028abcc612777930161285727161677 .day 8, left_4028abcc612777930161285727161677 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文
第六十八条　被监督单位和个人有下列行为之一的，由负责社会保险基金监督的行政部门予以制止，责令其限期改正；县级以上人民政府有关部门、机构及其工作人员有下列行为的，对直接负责的主管人员和其他直接责任人员依法给予处分；用人单位、社会保险服务机构、承办社会保险业务的商业保险机构等单位和个人有第一项、第二项、第三项行为之一的，由社会保险行政部门处二千元以上二万元以下的罚款：
（一）拒绝、阻挠监督人员进行监督检查的；
（二）
拒绝或者无正当理由拖延提供与监督事项有关的资料，或者转移、隐匿、损毁被封存资料的；
（三）
不按要求报送书面材料或者作出说明，隐瞒事实真相，出具伪证或者隐匿、毁灭证据的；
（四）转移、隐匿社会保险基金资产的；
（五）不按要求整改或者在整改过程中弄虚作假的；
（六）报复、陷害监督人员，阻挠、压制或者打击报复举报人、投诉人的；
（七）其他妨碍社会保险基金监督的行为。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_4028abcc612777930161284c46b30b12 := inBand 200000 2000000
theorem rule_4028abcc612777930161284c46b30b12 (fen : Nat) :
    fine_4028abcc612777930161284c46b30b12 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc612777930161284c46b30b12 199999, fine_4028abcc612777930161284c46b30b12 200000, fine_4028abcc612777930161284c46b30b12 2000000, fine_4028abcc612777930161284c46b30b12 2000001) =
    (false, true, true, false) := by decide

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文
第十九条　单位和个人有下列情形之一，由县级以上人民政府人力资源社会保障部门责令限期改正，情节严重的，处一千元以上一万元以下罚款；构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任：
（一）出租、出借、买卖社会保障卡的；
（二）冒领、冒用、盗用、骗取、截留、非法扣押他人社会保障卡的；
（三）伪造、变造社会保障卡，或者买卖、使用伪造、变造的社会保障卡的。
县级以上人民政府人力资源社会保障部门按照规定将前款有关处罚信息归集至公共信用信息平台，由有关部门依法实施失信惩戒。
法律、法规对骗取社会保险待遇、财政资金等另有规定的，从其规定。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181927f1276019299c95acd5069 := inBand 100000 1000000
theorem rule_ff808181927f1276019299c95acd5069 (fen : Nat) :
    fine_ff808181927f1276019299c95acd5069 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f1276019299c95acd5069 99999, fine_ff808181927f1276019299c95acd5069 100000, fine_ff808181927f1276019299c95acd5069 1000000, fine_ff808181927f1276019299c95acd5069 1000001) =
    (false, true, true, false) := by decide

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文
第四十六条　信用主体向国家机关以及法律、法规授权的具有管理公共事务职能的组织等公共信用信息提供单位提出异议的，按照国家和省的规定处理。 {#第四十六条-信用主体向国家机关以及法律法规授权的具有管理公共事务职能的组织等公共信用信息提供单位提出异议的按照国家和省的规定处理 .unnumbered}
信用主体向承担公共信用服务的机构提出异议的，承担公共信用服务的机构应当自收到申请之日起一个工作日内作出异议标注，并按照下列规定进行处理： {#信用主体向承担公共信用服务的机构提出异议的承担公共信用服务的机构应当自收到申请之日起一个工作日内作出异议标注并按照下列规定进行处理 .unnumbered}
（一）属于承担公共信用服务的机构更正范围的，应当自收到申请之日起三个工作日内更正或者取消异议标注，并将处理结果告知异议提出人。
（二）属于公共信用信息提供单位更正范围的，承担公共信用服务的机构应当自收到申请之日起二个工作日内转交公共信用信息提供单位办理；公共信用信息提供单位应当自收到转交的异议申请之日起三个工作日内作出是否更正的决定，并告知承担公共信用服务的机构；承担公共信用服务的机构应当自收到公共信用信息提供单位决定之日起二个工作日内更正或者取消异议标注，并将处理结果告知异议提出人。
已共享到其他系统、网站的公共信用信息，按照前款规定进行更正后，有关单位应当自收到更正信息之日起三个工作日内进行处理。
异议处理需要进行检验、检测、检疫、鉴定或者专家评审的，所需时间不计入异议申请办理时间。
信用主体对异议处理结果不服的，可以向上一级行政机关提出复核。
期限余量 · 「自收到公共信用信息提供单位决定之日起二个工作日内」
-/
def left_ff80808177e75f880178c502d04a772d := remaining .workday 2
theorem rule_ff80808177e75f880178c502d04a772d (used : Nat) :
    (∃ r : Int, left_ff80808177e75f880178c502d04a772d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff80808177e75f880178c502d04a772d .workday 1, left_ff80808177e75f880178c502d04a772d .workday 2, left_ff80808177e75f880178c502d04a772d .workday 3, left_ff80808177e75f880178c502d04a772d .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文
第二十二条　单位在取得营业执照或获准成立后的三十日内，必须向社会保险经办机构办理养老保险申报手续；单位变更、终止或人员增减、变动时，必须在十五日内向社会保险经办机构办理变更、终结养老保险关系手续。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612841dd9a015f := remaining .day 30
theorem rule_4028abcc6127779301612841dd9a015f (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612841dd9a015f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612841dd9a015f .day 29, left_4028abcc6127779301612841dd9a015f .day 30, left_4028abcc6127779301612841dd9a015f .day 31, left_4028abcc6127779301612841dd9a015f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文
第二十条　保险机构应当依法及时查勘受灾情况，会同被保险人核算损失。
保险机构收到被保险人的赔偿或者给付保险金的请求后，应当及时作出核定；对属于保险责任的，在与被保险人达成赔偿或者给付保险金的协议后十日内，履行赔偿或者给付保险金义务。
被保险人因灾害急需医疗、生活资金或者农作物严重受损、农房损毁的，可以向保险机构申请在保险金额内先予支付部分保险金。保险机构可以根据查勘和核算损失情况先予支付。
期限余量 · 「十日内」
-/
def left_ff8080816f21a161016f224b796403b1 := remaining .day 10
theorem rule_ff8080816f21a161016f224b796403b1 (used : Nat) :
    (∃ r : Int, left_ff8080816f21a161016f224b796403b1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816f21a161016f224b796403b1 .day 9, left_ff8080816f21a161016f224b796403b1 .day 10, left_ff8080816f21a161016f224b796403b1 .day 11, left_ff8080816f21a161016f224b796403b1 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文
第十九条　县级人民政府民政部门应当将获得最低生活保障的家庭，通过政务公开栏、村（居）务公开栏、社区公开栏以及乡镇人民政府、街道办事处公共服务大厅、网络平台等予以公布。公布内容包括申请人姓名、家庭人数、保障金额等。
公布后有异议的，县级人民政府民政部门应当自接到异议之日起十个工作日内组织调查核实，并将调查结果予以公布。
期限余量 · 「自接到异议之日起十个工作日内」
-/
def left_ff80808175265dd40175643832ae301d := remaining .workday 10
theorem rule_ff80808175265dd40175643832ae301d (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40175643832ae301d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80808175265dd40175643832ae301d .workday 9, left_ff80808175265dd40175643832ae301d .workday 10, left_ff80808175265dd40175643832ae301d .workday 11, left_ff80808175265dd40175643832ae301d .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文
第三十条　利用财政性资金设立的高等学校、科研机构等单位的职务科技成果，除涉及国家秘密、国家安全外，由单位自主管理、自主处置，自主决定是否进行资产评估，不需报主管部门、财政部门审批或者备案，不纳入国有资产保值增值管理考核范围。
利用财政性资金设立的高等学校、科研机构等单位通过科技成果作价投资形成的国有股权，由单位自主管理，经评估后可以自主处置；已经履行勤勉尽责义务仍发生投资亏损的，经单位审核并报主管部门备案后，不纳入国有资产保值增值考核范围，免责办理亏损资产核销手续。
前款规定的国有股权由主管部门办理产权登记，未及时办理的，可以补办。主管部门应当简化登记程序和申报材料，在受理产权登记申请后三十个工作日内核发国有资产产权登记证明。
期限余量 · 「三十个工作日内」
-/
def left_ff808181915044450191550c2c2207ff := remaining .workday 30
theorem rule_ff808181915044450191550c2c2207ff (used : Nat) :
    (∃ r : Int, left_ff808181915044450191550c2c2207ff .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff808181915044450191550c2c2207ff .workday 29, left_ff808181915044450191550c2c2207ff .workday 30, left_ff808181915044450191550c2c2207ff .workday 31, left_ff808181915044450191550c2c2207ff .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文
第十一条　出租人应当自租赁关系设立、租赁房屋治安信息发生变化之日起三个工作日内报送租赁房屋治安信息；通过房地产经纪机构出租房屋的，由房地产经纪机构报送；通过电子商务平台或者委托代理人出租房屋的，可以在委托合同中约定由电子商务平台或者委托代理人报送租赁房屋治安信息。出租人也可以委托承租人报送租赁房屋治安信息。
以小时、日计算租期出租房屋的，应当即时报送租赁房屋治安信息。
报送租赁房屋治安信息，可以通过租赁房屋治安管理信息系统线上办理，也可以到房屋所在地公安派出所或者租赁房屋服务管理机构办理。
期限余量 · 「自租赁关系设立、租赁房屋治安信息发生变化之日起三个工作日内」
-/
def left_ff80818199e72c4f019a48e080a071ec := remaining .workday 3
theorem rule_ff80818199e72c4f019a48e080a071ec (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a48e080a071ec .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80818199e72c4f019a48e080a071ec .workday 2, left_ff80818199e72c4f019a48e080a071ec .workday 3, left_ff80818199e72c4f019a48e080a071ec .workday 4, left_ff80818199e72c4f019a48e080a071ec .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文
第六十二条　有关单位有下列情形之一，由所在地履行统一领导职责的人民政府应急管理、卫生健康、自然资源、住房城乡建设、交通运输、生态环境等业务主管部门按照职责分工，责令停产停业，暂扣或者吊销许可证件，并处五万元以上二十万元以下的罚款；情节特别严重的，并处二十万元以上一百万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）未按照规定采取预防措施，导致发生较大以上突发事件的；
（二）未及时消除已发现的可能引发突发事件的隐患，导致发生较大以上突发事件的；
（三）未做好应急物资储备和应急设备、设施日常维护、检测工作，导致发生较大以上突发事件或者突发事件危害扩大的；
（四）突发事件发生后，不及时组织开展应急救援工作，造成严重后果的。
其他法规对前款行为规定了处罚的，依照较重的规定处罚。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def fine_ff8081819b5e1d61019b695612dd37c4 := inBand 20000000 100000000
theorem rule_ff8081819b5e1d61019b695612dd37c4 (fen : Nat) :
    fine_ff8081819b5e1d61019b695612dd37c4 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (fine_ff8081819b5e1d61019b695612dd37c4 19999999, fine_ff8081819b5e1d61019b695612dd37c4 20000000, fine_ff8081819b5e1d61019b695612dd37c4 100000000, fine_ff8081819b5e1d61019b695612dd37c4 100000001) =
    (false, true, true, false) := by decide

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文
第九条　省人民政府药品监督管理部门、卫生健康主管部门按照国家有关规定对急需港澳药械进口使用申请进行审核。
指定医疗机构申请进口使用急需港澳药械目录内药品、医疗器械的，省人民政府卫生健康主管部门应当自受理之日起五个工作日内出具审核意见，省人民政府药品监督管理部门应当根据审核意见在五个工作日内对符合要求的核发批件。
指定医疗机构申请进口使用急需港澳药械目录外药品、医疗器械的，省人民政府卫生健康主管部门应当自受理之日起十个工作日内出具审核意见，省人民政府药品监督管理部门应当根据审核意见在十个工作日内对符合要求的核发批件，并及时纳入急需港澳药械目录管理。专家评审时间不计入上述时限。
省人民政府药品监督管理部门、卫生健康主管部门应当采取线上受理、并联审核等方式简化审核流程、压缩审核时限，对非首次进口使用急需港澳药械的申请可以按照有关规定简化审核手续。
省人民政府药品监督管理部门应当定期汇总已核发批件，并及时向社会公布批件上的急需港澳药械产品名称、进口使用指定医疗机构等信息。
期限余量 · 「自受理之日起五个工作日内」
-/
def left_ff8081819150444501915504f49807ab := remaining .workday 5
theorem rule_ff8081819150444501915504f49807ab (used : Nat) :
    (∃ r : Int, left_ff8081819150444501915504f49807ab .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819150444501915504f49807ab .workday 4, left_ff8081819150444501915504f49807ab .workday 5, left_ff8081819150444501915504f49807ab .workday 6, left_ff8081819150444501915504f49807ab .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文
第三十条　捐赠人有权向红十字会查询、复制其所捐赠财产管理、使用的有关资料，并提出意见和建议；红十字会应当在收到捐赠人要求之日起二十个工作日内如实提供有关资料。
红十字会违反募捐方案、捐赠人意愿或者捐赠协议的约定，滥用捐赠财产的，捐赠人有权要求其改正；拒不改正的，捐赠人可以向人民政府民政部门投诉、举报或者向人民法院提起诉讼。
捐赠人与红十字会对其捐赠财产管理、使用存在争议的，双方可以协商委托独立的第三方机构，对捐赠财产的管理、使用情况进行审计。
期限余量 · 「二十个工作日内」
-/
def left_2c90e5b96a292396016a2a7ebaf900f4 := remaining .workday 20
theorem rule_2c90e5b96a292396016a2a7ebaf900f4 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016a2a7ebaf900f4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_2c90e5b96a292396016a2a7ebaf900f4 .workday 19, left_2c90e5b96a292396016a2a7ebaf900f4 .workday 20, left_2c90e5b96a292396016a2a7ebaf900f4 .workday 21, left_2c90e5b96a292396016a2a7ebaf900f4 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文
第十五条　政府统计机构应当在统计调查项目批准之日起七个工作日内通过门户网站等渠道，公布其批准的项目的名称、组织实施机关、统计调查制度的主要内容、有效期限等，涉及国家秘密的统计调查项目除外。
期限余量 · 「七个工作日内」
-/
def left_ff8081818364d9030183c6650fa83a0d := remaining .workday 7
theorem rule_ff8081818364d9030183c6650fa83a0d (used : Nat) :
    (∃ r : Int, left_ff8081818364d9030183c6650fa83a0d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081818364d9030183c6650fa83a0d .workday 6, left_ff8081818364d9030183c6650fa83a0d .workday 7, left_ff8081818364d9030183c6650fa83a0d .workday 8, left_ff8081818364d9030183c6650fa83a0d .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文
第十二条　企业登记机关应当自接到企业登记申请之日起三十日内，作出准予登记或者不予登记的决定。
企业登记机关对准予登记的，发给企业法人营业执照。企业法人营业执照签发日期，为股份合作企业成立日期。
登记为股份合作公司的，应当在公司名称中标明股份合作公司字样。
期限余量 · 「自接到企业登记申请之日起三十日内」
-/
def left_4028abcc612777930161284bc8180a9b := remaining .day 30
theorem rule_4028abcc612777930161284bc8180a9b (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284bc8180a9b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161284bc8180a9b .day 29, left_4028abcc612777930161284bc8180a9b .day 30, left_4028abcc612777930161284bc8180a9b .day 31, left_4028abcc612777930161284bc8180a9b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文
第三十二条　航道部门收到按本条例规定需由其批准的申请后，应在十五日内予以答复。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016127d4e77113ed := remaining .day 15
theorem rule_4028abcc61277793016127d4e77113ed (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d4e77113ed .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127d4e77113ed .day 14, left_4028abcc61277793016127d4e77113ed .day 15, left_4028abcc61277793016127d4e77113ed .day 16, left_4028abcc61277793016127d4e77113ed .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文
第五十三条　违反本条例第三十四条规定，重点用能单位不按规定或者不如实填报能源利用状况报告的，由节能行政主管部门或者节能监察机构责令限期改正；逾期不改的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016128520c9211c2 := inBand 1000000 5000000
theorem rule_4028abcc61277793016128520c9211c2 (fen : Nat) :
    fine_4028abcc61277793016128520c9211c2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128520c9211c2 999999, fine_4028abcc61277793016128520c9211c2 1000000, fine_4028abcc61277793016128520c9211c2 5000000, fine_4028abcc61277793016128520c9211c2 5000001) =
    (false, true, true, false) := by decide

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文
第三十一条　违反本条例规定，擅自采集或者采伐本省重点保护的荔枝果树种质资源的，由县级以上人民政府农业（果业）行政主管部门责令改正，并处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec4ad39f82337 := inBand 500000 3000000
theorem rule_ff8080816eb1afb8016ec4ad39f82337 (fen : Nat) :
    fine_ff8080816eb1afb8016ec4ad39f82337 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec4ad39f82337 499999, fine_ff8080816eb1afb8016ec4ad39f82337 500000, fine_ff8080816eb1afb8016ec4ad39f82337 3000000, fine_ff8080816eb1afb8016ec4ad39f82337 3000001) =
    (false, true, true, false) := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第十六条　行业协会有下列情形之一的，应当向登记管理机关申请注销：
（一）章程规定的解散事由出现的；
（二）会员大会或者会员代表大会决议解散的；
（三）因分立、合并需要解散的。
行业协会在办理注销登记前，应当依照章程规定进行清算。自清算结束之日起十五日内到登记管理机关办理注销登记。
期限余量 · 「自清算结束之日起十五日内」
-/
def left_4028abcc61277793016127cecf510ebc := remaining .day 15
theorem rule_4028abcc61277793016127cecf510ebc (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cecf510ebc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127cecf510ebc .day 14, left_4028abcc61277793016127cecf510ebc .day 15, left_4028abcc61277793016127cecf510ebc .day 16, left_4028abcc61277793016127cecf510ebc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文
第三十三条　行政执法主体应当自收到《行政执法督察建议书》之日起三十日内整改落实，并向提出建议的政府法制机构报送整改落实情况。
行政执法主体对《行政执法督察建议书》有异议的，可以自收到《行政执法督察建议书》之日起十五日内，向上一级人民政府法制机构申请复查，上一级人民政府法制机构应当自收到申请之日起十五日内予以复查。对省人民政府法制机构发出的《行政执法督察建议书》有异议的，直接向省人民政府法制机构申请复查。
期限余量 · 「自收到《行政执法督察建议书》之日起三十日内」
-/
def left_4028abcc612777930161284cd1920b95 := remaining .day 30
theorem rule_4028abcc612777930161284cd1920b95 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284cd1920b95 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161284cd1920b95 .day 29, left_4028abcc612777930161284cd1920b95 .day 30, left_4028abcc612777930161284cd1920b95 .day 31, left_4028abcc612777930161284cd1920b95 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文
第二十条　行政执法主体作出责令停产停业、吊销许可证或者执照、较大数额罚款等重大行政处罚决定，应当自作出行政处罚决定之日起十五日内报上一级行政机关备案。
较大数额罚款标准由地级以上市人民政府规定。法律、法规、规章另有规定的，从其规定。
期限余量 · 「自作出行政处罚决定之日起十五日内」
-/
def left_4028abcc61277793016128573f9f168f := remaining .day 15
theorem rule_4028abcc61277793016128573f9f168f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128573f9f168f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016128573f9f168f .day 14, left_4028abcc61277793016128573f9f168f .day 15, left_4028abcc61277793016128573f9f168f .day 16, left_4028abcc61277793016128573f9f168f .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文
第二十一条　行政机关应当优化审批流程，在法定期限内压缩审批时限，并在承诺期限内作出行政许可决定。
依法应当先经下级行政机关审查后报上级行政机关决定行政许可的，下级行政机关应当自受理行政许可申请之日起二十日内审查完毕，上级行政机关应当自收到下级行政机关审查意见之日起十日内作出决定。但是，法律、法规另有规定的，依照其规定。
期限余量 · 「自受理行政许可申请之日起二十日内」
-/
def left_4028abcc61277793016127ea89c12a0b := remaining .day 20
theorem rule_4028abcc61277793016127ea89c12a0b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ea89c12a0b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127ea89c12a0b .day 19, left_4028abcc61277793016127ea89c12a0b .day 20, left_4028abcc61277793016127ea89c12a0b .day 21, left_4028abcc61277793016127ea89c12a0b .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文
第十三条　见义勇为评定委员会应当自受理见义勇为确认申请、举荐之日起三个工作日内组织调查、取证，有关单位和个人应当予以配合。
期限余量 · 「自受理见义勇为确认申请、举荐之日起三个工作日内」
-/
def left_ff808181927f0e7b0193ceb82e403499 := remaining .workday 3
theorem rule_ff808181927f0e7b0193ceb82e403499 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0193ceb82e403499 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808181927f0e7b0193ceb82e403499 .workday 2, left_ff808181927f0e7b0193ceb82e403499 .workday 3, left_ff808181927f0e7b0193ceb82e403499 .workday 4, left_ff808181927f0e7b0193ceb82e403499 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文
第十四条　第二级以上计算机信息系统，由运营、使用单位在投入运行后三十日内，到地级市以上人民政府公安机关备案。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127e6d06925f5 := remaining .day 30
theorem rule_4028abcc61277793016127e6d06925f5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e6d06925f5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e6d06925f5 .day 29, left_4028abcc61277793016127e6d06925f5 .day 30, left_4028abcc61277793016127e6d06925f5 .day 31, left_4028abcc61277793016127e6d06925f5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第五十二条　公安机关交通管理部门应当建立健全投诉、举报制度，公布投诉、举报电话、信箱或者电子邮箱。公安机关交通管理部门应当自接到投诉、举报之日起十五日内决定是否受理，并告知投诉、举报人；对决定受理的，应当及时组织调查并将处理结果告知投诉、举报人。
期限余量 · 「自接到投诉、举报之日起十五日内」
-/
def left_4028abcc6127779301612845ce1f0503 := remaining .day 15
theorem rule_4028abcc6127779301612845ce1f0503 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612845ce1f0503 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612845ce1f0503 .day 14, left_4028abcc6127779301612845ce1f0503 .day 15, left_4028abcc6127779301612845ce1f0503 .day 16, left_4028abcc6127779301612845ce1f0503 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第六十四条　违反本条例第二十九条、第四十条第二款规定的，由县级以上人民政府交通运输主管部门责令改正，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80818199e72d6e019a4905d1207c65 := inBand 1000000 3000000
theorem rule_ff80818199e72d6e019a4905d1207c65 (fen : Nat) :
    fine_ff80818199e72d6e019a4905d1207c65 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818199e72d6e019a4905d1207c65 999999, fine_ff80818199e72d6e019a4905d1207c65 1000000, fine_ff80818199e72d6e019a4905d1207c65 3000000, fine_ff80818199e72d6e019a4905d1207c65 3000001) =
    (false, true, true, false) := by decide

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文
第四十四条　违反本条例第二十四条第一款、第三十二条规定，提供交易服务的，由县级以上市场监督管理部门责令停止违法行为，限期改正，没收违法所得，并处违法所得二倍以上五倍以下的罚款；没有违法所得的，处一万元以上五万元以下的罚款；明知行为人以食用或者生产、经营食品为目的的，从重处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808081713927d10171821349855a59 := inBand 1000000 5000000
theorem rule_ff808081713927d10171821349855a59 (fen : Nat) :
    fine_ff808081713927d10171821349855a59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081713927d10171821349855a59 999999, fine_ff808081713927d10171821349855a59 1000000, fine_ff808081713927d10171821349855a59 5000000, fine_ff808081713927d10171821349855a59 5000001) =
    (false, true, true, false) := by decide

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文
第五十三条　本条例规定应当征得铁路运输企业同意方能从事的活动，铁路运输企业应当自收到申请之日起二十日内答复；依法需要安全评估或者专家论证的，安全评估或者专家论证的时间不计算在铁路运输企业的答复时限内，铁路运输企业应当书面告知评估论证所需时间。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_2c90e5b965c6ae130166b04e5703089f := remaining .day 20
theorem rule_2c90e5b965c6ae130166b04e5703089f (used : Nat) :
    (∃ r : Int, left_2c90e5b965c6ae130166b04e5703089f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5b965c6ae130166b04e5703089f .day 19, left_2c90e5b965c6ae130166b04e5703089f .day 20, left_2c90e5b965c6ae130166b04e5703089f .day 21, left_2c90e5b965c6ae130166b04e5703089f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文
第六十二条　违反本条例第二十五条规定，不服从调度，擅自下泄水量或者发电的，由县级以上人民政府水行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5bb692e8155016a0a6ce5f37161 := inBand 1000000 5000000
theorem rule_2c90e5bb692e8155016a0a6ce5f37161 (fen : Nat) :
    fine_2c90e5bb692e8155016a0a6ce5f37161 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5bb692e8155016a0a6ce5f37161 999999, fine_2c90e5bb692e8155016a0a6ce5f37161 1000000, fine_2c90e5bb692e8155016a0a6ce5f37161 5000000, fine_2c90e5bb692e8155016a0a6ce5f37161 5000001) =
    (false, true, true, false) := by decide

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文
第二十四条　下列区域所在地的人民政府应当制定地震小区划图：
（一）地震重点监视防御区的城镇规划区；
（二）位于复杂地质条件区域内的新建开发区；
（三）位于地震基本烈度Ⅵ度以上（含Ⅵ度分界线两侧各八公里范围内），或者位于地震动参数区划图峰值加速度分区界线两侧各四公里地区内的城市、经济开发区；
（四）地震研究程度和资料详细程度较差的重点地区。
省人民政府地震工作主管部门应当对地震小区划图进行初步审查，并在受理申请后十五个工作日内将初步审查意见和全部申请材料直接报送国务院地震工作主管部门审定。经审定的地震小区划图应当作为城乡规划和区内新建、改建、扩建一般建设工程抗震设防要求的依据。
期限余量 · 「十五个工作日内」
-/
def left_4028abcc6127779301612892cffb496f := remaining .workday 15
theorem rule_4028abcc6127779301612892cffb496f (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612892cffb496f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc6127779301612892cffb496f .workday 14, left_4028abcc6127779301612892cffb496f .workday 15, left_4028abcc6127779301612892cffb496f .workday 16, left_4028abcc6127779301612892cffb496f .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文
第十九条　文化主管部门应当将拟列入本级非物质文化遗产代表性项目名录的项目予以公示，征求公众意见。公示时间不得少于二十日。
公示期间，公民、法人和其他组织有异议的，应当书面提出。文化主管部门经过调查，认为异议不成立的，应当在收到异议之日起三十日内书面告知异议人并说明理由；认为异议成立的，应当重新组织专家按照本条例规定的程序进行评审。
期限余量 · 「三十日内」
-/
def left_ff8080816f135f46016f2175a3551b32 := remaining .day 30
theorem rule_ff8080816f135f46016f2175a3551b32 (used : Nat) :
    (∃ r : Int, left_ff8080816f135f46016f2175a3551b32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816f135f46016f2175a3551b32 .day 29, left_ff8080816f135f46016f2175a3551b32 .day 30, left_ff8080816f135f46016f2175a3551b32 .day 31, left_ff8080816f135f46016f2175a3551b32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文
第三十八条　违反本条例第十八条第一项、第二项规定，擅自迁移、拆除革命遗址或者擅自在原址重建已全部毁坏的革命遗址的，由所在地的县级以上人民政府革命遗址保护有关主管部门责令限期改正，并处五万元以上十万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081817fb1209d017fb5c1d5af3670 := inBand 5000000 10000000
theorem rule_ff8081817fb1209d017fb5c1d5af3670 (fen : Nat) :
    fine_ff8081817fb1209d017fb5c1d5af3670 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817fb1209d017fb5c1d5af3670 4999999, fine_ff8081817fb1209d017fb5c1d5af3670 5000000, fine_ff8081817fb1209d017fb5c1d5af3670 10000000, fine_ff8081817fb1209d017fb5c1d5af3670 10000001) =
    (false, true, true, false) := by decide

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文
第五十条　各级决算经批准后，人民政府财政部门应当自批准之日起二十日内向本级各部门批复决算，各部门应当在接到本级人民政府财政部门批复的本部门决算后十五日内向所属单位批复决算。财政部门应当将批复的部门决算抄报本级人民代表大会有关专门委员会或者人民代表大会常务委员会有关工作机构，并报告批复的情况。
期限余量 · 「自批准之日起二十日内」
-/
def left_ff8080816f135f46016f214f42ab1946 := remaining .day 20
theorem rule_ff8080816f135f46016f214f42ab1946 (used : Nat) :
    (∃ r : Int, left_ff8080816f135f46016f214f42ab1946 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816f135f46016f214f42ab1946 .day 19, left_ff8080816f135f46016f214f42ab1946 .day 20, left_ff8080816f135f46016f214f42ab1946 .day 21, left_ff8080816f135f46016f214f42ab1946 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文
第十四条　被审计单位应当在审计决定生效之日起三十日内，将审计决定的执行情况书面报告审计机关。
被审计单位对审计报告中提出的其他审计意见和建议应当自收到审计报告之日起九十日内将采纳情况书面报告审计机关。
审计机关应当按规定检查审计决定的执行情况和其他审计意见和建议的采纳情况，可以进行后续审计。
期限余量 · 「自收到审计报告之日起九十日内」
-/
def left_4028abcc61277793016127e49360239a := remaining .day 90
theorem rule_4028abcc61277793016127e49360239a (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e49360239a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc61277793016127e49360239a .day 89, left_4028abcc61277793016127e49360239a .day 90, left_4028abcc61277793016127e49360239a .day 91, left_4028abcc61277793016127e49360239a .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文
第六十九条　违反本条例规定，餐饮服务提供者未按规定存放食品添加剂的，由县级以上人民政府食品安全监督管理部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081818c24df58018c813004ac1df5 := inBand 500000 5000000
theorem rule_ff8081818c24df58018c813004ac1df5 (fen : Nat) :
    fine_ff8081818c24df58018c813004ac1df5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081818c24df58018c813004ac1df5 499999, fine_ff8081818c24df58018c813004ac1df5 500000, fine_ff8081818c24df58018c813004ac1df5 5000000, fine_ff8081818c24df58018c813004ac1df5 5000001) =
    (false, true, true, false) := by decide

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文
第九条　食品药品监督管理部门应当自受理登记申请之日起五个工作日内审查完毕，必要时可进行现场核查。符合条件的，应当在发证前予以公示，公示时间不少于五个工作日。公示期间，任何单位和个人对被公示的申请人和食品小作坊有异议的，可以向食品药品监督管理部门提出异议，食品药品监督管理部门应当在收到异议之日起三个工作日内核实有关情况，对于异议成立的不予登记；异议不成立或者无异议的，应当自受理申请之日起二十日内核发食品小作坊登记证。
对不符合规定条件不予核发食品小作坊登记证的，食品药品监督管理部门应当以书面形式告知并说明理由。
食品生产经营许可证被吊销的，其生产经营者及其法定代表人、直接负责的主管人员和其他直接责任人员，自处罚决定作出之日起五年内不得申请办理食品小作坊登记证。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_4028abcc61277793016127dfaf201e8f := remaining .day 20
theorem rule_4028abcc61277793016127dfaf201e8f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dfaf201e8f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127dfaf201e8f .day 19, left_4028abcc61277793016127dfaf201e8f .day 20, left_4028abcc61277793016127dfaf201e8f .day 21, left_4028abcc61277793016127dfaf201e8f .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文
第七条　经营者要求变更行政许可事项内容的，应当向县级以上人民政府体育主管部门提出申请。符合法定条件、标准的，县级以上人民政府体育主管部门应当自收到申请之日起十五日内依法办理变更手续。
期限余量 · 「自收到申请之日起十五日内」
-/
def left_ff808081752b7d4301766083f7017676 := remaining .day 15
theorem rule_ff808081752b7d4301766083f7017676 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301766083f7017676 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808081752b7d4301766083f7017676 .day 14, left_ff808081752b7d4301766083f7017676 .day 15, left_ff808081752b7d4301766083f7017676 .day 16, left_ff808081752b7d4301766083f7017676 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
