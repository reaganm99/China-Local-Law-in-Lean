import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第十二条（节选）　各级人民政府及其有关部门应当依照法定权限、程序、时限办理行政许可、行政确认、行政复议、行政裁决等行政管理和服务事项，简化办事流程，提高行政效率。
各级职责
-/
def check_319a5831a2b3_12 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "依照法定权限、程序、时限办理行政许可、行政确认、行政复议、行政裁决等行政管理和服务事项，简化办事流程，提高行政效率", false⟩
theorem rule_319a5831a2b3_12 (xs : List Entry) :
    review check_319a5831a2b3_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_319a5831a2b3_12 x :=
  witness _ _
example : tests check_319a5831a2b3_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第二十二条（节选）　县级以上人民政府及其有关部门应当推动本地区供应链核心企业加入依法设立的应收账款融资服务平台。
县级以上职责
-/
def check_319a5831a2b3_22 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "推动本地区供应链核心企业加入依法设立的应收账款融资服务平台", false⟩
theorem rule_319a5831a2b3_22 (xs : List Entry) :
    review check_319a5831a2b3_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_319a5831a2b3_22 x :=
  witness _ _
example : tests check_319a5831a2b3_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第二十六条（节选）　县级以上人民政府有关部门应当与平台共享有关信息。
县级以上职责
-/
def check_319a5831a2b3_26 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "与平台共享有关信息", false⟩
theorem rule_319a5831a2b3_26 (xs : List Entry) :
    review check_319a5831a2b3_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_319a5831a2b3_26 x :=
  witness _ _
example : tests check_319a5831a2b3_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门应当鼓励大型互联网企业和基础电信企业向中小企业开放计算、存储和数据资源，为创业创新提供大数据支撑。
县级以上职责
-/
def check_319a5831a2b3_32 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "鼓励大型互联网企业和基础电信企业向中小企业开放计算、存储和数据资源，为创业创新提供大数据支撑", false⟩
theorem rule_319a5831a2b3_32 (xs : List Entry) :
    review check_319a5831a2b3_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_319a5831a2b3_32 x :=
  witness _ _
example : tests check_319a5831a2b3_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门应当支持中小企业参加境内外展览展销活动。
县级以上职责
-/
def check_319a5831a2b3_45 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "支持中小企业参加境内外展览展销活动", false⟩
theorem rule_319a5831a2b3_45 (xs : List Entry) :
    review check_319a5831a2b3_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_319a5831a2b3_45 x :=
  witness _ _
example : tests check_319a5831a2b3_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第六十二条（节选）　县级以上人民政府及其有关部门应当建立和公开行政事业性收费目录清单、政府定价的经营服务性收费目录清单，动态化调整，常态化公示，规范对中小企业的收费行为。
县级以上职责
-/
def check_319a5831a2b3_62 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建立和公开行政事业性收费目录清单、政府定价的经营服务性收费目录清单，动态化调整，常态化公示，规范对中小企业的收费行为", false⟩
theorem rule_319a5831a2b3_62 (xs : List Entry) :
    review check_319a5831a2b3_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_319a5831a2b3_62 x :=
  witness _ _
example : tests check_319a5831a2b3_62 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进产业有序转移条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019483174fe54f8f
原文节选
第十二条（节选）　县级以上人民政府及有关部门应当落实生态环境分区管控要求，加强产业承接载体规划环境影响评价与建设项目环境影响评价联动，依法优化产业转移项目环境影响评价管理。
县级以上职责
-/
def check_267877168b3a_12 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "落实生态环境分区管控要求，加强产业承接载体规划环境影响评价与建设项目环境影响评价联动，依法优化产业转移项目环境影响评价管理", false⟩
theorem rule_267877168b3a_12 (xs : List Entry) :
    review check_267877168b3a_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_267877168b3a_12 x :=
  witness _ _
example : tests check_267877168b3a_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第九条（节选）　县级以上人民政府及其住房城乡建设、水利等部门应当支持民族地区完善城乡供水基础设施，推进村庄集中供水，保障饮水安全。
县级以上职责
-/
def check_f9501bf9e19b_9 : Rule := ⟨.countyUp, "县级以上人民政府及其住房城乡建设、水利等部门", "支持民族地区完善城乡供水基础设施，推进村庄集中供水，保障饮水安全", false⟩
theorem rule_f9501bf9e19b_9 (xs : List Entry) :
    review check_f9501bf9e19b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9501bf9e19b_9 x :=
  witness _ _
example : tests check_f9501bf9e19b_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第十一条（节选）　县级以上人民政府及其发展改革、工业和信息化等部门应当支持民族地区加强信息基础设施建设，引导基础电信运营商参与民族地区现代通信网络建设。
县级以上职责
-/
def check_f9501bf9e19b_11 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、工业和信息化等部门", "支持民族地区加强信息基础设施建设，引导基础电信运营商参与民族地区现代通信网络建设", false⟩
theorem rule_f9501bf9e19b_11 (xs : List Entry) :
    review check_f9501bf9e19b_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9501bf9e19b_11 x :=
  witness _ _
example : tests check_f9501bf9e19b_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第十六条（节选）　县级以上人民政府及其农业农村、林业等部门应当促进民族地区特色农林业、优势药材等资源开发，推动农特产品交易平台信息化建设。
县级以上职责
-/
def check_f9501bf9e19b_16 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、林业等部门", "促进民族地区特色农林业、优势药材等资源开发，推动农特产品交易平台信息化建设", false⟩
theorem rule_f9501bf9e19b_16 (xs : List Entry) :
    review check_f9501bf9e19b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9501bf9e19b_16 x :=
  witness _ _
example : tests check_f9501bf9e19b_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第二十条（节选）　县级以上人民政府及其住房城乡建设、农业农村等部门应当推进城乡环境整治，统筹安排生态宜居美丽乡村建设补助资金，优先支持民族地区农村人居环境整治。
县级以上职责
-/
def check_f9501bf9e19b_20 : Rule := ⟨.countyUp, "县级以上人民政府及其住房城乡建设、农业农村等部门", "推进城乡环境整治，统筹安排生态宜居美丽乡村建设补助资金，优先支持民族地区农村人居环境整治", false⟩
theorem rule_f9501bf9e19b_20 (xs : List Entry) :
    review check_f9501bf9e19b_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9501bf9e19b_20 x :=
  witness _ _
example : tests check_f9501bf9e19b_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第二十一条（节选）　县级以上人民政府及生态环境、工业和信息化等部门应当支持民族地区严格执行产业准入环保要求，淘汰高污染、高排放的落后产能，实施清洁生产技术改造等节能减排措施。
县级以上职责
-/
def check_f9501bf9e19b_21 : Rule := ⟨.countyUp, "县级以上人民政府及生态环境、工业和信息化等部门", "支持民族地区严格执行产业准入环保要求，淘汰高污染、高排放的落后产能，实施清洁生产技术改造等节能减排措施", false⟩
theorem rule_f9501bf9e19b_21 (xs : List Entry) :
    review check_f9501bf9e19b_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9501bf9e19b_21 x :=
  witness _ _
example : tests check_f9501bf9e19b_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第三十四条（节选）　县级以上人民政府及其文化和旅游、体育等部门应当加强民族地区公共文化体育设施建设，扶持发展全民健身事业，完善乡村文化体育服务网络。
县级以上职责
-/
def check_f9501bf9e19b_34 : Rule := ⟨.countyUp, "县级以上人民政府及其文化和旅游、体育等部门", "加强民族地区公共文化体育设施建设，扶持发展全民健身事业，完善乡村文化体育服务网络", false⟩
theorem rule_f9501bf9e19b_34 (xs : List Entry) :
    review check_f9501bf9e19b_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9501bf9e19b_34 x :=
  witness _ _
example : tests check_f9501bf9e19b_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进民族地区发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b696677be3d06
原文节选
第三十七条（节选）　县级以上人民政府民族工作部门应当开展民族政策法律法规的宣传教育，推动新闻媒体、窗口单位、服务行业加强民族政策法律法规培训。
县级以上职责
-/
def check_f9501bf9e19b_37 : Rule := ⟨.countyUp, "县级以上人民政府民族工作部门", "开展民族政策法律法规的宣传教育，推动新闻媒体、窗口单位、服务行业加强民族政策法律法规培训", false⟩
theorem rule_f9501bf9e19b_37 (xs : List Entry) :
    review check_f9501bf9e19b_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9501bf9e19b_37 x :=
  witness _ _
example : tests check_f9501bf9e19b_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第八条（节选）　县级以上人民政府海洋经济、自然资源、教育、文化和旅游、广播电视等有关主管部门应当加强海洋意识教育、海洋科普和海洋资源保护利用宣传，弘扬海洋文化。
县级以上职责
-/
def check_16d08a6506ba_8 : Rule := ⟨.countyUp, "县级以上人民政府海洋经济、自然资源、教育、文化和旅游、广播电视等有关主管部门", "加强海洋意识教育、海洋科普和海洋资源保护利用宣传，弘扬海洋文化", false⟩
theorem rule_16d08a6506ba_8 (xs : List Entry) :
    review check_16d08a6506ba_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16d08a6506ba_8 x :=
  witness _ _
example : tests check_16d08a6506ba_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进海洋经济高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210b07a58077b
原文节选
第三十二条（节选）　县级以上人民政府及市场监管等有关主管部门应当促进海洋领域知识产权的创造和运用，加强对知识产权的保护、管理和服务，完善知识产权维权机制。
县级以上职责
-/
def check_16d08a6506ba_32 : Rule := ⟨.countyUp, "县级以上人民政府及市场监管等有关主管部门", "促进海洋领域知识产权的创造和运用，加强对知识产权的保护、管理和服务，完善知识产权维权机制", false⟩
theorem rule_16d08a6506ba_32 (xs : List Entry) :
    review check_16d08a6506ba_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16d08a6506ba_32 x :=
  witness _ _
example : tests check_16d08a6506ba_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第二十一条（节选）　县级以上人民政府科学技术主管部门和其他有关部门应当根据职责分工，为企业获取所需的科技成果提供帮助和支持。
县级以上职责
-/
def check_2f3252d08cc9_21 : Rule := ⟨.countyUp, "县级以上人民政府科学技术主管部门和其他有关部门", "根据职责分工，为企业获取所需的科技成果提供帮助和支持", false⟩
theorem rule_2f3252d08cc9_21 (xs : List Entry) :
    review check_2f3252d08cc9_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f3252d08cc9_21 x :=
  witness _ _
