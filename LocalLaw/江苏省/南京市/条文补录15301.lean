import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第二十一条（节选）　中小学、幼儿园周边五十米范围内，不得新建架空高压输电线、高压电缆、高压变电站等设施。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b08650ee011_21 : Rule :=
  ⟨"中小学、幼儿园周边五十米范围内，", "本分句依上下文确定的适用主体", "", "新建架空高压输电线、高压电缆、高压变电站等设施", .ban⟩
theorem rule_2b08650ee011_21 (e : Evidence) :
    review check_2b08650ee011_21 e = outcome check_2b08650ee011_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b08650ee011_21.context = .yes ∧ e.party check_2b08650ee011_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b08650ee011_21.action = .yes ∧ qualification check_2b08650ee011_21 e = .yes :=
  review_iff check_2b08650ee011_21 e
example : tests check_2b08650ee011_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第九条（节选）　市、区人民政府和江北新区管理机构应当将中医医疗机构建设纳入区域卫生健康发展规划和医疗机构设置规划并优先发展，统筹中医医疗机构布局，扶持有中医药特色和优势的医疗机构发展，建设分工明确、功能互补的中医药服务体系，提供覆盖全民和全生命周期的中医药服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afaf7c9fd468_9 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "", "将中医医疗机构建设纳入区域卫生健康发展规划和医疗机构设置规划并优先发展，统筹中医医疗机构布局，扶持有中医药特色和优势的医疗机构发展，建设分工明确、功能互补的中医药服务体系，提供覆盖全民和全生命周期的中医药服务", .duty⟩
theorem rule_afaf7c9fd468_9 (e : Evidence) :
    review check_afaf7c9fd468_9 e = outcome check_afaf7c9fd468_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_afaf7c9fd468_9.context = .yes ∧ e.party check_afaf7c9fd468_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afaf7c9fd468_9.action = .yes ∧ qualification check_afaf7c9fd468_9 e = .yes :=
  review_iff check_afaf7c9fd468_9 e
example : tests check_afaf7c9fd468_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第十条（节选）　中医医疗机构配备医务人员应当以中医药专业技术人员为主，主要提供中医药服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afaf7c9fd468_10 : Rule :=
  ⟨"中医医疗机构配备医务人员", "中医医疗机构配备医务人员", "", "以中医药专业技术人员为主，主要提供中医药服务", .duty⟩
theorem rule_afaf7c9fd468_10 (e : Evidence) :
    review check_afaf7c9fd468_10 e = outcome check_afaf7c9fd468_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_afaf7c9fd468_10.context = .yes ∧ e.party check_afaf7c9fd468_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afaf7c9fd468_10.action = .yes ∧ qualification check_afaf7c9fd468_10 e = .yes :=
  review_iff check_afaf7c9fd468_10 e
example : tests check_afaf7c9fd468_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第二十三条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当组织或者支持开展多层次中医药国内外交流与合作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afaf7c9fd468_23 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构及其有关部门", "市、区人民政府和江北新区管理机构及其有关部门", "", "组织或者支持开展多层次中医药国内外交流与合作", .duty⟩
theorem rule_afaf7c9fd468_23 (e : Evidence) :
    review check_afaf7c9fd468_23 e = outcome check_afaf7c9fd468_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_afaf7c9fd468_23.context = .yes ∧ e.party check_afaf7c9fd468_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afaf7c9fd468_23.action = .yes ∧ qualification check_afaf7c9fd468_23 e = .yes :=
  review_iff check_afaf7c9fd468_23 e
example : tests check_afaf7c9fd468_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第二十六条（节选）　市、区人民政府和江北新区管理机构应当依托生物医药健康产业平台、高等学校、科研机构等，收集筛选、推广开发中药验方以及中药制品，促进传统中药的二次开发。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afaf7c9fd468_26 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "", "依托生物医药健康产业平台、高等学校、科研机构等，收集筛选、推广开发中药验方以及中药制品，促进传统中药的二次开发", .duty⟩
theorem rule_afaf7c9fd468_26 (e : Evidence) :
    review check_afaf7c9fd468_26 e = outcome check_afaf7c9fd468_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_afaf7c9fd468_26.context = .yes ∧ e.party check_afaf7c9fd468_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afaf7c9fd468_26.action = .yes ∧ qualification check_afaf7c9fd468_26 e = .yes :=
  review_iff check_afaf7c9fd468_26 e
example : tests check_afaf7c9fd468_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第二十八条（节选）　医疗机构可以为患者提供中药饮片代煎服务，或者委托具有相应条件的单位提供代煎服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afaf7c9fd468_28 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "为患者提供中药饮片代煎服务，或者委托具有相应条件的单位提供代煎服务", .choice⟩
theorem rule_afaf7c9fd468_28 (e : Evidence) :
    review check_afaf7c9fd468_28 e = outcome check_afaf7c9fd468_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_afaf7c9fd468_28.context = .yes ∧ e.party check_afaf7c9fd468_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afaf7c9fd468_28.action = .yes ∧ qualification check_afaf7c9fd468_28 e = .yes :=
  review_iff check_afaf7c9fd468_28 e
example : tests check_afaf7c9fd468_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第四十一条（节选）　市场监督管理行政主管部门应当会同卫生健康等有关行政主管部门，加强对中医养生保健机构的监督管理，依法查处养生保健服务中的虚假宣传和欺诈行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_afaf7c9fd468_41 : Rule :=
  ⟨"市场监督管理行政主管部门", "市场监督管理行政主管部门", "", "会同卫生健康等有关行政主管部门，加强对中医养生保健机构的监督管理，依法查处养生保健服务中的虚假宣传和欺诈行为", .duty⟩
theorem rule_afaf7c9fd468_41 (e : Evidence) :
    review check_afaf7c9fd468_41 e = outcome check_afaf7c9fd468_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_afaf7c9fd468_41.context = .yes ∧ e.party check_afaf7c9fd468_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afaf7c9fd468_41.action = .yes ∧ qualification check_afaf7c9fd468_41 e = .yes :=
  review_iff check_afaf7c9fd468_41 e
example : tests check_afaf7c9fd468_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第十九条（节选）　犬只病死或者死因不明的，养犬人应当立即向当地畜牧兽医主管部门或者公安部门报告，并在其监督下进行无害化处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7856588b0f28_19 : Rule :=
  ⟨"犬只病死或者死因不明的，养犬人", "本分句依上下文确定的适用主体", "立即", "向当地畜牧兽医主管部门或者公安部门报告，并在其监督下进行无害化处理", .duty⟩
theorem rule_7856588b0f28_19 (e : Evidence) :
    review check_7856588b0f28_19 e = outcome check_7856588b0f28_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7856588b0f28_19.context = .yes ∧ e.party check_7856588b0f28_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7856588b0f28_19.action = .yes ∧ qualification check_7856588b0f28_19 e = .yes :=
  review_iff check_7856588b0f28_19 e
example : tests check_7856588b0f28_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第三十八条（节选）　有关部门应当依照法定程序实施监督检查，将监督检查的情况和处理结果予以记录、归档。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7856588b0f28_38 : Rule :=
  ⟨"有关部门", "有关部门", "", "依照法定程序实施监督检查，将监督检查的情况和处理结果予以记录、归档", .duty⟩
theorem rule_7856588b0f28_38 (e : Evidence) :
    review check_7856588b0f28_38 e = outcome check_7856588b0f28_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7856588b0f28_38.context = .yes ∧ e.party check_7856588b0f28_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7856588b0f28_38.action = .yes ∧ qualification check_7856588b0f28_38 e = .yes :=
  review_iff check_7856588b0f28_38 e
example : tests check_7856588b0f28_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第三十九条（节选）　卫生健康行政主管部门应当会同民政行政主管部门整合医疗、康复护理和养老资源，引导和支持医疗机构与养老服务组织建立医养联合体，在医疗和照护服务、医养学科研究、人才培养等方面开展交流合作，建立多点执业绿色通道，支持符合条件的执业医师和注册护士到养老机构设立的医疗机构执业，为老年人提供住院治疗、康复护理、生活照料、心理健康干预以及临终关怀等服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bec7f38206cb_39 : Rule :=
  ⟨"卫生健康行政主管部门", "卫生健康行政主管部门", "", "会同民政行政主管部门整合医疗、康复护理和养老资源，引导和支持医疗机构与养老服务组织建立医养联合体，在医疗和照护服务、医养学科研究、人才培养等方面开展交流合作，建立多点执业绿色通道，支持符合条件的执业医师和注册护士到养老机构设立的医疗机构执业，为老年人提供住院治疗、康复护理、生活照料、心理健康干预以及临终关怀等服务", .duty⟩
theorem rule_bec7f38206cb_39 (e : Evidence) :
    review check_bec7f38206cb_39 e = outcome check_bec7f38206cb_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_bec7f38206cb_39.context = .yes ∧ e.party check_bec7f38206cb_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bec7f38206cb_39.action = .yes ∧ qualification check_bec7f38206cb_39 e = .yes :=
  review_iff check_bec7f38206cb_39 e
example : tests check_bec7f38206cb_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第十条（节选）　新建、改建、扩建村道，应当设置指路标志，在危险路段设置警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7603b28a18e_10 : Rule :=
  ⟨"新建、改建、扩建村道，", "本分句依上下文确定的适用主体", "", "设置指路标志，在危险路段设置警示标志", .duty⟩
