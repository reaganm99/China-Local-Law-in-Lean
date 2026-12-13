import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第二十六条（节选）　企业与职工订立的劳动合同中约定的工资报酬标准，不得低于工资集体协议的规定。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_724d51797d69_26 : Rule :=
  ⟨"企业与职工订立的劳动合同中约定的工资报酬标准，", "本分句依上下文确定的适用主体", "", "低于工资集体协议的规定", .ban⟩
theorem rule_724d51797d69_26 (e : Evidence) :
    review check_724d51797d69_26 e = outcome check_724d51797d69_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_724d51797d69_26.context = .yes ∧ e.party check_724d51797d69_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724d51797d69_26.action = .yes ∧ qualification check_724d51797d69_26 e = .yes :=
  review_iff check_724d51797d69_26 e
example : tests check_724d51797d69_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第三十二条（节选）　区域性、行业性工资集体协议适用范围内的企业与本企业职工方签订工资集体协议的，其约定的工资报酬标准，不得低于区域性、行业性工资集体协议的约定。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_724d51797d69_32 : Rule :=
  ⟨"区域性、行业性工资集体协议适用范围内的企业与本企业职工方签订工资集体协议的，其约定的工资报酬标准，", "本分句依上下文确定的适用主体", "", "低于区域性、行业性工资集体协议的约定", .ban⟩
theorem rule_724d51797d69_32 (e : Evidence) :
    review check_724d51797d69_32 e = outcome check_724d51797d69_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_724d51797d69_32.context = .yes ∧ e.party check_724d51797d69_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_724d51797d69_32.action = .yes ∧ qualification check_724d51797d69_32 e = .yes :=
  review_iff check_724d51797d69_32 e
example : tests check_724d51797d69_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第七条（节选）　企业按照规定或者在行政许可、项目申报等活动中向国家机关或者依法具有行政管理职能的组织提供的资料涉及技术秘密的，可以告知保密范围，明示保密义务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5bdcca577067_7 : Rule :=
  ⟨"企业按照规定或者在行政许可、项目申报等活动中向国家机关或者依法具有行政管理职能的组织提供的资料涉及技术秘密的，", "本分句依上下文确定的适用主体", "", "告知保密范围，明示保密义务", .choice⟩
theorem rule_5bdcca577067_7 (e : Evidence) :
    review check_5bdcca577067_7 e = outcome check_5bdcca577067_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bdcca577067_7.context = .yes ∧ e.party check_5bdcca577067_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bdcca577067_7.action = .yes ∧ qualification check_5bdcca577067_7 e = .yes :=
  review_iff check_5bdcca577067_7 e
example : tests check_5bdcca577067_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第二十七条（节选）　由于干旱等不利自然因素，正常排污危及余姚江饮用水水源和渔业水体时，县级以上人民政府可以责令有关排污单位采取减少或者暂停排污等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9ffaadf3ac04_27 : Rule :=
  ⟨"由于干旱等不利自然因素，正常排污危及余姚江饮用水水源和渔业水体时", "县级以上人民政府", "", "责令有关排污单位采取减少或者暂停排污等措施", .choice⟩
theorem rule_9ffaadf3ac04_27 (e : Evidence) :
    review check_9ffaadf3ac04_27 e = outcome check_9ffaadf3ac04_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ffaadf3ac04_27.context = .yes ∧ e.party check_9ffaadf3ac04_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ffaadf3ac04_27.action = .yes ∧ qualification check_9ffaadf3ac04_27 e = .yes :=
  review_iff check_9ffaadf3ac04_27 e
example : tests check_9ffaadf3ac04_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第十五条（节选）　公安机关应当按照规定为辅警配发统一的、区别于人民警察的工作证件、制式服装和标识，并进行编号管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8a100655474b_15 : Rule :=
  ⟨"公安机关", "公安机关", "", "按照规定为辅警配发统一的、区别于人民警察的工作证件、制式服装和标识，并进行编号管理", .duty⟩
theorem rule_8a100655474b_15 (e : Evidence) :
    review check_8a100655474b_15 e = outcome check_8a100655474b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a100655474b_15.context = .yes ∧ e.party check_8a100655474b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a100655474b_15.action = .yes ∧ qualification check_8a100655474b_15 e = .yes :=
  review_iff check_8a100655474b_15 e
example : tests check_8a100655474b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第六条（节选）　财政、发展和改革、教育、自然资源规划等部门应当在职责范围内协助做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b35da58f37a_6 : Rule :=
  ⟨"财政、发展和改革、教育、自然资源规划等部门", "财政、发展和改革、教育、自然资源规划等部门", "", "在职责范围内协助做好养犬管理工作", .duty⟩
theorem rule_7b35da58f37a_6 (e : Evidence) :
    review check_7b35da58f37a_6 e = outcome check_7b35da58f37a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b35da58f37a_6.context = .yes ∧ e.party check_7b35da58f37a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b35da58f37a_6.action = .yes ∧ qualification check_7b35da58f37a_6 e = .yes :=
  review_iff check_7b35da58f37a_6 e
example : tests check_7b35da58f37a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第十八条（节选）　公安机关在发放养犬登记证的同时，应当开展依法养犬、文明养犬教育，书面告知申请人相关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b35da58f37a_18 : Rule :=
  ⟨"公安机关在发放养犬登记证的同时，", "本分句依上下文确定的适用主体", "", "开展依法养犬、文明养犬教育，书面告知申请人相关规定", .duty⟩
theorem rule_7b35da58f37a_18 (e : Evidence) :
    review check_7b35da58f37a_18 e = outcome check_7b35da58f37a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b35da58f37a_18.context = .yes ∧ e.party check_7b35da58f37a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b35da58f37a_18.action = .yes ∧ qualification check_7b35da58f37a_18 e = .yes :=
  review_iff check_7b35da58f37a_18 e
example : tests check_7b35da58f37a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第二十六条（节选）　乘客应当文明乘车。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3235b669d0ec_26 : Rule :=
  ⟨"乘客", "本分句依上下文确定的适用主体", "", "文明乘车", .duty⟩
