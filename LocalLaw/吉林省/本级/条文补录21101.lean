import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第六条（节选）　省人民政府和有关的市（州）、县（市、区）人民政府通过财政支持、金融、科技、人才扶持以及产业政策引导，支持人参产业高质量发展。
鼓励和支持措施的记录
-/
def check_2e4d9cf7473b_6 : Rule :=
  ⟨"省人民政府和有关的市（州）、县（市、区）人民政府通过财政支持、金融、科技、人才扶持以及产业政策引导，", ["支持"], "人参产业高质量发展"⟩
theorem rule_2e4d9cf7473b_6 (e : Evidence) (f : String → Fact) :
    ((review check_2e4d9cf7473b_6 e).1 = .recorded ↔
      check_2e4d9cf7473b_6.verbs ≠ [] ∧ e.scope check_2e4d9cf7473b_6.context = .yes ∧
      e.sameSubject check_2e4d9cf7473b_6.subject = .yes ∧
      ∀ v ∈ check_2e4d9cf7473b_6.verbs, e.measure v check_2e4d9cf7473b_6.subject = .yes) ∧
    review check_2e4d9cf7473b_6 {e with outcome := f} = ((review check_2e4d9cf7473b_6 e).1, f check_2e4d9cf7473b_6.subject) :=
  ⟨recorded_iff check_2e4d9cf7473b_6 e, outcome_independent check_2e4d9cf7473b_6 e f⟩
example : tests check_2e4d9cf7473b_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第五条（节选）　常委会组成人员要坚持宪法至上，坚决维护宪法权威和尊严，弘扬宪法精神，积极参加宪法学习宣传活动，做宪法的忠实崇尚者、自觉遵守者、坚定捍卫者。
地方治理明确措施的记录
-/
def check_f9c75906eda6_5 : Rule :=
  ⟨"常委会组成人员要坚持宪法至上，坚决维护宪法权威和尊严，", ["弘扬"], "宪法精神"⟩
theorem rule_f9c75906eda6_5 (e : Evidence) (f : String → Fact) :
    ((review check_f9c75906eda6_5 e).1 = .recorded ↔
      check_f9c75906eda6_5.verbs ≠ [] ∧ e.scope check_f9c75906eda6_5.context = .yes ∧
      e.sameSubject check_f9c75906eda6_5.subject = .yes ∧
      ∀ v ∈ check_f9c75906eda6_5.verbs, e.measure v check_f9c75906eda6_5.subject = .yes) ∧
    review check_f9c75906eda6_5 {e with outcome := f} = ((review check_f9c75906eda6_5 e).1, f check_f9c75906eda6_5.subject) :=
  ⟨recorded_iff check_f9c75906eda6_5 e, outcome_independent check_f9c75906eda6_5 e f⟩
example : tests check_f9c75906eda6_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第六条（节选）　常委会组成人员要始终围绕中心、服务大局、突出重点，紧紧围绕省委贯彻党中央重大决策部署，认真履行法定职责，积极推进法治吉林建设,为在中国式现代化进程中推动吉林全面振兴取得新突破贡献力量。
地方治理明确措施的记录
-/
def check_f9c75906eda6_6 : Rule :=
  ⟨"常委会组成人员要始终围绕中心、服务大局、突出重点，紧紧围绕省委贯彻党中央重大决策部署，认真履行法定职责，积极", ["推进"], "法治吉林建设,为在中国式现代化进程中推动吉林全面振兴取得新突破贡献力量"⟩
theorem rule_f9c75906eda6_6 (e : Evidence) (f : String → Fact) :
    ((review check_f9c75906eda6_6 e).1 = .recorded ↔
      check_f9c75906eda6_6.verbs ≠ [] ∧ e.scope check_f9c75906eda6_6.context = .yes ∧
      e.sameSubject check_f9c75906eda6_6.subject = .yes ∧
      ∀ v ∈ check_f9c75906eda6_6.verbs, e.measure v check_f9c75906eda6_6.subject = .yes) ∧
    review check_f9c75906eda6_6 {e with outcome := f} = ((review check_f9c75906eda6_6 e).1, f check_f9c75906eda6_6.subject) :=
  ⟨recorded_iff check_f9c75906eda6_6 e, outcome_independent check_f9c75906eda6_6 e f⟩
example : tests check_f9c75906eda6_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第十六条（节选）　参加专门委员会的常委会组成人员，要积极从事专门委员会的工作，遵守专门委员会的工作制度和有关规定。
地方治理明确措施的记录
-/
def check_f9c75906eda6_16 : Rule :=
  ⟨"参加专门委员会的常委会组成人员，要积极从事专门委员会的工作，", ["遵守"], "专门委员会的工作制度和有关规定"⟩
theorem rule_f9c75906eda6_16 (e : Evidence) (f : String → Fact) :
    ((review check_f9c75906eda6_16 e).1 = .recorded ↔
      check_f9c75906eda6_16.verbs ≠ [] ∧ e.scope check_f9c75906eda6_16.context = .yes ∧
      e.sameSubject check_f9c75906eda6_16.subject = .yes ∧
      ∀ v ∈ check_f9c75906eda6_16.verbs, e.measure v check_f9c75906eda6_16.subject = .yes) ∧
    review check_f9c75906eda6_16 {e with outcome := f} = ((review check_f9c75906eda6_16 e).1, f check_f9c75906eda6_16.subject) :=
  ⟨recorded_iff check_f9c75906eda6_16 e, outcome_independent check_f9c75906eda6_16 e f⟩
example : tests check_f9c75906eda6_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881f24f0784e78
原文节选
第二十条（节选）　常委会组成人员在外事活动中，要模范遵守外事纪律，维护国家尊严和利益。
地方治理明确措施的记录
-/
def check_f9c75906eda6_20 : Rule :=
  ⟨"常委会组成人员在外事活动中，要模范遵守外事纪律，", ["维护"], "国家尊严和利益"⟩
