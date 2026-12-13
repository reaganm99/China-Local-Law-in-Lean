import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第十五条（节选）　敦煌莫高窟重点保护区内不得新建永久性建筑物、构筑物；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c4892e7d977_15 : Rule :=
  ⟨"敦煌莫高窟重点保护区内", "本分句依上下文确定的适用主体", "", "新建永久性建筑物、构筑物", .ban⟩
theorem rule_5c4892e7d977_15 (e : Evidence) :
    review check_5c4892e7d977_15 e = outcome check_5c4892e7d977_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c4892e7d977_15.context = .yes ∧ e.party check_5c4892e7d977_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c4892e7d977_15.action = .yes ∧ qualification check_5c4892e7d977_15 e = .yes :=
  review_iff check_5c4892e7d977_15 e
example : tests check_5c4892e7d977_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第十七条（节选）　在敦煌莫高窟保护范围和建设控制地带内已有的污染文物及其环境的设施，应当限期治理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c4892e7d977_17 : Rule :=
  ⟨"在敦煌莫高窟保护范围和建设控制地带内已有的污染文物及其环境的设施，", "本分句依上下文确定的适用主体", "", "限期治理", .duty⟩
theorem rule_5c4892e7d977_17 (e : Evidence) :
    review check_5c4892e7d977_17 e = outcome check_5c4892e7d977_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c4892e7d977_17.context = .yes ∧ e.party check_5c4892e7d977_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c4892e7d977_17.action = .yes ∧ qualification check_5c4892e7d977_17 e = .yes :=
  review_iff check_5c4892e7d977_17 e
example : tests check_5c4892e7d977_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第十五条（节选）　专利发明人、设计人获得中国专利奖和甘肃专利奖的专利，可以作为其申报相应系列（专业）职称的业绩条件。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8fc664d59d5_15 : Rule :=
  ⟨"专利发明人、设计人获得中国专利奖和甘肃专利奖的专利，", "本分句依上下文确定的适用主体", "", "作为其申报相应系列（专业）职称的业绩条件", .choice⟩
theorem rule_a8fc664d59d5_15 (e : Evidence) :
    review check_a8fc664d59d5_15 e = outcome check_a8fc664d59d5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8fc664d59d5_15.context = .yes ∧ e.party check_a8fc664d59d5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8fc664d59d5_15.action = .yes ∧ qualification check_a8fc664d59d5_15 e = .yes :=
  review_iff check_a8fc664d59d5_15 e
example : tests check_a8fc664d59d5_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第三条（节选）　发展中医药应当遵循中医药发展规律，贯彻中西医并重的方针，坚持传承精华、守正创新，保持和发挥中医药特色和优势，运用现代科学技术，促进中医药理论和实践的发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67c369af68a3_3 : Rule :=
  ⟨"发展中医药", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，贯彻中西医并重的方针，坚持传承精华、守正创新，保持和发挥中医药特色和优势，运用现代科学技术，促进中医药理论和实践的发展", .duty⟩
theorem rule_67c369af68a3_3 (e : Evidence) :
    review check_67c369af68a3_3 e = outcome check_67c369af68a3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c369af68a3_3.context = .yes ∧ e.party check_67c369af68a3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c369af68a3_3.action = .yes ∧ qualification check_67c369af68a3_3 e = .yes :=
  review_iff check_67c369af68a3_3 e
example : tests check_67c369af68a3_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第十条（节选）　政府举办的中医医疗机构，其规模和等级标准应当符合国家有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67c369af68a3_10 : Rule :=
  ⟨"政府举办的中医医疗机构", "其规模和等级标准", "", "符合国家有关规定", .duty⟩
theorem rule_67c369af68a3_10 (e : Evidence) :
    review check_67c369af68a3_10 e = outcome check_67c369af68a3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c369af68a3_10.context = .yes ∧ e.party check_67c369af68a3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c369af68a3_10.action = .yes ∧ qualification check_67c369af68a3_10 e = .yes :=
  review_iff check_67c369af68a3_10 e
example : tests check_67c369af68a3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第十二条（节选）　从事中医医疗活动的人员应当依法通过中医医师资格考试取得中医医师资格，并进行执业注册。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67c369af68a3_12 : Rule :=
  ⟨"从事中医医疗活动的人员", "从事中医医疗活动的人员", "依法", "通过中医医师资格考试取得中医医师资格，并进行执业注册", .duty⟩
theorem rule_67c369af68a3_12 (e : Evidence) :
    review check_67c369af68a3_12 e = outcome check_67c369af68a3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c369af68a3_12.context = .yes ∧ e.party check_67c369af68a3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c369af68a3_12.action = .yes ∧ qualification check_67c369af68a3_12 e = .yes :=
  review_iff check_67c369af68a3_12 e
example : tests check_67c369af68a3_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第二十二条（节选）　中药材的种植养殖、采集、储藏、初加工、包装、仓储、运输和中药饮片加工炮制等应当符合有关技术规范、标准和管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67c369af68a3_22 : Rule :=
  ⟨"中药材的种植养殖、采集、储藏、初加工、包装、仓储、运输和中药饮片加工炮制等", "本分句依上下文确定的适用主体", "", "符合有关技术规范、标准和管理规定", .duty⟩
theorem rule_67c369af68a3_22 (e : Evidence) :
    review check_67c369af68a3_22 e = outcome check_67c369af68a3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c369af68a3_22.context = .yes ∧ e.party check_67c369af68a3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c369af68a3_22.action = .yes ∧ qualification check_67c369af68a3_22 e = .yes :=
  review_iff check_67c369af68a3_22 e
example : tests check_67c369af68a3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第四十条（节选）　县级以上人民政府应当支持对本行政区域内中医药古籍文献、名老中医的学术思想和诊疗经验、秘方，以及民间中医药技术方法、炮制工艺等进行保护、整理、开发；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67c369af68a3_40 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "支持对本行政区域内中医药古籍文献、名老中医的学术思想和诊疗经验、秘方，以及民间中医药技术方法、炮制工艺等进行保护、整理、开发", .duty⟩
theorem rule_67c369af68a3_40 (e : Evidence) :
    review check_67c369af68a3_40 e = outcome check_67c369af68a3_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c369af68a3_40.context = .yes ∧ e.party check_67c369af68a3_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c369af68a3_40.action = .yes ∧ qualification check_67c369af68a3_40 e = .yes :=
  review_iff check_67c369af68a3_40 e
example : tests check_67c369af68a3_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第五十条（节选）　市级人民政府有关部门应当按照国家规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围，制定基本医疗保险支付政策，推进中医药适宜技术和优势病种支付方式改革。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67c369af68a3_50 : Rule :=
  ⟨"市级人民政府有关部门", "市级人民政府有关部门", "", "按照国家规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围，制定基本医疗保险支付政策，推进中医药适宜技术和优势病种支付方式改革", .duty⟩
theorem rule_67c369af68a3_50 (e : Evidence) :
    review check_67c369af68a3_50 e = outcome check_67c369af68a3_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c369af68a3_50.context = .yes ∧ e.party check_67c369af68a3_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c369af68a3_50.action = .yes ∧ qualification check_67c369af68a3_50 e = .yes :=
  review_iff check_67c369af68a3_50 e
example : tests check_67c369af68a3_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第五十一条（节选）　开展法律、行政法规规定的与中医药有关的评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参加。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67c369af68a3_51 : Rule :=
  ⟨"开展法律、行政法规规定的与中医药有关的评审、评估、鉴定活动，", "本分句依上下文确定的适用主体", "", "成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参加", .duty⟩
theorem rule_67c369af68a3_51 (e : Evidence) :
    review check_67c369af68a3_51 e = outcome check_67c369af68a3_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c369af68a3_51.context = .yes ∧ e.party check_67c369af68a3_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c369af68a3_51.action = .yes ∧ qualification check_67c369af68a3_51 e = .yes :=
  review_iff check_67c369af68a3_51 e
example : tests check_67c369af68a3_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第四十三条（节选）　学校主管部门发现学校周边存在危害学校安全的情形或者重大安全隐患的，应当立即通知学校，指导学校予以防范，并向当地人民政府报告，同时通报政府其他有关部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5c6ea98f137_43 : Rule :=
  ⟨"学校主管部门发现学校周边存在危害学校安全的情形或者重大安全隐患的，", "本分句依上下文确定的适用主体", "立即", "通知学校，指导学校予以防范，并向当地人民政府报告，同时通报政府其他有关部门", .duty⟩
theorem rule_a5c6ea98f137_43 (e : Evidence) :
    review check_a5c6ea98f137_43 e = outcome check_a5c6ea98f137_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5c6ea98f137_43.context = .yes ∧ e.party check_a5c6ea98f137_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5c6ea98f137_43.action = .yes ∧ qualification check_a5c6ea98f137_43 e = .yes :=
  review_iff check_a5c6ea98f137_43 e
example : tests check_a5c6ea98f137_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第四十九条（节选）　发生学校安全事故，出现影响或者可能影响社会稳定、扰乱社会秩序的虚假信息或者不完整信息的，县级以上人民政府以及有关部门、新闻媒体、学校应当及时采取措施予以澄清。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5c6ea98f137_49 : Rule :=
  ⟨"发生学校安全事故，出现影响或者可能影响社会稳定、扰乱社会秩序的虚假信息或者不完整信息的", "县级以上人民政府以及有关部门、新闻媒体、学校", "及时", "采取措施予以澄清", .duty⟩
theorem rule_a5c6ea98f137_49 (e : Evidence) :
    review check_a5c6ea98f137_49 e = outcome check_a5c6ea98f137_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5c6ea98f137_49.context = .yes ∧ e.party check_a5c6ea98f137_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5c6ea98f137_49.action = .yes ∧ qualification check_a5c6ea98f137_49 e = .yes :=
  review_iff check_a5c6ea98f137_49 e
example : tests check_a5c6ea98f137_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第六条（节选）　村民委员会、农村集体经济组织等应当在乡（镇）人民政府的指导下，组织、动员村民积极参与乡村振兴工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27fb002d2d23_6 : Rule :=
  ⟨"村民委员会、农村集体经济组织等", "本分句依上下文确定的适用主体", "", "在乡（镇）人民政府的指导下，组织、动员村民积极参与乡村振兴工作", .duty⟩
