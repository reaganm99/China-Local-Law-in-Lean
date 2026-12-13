import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第二十四条（节选）　地下空间建设用地使用权和房屋等建筑物、构筑物所有权的不动产登记，应当在不动产登记簿中注明“地下”字样。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_adf5ac18c003_24 : Rule :=
  ⟨"地下空间建设用地使用权和房屋等建筑物、构筑物所有权的不动产登记，", "本分句依上下文确定的适用主体", "", "在不动产登记簿中注明“地下”字样", .duty⟩
theorem rule_adf5ac18c003_24 (e : Evidence) :
    review check_adf5ac18c003_24 e = outcome check_adf5ac18c003_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_adf5ac18c003_24.context = .yes ∧ e.party check_adf5ac18c003_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adf5ac18c003_24.action = .yes ∧ qualification check_adf5ac18c003_24 e = .yes :=
  review_iff check_adf5ac18c003_24 e
example : tests check_adf5ac18c003_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第五十条（节选）　登记机构发现不动产登记簿记载的事项错误，应当通知当事人在三十个工作日内办理更正登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_adf5ac18c003_50 : Rule :=
  ⟨"登记机构发现不动产登记簿记载的事项错误，", "本分句依上下文确定的适用主体", "", "通知当事人在三十个工作日内办理更正登记", .duty⟩
theorem rule_adf5ac18c003_50 (e : Evidence) :
    review check_adf5ac18c003_50 e = outcome check_adf5ac18c003_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_adf5ac18c003_50.context = .yes ∧ e.party check_adf5ac18c003_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adf5ac18c003_50.action = .yes ∧ qualification check_adf5ac18c003_50 e = .yes :=
  review_iff check_adf5ac18c003_50 e
example : tests check_adf5ac18c003_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第五十七条（节选）　登记机构应当建立不动产登记资料管理、安全保密、利用制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_adf5ac18c003_57 : Rule :=
  ⟨"登记机构", "登记机构", "", "建立不动产登记资料管理、安全保密、利用制度", .duty⟩
theorem rule_adf5ac18c003_57 (e : Evidence) :
    review check_adf5ac18c003_57 e = outcome check_adf5ac18c003_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_adf5ac18c003_57.context = .yes ∧ e.party check_adf5ac18c003_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adf5ac18c003_57.action = .yes ∧ qualification check_adf5ac18c003_57 e = .yes :=
  review_iff check_adf5ac18c003_57 e
example : tests check_adf5ac18c003_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五十四条（节选）　市、县级市、区人民政府及其有关部门应当依托全省一体化在线监管平台，建设“互联网+监管”系统，推动各部门监管业务系统互联互通，加强监管信息归集共享和应用；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdb5285a6d90_54 : Rule :=
  ⟨"市、县级市、区人民政府及其有关部门", "市、县级市、区人民政府及其有关部门", "", "依托全省一体化在线监管平台，建设“互联网+监管”系统，推动各部门监管业务系统互联互通，加强监管信息归集共享和应用", .duty⟩
theorem rule_fdb5285a6d90_54 (e : Evidence) :
    review check_fdb5285a6d90_54 e = outcome check_fdb5285a6d90_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb5285a6d90_54.context = .yes ∧ e.party check_fdb5285a6d90_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb5285a6d90_54.action = .yes ∧ qualification check_fdb5285a6d90_54 e = .yes :=
  review_iff check_fdb5285a6d90_54 e
example : tests check_fdb5285a6d90_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六十三条（节选）　市、县级市、区人民政府应当深入开展蓝天、碧水、净土工程，持续改善大气、水、土壤等生态环境质量，加强自然资源保护和生物多样性保护，统筹推进长江、太湖等自然生态安全保护，推动生态优势转化为发展优势，提升生态环境竞争力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdb5285a6d90_63 : Rule :=
  ⟨"市、县级市、区人民政府", "市、县级市、区人民政府", "", "深入开展蓝天、碧水、净土工程，持续改善大气、水、土壤等生态环境质量，加强自然资源保护和生物多样性保护，统筹推进长江、太湖等自然生态安全保护，推动生态优势转化为发展优势，提升生态环境竞争力", .duty⟩
theorem rule_fdb5285a6d90_63 (e : Evidence) :
    review check_fdb5285a6d90_63 e = outcome check_fdb5285a6d90_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb5285a6d90_63.context = .yes ∧ e.party check_fdb5285a6d90_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb5285a6d90_63.action = .yes ∧ qualification check_fdb5285a6d90_63 e = .yes :=
  review_iff check_fdb5285a6d90_63 e
example : tests check_fdb5285a6d90_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第三十六条（节选）　市、县级市、区人民政府及其有关部门应当推动低空经济全产业链创新，支持科研院所、高等学校和企业在低空经济相关基础研究、应用拓展和成果转化等方面开展产学研用合作，健全完善产业技术创新体系、共性基础技术供给体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87fabaf35add_36 : Rule :=
  ⟨"市、县级市、区人民政府及其有关部门", "市、县级市、区人民政府及其有关部门", "", "推动低空经济全产业链创新，支持科研院所、高等学校和企业在低空经济相关基础研究、应用拓展和成果转化等方面开展产学研用合作，健全完善产业技术创新体系、共性基础技术供给体系", .duty⟩
theorem rule_87fabaf35add_36 (e : Evidence) :
    review check_87fabaf35add_36 e = outcome check_87fabaf35add_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_87fabaf35add_36.context = .yes ∧ e.party check_87fabaf35add_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87fabaf35add_36.action = .yes ∧ qualification check_87fabaf35add_36 e = .yes :=
  review_iff check_87fabaf35add_36 e
example : tests check_87fabaf35add_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第五十一条（节选）　机载设备、通信设备、市低空智能网联系统等记录的航空器运行状态以及周边环境的客观信息可以作为认定事故责任的依据。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87fabaf35add_51 : Rule :=
  ⟨"机载设备、通信设备、市低空智能网联系统等记录的航空器运行状态以及周边环境的客观信息", "机载设备、通信设备、市低空智能网联系统等记录的航空器运行状态以及周边环境的客观信息", "", "作为认定事故责任的依据", .choice⟩
theorem rule_87fabaf35add_51 (e : Evidence) :
    review check_87fabaf35add_51 e = outcome check_87fabaf35add_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_87fabaf35add_51.context = .yes ∧ e.party check_87fabaf35add_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87fabaf35add_51.action = .yes ∧ qualification check_87fabaf35add_51 e = .yes :=
  review_iff check_87fabaf35add_51 e
example : tests check_87fabaf35add_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第七条（节选）　经营高危险性体育项目或者举办高危险性体育赛事活动，应当具备法律、法规规定的条件，根据国家和省有关规定，向体育行政部门申请许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ca36d02107e_7 : Rule :=
  ⟨"经营高危险性体育项目或者举办高危险性体育赛事活动，", "本分句依上下文确定的适用主体", "", "具备法律、法规规定的条件，根据国家和省有关规定，向体育行政部门申请许可", .duty⟩
