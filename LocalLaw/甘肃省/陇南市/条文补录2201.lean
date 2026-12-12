import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第六条（节选）　本市人民代表大会及其常务委员会制定地方性法规所需经费由本级财政保障。
办理管理主体
-/
def check_344d81a25f43_6 : Rule := ⟨"本市人民代表大会及其常务委员会制定地方性法规所需经费", "本级财政", .administer, "保障", false, false⟩
theorem rule_344d81a25f43_6 (e : Evidence) :
    review check_344d81a25f43_6 e = .missing ↔ gap check_344d81a25f43_6 e :=
  gap_iff check_344d81a25f43_6 e
example : tests check_344d81a25f43_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第七条（节选）　立法规划和年度立法计划项目在实施中需要调整的，由主任会议决定。
决定审批主体
-/
def check_344d81a25f43_7 : Rule := ⟨"立法规划和年度立法计划项目在实施中需要调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_344d81a25f43_7 (e : Evidence) :
    review check_344d81a25f43_7 e = .missing ↔ gap check_344d81a25f43_7 e :=
  gap_iff check_344d81a25f43_7 e
example : tests check_344d81a25f43_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第五十一条（节选）　常务委员会法制工作机构拟订地方性法规解释草案，由主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_344d81a25f43_51 : Rule := ⟨"常务委员会法制工作机构拟订地方性法规解释草案，", "主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_344d81a25f43_51 (e : Evidence) :
    review check_344d81a25f43_51 e = .missing ↔ gap check_344d81a25f43_51 e :=
  gap_iff check_344d81a25f43_51 e
example : tests check_344d81a25f43_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第十二条（节选）　南北两山绿化范围内，国家所有的绿化用地，由武都区人民政府南北两山绿化主管部门和有关主管部门组织开展造林绿化；
组织实施主体
-/
def check_2147d27e730c_12 : Rule := ⟨"南北两山绿化范围内，国家所有的绿化用地，", "武都区人民政府南北两山绿化主管部门和有关主管部门", .organize, "组织开展造林绿化", false, false⟩
theorem rule_2147d27e730c_12 (e : Evidence) :
    review check_2147d27e730c_12 e = .missing ↔ gap check_2147d27e730c_12 e :=
  gap_iff check_2147d27e730c_12 e
example : tests check_2147d27e730c_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第四十条（节选）　物业保修期内发生的维修责任和费用，由建设单位承担；
办理管理主体
-/
def check_7c74d41aef51_40 : Rule := ⟨"物业保修期内发生的维修责任和费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_7c74d41aef51_40 (e : Evidence) :
    review check_7c74d41aef51_40 e = .missing ↔ gap check_7c74d41aef51_40 e :=
  gap_iff check_7c74d41aef51_40 e
example : tests check_7c74d41aef51_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第五十条（节选）　物业管理中所需的临时管理规约、管理规约、业主大会议事规则、物业服务合同、承接查验协议和装饰装修管理服务协议等示范文本由市人民政府住房和城乡建设主管部门制定并公布，
制定编制主体
-/
def check_7c74d41aef51_50 : Rule := ⟨"物业管理中所需的临时管理规约、管理规约、业主大会议事规则、物业服务合同、承接查验协议和装饰装修管理服务协议等示范文本", "市人民政府住房和城乡建设主管部门", .prepare, "制定并公布", false, false⟩
theorem rule_7c74d41aef51_50 (e : Evidence) :
    review check_7c74d41aef51_50 e = .missing ↔ gap check_7c74d41aef51_50 e :=
  gap_iff check_7c74d41aef51_50 e
example : tests check_7c74d41aef51_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第十二条（节选）　市、县（区）、乡（镇）级集中式饮用水水源保护区的划定，由市、县（区）人民政府提出划定方案，
制定编制主体
-/
def check_83f1837a87aa_12 : Rule := ⟨"市、县（区）、乡（镇）级集中式饮用水水源保护区的划定，", "市、县（区）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_83f1837a87aa_12 (e : Evidence) :
    review check_83f1837a87aa_12 e = .missing ↔ gap check_83f1837a87aa_12 e :=
  gap_iff check_83f1837a87aa_12 e
example : tests check_83f1837a87aa_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第二十一条（节选）　分散式饮用水水源地，由乡（镇）人民政府提出意见，
制定编制主体
-/
def check_83f1837a87aa_21 : Rule := ⟨"分散式饮用水水源地，", "乡（镇）人民政府", .prepare, "提出意见", false, false⟩
theorem rule_83f1837a87aa_21 (e : Evidence) :
    review check_83f1837a87aa_21 e = .missing ↔ gap check_83f1837a87aa_21 e :=
  gap_iff check_83f1837a87aa_21 e
example : tests check_83f1837a87aa_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
