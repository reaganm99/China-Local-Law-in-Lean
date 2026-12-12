import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第二十二条（节选）　按照国家有关规定，建立电子证照归集和应用制度，电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的依据。
单类引用要求核对
-/
def check_b99e924cb398_22 : Rule :=
  ⟨"", "按照国家有关规定", .national, none, "建立电子证照归集和应用制度，电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的依据"⟩
theorem rule_b99e924cb398_22 (e : Evidence) :
    review check_b99e924cb398_22 e = .conforms ↔ aligned check_b99e924cb398_22 e :=
  aligned_iff check_b99e924cb398_22 e
example : tests check_b99e924cb398_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8965713559
原文节选
第十二条（节选）　养犬人应当依照国家有关规定，定期为犬只进行狂犬病免疫接种。
单类引用要求核对
-/
def check_0ed234e1bec3_12 : Rule :=
  ⟨"养犬人应当", "依照国家有关规定", .national, none, "定期为犬只进行狂犬病免疫接种"⟩
theorem rule_0ed234e1bec3_12 (e : Evidence) :
    review check_0ed234e1bec3_12 e = .conforms ↔ aligned check_0ed234e1bec3_12 e :=
  aligned_iff check_0ed234e1bec3_12 e
example : tests check_0ed234e1bec3_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第十五条（节选）　无法协商确定的，按照国家、省有关规定确定。
两类引用要求核对
-/
def check_b6de4ce093af_15 : Rule :=
  ⟨"无法协商确定的，", "按照国家、省有关规定", .national, (some .provincial), "确定"⟩
theorem rule_b6de4ce093af_15 (e : Evidence) :
    review check_b6de4ce093af_15 e = .conforms ↔ aligned check_b6de4ce093af_15 e :=
  aligned_iff check_b6de4ce093af_15 e
example : tests check_b6de4ce093af_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第二十四条（节选）　国家、省批准、核准的建设项目，依照国家、省有关规定办理选址意见书；
两类引用要求核对
-/
def check_17f0adbb0342_24 : Rule :=
  ⟨"国家、省批准、核准的建设项目，", "依照国家、省有关规定", .national, (some .provincial), "办理选址意见书"⟩
theorem rule_17f0adbb0342_24 (e : Evidence) :
    review check_17f0adbb0342_24 e = .conforms ↔ aligned check_17f0adbb0342_24 e :=
  aligned_iff check_17f0adbb0342_24 e
example : tests check_17f0adbb0342_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第二十条（节选）　对通过增容技改等方式增加投资提高工业厂房容积率和利用地下空间的，按照国家规定不增收土地价款。
单类引用要求核对
-/
def check_efbf6f3cbffc_20 : Rule :=
  ⟨"对通过增容技改等方式增加投资提高工业厂房容积率和利用地下空间的，", "按照国家规定", .national, none, "不增收土地价款"⟩
theorem rule_efbf6f3cbffc_20 (e : Evidence) :
    review check_efbf6f3cbffc_20 e = .conforms ↔ aligned check_efbf6f3cbffc_20 e :=
  aligned_iff check_efbf6f3cbffc_20 e
example : tests check_efbf6f3cbffc_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第二十一条（节选）　利用低效工业用地发展科创产业的城市更新项目，经市、县（市）人民政府批准可以按照国家规定提高建设项目的研发、办公、生活服务等配套设施的建筑面积占地上建筑总面积的比例。
单类引用要求核对
-/
def check_efbf6f3cbffc_21 : Rule :=
  ⟨"利用低效工业用地发展科创产业的城市更新项目，经市、县（市）人民政府批准可以", "按照国家规定", .national, none, "提高建设项目的研发、办公、生活服务等配套设施的建筑面积占地上建筑总面积的比例"⟩
theorem rule_efbf6f3cbffc_21 (e : Evidence) :
    review check_efbf6f3cbffc_21 e = .conforms ↔ aligned check_efbf6f3cbffc_21 e :=
  aligned_iff check_efbf6f3cbffc_21 e