theorem rule_5ca36d02107e_7 (e : Evidence) :
    review check_5ca36d02107e_7 e = outcome check_5ca36d02107e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ca36d02107e_7.context = .yes ∧ e.party check_5ca36d02107e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ca36d02107e_7.action = .yes ∧ qualification check_5ca36d02107e_7 e = .yes :=
  review_iff check_5ca36d02107e_7 e
example : tests check_5ca36d02107e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第三十九条（节选）　发生公共交通运营安全事故的，公共交通经营企业应当按照应急预案采取措施，组织抢救，疏散乘客，告知相关单位、公众，同时报告事故发生地县级市、区人民政府和有关行政主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d1b19d5a5cd_39 : Rule :=
  ⟨"发生公共交通运营安全事故的", "公共交通经营企业", "", "按照应急预案采取措施，组织抢救，疏散乘客，告知相关单位、公众，同时报告事故发生地县级市、区人民政府和有关行政主管部门", .duty⟩
theorem rule_2d1b19d5a5cd_39 (e : Evidence) :
    review check_2d1b19d5a5cd_39 e = outcome check_2d1b19d5a5cd_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d1b19d5a5cd_39.context = .yes ∧ e.party check_2d1b19d5a5cd_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d1b19d5a5cd_39.action = .yes ∧ qualification check_2d1b19d5a5cd_39 e = .yes :=
  review_iff check_2d1b19d5a5cd_39 e
example : tests check_2d1b19d5a5cd_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第三十条（节选）　对公路桥梁、涵洞、隧道的检测，应当委托具有相应资质的机构进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_583625fa1c80_30 : Rule :=
  ⟨"对公路桥梁、涵洞、隧道的检测，", "本分句依上下文确定的适用主体", "", "委托具有相应资质的机构进行", .duty⟩
theorem rule_583625fa1c80_30 (e : Evidence) :
    review check_583625fa1c80_30 e = outcome check_583625fa1c80_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_583625fa1c80_30.context = .yes ∧ e.party check_583625fa1c80_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_583625fa1c80_30.action = .yes ∧ qualification check_583625fa1c80_30 e = .yes :=
  review_iff check_583625fa1c80_30 e
example : tests check_583625fa1c80_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第三十八条（节选）　任何单位和个人未经交通运输主管部门批准，不得在公路用地范围内设置公路标志以外的其他标志。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_583625fa1c80_38 : Rule :=
  ⟨"任何单位和个人未经交通运输主管部门批准，", "本分句依上下文确定的适用主体", "", "在公路用地范围内设置公路标志以外的其他标志", .ban⟩
theorem rule_583625fa1c80_38 (e : Evidence) :
    review check_583625fa1c80_38 e = outcome check_583625fa1c80_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_583625fa1c80_38.context = .yes ∧ e.party check_583625fa1c80_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_583625fa1c80_38.action = .yes ∧ qualification check_583625fa1c80_38 e = .yes :=
  review_iff check_583625fa1c80_38 e
example : tests check_583625fa1c80_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第十六条（节选）　公安部门应当定期将电子档案的主要信息反馈给养犬人所在地居民委员会和村民委员会；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5109e43796b2_16 : Rule :=
  ⟨"公安部门", "公安部门", "定期", "将电子档案的主要信息反馈给养犬人所在地居民委员会和村民委员会", .duty⟩
theorem rule_5109e43796b2_16 (e : Evidence) :
    review check_5109e43796b2_16 e = outcome check_5109e43796b2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5109e43796b2_16.context = .yes ∧ e.party check_5109e43796b2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5109e43796b2_16.action = .yes ∧ qualification check_5109e43796b2_16 e = .yes :=
  review_iff check_5109e43796b2_16 e
example : tests check_5109e43796b2_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第二十三条（节选）　携犬乘坐小型出租汽车时，应当征得驾驶人员同意；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5109e43796b2_23 : Rule :=
  ⟨"携犬乘坐小型出租汽车时，", "本分句依上下文确定的适用主体", "", "征得驾驶人员同意", .duty⟩
theorem rule_5109e43796b2_23 (e : Evidence) :
    review check_5109e43796b2_23 e = outcome check_5109e43796b2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5109e43796b2_23.context = .yes ∧ e.party check_5109e43796b2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5109e43796b2_23.action = .yes ∧ qualification check_5109e43796b2_23 e = .yes :=
  review_iff check_5109e43796b2_23 e
example : tests check_5109e43796b2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第六条（节选）　市人民代表大会常务委员会（以下简称常务委员会）制定和修改除应当由市人民代表大会制定的地方性法规以外的其他地方性法规；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_277a9dd402aa_6 : Rule :=
  ⟨"市人民代表大会常务委员会（以下简称常务委员会）制定和修改除", "本分句依上下文确定的适用主体", "", "由市人民代表大会制定的地方性法规以外的其他地方性法规", .duty⟩
theorem rule_277a9dd402aa_6 (e : Evidence) :
    review check_277a9dd402aa_6 e = outcome check_277a9dd402aa_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_277a9dd402aa_6.context = .yes ∧ e.party check_277a9dd402aa_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_277a9dd402aa_6.action = .yes ∧ qualification check_277a9dd402aa_6 e = .yes :=
  review_iff check_277a9dd402aa_6 e
example : tests check_277a9dd402aa_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第三十四条（节选）　市、县级市、区人民政府应当统筹医疗卫生资源，组织卫生健康等部门推进紧密型医共体建设，将乡村医疗卫生服务机构纳入紧密型医共体，推进基本医疗卫生服务均等化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11cef00b7965_34 : Rule :=
  ⟨"市、县级市、区人民政府", "市、县级市、区人民政府", "", "统筹医疗卫生资源，组织卫生健康等部门推进紧密型医共体建设，将乡村医疗卫生服务机构纳入紧密型医共体，推进基本医疗卫生服务均等化", .duty⟩
theorem rule_11cef00b7965_34 (e : Evidence) :
    review check_11cef00b7965_34 e = outcome check_11cef00b7965_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_11cef00b7965_34.context = .yes ∧ e.party check_11cef00b7965_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11cef00b7965_34.action = .yes ∧ qualification check_11cef00b7965_34 e = .yes :=
  review_iff check_11cef00b7965_34 e
example : tests check_11cef00b7965_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第十九条（节选）　城市桥梁经检测评估，结构承载能力下降尚未构成危桥的，养护、维修作业单位应当根据市政行政主管部门要求，及时变更承载能力标志和设置警示标志，并采取加固等安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c208b48f7dc5_19 : Rule :=
  ⟨"城市桥梁经检测评估，结构承载能力下降尚未构成危桥的", "养护、维修作业单位", "", "根据市政行政主管部门要求，及时变更承载能力标志和设置警示标志，并采取加固等安全措施", .duty⟩
