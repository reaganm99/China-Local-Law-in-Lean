import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第八条（节选）　诉求人有权知悉诉求事项的办理情况并作出评价。
适用语境与行使权利
-/
def check_aa13687ab1fb_8 : Rule :=
  ⟨"诉求人", "诉求人", "", "知悉诉求事项的办理情况并作出评价", .right⟩
theorem rule_aa13687ab1fb_8 (e : Evidence) :
    review check_aa13687ab1fb_8 e = outcome check_aa13687ab1fb_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa13687ab1fb_8.context = .yes ∧ e.party check_aa13687ab1fb_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa13687ab1fb_8.action = .yes ∧ qualification check_aa13687ab1fb_8 e = .yes :=
  review_iff check_aa13687ab1fb_8 e
example : tests check_aa13687ab1fb_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第九条（节选）　编制乡村振兴规划，应当以国民经济和社会发展规划为依据，与国土空间规划相衔接，优化乡村生产生活生态空间，统筹产业发展、基础设施、公共服务等布局，推进城乡融合发展。
适用语境与履行义务
-/
def check_5137605e8517_9 : Rule :=
  ⟨"编制乡村振兴规划", "编制乡村振兴规划", "", "以国民经济和社会发展规划为依据，与国土空间规划相衔接，优化乡村生产生活生态空间，统筹产业发展、基础设施、公共服务等布局，推进城乡融合发展", .duty⟩
theorem rule_5137605e8517_9 (e : Evidence) :
    review check_5137605e8517_9 e = outcome check_5137605e8517_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5137605e8517_9.context = .yes ∧ e.party check_5137605e8517_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5137605e8517_9.action = .yes ∧ qualification check_5137605e8517_9 e = .yes :=
  review_iff check_5137605e8517_9 e
example : tests check_5137605e8517_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第十二条（节选）　勘察文件应当真实、准确，满足交通建设工程规划、选址、设计、岩土治理、施工和安全生产的需要。
适用语境与履行义务
-/
def check_9b3bd28c1598_12 : Rule :=
  ⟨"勘察文件", "勘察文件", "", "真实、准确，满足交通建设工程规划、选址、设计、岩土治理、施工和安全生产的需要", .duty⟩
theorem rule_9b3bd28c1598_12 (e : Evidence) :
    review check_9b3bd28c1598_12 e = outcome check_9b3bd28c1598_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b3bd28c1598_12.context = .yes ∧ e.party check_9b3bd28c1598_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b3bd28c1598_12.action = .yes ∧ qualification check_9b3bd28c1598_12 e = .yes :=
  review_iff check_9b3bd28c1598_12 e
example : tests check_9b3bd28c1598_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第十四条（节选）　人民调解委员会可以为公众认可、有专业特长的人民调解员设立调解工作室。
适用语境与选择办理
-/
def check_1ea037ef26d3_14 : Rule :=
  ⟨"人民调解委员会", "人民调解委员会", "", "为公众认可、有专业特长的人民调解员设立调解工作室", .choice⟩
theorem rule_1ea037ef26d3_14 (e : Evidence) :
    review check_1ea037ef26d3_14 e = outcome check_1ea037ef26d3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ea037ef26d3_14.context = .yes ∧ e.party check_1ea037ef26d3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ea037ef26d3_14.action = .yes ∧ qualification check_1ea037ef26d3_14 e = .yes :=
  review_iff check_1ea037ef26d3_14 e
example : tests check_1ea037ef26d3_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第四十条（节选）　相关主体的信息材料应当一次收集、共享使用、及时更新。
适用语境与履行义务
-/
def check_7f9882335c0b_40 : Rule :=
  ⟨"相关主体的信息材料", "相关主体的信息材料", "", "一次收集、共享使用、及时更新", .duty⟩
theorem rule_7f9882335c0b_40 (e : Evidence) :
    review check_7f9882335c0b_40 e = outcome check_7f9882335c0b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f9882335c0b_40.context = .yes ∧ e.party check_7f9882335c0b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f9882335c0b_40.action = .yes ∧ qualification check_7f9882335c0b_40 e = .yes :=
  review_iff check_7f9882335c0b_40 e
example : tests check_7f9882335c0b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第五十九条（节选）　国家机关及其工作人员、信访人应当共同维护信访秩序，确保信访活动依法、有序进行。
适用语境与履行义务
-/
def check_b6b5b679d27a_59 : Rule :=
  ⟨"国家机关及其工作人员、信访人", "国家机关及其工作人员、信访人", "", "共同维护信访秩序，确保信访活动依法、有序进行", .duty⟩
theorem rule_b6b5b679d27a_59 (e : Evidence) :
    review check_b6b5b679d27a_59 e = outcome check_b6b5b679d27a_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6b5b679d27a_59.context = .yes ∧ e.party check_b6b5b679d27a_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6b5b679d27a_59.action = .yes ∧ qualification check_b6b5b679d27a_59 e = .yes :=
  review_iff check_b6b5b679d27a_59 e
example : tests check_b6b5b679d27a_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第三十八条（节选）　因审理、办理案件或者其他工作需要，人民法院、人民检察院、其他有关国家机关或者组织要求查阅公证档案的，相关公证机构应当依法予以配合。
限定方式与履行义务
-/
def check_0b7b3c3720a4_38 : Rule :=
  ⟨"因审理、办理案件或者其他工作需要，人民法院、人民检察院、其他有关国家机关或者组织要求查阅公证档案的", "相关公证机构", "依法", "予以配合", .duty⟩
theorem rule_0b7b3c3720a4_38 (e : Evidence) :
    review check_0b7b3c3720a4_38 e = outcome check_0b7b3c3720a4_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7b3c3720a4_38.context = .yes ∧ e.party check_0b7b3c3720a4_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7b3c3720a4_38.action = .yes ∧ qualification check_0b7b3c3720a4_38 e = .yes :=
  review_iff check_0b7b3c3720a4_38 e
example : tests check_0b7b3c3720a4_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第二十九条（节选）　承包期内，发包方依法收回和承包方交回承包地的，承包方对其在承包地上投入而提高地力等级的，有权获得相应补偿。
适用语境与行使权利
-/
def check_39d80c234802_29 : Rule :=
  ⟨"承包期内，发包方依法收回和承包方交回承包地的，承包方对其在承包地上投入而提高地力等级的", "承包期内，发包方依法收回和承包方交回承包地的，承包方对其在承包地上投入而提高地力等级的", "", "获得相应补偿", .right⟩
theorem rule_39d80c234802_29 (e : Evidence) :
    review check_39d80c234802_29 e = outcome check_39d80c234802_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_39d80c234802_29.context = .yes ∧ e.party check_39d80c234802_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39d80c234802_29.action = .yes ∧ qualification check_39d80c234802_29 e = .yes :=
  review_iff check_39d80c234802_29 e
example : tests check_39d80c234802_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第三条（节选）　农村集体资产受法律保护，任何单位和个人不得侵害。
适用语境与禁止行为
-/
def check_59d375b99fa9_3 : Rule :=
  ⟨"农村集体资产受法律保护", "任何单位和个人", "", "侵害", .ban⟩
theorem rule_59d375b99fa9_3 (e : Evidence) :
    review check_59d375b99fa9_3 e = outcome check_59d375b99fa9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_59d375b99fa9_3.context = .yes ∧ e.party check_59d375b99fa9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59d375b99fa9_3.action = .yes ∧ qualification check_59d375b99fa9_3 e = .yes :=
  review_iff check_59d375b99fa9_3 e
