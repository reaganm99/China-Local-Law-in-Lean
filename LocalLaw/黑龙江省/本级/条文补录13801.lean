import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0
原文节选
第二十二条（节选）　各市、县（区）人大常委会和乡（镇）人民代表大会代表建议、批评和意见办理工作可以参照执行本条例。
适用语境与选择办理
-/
def check_9ec88050963a_22 : Rule :=
  ⟨"各市、县（区）人大常委会和乡（镇）人民代表大会代表建议、批评和意见办理工作", "各市、县（区）人大常委会和乡（镇）人民代表大会代表建议、批评和意见办理工作", "", "参照执行本条例", .choice⟩
theorem rule_9ec88050963a_22 (e : Evidence) :
    review check_9ec88050963a_22 e = outcome check_9ec88050963a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ec88050963a_22.context = .yes ∧ e.party check_9ec88050963a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ec88050963a_22.action = .yes ∧ qualification check_9ec88050963a_22 e = .yes :=
  review_iff check_9ec88050963a_22 e
example : tests check_9ec88050963a_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二十一条（节选）　提请常务委员会会议审议的议案，应当在会议召开十五日前提交常务委员会。
适用语境与履行义务
-/
def check_7e6495edd671_21 : Rule :=
  ⟨"提请常务委员会会议审议的议案", "提请常务委员会会议审议的议案", "", "在会议召开十五日前提交常务委员会", .duty⟩
theorem rule_7e6495edd671_21 (e : Evidence) :
    review check_7e6495edd671_21 e = outcome check_7e6495edd671_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e6495edd671_21.context = .yes ∧ e.party check_7e6495edd671_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e6495edd671_21.action = .yes ∧ qualification check_7e6495edd671_21 e = .yes :=
  review_iff check_7e6495edd671_21 e
example : tests check_7e6495edd671_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门、中小企业的有关行业组织，应当通过网站、公共服务平台、热线电话、宣传资料等形式，为创业人员免费提供市场监管、财税金融、生态环境、安全生产、人力资源和社会保障等方面的法律政策咨询、公共信息服务和创业指导。
适用语境与履行义务
-/
def check_579466a734db_32 : Rule :=
  ⟨"县级以上人民政府及其有关部门、中小企业的有关行业组织", "县级以上人民政府及其有关部门、中小企业的有关行业组织", "", "通过网站、公共服务平台、热线电话、宣传资料等形式，为创业人员免费提供市场监管、财税金融、生态环境、安全生产、人力资源和社会保障等方面的法律政策咨询、公共信息服务和创业指导", .duty⟩
theorem rule_579466a734db_32 (e : Evidence) :
    review check_579466a734db_32 e = outcome check_579466a734db_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_579466a734db_32.context = .yes ∧ e.party check_579466a734db_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_579466a734db_32.action = .yes ∧ qualification check_579466a734db_32 e = .yes :=
  review_iff check_579466a734db_32 e
example : tests check_579466a734db_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第十八条（节选）　使用政府补助维护或者修缮的非国有历史文化建筑出售的，在同等条件下，城市、县人民政府有权优先购买。
限定方式与行使权利
-/
def check_6a7768162515_18 : Rule :=
  ⟨"使用政府补助维护或者修缮的非国有历史文化建筑出售的，在同等条件下", "城市、县人民政府", "优先", "购买", .right⟩
theorem rule_6a7768162515_18 (e : Evidence) :
    review check_6a7768162515_18 e = outcome check_6a7768162515_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a7768162515_18.context = .yes ∧ e.party check_6a7768162515_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a7768162515_18.action = .yes ∧ qualification check_6a7768162515_18 e = .yes :=
  review_iff check_6a7768162515_18 e
example : tests check_6a7768162515_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .unusedRight, .pending] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第三十四条（节选）　受害人可以携带需要其照料的未成年子女同时提出庇护请求。
适用语境与选择办理
-/
def check_b1f945b5241f_34 : Rule :=
  ⟨"受害人", "受害人", "", "携带需要其照料的未成年子女同时提出庇护请求", .choice⟩
