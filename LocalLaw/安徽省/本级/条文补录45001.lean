import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第二十一条（节选）　各种易燃、易爆、剧毒、强腐蚀和放射性等危险物品的试验、生产、使用、运输和贮存，应当有安全防护和紧急处置措施。
地方民生与行业管理的明确范围及对应职责
-/
-- 限原文危险物品相关活动应具备的两类措施。第一项取「试验」这类主体或条件，第二项取「安全防护」这类对应事项。
def listedPair_4c8391f57392_21 (scope item : String) : Bool :=
  (["试验", "生产", "使用", "运输", "贮存"] : List String).contains scope && (["安全防护", "紧急处置"] : List String).contains item
theorem rule_4c8391f57392_21 (s i : String) :
    listedPair_4c8391f57392_21 s i = true ↔ s ∈ (["试验", "生产", "使用", "运输", "贮存"] : List String) ∧ i ∈ (["安全防护", "紧急处置"] : List String) := by
  simp only [listedPair_4c8391f57392_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4c8391f57392_21 "试验" "安全防护" = true := by decide
example : listedPair_4c8391f57392_21 "贮存" "紧急处置" = true := by decide
example : listedPair_4c8391f57392_21 "试验" "未列事项" = false := by decide
example : listedPair_4c8391f57392_21 "未列对象" "紧急处置" = false := by decide

/- 《安徽省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cfe918f4821
原文节选
第三十六条（节选）　人民防空通信、警报设备设施、疏散地、掩蔽场所平时应当为抢险救灾等应急管理服务。
地方民生与行业管理的明确范围及对应职责
-/
-- 限条文所列设施和场所的平时公益服务。第一项取「平时」这类主体或条件，第二项取「抢险救灾」这类对应事项。
def listedPair_13a30ea78c84_36 (scope item : String) : Bool :=
  (["平时"] : List String).contains scope && (["抢险救灾", "应急管理"] : List String).contains item
theorem rule_13a30ea78c84_36 (s i : String) :
    listedPair_13a30ea78c84_36 s i = true ↔ s ∈ (["平时"] : List String) ∧ i ∈ (["抢险救灾", "应急管理"] : List String) := by
  simp only [listedPair_13a30ea78c84_36, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_13a30ea78c84_36 "平时" "抢险救灾" = true := by decide
example : listedPair_13a30ea78c84_36 "平时" "应急管理" = true := by decide
example : listedPair_13a30ea78c84_36 "平时" "未列事项" = false := by decide
example : listedPair_13a30ea78c84_36 "未列对象" "应急管理" = false := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第三十一条（节选）　禁止在食品中添加罂粟壳、罂粟籽、罂粟苗、大麻籽、大麻苗等毒品原植物及其制品。
地方民生与行业管理的明确范围及对应职责
-/
-- 只核对禁止添加条列原植物及其制品的范围。第一项取「食品」这类主体或条件，第二项取「毒品原植物」这类对应事项。
def listedPair_5438c35b5889_31 (scope item : String) : Bool :=
  (["食品"] : List String).contains scope && (["毒品原植物", "制品"] : List String).contains item
theorem rule_5438c35b5889_31 (s i : String) :
    listedPair_5438c35b5889_31 s i = true ↔ s ∈ (["食品"] : List String) ∧ i ∈ (["毒品原植物", "制品"] : List String) := by
  simp only [listedPair_5438c35b5889_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5438c35b5889_31 "食品" "毒品原植物" = true := by decide
example : listedPair_5438c35b5889_31 "食品" "制品" = true := by decide
example : listedPair_5438c35b5889_31 "食品" "未列事项" = false := by decide
example : listedPair_5438c35b5889_31 "未列对象" "制品" = false := by decide

end LocalLaw.Supplement
