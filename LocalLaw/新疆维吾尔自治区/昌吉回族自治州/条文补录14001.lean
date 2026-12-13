import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第八条（节选）　自治州、县（市）人民政府应当制定优惠政策和措施，鼓励开展绿色食品、有机农产品和农产品地理标志登记、认证，促进优质农产品健康、有序发展。
同一义务下的连续要求记录
-/
def check_bc943311556c_8 : Rule :=
  ⟨"自治州、县（市）人民政府", ["制定优惠政策和措施", "鼓励开展绿色食品、有机农产品和农产品地理标志登记、认证", "促进优质农产品健康、有序发展"]⟩
theorem rule_bc943311556c_8 (e : Evidence) :
    complete check_bc943311556c_8 e = true ↔ e.sameCase = true ∧ e.context check_bc943311556c_8.subject = .yes ∧
      (∃ a ∈ check_bc943311556c_8.actions, documented check_bc943311556c_8 e a = true) ∧
      ∀ a ∈ check_bc943311556c_8.actions, e.applicable a = .no ∨ documented check_bc943311556c_8 e a = true :=
  complete_iff check_bc943311556c_8 e
set_option maxRecDepth 4096 in
example : tests check_bc943311556c_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第十五条（节选）　自治州、县（市）农业农村、林业和草原主管部门和乡（镇）人民政府应当加强农产品品牌培育和市场开拓，引导和支持优质农产品生产者打造优质农产品品牌。
同一义务下的连续要求记录
-/
def check_bc943311556c_15 : Rule :=
  ⟨"自治州、县（市）农业农村、林业和草原主管部门和乡（镇）人民政府", ["加强农产品品牌培育和市场开拓", "引导和支持优质农产品生产者打造优质农产品品牌"]⟩
theorem rule_bc943311556c_15 (e : Evidence) :
    complete check_bc943311556c_15 e = true ↔ e.sameCase = true ∧ e.context check_bc943311556c_15.subject = .yes ∧
      (∃ a ∈ check_bc943311556c_15.actions, documented check_bc943311556c_15 e a = true) ∧
      ∀ a ∈ check_bc943311556c_15.actions, e.applicable a = .no ∨ documented check_bc943311556c_15 e a = true :=
  complete_iff check_bc943311556c_15 e
set_option maxRecDepth 4096 in
example : tests check_bc943311556c_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第二十一条（节选）　自治州、县（市）农业农村、林业和草原主管部门应当组织优质农产品生产经营者使用国家农产品质量安全追溯管理信息平台，开展责任主体和产品流向的追溯管理。
同一义务下的连续要求记录
-/
def check_bc943311556c_21 : Rule :=
  ⟨"自治州、县（市）农业农村、林业和草原主管部门", ["组织优质农产品生产经营者使用国家农产品质量安全追溯管理信息平台", "开展责任主体和产品流向的追溯管理"]⟩
theorem rule_bc943311556c_21 (e : Evidence) :
    complete check_bc943311556c_21 e = true ↔ e.sameCase = true ∧ e.context check_bc943311556c_21.subject = .yes ∧
      (∃ a ∈ check_bc943311556c_21.actions, documented check_bc943311556c_21 e a = true) ∧
      ∀ a ∈ check_bc943311556c_21.actions, e.applicable a = .no ∨ documented check_bc943311556c_21 e a = true :=
  complete_iff check_bc943311556c_21 e
set_option maxRecDepth 4096 in
example : tests check_bc943311556c_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第五条（节选）　自治州、县（市）人民政府和园区管理机构应当建立和完善综合协调机制，制定促进全域旅游发展政策措施，统筹解决全域旅游发展重大问题，并将促进全域旅游工作纳入年度目标考核体系。
同一义务下的连续要求记录
-/
def check_a4761baa7bf7_5 : Rule :=
  ⟨"自治州、县（市）人民政府和园区管理机构", ["建立和完善综合协调机制", "制定促进全域旅游发展政策措施", "统筹解决全域旅游发展重大问题", "并将促进全域旅游工作纳入年度目标考核体系"]⟩
