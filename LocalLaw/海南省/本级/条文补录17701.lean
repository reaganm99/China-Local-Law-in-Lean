import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第十四条（节选）　社会保险行政部门、失业保险经办机构、社会保险费征收机构有权核查用人单位的从业人员名册、工资发放表、财务会计账册等有关资料，但应当为用人单位保密。
相邻行为分别核对权利与义务
-/
def check_5be887f8ce9a_14 : Rule :=
  ⟨⟨"社会保险行政部门、失业保险经办机构、社会保险费征收机构", .right, "核查用人单位的从业人员名册、工资发放表、财务会计账册等有关资料"⟩, ⟨"但", .duty, "为用人单位保密"⟩⟩
theorem rule_5be887f8ce9a_14 (a b : Evidence) :
    review check_5be887f8ce9a_14 a b =
      (interpret check_5be887f8ce9a_14.first.mode .yes, interpret check_5be887f8ce9a_14.second.mode .yes) ↔
      (a.applies check_5be887f8ce9a_14.first = .yes ∧ a.occurrence check_5be887f8ce9a_14.first = .yes) ∧
      (b.applies check_5be887f8ce9a_14.second = .yes ∧ b.occurrence check_5be887f8ce9a_14.second = .yes) :=
  review_iff check_5be887f8ce9a_14 a b
example : tests check_5be887f8ce9a_14 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第十二条（节选）　对违反学校制度的学生，学校应当给予批评教育，帮助其改正错误，不得责令学生退学或者开除学生。
相邻行为分别核对义务与禁止
-/
def check_ad1ec645f7f7_12 : Rule :=
  ⟨⟨"对违反学校制度的学生，学校", .duty, "给予批评教育，帮助其改正错误"⟩, ⟨"", .ban, "责令学生退学或者开除学生"⟩⟩
theorem rule_ad1ec645f7f7_12 (a b : Evidence) :
    review check_ad1ec645f7f7_12 a b =
      (interpret check_ad1ec645f7f7_12.first.mode .yes, interpret check_ad1ec645f7f7_12.second.mode .yes) ↔
      (a.applies check_ad1ec645f7f7_12.first = .yes ∧ a.occurrence check_ad1ec645f7f7_12.first = .yes) ∧
      (b.applies check_ad1ec645f7f7_12.second = .yes ∧ b.occurrence check_ad1ec645f7f7_12.second = .yes) :=
  review_iff check_ad1ec645f7f7_12 a b
example : tests check_ad1ec645f7f7_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第十五条（节选）　对于报考艰苦行业（工种）和农业专业的考生，可以适当放宽入学条件，中等职业教育的部分专业经学校主管部门批准，学生可以凭初中毕业证书免试入学。
相邻行为分别核对可选行为与可选行为
-/
def check_467d15cffff0_15 : Rule :=
  ⟨⟨"对于报考艰苦行业（工种）和农业专业的考生，", .option, "适当放宽入学条件，中等职业教育的部分专业经学校主管部门批准"⟩, ⟨"学生", .option, "凭初中毕业证书免试入学"⟩⟩
theorem rule_467d15cffff0_15 (a b : Evidence) :
    review check_467d15cffff0_15 a b =
      (interpret check_467d15cffff0_15.first.mode .yes, interpret check_467d15cffff0_15.second.mode .yes) ↔
      (a.applies check_467d15cffff0_15.first = .yes ∧ a.occurrence check_467d15cffff0_15.first = .yes) ∧
      (b.applies check_467d15cffff0_15.second = .yes ∧ b.occurrence check_467d15cffff0_15.second = .yes) :=
  review_iff check_467d15cffff0_15 a b
example : tests check_467d15cffff0_15 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《海南省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b349a0095c1b
原文节选
第十四条（节选）　本省各级文物、公安、海洋和渔业监察、综合行政执法等部门和海警、海事等海上执法机构发现涉及水下文物违法犯罪行为的，应当依法采取必要措施，并及时通报文物所在地市、县（区）、自治县人民政府文物行政部门，所在地市、县（区）、自治县人民政府文物行政部门应当采取保护措施，并报告上一级人民政府文物行政部门。
相邻行为分别核对义务与义务
-/
def check_de2f62edfbfe_14 : Rule :=
  ⟨⟨"本省各级文物、公安、海洋和渔业监察、综合行政执法等部门和海警、海事等海上执法机构发现涉及水下文物违法犯罪行为的，", .duty, "依法采取必要措施，并及时通报文物所在地市、县（区）、自治县人民政府文物行政部门"⟩, ⟨"所在地市、县（区）、自治县人民政府文物行政部门", .duty, "采取保护措施，并报告上一级人民政府文物行政部门"⟩⟩
