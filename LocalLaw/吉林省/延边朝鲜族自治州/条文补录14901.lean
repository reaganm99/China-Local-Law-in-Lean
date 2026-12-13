import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第十八条（节选）　生产经营单位应当建立健全并落实生产安全事故隐患排查治理制度，及时发现并消除事故隐患。
明示主体的整句履行义务
-/
def check_485532ed9ccc_18 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "建立健全并落实生产安全事故隐患排查治理制度，及时发现并消除事故隐患", .duty⟩
theorem rule_485532ed9ccc_18 (e : Evidence) :
    review check_485532ed9ccc_18 e = outcome check_485532ed9ccc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_18.context = .yes ∧ e.party check_485532ed9ccc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_18.action = .yes ∧ qualification check_485532ed9ccc_18 e = .yes :=
  review_iff check_485532ed9ccc_18 e
example : tests check_485532ed9ccc_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第三十五条（节选）　应急管理部门应当将监督检查情况向社会公示。
明示主体的整句履行义务
-/
def check_485532ed9ccc_35 : Rule :=
  ⟨"应急管理部门", "应急管理部门", "", "将监督检查情况向社会公示", .duty⟩
theorem rule_485532ed9ccc_35 (e : Evidence) :
    review check_485532ed9ccc_35 e = outcome check_485532ed9ccc_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_35.context = .yes ∧ e.party check_485532ed9ccc_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_35.action = .yes ∧ qualification check_485532ed9ccc_35 e = .yes :=
  review_iff check_485532ed9ccc_35 e
example : tests check_485532ed9ccc_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9
原文节选
第三十七条（节选）　生产经营单位应当根据有关法律、法规、规章和相关标准，结合本单位组织管理体系、生产规模和可能发生的事故特点，确立本单位的应急预案体系，编制相应的应急预案，并定期进行演练。
明示主体的整句履行义务
-/
def check_485532ed9ccc_37 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "根据有关法律、法规、规章和相关标准，结合本单位组织管理体系、生产规模和可能发生的事故特点，确立本单位的应急预案体系，编制相应的应急预案，并定期进行演练", .duty⟩
theorem rule_485532ed9ccc_37 (e : Evidence) :
    review check_485532ed9ccc_37 e = outcome check_485532ed9ccc_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_485532ed9ccc_37.context = .yes ∧ e.party check_485532ed9ccc_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485532ed9ccc_37.action = .yes ∧ qualification check_485532ed9ccc_37 e = .yes :=
  review_iff check_485532ed9ccc_37 e
example : tests check_485532ed9ccc_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第三十九条（节选）　卫生健康主管部门和医疗机构应当推进医疗卫生行业文明建设，将文明行医纳入医疗卫生管理工作规范，加强医护人员医德医风建设，优化服务流程，促进医患沟通，维护良好就医环境。
明示主体的整句履行义务
-/
def check_79ab1049284c_39 : Rule :=
  ⟨"卫生健康主管部门和医疗机构", "卫生健康主管部门和医疗机构", "", "推进医疗卫生行业文明建设，将文明行医纳入医疗卫生管理工作规范，加强医护人员医德医风建设，优化服务流程，促进医患沟通，维护良好就医环境", .duty⟩
theorem rule_79ab1049284c_39 (e : Evidence) :
    review check_79ab1049284c_39 e = outcome check_79ab1049284c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_79ab1049284c_39.context = .yes ∧ e.party check_79ab1049284c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79ab1049284c_39.action = .yes ∧ qualification check_79ab1049284c_39 e = .yes :=
  review_iff check_79ab1049284c_39 e
example : tests check_79ab1049284c_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
