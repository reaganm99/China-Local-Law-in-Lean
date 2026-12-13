import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第二十七条（节选）　乡镇人民政府和街道办事处应当按照有权部门制定的行政裁量基准，作出行政执法决定，并在决定文书中对行政裁量基准的适用作出说明。
适用语境与履行义务
-/
def check_d04c90d55be5_27 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "乡镇人民政府和街道办事处", "", "按照有权部门制定的行政裁量基准，作出行政执法决定，并在决定文书中对行政裁量基准的适用作出说明", .duty⟩
theorem rule_d04c90d55be5_27 (e : Evidence) :
    review check_d04c90d55be5_27 e = outcome check_d04c90d55be5_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04c90d55be5_27.context = .yes ∧ e.party check_d04c90d55be5_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04c90d55be5_27.action = .yes ∧ qualification check_d04c90d55be5_27 e = .yes :=
  review_iff check_d04c90d55be5_27 e
example : tests check_d04c90d55be5_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第三十九条（节选）　经营性人力资源服务机构应当在网站主页标明人力资源服务许可证号和人力资源服务备案号。
适用语境与履行义务
-/
def check_e3d8dc5376ba_39 : Rule :=
  ⟨"经营性人力资源服务机构", "经营性人力资源服务机构", "", "在网站主页标明人力资源服务许可证号和人力资源服务备案号", .duty⟩
theorem rule_e3d8dc5376ba_39 (e : Evidence) :
    review check_e3d8dc5376ba_39 e = outcome check_e3d8dc5376ba_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3d8dc5376ba_39.context = .yes ∧ e.party check_e3d8dc5376ba_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3d8dc5376ba_39.action = .yes ∧ qualification check_e3d8dc5376ba_39 e = .yes :=
  review_iff check_e3d8dc5376ba_39 e
example : tests check_e3d8dc5376ba_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第十九条（节选）　凡规定不应公开的内容，不得以任何方式泄露和传播。
适用语境与禁止行为
-/
def check_f9c75906eda6_19 : Rule :=
  ⟨"凡规定不应公开的内容", "凡规定不应公开的内容", "", "以任何方式泄露和传播", .ban⟩
theorem rule_f9c75906eda6_19 (e : Evidence) :
    review check_f9c75906eda6_19 e = outcome check_f9c75906eda6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c75906eda6_19.context = .yes ∧ e.party check_f9c75906eda6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c75906eda6_19.action = .yes ∧ qualification check_f9c75906eda6_19 e = .yes :=
  review_iff check_f9c75906eda6_19 e
example : tests check_f9c75906eda6_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二十九条（节选）　专门委员会二分之一以上的组成人员提议召开委员会会议，主任委员应当召集。
适用语境与履行义务
-/
def check_3f7a809d3a08_29 : Rule :=
  ⟨"专门委员会二分之一以上的组成人员提议召开委员会会议", "主任委员", "", "召集", .duty⟩
theorem rule_3f7a809d3a08_29 (e : Evidence) :
    review check_3f7a809d3a08_29 e = outcome check_3f7a809d3a08_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f7a809d3a08_29.context = .yes ∧ e.party check_3f7a809d3a08_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f7a809d3a08_29.action = .yes ∧ qualification check_3f7a809d3a08_29 e = .yes :=
  review_iff check_3f7a809d3a08_29 e
example : tests check_3f7a809d3a08_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第九条（节选）　代表建议、批评和意见应当明确具体，注重反映实际情况和问题，一事一议，做到有情况、有问题、有具体建议。
适用语境与履行义务
-/
def check_94d34cf9a1e6_9 : Rule :=
  ⟨"代表建议、批评和意见", "代表建议、批评和意见", "", "明确具体，注重反映实际情况和问题，一事一议，做到有情况、有问题、有具体建议", .duty⟩
theorem rule_94d34cf9a1e6_9 (e : Evidence) :
    review check_94d34cf9a1e6_9 e = outcome check_94d34cf9a1e6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_94d34cf9a1e6_9.context = .yes ∧ e.party check_94d34cf9a1e6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94d34cf9a1e6_9.action = .yes ∧ qualification check_94d34cf9a1e6_9 e = .yes :=
  review_iff check_94d34cf9a1e6_9 e
example : tests check_94d34cf9a1e6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第十八条（节选）　提请常务委员会会议审议的议案，应当在会议召开十日前提交常务委员会。
适用语境与履行义务
-/
def check_f38deb8c9401_18 : Rule :=
  ⟨"提请常务委员会会议审议的议案", "提请常务委员会会议审议的议案", "", "在会议召开十日前提交常务委员会", .duty⟩
theorem rule_f38deb8c9401_18 (e : Evidence) :
    review check_f38deb8c9401_18 e = outcome check_f38deb8c9401_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f38deb8c9401_18.context = .yes ∧ e.party check_f38deb8c9401_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f38deb8c9401_18.action = .yes ∧ qualification check_f38deb8c9401_18 e = .yes :=
  review_iff check_f38deb8c9401_18 e
example : tests check_f38deb8c9401_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第五十五条（节选）　在城镇规划建设用地范围内，从建设单位的建设用地规划红线连接至公共管网的通用标准的接入工程，由供水、供电、供热、供气、通信网络等公共服务运营单位或者所在地人民政府按照规定投资建设，不得要求建设单位承担相应建设费用。
适用语境与禁止行为
-/
def check_f3f86511181f_55 : Rule :=
  ⟨"在城镇规划建设用地范围内，从建设单位的建设用地规划红线连接至公共管网的通用标准的接入工程，由供水、供电、供热、供气、通信网络等公共服务运营单位或者所在地人民政府按照规定投资建设", "在城镇规划建设用地范围内，从建设单位的建设用地规划红线连接至公共管网的通用标准的接入工程，由供水、供电、供热、供气、通信网络等公共服务运营单位或者所在地人民政府按照规定投资建设", "", "要求建设单位承担相应建设费用", .ban⟩
