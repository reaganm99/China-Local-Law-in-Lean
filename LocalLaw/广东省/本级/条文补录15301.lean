import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第十五条（节选）　省人民政府及其有关部门、广州市人民政府及其有关部门应当制定并公布推动南沙产业发展政策，优化南沙产业结构，布局深海、深空、深地等新兴领域产业集群，科学谋划未来产业，重点发展集成电路与半导体、生物医药、商业航天、人工智能、新能源汽车与新型储能等战略性新兴产业，推进产业向数字化、网络化、智能化、绿色化发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c761efce7b55_15 : Rule :=
  ⟨"省人民政府及其有关部门、广州市人民政府及其有关部门", "省人民政府及其有关部门、广州市人民政府及其有关部门", "", "制定并公布推动南沙产业发展政策，优化南沙产业结构，布局深海、深空、深地等新兴领域产业集群，科学谋划未来产业，重点发展集成电路与半导体、生物医药、商业航天、人工智能、新能源汽车与新型储能等战略性新兴产业，推进产业向数字化、网络化、智能化、绿色化发展", .duty⟩
theorem rule_c761efce7b55_15 (e : Evidence) :
    review check_c761efce7b55_15 e = outcome check_c761efce7b55_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c761efce7b55_15.context = .yes ∧ e.party check_c761efce7b55_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c761efce7b55_15.action = .yes ∧ qualification check_c761efce7b55_15 e = .yes :=
  review_iff check_c761efce7b55_15 e
example : tests check_c761efce7b55_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第十九条（节选）　省人民政府有关部门应当推动制定天然气水合物产业配套政策和制度，建设天然气水合物勘查开发国家工程研究中心，促进南沙形成从海洋资源勘探、装备制造到工业应用的全产业链，打造全国天然气水合物研发和商业开发总部基地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c761efce7b55_19 : Rule :=
  ⟨"省人民政府有关部门", "省人民政府有关部门", "", "推动制定天然气水合物产业配套政策和制度，建设天然气水合物勘查开发国家工程研究中心，促进南沙形成从海洋资源勘探、装备制造到工业应用的全产业链，打造全国天然气水合物研发和商业开发总部基地", .duty⟩
theorem rule_c761efce7b55_19 (e : Evidence) :
    review check_c761efce7b55_19 e = outcome check_c761efce7b55_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c761efce7b55_19.context = .yes ∧ e.party check_c761efce7b55_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c761efce7b55_19.action = .yes ∧ qualification check_c761efce7b55_19 e = .yes :=
  review_iff check_c761efce7b55_19 e
example : tests check_c761efce7b55_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第二十四条（节选）　省人民政府及其有关部门、广州市人民政府及其有关部门应当支持南沙增强国际航运物流枢纽功能，加强“广东南沙”船籍港和智慧码头建设，发展多式联运和临港经济。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c761efce7b55_24 : Rule :=
  ⟨"省人民政府及其有关部门、广州市人民政府及其有关部门", "省人民政府及其有关部门、广州市人民政府及其有关部门", "", "支持南沙增强国际航运物流枢纽功能，加强“广东南沙”船籍港和智慧码头建设，发展多式联运和临港经济", .duty⟩
theorem rule_c761efce7b55_24 (e : Evidence) :
    review check_c761efce7b55_24 e = outcome check_c761efce7b55_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c761efce7b55_24.context = .yes ∧ e.party check_c761efce7b55_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c761efce7b55_24.action = .yes ∧ qualification check_c761efce7b55_24 e = .yes :=
  review_iff check_c761efce7b55_24 e
example : tests check_c761efce7b55_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三十八条（节选）　港澳医疗卫生服务提供主体可以在南沙按照规定以独资、合资、合作方式设置医疗机构。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c761efce7b55_38 : Rule :=
  ⟨"港澳医疗卫生服务提供主体", "港澳医疗卫生服务提供主体", "", "在南沙按照规定以独资、合资、合作方式设置医疗机构", .choice⟩
theorem rule_c761efce7b55_38 (e : Evidence) :
    review check_c761efce7b55_38 e = outcome check_c761efce7b55_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_c761efce7b55_38.context = .yes ∧ e.party check_c761efce7b55_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c761efce7b55_38.action = .yes ∧ qualification check_c761efce7b55_38 e = .yes :=
  review_iff check_c761efce7b55_38 e
example : tests check_c761efce7b55_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第三条（节选）　发展中医药事业应当遵循中医药发展规律，传承精华，守正创新，坚持中西医并重，促进中西医结合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5727a6fbf98_3 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，传承精华，守正创新，坚持中西医并重，促进中西医结合", .duty⟩
theorem rule_a5727a6fbf98_3 (e : Evidence) :
    review check_a5727a6fbf98_3 e = outcome check_a5727a6fbf98_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5727a6fbf98_3.context = .yes ∧ e.party check_a5727a6fbf98_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5727a6fbf98_3.action = .yes ∧ qualification check_a5727a6fbf98_3 e = .yes :=
  review_iff check_a5727a6fbf98_3 e
example : tests check_a5727a6fbf98_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第十三条（节选）　经考试取得医师资格的中医医师按照国家规定，经培训、考核合格后，可以在执业活动中采用与其专业相关的现代科学技术方法，并保持和发挥中医药特色和优势。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5727a6fbf98_13 : Rule :=
  ⟨"经考试取得医师资格的中医医师按照国家规定，经培训、考核合格后，", "本分句依上下文确定的适用主体", "", "在执业活动中采用与其专业相关的现代科学技术方法，并保持和发挥中医药特色和优势", .choice⟩
theorem rule_a5727a6fbf98_13 (e : Evidence) :
    review check_a5727a6fbf98_13 e = outcome check_a5727a6fbf98_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5727a6fbf98_13.context = .yes ∧ e.party check_a5727a6fbf98_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5727a6fbf98_13.action = .yes ∧ qualification check_a5727a6fbf98_13 e = .yes :=
  review_iff check_a5727a6fbf98_13 e
example : tests check_a5727a6fbf98_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第三十五条（节选）　中医药职称评定应当遵循中医药人才成长规律和评价特点，将中医药学才能、医德医风作为中医药人才主要评价标准，将业务能力和工作实绩作为中医医师主要评价内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5727a6fbf98_35 : Rule :=
  ⟨"中医药职称评定", "本分句依上下文确定的适用主体", "", "遵循中医药人才成长规律和评价特点，将中医药学才能、医德医风作为中医药人才主要评价标准，将业务能力和工作实绩作为中医医师主要评价内容", .duty⟩
theorem rule_a5727a6fbf98_35 (e : Evidence) :
    review check_a5727a6fbf98_35 e = outcome check_a5727a6fbf98_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5727a6fbf98_35.context = .yes ∧ e.party check_a5727a6fbf98_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5727a6fbf98_35.action = .yes ∧ qualification check_a5727a6fbf98_35 e = .yes :=
  review_iff check_a5727a6fbf98_35 e
example : tests check_a5727a6fbf98_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第三十八条（节选）　地级以上市人民政府应当支持运用现代科学技术和传统中医药研究方法，开展中医药基础理论和辨证论治方法的科学研究；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5727a6fbf98_38 : Rule :=
  ⟨"地级以上市人民政府", "地级以上市人民政府", "", "支持运用现代科学技术和传统中医药研究方法，开展中医药基础理论和辨证论治方法的科学研究", .duty⟩
theorem rule_a5727a6fbf98_38 (e : Evidence) :
    review check_a5727a6fbf98_38 e = outcome check_a5727a6fbf98_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5727a6fbf98_38.context = .yes ∧ e.party check_a5727a6fbf98_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5727a6fbf98_38.action = .yes ∧ qualification check_a5727a6fbf98_38 e = .yes :=
  review_iff check_a5727a6fbf98_38 e
example : tests check_a5727a6fbf98_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第四十七条（节选）　地级以上市人民政府医疗保障主管部门按照国家和省的有关规定制定基本医疗保险支付等医保政策，应当注重发挥中医药优势，落实对中医药的倾斜政策。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5727a6fbf98_47 : Rule :=
  ⟨"地级以上市人民政府医疗保障主管部门按照国家和省的有关规定制定基本医疗保险支付等医保政策，", "本分句依上下文确定的适用主体", "", "注重发挥中医药优势，落实对中医药的倾斜政策", .duty⟩
theorem rule_a5727a6fbf98_47 (e : Evidence) :
    review check_a5727a6fbf98_47 e = outcome check_a5727a6fbf98_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5727a6fbf98_47.context = .yes ∧ e.party check_a5727a6fbf98_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5727a6fbf98_47.action = .yes ∧ qualification check_a5727a6fbf98_47 e = .yes :=
  review_iff check_a5727a6fbf98_47 e
example : tests check_a5727a6fbf98_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第九条（节选）　失去使用价值的产品、影响人体健康和危及人身、财产安全的产品，不得销售，并应予以销毁。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8eac5d407c67_9 : Rule :=
  ⟨"失去使用价值的产品、影响人体健康和危及人身、财产安全的产品，", "本分句依上下文确定的适用主体", "", "销售，并应予以销毁", .ban⟩
theorem rule_8eac5d407c67_9 (e : Evidence) :
    review check_8eac5d407c67_9 e = outcome check_8eac5d407c67_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eac5d407c67_9.context = .yes ∧ e.party check_8eac5d407c67_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eac5d407c67_9.action = .yes ∧ qualification check_8eac5d407c67_9 e = .yes :=
  review_iff check_8eac5d407c67_9 e
example : tests check_8eac5d407c67_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第二十四条（节选）　行政执法人员对当事人正当的技术秘密和商业秘密，应当保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8eac5d407c67_24 : Rule :=
  ⟨"行政执法人员对当事人正当的技术秘密和商业秘密，", "本分句依上下文确定的适用主体", "", "保密", .duty⟩
theorem rule_8eac5d407c67_24 (e : Evidence) :
    review check_8eac5d407c67_24 e = outcome check_8eac5d407c67_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eac5d407c67_24.context = .yes ∧ e.party check_8eac5d407c67_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eac5d407c67_24.action = .yes ∧ qualification check_8eac5d407c67_24 e = .yes :=
  review_iff check_8eac5d407c67_24 e
example : tests check_8eac5d407c67_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第十二条（节选）　县级以上人民政府应当支持科研平台建设，促进科技人才培养。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e065a9c9c60c_12 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "支持科研平台建设，促进科技人才培养", .duty⟩
theorem rule_e065a9c9c60c_12 (e : Evidence) :
    review check_e065a9c9c60c_12 e = outcome check_e065a9c9c60c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e065a9c9c60c_12.context = .yes ∧ e.party check_e065a9c9c60c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e065a9c9c60c_12.action = .yes ∧ qualification check_e065a9c9c60c_12 e = .yes :=
  review_iff check_e065a9c9c60c_12 e
