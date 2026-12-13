import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《喀什经济开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804ede092ebd
原文节选
第三十七条（节选）　开发区应当制定有关吸引人才、体制内外流动、创业就业等方面的鼓励扶持政策，吸引人才聚集，并享受国家和自治区的下列优惠待遇：(一)对经认定的高层次创新创业人才，参照人才引进计划入选的政策，给予购房补贴、租房补贴，或以租代售等方式进行补助;(二)对在开发区工作的高级人才给予科研经费等方面的扶持;(三)对从事基础教育、医疗卫生、公共服务等相关人员，给予一定额度的开发区津贴。
连续编号分项核对·列举事项的分项归属
-/
def check_71aceb39468a_37 : Rule :=
  ⟨"开发区应当制定有关吸引人才、体制内外流动、创业就业等方面的鼓励扶持政策，吸引人才聚集，并享受国家和自治区的下列优惠待遇：", .candidate, ["对经认定的高层次创新创业人才，参照人才引进计划入选的政策，给予购房补贴、租房补贴，或以租代售等方式进行补助", "对在开发区工作的高级人才给予科研经费等方面的扶持", "对从事基础教育、医疗卫生、公共服务等相关人员，给予一定额度的开发区津贴"]⟩
theorem rule_71aceb39468a_37 (e : Evidence) :
    confirmed check_71aceb39468a_37 e = true ↔ e.sameCase = true ∧ e.common check_71aceb39468a_37.head = .yes ∧
      (∃ s ∈ check_71aceb39468a_37.items, matched check_71aceb39468a_37 e s = true) ∧
      (requiresAll check_71aceb39468a_37.mode = true → ∀ s ∈ check_71aceb39468a_37.items, accounted check_71aceb39468a_37 e s = true) :=
  confirmed_iff check_71aceb39468a_37 e
set_option maxRecDepth 4096 in
example : tests check_71aceb39468a_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第五条（节选）　乡、民族乡、镇人民代表大会行使下列职权：（一）在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行；（二）讨论、决定本行政区域内的政治、经济、教育、科学、文化、卫生、民政、民族、宗教、社会治安、计划生育、环境保护、乡村振兴等工作的重大事项，并通过相应的决议、决定；（三）根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划；（四）审查、批准本行政区域内的财政预算和预算执行情况的报告；（五）选举本级人民代表大会主席、副主席，选举乡长、副乡长，镇长、副镇长；（六）听取、审议本级人民政府的工作报告和主席团的工作报告；（七）撤销本级人民政府不适当的决定和命令；（八）保护社会主义全民所有的财产和集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保持社会稳定；（九）保护各种经济组织的合法权益；（十）保障公民的人身权利、民主权利和其他权利，维护和发展各民族平等、团结、互助、和谐的社会主义民族关系；（十一）保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利；（十二）法律规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_6407868738d0_5 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会行使下列职权：", .candidate, ["在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会决议、决定的遵守和执行", "讨论、决定本行政区域内的政治、经济、教育、科学、文化、卫生、民政、民族、宗教、社会治安、计划生育、环境保护、乡村振兴等工作的重大事项，并通过相应的决议、决定", "根据国家计划，决定本行政区域内的经济、文化事业和公共事业的建设计划", "审查、批准本行政区域内的财政预算和预算执行情况的报告", "选举本级人民代表大会主席、副主席，选举乡长、副乡长，镇长、副镇长", "听取、审议本级人民政府的工作报告和主席团的工作报告", "撤销本级人民政府不适当的决定和命令", "保护社会主义全民所有的财产和集体所有的财产，保护公民私人所有的合法财产，维护社会秩序，保持社会稳定", "保护各种经济组织的合法权益", "保障公民的人身权利、民主权利和其他权利，维护和发展各民族平等、团结、互助、和谐的社会主义民族关系", "保障宪法和法律赋予妇女的男女平等、同工同酬和婚姻自由等各项权利", "法律规定的其他职权"]⟩
theorem rule_6407868738d0_5 (e : Evidence) :
    confirmed check_6407868738d0_5 e = true ↔ e.sameCase = true ∧ e.common check_6407868738d0_5.head = .yes ∧
      (∃ s ∈ check_6407868738d0_5.items, matched check_6407868738d0_5 e s = true) ∧
      (requiresAll check_6407868738d0_5.mode = true → ∀ s ∈ check_6407868738d0_5.items, accounted check_6407868738d0_5 e s = true) :=
  confirmed_iff check_6407868738d0_5 e
set_option maxRecDepth 4096 in
example : tests check_6407868738d0_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第二十九条（节选）　乡、民族乡、镇人民代表大会主席团在闭会期间，选择若干关系本地区群众切身利益和社会普遍关注的问题，有计划地安排代表开展下列活动：（一）听取和讨论本级人民政府的专项工作报告，必要时可以开展专题询问；（二）检查法律、法规以及上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定的实施情况；（三）对本级人民政府和有关单位的工作开展视察和专题调研，视察时可以根据代表要求，安排约见有关国家机关负责人；（四）根据代表要求，联系安排本级或者上级人民代表大会代表持代表证就地进行视察；（五）对本级财政预算的合法性、完整性、可行性，以及重点支出和重大投资项目，进行初步审查；（六）检查、督促本级人民政府和有关单位、组织办理代表建议、批评、意见的情况；（七）定期接待选民和人民群众，以多种方式向原选区选民报告履职情况，回答选民询问，接受选民和人民群众监督；（八）研究代表培训计划，代表活动计划和代表联络站建设；（九）其他依法开展的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_6407868738d0_29 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席团在闭会期间，选择若干关系本地区群众切身利益和社会普遍关注的问题，有计划地安排代表开展下列活动：", .candidate, ["听取和讨论本级人民政府的专项工作报告，必要时可以开展专题询问", "检查法律、法规以及上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定的实施情况", "对本级人民政府和有关单位的工作开展视察和专题调研，视察时可以根据代表要求，安排约见有关国家机关负责人", "根据代表要求，联系安排本级或者上级人民代表大会代表持代表证就地进行视察", "对本级财政预算的合法性、完整性、可行性，以及重点支出和重大投资项目，进行初步审查", "检查、督促本级人民政府和有关单位、组织办理代表建议、批评、意见的情况", "定期接待选民和人民群众，以多种方式向原选区选民报告履职情况，回答选民询问，接受选民和人民群众监督", "研究代表培训计划，代表活动计划和代表联络站建设", "其他依法开展的活动"]⟩
theorem rule_6407868738d0_29 (e : Evidence) :
    confirmed check_6407868738d0_29 e = true ↔ e.sameCase = true ∧ e.common check_6407868738d0_29.head = .yes ∧
      (∃ s ∈ check_6407868738d0_29.items, matched check_6407868738d0_29 e s = true) ∧
      (requiresAll check_6407868738d0_29.mode = true → ∀ s ∈ check_6407868738d0_29.items, accounted check_6407868738d0_29 e s = true) :=
  confirmed_iff check_6407868738d0_29 e
set_option maxRecDepth 4096 in
example : tests check_6407868738d0_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第十六条（节选）　生产者、销售者禁止生产、销售下列产品：（一）不符合保障人体健康和人身、财产安全的国家标准、行业标准、地方标准的产品；（二）掺杂、掺假，以假充真、以次充好或者以不合格产品冒充合格产品；（三）变质、失效的产品；（四）伪造产品产地、生产日期或者失效日期，伪造或者冒用他人厂名、厂址，伪造或者冒用认证标志等质量标志，伪造或者冒用生产许可证编号和商品条码、防伪标志，伪造或者冒用产品质量合格证明的产品。
连续编号分项核对·列举禁令的行为命中
-/
def check_8cdc854803cc_16 : Rule :=
  ⟨"生产者、销售者禁止生产、销售下列产品：", .prohibited, ["不符合保障人体健康和人身、财产安全的国家标准、行业标准、地方标准的产品", "掺杂、掺假，以假充真、以次充好或者以不合格产品冒充合格产品", "变质、失效的产品", "伪造产品产地、生产日期或者失效日期，伪造或者冒用他人厂名、厂址，伪造或者冒用认证标志等质量标志，伪造或者冒用生产许可证编号和商品条码、防伪标志，伪造或者冒用产品质量合格证明的产品"]⟩
theorem rule_8cdc854803cc_16 (e : Evidence) :
    confirmed check_8cdc854803cc_16 e = true ↔ e.sameCase = true ∧ e.common check_8cdc854803cc_16.head = .yes ∧
      (∃ s ∈ check_8cdc854803cc_16.items, matched check_8cdc854803cc_16 e s = true) ∧
      (requiresAll check_8cdc854803cc_16.mode = true → ∀ s ∈ check_8cdc854803cc_16.items, accounted check_8cdc854803cc_16 e s = true) :=
  confirmed_iff check_8cdc854803cc_16 e
set_option maxRecDepth 4096 in
example : tests check_8cdc854803cc_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第六条（节选）　下列情况不应当作为代表建议提出：（一）涉及具体的司法案件和代转人民群众来信的；（二）属于学术探讨、产品推介的；（三）属于检举、申诉、控告的；（四）没有实际内容、缺乏可操作性的；（五）涉及解决代表本人及其亲属个人问题的；（六）其他不应当作为代表建议的。
连续编号分项核对·列举事项的分项归属
-/
def check_2f7eb99c2b52_6 : Rule :=
  ⟨"下列情况不应当作为代表建议提出：", .candidate, ["涉及具体的司法案件和代转人民群众来信的", "属于学术探讨、产品推介的", "属于检举、申诉、控告的", "没有实际内容、缺乏可操作性的", "涉及解决代表本人及其亲属个人问题的", "其他不应当作为代表建议的"]⟩
theorem rule_2f7eb99c2b52_6 (e : Evidence) :
    confirmed check_2f7eb99c2b52_6 e = true ↔ e.sameCase = true ∧ e.common check_2f7eb99c2b52_6.head = .yes ∧
      (∃ s ∈ check_2f7eb99c2b52_6.items, matched check_2f7eb99c2b52_6 e s = true) ∧
      (requiresAll check_2f7eb99c2b52_6.mode = true → ∀ s ∈ check_2f7eb99c2b52_6.items, accounted check_2f7eb99c2b52_6 e s = true) :=
  confirmed_iff check_2f7eb99c2b52_6 e
set_option maxRecDepth 4096 in
example : tests check_2f7eb99c2b52_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第七条（节选）　下列事项不应当作为议案提出：（一）全国人民代表大会及其常务委员会职权范围内的事项；（二）国务院及其所属部门职权范围内的事项；（三）应当由设区的市、自治州、地区及其以下人民代表大会及其常务委员会（人大工作委员会）、人民政府（行政公署）处理的地方事务；（四）监察委员会和人民法院、人民检察院监察权、审判权、检察权范围内的事项；（五）政党、社会团体、事业组织、企业单位和个人的事务；（六）其他不属于自治区人民代表大会及其常务委员会职权范围内的的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_3f47d77c3759_7 : Rule :=
  ⟨"下列事项不应当作为议案提出：", .candidate, ["全国人民代表大会及其常务委员会职权范围内的事项", "国务院及其所属部门职权范围内的事项", "应当由设区的市、自治州、地区及其以下人民代表大会及其常务委员会（人大工作委员会）、人民政府（行政公署）处理的地方事务", "监察委员会和人民法院、人民检察院监察权、审判权、检察权范围内的事项", "政党、社会团体、事业组织、企业单位和个人的事务", "其他不属于自治区人民代表大会及其常务委员会职权范围内的的事项"]⟩
theorem rule_3f47d77c3759_7 (e : Evidence) :
    confirmed check_3f47d77c3759_7 e = true ↔ e.sameCase = true ∧ e.common check_3f47d77c3759_7.head = .yes ∧
      (∃ s ∈ check_3f47d77c3759_7.items, matched check_3f47d77c3759_7 e s = true) ∧
      (requiresAll check_3f47d77c3759_7.mode = true → ∀ s ∈ check_3f47d77c3759_7.items, accounted check_3f47d77c3759_7 e s = true) :=
  confirmed_iff check_3f47d77c3759_7 e
set_option maxRecDepth 4096 in
example : tests check_3f47d77c3759_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第四条（节选）　常务委员会讨论决定重大事项的范围主要有：（一）保证宪法、法律、法规、全国人民代表大会及其常务委员会和自治区人民代表大会决议、决定的遵守和执行的重大措施；（二）国民经济和社会发展五年规划、年度计划的调整方案；（三）上一年度决算和本级预算调整方案；（四）加强社会主义民主法治建设的重大措施；（五）促进民族团结、维护社会稳定的重大措施；（六）推动经济社会高质量发展的重大措施；（七）重要领域和关键环节的重大改革举措；（八）教育科技、医疗卫生、文化体育、劳动就业、社会保障等领域的重大民生事项；（九）加强自然资源和生态环境保护的重大措施；（十）加强国有资产管理的重大措施；（十一）城镇总体规划的编制和修改；（十二）人民代表大会换届选举工作中的重大事项；（十三）对经济社会发展有重大影响的建设项目；（十四）撤销下一级人民代表大会及其常务委员会不适当的决议、决定；（十五）撤销自治区人民政府不适当的决定和命令；（十六）自治区人民代表大会授权常务委员会讨论决定的重大事项；（十七）法律法规规定应当由常务委员会讨论决定或者常务委员会认为需要讨论决定的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_0985764f5aa9_4 : Rule :=
  ⟨"常务委员会讨论决定重大事项的范围主要有：", .candidate, ["保证宪法、法律、法规、全国人民代表大会及其常务委员会和自治区人民代表大会决议、决定的遵守和执行的重大措施", "国民经济和社会发展五年规划、年度计划的调整方案", "上一年度决算和本级预算调整方案", "加强社会主义民主法治建设的重大措施", "促进民族团结、维护社会稳定的重大措施", "推动经济社会高质量发展的重大措施", "重要领域和关键环节的重大改革举措", "教育科技、医疗卫生、文化体育、劳动就业、社会保障等领域的重大民生事项", "加强自然资源和生态环境保护的重大措施", "加强国有资产管理的重大措施", "城镇总体规划的编制和修改", "人民代表大会换届选举工作中的重大事项", "对经济社会发展有重大影响的建设项目", "撤销下一级人民代表大会及其常务委员会不适当的决议、决定", "撤销自治区人民政府不适当的决定和命令", "自治区人民代表大会授权常务委员会讨论决定的重大事项", "法律法规规定应当由常务委员会讨论决定或者常务委员会认为需要讨论决定的其他重大事项"]⟩
theorem rule_0985764f5aa9_4 (e : Evidence) :
    confirmed check_0985764f5aa9_4 e = true ↔ e.sameCase = true ∧ e.common check_0985764f5aa9_4.head = .yes ∧
      (∃ s ∈ check_0985764f5aa9_4.items, matched check_0985764f5aa9_4 e s = true) ∧
      (requiresAll check_0985764f5aa9_4.mode = true → ∀ s ∈ check_0985764f5aa9_4.items, accounted check_0985764f5aa9_4 e s = true) :=
  confirmed_iff check_0985764f5aa9_4 e
set_option maxRecDepth 4096 in
example : tests check_0985764f5aa9_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第十五条（节选）　向常务委员会提出的报告，按照下列程序提出：（一）常务委员会主任会议提出的报告，由常务委员会会议审议；（二）自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院提出的报告，由主任会议决定提请常务委员会会议审议；或者先交有关的专门委员会、常务委员会工作机构审议，提出报告，再由主任会议决定提请常务委员会会议审议；（三）自治区人民代表大会专门委员会提出的报告，由主任会议决定提请常务委员会会议审议。
连续编号分项核对·列举事项的分项归属
-/
def check_0985764f5aa9_15 : Rule :=
  ⟨"向常务委员会提出的报告，按照下列程序提出：", .candidate, ["常务委员会主任会议提出的报告，由常务委员会会议审议", "自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院提出的报告，由主任会议决定提请常务委员会会议审议；或者先交有关的专门委员会、常务委员会工作机构审议，提出报告，再由主任会议决定提请常务委员会会议审议", "自治区人民代表大会专门委员会提出的报告，由主任会议决定提请常务委员会会议审议"]⟩
theorem rule_0985764f5aa9_15 (e : Evidence) :
    confirmed check_0985764f5aa9_15 e = true ↔ e.sameCase = true ∧ e.common check_0985764f5aa9_15.head = .yes ∧
      (∃ s ∈ check_0985764f5aa9_15.items, matched check_0985764f5aa9_15 e s = true) ∧
      (requiresAll check_0985764f5aa9_15.mode = true → ∀ s ∈ check_0985764f5aa9_15.items, accounted check_0985764f5aa9_15 e s = true) :=
  confirmed_iff check_0985764f5aa9_15 e
set_option maxRecDepth 4096 in
example : tests check_0985764f5aa9_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第十四条（节选）　常务委员会举行会议时，下列人员列席会议：（一）自治区人民政府主席或者一位副主席，自治区监察委员会主任或者一位副主任，自治区高级人民法院院长，自治区人民检察院检察长；自治区人民政府有关部门负责人；（二）不是常务委员会组成人员的专门委员会组成人员，常务委员会副秘书长和办事机构、工作机构负责人；（三）下一级人民代表大会常务委员会负责人，派出机构负责人；（四）根据需要邀请的全国人民代表大会代表、自治区人民代表大会代表；（五）主任会议决定的其他有关人员。
连续编号分项核对·列举事项的分项归属
-/
def check_f9fdba8a2601_14 : Rule :=
  ⟨"常务委员会举行会议时，下列人员列席会议：", .candidate, ["自治区人民政府主席或者一位副主席，自治区监察委员会主任或者一位副主任，自治区高级人民法院院长，自治区人民检察院检察长；自治区人民政府有关部门负责人", "不是常务委员会组成人员的专门委员会组成人员，常务委员会副秘书长和办事机构、工作机构负责人", "下一级人民代表大会常务委员会负责人，派出机构负责人", "根据需要邀请的全国人民代表大会代表、自治区人民代表大会代表", "主任会议决定的其他有关人员"]⟩
