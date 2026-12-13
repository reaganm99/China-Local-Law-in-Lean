import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第十七条（节选）　科技人员、经营管理人员，在绩效考核、职称评定、职级晋升时，应当将专利的创造与应用作为重要评价指标。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7f5119d8a14_17 : Rule :=
  ⟨"科技人员、经营管理人员，在绩效考核、职称评定、职级晋升时，", "本分句依上下文确定的适用主体", "", "将专利的创造与应用作为重要评价指标", .duty⟩
theorem rule_f7f5119d8a14_17 (e : Evidence) :
    review check_f7f5119d8a14_17 e = outcome check_f7f5119d8a14_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7f5119d8a14_17.context = .yes ∧ e.party check_f7f5119d8a14_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7f5119d8a14_17.action = .yes ∧ qualification check_f7f5119d8a14_17 e = .yes :=
  review_iff check_f7f5119d8a14_17 e
example : tests check_f7f5119d8a14_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第二十四条（节选）　高等、中等专业、职业、技工学校，可以按照私营企业发展的需要和学校的教学条件，为其定向培养和输送专业人才。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b3f3302ce0d_24 : Rule :=
  ⟨"高等、中等专业、职业、技工学校，", "本分句依上下文确定的适用主体", "", "按照私营企业发展的需要和学校的教学条件，为其定向培养和输送专业人才", .choice⟩
theorem rule_2b3f3302ce0d_24 (e : Evidence) :
    review check_2b3f3302ce0d_24 e = outcome check_2b3f3302ce0d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b3f3302ce0d_24.context = .yes ∧ e.party check_2b3f3302ce0d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b3f3302ce0d_24.action = .yes ∧ qualification check_2b3f3302ce0d_24 e = .yes :=
  review_iff check_2b3f3302ce0d_24 e
example : tests check_2b3f3302ce0d_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第三十六条（节选）　个体工商户和私营企业的营业执照，除工商行政管理部门依法扣缴或者吊销外，其他任何单位和个人不得扣缴或者吊销。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b3f3302ce0d_36 : Rule :=
  ⟨"个体工商户和私营企业的营业执照，除工商行政管理部门依法扣缴或者吊销外", "其他任何单位和个人", "", "扣缴或者吊销", .ban⟩
theorem rule_2b3f3302ce0d_36 (e : Evidence) :
    review check_2b3f3302ce0d_36 e = outcome check_2b3f3302ce0d_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b3f3302ce0d_36.context = .yes ∧ e.party check_2b3f3302ce0d_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b3f3302ce0d_36.action = .yes ∧ qualification check_2b3f3302ce0d_36 e = .yes :=
  review_iff check_2b3f3302ce0d_36 e
example : tests check_2b3f3302ce0d_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第三条（节选）　发展中医药事业应当遵循中医药发展规律，传承精华，守正创新，坚持中西医并重，保持和发挥中医药特色优势。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c552c996af78_3 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药发展规律，传承精华，守正创新，坚持中西医并重，保持和发挥中医药特色优势", .duty⟩
theorem rule_c552c996af78_3 (e : Evidence) :
    review check_c552c996af78_3 e = outcome check_c552c996af78_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c552c996af78_3.context = .yes ∧ e.party check_c552c996af78_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c552c996af78_3.action = .yes ∧ qualification check_c552c996af78_3 e = .yes :=
  review_iff check_c552c996af78_3 e
example : tests check_c552c996af78_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第十二条（节选）　合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，应当征求上一级中医药主管部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c552c996af78_12 : Rule :=
  ⟨"合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质，", "本分句依上下文确定的适用主体", "", "征求上一级中医药主管部门的意见", .duty⟩
theorem rule_c552c996af78_12 (e : Evidence) :
    review check_c552c996af78_12 e = outcome check_c552c996af78_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c552c996af78_12.context = .yes ∧ e.party check_c552c996af78_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c552c996af78_12.action = .yes ∧ qualification check_c552c996af78_12 e = .yes :=
  review_iff check_c552c996af78_12 e
example : tests check_c552c996af78_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第三十一条（节选）　中药材的采集、贮存、初加工和中药饮片炮制等应当符合有关技术规范、标准和管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c552c996af78_31 : Rule :=
  ⟨"中药材的采集、贮存、初加工和中药饮片炮制等", "本分句依上下文确定的适用主体", "", "符合有关技术规范、标准和管理规定", .duty⟩
theorem rule_c552c996af78_31 (e : Evidence) :
    review check_c552c996af78_31 e = outcome check_c552c996af78_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_c552c996af78_31.context = .yes ∧ e.party check_c552c996af78_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c552c996af78_31.action = .yes ∧ qualification check_c552c996af78_31 e = .yes :=
  review_iff check_c552c996af78_31 e
example : tests check_c552c996af78_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第十四条（节选）　学校的教学活动由县级以上教育行政主管部门统一管理，其他任何单位或者个人不得责令学校停课、放假和抽调教师，进行非教学活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4ad3348aae31_14 : Rule :=
  ⟨"学校的教学活动由县级以上教育行政主管部门统一管理", "其他任何单位或者个人", "", "责令学校停课、放假和抽调教师，进行非教学活动", .ban⟩
theorem rule_4ad3348aae31_14 (e : Evidence) :
    review check_4ad3348aae31_14 e = outcome check_4ad3348aae31_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ad3348aae31_14.context = .yes ∧ e.party check_4ad3348aae31_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ad3348aae31_14.action = .yes ∧ qualification check_4ad3348aae31_14 e = .yes :=
  review_iff check_4ad3348aae31_14 e
example : tests check_4ad3348aae31_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第八条（节选）　各级人民政府应当依托区域自然资源禀赋，支持果业、畜牧业、设施农业和区域优势特色产业发展；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d7d74c86e4d_8 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "依托区域自然资源禀赋，支持果业、畜牧业、设施农业和区域优势特色产业发展", .duty⟩
theorem rule_7d7d74c86e4d_8 (e : Evidence) :
    review check_7d7d74c86e4d_8 e = outcome check_7d7d74c86e4d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d7d74c86e4d_8.context = .yes ∧ e.party check_7d7d74c86e4d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d7d74c86e4d_8.action = .yes ∧ qualification check_7d7d74c86e4d_8 e = .yes :=
  review_iff check_7d7d74c86e4d_8 e
example : tests check_7d7d74c86e4d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第十九条（节选）　村民委员会、农村集体经济组织应当依法办理公共事务和公益事业，实施乡村振兴项目，发展新型农村集体经济，保障村民合法权益，组织村民积极参与乡村振兴具体工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d7d74c86e4d_19 : Rule :=
  ⟨"村民委员会、农村集体经济组织", "村民委员会、农村集体经济组织", "依法", "办理公共事务和公益事业，实施乡村振兴项目，发展新型农村集体经济，保障村民合法权益，组织村民积极参与乡村振兴具体工作", .duty⟩
theorem rule_7d7d74c86e4d_19 (e : Evidence) :
    review check_7d7d74c86e4d_19 e = outcome check_7d7d74c86e4d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d7d74c86e4d_19.context = .yes ∧ e.party check_7d7d74c86e4d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d7d74c86e4d_19.action = .yes ∧ qualification check_7d7d74c86e4d_19 e = .yes :=
  review_iff check_7d7d74c86e4d_19 e
example : tests check_7d7d74c86e4d_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第三十二条（节选）　各级人民政府应当采取措施持续推动脱贫地区发展，增强脱贫地区内生发展动力，建立健全农村低收入人口、欠发达地区帮扶长效机制，促进脱贫群众增收；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d7d74c86e4d_32 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "采取措施持续推动脱贫地区发展，增强脱贫地区内生发展动力，建立健全农村低收入人口、欠发达地区帮扶长效机制，促进脱贫群众增收", .duty⟩
theorem rule_7d7d74c86e4d_32 (e : Evidence) :
    review check_7d7d74c86e4d_32 e = outcome check_7d7d74c86e4d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d7d74c86e4d_32.context = .yes ∧ e.party check_7d7d74c86e4d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d7d74c86e4d_32.action = .yes ∧ qualification check_7d7d74c86e4d_32 e = .yes :=
  review_iff check_7d7d74c86e4d_32 e
example : tests check_7d7d74c86e4d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第十二条（节选）　市场监督管理部门设置和授权承担产品质量检验工作的机构，以及其他向社会提供产品质量公证检验结果的产品质量检验机构，必须经国家和省市场监督管理部门考核合格，发给合格证书和标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3da6f85d14c_12 : Rule :=
  ⟨"市场监督管理部门设置和授权承担产品质量检验工作的机构，以及其他向社会提供产品质量公证检验结果的产品质量检验机构，", "本分句依上下文确定的适用主体", "", "经国家和省市场监督管理部门考核合格，发给合格证书和标志", .duty⟩
theorem rule_e3da6f85d14c_12 (e : Evidence) :
    review check_e3da6f85d14c_12 e = outcome check_e3da6f85d14c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3da6f85d14c_12.context = .yes ∧ e.party check_e3da6f85d14c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3da6f85d14c_12.action = .yes ∧ qualification check_e3da6f85d14c_12 e = .yes :=
  review_iff check_e3da6f85d14c_12 e
example : tests check_e3da6f85d14c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第四十四条（节选）　常务委员会组成人员在分组会议或者联组会议上，应当围绕议题充分发表审议意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52d9ef2a5f71_44 : Rule :=
  ⟨"常务委员会组成人员在分组会议或者联组会议上，", "本分句依上下文确定的适用主体", "", "围绕议题充分发表审议意见", .duty⟩
theorem rule_52d9ef2a5f71_44 (e : Evidence) :
    review check_52d9ef2a5f71_44 e = outcome check_52d9ef2a5f71_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_52d9ef2a5f71_44.context = .yes ∧ e.party check_52d9ef2a5f71_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52d9ef2a5f71_44.action = .yes ∧ qualification check_52d9ef2a5f71_44 e = .yes :=
  review_iff check_52d9ef2a5f71_44 e
example : tests check_52d9ef2a5f71_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三条（节选）　省人民代表大会代表（以下简称“代表”）应当模范遵守宪法和法律，密切联系人民群众，听取和反映人民群众的意见和要求，出席省人民代表大会会议，依法行使代表职权，履行代表义务，发挥代表作用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39dd36ea59f5_3 : Rule :=
  ⟨"省人民代表大会代表（以下简称“代表”）", "本分句依上下文确定的适用主体", "", "模范遵守宪法和法律，密切联系人民群众，听取和反映人民群众的意见和要求，出席省人民代表大会会议，依法行使代表职权，履行代表义务，发挥代表作用", .duty⟩
