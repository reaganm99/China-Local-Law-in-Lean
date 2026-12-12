import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第十三条（节选）　任何单位和个人在城市道路两侧及其他公共场所不得有以下行为：（一）擅自摆设摊点从事经营活动；（二）超出商场、商店、餐饮服务等门店的门窗、外墙摆卖物品或者进行其他经营活动；（三）擅自堆放物料、搭建建（构）筑物或者其他设施；（四）法律、法规规定的其他影响市容的行为。
清单禁止适用
-/
def check_08bf0beaa2b4_13 : Rule := ⟨.prohibition, "任何单位和个人在城市道路两侧及其他公共场所不得有以下行为：", ["擅自摆设摊点从事经营活动", "超出商场、商店、餐饮服务等门店的门窗、外墙摆卖物品或者进行其他经营活动", "擅自堆放物料、搭建建（构）筑物或者其他设施", "法律、法规规定的其他影响市容的行为"]⟩
theorem rule_08bf0beaa2b4_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_08bf0beaa2b4_13.items[k]? = some s) (a : eligible e s) :
    review check_08bf0beaa2b4_13 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_08bf0beaa2b4_13 e k s h a
example : tests check_08bf0beaa2b4_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第十五条（节选）　机动车、非机动车应当在划定的停车区域有序停放，禁止以下行为：（一）乱停、乱放影响市容和通行；（二）占用盲道、绿地、消防通道停放；（三）擅自设置车档、地桩、地锁等障碍物占用公共场所泊车；（四）其他影响市容的行为。
清单禁止适用
-/
def check_08bf0beaa2b4_15 : Rule := ⟨.prohibition, "机动车、非机动车应当在划定的停车区域有序停放，禁止以下行为：", ["乱停、乱放影响市容和通行", "占用盲道、绿地、消防通道停放", "擅自设置车档、地桩、地锁等障碍物占用公共场所泊车", "其他影响市容的行为"]⟩
theorem rule_08bf0beaa2b4_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_08bf0beaa2b4_15.items[k]? = some s) (a : eligible e s) :
    review check_08bf0beaa2b4_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_08bf0beaa2b4_15 e k s h a
example : tests check_08bf0beaa2b4_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第二十五条（节选）　公民应当爱护公共卫生环境，禁止以下行为：（一）随地吐痰、便溺，乱扔果皮、纸屑和烟头等废弃物；（二）向城市道路、公共场所、雨水管道倾倒和排放污水、污物或者其他废弃物；（三）在非指定场所放置、倾倒、焚烧垃圾或者其他废弃物；（四）露天烧烤；（五）其他影响环境卫生的行为。
清单禁止适用
-/
def check_08bf0beaa2b4_25 : Rule := ⟨.prohibition, "公民应当爱护公共卫生环境，禁止以下行为：", ["随地吐痰、便溺，乱扔果皮、纸屑和烟头等废弃物", "向城市道路、公共场所、雨水管道倾倒和排放污水、污物或者其他废弃物", "在非指定场所放置、倾倒、焚烧垃圾或者其他废弃物", "露天烧烤", "其他影响环境卫生的行为"]⟩
theorem rule_08bf0beaa2b4_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_08bf0beaa2b4_25.items[k]? = some s) (a : eligible e s) :
    review check_08bf0beaa2b4_25 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_08bf0beaa2b4_25 e k s h a
example : tests check_08bf0beaa2b4_25 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第十二条（节选）　在依法划定为旅游区域的草原内，除许可的旅游项目和活动外，禁止以下行为：（一）未经批准新建、扩建旅游设施及项目；（二）超出旅游规定范围和路线的碾压、践踏等破坏草原生态的行为；（三）野外宿营、野炊等行为；（四）其他破坏草原生态的行为。
清单禁止适用
-/
def check_29d50d881d55_12 : Rule := ⟨.prohibition, "在依法划定为旅游区域的草原内，除许可的旅游项目和活动外，禁止以下行为：", ["未经批准新建、扩建旅游设施及项目", "超出旅游规定范围和路线的碾压、践踏等破坏草原生态的行为", "野外宿营、野炊等行为", "其他破坏草原生态的行为"]⟩
theorem rule_29d50d881d55_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_29d50d881d55_12.items[k]? = some s) (a : eligible e s) :
    review check_29d50d881d55_12 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_29d50d881d55_12 e k s h a
example : tests check_29d50d881d55_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第二十五条（节选）　行政机关、法律法规授权具有管理公共事务职能的组织等在法定权限范围内，对失信主体可以采取下列惩戒措施：（一）限制享受政府性资金安排等政策扶持；（二）在行政管理中取消已享受的便利化措施；（三）列为重点监管对象，增加检查频次，加强现场核查；（四）在公共资源交易中，采取信用减分等措施；（五）限制参加政府组织的表彰奖励活动；（六）法律、行政法规规定可以采取的其他措施。
清单许可适用
-/
def check_c9bfc578c8ab_25 : Rule := ⟨.option, "行政机关、法律法规授权具有管理公共事务职能的组织等在法定权限范围内，对失信主体可以采取下列惩戒措施：", ["限制享受政府性资金安排等政策扶持", "在行政管理中取消已享受的便利化措施", "列为重点监管对象，增加检查频次，加强现场核查", "在公共资源交易中，采取信用减分等措施", "限制参加政府组织的表彰奖励活动", "法律、行政法规规定可以采取的其他措施"]⟩
theorem rule_c9bfc578c8ab_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_c9bfc578c8ab_25.items[k]? = some s) (a : eligible e s) :
    review check_c9bfc578c8ab_25 e (k+1) = resolve .option (e.acted s) :=
  applicable check_c9bfc578c8ab_25 e k s h a
example : tests check_c9bfc578c8ab_25 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