theorem rule_a4761baa7bf7_5 (e : Evidence) :
    complete check_a4761baa7bf7_5 e = true ↔ e.sameCase = true ∧ e.context check_a4761baa7bf7_5.subject = .yes ∧
      (∃ a ∈ check_a4761baa7bf7_5.actions, documented check_a4761baa7bf7_5 e a = true) ∧
      ∀ a ∈ check_a4761baa7bf7_5.actions, e.applicable a = .no ∨ documented check_a4761baa7bf7_5 e a = true :=
  complete_iff check_a4761baa7bf7_5 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第八条（节选）　自治州、县（市）人民政府及其文化和旅游主管部门应当围绕新疆是个好地方品牌，结合当地实际，确定旅游品牌形象和宣传推广主题。
同一义务下的连续要求记录
-/
def check_a4761baa7bf7_8 : Rule :=
  ⟨"自治州、县（市）人民政府及其文化和旅游主管部门", ["围绕新疆是个好地方品牌", "结合当地实际", "确定旅游品牌形象和宣传推广主题"]⟩
theorem rule_a4761baa7bf7_8 (e : Evidence) :
    complete check_a4761baa7bf7_8 e = true ↔ e.sameCase = true ∧ e.context check_a4761baa7bf7_8.subject = .yes ∧
      (∃ a ∈ check_a4761baa7bf7_8.actions, documented check_a4761baa7bf7_8 e a = true) ∧
      ∀ a ∈ check_a4761baa7bf7_8.actions, e.applicable a = .no ∨ documented check_a4761baa7bf7_8 e a = true :=
  complete_iff check_a4761baa7bf7_8 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第九条（节选）　自治州、县（市）人民政府、园区管理机构应当组织文化和旅游主管部门及其他有关部门对旅游资源进行普查、评估、登记，建立旅游资源信息库，协调旅游资源保护和开发利用。
同一义务下的连续要求记录
-/
def check_a4761baa7bf7_9 : Rule :=
  ⟨"自治州、县（市）人民政府、园区管理机构", ["组织文化和旅游主管部门及其他有关部门对旅游资源进行普查、评估、登记", "建立旅游资源信息库", "协调旅游资源保护和开发利用"]⟩
theorem rule_a4761baa7bf7_9 (e : Evidence) :
    complete check_a4761baa7bf7_9 e = true ↔ e.sameCase = true ∧ e.context check_a4761baa7bf7_9.subject = .yes ∧
      (∃ a ∈ check_a4761baa7bf7_9.actions, documented check_a4761baa7bf7_9 e a = true) ∧
      ∀ a ∈ check_a4761baa7bf7_9.actions, e.applicable a = .no ∨ documented check_a4761baa7bf7_9 e a = true :=
  complete_iff check_a4761baa7bf7_9 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第三十条（节选）　自治州、县（市）人民政府应当加强区域合作、兵地融合，促进全域旅游发展。
同一义务下的连续要求记录
-/
def check_a4761baa7bf7_30 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强区域合作、兵地融合", "促进全域旅游发展"]⟩
theorem rule_a4761baa7bf7_30 (e : Evidence) :
    complete check_a4761baa7bf7_30 e = true ↔ e.sameCase = true ∧ e.context check_a4761baa7bf7_30.subject = .yes ∧
      (∃ a ∈ check_a4761baa7bf7_30.actions, documented check_a4761baa7bf7_30 e a = true) ∧
      ∀ a ∈ check_a4761baa7bf7_30.actions, e.applicable a = .no ∨ documented check_a4761baa7bf7_30 e a = true :=
  complete_iff check_a4761baa7bf7_30 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第三十三条（节选）　景区（点）建设应当依法进行环境影响评价，落实资源环境保护和治理修复措施。
同一义务下的连续要求记录
-/
def check_a4761baa7bf7_33 : Rule :=
  ⟨"景区（点）建设", ["依法进行环境影响评价", "落实资源环境保护和治理修复措施"]⟩
