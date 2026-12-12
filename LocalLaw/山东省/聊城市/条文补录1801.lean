import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第九条（节选）　施工图审查机构应当依据相关规范标准和供热主管部门提出的供热分项设计技术要求，审查供热分项施工图。
依明示要求办理
-/
def check_4e48627bf47d_9 : Rule := ⟨"施工图审查机构", .instruction, "依据相关规范标准和供热主管部门提出的供热分项设计技术要求", "审查供热分项施工图"⟩
theorem rule_4e48627bf47d_9 (e : Evidence) :
    review check_4e48627bf47d_9 e = .missing ↔ gap check_4e48627bf47d_9 e :=
  gap_iff check_4e48627bf47d_9 e
example : tests check_4e48627bf47d_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第十九条（节选）　对已具备供热条件的住宅小区，市、县（市、区）人民政府应当根据实际情况，组织供热主管、发展改革等部门和供热企业、开发建设单位主动服务，
根据实际情况办理
-/
def check_4e48627bf47d_19 : Rule := ⟨"对已具备供热条件的住宅小区，市、县（市、区）人民政府", .circumstance, "根据实际情况", "组织供热主管、发展改革等部门和供热企业、开发建设单位主动服务"⟩
theorem rule_4e48627bf47d_19 (e : Evidence) :
    review check_4e48627bf47d_19 e = .missing ↔ gap check_4e48627bf47d_19 e :=
  gap_iff check_4e48627bf47d_19 e
example : tests check_4e48627bf47d_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第三十条（节选）　市、县（市、区）人民政府应当根据国家、省有关规定，落实新能源及清洁能源车辆购置补贴等政策。
依明示要求办理
-/
def check_f51297b3b9c9_30 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据国家、省有关规定", "落实新能源及清洁能源车辆购置补贴等政策"⟩
theorem rule_f51297b3b9c9_30 (e : Evidence) :
    review check_f51297b3b9c9_30 e = .missing ↔ gap check_f51297b3b9c9_30 e :=
  gap_iff check_f51297b3b9c9_30 e
example : tests check_f51297b3b9c9_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第三十三条（节选）　市人民政府和大运河沿线县（市、区）人民政府应当结合大运河（聊城段）文化资源、区位特征，统筹推进优秀文化挖掘阐发和弘扬传承。
结合特定情况办理
-/
def check_306def16cd77_33 : Rule := ⟨"市人民政府和大运河沿线县（市、区）人民政府", .consider, "结合大运河（聊城段）文化资源、区位特征", "统筹推进优秀文化挖掘阐发和弘扬传承"⟩
theorem rule_306def16cd77_33 (e : Evidence) :
    review check_306def16cd77_33 e = .missing ↔ gap check_306def16cd77_33 e :=
  gap_iff check_306def16cd77_33 e
example : tests check_306def16cd77_33 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四十九条（节选）　市、县（市、区）人民政府相关部门应当按照相关规定，组织开展河湖水面、堤岸、绿化带、景观设施的保洁和管护，
依明示要求办理
-/
def check_c05b328b2e02_49 : Rule := ⟨"市、县（市、区）人民政府相关部门", .instruction, "按照相关规定", "组织开展河湖水面、堤岸、绿化带、景观设施的保洁和管护"⟩
theorem rule_c05b328b2e02_49 (e : Evidence) :
    review check_c05b328b2e02_49 e = .missing ↔ gap check_c05b328b2e02_49 e :=
  gap_iff check_c05b328b2e02_49 e
example : tests check_c05b328b2e02_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第五十三条（节选）　市、县（市、区）人民政府相关部门应当按照城镇排水规划的要求，统一建设再生水设施，
依明示要求办理
-/
def check_c05b328b2e02_53 : Rule := ⟨"市、县（市、区）人民政府相关部门", .instruction, "按照城镇排水规划的要求", "统一建设再生水设施"⟩
theorem rule_c05b328b2e02_53 (e : Evidence) :
    review check_c05b328b2e02_53 e = .missing ↔ gap check_c05b328b2e02_53 e :=
  gap_iff check_c05b328b2e02_53 e
example : tests check_c05b328b2e02_53 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第十三条（节选）　市、县（市、区）人民政府应当根据本地农业发展实际和水资源条件，实施农艺节水措施。
根据实际情况办理
-/
def check_6f6df8c23dc0_13 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本地农业发展实际和水资源条件", "实施农艺节水措施"⟩
theorem rule_6f6df8c23dc0_13 (e : Evidence) :
    review check_6f6df8c23dc0_13 e = .missing ↔ gap check_6f6df8c23dc0_13 e :=
  gap_iff check_6f6df8c23dc0_13 e
example : tests check_6f6df8c23dc0_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
