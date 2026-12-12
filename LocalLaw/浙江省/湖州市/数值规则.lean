import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文
第五条　国家机关、社会团体、企业事业组织和公民认为乡镇街道行政规范性文件有本规定第六条所列不适当情形之一的，可以书面提出审查建议，由乡镇人民代表大会主席团、人大街道工委予以具体研究。审查结果应当及时向提起人反馈。
收到应当由其他机关处理的审查建议，乡镇人民代表大会主席团、人大街道工委应当自收到之日起五个工作日内移送有关机关，或者告知审查建议提起人向有关机关提出。
乡镇人民代表大会主席团、人大街道工委根据需要，结合执法检查、监督推进地方性法规实施、办理人大代表议案等工作，可以依法对乡镇街道行政规范性文件开展专项审查工作。
乡镇人民代表大会主席团、人大街道工委可以建立备案审查区域协同工作机制，对跨行政区域联合制定的或者涉及跨行政区域事项的乡镇街道行政规范性文件开展联合审查工作。
期限余量 · 「自收到之日起五个工作日内」
-/
def left_ff808181971b83ab0197cf1bc33e771b := remaining .workday 5
theorem rule_ff808181971b83ab0197cf1bc33e771b (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab0197cf1bc33e771b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181971b83ab0197cf1bc33e771b .workday 4, left_ff808181971b83ab0197cf1bc33e771b .workday 5, left_ff808181971b83ab0197cf1bc33e771b .workday 6, left_ff808181971b83ab0197cf1bc33e771b .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
原文
第十七条　本规定公布前已经取得犬牌的超过限养数量的非禁养犬只，养犬人可以申请办理犬只准养登记。鼓励养犬人减少养犬数量，综合行政执法等部门加强指导和服务。
本规定公布前已经饲养的禁养犬只，由养犬人自本规定施行之日起九十日内自行处理。
期限余量 · 「自本规定施行之日起九十日内」
-/
def left_ff8081817ddb1774017de15ab09b0e61 := remaining .day 90
theorem rule_ff8081817ddb1774017de15ab09b0e61 (used : Nat) :
    (∃ r : Int, left_ff8081817ddb1774017de15ab09b0e61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081817ddb1774017de15ab09b0e61 .day 89, left_ff8081817ddb1774017de15ab09b0e61 .day 90, left_ff8081817ddb1774017de15ab09b0e61 .day 91, left_ff8081817ddb1774017de15ab09b0e61 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文
第三十条　违反本条例第十五条第四项规定，入场销售者使用照明等设施明显改变食用农产品真实色泽等感官性状误导消费者的，由市场监督管理部门责令改正，给予警告；拒不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808181927f0e7b0196c881129e4f90 := inBand 500000 3000000
theorem rule_ff808181927f0e7b0196c881129e4f90 (fen : Nat) :
    fine_ff808181927f0e7b0196c881129e4f90 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181927f0e7b0196c881129e4f90 499999, fine_ff808181927f0e7b0196c881129e4f90 500000, fine_ff808181927f0e7b0196c881129e4f90 3000000, fine_ff808181927f0e7b0196c881129e4f90 3000001) =
    (false, true, true, false) := by decide

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文
第四十八条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布的地方性法规的公告及地方性法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「十五日内」
-/
def left_ff80808174bf97d20174cd5eddab0833 := remaining .day 15
theorem rule_ff80808174bf97d20174cd5eddab0833 (used : Nat) :
    (∃ r : Int, left_ff80808174bf97d20174cd5eddab0833 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808174bf97d20174cd5eddab0833 .day 14, left_ff80808174bf97d20174cd5eddab0833 .day 15, left_ff80808174bf97d20174cd5eddab0833 .day 16, left_ff80808174bf97d20174cd5eddab0833 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文
第十八条　城乡社区体育健身设施管理单位违反本规定第十一条第一款，未履行日常管理职责的，由体育主管部门责令改正。
任何单位和个人侵占、破坏行政村（社区）级公共体育健身设施的，由体育主管部门会同有关部门予以制止，责令改正，并可处实际损失五倍以下的罚款。
任何单位和个人擅自占用居民住宅区体育健身场地，损害业主共同利益的，或者擅自改变居民住宅区配套建设的业主共有体育健身设施用途的，由住房和城乡建设主管部门责令限期改正，给予警告，对个人处一千元以上一万元以下的罚款，对单位处五万元以上二十万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181927f0e7b0196578ef30e5675 := inBand 100000 1000000
theorem rule_ff808181927f0e7b0196578ef30e5675 (fen : Nat) :
    fine_ff808181927f0e7b0196578ef30e5675 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181927f0e7b0196578ef30e5675 99999, fine_ff808181927f0e7b0196578ef30e5675 100000, fine_ff808181927f0e7b0196578ef30e5675 1000000, fine_ff808181927f0e7b0196578ef30e5675 1000001) =
    (false, true, true, false) := by decide

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文
第十四条　企业事业单位和其他生产经营者向大气排放污染物的，应当按照国家有关规定设置用于大气污染物排放现场监测的采样孔和采样平台。
违反前款规定，未按照国家有关规定设置采样平台的，由生态环境主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab801a06b28a66c329e := inBand 1000000 5000000
theorem rule_ff8081819ff54ab801a06b28a66c329e (fen : Nat) :
    fine_ff8081819ff54ab801a06b28a66c329e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06b28a66c329e 999999, fine_ff8081819ff54ab801a06b28a66c329e 1000000, fine_ff8081819ff54ab801a06b28a66c329e 5000000, fine_ff8081819ff54ab801a06b28a66c329e 5000001) =
    (false, true, true, false) := by decide

