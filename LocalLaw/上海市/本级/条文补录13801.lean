import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第十六条（节选）　侵害学生人身权益，造成严重精神损害的，被侵权人可以依法请求精神损害赔偿。
限定方式与选择办理
-/
def check_911c981b2ee7_16 : Rule :=
  ⟨"侵害学生人身权益，造成严重精神损害的", "被侵权人", "依法", "请求精神损害赔偿", .choice⟩
theorem rule_911c981b2ee7_16 (e : Evidence) :
    review check_911c981b2ee7_16 e = outcome check_911c981b2ee7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_911c981b2ee7_16.context = .yes ∧ e.party check_911c981b2ee7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_911c981b2ee7_16.action = .yes ∧ qualification check_911c981b2ee7_16 e = .yes :=
  review_iff check_911c981b2ee7_16 e
example : tests check_911c981b2ee7_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五十条（节选）　企业应当将承诺书及注销登记申请通过国家企业信用信息公示系统公示，公示期为二十日。
适用语境与履行义务
-/
def check_9f983cac7d49_50 : Rule :=
  ⟨"企业", "企业", "", "将承诺书及注销登记申请通过国家企业信用信息公示系统公示，公示期为二十日", .duty⟩
theorem rule_9f983cac7d49_50 (e : Evidence) :
    review check_9f983cac7d49_50 e = outcome check_9f983cac7d49_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f983cac7d49_50.context = .yes ∧ e.party check_9f983cac7d49_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f983cac7d49_50.action = .yes ∧ qualification check_9f983cac7d49_50 e = .yes :=
  review_iff check_9f983cac7d49_50 e
example : tests check_9f983cac7d49_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第六十一条（节选）　建设单位所有的机动车停车位向业主、使用人出租的，其收费标准应当在前期物业合同中予以约定。
适用语境与履行义务
-/
def check_8951bc663b8b_61 : Rule :=
  ⟨"建设单位所有的机动车停车位向业主、使用人出租的", "其收费标准", "", "在前期物业合同中予以约定", .duty⟩
theorem rule_8951bc663b8b_61 (e : Evidence) :
    review check_8951bc663b8b_61 e = outcome check_8951bc663b8b_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_8951bc663b8b_61.context = .yes ∧ e.party check_8951bc663b8b_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8951bc663b8b_61.action = .yes ∧ qualification check_8951bc663b8b_61 e = .yes :=
  review_iff check_8951bc663b8b_61 e
example : tests check_8951bc663b8b_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第十二条（节选）　编制商务区相关规划，应当对标国际最高标准，实现高端商务、会展与交通功能深度融合，打造主导产业集聚辐射、全球资源要素集散、新型商业模式汇聚、基础设施联通高效、公共服务品质卓越、人文生态丰富多样的国际化中央商务区，力争成为国际开放枢纽标志性区域。
适用语境与履行义务
-/
def check_303415c401bf_12 : Rule :=
  ⟨"编制商务区相关规划", "编制商务区相关规划", "", "对标国际最高标准，实现高端商务、会展与交通功能深度融合，打造主导产业集聚辐射、全球资源要素集散、新型商业模式汇聚、基础设施联通高效、公共服务品质卓越、人文生态丰富多样的国际化中央商务区，力争成为国际开放枢纽标志性区域", .duty⟩
theorem rule_303415c401bf_12 (e : Evidence) :
    review check_303415c401bf_12 e = outcome check_303415c401bf_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_303415c401bf_12.context = .yes ∧ e.party check_303415c401bf_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_303415c401bf_12.action = .yes ∧ qualification check_303415c401bf_12 e = .yes :=
  review_iff check_303415c401bf_12 e
example : tests check_303415c401bf_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第五十条（节选）　商务区应当提供高效、便民、优质的社会公共服务。
适用语境与履行义务
-/
def check_303415c401bf_50 : Rule :=
  ⟨"商务区", "商务区", "", "提供高效、便民、优质的社会公共服务", .duty⟩
theorem rule_303415c401bf_50 (e : Evidence) :
    review check_303415c401bf_50 e = outcome check_303415c401bf_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_303415c401bf_50.context = .yes ∧ e.party check_303415c401bf_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_303415c401bf_50.action = .yes ∧ qualification check_303415c401bf_50 e = .yes :=
  review_iff check_303415c401bf_50 e
example : tests check_303415c401bf_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第十六条（节选）　市或者区城市规划管理部门应当对公园周围的建设项目加以控制，使其与公园景观相协调。
适用语境与履行义务
-/
def check_90f9289fdf52_16 : Rule :=
  ⟨"市或者区城市规划管理部门", "市或者区城市规划管理部门", "", "对公园周围的建设项目加以控制，使其与公园景观相协调", .duty⟩
theorem rule_90f9289fdf52_16 (e : Evidence) :
    review check_90f9289fdf52_16 e = outcome check_90f9289fdf52_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_90f9289fdf52_16.context = .yes ∧ e.party check_90f9289fdf52_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90f9289fdf52_16.action = .yes ∧ qualification check_90f9289fdf52_16 e = .yes :=
  review_iff check_90f9289fdf52_16 e
example : tests check_90f9289fdf52_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第二十七条（节选）　乘客应当予以配合。
适用语境与履行义务
-/
def check_b73823c17155_27 : Rule :=
  ⟨"乘客", "乘客", "", "予以配合", .duty⟩
theorem rule_b73823c17155_27 (e : Evidence) :
    review check_b73823c17155_27 e = outcome check_b73823c17155_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b73823c17155_27.context = .yes ∧ e.party check_b73823c17155_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b73823c17155_27.action = .yes ∧ qualification check_b73823c17155_27 e = .yes :=
  review_iff check_b73823c17155_27 e
example : tests check_b73823c17155_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上加快建设具有世界影响力的社会主义现代化国际大都市。
适用语境与履行义务
-/
def check_46784262d050_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，保障在法治轨道上加快建设具有世界影响力的社会主义现代化国际大都市", .duty⟩
theorem rule_46784262d050_3 (e : Evidence) :
    review check_46784262d050_3 e = outcome check_46784262d050_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_46784262d050_3.context = .yes ∧ e.party check_46784262d050_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46784262d050_3.action = .yes ∧ qualification check_46784262d050_3 e = .yes :=
  review_iff check_46784262d050_3 e
example : tests check_46784262d050_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第二十二条（节选）　华侨持中华人民共和国护照或者其他旅行证件在本市出境入境，出入境边防检查机关应当依法办理。
限定方式与履行义务
-/
def check_16b1c498444e_22 : Rule :=
  ⟨"华侨持中华人民共和国护照或者其他旅行证件在本市出境入境", "出入境边防检查机关", "依法", "办理", .duty⟩
theorem rule_16b1c498444e_22 (e : Evidence) :
    review check_16b1c498444e_22 e = outcome check_16b1c498444e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_16b1c498444e_22.context = .yes ∧ e.party check_16b1c498444e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16b1c498444e_22.action = .yes ∧ qualification check_16b1c498444e_22 e = .yes :=
  review_iff check_16b1c498444e_22 e
example : tests check_16b1c498444e_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第十九条（节选）　经营者不得捏造、散布虚伪事实，损害竞争对手的商业信誉、商品声誉。
适用语境与禁止行为
-/
def check_e8af45c92c0a_19 : Rule :=
  ⟨"经营者", "经营者", "", "捏造、散布虚伪事实，损害竞争对手的商业信誉、商品声誉", .ban⟩
