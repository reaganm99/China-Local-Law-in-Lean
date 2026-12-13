import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第二条（节选）　县级以上人民政府农业农村、林业主管部门分别主管本行政区域内农作物种子和林木种子工作。
明示公共机构与工作事项核对
-/
def check_9e61bd5e16bb_2 : Rule :=
  ⟨"县级以上人民政府农业农村、林业主管部门", "分别主管本行政区域内农作物种子和林木种子工作", .responsible⟩
theorem rule_9e61bd5e16bb_2 (e : Evidence) :
    review check_9e61bd5e16bb_2 e = finding check_9e61bd5e16bb_2.role true ↔ e.sameCase = true ∧
    e.identity check_9e61bd5e16bb_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e61bd5e16bb_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e61bd5e16bb_2.office check_9e61bd5e16bb_2.remit = .yes :=
  seen_iff check_9e61bd5e16bb_2 e
example : tests check_9e61bd5e16bb_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第十六条（节选）　县级以上人民政府卫生健康部门负责精神卫生专业机构建设和专业人员教育培训，加强学生心理健康医疗资源供给，完善医疗机构和心理咨询机构学生心理健康服务标准规范，普及心理健康和精神卫生知识，为促进学生心理健康提供专业指导。
明示公共机构与工作事项核对
-/
def check_f33475c3527e_16 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", "负责精神卫生专业机构建设和专业人员教育培训，加强学生心理健康医疗资源供给，完善医疗机构和心理咨询机构学生心理健康服务标准规范，普及心理健康和精神卫生知识，为促进学生心理健康提供专业指导", .responsible⟩
theorem rule_f33475c3527e_16 (e : Evidence) :
    review check_f33475c3527e_16 e = finding check_f33475c3527e_16.role true ↔ e.sameCase = true ∧
    e.identity check_f33475c3527e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f33475c3527e_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f33475c3527e_16.office check_f33475c3527e_16.remit = .yes :=
  seen_iff check_f33475c3527e_16 e
example : tests check_f33475c3527e_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文节选
第二条（节选）　县级人大常委会街道工作委员会（以下简称人大街道工委）是县级人大常委会依法在街道设立的工作机构。
明示公共机构与工作事项核对
-/
def check_40e638a27259_2 : Rule :=
  ⟨"县级人大常委会街道工作委员会（以下简称人大街道工委）是县级人大常委会", "依法在街道设立的工作机构", .responsible⟩
theorem rule_40e638a27259_2 (e : Evidence) :
    review check_40e638a27259_2 e = finding check_40e638a27259_2.role true ↔ e.sameCase = true ∧
    e.identity check_40e638a27259_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_40e638a27259_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_40e638a27259_2.office check_40e638a27259_2.remit = .yes :=
  seen_iff check_40e638a27259_2 e
example : tests check_40e638a27259_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第四条（节选）　县级以上人民代表大会常务委员会按照民主集中制的原则，集体行使监督职权。
明示公共机构与工作事项核对
-/
def check_937e2cef25da_4 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "按照民主集中制的原则，集体行使监督职权", .responsible⟩
theorem rule_937e2cef25da_4 (e : Evidence) :
    review check_937e2cef25da_4 e = finding check_937e2cef25da_4.role true ↔ e.sameCase = true ∧
    e.identity check_937e2cef25da_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_937e2cef25da_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_937e2cef25da_4.office check_937e2cef25da_4.remit = .yes :=
  seen_iff check_937e2cef25da_4 e
example : tests check_937e2cef25da_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第八条（节选）　省、设区的市、自治州的人民代表大会常务委员会指导本行政区域内县级以下人民代表大会代表的选举工作。
明示公共机构与工作事项核对
-/
def check_27397d0c188a_8 : Rule :=
  ⟨"省、设区的市、自治州的人民代表大会常务委员会", "指导本行政区域内县级以下人民代表大会代表的选举工作", .responsible⟩
theorem rule_27397d0c188a_8 (e : Evidence) :
    review check_27397d0c188a_8 e = finding check_27397d0c188a_8.role true ↔ e.sameCase = true ∧
    e.identity check_27397d0c188a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27397d0c188a_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27397d0c188a_8.office check_27397d0c188a_8.remit = .yes :=
  seen_iff check_27397d0c188a_8 e
example : tests check_27397d0c188a_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第四十一条（节选）　县级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_27397d0c188a_41 : Rule :=
  ⟨"县级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_27397d0c188a_41 (e : Evidence) :
    review check_27397d0c188a_41 e = finding check_27397d0c188a_41.role true ↔ e.sameCase = true ∧
    e.identity check_27397d0c188a_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27397d0c188a_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27397d0c188a_41.office check_27397d0c188a_41.remit = .yes :=
  seen_iff check_27397d0c188a_41 e