theorem rule_3235b669d0ec_26 (e : Evidence) :
    review check_3235b669d0ec_26 e = outcome check_3235b669d0ec_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3235b669d0ec_26.context = .yes ∧ e.party check_3235b669d0ec_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3235b669d0ec_26.action = .yes ∧ qualification check_3235b669d0ec_26 e = .yes :=
  review_iff check_3235b669d0ec_26 e
example : tests check_3235b669d0ec_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第三条（节选）　医疗纠纷预防与处置，应当遵循预防为主、依法处置、公平公正、及时便民的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50d1ce11ad48_3 : Rule :=
  ⟨"医疗纠纷预防与处置，", "本分句依上下文确定的适用主体", "", "遵循预防为主、依法处置、公平公正、及时便民的原则", .duty⟩
theorem rule_50d1ce11ad48_3 (e : Evidence) :
    review check_50d1ce11ad48_3 e = outcome check_50d1ce11ad48_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_50d1ce11ad48_3.context = .yes ∧ e.party check_50d1ce11ad48_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50d1ce11ad48_3.action = .yes ∧ qualification check_50d1ce11ad48_3 e = .yes :=
  review_iff check_50d1ce11ad48_3 e
example : tests check_50d1ce11ad48_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第九条（节选）　新闻媒体应当发挥新闻舆论的宣传、引导、监督作用，倡导建立文明、和谐的医患关系，推动医疗纠纷的有效预防和依法处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50d1ce11ad48_9 : Rule :=
  ⟨"新闻媒体", "本分句依上下文确定的适用主体", "", "发挥新闻舆论的宣传、引导、监督作用，倡导建立文明、和谐的医患关系，推动医疗纠纷的有效预防和依法处置", .duty⟩
theorem rule_50d1ce11ad48_9 (e : Evidence) :
    review check_50d1ce11ad48_9 e = outcome check_50d1ce11ad48_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_50d1ce11ad48_9.context = .yes ∧ e.party check_50d1ce11ad48_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50d1ce11ad48_9.action = .yes ∧ qualification check_50d1ce11ad48_9 e = .yes :=
  review_iff check_50d1ce11ad48_9 e
example : tests check_50d1ce11ad48_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第二十五条（节选）　住甬台胞在台湾地区取得有效机动车驾驶证的，可以按照有关规定，在所在地公安机关申请换领机动车驾驶证。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3009c9eba3c9_25 : Rule :=
  ⟨"住甬台胞在台湾地区取得有效机动车驾驶证的，", "本分句依上下文确定的适用主体", "", "按照有关规定，在所在地公安机关申请换领机动车驾驶证", .choice⟩
theorem rule_3009c9eba3c9_25 (e : Evidence) :
    review check_3009c9eba3c9_25 e = outcome check_3009c9eba3c9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3009c9eba3c9_25.context = .yes ∧ e.party check_3009c9eba3c9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3009c9eba3c9_25.action = .yes ∧ qualification check_3009c9eba3c9_25 e = .yes :=
  review_iff check_3009c9eba3c9_25 e
example : tests check_3009c9eba3c9_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第二十五条（节选）　永久基本农田经依法划定后，任何组织或者个人不得擅自占用或者改变其用途。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3a1bd18e58b_25 : Rule :=
  ⟨"永久基本农田经依法划定后", "任何组织或者个人", "擅自", "占用或者改变其用途", .ban⟩
theorem rule_b3a1bd18e58b_25 (e : Evidence) :
    review check_b3a1bd18e58b_25 e = outcome check_b3a1bd18e58b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3a1bd18e58b_25.context = .yes ∧ e.party check_b3a1bd18e58b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3a1bd18e58b_25.action = .yes ∧ qualification check_b3a1bd18e58b_25 e = .yes :=
  review_iff check_b3a1bd18e58b_25 e
example : tests check_b3a1bd18e58b_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第四十八条（节选）　利用地下空间进行建设的项目，应当符合地下空间相关专项规划和详细规划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b3a1bd18e58b_48 : Rule :=
  ⟨"利用地下空间进行建设的项目，", "本分句依上下文确定的适用主体", "", "符合地下空间相关专项规划和详细规划", .duty⟩
theorem rule_b3a1bd18e58b_48 (e : Evidence) :
    review check_b3a1bd18e58b_48 e = outcome check_b3a1bd18e58b_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3a1bd18e58b_48.context = .yes ∧ e.party check_b3a1bd18e58b_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3a1bd18e58b_48.action = .yes ∧ qualification check_b3a1bd18e58b_48 e = .yes :=
  review_iff check_b3a1bd18e58b_48 e
example : tests check_b3a1bd18e58b_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第三十三条（节选）　建设工程施工范围内有排水和再生水利用设施的，建设单位应当与施工单位、设施维护责任主体共同确认排水和再生水利用设施的现状，制定设施保护方案，并采取相应的安全保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ce645655e0c_33 : Rule :=
  ⟨"建设工程施工范围内有排水和再生水利用设施的", "建设单位", "", "与施工单位、设施维护责任主体共同确认排水和再生水利用设施的现状，制定设施保护方案，并采取相应的安全保护措施", .duty⟩
theorem rule_6ce645655e0c_33 (e : Evidence) :
    review check_6ce645655e0c_33 e = outcome check_6ce645655e0c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ce645655e0c_33.context = .yes ∧ e.party check_6ce645655e0c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ce645655e0c_33.action = .yes ∧ qualification check_6ce645655e0c_33 e = .yes :=
  review_iff check_6ce645655e0c_33 e
example : tests check_6ce645655e0c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第十八条（节选）　镇（乡）人民政府、街道办事处应当按照规定做好辖区内居民预防接种的组织、动员和协调等相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13ec7d6d111d_18 : Rule :=
  ⟨"镇（乡）人民政府、街道办事处", "镇（乡）人民政府、街道办事处", "", "按照规定做好辖区内居民预防接种的组织、动员和协调等相关工作", .duty⟩
