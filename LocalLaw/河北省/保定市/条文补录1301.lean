import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第四十五条（节选）　不得占用城市道路、人行天桥、地下通道、公共绿地等公共场所从事犬只经营活动。
直接禁止行为
-/
def check_6bfb76cfe082_45 : Rule := ⟨.direct, "", "", "占用城市道路、人行天桥、地下通道、公共绿地等公共场所从事犬只经营活动"⟩
theorem rule_6bfb76cfe082_45 (e : Evidence) :
    review check_6bfb76cfe082_45 e = .conflict ↔ conflictFacts check_6bfb76cfe082_45 e :=
  conflict_iff check_6bfb76cfe082_45 e
example : tests check_6bfb76cfe082_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第十七条（节选）　禁止在城市建筑物、构筑物、地面和其他设施以及树木上刻画、涂写、喷涂、张贴小广告。
直接禁止行为
-/
def check_85481e54e05b_17 : Rule := ⟨.direct, "", "", "在城市建筑物、构筑物、地面和其他设施以及树木上刻画、涂写、喷涂、张贴小广告"⟩
theorem rule_85481e54e05b_17 (e : Evidence) :
    review check_85481e54e05b_17 e = .conflict ↔ conflictFacts check_85481e54e05b_17 e :=
  conflict_iff check_85481e54e05b_17 e
example : tests check_85481e54e05b_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第二十二条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_a1c784951de7_22 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_a1c784951de7_22 (e : Evidence) :
    review check_a1c784951de7_22 e = .conflict ↔ conflictFacts check_a1c784951de7_22 e :=
  conflict_iff check_a1c784951de7_22 e
example : tests check_a1c784951de7_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第二十四条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_a1c784951de7_24 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_a1c784951de7_24 (e : Evidence) :
    review check_a1c784951de7_24 e = .conflict ↔ conflictFacts check_a1c784951de7_24 e :=
  conflict_iff check_a1c784951de7_24 e
example : tests check_a1c784951de7_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第二十六条（节选）　在工业遗产保护范围和建设控制地带内，不得实施与保护工作无关的建设工程。
直接禁止行为
-/
def check_0f896e9abd33_26 : Rule := ⟨.direct, "在工业遗产保护范围和建设控制地带内，", "", "实施与保护工作无关的建设工程"⟩
theorem rule_0f896e9abd33_26 (e : Evidence) :
    review check_0f896e9abd33_26 e = .conflict ↔ conflictFacts check_0f896e9abd33_26 e :=
  conflict_iff check_0f896e9abd33_26 e
example : tests check_0f896e9abd33_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第十五条（节选）　禁止驾驶改装、拼装、加装的快递专用电动三轮车上道行驶。
直接禁止行为
-/
def check_21a3c99fbc5d_15 : Rule := ⟨.direct, "", "", "驾驶改装、拼装、加装的快递专用电动三轮车上道行驶"⟩
theorem rule_21a3c99fbc5d_15 (e : Evidence) :
    review check_21a3c99fbc5d_15 e = .conflict ↔ conflictFacts check_21a3c99fbc5d_15 e :=
  conflict_iff check_21a3c99fbc5d_15 e
example : tests check_21a3c99fbc5d_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第三十三条（节选）　经营快递业务的企业及其分支机构、末端网点不得向收件人违规收取费用。
直接禁止行为
-/
def check_21a3c99fbc5d_33 : Rule := ⟨.direct, "经营快递业务的企业及其分支机构、末端网点", "", "向收件人违规收取费用"⟩
theorem rule_21a3c99fbc5d_33 (e : Evidence) :
    review check_21a3c99fbc5d_33 e = .conflict ↔ conflictFacts check_21a3c99fbc5d_33 e :=
  conflict_iff check_21a3c99fbc5d_33 e
example : tests check_21a3c99fbc5d_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第十六条（节选）　河道管理范围内的水域、沙洲、滩地、两岸堤防和护堤地由水行政主管部门管理，任何单位和个人不得非法侵占。
直接禁止行为
-/
def check_75e68386fdae_16 : Rule := ⟨.direct, "河道管理范围内的水域、沙洲、滩地、两岸堤防和护堤地由水行政主管部门管理，任何单位和个人", "", "非法侵占"⟩
theorem rule_75e68386fdae_16 (e : Evidence) :
    review check_75e68386fdae_16 e = .conflict ↔ conflictFacts check_75e68386fdae_16 e :=
  conflict_iff check_75e68386fdae_16 e
example : tests check_75e68386fdae_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《保定市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920e759e0b0b
原文节选
第二十一条（节选）　河流故道、旧堤、原有工程设施等，不得随意填堵、占用、拆毁。
直接禁止行为
-/
def check_75e68386fdae_21 : Rule := ⟨.direct, "河流故道、旧堤、原有工程设施等，", "", "随意填堵、占用、拆毁"⟩
theorem rule_75e68386fdae_21 (e : Evidence) :
    review check_75e68386fdae_21 e = .conflict ↔ conflictFacts check_75e68386fdae_21 e :=
  conflict_iff check_75e68386fdae_21 e
example : tests check_75e68386fdae_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第二十九条（节选）　职业学校和企业在合作过程中不得损害学生、教师、企业员工等的合法权益；
直接禁止行为
-/
def check_47a37fefe171_29 : Rule := ⟨.direct, "职业学校和企业在合作过程中", "", "损害学生、教师、企业员工等的合法权益"⟩
theorem rule_47a37fefe171_29 (e : Evidence) :
    review check_47a37fefe171_29 e = .conflict ↔ conflictFacts check_47a37fefe171_29 e :=
  conflict_iff check_47a37fefe171_29 e
example : tests check_47a37fefe171_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