theorem rule_f9c75906eda6_20 (e : Evidence) (f : String → Fact) :
    ((review check_f9c75906eda6_20 e).1 = .recorded ↔
      check_f9c75906eda6_20.verbs ≠ [] ∧ e.scope check_f9c75906eda6_20.context = .yes ∧
      e.sameSubject check_f9c75906eda6_20.subject = .yes ∧
      ∀ v ∈ check_f9c75906eda6_20.verbs, e.measure v check_f9c75906eda6_20.subject = .yes) ∧
    review check_f9c75906eda6_20 {e with outcome := f} = ((review check_f9c75906eda6_20 e).1, f check_f9c75906eda6_20.subject) :=
  ⟨recorded_iff check_f9c75906eda6_20 e, outcome_independent check_f9c75906eda6_20 e f⟩
example : tests check_f9c75906eda6_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第三十七条（节选）　通过多种方式宣传代表建议、批评和意见办理工作，激发代表履职热情，鼓励承办单位积极作为，展示全过程人民民主的生动实践。
鼓励和支持措施的记录
-/
def check_94d34cf9a1e6_37 : Rule :=
  ⟨"通过多种方式宣传代表建议、批评和意见办理工作，激发代表履职热情，", ["鼓励"], "承办单位积极作为"⟩
theorem rule_94d34cf9a1e6_37 (e : Evidence) (f : String → Fact) :
    ((review check_94d34cf9a1e6_37 e).1 = .recorded ↔
      check_94d34cf9a1e6_37.verbs ≠ [] ∧ e.scope check_94d34cf9a1e6_37.context = .yes ∧
      e.sameSubject check_94d34cf9a1e6_37.subject = .yes ∧
      ∀ v ∈ check_94d34cf9a1e6_37.verbs, e.measure v check_94d34cf9a1e6_37.subject = .yes) ∧
    review check_94d34cf9a1e6_37 {e with outcome := f} = ((review check_94d34cf9a1e6_37 e).1, f check_94d34cf9a1e6_37.subject) :=
  ⟨recorded_iff check_94d34cf9a1e6_37 e, outcome_independent check_94d34cf9a1e6_37 e f⟩
example : tests check_94d34cf9a1e6_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二条（节选）　主任会议坚持党对人大工作的全面领导，坚持以习近平新时代中国特色社会主义思想为指导，深入学习贯彻习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持和发展全过程人民民主，依法履行职责、开展工作。
方针原则的适用记录
-/
def check_896b435b3e96_2 : Rule :=
  ⟨"主任会议坚持党对人大工作的全面领导，坚持以习近平新时代中国特色社会主义思想为指导，深入学习", ["贯彻"], "习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想"⟩
theorem rule_896b435b3e96_2 (e : Evidence) (f : String → Fact) :
    ((review check_896b435b3e96_2 e).1 = .recorded ↔
      check_896b435b3e96_2.verbs ≠ [] ∧ e.scope check_896b435b3e96_2.context = .yes ∧
      e.sameSubject check_896b435b3e96_2.subject = .yes ∧
      ∀ v ∈ check_896b435b3e96_2.verbs, e.measure v check_896b435b3e96_2.subject = .yes) ∧
    review check_896b435b3e96_2 {e with outcome := f} = ((review check_896b435b3e96_2 e).1, f check_896b435b3e96_2.subject) :=
  ⟨recorded_iff check_896b435b3e96_2 e, outcome_independent check_896b435b3e96_2 e f⟩
example : tests check_896b435b3e96_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第三条（节选）　省人民代表大会常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_f38deb8c9401_3 : Rule :=
  ⟨"省人民代表大会常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_f38deb8c9401_3 (e : Evidence) (f : String → Fact) :
    ((review check_f38deb8c9401_3 e).1 = .recorded ↔
      check_f38deb8c9401_3.verbs ≠ [] ∧ e.scope check_f38deb8c9401_3.context = .yes ∧
      e.sameSubject check_f38deb8c9401_3.subject = .yes ∧
      ∀ v ∈ check_f38deb8c9401_3.verbs, e.measure v check_f38deb8c9401_3.subject = .yes) ∧
    review check_f38deb8c9401_3 {e with outcome := f} = ((review check_f38deb8c9401_3 e).1, f check_f38deb8c9401_3.subject) :=
  ⟨recorded_iff check_f38deb8c9401_3 e, outcome_independent check_f38deb8c9401_3 e f⟩
example : tests check_f38deb8c9401_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第十一条（节选）　省人民政府运用创业投资引导基金，引导社会资本创办创业投资企业,发展股权投资基金，支持中小企业发展。
鼓励和支持措施的记录
-/
def check_29f2b5dcb97a_11 : Rule :=
  ⟨"省人民政府运用创业投资引导基金，", ["引导"], "社会资本创办创业投资企业,发展股权投资基金"⟩
theorem rule_29f2b5dcb97a_11 (e : Evidence) (f : String → Fact) :
    ((review check_29f2b5dcb97a_11 e).1 = .recorded ↔
      check_29f2b5dcb97a_11.verbs ≠ [] ∧ e.scope check_29f2b5dcb97a_11.context = .yes ∧
      e.sameSubject check_29f2b5dcb97a_11.subject = .yes ∧
      ∀ v ∈ check_29f2b5dcb97a_11.verbs, e.measure v check_29f2b5dcb97a_11.subject = .yes) ∧
    review check_29f2b5dcb97a_11 {e with outcome := f} = ((review check_29f2b5dcb97a_11 e).1, f check_29f2b5dcb97a_11.subject) :=
  ⟨recorded_iff check_29f2b5dcb97a_11 e, outcome_independent check_29f2b5dcb97a_11 e f⟩
example : tests check_29f2b5dcb97a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第二十三条（节选）　农村水利工程建设逐步实行项目法人责任制、工程招投标制、建设监理制。
地方治理明确措施的记录
-/
def check_0499cfb75e65_23 : Rule :=
  ⟨"农村水利工程建设逐步", ["实行"], "项目法人责任制、工程招投标制、建设监理制"⟩
