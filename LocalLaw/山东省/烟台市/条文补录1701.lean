import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第三条（节选）　市、区（市）人民政府应当加强优化营商环境工作的组织领导，
加强工作
-/
def check_8fb5e13079f6_3 : Rule := ⟨"市、区（市）人民政府", .strengthen, "优化营商环境工作的组织领导"⟩
theorem rule_8fb5e13079f6_3 (e : Evidence) :
    review check_8fb5e13079f6_3 e = .missing ↔ gap check_8fb5e13079f6_3 e :=
  gap_iff check_8fb5e13079f6_3 e
example : tests check_8fb5e13079f6_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第四条（节选）　市、区（市）人民政府应当加强对养老服务工作的领导，
加强工作
-/
def check_bd1639866ec0_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对养老服务工作的领导"⟩
theorem rule_bd1639866ec0_4 (e : Evidence) :
    review check_bd1639866ec0_4 e = .missing ↔ gap check_bd1639866ec0_4 e :=
  gap_iff check_bd1639866ec0_4 e
example : tests check_bd1639866ec0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第四十条（节选）　市、区（市）人民政府及其有关部门应当加强健康宣传教育，
加强工作
-/
def check_bd1639866ec0_40 : Rule := ⟨"市、区（市）人民政府及其有关部门", .strengthen, "健康宣传教育"⟩
theorem rule_bd1639866ec0_40 (e : Evidence) :
    review check_bd1639866ec0_40 e = .missing ↔ gap check_bd1639866ec0_40 e :=
  gap_iff check_bd1639866ec0_40 e
example : tests check_bd1639866ec0_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第四十四条（节选）　市、区（市）人民政府应当开展养老服务职业技能提升行动，
开展活动
-/
def check_bd1639866ec0_44 : Rule := ⟨"市、区（市）人民政府", .conduct, "养老服务职业技能提升行动"⟩
theorem rule_bd1639866ec0_44 (e : Evidence) :
    review check_bd1639866ec0_44 e = .missing ↔ gap check_bd1639866ec0_44 e :=
  gap_iff check_bd1639866ec0_44 e
example : tests check_bd1639866ec0_44 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第二十六条（节选）　区（市）人民政府应当组织行业主管部门、乡镇人民政府、街道办事处、村（居）民委员会进行房屋安全检查，
组织活动
-/
def check_07aa9b60418a_26 : Rule := ⟨"区（市）人民政府", .organize, "行业主管部门、乡镇人民政府、街道办事处、村（居）民委员会进行房屋安全检查"⟩
theorem rule_07aa9b60418a_26 (e : Evidence) :
    review check_07aa9b60418a_26 e = .missing ↔ gap check_07aa9b60418a_26 e :=
  gap_iff check_07aa9b60418a_26 e
example : tests check_07aa9b60418a_26 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第五条（节选）　市、区（市）人民政府应当加强对数字经济发展工作的领导，
加强工作
-/
def check_2e22afbcfe0a_5 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对数字经济发展工作的领导"⟩
theorem rule_2e22afbcfe0a_5 (e : Evidence) :
    review check_2e22afbcfe0a_5 e = .missing ↔ gap check_2e22afbcfe0a_5 e :=
  gap_iff check_2e22afbcfe0a_5 e
example : tests check_2e22afbcfe0a_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第二十四条（节选）　市、区（市）精神文明建设工作机构和有关部门应当开展社会主义核心价值观教育、爱国主义教育和公民道德教育，
开展活动
-/
def check_b4325cb4e769_24 : Rule := ⟨"市、区（市）精神文明建设工作机构和有关部门", .conduct, "社会主义核心价值观教育、爱国主义教育和公民道德教育"⟩
theorem rule_b4325cb4e769_24 (e : Evidence) :
    review check_b4325cb4e769_24 e = .missing ↔ gap check_b4325cb4e769_24 e :=
  gap_iff check_b4325cb4e769_24 e
example : tests check_b4325cb4e769_24 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第三十七条（节选）　市、区（市）人民政府和有关部门应当加强公共图书馆、农家书屋、社区书屋、职工书屋、城市书房等公共阅读设施建设，
加强工作
-/
def check_b4325cb4e769_37 : Rule := ⟨"市、区（市）人民政府和有关部门", .strengthen, "公共图书馆、农家书屋、社区书屋、职工书屋、城市书房等公共阅读设施建设"⟩
theorem rule_b4325cb4e769_37 (e : Evidence) :
    review check_b4325cb4e769_37 e = .missing ↔ gap check_b4325cb4e769_37 e :=
  gap_iff check_b4325cb4e769_37 e
example : tests check_b4325cb4e769_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对民营经济促进工作的领导，
加强工作
-/
def check_e5b0635233d0_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对民营经济促进工作的领导"⟩
theorem rule_e5b0635233d0_4 (e : Evidence) :
    review check_e5b0635233d0_4 e = .missing ↔ gap check_e5b0635233d0_4 e :=
  gap_iff check_e5b0635233d0_4 e
