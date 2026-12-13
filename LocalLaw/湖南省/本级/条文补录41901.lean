import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第十九条（节选）　禁止在地质遗迹保护区内进行采石、取土、采矿、放牧、砍伐、采砂、
地方条文中可独立核对的职责、事项和对象
-/
-- 明列的区内禁止活动。第一项取「地质遗迹保护区」这类主体或条件，第二项取「采石」这类对应事项。
def listedPair_d18d4c4b1a83_19 (scope item : String) : Bool :=
  (["地质遗迹保护区"] : List String).contains scope && (["采石", "取土", "采矿", "放牧", "砍伐", "采砂"] : List String).contains item
theorem rule_d18d4c4b1a83_19 (s i : String) :
    listedPair_d18d4c4b1a83_19 s i = true ↔ s ∈ (["地质遗迹保护区"] : List String) ∧ i ∈ (["采石", "取土", "采矿", "放牧", "砍伐", "采砂"] : List String) := by
  simp only [listedPair_d18d4c4b1a83_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d18d4c4b1a83_19 "地质遗迹保护区" "采石" = true := by decide
example : listedPair_d18d4c4b1a83_19 "地质遗迹保护区" "采砂" = true := by decide
example : listedPair_d18d4c4b1a83_19 "地质遗迹保护区" "未列事项" = false := by decide
example : listedPair_d18d4c4b1a83_19 "未列对象" "采砂" = false := by decide

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第三条（节选）　国防教育的基本内容包括国防理论、国防历史、国防法律法规、国防形势与任务、
地方条文中可独立核对的职责、事项和对象
-/
-- 基本教育内容中的部分事项。第一项取「国防教育」这类主体或条件，第二项取「国防理论」这类对应事项。
def listedPair_6a3d19fac669_3 (scope item : String) : Bool :=
  (["国防教育"] : List String).contains scope && (["国防理论", "国防历史", "国防法律法规", "国防形势与任务"] : List String).contains item
theorem rule_6a3d19fac669_3 (s i : String) :
    listedPair_6a3d19fac669_3 s i = true ↔ s ∈ (["国防教育"] : List String) ∧ i ∈ (["国防理论", "国防历史", "国防法律法规", "国防形势与任务"] : List String) := by
  simp only [listedPair_6a3d19fac669_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6a3d19fac669_3 "国防教育" "国防理论" = true := by decide
example : listedPair_6a3d19fac669_3 "国防教育" "国防形势与任务" = true := by decide
example : listedPair_6a3d19fac669_3 "国防教育" "未列事项" = false := by decide
example : listedPair_6a3d19fac669_3 "未列对象" "国防形势与任务" = false := by decide

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第三条（节选）　本条例所称红色资源，是指新民主主义革命以来，包括新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设时期、新时代中国特色社会主义时期，
地方条文中可独立核对的职责、事项和对象
-/
-- 定义列举的时期范围，不单凭年代认定资源。第一项取「红色资源」这类主体或条件，第二项取「新民主主义革命时期」这类对应事项。
def listedPair_01b09441d620_3 (scope item : String) : Bool :=
  (["红色资源"] : List String).contains scope && (["新民主主义革命时期", "社会主义革命和建设时期", "改革开放和社会主义现代化建设时期", "新时代中国特色社会主义时期"] : List String).contains item
theorem rule_01b09441d620_3 (s i : String) :
    listedPair_01b09441d620_3 s i = true ↔ s ∈ (["红色资源"] : List String) ∧ i ∈ (["新民主主义革命时期", "社会主义革命和建设时期", "改革开放和社会主义现代化建设时期", "新时代中国特色社会主义时期"] : List String) := by
  simp only [listedPair_01b09441d620_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_01b09441d620_3 "红色资源" "新民主主义革命时期" = true := by decide
example : listedPair_01b09441d620_3 "红色资源" "新时代中国特色社会主义时期" = true := by decide
example : listedPair_01b09441d620_3 "红色资源" "未列事项" = false := by decide
example : listedPair_01b09441d620_3 "未列对象" "新时代中国特色社会主义时期" = false := by decide

end LocalLaw.Supplement
