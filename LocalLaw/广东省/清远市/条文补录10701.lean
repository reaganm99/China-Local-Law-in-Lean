import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第十条（节选）　县（市、区）城乡基层网格化服务管理工作主管部门（机构）应当根据辖区经济社会发展情况、实有人口数量、社会治理工作量等实际分类配置网格员。
主语或事项与履行记录
-/
def check_8b3dcc4daedd_10 : Rule :=
  ⟨"县（市、区）城乡基层网格化服务管理工作主管部门（机构）", .subject, "应当根据辖区经济社会发展情况、实有人口数量、社会治理工作量等实际分类配置网格员"⟩
theorem rule_8b3dcc4daedd_10 (e : Evidence) :
    review check_8b3dcc4daedd_10 e = .supports ↔ e.scope check_8b3dcc4daedd_10.lead = .yes ∧
      e.subject check_8b3dcc4daedd_10.lead = .yes ∧ frameMatches check_8b3dcc4daedd_10 e = .yes ∧ e.excepted = .no ∧
      found check_8b3dcc4daedd_10 e true = true ∧ found check_8b3dcc4daedd_10 e false = false :=
  support_iff check_8b3dcc4daedd_10 e
example : tests check_8b3dcc4daedd_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第三十三条（节选）　市、县（市、区）城乡基层网格化服务管理工作主管部门（机构）应当为城乡基层网格化服务管理工作提供政策咨询、教育培训、业务指导、工作条件、信息支持等帮助，加强网格化队伍职业化、规范化建设。
主语或事项与履行记录
-/
def check_8b3dcc4daedd_33 : Rule :=
  ⟨"市、县（市、区）城乡基层网格化服务管理工作主管部门（机构）", .subject, "应当为城乡基层网格化服务管理工作提供政策咨询、教育培训、业务指导、工作条件、信息支持等帮助，加强网格化队伍职业化、规范化建设"⟩
theorem rule_8b3dcc4daedd_33 (e : Evidence) :
    review check_8b3dcc4daedd_33 e = .supports ↔ e.scope check_8b3dcc4daedd_33.lead = .yes ∧
      e.subject check_8b3dcc4daedd_33.lead = .yes ∧ frameMatches check_8b3dcc4daedd_33 e = .yes ∧ e.excepted = .no ∧
      found check_8b3dcc4daedd_33 e true = true ∧ found check_8b3dcc4daedd_33 e false = false :=
  support_iff check_8b3dcc4daedd_33 e
example : tests check_8b3dcc4daedd_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
