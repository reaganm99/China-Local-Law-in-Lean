import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
原文节选
第四条（节选）　市人民政府对步行街区工作实行统一领导，将步行街区发展纳入本市国民经济和社会发展规划，建立联席会议制度，研究解决步行街区发展中的重大问题。
指定主体实际经办的核对
-/
def check_e068ee31c40a_4 : Rule :=
  ⟨"市人民政府", "市人民政府", "对步行街区工作实行统一领导，将步行街区发展纳入本市国民经济和社会发展规划，建立联席会议制度，研究解决步行街区发展中的重大问题", .routine⟩
theorem rule_e068ee31c40a_4 (e : Evidence) :
    completed check_e068ee31c40a_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_e068ee31c40a_4.scope = .yes ∧
    e.identity check_e068ee31c40a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e068ee31c40a_4.office check_e068ee31c40a_4.task = .yes ∧
    e.recorded check_e068ee31c40a_4.office check_e068ee31c40a_4.task = .yes ∧ routeCheck check_e068ee31c40a_4.route e = .yes :=
  completed_iff check_e068ee31c40a_4 e
example : tests check_e068ee31c40a_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第二十条（节选）　常务委员会法制工作机构对立法建议项目进行初步评估，形成立法规划、年度立法计划征求意见稿，征求市人民代表大会专门委员会、市人民政府法制部门等的意见。
指定主体实际经办的核对
-/
def check_bfd4409ecff7_20 : Rule :=
  ⟨"常务委员会法制工作机构", "常务委员会法制工作机构", "对立法建议项目进行初步评估，形成立法规划、年度立法计划征求意见稿，征求市人民代表大会专门委员会、市人民政府法制部门等的意见", .routine⟩
theorem rule_bfd4409ecff7_20 (e : Evidence) :
    completed check_bfd4409ecff7_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_bfd4409ecff7_20.scope = .yes ∧
    e.identity check_bfd4409ecff7_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bfd4409ecff7_20.office check_bfd4409ecff7_20.task = .yes ∧
    e.recorded check_bfd4409ecff7_20.office check_bfd4409ecff7_20.task = .yes ∧ routeCheck check_bfd4409ecff7_20.route e = .yes :=
  completed_iff check_bfd4409ecff7_20 e
example : tests check_bfd4409ecff7_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第十二条（节选）　价格、财政行政管理部门依法对与养犬有关的服务收费事项进行监督管理。
指定主体实际经办的核对
-/
def check_fe3a14d16910_12 : Rule :=
  ⟨"价格、财政行政管理部门", "价格、财政行政管理部门", "依法对与养犬有关的服务收费事项进行监督管理", .routine⟩
theorem rule_fe3a14d16910_12 (e : Evidence) :
    completed check_fe3a14d16910_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_fe3a14d16910_12.scope = .yes ∧
    e.identity check_fe3a14d16910_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fe3a14d16910_12.office check_fe3a14d16910_12.task = .yes ∧
    e.recorded check_fe3a14d16910_12.office check_fe3a14d16910_12.task = .yes ∧ routeCheck check_fe3a14d16910_12.route e = .yes :=
  completed_iff check_fe3a14d16910_12 e
example : tests check_fe3a14d16910_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第十五条（节选）　投诉人应配合人社部门对投诉事项进行调查核实和处理。
指定主体实际经办的核对
-/
def check_0827004afcca_15 : Rule :=
  ⟨"投诉人应配合人社部门", "投诉人应配合人社部门", "对投诉事项进行调查核实和处理", .routine⟩
theorem rule_0827004afcca_15 (e : Evidence) :
    completed check_0827004afcca_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_0827004afcca_15.scope = .yes ∧
    e.identity check_0827004afcca_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0827004afcca_15.office check_0827004afcca_15.task = .yes ∧
    e.recorded check_0827004afcca_15.office check_0827004afcca_15.task = .yes ∧ routeCheck check_0827004afcca_15.route e = .yes :=
  completed_iff check_0827004afcca_15 e
