import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第十七条（节选）　养殖生产者和渔业经营者合法经营的水域、滩涂及其设施、水产品和渔获物受法律保护，任何单位和个人不得破坏和侵占。
适用语境与禁止行为
-/
def check_9fa4ccb2e777_17 : Rule :=
  ⟨"养殖生产者和渔业经营者合法经营的水域、滩涂及其设施、水产品和渔获物受法律保护", "任何单位和个人", "", "破坏和侵占", .ban⟩
theorem rule_9fa4ccb2e777_17 (e : Evidence) :
    review check_9fa4ccb2e777_17 e = outcome check_9fa4ccb2e777_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9fa4ccb2e777_17.context = .yes ∧ e.party check_9fa4ccb2e777_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9fa4ccb2e777_17.action = .yes ∧ qualification check_9fa4ccb2e777_17 e = .yes :=
  review_iff check_9fa4ccb2e777_17 e
example : tests check_9fa4ccb2e777_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第三十七条（节选）　体育主管部门应当建立国民体质监测系统，将国民体质监测结果纳入社会统计指标，每五年向社会公布国民体质状况。
适用语境与履行义务
-/
def check_b9927828a38e_37 : Rule :=
  ⟨"体育主管部门", "体育主管部门", "", "建立国民体质监测系统，将国民体质监测结果纳入社会统计指标，每五年向社会公布国民体质状况", .duty⟩
theorem rule_b9927828a38e_37 (e : Evidence) :
    review check_b9927828a38e_37 e = outcome check_b9927828a38e_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9927828a38e_37.context = .yes ∧ e.party check_b9927828a38e_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9927828a38e_37.action = .yes ∧ qualification check_b9927828a38e_37 e = .yes :=
  review_iff check_b9927828a38e_37 e
example : tests check_b9927828a38e_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第五十九条（节选）　建设工程规划核实合格证应当载明分类建筑用途及相应建筑面积。
适用语境与履行义务
-/
def check_8797dac80494_59 : Rule :=
  ⟨"建设工程规划核实合格证", "建设工程规划核实合格证", "", "载明分类建筑用途及相应建筑面积", .duty⟩
theorem rule_8797dac80494_59 (e : Evidence) :
    review check_8797dac80494_59 e = outcome check_8797dac80494_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_8797dac80494_59.context = .yes ∧ e.party check_8797dac80494_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8797dac80494_59.action = .yes ∧ qualification check_8797dac80494_59 e = .yes :=
  review_iff check_8797dac80494_59 e
example : tests check_8797dac80494_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第六十三条（节选）　临时建设工程批准使用期限届满，建设单位或者个人应当自行拆除临时建设、清理场地，并经原批准机关检查合格。
适用语境与履行义务
-/
def check_8797dac80494_63 : Rule :=
  ⟨"临时建设工程批准使用期限届满", "建设单位或者个人", "", "自行拆除临时建设、清理场地，并经原批准机关检查合格", .duty⟩
theorem rule_8797dac80494_63 (e : Evidence) :
    review check_8797dac80494_63 e = outcome check_8797dac80494_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_8797dac80494_63.context = .yes ∧ e.party check_8797dac80494_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8797dac80494_63.action = .yes ∧ qualification check_8797dac80494_63 e = .yes :=
  review_iff check_8797dac80494_63 e
example : tests check_8797dac80494_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第五十二条（节选）　乡（镇）人民政府、街道办事处应当建立健全必要的安全生产监督管理机制，明确负责本辖区安全生产工作的主要负责人和分管负责人的工作职责，明确一名负责人分管安全生产工作，报县级安全生产监督管理部门备案。
适用语境与履行义务
-/
def check_57de30009e03_52 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "", "建立健全必要的安全生产监督管理机制，明确负责本辖区安全生产工作的主要负责人和分管负责人的工作职责，明确一名负责人分管安全生产工作，报县级安全生产监督管理部门备案", .duty⟩
theorem rule_57de30009e03_52 (e : Evidence) :
    review check_57de30009e03_52 e = outcome check_57de30009e03_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_57de30009e03_52.context = .yes ∧ e.party check_57de30009e03_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_57de30009e03_52.action = .yes ∧ qualification check_57de30009e03_52 e = .yes :=
  review_iff check_57de30009e03_52 e
example : tests check_57de30009e03_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第二十二条（节选）　建设单位报批的生态环境影响评价文件，应当如实附具征求意见的情况和对意见采纳或者不采纳的说明。
适用语境与履行义务
-/
def check_138321ee86d2_22 : Rule :=
  ⟨"建设单位报批的生态环境影响评价文件", "建设单位报批的生态环境影响评价文件", "", "如实附具征求意见的情况和对意见采纳或者不采纳的说明", .duty⟩
