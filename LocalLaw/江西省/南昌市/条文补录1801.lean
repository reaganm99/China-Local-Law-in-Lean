import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第四十条（节选）　市、县（区）人民政府市场监督管理部门应当根据《中华人民共和国食品安全法》等法律、法规的规定，加强对农贸市场食品经营活动的监督管理，
依明示要求办理
-/
def check_738bdd90df0a_40 : Rule := ⟨"市、县（区）人民政府市场监督管理部门", .instruction, "根据《中华人民共和国食品安全法》等法律、法规的规定", "加强对农贸市场食品经营活动的监督管理"⟩
theorem rule_738bdd90df0a_40 (e : Evidence) :
    review check_738bdd90df0a_40 e = .missing ↔ gap check_738bdd90df0a_40 e :=
  gap_iff check_738bdd90df0a_40 e
example : tests check_738bdd90df0a_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第九条（节选）　市人民政府有关部门、县（区）人民政府应当根据本市低碳城市发展规划，编制部门、县（区）低碳发展实施计划，
依明示要求办理
-/
def check_ee196aaff2f9_9 : Rule := ⟨"市人民政府有关部门、县（区）人民政府", .instruction, "根据本市低碳城市发展规划", "编制部门、县（区）低碳发展实施计划"⟩
theorem rule_ee196aaff2f9_9 (e : Evidence) :
    review check_ee196aaff2f9_9 e = .missing ↔ gap check_ee196aaff2f9_9 e :=
  gap_iff check_ee196aaff2f9_9 e
example : tests check_ee196aaff2f9_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第二十条（节选）　市生态环境、市场监督管理等部门应当依据相关产业政策，推动具备资质的认证机构开展低碳产品认证，
依明示要求办理
-/
def check_ee196aaff2f9_20 : Rule := ⟨"市生态环境、市场监督管理等部门", .instruction, "依据相关产业政策", "推动具备资质的认证机构开展低碳产品认证"⟩
theorem rule_ee196aaff2f9_20 (e : Evidence) :
    review check_ee196aaff2f9_20 e = .missing ↔ gap check_ee196aaff2f9_20 e :=
  gap_iff check_ee196aaff2f9_20 e
example : tests check_ee196aaff2f9_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第二十三条（节选）　市、县（区）人民政府应当根据保护规划，明确实施主体和具体保护措施，
依明示要求办理
-/
def check_1b54e1fab548_23 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据保护规划", "明确实施主体和具体保护措施"⟩
theorem rule_1b54e1fab548_23 (e : Evidence) :
    review check_1b54e1fab548_23 e = .missing ↔ gap check_1b54e1fab548_23 e :=
  gap_iff check_1b54e1fab548_23 e
example : tests check_1b54e1fab548_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第二十四条（节选）　市、县（区）人民政府应当按照保护规划，组织有关部门改善历史文化街区、历史风貌区、历史文化名镇、历史文化名村的道路、供水、排水、电力、环卫、消防、园林、防雷等基础设施、公共服务设施、居住环境。
依明示要求办理
-/
def check_1b54e1fab548_24 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照保护规划", "组织有关部门改善历史文化街区、历史风貌区、历史文化名镇、历史文化名村的道路、供水、排水、电力、环卫、消防、园林、防雷等基础设施、公共服务设施、居住环境"⟩
theorem rule_1b54e1fab548_24 (e : Evidence) :
    review check_1b54e1fab548_24 e = .missing ↔ gap check_1b54e1fab548_24 e :=
  gap_iff check_1b54e1fab548_24 e
example : tests check_1b54e1fab548_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第四十条（节选）　地下综合管廊建设应当按照先规划后建设的原则，统筹安排、有序推进。
依明示要求办理
-/
def check_34d68d0bc6cb_40 : Rule := ⟨"地下综合管廊建设", .instruction, "按照先规划后建设的原则", "统筹安排、有序推进"⟩
theorem rule_34d68d0bc6cb_40 (e : Evidence) :
    review check_34d68d0bc6cb_40 e = .missing ↔ gap check_34d68d0bc6cb_40 e :=
  gap_iff check_34d68d0bc6cb_40 e