example : tests check_27397d0c188a_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第二十二条（节选）　县级以上人民政府地质环境主管部门会同有关部门结合地质环境状况开展本行政区域内的地质灾害调查，做好重点领域专项地质灾害调查和重要领域、重要隐患点地质灾害勘查工作，建立地质灾害变更调查和隐患核销制度，及时更新地质灾害数据资料和信息。
明示公共机构与工作事项核对
-/
def check_d18d4c4b1a83_22 : Rule :=
  ⟨"县级以上人民政府地质环境主管部门", "会同有关部门结合地质环境状况开展本行政区域内的地质灾害调查，做好重点领域专项地质灾害调查和重要领域、重要隐患点地质灾害勘查工作，建立地质灾害变更调查和隐患核销制度，及时更新地质灾害数据资料和信息", .responsible⟩
theorem rule_d18d4c4b1a83_22 (e : Evidence) :
    review check_d18d4c4b1a83_22 e = finding check_d18d4c4b1a83_22.role true ↔ e.sameCase = true ∧
    e.identity check_d18d4c4b1a83_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d18d4c4b1a83_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d18d4c4b1a83_22.office check_d18d4c4b1a83_22.remit = .yes :=
  seen_iff check_d18d4c4b1a83_22 e
example : tests check_d18d4c4b1a83_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第六条（节选）　县级以上人民政府或者农业技术推广行政部门对在农业技术推广工作中取得显著成绩，获得较大的经济效益、社会效益、生态效益的单位的个人，给予表彰和奖励。
明示公共机构与工作事项核对
-/
def check_0850954ee4bd_6 : Rule :=
  ⟨"县级以上人民政府或者农业技术推广行政部门", "对在农业技术推广工作中取得显著成绩，获得较大的经济效益、社会效益、生态效益的单位的个人，给予表彰和奖励", .responsible⟩
theorem rule_0850954ee4bd_6 (e : Evidence) :
    review check_0850954ee4bd_6 e = finding check_0850954ee4bd_6.role true ↔ e.sameCase = true ∧
    e.identity check_0850954ee4bd_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0850954ee4bd_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0850954ee4bd_6.office check_0850954ee4bd_6.remit = .yes :=
  seen_iff check_0850954ee4bd_6 e
example : tests check_0850954ee4bd_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第六十六条（节选）　农业农村主管部门对上路行驶的拖拉机按照本办法第八条第一款、第二款和第十条的规定行使公安机关交通管理部门的相应职权，承担相应责任。
明示公共机构与工作事项核对
-/
def check_bd2f37a387fe_66 : Rule :=
  ⟨"农业农村主管部门", "对上路行驶的拖拉机按照本办法第八条第一款、第二款和第十条的规定行使公安机关交通管理部门的相应职权，承担相应责任", .responsible⟩
theorem rule_bd2f37a387fe_66 (e : Evidence) :
    review check_bd2f37a387fe_66 e = finding check_bd2f37a387fe_66.role true ↔ e.sameCase = true ∧
    e.identity check_bd2f37a387fe_66.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd2f37a387fe_66.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd2f37a387fe_66.office check_bd2f37a387fe_66.remit = .yes :=
  seen_iff check_bd2f37a387fe_66 e
example : tests check_bd2f37a387fe_66 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第三条（节选）　县级以上人民政府安全生产监督管理部门依法对建设工程安全生产实施综合监督管理。
明示公共机构与工作事项核对
-/
def check_c7d028f60503_3 : Rule :=
  ⟨"县级以上人民政府安全生产监督管理部门", "依法对建设工程安全生产实施综合监督管理", .responsible⟩
theorem rule_c7d028f60503_3 (e : Evidence) :
    review check_c7d028f60503_3 e = finding check_c7d028f60503_3.role true ↔ e.sameCase = true ∧
    e.identity check_c7d028f60503_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7d028f60503_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7d028f60503_3.office check_c7d028f60503_3.remit = .yes :=
  seen_iff check_c7d028f60503_3 e
example : tests check_c7d028f60503_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第五条（节选）　县级以上人民代表大会财政经济委员会对本级预算草案初步方案以及上一年预算执行情况、本级预算调整初步方案和本级决算草案进行初步审查，提出初步审查意见。
明示公共机构与工作事项核对
-/
def check_7f6c61f49d03_5 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会", "对本级预算草案初步方案以及上一年预算执行情况、本级预算调整初步方案和本级决算草案进行初步审查，提出初步审查意见", .responsible⟩
theorem rule_7f6c61f49d03_5 (e : Evidence) :
    review check_7f6c61f49d03_5 e = finding check_7f6c61f49d03_5.role true ↔ e.sameCase = true ∧
    e.identity check_7f6c61f49d03_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f6c61f49d03_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f6c61f49d03_5.office check_7f6c61f49d03_5.remit = .yes :=
  seen_iff check_7f6c61f49d03_5 e
example : tests check_7f6c61f49d03_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
