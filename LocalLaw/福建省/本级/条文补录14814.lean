import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第六条（节选）　工会通过建立联系广泛、服务职工的工作体系，
制度建设动作核对
-/
def check_e6a3cf3b0c02_6 : Rule :=
  ⟨"工会通过", .stated, "", .establish, none, "联系广泛、服务职工的工作体系"⟩
theorem rule_e6a3cf3b0c02_6 (e : Evidence) :
    review check_e6a3cf3b0c02_6 e = .matched ↔ confirmed check_e6a3cf3b0c02_6 e :=
  matched_iff check_e6a3cf3b0c02_6 e
example : tests check_e6a3cf3b0c02_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第十一条（节选）　扫除文盲实行验收制度。
制度运行与推行核对
-/
def check_7db38cd1d778_11 : Rule :=
  ⟨"扫除文盲", .stated, "", .operate, none, "验收制度"⟩
theorem rule_7db38cd1d778_11 (e : Evidence) :
    review check_7db38cd1d778_11 e = .matched ↔ confirmed check_7db38cd1d778_11 e :=
  matched_iff check_7db38cd1d778_11 e
example : tests check_7db38cd1d778_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二十二条（节选）　林木采伐实行采伐限额管理，
制度运行与推行核对
-/
def check_16e65e9f344c_22 : Rule :=
  ⟨"林木采伐", .stated, "", .operate, none, "采伐限额管理"⟩
theorem rule_16e65e9f344c_22 (e : Evidence) :
    review check_16e65e9f344c_22 e = .matched ↔ confirmed check_16e65e9f344c_22 e :=
  matched_iff check_16e65e9f344c_22 e
example : tests check_16e65e9f344c_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
