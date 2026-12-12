import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门应当利用广播、电视、报刊、网络等加大居家养老服务宣传力度，并结合重阳节、拗九节等弘扬孝亲敬老、养老助老优秀传统文化，树立尊老助老社会风尚。
层级履行核对
-/
def check_d74f3835b931_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "利用广播、电视、报刊、网络等加大居家养老服务宣传力度，并结合重阳节、拗九节等弘扬孝亲敬老、养老助老优秀传统文化，树立尊老助老社会风尚"⟩
theorem rule_d74f3835b931_11 (e : Evidence) :
    review check_d74f3835b931_11 e = .differentLevel ↔
    (e check_d74f3835b931_11).area = .yes ∧ ∃ k, (e check_d74f3835b931_11).category = some k ∧
      k ∉ check_d74f3835b931_11.named := other_level_iff check_d74f3835b931_11 e
example : tests check_d74f3835b931_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当根据老年人口自然增长和经济社会发展水平，逐步增加居家养老基本公共服务内容，扩大服务对象范围，提高政府补贴标准。
层级履行核对
-/
def check_d74f3835b931_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据老年人口自然增长和经济社会发展水平，逐步增加居家养老基本公共服务内容，扩大服务对象范围，提高政府补贴标准"⟩
theorem rule_d74f3835b931_21 (e : Evidence) :
    review check_d74f3835b931_21 e = .differentLevel ↔
    (e check_d74f3835b931_21).area = .yes ∧ ∃ k, (e check_d74f3835b931_21).category = some k ∧
      k ∉ check_d74f3835b931_21.named := other_level_iff check_d74f3835b931_21 e
example : tests check_d74f3835b931_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第五条（节选）　县级以上地方人民政府农业农村主管部门负责乡村振兴促进工作的统筹协调、服务指导和检查推动，其他有关部门按照各自职责做好乡村振兴促进相关工作。
层级职责核对
-/
def check_08a28d5b3716_5 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业农村主管部门"), false, .assignment, "乡村振兴促进工作的统筹协调、服务指导和检查推动，其他有关部门按照各自职责做好乡村振兴促进相关工作"⟩
theorem rule_08a28d5b3716_5 (e : Evidence) :
    review check_08a28d5b3716_5 e = .differentLevel ↔
    (e check_08a28d5b3716_5).area = .yes ∧ ∃ k, (e check_08a28d5b3716_5).category = some k ∧
      k ∉ check_08a28d5b3716_5.named := other_level_iff check_08a28d5b3716_5 e
example : tests check_08a28d5b3716_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第二十一条（节选）　省、设区的市人民政府应当在财政扶持、费用减免、金融支持、公共服务等方面制定专项政策，支持中小企业创业创新发展。
层级履行核对
-/
def check_4cd3ec951b68_21 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "在财政扶持、费用减免、金融支持、公共服务等方面制定专项政策，支持中小企业创业创新发展"⟩
theorem rule_4cd3ec951b68_21 (e : Evidence) :
    review check_4cd3ec951b68_21 e = .differentLevel ↔
    (e check_4cd3ec951b68_21).area = .yes ∧ ∃ k, (e check_4cd3ec951b68_21).category = some k ∧
      k ∉ check_4cd3ec951b68_21.named := other_level_iff check_4cd3ec951b68_21 e
example : tests check_4cd3ec951b68_21 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第四十条（节选）　县级以上地方人民政府及其有关部门应当实行不动产登记、交易、税收征缴一窗受理、集成办理，推行不动产登记在线服务，简化办理环节，压缩办理时限，降低办理成本；
层级履行核对
-/
def check_4cd3ec951b68_40 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "实行不动产登记、交易、税收征缴一窗受理、集成办理，推行不动产登记在线服务，简化办理环节，压缩办理时限，降低办理成本"⟩
theorem rule_4cd3ec951b68_40 (e : Evidence) :
    review check_4cd3ec951b68_40 e = .differentLevel ↔
    (e check_4cd3ec951b68_40).area = .yes ∧ ∃ k, (e check_4cd3ec951b68_40).category = some k ∧
      k ∉ check_4cd3ec951b68_40.named := other_level_iff check_4cd3ec951b68_40 e
