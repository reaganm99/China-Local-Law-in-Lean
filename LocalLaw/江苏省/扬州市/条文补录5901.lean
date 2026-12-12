import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第四条（节选）　扬州古城保护坚持尊重历史、科学规划、严格管理、合理利用的原则。
多项原则分项复核
-/
def check_234192e19514_4 : Rule :=
  ⟨"扬州古城保护", "坚持", "尊重历史", "科学规划", ["严格管理", "合理利用"]⟩
theorem rule_234192e19514_4 (e : Evidence) :
    review check_234192e19514_4 e = .met ↔ confirmed check_234192e19514_4 e :=
  met_iff check_234192e19514_4 e
example : tests check_234192e19514_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第三条（节选）　大运河文化遗产的保护、传承和利用遵循科学规划、统筹协调、分级管理、保护优先、活化传承、合理利用的原则，
多项原则分项复核
-/
def check_cf5176a3d232_3 : Rule :=
  ⟨"大运河文化遗产的保护、传承和利用", "遵循", "科学规划", "统筹协调", ["分级管理", "保护优先", "活化传承", "合理利用"]⟩
theorem rule_cf5176a3d232_3 (e : Evidence) :
    review check_cf5176a3d232_3 e = .met ↔ confirmed check_cf5176a3d232_3 e :=
  met_iff check_cf5176a3d232_3 e
example : tests check_cf5176a3d232_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第四条（节选）　停车场的建设和管理遵循政府主导、统筹规划、多元共建、方便群众的原则。
多项原则分项复核
-/
def check_0512061ac914_4 : Rule :=
  ⟨"停车场的建设和管理", "遵循", "政府主导", "统筹规划", ["多元共建", "方便群众"]⟩
theorem rule_0512061ac914_4 (e : Evidence) :
    review check_0512061ac914_4 e = .met ↔ confirmed check_0512061ac914_4 e :=
  met_iff check_0512061ac914_4 e
example : tests check_0512061ac914_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第四条（节选）　扬尘污染防治应当坚持预防为主、防治结合、综合治理的原则，
多项原则分项复核
-/
def check_6a78c034ec17_4 : Rule :=
  ⟨"扬尘污染防治应当", "坚持", "预防为主", "防治结合", ["综合治理"]⟩
theorem rule_6a78c034ec17_4 (e : Evidence) :
    review check_6a78c034ec17_4 e = .met ↔ confirmed check_6a78c034ec17_4 e :=
  met_iff check_6a78c034ec17_4 e
example : tests check_6a78c034ec17_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第三条（节选）　文明行为促进工作应当坚持法治与德治相结合，遵循以人为本、系统推进、奖惩结合的原则，
多项原则分项复核
-/
def check_8833c3937c2f_3 : Rule :=
  ⟨"文明行为促进工作应当坚持法治与德治相结合，", "遵循", "以人为本", "系统推进", ["奖惩结合"]⟩
theorem rule_8833c3937c2f_3 (e : Evidence) :
    review check_8833c3937c2f_3 e = .met ↔ confirmed check_8833c3937c2f_3 e :=
  met_iff check_8833c3937c2f_3 e
example : tests check_8833c3937c2f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第三条（节选）　河道管理实行全面规划、综合治理、保护优先、合理利用的原则。
多项原则分项复核
-/
def check_dbd6dfd775c8_3 : Rule :=
  ⟨"河道管理", "实行", "全面规划", "综合治理", ["保护优先", "合理利用"]⟩
theorem rule_dbd6dfd775c8_3 (e : Evidence) :
    review check_dbd6dfd775c8_3 e = .met ↔ confirmed check_dbd6dfd775c8_3 e :=
  met_iff check_dbd6dfd775c8_3 e
example : tests check_dbd6dfd775c8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第三十三条（节选）　本市按照地域统筹、设施共享的原则，
并列原则分项复核
-/
def check_de53272b50a8_33 : Rule :=
  ⟨"本市", "按照", "地域统筹", "设施共享", []⟩
theorem rule_de53272b50a8_33 (e : Evidence) :
    review check_de53272b50a8_33 e = .met ↔ confirmed check_de53272b50a8_33 e :=
  met_iff check_de53272b50a8_33 e
example : tests check_de53272b50a8_33 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第三条（节选）　风景名胜区保护实行科学规划、统一管理、严格保护、绿色发展、永续利用的原则。
多项原则分项复核
-/
def check_d20a6d265fb1_3 : Rule :=
  ⟨"风景名胜区保护", "实行", "科学规划", "统一管理", ["严格保护", "绿色发展", "永续利用"]⟩
theorem rule_d20a6d265fb1_3 (e : Evidence) :
    review check_d20a6d265fb1_3 e = .met ↔ confirmed check_d20a6d265fb1_3 e :=
  met_iff check_d20a6d265fb1_3 e
example : tests check_d20a6d265fb1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
