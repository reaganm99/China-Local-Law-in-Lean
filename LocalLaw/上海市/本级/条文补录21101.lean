import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第十一条（节选）　本市按照便民原则，在受理登记时一并收取与登记有关的交易、税收等申报材料，实行一窗收件。
地方治理明确措施的记录
-/
def check_bf55877ae53a_11 : Rule :=
  ⟨"本市按照便民原则，在受理登记时一并收取与登记有关的交易、税收等申报材料，", ["实行"], "一窗收件"⟩
theorem rule_bf55877ae53a_11 (e : Evidence) (f : String → Fact) :
    ((review check_bf55877ae53a_11 e).1 = .recorded ↔
      check_bf55877ae53a_11.verbs ≠ [] ∧ e.scope check_bf55877ae53a_11.context = .yes ∧
      e.sameSubject check_bf55877ae53a_11.subject = .yes ∧
      ∀ v ∈ check_bf55877ae53a_11.verbs, e.measure v check_bf55877ae53a_11.subject = .yes) ∧
    review check_bf55877ae53a_11 {e with outcome := f} = ((review check_bf55877ae53a_11 e).1, f check_bf55877ae53a_11.subject) :=
  ⟨recorded_iff check_bf55877ae53a_11 e, outcome_independent check_bf55877ae53a_11 e f⟩
example : tests check_bf55877ae53a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第十五条（节选）　本市依托城市数字化转型，运用大数据、云计算等技术加强农村数字化建设，增强农业农村领域数据汇集和应用，推动农业数据资源库、网络平台信息系统、农业空间地理信息系统深度融合。
地方治理明确措施的记录
-/
def check_94f4eb59eabd_15 : Rule :=
  ⟨"本市依托城市数字化转型，运用大数据、云计算等技术加强农村数字化建设，增强农业农村领域数据汇集和应用，", ["推动"], "农业数据资源库、网络平台信息系统、农业空间地理信息系统深度融合"⟩
theorem rule_94f4eb59eabd_15 (e : Evidence) (f : String → Fact) :
    ((review check_94f4eb59eabd_15 e).1 = .recorded ↔
      check_94f4eb59eabd_15.verbs ≠ [] ∧ e.scope check_94f4eb59eabd_15.context = .yes ∧
      e.sameSubject check_94f4eb59eabd_15.subject = .yes ∧
      ∀ v ∈ check_94f4eb59eabd_15.verbs, e.measure v check_94f4eb59eabd_15.subject = .yes) ∧
    review check_94f4eb59eabd_15 {e with outcome := f} = ((review check_94f4eb59eabd_15 e).1, f check_94f4eb59eabd_15.subject) :=
  ⟨recorded_iff check_94f4eb59eabd_15 e, outcome_independent check_94f4eb59eabd_15 e f⟩
example : tests check_94f4eb59eabd_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三条（节选）　常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益。
地方治理明确措施的记录
-/
def check_38835c5162f5_3 : Rule :=
  ⟨"常务委员会坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，体现人民意志，", ["保障"], "人民权益"⟩
theorem rule_38835c5162f5_3 (e : Evidence) (f : String → Fact) :
    ((review check_38835c5162f5_3 e).1 = .recorded ↔
      check_38835c5162f5_3.verbs ≠ [] ∧ e.scope check_38835c5162f5_3.context = .yes ∧
      e.sameSubject check_38835c5162f5_3.subject = .yes ∧
      ∀ v ∈ check_38835c5162f5_3.verbs, e.measure v check_38835c5162f5_3.subject = .yes) ∧
    review check_38835c5162f5_3 {e with outcome := f} = ((review check_38835c5162f5_3 e).1, f check_38835c5162f5_3.subject) :=
  ⟨recorded_iff check_38835c5162f5_3 e, outcome_independent check_38835c5162f5_3 e f⟩
example : tests check_38835c5162f5_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九条（节选）　本市充分发挥市场在资源配置中的决定性作用，构建覆盖企业全生命周期的服务体系，在企业开办、融资信贷、纠纷解决、企业退出等方面持续优化营商环境。
地方治理明确措施的记录
-/
def check_9f983cac7d49_9 : Rule :=
  ⟨"本市充分发挥市场在资源配置中的决定性作用，构建覆盖企业全生命周期的服务体系，在企业开办、融资信贷、纠纷解决、企业退出等方面持续", ["优化"], "营商环境"⟩
theorem rule_9f983cac7d49_9 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_9 e).1 = .recorded ↔
      check_9f983cac7d49_9.verbs ≠ [] ∧ e.scope check_9f983cac7d49_9.context = .yes ∧
      e.sameSubject check_9f983cac7d49_9.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_9.verbs, e.measure v check_9f983cac7d49_9.subject = .yes) ∧
    review check_9f983cac7d49_9 {e with outcome := f} = ((review check_9f983cac7d49_9 e).1, f check_9f983cac7d49_9.subject) :=
  ⟨recorded_iff check_9f983cac7d49_9 e, outcome_independent check_9f983cac7d49_9 e f⟩
example : tests check_9f983cac7d49_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九十六条（节选）　市、区人民代表大会常务委员会通过听取专项工作报告、开展执法检查等方式，加强本行政区域内优化营商环境工作监督。
地方治理明确措施的记录
-/
def check_9f983cac7d49_96 : Rule :=
  ⟨"市、区人民代表大会常务委员会通过听取专项工作报告、开展执法检查等方式，", ["加强"], "本行政区域内优化营商环境工作监督"⟩
theorem rule_9f983cac7d49_96 (e : Evidence) (f : String → Fact) :
    ((review check_9f983cac7d49_96 e).1 = .recorded ↔
      check_9f983cac7d49_96.verbs ≠ [] ∧ e.scope check_9f983cac7d49_96.context = .yes ∧
      e.sameSubject check_9f983cac7d49_96.subject = .yes ∧
      ∀ v ∈ check_9f983cac7d49_96.verbs, e.measure v check_9f983cac7d49_96.subject = .yes) ∧
    review check_9f983cac7d49_96 {e with outcome := f} = ((review check_9f983cac7d49_96 e).1, f check_9f983cac7d49_96.subject) :=
  ⟨recorded_iff check_9f983cac7d49_96 e, outcome_independent check_9f983cac7d49_96 e f⟩
