import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第十六条（节选）　博斯腾湖周边区域应当实行居民阶梯水价制度，
制度运行与推行核对
-/
def check_a6f8fc744702_16 : Rule :=
  ⟨"博斯腾湖周边区域", .duty, "", .operate, none, "居民阶梯水价制度"⟩
theorem rule_a6f8fc744702_16 (e : Evidence) :
    review check_a6f8fc744702_16 e = .matched ↔ confirmed check_a6f8fc744702_16 e :=
  matched_iff check_a6f8fc744702_16 e
example : tests check_a6f8fc744702_16 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

end LocalLaw.Supplement