theorem rule_a7603b28a18e_10 (e : Evidence) :
    review check_a7603b28a18e_10 e = outcome check_a7603b28a18e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7603b28a18e_10.context = .yes ∧ e.party check_a7603b28a18e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7603b28a18e_10.action = .yes ∧ qualification check_a7603b28a18e_10 e = .yes :=
  review_iff check_a7603b28a18e_10 e
example : tests check_a7603b28a18e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第七条（节选）　华侨在本市办理金融、教育、医疗、交通、电信、社会保险、财产登记、投资创业、税收、住宿登记、机动车驾驶证申领等事务时，所持有的中华人民共和国护照为其有效身份证明，有关部门和单位应当认可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e1b99f27bb0_7 : Rule :=
  ⟨"华侨在本市办理金融、教育、医疗、交通、电信、社会保险、财产登记、投资创业、税收、住宿登记、机动车驾驶证申领等事务时，所持有的中华人民共和国护照为其有效身份证明", "有关部门和单位", "", "认可", .duty⟩
theorem rule_1e1b99f27bb0_7 (e : Evidence) :
    review check_1e1b99f27bb0_7 e = outcome check_1e1b99f27bb0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e1b99f27bb0_7.context = .yes ∧ e.party check_1e1b99f27bb0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e1b99f27bb0_7.action = .yes ∧ qualification check_1e1b99f27bb0_7 e = .yes :=
  review_iff check_1e1b99f27bb0_7 e
example : tests check_1e1b99f27bb0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第三十六条（节选）　其他有关行政主管部门应当根据各自职责，对市场实施监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6b0c94a089c5_36 : Rule :=
  ⟨"其他有关行政主管部门", "其他有关行政主管部门", "", "根据各自职责，对市场实施监督管理", .duty⟩
theorem rule_6b0c94a089c5_36 (e : Evidence) :
    review check_6b0c94a089c5_36 e = outcome check_6b0c94a089c5_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b0c94a089c5_36.context = .yes ∧ e.party check_6b0c94a089c5_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b0c94a089c5_36.action = .yes ∧ qualification check_6b0c94a089c5_36 e = .yes :=
  review_iff check_6b0c94a089c5_36 e
example : tests check_6b0c94a089c5_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第五十一条（节选）　生态环境行政主管部门应当将有关信息与应急管理等有关行政主管部门共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_121b064c85d5_51 : Rule :=
  ⟨"生态环境行政主管部门", "生态环境行政主管部门", "", "将有关信息与应急管理等有关行政主管部门共享", .duty⟩
theorem rule_121b064c85d5_51 (e : Evidence) :
    review check_121b064c85d5_51 e = outcome check_121b064c85d5_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_121b064c85d5_51.context = .yes ∧ e.party check_121b064c85d5_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_121b064c85d5_51.action = .yes ∧ qualification check_121b064c85d5_51 e = .yes :=
  review_iff check_121b064c85d5_51 e
example : tests check_121b064c85d5_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第五十四条（节选）　医疗废物应当依法实行集中无害化处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_121b064c85d5_54 : Rule :=
  ⟨"医疗废物", "本分句依上下文确定的适用主体", "依法", "实行集中无害化处置", .duty⟩
theorem rule_121b064c85d5_54 (e : Evidence) :
    review check_121b064c85d5_54 e = outcome check_121b064c85d5_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_121b064c85d5_54.context = .yes ∧ e.party check_121b064c85d5_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_121b064c85d5_54.action = .yes ∧ qualification check_121b064c85d5_54 e = .yes :=
  review_iff check_121b064c85d5_54 e
example : tests check_121b064c85d5_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第三十七条（节选）　侵华日军南京大屠杀遇难同胞纪念馆作为全国爱国主义教育示范基地，应当为本市学校国家公祭主题教育师资培训、教育实践等活动提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b818cb4a569f_37 : Rule :=
  ⟨"侵华日军南京大屠杀遇难同胞纪念馆作为全国爱国主义教育示范基地，", "本分句依上下文确定的适用主体", "", "为本市学校国家公祭主题教育师资培训、教育实践等活动提供便利", .duty⟩
theorem rule_b818cb4a569f_37 (e : Evidence) :
    review check_b818cb4a569f_37 e = outcome check_b818cb4a569f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b818cb4a569f_37.context = .yes ∧ e.party check_b818cb4a569f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b818cb4a569f_37.action = .yes ∧ qualification check_b818cb4a569f_37 e = .yes :=
  review_iff check_b818cb4a569f_37 e
example : tests check_b818cb4a569f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第三十九条（节选）　广播电台、电视台、报刊出版单位、互联网信息服务提供者，应当通过播放或者刊登南京大屠杀历史题材作品、发布公益广告、开设专栏等方式，宣传南京大屠杀史实，弘扬爱国主义精神，培育和践行社会主义核心价值观。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b818cb4a569f_39 : Rule :=
  ⟨"广播电台、电视台、报刊出版单位、互联网信息服务提供者，", "本分句依上下文确定的适用主体", "", "通过播放或者刊登南京大屠杀历史题材作品、发布公益广告、开设专栏等方式，宣传南京大屠杀史实，弘扬爱国主义精神，培育和践行社会主义核心价值观", .duty⟩
theorem rule_b818cb4a569f_39 (e : Evidence) :
    review check_b818cb4a569f_39 e = outcome check_b818cb4a569f_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b818cb4a569f_39.context = .yes ∧ e.party check_b818cb4a569f_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b818cb4a569f_39.action = .yes ∧ qualification check_b818cb4a569f_39 e = .yes :=
  review_iff check_b818cb4a569f_39 e
example : tests check_b818cb4a569f_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第十七条（节选）　公安、生态环境、交通运输、水务、城市管理、文化和旅游、卫生健康、应急管理、市场监督管理、气象、消防等部门和机构，应当围绕日常管理、应急管理等需求强化应用场景建设，并将工作体制、机制、系统与“一网统管”平台衔接。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b209d5eb9e30_17 : Rule :=
  ⟨"公安、生态环境、交通运输、水务、城市管理、文化和旅游、卫生健康、应急管理、市场监督管理、气象、消防等部门和机构，", "本分句依上下文确定的适用主体", "", "围绕日常管理、应急管理等需求强化应用场景建设，并将工作体制、机制、系统与“一网统管”平台衔接", .duty⟩
theorem rule_b209d5eb9e30_17 (e : Evidence) :
    review check_b209d5eb9e30_17 e = outcome check_b209d5eb9e30_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b209d5eb9e30_17.context = .yes ∧ e.party check_b209d5eb9e30_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b209d5eb9e30_17.action = .yes ∧ qualification check_b209d5eb9e30_17 e = .yes :=
  review_iff check_b209d5eb9e30_17 e
example : tests check_b209d5eb9e30_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第十四条（节选）　临时占用城市道路设施期满，占用单位和个人应当在占用期内清理现场，报请城市道路设施行政主管部门和公安交通管理部门进行验收，缴销城市道路占用执照。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb4c8abab332_14 : Rule :=
  ⟨"临时占用城市道路设施期满", "占用单位和个人", "", "在占用期内清理现场，报请城市道路设施行政主管部门和公安交通管理部门进行验收，缴销城市道路占用执照", .duty⟩
theorem rule_bb4c8abab332_14 (e : Evidence) :
    review check_bb4c8abab332_14 e = outcome check_bb4c8abab332_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb4c8abab332_14.context = .yes ∧ e.party check_bb4c8abab332_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb4c8abab332_14.action = .yes ∧ qualification check_bb4c8abab332_14 e = .yes :=
  review_iff check_bb4c8abab332_14 e
example : tests check_bb4c8abab332_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第二十一条（节选）　挖掘工程竣工后，应当同时清理现场，报请城市道路设施行政主管部门和公安交通管理部门进行验收，缴销城市道路挖掘执照。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb4c8abab332_21 : Rule :=
  ⟨"挖掘工程竣工后，", "本分句依上下文确定的适用主体", "", "同时清理现场，报请城市道路设施行政主管部门和公安交通管理部门进行验收，缴销城市道路挖掘执照", .duty⟩
theorem rule_bb4c8abab332_21 (e : Evidence) :
    review check_bb4c8abab332_21 e = outcome check_bb4c8abab332_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb4c8abab332_21.context = .yes ∧ e.party check_bb4c8abab332_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb4c8abab332_21.action = .yes ∧ qualification check_bb4c8abab332_21 e = .yes :=
  review_iff check_bb4c8abab332_21 e
example : tests check_bb4c8abab332_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二十一条（节选）　新建、改建、扩建机场、火车站、轨道交通换乘站、汽车客运站、高速公路服务区、港口、大型商场、医疗卫生机构和文化、旅游、体育等公共服务场所，应当按照规定配建母婴室、家庭卫生间，提高女性厕位配建比例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4f23f7b5c93_21 : Rule :=
  ⟨"新建、改建、扩建机场、火车站、轨道交通换乘站、汽车客运站、高速公路服务区、港口、大型商场、医疗卫生机构和文化、旅游、体育等公共服务场所，", "本分句依上下文确定的适用主体", "", "按照规定配建母婴室、家庭卫生间，提高女性厕位配建比例", .duty⟩
theorem rule_b4f23f7b5c93_21 (e : Evidence) :
    review check_b4f23f7b5c93_21 e = outcome check_b4f23f7b5c93_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4f23f7b5c93_21.context = .yes ∧ e.party check_b4f23f7b5c93_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4f23f7b5c93_21.action = .yes ∧ qualification check_b4f23f7b5c93_21 e = .yes :=
  review_iff check_b4f23f7b5c93_21 e
