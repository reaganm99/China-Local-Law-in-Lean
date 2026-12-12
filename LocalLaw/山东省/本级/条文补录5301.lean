import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第四十六条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照本规则规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_54d1c01650ec_46 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照本规则规定的程序另行提名、确定候选人"⟩
theorem rule_54d1c01650ec_46 (e : Evidence) (choice : Selection) :
    review check_54d1c01650ec_46 e choice = .available ↔ fitsOption check_54d1c01650ec_46 e choice :=
  review_iff check_54d1c01650ec_46 e choice
example : tests check_54d1c01650ec_46 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第十九条（节选）　选区可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
两条可选路径核对
-/
def check_1e09e07284c3_19 : Rule := ⟨"选区", "按居住状况划分", "按生产单位、事业单位、工作单位划分"⟩
theorem rule_1e09e07284c3_19 (e : Evidence) (choice : Selection) :
    review check_1e09e07284c3_19 e choice = .available ↔ fitsOption check_1e09e07284c3_19 e choice :=
  review_iff check_1e09e07284c3_19 e choice
example : tests check_1e09e07284c3_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第五十七条（节选）　（三）补选时，代表候选人的名额可以多于应选代表的名额，也可以同应选代表的名额相等；
两条可选路径核对
-/
def check_1e09e07284c3_57 : Rule := ⟨"（三）补选时，代表候选人的名额", "多于应选代表的名额", "同应选代表的名额相等"⟩
theorem rule_1e09e07284c3_57 (e : Evidence) (choice : Selection) :
    review check_1e09e07284c3_57 e choice = .available ↔ fitsOption check_1e09e07284c3_57 e choice :=
  review_iff check_1e09e07284c3_57 e choice
example : tests check_1e09e07284c3_57 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第三十一条（节选）　被征收人对补偿决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
两条可选路径核对
-/
def check_344b89e5164a_31 : Rule := ⟨"被征收人对补偿决定不服的，", "依法申请行政复议", "依法提起行政诉讼"⟩
theorem rule_344b89e5164a_31 (e : Evidence) (choice : Selection) :
    review check_344b89e5164a_31 e choice = .available ↔ fitsOption check_344b89e5164a_31 e choice :=
  review_iff check_344b89e5164a_31 e choice
example : tests check_344b89e5164a_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第三十二条（节选）　因农村土地承包经营产生纠纷或者土地承包经营当事人的权益受到侵害的，当事人可以向有管辖权的农村土地承包仲裁机构申请仲裁，也可以直接向人民法院起诉。
两条可选路径核对
-/
def check_8d42223c7d3d_32 : Rule := ⟨"因农村土地承包经营产生纠纷或者土地承包经营当事人的权益受到侵害的，当事人", "向有管辖权的农村土地承包仲裁机构申请仲裁", "直接向人民法院起诉"⟩
theorem rule_8d42223c7d3d_32 (e : Evidence) (choice : Selection) :
    review check_8d42223c7d3d_32 e choice = .available ↔ fitsOption check_8d42223c7d3d_32 e choice :=
  review_iff check_8d42223c7d3d_32 e choice
example : tests check_8d42223c7d3d_32 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第二十六条（节选）　业主大会会议可以采用集体讨论的形式，也可以采用书面征求意见或者互联网征求意见的形式。
两条可选路径核对
-/
def check_4a45af942e52_26 : Rule := ⟨"业主大会会议", "采用集体讨论的形式", "采用书面征求意见或者互联网征求意见的形式"⟩
theorem rule_4a45af942e52_26 (e : Evidence) (choice : Selection) :
    review check_4a45af942e52_26 e choice = .available ↔ fitsOption check_4a45af942e52_26 e choice :=
  review_iff check_4a45af942e52_26 e choice
example : tests check_4a45af942e52_26 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第四十条（节选）　种子使用者因种子质量问题或者因种子标签和使用说明标注的内容不真实，而遭受损失的，可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿。
两条可选路径核对
-/
def check_d9e5e12fe0d8_40 : Rule := ⟨"种子使用者因种子质量问题或者因种子标签和使用说明标注的内容不真实，而遭受损失的，", "向出售种子的经营者要求赔偿", "向种子生产者或者其他经营者要求赔偿"⟩
theorem rule_d9e5e12fe0d8_40 (e : Evidence) (choice : Selection) :
    review check_d9e5e12fe0d8_40 e choice = .available ↔ fitsOption check_d9e5e12fe0d8_40 e choice :=
  review_iff check_d9e5e12fe0d8_40 e choice
example : tests check_d9e5e12fe0d8_40 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第十二条（节选）　县级以上人民政府财政部门实施财政监督，可以在被监督主体的业务场所进行，也可以将有关资料调至指定地点。
两条可选路径核对
-/
def check_cd437c1825a7_12 : Rule := ⟨"县级以上人民政府财政部门实施财政监督，", "在被监督主体的业务场所进行", "将有关资料调至指定地点"⟩
theorem rule_cd437c1825a7_12 (e : Evidence) (choice : Selection) :
    review check_cd437c1825a7_12 e choice = .available ↔ fitsOption check_cd437c1825a7_12 e choice :=
  review_iff check_cd437c1825a7_12 e choice
example : tests check_cd437c1825a7_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