theorem rule_e8af45c92c0a_19 (e : Evidence) :
    review check_e8af45c92c0a_19 e = outcome check_e8af45c92c0a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8af45c92c0a_19.context = .yes ∧ e.party check_e8af45c92c0a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8af45c92c0a_19.action = .yes ∧ qualification check_e8af45c92c0a_19 e = .yes :=
  review_iff check_e8af45c92c0a_19 e
example : tests check_e8af45c92c0a_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文节选
第二十六条（节选）　国家安全机关应当会同有关部门依法采取保护措施。
适用语境与履行义务
-/
def check_13ae36e893e8_26 : Rule :=
  ⟨"国家安全机关", "国家安全机关", "", "会同有关部门依法采取保护措施", .duty⟩
theorem rule_13ae36e893e8_26 (e : Evidence) :
    review check_13ae36e893e8_26 e = outcome check_13ae36e893e8_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_13ae36e893e8_26.context = .yes ∧ e.party check_13ae36e893e8_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13ae36e893e8_26.action = .yes ∧ qualification check_13ae36e893e8_26 e = .yes :=
  review_iff check_13ae36e893e8_26 e
example : tests check_13ae36e893e8_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文节选
第二十九条（节选）　市、区人大常委会应当通过听取和审议专项工作报告、开展执法检查等方式，加强对本条例执行情况的监督。
适用语境与履行义务
-/
def check_13ae36e893e8_29 : Rule :=
  ⟨"市、区人大常委会", "市、区人大常委会", "", "通过听取和审议专项工作报告、开展执法检查等方式，加强对本条例执行情况的监督", .duty⟩
theorem rule_13ae36e893e8_29 (e : Evidence) :
    review check_13ae36e893e8_29 e = outcome check_13ae36e893e8_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_13ae36e893e8_29.context = .yes ∧ e.party check_13ae36e893e8_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13ae36e893e8_29.action = .yes ∧ qualification check_13ae36e893e8_29 e = .yes :=
  review_iff check_13ae36e893e8_29 e
example : tests check_13ae36e893e8_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第二十三条（节选）　电网企业应当提升绿色电力消纳能力，将符合规划和安全生产条件的绿色能源发电项目接入电网。
适用语境与履行义务
-/
def check_0805a830aefd_23 : Rule :=
  ⟨"电网企业", "电网企业", "", "提升绿色电力消纳能力，将符合规划和安全生产条件的绿色能源发电项目接入电网", .duty⟩
theorem rule_0805a830aefd_23 (e : Evidence) :
    review check_0805a830aefd_23 e = outcome check_0805a830aefd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0805a830aefd_23.context = .yes ∧ e.party check_0805a830aefd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0805a830aefd_23.action = .yes ∧ qualification check_0805a830aefd_23 e = .yes :=
  review_iff check_0805a830aefd_23 e
example : tests check_0805a830aefd_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第九条（节选）　台湾同胞投资公共信息服务平台应当为台湾同胞和台湾同胞投资企业提供各类信息和政策咨询服务。
适用语境与履行义务
-/
def check_be7c0a20b66a_9 : Rule :=
  ⟨"台湾同胞投资公共信息服务平台", "台湾同胞投资公共信息服务平台", "", "为台湾同胞和台湾同胞投资企业提供各类信息和政策咨询服务", .duty⟩
theorem rule_be7c0a20b66a_9 (e : Evidence) :
    review check_be7c0a20b66a_9 e = outcome check_be7c0a20b66a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_be7c0a20b66a_9.context = .yes ∧ e.party check_be7c0a20b66a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be7c0a20b66a_9.action = .yes ∧ qualification check_be7c0a20b66a_9 e = .yes :=
  review_iff check_be7c0a20b66a_9 e
example : tests check_be7c0a20b66a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第十九条（节选）　本市设立的青年创业类基金可以为台湾青年在本市创业提供咨询服务、项目评估和资金支持。
适用语境与选择办理
-/
def check_be7c0a20b66a_19 : Rule :=
  ⟨"本市设立的青年创业类基金", "本市设立的青年创业类基金", "", "为台湾青年在本市创业提供咨询服务、项目评估和资金支持", .choice⟩
theorem rule_be7c0a20b66a_19 (e : Evidence) :
    review check_be7c0a20b66a_19 e = outcome check_be7c0a20b66a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_be7c0a20b66a_19.context = .yes ∧ e.party check_be7c0a20b66a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be7c0a20b66a_19.action = .yes ∧ qualification check_be7c0a20b66a_19 e = .yes :=
  review_iff check_be7c0a20b66a_19 e
example : tests check_be7c0a20b66a_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第二十三条（节选）　本条例第三条第（五）项所列地名的申报人应当在申领建设工程规划许可证前办理地名申报手续。
适用语境与履行义务
-/
def check_ca0bdcdcb82c_23 : Rule :=
  ⟨"本条例第三条第（五）项所列地名的申报人", "本条例第三条第（五）项所列地名的申报人", "", "在申领建设工程规划许可证前办理地名申报手续", .duty⟩
theorem rule_ca0bdcdcb82c_23 (e : Evidence) :
    review check_ca0bdcdcb82c_23 e = outcome check_ca0bdcdcb82c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca0bdcdcb82c_23.context = .yes ∧ e.party check_ca0bdcdcb82c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca0bdcdcb82c_23.action = .yes ∧ qualification check_ca0bdcdcb82c_23 e = .yes :=
  review_iff check_ca0bdcdcb82c_23 e
example : tests check_ca0bdcdcb82c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第三十五条（节选）　地名标志的设置人应当使用统一样式的路名标志和门弄号牌。
适用语境与履行义务
-/
def check_ca0bdcdcb82c_35 : Rule :=
  ⟨"地名标志的设置人", "地名标志的设置人", "", "使用统一样式的路名标志和门弄号牌", .duty⟩
theorem rule_ca0bdcdcb82c_35 (e : Evidence) :
    review check_ca0bdcdcb82c_35 e = outcome check_ca0bdcdcb82c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca0bdcdcb82c_35.context = .yes ∧ e.party check_ca0bdcdcb82c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca0bdcdcb82c_35.action = .yes ∧ qualification check_ca0bdcdcb82c_35 e = .yes :=
  review_iff check_ca0bdcdcb82c_35 e
example : tests check_ca0bdcdcb82c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第二十九条（节选）　移送案件涉及的非法物品等相关物品应当一并移送。
适用语境与履行义务
-/
def check_36f69333fd7f_29 : Rule :=
  ⟨"移送案件涉及的非法物品等相关物品", "移送案件涉及的非法物品等相关物品", "", "一并移送", .duty⟩
theorem rule_36f69333fd7f_29 (e : Evidence) :
    review check_36f69333fd7f_29 e = outcome check_36f69333fd7f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_36f69333fd7f_29.context = .yes ∧ e.party check_36f69333fd7f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36f69333fd7f_29.action = .yes ∧ qualification check_36f69333fd7f_29 e = .yes :=
  review_iff check_36f69333fd7f_29 e
example : tests check_36f69333fd7f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三十四条（节选）　全员安全生产责任制应当涵盖本单位各安全风险点，明确各部门、各岗位的责任人员、责任范围、责任内容和考核要求。
适用语境与履行义务
-/
def check_52431c4bad2c_34 : Rule :=
  ⟨"全员安全生产责任制", "全员安全生产责任制", "", "涵盖本单位各安全风险点，明确各部门、各岗位的责任人员、责任范围、责任内容和考核要求", .duty⟩