example : tests check_b4f23f7b5c93_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第二十七条（节选）　市、区人民政府和江北新区管理机构应当按照规定定期组织适龄妇女进行常见病普查和乳腺癌、宫颈癌筛查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4f23f7b5c93_27 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "", "按照规定定期组织适龄妇女进行常见病普查和乳腺癌、宫颈癌筛查", .duty⟩
theorem rule_b4f23f7b5c93_27 (e : Evidence) :
    review check_b4f23f7b5c93_27 e = outcome check_b4f23f7b5c93_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4f23f7b5c93_27.context = .yes ∧ e.party check_b4f23f7b5c93_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4f23f7b5c93_27.action = .yes ∧ qualification check_b4f23f7b5c93_27 e = .yes :=
  review_iff check_b4f23f7b5c93_27 e
example : tests check_b4f23f7b5c93_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三十七条（节选）　休息期间的工资不得低于当地最低工资标准的百分之八十。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4f23f7b5c93_37 : Rule :=
  ⟨"休息期间的工资", "本分句依上下文确定的适用主体", "", "低于当地最低工资标准的百分之八十", .ban⟩
theorem rule_b4f23f7b5c93_37 (e : Evidence) :
    review check_b4f23f7b5c93_37 e = outcome check_b4f23f7b5c93_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4f23f7b5c93_37.context = .yes ∧ e.party check_b4f23f7b5c93_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4f23f7b5c93_37.action = .yes ∧ qualification check_b4f23f7b5c93_37 e = .yes :=
  review_iff check_b4f23f7b5c93_37 e
example : tests check_b4f23f7b5c93_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四十七条（节选）　因离婚诉讼、人身安全保护令、人格权侵害禁令申请的需要，当事人本人或者其委托律师可以依照相关程序调取接警记录、处警记录、报警回执（受案登记表）等信息。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b4f23f7b5c93_47 : Rule :=
  ⟨"因离婚诉讼、人身安全保护令、人格权侵害禁令申请的需要，当事人本人或者其委托律师", "本分句依上下文确定的适用主体", "", "依照相关程序调取接警记录、处警记录、报警回执（受案登记表）等信息", .choice⟩
theorem rule_b4f23f7b5c93_47 (e : Evidence) :
    review check_b4f23f7b5c93_47 e = outcome check_b4f23f7b5c93_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4f23f7b5c93_47.context = .yes ∧ e.party check_b4f23f7b5c93_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4f23f7b5c93_47.action = .yes ∧ qualification check_b4f23f7b5c93_47 e = .yes :=
  review_iff check_b4f23f7b5c93_47 e
example : tests check_b4f23f7b5c93_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第十四条（节选）　矿山、金属冶炼以及危险物品的生产、储存、装卸的生产经营单位应当依法配备注册安全工程师从事安全生产管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ccc1caf355f_14 : Rule :=
  ⟨"矿山、金属冶炼以及危险物品的生产、储存、装卸的生产经营单位", "矿山、金属冶炼以及危险物品的生产、储存、装卸的生产经营单位", "依法", "配备注册安全工程师从事安全生产管理工作", .duty⟩
theorem rule_6ccc1caf355f_14 (e : Evidence) :
    review check_6ccc1caf355f_14 e = outcome check_6ccc1caf355f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_14.context = .yes ∧ e.party check_6ccc1caf355f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_14.action = .yes ∧ qualification check_6ccc1caf355f_14 e = .yes :=
  review_iff check_6ccc1caf355f_14 e
example : tests check_6ccc1caf355f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第十九条（节选）　生产经营单位应当按照规定，将本单位重大危险源和有关安全措施、应急措施报应急管理行政主管部门和有关部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ccc1caf355f_19 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "按照规定，将本单位重大危险源和有关安全措施、应急措施报应急管理行政主管部门和有关部门备案", .duty⟩
theorem rule_6ccc1caf355f_19 (e : Evidence) :
    review check_6ccc1caf355f_19 e = outcome check_6ccc1caf355f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_19.context = .yes ∧ e.party check_6ccc1caf355f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_19.action = .yes ∧ qualification check_6ccc1caf355f_19 e = .yes :=
  review_iff check_6ccc1caf355f_19 e
example : tests check_6ccc1caf355f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三十条（节选）　学校、科研院所、医疗卫生机构储存和使用危险物品，应当严格执行法律、法规和国家标准或者行业标准，制定危险物品安全管理制度，建立并落实安全管理责任体系，进行安全风险分级管控和隐患排查治理，及时将储存和使用危险物品的品名、数量、用途、安全管理措施等信息报送行业、领域安全生产主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ccc1caf355f_30 : Rule :=
  ⟨"学校、科研院所、医疗卫生机构储存和使用危险物品，", "本分句依上下文确定的适用主体", "", "严格执行法律、法规和国家标准或者行业标准，制定危险物品安全管理制度，建立并落实安全管理责任体系，进行安全风险分级管控和隐患排查治理，及时将储存和使用危险物品的品名、数量、用途、安全管理措施等信息报送行业、领域安全生产主管部门", .duty⟩
theorem rule_6ccc1caf355f_30 (e : Evidence) :
    review check_6ccc1caf355f_30 e = outcome check_6ccc1caf355f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_30.context = .yes ∧ e.party check_6ccc1caf355f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_30.action = .yes ∧ qualification check_6ccc1caf355f_30 e = .yes :=
  review_iff check_6ccc1caf355f_30 e
example : tests check_6ccc1caf355f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三十一条（节选）　涉及储存和使用危险物品的教学、科研项目，申报或者立项前应当进行项目安全风险评估，并落实安全保障措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ccc1caf355f_31 : Rule :=
  ⟨"涉及储存和使用危险物品的教学、科研项目，申报或者立项前", "本分句依上下文确定的适用主体", "", "进行项目安全风险评估，并落实安全保障措施", .duty⟩
theorem rule_6ccc1caf355f_31 (e : Evidence) :
    review check_6ccc1caf355f_31 e = outcome check_6ccc1caf355f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_31.context = .yes ∧ e.party check_6ccc1caf355f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_31.action = .yes ∧ qualification check_6ccc1caf355f_31 e = .yes :=
  review_iff check_6ccc1caf355f_31 e
example : tests check_6ccc1caf355f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三十二条（节选）　公安、应急管理、教育、人力资源和社会保障、卫生健康、科学技术、生态环境等有关行政主管部门和消防救援机构，应当按照有关法律、法规的规定，在各自职责范围内对属地学校、科研院所、医疗卫生机构定期开展日常安全监督检查，发现事故隐患及时处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ccc1caf355f_32 : Rule :=
  ⟨"公安、应急管理、教育、人力资源和社会保障、卫生健康、科学技术、生态环境等有关行政主管部门和消防救援机构，", "本分句依上下文确定的适用主体", "", "按照有关法律、法规的规定，在各自职责范围内对属地学校、科研院所、医疗卫生机构定期开展日常安全监督检查，发现事故隐患及时处理", .duty⟩
theorem rule_6ccc1caf355f_32 (e : Evidence) :
    review check_6ccc1caf355f_32 e = outcome check_6ccc1caf355f_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_32.context = .yes ∧ e.party check_6ccc1caf355f_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_32.action = .yes ∧ qualification check_6ccc1caf355f_32 e = .yes :=
  review_iff check_6ccc1caf355f_32 e
example : tests check_6ccc1caf355f_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第三十四条（节选）　生产经营单位应当对危险作业进行全过程记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ccc1caf355f_34 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "对危险作业进行全过程记录", .duty⟩
theorem rule_6ccc1caf355f_34 (e : Evidence) :
    review check_6ccc1caf355f_34 e = outcome check_6ccc1caf355f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ccc1caf355f_34.context = .yes ∧ e.party check_6ccc1caf355f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ccc1caf355f_34.action = .yes ∧ qualification check_6ccc1caf355f_34 e = .yes :=
  review_iff check_6ccc1caf355f_34 e
example : tests check_6ccc1caf355f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第三十五条（节选）　律师持律师执业证或者律师工作证和所在执业机构证明、委托书或者法律援助公函，可以向公安机关申请查询与承办法律事务有关的人口信息。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b837f99564d0_35 : Rule :=
  ⟨"律师持律师执业证或者律师工作证和所在执业机构证明、委托书或者法律援助公函，", "本分句依上下文确定的适用主体", "", "向公安机关申请查询与承办法律事务有关的人口信息", .choice⟩
theorem rule_b837f99564d0_35 (e : Evidence) :
    review check_b837f99564d0_35 e = outcome check_b837f99564d0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b837f99564d0_35.context = .yes ∧ e.party check_b837f99564d0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b837f99564d0_35.action = .yes ∧ qualification check_b837f99564d0_35 e = .yes :=
  review_iff check_b837f99564d0_35 e
example : tests check_b837f99564d0_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第三十一条（节选）　利用或者变相利用志愿者、志愿者组织名义、标志进行商业性或者非法活动的，可以由志愿者协会予以劝阻或者依据协会章程处理；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da3237635d9a_31 : Rule :=
  ⟨"利用或者变相利用志愿者、志愿者组织名义、标志进行商业性或者非法活动的，", "本分句依上下文确定的适用主体", "", "由志愿者协会予以劝阻或者依据协会章程处理", .choice⟩
theorem rule_da3237635d9a_31 (e : Evidence) :
    review check_da3237635d9a_31 e = outcome check_da3237635d9a_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_da3237635d9a_31.context = .yes ∧ e.party check_da3237635d9a_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da3237635d9a_31.action = .yes ∧ qualification check_da3237635d9a_31 e = .yes :=
  review_iff check_da3237635d9a_31 e
