import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第三条（节选）　沿海经济带发展应当立足辽宁，依托环渤海，服务东北，面向东北亚，健全与省内其他区域和东北腹地以及国内其他地区的互动合作机制，积极开展与东北亚及其他国家和地区的经济合作与交流，将沿海经济带建设成为东北地区对外开放的重要平台、东北亚重要的国际航运中心、具有国际竞争力的临港产业带、生态环境优美和人民生活富足的宜居区，形成我国沿海地区新的经济增长极。
适用语境与履行义务
-/
def check_0021bdbda01c_3 : Rule :=
  ⟨"沿海经济带发展", "沿海经济带发展", "", "立足辽宁，依托环渤海，服务东北，面向东北亚，健全与省内其他区域和东北腹地以及国内其他地区的互动合作机制，积极开展与东北亚及其他国家和地区的经济合作与交流，将沿海经济带建设成为东北地区对外开放的重要平台、东北亚重要的国际航运中心、具有国际竞争力的临港产业带、生态环境优美和人民生活富足的宜居区，形成我国沿海地区新的经济增长极", .duty⟩
theorem rule_0021bdbda01c_3 (e : Evidence) :
    review check_0021bdbda01c_3 e = outcome check_0021bdbda01c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0021bdbda01c_3.context = .yes ∧ e.party check_0021bdbda01c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0021bdbda01c_3.action = .yes ∧ qualification check_0021bdbda01c_3 e = .yes :=
  review_iff check_0021bdbda01c_3 e
example : tests check_0021bdbda01c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第十八条（节选）　对有法律规定的严重不良行为的适龄少年，其父母或者其他法定监护人以及学校可以按照有关法律规定将其转送专门学校接受义务教育。
适用语境与选择办理
-/
def check_97cce4475a5f_18 : Rule :=
  ⟨"对有法律规定的严重不良行为的适龄少年", "其父母或者其他法定监护人以及学校", "", "按照有关法律规定将其转送专门学校接受义务教育", .choice⟩
theorem rule_97cce4475a5f_18 (e : Evidence) :
    review check_97cce4475a5f_18 e = outcome check_97cce4475a5f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_97cce4475a5f_18.context = .yes ∧ e.party check_97cce4475a5f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97cce4475a5f_18.action = .yes ∧ qualification check_97cce4475a5f_18 e = .yes :=
  review_iff check_97cce4475a5f_18 e
example : tests check_97cce4475a5f_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第三条（节选）　开展乡村振兴促进工作，应当坚持中国共产党的领导，贯彻新发展理念，坚持农业农村优先发展、城乡融合发展和农民主体地位，坚持因地制宜、分类施策，坚持人与自然和谐共生，坚持深化改革创新、循序渐进，确保国家粮食安全，确保农村人口不发生规模性返贫致贫，着力提升乡村产业发展水平、乡村建设水平、乡村治理水平。
适用语境与履行义务
-/
def check_eb0bbe4c8b6d_3 : Rule :=
  ⟨"开展乡村振兴促进工作", "开展乡村振兴促进工作", "", "坚持中国共产党的领导，贯彻新发展理念，坚持农业农村优先发展、城乡融合发展和农民主体地位，坚持因地制宜、分类施策，坚持人与自然和谐共生，坚持深化改革创新、循序渐进，确保国家粮食安全，确保农村人口不发生规模性返贫致贫，着力提升乡村产业发展水平、乡村建设水平、乡村治理水平", .duty⟩
theorem rule_eb0bbe4c8b6d_3 (e : Evidence) :
    review check_eb0bbe4c8b6d_3 e = outcome check_eb0bbe4c8b6d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb0bbe4c8b6d_3.context = .yes ∧ e.party check_eb0bbe4c8b6d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb0bbe4c8b6d_3.action = .yes ∧ qualification check_eb0bbe4c8b6d_3 e = .yes :=
  review_iff check_eb0bbe4c8b6d_3 e
example : tests check_eb0bbe4c8b6d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三条（节选）　立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治省，深入推进法治辽宁建设，保障在法治轨道上实现辽宁全面振兴。
适用语境与履行义务
-/
def check_98337048664b_3 : Rule :=
  ⟨"立法", "立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治省，深入推进法治辽宁建设，保障在法治轨道上实现辽宁全面振兴", .duty⟩
