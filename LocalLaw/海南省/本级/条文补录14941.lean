import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第五条（节选）　海南热带雨林国家公园所在地市、县、自治县人民政府履行本行政区域内海南热带雨林国家公园的经济社会发展综合协调、公共服务、社会管理、市场监管和防灾减灾等职责。
明示公共机构与工作事项核对
-/
def check_498efbd5e64d_5 : Rule :=
  ⟨"海南热带雨林国家公园所在地市、县、自治县人民政府", "履行本行政区域内海南热带雨林国家公园的经济社会发展综合协调、公共服务、社会管理、市场监管和防灾减灾等职责", .responsible⟩
theorem rule_498efbd5e64d_5 (e : Evidence) :
    review check_498efbd5e64d_5 e = finding check_498efbd5e64d_5.role true ↔ e.sameCase = true ∧
    e.identity check_498efbd5e64d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_498efbd5e64d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_498efbd5e64d_5.office check_498efbd5e64d_5.remit = .yes :=
  seen_iff check_498efbd5e64d_5 e
example : tests check_498efbd5e64d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第二条（节选）　省人大常委会行使人事任免权，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
明示公共机构与工作事项核对
-/
def check_172da9795a45_2 : Rule :=
  ⟨"省人大常委会", "行使人事任免权，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事", .responsible⟩
theorem rule_172da9795a45_2 (e : Evidence) :
    review check_172da9795a45_2 e = finding check_172da9795a45_2.role true ↔ e.sameCase = true ∧
    e.identity check_172da9795a45_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_172da9795a45_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_172da9795a45_2.office check_172da9795a45_2.remit = .yes :=
  seen_iff check_172da9795a45_2 e
example : tests check_172da9795a45_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，依法集体行使职权。
明示公共机构与工作事项核对
-/
def check_03894ebd38e9_4 : Rule :=
  ⟨"常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，依法集体行使职权", .responsible⟩
theorem rule_03894ebd38e9_4 (e : Evidence) :
    review check_03894ebd38e9_4 e = finding check_03894ebd38e9_4.role true ↔ e.sameCase = true ∧
    e.identity check_03894ebd38e9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03894ebd38e9_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03894ebd38e9_4.office check_03894ebd38e9_4.remit = .yes :=
  seen_iff check_03894ebd38e9_4 e
example : tests check_03894ebd38e9_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第六条（节选）　县级以上人民政府及其劳动行政等有关部门监督检查企业民主管理活动，保障职工依法行使民主权利。
明示公共机构与工作事项核对
-/
def check_3d9a3046d31d_6 : Rule :=
  ⟨"县级以上人民政府及其劳动行政等有关部门", "监督检查企业民主管理活动，保障职工依法行使民主权利", .responsible⟩
theorem rule_3d9a3046d31d_6 (e : Evidence) :
    review check_3d9a3046d31d_6 e = finding check_3d9a3046d31d_6.role true ↔ e.sameCase = true ∧
    e.identity check_3d9a3046d31d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3d9a3046d31d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3d9a3046d31d_6.office check_3d9a3046d31d_6.remit = .yes :=
  seen_iff check_3d9a3046d31d_6 e
example : tests check_3d9a3046d31d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第六条（节选）　省、设区的市的人民代表大会常务委员会指导本行政区域内县乡两级人民代表大会代表的选举工作。
明示公共机构与工作事项核对
-/
def check_0c99e12c1a6d_6 : Rule :=
  ⟨"省、设区的市的人民代表大会常务委员会", "指导本行政区域内县乡两级人民代表大会代表的选举工作", .responsible⟩
theorem rule_0c99e12c1a6d_6 (e : Evidence) :
    review check_0c99e12c1a6d_6 e = finding check_0c99e12c1a6d_6.role true ↔ e.sameCase = true ∧
    e.identity check_0c99e12c1a6d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0c99e12c1a6d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0c99e12c1a6d_6.office check_0c99e12c1a6d_6.remit = .yes :=
  seen_iff check_0c99e12c1a6d_6 e
example : tests check_0c99e12c1a6d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第五十条（节选）　不设区的市、市辖区、县、自治县人民代表大会常务委员会或者乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_0c99e12c1a6d_50 : Rule :=
  ⟨"不设区的市、市辖区、县、自治县人民代表大会常务委员会或者乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_0c99e12c1a6d_50 (e : Evidence) :
    review check_0c99e12c1a6d_50 e = finding check_0c99e12c1a6d_50.role true ↔ e.sameCase = true ∧
    e.identity check_0c99e12c1a6d_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0c99e12c1a6d_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0c99e12c1a6d_50.office check_0c99e12c1a6d_50.remit = .yes :=
  seen_iff check_0c99e12c1a6d_50 e
