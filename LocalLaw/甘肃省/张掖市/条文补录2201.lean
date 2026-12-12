import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第二十七条（节选）　无人驾驶航空器管制空域的具体范围由市人民政府公布。
公告发布主体
-/
def check_bdbdb847ecdf_27 : Rule := ⟨"无人驾驶航空器管制空域的具体范围", "市人民政府", .publish, "公布", false, false⟩
theorem rule_bdbdb847ecdf_27 (e : Evidence) :
    review check_bdbdb847ecdf_27 e = .missing ↔ gap check_bdbdb847ecdf_27 e :=
  gap_iff check_bdbdb847ecdf_27 e
example : tests check_bdbdb847ecdf_27 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第十二条（节选）　代征绿地由城市绿化行政主管部门协调建设单位办理移交手续，
组织实施主体
-/
def check_5a6c76bd6ca1_12 : Rule := ⟨"代征绿地", "城市绿化行政主管部门", .organize, "协调建设单位办理移交手续", false, false⟩
theorem rule_5a6c76bd6ca1_12 (e : Evidence) :
    review check_5a6c76bd6ca1_12 e = .missing ↔ gap check_5a6c76bd6ca1_12 e :=
  gap_iff check_5a6c76bd6ca1_12 e
example : tests check_5a6c76bd6ca1_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第三十八条（节选）　其他电动车实行过渡期管理制度，过渡期限、号牌式样、驾驶人资格等具体管理办法由市人民政府制定。
制定编制主体
-/
def check_36941edfa4e5_38 : Rule := ⟨"其他电动车实行过渡期管理制度，过渡期限、号牌式样、驾驶人资格等具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_36941edfa4e5_38 (e : Evidence) :
    review check_36941edfa4e5_38 e = .missing ↔ gap check_36941edfa4e5_38 e :=
  gap_iff check_36941edfa4e5_38 e
example : tests check_36941edfa4e5_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第八条（节选）　地方立法所需经费由本级财政保障。
办理管理主体
-/
def check_0c81645cd16c_8 : Rule := ⟨"地方立法所需经费", "本级财政", .administer, "保障", false, false⟩
theorem rule_0c81645cd16c_8 (e : Evidence) :
    review check_0c81645cd16c_8 e = .missing ↔ gap check_0c81645cd16c_8 e :=
  gap_iff check_0c81645cd16c_8 e
example : tests check_0c81645cd16c_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，由市人民代表大会有关专门委员会审议，
决定审批主体
-/
def check_0c81645cd16c_25 : Rule := ⟨"列入市人民代表大会会议议程的法规案，", "市人民代表大会有关专门委员会", .decide, "审议", false, false⟩
theorem rule_0c81645cd16c_25 (e : Evidence) :
    review check_0c81645cd16c_25 e = .missing ↔ gap check_0c81645cd16c_25 e :=
  gap_iff check_0c81645cd16c_25 e
example : tests check_0c81645cd16c_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第四十四条（节选）　法规的报批工作由常务委员会法制工作委员会负责办理。
办理管理主体
-/
def check_0c81645cd16c_44 : Rule := ⟨"法规的报批工作", "常务委员会法制工作委员会", .administer, "负责办理", false, false⟩
theorem rule_0c81645cd16c_44 (e : Evidence) :
    review check_0c81645cd16c_44 e = .missing ↔ gap check_0c81645cd16c_44 e :=
  gap_iff check_0c81645cd16c_44 e
example : tests check_0c81645cd16c_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第五十条（节选）　常务委员会法制工作委员会研究拟定法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_0c81645cd16c_50 : Rule := ⟨"常务委员会法制工作委员会研究拟定法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_0c81645cd16c_50 (e : Evidence) :
    review check_0c81645cd16c_50 e = .missing ↔ gap check_0c81645cd16c_50 e :=
  gap_iff check_0c81645cd16c_50 e
example : tests check_0c81645cd16c_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第五十八条（节选）　常务委员会对市人民政府规章作出的撤销决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_0c81645cd16c_58 : Rule := ⟨"常务委员会对市人民政府规章作出的撤销决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_0c81645cd16c_58 (e : Evidence) :
    review check_0c81645cd16c_58 e = .missing ↔ gap check_0c81645cd16c_58 e :=
  gap_iff check_0c81645cd16c_58 e
example : tests check_0c81645cd16c_58 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
