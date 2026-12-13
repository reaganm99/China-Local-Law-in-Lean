import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第二十八条（节选）　乡村范围内的单位、企业、商铺、家庭实行环境卫生管理责任制，
制度运行与推行核对
-/
def check_d069bc92b48a_28 : Rule :=
  ⟨"乡村范围内的单位、企业、商铺、家庭", .stated, "", .operate, none, "环境卫生管理责任制"⟩
theorem rule_d069bc92b48a_28 (e : Evidence) :
    review check_d069bc92b48a_28 e = .matched ↔ confirmed check_d069bc92b48a_28 e :=
  matched_iff check_d069bc92b48a_28 e
example : tests check_d069bc92b48a_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《伊犁哈萨克自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b
原文节选
第十七条（节选）　县级以上人民政府应当建立健全饮用水水源安全评估制度，
制度建立和完善分项核对
-/
def check_89277aa35227_17 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, (some .strengthen), "饮用水水源安全评估制度"⟩
theorem rule_89277aa35227_17 (e : Evidence) :
    review check_89277aa35227_17 e = .matched ↔ confirmed check_89277aa35227_17 e :=
  matched_iff check_89277aa35227_17 e
example : tests check_89277aa35227_17 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第十五条（节选）　河谷内河流实行跨界交接断面水质责任制，
制度运行与推行核对
-/
def check_b9019dab9155_15 : Rule :=
  ⟨"河谷内河流", .stated, "", .operate, none, "跨界交接断面水质责任制"⟩
theorem rule_b9019dab9155_15 (e : Evidence) :
    review check_b9019dab9155_15 e = .matched ↔ confirmed check_b9019dab9155_15 e :=
  matched_iff check_b9019dab9155_15 e
example : tests check_b9019dab9155_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
