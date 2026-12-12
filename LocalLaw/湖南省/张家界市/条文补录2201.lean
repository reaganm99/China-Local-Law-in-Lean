import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第十九条（节选）　市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_97552dd6ac9a_19 : Rule := ⟨"市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_97552dd6ac9a_19 (e : Evidence) :
    review check_97552dd6ac9a_19 e = .missing ↔ gap check_97552dd6ac9a_19 e :=
  gap_iff check_97552dd6ac9a_19 e
example : tests check_97552dd6ac9a_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第三十七条（节选）　市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_97552dd6ac9a_37 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_97552dd6ac9a_37 (e : Evidence) :
    review check_97552dd6ac9a_37 e = .missing ↔ gap check_97552dd6ac9a_37 e :=
  gap_iff check_97552dd6ac9a_37 e
example : tests check_97552dd6ac9a_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第八条（节选）　在旅游基础研究、资源利用、产品开发、形象推广、产业融合等方面取得突出成绩，为促进全域旅游发展做出重大贡献的单位和个人，由市、区县人民政府给予奖励，
办理管理主体
-/
def check_3511dabcf897_8 : Rule := ⟨"在旅游基础研究、资源利用、产品开发、形象推广、产业融合等方面取得突出成绩，为促进全域旅游发展做出重大贡献的单位和个人，", "市、区县人民政府", .administer, "给予奖励", false, false⟩
theorem rule_3511dabcf897_8 (e : Evidence) :
    review check_3511dabcf897_8 e = .missing ↔ gap check_3511dabcf897_8 e :=
  gap_iff check_3511dabcf897_8 e
example : tests check_3511dabcf897_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第二十二条（节选）　景区规划依照法定权限由市、区县人民政府审批；
决定审批主体
-/
def check_3511dabcf897_22 : Rule := ⟨"景区规划依照法定权限", "市、区县人民政府", .decide, "审批", false, false⟩
theorem rule_3511dabcf897_22 (e : Evidence) :
    review check_3511dabcf897_22 e = .missing ↔ gap check_3511dabcf897_22 e :=
  gap_iff check_3511dabcf897_22 e
example : tests check_3511dabcf897_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第二十六条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_3511dabcf897_26 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_3511dabcf897_26 (e : Evidence) :
    review check_3511dabcf897_26 e = .missing ↔ gap check_3511dabcf897_26 e :=
  gap_iff check_3511dabcf897_26 e
example : tests check_3511dabcf897_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第十二条（节选）　二级古树由市林业主管部门审定，
决定审批主体
-/
def check_2a9fef91f002_12 : Rule := ⟨"二级古树", "市林业主管部门", .decide, "审定", false, false⟩
theorem rule_2a9fef91f002_12 (e : Evidence) :
    review check_2a9fef91f002_12 e = .missing ↔ gap check_2a9fef91f002_12 e :=
  gap_iff check_2a9fef91f002_12 e
example : tests check_2a9fef91f002_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第三十一条（节选）　重点工地范围及具体监测的办法由住房与城乡建设主管部门规定。
制定编制主体
-/
def check_9cc4ad6b4b80_31 : Rule := ⟨"重点工地范围及具体监测的办法", "住房与城乡建设主管部门", .prepare, "规定", false, false⟩
theorem rule_9cc4ad6b4b80_31 (e : Evidence) :
    review check_9cc4ad6b4b80_31 e = .missing ↔ gap check_9cc4ad6b4b80_31 e :=
  gap_iff check_9cc4ad6b4b80_31 e
example : tests check_9cc4ad6b4b80_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