theorem rule_13ec7d6d111d_18 (e : Evidence) :
    review check_13ec7d6d111d_18 e = outcome check_13ec7d6d111d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_13ec7d6d111d_18.context = .yes ∧ e.party check_13ec7d6d111d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13ec7d6d111d_18.action = .yes ∧ qualification check_13ec7d6d111d_18 e = .yes :=
  review_iff check_13ec7d6d111d_18 e
example : tests check_13ec7d6d111d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第二十九条（节选）　市和区（县、市）人民政府及其有关部门应当持续开展环境卫生整治行动，加强病媒生物预防控制，提高人居环境卫生质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13ec7d6d111d_29 : Rule :=
  ⟨"市和区（县、市）人民政府及其有关部门", "市和区（县、市）人民政府及其有关部门", "", "持续开展环境卫生整治行动，加强病媒生物预防控制，提高人居环境卫生质量", .duty⟩
theorem rule_13ec7d6d111d_29 (e : Evidence) :
    review check_13ec7d6d111d_29 e = outcome check_13ec7d6d111d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_13ec7d6d111d_29.context = .yes ∧ e.party check_13ec7d6d111d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13ec7d6d111d_29.action = .yes ∧ qualification check_13ec7d6d111d_29 e = .yes :=
  review_iff check_13ec7d6d111d_29 e
example : tests check_13ec7d6d111d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第三十二条（节选）　实物储备物资应当在保质期或者有效期内适时更换并调剂使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13ec7d6d111d_32 : Rule :=
  ⟨"实物储备物资", "本分句依上下文确定的适用主体", "", "在保质期或者有效期内适时更换并调剂使用", .duty⟩
theorem rule_13ec7d6d111d_32 (e : Evidence) :
    review check_13ec7d6d111d_32 e = outcome check_13ec7d6d111d_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_13ec7d6d111d_32.context = .yes ∧ e.party check_13ec7d6d111d_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13ec7d6d111d_32.action = .yes ∧ qualification check_13ec7d6d111d_32 e = .yes :=
  review_iff check_13ec7d6d111d_32 e
example : tests check_13ec7d6d111d_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第三十三条（节选）　任何单位和个人有权向各级人民政府及其有关部门报告突发公共卫生事件及其隐患信息。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13ec7d6d111d_33 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "向各级人民政府及其有关部门报告突发公共卫生事件及其隐患信息", .right⟩
theorem rule_13ec7d6d111d_33 (e : Evidence) :
    review check_13ec7d6d111d_33 e = outcome check_13ec7d6d111d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_13ec7d6d111d_33.context = .yes ∧ e.party check_13ec7d6d111d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13ec7d6d111d_33.action = .yes ∧ qualification check_13ec7d6d111d_33 e = .yes :=
  review_iff check_13ec7d6d111d_33 e
example : tests check_13ec7d6d111d_33 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第三十七条（节选）　市和区（县、市）卫生健康主管部门应当会同同级财政、人力资源和社会保障等部门，为地处山区、海岛且因服务人口稀少等客观因素造成收入无法弥补正常运行所需合理支出的基层医疗卫生机构，制定相应的补助办法，确保机构的正常运行和人员的合理待遇。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_13ec7d6d111d_37 : Rule :=
  ⟨"市和区（县、市）卫生健康主管部门", "市和区（县、市）卫生健康主管部门", "", "会同同级财政、人力资源和社会保障等部门，为地处山区、海岛且因服务人口稀少等客观因素造成收入无法弥补正常运行所需合理支出的基层医疗卫生机构，制定相应的补助办法，确保机构的正常运行和人员的合理待遇", .duty⟩
theorem rule_13ec7d6d111d_37 (e : Evidence) :
    review check_13ec7d6d111d_37 e = outcome check_13ec7d6d111d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_13ec7d6d111d_37.context = .yes ∧ e.party check_13ec7d6d111d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13ec7d6d111d_37.action = .yes ∧ qualification check_13ec7d6d111d_37 e = .yes :=
  review_iff check_13ec7d6d111d_37 e
example : tests check_13ec7d6d111d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第十七条（节选）　学龄前儿童入园应当经医疗卫生机构健康检查合格，查验儿童预防接种证后办理入园手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fec29b3729d_17 : Rule :=
  ⟨"学龄前儿童入园", "本分句依上下文确定的适用主体", "", "经医疗卫生机构健康检查合格，查验儿童预防接种证后办理入园手续", .duty⟩
theorem rule_7fec29b3729d_17 (e : Evidence) :
    review check_7fec29b3729d_17 e = outcome check_7fec29b3729d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fec29b3729d_17.context = .yes ∧ e.party check_7fec29b3729d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fec29b3729d_17.action = .yes ∧ qualification check_7fec29b3729d_17 e = .yes :=
  review_iff check_7fec29b3729d_17 e
example : tests check_7fec29b3729d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第十五条（节选）　学校教学、科研所使用的实验仪器、药品、危险品应当分类存放在安全地点，严格管理和使用制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0bbd11e06a9_15 : Rule :=
  ⟨"学校教学、科研所使用的实验仪器、药品、危险品", "本分句依上下文确定的适用主体", "", "分类存放在安全地点，严格管理和使用制度", .duty⟩
theorem rule_d0bbd11e06a9_15 (e : Evidence) :
    review check_d0bbd11e06a9_15 e = outcome check_d0bbd11e06a9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0bbd11e06a9_15.context = .yes ∧ e.party check_d0bbd11e06a9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0bbd11e06a9_15.action = .yes ∧ qualification check_d0bbd11e06a9_15 e = .yes :=
  review_iff check_d0bbd11e06a9_15 e
example : tests check_d0bbd11e06a9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第四十条（节选）　学校安全事故的赔偿范围和标准，应当根据事故的具体情况，依照法律、法规的规定确定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d0bbd11e06a9_40 : Rule :=
  ⟨"学校安全事故的赔偿范围和标准，", "本分句依上下文确定的适用主体", "", "根据事故的具体情况，依照法律、法规的规定确定", .duty⟩
