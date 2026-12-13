import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文节选
第八条（节选）　本市实行市容和环境卫生责任区管理制度。
制度运行与推行核对
-/
def check_7ad360d7d3af_8 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容和环境卫生责任区管理制度"⟩
theorem rule_7ad360d7d3af_8 (e : Evidence) :
    review check_7ad360d7d3af_8 e = .matched ↔ confirmed check_7ad360d7d3af_8 e :=
  matched_iff check_7ad360d7d3af_8 e
example : tests check_7ad360d7d3af_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第五条（节选）　市人民政府建立惠州西湖风景名胜区保护管理工作协调机制，
制度建设动作核对
-/
def check_ac2da1bd71ad_5 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "惠州西湖风景名胜区保护管理工作协调机制"⟩
theorem rule_ac2da1bd71ad_5 (e : Evidence) :
    review check_ac2da1bd71ad_5 e = .matched ↔ confirmed check_ac2da1bd71ad_5 e :=
  matched_iff check_ac2da1bd71ad_5 e
example : tests check_ac2da1bd71ad_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第六条（节选）　惠州西湖风景名胜区内湖泊实行湖长制管理，
制度运行与推行核对
-/
def check_ac2da1bd71ad_6 : Rule :=
  ⟨"惠州西湖风景名胜区内湖泊", .stated, "", .operate, none, "湖长制管理"⟩
theorem rule_ac2da1bd71ad_6 (e : Evidence) :
    review check_ac2da1bd71ad_6 e = .matched ↔ confirmed check_ac2da1bd71ad_6 e :=
  matched_iff check_ac2da1bd71ad_6 e
example : tests check_ac2da1bd71ad_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