example : tests check_9f983cac7d49_96 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第二条（节选）　本规定适用于本市促进长三角政务服务“一网通办”相关工作。
地方治理明确措施的记录
-/
def check_a03b36f81274_2 : Rule :=
  ⟨"本规定适用于本市", ["促进"], "长三角政务服务“一网通办”相关工作"⟩
theorem rule_a03b36f81274_2 (e : Evidence) (f : String → Fact) :
    ((review check_a03b36f81274_2 e).1 = .recorded ↔
      check_a03b36f81274_2.verbs ≠ [] ∧ e.scope check_a03b36f81274_2.context = .yes ∧
      e.sameSubject check_a03b36f81274_2.subject = .yes ∧
      ∀ v ∈ check_a03b36f81274_2.verbs, e.measure v check_a03b36f81274_2.subject = .yes) ∧
    review check_a03b36f81274_2 {e with outcome := f} = ((review check_a03b36f81274_2 e).1, f check_a03b36f81274_2.subject) :=
  ⟨recorded_iff check_a03b36f81274_2 e, outcome_independent check_a03b36f81274_2 e f⟩
example : tests check_a03b36f81274_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第九条（节选）　本市与江苏省、浙江省、安徽省安全稳妥有序推进人工智能等数智技术在长三角政务服务“一网通办”中的应用，加强高质量数据集和语料库、可信知识库建设，强化政务算力支撑，为企业和个人提供智能引导、智能预填、智能帮办等服务，提升政务服务智能化水平。
地方治理明确措施的记录
-/
def check_a03b36f81274_9 : Rule :=
  ⟨"本市与江苏省、浙江省、安徽省安全稳妥有序推进人工智能等数智技术在长三角政务服务“一网通办”中的应用，", ["加强"], "高质量数据集和语料库、可信知识库建设"⟩
theorem rule_a03b36f81274_9 (e : Evidence) (f : String → Fact) :
    ((review check_a03b36f81274_9 e).1 = .recorded ↔
      check_a03b36f81274_9.verbs ≠ [] ∧ e.scope check_a03b36f81274_9.context = .yes ∧
      e.sameSubject check_a03b36f81274_9.subject = .yes ∧
      ∀ v ∈ check_a03b36f81274_9.verbs, e.measure v check_a03b36f81274_9.subject = .yes) ∧
    review check_a03b36f81274_9 {e with outcome := f} = ((review check_a03b36f81274_9 e).1, f check_a03b36f81274_9.subject) :=
  ⟨recorded_iff check_a03b36f81274_9 e, outcome_independent check_a03b36f81274_9 e f⟩
example : tests check_a03b36f81274_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第九条（节选）　示范区理事会的主要职责是贯彻落实和协调推进《长三角生态绿色一体化发展示范区总体方案》，研究确定示范区建设的发展规划、改革事项、支持政策和年度工作安排，统筹协调跨区域、跨部门的重要事项，协调推进重大项目，建立协同督办机制，督促检查有关工作的组织落实情况。
地方治理明确措施的记录
-/
def check_5179785fa92b_9 : Rule :=
  ⟨"示范区理事会的主要职责是贯彻落实和协调推进《长三角生态绿色一体化发展示范区总体方案》，研究确定示范区建设的发展规划、改革事项、支持政策和年度工作安排，", ["统筹"], "协调跨区域、跨部门的重要事项"⟩
theorem rule_5179785fa92b_9 (e : Evidence) (f : String → Fact) :
    ((review check_5179785fa92b_9 e).1 = .recorded ↔
      check_5179785fa92b_9.verbs ≠ [] ∧ e.scope check_5179785fa92b_9.context = .yes ∧
      e.sameSubject check_5179785fa92b_9.subject = .yes ∧
      ∀ v ∈ check_5179785fa92b_9.verbs, e.measure v check_5179785fa92b_9.subject = .yes) ∧
    review check_5179785fa92b_9 {e with outcome := f} = ((review check_5179785fa92b_9 e).1, f check_5179785fa92b_9.subject) :=
  ⟨recorded_iff check_5179785fa92b_9 e, outcome_independent check_5179785fa92b_9 e f⟩
example : tests check_5179785fa92b_9 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第十四条（节选）　本市定期开展养老服务需求和供给状况调查，建立养老服务统计监测和信息发布制度。
地方治理明确措施的记录
-/
def check_47edc0560861_14 : Rule :=
  ⟨"本市定期", ["开展"], "养老服务需求和供给状况调查"⟩
theorem rule_47edc0560861_14 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_14 e).1 = .recorded ↔
      check_47edc0560861_14.verbs ≠ [] ∧ e.scope check_47edc0560861_14.context = .yes ∧
      e.sameSubject check_47edc0560861_14.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_14.verbs, e.measure v check_47edc0560861_14.subject = .yes) ∧
    review check_47edc0560861_14 {e with outcome := f} = ((review check_47edc0560861_14 e).1, f check_47edc0560861_14.subject) :=
  ⟨recorded_iff check_47edc0560861_14 e, outcome_independent check_47edc0560861_14 e f⟩
example : tests check_47edc0560861_14 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第五十六条（节选）　本市按照国家有关规定，推进实施长期护理保险制度，建立健全互助共济、责任共担等多渠道筹资机制，对经老年照护需求评估达到一定照护等级的长期失能老年人，为其基本生活照料和与基本生活密切相关的医疗护理提供服务或者资金保障。
地方治理明确措施的记录
-/
def check_47edc0560861_56 : Rule :=
  ⟨"本市按照国家有关规定，", ["推进"], "实施长期护理保险制度"⟩
theorem rule_47edc0560861_56 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_56 e).1 = .recorded ↔
      check_47edc0560861_56.verbs ≠ [] ∧ e.scope check_47edc0560861_56.context = .yes ∧
      e.sameSubject check_47edc0560861_56.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_56.verbs, e.measure v check_47edc0560861_56.subject = .yes) ∧
    review check_47edc0560861_56 {e with outcome := f} = ((review check_47edc0560861_56 e).1, f check_47edc0560861_56.subject) :=
  ⟨recorded_iff check_47edc0560861_56 e, outcome_independent check_47edc0560861_56 e f⟩
example : tests check_47edc0560861_56 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第一百零二条（节选）　市、区人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，加强对本行政区域内养老服务发展情况的监督。
地方治理明确措施的记录
-/
def check_47edc0560861_102 : Rule :=
  ⟨"市、区人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，", ["加强"], "对本行政区域内养老服务发展情况的监督"⟩
