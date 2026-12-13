import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第三十三条（节选）　代表资格审查委员会依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向主席团报告。
分句明示机构与承办事项
-/
def check_3a51a5bc3d4f_33 : Rule :=
  ⟨"代表资格审查委员会", "依法对当选代表是否符合宪法、法律规定的代表的基本条件，选举是否符合法律规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向主席团报告", .responsible⟩
theorem rule_3a51a5bc3d4f_33 (e : Evidence) :
    review check_3a51a5bc3d4f_33 e = finding check_3a51a5bc3d4f_33.role true ↔ e.sameCase = true ∧
    e.identity check_3a51a5bc3d4f_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a51a5bc3d4f_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a51a5bc3d4f_33.office check_3a51a5bc3d4f_33.remit = .yes :=
  seen_iff check_3a51a5bc3d4f_33 e
example : tests check_3a51a5bc3d4f_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第五条（节选）　县级以上人民政府科学技术行政部门按照其职责，负责管理、指导、协调和服务本行政区域内的科技成果转化工作。
分句明示机构与承办事项
-/
def check_5ca6a00e416d_5 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门", "按照其职责，负责管理、指导、协调和服务本行政区域内的科技成果转化工作", .responsible⟩
theorem rule_5ca6a00e416d_5 (e : Evidence) :
    review check_5ca6a00e416d_5 e = finding check_5ca6a00e416d_5.role true ↔ e.sameCase = true ∧
    e.identity check_5ca6a00e416d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ca6a00e416d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ca6a00e416d_5.office check_5ca6a00e416d_5.remit = .yes :=
  seen_iff check_5ca6a00e416d_5 e
example : tests check_5ca6a00e416d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第三十条（节选）　省食品药品监督管理部门组织编制和发布保健用品类别目录，并根据实际适时调整。
分句明示机构与承办事项
-/
def check_96f5d98f296a_30 : Rule :=
  ⟨"省食品药品监督管理部门", "组织编制和发布保健用品类别目录，并根据实际适时调整", .responsible⟩
theorem rule_96f5d98f296a_30 (e : Evidence) :
    review check_96f5d98f296a_30 e = finding check_96f5d98f296a_30.role true ↔ e.sameCase = true ∧
    e.identity check_96f5d98f296a_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_96f5d98f296a_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_96f5d98f296a_30.office check_96f5d98f296a_30.remit = .yes :=
  seen_iff check_96f5d98f296a_30 e
example : tests check_96f5d98f296a_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第十九条（节选）　县级以上卫生行政主管部门负责本行政区域内城乡居民生活饮用水卫生的监督检测工作，定期对供水水质进行检测，并向社会公布检测结果。
分句明示机构与承办事项
-/
def check_d676c5667999_19 : Rule :=
  ⟨"县级以上卫生行政主管部门", "负责本行政区域内城乡居民生活饮用水卫生的监督检测工作，定期对供水水质进行检测，并向社会公布检测结果", .responsible⟩
theorem rule_d676c5667999_19 (e : Evidence) :
    review check_d676c5667999_19 e = finding check_d676c5667999_19.role true ↔ e.sameCase = true ∧
    e.identity check_d676c5667999_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d676c5667999_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d676c5667999_19.office check_d676c5667999_19.remit = .yes :=
  seen_iff check_d676c5667999_19 e
example : tests check_d676c5667999_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第四条（节选）　县级以上人民政府市场监督管理行政主管部门负责动物源性食品流通、餐饮环节监管等工作。
分句明示机构与承办事项
-/
def check_ea4629deffd2_4 : Rule :=
  ⟨"县级以上人民政府市场监督管理行政主管部门", "负责动物源性食品流通、餐饮环节监管等工作", .responsible⟩
theorem rule_ea4629deffd2_4 (e : Evidence) :
    review check_ea4629deffd2_4 e = finding check_ea4629deffd2_4.role true ↔ e.sameCase = true ∧
    e.identity check_ea4629deffd2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ea4629deffd2_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ea4629deffd2_4.office check_ea4629deffd2_4.remit = .yes :=
  seen_iff check_ea4629deffd2_4 e
example : tests check_ea4629deffd2_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第十七条（节选）　妇女联合会协助和配合做好有关工作。
分句明示机构与承办事项
-/
def check_14f4b20b85f3_17 : Rule :=
  ⟨"妇女联合会", "协助和配合做好有关工作", .responsible⟩