example : tests check_e065a9c9c60c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第三十六条（节选）　发生涉及人数较多、影响较大的集体协商争议，各级人民政府应当统筹协调人力资源社会保障、公安、司法行政、国有资产监督管理机构等有关部门，会同地方总工会、企业方面代表组织共同协调处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc12a371715c_36 : Rule :=
  ⟨"发生涉及人数较多、影响较大的集体协商争议", "各级人民政府", "", "统筹协调人力资源社会保障、公安、司法行政、国有资产监督管理机构等有关部门，会同地方总工会、企业方面代表组织共同协调处理", .duty⟩
theorem rule_bc12a371715c_36 (e : Evidence) :
    review check_bc12a371715c_36 e = outcome check_bc12a371715c_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc12a371715c_36.context = .yes ∧ e.party check_bc12a371715c_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc12a371715c_36.action = .yes ∧ qualification check_bc12a371715c_36 e = .yes :=
  review_iff check_bc12a371715c_36 e
example : tests check_bc12a371715c_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第二十八条（节选）　省人民政府交通运输主管部门根据国家的委托，可以组织或者参与地方铁路建设工程质量事故调查。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa3c24ee55fb_28 : Rule :=
  ⟨"省人民政府交通运输主管部门根据国家的委托，", "本分句依上下文确定的适用主体", "", "组织或者参与地方铁路建设工程质量事故调查", .choice⟩
theorem rule_aa3c24ee55fb_28 (e : Evidence) :
    review check_aa3c24ee55fb_28 e = outcome check_aa3c24ee55fb_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa3c24ee55fb_28.context = .yes ∧ e.party check_aa3c24ee55fb_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa3c24ee55fb_28.action = .yes ∧ qualification check_aa3c24ee55fb_28 e = .yes :=
  review_iff check_aa3c24ee55fb_28 e
example : tests check_aa3c24ee55fb_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第十条（节选）　搜救力量在参与海上搜救行动中获取的相关信息，应当依法予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_336f6937fc80_10 : Rule :=
  ⟨"搜救力量在参与海上搜救行动中获取的相关信息，", "本分句依上下文确定的适用主体", "依法", "予以保密", .duty⟩
theorem rule_336f6937fc80_10 (e : Evidence) :
    review check_336f6937fc80_10 e = outcome check_336f6937fc80_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_336f6937fc80_10.context = .yes ∧ e.party check_336f6937fc80_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_336f6937fc80_10.action = .yes ∧ qualification check_336f6937fc80_10 e = .yes :=
  review_iff check_336f6937fc80_10 e
example : tests check_336f6937fc80_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第十五条（节选）　在港澳水域参与海上搜救行动的本省船舶、飞行器救起的遇险人员，应当按照港澳搜救机构的要求进行移交；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_336f6937fc80_15 : Rule :=
  ⟨"在港澳水域参与海上搜救行动的本省船舶、飞行器救起的遇险人员，", "本分句依上下文确定的适用主体", "", "按照港澳搜救机构的要求进行移交", .duty⟩
theorem rule_336f6937fc80_15 (e : Evidence) :
    review check_336f6937fc80_15 e = outcome check_336f6937fc80_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_336f6937fc80_15.context = .yes ∧ e.party check_336f6937fc80_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_336f6937fc80_15.action = .yes ∧ qualification check_336f6937fc80_15 e = .yes :=
  review_iff check_336f6937fc80_15 e
example : tests check_336f6937fc80_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第十六条（节选）　公安、民政、卫生健康、海警、港澳事务、外事等有关单位应当按照职责及时做好海上搜救行动中遇险人员的身份识别、医疗救助、生活保障、遗体处置等善后工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_336f6937fc80_16 : Rule :=
  ⟨"公安、民政、卫生健康、海警、港澳事务、外事等有关单位", "公安、民政、卫生健康、海警、港澳事务、外事等有关单位", "", "按照职责及时做好海上搜救行动中遇险人员的身份识别、医疗救助、生活保障、遗体处置等善后工作", .duty⟩
theorem rule_336f6937fc80_16 (e : Evidence) :
    review check_336f6937fc80_16 e = outcome check_336f6937fc80_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_336f6937fc80_16.context = .yes ∧ e.party check_336f6937fc80_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_336f6937fc80_16.action = .yes ∧ qualification check_336f6937fc80_16 e = .yes :=
  review_iff check_336f6937fc80_16 e
example : tests check_336f6937fc80_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第二条（节选）　公民对国家机关和国家工作人员的违纪、违法和犯罪行为有举报的权利和义务，任何单位和个人不得压制和阻碍。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_faca61ffbb45_2 : Rule :=
  ⟨"公民对国家机关和国家工作人员的违纪、违法和犯罪行为有举报的权利和义务", "任何单位和个人", "", "压制和阻碍", .ban⟩
theorem rule_faca61ffbb45_2 (e : Evidence) :
    review check_faca61ffbb45_2 e = outcome check_faca61ffbb45_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_faca61ffbb45_2.context = .yes ∧ e.party check_faca61ffbb45_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_faca61ffbb45_2.action = .yes ∧ qualification check_faca61ffbb45_2 e = .yes :=
  review_iff check_faca61ffbb45_2 e
example : tests check_faca61ffbb45_2 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第七条（节选）　举报机构对受理举报的案件应当自结案之日起一个月内将调查情况或处理结果告知举报人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_faca61ffbb45_7 : Rule :=
  ⟨"举报机构对受理举报的案件", "本分句依上下文确定的适用主体", "", "自结案之日起一个月内将调查情况或处理结果告知举报人", .duty⟩
theorem rule_faca61ffbb45_7 (e : Evidence) :
    review check_faca61ffbb45_7 e = outcome check_faca61ffbb45_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_faca61ffbb45_7.context = .yes ∧ e.party check_faca61ffbb45_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_faca61ffbb45_7.action = .yes ∧ qualification check_faca61ffbb45_7 e = .yes :=
  review_iff check_faca61ffbb45_7 e
example : tests check_faca61ffbb45_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d24018170ace2184f2c
原文节选
第十一条（节选）　县级以上人民政府绿化委员会应当对本行政区域内单位和个人的义务植树情况登记造册，建立义务植树登记卡制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e41fec5872eb_11 : Rule :=
  ⟨"县级以上人民政府绿化委员会", "县级以上人民政府绿化委员会", "", "对本行政区域内单位和个人的义务植树情况登记造册，建立义务植树登记卡制度", .duty⟩
theorem rule_e41fec5872eb_11 (e : Evidence) :
    review check_e41fec5872eb_11 e = outcome check_e41fec5872eb_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e41fec5872eb_11.context = .yes ∧ e.party check_e41fec5872eb_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e41fec5872eb_11.action = .yes ∧ qualification check_e41fec5872eb_11 e = .yes :=
  review_iff check_e41fec5872eb_11 e
example : tests check_e41fec5872eb_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第十二条（节选）　新建、改建、扩建居民住宅区，应当按照有关规定、标准，规划和建设配套公共文化设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_984b277318d8_12 : Rule :=
  ⟨"新建、改建、扩建居民住宅区，", "本分句依上下文确定的适用主体", "", "按照有关规定、标准，规划和建设配套公共文化设施", .duty⟩
theorem rule_984b277318d8_12 (e : Evidence) :
    review check_984b277318d8_12 e = outcome check_984b277318d8_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_984b277318d8_12.context = .yes ∧ e.party check_984b277318d8_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_984b277318d8_12.action = .yes ∧ qualification check_984b277318d8_12 e = .yes :=
  review_iff check_984b277318d8_12 e
example : tests check_984b277318d8_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第十四条（节选）　公路养护应当积极推向市场，实行管理和养护相分离。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_98c9515980b5_14 : Rule :=
  ⟨"公路养护", "本分句依上下文确定的适用主体", "", "积极推向市场，实行管理和养护相分离", .duty⟩
theorem rule_98c9515980b5_14 (e : Evidence) :
    review check_98c9515980b5_14 e = outcome check_98c9515980b5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_98c9515980b5_14.context = .yes ∧ e.party check_98c9515980b5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_98c9515980b5_14.action = .yes ∧ qualification check_98c9515980b5_14 e = .yes :=
  review_iff check_98c9515980b5_14 e
example : tests check_98c9515980b5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第四十七条（节选）　县级以上人民政府教育、财政、人力资源社会保障、卫生健康、民政等行政主管部门应当完善人才培养扶持政策，将养老服务专业人才培养纳入高等教育、职业教育、继续教育和职业技能培训体系，鼓励和支持高等学校、职业学校、技工学校和培训机构设置老年医学、中医药健康养老、康复、护理、社会工作等养老服务相关专业或者培训项目，在养老服务组织、医疗卫生机构设立教学实习基地，培养养老服务专业人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5097f06455cc_47 : Rule :=
  ⟨"县级以上人民政府教育、财政、人力资源社会保障、卫生健康、民政等行政主管部门", "县级以上人民政府教育、财政、人力资源社会保障、卫生健康、民政等行政主管部门", "", "完善人才培养扶持政策，将养老服务专业人才培养纳入高等教育、职业教育、继续教育和职业技能培训体系，鼓励和支持高等学校、职业学校、技工学校和培训机构设置老年医学、中医药健康养老、康复、护理、社会工作等养老服务相关专业或者培训项目，在养老服务组织、医疗卫生机构设立教学实习基地，培养养老服务专业人才", .duty⟩
theorem rule_5097f06455cc_47 (e : Evidence) :
    review check_5097f06455cc_47 e = outcome check_5097f06455cc_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_5097f06455cc_47.context = .yes ∧ e.party check_5097f06455cc_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5097f06455cc_47.action = .yes ∧ qualification check_5097f06455cc_47 e = .yes :=
  review_iff check_5097f06455cc_47 e
example : tests check_5097f06455cc_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第十七条（节选）　省、地级以上市人民政府发展改革、科技主管部门应当推动重大科研基础设施与大型科研仪器向制造业企业开放共享，支持科研机构、高等学校与制造业企业开展合作研发。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c2d48c4bdde_17 : Rule :=
  ⟨"省、地级以上市人民政府发展改革、科技主管部门", "省、地级以上市人民政府发展改革、科技主管部门", "", "推动重大科研基础设施与大型科研仪器向制造业企业开放共享，支持科研机构、高等学校与制造业企业开展合作研发", .duty⟩
theorem rule_6c2d48c4bdde_17 (e : Evidence) :
    review check_6c2d48c4bdde_17 e = outcome check_6c2d48c4bdde_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c2d48c4bdde_17.context = .yes ∧ e.party check_6c2d48c4bdde_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c2d48c4bdde_17.action = .yes ∧ qualification check_6c2d48c4bdde_17 e = .yes :=
  review_iff check_6c2d48c4bdde_17 e
