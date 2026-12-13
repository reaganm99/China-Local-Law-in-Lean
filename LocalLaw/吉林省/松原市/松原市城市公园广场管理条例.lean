import Std

/- 《松原市城市公园广场管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-05
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
-/

namespace LocalLaw.«吉林省».«松原市».«松原市城市公园广场管理条例»

/- 原文
第十九条　公园和广场管理机构应当规范服务行为，为游人提供方便、舒适的游园服务：
（一）在主要出入口的显著位置设置游览示意图、简介、游客须知、管理机构名称和监督服务电话，主要路口设置导向标识；
（二）工作人员经培训上岗，言行举止文明规范，鼓励有条件的公园和广场为游客提供导游讲解服务；
（三）设置橱窗、展牌等设施，普及宣传科学知识和社会主义核心价值观；
（四）为残疾人、老年人、儿童提供方便服务，保持无障碍设施完好，按照规定配备医疗急救设备；
（五）保持公共厕所正常使用和清洁卫生；
（六）法律法规的其他要求。
-/

/- 第十九条第一项游园信息和导向标识。公园和广场管理机构应在主要出入口显著位置设置游览示意图、简介、游客须知、管理机构名称和监督服务电话，并在主要路口设置导向标识。 -/
def entranceAndJunctionInformation (map overview visitorRules managerName servicePhone directions : Bool) : Prop :=
  map = true ∧ overview = true ∧ visitorRules = true ∧ managerName = true ∧
    servicePhone = true ∧ directions = true

theorem junctionDirectionsRequired {map overview visitorRules managerName servicePhone : Bool} :
    ¬ entranceAndJunctionInformation map overview visitorRules managerName servicePhone false := by
  intro complete
  exact Bool.noConfusion complete.2.2.2.2.2

example : entranceAndJunctionInformation true true true true true true := by
  unfold entranceAndJunctionInformation
  decide

example : ¬ entranceAndJunctionInformation true true true true true false :=
  junctionDirectionsRequired

/- 原文
第二十八条　公园和广场内禁止下列行为：
（一）随地吐痰、便溺；
（二）乱丢瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等废弃物，乱倒个人产生的生活垃圾；
（三）攀折树木，在树木上钉栓刻划、晾晒捆绑、倚靠车辆，践踏草坪、采摘花果；
（四）焚烧枯枝落叶、杂物及其他产生烟尘污染的物质；
（五）擅自采石、取土；
（六）翻越围墙、栏杆、绿篱，攀爬建筑、雕塑、假山；
（七）占卜算命、乞讨卖艺、兜售物品，以及擅自散发广告宣传品、摆摊设点、展销募捐；
（八）在凳、椅、亭、廊等处躺卧等妨碍他人休憩的行为；
（九）擅自燃放烟花爆竹、放飞孔明灯；
（十）采用刻画、喷涂、胶贴等难以清除的方式进行广告宣传；
（十一）在非指定区域游泳、滑冰、露营、烧烤、营火、垂钓、撒网捕鱼；
（十二）携带动物进入设有禁止标识的公园，辅助犬等法律法规规定动物除外；
（十三）不及时清理宠物排泄物，影响环境卫生；
（十四）种植或者放生不符合生态要求的物种；
（十五）擅自设置大型户外广告牌；
（十六）携带易燃易爆物品、管制刀具等危险品；
（十七）在恶劣天气（大风、高温干旱等）预警期间使用明火，或者在禁火区域使用明火；
（十八）其他违反法律、法规、社会公序良俗的行为。
-/

/- 第二十八条第十一项指定区域。在公园和广场内，游泳、滑冰、露营、烧烤、营火、垂钓、撒网捕鱼限于各自的指定区域。 -/
def prohibitedByDesignatedAreaRule (inParkOrSquare listedActivity inDesignatedArea : Bool) : Prop :=
  inParkOrSquare = true ∧ listedActivity = true ∧ inDesignatedArea = false

theorem designatedAreaException (inParkOrSquare listedActivity : Bool) :
    ¬ prohibitedByDesignatedAreaRule inParkOrSquare listedActivity true := by
  intro prohibited
  exact Bool.noConfusion prohibited.2.2

example : prohibitedByDesignatedAreaRule true true false := ⟨rfl, rfl, rfl⟩

example : ¬ prohibitedByDesignatedAreaRule true true true :=
  designatedAreaException true true

end LocalLaw.«吉林省».«松原市».«松原市城市公园广场管理条例»
