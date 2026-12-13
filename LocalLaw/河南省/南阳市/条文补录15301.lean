import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第二十三条（节选）　中小学校、幼儿园建筑设计应当充分考虑教育教学需要以及中小学生和学龄前儿童使用特点，达到或者高于国家和省规定的建筑工程质量、消防、安全、人防、抗震、防雷、防洪、环保、绿化、节能、隔声、疏散、卫生等设计规范和建设标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_190ef75e96d2_23 : Rule :=
  ⟨"中小学校、幼儿园建筑设计", "本分句依上下文确定的适用主体", "", "充分考虑教育教学需要以及中小学生和学龄前儿童使用特点，达到或者高于国家和省规定的建筑工程质量、消防、安全、人防、抗震、防雷、防洪、环保、绿化、节能、隔声、疏散、卫生等设计规范和建设标准", .duty⟩
theorem rule_190ef75e96d2_23 (e : Evidence) :
    review check_190ef75e96d2_23 e = outcome check_190ef75e96d2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_190ef75e96d2_23.context = .yes ∧ e.party check_190ef75e96d2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_190ef75e96d2_23.action = .yes ∧ qualification check_190ef75e96d2_23 e = .yes :=
  review_iff check_190ef75e96d2_23 e
example : tests check_190ef75e96d2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第二十五条（节选）　高压电线、长输天然气管道、输油管道和市政道路等不得穿越或者跨越中小学校、幼儿园。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_190ef75e96d2_25 : Rule :=
  ⟨"高压电线、长输天然气管道、输油管道和市政道路等", "本分句依上下文确定的适用主体", "", "穿越或者跨越中小学校、幼儿园", .ban⟩
theorem rule_190ef75e96d2_25 (e : Evidence) :
    review check_190ef75e96d2_25 e = outcome check_190ef75e96d2_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_190ef75e96d2_25.context = .yes ∧ e.party check_190ef75e96d2_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_190ef75e96d2_25.action = .yes ∧ qualification check_190ef75e96d2_25 e = .yes :=
  review_iff check_190ef75e96d2_25 e
example : tests check_190ef75e96d2_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第四十一条（节选）　审判机关、检察机关和公安机关依法需要对市场主体及其法定代表人、主要管理人员、实际控制人的涉案财物采取查封、扣押、冻结等措施的，不得超权限、超范围、超数额、超时限，并有效保护利害关系人的合法权益，减少对市场主体正常生产经营的不利影响。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17ce3eecf48b_41 : Rule :=
  ⟨"审判机关、检察机关和公安机关依法需要对市场主体及其法定代表人、主要管理人员、实际控制人的涉案财物采取查封、扣押、冻结等措施的，", "本分句依上下文确定的适用主体", "", "超权限、超范围、超数额、超时限，并有效保护利害关系人的合法权益，减少对市场主体正常生产经营的不利影响", .ban⟩
theorem rule_17ce3eecf48b_41 (e : Evidence) :
    review check_17ce3eecf48b_41 e = outcome check_17ce3eecf48b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_17ce3eecf48b_41.context = .yes ∧ e.party check_17ce3eecf48b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17ce3eecf48b_41.action = .yes ∧ qualification check_17ce3eecf48b_41 e = .yes :=
  review_iff check_17ce3eecf48b_41 e
example : tests check_17ce3eecf48b_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第十条（节选）　内乡县、西峡县和淅川县人民政府及其组成部门，应当加强对出土恐龙蛋化石及其出土埋藏区的保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1b4f83ac9bc_10 : Rule :=
  ⟨"内乡县、西峡县和淅川县人民政府及其组成部门，", "本分句依上下文确定的适用主体", "", "加强对出土恐龙蛋化石及其出土埋藏区的保护", .duty⟩
theorem rule_c1b4f83ac9bc_10 (e : Evidence) :
    review check_c1b4f83ac9bc_10 e = outcome check_c1b4f83ac9bc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1b4f83ac9bc_10.context = .yes ∧ e.party check_c1b4f83ac9bc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1b4f83ac9bc_10.action = .yes ∧ qualification check_c1b4f83ac9bc_10 e = .yes :=
  review_iff check_c1b4f83ac9bc_10 e
