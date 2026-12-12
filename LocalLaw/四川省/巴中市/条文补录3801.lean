import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第三条（节选）　污水处理应当遵循统筹规划、配套建设、保障安全、建管并重、综合利用的原则。
原则适用核对
-/
def check_fde7b61664bb_3 : Rule := ⟨"污水处理", none, .principle, "统筹规划、配套建设、保障安全、建管并重、综合利用的原则",
    "统筹规划、配套建设、保障安全、建管并重、综合利用的原则", [], none⟩
theorem rule_fde7b61664bb_3 (e : Evidence) :
    review check_fde7b61664bb_3 e = .unmet ↔ gap check_fde7b61664bb_3 e :=
  gap_iff check_fde7b61664bb_3 e
example : tests check_fde7b61664bb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第二条（节选）　本市城市建成区内的车辆所有人、管理人、驾驶人、行人、乘车人，以及与城市交通基础设施建设、交通秩序综合治理等活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_489506208185_2 : Rule := ⟨"本市城市建成区内的车辆所有人、管理人、驾驶人、行人、乘车人，以及与城市交通基础设施建设、交通秩序综合治理等活动有关的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_489506208185_2 (e : Evidence) :
    review check_489506208185_2 e = .unmet ↔ gap check_489506208185_2 e :=
  gap_iff check_489506208185_2 e
example : tests check_489506208185_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第四条（节选）　城市饮用水水源保护应当遵循预防为主、综合治理、公众参与、损害担责、确保安全的原则。
原则适用核对
-/
def check_c5f5dd99b720_4 : Rule := ⟨"城市饮用水水源保护", none, .principle, "预防为主、综合治理、公众参与、损害担责、确保安全的原则",
    "预防为主、综合治理、公众参与、损害担责、确保安全的原则", [], none⟩
theorem rule_c5f5dd99b720_4 (e : Evidence) :
    review check_c5f5dd99b720_4 e = .unmet ↔ gap check_c5f5dd99b720_4 e :=
  gap_iff check_c5f5dd99b720_4 e
example : tests check_c5f5dd99b720_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第九条（节选）　负有扬尘污染防治监督管理职责的部门，应当根据各自监督管理职责分别制定建设工程施工、物料堆放与运输、园林绿化与养护、道路养护与保洁、装饰装修、矿产资源开采与加工、预拌混凝土（砂浆）生产、工业生产等扬尘污染防治操作细则。
办理依据核对
-/
def check_8e7a61b3b04c_9 : Rule := ⟨"负有扬尘污染防治监督管理职责的部门，", none, .basedOn, "各自监督管理职责",
    "各自监督管理职责", [], some "分别制定建设工程施工、物料堆放与运输、园林绿化与养护、道路养护与保洁、装饰装修、矿产资源开采与加工、预拌混凝土（砂浆）生产、工业生产等扬尘污染防治操作细则"⟩
theorem rule_8e7a61b3b04c_9 (e : Evidence) :
    review check_8e7a61b3b04c_9 e = .unmet ↔ gap check_8e7a61b3b04c_9 e :=
  gap_iff check_8e7a61b3b04c_9 e
example : tests check_8e7a61b3b04c_9 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