example : tests check_4cd3ec951b68_40 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第八条（节选）　省人民政府标准化主管部门负责组建两岸标准共通标准化技术组织，开展相关标准的技术审查、实施评估、解释宣传等工作。
层级职责核对
-/
def check_2447ad7fab9c_8 : Rule :=
  ⟨"省人民政府", [.province], (some "标准化主管部门"), false, .assignment, "组建两岸标准共通标准化技术组织，开展相关标准的技术审查、实施评估、解释宣传等工作"⟩
theorem rule_2447ad7fab9c_8 (e : Evidence) :
    review check_2447ad7fab9c_8 e = .differentLevel ↔
    (e check_2447ad7fab9c_8).area = .yes ∧ ∃ k, (e check_2447ad7fab9c_8).category = some k ∧
      k ∉ check_2447ad7fab9c_8.named := other_level_iff check_2447ad7fab9c_8 e
example : tests check_2447ad7fab9c_8 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第十三条（节选）　省、设区的市人民政府应当在本级财政年度预算中安排中小企业发展专项资金。
层级履行核对
-/
def check_26a4d8af53d9_13 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "在本级财政年度预算中安排中小企业发展专项资金"⟩
theorem rule_26a4d8af53d9_13 (e : Evidence) :
    review check_26a4d8af53d9_13 e = .differentLevel ↔
    (e check_26a4d8af53d9_13).area = .yes ∧ ∃ k, (e check_26a4d8af53d9_13).category = some k ∧
      k ∉ check_26a4d8af53d9_13.named := other_level_iff check_26a4d8af53d9_13 e
example : tests check_26a4d8af53d9_13 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第三十八条（节选）　县级以上地方人民政府体育主管部门可以结合全民健身公共服务需求，通过政府购买服务的方式，将公共体育场馆运营管理、全民健身赛事活动、运动项目普及培训等交由体育社会组织或者其他组织承担。
层级权限核对
-/
def check_5c63d7728e3c_38 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "体育主管部门"), false, .power, "结合全民健身公共服务需求，通过政府购买服务的方式，将公共体育场馆运营管理、全民健身赛事活动、运动项目普及培训等交由体育社会组织或者其他组织承担"⟩
theorem rule_5c63d7728e3c_38 (e : Evidence) :
    review check_5c63d7728e3c_38 e = .differentLevel ↔
    (e check_5c63d7728e3c_38).area = .yes ∧ ∃ k, (e check_5c63d7728e3c_38).category = some k ∧
      k ∉ check_5c63d7728e3c_38.named := other_level_iff check_5c63d7728e3c_38 e
example : tests check_5c63d7728e3c_38 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第十条（节选）　县级以上人民政府交通主管部门应当根据管理权限按照国家规定的标准在公路沿线设置公路标示、标线；
层级履行核对
-/
def check_aafcd7199ffd_10 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "交通主管部门"), false, .duty, "根据管理权限按照国家规定的标准在公路沿线设置公路标示、标线"⟩
theorem rule_aafcd7199ffd_10 (e : Evidence) :
    review check_aafcd7199ffd_10 e = .differentLevel ↔
    (e check_aafcd7199ffd_10).area = .yes ∧ ∃ k, (e check_aafcd7199ffd_10).category = some k ∧
      k ∉ check_aafcd7199ffd_10.named := other_level_iff check_aafcd7199ffd_10 e
example : tests check_aafcd7199ffd_10 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第七条（节选）　县级以上地方人民政府负责侨务工作的机构对华侨捐赠工作进行指导、管理，参与对捐赠财产的使用和管理的监督，其他有关部门依照各自职责做好华侨捐赠工作。
层级职责核对
-/
def check_6549541c9c36_7 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "侨务工作的机构对华侨捐赠工作进行指导、管理，参与对捐赠财产的使用和管理的监督，其他有关部门依照各自职责做好华侨捐赠工作"⟩
theorem rule_6549541c9c36_7 (e : Evidence) :
    review check_6549541c9c36_7 e = .differentLevel ↔
    (e check_6549541c9c36_7).area = .yes ∧ ∃ k, (e check_6549541c9c36_7).category = some k ∧
      k ∉ check_6549541c9c36_7.named := other_level_iff check_6549541c9c36_7 e
