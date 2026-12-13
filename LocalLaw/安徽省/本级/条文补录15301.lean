import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第十一条（节选）　片区所在地的市人民政府对片区建设负主体责任，应当为片区建设发展工作提供资金、用地、组织、人才等保障，对国家和省有关部门下放片区的经济社会管理权限，出台配套管理措施，推进片区改革创新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9698b9dfea35_11 : Rule :=
  ⟨"片区所在地的市人民政府对片区建设负主体责任，", "本分句依上下文确定的适用主体", "", "为片区建设发展工作提供资金、用地、组织、人才等保障，对国家和省有关部门下放片区的经济社会管理权限，出台配套管理措施，推进片区改革创新", .duty⟩
theorem rule_9698b9dfea35_11 (e : Evidence) :
    review check_9698b9dfea35_11 e = outcome check_9698b9dfea35_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9698b9dfea35_11.context = .yes ∧ e.party check_9698b9dfea35_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9698b9dfea35_11.action = .yes ∧ qualification check_9698b9dfea35_11 e = .yes :=
  review_iff check_9698b9dfea35_11 e
example : tests check_9698b9dfea35_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第五条（节选）　设在风景区内的单位，除各自业务受上级主管部门领导外，应当服从管委会对风景区的统一规划和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e398a73395eb_5 : Rule :=
  ⟨"设在风景区内的单位，除各自业务受上级主管部门领导外，", "本分句依上下文确定的适用主体", "", "服从管委会对风景区的统一规划和管理", .duty⟩
theorem rule_e398a73395eb_5 (e : Evidence) :
    review check_e398a73395eb_5 e = outcome check_e398a73395eb_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e398a73395eb_5.context = .yes ∧ e.party check_e398a73395eb_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e398a73395eb_5.action = .yes ∧ qualification check_e398a73395eb_5 e = .yes :=
  review_iff check_e398a73395eb_5 e
example : tests check_e398a73395eb_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二十三条（节选）　管委会应当加强风景区内的治安、安全管理，建立健全安全管理制度，完善安全管理设施，保护游客安全和景物完好，维护风景区内的公共秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e398a73395eb_23 : Rule :=
  ⟨"管委会", "本分句依上下文确定的适用主体", "", "加强风景区内的治安、安全管理，建立健全安全管理制度，完善安全管理设施，保护游客安全和景物完好，维护风景区内的公共秩序", .duty⟩
theorem rule_e398a73395eb_23 (e : Evidence) :
    review check_e398a73395eb_23 e = outcome check_e398a73395eb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e398a73395eb_23.context = .yes ∧ e.party check_e398a73395eb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e398a73395eb_23.action = .yes ∧ qualification check_e398a73395eb_23 e = .yes :=
  review_iff check_e398a73395eb_23 e
example : tests check_e398a73395eb_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第八条（节选）　省人民政府应当统筹推进合肥综合性国家科学中心建设，创新管理体制机制，促进基础研究、应用基础研究、技术创新融通发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_409956503a72_8 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "统筹推进合肥综合性国家科学中心建设，创新管理体制机制，促进基础研究、应用基础研究、技术创新融通发展", .duty⟩
theorem rule_409956503a72_8 (e : Evidence) :
    review check_409956503a72_8 e = outcome check_409956503a72_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_409956503a72_8.context = .yes ∧ e.party check_409956503a72_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_409956503a72_8.action = .yes ∧ qualification check_409956503a72_8 e = .yes :=
  review_iff check_409956503a72_8 e
example : tests check_409956503a72_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第十四条（节选）　县级以上人民政府应当强化企业创新主体地位，支持企业与高等院校、科研院所合作建立技术创新中心、企业技术中心、工程（技术）研究中心、产业创新中心、制造业创新中心、工业设计中心、院士工作站等科技创新平台；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_409956503a72_14 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "强化企业创新主体地位，支持企业与高等院校、科研院所合作建立技术创新中心、企业技术中心、工程（技术）研究中心、产业创新中心、制造业创新中心、工业设计中心、院士工作站等科技创新平台", .duty⟩
theorem rule_409956503a72_14 (e : Evidence) :
    review check_409956503a72_14 e = outcome check_409956503a72_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_409956503a72_14.context = .yes ∧ e.party check_409956503a72_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_409956503a72_14.action = .yes ∧ qualification check_409956503a72_14 e = .yes :=
  review_iff check_409956503a72_14 e
example : tests check_409956503a72_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第九条（节选）　企业、事业单位应当培养职工创新意识，鼓励职工立足本职岗位，开展技术创新和发明创造，申请专利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5980266d9bc_9 : Rule :=
  ⟨"企业、事业单位", "企业、事业单位", "", "培养职工创新意识，鼓励职工立足本职岗位，开展技术创新和发明创造，申请专利", .duty⟩
theorem rule_f5980266d9bc_9 (e : Evidence) :
    review check_f5980266d9bc_9 e = outcome check_f5980266d9bc_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5980266d9bc_9.context = .yes ∧ e.party check_f5980266d9bc_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5980266d9bc_9.action = .yes ∧ qualification check_f5980266d9bc_9 e = .yes :=
  review_iff check_f5980266d9bc_9 e
example : tests check_f5980266d9bc_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第二十九条（节选）　管理专利工作的部门或者人民法院作出侵权处理决定或者判决之后，被请求人对同一专利权再次作出相同类型的侵权行为，专利权人或者利害关系人请求处理的，管理专利工作的部门可以直接作出责令立即停止侵权行为的处理决定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5980266d9bc_29 : Rule :=
  ⟨"管理专利工作的部门或者人民法院作出侵权处理决定或者判决之后，被请求人对同一专利权再次作出相同类型的侵权行为，专利权人或者利害关系人请求处理的", "管理专利工作的部门", "", "直接作出责令立即停止侵权行为的处理决定", .choice⟩
theorem rule_f5980266d9bc_29 (e : Evidence) :
    review check_f5980266d9bc_29 e = outcome check_f5980266d9bc_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5980266d9bc_29.context = .yes ∧ e.party check_f5980266d9bc_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5980266d9bc_29.action = .yes ∧ qualification check_f5980266d9bc_29 e = .yes :=
  review_iff check_f5980266d9bc_29 e
example : tests check_f5980266d9bc_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第十六条（节选）　实施分级诊疗制度应当体现中医药特点，发挥中医药优势。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf5cddcf6d71_16 : Rule :=
  ⟨"实施分级诊疗制度", "实施分级诊疗制度", "", "体现中医药特点，发挥中医药优势", .duty⟩
theorem rule_bf5cddcf6d71_16 (e : Evidence) :
    review check_bf5cddcf6d71_16 e = outcome check_bf5cddcf6d71_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf5cddcf6d71_16.context = .yes ∧ e.party check_bf5cddcf6d71_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf5cddcf6d71_16.action = .yes ∧ qualification check_bf5cddcf6d71_16 e = .yes :=
  review_iff check_bf5cddcf6d71_16 e
example : tests check_bf5cddcf6d71_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第四十七条（节选）　省人民政府科学技术管理部门应当在省级科技计划中将中医药科学研究列为重点支持领域和方向，安排中医药科研项目资金，组织实施中医药科学计划项目；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf5cddcf6d71_47 : Rule :=
  ⟨"省人民政府科学技术管理部门", "省人民政府科学技术管理部门", "", "在省级科技计划中将中医药科学研究列为重点支持领域和方向，安排中医药科研项目资金，组织实施中医药科学计划项目", .duty⟩
theorem rule_bf5cddcf6d71_47 (e : Evidence) :
    review check_bf5cddcf6d71_47 e = outcome check_bf5cddcf6d71_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf5cddcf6d71_47.context = .yes ∧ e.party check_bf5cddcf6d71_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf5cddcf6d71_47.action = .yes ∧ qualification check_bf5cddcf6d71_47 e = .yes :=
  review_iff check_bf5cddcf6d71_47 e
example : tests check_bf5cddcf6d71_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第六十一条（节选）　依法开展与中医药有关的评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参加。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf5cddcf6d71_61 : Rule :=
  ⟨"依法开展与中医药有关的评审、评估、鉴定活动，", "本分句依上下文确定的适用主体", "", "成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参加", .duty⟩
theorem rule_bf5cddcf6d71_61 (e : Evidence) :
    review check_bf5cddcf6d71_61 e = outcome check_bf5cddcf6d71_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf5cddcf6d71_61.context = .yes ∧ e.party check_bf5cddcf6d71_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf5cddcf6d71_61.action = .yes ∧ qualification check_bf5cddcf6d71_61 e = .yes :=
  review_iff check_bf5cddcf6d71_61 e
example : tests check_bf5cddcf6d71_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第三十九条（节选）　人力资源服务机构从事高级人才寻访服务，应当保护其所知悉的委托单位的商业秘密，并为高级人才的求职意愿保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9979e6132a52_39 : Rule :=
  ⟨"人力资源服务机构从事高级人才寻访服务，", "本分句依上下文确定的适用主体", "", "保护其所知悉的委托单位的商业秘密，并为高级人才的求职意愿保密", .duty⟩
theorem rule_9979e6132a52_39 (e : Evidence) :
    review check_9979e6132a52_39 e = outcome check_9979e6132a52_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_9979e6132a52_39.context = .yes ∧ e.party check_9979e6132a52_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9979e6132a52_39.action = .yes ∧ qualification check_9979e6132a52_39 e = .yes :=
  review_iff check_9979e6132a52_39 e
example : tests check_9979e6132a52_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第六十八条（节选）　省人民代表大会及其常务委员会根据长三角地区高质量一体化发展的实际需要，可以与上海市、江苏省、浙江省人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f6f074ff7291_68 : Rule :=
  ⟨"省人民代表大会及其常务委员会根据长三角地区高质量一体化发展的实际需要，", "本分句依上下文确定的适用主体", "", "与上海市、江苏省、浙江省人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_f6f074ff7291_68 (e : Evidence) :
    review check_f6f074ff7291_68 e = outcome check_f6f074ff7291_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6f074ff7291_68.context = .yes ∧ e.party check_f6f074ff7291_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6f074ff7291_68.action = .yes ∧ qualification check_f6f074ff7291_68 e = .yes :=
  review_iff check_f6f074ff7291_68 e