example : tests check_2f3252d08cc9_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第三十一条（节选）　县级以上人民政府应当在基础设施建设、人才培养及其他相关方面对科技成果转化给予支持和保障。
县级以上职责
-/
def check_2f3252d08cc9_31 : Rule := ⟨.countyUp, "县级以上人民政府", "在基础设施建设、人才培养及其他相关方面对科技成果转化给予支持和保障", false⟩
theorem rule_2f3252d08cc9_31 (xs : List Entry) :
    review check_2f3252d08cc9_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f3252d08cc9_31 x :=
  witness _ _
example : tests check_2f3252d08cc9_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第二十一条（节选）　任何单位和个人不得毁坏或者擅自移动安全保护区提示、警示标志。
普遍禁止
-/
def check_aa3c24ee55fb_21 : Rule := ⟨.publicActors, "任何单位和个人", "毁坏或者擅自移动安全保护区提示、警示标志", true⟩
theorem rule_aa3c24ee55fb_21 (xs : List Entry) :
    review check_aa3c24ee55fb_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa3c24ee55fb_21 x :=
  witness _ _
example : tests check_aa3c24ee55fb_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照职责分工，做好促进革命老区发展相关工作。
县级以上职责
-/
def check_559d4d0ca74f_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照职责分工，做好促进革命老区发展相关工作", false⟩
theorem rule_559d4d0ca74f_5 (xs : List Entry) :
    review check_559d4d0ca74f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_559d4d0ca74f_5 x :=
  witness _ _
example : tests check_559d4d0ca74f_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第十六条（节选）　县级以上人民政府应当逐步提高革命老区社会保障水平，加强社会服务体系建设，优先支持革命老区建设社会福利中心。
县级以上职责
-/
def check_559d4d0ca74f_16 : Rule := ⟨.countyUp, "县级以上人民政府", "逐步提高革命老区社会保障水平，加强社会服务体系建设，优先支持革命老区建设社会福利中心", false⟩
theorem rule_559d4d0ca74f_16 (xs : List Entry) :
    review check_559d4d0ca74f_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_559d4d0ca74f_16 x :=
  witness _ _
example : tests check_559d4d0ca74f_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第二十条（节选）　县级以上人民政府应当支持革命老区建设特色小镇和特色小城镇，推进特色产业与城镇融合发展。
县级以上职责
-/
def check_559d4d0ca74f_20 : Rule := ⟨.countyUp, "县级以上人民政府", "支持革命老区建设特色小镇和特色小城镇，推进特色产业与城镇融合发展", false⟩
theorem rule_559d4d0ca74f_20 (xs : List Entry) :
    review check_559d4d0ca74f_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_559d4d0ca74f_20 x :=
  witness _ _
example : tests check_559d4d0ca74f_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第二十一条（节选）　县级以上人民政府应当支持革命老区因地制宜发展乡村休闲旅游、健康养生、农村电子商务等乡村新型服务业，采取多种措施完善相关配套设施。
县级以上职责
-/
def check_559d4d0ca74f_21 : Rule := ⟨.countyUp, "县级以上人民政府", "支持革命老区因地制宜发展乡村休闲旅游、健康养生、农村电子商务等乡村新型服务业，采取多种措施完善相关配套设施", false⟩
theorem rule_559d4d0ca74f_21 (xs : List Entry) :
    review check_559d4d0ca74f_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_559d4d0ca74f_21 x :=
  witness _ _
example : tests check_559d4d0ca74f_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第二十四条（节选）　县级以上人民政府应当严格执行产业环境准入规定，推动革命老区产业集中入园发展，支持革命老区工业企业清洁生产技术改造和产业园区循环化改造。
县级以上职责
-/
def check_559d4d0ca74f_24 : Rule := ⟨.countyUp, "县级以上人民政府", "严格执行产业环境准入规定，推动革命老区产业集中入园发展，支持革命老区工业企业清洁生产技术改造和产业园区循环化改造", false⟩
theorem rule_559d4d0ca74f_24 (xs : List Entry) :
    review check_559d4d0ca74f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_559d4d0ca74f_24 x :=
  witness _ _
example : tests check_559d4d0ca74f_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第六条（节选）　县级以上人民政府应当推动基本公共体育服务向基层延伸，以农村地区和城市社区为重点推进基本公共体育服务均等化，重点扶持革命老区、少数民族地区、贫困地区发展全民健身事业。
县级以上职责
-/
def check_38b348623363_6 : Rule := ⟨.countyUp, "县级以上人民政府", "推动基本公共体育服务向基层延伸，以农村地区和城市社区为重点推进基本公共体育服务均等化，重点扶持革命老区、少数民族地区、贫困地区发展全民健身事业", false⟩
theorem rule_38b348623363_6 (xs : List Entry) :
    review check_38b348623363_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38b348623363_6 x :=
  witness _ _
example : tests check_38b348623363_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第十七条（节选）　村民委员会、居民委员会应当根据村民、居民的需求，组织开展小型多样的全民健身活动和赛事。
村居委员会职责
-/
def check_38b348623363_17 : Rule := ⟨.committees, "村民委员会、居民委员会", "根据村民、居民的需求，组织开展小型多样的全民健身活动和赛事", false⟩
theorem rule_38b348623363_17 (xs : List Entry) :
    review check_38b348623363_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38b348623363_17 x :=
  witness _ _
example : tests check_38b348623363_17 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第二十三条（节选）　各级人民政府应当在保障安全、合法利用的前提下，充分利用现有设施、山岭、荒草地、河漫滩、废弃矿山等未利用土地，以及郊野公园、城市公园、公共绿地、河湖沿岸、城市高架桥底等空间因地制宜配置公共体育设施。
各级职责
-/
def check_38b348623363_23 : Rule := ⟨.localLevels, "各级人民政府", "在保障安全、合法利用的前提下，充分利用现有设施、山岭、荒草地、河漫滩、废弃矿山等未利用土地，以及郊野公园、城市公园、公共绿地、河湖沿岸、城市高架桥底等空间因地制宜配置公共体育设施", false⟩
theorem rule_38b348623363_23 (xs : List Entry) :
    review check_38b348623363_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38b348623363_23 x :=
  witness _ _
example : tests check_38b348623363_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第四十五条（节选）　县级以上人民政府体育主管部门应当加强对高危险性体育项目经营活动的监督检查。
县级以上职责
-/
def check_38b348623363_45 : Rule := ⟨.countyUp, "县级以上人民政府体育主管部门", "加强对高危险性体育项目经营活动的监督检查", false⟩
theorem rule_38b348623363_45 (xs : List Entry) :
    review check_38b348623363_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38b348623363_45 x :=
  witness _ _
example : tests check_38b348623363_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第四十七条（节选）　县级以上人民政府卫生健康、体育等主管部门应当推行体医结合的疾病管理与健康服务模式，推进运动处方库建设，设立医疗运动康复门诊，发挥全民健身在健康促进、慢性病预防和康复等方面的作用。
县级以上职责
-/
def check_38b348623363_47 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、体育等主管部门", "推行体医结合的疾病管理与健康服务模式，推进运动处方库建设，设立医疗运动康复门诊，发挥全民健身在健康促进、慢性病预防和康复等方面的作用", false⟩
theorem rule_38b348623363_47 (xs : List Entry) :
    review check_38b348623363_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38b348623363_47 x :=
  witness _ _
example : tests check_38b348623363_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照各自职责做好相关全民阅读促进工作。
县级以上职责
-/
def check_ef7378746420_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责做好相关全民阅读促进工作", false⟩
theorem rule_ef7378746420_5 (xs : List Entry) :
    review check_ef7378746420_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef7378746420_5 x :=
  witness _ _
example : tests check_ef7378746420_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第十六条（节选）　县级以上人民政府应当根据本地实际定期举办读书节等活动。
县级以上职责
-/
def check_ef7378746420_16 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本地实际定期举办读书节等活动", false⟩
theorem rule_ef7378746420_16 (xs : List Entry) :
    review check_ef7378746420_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef7378746420_16 x :=
  witness _ _
example : tests check_ef7378746420_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0a7c04a07049
原文节选
第二十四条（节选）　各级人民政府及其有关部门、村民委员会、居民委员会和相关社会服务机构应当为老年人提供符合其特点和需求的阅读服务。
各级职责
-/
def check_ef7378746420_24 : Rule := ⟨.localLevels, "各级人民政府及其有关部门、村民委员会、居民委员会和相关社会服务机构", "为老年人提供符合其特点和需求的阅读服务", false⟩
theorem rule_ef7378746420_24 (xs : List Entry) :
    review check_ef7378746420_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef7378746420_24 x :=
  witness _ _
example : tests check_ef7378746420_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第四十二条（节选）　各级人民政府应当加大对公共文化设施利用、公共文化服务和产品供给等方面的宣传力度，采取便于公众知晓的方式提供本地公共文化服务信息，建立反映公众文化需求的征询反馈制度和有公众参与的公共文化服务考核评价制度，并将征询反馈结果作为调整公共文化服务内容的参考，将考核评价结果作为确定补贴或者奖励的依据。
各级职责
-/
def check_984b277318d8_42 : Rule := ⟨.localLevels, "各级人民政府", "加大对公共文化设施利用、公共文化服务和产品供给等方面的宣传力度，采取便于公众知晓的方式提供本地公共文化服务信息，建立反映公众文化需求的征询反馈制度和有公众参与的公共文化服务考核评价制度，并将征询反馈结果作为调整公共文化服务内容的参考，将考核评价结果作为确定补贴或者奖励的依据", false⟩
theorem rule_984b277318d8_42 (xs : List Entry) :
    review check_984b277318d8_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_984b277318d8_42 x :=
  witness _ _
example : tests check_984b277318d8_42 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第四条（节选）　各级人民政府自然资源、住房城乡建设、市场监督管理、公安、水利、生态环境等部门应当在各自职责范围内协助交通主管部门、公路管理机构做好公路的建设和管理工作。
各级职责
-/
def check_98c9515980b5_4 : Rule := ⟨.localLevels, "各级人民政府自然资源、住房城乡建设、市场监督管理、公安、水利、生态环境等部门", "在各自职责范围内协助交通主管部门、公路管理机构做好公路的建设和管理工作", false⟩
theorem rule_98c9515980b5_4 (xs : List Entry) :
    review check_98c9515980b5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98c9515980b5_4 x :=
  witness _ _
