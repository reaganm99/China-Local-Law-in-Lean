import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当按照全省数字产业发展要求，结合本地区实际，通过规划引导、政策支持、市场主体培育等方式，重点推动集成电路、高端软件、数字安防、网络通信、智能计算、新型显示、新型元器件及材料、网络安全等产业发展，促进云计算、大数据、物联网、人工智能等技术与各产业深度融合，培育区块链、量子信息、柔性电子、虚拟现实等产业发展。
整句前提与履行义务
-/
def check_8874c67ea657_25 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "按照全省数字产业发展要求，结合本地区实际，通过规划引导、政策支持、市场主体培育等方式，重点推动集成电路、高端软件、数字安防、网络通信、智能计算、新型显示、新型元器件及材料、网络安全等产业发展，促进云计算、大数据、物联网、人工智能等技术与各产业深度融合，培育区块链、量子信息、柔性电子、虚拟现实等产业发展", .duty⟩
theorem rule_8874c67ea657_25 (e : Evidence) :
    review check_8874c67ea657_25 e = outcome check_8874c67ea657_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8874c67ea657_25.context = .yes ∧ e.party check_8874c67ea657_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8874c67ea657_25.action = .yes ∧ qualification check_8874c67ea657_25 e = .yes :=
  review_iff check_8874c67ea657_25 e
example : tests check_8874c67ea657_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第五条（节选）　除依法履行行政管理职责的组织按照法律、行政法规规定设立检验机构外，依法履行行政管理职责的组织不得与检验机构存在隶属关系或者其他利益关系。
整句前提与禁止行为
-/
def check_07db8d648960_5 : Rule :=
  ⟨"除依法履行行政管理职责的组织按照法律、行政法规规定设立检验机构外", "依法履行行政管理职责的组织", "", "与检验机构存在隶属关系或者其他利益关系", .ban⟩
theorem rule_07db8d648960_5 (e : Evidence) :
    review check_07db8d648960_5 e = outcome check_07db8d648960_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_07db8d648960_5.context = .yes ∧ e.party check_07db8d648960_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07db8d648960_5.action = .yes ∧ qualification check_07db8d648960_5 e = .yes :=
  review_iff check_07db8d648960_5 e
example : tests check_07db8d648960_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第十九条（节选）　监护人对被监护人实施家庭暴力，严重侵犯被监护人合法权益的，其他有监护资格的人、单位可以向人民法院起诉要求变更监护关系或者要求监护人承担相应的法律责任。
整句前提与选择办理
-/
def check_87c4c658a4ee_19 : Rule :=
  ⟨"监护人对被监护人实施家庭暴力，严重侵犯被监护人合法权益的", "其他有监护资格的人、单位", "", "向人民法院起诉要求变更监护关系或者要求监护人承担相应的法律责任", .choice⟩
theorem rule_87c4c658a4ee_19 (e : Evidence) :
    review check_87c4c658a4ee_19 e = outcome check_87c4c658a4ee_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_87c4c658a4ee_19.context = .yes ∧ e.party check_87c4c658a4ee_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87c4c658a4ee_19.action = .yes ∧ qualification check_87c4c658a4ee_19 e = .yes :=
  review_iff check_87c4c658a4ee_19 e
example : tests check_87c4c658a4ee_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
