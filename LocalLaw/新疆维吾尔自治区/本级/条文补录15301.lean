import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第十六条（节选）　经开区应当根据产业发展需要，完善高层次人才引进、培养、服务、激励等相关政策，在住房安置、医疗保障、教育就业、社会保障、创业投资等方面提供便利化服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97bf0be8645e_16 : Rule :=
  ⟨"经开区", "本分句依上下文确定的适用主体", "", "根据产业发展需要，完善高层次人才引进、培养、服务、激励等相关政策，在住房安置、医疗保障、教育就业、社会保障、创业投资等方面提供便利化服务", .duty⟩
theorem rule_97bf0be8645e_16 (e : Evidence) :
    review check_97bf0be8645e_16 e = outcome check_97bf0be8645e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_97bf0be8645e_16.context = .yes ∧ e.party check_97bf0be8645e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97bf0be8645e_16.action = .yes ∧ qualification check_97bf0be8645e_16 e = .yes :=
  review_iff check_97bf0be8645e_16 e
example : tests check_97bf0be8645e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆塔城重点开发开放试验区条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861145837e5c54
原文节选
第二十六条（节选）　先行发展区应当利用区位和政策优势，重点发展边境贸易、进出口加工、仓储物流以及电子商务、现代金融、会议展览、医疗保健等现代服务业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f1bbb8eef54_26 : Rule :=
  ⟨"先行发展区", "本分句依上下文确定的适用主体", "", "利用区位和政策优势，重点发展边境贸易、进出口加工、仓储物流以及电子商务、现代金融、会议展览、医疗保健等现代服务业", .duty⟩
theorem rule_8f1bbb8eef54_26 (e : Evidence) :
    review check_8f1bbb8eef54_26 e = outcome check_8f1bbb8eef54_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f1bbb8eef54_26.context = .yes ∧ e.party check_8f1bbb8eef54_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f1bbb8eef54_26.action = .yes ∧ qualification check_8f1bbb8eef54_26 e = .yes :=
  review_iff check_8f1bbb8eef54_26 e
example : tests check_8f1bbb8eef54_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第四条（节选）　发展中医药事业应当遵循中医药发展规律，保持和发挥中医药特色和优势，坚持中西医并重，促进中西医结合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_4 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，保持和发挥中医药特色和优势，坚持中西医并重，促进中西医结合", .duty⟩
theorem rule_731d4972a73f_4 (e : Evidence) :
    review check_731d4972a73f_4 e = outcome check_731d4972a73f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_4.context = .yes ∧ e.party check_731d4972a73f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_4.action = .yes ∧ qualification check_731d4972a73f_4 e = .yes :=
  review_iff check_731d4972a73f_4 e
example : tests check_731d4972a73f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第五条（节选）　县级以上人民政府应当加强对中医药工作的领导，将中医药事业纳入国民经济和社会发展规划，完善中医药管理、服务、产业和保障体系，统筹推进中医药事业高质量发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_5 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对中医药工作的领导，将中医药事业纳入国民经济和社会发展规划，完善中医药管理、服务、产业和保障体系，统筹推进中医药事业高质量发展", .duty⟩
theorem rule_731d4972a73f_5 (e : Evidence) :
    review check_731d4972a73f_5 e = outcome check_731d4972a73f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_5.context = .yes ∧ e.party check_731d4972a73f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_5.action = .yes ∧ qualification check_731d4972a73f_5 e = .yes :=
  review_iff check_731d4972a73f_5 e
example : tests check_731d4972a73f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第七条（节选）　县级以上人民政府应当加强中医药服务体系建设，举办规模适宜的中医医疗机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_7 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强中医药服务体系建设，举办规模适宜的中医医疗机构", .duty⟩
theorem rule_731d4972a73f_7 (e : Evidence) :
    review check_731d4972a73f_7 e = outcome check_731d4972a73f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_7.context = .yes ∧ e.party check_731d4972a73f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_7.action = .yes ∧ qualification check_731d4972a73f_7 e = .yes :=
  review_iff check_731d4972a73f_7 e
example : tests check_731d4972a73f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第九条（节选）　中医医疗机构应当坚持以中医药服务为主的办院模式和服务功能，按照国家和自治区的有关技术规范和标准提供中医药服务，发挥中医药的特色和优势，提升中医药服务能力和水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_9 : Rule :=
  ⟨"中医医疗机构", "中医医疗机构", "", "坚持以中医药服务为主的办院模式和服务功能，按照国家和自治区的有关技术规范和标准提供中医药服务，发挥中医药的特色和优势，提升中医药服务能力和水平", .duty⟩
theorem rule_731d4972a73f_9 (e : Evidence) :
    review check_731d4972a73f_9 e = outcome check_731d4972a73f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_9.context = .yes ∧ e.party check_731d4972a73f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_9.action = .yes ∧ qualification check_731d4972a73f_9 e = .yes :=
  review_iff check_731d4972a73f_9 e
example : tests check_731d4972a73f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第十一条（节选）　在医疗联合体建设过程中，不得变相取消、合并中医医院，或者改变其功能定位。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_11 : Rule :=
  ⟨"在医疗联合体建设过程中，", "本分句依上下文确定的适用主体", "", "变相取消、合并中医医院，或者改变其功能定位", .ban⟩
theorem rule_731d4972a73f_11 (e : Evidence) :
    review check_731d4972a73f_11 e = outcome check_731d4972a73f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_11.context = .yes ∧ e.party check_731d4972a73f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_11.action = .yes ∧ qualification check_731d4972a73f_11 e = .yes :=
  review_iff check_731d4972a73f_11 e
example : tests check_731d4972a73f_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第十六条（节选）　自治区人民政府中医药主管部门应当支持中医医疗机构信息化建设，鼓励中医医疗机构运用互联网等现代信息技术，发展中医远程医疗、移动医疗、智慧医疗等新型医疗服务模式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_16 : Rule :=
  ⟨"自治区人民政府中医药主管部门", "自治区人民政府中医药主管部门", "", "支持中医医疗机构信息化建设，鼓励中医医疗机构运用互联网等现代信息技术，发展中医远程医疗、移动医疗、智慧医疗等新型医疗服务模式", .duty⟩
theorem rule_731d4972a73f_16 (e : Evidence) :
    review check_731d4972a73f_16 e = outcome check_731d4972a73f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_16.context = .yes ∧ e.party check_731d4972a73f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_16.action = .yes ∧ qualification check_731d4972a73f_16 e = .yes :=
  review_iff check_731d4972a73f_16 e
example : tests check_731d4972a73f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第十七条（节选）　自治区人民政府应当制定中药保护和产业发展规划，发挥中药资源优势，加快中药产业高质量发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_17 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "制定中药保护和产业发展规划，发挥中药资源优势，加快中药产业高质量发展", .duty⟩
theorem rule_731d4972a73f_17 (e : Evidence) :
    review check_731d4972a73f_17 e = outcome check_731d4972a73f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_17.context = .yes ∧ e.party check_731d4972a73f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_17.action = .yes ∧ qualification check_731d4972a73f_17 e = .yes :=
  review_iff check_731d4972a73f_17 e
example : tests check_731d4972a73f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第十八条（节选）　自治区人民政府应当加强野生中药资源的保护与发展，完善分级保护制度，促进野生中药资源可持续发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_18 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "加强野生中药资源的保护与发展，完善分级保护制度，促进野生中药资源可持续发展", .duty⟩
theorem rule_731d4972a73f_18 (e : Evidence) :
    review check_731d4972a73f_18 e = outcome check_731d4972a73f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_18.context = .yes ∧ e.party check_731d4972a73f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_18.action = .yes ∧ qualification check_731d4972a73f_18 e = .yes :=
  review_iff check_731d4972a73f_18 e
example : tests check_731d4972a73f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二十条（节选）　自治区人民政府中医药主管部门应当会同有关部门制定发布新疆道地中药材目录并探索建立标准质量评价体系，制定种植区划，优化生产基地布局。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_20 : Rule :=
  ⟨"自治区人民政府中医药主管部门", "自治区人民政府中医药主管部门", "", "会同有关部门制定发布新疆道地中药材目录并探索建立标准质量评价体系，制定种植区划，优化生产基地布局", .duty⟩
theorem rule_731d4972a73f_20 (e : Evidence) :
    review check_731d4972a73f_20 e = outcome check_731d4972a73f_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_20.context = .yes ∧ e.party check_731d4972a73f_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_20.action = .yes ∧ qualification check_731d4972a73f_20 e = .yes :=
  review_iff check_731d4972a73f_20 e
example : tests check_731d4972a73f_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二十二条（节选）　自治区人民政府应当建立覆盖全品种、全过程、可追溯的中药材质量监管体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_22 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立覆盖全品种、全过程、可追溯的中药材质量监管体系", .duty⟩
theorem rule_731d4972a73f_22 (e : Evidence) :
    review check_731d4972a73f_22 e = outcome check_731d4972a73f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_22.context = .yes ∧ e.party check_731d4972a73f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_22.action = .yes ∧ qualification check_731d4972a73f_22 e = .yes :=
  review_iff check_731d4972a73f_22 e
example : tests check_731d4972a73f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二十三条（节选）　自治区人民政府有关部门应当采取措施发展中药材现代流通体系和电子商务，完善与中药材进出口贸易相关的仓储物流、检验检测、期货交易等配套服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_23 : Rule :=
  ⟨"自治区人民政府有关部门", "自治区人民政府有关部门", "", "采取措施发展中药材现代流通体系和电子商务，完善与中药材进出口贸易相关的仓储物流、检验检测、期货交易等配套服务", .duty⟩
theorem rule_731d4972a73f_23 (e : Evidence) :
    review check_731d4972a73f_23 e = outcome check_731d4972a73f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_23.context = .yes ∧ e.party check_731d4972a73f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_23.action = .yes ∧ qualification check_731d4972a73f_23 e = .yes :=
  review_iff check_731d4972a73f_23 e
example : tests check_731d4972a73f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二十七条（节选）　自治区人民政府应当支持专门实施中医药教育高等院校建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_27 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "支持专门实施中医药教育高等院校建设", .duty⟩
theorem rule_731d4972a73f_27 (e : Evidence) :
    review check_731d4972a73f_27 e = outcome check_731d4972a73f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_27.context = .yes ∧ e.party check_731d4972a73f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_27.action = .yes ∧ qualification check_731d4972a73f_27 e = .yes :=
  review_iff check_731d4972a73f_27 e
