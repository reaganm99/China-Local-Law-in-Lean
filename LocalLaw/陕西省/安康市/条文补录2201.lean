import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第四十六条（节选）　市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_3ecba978946f_46 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会拟订市地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_3ecba978946f_46 (e : Evidence) :
    review check_3ecba978946f_46 e = .missing ↔ gap check_3ecba978946f_46 e :=
  gap_iff check_3ecba978946f_46 e
example : tests check_3ecba978946f_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第十六条（节选）　未办理移交手续前，城市排水与污水处理设施由建设单位负责维护管理。
办理管理主体
-/
def check_9aef9bf942a0_16 : Rule := ⟨"未办理移交手续前，城市排水与污水处理设施", "建设单位", .administer, "负责维护管理", false, false⟩
theorem rule_9aef9bf942a0_16 (e : Evidence) :
    review check_9aef9bf942a0_16 e = .missing ↔ gap check_9aef9bf942a0_16 e :=
  gap_iff check_9aef9bf942a0_16 e
example : tests check_9aef9bf942a0_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第三十四条（节选）　未依法办理移交手续的公共排水设施，由建设单位负责维护维修；
办理管理主体
-/
def check_9aef9bf942a0_34 : Rule := ⟨"未依法办理移交手续的公共排水设施，", "建设单位", .administer, "负责维护维修", false, false⟩
theorem rule_9aef9bf942a0_34 (e : Evidence) :
    review check_9aef9bf942a0_34 e = .missing ↔ gap check_9aef9bf942a0_34 e :=
  gap_iff check_9aef9bf942a0_34 e
example : tests check_9aef9bf942a0_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第三条（节选）　河道的具体管理范围，由市、县（市、区）人民政府负责划定并公告，
办理管理主体
-/
def check_37668a2b39dc_3 : Rule := ⟨"河道的具体管理范围，", "市、县（市、区）人民政府", .administer, "负责划定并公告", false, false⟩
theorem rule_37668a2b39dc_3 (e : Evidence) :
    review check_37668a2b39dc_3 e = .missing ↔ gap check_37668a2b39dc_3 e :=
  gap_iff check_37668a2b39dc_3 e
example : tests check_37668a2b39dc_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第十六条（节选）　河湖岸线保护与利用规划由市、县（市、区）水行政主管部门根据河湖管理权限组织编制，
制定编制主体
-/
def check_37668a2b39dc_16 : Rule := ⟨"河湖岸线保护与利用规划", "市、县（市、区）水行政主管部门根据河湖管理权限组织", .prepare, "编制", false, false⟩
theorem rule_37668a2b39dc_16 (e : Evidence) :
    review check_37668a2b39dc_16 e = .missing ↔ gap check_37668a2b39dc_16 e :=
  gap_iff check_37668a2b39dc_16 e
example : tests check_37668a2b39dc_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第十七条（节选）　前期物业服务合同生效之日至所出售房屋交付之日期间发生的物业服务费用，由建设单位承担。
办理管理主体
-/
def check_653562bb8a03_17 : Rule := ⟨"前期物业服务合同生效之日至所出售房屋交付之日期间发生的物业服务费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_653562bb8a03_17 (e : Evidence) :
    review check_653562bb8a03_17 e = .missing ↔ gap check_653562bb8a03_17 e :=
  gap_iff check_653562bb8a03_17 e
example : tests check_653562bb8a03_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第七十六条（节选）　具体管理办法由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_653562bb8a03_76 : Rule := ⟨"具体管理办法", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_653562bb8a03_76 (e : Evidence) :
    review check_653562bb8a03_76 e = .missing ↔ gap check_653562bb8a03_76 e :=
  gap_iff check_653562bb8a03_76 e
example : tests check_653562bb8a03_76 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
