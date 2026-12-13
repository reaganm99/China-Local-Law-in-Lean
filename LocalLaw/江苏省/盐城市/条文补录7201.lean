import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第十一条（节选）　本市实行分区域养犬管理制度，
制度运行与推行核对
-/
def check_4fa7f10b09c5_11 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "分区域养犬管理制度"⟩
theorem rule_4fa7f10b09c5_11 (e : Evidence) :
    review check_4fa7f10b09c5_11 e = .matched ↔ confirmed check_4fa7f10b09c5_11 e :=
  matched_iff check_4fa7f10b09c5_11 e
example : tests check_4fa7f10b09c5_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第四十五条（节选）　市人民政府建立城乡规划督察制度，
制度建设动作核对
-/
def check_28c886dec12c_45 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "城乡规划督察制度"⟩
theorem rule_28c886dec12c_45 (e : Evidence) :
    review check_28c886dec12c_45 e = .matched ↔ confirmed check_28c886dec12c_45 e :=
  matched_iff check_28c886dec12c_45 e
example : tests check_28c886dec12c_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第七条（节选）　市人民政府建立海洋经济发展专家咨询机制，
制度建设动作核对
-/
def check_a50627bafb6b_7 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "海洋经济发展专家咨询机制"⟩
theorem rule_a50627bafb6b_7 (e : Evidence) :
    review check_a50627bafb6b_7 e = .matched ↔ confirmed check_a50627bafb6b_7 e :=
  matched_iff check_a50627bafb6b_7 e
example : tests check_a50627bafb6b_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
