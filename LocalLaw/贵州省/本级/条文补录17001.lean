import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第四十四条（节选）　县级以上人民政府应当支持种业企业整合育种力量和资源，促进技术、人才、资源、设备、资金等要素向企业集聚，在规划选址、用地保障等方面给予政策支持；
同一主体整组行为的履行义务
-/
def check_b2202d0dd9e2_44 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "支持种业企业整合育种力量和资源，促进技术、人才、资源、设备、资金等要素向企业集聚，在规划选址、用地保障等方面给予政策支持", .duty⟩
theorem rule_b2202d0dd9e2_44 (e : Evidence) :
    review check_b2202d0dd9e2_44 e = outcome check_b2202d0dd9e2_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2202d0dd9e2_44.context = .yes ∧ e.party check_b2202d0dd9e2_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2202d0dd9e2_44.action = .yes ∧ qualification check_b2202d0dd9e2_44 e = .yes :=
  review_iff check_b2202d0dd9e2_44 e
example : tests check_b2202d0dd9e2_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第五十一条（节选）　省、市州人民政府应当加强国家级、省级良种繁育基地的建设和管理，根据种业振兴行动方案的有关要求和本地实际，制定基地发展规划和管理办法，合理配置建设用地，通过良种生产补贴、基地设施建设补助等政策措施，促进生产要素向国家级、省级良种繁育基地聚集。
同一主体整组行为的履行义务
-/
def check_b2202d0dd9e2_51 : Rule :=
  ⟨"本条适用范围与共同条件", "省、市州人民政府", "", "加强国家级、省级良种繁育基地的建设和管理，根据种业振兴行动方案的有关要求和本地实际，制定基地发展规划和管理办法，合理配置建设用地，通过良种生产补贴、基地设施建设补助等政策措施，促进生产要素向国家级、省级良种繁育基地聚集", .duty⟩
theorem rule_b2202d0dd9e2_51 (e : Evidence) :
    review check_b2202d0dd9e2_51 e = outcome check_b2202d0dd9e2_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2202d0dd9e2_51.context = .yes ∧ e.party check_b2202d0dd9e2_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2202d0dd9e2_51.action = .yes ∧ qualification check_b2202d0dd9e2_51 e = .yes :=
  review_iff check_b2202d0dd9e2_51 e
example : tests check_b2202d0dd9e2_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第四十条（节选）　大数据安全责任人应当协助公安机关、国家安全机关依法查处危害国家安全、公共安全及其他犯罪行为，为预防、侦查危害国家安全、公共安全及其他犯罪活动提供相关资料、数据和技术接口等支持。
同一主体整组行为的履行义务
-/
def check_a29264758ec6_40 : Rule :=
  ⟨"本条适用范围与共同条件", "大数据安全责任人", "", "协助公安机关、国家安全机关依法查处危害国家安全、公共安全及其他犯罪行为，为预防、侦查危害国家安全、公共安全及其他犯罪活动提供相关资料、数据和技术接口等支持", .duty⟩
theorem rule_a29264758ec6_40 (e : Evidence) :
    review check_a29264758ec6_40 e = outcome check_a29264758ec6_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_40.context = .yes ∧ e.party check_a29264758ec6_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_40.action = .yes ∧ qualification check_a29264758ec6_40 e = .yes :=
  review_iff check_a29264758ec6_40 e
example : tests check_a29264758ec6_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第十条（节选）　各级人民政府及其有关部门、生产经营单位以及新闻、出版、广播、影视、网络等媒体单位与各级各类学校应当采取多种形式宣传普及安全生产法律、法规和安全生产知识，增强全社会的安全生产意识和安全防范能力。
同一主体整组行为的履行义务
-/
def check_440172a91365_10 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及其有关部门、生产经营单位以及新闻、出版、广播、影视、网络等媒体单位与各级各类学校", "", "采取多种形式宣传普及安全生产法律、法规和安全生产知识，增强全社会的安全生产意识和安全防范能力", .duty⟩
theorem rule_440172a91365_10 (e : Evidence) :
    review check_440172a91365_10 e = outcome check_440172a91365_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_440172a91365_10.context = .yes ∧ e.party check_440172a91365_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_440172a91365_10.action = .yes ∧ qualification check_440172a91365_10 e = .yes :=
  review_iff check_440172a91365_10 e
