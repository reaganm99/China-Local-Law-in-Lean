import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第五十一条（节选）　常务委员会法制工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_c1a3abfdb4f8_51 : Rule := ⟨"常务委员会法制工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_c1a3abfdb4f8_51 (e : Evidence) :
    review check_c1a3abfdb4f8_51 e = .missing ↔ gap check_c1a3abfdb4f8_51 e :=
  gap_iff check_c1a3abfdb4f8_51 e
example : tests check_c1a3abfdb4f8_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第七条（节选）　未实行物业委托管理的居住小区，由街道办事处负责。
办理管理主体
-/
def check_dca5e18cc380_7 : Rule := ⟨"未实行物业委托管理的居住小区，", "街道办事处", .administer, "负责", false, false⟩
theorem rule_dca5e18cc380_7 (e : Evidence) :
    review check_dca5e18cc380_7 e = .missing ↔ gap check_dca5e18cc380_7 e :=
  gap_iff check_dca5e18cc380_7 e
example : tests check_dca5e18cc380_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第十三条（节选）　各级河长湖长考核工作由本级河长湖长制工作机构承担。
办理管理主体
-/
def check_ffc351d45fd7_13 : Rule := ⟨"各级河长湖长考核工作", "本级河长湖长制工作机构", .administer, "承担", false, false⟩
theorem rule_ffc351d45fd7_13 (e : Evidence) :
    review check_ffc351d45fd7_13 e = .missing ↔ gap check_ffc351d45fd7_13 e :=
  gap_iff check_ffc351d45fd7_13 e
example : tests check_ffc351d45fd7_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第九条（节选）　红色文化遗址保护名录由文化行政主管部门提出意见报市人民政府批准认定后向社会公布，
制定编制主体
-/
def check_131dc940e8c6_9 : Rule := ⟨"红色文化遗址保护名录", "文化行政主管部门", .prepare, "提出意见报市人民政府批准认定后向社会公布", false, false⟩
theorem rule_131dc940e8c6_9 (e : Evidence) :
    review check_131dc940e8c6_9 e = .missing ↔ gap check_131dc940e8c6_9 e :=
  gap_iff check_131dc940e8c6_9 e
example : tests check_131dc940e8c6_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