theorem rule_f3f86511181f_55 (e : Evidence) :
    review check_f3f86511181f_55 e = outcome check_f3f86511181f_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3f86511181f_55.context = .yes ∧ e.party check_f3f86511181f_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3f86511181f_55.action = .yes ∧ qualification check_f3f86511181f_55 e = .yes :=
  review_iff check_f3f86511181f_55 e
example : tests check_f3f86511181f_55 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第三十二条（节选）　从事国民体质测定的单位，应当具备国家规定的条件，定期培训国民体质监测人员。
适用语境与履行义务
-/
def check_1924b68527be_32 : Rule :=
  ⟨"从事国民体质测定的单位", "从事国民体质测定的单位", "", "具备国家规定的条件，定期培训国民体质监测人员", .duty⟩
theorem rule_1924b68527be_32 (e : Evidence) :
    review check_1924b68527be_32 e = outcome check_1924b68527be_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1924b68527be_32.context = .yes ∧ e.party check_1924b68527be_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1924b68527be_32.action = .yes ∧ qualification check_1924b68527be_32 e = .yes :=
  review_iff check_1924b68527be_32 e
example : tests check_1924b68527be_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第五十五条（节选）　路产赔偿费、公路占用费应当用于公路路产的养护和管理。
适用语境与履行义务
-/
def check_7a7bb120f123_55 : Rule :=
  ⟨"路产赔偿费、公路占用费", "路产赔偿费、公路占用费", "", "用于公路路产的养护和管理", .duty⟩
theorem rule_7a7bb120f123_55 (e : Evidence) :
    review check_7a7bb120f123_55 e = outcome check_7a7bb120f123_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a7bb120f123_55.context = .yes ∧ e.party check_7a7bb120f123_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a7bb120f123_55.action = .yes ∧ qualification check_7a7bb120f123_55 e = .yes :=
  review_iff check_7a7bb120f123_55 e
example : tests check_7a7bb120f123_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第九条（节选）　未划为基本农田的耕地，承包方可以从事林果业、牧业、渔业等生产经营活动。
适用语境与选择办理
-/
def check_a225ee1f527c_9 : Rule :=
  ⟨"未划为基本农田的耕地", "承包方", "", "从事林果业、牧业、渔业等生产经营活动", .choice⟩
theorem rule_a225ee1f527c_9 (e : Evidence) :
    review check_a225ee1f527c_9 e = outcome check_a225ee1f527c_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a225ee1f527c_9.context = .yes ∧ e.party check_a225ee1f527c_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a225ee1f527c_9.action = .yes ∧ qualification check_a225ee1f527c_9 e = .yes :=
  review_iff check_a225ee1f527c_9 e
example : tests check_a225ee1f527c_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第四条（节选）　博物馆事业的发展必须坚持中国共产党的领导，坚持以人民为中心的理念，坚持以社会主义核心价值观为引领，突出公益属性和社会效益，坚持传承中华优秀传统文化，弘扬革命文化，发展社会主义先进文化，铸牢中华民族共同体意识，科学规划、统筹协调、守正创新、开放共享，面向社会、面向大众，全面提升公共服务能力和水平，推动新时代吉林文博事业高质量发展。
适用语境与履行义务
-/
def check_c585ace03d55_4 : Rule :=
  ⟨"博物馆事业的发展", "博物馆事业的发展", "", "坚持中国共产党的领导，坚持以人民为中心的理念，坚持以社会主义核心价值观为引领，突出公益属性和社会效益，坚持传承中华优秀传统文化，弘扬革命文化，发展社会主义先进文化，铸牢中华民族共同体意识，科学规划、统筹协调、守正创新、开放共享，面向社会、面向大众，全面提升公共服务能力和水平，推动新时代吉林文博事业高质量发展", .duty⟩
theorem rule_c585ace03d55_4 (e : Evidence) :
    review check_c585ace03d55_4 e = outcome check_c585ace03d55_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c585ace03d55_4.context = .yes ∧ e.party check_c585ace03d55_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c585ace03d55_4.action = .yes ∧ qualification check_c585ace03d55_4 e = .yes :=
  review_iff check_c585ace03d55_4 e
example : tests check_c585ace03d55_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第七十三条（节选）　提请省人民代表大会及其常务委员会制定地方性法规的议案必须签署。
适用语境与履行义务
-/
def check_cd18224d19e5_73 : Rule :=
  ⟨"提请省人民代表大会及其常务委员会制定地方性法规的议案", "提请省人民代表大会及其常务委员会制定地方性法规的议案", "", "签署", .duty⟩
theorem rule_cd18224d19e5_73 (e : Evidence) :
    review check_cd18224d19e5_73 e = outcome check_cd18224d19e5_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd18224d19e5_73.context = .yes ∧ e.party check_cd18224d19e5_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd18224d19e5_73.action = .yes ∧ qualification check_cd18224d19e5_73 e = .yes :=
  review_iff check_cd18224d19e5_73 e
example : tests check_cd18224d19e5_73 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第十二条（节选）　修改地质灾害防治规划，应当报原批准机关批准。
适用语境与履行义务
-/
def check_2d8205710ad5_12 : Rule :=
  ⟨"修改地质灾害防治规划", "修改地质灾害防治规划", "", "报原批准机关批准", .duty⟩