theorem rule_de2f62edfbfe_14 (a b : Evidence) :
    review check_de2f62edfbfe_14 a b =
      (interpret check_de2f62edfbfe_14.first.mode .yes, interpret check_de2f62edfbfe_14.second.mode .yes) ↔
      (a.applies check_de2f62edfbfe_14.first = .yes ∧ a.occurrence check_de2f62edfbfe_14.first = .yes) ∧
      (b.applies check_de2f62edfbfe_14.second = .yes ∧ b.occurrence check_de2f62edfbfe_14.second = .yes) :=
  review_iff check_de2f62edfbfe_14 a b
example : tests check_de2f62edfbfe_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第十八条（节选）　旅游景区经营者对可能危及旅游者人身、财产安全的旅游事项，应当以明示的方式事先向旅游者作出真实的说明和明确的警示，提出应当具备的身体条件及其他相关条件要求，并进行相应的安全培训。
相邻行为分别核对义务与义务
-/
def check_1b2cdf90fd3b_18 : Rule :=
  ⟨⟨"旅游景区经营者对可能危及旅游者人身、财产安全的旅游事项，", .duty, "以明示的方式事先向旅游者作出真实的说明和明确的警示"⟩, ⟨"提出", .duty, "具备的身体条件及其他相关条件要求，并进行相应的安全培训"⟩⟩
theorem rule_1b2cdf90fd3b_18 (a b : Evidence) :
    review check_1b2cdf90fd3b_18 a b =
      (interpret check_1b2cdf90fd3b_18.first.mode .yes, interpret check_1b2cdf90fd3b_18.second.mode .yes) ↔
      (a.applies check_1b2cdf90fd3b_18.first = .yes ∧ a.occurrence check_1b2cdf90fd3b_18.first = .yes) ∧
      (b.applies check_1b2cdf90fd3b_18.second = .yes ∧ b.occurrence check_1b2cdf90fd3b_18.second = .yes) :=
  review_iff check_1b2cdf90fd3b_18 a b
example : tests check_1b2cdf90fd3b_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第四十条（节选）　对电磁环境保护区内被保护的无线电台（站）造成有害干扰的无线电发射设备或者可以辐射无线电波的非无线电设备，设备所有者或者使用者应当停止使用。
相邻行为分别核对可选行为与义务
-/
def check_f42452526143_40 : Rule :=
  ⟨⟨"对电磁环境保护区内被保护的无线电台（站）造成有害干扰的无线电发射设备或者", .option, "辐射无线电波的非无线电设备"⟩, ⟨"设备所有者或者使用者", .duty, "停止使用"⟩⟩
theorem rule_f42452526143_40 (a b : Evidence) :
    review check_f42452526143_40 a b =
      (interpret check_f42452526143_40.first.mode .yes, interpret check_f42452526143_40.second.mode .yes) ↔
      (a.applies check_f42452526143_40.first = .yes ∧ a.occurrence check_f42452526143_40.first = .yes) ∧
      (b.applies check_f42452526143_40.second = .yes ∧ b.occurrence check_f42452526143_40.second = .yes) :=
  review_iff check_f42452526143_40 a b
example : tests check_f42452526143_40 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第三十六条（节选）　公安边防机关实施边防治安管理时，有权向有关单位和个人调查出海船舶和人员的有关情况，有关单位和个人应当如实提供相关资料及证明文件。
相邻行为分别核对权利与义务
-/
def check_6ac0902661c9_36 : Rule :=
  ⟨⟨"公安边防机关实施边防治安管理时，", .right, "向有关单位和个人调查出海船舶和人员的有关情况"⟩, ⟨"有关单位和个人", .duty, "如实提供相关资料及证明文件"⟩⟩