example : tests check_731d4972a73f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二十八条（节选）　自治区人民政府应当积极发展中医药职业教育和技能培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_28 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "积极发展中医药职业教育和技能培训", .duty⟩
theorem rule_731d4972a73f_28 (e : Evidence) :
    review check_731d4972a73f_28 e = outcome check_731d4972a73f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_28.context = .yes ∧ e.party check_731d4972a73f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_28.action = .yes ∧ qualification check_731d4972a73f_28 e = .yes :=
  review_iff check_731d4972a73f_28 e
example : tests check_731d4972a73f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第二十九条（节选）　县级以上人民政府中医药主管部门应当组织开展中医药继续教育，加强基层医疗卫生机构医务人员中医药知识和技能培训，推广应用中医药适宜技术。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_29 : Rule :=
  ⟨"县级以上人民政府中医药主管部门", "县级以上人民政府中医药主管部门", "", "组织开展中医药继续教育，加强基层医疗卫生机构医务人员中医药知识和技能培训，推广应用中医药适宜技术", .duty⟩
theorem rule_731d4972a73f_29 (e : Evidence) :
    review check_731d4972a73f_29 e = outcome check_731d4972a73f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_29.context = .yes ∧ e.party check_731d4972a73f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_29.action = .yes ∧ qualification check_731d4972a73f_29 e = .yes :=
  review_iff check_731d4972a73f_29 e
example : tests check_731d4972a73f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三十三条（节选）　自治区人民政府中医药主管部门应当会同相关部门组织收集、整理、保护中医药古籍文献，推动中医药古籍数字化，培养古籍文献研究和保护专业的人才，采取措施保护中医药文物古迹、名医故居。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_33 : Rule :=
  ⟨"自治区人民政府中医药主管部门", "自治区人民政府中医药主管部门", "", "会同相关部门组织收集、整理、保护中医药古籍文献，推动中医药古籍数字化，培养古籍文献研究和保护专业的人才，采取措施保护中医药文物古迹、名医故居", .duty⟩
theorem rule_731d4972a73f_33 (e : Evidence) :
    review check_731d4972a73f_33 e = outcome check_731d4972a73f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_33.context = .yes ∧ e.party check_731d4972a73f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_33.action = .yes ∧ qualification check_731d4972a73f_33 e = .yes :=
  review_iff check_731d4972a73f_33 e
example : tests check_731d4972a73f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三十四条（节选）　县级以上人民政府中医药主管部门应当组织遴选本行政区域的中医药学术传承项目和传承人，保护、整理、挖掘、研究维吾尔医药、哈萨克医药、蒙医药等中医药专家的学术思想、诊疗经验、老药工传统技艺以及民间中医药技术方法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_34 : Rule :=
  ⟨"县级以上人民政府中医药主管部门", "县级以上人民政府中医药主管部门", "", "组织遴选本行政区域的中医药学术传承项目和传承人，保护、整理、挖掘、研究维吾尔医药、哈萨克医药、蒙医药等中医药专家的学术思想、诊疗经验、老药工传统技艺以及民间中医药技术方法", .duty⟩
theorem rule_731d4972a73f_34 (e : Evidence) :
    review check_731d4972a73f_34 e = outcome check_731d4972a73f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_34.context = .yes ∧ e.party check_731d4972a73f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_34.action = .yes ∧ qualification check_731d4972a73f_34 e = .yes :=
  review_iff check_731d4972a73f_34 e
example : tests check_731d4972a73f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三十五条（节选）　县级以上人民政府中医药主管部门应当会同市场监督管理等部门加强中医药知识产权保护，指导有关单位和个人通过申请中医药专利、商标、地理标志、药用植物新品种等知识产权，对中医药特色技术、方法、产品等进行保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_35 : Rule :=
  ⟨"县级以上人民政府中医药主管部门", "县级以上人民政府中医药主管部门", "", "会同市场监督管理等部门加强中医药知识产权保护，指导有关单位和个人通过申请中医药专利、商标、地理标志、药用植物新品种等知识产权，对中医药特色技术、方法、产品等进行保护", .duty⟩
theorem rule_731d4972a73f_35 (e : Evidence) :
    review check_731d4972a73f_35 e = outcome check_731d4972a73f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_35.context = .yes ∧ e.party check_731d4972a73f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_35.action = .yes ∧ qualification check_731d4972a73f_35 e = .yes :=
  review_iff check_731d4972a73f_35 e
example : tests check_731d4972a73f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三十六条（节选）　自治区人民政府应当建立中医药科技创新激励制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_36 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立中医药科技创新激励制度", .duty⟩
theorem rule_731d4972a73f_36 (e : Evidence) :
    review check_731d4972a73f_36 e = outcome check_731d4972a73f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_36.context = .yes ∧ e.party check_731d4972a73f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_36.action = .yes ∧ qualification check_731d4972a73f_36 e = .yes :=
  review_iff check_731d4972a73f_36 e
example : tests check_731d4972a73f_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三十八条（节选）　县级以上人民政府应当支持中药生产企业装备升级、技术集成和工艺创新，加速中药生产工艺、流程的标准化、现代化，提升中药企业知识产权运用能力，构建中药质量控制体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_38 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "支持中药生产企业装备升级、技术集成和工艺创新，加速中药生产工艺、流程的标准化、现代化，提升中药企业知识产权运用能力，构建中药质量控制体系", .duty⟩
theorem rule_731d4972a73f_38 (e : Evidence) :
    review check_731d4972a73f_38 e = outcome check_731d4972a73f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_38.context = .yes ∧ e.party check_731d4972a73f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_38.action = .yes ∧ qualification check_731d4972a73f_38 e = .yes :=
  review_iff check_731d4972a73f_38 e
example : tests check_731d4972a73f_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三十九条（节选）　自治区人民政府应当将中医药科学技术研究纳入科学技术发展规划，加大科研投入，促进中医药理论和技术方法的传承创新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_39 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "将中医药科学技术研究纳入科学技术发展规划，加大科研投入，促进中医药理论和技术方法的传承创新", .duty⟩
theorem rule_731d4972a73f_39 (e : Evidence) :
    review check_731d4972a73f_39 e = outcome check_731d4972a73f_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_39.context = .yes ∧ e.party check_731d4972a73f_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_39.action = .yes ∧ qualification check_731d4972a73f_39 e = .yes :=
  review_iff check_731d4972a73f_39 e
example : tests check_731d4972a73f_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第四十条（节选）　自治区人民政府教育主管部门应当将中医药知识纳入中小学健康教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_40 : Rule :=
  ⟨"自治区人民政府教育主管部门", "自治区人民政府教育主管部门", "", "将中医药知识纳入中小学健康教育", .duty⟩
theorem rule_731d4972a73f_40 (e : Evidence) :
    review check_731d4972a73f_40 e = outcome check_731d4972a73f_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_40.context = .yes ∧ e.party check_731d4972a73f_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_40.action = .yes ∧ qualification check_731d4972a73f_40 e = .yes :=
  review_iff check_731d4972a73f_40 e
example : tests check_731d4972a73f_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第四十一条（节选）　县级以上人民政府市场监督管理部门应当加强对中医医疗和中药药品广告的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_41 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "县级以上人民政府市场监督管理部门", "", "加强对中医医疗和中药药品广告的监督管理", .duty⟩
theorem rule_731d4972a73f_41 (e : Evidence) :
    review check_731d4972a73f_41 e = outcome check_731d4972a73f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_41.context = .yes ∧ e.party check_731d4972a73f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_41.action = .yes ∧ qualification check_731d4972a73f_41 e = .yes :=
  review_iff check_731d4972a73f_41 e
example : tests check_731d4972a73f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第四十二条（节选）　县级以上人民政府文化和旅游主管部门应当与中医药主管部门协同做好维吾尔医药、哈萨克医药、蒙医药等中医药类非物质文化遗产代表性项目的推荐、申报、评选工作，推进中医药类非物质文化遗产保护、保存和传承。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_42 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "县级以上人民政府文化和旅游主管部门", "", "与中医药主管部门协同做好维吾尔医药、哈萨克医药、蒙医药等中医药类非物质文化遗产代表性项目的推荐、申报、评选工作，推进中医药类非物质文化遗产保护、保存和传承", .duty⟩
theorem rule_731d4972a73f_42 (e : Evidence) :
    review check_731d4972a73f_42 e = outcome check_731d4972a73f_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_42.context = .yes ∧ e.party check_731d4972a73f_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_42.action = .yes ∧ qualification check_731d4972a73f_42 e = .yes :=
  review_iff check_731d4972a73f_42 e
example : tests check_731d4972a73f_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第四十三条（节选）　县级以上人民政府有关部门应当支持中医药与旅游、文化、体育产业融合发展，开发具有维吾尔医药、哈萨克医药、蒙医药等中医药特点的旅游景点、线路、基地以及与旅游、文化、体育等产业融合的中医药健康产品和服务项目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_43 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "支持中医药与旅游、文化、体育产业融合发展，开发具有维吾尔医药、哈萨克医药、蒙医药等中医药特点的旅游景点、线路、基地以及与旅游、文化、体育等产业融合的中医药健康产品和服务项目", .duty⟩
theorem rule_731d4972a73f_43 (e : Evidence) :
    review check_731d4972a73f_43 e = outcome check_731d4972a73f_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_43.context = .yes ∧ e.party check_731d4972a73f_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_43.action = .yes ∧ qualification check_731d4972a73f_43 e = .yes :=
  review_iff check_731d4972a73f_43 e
example : tests check_731d4972a73f_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第四十四条（节选）　县级以上人民政府应当加强维吾尔医药、哈萨克医药、蒙医药等中医药与援疆省市和其他省市中医药的交流合作，推进医疗服务、技术合作、学术交流、人才培养、文化宣传等活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_44 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强维吾尔医药、哈萨克医药、蒙医药等中医药与援疆省市和其他省市中医药的交流合作，推进医疗服务、技术合作、学术交流、人才培养、文化宣传等活动", .duty⟩
theorem rule_731d4972a73f_44 (e : Evidence) :
    review check_731d4972a73f_44 e = outcome check_731d4972a73f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_44.context = .yes ∧ e.party check_731d4972a73f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_44.action = .yes ∧ qualification check_731d4972a73f_44 e = .yes :=
  review_iff check_731d4972a73f_44 e
