import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第十一条（节选）　已建成的城镇居住区未建设或者建设的配套养老服务设施不符合规定和标准的，所在地县（市）区人民政府应当通过新建、改建、购置、置换、租赁等方式，按照每百户建筑面积不低于十五平方米的标准补足养老服务设施。
分句条件义务
-/
def check_76b65bc62918_11 : Branch := ⟨.d, "已建成的城镇居住区未建设或者建设的配套养老服务设施不符合规定和标准的", "所在地县（市）区人民政府", "通过新建、改建、购置、置换、租赁等方式，按照每百户建筑面积不低于十五平方米的标准补足养老服务设施", ""⟩
theorem rule_76b65bc62918_11 (e) :
    evaluate check_76b65bc62918_11 e = .opposed ↔ Violated check_76b65bc62918_11 e :=
  conflict_iff _ _
example : tests check_76b65bc62918_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第十二条（节选）　验收合格后，建设单位应当与街道（乡镇）办理移交手续。
分句条件义务
-/
def check_76b65bc62918_12 : Branch := ⟨.d, "验收合格后", "建设单位", "与街道（乡镇）办理移交手续", ""⟩
theorem rule_76b65bc62918_12 (e) :
    evaluate check_76b65bc62918_12 e = .opposed ↔ Violated check_76b65bc62918_12 e :=
  conflict_iff _ _
example : tests check_76b65bc62918_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第五十一条（节选）　需要缴纳供水、供电、供气、供暖等城市基础设施配套费的，应当予以减免。
分句条件义务
-/
def check_76b65bc62918_51 : Branch := ⟨.d, "需要缴纳供水、供电、供气、供暖等城市基础设施配套费的", "", "予以减免", ""⟩
theorem rule_76b65bc62918_51 (e) :
    evaluate check_76b65bc62918_51 e = .opposed ↔ Violated check_76b65bc62918_51 e :=
  conflict_iff _ _
example : tests check_76b65bc62918_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第二十九条（节选）　建设单位或者个人应当按照乡村建设规划许可的内容进行建设，不得擅自变更；
义务与禁止
-/
def check_afed4ad3c930_29 : Branch := ⟨.db, "", "建设单位或者个人", "按照乡村建设规划许可的内容进行建设", "擅自变更"⟩
theorem rule_afed4ad3c930_29 (e) :
    evaluate check_afed4ad3c930_29 e = .opposed ↔ Violated check_afed4ad3c930_29 e :=
  conflict_iff _ _
example : tests check_afed4ad3c930_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三十五条（节选）　设计、施工、监理等相关单位应当对其业务活动中发现的违法行为及时予以劝阻或者制止，并不得参与和协助违法建设活动。
义务与禁止
-/
def check_afed4ad3c930_35 : Branch := ⟨.db, "", "设计、施工、监理等相关单位", "对其业务活动中发现的违法行为及时予以劝阻或者制止", "参与和协助违法建设活动"⟩
theorem rule_afed4ad3c930_35 (e) :
    evaluate check_afed4ad3c930_35 e = .opposed ↔ Violated check_afed4ad3c930_35 e :=
  conflict_iff _ _
example : tests check_afed4ad3c930_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四十八条（节选）　被监督检查的单位或者个人应当配合，不得妨碍或者阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_afed4ad3c930_48 : Branch := ⟨.db, "", "被监督检查的单位或者个人", "配合", "妨碍或者阻挠依法进行的监督检查活动"⟩
theorem rule_afed4ad3c930_48 (e) :
    evaluate check_afed4ad3c930_48 e = .opposed ↔ Violated check_afed4ad3c930_48 e :=
  conflict_iff _ _
example : tests check_afed4ad3c930_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第九条（节选）　供热管网敷设涉及市政等公共设施的，供热单位应当在施工前向市政工程行政管理部门办理有关手续，按规定缴纳城市道路挖掘修复费等费用。
分句条件义务
-/
def check_428261599381_9 : Branch := ⟨.d, "供热管网敷设涉及市政等公共设施的", "供热单位", "在施工前向市政工程行政管理部门办理有关手续，按规定缴纳城市道路挖掘修复费等费用", ""⟩
theorem rule_428261599381_9 (e) :
    evaluate check_428261599381_9 e = .opposed ↔ Violated check_428261599381_9 e :=
  conflict_iff _ _
example : tests check_428261599381_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第十六条（节选）　影响供热设施运行和安全的，应当与供热单位协商确定相应的保护措施。
分句条件义务
-/
def check_428261599381_16 : Branch := ⟨.d, "影响供热设施运行和安全的", "", "与供热单位协商确定相应的保护措施", ""⟩
theorem rule_428261599381_16 (e) :
    evaluate check_428261599381_16 e = .opposed ↔ Violated check_428261599381_16 e :=
  conflict_iff _ _
example : tests check_428261599381_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第十九条（节选）　供热单位应当按照供热许可证规定的范围供热，不得擅自转让供热许可证。
义务与禁止
-/
def check_428261599381_19 : Branch := ⟨.db, "", "供热单位", "按照供热许可证规定的范围供热", "擅自转让供热许可证"⟩
theorem rule_428261599381_19 (e) :
    evaluate check_428261599381_19 e = .opposed ↔ Violated check_428261599381_19 e :=
  conflict_iff _ _
