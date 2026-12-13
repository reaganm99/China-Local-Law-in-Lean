import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第二十五条（节选）　提请批准国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交财政经济委员会进行初步审查，或者送交预算工作委员会征求意见，由财政经济委员会向常务委员会会议提出审查结果报告。
指定主体实际经办的核对
-/
def check_9873515ea450_25 : Rule :=
  ⟨"提请批准国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交财政经济委员会进行初步审查，或者送交预算工作委员会征求意见，由", "财政经济委员会", "向常务委员会会议提出审查结果报告", .routine⟩
theorem rule_9873515ea450_25 (e : Evidence) :
    completed check_9873515ea450_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_9873515ea450_25.scope = .yes ∧
    e.identity check_9873515ea450_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9873515ea450_25.office check_9873515ea450_25.task = .yes ∧
    e.recorded check_9873515ea450_25.office check_9873515ea450_25.task = .yes ∧ routeCheck check_9873515ea450_25.route e = .yes :=
  completed_iff check_9873515ea450_25 e
example : tests check_9873515ea450_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第九条（节选）　对于城市管理工作中，职能交叉、职责不清的事项，由城市管理委员会办公室报请城市管理委员会确定。
指定主体实际经办的核对
-/
def check_0b4d06f02c98_9 : Rule :=
  ⟨"对于城市管理工作中，职能交叉、职责不清的事项，由", "城市管理委员会办公室", "报请城市管理委员会确定", .routine⟩
theorem rule_0b4d06f02c98_9 (e : Evidence) :
    completed check_0b4d06f02c98_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_0b4d06f02c98_9.scope = .yes ∧
    e.identity check_0b4d06f02c98_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0b4d06f02c98_9.office check_0b4d06f02c98_9.task = .yes ∧
    e.recorded check_0b4d06f02c98_9.office check_0b4d06f02c98_9.task = .yes ∧ routeCheck check_0b4d06f02c98_9.route e = .yes :=
  completed_iff check_0b4d06f02c98_9 e
example : tests check_0b4d06f02c98_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第十条（节选）　街道办事处、乡（镇）人民政府负责组织落实辖区内城市管理的具体工作，指导、督促社区、村民委员会和有关单位开展城市管理有关工作。
指定主体实际经办的核对
-/
def check_0b4d06f02c98_10 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", "街道办事处、乡（镇）人民政府", "负责组织落实辖区内城市管理的具体工作，指导、督促社区、村民委员会和有关单位开展城市管理有关工作", .routine⟩
theorem rule_0b4d06f02c98_10 (e : Evidence) :
    completed check_0b4d06f02c98_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_0b4d06f02c98_10.scope = .yes ∧
    e.identity check_0b4d06f02c98_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0b4d06f02c98_10.office check_0b4d06f02c98_10.task = .yes ∧
    e.recorded check_0b4d06f02c98_10.office check_0b4d06f02c98_10.task = .yes ∧ routeCheck check_0b4d06f02c98_10.route e = .yes :=
  completed_iff check_0b4d06f02c98_10 e
example : tests check_0b4d06f02c98_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第十九条（节选）　具体办法由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_0b4d06f02c98_19 : Rule :=
  ⟨"具体办法由", "市人民政府", "另行制定", .routine⟩
theorem rule_0b4d06f02c98_19 (e : Evidence) :
    completed check_0b4d06f02c98_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_0b4d06f02c98_19.scope = .yes ∧
    e.identity check_0b4d06f02c98_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0b4d06f02c98_19.office check_0b4d06f02c98_19.task = .yes ∧
    e.recorded check_0b4d06f02c98_19.office check_0b4d06f02c98_19.task = .yes ∧ routeCheck check_0b4d06f02c98_19.route e = .yes :=
  completed_iff check_0b4d06f02c98_19 e