example : tests check_731d4972a73f_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第四十九条（节选）　自治区人民政府医疗保障主管部门应当建立健全符合中医药发展规律和特色优势的医保支付方式，逐步降低报销起付线、提高报销比例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_49 : Rule :=
  ⟨"自治区人民政府医疗保障主管部门", "自治区人民政府医疗保障主管部门", "", "建立健全符合中医药发展规律和特色优势的医保支付方式，逐步降低报销起付线、提高报销比例", .duty⟩
theorem rule_731d4972a73f_49 (e : Evidence) :
    review check_731d4972a73f_49 e = outcome check_731d4972a73f_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_49.context = .yes ∧ e.party check_731d4972a73f_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_49.action = .yes ∧ qualification check_731d4972a73f_49 e = .yes :=
  review_iff check_731d4972a73f_49 e
example : tests check_731d4972a73f_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第五十二条（节选）　中医药行业组织应当建立健全行业规范，加强行业自律，依法开展服务，维护行业信誉和合法权益，促进行业健康发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_52 : Rule :=
  ⟨"中医药行业组织", "中医药行业组织", "", "建立健全行业规范，加强行业自律，依法开展服务，维护行业信誉和合法权益，促进行业健康发展", .duty⟩
theorem rule_731d4972a73f_52 (e : Evidence) :
    review check_731d4972a73f_52 e = outcome check_731d4972a73f_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_52.context = .yes ∧ e.party check_731d4972a73f_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_52.action = .yes ∧ qualification check_731d4972a73f_52 e = .yes :=
  review_iff check_731d4972a73f_52 e
example : tests check_731d4972a73f_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第五十三条（节选）　县级以上人民代表大会常务委员会应当加强对中医药法律法规落实情况的监督，定期听取和审议同级人民政府中医药事业发展情况的报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_731d4972a73f_53 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "县级以上人民代表大会常务委员会", "", "加强对中医药法律法规落实情况的监督，定期听取和审议同级人民政府中医药事业发展情况的报告", .duty⟩
theorem rule_731d4972a73f_53 (e : Evidence) :
    review check_731d4972a73f_53 e = outcome check_731d4972a73f_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_731d4972a73f_53.context = .yes ∧ e.party check_731d4972a73f_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_731d4972a73f_53.action = .yes ∧ qualification check_731d4972a73f_53 e = .yes :=
  review_iff check_731d4972a73f_53 e
example : tests check_731d4972a73f_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第三条（节选）　促进乡村振兴，应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党对农村工作的全面领导；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf45ff4b7389_3 : Rule :=
  ⟨"促进乡村振兴，", "本分句依上下文确定的适用主体", "", "坚持以习近平新时代中国特色社会主义思想为指导，坚持党对农村工作的全面领导", .duty⟩
theorem rule_bf45ff4b7389_3 (e : Evidence) :
    review check_bf45ff4b7389_3 e = outcome check_bf45ff4b7389_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf45ff4b7389_3.context = .yes ∧ e.party check_bf45ff4b7389_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf45ff4b7389_3.action = .yes ∧ qualification check_bf45ff4b7389_3 e = .yes :=
  review_iff check_bf45ff4b7389_3 e
example : tests check_bf45ff4b7389_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第十四条（节选）　行政执法人员对当事人正当的技术秘密和商业秘密应当保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8cdc854803cc_14 : Rule :=
  ⟨"行政执法人员对当事人正当的技术秘密和商业秘密", "本分句依上下文确定的适用主体", "", "保密", .duty⟩
theorem rule_8cdc854803cc_14 (e : Evidence) :
    review check_8cdc854803cc_14 e = outcome check_8cdc854803cc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cdc854803cc_14.context = .yes ∧ e.party check_8cdc854803cc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cdc854803cc_14.action = .yes ∧ qualification check_8cdc854803cc_14 e = .yes :=
  review_iff check_8cdc854803cc_14 e
example : tests check_8cdc854803cc_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二十六条（节选）　自治区人大常委会任命、决定任命、批准任命的地方国家机关工作人员，在其任职机构名称改变或者撤销、合并时，原任职务自行免除，不再办理免职手续，应当由原提请机关或者提请人报常委会备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a61a79d654c_26 : Rule :=
  ⟨"自治区人大常委会任命、决定任命、批准任命的地方国家机关工作人员，在其任职机构名称改变或者撤销、合并时，原任职务自行免除，不再办理免职手续，", "本分句依上下文确定的适用主体", "", "由原提请机关或者提请人报常委会备案", .duty⟩
theorem rule_0a61a79d654c_26 (e : Evidence) :
    review check_0a61a79d654c_26 e = outcome check_0a61a79d654c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a61a79d654c_26.context = .yes ∧ e.party check_0a61a79d654c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a61a79d654c_26.action = .yes ∧ qualification check_0a61a79d654c_26 e = .yes :=
  review_iff check_0a61a79d654c_26 e
example : tests check_0a61a79d654c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第三条（节选）　常务委员会讨论决定重大事项，应当坚持党的领导、人民当家作主、依法治国有机统一；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0985764f5aa9_3 : Rule :=
  ⟨"常务委员会讨论决定重大事项，", "本分句依上下文确定的适用主体", "", "坚持党的领导、人民当家作主、依法治国有机统一", .duty⟩
theorem rule_0985764f5aa9_3 (e : Evidence) :
    review check_0985764f5aa9_3 e = outcome check_0985764f5aa9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0985764f5aa9_3.context = .yes ∧ e.party check_0985764f5aa9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0985764f5aa9_3.action = .yes ∧ qualification check_0985764f5aa9_3 e = .yes :=
  review_iff check_0985764f5aa9_3 e
example : tests check_0985764f5aa9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第十七条（节选）　常务委员会会议审议各项议题时，列席会议的自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院负责人应当全程参加会议；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9fdba8a2601_17 : Rule :=
  ⟨"常务委员会会议审议各项议题时", "列席会议的自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院负责人", "", "全程参加会议", .duty⟩
theorem rule_f9fdba8a2601_17 (e : Evidence) :
    review check_f9fdba8a2601_17 e = outcome check_f9fdba8a2601_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9fdba8a2601_17.context = .yes ∧ e.party check_f9fdba8a2601_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9fdba8a2601_17.action = .yes ∧ qualification check_f9fdba8a2601_17 e = .yes :=
  review_iff check_f9fdba8a2601_17 e
example : tests check_f9fdba8a2601_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第四十一条（节选）　人民调解委员会的设立单位和设有人民调解工作室、个人调解室的基层人民法院、人民检察院、公安机关等单位，应当为人民调解委员会或者人民调解工作室、个人调解室开展工作提供必要的办公条件和工作保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d83558788e6_41 : Rule :=
  ⟨"人民调解委员会的设立单位和设有人民调解工作室、个人调解室的基层人民法院、人民检察院、公安机关等单位，", "本分句依上下文确定的适用主体", "", "为人民调解委员会或者人民调解工作室、个人调解室开展工作提供必要的办公条件和工作保障", .duty⟩
theorem rule_9d83558788e6_41 (e : Evidence) :
    review check_9d83558788e6_41 e = outcome check_9d83558788e6_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d83558788e6_41.context = .yes ∧ e.party check_9d83558788e6_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d83558788e6_41.action = .yes ∧ qualification check_9d83558788e6_41 e = .yes :=
  review_iff check_9d83558788e6_41 e
example : tests check_9d83558788e6_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二十条（节选）　因自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件造成经营主体普遍性生产经营困难的，县级以上人民政府及有关部门和单位应当依照法律、法规和国家有关规定，及时采取纾困帮扶措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a23cba3fdac8_20 : Rule :=
  ⟨"因自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件造成经营主体普遍性生产经营困难的", "县级以上人民政府及有关部门和单位", "", "依照法律、法规和国家有关规定，及时采取纾困帮扶措施", .duty⟩
theorem rule_a23cba3fdac8_20 (e : Evidence) :
    review check_a23cba3fdac8_20 e = outcome check_a23cba3fdac8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a23cba3fdac8_20.context = .yes ∧ e.party check_a23cba3fdac8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a23cba3fdac8_20.action = .yes ∧ qualification check_a23cba3fdac8_20 e = .yes :=
  review_iff check_a23cba3fdac8_20 e
example : tests check_a23cba3fdac8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第三十条（节选）　各级人民政府及有关部门应当依托自治区一体化政务服务平台，及时发布和解读涉及经营主体的政策，全面、及时落实国家和自治区涉及经营主体的优惠政策，推行惠企政策免申即享；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a23cba3fdac8_30 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "", "依托自治区一体化政务服务平台，及时发布和解读涉及经营主体的政策，全面、及时落实国家和自治区涉及经营主体的优惠政策，推行惠企政策免申即享", .duty⟩
theorem rule_a23cba3fdac8_30 (e : Evidence) :
    review check_a23cba3fdac8_30 e = outcome check_a23cba3fdac8_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a23cba3fdac8_30.context = .yes ∧ e.party check_a23cba3fdac8_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a23cba3fdac8_30.action = .yes ∧ qualification check_a23cba3fdac8_30 e = .yes :=
  review_iff check_a23cba3fdac8_30 e
example : tests check_a23cba3fdac8_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第六十条（节选）　自治区依托12345政务服务便民热线建立健全全区统一的营商环境投诉举报平台，畅通投诉举报渠道，对投诉举报反映的问题，有关部门应当及时调查处理，及时答复，并为投诉人、举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a23cba3fdac8_60 : Rule :=
  ⟨"自治区依托12345政务服务便民热线建立健全全区统一的营商环境投诉举报平台，畅通投诉举报渠道，对投诉举报反映的问题", "有关部门", "及时", "调查处理，及时答复，并为投诉人、举报人保密", .duty⟩
theorem rule_a23cba3fdac8_60 (e : Evidence) :
    review check_a23cba3fdac8_60 e = outcome check_a23cba3fdac8_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_a23cba3fdac8_60.context = .yes ∧ e.party check_a23cba3fdac8_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a23cba3fdac8_60.action = .yes ∧ qualification check_a23cba3fdac8_60 e = .yes :=
  review_iff check_a23cba3fdac8_60 e
