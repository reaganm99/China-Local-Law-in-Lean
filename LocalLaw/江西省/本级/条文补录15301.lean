import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第二十九条（节选）　三清山管委会应当加强治安、消防管理工作，及时制止、处理破坏风景名胜区资源，危害游客人身、财产安全的行为，确保良好的社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ecad950d4b36_29 : Rule :=
  ⟨"三清山管委会", "本分句依上下文确定的适用主体", "", "加强治安、消防管理工作，及时制止、处理破坏风景名胜区资源，危害游客人身、财产安全的行为，确保良好的社会秩序", .duty⟩
theorem rule_ecad950d4b36_29 (e : Evidence) :
    review check_ecad950d4b36_29 e = outcome check_ecad950d4b36_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecad950d4b36_29.context = .yes ∧ e.party check_ecad950d4b36_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecad950d4b36_29.action = .yes ∧ qualification check_ecad950d4b36_29 e = .yes :=
  review_iff check_ecad950d4b36_29 e
example : tests check_ecad950d4b36_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第十条（节选）　县级以上人民政府及其有关部门应当将专利指标纳入国民经济和社会发展统计范围，纳入科技计划实施评价体系、国有企业绩效考核体系和高等院校、科研机构等事业单位科研绩效考核体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0df11f840b3_10 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "将专利指标纳入国民经济和社会发展统计范围，纳入科技计划实施评价体系、国有企业绩效考核体系和高等院校、科研机构等事业单位科研绩效考核体系", .duty⟩
theorem rule_a0df11f840b3_10 (e : Evidence) :
    review check_a0df11f840b3_10 e = outcome check_a0df11f840b3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0df11f840b3_10.context = .yes ∧ e.party check_a0df11f840b3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0df11f840b3_10.action = .yes ∧ qualification check_a0df11f840b3_10 e = .yes :=
  review_iff check_a0df11f840b3_10 e
example : tests check_a0df11f840b3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第二十九条（节选）　省、设区的市人民政府管理专利工作的部门作出侵权处理决定或者人民法院作出判决后，被请求人对同一专利权再次作出相同的侵权行为，专利权人或者利害关系人请求处理的，省、设区的市人民政府管理专利工作的部门可以直接作出责令其停止侵权行为的处理决定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0df11f840b3_29 : Rule :=
  ⟨"省、设区的市人民政府管理专利工作的部门作出侵权处理决定或者人民法院作出判决后，被请求人对同一专利权再次作出相同的侵权行为，专利权人或者利害关系人请求处理的", "省、设区的市人民政府管理专利工作的部门", "", "直接作出责令其停止侵权行为的处理决定", .choice⟩
theorem rule_a0df11f840b3_29 (e : Evidence) :
    review check_a0df11f840b3_29 e = outcome check_a0df11f840b3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0df11f840b3_29.context = .yes ∧ e.party check_a0df11f840b3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0df11f840b3_29.action = .yes ∧ qualification check_a0df11f840b3_29 e = .yes :=
  review_iff check_a0df11f840b3_29 e
example : tests check_a0df11f840b3_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第三条（节选）　发展中医药事业应当遵循中医药发展规律，坚持中西医并重、传承精华、守正创新的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d8b49744c72_3 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，坚持中西医并重、传承精华、守正创新的原则", .duty⟩
theorem rule_6d8b49744c72_3 (e : Evidence) :
    review check_6d8b49744c72_3 e = outcome check_6d8b49744c72_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d8b49744c72_3.context = .yes ∧ e.party check_6d8b49744c72_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d8b49744c72_3.action = .yes ∧ qualification check_6d8b49744c72_3 e = .yes :=
  review_iff check_6d8b49744c72_3 e
example : tests check_6d8b49744c72_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第八条（节选）　合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，应当征求上一级人民政府中医药主管部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d8b49744c72_8 : Rule :=
  ⟨"合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，", "本分句依上下文确定的适用主体", "", "征求上一级人民政府中医药主管部门的意见", .duty⟩
theorem rule_6d8b49744c72_8 (e : Evidence) :
    review check_6d8b49744c72_8 e = outcome check_6d8b49744c72_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d8b49744c72_8.context = .yes ∧ e.party check_6d8b49744c72_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d8b49744c72_8.action = .yes ∧ qualification check_6d8b49744c72_8 e = .yes :=
  review_iff check_6d8b49744c72_8 e
example : tests check_6d8b49744c72_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第十五条（节选）　经考试取得医师资格的中医医师按照国家有关规定，经培训、考核合格后，可以应用与其专业相关的现代科学技术方法开展医疗活动，并保持和发挥中医药特色和优势。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d8b49744c72_15 : Rule :=
  ⟨"经考试取得医师资格的中医医师按照国家有关规定，经培训、考核合格后，", "本分句依上下文确定的适用主体", "", "应用与其专业相关的现代科学技术方法开展医疗活动，并保持和发挥中医药特色和优势", .choice⟩
theorem rule_6d8b49744c72_15 (e : Evidence) :
    review check_6d8b49744c72_15 e = outcome check_6d8b49744c72_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d8b49744c72_15.context = .yes ∧ e.party check_6d8b49744c72_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d8b49744c72_15.action = .yes ∧ qualification check_6d8b49744c72_15 e = .yes :=
  review_iff check_6d8b49744c72_15 e
example : tests check_6d8b49744c72_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第二十五条（节选）　有条件的县级以上人民政府及其有关部门应当支持中医药产业集群发展，支持中医药企业形成核心品种，扶持独家生产、拥有知识产权或者列入中药保护目录的品种；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d8b49744c72_25 : Rule :=
  ⟨"有条件的县级以上人民政府及其有关部门", "有条件的县级以上人民政府及其有关部门", "", "支持中医药产业集群发展，支持中医药企业形成核心品种，扶持独家生产、拥有知识产权或者列入中药保护目录的品种", .duty⟩
theorem rule_6d8b49744c72_25 (e : Evidence) :
    review check_6d8b49744c72_25 e = outcome check_6d8b49744c72_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d8b49744c72_25.context = .yes ∧ e.party check_6d8b49744c72_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d8b49744c72_25.action = .yes ∧ qualification check_6d8b49744c72_25 e = .yes :=
  review_iff check_6d8b49744c72_25 e
example : tests check_6d8b49744c72_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第四十八条（节选）　县级以上人民政府应当根据本行政区域中医药资源和人才优势，开展中医药对外交流与合作，鼓励有条件的中医药机构将中医药特色服务和产品融入丝绸之路经济带和二十一世纪海上丝绸之路建设；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d8b49744c72_48 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据本行政区域中医药资源和人才优势，开展中医药对外交流与合作，鼓励有条件的中医药机构将中医药特色服务和产品融入丝绸之路经济带和二十一世纪海上丝绸之路建设", .duty⟩
theorem rule_6d8b49744c72_48 (e : Evidence) :
    review check_6d8b49744c72_48 e = outcome check_6d8b49744c72_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d8b49744c72_48.context = .yes ∧ e.party check_6d8b49744c72_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d8b49744c72_48.action = .yes ∧ qualification check_6d8b49744c72_48 e = .yes :=
  review_iff check_6d8b49744c72_48 e
example : tests check_6d8b49744c72_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第五十一条（节选）　省、设区的市人民政府医疗保障主管部门应当按照法定价格管理权限，根据中医医疗服务成本和专业技术价值，合理确定中医医疗服务的收费项目和标准，动态调整中医医疗服务价格。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d8b49744c72_51 : Rule :=
  ⟨"省、设区的市人民政府医疗保障主管部门", "省、设区的市人民政府医疗保障主管部门", "", "按照法定价格管理权限，根据中医医疗服务成本和专业技术价值，合理确定中医医疗服务的收费项目和标准，动态调整中医医疗服务价格", .duty⟩
theorem rule_6d8b49744c72_51 (e : Evidence) :
    review check_6d8b49744c72_51 e = outcome check_6d8b49744c72_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d8b49744c72_51.context = .yes ∧ e.party check_6d8b49744c72_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d8b49744c72_51.action = .yes ∧ qualification check_6d8b49744c72_51 e = .yes :=
  review_iff check_6d8b49744c72_51 e
example : tests check_6d8b49744c72_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第二十六条（节选）　施工单位应当按照合同和批复或者备案的环境影响评价文件、水土保持方案，落实环境保护和水土保持措施，避免破坏生态环境，导致水土流失，防止因施工引发地质灾害、安全隐患；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27bf1934bd0d_26 : Rule :=
  ⟨"施工单位", "施工单位", "", "按照合同和批复或者备案的环境影响评价文件、水土保持方案，落实环境保护和水土保持措施，避免破坏生态环境，导致水土流失，防止因施工引发地质灾害、安全隐患", .duty⟩
theorem rule_27bf1934bd0d_26 (e : Evidence) :
    review check_27bf1934bd0d_26 e = outcome check_27bf1934bd0d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_27bf1934bd0d_26.context = .yes ∧ e.party check_27bf1934bd0d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27bf1934bd0d_26.action = .yes ∧ qualification check_27bf1934bd0d_26 e = .yes :=
  review_iff check_27bf1934bd0d_26 e
example : tests check_27bf1934bd0d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第二条（节选）　在本省行政区域内从事产品生产、销售活动，必须遵守《产品质量法》和本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fa737f7272e_2 : Rule :=
  ⟨"在本省行政区域内从事产品生产、销售活动，", "本分句依上下文确定的适用主体", "", "遵守《产品质量法》和本条例", .duty⟩
theorem rule_4fa737f7272e_2 (e : Evidence) :
    review check_4fa737f7272e_2 e = outcome check_4fa737f7272e_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fa737f7272e_2.context = .yes ∧ e.party check_4fa737f7272e_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fa737f7272e_2.action = .yes ∧ qualification check_4fa737f7272e_2 e = .yes :=
  review_iff check_4fa737f7272e_2 e
example : tests check_4fa737f7272e_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第五条（节选）　县级以上人民政府各主管部门组织产品质量监督检查，必须纳入产品质量监督检查计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fa737f7272e_5 : Rule :=
  ⟨"县级以上人民政府各主管部门组织产品质量监督检查，", "本分句依上下文确定的适用主体", "", "纳入产品质量监督检查计划", .duty⟩
theorem rule_4fa737f7272e_5 (e : Evidence) :
    review check_4fa737f7272e_5 e = outcome check_4fa737f7272e_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fa737f7272e_5.context = .yes ∧ e.party check_4fa737f7272e_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fa737f7272e_5.action = .yes ∧ qualification check_4fa737f7272e_5 e = .yes :=
  review_iff check_4fa737f7272e_5 e
