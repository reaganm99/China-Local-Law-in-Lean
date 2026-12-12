import Std

/-!
《珠海市文明行为条例》 · 2020年11月27日通过，2021年1月20日广东省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
对照文本 https://law.nlaw.org/regulations/%E5%B9%BF%E4%B8%9C/ff80808177e757ac01780021310919d4/

第23条餐饮经营者行为规范（节俭消费提示制度及最低消费）　餐饮经营者应当建立节俭消费提示制度，不得设置最低消费。

模型适用于餐饮经营者，输入为是否已建立节俭消费提示制度以及是否设置最低消费。
-/

namespace LocalLaw.«广东省».«珠海市».«文明行为»

/- 原文 · 第二十三条（全文）
第二十三条 餐饮服务提供者应当率先厉行节俭，杜绝餐饮浪费，自觉遵守下列行为：
餐饮经营者应当建立节俭消费提示制度，引导消费者合理点餐，不得设置最低消费，鼓励推出有利于减少餐饮浪费的新产品、新模式、新业态；
（二）国家机关、企业事业单位、群团组织和其他社会组织等各单位食堂应当建立健全节约用餐制度，实行用餐人员动态管理，切实做到按用餐人数采购、配餐；
（三）各级各类学校应当加强食堂管理，把厉行节约、反对浪费作为日常教育内容，培养学生的节约习惯。
-/
def meetsDiningRequirements (promptSystem minimumSpend : Bool) : Prop :=
  promptSystem = true ∧ minimumSpend = false

theorem minimum_spend_violates_requirement (promptSystem : Bool) :
    ¬ meetsDiningRequirements promptSystem true := by
  simp [meetsDiningRequirements]

example : meetsDiningRequirements true false := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements true true := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements false false := by unfold meetsDiningRequirements; decide

end LocalLaw.«广东省».«珠海市».«文明行为»
