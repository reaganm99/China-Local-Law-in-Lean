import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第三条（节选）　环城水带保护应当以生态优先，绿色发展为导向；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40258fe1ead0_3 : Rule :=
  ⟨"环城水带保护", "环城水带保护", "", "以生态优先，绿色发展为导向", .duty⟩
theorem rule_40258fe1ead0_3 (e : Evidence) :
    review check_40258fe1ead0_3 e = outcome check_40258fe1ead0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_40258fe1ead0_3.context = .yes ∧ e.party check_40258fe1ead0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40258fe1ead0_3.action = .yes ∧ qualification check_40258fe1ead0_3 e = .yes :=
  review_iff check_40258fe1ead0_3 e
example : tests check_40258fe1ead0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第五条（节选）　如果因为是现行犯被拘留，执行拘留的公安机关应当立即向市人民代表大会主席团或者常务委员会报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_271db2382d6f_5 : Rule :=
  ⟨"如果因为是现行犯被拘留", "执行拘留的公安机关", "立即", "向市人民代表大会主席团或者常务委员会报告", .duty⟩
theorem rule_271db2382d6f_5 (e : Evidence) :
    review check_271db2382d6f_5 e = outcome check_271db2382d6f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_271db2382d6f_5.context = .yes ∧ e.party check_271db2382d6f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_271db2382d6f_5.action = .yes ∧ qualification check_271db2382d6f_5 e = .yes :=
  review_iff check_271db2382d6f_5 e
example : tests check_271db2382d6f_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d9f1df4566d_65 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_6d9f1df4566d_65 (e : Evidence) :
    review check_6d9f1df4566d_65 e = outcome check_6d9f1df4566d_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d9f1df4566d_65.context = .yes ∧ e.party check_6d9f1df4566d_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d9f1df4566d_65.action = .yes ∧ qualification check_6d9f1df4566d_65 e = .yes :=
  review_iff check_6d9f1df4566d_65 e
example : tests check_6d9f1df4566d_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
原文节选
第三条（节选）　市人大常委会讨论、决定重大事项，应当坚持中国共产党的领导，以习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为工作主线；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae071b282b93_3 : Rule :=
  ⟨"市人大常委会讨论、决定重大事项，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，以习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为工作主线", .duty⟩
theorem rule_ae071b282b93_3 (e : Evidence) :
    review check_ae071b282b93_3 e = outcome check_ae071b282b93_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae071b282b93_3.context = .yes ∧ e.party check_ae071b282b93_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae071b282b93_3.action = .yes ∧ qualification check_ae071b282b93_3 e = .yes :=
  review_iff check_ae071b282b93_3 e
example : tests check_ae071b282b93_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第二条（节选）　在本市行政区域内从事中医药管理，中医医疗、保健，中医药科研，中医药历史文化保护、传承与发展，以及中药材种植、养殖的单位和个人，应当遵守本办法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12f800b63261_2 : Rule :=
  ⟨"在本市行政区域内从事中医药管理，中医医疗、保健，中医药科研，中医药历史文化保护、传承与发展，以及中药材种植、养殖的单位和个人，", "本分句依上下文确定的适用主体", "", "遵守本办法", .duty⟩
theorem rule_12f800b63261_2 (e : Evidence) :
    review check_12f800b63261_2 e = outcome check_12f800b63261_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_12f800b63261_2.context = .yes ∧ e.party check_12f800b63261_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12f800b63261_2.action = .yes ∧ qualification check_12f800b63261_2 e = .yes :=
  review_iff check_12f800b63261_2 e
example : tests check_12f800b63261_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第五条（节选）　市、旗县区人民政府应当将养犬管理经费纳入同级财政部门预算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56534298c201_5 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "", "将养犬管理经费纳入同级财政部门预算", .duty⟩
theorem rule_56534298c201_5 (e : Evidence) :
    review check_56534298c201_5 e = outcome check_56534298c201_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_56534298c201_5.context = .yes ∧ e.party check_56534298c201_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56534298c201_5.action = .yes ∧ qualification check_56534298c201_5 e = .yes :=
  review_iff check_56534298c201_5 e