theorem rule_b1f945b5241f_34 (e : Evidence) :
    review check_b1f945b5241f_34 e = outcome check_b1f945b5241f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f945b5241f_34.context = .yes ∧ e.party check_b1f945b5241f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f945b5241f_34.action = .yes ∧ qualification check_b1f945b5241f_34 e = .yes :=
  review_iff check_b1f945b5241f_34 e
example : tests check_b1f945b5241f_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第十四条（节选）　接受举报的单位应当将能够证明窃电行为已查证属实的相关资料提供给供电企业。
适用语境与履行义务
-/
def check_ad98c66443ab_14 : Rule :=
  ⟨"接受举报的单位", "接受举报的单位", "", "将能够证明窃电行为已查证属实的相关资料提供给供电企业", .duty⟩
theorem rule_ad98c66443ab_14 (e : Evidence) :
    review check_ad98c66443ab_14 e = outcome check_ad98c66443ab_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad98c66443ab_14.context = .yes ∧ e.party check_ad98c66443ab_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad98c66443ab_14.action = .yes ∧ qualification check_ad98c66443ab_14 e = .yes :=
  review_iff check_ad98c66443ab_14 e
example : tests check_ad98c66443ab_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第二十九条（节选）　县级以上社科联设立的哲学社会科学普及基地应当发挥示范和辐射作用，通过展览、讲座、培训、咨询等形式，开展哲学社会科学普及活动。
适用语境与履行义务
-/
def check_0f36afe8b8b3_29 : Rule :=
  ⟨"县级以上社科联设立的哲学社会科学普及基地", "县级以上社科联设立的哲学社会科学普及基地", "", "发挥示范和辐射作用，通过展览、讲座、培训、咨询等形式，开展哲学社会科学普及活动", .duty⟩
theorem rule_0f36afe8b8b3_29 (e : Evidence) :
    review check_0f36afe8b8b3_29 e = outcome check_0f36afe8b8b3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f36afe8b8b3_29.context = .yes ∧ e.party check_0f36afe8b8b3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f36afe8b8b3_29.action = .yes ∧ qualification check_0f36afe8b8b3_29 e = .yes :=
  review_iff check_0f36afe8b8b3_29 e
example : tests check_0f36afe8b8b3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第十四条（节选）　农用薄膜生产者、销售者、回收网点、废旧农用薄膜回收再利用企业或者其他组织等应当开展合作，采取多种方式，建立健全农用薄膜回收利用体系，推动废旧农用薄膜回收、处理和再利用。
适用语境与履行义务
-/
def check_9e85cf7fb87a_14 : Rule :=
  ⟨"农用薄膜生产者、销售者、回收网点、废旧农用薄膜回收再利用企业或者其他组织等", "农用薄膜生产者、销售者、回收网点、废旧农用薄膜回收再利用企业或者其他组织等", "", "开展合作，采取多种方式，建立健全农用薄膜回收利用体系，推动废旧农用薄膜回收、处理和再利用", .duty⟩
theorem rule_9e85cf7fb87a_14 (e : Evidence) :
    review check_9e85cf7fb87a_14 e = outcome check_9e85cf7fb87a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e85cf7fb87a_14.context = .yes ∧ e.party check_9e85cf7fb87a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e85cf7fb87a_14.action = .yes ∧ qualification check_9e85cf7fb87a_14 e = .yes :=
  review_iff check_9e85cf7fb87a_14 e
example : tests check_9e85cf7fb87a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第三条（节选）　代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_84ad85b43a94_3 : Rule :=
  ⟨"代表", "代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_84ad85b43a94_3 (e : Evidence) :
    review check_84ad85b43a94_3 e = outcome check_84ad85b43a94_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_84ad85b43a94_3.context = .yes ∧ e.party check_84ad85b43a94_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84ad85b43a94_3.action = .yes ∧ qualification check_84ad85b43a94_3 e = .yes :=
  review_iff check_84ad85b43a94_3 e
