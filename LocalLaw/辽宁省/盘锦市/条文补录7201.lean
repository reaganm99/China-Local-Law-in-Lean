import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第十条（节选）　本市城乡容貌和环境卫生管理工作实行责任区制度。
制度运行与推行核对
-/
def check_7431e7d7edf4_10 : Rule :=
  ⟨"本市城乡容貌和环境卫生管理工作", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_7431e7d7edf4_10 (e : Evidence) :
    review check_7431e7d7edf4_10 e = .matched ↔ confirmed check_7431e7d7edf4_10 e :=
  matched_iff check_7431e7d7edf4_10 e
example : tests check_7431e7d7edf4_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第十三条（节选）　城镇绿化工程实行工程质量责任制。
制度运行与推行核对
-/
def check_31bcd5be220a_13 : Rule :=
  ⟨"城镇绿化工程", .stated, "", .operate, none, "工程质量责任制"⟩
theorem rule_31bcd5be220a_13 (e : Evidence) :
    review check_31bcd5be220a_13 e = .matched ↔ confirmed check_31bcd5be220a_13 e :=
  matched_iff check_31bcd5be220a_13 e
example : tests check_31bcd5be220a_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
