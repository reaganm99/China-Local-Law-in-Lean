import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第三十条（节选）　通信、广播、电视部门在试鸣前五日发布公告。
条文明列的对象与对应事项
-/
-- 仅核对本条公开试鸣公告的发布主体和法定时间文字，不换算日期。第一项取「通信」这类主体或条件，第二项取「试鸣前五日发布公告」这类对应事项。
def listedPair_06ea8b6e57bf_30 (scope item : String) : Bool :=
  (["通信", "广播", "电视"] : List String).contains scope && (["试鸣前五日发布公告"] : List String).contains item
theorem rule_06ea8b6e57bf_30 (s i : String) :
    listedPair_06ea8b6e57bf_30 s i = true ↔ s ∈ (["通信", "广播", "电视"] : List String) ∧ i ∈ (["试鸣前五日发布公告"] : List String) := by
  simp only [listedPair_06ea8b6e57bf_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_06ea8b6e57bf_30 "通信" "试鸣前五日发布公告" = true := by decide
example : listedPair_06ea8b6e57bf_30 "电视" "试鸣前五日发布公告" = true := by decide
example : listedPair_06ea8b6e57bf_30 "通信" "未列事项" = false := by decide
example : listedPair_06ea8b6e57bf_30 "未列对象" "试鸣前五日发布公告" = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第三十五条（节选）　平时由各主管部门组织、培训和管理，
条文明列的对象与对应事项
-/
-- 仅核对各主管部门对群众防空组织的平时职责。第一项取「各主管部门」这类主体或条件，第二项取「组织」这类对应事项。
def listedPair_06ea8b6e57bf_35 (scope item : String) : Bool :=
  (["各主管部门"] : List String).contains scope && (["组织", "培训", "管理"] : List String).contains item
theorem rule_06ea8b6e57bf_35 (s i : String) :
    listedPair_06ea8b6e57bf_35 s i = true ↔ s ∈ (["各主管部门"] : List String) ∧ i ∈ (["组织", "培训", "管理"] : List String) := by
  simp only [listedPair_06ea8b6e57bf_35, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_06ea8b6e57bf_35 "各主管部门" "组织" = true := by decide
example : listedPair_06ea8b6e57bf_35 "各主管部门" "管理" = true := by decide
example : listedPair_06ea8b6e57bf_35 "各主管部门" "未列事项" = false := by decide
example : listedPair_06ea8b6e57bf_35 "未列对象" "管理" = false := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文节选
第四十九条（节选）　本办法中的民用建筑是指住宅、旅馆、招待所、商店、大专院校教学楼和办公、科研、医疗用房等。
条文明列的对象与对应事项
-/
-- 仅译本条民用建筑定义的前五项，其他用房另计。第一项取「民用建筑」这类主体或条件，第二项取「住宅」这类对应事项。
def listedPair_06ea8b6e57bf_49 (scope item : String) : Bool :=
  (["民用建筑"] : List String).contains scope && (["住宅", "旅馆", "招待所", "商店", "大专院校教学楼"] : List String).contains item
theorem rule_06ea8b6e57bf_49 (s i : String) :
    listedPair_06ea8b6e57bf_49 s i = true ↔ s ∈ (["民用建筑"] : List String) ∧ i ∈ (["住宅", "旅馆", "招待所", "商店", "大专院校教学楼"] : List String) := by
  simp only [listedPair_06ea8b6e57bf_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_06ea8b6e57bf_49 "民用建筑" "住宅" = true := by decide
example : listedPair_06ea8b6e57bf_49 "民用建筑" "大专院校教学楼" = true := by decide
example : listedPair_06ea8b6e57bf_49 "民用建筑" "未列事项" = false := by decide
example : listedPair_06ea8b6e57bf_49 "未列对象" "大专院校教学楼" = false := by decide

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第十二条（节选）　维护国家政权安全和制度安全。
条文明列的对象与对应事项
-/
-- 仅核对该条末句的两项法定目标。第一项取「维护」这类主体或条件，第二项取「国家政权安全」这类对应事项。
def listedPair_c64de994d8bc_12 (scope item : String) : Bool :=
  (["维护"] : List String).contains scope && (["国家政权安全", "制度安全"] : List String).contains item
theorem rule_c64de994d8bc_12 (s i : String) :
    listedPair_c64de994d8bc_12 s i = true ↔ s ∈ (["维护"] : List String) ∧ i ∈ (["国家政权安全", "制度安全"] : List String) := by
  simp only [listedPair_c64de994d8bc_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c64de994d8bc_12 "维护" "国家政权安全" = true := by decide
example : listedPair_c64de994d8bc_12 "维护" "制度安全" = true := by decide
example : listedPair_c64de994d8bc_12 "维护" "未列事项" = false := by decide
example : listedPair_c64de994d8bc_12 "未列对象" "制度安全" = false := by decide

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第二十三条（节选）　自治区加强生物安全风险防控和治理体系建设，建立健全生物安全风险监测预警和调查评估、信息共享和发布、应急管理和监督检查等制度，
条文明列的对象与对应事项
-/
-- 只核对自治区须建立健全的生物安全风险治理制度类别。第一项取「自治区」这类主体或条件，第二项取「调查评估」这类对应事项。
def listedPair_c64de994d8bc_23 (scope item : String) : Bool :=
  (["自治区"] : List String).contains scope && (["调查评估", "信息共享和发布", "应急管理", "监督检查"] : List String).contains item
theorem rule_c64de994d8bc_23 (s i : String) :
    listedPair_c64de994d8bc_23 s i = true ↔ s ∈ (["自治区"] : List String) ∧ i ∈ (["调查评估", "信息共享和发布", "应急管理", "监督检查"] : List String) := by
  simp only [listedPair_c64de994d8bc_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c64de994d8bc_23 "自治区" "调查评估" = true := by decide
example : listedPair_c64de994d8bc_23 "自治区" "监督检查" = true := by decide
example : listedPair_c64de994d8bc_23 "自治区" "未列事项" = false := by decide
example : listedPair_c64de994d8bc_23 "未列对象" "监督检查" = false := by decide

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第二十八条（节选）　建立由当地人民政府牵头，出入境边防检查（公安边境管理）、国家安全等部门参加的边境地区联防共治和定期联系协调机制，
条文明列的对象与对应事项
-/
-- 仅译本条当地政府牵头的两类协调机制。第一项取「当地人民政府」这类主体或条件，第二项取「联防共治」这类对应事项。
def listedPair_80f33d97f99c_28 (scope item : String) : Bool :=
  (["当地人民政府"] : List String).contains scope && (["联防共治", "定期联系协调"] : List String).contains item
theorem rule_80f33d97f99c_28 (s i : String) :
    listedPair_80f33d97f99c_28 s i = true ↔ s ∈ (["当地人民政府"] : List String) ∧ i ∈ (["联防共治", "定期联系协调"] : List String) := by
  simp only [listedPair_80f33d97f99c_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_80f33d97f99c_28 "当地人民政府" "联防共治" = true := by decide
example : listedPair_80f33d97f99c_28 "当地人民政府" "定期联系协调" = true := by decide
example : listedPair_80f33d97f99c_28 "当地人民政府" "未列事项" = false := by decide
example : listedPair_80f33d97f99c_28 "未列对象" "定期联系协调" = false := by decide

end LocalLaw.Supplement
