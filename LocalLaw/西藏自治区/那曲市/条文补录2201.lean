import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第十条（节选）　常务委员会会议议程草案由主任会议拟订，
制定编制主体
-/
def check_a5cd4a92aa86_10 : Rule := ⟨"常务委员会会议议程草案", "主任会议", .prepare, "拟订", false, false⟩
theorem rule_a5cd4a92aa86_10 (e : Evidence) :
    review check_a5cd4a92aa86_10 e = .missing ↔ gap check_a5cd4a92aa86_10 e :=
  gap_iff check_a5cd4a92aa86_10 e
example : tests check_a5cd4a92aa86_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第四十一条（节选）　常务委员会审议通过的地方性法规，由常务委员会办事机构报自治区人民代表大会常务委员会批准。
决定审批主体
-/
def check_a5cd4a92aa86_41 : Rule := ⟨"常务委员会审议通过的地方性法规，", "常务委员会办事机构报自治区人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_a5cd4a92aa86_41 (e : Evidence) :
    review check_a5cd4a92aa86_41 e = .missing ↔ gap check_a5cd4a92aa86_41 e :=
  gap_iff check_a5cd4a92aa86_41 e
example : tests check_a5cd4a92aa86_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第四十二条（节选）　常务委员会决定市人民检察院代理检察长的人选，由常务委员会和市人民检察院分别报自治区人民代表大会常务委员会和自治区人民检察院备案。
办理管理主体
-/
def check_a5cd4a92aa86_42 : Rule := ⟨"常务委员会决定市人民检察院代理检察长的人选，", "常务委员会和市人民检察院分别报自治区人民代表大会常务委员会和自治区人民检察院", .administer, "备案", false, false⟩
theorem rule_a5cd4a92aa86_42 (e : Evidence) :
    review check_a5cd4a92aa86_42 e = .missing ↔ gap check_a5cd4a92aa86_42 e :=
  gap_iff check_a5cd4a92aa86_42 e
example : tests check_a5cd4a92aa86_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第四十三条（节选）　常务委员会接受常务委员会组成人员、市人民政府市长和副市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长、专门委员会组成人员的辞职请求，由常务委员会报市人民代表大会备案。
办理管理主体
-/
def check_a5cd4a92aa86_43 : Rule := ⟨"常务委员会接受常务委员会组成人员、市人民政府市长和副市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长、专门委员会组成人员的辞职请求，", "常务委员会报市人民代表大会", .administer, "备案", false, false⟩
theorem rule_a5cd4a92aa86_43 (e : Evidence) :
    review check_a5cd4a92aa86_43 e = .missing ↔ gap check_a5cd4a92aa86_43 e :=
  gap_iff check_a5cd4a92aa86_43 e
example : tests check_a5cd4a92aa86_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第四十五条（节选）　向本级人民代表大会代表通报和向社会公布的内容、方式，由主任会议决定。
决定审批主体
-/
def check_a5cd4a92aa86_45 : Rule := ⟨"向本级人民代表大会代表通报和向社会公布的内容、方式，", "主任会议", .decide, "决定", false, false⟩
theorem rule_a5cd4a92aa86_45 (e : Evidence) :
    review check_a5cd4a92aa86_45 e = .missing ↔ gap check_a5cd4a92aa86_45 e :=
  gap_iff check_a5cd4a92aa86_45 e
example : tests check_a5cd4a92aa86_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第十二条（节选）　立法规划和立法计划草案经提请市人民代表大会常务委员会主任会议研究通过后，由市人民代表大会常务委员会办事机构向社会公布。
公告发布主体
-/
def check_ad4a4313dbf9_12 : Rule := ⟨"立法规划和立法计划草案经提请市人民代表大会常务委员会主任会议研究通过后，", "市人民代表大会常务委员会办事机构", .publish, "向社会公布", false, false⟩
theorem rule_ad4a4313dbf9_12 (e : Evidence) :
    review check_ad4a4313dbf9_12 e = .missing ↔ gap check_ad4a4313dbf9_12 e :=
  gap_iff check_ad4a4313dbf9_12 e
example : tests check_ad4a4313dbf9_12 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第十七条（节选）　跨县（区）的饮用水水源地，由市人民政府统筹协调，
组织实施主体
-/
def check_fad54f77c27e_17 : Rule := ⟨"跨县（区）的饮用水水源地，", "市人民政府", .organize, "统筹协调", false, false⟩
theorem rule_fad54f77c27e_17 (e : Evidence) :
    review check_fad54f77c27e_17 e = .missing ↔ gap check_fad54f77c27e_17 e :=
  gap_iff check_fad54f77c27e_17 e
example : tests check_fad54f77c27e_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
