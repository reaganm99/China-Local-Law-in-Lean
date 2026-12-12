import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第十二条（节选）　人防工程口部的数量和位置的确定，按照国家规定执行。
单类引用要求核对
-/
def check_c198bf5948d9_12 : Rule :=
  ⟨"人防工程口部的数量和位置的确定，", "按照国家规定", .national, none, "执行"⟩
theorem rule_c198bf5948d9_12 (e : Evidence) :
    review check_c198bf5948d9_12 e = .conforms ↔ aligned check_c198bf5948d9_12 e :=
  aligned_iff check_c198bf5948d9_12 e
example : tests check_c198bf5948d9_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第一条（节选）　为了建设生态文明城市，促进旅游业发展，根据有关法律法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_fbcf66140d21_1 : Rule :=
  ⟨"为了建设生态文明城市，促进旅游业发展，", "根据有关法律法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_fbcf66140d21_1 (e : Evidence) :
    review check_fbcf66140d21_1 e = .conforms ↔ aligned check_fbcf66140d21_1 e :=
  aligned_iff check_fbcf66140d21_1 e
example : tests check_fbcf66140d21_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第一条（节选）　为了加强中学、小学教育用地的保护和管理，促进教育事业的发展，根据有关法律、法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_787828abf0e3_1 : Rule :=
  ⟨"为了加强中学、小学教育用地的保护和管理，促进教育事业的发展，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_787828abf0e3_1 (e : Evidence) :
    review check_787828abf0e3_1 e = .conforms ↔ aligned check_787828abf0e3_1 e :=
  aligned_iff check_787828abf0e3_1 e
example : tests check_787828abf0e3_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第一条（节选）　为了加强公园、绿化广场的规划、建设和管理，保护自然资源，营造优美环境，根据有关法律、法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_6ed1ba1ef240_1 : Rule :=
  ⟨"为了加强公园、绿化广场的规划、建设和管理，保护自然资源，营造优美环境，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_6ed1ba1ef240_1 (e : Evidence) :
    review check_6ed1ba1ef240_1 e = .conforms ↔ aligned check_6ed1ba1ef240_1 e :=
  aligned_iff check_6ed1ba1ef240_1 e
example : tests check_6ed1ba1ef240_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第八条（节选）　城市轨道交通的建设、运营和综合开发，按照国家和省的有关规定享受政策和资金支持。
两类引用要求核对
-/
def check_eb030e4753ed_8 : Rule :=
  ⟨"城市轨道交通的建设、运营和综合开发，", "按照国家和省的有关规定", .national, (some .provincial), "享受政策和资金支持"⟩
theorem rule_eb030e4753ed_8 (e : Evidence) :
    review check_eb030e4753ed_8 e = .conforms ↔ aligned check_eb030e4753ed_8 e :=
  aligned_iff check_eb030e4753ed_8 e
example : tests check_eb030e4753ed_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第二条（节选）　本市各少数民族依据法律的规定，享有学习、使用、发展本民族语言文字的自由。
单类引用要求核对
-/
def check_85adbc4b9672_2 : Rule :=
  ⟨"本市各少数民族", "依据法律的规定", .laws, none, "享有学习、使用、发展本民族语言文字的自由"⟩
theorem rule_85adbc4b9672_2 (e : Evidence) :
    review check_85adbc4b9672_2 e = .conforms ↔ aligned check_85adbc4b9672_2 e :=
  aligned_iff check_85adbc4b9672_2 e
example : tests check_85adbc4b9672_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第一条（节选）　为了加强水库的建设、管理和保护，合理开发利用水资源，根据有关法律法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_b13b2f2ff1ec_1 : Rule :=
  ⟨"为了加强水库的建设、管理和保护，合理开发利用水资源，", "根据有关法律法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_b13b2f2ff1ec_1 (e : Evidence) :
    review check_b13b2f2ff1ec_1 e = .conforms ↔ aligned check_b13b2f2ff1ec_1 e :=
  aligned_iff check_b13b2f2ff1ec_1 e
