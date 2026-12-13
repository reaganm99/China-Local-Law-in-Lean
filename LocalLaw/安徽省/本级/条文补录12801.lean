import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二十条（节选）　乡镇人民代表大会主席团的职权：（一）筹备、召集并主持人民代表大会会议；（二）每年选择若干关系本地区群众切身利益和社会普遍关注的问题，有计划地安排代表听取和讨论本级人民政府的专项工作报告，进行工作评议，对法律、法规实施情况进行检查，开展视察、调研等活动；（三）检查、监督本级人民代表大会决议、决定的执行情况，并提出意见和建议；（四）听取和反映代表和人民群众对本级人民政府工作的建议、批评和意见；（五）决定提请大会审查和批准本级人民政府关于经济和社会发展计划、预算在执行过程中需作部分调整的情况报告；（六）检查、督促本级人民代表大会代表议案及建议、批评和意见的办理情况；（七）组织本级人民代表大会代表向原选区选民报告履职情况；依法组建代表小组，指导代表小组建立健全联系选民工作制度，开展代表接待选民、选民评议代表等活动；（八）依法受理代表辞职和补选代表事项；（九）办理大会闭会期间的其他事项和上级人民代表大会常务委员会委托的工作。
列举事项的分项归属
-/
def check_c2c6ff74b783_20 : Rule :=
  ⟨"乡镇人民代表大会主席团的职权：", .candidate, ["筹备、召集并主持人民代表大会会议", "每年选择若干关系本地区群众切身利益和社会普遍关注的问题，有计划地安排代表听取和讨论本级人民政府的专项工作报告，进行工作评议，对法律、法规实施情况进行检查，开展视察、调研等活动", "检查、监督本级人民代表大会决议、决定的执行情况，并提出意见和建议", "听取和反映代表和人民群众对本级人民政府工作的建议、批评和意见", "决定提请大会审查和批准本级人民政府关于经济和社会发展计划、预算在执行过程中需作部分调整的情况报告", "检查、督促本级人民代表大会代表议案及建议、批评和意见的办理情况", "组织本级人民代表大会代表向原选区选民报告履职情况；依法组建代表小组，指导代表小组建立健全联系选民工作制度，开展代表接待选民、选民评议代表等活动", "依法受理代表辞职和补选代表事项", "办理大会闭会期间的其他事项和上级人民代表大会常务委员会委托的工作"]⟩
theorem rule_c2c6ff74b783_20 (e : Evidence) :
    confirmed check_c2c6ff74b783_20 e = true ↔ e.sameCase = true ∧ e.common check_c2c6ff74b783_20.head = .yes ∧
      (∃ s ∈ check_c2c6ff74b783_20.items, matched check_c2c6ff74b783_20 e s = true) ∧
      (requiresAll check_c2c6ff74b783_20.mode = true → ∀ s ∈ check_c2c6ff74b783_20.items, accounted check_c2c6ff74b783_20 e s = true) :=
  confirmed_iff check_c2c6ff74b783_20 e
set_option maxRecDepth 4096 in
example : tests check_c2c6ff74b783_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第二十二条（节选）　乡镇人民代表大会主席、副主席的职责：（一）召集和主持主席团会议；（二）根据主席团的安排负责大会会议的筹备工作；（三）负责联系本级人民代表大会代表，根据主席团的安排组织代表开展活动；（四）受理、接待本级人民代表大会代表的来信、来访，反映代表和人民群众对本级人民政府工作的建议、批评和意见；（五）检查和督促本级人民代表大会代表建议、批评和意见的办理情况；（六）处理主席团的日常工作。
职责清单中适用项目的记录
-/
def check_c2c6ff74b783_22 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席的职责：", .role, ["召集和主持主席团会议", "根据主席团的安排负责大会会议的筹备工作", "负责联系本级人民代表大会代表，根据主席团的安排组织代表开展活动", "受理、接待本级人民代表大会代表的来信、来访，反映代表和人民群众对本级人民政府工作的建议、批评和意见", "检查和督促本级人民代表大会代表建议、批评和意见的办理情况", "处理主席团的日常工作"]⟩
theorem rule_c2c6ff74b783_22 (e : Evidence) :
    confirmed check_c2c6ff74b783_22 e = true ↔ e.sameCase = true ∧ e.common check_c2c6ff74b783_22.head = .yes ∧
      (∃ s ∈ check_c2c6ff74b783_22.items, matched check_c2c6ff74b783_22 e s = true) ∧
      (requiresAll check_c2c6ff74b783_22.mode = true → ∀ s ∈ check_c2c6ff74b783_22.items, accounted check_c2c6ff74b783_22 e s = true) :=
  confirmed_iff check_c2c6ff74b783_22 e
set_option maxRecDepth 4096 in
example : tests check_c2c6ff74b783_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《安徽省人民代表大会常务委员会立法征求意见工作规定》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c308c5451c0
原文节选
第十一条（节选）　列入省人大常委会会议议程的法规案，在下列重要立法事项上有较大争议的，省人大常委会法制工作委员会根据工作需要，可以引入第三方评估：（一）法规草案的调整范围；（二）法规草案提出的主要制度和重要规范的必要性、可行性；（三）法规草案对自然人、法人和非法人组织权利义务关系的重大调整；（四）法规草案中重要概念的含义；（五）法规草案中的其他重要问题。
列举事项的分项归属
-/
def check_b4219dd11694_11 : Rule :=
  ⟨"列入省人大常委会会议议程的法规案，在下列重要立法事项上有较大争议的，省人大常委会法制工作委员会根据工作需要，可以引入第三方评估：", .candidate, ["法规草案的调整范围", "法规草案提出的主要制度和重要规范的必要性、可行性", "法规草案对自然人、法人和非法人组织权利义务关系的重大调整", "法规草案中重要概念的含义", "法规草案中的其他重要问题"]⟩