theorem rule_39dd36ea59f5_3 (e : Evidence) :
    review check_39dd36ea59f5_3 e = outcome check_39dd36ea59f5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_39dd36ea59f5_3.context = .yes ∧ e.party check_39dd36ea59f5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39dd36ea59f5_3.action = .yes ∧ qualification check_39dd36ea59f5_3 e = .yes :=
  review_iff check_39dd36ea59f5_3 e
example : tests check_39dd36ea59f5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第十七条（节选）　人民调解员依法调解民间纠纷，受到非法干涉、打击报复或者人身安全受到威胁的，当地人民政府和司法行政、公安等有关部门应当采取措施予以保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f75d21c9deb_17 : Rule :=
  ⟨"人民调解员依法调解民间纠纷，受到非法干涉、打击报复或者人身安全受到威胁的", "当地人民政府和司法行政、公安等有关部门", "", "采取措施予以保护", .duty⟩
theorem rule_5f75d21c9deb_17 (e : Evidence) :
    review check_5f75d21c9deb_17 e = outcome check_5f75d21c9deb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f75d21c9deb_17.context = .yes ∧ e.party check_5f75d21c9deb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f75d21c9deb_17.action = .yes ∧ qualification check_5f75d21c9deb_17 e = .yes :=
  review_iff check_5f75d21c9deb_17 e
example : tests check_5f75d21c9deb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第十六条（节选）　行业组织或者其他单位应当加强自律，引导本行业的经营者公平竞争，维护市场价格秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1a4f310e09fc_16 : Rule :=
  ⟨"行业组织或者其他单位", "行业组织或者其他单位", "", "加强自律，引导本行业的经营者公平竞争，维护市场价格秩序", .duty⟩
theorem rule_1a4f310e09fc_16 (e : Evidence) :
    review check_1a4f310e09fc_16 e = outcome check_1a4f310e09fc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a4f310e09fc_16.context = .yes ∧ e.party check_1a4f310e09fc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a4f310e09fc_16.action = .yes ∧ qualification check_1a4f310e09fc_16 e = .yes :=
  review_iff check_1a4f310e09fc_16 e
example : tests check_1a4f310e09fc_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第三十六条（节选）　人力资源和社会保障行政部门对恶意拖欠劳动者工资的用人单位,可以建议有关行政主管部门责令其停业整顿,暂扣营业执照。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0abbfd823baa_36 : Rule :=
  ⟨"人力资源和社会保障行政部门对恶意拖欠劳动者工资的用人单位,", "本分句依上下文确定的适用主体", "", "建议有关行政主管部门责令其停业整顿,暂扣营业执照", .choice⟩
theorem rule_0abbfd823baa_36 (e : Evidence) :
    review check_0abbfd823baa_36 e = outcome check_0abbfd823baa_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abbfd823baa_36.context = .yes ∧ e.party check_0abbfd823baa_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abbfd823baa_36.action = .yes ∧ qualification check_0abbfd823baa_36 e = .yes :=
  review_iff check_0abbfd823baa_36 e
example : tests check_0abbfd823baa_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第七十一条（节选）　公安机关对哄抢财物、强迫交易、滋扰冲击正常生产经营活动和侵犯市场主体人身财产安全等违法行为，应当及时制止，依法惩处，并将处理结果告知有关单位和个人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d5f79c19065_71 : Rule :=
  ⟨"公安机关对哄抢财物、强迫交易、滋扰冲击正常生产经营活动和侵犯市场主体人身财产安全等违法行为，", "本分句依上下文确定的适用主体", "及时", "制止，依法惩处，并将处理结果告知有关单位和个人", .duty⟩
theorem rule_7d5f79c19065_71 (e : Evidence) :
    review check_7d5f79c19065_71 e = outcome check_7d5f79c19065_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d5f79c19065_71.context = .yes ∧ e.party check_7d5f79c19065_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d5f79c19065_71.action = .yes ∧ qualification check_7d5f79c19065_71 e = .yes :=
  review_iff check_7d5f79c19065_71 e
example : tests check_7d5f79c19065_71 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第三十九条（节选）　以财政资金全额或者部分出资购买、建设的大型设备及科研重大基础设施，设备设施管理单位应当依法向社会提供共享服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5ca6a00e416d_39 : Rule :=
  ⟨"以财政资金全额或者部分出资购买、建设的大型设备及科研重大基础设施", "设备设施管理单位", "依法", "向社会提供共享服务", .duty⟩
theorem rule_5ca6a00e416d_39 (e : Evidence) :
    review check_5ca6a00e416d_39 e = outcome check_5ca6a00e416d_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ca6a00e416d_39.context = .yes ∧ e.party check_5ca6a00e416d_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ca6a00e416d_39.action = .yes ∧ qualification check_5ca6a00e416d_39 e = .yes :=
  review_iff check_5ca6a00e416d_39 e
example : tests check_5ca6a00e416d_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第十二条（节选）　设区的市食品药品监督管理部门对受理的申报资料，应当在五日内上报省食品药品监督管理部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96f5d98f296a_12 : Rule :=
  ⟨"设区的市食品药品监督管理部门对受理的申报资料，", "本分句依上下文确定的适用主体", "", "在五日内上报省食品药品监督管理部门", .duty⟩
theorem rule_96f5d98f296a_12 (e : Evidence) :
    review check_96f5d98f296a_12 e = outcome check_96f5d98f296a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_96f5d98f296a_12.context = .yes ∧ e.party check_96f5d98f296a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96f5d98f296a_12.action = .yes ∧ qualification check_96f5d98f296a_12 e = .yes :=
  review_iff check_96f5d98f296a_12 e
example : tests check_96f5d98f296a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第十五条（节选）　检验机构从事保健用品检验时，应当按照省食品药品监督管理部门规定的保健用品检验与评价技术规范，对保健用品进行安全性、保健功能学和理化卫生学检验，并出具检验报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96f5d98f296a_15 : Rule :=
  ⟨"检验机构从事保健用品检验时，", "本分句依上下文确定的适用主体", "", "按照省食品药品监督管理部门规定的保健用品检验与评价技术规范，对保健用品进行安全性、保健功能学和理化卫生学检验，并出具检验报告", .duty⟩
theorem rule_96f5d98f296a_15 (e : Evidence) :
    review check_96f5d98f296a_15 e = outcome check_96f5d98f296a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_96f5d98f296a_15.context = .yes ∧ e.party check_96f5d98f296a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96f5d98f296a_15.action = .yes ∧ qualification check_96f5d98f296a_15 e = .yes :=
  review_iff check_96f5d98f296a_15 e
example : tests check_96f5d98f296a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第十八条（节选）　开展游泳、滑雪、攀岩、潜水等高危险性体育项目和登山、越野、穿越、超长距离跑等专业性强、技术性高、危险性大的体育赛事活动，组织者和承办者应当履行安全管理职责，配备具有相应资格的指导人员和救助人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_754ec10b081f_18 : Rule :=
  ⟨"开展游泳、滑雪、攀岩、潜水等高危险性体育项目和登山、越野、穿越、超长距离跑等专业性强、技术性高、危险性大的体育赛事活动，组织者和承办者", "本分句依上下文确定的适用主体", "", "履行安全管理职责，配备具有相应资格的指导人员和救助人员", .duty⟩
theorem rule_754ec10b081f_18 (e : Evidence) :
    review check_754ec10b081f_18 e = outcome check_754ec10b081f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_754ec10b081f_18.context = .yes ∧ e.party check_754ec10b081f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_754ec10b081f_18.action = .yes ∧ qualification check_754ec10b081f_18 e = .yes :=
  review_iff check_754ec10b081f_18 e
example : tests check_754ec10b081f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第四十七条（节选）　各级各类未成年人、老年人、残疾人体育社会组织，应当结合人群特点和需求开展全民健身活动，举办、承接特殊群体体育赛事。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_754ec10b081f_47 : Rule :=
  ⟨"各级各类未成年人、老年人、残疾人体育社会组织，", "本分句依上下文确定的适用主体", "", "结合人群特点和需求开展全民健身活动，举办、承接特殊群体体育赛事", .duty⟩
theorem rule_754ec10b081f_47 (e : Evidence) :
    review check_754ec10b081f_47 e = outcome check_754ec10b081f_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_754ec10b081f_47.context = .yes ∧ e.party check_754ec10b081f_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_754ec10b081f_47.action = .yes ∧ qualification check_754ec10b081f_47 e = .yes :=
  review_iff check_754ec10b081f_47 e
example : tests check_754ec10b081f_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第四条（节选）　公共文化服务应当坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4856bd18d1e6_4 : Rule :=
  ⟨"公共文化服务", "公共文化服务", "", "坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领", .duty⟩
theorem rule_4856bd18d1e6_4 (e : Evidence) :
    review check_4856bd18d1e6_4 e = outcome check_4856bd18d1e6_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4856bd18d1e6_4.context = .yes ∧ e.party check_4856bd18d1e6_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4856bd18d1e6_4.action = .yes ∧ qualification check_4856bd18d1e6_4 e = .yes :=
  review_iff check_4856bd18d1e6_4 e
example : tests check_4856bd18d1e6_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第七十条（节选）　老年人患病住院治疗期间或者其中夫妻一方去世的，子女所在单位应当支持其护理照料老年人，给予适当陪护时间。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2b3d4085241_70 : Rule :=
  ⟨"老年人患病住院治疗期间或者其中夫妻一方去世的", "子女所在单位", "", "支持其护理照料老年人，给予适当陪护时间", .duty⟩
theorem rule_a2b3d4085241_70 (e : Evidence) :
    review check_a2b3d4085241_70 e = outcome check_a2b3d4085241_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2b3d4085241_70.context = .yes ∧ e.party check_a2b3d4085241_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2b3d4085241_70.action = .yes ∧ qualification check_a2b3d4085241_70 e = .yes :=
  review_iff check_a2b3d4085241_70 e
example : tests check_a2b3d4085241_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第十九条（节选）　出租汽车经营权有偿出让所得，全额上缴本级财政，纳入财政预算管理，专项用于出租汽车行业发展、管理和城市交通基础设施建设，不得挪作他用。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_10a1aa0ae19d_19 : Rule :=
  ⟨"出租汽车经营权有偿出让所得，全额上缴本级财政，纳入财政预算管理，专项用于出租汽车行业发展、管理和城市交通基础设施建设，", "本分句依上下文确定的适用主体", "", "挪作他用", .ban⟩
theorem rule_10a1aa0ae19d_19 (e : Evidence) :
    review check_10a1aa0ae19d_19 e = outcome check_10a1aa0ae19d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_10a1aa0ae19d_19.context = .yes ∧ e.party check_10a1aa0ae19d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10a1aa0ae19d_19.action = .yes ∧ qualification check_10a1aa0ae19d_19 e = .yes :=
  review_iff check_10a1aa0ae19d_19 e
