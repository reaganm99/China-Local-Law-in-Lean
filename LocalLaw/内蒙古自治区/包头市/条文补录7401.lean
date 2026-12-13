import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第五条（节选）　中央、内蒙、市属企业事业单位，根据市人事行政部门的要求，做好本单位的继续教育工作。
明列依据与办理记录核对
-/
def check_5b2e5c24f544_5 : Rule :=
  ⟨"中央、内蒙、市属企业事业单位，", .record, .requirement, "根据市人事行政部门的要求", "做好本单位的继续教育工作"⟩
theorem rule_5b2e5c24f544_5 (e : Evidence) :
    review check_5b2e5c24f544_5 e = .matched ↔ confirmed check_5b2e5c24f544_5 e :=
  matched_iff check_5b2e5c24f544_5 e
example : tests check_5b2e5c24f544_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第十七条（节选）　市和旗县区人民政府根据林业和草原发展规划，将义务植树的工作经费列入年度财政预算。
明列依据与办理记录核对
-/
def check_f22c9cd98c73_17 : Rule :=
  ⟨"市和旗县区人民政府", .record, .plan, "根据林业和草原发展规划", "将义务植树的工作经费列入年度财政预算"⟩
theorem rule_f22c9cd98c73_17 (e : Evidence) :
    review check_f22c9cd98c73_17 e = .matched ↔ confirmed check_f22c9cd98c73_17 e :=
  matched_iff check_f22c9cd98c73_17 e
example : tests check_f22c9cd98c73_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第四十四条（节选）　劳动者的日工资按照国家工时制度的规定，每月以平均工作时间20.92天折算，
明列依据与办理记录核对
-/
def check_14d503fd401a_44 : Rule :=
  ⟨"劳动者的日工资", .record, .rule, "按照国家工时制度的规定", "每月以平均工作时间20.92天折算"⟩
theorem rule_14d503fd401a_44 (e : Evidence) :
    review check_14d503fd401a_44 e = .matched ↔ confirmed check_14d503fd401a_44 e :=
  matched_iff check_14d503fd401a_44 e
example : tests check_14d503fd401a_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第三十五条（节选）　逾期仍不治理的，按照《中华人民共和国水土保持法》第五十六条规定处理。
明列依据与办理记录核对
-/
def check_c36a0377ffda_35 : Rule :=
  ⟨"逾期仍不治理的，", .record, .rule, "按照《中华人民共和国水土保持法》第五十六条规定", "处理"⟩
theorem rule_c36a0377ffda_35 (e : Evidence) :
    review check_c36a0377ffda_35 e = .matched ↔ confirmed check_c36a0377ffda_35 e :=
  matched_iff check_c36a0377ffda_35 e
example : tests check_c36a0377ffda_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第十一条（节选）　编制湿地保护规划应当根据恢复湿地生态功能、保护野生动植物资源的实际，在兼顾经济建设和居民生产、生活需要的基础上，
实际情况和需要核对
-/
def check_3a11f916d54c_11 : Rule :=
  ⟨"编制湿地保护规划", .duty, .circumstance, "根据恢复湿地生态功能、保护野生动植物资源的实际", "在兼顾经济建设和居民生产、生活需要的基础上"⟩
theorem rule_3a11f916d54c_11 (e : Evidence) :
    review check_3a11f916d54c_11 e = .matched ↔ confirmed check_3a11f916d54c_11 e :=
  matched_iff check_3a11f916d54c_11 e
example : tests check_3a11f916d54c_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第五条（节选）　爱卫会各成员单位按照职责分工做好爱国卫生工作。
明列依据与办理记录核对
-/
def check_a9f5e7c9cad1_5 : Rule :=
  ⟨"爱卫会各成员单位", .record, .division, "按照职责分工", "做好爱国卫生工作"⟩
theorem rule_a9f5e7c9cad1_5 (e : Evidence) :
    review check_a9f5e7c9cad1_5 e = .matched ↔ confirmed check_a9f5e7c9cad1_5 e :=
  matched_iff check_a9f5e7c9cad1_5 e
example : tests check_a9f5e7c9cad1_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第三条（节选）　按照社会主义市场经济的要求进行体制创新，
明列依据与办理记录核对
-/
def check_5fef78e1f209_3 : Rule :=
  ⟨"", .record, .requirement, "按照社会主义市场经济的要求", "进行体制创新"⟩
theorem rule_5fef78e1f209_3 (e : Evidence) :
    review check_5fef78e1f209_3 e = .matched ↔ confirmed check_5fef78e1f209_3 e :=
  matched_iff check_5fef78e1f209_3 e
example : tests check_5fef78e1f209_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第二十五条（节选）　批准进入开发区的企业，按规定享受开发区的税收优惠政策。
明列依据与办理记录核对
-/
def check_5fef78e1f209_25 : Rule :=
  ⟨"批准进入开发区的企业，", .record, .rule, "按规定", "享受开发区的税收优惠政策"⟩
theorem rule_5fef78e1f209_25 (e : Evidence) :
    review check_5fef78e1f209_25 e = .matched ↔ confirmed check_5fef78e1f209_25 e :=
  matched_iff check_5fef78e1f209_25 e
example : tests check_5fef78e1f209_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第三十四条（节选）　市和旗县区人民政府及有关部门根据经济社会发展情况和老年人的特殊需要，制定优待老年人的办法，
实际情况和需要核对
-/
def check_a54a85d9a01c_34 : Rule :=
  ⟨"市和旗县区人民政府及有关部门", .record, .need, "根据经济社会发展情况和老年人的特殊需要", "制定优待老年人的办法"⟩
theorem rule_a54a85d9a01c_34 (e : Evidence) :
    review check_a54a85d9a01c_34 e = .matched ↔ confirmed check_a54a85d9a01c_34 e :=
  matched_iff check_a54a85d9a01c_34 e
example : tests check_a54a85d9a01c_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