example : tests check_a23cba3fdac8_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二十三条（节选）　自治区人民政府应当建立健全优秀运动员伤残保险制度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd907d978046_23 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "建立健全优秀运动员伤残保险制度", .duty⟩
theorem rule_bd907d978046_23 (e : Evidence) :
    review check_bd907d978046_23 e = outcome check_bd907d978046_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd907d978046_23.context = .yes ∧ e.party check_bd907d978046_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd907d978046_23.action = .yes ∧ qualification check_bd907d978046_23 e = .yes :=
  review_iff check_bd907d978046_23 e
example : tests check_bd907d978046_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第八条（节选）　便民警务站的调整和优化，应当符合法治化、专业化、常态化的要求，满足维护社会治安的实际需要，围绕重点区域、重点部位，综合考虑地理位置、治安状况、人口密度和突发事件应对需要，统筹规划、合理布建、动态评估、精准调整。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b4a4ddc488d_8 : Rule :=
  ⟨"便民警务站的调整和优化，", "本分句依上下文确定的适用主体", "", "符合法治化、专业化、常态化的要求，满足维护社会治安的实际需要，围绕重点区域、重点部位，综合考虑地理位置、治安状况、人口密度和突发事件应对需要，统筹规划、合理布建、动态评估、精准调整", .duty⟩
theorem rule_9b4a4ddc488d_8 (e : Evidence) :
    review check_9b4a4ddc488d_8 e = outcome check_9b4a4ddc488d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4a4ddc488d_8.context = .yes ∧ e.party check_9b4a4ddc488d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4a4ddc488d_8.action = .yes ∧ qualification check_9b4a4ddc488d_8 e = .yes :=
  review_iff check_9b4a4ddc488d_8 e
example : tests check_9b4a4ddc488d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第十二条（节选）　便民警务站应当与所在辖区村（社区）警务室建立站室联动机制，共同维护辖区社会治安秩序，做好服务群众工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b4a4ddc488d_12 : Rule :=
  ⟨"便民警务站", "本分句依上下文确定的适用主体", "", "与所在辖区村（社区）警务室建立站室联动机制，共同维护辖区社会治安秩序，做好服务群众工作", .duty⟩
theorem rule_9b4a4ddc488d_12 (e : Evidence) :
    review check_9b4a4ddc488d_12 e = outcome check_9b4a4ddc488d_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4a4ddc488d_12.context = .yes ∧ e.party check_9b4a4ddc488d_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4a4ddc488d_12.action = .yes ∧ qualification check_9b4a4ddc488d_12 e = .yes :=
  review_iff check_9b4a4ddc488d_12 e
example : tests check_9b4a4ddc488d_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第十四条（节选）　公安机关应当建立便民警务站常态化教育训练机制，组织岗前培训、专项培训，开展突发案（事）件处置技能训练和实战演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b4a4ddc488d_14 : Rule :=
  ⟨"公安机关", "公安机关", "", "建立便民警务站常态化教育训练机制，组织岗前培训、专项培训，开展突发案（事）件处置技能训练和实战演练", .duty⟩
theorem rule_9b4a4ddc488d_14 (e : Evidence) :
    review check_9b4a4ddc488d_14 e = outcome check_9b4a4ddc488d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4a4ddc488d_14.context = .yes ∧ e.party check_9b4a4ddc488d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4a4ddc488d_14.action = .yes ∧ qualification check_9b4a4ddc488d_14 e = .yes :=
  review_iff check_9b4a4ddc488d_14 e
example : tests check_9b4a4ddc488d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第十五条（节选）　县级公安机关应当对便民警务站及其工作人员的工作实行定期考评，考评结果作为队伍管理的重要依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b4a4ddc488d_15 : Rule :=
  ⟨"县级公安机关", "县级公安机关", "", "对便民警务站及其工作人员的工作实行定期考评，考评结果作为队伍管理的重要依据", .duty⟩
theorem rule_9b4a4ddc488d_15 (e : Evidence) :
    review check_9b4a4ddc488d_15 e = outcome check_9b4a4ddc488d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4a4ddc488d_15.context = .yes ∧ e.party check_9b4a4ddc488d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4a4ddc488d_15.action = .yes ∧ qualification check_9b4a4ddc488d_15 e = .yes :=
  review_iff check_9b4a4ddc488d_15 e
example : tests check_9b4a4ddc488d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区便民警务站条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018160500a843a6f
原文节选
第十七条（节选）　便民警务站应当自觉接受社会各界和群众的监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b4a4ddc488d_17 : Rule :=
  ⟨"便民警务站", "本分句依上下文确定的适用主体", "", "自觉接受社会各界和群众的监督", .duty⟩
theorem rule_9b4a4ddc488d_17 (e : Evidence) :
    review check_9b4a4ddc488d_17 e = outcome check_9b4a4ddc488d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b4a4ddc488d_17.context = .yes ∧ e.party check_9b4a4ddc488d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b4a4ddc488d_17.action = .yes ∧ qualification check_9b4a4ddc488d_17 e = .yes :=
  review_iff check_9b4a4ddc488d_17 e
example : tests check_9b4a4ddc488d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第三十九条（节选）　重大自然灾害、公共卫生等突发事件应对期间，政务服务管理机构应当根据需要，及时在政务服务大厅和一体化平台，通过专栏办理、专窗服务等方式，集中统一办理应对突发事件的政务服务事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd4ddf46377b_39 : Rule :=
  ⟨"重大自然灾害、公共卫生等突发事件应对期间", "政务服务管理机构", "", "根据需要，及时在政务服务大厅和一体化平台，通过专栏办理、专窗服务等方式，集中统一办理应对突发事件的政务服务事项", .duty⟩
theorem rule_cd4ddf46377b_39 (e : Evidence) :
    review check_cd4ddf46377b_39 e = outcome check_cd4ddf46377b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4ddf46377b_39.context = .yes ∧ e.party check_cd4ddf46377b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4ddf46377b_39.action = .yes ∧ qualification check_cd4ddf46377b_39 e = .yes :=
  review_iff check_cd4ddf46377b_39 e
example : tests check_cd4ddf46377b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第四十条（节选）　政务服务大厅应当结合实际，对军人、消防救援人员、医护人员、老弱病残孕群体提供绿色通道服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd4ddf46377b_40 : Rule :=
  ⟨"政务服务大厅", "本分句依上下文确定的适用主体", "", "结合实际，对军人、消防救援人员、医护人员、老弱病残孕群体提供绿色通道服务", .duty⟩
theorem rule_cd4ddf46377b_40 (e : Evidence) :
    review check_cd4ddf46377b_40 e = outcome check_cd4ddf46377b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4ddf46377b_40.context = .yes ∧ e.party check_cd4ddf46377b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4ddf46377b_40.action = .yes ∧ qualification check_cd4ddf46377b_40 e = .yes :=
  review_iff check_cd4ddf46377b_40 e
example : tests check_cd4ddf46377b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第五条（节选）　县级以上人民政府应当将保密工作纳入本级国民经济和社会发展规划，所需经费列入本级预算，并加强保密基础设施建设和保密科技产品配备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_5 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将保密工作纳入本级国民经济和社会发展规划，所需经费列入本级预算，并加强保密基础设施建设和保密科技产品配备", .duty⟩
theorem rule_9e7a6b658a8c_5 (e : Evidence) :
    review check_9e7a6b658a8c_5 e = outcome check_9e7a6b658a8c_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_5.context = .yes ∧ e.party check_9e7a6b658a8c_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_5.action = .yes ∧ qualification check_9e7a6b658a8c_5 e = .yes :=
  review_iff check_9e7a6b658a8c_5 e
example : tests check_9e7a6b658a8c_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第七条（节选）　机关、单位应当实行保密工作责任制，依法设置保密工作机构或者指定专人负责保密工作，健全保密管理制度，完善保密防护措施，加强保密工作信息化建设，开展保密宣传教育，加强保密监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_7 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "实行保密工作责任制，依法设置保密工作机构或者指定专人负责保密工作，健全保密管理制度，完善保密防护措施，加强保密工作信息化建设，开展保密宣传教育，加强保密监督检查", .duty⟩
theorem rule_9e7a6b658a8c_7 (e : Evidence) :
    review check_9e7a6b658a8c_7 e = outcome check_9e7a6b658a8c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_7.context = .yes ∧ e.party check_9e7a6b658a8c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_7.action = .yes ∧ qualification check_9e7a6b658a8c_7 e = .yes :=
  review_iff check_9e7a6b658a8c_7 e
example : tests check_9e7a6b658a8c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第八条（节选）　任何公民和组织应当依法支持、协助保密工作，保守所知悉的国家秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_8 : Rule :=
  ⟨"任何公民和组织", "任何公民和组织", "依法", "支持、协助保密工作，保守所知悉的国家秘密", .duty⟩
theorem rule_9e7a6b658a8c_8 (e : Evidence) :
    review check_9e7a6b658a8c_8 e = outcome check_9e7a6b658a8c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_8.context = .yes ∧ e.party check_9e7a6b658a8c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_8.action = .yes ∧ qualification check_9e7a6b658a8c_8 e = .yes :=
  review_iff check_9e7a6b658a8c_8 e
example : tests check_9e7a6b658a8c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第九条（节选）　各级人民政府应当将保密法治宣传教育纳入普法工作规划和体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_9 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "将保密法治宣传教育纳入普法工作规划和体系", .duty⟩
theorem rule_9e7a6b658a8c_9 (e : Evidence) :
    review check_9e7a6b658a8c_9 e = outcome check_9e7a6b658a8c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_9.context = .yes ∧ e.party check_9e7a6b658a8c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_9.action = .yes ∧ qualification check_9e7a6b658a8c_9 e = .yes :=
  review_iff check_9e7a6b658a8c_9 e
example : tests check_9e7a6b658a8c_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第十条（节选）　自治区保密行政管理部门应当健全完善自治区保密科技支撑平台，提升保密科学技术水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_10 : Rule :=
  ⟨"自治区保密行政管理部门", "自治区保密行政管理部门", "", "健全完善自治区保密科技支撑平台，提升保密科学技术水平", .duty⟩