theorem rule_47edc0560861_102 (e : Evidence) (f : String → Fact) :
    ((review check_47edc0560861_102 e).1 = .recorded ↔
      check_47edc0560861_102.verbs ≠ [] ∧ e.scope check_47edc0560861_102.context = .yes ∧
      e.sameSubject check_47edc0560861_102.subject = .yes ∧
      ∀ v ∈ check_47edc0560861_102.verbs, e.measure v check_47edc0560861_102.subject = .yes) ∧
    review check_47edc0560861_102 {e with outcome := f} = ((review check_47edc0560861_102 e).1, f check_47edc0560861_102.subject) :=
  ⟨recorded_iff check_47edc0560861_102 e, outcome_independent check_47edc0560861_102 e f⟩
example : tests check_47edc0560861_102 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第二条（节选）　本市区和乡镇人民代表大会代表的选举工作，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
方针原则的适用记录
-/
def check_c4eb1675a11e_2 : Rule :=
  ⟨"本市区和乡镇人民代表大会代表的选举工作，坚持中国共产党的领导，", ["坚持"], "充分发扬民主"⟩
theorem rule_c4eb1675a11e_2 (e : Evidence) (f : String → Fact) :
    ((review check_c4eb1675a11e_2 e).1 = .recorded ↔
      check_c4eb1675a11e_2.verbs ≠ [] ∧ e.scope check_c4eb1675a11e_2.context = .yes ∧
      e.sameSubject check_c4eb1675a11e_2.subject = .yes ∧
      ∀ v ∈ check_c4eb1675a11e_2.verbs, e.measure v check_c4eb1675a11e_2.subject = .yes) ∧
    review check_c4eb1675a11e_2 {e with outcome := f} = ((review check_c4eb1675a11e_2 e).1, f check_c4eb1675a11e_2.subject) :=
  ⟨recorded_iff check_c4eb1675a11e_2 e, outcome_independent check_c4eb1675a11e_2 e f⟩
example : tests check_c4eb1675a11e_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第十条（节选）　本市按照国家规定加强异地就医保障、经办服务协作，推进医疗保障基金协同监管，推动长江三角洲区域医疗保障公共服务便利共享、异地就医监管标准互通互认、长期护理保险异地延伸结算，实行长三角生态绿色一体化发展示范区异地就医免备案直接结算。
地方治理明确措施的记录
-/
def check_ce5b2d44e722_10 : Rule :=
  ⟨"本市按照国家规定加强异地就医保障、经办服务协作，", ["推进"], "医疗保障基金协同监管"⟩
theorem rule_ce5b2d44e722_10 (e : Evidence) (f : String → Fact) :
    ((review check_ce5b2d44e722_10 e).1 = .recorded ↔
      check_ce5b2d44e722_10.verbs ≠ [] ∧ e.scope check_ce5b2d44e722_10.context = .yes ∧
      e.sameSubject check_ce5b2d44e722_10.subject = .yes ∧
      ∀ v ∈ check_ce5b2d44e722_10.verbs, e.measure v check_ce5b2d44e722_10.subject = .yes) ∧
    review check_ce5b2d44e722_10 {e with outcome := f} = ((review check_ce5b2d44e722_10 e).1, f check_ce5b2d44e722_10.subject) :=
  ⟨recorded_iff check_ce5b2d44e722_10 e, outcome_independent check_ce5b2d44e722_10 e f⟩
example : tests check_ce5b2d44e722_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第五十八条（节选）　市、区人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，加强本行政区域内医疗保障工作监督。
地方治理明确措施的记录
-/
def check_ce5b2d44e722_58 : Rule :=
  ⟨"市、区人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，", ["加强"], "本行政区域内医疗保障工作监督"⟩
theorem rule_ce5b2d44e722_58 (e : Evidence) (f : String → Fact) :
    ((review check_ce5b2d44e722_58 e).1 = .recorded ↔
      check_ce5b2d44e722_58.verbs ≠ [] ∧ e.scope check_ce5b2d44e722_58.context = .yes ∧
      e.sameSubject check_ce5b2d44e722_58.subject = .yes ∧
      ∀ v ∈ check_ce5b2d44e722_58.verbs, e.measure v check_ce5b2d44e722_58.subject = .yes) ∧
    review check_ce5b2d44e722_58 {e with outcome := f} = ((review check_ce5b2d44e722_58 e).1, f check_ce5b2d44e722_58.subject) :=
  ⟨recorded_iff check_ce5b2d44e722_58 e, outcome_independent check_ce5b2d44e722_58 e f⟩
example : tests check_ce5b2d44e722_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三条（节选）　发展规划的制定、实施和监督管理坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持以人民为中心的发展思想，坚持完整准确全面贯彻新发展理念，围绕加快上海国际经济、金融、贸易、航运和科技创新“五个中心”建设，加强全局性谋划和战略性布局，扩大高水平对外开放，统筹发展和安全，充分发挥市场在资源配置中的决定性作用，更好发挥政府作用，践行人民城市理念，促进社会公平正义，增进人民福祉，推动上海加快建成具有世界影响力的社会主义现代化国际大都市，在推进中国式现代化中充分发挥龙头带动和示范引领作用。
方针原则的适用记录
-/
def check_0cdb7b1f3301_3 : Rule :=
  ⟨"发展规划的制定、实施和监督管理坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，", ["坚持"], "以人民为中心的发展思想"⟩
theorem rule_0cdb7b1f3301_3 (e : Evidence) (f : String → Fact) :
    ((review check_0cdb7b1f3301_3 e).1 = .recorded ↔
      check_0cdb7b1f3301_3.verbs ≠ [] ∧ e.scope check_0cdb7b1f3301_3.context = .yes ∧
      e.sameSubject check_0cdb7b1f3301_3.subject = .yes ∧
      ∀ v ∈ check_0cdb7b1f3301_3.verbs, e.measure v check_0cdb7b1f3301_3.subject = .yes) ∧
    review check_0cdb7b1f3301_3 {e with outcome := f} = ((review check_0cdb7b1f3301_3 e).1, f check_0cdb7b1f3301_3.subject) :=
  ⟨recorded_iff check_0cdb7b1f3301_3 e, outcome_independent check_0cdb7b1f3301_3 e f⟩
