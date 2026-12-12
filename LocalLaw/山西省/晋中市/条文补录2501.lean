import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第二十一条（节选）　中小学校、幼儿园的建设应当严格执行建筑质量安全法律法规、建设标准和建筑设计规范。
办理程度核对
-/
def check_0515e26b9ec8_21 : Rule := ⟨"中小学校、幼儿园的建设", .quality, "严格", "执行建筑质量安全法律法规、建设标准和建筑设计规范"⟩
theorem rule_0515e26b9ec8_21 (e : Evidence) :
    review check_0515e26b9ec8_21 e = .met ↔ fulfilled check_0515e26b9ec8_21 e :=
  met_iff check_0515e26b9ec8_21 e
example : tests check_0515e26b9ec8_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第三十四条（节选）　出售的犬只应当按照规定进行免疫。
行动与明示依据核对
-/
def check_f11c667e11e8_34 : Rule := ⟨"出售的犬只", .reference, "按照规定", "进行免疫"⟩
theorem rule_f11c667e11e8_34 (e : Evidence) :
    review check_f11c667e11e8_34 e = .met ↔ fulfilled check_f11c667e11e8_34 e :=
  met_iff check_f11c667e11e8_34 e
example : tests check_f11c667e11e8_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第二十五条（节选）　具备热计量收费条件的建筑，供热企业应当逐步实行基本热价和计量热价相结合的两部制热价。
办理程度核对
-/
def check_68e3f826fcbd_25 : Rule := ⟨"具备热计量收费条件的建筑，供热企业", .quality, "逐步", "实行基本热价和计量热价相结合的两部制热价"⟩
theorem rule_68e3f826fcbd_25 (e : Evidence) :
    review check_68e3f826fcbd_25 e = .met ↔ fulfilled check_68e3f826fcbd_25 e :=
  met_iff check_68e3f826fcbd_25 e
example : tests check_68e3f826fcbd_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第二十二条（节选）　排岩应当优先采取外围排岩、及时绿化的作业方式，
行动优先性核对
-/
def check_8ae9c336785c_22 : Rule := ⟨"排岩", .priority, "优先", "采取外围排岩、及时绿化的作业方式"⟩
theorem rule_8ae9c336785c_22 (e : Evidence) :
    review check_8ae9c336785c_22 e = .met ↔ fulfilled check_8ae9c336785c_22 e :=
  met_iff check_8ae9c336785c_22 e
example : tests check_8ae9c336785c_22 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第十四条（节选）　市、县（市、区）人民政府住房和城乡建设、城市管理、交通运输、水行政等主管部门应当按照各自职责将海绵城市建设纳入工程质量监督范围，
行动与明示依据核对
-/
def check_f015a54d8ddb_14 : Rule := ⟨"市、县（市、区）人民政府住房和城乡建设、城市管理、交通运输、水行政等主管部门", .reference, "按照各自职责", "将海绵城市建设纳入工程质量监督范围"⟩
theorem rule_f015a54d8ddb_14 (e : Evidence) :
    review check_f015a54d8ddb_14 e = .met ↔ fulfilled check_f015a54d8ddb_14 e :=
  met_iff check_f015a54d8ddb_14 e
example : tests check_f015a54d8ddb_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第五条（节选）　煤炭及其制品生产、加工、储运、购销、使用单位和个人应当依法履行燃煤污染防治义务，
行动合法性核对
-/
def check_dd849316cd96_5 : Rule := ⟨"煤炭及其制品生产、加工、储运、购销、使用单位和个人", .lawful, "依法", "履行燃煤污染防治义务"⟩
theorem rule_dd849316cd96_5 (e : Evidence) :
    review check_dd849316cd96_5 e = .met ↔ fulfilled check_dd849316cd96_5 e :=
  met_iff check_dd849316cd96_5 e
example : tests check_dd849316cd96_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