example : tests check_0c99e12c1a6d_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第二十六条（节选）　县级以上人民政府教育行政部门依法履行本行政区域内义务教育学校教师的资格认定、招聘录用、职务评聘、培养培训、交流和考核等管理职能。
明示公共机构与工作事项核对
-/
def check_ad1ec645f7f7_26 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "依法履行本行政区域内义务教育学校教师的资格认定、招聘录用、职务评聘、培养培训、交流和考核等管理职能", .responsible⟩
theorem rule_ad1ec645f7f7_26 (e : Evidence) :
    review check_ad1ec645f7f7_26 e = finding check_ad1ec645f7f7_26.role true ↔ e.sameCase = true ∧
    e.identity check_ad1ec645f7f7_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad1ec645f7f7_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad1ec645f7f7_26.office check_ad1ec645f7f7_26.remit = .yes :=
  seen_iff check_ad1ec645f7f7_26 e
example : tests check_ad1ec645f7f7_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第三条（节选）　人民代表大会专门委员会（以下简称专门委员会）和人大常委会工作机构、办事机构依照法定职责，或者根据人大常委会、主任会议的决定，承办监督工作具体事项。
明示公共机构与工作事项核对
-/
def check_2bb9efee1002_3 : Rule :=
  ⟨"人民代表大会专门委员会（以下简称专门委员会）和人大常委会工作机构、办事机构", "依照法定职责，或者根据人大常委会、主任会议的决定，承办监督工作具体事项", .responsible⟩
theorem rule_2bb9efee1002_3 (e : Evidence) :
    review check_2bb9efee1002_3 e = finding check_2bb9efee1002_3.role true ↔ e.sameCase = true ∧
    e.identity check_2bb9efee1002_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bb9efee1002_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bb9efee1002_3.office check_2bb9efee1002_3.remit = .yes :=
  seen_iff check_2bb9efee1002_3 e
example : tests check_2bb9efee1002_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第十三条（节选）　人大常委会按照监督工作年度计划的安排，在每年6月至9月期间召开的人大常委会会议上，审查和批准本级人民政府关于上一年度本级决算草案，听取和审议本级人民政府关于本年度上一阶段国民经济和社会发展计划、预算的执行情况报告。
明示公共机构与工作事项核对
-/
def check_2bb9efee1002_13 : Rule :=
  ⟨"人大常委会", "按照监督工作年度计划的安排，在每年6月至9月期间召开的人大常委会会议上，审查和批准本级人民政府关于上一年度本级决算草案，听取和审议本级人民政府关于本年度上一阶段国民经济和社会发展计划、预算的执行情况报告", .responsible⟩
theorem rule_2bb9efee1002_13 (e : Evidence) :
    review check_2bb9efee1002_13 e = finding check_2bb9efee1002_13.role true ↔ e.sameCase = true ∧
    e.identity check_2bb9efee1002_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bb9efee1002_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bb9efee1002_13.office check_2bb9efee1002_13.remit = .yes :=
  seen_iff check_2bb9efee1002_13 e
example : tests check_2bb9efee1002_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第二十二条（节选）　人大常委会按照监督工作年度计划安排，组织对法律、行政法规、地方性法规和上级或者本级人大及其常委会作出的决议、决定的贯彻实施情况进行检查监督。
明示公共机构与工作事项核对
-/
def check_2bb9efee1002_22 : Rule :=
  ⟨"人大常委会", "按照监督工作年度计划安排，组织对法律、行政法规、地方性法规和上级或者本级人大及其常委会作出的决议、决定的贯彻实施情况进行检查监督", .responsible⟩
theorem rule_2bb9efee1002_22 (e : Evidence) :
    review check_2bb9efee1002_22 e = finding check_2bb9efee1002_22.role true ↔ e.sameCase = true ∧
    e.identity check_2bb9efee1002_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2bb9efee1002_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2bb9efee1002_22.office check_2bb9efee1002_22.remit = .yes :=
  seen_iff check_2bb9efee1002_22 e
example : tests check_2bb9efee1002_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第四条（节选）　县级以上人民政府其他有关部门依法履行与政府采购活动有关的监督管理职责。
明示公共机构与工作事项核对
-/
def check_fcd4a79e07d1_4 : Rule :=
  ⟨"县级以上人民政府其他有关部门", "依法履行与政府采购活动有关的监督管理职责", .responsible⟩
