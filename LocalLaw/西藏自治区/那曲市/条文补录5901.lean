import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第二十条（节选）　市、县（区）、乡镇人民政府应当按照注重现实、尊重历史、平安和谐的原则，
多项原则分项复核
-/
def check_5972f075a288_20 : Rule :=
  ⟨"市、县（区）、乡镇人民政府应当", "按照", "注重现实", "尊重历史", ["平安和谐"]⟩
theorem rule_5972f075a288_20 (e : Evidence) :
    review check_5972f075a288_20 e = .met ↔ confirmed check_5972f075a288_20 e :=
  met_iff check_5972f075a288_20 e
example : tests check_5972f075a288_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
