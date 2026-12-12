import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第十五条（节选）　单体建筑设计方案在形体、色调、体量、高度等方面应当符合城市设计要求。
符合要求核对
-/
def check_b6e1b55a61ba_15 : Rule := ⟨"单体建筑设计方案在形体、色调、体量、高度等方面", none, .matchRule, "城市设计要求",
    "城市设计要求", [], none⟩
theorem rule_b6e1b55a61ba_15 (e : Evidence) :
    review check_b6e1b55a61ba_15 e = .unmet ↔ gap check_b6e1b55a61ba_15 e :=
  gap_iff check_b6e1b55a61ba_15 e
example : tests check_b6e1b55a61ba_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第二十七条（节选）　项目规划设计方案或者建筑外观风貌改造方案，应当符合城市设计要求。
符合要求核对
-/
def check_b6e1b55a61ba_27 : Rule := ⟨"项目规划设计方案或者建筑外观风貌改造方案，", none, .matchRule, "城市设计要求",
    "城市设计要求", [], none⟩
theorem rule_b6e1b55a61ba_27 (e : Evidence) :
    review check_b6e1b55a61ba_27 e = .unmet ↔ gap check_b6e1b55a61ba_27 e :=
  gap_iff check_b6e1b55a61ba_27 e
example : tests check_b6e1b55a61ba_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第二条（节选）　在本市市区从事城市供热规划、建设、生产、经营、管理活动和非独立供热的用热单位、个人，应当遵守本条例。
遵守执行核对
-/
def check_46eb281add11_2 : Rule := ⟨"在本市市区从事城市供热规划、建设、生产、经营、管理活动和非独立供热的用热单位、个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_46eb281add11_2 (e : Evidence) :
    review check_46eb281add11_2 e = .unmet ↔ gap check_46eb281add11_2 e :=
  gap_iff check_46eb281add11_2 e
example : tests check_46eb281add11_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