example : tests check_f6f074ff7291_68 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第十二条（节选）　代表团可以分设若干代表小组。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_718df954bca4_12 : Rule :=
  ⟨"代表团", "代表团", "", "分设若干代表小组", .choice⟩
theorem rule_718df954bca4_12 (e : Evidence) :
    review check_718df954bca4_12 e = outcome check_718df954bca4_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_718df954bca4_12.context = .yes ∧ e.party check_718df954bca4_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_718df954bca4_12.action = .yes ∧ qualification check_718df954bca4_12 e = .yes :=
  review_iff check_718df954bca4_12 e
example : tests check_718df954bca4_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第九条（节选）　经营者不得为了排挤竞争对手或者独占市场，以低于成本的价格倾销，扰乱正常的生产经营秩序，损害国家利益或者其他经营者的合法权益。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3d6ad48f021_9 : Rule :=
  ⟨"经营者", "经营者", "", "为了排挤竞争对手或者独占市场，以低于成本的价格倾销，扰乱正常的生产经营秩序，损害国家利益或者其他经营者的合法权益", .ban⟩
theorem rule_a3d6ad48f021_9 (e : Evidence) :
    review check_a3d6ad48f021_9 e = outcome check_a3d6ad48f021_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3d6ad48f021_9.context = .yes ∧ e.party check_a3d6ad48f021_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3d6ad48f021_9.action = .yes ∧ qualification check_a3d6ad48f021_9 e = .yes :=
  review_iff check_a3d6ad48f021_9 e
example : tests check_a3d6ad48f021_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第十条（节选）　经营者不得有相互串通，操纵市场价格的行为。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3d6ad48f021_10 : Rule :=
  ⟨"经营者", "经营者", "", "有相互串通，操纵市场价格的行为", .ban⟩
theorem rule_a3d6ad48f021_10 (e : Evidence) :
    review check_a3d6ad48f021_10 e = outcome check_a3d6ad48f021_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3d6ad48f021_10.context = .yes ∧ e.party check_a3d6ad48f021_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3d6ad48f021_10.action = .yes ∧ qualification check_a3d6ad48f021_10 e = .yes :=
  review_iff check_a3d6ad48f021_10 e
example : tests check_a3d6ad48f021_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第十六条（节选）　县级以上人民政府应当支持战略性新兴产业企业建设研发机构。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7e7f5cd456b2_16 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "支持战略性新兴产业企业建设研发机构", .duty⟩
theorem rule_7e7f5cd456b2_16 (e : Evidence) :
    review check_7e7f5cd456b2_16 e = outcome check_7e7f5cd456b2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e7f5cd456b2_16.context = .yes ∧ e.party check_7e7f5cd456b2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e7f5cd456b2_16.action = .yes ∧ qualification check_7e7f5cd456b2_16 e = .yes :=
  review_iff check_7e7f5cd456b2_16 e
example : tests check_7e7f5cd456b2_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第十六条（节选）　各级人民政府应当支持企业从事科研、开发和技术改造，引导企业成为科技成果转化的主体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b856d81d772a_16 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "支持企业从事科研、开发和技术改造，引导企业成为科技成果转化的主体", .duty⟩
theorem rule_b856d81d772a_16 (e : Evidence) :
    review check_b856d81d772a_16 e = outcome check_b856d81d772a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b856d81d772a_16.context = .yes ∧ e.party check_b856d81d772a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b856d81d772a_16.action = .yes ∧ qualification check_b856d81d772a_16 e = .yes :=
  review_iff check_b856d81d772a_16 e
example : tests check_b856d81d772a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第七条（节选）　辅警依法履职的行为受法律保护，公民、法人和其他组织应当支持和配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef64308d471f_7 : Rule :=
  ⟨"辅警依法履职的行为受法律保护", "公民、法人和其他组织", "", "支持和配合", .duty⟩
theorem rule_ef64308d471f_7 (e : Evidence) :
    review check_ef64308d471f_7 e = outcome check_ef64308d471f_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef64308d471f_7.context = .yes ∧ e.party check_ef64308d471f_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef64308d471f_7.action = .yes ∧ qualification check_ef64308d471f_7 e = .yes :=
  review_iff check_ef64308d471f_7 e
example : tests check_ef64308d471f_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第十七条（节选）　辅警招聘可以按照国家有关规定由设区的市以上人民政府公安机关会同同级人力资源社会保障部门统一组织实施，或者由设区的市以上人民政府公安机关按照批准的用人计划单独组织实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef64308d471f_17 : Rule :=
  ⟨"辅警招聘", "本分句依上下文确定的适用主体", "", "按照国家有关规定由设区的市以上人民政府公安机关会同同级人力资源社会保障部门统一组织实施，或者由设区的市以上人民政府公安机关按照批准的用人计划单独组织实施", .choice⟩
theorem rule_ef64308d471f_17 (e : Evidence) :
    review check_ef64308d471f_17 e = outcome check_ef64308d471f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef64308d471f_17.context = .yes ∧ e.party check_ef64308d471f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef64308d471f_17.action = .yes ∧ qualification check_ef64308d471f_17 e = .yes :=
  review_iff check_ef64308d471f_17 e
example : tests check_ef64308d471f_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第二十二条（节选）　对拟聘用的辅警，公安机关应当与其签订劳动合同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef64308d471f_22 : Rule :=
  ⟨"对拟聘用的辅警", "公安机关", "", "与其签订劳动合同", .duty⟩
theorem rule_ef64308d471f_22 (e : Evidence) :
    review check_ef64308d471f_22 e = outcome check_ef64308d471f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef64308d471f_22.context = .yes ∧ e.party check_ef64308d471f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef64308d471f_22.action = .yes ∧ qualification check_ef64308d471f_22 e = .yes :=
  review_iff check_ef64308d471f_22 e
example : tests check_ef64308d471f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第二十四条（节选）　公安机关应当为辅警依法办理社会保险，缴存住房公积金；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef64308d471f_24 : Rule :=
  ⟨"公安机关", "公安机关", "", "为辅警依法办理社会保险，缴存住房公积金", .duty⟩
theorem rule_ef64308d471f_24 (e : Evidence) :
    review check_ef64308d471f_24 e = outcome check_ef64308d471f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef64308d471f_24.context = .yes ∧ e.party check_ef64308d471f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef64308d471f_24.action = .yes ∧ qualification check_ef64308d471f_24 e = .yes :=
  review_iff check_ef64308d471f_24 e
example : tests check_ef64308d471f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第三十三条（节选）　辅警在履行职责过程中，遇有可能影响其公正履职的情形需要回避的，应当回避。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef64308d471f_33 : Rule :=
  ⟨"辅警在履行职责过程中，遇有可能影响其公正履职的情形需要回避的，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_ef64308d471f_33 (e : Evidence) :
    review check_ef64308d471f_33 e = outcome check_ef64308d471f_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef64308d471f_33.context = .yes ∧ e.party check_ef64308d471f_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef64308d471f_33.action = .yes ∧ qualification check_ef64308d471f_33 e = .yes :=
  review_iff check_ef64308d471f_33 e
example : tests check_ef64308d471f_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第二十九条（节选）　公路养护作业应当根据公路技术等级、交通流量、地形地貌和对公路通行的影响程度等因素，编制养护作业方案和应急预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1546c9175fe3_29 : Rule :=
  ⟨"公路养护作业", "本分句依上下文确定的适用主体", "", "根据公路技术等级、交通流量、地形地貌和对公路通行的影响程度等因素，编制养护作业方案和应急预案", .duty⟩
theorem rule_1546c9175fe3_29 (e : Evidence) :
    review check_1546c9175fe3_29 e = outcome check_1546c9175fe3_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1546c9175fe3_29.context = .yes ∧ e.party check_1546c9175fe3_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1546c9175fe3_29.action = .yes ∧ qualification check_1546c9175fe3_29 e = .yes :=
  review_iff check_1546c9175fe3_29 e
example : tests check_1546c9175fe3_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第三十条（节选）　完工后，应当及时清除公路上的障碍物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1546c9175fe3_30 : Rule :=
  ⟨"完工后，", "本分句依上下文确定的适用主体", "及时", "清除公路上的障碍物", .duty⟩
theorem rule_1546c9175fe3_30 (e : Evidence) :
    review check_1546c9175fe3_30 e = outcome check_1546c9175fe3_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1546c9175fe3_30.context = .yes ∧ e.party check_1546c9175fe3_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1546c9175fe3_30.action = .yes ∧ qualification check_1546c9175fe3_30 e = .yes :=
  review_iff check_1546c9175fe3_30 e
example : tests check_1546c9175fe3_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第十七条（节选）　律师提交的与案件有关的证据材料，人民法院、人民检察院、公安机关、行政复议机关、仲裁机构应当签收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_24e6fb19d3e7_17 : Rule :=
  ⟨"律师提交的与案件有关的证据材料", "人民法院、人民检察院、公安机关、行政复议机关、仲裁机构", "", "签收", .duty⟩
theorem rule_24e6fb19d3e7_17 (e : Evidence) :
    review check_24e6fb19d3e7_17 e = outcome check_24e6fb19d3e7_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_24e6fb19d3e7_17.context = .yes ∧ e.party check_24e6fb19d3e7_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24e6fb19d3e7_17.action = .yes ∧ qualification check_24e6fb19d3e7_17 e = .yes :=
  review_iff check_24e6fb19d3e7_17 e
example : tests check_24e6fb19d3e7_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第十四条（节选）　单位主要负责人或者权力机构在管理权限范围内，可以授予内部审计机构通报、责令改正以及按照有关规定收缴违纪、违规资金的处理权。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_403083af73ea_14 : Rule :=
  ⟨"单位主要负责人或者权力机构在管理权限范围内，", "本分句依上下文确定的适用主体", "", "授予内部审计机构通报、责令改正以及按照有关规定收缴违纪、违规资金的处理权", .choice⟩
