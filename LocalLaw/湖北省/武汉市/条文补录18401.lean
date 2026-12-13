import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第三十一条（节选）　风景区管委会应当依法加强风景区内森林资源的保护管理，
首项明确行为的履行义务
-/
def check_423e666bec29_31 : Rule :=
  ⟨"风景区管委会", "本分句依上下文确定的适用主体", "依法", "加强风景区内森林资源的保护管理", .duty⟩
theorem rule_423e666bec29_31 (e : Evidence) :
    review check_423e666bec29_31 e = outcome check_423e666bec29_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_423e666bec29_31.context = .yes ∧ e.party check_423e666bec29_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423e666bec29_31.action = .yes ∧ qualification check_423e666bec29_31 e = .yes :=
  review_iff check_423e666bec29_31 e
example : tests check_423e666bec29_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二十八条（节选）　单位不按照规定为职工办理住房公积金变更登记，账户转移、封存、启封或者提取等手续，职工可以向公积金管理中心申请督促办理，
首项明确行为的选择办理
-/
def check_e181b4e11718_28 : Rule :=
  ⟨"单位不按照规定为职工办理住房公积金变更登记，账户转移、封存、启封或者提取等手续，职工", "本分句依上下文确定的适用主体", "", "向公积金管理中心申请督促办理", .choice⟩
theorem rule_e181b4e11718_28 (e : Evidence) :
    review check_e181b4e11718_28 e = outcome check_e181b4e11718_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_e181b4e11718_28.context = .yes ∧ e.party check_e181b4e11718_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e181b4e11718_28.action = .yes ∧ qualification check_e181b4e11718_28 e = .yes :=
  review_iff check_e181b4e11718_28 e
example : tests check_e181b4e11718_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第二十八条（节选）　卫生健康、医疗保障等部门应当加强基层医疗卫生机构建设，
首项明确行为的履行义务
-/
def check_44df46b30abd_28 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生健康、医疗保障等部门", "", "加强基层医疗卫生机构建设", .duty⟩
theorem rule_44df46b30abd_28 (e : Evidence) :
    review check_44df46b30abd_28 e = outcome check_44df46b30abd_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_44df46b30abd_28.context = .yes ∧ e.party check_44df46b30abd_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44df46b30abd_28.action = .yes ∧ qualification check_44df46b30abd_28 e = .yes :=
  review_iff check_44df46b30abd_28 e
example : tests check_44df46b30abd_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第三十五条（节选）　城市地下空间的开发和利用，应当符合地下空间专项规划，
首项明确行为的履行义务
-/
def check_052e8e0f0cf3_35 : Rule :=
  ⟨"城市地下空间的开发和利用，", "本分句依上下文确定的适用主体", "", "符合地下空间专项规划", .duty⟩
theorem rule_052e8e0f0cf3_35 (e : Evidence) :
    review check_052e8e0f0cf3_35 e = outcome check_052e8e0f0cf3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_052e8e0f0cf3_35.context = .yes ∧ e.party check_052e8e0f0cf3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_052e8e0f0cf3_35.action = .yes ∧ qualification check_052e8e0f0cf3_35 e = .yes :=
  review_iff check_052e8e0f0cf3_35 e
example : tests check_052e8e0f0cf3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第十三条（节选）　信访工作机构应当依法协调处理信访事项，
首项明确行为的履行义务
-/
def check_a15f76180be2_13 : Rule :=
  ⟨"本条适用范围与共同条件", "信访工作机构", "依法", "协调处理信访事项", .duty⟩
theorem rule_a15f76180be2_13 (e : Evidence) :
    review check_a15f76180be2_13 e = outcome check_a15f76180be2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a15f76180be2_13.context = .yes ∧ e.party check_a15f76180be2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a15f76180be2_13.action = .yes ∧ qualification check_a15f76180be2_13 e = .yes :=
  review_iff check_a15f76180be2_13 e
example : tests check_a15f76180be2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第二十九条（节选）　行政复议机关对当事人提出的行政复议申请，按照自愿、合法的原则对依法可以调解的事项进行调解，
首项明确行为的选择办理
-/
def check_a15f76180be2_29 : Rule :=
  ⟨"行政复议机关对当事人提出的行政复议申请，按照自愿、合法的原则对依法", "本分句依上下文确定的适用主体", "", "调解的事项进行调解", .choice⟩
theorem rule_a15f76180be2_29 (e : Evidence) :
    review check_a15f76180be2_29 e = outcome check_a15f76180be2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a15f76180be2_29.context = .yes ∧ e.party check_a15f76180be2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a15f76180be2_29.action = .yes ∧ qualification check_a15f76180be2_29 e = .yes :=
  review_iff check_a15f76180be2_29 e
example : tests check_a15f76180be2_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第三十条（节选）　工会经审会对审计涉及的相关事项，向有关单位和人员进行调查，有关单位和人员应当支持、协助，
首项明确行为的履行义务
-/
def check_c6bac84f89d1_30 : Rule :=
  ⟨"工会经审会对审计涉及的相关事项，向有关单位和人员进行调查", "有关单位和人员", "", "支持、协助", .duty⟩
