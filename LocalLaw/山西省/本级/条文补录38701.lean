import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《山西省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4
原文节选
第九条（节选）　哲学社会科学普及的主要内容包括：（一）马克思列宁主义、毛泽东思想、邓小平理论、"三个代表"重要思想、科学发展观、习近平新时代中国特色社会主义思想；
机构职责、服务范围及款项承担
-/
-- 节选第一项普及内容，其他明列和兜底项不排除。第一项取「哲学社会科学普及」这类主体或条件，第二项取「马克思列宁主义」这类对应事项。
def listedPair_2ea40d7bdc68_9 (scope item : String) : Bool :=
  (["哲学社会科学普及"] : List String).contains scope && (["马克思列宁主义", "毛泽东思想", "邓小平理论", "科学发展观", "习近平新时代中国特色社会主义思想"] : List String).contains item
theorem rule_2ea40d7bdc68_9 (s i : String) :
    listedPair_2ea40d7bdc68_9 s i = true ↔ s ∈ (["哲学社会科学普及"] : List String) ∧ i ∈ (["马克思列宁主义", "毛泽东思想", "邓小平理论", "科学发展观", "习近平新时代中国特色社会主义思想"] : List String) := by
  simp only [listedPair_2ea40d7bdc68_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2ea40d7bdc68_9 "哲学社会科学普及" "马克思列宁主义" = true := by decide
example : listedPair_2ea40d7bdc68_9 "哲学社会科学普及" "习近平新时代中国特色社会主义思想" = true := by decide
example : listedPair_2ea40d7bdc68_9 "哲学社会科学普及" "未列事项" = false := by decide
example : listedPair_2ea40d7bdc68_9 "未列对象" "习近平新时代中国特色社会主义思想" = false := by decide

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第四条（节选）　本省集会、游行、示威的主管机关，是集会、游行、示威举行地的市、县公安局、城市公安分局；
机构职责、服务范围及款项承担
-/
-- 限所列活动在举行地的一般管辖机关类型，跨区另定。第一项取「集会」这类主体或条件，第二项取「公安局」这类对应事项。
def listedPair_0e4272cdcfeb_4 (scope item : String) : Bool :=
  (["集会", "游行", "示威"] : List String).contains scope && (["公安局", "城市公安分局"] : List String).contains item
theorem rule_0e4272cdcfeb_4 (s i : String) :
    listedPair_0e4272cdcfeb_4 s i = true ↔ s ∈ (["集会", "游行", "示威"] : List String) ∧ i ∈ (["公安局", "城市公安分局"] : List String) := by
  simp only [listedPair_0e4272cdcfeb_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0e4272cdcfeb_4 "集会" "公安局" = true := by decide
example : listedPair_0e4272cdcfeb_4 "示威" "城市公安分局" = true := by decide
example : listedPair_0e4272cdcfeb_4 "集会" "未列事项" = false := by decide
example : listedPair_0e4272cdcfeb_4 "未列对象" "城市公安分局" = false := by decide

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
原文节选
第十二条（节选）　支持种业企业、科研机构、高等院校联合建设小杂粮育种创新平台，开展育种联合攻关。
机构职责、服务范围及款项承担
-/
-- 核对获支持的联合建设主体和平台。第一项取「种业企业」这类主体或条件，第二项取「小杂粮育种创新平台」这类对应事项。
def listedPair_8ff6659734f8_12 (scope item : String) : Bool :=
  (["种业企业", "科研机构", "高等院校"] : List String).contains scope && (["小杂粮育种创新平台"] : List String).contains item
theorem rule_8ff6659734f8_12 (s i : String) :
    listedPair_8ff6659734f8_12 s i = true ↔ s ∈ (["种业企业", "科研机构", "高等院校"] : List String) ∧ i ∈ (["小杂粮育种创新平台"] : List String) := by
  simp only [listedPair_8ff6659734f8_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8ff6659734f8_12 "种业企业" "小杂粮育种创新平台" = true := by decide
example : listedPair_8ff6659734f8_12 "高等院校" "小杂粮育种创新平台" = true := by decide
example : listedPair_8ff6659734f8_12 "种业企业" "未列事项" = false := by decide
example : listedPair_8ff6659734f8_12 "未列对象" "小杂粮育种创新平台" = false := by decide

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第二十一条（节选）　慈善组织兴办的非营利性学校以及为老年人、残疾人、困境儿童提供养护、康复、托管等社会服务的场所，其生活用电、用水、用气、用热按照居民生活类价格执行。
机构职责、服务范围及款项承担
-/
-- 限慈善组织兴办的学校和原文对象与服务条件均符合的场所，按居民生活类价格执行。第一项取「非营利性学校」这类主体或条件，第二项取「生活用电」这类对应事项。
def listedPair_62dfd32adbe0_21 (scope item : String) : Bool :=
  (["非营利性学校", "社会服务的场所"] : List String).contains scope && (["生活用电", "用水", "用气", "用热"] : List String).contains item
theorem rule_62dfd32adbe0_21 (s i : String) :
    listedPair_62dfd32adbe0_21 s i = true ↔ s ∈ (["非营利性学校", "社会服务的场所"] : List String) ∧ i ∈ (["生活用电", "用水", "用气", "用热"] : List String) := by
  simp only [listedPair_62dfd32adbe0_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_62dfd32adbe0_21 "非营利性学校" "生活用电" = true := by decide
example : listedPair_62dfd32adbe0_21 "社会服务的场所" "用热" = true := by decide
example : listedPair_62dfd32adbe0_21 "非营利性学校" "未列事项" = false := by decide
example : listedPair_62dfd32adbe0_21 "未列对象" "用热" = false := by decide

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第四条（节选）　私营企业工会的基本职责是:维护职工的合法权益，协调企业劳动关系，支持企业的生产经营管理，教育职工爱岗敬业，共谋企业发展。
机构职责、服务范围及款项承担
-/
-- 列明工会的部分基本职责。第一项取「私营企业工会」这类主体或条件，第二项取「维护职工的合法权益」这类对应事项。
def listedPair_8ebf19f43179_4 (scope item : String) : Bool :=
  (["私营企业工会"] : List String).contains scope && (["维护职工的合法权益", "协调企业劳动关系", "支持企业的生产经营管理"] : List String).contains item
theorem rule_8ebf19f43179_4 (s i : String) :
    listedPair_8ebf19f43179_4 s i = true ↔ s ∈ (["私营企业工会"] : List String) ∧ i ∈ (["维护职工的合法权益", "协调企业劳动关系", "支持企业的生产经营管理"] : List String) := by
  simp only [listedPair_8ebf19f43179_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8ebf19f43179_4 "私营企业工会" "维护职工的合法权益" = true := by decide
example : listedPair_8ebf19f43179_4 "私营企业工会" "支持企业的生产经营管理" = true := by decide
example : listedPair_8ebf19f43179_4 "私营企业工会" "未列事项" = false := by decide
example : listedPair_8ebf19f43179_4 "未列对象" "支持企业的生产经营管理" = false := by decide

/- 《山西省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5
原文节选
第九条（节选）　农村各类专业技术研究会、协会和农民技术协会，是农民自愿结合开展科学技术实践活动的群众组织，科协应对其进行指导。
机构职责、服务范围及款项承担
-/
-- 限农村由农民自愿结合开展科技实践的组织，核对应予指导的主体。第一项取「专业技术研究会」这类主体或条件，第二项取「科协」这类对应事项。
def listedPair_07071f8c04c6_9 (scope item : String) : Bool :=
  (["专业技术研究会", "农民技术协会"] : List String).contains scope && (["科协"] : List String).contains item
theorem rule_07071f8c04c6_9 (s i : String) :
    listedPair_07071f8c04c6_9 s i = true ↔ s ∈ (["专业技术研究会", "农民技术协会"] : List String) ∧ i ∈ (["科协"] : List String) := by
  simp only [listedPair_07071f8c04c6_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_07071f8c04c6_9 "专业技术研究会" "科协" = true := by decide
example : listedPair_07071f8c04c6_9 "农民技术协会" "科协" = true := by decide
example : listedPair_07071f8c04c6_9 "专业技术研究会" "未列事项" = false := by decide
example : listedPair_07071f8c04c6_9 "未列对象" "科协" = false := by decide

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第四条（节选）　突发事件应对工作实行行政领导负责制，纳入政府工作年度目标责任制考核。
机构职责、服务范围及款项承担
-/
-- 分别核对责任和纳入考核的制度。第一项取「突发事件应对工作」这类主体或条件，第二项取「行政领导负责制」这类对应事项。
def listedPair_3b529a425401_4 (scope item : String) : Bool :=
  (["突发事件应对工作"] : List String).contains scope && (["行政领导负责制", "政府工作年度目标责任制考核"] : List String).contains item
theorem rule_3b529a425401_4 (s i : String) :
    listedPair_3b529a425401_4 s i = true ↔ s ∈ (["突发事件应对工作"] : List String) ∧ i ∈ (["行政领导负责制", "政府工作年度目标责任制考核"] : List String) := by
  simp only [listedPair_3b529a425401_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3b529a425401_4 "突发事件应对工作" "行政领导负责制" = true := by decide
example : listedPair_3b529a425401_4 "突发事件应对工作" "政府工作年度目标责任制考核" = true := by decide
example : listedPair_3b529a425401_4 "突发事件应对工作" "未列事项" = false := by decide
example : listedPair_3b529a425401_4 "未列对象" "政府工作年度目标责任制考核" = false := by decide

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第十二条（节选）　辅警招聘按照报名、资格审查、笔试、面试、体能测试、考察、体检、公示、签订劳动合同等程序进行。
机构职责、服务范围及款项承担
-/
-- 核对程序环节，不判定是否符合录用资格。第一项取「辅警招聘」这类主体或条件，第二项取「报名」这类对应事项。
def listedPair_ffd170fc038b_12 (scope item : String) : Bool :=
  (["辅警招聘"] : List String).contains scope && (["报名", "资格审查", "笔试", "面试", "体能测试", "考察", "体检", "公示", "签订劳动合同"] : List String).contains item
theorem rule_ffd170fc038b_12 (s i : String) :
    listedPair_ffd170fc038b_12 s i = true ↔ s ∈ (["辅警招聘"] : List String) ∧ i ∈ (["报名", "资格审查", "笔试", "面试", "体能测试", "考察", "体检", "公示", "签订劳动合同"] : List String) := by
  simp only [listedPair_ffd170fc038b_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffd170fc038b_12 "辅警招聘" "报名" = true := by decide
example : listedPair_ffd170fc038b_12 "辅警招聘" "签订劳动合同" = true := by decide
example : listedPair_ffd170fc038b_12 "辅警招聘" "未列事项" = false := by decide
example : listedPair_ffd170fc038b_12 "未列对象" "签订劳动合同" = false := by decide

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第二十七条（节选）　新闻媒体对预防职务犯罪工作依法进行舆论监督。
机构职责、服务范围及款项承担
-/
-- 核对依法开展舆论监督的主体和对象。第一项取「新闻媒体」这类主体或条件，第二项取「预防职务犯罪工作」这类对应事项。
def listedPair_cbf45a24c78a_27 (scope item : String) : Bool :=
  (["新闻媒体"] : List String).contains scope && (["预防职务犯罪工作"] : List String).contains item
theorem rule_cbf45a24c78a_27 (s i : String) :
    listedPair_cbf45a24c78a_27 s i = true ↔ s ∈ (["新闻媒体"] : List String) ∧ i ∈ (["预防职务犯罪工作"] : List String) := by
  simp only [listedPair_cbf45a24c78a_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cbf45a24c78a_27 "新闻媒体" "预防职务犯罪工作" = true := by decide
example : listedPair_cbf45a24c78a_27 "新闻媒体" "预防职务犯罪工作" = true := by decide
example : listedPair_cbf45a24c78a_27 "新闻媒体" "未列事项" = false := by decide
example : listedPair_cbf45a24c78a_27 "未列对象" "预防职务犯罪工作" = false := by decide

end LocalLaw.Supplement
