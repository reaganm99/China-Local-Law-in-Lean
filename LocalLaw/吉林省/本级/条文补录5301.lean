import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第二十九条（节选）　不愿协商或者协商不成的，专利权人或者利害关系人可以依法向人民法院起诉，也可以请求县级以上人民政府专利行政主管部门处理。
两条可选路径核对
-/
def check_8ba98cc32898_29 : Rule := ⟨"不愿协商或者协商不成的，专利权人或者利害关系人", "依法向人民法院起诉", "请求县级以上人民政府专利行政主管部门处理"⟩
theorem rule_8ba98cc32898_29 (e : Evidence) (choice : Selection) :
    review check_8ba98cc32898_29 e choice = .available ↔ fitsOption check_8ba98cc32898_29 e choice :=
  review_iff check_8ba98cc32898_29 e choice
example : tests check_8ba98cc32898_29 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第十五条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照本条例规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_337714c0de42_15 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照本条例规定的程序另行提名、确定候选人"⟩
theorem rule_337714c0de42_15 (e : Evidence) (choice : Selection) :
    review check_337714c0de42_15 e choice = .available ↔ fitsOption check_337714c0de42_15 e choice :=
  review_iff check_337714c0de42_15 e choice
example : tests check_337714c0de42_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第四十七条（节选）　经省人民代表大会决定，不足的名额的另行选举可以在本次省人民代表大会会议上进行，也可以在下一次省人民代表大会会议上进行。
两条可选路径核对
-/
def check_d63fdf5fb53d_47 : Rule := ⟨"经省人民代表大会决定，不足的名额的另行选举", "在本次省人民代表大会会议上进行", "在下一次省人民代表大会会议上进行"⟩
theorem rule_d63fdf5fb53d_47 (e : Evidence) (choice : Selection) :
    review check_d63fdf5fb53d_47 e choice = .available ↔ fitsOption check_d63fdf5fb53d_47 e choice :=
  review_iff check_d63fdf5fb53d_47 e choice
example : tests check_d63fdf5fb53d_47 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第三十九条（节选）　工资集体合同履行的日常监督，可以由企业方和职工方组成的本企业工资集体合同监督机构负责，也可以由双方根据需要选择其他方式进行。
两条可选路径核对
-/
def check_044effc70ce4_39 : Rule := ⟨"工资集体合同履行的日常监督，", "由企业方和职工方组成的本企业工资集体合同监督机构负责", "由双方根据需要选择其他方式进行"⟩
theorem rule_044effc70ce4_39 (e : Evidence) (choice : Selection) :
    review check_044effc70ce4_39 e choice = .available ↔ fitsOption check_044effc70ce4_39 e choice :=
  review_iff check_044effc70ce4_39 e choice
example : tests check_044effc70ce4_39 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第十八条（节选）　项目承担者在合理期限内无正当理由没有实施或者基于国家安全、国家利益和重大社会公共利益的需要，国家可以无偿实施，也可以许可他人有偿实施或者无偿实施。
两条可选路径核对
-/
def check_4624ad00a18e_18 : Rule := ⟨"项目承担者在合理期限内无正当理由没有实施或者基于国家安全、国家利益和重大社会公共利益的需要，国家", "无偿实施", "许可他人有偿实施或者无偿实施"⟩
theorem rule_4624ad00a18e_18 (e : Evidence) (choice : Selection) :
    review check_4624ad00a18e_18 e choice = .available ↔ fitsOption check_4624ad00a18e_18 e choice :=
  review_iff check_4624ad00a18e_18 e choice
example : tests check_4624ad00a18e_18 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第三十四条（节选）　因土地承包经营发生纠纷的，双方当事人可以通过协商解决，也可以请求村民委员会、乡（镇）人民政府等调解解决。
两条可选路径核对
-/
def check_a225ee1f527c_34 : Rule := ⟨"因土地承包经营发生纠纷的，双方当事人", "通过协商解决", "请求村民委员会、乡（镇）人民政府等调解解决"⟩
theorem rule_a225ee1f527c_34 (e : Evidence) (choice : Selection) :
    review check_a225ee1f527c_34 e choice = .available ↔ fitsOption check_a225ee1f527c_34 e choice :=
  review_iff check_a225ee1f527c_34 e choice
