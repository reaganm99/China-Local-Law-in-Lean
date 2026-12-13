import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第十五条（节选）　申请人以书面形式承诺符合办理条件并提供相关材料的，承办部门应当直接作出决定。
应为事项正反记录核对
-/
def check_5f37970b3d5d_15 : Rule :=
  ⟨"申请人以书面形式承诺符合办理条件并提供相关材料的，承办部门", .duty, "直接作出决定"⟩
theorem rule_5f37970b3d5d_15 (e : Evidence) :
    (review check_5f37970b3d5d_15 e = present check_5f37970b3d5d_15.mode ↔ eligible check_5f37970b3d5d_15 e ∧
      e.confirms check_5f37970b3d5d_15.conduct = .yes ∧ e.refutes check_5f37970b3d5d_15.conduct = .no) ∧
    (review check_5f37970b3d5d_15 e = absent check_5f37970b3d5d_15.mode ↔ eligible check_5f37970b3d5d_15 e ∧
      e.confirms check_5f37970b3d5d_15.conduct = .no ∧ e.refutes check_5f37970b3d5d_15.conduct = .yes) ∧
    (review check_5f37970b3d5d_15 e = .conflict ↔ eligible check_5f37970b3d5d_15 e ∧
      e.confirms check_5f37970b3d5d_15.conduct = .yes ∧ e.refutes check_5f37970b3d5d_15.conduct = .yes) :=
  outcomes check_5f37970b3d5d_15 e
example : tests check_5f37970b3d5d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第二十二条（节选）　有关主管部门应当根据城市功能定位、发展规划以及区域布局等相关规定，按照规定程序制定产业引导政策，并向社会公布。
应为事项正反记录核对
-/
def check_5f37970b3d5d_22 : Rule :=
  ⟨"有关主管部门", .duty, "根据城市功能定位、发展规划以及区域布局等相关规定，按照规定程序制定产业引导政策，并向社会公布"⟩
theorem rule_5f37970b3d5d_22 (e : Evidence) :
    (review check_5f37970b3d5d_22 e = present check_5f37970b3d5d_22.mode ↔ eligible check_5f37970b3d5d_22 e ∧
      e.confirms check_5f37970b3d5d_22.conduct = .yes ∧ e.refutes check_5f37970b3d5d_22.conduct = .no) ∧
    (review check_5f37970b3d5d_22 e = absent check_5f37970b3d5d_22.mode ↔ eligible check_5f37970b3d5d_22 e ∧
      e.confirms check_5f37970b3d5d_22.conduct = .no ∧ e.refutes check_5f37970b3d5d_22.conduct = .yes) ∧
    (review check_5f37970b3d5d_22 e = .conflict ↔ eligible check_5f37970b3d5d_22 e ∧
      e.confirms check_5f37970b3d5d_22.conduct = .yes ∧ e.refutes check_5f37970b3d5d_22.conduct = .yes) :=
  outcomes check_5f37970b3d5d_22 e
example : tests check_5f37970b3d5d_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第二十四条（节选）　市场监督管理部门以及相关部门应当优化市场主体普通注销程序，精简注销申请材料，压缩办理时间，降低注销成本。
应为事项正反记录核对
-/
def check_5f37970b3d5d_24 : Rule :=
  ⟨"市场监督管理部门以及相关部门", .duty, "优化市场主体普通注销程序，精简注销申请材料，压缩办理时间，降低注销成本"⟩
theorem rule_5f37970b3d5d_24 (e : Evidence) :
    (review check_5f37970b3d5d_24 e = present check_5f37970b3d5d_24.mode ↔ eligible check_5f37970b3d5d_24 e ∧
      e.confirms check_5f37970b3d5d_24.conduct = .yes ∧ e.refutes check_5f37970b3d5d_24.conduct = .no) ∧
    (review check_5f37970b3d5d_24 e = absent check_5f37970b3d5d_24.mode ↔ eligible check_5f37970b3d5d_24 e ∧
      e.confirms check_5f37970b3d5d_24.conduct = .no ∧ e.refutes check_5f37970b3d5d_24.conduct = .yes) ∧
    (review check_5f37970b3d5d_24 e = .conflict ↔ eligible check_5f37970b3d5d_24 e ∧
      e.confirms check_5f37970b3d5d_24.conduct = .yes ∧ e.refutes check_5f37970b3d5d_24.conduct = .yes) :=
  outcomes check_5f37970b3d5d_24 e
example : tests check_5f37970b3d5d_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第三十条（节选）　现有驻园单位和住户的生产和生活活动应当遵守公园管理制度。
应为事项正反记录核对
-/
def check_ef5102b19337_30 : Rule :=
  ⟨"现有驻园单位和住户的生产和生活活动", .duty, "遵守公园管理制度"⟩