example : tests check_da3237635d9a_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第二十一条（节选）　发生危及房屋安全情形的，建设单位应当向房屋所在地的区房屋安全行政主管部门报告，并及时排险、修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d2f56e34b06_21 : Rule :=
  ⟨"发生危及房屋安全情形的", "建设单位", "", "向房屋所在地的区房屋安全行政主管部门报告，并及时排险、修复", .duty⟩
theorem rule_6d2f56e34b06_21 (e : Evidence) :
    review check_6d2f56e34b06_21 e = outcome check_6d2f56e34b06_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d2f56e34b06_21.context = .yes ∧ e.party check_6d2f56e34b06_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d2f56e34b06_21.action = .yes ∧ qualification check_6d2f56e34b06_21 e = .yes :=
  review_iff check_6d2f56e34b06_21 e
example : tests check_6d2f56e34b06_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第三十二条（节选）　危险房屋危及相邻房屋安全或者公共安全的，区房屋安全行政主管部门、镇人民政府、街道办事处应当组织相关部门和单位，根据需要及时划定警示区域，设置标志，并报告区人民政府。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d2f56e34b06_32 : Rule :=
  ⟨"危险房屋危及相邻房屋安全或者公共安全的", "区房屋安全行政主管部门、镇人民政府、街道办事处", "", "组织相关部门和单位，根据需要及时划定警示区域，设置标志，并报告区人民政府", .duty⟩
theorem rule_6d2f56e34b06_32 (e : Evidence) :
    review check_6d2f56e34b06_32 e = outcome check_6d2f56e34b06_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d2f56e34b06_32.context = .yes ∧ e.party check_6d2f56e34b06_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d2f56e34b06_32.action = .yes ∧ qualification check_6d2f56e34b06_32 e = .yes :=
  review_iff check_6d2f56e34b06_32 e
example : tests check_6d2f56e34b06_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第十三条（节选）　公民应当忠于祖国，主动接受爱国主义教育，维护国家安全、荣誉和利益，维护国家统一和民族团结；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df0d94c62513_13 : Rule :=
  ⟨"公民", "公民", "", "忠于祖国，主动接受爱国主义教育，维护国家安全、荣誉和利益，维护国家统一和民族团结", .duty⟩
theorem rule_df0d94c62513_13 (e : Evidence) :
    review check_df0d94c62513_13 e = outcome check_df0d94c62513_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_df0d94c62513_13.context = .yes ∧ e.party check_df0d94c62513_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df0d94c62513_13.action = .yes ∧ qualification check_df0d94c62513_13 e = .yes :=
  review_iff check_df0d94c62513_13 e
example : tests check_df0d94c62513_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第三十条（节选）　旅游经营者利用内河通航水域提供水上游览经营活动的，应当依法取得水路运输业经营许可，按照规定配备满足相应水上游览项目安全管理需要的专职项目管理员和专职救生员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4392cc579cb_30 : Rule :=
  ⟨"旅游经营者利用内河通航水域提供水上游览经营活动的，", "本分句依上下文确定的适用主体", "依法", "取得水路运输业经营许可，按照规定配备满足相应水上游览项目安全管理需要的专职项目管理员和专职救生员", .duty⟩
theorem rule_f4392cc579cb_30 (e : Evidence) :
    review check_f4392cc579cb_30 e = outcome check_f4392cc579cb_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4392cc579cb_30.context = .yes ∧ e.party check_f4392cc579cb_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4392cc579cb_30.action = .yes ∧ qualification check_f4392cc579cb_30 e = .yes :=
  review_iff check_f4392cc579cb_30 e
example : tests check_f4392cc579cb_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第四十七条（节选）　旅游、公安消防、卫生计生、食品药品监督、环境保护、工商等行政主管部门应当按照各自职责，根据便民利民、确保安全的原则，加强对乡村旅游日常经营活动的服务指导和监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4392cc579cb_47 : Rule :=
  ⟨"旅游、公安消防、卫生计生、食品药品监督、环境保护、工商等行政主管部门", "旅游、公安消防、卫生计生、食品药品监督、环境保护、工商等行政主管部门", "", "按照各自职责，根据便民利民、确保安全的原则，加强对乡村旅游日常经营活动的服务指导和监督管理", .duty⟩
theorem rule_f4392cc579cb_47 (e : Evidence) :
    review check_f4392cc579cb_47 e = outcome check_f4392cc579cb_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4392cc579cb_47.context = .yes ∧ e.party check_f4392cc579cb_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4392cc579cb_47.action = .yes ∧ qualification check_f4392cc579cb_47 e = .yes :=
  review_iff check_f4392cc579cb_47 e
example : tests check_f4392cc579cb_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第十三条（节选）　在入库河道、出库口门和溢洪河道内，不得设置影响行水的建筑物、构筑物、障碍物或者种植阻碍行洪的林木、高秆作物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_92795730f937_13 : Rule :=
  ⟨"在入库河道、出库口门和溢洪河道内，", "本分句依上下文确定的适用主体", "", "设置影响行水的建筑物、构筑物、障碍物或者种植阻碍行洪的林木、高秆作物", .ban⟩
theorem rule_92795730f937_13 (e : Evidence) :
    review check_92795730f937_13 e = outcome check_92795730f937_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_92795730f937_13.context = .yes ∧ e.party check_92795730f937_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92795730f937_13.action = .yes ∧ qualification check_92795730f937_13 e = .yes :=
  review_iff check_92795730f937_13 e
example : tests check_92795730f937_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第十八条（节选）　城镇污水管网尚未覆盖的地区，餐饮、娱乐等服务业应当采取水污染防治措施，防止排放物污染水环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef787242ea2c_18 : Rule :=
  ⟨"城镇污水管网尚未覆盖的地区，餐饮、娱乐等服务业", "本分句依上下文确定的适用主体", "", "采取水污染防治措施，防止排放物污染水环境", .duty⟩
theorem rule_ef787242ea2c_18 (e : Evidence) :
    review check_ef787242ea2c_18 e = outcome check_ef787242ea2c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef787242ea2c_18.context = .yes ∧ e.party check_ef787242ea2c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef787242ea2c_18.action = .yes ∧ qualification check_ef787242ea2c_18 e = .yes :=
  review_iff check_ef787242ea2c_18 e
example : tests check_ef787242ea2c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第四十六条（节选）　生态环境主管部门或者其他依照本条例规定行使监督管理权的主管部门，对严重损害水环境的行为，可以责令责任人赔偿损失。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef787242ea2c_46 : Rule :=
  ⟨"生态环境主管部门或者其他依照本条例规定行使监督管理权的主管部门，对严重损害水环境的行为，", "本分句依上下文确定的适用主体", "", "责令责任人赔偿损失", .choice⟩
theorem rule_ef787242ea2c_46 (e : Evidence) :
    review check_ef787242ea2c_46 e = outcome check_ef787242ea2c_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef787242ea2c_46.context = .yes ∧ e.party check_ef787242ea2c_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef787242ea2c_46.action = .yes ∧ qualification check_ef787242ea2c_46 e = .yes :=
  review_iff check_ef787242ea2c_46 e
example : tests check_ef787242ea2c_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第二十九条（节选）　公安机关应当根据实际情况运用现代信息技术开展居住登记和居住证线上办理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7554387f4172_29 : Rule :=
  ⟨"公安机关", "公安机关", "", "根据实际情况运用现代信息技术开展居住登记和居住证线上办理", .duty⟩
theorem rule_7554387f4172_29 (e : Evidence) :
    review check_7554387f4172_29 e = outcome check_7554387f4172_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7554387f4172_29.context = .yes ∧ e.party check_7554387f4172_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7554387f4172_29.action = .yes ∧ qualification check_7554387f4172_29 e = .yes :=
  review_iff check_7554387f4172_29 e
example : tests check_7554387f4172_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第五条（节选）　公民应当学习消防知识和逃生技能，提高自救互救能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46663b52e1c9_5 : Rule :=
  ⟨"公民", "公民", "", "学习消防知识和逃生技能，提高自救互救能力", .duty⟩
theorem rule_46663b52e1c9_5 (e : Evidence) :
    review check_46663b52e1c9_5 e = outcome check_46663b52e1c9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_5.context = .yes ∧ e.party check_46663b52e1c9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_5.action = .yes ∧ qualification check_46663b52e1c9_5 e = .yes :=
  review_iff check_46663b52e1c9_5 e
example : tests check_46663b52e1c9_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第十六条（节选）　建设工程消防设计文件技术审查、竣工验收消防查验、消防验收现场评定等消防审验技术服务机构及其从业人员，应当依法开展消防审验技术服务活动，接受城乡建设行政主管部门的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46663b52e1c9_16 : Rule :=
  ⟨"建设工程消防设计文件技术审查、竣工验收消防查验、消防验收现场评定等消防审验技术服务机构及其从业人员，", "本分句依上下文确定的适用主体", "依法", "开展消防审验技术服务活动，接受城乡建设行政主管部门的监督管理", .duty⟩
theorem rule_46663b52e1c9_16 (e : Evidence) :
    review check_46663b52e1c9_16 e = outcome check_46663b52e1c9_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_16.context = .yes ∧ e.party check_46663b52e1c9_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_16.action = .yes ∧ qualification check_46663b52e1c9_16 e = .yes :=
  review_iff check_46663b52e1c9_16 e
example : tests check_46663b52e1c9_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四十六条（节选）　大型群众性活动的主办人、承办人以及场所管理者应当以书面形式约定各方的消防安全责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46663b52e1c9_46 : Rule :=
  ⟨"大型群众性活动的主办人、承办人以及场所管理者", "本分句依上下文确定的适用主体", "", "以书面形式约定各方的消防安全责任", .duty⟩