theorem rule_c208b48f7dc5_19 (e : Evidence) :
    review check_c208b48f7dc5_19 e = outcome check_c208b48f7dc5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c208b48f7dc5_19.context = .yes ∧ e.party check_c208b48f7dc5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c208b48f7dc5_19.action = .yes ∧ qualification check_c208b48f7dc5_19 e = .yes :=
  review_iff check_c208b48f7dc5_19 e
example : tests check_c208b48f7dc5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第三十条（节选）　经批准占用城市道路设置电话亭、书报亭、广告牌等设施的，竣工后，应当接受市政行政主管部门和公安交通管理等部门检查验收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c208b48f7dc5_30 : Rule :=
  ⟨"经批准占用城市道路设置电话亭、书报亭、广告牌等设施的，竣工后，", "本分句依上下文确定的适用主体", "", "接受市政行政主管部门和公安交通管理等部门检查验收", .duty⟩
theorem rule_c208b48f7dc5_30 (e : Evidence) :
    review check_c208b48f7dc5_30 e = outcome check_c208b48f7dc5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c208b48f7dc5_30.context = .yes ∧ e.party check_c208b48f7dc5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c208b48f7dc5_30.action = .yes ∧ qualification check_c208b48f7dc5_30 e = .yes :=
  review_iff check_c208b48f7dc5_30 e
example : tests check_c208b48f7dc5_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第三十六条（节选）　在城市桥梁、隧道安全保护区域内不得从事影响桥梁、隧道功能和安全的活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c208b48f7dc5_36 : Rule :=
  ⟨"在城市桥梁、隧道安全保护区域内", "本分句依上下文确定的适用主体", "", "从事影响桥梁、隧道功能和安全的活动", .ban⟩
theorem rule_c208b48f7dc5_36 (e : Evidence) :
    review check_c208b48f7dc5_36 e = outcome check_c208b48f7dc5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_c208b48f7dc5_36.context = .yes ∧ e.party check_c208b48f7dc5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c208b48f7dc5_36.action = .yes ∧ qualification check_c208b48f7dc5_36 e = .yes :=
  review_iff check_c208b48f7dc5_36 e
example : tests check_c208b48f7dc5_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第十九条（节选）　对情况复杂、争议较大的见义勇为人员确认，县级市、区公安机关可以组织专家评审。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58f8394d5e5b_19 : Rule :=
  ⟨"对情况复杂、争议较大的见义勇为人员确认", "县级市、区公安机关", "", "组织专家评审", .choice⟩
theorem rule_58f8394d5e5b_19 (e : Evidence) :
    review check_58f8394d5e5b_19 e = outcome check_58f8394d5e5b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_58f8394d5e5b_19.context = .yes ∧ e.party check_58f8394d5e5b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58f8394d5e5b_19.action = .yes ∧ qualification check_58f8394d5e5b_19 e = .yes :=
  review_iff check_58f8394d5e5b_19 e
example : tests check_58f8394d5e5b_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四十二条（节选）　见义勇为负伤需后续治疗的人员以及见义勇为死亡人员的配偶或者子女、父母可以领取就医优待证，按照规定享受优待。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_58f8394d5e5b_42 : Rule :=
  ⟨"见义勇为负伤需后续治疗的人员以及见义勇为死亡人员的配偶或者子女、父母", "本分句依上下文确定的适用主体", "", "领取就医优待证，按照规定享受优待", .choice⟩
theorem rule_58f8394d5e5b_42 (e : Evidence) :
    review check_58f8394d5e5b_42 e = outcome check_58f8394d5e5b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_58f8394d5e5b_42.context = .yes ∧ e.party check_58f8394d5e5b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58f8394d5e5b_42.action = .yes ∧ qualification check_58f8394d5e5b_42 e = .yes :=
  review_iff check_58f8394d5e5b_42 e
example : tests check_58f8394d5e5b_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第十五条（节选）　对本条第一款规定以外的生产经营单位，在明确安全生产主体责任的前提下，行业主管部门根据行业、领域实际，可以推动条件成熟、从业人员二十人以下且位置相邻、行业相近、业态相似的生产经营单位组建或者参加联合体。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f1138a69e6d_15 : Rule :=
  ⟨"对本条第一款规定以外的生产经营单位，在明确安全生产主体责任的前提下，行业主管部门根据行业、领域实际，", "本分句依上下文确定的适用主体", "", "推动条件成熟、从业人员二十人以下且位置相邻、行业相近、业态相似的生产经营单位组建或者参加联合体", .choice⟩
theorem rule_3f1138a69e6d_15 (e : Evidence) :
    review check_3f1138a69e6d_15 e = outcome check_3f1138a69e6d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f1138a69e6d_15.context = .yes ∧ e.party check_3f1138a69e6d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f1138a69e6d_15.action = .yes ∧ qualification check_3f1138a69e6d_15 e = .yes :=
  review_iff check_3f1138a69e6d_15 e
example : tests check_3f1138a69e6d_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第四十三条（节选）　编制国土空间规划、应急管理规划等规划时，应当综合考虑安全防控需要，实行地上地下空间统筹和一体化提升改造，推进安全发展示范城市建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f1138a69e6d_43 : Rule :=
  ⟨"编制国土空间规划、应急管理规划等规划时，", "本分句依上下文确定的适用主体", "", "综合考虑安全防控需要，实行地上地下空间统筹和一体化提升改造，推进安全发展示范城市建设", .duty⟩
theorem rule_3f1138a69e6d_43 (e : Evidence) :
    review check_3f1138a69e6d_43 e = outcome check_3f1138a69e6d_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f1138a69e6d_43.context = .yes ∧ e.party check_3f1138a69e6d_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f1138a69e6d_43.action = .yes ∧ qualification check_3f1138a69e6d_43 e = .yes :=
  review_iff check_3f1138a69e6d_43 e
example : tests check_3f1138a69e6d_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第四十四条（节选）　生产经营单位的生产区域、生活区域、储存区域之间的安全距离以及周边防护安全距离，应当符合国家标准或者行业标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f1138a69e6d_44 : Rule :=
  ⟨"生产经营单位的生产区域、生活区域、储存区域之间的安全距离以及周边防护安全距离，", "本分句依上下文确定的适用主体", "", "符合国家标准或者行业标准", .duty⟩
theorem rule_3f1138a69e6d_44 (e : Evidence) :
    review check_3f1138a69e6d_44 e = outcome check_3f1138a69e6d_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f1138a69e6d_44.context = .yes ∧ e.party check_3f1138a69e6d_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f1138a69e6d_44.action = .yes ∧ qualification check_3f1138a69e6d_44 e = .yes :=
  review_iff check_3f1138a69e6d_44 e
