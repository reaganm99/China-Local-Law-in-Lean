import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第五条（节选）　市、县级人民政府应当深入推进依法行政，全面建设法治政府，打造稳定公平透明、可预期的法治化营商环境。
层级履行核对
-/
def check_3940ffaaecd4_5 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "深入推进依法行政，全面建设法治政府，打造稳定公平透明、可预期的法治化营商环境"⟩
theorem rule_3940ffaaecd4_5 (e : Evidence) :
    review check_3940ffaaecd4_5 e = .differentLevel ↔
    (e check_3940ffaaecd4_5).area = .yes ∧ ∃ k, (e check_3940ffaaecd4_5).category = some k ∧
      k ∉ check_3940ffaaecd4_5.named := other_level_iff check_3940ffaaecd4_5 e
example : tests check_3940ffaaecd4_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第六条（节选）　市、县级人民政府应当深化营商环境重点领域改革创新，优化市场主体全生命周期服务监管，依法探索具体可行的新经验新做法，实现制度集成创新。
层级履行核对
-/
def check_3940ffaaecd4_6 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "深化营商环境重点领域改革创新，优化市场主体全生命周期服务监管，依法探索具体可行的新经验新做法，实现制度集成创新"⟩
theorem rule_3940ffaaecd4_6 (e : Evidence) :
    review check_3940ffaaecd4_6 e = .differentLevel ↔
    (e check_3940ffaaecd4_6).area = .yes ∧ ∃ k, (e check_3940ffaaecd4_6).category = some k ∧
      k ∉ check_3940ffaaecd4_6.named := other_level_iff check_3940ffaaecd4_6 e
example : tests check_3940ffaaecd4_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第十一条（节选）　市、县级人民政府应当发挥天然气气源地及清洁能源基地等比较优势，为市场主体提供更好用气、用电等生产要素保障，增强市场主体竞争力。
层级履行核对
-/
def check_3940ffaaecd4_11 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥天然气气源地及清洁能源基地等比较优势，为市场主体提供更好用气、用电等生产要素保障，增强市场主体竞争力"⟩
theorem rule_3940ffaaecd4_11 (e : Evidence) :
    review check_3940ffaaecd4_11 e = .differentLevel ↔
    (e check_3940ffaaecd4_11).area = .yes ∧ ∃ k, (e check_3940ffaaecd4_11).category = some k ∧
      k ∉ check_3940ffaaecd4_11.named := other_level_iff check_3940ffaaecd4_11 e
example : tests check_3940ffaaecd4_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第十三条（节选）　市、县级人民政府应当建立健全政府承诺、社会监督和失信问责机制，加大对政府采购、政府和社会资本合作、招标投标、招商引资、政府债务等重点领域政务失信行为的监督力度，通过预算管理、绩效考核、审计监督以及督促整改、责任追究、补偿救济等方式，纠正政务失信行为。
层级履行核对
-/
def check_3940ffaaecd4_13 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立健全政府承诺、社会监督和失信问责机制，加大对政府采购、政府和社会资本合作、招标投标、招商引资、政府债务等重点领域政务失信行为的监督力度，通过预算管理、绩效考核、审计监督以及督促整改、责任追究、补偿救济等方式，纠正政务失信行为"⟩
theorem rule_3940ffaaecd4_13 (e : Evidence) :
    review check_3940ffaaecd4_13 e = .differentLevel ↔
    (e check_3940ffaaecd4_13).area = .yes ∧ ∃ k, (e check_3940ffaaecd4_13).category = some k ∧
      k ∉ check_3940ffaaecd4_13.named := other_level_iff check_3940ffaaecd4_13 e
example : tests check_3940ffaaecd4_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第二十九条（节选）　市、县级人民政府及其有关部门应当优化消费环境，出台扩大消费政策措施，消除不合理限制，简化占用公共场地开展促销活动审批流程，为市场主体经营创造便利条件。
层级履行核对
-/
def check_3940ffaaecd4_29 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "优化消费环境，出台扩大消费政策措施，消除不合理限制，简化占用公共场地开展促销活动审批流程，为市场主体经营创造便利条件"⟩
theorem rule_3940ffaaecd4_29 (e : Evidence) :
    review check_3940ffaaecd4_29 e = .differentLevel ↔
    (e check_3940ffaaecd4_29).area = .yes ∧ ∃ k, (e check_3940ffaaecd4_29).category = some k ∧
      k ∉ check_3940ffaaecd4_29.named := other_level_iff check_3940ffaaecd4_29 e
example : tests check_3940ffaaecd4_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第六条（节选）　市、县级人民政府负责组织领导辖区内农贸市场规划建设和监督管理工作，建立农贸市场管理协调机制，协调解决农贸市场建设管理中的重大问题，制定支持农贸市场发展的政策措施。
层级职责核对
-/
def check_f239a5ad7142_6 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "组织领导辖区内农贸市场规划建设和监督管理工作，建立农贸市场管理协调机制，协调解决农贸市场建设管理中的重大问题，制定支持农贸市场发展的政策措施"⟩
theorem rule_f239a5ad7142_6 (e : Evidence) :
    review check_f239a5ad7142_6 e = .differentLevel ↔
    (e check_f239a5ad7142_6).area = .yes ∧ ∃ k, (e check_f239a5ad7142_6).category = some k ∧
      k ∉ check_f239a5ad7142_6.named := other_level_iff check_f239a5ad7142_6 e
