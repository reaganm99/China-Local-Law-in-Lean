import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第三条（节选）　促进专利转化活动应当坚持经济效益、社会效益与保护环境资源并重，按照自愿、互利、公平、诚信的原则，
多项原则分项复核
-/
def check_1a7ec86dc159_3 : Rule :=
  ⟨"促进专利转化活动应当坚持经济效益、社会效益与保护环境资源并重，", "按照", "自愿", "互利", ["公平", "诚信"]⟩
theorem rule_1a7ec86dc159_3 (e : Evidence) :
    review check_1a7ec86dc159_3 e = .met ↔ confirmed check_1a7ec86dc159_3 e :=
  met_iff check_1a7ec86dc159_3 e
example : tests check_1a7ec86dc159_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第十八条（节选）　规划确定的公园用地，因公共利益确需调整的，规划行政主管部门应当征得园林行政主管部门的同意，按照同类、就近补足面积的原则，
并列原则分项复核
-/
def check_22daefde6d10_18 : Rule :=
  ⟨"规划确定的公园用地，因公共利益确需调整的，规划行政主管部门应当征得园林行政主管部门的同意，", "按照", "同类", "就近补足面积", []⟩
theorem rule_22daefde6d10_18 (e : Evidence) :
    review check_22daefde6d10_18 e = .met ↔ confirmed check_22daefde6d10_18 e :=
  met_iff check_22daefde6d10_18 e
example : tests check_22daefde6d10_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第三条（节选）　历史文化名城保护坚持科学规划、分类管理、严格保护、合理利用、共治共享、区域协同、传承发展的原则，
多项原则分项复核
-/
def check_0484d56bea63_3 : Rule :=
  ⟨"历史文化名城保护", "坚持", "科学规划", "分类管理", ["严格保护", "合理利用", "共治共享", "区域协同", "传承发展"]⟩
theorem rule_0484d56bea63_3 (e : Evidence) :
    review check_0484d56bea63_3 e = .met ↔ confirmed check_0484d56bea63_3 e :=
  met_iff check_0484d56bea63_3 e
example : tests check_0484d56bea63_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第三条（节选）　本市大数据发展促进工作坚持政府引导、市场主导、共享开放、创新驱动、保障安全的原则。
多项原则分项复核
-/
def check_6f42d9794473_3 : Rule :=
  ⟨"本市大数据发展促进工作", "坚持", "政府引导", "市场主导", ["共享开放", "创新驱动", "保障安全"]⟩
theorem rule_6f42d9794473_3 (e : Evidence) :
    review check_6f42d9794473_3 e = .met ↔ confirmed check_6f42d9794473_3 e :=
  met_iff check_6f42d9794473_3 e
example : tests check_6f42d9794473_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第四条（节选）　文明行为促进工作应当坚持以人为本、社会共治、奖惩结合、系统推进的原则，
多项原则分项复核
-/
def check_d817394c7037_4 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "社会共治", ["奖惩结合", "系统推进"]⟩
theorem rule_d817394c7037_4 (e : Evidence) :
    review check_d817394c7037_4 e = .met ↔ confirmed check_d817394c7037_4 e :=
  met_iff check_d817394c7037_4 e
example : tests check_d817394c7037_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第三条（节选）　晋阳湖生态保护与修复工作应当坚持治山、治水、治气、治城一体推进，遵循统一规划、生态为本、保护优先、科学修复、合理利用的原则。
多项原则分项复核
-/
def check_d7d3b02e592c_3 : Rule :=
  ⟨"晋阳湖生态保护与修复工作应当坚持治山、治水、治气、治城一体推进，", "遵循", "统一规划", "生态为本", ["保护优先", "科学修复", "合理利用"]⟩
theorem rule_d7d3b02e592c_3 (e : Evidence) :
    review check_d7d3b02e592c_3 e = .met ↔ confirmed check_d7d3b02e592c_3 e :=
  met_iff check_d7d3b02e592c_3 e
example : tests check_d7d3b02e592c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第三条（节选）　机动车和非道路移动机械排气污染防治遵循预防为主、防治结合、协同监管、排污担责的原则。
多项原则分项复核
-/
def check_6ba9e0822b7a_3 : Rule :=
  ⟨"机动车和非道路移动机械排气污染防治", "遵循", "预防为主", "防治结合", ["协同监管", "排污担责"]⟩
theorem rule_6ba9e0822b7a_3 (e : Evidence) :
    review check_6ba9e0822b7a_3 e = .met ↔ confirmed check_6ba9e0822b7a_3 e :=
  met_iff check_6ba9e0822b7a_3 e
example : tests check_6ba9e0822b7a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第三十六条（节选）　市卫生行政部门会同市城乡规划等部门根据行政区划、人口密度等情况，按照方便、就近原则，
并列原则分项复核
-/
def check_0d1e46b165a9_36 : Rule :=
  ⟨"市卫生行政部门会同市城乡规划等部门根据行政区划、人口密度等情况，", "按照", "方便", "就近", []⟩
theorem rule_0d1e46b165a9_36 (e : Evidence) :
    review check_0d1e46b165a9_36 e = .met ↔ confirmed check_0d1e46b165a9_36 e :=
  met_iff check_0d1e46b165a9_36 e
example : tests check_0d1e46b165a9_36 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三十一条（节选）　从事科技风险投资服务的中介服务机构应当按照诚信、公正、科学的原则，
多项原则分项复核
-/
def check_4bca7d91571b_31 : Rule :=
  ⟨"从事科技风险投资服务的中介服务机构应当", "按照", "诚信", "公正", ["科学"]⟩
theorem rule_4bca7d91571b_31 (e : Evidence) :
    review check_4bca7d91571b_31 e = .met ↔ confirmed check_4bca7d91571b_31 e :=
  met_iff check_4bca7d91571b_31 e
example : tests check_4bca7d91571b_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第四条（节选）　艾滋病、性病防治实行属地管理，坚持预防为主、标本兼治、综合治理的原则。
多项原则分项复核
-/
def check_dad72953b103_4 : Rule :=
  ⟨"艾滋病、性病防治实行属地管理，", "坚持", "预防为主", "标本兼治", ["综合治理"]⟩
theorem rule_dad72953b103_4 (e : Evidence) :
    review check_dad72953b103_4 e = .met ↔ confirmed check_dad72953b103_4 e :=
  met_iff check_dad72953b103_4 e
example : tests check_dad72953b103_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第三条（节选）　道路交通安全管理工作坚持以人为本、安全第一、科学规划、依法管理、绿色发展、协同共治、高效便民的原则。
多项原则分项复核
-/
def check_58a46af76686_3 : Rule :=
  ⟨"道路交通安全管理工作", "坚持", "以人为本", "安全第一", ["科学规划", "依法管理", "绿色发展", "协同共治", "高效便民"]⟩
theorem rule_58a46af76686_3 (e : Evidence) :
    review check_58a46af76686_3 e = .met ↔ confirmed check_58a46af76686_3 e :=
  met_iff check_58a46af76686_3 e
example : tests check_58a46af76686_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
