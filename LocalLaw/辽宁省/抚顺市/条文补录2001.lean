import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第二十六条（节选）　市、县(区)人民政府应当做好下列工作：（一）加快政府性融资担保机构发展，筛选符合条件的担保项目向省担保集团推荐以争取增信支持；（二）鼓励民营经济组织以及行业协会、商会等社会组织成立互助性担保组织；（三）安排配套资金，建立再担保风险补偿机制；（四）制定、落实小微企业融资担保业务降费奖补政策。
清单义务适用
-/
def check_80aaaaa7d9dc_26 : Rule := ⟨.duty, "市、县(区)人民政府应当做好下列工作：", ["加快政府性融资担保机构发展，筛选符合条件的担保项目向省担保集团推荐以争取增信支持", "鼓励民营经济组织以及行业协会、商会等社会组织成立互助性担保组织", "安排配套资金，建立再担保风险补偿机制", "制定、落实小微企业融资担保业务降费奖补政策"]⟩
theorem rule_80aaaaa7d9dc_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_80aaaaa7d9dc_26.items[k]? = some s) (a : eligible e s) :
    review check_80aaaaa7d9dc_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_80aaaaa7d9dc_26 e k s h a
example : tests check_80aaaaa7d9dc_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第二十条（节选）　运营企业聘用的从事城市公共汽车客运的驾驶员、乘务员，应当具备下列条件：（一）具有履行岗位职责的能力；（二）身心健康，无可能危及运营安全的疾病或者病史；（三）无吸毒或者暴力犯罪记录。
清单义务适用
-/
def check_3b5b6e0a5ba0_20 : Rule := ⟨.duty, "运营企业聘用的从事城市公共汽车客运的驾驶员、乘务员，应当具备下列条件：", ["具有履行岗位职责的能力", "身心健康，无可能危及运营安全的疾病或者病史", "无吸毒或者暴力犯罪记录"]⟩
theorem rule_3b5b6e0a5ba0_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_3b5b6e0a5ba0_20.items[k]? = some s) (a : eligible e s) :
    review check_3b5b6e0a5ba0_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3b5b6e0a5ba0_20 e k s h a
example : tests check_3b5b6e0a5ba0_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第十四条（节选）　市、县（区）人民政府应当向具有本市户籍并居住在本市的居家老年人提供下列服务：（一）为特困人员中的老年人和城乡低保家庭中的老年人参加居民基本医疗保险提供个人缴费补贴；（二）为老年人购买团体意外伤害保险；（三）为符合条件的城乡分散供养特困老年人购买意外伤害保险；（四）为六十周岁及以上经济困难、经评估确定为中度失能等级以上老年人按月发放养老护理补贴；（五）为六十五周岁及以上老年人每年免费提供一次健康体检和健康指导，免费建立电子健康档案；（六）为八十周岁及以上经济困难老年人按月发放养老服务补贴；（七）为八十至八十九周岁经济困难老年人和九十周岁以上老年人按月发放高龄津贴；（八）为符合条件的老年人按月发放困难残疾人生活补贴和重度残疾人护理补贴；（九）对因赡养人不在身边，且居家生活困难需要关爱的独居、空巢、留守、失能、重残、计划生育特殊家庭等特殊困难老年人每月至少提供一次探访关爱服务；（十）对有意愿的经济困难失能老年人实行集中照护；（十一）国家、省和市规定的其他居家养老服务。
清单义务适用
-/
def check_2adb98857260_14 : Rule := ⟨.duty, "市、县（区）人民政府应当向具有本市户籍并居住在本市的居家老年人提供下列服务：", ["为特困人员中的老年人和城乡低保家庭中的老年人参加居民基本医疗保险提供个人缴费补贴", "为老年人购买团体意外伤害保险", "为符合条件的城乡分散供养特困老年人购买意外伤害保险", "为六十周岁及以上经济困难、经评估确定为中度失能等级以上老年人按月发放养老护理补贴", "为六十五周岁及以上老年人每年免费提供一次健康体检和健康指导，免费建立电子健康档案", "为八十周岁及以上经济困难老年人按月发放养老服务补贴", "为八十至八十九周岁经济困难老年人和九十周岁以上老年人按月发放高龄津贴", "为符合条件的老年人按月发放困难残疾人生活补贴和重度残疾人护理补贴", "对因赡养人不在身边，且居家生活困难需要关爱的独居、空巢、留守、失能、重残、计划生育特殊家庭等特殊困难老年人每月至少提供一次探访关爱服务", "对有意愿的经济困难失能老年人实行集中照护", "国家、省和市规定的其他居家养老服务"]⟩
theorem rule_2adb98857260_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_2adb98857260_14.items[k]? = some s) (a : eligible e s) :
    review check_2adb98857260_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2adb98857260_14 e k s h a
