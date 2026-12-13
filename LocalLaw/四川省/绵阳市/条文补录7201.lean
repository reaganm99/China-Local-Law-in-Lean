import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第二十二条（节选）　历史文化遗址的保护实行保护责任人制度。
制度运行与推行核对
-/
def check_c2bddb678f07_22 : Rule :=
  ⟨"历史文化遗址的保护", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_c2bddb678f07_22 (e : Evidence) :
    review check_c2bddb678f07_22 e = .matched ↔ confirmed check_c2bddb678f07_22 e :=
  matched_iff check_c2bddb678f07_22 e
example : tests check_c2bddb678f07_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第六条（节选）　市人民政府生态环境主管部门对本行政区域内的水污染防治工作实施统一监督管理。
制度运行与推行核对
-/
def check_958467b713fd_6 : Rule :=
  ⟨"市人民政府生态环境主管部门对本行政区域内的水污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_958467b713fd_6 (e : Evidence) :
    review check_958467b713fd_6 e = .matched ↔ confirmed check_958467b713fd_6 e :=
  matched_iff check_958467b713fd_6 e
example : tests check_958467b713fd_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