theorem rule_d0bbd11e06a9_40 (e : Evidence) :
    review check_d0bbd11e06a9_40 e = outcome check_d0bbd11e06a9_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0bbd11e06a9_40.context = .yes ∧ e.party check_d0bbd11e06a9_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0bbd11e06a9_40.action = .yes ∧ qualification check_d0bbd11e06a9_40 e = .yes :=
  review_iff check_d0bbd11e06a9_40 e
example : tests check_d0bbd11e06a9_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第五十二条（节选）　处置建筑垃圾的单位，应当在处置前向市容环境卫生主管部门提出申请，获得城市建筑垃圾处置核准，并按照核准的内容处置建筑垃圾。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_df9634484fae_52 : Rule :=
  ⟨"处置建筑垃圾的单位，", "本分句依上下文确定的适用主体", "", "在处置前向市容环境卫生主管部门提出申请，获得城市建筑垃圾处置核准，并按照核准的内容处置建筑垃圾", .duty⟩
theorem rule_df9634484fae_52 (e : Evidence) :
    review check_df9634484fae_52 e = outcome check_df9634484fae_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_df9634484fae_52.context = .yes ∧ e.party check_df9634484fae_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df9634484fae_52.action = .yes ∧ qualification check_df9634484fae_52 e = .yes :=
  review_iff check_df9634484fae_52 e
example : tests check_df9634484fae_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第四十一条（节选）　建设主管部门在实施施工许可前，应当征求市政设施主管部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d9814042bbfa_41 : Rule :=
  ⟨"建设主管部门在实施施工许可前，", "本分句依上下文确定的适用主体", "", "征求市政设施主管部门的意见", .duty⟩
theorem rule_d9814042bbfa_41 (e : Evidence) :
    review check_d9814042bbfa_41 e = outcome check_d9814042bbfa_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9814042bbfa_41.context = .yes ∧ e.party check_d9814042bbfa_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9814042bbfa_41.action = .yes ∧ qualification check_d9814042bbfa_41 e = .yes :=
  review_iff check_d9814042bbfa_41 e
example : tests check_d9814042bbfa_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第十二条（节选）　建筑垃圾资源化利用、消纳场所建设，应当符合国家基本建设程序和污染环境防治、消防、安全生产、市容环境卫生管理等法律、法规的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4308aac2db1e_12 : Rule :=
  ⟨"建筑垃圾资源化利用、消纳场所建设，", "本分句依上下文确定的适用主体", "", "符合国家基本建设程序和污染环境防治、消防、安全生产、市容环境卫生管理等法律、法规的规定", .duty⟩
theorem rule_4308aac2db1e_12 (e : Evidence) :
    review check_4308aac2db1e_12 e = outcome check_4308aac2db1e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4308aac2db1e_12.context = .yes ∧ e.party check_4308aac2db1e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4308aac2db1e_12.action = .yes ∧ qualification check_4308aac2db1e_12 e = .yes :=
  review_iff check_4308aac2db1e_12 e
example : tests check_4308aac2db1e_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第二十五条（节选）　镇（乡）人民政府、街道办事处以及其他有关单位应当建立志愿服务供需对接机制，促进志愿服务活动有序开展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47fe2886eb36_25 : Rule :=
  ⟨"镇（乡）人民政府、街道办事处以及其他有关单位", "镇（乡）人民政府、街道办事处以及其他有关单位", "", "建立志愿服务供需对接机制，促进志愿服务活动有序开展", .duty⟩
theorem rule_47fe2886eb36_25 (e : Evidence) :
    review check_47fe2886eb36_25 e = outcome check_47fe2886eb36_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_47fe2886eb36_25.context = .yes ∧ e.party check_47fe2886eb36_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47fe2886eb36_25.action = .yes ∧ qualification check_47fe2886eb36_25 e = .yes :=
  review_iff check_47fe2886eb36_25 e
example : tests check_47fe2886eb36_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第十一条（节选）　尚未核定公布为文物保护单位的不可移动文物，县（市）区文物行政部门可以根据历史、艺术、科学价值和抢救保护的需要，按照有关规定公布为文物保护点。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0620c51a80d2_11 : Rule :=
  ⟨"尚未核定公布为文物保护单位的不可移动文物", "县（市）区文物行政部门", "", "根据历史、艺术、科学价值和抢救保护的需要，按照有关规定公布为文物保护点", .choice⟩
theorem rule_0620c51a80d2_11 (e : Evidence) :
    review check_0620c51a80d2_11 e = outcome check_0620c51a80d2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_0620c51a80d2_11.context = .yes ∧ e.party check_0620c51a80d2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0620c51a80d2_11.action = .yes ∧ qualification check_0620c51a80d2_11 e = .yes :=
  review_iff check_0620c51a80d2_11 e
example : tests check_0620c51a80d2_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第二十二条（节选）　在水下作业中打捞出水的水下文物，打捞责任人应当及时送所在地文物行政部门依法处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0620c51a80d2_22 : Rule :=
  ⟨"在水下作业中打捞出水的水下文物", "打捞责任人", "及时", "送所在地文物行政部门依法处理", .duty⟩
theorem rule_0620c51a80d2_22 (e : Evidence) :
    review check_0620c51a80d2_22 e = outcome check_0620c51a80d2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0620c51a80d2_22.context = .yes ∧ e.party check_0620c51a80d2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0620c51a80d2_22.action = .yes ∧ qualification check_0620c51a80d2_22 e = .yes :=
  review_iff check_0620c51a80d2_22 e
example : tests check_0620c51a80d2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第八条（节选）　无居民海岛功能区划应当明确具体岛屿和岩礁的功能分类。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9bcf2b6665a_8 : Rule :=
  ⟨"无居民海岛功能区划", "本分句依上下文确定的适用主体", "", "明确具体岛屿和岩礁的功能分类", .duty⟩
theorem rule_f9bcf2b6665a_8 (e : Evidence) :
    review check_f9bcf2b6665a_8 e = outcome check_f9bcf2b6665a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9bcf2b6665a_8.context = .yes ∧ e.party check_f9bcf2b6665a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9bcf2b6665a_8.action = .yes ∧ qualification check_f9bcf2b6665a_8 e = .yes :=
  review_iff check_f9bcf2b6665a_8 e
