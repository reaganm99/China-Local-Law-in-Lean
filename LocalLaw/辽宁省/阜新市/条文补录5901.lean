import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第四条（节选）　查海文化遗址保护工作应当坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_f1358fea9ff0_4 : Rule :=
  ⟨"查海文化遗址保护工作应当", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_f1358fea9ff0_4 (e : Evidence) :
    review check_f1358fea9ff0_4 e = .met ↔ confirmed check_f1358fea9ff0_4 e :=
  met_iff check_f1358fea9ff0_4 e
example : tests check_f1358fea9ff0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第三条（节选）　气候资源利用工作应当尊重自然生态规律，遵循统筹规划、保护优先、合理利用、趋利避害的原则。
多项原则分项复核
-/
def check_8191661c3847_3 : Rule :=
  ⟨"气候资源利用工作应当尊重自然生态规律，", "遵循", "统筹规划", "保护优先", ["合理利用", "趋利避害"]⟩
theorem rule_8191661c3847_3 (e : Evidence) :
    review check_8191661c3847_3 e = .met ↔ confirmed check_8191661c3847_3 e :=
  met_iff check_8191661c3847_3 e
example : tests check_8191661c3847_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第三条（节选）　草原保护工作应当坚持生态优先、绿色发展理念，实行统一规划、综合治理、系统保护、合理利用的原则。
多项原则分项复核
-/
def check_bdeef2c0502c_3 : Rule :=
  ⟨"草原保护工作应当坚持生态优先、绿色发展理念，", "实行", "统一规划", "综合治理", ["系统保护", "合理利用"]⟩
theorem rule_bdeef2c0502c_3 (e : Evidence) :
    review check_bdeef2c0502c_3 e = .met ↔ confirmed check_bdeef2c0502c_3 e :=
  met_iff check_bdeef2c0502c_3 e
example : tests check_bdeef2c0502c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第十七条（节选）　辽代城址、塔、墓葬的展示和利用，应当在不改变原状的基础上，坚持规划引领、最小干预的原则，
并列原则分项复核
-/
def check_4552e5af0e39_17 : Rule :=
  ⟨"辽代城址、塔、墓葬的展示和利用，应当在不改变原状的基础上，", "坚持", "规划引领", "最小干预", []⟩
theorem rule_4552e5af0e39_17 (e : Evidence) :
    review check_4552e5af0e39_17 e = .met ↔ confirmed check_4552e5af0e39_17 e :=
  met_iff check_4552e5af0e39_17 e
example : tests check_4552e5af0e39_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第三条（节选）　防沙治沙工作应当坚持生态优先、绿色发展理念，坚持统一规划、预防为主、综合治理、适度利用的原则。
多项原则分项复核
-/
def check_b8d03d69c54a_3 : Rule :=
  ⟨"防沙治沙工作应当坚持生态优先、绿色发展理念，", "坚持", "统一规划", "预防为主", ["综合治理", "适度利用"]⟩
theorem rule_b8d03d69c54a_3 (e : Evidence) :
    review check_b8d03d69c54a_3 e = .met ↔ confirmed check_b8d03d69c54a_3 e :=
  met_iff check_b8d03d69c54a_3 e
example : tests check_b8d03d69c54a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
