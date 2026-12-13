import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第十八条（节选）　餐厨废弃物的交付实行联单管理。
制度运行与推行核对
-/
def check_124fd57301a6_18 : Rule :=
  ⟨"餐厨废弃物的交付", .stated, "", .operate, none, "联单管理"⟩
theorem rule_124fd57301a6_18 (e : Evidence) :
    review check_124fd57301a6_18 e = .matched ↔ confirmed check_124fd57301a6_18 e :=
  matched_iff check_124fd57301a6_18 e
example : tests check_124fd57301a6_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第十三条（节选）　镜泊湖水环境保护实行水质达标责任制，
制度运行与推行核对
-/
def check_7621443fc67e_13 : Rule :=
  ⟨"镜泊湖水环境保护", .stated, "", .operate, none, "水质达标责任制"⟩
theorem rule_7621443fc67e_13 (e : Evidence) :
    review check_7621443fc67e_13 e = .matched ↔ confirmed check_7621443fc67e_13 e :=
  matched_iff check_7621443fc67e_13 e
example : tests check_7621443fc67e_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