example : tests check_98c9515980b5_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第十五条（节选）　各级人民政府交通主管部门、公路管理机构应当认真履行职责，依法管理和保护公路，保障公路的完好、安全和畅通。
各级职责
-/
def check_98c9515980b5_15 : Rule := ⟨.localLevels, "各级人民政府交通主管部门、公路管理机构", "认真履行职责，依法管理和保护公路，保障公路的完好、安全和畅通", false⟩
theorem rule_98c9515980b5_15 (xs : List Entry) :
    review check_98c9515980b5_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98c9515980b5_15 x :=
  witness _ _
example : tests check_98c9515980b5_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第七条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织的功能和优势，协助做好养老服务工作。
村居委员会职责
-/
def check_5097f06455cc_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织的功能和优势，协助做好养老服务工作", false⟩
theorem rule_5097f06455cc_7 (xs : List Entry) :
    review check_5097f06455cc_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_7 x :=
  witness _ _
example : tests check_5097f06455cc_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第十四条（节选）　县级以上人民政府及其有关部门应当推动道路、公共建筑、公共交通设施、公共交通工具、居住建筑、居住区无障碍设施的建设，支持高龄、失能或者部分失能、残疾等老年人家庭开展适应老年人生活特点和安全需要的家庭住宅无障碍改造。
县级以上职责
-/
def check_5097f06455cc_14 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "推动道路、公共建筑、公共交通设施、公共交通工具、居住建筑、居住区无障碍设施的建设，支持高龄、失能或者部分失能、残疾等老年人家庭开展适应老年人生活特点和安全需要的家庭住宅无障碍改造", false⟩
theorem rule_5097f06455cc_14 (xs : List Entry) :
    review check_5097f06455cc_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_14 x :=
  witness _ _
example : tests check_5097f06455cc_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处应当推动机构养老和居家社区养老服务融合发展，支持嵌入社区式养老机构建设，鼓励养老机构利用自身设施和服务资源为老年人提供居家社区养老服务，为老年人的家庭成员或者家政服务人员提供技能培训等延伸性服务，实现养老服务资源共享。
乡镇和街道职责
-/
def check_5097f06455cc_23 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "推动机构养老和居家社区养老服务融合发展，支持嵌入社区式养老机构建设，鼓励养老机构利用自身设施和服务资源为老年人提供居家社区养老服务，为老年人的家庭成员或者家政服务人员提供技能培训等延伸性服务，实现养老服务资源共享", false⟩
theorem rule_5097f06455cc_23 (xs : List Entry) :
    review check_5097f06455cc_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_23 x :=
  witness _ _
example : tests check_5097f06455cc_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处应当引导村民委员会、居民委员会探索互助养老模式，支持通过邻里互助、亲友相助、志愿服务等模式发展互助养老服务，鼓励有条件的集体经济组织资助发展农村互助养老。
乡镇和街道职责
-/
def check_5097f06455cc_26 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "引导村民委员会、居民委员会探索互助养老模式，支持通过邻里互助、亲友相助、志愿服务等模式发展互助养老服务，鼓励有条件的集体经济组织资助发展农村互助养老", false⟩
theorem rule_5097f06455cc_26 (xs : List Entry) :
    review check_5097f06455cc_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_26 x :=
  witness _ _
example : tests check_5097f06455cc_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第二十七条（节选）　村民委员会、居民委员会应当协助政府调查、登记本辖区内老年人基本信息和养老服务需求，向本辖区内老年人宣传居家社区养老服务，组织老年人开展文体娱乐、互助养老、志愿服务等活动，收集和反映老年人对居家社区养老服务的意见、建议。
村居委员会职责
-/
def check_5097f06455cc_27 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助政府调查、登记本辖区内老年人基本信息和养老服务需求，向本辖区内老年人宣传居家社区养老服务，组织老年人开展文体娱乐、互助养老、志愿服务等活动，收集和反映老年人对居家社区养老服务的意见、建议", false⟩
theorem rule_5097f06455cc_27 (xs : List Entry) :
    review check_5097f06455cc_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_27 x :=
  witness _ _
example : tests check_5097f06455cc_27 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第三十九条（节选）　县级以上人民政府及其卫生健康、民政等行政主管部门应当建立健全医养结合机制，根据本地老年人口数量和分布情况，统筹布局本行政区域内的医疗卫生和养老服务资源，促进医疗卫生和养老服务融合发展。
县级以上职责
-/
def check_5097f06455cc_39 : Rule := ⟨.countyUp, "县级以上人民政府及其卫生健康、民政等行政主管部门", "建立健全医养结合机制，根据本地老年人口数量和分布情况，统筹布局本行政区域内的医疗卫生和养老服务资源，促进医疗卫生和养老服务融合发展", false⟩
theorem rule_5097f06455cc_39 (xs : List Entry) :
    review check_5097f06455cc_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_39 x :=
  witness _ _
example : tests check_5097f06455cc_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第四十条（节选）　县级以上人民政府民政、卫生健康行政主管部门应当支持养老机构、从事居家社区养老服务的组织引入医疗资源，与医疗卫生机构开展协议合作，推动二级以上医院与养老机构开展合作共建，在医疗护理技术、转诊服务等方面建立合作关系。
县级以上职责
-/
def check_5097f06455cc_40 : Rule := ⟨.countyUp, "县级以上人民政府民政、卫生健康行政主管部门", "支持养老机构、从事居家社区养老服务的组织引入医疗资源，与医疗卫生机构开展协议合作，推动二级以上医院与养老机构开展合作共建，在医疗护理技术、转诊服务等方面建立合作关系", false⟩
theorem rule_5097f06455cc_40 (xs : List Entry) :
    review check_5097f06455cc_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_40 x :=
  witness _ _
example : tests check_5097f06455cc_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第四十二条（节选）　县级以上人民政府卫生健康、民政等行政主管部门应当支持医疗卫生机构按照规定设立养老机构、建设养老服务设施，为老年人提供集中居住、生活照料、康复护理、医疗保健等服务。
县级以上职责
-/
def check_5097f06455cc_42 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政等行政主管部门", "支持医疗卫生机构按照规定设立养老机构、建设养老服务设施，为老年人提供集中居住、生活照料、康复护理、医疗保健等服务", false⟩
theorem rule_5097f06455cc_42 (xs : List Entry) :
    review check_5097f06455cc_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_42 x :=
  witness _ _
example : tests check_5097f06455cc_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第四十八条（节选）　县级以上人民政府人力资源社会保障、卫生健康、民政等行政主管部门应当依托社会培训机构、职业学校、技工学校、养老服务组织、医疗卫生机构等建立养老服务实训基地，加强养老服务从业人员技能培训和鉴定工作。
县级以上职责
-/
def check_5097f06455cc_48 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障、卫生健康、民政等行政主管部门", "依托社会培训机构、职业学校、技工学校、养老服务组织、医疗卫生机构等建立养老服务实训基地，加强养老服务从业人员技能培训和鉴定工作", false⟩
theorem rule_5097f06455cc_48 (xs : List Entry) :
    review check_5097f06455cc_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_48 x :=
  witness _ _
example : tests check_5097f06455cc_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第五十二条（节选）　县级以上人民政府人力资源社会保障、卫生健康行政主管部门应当完善养老服务专业技术人员薪酬与职称评定等激励机制。
县级以上职责
-/
def check_5097f06455cc_52 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障、卫生健康行政主管部门", "完善养老服务专业技术人员薪酬与职称评定等激励机制", false⟩
theorem rule_5097f06455cc_52 (xs : List Entry) :
    review check_5097f06455cc_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_52 x :=
  witness _ _
example : tests check_5097f06455cc_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第六十八条（节选）　县级以上人民政府自然资源、住房城乡建设、民政等行政主管部门应当会同有关部门，定期对养老服务设施的规划和建设情况进行监督检查。
县级以上职责
-/
def check_5097f06455cc_68 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、住房城乡建设、民政等行政主管部门", "会同有关部门，定期对养老服务设施的规划和建设情况进行监督检查", false⟩
theorem rule_5097f06455cc_68 (xs : List Entry) :
    review check_5097f06455cc_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5097f06455cc_68 x :=
  witness _ _
example : tests check_5097f06455cc_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第七条（节选）　任何单位和个人不得强迫或者变相强迫农民和农业生产经营组织购买其指定的农业机械产品。
普遍禁止
-/
def check_4180d4cc159d_7 : Rule := ⟨.publicActors, "任何单位和个人", "强迫或者变相强迫农民和农业生产经营组织购买其指定的农业机械产品", true⟩
theorem rule_4180d4cc159d_7 (xs : List Entry) :
    review check_4180d4cc159d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4180d4cc159d_7 x :=
  witness _ _
example : tests check_4180d4cc159d_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第十五条（节选）　县级以上人民政府水行政主管部门应当加强对供水单位确定工作的监督指导。
县级以上职责
-/
def check_941dbcbe1aaf_15 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "加强对供水单位确定工作的监督指导", false⟩
theorem rule_941dbcbe1aaf_15 (xs : List Entry) :
    review check_941dbcbe1aaf_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_941dbcbe1aaf_15 x :=
  witness _ _
example : tests check_941dbcbe1aaf_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第二十四条（节选）　县级以上人民政府应当指导供水单位采取合理方式收缴水费。
县级以上职责
-/
def check_941dbcbe1aaf_24 : Rule := ⟨.countyUp, "县级以上人民政府", "指导供水单位采取合理方式收缴水费", false⟩
theorem rule_941dbcbe1aaf_24 (xs : List Entry) :
    review check_941dbcbe1aaf_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_941dbcbe1aaf_24 x :=
  witness _ _
example : tests check_941dbcbe1aaf_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第四十一条（节选）　任何单位和个人不得故意损毁、擅自移动或者拆除超限技术监控设施设备。
普遍禁止
-/
def check_03304b9e1c24_41 : Rule := ⟨.publicActors, "任何单位和个人", "故意损毁、擅自移动或者拆除超限技术监控设施设备", true⟩
theorem rule_03304b9e1c24_41 (xs : List Entry) :
    review check_03304b9e1c24_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_03304b9e1c24_41 x :=
  witness _ _