theorem rule_0499cfb75e65_23 (e : Evidence) (f : String → Fact) :
    ((review check_0499cfb75e65_23 e).1 = .recorded ↔
      check_0499cfb75e65_23.verbs ≠ [] ∧ e.scope check_0499cfb75e65_23.context = .yes ∧
      e.sameSubject check_0499cfb75e65_23.subject = .yes ∧
      ∀ v ∈ check_0499cfb75e65_23.verbs, e.measure v check_0499cfb75e65_23.subject = .yes) ∧
    review check_0499cfb75e65_23 {e with outcome := f} = ((review check_0499cfb75e65_23 e).1, f check_0499cfb75e65_23.subject) :=
  ⟨recorded_iff check_0499cfb75e65_23 e, outcome_independent check_0499cfb75e65_23 e f⟩
example : tests check_0499cfb75e65_23 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二十七条（节选）　严格执行财务制度和现金管理制度，建立健全开支审批制度，严格审批手续，保障货币资金的安全与完整。
地方治理明确措施的记录
-/
def check_4837add5bd72_27 : Rule :=
  ⟨"严格", ["执行"], "财务制度和现金管理制度"⟩
theorem rule_4837add5bd72_27 (e : Evidence) (f : String → Fact) :
    ((review check_4837add5bd72_27 e).1 = .recorded ↔
      check_4837add5bd72_27.verbs ≠ [] ∧ e.scope check_4837add5bd72_27.context = .yes ∧
      e.sameSubject check_4837add5bd72_27.subject = .yes ∧
      ∀ v ∈ check_4837add5bd72_27.verbs, e.measure v check_4837add5bd72_27.subject = .yes) ∧
    review check_4837add5bd72_27 {e with outcome := f} = ((review check_4837add5bd72_27 e).1, f check_4837add5bd72_27.subject) :=
  ⟨recorded_iff check_4837add5bd72_27 e, outcome_independent check_4837add5bd72_27 e f⟩
example : tests check_4837add5bd72_27 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第四十二条（节选）　从事种植、养殖以及农产品初加工、仓储、冷藏的农民专业合作社，享受优惠用电政策，执行农业生产用电价格标准。
地方治理明确措施的记录
-/
def check_9b3e29d2d188_42 : Rule :=
  ⟨"从事种植、养殖以及农产品初加工、仓储、冷藏的农民专业合作社，享受优惠用电政策，", ["执行"], "农业生产用电价格标准"⟩
theorem rule_9b3e29d2d188_42 (e : Evidence) (f : String → Fact) :
    ((review check_9b3e29d2d188_42 e).1 = .recorded ↔
      check_9b3e29d2d188_42.verbs ≠ [] ∧ e.scope check_9b3e29d2d188_42.context = .yes ∧
      e.sameSubject check_9b3e29d2d188_42.subject = .yes ∧
      ∀ v ∈ check_9b3e29d2d188_42.verbs, e.measure v check_9b3e29d2d188_42.subject = .yes) ∧
    review check_9b3e29d2d188_42 {e with outcome := f} = ((review check_9b3e29d2d188_42 e).1, f check_9b3e29d2d188_42.subject) :=
  ⟨recorded_iff check_9b3e29d2d188_42 e, outcome_independent check_9b3e29d2d188_42 e f⟩
example : tests check_9b3e29d2d188_42 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第六条（节选）　各级工会帮助、指导劳动者与用人单位订立和履行劳动合同，对用人单位履行劳动合同情况进行监督，依法维护劳动者的合法权益。
地方治理明确措施的记录
-/
def check_3d8c3a79e706_6 : Rule :=
  ⟨"各级工会帮助、指导劳动者与用人单位订立和履行劳动合同，对用人单位履行劳动合同情况进行监督，依法", ["维护"], "劳动者的合法权益"⟩
theorem rule_3d8c3a79e706_6 (e : Evidence) (f : String → Fact) :
    ((review check_3d8c3a79e706_6 e).1 = .recorded ↔
      check_3d8c3a79e706_6.verbs ≠ [] ∧ e.scope check_3d8c3a79e706_6.context = .yes ∧
      e.sameSubject check_3d8c3a79e706_6.subject = .yes ∧
      ∀ v ∈ check_3d8c3a79e706_6.verbs, e.measure v check_3d8c3a79e706_6.subject = .yes) ∧
    review check_3d8c3a79e706_6 {e with outcome := f} = ((review check_3d8c3a79e706_6 e).1, f check_3d8c3a79e706_6.subject) :=
  ⟨recorded_iff check_3d8c3a79e706_6 e, outcome_independent check_3d8c3a79e706_6 e f⟩
example : tests check_3d8c3a79e706_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第十五条（节选）　用于公共场所的题词和用于招牌的手书字，提倡使用规范汉字。
鼓励和支持措施的记录
-/
def check_df63dd0f45c9_15 : Rule :=
  ⟨"用于公共场所的题词和用于招牌的手书字，", ["提倡"], "使用规范汉字"⟩
theorem rule_df63dd0f45c9_15 (e : Evidence) (f : String → Fact) :
    ((review check_df63dd0f45c9_15 e).1 = .recorded ↔
      check_df63dd0f45c9_15.verbs ≠ [] ∧ e.scope check_df63dd0f45c9_15.context = .yes ∧
      e.sameSubject check_df63dd0f45c9_15.subject = .yes ∧
      ∀ v ∈ check_df63dd0f45c9_15.verbs, e.measure v check_df63dd0f45c9_15.subject = .yes) ∧
    review check_df63dd0f45c9_15 {e with outcome := f} = ((review check_df63dd0f45c9_15 e).1, f check_df63dd0f45c9_15.subject) :=
  ⟨recorded_iff check_df63dd0f45c9_15 e, outcome_independent check_df63dd0f45c9_15 e f⟩