example : tests check_59d375b99fa9_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第二十二条（节选）　用人单位规章制度和集体合同规定的劳动报酬、劳动条件等不得低于国家规定的标准。
适用语境与禁止行为
-/
def check_8878110c6bcf_22 : Rule :=
  ⟨"用人单位规章制度和集体合同规定的劳动报酬、劳动条件等", "用人单位规章制度和集体合同规定的劳动报酬、劳动条件等", "", "低于国家规定的标准", .ban⟩
theorem rule_8878110c6bcf_22 (e : Evidence) :
    review check_8878110c6bcf_22 e = outcome check_8878110c6bcf_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_8878110c6bcf_22.context = .yes ∧ e.party check_8878110c6bcf_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8878110c6bcf_22.action = .yes ∧ qualification check_8878110c6bcf_22 e = .yes :=
  review_iff check_8878110c6bcf_22 e
example : tests check_8878110c6bcf_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第三条（节选）　哲学社会科学工作应当坚持中国共产党的全面领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持为人民服务、为社会主义服务，坚持百花齐放、百家争鸣，坚持创造性转化、创新性发展，为加快构建中国特色哲学社会科学学科体系、学术体系、话语体系，建构中国自主的知识体系作出江苏贡献，为江苏现代化建设提供理论支撑和智力支持。
适用语境与履行义务
-/
def check_2d0a2d9c3018_3 : Rule :=
  ⟨"哲学社会科学工作", "哲学社会科学工作", "", "坚持中国共产党的全面领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持为人民服务、为社会主义服务，坚持百花齐放、百家争鸣，坚持创造性转化、创新性发展，为加快构建中国特色哲学社会科学学科体系、学术体系、话语体系，建构中国自主的知识体系作出江苏贡献，为江苏现代化建设提供理论支撑和智力支持", .duty⟩
theorem rule_2d0a2d9c3018_3 (e : Evidence) :
    review check_2d0a2d9c3018_3 e = outcome check_2d0a2d9c3018_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d0a2d9c3018_3.context = .yes ∧ e.party check_2d0a2d9c3018_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d0a2d9c3018_3.action = .yes ∧ qualification check_2d0a2d9c3018_3 e = .yes :=
  review_iff check_2d0a2d9c3018_3 e
example : tests check_2d0a2d9c3018_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第七十条（节选）　贮存点贮存时间和数量应当按照国家和省有关规定执行。
适用语境与履行义务
-/
def check_b3896a6eb331_70 : Rule :=
  ⟨"贮存点贮存时间和数量", "贮存点贮存时间和数量", "", "按照国家和省有关规定执行", .duty⟩
theorem rule_b3896a6eb331_70 (e : Evidence) :
    review check_b3896a6eb331_70 e = outcome check_b3896a6eb331_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3896a6eb331_70.context = .yes ∧ e.party check_b3896a6eb331_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3896a6eb331_70.action = .yes ∧ qualification check_b3896a6eb331_70 e = .yes :=
  review_iff check_b3896a6eb331_70 e
example : tests check_b3896a6eb331_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第六十五条（节选）　监督检查应当形成记录，供公众查询。
适用语境与履行义务
-/
def check_9ab3ca9b6267_65 : Rule :=
  ⟨"监督检查", "监督检查", "", "形成记录，供公众查询", .duty⟩
theorem rule_9ab3ca9b6267_65 (e : Evidence) :
    review check_9ab3ca9b6267_65 e = outcome check_9ab3ca9b6267_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ab3ca9b6267_65.context = .yes ∧ e.party check_9ab3ca9b6267_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ab3ca9b6267_65.action = .yes ∧ qualification check_9ab3ca9b6267_65 e = .yes :=
  review_iff check_9ab3ca9b6267_65 e
example : tests check_9ab3ca9b6267_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第二十三条（节选）　在山体资源特殊保护区以外的山地丘陵开山采石，应当按照矿产资源规划实行限制性开采。
适用语境与履行义务
-/
def check_e47db444bd04_23 : Rule :=
  ⟨"在山体资源特殊保护区以外的山地丘陵开山采石", "在山体资源特殊保护区以外的山地丘陵开山采石", "", "按照矿产资源规划实行限制性开采", .duty⟩
theorem rule_e47db444bd04_23 (e : Evidence) :
    review check_e47db444bd04_23 e = outcome check_e47db444bd04_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e47db444bd04_23.context = .yes ∧ e.party check_e47db444bd04_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e47db444bd04_23.action = .yes ∧ qualification check_e47db444bd04_23 e = .yes :=
  review_iff check_e47db444bd04_23 e
example : tests check_e47db444bd04_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第十条（节选）　设区的市、县（市、区）城市管理主管部门应当对市容环卫责任人履行市容环卫责任开展指导和监督检查。
适用语境与履行义务
-/
def check_1761c1f1f33c_10 : Rule :=
  ⟨"设区的市、县（市、区）城市管理主管部门", "设区的市、县（市、区）城市管理主管部门", "", "对市容环卫责任人履行市容环卫责任开展指导和监督检查", .duty⟩
theorem rule_1761c1f1f33c_10 (e : Evidence) :
    review check_1761c1f1f33c_10 e = outcome check_1761c1f1f33c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1761c1f1f33c_10.context = .yes ∧ e.party check_1761c1f1f33c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1761c1f1f33c_10.action = .yes ∧ qualification check_1761c1f1f33c_10 e = .yes :=
  review_iff check_1761c1f1f33c_10 e
example : tests check_1761c1f1f33c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第二十条（节选）　确需砍伐、移植的，必须经城市人民政府建设（园林）行政主管部门批准，并按照规定补植树木或者采取其他补救措施。
适用语境与履行义务
-/
def check_bb839f39828d_20 : Rule :=
  ⟨"确需砍伐、移植的", "确需砍伐、移植的", "", "经城市人民政府建设（园林）行政主管部门批准，并按照规定补植树木或者采取其他补救措施", .duty⟩
theorem rule_bb839f39828d_20 (e : Evidence) :
    review check_bb839f39828d_20 e = outcome check_bb839f39828d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb839f39828d_20.context = .yes ∧ e.party check_bb839f39828d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb839f39828d_20.action = .yes ∧ qualification check_bb839f39828d_20 e = .yes :=
  review_iff check_bb839f39828d_20 e
example : tests check_bb839f39828d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第四十四条（节选）　在用机动车经修理和调整或者采用控制技术后，向大气排放污染物仍不符合国家标准对在用车有关要求的，应当按照国家规定强制报废。
适用语境与履行义务
-/
def check_30fd59594ff7_44 : Rule :=
  ⟨"在用机动车经修理和调整或者采用控制技术后，向大气排放污染物仍不符合国家标准对在用车有关要求的", "在用机动车经修理和调整或者采用控制技术后，向大气排放污染物仍不符合国家标准对在用车有关要求的", "", "按照国家规定强制报废", .duty⟩
theorem rule_30fd59594ff7_44 (e : Evidence) :
    review check_30fd59594ff7_44 e = outcome check_30fd59594ff7_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_30fd59594ff7_44.context = .yes ∧ e.party check_30fd59594ff7_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30fd59594ff7_44.action = .yes ∧ qualification check_30fd59594ff7_44 e = .yes :=
  review_iff check_30fd59594ff7_44 e
example : tests check_30fd59594ff7_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第七十一条（节选）　企业事业单位和其他生产经营者、公民应当配合政府及其有关部门采取的重污染天气应对措施。
适用语境与履行义务
-/
def check_30fd59594ff7_71 : Rule :=
  ⟨"企业事业单位和其他生产经营者、公民", "企业事业单位和其他生产经营者、公民", "", "配合政府及其有关部门采取的重污染天气应对措施", .duty⟩
theorem rule_30fd59594ff7_71 (e : Evidence) :
    review check_30fd59594ff7_71 e = outcome check_30fd59594ff7_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_30fd59594ff7_71.context = .yes ∧ e.party check_30fd59594ff7_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30fd59594ff7_71.action = .yes ∧ qualification check_30fd59594ff7_71 e = .yes :=
  review_iff check_30fd59594ff7_71 e
