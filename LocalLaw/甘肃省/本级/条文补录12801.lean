import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第七条（节选）　炳灵寺石窟保护的对象：（一）构成炳灵寺石窟整体的历史风貌和自然环境；（二）石窟建筑、窟前木构建筑、寺院建筑以及古塔、碑刻等遗址遗存；（三）窟龛内壁画、塑像、题记以及构成窟龛整体的其他部分；（四）文物藏品和其他重要资料；（五）地下、水下文物；（六）其他依法应当保护的对象。
列举事项的分项归属
-/
def check_7e3216d586dd_7 : Rule :=
  ⟨"炳灵寺石窟保护的对象：", .candidate, ["构成炳灵寺石窟整体的历史风貌和自然环境", "石窟建筑、窟前木构建筑、寺院建筑以及古塔、碑刻等遗址遗存", "窟龛内壁画、塑像、题记以及构成窟龛整体的其他部分", "文物藏品和其他重要资料", "地下、水下文物", "其他依法应当保护的对象"]⟩
theorem rule_7e3216d586dd_7 (e : Evidence) :
    confirmed check_7e3216d586dd_7 e = true ↔ e.sameCase = true ∧ e.common check_7e3216d586dd_7.head = .yes ∧
      (∃ s ∈ check_7e3216d586dd_7.items, matched check_7e3216d586dd_7 e s = true) ∧
      (requiresAll check_7e3216d586dd_7.mode = true → ∀ s ∈ check_7e3216d586dd_7.items, accounted check_7e3216d586dd_7 e s = true) :=
  confirmed_iff check_7e3216d586dd_7 e
set_option maxRecDepth 4096 in
example : tests check_7e3216d586dd_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第十六条（节选）　乡镇人民代表大会会议举行前，由主席团负责下列准备工作：（一）提出会议议程草案；（二）提出主席团成员名单草案；（三）提出预算审查委员会和议案审查委员会成员名单草案；（四）决定会议列席人员名单或者范围；（五）听取代表资格审查委员会关于代表资格审查结果的报告，确认代表资格变动情况；（六）提出主席团工作报告；（七）每届乡镇人民代表大会第一次会议举行前，提出新一届代表资格审查委员会名单草案；（八）其他事项。
列举事项的分项归属
-/
def check_1c91a4cc3275_16 : Rule :=
  ⟨"乡镇人民代表大会会议举行前，由主席团负责下列准备工作：", .candidate, ["提出会议议程草案", "提出主席团成员名单草案", "提出预算审查委员会和议案审查委员会成员名单草案", "决定会议列席人员名单或者范围", "听取代表资格审查委员会关于代表资格审查结果的报告，确认代表资格变动情况", "提出主席团工作报告", "每届乡镇人民代表大会第一次会议举行前，提出新一届代表资格审查委员会名单草案", "其他事项"]⟩
theorem rule_1c91a4cc3275_16 (e : Evidence) :
    confirmed check_1c91a4cc3275_16 e = true ↔ e.sameCase = true ∧ e.common check_1c91a4cc3275_16.head = .yes ∧
      (∃ s ∈ check_1c91a4cc3275_16.items, matched check_1c91a4cc3275_16 e s = true) ∧
      (requiresAll check_1c91a4cc3275_16.mode = true → ∀ s ∈ check_1c91a4cc3275_16.items, accounted check_1c91a4cc3275_16 e s = true) :=
  confirmed_iff check_1c91a4cc3275_16 e
set_option maxRecDepth 4096 in
example : tests check_1c91a4cc3275_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第十一条（节选）　下列商品和服务价格，政府在必要时可以实行政府定价或者政府指导价：（一）与国民经济发展和人民生活关系重大的极少数商品价格；（二）资源稀缺的少数商品价格；（三）自然垄断经营的商品价格；（四）重要的公用事业价格；（五）重要的公益性服务价格。
列举事项的分项归属
-/
def check_1773282985a8_11 : Rule :=
  ⟨"下列商品和服务价格，政府在必要时可以实行政府定价或者政府指导价：", .candidate, ["与国民经济发展和人民生活关系重大的极少数商品价格", "资源稀缺的少数商品价格", "自然垄断经营的商品价格", "重要的公用事业价格", "重要的公益性服务价格"]⟩