theorem rule_c6bac84f89d1_30 (e : Evidence) :
    review check_c6bac84f89d1_30 e = outcome check_c6bac84f89d1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6bac84f89d1_30.context = .yes ∧ e.party check_c6bac84f89d1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6bac84f89d1_30.action = .yes ∧ qualification check_c6bac84f89d1_30 e = .yes :=
  review_iff check_c6bac84f89d1_30 e
example : tests check_c6bac84f89d1_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第六条（节选）　一切有益于经济建设、社会发展和科技进步的技术，均可以进行交易，
首项明确行为的选择办理
-/
def check_95c40482375e_6 : Rule :=
  ⟨"一切有益于经济建设、社会发展和科技进步的技术，均", "本分句依上下文确定的适用主体", "", "进行交易", .choice⟩
theorem rule_95c40482375e_6 (e : Evidence) :
    review check_95c40482375e_6 e = outcome check_95c40482375e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_95c40482375e_6.context = .yes ∧ e.party check_95c40482375e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95c40482375e_6.action = .yes ∧ qualification check_95c40482375e_6 e = .yes :=
  review_iff check_95c40482375e_6 e
example : tests check_95c40482375e_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第二十一条（节选）　学校应当加强对学生的教育和管理，
首项明确行为的履行义务
-/
def check_486b456528a5_21 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "加强对学生的教育和管理", .duty⟩
theorem rule_486b456528a5_21 (e : Evidence) :
    review check_486b456528a5_21 e = outcome check_486b456528a5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_486b456528a5_21.context = .yes ∧ e.party check_486b456528a5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486b456528a5_21.action = .yes ∧ qualification check_486b456528a5_21 e = .yes :=
  review_iff check_486b456528a5_21 e
example : tests check_486b456528a5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第十四条（节选）　经批准临时占用林地，用地单位必须采取相应的保护措施，
首项明确行为的履行义务
-/
def check_5119c85ef7da_14 : Rule :=
  ⟨"经批准临时占用林地", "用地单位", "", "采取相应的保护措施", .duty⟩
theorem rule_5119c85ef7da_14 (e : Evidence) :
    review check_5119c85ef7da_14 e = outcome check_5119c85ef7da_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5119c85ef7da_14.context = .yes ∧ e.party check_5119c85ef7da_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5119c85ef7da_14.action = .yes ∧ qualification check_5119c85ef7da_14 e = .yes :=
  review_iff check_5119c85ef7da_14 e
example : tests check_5119c85ef7da_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第十六条（节选）　农村居民建设住宅一般不得占用林地，
首项明确行为的禁止行为
-/
def check_5119c85ef7da_16 : Rule :=
  ⟨"农村居民建设住宅一般", "本分句依上下文确定的适用主体", "", "占用林地", .ban⟩
theorem rule_5119c85ef7da_16 (e : Evidence) :
    review check_5119c85ef7da_16 e = outcome check_5119c85ef7da_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_5119c85ef7da_16.context = .yes ∧ e.party check_5119c85ef7da_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5119c85ef7da_16.action = .yes ∧ qualification check_5119c85ef7da_16 e = .yes :=
  review_iff check_5119c85ef7da_16 e
example : tests check_5119c85ef7da_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第二十七条（节选）　各级人民政府和林业主管部门以及国有、集体林场和其他森林经营单位应当对森林实行科学管理和保护，
首项明确行为的履行义务
-/
def check_5119c85ef7da_27 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府和林业主管部门以及国有、集体林场和其他森林经营单位", "", "对森林实行科学管理和保护", .duty⟩
theorem rule_5119c85ef7da_27 (e : Evidence) :
    review check_5119c85ef7da_27 e = outcome check_5119c85ef7da_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5119c85ef7da_27.context = .yes ∧ e.party check_5119c85ef7da_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5119c85ef7da_27.action = .yes ∧ qualification check_5119c85ef7da_27 e = .yes :=
  review_iff check_5119c85ef7da_27 e
example : tests check_5119c85ef7da_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三十九条（节选）　市人民政府应当将重大科学技术基础设施的建设纳入年度基本建设计划，
首项明确行为的履行义务
-/
def check_7255433f243b_39 : Rule :=
  ⟨"本条适用范围与共同条件", "市人民政府", "", "将重大科学技术基础设施的建设纳入年度基本建设计划", .duty⟩
theorem rule_7255433f243b_39 (e : Evidence) :
    review check_7255433f243b_39 e = outcome check_7255433f243b_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_7255433f243b_39.context = .yes ∧ e.party check_7255433f243b_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7255433f243b_39.action = .yes ∧ qualification check_7255433f243b_39 e = .yes :=
  review_iff check_7255433f243b_39 e
example : tests check_7255433f243b_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第三条（节选）　开展预防职务犯罪工作，必须依法进行，
首项明确行为的履行义务
-/
def check_2017ff9a155f_3 : Rule :=
  ⟨"开展预防职务犯罪工作，", "本分句依上下文确定的适用主体", "", "依法进行", .duty⟩
theorem rule_2017ff9a155f_3 (e : Evidence) :
    review check_2017ff9a155f_3 e = outcome check_2017ff9a155f_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2017ff9a155f_3.context = .yes ∧ e.party check_2017ff9a155f_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2017ff9a155f_3.action = .yes ∧ qualification check_2017ff9a155f_3 e = .yes :=
  review_iff check_2017ff9a155f_3 e
example : tests check_2017ff9a155f_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