example : tests check_30fd59594ff7_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第四十一条（节选）　太湖流域的港口、码头、船闸应当设置污水污物收集设施和粪便存贮装置。
适用语境与履行义务
-/
def check_f5c26ac4078e_41 : Rule :=
  ⟨"太湖流域的港口、码头、船闸", "太湖流域的港口、码头、船闸", "", "设置污水污物收集设施和粪便存贮装置", .duty⟩
theorem rule_f5c26ac4078e_41 (e : Evidence) :
    review check_f5c26ac4078e_41 e = outcome check_f5c26ac4078e_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5c26ac4078e_41.context = .yes ∧ e.party check_f5c26ac4078e_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5c26ac4078e_41.action = .yes ∧ qualification check_f5c26ac4078e_41 e = .yes :=
  review_iff check_f5c26ac4078e_41 e
example : tests check_f5c26ac4078e_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第三十八条（节选）　休息期间的工资不得低于当地最低工资标准的百分之八十。
适用语境与禁止行为
-/
def check_d09616cdb5f5_38 : Rule :=
  ⟨"休息期间的工资", "休息期间的工资", "", "低于当地最低工资标准的百分之八十", .ban⟩
theorem rule_d09616cdb5f5_38 (e : Evidence) :
    review check_d09616cdb5f5_38 e = outcome check_d09616cdb5f5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d09616cdb5f5_38.context = .yes ∧ e.party check_d09616cdb5f5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d09616cdb5f5_38.action = .yes ∧ qualification check_d09616cdb5f5_38 e = .yes :=
  review_iff check_d09616cdb5f5_38 e
example : tests check_d09616cdb5f5_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险，提升本质安全水平。
适用语境与履行义务
-/
def check_003a0d56f5bc_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险，提升本质安全水平", .duty⟩
theorem rule_003a0d56f5bc_3 (e : Evidence) :
    review check_003a0d56f5bc_3 e = outcome check_003a0d56f5bc_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_003a0d56f5bc_3.context = .yes ∧ e.party check_003a0d56f5bc_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_003a0d56f5bc_3.action = .yes ∧ qualification check_003a0d56f5bc_3 e = .yes :=
  review_iff check_003a0d56f5bc_3 e
example : tests check_003a0d56f5bc_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第十九条（节选）　安全总监或者其他专职安全生产分管负责人应当具有工程师以上相关专业的技术职称或者取得相关专业的注册安全工程师资格，熟悉安全生产法律、法规、标准和规范。
适用语境与履行义务
-/
def check_003a0d56f5bc_19 : Rule :=
  ⟨"安全总监或者其他专职安全生产分管负责人", "安全总监或者其他专职安全生产分管负责人", "", "具有工程师以上相关专业的技术职称或者取得相关专业的注册安全工程师资格，熟悉安全生产法律、法规、标准和规范", .duty⟩
theorem rule_003a0d56f5bc_19 (e : Evidence) :
    review check_003a0d56f5bc_19 e = outcome check_003a0d56f5bc_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_003a0d56f5bc_19.context = .yes ∧ e.party check_003a0d56f5bc_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_003a0d56f5bc_19.action = .yes ∧ qualification check_003a0d56f5bc_19 e = .yes :=
  review_iff check_003a0d56f5bc_19 e
example : tests check_003a0d56f5bc_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第三十三条（节选）　信教公民的集体宗教活动应当按照国家有关规定举行。
适用语境与履行义务
-/
def check_35d9f85b351c_33 : Rule :=
  ⟨"信教公民的集体宗教活动", "信教公民的集体宗教活动", "", "按照国家有关规定举行", .duty⟩
theorem rule_35d9f85b351c_33 (e : Evidence) :
    review check_35d9f85b351c_33 e = outcome check_35d9f85b351c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_35d9f85b351c_33.context = .yes ∧ e.party check_35d9f85b351c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35d9f85b351c_33.action = .yes ∧ qualification check_35d9f85b351c_33 e = .yes :=
  review_iff check_35d9f85b351c_33 e
example : tests check_35d9f85b351c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第十一条（节选）　重要通信企业应当加强地下通信设施建设，增强抗毁和保障能力。
适用语境与履行义务
-/
def check_51d89eaec1fd_11 : Rule :=
  ⟨"重要通信企业", "重要通信企业", "", "加强地下通信设施建设，增强抗毁和保障能力", .duty⟩
theorem rule_51d89eaec1fd_11 (e : Evidence) :
    review check_51d89eaec1fd_11 e = outcome check_51d89eaec1fd_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_51d89eaec1fd_11.context = .yes ∧ e.party check_51d89eaec1fd_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51d89eaec1fd_11.action = .yes ∧ qualification check_51d89eaec1fd_11 e = .yes :=
  review_iff check_51d89eaec1fd_11 e
example : tests check_51d89eaec1fd_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第二十三条（节选）　城市人民政府应当组织制定城市居民疏散掩蔽方案，明确疏散掩蔽的人员、集结地点、行动路线、场所，适时组织疏散掩蔽演练。
适用语境与履行义务
-/
def check_51d89eaec1fd_23 : Rule :=
  ⟨"城市人民政府", "城市人民政府", "", "组织制定城市居民疏散掩蔽方案，明确疏散掩蔽的人员、集结地点、行动路线、场所，适时组织疏散掩蔽演练", .duty⟩
theorem rule_51d89eaec1fd_23 (e : Evidence) :
    review check_51d89eaec1fd_23 e = outcome check_51d89eaec1fd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_51d89eaec1fd_23.context = .yes ∧ e.party check_51d89eaec1fd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51d89eaec1fd_23.action = .yes ∧ qualification check_51d89eaec1fd_23 e = .yes :=
  review_iff check_51d89eaec1fd_23 e
example : tests check_51d89eaec1fd_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第三条（节选）　地方各级人民代表大会代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，践行全过程人民民主，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，以坚持好、完善好、运行好人民代表大会制度为己任，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量。
适用语境与履行义务
-/
def check_082aca1a2496_3 : Rule :=
  ⟨"地方各级人民代表大会代表", "地方各级人民代表大会代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以人民为中心，践行全过程人民民主，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，以坚持好、完善好、运行好人民代表大会制度为己任，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量", .duty⟩
theorem rule_082aca1a2496_3 (e : Evidence) :
    review check_082aca1a2496_3 e = outcome check_082aca1a2496_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_082aca1a2496_3.context = .yes ∧ e.party check_082aca1a2496_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_082aca1a2496_3.action = .yes ∧ qualification check_082aca1a2496_3 e = .yes :=
  review_iff check_082aca1a2496_3 e
example : tests check_082aca1a2496_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第八条（节选）　经营者不得利用广告或者其他方法，对自己的商品信誉或者商品的价格、质量、性能、用途、规格、等级、制作成分及其含量、制造方法、制造日期、有效期限、产地、生产者、专利、认证、获奖等情况作引人误解的虚假宣传。
适用语境与禁止行为
-/
def check_25d9b6c42f86_8 : Rule :=
  ⟨"经营者", "经营者", "", "利用广告或者其他方法，对自己的商品信誉或者商品的价格、质量、性能、用途、规格、等级、制作成分及其含量、制造方法、制造日期、有效期限、产地、生产者、专利、认证、获奖等情况作引人误解的虚假宣传", .ban⟩
theorem rule_25d9b6c42f86_8 (e : Evidence) :
    review check_25d9b6c42f86_8 e = outcome check_25d9b6c42f86_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_25d9b6c42f86_8.context = .yes ∧ e.party check_25d9b6c42f86_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25d9b6c42f86_8.action = .yes ∧ qualification check_25d9b6c42f86_8 e = .yes :=
  review_iff check_25d9b6c42f86_8 e