theorem rule_46663b52e1c9_46 (e : Evidence) :
    review check_46663b52e1c9_46 e = outcome check_46663b52e1c9_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_46.context = .yes ∧ e.party check_46663b52e1c9_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_46.action = .yes ∧ qualification check_46663b52e1c9_46 e = .yes :=
  review_iff check_46663b52e1c9_46 e
example : tests check_46663b52e1c9_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四十八条（节选）　出租人、承租人应当按照规定在租赁合同中明确双方的消防安全责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46663b52e1c9_48 : Rule :=
  ⟨"出租人、承租人", "本分句依上下文确定的适用主体", "", "按照规定在租赁合同中明确双方的消防安全责任", .duty⟩
theorem rule_46663b52e1c9_48 (e : Evidence) :
    review check_46663b52e1c9_48 e = outcome check_46663b52e1c9_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_48.context = .yes ∧ e.party check_46663b52e1c9_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_48.action = .yes ∧ qualification check_46663b52e1c9_48 e = .yes :=
  review_iff check_46663b52e1c9_48 e
example : tests check_46663b52e1c9_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第五十条（节选）　地铁站、车站、客运码头、医院、商场、农贸市场、文化体育场馆、公园等公共交通设施、公共建筑、公共场所，以及住宅小区、单位等应当按照有关标准，规划和配套建设电动自行车集中停放充电场所，与主体工程同步设计、同步建设、同步验收，并按照规定同步交付使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46663b52e1c9_50 : Rule :=
  ⟨"地铁站、车站、客运码头、医院、商场、农贸市场、文化体育场馆、公园等公共交通设施、公共建筑、公共场所，以及住宅小区、单位等", "本分句依上下文确定的适用主体", "", "按照有关标准，规划和配套建设电动自行车集中停放充电场所，与主体工程同步设计、同步建设、同步验收，并按照规定同步交付使用", .duty⟩
theorem rule_46663b52e1c9_50 (e : Evidence) :
    review check_46663b52e1c9_50 e = outcome check_46663b52e1c9_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_50.context = .yes ∧ e.party check_46663b52e1c9_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_50.action = .yes ∧ qualification check_46663b52e1c9_50 e = .yes :=
  review_iff check_46663b52e1c9_50 e
example : tests check_46663b52e1c9_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第六十一条（节选）　火灾事故调查处理应当坚持及时、客观、公正、合法的原则，查清火灾事故原因，查明火灾事故性质和责任，依法作出处理，总结事故教训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46663b52e1c9_61 : Rule :=
  ⟨"火灾事故调查处理", "火灾事故调查处理", "", "坚持及时、客观、公正、合法的原则，查清火灾事故原因，查明火灾事故性质和责任，依法作出处理，总结事故教训", .duty⟩
theorem rule_46663b52e1c9_61 (e : Evidence) :
    review check_46663b52e1c9_61 e = outcome check_46663b52e1c9_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_46663b52e1c9_61.context = .yes ∧ e.party check_46663b52e1c9_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46663b52e1c9_61.action = .yes ∧ qualification check_46663b52e1c9_61 e = .yes :=
  review_iff check_46663b52e1c9_61 e
example : tests check_46663b52e1c9_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第四条（节选）　水行政主管部门和生态环境、交通运输、市场监管等行政主管部门应当按照各自职责，协同渔业行政主管部门做好渔业资源保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e05d82c6c55_4 : Rule :=
  ⟨"水行政主管部门和生态环境、交通运输、市场监管等行政主管部门", "水行政主管部门和生态环境、交通运输、市场监管等行政主管部门", "", "按照各自职责，协同渔业行政主管部门做好渔业资源保护工作", .duty⟩
theorem rule_1e05d82c6c55_4 (e : Evidence) :
    review check_1e05d82c6c55_4 e = outcome check_1e05d82c6c55_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e05d82c6c55_4.context = .yes ∧ e.party check_1e05d82c6c55_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e05d82c6c55_4.action = .yes ∧ qualification check_1e05d82c6c55_4 e = .yes :=
  review_iff check_1e05d82c6c55_4 e
example : tests check_1e05d82c6c55_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第二十二条（节选）　在天然渔业水域兴建造船厂、砂场、码头、锚地、加油站和排污口等工程的，生态环境行政主管部门在批准环境影响评价报告文件前，应当征求渔业行政主管部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e05d82c6c55_22 : Rule :=
  ⟨"在天然渔业水域兴建造船厂、砂场、码头、锚地、加油站和排污口等工程的，生态环境行政主管部门在批准环境影响评价报告文件前，", "本分句依上下文确定的适用主体", "", "征求渔业行政主管部门的意见", .duty⟩
theorem rule_1e05d82c6c55_22 (e : Evidence) :
    review check_1e05d82c6c55_22 e = outcome check_1e05d82c6c55_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e05d82c6c55_22.context = .yes ∧ e.party check_1e05d82c6c55_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e05d82c6c55_22.action = .yes ∧ qualification check_1e05d82c6c55_22 e = .yes :=
  review_iff check_1e05d82c6c55_22 e
example : tests check_1e05d82c6c55_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三条（节选）　湿地保护应当坚持保护优先、规划引领、严格管理、系统治理、科学修复、合理利用、绿色发展、公众参与的原则，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等生态功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_917950f65257_3 : Rule :=
  ⟨"湿地保护", "湿地保护", "", "坚持保护优先、规划引领、严格管理、系统治理、科学修复、合理利用、绿色发展、公众参与的原则，发挥湿地涵养水源、调节气候、改善环境、维护生物多样性等生态功能", .duty⟩
theorem rule_917950f65257_3 (e : Evidence) :
    review check_917950f65257_3 e = outcome check_917950f65257_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_917950f65257_3.context = .yes ∧ e.party check_917950f65257_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_917950f65257_3.action = .yes ∧ qualification check_917950f65257_3 e = .yes :=
  review_iff check_917950f65257_3 e
example : tests check_917950f65257_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第十七条（节选）　对在涵养水源、调蓄洪水、保护生物多样性等方面具有重要生态功能的一般湿地，经市人民政府同意，市林业主管部门可以会同有关部门加强重点管理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_917950f65257_17 : Rule :=
  ⟨"对在涵养水源、调蓄洪水、保护生物多样性等方面具有重要生态功能的一般湿地，经市人民政府同意", "市林业主管部门", "", "会同有关部门加强重点管理", .choice⟩
theorem rule_917950f65257_17 (e : Evidence) :
    review check_917950f65257_17 e = outcome check_917950f65257_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_917950f65257_17.context = .yes ∧ e.party check_917950f65257_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_917950f65257_17.action = .yes ∧ qualification check_917950f65257_17 e = .yes :=
  review_iff check_917950f65257_17 e
example : tests check_917950f65257_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第二十五条（节选）　本市长江洲滩、秦淮河、马汊河、滁河、石臼湖、固城湖和水阳江等生态系统典型、生物多样性丰富、珍稀物种分布集中或者具有其他特殊保护价值的湿地，符合有关保护形式设立规定的，市、区人民政府和江北新区管理机构应当依法设立或者申请设立相应的湿地保护形式予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_917950f65257_25 : Rule :=
  ⟨"本市长江洲滩、秦淮河、马汊河、滁河、石臼湖、固城湖和水阳江等生态系统典型、生物多样性丰富、珍稀物种分布集中或者具有其他特殊保护价值的湿地，符合有关保护形式设立规定的", "市、区人民政府和江北新区管理机构", "依法", "设立或者申请设立相应的湿地保护形式予以保护", .duty⟩
theorem rule_917950f65257_25 (e : Evidence) :
    review check_917950f65257_25 e = outcome check_917950f65257_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_917950f65257_25.context = .yes ∧ e.party check_917950f65257_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_917950f65257_25.action = .yes ∧ qualification check_917950f65257_25 e = .yes :=
  review_iff check_917950f65257_25 e
example : tests check_917950f65257_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第十三条（节选）　公安、司法行政主管部门以及疾病控制、医疗机构等应当向献血工作信息平台提供具有高危行为的人员名单并及时更新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64ce80d6b047_13 : Rule :=
  ⟨"公安、司法行政主管部门以及疾病控制、医疗机构等", "本分句依上下文确定的适用主体", "", "向献血工作信息平台提供具有高危行为的人员名单并及时更新", .duty⟩
theorem rule_64ce80d6b047_13 (e : Evidence) :
    review check_64ce80d6b047_13 e = outcome check_64ce80d6b047_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ce80d6b047_13.context = .yes ∧ e.party check_64ce80d6b047_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ce80d6b047_13.action = .yes ∧ qualification check_64ce80d6b047_13 e = .yes :=
  review_iff check_64ce80d6b047_13 e
example : tests check_64ce80d6b047_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第二十一条（节选）　献血者献全血的，每次献血量可以选择四百毫升、三百毫升或者两百毫升；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64ce80d6b047_21 : Rule :=
  ⟨"献血者献全血的，每次献血量", "本分句依上下文确定的适用主体", "", "选择四百毫升、三百毫升或者两百毫升", .choice⟩
theorem rule_64ce80d6b047_21 (e : Evidence) :
    review check_64ce80d6b047_21 e = outcome check_64ce80d6b047_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ce80d6b047_21.context = .yes ∧ e.party check_64ce80d6b047_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ce80d6b047_21.action = .yes ∧ qualification check_64ce80d6b047_21 e = .yes :=
  review_iff check_64ce80d6b047_21 e