theorem rule_2d8205710ad5_12 (e : Evidence) :
    review check_2d8205710ad5_12 e = outcome check_2d8205710ad5_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d8205710ad5_12.context = .yes ∧ e.party check_2d8205710ad5_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d8205710ad5_12.action = .yes ∧ qualification check_2d8205710ad5_12 e = .yes :=
  review_iff check_2d8205710ad5_12 e
example : tests check_2d8205710ad5_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第十五条（节选）　编制和实施土地利用总体规划、矿产资源开发利用规划以及水利、铁路、交通、能源等重大工程项目规划应当符合地质灾害防治要求，避免和减轻地质灾害造成的损失。
适用语境与履行义务
-/
def check_2d8205710ad5_15 : Rule :=
  ⟨"编制和实施土地利用总体规划、矿产资源开发利用规划以及水利、铁路、交通、能源等重大工程项目规划", "编制和实施土地利用总体规划、矿产资源开发利用规划以及水利、铁路、交通、能源等重大工程项目规划", "", "符合地质灾害防治要求，避免和减轻地质灾害造成的损失", .duty⟩
theorem rule_2d8205710ad5_15 (e : Evidence) :
    review check_2d8205710ad5_15 e = outcome check_2d8205710ad5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d8205710ad5_15.context = .yes ∧ e.party check_2d8205710ad5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d8205710ad5_15.action = .yes ∧ qualification check_2d8205710ad5_15 e = .yes :=
  review_iff check_2d8205710ad5_15 e
example : tests check_2d8205710ad5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第二十五条（节选）　划定地质灾害易发区前，已经投入生产或者使用的建设项目，有关单位或者部门应当按照本行政区域地质灾害防治方案要求采取补救措施，防止地质灾害发生。
适用语境与履行义务
-/
def check_2d8205710ad5_25 : Rule :=
  ⟨"划定地质灾害易发区前，已经投入生产或者使用的建设项目", "有关单位或者部门", "", "按照本行政区域地质灾害防治方案要求采取补救措施，防止地质灾害发生", .duty⟩
theorem rule_2d8205710ad5_25 (e : Evidence) :
    review check_2d8205710ad5_25 e = outcome check_2d8205710ad5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d8205710ad5_25.context = .yes ∧ e.party check_2d8205710ad5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d8205710ad5_25.action = .yes ∧ qualification check_2d8205710ad5_25 e = .yes :=
  review_iff check_2d8205710ad5_25 e
example : tests check_2d8205710ad5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第四十一条（节选）　从业资格证被吊销的，自吊销之日起5年内不得申请。
适用语境与禁止行为
-/
def check_4f7b9d5e80c3_41 : Rule :=
  ⟨"从业资格证被吊销的", "自吊销之日起5年内", "", "申请", .ban⟩
theorem rule_4f7b9d5e80c3_41 (e : Evidence) :
    review check_4f7b9d5e80c3_41 e = outcome check_4f7b9d5e80c3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f7b9d5e80c3_41.context = .yes ∧ e.party check_4f7b9d5e80c3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f7b9d5e80c3_41.action = .yes ∧ qualification check_4f7b9d5e80c3_41 e = .yes :=
  review_iff check_4f7b9d5e80c3_41 e
example : tests check_4f7b9d5e80c3_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第二十条（节选）　公民、法人或其他组织对享有所有权的房屋和国家授权管理经营的房屋可以依法出租。
限定方式与选择办理
-/
def check_3c433f1e91c9_20 : Rule :=
  ⟨"公民、法人或其他组织对享有所有权的房屋和国家授权管理经营的房屋", "公民、法人或其他组织对享有所有权的房屋和国家授权管理经营的房屋", "依法", "出租", .choice⟩
theorem rule_3c433f1e91c9_20 (e : Evidence) :
    review check_3c433f1e91c9_20 e = outcome check_3c433f1e91c9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c433f1e91c9_20.context = .yes ∧ e.party check_3c433f1e91c9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c433f1e91c9_20.action = .yes ∧ qualification check_3c433f1e91c9_20 e = .yes :=
  review_iff check_3c433f1e91c9_20 e
example : tests check_3c433f1e91c9_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第四十二条（节选）　各级人民政府、人民法院和人民检察院，应当向本级人民代表大会代表通报工作情况、本行政区域内的重大事项，保障代表的知情权。
适用语境与履行义务
-/
def check_1ff4c66268bc_42 : Rule :=
  ⟨"各级人民政府、人民法院和人民检察院", "各级人民政府、人民法院和人民检察院", "", "向本级人民代表大会代表通报工作情况、本行政区域内的重大事项，保障代表的知情权", .duty⟩
theorem rule_1ff4c66268bc_42 (e : Evidence) :
    review check_1ff4c66268bc_42 e = outcome check_1ff4c66268bc_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff4c66268bc_42.context = .yes ∧ e.party check_1ff4c66268bc_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff4c66268bc_42.action = .yes ∧ qualification check_1ff4c66268bc_42 e = .yes :=
  review_iff check_1ff4c66268bc_42 e
example : tests check_1ff4c66268bc_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第四十五条（节选）　县级以上地方各级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席应当及时责成有关部门对代表反映的情况依法严肃查处。
限定方式与履行义务
-/
def check_1ff4c66268bc_45 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席", "县级以上地方各级人民代表大会常务委员会或者乡、镇人民代表大会主席、副主席", "及时", "责成有关部门对代表反映的情况依法严肃查处", .duty⟩
theorem rule_1ff4c66268bc_45 (e : Evidence) :
    review check_1ff4c66268bc_45 e = outcome check_1ff4c66268bc_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff4c66268bc_45.context = .yes ∧ e.party check_1ff4c66268bc_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff4c66268bc_45.action = .yes ∧ qualification check_1ff4c66268bc_45 e = .yes :=
  review_iff check_1ff4c66268bc_45 e