theorem rule_98337048664b_3 (e : Evidence) :
    review check_98337048664b_3 e = outcome check_98337048664b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_98337048664b_3.context = .yes ∧ e.party check_98337048664b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98337048664b_3.action = .yes ∧ qualification check_98337048664b_3 e = .yes :=
  review_iff check_98337048664b_3 e
example : tests check_98337048664b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第二十三条（节选）　企业工资集体协商确定的最低工资不得低于当地政府确定的最低工资标准。
适用语境与禁止行为
-/
def check_872e9c994410_23 : Rule :=
  ⟨"企业工资集体协商确定的最低工资", "企业工资集体协商确定的最低工资", "", "低于当地政府确定的最低工资标准", .ban⟩
theorem rule_872e9c994410_23 (e : Evidence) :
    review check_872e9c994410_23 e = outcome check_872e9c994410_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_872e9c994410_23.context = .yes ∧ e.party check_872e9c994410_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872e9c994410_23.action = .yes ∧ qualification check_872e9c994410_23 e = .yes :=
  review_iff check_872e9c994410_23 e
example : tests check_872e9c994410_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第四十二条（节选）　职工和企业双方可以在工资专项集体合同期满前六十日内，向对方书面提出协商要约，进行下一轮的工资集体协商。
适用语境与选择办理
-/
def check_872e9c994410_42 : Rule :=
  ⟨"职工和企业双方", "职工和企业双方", "", "在工资专项集体合同期满前六十日内，向对方书面提出协商要约，进行下一轮的工资集体协商", .choice⟩
theorem rule_872e9c994410_42 (e : Evidence) :
    review check_872e9c994410_42 e = outcome check_872e9c994410_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_872e9c994410_42.context = .yes ∧ e.party check_872e9c994410_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872e9c994410_42.action = .yes ∧ qualification check_872e9c994410_42 e = .yes :=
  review_iff check_872e9c994410_42 e
example : tests check_872e9c994410_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第十九条（节选）　各级机关和有关部门、单位提供政务服务或者公共服务，应当精简程序、减少环节、缩短时限、优化流程。
适用语境与履行义务
-/
def check_40647c718fb4_19 : Rule :=
  ⟨"各级机关和有关部门、单位提供政务服务或者公共服务", "各级机关和有关部门、单位提供政务服务或者公共服务", "", "精简程序、减少环节、缩短时限、优化流程", .duty⟩
theorem rule_40647c718fb4_19 (e : Evidence) :
    review check_40647c718fb4_19 e = outcome check_40647c718fb4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_40647c718fb4_19.context = .yes ∧ e.party check_40647c718fb4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40647c718fb4_19.action = .yes ∧ qualification check_40647c718fb4_19 e = .yes :=
  review_iff check_40647c718fb4_19 e
example : tests check_40647c718fb4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第十五条（节选）　在具有视频采集功能技防系统的覆盖区域，应当设置明显提示性的标识。
适用语境与履行义务
-/
def check_e126017d3aba_15 : Rule :=
  ⟨"在具有视频采集功能技防系统的覆盖区域", "在具有视频采集功能技防系统的覆盖区域", "", "设置明显提示性的标识", .duty⟩
theorem rule_e126017d3aba_15 (e : Evidence) :
    review check_e126017d3aba_15 e = outcome check_e126017d3aba_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e126017d3aba_15.context = .yes ∧ e.party check_e126017d3aba_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e126017d3aba_15.action = .yes ∧ qualification check_e126017d3aba_15 e = .yes :=
  review_iff check_e126017d3aba_15 e
example : tests check_e126017d3aba_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第十八条（节选）　选区将已经登记确认选民资格的选民和按本实施细则第十七条新登记的选民列入选民名单，选民名单应当与单位职工名册或者户口簿及有关资料反复核对，做到不错、不漏、不重复。
适用语境与履行义务
-/
def check_d2e74a1f21c2_18 : Rule :=
  ⟨"选区将已经登记确认选民资格的选民和按本实施细则第十七条新登记的选民列入选民名单", "选民名单", "", "与单位职工名册或者户口簿及有关资料反复核对，做到不错、不漏、不重复", .duty⟩