example : tests check_25d9b6c42f86_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第二十五条（节选）　在行政区域交界的地区，有关地方人民政府以及村民委员会应当建立护林联防组织，负责联防区的护林工作。
适用语境与履行义务
-/
def check_00d744c7fbe9_25 : Rule :=
  ⟨"在行政区域交界的地区", "有关地方人民政府以及村民委员会", "", "建立护林联防组织，负责联防区的护林工作", .duty⟩
theorem rule_00d744c7fbe9_25 (e : Evidence) :
    review check_00d744c7fbe9_25 e = outcome check_00d744c7fbe9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d744c7fbe9_25.context = .yes ∧ e.party check_00d744c7fbe9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d744c7fbe9_25.action = .yes ∧ qualification check_00d744c7fbe9_25 e = .yes :=
  review_iff check_00d744c7fbe9_25 e
example : tests check_00d744c7fbe9_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第十二条（节选）　父母或者其他监护人应当引导、陪伴未成年人参加有益身心健康的活动，预防和制止未成年人沉迷网络、吸烟、酗酒、赌博、打架斗殴、校园欺凌等行为。
适用语境与履行义务
-/
def check_fe8beeab724c_12 : Rule :=
  ⟨"父母或者其他监护人", "父母或者其他监护人", "", "引导、陪伴未成年人参加有益身心健康的活动，预防和制止未成年人沉迷网络、吸烟、酗酒、赌博、打架斗殴、校园欺凌等行为", .duty⟩
theorem rule_fe8beeab724c_12 (e : Evidence) :
    review check_fe8beeab724c_12 e = outcome check_fe8beeab724c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8beeab724c_12.context = .yes ∧ e.party check_fe8beeab724c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8beeab724c_12.action = .yes ∧ qualification check_fe8beeab724c_12 e = .yes :=
  review_iff check_fe8beeab724c_12 e
example : tests check_fe8beeab724c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第二十六条（节选）　新闻媒体应当宣传与工会劳动法律监督相关的法律法规及其实施情况，加强对违反劳动法律法规、侵犯劳动者合法权益行为的舆论监督。
适用语境与履行义务
-/
def check_9ceba6c05c3d_26 : Rule :=
  ⟨"新闻媒体", "新闻媒体", "", "宣传与工会劳动法律监督相关的法律法规及其实施情况，加强对违反劳动法律法规、侵犯劳动者合法权益行为的舆论监督", .duty⟩
theorem rule_9ceba6c05c3d_26 (e : Evidence) :
    review check_9ceba6c05c3d_26 e = outcome check_9ceba6c05c3d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ceba6c05c3d_26.context = .yes ∧ e.party check_9ceba6c05c3d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ceba6c05c3d_26.action = .yes ∧ qualification check_9ceba6c05c3d_26 e = .yes :=
  review_iff check_9ceba6c05c3d_26 e
example : tests check_9ceba6c05c3d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第三十三条（节选）　劳动者依法被取保候审、判处管制、适用缓刑或者被假释、监外执行期间，劳动合同未解除且劳动者继续在原单位正常劳动的，用人单位应当按照劳动合同的约定以及本单位的规章制度支付其工资。
适用语境与履行义务
-/
def check_3a48a7636af6_33 : Rule :=
  ⟨"劳动者依法被取保候审、判处管制、适用缓刑或者被假释、监外执行期间，劳动合同未解除且劳动者继续在原单位正常劳动的", "用人单位", "", "按照劳动合同的约定以及本单位的规章制度支付其工资", .duty⟩
theorem rule_3a48a7636af6_33 (e : Evidence) :
    review check_3a48a7636af6_33 e = outcome check_3a48a7636af6_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a48a7636af6_33.context = .yes ∧ e.party check_3a48a7636af6_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a48a7636af6_33.action = .yes ∧ qualification check_3a48a7636af6_33 e = .yes :=
  review_iff check_3a48a7636af6_33 e
example : tests check_3a48a7636af6_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第二十七条（节选）　互联网信息服务提供者和电信业务经营者通过监测或者接受投诉等途径，发现利用其信息传输、发布平台违法发布、发送广告，或者发布、发送违法广告的，应当采取删除、屏蔽、断开链接、停止传输等措施予以制止。
适用语境与履行义务
-/
def check_48cf6f57df5d_27 : Rule :=
  ⟨"互联网信息服务提供者和电信业务经营者通过监测或者接受投诉等途径，发现利用其信息传输、发布平台违法发布、发送广告，或者发布、发送违法广告的", "互联网信息服务提供者和电信业务经营者通过监测或者接受投诉等途径，发现利用其信息传输、发布平台违法发布、发送广告，或者发布、发送违法广告的", "", "采取删除、屏蔽、断开链接、停止传输等措施予以制止", .duty⟩
theorem rule_48cf6f57df5d_27 (e : Evidence) :
    review check_48cf6f57df5d_27 e = outcome check_48cf6f57df5d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_48cf6f57df5d_27.context = .yes ∧ e.party check_48cf6f57df5d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48cf6f57df5d_27.action = .yes ∧ qualification check_48cf6f57df5d_27 e = .yes :=
  review_iff check_48cf6f57df5d_27 e
example : tests check_48cf6f57df5d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第三十一条（节选）　有条件的地方可以依法设立志愿服务基金会，为志愿服务事业发展提供支持与保障。
适用语境与选择办理
-/
def check_1baaeea07f40_31 : Rule :=
  ⟨"有条件的地方", "有条件的地方", "", "依法设立志愿服务基金会，为志愿服务事业发展提供支持与保障", .choice⟩
theorem rule_1baaeea07f40_31 (e : Evidence) :
    review check_1baaeea07f40_31 e = outcome check_1baaeea07f40_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_1baaeea07f40_31.context = .yes ∧ e.party check_1baaeea07f40_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1baaeea07f40_31.action = .yes ∧ qualification check_1baaeea07f40_31 e = .yes :=
  review_iff check_1baaeea07f40_31 e
example : tests check_1baaeea07f40_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第二十一条（节选）　公共资源交易平台建立的公共资源交易电子服务系统应当开放对接各类主体依法建设的电子招标投标交易系统。
适用语境与履行义务
-/
def check_1f012bf1d8d5_21 : Rule :=
  ⟨"公共资源交易平台建立的公共资源交易电子服务系统", "公共资源交易平台建立的公共资源交易电子服务系统", "", "开放对接各类主体依法建设的电子招标投标交易系统", .duty⟩
theorem rule_1f012bf1d8d5_21 (e : Evidence) :
    review check_1f012bf1d8d5_21 e = outcome check_1f012bf1d8d5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f012bf1d8d5_21.context = .yes ∧ e.party check_1f012bf1d8d5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f012bf1d8d5_21.action = .yes ∧ qualification check_1f012bf1d8d5_21 e = .yes :=
  review_iff check_1f012bf1d8d5_21 e
example : tests check_1f012bf1d8d5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第七条（节选）　社会保障卡合作金融机构应当根据合作协议，配合人力资源社会保障部门做好相关工作。
适用语境与履行义务
-/
def check_a0f37e75dc86_7 : Rule :=
  ⟨"社会保障卡合作金融机构", "社会保障卡合作金融机构", "", "根据合作协议，配合人力资源社会保障部门做好相关工作", .duty⟩
theorem rule_a0f37e75dc86_7 (e : Evidence) :
    review check_a0f37e75dc86_7 e = outcome check_a0f37e75dc86_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f37e75dc86_7.context = .yes ∧ e.party check_a0f37e75dc86_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f37e75dc86_7.action = .yes ∧ qualification check_a0f37e75dc86_7 e = .yes :=
  review_iff check_a0f37e75dc86_7 e
