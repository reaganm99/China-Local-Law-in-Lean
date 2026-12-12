import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第五十三条（节选）　常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_0e62c40738f6_53 : Rule := ⟨"常务委员会工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_0e62c40738f6_53 (e : Evidence) :
    review check_0e62c40738f6_53 e = .missing ↔ gap check_0e62c40738f6_53 e :=
  gap_iff check_0e62c40738f6_53 e
example : tests check_0e62c40738f6_53 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第十六条（节选）　实行自我管理的住宅小区，由业主委员会负责；
办理管理主体
-/
def check_e953b6735b21_16 : Rule := ⟨"实行自我管理的住宅小区，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_e953b6735b21_16 (e : Evidence) :
    review check_e953b6735b21_16 e = .missing ↔ gap check_e953b6735b21_16 e :=
  gap_iff check_e953b6735b21_16 e
example : tests check_e953b6735b21_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第十九条（节选）　无物业服务企业的，由管理单位负责；
办理管理主体
-/
def check_07c1cb5ad336_19 : Rule := ⟨"无物业服务企业的，", "管理单位", .administer, "负责", false, false⟩
theorem rule_07c1cb5ad336_19 (e : Evidence) :
    review check_07c1cb5ad336_19 e = .missing ↔ gap check_07c1cb5ad336_19 e :=
  gap_iff check_07c1cb5ad336_19 e
example : tests check_07c1cb5ad336_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第十一条（节选）　湖泊保护名录由市人民政府公布，
公告发布主体
-/
def check_2def3514f422_11 : Rule := ⟨"湖泊保护名录", "市人民政府", .publish, "公布", false, false⟩
theorem rule_2def3514f422_11 (e : Evidence) :
    review check_2def3514f422_11 e = .missing ↔ gap check_2def3514f422_11 e :=
  gap_iff check_2def3514f422_11 e
example : tests check_2def3514f422_11 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第六条（节选）　长港河上的国省干线桥梁由交通运输主管部门管理维护；
办理管理主体
-/
def check_749cfb72197b_6 : Rule := ⟨"长港河上的国省干线桥梁", "交通运输主管部门", .administer, "管理维护", false, false⟩
theorem rule_749cfb72197b_6 (e : Evidence) :
    review check_749cfb72197b_6 e = .missing ↔ gap check_749cfb72197b_6 e :=
  gap_iff check_749cfb72197b_6 e
example : tests check_749cfb72197b_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