theorem rule_b4219dd11694_11 (e : Evidence) :
    confirmed check_b4219dd11694_11 e = true ↔ e.sameCase = true ∧ e.common check_b4219dd11694_11.head = .yes ∧
      (∃ s ∈ check_b4219dd11694_11.items, matched check_b4219dd11694_11 e s = true) ∧
      (requiresAll check_b4219dd11694_11.mode = true → ∀ s ∈ check_b4219dd11694_11.items, accounted check_b4219dd11694_11 e s = true) :=
  confirmed_iff check_b4219dd11694_11 e
set_option maxRecDepth 4096 in
example : tests check_b4219dd11694_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第九条（节选）　下列国家机关、机构和人员可以依法向省人大常委会提出有关重大事项的议案、报告：（一）省人大常委会主任会议；（二）省人民政府，省高级人民法院，省人民检察院；（三）省人民代表大会专门委员会；（四）省人大常委会组成人员五人以上联名；（五）省人大代表十人以上联名。
列举事项的分项归属
-/
def check_5e3c62c7c5ba_9 : Rule :=
  ⟨"下列国家机关、机构和人员可以依法向省人大常委会提出有关重大事项的议案、报告：", .candidate, ["省人大常委会主任会议", "省人民政府，省高级人民法院，省人民检察院", "省人民代表大会专门委员会", "省人大常委会组成人员五人以上联名", "省人大代表十人以上联名"]⟩
theorem rule_5e3c62c7c5ba_9 (e : Evidence) :
    confirmed check_5e3c62c7c5ba_9 e = true ↔ e.sameCase = true ∧ e.common check_5e3c62c7c5ba_9.head = .yes ∧
      (∃ s ∈ check_5e3c62c7c5ba_9.items, matched check_5e3c62c7c5ba_9 e s = true) ∧
      (requiresAll check_5e3c62c7c5ba_9.mode = true → ∀ s ∈ check_5e3c62c7c5ba_9.items, accounted check_5e3c62c7c5ba_9 e s = true) :=
  confirmed_iff check_5e3c62c7c5ba_9 e
set_option maxRecDepth 4096 in
example : tests check_5e3c62c7c5ba_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第三十四条（节选）　下列事项可以作为代表议案提出：（一）制定、修改、废止或者解释地方性法规；（二）改变或者撤销本级人民代表大会常务委员会的不适当的决议、决定；（三）撤销本级人民政府的不适当的决定和命令；（四）对本省政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项和项目作出决定；（五）应当由省人民代表大会决定或者批准的其他事项。
列举事项的分项归属
-/
def check_718df954bca4_34 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["制定、修改、废止或者解释地方性法规", "改变或者撤销本级人民代表大会常务委员会的不适当的决议、决定", "撤销本级人民政府的不适当的决定和命令", "对本省政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项和项目作出决定", "应当由省人民代表大会决定或者批准的其他事项"]⟩
theorem rule_718df954bca4_34 (e : Evidence) :
    confirmed check_718df954bca4_34 e = true ↔ e.sameCase = true ∧ e.common check_718df954bca4_34.head = .yes ∧
      (∃ s ∈ check_718df954bca4_34.items, matched check_718df954bca4_34 e s = true) ∧
      (requiresAll check_718df954bca4_34.mode = true → ∀ s ∈ check_718df954bca4_34.items, accounted check_718df954bca4_34 e s = true) :=
  confirmed_iff check_718df954bca4_34 e
set_option maxRecDepth 4096 in
example : tests check_718df954bca4_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第十四条（节选）　经营者不得利用在交易中的优势地位，从事下列不公平价格行为：（一）强制或者变相强制交易相对人接受交易价格；（二）只收取费用不提供服务，或者所收取的费用与销售的商品或者提供的服务质价不符；（三）在订制和取消计费服务时设置不对等条件；（四）将自身义务转嫁给交易相对人并收取费用；（五）未尽告知义务，单方面收取交易相对人费用；（六）法律、法规禁止的其他不公平价格行为。
列举禁令的行为命中
-/
def check_5ab207dc2548_14 : Rule :=
  ⟨"经营者不得利用在交易中的优势地位，从事下列不公平价格行为：", .prohibited, ["强制或者变相强制交易相对人接受交易价格", "只收取费用不提供服务，或者所收取的费用与销售的商品或者提供的服务质价不符", "在订制和取消计费服务时设置不对等条件", "将自身义务转嫁给交易相对人并收取费用", "未尽告知义务，单方面收取交易相对人费用", "法律、法规禁止的其他不公平价格行为"]⟩
theorem rule_5ab207dc2548_14 (e : Evidence) :
    confirmed check_5ab207dc2548_14 e = true ↔ e.sameCase = true ∧ e.common check_5ab207dc2548_14.head = .yes ∧
      (∃ s ∈ check_5ab207dc2548_14.items, matched check_5ab207dc2548_14 e s = true) ∧
      (requiresAll check_5ab207dc2548_14.mode = true → ∀ s ∈ check_5ab207dc2548_14.items, accounted check_5ab207dc2548_14 e s = true) :=
  confirmed_iff check_5ab207dc2548_14 e