example : tests check_a225ee1f527c_34 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第三十一条（节选）　上级农村审计机构认为下级农村审计机构作出的审计结论和处理决定违反国家和省有关规定的，可以责成下级农村审计机构予以变更或者撤销，也可以直接作出变更或者撤销的决定；
两条可选路径核对
-/
def check_533c0384460f_31 : Rule := ⟨"上级农村审计机构认为下级农村审计机构作出的审计结论和处理决定违反国家和省有关规定的，", "责成下级农村审计机构予以变更或者撤销", "直接作出变更或者撤销的决定"⟩
theorem rule_533c0384460f_31 (e : Evidence) (choice : Selection) :
    review check_533c0384460f_31 e choice = .available ↔ fitsOption check_533c0384460f_31 e choice :=
  review_iff check_533c0384460f_31 e choice
example : tests check_533c0384460f_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第二十三条（节选）　热经营企业可以向用户直接收取热费，也可以委托有关单位代收热费。
两条可选路径核对
-/
def check_1e8b5130c80e_23 : Rule := ⟨"热经营企业", "向用户直接收取热费", "委托有关单位代收热费"⟩
theorem rule_1e8b5130c80e_23 (e : Evidence) (choice : Selection) :
    review check_1e8b5130c80e_23 e choice = .available ↔ fitsOption check_1e8b5130c80e_23 e choice :=
  review_iff check_1e8b5130c80e_23 e choice
example : tests check_1e8b5130c80e_23 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第二十八条（节选）　妇女与其配偶户籍所在地不一致的，其未成年子女可以随父落户，也可以随母落户。
两条可选路径核对
-/
def check_f642563e0525_28 : Rule := ⟨"妇女与其配偶户籍所在地不一致的，其未成年子女", "随父落户", "随母落户"⟩
theorem rule_f642563e0525_28 (e : Evidence) (choice : Selection) :
    review check_f642563e0525_28 e choice = .available ↔ fitsOption check_f642563e0525_28 e choice :=
  review_iff check_f642563e0525_28 e choice
example : tests check_f642563e0525_28 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第十九条（节选）　有语言文字的少数民族，可以用本民族语言文字扫盲，也可以用汉语言文字扫盲。
两条可选路径核对
-/
def check_6fad89b6f5e2_19 : Rule := ⟨"有语言文字的少数民族，", "用本民族语言文字扫盲", "用汉语言文字扫盲"⟩
theorem rule_6fad89b6f5e2_19 (e : Evidence) (choice : Selection) :
    review check_6fad89b6f5e2_19 e choice = .available ↔ fitsOption check_6fad89b6f5e2_19 e choice :=
  review_iff check_6fad89b6f5e2_19 e choice
example : tests check_6fad89b6f5e2_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文节选
第五十三条（节选）　违反本条例第二十三条、第二十五条规定，实施就业歧视的，劳动者可以向劳动争议仲裁委员会申请仲裁，也可以向人民法院提出诉讼。
两条可选路径核对
-/
def check_e90f7417c287_53 : Rule := ⟨"违反本条例第二十三条、第二十五条规定，实施就业歧视的，劳动者", "向劳动争议仲裁委员会申请仲裁", "向人民法院提出诉讼"⟩
theorem rule_e90f7417c287_53 (e : Evidence) (choice : Selection) :
    review check_e90f7417c287_53 e choice = .available ↔ fitsOption check_e90f7417c287_53 e choice :=
  review_iff check_e90f7417c287_53 e choice
example : tests check_e90f7417c287_53 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第二十一条（节选）　捐赠人可以通过慈善组织捐赠，也可以直接向受益人捐赠。
两条可选路径核对
-/
def check_5fa4f7e55716_21 : Rule := ⟨"捐赠人", "通过慈善组织捐赠", "直接向受益人捐赠"⟩
theorem rule_5fa4f7e55716_21 (e : Evidence) (choice : Selection) :
    review check_5fa4f7e55716_21 e choice = .available ↔ fitsOption check_5fa4f7e55716_21 e choice :=
  review_iff check_5fa4f7e55716_21 e choice