example : tests check_03304b9e1c24_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第五十一条（节选）　县级以上人民政府财政和交通运输主管部门应当建立农村公路建设、养护资金的绩效评价机制。
县级以上职责
-/
def check_03304b9e1c24_51 : Rule := ⟨.countyUp, "县级以上人民政府财政和交通运输主管部门", "建立农村公路建设、养护资金的绩效评价机制", false⟩
theorem rule_03304b9e1c24_51 (xs : List Entry) :
    review check_03304b9e1c24_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_03304b9e1c24_51 x :=
  witness _ _
example : tests check_03304b9e1c24_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第三十六条（节选）　乡镇人民政府、街道办事处应当组织农村集体经济组织按照规定填写资产统计报表，做好资产统计报告工作。
乡镇和街道职责
-/
def check_4726bd58a5b3_36 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织农村集体经济组织按照规定填写资产统计报表，做好资产统计报告工作", false⟩
theorem rule_4726bd58a5b3_36 (xs : List Entry) :
    review check_4726bd58a5b3_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4726bd58a5b3_36 x :=
  witness _ _
example : tests check_4726bd58a5b3_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd070e3c1eeb
原文节选
第二十六条（节选）　任何组织和个人不得接收未经指定通道检查站查验或者未提供铁路、航空、航运等运输凭证输入的动物、动物产品。
普遍禁止
-/
def check_6697d04bee62_26 : Rule := ⟨.publicActors, "任何组织和个人", "接收未经指定通道检查站查验或者未提供铁路、航空、航运等运输凭证输入的动物、动物产品", true⟩
theorem rule_6697d04bee62_26 (xs : List Entry) :
    review check_6697d04bee62_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6697d04bee62_26 x :=
  witness _ _
example : tests check_6697d04bee62_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第十条（节选）　县级以上人民政府人力资源社会保障行政部门应当为华侨就业提供职业指导、职业培训、职业介绍以及就业援助服务。
县级以上职责
-/
def check_09e86461a432_10 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障行政部门", "为华侨就业提供职业指导、职业培训、职业介绍以及就业援助服务", false⟩
theorem rule_09e86461a432_10 (xs : List Entry) :
    review check_09e86461a432_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09e86461a432_10 x :=
  witness _ _
example : tests check_09e86461a432_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第十八条（节选）　任何组织和个人不得非法截留、扣缴或者以其他方式侵占华侨的土地流转收益。
普遍禁止
-/
def check_09e86461a432_18 : Rule := ⟨.publicActors, "任何组织和个人", "非法截留、扣缴或者以其他方式侵占华侨的土地流转收益", true⟩
theorem rule_09e86461a432_18 (xs : List Entry) :
    review check_09e86461a432_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09e86461a432_18 x :=
  witness _ _
example : tests check_09e86461a432_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b6960b9f43ccc
原文节选
第二十七条（节选）　任何组织和个人不得违反法律、法规的规定，强制或者变相强制华侨投资企业参加各类培训、评比、鉴定、考核、赞助、捐赠等活动。
普遍禁止
-/
def check_09e86461a432_27 : Rule := ⟨.publicActors, "任何组织和个人", "违反法律、法规的规定，强制或者变相强制华侨投资企业参加各类培训、评比、鉴定、考核、赞助、捐赠等活动", true⟩
theorem rule_09e86461a432_27 (xs : List Entry) :
    review check_09e86461a432_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09e86461a432_27 x :=
  witness _ _
example : tests check_09e86461a432_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文节选
第六条（节选）　县级以上人民政府应当根据当地实际，在充分了解市场、行业需求并征求社会公众和相关企业意见的基础上，规划建设危险货物运输车辆停车场地。
县级以上职责
-/
def check_65a54c1eeb4b_6 : Rule := ⟨.countyUp, "县级以上人民政府", "根据当地实际，在充分了解市场、行业需求并征求社会公众和相关企业意见的基础上，规划建设危险货物运输车辆停车场地", false⟩
theorem rule_65a54c1eeb4b_6 (xs : List Entry) :
    review check_65a54c1eeb4b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65a54c1eeb4b_6 x :=
  witness _ _
example : tests check_65a54c1eeb4b_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第二十四条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志牌。
普遍禁止
-/
def check_4d2c208bd80d_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志牌", true⟩
theorem rule_4d2c208bd80d_24 (xs : List Entry) :
    review check_4d2c208bd80d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d2c208bd80d_24 x :=
  witness _ _
example : tests check_4d2c208bd80d_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第三十六条（节选）　县级以上人民政府有关部门应当加强对商业化运营过程中历史文化资源保护落实情况的监督和指导。
县级以上职责
-/
def check_4d2c208bd80d_36 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强对商业化运营过程中历史文化资源保护落实情况的监督和指导", false⟩
theorem rule_4d2c208bd80d_36 (xs : List Entry) :
    review check_4d2c208bd80d_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d2c208bd80d_36 x :=
  witness _ _
example : tests check_4d2c208bd80d_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第二十五条（节选）　任何单位和个人不得侵占、挪用、调换、私分。
普遍禁止
-/
def check_88046a98248f_25 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、挪用、调换、私分", true⟩
theorem rule_88046a98248f_25 (xs : List Entry) :
    review check_88046a98248f_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88046a98248f_25 x :=
  witness _ _
example : tests check_88046a98248f_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第三十条（节选）　乡镇人民政府、街道办事处应当加强本辖区固体废物污染环境防治的日常巡查和隐患排查。
乡镇和街道职责
-/
def check_1a1749b365d1_30 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强本辖区固体废物污染环境防治的日常巡查和隐患排查", false⟩
theorem rule_1a1749b365d1_30 (xs : List Entry) :
    review check_1a1749b365d1_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1a1749b365d1_30 x :=
  witness _ _
example : tests check_1a1749b365d1_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当确定专人负责国防教育工作,组织开展国防教育活动。
乡镇和街道职责
-/
def check_39cdaeadabad_9 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定专人负责国防教育工作,组织开展国防教育活动", false⟩
theorem rule_39cdaeadabad_9 (xs : List Entry) :
    review check_39cdaeadabad_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39cdaeadabad_9 x :=
  witness _ _
example : tests check_39cdaeadabad_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第六条（节选）　各级人民政府应当按照国家和省有关规定组织编制国土空间规划。
各级职责
-/
def check_1495b88b4382_6 : Rule := ⟨.localLevels, "各级人民政府", "按照国家和省有关规定组织编制国土空间规划", false⟩
theorem rule_1495b88b4382_6 (xs : List Entry) :
    review check_1495b88b4382_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1495b88b4382_6 x :=
  witness _ _
example : tests check_1495b88b4382_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第十四条（节选）　县级以上人民政府应当每年对下一级人民政府耕地保护责任目标落实情况进行考核。
县级以上职责
-/
def check_1495b88b4382_14 : Rule := ⟨.countyUp, "县级以上人民政府", "每年对下一级人民政府耕地保护责任目标落实情况进行考核", false⟩
theorem rule_1495b88b4382_14 (xs : List Entry) :
    review check_1495b88b4382_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1495b88b4382_14 x :=
  witness _ _
example : tests check_1495b88b4382_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第二十二条（节选）　县级以上人民政府应当加强对耕地耕作层的保护，依法对建设所占用耕地耕作层的土壤利用作出合理安排。
县级以上职责
-/
def check_1495b88b4382_22 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对耕地耕作层的保护，依法对建设所占用耕地耕作层的土壤利用作出合理安排", false⟩
theorem rule_1495b88b4382_22 (xs : List Entry) :
    review check_1495b88b4382_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1495b88b4382_22 x :=
  witness _ _
example : tests check_1495b88b4382_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第三十六条（节选）　县级以上人民政府应当将被征地农民纳入相应的养老等社会保障体系，依法安排被征地农民的社会保障费用。
县级以上职责
-/
def check_1495b88b4382_36 : Rule := ⟨.countyUp, "县级以上人民政府", "将被征地农民纳入相应的养老等社会保障体系，依法安排被征地农民的社会保障费用", false⟩
theorem rule_1495b88b4382_36 (xs : List Entry) :
    review check_1495b88b4382_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1495b88b4382_36 x :=
  witness _ _
example : tests check_1495b88b4382_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第四十一条（节选）　县级以上人民政府应当优先引导和推动城中村、城边村、村镇工业集聚区等可连片开发的存量集体经营性建设用地入市，推动集体所有制经济和乡村产业发展。
县级以上职责
-/
def check_1495b88b4382_41 : Rule := ⟨.countyUp, "县级以上人民政府", "优先引导和推动城中村、城边村、村镇工业集聚区等可连片开发的存量集体经营性建设用地入市，推动集体所有制经济和乡村产业发展", false⟩
theorem rule_1495b88b4382_41 (xs : List Entry) :
    review check_1495b88b4382_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1495b88b4382_41 x :=
  witness _ _
example : tests check_1495b88b4382_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第四十八条（节选）　各级人民政府应当科学合理配备负责日常土地管理监督检查的工作人员。
各级职责
-/
def check_1495b88b4382_48 : Rule := ⟨.localLevels, "各级人民政府", "科学合理配备负责日常土地管理监督检查的工作人员", false⟩
theorem rule_1495b88b4382_48 (xs : List Entry) :
    review check_1495b88b4382_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1495b88b4382_48 x :=
  witness _ _
example : tests check_1495b88b4382_48 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第十五条（节选）　县级以上人民政府组织的志书、地方史审查验收机构应当对志书、地方史的内容进行审查。
县级以上职责
-/
def check_86e00acbdc40_15 : Rule := ⟨.countyUp, "县级以上人民政府组织的志书、地方史审查验收机构", "对志书、地方史的内容进行审查", false⟩
theorem rule_86e00acbdc40_15 (xs : List Entry) :
    review check_86e00acbdc40_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86e00acbdc40_15 x :=
  witness _ _
example : tests check_86e00acbdc40_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第六条（节选）　县级以上人民政府应当加快建立分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖，推进生活垃圾源头减量、资源化利用和无害化处理。
县级以上职责
-/
def check_f58a6e422c0b_6 : Rule := ⟨.countyUp, "县级以上人民政府", "加快建立分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖，推进生活垃圾源头减量、资源化利用和无害化处理", false⟩
theorem rule_f58a6e422c0b_6 (xs : List Entry) :
    review check_f58a6e422c0b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f58a6e422c0b_6 x :=
  witness _ _
