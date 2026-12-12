import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第四条（节选）　市、区（市）人民政府负责本行政区域内的学校周边环境管理工作，建立健全学校周边安全综合治理工作机制，定期组织相关部门开展联合检查，统筹协调解决学校周边环境管理中的重大问题和重大事项。
层级职责核对
-/
def check_97450335b7fc_4 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .assignment, "本行政区域内的学校周边环境管理工作，建立健全学校周边安全综合治理工作机制，定期组织相关部门开展联合检查，统筹协调解决学校周边环境管理中的重大问题和重大事项"⟩
theorem rule_97450335b7fc_4 (e : Evidence) :
    review check_97450335b7fc_4 e = .differentLevel ↔
    (e check_97450335b7fc_4).area = .yes ∧ ∃ k, (e check_97450335b7fc_4).category = some k ∧
      k ∉ check_97450335b7fc_4.named := other_level_iff check_97450335b7fc_4 e
example : tests check_97450335b7fc_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第二十四条（节选）　市、区（市）人民政府及其有关部门应当加大对国家机关、事业单位拖欠市场主体账款的清理力度，并通过加强预算管理、严格责任追究等措施，建立防范和治理国家机关、事业单位拖欠市场主体账款的长效机制和约束惩戒机制。
层级履行核对
-/
def check_41a42e14d482_24 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "加大对国家机关、事业单位拖欠市场主体账款的清理力度，并通过加强预算管理、严格责任追究等措施，建立防范和治理国家机关、事业单位拖欠市场主体账款的长效机制和约束惩戒机制"⟩
theorem rule_41a42e14d482_24 (e : Evidence) :
    review check_41a42e14d482_24 e = .differentLevel ↔
    (e check_41a42e14d482_24).area = .yes ∧ ∃ k, (e check_41a42e14d482_24).category = some k ∧
      k ∉ check_41a42e14d482_24.named := other_level_iff check_41a42e14d482_24 e
example : tests check_41a42e14d482_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第三十四条（节选）　市、区（市）人民政府应当根据产业发展需要积极开展招商引资，规范工作程序，优化招商服务，提高招商引资工作效能。
层级履行核对
-/
def check_41a42e14d482_34 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "根据产业发展需要积极开展招商引资，规范工作程序，优化招商服务，提高招商引资工作效能"⟩
theorem rule_41a42e14d482_34 (e : Evidence) :
    review check_41a42e14d482_34 e = .differentLevel ↔
    (e check_41a42e14d482_34).area = .yes ∧ ∃ k, (e check_41a42e14d482_34).category = some k ∧
      k ∉ check_41a42e14d482_34.named := other_level_iff check_41a42e14d482_34 e
example : tests check_41a42e14d482_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第二十六条（节选）　市、区（市）人民政府应当统筹谋划，整合利用传统村落周边自然景观、历史文化资源、红色文化遗迹等，发展乡村旅游、农业生态旅游、红色旅游，打造传统村落旅游目的地、精品旅游线路，推动旅游景区建设与传统村落旅游开发有机衔接。
层级履行核对
-/
def check_0d3a89d2005b_26 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "统筹谋划，整合利用传统村落周边自然景观、历史文化资源、红色文化遗迹等，发展乡村旅游、农业生态旅游、红色旅游，打造传统村落旅游目的地、精品旅游线路，推动旅游景区建设与传统村落旅游开发有机衔接"⟩
theorem rule_0d3a89d2005b_26 (e : Evidence) :
    review check_0d3a89d2005b_26 e = .differentLevel ↔
    (e check_0d3a89d2005b_26).area = .yes ∧ ∃ k, (e check_0d3a89d2005b_26).category = some k ∧
      k ∉ check_0d3a89d2005b_26.named := other_level_iff check_0d3a89d2005b_26 e
example : tests check_0d3a89d2005b_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第二十九条（节选）　市、区（市）人民政府应当在政策、资金、基础设施建设等方面，支持集中连片保护利用的传统村落。
层级履行核对
-/
def check_0d3a89d2005b_29 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "在政策、资金、基础设施建设等方面，支持集中连片保护利用的传统村落"⟩
theorem rule_0d3a89d2005b_29 (e : Evidence) :
    review check_0d3a89d2005b_29 e = .differentLevel ↔
    (e check_0d3a89d2005b_29).area = .yes ∧ ∃ k, (e check_0d3a89d2005b_29).category = some k ∧
      k ∉ check_0d3a89d2005b_29.named := other_level_iff check_0d3a89d2005b_29 e
