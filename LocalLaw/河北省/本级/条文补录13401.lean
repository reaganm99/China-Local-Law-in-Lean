import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第四十三条（节选）　县级以上人民政府商务、市场监管等有关部门应当在进出口经营资格、法律咨询、知识产权保护、技术性贸易措施、产品认证、原产地证明等方面，为中小企业提供指导和帮助，支持中小企业融入“一带一路”建设，开拓国际市场，参与国际工程承包与劳务合作，提高中小企业在国际市场的竞争力。
机构身份与应办事项记录
-/
def check_8d41e432a84e_43 : Rule :=
  ⟨"县级以上人民政府商务、市场监管等有关部门", "在进出口经营资格、法律咨询、知识产权保护、技术性贸易措施、产品认证、原产地证明等方面，为中小企业提供指导和帮助，支持中小企业融入“一带一路”建设，开拓国际市场，参与国际工程承包与劳务合作，提高中小企业在国际市场的竞争力", .duty⟩
theorem rule_8d41e432a84e_43 (e : Evidence) :
    review check_8d41e432a84e_43 e = finding check_8d41e432a84e_43.role true ↔ e.sameCase = true ∧
    e.identity check_8d41e432a84e_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8d41e432a84e_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8d41e432a84e_43.office check_8d41e432a84e_43.remit = .yes :=
  seen_iff check_8d41e432a84e_43 e
example : tests check_8d41e432a84e_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第六条（节选）　省人民政府确定的配套工程运行机构负责执行省人民政府水行政主管部门确定的水量调度计划和水资源配置方案，具体负责配套工程的运行和维护等工作，并与设区的市、县级人民政府有关部门建立沟通联系机制。
机构身份与职责记录
-/
def check_2d3df403292f_6 : Rule :=
  ⟨"省人民政府确定的配套工程运行机构", "执行省人民政府水行政主管部门确定的水量调度计划和水资源配置方案，具体负责配套工程的运行和维护等工作，并与设区的市、县级人民政府有关部门建立沟通联系机制", .responsible⟩
theorem rule_2d3df403292f_6 (e : Evidence) :
    review check_2d3df403292f_6 e = finding check_2d3df403292f_6.role true ↔ e.sameCase = true ∧
    e.identity check_2d3df403292f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2d3df403292f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2d3df403292f_6.office check_2d3df403292f_6.remit = .yes :=
  seen_iff check_2d3df403292f_6 e
example : tests check_2d3df403292f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第三十五条（节选）　综合管廊维护管理单位负责综合管廊内共用设施设备养护和维修，建立工程维修档案，保证设施设备正常运转，配合和协助城市地下管线权属单位的巡查、养护和维修。
机构身份与职责记录
-/
def check_18369956bb4f_35 : Rule :=
  ⟨"综合管廊维护管理单位", "综合管廊内共用设施设备养护和维修，建立工程维修档案，保证设施设备正常运转，配合和协助城市地下管线权属单位的巡查、养护和维修", .responsible⟩
theorem rule_18369956bb4f_35 (e : Evidence) :
    review check_18369956bb4f_35 e = finding check_18369956bb4f_35.role true ↔ e.sameCase = true ∧
    e.identity check_18369956bb4f_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18369956bb4f_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18369956bb4f_35.office check_18369956bb4f_35.remit = .yes :=
  seen_iff check_18369956bb4f_35 e
example : tests check_18369956bb4f_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第六条（节选）　乡（镇）人民政府和街道办事处负责做好本区域内国家通用语言文字的相关工作。
机构身份与职责记录
-/
def check_e8c2bda906c2_6 : Rule :=
  ⟨"乡（镇）人民政府和街道办事处", "做好本区域内国家通用语言文字的相关工作", .responsible⟩
theorem rule_e8c2bda906c2_6 (e : Evidence) :
    review check_e8c2bda906c2_6 e = finding check_e8c2bda906c2_6.role true ↔ e.sameCase = true ∧
    e.identity check_e8c2bda906c2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8c2bda906c2_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8c2bda906c2_6.office check_e8c2bda906c2_6.remit = .yes :=
  seen_iff check_e8c2bda906c2_6 e
example : tests check_e8c2bda906c2_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第四条（节选）　县级以上地方总工会负责组织、指导、协调和实施本行政区域内的工会劳动法律监督。
机构身份与职责记录
-/
def check_2d720dfe8d41_4 : Rule :=
  ⟨"县级以上地方总工会", "组织、指导、协调和实施本行政区域内的工会劳动法律监督", .responsible⟩
theorem rule_2d720dfe8d41_4 (e : Evidence) :
    review check_2d720dfe8d41_4 e = finding check_2d720dfe8d41_4.role true ↔ e.sameCase = true ∧
    e.identity check_2d720dfe8d41_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2d720dfe8d41_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2d720dfe8d41_4.office check_2d720dfe8d41_4.remit = .yes :=
  seen_iff check_2d720dfe8d41_4 e
example : tests check_2d720dfe8d41_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第二条（节选）　本省行政区域内的村民委员会负责村务公开制度的实施，接受村民监督。
机构身份与职责记录
-/
def check_d9248bd9d7f8_2 : Rule :=
  ⟨"本省行政区域内的村民委员会", "村务公开制度的实施，接受村民监督", .responsible⟩
theorem rule_d9248bd9d7f8_2 (e : Evidence) :
    review check_d9248bd9d7f8_2 e = finding check_d9248bd9d7f8_2.role true ↔ e.sameCase = true ∧
    e.identity check_d9248bd9d7f8_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d9248bd9d7f8_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d9248bd9d7f8_2.office check_d9248bd9d7f8_2.remit = .yes :=
  seen_iff check_d9248bd9d7f8_2 e
example : tests check_d9248bd9d7f8_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第五条（节选）　县级以上人民政府农业行政主管部门和乡级人民政府主管本行政区域内的村集体财务管理工作。
机构身份与职责记录
-/
def check_59bcded3f42a_5 : Rule :=
  ⟨"县级以上人民政府农业行政主管部门和乡级人民政府", "本行政区域内的村集体财务管理工作", .responsible⟩
theorem rule_59bcded3f42a_5 (e : Evidence) :
    review check_59bcded3f42a_5 e = finding check_59bcded3f42a_5.role true ↔ e.sameCase = true ∧
    e.identity check_59bcded3f42a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_59bcded3f42a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_59bcded3f42a_5.office check_59bcded3f42a_5.remit = .yes :=
  seen_iff check_59bcded3f42a_5 e
example : tests check_59bcded3f42a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第四十七条（节选）　燃气经营企业负责对驻村安全员进行日常管理和培训。
机构身份与职责记录
-/
def check_b321c6bf1871_47 : Rule :=
  ⟨"燃气经营企业", "对驻村安全员进行日常管理和培训", .responsible⟩
theorem rule_b321c6bf1871_47 (e : Evidence) :
    review check_b321c6bf1871_47 e = finding check_b321c6bf1871_47.role true ↔ e.sameCase = true ∧
    e.identity check_b321c6bf1871_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b321c6bf1871_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b321c6bf1871_47.office check_b321c6bf1871_47.remit = .yes :=
  seen_iff check_b321c6bf1871_47 e
example : tests check_b321c6bf1871_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