example : tests check_3f1138a69e6d_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第十四条（节选）　对依法进行的集会、游行、示威，公安机关应当派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5dd9a29fb18_14 : Rule :=
  ⟨"对依法进行的集会、游行、示威", "公安机关", "", "派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_f5dd9a29fb18_14 (e : Evidence) :
    review check_f5dd9a29fb18_14 e = outcome check_f5dd9a29fb18_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5dd9a29fb18_14.context = .yes ∧ e.party check_f5dd9a29fb18_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5dd9a29fb18_14.action = .yes ∧ qualification check_f5dd9a29fb18_14 e = .yes :=
  review_iff check_f5dd9a29fb18_14 e
example : tests check_f5dd9a29fb18_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第二十一条（节选）　任何人不得阻碍或者抗拒人民警察依法执行职务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5dd9a29fb18_21 : Rule :=
  ⟨"任何人", "本分句依上下文确定的适用主体", "", "阻碍或者抗拒人民警察依法执行职务", .ban⟩
theorem rule_f5dd9a29fb18_21 (e : Evidence) :
    review check_f5dd9a29fb18_21 e = outcome check_f5dd9a29fb18_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5dd9a29fb18_21.context = .yes ∧ e.party check_f5dd9a29fb18_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5dd9a29fb18_21.action = .yes ∧ qualification check_f5dd9a29fb18_21 e = .yes :=
  review_iff check_f5dd9a29fb18_21 e
example : tests check_f5dd9a29fb18_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三十二条（节选）　市、县级市有关部门在编制医疗卫生设施布局专项规划、养老服务设施布局专项规划时，应当统筹考虑社区居家养老服务设施和医疗卫生设施同址或者邻近设置，构建十五分钟医养服务圈。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_61d4f2868fa2_32 : Rule :=
  ⟨"市、县级市有关部门在编制医疗卫生设施布局专项规划、养老服务设施布局专项规划时，", "本分句依上下文确定的适用主体", "", "统筹考虑社区居家养老服务设施和医疗卫生设施同址或者邻近设置，构建十五分钟医养服务圈", .duty⟩
theorem rule_61d4f2868fa2_32 (e : Evidence) :
    review check_61d4f2868fa2_32 e = outcome check_61d4f2868fa2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_61d4f2868fa2_32.context = .yes ∧ e.party check_61d4f2868fa2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61d4f2868fa2_32.action = .yes ∧ qualification check_61d4f2868fa2_32 e = .yes :=
  review_iff check_61d4f2868fa2_32 e
example : tests check_61d4f2868fa2_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第二十二条（节选）　已取得建筑垃圾处置（运输）核准的建筑垃圾道路运输单位，承运建筑垃圾应当按照工程项目所在地公安机关交通管理部门规定的时间、路线行驶，并在运输过程中遵守途经地交通限制规定，服从交通管制要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_48608b8dc31b_22 : Rule :=
  ⟨"已取得建筑垃圾处置（运输）核准的建筑垃圾道路运输单位，承运建筑垃圾", "本分句依上下文确定的适用主体", "", "按照工程项目所在地公安机关交通管理部门规定的时间、路线行驶，并在运输过程中遵守途经地交通限制规定，服从交通管制要求", .duty⟩
theorem rule_48608b8dc31b_22 (e : Evidence) :
    review check_48608b8dc31b_22 e = outcome check_48608b8dc31b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_48608b8dc31b_22.context = .yes ∧ e.party check_48608b8dc31b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48608b8dc31b_22.action = .yes ∧ qualification check_48608b8dc31b_22 e = .yes :=
  review_iff check_48608b8dc31b_22 e
example : tests check_48608b8dc31b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第二十六条（节选）　施工单位应当按照国家规定为施工作业人员免费发放符合国家标准或者行业标准的劳动防护用品，并督促和教育作业人员正确使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba9e1a2068c9_26 : Rule :=
  ⟨"施工单位", "施工单位", "", "按照国家规定为施工作业人员免费发放符合国家标准或者行业标准的劳动防护用品，并督促和教育作业人员正确使用", .duty⟩
theorem rule_ba9e1a2068c9_26 (e : Evidence) :
    review check_ba9e1a2068c9_26 e = outcome check_ba9e1a2068c9_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9e1a2068c9_26.context = .yes ∧ e.party check_ba9e1a2068c9_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9e1a2068c9_26.action = .yes ∧ qualification check_ba9e1a2068c9_26 e = .yes :=
  review_iff check_ba9e1a2068c9_26 e
example : tests check_ba9e1a2068c9_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第三十六条（节选）　拆除现场周围应当设置围栏；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba9e1a2068c9_36 : Rule :=
  ⟨"拆除现场周围", "本分句依上下文确定的适用主体", "", "设置围栏", .duty⟩
theorem rule_ba9e1a2068c9_36 (e : Evidence) :
    review check_ba9e1a2068c9_36 e = outcome check_ba9e1a2068c9_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9e1a2068c9_36.context = .yes ∧ e.party check_ba9e1a2068c9_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9e1a2068c9_36.action = .yes ∧ qualification check_ba9e1a2068c9_36 e = .yes :=
  review_iff check_ba9e1a2068c9_36 e
example : tests check_ba9e1a2068c9_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第十一条（节选）　新建房屋应当开展白蚁防治；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f073d67d341c_11 : Rule :=
  ⟨"新建房屋", "本分句依上下文确定的适用主体", "", "开展白蚁防治", .duty⟩
theorem rule_f073d67d341c_11 (e : Evidence) :
    review check_f073d67d341c_11 e = outcome check_f073d67d341c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_f073d67d341c_11.context = .yes ∧ e.party check_f073d67d341c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f073d67d341c_11.action = .yes ∧ qualification check_f073d67d341c_11 e = .yes :=
  review_iff check_f073d67d341c_11 e
example : tests check_f073d67d341c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第二十二条（节选）　房屋所在地的镇人民政府、街道办事处、开发区（园区）管理机构或者相关部门应当督促房屋安全责任人或者侵权责任人委托房屋安全鉴定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f073d67d341c_22 : Rule :=
  ⟨"房屋所在地的镇人民政府、街道办事处、开发区（园区）管理机构或者相关部门", "房屋所在地的镇人民政府、街道办事处、开发区（园区）管理机构或者相关部门", "", "督促房屋安全责任人或者侵权责任人委托房屋安全鉴定", .duty⟩
theorem rule_f073d67d341c_22 (e : Evidence) :
    review check_f073d67d341c_22 e = outcome check_f073d67d341c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f073d67d341c_22.context = .yes ∧ e.party check_f073d67d341c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f073d67d341c_22.action = .yes ∧ qualification check_f073d67d341c_22 e = .yes :=
  review_iff check_f073d67d341c_22 e
