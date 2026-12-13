import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第六条（节选）　县（市）人民政府应当制定优惠政策，鼓励引导社会资本投资建设机动车停车场。
同一义务下的连续要求记录
-/
def check_f50eb2e5cae2_6 : Rule :=
  ⟨"县（市）人民政府", ["制定优惠政策", "鼓励引导社会资本投资建设机动车停车场"]⟩
theorem rule_f50eb2e5cae2_6 (e : Evidence) :
    complete check_f50eb2e5cae2_6 e = true ↔ e.sameCase = true ∧ e.context check_f50eb2e5cae2_6.subject = .yes ∧
      (∃ a ∈ check_f50eb2e5cae2_6.actions, documented check_f50eb2e5cae2_6 e a = true) ∧
      ∀ a ∈ check_f50eb2e5cae2_6.actions, e.applicable a = .no ∨ documented check_f50eb2e5cae2_6 e a = true :=
  complete_iff check_f50eb2e5cae2_6 e
set_option maxRecDepth 4096 in
example : tests check_f50eb2e5cae2_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第五条（节选）　自治州、县（市）人民政府有关部门应当宣传普及燃气法律、法规和安全知识，提高全民燃气安全意识。
同一义务下的连续要求记录
-/
def check_3751c6989b44_5 : Rule :=
  ⟨"自治州、县（市）人民政府有关部门", ["宣传普及燃气法律、法规和安全知识", "提高全民燃气安全意识"]⟩
theorem rule_3751c6989b44_5 (e : Evidence) :
    complete check_3751c6989b44_5 e = true ↔ e.sameCase = true ∧ e.context check_3751c6989b44_5.subject = .yes ∧
      (∃ a ∈ check_3751c6989b44_5.actions, documented check_3751c6989b44_5 e a = true) ∧
      ∀ a ∈ check_3751c6989b44_5.actions, e.applicable a = .no ∨ documented check_3751c6989b44_5 e a = true :=
  complete_iff check_3751c6989b44_5 e
set_option maxRecDepth 4096 in
example : tests check_3751c6989b44_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第六条（节选）　燃气用户应当遵守燃气安全法律、法规和安全用气规则，履行安全使用义务。
同一义务下的连续要求记录
-/
def check_3751c6989b44_6 : Rule :=
  ⟨"燃气用户", ["遵守燃气安全法律、法规和安全用气规则", "履行安全使用义务"]⟩
theorem rule_3751c6989b44_6 (e : Evidence) :
    complete check_3751c6989b44_6 e = true ↔ e.sameCase = true ∧ e.context check_3751c6989b44_6.subject = .yes ∧
      (∃ a ∈ check_3751c6989b44_6.actions, documented check_3751c6989b44_6 e a = true) ∧
      ∀ a ∈ check_3751c6989b44_6.actions, e.applicable a = .no ∨ documented check_3751c6989b44_6 e a = true :=
  complete_iff check_3751c6989b44_6 e
set_option maxRecDepth 4096 in
example : tests check_3751c6989b44_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第八条（节选）　自治州、县（市）人民政府应当按照燃气发展规划，加大对城乡燃气设施建设的投入力度，推进工业聚集区、产业园区和符合燃气发展条件的农村地区建设燃气管网并使用管道燃气。
同一义务下的连续要求记录
-/
def check_3751c6989b44_8 : Rule :=
  ⟨"自治州、县（市）人民政府", ["按照燃气发展规划", "加大对城乡燃气设施建设的投入力度", "推进工业聚集区、产业园区和符合燃气发展条件的农村地区建设燃气管网并使用管道燃气"]⟩
theorem rule_3751c6989b44_8 (e : Evidence) :
    complete check_3751c6989b44_8 e = true ↔ e.sameCase = true ∧ e.context check_3751c6989b44_8.subject = .yes ∧
      (∃ a ∈ check_3751c6989b44_8.actions, documented check_3751c6989b44_8 e a = true) ∧
      ∀ a ∈ check_3751c6989b44_8.actions, e.applicable a = .no ∨ documented check_3751c6989b44_8 e a = true :=
  complete_iff check_3751c6989b44_8 e