set_option maxRecDepth 4096 in
example : tests check_5ab207dc2548_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第十四条（节选）　企业工会履行下列企业民主管理职责：（一）负责职工代表大会会议筹备和组织工作，提出职工代表选举方案，组织职工选举职工代表，提出职工代表大会建议议题和有关方案；（二）监督检查职工代表大会决议的执行情况和职工代表大会提案的办理情况、企业事务公开情况；（三）建立与职工代表的联系制度，征求职工代表的建议，受理职工代表的申诉，维护职工代表的合法权益；（四）组织职工学习法律法规和相关业务知识，提高职工的素质，鼓励职工就企业经营管理、技术创新、技术改造、企业文化等方面提出合理化建议。
职责清单中适用项目的记录
-/
def check_a57eea822575_14 : Rule :=
  ⟨"企业工会履行下列企业民主管理职责：", .role, ["负责职工代表大会会议筹备和组织工作，提出职工代表选举方案，组织职工选举职工代表，提出职工代表大会建议议题和有关方案", "监督检查职工代表大会决议的执行情况和职工代表大会提案的办理情况、企业事务公开情况", "建立与职工代表的联系制度，征求职工代表的建议，受理职工代表的申诉，维护职工代表的合法权益", "组织职工学习法律法规和相关业务知识，提高职工的素质，鼓励职工就企业经营管理、技术创新、技术改造、企业文化等方面提出合理化建议"]⟩
theorem rule_a57eea822575_14 (e : Evidence) :
    confirmed check_a57eea822575_14 e = true ↔ e.sameCase = true ∧ e.common check_a57eea822575_14.head = .yes ∧
      (∃ s ∈ check_a57eea822575_14.items, matched check_a57eea822575_14 e s = true) ∧
      (requiresAll check_a57eea822575_14.mode = true → ∀ s ∈ check_a57eea822575_14.items, accounted check_a57eea822575_14 e s = true) :=
  confirmed_iff check_a57eea822575_14 e
set_option maxRecDepth 4096 in
example : tests check_a57eea822575_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第六十五条（节选）　在优化营商环境工作中因先行先试，或者进行尚无明确限制的探索性改革，为推动发展而出现过失，或者因政策界限不明确、政策调整未达到预期效果，同时符合以下条件的，可以免责或者减轻责任：（一）决策和实施程序符合规定；（二）个人和单位没有牟取私利；（三）未与其他单位和个人恶意串通，损害公共利益和他人合法权益。
列举事项的分项归属
-/
def check_7582db11e014_65 : Rule :=
  ⟨"在优化营商环境工作中因先行先试，或者进行尚无明确限制的探索性改革，为推动发展而出现过失，或者因政策界限不明确、政策调整未达到预期效果，同时符合以下条件的，可以免责或者减轻责任：", .candidate, ["决策和实施程序符合规定", "个人和单位没有牟取私利", "未与其他单位和个人恶意串通，损害公共利益和他人合法权益"]⟩
theorem rule_7582db11e014_65 (e : Evidence) :
    confirmed check_7582db11e014_65 e = true ↔ e.sameCase = true ∧ e.common check_7582db11e014_65.head = .yes ∧
      (∃ s ∈ check_7582db11e014_65.items, matched check_7582db11e014_65 e s = true) ∧
      (requiresAll check_7582db11e014_65.mode = true → ∀ s ∈ check_7582db11e014_65.items, accounted check_7582db11e014_65 e s = true) :=
  confirmed_iff check_7582db11e014_65 e
set_option maxRecDepth 4096 in
example : tests check_7582db11e014_65 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第十二条（节选）　内部审计机构和内部审计人员按照本单位主要负责人或者权力机构的要求，依法履行职责时享有下列权限：（一）要求被审计对象按时提供有关财政、财务收支计划、预算执行情况、决算、会计报表及相关经济活动的资料和电子数据以及必要的电子计算机技术文档；（二）参加或者列席本单位及所属单位召开的重大投资、资产处置、财政收支和财务收支预算、决算及其他与经济活动有关的会议等；（三）审查财务、会计及经济活动的资料、文件和与审计内容有关的计算机管理信息系统及相关电子数据；（四）对审计事项中的有关问题，依法向有关单位和个人开展调查和询问，取得相关证明材料；（五）对可能被转移、隐匿、篡改、毁灭的有关财务会计及相关经济活动的资料或者资产，报经本单位主要负责人或者权力机构批准，予以暂时封存；（六）对经济活动中的违法、违规行为予以制止，提出纠正、处理意见以及改善管理的建议；（七）经本单位主要负责人或者权力机构批准，公示有关审计情况和结果；（八）对本单位内设机构及所属单位严格遵守财经法规、经济效益显著、贡献突出的集体和个人，向本单位主要负责人或者权力机构提出表彰、奖励的建议。
列举事项的分项归属
-/
def check_403083af73ea_12 : Rule :=
  ⟨"内部审计机构和内部审计人员按照本单位主要负责人或者权力机构的要求，依法履行职责时享有下列权限：", .candidate, ["要求被审计对象按时提供有关财政、财务收支计划、预算执行情况、决算、会计报表及相关经济活动的资料和电子数据以及必要的电子计算机技术文档", "参加或者列席本单位及所属单位召开的重大投资、资产处置、财政收支和财务收支预算、决算及其他与经济活动有关的会议等", "审查财务、会计及经济活动的资料、文件和与审计内容有关的计算机管理信息系统及相关电子数据", "对审计事项中的有关问题，依法向有关单位和个人开展调查和询问，取得相关证明材料", "对可能被转移、隐匿、篡改、毁灭的有关财务会计及相关经济活动的资料或者资产，报经本单位主要负责人或者权力机构批准，予以暂时封存", "对经济活动中的违法、违规行为予以制止，提出纠正、处理意见以及改善管理的建议", "经本单位主要负责人或者权力机构批准，公示有关审计情况和结果", "对本单位内设机构及所属单位严格遵守财经法规、经济效益显著、贡献突出的集体和个人，向本单位主要负责人或者权力机构提出表彰、奖励的建议"]⟩