example : tests check_f073d67d341c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第三十二条（节选）　市、县级市、区人民政府应当建立房屋安全应急抢险救援组织体系，制定房屋安全管理突发事件应急预案，储备抢险救援物资和装备器材。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f073d67d341c_32 : Rule :=
  ⟨"市、县级市、区人民政府", "市、县级市、区人民政府", "", "建立房屋安全应急抢险救援组织体系，制定房屋安全管理突发事件应急预案，储备抢险救援物资和装备器材", .duty⟩
theorem rule_f073d67d341c_32 (e : Evidence) :
    review check_f073d67d341c_32 e = outcome check_f073d67d341c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_f073d67d341c_32.context = .yes ∧ e.party check_f073d67d341c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f073d67d341c_32.action = .yes ∧ qualification check_f073d67d341c_32 e = .yes :=
  review_iff check_f073d67d341c_32 e
example : tests check_f073d67d341c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第四十六条（节选）　旅游、公安、交通运输、城市管理、民族宗教、工商、税务、质量技术监督等部门，应当建立信息共享、监管联动和违法行为信息通报等旅游管理工作机制,依法查处非法旅游经营、扰乱旅游秩序等违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f83dc4fde213_46 : Rule :=
  ⟨"旅游、公安、交通运输、城市管理、民族宗教、工商、税务、质量技术监督等部门，", "本分句依上下文确定的适用主体", "", "建立信息共享、监管联动和违法行为信息通报等旅游管理工作机制,依法查处非法旅游经营、扰乱旅游秩序等违法行为", .duty⟩
theorem rule_f83dc4fde213_46 (e : Evidence) :
    review check_f83dc4fde213_46 e = outcome check_f83dc4fde213_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_f83dc4fde213_46.context = .yes ∧ e.party check_f83dc4fde213_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f83dc4fde213_46.action = .yes ∧ qualification check_f83dc4fde213_46 e = .yes :=
  review_iff check_f83dc4fde213_46 e
example : tests check_f83dc4fde213_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第二十条（节选）　从事农家乐或者民宿经营的，应当保证房屋结构坚固、安全，具备治安、消防等安全条件，符合环境保护、食品卫生等要求，并按照国家有关规定办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59f5b49100cd_20 : Rule :=
  ⟨"从事农家乐或者民宿经营的，", "本分句依上下文确定的适用主体", "", "保证房屋结构坚固、安全，具备治安、消防等安全条件，符合环境保护、食品卫生等要求，并按照国家有关规定办理相关手续", .duty⟩
theorem rule_59f5b49100cd_20 (e : Evidence) :
    review check_59f5b49100cd_20 e = outcome check_59f5b49100cd_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_59f5b49100cd_20.context = .yes ∧ e.party check_59f5b49100cd_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59f5b49100cd_20.action = .yes ∧ qualification check_59f5b49100cd_20 e = .yes :=
  review_iff check_59f5b49100cd_20 e
example : tests check_59f5b49100cd_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二十一条（节选）　举报人及其近亲属因举报受到打击报复，造成人身伤害或者名誉、经济损失的，可以依法向人民法院起诉，请求损害赔偿。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_814abf84965b_21 : Rule :=
  ⟨"举报人及其近亲属因举报受到打击报复，造成人身伤害或者名誉、经济损失的，", "本分句依上下文确定的适用主体", "依法", "向人民法院起诉，请求损害赔偿", .choice⟩
theorem rule_814abf84965b_21 (e : Evidence) :
    review check_814abf84965b_21 e = outcome check_814abf84965b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_814abf84965b_21.context = .yes ∧ e.party check_814abf84965b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_814abf84965b_21.action = .yes ∧ qualification check_814abf84965b_21 e = .yes :=
  review_iff check_814abf84965b_21 e
example : tests check_814abf84965b_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第二十七条（节选）　积极为查处举报线索提供便利，协助侦破职务犯罪大要案的，可以视为举报有功人员。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_814abf84965b_27 : Rule :=
  ⟨"积极为查处举报线索提供便利，协助侦破职务犯罪大要案的，", "本分句依上下文确定的适用主体", "", "视为举报有功人员", .choice⟩
theorem rule_814abf84965b_27 (e : Evidence) :
    review check_814abf84965b_27 e = outcome check_814abf84965b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_814abf84965b_27.context = .yes ∧ e.party check_814abf84965b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_814abf84965b_27.action = .yes ∧ qualification check_814abf84965b_27 e = .yes :=
  review_iff check_814abf84965b_27 e
example : tests check_814abf84965b_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第十条（节选）　市、县级市、区人民政府应当制定并实施残疾预防工作计划，完善残疾预防和控制网络，建立残疾预防部门联动机制，组织相关部门、专业机构、单位开展残疾监测、预防工作，实现对残疾的早期发现、早期干预、早期治疗目标。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd04728146cd_10 : Rule :=
  ⟨"市、县级市、区人民政府", "市、县级市、区人民政府", "", "制定并实施残疾预防工作计划，完善残疾预防和控制网络，建立残疾预防部门联动机制，组织相关部门、专业机构、单位开展残疾监测、预防工作，实现对残疾的早期发现、早期干预、早期治疗目标", .duty⟩
theorem rule_cd04728146cd_10 (e : Evidence) :
    review check_cd04728146cd_10 e = outcome check_cd04728146cd_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd04728146cd_10.context = .yes ∧ e.party check_cd04728146cd_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd04728146cd_10.action = .yes ∧ qualification check_cd04728146cd_10 e = .yes :=
  review_iff check_cd04728146cd_10 e
example : tests check_cd04728146cd_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第二十一条（节选）　教育、卫生计生等部门和残疾人联合会应当指导和协调有关教育机构与医疗机构建立合作机制，为接受十五年免费教育的残疾儿童少年，提供有针对性的教育与康复服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd04728146cd_21 : Rule :=
  ⟨"教育、卫生计生等部门和残疾人联合会", "本分句依上下文确定的适用主体", "", "指导和协调有关教育机构与医疗机构建立合作机制，为接受十五年免费教育的残疾儿童少年，提供有针对性的教育与康复服务", .duty⟩
theorem rule_cd04728146cd_21 (e : Evidence) :
    review check_cd04728146cd_21 e = outcome check_cd04728146cd_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd04728146cd_21.context = .yes ∧ e.party check_cd04728146cd_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd04728146cd_21.action = .yes ∧ qualification check_cd04728146cd_21 e = .yes :=
  review_iff check_cd04728146cd_21 e
