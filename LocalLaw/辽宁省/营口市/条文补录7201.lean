import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第四十二条（节选）　市、县（市）区人民政府建立高效便捷的纠纷解决机制，
制度建设动作核对
-/
def check_cb17a89e187d_42 : Rule :=
  ⟨"市、县（市）区人民政府", .stated, "", .establish, none, "高效便捷的纠纷解决机制"⟩
theorem rule_cb17a89e187d_42 (e : Evidence) :
    review check_cb17a89e187d_42 e = .matched ↔ confirmed check_cb17a89e187d_42 e :=
  matched_iff check_cb17a89e187d_42 e
example : tests check_cb17a89e187d_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第十三条（节选）　市人民政府建立各县（市）区间河流水污染防治联动机制，
制度建设动作核对
-/
def check_9fe317f3f6e9_13 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "各县（市）区间河流水污染防治联动机制"⟩
theorem rule_9fe317f3f6e9_13 (e : Evidence) :
    review check_9fe317f3f6e9_13 e = .matched ↔ confirmed check_9fe317f3f6e9_13 e :=
  matched_iff check_9fe317f3f6e9_13 e
example : tests check_9fe317f3f6e9_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第四十条（节选）　市人民政府建立相关县区跨界河流生态补偿机制，
制度建设动作核对
-/
def check_9fe317f3f6e9_40 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "相关县区跨界河流生态补偿机制"⟩
theorem rule_9fe317f3f6e9_40 (e : Evidence) :
    review check_9fe317f3f6e9_40 e = .matched ↔ confirmed check_9fe317f3f6e9_40 e :=
  matched_iff check_9fe317f3f6e9_40 e
example : tests check_9fe317f3f6e9_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第十二条（节选）　饮用水水源一级保护区实行封闭管理。
制度运行与推行核对
-/
def check_eb769f1df913_12 : Rule :=
  ⟨"饮用水水源一级保护区", .stated, "", .operate, none, "封闭管理"⟩
theorem rule_eb769f1df913_12 (e : Evidence) :
    review check_eb769f1df913_12 e = .matched ↔ confirmed check_eb769f1df913_12 e :=
  matched_iff check_eb769f1df913_12 e
example : tests check_eb769f1df913_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