example : tests check_6549541c9c36_7 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第三十二条（节选）　县（市、区）人民政府应当对建设用地土壤污染风险管控和修复名录中暂不开发利用或者现阶段不具备修复条件的地块，划定管控区域，设立标识，发布公告，开展土壤、地表水、地下水、空气环境监测，并督促有关责任主体及时采取污染隔离阻断等风险管控措施，防止污染扩散。
层级履行核对
-/
def check_6460a94dc013_32 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "对建设用地土壤污染风险管控和修复名录中暂不开发利用或者现阶段不具备修复条件的地块，划定管控区域，设立标识，发布公告，开展土壤、地表水、地下水、空气环境监测，并督促有关责任主体及时采取污染隔离阻断等风险管控措施，防止污染扩散"⟩
theorem rule_6460a94dc013_32 (e : Evidence) :
    review check_6460a94dc013_32 e = .differentLevel ↔
    (e check_6460a94dc013_32).area = .yes ∧ ∃ k, (e check_6460a94dc013_32).category = some k ∧
      k ∉ check_6460a94dc013_32.named := other_level_iff check_6460a94dc013_32 e
example : tests check_6460a94dc013_32 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二十一条（节选）　省人民政府土地行政主管部门应当按照省人民政府的规定，将耕地开垦费及时足额拨给负责开垦耕地的单位或者个人。
层级履行核对
-/
def check_bd5961d96c6d_21 : Rule :=
  ⟨"省人民政府", [.province], (some "土地行政主管部门"), false, .duty, "按照省人民政府的规定，将耕地开垦费及时足额拨给负责开垦耕地的单位或者个人"⟩
theorem rule_bd5961d96c6d_21 (e : Evidence) :
    review check_bd5961d96c6d_21 e = .differentLevel ↔
    (e check_bd5961d96c6d_21).area = .yes ∧ ∃ k, (e check_bd5961d96c6d_21).category = some k ∧
      k ∉ check_bd5961d96c6d_21.named := other_level_iff check_bd5961d96c6d_21 e
example : tests check_bd5961d96c6d_21 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第十四条（节选）　县级以上地方人民政府应当禁止在通风廊道和主导风向的上风向布局大气重污染企业，逐步将大气重污染企业和环境风险企业搬出城市建成区和生态保护红线范围。
层级履行核对
-/
def check_451fcd34a361_14 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "禁止在通风廊道和主导风向的上风向布局大气重污染企业，逐步将大气重污染企业和环境风险企业搬出城市建成区和生态保护红线范围"⟩
theorem rule_451fcd34a361_14 (e : Evidence) :
    review check_451fcd34a361_14 e = .differentLevel ↔
    (e check_451fcd34a361_14).area = .yes ∧ ∃ k, (e check_451fcd34a361_14).category = some k ∧
      k ∉ check_451fcd34a361_14.named := other_level_iff check_451fcd34a361_14 e
example : tests check_451fcd34a361_14 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第十九条（节选）　省人民政府生态环境主管部门负责组织规划、建设与管理全省大气环境监测网络，组织开展大气环境质量和大气污染源监测。
层级职责核对
-/
def check_451fcd34a361_19 : Rule :=
  ⟨"省人民政府", [.province], (some "生态环境主管部门"), false, .assignment, "组织规划、建设与管理全省大气环境监测网络，组织开展大气环境质量和大气污染源监测"⟩
theorem rule_451fcd34a361_19 (e : Evidence) :
    review check_451fcd34a361_19 e = .differentLevel ↔
    (e check_451fcd34a361_19).area = .yes ∧ ∃ k, (e check_451fcd34a361_19).category = some k ∧
      k ∉ check_451fcd34a361_19.named := other_level_iff check_451fcd34a361_19 e
example : tests check_451fcd34a361_19 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第六十条（节选）　县级以上地方人民政府和有关部门可以联合心理卫生机构或者相关社会组织，对生产安全事故中心理健康可能受到影响的从业人员及其家属、救援人员等进行心理援助，给予人文关怀。
层级权限核对
-/
def check_9fd29a9da5cc_60 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .power, "联合心理卫生机构或者相关社会组织，对生产安全事故中心理健康可能受到影响的从业人员及其家属、救援人员等进行心理援助，给予人文关怀"⟩
theorem rule_9fd29a9da5cc_60 (e : Evidence) :
    review check_9fd29a9da5cc_60 e = .differentLevel ↔
    (e check_9fd29a9da5cc_60).area = .yes ∧ ∃ k, (e check_9fd29a9da5cc_60).category = some k ∧
      k ∉ check_9fd29a9da5cc_60.named := other_level_iff check_9fd29a9da5cc_60 e