example : tests check_a0f37e75dc86_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第十条（节选）　父母或者其他监护人应当关心未成年人的学习、生活和交往情况，关注未成年人不同年龄阶段的生理、心理变化和思想道德状况，传授家庭生活、社会生活的知识和技能，教育未成年人养成良好的行为习惯和道德品质，引导未成年人参与家庭劳动、社会公益活动等有益身心健康的活动。
适用语境与履行义务
-/
def check_46d6ebc11c89_10 : Rule :=
  ⟨"父母或者其他监护人", "父母或者其他监护人", "", "关心未成年人的学习、生活和交往情况，关注未成年人不同年龄阶段的生理、心理变化和思想道德状况，传授家庭生活、社会生活的知识和技能，教育未成年人养成良好的行为习惯和道德品质，引导未成年人参与家庭劳动、社会公益活动等有益身心健康的活动", .duty⟩
theorem rule_46d6ebc11c89_10 (e : Evidence) :
    review check_46d6ebc11c89_10 e = outcome check_46d6ebc11c89_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_46d6ebc11c89_10.context = .yes ∧ e.party check_46d6ebc11c89_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46d6ebc11c89_10.action = .yes ∧ qualification check_46d6ebc11c89_10 e = .yes :=
  review_iff check_46d6ebc11c89_10 e
example : tests check_46d6ebc11c89_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第四十七条（节选）　对有严重不良行为的未成年人，应当有针对性地采取教育和保护措施。
适用语境与履行义务
-/
def check_46d6ebc11c89_47 : Rule :=
  ⟨"对有严重不良行为的未成年人", "对有严重不良行为的未成年人", "", "有针对性地采取教育和保护措施", .duty⟩
theorem rule_46d6ebc11c89_47 (e : Evidence) :
    review check_46d6ebc11c89_47 e = outcome check_46d6ebc11c89_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_46d6ebc11c89_47.context = .yes ∧ e.party check_46d6ebc11c89_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46d6ebc11c89_47.action = .yes ∧ qualification check_46d6ebc11c89_47 e = .yes :=
  review_iff check_46d6ebc11c89_47 e
example : tests check_46d6ebc11c89_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第三十六条（节选）　生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地等对在用机动车的排气污染控制装置使用情况进行检查，对大气污染物排放状况、排放控制系统运行情况进行监督抽测。
适用语境与选择办理
-/
def check_8efdf5b0b9d4_36 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "", "在机动车集中停放地、维修地和重型汽车使用地等对在用机动车的排气污染控制装置使用情况进行检查，对大气污染物排放状况、排放控制系统运行情况进行监督抽测", .choice⟩
theorem rule_8efdf5b0b9d4_36 (e : Evidence) :
    review check_8efdf5b0b9d4_36 e = outcome check_8efdf5b0b9d4_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_8efdf5b0b9d4_36.context = .yes ∧ e.party check_8efdf5b0b9d4_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8efdf5b0b9d4_36.action = .yes ∧ qualification check_8efdf5b0b9d4_36 e = .yes :=
  review_iff check_8efdf5b0b9d4_36 e
example : tests check_8efdf5b0b9d4_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第十七条（节选）　机关、团体、企业事业单位和其他组织应当按照国家有关规定，定期向有关的国家档案馆移交档案。
适用语境与履行义务
-/
def check_65364a9ef3d4_17 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "机关、团体、企业事业单位和其他组织", "", "按照国家有关规定，定期向有关的国家档案馆移交档案", .duty⟩
theorem rule_65364a9ef3d4_17 (e : Evidence) :
    review check_65364a9ef3d4_17 e = outcome check_65364a9ef3d4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_65364a9ef3d4_17.context = .yes ∧ e.party check_65364a9ef3d4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65364a9ef3d4_17.action = .yes ∧ qualification check_65364a9ef3d4_17 e = .yes :=
  review_iff check_65364a9ef3d4_17 e
example : tests check_65364a9ef3d4_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第二十条（节选）　特殊载体档案应当采取特殊保护措施。
适用语境与履行义务
-/
def check_65364a9ef3d4_20 : Rule :=
  ⟨"特殊载体档案", "特殊载体档案", "", "采取特殊保护措施", .duty⟩
theorem rule_65364a9ef3d4_20 (e : Evidence) :
    review check_65364a9ef3d4_20 e = outcome check_65364a9ef3d4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_65364a9ef3d4_20.context = .yes ∧ e.party check_65364a9ef3d4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65364a9ef3d4_20.action = .yes ∧ qualification check_65364a9ef3d4_20 e = .yes :=
  review_iff check_65364a9ef3d4_20 e
example : tests check_65364a9ef3d4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第四十三条（节选）　接到通报的部门应当采取有效措施及时消除对空防、地面安全的影响。
适用语境与履行义务
-/
def check_7995fee0d640_43 : Rule :=
  ⟨"接到通报的部门", "接到通报的部门", "", "采取有效措施及时消除对空防、地面安全的影响", .duty⟩
theorem rule_7995fee0d640_43 (e : Evidence) :
    review check_7995fee0d640_43 e = outcome check_7995fee0d640_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_7995fee0d640_43.context = .yes ∧ e.party check_7995fee0d640_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7995fee0d640_43.action = .yes ∧ qualification check_7995fee0d640_43 e = .yes :=
  review_iff check_7995fee0d640_43 e
example : tests check_7995fee0d640_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第二十九条（节选）　防雷装置应当与主体工程同时设计、同时施工、同时投入使用。
适用语境与履行义务
-/
def check_4eaed6f18972_29 : Rule :=
  ⟨"防雷装置", "防雷装置", "", "与主体工程同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_4eaed6f18972_29 (e : Evidence) :
    review check_4eaed6f18972_29 e = outcome check_4eaed6f18972_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_4eaed6f18972_29.context = .yes ∧ e.party check_4eaed6f18972_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4eaed6f18972_29.action = .yes ∧ qualification check_4eaed6f18972_29 e = .yes :=
  review_iff check_4eaed6f18972_29 e
example : tests check_4eaed6f18972_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第十四条（节选）　省、市、县、乡边界水利工程的管理，应严格按照国家和上级人民政府的有关规定或双方的协议执行，任何一方不得自行其是，损害另一方的利益。
适用语境与禁止行为
-/
def check_09d692cefa33_14 : Rule :=
  ⟨"省、市、县、乡边界水利工程的管理，应严格按照国家和上级人民政府的有关规定或双方的协议执行", "任何一方", "", "自行其是，损害另一方的利益", .ban⟩
theorem rule_09d692cefa33_14 (e : Evidence) :
    review check_09d692cefa33_14 e = outcome check_09d692cefa33_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_09d692cefa33_14.context = .yes ∧ e.party check_09d692cefa33_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09d692cefa33_14.action = .yes ∧ qualification check_09d692cefa33_14 e = .yes :=
  review_iff check_09d692cefa33_14 e
example : tests check_09d692cefa33_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第二条（节选）　在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动，应当遵守本条例。
适用语境与履行义务
-/
def check_ea3356327426_2 : Rule :=
  ⟨"在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动", "在本省行政区域内从事水文站网规划与建设，水文监测与预报，水资源调查评价，水文监测资料汇交、保管与使用，水文设施与水文监测环境的保护等活动", "", "遵守本条例", .duty⟩
theorem rule_ea3356327426_2 (e : Evidence) :
    review check_ea3356327426_2 e = outcome check_ea3356327426_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea3356327426_2.context = .yes ∧ e.party check_ea3356327426_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea3356327426_2.action = .yes ∧ qualification check_ea3356327426_2 e = .yes :=
  review_iff check_ea3356327426_2 e
