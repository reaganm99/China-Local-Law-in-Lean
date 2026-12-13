import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286165af2081
原文节选
第二条（节选）　常委会组成人员应当努力学习马列主义、毛泽东思想、邓小平理论和“三个代表”重要思想，深入贯彻落实科学发展观，坚持党的领导、人民当家作主和依法治国有机统一，认真执行党的路线、方针和政策，模范遵守和执行宪法、法律、法规和省人大及其常委会的决议、决定，熟悉人大工作程序，掌握行使职权所必备的知识。
适用语境与履行义务
-/
def check_d11d357d96b4_2 : Rule :=
  ⟨"常委会组成人员", "常委会组成人员", "", "努力学习马列主义、毛泽东思想、邓小平理论和“三个代表”重要思想，深入贯彻落实科学发展观，坚持党的领导、人民当家作主和依法治国有机统一，认真执行党的路线、方针和政策，模范遵守和执行宪法、法律、法规和省人大及其常委会的决议、决定，熟悉人大工作程序，掌握行使职权所必备的知识", .duty⟩
theorem rule_d11d357d96b4_2 (e : Evidence) :
    review check_d11d357d96b4_2 e = outcome check_d11d357d96b4_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_d11d357d96b4_2.context = .yes ∧ e.party check_d11d357d96b4_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d11d357d96b4_2.action = .yes ∧ qualification check_d11d357d96b4_2 e = .yes :=
  review_iff check_d11d357d96b4_2 e
example : tests check_d11d357d96b4_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第八条（节选）　任何组织或者个人对违反劳动保障法律、法规和规章的行为，有权向人力资源社会保障部门举报。
适用语境与行使权利
-/
def check_8f6298c8bfef_8 : Rule :=
  ⟨"任何组织或者个人对违反劳动保障法律、法规和规章的行为", "任何组织或者个人对违反劳动保障法律、法规和规章的行为", "", "向人力资源社会保障部门举报", .right⟩
theorem rule_8f6298c8bfef_8 (e : Evidence) :
    review check_8f6298c8bfef_8 e = outcome check_8f6298c8bfef_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f6298c8bfef_8.context = .yes ∧ e.party check_8f6298c8bfef_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f6298c8bfef_8.action = .yes ∧ qualification check_8f6298c8bfef_8 e = .yes :=
  review_iff check_8f6298c8bfef_8 e
example : tests check_8f6298c8bfef_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第四条（节选）　代表向本级人民代表大会及其常务委员会提出的对各方面工作的建议，是代表执行职务，行使管理地方国家事务民主权利的一种形式，有关机关和组织对代表建议必须认真研究办理。
适用语境与履行义务
-/
def check_19b73bc83fbb_4 : Rule :=
  ⟨"代表向本级人民代表大会及其常务委员会提出的对各方面工作的建议，是代表执行职务，行使管理地方国家事务民主权利的一种形式", "有关机关和组织对代表建议", "", "认真研究办理", .duty⟩
theorem rule_19b73bc83fbb_4 (e : Evidence) :
    review check_19b73bc83fbb_4 e = outcome check_19b73bc83fbb_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_19b73bc83fbb_4.context = .yes ∧ e.party check_19b73bc83fbb_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19b73bc83fbb_4.action = .yes ∧ qualification check_19b73bc83fbb_4 e = .yes :=
  review_iff check_19b73bc83fbb_4 e
example : tests check_19b73bc83fbb_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第三条（节选）　国家生态文明高地建设应当以习近平生态文明思想为指导，坚持中国共产党的领导，坚持生态为纲，正确处理高水平保护和高质量发展的关系，推动生态文明体制机制更加健全，国土空间开发保护格局更加优化，自然保护地体系更加完善，生态环境质量持续改善，绿色发展水平显著提升，全社会生态文明意识不断增强，以高水平生态环境保护支撑高质量发展。
适用语境与履行义务
-/
def check_725980c6b219_3 : Rule :=
  ⟨"国家生态文明高地建设", "国家生态文明高地建设", "", "以习近平生态文明思想为指导，坚持中国共产党的领导，坚持生态为纲，正确处理高水平保护和高质量发展的关系，推动生态文明体制机制更加健全，国土空间开发保护格局更加优化，自然保护地体系更加完善，生态环境质量持续改善，绿色发展水平显著提升，全社会生态文明意识不断增强，以高水平生态环境保护支撑高质量发展", .duty⟩