example : tests check_4fa737f7272e_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二条（节选）　江西省人民代表大会常务委员会（以下简称常务委员会）审议议案、作出决定，应当实行民主集中制的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5b9d75f7c1e4_2 : Rule :=
  ⟨"江西省人民代表大会常务委员会（以下简称常务委员会）审议议案、作出决定，", "本分句依上下文确定的适用主体", "", "实行民主集中制的原则", .duty⟩
theorem rule_5b9d75f7c1e4_2 (e : Evidence) :
    review check_5b9d75f7c1e4_2 e = outcome check_5b9d75f7c1e4_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b9d75f7c1e4_2.context = .yes ∧ e.party check_5b9d75f7c1e4_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b9d75f7c1e4_2.action = .yes ∧ qualification check_5b9d75f7c1e4_2 e = .yes :=
  review_iff check_5b9d75f7c1e4_2 e
example : tests check_5b9d75f7c1e4_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二十一条（节选）　省人民代表大会在必要的时候，经主席团决定，可以举行秘密会议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c00bf9c04d49_21 : Rule :=
  ⟨"省人民代表大会在必要的时候，经主席团决定，", "本分句依上下文确定的适用主体", "", "举行秘密会议", .choice⟩
theorem rule_c00bf9c04d49_21 (e : Evidence) :
    review check_c00bf9c04d49_21 e = outcome check_c00bf9c04d49_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c00bf9c04d49_21.context = .yes ∧ e.party check_c00bf9c04d49_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c00bf9c04d49_21.action = .yes ∧ qualification check_c00bf9c04d49_21 e = .yes :=
  review_iff check_c00bf9c04d49_21 e
example : tests check_c00bf9c04d49_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第五条（节选）　工资集体合同中约定的工资，不得低于省人民政府规定的最低工资标准；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_835ef11d152a_5 : Rule :=
  ⟨"工资集体合同中约定的工资，", "本分句依上下文确定的适用主体", "", "低于省人民政府规定的最低工资标准", .ban⟩
theorem rule_835ef11d152a_5 (e : Evidence) :
    review check_835ef11d152a_5 e = outcome check_835ef11d152a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_835ef11d152a_5.context = .yes ∧ e.party check_835ef11d152a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_835ef11d152a_5.action = .yes ∧ qualification check_835ef11d152a_5 e = .yes :=
  review_iff check_835ef11d152a_5 e
example : tests check_835ef11d152a_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第十七条（节选）　职工方和企业方协商确定的劳动定额标准，应当是本企业百分之九十以上的职工在法定工作时间或者劳动合同约定的时间内能够完成的工作量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_835ef11d152a_17 : Rule :=
  ⟨"职工方和企业方协商确定的劳动定额标准，", "本分句依上下文确定的适用主体", "", "是本企业百分之九十以上的职工在法定工作时间或者劳动合同约定的时间内能够完成的工作量", .duty⟩
theorem rule_835ef11d152a_17 (e : Evidence) :
    review check_835ef11d152a_17 e = outcome check_835ef11d152a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_835ef11d152a_17.context = .yes ∧ e.party check_835ef11d152a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_835ef11d152a_17.action = .yes ∧ qualification check_835ef11d152a_17 e = .yes :=
  review_iff check_835ef11d152a_17 e
example : tests check_835ef11d152a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第十条（节选）　行政机关实施具体行政行为，可能影响企业权益的，除法定情形外，应当告知企业实施行政行为的事实、理由、依据，以及依法享有的陈述权、申辩权、听证权等权利和行政救济的途径、方式和期限。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b1dfaaef8bd_10 : Rule :=
  ⟨"行政机关实施具体行政行为，可能影响企业权益的，除法定情形外，", "本分句依上下文确定的适用主体", "", "告知企业实施行政行为的事实、理由、依据，以及依法享有的陈述权、申辩权、听证权等权利和行政救济的途径、方式和期限", .duty⟩
theorem rule_0b1dfaaef8bd_10 (e : Evidence) :
    review check_0b1dfaaef8bd_10 e = outcome check_0b1dfaaef8bd_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b1dfaaef8bd_10.context = .yes ∧ e.party check_0b1dfaaef8bd_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b1dfaaef8bd_10.action = .yes ∧ qualification check_0b1dfaaef8bd_10 e = .yes :=
  review_iff check_0b1dfaaef8bd_10 e
example : tests check_0b1dfaaef8bd_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第五十四条（节选）　县级以上人民政府及有关部门可以委托专业服务机构和中介机构提供安全、质量等监测、检测技术服务，提高监管质量和效率。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_abfeea60a4d5_54 : Rule :=
  ⟨"县级以上人民政府及有关部门", "县级以上人民政府及有关部门", "", "委托专业服务机构和中介机构提供安全、质量等监测、检测技术服务，提高监管质量和效率", .choice⟩
theorem rule_abfeea60a4d5_54 (e : Evidence) :
    review check_abfeea60a4d5_54 e = outcome check_abfeea60a4d5_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_abfeea60a4d5_54.context = .yes ∧ e.party check_abfeea60a4d5_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abfeea60a4d5_54.action = .yes ∧ qualification check_abfeea60a4d5_54 e = .yes :=
  review_iff check_abfeea60a4d5_54 e
example : tests check_abfeea60a4d5_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第二十一条（节选）　因科学研究确需以网捕、电子诱捕等方式猎捕候鸟的，应当依法取得特许猎捕证或者狩猎证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8654a3aeaf9c_21 : Rule :=
  ⟨"因科学研究确需以网捕、电子诱捕等方式猎捕候鸟的，", "本分句依上下文确定的适用主体", "依法", "取得特许猎捕证或者狩猎证", .duty⟩
theorem rule_8654a3aeaf9c_21 (e : Evidence) :
    review check_8654a3aeaf9c_21 e = outcome check_8654a3aeaf9c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8654a3aeaf9c_21.context = .yes ∧ e.party check_8654a3aeaf9c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8654a3aeaf9c_21.action = .yes ∧ qualification check_8654a3aeaf9c_21 e = .yes :=
  review_iff check_8654a3aeaf9c_21 e
example : tests check_8654a3aeaf9c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第二十三条（节选）　候鸟集中分布区的县级或者乡镇人民政府应当明确护林组织负责护鸟工作，划定护鸟责任区，配备专(兼)职护鸟员，加强候鸟保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8654a3aeaf9c_23 : Rule :=
  ⟨"候鸟集中分布区的县级或者乡镇人民政府", "候鸟集中分布区的县级或者乡镇人民政府", "", "明确护林组织负责护鸟工作，划定护鸟责任区，配备专(兼)职护鸟员，加强候鸟保护", .duty⟩
theorem rule_8654a3aeaf9c_23 (e : Evidence) :
    review check_8654a3aeaf9c_23 e = outcome check_8654a3aeaf9c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8654a3aeaf9c_23.context = .yes ∧ e.party check_8654a3aeaf9c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8654a3aeaf9c_23.action = .yes ∧ qualification check_8654a3aeaf9c_23 e = .yes :=
  review_iff check_8654a3aeaf9c_23 e
example : tests check_8654a3aeaf9c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第十四条（节选）　有条件的地区可以配备生命科技馆、健康科普馆、中医药博物馆等公共文化设施；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4043d8a9983f_14 : Rule :=
  ⟨"有条件的地区", "本分句依上下文确定的适用主体", "", "配备生命科技馆、健康科普馆、中医药博物馆等公共文化设施", .choice⟩
theorem rule_4043d8a9983f_14 (e : Evidence) :
    review check_4043d8a9983f_14 e = outcome check_4043d8a9983f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4043d8a9983f_14.context = .yes ∧ e.party check_4043d8a9983f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4043d8a9983f_14.action = .yes ∧ qualification check_4043d8a9983f_14 e = .yes :=
  review_iff check_4043d8a9983f_14 e
example : tests check_4043d8a9983f_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第三十五条（节选）　交通运输综合执法机构和公安机关交通管理部门可以依托公路超限检测站点开展联合治超巡查，对货运车辆进行超限超载检测、检查；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_831da815302e_35 : Rule :=
  ⟨"交通运输综合执法机构和公安机关交通管理部门", "交通运输综合执法机构和公安机关交通管理部门", "", "依托公路超限检测站点开展联合治超巡查，对货运车辆进行超限超载检测、检查", .choice⟩
theorem rule_831da815302e_35 (e : Evidence) :
    review check_831da815302e_35 e = outcome check_831da815302e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_831da815302e_35.context = .yes ∧ e.party check_831da815302e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_831da815302e_35.action = .yes ∧ qualification check_831da815302e_35 e = .yes :=
  review_iff check_831da815302e_35 e
example : tests check_831da815302e_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第三十四条（节选）　经省人民政府批准，交通运输主管部门或者交通运输综合执法机构可以在公路上设置运输车辆轴载质量及车货总质量的检测装置，对超限运输车辆进行检测。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5dd1c93fb7_34 : Rule :=
  ⟨"经省人民政府批准", "交通运输主管部门或者交通运输综合执法机构", "", "在公路上设置运输车辆轴载质量及车货总质量的检测装置，对超限运输车辆进行检测", .choice⟩
theorem rule_ce5dd1c93fb7_34 (e : Evidence) :
    review check_ce5dd1c93fb7_34 e = outcome check_ce5dd1c93fb7_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5dd1c93fb7_34.context = .yes ∧ e.party check_ce5dd1c93fb7_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5dd1c93fb7_34.action = .yes ∧ qualification check_ce5dd1c93fb7_34 e = .yes :=
  review_iff check_ce5dd1c93fb7_34 e
example : tests check_ce5dd1c93fb7_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第四十三条（节选）　规划和新建村镇、开发区以及集贸市场等，应当与公路保持规定的距离，避免在公路两侧对应建设，防止造成公路街道化，保证公路的运行安全与畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ce5dd1c93fb7_43 : Rule :=
  ⟨"规划和新建村镇、开发区以及集贸市场等，", "本分句依上下文确定的适用主体", "", "与公路保持规定的距离，避免在公路两侧对应建设，防止造成公路街道化，保证公路的运行安全与畅通", .duty⟩
theorem rule_ce5dd1c93fb7_43 (e : Evidence) :
    review check_ce5dd1c93fb7_43 e = outcome check_ce5dd1c93fb7_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5dd1c93fb7_43.context = .yes ∧ e.party check_ce5dd1c93fb7_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5dd1c93fb7_43.action = .yes ∧ qualification check_ce5dd1c93fb7_43 e = .yes :=
  review_iff check_ce5dd1c93fb7_43 e