example : tests check_10a1aa0ae19d_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第六条（节选）　医疗机构及其医务人员在诊疗活动中应当以患者为中心，加强人文关怀，严格遵守医疗卫生法律、法规、规章和诊疗相关规范、常规，恪守职业道德。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de60116f8dbe_6 : Rule :=
  ⟨"医疗机构及其医务人员在诊疗活动中", "本分句依上下文确定的适用主体", "", "以患者为中心，加强人文关怀，严格遵守医疗卫生法律、法规、规章和诊疗相关规范、常规，恪守职业道德", .duty⟩
theorem rule_de60116f8dbe_6 (e : Evidence) :
    review check_de60116f8dbe_6 e = outcome check_de60116f8dbe_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_de60116f8dbe_6.context = .yes ∧ e.party check_de60116f8dbe_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de60116f8dbe_6.action = .yes ∧ qualification check_de60116f8dbe_6 e = .yes :=
  review_iff check_de60116f8dbe_6 e
example : tests check_de60116f8dbe_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第十六条（节选）　医疗纠纷人民调解委员会及其人民调解员应当平等对待医患双方当事人，尊重当事人意思表达的权利，充分听取当事人的陈述，在了解纠纷事实经过和调查核实的基础上，适时向医患双方当事人提出解决纠纷的建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de60116f8dbe_16 : Rule :=
  ⟨"医疗纠纷人民调解委员会及其人民调解员", "本分句依上下文确定的适用主体", "", "平等对待医患双方当事人，尊重当事人意思表达的权利，充分听取当事人的陈述，在了解纠纷事实经过和调查核实的基础上，适时向医患双方当事人提出解决纠纷的建议", .duty⟩
theorem rule_de60116f8dbe_16 (e : Evidence) :
    review check_de60116f8dbe_16 e = outcome check_de60116f8dbe_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_de60116f8dbe_16.context = .yes ∧ e.party check_de60116f8dbe_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de60116f8dbe_16.action = .yes ∧ qualification check_de60116f8dbe_16 e = .yes :=
  review_iff check_de60116f8dbe_16 e
example : tests check_de60116f8dbe_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第十九条（节选）　在人民调解过程中，医疗机构参加医疗责任保险的，应当通知承保机构列席。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de60116f8dbe_19 : Rule :=
  ⟨"在人民调解过程中，医疗机构参加医疗责任保险的，", "本分句依上下文确定的适用主体", "", "通知承保机构列席", .duty⟩
theorem rule_de60116f8dbe_19 (e : Evidence) :
    review check_de60116f8dbe_19 e = outcome check_de60116f8dbe_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_de60116f8dbe_19.context = .yes ∧ e.party check_de60116f8dbe_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de60116f8dbe_19.action = .yes ∧ qualification check_de60116f8dbe_19 e = .yes :=
  review_iff check_de60116f8dbe_19 e
example : tests check_de60116f8dbe_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第二十一条（节选）　卫生健康主管部门在处理医疗纠纷时，发现医疗机构及其医务人员存在违法行为的，应当依法及时处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de60116f8dbe_21 : Rule :=
  ⟨"卫生健康主管部门在处理医疗纠纷时，发现医疗机构及其医务人员存在违法行为的，", "本分句依上下文确定的适用主体", "", "依法及时处理", .duty⟩
theorem rule_de60116f8dbe_21 (e : Evidence) :
    review check_de60116f8dbe_21 e = outcome check_de60116f8dbe_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_de60116f8dbe_21.context = .yes ∧ e.party check_de60116f8dbe_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de60116f8dbe_21.action = .yes ∧ qualification check_de60116f8dbe_21 e = .yes :=
  review_iff check_de60116f8dbe_21 e
example : tests check_de60116f8dbe_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第四十二条（节选）　县级人民政府对实行特殊保护的古树名木，应当建立由古树名木主管部门、专家、日常养护责任人组成的专门保护队伍，组织开展日常保护养护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b81869629ec6_42 : Rule :=
  ⟨"县级人民政府对实行特殊保护的古树名木，", "本分句依上下文确定的适用主体", "", "建立由古树名木主管部门、专家、日常养护责任人组成的专门保护队伍，组织开展日常保护养护", .duty⟩
theorem rule_b81869629ec6_42 (e : Evidence) :
    review check_b81869629ec6_42 e = outcome check_b81869629ec6_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b81869629ec6_42.context = .yes ∧ e.party check_b81869629ec6_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b81869629ec6_42.action = .yes ∧ qualification check_b81869629ec6_42 e = .yes :=
  review_iff check_b81869629ec6_42 e
example : tests check_b81869629ec6_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第二十二条（节选）　各级人民政府应当采取有效措施，对农业生产过程中产生的农用残膜、废弃农药、化肥及农药包装物等低价值可回收物进行资源化利用或者无害化处置，减少对土壤的污染损害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f3bf14badb0_22 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "采取有效措施，对农业生产过程中产生的农用残膜、废弃农药、化肥及农药包装物等低价值可回收物进行资源化利用或者无害化处置，减少对土壤的污染损害", .duty⟩
theorem rule_6f3bf14badb0_22 (e : Evidence) :
    review check_6f3bf14badb0_22 e = outcome check_6f3bf14badb0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3bf14badb0_22.context = .yes ∧ e.party check_6f3bf14badb0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3bf14badb0_22.action = .yes ∧ qualification check_6f3bf14badb0_22 e = .yes :=
  review_iff check_6f3bf14badb0_22 e
example : tests check_6f3bf14badb0_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第三十条（节选）　危险废物的容器和包装物以及收集、贮存、运输、利用、处置危险废物的设施、场所，应当按照规定设置危险废物识别标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f3bf14badb0_30 : Rule :=
  ⟨"危险废物的容器和包装物以及收集、贮存、运输、利用、处置危险废物的设施、场所，", "本分句依上下文确定的适用主体", "", "按照规定设置危险废物识别标志", .duty⟩
theorem rule_6f3bf14badb0_30 (e : Evidence) :
    review check_6f3bf14badb0_30 e = outcome check_6f3bf14badb0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3bf14badb0_30.context = .yes ∧ e.party check_6f3bf14badb0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3bf14badb0_30.action = .yes ∧ qualification check_6f3bf14badb0_30 e = .yes :=
  review_iff check_6f3bf14badb0_30 e
example : tests check_6f3bf14badb0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第三十七条（节选）　县级以上生态环境主管部门应当制定本行政区域危险废物污染环境突发事件应急预案，储备应急物资，组织调查处理危险废物污染环境事件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f3bf14badb0_37 : Rule :=
  ⟨"县级以上生态环境主管部门", "县级以上生态环境主管部门", "", "制定本行政区域危险废物污染环境突发事件应急预案，储备应急物资，组织调查处理危险废物污染环境事件", .duty⟩
theorem rule_6f3bf14badb0_37 (e : Evidence) :
    review check_6f3bf14badb0_37 e = outcome check_6f3bf14badb0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3bf14badb0_37.context = .yes ∧ e.party check_6f3bf14badb0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3bf14badb0_37.action = .yes ∧ qualification check_6f3bf14badb0_37 e = .yes :=
  review_iff check_6f3bf14badb0_37 e
example : tests check_6f3bf14badb0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第三十九条（节选）　县级以上人民政府及其卫生健康、生态环境、畜牧兽医、民政等主管部门应当加强医疗废物管理，统筹协调建设医疗废物收集、贮存、运输、处置设施和信息交互系统，完善运行机制，实现全收集、全覆盖。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f3bf14badb0_39 : Rule :=
  ⟨"县级以上人民政府及其卫生健康、生态环境、畜牧兽医、民政等主管部门", "县级以上人民政府及其卫生健康、生态环境、畜牧兽医、民政等主管部门", "", "加强医疗废物管理，统筹协调建设医疗废物收集、贮存、运输、处置设施和信息交互系统，完善运行机制，实现全收集、全覆盖", .duty⟩
theorem rule_6f3bf14badb0_39 (e : Evidence) :
    review check_6f3bf14badb0_39 e = outcome check_6f3bf14badb0_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3bf14badb0_39.context = .yes ∧ e.party check_6f3bf14badb0_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3bf14badb0_39.action = .yes ∧ qualification check_6f3bf14badb0_39 e = .yes :=
  review_iff check_6f3bf14badb0_39 e
example : tests check_6f3bf14badb0_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第四十六条（节选）　机动车保养维修企业应当与取得许可证的单位签订利用或者处置协议，明确双方权利义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6f3bf14badb0_46 : Rule :=
  ⟨"机动车保养维修企业", "机动车保养维修企业", "", "与取得许可证的单位签订利用或者处置协议，明确双方权利义务", .duty⟩
theorem rule_6f3bf14badb0_46 (e : Evidence) :
    review check_6f3bf14badb0_46 e = outcome check_6f3bf14badb0_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3bf14badb0_46.context = .yes ∧ e.party check_6f3bf14badb0_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3bf14badb0_46.action = .yes ∧ qualification check_6f3bf14badb0_46 e = .yes :=
  review_iff check_6f3bf14badb0_46 e
example : tests check_6f3bf14badb0_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第二十二条（节选）　土地使用权转让、出租年限，不得超过土地使用权出让合同约定的使用年限内的剩余年限；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_550fe6edd2e0_22 : Rule :=
  ⟨"土地使用权转让、出租年限，", "本分句依上下文确定的适用主体", "", "超过土地使用权出让合同约定的使用年限内的剩余年限", .ban⟩
theorem rule_550fe6edd2e0_22 (e : Evidence) :
    review check_550fe6edd2e0_22 e = outcome check_550fe6edd2e0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_550fe6edd2e0_22.context = .yes ∧ e.party check_550fe6edd2e0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_550fe6edd2e0_22.action = .yes ∧ qualification check_550fe6edd2e0_22 e = .yes :=
  review_iff check_550fe6edd2e0_22 e
example : tests check_550fe6edd2e0_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第三十八条（节选）　报废各类钻井、矿井和取水井应当依法封井回填，保证封井回填质量，防止串层污染地下水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5cbe3c1717c0_38 : Rule :=
  ⟨"报废各类钻井、矿井和取水井", "本分句依上下文确定的适用主体", "依法", "封井回填，保证封井回填质量，防止串层污染地下水", .duty⟩
theorem rule_5cbe3c1717c0_38 (e : Evidence) :
    review check_5cbe3c1717c0_38 e = outcome check_5cbe3c1717c0_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_5cbe3c1717c0_38.context = .yes ∧ e.party check_5cbe3c1717c0_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5cbe3c1717c0_38.action = .yes ∧ qualification check_5cbe3c1717c0_38 e = .yes :=
  review_iff check_5cbe3c1717c0_38 e
