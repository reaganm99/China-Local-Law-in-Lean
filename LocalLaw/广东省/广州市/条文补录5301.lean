import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第二十二条（节选）　当事人一方或者双方为在粤港澳大湾区内地九市设立登记的港资、澳资企业，在本市进行仲裁活动的，可以约定以广州为仲裁地，也可以约定以香港特别行政区、澳门特别行政区为仲裁地。
两条可选路径核对
-/
def check_30f6a0731878_22 : Rule := ⟨"当事人一方或者双方为在粤港澳大湾区内地九市设立登记的港资、澳资企业，在本市进行仲裁活动的，", "约定以广州为仲裁地", "约定以香港特别行政区、澳门特别行政区为仲裁地"⟩
theorem rule_30f6a0731878_22 (e : Evidence) (choice : Selection) :
    review check_30f6a0731878_22 e choice = .available ↔ fitsOption check_30f6a0731878_22 e choice :=
  review_iff check_30f6a0731878_22 e choice
example : tests check_30f6a0731878_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第五十一条（节选）　职务科技成果的完成人和参加人自行创办企业转化该项成果的，科技成果权属人可以依法约定在该企业中享有的股权或者出资比例，也可以依法以技术转让方式取得技术转让收入。
两条可选路径核对
-/
def check_49c462488d24_51 : Rule := ⟨"职务科技成果的完成人和参加人自行创办企业转化该项成果的，科技成果权属人", "依法约定在该企业中享有的股权或者出资比例", "依法以技术转让方式取得技术转让收入"⟩
theorem rule_49c462488d24_51 (e : Evidence) (choice : Selection) :
    review check_49c462488d24_51 e choice = .available ↔ fitsOption check_49c462488d24_51 e choice :=
  review_iff check_49c462488d24_51 e choice
example : tests check_49c462488d24_51 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第十九条（节选）　常务委员会审议有关委员会提出的代表议案处理审议结果报告或者审查意见报告，可以表决通过，也可以作出决议、决定。
两条可选路径核对
-/
def check_9fcdfb0695fa_19 : Rule := ⟨"常务委员会审议有关委员会提出的代表议案处理审议结果报告或者审查意见报告，", "表决通过", "作出决议、决定"⟩
theorem rule_9fcdfb0695fa_19 (e : Evidence) (choice : Selection) :
    review check_9fcdfb0695fa_19 e choice = .available ↔ fitsOption check_9fcdfb0695fa_19 e choice :=
  review_iff check_9fcdfb0695fa_19 e choice
example : tests check_9fcdfb0695fa_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第五十九条（节选）　地方性法规案的起草、论证和评估，可以邀请相关领域的专家参与，也可以委托有关专家、教学科研单位、社会组织等起草、论证或者评估。
两条可选路径核对
-/
def check_c864b564e634_59 : Rule := ⟨"地方性法规案的起草、论证和评估，", "邀请相关领域的专家参与", "委托有关专家、教学科研单位、社会组织等起草、论证或者评估"⟩
theorem rule_c864b564e634_59 (e : Evidence) (choice : Selection) :
    review check_c864b564e634_59 e choice = .available ↔ fitsOption check_c864b564e634_59 e choice :=
  review_iff check_c864b564e634_59 e choice
example : tests check_c864b564e634_59 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第二十四条（节选）　上述形式可以分别设置，也可以混合设置。
两条可选路径核对
-/
def check_9d783a2744d0_24 : Rule := ⟨"上述形式", "分别设置", "混合设置"⟩
theorem rule_9d783a2744d0_24 (e : Evidence) (choice : Selection) :
    review check_9d783a2744d0_24 e choice = .available ↔ fitsOption check_9d783a2744d0_24 e choice :=
  review_iff check_9d783a2744d0_24 e choice
example : tests check_9d783a2744d0_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