example : tests check_ce5dd1c93fb7_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第八条（节选）　新闻媒体应当宣传强军兴军拥军先进典型，弘扬拥军优属良好社会风尚，引导全社会共同维护军人军属权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2edd1c806f3_8 : Rule :=
  ⟨"新闻媒体", "本分句依上下文确定的适用主体", "", "宣传强军兴军拥军先进典型，弘扬拥军优属良好社会风尚，引导全社会共同维护军人军属权益", .duty⟩
theorem rule_e2edd1c806f3_8 (e : Evidence) :
    review check_e2edd1c806f3_8 e = outcome check_e2edd1c806f3_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2edd1c806f3_8.context = .yes ∧ e.party check_e2edd1c806f3_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2edd1c806f3_8.action = .yes ∧ qualification check_e2edd1c806f3_8 e = .yes :=
  review_iff check_e2edd1c806f3_8 e
example : tests check_e2edd1c806f3_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第二十二条（节选）　对从事个体经营的退役军人，县级以上人民政府应当按照有关规定给予技能培训、创业扶持、税收减免等优惠政策。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2edd1c806f3_22 : Rule :=
  ⟨"对从事个体经营的退役军人", "县级以上人民政府", "", "按照有关规定给予技能培训、创业扶持、税收减免等优惠政策", .duty⟩
theorem rule_e2edd1c806f3_22 (e : Evidence) :
    review check_e2edd1c806f3_22 e = outcome check_e2edd1c806f3_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2edd1c806f3_22.context = .yes ∧ e.party check_e2edd1c806f3_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2edd1c806f3_22.action = .yes ∧ qualification check_e2edd1c806f3_22 e = .yes :=
  review_iff check_e2edd1c806f3_22 e
example : tests check_e2edd1c806f3_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第二十四条（节选）　国有、国有控股和国有资本占主导地位的企业在招收录用职工时，应当安排一定比例的名额用于接收符合本条例第二十三条规定条件的退役士兵。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2edd1c806f3_24 : Rule :=
  ⟨"国有、国有控股和国有资本占主导地位的企业在招收录用职工时，", "本分句依上下文确定的适用主体", "", "安排一定比例的名额用于接收符合本条例第二十三条规定条件的退役士兵", .duty⟩
theorem rule_e2edd1c806f3_24 (e : Evidence) :
    review check_e2edd1c806f3_24 e = outcome check_e2edd1c806f3_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2edd1c806f3_24.context = .yes ∧ e.party check_e2edd1c806f3_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2edd1c806f3_24.action = .yes ∧ qualification check_e2edd1c806f3_24 e = .yes :=
  review_iff check_e2edd1c806f3_24 e
example : tests check_e2edd1c806f3_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第四条（节选）　各级人民政府应当为军人抚恤优待工作提供必要的条件和保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fc0fa2ae057_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "为军人抚恤优待工作提供必要的条件和保障", .duty⟩
theorem rule_4fc0fa2ae057_4 (e : Evidence) :
    review check_4fc0fa2ae057_4 e = outcome check_4fc0fa2ae057_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fc0fa2ae057_4.context = .yes ∧ e.party check_4fc0fa2ae057_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fc0fa2ae057_4.action = .yes ∧ qualification check_4fc0fa2ae057_4 e = .yes :=
  review_iff check_4fc0fa2ae057_4 e
example : tests check_4fc0fa2ae057_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第二十五条（节选）　铁路、公路等客运部门在有条件的车站、码头应当为现役军人和残疾军人设置专门的购票窗口和候车（船）室。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fc0fa2ae057_25 : Rule :=
  ⟨"铁路、公路等客运部门在有条件的车站、码头", "本分句依上下文确定的适用主体", "", "为现役军人和残疾军人设置专门的购票窗口和候车（船）室", .duty⟩
theorem rule_4fc0fa2ae057_25 (e : Evidence) :
    review check_4fc0fa2ae057_25 e = outcome check_4fc0fa2ae057_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fc0fa2ae057_25.context = .yes ∧ e.party check_4fc0fa2ae057_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fc0fa2ae057_25.action = .yes ∧ qualification check_4fc0fa2ae057_25 e = .yes :=
  review_iff check_4fc0fa2ae057_25 e
example : tests check_4fc0fa2ae057_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第二十九条（节选）　一级至六级残疾军人以外的享受抚恤金或者定期定量补助、生活补助的抚恤优待对象，在城镇就业的，参加职工基本医疗保险，按照规定缴费，所在单位确有困难的，所在地县级人民政府应当通过多渠道筹资帮助其参加基本医疗保险；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fc0fa2ae057_29 : Rule :=
  ⟨"一级至六级残疾军人以外的享受抚恤金或者定期定量补助、生活补助的抚恤优待对象，在城镇就业的，参加职工基本医疗保险，按照规定缴费，所在单位确有困难的", "所在地县级人民政府", "", "通过多渠道筹资帮助其参加基本医疗保险", .duty⟩
theorem rule_4fc0fa2ae057_29 (e : Evidence) :
    review check_4fc0fa2ae057_29 e = outcome check_4fc0fa2ae057_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fc0fa2ae057_29.context = .yes ∧ e.party check_4fc0fa2ae057_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fc0fa2ae057_29.action = .yes ∧ qualification check_4fc0fa2ae057_29 e = .yes :=
  review_iff check_4fc0fa2ae057_29 e
example : tests check_4fc0fa2ae057_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第三十九条（节选）　因判处有期徒刑、剥夺政治权利而被中止抚恤优待的人员，在刑满释放或者恢复政治权利后，由本人申请，经省人民政府退役军人事务主管部门批准，可以恢复原享受的抚恤优待。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fc0fa2ae057_39 : Rule :=
  ⟨"因判处有期徒刑、剥夺政治权利而被中止抚恤优待的人员，在刑满释放或者恢复政治权利后，由本人申请，经省人民政府退役军人事务主管部门批准，", "本分句依上下文确定的适用主体", "", "恢复原享受的抚恤优待", .choice⟩
theorem rule_4fc0fa2ae057_39 (e : Evidence) :
    review check_4fc0fa2ae057_39 e = outcome check_4fc0fa2ae057_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fc0fa2ae057_39.context = .yes ∧ e.party check_4fc0fa2ae057_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fc0fa2ae057_39.action = .yes ∧ qualification check_4fc0fa2ae057_39 e = .yes :=
  review_iff check_4fc0fa2ae057_39 e
example : tests check_4fc0fa2ae057_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第十九条（节选）　向农田灌溉渠道排放工业废水、城镇污水的，应当进行无害化处理，保证其下游最近灌溉取水点的水质符合国家规定的农田灌溉水质标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9daca2d18a89_19 : Rule :=
  ⟨"向农田灌溉渠道排放工业废水、城镇污水的，", "本分句依上下文确定的适用主体", "", "进行无害化处理，保证其下游最近灌溉取水点的水质符合国家规定的农田灌溉水质标准", .duty⟩
theorem rule_9daca2d18a89_19 (e : Evidence) :
    review check_9daca2d18a89_19 e = outcome check_9daca2d18a89_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_9daca2d18a89_19.context = .yes ∧ e.party check_9daca2d18a89_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9daca2d18a89_19.action = .yes ∧ qualification check_9daca2d18a89_19 e = .yes :=
  review_iff check_9daca2d18a89_19 e
example : tests check_9daca2d18a89_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第十八条（节选）　属于同一适宜生态区的其他省、自治区、直辖市审定的主要农作物品种，引种到本省的，引种者应当将引种的品种和区域报省人民政府农业农村主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_71ae564d8fc3_18 : Rule :=
  ⟨"属于同一适宜生态区的其他省、自治区、直辖市审定的主要农作物品种，引种到本省的，引种者", "本分句依上下文确定的适用主体", "", "将引种的品种和区域报省人民政府农业农村主管部门备案", .duty⟩
theorem rule_71ae564d8fc3_18 (e : Evidence) :
    review check_71ae564d8fc3_18 e = outcome check_71ae564d8fc3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_71ae564d8fc3_18.context = .yes ∧ e.party check_71ae564d8fc3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71ae564d8fc3_18.action = .yes ∧ qualification check_71ae564d8fc3_18 e = .yes :=
  review_iff check_71ae564d8fc3_18 e
example : tests check_71ae564d8fc3_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第十九条（节选）　对农民依法建房申请办理土地使用权证、房屋所有权证等证件的，除按规定收取证件工本费外，不得收取其他行政事业性费用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_56059db365a8_19 : Rule :=
  ⟨"对农民依法建房申请办理土地使用权证、房屋所有权证等证件的，除按规定收取证件工本费外，", "本分句依上下文确定的适用主体", "", "收取其他行政事业性费用", .ban⟩
theorem rule_56059db365a8_19 (e : Evidence) :
    review check_56059db365a8_19 e = outcome check_56059db365a8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_56059db365a8_19.context = .yes ∧ e.party check_56059db365a8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56059db365a8_19.action = .yes ∧ qualification check_56059db365a8_19 e = .yes :=
  review_iff check_56059db365a8_19 e
example : tests check_56059db365a8_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第十六条（节选）　动物医院、动物诊所以及其他提供动物诊疗服务的机构，应当依法取得动物诊疗许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e318118f0e45_16 : Rule :=
  ⟨"动物医院、动物诊所以及其他提供动物诊疗服务的机构，", "本分句依上下文确定的适用主体", "依法", "取得动物诊疗许可证", .duty⟩
theorem rule_e318118f0e45_16 (e : Evidence) :
    review check_e318118f0e45_16 e = outcome check_e318118f0e45_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e318118f0e45_16.context = .yes ∧ e.party check_e318118f0e45_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e318118f0e45_16.action = .yes ∧ qualification check_e318118f0e45_16 e = .yes :=
  review_iff check_e318118f0e45_16 e
example : tests check_e318118f0e45_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第二十一条（节选）　必要时，上级人民政府可以责成下级人民政府对疫区实行封锁。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e318118f0e45_21 : Rule :=
  ⟨"必要时", "上级人民政府", "", "责成下级人民政府对疫区实行封锁", .choice⟩
theorem rule_e318118f0e45_21 (e : Evidence) :
    review check_e318118f0e45_21 e = outcome check_e318118f0e45_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e318118f0e45_21.context = .yes ∧ e.party check_e318118f0e45_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e318118f0e45_21.action = .yes ∧ qualification check_e318118f0e45_21 e = .yes :=
  review_iff check_e318118f0e45_21 e
example : tests check_e318118f0e45_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第二十四条（节选）　医疗纠纷发生后，病历资料应当在医患双方当事人在场的情况下进行确认，签字或者盖章后封存。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bc161365c4e_24 : Rule :=
  ⟨"医疗纠纷发生后", "病历资料", "", "在医患双方当事人在场的情况下进行确认，签字或者盖章后封存", .duty⟩