theorem rule_27fb002d2d23_6 (e : Evidence) :
    review check_27fb002d2d23_6 e = outcome check_27fb002d2d23_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_27fb002d2d23_6.context = .yes ∧ e.party check_27fb002d2d23_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27fb002d2d23_6.action = .yes ∧ qualification check_27fb002d2d23_6 e = .yes :=
  review_iff check_27fb002d2d23_6 e
example : tests check_27fb002d2d23_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门应当加快农业信息化建设，建立健全农业信息监测预警、发布机制，提供综合服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27fb002d2d23_23 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "加快农业信息化建设，建立健全农业信息监测预警、发布机制，提供综合服务", .duty⟩
theorem rule_27fb002d2d23_23 (e : Evidence) :
    review check_27fb002d2d23_23 e = outcome check_27fb002d2d23_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_27fb002d2d23_23.context = .yes ∧ e.party check_27fb002d2d23_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27fb002d2d23_23.action = .yes ∧ qualification check_27fb002d2d23_23 e = .yes :=
  review_iff check_27fb002d2d23_23 e
example : tests check_27fb002d2d23_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第五十三条（节选）　各级人民政府应当采取措施增强脱贫地区和脱贫群众内生发展能力，壮大乡村产业和集体经济，建立健全农村低收入人口和欠发达地区帮扶长效机制，持续推进脱贫地区发展；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27fb002d2d23_53 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "采取措施增强脱贫地区和脱贫群众内生发展能力，壮大乡村产业和集体经济，建立健全农村低收入人口和欠发达地区帮扶长效机制，持续推进脱贫地区发展", .duty⟩
theorem rule_27fb002d2d23_53 (e : Evidence) :
    review check_27fb002d2d23_53 e = outcome check_27fb002d2d23_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_27fb002d2d23_53.context = .yes ∧ e.party check_27fb002d2d23_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27fb002d2d23_53.action = .yes ∧ qualification check_27fb002d2d23_53 e = .yes :=
  review_iff check_27fb002d2d23_53 e
example : tests check_27fb002d2d23_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第十六条（节选）　对实行政府指导价、政府定价的商品和服务，应当进行价格跟踪调查和评估，建立价格联动机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1773282985a8_16 : Rule :=
  ⟨"对实行政府指导价、政府定价的商品和服务，", "本分句依上下文确定的适用主体", "", "进行价格跟踪调查和评估，建立价格联动机制", .duty⟩
theorem rule_1773282985a8_16 (e : Evidence) :
    review check_1773282985a8_16 e = outcome check_1773282985a8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1773282985a8_16.context = .yes ∧ e.party check_1773282985a8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1773282985a8_16.action = .yes ∧ qualification check_1773282985a8_16 e = .yes :=
  review_iff check_1773282985a8_16 e
example : tests check_1773282985a8_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第三十三条（节选）　价格主管部门和公安、审计、财政、税务等部门及金融机构，应当协同市场监督管理部门依法查处价格违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1773282985a8_33 : Rule :=
  ⟨"价格主管部门和公安、审计、财政、税务等部门及金融机构，", "本分句依上下文确定的适用主体", "", "协同市场监督管理部门依法查处价格违法行为", .duty⟩
theorem rule_1773282985a8_33 (e : Evidence) :
    review check_1773282985a8_33 e = outcome check_1773282985a8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1773282985a8_33.context = .yes ∧ e.party check_1773282985a8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1773282985a8_33.action = .yes ∧ qualification check_1773282985a8_33 e = .yes :=
  review_iff check_1773282985a8_33 e
example : tests check_1773282985a8_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第三十一条（节选）　县级以上人民政府商务部门和海关、口岸管理等部门应当依法精简进出口环节审批事项和单证，规范口岸收费，降低通关成本，优化通关流程；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b04f1925291a_31 : Rule :=
  ⟨"县级以上人民政府商务部门和海关、口岸管理等部门", "县级以上人民政府商务部门和海关、口岸管理等部门", "依法", "精简进出口环节审批事项和单证，规范口岸收费，降低通关成本，优化通关流程", .duty⟩
theorem rule_b04f1925291a_31 (e : Evidence) :
    review check_b04f1925291a_31 e = outcome check_b04f1925291a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b04f1925291a_31.context = .yes ∧ e.party check_b04f1925291a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b04f1925291a_31.action = .yes ∧ qualification check_b04f1925291a_31 e = .yes :=
  review_iff check_b04f1925291a_31 e
example : tests check_b04f1925291a_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第十八条（节选）　风、光、生物质能等新能源发电在满足电网安全可靠运行、确保电力连续稳定供应的前提下，供电企业应当综合供需形势、电源结构等因素优先安排并网。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ceb74e470c72_18 : Rule :=
  ⟨"风、光、生物质能等新能源发电在满足电网安全可靠运行、确保电力连续稳定供应的前提下", "供电企业", "", "综合供需形势、电源结构等因素优先安排并网", .duty⟩
theorem rule_ceb74e470c72_18 (e : Evidence) :
    review check_ceb74e470c72_18 e = outcome check_ceb74e470c72_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ceb74e470c72_18.context = .yes ∧ e.party check_ceb74e470c72_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ceb74e470c72_18.action = .yes ∧ qualification check_ceb74e470c72_18 e = .yes :=
  review_iff check_ceb74e470c72_18 e
example : tests check_ceb74e470c72_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第三条（节选）　公共文化服务应当坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_099eb5788a1e_3 : Rule :=
  ⟨"公共文化服务", "公共文化服务", "", "坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领", .duty⟩
theorem rule_099eb5788a1e_3 (e : Evidence) :
    review check_099eb5788a1e_3 e = outcome check_099eb5788a1e_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_099eb5788a1e_3.context = .yes ∧ e.party check_099eb5788a1e_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_099eb5788a1e_3.action = .yes ∧ qualification check_099eb5788a1e_3 e = .yes :=
  review_iff check_099eb5788a1e_3 e
example : tests check_099eb5788a1e_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第十一条（节选）　警务辅助人员协助人民警察依法履行职责的行为受法律保护，公民、法人或者其他组织应当支持和配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0038ef84349d_11 : Rule :=
  ⟨"警务辅助人员协助人民警察依法履行职责的行为受法律保护", "公民、法人或者其他组织", "", "支持和配合", .duty⟩
theorem rule_0038ef84349d_11 (e : Evidence) :
    review check_0038ef84349d_11 e = outcome check_0038ef84349d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0038ef84349d_11.context = .yes ∧ e.party check_0038ef84349d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0038ef84349d_11.action = .yes ∧ qualification check_0038ef84349d_11 e = .yes :=
  review_iff check_0038ef84349d_11 e
example : tests check_0038ef84349d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第十二条（节选）　警务辅助人员招聘应当面向社会，遵循公开、平等、竞争、择优的原则，统一招聘标准和程序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0038ef84349d_12 : Rule :=
  ⟨"警务辅助人员招聘", "本分句依上下文确定的适用主体", "", "面向社会，遵循公开、平等、竞争、择优的原则，统一招聘标准和程序", .duty⟩
theorem rule_0038ef84349d_12 (e : Evidence) :
    review check_0038ef84349d_12 e = outcome check_0038ef84349d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0038ef84349d_12.context = .yes ∧ e.party check_0038ef84349d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0038ef84349d_12.action = .yes ∧ qualification check_0038ef84349d_12 e = .yes :=
  review_iff check_0038ef84349d_12 e
example : tests check_0038ef84349d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第二十一条（节选）　警务辅助人员履行职责应当按照规定着装，佩戴统一标识，持有工作证件，保持警容严整，举止端正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0038ef84349d_21 : Rule :=
  ⟨"警务辅助人员履行职责", "本分句依上下文确定的适用主体", "", "按照规定着装，佩戴统一标识，持有工作证件，保持警容严整，举止端正", .duty⟩
theorem rule_0038ef84349d_21 (e : Evidence) :
    review check_0038ef84349d_21 e = outcome check_0038ef84349d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0038ef84349d_21.context = .yes ∧ e.party check_0038ef84349d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0038ef84349d_21.action = .yes ∧ qualification check_0038ef84349d_21 e = .yes :=
  review_iff check_0038ef84349d_21 e
example : tests check_0038ef84349d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第二十三条（节选）　警务辅助人员离职时，应当将相关证件、标识和装备等交回公安机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0038ef84349d_23 : Rule :=
  ⟨"警务辅助人员离职时，", "本分句依上下文确定的适用主体", "", "将相关证件、标识和装备等交回公安机关", .duty⟩
theorem rule_0038ef84349d_23 (e : Evidence) :
    review check_0038ef84349d_23 e = outcome check_0038ef84349d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0038ef84349d_23.context = .yes ∧ e.party check_0038ef84349d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0038ef84349d_23.action = .yes ∧ qualification check_0038ef84349d_23 e = .yes :=
  review_iff check_0038ef84349d_23 e
example : tests check_0038ef84349d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第三十二条（节选）　县级以上人民政府公安机关可以按照国家有关规定，面向优秀警务辅助人员定向招录人民警察。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0038ef84349d_32 : Rule :=
  ⟨"县级以上人民政府公安机关", "县级以上人民政府公安机关", "", "按照国家有关规定，面向优秀警务辅助人员定向招录人民警察", .choice⟩
theorem rule_0038ef84349d_32 (e : Evidence) :
    review check_0038ef84349d_32 e = outcome check_0038ef84349d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_0038ef84349d_32.context = .yes ∧ e.party check_0038ef84349d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0038ef84349d_32.action = .yes ∧ qualification check_0038ef84349d_32 e = .yes :=
  review_iff check_0038ef84349d_32 e
example : tests check_0038ef84349d_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第四十三条（节选）　县级以上人民政府交通运输主管部门、公安机关交通管理部门等有关部门应当依法办理公路利用许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85b302223cfa_43 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门、公安机关交通管理部门等有关部门", "县级以上人民政府交通运输主管部门、公安机关交通管理部门等有关部门", "依法", "办理公路利用许可", .duty⟩
theorem rule_85b302223cfa_43 (e : Evidence) :
    review check_85b302223cfa_43 e = outcome check_85b302223cfa_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_85b302223cfa_43.context = .yes ∧ e.party check_85b302223cfa_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85b302223cfa_43.action = .yes ∧ qualification check_85b302223cfa_43 e = .yes :=
  review_iff check_85b302223cfa_43 e
