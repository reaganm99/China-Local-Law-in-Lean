import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第二十八条（节选）　市人民政府建立水库水源联席会议制度。
制度建设动作核对
-/
def check_c728bf1fa98c_28 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "水库水源联席会议制度"⟩
theorem rule_c728bf1fa98c_28 (e : Evidence) :
    review check_c728bf1fa98c_28 e = .matched ↔ confirmed check_c728bf1fa98c_28 e :=
  matched_iff check_c728bf1fa98c_28 e
example : tests check_c728bf1fa98c_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
