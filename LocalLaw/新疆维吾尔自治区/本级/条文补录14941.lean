import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第六条（节选）　公安机关负责指导监督关键信息基础设施安全保护工作。
明示公共机构与工作事项核对
-/
def check_379f0cf36cae_6 : Rule :=
  ⟨"公安机关", "负责指导监督关键信息基础设施安全保护工作", .responsible⟩
theorem rule_379f0cf36cae_6 (e : Evidence) :
    review check_379f0cf36cae_6 e = finding check_379f0cf36cae_6.role true ↔ e.sameCase = true ∧
    e.identity check_379f0cf36cae_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_379f0cf36cae_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_379f0cf36cae_6.office check_379f0cf36cae_6.remit = .yes :=
  seen_iff check_379f0cf36cae_6 e
example : tests check_379f0cf36cae_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第四十五条（节选）　选举委员会对各选区的选举结果进行审查，认定有效后，即可公布当选代表名单。
明示公共机构与工作事项核对
-/
def check_2661f2031802_45 : Rule :=
  ⟨"选举委员会", "对各选区的选举结果进行审查，认定有效后，即可公布当选代表名单", .responsible⟩
theorem rule_2661f2031802_45 (e : Evidence) :
    review check_2661f2031802_45 e = finding check_2661f2031802_45.role true ↔ e.sameCase = true ∧
    e.identity check_2661f2031802_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2661f2031802_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2661f2031802_45.office check_2661f2031802_45.remit = .yes :=
  seen_iff check_2661f2031802_45 e
example : tests check_2661f2031802_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第四十六条（节选）　县、自治县、不设区的市、市辖区人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_2661f2031802_46 : Rule :=
  ⟨"县、自治县、不设区的市、市辖区人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_2661f2031802_46 (e : Evidence) :
    review check_2661f2031802_46 e = finding check_2661f2031802_46.role true ↔ e.sameCase = true ∧
    e.identity check_2661f2031802_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2661f2031802_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2661f2031802_46.office check_2661f2031802_46.remit = .yes :=
  seen_iff check_2661f2031802_46 e
example : tests check_2661f2031802_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第十条（节选）　县级以上人民政府水行政、自然资源、生态环境等主管部门根据地下水资源状况调查评价成果，结合实际，按照法定程序编制本级地下水资源保护利用和污染防治等规划，并向社会公布。
明示公共机构与工作事项核对
-/
def check_3eeed51b503f_10 : Rule :=
  ⟨"县级以上人民政府水行政、自然资源、生态环境等主管部门", "根据地下水资源状况调查评价成果，结合实际，按照法定程序编制本级地下水资源保护利用和污染防治等规划，并向社会公布", .responsible⟩
theorem rule_3eeed51b503f_10 (e : Evidence) :
    review check_3eeed51b503f_10 e = finding check_3eeed51b503f_10.role true ↔ e.sameCase = true ∧
    e.identity check_3eeed51b503f_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eeed51b503f_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eeed51b503f_10.office check_3eeed51b503f_10.remit = .yes :=
  seen_iff check_3eeed51b503f_10 e
example : tests check_3eeed51b503f_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605468bf2639
原文节选
第五条（节选）　各级国家安全领导机构办公室负责其日常工作。
明示公共机构与工作事项核对
-/
def check_3eae60db6476_5 : Rule :=
  ⟨"各级国家安全领导机构办公室", "负责其日常工作", .responsible⟩
theorem rule_3eae60db6476_5 (e : Evidence) :
    review check_3eae60db6476_5 e = finding check_3eae60db6476_5.role true ↔ e.sameCase = true ∧
    e.identity check_3eae60db6476_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eae60db6476_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eae60db6476_5.office check_3eae60db6476_5.remit = .yes :=
  seen_iff check_3eae60db6476_5 e
example : tests check_3eae60db6476_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第四十八条（节选）　县级以上人民政府自然资源主管部门对违反土地管理法律法规的行为进行监督检查。
明示公共机构与工作事项核对
-/
def check_07312b78c923_48 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "对违反土地管理法律法规的行为进行监督检查", .responsible⟩
theorem rule_07312b78c923_48 (e : Evidence) :
    review check_07312b78c923_48 e = finding check_07312b78c923_48.role true ↔ e.sameCase = true ∧
    e.identity check_07312b78c923_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07312b78c923_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07312b78c923_48.office check_07312b78c923_48.remit = .yes :=
  seen_iff check_07312b78c923_48 e
example : tests check_07312b78c923_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三十九条（节选）　县级以上档案主管部门对本行政区域内开展业务的档案服务机构进行监督管理，建立健全科学的评价体系，规范档案服务行为。
明示公共机构与工作事项核对
-/
def check_0a95932082e7_39 : Rule :=
  ⟨"县级以上档案主管部门", "对本行政区域内开展业务的档案服务机构进行监督管理，建立健全科学的评价体系，规范档案服务行为", .responsible⟩
