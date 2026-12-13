import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第三条（节选）　对在试验区改革创新中作出突出贡献的单位和个人，由省人民政府根据有关规定予以表扬和奖励。
按明文援引核对办理
-/
def check_7fc69fc23cde_3 : Rule :=
  ⟨"对在试验区改革创新中作出突出贡献的单位和个人，由省人民政府", "根据", "有关规定", "予以表扬和奖励", .direct⟩
theorem rule_7fc69fc23cde_3 (e : Evidence) :
    review check_7fc69fc23cde_3 e = success check_7fc69fc23cde_3.mode ↔
    e.scope check_7fc69fc23cde_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7fc69fc23cde_3.authority = .yes ∧ e.version check_7fc69fc23cde_3.authority = .yes ∧
    route check_7fc69fc23cde_3 e = .yes ∧ e.performed check_7fc69fc23cde_3.act = .yes ∧
    e.conformity check_7fc69fc23cde_3.authority check_7fc69fc23cde_3.act = .yes :=
  success_iff check_7fc69fc23cde_3 e
example : tests check_7fc69fc23cde_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第十一条（节选）　有关机关应当按照规定办理，并将办理结果答复诉求人。
按明文援引核对办理
-/
def check_aa13687ab1fb_11 : Rule :=
  ⟨"有关机关应当", "按照", "规定", "办理，并将办理结果答复诉求人", .direct⟩
theorem rule_aa13687ab1fb_11 (e : Evidence) :
    review check_aa13687ab1fb_11 e = success check_aa13687ab1fb_11.mode ↔
    e.scope check_aa13687ab1fb_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_aa13687ab1fb_11.authority = .yes ∧ e.version check_aa13687ab1fb_11.authority = .yes ∧
    route check_aa13687ab1fb_11 e = .yes ∧ e.performed check_aa13687ab1fb_11.act = .yes ∧
    e.conformity check_aa13687ab1fb_11.authority check_aa13687ab1fb_11.act = .yes :=
  success_iff check_aa13687ab1fb_11 e
example : tests check_aa13687ab1fb_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第三条（节选）　乡镇人民代表大会坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，依照宪法、法律和本条例规定行使职权。
按明文援引核对办理
-/
def check_b2708d2804de_3 : Rule :=
  ⟨"乡镇人民代表大会坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，", "依照", "宪法、法律和本条例规定", "行使职权", .direct⟩
theorem rule_b2708d2804de_3 (e : Evidence) :
    review check_b2708d2804de_3 e = success check_b2708d2804de_3.mode ↔
    e.scope check_b2708d2804de_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b2708d2804de_3.authority = .yes ∧ e.version check_b2708d2804de_3.authority = .yes ∧
    route check_b2708d2804de_3 e = .yes ∧ e.performed check_b2708d2804de_3.act = .yes ∧
    e.conformity check_b2708d2804de_3.authority check_b2708d2804de_3.act = .yes :=
  success_iff check_b2708d2804de_3 e
example : tests check_b2708d2804de_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第十四条（节选）　主席团决定列入本次大会会议议程的代表议案的审议和表决程序，依照《江苏省人民代表大会议事规则》、《江苏省制定和批准地方性法规条例》有关规定执行。
按明文援引核对办理
-/
def check_c1245f747905_14 : Rule :=
  ⟨"主席团决定列入本次大会会议议程的代表议案的审议和表决程序，", "依照", "《江苏省人民代表大会议事规则》、《江苏省制定和批准地方性法规条例》有关规定", "执行", .direct⟩
theorem rule_c1245f747905_14 (e : Evidence) :
    review check_c1245f747905_14 e = success check_c1245f747905_14.mode ↔
    e.scope check_c1245f747905_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c1245f747905_14.authority = .yes ∧ e.version check_c1245f747905_14.authority = .yes ∧
    route check_c1245f747905_14 e = .yes ∧ e.performed check_c1245f747905_14.act = .yes ∧
    e.conformity check_c1245f747905_14.authority check_c1245f747905_14.act = .yes :=
  success_iff check_c1245f747905_14 e
example : tests check_c1245f747905_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第二十五条（节选）　有关机关向常务委员会提出人事任免案，拟任命人员应当根据有关规定在全体会议上作拟任职发言或者提交书面发言材料。
按明文援引核对办理
-/
def check_4ed353778875_25 : Rule :=
  ⟨"有关机关向常务委员会提出人事任免案，拟任命人员应当", "根据", "有关规定", "在全体会议上作拟任职发言或者提交书面发言材料", .direct⟩
theorem rule_4ed353778875_25 (e : Evidence) :
    review check_4ed353778875_25 e = success check_4ed353778875_25.mode ↔
    e.scope check_4ed353778875_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4ed353778875_25.authority = .yes ∧ e.version check_4ed353778875_25.authority = .yes ∧
    route check_4ed353778875_25 e = .yes ∧ e.performed check_4ed353778875_25.act = .yes ∧
    e.conformity check_4ed353778875_25.authority check_4ed353778875_25.act = .yes :=
  success_iff check_4ed353778875_25 e
example : tests check_4ed353778875_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第四十二条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_294b2a91c307_42 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_294b2a91c307_42 (e : Evidence) :
    review check_294b2a91c307_42 e = success check_294b2a91c307_42.mode ↔
    e.scope check_294b2a91c307_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_294b2a91c307_42.authority = .yes ∧ e.version check_294b2a91c307_42.authority = .yes ∧
    route check_294b2a91c307_42 e = .yes ∧ e.performed check_294b2a91c307_42.act = .yes ∧
    e.conformity check_294b2a91c307_42.authority check_294b2a91c307_42.act = .yes :=
  success_iff check_294b2a91c307_42 e
