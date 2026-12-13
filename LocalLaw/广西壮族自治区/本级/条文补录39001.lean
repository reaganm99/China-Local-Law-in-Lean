import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第七条（节选）　自治区从政策、项目、资金等方面支持北海银滩的生态环境保护。
地方服务对象、资金分配和明列政策事项
-/
-- 限自治区对生态环境保护的支持类型。第一项取「北海银滩」这类主体或条件，第二项取「政策」这类对应事项。
def listedPair_a758dd9a3a8e_7 (scope item : String) : Bool :=
  (["北海银滩"] : List String).contains scope && (["政策", "项目", "资金"] : List String).contains item
theorem rule_a758dd9a3a8e_7 (s i : String) :
    listedPair_a758dd9a3a8e_7 s i = true ↔ s ∈ (["北海银滩"] : List String) ∧ i ∈ (["政策", "项目", "资金"] : List String) := by
  simp only [listedPair_a758dd9a3a8e_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a758dd9a3a8e_7 "北海银滩" "政策" = true := by decide
example : listedPair_a758dd9a3a8e_7 "北海银滩" "资金" = true := by decide
example : listedPair_a758dd9a3a8e_7 "北海银滩" "未列事项" = false := by decide
example : listedPair_a758dd9a3a8e_7 "未列对象" "资金" = false := by decide

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第四十七条（节选）　农村老年人不承担公益事业的筹资、筹劳任务以及各种社会集资。
地方服务对象、资金分配和明列政策事项
-/
-- 前两项限公益事业，判定不承担的任务。第一项取「农村老年人」这类主体或条件，第二项取「筹资」这类对应事项。
def listedPair_d3d3cafba063_47 (scope item : String) : Bool :=
  (["农村老年人"] : List String).contains scope && (["筹资", "筹劳", "社会集资"] : List String).contains item
theorem rule_d3d3cafba063_47 (s i : String) :
    listedPair_d3d3cafba063_47 s i = true ↔ s ∈ (["农村老年人"] : List String) ∧ i ∈ (["筹资", "筹劳", "社会集资"] : List String) := by
  simp only [listedPair_d3d3cafba063_47, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d3d3cafba063_47 "农村老年人" "筹资" = true := by decide
example : listedPair_d3d3cafba063_47 "农村老年人" "社会集资" = true := by decide
example : listedPair_d3d3cafba063_47 "农村老年人" "未列事项" = false := by decide
example : listedPair_d3d3cafba063_47 "未列对象" "社会集资" = false := by decide

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第五条（节选）　自治区在政策、项目、资金、技术等方面支持骑楼街区的保护和建设。
地方服务对象、资金分配和明列政策事项
-/
-- 核对自治区支持保护和建设的事项。第一项取「骑楼街区」这类主体或条件，第二项取「政策」这类对应事项。
def listedPair_224adb9e9170_5 (scope item : String) : Bool :=
  (["骑楼街区"] : List String).contains scope && (["政策", "项目", "资金", "技术"] : List String).contains item
theorem rule_224adb9e9170_5 (s i : String) :
    listedPair_224adb9e9170_5 s i = true ↔ s ∈ (["骑楼街区"] : List String) ∧ i ∈ (["政策", "项目", "资金", "技术"] : List String) := by
  simp only [listedPair_224adb9e9170_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_224adb9e9170_5 "骑楼街区" "政策" = true := by decide
example : listedPair_224adb9e9170_5 "骑楼街区" "技术" = true := by decide
example : listedPair_224adb9e9170_5 "骑楼街区" "未列事项" = false := by decide
example : listedPair_224adb9e9170_5 "未列对象" "技术" = false := by decide

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第三十二条（节选）　使用排筏、橡皮船或者摩托艇等从事载客活动的，其管理办法由设区的市制定。
地方服务对象、资金分配和明列政策事项
-/
-- 限从事载客活动的管理办法制定权限。第一项取「排筏」这类主体或条件，第二项取「设区的市」这类对应事项。
def listedPair_df6a4cf76645_32 (scope item : String) : Bool :=
  (["排筏", "橡皮船", "摩托艇"] : List String).contains scope && (["设区的市"] : List String).contains item
theorem rule_df6a4cf76645_32 (s i : String) :
    listedPair_df6a4cf76645_32 s i = true ↔ s ∈ (["排筏", "橡皮船", "摩托艇"] : List String) ∧ i ∈ (["设区的市"] : List String) := by
  simp only [listedPair_df6a4cf76645_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_df6a4cf76645_32 "排筏" "设区的市" = true := by decide
example : listedPair_df6a4cf76645_32 "摩托艇" "设区的市" = true := by decide
example : listedPair_df6a4cf76645_32 "排筏" "未列事项" = false := by decide
example : listedPair_df6a4cf76645_32 "未列对象" "设区的市" = false := by decide

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二十三条（节选）　支持科技型中小企业和高新技术企业创新发展，加强对"瞪羚""独角兽"等企业的政策和资金支持，引育核心技术能力突出、集成创新能力强的创新型领军企业。
地方服务对象、资金分配和明列政策事项
-/
-- 核对支持对象和政策方向。第一项取「科技型中小企业」这类主体或条件，第二项取「创新发展」这类对应事项。
def listedPair_54b7a84fb807_23 (scope item : String) : Bool :=
  (["科技型中小企业", "高新技术企业"] : List String).contains scope && (["创新发展"] : List String).contains item
theorem rule_54b7a84fb807_23 (s i : String) :
    listedPair_54b7a84fb807_23 s i = true ↔ s ∈ (["科技型中小企业", "高新技术企业"] : List String) ∧ i ∈ (["创新发展"] : List String) := by
  simp only [listedPair_54b7a84fb807_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_54b7a84fb807_23 "科技型中小企业" "创新发展" = true := by decide
example : listedPair_54b7a84fb807_23 "高新技术企业" "创新发展" = true := by decide
example : listedPair_54b7a84fb807_23 "科技型中小企业" "未列事项" = false := by decide
example : listedPair_54b7a84fb807_23 "未列对象" "创新发展" = false := by decide

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第三十四条（节选）　邮政普遍服务以外的邮件、快件的损失赔偿适用有关民事法律的规定。
地方服务对象、资金分配和明列政策事项
-/
-- 限邮政普遍服务以外的损失赔偿所适用依据。第一项取「邮件」这类主体或条件，第二项取「民事法律」这类对应事项。
def listedPair_395b168e7eb3_34 (scope item : String) : Bool :=
  (["邮件", "快件"] : List String).contains scope && (["民事法律"] : List String).contains item
theorem rule_395b168e7eb3_34 (s i : String) :
    listedPair_395b168e7eb3_34 s i = true ↔ s ∈ (["邮件", "快件"] : List String) ∧ i ∈ (["民事法律"] : List String) := by
  simp only [listedPair_395b168e7eb3_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_395b168e7eb3_34 "邮件" "民事法律" = true := by decide
example : listedPair_395b168e7eb3_34 "快件" "民事法律" = true := by decide
example : listedPair_395b168e7eb3_34 "邮件" "未列事项" = false := by decide
example : listedPair_395b168e7eb3_34 "未列对象" "民事法律" = false := by decide

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四十二条（节选）　基于非物质文化遗产所产生的著作权、商标权等知识产权，依法予以保护。
地方服务对象、资金分配和明列政策事项
-/
-- 核对以该遗产为基础产生的并受法律保护的权利类型。第一项取「非物质文化遗产」这类主体或条件，第二项取「著作权」这类对应事项。
def listedPair_f7666d3403b1_42 (scope item : String) : Bool :=
  (["非物质文化遗产"] : List String).contains scope && (["著作权", "商标权"] : List String).contains item
theorem rule_f7666d3403b1_42 (s i : String) :
    listedPair_f7666d3403b1_42 s i = true ↔ s ∈ (["非物质文化遗产"] : List String) ∧ i ∈ (["著作权", "商标权"] : List String) := by
  simp only [listedPair_f7666d3403b1_42, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f7666d3403b1_42 "非物质文化遗产" "著作权" = true := by decide
example : listedPair_f7666d3403b1_42 "非物质文化遗产" "商标权" = true := by decide
example : listedPair_f7666d3403b1_42 "非物质文化遗产" "未列事项" = false := by decide
example : listedPair_f7666d3403b1_42 "未列对象" "商标权" = false := by decide

end LocalLaw.Supplement