example : tests check_f58a6e422c0b_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第十四条（节选）　县级以上人民政府商务、邮政等主管部门应当促进外卖、快递等包装物的减量化和循环再利用。
县级以上职责
-/
def check_f58a6e422c0b_14 : Rule := ⟨.countyUp, "县级以上人民政府商务、邮政等主管部门", "促进外卖、快递等包装物的减量化和循环再利用", false⟩
theorem rule_f58a6e422c0b_14 (xs : List Entry) :
    review check_f58a6e422c0b_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f58a6e422c0b_14 x :=
  witness _ _
example : tests check_f58a6e422c0b_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第十五条（节选）　县级以上人民政府农业农村、商务、市场监管等有关主管部门应当加强对果蔬生产基地、农贸市场、菜市场、超市等场所的管理，组织净菜上市。
县级以上职责
-/
def check_f58a6e422c0b_15 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、商务、市场监管等有关主管部门", "加强对果蔬生产基地、农贸市场、菜市场、超市等场所的管理，组织净菜上市", false⟩
theorem rule_f58a6e422c0b_15 (xs : List Entry) :
    review check_f58a6e422c0b_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f58a6e422c0b_15 x :=
  witness _ _
example : tests check_f58a6e422c0b_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第二十条（节选）　任何单位和个人都应当按照分类规定，在指定的地点将生活垃圾分类投放至相应的收集容器。
普遍义务
-/
def check_f58a6e422c0b_20 : Rule := ⟨.publicActors, "任何单位和个人都", "按照分类规定，在指定的地点将生活垃圾分类投放至相应的收集容器", false⟩
theorem rule_f58a6e422c0b_20 (xs : List Entry) :
    review check_f58a6e422c0b_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f58a6e422c0b_20 x :=
  witness _ _
example : tests check_f58a6e422c0b_20 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第八条（节选）　县级以上人民政府城市绿化主管部门应当主动向社会公开城市绿化的规划、建设、保护和管理等相关信息，向社会公布统一受理投诉、举报的方式和途径。
县级以上职责
-/
def check_1048d414593e_8 : Rule := ⟨.countyUp, "县级以上人民政府城市绿化主管部门", "主动向社会公开城市绿化的规划、建设、保护和管理等相关信息，向社会公布统一受理投诉、举报的方式和途径", false⟩
theorem rule_1048d414593e_8 (xs : List Entry) :
    review check_1048d414593e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1048d414593e_8 x :=
  witness _ _
example : tests check_1048d414593e_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第三条（节选）　县级以上人民政府应当在土地有偿使用费中提取一定比例用于基本农田保护管理工作。
县级以上职责
-/
def check_7d307a6cf9f1_3 : Rule := ⟨.countyUp, "县级以上人民政府", "在土地有偿使用费中提取一定比例用于基本农田保护管理工作", false⟩
theorem rule_7d307a6cf9f1_3 (xs : List Entry) :
    review check_7d307a6cf9f1_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d307a6cf9f1_3 x :=
  witness _ _
example : tests check_7d307a6cf9f1_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第八条（节选）　任何单位和个人不得破坏或擅自改变基本农田保护区的保护标志。
普遍禁止
-/
def check_7d307a6cf9f1_8 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或擅自改变基本农田保护区的保护标志", true⟩
theorem rule_7d307a6cf9f1_8 (xs : List Entry) :
    review check_7d307a6cf9f1_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d307a6cf9f1_8 x :=
  witness _ _
example : tests check_7d307a6cf9f1_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第十七条（节选）　县级以上人民政府应当采取有利于煤炭总量削减的经济、技术政策和措施，调整能源结构，推广清洁能源的开发利用，引导企业落实清洁能源替代措施。
县级以上职责
-/
def check_2365ca7868c5_17 : Rule := ⟨.countyUp, "县级以上人民政府", "采取有利于煤炭总量削减的经济、技术政策和措施，调整能源结构，推广清洁能源的开发利用，引导企业落实清洁能源替代措施", false⟩
theorem rule_2365ca7868c5_17 (xs : List Entry) :
    review check_2365ca7868c5_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2365ca7868c5_17 x :=
  witness _ _
example : tests check_2365ca7868c5_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第十条（节选）　各级人民政府应当为宗教团体依法开展工作提供必要条件。
各级职责
-/
def check_64a6d65d61f0_10 : Rule := ⟨.localLevels, "各级人民政府", "为宗教团体依法开展工作提供必要条件", false⟩
theorem rule_64a6d65d61f0_10 (xs : List Entry) :
    review check_64a6d65d61f0_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64a6d65d61f0_10 x :=
  witness _ _
example : tests check_64a6d65d61f0_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三十一条（节选）　任何组织或者个人不得在广场、公园、景点、车站、码头、机场、医院、学校、体育场馆等公共场所散发宗教类出版物、印刷品或者音像制品等进行传教。
普遍禁止
-/
def check_64a6d65d61f0_31 : Rule := ⟨.publicActors, "任何组织或者个人", "在广场、公园、景点、车站、码头、机场、医院、学校、体育场馆等公共场所散发宗教类出版物、印刷品或者音像制品等进行传教", true⟩
theorem rule_64a6d65d61f0_31 (xs : List Entry) :
    review check_64a6d65d61f0_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64a6d65d61f0_31 x :=
  witness _ _
example : tests check_64a6d65d61f0_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三十四条（节选）　任何组织或者个人不得运送、销售、复制和散发非法印制或者非法进境的宗教类出版物。
普遍禁止
-/
def check_64a6d65d61f0_34 : Rule := ⟨.publicActors, "任何组织或者个人", "运送、销售、复制和散发非法印制或者非法进境的宗教类出版物", true⟩
theorem rule_64a6d65d61f0_34 (xs : List Entry) :
    review check_64a6d65d61f0_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64a6d65d61f0_34 x :=
  witness _ _
example : tests check_64a6d65d61f0_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第十九条（节选）　各级人民政府应当鼓励和支持人民调解委员会设置专职人民调解员。
各级职责
-/
def check_7bba3c8420ee_19 : Rule := ⟨.localLevels, "各级人民政府", "鼓励和支持人民调解委员会设置专职人民调解员", false⟩
theorem rule_7bba3c8420ee_19 (xs : List Entry) :
    review check_7bba3c8420ee_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7bba3c8420ee_19 x :=
  witness _ _
example : tests check_7bba3c8420ee_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第五十一条（节选）　县级以上人民政府司法行政部门应当将人民调解组织、人民调解员违反人民调解工作规定的情况向社会公开。
县级以上职责
-/
def check_7bba3c8420ee_51 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "将人民调解组织、人民调解员违反人民调解工作规定的情况向社会公开", false⟩
theorem rule_7bba3c8420ee_51 (xs : List Entry) :
    review check_7bba3c8420ee_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7bba3c8420ee_51 x :=
  witness _ _
example : tests check_7bba3c8420ee_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第四十条（节选）　任何单位和个人不得拒绝、妨碍和干扰行政执法活动。
普遍禁止
-/
def check_a286ee24b324_40 : Rule := ⟨.publicActors, "任何单位和个人", "拒绝、妨碍和干扰行政执法活动", true⟩
theorem rule_a286ee24b324_40 (xs : List Entry) :
    review check_a286ee24b324_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a286ee24b324_40 x :=
  witness _ _
example : tests check_a286ee24b324_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第二十三条（节选）　各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_50cc24033005_23 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_50cc24033005_23 (xs : List Entry) :
    review check_50cc24033005_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50cc24033005_23 x :=
  witness _ _
example : tests check_50cc24033005_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第八条（节选）　居民委员会、村民委员会应当依法协助各级人民政府及其有关部门做好反家庭暴力工作。
村居委员会职责
-/
def check_ba712d508c39_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "依法协助各级人民政府及其有关部门做好反家庭暴力工作", false⟩
theorem rule_ba712d508c39_8 (xs : List Entry) :
    review check_ba712d508c39_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba712d508c39_8 x :=
  witness _ _
example : tests check_ba712d508c39_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第十八条（节选）　居民委员会、村民委员会应当协助乡镇人民政府、街道办事处开展婚姻家庭纠纷调解、化解等工作，在村规民约中规定家庭美德和反家庭暴力的内容，引导居民、村民维护平等、和睦、文明的家庭关系。
村居委员会职责
-/
def check_ba712d508c39_18 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助乡镇人民政府、街道办事处开展婚姻家庭纠纷调解、化解等工作，在村规民约中规定家庭美德和反家庭暴力的内容，引导居民、村民维护平等、和睦、文明的家庭关系", false⟩
theorem rule_ba712d508c39_18 (xs : List Entry) :
    review check_ba712d508c39_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba712d508c39_18 x :=
  witness _ _
example : tests check_ba712d508c39_18 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第三条（节选）　县级以上人民政府应当制定和组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，并将妇女权益保障所需经费列入本级财政预算，建立与经济社会发展水平相适应的保障机制。
县级以上职责
-/
def check_085a7ebd5578_3 : Rule := ⟨.countyUp, "县级以上人民政府", "制定和组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，并将妇女权益保障所需经费列入本级财政预算，建立与经济社会发展水平相适应的保障机制", false⟩
theorem rule_085a7ebd5578_3 (xs : List Entry) :
    review check_085a7ebd5578_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_085a7ebd5578_3 x :=
  witness _ _
example : tests check_085a7ebd5578_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第四条（节选）　各级人民政府应当为妇女联合会依法履行职责提供必要的条件。
各级职责
-/
def check_085a7ebd5578_4 : Rule := ⟨.localLevels, "各级人民政府", "为妇女联合会依法履行职责提供必要的条件", false⟩
theorem rule_085a7ebd5578_4 (xs : List Entry) :
    review check_085a7ebd5578_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_085a7ebd5578_4 x :=
  witness _ _
example : tests check_085a7ebd5578_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第五条（节选）　村民委员会、居民委员会应当依法保障妇女的权益。
村居委员会职责
-/
def check_085a7ebd5578_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法保障妇女的权益", false⟩
theorem rule_085a7ebd5578_5 (xs : List Entry) :
    review check_085a7ebd5578_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_085a7ebd5578_5 x :=
  witness _ _