theorem rule_f9fdba8a2601_14 (e : Evidence) :
    confirmed check_f9fdba8a2601_14 e = true ↔ e.sameCase = true ∧ e.common check_f9fdba8a2601_14.head = .yes ∧
      (∃ s ∈ check_f9fdba8a2601_14.items, matched check_f9fdba8a2601_14 e s = true) ∧
      (requiresAll check_f9fdba8a2601_14.mode = true → ∀ s ∈ check_f9fdba8a2601_14.items, accounted check_f9fdba8a2601_14 e s = true) :=
  confirmed_iff check_f9fdba8a2601_14 e
set_option maxRecDepth 4096 in
example : tests check_f9fdba8a2601_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第三十七条（节选）　基层人民法院及其派出法庭通过以下方式对人民调解进行业务指导：（一）配合司法行政部门开展人民调解员培训工作；（二）通过司法确认等审判活动对人民调解工作进行指导；（三）组织人民调解员旁听审判活动；（四）其他方式对人民调解工作进行业务指导。
连续编号分项核对·列举事项的分项归属
-/
def check_9d83558788e6_37 : Rule :=
  ⟨"基层人民法院及其派出法庭通过以下方式对人民调解进行业务指导：", .candidate, ["配合司法行政部门开展人民调解员培训工作", "通过司法确认等审判活动对人民调解工作进行指导", "组织人民调解员旁听审判活动", "其他方式对人民调解工作进行业务指导"]⟩
theorem rule_9d83558788e6_37 (e : Evidence) :
    confirmed check_9d83558788e6_37 e = true ↔ e.sameCase = true ∧ e.common check_9d83558788e6_37.head = .yes ∧
      (∃ s ∈ check_9d83558788e6_37.items, matched check_9d83558788e6_37 e s = true) ∧
      (requiresAll check_9d83558788e6_37.mode = true → ∀ s ∈ check_9d83558788e6_37.items, accounted check_9d83558788e6_37 e s = true) :=
  confirmed_iff check_9d83558788e6_37 e
set_option maxRecDepth 4096 in
example : tests check_9d83558788e6_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第十六条（节选）　勘察、设计单位应当按照下列要求做好勘察、设计服务：（一）工程开工前，向建设、监理和施工单位进行施工图纸技术交底；（二）按照合同要求在施工现场设立代表处或者派驻设计代表，提供后续服务，及时处理施工中出现的有关问题；（三）工程施工过程中，参与质量事故分析，并对涉及勘察、设计的质量事故，提出适用的技术方案和处理措施；（四）工程验收时，对工程是否符合设计要求提出评价意见；（五）工程完工后，对工程设计质量进行后评估。
连续编号分项核对·列举事项的分项归属
-/
def check_296239ff5565_16 : Rule :=
  ⟨"勘察、设计单位应当按照下列要求做好勘察、设计服务：", .candidate, ["工程开工前，向建设、监理和施工单位进行施工图纸技术交底", "按照合同要求在施工现场设立代表处或者派驻设计代表，提供后续服务，及时处理施工中出现的有关问题", "工程施工过程中，参与质量事故分析，并对涉及勘察、设计的质量事故，提出适用的技术方案和处理措施", "工程验收时，对工程是否符合设计要求提出评价意见", "工程完工后，对工程设计质量进行后评估"]⟩
theorem rule_296239ff5565_16 (e : Evidence) :
    confirmed check_296239ff5565_16 e = true ↔ e.sameCase = true ∧ e.common check_296239ff5565_16.head = .yes ∧
      (∃ s ∈ check_296239ff5565_16.items, matched check_296239ff5565_16 e s = true) ∧
      (requiresAll check_296239ff5565_16.mode = true → ∀ s ∈ check_296239ff5565_16.items, accounted check_296239ff5565_16 e s = true) :=
  confirmed_iff check_296239ff5565_16 e
set_option maxRecDepth 4096 in
example : tests check_296239ff5565_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二十五条（节选）　任何组织和个人不得实施下列行为：（一）胁迫、诱骗或者以宗教的名义阻碍、干涉适龄学生接受高中阶段教育，致使其失学、辍学；（二）在学校传播宗教思想、组织宗教活动；（三）谩骂、侮辱、威胁、殴打教职员工和学生；（四）其他干预、妨碍适龄学生入学或者扰乱学校正常教学秩序的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_b0c8c12349de_25 : Rule :=
  ⟨"任何组织和个人不得实施下列行为：", .prohibited, ["胁迫、诱骗或者以宗教的名义阻碍、干涉适龄学生接受高中阶段教育，致使其失学、辍学", "在学校传播宗教思想、组织宗教活动", "谩骂、侮辱、威胁、殴打教职员工和学生", "其他干预、妨碍适龄学生入学或者扰乱学校正常教学秩序的行为"]⟩
theorem rule_b0c8c12349de_25 (e : Evidence) :
    confirmed check_b0c8c12349de_25 e = true ↔ e.sameCase = true ∧ e.common check_b0c8c12349de_25.head = .yes ∧
      (∃ s ∈ check_b0c8c12349de_25.items, matched check_b0c8c12349de_25 e s = true) ∧
      (requiresAll check_b0c8c12349de_25.mode = true → ∀ s ∈ check_b0c8c12349de_25.items, accounted check_b0c8c12349de_25 e s = true) :=
  confirmed_iff check_b0c8c12349de_25 e
set_option maxRecDepth 4096 in
example : tests check_b0c8c12349de_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第七条（节选）　国有企业、集体企业及其控股的企业，应当公开下列事项：（一）发展规划，投资、融资、生产经营重大决策和重大技术改造方案；（二）改制、兼并、重组、租赁、承包、破产、拍卖方案，职工裁员分流安置方案；（三）年度生产经营目标及经营状况，财务预决算、贷款、担保、大额资金使用情况，基本建设方案、工程建设项目的招投标，大宗物资采购供应，经济责任制落实情况，承包租赁合同执行情况；（四）重要规章制度的制定、修改和废止情况；（五）劳动合同、集体合同和工资集体协议的订立、履行、变更、解除或者终止情况；（六）职工工资、奖金、晋级方案，职工养老、失业、医疗、工伤、生育等社会保险费缴纳情况，住房公积金缴纳情况；（七）专业技术职称评聘，评选先进条件、数量和结果，职工招聘解聘和奖惩情况；（八）劳动安全卫生、劳动保护、劳动定额、环境保护和职业病防治等措施，职工培训计划，企业公积金的使用方案；（九）民主评议高层管理人员情况，中高层管理人员任期经济责任制考核、审计结果，中层管理人员、重要岗位人员的选聘和任用情况；（十）中高层管理人员工资（年薪）、奖金、津补贴、兼职、持有本单位股权、出国出境、培训考察费用支出情况；（十一）年度业务招待费使用情况；（十二）法律法规规定和职工（代表）大会决定需要公开的其他事项。
连续编号分项核对·逐项要求的履行记录
-/
def check_fcf4b47e77f3_7 : Rule :=
  ⟨"国有企业、集体企业及其控股的企业，应当公开下列事项：", .duty, ["发展规划，投资、融资、生产经营重大决策和重大技术改造方案", "改制、兼并、重组、租赁、承包、破产、拍卖方案，职工裁员分流安置方案", "年度生产经营目标及经营状况，财务预决算、贷款、担保、大额资金使用情况，基本建设方案、工程建设项目的招投标，大宗物资采购供应，经济责任制落实情况，承包租赁合同执行情况", "重要规章制度的制定、修改和废止情况", "劳动合同、集体合同和工资集体协议的订立、履行、变更、解除或者终止情况", "职工工资、奖金、晋级方案，职工养老、失业、医疗、工伤、生育等社会保险费缴纳情况，住房公积金缴纳情况", "专业技术职称评聘，评选先进条件、数量和结果，职工招聘解聘和奖惩情况", "劳动安全卫生、劳动保护、劳动定额、环境保护和职业病防治等措施，职工培训计划，企业公积金的使用方案", "民主评议高层管理人员情况，中高层管理人员任期经济责任制考核、审计结果，中层管理人员、重要岗位人员的选聘和任用情况", "中高层管理人员工资（年薪）、奖金、津补贴、兼职、持有本单位股权、出国出境、培训考察费用支出情况", "年度业务招待费使用情况", "法律法规规定和职工（代表）大会决定需要公开的其他事项"]⟩
theorem rule_fcf4b47e77f3_7 (e : Evidence) :
    confirmed check_fcf4b47e77f3_7 e = true ↔ e.sameCase = true ∧ e.common check_fcf4b47e77f3_7.head = .yes ∧
      (∃ s ∈ check_fcf4b47e77f3_7.items, matched check_fcf4b47e77f3_7 e s = true) ∧
      (requiresAll check_fcf4b47e77f3_7.mode = true → ∀ s ∈ check_fcf4b47e77f3_7.items, accounted check_fcf4b47e77f3_7 e s = true) :=
  confirmed_iff check_fcf4b47e77f3_7 e
set_option maxRecDepth 4096 in
example : tests check_fcf4b47e77f3_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第九条（节选）　非公有制企业和民办非企业单位应当公开下列事项：（一）发展规划；（二）制定、修改涉及职工切身利益的规章制度；（三）劳动合同、集体合同和工资集体协议的订立、履行、变更、解除或者终止情况；（四）职工养老、失业、医疗、工伤、生育等社会保险费及住房公积金缴纳和福利费用情况；（五）职工培训、劳动安全卫生、劳动保护、劳动定额、环境保护、职业病防治情况；（六）工会经费的拨缴情况；（七）工会与企业经营者经过协商同意公开的事项；（八）法律法规规定公开的其他事项。
连续编号分项核对·逐项要求的履行记录
-/
def check_fcf4b47e77f3_9 : Rule :=
  ⟨"非公有制企业和民办非企业单位应当公开下列事项：", .duty, ["发展规划", "制定、修改涉及职工切身利益的规章制度", "劳动合同、集体合同和工资集体协议的订立、履行、变更、解除或者终止情况", "职工养老、失业、医疗、工伤、生育等社会保险费及住房公积金缴纳和福利费用情况", "职工培训、劳动安全卫生、劳动保护、劳动定额、环境保护、职业病防治情况", "工会经费的拨缴情况", "工会与企业经营者经过协商同意公开的事项", "法律法规规定公开的其他事项"]⟩
theorem rule_fcf4b47e77f3_9 (e : Evidence) :
    confirmed check_fcf4b47e77f3_9 e = true ↔ e.sameCase = true ∧ e.common check_fcf4b47e77f3_9.head = .yes ∧
      (∃ s ∈ check_fcf4b47e77f3_9.items, matched check_fcf4b47e77f3_9 e s = true) ∧
      (requiresAll check_fcf4b47e77f3_9.mode = true → ∀ s ∈ check_fcf4b47e77f3_9.items, accounted check_fcf4b47e77f3_9 e s = true) :=
  confirmed_iff check_fcf4b47e77f3_9 e
set_option maxRecDepth 4096 in
example : tests check_fcf4b47e77f3_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第十条（节选）　下列领域可以编制专项规划：（一）农业、林业、畜牧业、水利、工业、能源、交通、通信、信息化应用、商贸流通等产业发展和基础设施建设；（二）土地、水、煤炭、矿产、石油、天然气等重要资源的开发利用和保护；（三）生态建设、环境保护、资源节约、循环经济、应对气候变化、低碳经济、防灾减灾、应急能力建设；（四）教育、科技、文化、卫生、旅游、体育、民政、人力资源和社会保障等公共事业和公共服务；（五）城镇和新农村建设；（六）体制改革和对外开放；（七）法律、法规规定和自治区确定的其他领域。
连续编号分项核对·列举事项的分项归属
-/
def check_5d7268523e8a_10 : Rule :=
  ⟨"下列领域可以编制专项规划：", .candidate, ["农业、林业、畜牧业、水利、工业、能源、交通、通信、信息化应用、商贸流通等产业发展和基础设施建设", "土地、水、煤炭、矿产、石油、天然气等重要资源的开发利用和保护", "生态建设、环境保护、资源节约、循环经济、应对气候变化、低碳经济、防灾减灾、应急能力建设", "教育、科技、文化、卫生、旅游、体育、民政、人力资源和社会保障等公共事业和公共服务", "城镇和新农村建设", "体制改革和对外开放", "法律、法规规定和自治区确定的其他领域"]⟩
theorem rule_5d7268523e8a_10 (e : Evidence) :
    confirmed check_5d7268523e8a_10 e = true ↔ e.sameCase = true ∧ e.common check_5d7268523e8a_10.head = .yes ∧
      (∃ s ∈ check_5d7268523e8a_10.items, matched check_5d7268523e8a_10 e s = true) ∧
      (requiresAll check_5d7268523e8a_10.mode = true → ∀ s ∈ check_5d7268523e8a_10.items, accounted check_5d7268523e8a_10 e s = true) :=
  confirmed_iff check_5d7268523e8a_10 e
set_option maxRecDepth 4096 in
example : tests check_5d7268523e8a_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第二十九条（节选）　司法鉴定人执业享有下列权利：（一）了解、查阅与司法鉴定事项有关的情况和资料，询问与司法鉴定事项有关的当事人、证人等；（二）要求委托人无偿提供司法鉴定所需鉴定材料；（三）进行司法鉴定所必需的检验、检查和模拟实验；（四）拒绝接受不合法、不具备司法鉴定条件或者超出登记的执业类别的鉴定委托；（五）拒绝解决、回答与司法鉴定无关的问题；（六）与其他司法鉴定人意见不一致时，可以保留不同意见；（七）参加司法鉴定教育培训；（八）获得合法报酬；（九）法律、法规、规章规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_4a59f2d6ac94_29 : Rule :=
  ⟨"司法鉴定人执业享有下列权利：", .candidate, ["了解、查阅与司法鉴定事项有关的情况和资料，询问与司法鉴定事项有关的当事人、证人等", "要求委托人无偿提供司法鉴定所需鉴定材料", "进行司法鉴定所必需的检验、检查和模拟实验", "拒绝接受不合法、不具备司法鉴定条件或者超出登记的执业类别的鉴定委托", "拒绝解决、回答与司法鉴定无关的问题", "与其他司法鉴定人意见不一致时，可以保留不同意见", "参加司法鉴定教育培训", "获得合法报酬", "法律、法规、规章规定的其他权利"]⟩
theorem rule_4a59f2d6ac94_29 (e : Evidence) :
    confirmed check_4a59f2d6ac94_29 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_29.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_29.items, matched check_4a59f2d6ac94_29 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_29.mode = true → ∀ s ∈ check_4a59f2d6ac94_29.items, accounted check_4a59f2d6ac94_29 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_29 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三十五条（节选）　有下列情形之一的，司法鉴定机构不得受理：（一）委托鉴定事项超出本机构司法鉴定业务范围；（二）发现鉴定材料不真实、不完整、不充分或者取得方式不合法；（三）鉴定用途不合法或者违背社会公德；（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范；（五）鉴定要求超出本机构技术条件或者鉴定能力；（六）委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定；（七）司法鉴定机构或者设立司法鉴定机构的法人或者其他组织是所涉案件当事人；（八）司法鉴定机构法定代表人或者负责人与所涉案件、当事人有利害关系；（九）法律、法规、规章规定不得受理的其他情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_4a59f2d6ac94_35 : Rule :=
  ⟨"有下列情形之一的，司法鉴定机构不得受理：", .prohibited, ["委托鉴定事项超出本机构司法鉴定业务范围", "发现鉴定材料不真实、不完整、不充分或者取得方式不合法", "鉴定用途不合法或者违背社会公德", "鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范", "鉴定要求超出本机构技术条件或者鉴定能力", "委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定", "司法鉴定机构或者设立司法鉴定机构的法人或者其他组织是所涉案件当事人", "司法鉴定机构法定代表人或者负责人与所涉案件、当事人有利害关系", "法律、法规、规章规定不得受理的其他情形"]⟩
theorem rule_4a59f2d6ac94_35 (e : Evidence) :
    confirmed check_4a59f2d6ac94_35 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_35.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_35.items, matched check_4a59f2d6ac94_35 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_35.mode = true → ∀ s ∈ check_4a59f2d6ac94_35.items, accounted check_4a59f2d6ac94_35 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_35 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四十一条（节选）　有下列情形之一的，司法鉴定机构应当中止鉴定，并及时书面告知委托人：（一）被鉴定人或者鉴定材料处于不稳定状态，可能影响鉴定意见；（二）被鉴定人不能在规定的时间、地点接受检验；（三）因特殊检验需预约时间或者等待检验结果；（四）需要补充或者重新提取鉴定材料；（五）法律、法规、规章规定的其他需要中止鉴定的情形。
连续编号分项核对·择一事由的触发
-/
def check_4a59f2d6ac94_41 : Rule :=
  ⟨"有下列情形之一的，司法鉴定机构应当中止鉴定，并及时书面告知委托人：", .reason, ["被鉴定人或者鉴定材料处于不稳定状态，可能影响鉴定意见", "被鉴定人不能在规定的时间、地点接受检验", "因特殊检验需预约时间或者等待检验结果", "需要补充或者重新提取鉴定材料", "法律、法规、规章规定的其他需要中止鉴定的情形"]⟩
