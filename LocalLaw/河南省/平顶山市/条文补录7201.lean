import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第六条（节选）　生态环境主管部门对建设工地扬尘污染防治工作实施统一监督管理。
制度运行与推行核对
-/
def check_a44181cdb2bd_6 : Rule :=
  ⟨"生态环境主管部门对建设工地扬尘污染防治工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_a44181cdb2bd_6 (e : Evidence) :
    review check_a44181cdb2bd_6 e = .matched ↔ confirmed check_a44181cdb2bd_6 e :=
  matched_iff check_a44181cdb2bd_6 e
example : tests check_a44181cdb2bd_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第十五条（节选）　城镇居民生活用水实行阶梯水价制度，
制度运行与推行核对
-/
def check_e66fd5f03f7b_15 : Rule :=
  ⟨"城镇居民生活用水", .stated, "", .operate, none, "阶梯水价制度"⟩
theorem rule_e66fd5f03f7b_15 (e : Evidence) :
    review check_e66fd5f03f7b_15 e = .matched ↔ confirmed check_e66fd5f03f7b_15 e :=
  matched_iff check_e66fd5f03f7b_15 e
example : tests check_e66fd5f03f7b_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
