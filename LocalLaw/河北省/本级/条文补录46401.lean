import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第二条（节选）　本条例所称人民防空工程，是指包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等需要而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室。
条文明列的对象与对应事项
-/
-- 仅译独立修建和结合地面建筑修建的两类设施，须分别满足所列目的与使用限定，并非所有地下建筑均符合。第一项取「人民防空工程」这类主体或条件，第二项取「地下防护建筑」这类对应事项。
def listedPair_a0f76a8a81c4_2 (scope item : String) : Bool :=
  (["人民防空工程"] : List String).contains scope && (["地下防护建筑", "地下室"] : List String).contains item
theorem rule_a0f76a8a81c4_2 (s i : String) :
    listedPair_a0f76a8a81c4_2 s i = true ↔ s ∈ (["人民防空工程"] : List String) ∧ i ∈ (["地下防护建筑", "地下室"] : List String) := by
  simp only [listedPair_a0f76a8a81c4_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a0f76a8a81c4_2 "人民防空工程" "地下防护建筑" = true := by decide
example : listedPair_a0f76a8a81c4_2 "人民防空工程" "地下室" = true := by decide
example : listedPair_a0f76a8a81c4_2 "人民防空工程" "未列事项" = false := by decide
example : listedPair_a0f76a8a81c4_2 "未列对象" "地下室" = false := by decide

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第十七条（节选）　从事动物病原微生物活动的实验室应当符合生物安全国家标准和要求，严格遵守实验室技术规范和操作规程，
条文明列的对象与对应事项
-/
-- 仅核对适用的规范类别，技术内容和履行事实另核。第一项取「从事动物病原微生物活动的实验室」这类主体或条件，第二项取「生物安全国家标准和要求」这类对应事项。
def listedPair_91cccdceef71_17 (scope item : String) : Bool :=
  (["从事动物病原微生物活动的实验室"] : List String).contains scope && (["生物安全国家标准和要求", "实验室技术规范", "操作规程"] : List String).contains item
theorem rule_91cccdceef71_17 (s i : String) :
    listedPair_91cccdceef71_17 s i = true ↔ s ∈ (["从事动物病原微生物活动的实验室"] : List String) ∧ i ∈ (["生物安全国家标准和要求", "实验室技术规范", "操作规程"] : List String) := by
  simp only [listedPair_91cccdceef71_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_91cccdceef71_17 "从事动物病原微生物活动的实验室" "生物安全国家标准和要求" = true := by decide
example : listedPair_91cccdceef71_17 "从事动物病原微生物活动的实验室" "操作规程" = true := by decide
example : listedPair_91cccdceef71_17 "从事动物病原微生物活动的实验室" "未列事项" = false := by decide
example : listedPair_91cccdceef71_17 "未列对象" "操作规程" = false := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第三条（节选）　民兵是中国共产党领导下的不脱离生产的群众武装组织，是国家武装力量的组成部分，是中国人民解放军的助手和后备力量。
条文明列的对象与对应事项
-/
-- 仅核对本条对民兵与中国人民解放军关系的两项表述。第一项取「民兵」这类主体或条件，第二项取「助手」这类对应事项。
def listedPair_7b8bcce6671f_3 (scope item : String) : Bool :=
  (["民兵"] : List String).contains scope && (["助手", "后备力量"] : List String).contains item
theorem rule_7b8bcce6671f_3 (s i : String) :
    listedPair_7b8bcce6671f_3 s i = true ↔ s ∈ (["民兵"] : List String) ∧ i ∈ (["助手", "后备力量"] : List String) := by
  simp only [listedPair_7b8bcce6671f_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7b8bcce6671f_3 "民兵" "助手" = true := by decide
example : listedPair_7b8bcce6671f_3 "民兵" "后备力量" = true := by decide
example : listedPair_7b8bcce6671f_3 "民兵" "未列事项" = false := by decide
example : listedPair_7b8bcce6671f_3 "未列对象" "后备力量" = false := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第二十一条（节选）　禁止违反规定开具麻醉药品、精神药品的处方或者使用证明。
条文明列的对象与对应事项
-/
-- 两类药品均不得违反规定开具所列两类文书，未违反开具规定的情形不在本句判断中。第一项取「麻醉药品」这类主体或条件，第二项取「处方」这类对应事项。
def listedPair_4797477adf6c_21 (scope item : String) : Bool :=
  (["麻醉药品", "精神药品"] : List String).contains scope && (["处方", "使用证明"] : List String).contains item
theorem rule_4797477adf6c_21 (s i : String) :
    listedPair_4797477adf6c_21 s i = true ↔ s ∈ (["麻醉药品", "精神药品"] : List String) ∧ i ∈ (["处方", "使用证明"] : List String) := by
  simp only [listedPair_4797477adf6c_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4797477adf6c_21 "麻醉药品" "处方" = true := by decide
example : listedPair_4797477adf6c_21 "精神药品" "使用证明" = true := by decide
example : listedPair_4797477adf6c_21 "麻醉药品" "未列事项" = false := by decide
example : listedPair_4797477adf6c_21 "未列对象" "使用证明" = false := by decide

end LocalLaw.Supplement
