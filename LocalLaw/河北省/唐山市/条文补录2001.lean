import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第十二条（节选）　个人办理养犬登记的，应当提交下列材料：（一）居民身份证、户口簿或者居住证；（二）房产证明或者房屋租赁合同；（三）养犬人彩色电子照片；（四）犬只正面彩色电子照片；（五）犬只狂犬病免疫证明；（六）因导盲、导听、扶助等需要饲养大型服务犬的，应当提供残疾人证和服务犬的相关专业训练证明或者服务证明。
清单义务适用
-/
def check_95c68c1d4b17_12 : Rule := ⟨.duty, "个人办理养犬登记的，应当提交下列材料：", ["居民身份证、户口簿或者居住证", "房产证明或者房屋租赁合同", "养犬人彩色电子照片", "犬只正面彩色电子照片", "犬只狂犬病免疫证明", "因导盲、导听、扶助等需要饲养大型服务犬的，应当提供残疾人证和服务犬的相关专业训练证明或者服务证明"]⟩
theorem rule_95c68c1d4b17_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_95c68c1d4b17_12.items[k]? = some s) (a : eligible e s) :
    review check_95c68c1d4b17_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_95c68c1d4b17_12 e k s h a
example : tests check_95c68c1d4b17_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第二十五条（节选）　禁止下列破坏城市绿化的行为：（一）擅自在公园、广场等公共绿地设置广告牌匾或者建造其他建筑物、构筑物；（二）毁损园林绿化设施；（三）在绿地内摆摊设点、停车、堆放物品；（四）擅自在树木上设置广告牌、标语牌或者牵拉绳索、架设线缆；（五）在树冠下设置影响树木正常生长的摊点；（六）就树盖房，以树承重或者围圈树木；（七）擅自截除树木主干、去除树冠等过度修剪行为；（八）攀折树木，拴、钉、刻、划树木，剥刮树皮；（九）破坏草坪、绿篱，采摘花草、果实；（十）在绿地内倾倒污水、废弃物；（十一）在绿地内挖沙、取土、采石、筑坟；（十二）机动车擅自驶入城市公园、广场；（十三）其他损坏城市绿化及设施的行为。
清单禁止适用
-/
def check_5a6112abb562_25 : Rule := ⟨.prohibition, "禁止下列破坏城市绿化的行为：", ["擅自在公园、广场等公共绿地设置广告牌匾或者建造其他建筑物、构筑物", "毁损园林绿化设施", "在绿地内摆摊设点、停车、堆放物品", "擅自在树木上设置广告牌、标语牌或者牵拉绳索、架设线缆", "在树冠下设置影响树木正常生长的摊点", "就树盖房，以树承重或者围圈树木", "擅自截除树木主干、去除树冠等过度修剪行为", "攀折树木，拴、钉、刻、划树木，剥刮树皮", "破坏草坪、绿篱，采摘花草、果实", "在绿地内倾倒污水、废弃物", "在绿地内挖沙、取土、采石、筑坟", "机动车擅自驶入城市公园、广场", "其他损坏城市绿化及设施的行为"]⟩
theorem rule_5a6112abb562_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_5a6112abb562_25.items[k]? = some s) (a : eligible e s) :
    review check_5a6112abb562_25 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_5a6112abb562_25 e k s h a
example : tests check_5a6112abb562_25 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第十条（节选）　志愿者履行下列义务：（一）遵守志愿服务活动的管理规定；（二）履行志愿服务承诺并完成志愿服务活动；（三）接受和参加志愿服务所必需的教育和培训；（四）按照规定佩戴和使用志愿服务标识；（五）维护志愿者、志愿服务组织的形象和声誉；（六）不得向志愿服务对象收取报酬；（七）尊重志愿服务对象，不得损害志愿服务对象的合法权益；（八）法律、法规及志愿服务组织章程规定的其他义务。
清单义务适用
-/
def check_871dc37d252a_10 : Rule := ⟨.duty, "志愿者履行下列义务：", ["遵守志愿服务活动的管理规定", "履行志愿服务承诺并完成志愿服务活动", "接受和参加志愿服务所必需的教育和培训", "按照规定佩戴和使用志愿服务标识", "维护志愿者、志愿服务组织的形象和声誉", "不得向志愿服务对象收取报酬", "尊重志愿服务对象，不得损害志愿服务对象的合法权益", "法律、法规及志愿服务组织章程规定的其他义务"]⟩
theorem rule_871dc37d252a_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_871dc37d252a_10.items[k]? = some s) (a : eligible e s) :
    review check_871dc37d252a_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_871dc37d252a_10 e k s h a
example : tests check_871dc37d252a_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第十三条（节选）　志愿服务组织应当履行以下职责：（一）建立志愿服务活动的规章、制度；（二）建立、健全志愿者和志愿服务活动档案，对有相关资质证明的志愿者进行审核和登记；（三）制定志愿者登记准入条件并负责志愿者的招募、培训、指导、管理、监督和表彰；（四）组织开展志愿服务活动，负责志愿活动中志愿者的选择，如实为志愿者出具志愿服务的相关证明；（五）志愿服务工作的宣传与交流；（六）为志愿服务提供必要的安全、卫生、医疗等条件和保障；（七）志愿服务组织章程规定的其他职责。
清单义务适用
-/
def check_871dc37d252a_13 : Rule := ⟨.duty, "志愿服务组织应当履行以下职责：", ["建立志愿服务活动的规章、制度", "建立、健全志愿者和志愿服务活动档案，对有相关资质证明的志愿者进行审核和登记", "制定志愿者登记准入条件并负责志愿者的招募、培训、指导、管理、监督和表彰", "组织开展志愿服务活动，负责志愿活动中志愿者的选择，如实为志愿者出具志愿服务的相关证明", "志愿服务工作的宣传与交流", "为志愿服务提供必要的安全、卫生、医疗等条件和保障", "志愿服务组织章程规定的其他职责"]⟩
theorem rule_871dc37d252a_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_871dc37d252a_13.items[k]? = some s) (a : eligible e s) :
    review check_871dc37d252a_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_871dc37d252a_13 e k s h a
example : tests check_871dc37d252a_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第二十一条（节选）　申请志愿服务，应当提交下列资料：（一）志愿服务申请；（二）申请人的身份证明或者单位证明；（三）申请服务的项目说明及其它有关材料。
清单义务适用
-/
def check_871dc37d252a_21 : Rule := ⟨.duty, "申请志愿服务，应当提交下列资料：", ["志愿服务申请", "申请人的身份证明或者单位证明", "申请服务的项目说明及其它有关材料"]⟩
theorem rule_871dc37d252a_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_871dc37d252a_21.items[k]? = some s) (a : eligible e s) :
    review check_871dc37d252a_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_871dc37d252a_21 e k s h a
example : tests check_871dc37d252a_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