example : tests check_85b302223cfa_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第二十一条（节选）　兰州市、白银市人民政府应当支持兰州、白银高新区管委会加快各类科技成果转移转化平台和分支机构建设，建立成果购买储备和协同转化机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32685eeb93e6_21 : Rule :=
  ⟨"兰州市、白银市人民政府", "兰州市、白银市人民政府", "", "支持兰州、白银高新区管委会加快各类科技成果转移转化平台和分支机构建设，建立成果购买储备和协同转化机制", .duty⟩
theorem rule_32685eeb93e6_21 (e : Evidence) :
    review check_32685eeb93e6_21 e = outcome check_32685eeb93e6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_32685eeb93e6_21.context = .yes ∧ e.party check_32685eeb93e6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32685eeb93e6_21.action = .yes ∧ qualification check_32685eeb93e6_21 e = .yes :=
  review_iff check_32685eeb93e6_21 e
example : tests check_32685eeb93e6_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第四条（节选）　县级以上人民政府市场监督管理、卫生、商务、生态环境等部门应当按照各自职责，做好农产品质量安全相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f553e5b81196_4 : Rule :=
  ⟨"县级以上人民政府市场监督管理、卫生、商务、生态环境等部门", "县级以上人民政府市场监督管理、卫生、商务、生态环境等部门", "", "按照各自职责，做好农产品质量安全相关工作", .duty⟩
theorem rule_f553e5b81196_4 (e : Evidence) :
    review check_f553e5b81196_4 e = outcome check_f553e5b81196_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f553e5b81196_4.context = .yes ∧ e.party check_f553e5b81196_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f553e5b81196_4.action = .yes ∧ qualification check_f553e5b81196_4 e = .yes :=
  review_iff check_f553e5b81196_4 e
example : tests check_f553e5b81196_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第三十一条（节选）　无公害农产品、绿色食品、有机农产品和地理标志农产品，应当标注相应标志、标识和发证机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f553e5b81196_31 : Rule :=
  ⟨"无公害农产品、绿色食品、有机农产品和地理标志农产品，", "本分句依上下文确定的适用主体", "", "标注相应标志、标识和发证机构", .duty⟩
theorem rule_f553e5b81196_31 (e : Evidence) :
    review check_f553e5b81196_31 e = outcome check_f553e5b81196_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f553e5b81196_31.context = .yes ∧ e.party check_f553e5b81196_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f553e5b81196_31.action = .yes ∧ qualification check_f553e5b81196_31 e = .yes :=
  review_iff check_f553e5b81196_31 e
example : tests check_f553e5b81196_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第十四条（节选）　申请领取农作物种子生产经营许可证的，应当具有与种子生产经营相适应的生产经营设施、设备及专业技术人员，以及法律、法规和国务院农业农村主管部门规定的其他条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f8c023d0159_14 : Rule :=
  ⟨"申请领取农作物种子生产经营许可证的，", "本分句依上下文确定的适用主体", "", "具有与种子生产经营相适应的生产经营设施、设备及专业技术人员，以及法律、法规和国务院农业农村主管部门规定的其他条件", .duty⟩
theorem rule_3f8c023d0159_14 (e : Evidence) :
    review check_3f8c023d0159_14 e = outcome check_3f8c023d0159_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f8c023d0159_14.context = .yes ∧ e.party check_3f8c023d0159_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f8c023d0159_14.action = .yes ∧ qualification check_3f8c023d0159_14 e = .yes :=
  review_iff check_3f8c023d0159_14 e
example : tests check_3f8c023d0159_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第二十一条（节选）　农作物种子生产经营者预约生产种子，应当向生产种子的组织和个人提供合格的亲本或者原种种子，进行技术指导，按照约定收购种子，兑付种子款，承担因亲本、原种种子质量或者技术指导失误造成的损失；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f8c023d0159_21 : Rule :=
  ⟨"农作物种子生产经营者预约生产种子，", "本分句依上下文确定的适用主体", "", "向生产种子的组织和个人提供合格的亲本或者原种种子，进行技术指导，按照约定收购种子，兑付种子款，承担因亲本、原种种子质量或者技术指导失误造成的损失", .duty⟩
theorem rule_3f8c023d0159_21 (e : Evidence) :
    review check_3f8c023d0159_21 e = outcome check_3f8c023d0159_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f8c023d0159_21.context = .yes ∧ e.party check_3f8c023d0159_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f8c023d0159_21.action = .yes ∧ qualification check_3f8c023d0159_21 e = .yes :=
  review_iff check_3f8c023d0159_21 e
example : tests check_3f8c023d0159_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第四条（节选）　农村能源的开发、利用、节约应当坚持因地制宜、多能互补、综合利用、讲求效益和开发与节约并举的方针，与村镇基础设施、畜禽规模养殖、现代农业设施建设、农村人居环境整治相结合，遵循政府扶持、市场引导、社会参与、群众自愿的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81a17cc5c82d_4 : Rule :=
  ⟨"农村能源的开发、利用、节约", "本分句依上下文确定的适用主体", "", "坚持因地制宜、多能互补、综合利用、讲求效益和开发与节约并举的方针，与村镇基础设施、畜禽规模养殖、现代农业设施建设、农村人居环境整治相结合，遵循政府扶持、市场引导、社会参与、群众自愿的原则", .duty⟩
theorem rule_81a17cc5c82d_4 (e : Evidence) :
    review check_81a17cc5c82d_4 e = outcome check_81a17cc5c82d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_81a17cc5c82d_4.context = .yes ∧ e.party check_81a17cc5c82d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81a17cc5c82d_4.action = .yes ∧ qualification check_81a17cc5c82d_4 e = .yes :=
  review_iff check_81a17cc5c82d_4 e
example : tests check_81a17cc5c82d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第十一条（节选）　财政转移支付资金、“一事一议”筹集资金、项目资金、土地征收补偿费等有专项用途的集体资金，以及有特定用途的捐赠、资助和补贴资金，应当严格按照规定的用途，专款专用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2af2d57af4c8_11 : Rule :=
  ⟨"财政转移支付资金、“一事一议”筹集资金、项目资金、土地征收补偿费等有专项用途的集体资金，以及有特定用途的捐赠、资助和补贴资金，", "本分句依上下文确定的适用主体", "", "严格按照规定的用途，专款专用", .duty⟩
theorem rule_2af2d57af4c8_11 (e : Evidence) :
    review check_2af2d57af4c8_11 e = outcome check_2af2d57af4c8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2af2d57af4c8_11.context = .yes ∧ e.party check_2af2d57af4c8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2af2d57af4c8_11.action = .yes ∧ qualification check_2af2d57af4c8_11 e = .yes :=
  review_iff check_2af2d57af4c8_11 e
example : tests check_2af2d57af4c8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第四十条（节选）　从事动物诊疗活动的机构，应当取得县级以上人民政府农业农村或者畜牧兽医主管部门核发的动物诊疗许可证，并在规定的范围内开展动物诊疗活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2738782f38e_40 : Rule :=
  ⟨"从事动物诊疗活动的机构，", "本分句依上下文确定的适用主体", "", "取得县级以上人民政府农业农村或者畜牧兽医主管部门核发的动物诊疗许可证，并在规定的范围内开展动物诊疗活动", .duty⟩
theorem rule_d2738782f38e_40 (e : Evidence) :
    review check_d2738782f38e_40 e = outcome check_d2738782f38e_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2738782f38e_40.context = .yes ∧ e.party check_d2738782f38e_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2738782f38e_40.action = .yes ∧ qualification check_d2738782f38e_40 e = .yes :=
  review_iff check_d2738782f38e_40 e
example : tests check_d2738782f38e_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第五十条（节选）　公路运输动物应当从省人民政府确定并公布的指定通道进入本省或者过省境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2738782f38e_50 : Rule :=
  ⟨"公路运输动物", "本分句依上下文确定的适用主体", "", "从省人民政府确定并公布的指定通道进入本省或者过省境", .duty⟩
theorem rule_d2738782f38e_50 (e : Evidence) :
    review check_d2738782f38e_50 e = outcome check_d2738782f38e_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2738782f38e_50.context = .yes ∧ e.party check_d2738782f38e_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2738782f38e_50.action = .yes ∧ qualification check_d2738782f38e_50 e = .yes :=
  review_iff check_d2738782f38e_50 e
example : tests check_d2738782f38e_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第五十二条（节选）　动物运输车辆行程路线的信息应当妥善保存。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2738782f38e_52 : Rule :=
  ⟨"动物运输车辆行程路线的信息", "动物运输车辆行程路线的信息", "", "妥善保存", .duty⟩
theorem rule_d2738782f38e_52 (e : Evidence) :
    review check_d2738782f38e_52 e = outcome check_d2738782f38e_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2738782f38e_52.context = .yes ∧ e.party check_d2738782f38e_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2738782f38e_52.action = .yes ∧ qualification check_d2738782f38e_52 e = .yes :=
  review_iff check_d2738782f38e_52 e
example : tests check_d2738782f38e_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第二十六条（节选）　公安机关应当对报案人的信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_861fa29a8974_26 : Rule :=
  ⟨"公安机关", "公安机关", "", "对报案人的信息予以保密", .duty⟩
theorem rule_861fa29a8974_26 (e : Evidence) :
    review check_861fa29a8974_26 e = outcome check_861fa29a8974_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_861fa29a8974_26.context = .yes ∧ e.party check_861fa29a8974_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861fa29a8974_26.action = .yes ∧ qualification check_861fa29a8974_26 e = .yes :=
  review_iff check_861fa29a8974_26 e
example : tests check_861fa29a8974_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三十八条（节选）　人身安全保护令由人民法院执行，公安机关、居民委员会、村民委员会、妇女联合会以及其他有协助执行义务的组织应当协助执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_861fa29a8974_38 : Rule :=
  ⟨"人身安全保护令由人民法院执行", "公安机关、居民委员会、村民委员会、妇女联合会以及其他有协助执行义务的组织", "", "协助执行", .duty⟩
theorem rule_861fa29a8974_38 (e : Evidence) :
    review check_861fa29a8974_38 e = outcome check_861fa29a8974_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_861fa29a8974_38.context = .yes ∧ e.party check_861fa29a8974_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861fa29a8974_38.action = .yes ∧ qualification check_861fa29a8974_38 e = .yes :=
  review_iff check_861fa29a8974_38 e
