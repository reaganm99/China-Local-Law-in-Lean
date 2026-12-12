import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第三十二条（节选）　市和区（市）县人民政府应当依法统一、准确、及时发布有关突发事件事态发展和应急处置工作的信息。
层级履行核对
-/
def check_aafa900937ca_32 : Rule :=
  ⟨"市和区（市）县人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依法统一、准确、及时发布有关突发事件事态发展和应急处置工作的信息"⟩
theorem rule_aafa900937ca_32 (e : Evidence) :
    review check_aafa900937ca_32 e = .differentLevel ↔
    (e check_aafa900937ca_32).area = .yes ∧ ∃ k, (e check_aafa900937ca_32).category = some k ∧
      k ∉ check_aafa900937ca_32.named := other_level_iff check_aafa900937ca_32 e
example : tests check_aafa900937ca_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第四十条（节选）　市人民政府及其有关部门应当编制并公布实行告知承诺制的证明事项和涉企经营许可事项目录，制作告知承诺书格式文本，明确不实承诺的法律责任，做好信用承诺归档和履约践诺记录。
层级履行核对
-/
def check_aafa900937ca_40 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), true, .duty, "编制并公布实行告知承诺制的证明事项和涉企经营许可事项目录，制作告知承诺书格式文本，明确不实承诺的法律责任，做好信用承诺归档和履约践诺记录"⟩
theorem rule_aafa900937ca_40 (e : Evidence) :
    review check_aafa900937ca_40 e = .differentLevel ↔
    (e check_aafa900937ca_40).area = .yes ∧ ∃ k, (e check_aafa900937ca_40).category = some k ∧
      k ∉ check_aafa900937ca_40.named := other_level_iff check_aafa900937ca_40 e
example : tests check_aafa900937ca_40 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第十一条（节选）　市和县（市、区）人民政府及有关部门应当构建完善全民健身公共服务体系，实现县（市、区）、镇（街道）、村（社区）三级公共健身设施和社区十五分钟健身圈全覆盖。
层级履行核对
-/
def check_96e70077625b_11 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "构建完善全民健身公共服务体系，实现县（市、区）、镇（街道）、村（社区）三级公共健身设施和社区十五分钟健身圈全覆盖"⟩
theorem rule_96e70077625b_11 (e : Evidence) :
    review check_96e70077625b_11 e = .differentLevel ↔
    (e check_96e70077625b_11).area = .yes ∧ ∃ k, (e check_96e70077625b_11).category = some k ∧
      k ∉ check_96e70077625b_11.named := other_level_iff check_96e70077625b_11 e
example : tests check_96e70077625b_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第四条（节选）　市和区（市）县人民政府负责本辖区公共场所控制吸烟工作，将控制吸烟工作纳入卫生健康事业发展规划。
层级职责核对
-/
def check_c70095156d47_4 : Rule :=
  ⟨"市和区（市）县人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本辖区公共场所控制吸烟工作，将控制吸烟工作纳入卫生健康事业发展规划"⟩
theorem rule_c70095156d47_4 (e : Evidence) :
    review check_c70095156d47_4 e = .differentLevel ↔
    (e check_c70095156d47_4).area = .yes ∧ ∃ k, (e check_c70095156d47_4).category = some k ∧
      k ∉ check_c70095156d47_4.named := other_level_iff check_c70095156d47_4 e
example : tests check_c70095156d47_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第八条（节选）　市、区（市）县人民政府应当对历史建筑和历史文化街区保护工作给予经费保障，将保护资金列入同级财政预算，专项用于保护和管理。
层级履行核对
-/
def check_25e98c4a04dc_8 : Rule :=
  ⟨"市、区（市）县人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对历史建筑和历史文化街区保护工作给予经费保障，将保护资金列入同级财政预算，专项用于保护和管理"⟩
theorem rule_25e98c4a04dc_8 (e : Evidence) :
    review check_25e98c4a04dc_8 e = .differentLevel ↔
    (e check_25e98c4a04dc_8).area = .yes ∧ ∃ k, (e check_25e98c4a04dc_8).category = some k ∧
      k ∉ check_25e98c4a04dc_8.named := other_level_iff check_25e98c4a04dc_8 e