example : tests check_f239a5ad7142_6 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第九条（节选）　市、县级人民政府应当对农贸市场管理工作中成绩显著的单位和个人，按照有关规定给予表扬或者奖励。
层级履行核对
-/
def check_f239a5ad7142_9 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对农贸市场管理工作中成绩显著的单位和个人，按照有关规定给予表扬或者奖励"⟩
theorem rule_f239a5ad7142_9 (e : Evidence) :
    review check_f239a5ad7142_9 e = .differentLevel ↔
    (e check_f239a5ad7142_9).area = .yes ∧ ∃ k, (e check_f239a5ad7142_9).category = some k ∧
      k ∉ check_f239a5ad7142_9.named := other_level_iff check_f239a5ad7142_9 e
example : tests check_f239a5ad7142_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第十四条（节选）　市、县级人民政府应当多元筹集资金，保障新建农贸市场的建设和已建成农贸市场的达标改造。
层级履行核对
-/
def check_f239a5ad7142_14 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "多元筹集资金，保障新建农贸市场的建设和已建成农贸市场的达标改造"⟩
theorem rule_f239a5ad7142_14 (e : Evidence) :
    review check_f239a5ad7142_14 e = .differentLevel ↔
    (e check_f239a5ad7142_14).area = .yes ∧ ∃ k, (e check_f239a5ad7142_14).category = some k ∧
      k ∉ check_f239a5ad7142_14.named := other_level_iff check_f239a5ad7142_14 e
example : tests check_f239a5ad7142_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第二十五条（节选）　市、县级人民政府市场监督管理部门应当会同有关部门，加强对农贸市场食品经营活动的监督管理，对市场开办者、市场经营者进行指导和培训，普及食品安全法律、法规以及食品安全标准和知识，建立对农贸市场的联合监督检查制度，对农贸市场食品安全、市容环境卫生、公共安全、经营秩序等情况开展监督检查。
层级履行核对
-/
def check_f239a5ad7142_25 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "会同有关部门，加强对农贸市场食品经营活动的监督管理，对市场开办者、市场经营者进行指导和培训，普及食品安全法律、法规以及食品安全标准和知识，建立对农贸市场的联合监督检查制度，对农贸市场食品安全、市容环境卫生、公共安全、经营秩序等情况开展监督检查"⟩
theorem rule_f239a5ad7142_25 (e : Evidence) :
    review check_f239a5ad7142_25 e = .differentLevel ↔
    (e check_f239a5ad7142_25).area = .yes ∧ ∃ k, (e check_f239a5ad7142_25).category = some k ∧
      k ∉ check_f239a5ad7142_25.named := other_level_iff check_f239a5ad7142_25 e
example : tests check_f239a5ad7142_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第二十二条（节选）　市、县级人民政府交通运输主管部门应当坚持成本监审原则，将成本监审作为确定和调整价格的重要程序，会同有关部门依法确定和调整城市公共汽车客运的票制票价。
层级履行核对
-/
def check_a1349aab887a_22 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "交通运输主管部门"), false, .duty, "坚持成本监审原则，将成本监审作为确定和调整价格的重要程序，会同有关部门依法确定和调整城市公共汽车客运的票制票价"⟩
theorem rule_a1349aab887a_22 (e : Evidence) :
    review check_a1349aab887a_22 e = .differentLevel ↔
    (e check_a1349aab887a_22).area = .yes ∧ ∃ k, (e check_a1349aab887a_22).category = some k ∧
      k ∉ check_a1349aab887a_22.named := other_level_iff check_a1349aab887a_22 e
example : tests check_a1349aab887a_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第十三条（节选）　县级人民政府文物主管部门应当自巴遗址遗迹保护范围公布之日起六个月内，设置保护标识，并根据需要设置界桩。
层级履行核对
-/
def check_0938bb995836_13 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "文物主管部门"), false, .duty, "自巴遗址遗迹保护范围公布之日起六个月内，设置保护标识，并根据需要设置界桩"⟩
theorem rule_0938bb995836_13 (e : Evidence) :
    review check_0938bb995836_13 e = .differentLevel ↔
    (e check_0938bb995836_13).area = .yes ∧ ∃ k, (e check_0938bb995836_13).category = some k ∧
      k ∉ check_0938bb995836_13.named := other_level_iff check_0938bb995836_13 e
