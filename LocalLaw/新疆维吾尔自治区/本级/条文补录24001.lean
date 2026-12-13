import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第六十七条（节选）　（一）办案机关，是指办理诉讼案件的侦查机关、审查起诉机关和审判机关；
地方文件明列术语与完整释义
-/
def check_4a59f2d6ac94_67 : Rule :=
  ⟨"办案机关", "办理诉讼案件的侦查机关、审查起诉机关和审判机关"⟩
theorem rule_4a59f2d6ac94_67 (e : Review) :
    assess check_4a59f2d6ac94_67 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4a59f2d6ac94_67.term = .yes ∧
      ((e.description check_4a59f2d6ac94_67.meaning = .yes ∧ e.usage check_4a59f2d6ac94_67.term = .no) ∨
       (e.description check_4a59f2d6ac94_67.meaning = .no ∧ e.usage check_4a59f2d6ac94_67.term = .yes)) :=
  conflict_iff check_4a59f2d6ac94_67 e
example : tests check_4a59f2d6ac94_67 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第二条（节选）　本办法所称家庭暴力，是指家庭成员之间以殴打、捆绑、残害、限制人身自由，经常性谩骂、恐吓、威胁、侮辱、诽谤、宣扬隐私、跟踪、骚扰，以及通过实施极端化行为排斥、干预家庭成员正常生产、生活等方式实施的身体、精神等侵害行为。
地方文件明列术语与完整释义
-/
def check_52977c5b15ff_2 : Rule :=
  ⟨"家庭暴力", "家庭成员之间以殴打、捆绑、残害、限制人身自由，经常性谩骂、恐吓、威胁、侮辱、诽谤、宣扬隐私、跟踪、骚扰，以及通过实施极端化行为排斥、干预家庭成员正常生产、生活等方式实施的身体、精神等侵害行为"⟩
theorem rule_52977c5b15ff_2 (e : Review) :
    assess check_52977c5b15ff_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_52977c5b15ff_2.term = .yes ∧
      ((e.description check_52977c5b15ff_2.meaning = .yes ∧ e.usage check_52977c5b15ff_2.term = .no) ∨
       (e.description check_52977c5b15ff_2.meaning = .no ∧ e.usage check_52977c5b15ff_2.term = .yes)) :=
  conflict_iff check_52977c5b15ff_2 e
example : tests check_52977c5b15ff_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
