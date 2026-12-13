import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第七条（节选）　广播、电视、报刊、网站等媒体应当加强养犬知识宣传，引导养犬人文明养犬。
适用语境与履行义务
-/
def check_04aa9fbc68e8_7 : Rule :=
  ⟨"广播、电视、报刊、网站等媒体", "广播、电视、报刊、网站等媒体", "", "加强养犬知识宣传，引导养犬人文明养犬", .duty⟩
theorem rule_04aa9fbc68e8_7 (e : Evidence) :
    review check_04aa9fbc68e8_7 e = outcome check_04aa9fbc68e8_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_04aa9fbc68e8_7.context = .yes ∧ e.party check_04aa9fbc68e8_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04aa9fbc68e8_7.action = .yes ∧ qualification check_04aa9fbc68e8_7 e = .yes :=
  review_iff check_04aa9fbc68e8_7 e
example : tests check_04aa9fbc68e8_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第四条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，坚持以人民为中心，融入社会主义核心价值观，铸牢中华民族共同体意识，为推进中国式现代化克拉玛依实践提供法治保障。
适用语境与履行义务
-/
def check_cfaec50ad22c_4 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，坚持以人民为中心，融入社会主义核心价值观，铸牢中华民族共同体意识，为推进中国式现代化克拉玛依实践提供法治保障", .duty⟩
theorem rule_cfaec50ad22c_4 (e : Evidence) :
    review check_cfaec50ad22c_4 e = outcome check_cfaec50ad22c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfaec50ad22c_4.context = .yes ∧ e.party check_cfaec50ad22c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfaec50ad22c_4.action = .yes ∧ qualification check_cfaec50ad22c_4 e = .yes :=
  review_iff check_cfaec50ad22c_4 e
example : tests check_cfaec50ad22c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第十三条（节选）　人大街道工委根据工作需要可以在街道及辖区内的社区、企业、工业园区等建立人大代表联络站（点），联络站（点）协助人大街道工委开展相关工作。
适用语境与选择办理
-/
def check_896356ca6346_13 : Rule :=
  ⟨"人大街道工委根据工作需要", "人大街道工委根据工作需要", "", "在街道及辖区内的社区、企业、工业园区等建立人大代表联络站（点），联络站（点）协助人大街道工委开展相关工作", .choice⟩
theorem rule_896356ca6346_13 (e : Evidence) :
    review check_896356ca6346_13 e = outcome check_896356ca6346_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_896356ca6346_13.context = .yes ∧ e.party check_896356ca6346_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_896356ca6346_13.action = .yes ∧ qualification check_896356ca6346_13 e = .yes :=
  review_iff check_896356ca6346_13 e
example : tests check_896356ca6346_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第十九条（节选）　市、区人民政府应当推动互联网租赁电动自行车与城市公共交通融合发展。
适用语境与履行义务
-/
def check_d722b24661b9_19 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "", "推动互联网租赁电动自行车与城市公共交通融合发展", .duty⟩
theorem rule_d722b24661b9_19 (e : Evidence) :
    review check_d722b24661b9_19 e = outcome check_d722b24661b9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d722b24661b9_19.context = .yes ∧ e.party check_d722b24661b9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d722b24661b9_19.action = .yes ∧ qualification check_d722b24661b9_19 e = .yes :=
  review_iff check_d722b24661b9_19 e
example : tests check_d722b24661b9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第二十四条（节选）　（四）教育部门应当会同有关部门推动招生入学入园、学习资源、师生成长发展、校园安全管理、教育督导监测等教育教学和教育管理类智慧应用场景建设。
适用语境与履行义务
-/
def check_5c48229f8231_24 : Rule :=
  ⟨"（四）教育部门", "（四）教育部门", "", "会同有关部门推动招生入学入园、学习资源、师生成长发展、校园安全管理、教育督导监测等教育教学和教育管理类智慧应用场景建设", .duty⟩
theorem rule_5c48229f8231_24 (e : Evidence) :
    review check_5c48229f8231_24 e = outcome check_5c48229f8231_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c48229f8231_24.context = .yes ∧ e.party check_5c48229f8231_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c48229f8231_24.action = .yes ∧ qualification check_5c48229f8231_24 e = .yes :=
  review_iff check_5c48229f8231_24 e
example : tests check_5c48229f8231_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