example : tests check_0d3a89d2005b_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第四条（节选）　市、区（市）人民政府负责组织领导本行政区域内古树名木的保护管理工作，并将古树名木的保护纳入城乡总体规划。
层级职责核对
-/
def check_2063620f0223_4 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .assignment, "组织领导本行政区域内古树名木的保护管理工作，并将古树名木的保护纳入城乡总体规划"⟩
theorem rule_2063620f0223_4 (e : Evidence) :
    review check_2063620f0223_4 e = .differentLevel ↔
    (e check_2063620f0223_4).area = .yes ∧ ∃ k, (e check_2063620f0223_4).category = some k ∧
      k ∉ check_2063620f0223_4.named := other_level_iff check_2063620f0223_4 e
example : tests check_2063620f0223_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第六条（节选）　市、区（市）人民政府应当加强与大运河沿线相关地市的区域协作，做好管理衔接，深入挖掘大运河文化价值，共同推动大运河文化遗产保护、传承和利用。
层级履行核对
-/
def check_fbddfb168f8a_6 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "加强与大运河沿线相关地市的区域协作，做好管理衔接，深入挖掘大运河文化价值，共同推动大运河文化遗产保护、传承和利用"⟩
theorem rule_fbddfb168f8a_6 (e : Evidence) :
    review check_fbddfb168f8a_6 e = .differentLevel ↔
    (e check_fbddfb168f8a_6).area = .yes ∧ ∃ k, (e check_fbddfb168f8a_6).category = some k ∧
      k ∉ check_fbddfb168f8a_6.named := other_level_iff check_fbddfb168f8a_6 e
example : tests check_fbddfb168f8a_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第二十七条（节选）　市、区（市）人民政府及有关部门应当深入挖掘和弘扬大运河承载的文化价值和精神内涵，提升展示利用水平，增强传承活力，推动大运河文化遗产创造性转化和创新性发展。
层级履行核对
-/
def check_fbddfb168f8a_27 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "深入挖掘和弘扬大运河承载的文化价值和精神内涵，提升展示利用水平，增强传承活力，推动大运河文化遗产创造性转化和创新性发展"⟩
theorem rule_fbddfb168f8a_27 (e : Evidence) :
    review check_fbddfb168f8a_27 e = .differentLevel ↔
    (e check_fbddfb168f8a_27).area = .yes ∧ ∃ k, (e check_fbddfb168f8a_27).category = some k ∧
      k ∉ check_fbddfb168f8a_27.named := other_level_iff check_fbddfb168f8a_27 e
example : tests check_fbddfb168f8a_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第二十四条（节选）　市、区（市）人民政府有关部门应当优化监管方式，按照无事不扰、无据不查的原则实施监督检查，提升执法效能，减少对企业正常生产经营活动的影响。
层级履行核对
-/
def check_b0b9e1d36b95_24 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), false, .duty, "优化监管方式，按照无事不扰、无据不查的原则实施监督检查，提升执法效能，减少对企业正常生产经营活动的影响"⟩
theorem rule_b0b9e1d36b95_24 (e : Evidence) :
    review check_b0b9e1d36b95_24 e = .differentLevel ↔
    (e check_b0b9e1d36b95_24).area = .yes ∧ ∃ k, (e check_b0b9e1d36b95_24).category = some k ∧
      k ∉ check_b0b9e1d36b95_24.named := other_level_iff check_b0b9e1d36b95_24 e
example : tests check_b0b9e1d36b95_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第四条（节选）　市、区（市）人民政府负责本辖区内饮用水水源保护工作，将饮用水水源保护纳入环境保护规划和水资源综合规划，建立饮用水水源保护协调机制。
层级职责核对
-/
def check_c4070f56d359_4 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .assignment, "本辖区内饮用水水源保护工作，将饮用水水源保护纳入环境保护规划和水资源综合规划，建立饮用水水源保护协调机制"⟩
theorem rule_c4070f56d359_4 (e : Evidence) :
    review check_c4070f56d359_4 e = .differentLevel ↔
    (e check_c4070f56d359_4).area = .yes ∧ ∃ k, (e check_c4070f56d359_4).category = some k ∧
      k ∉ check_c4070f56d359_4.named := other_level_iff check_c4070f56d359_4 e
example : tests check_c4070f56d359_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第六条（节选）　市人民政府应当对全市水资源利用进行合理规划，饮用水优先开发使用地表水；
层级履行核对
-/
def check_c4070f56d359_6 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "对全市水资源利用进行合理规划，饮用水优先开发使用地表水"⟩
theorem rule_c4070f56d359_6 (e : Evidence) :
    review check_c4070f56d359_6 e = .differentLevel ↔
    (e check_c4070f56d359_6).area = .yes ∧ ∃ k, (e check_c4070f56d359_6).category = some k ∧
      k ∉ check_c4070f56d359_6.named := other_level_iff check_c4070f56d359_6 e
example : tests check_c4070f56d359_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