example : tests check_64ce80d6b047_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第三十条（节选）　无偿献血者大病救助金来源由同级财政统筹安排，可以接受社会指定捐赠；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64ce80d6b047_30 : Rule :=
  ⟨"无偿献血者大病救助金来源由同级财政统筹安排，", "本分句依上下文确定的适用主体", "", "接受社会指定捐赠", .choice⟩
theorem rule_64ce80d6b047_30 (e : Evidence) :
    review check_64ce80d6b047_30 e = outcome check_64ce80d6b047_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_64ce80d6b047_30.context = .yes ∧ e.party check_64ce80d6b047_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64ce80d6b047_30.action = .yes ∧ qualification check_64ce80d6b047_30 e = .yes :=
  review_iff check_64ce80d6b047_30 e
example : tests check_64ce80d6b047_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第十三条（节选）　规划、建设等行政主管部门和公安机关交通管理部门应当扩大中央路至玄武门的渠化道路半径，增加景区主要出入口的通透性，并规划建设景区各出入口及其周边的道路和停车场，合理分流景区周边车辆，确保景区周围道路畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9cf3b30dee67_13 : Rule :=
  ⟨"规划、建设等行政主管部门和公安机关交通管理部门", "规划、建设等行政主管部门和公安机关交通管理部门", "", "扩大中央路至玄武门的渠化道路半径，增加景区主要出入口的通透性，并规划建设景区各出入口及其周边的道路和停车场，合理分流景区周边车辆，确保景区周围道路畅通", .duty⟩
theorem rule_9cf3b30dee67_13 (e : Evidence) :
    review check_9cf3b30dee67_13 e = outcome check_9cf3b30dee67_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9cf3b30dee67_13.context = .yes ∧ e.party check_9cf3b30dee67_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9cf3b30dee67_13.action = .yes ∧ qualification check_9cf3b30dee67_13 e = .yes :=
  review_iff check_9cf3b30dee67_13 e
example : tests check_9cf3b30dee67_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第二十八条（节选）　工业固体废物、危险废物按照相关法律、法规处置，不得混入生活垃圾投放。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ed9d801dc2e4_28 : Rule :=
  ⟨"工业固体废物、危险废物按照相关法律、法规处置，", "本分句依上下文确定的适用主体", "", "混入生活垃圾投放", .ban⟩
theorem rule_ed9d801dc2e4_28 (e : Evidence) :
    review check_ed9d801dc2e4_28 e = outcome check_ed9d801dc2e4_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed9d801dc2e4_28.context = .yes ∧ e.party check_ed9d801dc2e4_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed9d801dc2e4_28.action = .yes ∧ qualification check_ed9d801dc2e4_28 e = .yes :=
  review_iff check_ed9d801dc2e4_28 e
example : tests check_ed9d801dc2e4_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第四十条（节选）　电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的，应当及时书面告知使用单位和维护保养单位采取相应措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f55a0c3ff2b0_40 : Rule :=
  ⟨"电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的，", "本分句依上下文确定的适用主体", "及时", "书面告知使用单位和维护保养单位采取相应措施", .duty⟩
theorem rule_f55a0c3ff2b0_40 (e : Evidence) :
    review check_f55a0c3ff2b0_40 e = outcome check_f55a0c3ff2b0_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_f55a0c3ff2b0_40.context = .yes ∧ e.party check_f55a0c3ff2b0_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f55a0c3ff2b0_40.action = .yes ∧ qualification check_f55a0c3ff2b0_40 e = .yes :=
  review_iff check_f55a0c3ff2b0_40 e
example : tests check_f55a0c3ff2b0_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第三十一条（节选）　公安、通信等行政主管部门应当建立网络社会综合防控体系，加强网络空间治理，开展网络违法信息巡查和相关警示教育，预防和惩治涉及互联网的违法犯罪行为，净化网络环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5567adcc145b_31 : Rule :=
  ⟨"公安、通信等行政主管部门", "公安、通信等行政主管部门", "", "建立网络社会综合防控体系，加强网络空间治理，开展网络违法信息巡查和相关警示教育，预防和惩治涉及互联网的违法犯罪行为，净化网络环境", .duty⟩
theorem rule_5567adcc145b_31 (e : Evidence) :
    review check_5567adcc145b_31 e = outcome check_5567adcc145b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5567adcc145b_31.context = .yes ∧ e.party check_5567adcc145b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5567adcc145b_31.action = .yes ∧ qualification check_5567adcc145b_31 e = .yes :=
  review_iff check_5567adcc145b_31 e
example : tests check_5567adcc145b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第三十五条（节选）　镇人民政府（街道办事处）应当对易引发突发事件的风险隐患组织排查，发现异常情况采取必要处置措施，并按照法律、行政法规和国家有关规定以及相关应急预案的要求，履行报告职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5567adcc145b_35 : Rule :=
  ⟨"镇人民政府（街道办事处）", "本分句依上下文确定的适用主体", "", "对易引发突发事件的风险隐患组织排查，发现异常情况采取必要处置措施，并按照法律、行政法规和国家有关规定以及相关应急预案的要求，履行报告职责", .duty⟩
theorem rule_5567adcc145b_35 (e : Evidence) :
    review check_5567adcc145b_35 e = outcome check_5567adcc145b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_5567adcc145b_35.context = .yes ∧ e.party check_5567adcc145b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5567adcc145b_35.action = .yes ∧ qualification check_5567adcc145b_35 e = .yes :=
  review_iff check_5567adcc145b_35 e
example : tests check_5567adcc145b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
原文节选
第三十七条（节选）　大型灯会庙会、体育赛事、文娱演出等群众聚集性活动以及人员密集的旅游景区应当开展安全风险评估，建立大客流监测预警和应急管控处置方案，实行联防联控。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5567adcc145b_37 : Rule :=
  ⟨"大型灯会庙会、体育赛事、文娱演出等群众聚集性活动以及人员密集的旅游景区", "本分句依上下文确定的适用主体", "", "开展安全风险评估，建立大客流监测预警和应急管控处置方案，实行联防联控", .duty⟩
theorem rule_5567adcc145b_37 (e : Evidence) :
    review check_5567adcc145b_37 e = outcome check_5567adcc145b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5567adcc145b_37.context = .yes ∧ e.party check_5567adcc145b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5567adcc145b_37.action = .yes ∧ qualification check_5567adcc145b_37 e = .yes :=
  review_iff check_5567adcc145b_37 e
example : tests check_5567adcc145b_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第三十二条（节选）　市、区人民政府和江北新区管理机构应当建立面向基础研究和前沿技术研究的人才培养长期稳定支持制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3287e27298cb_32 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "", "建立面向基础研究和前沿技术研究的人才培养长期稳定支持制度", .duty⟩
theorem rule_3287e27298cb_32 (e : Evidence) :
    review check_3287e27298cb_32 e = outcome check_3287e27298cb_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_3287e27298cb_32.context = .yes ∧ e.party check_3287e27298cb_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3287e27298cb_32.action = .yes ∧ qualification check_3287e27298cb_32 e = .yes :=
  review_iff check_3287e27298cb_32 e
example : tests check_3287e27298cb_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第三十三条（节选）　市、区人民政府和江北新区管理机构应当以国家战略和地方产业需要为导向，制定实施科技人才计划，建立高层次人才举荐制度，引进和培养战略科学家、科技领军人才和创新团队、青年科技人才、卓越工程师、大国工匠、高技能人才以及其他急需紧缺科技人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3287e27298cb_33 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "", "以国家战略和地方产业需要为导向，制定实施科技人才计划，建立高层次人才举荐制度，引进和培养战略科学家、科技领军人才和创新团队、青年科技人才、卓越工程师、大国工匠、高技能人才以及其他急需紧缺科技人才", .duty⟩
theorem rule_3287e27298cb_33 (e : Evidence) :
    review check_3287e27298cb_33 e = outcome check_3287e27298cb_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_3287e27298cb_33.context = .yes ∧ e.party check_3287e27298cb_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3287e27298cb_33.action = .yes ∧ qualification check_3287e27298cb_33 e = .yes :=
  review_iff check_3287e27298cb_33 e
example : tests check_3287e27298cb_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第五十四条（节选）　市、区人民政府和江北新区管理机构应当推动规则、规制、管理、标准等制度型开放，完善国际科技合作与交流机制和国际科技合作布局，聚焦重点领域，建立全方位、多层次、多渠道面向全球的国际科技合作体系，拓展国际科技合作渠道，建设国际开放创新平台，打造国际合作科技园区，开展离岸创新孵化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3287e27298cb_54 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "", "推动规则、规制、管理、标准等制度型开放，完善国际科技合作与交流机制和国际科技合作布局，聚焦重点领域，建立全方位、多层次、多渠道面向全球的国际科技合作体系，拓展国际科技合作渠道，建设国际开放创新平台，打造国际合作科技园区，开展离岸创新孵化", .duty⟩
theorem rule_3287e27298cb_54 (e : Evidence) :
    review check_3287e27298cb_54 e = outcome check_3287e27298cb_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_3287e27298cb_54.context = .yes ∧ e.party check_3287e27298cb_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3287e27298cb_54.action = .yes ∧ qualification check_3287e27298cb_54 e = .yes :=
  review_iff check_3287e27298cb_54 e