theorem rule_403083af73ea_12 (e : Evidence) :
    confirmed check_403083af73ea_12 e = true ↔ e.sameCase = true ∧ e.common check_403083af73ea_12.head = .yes ∧
      (∃ s ∈ check_403083af73ea_12.items, matched check_403083af73ea_12 e s = true) ∧
      (requiresAll check_403083af73ea_12.mode = true → ∀ s ∈ check_403083af73ea_12.items, accounted check_403083af73ea_12 e s = true) :=
  confirmed_iff check_403083af73ea_12 e
set_option maxRecDepth 4096 in
example : tests check_403083af73ea_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第六条（节选）　马鞍山市人民政府设立的凌家滩遗址保护管理机构，依法履行以下与遗址保护有关的职责：（一）组织相关保护规划的实施；（二）对涉及遗址的规划建设项目提出意见；（三）负责日常保护和管理；（四）会同有关部门对考古发掘活动实施监督；（五）组织遗址内出土文物的征集、收藏和展示，开展学术研究和交流；（六）其他与遗址保护和利用有关的工作。
职责清单中适用项目的记录
-/
def check_a3468dc7078a_6 : Rule :=
  ⟨"马鞍山市人民政府设立的凌家滩遗址保护管理机构，依法履行以下与遗址保护有关的职责：", .role, ["组织相关保护规划的实施", "对涉及遗址的规划建设项目提出意见", "负责日常保护和管理", "会同有关部门对考古发掘活动实施监督", "组织遗址内出土文物的征集、收藏和展示，开展学术研究和交流", "其他与遗址保护和利用有关的工作"]⟩
theorem rule_a3468dc7078a_6 (e : Evidence) :
    confirmed check_a3468dc7078a_6 e = true ↔ e.sameCase = true ∧ e.common check_a3468dc7078a_6.head = .yes ∧
      (∃ s ∈ check_a3468dc7078a_6.items, matched check_a3468dc7078a_6 e s = true) ∧
      (requiresAll check_a3468dc7078a_6.mode = true → ∀ s ∈ check_a3468dc7078a_6.items, accounted check_a3468dc7078a_6 e s = true) :=
  confirmed_iff check_a3468dc7078a_6 e
set_option maxRecDepth 4096 in
example : tests check_a3468dc7078a_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第十八条（节选）　投标者和投标者、投标者和招标者不得相互串通，采取下列手段以排挤其他竞争对手：（一）招标者之间相互约定，一致抬高或者压低投标报价；（二）招标者之间相互约定，在类似招标项目中轮流以高价位或者低价位中标；（三）投标者之间就标价以外其他事项进行串通，以排挤其他竞争对手；（四）招标者在公开开标前，私下开启标书，并将其他投标人的投标情况告知尚未报送标书的其他投标者，或者协助投标者撤换标书，更改报价；（五）招标者向投标者泄露标底；（六）招标者在要求投标者就其标书澄清事项时，故意暗示或者作引导性提问，以促成该投标者中标；（七）投标者与招标者商定，在公开招标时压低或者抬高标价，中标后再给投标者或者招标者额外补偿；（八）招标者预先内定中标者，在确定中标者时采用不正当的做法决定取舍；（九）投标者通过贿赂等不正当手段，使招标者在审查、评定标书时，对同样的标书实行差别对待；（十）其他相互勾结，以排挤竞争对手公平竞争的行为。
列举禁令的行为命中
-/
def check_9dac0ab1fb2e_18 : Rule :=
  ⟨"投标者和投标者、投标者和招标者不得相互串通，采取下列手段以排挤其他竞争对手：", .prohibited, ["招标者之间相互约定，一致抬高或者压低投标报价", "招标者之间相互约定，在类似招标项目中轮流以高价位或者低价位中标", "投标者之间就标价以外其他事项进行串通，以排挤其他竞争对手", "招标者在公开开标前，私下开启标书，并将其他投标人的投标情况告知尚未报送标书的其他投标者，或者协助投标者撤换标书，更改报价", "招标者向投标者泄露标底", "招标者在要求投标者就其标书澄清事项时，故意暗示或者作引导性提问，以促成该投标者中标", "投标者与招标者商定，在公开招标时压低或者抬高标价，中标后再给投标者或者招标者额外补偿", "招标者预先内定中标者，在确定中标者时采用不正当的做法决定取舍", "投标者通过贿赂等不正当手段，使招标者在审查、评定标书时，对同样的标书实行差别对待", "其他相互勾结，以排挤竞争对手公平竞争的行为"]⟩
theorem rule_9dac0ab1fb2e_18 (e : Evidence) :
    confirmed check_9dac0ab1fb2e_18 e = true ↔ e.sameCase = true ∧ e.common check_9dac0ab1fb2e_18.head = .yes ∧
      (∃ s ∈ check_9dac0ab1fb2e_18.items, matched check_9dac0ab1fb2e_18 e s = true) ∧
      (requiresAll check_9dac0ab1fb2e_18.mode = true → ∀ s ∈ check_9dac0ab1fb2e_18.items, accounted check_9dac0ab1fb2e_18 e s = true) :=
  confirmed_iff check_9dac0ab1fb2e_18 e
