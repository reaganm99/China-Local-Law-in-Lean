import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《南京市关于禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
原文节选
第三条（节选）　其他禁放区域由所在区人民政府确定并公布。
指定主体实际经办的核对
-/
def check_25494bda036b_3 : Rule :=
  ⟨"其他禁放区域由", "所在区人民政府", "确定并公布", .routine⟩
theorem rule_25494bda036b_3 (e : Evidence) :
    completed check_25494bda036b_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_25494bda036b_3.scope = .yes ∧
    e.identity check_25494bda036b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_25494bda036b_3.office check_25494bda036b_3.task = .yes ∧
    e.recorded check_25494bda036b_3.office check_25494bda036b_3.task = .yes ∧ routeCheck check_25494bda036b_3.route e = .yes :=
  completed_iff check_25494bda036b_3 e
example : tests check_25494bda036b_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第四条（节选）　市、区人民政府和江北新区管理机构对本区域固体废物污染环境防治负责，制定、落实固体废物污染环境防治的政策和措施，建立健全多元化资金投入和保障机制，提高固体废物源头减量、综合利用和污染环境防治能力，推进“无废城市”建设。
指定主体实际经办的核对
-/
def check_121b064c85d5_4 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "对本区域固体废物污染环境防治负责，制定、落实固体废物污染环境防治的政策和措施，建立健全多元化资金投入和保障机制，提高固体废物源头减量、综合利用和污染环境防治能力，推进“无废城市”建设", .routine⟩
theorem rule_121b064c85d5_4 (e : Evidence) :
    completed check_121b064c85d5_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_121b064c85d5_4.scope = .yes ∧
    e.identity check_121b064c85d5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_121b064c85d5_4.office check_121b064c85d5_4.task = .yes ∧
    e.recorded check_121b064c85d5_4.office check_121b064c85d5_4.task = .yes ∧ routeCheck check_121b064c85d5_4.route e = .yes :=
  completed_iff check_121b064c85d5_4 e
example : tests check_121b064c85d5_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第五条（节选）　生态环境行政主管部门对固体废物污染环境防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_121b064c85d5_5 : Rule :=
  ⟨"生态环境行政主管部门", "生态环境行政主管部门", "对固体废物污染环境防治工作实施统一监督管理", .routine⟩
theorem rule_121b064c85d5_5 (e : Evidence) :
    completed check_121b064c85d5_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_121b064c85d5_5.scope = .yes ∧
    e.identity check_121b064c85d5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_121b064c85d5_5.office check_121b064c85d5_5.task = .yes ∧
    e.recorded check_121b064c85d5_5.office check_121b064c85d5_5.task = .yes ∧ routeCheck check_121b064c85d5_5.route e = .yes :=
  completed_iff check_121b064c85d5_5 e
example : tests check_121b064c85d5_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第七条（节选）　市、区人民政府和江北新区管理机构设立国土空间规划委员会，负责论证、审议、指导国土空间规划成果和重大建设工程规划设计方案等事项。
指定主体实际经办的核对
-/
def check_569a40208a01_7 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "设立国土空间规划委员会，负责论证、审议、指导国土空间规划成果和重大建设工程规划设计方案等事项", .routine⟩
theorem rule_569a40208a01_7 (e : Evidence) :
    completed check_569a40208a01_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_569a40208a01_7.scope = .yes ∧
    e.identity check_569a40208a01_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_569a40208a01_7.office check_569a40208a01_7.task = .yes ∧
    e.recorded check_569a40208a01_7.office check_569a40208a01_7.task = .yes ∧ routeCheck check_569a40208a01_7.route e = .yes :=
  completed_iff check_569a40208a01_7 e
example : tests check_569a40208a01_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第二十二条（节选）　耕地用途管制告知书的告知对象和具体内容由规划和自然资源、农业农村行政主管部门共同确定，并依据年度国土变更调查成果及时更新。
指定主体共同办理的核对
-/
def check_569a40208a01_22 : Rule :=
  ⟨"耕地用途管制告知书的告知对象和具体内容由", "规划和自然资源、农业农村行政主管部门", "共同确定，并依据年度国土变更调查成果及时更新", .coordination⟩