example : tests check_861fa29a8974_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第十二条（节选）　县级以上各级人大常委会审议审计查出问题整改情况报告，可以采取分组审议、联组审议和专题询问等方式进行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_703e67c27460_12 : Rule :=
  ⟨"县级以上各级人大常委会审议审计查出问题整改情况报告，", "本分句依上下文确定的适用主体", "", "采取分组审议、联组审议和专题询问等方式进行", .choice⟩
theorem rule_703e67c27460_12 (e : Evidence) :
    review check_703e67c27460_12 e = outcome check_703e67c27460_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_703e67c27460_12.context = .yes ∧ e.party check_703e67c27460_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_703e67c27460_12.action = .yes ∧ qualification check_703e67c27460_12 e = .yes :=
  review_iff check_703e67c27460_12 e
example : tests check_703e67c27460_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第四条（节选）　人民代表大会常务委员会依法开展备案审查工作，应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，切实保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一，推进法治甘肃建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8449a05defa_4 : Rule :=
  ⟨"人民代表大会常务委员会依法开展备案审查工作，", "本分句依上下文确定的适用主体", "", "坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，切实保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一，推进法治甘肃建设", .duty⟩
theorem rule_d8449a05defa_4 (e : Evidence) :
    review check_d8449a05defa_4 e = outcome check_d8449a05defa_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8449a05defa_4.context = .yes ∧ e.party check_d8449a05defa_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8449a05defa_4.action = .yes ∧ qualification check_d8449a05defa_4 e = .yes :=
  review_iff check_d8449a05defa_4 e
example : tests check_d8449a05defa_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第二十条（节选）　在中等学校招生考试、高等学校招生统一考试等特殊活动期间，教育、公安、住房和城乡建设、文化和旅游、生态环境等部门应当协调联动，对可能产生噪声影响的活动，作出时间和区域的限制性规定，并于三日前向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf53ef22d39b_20 : Rule :=
  ⟨"在中等学校招生考试、高等学校招生统一考试等特殊活动期间", "教育、公安、住房和城乡建设、文化和旅游、生态环境等部门", "", "协调联动，对可能产生噪声影响的活动，作出时间和区域的限制性规定，并于三日前向社会公告", .duty⟩
theorem rule_cf53ef22d39b_20 (e : Evidence) :
    review check_cf53ef22d39b_20 e = outcome check_cf53ef22d39b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf53ef22d39b_20.context = .yes ∧ e.party check_cf53ef22d39b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf53ef22d39b_20.action = .yes ∧ qualification check_cf53ef22d39b_20 e = .yes :=
  review_iff check_cf53ef22d39b_20 e
example : tests check_cf53ef22d39b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第十五条（节选）　国家机关、人民团体、事业单位的工作人员，教师，普通高等学校学生，编辑，记者，文字录入和校对人员，广告从业人员，中文字幕制作人员及誊印、牌匾制作人员等的汉字应用水平，应当分别达到国家规定的标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_539e7d7ce588_15 : Rule :=
  ⟨"国家机关、人民团体、事业单位的工作人员，教师，普通高等学校学生，编辑，记者，文字录入和校对人员，广告从业人员，中文字幕制作人员及誊印、牌匾制作人员等的汉字应用水平，", "本分句依上下文确定的适用主体", "分别", "达到国家规定的标准", .duty⟩
theorem rule_539e7d7ce588_15 (e : Evidence) :
    review check_539e7d7ce588_15 e = outcome check_539e7d7ce588_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_539e7d7ce588_15.context = .yes ∧ e.party check_539e7d7ce588_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_539e7d7ce588_15.action = .yes ∧ qualification check_539e7d7ce588_15 e = .yes :=
  review_iff check_539e7d7ce588_15 e
example : tests check_539e7d7ce588_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第七条（节选）　省人民代表大会常务委员会制定除应当由省人民代表大会制定的地方性法规以外的其他地方性法规。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32091514bb1a_7 : Rule :=
  ⟨"省人民代表大会常务委员会制定除", "本分句依上下文确定的适用主体", "", "由省人民代表大会制定的地方性法规以外的其他地方性法规", .duty⟩
theorem rule_32091514bb1a_7 (e : Evidence) :
    review check_32091514bb1a_7 e = outcome check_32091514bb1a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_32091514bb1a_7.context = .yes ∧ e.party check_32091514bb1a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32091514bb1a_7.action = .yes ∧ qualification check_32091514bb1a_7 e = .yes :=
  review_iff check_32091514bb1a_7 e
example : tests check_32091514bb1a_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第七十二条（节选）　报请批准的设区的市、自治州、嘉峪关市的地方性法规及自治州、自治县的自治条例和单行条例，应当在表决通过之日起一个月内，报省人民代表大会常务委员会。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32091514bb1a_72 : Rule :=
  ⟨"报请批准的设区的市、自治州、嘉峪关市的地方性法规及自治州、自治县的自治条例和单行条例，", "本分句依上下文确定的适用主体", "", "在表决通过之日起一个月内，报省人民代表大会常务委员会", .duty⟩
theorem rule_32091514bb1a_72 (e : Evidence) :
    review check_32091514bb1a_72 e = outcome check_32091514bb1a_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_32091514bb1a_72.context = .yes ∧ e.party check_32091514bb1a_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32091514bb1a_72.action = .yes ∧ qualification check_32091514bb1a_72 e = .yes :=
  review_iff check_32091514bb1a_72 e
example : tests check_32091514bb1a_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第七条（节选）　省、市（州）、县（市、区）见义勇为基金会应当依法募集、使用和管理见义勇为基金，建立健全基金使用管理制度，确保专款专用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17d1838a5481_7 : Rule :=
  ⟨"省、市（州）、县（市、区）见义勇为基金会", "本分句依上下文确定的适用主体", "依法", "募集、使用和管理见义勇为基金，建立健全基金使用管理制度，确保专款专用", .duty⟩
theorem rule_17d1838a5481_7 (e : Evidence) :
    review check_17d1838a5481_7 e = outcome check_17d1838a5481_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_17d1838a5481_7.context = .yes ∧ e.party check_17d1838a5481_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17d1838a5481_7.action = .yes ∧ qualification check_17d1838a5481_7 e = .yes :=
  review_iff check_17d1838a5481_7 e
example : tests check_17d1838a5481_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二十三条（节选）　对负伤的见义勇为人员，医疗机构应当建立绿色通道，及时进行抢救和治疗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17d1838a5481_23 : Rule :=
  ⟨"对负伤的见义勇为人员", "医疗机构", "", "建立绿色通道，及时进行抢救和治疗", .duty⟩
theorem rule_17d1838a5481_23 (e : Evidence) :
    review check_17d1838a5481_23 e = outcome check_17d1838a5481_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_17d1838a5481_23.context = .yes ∧ e.party check_17d1838a5481_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17d1838a5481_23.action = .yes ∧ qualification check_17d1838a5481_23 e = .yes :=
  review_iff check_17d1838a5481_23 e
example : tests check_17d1838a5481_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二十四条（节选）　因见义勇为负伤、致残、牺牲的，其医疗费、交通费、食宿费、护理费、康复费、残疾辅助器具费、丧葬费等有关费用，应当依法由加害人、责任人支付。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17d1838a5481_24 : Rule :=
  ⟨"因见义勇为负伤、致残、牺牲的，其医疗费、交通费、食宿费、护理费、康复费、残疾辅助器具费、丧葬费等有关费用，", "本分句依上下文确定的适用主体", "依法", "由加害人、责任人支付", .duty⟩
theorem rule_17d1838a5481_24 (e : Evidence) :
    review check_17d1838a5481_24 e = outcome check_17d1838a5481_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_17d1838a5481_24.context = .yes ∧ e.party check_17d1838a5481_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17d1838a5481_24.action = .yes ∧ qualification check_17d1838a5481_24 e = .yes :=
  review_iff check_17d1838a5481_24 e
example : tests check_17d1838a5481_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，建立大安全大应急框架，完善公共安全体系，推动公共安全治理模式向事前预防转型，从源头上防范化解重大安全风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c9bd9d35166_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，建立大安全大应急框架，完善公共安全体系，推动公共安全治理模式向事前预防转型，从源头上防范化解重大安全风险", .duty⟩
theorem rule_2c9bd9d35166_3 (e : Evidence) :
    review check_2c9bd9d35166_3 e = outcome check_2c9bd9d35166_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_3.context = .yes ∧ e.party check_2c9bd9d35166_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_3.action = .yes ∧ qualification check_2c9bd9d35166_3 e = .yes :=
  review_iff check_2c9bd9d35166_3 e
example : tests check_2c9bd9d35166_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第十二条（节选）　生产经营单位应当具备有关法律、行政法规和国家标准或者行业标准规定的安全生产条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c9bd9d35166_12 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "具备有关法律、行政法规和国家标准或者行业标准规定的安全生产条件", .duty⟩
theorem rule_2c9bd9d35166_12 (e : Evidence) :
    review check_2c9bd9d35166_12 e = outcome check_2c9bd9d35166_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_12.context = .yes ∧ e.party check_2c9bd9d35166_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_12.action = .yes ∧ qualification check_2c9bd9d35166_12 e = .yes :=
  review_iff check_2c9bd9d35166_12 e
example : tests check_2c9bd9d35166_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第十三条（节选）　小型、微型企业等规模较小的生产经营单位，根据本单位实际，可以制定综合性的安全生产规章制度。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c9bd9d35166_13 : Rule :=
  ⟨"小型、微型企业等规模较小的生产经营单位，根据本单位实际，", "本分句依上下文确定的适用主体", "", "制定综合性的安全生产规章制度", .choice⟩
theorem rule_2c9bd9d35166_13 (e : Evidence) :
    review check_2c9bd9d35166_13 e = outcome check_2c9bd9d35166_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_13.context = .yes ∧ e.party check_2c9bd9d35166_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_13.action = .yes ∧ qualification check_2c9bd9d35166_13 e = .yes :=
  review_iff check_2c9bd9d35166_13 e
example : tests check_2c9bd9d35166_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第十八条（节选）　生产经营单位应当依法参加工伤保险，为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c9bd9d35166_18 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，为从业人员缴纳保险费", .duty⟩
theorem rule_2c9bd9d35166_18 (e : Evidence) :
    review check_2c9bd9d35166_18 e = outcome check_2c9bd9d35166_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_18.context = .yes ∧ e.party check_2c9bd9d35166_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_18.action = .yes ∧ qualification check_2c9bd9d35166_18 e = .yes :=
  review_iff check_2c9bd9d35166_18 e