theorem rule_4a59f2d6ac94_41 (e : Evidence) :
    confirmed check_4a59f2d6ac94_41 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_41.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_41.items, matched check_4a59f2d6ac94_41 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_41.mode = true → ∀ s ∈ check_4a59f2d6ac94_41.items, accounted check_4a59f2d6ac94_41 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_41 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第六十二条（节选）　司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门或者州、市（地）人民政府（行政公署）司法行政部门依法责令改正，给予警告，可以并处一万元以上三万元以下罚款：（一）同时在两个以上司法鉴定机构执业；（二）超出登记的执业类别执业；（三）私自接受司法鉴定委托；（四）违反保密和回避规定；（五）无正当理由拒绝接受司法行政机关监督、检查或者向其提供虚假材料；（六）法律、法规、规章规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_4a59f2d6ac94_62 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门或者州、市（地）人民政府（行政公署）司法行政部门依法责令改正，给予警告，可以并处一万元以上三万元以下罚款：", .reason, ["同时在两个以上司法鉴定机构执业", "超出登记的执业类别执业", "私自接受司法鉴定委托", "违反保密和回避规定", "无正当理由拒绝接受司法行政机关监督、检查或者向其提供虚假材料", "法律、法规、规章规定的其他情形"]⟩
theorem rule_4a59f2d6ac94_62 (e : Evidence) :
    confirmed check_4a59f2d6ac94_62 e = true ↔ e.sameCase = true ∧ e.common check_4a59f2d6ac94_62.head = .yes ∧
      (∃ s ∈ check_4a59f2d6ac94_62.items, matched check_4a59f2d6ac94_62 e s = true) ∧
      (requiresAll check_4a59f2d6ac94_62.mode = true → ∀ s ∈ check_4a59f2d6ac94_62.items, accounted check_4a59f2d6ac94_62 e s = true) :=
  confirmed_iff check_4a59f2d6ac94_62 e
set_option maxRecDepth 4096 in
example : tests check_4a59f2d6ac94_62 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第二十一条（节选）　对规范性文件进行审查，应当重点审查是否存在以下情形：（一）与党中央的重大决策部署不相符或者与国家重大改革方向不一致；（二）违反法律、法规以及上级或者本级人民代表大会及其常务委员会的决议、决定规定；（三）超越权限，限制、减损、剥夺公民、法人和其他组织的合法权利或者增加其义务，增加或者扩充国家机关的权力或者缩减其责任；（四）违法设定行政许可、行政处罚、行政强制或者行政收费；（五）违反法定程序；（六）采取的措施与其目的不符合比例原则；（七）因现实情况发生重大变化而不宜继续施行；（八）同一层级的规范性文件之间对同一事项规定不一致，严重影响规范性文件适用；（九）明显违背社会主义核心价值观和公序良俗；（十）其他违反法律、法规规定或者明显不适当的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_b10fe4d451d5_21 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查是否存在以下情形：", .candidate, ["与党中央的重大决策部署不相符或者与国家重大改革方向不一致", "违反法律、法规以及上级或者本级人民代表大会及其常务委员会的决议、决定规定", "超越权限，限制、减损、剥夺公民、法人和其他组织的合法权利或者增加其义务，增加或者扩充国家机关的权力或者缩减其责任", "违法设定行政许可、行政处罚、行政强制或者行政收费", "违反法定程序", "采取的措施与其目的不符合比例原则", "因现实情况发生重大变化而不宜继续施行", "同一层级的规范性文件之间对同一事项规定不一致，严重影响规范性文件适用", "明显违背社会主义核心价值观和公序良俗", "其他违反法律、法规规定或者明显不适当的情形"]⟩
theorem rule_b10fe4d451d5_21 (e : Evidence) :
    confirmed check_b10fe4d451d5_21 e = true ↔ e.sameCase = true ∧ e.common check_b10fe4d451d5_21.head = .yes ∧
      (∃ s ∈ check_b10fe4d451d5_21.items, matched check_b10fe4d451d5_21 e s = true) ∧
      (requiresAll check_b10fe4d451d5_21.mode = true → ∀ s ∈ check_b10fe4d451d5_21.items, accounted check_b10fe4d451d5_21 e s = true) :=
  confirmed_iff check_b10fe4d451d5_21 e
set_option maxRecDepth 4096 in
example : tests check_b10fe4d451d5_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第十八条（节选）　市场开办者或者市场服务管理机构应当履行以下职责：（一）遵守有关市场的法律、法规、规章，建立有关市场经营、管理、服务及治安、消防、计划生育、环境卫生等制度，接受有关行政管理部门的监督；（二）负责市场内经营、安全、消防等设施的建设、维护和更新改造，保证相关设备处于完好状态；（三）在市场设立投诉点，设置法定、合格的免费复检计量器具；（四）为经营者、消费者提供市场信息；（五）加强内部管理，教育工作人员遵纪守法、文明管理；（六）对市场经营者制售假冒伪劣商品和其他扰乱市场经营秩序的行为予以制止或及时向有关部门报告；（七）开展有关法律、法规、政策的宣传，组织经营者开展文明经营活动，做好市场商品交易的各项统计工作；（八）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_d1a373923578_18 : Rule :=
  ⟨"市场开办者或者市场服务管理机构应当履行以下职责：", .role, ["遵守有关市场的法律、法规、规章，建立有关市场经营、管理、服务及治安、消防、计划生育、环境卫生等制度，接受有关行政管理部门的监督", "负责市场内经营、安全、消防等设施的建设、维护和更新改造，保证相关设备处于完好状态", "在市场设立投诉点，设置法定、合格的免费复检计量器具", "为经营者、消费者提供市场信息", "加强内部管理，教育工作人员遵纪守法、文明管理", "对市场经营者制售假冒伪劣商品和其他扰乱市场经营秩序的行为予以制止或及时向有关部门报告", "开展有关法律、法规、政策的宣传，组织经营者开展文明经营活动，做好市场商品交易的各项统计工作", "法律、法规规定的其他职责"]⟩
theorem rule_d1a373923578_18 (e : Evidence) :
    confirmed check_d1a373923578_18 e = true ↔ e.sameCase = true ∧ e.common check_d1a373923578_18.head = .yes ∧
      (∃ s ∈ check_d1a373923578_18.items, matched check_d1a373923578_18 e s = true) ∧
      (requiresAll check_d1a373923578_18.mode = true → ∀ s ∈ check_d1a373923578_18.items, accounted check_d1a373923578_18 e s = true) :=
  confirmed_iff check_d1a373923578_18 e
set_option maxRecDepth 4096 in
example : tests check_d1a373923578_18 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第五条（节选）　地质灾害防治工作，坚持下列原则：（一）以人为本、科学防治；（二）全面规划、突出重点；（三）预防为主、避让与治理相结合；（四）专群结合、群测群防；（五）谁引发、谁治理。
连续编号分项核对·列举事项的分项归属
-/
def check_0f91cdb3f4e2_5 : Rule :=
  ⟨"地质灾害防治工作，坚持下列原则：", .candidate, ["以人为本、科学防治", "全面规划、突出重点", "预防为主、避让与治理相结合", "专群结合、群测群防", "谁引发、谁治理"]⟩
theorem rule_0f91cdb3f4e2_5 (e : Evidence) :
    confirmed check_0f91cdb3f4e2_5 e = true ↔ e.sameCase = true ∧ e.common check_0f91cdb3f4e2_5.head = .yes ∧
      (∃ s ∈ check_0f91cdb3f4e2_5.items, matched check_0f91cdb3f4e2_5 e s = true) ∧
      (requiresAll check_0f91cdb3f4e2_5.mode = true → ∀ s ∈ check_0f91cdb3f4e2_5.items, accounted check_0f91cdb3f4e2_5 e s = true) :=
  confirmed_iff check_0f91cdb3f4e2_5 e
set_option maxRecDepth 4096 in
example : tests check_0f91cdb3f4e2_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第二十二条（节选）　下列地质遗迹应当予以保护：（一）具有科学研究价值的地质构造、地质剖面、人类史前古生物化石分布区；（二）具有科学研究和观赏价值的沙漠、戈壁、岩溶、风蚀、冰川、石林等奇特地质地貌景观；（三）具有特殊科学研究和观赏价值的岩石、矿物、宝玉石的典型产地；（四）具有独特医疗、保健作用或者科学研究价值的温泉、矿泉、泥泉等；（五）具有科学研究价值的地裂缝、地面塌陷、崩塌、滑坡、泥石流等地质灾害遗迹；（六）需要保护的其他地质遗迹。
连续编号分项核对·列举事项的分项归属
-/
def check_5338eb723ebe_22 : Rule :=
  ⟨"下列地质遗迹应当予以保护：", .candidate, ["具有科学研究价值的地质构造、地质剖面、人类史前古生物化石分布区", "具有科学研究和观赏价值的沙漠、戈壁、岩溶、风蚀、冰川、石林等奇特地质地貌景观", "具有特殊科学研究和观赏价值的岩石、矿物、宝玉石的典型产地", "具有独特医疗、保健作用或者科学研究价值的温泉、矿泉、泥泉等", "具有科学研究价值的地裂缝、地面塌陷、崩塌、滑坡、泥石流等地质灾害遗迹", "需要保护的其他地质遗迹"]⟩
theorem rule_5338eb723ebe_22 (e : Evidence) :
    confirmed check_5338eb723ebe_22 e = true ↔ e.sameCase = true ∧ e.common check_5338eb723ebe_22.head = .yes ∧
      (∃ s ∈ check_5338eb723ebe_22.items, matched check_5338eb723ebe_22 e s = true) ∧
      (requiresAll check_5338eb723ebe_22.mode = true → ∀ s ∈ check_5338eb723ebe_22.items, accounted check_5338eb723ebe_22 e s = true) :=
  confirmed_iff check_5338eb723ebe_22 e
set_option maxRecDepth 4096 in
example : tests check_5338eb723ebe_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二十一条（节选）　禁止对坎儿井实施下列行为：（一）破坏附属于坎儿井竖井的堆土；（二）在坎儿井竖井中通过安装水泵等抽水设施取水；（三）向坎儿井暗渠、龙口（出水口）、明渠、蓄水池倾倒工业废渣、城镇垃圾和其他废弃物；（四）通过暗管、渗井、渗坑、灌注、裂隙等方式排放污染物；（五）其他破坏坎儿井的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_b4af8d981ad3_21 : Rule :=
  ⟨"禁止对坎儿井实施下列行为：", .prohibited, ["破坏附属于坎儿井竖井的堆土", "在坎儿井竖井中通过安装水泵等抽水设施取水", "向坎儿井暗渠、龙口（出水口）、明渠、蓄水池倾倒工业废渣、城镇垃圾和其他废弃物", "通过暗管、渗井、渗坑、灌注、裂隙等方式排放污染物", "其他破坏坎儿井的行为"]⟩
theorem rule_b4af8d981ad3_21 (e : Evidence) :
    confirmed check_b4af8d981ad3_21 e = true ↔ e.sameCase = true ∧ e.common check_b4af8d981ad3_21.head = .yes ∧
      (∃ s ∈ check_b4af8d981ad3_21.items, matched check_b4af8d981ad3_21 e s = true) ∧
      (requiresAll check_b4af8d981ad3_21.mode = true → ∀ s ∈ check_b4af8d981ad3_21.items, accounted check_b4af8d981ad3_21 e s = true) :=
  confirmed_iff check_b4af8d981ad3_21 e
set_option maxRecDepth 4096 in
example : tests check_b4af8d981ad3_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三十二条（节选）　初始登记申请应当提交下列文件：（一）建设用地规划和建设工程规划批准文件及附图；（二）国有土地使用权证或者土地使用权来源证明；（三）规划、公安消防、环保等部门出具的竣工认可文件或者准许使用文件；（四）依法应当组织竣工验收的，需提交房屋竣工验收合格证明；（五）房屋面积测绘报告、分层分户平面图；（六）法律、法规规定的其他文件。
连续编号分项核对·逐项要求的履行记录
-/
def check_9305dbd0e8f0_32 : Rule :=
  ⟨"初始登记申请应当提交下列文件：", .duty, ["建设用地规划和建设工程规划批准文件及附图", "国有土地使用权证或者土地使用权来源证明", "规划、公安消防、环保等部门出具的竣工认可文件或者准许使用文件", "依法应当组织竣工验收的，需提交房屋竣工验收合格证明", "房屋面积测绘报告、分层分户平面图", "法律、法规规定的其他文件"]⟩
theorem rule_9305dbd0e8f0_32 (e : Evidence) :
    confirmed check_9305dbd0e8f0_32 e = true ↔ e.sameCase = true ∧ e.common check_9305dbd0e8f0_32.head = .yes ∧
      (∃ s ∈ check_9305dbd0e8f0_32.items, matched check_9305dbd0e8f0_32 e s = true) ∧
      (requiresAll check_9305dbd0e8f0_32.mode = true → ∀ s ∈ check_9305dbd0e8f0_32.items, accounted check_9305dbd0e8f0_32 e s = true) :=
  confirmed_iff check_9305dbd0e8f0_32 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_32 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第四十二条（节选）　他项权登记申请有下列情形之一的，登记机构应当作出不予登记的决定：（一）以用于教育、医疗、市政等公益性事业的房屋设定抵押的；（二）在抵押合同中约定抵押期满抵押权人未受清偿时，房屋所有权转移为抵押权人所有的；（三）租赁期限超出20年的；（四）法律、法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_9305dbd0e8f0_42 : Rule :=
  ⟨"他项权登记申请有下列情形之一的，登记机构应当作出不予登记的决定：", .reason, ["以用于教育、医疗、市政等公益性事业的房屋设定抵押的", "在抵押合同中约定抵押期满抵押权人未受清偿时，房屋所有权转移为抵押权人所有的", "租赁期限超出20年的", "法律、法规规定的其他情形"]⟩
theorem rule_9305dbd0e8f0_42 (e : Evidence) :
    confirmed check_9305dbd0e8f0_42 e = true ↔ e.sameCase = true ∧ e.common check_9305dbd0e8f0_42.head = .yes ∧
      (∃ s ∈ check_9305dbd0e8f0_42.items, matched check_9305dbd0e8f0_42 e s = true) ∧
      (requiresAll check_9305dbd0e8f0_42.mode = true → ∀ s ∈ check_9305dbd0e8f0_42.items, accounted check_9305dbd0e8f0_42 e s = true) :=
  confirmed_iff check_9305dbd0e8f0_42 e
set_option maxRecDepth 4096 in
example : tests check_9305dbd0e8f0_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三十七条（节选）　生活垃圾按照下列规定分类处理：（一）可回收物采用资源化回收、利用方式处理；（二）厨余垃圾采用堆肥、厌氧产沼、生化处理等方式进行资源化利用或者无害化处理；（三）有害垃圾按照国家和自治区有关规定进行无害化处理，属于危险废物的，应当按照危险废物的相关规定处理；（四）其他垃圾采用焚烧等方式进行资源化利用和无害化处理；（五）法律、法规和规章规定的其他处理方式。
连续编号分项核对·列举事项的分项归属
-/
def check_75d4392dc205_37 : Rule :=
  ⟨"生活垃圾按照下列规定分类处理：", .candidate, ["可回收物采用资源化回收、利用方式处理", "厨余垃圾采用堆肥、厌氧产沼、生化处理等方式进行资源化利用或者无害化处理", "有害垃圾按照国家和自治区有关规定进行无害化处理，属于危险废物的，应当按照危险废物的相关规定处理", "其他垃圾采用焚烧等方式进行资源化利用和无害化处理", "法律、法规和规章规定的其他处理方式"]⟩
theorem rule_75d4392dc205_37 (e : Evidence) :
    confirmed check_75d4392dc205_37 e = true ↔ e.sameCase = true ∧ e.common check_75d4392dc205_37.head = .yes ∧
      (∃ s ∈ check_75d4392dc205_37.items, matched check_75d4392dc205_37 e s = true) ∧
      (requiresAll check_75d4392dc205_37.mode = true → ∀ s ∈ check_75d4392dc205_37.items, accounted check_75d4392dc205_37 e s = true) :=
  confirmed_iff check_75d4392dc205_37 e
set_option maxRecDepth 4096 in
example : tests check_75d4392dc205_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第三十一条（节选）　禁止生产下列乳制品：（一）采用非食品原料生产的；（二）将回收的乳制品作为原料的；（三）添加食品添加剂以外的化学物质或者其他可能危害人体健康物质的；（四）超范围、超标准使用食品添加剂的；（五）专供婴幼儿和其他特定人群食用的乳制品，其营养成分不符合乳品质量安全国家标准的；（六）法律、法规禁止生产的其他乳制品。
连续编号分项核对·列举禁令的行为命中
-/
def check_501be4bbe817_31 : Rule :=
  ⟨"禁止生产下列乳制品：", .prohibited, ["采用非食品原料生产的", "将回收的乳制品作为原料的", "添加食品添加剂以外的化学物质或者其他可能危害人体健康物质的", "超范围、超标准使用食品添加剂的", "专供婴幼儿和其他特定人群食用的乳制品，其营养成分不符合乳品质量安全国家标准的", "法律、法规禁止生产的其他乳制品"]⟩
theorem rule_501be4bbe817_31 (e : Evidence) :
    confirmed check_501be4bbe817_31 e = true ↔ e.sameCase = true ∧ e.common check_501be4bbe817_31.head = .yes ∧
      (∃ s ∈ check_501be4bbe817_31.items, matched check_501be4bbe817_31 e s = true) ∧
      (requiresAll check_501be4bbe817_31.mode = true → ∀ s ∈ check_501be4bbe817_31.items, accounted check_501be4bbe817_31 e s = true) :=
  confirmed_iff check_501be4bbe817_31 e