example : tests check_56534298c201_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第十五条（节选）　本市行政区域内的医院、幼儿园和学校的教学区、学生宿舍区不得养犬。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56534298c201_15 : Rule :=
  ⟨"本市行政区域内的医院、幼儿园和学校的教学区、学生宿舍区", "本分句依上下文确定的适用主体", "", "养犬", .ban⟩
theorem rule_56534298c201_15 (e : Evidence) :
    review check_56534298c201_15 e = outcome check_56534298c201_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_56534298c201_15.context = .yes ∧ e.party check_56534298c201_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56534298c201_15.action = .yes ∧ qualification check_56534298c201_15 e = .yes :=
  review_iff check_56534298c201_15 e
example : tests check_56534298c201_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第十八条（节选）　公安机关在办理养犬登记前应当对养犬人进行培训，提高养犬人文明养犬意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56534298c201_18 : Rule :=
  ⟨"公安机关在办理养犬登记前", "本分句依上下文确定的适用主体", "", "对养犬人进行培训，提高养犬人文明养犬意识", .duty⟩
theorem rule_56534298c201_18 (e : Evidence) :
    review check_56534298c201_18 e = outcome check_56534298c201_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_56534298c201_18.context = .yes ∧ e.party check_56534298c201_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56534298c201_18.action = .yes ∧ qualification check_56534298c201_18 e = .yes :=
  review_iff check_56534298c201_18 e
example : tests check_56534298c201_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第二十二条（节选）　犬只伤害他人，养犬人应当立即将伤者送至医疗卫生机构诊治，并先行支付医疗费用，具体责任承担依据相关法律法规规定处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56534298c201_22 : Rule :=
  ⟨"犬只伤害他人，养犬人", "本分句依上下文确定的适用主体", "立即", "将伤者送至医疗卫生机构诊治，并先行支付医疗费用，具体责任承担依据相关法律法规规定处理", .duty⟩
theorem rule_56534298c201_22 (e : Evidence) :
    review check_56534298c201_22 e = outcome check_56534298c201_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_56534298c201_22.context = .yes ∧ e.party check_56534298c201_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56534298c201_22.action = .yes ∧ qualification check_56534298c201_22 e = .yes :=
  review_iff check_56534298c201_22 e
example : tests check_56534298c201_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第四十四条（节选）　环卫、消防、绿化、市政等用水，应当装表计量，按照规定价格缴纳水费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3d531296679_44 : Rule :=
  ⟨"环卫、消防、绿化、市政等用水，", "本分句依上下文确定的适用主体", "", "装表计量，按照规定价格缴纳水费", .duty⟩
theorem rule_b3d531296679_44 (e : Evidence) :
    review check_b3d531296679_44 e = outcome check_b3d531296679_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3d531296679_44.context = .yes ∧ e.party check_b3d531296679_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3d531296679_44.action = .yes ∧ qualification check_b3d531296679_44 e = .yes :=
  review_iff check_b3d531296679_44 e
example : tests check_b3d531296679_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第二十三条（节选）　城市绿地保护管理责任人应当按照国家和本市有关绿化保护管理规范，加强对绿地日常保护管理，及时清除绿地内的垃圾、污水，补植、修剪、扶正树木，按照规定移植、砍伐树木或者其它植物，根据需要设立警示标志和必要的防护设施，制止损害树木花草和绿化设施的行为，保持绿地按季节枝繁叶茂、园容整洁优美、绿地功能完整和绿化设施完好。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4c762e9c138_23 : Rule :=
  ⟨"城市绿地保护管理责任人", "城市绿地保护管理责任人", "", "按照国家和本市有关绿化保护管理规范，加强对绿地日常保护管理，及时清除绿地内的垃圾、污水，补植、修剪、扶正树木，按照规定移植、砍伐树木或者其它植物，根据需要设立警示标志和必要的防护设施，制止损害树木花草和绿化设施的行为，保持绿地按季节枝繁叶茂、园容整洁优美、绿地功能完整和绿化设施完好", .duty⟩
theorem rule_e4c762e9c138_23 (e : Evidence) :
    review check_e4c762e9c138_23 e = outcome check_e4c762e9c138_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4c762e9c138_23.context = .yes ∧ e.party check_e4c762e9c138_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4c762e9c138_23.action = .yes ∧ qualification check_e4c762e9c138_23 e = .yes :=
  review_iff check_e4c762e9c138_23 e
