import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第二十六条（节选）　监理单位建设前期职责：（一）编制监理规划和实施细则；（二）审查施工单位编制的施工组织设计、施工总进度计划、安全专项方案、审核台帐，核实图纸及工程量清单；（三）督促施工单位建立健全质量、安全、环保等保证体系，按照要求建立工地临时试验室；（四）对具备开工条件的，签发工程开工令；（五）法律、法规规定的其他监理职责。
职责清单中适用项目的记录
-/
def check_847767d81c15_26 : Rule :=
  ⟨"监理单位建设前期职责：", .role, ["编制监理规划和实施细则", "审查施工单位编制的施工组织设计、施工总进度计划、安全专项方案、审核台帐，核实图纸及工程量清单", "督促施工单位建立健全质量、安全、环保等保证体系，按照要求建立工地临时试验室", "对具备开工条件的，签发工程开工令", "法律、法规规定的其他监理职责"]⟩
theorem rule_847767d81c15_26 (e : Evidence) :
    confirmed check_847767d81c15_26 e = true ↔ e.sameCase = true ∧ e.common check_847767d81c15_26.head = .yes ∧
      (∃ s ∈ check_847767d81c15_26.items, matched check_847767d81c15_26 e s = true) ∧
      (requiresAll check_847767d81c15_26.mode = true → ∀ s ∈ check_847767d81c15_26.items, accounted check_847767d81c15_26 e s = true) :=
  confirmed_iff check_847767d81c15_26 e
set_option maxRecDepth 4096 in
example : tests check_847767d81c15_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第七条（节选）　下列事项可以作为议案提出:（一）需要通过地方立法予以规范的事项;（二）省人民代表大会及其常务委员会对省人民政府和省监察委员会、省高级人民法院、省人民检察院监督工作中的有关事项；（三）需要省人民代表大会讨论和决定的本省经济建设、政治建设、文化建设、社会建设、生态文明建设等工作的重大事项;（四）省人民代表大会职权范围内的其他事项。
列举事项的分项归属
-/
def check_50fde4d989b9_7 : Rule :=
  ⟨"下列事项可以作为议案提出:", .candidate, ["需要通过地方立法予以规范的事项", "省人民代表大会及其常务委员会对省人民政府和省监察委员会、省高级人民法院、省人民检察院监督工作中的有关事项", "需要省人民代表大会讨论和决定的本省经济建设、政治建设、文化建设、社会建设、生态文明建设等工作的重大事项", "省人民代表大会职权范围内的其他事项"]⟩
theorem rule_50fde4d989b9_7 (e : Evidence) :
    confirmed check_50fde4d989b9_7 e = true ↔ e.sameCase = true ∧ e.common check_50fde4d989b9_7.head = .yes ∧
      (∃ s ∈ check_50fde4d989b9_7.items, matched check_50fde4d989b9_7 e s = true) ∧
      (requiresAll check_50fde4d989b9_7.mode = true → ∀ s ∈ check_50fde4d989b9_7.items, accounted check_50fde4d989b9_7 e s = true) :=
  confirmed_iff check_50fde4d989b9_7 e
set_option maxRecDepth 4096 in
example : tests check_50fde4d989b9_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第三十条（节选）　区域性、行业性工资集体协商的内容：（一）劳动定额标准；（二）计时工资、计件单价；（三）工资标准和年度平均工资水平；（四）工资支付办法；（五）工资调整办法。
列举事项的分项归属
-/
def check_4b1ba96c0783_30 : Rule :=
  ⟨"区域性、行业性工资集体协商的内容：", .candidate, ["劳动定额标准", "计时工资、计件单价", "工资标准和年度平均工资水平", "工资支付办法", "工资调整办法"]⟩
theorem rule_4b1ba96c0783_30 (e : Evidence) :
    confirmed check_4b1ba96c0783_30 e = true ↔ e.sameCase = true ∧ e.common check_4b1ba96c0783_30.head = .yes ∧
      (∃ s ∈ check_4b1ba96c0783_30.items, matched check_4b1ba96c0783_30 e s = true) ∧
      (requiresAll check_4b1ba96c0783_30.mode = true → ∀ s ∈ check_4b1ba96c0783_30.items, accounted check_4b1ba96c0783_30 e s = true) :=
  confirmed_iff check_4b1ba96c0783_30 e