example : tests check_ea3356327426_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第七条（节选）　直接或者间接向水体排放水污染物的企业事业单位和其他生产经营者（以下称排污单位）应当承担水污染防治主体责任，健全水污染防治管理制度，依法公开治理信息，实施清洁生产，节约利用水资源，采取有效措施防止、减少水环境污染和生态破坏。
适用语境与履行义务
-/
def check_68c7c935e7ba_7 : Rule :=
  ⟨"直接或者间接向水体排放水污染物的企业事业单位和其他生产经营者（以下称排污单位）", "直接或者间接向水体排放水污染物的企业事业单位和其他生产经营者（以下称排污单位）", "", "承担水污染防治主体责任，健全水污染防治管理制度，依法公开治理信息，实施清洁生产，节约利用水资源，采取有效措施防止、减少水环境污染和生态破坏", .duty⟩
theorem rule_68c7c935e7ba_7 (e : Evidence) :
    review check_68c7c935e7ba_7 e = outcome check_68c7c935e7ba_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_68c7c935e7ba_7.context = .yes ∧ e.party check_68c7c935e7ba_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_68c7c935e7ba_7.action = .yes ∧ qualification check_68c7c935e7ba_7 e = .yes :=
  review_iff check_68c7c935e7ba_7 e
example : tests check_68c7c935e7ba_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第二十二条（节选）　法律援助经济困难标准按照当地最低工资标准执行，有条件的地方可以根据本地区经济社会发展水平和法律援助需求适当放宽。
适用语境与选择办理
-/
def check_32614bfcebe5_22 : Rule :=
  ⟨"法律援助经济困难标准按照当地最低工资标准执行", "有条件的地方", "", "根据本地区经济社会发展水平和法律援助需求适当放宽", .choice⟩
theorem rule_32614bfcebe5_22 (e : Evidence) :
    review check_32614bfcebe5_22 e = outcome check_32614bfcebe5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_32614bfcebe5_22.context = .yes ∧ e.party check_32614bfcebe5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32614bfcebe5_22.action = .yes ∧ qualification check_32614bfcebe5_22 e = .yes :=
  review_iff check_32614bfcebe5_22 e
example : tests check_32614bfcebe5_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第五十四条（节选）　对洪泽湖保护工作不力、问题突出、督查检查发现问题整治不力、群众反映集中的地区，省人民政府有关部门可以约谈相关设区的市、县（区）人民政府及其有关部门主要负责人，要求其采取措施及时整改。
适用语境与选择办理
-/
def check_5e510dac9013_54 : Rule :=
  ⟨"对洪泽湖保护工作不力、问题突出、督查检查发现问题整治不力、群众反映集中的地区", "省人民政府有关部门", "", "约谈相关设区的市、县（区）人民政府及其有关部门主要负责人，要求其采取措施及时整改", .choice⟩
theorem rule_5e510dac9013_54 (e : Evidence) :
    review check_5e510dac9013_54 e = outcome check_5e510dac9013_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_5e510dac9013_54.context = .yes ∧ e.party check_5e510dac9013_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5e510dac9013_54.action = .yes ∧ qualification check_5e510dac9013_54 e = .yes :=
  review_iff check_5e510dac9013_54 e
example : tests check_5e510dac9013_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第二十条（节选）　不改变海域自然属性，使用面积在七百公顷以下的贝类护养用海和使用面积在四百公顷以下的其他渔业养殖用海，海域使用申请人应当填报海域使用论证报告表。
适用语境与履行义务
-/
def check_4a1e892b9c1c_20 : Rule :=
  ⟨"不改变海域自然属性，使用面积在七百公顷以下的贝类护养用海和使用面积在四百公顷以下的其他渔业养殖用海", "海域使用申请人", "", "填报海域使用论证报告表", .duty⟩
theorem rule_4a1e892b9c1c_20 (e : Evidence) :
    review check_4a1e892b9c1c_20 e = outcome check_4a1e892b9c1c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a1e892b9c1c_20.context = .yes ∧ e.party check_4a1e892b9c1c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a1e892b9c1c_20.action = .yes ∧ qualification check_4a1e892b9c1c_20 e = .yes :=
  review_iff check_4a1e892b9c1c_20 e
example : tests check_4a1e892b9c1c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第九条（节选）　省及设区的市自然资源、生态环境主管部门应当会同有关部门，定期组织对本级人民政府管理海域内的近海和重点海域进行海洋资源与环境的调查。
适用语境与履行义务
-/
def check_aed9ba28e3b9_9 : Rule :=
  ⟨"省及设区的市自然资源、生态环境主管部门", "省及设区的市自然资源、生态环境主管部门", "", "会同有关部门，定期组织对本级人民政府管理海域内的近海和重点海域进行海洋资源与环境的调查", .duty⟩
theorem rule_aed9ba28e3b9_9 (e : Evidence) :
    review check_aed9ba28e3b9_9 e = outcome check_aed9ba28e3b9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_aed9ba28e3b9_9.context = .yes ∧ e.party check_aed9ba28e3b9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aed9ba28e3b9_9.action = .yes ∧ qualification check_aed9ba28e3b9_9 e = .yes :=
  review_iff check_aed9ba28e3b9_9 e
example : tests check_aed9ba28e3b9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第二条（节选）　经营者为消费者提供其生产、销售的商品或者提供服务，应当遵守本条例。
适用语境与履行义务
-/
def check_5105daa0642a_2 : Rule :=
  ⟨"经营者为消费者提供其生产、销售的商品或者提供服务", "经营者为消费者提供其生产、销售的商品或者提供服务", "", "遵守本条例", .duty⟩
theorem rule_5105daa0642a_2 (e : Evidence) :
    review check_5105daa0642a_2 e = outcome check_5105daa0642a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_5105daa0642a_2.context = .yes ∧ e.party check_5105daa0642a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5105daa0642a_2.action = .yes ∧ qualification check_5105daa0642a_2 e = .yes :=
  review_iff check_5105daa0642a_2 e
example : tests check_5105daa0642a_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第十五条（节选）　在省级以上湿地类型自然保护区或者省级以上湿地公园范围内的湿地，应当列入省级重要湿地名录。
适用语境与履行义务
-/
def check_76bd6ac33b75_15 : Rule :=
  ⟨"在省级以上湿地类型自然保护区或者省级以上湿地公园范围内的湿地", "在省级以上湿地类型自然保护区或者省级以上湿地公园范围内的湿地", "", "列入省级重要湿地名录", .duty⟩
theorem rule_76bd6ac33b75_15 (e : Evidence) :
    review check_76bd6ac33b75_15 e = outcome check_76bd6ac33b75_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_76bd6ac33b75_15.context = .yes ∧ e.party check_76bd6ac33b75_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76bd6ac33b75_15.action = .yes ∧ qualification check_76bd6ac33b75_15 e = .yes :=
  review_iff check_76bd6ac33b75_15 e
example : tests check_76bd6ac33b75_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第六十条（节选）　单体物业或者规模较小的物业，经业主或者业主大会决定，在物业所在地的街道办事处（乡镇人民政府）的监督指导下，业主可以对物业实施自行管理。
适用语境与选择办理
-/
def check_4ba1afce5484_60 : Rule :=
  ⟨"单体物业或者规模较小的物业，经业主或者业主大会决定，在物业所在地的街道办事处（乡镇人民政府）的监督指导下", "业主", "", "对物业实施自行管理", .choice⟩
theorem rule_4ba1afce5484_60 (e : Evidence) :
    review check_4ba1afce5484_60 e = outcome check_4ba1afce5484_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ba1afce5484_60.context = .yes ∧ e.party check_4ba1afce5484_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ba1afce5484_60.action = .yes ∧ qualification check_4ba1afce5484_60 e = .yes :=
  review_iff check_4ba1afce5484_60 e
