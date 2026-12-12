import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第二十五条（节选）　公益广告主管部门应当制定并公布年度公益广告活动规划；交通运输、住房和城乡建设、城市管理、市场监督管理、通信等有关部门和单位应当运用各类社会媒介刊播公益广告；
两项义务分句核对
-/
def check_67704c2485db_25 : Rule :=
  ⟨⟨"公益广告主管部门", .must, "制定并公布年度公益广告活动规划"⟩, ⟨"交通运输、住房和城乡建设、城市管理、市场监督管理、通信等有关部门和单位", .must, "运用各类社会媒介刊播公益广告"⟩⟩
theorem rule_67704c2485db_25 (e : Evidence) :
    review check_67704c2485db_25 e = (.satisfied, .satisfied) ↔
      (e.applies true check_67704c2485db_25.first = .yes ∧ e.happened true check_67704c2485db_25.first = desired .must) ∧
      (e.applies false check_67704c2485db_25.second = .yes ∧ e.happened false check_67704c2485db_25.second = desired .must) :=
  both_iff check_67704c2485db_25 e
example : tests check_67704c2485db_25 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当依法行政、文明执法，坚持管理与服务相结合，引导食品小作坊、小经营店和小摊点合法经营，并为其从事生产经营活动提供便利条件，不得违规收取任何费用。
先义务后禁止分句核对
-/
def check_c120e6d173dc_7 : Rule :=
  ⟨⟨"市、县（市、区）人民政府及其有关部门", .must, "依法行政、文明执法，坚持管理与服务相结合，引导食品小作坊、小经营店和小摊点合法经营，并为其从事生产经营活动提供便利条件"⟩, ⟨"市、县（市、区）人民政府及其有关部门", .mustNot, "违规收取任何费用"⟩⟩
theorem rule_c120e6d173dc_7 (e : Evidence) :
    review check_c120e6d173dc_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c120e6d173dc_7.first = .yes ∧ e.happened true check_c120e6d173dc_7.first = desired .must) ∧
      (e.applies false check_c120e6d173dc_7.second = .yes ∧ e.happened false check_c120e6d173dc_7.second = desired .mustNot) :=
  both_iff check_c120e6d173dc_7 e
example : tests check_c120e6d173dc_7 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
