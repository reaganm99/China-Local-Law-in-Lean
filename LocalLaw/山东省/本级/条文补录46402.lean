import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第二十五条（节选）　从事探矿、采矿、采石、挖砂、采伐林木、设立通信设施等活动和项目建设时，不得危害军事设施安全保密和使用效能。
条文明列的对象与对应事项
-/
-- 只译条文第二句在指定范围内对所列资源利用活动的概括义务。第一项取「探矿」这类主体或条件，第二项取「不得危害军事设施安全保密和使用效能」这类对应事项。
def listedPair_09fa367ed826_25 (scope item : String) : Bool :=
  (["探矿", "采矿", "采石", "挖砂", "采伐林木"] : List String).contains scope && (["不得危害军事设施安全保密和使用效能"] : List String).contains item
theorem rule_09fa367ed826_25 (s i : String) :
    listedPair_09fa367ed826_25 s i = true ↔ s ∈ (["探矿", "采矿", "采石", "挖砂", "采伐林木"] : List String) ∧ i ∈ (["不得危害军事设施安全保密和使用效能"] : List String) := by
  simp only [listedPair_09fa367ed826_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_09fa367ed826_25 "探矿" "不得危害军事设施安全保密和使用效能" = true := by decide
example : listedPair_09fa367ed826_25 "采伐林木" "不得危害军事设施安全保密和使用效能" = true := by decide
example : listedPair_09fa367ed826_25 "探矿" "未列事项" = false := by decide
example : listedPair_09fa367ed826_25 "未列对象" "不得危害军事设施安全保密和使用效能" = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第九条（节选）　城市和重要经济目标是人民防空的防护重点。
条文明列的对象与对应事项
-/
-- 仅核对本条列为人民防空重点或防护重点的两类对象，具体认定另核。第一项取「城市」这类主体或条件，第二项取「人民防空」这类对应事项。
def listedPair_ff7f1656ee46_9 (scope item : String) : Bool :=
  (["城市", "重要经济目标"] : List String).contains scope && (["人民防空"] : List String).contains item
theorem rule_ff7f1656ee46_9 (s i : String) :
    listedPair_ff7f1656ee46_9 s i = true ↔ s ∈ (["城市", "重要经济目标"] : List String) ∧ i ∈ (["人民防空"] : List String) := by
  simp only [listedPair_ff7f1656ee46_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ff7f1656ee46_9 "城市" "人民防空" = true := by decide
example : listedPair_ff7f1656ee46_9 "重要经济目标" "人民防空" = true := by decide
example : listedPair_ff7f1656ee46_9 "城市" "未列事项" = false := by decide
example : listedPair_ff7f1656ee46_9 "未列对象" "人民防空" = false := by decide

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第十三条（节选）　人民防空工程包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室（以下简称防空地下室）。
条文明列的对象与对应事项
-/
-- 仅译满足所列目的的单独修建和结合地面建筑修建的两类设施，其他条件另核。第一项取「人民防空工程」这类主体或条件，第二项取「地下防护建筑」这类对应事项。
def listedPair_ff7f1656ee46_13 (scope item : String) : Bool :=
  (["人民防空工程"] : List String).contains scope && (["地下防护建筑", "地下室"] : List String).contains item
theorem rule_ff7f1656ee46_13 (s i : String) :
    listedPair_ff7f1656ee46_13 s i = true ↔ s ∈ (["人民防空工程"] : List String) ∧ i ∈ (["地下防护建筑", "地下室"] : List String) := by
  simp only [listedPair_ff7f1656ee46_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ff7f1656ee46_13 "人民防空工程" "地下防护建筑" = true := by decide
example : listedPair_ff7f1656ee46_13 "人民防空工程" "地下室" = true := by decide
example : listedPair_ff7f1656ee46_13 "人民防空工程" "未列事项" = false := by decide
example : listedPair_ff7f1656ee46_13 "未列对象" "地下室" = false := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第二十二条（节选）　禁止违反规定开具麻醉药品、精神药品的处方或者使用证明。
条文明列的对象与对应事项
-/
-- 两类药品均不得违反规定开具所列两类文书，未违反开具规定的情形不在本句判断中。第一项取「麻醉药品」这类主体或条件，第二项取「处方」这类对应事项。
def listedPair_6858842852fa_22 (scope item : String) : Bool :=
  (["麻醉药品", "精神药品"] : List String).contains scope && (["处方", "使用证明"] : List String).contains item
theorem rule_6858842852fa_22 (s i : String) :
    listedPair_6858842852fa_22 s i = true ↔ s ∈ (["麻醉药品", "精神药品"] : List String) ∧ i ∈ (["处方", "使用证明"] : List String) := by
  simp only [listedPair_6858842852fa_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6858842852fa_22 "麻醉药品" "处方" = true := by decide
example : listedPair_6858842852fa_22 "精神药品" "使用证明" = true := by decide
example : listedPair_6858842852fa_22 "麻醉药品" "未列事项" = false := by decide
example : listedPair_6858842852fa_22 "未列对象" "使用证明" = false := by decide

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第三十四条（节选）　西海岸新区应当高标准建设军地基础设施，完善军地交通运输网络，
条文明列的对象与对应事项
-/
-- 仅译新区承担的两项基础建设职责。第一项取「西海岸新区」这类主体或条件，第二项取「高标准建设军地基础设施」这类对应事项。
def listedPair_6408202c07ad_34 (scope item : String) : Bool :=
  (["西海岸新区"] : List String).contains scope && (["高标准建设军地基础设施", "完善军地交通运输网络"] : List String).contains item
theorem rule_6408202c07ad_34 (s i : String) :
    listedPair_6408202c07ad_34 s i = true ↔ s ∈ (["西海岸新区"] : List String) ∧ i ∈ (["高标准建设军地基础设施", "完善军地交通运输网络"] : List String) := by
  simp only [listedPair_6408202c07ad_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6408202c07ad_34 "西海岸新区" "高标准建设军地基础设施" = true := by decide
example : listedPair_6408202c07ad_34 "西海岸新区" "完善军地交通运输网络" = true := by decide
example : listedPair_6408202c07ad_34 "西海岸新区" "未列事项" = false := by decide
example : listedPair_6408202c07ad_34 "未列对象" "完善军地交通运输网络" = false := by decide

end LocalLaw.Supplement