example : tests check_085a7ebd5578_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第十四条（节选）　村民委员会、居民委员会应当组织妇女参与村规民约、居民公约的制定或者修改以及开展协商议事活动，并保证有适当数量的妇女参与表决。
村居委员会职责
-/
def check_085a7ebd5578_14 : Rule := ⟨.committees, "村民委员会、居民委员会", "组织妇女参与村规民约、居民公约的制定或者修改以及开展协商议事活动，并保证有适当数量的妇女参与表决", false⟩
theorem rule_085a7ebd5578_14 (xs : List Entry) :
    review check_085a7ebd5578_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_085a7ebd5578_14 x :=
  witness _ _
example : tests check_085a7ebd5578_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第四十二条（节选）　任何组织和个人不得以妇女就学、服役、务工、经商、未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益。
普遍禁止
-/
def check_085a7ebd5578_42 : Rule := ⟨.publicActors, "任何组织和个人", "以妇女就学、服役、务工、经商、未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益", true⟩
theorem rule_085a7ebd5578_42 (xs : List Entry) :
    review check_085a7ebd5578_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_085a7ebd5578_42 x :=
  witness _ _
example : tests check_085a7ebd5578_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第四十六条（节选）　各级人民政府应当鼓励并扶持在公益性岗位安置的就业困难人员提高就业技能，尽快实现常规就业，提高公益性岗位的使用效率。
各级职责
-/
def check_2445601d2c54_46 : Rule := ⟨.localLevels, "各级人民政府", "鼓励并扶持在公益性岗位安置的就业困难人员提高就业技能，尽快实现常规就业，提高公益性岗位的使用效率", false⟩
theorem rule_2445601d2c54_46 (xs : List Entry) :
    review check_2445601d2c54_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2445601d2c54_46 x :=
  witness _ _
example : tests check_2445601d2c54_46 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第五十条（节选）　县级以上人民政府应当建立健全就业专项资金使用效果评价制度，将就业专项资金划拨与资金使用效果相挂钩。
县级以上职责
-/
def check_2445601d2c54_50 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全就业专项资金使用效果评价制度，将就业专项资金划拨与资金使用效果相挂钩", false⟩
theorem rule_2445601d2c54_50 (xs : List Entry) :
    review check_2445601d2c54_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2445601d2c54_50 x :=
  witness _ _
example : tests check_2445601d2c54_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第五十二条（节选）　县级以上人民政府人力资源和社会保障主管部门以及其他有关行政部门应当建立举报制度，受理公民、法人或者其他组织对违反本办法行为的举报，并及时予以核实处理。
县级以上职责
-/
def check_2445601d2c54_52 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障主管部门以及其他有关行政部门", "建立举报制度，受理公民、法人或者其他组织对违反本办法行为的举报，并及时予以核实处理", false⟩
theorem rule_2445601d2c54_52 (xs : List Entry) :
    review check_2445601d2c54_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2445601d2c54_52 x :=
  witness _ _
example : tests check_2445601d2c54_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第八条（节选）　任何单位和个人不得拖延或者阻挠。
普遍禁止
-/
def check_9aa041a76dfb_8 : Rule := ⟨.publicActors, "任何单位和个人", "拖延或者阻挠", true⟩
theorem rule_9aa041a76dfb_8 (xs : List Entry) :
    review check_9aa041a76dfb_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9aa041a76dfb_8 x :=
  witness _ _
example : tests check_9aa041a76dfb_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第十八条（节选）　各级人民政府劳动行政部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，定期召开协商会议，就劳动争议的预防、集体劳动争议和劳动关系突发事件的处理等劳动关系方面的重大问题进行研究，提出解决问题的意见。
各级职责
-/
def check_9aa041a76dfb_18 : Rule := ⟨.localLevels, "各级人民政府劳动行政部门", "会同同级工会和企业方面代表，建立劳动关系三方协商机制，定期召开协商会议，就劳动争议的预防、集体劳动争议和劳动关系突发事件的处理等劳动关系方面的重大问题进行研究，提出解决问题的意见", false⟩
theorem rule_9aa041a76dfb_18 (xs : List Entry) :
    review check_9aa041a76dfb_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9aa041a76dfb_18 x :=
  witness _ _
example : tests check_9aa041a76dfb_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第五十四条（节选）　各级人民政府及其有关部门应当为律师、律师事务所参与上述工作和活动提供必要的条件和便利。
各级职责
-/
def check_3f7309f9e04f_54 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "为律师、律师事务所参与上述工作和活动提供必要的条件和便利", false⟩
theorem rule_3f7309f9e04f_54 (xs : List Entry) :
    review check_3f7309f9e04f_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f7309f9e04f_54 x :=
  witness _ _
example : tests check_3f7309f9e04f_54 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第十条（节选）　各级人民政府循环经济发展综合管理等相关部门应当及时向社会发布有关循环经济政策、技术和管理等方面的信息，建立健全循环经济技术咨询服务体系。
各级职责
-/
def check_c16cb11b4deb_10 : Rule := ⟨.localLevels, "各级人民政府循环经济发展综合管理等相关部门", "及时向社会发布有关循环经济政策、技术和管理等方面的信息，建立健全循环经济技术咨询服务体系", false⟩
theorem rule_c16cb11b4deb_10 (xs : List Entry) :
    review check_c16cb11b4deb_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c16cb11b4deb_10 x :=
  witness _ _
example : tests check_c16cb11b4deb_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第四十一条（节选）　各级人民政府应当支持国家级、省级循环经济试点示范单位建设。
各级职责
-/
def check_c16cb11b4deb_41 : Rule := ⟨.localLevels, "各级人民政府", "支持国家级、省级循环经济试点示范单位建设", false⟩
theorem rule_c16cb11b4deb_41 (xs : List Entry) :
    review check_c16cb11b4deb_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c16cb11b4deb_41 x :=
  witness _ _
example : tests check_c16cb11b4deb_41 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第十五条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_232e4e643036_15 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_232e4e643036_15 (xs : List Entry) :
    review check_232e4e643036_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_232e4e643036_15 x :=
  witness _ _
example : tests check_232e4e643036_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第二十二条（节选）　任何组织或者个人不得指定、委派或者撤换村民小组长。
普遍禁止
-/
def check_232e4e643036_22 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民小组长", true⟩
theorem rule_232e4e643036_22 (xs : List Entry) :
    review check_232e4e643036_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_232e4e643036_22 x :=
  witness _ _
example : tests check_232e4e643036_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第四十三条（节选）　各级人民政府应当根据本行政区域的实际情况，制订村民自治规划，全面开展村民自治活动，组织开展农村社区建设。
各级职责
-/
def check_232e4e643036_43 : Rule := ⟨.localLevels, "各级人民政府", "根据本行政区域的实际情况，制订村民自治规划，全面开展村民自治活动，组织开展农村社区建设", false⟩
theorem rule_232e4e643036_43 (xs : List Entry) :
    review check_232e4e643036_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_232e4e643036_43 x :=
  witness _ _
example : tests check_232e4e643036_43 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第十六条（节选）　各级人民政府和有关部门应当完善残疾人职业康复体系和工伤康复体系，大力开发各项康复服务。
各级职责
-/
def check_effc2d126e0f_16 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "完善残疾人职业康复体系和工伤康复体系，大力开发各项康复服务", false⟩
theorem rule_effc2d126e0f_16 (xs : List Entry) :
    review check_effc2d126e0f_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_effc2d126e0f_16 x :=
  witness _ _
example : tests check_effc2d126e0f_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第二十五条（节选）　县级以上人民政府应当推进建设具有教育、康复、养护功能的综合性残疾人教养实验学校，重点解决不适宜在普通教育机构就读的重度肢体残疾、重度智力残疾、失明、失聪、脑瘫、孤独症等残疾儿童、少年的义务教育问题。
县级以上职责
-/
def check_effc2d126e0f_25 : Rule := ⟨.countyUp, "县级以上人民政府", "推进建设具有教育、康复、养护功能的综合性残疾人教养实验学校，重点解决不适宜在普通教育机构就读的重度肢体残疾、重度智力残疾、失明、失聪、脑瘫、孤独症等残疾儿童、少年的义务教育问题", false⟩
theorem rule_effc2d126e0f_25 (xs : List Entry) :
    review check_effc2d126e0f_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_effc2d126e0f_25 x :=
  witness _ _
example : tests check_effc2d126e0f_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第五条（节选）　县级以上人民政府人力资源和社会保障主管部门应当在职责范围内依法加强对实施以职业技能为主的职业资格培训、职业技能培训的民办学校的服务、管理和监督。
县级以上职责
-/
def check_3af66db4b8d8_5 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障主管部门", "在职责范围内依法加强对实施以职业技能为主的职业资格培训、职业技能培训的民办学校的服务、管理和监督", false⟩
theorem rule_3af66db4b8d8_5 (xs : List Entry) :
    review check_3af66db4b8d8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3af66db4b8d8_5 x :=
  witness _ _
example : tests check_3af66db4b8d8_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三十五条（节选）　县级以上人民政府教育、人力资源和社会保障主管部门和其他有关部门应当按照各自职责，加强对民办学校经费使用、教育质量、师生权益保障、安全稳定等方面的监督检查。
县级以上职责
-/
def check_3af66db4b8d8_35 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源和社会保障主管部门和其他有关部门", "按照各自职责，加强对民办学校经费使用、教育质量、师生权益保障、安全稳定等方面的监督检查", false⟩
theorem rule_3af66db4b8d8_35 (xs : List Entry) :
    review check_3af66db4b8d8_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3af66db4b8d8_35 x :=
  witness _ _
example : tests check_3af66db4b8d8_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三十八条（节选）　县级以上人民政府教育、人力资源和社会保障主管部门应当加强对民办学校的督导，按照各自权限组织或者委托社会中介组织评估民办学校的办学水平和教育质量，并将评估结果向社会公布。
县级以上职责
-/
def check_3af66db4b8d8_38 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源和社会保障主管部门", "加强对民办学校的督导，按照各自权限组织或者委托社会中介组织评估民办学校的办学水平和教育质量，并将评估结果向社会公布", false⟩
theorem rule_3af66db4b8d8_38 (xs : List Entry) :
    review check_3af66db4b8d8_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3af66db4b8d8_38 x :=
  witness _ _