example : tests check_f9bcf2b6665a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第十五条（节选）　经市或县（市）、区人民政府批准利用无居民海岛的项目，涉及海域和土地的使用、矿产资源开采、动植物资源利用、渔业资源采捕、林木采伐等活动的，申请人还应当按照有关法律、法规的规定领取相关证件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9bcf2b6665a_15 : Rule :=
  ⟨"经市或县（市）、区人民政府批准利用无居民海岛的项目，涉及海域和土地的使用、矿产资源开采、动植物资源利用、渔业资源采捕、林木采伐等活动的，申请人还", "本分句依上下文确定的适用主体", "", "按照有关法律、法规的规定领取相关证件", .duty⟩
theorem rule_f9bcf2b6665a_15 (e : Evidence) :
    review check_f9bcf2b6665a_15 e = outcome check_f9bcf2b6665a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9bcf2b6665a_15.context = .yes ∧ e.party check_f9bcf2b6665a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9bcf2b6665a_15.action = .yes ∧ qualification check_f9bcf2b6665a_15 e = .yes :=
  review_iff check_f9bcf2b6665a_15 e
example : tests check_f9bcf2b6665a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第十六条（节选）　公安、司法行政部门应当按照职责，对被羁押的犯罪嫌疑人、拘留人员、服刑人员、劳动教养人员、社区矫正人员等加强法制宣传教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad434c1bc0a2_16 : Rule :=
  ⟨"公安、司法行政部门", "公安、司法行政部门", "", "按照职责，对被羁押的犯罪嫌疑人、拘留人员、服刑人员、劳动教养人员、社区矫正人员等加强法制宣传教育", .duty⟩
theorem rule_ad434c1bc0a2_16 (e : Evidence) :
    review check_ad434c1bc0a2_16 e = outcome check_ad434c1bc0a2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad434c1bc0a2_16.context = .yes ∧ e.party check_ad434c1bc0a2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad434c1bc0a2_16.action = .yes ∧ qualification check_ad434c1bc0a2_16 e = .yes :=
  review_iff check_ad434c1bc0a2_16 e
example : tests check_ad434c1bc0a2_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第三十六条（节选）　机动车燃气用户不遵守规定的，加气站工作人员应当予以劝阻。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_96e9ff15fea7_36 : Rule :=
  ⟨"机动车燃气用户不遵守规定的", "加气站工作人员", "", "予以劝阻", .duty⟩
theorem rule_96e9ff15fea7_36 (e : Evidence) :
    review check_96e9ff15fea7_36 e = outcome check_96e9ff15fea7_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_96e9ff15fea7_36.context = .yes ∧ e.party check_96e9ff15fea7_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96e9ff15fea7_36.action = .yes ∧ qualification check_96e9ff15fea7_36 e = .yes :=
  review_iff check_96e9ff15fea7_36 e
example : tests check_96e9ff15fea7_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第十条（节选）　生产经营单位委托有关单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议，或者在委托协议中约定各自的安全生产管理职责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5502998de470_10 : Rule :=
  ⟨"生产经营单位委托有关单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受托方签订安全生产管理协议，或者在委托协议中约定各自的安全生产管理职责", .duty⟩
theorem rule_5502998de470_10 (e : Evidence) :
    review check_5502998de470_10 e = outcome check_5502998de470_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5502998de470_10.context = .yes ∧ e.party check_5502998de470_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5502998de470_10.action = .yes ∧ qualification check_5502998de470_10 e = .yes :=
  review_iff check_5502998de470_10 e
example : tests check_5502998de470_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第三十条（节选）　新安装的电梯，电梯制造单位应当配备具有运行参数采集、网络远程传输等功能的电梯运行监测装置，按照规定配备、开放统一接口。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9d4dc449bf19_30 : Rule :=
  ⟨"新安装的电梯", "电梯制造单位", "", "配备具有运行参数采集、网络远程传输等功能的电梯运行监测装置，按照规定配备、开放统一接口", .duty⟩
theorem rule_9d4dc449bf19_30 (e : Evidence) :
    review check_9d4dc449bf19_30 e = outcome check_9d4dc449bf19_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d4dc449bf19_30.context = .yes ∧ e.party check_9d4dc449bf19_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d4dc449bf19_30.action = .yes ∧ qualification check_9d4dc449bf19_30 e = .yes :=
  review_iff check_9d4dc449bf19_30 e
example : tests check_9d4dc449bf19_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第三十四条（节选）　司法行政、公安、人力资源和社会保障、市场监督管理、信访等部门以及人民法院、人民检察院的矛盾纠纷化解数字化应用应当与矛盾纠纷多元化解子应用实现数据共享，推动矛盾纠纷化解工作业务协同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e4e72e7324c_34 : Rule :=
  ⟨"司法行政、公安、人力资源和社会保障、市场监督管理、信访等部门以及人民法院、人民检察院的矛盾纠纷化解数字化应用", "本分句依上下文确定的适用主体", "", "与矛盾纠纷多元化解子应用实现数据共享，推动矛盾纠纷化解工作业务协同", .duty⟩
theorem rule_0e4e72e7324c_34 (e : Evidence) :
    review check_0e4e72e7324c_34 e = outcome check_0e4e72e7324c_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e4e72e7324c_34.context = .yes ∧ e.party check_0e4e72e7324c_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e4e72e7324c_34.action = .yes ∧ qualification check_0e4e72e7324c_34 e = .yes :=
  review_iff check_0e4e72e7324c_34 e
example : tests check_0e4e72e7324c_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第二十八条（节选）　行业协会（商会）可以按照行业标准、行业规定和约定，视情节轻重，对失信会员及其主要负责人实行行业内警示、通报批评、降低会员级别、取消会员资格等惩戒措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad1ef6f1b9bd_28 : Rule :=
  ⟨"行业协会（商会）", "本分句依上下文确定的适用主体", "", "按照行业标准、行业规定和约定，视情节轻重，对失信会员及其主要负责人实行行业内警示、通报批评、降低会员级别、取消会员资格等惩戒措施", .choice⟩