example : tests check_df63dd0f45c9_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第八条（节选）　本省各级归国华侨联合会代表本行政区域内归侨、侨眷的利益，依法维护归侨、侨眷的合法权益。
地方治理明确措施的记录
-/
def check_76896c41a232_8 : Rule :=
  ⟨"本省各级归国华侨联合会代表本行政区域内归侨、侨眷的利益，依法", ["维护"], "归侨、侨眷的合法权益"⟩
theorem rule_76896c41a232_8 (e : Evidence) (f : String → Fact) :
    ((review check_76896c41a232_8 e).1 = .recorded ↔
      check_76896c41a232_8.verbs ≠ [] ∧ e.scope check_76896c41a232_8.context = .yes ∧
      e.sameSubject check_76896c41a232_8.subject = .yes ∧
      ∀ v ∈ check_76896c41a232_8.verbs, e.measure v check_76896c41a232_8.subject = .yes) ∧
    review check_76896c41a232_8 {e with outcome := f} = ((review check_76896c41a232_8 e).1, f check_76896c41a232_8.subject) :=
  ⟨recorded_iff check_76896c41a232_8 e, outcome_independent check_76896c41a232_8 e f⟩
example : tests check_76896c41a232_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第三十五条（节选）　各级人民代表大会和县级以上各级人民代表大会常务委员会在本行政区域内保证本办法的实施，保障村民依法行使自治权利。
地方治理明确措施的记录
-/
def check_0b03233960e6_35 : Rule :=
  ⟨"各级人民代表大会和县级以上各级人民代表大会常务委员会在本行政区域内保证本办法的实施，", ["保障"], "村民依法行使自治权利"⟩
theorem rule_0b03233960e6_35 (e : Evidence) (f : String → Fact) :
    ((review check_0b03233960e6_35 e).1 = .recorded ↔
      check_0b03233960e6_35.verbs ≠ [] ∧ e.scope check_0b03233960e6_35.context = .yes ∧
      e.sameSubject check_0b03233960e6_35.subject = .yes ∧
      ∀ v ∈ check_0b03233960e6_35.verbs, e.measure v check_0b03233960e6_35.subject = .yes) ∧
    review check_0b03233960e6_35 {e with outcome := f} = ((review check_0b03233960e6_35 e).1, f check_0b03233960e6_35.subject) :=
  ⟨recorded_iff check_0b03233960e6_35 e, outcome_independent check_0b03233960e6_35 e f⟩
example : tests check_0b03233960e6_35 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第三条（节选）　家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，弘扬中华民族优秀传统文化、革命文化、社会主义先进文化，促进未成年人健康成长。
地方治理明确措施的记录
-/
def check_2c2c9f7ed72f_3 : Rule :=
  ⟨"家庭教育以立德树人为根本任务，培育和践行社会主义核心价值观，", ["弘扬"], "中华民族优秀传统文化、革命文化、社会主义先进文化"⟩
theorem rule_2c2c9f7ed72f_3 (e : Evidence) (f : String → Fact) :
    ((review check_2c2c9f7ed72f_3 e).1 = .recorded ↔
      check_2c2c9f7ed72f_3.verbs ≠ [] ∧ e.scope check_2c2c9f7ed72f_3.context = .yes ∧
      e.sameSubject check_2c2c9f7ed72f_3.subject = .yes ∧
      ∀ v ∈ check_2c2c9f7ed72f_3.verbs, e.measure v check_2c2c9f7ed72f_3.subject = .yes) ∧
    review check_2c2c9f7ed72f_3 {e with outcome := f} = ((review check_2c2c9f7ed72f_3 e).1, f check_2c2c9f7ed72f_3.subject) :=
  ⟨recorded_iff check_2c2c9f7ed72f_3 e, outcome_independent check_2c2c9f7ed72f_3 e f⟩
example : tests check_2c2c9f7ed72f_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第五条（节选）　未成年人的父母或者其他监护人负责实施家庭教育。
地方治理明确措施的记录
-/
def check_2c2c9f7ed72f_5 : Rule :=
  ⟨"未成年人的父母或者其他监护人负责", ["实施"], "家庭教育"⟩
theorem rule_2c2c9f7ed72f_5 (e : Evidence) (f : String → Fact) :
    ((review check_2c2c9f7ed72f_5 e).1 = .recorded ↔
      check_2c2c9f7ed72f_5.verbs ≠ [] ∧ e.scope check_2c2c9f7ed72f_5.context = .yes ∧
      e.sameSubject check_2c2c9f7ed72f_5.subject = .yes ∧
      ∀ v ∈ check_2c2c9f7ed72f_5.verbs, e.measure v check_2c2c9f7ed72f_5.subject = .yes) ∧
    review check_2c2c9f7ed72f_5 {e with outcome := f} = ((review check_2c2c9f7ed72f_5 e).1, f check_2c2c9f7ed72f_5.subject) :=
  ⟨recorded_iff check_2c2c9f7ed72f_5 e, outcome_independent check_2c2c9f7ed72f_5 e f⟩
example : tests check_2c2c9f7ed72f_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第十八条（节选）　公安机关、人民检察院、人民法院和司法行政部门在法定职责范围内，参与、配合和支持家庭教育指导服务体系建设，开展“法治进校园”活动，推进法治副校长实质化履行责任，运用以案释法、模拟法庭等方式开展法治教育和法治实践活动；
地方治理明确措施的记录
-/
def check_2c2c9f7ed72f_18 : Rule :=
  ⟨"公安机关、人民检察院、人民法院和司法行政部门在法定职责范围内，参与、配合和支持家庭教育指导服务体系建设，", ["开展"], "“法治进校园”活动"⟩
