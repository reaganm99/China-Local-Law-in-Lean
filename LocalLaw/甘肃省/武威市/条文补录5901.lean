import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第三条（节选）　本市文明行为促进工作应当弘扬新时代武威精神，坚持以人为本、统筹推进、奖惩并举、重在养成的原则，
多项原则分项复核
-/
def check_1b3c8297760d_3 : Rule :=
  ⟨"本市文明行为促进工作应当弘扬新时代武威精神，", "坚持", "以人为本", "统筹推进", ["奖惩并举", "重在养成"]⟩
theorem rule_1b3c8297760d_3 (e : Evidence) :
    review check_1b3c8297760d_3 e = .met ↔ confirmed check_1b3c8297760d_3 e :=
  met_iff check_1b3c8297760d_3 e
example : tests check_1b3c8297760d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第三条（节选）　节约用水工作遵循节水优先、统筹规划、总量控制、定额管理、合理配置、高效利用的原则。
多项原则分项复核
-/
def check_4e54edfe860c_3 : Rule :=
  ⟨"节约用水工作", "遵循", "节水优先", "统筹规划", ["总量控制", "定额管理", "合理配置", "高效利用"]⟩
theorem rule_4e54edfe860c_3 (e : Evidence) :
    review check_4e54edfe860c_3 e = .met ↔ confirmed check_4e54edfe860c_3 e :=
  met_iff check_4e54edfe860c_3 e
example : tests check_4e54edfe860c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第三条（节选）　防沙治沙工作应当遵循生态规律，依靠科技进步，贯彻生态优先、绿色发展理念，坚持预防为主、防治结合、合理利用、统一规划、因地制宜、因害设防、分类施策的原则。
多项原则分项复核
-/
def check_39c0eee88c4c_3 : Rule :=
  ⟨"防沙治沙工作应当遵循生态规律，依靠科技进步，贯彻生态优先、绿色发展理念，", "坚持", "预防为主", "防治结合", ["合理利用", "统一规划", "因地制宜", "因害设防", "分类施策"]⟩
theorem rule_39c0eee88c4c_3 (e : Evidence) :
    review check_39c0eee88c4c_3 e = .met ↔ confirmed check_39c0eee88c4c_3 e :=
  met_iff check_39c0eee88c4c_3 e
example : tests check_39c0eee88c4c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