example : tests check_e4c762e9c138_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第四十七条（节选）　残疾人的劳动权利受法律保护，用人单位不得歧视残疾人。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b867e2a67988_47 : Rule :=
  ⟨"残疾人的劳动权利受法律保护", "用人单位", "", "歧视残疾人", .ban⟩
theorem rule_b867e2a67988_47 (e : Evidence) :
    review check_b867e2a67988_47 e = outcome check_b867e2a67988_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_b867e2a67988_47.context = .yes ∧ e.party check_b867e2a67988_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b867e2a67988_47.action = .yes ∧ qualification check_b867e2a67988_47 e = .yes :=
  review_iff check_b867e2a67988_47 e
example : tests check_b867e2a67988_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第二十五条（节选）　部分投标文件未解密的，其他投标文件的开标可以继续进行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec59706402f5_25 : Rule :=
  ⟨"部分投标文件未解密的，其他投标文件的开标", "本分句依上下文确定的适用主体", "", "继续进行", .choice⟩
theorem rule_ec59706402f5_25 (e : Evidence) :
    review check_ec59706402f5_25 e = outcome check_ec59706402f5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec59706402f5_25.context = .yes ∧ e.party check_ec59706402f5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec59706402f5_25.action = .yes ∧ qualification check_ec59706402f5_25 e = .yes :=
  review_iff check_ec59706402f5_25 e
example : tests check_ec59706402f5_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第十七条（节选）　施工可能影响周边区域房屋使用安全的，建设单位应当在施工前委托房屋安全鉴定单位对施工区域周边范围内的房屋进行安全鉴定，将鉴定报告进行公示，并保存原始记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6254c05db57_17 : Rule :=
  ⟨"施工可能影响周边区域房屋使用安全的", "建设单位", "", "在施工前委托房屋安全鉴定单位对施工区域周边范围内的房屋进行安全鉴定，将鉴定报告进行公示，并保存原始记录", .duty⟩
theorem rule_c6254c05db57_17 (e : Evidence) :
    review check_c6254c05db57_17 e = outcome check_c6254c05db57_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6254c05db57_17.context = .yes ∧ e.party check_c6254c05db57_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6254c05db57_17.action = .yes ∧ qualification check_c6254c05db57_17 e = .yes :=
  review_iff check_c6254c05db57_17 e
example : tests check_c6254c05db57_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第三十五条（节选）　市、旗县区人民政府应当按照突发事件应急预案的相关规定，组织人员紧急撤离。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6254c05db57_35 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "", "按照突发事件应急预案的相关规定，组织人员紧急撤离", .duty⟩
theorem rule_c6254c05db57_35 (e : Evidence) :
    review check_c6254c05db57_35 e = outcome check_c6254c05db57_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6254c05db57_35.context = .yes ∧ e.party check_c6254c05db57_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6254c05db57_35.action = .yes ∧ qualification check_c6254c05db57_35 e = .yes :=
  review_iff check_c6254c05db57_35 e
example : tests check_c6254c05db57_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第五条（节选）　市、旗县区人民政府有关部门、法律法规授权的具有管理公共事务职能的组织以及承担公共服务职能的企事业单位等，应当制定完善工作制度，依法办理职能职责范围内的诉求事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31938b23826a_5 : Rule :=
  ⟨"市、旗县区人民政府有关部门、法律法规授权的具有管理公共事务职能的组织以及承担公共服务职能的企事业单位等，", "本分句依上下文确定的适用主体", "", "制定完善工作制度，依法办理职能职责范围内的诉求事项", .duty⟩
theorem rule_31938b23826a_5 (e : Evidence) :
    review check_31938b23826a_5 e = outcome check_31938b23826a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_31938b23826a_5.context = .yes ∧ e.party check_31938b23826a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31938b23826a_5.action = .yes ∧ qualification check_31938b23826a_5 e = .yes :=
  review_iff check_31938b23826a_5 e
example : tests check_31938b23826a_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第十四条（节选）　市接诉即办工作管理部门对接收到的诉求事项，应当首先依托知识库进行在线答复；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31938b23826a_14 : Rule :=
  ⟨"市接诉即办工作管理部门对接收到的诉求事项，", "本分句依上下文确定的适用主体", "", "首先依托知识库进行在线答复", .duty⟩