example : tests check_2c9bd9d35166_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第二十四条（节选）　餐饮等行业的生产经营单位使用燃气的，应当安装可燃气体报警装置，并保障其正常使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c9bd9d35166_24 : Rule :=
  ⟨"餐饮等行业的生产经营单位使用燃气的，", "本分句依上下文确定的适用主体", "", "安装可燃气体报警装置，并保障其正常使用", .duty⟩
theorem rule_2c9bd9d35166_24 (e : Evidence) :
    review check_2c9bd9d35166_24 e = outcome check_2c9bd9d35166_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_24.context = .yes ∧ e.party check_2c9bd9d35166_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_24.action = .yes ∧ qualification check_2c9bd9d35166_24 e = .yes :=
  review_iff check_2c9bd9d35166_24 e
example : tests check_2c9bd9d35166_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三十一条（节选）　矿山、金属冶炼、危险物品的生产、经营、储存、装卸单位应当建立并落实单位负责人现场带班制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c9bd9d35166_31 : Rule :=
  ⟨"矿山、金属冶炼、危险物品的生产、经营、储存、装卸单位", "矿山、金属冶炼、危险物品的生产、经营、储存、装卸单位", "", "建立并落实单位负责人现场带班制度", .duty⟩
theorem rule_2c9bd9d35166_31 (e : Evidence) :
    review check_2c9bd9d35166_31 e = outcome check_2c9bd9d35166_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_31.context = .yes ∧ e.party check_2c9bd9d35166_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_31.action = .yes ∧ qualification check_2c9bd9d35166_31 e = .yes :=
  review_iff check_2c9bd9d35166_31 e
example : tests check_2c9bd9d35166_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三十三条（节选）　教学设施、生活设施应当设有符合紧急疏散需要和标志明显的出口，保持疏散通道畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c9bd9d35166_33 : Rule :=
  ⟨"教学设施、生活设施", "教学设施、生活设施", "", "设有符合紧急疏散需要和标志明显的出口，保持疏散通道畅通", .duty⟩
theorem rule_2c9bd9d35166_33 (e : Evidence) :
    review check_2c9bd9d35166_33 e = outcome check_2c9bd9d35166_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_33.context = .yes ∧ e.party check_2c9bd9d35166_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_33.action = .yes ∧ qualification check_2c9bd9d35166_33 e = .yes :=
  review_iff check_2c9bd9d35166_33 e
example : tests check_2c9bd9d35166_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三十七条（节选）　化工园区和化工企业应当对重点环保设施和项目，组织安全风险评估论证和隐患排查治理，采取措施降低安全风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c9bd9d35166_37 : Rule :=
  ⟨"化工园区和化工企业", "化工园区和化工企业", "", "对重点环保设施和项目，组织安全风险评估论证和隐患排查治理，采取措施降低安全风险", .duty⟩
theorem rule_2c9bd9d35166_37 (e : Evidence) :
    review check_2c9bd9d35166_37 e = outcome check_2c9bd9d35166_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c9bd9d35166_37.context = .yes ∧ e.party check_2c9bd9d35166_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c9bd9d35166_37.action = .yes ∧ qualification check_2c9bd9d35166_37 e = .yes :=
  review_iff check_2c9bd9d35166_37 e
example : tests check_2c9bd9d35166_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第五条（节选）　宗教团体、宗教院校、宗教活动场所和信教公民应当遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4bc68c1b298e_5 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所和信教公民", "宗教团体、宗教院校、宗教活动场所和信教公民", "", "遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定", .duty⟩
theorem rule_4bc68c1b298e_5 (e : Evidence) :
    review check_4bc68c1b298e_5 e = outcome check_4bc68c1b298e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bc68c1b298e_5.context = .yes ∧ e.party check_4bc68c1b298e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bc68c1b298e_5.action = .yes ∧ qualification check_4bc68c1b298e_5 e = .yes :=
  review_iff check_4bc68c1b298e_5 e
example : tests check_4bc68c1b298e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第二十一条（节选）　县级以上人民代表大会专门委员会和常务委员会办事机构、工作机构应当分别联系代表小组，制定联系服务工作措施，加强对代表小组活动的指导，定期向代表小组代表通报工作情况，邀请代表小组代表参加立法、执法检查等活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_261e897a005c_21 : Rule :=
  ⟨"县级以上人民代表大会专门委员会和常务委员会办事机构、工作机构", "县级以上人民代表大会专门委员会和常务委员会办事机构、工作机构", "分别", "联系代表小组，制定联系服务工作措施，加强对代表小组活动的指导，定期向代表小组代表通报工作情况，邀请代表小组代表参加立法、执法检查等活动", .duty⟩
theorem rule_261e897a005c_21 (e : Evidence) :
    review check_261e897a005c_21 e = outcome check_261e897a005c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_261e897a005c_21.context = .yes ∧ e.party check_261e897a005c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_261e897a005c_21.action = .yes ∧ qualification check_261e897a005c_21 e = .yes :=
  review_iff check_261e897a005c_21 e
example : tests check_261e897a005c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第三条（节选）　常务委员会行使监督职权，应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e774851a4655_3 : Rule :=
  ⟨"常务委员会行使监督职权，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使", .duty⟩
theorem rule_e774851a4655_3 (e : Evidence) :
    review check_e774851a4655_3 e = outcome check_e774851a4655_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e774851a4655_3.context = .yes ∧ e.party check_e774851a4655_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e774851a4655_3.action = .yes ∧ qualification check_e774851a4655_3 e = .yes :=
  review_iff check_e774851a4655_3 e
example : tests check_e774851a4655_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第六条（节选）　逾期未取得教师资格者，不得继续任教。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ffcf0a7a46a_6 : Rule :=
  ⟨"逾期未取得教师资格者，", "本分句依上下文确定的适用主体", "", "继续任教", .ban⟩
theorem rule_3ffcf0a7a46a_6 (e : Evidence) :
    review check_3ffcf0a7a46a_6 e = outcome check_3ffcf0a7a46a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ffcf0a7a46a_6.context = .yes ∧ e.party check_3ffcf0a7a46a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ffcf0a7a46a_6.action = .yes ∧ qualification check_3ffcf0a7a46a_6 e = .yes :=
  review_iff check_3ffcf0a7a46a_6 e
example : tests check_3ffcf0a7a46a_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第十九条（节选）　教师的医疗费应当与当地公务员享有同等待遇，并逐步建立教师的医疗保险制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ffcf0a7a46a_19 : Rule :=
  ⟨"教师的医疗费", "本分句依上下文确定的适用主体", "", "与当地公务员享有同等待遇，并逐步建立教师的医疗保险制度", .duty⟩
theorem rule_3ffcf0a7a46a_19 (e : Evidence) :
    review check_3ffcf0a7a46a_19 e = outcome check_3ffcf0a7a46a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ffcf0a7a46a_19.context = .yes ∧ e.party check_3ffcf0a7a46a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ffcf0a7a46a_19.action = .yes ∧ qualification check_3ffcf0a7a46a_19 e = .yes :=
  review_iff check_3ffcf0a7a46a_19 e
example : tests check_3ffcf0a7a46a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第九条（节选）　乡镇人民政府可以确定相关机构或者设置专职、兼职人员承担林业相关工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f705b04fed9c_9 : Rule :=
  ⟨"乡镇人民政府", "乡镇人民政府", "", "确定相关机构或者设置专职、兼职人员承担林业相关工作", .choice⟩
theorem rule_f705b04fed9c_9 (e : Evidence) :
    review check_f705b04fed9c_9 e = outcome check_f705b04fed9c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f705b04fed9c_9.context = .yes ∧ e.party check_f705b04fed9c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f705b04fed9c_9.action = .yes ∧ qualification check_f705b04fed9c_9 e = .yes :=
  review_iff check_f705b04fed9c_9 e
example : tests check_f705b04fed9c_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第九条（节选）　婚姻登记管理机关应当查验婚前医学检查证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27584b7c4922_9 : Rule :=
  ⟨"婚姻登记管理机关", "婚姻登记管理机关", "", "查验婚前医学检查证明", .duty⟩
theorem rule_27584b7c4922_9 (e : Evidence) :
    review check_27584b7c4922_9 e = outcome check_27584b7c4922_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_27584b7c4922_9.context = .yes ∧ e.party check_27584b7c4922_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27584b7c4922_9.action = .yes ∧ qualification check_27584b7c4922_9 e = .yes :=
  review_iff check_27584b7c4922_9 e
example : tests check_27584b7c4922_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第三十条（节选）　从事母婴保健技术服务的人员，应当严格遵守职业道德，为当事人保守秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27584b7c4922_30 : Rule :=
  ⟨"从事母婴保健技术服务的人员，", "本分句依上下文确定的适用主体", "", "严格遵守职业道德，为当事人保守秘密", .duty⟩
theorem rule_27584b7c4922_30 (e : Evidence) :
    review check_27584b7c4922_30 e = outcome check_27584b7c4922_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_27584b7c4922_30.context = .yes ∧ e.party check_27584b7c4922_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27584b7c4922_30.action = .yes ∧ qualification check_27584b7c4922_30 e = .yes :=
  review_iff check_27584b7c4922_30 e
example : tests check_27584b7c4922_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第二条（节选）　促进民营经济持续、健康和高质量发展，是党和国家长期坚持的重大方针政策，应当充分认识民营经济的重要地位作用，坚定落实“两个毫不动摇”，坚持平等对待、公平竞争、同等保护、共同发展原则，依法促进民营经济健康发展和民营经济人士健康成长，确保民营经济组织与其他各类经济组织享有平等的法律地位、市场机会和发展权利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81029a0064d7_2 : Rule :=
  ⟨"促进民营经济持续、健康和高质量发展，是党和国家长期坚持的重大方针政策，", "本分句依上下文确定的适用主体", "", "充分认识民营经济的重要地位作用，坚定落实“两个毫不动摇”，坚持平等对待、公平竞争、同等保护、共同发展原则，依法促进民营经济健康发展和民营经济人士健康成长，确保民营经济组织与其他各类经济组织享有平等的法律地位、市场机会和发展权利", .duty⟩
theorem rule_81029a0064d7_2 (e : Evidence) :
    review check_81029a0064d7_2 e = outcome check_81029a0064d7_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_81029a0064d7_2.context = .yes ∧ e.party check_81029a0064d7_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81029a0064d7_2.action = .yes ∧ qualification check_81029a0064d7_2 e = .yes :=
  review_iff check_81029a0064d7_2 e
