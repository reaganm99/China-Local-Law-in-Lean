import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第三条（节选）　预防、制止违法犯罪和治安事故，维护公共安全的活动。
条文明列的对象与对应事项
-/
-- 只核对本条公共安全技术防范的任务与对象，不据此作产品认定。第一项取「预防」这类主体或条件，第二项取「违法犯罪」这类对应事项。
def listedPair_4291c2ce2b84_3 (scope item : String) : Bool :=
  (["预防", "制止"] : List String).contains scope && (["违法犯罪", "治安事故"] : List String).contains item
theorem rule_4291c2ce2b84_3 (s i : String) :
    listedPair_4291c2ce2b84_3 s i = true ↔ s ∈ (["预防", "制止"] : List String) ∧ i ∈ (["违法犯罪", "治安事故"] : List String) := by
  simp only [listedPair_4291c2ce2b84_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4291c2ce2b84_3 "预防" "违法犯罪" = true := by decide
example : listedPair_4291c2ce2b84_3 "制止" "治安事故" = true := by decide
example : listedPair_4291c2ce2b84_3 "预防" "未列事项" = false := by decide
example : listedPair_4291c2ce2b84_3 "未列对象" "治安事故" = false := by decide

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第三十九条（节选）　本条例所称实验动物相关产品，是指使用实验动物制作的细胞、血液及其制品、组织和器官等，以及用于实验动物的饲料、垫料、笼器具等材料。
条文明列的对象与对应事项
-/
-- 仅译本条第二款为实验动物所用材料的三个明列类别，不判断使用条件。第一项取「实验动物相关产品」这类主体或条件，第二项取「饲料」这类对应事项。
def listedPair_ba49bb382bdf_39 (scope item : String) : Bool :=
  (["实验动物相关产品"] : List String).contains scope && (["饲料", "垫料", "笼器具"] : List String).contains item
theorem rule_ba49bb382bdf_39 (s i : String) :
    listedPair_ba49bb382bdf_39 s i = true ↔ s ∈ (["实验动物相关产品"] : List String) ∧ i ∈ (["饲料", "垫料", "笼器具"] : List String) := by
  simp only [listedPair_ba49bb382bdf_39, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ba49bb382bdf_39 "实验动物相关产品" "饲料" = true := by decide
example : listedPair_ba49bb382bdf_39 "实验动物相关产品" "笼器具" = true := by decide
example : listedPair_ba49bb382bdf_39 "实验动物相关产品" "未列事项" = false := by decide
example : listedPair_ba49bb382bdf_39 "未列对象" "笼器具" = false := by decide

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第二十三条（节选）　对血液检测不合格者，也应当发给《无偿献血证》，献血者只享受献血量等量免费用血。
条文明列的对象与对应事项
-/
-- 仅译非固定采血点场景下所列发证义务和等量免费用血待遇，其他待遇不在此列。第一项取「血液检测不合格者」这类主体或条件，第二项取「发给《无偿献血证》」这类对应事项。
def listedPair_0bad8bc0616e_23 (scope item : String) : Bool :=
  (["血液检测不合格者"] : List String).contains scope && (["发给《无偿献血证》", "献血量等量免费用血"] : List String).contains item
theorem rule_0bad8bc0616e_23 (s i : String) :
    listedPair_0bad8bc0616e_23 s i = true ↔ s ∈ (["血液检测不合格者"] : List String) ∧ i ∈ (["发给《无偿献血证》", "献血量等量免费用血"] : List String) := by
  simp only [listedPair_0bad8bc0616e_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0bad8bc0616e_23 "血液检测不合格者" "发给《无偿献血证》" = true := by decide
example : listedPair_0bad8bc0616e_23 "血液检测不合格者" "献血量等量免费用血" = true := by decide
example : listedPair_0bad8bc0616e_23 "血液检测不合格者" "未列事项" = false := by decide
example : listedPair_0bad8bc0616e_23 "未列对象" "献血量等量免费用血" = false := by decide

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第六条（节选）　军地有关部门、单位依托边防统筹协调机构，
条文明列的对象与对应事项
-/
-- 仅核对条文明列的协作主体及所依托的协调机构。第一项取「军地有关部门」这类主体或条件，第二项取「边防统筹协调机构」这类对应事项。
def listedPair_745591c921d2_6 (scope item : String) : Bool :=
  (["军地有关部门", "单位"] : List String).contains scope && (["边防统筹协调机构"] : List String).contains item
theorem rule_745591c921d2_6 (s i : String) :
    listedPair_745591c921d2_6 s i = true ↔ s ∈ (["军地有关部门", "单位"] : List String) ∧ i ∈ (["边防统筹协调机构"] : List String) := by
  simp only [listedPair_745591c921d2_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_745591c921d2_6 "军地有关部门" "边防统筹协调机构" = true := by decide
example : listedPair_745591c921d2_6 "单位" "边防统筹协调机构" = true := by decide
example : listedPair_745591c921d2_6 "军地有关部门" "未列事项" = false := by decide
example : listedPair_745591c921d2_6 "未列对象" "边防统筹协调机构" = false := by decide

end LocalLaw.Supplement
