import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第十九条（节选）　就业专项资金用于职业介绍、职业培训、职业技能鉴定、公益性岗位、特定就业政策和社会保险等的补贴，小额贷款担保基金和微利项目的小额担保贷款贴息，以及扶持公共就业服务等。
地方制度涉及的职责范围与受益对象
-/
-- 核对就业专项资金所涉补贴事项。第一项取「就业专项资金」这类主体或条件，第二项取「职业介绍」这类对应事项。
def listedPair_c2c340bb3ca0_19 (scope item : String) : Bool :=
  (["就业专项资金"] : List String).contains scope && (["职业介绍", "职业培训", "职业技能鉴定", "公益性岗位", "特定就业政策", "社会保险"] : List String).contains item
theorem rule_c2c340bb3ca0_19 (s i : String) :
    listedPair_c2c340bb3ca0_19 s i = true ↔ s ∈ (["就业专项资金"] : List String) ∧ i ∈ (["职业介绍", "职业培训", "职业技能鉴定", "公益性岗位", "特定就业政策", "社会保险"] : List String) := by
  simp only [listedPair_c2c340bb3ca0_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c2c340bb3ca0_19 "就业专项资金" "职业介绍" = true := by decide
example : listedPair_c2c340bb3ca0_19 "就业专项资金" "社会保险" = true := by decide
example : listedPair_c2c340bb3ca0_19 "就业专项资金" "未列事项" = false := by decide
example : listedPair_c2c340bb3ca0_19 "未列对象" "社会保险" = false := by decide

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第二十六条（节选）　志愿者组织和志愿服务活动的主要经费来源有政府财政支持，依法获得的社会捐赠、资助和其他合法来源。
地方制度涉及的职责范围与受益对象
-/
-- 核对主要经费来源，社会捐赠和资助须依法获得。第一项取「志愿者组织」这类主体或条件，第二项取「政府财政支持」这类对应事项。
def listedPair_4981980315b6_26 (scope item : String) : Bool :=
  (["志愿者组织", "志愿服务活动"] : List String).contains scope && (["政府财政支持", "社会捐赠", "资助"] : List String).contains item
theorem rule_4981980315b6_26 (s i : String) :
    listedPair_4981980315b6_26 s i = true ↔ s ∈ (["志愿者组织", "志愿服务活动"] : List String) ∧ i ∈ (["政府财政支持", "社会捐赠", "资助"] : List String) := by
  simp only [listedPair_4981980315b6_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4981980315b6_26 "志愿者组织" "政府财政支持" = true := by decide
example : listedPair_4981980315b6_26 "志愿服务活动" "资助" = true := by decide
example : listedPair_4981980315b6_26 "志愿者组织" "未列事项" = false := by decide
example : listedPair_4981980315b6_26 "未列对象" "资助" = false := by decide

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第二十六条（节选）　见义勇为人员所获奖金，依法免予征收个人所得税。
地方制度涉及的职责范围与受益对象
-/
-- 限该类奖金依法免征的税种。第一项取「见义勇为人员所获奖金」这类主体或条件，第二项取「个人所得税」这类对应事项。
def listedPair_9964549933cd_26 (scope item : String) : Bool :=
  (["见义勇为人员所获奖金"] : List String).contains scope && (["个人所得税"] : List String).contains item
theorem rule_9964549933cd_26 (s i : String) :
    listedPair_9964549933cd_26 s i = true ↔ s ∈ (["见义勇为人员所获奖金"] : List String) ∧ i ∈ (["个人所得税"] : List String) := by
  simp only [listedPair_9964549933cd_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9964549933cd_26 "见义勇为人员所获奖金" "个人所得税" = true := by decide
example : listedPair_9964549933cd_26 "见义勇为人员所获奖金" "个人所得税" = true := by decide
example : listedPair_9964549933cd_26 "见义勇为人员所获奖金" "未列事项" = false := by decide
example : listedPair_9964549933cd_26 "未列对象" "个人所得税" = false := by decide

end LocalLaw.Supplement