theorem rule_ef5102b19337_30 (e : Evidence) :
    (review check_ef5102b19337_30 e = present check_ef5102b19337_30.mode ↔ eligible check_ef5102b19337_30 e ∧
      e.confirms check_ef5102b19337_30.conduct = .yes ∧ e.refutes check_ef5102b19337_30.conduct = .no) ∧
    (review check_ef5102b19337_30 e = absent check_ef5102b19337_30.mode ↔ eligible check_ef5102b19337_30 e ∧
      e.confirms check_ef5102b19337_30.conduct = .no ∧ e.refutes check_ef5102b19337_30.conduct = .yes) ∧
    (review check_ef5102b19337_30 e = .conflict ↔ eligible check_ef5102b19337_30 e ∧
      e.confirms check_ef5102b19337_30.conduct = .yes ∧ e.refutes check_ef5102b19337_30.conduct = .yes) :=
  outcomes check_ef5102b19337_30 e
example : tests check_ef5102b19337_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_8f14e4ea4198_6 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_8f14e4ea4198_6 (e : Evidence) :
    (review check_8f14e4ea4198_6 e = present check_8f14e4ea4198_6.mode ↔ eligible check_8f14e4ea4198_6 e ∧
      e.confirms check_8f14e4ea4198_6.conduct = .yes ∧ e.refutes check_8f14e4ea4198_6.conduct = .no) ∧
    (review check_8f14e4ea4198_6 e = absent check_8f14e4ea4198_6.mode ↔ eligible check_8f14e4ea4198_6 e ∧
      e.confirms check_8f14e4ea4198_6.conduct = .no ∧ e.refutes check_8f14e4ea4198_6.conduct = .yes) ∧
    (review check_8f14e4ea4198_6 e = .conflict ↔ eligible check_8f14e4ea4198_6 e ∧
      e.confirms check_8f14e4ea4198_6.conduct = .yes ∧ e.refutes check_8f14e4ea4198_6.conduct = .yes) :=
  outcomes check_8f14e4ea4198_6 e
example : tests check_8f14e4ea4198_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第十二条（节选）　街道办事处、镇人民政府应当和责任人签订协议书，将责任区的具体范围和责任要求告知责任人，并负责指导、监督、检查市容和环境卫生责任区责任的落实。
应为事项正反记录核对
-/
def check_da9342de2aa1_12 : Rule :=
  ⟨"街道办事处、镇人民政府", .duty, "和责任人签订协议书，将责任区的具体范围和责任要求告知责任人，并负责指导、监督、检查市容和环境卫生责任区责任的落实"⟩
theorem rule_da9342de2aa1_12 (e : Evidence) :
    (review check_da9342de2aa1_12 e = present check_da9342de2aa1_12.mode ↔ eligible check_da9342de2aa1_12 e ∧
      e.confirms check_da9342de2aa1_12.conduct = .yes ∧ e.refutes check_da9342de2aa1_12.conduct = .no) ∧
    (review check_da9342de2aa1_12 e = absent check_da9342de2aa1_12.mode ↔ eligible check_da9342de2aa1_12 e ∧
      e.confirms check_da9342de2aa1_12.conduct = .no ∧ e.refutes check_da9342de2aa1_12.conduct = .yes) ∧
    (review check_da9342de2aa1_12 e = .conflict ↔ eligible check_da9342de2aa1_12 e ∧
      e.confirms check_da9342de2aa1_12.conduct = .yes ∧ e.refutes check_da9342de2aa1_12.conduct = .yes) :=
  outcomes check_da9342de2aa1_12 e
example : tests check_da9342de2aa1_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第十七条（节选）　业主委员会应当就业主共同决定事项向业主大会提出讨论方案。
应为事项正反记录核对
-/
def check_fe565ba2ea69_17 : Rule :=
  ⟨"业主委员会", .duty, "就业主共同决定事项向业主大会提出讨论方案"⟩
theorem rule_fe565ba2ea69_17 (e : Evidence) :
    (review check_fe565ba2ea69_17 e = present check_fe565ba2ea69_17.mode ↔ eligible check_fe565ba2ea69_17 e ∧
      e.confirms check_fe565ba2ea69_17.conduct = .yes ∧ e.refutes check_fe565ba2ea69_17.conduct = .no) ∧
    (review check_fe565ba2ea69_17 e = absent check_fe565ba2ea69_17.mode ↔ eligible check_fe565ba2ea69_17 e ∧
      e.confirms check_fe565ba2ea69_17.conduct = .no ∧ e.refutes check_fe565ba2ea69_17.conduct = .yes) ∧
    (review check_fe565ba2ea69_17 e = .conflict ↔ eligible check_fe565ba2ea69_17 e ∧
      e.confirms check_fe565ba2ea69_17.conduct = .yes ∧ e.refutes check_fe565ba2ea69_17.conduct = .yes) :=
  outcomes check_fe565ba2ea69_17 e
example : tests check_fe565ba2ea69_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
