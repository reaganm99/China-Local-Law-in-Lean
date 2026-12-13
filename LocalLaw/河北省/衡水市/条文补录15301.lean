import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第七条（节选）　居民委员会、村民委员会以及业主委员会、物业服务企业负责收集本区域的养犬相关信息，协助相关部门做好养犬管理工作，可以组织制定本区域养犬管理规约并监督实施，开展依法养犬、文明养犬的宣传教育。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12861f829f4b_7 : Rule :=
  ⟨"居民委员会、村民委员会以及业主委员会、物业服务企业负责收集本区域的养犬相关信息，协助相关部门做好养犬管理工作，", "本分句依上下文确定的适用主体", "", "组织制定本区域养犬管理规约并监督实施，开展依法养犬、文明养犬的宣传教育", .choice⟩
theorem rule_12861f829f4b_7 (e : Evidence) :
    review check_12861f829f4b_7 e = outcome check_12861f829f4b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_12861f829f4b_7.context = .yes ∧ e.party check_12861f829f4b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12861f829f4b_7.action = .yes ∧ qualification check_12861f829f4b_7 e = .yes :=
  review_iff check_12861f829f4b_7 e
example : tests check_12861f829f4b_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第十五条（节选）　犬只临时登记有效期满，外地犬只需要继续在本市行政区域内持续停留的，养犬人应当按照本条例第十三条规定申请办理养犬登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12861f829f4b_15 : Rule :=
  ⟨"犬只临时登记有效期满，外地犬只需要继续在本市行政区域内持续停留的，养犬人", "本分句依上下文确定的适用主体", "", "按照本条例第十三条规定申请办理养犬登记", .duty⟩
theorem rule_12861f829f4b_15 (e : Evidence) :
    review check_12861f829f4b_15 e = outcome check_12861f829f4b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_12861f829f4b_15.context = .yes ∧ e.party check_12861f829f4b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12861f829f4b_15.action = .yes ∧ qualification check_12861f829f4b_15 e = .yes :=
  review_iff check_12861f829f4b_15 e
example : tests check_12861f829f4b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当按照实际需要设立犬只收容所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12861f829f4b_27 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "按照实际需要设立犬只收容所", .duty⟩
theorem rule_12861f829f4b_27 (e : Evidence) :
    review check_12861f829f4b_27 e = outcome check_12861f829f4b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_12861f829f4b_27.context = .yes ∧ e.party check_12861f829f4b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12861f829f4b_27.action = .yes ∧ qualification check_12861f829f4b_27 e = .yes :=
  review_iff check_12861f829f4b_27 e
example : tests check_12861f829f4b_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第三条（节选）　城市供水用水应当遵循开发与保护水源相结合、保障供水与水质安全相结合、计划用水与节约用水相结合的原则，优先保障生活用水，统筹安排生产用水和其他用水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_08883c70dd4b_3 : Rule :=
  ⟨"城市供水用水", "本分句依上下文确定的适用主体", "", "遵循开发与保护水源相结合、保障供水与水质安全相结合、计划用水与节约用水相结合的原则，优先保障生活用水，统筹安排生产用水和其他用水", .duty⟩
theorem rule_08883c70dd4b_3 (e : Evidence) :
    review check_08883c70dd4b_3 e = outcome check_08883c70dd4b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_08883c70dd4b_3.context = .yes ∧ e.party check_08883c70dd4b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08883c70dd4b_3.action = .yes ∧ qualification check_08883c70dd4b_3 e = .yes :=
  review_iff check_08883c70dd4b_3 e
example : tests check_08883c70dd4b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第三条（节选）　爱国卫生工作应当坚持以人民健康为中心，政府主导，跨部门协作，全社会动员，预防为主，群防群控，依法科学治理，全民共建共享的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2373aea15ba2_3 : Rule :=
  ⟨"爱国卫生工作", "爱国卫生工作", "", "坚持以人民健康为中心，政府主导，跨部门协作，全社会动员，预防为主，群防群控，依法科学治理，全民共建共享的方针", .duty⟩
theorem rule_2373aea15ba2_3 (e : Evidence) :
    review check_2373aea15ba2_3 e = outcome check_2373aea15ba2_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2373aea15ba2_3.context = .yes ∧ e.party check_2373aea15ba2_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2373aea15ba2_3.action = .yes ∧ qualification check_2373aea15ba2_3 e = .yes :=
  review_iff check_2373aea15ba2_3 e
example : tests check_2373aea15ba2_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第七条（节选）　市、县级爱卫会应当建立健全委员会会议、重大事项报告、定期通报、督导检查和社会监督等工作制度，推进爱国卫生网格化管理体系建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2373aea15ba2_7 : Rule :=
  ⟨"市、县级爱卫会", "本分句依上下文确定的适用主体", "", "建立健全委员会会议、重大事项报告、定期通报、督导检查和社会监督等工作制度，推进爱国卫生网格化管理体系建设", .duty⟩
