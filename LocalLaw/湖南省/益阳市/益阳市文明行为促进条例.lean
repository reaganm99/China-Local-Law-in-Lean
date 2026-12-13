import Std

/- 《益阳市文明行为促进条例》
益阳市人民代表大会 · 索引公布日 2021-04-15，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
-/

namespace LocalLaw.«湖南省».«益阳市».«益阳市文明行为促进条例»

/- 原文
第十条　禁止下列影响公共环境的不文明行为：
（一）随地吐痰，随地便溺;
（二）乱吐口香糖、槟榔渣、甘蔗渣等食物残渣；
（三）乱倒垃圾，乱扔果皮、纸屑、烟头、包装盒（袋）等废弃物；
（四）破坏、损毁、占用城市花草树木、公共设施；
（五）在城市建筑物、设施以及树木上涂写或者张挂、张贴小广告；
（六）擅自在街道两侧和公共场地搭建建筑物、构筑物或者其他设施；
（七）在室外或者公共设施上悬挂、摆放有碍市容的物品；
（八）以刻划、涂污或者其他方式损坏文物古迹、旅游设施；
（九）在室内公共场所和公共交通工具等禁止吸烟的场所吸烟；
（十）违反规定燃放烟花爆竹；
（十一）露天焚烧秸秆、落叶、垃圾等易产生烟尘污染的物质，或者在禁止区域露天烧烤、焚烧祭祀用品；
（十二）使用音响器材等设备造成噪音污染。
-/

/- 第六项在街道两侧和公共场地擅自搭建。以地点、搭建行为和是否擅自为要件界定本项所禁行为 -/
def prohibitedPublicConstruction
    (alongStreet inPublicSpace constructs unauthorized : Bool) : Bool :=
  (alongStreet || inPublicSpace) && constructs && unauthorized

theorem locationLimitsUnauthorizedConstructionRule (constructs unauthorized : Bool) :
    prohibitedPublicConstruction false false constructs unauthorized = false := by rfl

example : prohibitedPublicConstruction false true true true = true := by decide
example : prohibitedPublicConstruction true false true false = false := by decide

/- 原文
第十九条　市、县（市、区）人民政府有关部门和单位应当按照下列规定加强文明行为促进工作：
（一）文化、广播电视等部门应当加强公共文化服务，规划、引导公共文化产品创作、推广和宣传，依法查处文化市场生产经营违法行为，规范文化市场秩序；
（二）教育部门应当将文明行为培养纳入教育教学内容，制定文明行为守则，开展文明行为实践活动，加强师德师风建设，提升师生文明素养；
（三）自然资源和规划、生态环境、住房和城乡建设、农业农村、城市管理和综合执法等部门应当对损害公共环境、公共设施、城乡绿化等不文明行为加强监管，及时劝阻、有效制止并依法查处；
（四）公安机关交通管理、交通运输管理等部门应当加强道路交通标识标牌、技术监控设施建设和文明出行宣传，及时制止交通不文明行为，查处交通违法行为；
（五）卫生健康部门应当加强文明行医、文明就医宣传，加强医护人员职业道德建设，优化服务流程，改善医疗服务质量，加强医患沟通，维护公平就医环境；开展健康教育和爱国卫生运动，提高公民健康素养；
（六）市场监管、商务、旅游等部门应当维护市场秩序，规范行业文明服务，制止不文明经营行为，依法查处欺诈消费者等违法经营行为；
（七）民政部门应当加强移风易俗工作，推进婚丧礼俗改革和殡葬改革，加强志愿服务指导，倡导文明新风，依法制止和纠正相关不文明行为；
（八）互联网信息管理等部门应当加强网络生态治理，净化网络环境，推动网络文明建设。
-/

/- 第二项教育部门职责中的三类可分别核验事项。在教育教学中纳入文明行为培养，制定文明行为守则，并开展实践活动 -/
def educationMeasuresComplete
    (includedInTeaching codeIssued practicalActivities : Bool) : Bool :=
  includedInTeaching && codeIssued && practicalActivities

theorem educationActivitiesCannotReplaceCode (includedInTeaching practicalActivities : Bool) :
    educationMeasuresComplete includedInTeaching false practicalActivities = false := by
  cases includedInTeaching <;> rfl

example : educationMeasuresComplete true true true = true := by decide
example : educationMeasuresComplete true true false = false := by decide

end LocalLaw.«湖南省».«益阳市».«益阳市文明行为促进条例»