example : tests check_9fd29a9da5cc_60 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .empowered, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第四条（节选）　县级以上地方人民政府语言文字工作委员会负责指导、协调、管理和监督本行政区域国家通用语言文字工作，其办事机构设在同级人民政府教育行政管理部门。
层级职责核对
-/
def check_7c0a4edf3beb_4 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "语言文字工作委员会"), false, .assignment, "指导、协调、管理和监督本行政区域国家通用语言文字工作，其办事机构设在同级人民政府教育行政管理部门"⟩
theorem rule_7c0a4edf3beb_4 (e : Evidence) :
    review check_7c0a4edf3beb_4 e = .differentLevel ↔
    (e check_7c0a4edf3beb_4).area = .yes ∧ ∃ k, (e check_7c0a4edf3beb_4).category = some k ∧
      k ∉ check_7c0a4edf3beb_4.named := other_level_iff check_7c0a4edf3beb_4 e
example : tests check_7c0a4edf3beb_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第四条（节选）　县级以上地方人民政府负责本行政区域内房屋使用安全管理工作的组织领导，建立房屋使用安全监督管理部门职责分工协调机制，统筹解决房屋使用安全管理中的重大问题，督促有关部门依法履行监督管理职责。
层级职责核对
-/
def check_acc8978a5a84_4 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内房屋使用安全管理工作的组织领导，建立房屋使用安全监督管理部门职责分工协调机制，统筹解决房屋使用安全管理中的重大问题，督促有关部门依法履行监督管理职责"⟩
theorem rule_acc8978a5a84_4 (e : Evidence) :
    review check_acc8978a5a84_4 e = .differentLevel ↔
    (e check_acc8978a5a84_4).area = .yes ∧ ∃ k, (e check_acc8978a5a84_4).category = some k ∧
      k ∉ check_acc8978a5a84_4.named := other_level_iff check_acc8978a5a84_4 e
example : tests check_acc8978a5a84_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第九条（节选）　乡（镇）人民政府应当对村集体管理费支出限额标准的拟订予以指导。
层级履行核对
-/
def check_a4e5b9f52cc8_9 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .duty, "对村集体管理费支出限额标准的拟订予以指导"⟩
theorem rule_a4e5b9f52cc8_9 (e : Evidence) :
    review check_a4e5b9f52cc8_9 e = .differentLevel ↔
    (e check_a4e5b9f52cc8_9).area = .yes ∧ ∃ k, (e check_a4e5b9f52cc8_9).category = some k ∧
      k ∉ check_a4e5b9f52cc8_9.named := other_level_iff check_a4e5b9f52cc8_9 e
example : tests check_a4e5b9f52cc8_9 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第三十七条（节选）　县级以上地方人民政府应当因地制宜采取有效措施，对供水管网进行更新改造，降低供水管网漏损率，提高生活用水效率；
层级履行核对
-/
def check_2cd644869775_37 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "因地制宜采取有效措施，对供水管网进行更新改造，降低供水管网漏损率，提高生活用水效率"⟩
theorem rule_2cd644869775_37 (e : Evidence) :
    review check_2cd644869775_37 e = .differentLevel ↔
    (e check_2cd644869775_37).area = .yes ∧ ∃ k, (e check_2cd644869775_37).category = some k ∧
      k ∉ check_2cd644869775_37.named := other_level_iff check_2cd644869775_37 e
example : tests check_2cd644869775_37 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第三十三条（节选）　县级以上地方人民政府应当依据本区域海洋文化资源，培育区域海洋文化创意产业，推动妈祖文化、船政文化、海丝文化等特色海洋文化资源的开发利用，支持建设具有地方特色的渔业博物馆，打造海洋特色文化品牌；
层级履行核对
-/
def check_94ce44fbded7_33 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "依据本区域海洋文化资源，培育区域海洋文化创意产业，推动妈祖文化、船政文化、海丝文化等特色海洋文化资源的开发利用，支持建设具有地方特色的渔业博物馆，打造海洋特色文化品牌"⟩
theorem rule_94ce44fbded7_33 (e : Evidence) :
    review check_94ce44fbded7_33 e = .differentLevel ↔
    (e check_94ce44fbded7_33).area = .yes ∧ ∃ k, (e check_94ce44fbded7_33).category = some k ∧
      k ∉ check_94ce44fbded7_33.named := other_level_iff check_94ce44fbded7_33 e