example : tests check_440172a91365_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第五十五条（节选）　矿山、建筑施工、金属冶炼、城市轨道交通运营单位和危险物品的生产、经营、储存单位，应当建立应急救援组织，配备必要的应急救援物资和个人防护装备。
同一主体整组行为的履行义务
-/
def check_440172a91365_55 : Rule :=
  ⟨"本条适用范围与共同条件", "矿山、建筑施工、金属冶炼、城市轨道交通运营单位和危险物品的生产、经营、储存单位", "", "建立应急救援组织，配备必要的应急救援物资和个人防护装备", .duty⟩
theorem rule_440172a91365_55 (e : Evidence) :
    review check_440172a91365_55 e = outcome check_440172a91365_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_440172a91365_55.context = .yes ∧ e.party check_440172a91365_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_440172a91365_55.action = .yes ∧ qualification check_440172a91365_55 e = .yes :=
  review_iff check_440172a91365_55 e
example : tests check_440172a91365_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第三条（节选）　县级人民政府可以根据实际情况确定并公告实行鸡、鸭、鹅定点屠宰的区域。
同一主体整组行为的选择办理
-/
def check_a05095de9da9_3 : Rule :=
  ⟨"本条适用范围与共同条件", "县级人民政府", "", "根据实际情况确定并公告实行鸡、鸭、鹅定点屠宰的区域", .choice⟩
theorem rule_a05095de9da9_3 (e : Evidence) :
    review check_a05095de9da9_3 e = outcome check_a05095de9da9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a05095de9da9_3.context = .yes ∧ e.party check_a05095de9da9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a05095de9da9_3.action = .yes ∧ qualification check_a05095de9da9_3 e = .yes :=
  review_iff check_a05095de9da9_3 e
example : tests check_a05095de9da9_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第六条（节选）　司法行政、市场监管、卫生健康、应急、海关、交通运输、人力资源社会保障、文化和旅游、民政等部门应当按照各自职责开展禁毒工作。
同一主体整组行为的履行义务
-/
def check_e776f1680922_6 : Rule :=
  ⟨"本条适用范围与共同条件", "司法行政、市场监管、卫生健康、应急、海关、交通运输、人力资源社会保障、文化和旅游、民政等部门", "", "按照各自职责开展禁毒工作", .duty⟩
theorem rule_e776f1680922_6 (e : Evidence) :
    review check_e776f1680922_6 e = outcome check_e776f1680922_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e776f1680922_6.context = .yes ∧ e.party check_e776f1680922_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e776f1680922_6.action = .yes ∧ qualification check_e776f1680922_6 e = .yes :=
  review_iff check_e776f1680922_6 e
example : tests check_e776f1680922_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第二十一条（节选）　禁毒委员会应当组织、协调相关成员单位，加强对强制隔离戒毒工作的支持和指导。
同一主体整组行为的履行义务
-/
def check_e776f1680922_21 : Rule :=
  ⟨"本条适用范围与共同条件", "禁毒委员会", "", "组织、协调相关成员单位，加强对强制隔离戒毒工作的支持和指导", .duty⟩
theorem rule_e776f1680922_21 (e : Evidence) :
    review check_e776f1680922_21 e = outcome check_e776f1680922_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e776f1680922_21.context = .yes ∧ e.party check_e776f1680922_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e776f1680922_21.action = .yes ∧ qualification check_e776f1680922_21 e = .yes :=
  review_iff check_e776f1680922_21 e
example : tests check_e776f1680922_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第二十九条（节选）　被判处3年以下有期徒刑、拘役，被决定予以强制性教育措施的人员有吸毒行为的，其刑罚、强制性教育措施执行完毕后，或者被判处管制、缓刑的人员有吸毒行为的，公安机关可以依法采取相应的戒毒措施。
同一主体整组行为的选择办理
-/
def check_e776f1680922_29 : Rule :=
  ⟨"被判处3年以下有期徒刑、拘役，被决定予以强制性教育措施的人员有吸毒行为的，其刑罚、强制性教育措施执行完毕后，或者被判处管制、缓刑的人员有吸毒行为的", "公安机关", "", "依法采取相应的戒毒措施", .choice⟩
theorem rule_e776f1680922_29 (e : Evidence) :
    review check_e776f1680922_29 e = outcome check_e776f1680922_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e776f1680922_29.context = .yes ∧ e.party check_e776f1680922_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e776f1680922_29.action = .yes ∧ qualification check_e776f1680922_29 e = .yes :=
  review_iff check_e776f1680922_29 e
example : tests check_e776f1680922_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
