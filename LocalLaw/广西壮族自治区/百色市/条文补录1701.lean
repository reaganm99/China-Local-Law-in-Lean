import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第二十三条（节选）　隆林各族自治县、西林县人民政府农业农村、林业等主管部门以及有关乡镇人民政府应当加强万峰湖保护范围内农业面源污染防治，
加强工作
-/
def check_ab2bef1e2114_23 : Rule := ⟨"隆林各族自治县、西林县人民政府农业农村、林业等主管部门以及有关乡镇人民政府", .strengthen, "万峰湖保护范围内农业面源污染防治"⟩
theorem rule_ab2bef1e2114_23 (e : Evidence) :
    review check_ab2bef1e2114_23 e = .missing ↔ gap check_ab2bef1e2114_23 e :=
  gap_iff check_ab2bef1e2114_23 e
example : tests check_ab2bef1e2114_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第二十二条（节选）　流域内县（市、区）人民政府应当组织编制城镇污水集中处理设施以及配套管网建设规划，
组织活动
-/
def check_61ffad8d2e7d_22 : Rule := ⟨"流域内县（市、区）人民政府", .organize, "编制城镇污水集中处理设施以及配套管网建设规划"⟩
theorem rule_61ffad8d2e7d_22 (e : Evidence) :
    review check_61ffad8d2e7d_22 e = .missing ↔ gap check_61ffad8d2e7d_22 e :=
  gap_iff check_61ffad8d2e7d_22 e
example : tests check_61ffad8d2e7d_22 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第二十四条（节选）　市、流域内县（市、区）人民政府交通运输主管部门应当加强对右江流域内港口扬尘污染防治监督管理工作。
加强工作
-/
def check_61ffad8d2e7d_24 : Rule := ⟨"市、流域内县（市、区）人民政府交通运输主管部门", .strengthen, "对右江流域内港口扬尘污染防治监督管理工作"⟩
theorem rule_61ffad8d2e7d_24 (e : Evidence) :
    review check_61ffad8d2e7d_24 e = .missing ↔ gap check_61ffad8d2e7d_24 e :=
  gap_iff check_61ffad8d2e7d_24 e
example : tests check_61ffad8d2e7d_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第二十五条（节选）　农业农村主管部门、海事管理机构应当加强船舶污染防治的监督检查，
加强工作
-/
def check_61ffad8d2e7d_25 : Rule := ⟨"农业农村主管部门、海事管理机构", .strengthen, "船舶污染防治的监督检查"⟩
theorem rule_61ffad8d2e7d_25 (e : Evidence) :
    review check_61ffad8d2e7d_25 e = .missing ↔ gap check_61ffad8d2e7d_25 e :=
  gap_iff check_61ffad8d2e7d_25 e
example : tests check_61ffad8d2e7d_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第三十四条（节选）　市、流域内县（市、区）人民政府农业农村主管部门应当加强对右江流域水生物多样性的保护，
加强工作
-/
def check_61ffad8d2e7d_34 : Rule := ⟨"市、流域内县（市、区）人民政府农业农村主管部门", .strengthen, "对右江流域水生物多样性的保护"⟩
theorem rule_61ffad8d2e7d_34 (e : Evidence) :
    review check_61ffad8d2e7d_34 e = .missing ↔ gap check_61ffad8d2e7d_34 e :=
  gap_iff check_61ffad8d2e7d_34 e
example : tests check_61ffad8d2e7d_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第十五条（节选）　互联网租赁自行车经营单位应当加强互联网租赁自行车的停放管理，
加强工作
-/
def check_5e148edcf900_15 : Rule := ⟨"互联网租赁自行车经营单位", .strengthen, "互联网租赁自行车的停放管理"⟩
theorem rule_5e148edcf900_15 (e : Evidence) :
    review check_5e148edcf900_15 e = .missing ↔ gap check_5e148edcf900_15 e :=
  gap_iff check_5e148edcf900_15 e
example : tests check_5e148edcf900_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市德保矮马遗传资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdc0f6000c81
原文节选
第九条（节选）　百色市、德保县人民政府农业农村主管部门应当加强对德保矮马保种场保种工作情况的监督检查。
加强工作
-/
def check_08596994b7e2_9 : Rule := ⟨"百色市、德保县人民政府农业农村主管部门", .strengthen, "对德保矮马保种场保种工作情况的监督检查"⟩
theorem rule_08596994b7e2_9 (e : Evidence) :
    review check_08596994b7e2_9 e = .missing ↔ gap check_08596994b7e2_9 e :=
  gap_iff check_08596994b7e2_9 e
