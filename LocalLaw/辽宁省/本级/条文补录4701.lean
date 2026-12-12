import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
原文节选
第七条（节选）　市、县人民政府应当根据实际情况，在本级财政预算中安排扶持中小企业发展专项资金。
层级履行核对
-/
def check_4a38d5e67beb_7 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "根据实际情况，在本级财政预算中安排扶持中小企业发展专项资金"⟩
theorem rule_4a38d5e67beb_7 (e : Evidence) :
    review check_4a38d5e67beb_7 e = .differentLevel ↔
    (e check_4a38d5e67beb_7).area = .yes ∧ ∃ k, (e check_4a38d5e67beb_7).category = some k ∧
      k ∉ check_4a38d5e67beb_7.named := other_level_iff check_4a38d5e67beb_7 e
example : tests check_4a38d5e67beb_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第十九条（节选）　市、县人民政府应当有计划地建设公共体育设施，完善各级全民健身设施网络。
层级履行核对
-/
def check_8524f5f043c9_19 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "有计划地建设公共体育设施，完善各级全民健身设施网络"⟩
theorem rule_8524f5f043c9_19 (e : Evidence) :
    review check_8524f5f043c9_19 e = .differentLevel ↔
    (e check_8524f5f043c9_19).area = .yes ∧ ∃ k, (e check_8524f5f043c9_19).category = some k ∧
      k ∉ check_8524f5f043c9_19.named := other_level_iff check_8524f5f043c9_19 e
example : tests check_8524f5f043c9_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第三十五条（节选）　市、县人民政府应当增加城市老旧供热管网改造和建筑节能改造的资金投入，确保供热设施正常运行，提高供热质量和效率。
层级履行核对
-/
def check_0020b69fd860_35 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "增加城市老旧供热管网改造和建筑节能改造的资金投入，确保供热设施正常运行，提高供热质量和效率"⟩
theorem rule_0020b69fd860_35 (e : Evidence) :
    review check_0020b69fd860_35 e = .differentLevel ↔
    (e check_0020b69fd860_35).area = .yes ∧ ∃ k, (e check_0020b69fd860_35).category = some k ∧
      k ∉ check_0020b69fd860_35.named := other_level_iff check_0020b69fd860_35 e
example : tests check_0020b69fd860_35 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第十六条（节选）　市、县人民政府应当组织城市更新主管部门和自然资源、工业和信息化、商务等有关部门优化配置各类闲置或者低效空间资源，充分推动开发区（园区）闲置厂房转型升级。
层级履行核对
-/
def check_5989b6e871b5_16 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "组织城市更新主管部门和自然资源、工业和信息化、商务等有关部门优化配置各类闲置或者低效空间资源，充分推动开发区（园区）闲置厂房转型升级"⟩
theorem rule_5989b6e871b5_16 (e : Evidence) :
    review check_5989b6e871b5_16 e = .differentLevel ↔
    (e check_5989b6e871b5_16).area = .yes ∧ ∃ k, (e check_5989b6e871b5_16).category = some k ∧
      k ∉ check_5989b6e871b5_16.named := other_level_iff check_5989b6e871b5_16 e
example : tests check_5989b6e871b5_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第二十二条（节选）　市、县人民政府应当依法对严重污染大气环境的工艺、设备和产品实行淘汰制度。
层级履行核对
-/
def check_c35d5f74b45e_22 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "依法对严重污染大气环境的工艺、设备和产品实行淘汰制度"⟩
theorem rule_c35d5f74b45e_22 (e : Evidence) :
    review check_c35d5f74b45e_22 e = .differentLevel ↔
    (e check_c35d5f74b45e_22).area = .yes ∧ ∃ k, (e check_c35d5f74b45e_22).category = some k ∧
      k ∉ check_c35d5f74b45e_22.named := other_level_iff check_c35d5f74b45e_22 e
example : tests check_c35d5f74b45e_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第九条（节选）　市、县人民政府应当保障城镇住宅小区同步配套建设幼儿园。
层级履行核对
-/
def check_c9f258317277_9 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "保障城镇住宅小区同步配套建设幼儿园"⟩
theorem rule_c9f258317277_9 (e : Evidence) :
    review check_c9f258317277_9 e = .differentLevel ↔
    (e check_c9f258317277_9).area = .yes ∧ ∃ k, (e check_c9f258317277_9).category = some k ∧
      k ∉ check_c9f258317277_9.named := other_level_iff check_c9f258317277_9 e
example : tests check_c9f258317277_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第八条（节选）　市、县（区）人民政府负责组织实施土地整治，通过土地整理、复垦、开发等推进高标准农田建设，增加耕地数量、提升耕地质量。
层级职责核对
-/
def check_95eea9813571_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "组织实施土地整治，通过土地整理、复垦、开发等推进高标准农田建设，增加耕地数量、提升耕地质量"⟩
theorem rule_95eea9813571_8 (e : Evidence) :
    review check_95eea9813571_8 e = .differentLevel ↔
    (e check_95eea9813571_8).area = .yes ∧ ∃ k, (e check_95eea9813571_8).category = some k ∧
      k ∉ check_95eea9813571_8.named := other_level_iff check_95eea9813571_8 e
example : tests check_95eea9813571_8 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第十七条（节选）　省、市人民政府应当帮助自治县发展交通事业。
层级履行核对
-/
def check_4d8ffbd0de34_17 : Rule :=
  ⟨"省、市人民政府", [.province, .city], none, false, .duty, "帮助自治县发展交通事业"⟩
