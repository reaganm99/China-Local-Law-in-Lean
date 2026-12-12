import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第二十三条（节选）　鼓励具备条件的中、高等职业技术院校开设安化黑茶制作技艺等专业课程，采用职业教育与拜师学艺相结合等方法，培养安化黑茶技艺人才。
政策表述与资格
-/
def check_7b9782f5cf34_23 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "中、高等职业技术院校开设安化黑茶制作技艺等专业课程，采用职业教育与拜师学艺相结合等方法，培养安化黑茶技艺人才"⟩
theorem rule_7b9782f5cf34_23 (e : Evidence) (cs : List Claim) :
    review check_7b9782f5cf34_23 e cs = .matchesText ↔ applies check_7b9782f5cf34_23 e cs :=
  matches_iff check_7b9782f5cf34_23 e cs
example : tests check_7b9782f5cf34_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第十二条（节选）　鼓励单位和个人减少使用或者按照规定不使用一次性用品，优先购买、使用综合利用产品和可重复使用产品。
政策表述与事项
-/
def check_6b431ce82e03_12 : Rule := ⟨"", [.encourage], .none, "单位和个人减少使用或者按照规定不使用一次性用品，优先购买、使用综合利用产品和可重复使用产品"⟩
theorem rule_6b431ce82e03_12 (e : Evidence) (cs : List Claim) :
    review check_6b431ce82e03_12 e cs = .matchesText ↔ applies check_6b431ce82e03_12 e cs :=
  matches_iff check_6b431ce82e03_12 e cs
example : tests check_6b431ce82e03_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第二十三条（节选）　鼓励再生资源回收经营者在居住区、商场、超市、便利店设置便民回收网点，开展定点回收和预约上门回收等服务。
政策表述与事项
-/
def check_6b431ce82e03_23 : Rule := ⟨"", [.encourage], .none, "再生资源回收经营者在居住区、商场、超市、便利店设置便民回收网点，开展定点回收和预约上门回收等服务"⟩
theorem rule_6b431ce82e03_23 (e : Evidence) (cs : List Claim) :
    review check_6b431ce82e03_23 e cs = .matchesText ↔ applies check_6b431ce82e03_23 e cs :=
  matches_iff check_6b431ce82e03_23 e cs
example : tests check_6b431ce82e03_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
