import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第十三条（节选）　常务委员会举行会议时，召开全体会议和分组会议，根据需要召开联组会议。
所据情况和办理记录
-/
def check_aff1184042ef_13 : Rule :=
  ⟨"常务委员会举行会议时，召开全体会议和分组会议，", .circumstance, "根据需要", "召开联组会议"⟩
theorem rule_aff1184042ef_13 (e : Evidence) :
    review check_aff1184042ef_13 e = .recorded ↔ e.scope check_aff1184042ef_13.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_aff1184042ef_13 e = .yes ∧ e.record check_aff1184042ef_13.action = .yes ∧
      e.follows check_aff1184042ef_13.basis check_aff1184042ef_13.action = .yes :=
  recorded_iff check_aff1184042ef_13 e
example : tests check_aff1184042ef_13 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第五条（节选）　县级以上人民政府科学技术行政部门依照职责负责管理、指导和协调科技成果转化工作。
授权范围和办理记录
-/
def check_5b27dbb86639_5 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门", .authorization, "依照职责", "负责管理、指导和协调科技成果转化工作"⟩
theorem rule_5b27dbb86639_5 (e : Evidence) :
    review check_5b27dbb86639_5 e = .recorded ↔ e.scope check_5b27dbb86639_5.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_5b27dbb86639_5 e = .yes ∧ e.record check_5b27dbb86639_5.action = .yes ∧
      e.follows check_5b27dbb86639_5.basis check_5b27dbb86639_5.action = .yes :=
  recorded_iff check_5b27dbb86639_5 e
example : tests check_5b27dbb86639_5 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第六条（节选）　县级以上人民政府及其有关部门对在组织参与全民阅读促进活动中作出突出贡献的单位和个人，按照规定给予表彰和奖励。
明示办理依据和办理记录
-/
def check_3627bc34ca93_6 : Rule :=
  ⟨"县级以上人民政府及其有关部门对在组织参与全民阅读促进活动中作出突出贡献的单位和个人，", .standard, "按照规定", "给予表彰和奖励"⟩
theorem rule_3627bc34ca93_6 (e : Evidence) :
    review check_3627bc34ca93_6 e = .recorded ↔ e.scope check_3627bc34ca93_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3627bc34ca93_6 e = .yes ∧ e.record check_3627bc34ca93_6.action = .yes ∧
      e.follows check_3627bc34ca93_6.basis check_3627bc34ca93_6.action = .yes :=
  recorded_iff check_3627bc34ca93_6 e
example : tests check_3627bc34ca93_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第六条（节选）　县级以上人民代表大会专门委员会、常委会工作委员会（以下简称有关专门委员会、工作委员会）按照各自职责，负责规范性文件的审查工作。
授权范围和办理记录
-/
def check_3643bcdc3a72_6 : Rule :=
  ⟨"县级以上人民代表大会专门委员会、常委会工作委员会（以下简称有关专门委员会、工作委员会）", .authorization, "按照各自职责", "负责规范性文件的审查工作"⟩
theorem rule_3643bcdc3a72_6 (e : Evidence) :
    review check_3643bcdc3a72_6 e = .recorded ↔ e.scope check_3643bcdc3a72_6.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_3643bcdc3a72_6 e = .yes ∧ e.record check_3643bcdc3a72_6.action = .yes ∧
      e.follows check_3643bcdc3a72_6.basis check_3643bcdc3a72_6.action = .yes :=
  recorded_iff check_3643bcdc3a72_6 e
example : tests check_3643bcdc3a72_6 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第七条（节选）　中国农业发展银行宁夏区分行及其分支机构（以下简称农业发展银行）按照国家有关规定，及时、足额安排储备粮所需信贷资金，并对信贷资金进行监管。
明示办理依据和办理记录
-/
def check_1fdda9137c3d_7 : Rule :=
  ⟨"中国农业发展银行宁夏区分行及其分支机构（以下简称农业发展银行）", .standard, "按照国家有关规定", "及时、足额安排储备粮所需信贷资金，并对信贷资金进行监管"⟩