example : tests check_0b4d06f02c98_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第十一条（节选）　市节约用水管理部门根据城市年度用水计划，结合行业综合用水定额，下达用水单位（含生产、经营性的用水个人，下同）的年度用水计划指标，并定期考核。
指定主体实际经办的核对
-/
def check_fcab172d4a99_11 : Rule :=
  ⟨"市节约用水管理部门", "市节约用水管理部门", "根据城市年度用水计划，结合行业综合用水定额，下达用水单位（含生产、经营性的用水个人，下同）的年度用水计划指标，并定期考核", .routine⟩
theorem rule_fcab172d4a99_11 (e : Evidence) :
    completed check_fcab172d4a99_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_fcab172d4a99_11.scope = .yes ∧
    e.identity check_fcab172d4a99_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fcab172d4a99_11.office check_fcab172d4a99_11.task = .yes ∧
    e.recorded check_fcab172d4a99_11.office check_fcab172d4a99_11.task = .yes ∧ routeCheck check_fcab172d4a99_11.route e = .yes :=
  completed_iff check_fcab172d4a99_11 e
example : tests check_fcab172d4a99_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第十九条（节选）　市卫生计生部门设立公益性心理援助热线，为社会提供心理健康教育、心理咨询和心理危机干预等服务。
指定主体实际经办的核对
-/
def check_8107e6000256_19 : Rule :=
  ⟨"市卫生计生部门", "市卫生计生部门", "设立公益性心理援助热线，为社会提供心理健康教育、心理咨询和心理危机干预等服务", .routine⟩
theorem rule_8107e6000256_19 (e : Evidence) :
    completed check_8107e6000256_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_8107e6000256_19.scope = .yes ∧
    e.identity check_8107e6000256_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8107e6000256_19.office check_8107e6000256_19.task = .yes ∧
    e.recorded check_8107e6000256_19.office check_8107e6000256_19.task = .yes ∧ routeCheck check_8107e6000256_19.route e = .yes :=
  completed_iff check_8107e6000256_19 e
example : tests check_8107e6000256_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文节选
第三十四条（节选）　对本人及其监护人均无能力办理出院手续的，由患者所在单位、社区居民委员会、村民委员会协助办理。
指定主体实际经办的核对
-/
def check_8107e6000256_34 : Rule :=
  ⟨"对本人及其监护人均无能力办理出院手续的，由", "患者所在单位、社区居民委员会、村民委员会", "协助办理", .routine⟩
theorem rule_8107e6000256_34 (e : Evidence) :
    completed check_8107e6000256_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_8107e6000256_34.scope = .yes ∧
    e.identity check_8107e6000256_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8107e6000256_34.office check_8107e6000256_34.task = .yes ∧
    e.recorded check_8107e6000256_34.office check_8107e6000256_34.task = .yes ∧ routeCheck check_8107e6000256_34.route e = .yes :=
  completed_iff check_8107e6000256_34 e
example : tests check_8107e6000256_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第二十三条（节选）　市人大常委会听取和审议市政府的预算调整方案及其报告、市人大财经委员会关于预算调整方案的审查报告，作出关于预算调整方案的决议。
指定主体实际经办的核对
-/
def check_977e3322a93b_23 : Rule :=
  ⟨"市人大常委会", "市人大常委会", "听取和审议市政府的预算调整方案及其报告、市人大财经委员会关于预算调整方案的审查报告，作出关于预算调整方案的决议", .routine⟩
theorem rule_977e3322a93b_23 (e : Evidence) :
    completed check_977e3322a93b_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_977e3322a93b_23.scope = .yes ∧
    e.identity check_977e3322a93b_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_977e3322a93b_23.office check_977e3322a93b_23.task = .yes ∧
    e.recorded check_977e3322a93b_23.office check_977e3322a93b_23.task = .yes ∧ routeCheck check_977e3322a93b_23.route e = .yes :=
  completed_iff check_977e3322a93b_23 e
example : tests check_977e3322a93b_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