theorem rule_0a95932082e7_39 (e : Evidence) :
    review check_0a95932082e7_39 e = finding check_0a95932082e7_39.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_39.office check_0a95932082e7_39.remit = .yes :=
  seen_iff check_0a95932082e7_39 e
example : tests check_0a95932082e7_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第五条（节选）　县级以上人民政府农业农村、林业草原主管部门分别负责本行政区域内农作物、林木、草种子工作。
明示公共机构与工作事项核对
-/
def check_4d2536d2ddb1_5 : Rule :=
  ⟨"县级以上人民政府农业农村、林业草原主管部门", "分别负责本行政区域内农作物、林木、草种子工作", .responsible⟩
theorem rule_4d2536d2ddb1_5 (e : Evidence) :
    review check_4d2536d2ddb1_5 e = finding check_4d2536d2ddb1_5.role true ↔ e.sameCase = true ∧
    e.identity check_4d2536d2ddb1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d2536d2ddb1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d2536d2ddb1_5.office check_4d2536d2ddb1_5.remit = .yes :=
  seen_iff check_4d2536d2ddb1_5 e
example : tests check_4d2536d2ddb1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第十九条（节选）　县级以上人民政府及有关部门鼓励、支持单位和个人开展植物新品种研发、选育及成果转化，培育具有自主知识产权的植物新品种，依法申请植物新品种权。
明示公共机构与工作事项核对
-/
def check_4d2536d2ddb1_19 : Rule :=
  ⟨"县级以上人民政府及有关部门", "鼓励、支持单位和个人开展植物新品种研发、选育及成果转化，培育具有自主知识产权的植物新品种，依法申请植物新品种权", .responsible⟩
theorem rule_4d2536d2ddb1_19 (e : Evidence) :
    review check_4d2536d2ddb1_19 e = finding check_4d2536d2ddb1_19.role true ↔ e.sameCase = true ∧
    e.identity check_4d2536d2ddb1_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d2536d2ddb1_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d2536d2ddb1_19.office check_4d2536d2ddb1_19.remit = .yes :=
  seen_iff check_4d2536d2ddb1_19 e
example : tests check_4d2536d2ddb1_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第十四条（节选）　村民选举委员会履行职责的期限，自组成之日起至新一届村民委员会产生并完成工作移交时止。
明示公共机构与工作事项核对
-/
def check_dbf913d3f972_14 : Rule :=
  ⟨"村民选举委员会", "履行职责的期限，自组成之日起至新一届村民委员会产生并完成工作移交时止", .responsible⟩
theorem rule_dbf913d3f972_14 (e : Evidence) :
    review check_dbf913d3f972_14 e = finding check_dbf913d3f972_14.role true ↔ e.sameCase = true ∧
    e.identity check_dbf913d3f972_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbf913d3f972_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbf913d3f972_14.office check_dbf913d3f972_14.remit = .yes :=
  seen_iff check_dbf913d3f972_14 e
example : tests check_dbf913d3f972_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第八条（节选）　公安机关负责流动人口的信息采集与管理、居住登记、居住证的申领办理、发放、签注等工作。
明示公共机构与工作事项核对
-/
def check_d4995dd07292_8 : Rule :=
  ⟨"公安机关", "负责流动人口的信息采集与管理、居住登记、居住证的申领办理、发放、签注等工作", .responsible⟩
theorem rule_d4995dd07292_8 (e : Evidence) :
    review check_d4995dd07292_8 e = finding check_d4995dd07292_8.role true ↔ e.sameCase = true ∧
    e.identity check_d4995dd07292_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4995dd07292_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4995dd07292_8.office check_d4995dd07292_8.remit = .yes :=
  seen_iff check_d4995dd07292_8 e
example : tests check_d4995dd07292_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自职责范围内依法做好消防工作。
明示公共机构与工作事项核对
-/
def check_a2e0db76f97d_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门", "在各自职责范围内依法做好消防工作", .responsible⟩
theorem rule_a2e0db76f97d_5 (e : Evidence) :
    review check_a2e0db76f97d_5 e = finding check_a2e0db76f97d_5.role true ↔ e.sameCase = true ∧
    e.identity check_a2e0db76f97d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2e0db76f97d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2e0db76f97d_5.office check_a2e0db76f97d_5.remit = .yes :=
  seen_iff check_a2e0db76f97d_5 e
example : tests check_a2e0db76f97d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第七条（节选）　各级人民政府对在火灾预防和扑救、消防宣传教育培训、消防科技研究和技术创新等工作中成绩显著的单位和个人，予以表彰和奖励。
明示公共机构与工作事项核对
-/
def check_a2e0db76f97d_7 : Rule :=
  ⟨"各级人民政府", "对在火灾预防和扑救、消防宣传教育培训、消防科技研究和技术创新等工作中成绩显著的单位和个人，予以表彰和奖励", .responsible⟩
