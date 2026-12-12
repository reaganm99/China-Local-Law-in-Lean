import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第二十七条（节选）　县（市、区）人民政府有关主管部门、乡（镇）人民政府、街道办事处应当按照科学选址、合理设计、因地制宜的原则，在中心村、农村社区综合服务中心、文化活动中心、学校、集贸市场、乡村旅游景点等人口集中区域新建、改建公共厕所，并建立健全日常管护机制，
并列行为核对
-/
def check_b649b4c03e2e_27 : Rule := ⟨"县（市、区）人民政府有关主管部门、乡（镇）人民政府、街道办事处", "按照科学选址、合理设计、因地制宜的原则，在中心村、农村社区综合服务中心、文化活动中心、学校、集贸市场、乡村旅游景点等人口集中区域新建、改建公共厕所", .none, "建立健全日常管护机制"⟩
theorem rule_b649b4c03e2e_27 (e : Evidence) :
    review check_b649b4c03e2e_27 e = .met ↔ fulfilled check_b649b4c03e2e_27 e :=
  met_iff check_b649b4c03e2e_27 e
example : tests check_b649b4c03e2e_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第十条（节选）　农贸市场开办者应当加强农贸市场日常管理，建立健全食品安全、环境卫生、经营秩序、突发事件应急处置等制度，并在显著位置公示市场管理制度、管理人员、投诉举报方式等信息。
并列行为核对
-/
def check_52ca4ea54e95_10 : Rule := ⟨"农贸市场开办者", "加强农贸市场日常管理，建立健全食品安全、环境卫生、经营秩序、突发事件应急处置等制度", .none, "在显著位置公示市场管理制度、管理人员、投诉举报方式等信息"⟩
theorem rule_52ca4ea54e95_10 (e : Evidence) :
    review check_52ca4ea54e95_10 e = .met ↔ fulfilled check_52ca4ea54e95_10 e :=
  met_iff check_52ca4ea54e95_10 e
example : tests check_52ca4ea54e95_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第十九条（节选）　农贸市场开办者应当设置符合标准的公平秤，定期维修送检，并妥善保管，
并列行为核对
-/
def check_52ca4ea54e95_19 : Rule := ⟨"农贸市场开办者", "设置符合标准的公平秤，定期维修送检", .none, "妥善保管"⟩
theorem rule_52ca4ea54e95_19 (e : Evidence) :
    review check_52ca4ea54e95_19 e = .met ↔ fulfilled check_52ca4ea54e95_19 e :=
  met_iff check_52ca4ea54e95_19 e
example : tests check_52ca4ea54e95_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第二十三条（节选）　在城市公共绿地内开设商业、服务摊点的，应当持市场监督管理部门批准的营业执照，在公共绿地管理单位指定的地点从事经营活动，并遵守公共绿地和市场监督管理的有关规定。
并列行为核对
-/
def check_4759872cec30_23 : Rule := ⟨"在城市公共绿地内开设商业、服务摊点的，", "持市场监督管理部门批准的营业执照，在公共绿地管理单位指定的地点从事经营活动", .none, "遵守公共绿地和市场监督管理的有关规定"⟩
theorem rule_4759872cec30_23 (e : Evidence) :
    review check_4759872cec30_23 e = .met ↔ fulfilled check_4759872cec30_23 e :=
  met_iff check_4759872cec30_23 e
example : tests check_4759872cec30_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第二十条（节选）　市、县（市、区）人民政府、开发区（园区）管委会应当制定清除冰雪预案并组织实施，
并列行为核对
-/
def check_0a0afbdea6a5_20 : Rule := ⟨"市、县（市、区）人民政府、开发区（园区）管委会", "制定清除冰雪预案", .none, "组织实施"⟩
theorem rule_0a0afbdea6a5_20 (e : Evidence) :
    review check_0a0afbdea6a5_20 e = .met ↔ fulfilled check_0a0afbdea6a5_20 e :=
  met_iff check_0a0afbdea6a5_20 e
example : tests check_0a0afbdea6a5_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第二十七条（节选）　市、县（市、区）人民政府、开发区（园区）管委会、市新区办应当加大投入，加强并完善与文明行为促进工作有关基础设施的规划、建设和管理。
并列行为核对
-/
def check_54c40e0d3ebe_27 : Rule := ⟨"市、县（市、区）人民政府、开发区（园区）管委会、市新区办", "加大投入，加强", .none, "完善与文明行为促进工作有关基础设施的规划、建设和管理"⟩
theorem rule_54c40e0d3ebe_27 (e : Evidence) :
    review check_54c40e0d3ebe_27 e = .met ↔ fulfilled check_54c40e0d3ebe_27 e :=
  met_iff check_54c40e0d3ebe_27 e
example : tests check_54c40e0d3ebe_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
