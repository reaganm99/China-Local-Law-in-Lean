import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第十四条（节选）　市、县级人民政府及其有关部门应当在统一的涉企服务平台集中公布并动态调整涉企利民政策事项清单和办事指南；
层级履行核对
-/
def check_0d0b2a2cfba9_14 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "在统一的涉企服务平台集中公布并动态调整涉企利民政策事项清单和办事指南"⟩
theorem rule_0d0b2a2cfba9_14 (e : Evidence) :
    review check_0d0b2a2cfba9_14 e = .differentLevel ↔
    (e check_0d0b2a2cfba9_14).area = .yes ∧ ∃ k, (e check_0d0b2a2cfba9_14).category = some k ∧
      k ∉ check_0d0b2a2cfba9_14.named := other_level_iff check_0d0b2a2cfba9_14 e
example : tests check_0d0b2a2cfba9_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二十条（节选）　市、县级人民政府及其有关部门应当结合梅州侨乡资源，编制港澳台同胞、海外侨胞返乡投资创业的服务指南。
层级履行核对
-/
def check_0d0b2a2cfba9_20 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "结合梅州侨乡资源，编制港澳台同胞、海外侨胞返乡投资创业的服务指南"⟩
theorem rule_0d0b2a2cfba9_20 (e : Evidence) :
    review check_0d0b2a2cfba9_20 e = .differentLevel ↔
    (e check_0d0b2a2cfba9_20).area = .yes ∧ ∃ k, (e check_0d0b2a2cfba9_20).category = some k ∧
      k ∉ check_0d0b2a2cfba9_20.named := other_level_iff check_0d0b2a2cfba9_20 e
example : tests check_0d0b2a2cfba9_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当运用人工智能等手段，及时向创新创业主体推送创新创业政策、科技成果转化、行业市场动向和产品需求对接等信息，对符合条件的创新创业主体实行优惠政策免申即享；
层级履行核对
-/
def check_ca920355f6b8_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "运用人工智能等手段，及时向创新创业主体推送创新创业政策、科技成果转化、行业市场动向和产品需求对接等信息，对符合条件的创新创业主体实行优惠政策免申即享"⟩
theorem rule_ca920355f6b8_19 (e : Evidence) :
    review check_ca920355f6b8_19 e = .differentLevel ↔
    (e check_ca920355f6b8_19).area = .yes ∧ ∃ k, (e check_ca920355f6b8_19).category = some k ∧
      k ∉ check_ca920355f6b8_19.named := other_level_iff check_ca920355f6b8_19 e
example : tests check_ca920355f6b8_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第三十条（节选）　市、县级人民政府环境卫生主管部门应当会同有关部门以及农村生活垃圾处理单位制定生活垃圾管理突发事件应急预案，建立相应的应急处理机制。
层级履行核对
-/
def check_cf4c0f4f1741_30 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "环境卫生主管部门"), false, .duty, "会同有关部门以及农村生活垃圾处理单位制定生活垃圾管理突发事件应急预案，建立相应的应急处理机制"⟩
theorem rule_cf4c0f4f1741_30 (e : Evidence) :
    review check_cf4c0f4f1741_30 e = .differentLevel ↔
    (e check_cf4c0f4f1741_30).area = .yes ∧ ∃ k, (e check_cf4c0f4f1741_30).category = some k ∧
      k ∉ check_cf4c0f4f1741_30.named := other_level_iff check_cf4c0f4f1741_30 e
example : tests check_cf4c0f4f1741_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第二十二条（节选）　市、县级人民政府应当科学规划和合理布局集贸市场，引导农产品、日用小商品经营者进入经营场所从事经营活动。
层级履行核对
-/
def check_e4f9fb83b21e_22 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "科学规划和合理布局集贸市场，引导农产品、日用小商品经营者进入经营场所从事经营活动"⟩
theorem rule_e4f9fb83b21e_22 (e : Evidence) :
    review check_e4f9fb83b21e_22 e = .differentLevel ↔
    (e check_e4f9fb83b21e_22).area = .yes ∧ ∃ k, (e check_e4f9fb83b21e_22).category = some k ∧
      k ∉ check_e4f9fb83b21e_22.named := other_level_iff check_e4f9fb83b21e_22 e
example : tests check_e4f9fb83b21e_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第五十一条（节选）　市、县级人民政府应当在环境卫生服务领域引进市场机制，推广先进设备和技术的使用，推进服务的市场化、专业化，提高环境卫生服务的质量和效率。
层级履行核对
-/
def check_e4f9fb83b21e_51 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在环境卫生服务领域引进市场机制，推广先进设备和技术的使用，推进服务的市场化、专业化，提高环境卫生服务的质量和效率"⟩
theorem rule_e4f9fb83b21e_51 (e : Evidence) :
    review check_e4f9fb83b21e_51 e = .differentLevel ↔
    (e check_e4f9fb83b21e_51).area = .yes ∧ ∃ k, (e check_e4f9fb83b21e_51).category = some k ∧
      k ∉ check_e4f9fb83b21e_51.named := other_level_iff check_e4f9fb83b21e_51 e