theorem rule_31938b23826a_14 (e : Evidence) :
    review check_31938b23826a_14 e = outcome check_31938b23826a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_31938b23826a_14.context = .yes ∧ e.party check_31938b23826a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31938b23826a_14.action = .yes ∧ qualification check_31938b23826a_14 e = .yes :=
  review_iff check_31938b23826a_14 e
example : tests check_31938b23826a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第九条（节选）　制定公共客运规划、安排公共客运线路和设置站点，应当有利于旅游业发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_664afed4335e_9 : Rule :=
  ⟨"制定公共客运规划、安排公共客运线路和设置站点，", "本分句依上下文确定的适用主体", "", "有利于旅游业发展", .duty⟩
theorem rule_664afed4335e_9 (e : Evidence) :
    review check_664afed4335e_9 e = outcome check_664afed4335e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_664afed4335e_9.context = .yes ∧ e.party check_664afed4335e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_664afed4335e_9.action = .yes ∧ qualification check_664afed4335e_9 e = .yes :=
  review_iff check_664afed4335e_9 e
example : tests check_664afed4335e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第十一条（节选）　正常死亡人员的遗体，应当凭卫生健康主管部门规定的医院或者基层医疗卫生机构等医疗机构出具的死亡证明火化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8804e5c6d0ff_11 : Rule :=
  ⟨"正常死亡人员的遗体，", "本分句依上下文确定的适用主体", "", "凭卫生健康主管部门规定的医院或者基层医疗卫生机构等医疗机构出具的死亡证明火化", .duty⟩
theorem rule_8804e5c6d0ff_11 (e : Evidence) :
    review check_8804e5c6d0ff_11 e = outcome check_8804e5c6d0ff_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8804e5c6d0ff_11.context = .yes ∧ e.party check_8804e5c6d0ff_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8804e5c6d0ff_11.action = .yes ∧ qualification check_8804e5c6d0ff_11 e = .yes :=
  review_iff check_8804e5c6d0ff_11 e
example : tests check_8804e5c6d0ff_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第二十七条（节选）　任何单位和个人不得擅自以扩大农业灌溉面积等方式增加农业灌溉用水量。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_254c8a2a0995_27 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "以扩大农业灌溉面积等方式增加农业灌溉用水量", .ban⟩
theorem rule_254c8a2a0995_27 (e : Evidence) :
    review check_254c8a2a0995_27 e = outcome check_254c8a2a0995_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_254c8a2a0995_27.context = .yes ∧ e.party check_254c8a2a0995_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_254c8a2a0995_27.action = .yes ∧ qualification check_254c8a2a0995_27 e = .yes :=
  review_iff check_254c8a2a0995_27 e
example : tests check_254c8a2a0995_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第三十一条（节选）　医疗卫生机构在提供诊疗服务时，应当对患者及其家属进行健康教育，推动重点人群改变不良生活习惯，形成健康生活方式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0efe65f382f1_31 : Rule :=
  ⟨"医疗卫生机构在提供诊疗服务时，", "本分句依上下文确定的适用主体", "", "对患者及其家属进行健康教育，推动重点人群改变不良生活习惯，形成健康生活方式", .duty⟩
theorem rule_0efe65f382f1_31 (e : Evidence) :
    review check_0efe65f382f1_31 e = outcome check_0efe65f382f1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efe65f382f1_31.context = .yes ∧ e.party check_0efe65f382f1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efe65f382f1_31.action = .yes ∧ qualification check_0efe65f382f1_31 e = .yes :=
  review_iff check_0efe65f382f1_31 e
example : tests check_0efe65f382f1_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第四十二条（节选）　市和旗县区爱卫会应当通过专项检查、随机检查、受理举报投诉等方式，对同级爱卫会各成员单位的爱国卫生工作开展情况和制度落实情况进行监督考核。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0efe65f382f1_42 : Rule :=
  ⟨"市和旗县区爱卫会", "本分句依上下文确定的适用主体", "", "通过专项检查、随机检查、受理举报投诉等方式，对同级爱卫会各成员单位的爱国卫生工作开展情况和制度落实情况进行监督考核", .duty⟩