theorem rule_725980c6b219_3 (e : Evidence) :
    review check_725980c6b219_3 e = outcome check_725980c6b219_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_725980c6b219_3.context = .yes ∧ e.party check_725980c6b219_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_725980c6b219_3.action = .yes ∧ qualification check_725980c6b219_3 e = .yes :=
  review_iff check_725980c6b219_3 e
example : tests check_725980c6b219_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第三条（节选）　土地管理应当贯彻落实十分珍惜、合理利用土地和切实保护耕地的基本国策，严格执行土地用途管制制度，落实节约集约用地要求，维护土地所有权人和使用权人合法权益，加强生态保护和修复，推动绿色发展。
适用语境与履行义务
-/
def check_97e01ac587f5_3 : Rule :=
  ⟨"土地管理", "土地管理", "", "贯彻落实十分珍惜、合理利用土地和切实保护耕地的基本国策，严格执行土地用途管制制度，落实节约集约用地要求，维护土地所有权人和使用权人合法权益，加强生态保护和修复，推动绿色发展", .duty⟩
theorem rule_97e01ac587f5_3 (e : Evidence) :
    review check_97e01ac587f5_3 e = outcome check_97e01ac587f5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_97e01ac587f5_3.context = .yes ∧ e.party check_97e01ac587f5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97e01ac587f5_3.action = .yes ∧ qualification check_97e01ac587f5_3 e = .yes :=
  review_iff check_97e01ac587f5_3 e
example : tests check_97e01ac587f5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_4a0c77326696_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_4a0c77326696_3 (e : Evidence) :
    review check_4a0c77326696_3 e = outcome check_4a0c77326696_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a0c77326696_3.context = .yes ∧ e.party check_4a0c77326696_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a0c77326696_3.action = .yes ∧ qualification check_4a0c77326696_3 e = .yes :=
  review_iff check_4a0c77326696_3 e
example : tests check_4a0c77326696_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三条（节选）　本省地方各级人民代表大会代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_934efe060df5_3 : Rule :=
  ⟨"本省地方各级人民代表大会代表", "本省地方各级人民代表大会代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_934efe060df5_3 (e : Evidence) :
    review check_934efe060df5_3 e = outcome check_934efe060df5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_934efe060df5_3.context = .yes ∧ e.party check_934efe060df5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_934efe060df5_3.action = .yes ∧ qualification check_934efe060df5_3 e = .yes :=
  review_iff check_934efe060df5_3 e
example : tests check_934efe060df5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第五十二条（节选）　未选足的代表名额，再次进行选举时仍然应当实行差额选举。
适用语境与履行义务
-/
def check_3f133be2ef77_52 : Rule :=
  ⟨"未选足的代表名额", "再次进行选举时仍然", "", "实行差额选举", .duty⟩
theorem rule_3f133be2ef77_52 (e : Evidence) :
    review check_3f133be2ef77_52 e = outcome check_3f133be2ef77_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f133be2ef77_52.context = .yes ∧ e.party check_3f133be2ef77_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f133be2ef77_52.action = .yes ∧ qualification check_3f133be2ef77_52 e = .yes :=
  review_iff check_3f133be2ef77_52 e
example : tests check_3f133be2ef77_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第五十七条（节选）　选举单位或者选民有权罢免自己选出的代表。
适用语境与行使权利
-/
def check_3f133be2ef77_57 : Rule :=
  ⟨"选举单位或者选民", "选举单位或者选民", "", "罢免自己选出的代表", .right⟩
theorem rule_3f133be2ef77_57 (e : Evidence) :
    review check_3f133be2ef77_57 e = outcome check_3f133be2ef77_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f133be2ef77_57.context = .yes ∧ e.party check_3f133be2ef77_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f133be2ef77_57.action = .yes ∧ qualification check_3f133be2ef77_57 e = .yes :=
  review_iff check_3f133be2ef77_57 e
example : tests check_3f133be2ef77_57 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第十三条（节选）　承包期内，发包方不得收回承包地。
适用语境与禁止行为
-/
def check_3f743455ffc4_13 : Rule :=
  ⟨"承包期内", "发包方", "", "收回承包地", .ban⟩
theorem rule_3f743455ffc4_13 (e : Evidence) :
    review check_3f743455ffc4_13 e = outcome check_3f743455ffc4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f743455ffc4_13.context = .yes ∧ e.party check_3f743455ffc4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f743455ffc4_13.action = .yes ∧ qualification check_3f743455ffc4_13 e = .yes :=
  review_iff check_3f743455ffc4_13 e