theorem rule_52431c4bad2c_34 (e : Evidence) :
    review check_52431c4bad2c_34 e = outcome check_52431c4bad2c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_34.context = .yes ∧ e.party check_52431c4bad2c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_34.action = .yes ∧ qualification check_52431c4bad2c_34 e = .yes :=
  review_iff check_52431c4bad2c_34 e
example : tests check_52431c4bad2c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三十七条（节选）　生产经营单位主要负责人应当履行《中华人民共和国安全生产法》和其他法律、法规规定的职责，定期研究安全生产问题，向职工代表大会、股东大会报告安全生产情况。
适用语境与履行义务
-/
def check_52431c4bad2c_37 : Rule :=
  ⟨"生产经营单位主要负责人", "生产经营单位主要负责人", "", "履行《中华人民共和国安全生产法》和其他法律、法规规定的职责，定期研究安全生产问题，向职工代表大会、股东大会报告安全生产情况", .duty⟩
theorem rule_52431c4bad2c_37 (e : Evidence) :
    review check_52431c4bad2c_37 e = outcome check_52431c4bad2c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_37.context = .yes ∧ e.party check_52431c4bad2c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_37.action = .yes ∧ qualification check_52431c4bad2c_37 e = .yes :=
  review_iff check_52431c4bad2c_37 e
example : tests check_52431c4bad2c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第六十条（节选）　生产经营单位对工会组织提出的意见和建议，应当研究，并及时答复、处理。
适用语境与履行义务
-/
def check_52431c4bad2c_60 : Rule :=
  ⟨"生产经营单位对工会组织提出的意见和建议", "生产经营单位对工会组织提出的意见和建议", "", "研究，并及时答复、处理", .duty⟩
theorem rule_52431c4bad2c_60 (e : Evidence) :
    review check_52431c4bad2c_60 e = outcome check_52431c4bad2c_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_60.context = .yes ∧ e.party check_52431c4bad2c_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_60.action = .yes ∧ qualification check_52431c4bad2c_60 e = .yes :=
  review_iff check_52431c4bad2c_60 e
example : tests check_52431c4bad2c_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第三条（节选）　本市各级人民代表大会代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_862463fa6200_3 : Rule :=
  ⟨"本市各级人民代表大会代表", "本市各级人民代表大会代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_862463fa6200_3 (e : Evidence) :
    review check_862463fa6200_3 e = outcome check_862463fa6200_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_862463fa6200_3.context = .yes ∧ e.party check_862463fa6200_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_862463fa6200_3.action = .yes ∧ qualification check_862463fa6200_3 e = .yes :=
  review_iff check_862463fa6200_3 e
example : tests check_862463fa6200_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第二十九条（节选）　市邮政管理部门应当督促邮政企业、快递企业落实寄递渠道安全保障措施。
适用语境与履行义务
-/
def check_363926a23f66_29 : Rule :=
  ⟨"市邮政管理部门", "市邮政管理部门", "", "督促邮政企业、快递企业落实寄递渠道安全保障措施", .duty⟩
theorem rule_363926a23f66_29 (e : Evidence) :
    review check_363926a23f66_29 e = outcome check_363926a23f66_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_363926a23f66_29.context = .yes ∧ e.party check_363926a23f66_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_363926a23f66_29.action = .yes ∧ qualification check_363926a23f66_29 e = .yes :=
  review_iff check_363926a23f66_29 e
example : tests check_363926a23f66_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第七条（节选）　对违反行业自律规范的会员，行业协会可以按照行业协会章程的规定，采取相应的惩戒性行业自律措施。
适用语境与选择办理
-/
def check_d7062fcb715b_7 : Rule :=
  ⟨"对违反行业自律规范的会员", "行业协会", "", "按照行业协会章程的规定，采取相应的惩戒性行业自律措施", .choice⟩
theorem rule_d7062fcb715b_7 (e : Evidence) :
    review check_d7062fcb715b_7 e = outcome check_d7062fcb715b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7062fcb715b_7.context = .yes ∧ e.party check_d7062fcb715b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7062fcb715b_7.action = .yes ∧ qualification check_d7062fcb715b_7 e = .yes :=
  review_iff check_d7062fcb715b_7 e
example : tests check_d7062fcb715b_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第二十七条（节选）　应征公民所在地乡、镇人民政府、街道办事处或者单位，应当将批准入伍的应征公民名单张榜公布，接受公民监督。
适用语境与履行义务
-/
def check_881baf7c18cf_27 : Rule :=
  ⟨"应征公民所在地乡、镇人民政府、街道办事处或者单位", "应征公民所在地乡、镇人民政府、街道办事处或者单位", "", "将批准入伍的应征公民名单张榜公布，接受公民监督", .duty⟩
theorem rule_881baf7c18cf_27 (e : Evidence) :
    review check_881baf7c18cf_27 e = outcome check_881baf7c18cf_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_881baf7c18cf_27.context = .yes ∧ e.party check_881baf7c18cf_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_881baf7c18cf_27.action = .yes ∧ qualification check_881baf7c18cf_27 e = .yes :=
  review_iff check_881baf7c18cf_27 e
example : tests check_881baf7c18cf_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第三十五条（节选）　市商务部门应当会同相关部门采取措施，鼓励企业多渠道扩大特色优质产品和服务进口，支持国内外品牌企业在本市开展新品首发、首秀、首展活动，打造全球新品首发地、全球消费目的地。
适用语境与履行义务
-/
def check_3fad0a1087d9_35 : Rule :=
  ⟨"市商务部门", "市商务部门", "", "会同相关部门采取措施，鼓励企业多渠道扩大特色优质产品和服务进口，支持国内外品牌企业在本市开展新品首发、首秀、首展活动，打造全球新品首发地、全球消费目的地", .duty⟩
theorem rule_3fad0a1087d9_35 (e : Evidence) :
    review check_3fad0a1087d9_35 e = outcome check_3fad0a1087d9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fad0a1087d9_35.context = .yes ∧ e.party check_3fad0a1087d9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fad0a1087d9_35.action = .yes ∧ qualification check_3fad0a1087d9_35 e = .yes :=
  review_iff check_3fad0a1087d9_35 e
example : tests check_3fad0a1087d9_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第三十九条（节选）　市商务部门、贸易促进机构应当根据实际需要在境外设立贸易促进类机构，完善境外贸易促进网络。
适用语境与履行义务
-/
def check_3fad0a1087d9_39 : Rule :=
  ⟨"市商务部门、贸易促进机构", "市商务部门、贸易促进机构", "", "根据实际需要在境外设立贸易促进类机构，完善境外贸易促进网络", .duty⟩
theorem rule_3fad0a1087d9_39 (e : Evidence) :
    review check_3fad0a1087d9_39 e = outcome check_3fad0a1087d9_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fad0a1087d9_39.context = .yes ∧ e.party check_3fad0a1087d9_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fad0a1087d9_39.action = .yes ∧ qualification check_3fad0a1087d9_39 e = .yes :=
  review_iff check_3fad0a1087d9_39 e