theorem rule_a4761baa7bf7_33 (e : Evidence) :
    complete check_a4761baa7bf7_33 e = true ↔ e.sameCase = true ∧ e.context check_a4761baa7bf7_33.subject = .yes ∧
      (∃ a ∈ check_a4761baa7bf7_33.actions, documented check_a4761baa7bf7_33 e a = true) ∧
      ∀ a ∈ check_a4761baa7bf7_33.actions, e.applicable a = .no ∨ documented check_a4761baa7bf7_33 e a = true :=
  complete_iff check_a4761baa7bf7_33 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第三十七条（节选）　景区（点）应当按照国家有关安全管理规定和标准配备相应设备、设施，加强日常维护。
同一义务下的连续要求记录
-/
def check_a4761baa7bf7_37 : Rule :=
  ⟨"景区（点）", ["按照国家有关安全管理规定和标准配备相应设备、设施", "加强日常维护"]⟩
theorem rule_a4761baa7bf7_37 (e : Evidence) :
    complete check_a4761baa7bf7_37 e = true ↔ e.sameCase = true ∧ e.context check_a4761baa7bf7_37.subject = .yes ∧
      (∃ a ∈ check_a4761baa7bf7_37.actions, documented check_a4761baa7bf7_37 e a = true) ∧
      ∀ a ∈ check_a4761baa7bf7_37.actions, e.applicable a = .no ∨ documented check_a4761baa7bf7_37 e a = true :=
  complete_iff check_a4761baa7bf7_37 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_37 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第三十八条（节选）　乡村旅游应当遵循政府引导、市场运作、村民自愿的原则，坚持规划先行、突出特色，注重保护生态环境、自然风貌、古民居建筑和历史文化遗迹。
同一义务下的连续要求记录
-/
def check_a4761baa7bf7_38 : Rule :=
  ⟨"乡村旅游", ["遵循政府引导、市场运作、村民自愿的原则", "坚持规划先行、突出特色", "注重保护生态环境、自然风貌、古民居建筑和历史文化遗迹"]⟩
theorem rule_a4761baa7bf7_38 (e : Evidence) :
    complete check_a4761baa7bf7_38 e = true ↔ e.sameCase = true ∧ e.context check_a4761baa7bf7_38.subject = .yes ∧
      (∃ a ∈ check_a4761baa7bf7_38.actions, documented check_a4761baa7bf7_38 e a = true) ∧
      ∀ a ∈ check_a4761baa7bf7_38.actions, e.applicable a = .no ∨ documented check_a4761baa7bf7_38 e a = true :=
  complete_iff check_a4761baa7bf7_38 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_38 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第三十九条（节选）　自治州、县（市）人民政府应当支持开发地域文化浓郁、生态环境良好、具有旅游价值的传统村落、古民居和民俗节庆等旅游资源，建设特色旅游村落。
同一义务下的连续要求记录
-/
def check_a4761baa7bf7_39 : Rule :=
  ⟨"自治州、县（市）人民政府", ["支持开发地域文化浓郁、生态环境良好、具有旅游价值的传统村落、古民居和民俗节庆等旅游资源", "建设特色旅游村落"]⟩
theorem rule_a4761baa7bf7_39 (e : Evidence) :
    complete check_a4761baa7bf7_39 e = true ↔ e.sameCase = true ∧ e.context check_a4761baa7bf7_39.subject = .yes ∧
      (∃ a ∈ check_a4761baa7bf7_39.actions, documented check_a4761baa7bf7_39 e a = true) ∧
      ∀ a ∈ check_a4761baa7bf7_39.actions, e.applicable a = .no ∨ documented check_a4761baa7bf7_39 e a = true :=
  complete_iff check_a4761baa7bf7_39 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第四十条（节选）　自治州、县（市）人民政府应当实行乡村旅游设施建设与乡村振兴、新型城镇化建设相配套，统筹使用相关涉农财政资金，建设道路、停车场、厕所、生活垃圾和污水处理等基础设施和公共服务设施。
同一义务下的连续要求记录
-/
def check_a4761baa7bf7_40 : Rule :=
  ⟨"自治州、县（市）人民政府", ["实行乡村旅游设施建设与乡村振兴、新型城镇化建设相配套", "统筹使用相关涉农财政资金", "建设道路、停车场、厕所、生活垃圾和污水处理等基础设施和公共服务设施"]⟩
