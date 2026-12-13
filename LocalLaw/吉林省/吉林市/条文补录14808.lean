import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第十五条（节选）　工业固定资产投资项目节能管理实行节能评估、审查制度。
制度运行与推行核对
-/
def check_0939d49d0a2d_15 : Rule :=
  ⟨"工业固定资产投资项目节能管理", .stated, "", .operate, none, "节能评估、审查制度"⟩
theorem rule_0939d49d0a2d_15 (e : Evidence) :
    review check_0939d49d0a2d_15 e = .matched ↔ confirmed check_0939d49d0a2d_15 e :=
  matched_iff check_0939d49d0a2d_15 e
example : tests check_0939d49d0a2d_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林市工业节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb
原文节选
第二十二条（节选）　高耗能产品、设备实行许可证制度。
制度运行与推行核对
-/
def check_0939d49d0a2d_22 : Rule :=
  ⟨"高耗能产品、设备", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_0939d49d0a2d_22 (e : Evidence) :
    review check_0939d49d0a2d_22 e = .matched ↔ confirmed check_0939d49d0a2d_22 e :=
  matched_iff check_0939d49d0a2d_22 e
example : tests check_0939d49d0a2d_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