theorem rule_0efe65f382f1_42 (e : Evidence) :
    review check_0efe65f382f1_42 e = outcome check_0efe65f382f1_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efe65f382f1_42.context = .yes ∧ e.party check_0efe65f382f1_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efe65f382f1_42.action = .yes ∧ qualification check_0efe65f382f1_42 e = .yes :=
  review_iff check_0efe65f382f1_42 e
example : tests check_0efe65f382f1_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第九条（节选）　市、有关旗县区人民政府应当对符合条件的创新平台建设给予财政支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e636eba15350_9 : Rule :=
  ⟨"市、有关旗县区人民政府", "市、有关旗县区人民政府", "", "对符合条件的创新平台建设给予财政支持", .duty⟩
theorem rule_e636eba15350_9 (e : Evidence) :
    review check_e636eba15350_9 e = outcome check_e636eba15350_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e636eba15350_9.context = .yes ∧ e.party check_e636eba15350_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e636eba15350_9.action = .yes ∧ qualification check_e636eba15350_9 e = .yes :=
  review_iff check_e636eba15350_9 e
example : tests check_e636eba15350_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第二十条（节选）　暂住人口必须到住地公安派出所申报登记，领取暂住证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6763d18b9d4d_20 : Rule :=
  ⟨"暂住人口", "本分句依上下文确定的适用主体", "", "到住地公安派出所申报登记，领取暂住证", .duty⟩
theorem rule_6763d18b9d4d_20 (e : Evidence) :
    review check_6763d18b9d4d_20 e = outcome check_6763d18b9d4d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6763d18b9d4d_20.context = .yes ∧ e.party check_6763d18b9d4d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6763d18b9d4d_20.action = .yes ∧ qualification check_6763d18b9d4d_20 e = .yes :=
  review_iff check_6763d18b9d4d_20 e
example : tests check_6763d18b9d4d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第七条（节选）　市、旗县区人民政府应当支持经济技术开发区、高新技术产业开发区、特色产业化基地、战略性新兴产业基地、大学科技园、留学人员创业园等建设，推进高新技术产业集群化发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_adc4bb2b4d44_7 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "", "支持经济技术开发区、高新技术产业开发区、特色产业化基地、战略性新兴产业基地、大学科技园、留学人员创业园等建设，推进高新技术产业集群化发展", .duty⟩
theorem rule_adc4bb2b4d44_7 (e : Evidence) :
    review check_adc4bb2b4d44_7 e = outcome check_adc4bb2b4d44_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_adc4bb2b4d44_7.context = .yes ∧ e.party check_adc4bb2b4d44_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adc4bb2b4d44_7.action = .yes ∧ qualification check_adc4bb2b4d44_7 e = .yes :=
  review_iff check_adc4bb2b4d44_7 e
example : tests check_adc4bb2b4d44_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二十五条（节选）　开发区应当围绕生物医药、新能源、新材料、现代装备制造、新型化工、低空经济、数字经济、信息技术、绿色农畜产品加工等先进产业集群建设，结合资源禀赋、产业基础、环境容量等因素，按照确定的特色主导产业，发展壮大特色产业先进集群，引进培育龙头企业、核心企业，推进主导产业升级，延伸产业链条，构建企业集聚、产业集群、要素集约、技术集成、服务集中的产业生态体系，形成专业化、差异化、特色化的产业格局。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0cf026b22bab_25 : Rule :=
  ⟨"开发区", "本分句依上下文确定的适用主体", "", "围绕生物医药、新能源、新材料、现代装备制造、新型化工、低空经济、数字经济、信息技术、绿色农畜产品加工等先进产业集群建设，结合资源禀赋、产业基础、环境容量等因素，按照确定的特色主导产业，发展壮大特色产业先进集群，引进培育龙头企业、核心企业，推进主导产业升级，延伸产业链条，构建企业集聚、产业集群、要素集约、技术集成、服务集中的产业生态体系，形成专业化、差异化、特色化的产业格局", .duty⟩
theorem rule_0cf026b22bab_25 (e : Evidence) :
    review check_0cf026b22bab_25 e = outcome check_0cf026b22bab_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cf026b22bab_25.context = .yes ∧ e.party check_0cf026b22bab_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cf026b22bab_25.action = .yes ∧ qualification check_0cf026b22bab_25 e = .yes :=
  review_iff check_0cf026b22bab_25 e
example : tests check_0cf026b22bab_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