example : tests check_294b2a91c307_42 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第四十二条（节选）　在人民调解工作岗位上牺牲的人民调解员，其配偶、子女按照国家规定享受抚恤和优待。
按明文援引核对办理
-/
def check_1ea037ef26d3_42 : Rule :=
  ⟨"在人民调解工作岗位上牺牲的人民调解员，其配偶、子女", "按照", "国家规定", "享受抚恤和优待", .direct⟩
theorem rule_1ea037ef26d3_42 (e : Evidence) :
    review check_1ea037ef26d3_42 e = success check_1ea037ef26d3_42.mode ↔
    e.scope check_1ea037ef26d3_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1ea037ef26d3_42.authority = .yes ∧ e.version check_1ea037ef26d3_42.authority = .yes ∧
    route check_1ea037ef26d3_42 e = .yes ∧ e.performed check_1ea037ef26d3_42.act = .yes ∧
    e.conformity check_1ea037ef26d3_42.authority check_1ea037ef26d3_42.act = .yes :=
  success_iff check_1ea037ef26d3_42 e
example : tests check_1ea037ef26d3_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第三十七条（节选）　行政机关实施行政许可以外的为申请人设定权益或者减免义务的有关政务服务事项，实行告知承诺的，参照本条例第二十九条至第三十一条规定执行。
按参照援引核对办理
-/
def check_7f9882335c0b_37 : Rule :=
  ⟨"行政机关实施行政许可以外的为申请人设定权益或者减免义务的有关政务服务事项，实行告知承诺的，", "参照", "本条例第二十九条至第三十一条规定", "执行", .analogous⟩
theorem rule_7f9882335c0b_37 (e : Evidence) :
    review check_7f9882335c0b_37 e = success check_7f9882335c0b_37.mode ↔
    e.scope check_7f9882335c0b_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7f9882335c0b_37.authority = .yes ∧ e.version check_7f9882335c0b_37.authority = .yes ∧
    route check_7f9882335c0b_37 e = .yes ∧ e.performed check_7f9882335c0b_37.act = .yes ∧
    e.conformity check_7f9882335c0b_37.authority check_7f9882335c0b_37.act = .yes :=
  success_iff check_7f9882335c0b_37 e
example : tests check_7f9882335c0b_37 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第三十条（节选）　在利用财政性资金设立的研究开发机构、高等学校等单位及其所属的具有独立法人资格的单位担任领导职务的科技人员，是科技成果主要完成人或者对科技成果转化做出重要贡献的，按照国家有关规定获得奖励和报酬，并在本单位公示。
按明文援引核对办理
-/
def check_dffa907e08c8_30 : Rule :=
  ⟨"在利用财政性资金设立的研究开发机构、高等学校等单位及其所属的具有独立法人资格的单位担任领导职务的科技人员，是科技成果主要完成人或者对科技成果转化做出重要贡献的，", "按照", "国家有关规定", "获得奖励和报酬，并在本单位公示", .direct⟩
theorem rule_dffa907e08c8_30 (e : Evidence) :
    review check_dffa907e08c8_30 e = success check_dffa907e08c8_30.mode ↔
    e.scope check_dffa907e08c8_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_dffa907e08c8_30.authority = .yes ∧ e.version check_dffa907e08c8_30.authority = .yes ∧
    route check_dffa907e08c8_30 e = .yes ∧ e.performed check_dffa907e08c8_30.act = .yes ∧
    e.conformity check_dffa907e08c8_30.authority check_dffa907e08c8_30.act = .yes :=
  success_iff check_dffa907e08c8_30 e
example : tests check_dffa907e08c8_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第十二条（节选）　鼓励华侨投资者参与国家、省和省内各地的人才创新创业类的计划或者项目，依照规定享受相关政策和待遇。
按明文援引核对办理
-/
def check_1787c6279cac_12 : Rule :=
  ⟨"鼓励华侨投资者参与国家、省和省内各地的人才创新创业类的计划或者项目，", "依照", "规定", "享受相关政策和待遇", .direct⟩
theorem rule_1787c6279cac_12 (e : Evidence) :
    review check_1787c6279cac_12 e = success check_1787c6279cac_12.mode ↔
    e.scope check_1787c6279cac_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1787c6279cac_12.authority = .yes ∧ e.version check_1787c6279cac_12.authority = .yes ∧
    route check_1787c6279cac_12 e = .yes ∧ e.performed check_1787c6279cac_12.act = .yes ∧
    e.conformity check_1787c6279cac_12.authority check_1787c6279cac_12.act = .yes :=
  success_iff check_1787c6279cac_12 e
example : tests check_1787c6279cac_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第三十三条（节选）　华侨投资者本人国籍发生变化的，其在本省原投资的企业仍然按照本条例有关规定执行。
按明文援引核对办理
-/
def check_1787c6279cac_33 : Rule :=
  ⟨"华侨投资者本人国籍发生变化的，其在本省原投资的企业仍然", "按照", "本条例有关规定", "执行", .direct⟩