theorem rule_2c2c9f7ed72f_18 (e : Evidence) (f : String → Fact) :
    ((review check_2c2c9f7ed72f_18 e).1 = .recorded ↔
      check_2c2c9f7ed72f_18.verbs ≠ [] ∧ e.scope check_2c2c9f7ed72f_18.context = .yes ∧
      e.sameSubject check_2c2c9f7ed72f_18.subject = .yes ∧
      ∀ v ∈ check_2c2c9f7ed72f_18.verbs, e.measure v check_2c2c9f7ed72f_18.subject = .yes) ∧
    review check_2c2c9f7ed72f_18 {e with outcome := f} = ((review check_2c2c9f7ed72f_18 e).1, f check_2c2c9f7ed72f_18.subject) :=
  ⟨recorded_iff check_2c2c9f7ed72f_18 e, outcome_independent check_2c2c9f7ed72f_18 e f⟩
example : tests check_2c2c9f7ed72f_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第四十条（节选）　施工图审查实行综合考评制度。
地方治理明确措施的记录
-/
def check_35b941641280_40 : Rule :=
  ⟨"施工图审查", ["实行"], "综合考评制度"⟩
theorem rule_35b941641280_40 (e : Evidence) (f : String → Fact) :
    ((review check_35b941641280_40 e).1 = .recorded ↔
      check_35b941641280_40.verbs ≠ [] ∧ e.scope check_35b941641280_40.context = .yes ∧
      e.sameSubject check_35b941641280_40.subject = .yes ∧
      ∀ v ∈ check_35b941641280_40.verbs, e.measure v check_35b941641280_40.subject = .yes) ∧
    review check_35b941641280_40 {e with outcome := f} = ((review check_35b941641280_40 e).1, f check_35b941641280_40.subject) :=
  ⟨recorded_iff check_35b941641280_40 e, outcome_independent check_35b941641280_40 e f⟩
example : tests check_35b941641280_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第十三条（节选）　学校要加强对师生员工的爱校教育，建立保护校园、校舍的各项规章制度。
地方治理明确措施的记录
-/
def check_de1b0fa35d92_13 : Rule :=
  ⟨"学校要加强对师生员工的爱校教育，", ["建立"], "保护校园、校舍的各项规章制度"⟩
theorem rule_de1b0fa35d92_13 (e : Evidence) (f : String → Fact) :
    ((review check_de1b0fa35d92_13 e).1 = .recorded ↔
      check_de1b0fa35d92_13.verbs ≠ [] ∧ e.scope check_de1b0fa35d92_13.context = .yes ∧
      e.sameSubject check_de1b0fa35d92_13.subject = .yes ∧
      ∀ v ∈ check_de1b0fa35d92_13.verbs, e.measure v check_de1b0fa35d92_13.subject = .yes) ∧
    review check_de1b0fa35d92_13 {e with outcome := f} = ((review check_de1b0fa35d92_13 e).1, f check_de1b0fa35d92_13.subject) :=
  ⟨recorded_iff check_de1b0fa35d92_13 e, outcome_independent check_de1b0fa35d92_13 e f⟩
example : tests check_de1b0fa35d92_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第二十二条（节选）　国营林业局、国营林场在完成培育森林、木材生产和综合利用等林业生产任务的同时，应积极发展多种经营。
地方治理明确措施的记录
-/
def check_686679d1da66_22 : Rule :=
  ⟨"国营林业局、国营林场在完成培育森林、木材生产和综合利用等林业生产任务的同时，应积极", ["发展"], "多种经营"⟩
theorem rule_686679d1da66_22 (e : Evidence) (f : String → Fact) :
    ((review check_686679d1da66_22 e).1 = .recorded ↔
      check_686679d1da66_22.verbs ≠ [] ∧ e.scope check_686679d1da66_22.context = .yes ∧
      e.sameSubject check_686679d1da66_22.subject = .yes ∧
      ∀ v ∈ check_686679d1da66_22.verbs, e.measure v check_686679d1da66_22.subject = .yes) ∧
    review check_686679d1da66_22 {e with outcome := f} = ((review check_686679d1da66_22 e).1, f check_686679d1da66_22.subject) :=
  ⟨recorded_iff check_686679d1da66_22 e, outcome_independent check_686679d1da66_22 e f⟩
example : tests check_686679d1da66_22 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第十九条（节选）　深入开展中国共产党史、新中国史、改革开放史、社会主义发展史、中华民族发展史宣传教育，引导各族群众牢固树立正确的国家观、历史观、民族观、文化观、宗教观。
鼓励和支持措施的记录
-/
def check_a981f432ac65_19 : Rule :=
  ⟨"深入开展中国共产党史、新中国史、改革开放史、社会主义发展史、中华民族发展史宣传教育，", ["引导"], "各族群众牢固树立正确的国家观、历史观、民族观、文化观、宗教观"⟩
theorem rule_a981f432ac65_19 (e : Evidence) (f : String → Fact) :
    ((review check_a981f432ac65_19 e).1 = .recorded ↔
      check_a981f432ac65_19.verbs ≠ [] ∧ e.scope check_a981f432ac65_19.context = .yes ∧
      e.sameSubject check_a981f432ac65_19.subject = .yes ∧
      ∀ v ∈ check_a981f432ac65_19.verbs, e.measure v check_a981f432ac65_19.subject = .yes) ∧
    review check_a981f432ac65_19 {e with outcome := f} = ((review check_a981f432ac65_19 e).1, f check_a981f432ac65_19.subject) :=
  ⟨recorded_iff check_a981f432ac65_19 e, outcome_independent check_a981f432ac65_19 e f⟩
example : tests check_a981f432ac65_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第三十八条（节选）　贯彻新发展理念，支持民族地区全面深化改革开放、全面融入全省发展战略、提升自我发展能力，加快民族地区高质量发展，推进各民族共同富裕，推动各民族共同迈向社会主义现代化。
方针原则的适用记录
-/
def check_a981f432ac65_38 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["贯彻"], "新发展理念"⟩
theorem rule_a981f432ac65_38 (e : Evidence) (f : String → Fact) :
    ((review check_a981f432ac65_38 e).1 = .recorded ↔
      check_a981f432ac65_38.verbs ≠ [] ∧ e.scope check_a981f432ac65_38.context = .yes ∧
      e.sameSubject check_a981f432ac65_38.subject = .yes ∧
      ∀ v ∈ check_a981f432ac65_38.verbs, e.measure v check_a981f432ac65_38.subject = .yes) ∧
    review check_a981f432ac65_38 {e with outcome := f} = ((review check_a981f432ac65_38 e).1, f check_a981f432ac65_38.subject) :=
  ⟨recorded_iff check_a981f432ac65_38 e, outcome_independent check_a981f432ac65_38 e f⟩
