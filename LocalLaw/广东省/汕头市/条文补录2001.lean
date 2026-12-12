import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第四十六条（节选）　禁止实施下列盗水或者违法供水的行为：（一）擅自在城市公共供水管道及附属设施上打孔、连接管道取水；（二）采取私装、改装、倒装、损毁结算水表或者干扰结算水表正常计量等手段取水；（三）采取伪造、拆除、开启结算水表上有资质的计量检定机构加封的封印等手段取水；（四）非消防需要擅自开启消火栓取水；（五）擅自转供城市公共供水；（六）法律、法规禁止的其他违法取水供水行为。
清单禁止适用
-/
def check_1483ca679844_46 : Rule := ⟨.prohibition, "禁止实施下列盗水或者违法供水的行为：", ["擅自在城市公共供水管道及附属设施上打孔、连接管道取水", "采取私装、改装、倒装、损毁结算水表或者干扰结算水表正常计量等手段取水", "采取伪造、拆除、开启结算水表上有资质的计量检定机构加封的封印等手段取水", "非消防需要擅自开启消火栓取水", "擅自转供城市公共供水", "法律、法规禁止的其他违法取水供水行为"]⟩
theorem rule_1483ca679844_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_1483ca679844_46.items[k]? = some s) (a : eligible e s) :
    review check_1483ca679844_46 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_1483ca679844_46 e k s h a
example : tests check_1483ca679844_46 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第四十一条（节选）　在前款规定距离范围外取土、堆物、打桩、钻探、开挖的，应当遵守下列规定：（一）预留出通往杆塔、拉线基础供巡视和检修人员通行的维护通道；（二）不得影响基础稳定，对可能引起基础周围泥土、砂石、岩体垮塌的，应当负责修筑护坡堤进行加固；（三）不得损坏电力设施接地装置或者改变其埋设深度。
清单义务适用
-/
def check_efe8b96558f0_41 : Rule := ⟨.duty, "在前款规定距离范围外取土、堆物、打桩、钻探、开挖的，应当遵守下列规定：", ["预留出通往杆塔、拉线基础供巡视和检修人员通行的维护通道", "不得影响基础稳定，对可能引起基础周围泥土、砂石、岩体垮塌的，应当负责修筑护坡堤进行加固", "不得损坏电力设施接地装置或者改变其埋设深度"]⟩
theorem rule_efe8b96558f0_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_efe8b96558f0_41.items[k]? = some s) (a : eligible e s) :
    review check_efe8b96558f0_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_efe8b96558f0_41 e k s h a
example : tests check_efe8b96558f0_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第九条（节选）　青年志愿服务组织应当履行以下职责：（一）负责青年志愿者的招募、注册、培训、管理、考核和表彰；（二）负责志愿服务的资金和物资的筹集、使用和管理；（三）制定青年志愿服务计划并组织实施；（四）保守青年志愿者和服务对象的隐私，维护青年志愿者和服务对象的合法权益；（五）为青年志愿者进行志愿服务活动提供必要的物质和安全保障；（六）青年志愿服务组织章程规定的其他职责。
清单义务适用
-/
def check_5c67d4ab7ea2_9 : Rule := ⟨.duty, "青年志愿服务组织应当履行以下职责：", ["负责青年志愿者的招募、注册、培训、管理、考核和表彰", "负责志愿服务的资金和物资的筹集、使用和管理", "制定青年志愿服务计划并组织实施", "保守青年志愿者和服务对象的隐私，维护青年志愿者和服务对象的合法权益", "为青年志愿者进行志愿服务活动提供必要的物质和安全保障", "青年志愿服务组织章程规定的其他职责"]⟩
theorem rule_5c67d4ab7ea2_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_5c67d4ab7ea2_9.items[k]? = some s) (a : eligible e s) :
    review check_5c67d4ab7ea2_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5c67d4ab7ea2_9 e k s h a
example : tests check_5c67d4ab7ea2_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第十六条（节选）　青年志愿者必须具备下列基本条件：（一）年龄为十六周岁至四十五周岁；（二）自愿从事青年志愿服务活动；（三）具备相应的基本素质、服务能力和身心状况。
清单义务适用
-/
def check_5c67d4ab7ea2_16 : Rule := ⟨.duty, "青年志愿者必须具备下列基本条件：", ["年龄为十六周岁至四十五周岁", "自愿从事青年志愿服务活动", "具备相应的基本素质、服务能力和身心状况"]⟩
theorem rule_5c67d4ab7ea2_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_5c67d4ab7ea2_16.items[k]? = some s) (a : eligible e s) :
    review check_5c67d4ab7ea2_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5c67d4ab7ea2_16 e k s h a
example : tests check_5c67d4ab7ea2_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第二十二条（节选）　志愿服务书面协议应当包括下列主要内容：（一）双方姓名或者名称和住所；（二）志愿服务的内容、时间、地点；（三）双方的权利、义务；（四）风险保障措施；（五）协议的变更和解除；（六）争议解决方式；（七）其他需要协议的事项。
清单义务适用
-/
def check_5c67d4ab7ea2_22 : Rule := ⟨.duty, "志愿服务书面协议应当包括下列主要内容：", ["双方姓名或者名称和住所", "志愿服务的内容、时间、地点", "双方的权利、义务", "风险保障措施", "协议的变更和解除", "争议解决方式", "其他需要协议的事项"]⟩
theorem rule_5c67d4ab7ea2_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_5c67d4ab7ea2_22.items[k]? = some s) (a : eligible e s) :
    review check_5c67d4ab7ea2_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5c67d4ab7ea2_22 e k s h a
example : tests check_5c67d4ab7ea2_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