theorem rule_1787c6279cac_33 (e : Evidence) :
    review check_1787c6279cac_33 e = success check_1787c6279cac_33.mode ↔
    e.scope check_1787c6279cac_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1787c6279cac_33.authority = .yes ∧ e.version check_1787c6279cac_33.authority = .yes ∧
    route check_1787c6279cac_33 e = .yes ∧ e.performed check_1787c6279cac_33.act = .yes ∧
    e.conformity check_1787c6279cac_33.authority check_1787c6279cac_33.act = .yes :=
  success_iff check_1787c6279cac_33 e
example : tests check_1787c6279cac_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第二十九条（节选）　港澳投资者投资的研发中心，按照国家有关规定享受税收优惠。
按明文援引核对办理
-/
def check_9387840c209b_29 : Rule :=
  ⟨"港澳投资者投资的研发中心，", "按照", "国家有关规定", "享受税收优惠", .direct⟩
theorem rule_9387840c209b_29 (e : Evidence) :
    review check_9387840c209b_29 e = success check_9387840c209b_29.mode ↔
    e.scope check_9387840c209b_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9387840c209b_29.authority = .yes ∧ e.version check_9387840c209b_29.authority = .yes ∧
    route check_9387840c209b_29 e = .yes ∧ e.performed check_9387840c209b_29.act = .yes ∧
    e.conformity check_9387840c209b_29.authority check_9387840c209b_29.act = .yes :=
  success_iff check_9387840c209b_29 e
example : tests check_9387840c209b_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第二条（节选）　本省各级监察机关处理信访举报工作，按照国家有关规定执行。
按明文援引核对办理
-/
def check_b6b5b679d27a_2 : Rule :=
  ⟨"本省各级监察机关处理信访举报工作，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_b6b5b679d27a_2 (e : Evidence) :
    review check_b6b5b679d27a_2 e = success check_b6b5b679d27a_2.mode ↔
    e.scope check_b6b5b679d27a_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b6b5b679d27a_2.authority = .yes ∧ e.version check_b6b5b679d27a_2.authority = .yes ∧
    route check_b6b5b679d27a_2 e = .yes ∧ e.performed check_b6b5b679d27a_2.act = .yes ∧
    e.conformity check_b6b5b679d27a_2.authority check_b6b5b679d27a_2.act = .yes :=
  success_iff check_b6b5b679d27a_2 e
example : tests check_b6b5b679d27a_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第三十五条（节选）　渔业船舶、军用船舶、体育船舶污染防治的监督管理，按照国家有关规定执行。
按明文援引核对办理
-/
def check_7881c7da7e2e_35 : Rule :=
  ⟨"渔业船舶、军用船舶、体育船舶污染防治的监督管理，", "按照", "国家有关规定", "执行", .direct⟩
theorem rule_7881c7da7e2e_35 (e : Evidence) :
    review check_7881c7da7e2e_35 e = success check_7881c7da7e2e_35.mode ↔
    e.scope check_7881c7da7e2e_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7881c7da7e2e_35.authority = .yes ∧ e.version check_7881c7da7e2e_35.authority = .yes ∧
    route check_7881c7da7e2e_35 e = .yes ∧ e.performed check_7881c7da7e2e_35.act = .yes ∧
    e.conformity check_7881c7da7e2e_35.authority check_7881c7da7e2e_35.act = .yes :=
  success_iff check_7881c7da7e2e_35 e
example : tests check_7881c7da7e2e_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第三十六条（节选）　省人民代表大会修改、废止其制定的地方性法规，改变或者撤销常务委员会制定和批准的地方性法规，依照本章有关规定执行。
按明文援引核对办理
-/
def check_b6c8d2f959a6_36 : Rule :=
  ⟨"省人民代表大会修改、废止其制定的地方性法规，改变或者撤销常务委员会制定和批准的地方性法规，", "依照", "本章有关规定", "执行", .direct⟩
theorem rule_b6c8d2f959a6_36 (e : Evidence) :
    review check_b6c8d2f959a6_36 e = success check_b6c8d2f959a6_36.mode ↔
    e.scope check_b6c8d2f959a6_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b6c8d2f959a6_36.authority = .yes ∧ e.version check_b6c8d2f959a6_36.authority = .yes ∧
    route check_b6c8d2f959a6_36 e = .yes ∧ e.performed check_b6c8d2f959a6_36.act = .yes ∧
    e.conformity check_b6c8d2f959a6_36.authority check_b6c8d2f959a6_36.act = .yes :=
  success_iff check_b6c8d2f959a6_36 e
example : tests check_b6c8d2f959a6_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六十八条（节选）　常务委员会审查批准设区的市修改或者废止地方性法规的决定，依照本章的有关规定执行。
按明文援引核对办理
-/
def check_b6c8d2f959a6_68 : Rule :=
  ⟨"常务委员会审查批准设区的市修改或者废止地方性法规的决定，", "依照", "本章的有关规定", "执行", .direct⟩
theorem rule_b6c8d2f959a6_68 (e : Evidence) :
    review check_b6c8d2f959a6_68 e = success check_b6c8d2f959a6_68.mode ↔
    e.scope check_b6c8d2f959a6_68.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b6c8d2f959a6_68.authority = .yes ∧ e.version check_b6c8d2f959a6_68.authority = .yes ∧
    route check_b6c8d2f959a6_68 e = .yes ∧ e.performed check_b6c8d2f959a6_68.act = .yes ∧
    e.conformity check_b6c8d2f959a6_68.authority check_b6c8d2f959a6_68.act = .yes :=
  success_iff check_b6c8d2f959a6_68 e