example : tests check_4ba1afce5484_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第八十条（节选）　对配套设施不齐全、环境较差的旧住宅小区，设区的市、县（市、区）人民政府应当采取措施进行改造整治，并将改造整治规划和年度计划向社会公布。
适用语境与履行义务
-/
def check_4ba1afce5484_80 : Rule :=
  ⟨"对配套设施不齐全、环境较差的旧住宅小区", "设区的市、县（市、区）人民政府", "", "采取措施进行改造整治，并将改造整治规划和年度计划向社会公布", .duty⟩
theorem rule_4ba1afce5484_80 (e : Evidence) :
    review check_4ba1afce5484_80 e = outcome check_4ba1afce5484_80.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ba1afce5484_80.context = .yes ∧ e.party check_4ba1afce5484_80.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ba1afce5484_80.action = .yes ∧ qualification check_4ba1afce5484_80 e = .yes :=
  review_iff check_4ba1afce5484_80 e
example : tests check_4ba1afce5484_80 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第九条（节选）　设区的市、县（市、区）人民政府根据需要组织志愿献血者预备队，建立流动血库，公民可以自愿报名参加。
限定方式与选择办理
-/
def check_1d40a7474914_9 : Rule :=
  ⟨"设区的市、县（市、区）人民政府根据需要组织志愿献血者预备队，建立流动血库", "公民", "自愿", "报名参加", .choice⟩
theorem rule_1d40a7474914_9 (e : Evidence) :
    review check_1d40a7474914_9 e = outcome check_1d40a7474914_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d40a7474914_9.context = .yes ∧ e.party check_1d40a7474914_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d40a7474914_9.action = .yes ∧ qualification check_1d40a7474914_9 e = .yes :=
  review_iff check_1d40a7474914_9 e
example : tests check_1d40a7474914_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第二十一条（节选）　污染物排放自动监测设备的自动监测数据，由生态环境主管部门按照国家生态环境标准、技术规范依法审核后，可以作为监管执法的事实依据。
适用语境与选择办理
-/
def check_494db03361b4_21 : Rule :=
  ⟨"污染物排放自动监测设备的自动监测数据，由生态环境主管部门按照国家生态环境标准、技术规范依法审核后", "污染物排放自动监测设备的自动监测数据，由生态环境主管部门按照国家生态环境标准、技术规范依法审核后", "", "作为监管执法的事实依据", .choice⟩
theorem rule_494db03361b4_21 (e : Evidence) :
    review check_494db03361b4_21 e = outcome check_494db03361b4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_494db03361b4_21.context = .yes ∧ e.party check_494db03361b4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_494db03361b4_21.action = .yes ∧ qualification check_494db03361b4_21 e = .yes :=
  review_iff check_494db03361b4_21 e
example : tests check_494db03361b4_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第十七条（节选）　设区的市可以根据本地区实际，制定现制现售饮用水管理具体办法。
适用语境与选择办理
-/
def check_9ee561c83228_17 : Rule :=
  ⟨"设区的市", "设区的市", "", "根据本地区实际，制定现制现售饮用水管理具体办法", .choice⟩
theorem rule_9ee561c83228_17 (e : Evidence) :
    review check_9ee561c83228_17 e = outcome check_9ee561c83228_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ee561c83228_17.context = .yes ∧ e.party check_9ee561c83228_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ee561c83228_17.action = .yes ∧ qualification check_9ee561c83228_17 e = .yes :=
  review_iff check_9ee561c83228_17 e
example : tests check_9ee561c83228_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第三十八条（节选）　社区矫正机构应当加强与有关部门的协作配合，及时推动解决社区矫正工作中存在的困难和问题。
适用语境与履行义务
-/
def check_a6691669b07e_38 : Rule :=
  ⟨"社区矫正机构", "社区矫正机构", "", "加强与有关部门的协作配合，及时推动解决社区矫正工作中存在的困难和问题", .duty⟩
theorem rule_a6691669b07e_38 (e : Evidence) :
    review check_a6691669b07e_38 e = outcome check_a6691669b07e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6691669b07e_38.context = .yes ∧ e.party check_a6691669b07e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6691669b07e_38.action = .yes ∧ qualification check_a6691669b07e_38 e = .yes :=
  review_iff check_a6691669b07e_38 e
example : tests check_a6691669b07e_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第十三条（节选）　赡养人应当在经济上供养老年人，保证老年人享受不低于其他家庭成员的生活水平。
适用语境与履行义务
-/
def check_a0eebf2a4b94_13 : Rule :=
  ⟨"赡养人", "赡养人", "", "在经济上供养老年人，保证老年人享受不低于其他家庭成员的生活水平", .duty⟩
theorem rule_a0eebf2a4b94_13 (e : Evidence) :
    review check_a0eebf2a4b94_13 e = outcome check_a0eebf2a4b94_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0eebf2a4b94_13.context = .yes ∧ e.party check_a0eebf2a4b94_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0eebf2a4b94_13.action = .yes ∧ qualification check_a0eebf2a4b94_13 e = .yes :=
  review_iff check_a0eebf2a4b94_13 e
example : tests check_a0eebf2a4b94_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第三十一条（节选）　船舶应当设置污水、垃圾存贮装置、集油或者油水分离装置以及国家规定的防污设备和器材，并持有合法有效的防治水域环境污染的证书与文书。
适用语境与履行义务
-/
def check_0da37261e464_31 : Rule :=
  ⟨"船舶", "船舶", "", "设置污水、垃圾存贮装置、集油或者油水分离装置以及国家规定的防污设备和器材，并持有合法有效的防治水域环境污染的证书与文书", .duty⟩
theorem rule_0da37261e464_31 (e : Evidence) :
    review check_0da37261e464_31 e = outcome check_0da37261e464_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0da37261e464_31.context = .yes ∧ e.party check_0da37261e464_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0da37261e464_31.action = .yes ∧ qualification check_0da37261e464_31 e = .yes :=
  review_iff check_0da37261e464_31 e
example : tests check_0da37261e464_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第六十三条（节选）　深度调查报告应当报同级人民政府。
适用语境与履行义务
-/
def check_ea992f929534_63 : Rule :=
  ⟨"深度调查报告", "深度调查报告", "", "报同级人民政府", .duty⟩
theorem rule_ea992f929534_63 (e : Evidence) :
    review check_ea992f929534_63 e = outcome check_ea992f929534_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea992f929534_63.context = .yes ∧ e.party check_ea992f929534_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea992f929534_63.action = .yes ∧ qualification check_ea992f929534_63 e = .yes :=
  review_iff check_ea992f929534_63 e
example : tests check_ea992f929534_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第五十八条（节选）　班车客运经营者不得使用未经安全例检或者经安全例检不符合要求的车辆从事道路运输。
适用语境与禁止行为
-/
def check_11c787d5efb1_58 : Rule :=
  ⟨"班车客运经营者", "班车客运经营者", "", "使用未经安全例检或者经安全例检不符合要求的车辆从事道路运输", .ban⟩
theorem rule_11c787d5efb1_58 (e : Evidence) :
    review check_11c787d5efb1_58 e = outcome check_11c787d5efb1_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_11c787d5efb1_58.context = .yes ∧ e.party check_11c787d5efb1_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11c787d5efb1_58.action = .yes ∧ qualification check_11c787d5efb1_58 e = .yes :=
  review_iff check_11c787d5efb1_58 e
example : tests check_11c787d5efb1_58 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第二十九条（节选）　海事管理机构和交通运输、生态环境、住房城乡建设（城镇排水、城市管理）等部门，应当对船舶污染物送交、接收、转运和处置实施联合监管。
适用语境与履行义务
-/
def check_f7c43b52ef60_29 : Rule :=
  ⟨"海事管理机构和交通运输、生态环境、住房城乡建设（城镇排水、城市管理）等部门", "海事管理机构和交通运输、生态环境、住房城乡建设（城镇排水、城市管理）等部门", "", "对船舶污染物送交、接收、转运和处置实施联合监管", .duty⟩