theorem rule_1fdda9137c3d_7 (e : Evidence) :
    review check_1fdda9137c3d_7 e = .recorded ↔ e.scope check_1fdda9137c3d_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1fdda9137c3d_7 e = .yes ∧ e.record check_1fdda9137c3d_7.action = .yes ∧
      e.follows check_1fdda9137c3d_7.basis check_1fdda9137c3d_7.action = .yes :=
  recorded_iff check_1fdda9137c3d_7 e
example : tests check_1fdda9137c3d_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第二十四条（节选）　对村务监督委员会成员，根据工作情况给予适当补贴。
所据情况和办理记录
-/
def check_9726ff218fbc_24 : Rule :=
  ⟨"对村务监督委员会成员，", .circumstance, "根据工作情况", "给予适当补贴"⟩
theorem rule_9726ff218fbc_24 (e : Evidence) :
    review check_9726ff218fbc_24 e = .recorded ↔ e.scope check_9726ff218fbc_24.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9726ff218fbc_24 e = .yes ∧ e.record check_9726ff218fbc_24.action = .yes ∧
      e.follows check_9726ff218fbc_24.basis check_9726ff218fbc_24.action = .yes :=
  recorded_iff check_9726ff218fbc_24 e
example : tests check_9726ff218fbc_24 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第七条（节选）　审计机关依据法律、法规和国家其他有关财政收支、财务收支的规定进行审计评价，在法定职权范围内作出审计决定。
明示办理依据和办理记录
-/
def check_4fb2fbdb2a09_7 : Rule :=
  ⟨"审计机关", .standard, "依据法律、法规和国家其他有关财政收支、财务收支的规定", "进行审计评价，在法定职权范围内作出审计决定"⟩
theorem rule_4fb2fbdb2a09_7 (e : Evidence) :
    review check_4fb2fbdb2a09_7 e = .recorded ↔ e.scope check_4fb2fbdb2a09_7.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_4fb2fbdb2a09_7 e = .yes ∧ e.record check_4fb2fbdb2a09_7.action = .yes ∧
      e.follows check_4fb2fbdb2a09_7.basis check_4fb2fbdb2a09_7.action = .yes :=
  recorded_iff check_4fb2fbdb2a09_7 e
example : tests check_4fb2fbdb2a09_7 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二十六条（节选）　活动结束后按照捐赠协议履行捐赠义务，并将捐赠情况向社会公开。
明示办理依据和办理记录
-/
def check_7d1cdf90eea6_26 : Rule :=
  ⟨"活动结束后", .standard, "按照捐赠协议", "履行捐赠义务，并将捐赠情况向社会公开"⟩
theorem rule_7d1cdf90eea6_26 (e : Evidence) :
    review check_7d1cdf90eea6_26 e = .recorded ↔ e.scope check_7d1cdf90eea6_26.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_7d1cdf90eea6_26 e = .yes ∧ e.record check_7d1cdf90eea6_26.action = .yes ∧
      e.follows check_7d1cdf90eea6_26.basis check_7d1cdf90eea6_26.action = .yes :=
  recorded_iff check_7d1cdf90eea6_26 e
example : tests check_7d1cdf90eea6_26 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第八条（节选）　县级以上人民政府及其有关部门对在枸杞产业发展中做出突出贡献的组织和个人，按照规定予以表彰和奖励。
明示办理依据和办理记录
-/
def check_acb9fa39af93_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门对在枸杞产业发展中做出突出贡献的组织和个人，", .standard, "按照规定", "予以表彰和奖励"⟩
theorem rule_acb9fa39af93_8 (e : Evidence) :
    review check_acb9fa39af93_8 e = .recorded ↔ e.scope check_acb9fa39af93_8.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_acb9fa39af93_8 e = .yes ∧ e.record check_acb9fa39af93_8.action = .yes ∧
      e.follows check_acb9fa39af93_8.basis check_acb9fa39af93_8.action = .yes :=
  recorded_iff check_acb9fa39af93_8 e
example : tests check_acb9fa39af93_8 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第三十八条（节选）　鼓励机关、团体、企业事业单位和其他组织按照电子档案管理要求，对形成的电子文件单独以电子形式归档和移交。
明示办理依据和办理记录
-/
def check_ebb54f093d10_38 : Rule :=
  ⟨"鼓励机关、团体、企业事业单位和其他组织", .standard, "按照电子档案管理要求", "对形成的电子文件单独以电子形式归档和移交"⟩