theorem rule_14f4b20b85f3_17 (e : Evidence) :
    review check_14f4b20b85f3_17 e = finding check_14f4b20b85f3_17.role true ↔ e.sameCase = true ∧
    e.identity check_14f4b20b85f3_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14f4b20b85f3_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14f4b20b85f3_17.office check_14f4b20b85f3_17.remit = .yes :=
  seen_iff check_14f4b20b85f3_17 e
example : tests check_14f4b20b85f3_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第五条（节选）　村民委员会协助乡镇人民政府开展工作。
分句明示机构与承办事项
-/
def check_30bb1f1dd100_5 : Rule :=
  ⟨"村民委员会", "协助乡镇人民政府开展工作", .responsible⟩
theorem rule_30bb1f1dd100_5 (e : Evidence) :
    review check_30bb1f1dd100_5 e = finding check_30bb1f1dd100_5.role true ↔ e.sameCase = true ∧
    e.identity check_30bb1f1dd100_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_30bb1f1dd100_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_30bb1f1dd100_5.office check_30bb1f1dd100_5.remit = .yes :=
  seen_iff check_30bb1f1dd100_5 e
example : tests check_30bb1f1dd100_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第十四条（节选）　县级以上卫生健康部门、残疾人联合会设立残疾人康复机构，开展康复医疗与训练，培训康复工作人员，进行康复技术指导。
分句明示机构与承办事项
-/
def check_bed25dc007e5_14 : Rule :=
  ⟨"县级以上卫生健康部门、残疾人联合会", "设立残疾人康复机构，开展康复医疗与训练，培训康复工作人员，进行康复技术指导", .responsible⟩
theorem rule_bed25dc007e5_14 (e : Evidence) :
    review check_bed25dc007e5_14 e = finding check_bed25dc007e5_14.role true ↔ e.sameCase = true ∧
    e.identity check_bed25dc007e5_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bed25dc007e5_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bed25dc007e5_14.office check_bed25dc007e5_14.remit = .yes :=
  seen_iff check_bed25dc007e5_14 e
example : tests check_bed25dc007e5_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第十六条（节选）　县级以上卫生健康部门、残疾人联合会建立残疾儿童抢救性康复救助制度，实施零至六周岁残疾儿童免费抢救性康复项目，提供包括早期筛查、康复指导、医疗康复、辅助器具适配和康复训练等内容的抢救性康复服务。
分句明示机构与承办事项
-/
def check_bed25dc007e5_16 : Rule :=
  ⟨"县级以上卫生健康部门、残疾人联合会", "建立残疾儿童抢救性康复救助制度，实施零至六周岁残疾儿童免费抢救性康复项目，提供包括早期筛查、康复指导、医疗康复、辅助器具适配和康复训练等内容的抢救性康复服务", .responsible⟩
theorem rule_bed25dc007e5_16 (e : Evidence) :
    review check_bed25dc007e5_16 e = finding check_bed25dc007e5_16.role true ↔ e.sameCase = true ∧
    e.identity check_bed25dc007e5_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bed25dc007e5_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bed25dc007e5_16.office check_bed25dc007e5_16.remit = .yes :=
  seen_iff check_bed25dc007e5_16 e
example : tests check_bed25dc007e5_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第七条（节选）　县级以上渔业行政主管部门对本行政区域内水域进行统一规划，确定可用于养殖业的水域和滩涂，报本级人民政府批准并公告。
分句明示机构与承办事项
-/
def check_94e5dbdee1f6_7 : Rule :=
  ⟨"县级以上渔业行政主管部门", "对本行政区域内水域进行统一规划，确定可用于养殖业的水域和滩涂，报本级人民政府批准并公告", .responsible⟩
theorem rule_94e5dbdee1f6_7 (e : Evidence) :
    review check_94e5dbdee1f6_7 e = finding check_94e5dbdee1f6_7.role true ↔ e.sameCase = true ∧
    e.identity check_94e5dbdee1f6_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94e5dbdee1f6_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94e5dbdee1f6_7.office check_94e5dbdee1f6_7.remit = .yes :=
  seen_iff check_94e5dbdee1f6_7 e