example : tests check_81029a0064d7_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第十条（节选）　县级以上人民政府应当建立健全科技创新体系，强化政策支持，引导民营经济组织加大创新投入，在推动科技创新、培育新质生产力、建设现代化产业体系中积极发挥作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81029a0064d7_10 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全科技创新体系，强化政策支持，引导民营经济组织加大创新投入，在推动科技创新、培育新质生产力、建设现代化产业体系中积极发挥作用", .duty⟩
theorem rule_81029a0064d7_10 (e : Evidence) :
    review check_81029a0064d7_10 e = outcome check_81029a0064d7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_81029a0064d7_10.context = .yes ∧ e.party check_81029a0064d7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81029a0064d7_10.action = .yes ∧ qualification check_81029a0064d7_10 e = .yes :=
  review_iff check_81029a0064d7_10 e
example : tests check_81029a0064d7_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第二十六条（节选）　在河道管理范围内采砂，影响河势稳定或者危及堤防安全的，县级以上人民政府水行政主管部门应当划定河道采砂禁采区和规定禁采期，并向社会予以公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c3c655e3f95_26 : Rule :=
  ⟨"在河道管理范围内采砂，影响河势稳定或者危及堤防安全的", "县级以上人民政府水行政主管部门", "", "划定河道采砂禁采区和规定禁采期，并向社会予以公告", .duty⟩
theorem rule_0c3c655e3f95_26 (e : Evidence) :
    review check_0c3c655e3f95_26 e = outcome check_0c3c655e3f95_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c3c655e3f95_26.context = .yes ∧ e.party check_0c3c655e3f95_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c3c655e3f95_26.action = .yes ∧ qualification check_0c3c655e3f95_26 e = .yes :=
  review_iff check_0c3c655e3f95_26 e
example : tests check_0c3c655e3f95_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第三十七条（节选）　单位和个人直接从江河、湖泊、水工程拦蓄的水域内或者地下取用水资源，应当依法向县级以上人民政府水行政主管部门申请领取取水许可证，并缴纳水资源费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c3c655e3f95_37 : Rule :=
  ⟨"单位和个人直接从江河、湖泊、水工程拦蓄的水域内或者地下取用水资源，", "本分句依上下文确定的适用主体", "依法", "向县级以上人民政府水行政主管部门申请领取取水许可证，并缴纳水资源费", .duty⟩
theorem rule_0c3c655e3f95_37 (e : Evidence) :
    review check_0c3c655e3f95_37 e = outcome check_0c3c655e3f95_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c3c655e3f95_37.context = .yes ∧ e.party check_0c3c655e3f95_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c3c655e3f95_37.action = .yes ∧ qualification check_0c3c655e3f95_37 e = .yes :=
  review_iff check_0c3c655e3f95_37 e
example : tests check_0c3c655e3f95_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第十条（节选）　单位和个人从事水产苗种生产，应当经县级以上人民政府渔业行政主管部门批准，取得水产苗种生产许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_390c586843c6_10 : Rule :=
  ⟨"单位和个人从事水产苗种生产，", "本分句依上下文确定的适用主体", "", "经县级以上人民政府渔业行政主管部门批准，取得水产苗种生产许可证", .duty⟩
theorem rule_390c586843c6_10 (e : Evidence) :
    review check_390c586843c6_10 e = outcome check_390c586843c6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_390c586843c6_10.context = .yes ∧ e.party check_390c586843c6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_390c586843c6_10.action = .yes ∧ qualification check_390c586843c6_10 e = .yes :=
  review_iff check_390c586843c6_10 e
example : tests check_390c586843c6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第十七条（节选）　在重点渔业水域不得从事拆船业。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_390c586843c6_17 : Rule :=
  ⟨"在重点渔业水域", "本分句依上下文确定的适用主体", "", "从事拆船业", .ban⟩
theorem rule_390c586843c6_17 (e : Evidence) :
    review check_390c586843c6_17 e = outcome check_390c586843c6_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_390c586843c6_17.context = .yes ∧ e.party check_390c586843c6_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_390c586843c6_17.action = .yes ∧ qualification check_390c586843c6_17 e = .yes :=
  review_iff check_390c586843c6_17 e
example : tests check_390c586843c6_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第二条（节选）　河流、湖泊等的湿地保护、利用及相关管理活动还应当适用《中华人民共和国黄河保护法》《中华人民共和国水法》等有关法律、法规的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_33c0bf768101_2 : Rule :=
  ⟨"河流、湖泊等的湿地保护、利用及相关管理活动还", "本分句依上下文确定的适用主体", "", "适用《中华人民共和国黄河保护法》《中华人民共和国水法》等有关法律、法规的规定", .duty⟩
theorem rule_33c0bf768101_2 (e : Evidence) :
    review check_33c0bf768101_2 e = outcome check_33c0bf768101_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_33c0bf768101_2.context = .yes ∧ e.party check_33c0bf768101_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33c0bf768101_2.action = .yes ∧ qualification check_33c0bf768101_2 e = .yes :=
  review_iff check_33c0bf768101_2 e
example : tests check_33c0bf768101_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第十条（节选）　石油天然气开采的钻井、采油、修井等作业，应当根据地质条件和作业环境，编制井控程序和措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_921601252106_10 : Rule :=
  ⟨"石油天然气开采的钻井、采油、修井等作业，", "本分句依上下文确定的适用主体", "", "根据地质条件和作业环境，编制井控程序和措施", .duty⟩
theorem rule_921601252106_10 (e : Evidence) :
    review check_921601252106_10 e = outcome check_921601252106_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_921601252106_10.context = .yes ∧ e.party check_921601252106_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_921601252106_10.action = .yes ∧ qualification check_921601252106_10 e = .yes :=
  review_iff check_921601252106_10 e
example : tests check_921601252106_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第十三条（节选）　矿长和主管安全生产、技术工作的副矿长以及安全生产管理机构负责人，必须经过培训、考核，具备安全专业知识，具有安全生产和处理矿山事故的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_921601252106_13 : Rule :=
  ⟨"矿长和主管安全生产、技术工作的副矿长以及安全生产管理机构负责人，", "本分句依上下文确定的适用主体", "", "经过培训、考核，具备安全专业知识，具有安全生产和处理矿山事故的能力", .duty⟩
theorem rule_921601252106_13 (e : Evidence) :
    review check_921601252106_13 e = outcome check_921601252106_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_921601252106_13.context = .yes ∧ e.party check_921601252106_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_921601252106_13.action = .yes ∧ qualification check_921601252106_13 e = .yes :=
  review_iff check_921601252106_13 e
example : tests check_921601252106_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第八条（节选）　突发事件应对工作经费由县级以上人民政府财政予以保障，专款专用，审计、财政部门应当对资金使用情况进行监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d2631f4608e_8 : Rule :=
  ⟨"突发事件应对工作经费由县级以上人民政府财政予以保障，专款专用", "审计、财政部门", "", "对资金使用情况进行监督", .duty⟩
theorem rule_3d2631f4608e_8 (e : Evidence) :
    review check_3d2631f4608e_8 e = outcome check_3d2631f4608e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d2631f4608e_8.context = .yes ∧ e.party check_3d2631f4608e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d2631f4608e_8.action = .yes ∧ qualification check_3d2631f4608e_8 e = .yes :=
  review_iff check_3d2631f4608e_8 e
example : tests check_3d2631f4608e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第三十四条（节选）　负责组织处置突发事件的人民政府可以根据需要在突发事件发生地成立现场应急指挥机构，具体组织、指挥和协调突发事件应对处置工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d2631f4608e_34 : Rule :=
  ⟨"负责组织处置突发事件的人民政府", "负责组织处置突发事件的人民政府", "", "根据需要在突发事件发生地成立现场应急指挥机构，具体组织、指挥和协调突发事件应对处置工作", .choice⟩
theorem rule_3d2631f4608e_34 (e : Evidence) :
    review check_3d2631f4608e_34 e = outcome check_3d2631f4608e_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d2631f4608e_34.context = .yes ∧ e.party check_3d2631f4608e_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d2631f4608e_34.action = .yes ∧ qualification check_3d2631f4608e_34 e = .yes :=
  review_iff check_3d2631f4608e_34 e
example : tests check_3d2631f4608e_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第三条（节选）　野生动物保护工作应当贯彻习近平生态文明思想，遵循保护优先、规范利用、严格监管、公众参与的原则，加强对重要生态系统保护和修复，鼓励和支持开展野生动物科学研究与应用，推动绿色发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32cd9c7b7453_3 : Rule :=
  ⟨"野生动物保护工作", "野生动物保护工作", "", "贯彻习近平生态文明思想，遵循保护优先、规范利用、严格监管、公众参与的原则，加强对重要生态系统保护和修复，鼓励和支持开展野生动物科学研究与应用，推动绿色发展", .duty⟩
theorem rule_32cd9c7b7453_3 (e : Evidence) :
    review check_32cd9c7b7453_3 e = outcome check_32cd9c7b7453_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_32cd9c7b7453_3.context = .yes ∧ e.party check_32cd9c7b7453_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32cd9c7b7453_3.action = .yes ∧ qualification check_32cd9c7b7453_3 e = .yes :=
  review_iff check_32cd9c7b7453_3 e
example : tests check_32cd9c7b7453_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第十四条（节选）　猎捕省重点保护野生动物的，应当向市（州）人民政府野生动物保护主管部门申请核发狩猎证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_32cd9c7b7453_14 : Rule :=
  ⟨"猎捕省重点保护野生动物的，", "本分句依上下文确定的适用主体", "", "向市（州）人民政府野生动物保护主管部门申请核发狩猎证", .duty⟩
theorem rule_32cd9c7b7453_14 (e : Evidence) :
    review check_32cd9c7b7453_14 e = outcome check_32cd9c7b7453_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_32cd9c7b7453_14.context = .yes ∧ e.party check_32cd9c7b7453_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32cd9c7b7453_14.action = .yes ∧ qualification check_32cd9c7b7453_14 e = .yes :=
  review_iff check_32cd9c7b7453_14 e