set_option maxRecDepth 4096 in
example : tests check_9dac0ab1fb2e_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第六条（节选）　常务委员会监督司法工作的内容：（一）本级司法机关遵守和执行宪法、法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的情况；（二）本级司法机关依法办案、公正司法的情况；（三）本级人民代表大会及其常务委员会选举或者任命的司法机关工作人员依法履职、勤政廉政情况；（四）本级人民代表大会代表提出的有关司法工作的建议、批评、意见的办理情况，以及公民、法人、其他组织提出的申诉、控告、检举的处理情况；（五）依法需要监督的其他事项。
列举事项的分项归属
-/
def check_2610cae826b7_6 : Rule :=
  ⟨"常务委员会监督司法工作的内容：", .candidate, ["本级司法机关遵守和执行宪法、法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的情况", "本级司法机关依法办案、公正司法的情况", "本级人民代表大会及其常务委员会选举或者任命的司法机关工作人员依法履职、勤政廉政情况", "本级人民代表大会代表提出的有关司法工作的建议、批评、意见的办理情况，以及公民、法人、其他组织提出的申诉、控告、检举的处理情况", "依法需要监督的其他事项"]⟩
theorem rule_2610cae826b7_6 (e : Evidence) :
    confirmed check_2610cae826b7_6 e = true ↔ e.sameCase = true ∧ e.common check_2610cae826b7_6.head = .yes ∧
      (∃ s ∈ check_2610cae826b7_6.items, matched check_2610cae826b7_6 e s = true) ∧
      (requiresAll check_2610cae826b7_6.mode = true → ∀ s ∈ check_2610cae826b7_6.items, accounted check_2610cae826b7_6 e s = true) :=
  confirmed_iff check_2610cae826b7_6 e
set_option maxRecDepth 4096 in
example : tests check_2610cae826b7_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第六条（节选）　常务委员会的主要监督对象：（一）本级人民政府、监察委员会、人民法院、人民检察院；（二）本级人民代表大会选举的上一级人民代表大会代表；（三）本级人民代表大会及其常务委员会选举、任命的国家机关工作人员；（四）下一级人民代表大会及其常务委员会。
列举事项的分项归属
-/
def check_4c700194e7f5_6 : Rule :=
  ⟨"常务委员会的主要监督对象：", .candidate, ["本级人民政府、监察委员会、人民法院、人民检察院", "本级人民代表大会选举的上一级人民代表大会代表", "本级人民代表大会及其常务委员会选举、任命的国家机关工作人员", "下一级人民代表大会及其常务委员会"]⟩
theorem rule_4c700194e7f5_6 (e : Evidence) :
    confirmed check_4c700194e7f5_6 e = true ↔ e.sameCase = true ∧ e.common check_4c700194e7f5_6.head = .yes ∧
      (∃ s ∈ check_4c700194e7f5_6.items, matched check_4c700194e7f5_6 e s = true) ∧
      (requiresAll check_4c700194e7f5_6.mode = true → ∀ s ∈ check_4c700194e7f5_6.items, accounted check_4c700194e7f5_6 e s = true) :=
  confirmed_iff check_4c700194e7f5_6 e
set_option maxRecDepth 4096 in
example : tests check_4c700194e7f5_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第七条（节选）　常务委员会在本行政区域内依法实施法律监督的内容：（一）本级人民政府、监察委员会、人民法院、人民检察院遵守和执行宪法、法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的情况；（二）本级人民政府发布的规章以及其他规范性文件；（三）本级监察委员会、人民法院、人民检察院制定的规范性文件；（四）本级人民政府、监察委员会、人民法院、人民检察院依法行政、依法监察、公正司法的情况；（五）下一级人民代表大会及其常务委员会作出的决议、决定；（六）应当由常务委员会实施法律监督的其他事项。
列举事项的分项归属
-/
def check_4c700194e7f5_7 : Rule :=
  ⟨"常务委员会在本行政区域内依法实施法律监督的内容：", .candidate, ["本级人民政府、监察委员会、人民法院、人民检察院遵守和执行宪法、法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的情况", "本级人民政府发布的规章以及其他规范性文件", "本级监察委员会、人民法院、人民检察院制定的规范性文件", "本级人民政府、监察委员会、人民法院、人民检察院依法行政、依法监察、公正司法的情况", "下一级人民代表大会及其常务委员会作出的决议、决定", "应当由常务委员会实施法律监督的其他事项"]⟩
theorem rule_4c700194e7f5_7 (e : Evidence) :
    confirmed check_4c700194e7f5_7 e = true ↔ e.sameCase = true ∧ e.common check_4c700194e7f5_7.head = .yes ∧
      (∃ s ∈ check_4c700194e7f5_7.items, matched check_4c700194e7f5_7 e s = true) ∧
      (requiresAll check_4c700194e7f5_7.mode = true → ∀ s ∈ check_4c700194e7f5_7.items, accounted check_4c700194e7f5_7 e s = true) :=
  confirmed_iff check_4c700194e7f5_7 e