example : tests check_5cbe3c1717c0_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第三条（节选）　地质灾害防治工作，应当坚持以人为本、预防为主，属地管理、分级负责，统筹规划、综合防治，公众参与、损害担责的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_370b732889c7_3 : Rule :=
  ⟨"地质灾害防治工作，", "本分句依上下文确定的适用主体", "", "坚持以人为本、预防为主，属地管理、分级负责，统筹规划、综合防治，公众参与、损害担责的原则", .duty⟩
theorem rule_370b732889c7_3 (e : Evidence) :
    review check_370b732889c7_3 e = outcome check_370b732889c7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_370b732889c7_3.context = .yes ∧ e.party check_370b732889c7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_370b732889c7_3.action = .yes ∧ qualification check_370b732889c7_3 e = .yes :=
  review_iff check_370b732889c7_3 e
example : tests check_370b732889c7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第二十三条（节选）　地质灾害的监测设施设备、警示标识受法律保护，任何单位和个人不得侵占、损毁、损坏或者擅自移动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_370b732889c7_23 : Rule :=
  ⟨"地质灾害的监测设施设备、警示标识受法律保护", "任何单位和个人", "", "侵占、损毁、损坏或者擅自移动", .ban⟩
theorem rule_370b732889c7_23 (e : Evidence) :
    review check_370b732889c7_23 e = outcome check_370b732889c7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_370b732889c7_23.context = .yes ∧ e.party check_370b732889c7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_370b732889c7_23.action = .yes ∧ qualification check_370b732889c7_23 e = .yes :=
  review_iff check_370b732889c7_23 e
example : tests check_370b732889c7_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第十一条（节选）　规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、环境保护、自然与历史文化遗产保护以及防灾减灾等，应当作为城市总体规划、镇总体规划的强制性内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec7ce2025d74_11 : Rule :=
  ⟨"规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、水源地和水系、基本农田和绿化用地、环境保护、自然与历史文化遗产保护以及防灾减灾等，", "本分句依上下文确定的适用主体", "", "作为城市总体规划、镇总体规划的强制性内容", .duty⟩
theorem rule_ec7ce2025d74_11 (e : Evidence) :
    review check_ec7ce2025d74_11 e = outcome check_ec7ce2025d74_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec7ce2025d74_11.context = .yes ∧ e.party check_ec7ce2025d74_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec7ce2025d74_11.action = .yes ∧ qualification check_ec7ce2025d74_11 e = .yes :=
  review_iff check_ec7ce2025d74_11 e
example : tests check_ec7ce2025d74_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第十条（节选）　城市公共空间的地面铺装、绿化、公共交通设施、公共服务设施、公共标识、户外广告等应当合理设置，体现城市的地方风貌和文化特色。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36bb073df22f_10 : Rule :=
  ⟨"城市公共空间的地面铺装、绿化、公共交通设施、公共服务设施、公共标识、户外广告等", "本分句依上下文确定的适用主体", "", "合理设置，体现城市的地方风貌和文化特色", .duty⟩
theorem rule_36bb073df22f_10 (e : Evidence) :
    review check_36bb073df22f_10 e = outcome check_36bb073df22f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_36bb073df22f_10.context = .yes ∧ e.party check_36bb073df22f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36bb073df22f_10.action = .yes ∧ qualification check_36bb073df22f_10 e = .yes :=
  review_iff check_36bb073df22f_10 e
example : tests check_36bb073df22f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第二十七条（节选）　地下管线工程的勘察、测绘、设计、施工和监理单位，应当具有相应的资质等级。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9243aba48f93_27 : Rule :=
  ⟨"地下管线工程的勘察、测绘、设计、施工和监理单位，", "本分句依上下文确定的适用主体", "", "具有相应的资质等级", .duty⟩
theorem rule_9243aba48f93_27 (e : Evidence) :
    review check_9243aba48f93_27 e = outcome check_9243aba48f93_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9243aba48f93_27.context = .yes ∧ e.party check_9243aba48f93_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9243aba48f93_27.action = .yes ∧ qualification check_9243aba48f93_27 e = .yes :=
  review_iff check_9243aba48f93_27 e
example : tests check_9243aba48f93_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第四十一条（节选）　地下管线发生故障需要紧急抢修的，地下管线产权、管理单位可以先行破路抢修，并同时通知住房城乡建设主管部门、公安机关交通管理部门，在二十四小时内按照规定补办批准手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9243aba48f93_41 : Rule :=
  ⟨"地下管线发生故障需要紧急抢修的", "地下管线产权、管理单位", "", "先行破路抢修，并同时通知住房城乡建设主管部门、公安机关交通管理部门，在二十四小时内按照规定补办批准手续", .choice⟩
theorem rule_9243aba48f93_41 (e : Evidence) :
    review check_9243aba48f93_41 e = outcome check_9243aba48f93_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_9243aba48f93_41.context = .yes ∧ e.party check_9243aba48f93_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9243aba48f93_41.action = .yes ∧ qualification check_9243aba48f93_41 e = .yes :=
  review_iff check_9243aba48f93_41 e
example : tests check_9243aba48f93_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第五十条（节选）　城市城建档案管理机构在地下管线工程竣工档案归档之日起一个月内，应当将其纳入城市地下管线建设管理信息系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9243aba48f93_50 : Rule :=
  ⟨"城市城建档案管理机构在地下管线工程竣工档案归档之日起一个月内，", "本分句依上下文确定的适用主体", "", "将其纳入城市地下管线建设管理信息系统", .duty⟩
theorem rule_9243aba48f93_50 (e : Evidence) :
    review check_9243aba48f93_50 e = outcome check_9243aba48f93_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_9243aba48f93_50.context = .yes ∧ e.party check_9243aba48f93_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9243aba48f93_50.action = .yes ∧ qualification check_9243aba48f93_50 e = .yes :=
  review_iff check_9243aba48f93_50 e
example : tests check_9243aba48f93_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第二十条（节选）　城市道路的地下各类管线发生故障需要紧急抢修的，可以先行破土抢修，同时通知市政公用设施主管部门和公安交通管理部门，并在二十四小时内按照规定补办手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_791e915abcf8_20 : Rule :=
  ⟨"城市道路的地下各类管线发生故障需要紧急抢修的，", "本分句依上下文确定的适用主体", "", "先行破土抢修，同时通知市政公用设施主管部门和公安交通管理部门，并在二十四小时内按照规定补办手续", .choice⟩
theorem rule_791e915abcf8_20 (e : Evidence) :
    review check_791e915abcf8_20 e = outcome check_791e915abcf8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_791e915abcf8_20.context = .yes ∧ e.party check_791e915abcf8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_791e915abcf8_20.action = .yes ∧ qualification check_791e915abcf8_20 e = .yes :=
  review_iff check_791e915abcf8_20 e
example : tests check_791e915abcf8_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当建立健全大数据人才队伍建设长效机制，制定人才培养和引进计划，对符合条件的人才，按照规定给予奖励，并在落户、住房、子女教育、社会保障等方面提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81c10b79a073_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "建立健全大数据人才队伍建设长效机制，制定人才培养和引进计划，对符合条件的人才，按照规定给予奖励，并在落户、住房、子女教育、社会保障等方面提供便利", .duty⟩
theorem rule_81c10b79a073_8 (e : Evidence) :
    review check_81c10b79a073_8 e = outcome check_81c10b79a073_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c10b79a073_8.context = .yes ∧ e.party check_81c10b79a073_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c10b79a073_8.action = .yes ∧ qualification check_81c10b79a073_8 e = .yes :=
  review_iff check_81c10b79a073_8 e
example : tests check_81c10b79a073_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第三十七条（节选）　市场主体不得根据交易相对人的偏好、交易习惯等特征，利用数据分析对交易条件相同的交易相对人实施不合理的差别待遇等违法行为。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81c10b79a073_37 : Rule :=
  ⟨"市场主体", "市场主体", "", "根据交易相对人的偏好、交易习惯等特征，利用数据分析对交易条件相同的交易相对人实施不合理的差别待遇等违法行为", .ban⟩
theorem rule_81c10b79a073_37 (e : Evidence) :
    review check_81c10b79a073_37 e = outcome check_81c10b79a073_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c10b79a073_37.context = .yes ∧ e.party check_81c10b79a073_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c10b79a073_37.action = .yes ∧ qualification check_81c10b79a073_37 e = .yes :=
  review_iff check_81c10b79a073_37 e
example : tests check_81c10b79a073_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第二十一条（节选）　生产经营单位委托其他有专业资质的单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议，明确各自的安全生产职责，并对受托方安全生产工作统一协调管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a97f9804cb12_21 : Rule :=
  ⟨"生产经营单位委托其他有专业资质的单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受托方签订安全生产管理协议，明确各自的安全生产职责，并对受托方安全生产工作统一协调管理", .duty⟩
theorem rule_a97f9804cb12_21 (e : Evidence) :
    review check_a97f9804cb12_21 e = outcome check_a97f9804cb12_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97f9804cb12_21.context = .yes ∧ e.party check_a97f9804cb12_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97f9804cb12_21.action = .yes ∧ qualification check_a97f9804cb12_21 e = .yes :=
  review_iff check_a97f9804cb12_21 e
example : tests check_a97f9804cb12_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第二十二条（节选）　高压输电线、油气输送管道、重大危险源的安全距离内，不得新建、改建、扩建建筑物和构筑物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a97f9804cb12_22 : Rule :=
  ⟨"高压输电线、油气输送管道、重大危险源的安全距离内，", "本分句依上下文确定的适用主体", "", "新建、改建、扩建建筑物和构筑物", .ban⟩
theorem rule_a97f9804cb12_22 (e : Evidence) :
    review check_a97f9804cb12_22 e = outcome check_a97f9804cb12_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97f9804cb12_22.context = .yes ∧ e.party check_a97f9804cb12_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97f9804cb12_22.action = .yes ∧ qualification check_a97f9804cb12_22 e = .yes :=
  review_iff check_a97f9804cb12_22 e
example : tests check_a97f9804cb12_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第三十二条（节选）　农业农村行政主管部门接到报告后，应当及时派执法人员到现场，监督货主按照国家有关规定处理，处理费用由货主承担。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea4629deffd2_32 : Rule :=
  ⟨"农业农村行政主管部门接到报告后，", "本分句依上下文确定的适用主体", "及时", "派执法人员到现场，监督货主按照国家有关规定处理，处理费用由货主承担", .duty⟩