theorem rule_9e7a6b658a8c_10 (e : Evidence) :
    review check_9e7a6b658a8c_10 e = outcome check_9e7a6b658a8c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_10.context = .yes ∧ e.party check_9e7a6b658a8c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_10.action = .yes ∧ qualification check_9e7a6b658a8c_10 e = .yes :=
  review_iff check_9e7a6b658a8c_10 e
example : tests check_9e7a6b658a8c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第十四条（节选）　自治区行业主管部门应当根据保密事项范围中国家秘密事项的产生层级，将有关国家秘密事项通知州、市（地）、县（市、区）行业主管部门以及有关单位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_14 : Rule :=
  ⟨"自治区行业主管部门", "自治区行业主管部门", "", "根据保密事项范围中国家秘密事项的产生层级，将有关国家秘密事项通知州、市（地）、县（市、区）行业主管部门以及有关单位", .duty⟩
theorem rule_9e7a6b658a8c_14 (e : Evidence) :
    review check_9e7a6b658a8c_14 e = outcome check_9e7a6b658a8c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_14.context = .yes ∧ e.party check_9e7a6b658a8c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_14.action = .yes ∧ qualification check_9e7a6b658a8c_14 e = .yes :=
  review_iff check_9e7a6b658a8c_14 e
example : tests check_9e7a6b658a8c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第十六条（节选）　机关、单位应当每年审核所确定的国家秘密，建立保密期限届满提醒制度，对所确定的国家秘密，及时做好解密审核工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_16 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "每年审核所确定的国家秘密，建立保密期限届满提醒制度，对所确定的国家秘密，及时做好解密审核工作", .duty⟩
theorem rule_9e7a6b658a8c_16 (e : Evidence) :
    review check_9e7a6b658a8c_16 e = outcome check_9e7a6b658a8c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_16.context = .yes ∧ e.party check_9e7a6b658a8c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_16.action = .yes ∧ qualification check_9e7a6b658a8c_16 e = .yes :=
  review_iff check_9e7a6b658a8c_16 e
example : tests check_9e7a6b658a8c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第十九条（节选）　政务信息系统建设项目立项时，立项审批部门应当会同保密行政管理部门按照有关规定，对项目的安全保密防护措施进行审查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_19 : Rule :=
  ⟨"政务信息系统建设项目立项时", "立项审批部门", "", "会同保密行政管理部门按照有关规定，对项目的安全保密防护措施进行审查", .duty⟩
theorem rule_9e7a6b658a8c_19 (e : Evidence) :
    review check_9e7a6b658a8c_19 e = outcome check_9e7a6b658a8c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_19.context = .yes ∧ e.party check_9e7a6b658a8c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_19.action = .yes ∧ qualification check_9e7a6b658a8c_19 e = .yes :=
  review_iff check_9e7a6b658a8c_19 e
example : tests check_9e7a6b658a8c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二十一条（节选）　机关、单位应当加强对互联网使用的保密管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_21 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "加强对互联网使用的保密管理", .duty⟩
theorem rule_9e7a6b658a8c_21 (e : Evidence) :
    review check_9e7a6b658a8c_21 e = outcome check_9e7a6b658a8c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_21.context = .yes ∧ e.party check_9e7a6b658a8c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_21.action = .yes ∧ qualification check_9e7a6b658a8c_21 e = .yes :=
  review_iff check_9e7a6b658a8c_21 e
example : tests check_9e7a6b658a8c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二十二条（节选）　机关、单位应当按照国家保密规定和标准建设保密自监管设施，或者利用上级主管部门、本地区统筹建设的有关设施设备，集约化建设保密自监管设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_22 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "按照国家保密规定和标准建设保密自监管设施，或者利用上级主管部门、本地区统筹建设的有关设施设备，集约化建设保密自监管设施", .duty⟩
theorem rule_9e7a6b658a8c_22 (e : Evidence) :
    review check_9e7a6b658a8c_22 e = outcome check_9e7a6b658a8c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_22.context = .yes ∧ e.party check_9e7a6b658a8c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_22.action = .yes ∧ qualification check_9e7a6b658a8c_22 e = .yes :=
  review_iff check_9e7a6b658a8c_22 e
example : tests check_9e7a6b658a8c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二十五条（节选）　机关、单位应当对政府采购各环节保密管理工作负总责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_25 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "对政府采购各环节保密管理工作负总责", .duty⟩
theorem rule_9e7a6b658a8c_25 (e : Evidence) :
    review check_9e7a6b658a8c_25 e = outcome check_9e7a6b658a8c_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_25.context = .yes ∧ e.party check_9e7a6b658a8c_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_25.action = .yes ∧ qualification check_9e7a6b658a8c_25 e = .yes :=
  review_iff check_9e7a6b658a8c_25 e
example : tests check_9e7a6b658a8c_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二十六条（节选）　自治区保密行政管理部门应当完善保密资质单位审查机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_26 : Rule :=
  ⟨"自治区保密行政管理部门", "自治区保密行政管理部门", "", "完善保密资质单位审查机制", .duty⟩
theorem rule_9e7a6b658a8c_26 (e : Evidence) :
    review check_9e7a6b658a8c_26 e = outcome check_9e7a6b658a8c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_26.context = .yes ∧ e.party check_9e7a6b658a8c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_26.action = .yes ∧ qualification check_9e7a6b658a8c_26 e = .yes :=
  review_iff check_9e7a6b658a8c_26 e
example : tests check_9e7a6b658a8c_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第二十八条（节选）　自治区保密重点领域的行业主管部门应当建立完善本领域保密工作制度，会同同级保密行政管理部门开展本领域监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_28 : Rule :=
  ⟨"自治区保密重点领域的行业主管部门", "自治区保密重点领域的行业主管部门", "", "建立完善本领域保密工作制度，会同同级保密行政管理部门开展本领域监督检查", .duty⟩
theorem rule_9e7a6b658a8c_28 (e : Evidence) :
    review check_9e7a6b658a8c_28 e = outcome check_9e7a6b658a8c_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_28.context = .yes ∧ e.party check_9e7a6b658a8c_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_28.action = .yes ∧ qualification check_9e7a6b658a8c_28 e = .yes :=
  review_iff check_9e7a6b658a8c_28 e
example : tests check_9e7a6b658a8c_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第三十五条（节选）　保密行政管理部门应当建立健全与纪检监察、巡视巡察、网信、审判、检察、公安、国家安全、司法行政等机关和部门的协调配合机制，共同做好保密违法案件调查处理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_35 : Rule :=
  ⟨"保密行政管理部门", "保密行政管理部门", "", "建立健全与纪检监察、巡视巡察、网信、审判、检察、公安、国家安全、司法行政等机关和部门的协调配合机制，共同做好保密违法案件调查处理工作", .duty⟩
theorem rule_9e7a6b658a8c_35 (e : Evidence) :
    review check_9e7a6b658a8c_35 e = outcome check_9e7a6b658a8c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_35.context = .yes ∧ e.party check_9e7a6b658a8c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_35.action = .yes ∧ qualification check_9e7a6b658a8c_35 e = .yes :=
  review_iff check_9e7a6b658a8c_35 e
example : tests check_9e7a6b658a8c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第三十七条（节选）　自治区保密行政管理部门办理国家秘密和情报鉴定，需要征求有关机关、单位意见的，机关、单位应当予以配合，按照规定提供相关材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_37 : Rule :=
  ⟨"自治区保密行政管理部门办理国家秘密和情报鉴定，需要征求有关机关、单位意见的", "机关、单位", "", "予以配合，按照规定提供相关材料", .duty⟩
theorem rule_9e7a6b658a8c_37 (e : Evidence) :
    review check_9e7a6b658a8c_37 e = outcome check_9e7a6b658a8c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_37.context = .yes ∧ e.party check_9e7a6b658a8c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_37.action = .yes ∧ qualification check_9e7a6b658a8c_37 e = .yes :=
  review_iff check_9e7a6b658a8c_37 e
example : tests check_9e7a6b658a8c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第三十八条（节选）　州、市（地）级以上保密行政管理部门应当建立保密风险评估机制，会同有关部门开展信息收集、分析、共享、预警通报等工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_38 : Rule :=
  ⟨"州、市（地）级以上保密行政管理部门", "州、市（地）级以上保密行政管理部门", "", "建立保密风险评估机制，会同有关部门开展信息收集、分析、共享、预警通报等工作", .duty⟩
theorem rule_9e7a6b658a8c_38 (e : Evidence) :
    review check_9e7a6b658a8c_38 e = outcome check_9e7a6b658a8c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_38.context = .yes ∧ e.party check_9e7a6b658a8c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_38.action = .yes ∧ qualification check_9e7a6b658a8c_38 e = .yes :=
  review_iff check_9e7a6b658a8c_38 e
example : tests check_9e7a6b658a8c_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第四十三条（节选）　机关、单位应当依据行业、领域工作秘密事项具体范围，结合工作实际，制定工作秘密事项清单，报保密行政管理部门和上级主管部门备案，并动态更新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_43 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "依据行业、领域工作秘密事项具体范围，结合工作实际，制定工作秘密事项清单，报保密行政管理部门和上级主管部门备案，并动态更新", .duty⟩
theorem rule_9e7a6b658a8c_43 (e : Evidence) :
    review check_9e7a6b658a8c_43 e = outcome check_9e7a6b658a8c_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_43.context = .yes ∧ e.party check_9e7a6b658a8c_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_43.action = .yes ∧ qualification check_9e7a6b658a8c_43 e = .yes :=
  review_iff check_9e7a6b658a8c_43 e
example : tests check_9e7a6b658a8c_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0696a3ef34fc
原文节选
第四十四条（节选）　机关、单位及其工作人员在履行公务时，对获取、知悉的商业秘密负有保密义务，不得非法披露、使用或者向他人提供。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9e7a6b658a8c_44 : Rule :=
  ⟨"机关、单位及其工作人员在履行公务时，对获取、知悉的商业秘密负有保密义务，", "本分句依上下文确定的适用主体", "", "非法披露、使用或者向他人提供", .ban⟩
