import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第十五条（节选）　单位和个人可以通过承包方式取得林地使用权，也可以通过转包、出租、互换、转让等流转方式取得林地使用权。
两条可选路径核对
-/
def check_4eb250060ce2_15 : Rule := ⟨"单位和个人", "通过承包方式取得林地使用权", "通过转包、出租、互换、转让等流转方式取得林地使用权"⟩
theorem rule_4eb250060ce2_15 (e : Evidence) (choice : Selection) :
    review check_4eb250060ce2_15 e choice = .available ↔ fitsOption check_4eb250060ce2_15 e choice :=
  review_iff check_4eb250060ce2_15 e choice
example : tests check_4eb250060ce2_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第二十七条（节选）　建设工程档案可以由建设单位自行编制，也可以由建设单位委托依法设立的城乡建设档案中介服务机构编制。
两条可选路径核对
-/
def check_acc2d22a4989_27 : Rule := ⟨"建设工程档案", "由建设单位自行编制", "由建设单位委托依法设立的城乡建设档案中介服务机构编制"⟩
theorem rule_acc2d22a4989_27 (e : Evidence) (choice : Selection) :
    review check_acc2d22a4989_27 e choice = .available ↔ fitsOption check_acc2d22a4989_27 e choice :=
  review_iff check_acc2d22a4989_27 e choice
example : tests check_acc2d22a4989_27 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第四十四条（节选）　排名第一的中标候选人放弃中标、因不可抗力不能履行合同、不按照招标文件的要求提交履约保证金，或者被查实存在影响中标结果的违法行为等情形，不符合中标条件的，招标人可以按照评标委员会提出的中标候选人名单排序依次确定其他中标候选人为中标人，也可以重新招标。
两条可选路径核对
-/
def check_c4f65ec0abb4_44 : Rule := ⟨"排名第一的中标候选人放弃中标、因不可抗力不能履行合同、不按照招标文件的要求提交履约保证金，或者被查实存在影响中标结果的违法行为等情形，不符合中标条件的，招标人", "按照评标委员会提出的中标候选人名单排序依次确定其他中标候选人为中标人", "重新招标"⟩
theorem rule_c4f65ec0abb4_44 (e : Evidence) (choice : Selection) :
    review check_c4f65ec0abb4_44 e choice = .available ↔ fitsOption check_c4f65ec0abb4_44 e choice :=
  review_iff check_c4f65ec0abb4_44 e choice
example : tests check_c4f65ec0abb4_44 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第十四条（节选）　烟草专卖行政主管部门在自行或者会同有关部门查处涉烟违法案件时，可以对烟草专卖品的生产、经营、储存场所和运输工具进行烟草专卖检查，也可以在车站、浮桥、收费站、货运站进行烟草专卖检查。
两条可选路径核对
-/
def check_15b5ac0d291c_14 : Rule := ⟨"烟草专卖行政主管部门在自行或者会同有关部门查处涉烟违法案件时，", "对烟草专卖品的生产、经营、储存场所和运输工具进行烟草专卖检查", "在车站、浮桥、收费站、货运站进行烟草专卖检查"⟩
theorem rule_15b5ac0d291c_14 (e : Evidence) (choice : Selection) :
    review check_15b5ac0d291c_14 e choice = .available ↔ fitsOption check_15b5ac0d291c_14 e choice :=
  review_iff check_15b5ac0d291c_14 e choice
example : tests check_15b5ac0d291c_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第四十一条（节选）　业主可以自行管理物业，也可以委托物业服务人管理。
两条可选路径核对
-/
def check_a19fcb1ab656_41 : Rule := ⟨"业主", "自行管理物业", "委托物业服务人管理"⟩
theorem rule_a19fcb1ab656_41 (e : Evidence) (choice : Selection) :
    review check_a19fcb1ab656_41 e choice = .available ↔ fitsOption check_a19fcb1ab656_41 e choice :=
  review_iff check_a19fcb1ab656_41 e choice
example : tests check_a19fcb1ab656_41 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
