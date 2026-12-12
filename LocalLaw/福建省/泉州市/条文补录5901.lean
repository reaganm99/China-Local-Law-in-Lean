import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第三条（节选）　泉州世界遗产保护管理应当贯彻保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作方针，遵循统一规划、统一管理、分级负责、统筹协调的原则，
多项原则分项复核
-/
def check_706626cb4662_3 : Rule :=
  ⟨"泉州世界遗产保护管理应当贯彻保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作方针，", "遵循", "统一规划", "统一管理", ["分级负责", "统筹协调"]⟩
theorem rule_706626cb4662_3 (e : Evidence) :
    review check_706626cb4662_3 e = .met ↔ confirmed check_706626cb4662_3 e :=
  met_iff check_706626cb4662_3 e
example : tests check_706626cb4662_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第二十八条（节选）　市、区内沟河行政主管部门和城乡规划、文物、旅游等行政主管部门应当遵循保护为主、严格管理、合理利用的原则，
多项原则分项复核
-/
def check_e0bd56d29013_28 : Rule :=
  ⟨"市、区内沟河行政主管部门和城乡规划、文物、旅游等行政主管部门应当", "遵循", "保护为主", "严格管理", ["合理利用"]⟩
theorem rule_e0bd56d29013_28 (e : Evidence) :
    review check_e0bd56d29013_28 e = .met ↔ confirmed check_e0bd56d29013_28 e :=
  met_iff check_e0bd56d29013_28 e
example : tests check_e0bd56d29013_28 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第三条（节选）　文化旅游发展应当彰显泉州多元文化内涵，发挥世界遗产城市、东亚文化之都、国家历史文化名城等城市品牌效应，坚持以文塑旅、以旅彰文、绿色发展、创新驱动、全域促进、共建共享原则。
多项原则分项复核
-/
def check_046eb2027b2f_3 : Rule :=
  ⟨"文化旅游发展应当彰显泉州多元文化内涵，发挥世界遗产城市、东亚文化之都、国家历史文化名城等城市品牌效应，", "坚持", "以文塑旅", "以旅彰文", ["绿色发展", "创新驱动", "全域促进", "共建共享"]⟩
theorem rule_046eb2027b2f_3 (e : Evidence) :
    review check_046eb2027b2f_3 e = .met ↔ confirmed check_046eb2027b2f_3 e :=
  met_iff check_046eb2027b2f_3 e
example : tests check_046eb2027b2f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd275e374d30
原文节选
第四条（节选）　机动车停车管理坚持统筹规划、合理供给、科学管理、严格执法的原则，
多项原则分项复核
-/
def check_e27151783690_4 : Rule :=
  ⟨"机动车停车管理", "坚持", "统筹规划", "合理供给", ["科学管理", "严格执法"]⟩
theorem rule_e27151783690_4 (e : Evidence) :
    review check_e27151783690_4 e = .met ↔ confirmed check_e27151783690_4 e :=
  met_iff check_e27151783690_4 e
example : tests check_e27151783690_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第十八条（节选）　实施守信激励应当遵循合法、公开、公平原则。
多项原则分项复核
-/
def check_c3f7e276aea0_18 : Rule :=
  ⟨"实施守信激励应当", "遵循", "合法", "公开", ["公平"]⟩
theorem rule_c3f7e276aea0_18 (e : Evidence) :
    review check_c3f7e276aea0_18 e = .met ↔ confirmed check_c3f7e276aea0_18 e :=
  met_iff check_c3f7e276aea0_18 e
example : tests check_c3f7e276aea0_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
