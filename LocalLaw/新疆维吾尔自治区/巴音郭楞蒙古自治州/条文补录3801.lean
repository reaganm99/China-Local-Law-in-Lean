import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第三条（节选）　在保护区内建设、管理和从事与保护区有关活动的一切单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_587681fe5ce2_3 : Rule := ⟨"在保护区内建设、管理和从事与保护区有关活动的一切单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_587681fe5ce2_3 (e : Evidence) :
    review check_587681fe5ce2_3 e = .unmet ↔ gap check_587681fe5ce2_3 e :=
  gap_iff check_587681fe5ce2_3 e
example : tests check_587681fe5ce2_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第十条（节选）　自治州环保、国土资源、畜牧、水利等有关部门及保护区所在地的县、乡人民政府应当依照各自职责负责做好保护区的有关工作。
依规办理核对
-/
def check_587681fe5ce2_10 : Rule := ⟨"自治州环保、国土资源、畜牧、水利等有关部门及保护区所在地的县、乡人民政府", none, .applyRule, "各自职责",
    "各自职责", [], some "负责做好保护区的有关工作"⟩
theorem rule_587681fe5ce2_10 (e : Evidence) :
    review check_587681fe5ce2_10 e = .unmet ↔ gap check_587681fe5ce2_10 e :=
  gap_iff check_587681fe5ce2_10 e
example : tests check_587681fe5ce2_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