theorem rule_9e7a6b658a8c_44 (e : Evidence) :
    review check_9e7a6b658a8c_44 e = outcome check_9e7a6b658a8c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e7a6b658a8c_44.context = .yes ∧ e.party check_9e7a6b658a8c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e7a6b658a8c_44.action = .yes ∧ qualification check_9e7a6b658a8c_44 e = .yes :=
  review_iff check_9e7a6b658a8c_44 e
example : tests check_9e7a6b658a8c_44 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二十四条（节选）　科技、文化、教育、气象、建设、交通、医疗卫生、广播电视和社会保障等公共服务组织，应当根据本行业实际，扩大信息技术应用领域，提高公共服务水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac8ba9c4060_24 : Rule :=
  ⟨"科技、文化、教育、气象、建设、交通、医疗卫生、广播电视和社会保障等公共服务组织，", "本分句依上下文确定的适用主体", "", "根据本行业实际，扩大信息技术应用领域，提高公共服务水平", .duty⟩
theorem rule_1ac8ba9c4060_24 (e : Evidence) :
    review check_1ac8ba9c4060_24 e = outcome check_1ac8ba9c4060_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac8ba9c4060_24.context = .yes ∧ e.party check_1ac8ba9c4060_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac8ba9c4060_24.action = .yes ∧ qualification check_1ac8ba9c4060_24 e = .yes :=
  review_iff check_1ac8ba9c4060_24 e
example : tests check_1ac8ba9c4060_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第三十五条（节选）　县级以上人民政府应当建立信息安全应急处理协调机制以及信息安全保障体系，提高信息系统的安全防御能力和处理信息安全突发事件的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1ac8ba9c4060_35 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立信息安全应急处理协调机制以及信息安全保障体系，提高信息系统的安全防御能力和处理信息安全突发事件的能力", .duty⟩
theorem rule_1ac8ba9c4060_35 (e : Evidence) :
    review check_1ac8ba9c4060_35 e = outcome check_1ac8ba9c4060_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ac8ba9c4060_35.context = .yes ∧ e.party check_1ac8ba9c4060_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ac8ba9c4060_35.action = .yes ∧ qualification check_1ac8ba9c4060_35 e = .yes :=
  review_iff check_1ac8ba9c4060_35 e
example : tests check_1ac8ba9c4060_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第八条（节选）　关键信息基础设施运营者（以下简称运营者）应当依照有关法律、法规和本条例的规定以及有关标准的要求，保障关键信息基础设施安全稳定运行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_379f0cf36cae_8 : Rule :=
  ⟨"关键信息基础设施运营者（以下简称运营者）", "本分句依上下文确定的适用主体", "", "依照有关法律、法规和本条例的规定以及有关标准的要求，保障关键信息基础设施安全稳定运行", .duty⟩
theorem rule_379f0cf36cae_8 (e : Evidence) :
    review check_379f0cf36cae_8 e = outcome check_379f0cf36cae_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_379f0cf36cae_8.context = .yes ∧ e.party check_379f0cf36cae_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_379f0cf36cae_8.action = .yes ∧ qualification check_379f0cf36cae_8 e = .yes :=
  review_iff check_379f0cf36cae_8 e
example : tests check_379f0cf36cae_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第二十三条（节选）　农业机械安全监督管理机构处理事故时，对可能灭失或以后难以取得的证据，可以依法先行登记保存。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1ab13f06661_23 : Rule :=
  ⟨"农业机械安全监督管理机构处理事故时，对可能灭失或以后难以取得的证据，", "本分句依上下文确定的适用主体", "依法", "先行登记保存", .choice⟩
theorem rule_b1ab13f06661_23 (e : Evidence) :
    review check_b1ab13f06661_23 e = outcome check_b1ab13f06661_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1ab13f06661_23.context = .yes ∧ e.party check_b1ab13f06661_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1ab13f06661_23.action = .yes ∧ qualification check_b1ab13f06661_23 e = .yes :=
  review_iff check_b1ab13f06661_23 e
example : tests check_b1ab13f06661_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第二十四条（节选）　县（市、区）人民政府交通运输主管部门应当定期开展农村公路技术状况检测评定，检测评定结果作为实施年度农村公路养护的依据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2cee74f49287_24 : Rule :=
  ⟨"县（市、区）人民政府交通运输主管部门", "县（市、区）人民政府交通运输主管部门", "定期", "开展农村公路技术状况检测评定，检测评定结果作为实施年度农村公路养护的依据", .duty⟩
theorem rule_2cee74f49287_24 (e : Evidence) :
    review check_2cee74f49287_24 e = outcome check_2cee74f49287_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cee74f49287_24.context = .yes ∧ e.party check_2cee74f49287_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cee74f49287_24.action = .yes ∧ qualification check_2cee74f49287_24 e = .yes :=
  review_iff check_2cee74f49287_24 e
example : tests check_2cee74f49287_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第三十一条（节选）　影响道路交通安全的，应当征得公安机关交通管理部门同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2cee74f49287_31 : Rule :=
  ⟨"影响道路交通安全的，", "本分句依上下文确定的适用主体", "", "征得公安机关交通管理部门同意", .duty⟩
theorem rule_2cee74f49287_31 (e : Evidence) :
    review check_2cee74f49287_31 e = outcome check_2cee74f49287_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cee74f49287_31.context = .yes ∧ e.party check_2cee74f49287_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cee74f49287_31.action = .yes ∧ qualification check_2cee74f49287_31 e = .yes :=
  review_iff check_2cee74f49287_31 e
example : tests check_2cee74f49287_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二十三条（节选）　中等职业学校确定培养目标、专业设置和课程教学，应当与产业升级、行业标准、企业需求相适应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b0c8c12349de_23 : Rule :=
  ⟨"中等职业学校确定培养目标、专业设置和课程教学，", "本分句依上下文确定的适用主体", "", "与产业升级、行业标准、企业需求相适应", .duty⟩
theorem rule_b0c8c12349de_23 (e : Evidence) :
    review check_b0c8c12349de_23 e = outcome check_b0c8c12349de_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0c8c12349de_23.context = .yes ∧ e.party check_b0c8c12349de_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0c8c12349de_23.action = .yes ∧ qualification check_b0c8c12349de_23 e = .yes :=
  review_iff check_b0c8c12349de_23 e
example : tests check_b0c8c12349de_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第九条（节选）　公安机关可以根据需要在卡山自然保护区设置工作站点，开展生态警务工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0741402ce39f_9 : Rule :=
  ⟨"公安机关", "公安机关", "", "根据需要在卡山自然保护区设置工作站点，开展生态警务工作", .choice⟩
theorem rule_0741402ce39f_9 (e : Evidence) :
    review check_0741402ce39f_9 e = outcome check_0741402ce39f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0741402ce39f_9.context = .yes ∧ e.party check_0741402ce39f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0741402ce39f_9.action = .yes ∧ qualification check_0741402ce39f_9 e = .yes :=
  review_iff check_0741402ce39f_9 e
example : tests check_0741402ce39f_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第十五条（节选）　卡山自然保护区管理机构应当根据卡山自然保护区相关规划和实际工作需要，加强野生动植物保护、科学研究、监测预警等基础设施建设，建立信息化管理平台，开展科普宣传。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0741402ce39f_15 : Rule :=
  ⟨"卡山自然保护区管理机构", "卡山自然保护区管理机构", "", "根据卡山自然保护区相关规划和实际工作需要，加强野生动植物保护、科学研究、监测预警等基础设施建设，建立信息化管理平台，开展科普宣传", .duty⟩
theorem rule_0741402ce39f_15 (e : Evidence) :
    review check_0741402ce39f_15 e = outcome check_0741402ce39f_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0741402ce39f_15.context = .yes ∧ e.party check_0741402ce39f_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0741402ce39f_15.action = .yes ∧ qualification check_0741402ce39f_15 e = .yes :=
  review_iff check_0741402ce39f_15 e
example : tests check_0741402ce39f_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第十六条（节选）　卡山自然保护区管理机构应当根据卡山自然保护区自然环境特点、野生动物生存状况和生活习性以及人类活动影响等因素，科学建设野生动物饲草料基地、饮水点和投食点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0741402ce39f_16 : Rule :=
  ⟨"卡山自然保护区管理机构", "卡山自然保护区管理机构", "", "根据卡山自然保护区自然环境特点、野生动物生存状况和生活习性以及人类活动影响等因素，科学建设野生动物饲草料基地、饮水点和投食点", .duty⟩
theorem rule_0741402ce39f_16 (e : Evidence) :
    review check_0741402ce39f_16 e = outcome check_0741402ce39f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0741402ce39f_16.context = .yes ∧ e.party check_0741402ce39f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0741402ce39f_16.action = .yes ∧ qualification check_0741402ce39f_16 e = .yes :=
  review_iff check_0741402ce39f_16 e
example : tests check_0741402ce39f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第十八条（节选）　卡山自然保护区内的已建项目及其设施阻碍野生动物迁徙的，建设单位应当予以拆除；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0741402ce39f_18 : Rule :=
  ⟨"卡山自然保护区内的已建项目及其设施阻碍野生动物迁徙的", "建设单位", "", "予以拆除", .duty⟩
theorem rule_0741402ce39f_18 (e : Evidence) :
    review check_0741402ce39f_18 e = outcome check_0741402ce39f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0741402ce39f_18.context = .yes ∧ e.party check_0741402ce39f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0741402ce39f_18.action = .yes ∧ qualification check_0741402ce39f_18 e = .yes :=
  review_iff check_0741402ce39f_18 e
example : tests check_0741402ce39f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第二十七条（节选）　防治单位应当制定防治方案，并于防治活动实施前二十日向卡山自然保护区管理机构报备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0741402ce39f_27 : Rule :=
  ⟨"防治单位", "防治单位", "", "制定防治方案，并于防治活动实施前二十日向卡山自然保护区管理机构报备", .duty⟩
theorem rule_0741402ce39f_27 (e : Evidence) :
    review check_0741402ce39f_27 e = outcome check_0741402ce39f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0741402ce39f_27.context = .yes ∧ e.party check_0741402ce39f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0741402ce39f_27.action = .yes ∧ qualification check_0741402ce39f_27 e = .yes :=
  review_iff check_0741402ce39f_27 e
