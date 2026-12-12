import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第二十七条（节选）　具体办法由市城市管理主管部门制定并公布。
制定编制主体
-/
def check_afa446c5bbe6_27 : Rule := ⟨"具体办法", "市城市管理主管部门", .prepare, "制定并公布", false, false⟩
theorem rule_afa446c5bbe6_27 (e : Evidence) :
    review check_afa446c5bbe6_27 e = .missing ↔ gap check_afa446c5bbe6_27 e :=
  gap_iff check_afa446c5bbe6_27 e
example : tests check_afa446c5bbe6_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第四十五条（节选）　常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_4fa823215d34_45 : Rule := ⟨"常务委员会工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_4fa823215d34_45 (e : Evidence) :
    review check_4fa823215d34_45 e = .missing ↔ gap check_4fa823215d34_45 e :=
  gap_iff check_4fa823215d34_45 e
example : tests check_4fa823215d34_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第八条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_98cb4917326c_8 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_98cb4917326c_8 (e : Evidence) :
    review check_98cb4917326c_8 e = .missing ↔ gap check_98cb4917326c_8 e :=
  gap_iff check_98cb4917326c_8 e
example : tests check_98cb4917326c_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第十二条（节选）　具体办法由市、县（市）人民政府另行制定。
制定编制主体
-/
def check_c79171b821f6_12 : Rule := ⟨"具体办法", "市、县（市）人民政府", .prepare, "制定", false, true⟩
theorem rule_c79171b821f6_12 (e : Evidence) :
    review check_c79171b821f6_12 e = .missing ↔ gap check_c79171b821f6_12 e :=
  gap_iff check_c79171b821f6_12 e
example : tests check_c79171b821f6_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第二十四条（节选）　未实行物业管理的，由居民委员会、村民委员会确定电动自行车停放、充电安全管理人员，
决定审批主体
-/
def check_21b60e3b6c96_24 : Rule := ⟨"未实行物业管理的，", "居民委员会、村民委员会", .decide, "确定电动自行车停放、充电安全管理人员", false, false⟩
theorem rule_21b60e3b6c96_24 (e : Evidence) :
    review check_21b60e3b6c96_24 e = .missing ↔ gap check_21b60e3b6c96_24 e :=
  gap_iff check_21b60e3b6c96_24 e
example : tests check_21b60e3b6c96_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