example : tests check_84ad85b43a94_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第五条（节选）　县级以上负有大气环境保护监督管理职责的部门应当严格依法履行职责、协同配合，加强对排放大气污染物活动的日常监督管理，及时制止并依法处理污染大气环境的违法行为。
适用语境与履行义务
-/
def check_97badc8bd6e7_5 : Rule :=
  ⟨"县级以上负有大气环境保护监督管理职责的部门", "县级以上负有大气环境保护监督管理职责的部门", "", "严格依法履行职责、协同配合，加强对排放大气污染物活动的日常监督管理，及时制止并依法处理污染大气环境的违法行为", .duty⟩
theorem rule_97badc8bd6e7_5 (e : Evidence) :
    review check_97badc8bd6e7_5 e = outcome check_97badc8bd6e7_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_97badc8bd6e7_5.context = .yes ∧ e.party check_97badc8bd6e7_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97badc8bd6e7_5.action = .yes ∧ qualification check_97badc8bd6e7_5 e = .yes :=
  review_iff check_97badc8bd6e7_5 e
example : tests check_97badc8bd6e7_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第九条（节选）　随着经济社会发展和工资水平的不断提高，卫生费用标准应当进行相应调整。
适用语境与履行义务
-/
def check_5fdd8cd342ff_9 : Rule :=
  ⟨"随着经济社会发展和工资水平的不断提高", "卫生费用标准", "", "进行相应调整", .duty⟩
theorem rule_5fdd8cd342ff_9 (e : Evidence) :
    review check_5fdd8cd342ff_9 e = outcome check_5fdd8cd342ff_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fdd8cd342ff_9.context = .yes ∧ e.party check_5fdd8cd342ff_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fdd8cd342ff_9.action = .yes ∧ qualification check_5fdd8cd342ff_9 e = .yes :=
  review_iff check_5fdd8cd342ff_9 e
example : tests check_5fdd8cd342ff_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第六条（节选）　对来我省定居的华侨，各级人民政府和有关部门应当按照国家有关规定及时妥善地给予安置。
适用语境与履行义务
-/
def check_4a7fc570db0b_6 : Rule :=
  ⟨"对来我省定居的华侨", "各级人民政府和有关部门", "", "按照国家有关规定及时妥善地给予安置", .duty⟩
theorem rule_4a7fc570db0b_6 (e : Evidence) :
    review check_4a7fc570db0b_6 e = outcome check_4a7fc570db0b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a7fc570db0b_6.context = .yes ∧ e.party check_4a7fc570db0b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a7fc570db0b_6.action = .yes ∧ qualification check_4a7fc570db0b_6 e = .yes :=
  review_iff check_4a7fc570db0b_6 e
example : tests check_4a7fc570db0b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449
原文节选
第三条（节选）　工会应当遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观，全面贯彻习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照法律、法规和《中国工会章程》独立自主地开展工作。
适用语境与履行义务
-/
def check_d15cef4cd80c_3 : Rule :=
  ⟨"工会", "工会", "", "遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观，全面贯彻习近平新时代中国特色社会主义思想，坚持改革开放，保持和增强政治性、先进性、群众性，依照法律、法规和《中国工会章程》独立自主地开展工作", .duty⟩
theorem rule_d15cef4cd80c_3 (e : Evidence) :
    review check_d15cef4cd80c_3 e = outcome check_d15cef4cd80c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d15cef4cd80c_3.context = .yes ∧ e.party check_d15cef4cd80c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d15cef4cd80c_3.action = .yes ∧ qualification check_d15cef4cd80c_3 e = .yes :=
  review_iff check_d15cef4cd80c_3 e
example : tests check_d15cef4cd80c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第二十三条（节选）　城市规划部门作出的认可意见应当签署在《建设工程规划许可证》的附图及附件名称栏中。
适用语境与履行义务
-/
def check_751d72f078e2_23 : Rule :=
  ⟨"城市规划部门作出的认可意见", "城市规划部门作出的认可意见", "", "签署在《建设工程规划许可证》的附图及附件名称栏中", .duty⟩
theorem rule_751d72f078e2_23 (e : Evidence) :
    review check_751d72f078e2_23 e = outcome check_751d72f078e2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_751d72f078e2_23.context = .yes ∧ e.party check_751d72f078e2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751d72f078e2_23.action = .yes ∧ qualification check_751d72f078e2_23 e = .yes :=
  review_iff check_751d72f078e2_23 e