example : tests check_3fad0a1087d9_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第四十一条（节选）　非开放类公共数据依法进行脱密、脱敏处理，或者相关权利人同意开放的，可以列入无条件开放或者有条件开放类。
适用语境与选择办理
-/
def check_73ae098bb7c2_41 : Rule :=
  ⟨"非开放类公共数据依法进行脱密、脱敏处理，或者相关权利人同意开放的", "非开放类公共数据依法进行脱密、脱敏处理，或者相关权利人同意开放的", "", "列入无条件开放或者有条件开放类", .choice⟩
theorem rule_73ae098bb7c2_41 (e : Evidence) :
    review check_73ae098bb7c2_41 e = outcome check_73ae098bb7c2_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_73ae098bb7c2_41.context = .yes ∧ e.party check_73ae098bb7c2_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73ae098bb7c2_41.action = .yes ∧ qualification check_73ae098bb7c2_41 e = .yes :=
  review_iff check_73ae098bb7c2_41 e
example : tests check_73ae098bb7c2_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第八十九条（节选）　违反本条例规定处理个人信息，侵害众多个人的权益的，人民检察院、市消费者权益保护委员会，以及由国家网信部门确定的组织，可以依法向人民法院提起诉讼。
限定方式与选择办理
-/
def check_73ae098bb7c2_89 : Rule :=
  ⟨"违反本条例规定处理个人信息，侵害众多个人的权益的，人民检察院、市消费者权益保护委员会，以及由国家网信部门确定的组织", "违反本条例规定处理个人信息，侵害众多个人的权益的，人民检察院、市消费者权益保护委员会，以及由国家网信部门确定的组织", "依法", "向人民法院提起诉讼", .choice⟩
theorem rule_73ae098bb7c2_89 (e : Evidence) :
    review check_73ae098bb7c2_89 e = outcome check_73ae098bb7c2_89.mode true ↔ e.sameEvent = true ∧
    e.applies check_73ae098bb7c2_89.context = .yes ∧ e.party check_73ae098bb7c2_89.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73ae098bb7c2_89.action = .yes ∧ qualification check_73ae098bb7c2_89 e = .yes :=
  review_iff check_73ae098bb7c2_89 e
example : tests check_73ae098bb7c2_89 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第十九条（节选）　市文物行政管理部门应当会同市房屋、规划土地等相关行政管理部门，严格确定每处建筑类不可移动文物的保护类别并制定具体的保护措施。
适用语境与履行义务
-/
def check_016c7267f7f9_19 : Rule :=
  ⟨"市文物行政管理部门", "市文物行政管理部门", "", "会同市房屋、规划土地等相关行政管理部门，严格确定每处建筑类不可移动文物的保护类别并制定具体的保护措施", .duty⟩
theorem rule_016c7267f7f9_19 (e : Evidence) :
    review check_016c7267f7f9_19 e = outcome check_016c7267f7f9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_016c7267f7f9_19.context = .yes ∧ e.party check_016c7267f7f9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_016c7267f7f9_19.action = .yes ∧ qualification check_016c7267f7f9_19 e = .yes :=
  review_iff check_016c7267f7f9_19 e
example : tests check_016c7267f7f9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第四十五条（节选）　市人民政府有关部门应当根据工作规程，结合本行业、本领域实际情况制定具体评估细则，并建立激励机制。
适用语境与履行义务
-/
def check_041a6a6c507b_45 : Rule :=
  ⟨"市人民政府有关部门", "市人民政府有关部门", "", "根据工作规程，结合本行业、本领域实际情况制定具体评估细则，并建立激励机制", .duty⟩
theorem rule_041a6a6c507b_45 (e : Evidence) :
    review check_041a6a6c507b_45 e = outcome check_041a6a6c507b_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_041a6a6c507b_45.context = .yes ∧ e.party check_041a6a6c507b_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_041a6a6c507b_45.action = .yes ∧ qualification check_041a6a6c507b_45 e = .yes :=
  review_iff check_041a6a6c507b_45 e
example : tests check_041a6a6c507b_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第六十九条（节选）　法律援助机构应当建立专门办理未成年人案件的法律援助律师库，指派熟悉未成年人身心特点的律师为未成年人提供法律援助。
适用语境与履行义务
-/
def check_c997d5bb5253_69 : Rule :=
  ⟨"法律援助机构", "法律援助机构", "", "建立专门办理未成年人案件的法律援助律师库，指派熟悉未成年人身心特点的律师为未成年人提供法律援助", .duty⟩
theorem rule_c997d5bb5253_69 (e : Evidence) :
    review check_c997d5bb5253_69 e = outcome check_c997d5bb5253_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_69.context = .yes ∧ e.party check_c997d5bb5253_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_69.action = .yes ∧ qualification check_c997d5bb5253_69 e = .yes :=
  review_iff check_c997d5bb5253_69 e
example : tests check_c997d5bb5253_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第七十三条（节选）　法治副校长应当每学年面向师生开展不少于四课时的法治教育。
适用语境与履行义务
-/
def check_c997d5bb5253_73 : Rule :=
  ⟨"法治副校长", "法治副校长", "", "每学年面向师生开展不少于四课时的法治教育", .duty⟩
theorem rule_c997d5bb5253_73 (e : Evidence) :
    review check_c997d5bb5253_73 e = outcome check_c997d5bb5253_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_73.context = .yes ∧ e.party check_c997d5bb5253_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_73.action = .yes ∧ qualification check_c997d5bb5253_73 e = .yes :=
  review_iff check_c997d5bb5253_73 e
example : tests check_c997d5bb5253_73 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第七十九条（节选）　临时监护期间，经家庭监护能力评估，监护人重新具备履行监护职责条件的，民政部门或者居民委员会、村民委员会可以将未成年人送回监护人抚养。
适用语境与选择办理
-/
def check_c997d5bb5253_79 : Rule :=
  ⟨"临时监护期间，经家庭监护能力评估，监护人重新具备履行监护职责条件的", "民政部门或者居民委员会、村民委员会", "", "将未成年人送回监护人抚养", .choice⟩
theorem rule_c997d5bb5253_79 (e : Evidence) :
    review check_c997d5bb5253_79 e = outcome check_c997d5bb5253_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_79.context = .yes ∧ e.party check_c997d5bb5253_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_79.action = .yes ∧ qualification check_c997d5bb5253_79 e = .yes :=
  review_iff check_c997d5bb5253_79 e
example : tests check_c997d5bb5253_79 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第十三条（节选）　从事终止妊娠术、节育手术、助产等技术服务的医务人员，应当经所在地的区、县卫生行政部门考核合格，取得所在地的区、县卫生行政部门发给的《母婴保健技术考核合格证书》。
适用语境与履行义务
-/
def check_014077948906_13 : Rule :=
  ⟨"从事终止妊娠术、节育手术、助产等技术服务的医务人员", "从事终止妊娠术、节育手术、助产等技术服务的医务人员", "", "经所在地的区、县卫生行政部门考核合格，取得所在地的区、县卫生行政部门发给的《母婴保健技术考核合格证书》", .duty⟩
theorem rule_014077948906_13 (e : Evidence) :
    review check_014077948906_13 e = outcome check_014077948906_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_014077948906_13.context = .yes ∧ e.party check_014077948906_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_014077948906_13.action = .yes ∧ qualification check_014077948906_13 e = .yes :=
  review_iff check_014077948906_13 e
example : tests check_014077948906_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第九条（节选）　抗灾救灾规划应当根据实际情况变化适时进行修订。
适用语境与履行义务
-/
def check_aca421d320bd_9 : Rule :=
  ⟨"抗灾救灾规划", "抗灾救灾规划", "", "根据实际情况变化适时进行修订", .duty⟩