theorem rule_403083af73ea_14 (e : Evidence) :
    review check_403083af73ea_14 e = outcome check_403083af73ea_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_403083af73ea_14.context = .yes ∧ e.party check_403083af73ea_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_403083af73ea_14.action = .yes ∧ qualification check_403083af73ea_14 e = .yes :=
  review_iff check_403083af73ea_14 e
example : tests check_403083af73ea_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第二十三条（节选）　向农田灌溉渠道或者渔业水体排放城市污水的，应当保证最近的灌溉取水点或者渔业水体的水质符合农田灌溉水质标准或者渔业水质标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41386f0ad75b_23 : Rule :=
  ⟨"向农田灌溉渠道或者渔业水体排放城市污水的，", "本分句依上下文确定的适用主体", "", "保证最近的灌溉取水点或者渔业水体的水质符合农田灌溉水质标准或者渔业水质标准", .duty⟩
theorem rule_41386f0ad75b_23 (e : Evidence) :
    review check_41386f0ad75b_23 e = outcome check_41386f0ad75b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_41386f0ad75b_23.context = .yes ∧ e.party check_41386f0ad75b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41386f0ad75b_23.action = .yes ∧ qualification check_41386f0ad75b_23 e = .yes :=
  review_iff check_41386f0ad75b_23 e
example : tests check_41386f0ad75b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第二十九条（节选）　因发生事故或者其他原因排放污染物，造成或者可能造成农业生态环境污染事故的单位或者个人，应当采取紧急措施，排除或者减轻污染危害，及时通报可能受到危害的单位和个人，并向当地环境保护、农业行政主管部门和有关部门报告，接受调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41386f0ad75b_29 : Rule :=
  ⟨"因发生事故或者其他原因排放污染物，造成或者可能造成农业生态环境污染事故的单位或者个人，", "本分句依上下文确定的适用主体", "", "采取紧急措施，排除或者减轻污染危害，及时通报可能受到危害的单位和个人，并向当地环境保护、农业行政主管部门和有关部门报告，接受调查处理", .duty⟩
theorem rule_41386f0ad75b_29 (e : Evidence) :
    review check_41386f0ad75b_29 e = outcome check_41386f0ad75b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_41386f0ad75b_29.context = .yes ∧ e.party check_41386f0ad75b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41386f0ad75b_29.action = .yes ∧ qualification check_41386f0ad75b_29 e = .yes :=
  review_iff check_41386f0ad75b_29 e
example : tests check_41386f0ad75b_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第四十条（节选）　对污染和破坏农业生态环境负有直接责任的单位和个人，应当排除危害、治理恢复；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41386f0ad75b_40 : Rule :=
  ⟨"对污染和破坏农业生态环境负有直接责任的单位和个人，", "本分句依上下文确定的适用主体", "", "排除危害、治理恢复", .duty⟩
theorem rule_41386f0ad75b_40 (e : Evidence) :
    review check_41386f0ad75b_40 e = outcome check_41386f0ad75b_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_41386f0ad75b_40.context = .yes ∧ e.party check_41386f0ad75b_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41386f0ad75b_40.action = .yes ∧ qualification check_41386f0ad75b_40 e = .yes :=
  review_iff check_41386f0ad75b_40 e
example : tests check_41386f0ad75b_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第二十四条（节选）　列入市场准入名录的农产品，应当随附相应的质量合格证明；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a962fe5dc407_24 : Rule :=
  ⟨"列入市场准入名录的农产品，", "本分句依上下文确定的适用主体", "", "随附相应的质量合格证明", .duty⟩
theorem rule_a962fe5dc407_24 (e : Evidence) :
    review check_a962fe5dc407_24 e = outcome check_a962fe5dc407_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a962fe5dc407_24.context = .yes ∧ e.party check_a962fe5dc407_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a962fe5dc407_24.action = .yes ∧ qualification check_a962fe5dc407_24 e = .yes :=
  review_iff check_a962fe5dc407_24 e
example : tests check_a962fe5dc407_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第三十一条（节选）　农产品采购记录应当保存二年。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a962fe5dc407_31 : Rule :=
  ⟨"农产品采购记录", "农产品采购记录", "", "保存二年", .duty⟩
theorem rule_a962fe5dc407_31 (e : Evidence) :
    review check_a962fe5dc407_31 e = outcome check_a962fe5dc407_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_a962fe5dc407_31.context = .yes ∧ e.party check_a962fe5dc407_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a962fe5dc407_31.action = .yes ∧ qualification check_a962fe5dc407_31 e = .yes :=
  review_iff check_a962fe5dc407_31 e
example : tests check_a962fe5dc407_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第十一条（节选）　通过国家级或者省级审定的农作物品种经公告，可以在本省适宜的生态区域推广。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13d312b14424_11 : Rule :=
  ⟨"通过国家级或者省级审定的农作物品种经公告，", "本分句依上下文确定的适用主体", "", "在本省适宜的生态区域推广", .choice⟩
theorem rule_13d312b14424_11 (e : Evidence) :
    review check_13d312b14424_11 e = outcome check_13d312b14424_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_13d312b14424_11.context = .yes ∧ e.party check_13d312b14424_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13d312b14424_11.action = .yes ∧ qualification check_13d312b14424_11 e = .yes :=
  review_iff check_13d312b14424_11 e
example : tests check_13d312b14424_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第二十一条（节选）　专门经营不再分装的包装种子的，不得将种子拆包销售。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13d312b14424_21 : Rule :=
  ⟨"专门经营不再分装的包装种子的，", "本分句依上下文确定的适用主体", "", "将种子拆包销售", .ban⟩
theorem rule_13d312b14424_21 (e : Evidence) :
    review check_13d312b14424_21 e = outcome check_13d312b14424_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_13d312b14424_21.context = .yes ∧ e.party check_13d312b14424_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13d312b14424_21.action = .yes ∧ qualification check_13d312b14424_21 e = .yes :=
  review_iff check_13d312b14424_21 e
example : tests check_13d312b14424_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第十三条（节选）　农村公路防护、排水等必要的附属设施应当与主体工程同步建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77511b143c63_13 : Rule :=
  ⟨"农村公路防护、排水等必要的附属设施", "农村公路防护、排水等必要的附属设施", "", "与主体工程同步建设", .duty⟩
theorem rule_77511b143c63_13 (e : Evidence) :
    review check_77511b143c63_13 e = outcome check_77511b143c63_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_77511b143c63_13.context = .yes ∧ e.party check_77511b143c63_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77511b143c63_13.action = .yes ∧ qualification check_77511b143c63_13 e = .yes :=
  review_iff check_77511b143c63_13 e
example : tests check_77511b143c63_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第十八条（节选）　调解组织及其工作人员应当对调解过程中获悉的相关信息和资料保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5546a2343297_18 : Rule :=
  ⟨"调解组织及其工作人员", "调解组织及其工作人员", "", "对调解过程中获悉的相关信息和资料保密", .duty⟩
theorem rule_5546a2343297_18 (e : Evidence) :
    review check_5546a2343297_18 e = outcome check_5546a2343297_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5546a2343297_18.context = .yes ∧ e.party check_5546a2343297_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5546a2343297_18.action = .yes ∧ qualification check_5546a2343297_18 e = .yes :=
  review_iff check_5546a2343297_18 e
example : tests check_5546a2343297_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第十七条（节选）　常务委员会对受监督的国家机关或者工作人员的监督意见，除依法作出决议、决定外，可以采取监督意见书的形式。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4c700194e7f5_17 : Rule :=
  ⟨"常务委员会对受监督的国家机关或者工作人员的监督意见，除依法作出决议、决定外，", "本分句依上下文确定的适用主体", "", "采取监督意见书的形式", .choice⟩
theorem rule_4c700194e7f5_17 (e : Evidence) :
    review check_4c700194e7f5_17 e = outcome check_4c700194e7f5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4c700194e7f5_17.context = .yes ∧ e.party check_4c700194e7f5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4c700194e7f5_17.action = .yes ∧ qualification check_4c700194e7f5_17 e = .yes :=
  review_iff check_4c700194e7f5_17 e
example : tests check_4c700194e7f5_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第十一条（节选）　设区的市、县（市、区）地方志书文稿在报本级人民政府审查验收前应当征求上一级人民政府地方志工作机构意见，并接受其指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb83bd2a6dde_11 : Rule :=
  ⟨"设区的市、县（市、区）地方志书文稿在报本级人民政府审查验收前", "本分句依上下文确定的适用主体", "", "征求上一级人民政府地方志工作机构意见，并接受其指导", .duty⟩
theorem rule_bb83bd2a6dde_11 (e : Evidence) :
    review check_bb83bd2a6dde_11 e = outcome check_bb83bd2a6dde_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb83bd2a6dde_11.context = .yes ∧ e.party check_bb83bd2a6dde_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb83bd2a6dde_11.action = .yes ∧ qualification check_bb83bd2a6dde_11 e = .yes :=
  review_iff check_bb83bd2a6dde_11 e
example : tests check_bb83bd2a6dde_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第十一条（节选）　查处建设违法行为，应当以事实为依据，以法律为准绳，做到事实清楚，证据确凿，适用法律正确，符合法定权限和程序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ba6a20c9171_11 : Rule :=
  ⟨"查处建设违法行为，", "本分句依上下文确定的适用主体", "", "以事实为依据，以法律为准绳，做到事实清楚，证据确凿，适用法律正确，符合法定权限和程序", .duty⟩
theorem rule_3ba6a20c9171_11 (e : Evidence) :
    review check_3ba6a20c9171_11 e = outcome check_3ba6a20c9171_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ba6a20c9171_11.context = .yes ∧ e.party check_3ba6a20c9171_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ba6a20c9171_11.action = .yes ∧ qualification check_3ba6a20c9171_11 e = .yes :=
  review_iff check_3ba6a20c9171_11 e
example : tests check_3ba6a20c9171_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文节选
第十二条（节选）　建设监察组织发现违法行为，应当责令当事人改正或者限期改正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ba6a20c9171_12 : Rule :=
  ⟨"建设监察组织发现违法行为，", "本分句依上下文确定的适用主体", "", "责令当事人改正或者限期改正", .duty⟩