example : tests check_0827004afcca_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第五条（节选）　市交通运输行政主管部门负责本条例的组织实施。
指定主体实际经办的核对
-/
def check_b5fb1aad4ce3_5 : Rule :=
  ⟨"市交通运输行政主管部门", "市交通运输行政主管部门", "负责本条例的组织实施", .routine⟩
theorem rule_b5fb1aad4ce3_5 (e : Evidence) :
    completed check_b5fb1aad4ce3_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_b5fb1aad4ce3_5.scope = .yes ∧
    e.identity check_b5fb1aad4ce3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b5fb1aad4ce3_5.office check_b5fb1aad4ce3_5.task = .yes ∧
    e.recorded check_b5fb1aad4ce3_5.office check_b5fb1aad4ce3_5.task = .yes ∧ routeCheck check_b5fb1aad4ce3_5.route e = .yes :=
  completed_iff check_b5fb1aad4ce3_5 e
example : tests check_b5fb1aad4ce3_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第四条（节选）　区环保部门对辖区内居民居住环境保护实施监督管理。
指定主体实际经办的核对
-/
def check_bc0254bd9d34_4 : Rule :=
  ⟨"区环保部门", "区环保部门", "对辖区内居民居住环境保护实施监督管理", .routine⟩
theorem rule_bc0254bd9d34_4 (e : Evidence) :
    completed check_bc0254bd9d34_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc0254bd9d34_4.scope = .yes ∧
    e.identity check_bc0254bd9d34_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc0254bd9d34_4.office check_bc0254bd9d34_4.task = .yes ∧
    e.recorded check_bc0254bd9d34_4.office check_bc0254bd9d34_4.task = .yes ∧ routeCheck check_bc0254bd9d34_4.route e = .yes :=
  completed_iff check_bc0254bd9d34_4 e
example : tests check_bc0254bd9d34_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第五条（节选）　本条例由市人民政府负责组织实施。
指定主体实际经办的核对
-/
def check_9f4c47e96ee3_5 : Rule :=
  ⟨"本条例由", "市人民政府", "负责组织实施", .routine⟩
theorem rule_9f4c47e96ee3_5 (e : Evidence) :
    completed check_9f4c47e96ee3_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9f4c47e96ee3_5.scope = .yes ∧
    e.identity check_9f4c47e96ee3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9f4c47e96ee3_5.office check_9f4c47e96ee3_5.task = .yes ∧
    e.recorded check_9f4c47e96ee3_5.office check_9f4c47e96ee3_5.task = .yes ∧ routeCheck check_9f4c47e96ee3_5.route e = .yes :=
  completed_iff check_9f4c47e96ee3_5 e
example : tests check_9f4c47e96ee3_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第五条（节选）　本条例由市人民政府负责组织实施。
指定主体实际经办的核对
-/
def check_764f5b15458f_5 : Rule :=
  ⟨"本条例由", "市人民政府", "负责组织实施", .routine⟩
theorem rule_764f5b15458f_5 (e : Evidence) :
    completed check_764f5b15458f_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_764f5b15458f_5.scope = .yes ∧
    e.identity check_764f5b15458f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_764f5b15458f_5.office check_764f5b15458f_5.task = .yes ∧
    e.recorded check_764f5b15458f_5.office check_764f5b15458f_5.task = .yes ∧ routeCheck check_764f5b15458f_5.route e = .yes :=
  completed_iff check_764f5b15458f_5 e
example : tests check_764f5b15458f_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第二十条（节选）　（三）市政桥梁的养护维修由市城管部门委托专业养护维修单位承担。
指定主体实际经办的核对
-/
def check_764f5b15458f_20 : Rule :=
  ⟨"（三）市政桥梁的养护维修由", "市城管部门", "委托专业养护维修单位承担", .routine⟩
theorem rule_764f5b15458f_20 (e : Evidence) :
    completed check_764f5b15458f_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_764f5b15458f_20.scope = .yes ∧
    e.identity check_764f5b15458f_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_764f5b15458f_20.office check_764f5b15458f_20.task = .yes ∧
    e.recorded check_764f5b15458f_20.office check_764f5b15458f_20.task = .yes ∧ routeCheck check_764f5b15458f_20.route e = .yes :=
  completed_iff check_764f5b15458f_20 e