example : tests check_6c2d48c4bdde_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第二十五条（节选）　县级人民政府农业农村主管部门或者动物卫生监督机构应当派工作人员，在入省动物指定通道、输入无疫区动物及动物产品指定通道依法设立的现有检查站执行查验任务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6697d04bee62_25 : Rule :=
  ⟨"县级人民政府农业农村主管部门或者动物卫生监督机构", "县级人民政府农业农村主管部门或者动物卫生监督机构", "", "派工作人员，在入省动物指定通道、输入无疫区动物及动物产品指定通道依法设立的现有检查站执行查验任务", .duty⟩
theorem rule_6697d04bee62_25 (e : Evidence) :
    review check_6697d04bee62_25 e = outcome check_6697d04bee62_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6697d04bee62_25.context = .yes ∧ e.party check_6697d04bee62_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6697d04bee62_25.action = .yes ∧ qualification check_6697d04bee62_25 e = .yes :=
  review_iff check_6697d04bee62_25 e
example : tests check_6697d04bee62_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第二十七条（节选）　生猪运输途中，不得销售、调换或者无正当理由转运。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6697d04bee62_27 : Rule :=
  ⟨"生猪运输途中，", "本分句依上下文确定的适用主体", "", "销售、调换或者无正当理由转运", .ban⟩
theorem rule_6697d04bee62_27 (e : Evidence) :
    review check_6697d04bee62_27 e = outcome check_6697d04bee62_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_6697d04bee62_27.context = .yes ∧ e.party check_6697d04bee62_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6697d04bee62_27.action = .yes ∧ qualification check_6697d04bee62_27 e = .yes :=
  review_iff check_6697d04bee62_27 e
example : tests check_6697d04bee62_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第三十五条（节选）　人力资源社会保障行政部门应当为举报人保密；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65bb8addd3c0_35 : Rule :=
  ⟨"人力资源社会保障行政部门", "人力资源社会保障行政部门", "", "为举报人保密", .duty⟩
theorem rule_65bb8addd3c0_35 (e : Evidence) :
    review check_65bb8addd3c0_35 e = outcome check_65bb8addd3c0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_65bb8addd3c0_35.context = .yes ∧ e.party check_65bb8addd3c0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65bb8addd3c0_35.action = .yes ∧ qualification check_65bb8addd3c0_35 e = .yes :=
  review_iff check_65bb8addd3c0_35 e
example : tests check_65bb8addd3c0_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第十四条（节选）　化妆品生产企业采购化妆品原料、直接接触化妆品的容器和包装材料，应当建立并执行进货检查验收制度，审验供货商的经营资格，验明产品合格证明、产品标识和检验报告，并建立产品进货台账，记录产品名称、规格、数量、生产批号、供货商名称、地址以及联系方式、进货日期等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_da649505dfcc_14 : Rule :=
  ⟨"化妆品生产企业采购化妆品原料、直接接触化妆品的容器和包装材料，", "本分句依上下文确定的适用主体", "", "建立并执行进货检查验收制度，审验供货商的经营资格，验明产品合格证明、产品标识和检验报告，并建立产品进货台账，记录产品名称、规格、数量、生产批号、供货商名称、地址以及联系方式、进货日期等内容", .duty⟩
theorem rule_da649505dfcc_14 (e : Evidence) :
    review check_da649505dfcc_14 e = outcome check_da649505dfcc_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_da649505dfcc_14.context = .yes ∧ e.party check_da649505dfcc_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da649505dfcc_14.action = .yes ∧ qualification check_da649505dfcc_14 e = .yes :=
  review_iff check_da649505dfcc_14 e
example : tests check_da649505dfcc_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第八条（节选）　医疗卫生机构和医疗废物集中处置单位制定的医疗废物管理制度应当报所在地县级人民政府卫生行政主管部门和环境保护行政主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ea226a6781a_8 : Rule :=
  ⟨"医疗卫生机构和医疗废物集中处置单位制定的医疗废物管理制度", "医疗卫生机构和医疗废物集中处置单位制定的医疗废物管理制度", "", "报所在地县级人民政府卫生行政主管部门和环境保护行政主管部门备案", .duty⟩
theorem rule_2ea226a6781a_8 (e : Evidence) :
    review check_2ea226a6781a_8 e = outcome check_2ea226a6781a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ea226a6781a_8.context = .yes ∧ e.party check_2ea226a6781a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ea226a6781a_8.action = .yes ∧ qualification check_2ea226a6781a_8 e = .yes :=
  review_iff check_2ea226a6781a_8 e
example : tests check_2ea226a6781a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第二十一条（节选）　医疗卫生机构应当使用符合国家标准的医疗废物专用包装物、容器；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ea226a6781a_21 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "使用符合国家标准的医疗废物专用包装物、容器", .duty⟩
theorem rule_2ea226a6781a_21 (e : Evidence) :
    review check_2ea226a6781a_21 e = outcome check_2ea226a6781a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ea226a6781a_21.context = .yes ∧ e.party check_2ea226a6781a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ea226a6781a_21.action = .yes ∧ qualification check_2ea226a6781a_21 e = .yes :=
  review_iff check_2ea226a6781a_21 e
example : tests check_2ea226a6781a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文节选
第三条（节选）　危险货物道路运输及相关活动的安全管理，应当坚持安全第一、预防为主、综合治理、兼顾效率的原则，构建分工明确、协同共治的安全监管体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65a54c1eeb4b_3 : Rule :=
  ⟨"危险货物道路运输及相关活动的安全管理，", "本分句依上下文确定的适用主体", "", "坚持安全第一、预防为主、综合治理、兼顾效率的原则，构建分工明确、协同共治的安全监管体系", .duty⟩
theorem rule_65a54c1eeb4b_3 (e : Evidence) :
    review check_65a54c1eeb4b_3 e = outcome check_65a54c1eeb4b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_65a54c1eeb4b_3.context = .yes ∧ e.party check_65a54c1eeb4b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65a54c1eeb4b_3.action = .yes ∧ qualification check_65a54c1eeb4b_3 e = .yes :=
  review_iff check_65a54c1eeb4b_3 e
example : tests check_65a54c1eeb4b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第三十一条（节选）　对有走私或者经营无合法来源证明进口货物、物品等违法犯罪记录的单位和个人，有关部门应当依照有关法律、法规或者国家规定列入严重失信主体名单，依法实施失信惩戒。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_88046a98248f_31 : Rule :=
  ⟨"对有走私或者经营无合法来源证明进口货物、物品等违法犯罪记录的单位和个人", "有关部门", "", "依照有关法律、法规或者国家规定列入严重失信主体名单，依法实施失信惩戒", .duty⟩
theorem rule_88046a98248f_31 (e : Evidence) :
    review check_88046a98248f_31 e = outcome check_88046a98248f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_88046a98248f_31.context = .yes ∧ e.party check_88046a98248f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88046a98248f_31.action = .yes ∧ qualification check_88046a98248f_31 e = .yes :=
  review_iff check_88046a98248f_31 e
example : tests check_88046a98248f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第四条（节选）　司法鉴定机构、司法鉴定人开展鉴定执业活动应当遵守法律、法规，恪守职业道德和执业纪律，遵从技术操作规范，接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30a0141263f9_4 : Rule :=
  ⟨"司法鉴定机构、司法鉴定人开展鉴定执业活动", "司法鉴定机构、司法鉴定人开展鉴定执业活动", "", "遵守法律、法规，恪守职业道德和执业纪律，遵从技术操作规范，接受社会监督", .duty⟩
theorem rule_30a0141263f9_4 (e : Evidence) :
    review check_30a0141263f9_4 e = outcome check_30a0141263f9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_30a0141263f9_4.context = .yes ∧ e.party check_30a0141263f9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30a0141263f9_4.action = .yes ∧ qualification check_30a0141263f9_4 e = .yes :=
  review_iff check_30a0141263f9_4 e
example : tests check_30a0141263f9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第十五条（节选）　司法鉴定机构可以根据需要招用鉴定辅助人员。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30a0141263f9_15 : Rule :=
  ⟨"司法鉴定机构", "司法鉴定机构", "", "根据需要招用鉴定辅助人员", .choice⟩
theorem rule_30a0141263f9_15 (e : Evidence) :
    review check_30a0141263f9_15 e = outcome check_30a0141263f9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_30a0141263f9_15.context = .yes ∧ e.party check_30a0141263f9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30a0141263f9_15.action = .yes ∧ qualification check_30a0141263f9_15 e = .yes :=
  review_iff check_30a0141263f9_15 e
example : tests check_30a0141263f9_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第十七条（节选）　商事登记申请人申请登记时，应当提交住所、经营场所使用证明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9722add26f57_17 : Rule :=
  ⟨"商事登记申请人申请登记时，", "本分句依上下文确定的适用主体", "", "提交住所、经营场所使用证明", .duty⟩
theorem rule_9722add26f57_17 (e : Evidence) :
    review check_9722add26f57_17 e = outcome check_9722add26f57_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_17.context = .yes ∧ e.party check_9722add26f57_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_17.action = .yes ∧ qualification check_9722add26f57_17 e = .yes :=
  review_iff check_9722add26f57_17 e
example : tests check_9722add26f57_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第四十条（节选）　商事主体登记事项发生变化的，应当自变更决议或者决定作出之日起三十日内向登记机关申请变更登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9722add26f57_40 : Rule :=
  ⟨"商事主体登记事项发生变化的，", "本分句依上下文确定的适用主体", "", "自变更决议或者决定作出之日起三十日内向登记机关申请变更登记", .duty⟩
theorem rule_9722add26f57_40 (e : Evidence) :
    review check_9722add26f57_40 e = outcome check_9722add26f57_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_40.context = .yes ∧ e.party check_9722add26f57_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_40.action = .yes ∧ qualification check_9722add26f57_40 e = .yes :=
  review_iff check_9722add26f57_40 e
example : tests check_9722add26f57_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第六十一条（节选）　商事主体被吊销营业执照、责令关闭，其法定代表人或者负责人负有个人责任的，自该商事主体被吊销营业执照、责令关闭之日起三年内不得担任其他企业法定代表人或者负责人。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9722add26f57_61 : Rule :=
  ⟨"商事主体被吊销营业执照、责令关闭，其法定代表人或者负责人负有个人责任的，自该商事主体被吊销营业执照、责令关闭之日起三年内", "本分句依上下文确定的适用主体", "", "担任其他企业法定代表人或者负责人", .ban⟩
theorem rule_9722add26f57_61 (e : Evidence) :
    review check_9722add26f57_61 e = outcome check_9722add26f57_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_9722add26f57_61.context = .yes ∧ e.party check_9722add26f57_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9722add26f57_61.action = .yes ∧ qualification check_9722add26f57_61 e = .yes :=
  review_iff check_9722add26f57_61 e
