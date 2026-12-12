import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文节选
第三条（节选）　城市建成区以及实行城市化管理区域的具体范围由市、县(区)人民政府确定，
决定审批主体
-/
def check_fc4cb7b49f83_3 : Rule := ⟨"城市建成区以及实行城市化管理区域的具体范围", "市、县(区)人民政府", .decide, "确定", false, false⟩
theorem rule_fc4cb7b49f83_3 (e : Evidence) :
    review check_fc4cb7b49f83_3 e = .missing ↔ gap check_fc4cb7b49f83_3 e :=
  gap_iff check_fc4cb7b49f83_3 e
example : tests check_fc4cb7b49f83_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市“门前三包”责任制管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5
原文节选
第十二条（节选）　跨行政区域的，由市城市管理部门确定并告知责任人。
决定审批主体
-/
def check_fc4cb7b49f83_12 : Rule := ⟨"跨行政区域的，", "市城市管理部门", .decide, "确定并告知责任人", false, false⟩
theorem rule_fc4cb7b49f83_12 (e : Evidence) :
    review check_fc4cb7b49f83_12 e = .missing ↔ gap check_fc4cb7b49f83_12 e :=
  gap_iff check_fc4cb7b49f83_12 e
example : tests check_fc4cb7b49f83_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第六条（节选）　会议召开的日期由主任会议决定。
决定审批主体
-/
def check_f515d6b96ae2_6 : Rule := ⟨"会议召开的日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_f515d6b96ae2_6 (e : Evidence) :
    review check_f515d6b96ae2_6 e = .missing ↔ gap check_f515d6b96ae2_6 e :=
  gap_iff check_f515d6b96ae2_6 e
example : tests check_f515d6b96ae2_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第九条（节选）　常务委员会会议议程草案由主任会议拟订，
制定编制主体
-/
def check_f515d6b96ae2_9 : Rule := ⟨"常务委员会会议议程草案", "主任会议", .prepare, "拟订", false, false⟩
theorem rule_f515d6b96ae2_9 (e : Evidence) :
    review check_f515d6b96ae2_9 e = .missing ↔ gap check_f515d6b96ae2_9 e :=
  gap_iff check_f515d6b96ae2_9 e
example : tests check_f515d6b96ae2_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第十五条（节选）　分组名单由常务委员会办事机构拟定，
制定编制主体
-/
def check_f515d6b96ae2_15 : Rule := ⟨"分组名单", "常务委员会办事机构", .prepare, "拟定", false, false⟩
theorem rule_f515d6b96ae2_15 (e : Evidence) :
    review check_f515d6b96ae2_15 e = .missing ↔ gap check_f515d6b96ae2_15 e :=
  gap_iff check_f515d6b96ae2_15 e
example : tests check_f515d6b96ae2_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第四十一条（节选）　常务委员会审议通过的地方性法规，由常务委员会办事机构报自治区人民代表大会常务委员会批准。
决定审批主体
-/
def check_f515d6b96ae2_41 : Rule := ⟨"常务委员会审议通过的地方性法规，", "常务委员会办事机构报自治区人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_f515d6b96ae2_41 (e : Evidence) :
    review check_f515d6b96ae2_41 e = .missing ↔ gap check_f515d6b96ae2_41 e :=
  gap_iff check_f515d6b96ae2_41 e
example : tests check_f515d6b96ae2_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第四十二条（节选）　常务委员会决定市人民检察院代理检察长的人选，由常务委员会和市人民检察院分别报自治区人民代表大会常务委员会和自治区人民检察院备案。
办理管理主体
-/
def check_f515d6b96ae2_42 : Rule := ⟨"常务委员会决定市人民检察院代理检察长的人选，", "常务委员会和市人民检察院分别报自治区人民代表大会常务委员会和自治区人民检察院", .administer, "备案", false, false⟩
theorem rule_f515d6b96ae2_42 (e : Evidence) :
    review check_f515d6b96ae2_42 e = .missing ↔ gap check_f515d6b96ae2_42 e :=
  gap_iff check_f515d6b96ae2_42 e
example : tests check_f515d6b96ae2_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第四十三条（节选）　常务委员会接受常务委员会组成人员、市人民政府市长和副市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长、专门委员会组成人员的辞职请求，由常务委员会报市人民代表大会备案。
办理管理主体
-/
def check_f515d6b96ae2_43 : Rule := ⟨"常务委员会接受常务委员会组成人员、市人民政府市长和副市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长、专门委员会组成人员的辞职请求，", "常务委员会报市人民代表大会", .administer, "备案", false, false⟩
theorem rule_f515d6b96ae2_43 (e : Evidence) :
    review check_f515d6b96ae2_43 e = .missing ↔ gap check_f515d6b96ae2_43 e :=
  gap_iff check_f515d6b96ae2_43 e
example : tests check_f515d6b96ae2_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第四十五条（节选）　向本级人民代表大会代表通报和向社会公布的内容、方式，由主任会议决定。
决定审批主体
-/
def check_f515d6b96ae2_45 : Rule := ⟨"向本级人民代表大会代表通报和向社会公布的内容、方式，", "主任会议", .decide, "决定", false, false⟩
theorem rule_f515d6b96ae2_45 (e : Evidence) :
    review check_f515d6b96ae2_45 e = .missing ↔ gap check_f515d6b96ae2_45 e :=
  gap_iff check_f515d6b96ae2_45 e
example : tests check_f515d6b96ae2_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第十九条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_64f67de40245_19 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_64f67de40245_19 (e : Evidence) :
    review check_64f67de40245_19 e = .missing ↔ gap check_64f67de40245_19 e :=
  gap_iff check_64f67de40245_19 e
example : tests check_64f67de40245_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第二十九条（节选）　法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，
决定审批主体
-/
def check_64f67de40245_29 : Rule := ⟨"法规草案修改稿经各代表团审议，", "法制委员会根据各代表团", .decide, "审议意见进行修改", false, false⟩
theorem rule_64f67de40245_29 (e : Evidence) :
    review check_64f67de40245_29 e = .missing ↔ gap check_64f67de40245_29 e :=
  gap_iff check_64f67de40245_29 e
example : tests check_64f67de40245_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第二十七条（节选）　协商不成的，由市人民政府水行政主管部门协调解决。
组织实施主体
-/
def check_014df20eb905_27 : Rule := ⟨"协商不成的，", "市人民政府水行政主管部门", .organize, "协调解决", false, false⟩
theorem rule_014df20eb905_27 (e : Evidence) :
    review check_014df20eb905_27 e = .missing ↔ gap check_014df20eb905_27 e :=
  gap_iff check_014df20eb905_27 e
example : tests check_014df20eb905_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
