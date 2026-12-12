import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第六条（节选）　会议召开的日期由主任会议决定。
决定审批主体
-/
def check_31051b4ec6b7_6 : Rule := ⟨"会议召开的日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_31051b4ec6b7_6 (e : Evidence) :
    review check_31051b4ec6b7_6 e = .missing ↔ gap check_31051b4ec6b7_6 e :=
  gap_iff check_31051b4ec6b7_6 e
example : tests check_31051b4ec6b7_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第十条（节选）　常务委员会会议议程草案由主任会议拟定，
制定编制主体
-/
def check_31051b4ec6b7_10 : Rule := ⟨"常务委员会会议议程草案", "主任会议", .prepare, "拟定", false, false⟩
theorem rule_31051b4ec6b7_10 (e : Evidence) :
    review check_31051b4ec6b7_10 e = .missing ↔ gap check_31051b4ec6b7_10 e :=
  gap_iff check_31051b4ec6b7_10 e
example : tests check_31051b4ec6b7_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第十五条（节选）　分组名单由常务委员会办事机构拟定，
制定编制主体
-/
def check_31051b4ec6b7_15 : Rule := ⟨"分组名单", "常务委员会办事机构", .prepare, "拟定", false, false⟩
theorem rule_31051b4ec6b7_15 (e : Evidence) :
    review check_31051b4ec6b7_15 e = .missing ↔ gap check_31051b4ec6b7_15 e :=
  gap_iff check_31051b4ec6b7_15 e
example : tests check_31051b4ec6b7_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第四十三条（节选）　常务委员会会议审议通过的地方性法规，由常务委员会办事机构报自治区人民代表大会常务委员会批准。
决定审批主体
-/
def check_31051b4ec6b7_43 : Rule := ⟨"常务委员会会议审议通过的地方性法规，", "常务委员会办事机构报自治区人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_31051b4ec6b7_43 (e : Evidence) :
    review check_31051b4ec6b7_43 e = .missing ↔ gap check_31051b4ec6b7_43 e :=
  gap_iff check_31051b4ec6b7_43 e
example : tests check_31051b4ec6b7_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第四十四条（节选）　常务委员会决定市人民检察院代理检察长的人选，由常务委员会和市人民检察院分别报自治区人民代表大会常务委员会和自治区人民检察院备案。
办理管理主体
-/
def check_31051b4ec6b7_44 : Rule := ⟨"常务委员会决定市人民检察院代理检察长的人选，", "常务委员会和市人民检察院分别报自治区人民代表大会常务委员会和自治区人民检察院", .administer, "备案", false, false⟩
theorem rule_31051b4ec6b7_44 (e : Evidence) :
    review check_31051b4ec6b7_44 e = .missing ↔ gap check_31051b4ec6b7_44 e :=
  gap_iff check_31051b4ec6b7_44 e
example : tests check_31051b4ec6b7_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第四十五条（节选）　常务委员会接受常务委员会组成人员、市人民政府市长和副市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长和市人民代表大会专门委员会组成人员的辞职请求，由常务委员会报市人民代表大会备案。
办理管理主体
-/
def check_31051b4ec6b7_45 : Rule := ⟨"常务委员会接受常务委员会组成人员、市人民政府市长和副市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长和市人民代表大会专门委员会组成人员的辞职请求，", "常务委员会报市人民代表大会", .administer, "备案", false, false⟩
theorem rule_31051b4ec6b7_45 (e : Evidence) :
    review check_31051b4ec6b7_45 e = .missing ↔ gap check_31051b4ec6b7_45 e :=
  gap_iff check_31051b4ec6b7_45 e
example : tests check_31051b4ec6b7_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第四十七条（节选）　向本级人民代表大会代表通报和向社会公布的内容、方式等，由主任会议决定。
决定审批主体
-/
def check_31051b4ec6b7_47 : Rule := ⟨"向本级人民代表大会代表通报和向社会公布的内容、方式等，", "主任会议", .decide, "决定", false, false⟩
theorem rule_31051b4ec6b7_47 (e : Evidence) :
    review check_31051b4ec6b7_47 e = .missing ↔ gap check_31051b4ec6b7_47 e :=
  gap_iff check_31051b4ec6b7_47 e
example : tests check_31051b4ec6b7_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第六条（节选）　会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_bbf407120c28_6 : Rule := ⟨"会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_bbf407120c28_6 (e : Evidence) :
    review check_bbf407120c28_6 e = .missing ↔ gap check_bbf407120c28_6 e :=
  gap_iff check_bbf407120c28_6 e
example : tests check_bbf407120c28_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第二十条（节选）　市人民代表大会的议案和有关报告，由各代表团全体会议审议。
决定审批主体
-/
def check_bbf407120c28_20 : Rule := ⟨"市人民代表大会的议案和有关报告，", "各代表团全体会议", .decide, "审议", false, false⟩
theorem rule_bbf407120c28_20 (e : Evidence) :
    review check_bbf407120c28_20 e = .missing ↔ gap check_bbf407120c28_20 e :=
  gap_iff check_bbf407120c28_20 e
example : tests check_bbf407120c28_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第二十六条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由主席团会议决定。
决定审批主体
-/
def check_bbf407120c28_26 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "主席团会议", .decide, "决定", false, false⟩
theorem rule_bbf407120c28_26 (e : Evidence) :
    review check_bbf407120c28_26 e = .missing ↔ gap check_bbf407120c28_26 e :=
  gap_iff check_bbf407120c28_26 e
example : tests check_bbf407120c28_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第三十五条（节选）　市人民代表大会法制委员会根据会议审议意见进行修改，提出法规草案表决稿，由常务委员会主任会议决定提请市人民代表大会常务委员会全体会议表决。
决定审批主体
-/
def check_50e926db5f3d_35 : Rule := ⟨"市人民代表大会法制委员会根据会议审议意见进行修改，提出法规草案表决稿，", "常务委员会主任会议", .decide, "决定提请市人民代表大会常务委员会全体会议表决", false, false⟩
theorem rule_50e926db5f3d_35 (e : Evidence) :
    review check_50e926db5f3d_35 e = .missing ↔ gap check_50e926db5f3d_35 e :=
  gap_iff check_50e926db5f3d_35 e
example : tests check_50e926db5f3d_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第三十二条（节选）　护林组长、村级护林员的管护补助及村（居）民管护补助由各县（区）林业和草原主管部门另行规定。
制定编制主体
-/
def check_f5e18b26812c_32 : Rule := ⟨"护林组长、村级护林员的管护补助及村（居）民管护补助", "各县（区）林业和草原主管部门", .prepare, "规定", false, true⟩
theorem rule_f5e18b26812c_32 (e : Evidence) :
    review check_f5e18b26812c_32 e = .missing ↔ gap check_f5e18b26812c_32 e :=
  gap_iff check_f5e18b26812c_32 e
example : tests check_f5e18b26812c_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第十四条（节选）　对已列入名录的红色文化资源，因灭失、损毁等原因需要进行调整的，由市、县（市、区）红色文化资源保护利用工作联席会议提出建议，
制定编制主体
-/
def check_baf2b0814e43_14 : Rule := ⟨"对已列入名录的红色文化资源，因灭失、损毁等原因需要进行调整的，", "市、县（市、区）红色文化资源保护利用工作联席会议", .prepare, "提出建议", false, false⟩
theorem rule_baf2b0814e43_14 (e : Evidence) :
    review check_baf2b0814e43_14 e = .missing ↔ gap check_baf2b0814e43_14 e :=
  gap_iff check_baf2b0814e43_14 e
example : tests check_baf2b0814e43_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