theorem rule_3ba6a20c9171_12 (e : Evidence) :
    review check_3ba6a20c9171_12 e = outcome check_3ba6a20c9171_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ba6a20c9171_12.context = .yes ∧ e.party check_3ba6a20c9171_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ba6a20c9171_12.action = .yes ∧ qualification check_3ba6a20c9171_12 e = .yes :=
  review_iff check_3ba6a20c9171_12 e
example : tests check_3ba6a20c9171_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第十九条（节选）　经依法批准占用基本农田保护区耕地的单位或个人，除依照国家有关规定缴纳有关税费外，必须按照“占多少、垦多少”的原则，负责开垦与所占耕地的数量、质量相当的新耕地；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65c0a827f5db_19 : Rule :=
  ⟨"经依法批准占用基本农田保护区耕地的单位或个人，除依照国家有关规定缴纳有关税费外，", "本分句依上下文确定的适用主体", "", "按照“占多少、垦多少”的原则，负责开垦与所占耕地的数量、质量相当的新耕地", .duty⟩
theorem rule_65c0a827f5db_19 (e : Evidence) :
    review check_65c0a827f5db_19 e = outcome check_65c0a827f5db_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_65c0a827f5db_19.context = .yes ∧ e.party check_65c0a827f5db_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65c0a827f5db_19.action = .yes ∧ qualification check_65c0a827f5db_19 e = .yes :=
  review_iff check_65c0a827f5db_19 e
example : tests check_65c0a827f5db_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第三十一条（节选）　行政机关在作出行政裁决前可以依法先行调解；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45e59abc919f_31 : Rule :=
  ⟨"行政机关在作出行政裁决前", "本分句依上下文确定的适用主体", "依法", "先行调解", .choice⟩
theorem rule_45e59abc919f_31 (e : Evidence) :
    review check_45e59abc919f_31 e = outcome check_45e59abc919f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_45e59abc919f_31.context = .yes ∧ e.party check_45e59abc919f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45e59abc919f_31.action = .yes ∧ qualification check_45e59abc919f_31 e = .yes :=
  review_iff check_45e59abc919f_31 e
example : tests check_45e59abc919f_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第十六条（节选）　省人民政府应当结合实际，支持大数据中心、云计算中心、超算中心、灾备中心以及工业互联网等新型基础设施建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9e07fee6bf6_16 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "结合实际，支持大数据中心、云计算中心、超算中心、灾备中心以及工业互联网等新型基础设施建设", .duty⟩
theorem rule_c9e07fee6bf6_16 (e : Evidence) :
    review check_c9e07fee6bf6_16 e = outcome check_c9e07fee6bf6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9e07fee6bf6_16.context = .yes ∧ e.party check_c9e07fee6bf6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9e07fee6bf6_16.action = .yes ∧ qualification check_c9e07fee6bf6_16 e = .yes :=
  review_iff check_c9e07fee6bf6_16 e
example : tests check_c9e07fee6bf6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第十一条（节选）　学校建设规划、布局、选址应当执行国家相关标准、规范，对地质灾害以及其他自然灾害、环境污染等因素进行全面评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e50f183f091_11 : Rule :=
  ⟨"学校建设规划、布局、选址", "本分句依上下文确定的适用主体", "", "执行国家相关标准、规范，对地质灾害以及其他自然灾害、环境污染等因素进行全面评估", .duty⟩
theorem rule_1e50f183f091_11 (e : Evidence) :
    review check_1e50f183f091_11 e = outcome check_1e50f183f091_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e50f183f091_11.context = .yes ∧ e.party check_1e50f183f091_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e50f183f091_11.action = .yes ∧ qualification check_1e50f183f091_11 e = .yes :=
  review_iff check_1e50f183f091_11 e
example : tests check_1e50f183f091_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第十五条（节选）　县级以上人民政府市场监督管理部门应当加强对学校食品、药品安全工作的监督检查，保障食品、药品符合相关标准和规范；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1e50f183f091_15 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "县级以上人民政府市场监督管理部门", "", "加强对学校食品、药品安全工作的监督检查，保障食品、药品符合相关标准和规范", .duty⟩
theorem rule_1e50f183f091_15 (e : Evidence) :
    review check_1e50f183f091_15 e = outcome check_1e50f183f091_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e50f183f091_15.context = .yes ∧ e.party check_1e50f183f091_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e50f183f091_15.action = .yes ∧ qualification check_1e50f183f091_15 e = .yes :=
  review_iff check_1e50f183f091_15 e
example : tests check_1e50f183f091_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第十七条（节选）　危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位应当有相应专业的注册安全工程师从事安全生产管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_685a58746ce8_17 : Rule :=
  ⟨"危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位", "危险物品的生产、储存、装卸单位以及矿山、金属冶炼单位", "", "有相应专业的注册安全工程师从事安全生产管理工作", .duty⟩
theorem rule_685a58746ce8_17 (e : Evidence) :
    review check_685a58746ce8_17 e = outcome check_685a58746ce8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_685a58746ce8_17.context = .yes ∧ e.party check_685a58746ce8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685a58746ce8_17.action = .yes ∧ qualification check_685a58746ce8_17 e = .yes :=
  review_iff check_685a58746ce8_17 e
example : tests check_685a58746ce8_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第二十七条（节选）　生产经营单位委托其他有专业资质的单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议，明确各自的安全生产职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_685a58746ce8_27 : Rule :=
  ⟨"生产经营单位委托其他有专业资质的单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受托方签订安全生产管理协议，明确各自的安全生产职责", .duty⟩
theorem rule_685a58746ce8_27 (e : Evidence) :
    review check_685a58746ce8_27 e = outcome check_685a58746ce8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_685a58746ce8_27.context = .yes ∧ e.party check_685a58746ce8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685a58746ce8_27.action = .yes ∧ qualification check_685a58746ce8_27 e = .yes :=
  review_iff check_685a58746ce8_27 e
example : tests check_685a58746ce8_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第三十五条（节选）　安全生产责任保险承保机构应当建立生产安全事故预防服务制度，协助投保的生产经营单位开展事故预防工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_685a58746ce8_35 : Rule :=
  ⟨"安全生产责任保险承保机构", "安全生产责任保险承保机构", "", "建立生产安全事故预防服务制度，协助投保的生产经营单位开展事故预防工作", .duty⟩
theorem rule_685a58746ce8_35 (e : Evidence) :
    review check_685a58746ce8_35 e = outcome check_685a58746ce8_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_685a58746ce8_35.context = .yes ∧ e.party check_685a58746ce8_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685a58746ce8_35.action = .yes ∧ qualification check_685a58746ce8_35 e = .yes :=
  review_iff check_685a58746ce8_35 e
example : tests check_685a58746ce8_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第五十四条（节选）　县级以上人民政府和负有安全生产监督管理职责部门的负责人接到生产安全事故报告后，应当按照要求立即赶到事故现场，组织开展科学施救，防止发生次生灾害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_685a58746ce8_54 : Rule :=
  ⟨"县级以上人民政府和负有安全生产监督管理职责部门的负责人接到生产安全事故报告后，", "本分句依上下文确定的适用主体", "", "按照要求立即赶到事故现场，组织开展科学施救，防止发生次生灾害", .duty⟩
theorem rule_685a58746ce8_54 (e : Evidence) :
    review check_685a58746ce8_54 e = outcome check_685a58746ce8_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_685a58746ce8_54.context = .yes ∧ e.party check_685a58746ce8_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_685a58746ce8_54.action = .yes ∧ qualification check_685a58746ce8_54 e = .yes :=
  review_iff check_685a58746ce8_54 e
example : tests check_685a58746ce8_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第六条（节选）　任何组织或者个人不得利用宗教进行危害国家安全、破坏社会秩序、损害公民身心健康、妨碍国家教育制度，以及其他损害国家利益、社会公共利益和公民合法权益等违法活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_761811f510b9_6 : Rule :=
  ⟨"任何组织或者个人", "任何组织或者个人", "", "利用宗教进行危害国家安全、破坏社会秩序、损害公民身心健康、妨碍国家教育制度，以及其他损害国家利益、社会公共利益和公民合法权益等违法活动", .ban⟩
theorem rule_761811f510b9_6 (e : Evidence) :
    review check_761811f510b9_6 e = outcome check_761811f510b9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_761811f510b9_6.context = .yes ∧ e.party check_761811f510b9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_761811f510b9_6.action = .yes ∧ qualification check_761811f510b9_6 e = .yes :=
  review_iff check_761811f510b9_6 e
example : tests check_761811f510b9_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第十五条（节选）　宗教院校应当接受宗教事务主管部门的指导、监督、检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_761811f510b9_15 : Rule :=
  ⟨"宗教院校", "本分句依上下文确定的适用主体", "", "接受宗教事务主管部门的指导、监督、检查", .duty⟩
theorem rule_761811f510b9_15 (e : Evidence) :
    review check_761811f510b9_15 e = outcome check_761811f510b9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_761811f510b9_15.context = .yes ∧ e.party check_761811f510b9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_761811f510b9_15.action = .yes ∧ qualification check_761811f510b9_15 e = .yes :=
  review_iff check_761811f510b9_15 e
example : tests check_761811f510b9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四十五条（节选）　宗教教职人员及宗教团体、宗教院校、宗教活动场所的工作人员离职或者去世后，其保管、使用的属于宗教团体、宗教院校、宗教活动场所的财产，应当予以收回。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_761811f510b9_45 : Rule :=
  ⟨"宗教教职人员及宗教团体、宗教院校、宗教活动场所的工作人员离职或者去世后，其保管、使用的属于宗教团体、宗教院校、宗教活动场所的财产，", "本分句依上下文确定的适用主体", "", "予以收回", .duty⟩
theorem rule_761811f510b9_45 (e : Evidence) :
    review check_761811f510b9_45 e = outcome check_761811f510b9_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_761811f510b9_45.context = .yes ∧ e.party check_761811f510b9_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_761811f510b9_45.action = .yes ∧ qualification check_761811f510b9_45 e = .yes :=
  review_iff check_761811f510b9_45 e
