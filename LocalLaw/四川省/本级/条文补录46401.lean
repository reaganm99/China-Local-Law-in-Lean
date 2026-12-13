import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第七条（节选）　本省与相关省、自治区、直辖市开展信息沟通和工作协作，
条文明列的对象与对应事项
-/
-- 本条规定四川与相关省级地区的两类协作事项，仅列合作地域类型。第一项取「省」这类主体或条件，第二项取「信息沟通」这类对应事项。
def listedPair_2734ba00ba2a_7 (scope item : String) : Bool :=
  (["省", "自治区", "直辖市"] : List String).contains scope && (["信息沟通", "工作协作"] : List String).contains item
theorem rule_2734ba00ba2a_7 (s i : String) :
    listedPair_2734ba00ba2a_7 s i = true ↔ s ∈ (["省", "自治区", "直辖市"] : List String) ∧ i ∈ (["信息沟通", "工作协作"] : List String) := by
  simp only [listedPair_2734ba00ba2a_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2734ba00ba2a_7 "省" "信息沟通" = true := by decide
example : listedPair_2734ba00ba2a_7 "直辖市" "工作协作" = true := by decide
example : listedPair_2734ba00ba2a_7 "省" "未列事项" = false := by decide
example : listedPair_2734ba00ba2a_7 "未列对象" "工作协作" = false := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第八条（节选）　按照属地责任、部门责任、单位责任以及领导责任和岗位责任划分，建立反恐怖主义工作领导机构、成员单位、工作联系单位以及其他有关单位职责明确、层级清晰、协同高效的责任体系。
条文明列的对象与对应事项
-/
-- 仅核对本条责任制的五类划分。第一项取「责任体系」这类主体或条件，第二项取「属地责任」这类对应事项。
def listedPair_2734ba00ba2a_8 (scope item : String) : Bool :=
  (["责任体系"] : List String).contains scope && (["属地责任", "部门责任", "单位责任", "领导责任", "岗位责任"] : List String).contains item
theorem rule_2734ba00ba2a_8 (s i : String) :
    listedPair_2734ba00ba2a_8 s i = true ↔ s ∈ (["责任体系"] : List String) ∧ i ∈ (["属地责任", "部门责任", "单位责任", "领导责任", "岗位责任"] : List String) := by
  simp only [listedPair_2734ba00ba2a_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2734ba00ba2a_8 "责任体系" "属地责任" = true := by decide
example : listedPair_2734ba00ba2a_8 "责任体系" "岗位责任" = true := by decide
example : listedPair_2734ba00ba2a_8 "责任体系" "未列事项" = false := by decide
example : listedPair_2734ba00ba2a_8 "未列对象" "岗位责任" = false := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第四十六条（节选）　森林防火专用车辆按照国家有关执法执勤车辆管理的规定配备，
条文明列的对象与对应事项
-/
-- 仅核对森林防火专用车辆配备应遵循的制度。第一项取「森林防火专用车辆」这类主体或条件，第二项取「国家有关执法执勤车辆管理的规定」这类对应事项。
def listedPair_b96fa3783d71_46 (scope item : String) : Bool :=
  (["森林防火专用车辆"] : List String).contains scope && (["国家有关执法执勤车辆管理的规定"] : List String).contains item
theorem rule_b96fa3783d71_46 (s i : String) :
    listedPair_b96fa3783d71_46 s i = true ↔ s ∈ (["森林防火专用车辆"] : List String) ∧ i ∈ (["国家有关执法执勤车辆管理的规定"] : List String) := by
  simp only [listedPair_b96fa3783d71_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b96fa3783d71_46 "森林防火专用车辆" "国家有关执法执勤车辆管理的规定" = true := by decide
example : listedPair_b96fa3783d71_46 "森林防火专用车辆" "国家有关执法执勤车辆管理的规定" = true := by decide
example : listedPair_b96fa3783d71_46 "森林防火专用车辆" "未列事项" = false := by decide
example : listedPair_b96fa3783d71_46 "未列对象" "国家有关执法执勤车辆管理的规定" = false := by decide

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第六十二条（节选）　本条例所称病媒生物是指能够将病原体从人或者其他动物传播给人的鼠、蚊、蝇、蟑等有害生物。
条文明列的对象与对应事项
-/
-- 仅译原文列举的四类名称，定义中的传播能力须由外部确认。第一项取「病媒生物」这类主体或条件，第二项取「鼠」这类对应事项。
def listedPair_8e0aa98900ac_62 (scope item : String) : Bool :=
  (["病媒生物"] : List String).contains scope && (["鼠", "蚊", "蝇", "蟑"] : List String).contains item
theorem rule_8e0aa98900ac_62 (s i : String) :
    listedPair_8e0aa98900ac_62 s i = true ↔ s ∈ (["病媒生物"] : List String) ∧ i ∈ (["鼠", "蚊", "蝇", "蟑"] : List String) := by
  simp only [listedPair_8e0aa98900ac_62, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8e0aa98900ac_62 "病媒生物" "鼠" = true := by decide
example : listedPair_8e0aa98900ac_62 "病媒生物" "蟑" = true := by decide
example : listedPair_8e0aa98900ac_62 "病媒生物" "未列事项" = false := by decide
example : listedPair_8e0aa98900ac_62 "未列对象" "蟑" = false := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第七条（节选）　向国外提供蚕品种资源，应当按国家关于种质资源对外交流的规定办理。
条文明列的对象与对应事项
-/
-- 只译对外提供时的规范依据，前句引进情形另计。第一项取「向国外提供蚕品种资源」这类主体或条件，第二项取「国家关于种质资源对外交流的规定」这类对应事项。
def listedPair_d25c6b33b03c_7 (scope item : String) : Bool :=
  (["向国外提供蚕品种资源"] : List String).contains scope && (["国家关于种质资源对外交流的规定"] : List String).contains item
theorem rule_d25c6b33b03c_7 (s i : String) :
    listedPair_d25c6b33b03c_7 s i = true ↔ s ∈ (["向国外提供蚕品种资源"] : List String) ∧ i ∈ (["国家关于种质资源对外交流的规定"] : List String) := by
  simp only [listedPair_d25c6b33b03c_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d25c6b33b03c_7 "向国外提供蚕品种资源" "国家关于种质资源对外交流的规定" = true := by decide
example : listedPair_d25c6b33b03c_7 "向国外提供蚕品种资源" "国家关于种质资源对外交流的规定" = true := by decide
example : listedPair_d25c6b33b03c_7 "向国外提供蚕品种资源" "未列事项" = false := by decide
example : listedPair_d25c6b33b03c_7 "未列对象" "国家关于种质资源对外交流的规定" = false := by decide

end LocalLaw.Supplement