theorem rule_ea4629deffd2_32 (e : Evidence) :
    review check_ea4629deffd2_32 e = outcome check_ea4629deffd2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea4629deffd2_32.context = .yes ∧ e.party check_ea4629deffd2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea4629deffd2_32.action = .yes ∧ qualification check_ea4629deffd2_32 e = .yes :=
  review_iff check_ea4629deffd2_32 e
example : tests check_ea4629deffd2_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第三十八条（节选）　从事动物诊疗活动的机构，应当取得县级以上农业农村行政主管部门颁发的动物诊疗许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea4629deffd2_38 : Rule :=
  ⟨"从事动物诊疗活动的机构，", "本分句依上下文确定的适用主体", "", "取得县级以上农业农村行政主管部门颁发的动物诊疗许可证", .duty⟩
theorem rule_ea4629deffd2_38 (e : Evidence) :
    review check_ea4629deffd2_38 e = outcome check_ea4629deffd2_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea4629deffd2_38.context = .yes ∧ e.party check_ea4629deffd2_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea4629deffd2_38.action = .yes ∧ qualification check_ea4629deffd2_38 e = .yes :=
  review_iff check_ea4629deffd2_38 e
example : tests check_ea4629deffd2_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第二十三条（节选）　公安机关应当将告诫书及有关信息录入执法办案信息系统，存档备查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9820746e7b81_23 : Rule :=
  ⟨"公安机关", "公安机关", "", "将告诫书及有关信息录入执法办案信息系统，存档备查", .duty⟩
theorem rule_9820746e7b81_23 (e : Evidence) :
    review check_9820746e7b81_23 e = outcome check_9820746e7b81_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9820746e7b81_23.context = .yes ∧ e.party check_9820746e7b81_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9820746e7b81_23.action = .yes ∧ qualification check_9820746e7b81_23 e = .yes :=
  review_iff check_9820746e7b81_23 e
example : tests check_9820746e7b81_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第三条（节选）　常务委员会行使监督职权，应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_221747cf4789_3 : Rule :=
  ⟨"常务委员会行使监督职权，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使", .duty⟩
theorem rule_221747cf4789_3 (e : Evidence) :
    review check_221747cf4789_3 e = outcome check_221747cf4789_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_221747cf4789_3.context = .yes ∧ e.party check_221747cf4789_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_221747cf4789_3.action = .yes ∧ qualification check_221747cf4789_3 e = .yes :=
  review_iff check_221747cf4789_3 e
example : tests check_221747cf4789_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第十七条（节选）　非农业建设占用耕地，应当严格落实先补后占、占一补一、占优补优和占水田补水田，实行耕地数量、质量和生态一体保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1882bff3fd14_17 : Rule :=
  ⟨"非农业建设占用耕地，", "本分句依上下文确定的适用主体", "", "严格落实先补后占、占一补一、占优补优和占水田补水田，实行耕地数量、质量和生态一体保护", .duty⟩
theorem rule_1882bff3fd14_17 (e : Evidence) :
    review check_1882bff3fd14_17 e = outcome check_1882bff3fd14_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1882bff3fd14_17.context = .yes ∧ e.party check_1882bff3fd14_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1882bff3fd14_17.action = .yes ∧ qualification check_1882bff3fd14_17 e = .yes :=
  review_iff check_1882bff3fd14_17 e
example : tests check_1882bff3fd14_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第六条（节选）　多民族居住地区，居民委员会中应当有人数较少的民族的成员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d59d7ef1b29_6 : Rule :=
  ⟨"多民族居住地区，居民委员会中", "本分句依上下文确定的适用主体", "", "有人数较少的民族的成员", .duty⟩
theorem rule_2d59d7ef1b29_6 (e : Evidence) :
    review check_2d59d7ef1b29_6 e = outcome check_2d59d7ef1b29_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d59d7ef1b29_6.context = .yes ∧ e.party check_2d59d7ef1b29_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d59d7ef1b29_6.action = .yes ∧ qualification check_2d59d7ef1b29_6 e = .yes :=
  review_iff check_2d59d7ef1b29_6 e
example : tests check_2d59d7ef1b29_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第二十四条（节选）　市、市辖区人民政府有关部门，需要居民委员会或者它的下属委员会协助进行的工作，必须经市、市辖区的人民政府或者它的派出机关同意并统一安排。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d59d7ef1b29_24 : Rule :=
  ⟨"市、市辖区人民政府有关部门，需要居民委员会或者它的下属委员会协助进行的工作，", "本分句依上下文确定的适用主体", "", "经市、市辖区的人民政府或者它的派出机关同意并统一安排", .duty⟩
theorem rule_2d59d7ef1b29_24 (e : Evidence) :
    review check_2d59d7ef1b29_24 e = outcome check_2d59d7ef1b29_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d59d7ef1b29_24.context = .yes ∧ e.party check_2d59d7ef1b29_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d59d7ef1b29_24.action = .yes ∧ qualification check_2d59d7ef1b29_24 e = .yes :=
  review_iff check_2d59d7ef1b29_24 e
example : tests check_2d59d7ef1b29_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第四十一条（节选）　妇女因生命权、身体权、健康权、人身自由受到侵害或者因疾病、生育、灾害等处于危难情形的，公安、民政等部门、妇女联合会、医疗机构等组织和负有法定救助义务的个人应当及时施救，依法提供临时庇护或者其他必要的救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_14f4b20b85f3_41 : Rule :=
  ⟨"妇女因生命权、身体权、健康权、人身自由受到侵害或者因疾病、生育、灾害等处于危难情形的", "公安、民政等部门、妇女联合会、医疗机构等组织和负有法定救助义务的个人", "及时", "施救，依法提供临时庇护或者其他必要的救助", .duty⟩
theorem rule_14f4b20b85f3_41 (e : Evidence) :
    review check_14f4b20b85f3_41 e = outcome check_14f4b20b85f3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f4b20b85f3_41.context = .yes ∧ e.party check_14f4b20b85f3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f4b20b85f3_41.action = .yes ∧ qualification check_14f4b20b85f3_41 e = .yes :=
  review_iff check_14f4b20b85f3_41 e
example : tests check_14f4b20b85f3_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第三十二条（节选）　公安机关、人民检察院、人民法院作出责令接受家庭教育指导决定的，可以会同教育行政部门、妇女联合会和其他有关单位对未成年人的父母或者其他监护人组织开展家庭教育指导，督促其履行家庭教育责任并进行跟踪回访。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_46d9e6c60d7d_32 : Rule :=
  ⟨"公安机关、人民检察院、人民法院作出责令接受家庭教育指导决定的，", "本分句依上下文确定的适用主体", "", "会同教育行政部门、妇女联合会和其他有关单位对未成年人的父母或者其他监护人组织开展家庭教育指导，督促其履行家庭教育责任并进行跟踪回访", .choice⟩
theorem rule_46d9e6c60d7d_32 (e : Evidence) :
    review check_46d9e6c60d7d_32 e = outcome check_46d9e6c60d7d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_46d9e6c60d7d_32.context = .yes ∧ e.party check_46d9e6c60d7d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46d9e6c60d7d_32.action = .yes ∧ qualification check_46d9e6c60d7d_32 e = .yes :=
  review_iff check_46d9e6c60d7d_32 e
example : tests check_46d9e6c60d7d_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第十条（节选）　归侨、侨眷依法投资开发荒山、荒地、滩涂，或者从事农业、林业、畜牧业以及具有区域特色的果业、绿色产业等，其合法权益受法律保护，当地人民政府应当给予支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00cac4a9806e_10 : Rule :=
  ⟨"归侨、侨眷依法投资开发荒山、荒地、滩涂，或者从事农业、林业、畜牧业以及具有区域特色的果业、绿色产业等，其合法权益受法律保护", "当地人民政府", "", "给予支持", .duty⟩
theorem rule_00cac4a9806e_10 (e : Evidence) :
    review check_00cac4a9806e_10 e = outcome check_00cac4a9806e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_00cac4a9806e_10.context = .yes ∧ e.party check_00cac4a9806e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00cac4a9806e_10.action = .yes ∧ qualification check_00cac4a9806e_10 e = .yes :=
  review_iff check_00cac4a9806e_10 e
example : tests check_00cac4a9806e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第七条（节选）　非师范高等学校和中等专业学校的毕业生，取得中等及中等以下学校教师资格，应当接受教育学、心理学和教学法等基本教育理论的培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0bc554e1d1d_7 : Rule :=
  ⟨"非师范高等学校和中等专业学校的毕业生，取得中等及中等以下学校教师资格，", "本分句依上下文确定的适用主体", "", "接受教育学、心理学和教学法等基本教育理论的培训", .duty⟩
theorem rule_e0bc554e1d1d_7 (e : Evidence) :
    review check_e0bc554e1d1d_7 e = outcome check_e0bc554e1d1d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0bc554e1d1d_7.context = .yes ∧ e.party check_e0bc554e1d1d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0bc554e1d1d_7.action = .yes ∧ qualification check_e0bc554e1d1d_7 e = .yes :=
  review_iff check_e0bc554e1d1d_7 e
example : tests check_e0bc554e1d1d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第三十四条（节选）　各级人民政府和司法机关对侮辱、殴打和其他侵犯教师合法权益的行为，应当依照有关法律、法规的规定及时处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0bc554e1d1d_34 : Rule :=
  ⟨"各级人民政府和司法机关对侮辱、殴打和其他侵犯教师合法权益的行为，", "本分句依上下文确定的适用主体", "", "依照有关法律、法规的规定及时处理", .duty⟩
theorem rule_e0bc554e1d1d_34 (e : Evidence) :
    review check_e0bc554e1d1d_34 e = outcome check_e0bc554e1d1d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0bc554e1d1d_34.context = .yes ∧ e.party check_e0bc554e1d1d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0bc554e1d1d_34.action = .yes ∧ qualification check_e0bc554e1d1d_34 e = .yes :=
  review_iff check_e0bc554e1d1d_34 e
example : tests check_e0bc554e1d1d_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第二十八条（节选）　有关部门接到涉及未成年人的报告，应当依法及时受理、处置，并以适当方式将处理结果告知相关单位和人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22c5cd8c48b6_28 : Rule :=
  ⟨"有关部门接到涉及未成年人的报告，", "本分句依上下文确定的适用主体", "依法及时", "受理、处置，并以适当方式将处理结果告知相关单位和人员", .duty⟩
theorem rule_22c5cd8c48b6_28 (e : Evidence) :
    review check_22c5cd8c48b6_28 e = outcome check_22c5cd8c48b6_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c5cd8c48b6_28.context = .yes ∧ e.party check_22c5cd8c48b6_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c5cd8c48b6_28.action = .yes ∧ qualification check_22c5cd8c48b6_28 e = .yes :=
  review_iff check_22c5cd8c48b6_28 e