theorem rule_d2e74a1f21c2_18 (e : Evidence) :
    review check_d2e74a1f21c2_18 e = outcome check_d2e74a1f21c2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2e74a1f21c2_18.context = .yes ∧ e.party check_d2e74a1f21c2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2e74a1f21c2_18.action = .yes ∧ qualification check_d2e74a1f21c2_18 e = .yes :=
  review_iff check_d2e74a1f21c2_18 e
example : tests check_d2e74a1f21c2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第二十条（节选）　基层妇女联合会应当协助和配合做好相关工作。
适用语境与履行义务
-/
def check_d7cc887e46a1_20 : Rule :=
  ⟨"基层妇女联合会", "基层妇女联合会", "", "协助和配合做好相关工作", .duty⟩
theorem rule_d7cc887e46a1_20 (e : Evidence) :
    review check_d7cc887e46a1_20 e = outcome check_d7cc887e46a1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7cc887e46a1_20.context = .yes ∧ e.party check_d7cc887e46a1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7cc887e46a1_20.action = .yes ∧ qualification check_d7cc887e46a1_20 e = .yes :=
  review_iff check_d7cc887e46a1_20 e
example : tests check_d7cc887e46a1_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第二十二条（节选）　地名标志必须按规范形式书（拼）写标准地名。
适用语境与履行义务
-/
def check_30a7c90e68c7_22 : Rule :=
  ⟨"地名标志", "地名标志", "", "按规范形式书（拼）写标准地名", .duty⟩
theorem rule_30a7c90e68c7_22 (e : Evidence) :
    review check_30a7c90e68c7_22 e = outcome check_30a7c90e68c7_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_30a7c90e68c7_22.context = .yes ∧ e.party check_30a7c90e68c7_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30a7c90e68c7_22.action = .yes ∧ qualification check_30a7c90e68c7_22 e = .yes :=
  review_iff check_30a7c90e68c7_22 e
example : tests check_30a7c90e68c7_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，坚持统筹发展和安全，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_bc112a34703f_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，坚持统筹发展和安全，从源头上防范化解重大安全风险", .duty⟩
theorem rule_bc112a34703f_3 (e : Evidence) :
    review check_bc112a34703f_3 e = outcome check_bc112a34703f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc112a34703f_3.context = .yes ∧ e.party check_bc112a34703f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc112a34703f_3.action = .yes ∧ qualification check_bc112a34703f_3 e = .yes :=
  review_iff check_bc112a34703f_3 e
example : tests check_bc112a34703f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第二条（节选）　代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_fb49ccef8641_2 : Rule :=
  ⟨"代表", "代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_fb49ccef8641_2 (e : Evidence) :
    review check_fb49ccef8641_2 e = outcome check_fb49ccef8641_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb49ccef8641_2.context = .yes ∧ e.party check_fb49ccef8641_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb49ccef8641_2.action = .yes ∧ qualification check_fb49ccef8641_2 e = .yes :=
  review_iff check_fb49ccef8641_2 e
example : tests check_fb49ccef8641_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第十四条（节选）　承包方用于承包地的土壤改良、灌溉等农业基础设施投入，在依法流转、自愿交回或者由发包方依法收回时，有权获得相应补偿。
适用语境与行使权利
-/
def check_06a8b8388e5b_14 : Rule :=
  ⟨"承包方用于承包地的土壤改良、灌溉等农业基础设施投入，在依法流转、自愿交回或者由发包方依法收回时", "承包方用于承包地的土壤改良、灌溉等农业基础设施投入，在依法流转、自愿交回或者由发包方依法收回时", "", "获得相应补偿", .right⟩
theorem rule_06a8b8388e5b_14 (e : Evidence) :
    review check_06a8b8388e5b_14 e = outcome check_06a8b8388e5b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a8b8388e5b_14.context = .yes ∧ e.party check_06a8b8388e5b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a8b8388e5b_14.action = .yes ∧ qualification check_06a8b8388e5b_14 e = .yes :=
  review_iff check_06a8b8388e5b_14 e