example : tests check_c1b4f83ac9bc_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第十三条（节选）　市、县（市）、区人民政府应当完善月季科技创新体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16e515d3cf45_13 : Rule :=
  ⟨"市、县（市）、区人民政府", "市、县（市）、区人民政府", "", "完善月季科技创新体系", .duty⟩
theorem rule_16e515d3cf45_13 (e : Evidence) :
    review check_16e515d3cf45_13 e = outcome check_16e515d3cf45_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_16e515d3cf45_13.context = .yes ∧ e.party check_16e515d3cf45_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16e515d3cf45_13.action = .yes ∧ qualification check_16e515d3cf45_13 e = .yes :=
  review_iff check_16e515d3cf45_13 e
example : tests check_16e515d3cf45_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第十六条（节选）　市、县（市）、区水行政主管部门可以根据规定标准和堤防的重要程度、堤基土质条件等，在河湖管理范围相连地域划定堤防安全保护区，报本级人民政府批准，并向社会公布。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3ecf2e2ebba4_16 : Rule :=
  ⟨"市、县（市）、区水行政主管部门", "市、县（市）、区水行政主管部门", "", "根据规定标准和堤防的重要程度、堤基土质条件等，在河湖管理范围相连地域划定堤防安全保护区，报本级人民政府批准，并向社会公布", .choice⟩
theorem rule_3ecf2e2ebba4_16 (e : Evidence) :
    review check_3ecf2e2ebba4_16 e = outcome check_3ecf2e2ebba4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ecf2e2ebba4_16.context = .yes ∧ e.party check_3ecf2e2ebba4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ecf2e2ebba4_16.action = .yes ∧ qualification check_3ecf2e2ebba4_16 e = .yes :=
  review_iff check_3ecf2e2ebba4_16 e
example : tests check_3ecf2e2ebba4_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第十五条（节选）　生态保护应当以水污染防治、大气污染防治、土壤污染防治和修复为核心，统筹实施山水林田湖草生态系统保护和修复，加强野生动植物保护，建立资源环境承载能力监测预警长效机制，完善环境治理和生态修复制度，营造良好生态安全环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1626f539fee1_15 : Rule :=
  ⟨"生态保护", "生态保护", "", "以水污染防治、大气污染防治、土壤污染防治和修复为核心，统筹实施山水林田湖草生态系统保护和修复，加强野生动植物保护，建立资源环境承载能力监测预警长效机制，完善环境治理和生态修复制度，营造良好生态安全环境", .duty⟩
theorem rule_1626f539fee1_15 (e : Evidence) :
    review check_1626f539fee1_15 e = outcome check_1626f539fee1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_1626f539fee1_15.context = .yes ∧ e.party check_1626f539fee1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1626f539fee1_15.action = .yes ∧ qualification check_1626f539fee1_15 e = .yes :=
  review_iff check_1626f539fee1_15 e
example : tests check_1626f539fee1_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南阳市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58
原文节选
第二十三条（节选）　已配备远程监测装置并接入市电梯安全智慧监管服务平台的电梯，维护保养单位按照有关规定，可以对其实行实时线上监测和线下维护保养相结合的按需维护保养。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_21708708c562_23 : Rule :=
  ⟨"已配备远程监测装置并接入市电梯安全智慧监管服务平台的电梯，维护保养单位按照有关规定，", "本分句依上下文确定的适用主体", "", "对其实行实时线上监测和线下维护保养相结合的按需维护保养", .choice⟩
theorem rule_21708708c562_23 (e : Evidence) :
    review check_21708708c562_23 e = outcome check_21708708c562_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_21708708c562_23.context = .yes ∧ e.party check_21708708c562_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21708708c562_23.action = .yes ∧ qualification check_21708708c562_23 e = .yes :=
  review_iff check_21708708c562_23 e
example : tests check_21708708c562_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