example : tests check_2adb98857260_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第十三条（节选）　志愿者享有以下权利：（一）参加志愿服务组织开展的各种活动，接受有关教育、培训；（二）请求志愿服务组织帮助解决在志愿服务活动中遇到的实际困难和问题；（三）有困难时可以得到志愿服务；（四）对志愿服务组织的工作提出建议、批评和进行监督；（五）获得志愿服务工作所需物质、安全保障和保险；（六）自愿退出志愿服务组织；（七）法律、法规规定的其他权利。
清单权利适用
-/
def check_50f6d1ab0b4c_13 : Rule := ⟨.right, "志愿者享有以下权利：", ["参加志愿服务组织开展的各种活动，接受有关教育、培训", "请求志愿服务组织帮助解决在志愿服务活动中遇到的实际困难和问题", "有困难时可以得到志愿服务", "对志愿服务组织的工作提出建议、批评和进行监督", "获得志愿服务工作所需物质、安全保障和保险", "自愿退出志愿服务组织", "法律、法规规定的其他权利"]⟩
theorem rule_50f6d1ab0b4c_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_50f6d1ab0b4c_13.items[k]? = some s) (a : eligible e s) :
    review check_50f6d1ab0b4c_13 e (k+1) = resolve .right (e.acted s) :=
  applicable check_50f6d1ab0b4c_13 e k s h a
example : tests check_50f6d1ab0b4c_13 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第十四条（节选）　志愿者履行以下义务：（一）遵守法律法规，以及志愿服务组织的章程和制度；（二）接受志愿服务组织的指导和安排，履行志愿服务承诺，完成志愿服务工作；（三）尊重志愿服务对象，不得泄露在参加志愿服务过程中获悉的个人隐私、商业秘密和其他依法受保护的信息，不得损害志愿服务对象的合法权益；（四）因故不能完成志愿服务活动时，及时告知志愿者组织；（五）不得向志愿服务对象收取或者变相收取报酬；（六）不得利用志愿者身份从事以营利为目的的活动或者违背社会公德的活动；（七）自觉维护志愿服务组织和志愿者的声誉和形象。
清单义务适用
-/
def check_50f6d1ab0b4c_14 : Rule := ⟨.duty, "志愿者履行以下义务：", ["遵守法律法规，以及志愿服务组织的章程和制度", "接受志愿服务组织的指导和安排，履行志愿服务承诺，完成志愿服务工作", "尊重志愿服务对象，不得泄露在参加志愿服务过程中获悉的个人隐私、商业秘密和其他依法受保护的信息，不得损害志愿服务对象的合法权益", "因故不能完成志愿服务活动时，及时告知志愿者组织", "不得向志愿服务对象收取或者变相收取报酬", "不得利用志愿者身份从事以营利为目的的活动或者违背社会公德的活动", "自觉维护志愿服务组织和志愿者的声誉和形象"]⟩
theorem rule_50f6d1ab0b4c_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_50f6d1ab0b4c_14.items[k]? = some s) (a : eligible e s) :
    review check_50f6d1ab0b4c_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_50f6d1ab0b4c_14 e k s h a
example : tests check_50f6d1ab0b4c_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第三十九条（节选）　物业服务项目应当包括以下内容：（一）物业共用部位的日常维护和管理；（二）物业共用设施、设备及其运行、使用的日常维护和管理；（三）物业共用部位、公共区域的清洁卫生、垃圾的收集清理；（四）疏通、清掏下水管线、污水井；（五）公共绿地、景观和花草树木的养护管理服务；（六）物业管理区域内公共秩序、交通、环保等协助管理的事项；（七）车辆停放及场地管理；（八）装饰装修管理工作；（九）物业维修、更新费用的帐目管理和物业档案资料管理；（十）双方约定的其他服务事项。
清单义务适用
-/
def check_59f22f234ef8_39 : Rule := ⟨.duty, "物业服务项目应当包括以下内容：", ["物业共用部位的日常维护和管理", "物业共用设施、设备及其运行、使用的日常维护和管理", "物业共用部位、公共区域的清洁卫生、垃圾的收集清理", "疏通、清掏下水管线、污水井", "公共绿地、景观和花草树木的养护管理服务", "物业管理区域内公共秩序、交通、环保等协助管理的事项", "车辆停放及场地管理", "装饰装修管理工作", "物业维修、更新费用的帐目管理和物业档案资料管理", "双方约定的其他服务事项"]⟩
theorem rule_59f22f234ef8_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_59f22f234ef8_39.items[k]? = some s) (a : eligible e s) :
    review check_59f22f234ef8_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_59f22f234ef8_39 e k s h a
example : tests check_59f22f234ef8_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第六条（节选）　市、县国土资源行政主管部门应当定期组织开展矿山地质环境调查评价工作，矿山地质环境调查评价应当包括下列主要内容：（一）矿山的基本情况；（二）矿山地质环境背景；（三）矿山开发引起的地质灾害及矿山地质环境问题；（四）矿山生态环境修复与治理措施及效果；（五）矿业活动对地质环境所产生的影响及其程度；（六）矿山地质环境保护与生态恢复治理区划及工程部署建议。
清单义务适用
-/
def check_c77d50ab62f6_6 : Rule := ⟨.duty, "市、县国土资源行政主管部门应当定期组织开展矿山地质环境调查评价工作，矿山地质环境调查评价应当包括下列主要内容：", ["矿山的基本情况", "矿山地质环境背景", "矿山开发引起的地质灾害及矿山地质环境问题", "矿山生态环境修复与治理措施及效果", "矿业活动对地质环境所产生的影响及其程度", "矿山地质环境保护与生态恢复治理区划及工程部署建议"]⟩
theorem rule_c77d50ab62f6_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_c77d50ab62f6_6.items[k]? = some s) (a : eligible e s) :
    review check_c77d50ab62f6_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c77d50ab62f6_6 e k s h a
example : tests check_c77d50ab62f6_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