example : tests check_94ce44fbded7_33 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第十六条（节选）　县级以上地方人民政府林业主管部门应当指导、督促和扶持生态公益林的所有者、承包者和经营者在生态公益林经营范围内的宜林地、火烧迹地、采伐迹地等区域植树造林；
层级履行核对
-/
def check_f4396bc09c9d_16 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "林业主管部门"), false, .duty, "指导、督促和扶持生态公益林的所有者、承包者和经营者在生态公益林经营范围内的宜林地、火烧迹地、采伐迹地等区域植树造林"⟩
theorem rule_f4396bc09c9d_16 (e : Evidence) :
    review check_f4396bc09c9d_16 e = .differentLevel ↔
    (e check_f4396bc09c9d_16).area = .yes ∧ ∃ k, (e check_f4396bc09c9d_16).category = some k ∧
      k ∉ check_f4396bc09c9d_16.named := other_level_iff check_f4396bc09c9d_16 e
example : tests check_f4396bc09c9d_16 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第十五条（节选）　省人民政府生态环境主管部门负责组织规划、建设与管理全省生态环境监测网络，组织开展生态环境质量和污染源监测。
层级职责核对
-/
def check_476cf185ee3b_15 : Rule :=
  ⟨"省人民政府", [.province], (some "生态环境主管部门"), false, .assignment, "组织规划、建设与管理全省生态环境监测网络，组织开展生态环境质量和污染源监测"⟩
theorem rule_476cf185ee3b_15 (e : Evidence) :
    review check_476cf185ee3b_15 e = .differentLevel ↔
    (e check_476cf185ee3b_15).area = .yes ∧ ∃ k, (e check_476cf185ee3b_15).category = some k ∧
      k ∉ check_476cf185ee3b_15.named := other_level_iff check_476cf185ee3b_15 e
example : tests check_476cf185ee3b_15 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第七条（节选）　县级以上地方人民政府应当综合运用财政、税收、金融、产业、科技、人才等政策措施，建立政府引导、市场主导、社会参与、产学研用相结合的知识产权创新体系，创新促进知识产权转化的机制和模式，重点推动关键核心技术、原创性技术、引领性技术的知识产权创造和储备，加强高价值知识产权前瞻性布局，推进知识产权的创造和运用，促进新质生产力发展。
层级履行核对
-/
def check_1a181ee11d8c_7 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "综合运用财政、税收、金融、产业、科技、人才等政策措施，建立政府引导、市场主导、社会参与、产学研用相结合的知识产权创新体系，创新促进知识产权转化的机制和模式，重点推动关键核心技术、原创性技术、引领性技术的知识产权创造和储备，加强高价值知识产权前瞻性布局，推进知识产权的创造和运用，促进新质生产力发展"⟩
theorem rule_1a181ee11d8c_7 (e : Evidence) :
    review check_1a181ee11d8c_7 e = .differentLevel ↔
    (e check_1a181ee11d8c_7).area = .yes ∧ ∃ k, (e check_1a181ee11d8c_7).category = some k ∧
      k ∉ check_1a181ee11d8c_7.named := other_level_iff check_1a181ee11d8c_7 e
example : tests check_1a181ee11d8c_7 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第六条（节选）　省、设区的市人民政府应当建设信用信息共享平台，发挥其归集共享枢纽作用，统一归集各领域信用信息，推动实现信用信息跨地区、跨部门、跨领域互联互通、共享共用。
层级履行核对
-/
def check_57dff31da651_6 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "建设信用信息共享平台，发挥其归集共享枢纽作用，统一归集各领域信用信息，推动实现信用信息跨地区、跨部门、跨领域互联互通、共享共用"⟩
theorem rule_57dff31da651_6 (e : Evidence) :
    review check_57dff31da651_6 e = .differentLevel ↔
    (e check_57dff31da651_6).area = .yes ∧ ∃ k, (e check_57dff31da651_6).category = some k ∧
      k ∉ check_57dff31da651_6.named := other_level_iff check_57dff31da651_6 e