example : tests check_0cdb7b1f3301_3 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第七条（节选）　本市推动与长江三角洲区域有关省、市建立规划协同机制，在规划编制和实施过程中加强信息互通、工作联动，强化重大问题联合研究、重大项目协同推进、重大政策共同实施，推动长江三角洲区域一体化高质量发展。
地方治理明确措施的记录
-/
def check_0cdb7b1f3301_7 : Rule :=
  ⟨"本市推动与长江三角洲区域有关省、市建立规划协同机制，在规划编制和实施过程中加强信息互通、工作联动，强化重大问题联合研究、重大项目协同推进、重大政策共同实施，", ["推动"], "长江三角洲区域一体化高质量发展"⟩
theorem rule_0cdb7b1f3301_7 (e : Evidence) (f : String → Fact) :
    ((review check_0cdb7b1f3301_7 e).1 = .recorded ↔
      check_0cdb7b1f3301_7.verbs ≠ [] ∧ e.scope check_0cdb7b1f3301_7.context = .yes ∧
      e.sameSubject check_0cdb7b1f3301_7.subject = .yes ∧
      ∀ v ∈ check_0cdb7b1f3301_7.verbs, e.measure v check_0cdb7b1f3301_7.subject = .yes) ∧
    review check_0cdb7b1f3301_7 {e with outcome := f} = ((review check_0cdb7b1f3301_7 e).1, f check_0cdb7b1f3301_7.subject) :=
  ⟨recorded_iff check_0cdb7b1f3301_7 e, outcome_independent check_0cdb7b1f3301_7 e f⟩
example : tests check_0cdb7b1f3301_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第三十七条（节选）　常务委员会运用现代信息技术开展预算联网监督工作，加强预算联网监督系统建设，推进数据互联互通，构建信息共享和工作贯通协同机制，提高预算联网监督效能。
地方治理明确措施的记录
-/
def check_c63def2813fc_37 : Rule :=
  ⟨"常务委员会运用现代信息技术开展预算联网监督工作，", ["加强"], "预算联网监督系统建设"⟩
theorem rule_c63def2813fc_37 (e : Evidence) (f : String → Fact) :
    ((review check_c63def2813fc_37 e).1 = .recorded ↔
      check_c63def2813fc_37.verbs ≠ [] ∧ e.scope check_c63def2813fc_37.context = .yes ∧
      e.sameSubject check_c63def2813fc_37.subject = .yes ∧
      ∀ v ∈ check_c63def2813fc_37.verbs, e.measure v check_c63def2813fc_37.subject = .yes) ∧
    review check_c63def2813fc_37 {e with outcome := f} = ((review check_c63def2813fc_37 e).1, f check_c63def2813fc_37.subject) :=
  ⟨recorded_iff check_c63def2813fc_37 e, outcome_independent check_c63def2813fc_37 e f⟩
example : tests check_c63def2813fc_37 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第四十九条（节选）　市、区人民代表大会常务委员会通过听取专项工作报告、开展执法检查等方式，加强本行政区域内外商投资工作监督。
地方治理明确措施的记录
-/
def check_c9d2e14e3855_49 : Rule :=
  ⟨"市、区人民代表大会常务委员会通过听取专项工作报告、开展执法检查等方式，", ["加强"], "本行政区域内外商投资工作监督"⟩
theorem rule_c9d2e14e3855_49 (e : Evidence) (f : String → Fact) :
    ((review check_c9d2e14e3855_49 e).1 = .recorded ↔
      check_c9d2e14e3855_49.verbs ≠ [] ∧ e.scope check_c9d2e14e3855_49.context = .yes ∧
      e.sameSubject check_c9d2e14e3855_49.subject = .yes ∧
      ∀ v ∈ check_c9d2e14e3855_49.verbs, e.measure v check_c9d2e14e3855_49.subject = .yes) ∧
    review check_c9d2e14e3855_49 {e with outcome := f} = ((review check_c9d2e14e3855_49 e).1, f check_c9d2e14e3855_49.subject) :=
  ⟨recorded_iff check_c9d2e14e3855_49 e, outcome_independent check_c9d2e14e3855_49 e f⟩
example : tests check_c9d2e14e3855_49 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第十一条（节选）　本市将保障妇女合法权益、促进男女平等作为全面推进城市数字化转型的重要内容，加强妇女工作的数字化场景应用。
地方治理明确措施的记录
-/
def check_60170d42a2fb_11 : Rule :=
  ⟨"本市将保障妇女合法权益、促进男女平等作为全面推进城市数字化转型的重要内容，", ["加强"], "妇女工作的数字化场景应用"⟩
theorem rule_60170d42a2fb_11 (e : Evidence) (f : String → Fact) :
    ((review check_60170d42a2fb_11 e).1 = .recorded ↔
      check_60170d42a2fb_11.verbs ≠ [] ∧ e.scope check_60170d42a2fb_11.context = .yes ∧
      e.sameSubject check_60170d42a2fb_11.subject = .yes ∧
      ∀ v ∈ check_60170d42a2fb_11.verbs, e.measure v check_60170d42a2fb_11.subject = .yes) ∧
    review check_60170d42a2fb_11 {e with outcome := f} = ((review check_60170d42a2fb_11 e).1, f check_60170d42a2fb_11.subject) :=
  ⟨recorded_iff check_60170d42a2fb_11 e, outcome_independent check_60170d42a2fb_11 e f⟩
example : tests check_60170d42a2fb_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第六十条（节选）　市、区人民代表大会常务委员会通过听取和审议专项工作报告、询问和质询、开展执法检查等方式，加强对本行政区域内学前教育与托育服务的监督。
地方治理明确措施的记录
-/
def check_c1af9d7fab8a_60 : Rule :=
  ⟨"市、区人民代表大会常务委员会通过听取和审议专项工作报告、询问和质询、开展执法检查等方式，", ["加强"], "对本行政区域内学前教育与托育服务的监督"⟩