theorem rule_6bc161365c4e_24 (e : Evidence) :
    review check_6bc161365c4e_24 e = outcome check_6bc161365c4e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bc161365c4e_24.context = .yes ∧ e.party check_6bc161365c4e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bc161365c4e_24.action = .yes ∧ qualification check_6bc161365c4e_24 e = .yes :=
  review_iff check_6bc161365c4e_24 e
example : tests check_6bc161365c4e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第三十八条（节选）　医疗纠纷人民调解工作应当坚持自愿、合法、平等原则，尊重当事人的权利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bc161365c4e_38 : Rule :=
  ⟨"医疗纠纷人民调解工作", "医疗纠纷人民调解工作", "", "坚持自愿、合法、平等原则，尊重当事人的权利", .duty⟩
theorem rule_6bc161365c4e_38 (e : Evidence) :
    review check_6bc161365c4e_38 e = outcome check_6bc161365c4e_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bc161365c4e_38.context = .yes ∧ e.party check_6bc161365c4e_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bc161365c4e_38.action = .yes ∧ qualification check_6bc161365c4e_38 e = .yes :=
  review_iff check_6bc161365c4e_38 e
example : tests check_6bc161365c4e_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第五条（节选）　工商行政管理部门负责商品交易市场的监督管理，应当为市场提供服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7380a93e5b7d_5 : Rule :=
  ⟨"工商行政管理部门负责商品交易市场的监督管理，", "本分句依上下文确定的适用主体", "", "为市场提供服务", .duty⟩
theorem rule_7380a93e5b7d_5 (e : Evidence) :
    review check_7380a93e5b7d_5 e = outcome check_7380a93e5b7d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7380a93e5b7d_5.context = .yes ∧ e.party check_7380a93e5b7d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7380a93e5b7d_5.action = .yes ∧ qualification check_7380a93e5b7d_5 e = .yes :=
  review_iff check_7380a93e5b7d_5 e
example : tests check_7380a93e5b7d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第二十七条（节选）　设区的市、县（市、区）人民政府应当建立城市基础设施改造协调联动机制，统筹推进城市交通和燃气、给排水、供电、通信等地下管网管廊的规划、建设和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17ff11528cde_27 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "设区的市、县（市、区）人民政府", "", "建立城市基础设施改造协调联动机制，统筹推进城市交通和燃气、给排水、供电、通信等地下管网管廊的规划、建设和管理", .duty⟩
theorem rule_17ff11528cde_27 (e : Evidence) :
    review check_17ff11528cde_27 e = outcome check_17ff11528cde_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_17ff11528cde_27.context = .yes ∧ e.party check_17ff11528cde_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17ff11528cde_27.action = .yes ∧ qualification check_17ff11528cde_27 e = .yes :=
  review_iff check_17ff11528cde_27 e
example : tests check_17ff11528cde_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第二十九条（节选）　实施城市生态系统修复，应当统筹绿色空间、滨水空间、小微空间、慢行系统和边角地、插花地、夹心地等，保护和修复绿地、水域、湿地等公共生态空间；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17ff11528cde_29 : Rule :=
  ⟨"实施城市生态系统修复，", "本分句依上下文确定的适用主体", "", "统筹绿色空间、滨水空间、小微空间、慢行系统和边角地、插花地、夹心地等，保护和修复绿地、水域、湿地等公共生态空间", .duty⟩
theorem rule_17ff11528cde_29 (e : Evidence) :
    review check_17ff11528cde_29 e = outcome check_17ff11528cde_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_17ff11528cde_29.context = .yes ∧ e.party check_17ff11528cde_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17ff11528cde_29.action = .yes ∧ qualification check_17ff11528cde_29 e = .yes :=
  review_iff check_17ff11528cde_29 e
example : tests check_17ff11528cde_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第十条（节选）　食品药品监督主管部门应当加强对学校食品安全教育的指导和有关食品安全法律、法规的宣传，定期对学校食堂及周边地区餐饮、食品安全状况进行监督、检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16bc05201aec_10 : Rule :=
  ⟨"食品药品监督主管部门", "食品药品监督主管部门", "", "加强对学校食品安全教育的指导和有关食品安全法律、法规的宣传，定期对学校食堂及周边地区餐饮、食品安全状况进行监督、检查", .duty⟩
theorem rule_16bc05201aec_10 (e : Evidence) :
    review check_16bc05201aec_10 e = outcome check_16bc05201aec_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_16bc05201aec_10.context = .yes ∧ e.party check_16bc05201aec_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16bc05201aec_10.action = .yes ∧ qualification check_16bc05201aec_10 e = .yes :=
  review_iff check_16bc05201aec_10 e
example : tests check_16bc05201aec_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第十八条（节选）　从业人员发现事故隐患或者其他不安全因素，应当立即向现场安全生产管理人员或者本单位负责人报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3dc590c7f321_18 : Rule :=
  ⟨"从业人员发现事故隐患或者其他不安全因素，", "本分句依上下文确定的适用主体", "立即", "向现场安全生产管理人员或者本单位负责人报告", .duty⟩
theorem rule_3dc590c7f321_18 (e : Evidence) :
    review check_3dc590c7f321_18 e = outcome check_3dc590c7f321_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc590c7f321_18.context = .yes ∧ e.party check_3dc590c7f321_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc590c7f321_18.action = .yes ∧ qualification check_3dc590c7f321_18 e = .yes :=
  review_iff check_3dc590c7f321_18 e
example : tests check_3dc590c7f321_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第二十二条（节选）　负有安全生产监督管理职责的部门应当督促、指导生产经营单位落实安全风险分级管控责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3dc590c7f321_22 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "督促、指导生产经营单位落实安全风险分级管控责任", .duty⟩
theorem rule_3dc590c7f321_22 (e : Evidence) :
    review check_3dc590c7f321_22 e = outcome check_3dc590c7f321_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc590c7f321_22.context = .yes ∧ e.party check_3dc590c7f321_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc590c7f321_22.action = .yes ∧ qualification check_3dc590c7f321_22 e = .yes :=
  review_iff check_3dc590c7f321_22 e
example : tests check_3dc590c7f321_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第二十五条（节选）　生产经营单位委托其他单位或者个人进行危险作业的，应当与受托方签订安全生产管理协议，查验其安全生产条件和相应资质，并对受托方安全生产工作统一协调管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3dc590c7f321_25 : Rule :=
  ⟨"生产经营单位委托其他单位或者个人进行危险作业的，", "本分句依上下文确定的适用主体", "", "与受托方签订安全生产管理协议，查验其安全生产条件和相应资质，并对受托方安全生产工作统一协调管理", .duty⟩
theorem rule_3dc590c7f321_25 (e : Evidence) :
    review check_3dc590c7f321_25 e = outcome check_3dc590c7f321_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc590c7f321_25.context = .yes ∧ e.party check_3dc590c7f321_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc590c7f321_25.action = .yes ∧ qualification check_3dc590c7f321_25 e = .yes :=
  review_iff check_3dc590c7f321_25 e
example : tests check_3dc590c7f321_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第三十一条（节选）　生产经营单位应当依法参加工伤保险，按时足额为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3dc590c7f321_31 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，按时足额为从业人员缴纳保险费", .duty⟩
theorem rule_3dc590c7f321_31 (e : Evidence) :
    review check_3dc590c7f321_31 e = outcome check_3dc590c7f321_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc590c7f321_31.context = .yes ∧ e.party check_3dc590c7f321_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc590c7f321_31.action = .yes ∧ qualification check_3dc590c7f321_31 e = .yes :=
  review_iff check_3dc590c7f321_31 e
example : tests check_3dc590c7f321_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第四十条（节选）　各级人民政府应当合理规划生产经营单位选址和基础设施建设、居民生活区空间布局，对重点行业、重点区域、重点企业实行风险预警控制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3dc590c7f321_40 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "合理规划生产经营单位选址和基础设施建设、居民生活区空间布局，对重点行业、重点区域、重点企业实行风险预警控制", .duty⟩
theorem rule_3dc590c7f321_40 (e : Evidence) :
    review check_3dc590c7f321_40 e = outcome check_3dc590c7f321_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_3dc590c7f321_40.context = .yes ∧ e.party check_3dc590c7f321_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3dc590c7f321_40.action = .yes ∧ qualification check_3dc590c7f321_40 e = .yes :=
  review_iff check_3dc590c7f321_40 e
example : tests check_3dc590c7f321_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第二十条（节选）　承包期内，发包方不得收回承包地。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e091b4510f99_20 : Rule :=
  ⟨"承包期内，发包方", "本分句依上下文确定的适用主体", "", "收回承包地", .ban⟩
theorem rule_e091b4510f99_20 (e : Evidence) :
    review check_e091b4510f99_20 e = outcome check_e091b4510f99_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e091b4510f99_20.context = .yes ∧ e.party check_e091b4510f99_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e091b4510f99_20.action = .yes ∧ qualification check_e091b4510f99_20 e = .yes :=
  review_iff check_e091b4510f99_20 e
example : tests check_e091b4510f99_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第二十一条（节选）　承包期内，妇女结婚，在新居住地未取得承包地的，发包方不得收回其原承包地；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e091b4510f99_21 : Rule :=
  ⟨"承包期内，妇女结婚，在新居住地未取得承包地的，发包方", "本分句依上下文确定的适用主体", "", "收回其原承包地", .ban⟩
theorem rule_e091b4510f99_21 (e : Evidence) :
    review check_e091b4510f99_21 e = outcome check_e091b4510f99_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e091b4510f99_21.context = .yes ∧ e.party check_e091b4510f99_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e091b4510f99_21.action = .yes ∧ qualification check_e091b4510f99_21 e = .yes :=
  review_iff check_e091b4510f99_21 e
example : tests check_e091b4510f99_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第五条（节选）　常务委员会行使监督职权，应当坚持和发展全过程人民民主，广泛听取各方面意见；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_269aa5382a83_5 : Rule :=
  ⟨"常务委员会行使监督职权，", "本分句依上下文确定的适用主体", "", "坚持和发展全过程人民民主，广泛听取各方面意见", .duty⟩
theorem rule_269aa5382a83_5 (e : Evidence) :
    review check_269aa5382a83_5 e = outcome check_269aa5382a83_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_269aa5382a83_5.context = .yes ∧ e.party check_269aa5382a83_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_269aa5382a83_5.action = .yes ∧ qualification check_269aa5382a83_5 e = .yes :=
  review_iff check_269aa5382a83_5 e