theorem rule_1773282985a8_11 (e : Evidence) :
    confirmed check_1773282985a8_11 e = true ↔ e.sameCase = true ∧ e.common check_1773282985a8_11.head = .yes ∧
      (∃ s ∈ check_1773282985a8_11.items, matched check_1773282985a8_11 e s = true) ∧
      (requiresAll check_1773282985a8_11.mode = true → ∀ s ∈ check_1773282985a8_11.items, accounted check_1773282985a8_11 e s = true) :=
  confirmed_iff check_1773282985a8_11 e
set_option maxRecDepth 4096 in
example : tests check_1773282985a8_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第二十四条（节选）　县级以上人民政府财政部门依法对单位的以下事项进行监督：（一）是否建立健全内部控制制度并有效实施；（二）从事会计工作的人员是否具备专业能力、遵守职业道德；（三）是否依法设置会计账簿；（四）会计凭证、会计账簿、财务会计报告和其他会计资料是否真实、完整；（五）会计核算是否符合法律、行政法规和国家统一的会计制度的规定；（六）法律法规规定的其他应当监督的事项。
列举事项的分项归属
-/
def check_e3ba323f7c05_24 : Rule :=
  ⟨"县级以上人民政府财政部门依法对单位的以下事项进行监督：", .candidate, ["是否建立健全内部控制制度并有效实施", "从事会计工作的人员是否具备专业能力、遵守职业道德", "是否依法设置会计账簿", "会计凭证、会计账簿、财务会计报告和其他会计资料是否真实、完整", "会计核算是否符合法律、行政法规和国家统一的会计制度的规定", "法律法规规定的其他应当监督的事项"]⟩
theorem rule_e3ba323f7c05_24 (e : Evidence) :
    confirmed check_e3ba323f7c05_24 e = true ↔ e.sameCase = true ∧ e.common check_e3ba323f7c05_24.head = .yes ∧
      (∃ s ∈ check_e3ba323f7c05_24.items, matched check_e3ba323f7c05_24 e s = true) ∧
      (requiresAll check_e3ba323f7c05_24.mode = true → ∀ s ∈ check_e3ba323f7c05_24.items, accounted check_e3ba323f7c05_24 e s = true) :=
  confirmed_iff check_e3ba323f7c05_24 e
set_option maxRecDepth 4096 in
example : tests check_e3ba323f7c05_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第七条（节选）　地方性法规制定机关或者起草单位公开征求公众立法意见和建议的主要方式：（一）将法规草案在媒体上公布征求意见；（二）通过媒体向公众公开征集法规草案建议文本；（三）通过媒体向公众征集五年立法规划项目和年度立法计划项目建议；（四）组织公众参加座谈会、论证会、听证会等相关会议；（五）将法规草案发至有关单位和个人征求意见。
列举事项的分项归属
-/
def check_cd1a8c50214a_7 : Rule :=
  ⟨"地方性法规制定机关或者起草单位公开征求公众立法意见和建议的主要方式：", .candidate, ["将法规草案在媒体上公布征求意见", "通过媒体向公众公开征集法规草案建议文本", "通过媒体向公众征集五年立法规划项目和年度立法计划项目建议", "组织公众参加座谈会、论证会、听证会等相关会议", "将法规草案发至有关单位和个人征求意见"]⟩
theorem rule_cd1a8c50214a_7 (e : Evidence) :
    confirmed check_cd1a8c50214a_7 e = true ↔ e.sameCase = true ∧ e.common check_cd1a8c50214a_7.head = .yes ∧
      (∃ s ∈ check_cd1a8c50214a_7.items, matched check_cd1a8c50214a_7 e s = true) ∧
      (requiresAll check_cd1a8c50214a_7.mode = true → ∀ s ∈ check_cd1a8c50214a_7.items, accounted check_cd1a8c50214a_7 e s = true) :=
  confirmed_iff check_cd1a8c50214a_7 e
set_option maxRecDepth 4096 in
example : tests check_cd1a8c50214a_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第八条（节选）　公众参与地方性法规制定活动的主要方式：（一）向地方性法规制定机关提出立法项目建议或者法规草案建议文本；（二）受地方性法规制定机关或者起草单位委托，提出法规草案建议文本；（三）通过信函、传真、电话、互联网等，提出具体意见和建议；（四）应邀参加座谈会、论证会、听证会等相关会议；（五）应邀旁听法规草案审议。
列举事项的分项归属
-/
def check_cd1a8c50214a_8 : Rule :=
  ⟨"公众参与地方性法规制定活动的主要方式：", .candidate, ["向地方性法规制定机关提出立法项目建议或者法规草案建议文本", "受地方性法规制定机关或者起草单位委托，提出法规草案建议文本", "通过信函、传真、电话、互联网等，提出具体意见和建议", "应邀参加座谈会、论证会、听证会等相关会议", "应邀旁听法规草案审议"]⟩