example : tests check_0938bb995836_13 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第十八条（节选）　市、县级人民政府应当按照巴遗址遗迹保护规划合理利用本行政区域内的巴遗址遗迹，通过建立遗址公园、遗址博物馆、遗址陈列馆、主题教育基地等方式，开展学术研究、爱国主义教育、观光旅游等活动。
层级履行核对
-/
def check_0938bb995836_18 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照巴遗址遗迹保护规划合理利用本行政区域内的巴遗址遗迹，通过建立遗址公园、遗址博物馆、遗址陈列馆、主题教育基地等方式，开展学术研究、爱国主义教育、观光旅游等活动"⟩
theorem rule_0938bb995836_18 (e : Evidence) :
    review check_0938bb995836_18 e = .differentLevel ↔
    (e check_0938bb995836_18).area = .yes ∧ ∃ k, (e check_0938bb995836_18).category = some k ∧
      k ∉ check_0938bb995836_18.named := other_level_iff check_0938bb995836_18 e
example : tests check_0938bb995836_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第十条（节选）　市、县级人民政府应当确定责任区的具体范围、责任人以及责任要求。
层级履行核对
-/
def check_efa1d446a626_10 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "确定责任区的具体范围、责任人以及责任要求"⟩
theorem rule_efa1d446a626_10 (e : Evidence) :
    review check_efa1d446a626_10 e = .differentLevel ↔
    (e check_efa1d446a626_10).area = .yes ∧ ∃ k, (e check_efa1d446a626_10).category = some k ∧
      k ∉ check_efa1d446a626_10.named := other_level_iff check_efa1d446a626_10 e
example : tests check_efa1d446a626_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第六条（节选）　市、县级人民政府负责本行政区域内的红色文化遗存保护利用工作，将红色文化遗存保护利用纳入本级国民经济和社会发展规划、国土空间规划，并将红色文化遗存保护利用工作经费纳入同级预算。
层级职责核对
-/
def check_79bd50ab3973_6 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的红色文化遗存保护利用工作，将红色文化遗存保护利用纳入本级国民经济和社会发展规划、国土空间规划，并将红色文化遗存保护利用工作经费纳入同级预算"⟩
theorem rule_79bd50ab3973_6 (e : Evidence) :
    review check_79bd50ab3973_6 e = .differentLevel ↔
    (e check_79bd50ab3973_6).area = .yes ∧ ∃ k, (e check_79bd50ab3973_6).category = some k ∧
      k ∉ check_79bd50ab3973_6.named := other_level_iff check_79bd50ab3973_6 e
example : tests check_79bd50ab3973_6 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第十条（节选）　市、县级人民政府应当对在保护利用红色文化遗存工作中做出突出贡献的组织、个人依法给予表扬和奖励。
层级履行核对
-/
def check_79bd50ab3973_10 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在保护利用红色文化遗存工作中做出突出贡献的组织、个人依法给予表扬和奖励"⟩
theorem rule_79bd50ab3973_10 (e : Evidence) :
    review check_79bd50ab3973_10 e = .differentLevel ↔
    (e check_79bd50ab3973_10).area = .yes ∧ ∃ k, (e check_79bd50ab3973_10).category = some k ∧
      k ∉ check_79bd50ab3973_10.named := other_level_iff check_79bd50ab3973_10 e
example : tests check_79bd50ab3973_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第十条（节选）　市、县级人民政府应当根据本行政区域经济社会发展需要和水资源开发利用现状，遵循优先保障生活用水的原则，将水质良好、水量稳定的重要河流、水库等确定为集中式饮用水水源地。
层级履行核对
-/
def check_2e4ec1da35e5_10 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据本行政区域经济社会发展需要和水资源开发利用现状，遵循优先保障生活用水的原则，将水质良好、水量稳定的重要河流、水库等确定为集中式饮用水水源地"⟩
theorem rule_2e4ec1da35e5_10 (e : Evidence) :
    review check_2e4ec1da35e5_10 e = .differentLevel ↔
    (e check_2e4ec1da35e5_10).area = .yes ∧ ∃ k, (e check_2e4ec1da35e5_10).category = some k ∧
      k ∉ check_2e4ec1da35e5_10.named := other_level_iff check_2e4ec1da35e5_10 e
example : tests check_2e4ec1da35e5_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《达州市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
原文节选
第十五条（节选）　市、县级人民政府应当根据保护集中式饮用水水源的实际需要，在保护区和准保护区内采取相应的工程措施或者建设水源涵养林、护岸林和人工湿地等生态保护措施，保护水源水质。
层级履行核对
-/
def check_2e4ec1da35e5_15 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据保护集中式饮用水水源的实际需要，在保护区和准保护区内采取相应的工程措施或者建设水源涵养林、护岸林和人工湿地等生态保护措施，保护水源水质"⟩
theorem rule_2e4ec1da35e5_15 (e : Evidence) :
    review check_2e4ec1da35e5_15 e = .differentLevel ↔
    (e check_2e4ec1da35e5_15).area = .yes ∧ ∃ k, (e check_2e4ec1da35e5_15).category = some k ∧
      k ∉ check_2e4ec1da35e5_15.named := other_level_iff check_2e4ec1da35e5_15 e
example : tests check_2e4ec1da35e5_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