set_option maxRecDepth 4096 in
example : tests check_4b1ba96c0783_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第十五条（节选）　尚未取得不动产权属证书或者对林权有争议的，下列材料可以作为各级人民政府处理林地权属争议的证明材料：（一）县级以上人民政府依法颁发的山林权证书、林权证、土地所有权证、土地使用权证、各级人民政府依法批准使用土地的文件；（二）各级人民政府以及有关行政部门批准建立林场、苗圃场、自然保护区的文件或者设计任务书；（三）林地承包经营合同；（四）当事人之间依法达成的协议书；（五）争议各方所在地人民政府或者共同的上级人民政府处理争议的协议、决定和附图；（六）其他证明林地权属的材料。
列举事项的分项归属
-/
def check_8c6fef6b2cdb_15 : Rule :=
  ⟨"尚未取得不动产权属证书或者对林权有争议的，下列材料可以作为各级人民政府处理林地权属争议的证明材料：", .candidate, ["县级以上人民政府依法颁发的山林权证书、林权证、土地所有权证、土地使用权证、各级人民政府依法批准使用土地的文件", "各级人民政府以及有关行政部门批准建立林场、苗圃场、自然保护区的文件或者设计任务书", "林地承包经营合同", "当事人之间依法达成的协议书", "争议各方所在地人民政府或者共同的上级人民政府处理争议的协议、决定和附图", "其他证明林地权属的材料"]⟩
theorem rule_8c6fef6b2cdb_15 (e : Evidence) :
    confirmed check_8c6fef6b2cdb_15 e = true ↔ e.sameCase = true ∧ e.common check_8c6fef6b2cdb_15.head = .yes ∧
      (∃ s ∈ check_8c6fef6b2cdb_15.items, matched check_8c6fef6b2cdb_15 e s = true) ∧
      (requiresAll check_8c6fef6b2cdb_15.mode = true → ∀ s ∈ check_8c6fef6b2cdb_15.items, accounted check_8c6fef6b2cdb_15 e s = true) :=
  confirmed_iff check_8c6fef6b2cdb_15 e
set_option maxRecDepth 4096 in
example : tests check_8c6fef6b2cdb_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第五条（节选）　街道人大工委依法完成县级人大常委会交办的下列工作：（一）协助组织街道辖区内的县级人大代表听取街道办事处、有关国家机关派驻街道工作机构的有关工作报告，对街道执行预算等依法进行监督；（二）协助组织街道辖区内的县级人大代表参加对法律、法规实施情况的执法检查；（三）协助组织街道辖区内的县级人大代表，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，以及列入常务委员会会议审议的有关议题，参加视察和专题调研，向县级人大常委会提出意见和建议；（四）承担街道辖区内的县级人大代表的选举等有关工作；（五）协助组织街道辖区内的县级人大代表向原选区选民报告履职情况，建立县级人大代表履职档案，记录县级人大代表履职情况；（六）承担县级人大常委会交办的其他工作。
列举事项的分项归属
-/
def check_50b3d0a9dc2a_5 : Rule :=
  ⟨"街道人大工委依法完成县级人大常委会交办的下列工作：", .candidate, ["协助组织街道辖区内的县级人大代表听取街道办事处、有关国家机关派驻街道工作机构的有关工作报告，对街道执行预算等依法进行监督", "协助组织街道辖区内的县级人大代表参加对法律、法规实施情况的执法检查", "协助组织街道辖区内的县级人大代表，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题，以及列入常务委员会会议审议的有关议题，参加视察和专题调研，向县级人大常委会提出意见和建议", "承担街道辖区内的县级人大代表的选举等有关工作", "协助组织街道辖区内的县级人大代表向原选区选民报告履职情况，建立县级人大代表履职档案，记录县级人大代表履职情况", "承担县级人大常委会交办的其他工作"]⟩