set_option maxRecDepth 4096 in
example : tests check_501be4bbe817_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第十一条（节选）　宗教团体具有下列职能：（一）协助贯彻落实法律、法规、规章和政策，维护宗教院校、宗教活动场所、宗教教职人员和信教公民的合法权益；（二）指导、规范宗教教务，制定规章制度并督促落实；（三）从事宗教文化研究，开展宗教思想建设，深入挖掘教义教规中有利于社会和谐、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释；（四）开展宗教教育培训，培养宗教教职人员，认定、管理宗教教职人员；（五）建立宗教教职人员档案，并依法进行管理；（六）法律、法规、规章和宗教团体章程规定的其他职能。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_bffa01816302_11 : Rule :=
  ⟨"宗教团体具有下列职能：", .role, ["协助贯彻落实法律、法规、规章和政策，维护宗教院校、宗教活动场所、宗教教职人员和信教公民的合法权益", "指导、规范宗教教务，制定规章制度并督促落实", "从事宗教文化研究，开展宗教思想建设，深入挖掘教义教规中有利于社会和谐、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释", "开展宗教教育培训，培养宗教教职人员，认定、管理宗教教职人员", "建立宗教教职人员档案，并依法进行管理", "法律、法规、规章和宗教团体章程规定的其他职能"]⟩
theorem rule_bffa01816302_11 (e : Evidence) :
    confirmed check_bffa01816302_11 e = true ↔ e.sameCase = true ∧ e.common check_bffa01816302_11.head = .yes ∧
      (∃ s ∈ check_bffa01816302_11.items, matched check_bffa01816302_11 e s = true) ∧
      (requiresAll check_bffa01816302_11.mode = true → ∀ s ∈ check_bffa01816302_11.items, accounted check_bffa01816302_11 e s = true) :=
  confirmed_iff check_bffa01816302_11 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第十五条（节选）　宗教院校履行下列职责：（一）培养爱国宗教后备人才；（二）正确阐释宗教教义；（三）培训在职宗教教职人员。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_bffa01816302_15 : Rule :=
  ⟨"宗教院校履行下列职责：", .role, ["培养爱国宗教后备人才", "正确阐释宗教教义", "培训在职宗教教职人员"]⟩
theorem rule_bffa01816302_15 (e : Evidence) :
    confirmed check_bffa01816302_15 e = true ↔ e.sameCase = true ∧ e.common check_bffa01816302_15.head = .yes ∧
      (∃ s ∈ check_bffa01816302_15.items, matched check_bffa01816302_15 e s = true) ∧
      (requiresAll check_bffa01816302_15.mode = true → ∀ s ∈ check_bffa01816302_15.items, accounted check_bffa01816302_15 e s = true) :=
  confirmed_iff check_bffa01816302_15 e
set_option maxRecDepth 4096 in
example : tests check_bffa01816302_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第十五条（节选）　公路改建后原有线路的旧公路，有下列情形之一，并经县级以上人民政府交通运输主管部门核准废弃的，不再进行养护和管理：（一）路线较短且无车辆通行的路段；（二）已中断交通且作为弃土场、养护站料场或者已种植农作物的路段；（三）已不能通行的旧桥、危桥及危涵路段；（四）公路改建后已不通行的急弯、陡坡、临崖、临水等危险路段。
连续编号分项核对·择一事由的触发
-/
def check_abedd4760fa5_15 : Rule :=
  ⟨"公路改建后原有线路的旧公路，有下列情形之一，并经县级以上人民政府交通运输主管部门核准废弃的，不再进行养护和管理：", .reason, ["路线较短且无车辆通行的路段", "已中断交通且作为弃土场、养护站料场或者已种植农作物的路段", "已不能通行的旧桥、危桥及危涵路段", "公路改建后已不通行的急弯、陡坡、临崖、临水等危险路段"]⟩
theorem rule_abedd4760fa5_15 (e : Evidence) :
    confirmed check_abedd4760fa5_15 e = true ↔ e.sameCase = true ∧ e.common check_abedd4760fa5_15.head = .yes ∧
      (∃ s ∈ check_abedd4760fa5_15.items, matched check_abedd4760fa5_15 e s = true) ∧
      (requiresAll check_abedd4760fa5_15.mode = true → ∀ s ∈ check_abedd4760fa5_15.items, accounted check_abedd4760fa5_15 e s = true) :=
  confirmed_iff check_abedd4760fa5_15 e
set_option maxRecDepth 4096 in
example : tests check_abedd4760fa5_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第四条（节选）　农民专业合作社可以从事以下业务：（一）农业生产资料的购买、使用；（二）种植业、林果业、养殖业等农牧业生产；（三）农产品销售、加工、贮藏、运输及其他相关服务；（四）农民民间工艺及制品、休闲观光和乡村旅游资源开发经营等；（五）农业机械化作业、生产托管、牲畜托养、农业用水服务；（六）其他与农业生产经营有关的技术、信息、设施建设运营等服务。
连续编号分项核对·列举事项的分项归属
-/
def check_1bb28c7ffae0_4 : Rule :=
  ⟨"农民专业合作社可以从事以下业务：", .candidate, ["农业生产资料的购买、使用", "种植业、林果业、养殖业等农牧业生产", "农产品销售、加工、贮藏、运输及其他相关服务", "农民民间工艺及制品、休闲观光和乡村旅游资源开发经营等", "农业机械化作业、生产托管、牲畜托养、农业用水服务", "其他与农业生产经营有关的技术、信息、设施建设运营等服务"]⟩
theorem rule_1bb28c7ffae0_4 (e : Evidence) :
    confirmed check_1bb28c7ffae0_4 e = true ↔ e.sameCase = true ∧ e.common check_1bb28c7ffae0_4.head = .yes ∧
      (∃ s ∈ check_1bb28c7ffae0_4.items, matched check_1bb28c7ffae0_4 e s = true) ∧
      (requiresAll check_1bb28c7ffae0_4.mode = true → ∀ s ∈ check_1bb28c7ffae0_4.items, accounted check_1bb28c7ffae0_4 e s = true) :=
  confirmed_iff check_1bb28c7ffae0_4 e
set_option maxRecDepth 4096 in
example : tests check_1bb28c7ffae0_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第二十四条（节选）　当事人符合下列情形之一的，其近亲属、公安机关、妇女联合会、村民委员会、居民委员会、救助管理机构可以代为申请：（一）无民事行为能力或者限制民事行为能力的；（二）因年老、残疾、重病、处于孕期、哺乳期、受到强制或者威吓等原因无法自行申请的。
连续编号分项核对·择一事由的触发
-/
def check_52977c5b15ff_24 : Rule :=
  ⟨"当事人符合下列情形之一的，其近亲属、公安机关、妇女联合会、村民委员会、居民委员会、救助管理机构可以代为申请：", .reason, ["无民事行为能力或者限制民事行为能力的", "因年老、残疾、重病、处于孕期、哺乳期、受到强制或者威吓等原因无法自行申请的"]⟩
theorem rule_52977c5b15ff_24 (e : Evidence) :
    confirmed check_52977c5b15ff_24 e = true ↔ e.sameCase = true ∧ e.common check_52977c5b15ff_24.head = .yes ∧
      (∃ s ∈ check_52977c5b15ff_24.items, matched check_52977c5b15ff_24 e s = true) ∧
      (requiresAll check_52977c5b15ff_24.mode = true → ∀ s ∈ check_52977c5b15ff_24.items, accounted check_52977c5b15ff_24 e s = true) :=
  confirmed_iff check_52977c5b15ff_24 e
set_option maxRecDepth 4096 in
example : tests check_52977c5b15ff_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二十八条（节选）　常务委员会监督国有资产管理情况，重点监督下列内容：（一）实施有关国有资产管理法律、法规情况；（二）执行常务委员会有关审议意见和决议情况；（三）改革完善各类国有资产管理体制情况；（四）企业国有资产（不含金融企业）和金融企业国有资产服务经济社会发展大局，优化国有资本布局和结构，提升国有经济竞争力、创新力、控制力、影响力、抗风险能力，防范化解企业经营管理风险，提高企业核心竞争力，深化创新体系建设，加快关键核心技术攻坚突破，激发企业创新活力等情况；（五）行政事业性国有资产保障国家机关和事业单位节约高效履职，增强基本公共服务的可及性和公平性等情况；（六）国有自然资源资产支持经济社会发展和改善生态环境质量，落实自然资源保护与有效利用、保护生态环境、节能减排等约束性指标情况；（七）国有资本投入及收益管理、保值增值，防止国有资产流失和闲置、浪费等情况；（八）审计查出问题整改情况；（九）对违法违规经营管理责任追究情况；（十）其他与国有资产管理有关的重要情况。
连续编号分项核对·列举事项的分项归属
-/
def check_6b08f83b555a_28 : Rule :=
  ⟨"常务委员会监督国有资产管理情况，重点监督下列内容：", .candidate, ["实施有关国有资产管理法律、法规情况", "执行常务委员会有关审议意见和决议情况", "改革完善各类国有资产管理体制情况", "企业国有资产（不含金融企业）和金融企业国有资产服务经济社会发展大局，优化国有资本布局和结构，提升国有经济竞争力、创新力、控制力、影响力、抗风险能力，防范化解企业经营管理风险，提高企业核心竞争力，深化创新体系建设，加快关键核心技术攻坚突破，激发企业创新活力等情况", "行政事业性国有资产保障国家机关和事业单位节约高效履职，增强基本公共服务的可及性和公平性等情况", "国有自然资源资产支持经济社会发展和改善生态环境质量，落实自然资源保护与有效利用、保护生态环境、节能减排等约束性指标情况", "国有资本投入及收益管理、保值增值，防止国有资产流失和闲置、浪费等情况", "审计查出问题整改情况", "对违法违规经营管理责任追究情况", "其他与国有资产管理有关的重要情况"]⟩
theorem rule_6b08f83b555a_28 (e : Evidence) :
    confirmed check_6b08f83b555a_28 e = true ↔ e.sameCase = true ∧ e.common check_6b08f83b555a_28.head = .yes ∧
      (∃ s ∈ check_6b08f83b555a_28.items, matched check_6b08f83b555a_28 e s = true) ∧
      (requiresAll check_6b08f83b555a_28.mode = true → ∀ s ∈ check_6b08f83b555a_28.items, accounted check_6b08f83b555a_28 e s = true) :=
  confirmed_iff check_6b08f83b555a_28 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第三十条（节选）　常务委员会对政府债务管理情况开展全口径和全过程监督，重点监督下列内容：（一）贯彻落实有关法律、法规和债务管理政策情况；（二）法定债务管理情况；（三）隐性债务化解情况；（四）融资平台公司债务监测及改革转型情况；（五）管理制度建设情况等。
连续编号分项核对·列举事项的分项归属
-/
def check_6b08f83b555a_30 : Rule :=
  ⟨"常务委员会对政府债务管理情况开展全口径和全过程监督，重点监督下列内容：", .candidate, ["贯彻落实有关法律、法规和债务管理政策情况", "法定债务管理情况", "隐性债务化解情况", "融资平台公司债务监测及改革转型情况", "管理制度建设情况等"]⟩
theorem rule_6b08f83b555a_30 (e : Evidence) :
    confirmed check_6b08f83b555a_30 e = true ↔ e.sameCase = true ∧ e.common check_6b08f83b555a_30.head = .yes ∧
      (∃ s ∈ check_6b08f83b555a_30.items, matched check_6b08f83b555a_30 e s = true) ∧
      (requiresAll check_6b08f83b555a_30.mode = true → ∀ s ∈ check_6b08f83b555a_30.items, accounted check_6b08f83b555a_30 e s = true) :=
  confirmed_iff check_6b08f83b555a_30 e
set_option maxRecDepth 4096 in
example : tests check_6b08f83b555a_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第四十九条（节选）　自治区人民政府自然资源主管部门根据自治区人民政府授权，对州、市（地）人民政府（行政公署）、县（市）人民政府下列土地利用和土地管理情况进行督察：（一）耕地保护情况；（二）节约集约利用及存量建设用地的处置情况；（三）国土空间规划编制和实施情况；（四）土地征收情况；（五）土地管理有关法律法规和重大决策执行落实情况；（六）其他土地利用和管理情况。
连续编号分项核对·列举事项的分项归属
-/
def check_07312b78c923_49 : Rule :=
  ⟨"自治区人民政府自然资源主管部门根据自治区人民政府授权，对州、市（地）人民政府（行政公署）、县（市）人民政府下列土地利用和土地管理情况进行督察：", .candidate, ["耕地保护情况", "节约集约利用及存量建设用地的处置情况", "国土空间规划编制和实施情况", "土地征收情况", "土地管理有关法律法规和重大决策执行落实情况", "其他土地利用和管理情况"]⟩
theorem rule_07312b78c923_49 (e : Evidence) :
    confirmed check_07312b78c923_49 e = true ↔ e.sameCase = true ∧ e.common check_07312b78c923_49.head = .yes ∧
      (∃ s ∈ check_07312b78c923_49.items, matched check_07312b78c923_49 e s = true) ∧
      (requiresAll check_07312b78c923_49.mode = true → ∀ s ∈ check_07312b78c923_49.items, accounted check_07312b78c923_49 e s = true) :=
  confirmed_iff check_07312b78c923_49 e
set_option maxRecDepth 4096 in
example : tests check_07312b78c923_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五十四条（节选）　违法占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等，破坏种植条件，依照《土地管理法》《实施条例》给予罚款处罚的，按照下列标准执行：（一）破坏永久基本农田的，处耕地开垦费的七倍以上十倍以下罚款；（二）破坏永久基本农田以外的耕地的，处耕地开垦费的五倍以上七倍以下罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_07312b78c923_54 : Rule :=
  ⟨"违法占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等，破坏种植条件，依照《土地管理法》《实施条例》给予罚款处罚的，按照下列标准执行：", .candidate, ["破坏永久基本农田的，处耕地开垦费的七倍以上十倍以下罚款", "破坏永久基本农田以外的耕地的，处耕地开垦费的五倍以上七倍以下罚款"]⟩
theorem rule_07312b78c923_54 (e : Evidence) :
    confirmed check_07312b78c923_54 e = true ↔ e.sameCase = true ∧ e.common check_07312b78c923_54.head = .yes ∧
      (∃ s ∈ check_07312b78c923_54.items, matched check_07312b78c923_54 e s = true) ∧
      (requiresAll check_07312b78c923_54.mode = true → ∀ s ∈ check_07312b78c923_54.items, accounted check_07312b78c923_54 e s = true) :=
  confirmed_iff check_07312b78c923_54 e
set_option maxRecDepth 4096 in
example : tests check_07312b78c923_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三十八条（节选）　县级以上档案主管部门发现档案馆和机关、团体、企业事业单位以及其他组织存在以下档案安全隐患的，应当责令限期改正：（一）未建立、落实档案安全工作制度的；（二）档案库房选址、设计、建设不规范，库房面积严重不足、荷载不达标的；（三）档案库房缺乏必要的设施设备，或者设施设备老化、性能达不到相关标准，致使档案保管不安全的；（四）档案未集中统一管理，归档、保管、移交、接收不规范，存在档案散失或者损毁风险的；（五）电子档案管理信息系统无法确保电子档案来源可靠、程序规范、要素合规的；（六）档案开放审核、利用、公布不规范，存在安全风险的；（七）开展档案委托服务不符合有关规定的；（八）其他可能危及档案实体和档案信息安全的隐患。
连续编号分项核对·列举事项的分项归属
-/
def check_0a95932082e7_38 : Rule :=
  ⟨"县级以上档案主管部门发现档案馆和机关、团体、企业事业单位以及其他组织存在以下档案安全隐患的，应当责令限期改正：", .candidate, ["未建立、落实档案安全工作制度的", "档案库房选址、设计、建设不规范，库房面积严重不足、荷载不达标的", "档案库房缺乏必要的设施设备，或者设施设备老化、性能达不到相关标准，致使档案保管不安全的", "档案未集中统一管理，归档、保管、移交、接收不规范，存在档案散失或者损毁风险的", "电子档案管理信息系统无法确保电子档案来源可靠、程序规范、要素合规的", "档案开放审核、利用、公布不规范，存在安全风险的", "开展档案委托服务不符合有关规定的", "其他可能危及档案实体和档案信息安全的隐患"]⟩
theorem rule_0a95932082e7_38 (e : Evidence) :
    confirmed check_0a95932082e7_38 e = true ↔ e.sameCase = true ∧ e.common check_0a95932082e7_38.head = .yes ∧
      (∃ s ∈ check_0a95932082e7_38.items, matched check_0a95932082e7_38 e s = true) ∧
      (requiresAll check_0a95932082e7_38.mode = true → ∀ s ∈ check_0a95932082e7_38.items, accounted check_0a95932082e7_38 e s = true) :=
  confirmed_iff check_0a95932082e7_38 e
set_option maxRecDepth 4096 in
example : tests check_0a95932082e7_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第十条（节选）　下列区域应当划定为重点预防区：（一）山区天然林、天然草原；（二）河流的产流区、汇流区、河谷滩地天然林草、重要湿地；（三）绿洲边缘荒漠林、荒漠草原；（四）水源涵养区、饮用水水源保护区；（五）其他水土流失潜在危险较大、对区域防洪安全、水资源安全、生态安全或者生产、生活有重大影响的生态较为脆弱、敏感的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_8e3612cdba1d_10 : Rule :=
  ⟨"下列区域应当划定为重点预防区：", .candidate, ["山区天然林、天然草原", "河流的产流区、汇流区、河谷滩地天然林草、重要湿地", "绿洲边缘荒漠林、荒漠草原", "水源涵养区、饮用水水源保护区", "其他水土流失潜在危险较大、对区域防洪安全、水资源安全、生态安全或者生产、生活有重大影响的生态较为脆弱、敏感的区域"]⟩
theorem rule_8e3612cdba1d_10 (e : Evidence) :
    confirmed check_8e3612cdba1d_10 e = true ↔ e.sameCase = true ∧ e.common check_8e3612cdba1d_10.head = .yes ∧
      (∃ s ∈ check_8e3612cdba1d_10.items, matched check_8e3612cdba1d_10 e s = true) ∧
      (requiresAll check_8e3612cdba1d_10.mode = true → ∀ s ∈ check_8e3612cdba1d_10.items, accounted check_8e3612cdba1d_10 e s = true) :=
  confirmed_iff check_8e3612cdba1d_10 e