example : tests check_269aa5382a83_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第十六条（节选）　地名用字，以及车站、机场、码头、港口、体育馆、医院、电影院、博物馆、展览馆、旅游景点、广场、公园等公共场所用字，应当使用规范汉字。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5347b250296c_16 : Rule :=
  ⟨"地名用字，以及车站、机场、码头、港口、体育馆、医院、电影院、博物馆、展览馆、旅游景点、广场、公园等公共场所用字，", "本分句依上下文确定的适用主体", "", "使用规范汉字", .duty⟩
theorem rule_5347b250296c_16 (e : Evidence) :
    review check_5347b250296c_16 e = outcome check_5347b250296c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5347b250296c_16.context = .yes ∧ e.party check_5347b250296c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5347b250296c_16.action = .yes ∧ qualification check_5347b250296c_16 e = .yes :=
  review_iff check_5347b250296c_16 e
example : tests check_5347b250296c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第五十三条（节选）　决定应当公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a99591739121_53 : Rule :=
  ⟨"决定", "决定", "", "公布", .duty⟩
theorem rule_a99591739121_53 (e : Evidence) :
    review check_a99591739121_53 e = outcome check_a99591739121_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_a99591739121_53.context = .yes ∧ e.party check_a99591739121_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a99591739121_53.action = .yes ∧ qualification check_a99591739121_53 e = .yes :=
  review_iff check_a99591739121_53 e
example : tests check_a99591739121_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第二十三条（节选）　用人单位应当每一至二年组织一次对女职工的妇科疾病、乳腺疾病检查以及妇女特殊需要的其他健康检查，定期开展乳腺癌、宫颈癌筛查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59500a935225_23 : Rule :=
  ⟨"用人单位", "用人单位", "", "每一至二年组织一次对女职工的妇科疾病、乳腺疾病检查以及妇女特殊需要的其他健康检查，定期开展乳腺癌、宫颈癌筛查", .duty⟩
theorem rule_59500a935225_23 (e : Evidence) :
    review check_59500a935225_23 e = outcome check_59500a935225_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_59500a935225_23.context = .yes ∧ e.party check_59500a935225_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59500a935225_23.action = .yes ∧ qualification check_59500a935225_23 e = .yes :=
  review_iff check_59500a935225_23 e
example : tests check_59500a935225_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第十条（节选）　安置归侨的农场所在地的人民政府，应当将农场的教育、卫生、治安等工作，纳入当地国民经济和社会发展规划进行统一管理，并根据需要合理设置学校、医疗保健等机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4fac66943432_10 : Rule :=
  ⟨"安置归侨的农场所在地的人民政府，", "本分句依上下文确定的适用主体", "", "将农场的教育、卫生、治安等工作，纳入当地国民经济和社会发展规划进行统一管理，并根据需要合理设置学校、医疗保健等机构", .duty⟩
theorem rule_4fac66943432_10 (e : Evidence) :
    review check_4fac66943432_10 e = outcome check_4fac66943432_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fac66943432_10.context = .yes ∧ e.party check_4fac66943432_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fac66943432_10.action = .yes ∧ qualification check_4fac66943432_10 e = .yes :=
  review_iff check_4fac66943432_10 e
example : tests check_4fac66943432_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第六条（节选）　其他国家机关、企业事业单位和社会组织应当支持和参与慈善活动，共同促进慈善事业发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7594f51f245_6 : Rule :=
  ⟨"其他国家机关、企业事业单位和社会组织", "其他国家机关、企业事业单位和社会组织", "", "支持和参与慈善活动，共同促进慈善事业发展", .duty⟩
theorem rule_b7594f51f245_6 (e : Evidence) :
    review check_b7594f51f245_6 e = outcome check_b7594f51f245_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7594f51f245_6.context = .yes ∧ e.party check_b7594f51f245_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7594f51f245_6.action = .yes ∧ qualification check_b7594f51f245_6 e = .yes :=
  review_iff check_b7594f51f245_6 e
example : tests check_b7594f51f245_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第五十八条（节选）　省人民政府有关部门应当建立各自的招标投标活动违法行为记录公告系统，记载公告招标人、招标代理机构、投标人、评标委员会成员等招标投标活动参加人的违法行为及处理结果，并逐步对接银行、税务、社保、工商、质监、司法等征信系统，实现诚信信息资源共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db8c38cd5f79_58 : Rule :=
  ⟨"省人民政府有关部门", "省人民政府有关部门", "", "建立各自的招标投标活动违法行为记录公告系统，记载公告招标人、招标代理机构、投标人、评标委员会成员等招标投标活动参加人的违法行为及处理结果，并逐步对接银行、税务、社保、工商、质监、司法等征信系统，实现诚信信息资源共享", .duty⟩
theorem rule_db8c38cd5f79_58 (e : Evidence) :
    review check_db8c38cd5f79_58 e = outcome check_db8c38cd5f79_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_db8c38cd5f79_58.context = .yes ∧ e.party check_db8c38cd5f79_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db8c38cd5f79_58.action = .yes ∧ qualification check_db8c38cd5f79_58 e = .yes :=
  review_iff check_db8c38cd5f79_58 e
example : tests check_db8c38cd5f79_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第六条（节选）　多民族村民居住的村，村民委员会应当教育和引导各民族村民增进团结、互相尊重、互相帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a76189e16ff2_6 : Rule :=
  ⟨"多民族村民居住的村", "村民委员会", "", "教育和引导各民族村民增进团结、互相尊重、互相帮助", .duty⟩
theorem rule_a76189e16ff2_6 (e : Evidence) :
    review check_a76189e16ff2_6 e = outcome check_a76189e16ff2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a76189e16ff2_6.context = .yes ∧ e.party check_a76189e16ff2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a76189e16ff2_6.action = .yes ∧ qualification check_a76189e16ff2_6 e = .yes :=
  review_iff check_a76189e16ff2_6 e
example : tests check_a76189e16ff2_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第二十二条（节选）　县级医学技术鉴定委员会的成员，应当具有主治医师以上专业技术职务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_930992925cd6_22 : Rule :=
  ⟨"县级医学技术鉴定委员会的成员，", "本分句依上下文确定的适用主体", "", "具有主治医师以上专业技术职务", .duty⟩
theorem rule_930992925cd6_22 (e : Evidence) :
    review check_930992925cd6_22 e = outcome check_930992925cd6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_930992925cd6_22.context = .yes ∧ e.party check_930992925cd6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930992925cd6_22.action = .yes ∧ qualification check_930992925cd6_22 e = .yes :=
  review_iff check_930992925cd6_22 e
example : tests check_930992925cd6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第二十五条（节选）　申请医学技术鉴定应当缴纳鉴定成本费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_930992925cd6_25 : Rule :=
  ⟨"申请医学技术鉴定", "本分句依上下文确定的适用主体", "", "缴纳鉴定成本费用", .duty⟩
theorem rule_930992925cd6_25 (e : Evidence) :
    review check_930992925cd6_25 e = outcome check_930992925cd6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_930992925cd6_25.context = .yes ∧ e.party check_930992925cd6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930992925cd6_25.action = .yes ∧ qualification check_930992925cd6_25 e = .yes :=
  review_iff check_930992925cd6_25 e
example : tests check_930992925cd6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第二十六条（节选）　医疗、保健机构和人员从事婚前医学检查、助产技术服务、施行结扎手术和终止妊娠手术，应当经县级人民政府卫生健康主管部门许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_930992925cd6_26 : Rule :=
  ⟨"医疗、保健机构和人员从事婚前医学检查、助产技术服务、施行结扎手术和终止妊娠手术，", "本分句依上下文确定的适用主体", "", "经县级人民政府卫生健康主管部门许可", .duty⟩
theorem rule_930992925cd6_26 (e : Evidence) :
    review check_930992925cd6_26 e = outcome check_930992925cd6_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_930992925cd6_26.context = .yes ∧ e.party check_930992925cd6_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_930992925cd6_26.action = .yes ∧ qualification check_930992925cd6_26 e = .yes :=
  review_iff check_930992925cd6_26 e
example : tests check_930992925cd6_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第二十二条（节选）　县级以上人民政府应当加强对人工影响天气工作的领导，将人工影响天气工作纳入当地气象灾害防御规划，提供所需的条件和经费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9cd050fb1b9_22 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对人工影响天气工作的领导，将人工影响天气工作纳入当地气象灾害防御规划，提供所需的条件和经费", .duty⟩
theorem rule_f9cd050fb1b9_22 (e : Evidence) :
    review check_f9cd050fb1b9_22 e = outcome check_f9cd050fb1b9_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9cd050fb1b9_22.context = .yes ∧ e.party check_f9cd050fb1b9_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9cd050fb1b9_22.action = .yes ∧ qualification check_f9cd050fb1b9_22 e = .yes :=
  review_iff check_f9cd050fb1b9_22 e
example : tests check_f9cd050fb1b9_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第三十四条（节选）　从事开发建设商品房的经营者，应当向消费者书面明示商品房的准确地址、栋号、单元、楼层、房号、建筑面积、套内面积、公摊面积、公共配套设施、交付使用日期、单价、总价（单价×建筑面积）、产权证办理期限、前期物业管理、售后服务、保修责任、保修范围、保修期限、《住宅质量保证书》《住宅使用说明书》，以及在其经营场所的醒目位置明示《建设用地规划许可证》《建设工程规划许可证》《商品房销售〈预售〉许可证》《国有土地使用证》《建筑工程施工许可证》等事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35382b1984c0_34 : Rule :=
  ⟨"从事开发建设商品房的经营者，", "本分句依上下文确定的适用主体", "", "向消费者书面明示商品房的准确地址、栋号、单元、楼层、房号、建筑面积、套内面积、公摊面积、公共配套设施、交付使用日期、单价、总价（单价×建筑面积）、产权证办理期限、前期物业管理、售后服务、保修责任、保修范围、保修期限、《住宅质量保证书》《住宅使用说明书》，以及在其经营场所的醒目位置明示《建设用地规划许可证》《建设工程规划许可证》《商品房销售〈预售〉许可证》《国有土地使用证》《建筑工程施工许可证》等事项", .duty⟩
theorem rule_35382b1984c0_34 (e : Evidence) :
    review check_35382b1984c0_34 e = outcome check_35382b1984c0_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_35382b1984c0_34.context = .yes ∧ e.party check_35382b1984c0_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35382b1984c0_34.action = .yes ∧ qualification check_35382b1984c0_34 e = .yes :=
  review_iff check_35382b1984c0_34 e
example : tests check_35382b1984c0_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第三十八条（节选）　养老机构的经营者应当与接受服务的老年人或者其代理人签订服务协议，明确双方的权利、义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35382b1984c0_38 : Rule :=
  ⟨"养老机构的经营者", "养老机构的经营者", "", "与接受服务的老年人或者其代理人签订服务协议，明确双方的权利、义务", .duty⟩
