import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第三十八条（节选）　自治区有关机关应当在收到审议意见之日起三个月内将研究处理情况送交有关专门委员会或者常委会办事机构、工作机构征求意见后，向常委会提出书面报告。
适用语境与履行义务
-/
def check_20a0ab9dc7a3_38 : Rule :=
  ⟨"自治区有关机关", "自治区有关机关", "", "在收到审议意见之日起三个月内将研究处理情况送交有关专门委员会或者常委会办事机构、工作机构征求意见后，向常委会提出书面报告", .duty⟩
theorem rule_20a0ab9dc7a3_38 (e : Evidence) :
    review check_20a0ab9dc7a3_38 e = outcome check_20a0ab9dc7a3_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_20a0ab9dc7a3_38.context = .yes ∧ e.party check_20a0ab9dc7a3_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20a0ab9dc7a3_38.action = .yes ∧ qualification check_20a0ab9dc7a3_38 e = .yes :=
  review_iff check_20a0ab9dc7a3_38 e
example : tests check_20a0ab9dc7a3_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第十二条（节选）　业主应当在工程开工14日前，向建设行政主管部门或者有关主管部门提交合法的设计文件、合同等有关资料，办理工程质量监督手续。
适用语境与履行义务
-/
def check_e8d6f1c2289c_12 : Rule :=
  ⟨"业主", "业主", "", "在工程开工14日前，向建设行政主管部门或者有关主管部门提交合法的设计文件、合同等有关资料，办理工程质量监督手续", .duty⟩
theorem rule_e8d6f1c2289c_12 (e : Evidence) :
    review check_e8d6f1c2289c_12 e = outcome check_e8d6f1c2289c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8d6f1c2289c_12.context = .yes ∧ e.party check_e8d6f1c2289c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8d6f1c2289c_12.action = .yes ∧ qualification check_e8d6f1c2289c_12 e = .yes :=
  review_iff check_e8d6f1c2289c_12 e
example : tests check_e8d6f1c2289c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第十三条（节选）　无居民海岛使用权人应当在无居民海岛使用权期限届满之日起六个月内，拆除可能造成无居民海岛地形地貌、自然资源、生态环境破坏的用岛设施和构筑物。
适用语境与履行义务
-/
def check_33235bf33820_13 : Rule :=
  ⟨"无居民海岛使用权人", "无居民海岛使用权人", "", "在无居民海岛使用权期限届满之日起六个月内，拆除可能造成无居民海岛地形地貌、自然资源、生态环境破坏的用岛设施和构筑物", .duty⟩
theorem rule_33235bf33820_13 (e : Evidence) :
    review check_33235bf33820_13 e = outcome check_33235bf33820_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_33235bf33820_13.context = .yes ∧ e.party check_33235bf33820_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33235bf33820_13.action = .yes ∧ qualification check_33235bf33820_13 e = .yes :=
  review_iff check_33235bf33820_13 e
example : tests check_33235bf33820_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第二十四条（节选）　法律援助机构应当自作出给予法律援助决定之日起三日内，指派律师事务所、基层法律服务所、法律援助志愿者或者安排法律援助机构具有律师资格或者法律职业资格的工作人员承办案件，并将确定的法律援助人员姓名、联系方式告知受援人。
适用语境与履行义务
-/
def check_0418f6275e43_24 : Rule :=
  ⟨"法律援助机构", "法律援助机构", "", "自作出给予法律援助决定之日起三日内，指派律师事务所、基层法律服务所、法律援助志愿者或者安排法律援助机构具有律师资格或者法律职业资格的工作人员承办案件，并将确定的法律援助人员姓名、联系方式告知受援人", .duty⟩
theorem rule_0418f6275e43_24 (e : Evidence) :
    review check_0418f6275e43_24 e = outcome check_0418f6275e43_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0418f6275e43_24.context = .yes ∧ e.party check_0418f6275e43_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0418f6275e43_24.action = .yes ∧ qualification check_0418f6275e43_24 e = .yes :=
  review_iff check_0418f6275e43_24 e
example : tests check_0418f6275e43_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第三十二条（节选）　机关、团体、企业事业单位和其他组织应当做好刑满释放、解除劳动教养人员的帮教工作，预防和减少重新违法犯罪。
适用语境与履行义务
-/
def check_64d571494e35_32 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "机关、团体、企业事业单位和其他组织", "", "做好刑满释放、解除劳动教养人员的帮教工作，预防和减少重新违法犯罪", .duty⟩
theorem rule_64d571494e35_32 (e : Evidence) :
    review check_64d571494e35_32 e = outcome check_64d571494e35_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_32.context = .yes ∧ e.party check_64d571494e35_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_32.action = .yes ∧ qualification check_64d571494e35_32 e = .yes :=
  review_iff check_64d571494e35_32 e
example : tests check_64d571494e35_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第五条（节选）　铁路运输企业、铁路监督管理机构以及其他有关单位应当公开投诉、举报电话，或者运用移动终端、互联网等现代信息技术手段，为公众投诉、举报提供便利。
适用语境与履行义务
-/
def check_2defe9659d0d_5 : Rule :=
  ⟨"铁路运输企业、铁路监督管理机构以及其他有关单位", "铁路运输企业、铁路监督管理机构以及其他有关单位", "", "公开投诉、举报电话，或者运用移动终端、互联网等现代信息技术手段，为公众投诉、举报提供便利", .duty⟩
theorem rule_2defe9659d0d_5 (e : Evidence) :
    review check_2defe9659d0d_5 e = outcome check_2defe9659d0d_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_5.context = .yes ∧ e.party check_2defe9659d0d_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_5.action = .yes ∧ qualification check_2defe9659d0d_5 e = .yes :=
  review_iff check_2defe9659d0d_5 e
example : tests check_2defe9659d0d_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
