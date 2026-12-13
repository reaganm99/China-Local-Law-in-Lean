import Std

/- 《抚顺市城市市容管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f8d1c33978
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市城市市容管理条例»

/- 原文
第三十三条　违反本条例第十二条、第十四条、第二十三条第一款规定的，由城市市容行政主管部门责令限期改正，并按照下列规定处罚：
（一）擅自变更、修饰或者未按照批准的要求变更、修饰临街建筑物、构筑物外部立面的，按照违法变更、修饰立面面积每平米处以1000元罚款；
（二）施工工地未按照规定设置围挡的，按照应当设置围挡长度每延长米处以100元罚款；废水、泥浆随意排放的，按照污染面积每平方米处以500元罚款；工程竣工后未在规定期限拆除临时建筑物、构筑物，清理平整场地的，处以1万以上3万元以下罚款；
（三）擅自设置或者未按照批准的要求设置户外广告的，按照擅自设置广告版面面积每平方米处以200元罚款。
-/

/- 第二项第三分句。竣工后未按期拆除临时建构筑物并清理平整场地的罚款闭区间为一万至三万元 -/
def postCompletionFineInRange (yuan : Nat) : Prop :=
  10000 ≤ yuan ∧ yuan ≤ 30000

theorem constructionFineIncludesEndpoints :
    postCompletionFineInRange 10000 ∧ postCompletionFineInRange 30000 := by
  unfold postCompletionFineInRange
  decide

example : postCompletionFineInRange 20000 := by unfold postCompletionFineInRange; decide
example : ¬ postCompletionFineInRange 30001 := by unfold postCompletionFineInRange; decide

/- 原文
第三十四条　违反本条例第十三条第（四）项、第（五）项、第十六条、第十七条、第十八条、第十九条第三款、第二十三条第二款、第二十五条规定的，由城市市容行政主管部门责令限期改正；逾期不改正的，由城市市容行政主管部门按照下列规定处罚；有本条第（一）项、第（二）项情形，拒不改正的，可以予以没收；有本条第（三）项、第（五）项、第（六）项、第（八）项情形的，可以扣押与违法行为相关的
物品、工具或者车辆：
（一）在居住区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜的，每头（只）处以50元罚款；
（二）在户外屠宰禽类的，每只处以50元罚款；屠宰畜类的，每头（只）处以500元罚款；
（三）擅自占用城市道路、广场、步行街、游园以及其他公共场地举办节庆、文体、宣传等大型活动或者设置设施、堆放物品的，按照占地面积每平方米处以200元罚款；
（四）集贸市场未按照规定的时间、地点和范围经营或者环境不整洁、经营设施不完好的，对市场开办单位处以1000元罚款；
（五）临街的经营者超出其经营场所的门窗、外墙、场地界线摆卖、展示商品和进行经营、作业活动的，按照超出面积每平方米处以200元罚款；
（六）在露天公共停车场所和其他公共空地内停放、展示预售车辆的，对预售车辆停放者处以每辆1000元罚款；
（七）户外广告设施陈旧、破损、到期、失去使用价值未整修或者拆除的，按照广告版面面积每平方米处以100元罚款；
（八）擅自或者未按照批准的地点、要求和时限在城市道路、桥梁、建筑物、构筑物以及其他设施或者户外公共场所设置标志、悬挂标语等宣传物品的，处以500元罚款。
-/

/- 第三项和首段所列处罚前置程序。对应擅自占用情形的面积计罚以已责令限期改正、且逾期未改正为前提 -/
def publicSpaceOccupationFine (orderedCorrection overdueUncorrected : Bool)
    (squareMetres : Nat) : Option Nat :=
  if orderedCorrection && overdueUncorrected then some (200 * squareMetres) else none

theorem publicSpaceFineAfterCorrectionDeadline (squareMetres : Nat) :
    publicSpaceOccupationFine true true squareMetres = some (200 * squareMetres) ∧
    publicSpaceOccupationFine true false squareMetres = none := ⟨rfl, rfl⟩

example : publicSpaceOccupationFine true true 5 = some 1000 := rfl
example : publicSpaceOccupationFine false true 5 = none := rfl

end LocalLaw.«辽宁省».«抚顺市».«抚顺市城市市容管理条例»
