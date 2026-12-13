import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第四十二条（节选）　自贸试验区与"一带一路"沿线国家开展海关、检验检疫、认证认可、标准计量等方面的合作与交流，探索与"一带一路"沿线国家开展贸易供应链安全与便利合作，逐步实现信息互换、标准互认、执法互助。
行政主体与所列义务或权限的对应范围
-/
-- 限与一带一路沿线国家开展合作交流的列举领域。第一项取「自贸试验区」这类主体或条件，第二项取「海关」这类对应事项。
def listedPair_614625c854e5_42 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["海关", "检验检疫", "认证认可", "标准计量"] : List String).contains item
theorem rule_614625c854e5_42 (s i : String) :
    listedPair_614625c854e5_42 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["海关", "检验检疫", "认证认可", "标准计量"] : List String) := by
  simp only [listedPair_614625c854e5_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_614625c854e5_42 "自贸试验区" "海关" = true := by decide
example : listedPair_614625c854e5_42 "自贸试验区" "标准计量" = true := by decide
example : listedPair_614625c854e5_42 "自贸试验区" "未列事项" = false := by decide
example : listedPair_614625c854e5_42 "未列对象" "标准计量" = false := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第二十五条（节选）　公路养护应当按照技术规范和操作规程作业，保证公路路基稳定，路面平整，桥隧构造物和附属设施完好。
行政主体与所列义务或权限的对应范围
-/
-- 只列公路养护须保证的两项结果。第一项取「公路养护」这类主体或条件，第二项取「公路路基稳定」这类对应事项。
def listedPair_d932bb9df816_25 (scope item : String) : Bool :=
  (["公路养护"] : List String).contains scope && (["公路路基稳定", "路面平整"] : List String).contains item
theorem rule_d932bb9df816_25 (s i : String) :
    listedPair_d932bb9df816_25 s i = true ↔ s ∈ (["公路养护"] : List String) ∧ i ∈ (["公路路基稳定", "路面平整"] : List String) := by
  simp only [listedPair_d932bb9df816_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d932bb9df816_25 "公路养护" "公路路基稳定" = true := by decide
example : listedPair_d932bb9df816_25 "公路养护" "路面平整" = true := by decide
example : listedPair_d932bb9df816_25 "公路养护" "未列事项" = false := by decide
example : listedPair_d932bb9df816_25 "未列对象" "路面平整" = false := by decide

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第十六条（节选）　学校以及承担学生军事训练的单位，应当针对不同年龄段的学生科学制定军事训练方案、军事体验方案，建立安全制度，制定安全预案，防止事故发生。
行政主体与所列义务或权限的对应范围
-/
-- 仅译对学生的安全保护义务。第一项取「学校」这类主体或条件，第二项取「建立安全制度」这类对应事项。
def listedPair_828322b7f24b_16 (scope item : String) : Bool :=
  (["学校", "承担学生军事训练的单位"] : List String).contains scope && (["建立安全制度", "制定安全预案", "防止事故发生"] : List String).contains item
theorem rule_828322b7f24b_16 (s i : String) :
    listedPair_828322b7f24b_16 s i = true ↔ s ∈ (["学校", "承担学生军事训练的单位"] : List String) ∧ i ∈ (["建立安全制度", "制定安全预案", "防止事故发生"] : List String) := by
  simp only [listedPair_828322b7f24b_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_828322b7f24b_16 "学校" "建立安全制度" = true := by decide
example : listedPair_828322b7f24b_16 "承担学生军事训练的单位" "防止事故发生" = true := by decide
example : listedPair_828322b7f24b_16 "学校" "未列事项" = false := by decide
example : listedPair_828322b7f24b_16 "未列对象" "防止事故发生" = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第一条（节选）　为了实施《中华人民共和国动物防疫法》，结合本省实际，制定本办法。
行政主体与所列义务或权限的对应范围
-/
-- 只列本省实施办法的制定目的与地方依据。第一项取「制定本办法」这类主体或条件，第二项取「实施《中华人民共和国动物防疫法》」这类对应事项。
def listedPair_ea4629deffd2_1 (scope item : String) : Bool :=
  (["制定本办法"] : List String).contains scope && (["实施《中华人民共和国动物防疫法》", "结合本省实际"] : List String).contains item
theorem rule_ea4629deffd2_1 (s i : String) :
    listedPair_ea4629deffd2_1 s i = true ↔ s ∈ (["制定本办法"] : List String) ∧ i ∈ (["实施《中华人民共和国动物防疫法》", "结合本省实际"] : List String) := by
  simp only [listedPair_ea4629deffd2_1, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ea4629deffd2_1 "制定本办法" "实施《中华人民共和国动物防疫法》" = true := by decide
example : listedPair_ea4629deffd2_1 "制定本办法" "结合本省实际" = true := by decide
example : listedPair_ea4629deffd2_1 "制定本办法" "未列事项" = false := by decide
example : listedPair_ea4629deffd2_1 "未列对象" "结合本省实际" = false := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第九十一条（节选）　军事建设工程、抢险救灾工程、农民自建低层住宅以及其他临时性建筑，不适用本条例。
行政主体与所列义务或权限的对应范围
-/
-- 核对本条所列不适用范围。第一项取「军事建设工程」这类主体或条件，第二项取「不适用本条例」这类对应事项。
def listedPair_942a65b11222_91 (scope item : String) : Bool :=
  (["军事建设工程", "抢险救灾工程", "农民自建低层住宅", "其他临时性建筑"] : List String).contains scope && (["不适用本条例"] : List String).contains item
theorem rule_942a65b11222_91 (s i : String) :
    listedPair_942a65b11222_91 s i = true ↔ s ∈ (["军事建设工程", "抢险救灾工程", "农民自建低层住宅", "其他临时性建筑"] : List String) ∧ i ∈ (["不适用本条例"] : List String) := by
  simp only [listedPair_942a65b11222_91, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_942a65b11222_91 "军事建设工程" "不适用本条例" = true := by decide
example : listedPair_942a65b11222_91 "其他临时性建筑" "不适用本条例" = true := by decide
example : listedPair_942a65b11222_91 "军事建设工程" "未列事项" = false := by decide
example : listedPair_942a65b11222_91 "未列对象" "不适用本条例" = false := by decide

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第十四条（节选）　放射性物质和射线装置应当按照国家标准设置放射性标识和中文警示说明。
行政主体与所列义务或权限的对应范围
-/
-- 首句要求按国家标准设置的标识和说明。第一项取「放射性物质」这类主体或条件，第二项取「放射性标识」这类对应事项。
def listedPair_66410aa3f088_14 (scope item : String) : Bool :=
  (["放射性物质", "射线装置"] : List String).contains scope && (["放射性标识", "中文警示说明"] : List String).contains item
theorem rule_66410aa3f088_14 (s i : String) :
    listedPair_66410aa3f088_14 s i = true ↔ s ∈ (["放射性物质", "射线装置"] : List String) ∧ i ∈ (["放射性标识", "中文警示说明"] : List String) := by
  simp only [listedPair_66410aa3f088_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_66410aa3f088_14 "放射性物质" "放射性标识" = true := by decide
example : listedPair_66410aa3f088_14 "射线装置" "中文警示说明" = true := by decide
example : listedPair_66410aa3f088_14 "放射性物质" "未列事项" = false := by decide
example : listedPair_66410aa3f088_14 "未列对象" "中文警示说明" = false := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第二十二条（节选）　林业植物及其产品的加工经营单位或者个人，应当将产品来源、产地检疫或者调运检疫等相关信息资料，向当地县级林检机构备案。
行政主体与所列义务或权限的对应范围
-/
-- 限林业植物及其产品的加工经营者向当地县级林检机构备案的资料类别。第一项取「单位」这类主体或条件，第二项取「产品来源」这类对应事项。
def listedPair_c71534bd0c83_22 (scope item : String) : Bool :=
  (["单位", "个人"] : List String).contains scope && (["产品来源", "产地检疫", "调运检疫"] : List String).contains item
theorem rule_c71534bd0c83_22 (s i : String) :
    listedPair_c71534bd0c83_22 s i = true ↔ s ∈ (["单位", "个人"] : List String) ∧ i ∈ (["产品来源", "产地检疫", "调运检疫"] : List String) := by
  simp only [listedPair_c71534bd0c83_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c71534bd0c83_22 "单位" "产品来源" = true := by decide
example : listedPair_c71534bd0c83_22 "个人" "调运检疫" = true := by decide
example : listedPair_c71534bd0c83_22 "单位" "未列事项" = false := by decide
example : listedPair_c71534bd0c83_22 "未列对象" "调运检疫" = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第十三条（节选）　专职人民武装干部应当从符合任职条件的军队转业军官、人民武装学校毕业学员、退伍军人、民兵干部中选配。
行政主体与所列义务或权限的对应范围
-/
-- 限符合任职条件的人员，年龄规定另计。第一项取「专职人民武装干部」这类主体或条件，第二项取「军队转业军官」这类对应事项。
def listedPair_44d0d7093bf8_13 (scope item : String) : Bool :=
  (["专职人民武装干部"] : List String).contains scope && (["军队转业军官", "人民武装学校毕业学员", "退伍军人", "民兵干部"] : List String).contains item
theorem rule_44d0d7093bf8_13 (s i : String) :
    listedPair_44d0d7093bf8_13 s i = true ↔ s ∈ (["专职人民武装干部"] : List String) ∧ i ∈ (["军队转业军官", "人民武装学校毕业学员", "退伍军人", "民兵干部"] : List String) := by
  simp only [listedPair_44d0d7093bf8_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_13 "专职人民武装干部" "军队转业军官" = true := by decide
example : listedPair_44d0d7093bf8_13 "专职人民武装干部" "民兵干部" = true := by decide
example : listedPair_44d0d7093bf8_13 "专职人民武装干部" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_13 "未列对象" "民兵干部" = false := by decide

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第二十二条（节选）　民兵、预备役人员的政治教育，以国防教育为重点，进行民兵性质任务、优良传统、爱国主义、革命英雄主义、形势战备和法制教育，增强国防观念，自觉履行兵役义务。
行政主体与所列义务或权限的对应范围
-/
-- 核对两类人员政治教育的法定重点。第一项取「民兵」这类主体或条件，第二项取「国防教育」这类对应事项。
def listedPair_44d0d7093bf8_22 (scope item : String) : Bool :=
  (["民兵", "预备役人员"] : List String).contains scope && (["国防教育"] : List String).contains item
theorem rule_44d0d7093bf8_22 (s i : String) :
    listedPair_44d0d7093bf8_22 s i = true ↔ s ∈ (["民兵", "预备役人员"] : List String) ∧ i ∈ (["国防教育"] : List String) := by
  simp only [listedPair_44d0d7093bf8_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d0d7093bf8_22 "民兵" "国防教育" = true := by decide
example : listedPair_44d0d7093bf8_22 "预备役人员" "国防教育" = true := by decide
example : listedPair_44d0d7093bf8_22 "民兵" "未列事项" = false := by decide
example : listedPair_44d0d7093bf8_22 "未列对象" "国防教育" = false := by decide

end LocalLaw.Supplement