example : tests check_3287e27298cb_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第四十八条（节选）　因紧急抢修管线需要占用、挖掘道路、河道、绿地，大修剪、移植、砍伐树木，或者在既有地下建（构）筑物、轨道交通控制保护区范围内施工的，管线产权、管理单位可以先行施工，做好记录，同时报告交通运输、水务、绿化园林等行政主管部门；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6713cf1183f8_48 : Rule :=
  ⟨"因紧急抢修管线需要占用、挖掘道路、河道、绿地，大修剪、移植、砍伐树木，或者在既有地下建（构）筑物、轨道交通控制保护区范围内施工的", "管线产权、管理单位", "", "先行施工，做好记录，同时报告交通运输、水务、绿化园林等行政主管部门", .choice⟩
theorem rule_6713cf1183f8_48 (e : Evidence) :
    review check_6713cf1183f8_48 e = outcome check_6713cf1183f8_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_6713cf1183f8_48.context = .yes ∧ e.party check_6713cf1183f8_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6713cf1183f8_48.action = .yes ∧ qualification check_6713cf1183f8_48 e = .yes :=
  review_iff check_6713cf1183f8_48 e
example : tests check_6713cf1183f8_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第六条（节选）　市人民政府、浦口区人民政府应当将景区的保护和管理纳入国民经济和社会发展规划，加强基础设施建设，建立和完善生态补偿机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f727755933b9_6 : Rule :=
  ⟨"市人民政府、浦口区人民政府", "市人民政府、浦口区人民政府", "", "将景区的保护和管理纳入国民经济和社会发展规划，加强基础设施建设，建立和完善生态补偿机制", .duty⟩
theorem rule_f727755933b9_6 (e : Evidence) :
    review check_f727755933b9_6 e = outcome check_f727755933b9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f727755933b9_6.context = .yes ∧ e.party check_f727755933b9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f727755933b9_6.action = .yes ∧ qualification check_f727755933b9_6 e = .yes :=
  review_iff check_f727755933b9_6 e
example : tests check_f727755933b9_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第十三条（节选）　航道建设和养护应当执行国家规定的程序，符合国家和行业规定的技术标准和要求，保障航道畅通，满足行洪安全、水上交通安全、生态环境和人文景观保护的要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_24d951f38b16_13 : Rule :=
  ⟨"航道建设和养护", "本分句依上下文确定的适用主体", "", "执行国家规定的程序，符合国家和行业规定的技术标准和要求，保障航道畅通，满足行洪安全、水上交通安全、生态环境和人文景观保护的要求", .duty⟩
theorem rule_24d951f38b16_13 (e : Evidence) :
    review check_24d951f38b16_13 e = outcome check_24d951f38b16_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_24d951f38b16_13.context = .yes ∧ e.party check_24d951f38b16_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24d951f38b16_13.action = .yes ∧ qualification check_24d951f38b16_13 e = .yes :=
  review_iff check_24d951f38b16_13 e
example : tests check_24d951f38b16_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第三十八条（节选）　装载危险品的运输船舶、超限船舶过闸，应当按照指定地点停泊，实行单独放行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_24d951f38b16_38 : Rule :=
  ⟨"装载危险品的运输船舶、超限船舶过闸，", "本分句依上下文确定的适用主体", "", "按照指定地点停泊，实行单独放行", .duty⟩
theorem rule_24d951f38b16_38 (e : Evidence) :
    review check_24d951f38b16_38 e = outcome check_24d951f38b16_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_24d951f38b16_38.context = .yes ∧ e.party check_24d951f38b16_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24d951f38b16_38.action = .yes ∧ qualification check_24d951f38b16_38 e = .yes :=
  review_iff check_24d951f38b16_38 e
example : tests check_24d951f38b16_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第二十一条（节选）　公安机关交通管理部门在机动车驾驶证记分管理工作中，可以通过网络在线学习考试等方式，推行前置式、预警式教育学习，创新驾驶证记分管理模式。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3b6f3942ad4_21 : Rule :=
  ⟨"公安机关交通管理部门在机动车驾驶证记分管理工作中，", "本分句依上下文确定的适用主体", "", "通过网络在线学习考试等方式，推行前置式、预警式教育学习，创新驾驶证记分管理模式", .choice⟩
theorem rule_e3b6f3942ad4_21 (e : Evidence) :
    review check_e3b6f3942ad4_21 e = outcome check_e3b6f3942ad4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3b6f3942ad4_21.context = .yes ∧ e.party check_e3b6f3942ad4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3b6f3942ad4_21.action = .yes ∧ qualification check_e3b6f3942ad4_21 e = .yes :=
  review_iff check_e3b6f3942ad4_21 e
example : tests check_e3b6f3942ad4_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第三十七条（节选）　中小学校、幼儿园上学、放学期间，公安机关交通管理部门可以在校园周边设置临时停车区域，供接送学生的机动车临时停车。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3b6f3942ad4_37 : Rule :=
  ⟨"中小学校、幼儿园上学、放学期间", "公安机关交通管理部门", "", "在校园周边设置临时停车区域，供接送学生的机动车临时停车", .choice⟩
theorem rule_e3b6f3942ad4_37 (e : Evidence) :
    review check_e3b6f3942ad4_37 e = outcome check_e3b6f3942ad4_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3b6f3942ad4_37.context = .yes ∧ e.party check_e3b6f3942ad4_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3b6f3942ad4_37.action = .yes ∧ qualification check_e3b6f3942ad4_37 e = .yes :=
  review_iff check_e3b6f3942ad4_37 e
example : tests check_e3b6f3942ad4_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第六十五条（节选）　拒不清除或者拆除的，公安机关交通管理部门可以代为清除或者拆除。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3b6f3942ad4_65 : Rule :=
  ⟨"拒不清除或者拆除的", "公安机关交通管理部门", "", "代为清除或者拆除", .choice⟩
theorem rule_e3b6f3942ad4_65 (e : Evidence) :
    review check_e3b6f3942ad4_65 e = outcome check_e3b6f3942ad4_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3b6f3942ad4_65.context = .yes ∧ e.party check_e3b6f3942ad4_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3b6f3942ad4_65.action = .yes ∧ qualification check_e3b6f3942ad4_65 e = .yes :=
  review_iff check_e3b6f3942ad4_65 e
example : tests check_e3b6f3942ad4_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第二十六条（节选）　器官捐献协调员名单应当向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54df3155a453_26 : Rule :=
  ⟨"器官捐献协调员名单", "本分句依上下文确定的适用主体", "", "向社会公布", .duty⟩
theorem rule_54df3155a453_26 (e : Evidence) :
    review check_54df3155a453_26 e = outcome check_54df3155a453_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_54df3155a453_26.context = .yes ∧ e.party check_54df3155a453_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54df3155a453_26.action = .yes ∧ qualification check_54df3155a453_26 e = .yes :=
  review_iff check_54df3155a453_26 e
example : tests check_54df3155a453_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第二十八条（节选）　实施器官捐献前，器官捐献协调员应当确认捐献人配偶、成年子女、父母的捐献意愿，并全程见证捐献过程。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54df3155a453_28 : Rule :=
  ⟨"实施器官捐献前，器官捐献协调员", "本分句依上下文确定的适用主体", "", "确认捐献人配偶、成年子女、父母的捐献意愿，并全程见证捐献过程", .duty⟩
theorem rule_54df3155a453_28 (e : Evidence) :
    review check_54df3155a453_28 e = outcome check_54df3155a453_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_54df3155a453_28.context = .yes ∧ e.party check_54df3155a453_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54df3155a453_28.action = .yes ∧ qualification check_54df3155a453_28 e = .yes :=
  review_iff check_54df3155a453_28 e
example : tests check_54df3155a453_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第三十一条（节选）　市卫生计生行政主管部门、市红十字会、医疗机构及相关工作人员，应当对器官捐献相关信息和资料予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54df3155a453_31 : Rule :=
  ⟨"市卫生计生行政主管部门、市红十字会、医疗机构及相关工作人员，", "本分句依上下文确定的适用主体", "", "对器官捐献相关信息和资料予以保密", .duty⟩
theorem rule_54df3155a453_31 (e : Evidence) :
    review check_54df3155a453_31 e = outcome check_54df3155a453_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_54df3155a453_31.context = .yes ∧ e.party check_54df3155a453_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54df3155a453_31.action = .yes ∧ qualification check_54df3155a453_31 e = .yes :=
  review_iff check_54df3155a453_31 e
example : tests check_54df3155a453_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第三条（节选）　市、区人民政府和江北新区管理机构应当将邮政业发展纳入国民经济和社会发展规划，对邮政企业提供财力、物力和政策支持，引导、扶持快递企业发展，支持快递服务网络（点）建设，提升快递服务水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_263f170233a2_3 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "", "将邮政业发展纳入国民经济和社会发展规划，对邮政企业提供财力、物力和政策支持，引导、扶持快递企业发展，支持快递服务网络（点）建设，提升快递服务水平", .duty⟩
theorem rule_263f170233a2_3 (e : Evidence) :
    review check_263f170233a2_3 e = outcome check_263f170233a2_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_263f170233a2_3.context = .yes ∧ e.party check_263f170233a2_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_263f170233a2_3.action = .yes ∧ qualification check_263f170233a2_3 e = .yes :=
  review_iff check_263f170233a2_3 e
example : tests check_263f170233a2_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第二十八条（节选）　快件发生丢失、损毁或者内件短少的，对于保价的快件，应当按照经营快递业务的企业与用户约定的保价规则确定赔偿金额；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_263f170233a2_28 : Rule :=
  ⟨"快件发生丢失、损毁或者内件短少的，对于保价的快件，", "本分句依上下文确定的适用主体", "", "按照经营快递业务的企业与用户约定的保价规则确定赔偿金额", .duty⟩