example : tests check_761811f510b9_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第二十二条（节选）　各级人民政府可以采取购买服务等方式，引导各类组织和机构参与公益性农业技术推广服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_071f394fdd6b_22 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "采取购买服务等方式，引导各类组织和机构参与公益性农业技术推广服务", .choice⟩
theorem rule_071f394fdd6b_22 (e : Evidence) :
    review check_071f394fdd6b_22 e = outcome check_071f394fdd6b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_071f394fdd6b_22.context = .yes ∧ e.party check_071f394fdd6b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_071f394fdd6b_22.action = .yes ∧ qualification check_071f394fdd6b_22 e = .yes :=
  review_iff check_071f394fdd6b_22 e
example : tests check_071f394fdd6b_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第三十七条（节选）　税务机关应当落实国家扶持农民专业合作社发展的税收优惠政策，指导和帮助农民专业合作社申办减税、免税。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df2309c455d7_37 : Rule :=
  ⟨"税务机关", "税务机关", "", "落实国家扶持农民专业合作社发展的税收优惠政策，指导和帮助农民专业合作社申办减税、免税", .duty⟩
theorem rule_df2309c455d7_37 (e : Evidence) :
    review check_df2309c455d7_37 e = outcome check_df2309c455d7_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_df2309c455d7_37.context = .yes ∧ e.party check_df2309c455d7_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df2309c455d7_37.action = .yes ∧ qualification check_df2309c455d7_37 e = .yes :=
  review_iff check_df2309c455d7_37 e
example : tests check_df2309c455d7_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第二十条（节选）　县级以上人民政府应当加强基层畜牧兽医技术推广体系建设，发展社会化服务组织，健全社会化服务体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c36008aaeb7_20 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强基层畜牧兽医技术推广体系建设，发展社会化服务组织，健全社会化服务体系", .duty⟩
theorem rule_5c36008aaeb7_20 (e : Evidence) :
    review check_5c36008aaeb7_20 e = outcome check_5c36008aaeb7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c36008aaeb7_20.context = .yes ∧ e.party check_5c36008aaeb7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c36008aaeb7_20.action = .yes ∧ qualification check_5c36008aaeb7_20 e = .yes :=
  review_iff check_5c36008aaeb7_20 e
example : tests check_5c36008aaeb7_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第五条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和个人，应当采取措施，防止或者减少固体废物对环境的污染，对所造成的环境污染依法承担责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f9032ecef29_5 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置固体废物的单位和个人，", "本分句依上下文确定的适用主体", "", "采取措施，防止或者减少固体废物对环境的污染，对所造成的环境污染依法承担责任", .duty⟩
theorem rule_0f9032ecef29_5 (e : Evidence) :
    review check_0f9032ecef29_5 e = outcome check_0f9032ecef29_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9032ecef29_5.context = .yes ∧ e.party check_0f9032ecef29_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9032ecef29_5.action = .yes ∧ qualification check_0f9032ecef29_5 e = .yes :=
  review_iff check_0f9032ecef29_5 e
example : tests check_0f9032ecef29_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第三十八条（节选）　农药、兽药、肥料、饲料等农业投入品和农用薄膜的生产者、销售者、使用者应当按照国家和省有关规定及时回收农业投入品的包装废弃物和废弃农用薄膜。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f9032ecef29_38 : Rule :=
  ⟨"农药、兽药、肥料、饲料等农业投入品和农用薄膜的生产者、销售者、使用者", "农药、兽药、肥料、饲料等农业投入品和农用薄膜的生产者、销售者、使用者", "", "按照国家和省有关规定及时回收农业投入品的包装废弃物和废弃农用薄膜", .duty⟩
theorem rule_0f9032ecef29_38 (e : Evidence) :
    review check_0f9032ecef29_38 e = outcome check_0f9032ecef29_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9032ecef29_38.context = .yes ∧ e.party check_0f9032ecef29_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9032ecef29_38.action = .yes ∧ qualification check_0f9032ecef29_38 e = .yes :=
  review_iff check_0f9032ecef29_38 e
example : tests check_0f9032ecef29_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第五十三条（节选）　乡镇卫生院、街道医疗卫生服务中心应当设立专用医疗废物贮存间；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f9032ecef29_53 : Rule :=
  ⟨"乡镇卫生院、街道医疗卫生服务中心", "乡镇卫生院、街道医疗卫生服务中心", "", "设立专用医疗废物贮存间", .duty⟩
theorem rule_0f9032ecef29_53 (e : Evidence) :
    review check_0f9032ecef29_53 e = outcome check_0f9032ecef29_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f9032ecef29_53.context = .yes ∧ e.party check_0f9032ecef29_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f9032ecef29_53.action = .yes ∧ qualification check_0f9032ecef29_53 e = .yes :=
  review_iff check_0f9032ecef29_53 e
example : tests check_0f9032ecef29_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第三十三条（节选）　对需要采取治理与修复工程措施的安全利用类或者严格管控类耕地，应当优先采取不影响农业生产、不降低土壤生产功能的生物修复措施，或辅助采取物理、化学治理与修复措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f81f171ae96c_33 : Rule :=
  ⟨"对需要采取治理与修复工程措施的安全利用类或者严格管控类耕地，", "本分句依上下文确定的适用主体", "优先", "采取不影响农业生产、不降低土壤生产功能的生物修复措施，或辅助采取物理、化学治理与修复措施", .duty⟩
theorem rule_f81f171ae96c_33 (e : Evidence) :
    review check_f81f171ae96c_33 e = outcome check_f81f171ae96c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f81f171ae96c_33.context = .yes ∧ e.party check_f81f171ae96c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f81f171ae96c_33.action = .yes ∧ qualification check_f81f171ae96c_33 e = .yes :=
  review_iff check_f81f171ae96c_33 e
example : tests check_f81f171ae96c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第三十一条（节选）　职业中介机构应当依法经营，在服务场所公示许可证、营业执照、服务项目和收费标准、从业人员信息，建立服务台账，公布投诉举报电话；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f70dffa541a2_31 : Rule :=
  ⟨"职业中介机构", "职业中介机构", "依法", "经营，在服务场所公示许可证、营业执照、服务项目和收费标准、从业人员信息，建立服务台账，公布投诉举报电话", .duty⟩
theorem rule_f70dffa541a2_31 (e : Evidence) :
    review check_f70dffa541a2_31 e = outcome check_f70dffa541a2_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f70dffa541a2_31.context = .yes ∧ e.party check_f70dffa541a2_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f70dffa541a2_31.action = .yes ∧ qualification check_f70dffa541a2_31 e = .yes :=
  review_iff check_f70dffa541a2_31 e
example : tests check_f70dffa541a2_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第十七条（节选）　由财政负担的教师工资必须全额列入财政预算，按月足额发放；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c27c6e89571_17 : Rule :=
  ⟨"由财政负担的教师工资", "本分句依上下文确定的适用主体", "", "全额列入财政预算，按月足额发放", .duty⟩
theorem rule_1c27c6e89571_17 (e : Evidence) :
    review check_1c27c6e89571_17 e = outcome check_1c27c6e89571_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c27c6e89571_17.context = .yes ∧ e.party check_1c27c6e89571_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c27c6e89571_17.action = .yes ∧ qualification check_1c27c6e89571_17 e = .yes :=
  review_iff check_1c27c6e89571_17 e
example : tests check_1c27c6e89571_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第八条（节选）　林业行政主管部门应当定期组织森林资源调查，建立森林资源档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_772ad1cc7705_8 : Rule :=
  ⟨"林业行政主管部门", "林业行政主管部门", "定期", "组织森林资源调查，建立森林资源档案", .duty⟩
theorem rule_772ad1cc7705_8 (e : Evidence) :
    review check_772ad1cc7705_8 e = outcome check_772ad1cc7705_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_772ad1cc7705_8.context = .yes ∧ e.party check_772ad1cc7705_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_772ad1cc7705_8.action = .yes ∧ qualification check_772ad1cc7705_8 e = .yes :=
  review_iff check_772ad1cc7705_8 e
example : tests check_772ad1cc7705_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第九条（节选）　育龄夫妻应当按照医师的医学意见，采取相应的措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_69b69d4a2061_9 : Rule :=
  ⟨"育龄夫妻", "本分句依上下文确定的适用主体", "", "按照医师的医学意见，采取相应的措施", .duty⟩
theorem rule_69b69d4a2061_9 (e : Evidence) :
    review check_69b69d4a2061_9 e = outcome check_69b69d4a2061_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_69b69d4a2061_9.context = .yes ∧ e.party check_69b69d4a2061_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_69b69d4a2061_9.action = .yes ∧ qualification check_69b69d4a2061_9 e = .yes :=
  review_iff check_69b69d4a2061_9 e
example : tests check_69b69d4a2061_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第三十二条（节选）　利用财政性资金建设重大科研基础设施、购置大型科研仪器设备的单位，应当履行共享义务，为民营经济组织科技研究开发、科技成果转化提供技术服务和支撑保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3156a40e9e32_32 : Rule :=
  ⟨"利用财政性资金建设重大科研基础设施、购置大型科研仪器设备的单位，", "本分句依上下文确定的适用主体", "", "履行共享义务，为民营经济组织科技研究开发、科技成果转化提供技术服务和支撑保障", .duty⟩
theorem rule_3156a40e9e32_32 (e : Evidence) :
    review check_3156a40e9e32_32 e = outcome check_3156a40e9e32_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_3156a40e9e32_32.context = .yes ∧ e.party check_3156a40e9e32_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3156a40e9e32_32.action = .yes ∧ qualification check_3156a40e9e32_32 e = .yes :=
  review_iff check_3156a40e9e32_32 e
example : tests check_3156a40e9e32_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第二条（节选）　河流、湖泊等的湿地保护、利用及相关管理活动还应当适用《中华人民共和国水法》等有关法律、法规的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cfc8f1578083_2 : Rule :=
  ⟨"河流、湖泊等的湿地保护、利用及相关管理活动还", "本分句依上下文确定的适用主体", "", "适用《中华人民共和国水法》等有关法律、法规的规定", .duty⟩