set_option maxRecDepth 4096 in
example : tests check_4c700194e7f5_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第八条（节选）　常务委员会在本行政区域内依法实施工作监督的内容：（一）本级人民代表大会通过的人民政府工作报告、人民法院工作报告、人民检察院工作报告的执行情况；（二）本级人民代表大会批准的国民经济和社会发展规划纲要、计划和预算的执行情况，审查和批准本级决算及国民经济和社会发展规划纲要、计划、预算的调整方案，国有资产管理情况，政府债务管理情况，金融工作情况，审计工作情况，审计查出问题整改情况，以及财政经济领域其他重要事项；（三）本行政区域内政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项和项目；（四）本级人民政府、监察委员会、人民法院、人民检察院履行行政职能、监察职能、审判职能、检察职能的情况；（五）本级人民代表大会代表提出的建议、批评、意见的办理情况，以及公民、法人、其他组织提出的申诉、控告、检举的处理情况；（六）应当由常务委员会实施工作监督的其他事项。
列举事项的分项归属
-/
def check_4c700194e7f5_8 : Rule :=
  ⟨"常务委员会在本行政区域内依法实施工作监督的内容：", .candidate, ["本级人民代表大会通过的人民政府工作报告、人民法院工作报告、人民检察院工作报告的执行情况", "本级人民代表大会批准的国民经济和社会发展规划纲要、计划和预算的执行情况，审查和批准本级决算及国民经济和社会发展规划纲要、计划、预算的调整方案，国有资产管理情况，政府债务管理情况，金融工作情况，审计工作情况，审计查出问题整改情况，以及财政经济领域其他重要事项", "本行政区域内政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族等工作的重大事项和项目", "本级人民政府、监察委员会、人民法院、人民检察院履行行政职能、监察职能、审判职能、检察职能的情况", "本级人民代表大会代表提出的建议、批评、意见的办理情况，以及公民、法人、其他组织提出的申诉、控告、检举的处理情况", "应当由常务委员会实施工作监督的其他事项"]⟩
theorem rule_4c700194e7f5_8 (e : Evidence) :
    confirmed check_4c700194e7f5_8 e = true ↔ e.sameCase = true ∧ e.common check_4c700194e7f5_8.head = .yes ∧
      (∃ s ∈ check_4c700194e7f5_8.items, matched check_4c700194e7f5_8 e s = true) ∧
      (requiresAll check_4c700194e7f5_8.mode = true → ∀ s ∈ check_4c700194e7f5_8.items, accounted check_4c700194e7f5_8 e s = true) :=
  confirmed_iff check_4c700194e7f5_8 e
set_option maxRecDepth 4096 in
example : tests check_4c700194e7f5_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第四十九条（节选）　代表资格审查的主要内容:（一）当选代表是否符合宪法、法律规定的代表的基本条件；（二）选区的选民人数和参加投票的选民人数，出席人民代表大会的代表人数和参加投票选举的代表人数，是否符合法律规定；（三）正式代表候选人的名额是否符合法定的差额比例；（四）选出的代表是否超出选区或者选举单位的应选代表名额；（五）当选代表是否获得法定票数；（六）选举程序是否符合选举法、地方组织法的规定；（七）是否存在破坏选举和其他当选无效的违法行为。
列举事项的分项归属
-/
def check_8238333422ae_49 : Rule :=
  ⟨"代表资格审查的主要内容:", .candidate, ["当选代表是否符合宪法、法律规定的代表的基本条件", "选区的选民人数和参加投票的选民人数，出席人民代表大会的代表人数和参加投票选举的代表人数，是否符合法律规定", "正式代表候选人的名额是否符合法定的差额比例", "选出的代表是否超出选区或者选举单位的应选代表名额", "当选代表是否获得法定票数", "选举程序是否符合选举法、地方组织法的规定", "是否存在破坏选举和其他当选无效的违法行为"]⟩
theorem rule_8238333422ae_49 (e : Evidence) :
    confirmed check_8238333422ae_49 e = true ↔ e.sameCase = true ∧ e.common check_8238333422ae_49.head = .yes ∧
      (∃ s ∈ check_8238333422ae_49.items, matched check_8238333422ae_49 e s = true) ∧
      (requiresAll check_8238333422ae_49.mode = true → ∀ s ∈ check_8238333422ae_49.items, accounted check_8238333422ae_49 e s = true) :=
  confirmed_iff check_8238333422ae_49 e
set_option maxRecDepth 4096 in
example : tests check_8238333422ae_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第三十二条（节选）　申请处理应以书面形式，并载明下列事项：（一）申请人、对方当事人的名称、地址，法定代表人的姓名、职务；（二）申请处理的事项、具体要求和理由，并附争议地块示意图；（三）有关证据及其来源，证人的姓名、工作单位或地址。
列举事项的分项归属
-/
def check_a790cf29f769_32 : Rule :=
  ⟨"申请处理应以书面形式，并载明下列事项：", .candidate, ["申请人、对方当事人的名称、地址，法定代表人的姓名、职务", "申请处理的事项、具体要求和理由，并附争议地块示意图", "有关证据及其来源，证人的姓名、工作单位或地址"]⟩
theorem rule_a790cf29f769_32 (e : Evidence) :
    confirmed check_a790cf29f769_32 e = true ↔ e.sameCase = true ∧ e.common check_a790cf29f769_32.head = .yes ∧
      (∃ s ∈ check_a790cf29f769_32.items, matched check_a790cf29f769_32 e s = true) ∧
      (requiresAll check_a790cf29f769_32.mode = true → ∀ s ∈ check_a790cf29f769_32.items, accounted check_a790cf29f769_32 e s = true) :=
  confirmed_iff check_a790cf29f769_32 e