theorem rule_138321ee86d2_22 (e : Evidence) :
    review check_138321ee86d2_22 e = outcome check_138321ee86d2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_138321ee86d2_22.context = .yes ∧ e.party check_138321ee86d2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_138321ee86d2_22.action = .yes ∧ qualification check_138321ee86d2_22 e = .yes :=
  review_iff check_138321ee86d2_22 e
example : tests check_138321ee86d2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第十八条（节选）　精神障碍的诊断应当以精神健康状况为依据。
适用语境与履行义务
-/
def check_04f118b6afa8_18 : Rule :=
  ⟨"精神障碍的诊断", "精神障碍的诊断", "", "以精神健康状况为依据", .duty⟩
theorem rule_04f118b6afa8_18 (e : Evidence) :
    review check_04f118b6afa8_18 e = outcome check_04f118b6afa8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_04f118b6afa8_18.context = .yes ∧ e.party check_04f118b6afa8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04f118b6afa8_18.action = .yes ∧ qualification check_04f118b6afa8_18 e = .yes :=
  review_iff check_04f118b6afa8_18 e
example : tests check_04f118b6afa8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第十六条（节选）　职工代表大会审议通过的决议、决定，企业、事业单位及其全体职工应当执行。
适用语境与履行义务
-/
def check_74559b725473_16 : Rule :=
  ⟨"职工代表大会审议通过的决议、决定", "企业、事业单位及其全体职工", "", "执行", .duty⟩
theorem rule_74559b725473_16 (e : Evidence) :
    review check_74559b725473_16 e = outcome check_74559b725473_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_74559b725473_16.context = .yes ∧ e.party check_74559b725473_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74559b725473_16.action = .yes ∧ qualification check_74559b725473_16 e = .yes :=
  review_iff check_74559b725473_16 e
example : tests check_74559b725473_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第十一条（节选）　防震减灾规划报送审批前，组织编制机关应当征求有关部门、单位、专家和公众的意见。
适用语境与履行义务
-/
def check_e6dde9287e30_11 : Rule :=
  ⟨"防震减灾规划报送审批前", "组织编制机关", "", "征求有关部门、单位、专家和公众的意见", .duty⟩
theorem rule_e6dde9287e30_11 (e : Evidence) :
    review check_e6dde9287e30_11 e = outcome check_e6dde9287e30_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dde9287e30_11.context = .yes ∧ e.party check_e6dde9287e30_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dde9287e30_11.action = .yes ∧ qualification check_e6dde9287e30_11 e = .yes :=
  review_iff check_e6dde9287e30_11 e
example : tests check_e6dde9287e30_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第二十六条（节选）　发生地震谣言地区的县级以上地方人民政府防震减灾工作主管部门或者机构，应当及时予以澄清。
限定方式与履行义务
-/
def check_e6dde9287e30_26 : Rule :=
  ⟨"发生地震谣言地区的县级以上地方人民政府防震减灾工作主管部门或者机构", "发生地震谣言地区的县级以上地方人民政府防震减灾工作主管部门或者机构", "及时", "予以澄清", .duty⟩
theorem rule_e6dde9287e30_26 (e : Evidence) :
    review check_e6dde9287e30_26 e = outcome check_e6dde9287e30_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dde9287e30_26.context = .yes ∧ e.party check_e6dde9287e30_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dde9287e30_26.action = .yes ∧ qualification check_e6dde9287e30_26 e = .yes :=
  review_iff check_e6dde9287e30_26 e
example : tests check_e6dde9287e30_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第五十五条（节选）　地震灾区乡（镇）人民政府、街道办事处、村（居）民委员会和企事业单位，应当组织灾区人员开展自救、互救。
适用语境与履行义务
-/
def check_e6dde9287e30_55 : Rule :=
  ⟨"地震灾区乡（镇）人民政府、街道办事处、村（居）民委员会和企事业单位", "地震灾区乡（镇）人民政府、街道办事处、村（居）民委员会和企事业单位", "", "组织灾区人员开展自救、互救", .duty⟩
theorem rule_e6dde9287e30_55 (e : Evidence) :
    review check_e6dde9287e30_55 e = outcome check_e6dde9287e30_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dde9287e30_55.context = .yes ∧ e.party check_e6dde9287e30_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dde9287e30_55.action = .yes ∧ qualification check_e6dde9287e30_55 e = .yes :=
  review_iff check_e6dde9287e30_55 e
example : tests check_e6dde9287e30_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