theorem rule_cd1a8c50214a_8 (e : Evidence) :
    confirmed check_cd1a8c50214a_8 e = true ↔ e.sameCase = true ∧ e.common check_cd1a8c50214a_8.head = .yes ∧
      (∃ s ∈ check_cd1a8c50214a_8.items, matched check_cd1a8c50214a_8 e s = true) ∧
      (requiresAll check_cd1a8c50214a_8.mode = true → ∀ s ∈ check_cd1a8c50214a_8.items, accounted check_cd1a8c50214a_8 e s = true) :=
  confirmed_iff check_cd1a8c50214a_8 e
set_option maxRecDepth 4096 in
example : tests check_cd1a8c50214a_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第十条（节选）　宗教团体具有下列职能：（一）协助人民政府贯彻落实法律、法规、规章和政策，维护信教公民的合法权益；（二）指导宗教教务，制定规章制度并督促落实；（三）从事宗教文化研究，阐释宗教教义教规，开展宗教思想建设；（四）开展宗教教育培训，培养宗教教职人员，认定、管理宗教教职人员；（五）法律、法规、规章和宗教团体章程规定的其他职能。
职责清单中适用项目的记录
-/
def check_4bc68c1b298e_10 : Rule :=
  ⟨"宗教团体具有下列职能：", .role, ["协助人民政府贯彻落实法律、法规、规章和政策，维护信教公民的合法权益", "指导宗教教务，制定规章制度并督促落实", "从事宗教文化研究，阐释宗教教义教规，开展宗教思想建设", "开展宗教教育培训，培养宗教教职人员，认定、管理宗教教职人员", "法律、法规、规章和宗教团体章程规定的其他职能"]⟩
theorem rule_4bc68c1b298e_10 (e : Evidence) :
    confirmed check_4bc68c1b298e_10 e = true ↔ e.sameCase = true ∧ e.common check_4bc68c1b298e_10.head = .yes ∧
      (∃ s ∈ check_4bc68c1b298e_10.items, matched check_4bc68c1b298e_10 e s = true) ∧
      (requiresAll check_4bc68c1b298e_10.mode = true → ∀ s ∈ check_4bc68c1b298e_10.items, accounted check_4bc68c1b298e_10 e s = true) :=
  confirmed_iff check_4bc68c1b298e_10 e
set_option maxRecDepth 4096 in
example : tests check_4bc68c1b298e_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第二十二条（节选）　常务委员会依法对下列事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
列举事项的分项归属
-/
def check_e774851a4655_22 : Rule :=
  ⟨"常务委员会依法对下列事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_e774851a4655_22 (e : Evidence) :
    confirmed check_e774851a4655_22 e = true ↔ e.sameCase = true ∧ e.common check_e774851a4655_22.head = .yes ∧
      (∃ s ∈ check_e774851a4655_22.items, matched check_e774851a4655_22 e s = true) ∧
      (requiresAll check_e774851a4655_22.mode = true → ∀ s ∈ check_e774851a4655_22.items, accounted check_e774851a4655_22 e s = true) :=
  confirmed_iff check_e774851a4655_22 e
set_option maxRecDepth 4096 in
example : tests check_e774851a4655_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第八条（节选）　下列行为属直接生产、销售假冒伪劣商品的行为：（一）生产、销售掺杂掺假，以假充真，以次充好，以旧充新，以不合格商品冒充合格商品的；（二）销售过期、失效或者变质商品以及伪造、篡改生产日期、失效日期的；（三）生产、销售不符合保障人体健康和人身、财产安全的国家标准、行业标准的商品的；（四）生产、销售国家明令淘汰或者禁止生产、销售的商品的；（五）伪造或者冒用认证标志、防伪标志、商品条形码等，以及商品产地、商品生产企业名称或者地址的；（六）生产、销售与他人商品名称、包装、装潢相同或者近似的商品的；（七）依法应当取得生产许可而未取得或者假冒许可证编号的；（八）其他生产、销售假冒伪劣商品的行为。
列举事项的分项归属
-/
def check_bcf33b333e4e_8 : Rule :=
  ⟨"下列行为属直接生产、销售假冒伪劣商品的行为：", .candidate, ["生产、销售掺杂掺假，以假充真，以次充好，以旧充新，以不合格商品冒充合格商品的", "销售过期、失效或者变质商品以及伪造、篡改生产日期、失效日期的", "生产、销售不符合保障人体健康和人身、财产安全的国家标准、行业标准的商品的", "生产、销售国家明令淘汰或者禁止生产、销售的商品的", "伪造或者冒用认证标志、防伪标志、商品条形码等，以及商品产地、商品生产企业名称或者地址的", "生产、销售与他人商品名称、包装、装潢相同或者近似的商品的", "依法应当取得生产许可而未取得或者假冒许可证编号的", "其他生产、销售假冒伪劣商品的行为"]⟩