example : tests check_cd04728146cd_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第九条（节选）　市、县级市、区人民政府应当成立消防安全委员会，负责指导本地区消防工作，研究和协调解决消防工作重大问题，督促落实消防工作职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93335003cc38_9 : Rule :=
  ⟨"市、县级市、区人民政府", "市、县级市、区人民政府", "", "成立消防安全委员会，负责指导本地区消防工作，研究和协调解决消防工作重大问题，督促落实消防工作职责", .duty⟩
theorem rule_93335003cc38_9 (e : Evidence) :
    review check_93335003cc38_9 e = outcome check_93335003cc38_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_93335003cc38_9.context = .yes ∧ e.party check_93335003cc38_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93335003cc38_9.action = .yes ∧ qualification check_93335003cc38_9 e = .yes :=
  review_iff check_93335003cc38_9 e
example : tests check_93335003cc38_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第三十六条（节选）　租赁厂房、仓库的出租人、承租人应当以书面形式明确各方的消防安全责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93335003cc38_36 : Rule :=
  ⟨"租赁厂房、仓库的出租人、承租人", "本分句依上下文确定的适用主体", "", "以书面形式明确各方的消防安全责任", .duty⟩
theorem rule_93335003cc38_36 (e : Evidence) :
    review check_93335003cc38_36 e = outcome check_93335003cc38_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_93335003cc38_36.context = .yes ∧ e.party check_93335003cc38_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93335003cc38_36.action = .yes ∧ qualification check_93335003cc38_36 e = .yes :=
  review_iff check_93335003cc38_36 e
example : tests check_93335003cc38_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第三十八条（节选）　提供数字消防技术服务或者利用数字消防技术开展消防安全管理的单位，应当按照法律、法规和合同约定，向消防救援机构提供消防安全管理信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_93335003cc38_38 : Rule :=
  ⟨"提供数字消防技术服务或者利用数字消防技术开展消防安全管理的单位，", "本分句依上下文确定的适用主体", "", "按照法律、法规和合同约定，向消防救援机构提供消防安全管理信息", .duty⟩
theorem rule_93335003cc38_38 (e : Evidence) :
    review check_93335003cc38_38 e = outcome check_93335003cc38_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_93335003cc38_38.context = .yes ∧ e.party check_93335003cc38_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93335003cc38_38.action = .yes ∧ qualification check_93335003cc38_38 e = .yes :=
  review_iff check_93335003cc38_38 e
example : tests check_93335003cc38_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第二十三条（节选）　贡湖湾、梅梁湾以及长江干流无锡段等生态系统典型、生物多样性丰富的湿地，或者具有其他特殊保护价值的湿地，可以申请设立湿地自然保护区。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_11af47361a40_23 : Rule :=
  ⟨"贡湖湾、梅梁湾以及长江干流无锡段等生态系统典型、生物多样性丰富的湿地，或者具有其他特殊保护价值的湿地，", "本分句依上下文确定的适用主体", "", "申请设立湿地自然保护区", .choice⟩
theorem rule_11af47361a40_23 (e : Evidence) :
    review check_11af47361a40_23 e = outcome check_11af47361a40_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_11af47361a40_23.context = .yes ∧ e.party check_11af47361a40_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11af47361a40_23.action = .yes ∧ qualification check_11af47361a40_23 e = .yes :=
  review_iff check_11af47361a40_23 e
example : tests check_11af47361a40_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第二十六条（节选）　用户应当对符合安全用气条件作出承诺。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4034f05c8b82_26 : Rule :=
  ⟨"用户", "本分句依上下文确定的适用主体", "", "对符合安全用气条件作出承诺", .duty⟩
theorem rule_4034f05c8b82_26 (e : Evidence) :
    review check_4034f05c8b82_26 e = outcome check_4034f05c8b82_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_4034f05c8b82_26.context = .yes ∧ e.party check_4034f05c8b82_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4034f05c8b82_26.action = .yes ∧ qualification check_4034f05c8b82_26 e = .yes :=
  review_iff check_4034f05c8b82_26 e
example : tests check_4034f05c8b82_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第三十五条（节选）　用户应当配合管道燃气经营企业开展户内燃气计量表等燃气设施的维护、更新工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4034f05c8b82_35 : Rule :=
  ⟨"用户", "本分句依上下文确定的适用主体", "", "配合管道燃气经营企业开展户内燃气计量表等燃气设施的维护、更新工作", .duty⟩
theorem rule_4034f05c8b82_35 (e : Evidence) :
    review check_4034f05c8b82_35 e = outcome check_4034f05c8b82_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_4034f05c8b82_35.context = .yes ∧ e.party check_4034f05c8b82_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4034f05c8b82_35.action = .yes ∧ qualification check_4034f05c8b82_35 e = .yes :=
  review_iff check_4034f05c8b82_35 e
example : tests check_4034f05c8b82_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第十五条（节选）　工会、共青团、妇联、科协、红十字会等应当积极参与、推动献血宣传工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dd445fd9ce9_15 : Rule :=
  ⟨"工会、共青团、妇联、科协、红十字会等", "本分句依上下文确定的适用主体", "", "积极参与、推动献血宣传工作", .duty⟩
theorem rule_9dd445fd9ce9_15 (e : Evidence) :
    review check_9dd445fd9ce9_15 e = outcome check_9dd445fd9ce9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd445fd9ce9_15.context = .yes ∧ e.party check_9dd445fd9ce9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd445fd9ce9_15.action = .yes ∧ qualification check_9dd445fd9ce9_15 e = .yes :=
  review_iff check_9dd445fd9ce9_15 e
example : tests check_9dd445fd9ce9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第二十条（节选）　血站应当按照国家规定的献血者健康检查要求，对献血者免费进行健康检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dd445fd9ce9_20 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "按照国家规定的献血者健康检查要求，对献血者免费进行健康检查", .duty⟩
theorem rule_9dd445fd9ce9_20 (e : Evidence) :
    review check_9dd445fd9ce9_20 e = outcome check_9dd445fd9ce9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd445fd9ce9_20.context = .yes ∧ e.party check_9dd445fd9ce9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd445fd9ce9_20.action = .yes ∧ qualification check_9dd445fd9ce9_20 e = .yes :=
  review_iff check_9dd445fd9ce9_20 e
example : tests check_9dd445fd9ce9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第二十六条（节选）　血站应当对献血者信息依法予以保密；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dd445fd9ce9_26 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "对献血者信息依法予以保密", .duty⟩
theorem rule_9dd445fd9ce9_26 (e : Evidence) :
    review check_9dd445fd9ce9_26 e = outcome check_9dd445fd9ce9_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd445fd9ce9_26.context = .yes ∧ e.party check_9dd445fd9ce9_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd445fd9ce9_26.action = .yes ∧ qualification check_9dd445fd9ce9_26 e = .yes :=
  review_iff check_9dd445fd9ce9_26 e
