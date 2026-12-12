import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第二十条（节选）　推行经营主体年度报告多报合一制度，市场监督管理、人力资源社会保障、税务、海关、商务等有关部门应当共享经营主体年度报告有关信息，不得要求经营主体重复提交。
同案履行及禁止核对
-/
def check_6933ba02e798_20 : Rule :=
  ⟨"推行经营主体年度报告多报合一制度，市场监督管理、人力资源社会保障、税务、海关、商务等有关部门应当", "共享经营主体年度报告有关信息", "不得", "要求经营主体重复提交", .mustNot⟩
theorem rule_6933ba02e798_20 (e : Evidence) :
    review check_6933ba02e798_20 e = .met ↔ complete check_6933ba02e798_20 e :=
  met_iff check_6933ba02e798_20 e
example : tests check_6933ba02e798_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第五十七条（节选）　除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域依法依规实行全覆盖的重点监管外，相关部门行政检查应当通过随机抽取检查对象、随机选派执法检查人员的方式进行，并向社会公开抽查事项及查处结果。
同案两步履行核对
-/
def check_6933ba02e798_57 : Rule :=
  ⟨"除直接涉及公共安全和人民群众生命健康等特殊行业、重点领域依法依规实行全覆盖的重点监管外，相关部门行政检查应当", "通过随机抽取检查对象、随机选派执法检查人员的方式进行", "并", "向社会公开抽查事项及查处结果", .must⟩
theorem rule_6933ba02e798_57 (e : Evidence) :
    review check_6933ba02e798_57 e = .met ↔ complete check_6933ba02e798_57 e :=
  met_iff check_6933ba02e798_57 e
example : tests check_6933ba02e798_57 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第十五条（节选）　地下空间开发利用规划应当对地下的交通设施、人防设施、公共服务设施、市政管网、需保护的文物以及其他地下建筑物、构筑物等作出统筹安排，并与地面设施相关规划合理衔接。
同案两步履行核对
-/
def check_28c886dec12c_15 : Rule :=
  ⟨"地下空间开发利用规划应当", "对地下的交通设施、人防设施、公共服务设施、市政管网、需保护的文物以及其他地下建筑物、构筑物等作出统筹安排", "并", "与地面设施相关规划合理衔接", .must⟩
theorem rule_28c886dec12c_15 (e : Evidence) :
    review check_28c886dec12c_15 e = .met ↔ complete check_28c886dec12c_15 e :=
  met_iff check_28c886dec12c_15 e
example : tests check_28c886dec12c_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第十三条（节选）　配套建设的节约用水设施，应当使用节水型工艺、设备和器具，不得使用国家明令淘汰的工艺、设备和器具。
同案履行及禁止核对
-/
def check_10e8fa9cbdc0_13 : Rule :=
  ⟨"配套建设的节约用水设施，应当", "使用节水型工艺、设备和器具", "不得", "使用国家明令淘汰的工艺、设备和器具", .mustNot⟩
theorem rule_10e8fa9cbdc0_13 (e : Evidence) :
    review check_10e8fa9cbdc0_13 e = .met ↔ complete check_10e8fa9cbdc0_13 e :=
  met_iff check_10e8fa9cbdc0_13 e
example : tests check_10e8fa9cbdc0_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