example : tests check_3af66db4b8d8_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第三十六条（节选）　县级以上人民政府水行政主管部门应当按照水功能区对水质的要求和水体的自然净化能力，核定水域纳污能力，向同级环境保护主管部门提出限制排污总量意见。
县级以上职责
-/
def check_f60d1610963a_36 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "按照水功能区对水质的要求和水体的自然净化能力，核定水域纳污能力，向同级环境保护主管部门提出限制排污总量意见", false⟩
theorem rule_f60d1610963a_36 (xs : List Entry) :
    review check_f60d1610963a_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f60d1610963a_36 x :=
  witness _ _
example : tests check_f60d1610963a_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第三十八条（节选）　县级以上人民政府及相关部门应当及时治理。
县级以上职责
-/
def check_f60d1610963a_38 : Rule := ⟨.countyUp, "县级以上人民政府及相关部门", "及时治理", false⟩
theorem rule_f60d1610963a_38 (xs : List Entry) :
    review check_f60d1610963a_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f60d1610963a_38 x :=
  witness _ _
example : tests check_f60d1610963a_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第五条（节选）　各级人民政府应当根据消费者委员会履行法定职能的需要配备必要的人员，拨付必要的经费并纳入财政预算。
各级职责
-/
def check_4b7ae1f89117_5 : Rule := ⟨.localLevels, "各级人民政府", "根据消费者委员会履行法定职能的需要配备必要的人员，拨付必要的经费并纳入财政预算", false⟩
theorem rule_4b7ae1f89117_5 (xs : List Entry) :
    review check_4b7ae1f89117_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b7ae1f89117_5 x :=
  witness _ _
example : tests check_4b7ae1f89117_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当将智慧消防纳入智慧城市总体布局，统一规划、建设和管理，运用消防大数据应用平台，开展实时智能消防安全监测、评估和预警，实现消防数据归集共享。
县级以上职责
-/
def check_376e2d9f083a_17 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "将智慧消防纳入智慧城市总体布局，统一规划、建设和管理，运用消防大数据应用平台，开展实时智能消防安全监测、评估和预警，实现消防数据归集共享", false⟩
theorem rule_376e2d9f083a_17 (xs : List Entry) :
    review check_376e2d9f083a_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_376e2d9f083a_17 x :=
  witness _ _
example : tests check_376e2d9f083a_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第三十条（节选）　县级以上人民政府应当组织有关部门针对本行政区域内的火灾特点制定应急预案，建立由应急管理、消防救援、住房城乡建设、公安、生态环境、交通运输、农业农村、文化和旅游、卫生健康、林业、气象、海事、医疗救护、供水、供电、供气、通信等有关部门、单位和相关重点行业企业组成的应急联动机制，定期组织演练。
县级以上职责
-/
def check_376e2d9f083a_30 : Rule := ⟨.countyUp, "县级以上人民政府", "组织有关部门针对本行政区域内的火灾特点制定应急预案，建立由应急管理、消防救援、住房城乡建设、公安、生态环境、交通运输、农业农村、文化和旅游、卫生健康、林业、气象、海事、医疗救护、供水、供电、供气、通信等有关部门、单位和相关重点行业企业组成的应急联动机制，定期组织演练", false⟩
theorem rule_376e2d9f083a_30 (xs : List Entry) :
    review check_376e2d9f083a_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_376e2d9f083a_30 x :=
  witness _ _
example : tests check_376e2d9f083a_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第四十一条（节选）　县级以上人民政府有关部门、消防救援机构应当按照法律法规以及国家有关规定，将市场主体消防安全信用信息归集到公共信用信息平台，实施消防安全守信激励和失信惩戒。
县级以上职责
-/
def check_376e2d9f083a_41 : Rule := ⟨.countyUp, "县级以上人民政府有关部门、消防救援机构", "按照法律法规以及国家有关规定，将市场主体消防安全信用信息归集到公共信用信息平台，实施消防安全守信激励和失信惩戒", false⟩
theorem rule_376e2d9f083a_41 (xs : List Entry) :
    review check_376e2d9f083a_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_376e2d9f083a_41 x :=
  witness _ _
example : tests check_376e2d9f083a_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第四十二条（节选）　县级以上人民政府应当建立消防举报投诉奖励制度，完善网络、电话等举报投诉途径，并线接入统一查处平台，实现及时核查、处理、反馈和回访。
县级以上职责
-/
def check_376e2d9f083a_42 : Rule := ⟨.countyUp, "县级以上人民政府", "建立消防举报投诉奖励制度，完善网络、电话等举报投诉途径，并线接入统一查处平台，实现及时核查、处理、反馈和回访", false⟩
theorem rule_376e2d9f083a_42 (xs : List Entry) :
    review check_376e2d9f083a_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_376e2d9f083a_42 x :=
  witness _ _
example : tests check_376e2d9f083a_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第三条（节选）　各级人民政府及其有关部门应当严格执行规划纲要，围绕规划纲要提出的总体要求和发展目标开展相关工作。
各级职责
-/
def check_7ac62ae1d96d_3 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "严格执行规划纲要，围绕规划纲要提出的总体要求和发展目标开展相关工作", false⟩
theorem rule_7ac62ae1d96d_3 (xs : List Entry) :
    review check_7ac62ae1d96d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ac62ae1d96d_3 x :=
  witness _ _
example : tests check_7ac62ae1d96d_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第三十五条（节选）　各级人民政府及其有关部门应当建立健全投诉举报制度，受理单位和个人的投诉、举报，并及时核实处理。
各级职责
-/
def check_7ac62ae1d96d_35 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "建立健全投诉举报制度，受理单位和个人的投诉、举报，并及时核实处理", false⟩
theorem rule_7ac62ae1d96d_35 (xs : List Entry) :
    review check_7ac62ae1d96d_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ac62ae1d96d_35 x :=
  witness _ _
example : tests check_7ac62ae1d96d_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第二十六条（节选）　县级以上人民政府教育行政、民政、卫生健康、市场监督管理等部门应当在各自职责范围内，依法对家庭教育服务机构及其从业人员进行指导和监督。
县级以上职责
-/
def check_b7f049e921a7_26 : Rule := ⟨.countyUp, "县级以上人民政府教育行政、民政、卫生健康、市场监督管理等部门", "在各自职责范围内，依法对家庭教育服务机构及其从业人员进行指导和监督", false⟩
theorem rule_b7f049e921a7_26 (xs : List Entry) :
    review check_b7f049e921a7_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7f049e921a7_26 x :=
  witness _ _
example : tests check_b7f049e921a7_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第三十六条（节选）　居民委员会、村民委员会应当协助乡镇人民政府、街道办事处全面排查、定期走访，掌握辖区内留守未成年人和困境未成年人家庭教育基本情况。
村居委员会职责
-/
def check_b7f049e921a7_36 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助乡镇人民政府、街道办事处全面排查、定期走访，掌握辖区内留守未成年人和困境未成年人家庭教育基本情况", false⟩
theorem rule_b7f049e921a7_36 (xs : List Entry) :
    review check_b7f049e921a7_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7f049e921a7_36 x :=
  witness _ _
example : tests check_b7f049e921a7_36 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第十六条（节选）　县级以上人民政府中医药、农业农村或者林业主管部门应当将岭南中药材生产从业人员列入农村科技实用人才培训计划，定期举办技术人员培训，组织中药材技术专家巡回指导，在保护种类的资源保护、繁育种植、鉴定技术和信息服务方面培养专业人才。
县级以上职责
-/
def check_9a527fc6e3f4_16 : Rule := ⟨.countyUp, "县级以上人民政府中医药、农业农村或者林业主管部门", "将岭南中药材生产从业人员列入农村科技实用人才培训计划，定期举办技术人员培训，组织中药材技术专家巡回指导，在保护种类的资源保护、繁育种植、鉴定技术和信息服务方面培养专业人才", false⟩
theorem rule_9a527fc6e3f4_16 (xs : List Entry) :
    review check_9a527fc6e3f4_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a527fc6e3f4_16 x :=
  witness _ _
example : tests check_9a527fc6e3f4_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第五十条（节选）　县级以上人民政府农业农村、林业主管部门应当会同中医药、药品监督管理等有关部门建立岭南中药材良种繁育基地、优质岭南中药材生产基地保护管理责任制度，完善专家评审制度，定期进行检查并组织专家评审，促进保护措施的落实。
县级以上职责
-/
def check_9a527fc6e3f4_50 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门", "会同中医药、药品监督管理等有关部门建立岭南中药材良种繁育基地、优质岭南中药材生产基地保护管理责任制度，完善专家评审制度，定期进行检查并组织专家评审，促进保护措施的落实", false⟩
theorem rule_9a527fc6e3f4_50 (xs : List Entry) :
    review check_9a527fc6e3f4_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a527fc6e3f4_50 x :=
  witness _ _
example : tests check_9a527fc6e3f4_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第五十二条（节选）　县级以上人民政府市场监督管理、药品监督管理等部门应当加强对生产销售假冒伪劣岭南中药材行为的查处，维护权利人和消费者的合法权益。
县级以上职责
-/
def check_9a527fc6e3f4_52 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、药品监督管理等部门", "加强对生产销售假冒伪劣岭南中药材行为的查处，维护权利人和消费者的合法权益", false⟩
theorem rule_9a527fc6e3f4_52 (xs : List Entry) :
    review check_9a527fc6e3f4_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a527fc6e3f4_52 x :=
  witness _ _
example : tests check_9a527fc6e3f4_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第二十条（节选）　任何组织和个人不得冒用工艺美术大师的署名、个人标识或者称号。
普遍禁止
-/
def check_b2616f76cfd7_20 : Rule := ⟨.publicActors, "任何组织和个人", "冒用工艺美术大师的署名、个人标识或者称号", true⟩
theorem rule_b2616f76cfd7_20 (xs : List Entry) :
    review check_b2616f76cfd7_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2616f76cfd7_20 x :=
  witness _ _