example : tests check_5fa4f7e55716_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第十三条（节选）　技术交易活动当事人可以直接交易，也可以通过从事技术交易服务的机构或者个人进行交易。
两条可选路径核对
-/
def check_aa89eb196cb2_13 : Rule := ⟨"技术交易活动当事人", "直接交易", "通过从事技术交易服务的机构或者个人进行交易"⟩
theorem rule_aa89eb196cb2_13 (e : Evidence) (choice : Selection) :
    review check_aa89eb196cb2_13 e choice = .available ↔ fitsOption check_aa89eb196cb2_13 e choice :=
  review_iff check_aa89eb196cb2_13 e choice
example : tests check_aa89eb196cb2_13 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第三十条（节选）　用户对管道燃气计量装置准确度有异议的，可以申请燃气经营企业委托法定计量检测机构检定，也可以直接委托法定计量检测机构检定。
两条可选路径核对
-/
def check_9211ee88d043_30 : Rule := ⟨"用户对管道燃气计量装置准确度有异议的，", "申请燃气经营企业委托法定计量检测机构检定", "直接委托法定计量检测机构检定"⟩
theorem rule_9211ee88d043_30 (e : Evidence) (choice : Selection) :
    review check_9211ee88d043_30 e choice = .available ↔ fitsOption check_9211ee88d043_30 e choice :=
  review_iff check_9211ee88d043_30 e choice
example : tests check_9211ee88d043_30 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第十六条（节选）　高等院校、科研机构利用财政性资金设立的科学技术计划项目所形成的专利成果，自授权公告之日起满五年无正当理由没有实施的，国家可以无偿实施，也可以许可他人有偿实施或者无偿实施。
两条可选路径核对
-/
def check_ac3a896e93af_16 : Rule := ⟨"高等院校、科研机构利用财政性资金设立的科学技术计划项目所形成的专利成果，自授权公告之日起满五年无正当理由没有实施的，国家", "无偿实施", "许可他人有偿实施或者无偿实施"⟩
theorem rule_ac3a896e93af_16 (e : Evidence) (choice : Selection) :
    review check_ac3a896e93af_16 e choice = .available ↔ fitsOption check_ac3a896e93af_16 e choice :=
  review_iff check_ac3a896e93af_16 e choice
example : tests check_ac3a896e93af_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第八条（节选）　对县级以上人民政府工作部门的具体行为不服的，由申请人选择，可以向该部门的本级人民政府申请行政复议，也可以向上一级主管部门申请行政复议；
两条可选路径核对
-/
def check_f7e7571aa064_8 : Rule := ⟨"对县级以上人民政府工作部门的具体行为不服的，由申请人选择，", "向该部门的本级人民政府申请行政复议", "向上一级主管部门申请行政复议"⟩
theorem rule_f7e7571aa064_8 (e : Evidence) (choice : Selection) :
    review check_f7e7571aa064_8 e choice = .available ↔ fitsOption check_f7e7571aa064_8 e choice :=
  review_iff check_f7e7571aa064_8 e choice
example : tests check_f7e7571aa064_8 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第二十五条（节选）　集体和个人的森林、林木所有权和林地的使用权可以转让，也可以作价入股或者作为合资、合作造林、经营林木的出资、合作条件。
两条可选路径核对
-/
def check_97747815740f_25 : Rule := ⟨"集体和个人的森林、林木所有权和林地的使用权", "转让", "作价入股或者作为合资、合作造林、经营林木的出资、合作条件"⟩
theorem rule_97747815740f_25 (e : Evidence) (choice : Selection) :
    review check_97747815740f_25 e choice = .available ↔ fitsOption check_97747815740f_25 e choice :=
  review_iff check_97747815740f_25 e choice
example : tests check_97747815740f_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