example : tests check_9722add26f57_61 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第十八条（节选）　城市规划行政主管部门应当建立控制性详细规划档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dca7ece526e2_18 : Rule :=
  ⟨"城市规划行政主管部门", "城市规划行政主管部门", "", "建立控制性详细规划档案", .duty⟩
theorem rule_dca7ece526e2_18 (e : Evidence) :
    review check_dca7ece526e2_18 e = outcome check_dca7ece526e2_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_dca7ece526e2_18.context = .yes ∧ e.party check_dca7ece526e2_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dca7ece526e2_18.action = .yes ∧ qualification check_dca7ece526e2_18 e = .yes :=
  review_iff check_dca7ece526e2_18 e
example : tests check_dca7ece526e2_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第二十四条（节选）　树木修剪应当按照相关标准和技术规范进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1048d414593e_24 : Rule :=
  ⟨"树木修剪", "本分句依上下文确定的适用主体", "", "按照相关标准和技术规范进行", .duty⟩
theorem rule_1048d414593e_24 (e : Evidence) :
    review check_1048d414593e_24 e = outcome check_1048d414593e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1048d414593e_24.context = .yes ∧ e.party check_1048d414593e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1048d414593e_24.action = .yes ∧ qualification check_1048d414593e_24 e = .yes :=
  review_iff check_1048d414593e_24 e
example : tests check_1048d414593e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第二十八条（节选）　砍伐城市树木应当按照国家有关规定补植树木或者采取其他补救措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1048d414593e_28 : Rule :=
  ⟨"砍伐城市树木", "本分句依上下文确定的适用主体", "", "按照国家有关规定补植树木或者采取其他补救措施", .duty⟩
theorem rule_1048d414593e_28 (e : Evidence) :
    review check_1048d414593e_28 e = outcome check_1048d414593e_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_1048d414593e_28.context = .yes ∧ e.party check_1048d414593e_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1048d414593e_28.action = .yes ∧ qualification check_1048d414593e_28 e = .yes :=
  review_iff check_1048d414593e_28 e
example : tests check_1048d414593e_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第十条（节选）　基本农田保护区经依法划定后，任何单位和个人不得擅自改变或者占用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d307a6cf9f1_10 : Rule :=
  ⟨"基本农田保护区经依法划定后", "任何单位和个人", "擅自", "改变或者占用", .ban⟩
theorem rule_7d307a6cf9f1_10 (e : Evidence) :
    review check_7d307a6cf9f1_10 e = outcome check_7d307a6cf9f1_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d307a6cf9f1_10.context = .yes ∧ e.party check_7d307a6cf9f1_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d307a6cf9f1_10.action = .yes ∧ qualification check_7d307a6cf9f1_10 e = .yes :=
  review_iff check_7d307a6cf9f1_10 e
example : tests check_7d307a6cf9f1_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第二十三条（节选）　省人民政府生态环境主管部门可以会同有关主管部门，制定本省挥发性有机物技术规范。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2365ca7868c5_23 : Rule :=
  ⟨"省人民政府生态环境主管部门", "省人民政府生态环境主管部门", "", "会同有关主管部门，制定本省挥发性有机物技术规范", .choice⟩
theorem rule_2365ca7868c5_23 (e : Evidence) :
    review check_2365ca7868c5_23 e = outcome check_2365ca7868c5_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2365ca7868c5_23.context = .yes ∧ e.party check_2365ca7868c5_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2365ca7868c5_23.action = .yes ∧ qualification check_2365ca7868c5_23 e = .yes :=
  review_iff check_2365ca7868c5_23 e
example : tests check_2365ca7868c5_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第二十四条（节选）　新建、改建、扩建排放挥发性有机物的建设项目，应当使用污染防治先进可行技术。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2365ca7868c5_24 : Rule :=
  ⟨"新建、改建、扩建排放挥发性有机物的建设项目，", "本分句依上下文确定的适用主体", "", "使用污染防治先进可行技术", .duty⟩
theorem rule_2365ca7868c5_24 (e : Evidence) :
    review check_2365ca7868c5_24 e = outcome check_2365ca7868c5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2365ca7868c5_24.context = .yes ∧ e.party check_2365ca7868c5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2365ca7868c5_24.action = .yes ∧ qualification check_2365ca7868c5_24 e = .yes :=
  review_iff check_2365ca7868c5_24 e
example : tests check_2365ca7868c5_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第二十九条（节选）　科学教育、医疗保健、餐饮住宿、娱乐购物、文化体育、交通运输等公共场所建筑物以及办公楼、居民住宅的室内装修，应当选用符合国家有关规范和标准的建筑和装饰材料，鼓励选用绿色环保材料，预防和控制室内环境污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2365ca7868c5_29 : Rule :=
  ⟨"科学教育、医疗保健、餐饮住宿、娱乐购物、文化体育、交通运输等公共场所建筑物以及办公楼、居民住宅的室内装修，", "本分句依上下文确定的适用主体", "", "选用符合国家有关规范和标准的建筑和装饰材料，鼓励选用绿色环保材料，预防和控制室内环境污染", .duty⟩
theorem rule_2365ca7868c5_29 (e : Evidence) :
    review check_2365ca7868c5_29 e = outcome check_2365ca7868c5_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2365ca7868c5_29.context = .yes ∧ e.party check_2365ca7868c5_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2365ca7868c5_29.action = .yes ∧ qualification check_2365ca7868c5_29 e = .yes :=
  review_iff check_2365ca7868c5_29 e
example : tests check_2365ca7868c5_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第三十四条（节选）　公安机关交通管理部门在机动车注册登记时，应当通过国务院生态环境主管部门认可的机动车环保信息公开系统，确定车辆的排放检验信息，并现场抽查车辆有无排放控制系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2365ca7868c5_34 : Rule :=
  ⟨"公安机关交通管理部门在机动车注册登记时，", "本分句依上下文确定的适用主体", "", "通过国务院生态环境主管部门认可的机动车环保信息公开系统，确定车辆的排放检验信息，并现场抽查车辆有无排放控制系统", .duty⟩
theorem rule_2365ca7868c5_34 (e : Evidence) :
    review check_2365ca7868c5_34 e = outcome check_2365ca7868c5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_2365ca7868c5_34.context = .yes ∧ e.party check_2365ca7868c5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2365ca7868c5_34.action = .yes ∧ qualification check_2365ca7868c5_34 e = .yes :=
  review_iff check_2365ca7868c5_34 e
example : tests check_2365ca7868c5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第四十一条（节选）　地级以上市人民政府生态环境主管部门、公安机关交通管理部门、交通运输主管部门应当共享机动车相关的监管数据。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2365ca7868c5_41 : Rule :=
  ⟨"地级以上市人民政府生态环境主管部门、公安机关交通管理部门、交通运输主管部门", "地级以上市人民政府生态环境主管部门、公安机关交通管理部门、交通运输主管部门", "", "共享机动车相关的监管数据", .duty⟩
theorem rule_2365ca7868c5_41 (e : Evidence) :
    review check_2365ca7868c5_41 e = outcome check_2365ca7868c5_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_2365ca7868c5_41.context = .yes ∧ e.party check_2365ca7868c5_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2365ca7868c5_41.action = .yes ∧ qualification check_2365ca7868c5_41 e = .yes :=
  review_iff check_2365ca7868c5_41 e
example : tests check_2365ca7868c5_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第二十二条（节选）　中小学校学生在非教育教学时间段进入学校或者滞留学校自主活动的，应当遵守学校管理规定，服从安全保卫人员或者宿舍管理人员的管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f6be3fb7d81_22 : Rule :=
  ⟨"中小学校学生在非教育教学时间段进入学校或者滞留学校自主活动的，", "本分句依上下文确定的适用主体", "", "遵守学校管理规定，服从安全保卫人员或者宿舍管理人员的管理", .duty⟩
theorem rule_1f6be3fb7d81_22 (e : Evidence) :
    review check_1f6be3fb7d81_22 e = outcome check_1f6be3fb7d81_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f6be3fb7d81_22.context = .yes ∧ e.party check_1f6be3fb7d81_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f6be3fb7d81_22.action = .yes ∧ qualification check_1f6be3fb7d81_22 e = .yes :=
  review_iff check_1f6be3fb7d81_22 e
example : tests check_1f6be3fb7d81_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第二十四条（节选）　学校组织大型校际活动，应当事先与公安机关等部门协商并落实安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f6be3fb7d81_24 : Rule :=
  ⟨"学校组织大型校际活动，", "本分句依上下文确定的适用主体", "", "事先与公安机关等部门协商并落实安全措施", .duty⟩
theorem rule_1f6be3fb7d81_24 (e : Evidence) :
    review check_1f6be3fb7d81_24 e = outcome check_1f6be3fb7d81_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f6be3fb7d81_24.context = .yes ∧ e.party check_1f6be3fb7d81_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f6be3fb7d81_24.action = .yes ∧ qualification check_1f6be3fb7d81_24 e = .yes :=
  review_iff check_1f6be3fb7d81_24 e
example : tests check_1f6be3fb7d81_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第二十七条（节选）　村民委员会、居民委员会发现未成年学生脱离监护，单独居住生活或者失踪的，应当及时向公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f6be3fb7d81_27 : Rule :=
  ⟨"村民委员会、居民委员会发现未成年学生脱离监护，单独居住生活或者失踪的，", "本分句依上下文确定的适用主体", "及时", "向公安机关报告", .duty⟩
theorem rule_1f6be3fb7d81_27 (e : Evidence) :
    review check_1f6be3fb7d81_27 e = outcome check_1f6be3fb7d81_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f6be3fb7d81_27.context = .yes ∧ e.party check_1f6be3fb7d81_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f6be3fb7d81_27.action = .yes ∧ qualification check_1f6be3fb7d81_27 e = .yes :=
  review_iff check_1f6be3fb7d81_27 e
example : tests check_1f6be3fb7d81_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第三十五条（节选）　学校的场地、建筑物、设施、设备等应当符合国家和地方的安全标准以及用途要求，并进行定期检查、维护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f6be3fb7d81_35 : Rule :=
  ⟨"学校的场地、建筑物、设施、设备等", "本分句依上下文确定的适用主体", "", "符合国家和地方的安全标准以及用途要求，并进行定期检查、维护", .duty⟩
theorem rule_1f6be3fb7d81_35 (e : Evidence) :
    review check_1f6be3fb7d81_35 e = outcome check_1f6be3fb7d81_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f6be3fb7d81_35.context = .yes ∧ e.party check_1f6be3fb7d81_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f6be3fb7d81_35.action = .yes ∧ qualification check_1f6be3fb7d81_35 e = .yes :=
  review_iff check_1f6be3fb7d81_35 e