example : tests check_9dd445fd9ce9_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第三十六条（节选）　血站应当为献血者购买人身意外伤害无记名保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dd445fd9ce9_36 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "为献血者购买人身意外伤害无记名保险", .duty⟩
theorem rule_9dd445fd9ce9_36 (e : Evidence) :
    review check_9dd445fd9ce9_36 e = outcome check_9dd445fd9ce9_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd445fd9ce9_36.context = .yes ∧ e.party check_9dd445fd9ce9_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd445fd9ce9_36.action = .yes ∧ qualification check_9dd445fd9ce9_36 e = .yes :=
  review_iff check_9dd445fd9ce9_36 e
example : tests check_9dd445fd9ce9_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第三十条（节选）　任何单位和个人有权劝阻；
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_899c1a097606_30 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "劝阻", .right⟩
theorem rule_899c1a097606_30 (e : Evidence) :
    review check_899c1a097606_30 e = outcome check_899c1a097606_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_899c1a097606_30.context = .yes ∧ e.party check_899c1a097606_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_899c1a097606_30.action = .yes ∧ qualification check_899c1a097606_30 e = .yes :=
  review_iff check_899c1a097606_30 e
example : tests check_899c1a097606_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第五十二条（节选）　发生电梯事故、存在事故隐患未及时消除或者存在其他安全管理问题的，市场监督管理部门可以约谈有关单位主要负责人，要求其落实电梯安全责任。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_899c1a097606_52 : Rule :=
  ⟨"发生电梯事故、存在事故隐患未及时消除或者存在其他安全管理问题的", "市场监督管理部门", "", "约谈有关单位主要负责人，要求其落实电梯安全责任", .choice⟩
theorem rule_899c1a097606_52 (e : Evidence) :
    review check_899c1a097606_52 e = outcome check_899c1a097606_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_899c1a097606_52.context = .yes ∧ e.party check_899c1a097606_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_899c1a097606_52.action = .yes ∧ qualification check_899c1a097606_52 e = .yes :=
  review_iff check_899c1a097606_52 e
example : tests check_899c1a097606_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第二条（节选）　在本市行政区域内举办的社会医疗机构，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae5cdf40cfd9_2 : Rule :=
  ⟨"在本市行政区域内举办的社会医疗机构，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_ae5cdf40cfd9_2 (e : Evidence) :
    review check_ae5cdf40cfd9_2 e = outcome check_ae5cdf40cfd9_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae5cdf40cfd9_2.context = .yes ∧ e.party check_ae5cdf40cfd9_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae5cdf40cfd9_2.action = .yes ∧ qualification check_ae5cdf40cfd9_2 e = .yes :=
  review_iff check_ae5cdf40cfd9_2 e
example : tests check_ae5cdf40cfd9_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第五条（节选）　各级人民政府和社会各界应当支持社会医疗机构的发展，鼓励多种形式兴办社会医疗机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae5cdf40cfd9_5 : Rule :=
  ⟨"各级人民政府和社会各界", "本分句依上下文确定的适用主体", "", "支持社会医疗机构的发展，鼓励多种形式兴办社会医疗机构", .duty⟩
theorem rule_ae5cdf40cfd9_5 (e : Evidence) :
    review check_ae5cdf40cfd9_5 e = outcome check_ae5cdf40cfd9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae5cdf40cfd9_5.context = .yes ∧ e.party check_ae5cdf40cfd9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae5cdf40cfd9_5.action = .yes ∧ qualification check_ae5cdf40cfd9_5 e = .yes :=
  review_iff check_ae5cdf40cfd9_5 e
example : tests check_ae5cdf40cfd9_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第十三条（节选）　社会医疗机构对接诊的生命垂危的病人应当立即抢救，执行首诊负责制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae5cdf40cfd9_13 : Rule :=
  ⟨"社会医疗机构对接诊的生命垂危的病人", "本分句依上下文确定的适用主体", "立即", "抢救，执行首诊负责制", .duty⟩
theorem rule_ae5cdf40cfd9_13 (e : Evidence) :
    review check_ae5cdf40cfd9_13 e = outcome check_ae5cdf40cfd9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae5cdf40cfd9_13.context = .yes ∧ e.party check_ae5cdf40cfd9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae5cdf40cfd9_13.action = .yes ∧ qualification check_ae5cdf40cfd9_13 e = .yes :=
  review_iff check_ae5cdf40cfd9_13 e
example : tests check_ae5cdf40cfd9_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第十条（节选）　镇人民政府（街道办事处）应当对风险隐患组织排查，发现异常情况采取必要处置措施，并按照法律、法规和国家有关规定以及相关应急预案的要求，履行报告职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db966d46a0bc_10 : Rule :=
  ⟨"镇人民政府（街道办事处）", "本分句依上下文确定的适用主体", "", "对风险隐患组织排查，发现异常情况采取必要处置措施，并按照法律、法规和国家有关规定以及相关应急预案的要求，履行报告职责", .duty⟩
theorem rule_db966d46a0bc_10 (e : Evidence) :
    review check_db966d46a0bc_10 e = outcome check_db966d46a0bc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_db966d46a0bc_10.context = .yes ∧ e.party check_db966d46a0bc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db966d46a0bc_10.action = .yes ∧ qualification check_db966d46a0bc_10 e = .yes :=
  review_iff check_db966d46a0bc_10 e
example : tests check_db966d46a0bc_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第十六条（节选）　工业和信息化、公安、交通运输等部门应当根据各自职责，履行监督管理责任，加强配合协作，做好物流安全管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db966d46a0bc_16 : Rule :=
  ⟨"工业和信息化、公安、交通运输等部门", "工业和信息化、公安、交通运输等部门", "", "根据各自职责，履行监督管理责任，加强配合协作，做好物流安全管理工作", .duty⟩
theorem rule_db966d46a0bc_16 (e : Evidence) :
    review check_db966d46a0bc_16 e = outcome check_db966d46a0bc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_db966d46a0bc_16.context = .yes ∧ e.party check_db966d46a0bc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db966d46a0bc_16.action = .yes ∧ qualification check_db966d46a0bc_16 e = .yes :=
  review_iff check_db966d46a0bc_16 e
example : tests check_db966d46a0bc_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第二十九条（节选）　监察委员会、人民法院、人民检察院、公安机关等应当常态化开展扫黑除恶工作，健全涉黑涉恶案件和线索分析研判制度，严格核查群众举报的涉黑涉恶线索，完善涉黑涉恶案件和线索双向移送机制，依法打击涉黑涉恶违法犯罪行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db966d46a0bc_29 : Rule :=
  ⟨"监察委员会、人民法院、人民检察院、公安机关等", "本分句依上下文确定的适用主体", "", "常态化开展扫黑除恶工作，健全涉黑涉恶案件和线索分析研判制度，严格核查群众举报的涉黑涉恶线索，完善涉黑涉恶案件和线索双向移送机制，依法打击涉黑涉恶违法犯罪行为", .duty⟩