theorem rule_c1af9d7fab8a_60 (e : Evidence) (f : String → Fact) :
    ((review check_c1af9d7fab8a_60 e).1 = .recorded ↔
      check_c1af9d7fab8a_60.verbs ≠ [] ∧ e.scope check_c1af9d7fab8a_60.context = .yes ∧
      e.sameSubject check_c1af9d7fab8a_60.subject = .yes ∧
      ∀ v ∈ check_c1af9d7fab8a_60.verbs, e.measure v check_c1af9d7fab8a_60.subject = .yes) ∧
    review check_c1af9d7fab8a_60 {e with outcome := f} = ((review check_c1af9d7fab8a_60 e).1, f check_c1af9d7fab8a_60.subject) :=
  ⟨recorded_iff check_c1af9d7fab8a_60 e, outcome_independent check_c1af9d7fab8a_60 e f⟩
example : tests check_c1af9d7fab8a_60 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
原文节选
第十八条（节选）　本市设立的普通话和汉字应用水平测试专门机构，具体负责实施全市普通话和汉字应用水平测试工作。
地方治理明确措施的记录
-/
def check_073535fbf1cb_18 : Rule :=
  ⟨"本市设立的普通话和汉字应用水平测试专门机构，具体负责", ["实施"], "全市普通话和汉字应用水平测试工作"⟩
theorem rule_073535fbf1cb_18 (e : Evidence) (f : String → Fact) :
    ((review check_073535fbf1cb_18 e).1 = .recorded ↔
      check_073535fbf1cb_18.verbs ≠ [] ∧ e.scope check_073535fbf1cb_18.context = .yes ∧
      e.sameSubject check_073535fbf1cb_18.subject = .yes ∧
      ∀ v ∈ check_073535fbf1cb_18.verbs, e.measure v check_073535fbf1cb_18.subject = .yes) ∧
    review check_073535fbf1cb_18 {e with outcome := f} = ((review check_073535fbf1cb_18 e).1, f check_073535fbf1cb_18.subject) :=
  ⟨recorded_iff check_073535fbf1cb_18 e, outcome_independent check_073535fbf1cb_18 e f⟩
example : tests check_073535fbf1cb_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第五条（节选）　依照宪法和法律，支持和保障居民开展自治活动，建立健全居民区治理体系。
地方治理明确措施的记录
-/
def check_142b5a1330fc_5 : Rule :=
  ⟨"依照宪法和法律，支持和保障居民开展自治活动，", ["建立"], "健全居民区治理体系"⟩
theorem rule_142b5a1330fc_5 (e : Evidence) (f : String → Fact) :
    ((review check_142b5a1330fc_5 e).1 = .recorded ↔
      check_142b5a1330fc_5.verbs ≠ [] ∧ e.scope check_142b5a1330fc_5.context = .yes ∧
      e.sameSubject check_142b5a1330fc_5.subject = .yes ∧
      ∀ v ∈ check_142b5a1330fc_5.verbs, e.measure v check_142b5a1330fc_5.subject = .yes) ∧
    review check_142b5a1330fc_5 {e with outcome := f} = ((review check_142b5a1330fc_5 e).1, f check_142b5a1330fc_5.subject) :=
  ⟨recorded_iff check_142b5a1330fc_5 e, outcome_independent check_142b5a1330fc_5 e f⟩
example : tests check_142b5a1330fc_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第三十六条（节选）　根据政府委托，工会与有关部门共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作，宣传其事迹，关心其工作和生活。
地方治理明确措施的记录
-/
def check_104aa92e6ec7_36 : Rule :=
  ⟨"根据政府委托，工会与有关部门共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作，", ["宣传"], "其事迹"⟩
theorem rule_104aa92e6ec7_36 (e : Evidence) (f : String → Fact) :
    ((review check_104aa92e6ec7_36 e).1 = .recorded ↔
      check_104aa92e6ec7_36.verbs ≠ [] ∧ e.scope check_104aa92e6ec7_36.context = .yes ∧
      e.sameSubject check_104aa92e6ec7_36.subject = .yes ∧
      ∀ v ∈ check_104aa92e6ec7_36.verbs, e.measure v check_104aa92e6ec7_36.subject = .yes) ∧
    review check_104aa92e6ec7_36 {e with outcome := f} = ((review check_104aa92e6ec7_36 e).1, f check_104aa92e6ec7_36.subject) :=
  ⟨recorded_iff check_104aa92e6ec7_36 e, outcome_independent check_104aa92e6ec7_36 e f⟩
example : tests check_104aa92e6ec7_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第四十条（节选）　本市依托社区社会组织服务中心、社区社会组织联合会、社会组织孵化基地等，培育社区慈善类社会组织发展。
地方治理明确措施的记录
-/
def check_c72788648042_40 : Rule :=
  ⟨"本市依托社区社会组织服务中心、社区社会组织联合会、社会组织孵化基地等，", ["培育"], "社区慈善类社会组织发展"⟩
theorem rule_c72788648042_40 (e : Evidence) (f : String → Fact) :
    ((review check_c72788648042_40 e).1 = .recorded ↔
      check_c72788648042_40.verbs ≠ [] ∧ e.scope check_c72788648042_40.context = .yes ∧
      e.sameSubject check_c72788648042_40.subject = .yes ∧
      ∀ v ∈ check_c72788648042_40.verbs, e.measure v check_c72788648042_40.subject = .yes) ∧
    review check_c72788648042_40 {e with outcome := f} = ((review check_c72788648042_40 e).1, f check_c72788648042_40.subject) :=
  ⟨recorded_iff check_c72788648042_40 e, outcome_independent check_c72788648042_40 e f⟩
example : tests check_c72788648042_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第十六条（节选）　本市在生产、流通、消费等领域全面推进资源节约集约利用，预防和减少固体废物产生，实现固体废物源头减量。
地方治理明确措施的记录
-/
def check_041a6a6c507b_16 : Rule :=
  ⟨"本市在生产、流通、消费等领域全面", ["推进"], "资源节约集约利用"⟩
theorem rule_041a6a6c507b_16 (e : Evidence) (f : String → Fact) :
    ((review check_041a6a6c507b_16 e).1 = .recorded ↔
      check_041a6a6c507b_16.verbs ≠ [] ∧ e.scope check_041a6a6c507b_16.context = .yes ∧
      e.sameSubject check_041a6a6c507b_16.subject = .yes ∧
      ∀ v ∈ check_041a6a6c507b_16.verbs, e.measure v check_041a6a6c507b_16.subject = .yes) ∧
    review check_041a6a6c507b_16 {e with outcome := f} = ((review check_041a6a6c507b_16 e).1, f check_041a6a6c507b_16.subject) :=
  ⟨recorded_iff check_041a6a6c507b_16 e, outcome_independent check_041a6a6c507b_16 e f⟩