theorem rule_fcd4a79e07d1_4 (e : Evidence) :
    review check_fcd4a79e07d1_4 e = finding check_fcd4a79e07d1_4.role true ↔ e.sameCase = true ∧
    e.identity check_fcd4a79e07d1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fcd4a79e07d1_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fcd4a79e07d1_4.office check_fcd4a79e07d1_4.remit = .yes :=
  seen_iff check_fcd4a79e07d1_4 e
example : tests check_fcd4a79e07d1_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第三十九条（节选）　本省各级人民代表大会和县级以上人大常委会监督《村民委员会组织法》和本办法在本行政区域内的实施，保障村民依法行使自治权利。
明示公共机构与工作事项核对
-/
def check_c0a2890281fb_39 : Rule :=
  ⟨"本省各级人民代表大会和县级以上人大常委会", "监督《村民委员会组织法》和本办法在本行政区域内的实施，保障村民依法行使自治权利", .responsible⟩
theorem rule_c0a2890281fb_39 (e : Evidence) :
    review check_c0a2890281fb_39 e = finding check_c0a2890281fb_39.role true ↔ e.sameCase = true ∧
    e.identity check_c0a2890281fb_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0a2890281fb_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0a2890281fb_39.office check_c0a2890281fb_39.remit = .yes :=
  seen_iff check_c0a2890281fb_39 e
example : tests check_c0a2890281fb_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第二十二条（节选）　各级审计机关分别在省长、市长、县长、区长和上一级审计机关的领导下，对本级预算执行情况、决算草案和其他财政收支情况进行审计监督，向本级人民政府和上一级审计机关提出审计结果报告。
明示公共机构与工作事项核对
-/
def check_c1ad6430e66b_22 : Rule :=
  ⟨"各级审计机关", "分别在省长、市长、县长、区长和上一级审计机关的领导下，对本级预算执行情况、决算草案和其他财政收支情况进行审计监督，向本级人民政府和上一级审计机关提出审计结果报告", .responsible⟩
theorem rule_c1ad6430e66b_22 (e : Evidence) :
    review check_c1ad6430e66b_22 e = finding check_c1ad6430e66b_22.role true ↔ e.sameCase = true ∧
    e.identity check_c1ad6430e66b_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c1ad6430e66b_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c1ad6430e66b_22.office check_c1ad6430e66b_22.remit = .yes :=
  seen_iff check_c1ad6430e66b_22 e
example : tests check_c1ad6430e66b_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第八条（节选）　本省各级人民代表大会和县级以上人民代表大会常务委员会对村民委员会选举依法实施监督，保障村民依法行使自治权利。
明示公共机构与工作事项核对
-/
def check_95be9d924bec_8 : Rule :=
  ⟨"本省各级人民代表大会和县级以上人民代表大会常务委员会", "对村民委员会选举依法实施监督，保障村民依法行使自治权利", .responsible⟩
theorem rule_95be9d924bec_8 (e : Evidence) :
    review check_95be9d924bec_8 e = finding check_95be9d924bec_8.role true ↔ e.sameCase = true ∧
    e.identity check_95be9d924bec_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_95be9d924bec_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_95be9d924bec_8.office check_95be9d924bec_8.remit = .yes :=
  seen_iff check_95be9d924bec_8 e
example : tests check_95be9d924bec_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第三条（节选）　省人民政府公安机关主管本省海岸治安管理工作。
明示公共机构与工作事项核对
-/
def check_86af813c2d78_3 : Rule :=
  ⟨"省人民政府公安机关", "主管本省海岸治安管理工作", .responsible⟩
theorem rule_86af813c2d78_3 (e : Evidence) :
    review check_86af813c2d78_3 e = finding check_86af813c2d78_3.role true ↔ e.sameCase = true ∧
    e.identity check_86af813c2d78_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_86af813c2d78_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_86af813c2d78_3.office check_86af813c2d78_3.remit = .yes :=
  seen_iff check_86af813c2d78_3 e
example : tests check_86af813c2d78_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第六条（节选）　县级以上人民政府劳动行政部门对本行政区域内集体合同制度的实施依法进行监督管理，对劳动争议依法进行协调和处理。
明示公共机构与工作事项核对
-/
def check_c4ae13643224_6 : Rule :=
  ⟨"县级以上人民政府劳动行政部门", "对本行政区域内集体合同制度的实施依法进行监督管理，对劳动争议依法进行协调和处理", .responsible⟩
theorem rule_c4ae13643224_6 (e : Evidence) :
    review check_c4ae13643224_6 e = finding check_c4ae13643224_6.role true ↔ e.sameCase = true ∧
    e.identity check_c4ae13643224_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4ae13643224_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4ae13643224_6.office check_c4ae13643224_6.remit = .yes :=
  seen_iff check_c4ae13643224_6 e
example : tests check_c4ae13643224_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