theorem rule_a4761baa7bf7_40 (e : Evidence) :
    complete check_a4761baa7bf7_40 e = true ↔ e.sameCase = true ∧ e.context check_a4761baa7bf7_40.subject = .yes ∧
      (∃ a ∈ check_a4761baa7bf7_40.actions, documented check_a4761baa7bf7_40 e a = true) ∧
      ∀ a ∈ check_a4761baa7bf7_40.actions, e.applicable a = .no ∨ documented check_a4761baa7bf7_40 e a = true :=
  complete_iff check_a4761baa7bf7_40 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第四十二条（节选）　自治州、县（市）人民政府应当建立民宿旅游发展统筹协调管理机制，制定优惠扶持政策，依法简化行政许可相关程序，优化民宿旅游发展环境。
同一义务下的连续要求记录
-/
def check_a4761baa7bf7_42 : Rule :=
  ⟨"自治州、县（市）人民政府", ["建立民宿旅游发展统筹协调管理机制", "制定优惠扶持政策", "依法简化行政许可相关程序", "优化民宿旅游发展环境"]⟩
theorem rule_a4761baa7bf7_42 (e : Evidence) :
    complete check_a4761baa7bf7_42 e = true ↔ e.sameCase = true ∧ e.context check_a4761baa7bf7_42.subject = .yes ∧
      (∃ a ∈ check_a4761baa7bf7_42.actions, documented check_a4761baa7bf7_42 e a = true) ∧
      ∀ a ∈ check_a4761baa7bf7_42.actions, e.applicable a = .no ∨ documented check_a4761baa7bf7_42 e a = true :=
  complete_iff check_a4761baa7bf7_42 e
set_option maxRecDepth 4096 in
example : tests check_a4761baa7bf7_42 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州地下水保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae
原文节选
第三条（节选）　地下水保护和管理应当坚持以水定城、以水定地、以水定人、以水定产，遵循统筹规划、节水优先、高效利用、系统治理的原则。
同一义务下的连续要求记录
-/
def check_775e4a0c3ed5_3 : Rule :=
  ⟨"地下水保护和管理", ["坚持以水定城、以水定地、以水定人、以水定产", "遵循统筹规划、节水优先、高效利用、系统治理的原则"]⟩
theorem rule_775e4a0c3ed5_3 (e : Evidence) :
    complete check_775e4a0c3ed5_3 e = true ↔ e.sameCase = true ∧ e.context check_775e4a0c3ed5_3.subject = .yes ∧
      (∃ a ∈ check_775e4a0c3ed5_3.actions, documented check_775e4a0c3ed5_3 e a = true) ∧
      ∀ a ∈ check_775e4a0c3ed5_3.actions, e.applicable a = .no ∨ documented check_775e4a0c3ed5_3 e a = true :=
  complete_iff check_775e4a0c3ed5_3 e
set_option maxRecDepth 4096 in
example : tests check_775e4a0c3ed5_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第十一条（节选）　绿地专项规划应当充分利用和保护现有地形、地貌、水体、植被、历史文化遗址等自然、人文条件，科学、合理确定各类绿地。
同一义务下的连续要求记录
-/
def check_858cca8d8c7f_11 : Rule :=
  ⟨"绿地专项规划", ["充分利用和保护现有地形、地貌、水体、植被、历史文化遗址等自然、人文条件", "科学、合理确定各类绿地"]⟩
theorem rule_858cca8d8c7f_11 (e : Evidence) :
    complete check_858cca8d8c7f_11 e = true ↔ e.sameCase = true ∧ e.context check_858cca8d8c7f_11.subject = .yes ∧
      (∃ a ∈ check_858cca8d8c7f_11.actions, documented check_858cca8d8c7f_11 e a = true) ∧
      ∀ a ∈ check_858cca8d8c7f_11.actions, e.applicable a = .no ∨ documented check_858cca8d8c7f_11 e a = true :=
  complete_iff check_858cca8d8c7f_11 e
set_option maxRecDepth 4096 in
example : tests check_858cca8d8c7f_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二十三条（节选）　收储、运输工具应当密闭，防止滴漏、洒落。
同一义务下的连续要求记录
-/
def check_9c2b5acbd204_23 : Rule :=
  ⟨"收储、运输工具", ["密闭", "防止滴漏、洒落"]⟩