example : tests check_041a6a6c507b_16 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第七十条（节选）　市、区人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，加强对本行政区域内无障碍环境建设情况的监督。
地方治理明确措施的记录
-/
def check_8ffd735b1987_70 : Rule :=
  ⟨"市、区人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，", ["加强"], "对本行政区域内无障碍环境建设情况的监督"⟩
theorem rule_8ffd735b1987_70 (e : Evidence) (f : String → Fact) :
    ((review check_8ffd735b1987_70 e).1 = .recorded ↔
      check_8ffd735b1987_70.verbs ≠ [] ∧ e.scope check_8ffd735b1987_70.context = .yes ∧
      e.sameSubject check_8ffd735b1987_70.subject = .yes ∧
      ∀ v ∈ check_8ffd735b1987_70.verbs, e.measure v check_8ffd735b1987_70.subject = .yes) ∧
    review check_8ffd735b1987_70 {e with outcome := f} = ((review check_8ffd735b1987_70 e).1, f check_8ffd735b1987_70.subject) :=
  ⟨recorded_iff check_8ffd735b1987_70 e, outcome_independent check_8ffd735b1987_70 e f⟩
example : tests check_8ffd735b1987_70 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第三十三条（节选）　本市依托进口博览会国际采购平台，聚焦重点领域、新兴产业等，推进关键装备、零部件和高价值专利技术进口，加强生产制造、技术创新等合作交流，推动与国内产业深度融合，促进产业升级发展。
地方治理明确措施的记录
-/
def check_ef47906d77e0_33 : Rule :=
  ⟨"本市依托进口博览会国际采购平台，聚焦重点领域、新兴产业等，", ["推进"], "关键装备、零部件和高价值专利技术进口"⟩
theorem rule_ef47906d77e0_33 (e : Evidence) (f : String → Fact) :
    ((review check_ef47906d77e0_33 e).1 = .recorded ↔
      check_ef47906d77e0_33.verbs ≠ [] ∧ e.scope check_ef47906d77e0_33.context = .yes ∧
      e.sameSubject check_ef47906d77e0_33.subject = .yes ∧
      ∀ v ∈ check_ef47906d77e0_33.verbs, e.measure v check_ef47906d77e0_33.subject = .yes) ∧
    review check_ef47906d77e0_33 {e with outcome := f} = ((review check_ef47906d77e0_33 e).1, f check_ef47906d77e0_33.subject) :=
  ⟨recorded_iff check_ef47906d77e0_33 e, outcome_independent check_ef47906d77e0_33 e f⟩
example : tests check_ef47906d77e0_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第十五条（节选）　按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当加强档案业务培训，建立档案工作责任制，明确档案工作岗位、人员的职责，依法健全档案管理制度。
地方治理明确措施的记录
-/
def check_d5645e67f5b6_15 : Rule :=
  ⟨"按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当", ["加强"], "档案业务培训"⟩
theorem rule_d5645e67f5b6_15 (e : Evidence) (f : String → Fact) :
    ((review check_d5645e67f5b6_15 e).1 = .recorded ↔
      check_d5645e67f5b6_15.verbs ≠ [] ∧ e.scope check_d5645e67f5b6_15.context = .yes ∧
      e.sameSubject check_d5645e67f5b6_15.subject = .yes ∧
      ∀ v ∈ check_d5645e67f5b6_15.verbs, e.measure v check_d5645e67f5b6_15.subject = .yes) ∧
    review check_d5645e67f5b6_15 {e with outcome := f} = ((review check_d5645e67f5b6_15 e).1, f check_d5645e67f5b6_15.subject) :=
  ⟨recorded_iff check_d5645e67f5b6_15 e, outcome_independent check_d5645e67f5b6_15 e f⟩
example : tests check_d5645e67f5b6_15 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第十一条（节选）　地段医院和乡、镇卫生院负责开展本地区孕产妇、婴幼儿保健服务。
地方治理明确措施的记录
-/
def check_014077948906_11 : Rule :=
  ⟨"地段医院和乡、镇卫生院负责", ["开展"], "本地区孕产妇、婴幼儿保健服务"⟩
theorem rule_014077948906_11 (e : Evidence) (f : String → Fact) :
    ((review check_014077948906_11 e).1 = .recorded ↔
      check_014077948906_11.verbs ≠ [] ∧ e.scope check_014077948906_11.context = .yes ∧
      e.sameSubject check_014077948906_11.subject = .yes ∧
      ∀ v ∈ check_014077948906_11.verbs, e.measure v check_014077948906_11.subject = .yes) ∧
    review check_014077948906_11 {e with outcome := f} = ((review check_014077948906_11 e).1, f check_014077948906_11.subject) :=
  ⟨recorded_iff check_014077948906_11 e, outcome_independent check_014077948906_11 e f⟩
example : tests check_014077948906_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第六条（节选）　为经营者提供政策、信息咨询服务，维护经营者的合法权益；
地方治理明确措施的记录
-/
def check_8e8be50d9280_6 : Rule :=
  ⟨"为经营者提供政策、信息咨询服务，", ["维护"], "经营者的合法权益"⟩
theorem rule_8e8be50d9280_6 (e : Evidence) (f : String → Fact) :
    ((review check_8e8be50d9280_6 e).1 = .recorded ↔
      check_8e8be50d9280_6.verbs ≠ [] ∧ e.scope check_8e8be50d9280_6.context = .yes ∧
      e.sameSubject check_8e8be50d9280_6.subject = .yes ∧
      ∀ v ∈ check_8e8be50d9280_6.verbs, e.measure v check_8e8be50d9280_6.subject = .yes) ∧
    review check_8e8be50d9280_6 {e with outcome := f} = ((review check_8e8be50d9280_6 e).1, f check_8e8be50d9280_6.subject) :=
  ⟨recorded_iff check_8e8be50d9280_6 e, outcome_independent check_8e8be50d9280_6 e f⟩
example : tests check_8e8be50d9280_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第二条（节选）　经国务院批准，设立上海市漕河泾新兴技术开发区（以下简称开发区）。
地方治理明确措施的记录
-/
def check_572b20767c6d_2 : Rule :=
  ⟨"经国务院批准，", ["设立"], "上海市漕河泾新兴技术开发区（以下简称开发区）"⟩