example : tests check_b6c8d2f959a6_68 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第二十一条（节选）　职工大病保险筹资标准和模式，由统筹地区人民政府按照国家和省有关规定确定。
按明文援引核对办理
-/
def check_270edf5e71bd_21 : Rule :=
  ⟨"职工大病保险筹资标准和模式，由统筹地区人民政府", "按照", "国家和省有关规定", "确定", .direct⟩
theorem rule_270edf5e71bd_21 (e : Evidence) :
    review check_270edf5e71bd_21 e = success check_270edf5e71bd_21.mode ↔
    e.scope check_270edf5e71bd_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_270edf5e71bd_21.authority = .yes ∧ e.version check_270edf5e71bd_21.authority = .yes ∧
    route check_270edf5e71bd_21 e = .yes ∧ e.performed check_270edf5e71bd_21.act = .yes ∧
    e.conformity check_270edf5e71bd_21.authority check_270edf5e71bd_21.act = .yes :=
  success_iff check_270edf5e71bd_21 e
example : tests check_270edf5e71bd_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第四十一条（节选）　修改或者废止规范性文件的决定，依照本条例和有关法律、法规的规定报送备案。
按明文援引核对办理
-/
def check_9e5d8d8cfb92_41 : Rule :=
  ⟨"修改或者废止规范性文件的决定，", "依照", "本条例和有关法律、法规的规定", "报送备案", .direct⟩
theorem rule_9e5d8d8cfb92_41 (e : Evidence) :
    review check_9e5d8d8cfb92_41 e = success check_9e5d8d8cfb92_41.mode ↔
    e.scope check_9e5d8d8cfb92_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9e5d8d8cfb92_41.authority = .yes ∧ e.version check_9e5d8d8cfb92_41.authority = .yes ∧
    route check_9e5d8d8cfb92_41 e = .yes ∧ e.performed check_9e5d8d8cfb92_41.act = .yes ∧
    e.conformity check_9e5d8d8cfb92_41.authority check_9e5d8d8cfb92_41.act = .yes :=
  success_iff check_9e5d8d8cfb92_41 e
example : tests check_9e5d8d8cfb92_41 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六十八条（节选）　补选代表的计票、监票工作参照本细则第五十六条的规定办理。
按参照援引核对办理
-/
def check_85a0262c198f_68 : Rule :=
  ⟨"补选代表的计票、监票工作", "参照", "本细则第五十六条的规定", "办理", .analogous⟩
theorem rule_85a0262c198f_68 (e : Evidence) :
    review check_85a0262c198f_68 e = success check_85a0262c198f_68.mode ↔
    e.scope check_85a0262c198f_68.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_85a0262c198f_68.authority = .yes ∧ e.version check_85a0262c198f_68.authority = .yes ∧
    route check_85a0262c198f_68 e = .yes ∧ e.performed check_85a0262c198f_68.act = .yes ∧
    e.conformity check_85a0262c198f_68.authority check_85a0262c198f_68.act = .yes :=
  success_iff check_85a0262c198f_68 e
example : tests check_85a0262c198f_68 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第四十二条（节选）　农村村民在城市、镇规划区内农村集体土地上自建住房的，应当由城市、县城乡规划主管部门核发建设工程规划许可证，其需要提供的材料和办理程序，按照前款的规定执行。
按明文援引核对办理
-/
def check_29cc7912d1b1_42 : Rule :=
  ⟨"农村村民在城市、镇规划区内农村集体土地上自建住房的，应当由城市、县城乡规划主管部门核发建设工程规划许可证，其需要提供的材料和办理程序，", "按照", "前款的规定", "执行", .direct⟩
theorem rule_29cc7912d1b1_42 (e : Evidence) :
    review check_29cc7912d1b1_42 e = success check_29cc7912d1b1_42.mode ↔
    e.scope check_29cc7912d1b1_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_29cc7912d1b1_42.authority = .yes ∧ e.version check_29cc7912d1b1_42.authority = .yes ∧
    route check_29cc7912d1b1_42 e = .yes ∧ e.performed check_29cc7912d1b1_42.act = .yes ∧
    e.conformity check_29cc7912d1b1_42.authority check_29cc7912d1b1_42.act = .yes :=
  success_iff check_29cc7912d1b1_42 e
example : tests check_29cc7912d1b1_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第十条（节选）　新建、改建、扩建排放重点大气污染物的建设项目，建设单位应当在报批生态环境影响报告书、生态环境影响报告表前按照规定向生态环境主管部门申请取得重点大气污染物排放总量指标。
按明文援引核对办理
-/
def check_30fd59594ff7_10 : Rule :=
  ⟨"新建、改建、扩建排放重点大气污染物的建设项目，建设单位应当在报批生态环境影响报告书、生态环境影响报告表前", "按照", "规定", "向生态环境主管部门申请取得重点大气污染物排放总量指标", .direct⟩
theorem rule_30fd59594ff7_10 (e : Evidence) :
    review check_30fd59594ff7_10 e = success check_30fd59594ff7_10.mode ↔
    e.scope check_30fd59594ff7_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_30fd59594ff7_10.authority = .yes ∧ e.version check_30fd59594ff7_10.authority = .yes ∧
    route check_30fd59594ff7_10 e = .yes ∧ e.performed check_30fd59594ff7_10.act = .yes ∧
    e.conformity check_30fd59594ff7_10.authority check_30fd59594ff7_10.act = .yes :=
  success_iff check_30fd59594ff7_10 e