set_option maxRecDepth 4096 in
example : tests check_a790cf29f769_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第十二条（节选）　居民委员会选举前，居民选举委员会应当对下列表示参加选举的人员进行登记，列入参加选举的居民名单：（一）户籍在本社区的居民；（二）户籍不在本社区但在本社区常住的居民；户籍不在本社区，在本社区工作六个月以上的社区工作者，本人申请参加选举的，由居民选举委员会确认并进行登记。
列举事项的分项归属
-/
def check_3dc27f4d1066_12 : Rule :=
  ⟨"居民委员会选举前，居民选举委员会应当对下列表示参加选举的人员进行登记，列入参加选举的居民名单：", .candidate, ["户籍在本社区的居民", "户籍不在本社区但在本社区常住的居民；户籍不在本社区，在本社区工作六个月以上的社区工作者，本人申请参加选举的，由居民选举委员会确认并进行登记"]⟩
theorem rule_3dc27f4d1066_12 (e : Evidence) :
    confirmed check_3dc27f4d1066_12 e = true ↔ e.sameCase = true ∧ e.common check_3dc27f4d1066_12.head = .yes ∧
      (∃ s ∈ check_3dc27f4d1066_12.items, matched check_3dc27f4d1066_12 e s = true) ∧
      (requiresAll check_3dc27f4d1066_12.mode = true → ∀ s ∈ check_3dc27f4d1066_12.items, accounted check_3dc27f4d1066_12 e s = true) :=
  confirmed_iff check_3dc27f4d1066_12 e
set_option maxRecDepth 4096 in
example : tests check_3dc27f4d1066_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第五十一条（节选）　农村村民新建住宅，其宅基地的面积标准：（一）城郊、农村集镇和圩区，每户不得超过一百六十平方米；（二）淮北平原地区，每户不得超过二百二十平方米；（三）山区和丘陵地区，每户不得超过一百六十平方米；使用荒山、荒地建房的，每户不得超过三百平方米。
列举事项的分项归属
-/
def check_9f8569187095_51 : Rule :=
  ⟨"农村村民新建住宅，其宅基地的面积标准：", .candidate, ["城郊、农村集镇和圩区，每户不得超过一百六十平方米", "淮北平原地区，每户不得超过二百二十平方米", "山区和丘陵地区，每户不得超过一百六十平方米；使用荒山、荒地建房的，每户不得超过三百平方米"]⟩
theorem rule_9f8569187095_51 (e : Evidence) :
    confirmed check_9f8569187095_51 e = true ↔ e.sameCase = true ∧ e.common check_9f8569187095_51.head = .yes ∧
      (∃ s ∈ check_9f8569187095_51.items, matched check_9f8569187095_51 e s = true) ∧
      (requiresAll check_9f8569187095_51.mode = true → ∀ s ∈ check_9f8569187095_51.items, accounted check_9f8569187095_51 e s = true) :=
  confirmed_iff check_9f8569187095_51 e
set_option maxRecDepth 4096 in
example : tests check_9f8569187095_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第三十四条（节选）　审计机关依法进行审计监督时，有权要求被审计单位按照审计机关规定的期限和要求，提供下列与财政收支、财务收支有关的情况和资料：（一）财政收支或者财务收支的报告；（二）在银行和非银行金融机构设立帐户的情况；（三）内部审计机构出具的审计报告和委托社会审计机构出具的审计证明文件；（四）与财政收支或者财务收支有关的计算机应用系统资料；（五）与审计事项有关的其他情况和资料。
列举事项的分项归属
-/
def check_21f3867fc71d_34 : Rule :=
  ⟨"审计机关依法进行审计监督时，有权要求被审计单位按照审计机关规定的期限和要求，提供下列与财政收支、财务收支有关的情况和资料：", .candidate, ["财政收支或者财务收支的报告", "在银行和非银行金融机构设立帐户的情况", "内部审计机构出具的审计报告和委托社会审计机构出具的审计证明文件", "与财政收支或者财务收支有关的计算机应用系统资料", "与审计事项有关的其他情况和资料"]⟩
theorem rule_21f3867fc71d_34 (e : Evidence) :
    confirmed check_21f3867fc71d_34 e = true ↔ e.sameCase = true ∧ e.common check_21f3867fc71d_34.head = .yes ∧
      (∃ s ∈ check_21f3867fc71d_34.items, matched check_21f3867fc71d_34 e s = true) ∧
      (requiresAll check_21f3867fc71d_34.mode = true → ∀ s ∈ check_21f3867fc71d_34.items, accounted check_21f3867fc71d_34 e s = true) :=
  confirmed_iff check_21f3867fc71d_34 e
set_option maxRecDepth 4096 in
example : tests check_21f3867fc71d_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第十八条（节选）　经营者提供商品或者服务，不得有下列侵害消费者自主选择权、公平交易权的行为：（一）强迫消费者购买商品或者接受服务；（二）搭售商品、服务或者附加其他不合理条件；（三）以格式条款、通知、声明、店堂告示等方式，排除或者限制消费者权利，加重消费者责任，减轻或者免除经营者责任；（四）在商品或者服务未标明价格的情况下，收取相应费用；（五）在标价之外加价、虚标价格出售商品或者提供服务；（六）法律、法规、规章规定的其他行为。
列举禁令的行为命中
-/
def check_eb3019d1c5c5_18 : Rule :=
  ⟨"经营者提供商品或者服务，不得有下列侵害消费者自主选择权、公平交易权的行为：", .prohibited, ["强迫消费者购买商品或者接受服务", "搭售商品、服务或者附加其他不合理条件", "以格式条款、通知、声明、店堂告示等方式，排除或者限制消费者权利，加重消费者责任，减轻或者免除经营者责任", "在商品或者服务未标明价格的情况下，收取相应费用", "在标价之外加价、虚标价格出售商品或者提供服务", "法律、法规、规章规定的其他行为"]⟩
