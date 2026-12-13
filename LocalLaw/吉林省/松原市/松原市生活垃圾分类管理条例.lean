import Std

/- 《松原市生活垃圾分类管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
-/

namespace LocalLaw.«吉林省».«松原市».«松原市生活垃圾分类管理条例»

/- 原文
第三十四条　本条例中下列用语的含义：
（一）生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、法规规定视为生活垃圾的固体废物。
工业固体废物、建筑垃圾、农业固体废物、危险废物等固体废物管理按照国家和本市有关规定执行。
（二）再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或部分使用价值，经过回收、加工处理，能够使其重新获得使用价值的各种废弃物。包括废旧金属、报废电子产品、报废机电设备及其零部件、废造纸原料、废轻化工原料、废玻璃等；
（三）可回收物，是指适宜回收和资源化利用的生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等；
（四）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括废药品、废杀虫剂、废油漆、废矿物油、消毒剂、溶剂及其包装物，废胶片、废像纸、废荧光灯管、废含汞温度计和血压计、废铅蓄电池、废镍镉电池和氧化汞电池以及电子类危险废物等；
（五）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括食品加工、饮食服务、集体供餐等产生的食物残余物、废弃食用油脂等餐厨垃圾，居民日常生活产生的食材废料、剩菜剩饭等家庭厨余垃圾，以及农贸市场、农产品批发市场产生的蔬菜瓜果皮等其他厨余垃圾；
（六）其他垃圾，是指除可回收物、有害垃圾和厨余垃圾之外的其他生活垃圾，包括脏污衣物、旧毛巾、污染的餐巾纸、卫生间废纸、破碎陶瓷碗、笔、胶带、烟蒂、厨余垃圾袋、带有塑料内衬的纸张纸盒等；
（七）大件垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的，重量超过5公斤或者体积超过0.2立方米或者长度超过1米，且整体性强、需要拆解处理的废旧家具及其他生活废弃物。
-/

/- 第三十四条第七项。日常生活或其服务活动产生的生活废弃物，须整体性强、需要拆解，且重量逾5公斤、体积逾0.2立方米或长度逾1米三者至少具一，才归入大件垃圾 -/
def bulkyWaste (fromDailyLifeOrServices cohesive needsDismantling : Prop)
    (weightGrams volumeCubicCentimetres lengthMillimetres : Rat) : Prop :=
  fromDailyLifeOrServices ∧ cohesive ∧ needsDismantling ∧
    (5000 < weightGrams ∨ 200000 < volumeCubicCentimetres ∨ 1000 < lengthMillimetres)

theorem bulkyWasteOfLengthOverOneMetre (fromDailyLifeOrServices cohesive needsDismantling : Prop)
    (weightGrams volumeCubicCentimetres lengthMillimetres : Rat)
    (hOrigin : fromDailyLifeOrServices) (hCohesion : cohesive) (hDismantling : needsDismantling)
    (hLength : 1000 < lengthMillimetres) :
    bulkyWaste fromDailyLifeOrServices cohesive needsDismantling
      weightGrams volumeCubicCentimetres lengthMillimetres :=
  ⟨hOrigin, hCohesion, hDismantling, Or.inr (Or.inr hLength)⟩

example : bulkyWaste True True True 4900 199000 1001 := by unfold bulkyWaste; decide
example : ¬ bulkyWaste True True True 5000 200000 1000 := by unfold bulkyWaste; decide
example : ¬ bulkyWaste True True False 6000 300000 1200 := by unfold bulkyWaste; decide

end LocalLaw.«吉林省».«松原市».«松原市生活垃圾分类管理条例»
