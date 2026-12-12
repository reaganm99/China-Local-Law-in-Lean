import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第七条（节选）　传统村落所在地镇人民政府、街道办事处履行以下工作职责：（一）参与编制并实施传统村落保护发展规划，指导、督促村（居）民委员会做好传统村落保护工作；（二）改善传统村落基础设施和公共服务设施，合理利用传统村落资源；（三）落实消防安全责任；（四）对传统村落的环境卫生等实施监督管理；（五）做好传统村落保护的其他工作。
清单职责适用
-/
def check_654e8fc2e62e_7 : Rule := ⟨.responsibility, "传统村落所在地镇人民政府、街道办事处履行以下工作职责：", ["参与编制并实施传统村落保护发展规划，指导、督促村（居）民委员会做好传统村落保护工作", "改善传统村落基础设施和公共服务设施，合理利用传统村落资源", "落实消防安全责任", "对传统村落的环境卫生等实施监督管理", "做好传统村落保护的其他工作"]⟩
theorem rule_654e8fc2e62e_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_654e8fc2e62e_7.items[k]? = some s) (a : eligible e s) :
    review check_654e8fc2e62e_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_654e8fc2e62e_7 e k s h a
example : tests check_654e8fc2e62e_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第十九条（节选）　禁止下列损坏城市绿地绿化的行为：（一）破坏、擅自占用公共绿地；（二）擅自砍伐、移植、修剪树木；（三）损坏花草和绿化设施；（四）其他损坏城市绿化及设施的行为。
清单禁止适用
-/
def check_cd9587d1fa35_19 : Rule := ⟨.prohibition, "禁止下列损坏城市绿地绿化的行为：", ["破坏、擅自占用公共绿地", "擅自砍伐、移植、修剪树木", "损坏花草和绿化设施", "其他损坏城市绿化及设施的行为"]⟩
theorem rule_cd9587d1fa35_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_cd9587d1fa35_19.items[k]? = some s) (a : eligible e s) :
    review check_cd9587d1fa35_19 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_cd9587d1fa35_19 e k s h a
example : tests check_cd9587d1fa35_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
