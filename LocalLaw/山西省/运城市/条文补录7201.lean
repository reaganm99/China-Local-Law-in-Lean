import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第八条（节选）　各类门店和经营场所实行包卫生、包绿化、包秩序责任制。
制度运行与推行核对
-/
def check_d49ce57f65e5_8 : Rule :=
  ⟨"各类门店和经营场所", .stated, "", .operate, none, "包卫生、包绿化、包秩序责任制"⟩
theorem rule_d49ce57f65e5_8 (e : Evidence) :
    review check_d49ce57f65e5_8 e = .matched ↔ confirmed check_d49ce57f65e5_8 e :=
  matched_iff check_d49ce57f65e5_8 e
example : tests check_d49ce57f65e5_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第五条（节选）　市人民政府生态环境主管部门对本行政区域内的大气污染防治工作实施统一监督管理，
制度运行与推行核对
-/
def check_d04c33921bfa_5 : Rule :=
  ⟨"市人民政府生态环境主管部门对本行政区域内的大气污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_d04c33921bfa_5 (e : Evidence) :
    review check_d04c33921bfa_5 e = .matched ↔ confirmed check_d04c33921bfa_5 e :=
  matched_iff check_d04c33921bfa_5 e
example : tests check_d04c33921bfa_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
