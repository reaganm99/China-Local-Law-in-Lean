import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第四十二条（节选）　养老服务组织按照国家和省有关规定享受税收优惠和行政事业性收费减免政策；
两类引用要求核对
-/
def check_bd1639866ec0_42 : Rule :=
  ⟨"养老服务组织", "按照国家和省有关规定", .national, (some .provincial), "享受税收优惠和行政事业性收费减免政策"⟩
theorem rule_bd1639866ec0_42 (e : Evidence) :
    review check_bd1639866ec0_42 e = .conforms ↔ aligned check_bd1639866ec0_42 e :=
  aligned_iff check_bd1639866ec0_42 e
example : tests check_bd1639866ec0_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第二十九条（节选）　保障志愿者、志愿服务组织的合法权益，志愿者、志愿服务组织参加志愿服务活动表现突出、成绩显著的，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_b4325cb4e769_29 : Rule :=
  ⟨"保障志愿者、志愿服务组织的合法权益，志愿者、志愿服务组织参加志愿服务活动表现突出、成绩显著的，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_b4325cb4e769_29 (e : Evidence) :
    review check_b4325cb4e769_29 e = .conforms ↔ aligned check_b4325cb4e769_29 e :=
  aligned_iff check_b4325cb4e769_29 e
example : tests check_b4325cb4e769_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第三十条（节选）　尊重和保护见义勇为行为，对见义勇为人员按照国家和省有关规定给予表彰、奖励和保障。
两类引用要求核对
-/
def check_b4325cb4e769_30 : Rule :=
  ⟨"尊重和保护见义勇为行为，对见义勇为人员", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励和保障"⟩
theorem rule_b4325cb4e769_30 (e : Evidence) :
    review check_b4325cb4e769_30 e = .conforms ↔ aligned check_b4325cb4e769_30 e :=
  aligned_iff check_b4325cb4e769_30 e
example : tests check_b4325cb4e769_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第五条（节选）　市、沿海区（市）人民政府对举报污染损害海洋生态环境违法行为和保护、改善海洋生态环境做出显著成绩的单位和个人按照国家规定给予表彰和奖励。
单类引用要求核对
-/
def check_e4c982dcb40d_5 : Rule :=
  ⟨"市、沿海区（市）人民政府对举报污染损害海洋生态环境违法行为和保护、改善海洋生态环境做出显著成绩的单位和个人", "按照国家规定", .national, none, "给予表彰和奖励"⟩
theorem rule_e4c982dcb40d_5 (e : Evidence) :
    review check_e4c982dcb40d_5 e = .conforms ↔ aligned check_e4c982dcb40d_5 e :=
  aligned_iff check_e4c982dcb40d_5 e
example : tests check_e4c982dcb40d_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
