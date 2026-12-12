import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第五十条（节选）　常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_f063caa8ad81_50 : Rule := ⟨"常务委员会工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_f063caa8ad81_50 (e : Evidence) :
    review check_f063caa8ad81_50 e = .missing ↔ gap check_f063caa8ad81_50 e :=
  gap_iff check_f063caa8ad81_50 e
example : tests check_f063caa8ad81_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第三十六条（节选）　未办理移交手续的，由建设单位负责；
办理管理主体
-/
def check_81ad4ce469b3_36 : Rule := ⟨"未办理移交手续的，", "建设单位", .administer, "负责", false, false⟩
theorem rule_81ad4ce469b3_36 (e : Evidence) :
    review check_81ad4ce469b3_36 e = .missing ↔ gap check_81ad4ce469b3_36 e :=
  gap_iff check_81ad4ce469b3_36 e
example : tests check_81ad4ce469b3_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第九条（节选）　对保护饮用水水源地有突出贡献的单位和个人，由市、县（市、区）人民政府给予奖励。
办理管理主体
-/
def check_915e26d67ffc_9 : Rule := ⟨"对保护饮用水水源地有突出贡献的单位和个人，", "市、县（市、区）人民政府", .administer, "给予奖励", false, false⟩
theorem rule_915e26d67ffc_9 (e : Evidence) :
    review check_915e26d67ffc_9 e = .missing ↔ gap check_915e26d67ffc_9 e :=
  gap_iff check_915e26d67ffc_9 e
example : tests check_915e26d67ffc_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第十四条（节选）　经批准的饮用水水源保护区由市人民政府向社会公布。
公告发布主体
-/
def check_915e26d67ffc_14 : Rule := ⟨"经批准的饮用水水源保护区", "市人民政府", .publish, "向社会公布", false, false⟩
theorem rule_915e26d67ffc_14 (e : Evidence) :
    review check_915e26d67ffc_14 e = .missing ↔ gap check_915e26d67ffc_14 e :=
  gap_iff check_915e26d67ffc_14 e
example : tests check_915e26d67ffc_14 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
