import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第二十七条（节选）　市、县（市、区）人民政府农业农村主管部门应当指导农业生产经营者科学种植和养殖,科学合理施用农药、化肥等农业投入品,科学处置农用薄膜、农作物秸秆等农业废弃物,防止农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_463ffca66613_27 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村主管部门", "市、县（市、区）人民政府农业农村主管部门", "", "指导农业生产经营者科学种植和养殖,科学合理施用农药、化肥等农业投入品,科学处置农用薄膜、农作物秸秆等农业废弃物,防止农业面源污染", .duty⟩
theorem rule_463ffca66613_27 (e : Evidence) :
    review check_463ffca66613_27 e = outcome check_463ffca66613_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_463ffca66613_27.context = .yes ∧ e.party check_463ffca66613_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_463ffca66613_27.action = .yes ∧ qualification check_463ffca66613_27 e = .yes :=
  review_iff check_463ffca66613_27 e
example : tests check_463ffca66613_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第五条（节选）　爱卫会由同级人民政府的卫生健康、住房和城乡建设、城市管理综合执法、市场监督管理、农业农村、生态环境、公安、文化旅游、交通运输、烟草专卖、教育、体育、新闻出版、广播电视等主管部门和相关单位组成，爱卫会各成员单位应当按照各自的职责，共同做好爱国卫生工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aab4eb1745e5_5 : Rule :=
  ⟨"爱卫会由同级人民政府的卫生健康、住房和城乡建设、城市管理综合执法、市场监督管理、农业农村、生态环境、公安、文化旅游、交通运输、烟草专卖、教育、体育、新闻出版、广播电视等主管部门和相关单位组成", "爱卫会各成员单位", "", "按照各自的职责，共同做好爱国卫生工作", .duty⟩
theorem rule_aab4eb1745e5_5 (e : Evidence) :
    review check_aab4eb1745e5_5 e = outcome check_aab4eb1745e5_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_aab4eb1745e5_5.context = .yes ∧ e.party check_aab4eb1745e5_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aab4eb1745e5_5.action = .yes ∧ qualification check_aab4eb1745e5_5 e = .yes :=
  review_iff check_aab4eb1745e5_5 e
example : tests check_aab4eb1745e5_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第十条（节选）　防火期内，对可能引起森林、草原火灾的生活用火应当选择安全地点，采取防火措施，用火后彻底熄灭余火。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca3c3155b874_10 : Rule :=
  ⟨"防火期内，对可能引起森林、草原火灾的生活用火", "本分句依上下文确定的适用主体", "", "选择安全地点，采取防火措施，用火后彻底熄灭余火", .duty⟩
theorem rule_ca3c3155b874_10 (e : Evidence) :
    review check_ca3c3155b874_10 e = outcome check_ca3c3155b874_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca3c3155b874_10.context = .yes ∧ e.party check_ca3c3155b874_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca3c3155b874_10.action = .yes ∧ qualification check_ca3c3155b874_10 e = .yes :=
  review_iff check_ca3c3155b874_10 e
example : tests check_ca3c3155b874_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第十一条（节选）　防火期内，在森林防火区内因防治病虫鼠害、冻害等特殊情况确需野外用火的，应当经县级人民政府批准，并按照要求采取防火措施，严防失火；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca3c3155b874_11 : Rule :=
  ⟨"防火期内，在森林防火区内因防治病虫鼠害、冻害等特殊情况确需野外用火的，", "本分句依上下文确定的适用主体", "", "经县级人民政府批准，并按照要求采取防火措施，严防失火", .duty⟩
theorem rule_ca3c3155b874_11 (e : Evidence) :
    review check_ca3c3155b874_11 e = outcome check_ca3c3155b874_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca3c3155b874_11.context = .yes ∧ e.party check_ca3c3155b874_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca3c3155b874_11.action = .yes ∧ qualification check_ca3c3155b874_11 e = .yes :=
  review_iff check_ca3c3155b874_11 e
example : tests check_ca3c3155b874_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第十三条（节选）　承包经营草原的个人对其承包经营的草原，应当加强火源管理，消除火灾隐患，履行草原防火义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca3c3155b874_13 : Rule :=
  ⟨"承包经营草原的个人对其承包经营的草原，", "本分句依上下文确定的适用主体", "", "加强火源管理，消除火灾隐患，履行草原防火义务", .duty⟩
theorem rule_ca3c3155b874_13 (e : Evidence) :
    review check_ca3c3155b874_13 e = outcome check_ca3c3155b874_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca3c3155b874_13.context = .yes ∧ e.party check_ca3c3155b874_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca3c3155b874_13.action = .yes ∧ qualification check_ca3c3155b874_13 e = .yes :=
  review_iff check_ca3c3155b874_13 e
example : tests check_ca3c3155b874_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第十二条（节选）　市、县级人民政府可以建立非物质文化遗产展示、展览场馆、传承基地，对具有承德特色的丰宁满族剪纸、山庄老酒传统酿造技艺、板城烧锅酒五甑酿造技艺、元宵节（抡花）、满族二贵摔跤、宽城背杆等技艺和体育；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1996166b936_12 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "建立非物质文化遗产展示、展览场馆、传承基地，对具有承德特色的丰宁满族剪纸、山庄老酒传统酿造技艺、板城烧锅酒五甑酿造技艺、元宵节（抡花）、满族二贵摔跤、宽城背杆等技艺和体育", .choice⟩
theorem rule_e1996166b936_12 (e : Evidence) :
    review check_e1996166b936_12 e = outcome check_e1996166b936_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1996166b936_12.context = .yes ∧ e.party check_e1996166b936_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1996166b936_12.action = .yes ∧ qualification check_e1996166b936_12 e = .yes :=
  review_iff check_e1996166b936_12 e
example : tests check_e1996166b936_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