example : tests check_57dff31da651_6 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第三十六条（节选）　县级以上地方人民政府负责本行政区域内驻军的粮食供应保障工作，推进军粮供应军民融合发展，增强军粮供应保障能力。
层级职责核对
-/
def check_3eec6a90b5bc_36 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内驻军的粮食供应保障工作，推进军粮供应军民融合发展，增强军粮供应保障能力"⟩
theorem rule_3eec6a90b5bc_36 (e : Evidence) :
    review check_3eec6a90b5bc_36 e = .differentLevel ↔
    (e check_3eec6a90b5bc_36).area = .yes ∧ ∃ k, (e check_3eec6a90b5bc_36).category = some k ∧
      k ∉ check_3eec6a90b5bc_36.named := other_level_iff check_3eec6a90b5bc_36 e
example : tests check_3eec6a90b5bc_36 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第六条（节选）　省人民政府住房和城乡建设主管部门应当依据国家标准，结合本省实际，制定绿色建筑相关地方标准，积极培育发展团体标准，引导企业制定更高要求的企业标准。
层级履行核对
-/
def check_86fe564a3c5e_6 : Rule :=
  ⟨"省人民政府", [.province], (some "住房和城乡建设主管部门"), false, .duty, "依据国家标准，结合本省实际，制定绿色建筑相关地方标准，积极培育发展团体标准，引导企业制定更高要求的企业标准"⟩
theorem rule_86fe564a3c5e_6 (e : Evidence) :
    review check_86fe564a3c5e_6 e = .differentLevel ↔
    (e check_86fe564a3c5e_6).area = .yes ∧ ∃ k, (e check_86fe564a3c5e_6).category = some k ∧
      k ∉ check_86fe564a3c5e_6.named := other_level_iff check_86fe564a3c5e_6 e
example : tests check_86fe564a3c5e_6 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第二十四条（节选）　省人民政府住房和城乡建设主管部门应当制定、公布并及时更新推广使用、限制使用、禁止使用目录。
层级履行核对
-/
def check_86fe564a3c5e_24 : Rule :=
  ⟨"省人民政府", [.province], (some "住房和城乡建设主管部门"), false, .duty, "制定、公布并及时更新推广使用、限制使用、禁止使用目录"⟩
theorem rule_86fe564a3c5e_24 (e : Evidence) :
    review check_86fe564a3c5e_24 e = .differentLevel ↔
    (e check_86fe564a3c5e_24).area = .yes ∧ ∃ k, (e check_86fe564a3c5e_24).category = some k ∧
      k ∉ check_86fe564a3c5e_24.named := other_level_iff check_86fe564a3c5e_24 e
example : tests check_86fe564a3c5e_24 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第十三条（节选）　县级以上地方人民政府交通运输主管部门负责本行政区域交通运输领域的节能监督管理工作，实行营运车船燃料消耗量准入制度，并根据国家有关标准和规定，实施营运车船燃料消耗统计、检测，依法淘汰高耗能的营运车船，推广节能环保型运输装备。
层级职责核对
-/
def check_d3d7983851b4_13 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "交通运输主管部门"), false, .assignment, "本行政区域交通运输领域的节能监督管理工作，实行营运车船燃料消耗量准入制度，并根据国家有关标准和规定，实施营运车船燃料消耗统计、检测，依法淘汰高耗能的营运车船，推广节能环保型运输装备"⟩
theorem rule_d3d7983851b4_13 (e : Evidence) :
    review check_d3d7983851b4_13 e = .differentLevel ↔
    (e check_d3d7983851b4_13).area = .yes ∧ ∃ k, (e check_d3d7983851b4_13).category = some k ∧
      k ∉ check_d3d7983851b4_13.named := other_level_iff check_d3d7983851b4_13 e
example : tests check_d3d7983851b4_13 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第五条（节选）　县级以上地方人民政府负责综合协调行政执法的部门负责本行政区域内行政执法的指导、协调和监督的具体工作。
层级职责核对
-/
def check_10af3cef6da8_5 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "综合协调行政执法的部门负责本行政区域内行政执法的指导、协调和监督的具体工作"⟩
theorem rule_10af3cef6da8_5 (e : Evidence) :
    review check_10af3cef6da8_5 e = .differentLevel ↔
    (e check_10af3cef6da8_5).area = .yes ∧ ∃ k, (e check_10af3cef6da8_5).category = some k ∧
      k ∉ check_10af3cef6da8_5.named := other_level_iff check_10af3cef6da8_5 e