example : tests check_22c5cd8c48b6_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第五十三条（节选）　对需要法律援助或者司法救助的未成年人，法律援助机构或者公安机关、人民检察院、人民法院和司法行政部门应当给予帮助，依法为其提供法律援助或者司法救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22c5cd8c48b6_53 : Rule :=
  ⟨"对需要法律援助或者司法救助的未成年人", "法律援助机构或者公安机关、人民检察院、人民法院和司法行政部门", "", "给予帮助，依法为其提供法律援助或者司法救助", .duty⟩
theorem rule_22c5cd8c48b6_53 (e : Evidence) :
    review check_22c5cd8c48b6_53 e = outcome check_22c5cd8c48b6_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c5cd8c48b6_53.context = .yes ∧ e.party check_22c5cd8c48b6_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c5cd8c48b6_53.action = .yes ∧ qualification check_22c5cd8c48b6_53 e = .yes :=
  review_iff check_22c5cd8c48b6_53 e
example : tests check_22c5cd8c48b6_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第五十七条（节选）　对被拘留、逮捕以及在未成年犯管教所执行刑罚的未成年人，没有完成义务教育的，公安机关、人民检察院、人民法院、司法行政部门应当与教育部门以及学校等教育机构相互配合，为未成年犯接受义务教育提供必要的条件，保证其继续接受义务教育，并有针对性地开展心理健康辅导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22c5cd8c48b6_57 : Rule :=
  ⟨"对被拘留、逮捕以及在未成年犯管教所执行刑罚的未成年人，没有完成义务教育的", "公安机关、人民检察院、人民法院、司法行政部门", "", "与教育部门以及学校等教育机构相互配合，为未成年犯接受义务教育提供必要的条件，保证其继续接受义务教育，并有针对性地开展心理健康辅导", .duty⟩
theorem rule_22c5cd8c48b6_57 (e : Evidence) :
    review check_22c5cd8c48b6_57 e = outcome check_22c5cd8c48b6_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c5cd8c48b6_57.context = .yes ∧ e.party check_22c5cd8c48b6_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c5cd8c48b6_57.action = .yes ∧ qualification check_22c5cd8c48b6_57 e = .yes :=
  review_iff check_22c5cd8c48b6_57 e
example : tests check_22c5cd8c48b6_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第五十九条（节选）　县级以上人民政府应当将符合条件的未成年人保护和服务事项纳入政府购买服务指导性目录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22c5cd8c48b6_59 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将符合条件的未成年人保护和服务事项纳入政府购买服务指导性目录", .duty⟩
theorem rule_22c5cd8c48b6_59 (e : Evidence) :
    review check_22c5cd8c48b6_59 e = outcome check_22c5cd8c48b6_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c5cd8c48b6_59.context = .yes ∧ e.party check_22c5cd8c48b6_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c5cd8c48b6_59.action = .yes ∧ qualification check_22c5cd8c48b6_59 e = .yes :=
  review_iff check_22c5cd8c48b6_59 e
example : tests check_22c5cd8c48b6_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第十五条（节选）　医学院校和其他有关院校应当有计划地开设康复课程，设置相关专业，培养各类康复专业人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed25dc007e5_15 : Rule :=
  ⟨"医学院校和其他有关院校", "本分句依上下文确定的适用主体", "", "有计划地开设康复课程，设置相关专业，培养各类康复专业人才", .duty⟩
theorem rule_bed25dc007e5_15 (e : Evidence) :
    review check_bed25dc007e5_15 e = outcome check_bed25dc007e5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed25dc007e5_15.context = .yes ∧ e.party check_bed25dc007e5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed25dc007e5_15.action = .yes ∧ qualification check_bed25dc007e5_15 e = .yes :=
  review_iff check_bed25dc007e5_15 e
example : tests check_bed25dc007e5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第十七条（节选）　县级以上人民政府应当对贫困残疾人实施医疗康复救助，对贫困残疾人康复治疗和康复训练给予补助；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bed25dc007e5_17 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "对贫困残疾人实施医疗康复救助，对贫困残疾人康复治疗和康复训练给予补助", .duty⟩
theorem rule_bed25dc007e5_17 (e : Evidence) :
    review check_bed25dc007e5_17 e = outcome check_bed25dc007e5_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed25dc007e5_17.context = .yes ∧ e.party check_bed25dc007e5_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed25dc007e5_17.action = .yes ∧ qualification check_bed25dc007e5_17 e = .yes :=
  review_iff check_bed25dc007e5_17 e
example : tests check_bed25dc007e5_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第八条（节选）　婚前医学检查的项目，按照国务院卫生健康主管部门的规定执行，不得擅自增加婚前医学检查项目。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9bcc500c60e1_8 : Rule :=
  ⟨"婚前医学检查的项目，按照国务院卫生健康主管部门的规定执行，", "本分句依上下文确定的适用主体", "擅自", "增加婚前医学检查项目", .ban⟩
theorem rule_9bcc500c60e1_8 (e : Evidence) :
    review check_9bcc500c60e1_8 e = outcome check_9bcc500c60e1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bcc500c60e1_8.context = .yes ∧ e.party check_9bcc500c60e1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bcc500c60e1_8.action = .yes ∧ qualification check_9bcc500c60e1_8 e = .yes :=
  review_iff check_9bcc500c60e1_8 e
example : tests check_9bcc500c60e1_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第三十四条（节选）　从事婚前医学检查、结扎手术、终止妊娠手术和助产技术服务的人员，必须经县级卫生健康主管部门考核，取得母婴保健技术考核合格证或者在《医师执业证书》上加注母婴保健技术考核合格及技术类别。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9bcc500c60e1_34 : Rule :=
  ⟨"从事婚前医学检查、结扎手术、终止妊娠手术和助产技术服务的人员，", "本分句依上下文确定的适用主体", "", "经县级卫生健康主管部门考核，取得母婴保健技术考核合格证或者在《医师执业证书》上加注母婴保健技术考核合格及技术类别", .duty⟩
theorem rule_9bcc500c60e1_34 (e : Evidence) :
    review check_9bcc500c60e1_34 e = outcome check_9bcc500c60e1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9bcc500c60e1_34.context = .yes ∧ e.party check_9bcc500c60e1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9bcc500c60e1_34.action = .yes ∧ qualification check_9bcc500c60e1_34 e = .yes :=
  review_iff check_9bcc500c60e1_34 e
example : tests check_9bcc500c60e1_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第二十九条（节选）　省人民政府及有关部门应当健全面向产业需求的技术创新和应用研究攻关机制，支持民营经济组织与各类企业、高等学校、科研院所、职业学校、科研服务机构等建立创新联合体、新型研发机构，推进产学研深度融合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5824505e4a11_29 : Rule :=
  ⟨"省人民政府及有关部门", "省人民政府及有关部门", "", "健全面向产业需求的技术创新和应用研究攻关机制，支持民营经济组织与各类企业、高等学校、科研院所、职业学校、科研服务机构等建立创新联合体、新型研发机构，推进产学研深度融合", .duty⟩
theorem rule_5824505e4a11_29 (e : Evidence) :
    review check_5824505e4a11_29 e = outcome check_5824505e4a11_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5824505e4a11_29.context = .yes ∧ e.party check_5824505e4a11_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5824505e4a11_29.action = .yes ∧ qualification check_5824505e4a11_29 e = .yes :=
  review_iff check_5824505e4a11_29 e
example : tests check_5824505e4a11_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第二十六条（节选）　医疗机构在给患者输血前，应当征得患者或者其家属、亲友的同意，并向患者、家属及其亲友告知输血用途和可能发生的输血反应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab29e1352fde_26 : Rule :=
  ⟨"医疗机构在给患者输血前，", "本分句依上下文确定的适用主体", "", "征得患者或者其家属、亲友的同意，并向患者、家属及其亲友告知输血用途和可能发生的输血反应", .duty⟩
theorem rule_ab29e1352fde_26 (e : Evidence) :
    review check_ab29e1352fde_26 e = outcome check_ab29e1352fde_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab29e1352fde_26.context = .yes ∧ e.party check_ab29e1352fde_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab29e1352fde_26.action = .yes ∧ qualification check_ab29e1352fde_26 e = .yes :=
  review_iff check_ab29e1352fde_26 e
example : tests check_ab29e1352fde_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第二十七条（节选）　二级以上医院或者相当的医疗机构可以开展患者自身输血业务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab29e1352fde_27 : Rule :=
  ⟨"二级以上医院或者相当的医疗机构", "二级以上医院或者相当的医疗机构", "", "开展患者自身输血业务", .choice⟩
theorem rule_ab29e1352fde_27 (e : Evidence) :
    review check_ab29e1352fde_27 e = outcome check_ab29e1352fde_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab29e1352fde_27.context = .yes ∧ e.party check_ab29e1352fde_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab29e1352fde_27.action = .yes ∧ qualification check_ab29e1352fde_27 e = .yes :=
  review_iff check_ab29e1352fde_27 e
example : tests check_ab29e1352fde_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第二十九条（节选）　设区的市可以根据前两款的规定，制定具体的激励办法。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ab29e1352fde_29 : Rule :=
  ⟨"设区的市", "本分句依上下文确定的适用主体", "", "根据前两款的规定，制定具体的激励办法", .choice⟩
theorem rule_ab29e1352fde_29 (e : Evidence) :
    review check_ab29e1352fde_29 e = outcome check_ab29e1352fde_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab29e1352fde_29.context = .yes ∧ e.party check_ab29e1352fde_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab29e1352fde_29.action = .yes ∧ qualification check_ab29e1352fde_29 e = .yes :=
  review_iff check_ab29e1352fde_29 e
example : tests check_ab29e1352fde_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第二十条（节选）　对尚未列入国家规定管制的、具有成瘾性的物质，公安机关应当会同卫生健康、药品监督管理等部门组织专家进行风险评估；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22c99d627fbe_20 : Rule :=
  ⟨"对尚未列入国家规定管制的、具有成瘾性的物质", "公安机关", "", "会同卫生健康、药品监督管理等部门组织专家进行风险评估", .duty⟩
theorem rule_22c99d627fbe_20 (e : Evidence) :
    review check_22c99d627fbe_20 e = outcome check_22c99d627fbe_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c99d627fbe_20.context = .yes ∧ e.party check_22c99d627fbe_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c99d627fbe_20.action = .yes ∧ qualification check_22c99d627fbe_20 e = .yes :=
  review_iff check_22c99d627fbe_20 e