example : tests check_428261599381_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第三十八条（节选）　在作出定价决定后，应当通过新闻媒体向社会公布定价决定，并说明对听证会各方面主要意见采纳情况及其理由。
条件下的两项义务
-/
def check_428261599381_38 : Branch := ⟨.dd, "在作出定价决定后", "", "通过新闻媒体向社会公布定价决定", "说明对听证会各方面主要意见采纳情况及其理由"⟩
theorem rule_428261599381_38 (e) :
    evaluate check_428261599381_38 e = .opposed ↔ Violated check_428261599381_38 e :=
  conflict_iff _ _
example : tests check_428261599381_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第四十一条（节选）　抢修后，现场人员应当在抢修单上签字，并共同做好用户财产安全保障工作。
条件下的两项义务
-/
def check_428261599381_41 : Branch := ⟨.dd, "抢修后", "现场人员", "在抢修单上签字", "共同做好用户财产安全保障工作"⟩
theorem rule_428261599381_41 (e) :
    evaluate check_428261599381_41 e = .opposed ↔ Violated check_428261599381_41 e :=
  conflict_iff _ _
example : tests check_428261599381_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第四十二条（节选）　实施应急接管的，应当听取被接管方的陈述与申辩，并在其供热范围内公告。
条件下的两项义务
-/
def check_428261599381_42 : Branch := ⟨.dd, "实施应急接管的", "", "听取被接管方的陈述与申辩", "在其供热范围内公告"⟩
theorem rule_428261599381_42 (e) :
    evaluate check_428261599381_42 e = .opposed ↔ Violated check_428261599381_42 e :=
  conflict_iff _ _
example : tests check_428261599381_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第十三条（节选）　业主要求承租车位、车库的，建设单位应当予以出租。
分句条件义务
-/
def check_29cafb5215a4_13 : Branch := ⟨.d, "业主要求承租车位、车库的", "建设单位", "予以出租", ""⟩
theorem rule_29cafb5215a4_13 (e) :
    evaluate check_29cafb5215a4_13 e = .opposed ↔ Violated check_29cafb5215a4_13 e :=
  conflict_iff _ _
example : tests check_29cafb5215a4_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第二十一条（节选）　公共建筑的停车设施具备安全、管理条件的，应当将停车设施向社会开放，并实行有偿使用。
条件下的两项义务
-/
def check_29cafb5215a4_21 : Branch := ⟨.dd, "公共建筑的停车设施具备安全、管理条件的", "", "将停车设施向社会开放", "实行有偿使用"⟩
theorem rule_29cafb5215a4_21 (e) :
    evaluate check_29cafb5215a4_21 e = .opposed ↔ Violated check_29cafb5215a4_21 e :=
  conflict_iff _ _
example : tests check_29cafb5215a4_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第七条（节选）　村（居）民委员会收到气象主管机构所属气象台站提供的灾害性天气预报、气象灾害预警信号后，应当利用多种有效方式及时向辖区内的公众传播，并协助做好预警信息传播设施的日常维护等工作。
条件下的两项义务
-/
def check_a57559c58517_7 : Branch := ⟨.dd, "村（居）民委员会收到气象主管机构所属气象台站提供的灾害性天气预报、气象灾害预警信号后", "", "利用多种有效方式及时向辖区内的公众传播", "协助做好预警信息传播设施的日常维护等工作"⟩
theorem rule_a57559c58517_7 (e) :
    evaluate check_a57559c58517_7 e = .opposed ↔ Violated check_a57559c58517_7 e :=
  conflict_iff _ _
example : tests check_a57559c58517_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第十七条（节选）　暴雨、暴雪、台风等气象灾害红色预警信号生效期间，全市各级各类学校（幼儿园）、校外培训机构应当按照当地人民政府有关规定采取停课等措施；
分句条件义务
-/
def check_a57559c58517_17 : Branch := ⟨.d, "暴雨、暴雪、台风等气象灾害红色预警信号生效期间", "全市各级各类学校（幼儿园）、校外培训机构", "按照当地人民政府有关规定采取停课等措施", ""⟩
theorem rule_a57559c58517_17 (e) :
    evaluate check_a57559c58517_17 e = .opposed ↔ Violated check_a57559c58517_17 e :=
  conflict_iff _ _
example : tests check_a57559c58517_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第三十条（节选）　护堤护岸林木需要更新或者间伐的，应当依法办理采伐许可手续，并按照规定进行补种。
条件下的两项义务
-/
def check_094012389146_30 : Branch := ⟨.dd, "护堤护岸林木需要更新或者间伐的", "", "依法办理采伐许可手续", "按照规定进行补种"⟩
theorem rule_094012389146_30 (e) :
    evaluate check_094012389146_30 e = .opposed ↔ Violated check_094012389146_30 e :=
  conflict_iff _ _
example : tests check_094012389146_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第十八条（节选）　任何单位和个人不得侵占和损坏自然保护区的保护和管理设施，不得擅自移动自然保护区的界标和依法设置的自然保护区的标志。
两项禁止
-/
def check_402e035083e1_18 : Branch := ⟨.bb, "", "任何单位和个人", "侵占和损坏自然保护区的保护和管理设施", "擅自移动自然保护区的界标和依法设置的自然保护区的标志"⟩
theorem rule_402e035083e1_18 (e) :
    evaluate check_402e035083e1_18 e = .opposed ↔ Violated check_402e035083e1_18 e :=
  conflict_iff _ _
example : tests check_402e035083e1_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