example : tests check_06a8b8388e5b_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第三十五条（节选）　执法检查应当紧扣法律、法规或者相关法律制度的规定，围绕法定职责、法律责任、配套制度、执行效果等，查找和推动解决影响实施的突出问题，保证法律、法规或者相关法律制度在本行政区域内的实施。
适用语境与履行义务
-/
def check_2f9819b82902_35 : Rule :=
  ⟨"执法检查", "执法检查", "", "紧扣法律、法规或者相关法律制度的规定，围绕法定职责、法律责任、配套制度、执行效果等，查找和推动解决影响实施的突出问题，保证法律、法规或者相关法律制度在本行政区域内的实施", .duty⟩
theorem rule_2f9819b82902_35 (e : Evidence) :
    review check_2f9819b82902_35 e = outcome check_2f9819b82902_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f9819b82902_35.context = .yes ∧ e.party check_2f9819b82902_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f9819b82902_35.action = .yes ∧ qualification check_2f9819b82902_35 e = .yes :=
  review_iff check_2f9819b82902_35 e
example : tests check_2f9819b82902_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第四十条（节选）　未取得建设用地规划许可证和建设用地批准手续的建设工程，设计部门不得对该项目工程进行设计。
适用语境与禁止行为
-/
def check_13dc0411ae5a_40 : Rule :=
  ⟨"未取得建设用地规划许可证和建设用地批准手续的建设工程", "设计部门", "", "对该项目工程进行设计", .ban⟩
theorem rule_13dc0411ae5a_40 (e : Evidence) :
    review check_13dc0411ae5a_40 e = outcome check_13dc0411ae5a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_13dc0411ae5a_40.context = .yes ∧ e.party check_13dc0411ae5a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13dc0411ae5a_40.action = .yes ∧ qualification check_13dc0411ae5a_40 e = .yes :=
  review_iff check_13dc0411ae5a_40 e
example : tests check_13dc0411ae5a_40 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第十九条（节选）　防雷装置必须符合国务院气象主管机构规定的使用要求。
适用语境与履行义务
-/
def check_65e28550e7d9_19 : Rule :=
  ⟨"防雷装置", "防雷装置", "", "符合国务院气象主管机构规定的使用要求", .duty⟩
theorem rule_65e28550e7d9_19 (e : Evidence) :
    review check_65e28550e7d9_19 e = outcome check_65e28550e7d9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_65e28550e7d9_19.context = .yes ∧ e.party check_65e28550e7d9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65e28550e7d9_19.action = .yes ∧ qualification check_65e28550e7d9_19 e = .yes :=
  review_iff check_65e28550e7d9_19 e
example : tests check_65e28550e7d9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第三十条（节选）　防汛抗旱指挥机构下达的蓄洪、分洪、滞洪的命令，有关单位和个人必须执行。
适用语境与履行义务
-/
def check_4f3523a4c652_30 : Rule :=
  ⟨"防汛抗旱指挥机构下达的蓄洪、分洪、滞洪的命令", "有关单位和个人", "", "执行", .duty⟩
theorem rule_4f3523a4c652_30 (e : Evidence) :
    review check_4f3523a4c652_30 e = outcome check_4f3523a4c652_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f3523a4c652_30.context = .yes ∧ e.party check_4f3523a4c652_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f3523a4c652_30.action = .yes ∧ qualification check_4f3523a4c652_30 e = .yes :=
  review_iff check_4f3523a4c652_30 e
example : tests check_4f3523a4c652_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第三十九条（节选）　约谈整改情况应当向社会公开。
适用语境与履行义务
-/
def check_a57b32c2d1d4_39 : Rule :=
  ⟨"约谈整改情况", "约谈整改情况", "", "向社会公开", .duty⟩
theorem rule_a57b32c2d1d4_39 (e : Evidence) :
    review check_a57b32c2d1d4_39 e = outcome check_a57b32c2d1d4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_a57b32c2d1d4_39.context = .yes ∧ e.party check_a57b32c2d1d4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a57b32c2d1d4_39.action = .yes ∧ qualification check_a57b32c2d1d4_39 e = .yes :=
  review_iff check_a57b32c2d1d4_39 e