theorem rule_50b3d0a9dc2a_5 (e : Evidence) :
    confirmed check_50b3d0a9dc2a_5 e = true ↔ e.sameCase = true ∧ e.common check_50b3d0a9dc2a_5.head = .yes ∧
      (∃ s ∈ check_50b3d0a9dc2a_5.items, matched check_50b3d0a9dc2a_5 e s = true) ∧
      (requiresAll check_50b3d0a9dc2a_5.mode = true → ∀ s ∈ check_50b3d0a9dc2a_5.items, accounted check_50b3d0a9dc2a_5 e s = true) :=
  confirmed_iff check_50b3d0a9dc2a_5 e
set_option maxRecDepth 4096 in
example : tests check_50b3d0a9dc2a_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第二十四条（节选）　预算执行监督的主要内容：（一）执行预算法等有关法律、法规和本级人民代表大会及其常务委员会关于预算的决议、决定情况；（二）财政部门批复预算和实现预算措施的落实情况;（三）预算收支执行的情况；（四）国库按规定收纳、划分、留解、退付预算收入和拨付预算支出的情况；（五）重点支出和重大投资项目预算执行情况；（六）专项资金、预备费、预算周转金、预算稳定调节基金、结转资金使用情况;（七）部门预算执行情况；（八）上级转移支付资金的安排和使用情况、对下级转移支付情况；（九）政府及其所属部门有无违反规定为单位和个人提供财政担保和举借债务情况;（十）国有资产的管理和保值、增值情况；（十一）与预算相关的其他重大事项。
列举事项的分项归属
-/
def check_143ab9313683_24 : Rule :=
  ⟨"预算执行监督的主要内容：", .candidate, ["执行预算法等有关法律、法规和本级人民代表大会及其常务委员会关于预算的决议、决定情况", "财政部门批复预算和实现预算措施的落实情况", "预算收支执行的情况", "国库按规定收纳、划分、留解、退付预算收入和拨付预算支出的情况", "重点支出和重大投资项目预算执行情况", "专项资金、预备费、预算周转金、预算稳定调节基金、结转资金使用情况", "部门预算执行情况", "上级转移支付资金的安排和使用情况、对下级转移支付情况", "政府及其所属部门有无违反规定为单位和个人提供财政担保和举借债务情况", "国有资产的管理和保值、增值情况", "与预算相关的其他重大事项"]⟩
theorem rule_143ab9313683_24 (e : Evidence) :
    confirmed check_143ab9313683_24 e = true ↔ e.sameCase = true ∧ e.common check_143ab9313683_24.head = .yes ∧
      (∃ s ∈ check_143ab9313683_24.items, matched check_143ab9313683_24 e s = true) ∧
      (requiresAll check_143ab9313683_24.mode = true → ∀ s ∈ check_143ab9313683_24.items, accounted check_143ab9313683_24 e s = true) :=
  confirmed_iff check_143ab9313683_24 e
set_option maxRecDepth 4096 in
example : tests check_143ab9313683_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第三十四条（节选）　预算调整方案审查的重点内容：（一）调整的理由；（二）调整的项目、数额；（三）收支结构调整的合法性和合理性；（四）收支平衡情况。
列举事项的分项归属
-/
def check_143ab9313683_34 : Rule :=
  ⟨"预算调整方案审查的重点内容：", .candidate, ["调整的理由", "调整的项目、数额", "收支结构调整的合法性和合理性", "收支平衡情况"]⟩
theorem rule_143ab9313683_34 (e : Evidence) :
    confirmed check_143ab9313683_34 e = true ↔ e.sameCase = true ∧ e.common check_143ab9313683_34.head = .yes ∧
      (∃ s ∈ check_143ab9313683_34.items, matched check_143ab9313683_34 e s = true) ∧
      (requiresAll check_143ab9313683_34.mode = true → ∀ s ∈ check_143ab9313683_34.items, accounted check_143ab9313683_34 e s = true) :=
  confirmed_iff check_143ab9313683_34 e
set_option maxRecDepth 4096 in
example : tests check_143ab9313683_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