theorem rule_cfc8f1578083_2 (e : Evidence) :
    review check_cfc8f1578083_2 e = outcome check_cfc8f1578083_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc8f1578083_2.context = .yes ∧ e.party check_cfc8f1578083_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc8f1578083_2.action = .yes ∧ qualification check_cfc8f1578083_2 e = .yes :=
  review_iff check_cfc8f1578083_2 e
example : tests check_cfc8f1578083_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8012f6665f1
原文节选
第十八条（节选）　血站应当设立公众开放日，接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b50419df9aef_18 : Rule :=
  ⟨"血站", "本分句依上下文确定的适用主体", "", "设立公众开放日，接受社会监督", .duty⟩
theorem rule_b50419df9aef_18 (e : Evidence) :
    review check_b50419df9aef_18 e = outcome check_b50419df9aef_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b50419df9aef_18.context = .yes ∧ e.party check_b50419df9aef_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b50419df9aef_18.action = .yes ∧ qualification check_b50419df9aef_18 e = .yes :=
  review_iff check_b50419df9aef_18 e
example : tests check_b50419df9aef_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第二十五条（节选）　建设单位报批环境影响报告书时，应当附具对有关单位、专家和公众的意见采纳或者不采纳的说明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae52862f7280_25 : Rule :=
  ⟨"建设单位报批环境影响报告书时，", "本分句依上下文确定的适用主体", "", "附具对有关单位、专家和公众的意见采纳或者不采纳的说明", .duty⟩
theorem rule_ae52862f7280_25 (e : Evidence) :
    review check_ae52862f7280_25 e = outcome check_ae52862f7280_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae52862f7280_25.context = .yes ∧ e.party check_ae52862f7280_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae52862f7280_25.action = .yes ∧ qualification check_ae52862f7280_25 e = .yes :=
  review_iff check_ae52862f7280_25 e
example : tests check_ae52862f7280_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第七条（节选）　应急管理、公安、交通运输、铁路、民航、邮政、海关、税务、市场监管等部门和单位对红十字会接受境内外援助或者捐赠款物，应当按照规定优先办理有关手续，符合条件的减免相关税费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_91d7f8d04b25_7 : Rule :=
  ⟨"应急管理、公安、交通运输、铁路、民航、邮政、海关、税务、市场监管等部门和单位对红十字会接受境内外援助或者捐赠款物，", "本分句依上下文确定的适用主体", "", "按照规定优先办理有关手续，符合条件的减免相关税费", .duty⟩
theorem rule_91d7f8d04b25_7 (e : Evidence) :
    review check_91d7f8d04b25_7 e = outcome check_91d7f8d04b25_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_91d7f8d04b25_7.context = .yes ∧ e.party check_91d7f8d04b25_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91d7f8d04b25_7.action = .yes ∧ qualification check_91d7f8d04b25_7 e = .yes :=
  review_iff check_91d7f8d04b25_7 e
example : tests check_91d7f8d04b25_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第八条（节选）　涉及重要渔业生产水域的，应当有同级渔业管理部门参加。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3248b2e4633_8 : Rule :=
  ⟨"涉及重要渔业生产水域的，", "本分句依上下文确定的适用主体", "", "有同级渔业管理部门参加", .duty⟩
theorem rule_b3248b2e4633_8 (e : Evidence) :
    review check_b3248b2e4633_8 e = outcome check_b3248b2e4633_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3248b2e4633_8.context = .yes ∧ e.party check_b3248b2e4633_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3248b2e4633_8.action = .yes ∧ qualification check_b3248b2e4633_8 e = .yes :=
  review_iff check_b3248b2e4633_8 e
example : tests check_b3248b2e4633_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第十三条（节选）　通航建筑物的运行维护应当适应船舶通行需要。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3248b2e4633_13 : Rule :=
  ⟨"通航建筑物的运行维护", "本分句依上下文确定的适用主体", "", "适应船舶通行需要", .duty⟩
theorem rule_b3248b2e4633_13 (e : Evidence) :
    review check_b3248b2e4633_13 e = outcome check_b3248b2e4633_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3248b2e4633_13.context = .yes ∧ e.party check_b3248b2e4633_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3248b2e4633_13.action = .yes ∧ qualification check_b3248b2e4633_13 e = .yes :=
  review_iff check_b3248b2e4633_13 e
example : tests check_b3248b2e4633_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五条（节选）　公安机关交通管理部门及其交通警察应当依法履行职责，严格、公正、文明执法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aef7a980b8d3_5 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察", "本分句依上下文确定的适用主体", "依法", "履行职责，严格、公正、文明执法", .duty⟩
theorem rule_aef7a980b8d3_5 (e : Evidence) :
    review check_aef7a980b8d3_5 e = outcome check_aef7a980b8d3_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_aef7a980b8d3_5.context = .yes ∧ e.party check_aef7a980b8d3_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aef7a980b8d3_5.action = .yes ∧ qualification check_aef7a980b8d3_5 e = .yes :=
  review_iff check_aef7a980b8d3_5 e
example : tests check_aef7a980b8d3_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第九条（节选）　单位设置门岗、广告和标示牌等，不得影响道路交通安全、畅通。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aef7a980b8d3_9 : Rule :=
  ⟨"单位设置门岗、广告和标示牌等，", "本分句依上下文确定的适用主体", "", "影响道路交通安全、畅通", .ban⟩
theorem rule_aef7a980b8d3_9 (e : Evidence) :
    review check_aef7a980b8d3_9 e = outcome check_aef7a980b8d3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_aef7a980b8d3_9.context = .yes ∧ e.party check_aef7a980b8d3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aef7a980b8d3_9.action = .yes ∧ qualification check_aef7a980b8d3_9 e = .yes :=
  review_iff check_aef7a980b8d3_9 e
example : tests check_aef7a980b8d3_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第十条（节选）　报刊、广播、电视等新闻媒体应当加强对社会公众的交通安全教育，定期发布交通安全公益广告，宣传交通安全知识，及时报道道路交通安全信息和公安机关交通管理部门采取的交通管制措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aef7a980b8d3_10 : Rule :=
  ⟨"报刊、广播、电视等新闻媒体", "本分句依上下文确定的适用主体", "", "加强对社会公众的交通安全教育，定期发布交通安全公益广告，宣传交通安全知识，及时报道道路交通安全信息和公安机关交通管理部门采取的交通管制措施", .duty⟩
theorem rule_aef7a980b8d3_10 (e : Evidence) :
    review check_aef7a980b8d3_10 e = outcome check_aef7a980b8d3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_aef7a980b8d3_10.context = .yes ∧ e.party check_aef7a980b8d3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aef7a980b8d3_10.action = .yes ∧ qualification check_aef7a980b8d3_10 e = .yes :=
  review_iff check_aef7a980b8d3_10 e
example : tests check_aef7a980b8d3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第三十六条（节选）　低速载货汽车、三轮汽车运输农副产品，需要进入大中城市中心城区道路通行，应当按照公安机关交通管理部门指定的线路、时间通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aef7a980b8d3_36 : Rule :=
  ⟨"低速载货汽车、三轮汽车运输农副产品，需要进入大中城市中心城区道路通行，", "本分句依上下文确定的适用主体", "", "按照公安机关交通管理部门指定的线路、时间通行", .duty⟩
theorem rule_aef7a980b8d3_36 (e : Evidence) :
    review check_aef7a980b8d3_36 e = outcome check_aef7a980b8d3_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_aef7a980b8d3_36.context = .yes ∧ e.party check_aef7a980b8d3_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aef7a980b8d3_36.action = .yes ∧ qualification check_aef7a980b8d3_36 e = .yes :=
  review_iff check_aef7a980b8d3_36 e
example : tests check_aef7a980b8d3_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第三十八条（节选）　机动车上道路行驶不得超过限速标志、标线标明的速度；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aef7a980b8d3_38 : Rule :=
  ⟨"机动车上道路行驶", "本分句依上下文确定的适用主体", "", "超过限速标志、标线标明的速度", .ban⟩
theorem rule_aef7a980b8d3_38 (e : Evidence) :
    review check_aef7a980b8d3_38 e = outcome check_aef7a980b8d3_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_aef7a980b8d3_38.context = .yes ∧ e.party check_aef7a980b8d3_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aef7a980b8d3_38.action = .yes ∧ qualification check_aef7a980b8d3_38 e = .yes :=
  review_iff check_aef7a980b8d3_38 e
example : tests check_aef7a980b8d3_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第四十条（节选）　机动车在行驶中发生交通事故或者故障的，应当立即停车，按照规定开启危险报警闪光灯，设置警告标志；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aef7a980b8d3_40 : Rule :=
  ⟨"机动车在行驶中发生交通事故或者故障的，", "本分句依上下文确定的适用主体", "立即", "停车，按照规定开启危险报警闪光灯，设置警告标志", .duty⟩
theorem rule_aef7a980b8d3_40 (e : Evidence) :
    review check_aef7a980b8d3_40 e = outcome check_aef7a980b8d3_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_aef7a980b8d3_40.context = .yes ∧ e.party check_aef7a980b8d3_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aef7a980b8d3_40.action = .yes ∧ qualification check_aef7a980b8d3_40 e = .yes :=
  review_iff check_aef7a980b8d3_40 e
example : tests check_aef7a980b8d3_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五十七条（节选）　公安机关交通管理部门及其交通警察对道路交通安全违法行为，应当及时纠正。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aef7a980b8d3_57 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察对道路交通安全违法行为，", "本分句依上下文确定的适用主体", "", "及时纠正", .duty⟩
theorem rule_aef7a980b8d3_57 (e : Evidence) :
    review check_aef7a980b8d3_57 e = outcome check_aef7a980b8d3_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_aef7a980b8d3_57.context = .yes ∧ e.party check_aef7a980b8d3_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aef7a980b8d3_57.action = .yes ∧ qualification check_aef7a980b8d3_57 e = .yes :=
  review_iff check_aef7a980b8d3_57 e
example : tests check_aef7a980b8d3_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二十条（节选）　猎捕省一级保护野生动物的，应当依法取得省人民政府野生动物保护主管部门核发的狩猎证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef072dd92fd9_20 : Rule :=
  ⟨"猎捕省一级保护野生动物的，", "本分句依上下文确定的适用主体", "依法", "取得省人民政府野生动物保护主管部门核发的狩猎证", .duty⟩