theorem rule_35382b1984c0_38 (e : Evidence) :
    review check_35382b1984c0_38 e = outcome check_35382b1984c0_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_35382b1984c0_38.context = .yes ∧ e.party check_35382b1984c0_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35382b1984c0_38.action = .yes ∧ qualification check_35382b1984c0_38 e = .yes :=
  review_iff check_35382b1984c0_38 e
example : tests check_35382b1984c0_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第十一条（节选）　煤矿企业在建设和生产中，必须执行国家和行业的安全生产标准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_837e4969f6ce_11 : Rule :=
  ⟨"煤矿企业在建设和生产中，", "本分句依上下文确定的适用主体", "", "执行国家和行业的安全生产标准", .duty⟩
theorem rule_837e4969f6ce_11 (e : Evidence) :
    review check_837e4969f6ce_11 e = outcome check_837e4969f6ce_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_837e4969f6ce_11.context = .yes ∧ e.party check_837e4969f6ce_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_837e4969f6ce_11.action = .yes ∧ qualification check_837e4969f6ce_11 e = .yes :=
  review_iff check_837e4969f6ce_11 e
example : tests check_837e4969f6ce_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第十一条（节选）　红十字会对公安、铁路、交通、商业、民航、旅游以及采掘、地质勘察等容易发生意外伤害的单位，重点进行初级卫生救护培训，有关单位应当予以协助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_161d08e058a3_11 : Rule :=
  ⟨"红十字会对公安、铁路、交通、商业、民航、旅游以及采掘、地质勘察等容易发生意外伤害的单位，重点进行初级卫生救护培训", "有关单位", "", "予以协助", .duty⟩
theorem rule_161d08e058a3_11 (e : Evidence) :
    review check_161d08e058a3_11 e = outcome check_161d08e058a3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_161d08e058a3_11.context = .yes ∧ e.party check_161d08e058a3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_161d08e058a3_11.action = .yes ∧ qualification check_161d08e058a3_11 e = .yes :=
  review_iff check_161d08e058a3_11 e
example : tests check_161d08e058a3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第三十条（节选）　县级以上人民政府管理机关事务工作的机构应当会同同级有关部门对本级公共机构实行能源消耗定额管理，制定并组织实施本级公共机构既有建筑节能改造计划，督促本级公共机构按照规定开展能源审计。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c18e0e5a40f5_30 : Rule :=
  ⟨"县级以上人民政府管理机关事务工作的机构", "县级以上人民政府管理机关事务工作的机构", "", "会同同级有关部门对本级公共机构实行能源消耗定额管理，制定并组织实施本级公共机构既有建筑节能改造计划，督促本级公共机构按照规定开展能源审计", .duty⟩
theorem rule_c18e0e5a40f5_30 (e : Evidence) :
    review check_c18e0e5a40f5_30 e = outcome check_c18e0e5a40f5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c18e0e5a40f5_30.context = .yes ∧ e.party check_c18e0e5a40f5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c18e0e5a40f5_30.action = .yes ∧ qualification check_c18e0e5a40f5_30 e = .yes :=
  review_iff check_c18e0e5a40f5_30 e
example : tests check_c18e0e5a40f5_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第十条（节选）　省人民政府财政和价格主管部门应当依法核定道路清障施救的收费项目和收费标准，并依法加强监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_618dfc6ecd17_10 : Rule :=
  ⟨"省人民政府财政和价格主管部门", "省人民政府财政和价格主管部门", "依法", "核定道路清障施救的收费项目和收费标准，并依法加强监督", .duty⟩
theorem rule_618dfc6ecd17_10 (e : Evidence) :
    review check_618dfc6ecd17_10 e = outcome check_618dfc6ecd17_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_10.context = .yes ∧ e.party check_618dfc6ecd17_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_10.action = .yes ∧ qualification check_618dfc6ecd17_10 e = .yes :=
  review_iff check_618dfc6ecd17_10 e
example : tests check_618dfc6ecd17_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第四十二条（节选）　机动车上道路行驶，不得超过限速标志或者标线标明的速度。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_618dfc6ecd17_42 : Rule :=
  ⟨"机动车上道路行驶，", "本分句依上下文确定的适用主体", "", "超过限速标志或者标线标明的速度", .ban⟩
theorem rule_618dfc6ecd17_42 (e : Evidence) :
    review check_618dfc6ecd17_42 e = outcome check_618dfc6ecd17_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_42.context = .yes ∧ e.party check_618dfc6ecd17_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_42.action = .yes ∧ qualification check_618dfc6ecd17_42 e = .yes :=
  review_iff check_618dfc6ecd17_42 e
example : tests check_618dfc6ecd17_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第七十一条（节选）　公安机关交通管理部门及其交通警察，对情节轻微、未影响道路通行的道路交通安全违法行为人，应当坚持教育为主的原则，给予口头警告后放行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_618dfc6ecd17_71 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察，对情节轻微、未影响道路通行的道路交通安全违法行为人，", "本分句依上下文确定的适用主体", "", "坚持教育为主的原则，给予口头警告后放行", .duty⟩
theorem rule_618dfc6ecd17_71 (e : Evidence) :
    review check_618dfc6ecd17_71 e = outcome check_618dfc6ecd17_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_618dfc6ecd17_71.context = .yes ∧ e.party check_618dfc6ecd17_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_618dfc6ecd17_71.action = .yes ∧ qualification check_618dfc6ecd17_71 e = .yes :=
  review_iff check_618dfc6ecd17_71 e
example : tests check_618dfc6ecd17_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第六条（节选）　在自然保护区内的乡镇人民政府及其归属的县级人民政府，应当支持、协助自然保护区管理部门依法查处侵占或者破坏野生动物资源的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef334dbfde52_6 : Rule :=
  ⟨"在自然保护区内的乡镇人民政府及其归属的县级人民政府，", "本分句依上下文确定的适用主体", "", "支持、协助自然保护区管理部门依法查处侵占或者破坏野生动物资源的行为", .duty⟩
theorem rule_ef334dbfde52_6 (e : Evidence) :
    review check_ef334dbfde52_6 e = outcome check_ef334dbfde52_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef334dbfde52_6.context = .yes ∧ e.party check_ef334dbfde52_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef334dbfde52_6.action = .yes ∧ qualification check_ef334dbfde52_6 e = .yes :=
  review_iff check_ef334dbfde52_6 e
example : tests check_ef334dbfde52_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第九条（节选）　省人民政府野生动物主管部门应当每五年组织开展一次野生动物资源调查，建立资源档案，并根据野生动物种群动态、栖息地变化，制定和调整野生动物保护名录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef334dbfde52_9 : Rule :=
  ⟨"省人民政府野生动物主管部门", "省人民政府野生动物主管部门", "", "每五年组织开展一次野生动物资源调查，建立资源档案，并根据野生动物种群动态、栖息地变化，制定和调整野生动物保护名录", .duty⟩
theorem rule_ef334dbfde52_9 (e : Evidence) :
    review check_ef334dbfde52_9 e = outcome check_ef334dbfde52_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef334dbfde52_9.context = .yes ∧ e.party check_ef334dbfde52_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef334dbfde52_9.action = .yes ∧ qualification check_ef334dbfde52_9 e = .yes :=
  review_iff check_ef334dbfde52_9 e
example : tests check_ef334dbfde52_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第十五条（节选）　县级以上人民政府野生动物主管部门可以设立野生动物保护发展专项资金。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef334dbfde52_15 : Rule :=
  ⟨"县级以上人民政府野生动物主管部门", "县级以上人民政府野生动物主管部门", "", "设立野生动物保护发展专项资金", .choice⟩
theorem rule_ef334dbfde52_15 (e : Evidence) :
    review check_ef334dbfde52_15 e = outcome check_ef334dbfde52_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef334dbfde52_15.context = .yes ∧ e.party check_ef334dbfde52_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef334dbfde52_15.action = .yes ∧ qualification check_ef334dbfde52_15 e = .yes :=
  review_iff check_ef334dbfde52_15 e
example : tests check_ef334dbfde52_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第二十条（节选）　对种群稳定、数量较大、需要进行种群结构调整的省级重点保护野生动物可以实行年度猎捕量限额管理，具体名录由省人民政府野生动物主管部门制定、调整并公布。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef334dbfde52_20 : Rule :=
  ⟨"对种群稳定、数量较大、需要进行种群结构调整的省级重点保护野生动物", "本分句依上下文确定的适用主体", "", "实行年度猎捕量限额管理，具体名录由省人民政府野生动物主管部门制定、调整并公布", .choice⟩
theorem rule_ef334dbfde52_20 (e : Evidence) :
    review check_ef334dbfde52_20 e = outcome check_ef334dbfde52_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef334dbfde52_20.context = .yes ∧ e.party check_ef334dbfde52_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef334dbfde52_20.action = .yes ∧ qualification check_ef334dbfde52_20 e = .yes :=
  review_iff check_ef334dbfde52_20 e
example : tests check_ef334dbfde52_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第二十七条（节选）　机关、团体、企业事业单位以及其他组织应当加强意识形态安全工作，落实意识形态阵地建设和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27be0a16f300_27 : Rule :=
  ⟨"机关、团体、企业事业单位以及其他组织", "机关、团体、企业事业单位以及其他组织", "", "加强意识形态安全工作，落实意识形态阵地建设和管理", .duty⟩
theorem rule_27be0a16f300_27 (e : Evidence) :
    review check_27be0a16f300_27 e = outcome check_27be0a16f300_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_27be0a16f300_27.context = .yes ∧ e.party check_27be0a16f300_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27be0a16f300_27.action = .yes ∧ qualification check_27be0a16f300_27 e = .yes :=
  review_iff check_27be0a16f300_27 e
example : tests check_27be0a16f300_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第三十五条（节选）　危险物品的生产、运输、储存、销售、使用、进出口等相关单位应当依法实行经营许可、经营备案、流向追踪、销售购买人员登记、失窃被抢和可疑情况报告等安全管理制度，做好内部安全管理工作，配合政府相关部门的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27be0a16f300_35 : Rule :=
  ⟨"危险物品的生产、运输、储存、销售、使用、进出口等相关单位", "危险物品的生产、运输、储存、销售、使用、进出口等相关单位", "依法", "实行经营许可、经营备案、流向追踪、销售购买人员登记、失窃被抢和可疑情况报告等安全管理制度，做好内部安全管理工作，配合政府相关部门的监督检查", .duty⟩