example : tests check_a981f432ac65_38 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第五十七条（节选）　有关行业协会商会依照法律、法规和章程，代表行业和会员向有关部门反映民营经济组织及其经营者的意见建议与合理诉求，为民营经济组织及其经营者提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理等方面的服务，研究制定自律规约，规范会员生产和经营行为，引导民营经济组织诚实守信、有序竞争。
鼓励和支持措施的记录
-/
def check_18a634f3a76b_57 : Rule :=
  ⟨"有关行业协会商会依照法律、法规和章程，代表行业和会员向有关部门反映民营经济组织及其经营者的意见建议与合理诉求，为民营经济组织及其经营者提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理等方面的服务，研究制定自律规约，规范会员生产和经营行为，", ["引导"], "民营经济组织诚实守信、有序竞争"⟩
theorem rule_18a634f3a76b_57 (e : Evidence) (f : String → Fact) :
    ((review check_18a634f3a76b_57 e).1 = .recorded ↔
      check_18a634f3a76b_57.verbs ≠ [] ∧ e.scope check_18a634f3a76b_57.context = .yes ∧
      e.sameSubject check_18a634f3a76b_57.subject = .yes ∧
      ∀ v ∈ check_18a634f3a76b_57.verbs, e.measure v check_18a634f3a76b_57.subject = .yes) ∧
    review check_18a634f3a76b_57 {e with outcome := f} = ((review check_18a634f3a76b_57 e).1, f check_18a634f3a76b_57.subject) :=
  ⟨recorded_iff check_18a634f3a76b_57 e, outcome_independent check_18a634f3a76b_57 e f⟩
example : tests check_18a634f3a76b_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第三条（节选）　法律援助是国家建立的保障经济困难公民和特殊案件当事人获得必要的法律咨询、代理、刑事辩护等无偿法律服务，维护当事人合法权益、维护法律正确实施、维护社会公平正义的一项重要法律制度。
地方治理明确措施的记录
-/
def check_b04da6b8ebff_3 : Rule :=
  ⟨"法律援助是国家建立的保障经济困难公民和特殊案件当事人获得必要的法律咨询、代理、刑事辩护等无偿法律服务，", ["维护"], "当事人合法权益、维护法律正确实施、维护社会公平正义的一项重要法律制度"⟩
theorem rule_b04da6b8ebff_3 (e : Evidence) (f : String → Fact) :
    ((review check_b04da6b8ebff_3 e).1 = .recorded ↔
      check_b04da6b8ebff_3.verbs ≠ [] ∧ e.scope check_b04da6b8ebff_3.context = .yes ∧
      e.sameSubject check_b04da6b8ebff_3.subject = .yes ∧
      ∀ v ∈ check_b04da6b8ebff_3.verbs, e.measure v check_b04da6b8ebff_3.subject = .yes) ∧
    review check_b04da6b8ebff_3 {e with outcome := f} = ((review check_b04da6b8ebff_3 e).1, f check_b04da6b8ebff_3.subject) :=
  ⟨recorded_iff check_b04da6b8ebff_3 e, outcome_independent check_b04da6b8ebff_3 e f⟩
example : tests check_b04da6b8ebff_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第八条（节选）　加强与其他省份在知识产权保护和促进领域的交流协作，推进专家智库、数据信息、服务机构等资源共享，建立健全案件线索移送、协同调查取证、协助执行等工作机制。
地方治理明确措施的记录
-/
def check_ac3a896e93af_8 : Rule :=
  ⟨"加强与其他省份在知识产权保护和促进领域的交流协作，推进专家智库、数据信息、服务机构等资源共享，", ["建立"], "健全案件线索移送、协同调查取证、协助执行等工作机制"⟩
theorem rule_ac3a896e93af_8 (e : Evidence) (f : String → Fact) :
    ((review check_ac3a896e93af_8 e).1 = .recorded ↔
      check_ac3a896e93af_8.verbs ≠ [] ∧ e.scope check_ac3a896e93af_8.context = .yes ∧
      e.sameSubject check_ac3a896e93af_8.subject = .yes ∧
      ∀ v ∈ check_ac3a896e93af_8.verbs, e.measure v check_ac3a896e93af_8.subject = .yes) ∧
    review check_ac3a896e93af_8 {e with outcome := f} = ((review check_ac3a896e93af_8 e).1, f check_ac3a896e93af_8.subject) :=
  ⟨recorded_iff check_ac3a896e93af_8 e, outcome_independent check_ac3a896e93af_8 e f⟩
example : tests check_ac3a896e93af_8 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第六条（节选）　对举报人的个人信息予以保密，保护举报人的人身安全。
地方治理明确措施的记录
-/
def check_d544f69c1a05_6 : Rule :=
  ⟨"对举报人的个人信息予以保密，", ["保护"], "举报人的人身安全"⟩
theorem rule_d544f69c1a05_6 (e : Evidence) (f : String → Fact) :
    ((review check_d544f69c1a05_6 e).1 = .recorded ↔
      check_d544f69c1a05_6.verbs ≠ [] ∧ e.scope check_d544f69c1a05_6.context = .yes ∧
      e.sameSubject check_d544f69c1a05_6.subject = .yes ∧
      ∀ v ∈ check_d544f69c1a05_6.verbs, e.measure v check_d544f69c1a05_6.subject = .yes) ∧
    review check_d544f69c1a05_6 {e with outcome := f} = ((review check_d544f69c1a05_6 e).1, f check_d544f69c1a05_6.subject) :=
  ⟨recorded_iff check_d544f69c1a05_6 e, outcome_independent check_d544f69c1a05_6 e f⟩