theorem rule_bcf33b333e4e_8 (e : Evidence) :
    confirmed check_bcf33b333e4e_8 e = true ↔ e.sameCase = true ∧ e.common check_bcf33b333e4e_8.head = .yes ∧
      (∃ s ∈ check_bcf33b333e4e_8.items, matched check_bcf33b333e4e_8 e s = true) ∧
      (requiresAll check_bcf33b333e4e_8.mode = true → ∀ s ∈ check_bcf33b333e4e_8.items, accounted check_bcf33b333e4e_8 e s = true) :=
  confirmed_iff check_bcf33b333e4e_8 e
set_option maxRecDepth 4096 in
example : tests check_bcf33b333e4e_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第十一条（节选）　对预算草案初步方案进行初步审查的重点是：（一）预算安排是否符合有关法律法规的规定和国家财政经济政策，是否符合经济和社会发展的实际；（二）预算编制是否真实、完整，是否反映绩效情况；（三）重点支出和重大投资项目的预算是否适当；（四）财政政策和工作措施是否可行；（五）预算安排的政府债务是否合法、合理，是否有可行的偿还计划和稳定的偿还资金来源；（六）其他与预算有关的重要事项。
列举事项的分项归属
-/
def check_82d8b8c1f167_11 : Rule :=
  ⟨"对预算草案初步方案进行初步审查的重点是：", .candidate, ["预算安排是否符合有关法律法规的规定和国家财政经济政策，是否符合经济和社会发展的实际", "预算编制是否真实、完整，是否反映绩效情况", "重点支出和重大投资项目的预算是否适当", "财政政策和工作措施是否可行", "预算安排的政府债务是否合法、合理，是否有可行的偿还计划和稳定的偿还资金来源", "其他与预算有关的重要事项"]⟩
theorem rule_82d8b8c1f167_11 (e : Evidence) :
    confirmed check_82d8b8c1f167_11 e = true ↔ e.sameCase = true ∧ e.common check_82d8b8c1f167_11.head = .yes ∧
      (∃ s ∈ check_82d8b8c1f167_11.items, matched check_82d8b8c1f167_11 e s = true) ∧
      (requiresAll check_82d8b8c1f167_11.mode = true → ∀ s ∈ check_82d8b8c1f167_11.items, accounted check_82d8b8c1f167_11 e s = true) :=
  confirmed_iff check_82d8b8c1f167_11 e
set_option maxRecDepth 4096 in
example : tests check_82d8b8c1f167_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第二十七条（节选）　县级以上人大常委会对预算调整方案审查的重点内容是：（一）调整的理由和依据；（二）调整的范围和内容；（三）收支平衡的情况；（四）涉及政府举借债务的政府债务限额、新增债务规模情况和债务偿还计划，一般债务项目的合规性、专项债务项目的科学性；（五）其他与预算调整有关的重要情况。
列举事项的分项归属
-/
def check_82d8b8c1f167_27 : Rule :=
  ⟨"县级以上人大常委会对预算调整方案审查的重点内容是：", .candidate, ["调整的理由和依据", "调整的范围和内容", "收支平衡的情况", "涉及政府举借债务的政府债务限额、新增债务规模情况和债务偿还计划，一般债务项目的合规性、专项债务项目的科学性", "其他与预算调整有关的重要情况"]⟩
theorem rule_82d8b8c1f167_27 (e : Evidence) :
    confirmed check_82d8b8c1f167_27 e = true ↔ e.sameCase = true ∧ e.common check_82d8b8c1f167_27.head = .yes ∧
      (∃ s ∈ check_82d8b8c1f167_27.items, matched check_82d8b8c1f167_27 e s = true) ∧
      (requiresAll check_82d8b8c1f167_27.mode = true → ∀ s ∈ check_82d8b8c1f167_27.items, accounted check_82d8b8c1f167_27 e s = true) :=
  confirmed_iff check_82d8b8c1f167_27 e