theorem rule_27be0a16f300_35 (e : Evidence) :
    review check_27be0a16f300_35 e = outcome check_27be0a16f300_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_27be0a16f300_35.context = .yes ∧ e.party check_27be0a16f300_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27be0a16f300_35.action = .yes ∧ qualification check_27be0a16f300_35 e = .yes :=
  review_iff check_27be0a16f300_35 e
example : tests check_27be0a16f300_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第七条（节选）　工业和信息化、财政、教育、住房和城乡建设、新闻出版、公安、国家安全、市场监督管理、税务、海关等部门，应当互相配合，按照各自职责协助广播电视行政部门做好广播电视管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c7c0a43d31e_7 : Rule :=
  ⟨"工业和信息化、财政、教育、住房和城乡建设、新闻出版、公安、国家安全、市场监督管理、税务、海关等部门，", "本分句依上下文确定的适用主体", "", "互相配合，按照各自职责协助广播电视行政部门做好广播电视管理工作", .duty⟩
theorem rule_3c7c0a43d31e_7 (e : Evidence) :
    review check_3c7c0a43d31e_7 e = outcome check_3c7c0a43d31e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c7c0a43d31e_7.context = .yes ∧ e.party check_3c7c0a43d31e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c7c0a43d31e_7.action = .yes ∧ qualification check_3c7c0a43d31e_7 e = .yes :=
  review_iff check_3c7c0a43d31e_7 e
example : tests check_3c7c0a43d31e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第十条（节选）　进入风景区的人员，在室外吸烟等用火的，应当在规定的地点进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ccb75805a56_10 : Rule :=
  ⟨"进入风景区的人员，在室外吸烟等用火的，", "本分句依上下文确定的适用主体", "", "在规定的地点进行", .duty⟩
theorem rule_7ccb75805a56_10 (e : Evidence) :
    review check_7ccb75805a56_10 e = outcome check_7ccb75805a56_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ccb75805a56_10.context = .yes ∧ e.party check_7ccb75805a56_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ccb75805a56_10.action = .yes ∧ qualification check_7ccb75805a56_10 e = .yes :=
  review_iff check_7ccb75805a56_10 e
example : tests check_7ccb75805a56_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第十条（节选）　兵役证不得转借、涂改和伪造。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f4b07838ae_10 : Rule :=
  ⟨"兵役证", "本分句依上下文确定的适用主体", "", "转借、涂改和伪造", .ban⟩
theorem rule_b1f4b07838ae_10 (e : Evidence) :
    review check_b1f4b07838ae_10 e = outcome check_b1f4b07838ae_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f4b07838ae_10.context = .yes ∧ e.party check_b1f4b07838ae_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f4b07838ae_10.action = .yes ∧ qualification check_b1f4b07838ae_10 e = .yes :=
  review_iff check_b1f4b07838ae_10 e
example : tests check_b1f4b07838ae_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第二十四条（节选）　新兵入伍后，经部队体格复查和政治复审不合格的，在国家规定的期限内可以退回。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f4b07838ae_24 : Rule :=
  ⟨"新兵入伍后，经部队体格复查和政治复审不合格的，在国家规定的期限内", "本分句依上下文确定的适用主体", "", "退回", .choice⟩
theorem rule_b1f4b07838ae_24 (e : Evidence) :
    review check_b1f4b07838ae_24 e = outcome check_b1f4b07838ae_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f4b07838ae_24.context = .yes ∧ e.party check_b1f4b07838ae_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f4b07838ae_24.action = .yes ∧ qualification check_b1f4b07838ae_24 e = .yes :=
  review_iff check_b1f4b07838ae_24 e
example : tests check_b1f4b07838ae_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第二十六条（节选）　对在边防、海防、高原等条件艰苦地区服现役，以及在服役期间个人荣立三等功的义务兵，当年应当增发不低于其家庭优待金的百分之二十；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f4b07838ae_26 : Rule :=
  ⟨"对在边防、海防、高原等条件艰苦地区服现役，以及在服役期间个人荣立三等功的义务兵，当年", "本分句依上下文确定的适用主体", "", "增发不低于其家庭优待金的百分之二十", .duty⟩
theorem rule_b1f4b07838ae_26 (e : Evidence) :
    review check_b1f4b07838ae_26 e = outcome check_b1f4b07838ae_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f4b07838ae_26.context = .yes ∧ e.party check_b1f4b07838ae_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f4b07838ae_26.action = .yes ∧ qualification check_b1f4b07838ae_26 e = .yes :=
  review_iff check_b1f4b07838ae_26 e
example : tests check_b1f4b07838ae_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第二十二条（节选）　发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的，有关人民政府应当建立协调机制，提供需求信息，引导志愿服务组织和志愿者及时有序开展志愿服务活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d543a621503f_22 : Rule :=
  ⟨"发生重大自然灾害、事故灾难和公共卫生事件等突发事件，需要迅速开展救助的", "有关人民政府", "", "建立协调机制，提供需求信息，引导志愿服务组织和志愿者及时有序开展志愿服务活动", .duty⟩
theorem rule_d543a621503f_22 (e : Evidence) :
    review check_d543a621503f_22 e = outcome check_d543a621503f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d543a621503f_22.context = .yes ∧ e.party check_d543a621503f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d543a621503f_22.action = .yes ∧ qualification check_d543a621503f_22 e = .yes :=
  review_iff check_d543a621503f_22 e
example : tests check_d543a621503f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第二十四条（节选）　工商行政管理部门应当在受理户外广告发布登记申请或者户外广告内容变更登记申请之日起五日内办结登记手续，作出书面答复；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1007b3c4dc5_24 : Rule :=
  ⟨"工商行政管理部门", "工商行政管理部门", "", "在受理户外广告发布登记申请或者户外广告内容变更登记申请之日起五日内办结登记手续，作出书面答复", .duty⟩
theorem rule_c1007b3c4dc5_24 (e : Evidence) :
    review check_c1007b3c4dc5_24 e = outcome check_c1007b3c4dc5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1007b3c4dc5_24.context = .yes ∧ e.party check_c1007b3c4dc5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1007b3c4dc5_24.action = .yes ∧ qualification check_c1007b3c4dc5_24 e = .yes :=
  review_iff check_c1007b3c4dc5_24 e
example : tests check_c1007b3c4dc5_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第三十九条（节选）　县级以上人民政府审计等部门实施监督检查形成的罚没收入和收缴的政府非税收入，应当按规定的预算级次和预算科目，缴入国库或者政府非税收入财政专户。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1034aad14dff_39 : Rule :=
  ⟨"县级以上人民政府审计等部门实施监督检查形成的罚没收入和收缴的政府非税收入，", "本分句依上下文确定的适用主体", "", "按规定的预算级次和预算科目，缴入国库或者政府非税收入财政专户", .duty⟩
theorem rule_1034aad14dff_39 (e : Evidence) :
    review check_1034aad14dff_39 e = outcome check_1034aad14dff_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1034aad14dff_39.context = .yes ∧ e.party check_1034aad14dff_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1034aad14dff_39.action = .yes ∧ qualification check_1034aad14dff_39 e = .yes :=
  review_iff check_1034aad14dff_39 e
example : tests check_1034aad14dff_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第四十二条（节选）　利用文物举办流动展览，或者利用文物保护单位举办大型活动的，举办单位应当制定文物保护预案，落实具体保护措施，并报所在地文物主管部门备案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd47c9e6c64a_42 : Rule :=
  ⟨"利用文物举办流动展览，或者利用文物保护单位举办大型活动的", "举办单位", "", "制定文物保护预案，落实具体保护措施，并报所在地文物主管部门备案", .duty⟩
theorem rule_bd47c9e6c64a_42 (e : Evidence) :
    review check_bd47c9e6c64a_42 e = outcome check_bd47c9e6c64a_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd47c9e6c64a_42.context = .yes ∧ e.party check_bd47c9e6c64a_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd47c9e6c64a_42.action = .yes ∧ qualification check_bd47c9e6c64a_42 e = .yes :=
  review_iff check_bd47c9e6c64a_42 e
example : tests check_bd47c9e6c64a_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第十六条（节选）　设置大型无线电台（站）、地面公众移动通信基站，其台址布局规划应当符合资源共享和电磁环境保护的要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7afb6123e475_16 : Rule :=
  ⟨"设置大型无线电台（站）、地面公众移动通信基站", "其台址布局规划", "", "符合资源共享和电磁环境保护的要求", .duty⟩
theorem rule_7afb6123e475_16 (e : Evidence) :
    review check_7afb6123e475_16 e = outcome check_7afb6123e475_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7afb6123e475_16.context = .yes ∧ e.party check_7afb6123e475_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7afb6123e475_16.action = .yes ∧ qualification check_7afb6123e475_16 e = .yes :=
  review_iff check_7afb6123e475_16 e
example : tests check_7afb6123e475_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第二十五条（节选）　研制、生产、进口、销售、维修无线电发射设备，应当遵守国家有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7afb6123e475_25 : Rule :=
  ⟨"研制、生产、进口、销售、维修无线电发射设备，", "本分句依上下文确定的适用主体", "", "遵守国家有关规定", .duty⟩
theorem rule_7afb6123e475_25 (e : Evidence) :
    review check_7afb6123e475_25 e = outcome check_7afb6123e475_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7afb6123e475_25.context = .yes ∧ e.party check_7afb6123e475_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7afb6123e475_25.action = .yes ∧ qualification check_7afb6123e475_25 e = .yes :=
  review_iff check_7afb6123e475_25 e
example : tests check_7afb6123e475_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第三十九条（节选）　省无线电管理机构编制省无线电频率使用规划应当优先保障国家安全、公共安全和公共利益用频需求；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7afb6123e475_39 : Rule :=
  ⟨"省无线电管理机构编制省无线电频率使用规划", "省无线电管理机构编制省无线电频率使用规划", "优先", "保障国家安全、公共安全和公共利益用频需求", .duty⟩
theorem rule_7afb6123e475_39 (e : Evidence) :
    review check_7afb6123e475_39 e = outcome check_7afb6123e475_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_7afb6123e475_39.context = .yes ∧ e.party check_7afb6123e475_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7afb6123e475_39.action = .yes ∧ qualification check_7afb6123e475_39 e = .yes :=
  review_iff check_7afb6123e475_39 e
example : tests check_7afb6123e475_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第七十五条（节选）　对存在监护缺失或者监护不当情形的家庭，民政主管部门、公安机关、人民检察院、人民法院等应当根据需要，按照有关标准和规范对未成年人的父母或者其他监护人开展监护评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83579ad42747_75 : Rule :=
  ⟨"对存在监护缺失或者监护不当情形的家庭，民政主管部门、公安机关、人民检察院、人民法院等", "本分句依上下文确定的适用主体", "", "根据需要，按照有关标准和规范对未成年人的父母或者其他监护人开展监护评估", .duty⟩