example : tests check_764f5b15458f_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第三条（节选）　市、区、县(市)人民政府对学校食品安全监督管理工作负责，建立健全学校食品安全全程监督管理工作机制和监督管理部门协调联动机制。
指定主体实际经办的核对
-/
def check_1d5d10721ebf_3 : Rule :=
  ⟨"市、区、县(市)人民政府", "市、区、县(市)人民政府", "对学校食品安全监督管理工作负责，建立健全学校食品安全全程监督管理工作机制和监督管理部门协调联动机制", .routine⟩
theorem rule_1d5d10721ebf_3 (e : Evidence) :
    completed check_1d5d10721ebf_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_1d5d10721ebf_3.scope = .yes ∧
    e.identity check_1d5d10721ebf_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1d5d10721ebf_3.office check_1d5d10721ebf_3.task = .yes ∧
    e.recorded check_1d5d10721ebf_3.office check_1d5d10721ebf_3.task = .yes ∧ routeCheck check_1d5d10721ebf_3.route e = .yes :=
  completed_iff check_1d5d10721ebf_3 e
example : tests check_1d5d10721ebf_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第七条（节选）　有关管理部门按照各自的职责，协同做好技术市场管理工作，扶持技术市场发展。
指定主体实际经办的核对
-/
def check_4bb0702fabce_7 : Rule :=
  ⟨"有关管理部门", "有关管理部门", "按照各自的职责，协同做好技术市场管理工作，扶持技术市场发展", .routine⟩
theorem rule_4bb0702fabce_7 (e : Evidence) :
    completed check_4bb0702fabce_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_4bb0702fabce_7.scope = .yes ∧
    e.identity check_4bb0702fabce_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4bb0702fabce_7.office check_4bb0702fabce_7.task = .yes ∧
    e.recorded check_4bb0702fabce_7.office check_4bb0702fabce_7.task = .yes ∧ routeCheck check_4bb0702fabce_7.route e = .yes :=
  completed_iff check_4bb0702fabce_7 e
example : tests check_4bb0702fabce_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第五条（节选）　旅游主管部门负责松花江沿江旅游发展的综合协调、行业指导和宣传推广，牵头推进沿江旅游市场发展和旅游市场监督管理等工作。
指定主体实际经办的核对
-/
def check_f97717d27600_5 : Rule :=
  ⟨"旅游主管部门", "旅游主管部门", "负责松花江沿江旅游发展的综合协调、行业指导和宣传推广，牵头推进沿江旅游市场发展和旅游市场监督管理等工作", .routine⟩
theorem rule_f97717d27600_5 (e : Evidence) :
    completed check_f97717d27600_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_f97717d27600_5.scope = .yes ∧
    e.identity check_f97717d27600_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f97717d27600_5.office check_f97717d27600_5.task = .yes ∧
    e.recorded check_f97717d27600_5.office check_f97717d27600_5.task = .yes ∧ routeCheck check_f97717d27600_5.route e = .yes :=
  completed_iff check_f97717d27600_5 e
example : tests check_f97717d27600_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第四条（节选）　市、区县（市）人民政府领导本行政区域内的雷电灾害防御工作，建立雷电灾害防御管理联席会议机制，协调解决雷电灾害防御工作中的重大问题。
指定主体实际经办的核对
-/
def check_3f0691cf53a6_4 : Rule :=
  ⟨"市、区县（市）人民政府", "市、区县（市）人民政府", "领导本行政区域内的雷电灾害防御工作，建立雷电灾害防御管理联席会议机制，协调解决雷电灾害防御工作中的重大问题", .routine⟩
theorem rule_3f0691cf53a6_4 (e : Evidence) :
    completed check_3f0691cf53a6_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_3f0691cf53a6_4.scope = .yes ∧
    e.identity check_3f0691cf53a6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3f0691cf53a6_4.office check_3f0691cf53a6_4.task = .yes ∧
    e.recorded check_3f0691cf53a6_4.office check_3f0691cf53a6_4.task = .yes ∧ routeCheck check_3f0691cf53a6_4.route e = .yes :=
  completed_iff check_3f0691cf53a6_4 e
example : tests check_3f0691cf53a6_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