example : tests check_1f6be3fb7d81_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第三十九条（节选）　公安机关应当组织校园周边安全区域内的单位以及群众自治组织成立治安交通联防组织，配合公安机关和学校维护校园周边安全区域的治安和交通秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f6be3fb7d81_39 : Rule :=
  ⟨"公安机关", "公安机关", "", "组织校园周边安全区域内的单位以及群众自治组织成立治安交通联防组织，配合公安机关和学校维护校园周边安全区域的治安和交通秩序", .duty⟩
theorem rule_1f6be3fb7d81_39 (e : Evidence) :
    review check_1f6be3fb7d81_39 e = outcome check_1f6be3fb7d81_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f6be3fb7d81_39.context = .yes ∧ e.party check_1f6be3fb7d81_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f6be3fb7d81_39.action = .yes ∧ qualification check_1f6be3fb7d81_39 e = .yes :=
  review_iff check_1f6be3fb7d81_39 e
example : tests check_1f6be3fb7d81_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第五十一条（节选）　省人民政府教育、人力资源社会保障等学校主管部门应当按照有关规定将安全教育列入课程计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f6be3fb7d81_51 : Rule :=
  ⟨"省人民政府教育、人力资源社会保障等学校主管部门", "省人民政府教育、人力资源社会保障等学校主管部门", "", "按照有关规定将安全教育列入课程计划", .duty⟩
theorem rule_1f6be3fb7d81_51 (e : Evidence) :
    review check_1f6be3fb7d81_51 e = outcome check_1f6be3fb7d81_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f6be3fb7d81_51.context = .yes ∧ e.party check_1f6be3fb7d81_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f6be3fb7d81_51.action = .yes ∧ qualification check_1f6be3fb7d81_51 e = .yes :=
  review_iff check_1f6be3fb7d81_51 e
example : tests check_1f6be3fb7d81_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第六十五条（节选）　公安机关接到学校报案后，应当依法及时处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f6be3fb7d81_65 : Rule :=
  ⟨"公安机关接到学校报案后，", "本分句依上下文确定的适用主体", "", "依法及时处理", .duty⟩
theorem rule_1f6be3fb7d81_65 (e : Evidence) :
    review check_1f6be3fb7d81_65 e = outcome check_1f6be3fb7d81_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f6be3fb7d81_65.context = .yes ∧ e.party check_1f6be3fb7d81_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f6be3fb7d81_65.action = .yes ∧ qualification check_1f6be3fb7d81_65 e = .yes :=
  review_iff check_1f6be3fb7d81_65 e
example : tests check_1f6be3fb7d81_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第十五条（节选）　发现有危及职工人身安全的紧急情况，应当指令职工暂停作业或者在采取可能的应急措施后撤离作业现场；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_030df7071791_15 : Rule :=
  ⟨"发现有危及职工人身安全的紧急情况，", "本分句依上下文确定的适用主体", "", "指令职工暂停作业或者在采取可能的应急措施后撤离作业现场", .duty⟩
theorem rule_030df7071791_15 (e : Evidence) :
    review check_030df7071791_15 e = outcome check_030df7071791_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_030df7071791_15.context = .yes ∧ e.party check_030df7071791_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_030df7071791_15.action = .yes ∧ qualification check_030df7071791_15 e = .yes :=
  review_iff check_030df7071791_15 e
example : tests check_030df7071791_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第十八条（节选）　生产经营单位应当对从业人员进行安全操作基本技能、防范措施以及事故应急措施等安全生产培训，提高从业人员认识危险、规避危险和排查安全隐患的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_030df7071791_18 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "对从业人员进行安全操作基本技能、防范措施以及事故应急措施等安全生产培训，提高从业人员认识危险、规避危险和排查安全隐患的能力", .duty⟩
theorem rule_030df7071791_18 (e : Evidence) :
    review check_030df7071791_18 e = outcome check_030df7071791_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_030df7071791_18.context = .yes ∧ e.party check_030df7071791_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_030df7071791_18.action = .yes ∧ qualification check_030df7071791_18 e = .yes :=
  review_iff check_030df7071791_18 e
example : tests check_030df7071791_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第三十条（节选）　生产经营单位委托其他有专业资质的单位进行危险作业的，应当在作业前与受委托方签订安全生产管理协议，明确各自的安全生产管理职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_030df7071791_30 : Rule :=
  ⟨"生产经营单位委托其他有专业资质的单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受委托方签订安全生产管理协议，明确各自的安全生产管理职责", .duty⟩
theorem rule_030df7071791_30 (e : Evidence) :
    review check_030df7071791_30 e = outcome check_030df7071791_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_030df7071791_30.context = .yes ∧ e.party check_030df7071791_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_030df7071791_30.action = .yes ∧ qualification check_030df7071791_30 e = .yes :=
  review_iff check_030df7071791_30 e
example : tests check_030df7071791_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四十二条（节选）　事故发生后，事故发生单位及事故现场有关人员应当按照规定及时报告安全生产监督管理部门和其他监管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_030df7071791_42 : Rule :=
  ⟨"事故发生后", "事故发生单位及事故现场有关人员", "", "按照规定及时报告安全生产监督管理部门和其他监管部门", .duty⟩
theorem rule_030df7071791_42 (e : Evidence) :
    review check_030df7071791_42 e = outcome check_030df7071791_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_030df7071791_42.context = .yes ∧ e.party check_030df7071791_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_030df7071791_42.action = .yes ∧ qualification check_030df7071791_42 e = .yes :=
  review_iff check_030df7071791_42 e
example : tests check_030df7071791_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四十五条（节选）　事故发生单位应当对本单位负有事故责任的人员进行处理，采取安全评价等方式分析事故成因，总结经验教训，制定防范和整改方案，落实防范和整改措施，将整改落实情况向全体职工公开，并向当地安全生产监督管理部门和其他监管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_030df7071791_45 : Rule :=
  ⟨"事故发生单位", "事故发生单位", "", "对本单位负有事故责任的人员进行处理，采取安全评价等方式分析事故成因，总结经验教训，制定防范和整改方案，落实防范和整改措施，将整改落实情况向全体职工公开，并向当地安全生产监督管理部门和其他监管部门报告", .duty⟩
theorem rule_030df7071791_45 (e : Evidence) :
    review check_030df7071791_45 e = outcome check_030df7071791_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_030df7071791_45.context = .yes ∧ e.party check_030df7071791_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_030df7071791_45.action = .yes ∧ qualification check_030df7071791_45 e = .yes :=
  review_iff check_030df7071791_45 e
example : tests check_030df7071791_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第五条（节选）　宗教团体、宗教院校、宗教活动场所和信教公民应当遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64a6d65d61f0_5 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所和信教公民", "宗教团体、宗教院校、宗教活动场所和信教公民", "", "遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定", .duty⟩
theorem rule_64a6d65d61f0_5 (e : Evidence) :
    review check_64a6d65d61f0_5 e = outcome check_64a6d65d61f0_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_64a6d65d61f0_5.context = .yes ∧ e.party check_64a6d65d61f0_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64a6d65d61f0_5.action = .yes ∧ qualification check_64a6d65d61f0_5 e = .yes :=
  review_iff check_64a6d65d61f0_5 e
example : tests check_64a6d65d61f0_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三十三条（节选）　宗教团体、宗教院校、宗教活动场所举办或者参与举办宗教文化学术报告会、研讨会、论坛及其他交流活动，应当报县级以上人民政府宗教事务部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64a6d65d61f0_33 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所举办或者参与举办宗教文化学术报告会、研讨会、论坛及其他交流活动，", "本分句依上下文确定的适用主体", "", "报县级以上人民政府宗教事务部门备案", .duty⟩
theorem rule_64a6d65d61f0_33 (e : Evidence) :
    review check_64a6d65d61f0_33 e = outcome check_64a6d65d61f0_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_64a6d65d61f0_33.context = .yes ∧ e.party check_64a6d65d61f0_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64a6d65d61f0_33.action = .yes ∧ qualification check_64a6d65d61f0_33 e = .yes :=
  review_iff check_64a6d65d61f0_33 e
example : tests check_64a6d65d61f0_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第二十五条（节选）　人民调解员依法履行职责，受到非法干涉、打击报复、侮辱或者人身、财产侵害的，人民调解委员会或者公安、司法行政等有关部门应当依法予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7bba3c8420ee_25 : Rule :=
  ⟨"人民调解员依法履行职责，受到非法干涉、打击报复、侮辱或者人身、财产侵害的", "人民调解委员会或者公安、司法行政等有关部门", "依法", "予以保护", .duty⟩
theorem rule_7bba3c8420ee_25 (e : Evidence) :
    review check_7bba3c8420ee_25 e = outcome check_7bba3c8420ee_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bba3c8420ee_25.context = .yes ∧ e.party check_7bba3c8420ee_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bba3c8420ee_25.action = .yes ∧ qualification check_7bba3c8420ee_25 e = .yes :=
  review_iff check_7bba3c8420ee_25 e
example : tests check_7bba3c8420ee_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第三十二条（节选）　人民调解委员会对不符合受理条件的纠纷，应当告知当事人依法通过其他法定途径处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7bba3c8420ee_32 : Rule :=
  ⟨"人民调解委员会对不符合受理条件的纠纷，", "本分句依上下文确定的适用主体", "", "告知当事人依法通过其他法定途径处理", .duty⟩
theorem rule_7bba3c8420ee_32 (e : Evidence) :
    review check_7bba3c8420ee_32 e = outcome check_7bba3c8420ee_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_7bba3c8420ee_32.context = .yes ∧ e.party check_7bba3c8420ee_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7bba3c8420ee_32.action = .yes ∧ qualification check_7bba3c8420ee_32 e = .yes :=
  review_iff check_7bba3c8420ee_32 e
example : tests check_7bba3c8420ee_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第七条（节选）　经营者不得以协议、决定或者其他协同行为相互串通，统一确定、维持、变更价格，或者通过限制商品的生产数量或者销售数量操纵价格，损害消费者和其他经营者的合法权益。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a286ee24b324_7 : Rule :=
  ⟨"经营者", "经营者", "", "以协议、决定或者其他协同行为相互串通，统一确定、维持、变更价格，或者通过限制商品的生产数量或者销售数量操纵价格，损害消费者和其他经营者的合法权益", .ban⟩
theorem rule_a286ee24b324_7 (e : Evidence) :
    review check_a286ee24b324_7 e = outcome check_a286ee24b324_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a286ee24b324_7.context = .yes ∧ e.party check_a286ee24b324_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a286ee24b324_7.action = .yes ∧ qualification check_a286ee24b324_7 e = .yes :=
  review_iff check_a286ee24b324_7 e
example : tests check_a286ee24b324_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第十一条（节选）　抽奖式有奖销售的最高奖金不得超过五千元；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1cd413525f61_11 : Rule :=
  ⟨"抽奖式有奖销售的最高奖金", "本分句依上下文确定的适用主体", "", "超过五千元", .ban⟩