theorem rule_83579ad42747_75 (e : Evidence) :
    review check_83579ad42747_75 e = outcome check_83579ad42747_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_83579ad42747_75.context = .yes ∧ e.party check_83579ad42747_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83579ad42747_75.action = .yes ∧ qualification check_83579ad42747_75 e = .yes :=
  review_iff check_83579ad42747_75 e
example : tests check_83579ad42747_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第十九条（节选）　省人民政府生态环境主管部门和市场监督管理部门应当根据国家有关规定，选择适合本省实际的机动车排气污染检验方法，确定相应的排放限值，报省人民政府批准后公布实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ba297b75882_19 : Rule :=
  ⟨"省人民政府生态环境主管部门和市场监督管理部门", "省人民政府生态环境主管部门和市场监督管理部门", "", "根据国家有关规定，选择适合本省实际的机动车排气污染检验方法，确定相应的排放限值，报省人民政府批准后公布实施", .duty⟩
theorem rule_3ba297b75882_19 (e : Evidence) :
    review check_3ba297b75882_19 e = outcome check_3ba297b75882_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ba297b75882_19.context = .yes ∧ e.party check_3ba297b75882_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ba297b75882_19.action = .yes ∧ qualification check_3ba297b75882_19 e = .yes :=
  review_iff check_3ba297b75882_19 e
example : tests check_3ba297b75882_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第二十八条（节选）　投票结束后，投票站的票箱和流动票箱应当密封投票口，并分别由三名以上选举工作人员护送到选举大会会场，与选举大会会场的票箱同时当众开启，在监票人的监督下公开唱票、计票。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_996a48c15d98_28 : Rule :=
  ⟨"投票结束后，投票站的票箱和流动票箱", "本分句依上下文确定的适用主体", "", "密封投票口，并分别由三名以上选举工作人员护送到选举大会会场，与选举大会会场的票箱同时当众开启，在监票人的监督下公开唱票、计票", .duty⟩
theorem rule_996a48c15d98_28 (e : Evidence) :
    review check_996a48c15d98_28 e = outcome check_996a48c15d98_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_996a48c15d98_28.context = .yes ∧ e.party check_996a48c15d98_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_996a48c15d98_28.action = .yes ∧ qualification check_996a48c15d98_28 e = .yes :=
  review_iff check_996a48c15d98_28 e
example : tests check_996a48c15d98_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a034dd0845
原文节选
第三十一条（节选）　任何单位和个人不得擅自捡拾、挖掘、采伐疫木及其剩余物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bbfd0346473f_31 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "捡拾、挖掘、采伐疫木及其剩余物", .ban⟩
theorem rule_bbfd0346473f_31 (e : Evidence) :
    review check_bbfd0346473f_31 e = outcome check_bbfd0346473f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_bbfd0346473f_31.context = .yes ∧ e.party check_bbfd0346473f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bbfd0346473f_31.action = .yes ∧ qualification check_bbfd0346473f_31 e = .yes :=
  review_iff check_bbfd0346473f_31 e
example : tests check_bbfd0346473f_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第二十条（节选）　林产品生产者应当按照有关规定合理使用肥料、农药、兽药、饲料和饲料添加剂、保鲜剂、漂白剂、防腐剂等投入品，执行安全间隔期、休药期等投入品使用制度和技术规范。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf7acbb8e847_20 : Rule :=
  ⟨"林产品生产者", "本分句依上下文确定的适用主体", "", "按照有关规定合理使用肥料、农药、兽药、饲料和饲料添加剂、保鲜剂、漂白剂、防腐剂等投入品，执行安全间隔期、休药期等投入品使用制度和技术规范", .duty⟩
theorem rule_cf7acbb8e847_20 (e : Evidence) :
    review check_cf7acbb8e847_20 e = outcome check_cf7acbb8e847_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf7acbb8e847_20.context = .yes ∧ e.party check_cf7acbb8e847_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf7acbb8e847_20.action = .yes ∧ qualification check_cf7acbb8e847_20 e = .yes :=
  review_iff check_cf7acbb8e847_20 e
example : tests check_cf7acbb8e847_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第二十六条（节选）　林产品包装应当符合林产品储存、运输、销售及保障安全的要求，便于拆卸、搬运，防止污染、变质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cf7acbb8e847_26 : Rule :=
  ⟨"林产品包装", "本分句依上下文确定的适用主体", "", "符合林产品储存、运输、销售及保障安全的要求，便于拆卸、搬运，防止污染、变质", .duty⟩
theorem rule_cf7acbb8e847_26 (e : Evidence) :
    review check_cf7acbb8e847_26 e = outcome check_cf7acbb8e847_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf7acbb8e847_26.context = .yes ∧ e.party check_cf7acbb8e847_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf7acbb8e847_26.action = .yes ∧ qualification check_cf7acbb8e847_26 e = .yes :=
  review_iff check_cf7acbb8e847_26 e
example : tests check_cf7acbb8e847_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第十八条（节选）　植物新品种权所有人可以将植物新品种权许可他人实施，并按照合同约定收取许可使用费；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_061885a49bbc_18 : Rule :=
  ⟨"植物新品种权所有人", "植物新品种权所有人", "", "将植物新品种权许可他人实施，并按照合同约定收取许可使用费", .choice⟩
theorem rule_061885a49bbc_18 (e : Evidence) :
    review check_061885a49bbc_18 e = outcome check_061885a49bbc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_061885a49bbc_18.context = .yes ∧ e.party check_061885a49bbc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061885a49bbc_18.action = .yes ∧ qualification check_061885a49bbc_18 e = .yes :=
  review_iff check_061885a49bbc_18 e
example : tests check_061885a49bbc_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第二十一条（节选）　从事林木种子经营和主要林木种子生产的单位和个人，应当依法取得林草种子生产经营许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_061885a49bbc_21 : Rule :=
  ⟨"从事林木种子经营和主要林木种子生产的单位和个人，", "本分句依上下文确定的适用主体", "依法", "取得林草种子生产经营许可证", .duty⟩
theorem rule_061885a49bbc_21 (e : Evidence) :
    review check_061885a49bbc_21 e = outcome check_061885a49bbc_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_061885a49bbc_21.context = .yes ∧ e.party check_061885a49bbc_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061885a49bbc_21.action = .yes ∧ qualification check_061885a49bbc_21 e = .yes :=
  review_iff check_061885a49bbc_21 e
example : tests check_061885a49bbc_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第五十一条（节选）　对具有永久保存价值的档案，重大活动、突发事件和重大建设项目的档案，以及发生机构变动单位的档案，应当进行重点检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df63097d177b_51 : Rule :=
  ⟨"对具有永久保存价值的档案，重大活动、突发事件和重大建设项目的档案，以及发生机构变动单位的档案，", "本分句依上下文确定的适用主体", "", "进行重点检查", .duty⟩
theorem rule_df63097d177b_51 (e : Evidence) :
    review check_df63097d177b_51 e = outcome check_df63097d177b_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_df63097d177b_51.context = .yes ∧ e.party check_df63097d177b_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df63097d177b_51.action = .yes ∧ qualification check_df63097d177b_51 e = .yes :=
  review_iff check_df63097d177b_51 e
example : tests check_df63097d177b_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第二十条（节选）　省人民政府林业主管部门可以制订森林资源转让合同的示范文本，供森林资源转让当事人在订立合同时参考。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b197cccc512_20 : Rule :=
  ⟨"省人民政府林业主管部门", "省人民政府林业主管部门", "", "制订森林资源转让合同的示范文本，供森林资源转让当事人在订立合同时参考", .choice⟩
theorem rule_9b197cccc512_20 (e : Evidence) :
    review check_9b197cccc512_20 e = outcome check_9b197cccc512_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b197cccc512_20.context = .yes ∧ e.party check_9b197cccc512_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b197cccc512_20.action = .yes ∧ qualification check_9b197cccc512_20 e = .yes :=
  review_iff check_9b197cccc512_20 e
example : tests check_9b197cccc512_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第四条（节选）　各级人民政府应当按照分级负责、属地管理的原则建立健全森林防火责任制度，签订森林防火责任书，实行目标管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06fceebdb4c2_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "按照分级负责、属地管理的原则建立健全森林防火责任制度，签订森林防火责任书，实行目标管理", .duty⟩
theorem rule_06fceebdb4c2_4 (e : Evidence) :
    review check_06fceebdb4c2_4 e = outcome check_06fceebdb4c2_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_06fceebdb4c2_4.context = .yes ∧ e.party check_06fceebdb4c2_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06fceebdb4c2_4.action = .yes ∧ qualification check_06fceebdb4c2_4 e = .yes :=
  review_iff check_06fceebdb4c2_4 e
example : tests check_06fceebdb4c2_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第五条（节选）　县级以上人民政府森林防火指挥机构应当建立专职指挥制度，加强对专职指挥人员的培训，推进森林火灾扑救专业化、规范化。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06fceebdb4c2_5 : Rule :=
  ⟨"县级以上人民政府森林防火指挥机构", "县级以上人民政府森林防火指挥机构", "", "建立专职指挥制度，加强对专职指挥人员的培训，推进森林火灾扑救专业化、规范化", .duty⟩
theorem rule_06fceebdb4c2_5 (e : Evidence) :
    review check_06fceebdb4c2_5 e = outcome check_06fceebdb4c2_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_06fceebdb4c2_5.context = .yes ∧ e.party check_06fceebdb4c2_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06fceebdb4c2_5.action = .yes ∧ qualification check_06fceebdb4c2_5 e = .yes :=
  review_iff check_06fceebdb4c2_5 e
example : tests check_06fceebdb4c2_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第十九条（节选）　森林防火重点期内，县级以上人民政府森林防火指挥机构和林区的乡（镇）人民政府、街道办事处应当建立二十四小时值班制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06fceebdb4c2_19 : Rule :=
  ⟨"森林防火重点期内", "县级以上人民政府森林防火指挥机构和林区的乡（镇）人民政府、街道办事处", "", "建立二十四小时值班制度", .duty⟩
theorem rule_06fceebdb4c2_19 (e : Evidence) :
    review check_06fceebdb4c2_19 e = outcome check_06fceebdb4c2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_06fceebdb4c2_19.context = .yes ∧ e.party check_06fceebdb4c2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06fceebdb4c2_19.action = .yes ∧ qualification check_06fceebdb4c2_19 e = .yes :=
  review_iff check_06fceebdb4c2_19 e
example : tests check_06fceebdb4c2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