example : tests check_e5b0635233d0_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加强社会信用体系建设，
加强工作
-/
def check_e5b0635233d0_15 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "社会信用体系建设"⟩
theorem rule_e5b0635233d0_15 (e : Evidence) :
    review check_e5b0635233d0_15 e = .missing ↔ gap check_e5b0635233d0_15 e :=
  gap_iff check_e5b0635233d0_15 e
example : tests check_e5b0635233d0_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关部门应当开展对民营经济发展的宣传，
开展活动
-/
def check_e5b0635233d0_23 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .conduct, "对民营经济发展的宣传"⟩
theorem rule_e5b0635233d0_23 (e : Evidence) :
    review check_e5b0635233d0_23 e = .missing ↔ gap check_e5b0635233d0_23 e :=
  gap_iff check_e5b0635233d0_23 e
example : tests check_e5b0635233d0_23 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第三十八条（节选）　市、沿海区（市）人民政府应当加强从事海上休闲垂钓、渔业观光等活动的海上休闲船舶以及橡皮艇、摩托艇、帆船等船舶的交通安全监督管理，
加强工作
-/
def check_f8f28f0c95a6_38 : Rule := ⟨"市、沿海区（市）人民政府", .strengthen, "从事海上休闲垂钓、渔业观光等活动的海上休闲船舶以及橡皮艇、摩托艇、帆船等船舶的交通安全监督管理"⟩
theorem rule_f8f28f0c95a6_38 (e : Evidence) :
    review check_f8f28f0c95a6_38 e = .missing ↔ gap check_f8f28f0c95a6_38 e :=
  gap_iff check_f8f28f0c95a6_38 e
example : tests check_f8f28f0c95a6_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第四条（节选）　市、沿海县(市、区)人民政府应当加强对海岸带保护工作的统一领导，
加强工作
-/
def check_3b89890049c7_4 : Rule := ⟨"市、沿海县(市、区)人民政府", .strengthen, "对海岸带保护工作的统一领导"⟩
theorem rule_3b89890049c7_4 (e : Evidence) :
    review check_3b89890049c7_4 e = .missing ↔ gap check_3b89890049c7_4 e :=
  gap_iff check_3b89890049c7_4 e
example : tests check_3b89890049c7_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第四条（节选）　市、沿海区（市）人民政府应当加强对海洋牧场发展的组织领导，
加强工作
-/
def check_2775d25e9fc9_4 : Rule := ⟨"市、沿海区（市）人民政府", .strengthen, "对海洋牧场发展的组织领导"⟩
theorem rule_2775d25e9fc9_4 (e : Evidence) :
    review check_2775d25e9fc9_4 e = .missing ↔ gap check_2775d25e9fc9_4 e :=
  gap_iff check_2775d25e9fc9_4 e
example : tests check_2775d25e9fc9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第四条（节选）　市、区（市）人民政府应当加强对科技创新工作的组织和管理，
加强工作
-/
def check_fe5095ff7cc8_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对科技创新工作的组织和管理"⟩
theorem rule_fe5095ff7cc8_4 (e : Evidence) :
    review check_fe5095ff7cc8_4 e = .missing ↔ gap check_fe5095ff7cc8_4 e :=
  gap_iff check_fe5095ff7cc8_4 e
example : tests check_fe5095ff7cc8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第六十条（节选）　市、区（市）人民政府及其有关部门应当加强科研诚信建设，
加强工作
-/
def check_fe5095ff7cc8_60 : Rule := ⟨"市、区（市）人民政府及其有关部门", .strengthen, "科研诚信建设"⟩
theorem rule_fe5095ff7cc8_60 (e : Evidence) :
    review check_fe5095ff7cc8_60 e = .missing ↔ gap check_fe5095ff7cc8_60 e :=
  gap_iff check_fe5095ff7cc8_60 e
example : tests check_fe5095ff7cc8_60 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第六十一条（节选）　市、区（市）人民政府和有关单位应当加强科研作风学风建设，
加强工作
-/
def check_fe5095ff7cc8_61 : Rule := ⟨"市、区（市）人民政府和有关单位", .strengthen, "科研作风学风建设"⟩
theorem rule_fe5095ff7cc8_61 (e : Evidence) :
    review check_fe5095ff7cc8_61 e = .missing ↔ gap check_fe5095ff7cc8_61 e :=
  gap_iff check_fe5095ff7cc8_61 e
example : tests check_fe5095ff7cc8_61 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第四条（节选）　市、区（市）人民政府应当加强对节约用水工作的组织领导，
加强工作
-/
def check_6401d47f0ce9_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对节约用水工作的组织领导"⟩
theorem rule_6401d47f0ce9_4 (e : Evidence) :
    review check_6401d47f0ce9_4 e = .missing ↔ gap check_6401d47f0ce9_4 e :=
  gap_iff check_6401d47f0ce9_4 e
example : tests check_6401d47f0ce9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