theorem rule_572b20767c6d_2 (e : Evidence) (f : String → Fact) :
    ((review check_572b20767c6d_2 e).1 = .recorded ↔
      check_572b20767c6d_2.verbs ≠ [] ∧ e.scope check_572b20767c6d_2.context = .yes ∧
      e.sameSubject check_572b20767c6d_2.subject = .yes ∧
      ∀ v ∈ check_572b20767c6d_2.verbs, e.measure v check_572b20767c6d_2.subject = .yes) ∧
    review check_572b20767c6d_2 {e with outcome := f} = ((review check_572b20767c6d_2 e).1, f check_572b20767c6d_2.subject) :=
  ⟨recorded_iff check_572b20767c6d_2 e, outcome_independent check_572b20767c6d_2 e f⟩
example : tests check_572b20767c6d_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第十一条（节选）　本市加强与长江三角洲区域相关省、市的燃气工作合作，推动燃气设施互联互通，加强信息共享、执法协作和应急联动，促进燃气事业高质量协同发展。
地方治理明确措施的记录
-/
def check_177d5a71248a_11 : Rule :=
  ⟨"本市加强与长江三角洲区域相关省、市的燃气工作合作，", ["推动"], "燃气设施互联互通"⟩
theorem rule_177d5a71248a_11 (e : Evidence) (f : String → Fact) :
    ((review check_177d5a71248a_11 e).1 = .recorded ↔
      check_177d5a71248a_11.verbs ≠ [] ∧ e.scope check_177d5a71248a_11.context = .yes ∧
      e.sameSubject check_177d5a71248a_11.subject = .yes ∧
      ∀ v ∈ check_177d5a71248a_11.verbs, e.measure v check_177d5a71248a_11.subject = .yes) ∧
    review check_177d5a71248a_11 {e with outcome := f} = ((review check_177d5a71248a_11 e).1, f check_177d5a71248a_11.subject) :=
  ⟨recorded_iff check_177d5a71248a_11 e, outcome_independent check_177d5a71248a_11 e f⟩
example : tests check_177d5a71248a_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第二条（节选）　本市根据国家有关规定和经济社会发展状况，不断完善社会救助体系，推进城乡社会救助一体化建设，健全社会救助制度，逐步提高社会救助水平。
地方治理明确措施的记录
-/
def check_f63336d1b683_2 : Rule :=
  ⟨"本市根据国家有关规定和经济社会发展状况，不断", ["完善"], "社会救助体系"⟩
theorem rule_f63336d1b683_2 (e : Evidence) (f : String → Fact) :
    ((review check_f63336d1b683_2 e).1 = .recorded ↔
      check_f63336d1b683_2.verbs ≠ [] ∧ e.scope check_f63336d1b683_2.context = .yes ∧
      e.sameSubject check_f63336d1b683_2.subject = .yes ∧
      ∀ v ∈ check_f63336d1b683_2.verbs, e.measure v check_f63336d1b683_2.subject = .yes) ∧
    review check_f63336d1b683_2 {e with outcome := f} = ((review check_f63336d1b683_2 e).1, f check_f63336d1b683_2.subject) :=
  ⟨recorded_iff check_f63336d1b683_2 e, outcome_independent check_f63336d1b683_2 e f⟩
example : tests check_f63336d1b683_2 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第三十二条（节选）　本市推动与国内其他地区开展科技创新合作，建立科学研究、人才交流、成果转化、产业对接等常态化合作交流机制，促进人才、技术、资金等创新要素合理流动和协同发展。
地方治理明确措施的记录
-/
def check_c4b09f2502ad_32 : Rule :=
  ⟨"本市推动与国内其他地区开展科技创新合作，", ["建立"], "科学研究、人才交流、成果转化、产业对接等常态化合作交流机制"⟩
theorem rule_c4b09f2502ad_32 (e : Evidence) (f : String → Fact) :
    ((review check_c4b09f2502ad_32 e).1 = .recorded ↔
      check_c4b09f2502ad_32.verbs ≠ [] ∧ e.scope check_c4b09f2502ad_32.context = .yes ∧
      e.sameSubject check_c4b09f2502ad_32.subject = .yes ∧
      ∀ v ∈ check_c4b09f2502ad_32.verbs, e.measure v check_c4b09f2502ad_32.subject = .yes) ∧
    review check_c4b09f2502ad_32 {e with outcome := f} = ((review check_c4b09f2502ad_32 e).1, f check_c4b09f2502ad_32.subject) :=
  ⟨recorded_iff check_c4b09f2502ad_32 e, outcome_independent check_c4b09f2502ad_32 e f⟩
example : tests check_c4b09f2502ad_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第七条（节选）　市红十字会在中国红十字会总会指导下，开展与其他省、自治区、直辖市红十字会的交流与合作，加强同香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流，发展同其他国家的地方红十字会和红新月会的友好合作，参与国际红十字和红新月运动事务。
地方治理明确措施的记录
-/
def check_ed8919f13dc8_7 : Rule :=
  ⟨"市红十字会在中国红十字会总会指导下，开展与其他省、自治区、直辖市红十字会的交流与合作，", ["加强"], "同香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流"⟩
theorem rule_ed8919f13dc8_7 (e : Evidence) (f : String → Fact) :
    ((review check_ed8919f13dc8_7 e).1 = .recorded ↔
      check_ed8919f13dc8_7.verbs ≠ [] ∧ e.scope check_ed8919f13dc8_7.context = .yes ∧
      e.sameSubject check_ed8919f13dc8_7.subject = .yes ∧
      ∀ v ∈ check_ed8919f13dc8_7.verbs, e.measure v check_ed8919f13dc8_7.subject = .yes) ∧
    review check_ed8919f13dc8_7 {e with outcome := f} = ((review check_ed8919f13dc8_7 e).1, f check_ed8919f13dc8_7.subject) :=
  ⟨recorded_iff check_ed8919f13dc8_7 e, outcome_independent check_ed8919f13dc8_7 e f⟩
example : tests check_ed8919f13dc8_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第七条（节选）　本市支持与绿色建筑相关的科学研究、技术开发、先进技术推广，鼓励绿色建材、建筑新型能源系统、建筑工业化、智能建造、绿色运行等领域的关键核心技术攻关，推进产学研用深度融合，促进成果转化与应用推广。
鼓励和支持措施的记录
-/
def check_83b95ecc25f1_7 : Rule :=
  ⟨"本市支持与绿色建筑相关的科学研究、技术开发、先进技术推广，", ["鼓励"], "绿色建材、建筑新型能源系统、建筑工业化、智能建造、绿色运行等领域的关键核心技术攻关"⟩