example : tests check_751d72f078e2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第三十条（节选）　房屋所有权人或者使用权人不得擅自拆改房屋承重结构。
限定方式与禁止行为
-/
def check_751d72f078e2_30 : Rule :=
  ⟨"房屋所有权人或者使用权人", "房屋所有权人或者使用权人", "擅自", "拆改房屋承重结构", .ban⟩
theorem rule_751d72f078e2_30 (e : Evidence) :
    review check_751d72f078e2_30 e = outcome check_751d72f078e2_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_751d72f078e2_30.context = .yes ∧ e.party check_751d72f078e2_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751d72f078e2_30.action = .yes ∧ qualification check_751d72f078e2_30 e = .yes :=
  review_iff check_751d72f078e2_30 e
example : tests check_751d72f078e2_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第三十条（节选）　任何单位和个人对政府非税收入管理中的违法、违规行为，可以举报和投诉。
适用语境与选择办理
-/
def check_c6a58f4084db_30 : Rule :=
  ⟨"任何单位和个人对政府非税收入管理中的违法、违规行为", "任何单位和个人对政府非税收入管理中的违法、违规行为", "", "举报和投诉", .choice⟩
theorem rule_c6a58f4084db_30 (e : Evidence) :
    review check_c6a58f4084db_30 e = outcome check_c6a58f4084db_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6a58f4084db_30.context = .yes ∧ e.party check_c6a58f4084db_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6a58f4084db_30.action = .yes ∧ qualification check_c6a58f4084db_30 e = .yes :=
  review_iff check_c6a58f4084db_30 e
example : tests check_c6a58f4084db_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第十八条（节选）　由于单位保管条件不符合要求或者存在其他原因可能导致不安全或者严重损毁的档案，经协商可以提前交有关档案馆保管。
适用语境与选择办理
-/
def check_ed81c7c294a7_18 : Rule :=
  ⟨"由于单位保管条件不符合要求或者存在其他原因可能导致不安全或者严重损毁的档案", "经协商", "", "提前交有关档案馆保管", .choice⟩
theorem rule_ed81c7c294a7_18 (e : Evidence) :
    review check_ed81c7c294a7_18 e = outcome check_ed81c7c294a7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed81c7c294a7_18.context = .yes ∧ e.party check_ed81c7c294a7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed81c7c294a7_18.action = .yes ∧ qualification check_ed81c7c294a7_18 e = .yes :=
  review_iff check_ed81c7c294a7_18 e
example : tests check_ed81c7c294a7_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第十四条（节选）　水上搜救指挥中心应当设置并且公布水上遇险求救专用电话，保持二十四小时值班。
适用语境与履行义务
-/
def check_918676760e8d_14 : Rule :=
  ⟨"水上搜救指挥中心", "水上搜救指挥中心", "", "设置并且公布水上遇险求救专用电话，保持二十四小时值班", .duty⟩
theorem rule_918676760e8d_14 (e : Evidence) :
    review check_918676760e8d_14 e = outcome check_918676760e8d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_918676760e8d_14.context = .yes ∧ e.party check_918676760e8d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_918676760e8d_14.action = .yes ∧ qualification check_918676760e8d_14 e = .yes :=
  review_iff check_918676760e8d_14 e
example : tests check_918676760e8d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第十九条（节选）　在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊和水库的周边，土地所有权人、使用权人或者有关管理单位应当营造植物保护带。
适用语境与履行义务
-/
def check_6a7349b3b443_19 : Rule :=
  ⟨"在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊和水库的周边", "土地所有权人、使用权人或者有关管理单位", "", "营造植物保护带", .duty⟩
theorem rule_6a7349b3b443_19 (e : Evidence) :
    review check_6a7349b3b443_19 e = outcome check_6a7349b3b443_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a7349b3b443_19.context = .yes ∧ e.party check_6a7349b3b443_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a7349b3b443_19.action = .yes ∧ qualification check_6a7349b3b443_19 e = .yes :=
  review_iff check_6a7349b3b443_19 e