set_option maxRecDepth 4096 in
example : tests check_8e3612cdba1d_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第二十九条（节选）　水土流失重点预防区和重点治理区人民政府应当按照水土保持规划，加强水土保持重点工程建设，并采取下列水土保持措施加大生态修复力度：（一）坡面治理、沟道防护、山洪排导等工程措施；（二）造林、种草、封育保护等生物措施和生态修复措施；（三）其他有利于水土保持的措施。
连续编号分项核对·列举事项的分项归属
-/
def check_8e3612cdba1d_29 : Rule :=
  ⟨"水土流失重点预防区和重点治理区人民政府应当按照水土保持规划，加强水土保持重点工程建设，并采取下列水土保持措施加大生态修复力度：", .candidate, ["坡面治理、沟道防护、山洪排导等工程措施", "造林、种草、封育保护等生物措施和生态修复措施", "其他有利于水土保持的措施"]⟩
theorem rule_8e3612cdba1d_29 (e : Evidence) :
    confirmed check_8e3612cdba1d_29 e = true ↔ e.sameCase = true ∧ e.common check_8e3612cdba1d_29.head = .yes ∧
      (∃ s ∈ check_8e3612cdba1d_29.items, matched check_8e3612cdba1d_29 e s = true) ∧
      (requiresAll check_8e3612cdba1d_29.mode = true → ∀ s ∈ check_8e3612cdba1d_29.items, accounted check_8e3612cdba1d_29 e s = true) :=
  confirmed_iff check_8e3612cdba1d_29 e
set_option maxRecDepth 4096 in
example : tests check_8e3612cdba1d_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三十条（节选）　测绘基础设施包括：（一）永久性测量标志；（二）卫星导航定位基准站；（三）测绘技术装备计量检定场；（四）法律法规规定的其他测绘基础设施。
连续编号分项核对·列举事项的分项归属
-/
def check_4b95d4548d2d_30 : Rule :=
  ⟨"测绘基础设施包括：", .candidate, ["永久性测量标志", "卫星导航定位基准站", "测绘技术装备计量检定场", "法律法规规定的其他测绘基础设施"]⟩
theorem rule_4b95d4548d2d_30 (e : Evidence) :
    confirmed check_4b95d4548d2d_30 e = true ↔ e.sameCase = true ∧ e.common check_4b95d4548d2d_30.head = .yes ∧
      (∃ s ∈ check_4b95d4548d2d_30.items, matched check_4b95d4548d2d_30 e s = true) ∧
      (requiresAll check_4b95d4548d2d_30.mode = true → ∀ s ∈ check_4b95d4548d2d_30.items, accounted check_4b95d4548d2d_30 e s = true) :=
  confirmed_iff check_4b95d4548d2d_30 e
set_option maxRecDepth 4096 in
example : tests check_4b95d4548d2d_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三十七条（节选）　县级以上人民政府根据国家或者自治区规定，采取财政补贴、价格调控、税收优惠等方式，鼓励和支持下列节能活动：（一）推广、使用新能源、节能环保交通运输工具、节能照明器具、民用建筑供热计量装置以及其他节能产品；（二）生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺；（三）采用热电冷联产、余热余压利用、煤矿瓦斯和煤层气综合利用、洁净煤以及先进的用能监测和控制技术；（四）开发利用风能、太阳能、水能、地热能等可再生能源及生物质能；（五）在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、技术和产品；（六）对生产、生活中产生的废弃物进行综合利用；（七）节能服务机构按照市场机制参与企业节能技术改造和用能管理；（八）国家和自治区规定的其他节能活动。
连续编号分项核对·列举事项的分项归属
-/
def check_9c5d8ecfc70d_37 : Rule :=
  ⟨"县级以上人民政府根据国家或者自治区规定，采取财政补贴、价格调控、税收优惠等方式，鼓励和支持下列节能活动：", .candidate, ["推广、使用新能源、节能环保交通运输工具、节能照明器具、民用建筑供热计量装置以及其他节能产品", "生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺", "采用热电冷联产、余热余压利用、煤矿瓦斯和煤层气综合利用、洁净煤以及先进的用能监测和控制技术", "开发利用风能、太阳能、水能、地热能等可再生能源及生物质能", "在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、技术和产品", "对生产、生活中产生的废弃物进行综合利用", "节能服务机构按照市场机制参与企业节能技术改造和用能管理", "国家和自治区规定的其他节能活动"]⟩
theorem rule_9c5d8ecfc70d_37 (e : Evidence) :
    confirmed check_9c5d8ecfc70d_37 e = true ↔ e.sameCase = true ∧ e.common check_9c5d8ecfc70d_37.head = .yes ∧
      (∃ s ∈ check_9c5d8ecfc70d_37.items, matched check_9c5d8ecfc70d_37 e s = true) ∧
      (requiresAll check_9c5d8ecfc70d_37.mode = true → ∀ s ∈ check_9c5d8ecfc70d_37.items, accounted check_9c5d8ecfc70d_37 e s = true) :=
  confirmed_iff check_9c5d8ecfc70d_37 e
set_option maxRecDepth 4096 in
example : tests check_9c5d8ecfc70d_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三十八条（节选）　驾驶非机动车应当遵守下列规定：（一）通过有交通信号灯控制的交叉路口，应当按交通信号指示行驶，遇有停车信号时，应当停车等候，不得从路口外边绕行；（二）不得进入城市快速路或者其他封闭的机动车专用道路；（三）行经人行横道时避让行人；（四）在与行人混行的道路上行驶时避让行人；（五）不得在行车道上停车滞留或并行；（六）驾驶自行车时，不得载乘身高1.1米以上未成年人或者成年人；（七）不得将物品挂在车把上；（八）残疾人驾驶机动轮椅车应当携带公安机关交通管理部门核发的残疾人机动轮椅车行驶证；残疾人驾驶机动轮椅车不得搭乘乘员，但二级以上重残人驾驶机动轮椅车允许搭乘一名陪护人员；装载货物不得超过15千克。
连续编号分项核对·逐项要求的履行记录
-/
def check_bed1f4886268_38 : Rule :=
  ⟨"驾驶非机动车应当遵守下列规定：", .duty, ["通过有交通信号灯控制的交叉路口，应当按交通信号指示行驶，遇有停车信号时，应当停车等候，不得从路口外边绕行", "不得进入城市快速路或者其他封闭的机动车专用道路", "行经人行横道时避让行人", "在与行人混行的道路上行驶时避让行人", "不得在行车道上停车滞留或并行", "驾驶自行车时，不得载乘身高1.1米以上未成年人或者成年人", "不得将物品挂在车把上", "残疾人驾驶机动轮椅车应当携带公安机关交通管理部门核发的残疾人机动轮椅车行驶证；残疾人驾驶机动轮椅车不得搭乘乘员，但二级以上重残人驾驶机动轮椅车允许搭乘一名陪护人员；装载货物不得超过15千克"]⟩
theorem rule_bed1f4886268_38 (e : Evidence) :
    confirmed check_bed1f4886268_38 e = true ↔ e.sameCase = true ∧ e.common check_bed1f4886268_38.head = .yes ∧
      (∃ s ∈ check_bed1f4886268_38.items, matched check_bed1f4886268_38 e s = true) ∧
      (requiresAll check_bed1f4886268_38.mode = true → ∀ s ∈ check_bed1f4886268_38.items, accounted check_bed1f4886268_38 e s = true) :=
  confirmed_iff check_bed1f4886268_38 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_38 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第四十四条（节选）　在高速公路上进行施工、维修、养护等作业的单位，除日常维修、养护外，应当在批准的时间、地点、范围内进行，并遵守下列规定：（一）在距离作业地点来车方向1000米、500米、300米、100米处分别设置明显的警告标志牌，夜间设置红色示警灯；（二）作业人员按照规定穿戴反光服饰，穿越车行道时，直行通过，避让来往车辆。
连续编号分项核对·逐项要求的履行记录
-/
def check_bed1f4886268_44 : Rule :=
  ⟨"在高速公路上进行施工、维修、养护等作业的单位，除日常维修、养护外，应当在批准的时间、地点、范围内进行，并遵守下列规定：", .duty, ["在距离作业地点来车方向1000米、500米、300米、100米处分别设置明显的警告标志牌，夜间设置红色示警灯", "作业人员按照规定穿戴反光服饰，穿越车行道时，直行通过，避让来往车辆"]⟩
theorem rule_bed1f4886268_44 (e : Evidence) :
    confirmed check_bed1f4886268_44 e = true ↔ e.sameCase = true ∧ e.common check_bed1f4886268_44.head = .yes ∧
      (∃ s ∈ check_bed1f4886268_44.items, matched check_bed1f4886268_44 e s = true) ∧
      (requiresAll check_bed1f4886268_44.mode = true → ∀ s ∈ check_bed1f4886268_44.items, accounted check_bed1f4886268_44 e s = true) :=
  confirmed_iff check_bed1f4886268_44 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_44 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六十五条（节选）　行人有下列行为之一的，处警告或者5元罚款：（一）未按交通信号指示通行的；（二）未走人行道或者未按照规定靠路边行走的；（三）在划有人行横道或者设有过街设施道路，通过路口或者横过道路，未走人行横道或者过街设施的；（四）行人违反道路交通安全法律、法规其他通行规定的。
连续编号分项核对·择一事由的触发
-/
def check_bed1f4886268_65 : Rule :=
  ⟨"行人有下列行为之一的，处警告或者5元罚款：", .reason, ["未按交通信号指示通行的", "未走人行道或者未按照规定靠路边行走的", "在划有人行横道或者设有过街设施道路，通过路口或者横过道路，未走人行横道或者过街设施的", "行人违反道路交通安全法律、法规其他通行规定的"]⟩
theorem rule_bed1f4886268_65 (e : Evidence) :
    confirmed check_bed1f4886268_65 e = true ↔ e.sameCase = true ∧ e.common check_bed1f4886268_65.head = .yes ∧
      (∃ s ∈ check_bed1f4886268_65.items, matched check_bed1f4886268_65 e s = true) ∧
      (requiresAll check_bed1f4886268_65.mode = true → ∀ s ∈ check_bed1f4886268_65.items, accounted check_bed1f4886268_65 e s = true) :=
  confirmed_iff check_bed1f4886268_65 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_65 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六十八条（节选）　乘车人有下列行为之一的，处警告或者10元罚款：（一）在机动车道上从机动车左侧上下车的；（二）开关车门时妨碍其他车辆和行人的；（三）乘坐两轮摩托车未正向骑坐的。
连续编号分项核对·择一事由的触发
-/
def check_bed1f4886268_68 : Rule :=
  ⟨"乘车人有下列行为之一的，处警告或者10元罚款：", .reason, ["在机动车道上从机动车左侧上下车的", "开关车门时妨碍其他车辆和行人的", "乘坐两轮摩托车未正向骑坐的"]⟩
theorem rule_bed1f4886268_68 (e : Evidence) :
    confirmed check_bed1f4886268_68 e = true ↔ e.sameCase = true ∧ e.common check_bed1f4886268_68.head = .yes ∧
      (∃ s ∈ check_bed1f4886268_68.items, matched check_bed1f4886268_68 e s = true) ∧
      (requiresAll check_bed1f4886268_68.mode = true → ∀ s ∈ check_bed1f4886268_68.items, accounted check_bed1f4886268_68 e s = true) :=
  confirmed_iff check_bed1f4886268_68 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_68 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第六十九条（节选）　乘车人有下列行为之一的，处警告或者20元罚款：（一）乘坐机动车前排座椅不系安全带的；（二）向车外抛洒物品的；（三）乘坐摩托车不戴安全头盔的；（四）在机动车行驶中将身体任何部位伸出车外或者跳车的。
连续编号分项核对·择一事由的触发
-/
def check_bed1f4886268_69 : Rule :=
  ⟨"乘车人有下列行为之一的，处警告或者20元罚款：", .reason, ["乘坐机动车前排座椅不系安全带的", "向车外抛洒物品的", "乘坐摩托车不戴安全头盔的", "在机动车行驶中将身体任何部位伸出车外或者跳车的"]⟩
theorem rule_bed1f4886268_69 (e : Evidence) :
    confirmed check_bed1f4886268_69 e = true ↔ e.sameCase = true ∧ e.common check_bed1f4886268_69.head = .yes ∧
      (∃ s ∈ check_bed1f4886268_69.items, matched check_bed1f4886268_69 e s = true) ∧
      (requiresAll check_bed1f4886268_69.mode = true → ∀ s ∈ check_bed1f4886268_69.items, accounted check_bed1f4886268_69 e s = true) :=
  confirmed_iff check_bed1f4886268_69 e
set_option maxRecDepth 4096 in
example : tests check_bed1f4886268_69 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第十一条（节选）　平安建设组织协调机构履行下列职责：（一）宣传、组织实施平安建设相关法律、法规、规章和政策；（二）执行本级人民政府和上级平安建设组织协调机构的决定和部署，谋划、部署本级平安建设工作；（三）研究辖区内平安建设重大问题，提出加强和创新社会治理的政策建议；（四）组织、协调、指导、监督本行政区域的国家机关、人民团体、企业事业单位和其他社会组织落实平安建设各项任务；（五）掌握辖区内平安建设动态，定期分析辖区内社会治安形势，评估辖区内社会治安风险，及时向本级人民政府和上级平安建设组织协调机构报告；（六）对平安建设目标管理责任制和领导责任制的落实情况进行检查、考核，决定奖励与处罚，或者提出奖励与处罚建议；（七）总结、推广平安建设工作经验，表彰先进；（八）协调处理平安建设其他工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_3daff42bd4b6_11 : Rule :=
  ⟨"平安建设组织协调机构履行下列职责：", .role, ["宣传、组织实施平安建设相关法律、法规、规章和政策", "执行本级人民政府和上级平安建设组织协调机构的决定和部署，谋划、部署本级平安建设工作", "研究辖区内平安建设重大问题，提出加强和创新社会治理的政策建议", "组织、协调、指导、监督本行政区域的国家机关、人民团体、企业事业单位和其他社会组织落实平安建设各项任务", "掌握辖区内平安建设动态，定期分析辖区内社会治安形势，评估辖区内社会治安风险，及时向本级人民政府和上级平安建设组织协调机构报告", "对平安建设目标管理责任制和领导责任制的落实情况进行检查、考核，决定奖励与处罚，或者提出奖励与处罚建议", "总结、推广平安建设工作经验，表彰先进", "协调处理平安建设其他工作"]⟩
theorem rule_3daff42bd4b6_11 (e : Evidence) :
    confirmed check_3daff42bd4b6_11 e = true ↔ e.sameCase = true ∧ e.common check_3daff42bd4b6_11.head = .yes ∧
      (∃ s ∈ check_3daff42bd4b6_11.items, matched check_3daff42bd4b6_11 e s = true) ∧
      (requiresAll check_3daff42bd4b6_11.mode = true → ∀ s ∈ check_3daff42bd4b6_11.items, accounted check_3daff42bd4b6_11 e s = true) :=
  confirmed_iff check_3daff42bd4b6_11 e
set_option maxRecDepth 4096 in
example : tests check_3daff42bd4b6_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第二十六条（节选）　自治区人民政府数据主管部门会同有关部门建立健全以下公共数据治理工作机制：（一）建立公共数据资源调查制度，编制公共数据资源清单，实现公共数据资源统一管理；（二）建立公共数据质量管控制度，对数据质量进行实时监测和定期评估；（三）建立公共数据校核制度，自然人、法人和非法人组织发现公共数据不准确、不完整或者不同的公共管理和服务机构提供的数据不一致的，可以向数据主管部门提出校核申请，由数据主管部门通知数据收集、提供单位限期校核；（四）建立公共数据使用情况统计反馈制度，统计并定期向数据来源部门反馈公共数据的归集、使用、交易等情况。
连续编号分项核对·列举事项的分项归属
-/
def check_2f1dadf24251_26 : Rule :=
  ⟨"自治区人民政府数据主管部门会同有关部门建立健全以下公共数据治理工作机制：", .candidate, ["建立公共数据资源调查制度，编制公共数据资源清单，实现公共数据资源统一管理", "建立公共数据质量管控制度，对数据质量进行实时监测和定期评估", "建立公共数据校核制度，自然人、法人和非法人组织发现公共数据不准确、不完整或者不同的公共管理和服务机构提供的数据不一致的，可以向数据主管部门提出校核申请，由数据主管部门通知数据收集、提供单位限期校核", "建立公共数据使用情况统计反馈制度，统计并定期向数据来源部门反馈公共数据的归集、使用、交易等情况"]⟩
theorem rule_2f1dadf24251_26 (e : Evidence) :
    confirmed check_2f1dadf24251_26 e = true ↔ e.sameCase = true ∧ e.common check_2f1dadf24251_26.head = .yes ∧
      (∃ s ∈ check_2f1dadf24251_26.items, matched check_2f1dadf24251_26 e s = true) ∧
      (requiresAll check_2f1dadf24251_26.mode = true → ∀ s ∈ check_2f1dadf24251_26.items, accounted check_2f1dadf24251_26 e s = true) :=
  confirmed_iff check_2f1dadf24251_26 e