example : tests check_a57b32c2d1d4_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第三十三条（节选）　市、县人民政府应当根据调查评估意见组织开展地下水环境保护和污染防治。
适用语境与履行义务
-/
def check_759fe2726129_33 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "", "根据调查评估意见组织开展地下水环境保护和污染防治", .duty⟩
theorem rule_759fe2726129_33 (e : Evidence) :
    review check_759fe2726129_33 e = outcome check_759fe2726129_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_759fe2726129_33.context = .yes ∧ e.party check_759fe2726129_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_759fe2726129_33.action = .yes ∧ qualification check_759fe2726129_33 e = .yes :=
  review_iff check_759fe2726129_33 e
example : tests check_759fe2726129_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第十九条（节选）　高中教育阶段应当教育学生较为全面地了解中国特色社会主义法律体系的基本框架、基本制度以及法律常识，全面认知家庭、婚姻、教育、劳动、继承等与学生个人成长相关的法律关系，初步具备参与法治实践、正确维护自身权利的能力。
适用语境与履行义务
-/
def check_5723ff26baf8_19 : Rule :=
  ⟨"高中教育阶段", "高中教育阶段", "", "教育学生较为全面地了解中国特色社会主义法律体系的基本框架、基本制度以及法律常识，全面认知家庭、婚姻、教育、劳动、继承等与学生个人成长相关的法律关系，初步具备参与法治实践、正确维护自身权利的能力", .duty⟩
theorem rule_5723ff26baf8_19 (e : Evidence) :
    review check_5723ff26baf8_19 e = outcome check_5723ff26baf8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5723ff26baf8_19.context = .yes ∧ e.party check_5723ff26baf8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5723ff26baf8_19.action = .yes ∧ qualification check_5723ff26baf8_19 e = .yes :=
  review_iff check_5723ff26baf8_19 e
example : tests check_5723ff26baf8_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第三十条（节选）　煤矿安全生产监督管理部门与煤矿安全监察机构在安全生产监督检查中，应当密切配合，通报和交流工作信息，协调解决监督检查中的问题。
适用语境与履行义务
-/
def check_80cae21d12f7_30 : Rule :=
  ⟨"煤矿安全生产监督管理部门与煤矿安全监察机构在安全生产监督检查中", "煤矿安全生产监督管理部门与煤矿安全监察机构在安全生产监督检查中", "", "密切配合，通报和交流工作信息，协调解决监督检查中的问题", .duty⟩
theorem rule_80cae21d12f7_30 (e : Evidence) :
    review check_80cae21d12f7_30 e = outcome check_80cae21d12f7_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_80cae21d12f7_30.context = .yes ∧ e.party check_80cae21d12f7_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80cae21d12f7_30.action = .yes ∧ qualification check_80cae21d12f7_30 e = .yes :=
  review_iff check_80cae21d12f7_30 e
example : tests check_80cae21d12f7_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第三十二条（节选）　参与政府采购和招标投标、政府资金扶持等活动的企业和其他组织，其签订的书面合同应当包含其提供的产品或者服务未侵犯他人知识产权的承诺以及相应的违约责任等内容。
适用语境与履行义务
-/
def check_250f920bf3a6_32 : Rule :=
  ⟨"参与政府采购和招标投标、政府资金扶持等活动的企业和其他组织", "其签订的书面合同", "", "包含其提供的产品或者服务未侵犯他人知识产权的承诺以及相应的违约责任等内容", .duty⟩
theorem rule_250f920bf3a6_32 (e : Evidence) :
    review check_250f920bf3a6_32 e = outcome check_250f920bf3a6_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_250f920bf3a6_32.context = .yes ∧ e.party check_250f920bf3a6_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_250f920bf3a6_32.action = .yes ∧ qualification check_250f920bf3a6_32 e = .yes :=
  review_iff check_250f920bf3a6_32 e
example : tests check_250f920bf3a6_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第三条（节选）　石油勘探开发应当坚持生态环境保护优先，实行生态环境损害赔偿制度。
适用语境与履行义务
-/
def check_3003a132e844_3 : Rule :=
  ⟨"石油勘探开发", "石油勘探开发", "", "坚持生态环境保护优先，实行生态环境损害赔偿制度", .duty⟩