theorem rule_ef072dd92fd9_20 (e : Evidence) :
    review check_ef072dd92fd9_20 e = outcome check_ef072dd92fd9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef072dd92fd9_20.context = .yes ∧ e.party check_ef072dd92fd9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef072dd92fd9_20.action = .yes ∧ qualification check_ef072dd92fd9_20 e = .yes :=
  review_iff check_ef072dd92fd9_20 e
example : tests check_ef072dd92fd9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二十一条（节选）　猎捕者应当按照特许猎捕证、狩猎证规定的种类、数量、地点、工具、方法和期限猎捕。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef072dd92fd9_21 : Rule :=
  ⟨"猎捕者", "本分句依上下文确定的适用主体", "", "按照特许猎捕证、狩猎证规定的种类、数量、地点、工具、方法和期限猎捕", .duty⟩
theorem rule_ef072dd92fd9_21 (e : Evidence) :
    review check_ef072dd92fd9_21 e = outcome check_ef072dd92fd9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef072dd92fd9_21.context = .yes ∧ e.party check_ef072dd92fd9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef072dd92fd9_21.action = .yes ∧ qualification check_ef072dd92fd9_21 e = .yes :=
  review_iff check_ef072dd92fd9_21 e
example : tests check_ef072dd92fd9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第六条（节选）　审计机关和审计人员办理审计事项，应当实事求是、客观公正、廉洁奉公、保守秘密，遵守审计纪律和审计回避制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_21f3867fc71d_6 : Rule :=
  ⟨"审计机关和审计人员办理审计事项，", "本分句依上下文确定的适用主体", "", "实事求是、客观公正、廉洁奉公、保守秘密，遵守审计纪律和审计回避制度", .duty⟩
theorem rule_21f3867fc71d_6 (e : Evidence) :
    review check_21f3867fc71d_6 e = outcome check_21f3867fc71d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_21f3867fc71d_6.context = .yes ∧ e.party check_21f3867fc71d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21f3867fc71d_6.action = .yes ∧ qualification check_21f3867fc71d_6 e = .yes :=
  review_iff check_21f3867fc71d_6 e
example : tests check_21f3867fc71d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第二十三条（节选）　任何组织或者个人不得虚报、冒领、贪污、挪用、截留企业技术进步经费。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0eb8de38e23c_23 : Rule :=
  ⟨"任何组织或者个人", "任何组织或者个人", "", "虚报、冒领、贪污、挪用、截留企业技术进步经费", .ban⟩
theorem rule_0eb8de38e23c_23 (e : Evidence) :
    review check_0eb8de38e23c_23 e = outcome check_0eb8de38e23c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0eb8de38e23c_23.context = .yes ∧ e.party check_0eb8de38e23c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0eb8de38e23c_23.action = .yes ∧ qualification check_0eb8de38e23c_23 e = .yes :=
  review_iff check_0eb8de38e23c_23 e
example : tests check_0eb8de38e23c_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第二十九条（节选）　在城市公共停车场的停车位供应不足时，市政设施主管部门应当根据区域停车资源供求状况、道路通行条件和承载能力，在征求公安机关及相关部门意见的基础上，按照公开透明、控制总量、因时制宜、合理布局的原则，决定设置临时占道停车位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e721475e534e_29 : Rule :=
  ⟨"在城市公共停车场的停车位供应不足时", "市政设施主管部门", "", "根据区域停车资源供求状况、道路通行条件和承载能力，在征求公安机关及相关部门意见的基础上，按照公开透明、控制总量、因时制宜、合理布局的原则，决定设置临时占道停车位", .duty⟩
theorem rule_e721475e534e_29 (e : Evidence) :
    review check_e721475e534e_29 e = outcome check_e721475e534e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e721475e534e_29.context = .yes ∧ e.party check_e721475e534e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e721475e534e_29.action = .yes ∧ qualification check_e721475e534e_29 e = .yes :=
  review_iff check_e721475e534e_29 e
example : tests check_e721475e534e_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第二十九条（节选）　互联网视听节目服务单位播出时政类视听新闻节目，应当是设区的市以上广播电台、电视台制作、播放和中央新闻单位网站登载的节目。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6fb4b4326b4_29 : Rule :=
  ⟨"互联网视听节目服务单位播出时政类视听新闻节目，", "本分句依上下文确定的适用主体", "", "是设区的市以上广播电台、电视台制作、播放和中央新闻单位网站登载的节目", .duty⟩
theorem rule_a6fb4b4326b4_29 (e : Evidence) :
    review check_a6fb4b4326b4_29 e = outcome check_a6fb4b4326b4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6fb4b4326b4_29.context = .yes ∧ e.party check_a6fb4b4326b4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6fb4b4326b4_29.action = .yes ∧ qualification check_a6fb4b4326b4_29 e = .yes :=
  review_iff check_a6fb4b4326b4_29 e
example : tests check_a6fb4b4326b4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第三十一条（节选）　施工单位在施工中发现文物应当停止施工，保护现场并立即报告当地文物行政部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7e4076edc1b0_31 : Rule :=
  ⟨"施工单位在施工中发现文物", "本分句依上下文确定的适用主体", "", "停止施工，保护现场并立即报告当地文物行政部门", .duty⟩
theorem rule_7e4076edc1b0_31 (e : Evidence) :
    review check_7e4076edc1b0_31 e = outcome check_7e4076edc1b0_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e4076edc1b0_31.context = .yes ∧ e.party check_7e4076edc1b0_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e4076edc1b0_31.action = .yes ∧ qualification check_7e4076edc1b0_31 e = .yes :=
  review_iff check_7e4076edc1b0_31 e
example : tests check_7e4076edc1b0_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第六条（节选）　机关、团体、企业事业组织和乡镇人民政府以及街道办事处，应当根据县级人民政府的安排和要求，办理本单位、本行政区域的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57076d6f3e8a_6 : Rule :=
  ⟨"机关、团体、企业事业组织和乡镇人民政府以及街道办事处，", "本分句依上下文确定的适用主体", "", "根据县级人民政府的安排和要求，办理本单位、本行政区域的征兵工作", .duty⟩
theorem rule_57076d6f3e8a_6 (e : Evidence) :
    review check_57076d6f3e8a_6 e = outcome check_57076d6f3e8a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_57076d6f3e8a_6.context = .yes ∧ e.party check_57076d6f3e8a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57076d6f3e8a_6.action = .yes ∧ qualification check_57076d6f3e8a_6 e = .yes :=
  review_iff check_57076d6f3e8a_6 e
example : tests check_57076d6f3e8a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第十六条（节选）　已进行初次兵役登记的公民，可以自行登录全国征兵网进行兵役登记信息变更。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57076d6f3e8a_16 : Rule :=
  ⟨"已进行初次兵役登记的公民，", "本分句依上下文确定的适用主体", "", "自行登录全国征兵网进行兵役登记信息变更", .choice⟩
theorem rule_57076d6f3e8a_16 (e : Evidence) :
    review check_57076d6f3e8a_16 e = outcome check_57076d6f3e8a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_57076d6f3e8a_16.context = .yes ∧ e.party check_57076d6f3e8a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57076d6f3e8a_16.action = .yes ∧ qualification check_57076d6f3e8a_16 e = .yes :=
  review_iff check_57076d6f3e8a_16 e
example : tests check_57076d6f3e8a_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第十九条（节选）　预定征集的应征公民所在的机关、团体、企业事业组织应当督促其按时应征，并提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57076d6f3e8a_19 : Rule :=
  ⟨"预定征集的应征公民所在的机关、团体、企业事业组织", "预定征集的应征公民所在的机关、团体、企业事业组织", "", "督促其按时应征，并提供便利", .duty⟩
theorem rule_57076d6f3e8a_19 (e : Evidence) :
    review check_57076d6f3e8a_19 e = outcome check_57076d6f3e8a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_57076d6f3e8a_19.context = .yes ∧ e.party check_57076d6f3e8a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57076d6f3e8a_19.action = .yes ∧ qualification check_57076d6f3e8a_19 e = .yes :=
  review_iff check_57076d6f3e8a_19 e
example : tests check_57076d6f3e8a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第二十八条（节选）　公示期满，县级人民政府征兵办公室应当为批准服现役的应征公民办理入伍手续，开具入伍批准书，并发给入伍通知书，通知其户籍所在地的户口登记机关和退役军人事务部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57076d6f3e8a_28 : Rule :=
  ⟨"公示期满，县级人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "为批准服现役的应征公民办理入伍手续，开具入伍批准书，并发给入伍通知书，通知其户籍所在地的户口登记机关和退役军人事务部门", .duty⟩
theorem rule_57076d6f3e8a_28 (e : Evidence) :
    review check_57076d6f3e8a_28 e = outcome check_57076d6f3e8a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_57076d6f3e8a_28.context = .yes ∧ e.party check_57076d6f3e8a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57076d6f3e8a_28.action = .yes ∧ qualification check_57076d6f3e8a_28 e = .yes :=
  review_iff check_57076d6f3e8a_28 e
example : tests check_57076d6f3e8a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第二十九条（节选）　县级以上人民政府可以采取购买应征公民人身意外伤害保险等措施，为应征公民提供相应的权益保障。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57076d6f3e8a_29 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "采取购买应征公民人身意外伤害保险等措施，为应征公民提供相应的权益保障", .choice⟩
theorem rule_57076d6f3e8a_29 (e : Evidence) :
    review check_57076d6f3e8a_29 e = outcome check_57076d6f3e8a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_57076d6f3e8a_29.context = .yes ∧ e.party check_57076d6f3e8a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57076d6f3e8a_29.action = .yes ∧ qualification check_57076d6f3e8a_29 e = .yes :=
  review_iff check_57076d6f3e8a_29 e
example : tests check_57076d6f3e8a_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文节选
第三十五条（节选）　对退回的人员，原征集地的县级人民政府征兵办公室应当注销其入伍批准书，通知其户籍所在地的户口登记机关和原征集地的县级人民政府退役军人事务部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_57076d6f3e8a_35 : Rule :=
  ⟨"对退回的人员，原征集地的县级人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "注销其入伍批准书，通知其户籍所在地的户口登记机关和原征集地的县级人民政府退役军人事务部门", .duty⟩