example : tests check_3f743455ffc4_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第二十二条（节选）　工会代表职工与企业、实行企业化管理的事业单位、社会组织签订的集体合同中的劳动报酬和劳动条件等标准不得低于当地区域性、行业性集体合同的标准。
适用语境与禁止行为
-/
def check_caa763980188_22 : Rule :=
  ⟨"工会代表职工与企业、实行企业化管理的事业单位、社会组织签订的集体合同中的劳动报酬和劳动条件等标准", "工会代表职工与企业、实行企业化管理的事业单位、社会组织签订的集体合同中的劳动报酬和劳动条件等标准", "", "低于当地区域性、行业性集体合同的标准", .ban⟩
theorem rule_caa763980188_22 (e : Evidence) :
    review check_caa763980188_22 e = outcome check_caa763980188_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_caa763980188_22.context = .yes ∧ e.party check_caa763980188_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_caa763980188_22.action = .yes ∧ qualification check_caa763980188_22 e = .yes :=
  review_iff check_caa763980188_22 e
example : tests check_caa763980188_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第二十八条（节选）　在工程建设和生产活动中，任何单位和个人发现文物，应当保护现场，立即报告当地文物行政部门。
适用语境与履行义务
-/
def check_b050fcd417b2_28 : Rule :=
  ⟨"在工程建设和生产活动中，任何单位和个人发现文物", "在工程建设和生产活动中，任何单位和个人发现文物", "", "保护现场，立即报告当地文物行政部门", .duty⟩
theorem rule_b050fcd417b2_28 (e : Evidence) :
    review check_b050fcd417b2_28 e = outcome check_b050fcd417b2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_b050fcd417b2_28.context = .yes ∧ e.party check_b050fcd417b2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b050fcd417b2_28.action = .yes ∧ qualification check_b050fcd417b2_28 e = .yes :=
  review_iff check_b050fcd417b2_28 e
example : tests check_b050fcd417b2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第九条（节选）　村民委员会成员可以兼任下属委员会成员。
适用语境与选择办理
-/
def check_655de84c6799_9 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会成员", .choice⟩
theorem rule_655de84c6799_9 (e : Evidence) :
    review check_655de84c6799_9 e = outcome check_655de84c6799_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_655de84c6799_9.context = .yes ∧ e.party check_655de84c6799_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655de84c6799_9.action = .yes ∧ qualification check_655de84c6799_9 e = .yes :=
  review_iff check_655de84c6799_9 e
example : tests check_655de84c6799_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741000aedc583b
原文节选
第二十七条（节选）　对特定区域、对象的水土保持监测情况，应当适时发布。
限定方式与履行义务
-/
def check_c2d07e3a94ca_27 : Rule :=
  ⟨"对特定区域、对象的水土保持监测情况", "对特定区域、对象的水土保持监测情况", "适时", "发布", .duty⟩
theorem rule_c2d07e3a94ca_27 (e : Evidence) :
    review check_c2d07e3a94ca_27 e = outcome check_c2d07e3a94ca_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2d07e3a94ca_27.context = .yes ∧ e.party check_c2d07e3a94ca_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2d07e3a94ca_27.action = .yes ∧ qualification check_c2d07e3a94ca_27 e = .yes :=
  review_iff check_c2d07e3a94ca_27 e
example : tests check_c2d07e3a94ca_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第八条（节选）　各级渔政监督管理机构根据需要可以配备必要的检查船艇、车辆、通讯、监测等设备器材。
适用语境与选择办理
-/
def check_a0f29f0a6fec_8 : Rule :=
  ⟨"各级渔政监督管理机构根据需要", "各级渔政监督管理机构根据需要", "", "配备必要的检查船艇、车辆、通讯、监测等设备器材", .choice⟩
theorem rule_a0f29f0a6fec_8 (e : Evidence) :
    review check_a0f29f0a6fec_8 e = outcome check_a0f29f0a6fec_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f29f0a6fec_8.context = .yes ∧ e.party check_a0f29f0a6fec_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f29f0a6fec_8.action = .yes ∧ qualification check_a0f29f0a6fec_8 e = .yes :=
  review_iff check_a0f29f0a6fec_8 e