theorem rule_f7c43b52ef60_29 (e : Evidence) :
    review check_f7c43b52ef60_29 e = outcome check_f7c43b52ef60_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c43b52ef60_29.context = .yes ∧ e.party check_f7c43b52ef60_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c43b52ef60_29.action = .yes ∧ qualification check_f7c43b52ef60_29 e = .yes :=
  review_iff check_f7c43b52ef60_29 e
example : tests check_f7c43b52ef60_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第二十一条（节选）　非税收入应当按照法律、法规规定或者审批权限确定的收入归属，纳入相应级次财政预算管理。
适用语境与履行义务
-/
def check_77baf3d05e85_21 : Rule :=
  ⟨"非税收入", "非税收入", "", "按照法律、法规规定或者审批权限确定的收入归属，纳入相应级次财政预算管理", .duty⟩
theorem rule_77baf3d05e85_21 (e : Evidence) :
    review check_77baf3d05e85_21 e = outcome check_77baf3d05e85_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_77baf3d05e85_21.context = .yes ∧ e.party check_77baf3d05e85_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77baf3d05e85_21.action = .yes ∧ qualification check_77baf3d05e85_21 e = .yes :=
  review_iff check_77baf3d05e85_21 e
example : tests check_77baf3d05e85_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文节选
第二十二条（节选）　非税收入应当通过国库存款账户、非税收入财政专户和非税收入汇缴零余额账户收缴、归集、核算、更正、支付、退库、退付。
适用语境与履行义务
-/
def check_77baf3d05e85_22 : Rule :=
  ⟨"非税收入", "非税收入", "", "通过国库存款账户、非税收入财政专户和非税收入汇缴零余额账户收缴、归集、核算、更正、支付、退库、退付", .duty⟩
theorem rule_77baf3d05e85_22 (e : Evidence) :
    review check_77baf3d05e85_22 e = outcome check_77baf3d05e85_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_77baf3d05e85_22.context = .yes ∧ e.party check_77baf3d05e85_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77baf3d05e85_22.action = .yes ∧ qualification check_77baf3d05e85_22 e = .yes :=
  review_iff check_77baf3d05e85_22 e
example : tests check_77baf3d05e85_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第四十二条（节选）　矛盾纠纷多元化解“一站式”平台应当加强对各单位派驻工作人员的日常规范管理和业务培训。
适用语境与履行义务
-/
def check_bfddedf5b047_42 : Rule :=
  ⟨"矛盾纠纷多元化解“一站式”平台", "矛盾纠纷多元化解“一站式”平台", "", "加强对各单位派驻工作人员的日常规范管理和业务培训", .duty⟩
theorem rule_bfddedf5b047_42 (e : Evidence) :
    review check_bfddedf5b047_42 e = outcome check_bfddedf5b047_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_bfddedf5b047_42.context = .yes ∧ e.party check_bfddedf5b047_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bfddedf5b047_42.action = .yes ∧ qualification check_bfddedf5b047_42 e = .yes :=
  review_iff check_bfddedf5b047_42 e
example : tests check_bfddedf5b047_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第三十二条（节选）　社会调查和心理测评的报告可以作为办理案件和教育未成年人的参考。
适用语境与选择办理
-/
def check_e484e80ff537_32 : Rule :=
  ⟨"社会调查和心理测评的报告", "社会调查和心理测评的报告", "", "作为办理案件和教育未成年人的参考", .choice⟩
theorem rule_e484e80ff537_32 (e : Evidence) :
    review check_e484e80ff537_32 e = outcome check_e484e80ff537_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e484e80ff537_32.context = .yes ∧ e.party check_e484e80ff537_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e484e80ff537_32.action = .yes ∧ qualification check_e484e80ff537_32 e = .yes :=
  review_iff check_e484e80ff537_32 e
example : tests check_e484e80ff537_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第三十四条（节选）　对未完成义务教育的未成年社区矫正对象，社区矫正机构应当通知并配合教育部门为其完成义务教育提供条件。
适用语境与履行义务
-/
def check_e484e80ff537_34 : Rule :=
  ⟨"对未完成义务教育的未成年社区矫正对象", "社区矫正机构", "", "通知并配合教育部门为其完成义务教育提供条件", .duty⟩
theorem rule_e484e80ff537_34 (e : Evidence) :
    review check_e484e80ff537_34 e = outcome check_e484e80ff537_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e484e80ff537_34.context = .yes ∧ e.party check_e484e80ff537_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e484e80ff537_34.action = .yes ∧ qualification check_e484e80ff537_34 e = .yes :=
  review_iff check_e484e80ff537_34 e
example : tests check_e484e80ff537_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文节选
第二十三条（节选）　未经风景名胜区管理机构同意，并经城市绿化主管部门或者林业主管部门批准，不得砍伐林木。
适用语境与禁止行为
-/
def check_2f536304f663_23 : Rule :=
  ⟨"未经风景名胜区管理机构同意，并经城市绿化主管部门或者林业主管部门批准", "未经风景名胜区管理机构同意，并经城市绿化主管部门或者林业主管部门批准", "", "砍伐林木", .ban⟩
theorem rule_2f536304f663_23 (e : Evidence) :
    review check_2f536304f663_23 e = outcome check_2f536304f663_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f536304f663_23.context = .yes ∧ e.party check_2f536304f663_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f536304f663_23.action = .yes ∧ qualification check_2f536304f663_23 e = .yes :=
  review_iff check_2f536304f663_23 e
example : tests check_2f536304f663_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第三十二条（节选）　食品、食品添加剂生产企业应当对出厂的所有批次食品、食品添加剂留存样品。
适用语境与履行义务
-/
def check_62d68ff1a1b0_32 : Rule :=
  ⟨"食品、食品添加剂生产企业", "食品、食品添加剂生产企业", "", "对出厂的所有批次食品、食品添加剂留存样品", .duty⟩
theorem rule_62d68ff1a1b0_32 (e : Evidence) :
    review check_62d68ff1a1b0_32 e = outcome check_62d68ff1a1b0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_62d68ff1a1b0_32.context = .yes ∧ e.party check_62d68ff1a1b0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62d68ff1a1b0_32.action = .yes ∧ qualification check_62d68ff1a1b0_32 e = .yes :=
  review_iff check_62d68ff1a1b0_32 e
example : tests check_62d68ff1a1b0_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文节选
第九条（节选）　示范区所在地县级以上地方人民政府应当结合本地区资源优势和产业基础，制定相关政策，优化产业布局，培育和发展具有国际竞争力的创新型产业集群，提高专业化配套协作水平，引导和促进战略性新兴产业集聚发展。
适用语境与履行义务
-/
def check_b469cd6bb122_9 : Rule :=
  ⟨"示范区所在地县级以上地方人民政府", "示范区所在地县级以上地方人民政府", "", "结合本地区资源优势和产业基础，制定相关政策，优化产业布局，培育和发展具有国际竞争力的创新型产业集群，提高专业化配套协作水平，引导和促进战略性新兴产业集聚发展", .duty⟩
theorem rule_b469cd6bb122_9 (e : Evidence) :
    review check_b469cd6bb122_9 e = outcome check_b469cd6bb122_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b469cd6bb122_9.context = .yes ∧ e.party check_b469cd6bb122_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b469cd6bb122_9.action = .yes ∧ qualification check_b469cd6bb122_9 e = .yes :=
  review_iff check_b469cd6bb122_9 e
example : tests check_b469cd6bb122_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
