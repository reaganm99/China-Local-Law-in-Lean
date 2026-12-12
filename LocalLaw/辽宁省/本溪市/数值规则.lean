import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文
第三十四条　建立健全中小企业投诉制度。主管中小企业工作的部门应当加强对中小企业合法权益保护情况的监督管理工作，建立维护中小企业合法权益投诉中心，公开投诉的程序和方式，完善受理举报制度。对受理的投诉和举报应当在5个工作日内给予答复。
监察机关应当会同主管中小企业工作的部门建立服务中小企业的监督反馈评价机制。优化相关部门以及单位服务流程，查处侵害企业权益的违法违纪案件。
期限余量 · 「5个工作日内」
-/
def left_4028abcc61277793016127ee16512dde := remaining .workday 5
theorem rule_4028abcc61277793016127ee16512dde (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ee16512dde .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127ee16512dde .workday 4, left_4028abcc61277793016127ee16512dde .workday 5, left_4028abcc61277793016127ee16512dde .workday 6, left_4028abcc61277793016127ee16512dde .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市公共场所禁止吸烟规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128035e5e450f
原文
第八条　对违反本规定的单位和个人，按下列规定予以处罚：
（一）在本规定第二条所列公共场所吸烟的，由禁烟监督员现场处以5元罚款；
（二）违反第六条规定售烟的，由自治县（区）以上爱卫会办公室对单位处以500元以上1000元以下罚款，对个体处以30元以上50元以下罚款；
（三）违反第七条第（二）项、第（三）项规定之一的，由自治县（区）以上爱卫会办公室对单位处以300元以上500元以下罚款，并对单位负责人处以100元罚款；
（四）违反第七条第（四）项规定的，由自治县（区）以上爱卫会办公室对单位予以通报批评，处以500元以上1000元以下罚款，并对单位负责人处以100元罚款。
罚款区间 · 「300元以上500元以下罚款」
-/
def fine_4028abcc61277793016128035e5e450f := inBand 30000 50000
theorem rule_4028abcc61277793016128035e5e450f (fen : Nat) :
    fine_4028abcc61277793016128035e5e450f fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (fine_4028abcc61277793016128035e5e450f 29999, fine_4028abcc61277793016128035e5e450f 30000, fine_4028abcc61277793016128035e5e450f 50000, fine_4028abcc61277793016128035e5e450f 50001) =
    (false, true, true, false) := by decide

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文
第三十五条　供水企业应当自接到用水申请之日起15日内确定用水性质，与用户签订《城市供用水合同》，明确双方权利义务。
期限余量 · 「自接到用水申请之日起15日内」
-/
def left_4028abcc61277793016127fdb0883ebc := remaining .day 15
theorem rule_4028abcc61277793016127fdb0883ebc (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fdb0883ebc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127fdb0883ebc .day 14, left_4028abcc61277793016127fdb0883ebc .day 15, left_4028abcc61277793016127fdb0883ebc .day 16, left_4028abcc61277793016127fdb0883ebc .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文
第十一条　供热单位不得擅自停业、歇业。确需停业或者歇业的，供热单位应当在供热期开始六个月前向供热行政主管部门提出申请。供热行政主管部门应当自收到申请之日起二十日内作出批复。准予停业、歇业的，应当收回《供热许可证》，并对供热范围内的用户用热作出妥善安排；不准予停业、歇业的，应当书面说明理由。
供热单位转让供热设施经营权的，应当向供热行政主管部门提出申请，经批准后，方可办理转让手续；转让方与受让方应当签订转让协议，并向供热行政主管部门备案。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_2c90e5bb681ce1280168833dbcd1197b := remaining .day 20
theorem rule_2c90e5bb681ce1280168833dbcd1197b (used : Nat) :
    (∃ r : Int, left_2c90e5bb681ce1280168833dbcd1197b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5bb681ce1280168833dbcd1197b .day 19, left_2c90e5bb681ce1280168833dbcd1197b .day 20, left_2c90e5bb681ce1280168833dbcd1197b .day 21, left_2c90e5bb681ce1280168833dbcd1197b .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1518f494491
原文
第四十条　违反本条例第二十四条规定，城市公共交通经营者非法转让经营权的，由道路运输管理机构责令停止违法行为，收缴有关证件，处2000元以上1万元以下的罚款;有违法所得的，没收违法所得。
擅自停业、歇业的，由道路运输管理机构责令改正，处1000元以上3000元以下的罚款；情节严重的，吊销道路运输经营许可证。
城市公共交通经营者自取得线路运营权后6个月内未投入车辆运营的，由道路运输管理机构撤销城市公共交通线路运营权。
罚款区间 · 「1000元以上3000元以下的罚款」
-/
def fine_ff808081736ba7420173f1518f494491 := inBand 100000 300000
theorem rule_ff808081736ba7420173f1518f494491 (fen : Nat) :
    fine_ff808081736ba7420173f1518f494491 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808081736ba7420173f1518f494491 99999, fine_ff808081736ba7420173f1518f494491 100000, fine_ff808081736ba7420173f1518f494491 300000, fine_ff808081736ba7420173f1518f494491 300001) =
    (false, true, true, false) := by decide

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文
第二十六条　在建成区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽；因教学、科研以及其他特殊需要饲养的除外。
违反本条规定饲养家畜家禽影响市容和环境卫生的，责令限期处理或者予以没收，并可处以200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_ff80818188321ae101886fce57eb1946 := inBand 20000 100000
theorem rule_ff80818188321ae101886fce57eb1946 (fen : Nat) :
    fine_ff80818188321ae101886fce57eb1946 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818188321ae101886fce57eb1946 19999, fine_ff80818188321ae101886fce57eb1946 20000, fine_ff80818188321ae101886fce57eb1946 100000, fine_ff80818188321ae101886fce57eb1946 100001) =
    (false, true, true, false) := by decide

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文
第二十四条　房屋租赁实行年度登记备案制度。
经房屋登记机构依法登记的房屋，其所有权人或者承租人将房屋使用权出租给他人的，应当自租赁合同签订之日起30日内到房产行政主管部门办理登记备案手续。
期限余量 · 「自租赁合同签订之日起30日内」
-/
def left_4028abcc612777930161285b56ea1aac := remaining .day 30
theorem rule_4028abcc612777930161285b56ea1aac (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285b56ea1aac .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285b56ea1aac .day 29, left_4028abcc612777930161285b56ea1aac .day 30, left_4028abcc612777930161285b56ea1aac .day 31, left_4028abcc612777930161285b56ea1aac .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文
第十三条　装修人申请领取施工许可证，应当具备下列条件，并提交相应的证明文件：
（一）房屋室内装饰装修施工合同及装饰装修企业资质证明等相关资料；
（二）按照规定应当委托监理的工程已委托监理的证明文件；
（三）原设计单位或者具有相应资质等级的设计单位对变动房屋主体结构或者加大荷载部位的装饰装修设计方案；
（四）满足施工需要的图纸及技术资料；
（五）保证工程质量和安全的具体方案；
（六）国务院、公安部门规定的大型人员密集场所和其他特殊建设工程，应当提供消防设计审核合格文件；
（七）法律、行政法规规定应当提供的其他资料。
上述材料齐全、符合行政许可条件的，市房产行政主管部门应当自受理申请之日起七个工作日内办理施工许可证。
期限余量 · 「自受理申请之日起七个工作日内」
-/
def left_4028abcc612777930161280328ba44d1 := remaining .workday 7
theorem rule_4028abcc612777930161280328ba44d1 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280328ba44d1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc612777930161280328ba44d1 .workday 6, left_4028abcc612777930161280328ba44d1 .workday 7, left_4028abcc612777930161280328ba44d1 .workday 8, left_4028abcc612777930161280328ba44d1 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2da2821d1
原文
第十六条　申请办理《本溪市经营性停车场许可证》应当具备下列条件：
（一）企业法人或者非法人经济组织营业执照；
（二）合格的停车场规划核实及竣工验收资料；
（三）符合规定要求的停车场设施和经营管理设施；
（四）停车场管理制度和与停车场管理业务相适应的专业管理人员；
（五）法律、法规规定的其他资料。
市车辆停放行政主管部门应当自接到申请材料之日起5个工作日内进行审核，对符合条件的核发《本溪市经营性停车场许可证》。不符合条件的，应当予以书面告知。
期限余量 · 「自接到申请材料之日起5个工作日内」
-/
def left_4028abcc61277793016127e2da2821d1 := remaining .workday 5
theorem rule_4028abcc61277793016127e2da2821d1 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e2da2821d1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127e2da2821d1 .workday 4, left_4028abcc61277793016127e2da2821d1 .workday 5, left_4028abcc61277793016127e2da2821d1 .workday 6, left_4028abcc61277793016127e2da2821d1 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文
第十三条　建设项目附属绿化工程应当纳入建设工程竣工验收范围。组织建设项目竣工验收的单位，应当通知城市绿化行政主管部门参加验收。附属绿化工程经验收合格后方可交付使用。
建设单位应当自验收合格之日起十五个工作日内将附属绿化工程的竣工验收资料报送城市绿化行政主管部门备案。有关资料应当纳入城市建设档案进行管理。
期限余量 · 「自验收合格之日起十五个工作日内」
-/
def left_2c90e5b96a292396016b22753b421a0b := remaining .workday 15
theorem rule_2c90e5b96a292396016b22753b421a0b (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016b22753b421a0b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_2c90e5b96a292396016b22753b421a0b .workday 14, left_2c90e5b96a292396016b22753b421a0b .workday 15, left_2c90e5b96a292396016b22753b421a0b .workday 16, left_2c90e5b96a292396016b22753b421a0b .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文
第二十九条　在城市规划区内申请用地的建设单位或个人，须持批准的建设项目有关文件，向城市规划行政主管部门申请定点，城市规划行政主管部门按下列程序进行审核：
（一）认定建设用地定点申请及相应的计划文件、可行性研究报告、地形图等齐全有效；
（二）征询并协调有关部门意见，依据城市规划确认建设地址；
（三）根据国家规定的用地标准，核定用地界限和面积；
（四）提出规划设计条件；
（五）审查建设用地总平面布置；
（六）核发《建设用地规划许可证》。
城市规划行政主管部门接到有关文件、图纸、资料和符合规划设计条件的建设用地总平面图之日起，除特殊情况外，应在十日内核发《建设用地规划许可证》。
期限余量 · 「十日内」
-/
def left_4028abcc61277793016128732b963124 := remaining .day 10
theorem rule_4028abcc61277793016128732b963124 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128732b963124 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016128732b963124 .day 9, left_4028abcc61277793016128732b963124 .day 10, left_4028abcc61277793016128732b963124 .day 11, left_4028abcc61277793016128732b963124 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文
第二十条　违反本条例第十七条规定，未经批准擅自举办宣传、咨询或商业性演出活动和从事商、饮、服务业等经营活动的，由市水行政主管部门责令改正，处1000元以上10000元以下罚款；拒不改正或者造成景区公共设施损毁的，责令赔偿损失，并处10000元以上30000元以下罚款。
未经批准擅自设置广告（牌匾）设施的，由市水行政主管部门责令停止违法行为，恢复原状，处1000元以上10000元以下罚款。
违反本条例第十七条规定，未经批准擅自摆放、悬挂标语或其他宣传品的，由景区管理机构责令改正；拒不改正的，处50元以上1000元以下罚款。
罚款区间 · 「10000元以上30000元以下罚款」
-/
def fine_ff80808175265dd40175975d94e76172 := inBand 1000000 3000000
theorem rule_ff80808175265dd40175975d94e76172 (fen : Nat) :
    fine_ff80808175265dd40175975d94e76172 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808175265dd40175975d94e76172 999999, fine_ff80808175265dd40175975d94e76172 1000000, fine_ff80808175265dd40175975d94e76172 3000000, fine_ff80808175265dd40175975d94e76172 3000001) =
    (false, true, true, false) := by decide

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文
第三十五条　生产经营单位违反本条例第十三条规定，未按规定设置安全生产管理机构或者配备安全生产管理人员的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff808181927f0e7b01933e1a0b8b2b69 := inBand 2000000 5000000
theorem rule_ff808181927f0e7b01933e1a0b8b2b69 (fen : Nat) :
    fine_ff808181927f0e7b01933e1a0b8b2b69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b01933e1a0b8b2b69 1999999, fine_ff808181927f0e7b01933e1a0b8b2b69 2000000, fine_ff808181927f0e7b01933e1a0b8b2b69 5000000, fine_ff808181927f0e7b01933e1a0b8b2b69 5000001) =
    (false, true, true, false) := by decide

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文
第四十六条　违反本条例第二十七条规定，未经许可擅自从事职业中介活动的，由人力资源和社会保障行政部门依法予以关闭；有违法所得的，没收违法所得，并处以一万元以上三万元以下罚款；给劳动者造成损失的，依法承担赔偿责任。取得许可未办理工商登记的，由工商行政管理部门依法处理。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816f65c379016f7a07e772240e := inBand 1000000 3000000
theorem rule_ff8080816f65c379016f7a07e772240e (fen : Nat) :
    fine_ff8080816f65c379016f7a07e772240e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816f65c379016f7a07e772240e 999999, fine_ff8080816f65c379016f7a07e772240e 1000000, fine_ff8080816f65c379016f7a07e772240e 3000000, fine_ff8080816f65c379016f7a07e772240e 3000001) =
    (false, true, true, false) := by decide

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文
第三十七条　违反本条例第十四条第二款规定，擅自利用市政设施架设各类管线、杆线或者设置广告架、灯箱等设施的，责令限期改正；逾期未改正的，处以500元以上5000元以下罚款。
造成市政设施损坏的，依法予以赔偿。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_4028abcc612777930161280319db44c0 := inBand 50000 500000
theorem rule_4028abcc612777930161280319db44c0 (fen : Nat) :
    fine_4028abcc612777930161280319db44c0 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc612777930161280319db44c0 49999, fine_4028abcc612777930161280319db44c0 50000, fine_4028abcc612777930161280319db44c0 500000, fine_4028abcc612777930161280319db44c0 500001) =
    (false, true, true, false) := by decide

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文
第十九条　违反本条例，破坏挂牌保护枫树，有下列行为之一的，由相关部门按照各自职责给予行政处罚；构成犯罪的，依法追究刑事责任。
（一）损坏枫树保护标识和保护设施的，由县级以上人民政府林业主管部门恢复，所需费用由违法者承担；
（二）向挂牌枫树旁排放污染物破坏生长环境的，处1000元以上2000元以下罚款；
（三）擅自砍伐、移植和损害挂牌枫树，致使损伤或者死亡的，由县级以上相关部门责令停止违法行为，并按照评估价值3倍以上5倍以下处以罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def fine_ff80808176d83e4a0176dfaf01490a8d := inBand 100000 200000
theorem rule_ff80808176d83e4a0176dfaf01490a8d (fen : Nat) :
    fine_ff80808176d83e4a0176dfaf01490a8d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff80808176d83e4a0176dfaf01490a8d 99999, fine_ff80808176d83e4a0176dfaf01490a8d 100000, fine_ff80808176d83e4a0176dfaf01490a8d 200000, fine_ff80808176d83e4a0176dfaf01490a8d 200001) =
    (false, true, true, false) := by decide

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文
第十六条　林业行政主管部门应当自受理林权变更登记申请之日起10个工作日内，在森林资源所在地进行公告，公告期为30日。
公告期内林权无异议的，林业行政主管部门应当在30日内进行审查，审查同意后，应当及时核发林权证；公告期内林权有异议的，林业行政主管部门应当在30日内进行调查核实，并将调查核实结果书面告知当事人。
期限余量 · 「自受理林权变更登记申请之日起10个工作日内」
-/
def left_4028abcc61277793016127f42891343a := remaining .workday 10
theorem rule_4028abcc61277793016127f42891343a (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f42891343a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127f42891343a .workday 9, left_4028abcc61277793016127f42891343a .workday 10, left_4028abcc61277793016127f42891343a .workday 11, left_4028abcc61277793016127f42891343a .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文
第十二条　因扑救森林火灾、防洪抢险等紧急情况需要采伐林木的，组织抢险的单位或者部门应当自紧急情况结束之日起三十日内，将采伐林木的情况报告当地县级以上人民政府林业主管部门。
期限余量 · 「自紧急情况结束之日起三十日内」
-/
def left_ff8081819cf9f588019d763892b84d6a := remaining .day 30
theorem rule_ff8081819cf9f588019d763892b84d6a (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f588019d763892b84d6a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819cf9f588019d763892b84d6a .day 29, left_ff8081819cf9f588019d763892b84d6a .day 30, left_ff8081819cf9f588019d763892b84d6a .day 31, left_ff8081819cf9f588019d763892b84d6a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ecd2ae2c4b38
原文
第十四条　气象探测环境受国家保护。市、县（区）人民政府所属气象主管机构和有关部门应当编制本行政区域气象探测环境及设施保护专项规划并通报发展改革、住建、自然资源和无线电管理等部门。
住建、自然资源等部门应当会同气象主管机构，按照气象探测环境保护法定标准审批气象探测环境保护区域内的新建、扩建、改建建设工程。
气象主管机构应当自受理项目审批事项之日起3个工作日内提交气象探测保护标准的意见。
期限余量 · 「自受理项目审批事项之日起3个工作日内」
-/
def left_ff8080816fbc57c10170ecd2ae2c4b38 := remaining .workday 3
theorem rule_ff8080816fbc57c10170ecd2ae2c4b38 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c10170ecd2ae2c4b38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8080816fbc57c10170ecd2ae2c4b38 .workday 2, left_ff8080816fbc57c10170ecd2ae2c4b38 .workday 3, left_ff8080816fbc57c10170ecd2ae2c4b38 .workday 4, left_ff8080816fbc57c10170ecd2ae2c4b38 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文
第四十九条　违反本条例第十八条第一款规定，未设定规范排污口的，由环境保护行政主管部门责令限期改正；逾期不改正的，处以2万元以上10万元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_4028abcc61277793016128023f6143d8 := inBand 2000000 10000000
theorem rule_4028abcc61277793016128023f6143d8 (fen : Nat) :
    fine_4028abcc61277793016128023f6143d8 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128023f6143d8 1999999, fine_4028abcc61277793016128023f6143d8 2000000, fine_4028abcc61277793016128023f6143d8 10000000, fine_4028abcc61277793016128023f6143d8 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文
第二十一条　符合成立业主大会条件的，街道办事处（乡、镇人民政府）应当在30日内组建业主大会筹备组。
筹备组人数为9人至11人的单数，由街道办事处、乡（镇）人民政府、社区居民委员会、开发建设单位、前期物业服务企业、原房屋管理单位和业主代表派员组成，其中业主所占比例不得低于筹备组总人数的一半以上。筹备组组长由街道办事处、乡（镇）人民政府相关负责人担任。筹备组应当自组建之日起3个工作日内，在物业管理区域内书面公告成员名单和工作职责。
期限余量 · 「自组建之日起3个工作日内」
-/
def left_4028abcc6127779301612859090b1868 := remaining .workday 3
theorem rule_4028abcc6127779301612859090b1868 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612859090b1868 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc6127779301612859090b1868 .workday 2, left_4028abcc6127779301612859090b1868 .workday 3, left_4028abcc6127779301612859090b1868 .workday 4, left_4028abcc6127779301612859090b1868 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文
第三十九条　违反本条例第二十七条规定，未遵守有关禁止、限制使用不可降解塑料袋等一次性塑料制品的规定，或者未按照国家有关规定报告塑料袋等一次性塑料制品的使用情况的，由市、县（区）商务、邮政部门责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80818180e0a6130181145476af196a := inBand 1000000 10000000
theorem rule_ff80818180e0a6130181145476af196a (fen : Nat) :
    fine_ff80818180e0a6130181145476af196a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818180e0a6130181145476af196a 999999, fine_ff80818180e0a6130181145476af196a 1000000, fine_ff80818180e0a6130181145476af196a 10000000, fine_ff80818180e0a6130181145476af196a 10000001) =
    (false, true, true, false) := by decide

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文
第二十五条　违反本条例第十四条第（二）项、第（三）项、第（四）项、第（五）项、第（六）项、第（七）规定的，由电力管理部门责令改正，并可处以2000元以上10000元以下的罚款；造成电力设施损失的，责令赔偿损失。
罚款区间 · 「2000元以上10000元以下的罚款」
-/
def fine_ff808081752b7d4301759756dc0e67a8 := inBand 200000 1000000
theorem rule_ff808081752b7d4301759756dc0e67a8 (fen : Nat) :
    fine_ff808081752b7d4301759756dc0e67a8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808081752b7d4301759756dc0e67a8 199999, fine_ff808081752b7d4301759756dc0e67a8 200000, fine_ff808081752b7d4301759756dc0e67a8 1000000, fine_ff808081752b7d4301759756dc0e67a8 1000001) =
    (false, true, true, false) := by decide