example : tests check_efbf6f3cbffc_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第三十五条（节选）　城市更新项目无法达到现行规划建设标准和规范的，在保障公共安全、维护相关利害关系人合法权益的前提下，应当按照国家规定以不低于现状条件为底线进行更新。
单类引用要求核对
-/
def check_efbf6f3cbffc_35 : Rule :=
  ⟨"城市更新项目无法达到现行规划建设标准和规范的，在保障公共安全、维护相关利害关系人合法权益的前提下，应当", "按照国家规定", .national, none, "以不低于现状条件为底线进行更新"⟩
theorem rule_efbf6f3cbffc_35 (e : Evidence) :
    review check_efbf6f3cbffc_35 e = .conforms ↔ aligned check_efbf6f3cbffc_35 e :=
  aligned_iff check_efbf6f3cbffc_35 e
example : tests check_efbf6f3cbffc_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第四十二条（节选）　城市更新项目按照国家规定享受行政事业性收费减免和税收优惠政策。
单类引用要求核对
-/
def check_efbf6f3cbffc_42 : Rule :=
  ⟨"城市更新项目", "按照国家规定", .national, none, "享受行政事业性收费减免和税收优惠政策"⟩
theorem rule_efbf6f3cbffc_42 (e : Evidence) :
    review check_efbf6f3cbffc_42 e = .conforms ↔ aligned check_efbf6f3cbffc_42 e :=
  aligned_iff check_efbf6f3cbffc_42 e
example : tests check_efbf6f3cbffc_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第二十四条（节选）　车路协同基础设施涉及通信技术的设施设备应当按照国家规定取得入网认证，涉及人身、财产安全的设施设备应当按照国家规定取得认证报告。
单类引用要求核对
-/
def check_58d4255729b2_24 : Rule :=
  ⟨"车路协同基础设施涉及通信技术的设施设备应当", "按照国家规定", .national, none, "取得入网认证，涉及人身、财产安全的设施设备应当按照国家规定取得认证报告"⟩
theorem rule_58d4255729b2_24 (e : Evidence) :
    review check_58d4255729b2_24 e = .conforms ↔ aligned check_58d4255729b2_24 e :=
  aligned_iff check_58d4255729b2_24 e
example : tests check_58d4255729b2_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第十条（节选）　环城公园内进行的各项建设活动，应当符合环城公园规划，经市园林部门审核后，依照有关法律、法规的规定办理审批手续后方可实施。
两类引用要求核对
-/
def check_f0ff3d26269a_10 : Rule :=
  ⟨"环城公园内进行的各项建设活动，应当符合环城公园规划，经市园林部门审核后，", "依照有关法律、法规的规定", .laws, (some .regulations), "办理审批手续后方可实施"⟩
theorem rule_f0ff3d26269a_10 (e : Evidence) :
    review check_f0ff3d26269a_10 e = .conforms ↔ aligned check_f0ff3d26269a_10 e :=
  aligned_iff check_f0ff3d26269a_10 e
example : tests check_f0ff3d26269a_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第三十三条（节选）　财政资助的科研项目形成的专利，授权超过五年没有实施且无正当理由的，可以按照国家规定无偿实施，也可以许可他人有偿实施或者无偿实施。
单类引用要求核对
-/
def check_f5d3abf38a96_33 : Rule :=
  ⟨"财政资助的科研项目形成的专利，授权超过五年没有实施且无正当理由的，可以", "按照国家规定", .national, none, "无偿实施，也可以许可他人有偿实施或者无偿实施"⟩
theorem rule_f5d3abf38a96_33 (e : Evidence) :
    review check_f5d3abf38a96_33 e = .conforms ↔ aligned check_f5d3abf38a96_33 e :=
  aligned_iff check_f5d3abf38a96_33 e
example : tests check_f5d3abf38a96_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第十五条（节选）　在本市行政区域内开展民间统计调查和涉外社会调查活动依照国家有关规定办理。
单类引用要求核对
-/
def check_5a98621ecafb_15 : Rule :=
  ⟨"在本市行政区域内开展民间统计调查和涉外社会调查活动", "依照国家有关规定", .national, none, "办理"⟩
theorem rule_5a98621ecafb_15 (e : Evidence) :
    review check_5a98621ecafb_15 e = .conforms ↔ aligned check_5a98621ecafb_15 e :=
  aligned_iff check_5a98621ecafb_15 e
example : tests check_5a98621ecafb_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