example : tests check_a0f29f0a6fec_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410931e065eed
原文节选
第十九条（节选）　公民献血后享受一日带薪休假，其所在单位应当给予安排。
适用语境与履行义务
-/
def check_cb302f924219_19 : Rule :=
  ⟨"公民献血后享受一日带薪休假", "其所在单位", "", "给予安排", .duty⟩
theorem rule_cb302f924219_19 (e : Evidence) :
    review check_cb302f924219_19 e = outcome check_cb302f924219_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb302f924219_19.context = .yes ∧ e.party check_cb302f924219_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb302f924219_19.action = .yes ∧ qualification check_cb302f924219_19 e = .yes :=
  review_iff check_cb302f924219_19 e
example : tests check_cb302f924219_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第五十七条（节选）　收到检举、控告的机关，应当依据职责及时查处，并反馈查处结果。
适用语境与履行义务
-/
def check_066e86fbdc3a_57 : Rule :=
  ⟨"收到检举、控告的机关", "收到检举、控告的机关", "", "依据职责及时查处，并反馈查处结果", .duty⟩
theorem rule_066e86fbdc3a_57 (e : Evidence) :
    review check_066e86fbdc3a_57 e = outcome check_066e86fbdc3a_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_066e86fbdc3a_57.context = .yes ∧ e.party check_066e86fbdc3a_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_066e86fbdc3a_57.action = .yes ∧ qualification check_066e86fbdc3a_57 e = .yes :=
  review_iff check_066e86fbdc3a_57 e
example : tests check_066e86fbdc3a_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第二十八条（节选）　学校、幼儿园应当了解未成年人家庭教育情况，指导未成年人父母或者其他监护人掌握科学的家庭教育理念和方法。
适用语境与履行义务
-/
def check_640598eb8fb8_28 : Rule :=
  ⟨"学校、幼儿园", "学校、幼儿园", "", "了解未成年人家庭教育情况，指导未成年人父母或者其他监护人掌握科学的家庭教育理念和方法", .duty⟩
theorem rule_640598eb8fb8_28 (e : Evidence) :
    review check_640598eb8fb8_28 e = outcome check_640598eb8fb8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_640598eb8fb8_28.context = .yes ∧ e.party check_640598eb8fb8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_640598eb8fb8_28.action = .yes ∧ qualification check_640598eb8fb8_28 e = .yes :=
  review_iff check_640598eb8fb8_28 e
example : tests check_640598eb8fb8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第二十条（节选）　学校应当按照规定配备专职或者兼职心理健康教育教师，建设心理辅导室，建立健全学生心理健康问题的筛查和早期干预机制，开展社会生活指导、心理健康测评、青春期教育、生命教育等，为未成年学生提供日常心理辅导与咨询，协同未成年人的父母或者其他监护人共同预防和解决学生心理、行为异常问题。
适用语境与履行义务
-/
def check_d6fcc620bbf9_20 : Rule :=
  ⟨"学校", "学校", "", "按照规定配备专职或者兼职心理健康教育教师，建设心理辅导室，建立健全学生心理健康问题的筛查和早期干预机制，开展社会生活指导、心理健康测评、青春期教育、生命教育等，为未成年学生提供日常心理辅导与咨询，协同未成年人的父母或者其他监护人共同预防和解决学生心理、行为异常问题", .duty⟩
theorem rule_d6fcc620bbf9_20 (e : Evidence) :
    review check_d6fcc620bbf9_20 e = outcome check_d6fcc620bbf9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6fcc620bbf9_20.context = .yes ∧ e.party check_d6fcc620bbf9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6fcc620bbf9_20.action = .yes ∧ qualification check_d6fcc620bbf9_20 e = .yes :=
  review_iff check_d6fcc620bbf9_20 e
example : tests check_d6fcc620bbf9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第九条（节选）　水利工程的建设、运行、管理和保护应当综合考虑防洪、排涝、输（供）水、灌溉、发电、旅游、生态保护等功能，统筹水资源高效利用、水生态系统修复、水环境综合治理、水灾害科学防治，充分发挥水利工程综合效益。
适用语境与履行义务
-/
def check_a5ccae2ed23d_9 : Rule :=
  ⟨"水利工程的建设、运行、管理和保护", "水利工程的建设、运行、管理和保护", "", "综合考虑防洪、排涝、输（供）水、灌溉、发电、旅游、生态保护等功能，统筹水资源高效利用、水生态系统修复、水环境综合治理、水灾害科学防治，充分发挥水利工程综合效益", .duty⟩
