import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第三十五条（节选）　鼓励有关组织和个人合理利用名城资源，遵循必要适度原则，依法开展下列有利于历史文化保护与传承的项目和活动：（一）发掘、整理、传承、弘扬富有地方特色的传统文化；（二）宣传、展示、传习梅林戏、大源傩舞、上青古乐等非物质文化遗产代表性项目，开展民间艺术表演和具有地方特色的文化主题活动；（三）设立主题博物馆、陈列馆、纪念馆、艺术馆以及历史名人、文化研究基地；（四）开展传统饮食文化的研究和开发经营；（五）开发、制作、销售具有地方特色的艺术品、纪念品、民间工艺品，发展传统作坊、研学等文旅项目；（六）其他有利于历史文化保护与传承的项目和活动。
按项核对政策支持
-/
def check_f75aaeb10db0_35 : Rule :=
  ⟨"鼓励有关组织和个人合理利用名城资源，遵循必要适度原则，依法开展下列有利于历史文化保护与传承的项目和活动：", .support, ["发掘、整理、传承、弘扬富有地方特色的传统文化", "宣传、展示、传习梅林戏、大源傩舞、上青古乐等非物质文化遗产代表性项目，开展民间艺术表演和具有地方特色的文化主题活动", "设立主题博物馆、陈列馆、纪念馆、艺术馆以及历史名人、文化研究基地", "开展传统饮食文化的研究和开发经营", "开发、制作、销售具有地方特色的艺术品、纪念品、民间工艺品，发展传统作坊、研学等文旅项目", "其他有利于历史文化保护与传承的项目和活动"]⟩
theorem rule_f75aaeb10db0_35 (i : Nat) (e : Evidence) :
    review check_f75aaeb10db0_35 i e = positive check_f75aaeb10db0_35.mode ↔
    e.scope check_f75aaeb10db0_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f75aaeb10db0_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f75aaeb10db0_35 i e
example : tests check_f75aaeb10db0_35 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第十八条（节选）　海绵城市设施的运行维护责任人按照下列规定确定：（一）政府投资的公园广场、道路桥梁、河道等建设项目的海绵城市设施，由其所属的行业主管部门或者其委托单位负责运行维护；（二）公共建筑、商业楼宇、住宅小区、工业厂区等的海绵城市设施，由所有权人或者其委托单位负责运行维护；（三）通过特许经营、政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，按照合同约定进行运行维护；（四）海绵城市设施竣工验收合格后未完成移交的，由建设单位负责运行维护；（五）海绵城市设施运行维护责任人不明确的，按照谁使用、谁维护的原则进行运行维护。
按项核对办理规定
-/
def check_53a1c2d03c6e_18 : Rule :=
  ⟨"海绵城市设施的运行维护责任人按照下列规定确定：", .standard, ["政府投资的公园广场、道路桥梁、河道等建设项目的海绵城市设施，由其所属的行业主管部门或者其委托单位负责运行维护", "公共建筑、商业楼宇、住宅小区、工业厂区等的海绵城市设施，由所有权人或者其委托单位负责运行维护", "通过特许经营、政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，按照合同约定进行运行维护", "海绵城市设施竣工验收合格后未完成移交的，由建设单位负责运行维护", "海绵城市设施运行维护责任人不明确的，按照谁使用、谁维护的原则进行运行维护"]⟩
theorem rule_53a1c2d03c6e_18 (i : Nat) (e : Evidence) :
    review check_53a1c2d03c6e_18 i e = positive check_53a1c2d03c6e_18.mode ↔
    e.scope check_53a1c2d03c6e_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53a1c2d03c6e_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53a1c2d03c6e_18 i e
example : tests check_53a1c2d03c6e_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