theorem rule_aca421d320bd_9 (e : Evidence) :
    review check_aca421d320bd_9 e = outcome check_aca421d320bd_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_aca421d320bd_9.context = .yes ∧ e.party check_aca421d320bd_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aca421d320bd_9.action = .yes ∧ qualification check_aca421d320bd_9 e = .yes :=
  review_iff check_aca421d320bd_9 e
example : tests check_aca421d320bd_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第十条（节选）　凡领取养殖使用证的，应按市渔业行政管理部门规定，适时放养水产苗种，不得闲置。
适用语境与禁止行为
-/
def check_9902f1bb7bab_10 : Rule :=
  ⟨"凡领取养殖使用证的，应按市渔业行政管理部门规定，适时放养水产苗种", "凡领取养殖使用证的，应按市渔业行政管理部门规定，适时放养水产苗种", "", "闲置", .ban⟩
theorem rule_9902f1bb7bab_10 (e : Evidence) :
    review check_9902f1bb7bab_10 e = outcome check_9902f1bb7bab_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9902f1bb7bab_10.context = .yes ∧ e.party check_9902f1bb7bab_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9902f1bb7bab_10.action = .yes ∧ qualification check_9902f1bb7bab_10 e = .yes :=
  review_iff check_9902f1bb7bab_10 e
example : tests check_9902f1bb7bab_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二十九条（节选）　在河道中运输、存放竹木或者进行水产养殖、捕捞作业，不得影响河道行洪、排涝、灌溉以及危及水工程的安全。
适用语境与禁止行为
-/
def check_b15b03ef2e8b_29 : Rule :=
  ⟨"在河道中运输、存放竹木或者进行水产养殖、捕捞作业", "在河道中运输、存放竹木或者进行水产养殖、捕捞作业", "", "影响河道行洪、排涝、灌溉以及危及水工程的安全", .ban⟩
theorem rule_b15b03ef2e8b_29 (e : Evidence) :
    review check_b15b03ef2e8b_29 e = outcome check_b15b03ef2e8b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_b15b03ef2e8b_29.context = .yes ∧ e.party check_b15b03ef2e8b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b15b03ef2e8b_29.action = .yes ∧ qualification check_b15b03ef2e8b_29 e = .yes :=
  review_iff check_b15b03ef2e8b_29 e
example : tests check_b15b03ef2e8b_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第二十八条（节选）　测绘成果所有权人向其他组织和个人提供本市未公开的测绘成果的，应当按照国家有关规定办理。
适用语境与履行义务
-/
def check_8babb139263a_28 : Rule :=
  ⟨"测绘成果所有权人向其他组织和个人提供本市未公开的测绘成果的", "测绘成果所有权人向其他组织和个人提供本市未公开的测绘成果的", "", "按照国家有关规定办理", .duty⟩
theorem rule_8babb139263a_28 (e : Evidence) :
    review check_8babb139263a_28 e = outcome check_8babb139263a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_8babb139263a_28.context = .yes ∧ e.party check_8babb139263a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8babb139263a_28.action = .yes ∧ qualification check_8babb139263a_28 e = .yes :=
  review_iff check_8babb139263a_28 e
example : tests check_8babb139263a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第二十九条（节选）　公开出版的地图上必须标明地图审核登记号和测绘日期。
适用语境与履行义务
-/
def check_8babb139263a_29 : Rule :=
  ⟨"公开出版的地图上", "公开出版的地图上", "", "标明地图审核登记号和测绘日期", .duty⟩
theorem rule_8babb139263a_29 (e : Evidence) :
    review check_8babb139263a_29 e = outcome check_8babb139263a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_8babb139263a_29.context = .yes ∧ e.party check_8babb139263a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8babb139263a_29.action = .yes ∧ qualification check_8babb139263a_29 e = .yes :=
  review_iff check_8babb139263a_29 e
example : tests check_8babb139263a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第十二条（节选）　发展改革、住房城乡建设管理、交通、规划自然资源、财政等部门在规划制定、调整和实施工作中，应当按照本条例有关规定履行相关职责。
适用语境与履行义务
-/
def check_7fa2c991aff9_12 : Rule :=
  ⟨"发展改革、住房城乡建设管理、交通、规划自然资源、财政等部门在规划制定、调整和实施工作中", "发展改革、住房城乡建设管理、交通、规划自然资源、财政等部门在规划制定、调整和实施工作中", "", "按照本条例有关规定履行相关职责", .duty⟩
theorem rule_7fa2c991aff9_12 (e : Evidence) :
    review check_7fa2c991aff9_12 e = outcome check_7fa2c991aff9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fa2c991aff9_12.context = .yes ∧ e.party check_7fa2c991aff9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fa2c991aff9_12.action = .yes ∧ qualification check_7fa2c991aff9_12 e = .yes :=
  review_iff check_7fa2c991aff9_12 e
example : tests check_7fa2c991aff9_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第十九条（节选）　燃气企业应当与燃气用户签订供用气合同，明确双方的权利义务。
适用语境与履行义务
-/
def check_177d5a71248a_19 : Rule :=
  ⟨"燃气企业", "燃气企业", "", "与燃气用户签订供用气合同，明确双方的权利义务", .duty⟩
theorem rule_177d5a71248a_19 (e : Evidence) :
    review check_177d5a71248a_19 e = outcome check_177d5a71248a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_177d5a71248a_19.context = .yes ∧ e.party check_177d5a71248a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_177d5a71248a_19.action = .yes ∧ qualification check_177d5a71248a_19 e = .yes :=
  review_iff check_177d5a71248a_19 e
example : tests check_177d5a71248a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第五十八条（节选）　市农业农村、绿化市容行政管理部门应当会同生态环境、规划资源等有关行政管理部门，划定农用地土壤环境质量类别，并分别采取相应的管理措施，保障农产品质量安全。
适用语境与履行义务
-/
def check_5065a928fc91_58 : Rule :=
  ⟨"市农业农村、绿化市容行政管理部门", "市农业农村、绿化市容行政管理部门", "", "会同生态环境、规划资源等有关行政管理部门，划定农用地土壤环境质量类别，并分别采取相应的管理措施，保障农产品质量安全", .duty⟩
theorem rule_5065a928fc91_58 (e : Evidence) :
    review check_5065a928fc91_58 e = outcome check_5065a928fc91_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_5065a928fc91_58.context = .yes ∧ e.party check_5065a928fc91_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5065a928fc91_58.action = .yes ∧ qualification check_5065a928fc91_58 e = .yes :=
  review_iff check_5065a928fc91_58 e
example : tests check_5065a928fc91_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第六十五条（节选）　道路照明、景观照明以及户外广告、户外招牌等设置的照明光源不符合照明限值等要求的，设置者应当及时调整，防止影响周围居民的正常生活和车辆、船舶安全行驶。
适用语境与履行义务
-/
def check_5065a928fc91_65 : Rule :=
  ⟨"道路照明、景观照明以及户外广告、户外招牌等设置的照明光源不符合照明限值等要求的", "设置者", "", "及时调整，防止影响周围居民的正常生活和车辆、船舶安全行驶", .duty⟩
theorem rule_5065a928fc91_65 (e : Evidence) :
    review check_5065a928fc91_65 e = outcome check_5065a928fc91_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_5065a928fc91_65.context = .yes ∧ e.party check_5065a928fc91_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5065a928fc91_65.action = .yes ∧ qualification check_5065a928fc91_65 e = .yes :=
  review_iff check_5065a928fc91_65 e