/- 《本溪市绿色矿山建设条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c52effba07fa
原文
第三十三条　违反本条例第二十三条规定，未按期如实报告矿山地质环境修复状况的，由县以上人民政府自然资源主管部门责令限期改正，逾期不改正的，处以1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff80818179b2b3250179c52effba07fa := inBand 100000 500000
theorem rule_ff80818179b2b3250179c52effba07fa (fen : Nat) :
    fine_ff80818179b2b3250179c52effba07fa fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818179b2b3250179c52effba07fa 99999, fine_ff80818179b2b3250179c52effba07fa 100000, fine_ff80818179b2b3250179c52effba07fa 500000, fine_ff80818179b2b3250179c52effba07fa 500001) =
    (false, true, true, false) := by decide

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文
第三十三条　违反本条例第八条第一项、第九条第一项、第十条第一项规定，在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目或者改建增加排污量的建设项目，在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目，在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的，由市、县生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经同级人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff808081729d1acb0172a0f5c2600205 := inBand 10000000 50000000
theorem rule_ff808081729d1acb0172a0f5c2600205 (fen : Nat) :
    fine_ff808081729d1acb0172a0f5c2600205 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808081729d1acb0172a0f5c2600205 9999999, fine_ff808081729d1acb0172a0f5c2600205 10000000, fine_ff808081729d1acb0172a0f5c2600205 50000000, fine_ff808081729d1acb0172a0f5c2600205 50000001) =
    (false, true, true, false) := by decide

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文
第三十条　  违反本条例第二十四条规定，有下列行为之一的，由财政部门责令改正，并处以5000元以上10万元以下的罚款；法律法规另有规定的，依照规定执行：
（一）转让、出借、串用、代开非税收入票据的；
（二）非法印制、伪造、涂改、买卖非税收入票据的；
（三）使用非法票据或者不按照规定开具非税收入票据的；
（四）擅自销毁非税收入票据的。
罚款区间 · 「5000元以上10万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec04f56bf76d2 := inBand 500000 10000000
theorem rule_ff8080816eb1afb8016ec04f56bf76d2 (fen : Nat) :
    fine_ff8080816eb1afb8016ec04f56bf76d2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 9500000 :=
  offset_iff 500000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec04f56bf76d2 499999, fine_ff8080816eb1afb8016ec04f56bf76d2 500000, fine_ff8080816eb1afb8016ec04f56bf76d2 10000000, fine_ff8080816eb1afb8016ec04f56bf76d2 10000001) =
    (false, true, true, false) := by decide

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文
第二十九条　违反本条例第十八条尚不构成犯罪的，由本溪湖工业遗产群管理机构责令改正，造成严重后果的，由文物行政主管部门处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff80818179c0e42e0179c525a679035f := inBand 5000000 50000000
theorem rule_ff80818179c0e42e0179c525a679035f (fen : Nat) :
    fine_ff80818179c0e42e0179c525a679035f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff80818179c0e42e0179c525a679035f 4999999, fine_ff80818179c0e42e0179c525a679035f 5000000, fine_ff80818179c0e42e0179c525a679035f 50000000, fine_ff80818179c0e42e0179c525a679035f 50000001) =
    (false, true, true, false) := by decide

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文
第十八条　环城森林公园内由政府投资或其他组织、个人捐资建设的建筑设施，权属归国家所有，由市环城森林公园管理机构负责管理和维护。其他投资者投资建设的建筑设施，权属归投资者所有，自行管理和维护。
环城森林公园内的建设项目和设施，经验收合格后，方可投入使用；建设项目和设施安装单位应当自验收合格之日起30日内，将有关材料报市环城森林公园管理机构备案。
期限余量 · 「自验收合格之日起30日内」
-/
def left_4028abcc612777930161285fa19d1ecf := remaining .day 30
theorem rule_4028abcc612777930161285fa19d1ecf (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285fa19d1ecf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285fa19d1ecf .day 29, left_4028abcc612777930161285fa19d1ecf .day 30, left_4028abcc612777930161285fa19d1ecf .day 31, left_4028abcc612777930161285fa19d1ecf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