theorem rule_1cd413525f61_11 (e : Evidence) :
    review check_1cd413525f61_11 e = outcome check_1cd413525f61_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cd413525f61_11.context = .yes ∧ e.party check_1cd413525f61_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cd413525f61_11.action = .yes ∧ qualification check_1cd413525f61_11 e = .yes :=
  review_iff check_1cd413525f61_11 e
example : tests check_1cd413525f61_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第二十三条（节选）　公安机关应当对报案人的信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba712d508c39_23 : Rule :=
  ⟨"公安机关", "公安机关", "", "对报案人的信息予以保密", .duty⟩
theorem rule_ba712d508c39_23 (e : Evidence) :
    review check_ba712d508c39_23 e = outcome check_ba712d508c39_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba712d508c39_23.context = .yes ∧ e.party check_ba712d508c39_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba712d508c39_23.action = .yes ∧ qualification check_ba712d508c39_23 e = .yes :=
  review_iff check_ba712d508c39_23 e
example : tests check_ba712d508c39_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第八条（节选）　台湾同胞投资者可以按照国家有关法律、法规和政策，在本省设立保税仓库和举办商业、金融、信息、咨询、中介等产业。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96c1fcec6903_8 : Rule :=
  ⟨"台湾同胞投资者", "本分句依上下文确定的适用主体", "", "按照国家有关法律、法规和政策，在本省设立保税仓库和举办商业、金融、信息、咨询、中介等产业", .choice⟩
theorem rule_96c1fcec6903_8 (e : Evidence) :
    review check_96c1fcec6903_8 e = outcome check_96c1fcec6903_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_96c1fcec6903_8.context = .yes ∧ e.party check_96c1fcec6903_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96c1fcec6903_8.action = .yes ∧ qualification check_96c1fcec6903_8 e = .yes :=
  review_iff check_96c1fcec6903_8 e
example : tests check_96c1fcec6903_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第十九条（节选）　台湾同胞投资者在本省居留期满３个月以上的，可以凭其在台湾或者其他国家、地区取得的有效机动车驾驶证，到所在地市以上公安机关申请换领中华人民共和国机动车驾驶证或者临时驾驶证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96c1fcec6903_19 : Rule :=
  ⟨"台湾同胞投资者在本省居留期满３个月以上的，", "本分句依上下文确定的适用主体", "", "凭其在台湾或者其他国家、地区取得的有效机动车驾驶证，到所在地市以上公安机关申请换领中华人民共和国机动车驾驶证或者临时驾驶证", .choice⟩
theorem rule_96c1fcec6903_19 (e : Evidence) :
    review check_96c1fcec6903_19 e = outcome check_96c1fcec6903_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_96c1fcec6903_19.context = .yes ∧ e.party check_96c1fcec6903_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96c1fcec6903_19.action = .yes ∧ qualification check_96c1fcec6903_19 e = .yes :=
  review_iff check_96c1fcec6903_19 e
example : tests check_96c1fcec6903_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第二十五条（节选）　县级以上人民政府及其卫生健康、民政、医疗保障等部门以及工会、妇女联合会应当完善乳腺癌、宫颈癌综合防治体系和救助政策，落实基本公共卫生服务中农村妇女乳腺癌、宫颈癌检查项目，完善流动人口在常住地接受筛查的配套政策，加强对困难企业女职工、新就业形态女性劳动者等群体的公益性筛查服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_085a7ebd5578_25 : Rule :=
  ⟨"县级以上人民政府及其卫生健康、民政、医疗保障等部门以及工会、妇女联合会", "本分句依上下文确定的适用主体", "", "完善乳腺癌、宫颈癌综合防治体系和救助政策，落实基本公共卫生服务中农村妇女乳腺癌、宫颈癌检查项目，完善流动人口在常住地接受筛查的配套政策，加强对困难企业女职工、新就业形态女性劳动者等群体的公益性筛查服务", .duty⟩
theorem rule_085a7ebd5578_25 (e : Evidence) :
    review check_085a7ebd5578_25 e = outcome check_085a7ebd5578_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_085a7ebd5578_25.context = .yes ∧ e.party check_085a7ebd5578_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_085a7ebd5578_25.action = .yes ∧ qualification check_085a7ebd5578_25 e = .yes :=
  review_iff check_085a7ebd5578_25 e
example : tests check_085a7ebd5578_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第二十六条（节选）　妇女因生命权、身体权、健康权、人身自由受到侵害或者因疾病、生育、灾害等处于危难情形的，公安、民政、卫生健康、医疗保障、应急管理等部门和妇女联合会、医疗机构等组织以及负有法定救助义务的个人应当及时施救，依法提供临时庇护或者其他必要的救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_085a7ebd5578_26 : Rule :=
  ⟨"妇女因生命权、身体权、健康权、人身自由受到侵害或者因疾病、生育、灾害等处于危难情形的", "公安、民政、卫生健康、医疗保障、应急管理等部门和妇女联合会、医疗机构等组织以及负有法定救助义务的个人", "及时", "施救，依法提供临时庇护或者其他必要的救助", .duty⟩
theorem rule_085a7ebd5578_26 (e : Evidence) :
    review check_085a7ebd5578_26 e = outcome check_085a7ebd5578_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_085a7ebd5578_26.context = .yes ∧ e.party check_085a7ebd5578_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_085a7ebd5578_26.action = .yes ∧ qualification check_085a7ebd5578_26 e = .yes :=
  review_iff check_085a7ebd5578_26 e
example : tests check_085a7ebd5578_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第十九条（节选）　分所所在地地级以上市人民政府司法行政部门应当将分所年度检查考核结果抄送设立分所的律师事务所所在地的地级以上市或者直辖市的区（县）人民政府司法行政部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f7309f9e04f_19 : Rule :=
  ⟨"分所所在地地级以上市人民政府司法行政部门", "分所所在地地级以上市人民政府司法行政部门", "", "将分所年度检查考核结果抄送设立分所的律师事务所所在地的地级以上市或者直辖市的区（县）人民政府司法行政部门", .duty⟩
theorem rule_3f7309f9e04f_19 (e : Evidence) :
    review check_3f7309f9e04f_19 e = outcome check_3f7309f9e04f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f7309f9e04f_19.context = .yes ∧ e.party check_3f7309f9e04f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f7309f9e04f_19.action = .yes ∧ qualification check_3f7309f9e04f_19 e = .yes :=
  review_iff check_3f7309f9e04f_19 e
example : tests check_3f7309f9e04f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第二十九条（节选）　辩护律师自案件移送审查起诉之日起，可以查阅、摘抄、复制案卷材料。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f7309f9e04f_29 : Rule :=
  ⟨"辩护律师自案件移送审查起诉之日起，", "本分句依上下文确定的适用主体", "", "查阅、摘抄、复制案卷材料", .choice⟩
theorem rule_3f7309f9e04f_29 (e : Evidence) :
    review check_3f7309f9e04f_29 e = outcome check_3f7309f9e04f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f7309f9e04f_29.context = .yes ∧ e.party check_3f7309f9e04f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f7309f9e04f_29.action = .yes ∧ qualification check_3f7309f9e04f_29 e = .yes :=
  review_iff check_3f7309f9e04f_29 e
example : tests check_3f7309f9e04f_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第二十七条（节选）　招标投标信息以及招标人、投标人、招标代理机构及其从业人员、评标委员会成员的招标投标信用信息，除法律、法规规定需要保密的以外，应当及时公开。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a53884468f0_27 : Rule :=
  ⟨"招标投标信息以及招标人、投标人、招标代理机构及其从业人员、评标委员会成员的招标投标信用信息，除法律、法规规定需要保密的以外，", "本分句依上下文确定的适用主体", "", "及时公开", .duty⟩
theorem rule_5a53884468f0_27 (e : Evidence) :
    review check_5a53884468f0_27 e = outcome check_5a53884468f0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a53884468f0_27.context = .yes ∧ e.party check_5a53884468f0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a53884468f0_27.action = .yes ∧ qualification check_5a53884468f0_27 e = .yes :=
  review_iff check_5a53884468f0_27 e
example : tests check_5a53884468f0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第十七条（节选）　教师的医疗应当与当地国家公务员享受同等待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af53c6979373_17 : Rule :=
  ⟨"教师的医疗", "本分句依上下文确定的适用主体", "", "与当地国家公务员享受同等待遇", .duty⟩
theorem rule_af53c6979373_17 (e : Evidence) :
    review check_af53c6979373_17 e = outcome check_af53c6979373_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_af53c6979373_17.context = .yes ∧ e.party check_af53c6979373_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af53c6979373_17.action = .yes ∧ qualification check_af53c6979373_17 e = .yes :=
  review_iff check_af53c6979373_17 e
example : tests check_af53c6979373_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第五条（节选）　村民委员会协助镇（乡）人民政府开展工作，镇（乡）人民政府应当提供必要的经费和条件；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_232e4e643036_5 : Rule :=
  ⟨"村民委员会协助镇（乡）人民政府开展工作", "镇（乡）人民政府", "", "提供必要的经费和条件", .duty⟩
theorem rule_232e4e643036_5 (e : Evidence) :
    review check_232e4e643036_5 e = outcome check_232e4e643036_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_232e4e643036_5.context = .yes ∧ e.party check_232e4e643036_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_232e4e643036_5.action = .yes ∧ qualification check_232e4e643036_5 e = .yes :=
  review_iff check_232e4e643036_5 e
example : tests check_232e4e643036_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第五十八条（节选）　公安机关对残疾人及其配偶、子女申请户口迁移，符合迁移条件的，应当优先办理，并免收有关费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_effc2d126e0f_58 : Rule :=
  ⟨"公安机关对残疾人及其配偶、子女申请户口迁移，符合迁移条件的，", "本分句依上下文确定的适用主体", "优先", "办理，并免收有关费用", .duty⟩
theorem rule_effc2d126e0f_58 (e : Evidence) :
    review check_effc2d126e0f_58 e = outcome check_effc2d126e0f_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_effc2d126e0f_58.context = .yes ∧ e.party check_effc2d126e0f_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_effc2d126e0f_58.action = .yes ∧ qualification check_effc2d126e0f_58 e = .yes :=
  review_iff check_effc2d126e0f_58 e
example : tests check_effc2d126e0f_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第七十四条（节选）　对限期缴纳决定不服的，可以依法申请行政复议或者提起行政诉讼；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_effc2d126e0f_74 : Rule :=
  ⟨"对限期缴纳决定不服的，", "本分句依上下文确定的适用主体", "依法", "申请行政复议或者提起行政诉讼", .choice⟩
theorem rule_effc2d126e0f_74 (e : Evidence) :
    review check_effc2d126e0f_74 e = outcome check_effc2d126e0f_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_effc2d126e0f_74.context = .yes ∧ e.party check_effc2d126e0f_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_effc2d126e0f_74.action = .yes ∧ qualification check_effc2d126e0f_74 e = .yes :=
  review_iff check_effc2d126e0f_74 e