example : tests check_32cd9c7b7453_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第十四条（节选）　对于依法举行的集会、游行、示威，主管机关应当派出人民警察维持交通秩序和社会秩序，保障集会、游行的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2076942d25df_14 : Rule :=
  ⟨"对于依法举行的集会、游行、示威", "主管机关", "", "派出人民警察维持交通秩序和社会秩序，保障集会、游行的顺利进行", .duty⟩
theorem rule_2076942d25df_14 (e : Evidence) :
    review check_2076942d25df_14 e = outcome check_2076942d25df_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2076942d25df_14.context = .yes ∧ e.party check_2076942d25df_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2076942d25df_14.action = .yes ∧ qualification check_2076942d25df_14 e = .yes :=
  review_iff check_2076942d25df_14 e
example : tests check_2076942d25df_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第二十五条（节选）　居民委员会选举可以一次性投票选举主任、副主任和委员；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_844369fb9bf6_25 : Rule :=
  ⟨"居民委员会选举", "居民委员会选举", "", "一次性投票选举主任、副主任和委员", .choice⟩
theorem rule_844369fb9bf6_25 (e : Evidence) :
    review check_844369fb9bf6_25 e = outcome check_844369fb9bf6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_844369fb9bf6_25.context = .yes ∧ e.party check_844369fb9bf6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_844369fb9bf6_25.action = .yes ∧ qualification check_844369fb9bf6_25 e = .yes :=
  review_iff check_844369fb9bf6_25 e
example : tests check_844369fb9bf6_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第三十七条（节选）　本社区十分之一以上有选举权的居民或者户的代表，或者三分之一以上的居民代表联名，可以书面提出罢免居民委员会成员的要求，并说明要求罢免的理由。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_844369fb9bf6_37 : Rule :=
  ⟨"本社区十分之一以上有选举权的居民或者户的代表，或者三分之一以上的居民代表联名，", "本分句依上下文确定的适用主体", "", "书面提出罢免居民委员会成员的要求，并说明要求罢免的理由", .choice⟩
theorem rule_844369fb9bf6_37 (e : Evidence) :
    review check_844369fb9bf6_37 e = outcome check_844369fb9bf6_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_844369fb9bf6_37.context = .yes ∧ e.party check_844369fb9bf6_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_844369fb9bf6_37.action = .yes ∧ qualification check_844369fb9bf6_37 e = .yes :=
  review_iff check_844369fb9bf6_37 e
example : tests check_844369fb9bf6_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第十四条（节选）　机关、团体、企业事业单位以及其他组织应当开展国家安全宣传教育，加强意识形态安全工作，落实意识形态工作责任制，加强阵地建设和管理，培育和践行社会主义核心价值观，继承和弘扬中华民族优秀传统文化，坚决防范和抵制不良思想文化影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_977271dc10d2_14 : Rule :=
  ⟨"机关、团体、企业事业单位以及其他组织", "机关、团体、企业事业单位以及其他组织", "", "开展国家安全宣传教育，加强意识形态安全工作，落实意识形态工作责任制，加强阵地建设和管理，培育和践行社会主义核心价值观，继承和弘扬中华民族优秀传统文化，坚决防范和抵制不良思想文化影响", .duty⟩
theorem rule_977271dc10d2_14 (e : Evidence) :
    review check_977271dc10d2_14 e = outcome check_977271dc10d2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_977271dc10d2_14.context = .yes ∧ e.party check_977271dc10d2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_977271dc10d2_14.action = .yes ∧ qualification check_977271dc10d2_14 e = .yes :=
  review_iff check_977271dc10d2_14 e
example : tests check_977271dc10d2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第十九条（节选）　人民法院、人民检察院、公安机关等单位在执法办案中应当坚持司法为民、公正司法，严格落实司法责任制，防止因案件办理引发新的矛盾风险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_977271dc10d2_19 : Rule :=
  ⟨"人民法院、人民检察院、公安机关等单位在执法办案中", "本分句依上下文确定的适用主体", "", "坚持司法为民、公正司法，严格落实司法责任制，防止因案件办理引发新的矛盾风险", .duty⟩
theorem rule_977271dc10d2_19 (e : Evidence) :
    review check_977271dc10d2_19 e = outcome check_977271dc10d2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_977271dc10d2_19.context = .yes ∧ e.party check_977271dc10d2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_977271dc10d2_19.action = .yes ∧ qualification check_977271dc10d2_19 e = .yes :=
  review_iff check_977271dc10d2_19 e
example : tests check_977271dc10d2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第四十四条（节选）　给排水、供电、供气、供热、供油、通信等相关主管部门及经营单位，应当加强管理区域内管线和设施设备的安全运行和维护管理，及时排查消除安全隐患，配合公安机关依法查处破坏管线和设施设备的违法犯罪行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_977271dc10d2_44 : Rule :=
  ⟨"给排水、供电、供气、供热、供油、通信等相关主管部门及经营单位，", "本分句依上下文确定的适用主体", "", "加强管理区域内管线和设施设备的安全运行和维护管理，及时排查消除安全隐患，配合公安机关依法查处破坏管线和设施设备的违法犯罪行为", .duty⟩
theorem rule_977271dc10d2_44 (e : Evidence) :
    review check_977271dc10d2_44 e = outcome check_977271dc10d2_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_977271dc10d2_44.context = .yes ∧ e.party check_977271dc10d2_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_977271dc10d2_44.action = .yes ∧ qualification check_977271dc10d2_44 e = .yes :=
  review_iff check_977271dc10d2_44 e
example : tests check_977271dc10d2_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第四十五条（节选）　危险物品的生产、运输、储存、销售、使用、进出口等相关单位应当依法实行经营许可、经营备案、流向跟踪、销售购买人员登记、失窃被抢和可疑情况报告等安全管理制度，做好内部安全管理工作，并配合政府相关部门的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_977271dc10d2_45 : Rule :=
  ⟨"危险物品的生产、运输、储存、销售、使用、进出口等相关单位", "危险物品的生产、运输、储存、销售、使用、进出口等相关单位", "依法", "实行经营许可、经营备案、流向跟踪、销售购买人员登记、失窃被抢和可疑情况报告等安全管理制度，做好内部安全管理工作，并配合政府相关部门的监督检查", .duty⟩
theorem rule_977271dc10d2_45 (e : Evidence) :
    review check_977271dc10d2_45 e = outcome check_977271dc10d2_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_977271dc10d2_45.context = .yes ∧ e.party check_977271dc10d2_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_977271dc10d2_45.action = .yes ∧ qualification check_977271dc10d2_45 e = .yes :=
  review_iff check_977271dc10d2_45 e
example : tests check_977271dc10d2_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第十一条（节选）　药品广告除符合《中华人民共和国广告法》规定外，不得含有医疗机构的名称、地址、联系方式、诊疗项目、诊疗方法以及有关义诊、医疗咨询、开设特约门诊等医疗服务的内容。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78669e779933_11 : Rule :=
  ⟨"药品广告除符合《中华人民共和国广告法》规定外，", "本分句依上下文确定的适用主体", "", "含有医疗机构的名称、地址、联系方式、诊疗项目、诊疗方法以及有关义诊、医疗咨询、开设特约门诊等医疗服务的内容", .ban⟩
theorem rule_78669e779933_11 (e : Evidence) :
    review check_78669e779933_11 e = outcome check_78669e779933_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_78669e779933_11.context = .yes ∧ e.party check_78669e779933_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78669e779933_11.action = .yes ∧ qualification check_78669e779933_11 e = .yes :=
  review_iff check_78669e779933_11 e
example : tests check_78669e779933_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第五条（节选）　发展与改革、文化、建设、财政、教育、新闻出版、工商行政管理、食品药品监督和无线电管理等部门，应当按照各自职责做好广播电视管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f2d1f22e0c42_5 : Rule :=
  ⟨"发展与改革、文化、建设、财政、教育、新闻出版、工商行政管理、食品药品监督和无线电管理等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责做好广播电视管理工作", .duty⟩
theorem rule_f2d1f22e0c42_5 (e : Evidence) :
    review check_f2d1f22e0c42_5 e = outcome check_f2d1f22e0c42_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2d1f22e0c42_5.context = .yes ∧ e.party check_f2d1f22e0c42_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2d1f22e0c42_5.action = .yes ∧ qualification check_f2d1f22e0c42_5 e = .yes :=
  review_iff check_f2d1f22e0c42_5 e
example : tests check_f2d1f22e0c42_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第二十五条（节选）　开发区应当围绕特色优势主导产业加快打造绿色化工、新材料、新能源及新能源装备制造、生物医药、电子电器、数据信息、食品及农产品加工等专精特新产业园区，提升产业专业化水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2f21c192f35_25 : Rule :=
  ⟨"开发区", "本分句依上下文确定的适用主体", "", "围绕特色优势主导产业加快打造绿色化工、新材料、新能源及新能源装备制造、生物医药、电子电器、数据信息、食品及农产品加工等专精特新产业园区，提升产业专业化水平", .duty⟩
theorem rule_a2f21c192f35_25 (e : Evidence) :
    review check_a2f21c192f35_25 e = outcome check_a2f21c192f35_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2f21c192f35_25.context = .yes ∧ e.party check_a2f21c192f35_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2f21c192f35_25.action = .yes ∧ qualification check_a2f21c192f35_25 e = .yes :=
  review_iff check_a2f21c192f35_25 e
example : tests check_a2f21c192f35_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第二条（节选）　公民应当依法服兵役，自觉依照法律法规的规定接受征集。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9888a05829f_2 : Rule :=
  ⟨"公民", "公民", "依法", "服兵役，自觉依照法律法规的规定接受征集", .duty⟩
theorem rule_f9888a05829f_2 (e : Evidence) :
    review check_f9888a05829f_2 e = outcome check_f9888a05829f_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9888a05829f_2.context = .yes ∧ e.party check_f9888a05829f_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9888a05829f_2.action = .yes ∧ qualification check_f9888a05829f_2 e = .yes :=
  review_iff check_f9888a05829f_2 e
example : tests check_f9888a05829f_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第七条（节选）　普通高等学校、技师学院、高级技工学校负责征兵工作的机构，应当协助兵役机关做好征兵宣传与动员、兵役登记、兵员预征预储和入伍学生学籍保留、学费资助、退役复学升学等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9888a05829f_7 : Rule :=
  ⟨"普通高等学校、技师学院、高级技工学校负责征兵工作的机构，", "本分句依上下文确定的适用主体", "", "协助兵役机关做好征兵宣传与动员、兵役登记、兵员预征预储和入伍学生学籍保留、学费资助、退役复学升学等工作", .duty⟩
