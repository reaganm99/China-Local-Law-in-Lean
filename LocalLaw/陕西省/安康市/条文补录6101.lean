import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第十条（节选）　保护资金的来源包括：（一）上级财政专项补助资金；（二）本级政府财政预算安排资金；
列举前两项归类核对
-/
def check_32044757cabb_10 : Rule :=
  ⟨"保护资金的来源包括", .member, "上级财政专项补助资金", "本级政府财政预算安排资金"⟩
theorem rule_32044757cabb_10 (e : Evidence) (i : Position) :
    review check_32044757cabb_10 e i = .listed ↔
    e.applies check_32044757cabb_10 i (words check_32044757cabb_10 i) = .yes ∧
    e.fact check_32044757cabb_10 i (words check_32044757cabb_10 i) = .yes :=
  positive_iff check_32044757cabb_10 e i
example : tests check_32044757cabb_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第三条（节选）　居家养老服务主要包括以下内容：（一）生活照料、餐饮配送、保洁、助浴、辅助出行等日常生活服务；（二）健康体检、康复护理、安宁疗护等健康护理服务；
列举前两项归类核对
-/
def check_7b9186209e1a_3 : Rule :=
  ⟨"居家养老服务主要包括以下内容", .member, "生活照料、餐饮配送、保洁、助浴、辅助出行等日常生活服务", "健康体检、康复护理、安宁疗护等健康护理服务"⟩
theorem rule_7b9186209e1a_3 (e : Evidence) (i : Position) :
    review check_7b9186209e1a_3 e i = .listed ↔
    e.applies check_7b9186209e1a_3 i (words check_7b9186209e1a_3 i) = .yes ∧
    e.fact check_7b9186209e1a_3 i (words check_7b9186209e1a_3 i) = .yes :=
  positive_iff check_7b9186209e1a_3 e i
example : tests check_7b9186209e1a_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第三条（节选）　主要包括：（一）重要机构、会议、事件、战役、工程的旧址或者遗址；（二）重要人物和具有重要影响的英雄烈士的故居、旧居、活动地、墓地和遗物；
列举前两项归类核对
-/
def check_279066df337a_3 : Rule :=
  ⟨"主要包括", .member, "重要机构、会议、事件、战役、工程的旧址或者遗址", "重要人物和具有重要影响的英雄烈士的故居、旧居、活动地、墓地和遗物"⟩
theorem rule_279066df337a_3 (e : Evidence) (i : Position) :
    review check_279066df337a_3 e i = .listed ↔
    e.applies check_279066df337a_3 i (words check_279066df337a_3 i) = .yes ∧
    e.fact check_279066df337a_3 i (words check_279066df337a_3 i) = .yes :=
  positive_iff check_279066df337a_3 e i
example : tests check_279066df337a_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
