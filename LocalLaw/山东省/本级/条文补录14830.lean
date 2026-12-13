import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第十六条（节选）　各单位对职工探亲要建立严格的审批、登记、请假、销假制度。
指定主体实际经办的核对
-/
def check_fab5dfd5c1aa_16 : Rule :=
  ⟨"各单位", "各单位", "对职工探亲要建立严格的审批、登记、请假、销假制度", .routine⟩
theorem rule_fab5dfd5c1aa_16 (e : Evidence) :
    completed check_fab5dfd5c1aa_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_fab5dfd5c1aa_16.scope = .yes ∧
    e.identity check_fab5dfd5c1aa_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fab5dfd5c1aa_16.office check_fab5dfd5c1aa_16.task = .yes ∧
    e.recorded check_fab5dfd5c1aa_16.office check_fab5dfd5c1aa_16.task = .yes ∧ routeCheck check_fab5dfd5c1aa_16.route e = .yes :=
  completed_iff check_fab5dfd5c1aa_16 e
example : tests check_fab5dfd5c1aa_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第十条（节选）　基本农田保护区以乡(镇)为单位划区定界，由县级人民政府土地行政主管部门会同同级农业行政主管部门组织实施。
指定主体共同办理的核对
-/
def check_8b9c7bb76098_10 : Rule :=
  ⟨"基本农田保护区以乡(镇)为单位划区定界，由", "县级人民政府土地行政主管部门", "会同同级农业行政主管部门组织实施", .coordination⟩
theorem rule_8b9c7bb76098_10 (e : Evidence) :
    completed check_8b9c7bb76098_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b9c7bb76098_10.scope = .yes ∧
    e.identity check_8b9c7bb76098_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b9c7bb76098_10.office check_8b9c7bb76098_10.task = .yes ∧
    e.recorded check_8b9c7bb76098_10.office check_8b9c7bb76098_10.task = .yes ∧ routeCheck check_8b9c7bb76098_10.route e = .yes :=
  completed_iff check_8b9c7bb76098_10 e
example : tests check_8b9c7bb76098_10 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第二十一条（节选）　鼓励和引导当事人在法律、法规规定的范围内就纠纷化解先行协商，达成和解。
指定主体实际经办的核对
-/
def check_9c7edd3960be_21 : Rule :=
  ⟨"鼓励和引导当事人", "鼓励和引导当事人", "在法律、法规规定的范围内就纠纷化解先行协商，达成和解", .routine⟩
theorem rule_9c7edd3960be_21 (e : Evidence) :
    completed check_9c7edd3960be_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c7edd3960be_21.scope = .yes ∧
    e.identity check_9c7edd3960be_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c7edd3960be_21.office check_9c7edd3960be_21.task = .yes ∧
    e.recorded check_9c7edd3960be_21.office check_9c7edd3960be_21.task = .yes ∧ routeCheck check_9c7edd3960be_21.route e = .yes :=
  completed_iff check_9c7edd3960be_21 e
example : tests check_9c7edd3960be_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第五十二条（节选）　设区的市、县（市、区）、乡镇人民政府和街道办事处、社区管理机构根据需要，构建纠纷多元化解综合性服务平台，为纠纷化解提供便利条件。
指定主体实际经办的核对
-/
def check_9c7edd3960be_52 : Rule :=
  ⟨"设区的市、县（市、区）、乡镇人民政府和街道办事处、社区管理机构", "设区的市、县（市、区）、乡镇人民政府和街道办事处、社区管理机构", "根据需要，构建纠纷多元化解综合性服务平台，为纠纷化解提供便利条件", .routine⟩
theorem rule_9c7edd3960be_52 (e : Evidence) :
    completed check_9c7edd3960be_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c7edd3960be_52.scope = .yes ∧
    e.identity check_9c7edd3960be_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c7edd3960be_52.office check_9c7edd3960be_52.task = .yes ∧
    e.recorded check_9c7edd3960be_52.office check_9c7edd3960be_52.task = .yes ∧ routeCheck check_9c7edd3960be_52.route e = .yes :=
  completed_iff check_9c7edd3960be_52 e
example : tests check_9c7edd3960be_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三十条（节选）　评标由招标人依法组建的评标委员会负责。
指定主体实际经办的核对
-/
def check_6abcebca8cd5_30 : Rule :=
  ⟨"评标由", "招标人依法组建的评标委员会", "负责", .routine⟩
theorem rule_6abcebca8cd5_30 (e : Evidence) :
    completed check_6abcebca8cd5_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_6abcebca8cd5_30.scope = .yes ∧
    e.identity check_6abcebca8cd5_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6abcebca8cd5_30.office check_6abcebca8cd5_30.task = .yes ∧
    e.recorded check_6abcebca8cd5_30.office check_6abcebca8cd5_30.task = .yes ∧ routeCheck check_6abcebca8cd5_30.route e = .yes :=
  completed_iff check_6abcebca8cd5_30 e
example : tests check_6abcebca8cd5_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二十一条（节选）　港口建设项目实行法人管理、企业自检、社会监理、政府监督的施工安全和质量保证体系。
指定主体实际经办的核对
-/
def check_4d5da570eeed_21 : Rule :=
  ⟨"港口建设项目实行法人", "港口建设项目实行法人", "管理、企业自检、社会监理、政府监督的施工安全和质量保证体系", .routine⟩
theorem rule_4d5da570eeed_21 (e : Evidence) :
    completed check_4d5da570eeed_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_4d5da570eeed_21.scope = .yes ∧
    e.identity check_4d5da570eeed_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4d5da570eeed_21.office check_4d5da570eeed_21.task = .yes ∧
    e.recorded check_4d5da570eeed_21.office check_4d5da570eeed_21.task = .yes ∧ routeCheck check_4d5da570eeed_21.route e = .yes :=
  completed_iff check_4d5da570eeed_21 e
example : tests check_4d5da570eeed_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