example : tests check_94e5dbdee1f6_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第五条（节选）　职业教育实行政府统筹、分级管理、行业指导、校企合作、社会参与的管理体制。
分句明示机构与承办事项
-/
def check_732fcf0854bd_5 : Rule :=
  ⟨"职业教育实行政府", "统筹、分级管理、行业指导、校企合作、社会参与的管理体制", .responsible⟩
theorem rule_732fcf0854bd_5 (e : Evidence) :
    review check_732fcf0854bd_5 e = finding check_732fcf0854bd_5.role true ↔ e.sameCase = true ∧
    e.identity check_732fcf0854bd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_732fcf0854bd_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_732fcf0854bd_5.office check_732fcf0854bd_5.remit = .yes :=
  seen_iff check_732fcf0854bd_5 e
example : tests check_732fcf0854bd_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第三条（节选）　县级以上人民政府对本行政区域内野生动物保护工作负责，根据实际需要制定野生动物及其栖息地相关保护规划，建立健全保护管理和行政执法体系，落实保护责任，并将保护所需经费纳入同级财政预算。
分句明示机构与承办事项
-/
def check_0c9f6a7a60d7_3 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内野生动物保护工作负责，根据实际需要制定野生动物及其栖息地相关保护规划，建立健全保护管理和行政执法体系，落实保护责任，并将保护所需经费纳入同级财政预算", .responsible⟩
theorem rule_0c9f6a7a60d7_3 (e : Evidence) :
    review check_0c9f6a7a60d7_3 e = finding check_0c9f6a7a60d7_3.role true ↔ e.sameCase = true ∧
    e.identity check_0c9f6a7a60d7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0c9f6a7a60d7_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0c9f6a7a60d7_3.office check_0c9f6a7a60d7_3.remit = .yes :=
  seen_iff check_0c9f6a7a60d7_3 e
example : tests check_0c9f6a7a60d7_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第十三条（节选）　县级以上人民政府教育、公安、卫生健康、人力资源社会保障等部门按照职责分工，对应征公民的思想政治、健康状况和文化程度等信息进行初步核查。
分句明示机构与承办事项
-/
def check_bdb3d05b3392_13 : Rule :=
  ⟨"县级以上人民政府教育、公安、卫生健康、人力资源社会保障等部门", "按照职责分工，对应征公民的思想政治、健康状况和文化程度等信息进行初步核查", .responsible⟩
theorem rule_bdb3d05b3392_13 (e : Evidence) :
    review check_bdb3d05b3392_13 e = finding check_bdb3d05b3392_13.role true ↔ e.sameCase = true ∧
    e.identity check_bdb3d05b3392_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bdb3d05b3392_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bdb3d05b3392_13.office check_bdb3d05b3392_13.remit = .yes :=
  seen_iff check_bdb3d05b3392_13 e
example : tests check_bdb3d05b3392_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第十八条（节选）　县级以上人民政府征兵办公室会同本级卫生健康部门成立征兵体检指导小组，指定符合要求的医院或者体检机构设立征兵体检站，抽调人员组成征兵体检组开展体检工作。
分句明示机构与承办事项
-/
def check_bdb3d05b3392_18 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "会同本级卫生健康部门成立征兵体检指导小组，指定符合要求的医院或者体检机构设立征兵体检站，抽调人员组成征兵体检组开展体检工作", .responsible⟩
theorem rule_bdb3d05b3392_18 (e : Evidence) :
    review check_bdb3d05b3392_18 e = finding check_bdb3d05b3392_18.role true ↔ e.sameCase = true ∧
    e.identity check_bdb3d05b3392_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bdb3d05b3392_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bdb3d05b3392_18.office check_bdb3d05b3392_18.remit = .yes :=
  seen_iff check_bdb3d05b3392_18 e
example : tests check_bdb3d05b3392_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第四十一条（节选）　县级以上农业、食品药品监督管理、工商行政管理、质量技术监督等有关行政主管部门按照各自的职责，依法对果品的农药残留、重金属等质量安全实施监督抽查，规范交易行为，维护市场秩序。
分句明示机构与承办事项
-/
def check_b0d0a0fc89a5_41 : Rule :=
  ⟨"县级以上农业、食品药品监督管理、工商行政管理、质量技术监督等有关行政主管部门", "按照各自的职责，依法对果品的农药残留、重金属等质量安全实施监督抽查，规范交易行为，维护市场秩序", .responsible⟩