example : tests check_25e98c4a04dc_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第六条（节选）　市人民政府住建主管部门负责综合协调本市城市更新实施工作，研究制定相关政策、标准和规范，跟踪指导城市更新项目。
层级职责核对
-/
def check_8b551e7085db_6 : Rule :=
  ⟨"市人民政府", [.city], (some "住建主管部门"), false, .assignment, "综合协调本市城市更新实施工作，研究制定相关政策、标准和规范，跟踪指导城市更新项目"⟩
theorem rule_8b551e7085db_6 (e : Evidence) :
    review check_8b551e7085db_6 e = .differentLevel ↔
    (e check_8b551e7085db_6).area = .yes ∧ ∃ k, (e check_8b551e7085db_6).category = some k ∧
      k ∉ check_8b551e7085db_6.named := other_level_iff check_8b551e7085db_6 e
example : tests check_8b551e7085db_6 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第七条（节选）　市人民政府应当多渠道筹措资金，依法确定城市轨道交通建设、运营单位，保障城市轨道交通的建设和运营需要。
层级履行核对
-/
def check_41d7b33bcc53_7 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "多渠道筹措资金，依法确定城市轨道交通建设、运营单位，保障城市轨道交通的建设和运营需要"⟩
theorem rule_41d7b33bcc53_7 (e : Evidence) :
    review check_41d7b33bcc53_7 e = .differentLevel ↔
    (e check_41d7b33bcc53_7).area = .yes ∧ ∃ k, (e check_41d7b33bcc53_7).category = some k ∧
      k ∉ check_41d7b33bcc53_7.named := other_level_iff check_41d7b33bcc53_7 e
example : tests check_41d7b33bcc53_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第十一条（节选）　市和区（市）县人民政府所属部门应当有一定比例的女性正职领导。
层级履行核对
-/
def check_02a158a1f9fd_11 : Rule :=
  ⟨"市和区（市）县人民政府", [.city, .countyCity, .county, .district], (some "所属部门"), false, .duty, "有一定比例的女性正职领导"⟩
theorem rule_02a158a1f9fd_11 (e : Evidence) :
    review check_02a158a1f9fd_11 e = .differentLevel ↔
    (e check_02a158a1f9fd_11).area = .yes ∧ ∃ k, (e check_02a158a1f9fd_11).category = some k ∧
      k ∉ check_02a158a1f9fd_11.named := other_level_iff check_02a158a1f9fd_11 e
example : tests check_02a158a1f9fd_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第三十二条（节选）　市和区（市）县人民政府及有关部门可以通过购买服务、公开招募、志愿服务等方式，组建文明引导员队伍，开展宣传引导服务，劝导不文明行为。
层级权限核对
-/
def check_fb6b8ec3676f_32 : Rule :=
  ⟨"市和区（市）县人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .power, "通过购买服务、公开招募、志愿服务等方式，组建文明引导员队伍，开展宣传引导服务，劝导不文明行为"⟩
theorem rule_fb6b8ec3676f_32 (e : Evidence) :
    review check_fb6b8ec3676f_32 e = .differentLevel ↔
    (e check_fb6b8ec3676f_32).area = .yes ∧ ∃ k, (e check_fb6b8ec3676f_32).category = some k ∧
      k ∉ check_fb6b8ec3676f_32.named := other_level_iff check_fb6b8ec3676f_32 e
example : tests check_fb6b8ec3676f_32 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .empowered, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第二十三条（节选）　市和县（市、区）人民政府及有关部门应当创新监管理念和方式，提升监管技术手段，建立健全容错纠错机制，对智慧蓉城建设及相关领域的新技术、新产业、新业态、新模式等实行审慎监管。
层级履行核对
-/
def check_ebf144c54044_23 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "创新监管理念和方式，提升监管技术手段，建立健全容错纠错机制，对智慧蓉城建设及相关领域的新技术、新产业、新业态、新模式等实行审慎监管"⟩
theorem rule_ebf144c54044_23 (e : Evidence) :
    review check_ebf144c54044_23 e = .differentLevel ↔
    (e check_ebf144c54044_23).area = .yes ∧ ∃ k, (e check_ebf144c54044_23).category = some k ∧
      k ∉ check_ebf144c54044_23.named := other_level_iff check_ebf144c54044_23 e
example : tests check_ebf144c54044_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第五条（节选）　市和县（市、区）人民政府住建主管部门负责对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查。
层级职责核对
-/
def check_1fe73089caaf_5 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "住建主管部门"), false, .assignment, "对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查"⟩
theorem rule_1fe73089caaf_5 (e : Evidence) :
    review check_1fe73089caaf_5 e = .differentLevel ↔
    (e check_1fe73089caaf_5).area = .yes ∧ ∃ k, (e check_1fe73089caaf_5).category = some k ∧
      k ∉ check_1fe73089caaf_5.named := other_level_iff check_1fe73089caaf_5 e