theorem rule_569a40208a01_22 (e : Evidence) :
    completed check_569a40208a01_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_569a40208a01_22.scope = .yes ∧
    e.identity check_569a40208a01_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_569a40208a01_22.office check_569a40208a01_22.task = .yes ∧
    e.recorded check_569a40208a01_22.office check_569a40208a01_22.task = .yes ∧ routeCheck check_569a40208a01_22.route e = .yes :=
  completed_iff check_569a40208a01_22 e
example : tests check_569a40208a01_22 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四十九条（节选）　规划和自然资源行政主管部门会同有关行政主管部门定期组织开展国土空间规划城市体检评估，评估结果作为编制和修改国土空间规划、制定国土空间近期实施规划和年度实施计划的基础。
指定主体共同办理的核对
-/
def check_569a40208a01_49 : Rule :=
  ⟨"规划和自然资源行政主管部门", "规划和自然资源行政主管部门", "会同有关行政主管部门定期组织开展国土空间规划城市体检评估，评估结果作为编制和修改国土空间规划、制定国土空间近期实施规划和年度实施计划的基础", .coordination⟩
theorem rule_569a40208a01_49 (e : Evidence) :
    completed check_569a40208a01_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_569a40208a01_49.scope = .yes ∧
    e.identity check_569a40208a01_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_569a40208a01_49.office check_569a40208a01_49.task = .yes ∧
    e.recorded check_569a40208a01_49.office check_569a40208a01_49.task = .yes ∧ routeCheck check_569a40208a01_49.route e = .yes :=
  completed_iff check_569a40208a01_49 e
example : tests check_569a40208a01_49 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第五条（节选）　商务主管部门负责本行政区域内家政服务业的产业发展、政策制定、行业管理等工作，指导家政服务行业组织依法开展工作。
指定主体实际经办的核对
-/
def check_592ed8f3fb06_5 : Rule :=
  ⟨"商务主管部门", "商务主管部门", "负责本行政区域内家政服务业的产业发展、政策制定、行业管理等工作，指导家政服务行业组织依法开展工作", .routine⟩
theorem rule_592ed8f3fb06_5 (e : Evidence) :
    completed check_592ed8f3fb06_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_592ed8f3fb06_5.scope = .yes ∧
    e.identity check_592ed8f3fb06_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_592ed8f3fb06_5.office check_592ed8f3fb06_5.task = .yes ∧
    e.recorded check_592ed8f3fb06_5.office check_592ed8f3fb06_5.task = .yes ∧ routeCheck check_592ed8f3fb06_5.route e = .yes :=
  completed_iff check_592ed8f3fb06_5 e
example : tests check_592ed8f3fb06_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第六条（节选）　本市建立市、区人民政府和镇人民政府、街道办事处房屋使用安全监督管理网络，并确定房屋使用安全管理人员，具体办法由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_6d2f56e34b06_6 : Rule :=
  ⟨"本市建立市、区人民政府和镇人民政府、街道办事处房屋使用安全监督管理网络，并确定房屋使用安全管理人员，具体办法由", "市人民政府", "另行制定", .routine⟩
theorem rule_6d2f56e34b06_6 (e : Evidence) :
    completed check_6d2f56e34b06_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6d2f56e34b06_6.scope = .yes ∧
    e.identity check_6d2f56e34b06_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6d2f56e34b06_6.office check_6d2f56e34b06_6.task = .yes ∧
    e.recorded check_6d2f56e34b06_6.office check_6d2f56e34b06_6.task = .yes ∧ routeCheck check_6d2f56e34b06_6.route e = .yes :=
  completed_iff check_6d2f56e34b06_6 e
example : tests check_6d2f56e34b06_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第七条（节选）　市、区人民政府和江北新区管理机构设立教育督导委员会，统筹、协调、指导本行政区域的教育督导工作，研究教育督导工作的重大事项，解决教育督导工作中的重大问题。
指定主体实际经办的核对
-/
def check_b2eec7f81bf0_7 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "设立教育督导委员会，统筹、协调、指导本行政区域的教育督导工作，研究教育督导工作的重大事项，解决教育督导工作中的重大问题", .routine⟩
theorem rule_b2eec7f81bf0_7 (e : Evidence) :
    completed check_b2eec7f81bf0_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_b2eec7f81bf0_7.scope = .yes ∧
    e.identity check_b2eec7f81bf0_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b2eec7f81bf0_7.office check_b2eec7f81bf0_7.task = .yes ∧
    e.recorded check_b2eec7f81bf0_7.office check_b2eec7f81bf0_7.task = .yes ∧ routeCheck check_b2eec7f81bf0_7.route e = .yes :=
  completed_iff check_b2eec7f81bf0_7 e