example : tests check_b13b2f2ff1ec_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第一条（节选）　为了加强湿地公园的保护和管理，推进生态文明城市建设，根据有关法律法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_c73f9a51d1e1_1 : Rule :=
  ⟨"为了加强湿地公园的保护和管理，推进生态文明城市建设，", "根据有关法律法规的规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_c73f9a51d1e1_1 (e : Evidence) :
    review check_c73f9a51d1e1_1 e = .conforms ↔ aligned check_c73f9a51d1e1_1 e :=
  aligned_iff check_c73f9a51d1e1_1 e
example : tests check_c73f9a51d1e1_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第八条（节选）　申请设立国家级、省级湿地公园，按照国家、省的有关规定执行。
两类引用要求核对
-/
def check_c73f9a51d1e1_8 : Rule :=
  ⟨"申请设立国家级、省级湿地公园，", "按照国家、省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_c73f9a51d1e1_8 (e : Evidence) :
    review check_c73f9a51d1e1_8 e = .conforms ↔ aligned check_c73f9a51d1e1_8 e :=
  aligned_iff check_c73f9a51d1e1_8 e
example : tests check_c73f9a51d1e1_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第十七条（节选）　已成立业主委员会的，由业主委员会和物业管理企业按照国家规定在物业服务合同中约定。
单类引用要求核对
-/
def check_749d199b07f2_17 : Rule :=
  ⟨"已成立业主委员会的，由业主委员会和物业管理企业", "按照国家规定", .national, none, "在物业服务合同中约定"⟩
theorem rule_749d199b07f2_17 (e : Evidence) :
    review check_749d199b07f2_17 e = .conforms ↔ aligned check_749d199b07f2_17 e :=
  aligned_iff check_749d199b07f2_17 e
example : tests check_749d199b07f2_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第一条（节选）　为了制止选择性终止妊娠的行为，促使出生人口性别比例平衡，根据有关法律、法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_4eca6855f486_1 : Rule :=
  ⟨"为了制止选择性终止妊娠的行为，促使出生人口性别比例平衡，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_4eca6855f486_1 (e : Evidence) :
    review check_4eca6855f486_1 e = .conforms ↔ aligned check_4eca6855f486_1 e :=
  aligned_iff check_4eca6855f486_1 e
example : tests check_4eca6855f486_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第二十八条（节选）　出版发行科普类图书、期刊、报纸、音像制品等科普宣传制品，依照国家有关规定享受优惠政策。
单类引用要求核对
-/
def check_c61c8de13d92_28 : Rule :=
  ⟨"出版发行科普类图书、期刊、报纸、音像制品等科普宣传制品，", "依照国家有关规定", .national, none, "享受优惠政策"⟩
theorem rule_c61c8de13d92_28 (e : Evidence) :
    review check_c61c8de13d92_28 e = .conforms ↔ aligned check_c61c8de13d92_28 e :=
  aligned_iff check_c61c8de13d92_28 e
example : tests check_c61c8de13d92_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第二条（节选）　涉及文物、非物质文化遗产和古树名木的保护和管理，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_d95d3177fdf7_2 : Rule :=
  ⟨"涉及文物、非物质文化遗产和古树名木的保护和管理，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_d95d3177fdf7_2 (e : Evidence) :
    review check_d95d3177fdf7_2 e = .conforms ↔ aligned check_d95d3177fdf7_2 e :=
  aligned_iff check_d95d3177fdf7_2 e
example : tests check_d95d3177fdf7_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第十三条（节选）　综保区按照国家规定，实行市场准入负面清单管理制度。
单类引用要求核对
-/
def check_61a23c41406f_13 : Rule :=
  ⟨"综保区", "按照国家规定", .national, none, "实行市场准入负面清单管理制度"⟩
theorem rule_61a23c41406f_13 (e : Evidence) :
    review check_61a23c41406f_13 e = .conforms ↔ aligned check_61a23c41406f_13 e :=
  aligned_iff check_61a23c41406f_13 e
example : tests check_61a23c41406f_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
