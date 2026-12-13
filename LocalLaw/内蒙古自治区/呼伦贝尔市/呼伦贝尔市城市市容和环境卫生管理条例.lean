import Std

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-09-23
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市城市市容和环境卫生管理条例»

/- 原文
第十七条　户外广告、牌匾标识、霓虹灯、电子显示屏（牌）、灯箱等应当按照规划的要求设置，并遵守以下规定：
（一）内容健康，外型美观，用字规范；
（二）牌匾标识应当按照规范标准制作、书写、悬挂；
（三）安装牢固并保持完好整洁，无闲置、无破损、无污迹和褪色；
（四）使用低碳、环保、节能材料；
（五）不存在影响城市交通和安全驾驶的隐患；
（六）霓虹灯、电子显示屏（牌）、灯箱等保持显示完整，不断亮、不残损；
（七）符合法律法规其他规定。
-/

/- 第六项显示完整、不断亮、不残损。对第六项所列设施分别核验显示完整、持续亮灯和无残损三项要求。 -/
def meetsDisplayRequirements (complete continuouslyLit undamaged : Bool) : Bool :=
  complete && continuouslyLit && undamaged

theorem missingDisplayConditionFails (complete continuouslyLit undamaged : Bool) :
    meetsDisplayRequirements complete continuouslyLit undamaged = false ↔
      complete = false ∨ continuouslyLit = false ∨ undamaged = false := by
  cases complete <;> cases continuouslyLit <;> cases undamaged <;> decide

example : meetsDisplayRequirements true true true = true := rfl
example : meetsDisplayRequirements true false true = false := rfl

/- 原文
第三十三条　任何组织和个人不得实施下列影响城市环境卫生的行为：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟头、口香糖、包装物或者其他废弃物；
（二）擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾或者建筑垃圾；
（三）在街道和公共场所（地）散发商业广告影响环境卫生；
（四）在城市建成区范围内饲养猪、羊、牛、马、兔、鸡、鸭、鹅、食用鸽等家畜家禽，因教学、科研以及其他特殊需要的除外；
（五）法律、法规规定的其他影响城市环境卫生的行为。
-/

/- 第四项建成区内饲养家畜家禽及其例外。对饲养所列家畜家禽的行为，按建成区范围和教学、科研、其他特殊需要判断这一禁项。 -/
def coveredByKeepingBan
    (withinBuiltUpArea teaching research otherSpecialNeed : Bool) : Bool :=
  withinBuiltUpArea && !(teaching || research || otherSpecialNeed)

theorem builtUpAreaKeepingAndExceptions (teaching research otherSpecialNeed : Bool) :
    coveredByKeepingBan true teaching research otherSpecialNeed = true ↔
      teaching = false ∧ research = false ∧ otherSpecialNeed = false := by
  cases teaching <;> cases research <;> cases otherSpecialNeed <;> decide

example : coveredByKeepingBan true false false false = true := rfl
example : coveredByKeepingBan true false true false = false := rfl
example : coveredByKeepingBan false false false false = false := rfl

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市城市市容和环境卫生管理条例»