set_option maxRecDepth 4096 in
example : tests check_2f1dadf24251_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第三十二条（节选）　棉花生产经营者加工、销售、承储棉花有下列情形之一的，由县级以上人民政府市场监督管理部门责令改正，并可以处十万元以下罚款：（一）未按照类别、采收方式、品种、等级分类加工；（二）加工回潮率超过国家标准的棉花；（三）棉花的数量、标识、包装材料不符合国家标准；（四）未按照规定缝贴条码，条码信息与棉花类别、等级、数量、加工情况等不一致；（五）储备棉未明示公证检验标志；（六）棉花专业监管仓库不符合国家、自治区规定的条件，造成棉花质量、数量与原检验结果差异超出合理范围。
连续编号分项核对·择一事由的触发
-/
def check_f236b964ad48_32 : Rule :=
  ⟨"棉花生产经营者加工、销售、承储棉花有下列情形之一的，由县级以上人民政府市场监督管理部门责令改正，并可以处十万元以下罚款：", .reason, ["未按照类别、采收方式、品种、等级分类加工", "加工回潮率超过国家标准的棉花", "棉花的数量、标识、包装材料不符合国家标准", "未按照规定缝贴条码，条码信息与棉花类别、等级、数量、加工情况等不一致", "储备棉未明示公证检验标志", "棉花专业监管仓库不符合国家、自治区规定的条件，造成棉花质量、数量与原检验结果差异超出合理范围"]⟩
theorem rule_f236b964ad48_32 (e : Evidence) :
    confirmed check_f236b964ad48_32 e = true ↔ e.sameCase = true ∧ e.common check_f236b964ad48_32.head = .yes ∧
      (∃ s ∈ check_f236b964ad48_32.items, matched check_f236b964ad48_32 e s = true) ∧
      (requiresAll check_f236b964ad48_32.mode = true → ∀ s ∈ check_f236b964ad48_32.items, accounted check_f236b964ad48_32 e s = true) :=
  confirmed_iff check_f236b964ad48_32 e
set_option maxRecDepth 4096 in
example : tests check_f236b964ad48_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第十六条（节选）　流动人口符合下列情形之一的，可以不申报居住登记：（一）在宾馆、旅馆、招待所以及其他可供住宿的经营性服务场所居住，且已按照有关规定办理旅馆业住宿登记的；（二）在医疗机构办理住院就医以及陪护登记的；（三）在学校、培训机构寄宿就读的；（四）在救助管理机构接受救助的；（五）居住在具有本地户籍的亲属家中，居住时间在三十日以下的。
连续编号分项核对·择一事由的触发
-/
def check_d4995dd07292_16 : Rule :=
  ⟨"流动人口符合下列情形之一的，可以不申报居住登记：", .reason, ["在宾馆、旅馆、招待所以及其他可供住宿的经营性服务场所居住，且已按照有关规定办理旅馆业住宿登记的", "在医疗机构办理住院就医以及陪护登记的", "在学校、培训机构寄宿就读的", "在救助管理机构接受救助的", "居住在具有本地户籍的亲属家中，居住时间在三十日以下的"]⟩
theorem rule_d4995dd07292_16 (e : Evidence) :
    confirmed check_d4995dd07292_16 e = true ↔ e.sameCase = true ∧ e.common check_d4995dd07292_16.head = .yes ∧
      (∃ s ∈ check_d4995dd07292_16.items, matched check_d4995dd07292_16 e s = true) ∧
      (requiresAll check_d4995dd07292_16.mode = true → ∀ s ∈ check_d4995dd07292_16.items, accounted check_d4995dd07292_16 e s = true) :=
  confirmed_iff check_d4995dd07292_16 e
set_option maxRecDepth 4096 in
example : tests check_d4995dd07292_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二十条（节选）　流动人口申领居住证，应当向居住地公安派出所（警务室）或者受理机构提交本人居民身份证或者居民户口簿、本人相片以及以下相应材料：（一）以合法稳定就业为由申领的，一并提交营业执照、劳动合同、用人单位出具的劳动关系证明或者其他能够证明有合法稳定就业的材料原件或者复印件；（二）以合法稳定住所为由申领的，一并提交房屋租赁合同、房屋买卖合同、房屋产权证明文件，或者房屋出租人、用人单位、就读学校出具的住宿证明等材料原件或者复印件；（三）以连续就读为由申领的，一并提交学生证、就读学校出具的其他能够证明连续就读的材料原件或者复印件。
连续编号分项核对·列举事项的分项归属
-/
def check_d4995dd07292_20 : Rule :=
  ⟨"流动人口申领居住证，应当向居住地公安派出所（警务室）或者受理机构提交本人居民身份证或者居民户口簿、本人相片以及以下相应材料：", .candidate, ["以合法稳定就业为由申领的，一并提交营业执照、劳动合同、用人单位出具的劳动关系证明或者其他能够证明有合法稳定就业的材料原件或者复印件", "以合法稳定住所为由申领的，一并提交房屋租赁合同、房屋买卖合同、房屋产权证明文件，或者房屋出租人、用人单位、就读学校出具的住宿证明等材料原件或者复印件", "以连续就读为由申领的，一并提交学生证、就读学校出具的其他能够证明连续就读的材料原件或者复印件"]⟩
theorem rule_d4995dd07292_20 (e : Evidence) :
    confirmed check_d4995dd07292_20 e = true ↔ e.sameCase = true ∧ e.common check_d4995dd07292_20.head = .yes ∧
      (∃ s ∈ check_d4995dd07292_20.items, matched check_d4995dd07292_20 e s = true) ∧
      (requiresAll check_d4995dd07292_20.mode = true → ∀ s ∈ check_d4995dd07292_20.items, accounted check_d4995dd07292_20 e s = true) :=
  confirmed_iff check_d4995dd07292_20 e
set_option maxRecDepth 4096 in
example : tests check_d4995dd07292_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二十八条（节选）　人力资源和社会保障、住房和城乡建设、医疗保障、工会等部门和组织在各自职责范围内应当为具有就业意愿的流动人口提供下列公共就业和劳动保障服务：（一）就业政策和相关法律、法规咨询；（二）职业供求信息、市场工资指导价位信息和职业培训信息；（三）职业指导和职业介绍；（四）对就业困难人员实施就业援助；（五）办理就业登记、失业登记等事务；（六）加强人力资源市场管理，规范职业中介、劳务派遣行为；（七）办理社会保险参保和变更登记事务；（八）依法处理用人单位与流动人口的劳动争议，处理用人单位侵害流动人口劳动保障合法权益的行为；（九）其他公共就业服务。
连续编号分项核对·逐项要求的履行记录
-/
def check_d4995dd07292_28 : Rule :=
  ⟨"人力资源和社会保障、住房和城乡建设、医疗保障、工会等部门和组织在各自职责范围内应当为具有就业意愿的流动人口提供下列公共就业和劳动保障服务：", .duty, ["就业政策和相关法律、法规咨询", "职业供求信息、市场工资指导价位信息和职业培训信息", "职业指导和职业介绍", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "加强人力资源市场管理，规范职业中介、劳务派遣行为", "办理社会保险参保和变更登记事务", "依法处理用人单位与流动人口的劳动争议，处理用人单位侵害流动人口劳动保障合法权益的行为", "其他公共就业服务"]⟩
theorem rule_d4995dd07292_28 (e : Evidence) :
    confirmed check_d4995dd07292_28 e = true ↔ e.sameCase = true ∧ e.common check_d4995dd07292_28.head = .yes ∧
      (∃ s ∈ check_d4995dd07292_28.items, matched check_d4995dd07292_28 e s = true) ∧
      (requiresAll check_d4995dd07292_28.mode = true → ∀ s ∈ check_d4995dd07292_28.items, accounted check_d4995dd07292_28 e s = true) :=
  confirmed_iff check_d4995dd07292_28 e
