import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门制定与市场主体生产经营活动密切相关的行政规范性文件和具体政策措施，应当按照规定进行公平竞争审查，
行动与明示依据核对
-/
def check_8dd29563165c_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门制定与市场主体生产经营活动密切相关的行政规范性文件和具体政策措施，", .reference, "按照规定", "进行公平竞争审查"⟩
theorem rule_8dd29563165c_29 (e : Evidence) :
    review check_8dd29563165c_29 e = .met ↔ fulfilled check_8dd29563165c_29 e :=
  met_iff check_8dd29563165c_29 e
example : tests check_8dd29563165c_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第四条（节选）　机关、企事业单位、社会团体等应当充分运用广播、电视、报刊、网络等各类媒体加强对市容和环境卫生法律法规和相关知识的宣传，
办理程度核对
-/
def check_3a2a65458642_4 : Rule := ⟨"机关、企事业单位、社会团体等", .quality, "充分", "运用广播、电视、报刊、网络等各类媒体加强对市容和环境卫生法律法规和相关知识的宣传"⟩
theorem rule_3a2a65458642_4 (e : Evidence) :
    review check_3a2a65458642_4 e = .met ↔ fulfilled check_3a2a65458642_4 e :=
  met_iff check_3a2a65458642_4 e
example : tests check_3a2a65458642_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第十一条（节选）　城市新建区域的海绵城市建设，应当优先保护自然生态本底，
行动优先性核对
-/
def check_d9e259300634_11 : Rule := ⟨"城市新建区域的海绵城市建设，", .priority, "优先", "保护自然生态本底"⟩
theorem rule_d9e259300634_11 (e : Evidence) :
    review check_d9e259300634_11 e = .met ↔ fulfilled check_d9e259300634_11 e :=
  met_iff check_d9e259300634_11 e
example : tests check_d9e259300634_11 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第二十条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_d0bb90d4f38e_20 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_d0bb90d4f38e_20 (e : Evidence) :
    review check_d0bb90d4f38e_20 e = .met ↔ fulfilled check_d0bb90d4f38e_20 e :=
  met_iff check_d0bb90d4f38e_20 e
example : tests check_d0bb90d4f38e_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第二十三条（节选）　市、县（市、区）人民政府相关部门应当按照各自职责采取安全保障、交通疏散等措施，
行动与明示依据核对
-/
def check_6023f0a55c06_23 : Rule := ⟨"市、县（市、区）人民政府相关部门", .reference, "按照各自职责", "采取安全保障、交通疏散等措施"⟩
theorem rule_6023f0a55c06_23 (e : Evidence) :
    review check_6023f0a55c06_23 e = .met ↔ fulfilled check_6023f0a55c06_23 e :=
  met_iff check_6023f0a55c06_23 e
example : tests check_6023f0a55c06_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