set_option maxRecDepth 4096 in
example : tests check_3751c6989b44_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第十五条（节选）　燃气燃烧器具连接管应当符合国家标准关于材质和使用年限的要求，并按照规定报废。
同一义务下的连续要求记录
-/
def check_3751c6989b44_15 : Rule :=
  ⟨"燃气燃烧器具连接管", ["符合国家标准关于材质和使用年限的要求", "并按照规定报废"]⟩
theorem rule_3751c6989b44_15 (e : Evidence) :
    complete check_3751c6989b44_15 e = true ↔ e.sameCase = true ∧ e.context check_3751c6989b44_15.subject = .yes ∧
      (∃ a ∈ check_3751c6989b44_15.actions, documented check_3751c6989b44_15 e a = true) ∧
      ∀ a ∈ check_3751c6989b44_15.actions, e.applicable a = .no ∨ documented check_3751c6989b44_15 e a = true :=
  complete_iff check_3751c6989b44_15 e
set_option maxRecDepth 4096 in
example : tests check_3751c6989b44_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第十六条（节选）　自治州、县（市）人民政府应当建立健全追责问责机制，对机关、事业单位、国有等大型企业在防范和治理拖欠中小企业款项和农民工工资工作中的违法违规行为，依法依规实施追责问责、信用约束和联合惩戒。
同一义务下的连续要求记录
-/
def check_dc6cc4a09377_16 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建立健全追责问责机制", "对机关、事业单位、国有等大型企业在防范和治理拖欠中小企业款项和农民工工资工作中的违法违规行为", "依法依规实施追责问责、信用约束和联合惩戒"]⟩
theorem rule_dc6cc4a09377_16 (e : Evidence) :
    complete check_dc6cc4a09377_16 e = true ↔ e.sameCase = true ∧ e.context check_dc6cc4a09377_16.subject = .yes ∧
      (∃ a ∈ check_dc6cc4a09377_16.actions, documented check_dc6cc4a09377_16 e a = true) ∧
      ∀ a ∈ check_dc6cc4a09377_16.actions, e.applicable a = .no ∨ documented check_dc6cc4a09377_16 e a = true :=
  complete_iff check_dc6cc4a09377_16 e
set_option maxRecDepth 4096 in
example : tests check_dc6cc4a09377_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第八条（节选）　自治州和有关县（市）人民政府农业农村和市场监督管理等部门应当指导生产经营主体将阿图什无花果质量安全信息录入国家农产品质量安全追溯管理信息平台，实现全产业链信息可追溯。
同一义务下的连续要求记录
-/
def check_db9752601df9_8 : Rule :=
  ⟨"自治州和有关县（市）人民政府农业农村和市场监督管理等部门", ["指导生产经营主体将阿图什无花果质量安全信息录入国家农产品质量安全追溯管理信息平台", "实现全产业链信息可追溯"]⟩
theorem rule_db9752601df9_8 (e : Evidence) :
    complete check_db9752601df9_8 e = true ↔ e.sameCase = true ∧ e.context check_db9752601df9_8.subject = .yes ∧
      (∃ a ∈ check_db9752601df9_8.actions, documented check_db9752601df9_8 e a = true) ∧
      ∀ a ∈ check_db9752601df9_8.actions, e.applicable a = .no ∨ documented check_db9752601df9_8 e a = true :=
  complete_iff check_db9752601df9_8 e
set_option maxRecDepth 4096 in
example : tests check_db9752601df9_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第十七条（节选）　自治州人民政府林业和草原部门应当建立阿图什无花果及其产品综合信息发布平台，定期向社会发布相关信息，提供无花果产业资讯服务。
同一义务下的连续要求记录
-/
def check_db9752601df9_17 : Rule :=
  ⟨"自治州人民政府林业和草原部门", ["建立阿图什无花果及其产品综合信息发布平台", "定期向社会发布相关信息", "提供无花果产业资讯服务"]⟩
theorem rule_db9752601df9_17 (e : Evidence) :
    complete check_db9752601df9_17 e = true ↔ e.sameCase = true ∧ e.context check_db9752601df9_17.subject = .yes ∧
      (∃ a ∈ check_db9752601df9_17.actions, documented check_db9752601df9_17 e a = true) ∧
      ∀ a ∈ check_db9752601df9_17.actions, e.applicable a = .no ∨ documented check_db9752601df9_17 e a = true :=
  complete_iff check_db9752601df9_17 e
set_option maxRecDepth 4096 in
example : tests check_db9752601df9_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