example : tests check_30fd59594ff7_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第七十六条（节选）　社会保险补贴期限按照省有关规定执行。
按明文援引核对办理
-/
def check_496d2491ef89_76 : Rule :=
  ⟨"社会保险补贴期限", "按照", "省有关规定", "执行", .direct⟩
theorem rule_496d2491ef89_76 (e : Evidence) :
    review check_496d2491ef89_76 e = success check_496d2491ef89_76.mode ↔
    e.scope check_496d2491ef89_76.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_496d2491ef89_76.authority = .yes ∧ e.version check_496d2491ef89_76.authority = .yes ∧
    route check_496d2491ef89_76 e = .yes ∧ e.performed check_496d2491ef89_76.act = .yes ∧
    e.conformity check_496d2491ef89_76.authority check_496d2491ef89_76.act = .yes :=
  success_iff check_496d2491ef89_76 e
example : tests check_496d2491ef89_76 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第二十二条（节选）　经人力资源社会保障行政部门批准实行综合计算工时工作制的，劳动者在综合计算周期内总的工作时间超过总法定工作时间的部分，视为延长工作时间，用人单位应当依照本条例第二十条第一款第一项的规定支付劳动者加点工资。
按明文援引核对办理
-/
def check_3a48a7636af6_22 : Rule :=
  ⟨"经人力资源社会保障行政部门批准实行综合计算工时工作制的，劳动者在综合计算周期内总的工作时间超过总法定工作时间的部分，视为延长工作时间，用人单位应当", "依照", "本条例第二十条第一款第一项的规定", "支付劳动者加点工资", .direct⟩
theorem rule_3a48a7636af6_22 (e : Evidence) :
    review check_3a48a7636af6_22 e = success check_3a48a7636af6_22.mode ↔
    e.scope check_3a48a7636af6_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3a48a7636af6_22.authority = .yes ∧ e.version check_3a48a7636af6_22.authority = .yes ∧
    route check_3a48a7636af6_22 e = .yes ∧ e.performed check_3a48a7636af6_22.act = .yes ∧
    e.conformity check_3a48a7636af6_22.authority check_3a48a7636af6_22.act = .yes :=
  success_iff check_3a48a7636af6_22 e
example : tests check_3a48a7636af6_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第五十三条（节选）　基层群众性自治组织、公益活动举办单位和公共服务机构开展公益活动，自行招募志愿者提供志愿服务的，参照本条例关于志愿服务组织开展志愿服务活动的规定执行。
按参照援引核对办理
-/
def check_1baaeea07f40_53 : Rule :=
  ⟨"基层群众性自治组织、公益活动举办单位和公共服务机构开展公益活动，自行招募志愿者提供志愿服务的，", "参照", "本条例关于志愿服务组织开展志愿服务活动的规定", "执行", .analogous⟩
theorem rule_1baaeea07f40_53 (e : Evidence) :
    review check_1baaeea07f40_53 e = success check_1baaeea07f40_53.mode ↔
    e.scope check_1baaeea07f40_53.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1baaeea07f40_53.authority = .yes ∧ e.version check_1baaeea07f40_53.authority = .yes ∧
    route check_1baaeea07f40_53 e = .yes ∧ e.performed check_1baaeea07f40_53.act = .yes ∧
    e.conformity check_1baaeea07f40_53.authority check_1baaeea07f40_53.act = .yes :=
  success_iff check_1baaeea07f40_53 e
example : tests check_1baaeea07f40_53 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第三十三条（节选）　公共管理和服务机构应当按照国家和省有关规定，通过公共数据平台与其他公共管理和服务机构共享公共数据。
按明文援引核对办理
-/
def check_6b8312be9606_33 : Rule :=
  ⟨"公共管理和服务机构应当", "按照", "国家和省有关规定", "通过公共数据平台与其他公共管理和服务机构共享公共数据", .direct⟩
theorem rule_6b8312be9606_33 (e : Evidence) :
    review check_6b8312be9606_33 e = success check_6b8312be9606_33.mode ↔
    e.scope check_6b8312be9606_33.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6b8312be9606_33.authority = .yes ∧ e.version check_6b8312be9606_33.authority = .yes ∧
    route check_6b8312be9606_33 e = .yes ∧ e.performed check_6b8312be9606_33.act = .yes ∧
    e.conformity check_6b8312be9606_33.authority check_6b8312be9606_33.act = .yes :=
  success_iff check_6b8312be9606_33 e
example : tests check_6b8312be9606_33 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第五十一条（节选）　本省按照国家规定建立完善行政检查事项清单管理制度。
按明文援引核对办理
-/
def check_4db926376db4_51 : Rule :=
  ⟨"本省", "按照", "国家规定", "建立完善行政检查事项清单管理制度", .direct⟩
theorem rule_4db926376db4_51 (e : Evidence) :
    review check_4db926376db4_51 e = success check_4db926376db4_51.mode ↔
    e.scope check_4db926376db4_51.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4db926376db4_51.authority = .yes ∧ e.version check_4db926376db4_51.authority = .yes ∧
    route check_4db926376db4_51 e = .yes ∧ e.performed check_4db926376db4_51.act = .yes ∧
    e.conformity check_4db926376db4_51.authority check_4db926376db4_51.act = .yes :=
  success_iff check_4db926376db4_51 e
