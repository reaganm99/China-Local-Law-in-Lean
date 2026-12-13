import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第三条（节选）　新时代“两个健康”先行区建设工作，应当坚持中国共产党的领导，贯彻新发展理念，坚持公平竞争，遵循市场规律，支持改革创新，加强法治保障，鼓励、支持、引导非公有制经济发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fe79acee7f5_3 : Rule :=
  ⟨"新时代“两个健康”先行区建设工作，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，贯彻新发展理念，坚持公平竞争，遵循市场规律，支持改革创新，加强法治保障，鼓励、支持、引导非公有制经济发展", .duty⟩
theorem rule_9fe79acee7f5_3 (e : Evidence) :
    review check_9fe79acee7f5_3 e = outcome check_9fe79acee7f5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fe79acee7f5_3.context = .yes ∧ e.party check_9fe79acee7f5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fe79acee7f5_3.action = .yes ∧ qualification check_9fe79acee7f5_3 e = .yes :=
  review_iff check_9fe79acee7f5_3 e
example : tests check_9fe79acee7f5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当加强平台、项目、成果、要素等创新资源统筹布局，推动科技创新与实体经济深度融合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9fe79acee7f5_15 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "加强平台、项目、成果、要素等创新资源统筹布局，推动科技创新与实体经济深度融合", .duty⟩
theorem rule_9fe79acee7f5_15 (e : Evidence) :
    review check_9fe79acee7f5_15 e = outcome check_9fe79acee7f5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fe79acee7f5_15.context = .yes ∧ e.party check_9fe79acee7f5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fe79acee7f5_15.action = .yes ∧ qualification check_9fe79acee7f5_15 e = .yes :=
  review_iff check_9fe79acee7f5_15 e
example : tests check_9fe79acee7f5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《温州市企业商业秘密保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a7ad2b109cc
原文节选
第七条（节选）　企业应当采取与商业秘密的商业价值、获取的难易程度等因素相适应、合理且具有针对性的保密措施，防止商业秘密泄露。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d815f93018e_7 : Rule :=
  ⟨"企业", "企业", "", "采取与商业秘密的商业价值、获取的难易程度等因素相适应、合理且具有针对性的保密措施，防止商业秘密泄露", .duty⟩
theorem rule_6d815f93018e_7 (e : Evidence) :
    review check_6d815f93018e_7 e = outcome check_6d815f93018e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d815f93018e_7.context = .yes ∧ e.party check_6d815f93018e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d815f93018e_7.action = .yes ∧ qualification check_6d815f93018e_7 e = .yes :=
  review_iff check_6d815f93018e_7 e
example : tests check_6d815f93018e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第十四条（节选）　电子身份标识应当记载养犬人姓名或者单位名称、地址、联系方式，犬只品种、出生时间以及其他信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_997e8192ec38_14 : Rule :=
  ⟨"电子身份标识", "本分句依上下文确定的适用主体", "", "记载养犬人姓名或者单位名称、地址、联系方式，犬只品种、出生时间以及其他信息", .duty⟩
theorem rule_997e8192ec38_14 (e : Evidence) :
    review check_997e8192ec38_14 e = outcome check_997e8192ec38_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_997e8192ec38_14.context = .yes ∧ e.party check_997e8192ec38_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_997e8192ec38_14.action = .yes ∧ qualification check_997e8192ec38_14 e = .yes :=
  review_iff check_997e8192ec38_14 e
example : tests check_997e8192ec38_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立犬只收容留检场所，对无主犬、弃养犬、没收犬只等实施收容、留检、救助、处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_997e8192ec38_26 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "建立犬只收容留检场所，对无主犬、弃养犬、没收犬只等实施收容、留检、救助、处置", .duty⟩
theorem rule_997e8192ec38_26 (e : Evidence) :
    review check_997e8192ec38_26 e = outcome check_997e8192ec38_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_997e8192ec38_26.context = .yes ∧ e.party check_997e8192ec38_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_997e8192ec38_26.action = .yes ∧ qualification check_997e8192ec38_26 e = .yes :=
  review_iff check_997e8192ec38_26 e
example : tests check_997e8192ec38_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第三条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2036c93dbaf_3 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_e2036c93dbaf_3 (e : Evidence) :
    review check_e2036c93dbaf_3 e = outcome check_e2036c93dbaf_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2036c93dbaf_3.context = .yes ∧ e.party check_e2036c93dbaf_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2036c93dbaf_3.action = .yes ∧ qualification check_e2036c93dbaf_3 e = .yes :=
  review_iff check_e2036c93dbaf_3 e
example : tests check_e2036c93dbaf_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第二十条（节选）　申请砍伐树木，应当提交拟砍伐树木的品种、数量、规格、位置和权属人意见等材料。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef31bf28e3d3_20 : Rule :=
  ⟨"申请砍伐树木，", "本分句依上下文确定的适用主体", "", "提交拟砍伐树木的品种、数量、规格、位置和权属人意见等材料", .duty⟩
theorem rule_ef31bf28e3d3_20 (e : Evidence) :
    review check_ef31bf28e3d3_20 e = outcome check_ef31bf28e3d3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef31bf28e3d3_20.context = .yes ∧ e.party check_ef31bf28e3d3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef31bf28e3d3_20.action = .yes ∧ qualification check_ef31bf28e3d3_20 e = .yes :=
  review_iff check_ef31bf28e3d3_20 e
example : tests check_ef31bf28e3d3_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第十五条（节选）　永嘉县农业农村主管部门和其他有关部门、乡（镇）人民政府应当采取措施，指导农业生产者科学、合理地使用化肥和农药，推广先进农业生产技术，发展生态农业，控制农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_081b90d7483a_15 : Rule :=
  ⟨"永嘉县农业农村主管部门和其他有关部门、乡（镇）人民政府", "永嘉县农业农村主管部门和其他有关部门、乡（镇）人民政府", "", "采取措施，指导农业生产者科学、合理地使用化肥和农药，推广先进农业生产技术，发展生态农业，控制农业面源污染", .duty⟩
theorem rule_081b90d7483a_15 (e : Evidence) :
    review check_081b90d7483a_15 e = outcome check_081b90d7483a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_081b90d7483a_15.context = .yes ∧ e.party check_081b90d7483a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_081b90d7483a_15.action = .yes ∧ qualification check_081b90d7483a_15 e = .yes :=
  review_iff check_081b90d7483a_15 e
example : tests check_081b90d7483a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第十六条（节选）　永嘉县渔业渔政主管部门应当根据实际需要，定期或者不定期地组织开展水生生物资源增殖放流，丰富水生生物种群。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_081b90d7483a_16 : Rule :=
  ⟨"永嘉县渔业渔政主管部门", "永嘉县渔业渔政主管部门", "", "根据实际需要，定期或者不定期地组织开展水生生物资源增殖放流，丰富水生生物种群", .duty⟩
theorem rule_081b90d7483a_16 (e : Evidence) :
    review check_081b90d7483a_16 e = outcome check_081b90d7483a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_081b90d7483a_16.context = .yes ∧ e.party check_081b90d7483a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_081b90d7483a_16.action = .yes ∧ qualification check_081b90d7483a_16 e = .yes :=
  review_iff check_081b90d7483a_16 e
example : tests check_081b90d7483a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