example : tests check_1ff4c66268bc_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第八条（节选）　居民委员会每届任期五年，其成员可以连选连任。
适用语境与选择办理
-/
def check_7c539404dc9a_8 : Rule :=
  ⟨"居民委员会每届任期五年", "其成员", "", "连选连任", .choice⟩
theorem rule_7c539404dc9a_8 (e : Evidence) :
    review check_7c539404dc9a_8 e = outcome check_7c539404dc9a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c539404dc9a_8.context = .yes ∧ e.party check_7c539404dc9a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c539404dc9a_8.action = .yes ∧ qualification check_7c539404dc9a_8 e = .yes :=
  review_iff check_7c539404dc9a_8 e
example : tests check_7c539404dc9a_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第二十二条（节选）　居民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_7c539404dc9a_22 : Rule :=
  ⟨"居民委员会成员", "居民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_7c539404dc9a_22 (e : Evidence) :
    review check_7c539404dc9a_22 e = outcome check_7c539404dc9a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c539404dc9a_22.context = .yes ∧ e.party check_7c539404dc9a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c539404dc9a_22.action = .yes ∧ qualification check_7c539404dc9a_22 e = .yes :=
  review_iff check_7c539404dc9a_22 e
example : tests check_7c539404dc9a_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第八条（节选）　村民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_0b03233960e6_8 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_0b03233960e6_8 (e : Evidence) :
    review check_0b03233960e6_8 e = outcome check_0b03233960e6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b03233960e6_8.context = .yes ∧ e.party check_0b03233960e6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b03233960e6_8.action = .yes ∧ qualification check_0b03233960e6_8 e = .yes :=
  review_iff check_0b03233960e6_8 e
example : tests check_0b03233960e6_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第二十四条（节选）　中小学校、幼儿园可以采取建立家长学校等方式，邀请有关人员传授家庭教育理念、知识和方法，针对不同年龄段未成年人的特点，定期组织公益性家庭教育指导服务和实践活动，并及时联系、督促未成年人的父母或者其他监护人参加，促进家庭与学校共同教育。
适用语境与选择办理
-/
def check_2c2c9f7ed72f_24 : Rule :=
  ⟨"中小学校、幼儿园", "中小学校、幼儿园", "", "采取建立家长学校等方式，邀请有关人员传授家庭教育理念、知识和方法，针对不同年龄段未成年人的特点，定期组织公益性家庭教育指导服务和实践活动，并及时联系、督促未成年人的父母或者其他监护人参加，促进家庭与学校共同教育", .choice⟩
theorem rule_2c2c9f7ed72f_24 (e : Evidence) :
    review check_2c2c9f7ed72f_24 e = outcome check_2c2c9f7ed72f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c2c9f7ed72f_24.context = .yes ∧ e.party check_2c2c9f7ed72f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c2c9f7ed72f_24.action = .yes ∧ qualification check_2c2c9f7ed72f_24 e = .yes :=
  review_iff check_2c2c9f7ed72f_24 e
example : tests check_2c2c9f7ed72f_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第二十条（节选）　被揭发、检举、控告的单位或个人不得进行打击报复。
适用语境与禁止行为
-/
def check_bc76a49b776c_20 : Rule :=
  ⟨"被揭发、检举、控告的单位或个人", "被揭发、检举、控告的单位或个人", "", "进行打击报复", .ban⟩
theorem rule_bc76a49b776c_20 (e : Evidence) :
    review check_bc76a49b776c_20 e = outcome check_bc76a49b776c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc76a49b776c_20.context = .yes ∧ e.party check_bc76a49b776c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc76a49b776c_20.action = .yes ∧ qualification check_bc76a49b776c_20 e = .yes :=
  review_iff check_bc76a49b776c_20 e
example : tests check_bc76a49b776c_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第三十五条（节选）　利用旅游资源以及组织旅游活动，应当遵守环境保护、文物保护、自然遗产保护和文化遗产保护、森林和自然保护区管理等有关法律、法规，倡导低碳旅游方式，推进节能环保。
适用语境与履行义务
-/
def check_919056f00d1e_35 : Rule :=
  ⟨"利用旅游资源以及组织旅游活动", "利用旅游资源以及组织旅游活动", "", "遵守环境保护、文物保护、自然遗产保护和文化遗产保护、森林和自然保护区管理等有关法律、法规，倡导低碳旅游方式，推进节能环保", .duty⟩
theorem rule_919056f00d1e_35 (e : Evidence) :
    review check_919056f00d1e_35 e = outcome check_919056f00d1e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_919056f00d1e_35.context = .yes ∧ e.party check_919056f00d1e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_919056f00d1e_35.action = .yes ∧ qualification check_919056f00d1e_35 e = .yes :=
  review_iff check_919056f00d1e_35 e
example : tests check_919056f00d1e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第三十二条（节选）　通过查询或者其他方式发现其工作人员具有第一款规定行为的，应当及时解聘。
限定方式与履行义务
-/
def check_b606c4ec4455_32 : Rule :=
  ⟨"通过查询或者其他方式发现其工作人员具有第一款规定行为的", "通过查询或者其他方式发现其工作人员具有第一款规定行为的", "及时", "解聘", .duty⟩
theorem rule_b606c4ec4455_32 (e : Evidence) :
    review check_b606c4ec4455_32 e = outcome check_b606c4ec4455_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b606c4ec4455_32.context = .yes ∧ e.party check_b606c4ec4455_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b606c4ec4455_32.action = .yes ∧ qualification check_b606c4ec4455_32 e = .yes :=
  review_iff check_b606c4ec4455_32 e
