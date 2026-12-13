import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第八条（节选）　依据《保护世界文化和自然遗产公约》《实施世界遗产公约操作指南》等相关规定，采取分类保护措施，
明列依据与办理记录核对
-/
def check_97f6520b1cbd_8 : Rule :=
  ⟨"", .record, .rule, "依据《保护世界文化和自然遗产公约》《实施世界遗产公约操作指南》等相关规定", "采取分类保护措施"⟩
theorem rule_97f6520b1cbd_8 (e : Evidence) :
    review check_97f6520b1cbd_8 e = .matched ↔ confirmed check_97f6520b1cbd_8 e :=
  matched_iff check_97f6520b1cbd_8 e
example : tests check_97f6520b1cbd_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第十条（节选）　按照国家相关规定向社会公开生态环境质量状况等信息。
明列依据与办理记录核对
-/
def check_97f6520b1cbd_10 : Rule :=
  ⟨"", .record, .rule, "按照国家相关规定", "向社会公开生态环境质量状况等信息"⟩
theorem rule_97f6520b1cbd_10 (e : Evidence) :
    review check_97f6520b1cbd_10 e = .matched ↔ confirmed check_97f6520b1cbd_10 e :=
  matched_iff check_97f6520b1cbd_10 e
example : tests check_97f6520b1cbd_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第八条（节选）　依据《保护世界文化和自然遗产公约》《实施世界遗产公约操作指南》等相关规定，采取分类保护措施，
明列依据与办理记录核对
-/
def check_6ddf28d3f5e0_8 : Rule :=
  ⟨"", .record, .rule, "依据《保护世界文化和自然遗产公约》《实施世界遗产公约操作指南》等相关规定", "采取分类保护措施"⟩
theorem rule_6ddf28d3f5e0_8 (e : Evidence) :
    review check_6ddf28d3f5e0_8 e = .matched ↔ confirmed check_6ddf28d3f5e0_8 e :=
  matched_iff check_6ddf28d3f5e0_8 e
example : tests check_6ddf28d3f5e0_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第十条（节选）　按照国家相关规定向社会公开生态环境质量状况等信息。
明列依据与办理记录核对
-/
def check_6ddf28d3f5e0_10 : Rule :=
  ⟨"", .record, .rule, "按照国家相关规定", "向社会公开生态环境质量状况等信息"⟩
theorem rule_6ddf28d3f5e0_10 (e : Evidence) :
    review check_6ddf28d3f5e0_10 e = .matched ↔ confirmed check_6ddf28d3f5e0_10 e :=
  matched_iff check_6ddf28d3f5e0_10 e
example : tests check_6ddf28d3f5e0_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第十九条（节选）　饮用水水源的保护严格按照《乐山市集中式饮用水水源保护管理条例》等有关规定执行。
明列依据与办理记录核对
-/
def check_6ddf28d3f5e0_19 : Rule :=
  ⟨"饮用水水源的保护严格", .record, .rule, "按照《乐山市集中式饮用水水源保护管理条例》等有关规定", "执行"⟩
theorem rule_6ddf28d3f5e0_19 (e : Evidence) :
    review check_6ddf28d3f5e0_19 e = .matched ↔ confirmed check_6ddf28d3f5e0_19 e :=
  matched_iff check_6ddf28d3f5e0_19 e
example : tests check_6ddf28d3f5e0_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第二十五条（节选）　按照生态环境保护法律、法规和国家相关规定，采取有效措施保护和改善峨眉山保护范围内以及外围保护地带环境，
明列依据与办理记录核对
-/
def check_6ddf28d3f5e0_25 : Rule :=
  ⟨"", .record, .rule, "按照生态环境保护法律、法规和国家相关规定", "采取有效措施保护和改善峨眉山保护范围内以及外围保护地带环境"⟩
theorem rule_6ddf28d3f5e0_25 (e : Evidence) :
    review check_6ddf28d3f5e0_25 e = .matched ↔ confirmed check_6ddf28d3f5e0_25 e :=
  matched_iff check_6ddf28d3f5e0_25 e
example : tests check_6ddf28d3f5e0_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