example : tests check_e4f9fb83b21e_51 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第十七条（节选）　县级人民政府应当建立客家围龙屋档案。
层级履行核对
-/
def check_45641bf89798_17 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .duty, "建立客家围龙屋档案"⟩
theorem rule_45641bf89798_17 (e : Evidence) :
    review check_45641bf89798_17 e = .differentLevel ↔
    (e check_45641bf89798_17).area = .yes ∧ ∃ k, (e check_45641bf89798_17).category = some k ∧
      k ∉ check_45641bf89798_17.named := other_level_iff check_45641bf89798_17 e
example : tests check_45641bf89798_17 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第十一条（节选）　市、县级人民政府农业农村主管部门应当因地制宜促进乡村振兴项目与客家菜产业的融合，引导乡村振兴资源投入食材种植养殖和客家菜制作，鼓励和支持客家菜企业根据乡村振兴帮扶镇村的产业和人力资源特点，利用客家菜名菜名录资源，发挥龙头企业、农民专业合作社、致富带头人等示范作用，打造客家菜产业帮扶项目和乡村产业社区。
层级履行核对
-/
def check_825d5d748cb5_11 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], (some "农业农村主管部门"), false, .duty, "因地制宜促进乡村振兴项目与客家菜产业的融合，引导乡村振兴资源投入食材种植养殖和客家菜制作，鼓励和支持客家菜企业根据乡村振兴帮扶镇村的产业和人力资源特点，利用客家菜名菜名录资源，发挥龙头企业、农民专业合作社、致富带头人等示范作用，打造客家菜产业帮扶项目和乡村产业社区"⟩
theorem rule_825d5d748cb5_11 (e : Evidence) :
    review check_825d5d748cb5_11 e = .differentLevel ↔
    (e check_825d5d748cb5_11).area = .yes ∧ ∃ k, (e check_825d5d748cb5_11).category = some k ∧
      k ∉ check_825d5d748cb5_11.named := other_level_iff check_825d5d748cb5_11 e
example : tests check_825d5d748cb5_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第十二条（节选）　市、县（市、区）人民政府应当组织应急管理、气象、水文、水行政、自然资源等部门按照各自职责，普查暴雨灾害的基本情况，建立灾害数据库。
层级履行核对
-/
def check_4ea2c4fcaf04_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织应急管理、气象、水文、水行政、自然资源等部门按照各自职责，普查暴雨灾害的基本情况，建立灾害数据库"⟩
theorem rule_4ea2c4fcaf04_12 (e : Evidence) :
    review check_4ea2c4fcaf04_12 e = .differentLevel ↔
    (e check_4ea2c4fcaf04_12).area = .yes ∧ ∃ k, (e check_4ea2c4fcaf04_12).category = some k ∧
      k ∉ check_4ea2c4fcaf04_12.named := other_level_iff check_4ea2c4fcaf04_12 e
example : tests check_4ea2c4fcaf04_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第二十三条（节选）　市、县级人民政府应当在森林防火区的重点区域建设远程视频监控系统、瞭望台和推广使用无人机、卫星遥感技术等对森林火源进行监测和巡查。
层级履行核对
-/
def check_5a80f99b64eb_23 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在森林防火区的重点区域建设远程视频监控系统、瞭望台和推广使用无人机、卫星遥感技术等对森林火源进行监测和巡查"⟩
theorem rule_5a80f99b64eb_23 (e : Evidence) :
    review check_5a80f99b64eb_23 e = .differentLevel ↔
    (e check_5a80f99b64eb_23).area = .yes ∧ ∃ k, (e check_5a80f99b64eb_23).category = some k ∧
      k ∉ check_5a80f99b64eb_23.named := other_level_iff check_5a80f99b64eb_23 e
example : tests check_5a80f99b64eb_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三十八条（节选）　市、县级人民政府应当立足红色资源，打造红色文化品牌，开展对外交流与合作，推动红色资源的保护、传承和利用。
层级履行核对
-/
def check_dc5c40e35aa3_38 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "立足红色资源，打造红色文化品牌，开展对外交流与合作，推动红色资源的保护、传承和利用"⟩
theorem rule_dc5c40e35aa3_38 (e : Evidence) :
    review check_dc5c40e35aa3_38 e = .differentLevel ↔
    (e check_dc5c40e35aa3_38).area = .yes ∧ ∃ k, (e check_dc5c40e35aa3_38).category = some k ∧
      k ∉ check_dc5c40e35aa3_38.named := other_level_iff check_dc5c40e35aa3_38 e
example : tests check_dc5c40e35aa3_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