example : tests check_22c99d627fbe_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第二十九条（节选）　检查站点应当设置警示标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22c99d627fbe_29 : Rule :=
  ⟨"检查站点", "本分句依上下文确定的适用主体", "", "设置警示标识", .duty⟩
theorem rule_22c99d627fbe_29 (e : Evidence) :
    review check_22c99d627fbe_29 e = outcome check_22c99d627fbe_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c99d627fbe_29.context = .yes ∧ e.party check_22c99d627fbe_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c99d627fbe_29.action = .yes ∧ qualification check_22c99d627fbe_29 e = .yes :=
  review_iff check_22c99d627fbe_29 e
example : tests check_22c99d627fbe_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第十六条（节选）　对审定未通过的农作物品种和林木品种，申请人有异议的，可以向原审定委员会或者国家级审定委员会申请复审。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca61f025824a_16 : Rule :=
  ⟨"对审定未通过的农作物品种和林木品种，申请人有异议的，", "本分句依上下文确定的适用主体", "", "向原审定委员会或者国家级审定委员会申请复审", .choice⟩
theorem rule_ca61f025824a_16 (e : Evidence) :
    review check_ca61f025824a_16 e = outcome check_ca61f025824a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca61f025824a_16.context = .yes ∧ e.party check_ca61f025824a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca61f025824a_16.action = .yes ∧ qualification check_ca61f025824a_16 e = .yes :=
  review_iff check_ca61f025824a_16 e
example : tests check_ca61f025824a_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第二十八条（节选）　种子生产经营者销售的种子应当符合国家或者行业标准，附有标签和使用说明，并对标注内容的真实性和种子质量负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca61f025824a_28 : Rule :=
  ⟨"种子生产经营者销售的种子", "本分句依上下文确定的适用主体", "", "符合国家或者行业标准，附有标签和使用说明，并对标注内容的真实性和种子质量负责", .duty⟩
theorem rule_ca61f025824a_28 (e : Evidence) :
    review check_ca61f025824a_28 e = outcome check_ca61f025824a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca61f025824a_28.context = .yes ∧ e.party check_ca61f025824a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca61f025824a_28.action = .yes ∧ qualification check_ca61f025824a_28 e = .yes :=
  review_iff check_ca61f025824a_28 e
example : tests check_ca61f025824a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第六条（节选）　县级以上人民政府根据工作需要，可以设立突发事件专项应急指挥部，组织、协调、指挥相关类别突发事件应对工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8aee92e0b832_6 : Rule :=
  ⟨"县级以上人民政府根据工作需要，", "本分句依上下文确定的适用主体", "", "设立突发事件专项应急指挥部，组织、协调、指挥相关类别突发事件应对工作", .choice⟩
theorem rule_8aee92e0b832_6 (e : Evidence) :
    review check_8aee92e0b832_6 e = outcome check_8aee92e0b832_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aee92e0b832_6.context = .yes ∧ e.party check_8aee92e0b832_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aee92e0b832_6.action = .yes ∧ qualification check_8aee92e0b832_6 e = .yes :=
  review_iff check_8aee92e0b832_6 e
example : tests check_8aee92e0b832_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第十五条（节选）　〔本级人大监督〕县级以上人民政府做出应对突发事件的决定、命令，应当及时公布，并在三日内报本级人民代表大会常务委员会备案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8aee92e0b832_15 : Rule :=
  ⟨"〔本级人大监督〕县级以上人民政府做出应对突发事件的决定、命令，", "本分句依上下文确定的适用主体", "及时", "公布，并在三日内报本级人民代表大会常务委员会备案", .duty⟩
theorem rule_8aee92e0b832_15 (e : Evidence) :
    review check_8aee92e0b832_15 e = outcome check_8aee92e0b832_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8aee92e0b832_15.context = .yes ∧ e.party check_8aee92e0b832_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8aee92e0b832_15.action = .yes ∧ qualification check_8aee92e0b832_15 e = .yes :=
  review_iff check_8aee92e0b832_15 e
example : tests check_8aee92e0b832_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第五条（节选）　县级以上红十字会的日常经费应当列入本级财政预算；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16098ed68b90_5 : Rule :=
  ⟨"县级以上红十字会的日常经费", "本分句依上下文确定的适用主体", "", "列入本级财政预算", .duty⟩
theorem rule_16098ed68b90_5 (e : Evidence) :
    review check_16098ed68b90_5 e = outcome check_16098ed68b90_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_16098ed68b90_5.context = .yes ∧ e.party check_16098ed68b90_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16098ed68b90_5.action = .yes ∧ qualification check_16098ed68b90_5 e = .yes :=
  review_iff check_16098ed68b90_5 e
example : tests check_16098ed68b90_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第六十条（节选）　老年人可以接受学校和青少年组织的邀请，对儿童和青少年进行社会主义、爱国主义、集体主义和艰苦奋斗等优良传统教育；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8db80da7842_60 : Rule :=
  ⟨"老年人", "本分句依上下文确定的适用主体", "", "接受学校和青少年组织的邀请，对儿童和青少年进行社会主义、爱国主义、集体主义和艰苦奋斗等优良传统教育", .choice⟩
theorem rule_d8db80da7842_60 (e : Evidence) :
    review check_d8db80da7842_60 e = outcome check_d8db80da7842_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8db80da7842_60.context = .yes ∧ e.party check_d8db80da7842_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8db80da7842_60.action = .yes ∧ qualification check_d8db80da7842_60 e = .yes :=
  review_iff check_d8db80da7842_60 e
example : tests check_d8db80da7842_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第二十八条（节选）　草种的生产者、经营者应当对其草种的质量负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7d01ea47b07_28 : Rule :=
  ⟨"草种的生产者、经营者", "草种的生产者、经营者", "", "对其草种的质量负责", .duty⟩
theorem rule_f7d01ea47b07_28 (e : Evidence) :
    review check_f7d01ea47b07_28 e = outcome check_f7d01ea47b07_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7d01ea47b07_28.context = .yes ∧ e.party check_f7d01ea47b07_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7d01ea47b07_28.action = .yes ∧ qualification check_f7d01ea47b07_28 e = .yes :=
  review_iff check_f7d01ea47b07_28 e
example : tests check_f7d01ea47b07_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第四十六条（节选）　各级人民政府应当落实草原防火责任制，制定草原火灾扑救预案，完善草原火情监测预警体系，建立健全草原防火机构，配置草原灭火设备，在重点防火地区建立草原灭火队伍，切实做好草原火灾的预防和扑救工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7d01ea47b07_46 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "落实草原防火责任制，制定草原火灾扑救预案，完善草原火情监测预警体系，建立健全草原防火机构，配置草原灭火设备，在重点防火地区建立草原灭火队伍，切实做好草原火灾的预防和扑救工作", .duty⟩
theorem rule_f7d01ea47b07_46 (e : Evidence) :
    review check_f7d01ea47b07_46 e = outcome check_f7d01ea47b07_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7d01ea47b07_46.context = .yes ∧ e.party check_f7d01ea47b07_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7d01ea47b07_46.action = .yes ∧ qualification check_f7d01ea47b07_46 e = .yes :=
  review_iff check_f7d01ea47b07_46 e
example : tests check_f7d01ea47b07_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第三十八条（节选）　道路管理部门和道路经营单位按照国家标准，应当在危险路段设置警告标志和防护墙（墩）或者防撞护栏；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4eb0b0ee6bd_38 : Rule :=
  ⟨"道路管理部门和道路经营单位按照国家标准，", "本分句依上下文确定的适用主体", "", "在危险路段设置警告标志和防护墙（墩）或者防撞护栏", .duty⟩
theorem rule_d4eb0b0ee6bd_38 (e : Evidence) :
    review check_d4eb0b0ee6bd_38 e = outcome check_d4eb0b0ee6bd_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_38.context = .yes ∧ e.party check_d4eb0b0ee6bd_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_38.action = .yes ∧ qualification check_d4eb0b0ee6bd_38 e = .yes :=
  review_iff check_d4eb0b0ee6bd_38 e
example : tests check_d4eb0b0ee6bd_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第四十五条（节选）　警车、消防车、救护车、工程救险车执行紧急任务时优先通行，其他车辆和行人应当让行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4eb0b0ee6bd_45 : Rule :=
  ⟨"警车、消防车、救护车、工程救险车执行紧急任务时优先通行，其他车辆和行人", "本分句依上下文确定的适用主体", "", "让行", .duty⟩
theorem rule_d4eb0b0ee6bd_45 (e : Evidence) :
    review check_d4eb0b0ee6bd_45 e = outcome check_d4eb0b0ee6bd_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_45.context = .yes ∧ e.party check_d4eb0b0ee6bd_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_45.action = .yes ∧ qualification check_d4eb0b0ee6bd_45 e = .yes :=
  review_iff check_d4eb0b0ee6bd_45 e
example : tests check_d4eb0b0ee6bd_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第四十七条（节选）　九座以上的载客车辆可以全天使用公交车专用道；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4eb0b0ee6bd_47 : Rule :=
  ⟨"九座以上的载客车辆", "本分句依上下文确定的适用主体", "", "全天使用公交车专用道", .choice⟩
theorem rule_d4eb0b0ee6bd_47 (e : Evidence) :
    review check_d4eb0b0ee6bd_47 e = outcome check_d4eb0b0ee6bd_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_47.context = .yes ∧ e.party check_d4eb0b0ee6bd_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_47.action = .yes ∧ qualification check_d4eb0b0ee6bd_47 e = .yes :=
  review_iff check_d4eb0b0ee6bd_47 e
example : tests check_d4eb0b0ee6bd_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六十一条（节选）　交通警察应当对交通事故现场进行勘验、检查，收集证据；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4eb0b0ee6bd_61 : Rule :=
  ⟨"交通警察", "本分句依上下文确定的适用主体", "", "对交通事故现场进行勘验、检查，收集证据", .duty⟩
theorem rule_d4eb0b0ee6bd_61 (e : Evidence) :
    review check_d4eb0b0ee6bd_61 e = outcome check_d4eb0b0ee6bd_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_61.context = .yes ∧ e.party check_d4eb0b0ee6bd_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_61.action = .yes ∧ qualification check_d4eb0b0ee6bd_61 e = .yes :=
  review_iff check_d4eb0b0ee6bd_61 e
example : tests check_d4eb0b0ee6bd_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第七十一条（节选）　发生交通事故，除公安机关交通管理部门外，任何单位和个人不得扣留肇事车辆。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4eb0b0ee6bd_71 : Rule :=
  ⟨"发生交通事故，除公安机关交通管理部门外", "任何单位和个人", "", "扣留肇事车辆", .ban⟩