/- 《湖州市太湖溇港世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1
原文
第二十一条　违反本条例第十三条第一项规定，在太湖溇港遗产保护区内擅自占用、填埋、阻塞、开挖溇港、横塘、湖漾的，由水行政主管部门依照水、河道管理法律法规的相关规定从重处罚。
违反本条例第十三条第二项规定，擅自移动、遮挡、涂改或者损毁太湖溇港遗产保护标志、界桩的，由水行政主管部门责令限期改正；逾期不改正的，对个人处五百元以上五千元以下罚款，对单位处二千元以上二万元以下罚款。
违反本条例第十三条第三项规定，在核心保护区内建设住宅、商业用房、办公用房、厂房的，由水行政主管部门责令停止违法行为，限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818181a9352f0181b8a5400249a1 := inBand 1000000 5000000
theorem rule_ff80818181a9352f0181b8a5400249a1 (fen : Nat) :
    fine_ff80818181a9352f0181b8a5400249a1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818181a9352f0181b8a5400249a1 999999, fine_ff80818181a9352f0181b8a5400249a1 1000000, fine_ff80818181a9352f0181b8a5400249a1 5000000, fine_ff80818181a9352f0181b8a5400249a1 5000001) =
    (false, true, true, false) := by decide

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文
第四十三条　违反本条例第二十一条第三款规定，居家养老服务机构和相关从业人员侵害老年人合法权益的，由民政部门责令改正，予以警告；情节严重的，对机构处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081818364d9f6018419a1b4d93650 := inBand 300000 3000000
theorem rule_ff8081818364d9f6018419a1b4d93650 (fen : Nat) :
    fine_ff8081818364d9f6018419a1b4d93650 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081818364d9f6018419a1b4d93650 299999, fine_ff8081818364d9f6018419a1b4d93650 300000, fine_ff8081818364d9f6018419a1b4d93650 3000000, fine_ff8081818364d9f6018419a1b4d93650 3000001) =
    (false, true, true, false) := by decide

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文
第二十六条　农贸市场举办者应当及时清扫经营场所外区域和配套停车场地，保持地面干净、整洁。
违反前款规定的，责令限期改正；逾期不改正的，处五百元以上三千元以下的罚款。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def fine_ff8081819ff541ea01a06b2975734178 := inBand 50000 300000
theorem rule_ff8081819ff541ea01a06b2975734178 (fen : Nat) :
    fine_ff8081819ff541ea01a06b2975734178 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081819ff541ea01a06b2975734178 49999, fine_ff8081819ff541ea01a06b2975734178 50000, fine_ff8081819ff541ea01a06b2975734178 300000, fine_ff8081819ff541ea01a06b2975734178 300001) =
    (false, true, true, false) := by decide

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文
第三十二条　违反本条例第十五条规定，在城市、镇建成区的禁止水域内进行洗澡、游泳、洗涤、捕捞等活动的，由综合行政执法部门责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a06b29a44e32b9 := inBand 5000 20000
theorem rule_ff8081819ff54ab801a06b29a44e32b9 (fen : Nat) :
    fine_ff8081819ff54ab801a06b29a44e32b9 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a06b29a44e32b9 4999, fine_ff8081819ff54ab801a06b29a44e32b9 5000, fine_ff8081819ff54ab801a06b29a44e32b9 20000, fine_ff8081819ff54ab801a06b29a44e32b9 20001) =
    (false, true, true, false) := by decide

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文
第二十二条　违反本规定第十六条第一项，违反桑基鱼塘系统保护与发展专项规划开挖、填埋鱼塘的，由农业农村主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
违反本规定第十六条第二项，毁坏塘基、桑树的，由农业农村主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
违反本规定第十六条第三项，擅自移动、遮挡、涂改、损毁标志、界桩的，由农业农村主管部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
违反本规定第十六条第四项，未按照桑基鱼塘系统保护与利用技术性规范开展种植养殖的，由农业农村主管部门责令改正。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818c24df58018cd8aebefc6610 := inBand 100000 1000000
theorem rule_ff8081818c24df58018cd8aebefc6610 (fen : Nat) :
    fine_ff8081818c24df58018cd8aebefc6610 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818c24df58018cd8aebefc6610 99999, fine_ff8081818c24df58018cd8aebefc6610 100000, fine_ff8081818c24df58018cd8aebefc6610 1000000, fine_ff8081818c24df58018cd8aebefc6610 1000001) =
    (false, true, true, false) := by decide

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文
第四十条　违反本条例第三十六条规定，破坏、损坏文化礼堂、公园、广场、长廊等公共设施的，由综合行政执法部门责令恢复原状，对单位处一千元以上一万元以下的罚款，对个人处一百元以上一千元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808081752b7d430175bb8874bf788f := inBand 100000 1000000
theorem rule_ff808081752b7d430175bb8874bf788f (fen : Nat) :
    fine_ff808081752b7d430175bb8874bf788f fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081752b7d430175bb8874bf788f 99999, fine_ff808081752b7d430175bb8874bf788f 100000, fine_ff808081752b7d430175bb8874bf788f 1000000, fine_ff808081752b7d430175bb8874bf788f 1000001) =
    (false, true, true, false) := by decide

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文
第三十条　违反本条例规定，侵占、破坏列入保护名录的建（构）筑物、实物、文献资料的，由文化广电旅游主管部门责令改正、恢复原状或者赔偿损失，可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff80818187c29b5001881ea3d08156ea := inBand 50000 500000
theorem rule_ff80818187c29b5001881ea3d08156ea (fen : Nat) :
    fine_ff80818187c29b5001881ea3d08156ea fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff80818187c29b5001881ea3d08156ea 49999, fine_ff80818187c29b5001881ea3d08156ea 50000, fine_ff80818187c29b5001881ea3d08156ea 500000, fine_ff80818187c29b5001881ea3d08156ea 500001) =
    (false, true, true, false) := by decide

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文
第二十条　业主大会可以在议事规则或者管理规约中规定，有下列情形之一的，业主委员会成员职务终止，由业主委员会予以公告：
（一）因物业转让、灭失等原因不再是业主的；
（二）因疾病或者其他原因难以履行职责的；
（三）因故意犯罪被依法追究刑事责任的；
（四）违反本条例第十八条禁止性规定的；
（五）以书面形式向业主大会或者业主委员会提出辞职的；
（六）一年内无故缺席两次以上业主委员会会议或者一年内累计缺席业主委员会会议三分之一以上次数的。
业主委员会成员自职务终止之日起三日内应当将其保管的档案资料、印章以及其他属于业主共有的财物等移交业主委员会。
期限余量 · 「自职务终止之日起三日内」
-/
def left_ff8081819dba1254019dcdfc1fea2f4a := remaining .day 3
theorem rule_ff8081819dba1254019dcdfc1fea2f4a (used : Nat) :
    (∃ r : Int, left_ff8081819dba1254019dcdfc1fea2f4a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819dba1254019dcdfc1fea2f4a .day 2, left_ff8081819dba1254019dcdfc1fea2f4a .day 3, left_ff8081819dba1254019dcdfc1fea2f4a .day 4, left_ff8081819dba1254019dcdfc1fea2f4a .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文
第七十六条　违反本条例第三十八条第二款规定，未按照有关要求安装扬尘视频监控设备和颗粒物在线监测设备，或者未按照有关要求与住房和城乡建设主管部门的监控设备联网的，由住房和城乡建设主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a06b294fc64177 := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a06b294fc64177 (fen : Nat) :
    fine_ff8081819ff541ea01a06b294fc64177 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06b294fc64177 999999, fine_ff8081819ff541ea01a06b294fc64177 1000000, fine_ff8081819ff541ea01a06b294fc64177 10000000, fine_ff8081819ff541ea01a06b294fc64177 10000001) =
    (false, true, true, false) := by decide

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文
第二十六条　违反本条例第九条规定，电梯交付使用后，电梯制造单位、维护保养单位以设置主板控制器密码等方式，影响电梯安全使用和维护保养的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_2c90e5ba6200715a0163fc5986ce713e := inBand 1000000 10000000
theorem rule_2c90e5ba6200715a0163fc5986ce713e (fen : Nat) :
    fine_2c90e5ba6200715a0163fc5986ce713e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_2c90e5ba6200715a0163fc5986ce713e 999999, fine_2c90e5ba6200715a0163fc5986ce713e 1000000, fine_2c90e5ba6200715a0163fc5986ce713e 10000000, fine_2c90e5ba6200715a0163fc5986ce713e 10000001) =
    (false, true, true, false) := by decide