theorem rule_ebb54f093d10_38 (e : Evidence) :
    review check_ebb54f093d10_38 e = .recorded ↔ e.scope check_ebb54f093d10_38.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_ebb54f093d10_38 e = .yes ∧ e.record check_ebb54f093d10_38.action = .yes ∧
      e.follows check_ebb54f093d10_38.basis check_ebb54f093d10_38.action = .yes :=
  recorded_iff check_ebb54f093d10_38 e
example : tests check_ebb54f093d10_38 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第二十一条（节选）　鼓励生态保护红线受益地区和生态保护红线所在地人民政府通过协商或者按照市场规则进行生态保护补偿。
明示办理依据和办理记录
-/
def check_b3316b2921b1_21 : Rule :=
  ⟨"鼓励生态保护红线受益地区和生态保护红线所在地人民政府通过协商或者", .standard, "按照市场规则", "进行生态保护补偿"⟩
theorem rule_b3316b2921b1_21 (e : Evidence) :
    review check_b3316b2921b1_21 e = .recorded ↔ e.scope check_b3316b2921b1_21.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_b3316b2921b1_21 e = .yes ∧ e.record check_b3316b2921b1_21.action = .yes ∧
      e.follows check_b3316b2921b1_21.basis check_b3316b2921b1_21.action = .yes :=
  recorded_iff check_b3316b2921b1_21 e
example : tests check_b3316b2921b1_21 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第三十七条（节选）　国家机关以及法律法规授权的具有管理公共事务职能的组织按照各自职责负责相关领域的守信激励和失信惩戒。
授权范围和办理记录
-/
def check_54615066a49c_37 : Rule :=
  ⟨"国家机关以及法律法规授权的具有管理公共事务职能的组织", .authorization, "按照各自职责", "负责相关领域的守信激励和失信惩戒"⟩
theorem rule_54615066a49c_37 (e : Evidence) :
    review check_54615066a49c_37 e = .recorded ↔ e.scope check_54615066a49c_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_54615066a49c_37 e = .yes ∧ e.record check_54615066a49c_37.action = .yes ∧
      e.follows check_54615066a49c_37.basis check_54615066a49c_37.action = .yes :=
  recorded_iff check_54615066a49c_37 e
example : tests check_54615066a49c_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四十二条（节选）　国家机关以及法律法规授权的具有管理公共事务职能的组织按照法律、法规、部门规章或者国务院政策文件规定的领域范围和标准认定严重失信主体名单。
明示办理依据和办理记录
-/
def check_54615066a49c_42 : Rule :=
  ⟨"国家机关以及法律法规授权的具有管理公共事务职能的组织", .standard, "按照法律、法规、部门规章或者国务院政策文件规定的领域范围和标准", "认定严重失信主体名单"⟩
theorem rule_54615066a49c_42 (e : Evidence) :
    review check_54615066a49c_42 e = .recorded ↔ e.scope check_54615066a49c_42.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_54615066a49c_42 e = .yes ∧ e.record check_54615066a49c_42.action = .yes ∧
      e.follows check_54615066a49c_42.basis check_54615066a49c_42.action = .yes :=
  recorded_iff check_54615066a49c_42 e
example : tests check_54615066a49c_42 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第二十二条（节选）　县级以上人民政府文化和旅游主管部门根据评审意见和公示结果，拟订本级非物质文化遗产代表性项目名录，报请本级人民政府批准、公布。
所据情况和办理记录
-/
def check_a37e4e8b3cfc_22 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", .circumstance, "根据评审意见和公示结果", "拟订本级非物质文化遗产代表性项目名录，报请本级人民政府批准、公布"⟩
theorem rule_a37e4e8b3cfc_22 (e : Evidence) :
    review check_a37e4e8b3cfc_22 e = .recorded ↔ e.scope check_a37e4e8b3cfc_22.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_a37e4e8b3cfc_22 e = .yes ∧ e.record check_a37e4e8b3cfc_22.action = .yes ∧
      e.follows check_a37e4e8b3cfc_22.basis check_a37e4e8b3cfc_22.action = .yes :=
  recorded_iff check_a37e4e8b3cfc_22 e
example : tests check_a37e4e8b3cfc_22 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