theorem rule_b0d0a0fc89a5_41 (e : Evidence) :
    review check_b0d0a0fc89a5_41 e = finding check_b0d0a0fc89a5_41.role true ↔ e.sameCase = true ∧
    e.identity check_b0d0a0fc89a5_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0d0a0fc89a5_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0d0a0fc89a5_41.office check_b0d0a0fc89a5_41.remit = .yes :=
  seen_iff check_b0d0a0fc89a5_41 e
example : tests check_b0d0a0fc89a5_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第十三条（节选）　省、设区的市标准化行政主管部门会同有关主管部门，对企业、事业单位、社会团体、消费者和教育、科研机构等方面的实际需求进行调查，对制定地方标准的必要性、可行性进行论证评估，并对立项申请是否符合地方标准的制定事项范围进行审查。
分句明示机构与承办事项
-/
def check_68fd06760ad0_13 : Rule :=
  ⟨"省、设区的市标准化行政主管部门", "会同有关主管部门，对企业、事业单位、社会团体、消费者和教育、科研机构等方面的实际需求进行调查，对制定地方标准的必要性、可行性进行论证评估，并对立项申请是否符合地方标准的制定事项范围进行审查", .responsible⟩
theorem rule_68fd06760ad0_13 (e : Evidence) :
    review check_68fd06760ad0_13 e = finding check_68fd06760ad0_13.role true ↔ e.sameCase = true ∧
    e.identity check_68fd06760ad0_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_68fd06760ad0_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_68fd06760ad0_13.office check_68fd06760ad0_13.remit = .yes :=
  seen_iff check_68fd06760ad0_13 e
example : tests check_68fd06760ad0_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第五条（节选）　县级以上人民政府发展改革、财政以及工业和信息化、市场监督管理、应急管理、商务、自然资源、水利、生态环境、农业农村、住房和城乡建设等其他负有安全生产监督管理职责的部门依照有关法律、法规规定和职责分工，做好治理货物运输车辆超限超载相关工作。
分句明示机构与承办事项
-/
def check_11747e6df200_5 : Rule :=
  ⟨"县级以上人民政府发展改革、财政以及工业和信息化、市场监督管理、应急管理、商务、自然资源、水利、生态环境、农业农村、住房和城乡建设等其他负有安全生产监督管理职责的部门", "依照有关法律、法规规定和职责分工，做好治理货物运输车辆超限超载相关工作", .responsible⟩
theorem rule_11747e6df200_5 (e : Evidence) :
    review check_11747e6df200_5 e = finding check_11747e6df200_5.role true ↔ e.sameCase = true ∧
    e.identity check_11747e6df200_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11747e6df200_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11747e6df200_5.office check_11747e6df200_5.remit = .yes :=
  seen_iff check_11747e6df200_5 e
example : tests check_11747e6df200_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第三十五条（节选）　省测绘地理信息主管部门负责审核主要表现地在本行政区域范围内的地图。
分句明示机构与承办事项
-/
def check_e5abfe534a05_35 : Rule :=
  ⟨"省测绘地理信息主管部门", "负责审核主要表现地在本行政区域范围内的地图", .responsible⟩
theorem rule_e5abfe534a05_35 (e : Evidence) :
    review check_e5abfe534a05_35 e = finding check_e5abfe534a05_35.role true ↔ e.sameCase = true ∧
    e.identity check_e5abfe534a05_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e5abfe534a05_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e5abfe534a05_35.office check_e5abfe534a05_35.remit = .yes :=
  seen_iff check_e5abfe534a05_35 e
example : tests check_e5abfe534a05_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第六十五条（节选）　消防协会依照法律法规和协会章程，开展消防学术交流、消防宣传等活动，加强消防行业自律。
分句明示机构与承办事项
-/
def check_a983eb2c3aed_65 : Rule :=
  ⟨"消防协会", "依照法律法规和协会章程，开展消防学术交流、消防宣传等活动，加强消防行业自律", .responsible⟩
theorem rule_a983eb2c3aed_65 (e : Evidence) :
    review check_a983eb2c3aed_65 e = finding check_a983eb2c3aed_65.role true ↔ e.sameCase = true ∧
    e.identity check_a983eb2c3aed_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a983eb2c3aed_65.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a983eb2c3aed_65.office check_a983eb2c3aed_65.remit = .yes :=
  seen_iff check_a983eb2c3aed_65 e