example : tests check_effc2d126e0f_74 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第二十五条（节选）　开发利用地下水，应当符合地下水功能区划和地下水开采总量控制要求，防止地面沉降、水源枯竭、水质恶化和海水入侵。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f60d1610963a_25 : Rule :=
  ⟨"开发利用地下水，", "本分句依上下文确定的适用主体", "", "符合地下水功能区划和地下水开采总量控制要求，防止地面沉降、水源枯竭、水质恶化和海水入侵", .duty⟩
theorem rule_f60d1610963a_25 (e : Evidence) :
    review check_f60d1610963a_25 e = outcome check_f60d1610963a_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f60d1610963a_25.context = .yes ∧ e.party check_f60d1610963a_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f60d1610963a_25.action = .yes ∧ qualification check_f60d1610963a_25 e = .yes :=
  review_iff check_f60d1610963a_25 e
example : tests check_f60d1610963a_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第二十条（节选）　从事有线电视、邮政、电信业、医疗卫生服务业的经营者，应当按照物价部门核定的标准收费，详列计价单位的明细项目并以清单的形式告知消费者。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b7ae1f89117_20 : Rule :=
  ⟨"从事有线电视、邮政、电信业、医疗卫生服务业的经营者，", "本分句依上下文确定的适用主体", "", "按照物价部门核定的标准收费，详列计价单位的明细项目并以清单的形式告知消费者", .duty⟩
theorem rule_4b7ae1f89117_20 (e : Evidence) :
    review check_4b7ae1f89117_20 e = outcome check_4b7ae1f89117_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b7ae1f89117_20.context = .yes ∧ e.party check_4b7ae1f89117_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b7ae1f89117_20.action = .yes ∧ qualification check_4b7ae1f89117_20 e = .yes :=
  review_iff check_4b7ae1f89117_20 e
example : tests check_4b7ae1f89117_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第六条（节选）　乡镇人民政府和街道办事处应当履行法律法规以及国家和省有关规定明确的消防工作职责，明确专门机构或者人员负责消防工作，保障消防工作所需经费，按照规定建立专职消防队、志愿消防队等消防组织；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_376e2d9f083a_6 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "乡镇人民政府和街道办事处", "", "履行法律法规以及国家和省有关规定明确的消防工作职责，明确专门机构或者人员负责消防工作，保障消防工作所需经费，按照规定建立专职消防队、志愿消防队等消防组织", .duty⟩
theorem rule_376e2d9f083a_6 (e : Evidence) :
    review check_376e2d9f083a_6 e = outcome check_376e2d9f083a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_376e2d9f083a_6.context = .yes ∧ e.party check_376e2d9f083a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_376e2d9f083a_6.action = .yes ∧ qualification check_376e2d9f083a_6 e = .yes :=
  review_iff check_376e2d9f083a_6 e
example : tests check_376e2d9f083a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第八条（节选）　村民委员会、居民委员会应当依法履行消防工作职责，开展群众性的自防自救工作，协助各级人民政府和有关部门做好消防安全网格化管理、火灾隐患排查整治、应急疏散演练、消防宣传教育等工作，督促监护人或者其他责任人加强对孤儿、事实无人抚养儿童、留守儿童、独居老人、重度残疾人、智力残疾人和精神残疾人等人员的用火用电安全监管。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_376e2d9f083a_8 : Rule :=
  ⟨"村民委员会、居民委员会", "村民委员会、居民委员会", "依法", "履行消防工作职责，开展群众性的自防自救工作，协助各级人民政府和有关部门做好消防安全网格化管理、火灾隐患排查整治、应急疏散演练、消防宣传教育等工作，督促监护人或者其他责任人加强对孤儿、事实无人抚养儿童、留守儿童、独居老人、重度残疾人、智力残疾人和精神残疾人等人员的用火用电安全监管", .duty⟩
theorem rule_376e2d9f083a_8 (e : Evidence) :
    review check_376e2d9f083a_8 e = outcome check_376e2d9f083a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_376e2d9f083a_8.context = .yes ∧ e.party check_376e2d9f083a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_376e2d9f083a_8.action = .yes ∧ qualification check_376e2d9f083a_8 e = .yes :=
  review_iff check_376e2d9f083a_8 e
example : tests check_376e2d9f083a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第二十一条（节选）　同一建筑物由两个以上业主、使用人管理或者使用的，不得设置影响疏散的分隔设施。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_376e2d9f083a_21 : Rule :=
  ⟨"同一建筑物由两个以上业主、使用人管理或者使用的，", "本分句依上下文确定的适用主体", "", "设置影响疏散的分隔设施", .ban⟩
theorem rule_376e2d9f083a_21 (e : Evidence) :
    review check_376e2d9f083a_21 e = outcome check_376e2d9f083a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_376e2d9f083a_21.context = .yes ∧ e.party check_376e2d9f083a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_376e2d9f083a_21.action = .yes ∧ qualification check_376e2d9f083a_21 e = .yes :=
  review_iff check_376e2d9f083a_21 e
example : tests check_376e2d9f083a_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第三十四条（节选）　交通管理指挥人员应当保证承担执勤任务的消防车、消防艇迅速通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_376e2d9f083a_34 : Rule :=
  ⟨"交通管理指挥人员", "交通管理指挥人员", "", "保证承担执勤任务的消防车、消防艇迅速通行", .duty⟩
theorem rule_376e2d9f083a_34 (e : Evidence) :
    review check_376e2d9f083a_34 e = outcome check_376e2d9f083a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_376e2d9f083a_34.context = .yes ∧ e.party check_376e2d9f083a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_376e2d9f083a_34.action = .yes ∧ qualification check_376e2d9f083a_34 e = .yes :=
  review_iff check_376e2d9f083a_34 e
example : tests check_376e2d9f083a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第十九条（节选）　检测过程和检测数据应当有完整、准确的记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffc39548f648_19 : Rule :=
  ⟨"检测过程和检测数据", "本分句依上下文确定的适用主体", "", "有完整、准确的记录", .duty⟩
theorem rule_ffc39548f648_19 (e : Evidence) :
    review check_ffc39548f648_19 e = outcome check_ffc39548f648_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffc39548f648_19.context = .yes ∧ e.party check_ffc39548f648_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffc39548f648_19.action = .yes ∧ qualification check_ffc39548f648_19 e = .yes :=
  review_iff check_ffc39548f648_19 e
example : tests check_ffc39548f648_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第三十八条（节选）　检测结果不合格的，生产或者使用的单位和个人应当查明不合格原因，制定整改方案，按期整改并接受复检；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffc39548f648_38 : Rule :=
  ⟨"检测结果不合格的", "生产或者使用的单位和个人", "", "查明不合格原因，制定整改方案，按期整改并接受复检", .duty⟩
theorem rule_ffc39548f648_38 (e : Evidence) :
    review check_ffc39548f648_38 e = outcome check_ffc39548f648_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffc39548f648_38.context = .yes ∧ e.party check_ffc39548f648_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffc39548f648_38.action = .yes ∧ qualification check_ffc39548f648_38 e = .yes :=
  review_iff check_ffc39548f648_38 e
example : tests check_ffc39548f648_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二条（节选）　省人民政府中医药主管部门可以根据岭南中药材保护实际需要，对符合广东道地特征的中药材经过统一遴选增加新的保护种类，报省人民政府批准后列入保护目录予以公布。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_2 : Rule :=
  ⟨"省人民政府中医药主管部门", "省人民政府中医药主管部门", "", "根据岭南中药材保护实际需要，对符合广东道地特征的中药材经过统一遴选增加新的保护种类，报省人民政府批准后列入保护目录予以公布", .choice⟩
theorem rule_9a527fc6e3f4_2 (e : Evidence) :
    review check_9a527fc6e3f4_2 e = outcome check_9a527fc6e3f4_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_2.context = .yes ∧ e.party check_9a527fc6e3f4_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_2.action = .yes ∧ qualification check_9a527fc6e3f4_2 e = .yes :=
  review_iff check_9a527fc6e3f4_2 e
example : tests check_9a527fc6e3f4_2 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三条（节选）　岭南中药材保护应当坚持政府引导与社会参与相结合、统筹规划与分类保护相结合、资源保护与质量提升相结合的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_3 : Rule :=
  ⟨"岭南中药材保护", "岭南中药材保护", "", "坚持政府引导与社会参与相结合、统筹规划与分类保护相结合、资源保护与质量提升相结合的原则", .duty⟩
theorem rule_9a527fc6e3f4_3 (e : Evidence) :
    review check_9a527fc6e3f4_3 e = outcome check_9a527fc6e3f4_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_3.context = .yes ∧ e.party check_9a527fc6e3f4_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_3.action = .yes ∧ qualification check_9a527fc6e3f4_3 e = .yes :=
  review_iff check_9a527fc6e3f4_3 e
example : tests check_9a527fc6e3f4_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第十条（节选）　省人民政府市场监督管理、药品监督管理、中医药主管部门应当会同有关部门在国家药品标准的基础上，完善保护种类的质量标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_10 : Rule :=
  ⟨"省人民政府市场监督管理、药品监督管理、中医药主管部门", "省人民政府市场监督管理、药品监督管理、中医药主管部门", "", "会同有关部门在国家药品标准的基础上，完善保护种类的质量标准", .duty⟩
theorem rule_9a527fc6e3f4_10 (e : Evidence) :
    review check_9a527fc6e3f4_10 e = outcome check_9a527fc6e3f4_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_10.context = .yes ∧ e.party check_9a527fc6e3f4_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_10.action = .yes ∧ qualification check_9a527fc6e3f4_10 e = .yes :=
  review_iff check_9a527fc6e3f4_10 e
example : tests check_9a527fc6e3f4_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第十三条（节选）　省人民政府农业农村、林业主管部门应当会同有关部门，依托企业和科研机构构建岭南中药材生产技术服务网络，促进岭南中药材生产先进技术转化和推广应用，提供全面、准确、及时的岭南中药材生产信息及趋势预测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_13 : Rule :=
  ⟨"省人民政府农业农村、林业主管部门", "省人民政府农业农村、林业主管部门", "", "会同有关部门，依托企业和科研机构构建岭南中药材生产技术服务网络，促进岭南中药材生产先进技术转化和推广应用，提供全面、准确、及时的岭南中药材生产信息及趋势预测", .duty⟩
theorem rule_9a527fc6e3f4_13 (e : Evidence) :
    review check_9a527fc6e3f4_13 e = outcome check_9a527fc6e3f4_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_13.context = .yes ∧ e.party check_9a527fc6e3f4_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_13.action = .yes ∧ qualification check_9a527fc6e3f4_13 e = .yes :=
  review_iff check_9a527fc6e3f4_13 e