example : tests check_6a7349b3b443_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第二条（节选）　经营者在本省行政区域内为消费者提供其生产、销售的商品或者服务，应当遵守本条例。
适用语境与履行义务
-/
def check_5f56872ff003_2 : Rule :=
  ⟨"经营者在本省行政区域内为消费者提供其生产、销售的商品或者服务", "经营者在本省行政区域内为消费者提供其生产、销售的商品或者服务", "", "遵守本条例", .duty⟩
theorem rule_5f56872ff003_2 (e : Evidence) :
    review check_5f56872ff003_2 e = outcome check_5f56872ff003_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f56872ff003_2.context = .yes ∧ e.party check_5f56872ff003_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f56872ff003_2.action = .yes ∧ qualification check_5f56872ff003_2 e = .yes :=
  review_iff check_5f56872ff003_2 e
example : tests check_5f56872ff003_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第五条（节选）　生产、经营清真食品的个体工商户，应当是具有清真饮食习俗的公民。
适用语境与履行义务
-/
def check_08b29f66ad82_5 : Rule :=
  ⟨"生产、经营清真食品的个体工商户", "生产、经营清真食品的个体工商户", "", "是具有清真饮食习俗的公民", .duty⟩
theorem rule_08b29f66ad82_5 (e : Evidence) :
    review check_08b29f66ad82_5 e = outcome check_08b29f66ad82_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_08b29f66ad82_5.context = .yes ∧ e.party check_08b29f66ad82_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08b29f66ad82_5.action = .yes ∧ qualification check_08b29f66ad82_5 e = .yes :=
  review_iff check_08b29f66ad82_5 e
example : tests check_08b29f66ad82_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第六条（节选）　对于经查证属实的举报，电力企业可以对举报人进行奖励。
适用语境与选择办理
-/
def check_6609f2a8cf6b_6 : Rule :=
  ⟨"对于经查证属实的举报", "电力企业", "", "对举报人进行奖励", .choice⟩
theorem rule_6609f2a8cf6b_6 (e : Evidence) :
    review check_6609f2a8cf6b_6 e = outcome check_6609f2a8cf6b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6609f2a8cf6b_6.context = .yes ∧ e.party check_6609f2a8cf6b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6609f2a8cf6b_6.action = .yes ∧ qualification check_6609f2a8cf6b_6 e = .yes :=
  review_iff check_6609f2a8cf6b_6 e
example : tests check_6609f2a8cf6b_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第十五条（节选）　被盗油气及其生产设施和物资应当返还油气企业。
适用语境与履行义务
-/
def check_99e94f673fd2_15 : Rule :=
  ⟨"被盗油气及其生产设施和物资", "被盗油气及其生产设施和物资", "", "返还油气企业", .duty⟩
theorem rule_99e94f673fd2_15 (e : Evidence) :
    review check_99e94f673fd2_15 e = outcome check_99e94f673fd2_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_99e94f673fd2_15.context = .yes ∧ e.party check_99e94f673fd2_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99e94f673fd2_15.action = .yes ∧ qualification check_99e94f673fd2_15 e = .yes :=
  review_iff check_99e94f673fd2_15 e
example : tests check_99e94f673fd2_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第四十七条（节选）　鼓励高等学校和利用财政性资金设立的科学技术研究开发机构的科学技术人员创办企业或者在企业实施科学技术成果转化，其在原单位的人事关系经批准可以保留三年。
适用语境与选择办理
-/
def check_93e5f2919bfa_47 : Rule :=
  ⟨"鼓励高等学校和利用财政性资金设立的科学技术研究开发机构的科学技术人员创办企业或者在企业实施科学技术成果转化", "其在原单位的人事关系经批准", "", "保留三年", .choice⟩
theorem rule_93e5f2919bfa_47 (e : Evidence) :
    review check_93e5f2919bfa_47 e = outcome check_93e5f2919bfa_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_93e5f2919bfa_47.context = .yes ∧ e.party check_93e5f2919bfa_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93e5f2919bfa_47.action = .yes ∧ qualification check_93e5f2919bfa_47 e = .yes :=
  review_iff check_93e5f2919bfa_47 e
