import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文
第四十五条　违反本条例第二十四条第十项规定，造成环境噪声污染的，由公安机关责令改正，可以并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_4028abcc61277793016127db40bc1a22 := inBand 20000 50000
theorem rule_4028abcc61277793016127db40bc1a22 (fen : Nat) :
    fine_4028abcc61277793016127db40bc1a22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_4028abcc61277793016127db40bc1a22 19999, fine_4028abcc61277793016127db40bc1a22 20000, fine_4028abcc61277793016127db40bc1a22 50000, fine_4028abcc61277793016127db40bc1a22 50001) =
    (false, true, true, false) := by decide

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文
第三十七条　有关部门应当公布依法确需保留的证明事项清单，列明设定依据、索要单位、开具单位、办理指南等。清单之外，任何单位不得索要证明。新证明事项实施或者原有证明事项取消之日起七个工作日内，有关部门应当完成清单更新。
本市各级人民政府和有关部门应当加强证明的互认共享，不得向市场主体重复索要。按照国家和省有关规定，全面推行证明事项告知承诺制。
期限余量 · 「七个工作日内」
-/
def left_ff80818194a5cf2901953ad451883fe8 := remaining .workday 7
theorem rule_ff80818194a5cf2901953ad451883fe8 (used : Nat) :
    (∃ r : Int, left_ff80818194a5cf2901953ad451883fe8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818194a5cf2901953ad451883fe8 .workday 6, left_ff80818194a5cf2901953ad451883fe8 .workday 7, left_ff80818194a5cf2901953ad451883fe8 .workday 8, left_ff80818194a5cf2901953ad451883fe8 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅小区电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
原文
第十条　对违反本规定的行为，法律、法规已有处罚规定的，从其规定。
个人违反本规定，在建筑内的公共门厅、共用走道、楼梯间、楼道、安全出口等公共区域充电的，由消防救援机构责令改正。
住宅小区管理责任人违反本规定，未劝阻和制止不安全充电行为，或者未及时履行报告义务的，由消防救援机构责令改正；情节严重的，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819150444501919d888931331a := inBand 50000 200000
theorem rule_ff8081819150444501919d888931331a (fen : Nat) :
    fine_ff8081819150444501919d888931331a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819150444501919d888931331a 49999, fine_ff8081819150444501919d888931331a 50000, fine_ff8081819150444501919d888931331a 200000, fine_ff8081819150444501919d888931331a 200001) =
    (false, true, true, false) := by decide

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文
第三十条　业主委托物业服务企业管理物业的，鼓励通过物业管理公共服务平台采用招投标方式进行选聘。
业主委员会应当与业主大会选聘的物业服务企业签订书面物业服务合同。
物业服务企业应当自物业服务合同签订或者变更之日起三十日内，将物业服务合同等有关材料报县（市、区）物业管理主管部门备案，县（市、区）物业管理主管部门应当抄送街道办事处（乡镇人民政府）。
期限余量 · 「自物业服务合同签订或者变更之日起三十日内」
-/
def left_ff80818199e72c4f019a56fcd4ef218a := remaining .day 30
theorem rule_ff80818199e72c4f019a56fcd4ef218a (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a56fcd4ef218a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72c4f019a56fcd4ef218a .day 29, left_ff80818199e72c4f019a56fcd4ef218a .day 30, left_ff80818199e72c4f019a56fcd4ef218a .day 31, left_ff80818199e72c4f019a56fcd4ef218a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文
第二十七条　从事电梯维护保养工作的单位应当依照有关法律、法规的规定具备相应的条件，并取得许可。
电梯维护保养单位应当在本市首份维护保养合同签订之日起十日内，将单位名称、主要负责人、资质范围、固定办公场所、作业人员、维护保养标准自我声明和服务质量公开承诺、应急救援电话以及维护保养的电梯等相关信息书面告知市场监督管理部门。相关信息发生变更的，应当自变更之日起五个工作日内，书面告知市场监督管理部门。
期限余量 · 「自变更之日起五个工作日内」
-/
def left_ff8081818d736ac1018dc557517c362c := remaining .workday 5
theorem rule_ff8081818d736ac1018dc557517c362c (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018dc557517c362c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818d736ac1018dc557517c362c .workday 4, left_ff8081818d736ac1018dc557517c362c .workday 5, left_ff8081818d736ac1018dc557517c362c .workday 6, left_ff8081818d736ac1018dc557517c362c .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文
第四十七条　违反本条例第四十条规定，不符合规定的车辆进入公园，劝阻无效的，由公园行政主管部门对车辆驾驶人给予警告，责令改正；拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a084e53b27285d := inBand 5000 20000
theorem rule_ff8081819ff54ab801a084e53b27285d (fen : Nat) :
    fine_ff8081819ff54ab801a084e53b27285d fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a084e53b27285d 4999, fine_ff8081819ff54ab801a084e53b27285d 5000, fine_ff8081819ff54ab801a084e53b27285d 20000, fine_ff8081819ff54ab801a084e53b27285d 20001) =
    (false, true, true, false) := by decide

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文
第三十二条　农贸市场开办者有违反本条例第十三条规定情形的，依照下列规定处罚：
（一）未按照规定履行市容环卫责任的，由城市管理部门责令限期改正；逾期不改正的，给予警告，并处二百元以上二千元以下罚款；
（二）未设置符合标准的垃圾分类收集容器的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款；
（三）未设置病媒生物预防控制设施，或者未落实专人负责病媒生物预防控制工作的，由卫生健康部门责令限期改正；逾期不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818a1cb546018a2530f4df1738 := inBand 100000 1000000
theorem rule_ff8081818a1cb546018a2530f4df1738 (fen : Nat) :
    fine_ff8081818a1cb546018a2530f4df1738 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818a1cb546018a2530f4df1738 99999, fine_ff8081818a1cb546018a2530f4df1738 100000, fine_ff8081818a1cb546018a2530f4df1738 1000000, fine_ff8081818a1cb546018a2530f4df1738 1000001) =
    (false, true, true, false) := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文