example : tests check_5065a928fc91_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第二十八条（节选）　从事有害垃圾、湿垃圾、干垃圾经营性收集、运输的单位和湿垃圾、干垃圾经营性处置的单位，应当按照国家规定取得生活垃圾经营服务许可证。
适用语境与履行义务
-/
def check_247de5fb2342_28 : Rule :=
  ⟨"从事有害垃圾、湿垃圾、干垃圾经营性收集、运输的单位和湿垃圾、干垃圾经营性处置的单位", "从事有害垃圾、湿垃圾、干垃圾经营性收集、运输的单位和湿垃圾、干垃圾经营性处置的单位", "", "按照国家规定取得生活垃圾经营服务许可证", .duty⟩
theorem rule_247de5fb2342_28 (e : Evidence) :
    review check_247de5fb2342_28 e = outcome check_247de5fb2342_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_247de5fb2342_28.context = .yes ∧ e.party check_247de5fb2342_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_247de5fb2342_28.action = .yes ∧ qualification check_247de5fb2342_28 e = .yes :=
  review_iff check_247de5fb2342_28 e
example : tests check_247de5fb2342_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第十一条（节选）　知识产权、版权、农业农村、林业、市场监管等部门（以下统称“知识产权相关管理部门”）应当为市场主体知识产权的取得、转移、权益保障等活动提供指引、指导和服务。
适用语境与履行义务
-/
def check_e20ebd3c05f8_11 : Rule :=
  ⟨"知识产权、版权、农业农村、林业、市场监管等部门（以下统称“知识产权相关管理部门”）", "知识产权、版权、农业农村、林业、市场监管等部门（以下统称“知识产权相关管理部门”）", "", "为市场主体知识产权的取得、转移、权益保障等活动提供指引、指导和服务", .duty⟩
theorem rule_e20ebd3c05f8_11 (e : Evidence) :
    review check_e20ebd3c05f8_11 e = outcome check_e20ebd3c05f8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e20ebd3c05f8_11.context = .yes ∧ e.party check_e20ebd3c05f8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e20ebd3c05f8_11.action = .yes ∧ qualification check_e20ebd3c05f8_11 e = .yes :=
  review_iff check_e20ebd3c05f8_11 e
example : tests check_e20ebd3c05f8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第十九条（节选）　居（村）民委员会、业主委员会和物业服务企业应当协助做好实有人口和房屋的管理工作。
适用语境与履行义务
-/
def check_b665fd80fd95_19 : Rule :=
  ⟨"居（村）民委员会、业主委员会和物业服务企业", "居（村）民委员会、业主委员会和物业服务企业", "", "协助做好实有人口和房屋的管理工作", .duty⟩
theorem rule_b665fd80fd95_19 (e : Evidence) :
    review check_b665fd80fd95_19 e = outcome check_b665fd80fd95_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b665fd80fd95_19.context = .yes ∧ e.party check_b665fd80fd95_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b665fd80fd95_19.action = .yes ∧ qualification check_b665fd80fd95_19 e = .yes :=
  review_iff check_b665fd80fd95_19 e
example : tests check_b665fd80fd95_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第三十四条（节选）　各级综治委应当加强对平安建设志愿者的指导和服务保障。
适用语境与履行义务
-/
def check_b665fd80fd95_34 : Rule :=
  ⟨"各级综治委", "各级综治委", "", "加强对平安建设志愿者的指导和服务保障", .duty⟩
theorem rule_b665fd80fd95_34 (e : Evidence) :
    review check_b665fd80fd95_34 e = outcome check_b665fd80fd95_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_b665fd80fd95_34.context = .yes ∧ e.party check_b665fd80fd95_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b665fd80fd95_34.action = .yes ∧ qualification check_b665fd80fd95_34 e = .yes :=
  review_iff check_b665fd80fd95_34 e
example : tests check_b665fd80fd95_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第二十条（节选）　社区文化活动中心向公众开放用于公共文化服务的面积应当不少于使用面积的百分之九十。
适用语境与履行义务
-/
def check_4634fbdddd88_20 : Rule :=
  ⟨"社区文化活动中心向公众开放用于公共文化服务的面积", "社区文化活动中心向公众开放用于公共文化服务的面积", "", "不少于使用面积的百分之九十", .duty⟩
theorem rule_4634fbdddd88_20 (e : Evidence) :
    review check_4634fbdddd88_20 e = outcome check_4634fbdddd88_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4634fbdddd88_20.context = .yes ∧ e.party check_4634fbdddd88_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4634fbdddd88_20.action = .yes ∧ qualification check_4634fbdddd88_20 e = .yes :=
  review_iff check_4634fbdddd88_20 e
example : tests check_4634fbdddd88_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第五十七条（节选）　全社会应当尊重精神卫生工作人员。
适用语境与履行义务
-/
def check_fa1fa3a5574d_57 : Rule :=
  ⟨"全社会", "全社会", "", "尊重精神卫生工作人员", .duty⟩
theorem rule_fa1fa3a5574d_57 (e : Evidence) :
    review check_fa1fa3a5574d_57 e = outcome check_fa1fa3a5574d_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa1fa3a5574d_57.context = .yes ∧ e.party check_fa1fa3a5574d_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa1fa3a5574d_57.action = .yes ∧ qualification check_fa1fa3a5574d_57 e = .yes :=
  review_iff check_fa1fa3a5574d_57 e
example : tests check_fa1fa3a5574d_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第五条（节选）　统计机构和统计人员依法独立行使统计调查、统计报告和统计监督的职权，任何单位和个人不得侵犯。
适用语境与禁止行为
-/
def check_09241ef1afe9_5 : Rule :=
  ⟨"统计机构和统计人员依法独立行使统计调查、统计报告和统计监督的职权", "任何单位和个人", "", "侵犯", .ban⟩
theorem rule_09241ef1afe9_5 (e : Evidence) :
    review check_09241ef1afe9_5 e = outcome check_09241ef1afe9_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_09241ef1afe9_5.context = .yes ∧ e.party check_09241ef1afe9_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09241ef1afe9_5.action = .yes ∧ qualification check_09241ef1afe9_5 e = .yes :=
  review_iff check_09241ef1afe9_5 e
example : tests check_09241ef1afe9_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第三条（节选）　选民或者选举单位都有权罢免自己选出的代表。
适用语境与行使权利
-/
def check_a0cea540447a_3 : Rule :=
  ⟨"选民或者选举单位都", "选民或者选举单位都", "", "罢免自己选出的代表", .right⟩
theorem rule_a0cea540447a_3 (e : Evidence) :
    review check_a0cea540447a_3 e = outcome check_a0cea540447a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0cea540447a_3.context = .yes ∧ e.party check_a0cea540447a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0cea540447a_3.action = .yes ∧ qualification check_a0cea540447a_3 e = .yes :=
  review_iff check_a0cea540447a_3 e