theorem rule_eb3019d1c5c5_18 (e : Evidence) :
    confirmed check_eb3019d1c5c5_18 e = true ↔ e.sameCase = true ∧ e.common check_eb3019d1c5c5_18.head = .yes ∧
      (∃ s ∈ check_eb3019d1c5c5_18.items, matched check_eb3019d1c5c5_18 e s = true) ∧
      (requiresAll check_eb3019d1c5c5_18.mode = true → ∀ s ∈ check_eb3019d1c5c5_18.items, accounted check_eb3019d1c5c5_18 e s = true) :=
  confirmed_iff check_eb3019d1c5c5_18 e
set_option maxRecDepth 4096 in
example : tests check_eb3019d1c5c5_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第十条（节选）　计划、财政、水、林业、民政等行政部门的血防职责：（一）计划行政部门根据政府的血防计划将血防工作所需的基本建设投资列入基本建设计划；（二）财政部门负责安排血防经费，研究制定与血防有关的财政政策；（三）水行政部门根据政府的血防计划负责将灭杀钉螺纳入农田水利建设和江河湖泊治理计划并组织实施；（四）林业行政部门根据政府的血防计划编制和实施植树造林抑制钉螺孳生的工程计划；（五）民政部门负责对符合救济条件的血吸虫病人给予生活救济。
职责清单中适用项目的记录
-/
def check_8719fa7cbd7e_10 : Rule :=
  ⟨"计划、财政、水、林业、民政等行政部门的血防职责：", .role, ["计划行政部门根据政府的血防计划将血防工作所需的基本建设投资列入基本建设计划", "财政部门负责安排血防经费，研究制定与血防有关的财政政策", "水行政部门根据政府的血防计划负责将灭杀钉螺纳入农田水利建设和江河湖泊治理计划并组织实施", "林业行政部门根据政府的血防计划编制和实施植树造林抑制钉螺孳生的工程计划", "民政部门负责对符合救济条件的血吸虫病人给予生活救济"]⟩
theorem rule_8719fa7cbd7e_10 (e : Evidence) :
    confirmed check_8719fa7cbd7e_10 e = true ↔ e.sameCase = true ∧ e.common check_8719fa7cbd7e_10.head = .yes ∧
      (∃ s ∈ check_8719fa7cbd7e_10.items, matched check_8719fa7cbd7e_10 e s = true) ∧
      (requiresAll check_8719fa7cbd7e_10.mode = true → ∀ s ∈ check_8719fa7cbd7e_10.items, accounted check_8719fa7cbd7e_10 e s = true) :=
  confirmed_iff check_8719fa7cbd7e_10 e
set_option maxRecDepth 4096 in
example : tests check_8719fa7cbd7e_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第六条（节选）　行政执法监督的内容：（一）行政执法主体的合法性；（二）规范性文件的合法性与适当性；（三）具体行政行为的合法性与适当性；（四）行政执法部门和被授权组织履行法定职责情况；（五）行政执法队伍建设情况；（六）法律、法规规定的应当进行监督的其他事项。
列举事项的分项归属
-/
def check_8caffbd33df9_6 : Rule :=
  ⟨"行政执法监督的内容：", .candidate, ["行政执法主体的合法性", "规范性文件的合法性与适当性", "具体行政行为的合法性与适当性", "行政执法部门和被授权组织履行法定职责情况", "行政执法队伍建设情况", "法律、法规规定的应当进行监督的其他事项"]⟩
theorem rule_8caffbd33df9_6 (e : Evidence) :
    confirmed check_8caffbd33df9_6 e = true ↔ e.sameCase = true ∧ e.common check_8caffbd33df9_6.head = .yes ∧
      (∃ s ∈ check_8caffbd33df9_6.items, matched check_8caffbd33df9_6 e s = true) ∧
      (requiresAll check_8caffbd33df9_6.mode = true → ∀ s ∈ check_8caffbd33df9_6.items, accounted check_8caffbd33df9_6 e s = true) :=
  confirmed_iff check_8caffbd33df9_6 e
set_option maxRecDepth 4096 in
example : tests check_8caffbd33df9_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第三十六条（节选）　预算调整方案审查的重点内容：（一）调整的理由和依据；（二）调整的项目和数额；（三）收支结构调整的合法性和合理性；（四）收支平衡情况。
列举事项的分项归属
-/
def check_b59635758246_36 : Rule :=
  ⟨"预算调整方案审查的重点内容：", .candidate, ["调整的理由和依据", "调整的项目和数额", "收支结构调整的合法性和合理性", "收支平衡情况"]⟩
theorem rule_b59635758246_36 (e : Evidence) :
    confirmed check_b59635758246_36 e = true ↔ e.sameCase = true ∧ e.common check_b59635758246_36.head = .yes ∧
      (∃ s ∈ check_b59635758246_36.items, matched check_b59635758246_36 e s = true) ∧
      (requiresAll check_b59635758246_36.mode = true → ∀ s ∈ check_b59635758246_36.items, accounted check_b59635758246_36 e s = true) :=
  confirmed_iff check_b59635758246_36 e
set_option maxRecDepth 4096 in
example : tests check_b59635758246_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
