import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第四十条（节选）　代表提出建议、批评和意见以及参加建议、批评和意见办理工作情况记入代表履职情况。
机构职责、服务范围及款项承担
-/
-- 限代表履职记录中的提出与参与办理两种情形。第一项取「建议」这类主体或条件，第二项取「提出」这类对应事项。
def listedPair_9fc243516b90_40 (scope item : String) : Bool :=
  (["建议", "批评", "意见"] : List String).contains scope && (["提出", "参加"] : List String).contains item
theorem rule_9fc243516b90_40 (s i : String) :
    listedPair_9fc243516b90_40 s i = true ↔ s ∈ (["建议", "批评", "意见"] : List String) ∧ i ∈ (["提出", "参加"] : List String) := by
  simp only [listedPair_9fc243516b90_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9fc243516b90_40 "建议" "提出" = true := by decide
example : listedPair_9fc243516b90_40 "意见" "参加" = true := by decide
example : listedPair_9fc243516b90_40 "建议" "未列事项" = false := by decide
example : listedPair_9fc243516b90_40 "未列对象" "参加" = false := by decide

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第三十二条（节选）　常务委员会任免的人员，任职、离职时间，以常务委员会会议通过的时间为准。
机构职责、服务范围及款项承担
-/
-- 限由常委会任免人员，核对认定时间的依据。第一项取「任职」这类主体或条件，第二项取「常务委员会会议通过的时间」这类对应事项。
def listedPair_297a9f0ac344_32 (scope item : String) : Bool :=
  (["任职", "离职"] : List String).contains scope && (["常务委员会会议通过的时间"] : List String).contains item
theorem rule_297a9f0ac344_32 (s i : String) :
    listedPair_297a9f0ac344_32 s i = true ↔ s ∈ (["任职", "离职"] : List String) ∧ i ∈ (["常务委员会会议通过的时间"] : List String) := by
  simp only [listedPair_297a9f0ac344_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_297a9f0ac344_32 "任职" "常务委员会会议通过的时间" = true := by decide
example : listedPair_297a9f0ac344_32 "离职" "常务委员会会议通过的时间" = true := by decide
example : listedPair_297a9f0ac344_32 "任职" "未列事项" = false := by decide
example : listedPair_297a9f0ac344_32 "未列对象" "常务委员会会议通过的时间" = false := by decide

/- 《内蒙古自治区元上都遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3c29322ce
原文节选
第二条（节选）　元上都遗址是指位于内蒙古自治区锡林郭勒盟正蓝旗和多伦县境内的以元上都都城遗址为核心的文物遗存，包括城址、祭祀遗址、墓葬区以及行宫遗址。
机构职责、服务范围及款项承担
-/
-- 以原文地点和核心遗址为前提，核对列出的文物遗存类型。第一项取「元上都遗址」这类主体或条件，第二项取「城址」这类对应事项。
def listedPair_853764cc5acd_2 (scope item : String) : Bool :=
  (["元上都遗址"] : List String).contains scope && (["城址", "祭祀遗址", "墓葬区", "行宫遗址"] : List String).contains item
theorem rule_853764cc5acd_2 (s i : String) :
    listedPair_853764cc5acd_2 s i = true ↔ s ∈ (["元上都遗址"] : List String) ∧ i ∈ (["城址", "祭祀遗址", "墓葬区", "行宫遗址"] : List String) := by
  simp only [listedPair_853764cc5acd_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_853764cc5acd_2 "元上都遗址" "城址" = true := by decide
example : listedPair_853764cc5acd_2 "元上都遗址" "行宫遗址" = true := by decide
example : listedPair_853764cc5acd_2 "元上都遗址" "未列事项" = false := by decide
example : listedPair_853764cc5acd_2 "未列对象" "行宫遗址" = false := by decide

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第十一条（节选）　文职辅警依法协助公安机关非执法岗位人民警察开展行政管理、技术支持、警务保障等工作。
机构职责、服务范围及款项承担
-/
-- 限协助公安机关非执法岗位人民警察的工作范围。第一项取「文职辅警」这类主体或条件，第二项取「行政管理」这类对应事项。
def listedPair_44d81e1be872_11 (scope item : String) : Bool :=
  (["文职辅警"] : List String).contains scope && (["行政管理", "技术支持", "警务保障"] : List String).contains item
theorem rule_44d81e1be872_11 (s i : String) :
    listedPair_44d81e1be872_11 s i = true ↔ s ∈ (["文职辅警"] : List String) ∧ i ∈ (["行政管理", "技术支持", "警务保障"] : List String) := by
  simp only [listedPair_44d81e1be872_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_44d81e1be872_11 "文职辅警" "行政管理" = true := by decide
example : listedPair_44d81e1be872_11 "文职辅警" "警务保障" = true := by decide
example : listedPair_44d81e1be872_11 "文职辅警" "未列事项" = false := by decide
example : listedPair_44d81e1be872_11 "未列对象" "警务保障" = false := by decide

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第四十九条（节选）　常务委员会组成人员对备案审查工作情况报告的审议意见连同备案审查工作情况报告，一并交由有关制定机关研究处理。
机构职责、服务范围及款项承担
-/
-- 两份材料须一并交付研究处理，逐项核对接收方。第一项取「审议意见」这类主体或条件，第二项取「有关制定机关」这类对应事项。
def listedPair_db7642a8880c_49 (scope item : String) : Bool :=
  (["审议意见", "备案审查工作情况报告"] : List String).contains scope && (["有关制定机关"] : List String).contains item
theorem rule_db7642a8880c_49 (s i : String) :
    listedPair_db7642a8880c_49 s i = true ↔ s ∈ (["审议意见", "备案审查工作情况报告"] : List String) ∧ i ∈ (["有关制定机关"] : List String) := by
  simp only [listedPair_db7642a8880c_49, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_db7642a8880c_49 "审议意见" "有关制定机关" = true := by decide
example : listedPair_db7642a8880c_49 "备案审查工作情况报告" "有关制定机关" = true := by decide
example : listedPair_db7642a8880c_49 "审议意见" "未列事项" = false := by decide
example : listedPair_db7642a8880c_49 "未列对象" "有关制定机关" = false := by decide

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第二条（节选）　保护区位于呼伦贝尔市新巴尔虎右旗、新巴尔虎左旗、满洲里市和扎赉诺尔区境内，属于野生动物类型、湿地生态系统类型、草原生态系统类型的综合型自然保护区。
机构职责、服务范围及款项承担
-/
-- 仅核对所在呼伦贝尔市的行政区域，不表示整个旗市区都在保护范围。第一项取「保护区」这类主体或条件，第二项取「新巴尔虎右旗」这类对应事项。
def listedPair_67ce7b90eb86_2 (scope item : String) : Bool :=
  (["保护区"] : List String).contains scope && (["新巴尔虎右旗", "新巴尔虎左旗", "满洲里市", "扎赉诺尔区"] : List String).contains item
theorem rule_67ce7b90eb86_2 (s i : String) :
    listedPair_67ce7b90eb86_2 s i = true ↔ s ∈ (["保护区"] : List String) ∧ i ∈ (["新巴尔虎右旗", "新巴尔虎左旗", "满洲里市", "扎赉诺尔区"] : List String) := by
  simp only [listedPair_67ce7b90eb86_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_67ce7b90eb86_2 "保护区" "新巴尔虎右旗" = true := by decide
example : listedPair_67ce7b90eb86_2 "保护区" "扎赉诺尔区" = true := by decide
example : listedPair_67ce7b90eb86_2 "保护区" "未列事项" = false := by decide
example : listedPair_67ce7b90eb86_2 "未列对象" "扎赉诺尔区" = false := by decide

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第二十九条（节选）　统筹基金主要用于参保人员的住院、门诊紧急抢救、门诊特殊慢性病等医疗支出。
机构职责、服务范围及款项承担
-/
-- 限参保人员的医疗支出，列举主要用途，不计算报销金额。第一项取「统筹基金」这类主体或条件，第二项取「住院」这类对应事项。
def listedPair_0900a18a86fb_29 (scope item : String) : Bool :=
  (["统筹基金"] : List String).contains scope && (["住院", "门诊紧急抢救", "门诊特殊慢性病"] : List String).contains item
theorem rule_0900a18a86fb_29 (s i : String) :
    listedPair_0900a18a86fb_29 s i = true ↔ s ∈ (["统筹基金"] : List String) ∧ i ∈ (["住院", "门诊紧急抢救", "门诊特殊慢性病"] : List String) := by
  simp only [listedPair_0900a18a86fb_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0900a18a86fb_29 "统筹基金" "住院" = true := by decide
example : listedPair_0900a18a86fb_29 "统筹基金" "门诊特殊慢性病" = true := by decide
example : listedPair_0900a18a86fb_29 "统筹基金" "未列事项" = false := by decide
example : listedPair_0900a18a86fb_29 "未列对象" "门诊特殊慢性病" = false := by decide

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第二条（节选）　保护区位于呼和浩特市、包头市、乌兰察布市境内，属于森林生态系统类型。
机构职责、服务范围及款项承担
-/
-- 核对保护区所在城市，不扩张法定界线。第一项取「保护区」这类主体或条件，第二项取「呼和浩特市」这类对应事项。
def listedPair_f312c8f03281_2 (scope item : String) : Bool :=
  (["保护区"] : List String).contains scope && (["呼和浩特市", "包头市", "乌兰察布市"] : List String).contains item
theorem rule_f312c8f03281_2 (s i : String) :
    listedPair_f312c8f03281_2 s i = true ↔ s ∈ (["保护区"] : List String) ∧ i ∈ (["呼和浩特市", "包头市", "乌兰察布市"] : List String) := by
  simp only [listedPair_f312c8f03281_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f312c8f03281_2 "保护区" "呼和浩特市" = true := by decide
example : listedPair_f312c8f03281_2 "保护区" "乌兰察布市" = true := by decide
example : listedPair_f312c8f03281_2 "保护区" "未列事项" = false := by decide
example : listedPair_f312c8f03281_2 "未列对象" "乌兰察布市" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第五十二条（节选）　道路交通事故社会救助基金用于垫付机动车道路交通事故中受害人人身伤亡的丧葬费用、部分或者全部抢救费用、一次性困难救助等。
机构职责、服务范围及款项承担
-/
-- 只判断机动车道路事故中受害人人身伤亡时可垫付的项目类别。第一项取「道路交通事故社会救助基金」这类主体或条件，第二项取「丧葬费用」这类对应事项。
def listedPair_01492ff1935c_52 (scope item : String) : Bool :=
  (["道路交通事故社会救助基金"] : List String).contains scope && (["丧葬费用", "抢救费用", "一次性困难救助"] : List String).contains item
theorem rule_01492ff1935c_52 (s i : String) :
    listedPair_01492ff1935c_52 s i = true ↔ s ∈ (["道路交通事故社会救助基金"] : List String) ∧ i ∈ (["丧葬费用", "抢救费用", "一次性困难救助"] : List String) := by
  simp only [listedPair_01492ff1935c_52, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_01492ff1935c_52 "道路交通事故社会救助基金" "丧葬费用" = true := by decide
example : listedPair_01492ff1935c_52 "道路交通事故社会救助基金" "一次性困难救助" = true := by decide
example : listedPair_01492ff1935c_52 "道路交通事故社会救助基金" "未列事项" = false := by decide
example : listedPair_01492ff1935c_52 "未列对象" "一次性困难救助" = false := by decide

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第二十五条（节选）　外国人在自治区范围内举行和参加集会、游行、示威，适用《集会游行示威法》和本办法。
机构职责、服务范围及款项承担
-/
-- 限自治区内集会游行示威适用本办法的主体与行为。第一项取「外国人」这类主体或条件，第二项取「举行」这类对应事项。
def listedPair_c1c170cfee18_25 (scope item : String) : Bool :=
  (["外国人"] : List String).contains scope && (["举行", "参加"] : List String).contains item
theorem rule_c1c170cfee18_25 (s i : String) :
    listedPair_c1c170cfee18_25 s i = true ↔ s ∈ (["外国人"] : List String) ∧ i ∈ (["举行", "参加"] : List String) := by
  simp only [listedPair_c1c170cfee18_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c1c170cfee18_25 "外国人" "举行" = true := by decide
example : listedPair_c1c170cfee18_25 "外国人" "参加" = true := by decide
example : listedPair_c1c170cfee18_25 "外国人" "未列事项" = false := by decide
example : listedPair_c1c170cfee18_25 "未列对象" "参加" = false := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第五十条（节选）　常务委员会要听取人大代表对各方面工作提出的建议、批评和意见，并认真研究处理；
机构职责、服务范围及款项承担
-/
-- 核对应听取并研究处理的人大代表意见类型。第一项取「常务委员会」这类主体或条件，第二项取「建议」这类对应事项。
def listedPair_af4a7468d5b3_50 (scope item : String) : Bool :=
  (["常务委员会"] : List String).contains scope && (["建议", "批评", "意见"] : List String).contains item
theorem rule_af4a7468d5b3_50 (s i : String) :
    listedPair_af4a7468d5b3_50 s i = true ↔ s ∈ (["常务委员会"] : List String) ∧ i ∈ (["建议", "批评", "意见"] : List String) := by
  simp only [listedPair_af4a7468d5b3_50, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_af4a7468d5b3_50 "常务委员会" "建议" = true := by decide
example : listedPair_af4a7468d5b3_50 "常务委员会" "意见" = true := by decide
example : listedPair_af4a7468d5b3_50 "常务委员会" "未列事项" = false := by decide
example : listedPair_af4a7468d5b3_50 "未列对象" "意见" = false := by decide

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第十二条（节选）　科协参与地方事务的政治协商，科学决策，民主监督，组织科学技术工作者参与科学技术政策、法规制定工作。
机构职责、服务范围及款项承担
-/
-- 限参与地方事务的三种方式。第一项取「科协」这类主体或条件，第二项取「政治协商」这类对应事项。
def listedPair_f5fc88e3f300_12 (scope item : String) : Bool :=
  (["科协"] : List String).contains scope && (["政治协商", "科学决策", "民主监督"] : List String).contains item
theorem rule_f5fc88e3f300_12 (s i : String) :
    listedPair_f5fc88e3f300_12 s i = true ↔ s ∈ (["科协"] : List String) ∧ i ∈ (["政治协商", "科学决策", "民主监督"] : List String) := by
  simp only [listedPair_f5fc88e3f300_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f5fc88e3f300_12 "科协" "政治协商" = true := by decide
example : listedPair_f5fc88e3f300_12 "科协" "民主监督" = true := by decide
example : listedPair_f5fc88e3f300_12 "科协" "未列事项" = false := by decide
example : listedPair_f5fc88e3f300_12 "未列对象" "民主监督" = false := by decide

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第三条（节选）　科普是一项社会公益事业，是科学技术工作的重要组成部分，是实施科教兴区和可持续发展战略的一项长期任务。
机构职责、服务范围及款项承担
-/
-- 仅判定科普的社会公益性质和在科技工作中的归属。第一项取「科普」这类主体或条件，第二项取「社会公益事业」这类对应事项。
def listedPair_f6e0eb5eba3b_3 (scope item : String) : Bool :=
  (["科普"] : List String).contains scope && (["社会公益事业", "科学技术工作"] : List String).contains item
theorem rule_f6e0eb5eba3b_3 (s i : String) :
    listedPair_f6e0eb5eba3b_3 s i = true ↔ s ∈ (["科普"] : List String) ∧ i ∈ (["社会公益事业", "科学技术工作"] : List String) := by
  simp only [listedPair_f6e0eb5eba3b_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_f6e0eb5eba3b_3 "科普" "社会公益事业" = true := by decide
example : listedPair_f6e0eb5eba3b_3 "科普" "科学技术工作" = true := by decide
example : listedPair_f6e0eb5eba3b_3 "科普" "未列事项" = false := by decide
example : listedPair_f6e0eb5eba3b_3 "未列对象" "科学技术工作" = false := by decide

end LocalLaw.Supplement