example : tests check_a0cea540447a_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第二条（节选）　在本市通航水域和国家授权管理的港口水域（以下统称管理水域）航行、停泊、作业的船舶，以及从事船舶修造、拆解、装卸、打捞等与水域环境有关作业活动的单位（以下统称有关作业单位）、个人，应当遵守本条例。
适用语境与履行义务
-/
def check_9a97b3fe4cc8_2 : Rule :=
  ⟨"在本市通航水域和国家授权管理的港口水域（以下统称管理水域）航行、停泊、作业的船舶，以及从事船舶修造、拆解、装卸、打捞等与水域环境有关作业活动的单位（以下统称有关作业单位）、个人", "在本市通航水域和国家授权管理的港口水域（以下统称管理水域）航行、停泊、作业的船舶，以及从事船舶修造、拆解、装卸、打捞等与水域环境有关作业活动的单位（以下统称有关作业单位）、个人", "", "遵守本条例", .duty⟩
theorem rule_9a97b3fe4cc8_2 (e : Evidence) :
    review check_9a97b3fe4cc8_2 e = outcome check_9a97b3fe4cc8_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a97b3fe4cc8_2.context = .yes ∧ e.party check_9a97b3fe4cc8_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a97b3fe4cc8_2.action = .yes ∧ qualification check_9a97b3fe4cc8_2 e = .yes :=
  review_iff check_9a97b3fe4cc8_2 e
example : tests check_9a97b3fe4cc8_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第二十条（节选）　内河船舶直接通往舷外的生活污水排放管路、阀门应当铅封或者盲断。
适用语境与履行义务
-/
def check_9a97b3fe4cc8_20 : Rule :=
  ⟨"内河船舶直接通往舷外的生活污水排放管路、阀门", "内河船舶直接通往舷外的生活污水排放管路、阀门", "", "铅封或者盲断", .duty⟩
theorem rule_9a97b3fe4cc8_20 (e : Evidence) :
    review check_9a97b3fe4cc8_20 e = outcome check_9a97b3fe4cc8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a97b3fe4cc8_20.context = .yes ∧ e.party check_9a97b3fe4cc8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a97b3fe4cc8_20.action = .yes ∧ qualification check_9a97b3fe4cc8_20 e = .yes :=
  review_iff check_9a97b3fe4cc8_20 e
example : tests check_9a97b3fe4cc8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第二十二条（节选）　船舶污染防治主管部门和生态环境、水务、绿化市容等行政管理部门应当对船舶水污染物的送交、接收、转运和处置实施联合监管。
适用语境与履行义务
-/
def check_9a97b3fe4cc8_22 : Rule :=
  ⟨"船舶污染防治主管部门和生态环境、水务、绿化市容等行政管理部门", "船舶污染防治主管部门和生态环境、水务、绿化市容等行政管理部门", "", "对船舶水污染物的送交、接收、转运和处置实施联合监管", .duty⟩
theorem rule_9a97b3fe4cc8_22 (e : Evidence) :
    review check_9a97b3fe4cc8_22 e = outcome check_9a97b3fe4cc8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a97b3fe4cc8_22.context = .yes ∧ e.party check_9a97b3fe4cc8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a97b3fe4cc8_22.action = .yes ∧ qualification check_9a97b3fe4cc8_22 e = .yes :=
  review_iff check_9a97b3fe4cc8_22 e
example : tests check_9a97b3fe4cc8_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第二十一条（节选）　监事不得由行业协会商会会长（理事长）、副会长（副理事长）、秘书长、常务理事、理事、财务工作人员兼任。
适用语境与禁止行为
-/
def check_3795c534d58a_21 : Rule :=
  ⟨"监事", "监事", "", "由行业协会商会会长（理事长）、副会长（副理事长）、秘书长、常务理事、理事、财务工作人员兼任", .ban⟩
theorem rule_3795c534d58a_21 (e : Evidence) :
    review check_3795c534d58a_21 e = outcome check_3795c534d58a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3795c534d58a_21.context = .yes ∧ e.party check_3795c534d58a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3795c534d58a_21.action = .yes ∧ qualification check_3795c534d58a_21 e = .yes :=
  review_iff check_3795c534d58a_21 e
example : tests check_3795c534d58a_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第五条（节选）　法律、法规、规章规定属于市、区人民政府职能部门承担的职责，市、区人民政府职能部门应当严格依法履行。
限定方式与履行义务
-/
def check_bc3d8a37042e_5 : Rule :=
  ⟨"法律、法规、规章规定属于市、区人民政府职能部门承担的职责", "市、区人民政府职能部门", "严格", "依法履行", .duty⟩
theorem rule_bc3d8a37042e_5 (e : Evidence) :
    review check_bc3d8a37042e_5 e = outcome check_bc3d8a37042e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc3d8a37042e_5.context = .yes ∧ e.party check_bc3d8a37042e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc3d8a37042e_5.action = .yes ∧ qualification check_bc3d8a37042e_5 e = .yes :=
  review_iff check_bc3d8a37042e_5 e
example : tests check_bc3d8a37042e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第四条（节选）　轨道交通企业执法人员应当取得执法身份证件，规范执法、文明执法。
适用语境与履行义务
-/
def check_a0188ff8101d_4 : Rule :=
  ⟨"轨道交通企业执法人员", "轨道交通企业执法人员", "", "取得执法身份证件，规范执法、文明执法", .duty⟩
theorem rule_a0188ff8101d_4 (e : Evidence) :
    review check_a0188ff8101d_4 e = outcome check_a0188ff8101d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0188ff8101d_4.context = .yes ∧ e.party check_a0188ff8101d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0188ff8101d_4.action = .yes ∧ qualification check_a0188ff8101d_4 e = .yes :=
  review_iff check_a0188ff8101d_4 e
example : tests check_a0188ff8101d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第三十三条（节选）　电力、供水、通信等相关单位应当保证轨道交通用电、用水、通信的需要，协助轨道交通企业保障轨道交通正常运营。
适用语境与履行义务
-/
def check_a0188ff8101d_33 : Rule :=
  ⟨"电力、供水、通信等相关单位", "电力、供水、通信等相关单位", "", "保证轨道交通用电、用水、通信的需要，协助轨道交通企业保障轨道交通正常运营", .duty⟩
theorem rule_a0188ff8101d_33 (e : Evidence) :
    review check_a0188ff8101d_33 e = outcome check_a0188ff8101d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0188ff8101d_33.context = .yes ∧ e.party check_a0188ff8101d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0188ff8101d_33.action = .yes ∧ qualification check_a0188ff8101d_33 e = .yes :=
  review_iff check_a0188ff8101d_33 e
example : tests check_a0188ff8101d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第八条（节选）　公交专用道上应当设置专用标志、标线，明示通行时间。
适用语境与履行义务
-/
def check_6554fedcb342_8 : Rule :=
  ⟨"公交专用道上", "公交专用道上", "", "设置专用标志、标线，明示通行时间", .duty⟩
theorem rule_6554fedcb342_8 (e : Evidence) :
    review check_6554fedcb342_8 e = outcome check_6554fedcb342_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6554fedcb342_8.context = .yes ∧ e.party check_6554fedcb342_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6554fedcb342_8.action = .yes ∧ qualification check_6554fedcb342_8 e = .yes :=
  review_iff check_6554fedcb342_8 e
example : tests check_6554fedcb342_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第十一条（节选）　规划国土资源行政管理部门应当结合交通影响评价意见，对该项目的建设工程设计方案进行审核。
适用语境与履行义务
-/
def check_6554fedcb342_11 : Rule :=
  ⟨"规划国土资源行政管理部门", "规划国土资源行政管理部门", "", "结合交通影响评价意见，对该项目的建设工程设计方案进行审核", .duty⟩