example : tests check_d544f69c1a05_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第十五条（节选）　科协接受各级人民政府的委托，对科学技术和经济社会发展计划、重大建设项目等，开展科学论证和决策咨询，提出意见和建议。
地方治理明确措施的记录
-/
def check_574836463789_15 : Rule :=
  ⟨"科协接受各级人民政府的委托，对科学技术和经济社会发展计划、重大建设项目等，", ["开展"], "科学论证和决策咨询"⟩
theorem rule_574836463789_15 (e : Evidence) (f : String → Fact) :
    ((review check_574836463789_15 e).1 = .recorded ↔
      check_574836463789_15.verbs ≠ [] ∧ e.scope check_574836463789_15.context = .yes ∧
      e.sameSubject check_574836463789_15.subject = .yes ∧
      ∀ v ∈ check_574836463789_15.verbs, e.measure v check_574836463789_15.subject = .yes) ∧
    review check_574836463789_15 {e with outcome := f} = ((review check_574836463789_15 e).1, f check_574836463789_15.subject) :=
  ⟨recorded_iff check_574836463789_15 e, outcome_independent check_574836463789_15 e f⟩
example : tests check_574836463789_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第二十条（节选）　建立和完善科研攻关协调机制，围绕经济社会发展需求，加强战略性引导和前瞻性部署，推进重点领域项目、人才、基地、资金一体化配置，推动产学研紧密合作，推动核心技术自主创新。
地方治理明确措施的记录
-/
def check_513a1b55672b_20 : Rule :=
  ⟨"建立和完善科研攻关协调机制，围绕经济社会发展需求，", ["加强"], "战略性引导和前瞻性部署"⟩
theorem rule_513a1b55672b_20 (e : Evidence) (f : String → Fact) :
    ((review check_513a1b55672b_20 e).1 = .recorded ↔
      check_513a1b55672b_20.verbs ≠ [] ∧ e.scope check_513a1b55672b_20.context = .yes ∧
      e.sameSubject check_513a1b55672b_20.subject = .yes ∧
      ∀ v ∈ check_513a1b55672b_20.verbs, e.measure v check_513a1b55672b_20.subject = .yes) ∧
    review check_513a1b55672b_20 {e with outcome := f} = ((review check_513a1b55672b_20 e).1, f check_513a1b55672b_20.subject) :=
  ⟨recorded_iff check_513a1b55672b_20 e, outcome_independent check_513a1b55672b_20 e f⟩
example : tests check_513a1b55672b_20 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第十三条（节选）　各系统、各部门、各单位要按照当地人民政府批准发布的总体绿化规划的要求，结合本系统、本部门、本单位的实际，制定本系统、本部门、本单位的绿化规划，并认真组织实施。
地方治理明确措施的记录
-/
def check_7d0bac280339_13 : Rule :=
  ⟨"各系统、各部门、各单位要按照当地人民政府批准发布的总体绿化规划的要求，结合本系统、本部门、本单位的实际，", ["制定"], "本系统、本部门、本单位的绿化规划"⟩
theorem rule_7d0bac280339_13 (e : Evidence) (f : String → Fact) :
    ((review check_7d0bac280339_13 e).1 = .recorded ↔
      check_7d0bac280339_13.verbs ≠ [] ∧ e.scope check_7d0bac280339_13.context = .yes ∧
      e.sameSubject check_7d0bac280339_13.subject = .yes ∧
      ∀ v ∈ check_7d0bac280339_13.verbs, e.measure v check_7d0bac280339_13.subject = .yes) ∧
    review check_7d0bac280339_13 {e with outcome := f} = ((review check_7d0bac280339_13 e).1, f check_7d0bac280339_13.subject) :=
  ⟨recorded_iff check_7d0bac280339_13 e, outcome_independent check_7d0bac280339_13 e f⟩
example : tests check_7d0bac280339_13 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二十四条（节选）　各级人民政府要加强对森林、林木、林地和各种绿地保护工作的领导，建立保护管理责任制度，保护管理好各种绿化植被。
地方治理明确措施的记录
-/
def check_7d0bac280339_24 : Rule :=
  ⟨"各级人民政府要加强对森林、林木、林地和各种绿地保护工作的领导，", ["建立"], "保护管理责任制度"⟩
theorem rule_7d0bac280339_24 (e : Evidence) (f : String → Fact) :
    ((review check_7d0bac280339_24 e).1 = .recorded ↔
      check_7d0bac280339_24.verbs ≠ [] ∧ e.scope check_7d0bac280339_24.context = .yes ∧
      e.sameSubject check_7d0bac280339_24.subject = .yes ∧
      ∀ v ∈ check_7d0bac280339_24.verbs, e.measure v check_7d0bac280339_24.subject = .yes) ∧
    review check_7d0bac280339_24 {e with outcome := f} = ((review check_7d0bac280339_24 e).1, f check_7d0bac280339_24.subject) :=
  ⟨recorded_iff check_7d0bac280339_24 e, outcome_independent check_7d0bac280339_24 e f⟩
example : tests check_7d0bac280339_24 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第十九条（节选）　在自然湖泊、泡沼周边和江河护堤护岸采取植树、种草等水土保持措施，防止水土流失，保护生态环境。
地方治理明确措施的记录
-/
def check_2aea0b61f66b_19 : Rule :=
  ⟨"在自然湖泊、泡沼周边和江河护堤护岸采取植树、种草等水土保持措施，防止水土流失，", ["保护"], "生态环境"⟩
