import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第十六条（节选）　公益性的地方戏剧院（团）、传统地方戏剧代表性传承人、享受政府补助的民间传统地方戏剧院（团、班）应当做好以下保护工作：（一）采取收徒、办学等方式传授技艺，开展传承活动，培养后继人才；（二）有计划地排练、演出、传播传统地方戏剧；（三）组织、推荐学员到传习班、艺术院校培训、研习；（四）参与传统地方戏剧公益性宣传、展示、传播、交流等活动；（五）妥善保管相关的实物、资料，维护相关场所设施；（六）配合政府及有关部门进行传统地方戏剧调查工作；（七）其他有利于传统地方戏剧传承的措施。
清单义务适用
-/
def check_4b4f180cab7f_16 : Rule := ⟨.duty, "公益性的地方戏剧院（团）、传统地方戏剧代表性传承人、享受政府补助的民间传统地方戏剧院（团、班）应当做好以下保护工作：", ["采取收徒、办学等方式传授技艺，开展传承活动，培养后继人才", "有计划地排练、演出、传播传统地方戏剧", "组织、推荐学员到传习班、艺术院校培训、研习", "参与传统地方戏剧公益性宣传、展示、传播、交流等活动", "妥善保管相关的实物、资料，维护相关场所设施", "配合政府及有关部门进行传统地方戏剧调查工作", "其他有利于传统地方戏剧传承的措施"]⟩
theorem rule_4b4f180cab7f_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_4b4f180cab7f_16.items[k]? = some s) (a : eligible e s) :
    review check_4b4f180cab7f_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4b4f180cab7f_16 e k s h a
example : tests check_4b4f180cab7f_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第十八条（节选）　经批准，在朱德纪念地内可以开展下列活动：（一）展览、展销活动；（二）体育赛事、大型游乐娱乐活动；（三）影视拍摄活动；（四）民用无人驾驶航空器及其他低空飞行器飞行活动；（五）法律、法规规定的其他需经批准的活动。
清单许可适用
-/
def check_2e0867b974c7_18 : Rule := ⟨.option, "经批准，在朱德纪念地内可以开展下列活动：", ["展览、展销活动", "体育赛事、大型游乐娱乐活动", "影视拍摄活动", "民用无人驾驶航空器及其他低空飞行器飞行活动", "法律、法规规定的其他需经批准的活动"]⟩
theorem rule_2e0867b974c7_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e0867b974c7_18.items[k]? = some s) (a : eligible e s) :
    review check_2e0867b974c7_18 e (k+1) = resolve .option (e.acted s) :=
  applicable check_2e0867b974c7_18 e k s h a
example : tests check_2e0867b974c7_18 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
