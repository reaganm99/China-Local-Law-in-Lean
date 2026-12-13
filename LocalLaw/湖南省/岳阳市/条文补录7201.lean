import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第五条（节选）　保护区的保护和管理实行目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_6c24c17b7428_5 : Rule :=
  ⟨"保护区的保护和管理", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_6c24c17b7428_5 (e : Evidence) :
    review check_6c24c17b7428_5 e = .matched ↔ confirmed check_6c24c17b7428_5 e :=
  matched_iff check_6c24c17b7428_5 e
example : tests check_6c24c17b7428_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第五条（节选）　铁山水库饮用水水源地岳阳县、平江县人民政府建立铁山水库饮用水水源保护工作机制，
制度建设动作核对
-/
def check_827314f744c9_5 : Rule :=
  ⟨"铁山水库饮用水水源地岳阳县、平江县人民政府", .stated, "", .establish, none, "铁山水库饮用水水源保护工作机制"⟩
theorem rule_827314f744c9_5 (e : Evidence) :
    review check_827314f744c9_5 e = .matched ↔ confirmed check_827314f744c9_5 e :=
  matched_iff check_827314f744c9_5 e
example : tests check_827314f744c9_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