theorem rule_ad1ef6f1b9bd_28 (e : Evidence) :
    review check_ad1ef6f1b9bd_28 e = outcome check_ad1ef6f1b9bd_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad1ef6f1b9bd_28.context = .yes ∧ e.party check_ad1ef6f1b9bd_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad1ef6f1b9bd_28.action = .yes ∧ qualification check_ad1ef6f1b9bd_28 e = .yes :=
  review_iff check_ad1ef6f1b9bd_28 e
example : tests check_ad1ef6f1b9bd_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第十条（节选）　高新技术产业开发区管理机构应当根据高新技术企业密集、科普资源丰富的特点，面向公众每年定期集中展示、宣传高新技术产品和成果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_60c958db5407_10 : Rule :=
  ⟨"高新技术产业开发区管理机构", "高新技术产业开发区管理机构", "", "根据高新技术企业密集、科普资源丰富的特点，面向公众每年定期集中展示、宣传高新技术产品和成果", .duty⟩
theorem rule_60c958db5407_10 (e : Evidence) :
    review check_60c958db5407_10 e = outcome check_60c958db5407_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_60c958db5407_10.context = .yes ∧ e.party check_60c958db5407_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60c958db5407_10.action = .yes ∧ qualification check_60c958db5407_10 e = .yes :=
  review_iff check_60c958db5407_10 e
example : tests check_60c958db5407_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第十三条（节选）　高等学校应当结合本市产业特点和发展需求，优化学科专业布局，建立健全科技发展、国家战略需求牵引的学科设置调整、学科交叉、专业融合发展机制和人才培养模式，加快基础学科、优势特色学科建设，培养具有创新能力的基础研究和应用研究人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_934c12544aa9_13 : Rule :=
  ⟨"高等学校", "高等学校", "", "结合本市产业特点和发展需求，优化学科专业布局，建立健全科技发展、国家战略需求牵引的学科设置调整、学科交叉、专业融合发展机制和人才培养模式，加快基础学科、优势特色学科建设，培养具有创新能力的基础研究和应用研究人才", .duty⟩
theorem rule_934c12544aa9_13 (e : Evidence) :
    review check_934c12544aa9_13 e = outcome check_934c12544aa9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_934c12544aa9_13.context = .yes ∧ e.party check_934c12544aa9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_934c12544aa9_13.action = .yes ∧ qualification check_934c12544aa9_13 e = .yes :=
  review_iff check_934c12544aa9_13 e
example : tests check_934c12544aa9_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第十九条（节选）　企业可以采取委托开发、联合开发、共建经济实体和产学研战略联盟等方式，加强产学研合作，增强自主创新能力。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_934c12544aa9_19 : Rule :=
  ⟨"企业", "企业", "", "采取委托开发、联合开发、共建经济实体和产学研战略联盟等方式，加强产学研合作，增强自主创新能力", .choice⟩
theorem rule_934c12544aa9_19 (e : Evidence) :
    review check_934c12544aa9_19 e = outcome check_934c12544aa9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_934c12544aa9_19.context = .yes ∧ e.party check_934c12544aa9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_934c12544aa9_19.action = .yes ∧ qualification check_934c12544aa9_19 e = .yes :=
  review_iff check_934c12544aa9_19 e
example : tests check_934c12544aa9_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第四十三条（节选）　甬江科创区应当推动区域内的高等学校、科研机构、企业等创新主体在前沿科技、关键核心技术研究等方面开展联合攻关，推进协同创新。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_934c12544aa9_43 : Rule :=
  ⟨"甬江科创区", "本分句依上下文确定的适用主体", "", "推动区域内的高等学校、科研机构、企业等创新主体在前沿科技、关键核心技术研究等方面开展联合攻关，推进协同创新", .duty⟩
theorem rule_934c12544aa9_43 (e : Evidence) :
    review check_934c12544aa9_43 e = outcome check_934c12544aa9_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_934c12544aa9_43.context = .yes ∧ e.party check_934c12544aa9_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_934c12544aa9_43.action = .yes ∧ qualification check_934c12544aa9_43 e = .yes :=
  review_iff check_934c12544aa9_43 e
example : tests check_934c12544aa9_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第五十九条（节选）　市和区（县、市）科技主管部门应当加强科技伦理监督，开展科技伦理治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_934c12544aa9_59 : Rule :=
  ⟨"市和区（县、市）科技主管部门", "市和区（县、市）科技主管部门", "", "加强科技伦理监督，开展科技伦理治理", .duty⟩
theorem rule_934c12544aa9_59 (e : Evidence) :
    review check_934c12544aa9_59 e = outcome check_934c12544aa9_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_934c12544aa9_59.context = .yes ∧ e.party check_934c12544aa9_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_934c12544aa9_59.action = .yes ∧ qualification check_934c12544aa9_59 e = .yes :=
  review_iff check_934c12544aa9_59 e
example : tests check_934c12544aa9_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第五条（节选）　残联和其他有关群众团体、居（村）民委员会应当协助做好精神卫生有关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37398e1d1bef_5 : Rule :=
  ⟨"残联和其他有关群众团体、居（村）民委员会", "残联和其他有关群众团体、居（村）民委员会", "", "协助做好精神卫生有关工作", .duty⟩
theorem rule_37398e1d1bef_5 (e : Evidence) :
    review check_37398e1d1bef_5 e = outcome check_37398e1d1bef_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_37398e1d1bef_5.context = .yes ∧ e.party check_37398e1d1bef_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37398e1d1bef_5.action = .yes ∧ qualification check_37398e1d1bef_5 e = .yes :=
  review_iff check_37398e1d1bef_5 e
example : tests check_37398e1d1bef_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第二十七条（节选）　精神障碍者的监护人应当根据医学建议决定住院治疗；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37398e1d1bef_27 : Rule :=
  ⟨"精神障碍者的监护人", "本分句依上下文确定的适用主体", "", "根据医学建议决定住院治疗", .duty⟩
theorem rule_37398e1d1bef_27 (e : Evidence) :
    review check_37398e1d1bef_27 e = outcome check_37398e1d1bef_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_37398e1d1bef_27.context = .yes ∧ e.party check_37398e1d1bef_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37398e1d1bef_27.action = .yes ∧ qualification check_37398e1d1bef_27 e = .yes :=
  review_iff check_37398e1d1bef_27 e