example : tests check_34d68d0bc6cb_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第三条（节选）　自然资源、生态环境、卫生、交通、水利、建设、市场监督管理、公安等部门和电力、邮政、铁路、通讯、信息等管理机构及通讯、信息经营企业，应当按照各自职责，做好市容和环境卫生工作。
依明示要求办理
-/
def check_839286ba6fc9_3 : Rule := ⟨"自然资源、生态环境、卫生、交通、水利、建设、市场监督管理、公安等部门和电力、邮政、铁路、通讯、信息等管理机构及通讯、信息经营企业，", .instruction, "按照各自职责", "做好市容和环境卫生工作"⟩
theorem rule_839286ba6fc9_3 (e : Evidence) :
    review check_839286ba6fc9_3 e = .missing ↔ gap check_839286ba6fc9_3 e :=
  gap_iff check_839286ba6fc9_3 e
example : tests check_839286ba6fc9_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第十一条（节选）　市和县、区人民政府应当根据科技强军的需要，制定科技拥军规划和年度计划，
根据实际情况办理
-/
def check_608bec242744_11 : Rule := ⟨"市和县、区人民政府", .circumstance, "根据科技强军的需要", "制定科技拥军规划和年度计划"⟩
theorem rule_608bec242744_11 (e : Evidence) :
    review check_608bec242744_11 e = .missing ↔ gap check_608bec242744_11 e :=
  gap_iff check_608bec242744_11 e
example : tests check_608bec242744_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第五条（节选）　市、县（区）人民政府应当按照国家、省和本市制定的标准，组织开展本行政区域内的卫生城市、卫生县、卫生乡（镇）、卫生村等创建活动和健康城市的建设、评价。
依明示要求办理
-/
def check_467c592e8ec3_5 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家、省和本市制定的标准", "组织开展本行政区域内的卫生城市、卫生县、卫生乡（镇）、卫生村等创建活动和健康城市的建设、评价"⟩
theorem rule_467c592e8ec3_5 (e : Evidence) :
    review check_467c592e8ec3_5 e = .missing ↔ gap check_467c592e8ec3_5 e :=
  gap_iff check_467c592e8ec3_5 e
example : tests check_467c592e8ec3_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第十二条（节选）　市、县（区）人民政府应当按照城乡统筹的要求，加强公共厕所、农村厕所、生活垃圾分类及处理、污水处理、病媒生物预防控制等公共卫生基础设施建设，
依明示要求办理
-/
def check_467c592e8ec3_12 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照城乡统筹的要求", "加强公共厕所、农村厕所、生活垃圾分类及处理、污水处理、病媒生物预防控制等公共卫生基础设施建设"⟩
theorem rule_467c592e8ec3_12 (e : Evidence) :
    review check_467c592e8ec3_12 e = .missing ↔ gap check_467c592e8ec3_12 e :=
  gap_iff check_467c592e8ec3_12 e
example : tests check_467c592e8ec3_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第三十九条（节选）　市、县（区）人民政府及有关部门应当按照有关规定，扶持职业学校和职业培训机构毕业生自主创业、自谋职业。
依明示要求办理
-/
def check_d4e08f31507b_39 : Rule := ⟨"市、县（区）人民政府及有关部门", .instruction, "按照有关规定", "扶持职业学校和职业培训机构毕业生自主创业、自谋职业"⟩
theorem rule_d4e08f31507b_39 (e : Evidence) :
    review check_d4e08f31507b_39 e = .missing ↔ gap check_d4e08f31507b_39 e :=
  gap_iff check_d4e08f31507b_39 e
example : tests check_d4e08f31507b_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第九条（节选）　各级河长、湖长应当按照河长制、湖长制的有关规定，组织协调与饮用水水源有关的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
依明示要求办理
-/
def check_acf80030145a_9 : Rule := ⟨"各级河长、湖长", .instruction, "按照河长制、湖长制的有关规定", "组织协调与饮用水水源有关的水资源保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_acf80030145a_9 (e : Evidence) :
    review check_acf80030145a_9 e = .missing ↔ gap check_acf80030145a_9 e :=
  gap_iff check_acf80030145a_9 e
example : tests check_acf80030145a_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第四条（节选）　开发区应当按照社会主义市场经济规律的要求，遵循可持续发展原则，
依明示要求办理
-/
def check_7a9ee90f8115_4 : Rule := ⟨"开发区", .instruction, "按照社会主义市场经济规律的要求", "遵循可持续发展原则"⟩
theorem rule_7a9ee90f8115_4 (e : Evidence) :
    review check_7a9ee90f8115_4 e = .missing ↔ gap check_7a9ee90f8115_4 e :=
  gap_iff check_7a9ee90f8115_4 e
example : tests check_7a9ee90f8115_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