set_option maxRecDepth 4096 in
example : tests check_d4995dd07292_28 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第三十六条（节选）　公安机关和其他有关行政管理部门及其工作人员违反本条例规定，有下列行为之一的，依法给予处分：（一）不依法为流动人口办理居住登记和居住证的；（二）违反规定收取费用的；（三）违法违规披露、提供和使用在工作中知悉的流动人口信息的；（四）其他玩忽职守、滥用职权、徇私舞弊的行为。
连续编号分项核对·择一事由的触发
-/
def check_d4995dd07292_36 : Rule :=
  ⟨"公安机关和其他有关行政管理部门及其工作人员违反本条例规定，有下列行为之一的，依法给予处分：", .reason, ["不依法为流动人口办理居住登记和居住证的", "违反规定收取费用的", "违法违规披露、提供和使用在工作中知悉的流动人口信息的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_d4995dd07292_36 (e : Evidence) :
    confirmed check_d4995dd07292_36 e = true ↔ e.sameCase = true ∧ e.common check_d4995dd07292_36.head = .yes ∧
      (∃ s ∈ check_d4995dd07292_36.items, matched check_d4995dd07292_36 e s = true) ∧
      (requiresAll check_d4995dd07292_36.mode = true → ∀ s ∈ check_d4995dd07292_36.items, accounted check_d4995dd07292_36 e s = true) :=
  confirmed_iff check_d4995dd07292_36 e
set_option maxRecDepth 4096 in
example : tests check_d4995dd07292_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第十三条（节选）　公安机关应当履行下列消防工作职责：（一）根据火灾事故救援需要，对火灾事故现场及周边实行交通管制；（二）协助维护消防救援现场秩序；（三）调查处理职权范围内消防安全违法案件；（四）参与调查排除放火嫌疑火灾事故案件；（五）办理涉嫌消防安全犯罪刑事案件；（六）其他依法应当履行的消防工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_a2e0db76f97d_13 : Rule :=
  ⟨"公安机关应当履行下列消防工作职责：", .role, ["根据火灾事故救援需要，对火灾事故现场及周边实行交通管制", "协助维护消防救援现场秩序", "调查处理职权范围内消防安全违法案件", "参与调查排除放火嫌疑火灾事故案件", "办理涉嫌消防安全犯罪刑事案件", "其他依法应当履行的消防工作职责"]⟩
theorem rule_a2e0db76f97d_13 (e : Evidence) :
    confirmed check_a2e0db76f97d_13 e = true ↔ e.sameCase = true ∧ e.common check_a2e0db76f97d_13.head = .yes ∧
      (∃ s ∈ check_a2e0db76f97d_13.items, matched check_a2e0db76f97d_13 e s = true) ∧
      (requiresAll check_a2e0db76f97d_13.mode = true → ∀ s ∈ check_a2e0db76f97d_13.items, accounted check_a2e0db76f97d_13 e s = true) :=
  confirmed_iff check_a2e0db76f97d_13 e
set_option maxRecDepth 4096 in
example : tests check_a2e0db76f97d_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第八条（节选）　对下列情形中涉及的作为定案依据或者关键证据的涉案财物，经提出机关提出后，价格认定机构应当进行价格认定：（一）涉嫌违纪违法案件；（二）涉嫌刑事案件；（三）行政诉讼、复议和处罚案件；（四）行政征收、征用和执法活动；（五）国家赔偿、补偿事项；（六）法律、法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_597bb242d9a8_8 : Rule :=
  ⟨"对下列情形中涉及的作为定案依据或者关键证据的涉案财物，经提出机关提出后，价格认定机构应当进行价格认定：", .candidate, ["涉嫌违纪违法案件", "涉嫌刑事案件", "行政诉讼、复议和处罚案件", "行政征收、征用和执法活动", "国家赔偿、补偿事项", "法律、法规规定的其他情形"]⟩
theorem rule_597bb242d9a8_8 (e : Evidence) :
    confirmed check_597bb242d9a8_8 e = true ↔ e.sameCase = true ∧ e.common check_597bb242d9a8_8.head = .yes ∧
      (∃ s ∈ check_597bb242d9a8_8.items, matched check_597bb242d9a8_8 e s = true) ∧
      (requiresAll check_597bb242d9a8_8.mode = true → ∀ s ∈ check_597bb242d9a8_8.items, accounted check_597bb242d9a8_8 e s = true) :=
  confirmed_iff check_597bb242d9a8_8 e
set_option maxRecDepth 4096 in
example : tests check_597bb242d9a8_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第十九条（节选）　禁止下列破坏湿地及其生态功能的行为：（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；（二）擅自填埋自然湿地，擅自采砂、采矿、取土；（三）排放不符合水污染物排放标准的工业废水、生活污水以及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；（五）破坏野生动植物的原生地或者破坏野生动物的繁衍场所、栖息地和迁徙通道；（六）在以水鸟为保护对象的自然保护地以及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动；（七）其他破坏湿地及其生态功能的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_a8a0ffc29d56_19 : Rule :=
  ⟨"禁止下列破坏湿地及其生态功能的行为：", .prohibited, ["开（围）垦、排干自然湿地，永久性截断自然湿地水源", "擅自填埋自然湿地，擅自采砂、采矿、取土", "排放不符合水污染物排放标准的工业废水、生活污水以及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物", "过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投放饵料等污染湿地的种植养殖行为", "破坏野生动植物的原生地或者破坏野生动物的繁衍场所、栖息地和迁徙通道", "在以水鸟为保护对象的自然保护地以及其他重要栖息地从事捕鱼、挖捕底栖生物、捡拾鸟蛋、破坏鸟巢等危及水鸟生存、繁衍的活动", "其他破坏湿地及其生态功能的行为"]⟩
theorem rule_a8a0ffc29d56_19 (e : Evidence) :
    confirmed check_a8a0ffc29d56_19 e = true ↔ e.sameCase = true ∧ e.common check_a8a0ffc29d56_19.head = .yes ∧
      (∃ s ∈ check_a8a0ffc29d56_19.items, matched check_a8a0ffc29d56_19 e s = true) ∧
      (requiresAll check_a8a0ffc29d56_19.mode = true → ∀ s ∈ check_a8a0ffc29d56_19.items, accounted check_a8a0ffc29d56_19 e s = true) :=
  confirmed_iff check_a8a0ffc29d56_19 e
set_option maxRecDepth 4096 in
example : tests check_a8a0ffc29d56_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第十九条（节选）　本条例所称业主还包括：（一）尚未登记取得所有权，但是基于买卖、赠与、拆迁补偿等旨在转移所有权的行为已经合法占有建筑物专有部分的单位或者个人；（二）因人民法院、仲裁机构的生效法律文书取得建筑物专有部分所有权的单位或者个人；（三）因继承取得建筑物专有部分所有权的个人；（四）因合法建造取得建筑物专有部分所有权的单位或者个人；（五）其他符合法律法规规定的单位或者个人。
连续编号分项核对·列举事项的分项归属
-/
def check_4ff48313a194_19 : Rule :=
  ⟨"本条例所称业主还包括：", .candidate, ["尚未登记取得所有权，但是基于买卖、赠与、拆迁补偿等旨在转移所有权的行为已经合法占有建筑物专有部分的单位或者个人", "因人民法院、仲裁机构的生效法律文书取得建筑物专有部分所有权的单位或者个人", "因继承取得建筑物专有部分所有权的个人", "因合法建造取得建筑物专有部分所有权的单位或者个人", "其他符合法律法规规定的单位或者个人"]⟩
theorem rule_4ff48313a194_19 (e : Evidence) :
    confirmed check_4ff48313a194_19 e = true ↔ e.sameCase = true ∧ e.common check_4ff48313a194_19.head = .yes ∧
      (∃ s ∈ check_4ff48313a194_19.items, matched check_4ff48313a194_19 e s = true) ∧
      (requiresAll check_4ff48313a194_19.mode = true → ∀ s ∈ check_4ff48313a194_19.items, accounted check_4ff48313a194_19 e s = true) :=
  confirmed_iff check_4ff48313a194_19 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二十八条（节选）　有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：（一）经百分之二十以上的业主提议；（二）发生重大事故或者紧急事件需要及时处理；（三）业主大会议事规则或者管理规约规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_4ff48313a194_28 : Rule :=
  ⟨"有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议：", .reason, ["经百分之二十以上的业主提议", "发生重大事故或者紧急事件需要及时处理", "业主大会议事规则或者管理规约规定的其他情形"]⟩
theorem rule_4ff48313a194_28 (e : Evidence) :
    confirmed check_4ff48313a194_28 e = true ↔ e.sameCase = true ∧ e.common check_4ff48313a194_28.head = .yes ∧
      (∃ s ∈ check_4ff48313a194_28.items, matched check_4ff48313a194_28 e s = true) ∧
      (requiresAll check_4ff48313a194_28.mode = true → ∀ s ∈ check_4ff48313a194_28.items, accounted check_4ff48313a194_28 e s = true) :=
  confirmed_iff check_4ff48313a194_28 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五十六条（节选）　物业服务人不得有下列行为：（一）擅自设置收费项目、提高收费标准或者重复收费；（二）只收取费用不提供服务，或者所收取的费用与提供的服务质价不符；（三）采取停止供水、供电、供燃气、供热或者限制使用门禁、电梯等影响业主正常生活的方式催交物业费；（四）擅自利用业主共有部分开展经营活动；（五）挪用、侵占、隐瞒业主共有资金；（六）虚增、截留由业主支付的建筑物及其附属设施的维修、检测等费用，以及业主共同支付的其他费用；（七）违法提供、泄露、出售在物业服务活动中获取的业主、物业使用人的个人信息；（八）强迫业主购买指定商品或者服务；（九）与业主委员会委员串通，损害业主利益；（十）其他损害业主合法权益的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_4ff48313a194_56 : Rule :=
  ⟨"物业服务人不得有下列行为：", .prohibited, ["擅自设置收费项目、提高收费标准或者重复收费", "只收取费用不提供服务，或者所收取的费用与提供的服务质价不符", "采取停止供水、供电、供燃气、供热或者限制使用门禁、电梯等影响业主正常生活的方式催交物业费", "擅自利用业主共有部分开展经营活动", "挪用、侵占、隐瞒业主共有资金", "虚增、截留由业主支付的建筑物及其附属设施的维修、检测等费用，以及业主共同支付的其他费用", "违法提供、泄露、出售在物业服务活动中获取的业主、物业使用人的个人信息", "强迫业主购买指定商品或者服务", "与业主委员会委员串通，损害业主利益", "其他损害业主合法权益的行为"]⟩
theorem rule_4ff48313a194_56 (e : Evidence) :
    confirmed check_4ff48313a194_56 e = true ↔ e.sameCase = true ∧ e.common check_4ff48313a194_56.head = .yes ∧
      (∃ s ∈ check_4ff48313a194_56.items, matched check_4ff48313a194_56 e s = true) ∧
      (requiresAll check_4ff48313a194_56.mode = true → ∀ s ∈ check_4ff48313a194_56.items, accounted check_4ff48313a194_56 e s = true) :=
  confirmed_iff check_4ff48313a194_56 e
set_option maxRecDepth 4096 in
example : tests check_4ff48313a194_56 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五十一条（节选）　有下列情形之一的区域，自治区人民政府环境保护主管部门应当暂停审批其新增重点污染物排放总量的建设项目环境影响评价文件：（一）发生重大环境污染事故和造成生态破坏的；（二）超过重点污染物排放总量控制指标，或者未完成年度重点污染物减排指标的；（三）土壤环境质量下降或者优先保护类耕地面积减少的；（四）国家规定暂停审批建设项目环境影响评价文件的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_b58c4cce1097_51 : Rule :=
  ⟨"有下列情形之一的区域，自治区人民政府环境保护主管部门应当暂停审批其新增重点污染物排放总量的建设项目环境影响评价文件：", .reason, ["发生重大环境污染事故和造成生态破坏的", "超过重点污染物排放总量控制指标，或者未完成年度重点污染物减排指标的", "土壤环境质量下降或者优先保护类耕地面积减少的", "国家规定暂停审批建设项目环境影响评价文件的其他情形"]⟩
theorem rule_b58c4cce1097_51 (e : Evidence) :
    confirmed check_b58c4cce1097_51 e = true ↔ e.sameCase = true ∧ e.common check_b58c4cce1097_51.head = .yes ∧
      (∃ s ∈ check_b58c4cce1097_51.items, matched check_b58c4cce1097_51 e s = true) ∧
      (requiresAll check_b58c4cce1097_51.mode = true → ∀ s ∈ check_b58c4cce1097_51.items, accounted check_b58c4cce1097_51 e s = true) :=
  confirmed_iff check_b58c4cce1097_51 e
set_option maxRecDepth 4096 in
example : tests check_b58c4cce1097_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第二十六条（节选）　地方政府粮食储备承储企业应当遵守下列规定，确保粮食储备安全：（一）建立健全内控制度，防范和控制风险；（二）确保粮食储备数量真实，库存账实相符、账账相符，地方政府粮食储备库存损耗按照国家和自治区有关规定执行；（三）执行粮食储备质量和食品安全指标检验监测制度，保证地方政府粮食储备符合规定的质量标准和食品安全标准；（四）严格执行国家和自治区粮食储存管理制度，实行专仓储存、专人保管、专账记载。
连续编号分项核对·逐项要求的履行记录
-/
def check_66cf3fe83bc4_26 : Rule :=
  ⟨"地方政府粮食储备承储企业应当遵守下列规定，确保粮食储备安全：", .duty, ["建立健全内控制度，防范和控制风险", "确保粮食储备数量真实，库存账实相符、账账相符，地方政府粮食储备库存损耗按照国家和自治区有关规定执行", "执行粮食储备质量和食品安全指标检验监测制度，保证地方政府粮食储备符合规定的质量标准和食品安全标准", "严格执行国家和自治区粮食储存管理制度，实行专仓储存、专人保管、专账记载"]⟩
theorem rule_66cf3fe83bc4_26 (e : Evidence) :
    confirmed check_66cf3fe83bc4_26 e = true ↔ e.sameCase = true ∧ e.common check_66cf3fe83bc4_26.head = .yes ∧
      (∃ s ∈ check_66cf3fe83bc4_26.items, matched check_66cf3fe83bc4_26 e s = true) ∧
      (requiresAll check_66cf3fe83bc4_26.mode = true → ∀ s ∈ check_66cf3fe83bc4_26.items, accounted check_66cf3fe83bc4_26 e s = true) :=
  confirmed_iff check_66cf3fe83bc4_26 e
set_option maxRecDepth 4096 in
example : tests check_66cf3fe83bc4_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第十九条（节选）　县级以上人民政府对下列工作进行重点监督：（一）行政执法重要制度落实情况；（二）本行政区域行政执法监督机关开展行政执法监督工作情况；（三）法治化营商环境推进落实情况；（四）行政执法责任制落实情况；（五）行政执法体制改革依法推进情况；（六）依法承接行政处罚权的乡镇人民政府、街道办事处执法能力建设以及实施行政处罚情况；（七）监察建议、司法建议和检察建议落实情况；（八）其他应当重点监督的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a1852eeacfb2_19 : Rule :=
  ⟨"县级以上人民政府对下列工作进行重点监督：", .candidate, ["行政执法重要制度落实情况", "本行政区域行政执法监督机关开展行政执法监督工作情况", "法治化营商环境推进落实情况", "行政执法责任制落实情况", "行政执法体制改革依法推进情况", "依法承接行政处罚权的乡镇人民政府、街道办事处执法能力建设以及实施行政处罚情况", "监察建议、司法建议和检察建议落实情况", "其他应当重点监督的事项"]⟩
theorem rule_a1852eeacfb2_19 (e : Evidence) :
    confirmed check_a1852eeacfb2_19 e = true ↔ e.sameCase = true ∧ e.common check_a1852eeacfb2_19.head = .yes ∧
      (∃ s ∈ check_a1852eeacfb2_19.items, matched check_a1852eeacfb2_19 e s = true) ∧
      (requiresAll check_a1852eeacfb2_19.mode = true → ∀ s ∈ check_a1852eeacfb2_19.items, accounted check_a1852eeacfb2_19 e s = true) :=
  confirmed_iff check_a1852eeacfb2_19 e
set_option maxRecDepth 4096 in
example : tests check_a1852eeacfb2_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第二十条（节选）　县级以上人民政府所属工作部门对本系统下列工作进行重点监督：（一）法律法规规章的执行情况；（二）严格规范公正文明执法情况；（三）行政执法制度落实情况；（四）行政执法监督机制和能力建设情况；（五）其他应当重点监督的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a1852eeacfb2_20 : Rule :=
  ⟨"县级以上人民政府所属工作部门对本系统下列工作进行重点监督：", .candidate, ["法律法规规章的执行情况", "严格规范公正文明执法情况", "行政执法制度落实情况", "行政执法监督机制和能力建设情况", "其他应当重点监督的事项"]⟩
theorem rule_a1852eeacfb2_20 (e : Evidence) :
    confirmed check_a1852eeacfb2_20 e = true ↔ e.sameCase = true ∧ e.common check_a1852eeacfb2_20.head = .yes ∧
      (∃ s ∈ check_a1852eeacfb2_20.items, matched check_a1852eeacfb2_20 e s = true) ∧
      (requiresAll check_a1852eeacfb2_20.mode = true → ∀ s ∈ check_a1852eeacfb2_20.items, accounted check_a1852eeacfb2_20 e s = true) :=
  confirmed_iff check_a1852eeacfb2_20 e
set_option maxRecDepth 4096 in
example : tests check_a1852eeacfb2_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第二十三条（节选）　行政执法监督机关实施行政执法监督，可以采取下列措施：（一）听取被监督机关行政执法工作情况报告；（二）查阅、复制、调取行政执法案卷或者有关文字、音像资料、电子数据和其他有关材料；（三）听取行政执法机关及其行政执法人员陈述事实、说明理由；（四）组织实地调查、勘验或者进行必要的录音、录像、拍照、抽样等；（五）委托符合法定条件的社会组织进行鉴定、评估、检测、勘验等；（六）组织召开听证会、专家论证会；（七）法律、法规、规章规定的其他监督措施。
连续编号分项核对·列举事项的分项归属
-/
def check_a1852eeacfb2_23 : Rule :=
  ⟨"行政执法监督机关实施行政执法监督，可以采取下列措施：", .candidate, ["听取被监督机关行政执法工作情况报告", "查阅、复制、调取行政执法案卷或者有关文字、音像资料、电子数据和其他有关材料", "听取行政执法机关及其行政执法人员陈述事实、说明理由", "组织实地调查、勘验或者进行必要的录音、录像、拍照、抽样等", "委托符合法定条件的社会组织进行鉴定、评估、检测、勘验等", "组织召开听证会、专家论证会", "法律、法规、规章规定的其他监督措施"]⟩
theorem rule_a1852eeacfb2_23 (e : Evidence) :
    confirmed check_a1852eeacfb2_23 e = true ↔ e.sameCase = true ∧ e.common check_a1852eeacfb2_23.head = .yes ∧
      (∃ s ∈ check_a1852eeacfb2_23.items, matched check_a1852eeacfb2_23 e s = true) ∧
      (requiresAll check_a1852eeacfb2_23.mode = true → ∀ s ∈ check_a1852eeacfb2_23.items, accounted check_a1852eeacfb2_23 e s = true) :=
  confirmed_iff check_a1852eeacfb2_23 e
set_option maxRecDepth 4096 in
example : tests check_a1852eeacfb2_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第十三条（节选）　辅警应当具备下列条件：（一）具有中华人民共和国国籍；（二）拥护宪法，遵守国家法律、法规；（三）年满十八周岁；（四）具有良好的政治素质和道德品行；（五）具有高中以上文化程度和履行岗位职责所需的工作能力；（六）具有正常履职所需要的身体条件和心理素质；（七）国家和自治区规定的其他条件。
连续编号分项核对·逐项要求的履行记录
-/
def check_9287342dd5f6_13 : Rule :=
  ⟨"辅警应当具备下列条件：", .duty, ["具有中华人民共和国国籍", "拥护宪法，遵守国家法律、法规", "年满十八周岁", "具有良好的政治素质和道德品行", "具有高中以上文化程度和履行岗位职责所需的工作能力", "具有正常履职所需要的身体条件和心理素质", "国家和自治区规定的其他条件"]⟩
theorem rule_9287342dd5f6_13 (e : Evidence) :
    confirmed check_9287342dd5f6_13 e = true ↔ e.sameCase = true ∧ e.common check_9287342dd5f6_13.head = .yes ∧
      (∃ s ∈ check_9287342dd5f6_13.items, matched check_9287342dd5f6_13 e s = true) ∧
      (requiresAll check_9287342dd5f6_13.mode = true → ∀ s ∈ check_9287342dd5f6_13.items, accounted check_9287342dd5f6_13 e s = true) :=
  confirmed_iff check_9287342dd5f6_13 e
set_option maxRecDepth 4096 in
example : tests check_9287342dd5f6_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第十四条（节选）　招聘辅警时，同等条件下优先聘用以下人员：（一）烈士遗属、因公牺牲军人和人民警察遗属；（二）退役军人、退出国家综合性消防救援队伍的救援人员；（三）见义勇为人员、民族团结进步模范个人；（四）警察类或者政法类院校毕业生；（五）具有岗位所需专业资质和专门技能人员；（六）国家和自治区规定的其他优先聘用情形。
连续编号分项核对·列举事项的分项归属
-/
def check_9287342dd5f6_14 : Rule :=
  ⟨"招聘辅警时，同等条件下优先聘用以下人员：", .candidate, ["烈士遗属、因公牺牲军人和人民警察遗属", "退役军人、退出国家综合性消防救援队伍的救援人员", "见义勇为人员、民族团结进步模范个人", "警察类或者政法类院校毕业生", "具有岗位所需专业资质和专门技能人员", "国家和自治区规定的其他优先聘用情形"]⟩
theorem rule_9287342dd5f6_14 (e : Evidence) :
    confirmed check_9287342dd5f6_14 e = true ↔ e.sameCase = true ∧ e.common check_9287342dd5f6_14.head = .yes ∧
      (∃ s ∈ check_9287342dd5f6_14.items, matched check_9287342dd5f6_14 e s = true) ∧
      (requiresAll check_9287342dd5f6_14.mode = true → ∀ s ∈ check_9287342dd5f6_14.items, accounted check_9287342dd5f6_14 e s = true) :=
  confirmed_iff check_9287342dd5f6_14 e
set_option maxRecDepth 4096 in
example : tests check_9287342dd5f6_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第十六条（节选）　具有下列情形之一的，不得招聘为辅警：（一）曾被追究刑事责任或者涉嫌犯罪尚未结案的；（二）曾被开除公职或者因违法违纪被辞退、解除劳动合同的；（三）被依法列为失信惩戒对象的；（四）国家和自治区规定的不适合从事警务辅助工作的其他情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_9287342dd5f6_16 : Rule :=
  ⟨"具有下列情形之一的，不得招聘为辅警：", .prohibited, ["曾被追究刑事责任或者涉嫌犯罪尚未结案的", "曾被开除公职或者因违法违纪被辞退、解除劳动合同的", "被依法列为失信惩戒对象的", "国家和自治区规定的不适合从事警务辅助工作的其他情形"]⟩
theorem rule_9287342dd5f6_16 (e : Evidence) :
    confirmed check_9287342dd5f6_16 e = true ↔ e.sameCase = true ∧ e.common check_9287342dd5f6_16.head = .yes ∧
      (∃ s ∈ check_9287342dd5f6_16.items, matched check_9287342dd5f6_16 e s = true) ∧
      (requiresAll check_9287342dd5f6_16.mode = true → ∀ s ∈ check_9287342dd5f6_16.items, accounted check_9287342dd5f6_16 e s = true) :=
  confirmed_iff check_9287342dd5f6_16 e
set_option maxRecDepth 4096 in
example : tests check_9287342dd5f6_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二十三条（节选）　辅警享有下列权利：（一）获得履行职责必要的工作条件和安全保护；（二）依法获得劳动报酬，享受福利、社会保险待遇；（三）享受带薪年休假、产假、婚丧假等休假；（四）参加培训；（五）对所在单位工作提出意见和建议；（六）依法解除劳动合同；（七）对劳动争议依法申请调解、仲裁、提起诉讼或者协商解决；（八）法律、法规规定和劳动合同约定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_9287342dd5f6_23 : Rule :=
  ⟨"辅警享有下列权利：", .candidate, ["获得履行职责必要的工作条件和安全保护", "依法获得劳动报酬，享受福利、社会保险待遇", "享受带薪年休假、产假、婚丧假等休假", "参加培训", "对所在单位工作提出意见和建议", "依法解除劳动合同", "对劳动争议依法申请调解、仲裁、提起诉讼或者协商解决", "法律、法规规定和劳动合同约定的其他权利"]⟩
theorem rule_9287342dd5f6_23 (e : Evidence) :
    confirmed check_9287342dd5f6_23 e = true ↔ e.sameCase = true ∧ e.common check_9287342dd5f6_23.head = .yes ∧
      (∃ s ∈ check_9287342dd5f6_23.items, matched check_9287342dd5f6_23 e s = true) ∧
      (requiresAll check_9287342dd5f6_23.mode = true → ∀ s ∈ check_9287342dd5f6_23.items, accounted check_9287342dd5f6_23 e s = true) :=
  confirmed_iff check_9287342dd5f6_23 e
set_option maxRecDepth 4096 in
example : tests check_9287342dd5f6_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第二十六条（节选）　道路货物运输站（场）经营者不得实施下列行为：（一）将受理的运输业务交由不具备相应运输资格的经营者承运；（二）承接应当办理相关审批手续而未办理的货物；（三）承运禁运物品或者违反规定承运管制物品；（四）法律、法规禁止实施的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_cf90d061170f_26 : Rule :=
  ⟨"道路货物运输站（场）经营者不得实施下列行为：", .prohibited, ["将受理的运输业务交由不具备相应运输资格的经营者承运", "承接应当办理相关审批手续而未办理的货物", "承运禁运物品或者违反规定承运管制物品", "法律、法规禁止实施的其他行为"]⟩
theorem rule_cf90d061170f_26 (e : Evidence) :
    confirmed check_cf90d061170f_26 e = true ↔ e.sameCase = true ∧ e.common check_cf90d061170f_26.head = .yes ∧
      (∃ s ∈ check_cf90d061170f_26.items, matched check_cf90d061170f_26 e s = true) ∧
      (requiresAll check_cf90d061170f_26.mode = true → ∀ s ∈ check_cf90d061170f_26.items, accounted check_cf90d061170f_26 e s = true) :=
  confirmed_iff check_cf90d061170f_26 e
set_option maxRecDepth 4096 in
example : tests check_cf90d061170f_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四十三条（节选）　任何单位和个人不得利用邮件、快件寄递含有下列内容的物品：（一）煽动颠覆国家政权、推翻社会主义制度或者分裂国家、破坏国家统一，危害国家安全的；（二）泄露国家秘密的；（三）散布谣言扰乱社会秩序，破坏社会稳定的；（四）煽动民族仇恨、民族歧视，破坏民族团结的；（五）宣扬邪教或者迷信的；（六）散布淫秽、赌博、恐怖信息或者教唆犯罪的；（七）法律、法规禁止的其他内容。
连续编号分项核对·列举禁令的行为命中
-/
def check_2a37d639f7de_43 : Rule :=
  ⟨"任何单位和个人不得利用邮件、快件寄递含有下列内容的物品：", .prohibited, ["煽动颠覆国家政权、推翻社会主义制度或者分裂国家、破坏国家统一，危害国家安全的", "泄露国家秘密的", "散布谣言扰乱社会秩序，破坏社会稳定的", "煽动民族仇恨、民族歧视，破坏民族团结的", "宣扬邪教或者迷信的", "散布淫秽、赌博、恐怖信息或者教唆犯罪的", "法律、法规禁止的其他内容"]⟩
theorem rule_2a37d639f7de_43 (e : Evidence) :
    confirmed check_2a37d639f7de_43 e = true ↔ e.sameCase = true ∧ e.common check_2a37d639f7de_43.head = .yes ∧
      (∃ s ∈ check_2a37d639f7de_43.items, matched check_2a37d639f7de_43 e s = true) ∧
      (requiresAll check_2a37d639f7de_43.mode = true → ∀ s ∈ check_2a37d639f7de_43.items, accounted check_2a37d639f7de_43 e s = true) :=
  confirmed_iff check_2a37d639f7de_43 e
set_option maxRecDepth 4096 in
example : tests check_2a37d639f7de_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三十条（节选）　禁止实施下列破坏铁路安全管理秩序、危及铁路安全的行为：（一）擅自进入列车司机室、机械室等工作区域；（二）擅自进入设备管理和行车调度等工作场所；（三）采取干扰车门关闭等方式影响列车运行；（四）非紧急情况下擅自使用列车上应急设备设施；（五）在铁路车站的禁烟区域吸烟，或者在铁路列车禁烟区域使用引发列车烟雾报警的物品；（六）翻越站台、闸机；（七）辱骂其他旅客、铁路运输企业工作人员；（八）法律、法规禁止的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_4dbc59060259_30 : Rule :=
  ⟨"禁止实施下列破坏铁路安全管理秩序、危及铁路安全的行为：", .prohibited, ["擅自进入列车司机室、机械室等工作区域", "擅自进入设备管理和行车调度等工作场所", "采取干扰车门关闭等方式影响列车运行", "非紧急情况下擅自使用列车上应急设备设施", "在铁路车站的禁烟区域吸烟，或者在铁路列车禁烟区域使用引发列车烟雾报警的物品", "翻越站台、闸机", "辱骂其他旅客、铁路运输企业工作人员", "法律、法规禁止的其他行为"]⟩
theorem rule_4dbc59060259_30 (e : Evidence) :
    confirmed check_4dbc59060259_30 e = true ↔ e.sameCase = true ∧ e.common check_4dbc59060259_30.head = .yes ∧
      (∃ s ∈ check_4dbc59060259_30.items, matched check_4dbc59060259_30 e s = true) ∧
      (requiresAll check_4dbc59060259_30.mode = true → ∀ s ∈ check_4dbc59060259_30.items, accounted check_4dbc59060259_30 e s = true) :=
  confirmed_iff check_4dbc59060259_30 e
set_option maxRecDepth 4096 in
example : tests check_4dbc59060259_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第十六条（节选）　用人单位不得有下列影响集体协商的行为：（一）妨碍、阻挠协商代表履行职责；（二）妨碍、阻挠工会帮助、指导职工开展集体协商；（三）法律、法规、规章规定的其他禁止性行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_505ecf508649_16 : Rule :=
  ⟨"用人单位不得有下列影响集体协商的行为：", .prohibited, ["妨碍、阻挠协商代表履行职责", "妨碍、阻挠工会帮助、指导职工开展集体协商", "法律、法规、规章规定的其他禁止性行为"]⟩
theorem rule_505ecf508649_16 (e : Evidence) :
    confirmed check_505ecf508649_16 e = true ↔ e.sameCase = true ∧ e.common check_505ecf508649_16.head = .yes ∧
      (∃ s ∈ check_505ecf508649_16.items, matched check_505ecf508649_16 e s = true) ∧
      (requiresAll check_505ecf508649_16.mode = true → ∀ s ∈ check_505ecf508649_16.items, accounted check_505ecf508649_16 e s = true) :=
  confirmed_iff check_505ecf508649_16 e
set_option maxRecDepth 4096 in
example : tests check_505ecf508649_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四十六条（节选）　违反本条例规定，用人单位有下列行为之一，由人力资源和社会保障行政部门责令其在十五日内改正：（一）无正当理由拒绝或者拖延答复另一方集体协商要求的；（二）拒绝提供或者不按时、不如实提供有关集体协商所需情况和资料的；（三）经双方协商达成一致意见后应当签订集体合同，拒绝签订的；（四）妨碍、阻挠协商代表履行职责的；（五）妨碍、阻挠工会帮助、指导职工开展集体协商的；（六）不按照规定报送集体合同审查的。
连续编号分项核对·择一事由的触发
-/
def check_505ecf508649_46 : Rule :=
  ⟨"违反本条例规定，用人单位有下列行为之一，由人力资源和社会保障行政部门责令其在十五日内改正：", .reason, ["无正当理由拒绝或者拖延答复另一方集体协商要求的", "拒绝提供或者不按时、不如实提供有关集体协商所需情况和资料的", "经双方协商达成一致意见后应当签订集体合同，拒绝签订的", "妨碍、阻挠协商代表履行职责的", "妨碍、阻挠工会帮助、指导职工开展集体协商的", "不按照规定报送集体合同审查的"]⟩
theorem rule_505ecf508649_46 (e : Evidence) :
    confirmed check_505ecf508649_46 e = true ↔ e.sameCase = true ∧ e.common check_505ecf508649_46.head = .yes ∧
      (∃ s ∈ check_505ecf508649_46.items, matched check_505ecf508649_46 e s = true) ∧
      (requiresAll check_505ecf508649_46.mode = true → ∀ s ∈ check_505ecf508649_46.items, accounted check_505ecf508649_46 e s = true) :=
  confirmed_iff check_505ecf508649_46 e
set_option maxRecDepth 4096 in
example : tests check_505ecf508649_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第五条（节选）　工会的权利：（一）依法维护劳动者的民主权利、劳动权利、获取劳动报酬的权利和其他合法权益；（二）参与本企业涉及职工利益规章制度的研究制定；（三）对本企业违反法律法规、侵犯职工合法权益的情况依法进行监督；（四）依法督促企业不断改善劳动条件和安全卫生设施。
连续编号分项核对·列举事项的分项归属
-/
def check_f13fb516ab1d_5 : Rule :=
  ⟨"工会的权利：", .candidate, ["依法维护劳动者的民主权利、劳动权利、获取劳动报酬的权利和其他合法权益", "参与本企业涉及职工利益规章制度的研究制定", "对本企业违反法律法规、侵犯职工合法权益的情况依法进行监督", "依法督促企业不断改善劳动条件和安全卫生设施"]⟩
theorem rule_f13fb516ab1d_5 (e : Evidence) :
    confirmed check_f13fb516ab1d_5 e = true ↔ e.sameCase = true ∧ e.common check_f13fb516ab1d_5.head = .yes ∧
      (∃ s ∈ check_f13fb516ab1d_5.items, matched check_f13fb516ab1d_5 e s = true) ∧
      (requiresAll check_f13fb516ab1d_5.mode = true → ∀ s ∈ check_f13fb516ab1d_5.items, accounted check_f13fb516ab1d_5 e s = true) :=
  confirmed_iff check_f13fb516ab1d_5 e
set_option maxRecDepth 4096 in
example : tests check_f13fb516ab1d_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第十七条（节选）　企业有下列行为之一的，工会有权提请有关部门检查处理：（一）非法收取劳动者保证金、风险金、抵押金、培训费或强迫劳动者入股的；（二）扣押劳动者身份证、暂住证或其他有效证件的；（三）不经劳动者和工会同意延长工作时间、加班，或虽经同意但不依法给付报酬的；（四）克扣劳动者工资和奖金的；（五）欠缴、拒缴或截留已扣缴的劳动者社会保险费用的；（六）挪用、侵吞或非法占用劳动者住房公积金或其他福利费用的；（七）生产场所存在明显事故隐患，可能会发生伤亡事故而强令劳动者作业的；（八）违法解雇、处分劳动者的；（九）对劳动者搜身、拘禁、侮辱、体罚、殴打或强迫劳动的；（十）违反法律、法规损害劳动者利益的其他行为。
连续编号分项核对·择一事由的触发
-/
def check_f13fb516ab1d_17 : Rule :=
  ⟨"企业有下列行为之一的，工会有权提请有关部门检查处理：", .reason, ["非法收取劳动者保证金、风险金、抵押金、培训费或强迫劳动者入股的", "扣押劳动者身份证、暂住证或其他有效证件的", "不经劳动者和工会同意延长工作时间、加班，或虽经同意但不依法给付报酬的", "克扣劳动者工资和奖金的", "欠缴、拒缴或截留已扣缴的劳动者社会保险费用的", "挪用、侵吞或非法占用劳动者住房公积金或其他福利费用的", "生产场所存在明显事故隐患，可能会发生伤亡事故而强令劳动者作业的", "违法解雇、处分劳动者的", "对劳动者搜身、拘禁、侮辱、体罚、殴打或强迫劳动的", "违反法律、法规损害劳动者利益的其他行为"]⟩
theorem rule_f13fb516ab1d_17 (e : Evidence) :
    confirmed check_f13fb516ab1d_17 e = true ↔ e.sameCase = true ∧ e.common check_f13fb516ab1d_17.head = .yes ∧
      (∃ s ∈ check_f13fb516ab1d_17.items, matched check_f13fb516ab1d_17 e s = true) ∧
      (requiresAll check_f13fb516ab1d_17.mode = true → ∀ s ∈ check_f13fb516ab1d_17.items, accounted check_f13fb516ab1d_17 e s = true) :=
  confirmed_iff check_f13fb516ab1d_17 e
set_option maxRecDepth 4096 in
example : tests check_f13fb516ab1d_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当依法履行预防未成年人犯罪工作职责，并指导村民委员会、居民委员会开展下列预防未成年人犯罪工作：（一）在学校、家长协助下，实时掌握本辖区未成年人的就学、就业、监护等信息，及时上报失学、失业等情况并给予帮助；（二）积极开展有针对性的预防未成年人犯罪宣传活动；（三）协助公安机关维护中小学校、幼儿园周边治安秩序，净化校园周边环境；（四）协助司法机关以及有关部门做好对接受社区矫正或者刑满释放未成年人的安置帮教；（五）配合父母或者其他监护人对有不良行为、严重不良行为的未成年人进行教育引导和个别教育；（六）预防未成年人犯罪的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_6ebf0ceac28a_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当依法履行预防未成年人犯罪工作职责，并指导村民委员会、居民委员会开展下列预防未成年人犯罪工作：", .candidate, ["在学校、家长协助下，实时掌握本辖区未成年人的就学、就业、监护等信息，及时上报失学、失业等情况并给予帮助", "积极开展有针对性的预防未成年人犯罪宣传活动", "协助公安机关维护中小学校、幼儿园周边治安秩序，净化校园周边环境", "协助司法机关以及有关部门做好对接受社区矫正或者刑满释放未成年人的安置帮教", "配合父母或者其他监护人对有不良行为、严重不良行为的未成年人进行教育引导和个别教育", "预防未成年人犯罪的其他工作"]⟩
theorem rule_6ebf0ceac28a_7 (e : Evidence) :
    confirmed check_6ebf0ceac28a_7 e = true ↔ e.sameCase = true ∧ e.common check_6ebf0ceac28a_7.head = .yes ∧
      (∃ s ∈ check_6ebf0ceac28a_7.items, matched check_6ebf0ceac28a_7 e s = true) ∧
      (requiresAll check_6ebf0ceac28a_7.mode = true → ∀ s ∈ check_6ebf0ceac28a_7.items, accounted check_6ebf0ceac28a_7 e s = true) :=
  confirmed_iff check_6ebf0ceac28a_7 e
set_option maxRecDepth 4096 in
example : tests check_6ebf0ceac28a_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第三十二条（节选）　对有严重不良行为的未成年人，公安机关可以根据具体情况，采取以下矫治教育措施：（一）予以训诫；（二）责令赔礼道歉、赔偿损失；（三）责令具结悔过；（四）责令定期报告活动情况；（五）责令遵守特定的行为规范，不得实施特定行为、接触特定人员或者进入特定场所；（六）责令接受心理辅导、行为矫治；（七）责令参加社会服务活动；（八）责令接受社会观护，由社会组织、有关机构在适当场所对未成年人进行教育、监督和管束；（九）其他适当的矫治教育措施。
连续编号分项核对·列举事项的分项归属
-/
def check_6ebf0ceac28a_32 : Rule :=
  ⟨"对有严重不良行为的未成年人，公安机关可以根据具体情况，采取以下矫治教育措施：", .candidate, ["予以训诫", "责令赔礼道歉、赔偿损失", "责令具结悔过", "责令定期报告活动情况", "责令遵守特定的行为规范，不得实施特定行为、接触特定人员或者进入特定场所", "责令接受心理辅导、行为矫治", "责令参加社会服务活动", "责令接受社会观护，由社会组织、有关机构在适当场所对未成年人进行教育、监督和管束", "其他适当的矫治教育措施"]⟩
theorem rule_6ebf0ceac28a_32 (e : Evidence) :
    confirmed check_6ebf0ceac28a_32 e = true ↔ e.sameCase = true ∧ e.common check_6ebf0ceac28a_32.head = .yes ∧
      (∃ s ∈ check_6ebf0ceac28a_32.items, matched check_6ebf0ceac28a_32 e s = true) ∧
      (requiresAll check_6ebf0ceac28a_32.mode = true → ∀ s ∈ check_6ebf0ceac28a_32.items, accounted check_6ebf0ceac28a_32 e s = true) :=
  confirmed_iff check_6ebf0ceac28a_32 e
set_option maxRecDepth 4096 in
example : tests check_6ebf0ceac28a_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第二十一条（节选）　食品小作坊、小餐饮店、小食杂店在领取营业执照后，生产加工、经营前，应当到所在地县（市、区）市场监督管理部门进行登记，并提供下列材料：（一）申请书；（二）申请人身份证明复印件；（三）营业执照复印件；（四）拟生产加工或者经营的食品品种、原辅料清单、工艺流程说明、设备实施清单；（五）生产加工或者经营场所周围环境、各功能区布局、设备布局、卫生防护设施等平面图；（六）食品安全承诺书；（七）从业人员健康证明。
连续编号分项核对·逐项要求的履行记录
-/
def check_60dd0b435128_21 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店在领取营业执照后，生产加工、经营前，应当到所在地县（市、区）市场监督管理部门进行登记，并提供下列材料：", .duty, ["申请书", "申请人身份证明复印件", "营业执照复印件", "拟生产加工或者经营的食品品种、原辅料清单、工艺流程说明、设备实施清单", "生产加工或者经营场所周围环境、各功能区布局、设备布局、卫生防护设施等平面图", "食品安全承诺书", "从业人员健康证明"]⟩
theorem rule_60dd0b435128_21 (e : Evidence) :
    confirmed check_60dd0b435128_21 e = true ↔ e.sameCase = true ∧ e.common check_60dd0b435128_21.head = .yes ∧
      (∃ s ∈ check_60dd0b435128_21.items, matched check_60dd0b435128_21 e s = true) ∧
      (requiresAll check_60dd0b435128_21.mode = true → ∀ s ∈ check_60dd0b435128_21.items, accounted check_60dd0b435128_21 e s = true) :=
  confirmed_iff check_60dd0b435128_21 e
set_option maxRecDepth 4096 in
example : tests check_60dd0b435128_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第二十八条（节选）　禁止小食杂店经营下列食品：（一）保健食品；（二）特殊医学用途配方食品；（三）婴幼儿配方乳粉和其他婴幼儿配方食品；（四）法律、法规禁止经营的其他食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_60dd0b435128_28 : Rule :=
  ⟨"禁止小食杂店经营下列食品：", .prohibited, ["保健食品", "特殊医学用途配方食品", "婴幼儿配方乳粉和其他婴幼儿配方食品", "法律、法规禁止经营的其他食品"]⟩
theorem rule_60dd0b435128_28 (e : Evidence) :
    confirmed check_60dd0b435128_28 e = true ↔ e.sameCase = true ∧ e.common check_60dd0b435128_28.head = .yes ∧
      (∃ s ∈ check_60dd0b435128_28.items, matched check_60dd0b435128_28 e s = true) ∧
      (requiresAll check_60dd0b435128_28.mode = true → ∀ s ∈ check_60dd0b435128_28.items, accounted check_60dd0b435128_28 e s = true) :=
  confirmed_iff check_60dd0b435128_28 e
set_option maxRecDepth 4096 in
example : tests check_60dd0b435128_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第七条（节选）　管委会履行下列职责：（一）负责法律、法规及相关政策在开发区的贯彻实施，制定开发区的各项管理制度；（二）编制开发区总体规划和专项发展规划，经批准后组织实施；（三）按照规定权限审批、核准各类投资项目；（四）负责开发区招商引资、进出口贸易和对外经济技术合作等工作；（五）负责开发区财政事务、国有资产管理、投资、融资工作；（六）负责开发区公共设施、基础设施的规划、建设和管理；（七）负责开发区的环境保护、安全生产、食品安全、统计、人力资源和社会保障、社会治安管理工作；（八）协调配合规划、国土资源、工商、税务、质量技术监督等部门设在开发区内派出机构的工作；（九）行使开发区的其他职权。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_5e04ada246c0_7 : Rule :=
  ⟨"管委会履行下列职责：", .role, ["负责法律、法规及相关政策在开发区的贯彻实施，制定开发区的各项管理制度", "编制开发区总体规划和专项发展规划，经批准后组织实施", "按照规定权限审批、核准各类投资项目", "负责开发区招商引资、进出口贸易和对外经济技术合作等工作", "负责开发区财政事务、国有资产管理、投资、融资工作", "负责开发区公共设施、基础设施的规划、建设和管理", "负责开发区的环境保护、安全生产、食品安全、统计、人力资源和社会保障、社会治安管理工作", "协调配合规划、国土资源、工商、税务、质量技术监督等部门设在开发区内派出机构的工作", "行使开发区的其他职权"]⟩
theorem rule_5e04ada246c0_7 (e : Evidence) :
    confirmed check_5e04ada246c0_7 e = true ↔ e.sameCase = true ∧ e.common check_5e04ada246c0_7.head = .yes ∧
      (∃ s ∈ check_5e04ada246c0_7.items, matched check_5e04ada246c0_7 e s = true) ∧
      (requiresAll check_5e04ada246c0_7.mode = true → ∀ s ∈ check_5e04ada246c0_7.items, accounted check_5e04ada246c0_7 e s = true) :=
  confirmed_iff check_5e04ada246c0_7 e
set_option maxRecDepth 4096 in
example : tests check_5e04ada246c0_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
