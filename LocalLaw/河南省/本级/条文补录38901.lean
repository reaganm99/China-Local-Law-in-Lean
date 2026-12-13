import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第二十一条（节选）　中原农谷应当以市场和商业化成果为导向，以种子、种苗、种畜（禽）为重点，构建商业育种体系，培育优质高产、资源高效、环境友好、营养强化的突破性新品种。
地方职责、权利范围及政策适用事项
-/
-- 仅核对明列的产业发展重点。第一项取「中原农谷」这类主体或条件，第二项取「种子」这类对应事项。
def listedPair_1fe9cc259ca2_21 (scope item : String) : Bool :=
  (["中原农谷"] : List String).contains scope && (["种子", "种苗", "种畜（禽）"] : List String).contains item
theorem rule_1fe9cc259ca2_21 (s i : String) :
    listedPair_1fe9cc259ca2_21 s i = true ↔ s ∈ (["中原农谷"] : List String) ∧ i ∈ (["种子", "种苗", "种畜（禽）"] : List String) := by
  simp only [listedPair_1fe9cc259ca2_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1fe9cc259ca2_21 "中原农谷" "种子" = true := by decide
example : listedPair_1fe9cc259ca2_21 "中原农谷" "种畜（禽）" = true := by decide
example : listedPair_1fe9cc259ca2_21 "中原农谷" "未列事项" = false := by decide
example : listedPair_1fe9cc259ca2_21 "未列对象" "种畜（禽）" = false := by decide

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二十四条（节选）　根据省高级人民法院院长或者主任会议提出的撤职案，决定撤销省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员的职务。
地方职责、权利范围及政策适用事项
-/
-- 限就省高级人民法院职务提出撤职案的主体及职务，不处理其他法院。第一项取「省高级人民法院院长」这类主体或条件，第二项取「副院长」这类对应事项。
def listedPair_a3d9d05d8c08_24 (scope item : String) : Bool :=
  (["省高级人民法院院长", "主任会议"] : List String).contains scope && (["副院长", "审判委员会委员", "庭长", "副庭长", "审判员"] : List String).contains item
theorem rule_a3d9d05d8c08_24 (s i : String) :
    listedPair_a3d9d05d8c08_24 s i = true ↔ s ∈ (["省高级人民法院院长", "主任会议"] : List String) ∧ i ∈ (["副院长", "审判委员会委员", "庭长", "副庭长", "审判员"] : List String) := by
  simp only [listedPair_a3d9d05d8c08_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a3d9d05d8c08_24 "省高级人民法院院长" "副院长" = true := by decide
example : listedPair_a3d9d05d8c08_24 "主任会议" "审判员" = true := by decide
example : listedPair_a3d9d05d8c08_24 "省高级人民法院院长" "未列事项" = false := by decide
example : listedPair_a3d9d05d8c08_24 "未列对象" "审判员" = false := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第三十九条（节选）　供电企业和用电人根据用电需求、电网发展专项规划和供电网络布局，协商确定电源接入点。
地方职责、权利范围及政策适用事项
-/
-- 核对双方协商确定电源接入点的依据。第一项取「供电企业」这类主体或条件，第二项取「用电需求」这类对应事项。
def listedPair_257d9f1ff3e6_39 (scope item : String) : Bool :=
  (["供电企业", "用电人"] : List String).contains scope && (["用电需求", "电网发展专项规划", "供电网络布局"] : List String).contains item
theorem rule_257d9f1ff3e6_39 (s i : String) :
    listedPair_257d9f1ff3e6_39 s i = true ↔ s ∈ (["供电企业", "用电人"] : List String) ∧ i ∈ (["用电需求", "电网发展专项规划", "供电网络布局"] : List String) := by
  simp only [listedPair_257d9f1ff3e6_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_257d9f1ff3e6_39 "供电企业" "用电需求" = true := by decide
example : listedPair_257d9f1ff3e6_39 "用电人" "供电网络布局" = true := by decide
example : listedPair_257d9f1ff3e6_39 "供电企业" "未列事项" = false := by decide
example : listedPair_257d9f1ff3e6_39 "未列对象" "供电网络布局" = false := by decide

end LocalLaw.Supplement