example : tests check_9a527fc6e3f4_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二十八条（节选）　建设优质岭南中药材生产基地应当按照规范化、规模化、产业化的要求进行，在生产基地培育符合国家中药材生产质量管理规范的岭南中药材产地初加工企业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_28 : Rule :=
  ⟨"建设优质岭南中药材生产基地", "本分句依上下文确定的适用主体", "", "按照规范化、规模化、产业化的要求进行，在生产基地培育符合国家中药材生产质量管理规范的岭南中药材产地初加工企业", .duty⟩
theorem rule_9a527fc6e3f4_28 (e : Evidence) :
    review check_9a527fc6e3f4_28 e = outcome check_9a527fc6e3f4_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_28.context = .yes ∧ e.party check_9a527fc6e3f4_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_28.action = .yes ∧ qualification check_9a527fc6e3f4_28 e = .yes :=
  review_iff check_9a527fc6e3f4_28 e
example : tests check_9a527fc6e3f4_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三十二条（节选）　保护种类种植企业、农民专业合作经济组织应当根据岭南中药材生长发育特性，按照国家中药材生产质量管理规范，制定保护种类种植技术规程，并按照种植技术规程进行生产。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_32 : Rule :=
  ⟨"保护种类种植企业、农民专业合作经济组织", "保护种类种植企业、农民专业合作经济组织", "", "根据岭南中药材生长发育特性，按照国家中药材生产质量管理规范，制定保护种类种植技术规程，并按照种植技术规程进行生产", .duty⟩
theorem rule_9a527fc6e3f4_32 (e : Evidence) :
    review check_9a527fc6e3f4_32 e = outcome check_9a527fc6e3f4_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_32.context = .yes ∧ e.party check_9a527fc6e3f4_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_32.action = .yes ∧ qualification check_9a527fc6e3f4_32 e = .yes :=
  review_iff check_9a527fc6e3f4_32 e
example : tests check_9a527fc6e3f4_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三十四条（节选）　岭南中药材种植环境应当保持适宜的种植自然条件，并符合国家规定的标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_34 : Rule :=
  ⟨"岭南中药材种植环境", "本分句依上下文确定的适用主体", "", "保持适宜的种植自然条件，并符合国家规定的标准", .duty⟩
theorem rule_9a527fc6e3f4_34 (e : Evidence) :
    review check_9a527fc6e3f4_34 e = outcome check_9a527fc6e3f4_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_34.context = .yes ∧ e.party check_9a527fc6e3f4_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_34.action = .yes ∧ qualification check_9a527fc6e3f4_34 e = .yes :=
  review_iff check_9a527fc6e3f4_34 e
example : tests check_9a527fc6e3f4_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三十五条（节选）　岭南中药材种植者应当针对岭南中药材生长发育特性和不同的药用部位，通过田间农艺管理措施调控岭南中药材生长发育，保持产品质量稳定，提高药材产量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_35 : Rule :=
  ⟨"岭南中药材种植者", "本分句依上下文确定的适用主体", "", "针对岭南中药材生长发育特性和不同的药用部位，通过田间农艺管理措施调控岭南中药材生长发育，保持产品质量稳定，提高药材产量", .duty⟩
theorem rule_9a527fc6e3f4_35 (e : Evidence) :
    review check_9a527fc6e3f4_35 e = outcome check_9a527fc6e3f4_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_35.context = .yes ∧ e.party check_9a527fc6e3f4_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_35.action = .yes ∧ qualification check_9a527fc6e3f4_35 e = .yes :=
  review_iff check_9a527fc6e3f4_35 e
example : tests check_9a527fc6e3f4_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第三十八条（节选）　优质岭南中药材生产基地应当确定适宜的采收时间和方法，避免因提早、推迟采收时间或者采收方法不当影响岭南中药材产品质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_38 : Rule :=
  ⟨"优质岭南中药材生产基地", "本分句依上下文确定的适用主体", "", "确定适宜的采收时间和方法，避免因提早、推迟采收时间或者采收方法不当影响岭南中药材产品质量", .duty⟩
theorem rule_9a527fc6e3f4_38 (e : Evidence) :
    review check_9a527fc6e3f4_38 e = outcome check_9a527fc6e3f4_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_38.context = .yes ∧ e.party check_9a527fc6e3f4_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_38.action = .yes ∧ qualification check_9a527fc6e3f4_38 e = .yes :=
  review_iff check_9a527fc6e3f4_38 e
example : tests check_9a527fc6e3f4_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第四十八条（节选）　县级以上人民政府文化和旅游主管部门对非物质文化遗产代表性项目，或者具有重要学术价值的岭南中药材理论、制作技艺和方法，应当组织遴选保护项目和代表性传承人，并为传承活动提供必要的条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_48 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门对非物质文化遗产代表性项目，或者具有重要学术价值的岭南中药材理论、制作技艺和方法，", "本分句依上下文确定的适用主体", "", "组织遴选保护项目和代表性传承人，并为传承活动提供必要的条件", .duty⟩
theorem rule_9a527fc6e3f4_48 (e : Evidence) :
    review check_9a527fc6e3f4_48 e = outcome check_9a527fc6e3f4_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_48.context = .yes ∧ e.party check_9a527fc6e3f4_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_48.action = .yes ∧ qualification check_9a527fc6e3f4_48 e = .yes :=
  review_iff check_9a527fc6e3f4_48 e
example : tests check_9a527fc6e3f4_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第六十五条（节选）　保护的岭南中药材种类名称，应当沿用《中华人民共和国药典》及其他法定名录中的名称。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a527fc6e3f4_65 : Rule :=
  ⟨"保护的岭南中药材种类名称，", "本分句依上下文确定的适用主体", "", "沿用《中华人民共和国药典》及其他法定名录中的名称", .duty⟩
theorem rule_9a527fc6e3f4_65 (e : Evidence) :
    review check_9a527fc6e3f4_65 e = outcome check_9a527fc6e3f4_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a527fc6e3f4_65.context = .yes ∧ e.party check_9a527fc6e3f4_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a527fc6e3f4_65.action = .yes ∧ qualification check_9a527fc6e3f4_65 e = .yes :=
  review_iff check_9a527fc6e3f4_65 e
example : tests check_9a527fc6e3f4_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第十六条（节选）　职工发生工伤，经治疗伤情相对稳定（医疗终结期满）后存在残疾、影响劳动能力的，应当进行劳动能力鉴定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc79c915c2e6_16 : Rule :=
  ⟨"职工发生工伤，经治疗伤情相对稳定（医疗终结期满）后存在残疾、影响劳动能力的，", "本分句依上下文确定的适用主体", "", "进行劳动能力鉴定", .duty⟩
theorem rule_bc79c915c2e6_16 (e : Evidence) :
    review check_bc79c915c2e6_16 e = outcome check_bc79c915c2e6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc79c915c2e6_16.context = .yes ∧ e.party check_bc79c915c2e6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc79c915c2e6_16.action = .yes ∧ qualification check_bc79c915c2e6_16 e = .yes :=
  review_iff check_bc79c915c2e6_16 e
example : tests check_bc79c915c2e6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第二十三条（节选）　社会保险经办机构与医疗机构、康复机构签订服务协议，应当事先征求同级总工会、有关企业协会的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc79c915c2e6_23 : Rule :=
  ⟨"社会保险经办机构与医疗机构、康复机构签订服务协议，", "本分句依上下文确定的适用主体", "事先", "征求同级总工会、有关企业协会的意见", .duty⟩
theorem rule_bc79c915c2e6_23 (e : Evidence) :
    review check_bc79c915c2e6_23 e = outcome check_bc79c915c2e6_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc79c915c2e6_23.context = .yes ∧ e.party check_bc79c915c2e6_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc79c915c2e6_23.action = .yes ∧ qualification check_bc79c915c2e6_23 e = .yes :=
  review_iff check_bc79c915c2e6_23 e
example : tests check_bc79c915c2e6_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第二十七条（节选）　各级人民政府及其监管部门可以根据区域和行业风险特点，建立重点监管清单制度，严格控制重点监管事项数量，规范重点监管的程序，开展抽样检验检测和实行全过程跟踪监管。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4dc9ee201108_27 : Rule :=
  ⟨"各级人民政府及其监管部门", "各级人民政府及其监管部门", "", "根据区域和行业风险特点，建立重点监管清单制度，严格控制重点监管事项数量，规范重点监管的程序，开展抽样检验检测和实行全过程跟踪监管", .choice⟩
theorem rule_4dc9ee201108_27 (e : Evidence) :
    review check_4dc9ee201108_27 e = outcome check_4dc9ee201108_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4dc9ee201108_27.context = .yes ∧ e.party check_4dc9ee201108_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4dc9ee201108_27.action = .yes ∧ qualification check_4dc9ee201108_27 e = .yes :=
  review_iff check_4dc9ee201108_27 e
example : tests check_4dc9ee201108_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第六条（节选）　机关、团体、企业事业组织和乡镇人民政府以及街道办事处，应当根据县、自治县、不设区的市、市辖区人民政府的安排和要求，办理本单位和本行政区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d95c28e5955_6 : Rule :=
  ⟨"机关、团体、企业事业组织和乡镇人民政府以及街道办事处，", "本分句依上下文确定的适用主体", "", "根据县、自治县、不设区的市、市辖区人民政府的安排和要求，办理本单位和本行政区域的征兵工作", .duty⟩
theorem rule_6d95c28e5955_6 (e : Evidence) :
    review check_6d95c28e5955_6 e = outcome check_6d95c28e5955_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d95c28e5955_6.context = .yes ∧ e.party check_6d95c28e5955_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d95c28e5955_6.action = .yes ∧ qualification check_6d95c28e5955_6 e = .yes :=
  review_iff check_6d95c28e5955_6 e
example : tests check_6d95c28e5955_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第七条（节选）　县级以上人民政府发展改革、教育、公安、人力资源社会保障、卫生健康、退役军人事务、医疗保障等主管部门，应当加强与兵役机关信息共享和业务协同，提高征兵工作信息化水平。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d95c28e5955_7 : Rule :=
  ⟨"县级以上人民政府发展改革、教育、公安、人力资源社会保障、卫生健康、退役军人事务、医疗保障等主管部门，", "本分句依上下文确定的适用主体", "", "加强与兵役机关信息共享和业务协同，提高征兵工作信息化水平", .duty⟩
theorem rule_6d95c28e5955_7 (e : Evidence) :
    review check_6d95c28e5955_7 e = outcome check_6d95c28e5955_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d95c28e5955_7.context = .yes ∧ e.party check_6d95c28e5955_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d95c28e5955_7.action = .yes ∧ qualification check_6d95c28e5955_7 e = .yes :=
  review_iff check_6d95c28e5955_7 e
example : tests check_6d95c28e5955_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