theorem rule_4d8ffbd0de34_17 (e : Evidence) :
    review check_4d8ffbd0de34_17 e = .differentLevel ↔
    (e check_4d8ffbd0de34_17).area = .yes ∧ ∃ k, (e check_4d8ffbd0de34_17).category = some k ∧
      k ∉ check_4d8ffbd0de34_17.named := other_level_iff check_4d8ffbd0de34_17 e
example : tests check_4d8ffbd0de34_17 =
    [.fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第七条（节选）　市、县人民政府应当鼓励、支持和引导巡游车运营服务经营者、行业协会与驾驶员、工会组织平等协商，根据经营成本、运价变化等因素，合理确定并动态调整巡游车承包费标准或者定额任务。
层级履行核对
-/
def check_88b55be550a7_7 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "鼓励、支持和引导巡游车运营服务经营者、行业协会与驾驶员、工会组织平等协商，根据经营成本、运价变化等因素，合理确定并动态调整巡游车承包费标准或者定额任务"⟩
theorem rule_88b55be550a7_7 (e : Evidence) :
    review check_88b55be550a7_7 e = .differentLevel ↔
    (e check_88b55be550a7_7).area = .yes ∧ ∃ k, (e check_88b55be550a7_7).category = some k ∧
      k ∉ check_88b55be550a7_7.named := other_level_iff check_88b55be550a7_7 e
example : tests check_88b55be550a7_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽宁省机动车污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a
原文节选
第十二条（节选）　市人民政府可以根据本行政区域大气环境质量状况和机动车污染物排放程度，划定禁止或者限制机动车行驶的区域、时段和车型，设置显著警示标志，向社会公告。
层级权限核对
-/
def check_0d77b392756f_12 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据本行政区域大气环境质量状况和机动车污染物排放程度，划定禁止或者限制机动车行驶的区域、时段和车型，设置显著警示标志，向社会公告"⟩
theorem rule_0d77b392756f_12 (e : Evidence) :
    review check_0d77b392756f_12 e = .differentLevel ↔
    (e check_0d77b392756f_12).area = .yes ∧ ∃ k, (e check_0d77b392756f_12).category = some k ∧
      k ∉ check_0d77b392756f_12.named := other_level_iff check_0d77b392756f_12 e
example : tests check_0d77b392756f_12 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第五条（节选）　市、县人民政府应当结合本行政区具有清真饮食习惯的少数民族人员生活需要，在生产、经营选址、网点布局等方面扶持清真食品行业的发展，并根据国家有关储备制度的规定，组织商务、民族事务等有关行政部门建立清真肉类食品定额储备制度。
层级履行核对
-/
def check_1fad915e71b0_5 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "结合本行政区具有清真饮食习惯的少数民族人员生活需要，在生产、经营选址、网点布局等方面扶持清真食品行业的发展，并根据国家有关储备制度的规定，组织商务、民族事务等有关行政部门建立清真肉类食品定额储备制度"⟩
theorem rule_1fad915e71b0_5 (e : Evidence) :
    review check_1fad915e71b0_5 e = .differentLevel ↔
    (e check_1fad915e71b0_5).area = .yes ∧ ∃ k, (e check_1fad915e71b0_5).category = some k ∧
      k ∉ check_1fad915e71b0_5.named := other_level_iff check_1fad915e71b0_5 e
example : tests check_1fad915e71b0_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第三十二条（节选）　市人民政府应当对财政补贴给予必要的保障。
层级履行核对
-/
def check_8c9a21e0286c_32 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "对财政补贴给予必要的保障"⟩
theorem rule_8c9a21e0286c_32 (e : Evidence) :
    review check_8c9a21e0286c_32 e = .differentLevel ↔
    (e check_8c9a21e0286c_32).area = .yes ∧ ∃ k, (e check_8c9a21e0286c_32).category = some k ∧
      k ∉ check_8c9a21e0286c_32.named := other_level_iff check_8c9a21e0286c_32 e
example : tests check_8c9a21e0286c_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第十一条（节选）　省人民政府应当落实黑土地监测制度，根据国家要求做好黑土地质量监测网络建设工作，加强对黑土地土壤性状、黑土层厚度、水蚀、风蚀、养分、灌溉水质、土壤污染等情况的常态化监测，建立黑土地资源数据库和黑土地状况预警机制，加强黑土地资源管理数字化建设，实行动态管理、精确管理，实现信息共享。
层级履行核对
-/
def check_84b33b841b09_11 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "落实黑土地监测制度，根据国家要求做好黑土地质量监测网络建设工作，加强对黑土地土壤性状、黑土层厚度、水蚀、风蚀、养分、灌溉水质、土壤污染等情况的常态化监测，建立黑土地资源数据库和黑土地状况预警机制，加强黑土地资源管理数字化建设，实行动态管理、精确管理，实现信息共享"⟩
theorem rule_84b33b841b09_11 (e : Evidence) :
    review check_84b33b841b09_11 e = .differentLevel ↔
    (e check_84b33b841b09_11).area = .yes ∧ ∃ k, (e check_84b33b841b09_11).category = some k ∧
      k ∉ check_84b33b841b09_11.named := other_level_iff check_84b33b841b09_11 e
example : tests check_84b33b841b09_11 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
