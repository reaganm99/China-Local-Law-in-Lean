import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第二条（节选）　市、县（市、区）人民政府应当加强对体育工作的领导，
加强工作
-/
def check_b5d95046d618_2 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对体育工作的领导"⟩
theorem rule_b5d95046d618_2 (e : Evidence) :
    review check_b5d95046d618_2 e = .missing ↔ gap check_b5d95046d618_2 e :=
  gap_iff check_b5d95046d618_2 e
example : tests check_b5d95046d618_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第九条（节选）　市、县（市、区）人民政府教育和体育部门应当组织开展科学健身指导和宣传，
组织开展活动
-/
def check_b5d95046d618_9 : Rule := ⟨"市、县（市、区）人民政府教育和体育部门", .organizeConduct, "科学健身指导和宣传"⟩
theorem rule_b5d95046d618_9 (e : Evidence) :
    review check_b5d95046d618_9 e = .missing ↔ gap check_b5d95046d618_9 e :=
  gap_iff check_b5d95046d618_9 e
example : tests check_b5d95046d618_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《聊城市单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c
原文节选
第九条（节选）　行业主管部门应当加强对本行业、本领域经营者遵守预收资金存管规定的监督管理。
加强工作
-/
def check_e7de2534f5a9_9 : Rule := ⟨"行业主管部门", .strengthen, "对本行业、本领域经营者遵守预收资金存管规定的监督管理"⟩
theorem rule_e7de2534f5a9_9 (e : Evidence) :
    review check_e7de2534f5a9_9 e = .missing ↔ gap check_e7de2534f5a9_9 e :=
  gap_iff check_e7de2534f5a9_9 e
example : tests check_e7de2534f5a9_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强历史文化名城、名镇、名村保护的研究和宣传教育，
加强工作
-/
def check_3fcc33cad437_8 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "历史文化名城、名镇、名村保护的研究和宣传教育"⟩
theorem rule_3fcc33cad437_8 (e : Evidence) :
    review check_3fcc33cad437_8 e = .missing ↔ gap check_3fcc33cad437_8 e :=
  gap_iff check_3fcc33cad437_8 e
example : tests check_3fcc33cad437_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第九条（节选）　市、县（市、区）人民政府应当加强文物保护管理队伍建设，
加强工作
-/
def check_306def16cd77_9 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "文物保护管理队伍建设"⟩
theorem rule_306def16cd77_9 (e : Evidence) :
    review check_306def16cd77_9 e = .missing ↔ gap check_306def16cd77_9 e :=
  gap_iff check_306def16cd77_9 e
example : tests check_306def16cd77_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强对见证近代以来革命斗争特别是中国共产党领导人民救国兴国强国奋斗历程，
加强工作
-/
def check_306def16cd77_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对见证近代以来革命斗争特别是中国共产党领导人民救国兴国强国奋斗历程"⟩
theorem rule_306def16cd77_28 (e : Evidence) :
    review check_306def16cd77_28 e = .missing ↔ gap check_306def16cd77_28 e :=
  gap_iff check_306def16cd77_28 e
example : tests check_306def16cd77_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当组织生态环境、水行政、自然资源、卫生健康、住房城乡建设等有关部门，
组织活动
-/
def check_c05b328b2e02_34 : Rule := ⟨"市、县（市、区）人民政府", .organize, "生态环境、水行政、自然资源、卫生健康、住房城乡建设等有关部门"⟩
theorem rule_c05b328b2e02_34 (e : Evidence) :
    review check_c05b328b2e02_34 e = .missing ↔ gap check_c05b328b2e02_34 e :=
  gap_iff check_c05b328b2e02_34 e
example : tests check_c05b328b2e02_34 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四十三条（节选）　特殊水体管理单位应当加强对特殊水体水质的监管，
加强工作
-/
def check_c05b328b2e02_43 : Rule := ⟨"特殊水体管理单位", .strengthen, "对特殊水体水质的监管"⟩
theorem rule_c05b328b2e02_43 (e : Evidence) :
    review check_c05b328b2e02_43 e = .missing ↔ gap check_c05b328b2e02_43 e :=
  gap_iff check_c05b328b2e02_43 e
example : tests check_c05b328b2e02_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市献血办法》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c44b09fb137f
原文节选
第九条（节选）　医疗卫生机构应当加强对献血法律法规、献血科学知识、献血者权利义务的宣传。
加强工作
-/
def check_420836ea8bfc_9 : Rule := ⟨"医疗卫生机构", .strengthen, "对献血法律法规、献血科学知识、献血者权利义务的宣传"⟩
theorem rule_420836ea8bfc_9 (e : Evidence) :
    review check_420836ea8bfc_9 e = .missing ↔ gap check_420836ea8bfc_9 e :=
  gap_iff check_420836ea8bfc_9 e
example : tests check_420836ea8bfc_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当组织公安机关交通管理、道路管理等有关部门，
组织活动
-/
def check_c558358b5288_22 : Rule := ⟨"市、县（市、区）人民政府", .organize, "公安机关交通管理、道路管理等有关部门"⟩
theorem rule_c558358b5288_22 (e : Evidence) :
    review check_c558358b5288_22 e = .missing ↔ gap check_c558358b5288_22 e :=
  gap_iff check_c558358b5288_22 e
example : tests check_c558358b5288_22 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第十五条（节选）　市、县（市、区）人民政府应当组织编制再生水利用专项规划，
组织活动
-/
def check_6f6df8c23dc0_15 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制再生水利用专项规划"⟩
theorem rule_6f6df8c23dc0_15 (e : Evidence) :
    review check_6f6df8c23dc0_15 e = .missing ↔ gap check_6f6df8c23dc0_15 e :=
  gap_iff check_6f6df8c23dc0_15 e
example : tests check_6f6df8c23dc0_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