example : tests check_37398e1d1bef_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第二十八条（节选）　精神障碍者或者疑似精神障碍者有严重危害他人人身安全或者公共安全行为的，事发地公安部门应当采取保护性约束措施，依法委托对其进行精神病鉴定，并及时通知其监护人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37398e1d1bef_28 : Rule :=
  ⟨"精神障碍者或者疑似精神障碍者有严重危害他人人身安全或者公共安全行为的", "事发地公安部门", "", "采取保护性约束措施，依法委托对其进行精神病鉴定，并及时通知其监护人", .duty⟩
theorem rule_37398e1d1bef_28 (e : Evidence) :
    review check_37398e1d1bef_28 e = outcome check_37398e1d1bef_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_37398e1d1bef_28.context = .yes ∧ e.party check_37398e1d1bef_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37398e1d1bef_28.action = .yes ∧ qualification check_37398e1d1bef_28 e = .yes :=
  review_iff check_37398e1d1bef_28 e
example : tests check_37398e1d1bef_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三十条（节选）　需要为精神障碍者施行精神外科等治疗手术的，医疗机构应当组织三名以上具有主任医师职称的精神科执业医师会诊，并告知精神障碍者或者其监护人治疗手术可能产生的后果，取得其本人或者监护人的书面同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37398e1d1bef_30 : Rule :=
  ⟨"需要为精神障碍者施行精神外科等治疗手术的", "医疗机构", "", "组织三名以上具有主任医师职称的精神科执业医师会诊，并告知精神障碍者或者其监护人治疗手术可能产生的后果，取得其本人或者监护人的书面同意", .duty⟩
theorem rule_37398e1d1bef_30 (e : Evidence) :
    review check_37398e1d1bef_30 e = outcome check_37398e1d1bef_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_37398e1d1bef_30.context = .yes ∧ e.party check_37398e1d1bef_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37398e1d1bef_30.action = .yes ∧ qualification check_37398e1d1bef_30 e = .yes :=
  review_iff check_37398e1d1bef_30 e
example : tests check_37398e1d1bef_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三十三条（节选）　住院治疗的精神障碍者出院的，应当办理出院手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37398e1d1bef_33 : Rule :=
  ⟨"住院治疗的精神障碍者出院的，", "本分句依上下文确定的适用主体", "", "办理出院手续", .duty⟩
theorem rule_37398e1d1bef_33 (e : Evidence) :
    review check_37398e1d1bef_33 e = outcome check_37398e1d1bef_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_37398e1d1bef_33.context = .yes ∧ e.party check_37398e1d1bef_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37398e1d1bef_33.action = .yes ∧ qualification check_37398e1d1bef_33 e = .yes :=
  review_iff check_37398e1d1bef_33 e
example : tests check_37398e1d1bef_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三十五条（节选）　农村精神障碍者的医疗费用，应当列入新型农村合作医疗的报销范围。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37398e1d1bef_35 : Rule :=
  ⟨"农村精神障碍者的医疗费用，", "本分句依上下文确定的适用主体", "", "列入新型农村合作医疗的报销范围", .duty⟩
theorem rule_37398e1d1bef_35 (e : Evidence) :
    review check_37398e1d1bef_35 e = outcome check_37398e1d1bef_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_37398e1d1bef_35.context = .yes ∧ e.party check_37398e1d1bef_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37398e1d1bef_35.action = .yes ∧ qualification check_37398e1d1bef_35 e = .yes :=
  review_iff check_37398e1d1bef_35 e
example : tests check_37398e1d1bef_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三十六条（节选）　精神科执业医师应当提出看护的医学建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37398e1d1bef_36 : Rule :=
  ⟨"精神科执业医师", "本分句依上下文确定的适用主体", "", "提出看护的医学建议", .duty⟩
theorem rule_37398e1d1bef_36 (e : Evidence) :
    review check_37398e1d1bef_36 e = outcome check_37398e1d1bef_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_37398e1d1bef_36.context = .yes ∧ e.party check_37398e1d1bef_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37398e1d1bef_36.action = .yes ∧ qualification check_37398e1d1bef_36 e = .yes :=
  review_iff check_37398e1d1bef_36 e
example : tests check_37398e1d1bef_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第四十三条（节选）　精神卫生医疗机构和社区卫生服务中心应当指导社区精神康复机构开展精神障碍康复治疗，向精神障碍者及其监护人、近亲属普及康复知识，传授康复方法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_37398e1d1bef_43 : Rule :=
  ⟨"精神卫生医疗机构和社区卫生服务中心", "精神卫生医疗机构和社区卫生服务中心", "", "指导社区精神康复机构开展精神障碍康复治疗，向精神障碍者及其监护人、近亲属普及康复知识，传授康复方法", .duty⟩
theorem rule_37398e1d1bef_43 (e : Evidence) :
    review check_37398e1d1bef_43 e = outcome check_37398e1d1bef_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_37398e1d1bef_43.context = .yes ∧ e.party check_37398e1d1bef_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37398e1d1bef_43.action = .yes ∧ qualification check_37398e1d1bef_43 e = .yes :=
  review_iff check_37398e1d1bef_43 e
example : tests check_37398e1d1bef_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第二十七条（节选）　综合行政执法、公安机关交通管理、卫生健康管理等部门应当对菜市场、社区菜店等经营服务场所的市容环境卫生、店门招牌、跨门营业、占道经营、生活垃圾分类、道路停车、道路交通秩序、病媒生物防控等方面加强日常巡查，依法及时查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4bc445c2a98_27 : Rule :=
  ⟨"综合行政执法、公安机关交通管理、卫生健康管理等部门", "综合行政执法、公安机关交通管理、卫生健康管理等部门", "", "对菜市场、社区菜店等经营服务场所的市容环境卫生、店门招牌、跨门营业、占道经营、生活垃圾分类、道路停车、道路交通秩序、病媒生物防控等方面加强日常巡查，依法及时查处违法行为", .duty⟩