example : tests check_b606c4ec4455_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第十三条（节选）　国家要求淘汰的相关车辆不得跨省或者跨地级以上市迁入。
适用语境与禁止行为
-/
def check_d42be48565b9_13 : Rule :=
  ⟨"国家要求淘汰的相关车辆", "国家要求淘汰的相关车辆", "", "跨省或者跨地级以上市迁入", .ban⟩
theorem rule_d42be48565b9_13 (e : Evidence) :
    review check_d42be48565b9_13 e = outcome check_d42be48565b9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d42be48565b9_13.context = .yes ∧ e.party check_d42be48565b9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d42be48565b9_13.action = .yes ∧ qualification check_d42be48565b9_13 e = .yes :=
  review_iff check_d42be48565b9_13 e
example : tests check_d42be48565b9_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第四十二条（节选）　在村民投票表决罢免要求或者罢免建议时，被要求罢免的村民委员会成员有权出席会议，并可提出申辩意见。
适用语境与行使权利
-/
def check_7844bf58a150_42 : Rule :=
  ⟨"在村民投票表决罢免要求或者罢免建议时", "被要求罢免的村民委员会成员", "", "出席会议，并可提出申辩意见", .right⟩
theorem rule_7844bf58a150_42 (e : Evidence) :
    review check_7844bf58a150_42 e = outcome check_7844bf58a150_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_7844bf58a150_42.context = .yes ∧ e.party check_7844bf58a150_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7844bf58a150_42.action = .yes ∧ qualification check_7844bf58a150_42 e = .yes :=
  review_iff check_7844bf58a150_42 e
example : tests check_7844bf58a150_42 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第三十七条（节选）　所在地人民政府应当制定防控方案，组织有关部门、生产经营者采取封锁、扑灭等措施除治。
适用语境与履行义务
-/
def check_49e360636412_37 : Rule :=
  ⟨"所在地人民政府", "所在地人民政府", "", "制定防控方案，组织有关部门、生产经营者采取封锁、扑灭等措施除治", .duty⟩
theorem rule_49e360636412_37 (e : Evidence) :
    review check_49e360636412_37 e = outcome check_49e360636412_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e360636412_37.context = .yes ∧ e.party check_49e360636412_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e360636412_37.action = .yes ∧ qualification check_49e360636412_37 e = .yes :=
  review_iff check_49e360636412_37 e
example : tests check_49e360636412_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第五十条（节选）　约谈整改情况应当向社会公开。
适用语境与履行义务
-/
def check_49e360636412_50 : Rule :=
  ⟨"约谈整改情况", "约谈整改情况", "", "向社会公开", .duty⟩
theorem rule_49e360636412_50 (e : Evidence) :
    review check_49e360636412_50 e = outcome check_49e360636412_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e360636412_50.context = .yes ∧ e.party check_49e360636412_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e360636412_50.action = .yes ∧ qualification check_49e360636412_50 e = .yes :=
  review_iff check_49e360636412_50 e
example : tests check_49e360636412_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第二十五条（节选）　从事家庭接生的人员，必须取得《家庭接生员技术合格证书》。
适用语境与履行义务
-/
def check_ef929c25537b_25 : Rule :=
  ⟨"从事家庭接生的人员", "从事家庭接生的人员", "", "取得《家庭接生员技术合格证书》", .duty⟩
theorem rule_ef929c25537b_25 (e : Evidence) :
    review check_ef929c25537b_25 e = outcome check_ef929c25537b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef929c25537b_25.context = .yes ∧ e.party check_ef929c25537b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef929c25537b_25.action = .yes ∧ qualification check_ef929c25537b_25 e = .yes :=
  review_iff check_ef929c25537b_25 e
example : tests check_ef929c25537b_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第二十二条（节选）　新建或者实施节能改造的国家机关办公建筑和大型公共建筑，建设单位应当同步安装用能分项计量装置，用于对用能数据进行采集、监测。
适用语境与履行义务
-/
def check_c31abd5f85ef_22 : Rule :=
  ⟨"新建或者实施节能改造的国家机关办公建筑和大型公共建筑", "建设单位", "", "同步安装用能分项计量装置，用于对用能数据进行采集、监测", .duty⟩
theorem rule_c31abd5f85ef_22 (e : Evidence) :
    review check_c31abd5f85ef_22 e = outcome check_c31abd5f85ef_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c31abd5f85ef_22.context = .yes ∧ e.party check_c31abd5f85ef_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c31abd5f85ef_22.action = .yes ∧ qualification check_c31abd5f85ef_22 e = .yes :=
  review_iff check_c31abd5f85ef_22 e
example : tests check_c31abd5f85ef_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第二十条（节选）　在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊和水库的周边，土地所有权人、使用权人或者有关管理单位应当营造植物保护带。
适用语境与履行义务
-/
def check_090c60e210c8_20 : Rule :=
  ⟨"在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊和水库的周边", "土地所有权人、使用权人或者有关管理单位", "", "营造植物保护带", .duty⟩
theorem rule_090c60e210c8_20 (e : Evidence) :
    review check_090c60e210c8_20 e = outcome check_090c60e210c8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_090c60e210c8_20.context = .yes ∧ e.party check_090c60e210c8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_090c60e210c8_20.action = .yes ∧ qualification check_090c60e210c8_20 e = .yes :=
  review_iff check_090c60e210c8_20 e
example : tests check_090c60e210c8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第二条（节选）　在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料汇交、保管、使用，水文设施与水文监测环境的保护等活动，应当遵守本条例。
适用语境与履行义务
-/
def check_fdf66984b7a3_2 : Rule :=
  ⟨"在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料汇交、保管、使用，水文设施与水文监测环境的保护等活动", "在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料汇交、保管、使用，水文设施与水文监测环境的保护等活动", "", "遵守本条例", .duty⟩