theorem rule_83b95ecc25f1_7 (e : Evidence) (f : String → Fact) :
    ((review check_83b95ecc25f1_7 e).1 = .recorded ↔
      check_83b95ecc25f1_7.verbs ≠ [] ∧ e.scope check_83b95ecc25f1_7.context = .yes ∧
      e.sameSubject check_83b95ecc25f1_7.subject = .yes ∧
      ∀ v ∈ check_83b95ecc25f1_7.verbs, e.measure v check_83b95ecc25f1_7.subject = .yes) ∧
    review check_83b95ecc25f1_7 {e with outcome := f} = ((review check_83b95ecc25f1_7 e).1, f check_83b95ecc25f1_7.subject) :=
  ⟨recorded_iff check_83b95ecc25f1_7 e, outcome_independent check_83b95ecc25f1_7 e f⟩
example : tests check_83b95ecc25f1_7 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第四十四条（节选）　市和区人力资源社会保障行政管理部门，同级工会和企事业单位代表，通过劳动关系三方协商机制，共同推进企事业单位建立健全职工代表大会制度。
地方治理明确措施的记录
-/
def check_2e3e8cbd58a1_44 : Rule :=
  ⟨"市和区人力资源社会保障行政管理部门，同级工会和企事业单位代表，通过劳动关系三方协商机制，共同", ["推进"], "企事业单位建立健全职工代表大会制度"⟩
theorem rule_2e3e8cbd58a1_44 (e : Evidence) (f : String → Fact) :
    ((review check_2e3e8cbd58a1_44 e).1 = .recorded ↔
      check_2e3e8cbd58a1_44.verbs ≠ [] ∧ e.scope check_2e3e8cbd58a1_44.context = .yes ∧
      e.sameSubject check_2e3e8cbd58a1_44.subject = .yes ∧
      ∀ v ∈ check_2e3e8cbd58a1_44.verbs, e.measure v check_2e3e8cbd58a1_44.subject = .yes) ∧
    review check_2e3e8cbd58a1_44 {e with outcome := f} = ((review check_2e3e8cbd58a1_44 e).1, f check_2e3e8cbd58a1_44.subject) :=
  ⟨recorded_iff check_2e3e8cbd58a1_44 e, outcome_independent check_2e3e8cbd58a1_44 e f⟩
example : tests check_2e3e8cbd58a1_44 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四条（节选）　本市构建分布科学、覆盖广泛、结构合理、功能完善的行业协会商会组织布局，健全符合高质量社会主义市场经济体制发展要求的运行机制，加快培育发展战略性新兴产业和未来产业领域的行业协会商会，提升行业协会商会影响力和竞争力。
地方治理明确措施的记录
-/
def check_3795c534d58a_4 : Rule :=
  ⟨"本市构建分布科学、覆盖广泛、结构合理、功能完善的行业协会商会组织布局，", ["健全"], "符合高质量社会主义市场经济体制发展要求的运行机制"⟩
theorem rule_3795c534d58a_4 (e : Evidence) (f : String → Fact) :
    ((review check_3795c534d58a_4 e).1 = .recorded ↔
      check_3795c534d58a_4.verbs ≠ [] ∧ e.scope check_3795c534d58a_4.context = .yes ∧
      e.sameSubject check_3795c534d58a_4.subject = .yes ∧
      ∀ v ∈ check_3795c534d58a_4.verbs, e.measure v check_3795c534d58a_4.subject = .yes) ∧
    review check_3795c534d58a_4 {e with outcome := f} = ((review check_3795c534d58a_4 e).1, f check_3795c534d58a_4.subject) :=
  ⟨recorded_iff check_3795c534d58a_4 e, outcome_independent check_3795c534d58a_4 e f⟩
example : tests check_3795c534d58a_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第四十五条（节选）　市、区人民政府成立专门教育指导委员会，负责专门教育发展规划，开展专门学校入校和离校评估，研究确定专门学校教育管理等相关工作。
地方治理明确措施的记录
-/
def check_861079669184_45 : Rule :=
  ⟨"市、区人民政府成立专门教育指导委员会，负责专门教育发展规划，", ["开展"], "专门学校入校和离校评估"⟩
theorem rule_861079669184_45 (e : Evidence) (f : String → Fact) :
    ((review check_861079669184_45 e).1 = .recorded ↔
      check_861079669184_45.verbs ≠ [] ∧ e.scope check_861079669184_45.context = .yes ∧
      e.sameSubject check_861079669184_45.subject = .yes ∧
      ∀ v ∈ check_861079669184_45.verbs, e.measure v check_861079669184_45.subject = .yes) ∧
    review check_861079669184_45 {e with outcome := f} = ((review check_861079669184_45 e).1, f check_861079669184_45.subject) :=
  ⟨recorded_iff check_861079669184_45 e, outcome_independent check_861079669184_45 e f⟩
example : tests check_861079669184_45 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第三十一条（节选）　金融、市场监管等部门基于审慎监管原则，依法采取必要合理措施，保护金融消费者合法权益，提升监管协同效能，维护金融系统稳定运行。
地方治理明确措施的记录
-/
def check_61edc11408c6_31 : Rule :=
  ⟨"金融、市场监管等部门基于审慎监管原则，依法", ["采取"], "必要合理措施"⟩
theorem rule_61edc11408c6_31 (e : Evidence) (f : String → Fact) :
    ((review check_61edc11408c6_31 e).1 = .recorded ↔
      check_61edc11408c6_31.verbs ≠ [] ∧ e.scope check_61edc11408c6_31.context = .yes ∧
      e.sameSubject check_61edc11408c6_31.subject = .yes ∧
      ∀ v ∈ check_61edc11408c6_31.verbs, e.measure v check_61edc11408c6_31.subject = .yes) ∧
    review check_61edc11408c6_31 {e with outcome := f} = ((review check_61edc11408c6_31 e).1, f check_61edc11408c6_31.subject) :=
  ⟨recorded_iff check_61edc11408c6_31 e, outcome_independent check_61edc11408c6_31 e f⟩
example : tests check_61edc11408c6_31 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