theorem rule_9c2b5acbd204_23 (e : Evidence) :
    complete check_9c2b5acbd204_23 e = true ↔ e.sameCase = true ∧ e.context check_9c2b5acbd204_23.subject = .yes ∧
      (∃ a ∈ check_9c2b5acbd204_23.actions, documented check_9c2b5acbd204_23 e a = true) ∧
      ∀ a ∈ check_9c2b5acbd204_23.actions, e.applicable a = .no ∨ documented check_9c2b5acbd204_23 e a = true :=
  complete_iff check_9c2b5acbd204_23 e
set_option maxRecDepth 4096 in
example : tests check_9c2b5acbd204_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第十五条（节选）　自治州、县（市）人民政府及其有关部门、精神文明建设工作机构应当完善宣传教育、鼓励倡导、监督检查、投诉举报等文明行为促进工作机制，加强监督和管理。
同一义务下的连续要求记录
-/
def check_99fc2cf806ac_15 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门、精神文明建设工作机构", ["完善宣传教育、鼓励倡导、监督检查、投诉举报等文明行为促进工作机制", "加强监督和管理"]⟩
theorem rule_99fc2cf806ac_15 (e : Evidence) :
    complete check_99fc2cf806ac_15 e = true ↔ e.sameCase = true ∧ e.context check_99fc2cf806ac_15.subject = .yes ∧
      (∃ a ∈ check_99fc2cf806ac_15.actions, documented check_99fc2cf806ac_15 e a = true) ∧
      ∀ a ∈ check_99fc2cf806ac_15.actions, e.applicable a = .no ∨ documented check_99fc2cf806ac_15 e a = true :=
  complete_iff check_99fc2cf806ac_15 e
set_option maxRecDepth 4096 in
example : tests check_99fc2cf806ac_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第十二条（节选）　景区管委会应当加强对景区内道路、通信、供水、排水、供电、供暖等基础设施建设，改善交通、服务设施和游览条件。
同一义务下的连续要求记录
-/
def check_aa508585ef3c_12 : Rule :=
  ⟨"景区管委会", ["加强对景区内道路、通信、供水、排水、供电、供暖等基础设施建设", "改善交通、服务设施和游览条件"]⟩
theorem rule_aa508585ef3c_12 (e : Evidence) :
    complete check_aa508585ef3c_12 e = true ↔ e.sameCase = true ∧ e.context check_aa508585ef3c_12.subject = .yes ∧
      (∃ a ∈ check_aa508585ef3c_12.actions, documented check_aa508585ef3c_12 e a = true) ∧
      ∀ a ∈ check_aa508585ef3c_12.actions, e.applicable a = .no ∨ documented check_aa508585ef3c_12 e a = true :=
  complete_iff check_aa508585ef3c_12 e
set_option maxRecDepth 4096 in
example : tests check_aa508585ef3c_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第十五条（节选）　景区管委会应当引导景区内及周边居民发展具有地方特色的、无污染的种植、养殖和农林副产品加工业，鼓励其从事与景区相关的资源管护和旅游接待等活动。
同一义务下的连续要求记录
-/
def check_aa508585ef3c_15 : Rule :=
  ⟨"景区管委会", ["引导景区内及周边居民发展具有地方特色的、无污染的种植、养殖和农林副产品加工业", "鼓励其从事与景区相关的资源管护和旅游接待等活动"]⟩
theorem rule_aa508585ef3c_15 (e : Evidence) :
    complete check_aa508585ef3c_15 e = true ↔ e.sameCase = true ∧ e.context check_aa508585ef3c_15.subject = .yes ∧
      (∃ a ∈ check_aa508585ef3c_15.actions, documented check_aa508585ef3c_15 e a = true) ∧
      ∀ a ∈ check_aa508585ef3c_15.actions, e.applicable a = .no ∨ documented check_aa508585ef3c_15 e a = true :=
  complete_iff check_aa508585ef3c_15 e
set_option maxRecDepth 4096 in
example : tests check_aa508585ef3c_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