theorem rule_f9888a05829f_7 (e : Evidence) :
    review check_f9888a05829f_7 e = outcome check_f9888a05829f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9888a05829f_7.context = .yes ∧ e.party check_f9888a05829f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9888a05829f_7.action = .yes ∧ qualification check_f9888a05829f_7 e = .yes :=
  review_iff check_f9888a05829f_7 e
example : tests check_f9888a05829f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第十八条（节选）　县级以上人民政府征兵办公室应当按照役前教育有关规定，组织体格检查合格、政治考核通过的应征公民进行役前教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9888a05829f_18 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "按照役前教育有关规定，组织体格检查合格、政治考核通过的应征公民进行役前教育", .duty⟩
theorem rule_f9888a05829f_18 (e : Evidence) :
    review check_f9888a05829f_18 e = outcome check_f9888a05829f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9888a05829f_18.context = .yes ∧ e.party check_f9888a05829f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9888a05829f_18.action = .yes ∧ qualification check_f9888a05829f_18 e = .yes :=
  review_iff check_f9888a05829f_18 e
example : tests check_f9888a05829f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第六条（节选）　涉及国家安全、国家秘密、国家实行许可证制度和重大利益需要保密的技术进入技术市场，以及向境外出口技术或者向外商投资企业转让、许可技术，应当按照国家有关规定执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee87960ac23f_6 : Rule :=
  ⟨"涉及国家安全、国家秘密、国家实行许可证制度和重大利益需要保密的技术进入技术市场，以及向境外出口技术或者向外商投资企业转让、许可技术，", "本分句依上下文确定的适用主体", "", "按照国家有关规定执行", .duty⟩
theorem rule_ee87960ac23f_6 (e : Evidence) :
    review check_ee87960ac23f_6 e = outcome check_ee87960ac23f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee87960ac23f_6.context = .yes ∧ e.party check_ee87960ac23f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee87960ac23f_6.action = .yes ∧ qualification check_ee87960ac23f_6 e = .yes :=
  review_iff check_ee87960ac23f_6 e
example : tests check_ee87960ac23f_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第十条（节选）　涉及国家安全、国家秘密不适宜进行招标的项目，招标人应当向项目审批、核准部门提交国家安全、国家保密规定；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bbe0c75b8c95_10 : Rule :=
  ⟨"涉及国家安全、国家秘密不适宜进行招标的项目，招标人", "本分句依上下文确定的适用主体", "", "向项目审批、核准部门提交国家安全、国家保密规定", .duty⟩
theorem rule_bbe0c75b8c95_10 (e : Evidence) :
    review check_bbe0c75b8c95_10 e = outcome check_bbe0c75b8c95_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbe0c75b8c95_10.context = .yes ∧ e.party check_bbe0c75b8c95_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbe0c75b8c95_10.action = .yes ∧ qualification check_bbe0c75b8c95_10 e = .yes :=
  review_iff check_bbe0c75b8c95_10 e
example : tests check_bbe0c75b8c95_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第十五条（节选）　公民应当文明就医，遵守就医秩序和医疗场所有关规章制度，尊重和服从医护人员的指导和管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b990d1ddba2_15 : Rule :=
  ⟨"公民", "公民", "", "文明就医，遵守就医秩序和医疗场所有关规章制度，尊重和服从医护人员的指导和管理", .duty⟩
theorem rule_7b990d1ddba2_15 (e : Evidence) :
    review check_7b990d1ddba2_15 e = outcome check_7b990d1ddba2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b990d1ddba2_15.context = .yes ∧ e.party check_7b990d1ddba2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b990d1ddba2_15.action = .yes ∧ qualification check_7b990d1ddba2_15 e = .yes :=
  review_iff check_7b990d1ddba2_15 e
example : tests check_7b990d1ddba2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第十二条（节选）　在文物保护单位的建设控制地带内进行建设工程，应当对文物保护单位历史风貌的影响程度进行评估；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7cee6142817_12 : Rule :=
  ⟨"在文物保护单位的建设控制地带内进行建设工程，", "本分句依上下文确定的适用主体", "", "对文物保护单位历史风貌的影响程度进行评估", .duty⟩
theorem rule_a7cee6142817_12 (e : Evidence) :
    review check_a7cee6142817_12 e = outcome check_a7cee6142817_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7cee6142817_12.context = .yes ∧ e.party check_a7cee6142817_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7cee6142817_12.action = .yes ∧ qualification check_a7cee6142817_12 e = .yes :=
  review_iff check_a7cee6142817_12 e
example : tests check_a7cee6142817_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第三十条（节选）　县级以上人民政府旅游主管部门应当会同发展和改革、财政、教育、人力资源和社会保障等部门加大旅游人才培养和引进力度，加强与高等院校、科研院所、智库等合作，为旅游资源开发和旅游业发展提供智力支持；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00a1e21648f1_30 : Rule :=
  ⟨"县级以上人民政府旅游主管部门", "县级以上人民政府旅游主管部门", "", "会同发展和改革、财政、教育、人力资源和社会保障等部门加大旅游人才培养和引进力度，加强与高等院校、科研院所、智库等合作，为旅游资源开发和旅游业发展提供智力支持", .duty⟩
theorem rule_00a1e21648f1_30 (e : Evidence) :
    review check_00a1e21648f1_30 e = outcome check_00a1e21648f1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_00a1e21648f1_30.context = .yes ∧ e.party check_00a1e21648f1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00a1e21648f1_30.action = .yes ∧ qualification check_00a1e21648f1_30 e = .yes :=
  review_iff check_00a1e21648f1_30 e
example : tests check_00a1e21648f1_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第二十五条（节选）　村民委员会选举可以一次性投票选举主任、副主任和委员；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6171613955d9_25 : Rule :=
  ⟨"村民委员会选举", "村民委员会选举", "", "一次性投票选举主任、副主任和委员", .choice⟩
theorem rule_6171613955d9_25 (e : Evidence) :
    review check_6171613955d9_25 e = outcome check_6171613955d9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6171613955d9_25.context = .yes ∧ e.party check_6171613955d9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6171613955d9_25.action = .yes ∧ qualification check_6171613955d9_25 e = .yes :=
  review_iff check_6171613955d9_25 e
example : tests check_6171613955d9_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第二十一条（节选）　销售的林木种苗应当包装并附有标签。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72699bfb0296_21 : Rule :=
  ⟨"销售的林木种苗", "本分句依上下文确定的适用主体", "", "包装并附有标签", .duty⟩
theorem rule_72699bfb0296_21 (e : Evidence) :
    review check_72699bfb0296_21 e = outcome check_72699bfb0296_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_72699bfb0296_21.context = .yes ∧ e.party check_72699bfb0296_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72699bfb0296_21.action = .yes ∧ qualification check_72699bfb0296_21 e = .yes :=
  review_iff check_72699bfb0296_21 e
example : tests check_72699bfb0296_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第三十条（节选）　经省级人民政府有关主管部门考核合格的县级以上林木种苗质量检验机构，可以依法承担本辖区内的林木种苗质量检验工作，并出具林木种苗质量检验证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72699bfb0296_30 : Rule :=
  ⟨"经省级人民政府有关主管部门考核合格的县级以上林木种苗质量检验机构，", "本分句依上下文确定的适用主体", "依法", "承担本辖区内的林木种苗质量检验工作，并出具林木种苗质量检验证", .choice⟩
theorem rule_72699bfb0296_30 (e : Evidence) :
    review check_72699bfb0296_30 e = outcome check_72699bfb0296_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_72699bfb0296_30.context = .yes ∧ e.party check_72699bfb0296_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72699bfb0296_30.action = .yes ∧ qualification check_72699bfb0296_30 e = .yes :=
  review_iff check_72699bfb0296_30 e
example : tests check_72699bfb0296_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第三十一条（节选）　产品质量监督部门安排的林木种苗质量监督抽查不得收费，所需经费由同级财政支付；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72699bfb0296_31 : Rule :=
  ⟨"产品质量监督部门安排的林木种苗质量监督抽查", "本分句依上下文确定的适用主体", "", "收费，所需经费由同级财政支付", .ban⟩
theorem rule_72699bfb0296_31 (e : Evidence) :
    review check_72699bfb0296_31 e = outcome check_72699bfb0296_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_72699bfb0296_31.context = .yes ∧ e.party check_72699bfb0296_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72699bfb0296_31.action = .yes ∧ qualification check_72699bfb0296_31 e = .yes :=
  review_iff check_72699bfb0296_31 e
example : tests check_72699bfb0296_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第十六条（节选）　从事档案服务的企业，应当具备国家规定的条件，符合相关资质要求，遵守有关安全保密规定，并接受档案主管部门的监督和指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc9a48e43f00_16 : Rule :=
  ⟨"从事档案服务的企业，", "本分句依上下文确定的适用主体", "", "具备国家规定的条件，符合相关资质要求，遵守有关安全保密规定，并接受档案主管部门的监督和指导", .duty⟩
theorem rule_bc9a48e43f00_16 (e : Evidence) :
    review check_bc9a48e43f00_16 e = outcome check_bc9a48e43f00_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc9a48e43f00_16.context = .yes ∧ e.party check_bc9a48e43f00_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc9a48e43f00_16.action = .yes ∧ qualification check_bc9a48e43f00_16 e = .yes :=
  review_iff check_bc9a48e43f00_16 e
example : tests check_bc9a48e43f00_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第七条（节选）　残疾人可以向户籍所在地或者经常居住地的县（市、区）残疾人联合会申请办理《中华人民共和国残疾人证》（以下简称残疾人证）有关事项。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9605f80d088_7 : Rule :=
  ⟨"残疾人", "本分句依上下文确定的适用主体", "", "向户籍所在地或者经常居住地的县（市、区）残疾人联合会申请办理《中华人民共和国残疾人证》（以下简称残疾人证）有关事项", .choice⟩
theorem rule_f9605f80d088_7 (e : Evidence) :
    review check_f9605f80d088_7 e = outcome check_f9605f80d088_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9605f80d088_7.context = .yes ∧ e.party check_f9605f80d088_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9605f80d088_7.action = .yes ∧ qualification check_f9605f80d088_7 e = .yes :=
  review_iff check_f9605f80d088_7 e
example : tests check_f9605f80d088_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