theorem rule_2373aea15ba2_7 (e : Evidence) :
    review check_2373aea15ba2_7 e = outcome check_2373aea15ba2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2373aea15ba2_7.context = .yes ∧ e.party check_2373aea15ba2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2373aea15ba2_7.action = .yes ∧ qualification check_2373aea15ba2_7 e = .yes :=
  review_iff check_2373aea15ba2_7 e
example : tests check_2373aea15ba2_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第二十条（节选）　医疗卫生机构、学校、幼儿园、养老服务机构、机场、车站、商场超市、宾馆饭店、单位食堂、粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管网系统、公共厕所、废品收购站、垃圾转运站、垃圾处理场等病媒生物预防控制重点场所，应当建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，指定专人负责病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2373aea15ba2_20 : Rule :=
  ⟨"医疗卫生机构、学校、幼儿园、养老服务机构、机场、车站、商场超市、宾馆饭店、单位食堂、粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管网系统、公共厕所、废品收购站、垃圾转运站、垃圾处理场等病媒生物预防控制重点场所，", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，指定专人负责病媒生物预防控制工作", .duty⟩
theorem rule_2373aea15ba2_20 (e : Evidence) :
    review check_2373aea15ba2_20 e = outcome check_2373aea15ba2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2373aea15ba2_20.context = .yes ∧ e.party check_2373aea15ba2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2373aea15ba2_20.action = .yes ∧ qualification check_2373aea15ba2_20 e = .yes :=
  review_iff check_2373aea15ba2_20 e
example : tests check_2373aea15ba2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第二十三条（节选）　心理健康服务机构和精神卫生医疗机构应当加强心理健康科普宣传和精神卫生教育，提升公众心理健康素养，预防心理疾病和精神障碍。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2373aea15ba2_23 : Rule :=
  ⟨"心理健康服务机构和精神卫生医疗机构", "心理健康服务机构和精神卫生医疗机构", "", "加强心理健康科普宣传和精神卫生教育，提升公众心理健康素养，预防心理疾病和精神障碍", .duty⟩
theorem rule_2373aea15ba2_23 (e : Evidence) :
    review check_2373aea15ba2_23 e = outcome check_2373aea15ba2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2373aea15ba2_23.context = .yes ∧ e.party check_2373aea15ba2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2373aea15ba2_23.action = .yes ∧ qualification check_2373aea15ba2_23 e = .yes :=
  review_iff check_2373aea15ba2_23 e
example : tests check_2373aea15ba2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第五条（节选）　非物质文化遗产保护工作应当坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、部门负责、社会协同、公众参与的原则，推动非物质文化遗产活态传承、融入生产生活、创造性转化与创新性发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_21ca395ce06e_5 : Rule :=
  ⟨"非物质文化遗产保护工作", "非物质文化遗产保护工作", "", "坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、部门负责、社会协同、公众参与的原则，推动非物质文化遗产活态传承、融入生产生活、创造性转化与创新性发展", .duty⟩
theorem rule_21ca395ce06e_5 (e : Evidence) :
    review check_21ca395ce06e_5 e = outcome check_21ca395ce06e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_21ca395ce06e_5.context = .yes ∧ e.party check_21ca395ce06e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21ca395ce06e_5.action = .yes ∧ qualification check_21ca395ce06e_5 e = .yes :=
  review_iff check_21ca395ce06e_5 e
example : tests check_21ca395ce06e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第十七条（节选）　市、有关县和乡镇人民政府应当采取生态护岸、生物净化、生态清淤等保护和治理措施，维护和改善衡水湖水环境，使衡水湖水质能够稳定达到地表水Ⅲ类标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d15d64d8fec7_17 : Rule :=
  ⟨"市、有关县和乡镇人民政府", "市、有关县和乡镇人民政府", "", "采取生态护岸、生物净化、生态清淤等保护和治理措施，维护和改善衡水湖水环境，使衡水湖水质能够稳定达到地表水Ⅲ类标准", .duty⟩
theorem rule_d15d64d8fec7_17 (e : Evidence) :
    review check_d15d64d8fec7_17 e = outcome check_d15d64d8fec7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d15d64d8fec7_17.context = .yes ∧ e.party check_d15d64d8fec7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d15d64d8fec7_17.action = .yes ∧ qualification check_d15d64d8fec7_17 e = .yes :=
  review_iff check_d15d64d8fec7_17 e
example : tests check_d15d64d8fec7_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第二十条（节选）　市、有关县渔业主管部门应当加强水生生物资源养护，科学开展增殖放流，提高水生生物多样性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d15d64d8fec7_20 : Rule :=
  ⟨"市、有关县渔业主管部门", "市、有关县渔业主管部门", "", "加强水生生物资源养护，科学开展增殖放流，提高水生生物多样性", .duty⟩
theorem rule_d15d64d8fec7_20 (e : Evidence) :
    review check_d15d64d8fec7_20 e = outcome check_d15d64d8fec7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d15d64d8fec7_20.context = .yes ∧ e.party check_d15d64d8fec7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d15d64d8fec7_20.action = .yes ∧ qualification check_d15d64d8fec7_20 e = .yes :=
  review_iff check_d15d64d8fec7_20 e
example : tests check_d15d64d8fec7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