theorem rule_2aea0b61f66b_19 (e : Evidence) (f : String → Fact) :
    ((review check_2aea0b61f66b_19 e).1 = .recorded ↔
      check_2aea0b61f66b_19.verbs ≠ [] ∧ e.scope check_2aea0b61f66b_19.context = .yes ∧
      e.sameSubject check_2aea0b61f66b_19.subject = .yes ∧
      ∀ v ∈ check_2aea0b61f66b_19.verbs, e.measure v check_2aea0b61f66b_19.subject = .yes) ∧
    review check_2aea0b61f66b_19 {e with outcome := f} = ((review check_2aea0b61f66b_19 e).1, f check_2aea0b61f66b_19.subject) :=
  ⟨recorded_iff check_2aea0b61f66b_19 e, outcome_independent check_2aea0b61f66b_19 e f⟩
example : tests check_2aea0b61f66b_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二十一条（节选）　山洪、泥石流易发地区，当地人民政府防汛指挥机构应当在雨季到来之前，组织有关单位进行安全预测，制定紧急情况下的处置方案；
地方治理明确措施的记录
-/
def check_b7f3355d82a7_21 : Rule :=
  ⟨"山洪、泥石流易发地区，当地人民政府防汛指挥机构应当在雨季到来之前，组织有关单位进行安全预测，", ["制定"], "紧急情况下的处置方案"⟩
theorem rule_b7f3355d82a7_21 (e : Evidence) (f : String → Fact) :
    ((review check_b7f3355d82a7_21 e).1 = .recorded ↔
      check_b7f3355d82a7_21.verbs ≠ [] ∧ e.scope check_b7f3355d82a7_21.context = .yes ∧
      e.sameSubject check_b7f3355d82a7_21.subject = .yes ∧
      ∀ v ∈ check_b7f3355d82a7_21.verbs, e.measure v check_b7f3355d82a7_21.subject = .yes) ∧
    review check_b7f3355d82a7_21 {e with outcome := f} = ((review check_b7f3355d82a7_21 e).1, f check_b7f3355d82a7_21.subject) :=
  ⟨recorded_iff check_b7f3355d82a7_21 e, outcome_independent check_b7f3355d82a7_21 e f⟩
example : tests check_b7f3355d82a7_21 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文节选
第九条（节选）　建立由预防职务犯罪工作领导机构领导下的检察机关、监察机关和审计机关联席会议制度，定期分析预防职务犯罪的形势和任务，研究提出预防职务犯罪的政策措施，确定预防职务犯罪的组织协调、综合规划等重要工作。
地方治理明确措施的记录
-/
def check_8459f33416d3_9 : Rule :=
  ⟨"按原文核实本地适用主体、条件及例外", ["建立"], "由预防职务犯罪工作领导机构领导下的检察机关、监察机关和审计机关联席会议制度"⟩
theorem rule_8459f33416d3_9 (e : Evidence) (f : String → Fact) :
    ((review check_8459f33416d3_9 e).1 = .recorded ↔
      check_8459f33416d3_9.verbs ≠ [] ∧ e.scope check_8459f33416d3_9.context = .yes ∧
      e.sameSubject check_8459f33416d3_9.subject = .yes ∧
      ∀ v ∈ check_8459f33416d3_9.verbs, e.measure v check_8459f33416d3_9.subject = .yes) ∧
    review check_8459f33416d3_9 {e with outcome := f} = ((review check_8459f33416d3_9 e).1, f check_8459f33416d3_9.subject) :=
  ⟨recorded_iff check_8459f33416d3_9 e, outcome_independent check_8459f33416d3_9 e f⟩
example : tests check_8459f33416d3_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第三条（节选）　经中华人民共和国国务院批准，设立长春经济技术开发区（以下简称开发区）。
地方治理明确措施的记录
-/
def check_5cb5a7048bcc_3 : Rule :=
  ⟨"经中华人民共和国国务院批准，", ["设立"], "长春经济技术开发区（以下简称开发区）"⟩
theorem rule_5cb5a7048bcc_3 (e : Evidence) (f : String → Fact) :
    ((review check_5cb5a7048bcc_3 e).1 = .recorded ↔
      check_5cb5a7048bcc_3.verbs ≠ [] ∧ e.scope check_5cb5a7048bcc_3.context = .yes ∧
      e.sameSubject check_5cb5a7048bcc_3.subject = .yes ∧
      ∀ v ∈ check_5cb5a7048bcc_3.verbs, e.measure v check_5cb5a7048bcc_3.subject = .yes) ∧
    review check_5cb5a7048bcc_3 {e with outcome := f} = ((review check_5cb5a7048bcc_3 e).1, f check_5cb5a7048bcc_3.subject) :=
  ⟨recorded_iff check_5cb5a7048bcc_3 e, outcome_independent check_5cb5a7048bcc_3 e f⟩
example : tests check_5cb5a7048bcc_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第四条（节选）　开发区以兴办工业和科技型项目为主，大力吸引外资和扩大出口，积极发展外向型经济。
地方治理明确措施的记录
-/
def check_5cb5a7048bcc_4 : Rule :=
  ⟨"开发区以兴办工业和科技型项目为主，大力吸引外资和扩大出口，积极", ["发展"], "外向型经济"⟩
theorem rule_5cb5a7048bcc_4 (e : Evidence) (f : String → Fact) :
    ((review check_5cb5a7048bcc_4 e).1 = .recorded ↔
      check_5cb5a7048bcc_4.verbs ≠ [] ∧ e.scope check_5cb5a7048bcc_4.context = .yes ∧
      e.sameSubject check_5cb5a7048bcc_4.subject = .yes ∧
      ∀ v ∈ check_5cb5a7048bcc_4.verbs, e.measure v check_5cb5a7048bcc_4.subject = .yes) ∧
    review check_5cb5a7048bcc_4 {e with outcome := f} = ((review check_5cb5a7048bcc_4 e).1, f check_5cb5a7048bcc_4.subject) :=
  ⟨recorded_iff check_5cb5a7048bcc_4 e, outcome_independent check_5cb5a7048bcc_4 e f⟩
example : tests check_5cb5a7048bcc_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