theorem rule_3003a132e844_3 (e : Evidence) :
    review check_3003a132e844_3 e = outcome check_3003a132e844_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3003a132e844_3.context = .yes ∧ e.party check_3003a132e844_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3003a132e844_3.action = .yes ∧ qualification check_3003a132e844_3 e = .yes :=
  review_iff check_3003a132e844_3 e
example : tests check_3003a132e844_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第十九条（节选）　探矿权人有权优先取得批准勘查作业区内矿产资源的采矿权及所发现新矿种的探矿优先权。
限定方式与行使权利
-/
def check_4d35f96b8c0c_19 : Rule :=
  ⟨"探矿权人", "探矿权人", "优先", "取得批准勘查作业区内矿产资源的采矿权及所发现新矿种的探矿优先权", .right⟩
theorem rule_4d35f96b8c0c_19 (e : Evidence) :
    review check_4d35f96b8c0c_19 e = outcome check_4d35f96b8c0c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d35f96b8c0c_19.context = .yes ∧ e.party check_4d35f96b8c0c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d35f96b8c0c_19.action = .yes ∧ qualification check_4d35f96b8c0c_19 e = .yes :=
  review_iff check_4d35f96b8c0c_19 e
example : tests check_4d35f96b8c0c_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第二十二条（节选）　用人单位录用女职工的劳动合同不得规定限制女职工结婚、生育等内容。
适用语境与禁止行为
-/
def check_8c9a21e0286c_22 : Rule :=
  ⟨"用人单位录用女职工的劳动合同", "用人单位录用女职工的劳动合同", "", "规定限制女职工结婚、生育等内容", .ban⟩
theorem rule_8c9a21e0286c_22 (e : Evidence) :
    review check_8c9a21e0286c_22 e = outcome check_8c9a21e0286c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9a21e0286c_22.context = .yes ∧ e.party check_8c9a21e0286c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9a21e0286c_22.action = .yes ∧ qualification check_8c9a21e0286c_22 e = .yes :=
  review_iff check_8c9a21e0286c_22 e
example : tests check_8c9a21e0286c_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第二十七条（节选）　鼓励代表性项目保护单位和代表性传承人通过商标注册等形式维护其合法权益，有关部门应当提供便利条件。
适用语境与履行义务
-/
def check_2465e5b3a339_27 : Rule :=
  ⟨"鼓励代表性项目保护单位和代表性传承人通过商标注册等形式维护其合法权益", "有关部门", "", "提供便利条件", .duty⟩
theorem rule_2465e5b3a339_27 (e : Evidence) :
    review check_2465e5b3a339_27 e = outcome check_2465e5b3a339_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2465e5b3a339_27.context = .yes ∧ e.party check_2465e5b3a339_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2465e5b3a339_27.action = .yes ∧ qualification check_2465e5b3a339_27 e = .yes :=
  review_iff check_2465e5b3a339_27 e
example : tests check_2465e5b3a339_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第四十四条（节选）　食品小作坊生产加工的预包装食品在包装上应当有标签，标明名称、规格、净含量、生产日期、成分或者配料表，生产者的名称、地址、联系方式，保质期、产品标准代号、贮存条件、所使用的食品添加剂在国家标准中的通用名称、许可证编号等信息，并明显标示“小作坊食品”字样。
适用语境与履行义务
-/
def check_7eb974fe22eb_44 : Rule :=
  ⟨"食品小作坊生产加工的预包装食品在包装上", "食品小作坊生产加工的预包装食品在包装上", "", "有标签，标明名称、规格、净含量、生产日期、成分或者配料表，生产者的名称、地址、联系方式，保质期、产品标准代号、贮存条件、所使用的食品添加剂在国家标准中的通用名称、许可证编号等信息，并明显标示“小作坊食品”字样", .duty⟩
theorem rule_7eb974fe22eb_44 (e : Evidence) :
    review check_7eb974fe22eb_44 e = outcome check_7eb974fe22eb_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eb974fe22eb_44.context = .yes ∧ e.party check_7eb974fe22eb_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eb974fe22eb_44.action = .yes ∧ qualification check_7eb974fe22eb_44 e = .yes :=
  review_iff check_7eb974fe22eb_44 e
example : tests check_7eb974fe22eb_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