theorem rule_db966d46a0bc_29 (e : Evidence) :
    review check_db966d46a0bc_29 e = outcome check_db966d46a0bc_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_db966d46a0bc_29.context = .yes ∧ e.party check_db966d46a0bc_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db966d46a0bc_29.action = .yes ∧ qualification check_db966d46a0bc_29 e = .yes :=
  review_iff check_db966d46a0bc_29 e
example : tests check_db966d46a0bc_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五条（节选）　市、县级市、区人民政府应当落实“一带一路”倡议，实施“一带一路”科技创新行动计划，推动建立面向全球的科技创新国际合作体系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89eadd110cc4_5 : Rule :=
  ⟨"市、县级市、区人民政府", "市、县级市、区人民政府", "", "落实“一带一路”倡议，实施“一带一路”科技创新行动计划，推动建立面向全球的科技创新国际合作体系", .duty⟩
theorem rule_89eadd110cc4_5 (e : Evidence) :
    review check_89eadd110cc4_5 e = outcome check_89eadd110cc4_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eadd110cc4_5.context = .yes ∧ e.party check_89eadd110cc4_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eadd110cc4_5.action = .yes ∧ qualification check_89eadd110cc4_5 e = .yes :=
  review_iff check_89eadd110cc4_5 e
example : tests check_89eadd110cc4_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第十一条（节选）　市、县级市、区人民政府应当重点围绕物联网、集成电路、生物医药、新材料等战略性新兴产业和高端装备制造、纺织服装等优势支柱产业及化合物半导体、量子技术、深海极地、氢能等未来产业，完善以企业为主体、市场为导向、产学研深度融合的技术创新体系，形成研究开发、应用推广、产业发展贯通融合的技术创新生态。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89eadd110cc4_11 : Rule :=
  ⟨"市、县级市、区人民政府", "市、县级市、区人民政府", "", "重点围绕物联网、集成电路、生物医药、新材料等战略性新兴产业和高端装备制造、纺织服装等优势支柱产业及化合物半导体、量子技术、深海极地、氢能等未来产业，完善以企业为主体、市场为导向、产学研深度融合的技术创新体系，形成研究开发、应用推广、产业发展贯通融合的技术创新生态", .duty⟩
theorem rule_89eadd110cc4_11 (e : Evidence) :
    review check_89eadd110cc4_11 e = outcome check_89eadd110cc4_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_89eadd110cc4_11.context = .yes ∧ e.party check_89eadd110cc4_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89eadd110cc4_11.action = .yes ∧ qualification check_89eadd110cc4_11 e = .yes :=
  review_iff check_89eadd110cc4_11 e
example : tests check_89eadd110cc4_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第十六条（节选）　卫生健康、民政等部门应当组织和指导社会组织、社会工作者等为空巢、丧偶、计划生育特殊家庭，孕产期和遭受意外伤害妇女，流动儿童、孤儿，残疾人及其家庭成员，严重精神障碍患者的家庭成员等提供心理健康服务，为失能、失智、高龄独居老年人提供日常关怀和心理支持服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e19c0cc1029a_16 : Rule :=
  ⟨"卫生健康、民政等部门", "卫生健康、民政等部门", "", "组织和指导社会组织、社会工作者等为空巢、丧偶、计划生育特殊家庭，孕产期和遭受意外伤害妇女，流动儿童、孤儿，残疾人及其家庭成员，严重精神障碍患者的家庭成员等提供心理健康服务，为失能、失智、高龄独居老年人提供日常关怀和心理支持服务", .duty⟩
theorem rule_e19c0cc1029a_16 (e : Evidence) :
    review check_e19c0cc1029a_16 e = outcome check_e19c0cc1029a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e19c0cc1029a_16.context = .yes ∧ e.party check_e19c0cc1029a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e19c0cc1029a_16.action = .yes ∧ qualification check_e19c0cc1029a_16 e = .yes :=
  review_iff check_e19c0cc1029a_16 e
example : tests check_e19c0cc1029a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第四十条（节选）　无民事行为能力或者限制民事行为能力的精神障碍患者给他人造成严重人身伤害，其本人以及监护人确实无力承担赔偿责任的，受害人可以向市、县级市、区人民政府有关部门申请救助。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e19c0cc1029a_40 : Rule :=
  ⟨"无民事行为能力或者限制民事行为能力的精神障碍患者给他人造成严重人身伤害，其本人以及监护人确实无力承担赔偿责任的，受害人", "本分句依上下文确定的适用主体", "", "向市、县级市、区人民政府有关部门申请救助", .choice⟩
theorem rule_e19c0cc1029a_40 (e : Evidence) :
    review check_e19c0cc1029a_40 e = outcome check_e19c0cc1029a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_e19c0cc1029a_40.context = .yes ∧ e.party check_e19c0cc1029a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e19c0cc1029a_40.action = .yes ∧ qualification check_e19c0cc1029a_40 e = .yes :=
  review_iff check_e19c0cc1029a_40 e
example : tests check_e19c0cc1029a_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第十七条（节选）　蔬菜生产记录应当保存两年。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94962c93f18d_17 : Rule :=
  ⟨"蔬菜生产记录", "蔬菜生产记录", "", "保存两年", .duty⟩
theorem rule_94962c93f18d_17 (e : Evidence) :
    review check_94962c93f18d_17 e = outcome check_94962c93f18d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_94962c93f18d_17.context = .yes ∧ e.party check_94962c93f18d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94962c93f18d_17.action = .yes ∧ qualification check_94962c93f18d_17 e = .yes :=
  review_iff check_94962c93f18d_17 e
example : tests check_94962c93f18d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第四条（节选）　预防职务犯罪应当从源头上抓起，立足教育，健全制度，严格管理，加强监督，对国家工作人员不依法履行职责和不廉洁的行为进行预防和矫治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5aa3f0165e47_4 : Rule :=
  ⟨"预防职务犯罪", "本分句依上下文确定的适用主体", "", "从源头上抓起，立足教育，健全制度，严格管理，加强监督，对国家工作人员不依法履行职责和不廉洁的行为进行预防和矫治", .duty⟩
theorem rule_5aa3f0165e47_4 (e : Evidence) :
    review check_5aa3f0165e47_4 e = outcome check_5aa3f0165e47_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5aa3f0165e47_4.context = .yes ∧ e.party check_5aa3f0165e47_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5aa3f0165e47_4.action = .yes ∧ qualification check_5aa3f0165e47_4 e = .yes :=
  review_iff check_5aa3f0165e47_4 e
example : tests check_5aa3f0165e47_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