example : tests check_93e5f2919bfa_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第十七条（节选）　有独立生活能力的成年子女或者其他亲属向老年人索要财产，以各种方式要求老年人给予其经济资助和物质帮助，或者要求老年人承担其因婚姻、购置资产等原因形成的债务，老年人有权拒绝。
适用语境与行使权利
-/
def check_73a0691bbe17_17 : Rule :=
  ⟨"有独立生活能力的成年子女或者其他亲属向老年人索要财产，以各种方式要求老年人给予其经济资助和物质帮助，或者要求老年人承担其因婚姻、购置资产等原因形成的债务", "老年人", "", "拒绝", .right⟩
theorem rule_73a0691bbe17_17 (e : Evidence) :
    review check_73a0691bbe17_17 e = outcome check_73a0691bbe17_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_73a0691bbe17_17.context = .yes ∧ e.party check_73a0691bbe17_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73a0691bbe17_17.action = .yes ∧ qualification check_73a0691bbe17_17 e = .yes :=
  review_iff check_73a0691bbe17_17 e
example : tests check_73a0691bbe17_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第四十四条（节选）　为老年人提供优待服务的场所和设施，应当设置老年人优待窗口、等候专区、老年人座席等助老设施，并在醒目处设置优待标识，公示优待服务内容。
适用语境与履行义务
-/
def check_73a0691bbe17_44 : Rule :=
  ⟨"为老年人提供优待服务的场所和设施", "为老年人提供优待服务的场所和设施", "", "设置老年人优待窗口、等候专区、老年人座席等助老设施，并在醒目处设置优待标识，公示优待服务内容", .duty⟩
theorem rule_73a0691bbe17_44 (e : Evidence) :
    review check_73a0691bbe17_44 e = outcome check_73a0691bbe17_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_73a0691bbe17_44.context = .yes ∧ e.party check_73a0691bbe17_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73a0691bbe17_44.action = .yes ∧ qualification check_73a0691bbe17_44 e = .yes :=
  review_iff check_73a0691bbe17_44 e
example : tests check_73a0691bbe17_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第三十七条（节选）　对节能建筑，政府应当在热费收缴等方面实行优惠政策。
适用语境与履行义务
-/
def check_bfb2189f743e_37 : Rule :=
  ⟨"对节能建筑", "政府", "", "在热费收缴等方面实行优惠政策", .duty⟩
theorem rule_bfb2189f743e_37 (e : Evidence) :
    review check_bfb2189f743e_37 e = outcome check_bfb2189f743e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfb2189f743e_37.context = .yes ∧ e.party check_bfb2189f743e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfb2189f743e_37.action = .yes ∧ qualification check_bfb2189f743e_37 e = .yes :=
  review_iff check_bfb2189f743e_37 e
example : tests check_bfb2189f743e_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第四条（节选）　县级以上人民政府城乡规划、住房和城乡建设、城市管理、交通运输、农业（农业机械）、质量技术监督、安全生产监督管理、教育、工商、环境保护、气象等部门应当依据各自职责履行道路交通安全责任。
适用语境与履行义务
-/
def check_d3f68cd1e21b_4 : Rule :=
  ⟨"县级以上人民政府城乡规划、住房和城乡建设、城市管理、交通运输、农业（农业机械）、质量技术监督、安全生产监督管理、教育、工商、环境保护、气象等部门", "县级以上人民政府城乡规划、住房和城乡建设、城市管理、交通运输、农业（农业机械）、质量技术监督、安全生产监督管理、教育、工商、环境保护、气象等部门", "", "依据各自职责履行道路交通安全责任", .duty⟩
theorem rule_d3f68cd1e21b_4 (e : Evidence) :
    review check_d3f68cd1e21b_4 e = outcome check_d3f68cd1e21b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_4.context = .yes ∧ e.party check_d3f68cd1e21b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_4.action = .yes ∧ qualification check_d3f68cd1e21b_4 e = .yes :=
  review_iff check_d3f68cd1e21b_4 e