theorem rule_fdf66984b7a3_2 (e : Evidence) :
    review check_fdf66984b7a3_2 e = outcome check_fdf66984b7a3_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdf66984b7a3_2.context = .yes ∧ e.party check_fdf66984b7a3_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdf66984b7a3_2.action = .yes ∧ qualification check_fdf66984b7a3_2 e = .yes :=
  review_iff check_fdf66984b7a3_2 e
example : tests check_fdf66984b7a3_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第十三条（节选）　水网建设规划应当坚持以水定地原则，完善灌排工程体系，提高输配水效率，提升农田灌溉保障程度，保障粮食生产安全。
适用语境与履行义务
-/
def check_c24229e3dc52_13 : Rule :=
  ⟨"水网建设规划", "水网建设规划", "", "坚持以水定地原则，完善灌排工程体系，提高输配水效率，提升农田灌溉保障程度，保障粮食生产安全", .duty⟩
theorem rule_c24229e3dc52_13 (e : Evidence) :
    review check_c24229e3dc52_13 e = outcome check_c24229e3dc52_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c24229e3dc52_13.context = .yes ∧ e.party check_c24229e3dc52_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c24229e3dc52_13.action = .yes ∧ qualification check_c24229e3dc52_13 e = .yes :=
  review_iff check_c24229e3dc52_13 e
example : tests check_c24229e3dc52_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第三十八条（节选）　总河长可以对未履行职责或者履行职责不力的本级河湖长及河湖长制成员单位责任人、下级总河长进行约谈，提出限期整改要求。
适用语境与选择办理
-/
def check_9a0e18412545_38 : Rule :=
  ⟨"总河长", "总河长", "", "对未履行职责或者履行职责不力的本级河湖长及河湖长制成员单位责任人、下级总河长进行约谈，提出限期整改要求", .choice⟩
theorem rule_9a0e18412545_38 (e : Evidence) :
    review check_9a0e18412545_38 e = outcome check_9a0e18412545_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a0e18412545_38.context = .yes ∧ e.party check_9a0e18412545_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a0e18412545_38.action = .yes ∧ qualification check_9a0e18412545_38 e = .yes :=
  review_iff check_9a0e18412545_38 e
example : tests check_9a0e18412545_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第五十七条（节选）　收到检举、控告的机关，应当按照职责及时查处，并将处理结果书面答复检举人、控告人。
适用语境与履行义务
-/
def check_25a3e998ed82_57 : Rule :=
  ⟨"收到检举、控告的机关", "收到检举、控告的机关", "", "按照职责及时查处，并将处理结果书面答复检举人、控告人", .duty⟩
theorem rule_25a3e998ed82_57 (e : Evidence) :
    review check_25a3e998ed82_57 e = outcome check_25a3e998ed82_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_57.context = .yes ∧ e.party check_25a3e998ed82_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_57.action = .yes ∧ qualification check_25a3e998ed82_57 e = .yes :=
  review_iff check_25a3e998ed82_57 e
example : tests check_25a3e998ed82_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第二十七条（节选）　捕捞作业时裹获的经济幼鱼不得超过渔获物总重量的5%。
适用语境与禁止行为
-/
def check_cd30c5ab4628_27 : Rule :=
  ⟨"捕捞作业时裹获的经济幼鱼", "捕捞作业时裹获的经济幼鱼", "", "超过渔获物总重量的5%", .ban⟩
theorem rule_cd30c5ab4628_27 (e : Evidence) :
    review check_cd30c5ab4628_27 e = outcome check_cd30c5ab4628_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd30c5ab4628_27.context = .yes ∧ e.party check_cd30c5ab4628_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd30c5ab4628_27.action = .yes ∧ qualification check_cd30c5ab4628_27 e = .yes :=
  review_iff check_cd30c5ab4628_27 e
example : tests check_cd30c5ab4628_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第十二条（节选）　湿地名录应当通过政府网站、报刊等媒体向社会发布。
适用语境与履行义务
-/
def check_09d8848d4898_12 : Rule :=
  ⟨"湿地名录", "湿地名录", "", "通过政府网站、报刊等媒体向社会发布", .duty⟩
theorem rule_09d8848d4898_12 (e : Evidence) :
    review check_09d8848d4898_12 e = outcome check_09d8848d4898_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_09d8848d4898_12.context = .yes ∧ e.party check_09d8848d4898_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09d8848d4898_12.action = .yes ∧ qualification check_09d8848d4898_12 e = .yes :=
  review_iff check_09d8848d4898_12 e
example : tests check_09d8848d4898_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第二十一条（节选）　县级以上人民政府、红十字会应当按照国家和省有关规定，对积极参加献血或者在献血工作中做出显著成绩的单位和个人给予表彰、奖励。
适用语境与履行义务
-/
def check_470db5baf8b0_21 : Rule :=
  ⟨"县级以上人民政府、红十字会", "县级以上人民政府、红十字会", "", "按照国家和省有关规定，对积极参加献血或者在献血工作中做出显著成绩的单位和个人给予表彰、奖励", .duty⟩
theorem rule_470db5baf8b0_21 (e : Evidence) :
    review check_470db5baf8b0_21 e = outcome check_470db5baf8b0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_470db5baf8b0_21.context = .yes ∧ e.party check_470db5baf8b0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_470db5baf8b0_21.action = .yes ∧ qualification check_470db5baf8b0_21 e = .yes :=
  review_iff check_470db5baf8b0_21 e