set_option maxRecDepth 4096 in
example : tests check_82d8b8c1f167_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第三十二条（节选）　对决算草案初步审查的重点是：（一）决算的编制是否符合有关法律法规的规定；（二）决算的内容是否真实、准确、完整；（三）预算执行总体情况；（四）重点支出完成情况；（五）重大财政政策落实情况；（六）政府债务资金纳入决算情况；（七）其他与决算有关的重要情况。
列举事项的分项归属
-/
def check_82d8b8c1f167_32 : Rule :=
  ⟨"对决算草案初步审查的重点是：", .candidate, ["决算的编制是否符合有关法律法规的规定", "决算的内容是否真实、准确、完整", "预算执行总体情况", "重点支出完成情况", "重大财政政策落实情况", "政府债务资金纳入决算情况", "其他与决算有关的重要情况"]⟩
theorem rule_82d8b8c1f167_32 (e : Evidence) :
    confirmed check_82d8b8c1f167_32 e = true ↔ e.sameCase = true ∧ e.common check_82d8b8c1f167_32.head = .yes ∧
      (∃ s ∈ check_82d8b8c1f167_32.items, matched check_82d8b8c1f167_32 e s = true) ∧
      (requiresAll check_82d8b8c1f167_32.mode = true → ∀ s ∈ check_82d8b8c1f167_32.items, accounted check_82d8b8c1f167_32 e s = true) :=
  confirmed_iff check_82d8b8c1f167_32 e
set_option maxRecDepth 4096 in
example : tests check_82d8b8c1f167_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第四十一条（节选）　县级以上人民代表大会及其常委会对预算执行情况监督的重点内容是：（一）执行本级人民代表大会及其常委会决议决定情况；（二）预算决算批复情况；（三）政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算的衔接情况；（四）组织预算收入和安排预算支出情况；（五）政府部门预算的执行情况和设定的绩效目标实现情况；（六）预算收支平衡情况；（七）重点支出和重大投资项目的安排和资金到位情况，支出绩效和政策目标实现情况；（八）专项资金的绩效管理情况；（九）超收收入安排使用情况，短收及其处理情况；（十）结转结余资金的统筹使用情况；（十一）预算稳定调节基金设置情况；（十二）上级财政转移支付的安排和使用情况；（十三）向下级财政转移支付情况；（十四）地方政府举借债务和管理情况；（十五）预备费的使用情况；（十六）政府采购项目预算的执行情况；（十七）审计决定落实情况；（十八）预算执行中的其他重大事项。
列举事项的分项归属
-/
def check_82d8b8c1f167_41 : Rule :=
  ⟨"县级以上人民代表大会及其常委会对预算执行情况监督的重点内容是：", .candidate, ["执行本级人民代表大会及其常委会决议决定情况", "预算决算批复情况", "政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算的衔接情况", "组织预算收入和安排预算支出情况", "政府部门预算的执行情况和设定的绩效目标实现情况", "预算收支平衡情况", "重点支出和重大投资项目的安排和资金到位情况，支出绩效和政策目标实现情况", "专项资金的绩效管理情况", "超收收入安排使用情况，短收及其处理情况", "结转结余资金的统筹使用情况", "预算稳定调节基金设置情况", "上级财政转移支付的安排和使用情况", "向下级财政转移支付情况", "地方政府举借债务和管理情况", "预备费的使用情况", "政府采购项目预算的执行情况", "审计决定落实情况", "预算执行中的其他重大事项"]⟩
theorem rule_82d8b8c1f167_41 (e : Evidence) :
    confirmed check_82d8b8c1f167_41 e = true ↔ e.sameCase = true ∧ e.common check_82d8b8c1f167_41.head = .yes ∧
      (∃ s ∈ check_82d8b8c1f167_41.items, matched check_82d8b8c1f167_41 e s = true) ∧
      (requiresAll check_82d8b8c1f167_41.mode = true → ∀ s ∈ check_82d8b8c1f167_41.items, accounted check_82d8b8c1f167_41 e s = true) :=
  confirmed_iff check_82d8b8c1f167_41 e
set_option maxRecDepth 4096 in
example : tests check_82d8b8c1f167_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