theorem rule_a5ccae2ed23d_9 (e : Evidence) :
    review check_a5ccae2ed23d_9 e = outcome check_a5ccae2ed23d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5ccae2ed23d_9.context = .yes ∧ e.party check_a5ccae2ed23d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5ccae2ed23d_9.action = .yes ∧ qualification check_a5ccae2ed23d_9 e = .yes :=
  review_iff check_a5ccae2ed23d_9 e
example : tests check_a5ccae2ed23d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第十三条（节选）　村（居、牧）民委员会应当配合司法行政部门开展对刑满释放人员、解除劳动教养人员的法制宣传教育。
适用语境与履行义务
-/
def check_f407cb3cd8e6_13 : Rule :=
  ⟨"村（居、牧）民委员会", "村（居、牧）民委员会", "", "配合司法行政部门开展对刑满释放人员、解除劳动教养人员的法制宣传教育", .duty⟩
theorem rule_f407cb3cd8e6_13 (e : Evidence) :
    review check_f407cb3cd8e6_13 e = outcome check_f407cb3cd8e6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f407cb3cd8e6_13.context = .yes ∧ e.party check_f407cb3cd8e6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f407cb3cd8e6_13.action = .yes ∧ qualification check_f407cb3cd8e6_13 e = .yes :=
  review_iff check_f407cb3cd8e6_13 e
example : tests check_f407cb3cd8e6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第五条（节选）　街道办事处、乡（镇）人民政府应当建立物业管理联席会议制度。
适用语境与履行义务
-/
def check_e5747f0801cf_5 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", "街道办事处、乡（镇）人民政府", "", "建立物业管理联席会议制度", .duty⟩
theorem rule_e5747f0801cf_5 (e : Evidence) :
    review check_e5747f0801cf_5 e = outcome check_e5747f0801cf_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5747f0801cf_5.context = .yes ∧ e.party check_e5747f0801cf_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5747f0801cf_5.action = .yes ∧ qualification check_e5747f0801cf_5 e = .yes :=
  review_iff check_e5747f0801cf_5 e
example : tests check_e5747f0801cf_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第二十八条（节选）　在依法设立的国家公园、自然保护区、自然公园等自然保护地以及划定的重要水源涵养区、饮用水水源保护区、重要湿地等区域，严禁违反法律法规规定，从事不符合主体功能区定位的各类开发活动，防止生态环境破坏和生态功能退化。
适用语境与禁止行为
-/
def check_d11045ed66cf_28 : Rule :=
  ⟨"在依法设立的国家公园、自然保护区、自然公园等自然保护地以及划定的重要水源涵养区、饮用水水源保护区、重要湿地等区域", "在依法设立的国家公园、自然保护区、自然公园等自然保护地以及划定的重要水源涵养区、饮用水水源保护区、重要湿地等区域", "", "违反法律法规规定，从事不符合主体功能区定位的各类开发活动，防止生态环境破坏和生态功能退化", .ban⟩
theorem rule_d11045ed66cf_28 (e : Evidence) :
    review check_d11045ed66cf_28 e = outcome check_d11045ed66cf_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_d11045ed66cf_28.context = .yes ∧ e.party check_d11045ed66cf_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d11045ed66cf_28.action = .yes ∧ qualification check_d11045ed66cf_28 e = .yes :=
  review_iff check_d11045ed66cf_28 e
example : tests check_d11045ed66cf_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第十二条（节选）　受国家机关或者有关组织的委托，科协可以组织或者推荐相关学科的专家和学者承担或者参与科学技术项目评估、成果鉴定、专业技术职务资格评审、科技咨询资格认证、自然灾害损失鉴定、技术标准制定与修改等事务。
适用语境与选择办理
-/
def check_9bed4676d564_12 : Rule :=
  ⟨"受国家机关或者有关组织的委托", "科协", "", "组织或者推荐相关学科的专家和学者承担或者参与科学技术项目评估、成果鉴定、专业技术职务资格评审、科技咨询资格认证、自然灾害损失鉴定、技术标准制定与修改等事务", .choice⟩
theorem rule_9bed4676d564_12 (e : Evidence) :
    review check_9bed4676d564_12 e = outcome check_9bed4676d564_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bed4676d564_12.context = .yes ∧ e.party check_9bed4676d564_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bed4676d564_12.action = .yes ∧ qualification check_9bed4676d564_12 e = .yes :=
  review_iff check_9bed4676d564_12 e
example : tests check_9bed4676d564_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