example : tests check_b2eec7f81bf0_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第十六条（节选）　教育督导机构对督学履行职责情况实行年度考核。
指定主体实际经办的核对
-/
def check_b2eec7f81bf0_16 : Rule :=
  ⟨"教育督导机构", "教育督导机构", "对督学履行职责情况实行年度考核", .routine⟩
theorem rule_b2eec7f81bf0_16 (e : Evidence) :
    completed check_b2eec7f81bf0_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_b2eec7f81bf0_16.scope = .yes ∧
    e.identity check_b2eec7f81bf0_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b2eec7f81bf0_16.office check_b2eec7f81bf0_16.task = .yes ∧
    e.recorded check_b2eec7f81bf0_16.office check_b2eec7f81bf0_16.task = .yes ∧ routeCheck check_b2eec7f81bf0_16.route e = .yes :=
  completed_iff check_b2eec7f81bf0_16 e
example : tests check_b2eec7f81bf0_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第二十四条（节选）　市、区人民政府和江北新区管理机构根据本行政区域内文明行为促进工作的现状和目标，统筹协调和推进不文明行为治理工作。
指定主体实际经办的核对
-/
def check_df0d94c62513_24 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "根据本行政区域内文明行为促进工作的现状和目标，统筹协调和推进不文明行为治理工作", .routine⟩
theorem rule_df0d94c62513_24 (e : Evidence) :
    completed check_df0d94c62513_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_df0d94c62513_24.scope = .yes ∧
    e.identity check_df0d94c62513_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_df0d94c62513_24.office check_df0d94c62513_24.task = .yes ∧
    e.recorded check_df0d94c62513_24.office check_df0d94c62513_24.task = .yes ∧ routeCheck check_df0d94c62513_24.route e = .yes :=
  completed_iff check_df0d94c62513_24 e
example : tests check_df0d94c62513_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第五条（节选）　市、区人民政府和江北新区管理机构设立残疾人工作委员会，负责组织、协调、指导、督促有关行政主管部门以及工会、共青团、妇联等人民团体和红十字会做好残疾人工作。
指定主体实际经办的核对
-/
def check_b6dd69a2af10_5 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "设立残疾人工作委员会，负责组织、协调、指导、督促有关行政主管部门以及工会、共青团、妇联等人民团体和红十字会做好残疾人工作", .routine⟩
theorem rule_b6dd69a2af10_5 (e : Evidence) :
    completed check_b6dd69a2af10_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_b6dd69a2af10_5.scope = .yes ∧
    e.identity check_b6dd69a2af10_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b6dd69a2af10_5.office check_b6dd69a2af10_5.task = .yes ∧
    e.recorded check_b6dd69a2af10_5.office check_b6dd69a2af10_5.task = .yes ∧ routeCheck check_b6dd69a2af10_5.route e = .yes :=
  completed_iff check_b6dd69a2af10_5 e
example : tests check_b6dd69a2af10_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二十三条（节选）　区人民政府和江北新区管理机构在水库集水区域内依法设立水库生态保护带，增强涵养水源功能，防治水土流失，并将其范围向社会公告。
指定主体实际经办的核对
-/
def check_92795730f937_23 : Rule :=
  ⟨"区人民政府和江北新区管理机构", "区人民政府和江北新区管理机构", "在水库集水区域内依法设立水库生态保护带，增强涵养水源功能，防治水土流失，并将其范围向社会公告", .routine⟩
theorem rule_92795730f937_23 (e : Evidence) :
    completed check_92795730f937_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_92795730f937_23.scope = .yes ∧
    e.identity check_92795730f937_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_92795730f937_23.office check_92795730f937_23.task = .yes ∧
    e.recorded check_92795730f937_23.office check_92795730f937_23.task = .yes ∧ routeCheck check_92795730f937_23.route e = .yes :=
  completed_iff check_92795730f937_23 e
