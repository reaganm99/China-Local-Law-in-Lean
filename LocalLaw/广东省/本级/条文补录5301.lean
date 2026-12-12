import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第二十六条（节选）　不愿协商或者协商不成的，专利权人或者利害关系人可以向人民法院起诉，也可以请求专利行政部门处理。
两条可选路径核对
-/
def check_507b1c70ffe5_26 : Rule := ⟨"不愿协商或者协商不成的，专利权人或者利害关系人", "向人民法院起诉", "请求专利行政部门处理"⟩
theorem rule_507b1c70ffe5_26 (e : Evidence) (choice : Selection) :
    review check_507b1c70ffe5_26 e choice = .available ↔ fitsOption check_507b1c70ffe5_26 e choice :=
  review_iff check_507b1c70ffe5_26 e choice
example : tests check_507b1c70ffe5_26 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第四十六条（节选）　补选出缺的代表时，代表候选人的名额可以多于应选代表的名额，也可以同应选代表名额相等。
两条可选路径核对
-/
def check_771f7932214d_46 : Rule := ⟨"补选出缺的代表时，代表候选人的名额", "多于应选代表的名额", "同应选代表名额相等"⟩
theorem rule_771f7932214d_46 (e : Evidence) (choice : Selection) :
    review check_771f7932214d_46 e choice = .available ↔ fitsOption check_771f7932214d_46 e choice :=
  review_iff check_771f7932214d_46 e choice
example : tests check_771f7932214d_46 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第十七条（节选）　会议简报、发言记录或者摘要可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_716516e12e56_17 : Rule := ⟨"会议简报、发言记录或者摘要", "为纸质版", "为电子版"⟩
theorem rule_716516e12e56_17 (e : Evidence) (choice : Selection) :
    review check_716516e12e56_17 e choice = .available ↔ fitsOption check_716516e12e56_17 e choice :=
  review_iff check_716516e12e56_17 e choice
example : tests check_716516e12e56_17 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第四十五条（节选）　利用本省财政性资金资助的项目形成的科技成果，省人民政府为了国家安全、国家利益和重大社会公共利益的需要，可以无偿实施，也可以许可他人有偿实施或者无偿实施。
两条可选路径核对
-/
def check_2f3252d08cc9_45 : Rule := ⟨"利用本省财政性资金资助的项目形成的科技成果，省人民政府为了国家安全、国家利益和重大社会公共利益的需要，", "无偿实施", "许可他人有偿实施或者无偿实施"⟩
theorem rule_2f3252d08cc9_45 (e : Evidence) (choice : Selection) :
    review check_2f3252d08cc9_45 e choice = .available ↔ fitsOption check_2f3252d08cc9_45 e choice :=
  review_iff check_2f3252d08cc9_45 e choice
example : tests check_2f3252d08cc9_45 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第八十五条（节选）　省人民代表大会常务委员会认为报请批准的地方性法规与宪法、法律、行政法规、本省的地方性法规相抵触的，可以不予批准，也可以附修改意见予以批准或者退回修改后再提请批准。
两条可选路径核对
-/
def check_a9ef6a47ad76_85 : Rule := ⟨"省人民代表大会常务委员会认为报请批准的地方性法规与宪法、法律、行政法规、本省的地方性法规相抵触的，", "不予批准", "附修改意见予以批准或者退回修改后再提请批准"⟩
theorem rule_a9ef6a47ad76_85 (e : Evidence) (choice : Selection) :
    review check_a9ef6a47ad76_85 e choice = .available ↔ fitsOption check_a9ef6a47ad76_85 e choice :=
  review_iff check_a9ef6a47ad76_85 e choice
example : tests check_a9ef6a47ad76_85 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第十条（节选）　台湾同胞投资企业经批准可以在本省举办产品展览、展销等活动，也可以在本省举办的各种展览、展销中设立产品展位。
两条可选路径核对
-/
def check_96c1fcec6903_10 : Rule := ⟨"台湾同胞投资企业经批准", "在本省举办产品展览、展销等活动", "在本省举办的各种展览、展销中设立产品展位"⟩
theorem rule_96c1fcec6903_10 (e : Evidence) (choice : Selection) :
    review check_96c1fcec6903_10 e choice = .available ↔ fitsOption check_96c1fcec6903_10 e choice :=
  review_iff check_96c1fcec6903_10 e choice
example : tests check_96c1fcec6903_10 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第六十五条（节选）　消费者因购买、使用商品，其合法权益受到损害，可以向销售者要求赔偿，也可以向生产者要求赔偿。
两条可选路径核对
-/
def check_cc1bc7fc310f_65 : Rule := ⟨"消费者因购买、使用商品，其合法权益受到损害，", "向销售者要求赔偿", "向生产者要求赔偿"⟩
theorem rule_cc1bc7fc310f_65 (e : Evidence) (choice : Selection) :
    review check_cc1bc7fc310f_65 e choice = .available ↔ fitsOption check_cc1bc7fc310f_65 e choice :=
  review_iff check_cc1bc7fc310f_65 e choice
example : tests check_cc1bc7fc310f_65 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第五十一条（节选）　公民、法人或者其他组织认为合作区管委会及其工作机构作出的行政行为侵犯其合法权益的，可以向深圳市人民政府提出行政复议申请，也可以依法向有管辖权的人民法院提起行政诉讼。
两条可选路径核对
-/
def check_4b047e1ff6a9_51 : Rule := ⟨"公民、法人或者其他组织认为合作区管委会及其工作机构作出的行政行为侵犯其合法权益的，", "向深圳市人民政府提出行政复议申请", "依法向有管辖权的人民法院提起行政诉讼"⟩
theorem rule_4b047e1ff6a9_51 (e : Evidence) (choice : Selection) :
    review check_4b047e1ff6a9_51 e choice = .available ↔ fitsOption check_4b047e1ff6a9_51 e choice :=
  review_iff check_4b047e1ff6a9_51 e choice
example : tests check_4b047e1ff6a9_51 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