example : tests check_4db926376db4_51 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第二十七条（节选）　在大坝管理和保护范围外的水库管理范围内建设码头、桥梁、管道、缆线、取水、排水等工程设施，采砂、堆放物料，以及在水库管理范围内取水的，应当依照有关法律、法规的规定，经有管辖权的水行政主管部门审查同意，并办理其他相关审批手续。
按明文援引核对办理
-/
def check_d62f180aa3a4_27 : Rule :=
  ⟨"在大坝管理和保护范围外的水库管理范围内建设码头、桥梁、管道、缆线、取水、排水等工程设施，采砂、堆放物料，以及在水库管理范围内取水的，应当", "依照", "有关法律、法规的规定", "经有管辖权的水行政主管部门审查同意，并办理其他相关审批手续", .direct⟩
theorem rule_d62f180aa3a4_27 (e : Evidence) :
    review check_d62f180aa3a4_27 e = success check_d62f180aa3a4_27.mode ↔
    e.scope check_d62f180aa3a4_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d62f180aa3a4_27.authority = .yes ∧ e.version check_d62f180aa3a4_27.authority = .yes ∧
    route check_d62f180aa3a4_27 e = .yes ∧ e.performed check_d62f180aa3a4_27.act = .yes ∧
    e.conformity check_d62f180aa3a4_27.authority check_d62f180aa3a4_27.act = .yes :=
  success_iff check_d62f180aa3a4_27 e
example : tests check_d62f180aa3a4_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第四十三条（节选）　船舶通过桥区水域，应当按照国家有关规定采取相应措施，确保安全通过。
按明文援引核对办理
-/
def check_cea0c0e1bcaa_43 : Rule :=
  ⟨"船舶通过桥区水域，应当", "按照", "国家有关规定", "采取相应措施，确保安全通过", .direct⟩
theorem rule_cea0c0e1bcaa_43 (e : Evidence) :
    review check_cea0c0e1bcaa_43 e = success check_cea0c0e1bcaa_43.mode ↔
    e.scope check_cea0c0e1bcaa_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cea0c0e1bcaa_43.authority = .yes ∧ e.version check_cea0c0e1bcaa_43.authority = .yes ∧
    route check_cea0c0e1bcaa_43 e = .yes ∧ e.performed check_cea0c0e1bcaa_43.act = .yes ∧
    e.conformity check_cea0c0e1bcaa_43.authority check_cea0c0e1bcaa_43.act = .yes :=
  success_iff check_cea0c0e1bcaa_43 e
example : tests check_cea0c0e1bcaa_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第三十一条（节选）　海洋功能区划确定的多功能海域，具备渔业养殖功能的，在主导功能未实施前，可先用于渔业养殖，但应当依照本条例第三章的规定取得海域使用权。
按明文援引核对办理
-/
def check_4a1e892b9c1c_31 : Rule :=
  ⟨"海洋功能区划确定的多功能海域，具备渔业养殖功能的，在主导功能未实施前，可先用于渔业养殖，但应当", "依照", "本条例第三章的规定", "取得海域使用权", .direct⟩
theorem rule_4a1e892b9c1c_31 (e : Evidence) :
    review check_4a1e892b9c1c_31 e = success check_4a1e892b9c1c_31.mode ↔
    e.scope check_4a1e892b9c1c_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4a1e892b9c1c_31.authority = .yes ∧ e.version check_4a1e892b9c1c_31.authority = .yes ∧
    route check_4a1e892b9c1c_31 e = .yes ∧ e.performed check_4a1e892b9c1c_31.act = .yes ∧
    e.conformity check_4a1e892b9c1c_31.authority check_4a1e892b9c1c_31.act = .yes :=
  success_iff check_4a1e892b9c1c_31 e
example : tests check_4a1e892b9c1c_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第八条（节选）　渔业港口建设使用土地和水域，应当按照城乡规划、土地、海域使用、河道和航道管理等法律、法规的规定办理。
按明文援引核对办理
-/
def check_8b440ac3f355_8 : Rule :=
  ⟨"渔业港口建设使用土地和水域，应当", "按照", "城乡规划、土地、海域使用、河道和航道管理等法律、法规的规定", "办理", .direct⟩
theorem rule_8b440ac3f355_8 (e : Evidence) :
    review check_8b440ac3f355_8 e = success check_8b440ac3f355_8.mode ↔
    e.scope check_8b440ac3f355_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8b440ac3f355_8.authority = .yes ∧ e.version check_8b440ac3f355_8.authority = .yes ∧
    route check_8b440ac3f355_8 e = .yes ∧ e.performed check_8b440ac3f355_8.act = .yes ∧
    e.conformity check_8b440ac3f355_8.authority check_8b440ac3f355_8.act = .yes :=
  success_iff check_8b440ac3f355_8 e
example : tests check_8b440ac3f355_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第六十九条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织、人民团体超出履行职责的范围使用或者擅自公开通过政务共享、依职权查询获得的公共信用信息的，依照前款规定处理。
按明文援引核对办理
-/
def check_1e7b9c7ee0a1_69 : Rule :=
  ⟨"国家机关、法律法规授权的具有管理公共事务职能的组织、人民团体超出履行职责的范围使用或者擅自公开通过政务共享、依职权查询获得的公共信用信息的，", "依照", "前款规定", "处理", .direct⟩