example : tests check_92795730f937_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第六条（节选）　市、区人民政府和江北新区管理机构设立流动人口服务管理领导小组，统筹规划流动人口发展，研究制定流动人口权益保障政策，指导协调流动人口服务管理工作。
指定主体实际经办的核对
-/
def check_7554387f4172_6 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "设立流动人口服务管理领导小组，统筹规划流动人口发展，研究制定流动人口权益保障政策，指导协调流动人口服务管理工作", .routine⟩
theorem rule_7554387f4172_6 (e : Evidence) :
    completed check_7554387f4172_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_7554387f4172_6.scope = .yes ∧
    e.identity check_7554387f4172_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7554387f4172_6.office check_7554387f4172_6.task = .yes ∧
    e.recorded check_7554387f4172_6.office check_7554387f4172_6.task = .yes ∧ routeCheck check_7554387f4172_6.route e = .yes :=
  completed_iff check_7554387f4172_6 e
example : tests check_7554387f4172_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第十五条（节选）　湿地跨区域的，由区人民政府、江北新区管理机构分别发布。
指定主体实际经办的核对
-/
def check_917950f65257_15 : Rule :=
  ⟨"湿地跨区域的，由", "区人民政府、江北新区管理机构", "分别发布", .routine⟩
theorem rule_917950f65257_15 (e : Evidence) :
    completed check_917950f65257_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_917950f65257_15.scope = .yes ∧
    e.identity check_917950f65257_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_917950f65257_15.office check_917950f65257_15.task = .yes ∧
    e.recorded check_917950f65257_15.office check_917950f65257_15.task = .yes ∧ routeCheck check_917950f65257_15.route e = .yes :=
  completed_iff check_917950f65257_15 e
example : tests check_917950f65257_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
原文节选
第三十六条（节选）　市、区人民政府和江北新区管理机构对破碎化严重或者功能退化的湿地进行综合整治和修复，优先修复生态功能严重退化的自然湿地。
指定主体实际经办的核对
-/
def check_917950f65257_36 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "对破碎化严重或者功能退化的湿地进行综合整治和修复，优先修复生态功能严重退化的自然湿地", .routine⟩
theorem rule_917950f65257_36 (e : Evidence) :
    completed check_917950f65257_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_917950f65257_36.scope = .yes ∧
    e.identity check_917950f65257_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_917950f65257_36.office check_917950f65257_36.task = .yes ∧
    e.recorded check_917950f65257_36.office check_917950f65257_36.task = .yes ∧ routeCheck check_917950f65257_36.route e = .yes :=
  completed_iff check_917950f65257_36 e
example : tests check_917950f65257_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第四条（节选）　本市构建政府领导、部门联动、企业主体责任、用户安全使用的燃气治理体系，努力提升城市本质安全水平。
指定主体实际经办的核对
-/
def check_13a148e8e314_4 : Rule :=
  ⟨"本市构建政府", "本市构建政府", "领导、部门联动、企业主体责任、用户安全使用的燃气治理体系，努力提升城市本质安全水平", .routine⟩
theorem rule_13a148e8e314_4 (e : Evidence) :
    completed check_13a148e8e314_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_13a148e8e314_4.scope = .yes ∧
    e.identity check_13a148e8e314_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_13a148e8e314_4.office check_13a148e8e314_4.task = .yes ∧
    e.recorded check_13a148e8e314_4.office check_13a148e8e314_4.task = .yes ∧ routeCheck check_13a148e8e314_4.route e = .yes :=
  completed_iff check_13a148e8e314_4 e
example : tests check_13a148e8e314_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三十六条（节选）　绿化园林行政主管部门负责组织实施长江岸线范围内林地、湿地修复计划，科学推进林地、湿地修复工作。
指定主体实际经办的核对
-/
def check_44474dc3f795_36 : Rule :=
  ⟨"绿化园林行政主管部门", "绿化园林行政主管部门", "负责组织实施长江岸线范围内林地、湿地修复计划，科学推进林地、湿地修复工作", .routine⟩
theorem rule_44474dc3f795_36 (e : Evidence) :
    completed check_44474dc3f795_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_44474dc3f795_36.scope = .yes ∧
    e.identity check_44474dc3f795_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_44474dc3f795_36.office check_44474dc3f795_36.task = .yes ∧
    e.recorded check_44474dc3f795_36.office check_44474dc3f795_36.task = .yes ∧ routeCheck check_44474dc3f795_36.route e = .yes :=
  completed_iff check_44474dc3f795_36 e
example : tests check_44474dc3f795_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