theorem rule_57076d6f3e8a_35 (e : Evidence) :
    review check_57076d6f3e8a_35 e = outcome check_57076d6f3e8a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_57076d6f3e8a_35.context = .yes ∧ e.party check_57076d6f3e8a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57076d6f3e8a_35.action = .yes ∧ qualification check_57076d6f3e8a_35 e = .yes :=
  review_iff check_57076d6f3e8a_35 e
example : tests check_57076d6f3e8a_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第十四条（节选）　在本省行政区域内举办技术交易会，主办或者承办单位应当按照国家和本省的有关规定，接受技术市场主管部门和工商、技术监督、税务、公安等部门的监督和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ddacd40fa304_14 : Rule :=
  ⟨"在本省行政区域内举办技术交易会", "主办或者承办单位", "", "按照国家和本省的有关规定，接受技术市场主管部门和工商、技术监督、税务、公安等部门的监督和管理", .duty⟩
theorem rule_ddacd40fa304_14 (e : Evidence) :
    review check_ddacd40fa304_14 e = outcome check_ddacd40fa304_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ddacd40fa304_14.context = .yes ∧ e.party check_ddacd40fa304_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ddacd40fa304_14.action = .yes ∧ qualification check_ddacd40fa304_14 e = .yes :=
  review_iff check_ddacd40fa304_14 e
example : tests check_ddacd40fa304_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第六条（节选）　县级以上人民政府应急管理部门负责本行政区域内抗旱的日常工作，水行政、发展改革、财政、农业农村、住房城乡建设、公安、生态环境、林业、交通运输、卫生健康、民政、气象等有关部门，应当按照各自职责，做好抗旱工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_38276d6bed22_6 : Rule :=
  ⟨"县级以上人民政府应急管理部门负责本行政区域内抗旱的日常工作，水行政、发展改革、财政、农业农村、住房城乡建设、公安、生态环境、林业、交通运输、卫生健康、民政、气象等有关部门，", "本分句依上下文确定的适用主体", "", "按照各自职责，做好抗旱工作", .duty⟩
theorem rule_38276d6bed22_6 (e : Evidence) :
    review check_38276d6bed22_6 e = outcome check_38276d6bed22_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_38276d6bed22_6.context = .yes ∧ e.party check_38276d6bed22_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_38276d6bed22_6.action = .yes ∧ qualification check_38276d6bed22_6 e = .yes :=
  review_iff check_38276d6bed22_6 e
example : tests check_38276d6bed22_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第二条（节选）　本省行政区域内的国家机关、社会组织、企业事业单位、其他组织和公民，应当依照有关法律法规和本条例履行拥军优属的职责和义务，开展各种形式的拥军优属活动，尊重和关怀军人、军人家属等抚恤优待对象，维护其合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95cb8e645411_2 : Rule :=
  ⟨"本省行政区域内的国家机关、社会组织、企业事业单位、其他组织和公民，", "本分句依上下文确定的适用主体", "", "依照有关法律法规和本条例履行拥军优属的职责和义务，开展各种形式的拥军优属活动，尊重和关怀军人、军人家属等抚恤优待对象，维护其合法权益", .duty⟩
theorem rule_95cb8e645411_2 (e : Evidence) :
    review check_95cb8e645411_2 e = outcome check_95cb8e645411_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_95cb8e645411_2.context = .yes ∧ e.party check_95cb8e645411_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95cb8e645411_2.action = .yes ∧ qualification check_95cb8e645411_2 e = .yes :=
  review_iff check_95cb8e645411_2 e
example : tests check_95cb8e645411_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第二十二条（节选）　有关部门组织事业单位招聘，应当结合实际安排一定数量的岗位用于招聘符合岗位条件的随军家属；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95cb8e645411_22 : Rule :=
  ⟨"有关部门组织事业单位招聘，", "本分句依上下文确定的适用主体", "", "结合实际安排一定数量的岗位用于招聘符合岗位条件的随军家属", .duty⟩
theorem rule_95cb8e645411_22 (e : Evidence) :
    review check_95cb8e645411_22 e = outcome check_95cb8e645411_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_95cb8e645411_22.context = .yes ∧ e.party check_95cb8e645411_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95cb8e645411_22.action = .yes ∧ qualification check_95cb8e645411_22 e = .yes :=
  review_iff check_95cb8e645411_22 e
example : tests check_95cb8e645411_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第三十四条（节选）　民航、铁路、公路、水路等客运企业应当在其经营服务场所设置军人优先醒目标识；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95cb8e645411_34 : Rule :=
  ⟨"民航、铁路、公路、水路等客运企业", "民航、铁路、公路、水路等客运企业", "", "在其经营服务场所设置军人优先醒目标识", .duty⟩
theorem rule_95cb8e645411_34 (e : Evidence) :
    review check_95cb8e645411_34 e = outcome check_95cb8e645411_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_95cb8e645411_34.context = .yes ∧ e.party check_95cb8e645411_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95cb8e645411_34.action = .yes ∧ qualification check_95cb8e645411_34 e = .yes :=
  review_iff check_95cb8e645411_34 e
example : tests check_95cb8e645411_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第三十七条（节选）　国家机关、企业事业单位和社会组织，应当依法接收安置退役军人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95cb8e645411_37 : Rule :=
  ⟨"国家机关、企业事业单位和社会组织，", "本分句依上下文确定的适用主体", "依法", "接收安置退役军人", .duty⟩
theorem rule_95cb8e645411_37 (e : Evidence) :
    review check_95cb8e645411_37 e = outcome check_95cb8e645411_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_95cb8e645411_37.context = .yes ∧ e.party check_95cb8e645411_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95cb8e645411_37.action = .yes ∧ qualification check_95cb8e645411_37 e = .yes :=
  review_iff check_95cb8e645411_37 e
example : tests check_95cb8e645411_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第三十八条（节选）　县级以上人民政府退役军人工作主管部门和其他有关部门应当按照国家和省有关规定，做好转业军官全员适应性培训和专业培训工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95cb8e645411_38 : Rule :=
  ⟨"县级以上人民政府退役军人工作主管部门和其他有关部门", "县级以上人民政府退役军人工作主管部门和其他有关部门", "", "按照国家和省有关规定，做好转业军官全员适应性培训和专业培训工作", .duty⟩
theorem rule_95cb8e645411_38 (e : Evidence) :
    review check_95cb8e645411_38 e = outcome check_95cb8e645411_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_95cb8e645411_38.context = .yes ∧ e.party check_95cb8e645411_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95cb8e645411_38.action = .yes ∧ qualification check_95cb8e645411_38 e = .yes :=
  review_iff check_95cb8e645411_38 e
example : tests check_95cb8e645411_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第十条（节选）　长三角区域社会保障卡持卡人可以按照规定凭社会保障卡办理就业创业、劳动关系、人才人事等人力资源业务和养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8762c8b02065_10 : Rule :=
  ⟨"长三角区域社会保障卡持卡人", "本分句依上下文确定的适用主体", "", "按照规定凭社会保障卡办理就业创业、劳动关系、人才人事等人力资源业务和养老保险、医疗保险、工伤保险、失业保险、生育保险等社会保障业务", .choice⟩
theorem rule_8762c8b02065_10 (e : Evidence) :
    review check_8762c8b02065_10 e = outcome check_8762c8b02065_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_8762c8b02065_10.context = .yes ∧ e.party check_8762c8b02065_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8762c8b02065_10.action = .yes ∧ qualification check_8762c8b02065_10 e = .yes :=
  review_iff check_8762c8b02065_10 e
example : tests check_8762c8b02065_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第四条（节选）　促进新能源汽车产业集群发展，应当坚持创新引领、错位发展、优势互补、产业协同、开放发展；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_935fed87757d_4 : Rule :=
  ⟨"促进新能源汽车产业集群发展，", "本分句依上下文确定的适用主体", "", "坚持创新引领、错位发展、优势互补、产业协同、开放发展", .duty⟩
theorem rule_935fed87757d_4 (e : Evidence) :
    review check_935fed87757d_4 e = outcome check_935fed87757d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_935fed87757d_4.context = .yes ∧ e.party check_935fed87757d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_935fed87757d_4.action = .yes ∧ qualification check_935fed87757d_4 e = .yes :=
  review_iff check_935fed87757d_4 e
example : tests check_935fed87757d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第五条（节选）　县（市）人民政府应当确定管理部门，协助做好本行政区域内的无线电管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_679c8df46a00_5 : Rule :=
  ⟨"县（市）人民政府", "县（市）人民政府", "", "确定管理部门，协助做好本行政区域内的无线电管理工作", .duty⟩
theorem rule_679c8df46a00_5 (e : Evidence) :
    review check_679c8df46a00_5 e = outcome check_679c8df46a00_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_679c8df46a00_5.context = .yes ∧ e.party check_679c8df46a00_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_679c8df46a00_5.action = .yes ∧ qualification check_679c8df46a00_5 e = .yes :=
  review_iff check_679c8df46a00_5 e
example : tests check_679c8df46a00_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第二十三条（节选）　无线电台（站）的设置、使用单位或者个人，应当对发射设备和天线进行维护和管理，确保其性能指标符合国家标准和管理规定，避免对其他无线电台（站）产生有害干扰。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_679c8df46a00_23 : Rule :=
  ⟨"无线电台（站）的设置、使用单位或者个人，", "本分句依上下文确定的适用主体", "", "对发射设备和天线进行维护和管理，确保其性能指标符合国家标准和管理规定，避免对其他无线电台（站）产生有害干扰", .duty⟩
theorem rule_679c8df46a00_23 (e : Evidence) :
    review check_679c8df46a00_23 e = outcome check_679c8df46a00_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_679c8df46a00_23.context = .yes ∧ e.party check_679c8df46a00_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_679c8df46a00_23.action = .yes ∧ qualification check_679c8df46a00_23 e = .yes :=
  review_iff check_679c8df46a00_23 e
example : tests check_679c8df46a00_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