theorem rule_e4bc445c2a98_27 (e : Evidence) :
    review check_e4bc445c2a98_27 e = outcome check_e4bc445c2a98_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4bc445c2a98_27.context = .yes ∧ e.party check_e4bc445c2a98_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4bc445c2a98_27.action = .yes ∧ qualification check_e4bc445c2a98_27 e = .yes :=
  review_iff check_e4bc445c2a98_27 e
example : tests check_e4bc445c2a98_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第三十三条（节选）　沿象山港县（市）、区人民政府应当结合当地自然环境特点，在象山港沿岸建设防护林带。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28c97f0a803d_33 : Rule :=
  ⟨"沿象山港县（市）、区人民政府", "沿象山港县（市）、区人民政府", "", "结合当地自然环境特点，在象山港沿岸建设防护林带", .duty⟩
theorem rule_28c97f0a803d_33 (e : Evidence) :
    review check_28c97f0a803d_33 e = outcome check_28c97f0a803d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c97f0a803d_33.context = .yes ∧ e.party check_28c97f0a803d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c97f0a803d_33.action = .yes ∧ qualification check_28c97f0a803d_33 e = .yes :=
  review_iff check_28c97f0a803d_33 e
example : tests check_28c97f0a803d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第三十七条（节选）　申请开采海砂的，应当按照法律、法规及国家有关规定的程序报有关行政主管部门审批。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28c97f0a803d_37 : Rule :=
  ⟨"申请开采海砂的，", "本分句依上下文确定的适用主体", "", "按照法律、法规及国家有关规定的程序报有关行政主管部门审批", .duty⟩
theorem rule_28c97f0a803d_37 (e : Evidence) :
    review check_28c97f0a803d_37 e = outcome check_28c97f0a803d_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c97f0a803d_37.context = .yes ∧ e.party check_28c97f0a803d_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c97f0a803d_37.action = .yes ∧ qualification check_28c97f0a803d_37 e = .yes :=
  review_iff check_28c97f0a803d_37 e
example : tests check_28c97f0a803d_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第七条（节选）　接受遗体捐献的单位（以下简称接受单位），应当是有开展医学科研、教学业务能力的医学大专院校、医学科研单位和医疗机构，并有专门从事遗体接受工作的机构、人员和与开展遗体接受工作相适应的设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b3b24247644_7 : Rule :=
  ⟨"接受遗体捐献的单位（以下简称接受单位），", "本分句依上下文确定的适用主体", "", "是有开展医学科研、教学业务能力的医学大专院校、医学科研单位和医疗机构，并有专门从事遗体接受工作的机构、人员和与开展遗体接受工作相适应的设施", .duty⟩
theorem rule_9b3b24247644_7 (e : Evidence) :
    review check_9b3b24247644_7 e = outcome check_9b3b24247644_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b3b24247644_7.context = .yes ∧ e.party check_9b3b24247644_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b3b24247644_7.action = .yes ∧ qualification check_9b3b24247644_7 e = .yes :=
  review_iff check_9b3b24247644_7 e
example : tests check_9b3b24247644_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第二十条（节选）　有关部门对在水库集雨面积范围内开展生产建设活动占用森林植被进行审批时，应当事先征求水行政主管部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80df588a594a_20 : Rule :=
  ⟨"有关部门对在水库集雨面积范围内开展生产建设活动占用森林植被进行审批时，", "本分句依上下文确定的适用主体", "事先", "征求水行政主管部门的意见", .duty⟩
theorem rule_80df588a594a_20 (e : Evidence) :
    review check_80df588a594a_20 e = outcome check_80df588a594a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_80df588a594a_20.context = .yes ∧ e.party check_80df588a594a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80df588a594a_20.action = .yes ∧ qualification check_80df588a594a_20 e = .yes :=
  review_iff check_80df588a594a_20 e
example : tests check_80df588a594a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第十三条（节选）　公安机关交通管理部门在办理非机动车注册登记时，应当采取播放道路交通安全宣传视频、发放安全行驶宣传资料等方式，开展道路交通安全法律、法规和交通安全常识宣传活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_019cb12078a6_13 : Rule :=
  ⟨"公安机关交通管理部门在办理非机动车注册登记时，", "本分句依上下文确定的适用主体", "", "采取播放道路交通安全宣传视频、发放安全行驶宣传资料等方式，开展道路交通安全法律、法规和交通安全常识宣传活动", .duty⟩
theorem rule_019cb12078a6_13 (e : Evidence) :
    review check_019cb12078a6_13 e = outcome check_019cb12078a6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_019cb12078a6_13.context = .yes ∧ e.party check_019cb12078a6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_019cb12078a6_13.action = .yes ∧ qualification check_019cb12078a6_13 e = .yes :=
  review_iff check_019cb12078a6_13 e
example : tests check_019cb12078a6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第二十二条（节选）　当事人是无民事行为能力人、限制民事行为能力人,或者因受到强制、威吓以及年老、残疾、重病等原因无法申请人身安全保护令的,其近亲属、公安机关、民政部门、妇女联合会、村（居）民委员会、残疾人联合会、老龄工作委员会、救助管理机构等可以代为申请。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_12ca3594e2e8_22 : Rule :=
  ⟨"当事人是无民事行为能力人、限制民事行为能力人,或者因受到强制、威吓以及年老、残疾、重病等原因无法申请人身安全保护令的,其近亲属、公安机关、民政部门、妇女联合会、村（居）民委员会、残疾人联合会、老龄工作委员会、救助管理机构等", "本分句依上下文确定的适用主体", "", "代为申请", .choice⟩
theorem rule_12ca3594e2e8_22 (e : Evidence) :
    review check_12ca3594e2e8_22 e = outcome check_12ca3594e2e8_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_12ca3594e2e8_22.context = .yes ∧ e.party check_12ca3594e2e8_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12ca3594e2e8_22.action = .yes ∧ qualification check_12ca3594e2e8_22 e = .yes :=
  review_iff check_12ca3594e2e8_22 e
example : tests check_12ca3594e2e8_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