example : tests check_0741402ce39f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第六条（节选）　申报自治区级历史文化名城的，在所申报的历史文化名城保护范围内还应当至少有一个历史文化街区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db524b3a98be_6 : Rule :=
  ⟨"申报自治区级历史文化名城的，在所申报的历史文化名城保护范围内还", "本分句依上下文确定的适用主体", "", "至少有一个历史文化街区", .duty⟩
theorem rule_db524b3a98be_6 (e : Evidence) :
    review check_db524b3a98be_6 e = outcome check_db524b3a98be_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_db524b3a98be_6.context = .yes ∧ e.party check_db524b3a98be_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db524b3a98be_6.action = .yes ∧ qualification check_db524b3a98be_6 e = .yes :=
  review_iff check_db524b3a98be_6 e
example : tests check_db524b3a98be_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第二十条（节选）　公安机关应当依法防范打击极端化违法犯罪活动，配合相关部门做好非法宗教活动、非法宗教宣传品、非法宗教网络传播的综合治理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d58f533b518_20 : Rule :=
  ⟨"公安机关", "公安机关", "依法", "防范打击极端化违法犯罪活动，配合相关部门做好非法宗教活动、非法宗教宣传品、非法宗教网络传播的综合治理工作", .duty⟩
theorem rule_5d58f533b518_20 (e : Evidence) :
    review check_5d58f533b518_20 e = outcome check_5d58f533b518_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_20.context = .yes ∧ e.party check_5d58f533b518_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_20.action = .yes ∧ qualification check_5d58f533b518_20 e = .yes :=
  review_iff check_5d58f533b518_20 e
example : tests check_5d58f533b518_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四十三条（节选）　宗教院校应当坚持宗教中国化方向，认真履行培养培训宗教教职人员职责，防范极端化渗透。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d58f533b518_43 : Rule :=
  ⟨"宗教院校", "本分句依上下文确定的适用主体", "", "坚持宗教中国化方向，认真履行培养培训宗教教职人员职责，防范极端化渗透", .duty⟩
theorem rule_5d58f533b518_43 (e : Evidence) :
    review check_5d58f533b518_43 e = outcome check_5d58f533b518_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_43.context = .yes ∧ e.party check_5d58f533b518_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_43.action = .yes ∧ qualification check_5d58f533b518_43 e = .yes :=
  review_iff check_5d58f533b518_43 e
example : tests check_5d58f533b518_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四十五条（节选）　公共场所的管理人员、公共交通工具、车站、机场等的工作人员，应当劝阻穿戴蒙面罩袍、佩戴极端化标志人员进入公共场所或者乘坐公共交通工具，并及时向公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d58f533b518_45 : Rule :=
  ⟨"公共场所的管理人员、公共交通工具、车站、机场等的工作人员，", "本分句依上下文确定的适用主体", "", "劝阻穿戴蒙面罩袍、佩戴极端化标志人员进入公共场所或者乘坐公共交通工具，并及时向公安机关报告", .duty⟩
theorem rule_5d58f533b518_45 (e : Evidence) :
    review check_5d58f533b518_45 e = outcome check_5d58f533b518_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d58f533b518_45.context = .yes ∧ e.party check_5d58f533b518_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d58f533b518_45.action = .yes ∧ qualification check_5d58f533b518_45 e = .yes :=
  review_iff check_5d58f533b518_45 e
example : tests check_5d58f533b518_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第十五条（节选）　县、自治县、不设区的市、市辖区、乡、民族乡、镇人民代表大会的代表中，应当有工人、农牧民、干部、知识分子、爱国人士和其他劳动人民的代表。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2661f2031802_15 : Rule :=
  ⟨"县、自治县、不设区的市、市辖区、乡、民族乡、镇人民代表大会的代表中，", "本分句依上下文确定的适用主体", "", "有工人、农牧民、干部、知识分子、爱国人士和其他劳动人民的代表", .duty⟩
theorem rule_2661f2031802_15 (e : Evidence) :
    review check_2661f2031802_15 e = outcome check_2661f2031802_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2661f2031802_15.context = .yes ∧ e.party check_2661f2031802_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2661f2031802_15.action = .yes ∧ qualification check_2661f2031802_15 e = .yes :=
  review_iff check_2661f2031802_15 e
example : tests check_2661f2031802_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三条（节选）　口岸经济发展应当坚持中国共产党的领导，遵循统筹谋划、制度引领、优势培育、内外联动、协同发展、开放安全的原则，积极融入国家丝绸之路经济带和向西开放总体布局，深化与共建“一带一路”国家的交流合作，加强与其他省（区、市）的协调联动，在构建以国内大循环为主体、国内国际双循环相互促进的新发展格局中发挥更大作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a60e4d438bfa_3 : Rule :=
  ⟨"口岸经济发展", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，遵循统筹谋划、制度引领、优势培育、内外联动、协同发展、开放安全的原则，积极融入国家丝绸之路经济带和向西开放总体布局，深化与共建“一带一路”国家的交流合作，加强与其他省（区、市）的协调联动，在构建以国内大循环为主体、国内国际双循环相互促进的新发展格局中发挥更大作用", .duty⟩
theorem rule_a60e4d438bfa_3 (e : Evidence) :
    review check_a60e4d438bfa_3 e = outcome check_a60e4d438bfa_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a60e4d438bfa_3.context = .yes ∧ e.party check_a60e4d438bfa_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a60e4d438bfa_3.action = .yes ∧ qualification check_a60e4d438bfa_3 e = .yes :=
  review_iff check_a60e4d438bfa_3 e
example : tests check_a60e4d438bfa_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第十八条（节选）　法人或者其他组织申请设立司法鉴定机构，应当向所在地的州、市（地）人民政府（行政公署）司法行政部门申请。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a59f2d6ac94_18 : Rule :=
  ⟨"法人或者其他组织申请设立司法鉴定机构，", "本分句依上下文确定的适用主体", "", "向所在地的州、市（地）人民政府（行政公署）司法行政部门申请", .duty⟩
theorem rule_4a59f2d6ac94_18 (e : Evidence) :
    review check_4a59f2d6ac94_18 e = outcome check_4a59f2d6ac94_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a59f2d6ac94_18.context = .yes ∧ e.party check_4a59f2d6ac94_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a59f2d6ac94_18.action = .yes ∧ qualification check_4a59f2d6ac94_18 e = .yes :=
  review_iff check_4a59f2d6ac94_18 e
example : tests check_4a59f2d6ac94_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第二十三条（节选）　备案审查工作机构对备案登记的规范性文件进行主动审查，应当自备案登记之日起十日内，分送人大有关专门委员会或者常务委员会有关工作机构开展同步审查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b10fe4d451d5_23 : Rule :=
  ⟨"备案审查工作机构对备案登记的规范性文件进行主动审查，", "本分句依上下文确定的适用主体", "", "自备案登记之日起十日内，分送人大有关专门委员会或者常务委员会有关工作机构开展同步审查", .duty⟩
theorem rule_b10fe4d451d5_23 (e : Evidence) :
    review check_b10fe4d451d5_23 e = outcome check_b10fe4d451d5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b10fe4d451d5_23.context = .yes ∧ e.party check_b10fe4d451d5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b10fe4d451d5_23.action = .yes ∧ qualification check_b10fe4d451d5_23 e = .yes :=
  review_iff check_b10fe4d451d5_23 e
example : tests check_b10fe4d451d5_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第四条（节选）　交河故城遗址保护应当遵循保护为主、抢救第一、合理利用、加强管理的文物工作方针，确保交河故城遗址及其历史风貌和自然环境的真实性、完整性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06d78f834f30_4 : Rule :=
  ⟨"交河故城遗址保护", "交河故城遗址保护", "", "遵循保护为主、抢救第一、合理利用、加强管理的文物工作方针，确保交河故城遗址及其历史风貌和自然环境的真实性、完整性", .duty⟩
theorem rule_06d78f834f30_4 (e : Evidence) :
    review check_06d78f834f30_4 e = outcome check_06d78f834f30_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_06d78f834f30_4.context = .yes ∧ e.party check_06d78f834f30_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06d78f834f30_4.action = .yes ∧ qualification check_06d78f834f30_4 e = .yes :=
  review_iff check_06d78f834f30_4 e
example : tests check_06d78f834f30_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三十四条（节选）　在证据可能灭失或者以后难以取得的情况下，经县（市）以上工商行政管理部门负责人批准，可以扣留、封存与违法行为有直接关系的物品。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d1a373923578_34 : Rule :=
  ⟨"在证据可能灭失或者以后难以取得的情况下，经县（市）以上工商行政管理部门负责人批准，", "本分句依上下文确定的适用主体", "", "扣留、封存与违法行为有直接关系的物品", .choice⟩
theorem rule_d1a373923578_34 (e : Evidence) :
    review check_d1a373923578_34 e = outcome check_d1a373923578_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d1a373923578_34.context = .yes ∧ e.party check_d1a373923578_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d1a373923578_34.action = .yes ∧ qualification check_d1a373923578_34 e = .yes :=
  review_iff check_d1a373923578_34 e
example : tests check_d1a373923578_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第十四条（节选）　县级以上人民政府应当组织自然资源、应急管理、住房和城乡建设、水利、交通运输、气象等部门，建立地质灾害监测网络和预警信息发布机制，增强地质灾害监测预警信息的及时性、精确性、统一性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f91cdb3f4e2_14 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织自然资源、应急管理、住房和城乡建设、水利、交通运输、气象等部门，建立地质灾害监测网络和预警信息发布机制，增强地质灾害监测预警信息的及时性、精确性、统一性", .duty⟩
theorem rule_0f91cdb3f4e2_14 (e : Evidence) :
    review check_0f91cdb3f4e2_14 e = outcome check_0f91cdb3f4e2_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_14.context = .yes ∧ e.party check_0f91cdb3f4e2_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_14.action = .yes ∧ qualification check_0f91cdb3f4e2_14 e = .yes :=
  review_iff check_0f91cdb3f4e2_14 e
example : tests check_0f91cdb3f4e2_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二十一条（节选）　经批准实施地质灾害治理工程或者配套建设地质灾害治理工程的，应当按照批准的施工方案实施相关作业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f91cdb3f4e2_21 : Rule :=
  ⟨"经批准实施地质灾害治理工程或者配套建设地质灾害治理工程的，", "本分句依上下文确定的适用主体", "", "按照批准的施工方案实施相关作业", .duty⟩