example : tests check_a983eb2c3aed_65 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第七条（节选）　县级以上人民政府民族事务行政主管部门负责本条例的实施。
分句明示机构与承办事项
-/
def check_20aa1fb37fbd_7 : Rule :=
  ⟨"县级以上人民政府民族事务行政主管部门", "负责本条例的实施", .responsible⟩
theorem rule_20aa1fb37fbd_7 (e : Evidence) :
    review check_20aa1fb37fbd_7 e = finding check_20aa1fb37fbd_7.role true ↔ e.sameCase = true ∧
    e.identity check_20aa1fb37fbd_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20aa1fb37fbd_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20aa1fb37fbd_7.office check_20aa1fb37fbd_7.remit = .yes :=
  seen_iff check_20aa1fb37fbd_7 e
example : tests check_20aa1fb37fbd_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第六条（节选）　县级以上人民政府各有关部门以及其他相关单位在各自职责范围内负责本行业、本领域信用体系建设，制定行业信用管理制度，落实行业信用监管职责，协同做好信用信息共享、诚信宣传教育等社会信用体系建设相关工作。
分句明示机构与承办事项
-/
def check_4f2315f8572f_6 : Rule :=
  ⟨"县级以上人民政府各有关部门以及其他相关单位", "在各自职责范围内负责本行业、本领域信用体系建设，制定行业信用管理制度，落实行业信用监管职责，协同做好信用信息共享、诚信宣传教育等社会信用体系建设相关工作", .responsible⟩
theorem rule_4f2315f8572f_6 (e : Evidence) :
    review check_4f2315f8572f_6 e = finding check_4f2315f8572f_6.role true ↔ e.sameCase = true ∧
    e.identity check_4f2315f8572f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f2315f8572f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f2315f8572f_6.office check_4f2315f8572f_6.remit = .yes :=
  seen_iff check_4f2315f8572f_6 e
example : tests check_4f2315f8572f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第四十八条（节选）　县级人民政府根据艾滋病防治工作的需要，在乡（镇）、社区建立关爱场所，提供心理、医学咨询服务和帮助。
分句明示机构与承办事项
-/
def check_cd25b39cb4e5_48 : Rule :=
  ⟨"县级人民政府", "根据艾滋病防治工作的需要，在乡（镇）、社区建立关爱场所，提供心理、医学咨询服务和帮助", .responsible⟩
theorem rule_cd25b39cb4e5_48 (e : Evidence) :
    review check_cd25b39cb4e5_48 e = finding check_cd25b39cb4e5_48.role true ↔ e.sameCase = true ∧
    e.identity check_cd25b39cb4e5_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd25b39cb4e5_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd25b39cb4e5_48.office check_cd25b39cb4e5_48.remit = .yes :=
  seen_iff check_cd25b39cb4e5_48 e
example : tests check_cd25b39cb4e5_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第四十条（节选）　快递企业运输快件的车辆经省邮政管理部门核定，喷涂快递企业专用标志，依法办理道路运输证。
分句明示机构与承办事项
-/
def check_1dd78c77459d_40 : Rule :=
  ⟨"快递企业运输快件的车辆经省邮政管理部门", "核定，喷涂快递企业专用标志，依法办理道路运输证", .responsible⟩
theorem rule_1dd78c77459d_40 (e : Evidence) :
    review check_1dd78c77459d_40 e = finding check_1dd78c77459d_40.role true ↔ e.sameCase = true ∧
    e.identity check_1dd78c77459d_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1dd78c77459d_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1dd78c77459d_40.office check_1dd78c77459d_40.remit = .yes :=
  seen_iff check_1dd78c77459d_40 e
example : tests check_1dd78c77459d_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第五条（节选）　县级以上人民代表大会审查本级总预算草案及总预算执行情况的报告；
分句明示机构与承办事项
-/
def check_6fa6cdae210a_5 : Rule :=
  ⟨"县级以上人民代表大会", "审查本级总预算草案及总预算执行情况的报告", .responsible⟩
theorem rule_6fa6cdae210a_5 (e : Evidence) :
    review check_6fa6cdae210a_5 e = finding check_6fa6cdae210a_5.role true ↔ e.sameCase = true ∧
    e.identity check_6fa6cdae210a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6fa6cdae210a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6fa6cdae210a_5.office check_6fa6cdae210a_5.remit = .yes :=
  seen_iff check_6fa6cdae210a_5 e
example : tests check_6fa6cdae210a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