/- 《湖州市禁止销售燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160
原文
第二十条　违反本规定第十三条规定存放烟花爆竹的，由公安部门没收违法存放的烟花爆竹，可以并处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819ff541ea01a06b28cf124160 := inBand 10000 50000
theorem rule_ff8081819ff541ea01a06b28cf124160 (fen : Nat) :
    fine_ff8081819ff541ea01a06b28cf124160 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a06b28cf124160 9999, fine_ff8081819ff541ea01a06b28cf124160 10000, fine_ff8081819ff541ea01a06b28cf124160 50000, fine_ff8081819ff541ea01a06b28cf124160 50001) =
    (false, true, true, false) := by decide

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文
第三十九条　违反本条例第二十二条第三款规定，船舶直接通往舷外的生活污水排放管路、阀门未铅封或者盲断的，由交通运输主管部门责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff541ea01a06b28f72e4168 := inBand 100000 1000000
theorem rule_ff8081819ff541ea01a06b28f72e4168 (fen : Nat) :
    fine_ff8081819ff541ea01a06b28f72e4168 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06b28f72e4168 99999, fine_ff8081819ff541ea01a06b28f72e4168 100000, fine_ff8081819ff541ea01a06b28f72e4168 1000000, fine_ff8081819ff541ea01a06b28f72e4168 1000001) =
    (false, true, true, false) := by decide

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文
第四十三条　企业和个人以提供虚假证明材料或者其他不正当手段,骗取绿色金融奖励补助资金的,由财政部门责令改正,追回奖励补助资金,给予警告,没收违法所得,并处被骗取资金百分之二十以上百分之五十以下罚款;对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817cbadfae017cc0b4bf271d29 := inBand 500000 5000000
theorem rule_ff8081817cbadfae017cc0b4bf271d29 (fen : Nat) :
    fine_ff8081817cbadfae017cc0b4bf271d29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817cbadfae017cc0b4bf271d29 499999, fine_ff8081817cbadfae017cc0b4bf271d29 500000, fine_ff8081817cbadfae017cc0b4bf271d29 5000000, fine_ff8081817cbadfae017cc0b4bf271d29 5000001) =
    (false, true, true, false) := by decide

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文
第四十六条　违反本条例第二十四条第三款规定，管线运营单位未定期对管线进行清（整）理，影响村容村貌的，由综合行政执法部门责令限期改正；逾期不改正的，对管线运营单位处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819ff541ea01a06b29210f416b := inBand 100000 1000000
theorem rule_ff8081819ff541ea01a06b29210f416b (fen : Nat) :
    fine_ff8081819ff541ea01a06b29210f416b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06b29210f416b 99999, fine_ff8081819ff541ea01a06b29210f416b 100000, fine_ff8081819ff541ea01a06b29210f416b 1000000, fine_ff8081819ff541ea01a06b29210f416b 1000001) =
    (false, true, true, false) := by decide

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文
第三十五条　违反本条例第三十条第三款规定，未按照管理办法规定，完整、及时、准确地向智慧停车云平台传输停车信息数据的，由综合行政执法部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081818ba42296018bd0e981403c2f := inBand 500000 2000000
theorem rule_ff8081818ba42296018bd0e981403c2f (fen : Nat) :
    fine_ff8081818ba42296018bd0e981403c2f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081818ba42296018bd0e981403c2f 499999, fine_ff8081818ba42296018bd0e981403c2f 500000, fine_ff8081818ba42296018bd0e981403c2f 2000000, fine_ff8081818ba42296018bd0e981403c2f 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