第六十条　市人民代表大会及其常务委员会制定的地方性法规公布后，法规文本以及法规草案的说明、审议结果报告等，应当及时在《扬州市人民代表大会常务委员会会报》上刊载，并自法规批准之日起十五日内在扬州人大网、《扬州日报》上刊载。在《扬州市人民代表大会常务委员会会报》上刊载的地方性法规文本为标准文本。
期限余量 · 「自法规批准之日起十五日内」
-/
def left_ff8081818f19d70e018f61e87fd65a9a := remaining .day 15
theorem rule_ff8081818f19d70e018f61e87fd65a9a (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f61e87fd65a9a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818f19d70e018f61e87fd65a9a .day 14, left_ff8081818f19d70e018f61e87fd65a9a .day 15, left_ff8081818f19d70e018f61e87fd65a9a .day 16, left_ff8081818f19d70e018f61e87fd65a9a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文
第十六条　任何单位和个人发现疑似大运河文化遗产，应当及时向文化广电和旅游（文物）部门报告。
文化广电和旅游（文物）部门接到报告后，应当立即赶赴现场，采取临时保护措施，并在七日内提出处理意见。经初步认定具有保护价值的，应当确定为预先保护对象，并自确定之日起五日内向有关单位发出预先保护通知，参照大运河文化遗产保护要求采取相应的保护措施。
预先保护通知发出之日起三十日内，文化广电和旅游（文物）部门应当组织专家论证，并报请市人民政府决定是否列入保护名录；未被列入保护名录的，应当及时告知有关单位解除预先保护措施。
期限余量 · 「自确定之日起五日内」
-/
def left_ff8081818793dad60187bb3a19bd7cf0 := remaining .day 5
theorem rule_ff8081818793dad60187bb3a19bd7cf0 (used : Nat) :
    (∃ r : Int, left_ff8081818793dad60187bb3a19bd7cf0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818793dad60187bb3a19bd7cf0 .day 4, left_ff8081818793dad60187bb3a19bd7cf0 .day 5, left_ff8081818793dad60187bb3a19bd7cf0 .day 6, left_ff8081818793dad60187bb3a19bd7cf0 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文
第四十二条　违反本条例第二十七条规定，未经法定程序擅自改变养老服务设施用途的，由民政部门责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817a332fe2017a37e16ca0068f := inBand 1000000 3000000
theorem rule_ff8081817a332fe2017a37e16ca0068f (fen : Nat) :
    fine_ff8081817a332fe2017a37e16ca0068f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817a332fe2017a37e16ca0068f 999999, fine_ff8081817a332fe2017a37e16ca0068f 1000000, fine_ff8081817a332fe2017a37e16ca0068f 3000000, fine_ff8081817a332fe2017a37e16ca0068f 3000001) =
    (false, true, true, false) := by decide

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文
第二十二条　公共停车场管理者应当自领取营业执照之日起十五个工作日内持下列材料向公安机关备案：
（一）权属证明材料；
（二）交通组织方案；
（三）安全管理制度和突发事件应急预案；
（四）消防安全管理人和环境卫生管理责任人基本信息；
（五）符合国家、省停车设施设置标准和设计规范的设施清单；
（六）收费方案、计时计费等设施清单；
（七）信息化管理方案、信息化管理等设施清单。
备案事项发生变更的，公共停车场管理者应当自变更之日起十个工作日内将变更事项予以报备。
期限余量 · 「自变更之日起十个工作日内」
-/
def left_ff8081818a22132f018a252b7bda07c2 := remaining .workday 10
theorem rule_ff8081818a22132f018a252b7bda07c2 (used : Nat) :
    (∃ r : Int, left_ff8081818a22132f018a252b7bda07c2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818a22132f018a252b7bda07c2 .workday 9, left_ff8081818a22132f018a252b7bda07c2 .workday 10, left_ff8081818a22132f018a252b7bda07c2 .workday 11, left_ff8081818a22132f018a252b7bda07c2 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文
第三十三条　违反本条例规定，装饰装修施工单位未采取扬尘污染防治措施的，由住房和城乡建设等主管部门责令改正；拒不改正的，对装饰装修施工单位处以二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54ab801a084e4bf9e2852 := inBand 200000 2000000
theorem rule_ff8081819ff54ab801a084e4bf9e2852 (fen : Nat) :
    fine_ff8081819ff54ab801a084e4bf9e2852 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a084e4bf9e2852 199999, fine_ff8081819ff54ab801a084e4bf9e2852 200000, fine_ff8081819ff54ab801a084e4bf9e2852 2000000, fine_ff8081819ff54ab801a084e4bf9e2852 2000001) =
    (false, true, true, false) := by decide

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文
第三十九条　违反本条例第十六条第七项、第八项、第九项规定，有下列行为之一，由公安机关责令改正，可处五十元以上二百元以下罚款：
（一）携带导盲犬以外的犬只乘坐公共汽车的；
（二）除展览、表演等需要外，携带犬只进入学校、医院、展览馆、影剧院、体育场馆、游乐场以及设有犬只禁入标识的风景名胜区等公共场所；
（三）在城区携带犬只出户未采取牵引带牵引等安全措施的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80818188d322d501892a1332c25abb := inBand 5000 20000
theorem rule_ff80818188d322d501892a1332c25abb (fen : Nat) :
    fine_ff80818188d322d501892a1332c25abb fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80818188d322d501892a1332c25abb 4999, fine_ff80818188d322d501892a1332c25abb 5000, fine_ff80818188d322d501892a1332c25abb 20000, fine_ff80818188d322d501892a1332c25abb 20001) =
    (false, true, true, false) := by decide

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文
第五十条　违反本条例第四十六条规定，未取得旅行社业务经营许可，利用行业协会、俱乐部、车友会、教育培训机构等形式从事旅行社经营业务的，由旅游主管部门责令改正，没收违法所得，并处一万元以上十万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；对有关责任人员，处二千元以上二万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff80808176d5d4d80176d6b0e254036e := inBand 1000000 10000000
theorem rule_ff80808176d5d4d80176d6b0e254036e (fen : Nat) :
    fine_ff80808176d5d4d80176d6b0e254036e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808176d5d4d80176d6b0e254036e 999999, fine_ff80808176d5d4d80176d6b0e254036e 1000000, fine_ff80808176d5d4d80176d6b0e254036e 10000000, fine_ff80808176d5d4d80176d6b0e254036e 10000001) =
    (false, true, true, false) := by decide

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文
第三十条　违反本条例第十五条第二款规定，擅自移动、损毁、掩盖界桩或者标识牌的，由水行政主管部门责令改正，恢复原状，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff808181857bbb7601858531f66a1349 := inBand 20000 200000
theorem rule_ff808181857bbb7601858531f66a1349 (fen : Nat) :
    fine_ff808181857bbb7601858531f66a1349 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff808181857bbb7601858531f66a1349 19999, fine_ff808181857bbb7601858531f66a1349 20000, fine_ff808181857bbb7601858531f66a1349 200000, fine_ff808181857bbb7601858531f66a1349 200001) =
    (false, true, true, false) := by decide

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文
第二十二条　违反本条例第二十条规定，由城镇排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80818199e72c4f019a56f6a682214a := inBand 2000000 10000000
theorem rule_ff80818199e72c4f019a56f6a682214a (fen : Nat) :
    fine_ff80818199e72c4f019a56f6a682214a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818199e72c4f019a56f6a682214a 1999999, fine_ff80818199e72c4f019a56f6a682214a 2000000, fine_ff80818199e72c4f019a56f6a682214a 10000000, fine_ff80818199e72c4f019a56f6a682214a 10000001) =
    (false, true, true, false) := by decide

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文
第四十五条　违反本条例第二十四条第二款规定，管理责任人未按照要求配置生活垃圾分类收集容器的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上一万元以下的罚款。
违反本条例第二十五条第一款规定，管理责任人未履行相应义务的，由城市管理部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a084e591d43507 := inBand 100000 1000000
theorem rule_ff8081819ff541ea01a084e591d43507 (fen : Nat) :
    fine_ff8081819ff541ea01a084e591d43507 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a084e591d43507 99999, fine_ff8081819ff541ea01a084e591d43507 100000, fine_ff8081819ff541ea01a084e591d43507 1000000, fine_ff8081819ff541ea01a084e591d43507 1000001) =
    (false, true, true, false) := by decide

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文
第二十五条　违反本条例第十五条规定，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，对畜禽养殖场（小区）处五千元以上三万元以下的罚款，对畜禽养殖户处二千元以上一万元以下的罚款，并报市、县（市、区）人民政府责令拆除或者关闭。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081818c24da9e018ca4c60e646705 := inBand 200000 1000000
theorem rule_ff8081818c24da9e018ca4c60e646705 (fen : Nat) :
    fine_ff8081818c24da9e018ca4c60e646705 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818c24da9e018ca4c60e646705 199999, fine_ff8081818c24da9e018ca4c60e646705 200000, fine_ff8081818c24da9e018ca4c60e646705 1000000, fine_ff8081818c24da9e018ca4c60e646705 1000001) =
    (false, true, true, false) := by decide

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文
第四十四条　违反本条例第三十八条第二款第一项、第二项、第三项、第四项规定，劝阻无效的，由风景名胜区管委会给予警告，处二十元以上二百元以下的罚款。
罚款区间 · 「二十元以上二百元以下的罚款」
-/
def fine_ff8081819b697220019b738701800de0 := inBand 2000 20000
theorem rule_ff8081819b697220019b738701800de0 (fen : Nat) :
    fine_ff8081819b697220019b738701800de0 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff8081819b697220019b738701800de0 1999, fine_ff8081819b697220019b738701800de0 2000, fine_ff8081819b697220019b738701800de0 20000, fine_ff8081819b697220019b738701800de0 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
