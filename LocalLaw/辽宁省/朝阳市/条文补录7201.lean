import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文节选
第二条（节选）　本市城区、市人民政府确定的其他实行城市化管理的区域的户外广告和招牌设置及其监督管理，
制度运行与推行核对
-/
def check_7f7d1a29a307_2 : Rule :=
  ⟨"本市城区、市人民政府确定的其他", .stated, "", .operate, none, "城市化管理的区域的户外广告和招牌设置及其监督管理"⟩
theorem rule_7f7d1a29a307_2 (e : Evidence) :
    review check_7f7d1a29a307_2 e = .matched ↔ confirmed check_7f7d1a29a307_2 e :=
  matched_iff check_7f7d1a29a307_2 e
example : tests check_7f7d1a29a307_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
