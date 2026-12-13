import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第二十三条（节选）　三江并流遗产地的保护管理经费及基础设施建设经费，通过政府投入、民间投资、社会捐助、国际援助、门票收入等多种渠道筹集，专款专用。
地方机构、程序依据及政策事项
-/
-- 三江并流遗产地的经费筹集渠道。第一项取「保护管理经费」这类主体或条件，第二项取「政府投入」这类对应事项。
def listedPair_66a9e790836c_23 (scope item : String) : Bool :=
  (["保护管理经费", "基础设施建设经费"] : List String).contains scope && (["政府投入", "民间投资", "社会捐助", "国际援助", "门票收入"] : List String).contains item
theorem rule_66a9e790836c_23 (s i : String) :
    listedPair_66a9e790836c_23 s i = true ↔ s ∈ (["保护管理经费", "基础设施建设经费"] : List String) ∧ i ∈ (["政府投入", "民间投资", "社会捐助", "国际援助", "门票收入"] : List String) := by
  simp only [listedPair_66a9e790836c_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_66a9e790836c_23 "保护管理经费" "政府投入" = true := by decide
example : listedPair_66a9e790836c_23 "基础设施建设经费" "门票收入" = true := by decide
example : listedPair_66a9e790836c_23 "保护管理经费" "未列事项" = false := by decide
example : listedPair_66a9e790836c_23 "未列对象" "门票收入" = false := by decide

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第三条（节选）　本条例所称中医药，是包括汉族和少数民族医药在内的我国各民族医药的统称，是反映中华民族对生命、健康和疾病的认识，具有悠久历史传统和独特理论及技术方法的医药学体系。
地方机构、程序依据及政策事项
-/
-- 定义包括的医药来源。第一项取「中医药」这类主体或条件，第二项取「汉族」这类对应事项。
def listedPair_e0158d0e7f7b_3 (scope item : String) : Bool :=
  (["中医药"] : List String).contains scope && (["汉族", "少数民族"] : List String).contains item
theorem rule_e0158d0e7f7b_3 (s i : String) :
    listedPair_e0158d0e7f7b_3 s i = true ↔ s ∈ (["中医药"] : List String) ∧ i ∈ (["汉族", "少数民族"] : List String) := by
  simp only [listedPair_e0158d0e7f7b_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e0158d0e7f7b_3 "中医药" "汉族" = true := by decide
example : listedPair_e0158d0e7f7b_3 "中医药" "少数民族" = true := by decide
example : listedPair_e0158d0e7f7b_3 "中医药" "未列事项" = false := by decide
example : listedPair_e0158d0e7f7b_3 "未列对象" "少数民族" = false := by decide

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第五十四条（节选）　本条例也适用于民族自治地方以外的民族乡和其他少数民族聚居地方。
地方机构、程序依据及政策事项
-/
-- 扩展适用的地区及位置限定。第一项取「民族乡」这类主体或条件，第二项取「民族自治地方以外」这类对应事项。
def listedPair_7a5747c9611a_54 (scope item : String) : Bool :=
  (["民族乡", "其他少数民族聚居地方"] : List String).contains scope && (["民族自治地方以外"] : List String).contains item
theorem rule_7a5747c9611a_54 (s i : String) :
    listedPair_7a5747c9611a_54 s i = true ↔ s ∈ (["民族乡", "其他少数民族聚居地方"] : List String) ∧ i ∈ (["民族自治地方以外"] : List String) := by
  simp only [listedPair_7a5747c9611a_54, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7a5747c9611a_54 "民族乡" "民族自治地方以外" = true := by decide
example : listedPair_7a5747c9611a_54 "其他少数民族聚居地方" "民族自治地方以外" = true := by decide
example : listedPair_7a5747c9611a_54 "民族乡" "未列事项" = false := by decide
example : listedPair_7a5747c9611a_54 "未列对象" "民族自治地方以外" = false := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文节选
第十四条（节选）　招聘警务辅助人员，同等条件下优先聘用烈士、因公牺牲人民警察和警务辅助人员的配偶、子女，退役军人，退出国家综合性消防救援队伍的救援人员，见义勇为人员等。
地方机构、程序依据及政策事项
-/
-- 招聘警务辅助人员时同等条件下优先的部分对象。第一项取「退役军人」这类主体或条件，第二项取「优先聘用」这类对应事项。
def listedPair_78a7762085a8_14 (scope item : String) : Bool :=
  (["退役军人", "见义勇为人员"] : List String).contains scope && (["优先聘用"] : List String).contains item
theorem rule_78a7762085a8_14 (s i : String) :
    listedPair_78a7762085a8_14 s i = true ↔ s ∈ (["退役军人", "见义勇为人员"] : List String) ∧ i ∈ (["优先聘用"] : List String) := by
  simp only [listedPair_78a7762085a8_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_78a7762085a8_14 "退役军人" "优先聘用" = true := by decide
example : listedPair_78a7762085a8_14 "见义勇为人员" "优先聘用" = true := by decide
example : listedPair_78a7762085a8_14 "退役军人" "未列事项" = false := by decide
example : listedPair_78a7762085a8_14 "未列对象" "优先聘用" = false := by decide

end LocalLaw.Supplement