theorem rule_a2e0db76f97d_7 (e : Evidence) :
    review check_a2e0db76f97d_7 e = finding check_a2e0db76f97d_7.role true ↔ e.sameCase = true ∧
    e.identity check_a2e0db76f97d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2e0db76f97d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2e0db76f97d_7.office check_a2e0db76f97d_7.remit = .yes :=
  seen_iff check_a2e0db76f97d_7 e
example : tests check_a2e0db76f97d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第五条（节选）　县级以上人民政府统筹推进本行政区域社会信用体系建设，将社会信用体系建设纳入国民经济和社会发展规划，健全协调推进机制，并将社会信用体系建设所需经费列入本级财政预算，开展评价考核。
明示公共机构与工作事项核对
-/
def check_e1a22fb29741_5 : Rule :=
  ⟨"县级以上人民政府", "统筹推进本行政区域社会信用体系建设，将社会信用体系建设纳入国民经济和社会发展规划，健全协调推进机制，并将社会信用体系建设所需经费列入本级财政预算，开展评价考核", .responsible⟩
theorem rule_e1a22fb29741_5 (e : Evidence) :
    review check_e1a22fb29741_5 e = finding check_e1a22fb29741_5.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_5.office check_e1a22fb29741_5.remit = .yes :=
  seen_iff check_e1a22fb29741_5 e
example : tests check_e1a22fb29741_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第十条（节选）　县级以上人民政府所属工作部门承担行政执法监督职责的机构负责本系统行政执法监督的具体工作，并接受本级人民政府司法行政部门的监督和业务指导。
明示公共机构与工作事项核对
-/
def check_a1852eeacfb2_10 : Rule :=
  ⟨"县级以上人民政府所属工作部门", "承担行政执法监督职责的机构负责本系统行政执法监督的具体工作，并接受本级人民政府司法行政部门的监督和业务指导", .responsible⟩
theorem rule_a1852eeacfb2_10 (e : Evidence) :
    review check_a1852eeacfb2_10 e = finding check_a1852eeacfb2_10.role true ↔ e.sameCase = true ∧
    e.identity check_a1852eeacfb2_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1852eeacfb2_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1852eeacfb2_10.office check_a1852eeacfb2_10.remit = .yes :=
  seen_iff check_a1852eeacfb2_10 e
example : tests check_a1852eeacfb2_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处负责本行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩的安全隐患排查、信息报告、宣传教育工作，协助有关部门做好相关监督管理工作。
明示公共机构与工作事项核对
-/
def check_60dd0b435128_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "负责本行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩的安全隐患排查、信息报告、宣传教育工作，协助有关部门做好相关监督管理工作", .responsible⟩
theorem rule_60dd0b435128_5 (e : Evidence) :
    review check_60dd0b435128_5 e = finding check_60dd0b435128_5.role true ↔ e.sameCase = true ∧
    e.identity check_60dd0b435128_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60dd0b435128_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60dd0b435128_5.office check_60dd0b435128_5.remit = .yes :=
  seen_iff check_60dd0b435128_5 e
example : tests check_60dd0b435128_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第六条（节选）　县级以上人民政府市场监督管理部门对本行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩实施监督管理。
明示公共机构与工作事项核对
-/
def check_60dd0b435128_6 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "对本行政区域内食品小作坊、小餐饮店、小食杂店和食品摊贩实施监督管理", .responsible⟩
theorem rule_60dd0b435128_6 (e : Evidence) :
    review check_60dd0b435128_6 e = finding check_60dd0b435128_6.role true ↔ e.sameCase = true ∧
    e.identity check_60dd0b435128_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60dd0b435128_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60dd0b435128_6.office check_60dd0b435128_6.remit = .yes :=
  seen_iff check_60dd0b435128_6 e
example : tests check_60dd0b435128_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第六条（节选）　州、市（地）、县（市、区）人民政府公安机关交通管理部门负责本行政区域内的高速公路交通安全管理工作。
明示公共机构与工作事项核对
-/
def check_da3c012ad40b_6 : Rule :=
  ⟨"州、市（地）、县（市、区）人民政府公安机关交通管理部门", "负责本行政区域内的高速公路交通安全管理工作", .responsible⟩
theorem rule_da3c012ad40b_6 (e : Evidence) :
    review check_da3c012ad40b_6 e = finding check_da3c012ad40b_6.role true ↔ e.sameCase = true ∧
    e.identity check_da3c012ad40b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da3c012ad40b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da3c012ad40b_6.office check_da3c012ad40b_6.remit = .yes :=
  seen_iff check_da3c012ad40b_6 e
example : tests check_da3c012ad40b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
