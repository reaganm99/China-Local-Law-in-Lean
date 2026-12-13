import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第三条（节选）　本条例所称交通运输综合行政执法，是指交通运输主管部门履行公路路政、道路运政、水路运政、航道行政、地方海事行政、交通建设工程质量监督管理等交通运输领域行政检查、行政处罚以及与行政处罚相关的行政强制等执法职能的活动。
术语与末尾属类同一对象核对
-/
def check_8c9d85b768dd_3 : Rule :=
  ⟨"交通运输综合行政执法", "交通运输主管部门履行公路路政、道路运政、水路运政、航道行政、地方海事行政、交通建设工程质量监督管理等交通运输领域行政检查、行政处罚以及与行政处罚相关的行政强制等执法职能", "活动", none⟩
theorem rule_8c9d85b768dd_3 (e : Evidence) :
    positive (review check_8c9d85b768dd_3 e) ↔ confirmed check_8c9d85b768dd_3 e :=
  positive_iff check_8c9d85b768dd_3 e
example : tests check_8c9d85b768dd_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第四十四条（节选）　（一）科技成果，是指通过科学研究与技术开发所产生的具有实用价值的成果。
分项释义同一对象核对
-/
def check_5b27dbb86639_44 : Rule :=
  ⟨"科技成果", "通过科学研究与技术开发所产生的具有实用价值", "成果", none⟩
theorem rule_5b27dbb86639_44 (e : Evidence) :
    positive (review check_5b27dbb86639_44 e) ↔ confirmed check_5b27dbb86639_44 e :=
  positive_iff check_5b27dbb86639_44 e
example : tests check_5b27dbb86639_44 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第五条（节选）　房地产开发企业，是指以营利为目的，从事房地产开发经营活动的企业。
术语与末尾属类同一对象核对
-/
def check_e556c6cd0450_5 : Rule :=
  ⟨"房地产开发企业", "以营利为目的，从事房地产开发经营活动", "企业", none⟩
theorem rule_e556c6cd0450_5 (e : Evidence) :
    positive (review check_e556c6cd0450_5 e) ↔ confirmed check_e556c6cd0450_5 e :=
  positive_iff check_e556c6cd0450_5 e
example : tests check_e556c6cd0450_5 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三条（节选）　（一）数据，是指任何以电子或者其他方式对信息的记录。
分项释义同一对象核对
-/
def check_a517d136b85e_3 : Rule :=
  ⟨"数据", "任何以电子或者其他方式对信息", "记录", none⟩
theorem rule_a517d136b85e_3 (e : Evidence) :
    positive (review check_a517d136b85e_3 e) ↔ confirmed check_a517d136b85e_3 e :=
  positive_iff check_a517d136b85e_3 e
example : tests check_a517d136b85e_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第四十二条（节选）　（三）地理信息系统，是指在计算机软硬件支持下，把各种基础地理信息按照空间分布，以一定的格式输入、存储、检索、更新、显示、制图、综合分析和应用的计算机应用系统。
分项释义同一对象核对
-/
def check_2ddb56b6a1aa_42 : Rule :=
  ⟨"地理信息系统", "在计算机软硬件支持下，把各种基础地理信息按照空间分布，以一定的格式输入、存储、检索、更新、显示、制图、综合分析和应用", "计算机应用系统", none⟩
theorem rule_2ddb56b6a1aa_42 (e : Evidence) :
    positive (review check_2ddb56b6a1aa_42 e) ↔ confirmed check_2ddb56b6a1aa_42 e :=
  positive_iff check_2ddb56b6a1aa_42 e
example : tests check_2ddb56b6a1aa_42 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第五十六条（节选）　（一）燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气、人工煤气等。
释义及其明列示例核对
-/
def check_31dd8a21a374_56 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气）、液化石油气、人工煤气等"⟩
theorem rule_31dd8a21a374_56 (e : Evidence) :
    positive (review check_31dd8a21a374_56 e) ↔ confirmed check_31dd8a21a374_56 e :=
  positive_iff check_31dd8a21a374_56 e
example : tests check_31dd8a21a374_56 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二十五条（节选）　（一）地下电缆保护区，是指线路两侧各0.75米所形成的两平行线内的区域；
分项释义同一对象核对
-/
def check_cde6c0e0527e_25 : Rule :=
  ⟨"地下电缆保护区", "线路两侧各0.75米所形成的两平行线内", "区域", none⟩
theorem rule_cde6c0e0527e_25 (e : Evidence) :
    positive (review check_cde6c0e0527e_25 e) ↔ confirmed check_cde6c0e0527e_25 e :=
  positive_iff check_cde6c0e0527e_25 e
example : tests check_cde6c0e0527e_25 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第三条（节选）　本条例所称的社会科学普及，是指采用公众易于理解、接受和参与的方式，普及社会科学知识，倡导科学方法，传播科学思想，弘扬科学精神，传承文明，服务社会的活动。
术语与末尾属类同一对象核对
-/
def check_5f8f937f020a_3 : Rule :=
  ⟨"社会科学普及", "采用公众易于理解、接受和参与的方式，普及社会科学知识，倡导科学方法，传播科学思想，弘扬科学精神，传承文明，服务社会", "活动", none⟩
theorem rule_5f8f937f020a_3 (e : Evidence) :
    positive (review check_5f8f937f020a_3 e) ↔ confirmed check_5f8f937f020a_3 e :=
  positive_iff check_5f8f937f020a_3 e
example : tests check_5f8f937f020a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第三十九条（节选）　（一）计算机信息系统,是指由计算机及其相关的和配套的设备、设施(含网络)构成的,按照一定的应用目标和规则对信息进行采集、加工、存储、传输、检索等处理的人机系统。
分项释义同一对象核对
-/
def check_9eda0f7342eb_39 : Rule :=
  ⟨"计算机信息系统,", "由计算机及其相关的和配套的设备、设施(含网络)构成的,按照一定的应用目标和规则对信息进行采集、加工、存储、传输、检索等处理", "人机系统", none⟩
theorem rule_9eda0f7342eb_39 (e : Evidence) :
    positive (review check_9eda0f7342eb_39 e) ↔ confirmed check_9eda0f7342eb_39 e :=
  positive_iff check_9eda0f7342eb_39 e
example : tests check_9eda0f7342eb_39 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
