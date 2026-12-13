import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第十一条（节选）　市人民政府科学技术主管部门建立健全科技创新激励机制，
制度建立和完善分项核对
-/
def check_e23b1d2ad508_11 : Rule :=
  ⟨"市人民政府科学技术主管部门", .stated, "", .establish, (some .strengthen), "科技创新激励机制"⟩
theorem rule_e23b1d2ad508_11 (e : Evidence) :
    review check_e23b1d2ad508_11 e = .matched ↔ confirmed check_e23b1d2ad508_11 e :=
  matched_iff check_e23b1d2ad508_11 e
example : tests check_e23b1d2ad508_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第十七条（节选）　海勃湾生态涵养区内应当实行取水、供水、节水、排水全链条管理，
制度运行与推行核对
-/
def check_c28a15f0abe8_17 : Rule :=
  ⟨"海勃湾生态涵养区内", .duty, "", .operate, none, "取水、供水、节水、排水全链条管理"⟩
theorem rule_c28a15f0abe8_17 (e : Evidence) :
    review check_c28a15f0abe8_17 e = .matched ↔ confirmed check_c28a15f0abe8_17 e :=
  matched_iff check_c28a15f0abe8_17 e
example : tests check_c28a15f0abe8_17 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第十八条（节选）　涉河建设项目审批实行分级管理。
制度运行与推行核对
-/
def check_913cf19ad073_18 : Rule :=
  ⟨"涉河建设项目审批", .stated, "", .operate, none, "分级管理"⟩
theorem rule_913cf19ad073_18 (e : Evidence) :
    review check_913cf19ad073_18 e = .matched ↔ confirmed check_913cf19ad073_18 e :=
  matched_iff check_913cf19ad073_18 e
example : tests check_913cf19ad073_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
