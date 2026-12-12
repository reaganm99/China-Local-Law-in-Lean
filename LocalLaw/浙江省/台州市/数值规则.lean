import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文
第十三条　企业认为市公共信用工作机构记载的其市场信用信息存在错误、遗漏或者侵犯商业秘密等合法权益的，可以向市公共信用工作机构提出书面异议申请，并说明理由。
市公共信用工作机构应当在收到异议申请后对信息进行异议标注，并立即进行信息比对。
市公共信用信息平台记载的信息与信息提供单位提供的信息不一致的，市公共信用工作机构应当自收到异议申请之日起二个工作日内予以更正，并告知异议申请人。
市公共信用信息平台记载的信息与信息提供单位提供的信息一致的，市公共信用工作机构应当自收到异议申请之日起二个工作日内通知信息提供单位进行核查，并中止披露该信息。信息提供单位应当自收到核查通知之日起五个工作日内回复核查结果。异议成立的，市公共信用工作机构应当在收到核查结果之日起二个工作日内予以更正；对信息的真实性存在争议或者无法核实的，应当立即终止披露该信息，并将处理结果告知异议申请人。
期限余量 · 「自收到核查通知之日起五个工作日内」
-/
def left_ff80808171b9f1300171c565239e0827 := remaining .workday 5
theorem rule_ff80808171b9f1300171c565239e0827 (used : Nat) :
    (∃ r : Int, left_ff80808171b9f1300171c565239e0827 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80808171b9f1300171c565239e0827 .workday 4, left_ff80808171b9f1300171c565239e0827 .workday 5, left_ff80808171b9f1300171c565239e0827 .workday 6, left_ff80808171b9f1300171c565239e0827 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文
第十一条　传统村落保护发展规划报市、县（市）人民政府批准。保护发展规划报送审批前应当经村民会议或者村民代表会议讨论同意，并由乡（镇）人民政府、街道办事处将保护发展规划草案予以公告，公告期限不少于三十日。保护发展规划批准后，乡（镇）人民政府、街道办事处应当自批准之日起二十日内向社会公布。保护发展规划批准前，应当妥善协调影响村落传统风貌的建设活动。
期限余量 · 「自批准之日起二十日内」
-/
def left_2c90e5ba688825240168e5a5b7c50d4a := remaining .day 20
theorem rule_2c90e5ba688825240168e5a5b7c50d4a (used : Nat) :
    (∃ r : Int, left_2c90e5ba688825240168e5a5b7c50d4a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5ba688825240168e5a5b7c50d4a .day 19, left_2c90e5ba688825240168e5a5b7c50d4a .day 20, left_2c90e5ba688825240168e5a5b7c50d4a .day 21, left_2c90e5ba688825240168e5a5b7c50d4a .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文
第二十二条　养犬地发生变更的，应当自变更之日起十五日内申请变更养犬登记。
犬牌、免疫牌遗失或者损毁的，养犬人应当在十五日内申请补办。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff8081817dc68c03017de15e00ac2f64 := remaining .day 15
theorem rule_ff8081817dc68c03017de15e00ac2f64 (used : Nat) :
    (∃ r : Int, left_ff8081817dc68c03017de15e00ac2f64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817dc68c03017de15e00ac2f64 .day 14, left_ff8081817dc68c03017de15e00ac2f64 .day 15, left_ff8081817dc68c03017de15e00ac2f64 .day 16, left_ff8081817dc68c03017de15e00ac2f64 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文
第四十八条　市人民代表大会常务委员会应当在地方性法规公布之日起十五日内，将公布的地方性法规的公告及法规文本和有关材料报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「十五日内」
-/
def left_4028abcc6127779301612810849a50e6 := remaining .day 15
theorem rule_4028abcc6127779301612810849a50e6 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612810849a50e6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612810849a50e6 .day 14, left_4028abcc6127779301612810849a50e6 .day 15, left_4028abcc6127779301612810849a50e6 .day 16, left_4028abcc6127779301612810849a50e6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文
第三十八条　商品交易市场的举办者应当设置垃圾收集容器，及时清理垃圾，保持周围环境整洁。
违反前款规定的，责令限期改正；逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_4028abcc6127779301612810880750ea := inBand 200000 2000000
theorem rule_4028abcc6127779301612810880750ea (fen : Nat) :
    fine_4028abcc6127779301612810880750ea fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc6127779301612810880750ea 199999, fine_4028abcc6127779301612810880750ea 200000, fine_4028abcc6127779301612810880750ea 2000000, fine_4028abcc6127779301612810880750ea 2000001) =
    (false, true, true, false) := by decide

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文
第三十七条　城市轨道交通运营单位应当建立乘客投诉处理机制，并向社会公开。
城市轨道交通运营单位应当自收到乘客投诉之日起七个工作日内作出答复。乘客对答复有异议或者运营单位未答复的，可以向市交通运输主管部门申诉，乘客也可以直接向市交通运输主管部门投诉。市交通运输主管部门应当自收到申诉或者投诉之日起七个工作日内作出答复。
期限余量 · 「自收到乘客投诉之日起七个工作日内」
-/
def left_ff808181927f0931019449c4ff030fc6 := remaining .workday 7
theorem rule_ff808181927f0931019449c4ff030fc6 (used : Nat) :
    (∃ r : Int, left_ff808181927f0931019449c4ff030fc6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181927f0931019449c4ff030fc6 .workday 6, left_ff808181927f0931019449c4ff030fc6 .workday 7, left_ff808181927f0931019449c4ff030fc6 .workday 8, left_ff808181927f0931019449c4ff030fc6 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文
第十六条　出租人应当自房屋出租之日起三个工作日内按照《浙江省居住房屋出租登记管理办法》规定的要求和方式，向公安机关或者受委托的流动人口服务管理机构报送信息。已设立居住出租房屋“旅馆式”服务管理平台的村、社区，出租人可以向服务管理平台报送，并通过服务管理平台转报至登记机关、有关部门以及乡（镇）人民政府或者街道办事处。公安机关居住房屋出租登记信息和住房城乡建设管理部门房屋租赁报备信息应当实现互通共享。
乡（镇）人民政府或者街道办事处应当自出租信息登记之日起三个工作日内指派工作人员对居住出租房屋进行安全检查，并一次性书面告知出租人、承租人应当遵守的规定和居住出租房屋的安全要求。现场检查工作人员应当出示工作证件。
乡（镇）人民政府或者街道办事处经现场检查，发现居住出租房屋存在安全隐患的，应当书面一次性告知出租人，督促及时整改或者抄告有关部门依法处理。
期限余量 · 「自出租信息登记之日起三个工作日内」
-/
def left_2c90e5b96a292396016a6d46233307b2 := remaining .workday 3
theorem rule_2c90e5b96a292396016a6d46233307b2 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016a6d46233307b2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_2c90e5b96a292396016a6d46233307b2 .workday 2, left_2c90e5b96a292396016a6d46233307b2 .workday 3, left_2c90e5b96a292396016a6d46233307b2 .workday 4, left_2c90e5b96a292396016a6d46233307b2 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffdb6eb422918
原文
第四十五条　居家养老服务机构、居家养老服务从业人员违反本条例第四十条第二款规定，歧视、侮辱、虐待老年人或者实施其他侵害老年人人身和财产权益行为的，由民政部门责令改正，给予警告；情节严重的，对机构处三千元以上三万元以下罚款；构成违反治安管理行为的,依照《中华人民共和国治安管理处罚法》的有关规定处罚。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081817fd98341017ffdb6eb422918 := inBand 300000 3000000
theorem rule_ff8081817fd98341017ffdb6eb422918 (fen : Nat) :
    fine_ff8081817fd98341017ffdb6eb422918 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081817fd98341017ffdb6eb422918 299999, fine_ff8081817fd98341017ffdb6eb422918 300000, fine_ff8081817fd98341017ffdb6eb422918 3000000, fine_ff8081817fd98341017ffdb6eb422918 3000001) =
    (false, true, true, false) := by decide

/- 《台州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
原文
第二十九条　违反本条例第八条第四项规定，从建（构）筑物内向外抛撒物品的，由综合行政执法部门责令改正，可以处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_ff80808174bf92f101751add57073005 := inBand 5000 50000
theorem rule_ff80808174bf92f101751add57073005 (fen : Nat) :
    fine_ff80808174bf92f101751add57073005 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff80808174bf92f101751add57073005 4999, fine_ff80808174bf92f101751add57073005 5000, fine_ff80808174bf92f101751add57073005 50000, fine_ff80808174bf92f101751add57073005 50001) =
    (false, true, true, false) := by decide

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文
第三十三条　违反本条例第十八条第二款第三项规定，擅自设置、移动、拆除、涂改、损毁资源标志的，由文化旅游主管部门责令限期改正；逾期不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff80818187c29b5001881ea69c405751 := inBand 20000 200000
theorem rule_ff80818187c29b5001881ea69c405751 (fen : Nat) :
    fine_ff80818187c29b5001881ea69c405751 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80818187c29b5001881ea69c405751 19999, fine_ff80818187c29b5001881ea69c405751 20000, fine_ff80818187c29b5001881ea69c405751 200000, fine_ff80818187c29b5001881ea69c405751 200001) =
    (false, true, true, false) := by decide

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文
第二十六条　业主大会会议选举产生新一届业主委员会的，原业主委员会及其成员应当自新一届业主委员会履职之日起十日内将其保管的有关财务凭证、档案等文件资料、印章以及其他属于全体业主所有的财物移交新一届业主委员会。
业主委员会成员职务终止的，应当自终止之日起三日内将其保管的有关财务凭证、档案等文件资料、印章以及其他属于全体业主所有的财物移交业主委员会。
期限余量 · 「自新一届业主委员会履职之日起十日内」
-/
def left_ff8081819dba131e019dce11a3f83c5c := remaining .day 10
theorem rule_ff8081819dba131e019dce11a3f83c5c (used : Nat) :
    (∃ r : Int, left_ff8081819dba131e019dce11a3f83c5c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819dba131e019dce11a3f83c5c .day 9, left_ff8081819dba131e019dce11a3f83c5c .day 10, left_ff8081819dba131e019dce11a3f83c5c .day 11, left_ff8081819dba131e019dce11a3f83c5c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文
第二十三条　有下列情形之一的，鼓励电梯管理责任人委托特种设备检验、检测机构开展电梯安全评估：
（一）电梯故障频率较高、影响正常使用的；
（二）使用年限超过十五年，期间未经重大修理、改造的；
（三）对需要进行重大修理、改造或者更新存有争议的；
（四）法律、法规规定需要进行安全评估的其他情形。
特种设备检验、检测机构应当自接受委托之日起十五个工作日内出具评估结论。
期限余量 · 「自接受委托之日起十五个工作日内」
-/
def left_2c90e5b96165a7f1016168d003f000c2 := remaining .workday 15
theorem rule_2c90e5b96165a7f1016168d003f000c2 (used : Nat) :
    (∃ r : Int, left_2c90e5b96165a7f1016168d003f000c2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_2c90e5b96165a7f1016168d003f000c2 .workday 14, left_2c90e5b96165a7f1016168d003f000c2 .workday 15, left_2c90e5b96165a7f1016168d003f000c2 .workday 16, left_2c90e5b96165a7f1016168d003f000c2 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文
第二十六条　违反本条例第十二条第一款第二项规定，在饮用水水源保护区内从事养殖户规模的养殖活动的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处一千元以上五千元以下的罚款，并依法报请县级以上人民政府责令拆除或者关闭。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819073506301907c9d646d5cf3 := inBand 100000 500000
theorem rule_ff8081819073506301907c9d646d5cf3 (fen : Nat) :
    fine_ff8081819073506301907c9d646d5cf3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819073506301907c9d646d5cf3 99999, fine_ff8081819073506301907c9d646d5cf3 100000, fine_ff8081819073506301907c9d646d5cf3 500000, fine_ff8081819073506301907c9d646d5cf3 500001) =
    (false, true, true, false) := by decide

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文
第二十四条　违反本条例第十条第三项至第六项规定的，由临海市文物行政部门责令改正，可以处一千元以上一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817c92ddac017ca1a9c0b17707 := inBand 1000000 10000000
theorem rule_ff8081817c92ddac017ca1a9c0b17707 (fen : Nat) :
    fine_ff8081817c92ddac017ca1a9c0b17707 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817c92ddac017ca1a9c0b17707 999999, fine_ff8081817c92ddac017ca1a9c0b17707 1000000, fine_ff8081817c92ddac017ca1a9c0b17707 10000000, fine_ff8081817c92ddac017ca1a9c0b17707 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