theorem rule_6ac0902661c9_36 (a b : Evidence) :
    review check_6ac0902661c9_36 a b =
      (interpret check_6ac0902661c9_36.first.mode .yes, interpret check_6ac0902661c9_36.second.mode .yes) ↔
      (a.applies check_6ac0902661c9_36.first = .yes ∧ a.occurrence check_6ac0902661c9_36.first = .yes) ∧
      (b.applies check_6ac0902661c9_36.second = .yes ∧ b.occurrence check_6ac0902661c9_36.second = .yes) :=
  review_iff check_6ac0902661c9_36 a b
example : tests check_6ac0902661c9_36 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第四十七条（节选）　外国船舶及其人员有本条例第三十一条规定情形之一的，公安边防机关可以依法采取登临，检查，扣押，驱逐，令其停航、改航、返航等措施予以处置，可以收缴作案船舶或者附属通航设备等工具，并依照《中华人民共和国治安管理处罚法》、《中华人民共和国出境入境管理法》等有关法律、法规追究其法律责任。
相邻行为分别核对可选行为与可选行为
-/
def check_6ac0902661c9_47 : Rule :=
  ⟨⟨"外国船舶及其人员有本条例第三十一条规定情形之一的，公安边防机关", .option, "依法采取登临，检查，扣押，驱逐，令其停航、改航、返航等措施予以处置"⟩, ⟨"", .option, "收缴作案船舶或者附属通航设备等工具，并依照《中华人民共和国治安管理处罚法》、《中华人民共和国出境入境管理法》等有关法律、法规追究其法律责任"⟩⟩
theorem rule_6ac0902661c9_47 (a b : Evidence) :
    review check_6ac0902661c9_47 a b =
      (interpret check_6ac0902661c9_47.first.mode .yes, interpret check_6ac0902661c9_47.second.mode .yes) ↔
      (a.applies check_6ac0902661c9_47.first = .yes ∧ a.occurrence check_6ac0902661c9_47.first = .yes) ∧
      (b.applies check_6ac0902661c9_47.second = .yes ∧ b.occurrence check_6ac0902661c9_47.second = .yes) :=
  review_iff check_6ac0902661c9_47 a b
example : tests check_6ac0902661c9_47 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第二十五条（节选）　违反国家或者本省有关规定实施行政检查的，企业有权拒绝接受检查，可以通过海南省12345政务服务便民热线等途径投诉举报。
相邻行为分别核对权利与可选行为
-/
def check_ea681ae97780_25 : Rule :=
  ⟨⟨"违反国家或者本省有关规定实施行政检查的，企业", .right, "拒绝接受检查"⟩, ⟨"", .option, "通过海南省12345政务服务便民热线等途径投诉举报"⟩⟩
theorem rule_ea681ae97780_25 (a b : Evidence) :
    review check_ea681ae97780_25 a b =
      (interpret check_ea681ae97780_25.first.mode .yes, interpret check_ea681ae97780_25.second.mode .yes) ↔
      (a.applies check_ea681ae97780_25.first = .yes ∧ a.occurrence check_ea681ae97780_25.first = .yes) ∧
      (b.applies check_ea681ae97780_25.second = .yes ∧ b.occurrence check_ea681ae97780_25.second = .yes) :=
  review_iff check_ea681ae97780_25 a b
example : tests check_ea681ae97780_25 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第三十四条（节选）　船舶检验、维修和物料供应的相关人员可以在国际船舶办理进口岸手续前上船开展服务，但应当提前取得相关口岸检查机关许可。
相邻行为分别核对可选行为与义务
-/
def check_b4a055744cc3_34 : Rule :=
  ⟨⟨"船舶检验、维修和物料供应的相关人员", .option, "在国际船舶办理进口岸手续前上船开展服务"⟩, ⟨"但", .duty, "提前取得相关口岸检查机关许可"⟩⟩
theorem rule_b4a055744cc3_34 (a b : Evidence) :
    review check_b4a055744cc3_34 a b =
      (interpret check_b4a055744cc3_34.first.mode .yes, interpret check_b4a055744cc3_34.second.mode .yes) ↔
      (a.applies check_b4a055744cc3_34.first = .yes ∧ a.occurrence check_b4a055744cc3_34.first = .yes) ∧
      (b.applies check_b4a055744cc3_34.second = .yes ∧ b.occurrence check_b4a055744cc3_34.second = .yes) :=
  review_iff check_b4a055744cc3_34 a b
example : tests check_b4a055744cc3_34 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