example : tests check_470db5baf8b0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第三十八条（节选）　因特殊情况，新建架空电力线路需跨越房屋等建筑物、构筑物的，建设单位应当采取增加杆塔高度、缩短档距等措施，保证架空电力线路与被跨越建筑物、构筑物之间符合安全距离的要求。
适用语境与履行义务
-/
def check_d70b7ebaa6e2_38 : Rule :=
  ⟨"因特殊情况，新建架空电力线路需跨越房屋等建筑物、构筑物的", "建设单位", "", "采取增加杆塔高度、缩短档距等措施，保证架空电力线路与被跨越建筑物、构筑物之间符合安全距离的要求", .duty⟩
theorem rule_d70b7ebaa6e2_38 (e : Evidence) :
    review check_d70b7ebaa6e2_38 e = outcome check_d70b7ebaa6e2_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d70b7ebaa6e2_38.context = .yes ∧ e.party check_d70b7ebaa6e2_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d70b7ebaa6e2_38.action = .yes ∧ qualification check_d70b7ebaa6e2_38 e = .yes :=
  review_iff check_d70b7ebaa6e2_38 e
example : tests check_d70b7ebaa6e2_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第十二条（节选）　运输粮食应当严格执行国家粮食运输的技术规范，减少粮食运输损耗。
适用语境与履行义务
-/
def check_48e77c1b2f4f_12 : Rule :=
  ⟨"运输粮食", "运输粮食", "", "严格执行国家粮食运输的技术规范，减少粮食运输损耗", .duty⟩
theorem rule_48e77c1b2f4f_12 (e : Evidence) :
    review check_48e77c1b2f4f_12 e = outcome check_48e77c1b2f4f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_48e77c1b2f4f_12.context = .yes ∧ e.party check_48e77c1b2f4f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48e77c1b2f4f_12.action = .yes ∧ qualification check_48e77c1b2f4f_12 e = .yes :=
  review_iff check_48e77c1b2f4f_12 e
example : tests check_48e77c1b2f4f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第十六条（节选）　红十字会基层组织所在单位应当为其开展工作提供必要的条件。
适用语境与履行义务
-/
def check_bdbe34b4f9a2_16 : Rule :=
  ⟨"红十字会基层组织所在单位", "红十字会基层组织所在单位", "", "为其开展工作提供必要的条件", .duty⟩
theorem rule_bdbe34b4f9a2_16 (e : Evidence) :
    review check_bdbe34b4f9a2_16 e = outcome check_bdbe34b4f9a2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdbe34b4f9a2_16.context = .yes ∧ e.party check_bdbe34b4f9a2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdbe34b4f9a2_16.action = .yes ∧ qualification check_bdbe34b4f9a2_16 e = .yes :=
  review_iff check_bdbe34b4f9a2_16 e
example : tests check_bdbe34b4f9a2_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第三十四条（节选）　各类建设项目占用草原不得超过本行政区域的占用草原总量控制指标。
适用语境与禁止行为
-/
def check_85509be71e2d_34 : Rule :=
  ⟨"各类建设项目占用草原", "各类建设项目占用草原", "", "超过本行政区域的占用草原总量控制指标", .ban⟩
theorem rule_85509be71e2d_34 (e : Evidence) :
    review check_85509be71e2d_34 e = outcome check_85509be71e2d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_85509be71e2d_34.context = .yes ∧ e.party check_85509be71e2d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85509be71e2d_34.action = .yes ∧ qualification check_85509be71e2d_34 e = .yes :=
  review_iff check_85509be71e2d_34 e
example : tests check_85509be71e2d_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第七条（节选）　有关部门应当按照规定对举报属实者给予奖励。
适用语境与履行义务
-/
def check_2ec210b2fe84_7 : Rule :=
  ⟨"有关部门", "有关部门", "", "按照规定对举报属实者给予奖励", .duty⟩
theorem rule_2ec210b2fe84_7 (e : Evidence) :
    review check_2ec210b2fe84_7 e = outcome check_2ec210b2fe84_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ec210b2fe84_7.context = .yes ∧ e.party check_2ec210b2fe84_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ec210b2fe84_7.action = .yes ∧ qualification check_2ec210b2fe84_7 e = .yes :=
  review_iff check_2ec210b2fe84_7 e
example : tests check_2ec210b2fe84_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第十四条（节选）　农业生产应当增施有机肥，科学施用化肥，防止水土污染。
适用语境与履行义务
-/
def check_2aea0b61f66b_14 : Rule :=
  ⟨"农业生产", "农业生产", "", "增施有机肥，科学施用化肥，防止水土污染", .duty⟩
theorem rule_2aea0b61f66b_14 (e : Evidence) :
    review check_2aea0b61f66b_14 e = outcome check_2aea0b61f66b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aea0b61f66b_14.context = .yes ∧ e.party check_2aea0b61f66b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aea0b61f66b_14.action = .yes ∧ qualification check_2aea0b61f66b_14 e = .yes :=
  review_iff check_2aea0b61f66b_14 e
example : tests check_2aea0b61f66b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第四条（节选）　国家机关、社会团体、企业事业单位应当对本单位的见义勇为人员予以奖励和保护。
适用语境与履行义务
-/
def check_3fee857051a3_4 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位", "国家机关、社会团体、企业事业单位", "", "对本单位的见义勇为人员予以奖励和保护", .duty⟩
theorem rule_3fee857051a3_4 (e : Evidence) :
    review check_3fee857051a3_4 e = outcome check_3fee857051a3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fee857051a3_4.context = .yes ∧ e.party check_3fee857051a3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fee857051a3_4.action = .yes ∧ qualification check_3fee857051a3_4 e = .yes :=
  review_iff check_3fee857051a3_4 e
