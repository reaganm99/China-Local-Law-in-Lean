import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第四十五条（节选）　市、县（市、区）人民政府及其卫生健康部门应当加强健康宣传教育，
加强工作
-/
def check_76b65bc62918_45 : Rule := ⟨"市、县（市、区）人民政府及其卫生健康部门", .strengthen, "健康宣传教育"⟩
theorem rule_76b65bc62918_45 (e : Evidence) :
    review check_76b65bc62918_45 e = .missing ↔ gap check_76b65bc62918_45 e :=
  gap_iff check_76b65bc62918_45 e
example : tests check_76b65bc62918_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第五十二条（节选）　市、县（市、区）人民政府应当加强智慧养老建设，
加强工作
-/
def check_76b65bc62918_52 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "智慧养老建设"⟩
theorem rule_76b65bc62918_52 (e : Evidence) :
    review check_76b65bc62918_52 e = .missing ↔ gap check_76b65bc62918_52 e :=
  gap_iff check_76b65bc62918_52 e
example : tests check_76b65bc62918_52 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当组织相关单位会同市、县（市、区）精神文明建设工作机构对列入重点治理清单的不文明行为提出统一治理方案并组织实施。
组织活动
-/
def check_2de90f02b8fc_27 : Rule := ⟨"市、县（市、区）人民政府", .organize, "相关单位会同市、县（市、区）精神文明建设工作机构对列入重点治理清单的不文明行为提出统一治理方案并组织实施"⟩
theorem rule_2de90f02b8fc_27 (e : Evidence) :
    review check_2de90f02b8fc_27 e = .missing ↔ gap check_2de90f02b8fc_27 e :=
  gap_iff check_2de90f02b8fc_27 e
example : tests check_2de90f02b8fc_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第十四条（节选）　市、县（市、区）人民政府应当组织气象等有关部门开展气象灾害普查，
组织活动
-/
def check_a57559c58517_14 : Rule := ⟨"市、县（市、区）人民政府", .organize, "气象等有关部门开展气象灾害普查"⟩
theorem rule_a57559c58517_14 (e : Evidence) :
    review check_a57559c58517_14 e = .missing ↔ gap check_a57559c58517_14 e :=
  gap_iff check_a57559c58517_14 e
example : tests check_a57559c58517_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当组织气象、发展改革、自然资源、生态环境、农业农村、文化旅游广电等部门开展气候资源调查，
组织活动
-/
def check_a57559c58517_26 : Rule := ⟨"市、县（市、区）人民政府", .organize, "气象、发展改革、自然资源、生态环境、农业农村、文化旅游广电等部门开展气候资源调查"⟩
theorem rule_a57559c58517_26 (e : Evidence) :
    review check_a57559c58517_26 e = .missing ↔ gap check_a57559c58517_26 e :=
  gap_iff check_a57559c58517_26 e
example : tests check_a57559c58517_26 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第三十一条（节选）　市、县（市、区）市场监督管理部门应当加强对仿冒丹东草莓行为的监管，
加强工作
-/
def check_b7136f5f1f43_31 : Rule := ⟨"市、县（市、区）市场监督管理部门", .strengthen, "对仿冒丹东草莓行为的监管"⟩
theorem rule_b7136f5f1f43_31 (e : Evidence) :
    review check_b7136f5f1f43_31 e = .missing ↔ gap check_b7136f5f1f43_31 e :=
  gap_iff check_b7136f5f1f43_31 e
example : tests check_b7136f5f1f43_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第三十六条（节选）　市、县（市、区）农业农村主管部门应当加强农产品地理标志监督管理工作，
加强工作
-/
def check_b7136f5f1f43_36 : Rule := ⟨"市、县（市、区）农业农村主管部门", .strengthen, "农产品地理标志监督管理工作"⟩
theorem rule_b7136f5f1f43_36 (e : Evidence) :
    review check_b7136f5f1f43_36 e = .missing ↔ gap check_b7136f5f1f43_36 e :=
  gap_iff check_b7136f5f1f43_36 e
example : tests check_b7136f5f1f43_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