theorem rule_263f170233a2_28 (e : Evidence) :
    review check_263f170233a2_28 e = outcome check_263f170233a2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_263f170233a2_28.context = .yes ∧ e.party check_263f170233a2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_263f170233a2_28.action = .yes ∧ qualification check_263f170233a2_28 e = .yes :=
  review_iff check_263f170233a2_28 e
example : tests check_263f170233a2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第三十一条（节选）　机关、团体、企业事业单位、住宅小区管理单位、商用写字楼管理单位等应当为经营快递业务的企业上门服务提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_263f170233a2_31 : Rule :=
  ⟨"机关、团体、企业事业单位、住宅小区管理单位、商用写字楼管理单位等", "本分句依上下文确定的适用主体", "", "为经营快递业务的企业上门服务提供便利", .duty⟩
theorem rule_263f170233a2_31 (e : Evidence) :
    review check_263f170233a2_31 e = outcome check_263f170233a2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_263f170233a2_31.context = .yes ∧ e.party check_263f170233a2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_263f170233a2_31.action = .yes ∧ qualification check_263f170233a2_31 e = .yes :=
  review_iff check_263f170233a2_31 e
example : tests check_263f170233a2_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第四条（节选）　长江岸线保护应当坚持生态优先、绿色发展，共抓大保护、不搞大开发；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44474dc3f795_4 : Rule :=
  ⟨"长江岸线保护", "长江岸线保护", "", "坚持生态优先、绿色发展，共抓大保护、不搞大开发", .duty⟩
theorem rule_44474dc3f795_4 (e : Evidence) :
    review check_44474dc3f795_4 e = outcome check_44474dc3f795_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_44474dc3f795_4.context = .yes ∧ e.party check_44474dc3f795_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44474dc3f795_4.action = .yes ∧ qualification check_44474dc3f795_4 e = .yes :=
  review_iff check_44474dc3f795_4 e
example : tests check_44474dc3f795_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第二十三条（节选）　船舶进入长江水域和港口的，应当严格遵守船舶污染物排放标准和要求，按照国家有关规定配置相应的防污设备和器材，并持有合法有效的防止水域环境污染的证书和文书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_44474dc3f795_23 : Rule :=
  ⟨"船舶进入长江水域和港口的，", "本分句依上下文确定的适用主体", "", "严格遵守船舶污染物排放标准和要求，按照国家有关规定配置相应的防污设备和器材，并持有合法有效的防止水域环境污染的证书和文书", .duty⟩
theorem rule_44474dc3f795_23 (e : Evidence) :
    review check_44474dc3f795_23 e = outcome check_44474dc3f795_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_44474dc3f795_23.context = .yes ∧ e.party check_44474dc3f795_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44474dc3f795_23.action = .yes ∧ qualification check_44474dc3f795_23 e = .yes :=
  review_iff check_44474dc3f795_23 e
example : tests check_44474dc3f795_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第二十三条（节选）　对于需要封闭交通或者长时间占用行车道的，养护作业单位应当提前编制交通组织方案，征得交通运输行政主管部门、公安机关交通管理部门同意，并向社会发布信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bd80b8b2bd0_23 : Rule :=
  ⟨"对于需要封闭交通或者长时间占用行车道的", "养护作业单位", "", "提前编制交通组织方案，征得交通运输行政主管部门、公安机关交通管理部门同意，并向社会发布信息", .duty⟩
theorem rule_0bd80b8b2bd0_23 (e : Evidence) :
    review check_0bd80b8b2bd0_23 e = outcome check_0bd80b8b2bd0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bd80b8b2bd0_23.context = .yes ∧ e.party check_0bd80b8b2bd0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bd80b8b2bd0_23.action = .yes ∧ qualification check_0bd80b8b2bd0_23 e = .yes :=
  review_iff check_0bd80b8b2bd0_23 e
example : tests check_0bd80b8b2bd0_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第二十九条（节选）　公安机关交通管理部门发现长江桥梁隧道交通信号灯、交通标志、交通标线等交通设施损毁、灭失，危及交通安全，尚未设置警示标志的，应当及时采取交通疏导等安全措施，并通知运营管理单位及时修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bd80b8b2bd0_29 : Rule :=
  ⟨"公安机关交通管理部门发现长江桥梁隧道交通信号灯、交通标志、交通标线等交通设施损毁、灭失，危及交通安全，尚未设置警示标志的，", "本分句依上下文确定的适用主体", "及时", "采取交通疏导等安全措施，并通知运营管理单位及时修复", .duty⟩
theorem rule_0bd80b8b2bd0_29 (e : Evidence) :
    review check_0bd80b8b2bd0_29 e = outcome check_0bd80b8b2bd0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bd80b8b2bd0_29.context = .yes ∧ e.party check_0bd80b8b2bd0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bd80b8b2bd0_29.action = .yes ∧ qualification check_0bd80b8b2bd0_29 e = .yes :=
  review_iff check_0bd80b8b2bd0_29 e
example : tests check_0bd80b8b2bd0_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第四十二条（节选）　市交通运输行政主管部门、市公安机关应当会同有关部门和单位，制定长江桥梁隧道遭遇各类突发事件的应急预案，报市人民政府批准后实施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bd80b8b2bd0_42 : Rule :=
  ⟨"市交通运输行政主管部门、市公安机关", "市交通运输行政主管部门、市公安机关", "", "会同有关部门和单位，制定长江桥梁隧道遭遇各类突发事件的应急预案，报市人民政府批准后实施", .duty⟩
theorem rule_0bd80b8b2bd0_42 (e : Evidence) :
    review check_0bd80b8b2bd0_42 e = outcome check_0bd80b8b2bd0_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bd80b8b2bd0_42.context = .yes ∧ e.party check_0bd80b8b2bd0_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bd80b8b2bd0_42.action = .yes ∧ qualification check_0bd80b8b2bd0_42 e = .yes :=
  review_iff check_0bd80b8b2bd0_42 e
example : tests check_0bd80b8b2bd0_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第十条（节选）　雨花台烈士陵园保护范围内应当以纪念性景观为主导，保持环境氛围庄严肃穆。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cadbf8f573a_10 : Rule :=
  ⟨"雨花台烈士陵园保护范围内", "本分句依上下文确定的适用主体", "", "以纪念性景观为主导，保持环境氛围庄严肃穆", .duty⟩
theorem rule_3cadbf8f573a_10 (e : Evidence) :
    review check_3cadbf8f573a_10 e = outcome check_3cadbf8f573a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cadbf8f573a_10.context = .yes ∧ e.party check_3cadbf8f573a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cadbf8f573a_10.action = .yes ∧ qualification check_3cadbf8f573a_10 e = .yes :=
  review_iff check_3cadbf8f573a_10 e
example : tests check_3cadbf8f573a_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第二十条（节选）　开展预防职务犯罪工作应当运用先进的科学技术和管理方式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_05ec6cf29c2d_20 : Rule :=
  ⟨"开展预防职务犯罪工作", "开展预防职务犯罪工作", "", "运用先进的科学技术和管理方式", .duty⟩
theorem rule_05ec6cf29c2d_20 (e : Evidence) :
    review check_05ec6cf29c2d_20 e = outcome check_05ec6cf29c2d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_05ec6cf29c2d_20.context = .yes ∧ e.party check_05ec6cf29c2d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_05ec6cf29c2d_20.action = .yes ∧ qualification check_05ec6cf29c2d_20 e = .yes :=
  review_iff check_05ec6cf29c2d_20 e
example : tests check_05ec6cf29c2d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第三十五条（节选）　台湾同胞投资者和台湾同胞投资企业的台方技术、管理人员及其直系亲属凭《台湾居民来往大陆通行证》和其他有效旅行证件来往本市，因从事投资活动需要多次来往祖国大陆的，可以向公安机关申请办理多次有效的入出境签注和在本市的暂住手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2c817345546_35 : Rule :=
  ⟨"台湾同胞投资者和台湾同胞投资企业的台方技术、管理人员及其直系亲属凭《台湾居民来往大陆通行证》和其他有效旅行证件来往本市，因从事投资活动需要多次来往祖国大陆的，", "本分句依上下文确定的适用主体", "", "向公安机关申请办理多次有效的入出境签注和在本市的暂住手续", .choice⟩
theorem rule_d2c817345546_35 (e : Evidence) :
    review check_d2c817345546_35 e = outcome check_d2c817345546_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c817345546_35.context = .yes ∧ e.party check_d2c817345546_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c817345546_35.action = .yes ∧ qualification check_d2c817345546_35 e = .yes :=
  review_iff check_d2c817345546_35 e
example : tests check_d2c817345546_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第四十一条（节选）　台湾同胞投资者在台湾地区取得各类有效机动车驾驶证，经市公安局车辆管理部门确认的，可以领取机动车驾驶证，驾驶同类机动车辆。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2c817345546_41 : Rule :=
  ⟨"台湾同胞投资者在台湾地区取得各类有效机动车驾驶证，经市公安局车辆管理部门确认的，", "本分句依上下文确定的适用主体", "", "领取机动车驾驶证，驾驶同类机动车辆", .choice⟩
theorem rule_d2c817345546_41 (e : Evidence) :
    review check_d2c817345546_41 e = outcome check_d2c817345546_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2c817345546_41.context = .yes ∧ e.party check_d2c817345546_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2c817345546_41.action = .yes ∧ qualification check_d2c817345546_41 e = .yes :=
  review_iff check_d2c817345546_41 e
example : tests check_d2c817345546_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
