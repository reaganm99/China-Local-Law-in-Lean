import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第四条（节选）　会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_e0cec71978f7_4 : Rule := ⟨"会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_e0cec71978f7_4 (e : Evidence) :
    review check_e0cec71978f7_4 e = .missing ↔ gap check_e0cec71978f7_4 e :=
  gap_iff check_e0cec71978f7_4 e
example : tests check_e0cec71978f7_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第十六条（节选）　会议审议议案和有关报告，一般由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_e0cec71978f7_16 : Rule := ⟨"会议审议议案和有关报告，一般", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_e0cec71978f7_16 (e : Evidence) :
    review check_e0cec71978f7_16 e = .missing ↔ gap check_e0cec71978f7_16 e :=
  gap_iff check_e0cec71978f7_16 e
example : tests check_e0cec71978f7_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二十二条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_e0cec71978f7_22 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_e0cec71978f7_22 (e : Evidence) :
    review check_e0cec71978f7_22 e = .missing ↔ gap check_e0cec71978f7_22 e :=
  gap_iff check_e0cec71978f7_22 e
example : tests check_e0cec71978f7_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二十七条（节选）　列入会议议程的议案，由各代表团审议。
决定审批主体
-/
def check_e0cec71978f7_27 : Rule := ⟨"列入会议议程的议案，", "各代表团", .decide, "审议", false, false⟩
theorem rule_e0cec71978f7_27 (e : Evidence) :
    review check_e0cec71978f7_27 e = .missing ↔ gap check_e0cec71978f7_27 e :=
  gap_iff check_e0cec71978f7_27 e
example : tests check_e0cec71978f7_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第四十三条（节选）　宣誓仪式由市人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_e0cec71978f7_43 : Rule := ⟨"宣誓仪式", "市人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_e0cec71978f7_43 (e : Evidence) :
    review check_e0cec71978f7_43 e = .missing ↔ gap check_e0cec71978f7_43 e :=
  gap_iff check_e0cec71978f7_43 e
example : tests check_e0cec71978f7_43 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第四十四条（节选）　市人民代表大会会议补选时，补选程序和方式由大会全体会议决定。
决定审批主体
-/
def check_e0cec71978f7_44 : Rule := ⟨"市人民代表大会会议补选时，补选程序和方式", "大会全体会议", .decide, "决定", false, false⟩
theorem rule_e0cec71978f7_44 (e : Evidence) :
    review check_e0cec71978f7_44 e = .missing ↔ gap check_e0cec71978f7_44 e :=
  gap_iff check_e0cec71978f7_44 e
example : tests check_e0cec71978f7_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第三十一条（节选）　地方性法规案列入常务委员会会议议程的，由有关专门委员会提出审议意见报告。
制定编制主体
-/
def check_6a70113aa015_31 : Rule := ⟨"地方性法规案列入常务委员会会议议程的，", "有关专门委员会", .prepare, "提出审议意见报告", false, false⟩
theorem rule_6a70113aa015_31 (e : Evidence) :
    review check_6a70113aa015_31 e = .missing ↔ gap check_6a70113aa015_31 e :=
  gap_iff check_6a70113aa015_31 e
example : tests check_6a70113aa015_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第三十九条（节选）　经三次常务委员会会议审议交付表决的地方性法规案，由法制委员会根据第一次常务委员会分组会议审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议，
决定审批主体
-/
def check_6a70113aa015_39 : Rule := ⟨"经三次常务委员会会议审议交付表决的地方性法规案，", "法制委员会根据第一次常务委员会分组会议", .decide, "审议意见、有关的专门委员会审议意见以及其他各方面提出的意见进行统一审议", false, false⟩
theorem rule_6a70113aa015_39 (e : Evidence) :
    review check_6a70113aa015_39 e = .missing ↔ gap check_6a70113aa015_39 e :=
  gap_iff check_6a70113aa015_39 e
example : tests check_6a70113aa015_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文节选
第十条（节选）　责任区跨行政区域导致责任人不明确的，由共同的上一级人民政府住房和城乡建设部门确定并予书面告知。
决定审批主体
-/
def check_e4f296a0cd49_10 : Rule := ⟨"责任区跨行政区域导致责任人不明确的，", "共同的上一级人民政府住房和城乡建设部门", .decide, "确定并予书面告知", false, false⟩
theorem rule_e4f296a0cd49_10 (e : Evidence) :
    review check_e4f296a0cd49_10 e = .missing ↔ gap check_e4f296a0cd49_10 e :=
  gap_iff check_e4f296a0cd49_10 e
example : tests check_e4f296a0cd49_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