example : tests check_08596994b7e2_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强扬尘污染防治信息化建设，
加强工作
-/
def check_dda2eaa1bdba_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "扬尘污染防治信息化建设"⟩
theorem rule_dda2eaa1bdba_22 (e : Evidence) :
    review check_dda2eaa1bdba_22 e = .missing ↔ gap check_dda2eaa1bdba_22 e :=
  gap_iff check_dda2eaa1bdba_22 e
example : tests check_dda2eaa1bdba_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对本行政区域内的旧石器时代遗址保护工作的领导，
加强工作
-/
def check_751e73347d25_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内的旧石器时代遗址保护工作的领导"⟩
theorem rule_751e73347d25_5 (e : Evidence) :
    review check_751e73347d25_5 e = .missing ↔ gap check_751e73347d25_5 e :=
  gap_iff check_751e73347d25_5 e
example : tests check_751e73347d25_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第八条（节选）　市、县（市、区）人民政府及其文物、教育等部门应当加强对旧石器时代遗址保护的宣传教育，
加强工作
-/
def check_751e73347d25_8 : Rule := ⟨"市、县（市、区）人民政府及其文物、教育等部门", .strengthen, "对旧石器时代遗址保护的宣传教育"⟩
theorem rule_751e73347d25_8 (e : Evidence) :
    review check_751e73347d25_8 e = .missing ↔ gap check_751e73347d25_8 e :=
  gap_iff check_751e73347d25_8 e
example : tests check_751e73347d25_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第十一条（节选）　市、县（市、区）人民政府应当组织文物、自然资源、住房和城乡建设等部门，
组织活动
-/
def check_751e73347d25_11 : Rule := ⟨"市、县（市、区）人民政府", .organize, "文物、自然资源、住房和城乡建设等部门"⟩
theorem rule_751e73347d25_11 (e : Evidence) :
    review check_751e73347d25_11 e = .missing ↔ gap check_751e73347d25_11 e :=
  gap_iff check_751e73347d25_11 e
example : tests check_751e73347d25_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第六条（节选）　市人民政府和右江区、凌云县人民政府应当加强对水库水质保护工作的组织领导，
加强工作
-/
def check_1f6e60c8bd0c_6 : Rule := ⟨"市人民政府和右江区、凌云县人民政府", .strengthen, "对水库水质保护工作的组织领导"⟩
theorem rule_1f6e60c8bd0c_6 (e : Evidence) :
    review check_1f6e60c8bd0c_6 e = .missing ↔ gap check_1f6e60c8bd0c_6 e :=
  gap_iff check_1f6e60c8bd0c_6 e
example : tests check_1f6e60c8bd0c_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对芒果产业发展工作的领导，
加强工作
-/
def check_ce0ed6dd129c_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对芒果产业发展工作的领导"⟩
theorem rule_ce0ed6dd129c_4 (e : Evidence) :
    review check_ce0ed6dd129c_4 e = .missing ↔ gap check_ce0ed6dd129c_4 e :=
  gap_iff check_ce0ed6dd129c_4 e
example : tests check_ce0ed6dd129c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当加强芒果种植区道路、水利、电力等基础设施建设、管理与维护。
加强工作
-/
def check_ce0ed6dd129c_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "芒果种植区道路、水利、电力等基础设施建设、管理与维护"⟩
theorem rule_ce0ed6dd129c_9 (e : Evidence) :
    review check_ce0ed6dd129c_9 e = .missing ↔ gap check_ce0ed6dd129c_9 e :=
  gap_iff check_ce0ed6dd129c_9 e
example : tests check_ce0ed6dd129c_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第十四条（节选）　市、县（市、区）气象主管机构应当加强气象灾害的监测，
加强工作
-/
def check_ce0ed6dd129c_14 : Rule := ⟨"市、县（市、区）气象主管机构", .strengthen, "气象灾害的监测"⟩
theorem rule_ce0ed6dd129c_14 (e : Evidence) :
    review check_ce0ed6dd129c_14 e = .missing ↔ gap check_ce0ed6dd129c_14 e :=
  gap_iff check_ce0ed6dd129c_14 e
example : tests check_ce0ed6dd129c_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《百色市芒果产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门应当加强发展芒果加工业和有关配套产业。
加强工作
-/
def check_ce0ed6dd129c_19 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "发展芒果加工业和有关配套产业"⟩
theorem rule_ce0ed6dd129c_19 (e : Evidence) :
    review check_ce0ed6dd129c_19 e = .missing ↔ gap check_ce0ed6dd129c_19 e :=
  gap_iff check_ce0ed6dd129c_19 e
example : tests check_ce0ed6dd129c_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