theorem rule_1e7b9c7ee0a1_69 (e : Evidence) :
    review check_1e7b9c7ee0a1_69 e = success check_1e7b9c7ee0a1_69.mode ↔
    e.scope check_1e7b9c7ee0a1_69.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1e7b9c7ee0a1_69.authority = .yes ∧ e.version check_1e7b9c7ee0a1_69.authority = .yes ∧
    route check_1e7b9c7ee0a1_69 e = .yes ∧ e.performed check_1e7b9c7ee0a1_69.act = .yes ∧
    e.conformity check_1e7b9c7ee0a1_69.authority check_1e7b9c7ee0a1_69.act = .yes :=
  success_iff check_1e7b9c7ee0a1_69 e
example : tests check_1e7b9c7ee0a1_69 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第二十三条（节选）　高标准农田应当划入基本农田保护区，按照基本农田保护法律、法规的规定实行特殊保护。
按明文援引核对办理
-/
def check_997d26a5c758_23 : Rule :=
  ⟨"高标准农田应当划入基本农田保护区，", "按照", "基本农田保护法律、法规的规定", "实行特殊保护", .direct⟩
theorem rule_997d26a5c758_23 (e : Evidence) :
    review check_997d26a5c758_23 e = success check_997d26a5c758_23.mode ↔
    e.scope check_997d26a5c758_23.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_997d26a5c758_23.authority = .yes ∧ e.version check_997d26a5c758_23.authority = .yes ∧
    route check_997d26a5c758_23 e = .yes ∧ e.performed check_997d26a5c758_23.act = .yes ∧
    e.conformity check_997d26a5c758_23.authority check_997d26a5c758_23.act = .yes :=
  success_iff check_997d26a5c758_23 e
example : tests check_997d26a5c758_23 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第二十七条（节选）　参与校企合作的企业按照有关规定，享受相关财政、金融、税收和用地等优惠政策。
按明文援引核对办理
-/
def check_0b90049f13c7_27 : Rule :=
  ⟨"参与校企合作的企业", "按照", "有关规定", "享受相关财政、金融、税收和用地等优惠政策", .direct⟩
theorem rule_0b90049f13c7_27 (e : Evidence) :
    review check_0b90049f13c7_27 e = success check_0b90049f13c7_27.mode ↔
    e.scope check_0b90049f13c7_27.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0b90049f13c7_27.authority = .yes ∧ e.version check_0b90049f13c7_27.authority = .yes ∧
    route check_0b90049f13c7_27 e = .yes ∧ e.performed check_0b90049f13c7_27.act = .yes ∧
    e.conformity check_0b90049f13c7_27.authority check_0b90049f13c7_27.act = .yes :=
  success_iff check_0b90049f13c7_27 e
example : tests check_0b90049f13c7_27 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第三十一条（节选）　在学校担任兼职教师的企业人员在校企合作中取得的教育教学成果，可以视同相应的技术成果或者科研成果，按照规定对其予以奖励。
按明文援引核对办理
-/
def check_0b90049f13c7_31 : Rule :=
  ⟨"在学校担任兼职教师的企业人员在校企合作中取得的教育教学成果，可以视同相应的技术成果或者科研成果，", "按照", "规定", "对其予以奖励", .direct⟩
theorem rule_0b90049f13c7_31 (e : Evidence) :
    review check_0b90049f13c7_31 e = success check_0b90049f13c7_31.mode ↔
    e.scope check_0b90049f13c7_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0b90049f13c7_31.authority = .yes ∧ e.version check_0b90049f13c7_31.authority = .yes ∧
    route check_0b90049f13c7_31 e = .yes ∧ e.performed check_0b90049f13c7_31.act = .yes ∧
    e.conformity check_0b90049f13c7_31.authority check_0b90049f13c7_31.act = .yes :=
  success_iff check_0b90049f13c7_31 e
example : tests check_0b90049f13c7_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第五十九条（节选）　有条件自动驾驶汽车、高度自动驾驶汽车和完全自动驾驶汽车道路测试和示范应用、准入和登记、使用管理等，按照国家和省有关规定执行。
按明文援引核对办理
-/
def check_ea992f929534_59 : Rule :=
  ⟨"有条件自动驾驶汽车、高度自动驾驶汽车和完全自动驾驶汽车道路测试和示范应用、准入和登记、使用管理等，", "按照", "国家和省有关规定", "执行", .direct⟩
theorem rule_ea992f929534_59 (e : Evidence) :
    review check_ea992f929534_59 e = success check_ea992f929534_59.mode ↔
    e.scope check_ea992f929534_59.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ea992f929534_59.authority = .yes ∧ e.version check_ea992f929534_59.authority = .yes ∧
    route check_ea992f929534_59 e = .yes ∧ e.performed check_ea992f929534_59.act = .yes ∧
    e.conformity check_ea992f929534_59.authority check_ea992f929534_59.act = .yes :=
  success_iff check_ea992f929534_59 e
example : tests check_ea992f929534_59 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第三十九条（节选）　双方应当在集体合同终止后三个月内，依照本条例规定重新协商、签订集体合同。
按明文援引核对办理
-/
def check_7456336c1af2_39 : Rule :=
  ⟨"双方应当在集体合同终止后三个月内，", "依照", "本条例规定", "重新协商、签订集体合同", .direct⟩