example : tests check_b2616f76cfd7_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文节选
第十六条（节选）　县级以上人民政府建筑垃圾主管部门应当对建筑垃圾消纳场的建设和运营、安全生产、环境保护等工作实施监督管理。
县级以上职责
-/
def check_c9fd52e585b6_16 : Rule := ⟨.countyUp, "县级以上人民政府建筑垃圾主管部门", "对建筑垃圾消纳场的建设和运营、安全生产、环境保护等工作实施监督管理", false⟩
theorem rule_c9fd52e585b6_16 (xs : List Entry) :
    review check_c9fd52e585b6_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9fd52e585b6_16 x :=
  witness _ _
example : tests check_c9fd52e585b6_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第十二条（节选）　县级以上人民政府建设、交通、水利等行政主管部门应当建立勘察、设计单位和施工图审查单位的信用档案，供公众查询，逐步实现信息资源共享。
县级以上职责
-/
def check_7dc95508f848_12 : Rule := ⟨.countyUp, "县级以上人民政府建设、交通、水利等行政主管部门", "建立勘察、设计单位和施工图审查单位的信用档案，供公众查询，逐步实现信息资源共享", false⟩
theorem rule_7dc95508f848_12 (xs : List Entry) :
    review check_7dc95508f848_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7dc95508f848_12 x :=
  witness _ _
example : tests check_7dc95508f848_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第四条（节选）　各级人民政府应当为建设工程质量监督管理工作提供保障。
各级职责
-/
def check_fd2496bc8ea2_4 : Rule := ⟨.localLevels, "各级人民政府", "为建设工程质量监督管理工作提供保障", false⟩
theorem rule_fd2496bc8ea2_4 (xs : List Entry) :
    review check_fd2496bc8ea2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd2496bc8ea2_4 x :=
  witness _ _
example : tests check_fd2496bc8ea2_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第二十二条（节选）　任何单位和个人不得随意压缩建设工程的合理工期。
普遍禁止
-/
def check_fd2496bc8ea2_22 : Rule := ⟨.publicActors, "任何单位和个人", "随意压缩建设工程的合理工期", true⟩
theorem rule_fd2496bc8ea2_22 (xs : List Entry) :
    review check_fd2496bc8ea2_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd2496bc8ea2_22 x :=
  witness _ _
example : tests check_fd2496bc8ea2_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第三十五条（节选）　县级以上人民政府住房城乡建设、交通运输、水行政等主管部门应当建立健全监督检查台账制度，通过抽查、巡查等方式加强日常监督，并对发现的问题督促整改。
县级以上职责
-/
def check_fd2496bc8ea2_35 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设、交通运输、水行政等主管部门", "建立健全监督检查台账制度，通过抽查、巡查等方式加强日常监督，并对发现的问题督促整改", false⟩
theorem rule_fd2496bc8ea2_35 (xs : List Entry) :
    review check_fd2496bc8ea2_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd2496bc8ea2_35 x :=
  witness _ _
example : tests check_fd2496bc8ea2_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第三十六条（节选）　县级以上人民政府住房城乡建设、交通运输、水行政等主管部门应当将工程质量监督中发现的涉及主体结构安全和主要使用功能的重大工程质量问题及整改情况，及时向社会公布。
县级以上职责
-/
def check_fd2496bc8ea2_36 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设、交通运输、水行政等主管部门", "将工程质量监督中发现的涉及主体结构安全和主要使用功能的重大工程质量问题及整改情况，及时向社会公布", false⟩
theorem rule_fd2496bc8ea2_36 (xs : List Entry) :
    review check_fd2496bc8ea2_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd2496bc8ea2_36 x :=
  witness _ _
example : tests check_fd2496bc8ea2_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第四十条（节选）　县级以上人民政府住房城乡建设、交通运输、水行政等主管部门应当将因建设工程质量违法行为的行政处罚决定有关信息，及时通过政务网站或者其他方式公开。
县级以上职责
-/
def check_fd2496bc8ea2_40 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设、交通运输、水行政等主管部门", "将因建设工程质量违法行为的行政处罚决定有关信息，及时通过政务网站或者其他方式公开", false⟩
theorem rule_fd2496bc8ea2_40 (xs : List Entry) :
    review check_fd2496bc8ea2_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd2496bc8ea2_40 x :=
  witness _ _
example : tests check_fd2496bc8ea2_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第四十二条（节选）　县级以上人民政府住房城乡建设、交通运输、水行政等主管部门应当按照国家和省的有关规定，根据有关单位和人员的信用信息记录等情况实施分类监管。
县级以上职责
-/
def check_fd2496bc8ea2_42 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设、交通运输、水行政等主管部门", "按照国家和省的有关规定，根据有关单位和人员的信用信息记录等情况实施分类监管", false⟩
theorem rule_fd2496bc8ea2_42 (xs : List Entry) :
    review check_fd2496bc8ea2_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd2496bc8ea2_42 x :=
  witness _ _
example : tests check_fd2496bc8ea2_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第四十三条（节选）　县级以上人民政府住房城乡建设、交通运输、水行政等主管部门应当将重点监管对象名单通报同级发展改革、财政、税务、卫生、生态环境、科技、市场监督管理、工业和信息化、金融等部门。
县级以上职责
-/
def check_fd2496bc8ea2_43 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设、交通运输、水行政等主管部门", "将重点监管对象名单通报同级发展改革、财政、税务、卫生、生态环境、科技、市场监督管理、工业和信息化、金融等部门", false⟩
theorem rule_fd2496bc8ea2_43 (xs : List Entry) :
    review check_fd2496bc8ea2_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd2496bc8ea2_43 x :=
  witness _ _
example : tests check_fd2496bc8ea2_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第十三条（节选）　县级以上人民政府征兵办公室应当会同本级卫生健康主管部门指定符合标准条件和管理要求的医院或者体检机构设立征兵体检站。
县级以上职责
-/
def check_6d95c28e5955_13 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "会同本级卫生健康主管部门指定符合标准条件和管理要求的医院或者体检机构设立征兵体检站", false⟩
theorem rule_6d95c28e5955_13 (xs : List Entry) :
    review check_6d95c28e5955_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d95c28e5955_13 x :=
  witness _ _
example : tests check_6d95c28e5955_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第十五条（节选）　县级以上人民政府征兵办公室应当会同卫生健康主管部门，建立健全病史调查上下级联动和跨区域协作机制。
县级以上职责
-/
def check_6d95c28e5955_15 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "会同卫生健康主管部门，建立健全病史调查上下级联动和跨区域协作机制", false⟩
theorem rule_6d95c28e5955_15 (xs : List Entry) :
    review check_6d95c28e5955_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d95c28e5955_15 x :=
  witness _ _
example : tests check_6d95c28e5955_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第十七条（节选）　任何组织和个人不得强行指派志愿者、志愿服务组织提供志愿服务。
普遍禁止
-/
def check_2965f1952397_17 : Rule := ⟨.publicActors, "任何组织和个人", "强行指派志愿者、志愿服务组织提供志愿服务", true⟩
theorem rule_2965f1952397_17 (xs : List Entry) :
    review check_2965f1952397_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2965f1952397_17 x :=
  witness _ _
example : tests check_2965f1952397_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第八条（节选）　县级以上人民政府成品油流通主管部门等有关部门和机构应当畅通投诉、举报渠道，公布投诉、举报电话等，依法及时处理投诉、举报。
县级以上职责
-/
def check_c1cb9277218b_8 : Rule := ⟨.countyUp, "县级以上人民政府成品油流通主管部门等有关部门和机构", "畅通投诉、举报渠道，公布投诉、举报电话等，依法及时处理投诉、举报", false⟩
theorem rule_c1cb9277218b_8 (xs : List Entry) :
    review check_c1cb9277218b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1cb9277218b_8 x :=
  witness _ _
example : tests check_c1cb9277218b_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第十八条（节选）　任何单位和个人不得毁损、擅自改动加油站智能税控系统。
普遍禁止
-/
def check_c1cb9277218b_18 : Rule := ⟨.publicActors, "任何单位和个人", "毁损、擅自改动加油站智能税控系统", true⟩
theorem rule_c1cb9277218b_18 (xs : List Entry) :
    review check_c1cb9277218b_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1cb9277218b_18 x :=
  witness _ _
example : tests check_c1cb9277218b_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第八条（节选）　县级以上人民政府及其人力资源社会保障、教育等有关部门应当根据本地产业发展对技能人才的需求，加强技能人才培养规划和供给，加大新职业信息宣传力度。
县级以上职责
-/
def check_eeaad685b987_8 : Rule := ⟨.countyUp, "县级以上人民政府及其人力资源社会保障、教育等有关部门", "根据本地产业发展对技能人才的需求，加强技能人才培养规划和供给，加大新职业信息宣传力度", false⟩
theorem rule_eeaad685b987_8 (xs : List Entry) :
    review check_eeaad685b987_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eeaad685b987_8 x :=
  witness _ _
example : tests check_eeaad685b987_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第十三条（节选）　县级以上人民政府及其发展改革、人力资源社会保障、教育等有关部门应当完善产教融合、校企合作激励政策，按照规定开展产教融合型企业认定工作。
县级以上职责
-/
def check_eeaad685b987_13 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、人力资源社会保障、教育等有关部门", "完善产教融合、校企合作激励政策，按照规定开展产教融合型企业认定工作", false⟩
theorem rule_eeaad685b987_13 (xs : List Entry) :
    review check_eeaad685b987_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eeaad685b987_13 x :=
  witness _ _
example : tests check_eeaad685b987_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第二十四条（节选）　任何单位和个人不得伪造、变造、买卖职业技能等级证书或者专项职业能力证书。
普遍禁止
-/
def check_eeaad685b987_24 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、买卖职业技能等级证书或者专项职业能力证书", true⟩
theorem rule_eeaad685b987_24 (xs : List Entry) :
    review check_eeaad685b987_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eeaad685b987_24 x :=
  witness _ _
example : tests check_eeaad685b987_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当做好本辖区的政务服务数字化相关工作，按照规定承担便民服务中心和便民服务站的管理职责，接受政务服务数据管理机构指导和监督。
乡镇和街道职责
-/
def check_dfc53b17879f_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "做好本辖区的政务服务数字化相关工作，按照规定承担便民服务中心和便民服务站的管理职责，接受政务服务数据管理机构指导和监督", false⟩
theorem rule_dfc53b17879f_4 (xs : List Entry) :
    review check_dfc53b17879f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfc53b17879f_4 x :=
  witness _ _
example : tests check_dfc53b17879f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