theorem rule_6554fedcb342_11 (e : Evidence) :
    review check_6554fedcb342_11 e = outcome check_6554fedcb342_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6554fedcb342_11.context = .yes ∧ e.party check_6554fedcb342_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6554fedcb342_11.action = .yes ∧ qualification check_6554fedcb342_11 e = .yes :=
  review_iff check_6554fedcb342_11 e
example : tests check_6554fedcb342_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第十三条（节选）　登记机构应当告知捐献人和执行人有关遗体捐献的程序与事项，指导填写表格，并颁发捐献卡和纪念证。
适用语境与履行义务
-/
def check_ab8a3b0368e8_13 : Rule :=
  ⟨"登记机构", "登记机构", "", "告知捐献人和执行人有关遗体捐献的程序与事项，指导填写表格，并颁发捐献卡和纪念证", .duty⟩
theorem rule_ab8a3b0368e8_13 (e : Evidence) :
    review check_ab8a3b0368e8_13 e = outcome check_ab8a3b0368e8_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab8a3b0368e8_13.context = .yes ∧ e.party check_ab8a3b0368e8_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab8a3b0368e8_13.action = .yes ∧ qualification check_ab8a3b0368e8_13 e = .yes :=
  review_iff check_ab8a3b0368e8_13 e
example : tests check_ab8a3b0368e8_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第三十一条（节选）　有防汛任务的部门和单位，应当在汛期建立防汛领导小组，实行防汛岗位责任制，负责本部门、本单位的防汛抢险工作。
适用语境与履行义务
-/
def check_80cb2a349fed_31 : Rule :=
  ⟨"有防汛任务的部门和单位", "有防汛任务的部门和单位", "", "在汛期建立防汛领导小组，实行防汛岗位责任制，负责本部门、本单位的防汛抢险工作", .duty⟩
theorem rule_80cb2a349fed_31 (e : Evidence) :
    review check_80cb2a349fed_31 e = outcome check_80cb2a349fed_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_80cb2a349fed_31.context = .yes ∧ e.party check_80cb2a349fed_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80cb2a349fed_31.action = .yes ∧ qualification check_80cb2a349fed_31 e = .yes :=
  review_iff check_80cb2a349fed_31 e
example : tests check_80cb2a349fed_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第十八条（节选）　提出协商议题的一方应当就议题的具体内容以及解决方案作出说明。
适用语境与履行义务
-/
def check_1a6e6038a7bd_18 : Rule :=
  ⟨"提出协商议题的一方", "提出协商议题的一方", "", "就议题的具体内容以及解决方案作出说明", .duty⟩
theorem rule_1a6e6038a7bd_18 (e : Evidence) :
    review check_1a6e6038a7bd_18 e = outcome check_1a6e6038a7bd_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a6e6038a7bd_18.context = .yes ∧ e.party check_1a6e6038a7bd_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a6e6038a7bd_18.action = .yes ∧ qualification check_1a6e6038a7bd_18 e = .yes :=
  review_iff check_1a6e6038a7bd_18 e
example : tests check_1a6e6038a7bd_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第二十五条（节选）　集体合同约定的劳动条件、劳动报酬等标准不得低于国家和市人民政府规定的最低标准。
适用语境与禁止行为
-/
def check_1a6e6038a7bd_25 : Rule :=
  ⟨"集体合同约定的劳动条件、劳动报酬等标准", "集体合同约定的劳动条件、劳动报酬等标准", "", "低于国家和市人民政府规定的最低标准", .ban⟩
theorem rule_1a6e6038a7bd_25 (e : Evidence) :
    review check_1a6e6038a7bd_25 e = outcome check_1a6e6038a7bd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a6e6038a7bd_25.context = .yes ∧ e.party check_1a6e6038a7bd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a6e6038a7bd_25.action = .yes ∧ qualification check_1a6e6038a7bd_25 e = .yes :=
  review_iff check_1a6e6038a7bd_25 e
example : tests check_1a6e6038a7bd_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第三十二条（节选）　依法订立的行业性、区域性集体合同对认可该集体合同的企业及其职工具有约束力，企业与其职工签订的集体合同及劳动合同中约定的劳动条件、劳动报酬等标准不得低于行业性、区域性集体合同约定的标准。
适用语境与禁止行为
-/
def check_1a6e6038a7bd_32 : Rule :=
  ⟨"依法订立的行业性、区域性集体合同对认可该集体合同的企业及其职工具有约束力", "企业与其职工签订的集体合同及劳动合同中约定的劳动条件、劳动报酬等标准", "", "低于行业性、区域性集体合同约定的标准", .ban⟩
theorem rule_1a6e6038a7bd_32 (e : Evidence) :
    review check_1a6e6038a7bd_32 e = outcome check_1a6e6038a7bd_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a6e6038a7bd_32.context = .yes ∧ e.party check_1a6e6038a7bd_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a6e6038a7bd_32.action = .yes ∧ qualification check_1a6e6038a7bd_32 e = .yes :=
  review_iff check_1a6e6038a7bd_32 e
example : tests check_1a6e6038a7bd_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第二十七条（节选）　在道路上停放非机动车，应当使用非机动车道路停放点。
适用语境与履行义务
-/
def check_6ce655c35f24_27 : Rule :=
  ⟨"在道路上停放非机动车", "在道路上停放非机动车", "", "使用非机动车道路停放点", .duty⟩
theorem rule_6ce655c35f24_27 (e : Evidence) :
    review check_6ce655c35f24_27 e = outcome check_6ce655c35f24_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ce655c35f24_27.context = .yes ∧ e.party check_6ce655c35f24_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ce655c35f24_27.action = .yes ∧ qualification check_6ce655c35f24_27 e = .yes :=
  review_iff check_6ce655c35f24_27 e
example : tests check_6ce655c35f24_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第四条（节选）　吸收与创新应当遵守保护知识产权的法律、法规以及我国加入或者签订的国际条约、协议。
适用语境与履行义务
-/
def check_c7d5c65f8696_4 : Rule :=
  ⟨"吸收与创新", "吸收与创新", "", "遵守保护知识产权的法律、法规以及我国加入或者签订的国际条约、协议", .duty⟩
theorem rule_c7d5c65f8696_4 (e : Evidence) :
    review check_c7d5c65f8696_4 e = outcome check_c7d5c65f8696_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7d5c65f8696_4.context = .yes ∧ e.party check_c7d5c65f8696_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7d5c65f8696_4.action = .yes ∧ qualification check_c7d5c65f8696_4 e = .yes :=
  review_iff check_c7d5c65f8696_4 e
example : tests check_c7d5c65f8696_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第六条（节选）　大型企业或者企业集团可以按照国家有关规定，设立吸收与创新基地，承担国家和本市重大技术装备或者吸收与创新的项目。
适用语境与选择办理
-/
def check_c7d5c65f8696_6 : Rule :=
  ⟨"大型企业或者企业集团", "大型企业或者企业集团", "", "按照国家有关规定，设立吸收与创新基地，承担国家和本市重大技术装备或者吸收与创新的项目", .choice⟩
theorem rule_c7d5c65f8696_6 (e : Evidence) :
    review check_c7d5c65f8696_6 e = outcome check_c7d5c65f8696_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7d5c65f8696_6.context = .yes ∧ e.party check_c7d5c65f8696_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7d5c65f8696_6.action = .yes ∧ qualification check_c7d5c65f8696_6 e = .yes :=
  review_iff check_c7d5c65f8696_6 e
example : tests check_c7d5c65f8696_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