theorem rule_7456336c1af2_39 (e : Evidence) :
    review check_7456336c1af2_39 e = success check_7456336c1af2_39.mode ↔
    e.scope check_7456336c1af2_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7456336c1af2_39.authority = .yes ∧ e.version check_7456336c1af2_39.authority = .yes ∧
    route check_7456336c1af2_39 e = .yes ∧ e.performed check_7456336c1af2_39.act = .yes ∧
    e.conformity check_7456336c1af2_39.authority check_7456336c1af2_39.act = .yes :=
  success_iff check_7456336c1af2_39 e
example : tests check_7456336c1af2_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第十六条（节选）　司法机关、行政复议机关、行政执法监督机构对办案和监督中发现的问题，可以运用司法建议书、检察建议书、行政复议意见书、行政执法监督意见书等形式，及时提出意见、建议，相关单位应当按照规定及时办理并回复。
按明文援引核对办理
-/
def check_bfddedf5b047_16 : Rule :=
  ⟨"司法机关、行政复议机关、行政执法监督机构对办案和监督中发现的问题，可以运用司法建议书、检察建议书、行政复议意见书、行政执法监督意见书等形式，及时提出意见、建议，相关单位应当", "按照", "规定", "及时办理并回复", .direct⟩
theorem rule_bfddedf5b047_16 (e : Evidence) :
    review check_bfddedf5b047_16 e = success check_bfddedf5b047_16.mode ↔
    e.scope check_bfddedf5b047_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_bfddedf5b047_16.authority = .yes ∧ e.version check_bfddedf5b047_16.authority = .yes ∧
    route check_bfddedf5b047_16 e = .yes ∧ e.performed check_bfddedf5b047_16.act = .yes ∧
    e.conformity check_bfddedf5b047_16.authority check_bfddedf5b047_16.act = .yes :=
  success_iff check_bfddedf5b047_16 e
example : tests check_bfddedf5b047_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第二十二条（节选）　在风景名胜区内设置、张贴商业广告，举办大型游乐等活动，进行改变水资源、水环境自然状态的活动，或者进行其他影响生态和景观的活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准。
按明文援引核对办理
-/
def check_2f536304f663_22 : Rule :=
  ⟨"在风景名胜区内设置、张贴商业广告，举办大型游乐等活动，进行改变水资源、水环境自然状态的活动，或者进行其他影响生态和景观的活动，应当经风景名胜区管理机构审核后，", "依照", "有关法律、法规的规定", "报有关主管部门批准", .direct⟩
theorem rule_2f536304f663_22 (e : Evidence) :
    review check_2f536304f663_22 e = success check_2f536304f663_22.mode ↔
    e.scope check_2f536304f663_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2f536304f663_22.authority = .yes ∧ e.version check_2f536304f663_22.authority = .yes ∧
    route check_2f536304f663_22 e = .yes ∧ e.performed check_2f536304f663_22.act = .yes ∧
    e.conformity check_2f536304f663_22.authority check_2f536304f663_22.act = .yes :=
  success_iff check_2f536304f663_22 e
example : tests check_2f536304f663_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第四十三条（节选）　在本省注册登记的网络食品交易第三方平台提供者、通过自建网站进行交易的食品生产经营者，应当在通信主管部门批准、备案后三十个工作日内，按照规定向食品安全监督管理部门备案。
按明文援引核对办理
-/
def check_62d68ff1a1b0_43 : Rule :=
  ⟨"在本省注册登记的网络食品交易第三方平台提供者、通过自建网站进行交易的食品生产经营者，应当在通信主管部门批准、备案后三十个工作日内，", "按照", "规定", "向食品安全监督管理部门备案", .direct⟩
theorem rule_62d68ff1a1b0_43 (e : Evidence) :
    review check_62d68ff1a1b0_43 e = success check_62d68ff1a1b0_43.mode ↔
    e.scope check_62d68ff1a1b0_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_62d68ff1a1b0_43.authority = .yes ∧ e.version check_62d68ff1a1b0_43.authority = .yes ∧
    route check_62d68ff1a1b0_43 e = .yes ∧ e.performed check_62d68ff1a1b0_43.act = .yes ∧
    e.conformity check_62d68ff1a1b0_43.authority check_62d68ff1a1b0_43.act = .yes :=
  success_iff check_62d68ff1a1b0_43 e
example : tests check_62d68ff1a1b0_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第三十二条（节选）　对具有独立法人资格的产业技术研究开发机构非财政性资金支持的研究开发经费支出，示范区所在地县级以上地方人民政府有关部门以及国家高新区管理机构按照规定给予奖励。
按明文援引核对办理
-/
def check_b469cd6bb122_32 : Rule :=
  ⟨"对具有独立法人资格的产业技术研究开发机构非财政性资金支持的研究开发经费支出，示范区所在地县级以上地方人民政府有关部门以及国家高新区管理机构", "按照", "规定", "给予奖励", .direct⟩
theorem rule_b469cd6bb122_32 (e : Evidence) :
    review check_b469cd6bb122_32 e = success check_b469cd6bb122_32.mode ↔
    e.scope check_b469cd6bb122_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b469cd6bb122_32.authority = .yes ∧ e.version check_b469cd6bb122_32.authority = .yes ∧
    route check_b469cd6bb122_32 e = .yes ∧ e.performed check_b469cd6bb122_32.act = .yes ∧
    e.conformity check_b469cd6bb122_32.authority check_b469cd6bb122_32.act = .yes :=
  success_iff check_b469cd6bb122_32 e
example : tests check_b469cd6bb122_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
