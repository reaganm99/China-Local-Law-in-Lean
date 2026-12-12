import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第六条（节选）　市、县级人民政府应当加强政府性融资担保机构建设，
加强工作
-/
def check_cca7a7a95ac1_6 : Rule := ⟨"市、县级人民政府", .strengthen, "政府性融资担保机构建设"⟩
theorem rule_cca7a7a95ac1_6 (e : Evidence) :
    review check_cca7a7a95ac1_6 e = .missing ↔ gap check_cca7a7a95ac1_6 e :=
  gap_iff check_cca7a7a95ac1_6 e
example : tests check_cca7a7a95ac1_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第五条（节选）　市、县级人民政府应当加强对壮族天琴艺术传承发展工作的组织领导，
加强工作
-/
def check_5f4d92354701_5 : Rule := ⟨"市、县级人民政府", .strengthen, "对壮族天琴艺术传承发展工作的组织领导"⟩
theorem rule_5f4d92354701_5 (e : Evidence) :
    review check_5f4d92354701_5 e = .missing ↔ gap check_5f4d92354701_5 e :=
  gap_iff check_5f4d92354701_5 e
example : tests check_5f4d92354701_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第十一条（节选）　市、县级人民政府文化和旅游主管部门应当加强壮族天琴艺术及相关音乐、舞蹈、制作技艺等资源的普查登记、收集整理、评估认定、分类归档、翻译出版等保护管理工作。
加强工作
-/
def check_5f4d92354701_11 : Rule := ⟨"市、县级人民政府文化和旅游主管部门", .strengthen, "壮族天琴艺术及相关音乐、舞蹈、制作技艺等资源的普查登记、收集整理、评估认定、分类归档、翻译出版等保护管理工作"⟩
theorem rule_5f4d92354701_11 (e : Evidence) :
    review check_5f4d92354701_11 e = .missing ↔ gap check_5f4d92354701_11 e :=
  gap_iff check_5f4d92354701_11 e
example : tests check_5f4d92354701_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第十六条（节选）　市、县级人民政府文化和旅游主管部门应当实施壮族天琴艺术精品工程，
实施事项
-/
def check_5f4d92354701_16 : Rule := ⟨"市、县级人民政府文化和旅游主管部门", .implement, "壮族天琴艺术精品工程"⟩
theorem rule_5f4d92354701_16 (e : Evidence) :
    review check_5f4d92354701_16 e = .missing ↔ gap check_5f4d92354701_16 e :=
  gap_iff check_5f4d92354701_16 e
example : tests check_5f4d92354701_16 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第五条（节选）　市、县级人民政府应当加强对白头叶猴栖息地保护的组织领导，
加强工作
-/
def check_719c4c6a3d9c_5 : Rule := ⟨"市、县级人民政府", .strengthen, "对白头叶猴栖息地保护的组织领导"⟩
theorem rule_719c4c6a3d9c_5 (e : Evidence) :
    review check_719c4c6a3d9c_5 e = .missing ↔ gap check_719c4c6a3d9c_5 e :=
  gap_iff check_719c4c6a3d9c_5 e
example : tests check_719c4c6a3d9c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第九条（节选）　市、县级人民政府及有关部门应当加强白头叶猴及其栖息地保护的宣传教育工作。
加强工作
-/
def check_719c4c6a3d9c_9 : Rule := ⟨"市、县级人民政府及有关部门", .strengthen, "白头叶猴及其栖息地保护的宣传教育工作"⟩
theorem rule_719c4c6a3d9c_9 (e : Evidence) :
    review check_719c4c6a3d9c_9 e = .missing ↔ gap check_719c4c6a3d9c_9 e :=
  gap_iff check_719c4c6a3d9c_9 e
example : tests check_719c4c6a3d9c_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第七十条（节选）　市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构应当加强立法宣传工作，
加强工作
-/
def check_95b01c94bf01_70 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会办事机构和工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_95b01c94bf01_70 (e : Evidence) :
    review check_95b01c94bf01_70 e = .missing ↔ gap check_95b01c94bf01_70 e :=
  gap_iff check_95b01c94bf01_70 e
example : tests check_95b01c94bf01_70 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
