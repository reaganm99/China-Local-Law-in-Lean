import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第二十七条（节选）　供热主管部门应当组织对供热企业进行年度评价，
组织活动
-/
def check_b895a1a5951d_27 : Rule := ⟨"供热主管部门", .organize, "对供热企业进行年度评价"⟩
theorem rule_b895a1a5951d_27 (e : Evidence) :
    review check_b895a1a5951d_27 e = .missing ↔ gap check_b895a1a5951d_27 e :=
  gap_iff check_b895a1a5951d_27 e
example : tests check_b895a1a5951d_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强古树后备资源的保护管理工作，
加强工作
-/
def check_a93356ec1a65_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "古树后备资源的保护管理工作"⟩
theorem rule_a93356ec1a65_4 (e : Evidence) :
    review check_a93356ec1a65_4 e = .missing ↔ gap check_a93356ec1a65_4 e :=
  gap_iff check_a93356ec1a65_4 e
example : tests check_a93356ec1a65_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当加强公共图书馆、中小学图书馆、街道（镇）及社区（村、居）图书室、流动站点等全民阅读设施建设，
加强工作
-/
def check_13f2540452ed_35 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "公共图书馆、中小学图书馆、街道（镇）及社区（村、居）图书室、流动站点等全民阅读设施建设"⟩
theorem rule_13f2540452ed_35 (e : Evidence) :
    review check_13f2540452ed_35 e = .missing ↔ gap check_13f2540452ed_35 e :=
  gap_iff check_13f2540452ed_35 e
example : tests check_13f2540452ed_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第十条（节选）　市、县（市、区）人民政府及相关单位应当加强海岸带保护的科学研究和先进技术的推广应用，
加强工作
-/
def check_52b38420a9d9_10 : Rule := ⟨"市、县（市、区）人民政府及相关单位", .strengthen, "海岸带保护的科学研究和先进技术的推广应用"⟩
theorem rule_52b38420a9d9_10 (e : Evidence) :
    review check_52b38420a9d9_10 e = .missing ↔ gap check_52b38420a9d9_10 e :=
  gap_iff check_52b38420a9d9_10 e
example : tests check_52b38420a9d9_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839
原文节选
第十五条（节选）　市、沿海县级人民政府及相关单位应当加强海洋牧场保护利用的科学研究和先进技术的推广应用，
加强工作
-/
def check_ffb29b320ede_15 : Rule := ⟨"市、沿海县级人民政府及相关单位", .strengthen, "海洋牧场保护利用的科学研究和先进技术的推广应用"⟩
theorem rule_ffb29b320ede_15 (e : Evidence) :
    review check_ffb29b320ede_15 e = .missing ↔ gap check_ffb29b320ede_15 e :=
  gap_iff check_ffb29b320ede_15 e
example : tests check_ffb29b320ede_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第四十条（节选）　市、森林防火重点县（市、区）人民政府应当加强森林消防专业队伍建设，
加强工作
-/
def check_7e65bc0b89c6_40 : Rule := ⟨"市、森林防火重点县（市、区）人民政府", .strengthen, "森林消防专业队伍建设"⟩
theorem rule_7e65bc0b89c6_40 (e : Evidence) :
    review check_7e65bc0b89c6_40 e = .missing ↔ gap check_7e65bc0b89c6_40 e :=
  gap_iff check_7e65bc0b89c6_40 e
example : tests check_7e65bc0b89c6_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强潍坊风筝文化的宣传，
加强工作
-/
def check_167b85096c28_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "潍坊风筝文化的宣传"⟩
theorem rule_167b85096c28_22 (e : Evidence) :
    review check_167b85096c28_22 e = .missing ↔ gap check_167b85096c28_22 e :=
  gap_iff check_167b85096c28_22 e
example : tests check_167b85096c28_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