example : tests check_10af3cef6da8_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第三条（节选）　市、县人民政府应当根据有关法律、法规，结合本行政区域城市、乡镇、村庄规划的编制和实施情况，根据违法建筑的产生时间、性质和当地人均居住面积等具体情况，对城镇和乡村违法建筑，分别制定认定标准，实行分类处置，向社会公布，并报上一级人民政府备案。
层级履行核对
-/
def check_bb9214469b24_3 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "根据有关法律、法规，结合本行政区域城市、乡镇、村庄规划的编制和实施情况，根据违法建筑的产生时间、性质和当地人均居住面积等具体情况，对城镇和乡村违法建筑，分别制定认定标准，实行分类处置，向社会公布，并报上一级人民政府备案"⟩
theorem rule_bb9214469b24_3 (e : Evidence) :
    review check_bb9214469b24_3 e = .differentLevel ↔
    (e check_bb9214469b24_3).area = .yes ∧ ∃ k, (e check_bb9214469b24_3).category = some k ∧
      k ∉ check_bb9214469b24_3.named := other_level_iff check_bb9214469b24_3 e
example : tests check_bb9214469b24_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第二十四条（节选）　县级以上地方人民政府负责管理地震工作的部门或者机构负责本行政区域内建设工程地震安全性评价的监督管理工作。
层级职责核对
-/
def check_184ed64d7549_24 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "管理地震工作的部门或者机构负责本行政区域内建设工程地震安全性评价的监督管理工作"⟩
theorem rule_184ed64d7549_24 (e : Evidence) :
    review check_184ed64d7549_24 e = .differentLevel ↔
    (e check_184ed64d7549_24).area = .yes ∧ ∃ k, (e check_184ed64d7549_24).category = some k ∧
      k ∉ check_184ed64d7549_24.named := other_level_iff check_184ed64d7549_24 e
example : tests check_184ed64d7549_24 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第二十九条（节选）　县级以上地方人民政府财政部门应当在本级人大常委会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人大财经委，进行初步审查；
层级履行核对
-/
def check_d4eef2272051_29 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .duty, "在本级人大常委会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人大财经委，进行初步审查"⟩
theorem rule_d4eef2272051_29 (e : Evidence) :
    review check_d4eef2272051_29 e = .differentLevel ↔
    (e check_d4eef2272051_29).area = .yes ∧ ∃ k, (e check_d4eef2272051_29).category = some k ∧
      k ∉ check_d4eef2272051_29.named := other_level_iff check_d4eef2272051_29 e
example : tests check_d4eef2272051_29 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第三十四条（节选）　县级以上地方人民政府财政部门应当在本级人大常委会举行会议审查和批准本级决算草案的三十日前，将上一年度本级决算草案送交本级人大财经委进行初步审查；
层级履行核对
-/
def check_d4eef2272051_34 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "财政部门"), false, .duty, "在本级人大常委会举行会议审查和批准本级决算草案的三十日前，将上一年度本级决算草案送交本级人大财经委进行初步审查"⟩
theorem rule_d4eef2272051_34 (e : Evidence) :
    review check_d4eef2272051_34 e = .differentLevel ↔
    (e check_d4eef2272051_34).area = .yes ∧ ∃ k, (e check_d4eef2272051_34).category = some k ∧
      k ∉ check_d4eef2272051_34.named := other_level_iff check_d4eef2272051_34 e
example : tests check_d4eef2272051_34 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第五条（节选）　县级以上地方人民政府人力资源社会保障行政部门负责组织、指导、协调本行政区域内的促进就业工作，研究制定就业促进政策，督促落实促进就业工作目标任务。
层级职责核对
-/
def check_b5b6bf305be7_5 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "人力资源社会保障行政部门"), false, .assignment, "组织、指导、协调本行政区域内的促进就业工作，研究制定就业促进政策，督促落实促进就业工作目标任务"⟩
theorem rule_b5b6bf305be7_5 (e : Evidence) :
    review check_b5b6bf305be7_5 e = .differentLevel ↔
    (e check_b5b6bf305be7_5).area = .yes ∧ ∃ k, (e check_b5b6bf305be7_5).category = some k ∧
      k ∉ check_b5b6bf305be7_5.named := other_level_iff check_b5b6bf305be7_5 e
example : tests check_b5b6bf305be7_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