example : tests check_d3f68cd1e21b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第七条（节选）　乡、镇人民政府和城市街道办事处应当督促辖区内单位落实道路交通安全责任制，进行道路交通安全宣传教育，提高公民交通安全意识和素质。
适用语境与履行义务
-/
def check_d3f68cd1e21b_7 : Rule :=
  ⟨"乡、镇人民政府和城市街道办事处", "乡、镇人民政府和城市街道办事处", "", "督促辖区内单位落实道路交通安全责任制，进行道路交通安全宣传教育，提高公民交通安全意识和素质", .duty⟩
theorem rule_d3f68cd1e21b_7 (e : Evidence) :
    review check_d3f68cd1e21b_7 e = outcome check_d3f68cd1e21b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_7.context = .yes ∧ e.party check_d3f68cd1e21b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_7.action = .yes ∧ qualification check_d3f68cd1e21b_7 e = .yes :=
  review_iff check_d3f68cd1e21b_7 e
example : tests check_d3f68cd1e21b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第三十一条（节选）　临时行驶车号牌应当根据行驶需要，载明有效日期。
适用语境与履行义务
-/
def check_d3f68cd1e21b_31 : Rule :=
  ⟨"临时行驶车号牌", "临时行驶车号牌", "", "根据行驶需要，载明有效日期", .duty⟩
theorem rule_d3f68cd1e21b_31 (e : Evidence) :
    review check_d3f68cd1e21b_31 e = outcome check_d3f68cd1e21b_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3f68cd1e21b_31.context = .yes ∧ e.party check_d3f68cd1e21b_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3f68cd1e21b_31.action = .yes ∧ qualification check_d3f68cd1e21b_31 e = .yes :=
  review_iff check_d3f68cd1e21b_31 e
example : tests check_d3f68cd1e21b_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第六条（节选）　用人单位与职工个人签订劳动合同约定的劳动条件和劳动报酬等标准不得低于集体合同的规定。
适用语境与禁止行为
-/
def check_13379cd1c1cf_6 : Rule :=
  ⟨"用人单位与职工个人签订劳动合同约定的劳动条件和劳动报酬等标准", "用人单位与职工个人签订劳动合同约定的劳动条件和劳动报酬等标准", "", "低于集体合同的规定", .ban⟩
theorem rule_13379cd1c1cf_6 (e : Evidence) :
    review check_13379cd1c1cf_6 e = outcome check_13379cd1c1cf_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_13379cd1c1cf_6.context = .yes ∧ e.party check_13379cd1c1cf_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13379cd1c1cf_6.action = .yes ∧ qualification check_13379cd1c1cf_6 e = .yes :=
  review_iff check_13379cd1c1cf_6 e
example : tests check_13379cd1c1cf_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第十九条（节选）　制定食品安全地方标准应当充分考虑地方食品特点和传统饮食习惯，公开征集立项建议。
适用语境与履行义务
-/
def check_0060519ef94d_19 : Rule :=
  ⟨"制定食品安全地方标准", "制定食品安全地方标准", "", "充分考虑地方食品特点和传统饮食习惯，公开征集立项建议", .duty⟩
theorem rule_0060519ef94d_19 (e : Evidence) :
    review check_0060519ef94d_19 e = outcome check_0060519ef94d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0060519ef94d_19.context = .yes ∧ e.party check_0060519ef94d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0060519ef94d_19.action = .yes ∧ qualification check_0060519ef94d_19 e = .yes :=
  review_iff check_0060519ef94d_19 e
example : tests check_0060519ef94d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第二十六条（节选）　仅销售预包装食品的，应当报所在地县级以上人民政府市场监督管理部门备案。
适用语境与履行义务
-/
def check_0060519ef94d_26 : Rule :=
  ⟨"仅销售预包装食品的", "仅销售预包装食品的", "", "报所在地县级以上人民政府市场监督管理部门备案", .duty⟩
theorem rule_0060519ef94d_26 (e : Evidence) :
    review check_0060519ef94d_26 e = outcome check_0060519ef94d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0060519ef94d_26.context = .yes ∧ e.party check_0060519ef94d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0060519ef94d_26.action = .yes ∧ qualification check_0060519ef94d_26 e = .yes :=
  review_iff check_0060519ef94d_26 e
example : tests check_0060519ef94d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