example : tests check_3fee857051a3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第九条（节选）　见义勇为行为的受益单位、受益人应当为见义勇为行为的确认提供证明。
适用语境与履行义务
-/
def check_3fee857051a3_9 : Rule :=
  ⟨"见义勇为行为的受益单位、受益人", "见义勇为行为的受益单位、受益人", "", "为见义勇为行为的确认提供证明", .duty⟩
theorem rule_3fee857051a3_9 (e : Evidence) :
    review check_3fee857051a3_9 e = outcome check_3fee857051a3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fee857051a3_9.context = .yes ∧ e.party check_3fee857051a3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fee857051a3_9.action = .yes ∧ qualification check_3fee857051a3_9 e = .yes :=
  review_iff check_3fee857051a3_9 e
example : tests check_3fee857051a3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第二十三条（节选）　邮政专用车辆应当使用统一的邮政专用标志。
适用语境与履行义务
-/
def check_efd5e265efff_23 : Rule :=
  ⟨"邮政专用车辆", "邮政专用车辆", "", "使用统一的邮政专用标志", .duty⟩
theorem rule_efd5e265efff_23 (e : Evidence) :
    review check_efd5e265efff_23 e = outcome check_efd5e265efff_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_efd5e265efff_23.context = .yes ∧ e.party check_efd5e265efff_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efd5e265efff_23.action = .yes ∧ qualification check_efd5e265efff_23 e = .yes :=
  review_iff check_efd5e265efff_23 e
example : tests check_efd5e265efff_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三十条（节选）　所有单位和个人必须听从指挥，承担人民政府防汛指挥机构分配的抗洪抢险任务。
适用语境与履行义务
-/
def check_b7f3355d82a7_30 : Rule :=
  ⟨"所有单位和个人", "所有单位和个人", "", "听从指挥，承担人民政府防汛指挥机构分配的抗洪抢险任务", .duty⟩
theorem rule_b7f3355d82a7_30 (e : Evidence) :
    review check_b7f3355d82a7_30 e = outcome check_b7f3355d82a7_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f3355d82a7_30.context = .yes ∧ e.party check_b7f3355d82a7_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f3355d82a7_30.action = .yes ∧ qualification check_b7f3355d82a7_30 e = .yes :=
  review_iff check_b7f3355d82a7_30 e
example : tests check_b7f3355d82a7_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三十六条（节选）　防汛指挥车及运送防汛抢险人员和物资的车辆，在防汛期间，任何单位和个人不得随意拦截、扣留、挪用。
适用语境与禁止行为
-/
def check_b7f3355d82a7_36 : Rule :=
  ⟨"防汛指挥车及运送防汛抢险人员和物资的车辆，在防汛期间", "任何单位和个人", "", "随意拦截、扣留、挪用", .ban⟩
theorem rule_b7f3355d82a7_36 (e : Evidence) :
    review check_b7f3355d82a7_36 e = outcome check_b7f3355d82a7_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7f3355d82a7_36.context = .yes ∧ e.party check_b7f3355d82a7_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7f3355d82a7_36.action = .yes ∧ qualification check_b7f3355d82a7_36 e = .yes :=
  review_iff check_b7f3355d82a7_36 e
example : tests check_b7f3355d82a7_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第二十四条（节选）　地震灾害预防应当坚持工程性预防为主，工程性预防与非工程性预防相结合的原则。
适用语境与履行义务
-/
def check_2d817a16367d_24 : Rule :=
  ⟨"地震灾害预防", "地震灾害预防", "", "坚持工程性预防为主，工程性预防与非工程性预防相结合的原则", .duty⟩
theorem rule_2d817a16367d_24 (e : Evidence) :
    review check_2d817a16367d_24 e = outcome check_2d817a16367d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d817a16367d_24.context = .yes ∧ e.party check_2d817a16367d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d817a16367d_24.action = .yes ∧ qualification check_2d817a16367d_24 e = .yes :=
  review_iff check_2d817a16367d_24 e
example : tests check_2d817a16367d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第二十四条（节选）　对毁林开垦，乱占、滥用的林地和２５度以上坡耕地，应当按照“谁批准谁负责，谁破坏谁恢复”的原则，限期还林。
适用语境与履行义务
-/
def check_97747815740f_24 : Rule :=
  ⟨"对毁林开垦，乱占、滥用的林地和２５度以上坡耕地", "对毁林开垦，乱占、滥用的林地和２５度以上坡耕地", "", "按照“谁批准谁负责，谁破坏谁恢复”的原则，限期还林", .duty⟩
theorem rule_97747815740f_24 (e : Evidence) :
    review check_97747815740f_24 e = outcome check_97747815740f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_97747815740f_24.context = .yes ∧ e.party check_97747815740f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97747815740f_24.action = .yes ∧ qualification check_97747815740f_24 e = .yes :=
  review_iff check_97747815740f_24 e
example : tests check_97747815740f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第四条（节选）　审查监督政府预算，可以采取听取政府专项工作报告、专题调研、规范性文件备案审查、特定问题调查、专题询问和质询等方式。
适用语境与选择办理
-/
def check_18f635aab24a_4 : Rule :=
  ⟨"审查监督政府预算", "审查监督政府预算", "", "采取听取政府专项工作报告、专题调研、规范性文件备案审查、特定问题调查、专题询问和质询等方式", .choice⟩
theorem rule_18f635aab24a_4 (e : Evidence) :
    review check_18f635aab24a_4 e = outcome check_18f635aab24a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_18f635aab24a_4.context = .yes ∧ e.party check_18f635aab24a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18f635aab24a_4.action = .yes ∧ qualification check_18f635aab24a_4 e = .yes :=
  review_iff check_18f635aab24a_4 e
example : tests check_18f635aab24a_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
