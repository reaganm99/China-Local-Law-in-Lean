import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第二十二条（节选）　在科研项目的申报、验收，科研成果的鉴定、评奖，学位论文答辩，发表学术论文，实验教学，检定、检验中涉及实验动物的和以实验动物为生产原料或者载体生产产品的活动，应当符合下列规定：（一）使用合格实验动物；
地方条文的公共服务对象和行政事项
-/
-- 仅译上述活动涉及实验动物时第一项规定的合规要求，合格与否由外部认定。第一项取「科研项目的申报」这类主体或条件，第二项取「使用合格实验动物」这类对应事项。
def listedPair_ba49bb382bdf_22 (scope item : String) : Bool :=
  (["科研项目的申报", "验收", "学位论文答辩", "发表学术论文"] : List String).contains scope && (["使用合格实验动物"] : List String).contains item
theorem rule_ba49bb382bdf_22 (s i : String) :
    listedPair_ba49bb382bdf_22 s i = true ↔ s ∈ (["科研项目的申报", "验收", "学位论文答辩", "发表学术论文"] : List String) ∧ i ∈ (["使用合格实验动物"] : List String) := by
  simp only [listedPair_ba49bb382bdf_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ba49bb382bdf_22 "科研项目的申报" "使用合格实验动物" = true := by decide
example : listedPair_ba49bb382bdf_22 "发表学术论文" "使用合格实验动物" = true := by decide
example : listedPair_ba49bb382bdf_22 "科研项目的申报" "未列事项" = false := by decide
example : listedPair_ba49bb382bdf_22 "未列对象" "使用合格实验动物" = false := by decide

end LocalLaw.Supplement