theorem rule_d4eb0b0ee6bd_71 (e : Evidence) :
    review check_d4eb0b0ee6bd_71 e = outcome check_d4eb0b0ee6bd_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_71.context = .yes ∧ e.party check_d4eb0b0ee6bd_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_71.action = .yes ∧ qualification check_d4eb0b0ee6bd_71 e = .yes :=
  review_iff check_d4eb0b0ee6bd_71 e
example : tests check_d4eb0b0ee6bd_71 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第七十二条（节选）　公安机关交通管理部门及其交通警察应当依法履行职责，提高科学化管理水平，公开办事制度和程序，简化办事手续，保障道路交通有序、安全、畅通。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4eb0b0ee6bd_72 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察", "本分句依上下文确定的适用主体", "依法", "履行职责，提高科学化管理水平，公开办事制度和程序，简化办事手续，保障道路交通有序、安全、畅通", .duty⟩
theorem rule_d4eb0b0ee6bd_72 (e : Evidence) :
    review check_d4eb0b0ee6bd_72 e = outcome check_d4eb0b0ee6bd_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_72.context = .yes ∧ e.party check_d4eb0b0ee6bd_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_72.action = .yes ∧ qualification check_d4eb0b0ee6bd_72 e = .yes :=
  review_iff check_d4eb0b0ee6bd_72 e
example : tests check_d4eb0b0ee6bd_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第七十三条（节选）　聘用交通协管员应当通过考试公开向社会招聘。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4eb0b0ee6bd_73 : Rule :=
  ⟨"聘用交通协管员", "本分句依上下文确定的适用主体", "", "通过考试公开向社会招聘", .duty⟩
theorem rule_d4eb0b0ee6bd_73 (e : Evidence) :
    review check_d4eb0b0ee6bd_73 e = outcome check_d4eb0b0ee6bd_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_73.context = .yes ∧ e.party check_d4eb0b0ee6bd_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_73.action = .yes ∧ qualification check_d4eb0b0ee6bd_73 e = .yes :=
  review_iff check_d4eb0b0ee6bd_73 e
example : tests check_d4eb0b0ee6bd_73 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第七十五条（节选）　公安机关交通管理部门执法执勤实行机动巡逻与定点执勤相结合的方式，对辖区事故多发、交通状况复杂等重点路段，应当重点巡逻或者定点执勤。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4eb0b0ee6bd_75 : Rule :=
  ⟨"公安机关交通管理部门执法执勤实行机动巡逻与定点执勤相结合的方式，对辖区事故多发、交通状况复杂等重点路段，", "本分句依上下文确定的适用主体", "", "重点巡逻或者定点执勤", .duty⟩
theorem rule_d4eb0b0ee6bd_75 (e : Evidence) :
    review check_d4eb0b0ee6bd_75 e = outcome check_d4eb0b0ee6bd_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_75.context = .yes ∧ e.party check_d4eb0b0ee6bd_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_75.action = .yes ∧ qualification check_d4eb0b0ee6bd_75 e = .yes :=
  review_iff check_d4eb0b0ee6bd_75 e
example : tests check_d4eb0b0ee6bd_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第十八条（节选）　需要猎捕省重点保护野生动物的，应当依法向设区的市野生动物保护主管部门申请狩猎证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c9f6a7a60d7_18 : Rule :=
  ⟨"需要猎捕省重点保护野生动物的，", "本分句依上下文确定的适用主体", "依法", "向设区的市野生动物保护主管部门申请狩猎证", .duty⟩
theorem rule_0c9f6a7a60d7_18 (e : Evidence) :
    review check_0c9f6a7a60d7_18 e = outcome check_0c9f6a7a60d7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9f6a7a60d7_18.context = .yes ∧ e.party check_0c9f6a7a60d7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9f6a7a60d7_18.action = .yes ∧ qualification check_0c9f6a7a60d7_18 e = .yes :=
  review_iff check_0c9f6a7a60d7_18 e
example : tests check_0c9f6a7a60d7_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第十九条（节选）　误捕的野生动物应当立即放生；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c9f6a7a60d7_19 : Rule :=
  ⟨"误捕的野生动物", "本分句依上下文确定的适用主体", "", "立即放生", .duty⟩
theorem rule_0c9f6a7a60d7_19 (e : Evidence) :
    review check_0c9f6a7a60d7_19 e = outcome check_0c9f6a7a60d7_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9f6a7a60d7_19.context = .yes ∧ e.party check_0c9f6a7a60d7_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9f6a7a60d7_19.action = .yes ∧ qualification check_0c9f6a7a60d7_19 e = .yes :=
  review_iff check_0c9f6a7a60d7_19 e
example : tests check_0c9f6a7a60d7_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第二十条（节选）　任何组织和个人不得擅自制造、出售第一款规定的猎捕工具。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c9f6a7a60d7_20 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "擅自", "制造、出售第一款规定的猎捕工具", .ban⟩
theorem rule_0c9f6a7a60d7_20 (e : Evidence) :
    review check_0c9f6a7a60d7_20 e = outcome check_0c9f6a7a60d7_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9f6a7a60d7_20.context = .yes ∧ e.party check_0c9f6a7a60d7_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9f6a7a60d7_20.action = .yes ∧ qualification check_0c9f6a7a60d7_20 e = .yes :=
  review_iff check_0c9f6a7a60d7_20 e
example : tests check_0c9f6a7a60d7_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第三十三条（节选）　对破坏野生动物资源及野生动物栖息地的违法行为，检察机关、法律规定的其他机关和符合条件的社会组织，可以依法向人民法院提起公益诉讼。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c9f6a7a60d7_33 : Rule :=
  ⟨"对破坏野生动物资源及野生动物栖息地的违法行为，检察机关、法律规定的其他机关和符合条件的社会组织，", "本分句依上下文确定的适用主体", "依法", "向人民法院提起公益诉讼", .choice⟩
theorem rule_0c9f6a7a60d7_33 (e : Evidence) :
    review check_0c9f6a7a60d7_33 e = outcome check_0c9f6a7a60d7_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c9f6a7a60d7_33.context = .yes ∧ e.party check_0c9f6a7a60d7_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c9f6a7a60d7_33.action = .yes ∧ qualification check_0c9f6a7a60d7_33 e = .yes :=
  review_iff check_0c9f6a7a60d7_33 e
example : tests check_0c9f6a7a60d7_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第十四条（节选）　为了保障依法举行的游行的行进，负责维持交通秩序的人民警察可以临时变通执行交通规则的有关规定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a67d45cffd37_14 : Rule :=
  ⟨"为了保障依法举行的游行的行进，负责维持交通秩序的人民警察", "本分句依上下文确定的适用主体", "", "临时变通执行交通规则的有关规定", .choice⟩
theorem rule_a67d45cffd37_14 (e : Evidence) :
    review check_a67d45cffd37_14 e = outcome check_a67d45cffd37_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a67d45cffd37_14.context = .yes ∧ e.party check_a67d45cffd37_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a67d45cffd37_14.action = .yes ∧ qualification check_a67d45cffd37_14 e = .yes :=
  review_iff check_a67d45cffd37_14 e
example : tests check_a67d45cffd37_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第二十四条（节选）　扰乱、冲击或者以其他方法破坏依法举行的集会、游行、示威的，公安机关可以处以警告或者十五日以下拘留；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a67d45cffd37_24 : Rule :=
  ⟨"扰乱、冲击或者以其他方法破坏依法举行的集会、游行、示威的", "公安机关", "", "处以警告或者十五日以下拘留", .choice⟩
theorem rule_a67d45cffd37_24 (e : Evidence) :
    review check_a67d45cffd37_24 e = outcome check_a67d45cffd37_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a67d45cffd37_24.context = .yes ∧ e.party check_a67d45cffd37_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a67d45cffd37_24.action = .yes ∧ qualification check_a67d45cffd37_24 e = .yes :=
  review_iff check_a67d45cffd37_24 e
example : tests check_a67d45cffd37_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三条（节选）　国家机关、人民团体、社会组织、企业事业单位、村民委员会、居民委员会、学校、家庭等应当各负其责、相互配合，共同做好预防未成年人犯罪工作，及时消除滋生未成年人违法犯罪行为的各种消极因素，为未成年人身心健康发展创造良好的社会环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77f92a76a749_3 : Rule :=
  ⟨"国家机关、人民团体、社会组织、企业事业单位、村民委员会、居民委员会、学校、家庭等", "本分句依上下文确定的适用主体", "", "各负其责、相互配合，共同做好预防未成年人犯罪工作，及时消除滋生未成年人违法犯罪行为的各种消极因素，为未成年人身心健康发展创造良好的社会环境", .duty⟩
theorem rule_77f92a76a749_3 (e : Evidence) :
    review check_77f92a76a749_3 e = outcome check_77f92a76a749_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_77f92a76a749_3.context = .yes ∧ e.party check_77f92a76a749_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77f92a76a749_3.action = .yes ∧ qualification check_77f92a76a749_3 e = .yes :=
  review_iff check_77f92a76a749_3 e
example : tests check_77f92a76a749_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第十一条（节选）　父母任何一方不得以分居或者离异为由，拒绝或者怠于履行教育未成年子女、预防未成年子女违法犯罪的监护职责。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77f92a76a749_11 : Rule :=
  ⟨"父母任何一方", "本分句依上下文确定的适用主体", "", "以分居或者离异为由，拒绝或者怠于履行教育未成年子女、预防未成年子女违法犯罪的监护职责", .ban⟩
theorem rule_77f92a76a749_11 (e : Evidence) :
    review check_77f92a76a749_11 e = outcome check_77f92a76a749_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_77f92a76a749_11.context = .yes ∧ e.party check_77f92a76a749_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77f92a76a749_11.action = .yes ∧ qualification check_77f92a76a749_11 e = .yes :=
  review_iff check_77f92a76a749_11 e
example : tests check_77f92a76a749_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第二十二条（节选）　公安机关、村民委员会、居民委员会发现本辖区内未成年人有不良行为的，应当及时制止，并督促其父母或者其他监护人依法履行监护职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_77f92a76a749_22 : Rule :=
  ⟨"公安机关、村民委员会、居民委员会发现本辖区内未成年人有不良行为的，", "本分句依上下文确定的适用主体", "及时", "制止，并督促其父母或者其他监护人依法履行监护职责", .duty⟩
theorem rule_77f92a76a749_22 (e : Evidence) :
    review check_77f92a76a749_22 e = outcome check_77f92a76a749_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_77f92a76a749_22.context = .yes ∧ e.party check_77f92a76a749_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_77f92a76a749_22.action = .yes ∧ qualification check_77f92a76a749_22 e = .yes :=
  review_iff check_77f92a76a749_22 e
example : tests check_77f92a76a749_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