theorem rule_0f91cdb3f4e2_21 (e : Evidence) :
    review check_0f91cdb3f4e2_21 e = outcome check_0f91cdb3f4e2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_21.context = .yes ∧ e.party check_0f91cdb3f4e2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_21.action = .yes ∧ qualification check_0f91cdb3f4e2_21 e = .yes :=
  review_iff check_0f91cdb3f4e2_21 e
example : tests check_0f91cdb3f4e2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二十二条（节选）　在地质灾害危险区，县级人民政府应当组织乡（镇）人民政府和有关部门开展工程治理或者采取搬迁避让措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f91cdb3f4e2_22 : Rule :=
  ⟨"在地质灾害危险区", "县级人民政府", "", "组织乡（镇）人民政府和有关部门开展工程治理或者采取搬迁避让措施", .duty⟩
theorem rule_0f91cdb3f4e2_22 (e : Evidence) :
    review check_0f91cdb3f4e2_22 e = outcome check_0f91cdb3f4e2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f91cdb3f4e2_22.context = .yes ∧ e.party check_0f91cdb3f4e2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f91cdb3f4e2_22.action = .yes ∧ qualification check_0f91cdb3f4e2_22 e = .yes :=
  review_iff check_0f91cdb3f4e2_22 e
example : tests check_0f91cdb3f4e2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第十八条（节选）　采矿权人应当按照经批准的矿区生态修复方案进行矿区生态修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5338eb723ebe_18 : Rule :=
  ⟨"采矿权人", "本分句依上下文确定的适用主体", "", "按照经批准的矿区生态修复方案进行矿区生态修复", .duty⟩
theorem rule_5338eb723ebe_18 (e : Evidence) :
    review check_5338eb723ebe_18 e = outcome check_5338eb723ebe_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5338eb723ebe_18.context = .yes ∧ e.party check_5338eb723ebe_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5338eb723ebe_18.action = .yes ∧ qualification check_5338eb723ebe_18 e = .yes :=
  review_iff check_5338eb723ebe_18 e
example : tests check_5338eb723ebe_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第十八条（节选）　沿坎儿井走向，以坎儿井水源第一口竖井口为基准，上下游各二千米，两侧各七百米，暗渠两侧各五百米范围内，不得擅自新打机电井；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4af8d981ad3_18 : Rule :=
  ⟨"沿坎儿井走向，以坎儿井水源第一口竖井口为基准，上下游各二千米，两侧各七百米，暗渠两侧各五百米范围内，", "本分句依上下文确定的适用主体", "擅自", "新打机电井", .ban⟩
theorem rule_b4af8d981ad3_18 (e : Evidence) :
    review check_b4af8d981ad3_18 e = outcome check_b4af8d981ad3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4af8d981ad3_18.context = .yes ∧ e.party check_b4af8d981ad3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4af8d981ad3_18.action = .yes ∧ qualification check_b4af8d981ad3_18 e = .yes :=
  review_iff check_b4af8d981ad3_18 e
example : tests check_b4af8d981ad3_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第二十七条（节选）　房屋权属证书和登记证明记载的事项、时间，应当与房屋权属登记簿的记载一致；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9305dbd0e8f0_27 : Rule :=
  ⟨"房屋权属证书和登记证明记载的事项、时间，", "本分句依上下文确定的适用主体", "", "与房屋权属登记簿的记载一致", .duty⟩
theorem rule_9305dbd0e8f0_27 (e : Evidence) :
    review check_9305dbd0e8f0_27 e = outcome check_9305dbd0e8f0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9305dbd0e8f0_27.context = .yes ∧ e.party check_9305dbd0e8f0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9305dbd0e8f0_27.action = .yes ∧ qualification check_9305dbd0e8f0_27 e = .yes :=
  review_iff check_9305dbd0e8f0_27 e
example : tests check_9305dbd0e8f0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三十三条（节选）　集体所有土地依法转为国有后，保留的房屋的所有权人，应当持土地使用权性质改变的批准文件、原建造房屋时的批准文件或者房屋权属来源的其他法律文件，以及房屋面积测绘报告，申请办理初始登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9305dbd0e8f0_33 : Rule :=
  ⟨"集体所有土地依法转为国有后，保留的房屋的所有权人，", "本分句依上下文确定的适用主体", "", "持土地使用权性质改变的批准文件、原建造房屋时的批准文件或者房屋权属来源的其他法律文件，以及房屋面积测绘报告，申请办理初始登记", .duty⟩
theorem rule_9305dbd0e8f0_33 (e : Evidence) :
    review check_9305dbd0e8f0_33 e = outcome check_9305dbd0e8f0_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9305dbd0e8f0_33.context = .yes ∧ e.party check_9305dbd0e8f0_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9305dbd0e8f0_33.action = .yes ∧ qualification check_9305dbd0e8f0_33 e = .yes :=
  review_iff check_9305dbd0e8f0_33 e
example : tests check_9305dbd0e8f0_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第五十三条（节选）　登记机构受理异议登记申请后，应当将异议的事项记载于房屋权属登记簿，对第三人履行警示义务，并书面告知房屋权利人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9305dbd0e8f0_53 : Rule :=
  ⟨"登记机构受理异议登记申请后，", "本分句依上下文确定的适用主体", "", "将异议的事项记载于房屋权属登记簿，对第三人履行警示义务，并书面告知房屋权利人", .duty⟩
theorem rule_9305dbd0e8f0_53 (e : Evidence) :
    review check_9305dbd0e8f0_53 e = outcome check_9305dbd0e8f0_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_9305dbd0e8f0_53.context = .yes ∧ e.party check_9305dbd0e8f0_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9305dbd0e8f0_53.action = .yes ∧ qualification check_9305dbd0e8f0_53 e = .yes :=
  review_iff check_9305dbd0e8f0_53 e
example : tests check_9305dbd0e8f0_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三条（节选）　在塔里木河流域内（以下简称流域内）从事水资源利用、节约、保护、管理和防治水害活动的单位和个人，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8786994bacf9_3 : Rule :=
  ⟨"在塔里木河流域内（以下简称流域内）从事水资源利用、节约、保护、管理和防治水害活动的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_8786994bacf9_3 (e : Evidence) :
    review check_8786994bacf9_3 e = outcome check_8786994bacf9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_3.context = .yes ∧ e.party check_8786994bacf9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_3.action = .yes ∧ qualification check_8786994bacf9_3 e = .yes :=
  review_iff check_8786994bacf9_3 e
example : tests check_8786994bacf9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第二十八条（节选）　出现旱情等紧急情况时，经自治区防汛抗旱指挥机构同意，由塔管局组织实施应急水量调度预案，有关州（地）、兵团师和重要水库（水电站）管理单位应当服从水量统一调度，每日向塔管局及其直属流域管理机构报送取（退）水及蓄（泄）水情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8786994bacf9_28 : Rule :=
  ⟨"出现旱情等紧急情况时，经自治区防汛抗旱指挥机构同意，由塔管局组织实施应急水量调度预案", "有关州（地）、兵团师和重要水库（水电站）管理单位", "", "服从水量统一调度，每日向塔管局及其直属流域管理机构报送取（退）水及蓄（泄）水情况", .duty⟩
theorem rule_8786994bacf9_28 (e : Evidence) :
    review check_8786994bacf9_28 e = outcome check_8786994bacf9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8786994bacf9_28.context = .yes ∧ e.party check_8786994bacf9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8786994bacf9_28.action = .yes ∧ qualification check_8786994bacf9_28 e = .yes :=
  review_iff check_8786994bacf9_28 e
example : tests check_8786994bacf9_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四十六条（节选）　各级人民政府应当制定农药、化肥减量计划和措施，指导农业生产经营者科学合理施用农药、化肥等农业投入品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_651d17aa03ad_46 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "制定农药、化肥减量计划和措施，指导农业生产经营者科学合理施用农药、化肥等农业投入品", .duty⟩
theorem rule_651d17aa03ad_46 (e : Evidence) :
    review check_651d17aa03ad_46 e = outcome check_651d17aa03ad_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_46.context = .yes ∧ e.party check_651d17aa03ad_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_46.action = .yes ∧ qualification check_651d17aa03ad_46 e = .yes :=
  review_iff check_651d17aa03ad_46 e
example : tests check_651d17aa03ad_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四十七条（节选）　县（市、区）人民政府应当加强对畜禽养殖废弃物综合利用和无害化处理的宣传，建设畜禽粪便和尸体无害化集中处理设施，引导规模以下畜禽养殖者集中处置养殖废弃物，防止排放恶臭气体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_651d17aa03ad_47 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "加强对畜禽养殖废弃物综合利用和无害化处理的宣传，建设畜禽粪便和尸体无害化集中处理设施，引导规模以下畜禽养殖者集中处置养殖废弃物，防止排放恶臭气体", .duty⟩
theorem rule_651d17aa03ad_47 (e : Evidence) :
    review check_651d17aa03ad_47 e = outcome check_651d17aa03ad_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_47.context = .yes ∧ e.party check_651d17aa03ad_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_47.action = .yes ∧ qualification check_651d17aa03ad_47 e = .yes :=
  review_iff check_651d17aa03ad_47 e
example : tests check_651d17aa03ad_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五十一条（节选）　自治区、州、市（地）人民政府生态环境主管部门应当会同气象主管机构等有关部门建立重污染天气监测预警、会商和信息通报等机制，进行大气环境质量预报。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_651d17aa03ad_51 : Rule :=
  ⟨"自治区、州、市（地）人民政府生态环境主管部门", "自治区、州、市（地）人民政府生态环境主管部门", "", "会同气象主管机构等有关部门建立重污染天气监测预警、会商和信息通报等机制，进行大气环境质量预报", .duty⟩
theorem rule_651d17aa03ad_51 (e : Evidence) :
    review check_651d17aa03ad_51 e = outcome check_651d17aa03ad_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_651d17aa03ad_51.context = .yes ∧ e.party check_651d17aa03ad_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_651d17aa03ad_51.action = .yes ∧ qualification check_651d17aa03ad_51 e = .yes :=
  review_iff check_651d17aa03ad_51 e
example : tests check_651d17aa03ad_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