example : tests check_1fe73089caaf_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第三十三条（节选）　市和县（市、区）人民政府消防救援部门应当会同教育、人力资源和社会保障等部门，加强对辖区学校、幼儿园等开展消防安全教育活动的业务指导。
层级履行核对
-/
def check_1fe73089caaf_33 : Rule :=
  ⟨"市和县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "消防救援部门"), false, .duty, "会同教育、人力资源和社会保障等部门，加强对辖区学校、幼儿园等开展消防安全教育活动的业务指导"⟩
theorem rule_1fe73089caaf_33 (e : Evidence) :
    review check_1fe73089caaf_33 e = .differentLevel ↔
    (e check_1fe73089caaf_33).area = .yes ∧ ∃ k, (e check_1fe73089caaf_33).category = some k ∧
      k ∉ check_1fe73089caaf_33.named := other_level_iff check_1fe73089caaf_33 e
example : tests check_1fe73089caaf_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第八条（节选）　市人民政府应当建立重大违法行为举报有奖制度。
层级履行核对
-/
def check_ab30fc61aa5b_8 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "建立重大违法行为举报有奖制度"⟩
theorem rule_ab30fc61aa5b_8 (e : Evidence) :
    review check_ab30fc61aa5b_8 e = .differentLevel ↔
    (e check_ab30fc61aa5b_8).area = .yes ∧ ∃ k, (e check_ab30fc61aa5b_8).category = some k ∧
      k ∉ check_ab30fc61aa5b_8.named := other_level_iff check_ab30fc61aa5b_8 e
example : tests check_ab30fc61aa5b_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第七十条（节选）　市和区（市）县人民政府应当坚持共享互促，提高居民收入水平，促进共同富裕；
层级履行核对
-/
def check_959632bbfd68_70 : Rule :=
  ⟨"市和区（市）县人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持共享互促，提高居民收入水平，促进共同富裕"⟩
theorem rule_959632bbfd68_70 (e : Evidence) :
    review check_959632bbfd68_70 e = .differentLevel ↔
    (e check_959632bbfd68_70).area = .yes ∧ ∃ k, (e check_959632bbfd68_70).category = some k ∧
      k ∉ check_959632bbfd68_70.named := other_level_iff check_959632bbfd68_70 e
example : tests check_959632bbfd68_70 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第五条（节选）　市和区（市）县人民政府负责本行政区域内违法建设治理工作，建立健全违法建设执法联动协调制度，研究解决违法建设治理过程中的重大疑难问题。
层级职责核对
-/
def check_f71d83d87f9e_5 : Rule :=
  ⟨"市和区（市）县人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内违法建设治理工作，建立健全违法建设执法联动协调制度，研究解决违法建设治理过程中的重大疑难问题"⟩
theorem rule_f71d83d87f9e_5 (e : Evidence) :
    review check_f71d83d87f9e_5 e = .differentLevel ↔
    (e check_f71d83d87f9e_5).area = .yes ∧ ∃ k, (e check_f71d83d87f9e_5).category = some k ∧
      k ∉ check_f71d83d87f9e_5.named := other_level_iff check_f71d83d87f9e_5 e
example : tests check_f71d83d87f9e_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第十二条（节选）　市和区（市）县人民政府及其有关部门应当在公共用房租赁、场地租金等方面对提供邮政普遍服务的营业网点给予支持，重点扶持农村地区邮政营业场所、村邮站稳定运营。
层级履行核对
-/
def check_a05e978f9e4b_12 : Rule :=
  ⟨"市和区（市）县人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "在公共用房租赁、场地租金等方面对提供邮政普遍服务的营业网点给予支持，重点扶持农村地区邮政营业场所、村邮站稳定运营"⟩
theorem rule_a05e978f9e4b_12 (e : Evidence) :
    review check_a05e978f9e4b_12 e = .differentLevel ↔
    (e check_a05e978f9e4b_12).area = .yes ∧ ∃ k, (e check_a05e978f9e4b_12).category = some k ∧
      k ∉ check_a05e978f9e4b_12.named := other_level_iff check_a05e978f9e4b_12 e
example : tests check_a05e978f9e4b_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
