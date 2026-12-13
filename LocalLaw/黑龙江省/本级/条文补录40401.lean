import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第十条（节选）　老黑山、火烧山、喷气锥（碟）及其周围的石龙熔岩、位于头池东西连线以北的石龙分布区是珍稀和极具重要科学价值的火山遗迹区域，为核心区。
公共事项、地方职责及规范适用范围
-/
-- 列举火山遗迹区域的法定分区。第一项取「老黑山」这类主体或条件，第二项取「核心区」这类对应事项。
def listedPair_c8471662bcb3_10 (scope item : String) : Bool :=
  (["老黑山", "火烧山", "头池东西连线以北的石龙分布区"] : List String).contains scope && (["核心区"] : List String).contains item
theorem rule_c8471662bcb3_10 (s i : String) :
    listedPair_c8471662bcb3_10 s i = true ↔ s ∈ (["老黑山", "火烧山", "头池东西连线以北的石龙分布区"] : List String) ∧ i ∈ (["核心区"] : List String) := by
  simp only [listedPair_c8471662bcb3_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c8471662bcb3_10 "老黑山" "核心区" = true := by decide
example : listedPair_c8471662bcb3_10 "头池东西连线以北的石龙分布区" "核心区" = true := by decide
example : listedPair_c8471662bcb3_10 "老黑山" "未列事项" = false := by decide
example : listedPair_c8471662bcb3_10 "未列对象" "核心区" = false := by decide

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文节选
第三条（节选）　旁听公民只旁听常委会会议的全体会议。
公共事项、地方职责及规范适用范围
-/
-- 常委会会议中公民仅能旁听的会议类型。第一项取「旁听公民」这类主体或条件，第二项取「全体会议」这类对应事项。
def listedPair_1dfa7aa0849b_3 (scope item : String) : Bool :=
  (["旁听公民"] : List String).contains scope && (["全体会议"] : List String).contains item
theorem rule_1dfa7aa0849b_3 (s i : String) :
    listedPair_1dfa7aa0849b_3 s i = true ↔ s ∈ (["旁听公民"] : List String) ∧ i ∈ (["全体会议"] : List String) := by
  simp only [listedPair_1dfa7aa0849b_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1dfa7aa0849b_3 "旁听公民" "全体会议" = true := by decide
example : listedPair_1dfa7aa0849b_3 "旁听公民" "全体会议" = true := by decide
example : listedPair_1dfa7aa0849b_3 "旁听公民" "未列事项" = false := by decide
example : listedPair_1dfa7aa0849b_3 "未列对象" "全体会议" = false := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第十三条（节选）　宾馆客房和公共宿舍、浴室、更衣室、卫生间等涉及他人隐私的场所禁止安装视频和音频监控系统。
公共事项、地方职责及规范适用范围
-/
-- 涉及隐私的场所禁止安装的监控系统类别。第一项取「宾馆客房」这类主体或条件，第二项取「视频」这类对应事项。
def listedPair_4291c2ce2b84_13 (scope item : String) : Bool :=
  (["宾馆客房", "公共宿舍", "浴室", "更衣室", "卫生间"] : List String).contains scope && (["视频", "音频"] : List String).contains item
theorem rule_4291c2ce2b84_13 (s i : String) :
    listedPair_4291c2ce2b84_13 s i = true ↔ s ∈ (["宾馆客房", "公共宿舍", "浴室", "更衣室", "卫生间"] : List String) ∧ i ∈ (["视频", "音频"] : List String) := by
  simp only [listedPair_4291c2ce2b84_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4291c2ce2b84_13 "宾馆客房" "视频" = true := by decide
example : listedPair_4291c2ce2b84_13 "卫生间" "音频" = true := by decide
example : listedPair_4291c2ce2b84_13 "宾馆客房" "未列事项" = false := by decide
example : listedPair_4291c2ce2b84_13 "未列对象" "音频" = false := by decide

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第四十条（节选）　本省在药品、医用耗材集中带量采购中推进医疗保障基金与医药企业直接结算。
公共事项、地方职责及规范适用范围
-/
-- 集中带量采购中推进医保基金与医药企业的结算方式。第一项取「药品」这类主体或条件，第二项取「直接结算」这类对应事项。
def listedPair_afcbd31cdcbd_40 (scope item : String) : Bool :=
  (["药品", "医用耗材"] : List String).contains scope && (["直接结算"] : List String).contains item
theorem rule_afcbd31cdcbd_40 (s i : String) :
    listedPair_afcbd31cdcbd_40 s i = true ↔ s ∈ (["药品", "医用耗材"] : List String) ∧ i ∈ (["直接结算"] : List String) := by
  simp only [listedPair_afcbd31cdcbd_40, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_afcbd31cdcbd_40 "药品" "直接结算" = true := by decide
example : listedPair_afcbd31cdcbd_40 "医用耗材" "直接结算" = true := by decide
example : listedPair_afcbd31cdcbd_40 "药品" "未列事项" = false := by decide
example : listedPair_afcbd31cdcbd_40 "未列对象" "直接结算" = false := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第四十六条（节选）　选票上代表候选人的名次，按姓名笔画顺序排列。
公共事项、地方职责及规范适用范围
-/
-- 选票所载名次排列依据。第一项取「代表候选人」这类主体或条件，第二项取「姓名笔画顺序」这类对应事项。
def listedPair_187968d4aeae_46 (scope item : String) : Bool :=
  (["代表候选人"] : List String).contains scope && (["姓名笔画顺序"] : List String).contains item
theorem rule_187968d4aeae_46 (s i : String) :
    listedPair_187968d4aeae_46 s i = true ↔ s ∈ (["代表候选人"] : List String) ∧ i ∈ (["姓名笔画顺序"] : List String) := by
  simp only [listedPair_187968d4aeae_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_187968d4aeae_46 "代表候选人" "姓名笔画顺序" = true := by decide
example : listedPair_187968d4aeae_46 "代表候选人" "姓名笔画顺序" = true := by decide
example : listedPair_187968d4aeae_46 "代表候选人" "未列事项" = false := by decide
example : listedPair_187968d4aeae_46 "未列对象" "姓名笔画顺序" = false := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第二十八条（节选）　人身安全保护令可以包括下列措施：（一）禁止被申请人实施家庭暴力；（二）禁止被申请人骚扰、跟踪、接触申请人及其相关近亲属；
公共事项、地方职责及规范适用范围
-/
-- 第二项各行为以申请人及相关近亲属为对象并受禁止，限可选措施。第一项取「人身安全保护令」这类主体或条件，第二项取「禁止被申请人实施家庭暴力」这类对应事项。
def listedPair_b1f945b5241f_28 (scope item : String) : Bool :=
  (["人身安全保护令"] : List String).contains scope && (["禁止被申请人实施家庭暴力", "骚扰", "跟踪", "接触"] : List String).contains item
theorem rule_b1f945b5241f_28 (s i : String) :
    listedPair_b1f945b5241f_28 s i = true ↔ s ∈ (["人身安全保护令"] : List String) ∧ i ∈ (["禁止被申请人实施家庭暴力", "骚扰", "跟踪", "接触"] : List String) := by
  simp only [listedPair_b1f945b5241f_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b1f945b5241f_28 "人身安全保护令" "禁止被申请人实施家庭暴力" = true := by decide
example : listedPair_b1f945b5241f_28 "人身安全保护令" "接触" = true := by decide
example : listedPair_b1f945b5241f_28 "人身安全保护令" "未列事项" = false := by decide
example : listedPair_b1f945b5241f_28 "未列对象" "接触" = false := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第二十四条（节选）　每年4月15日全民国家安全教育日所在的周，为本省反间谍安全防范宣传教育周。
公共事项、地方职责及规范适用范围
-/
-- 仅核对本省两项宣传教育日程的对应关系。第一项取「全民国家安全教育日所在的周」这类主体或条件，第二项取「反间谍安全防范宣传教育周」这类对应事项。
def listedPair_1f71c0aa5ab6_24 (scope item : String) : Bool :=
  (["全民国家安全教育日所在的周"] : List String).contains scope && (["反间谍安全防范宣传教育周"] : List String).contains item
theorem rule_1f71c0aa5ab6_24 (s i : String) :
    listedPair_1f71c0aa5ab6_24 s i = true ↔ s ∈ (["全民国家安全教育日所在的周"] : List String) ∧ i ∈ (["反间谍安全防范宣传教育周"] : List String) := by
  simp only [listedPair_1f71c0aa5ab6_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1f71c0aa5ab6_24 "全民国家安全教育日所在的周" "反间谍安全防范宣传教育周" = true := by decide
example : listedPair_1f71c0aa5ab6_24 "全民国家安全教育日所在的周" "反间谍安全防范宣传教育周" = true := by decide
example : listedPair_1f71c0aa5ab6_24 "全民国家安全教育日所在的周" "未列事项" = false := by decide
example : listedPair_1f71c0aa5ab6_24 "未列对象" "反间谍安全防范宣传教育周" = false := by decide

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第三十一条（节选）　外事、商务、边防、体育、文化和旅游等部门，对参加涉外活动和出国（境）的团组和人员，应当开展反间谍安全防范宣传教育活动。
公共事项、地方职责及规范适用范围
-/
-- 限参加涉外活动和出国境的对象，须开展宣传教育的部分部门。第一项取「外事」这类主体或条件，第二项取「团组」这类对应事项。
def listedPair_1f71c0aa5ab6_31 (scope item : String) : Bool :=
  (["外事", "商务", "体育", "文化和旅游"] : List String).contains scope && (["团组", "人员"] : List String).contains item
theorem rule_1f71c0aa5ab6_31 (s i : String) :
    listedPair_1f71c0aa5ab6_31 s i = true ↔ s ∈ (["外事", "商务", "体育", "文化和旅游"] : List String) ∧ i ∈ (["团组", "人员"] : List String) := by
  simp only [listedPair_1f71c0aa5ab6_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1f71c0aa5ab6_31 "外事" "团组" = true := by decide
example : listedPair_1f71c0aa5ab6_31 "文化和旅游" "人员" = true := by decide
example : listedPair_1f71c0aa5ab6_31 "外事" "未列事项" = false := by decide
example : listedPair_1f71c0aa5ab6_31 "未列对象" "人员" = false := by decide

/- 《黑龙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734
原文节选
第五条（节选）　加强国防教育是社会主义精神文明建设的重要内容，是全社会的共同责任。
公共事项、地方职责及规范适用范围
-/
-- 首句的责任范围。第一项取「加强国防教育」这类主体或条件，第二项取「全社会的共同责任」这类对应事项。
def listedPair_6a34983e078d_5 (scope item : String) : Bool :=
  (["加强国防教育"] : List String).contains scope && (["全社会的共同责任"] : List String).contains item
theorem rule_6a34983e078d_5 (s i : String) :
    listedPair_6a34983e078d_5 s i = true ↔ s ∈ (["加强国防教育"] : List String) ∧ i ∈ (["全社会的共同责任"] : List String) := by
  simp only [listedPair_6a34983e078d_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6a34983e078d_5 "加强国防教育" "全社会的共同责任" = true := by decide
example : listedPair_6a34983e078d_5 "加强国防教育" "全社会的共同责任" = true := by decide
example : listedPair_6a34983e078d_5 "加强国防教育" "未列事项" = false := by decide
example : listedPair_6a34983e078d_5 "未列对象" "全社会的共同责任" = false := by decide

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第二十七条（节选）　使用本民族语言文字的少数民族人口较多的市，应办好用少数民族语言文字开办的广播、电视节目和报刊。
公共事项、地方职责及规范适用范围
-/
-- 以市内使用本民族语言文字的少数民族人口较多为前提。第一项取「少数民族语言文字」这类主体或条件，第二项取「广播」这类对应事项。
def listedPair_ffe702c5e8ef_27 (scope item : String) : Bool :=
  (["少数民族语言文字"] : List String).contains scope && (["广播", "电视节目", "报刊"] : List String).contains item
theorem rule_ffe702c5e8ef_27 (s i : String) :
    listedPair_ffe702c5e8ef_27 s i = true ↔ s ∈ (["少数民族语言文字"] : List String) ∧ i ∈ (["广播", "电视节目", "报刊"] : List String) := by
  simp only [listedPair_ffe702c5e8ef_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ffe702c5e8ef_27 "少数民族语言文字" "广播" = true := by decide
example : listedPair_ffe702c5e8ef_27 "少数民族语言文字" "报刊" = true := by decide
example : listedPair_ffe702c5e8ef_27 "少数民族语言文字" "未列事项" = false := by decide
example : listedPair_ffe702c5e8ef_27 "未列对象" "报刊" = false := by decide

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第三条（节选）　全民所有制单位购建和依法收归国有的房产，为全民所有;集体所有制单位购建的房产，为集体所有。
公共事项、地方职责及规范适用范围
-/
-- 限房产归属的第一分支。第一项取「全民所有制单位购建」这类主体或条件，第二项取「全民所有」这类对应事项。
def listedPair_3cb78e362f64_3 (scope item : String) : Bool :=
  (["全民所有制单位购建", "依法收归国有"] : List String).contains scope && (["全民所有"] : List String).contains item
theorem rule_3cb78e362f64_3 (s i : String) :
    listedPair_3cb78e362f64_3 s i = true ↔ s ∈ (["全民所有制单位购建", "依法收归国有"] : List String) ∧ i ∈ (["全民所有"] : List String) := by
  simp only [listedPair_3cb78e362f64_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_3cb78e362f64_3 "全民所有制单位购建" "全民所有" = true := by decide
example : listedPair_3cb78e362f64_3 "依法收归国有" "全民所有" = true := by decide
example : listedPair_3cb78e362f64_3 "全民所有制单位购建" "未列事项" = false := by decide
example : listedPair_3cb78e362f64_3 "未列对象" "全民所有" = false := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第十条（节选）　鼓励平时开发利用人民防空工程和设施为经济建设和人民生活服务。
公共事项、地方职责及规范适用范围
-/
-- 鼓励平时开发利用服务的方向与对象。第一项取「经济建设」这类主体或条件，第二项取「人民防空工程和设施」这类对应事项。
def listedPair_93bd5f27463b_10 (scope item : String) : Bool :=
  (["经济建设", "人民生活"] : List String).contains scope && (["人民防空工程和设施"] : List String).contains item
theorem rule_93bd5f27463b_10 (s i : String) :
    listedPair_93bd5f27463b_10 s i = true ↔ s ∈ (["经济建设", "人民生活"] : List String) ∧ i ∈ (["人民防空工程和设施"] : List String) := by
  simp only [listedPair_93bd5f27463b_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_93bd5f27463b_10 "经济建设" "人民防空工程和设施" = true := by decide
example : listedPair_93bd5f27463b_10 "人民生活" "人民防空工程和设施" = true := by decide
example : listedPair_93bd5f27463b_10 "经济建设" "未列事项" = false := by decide
example : listedPair_93bd5f27463b_10 "未列对象" "人民防空工程和设施" = false := by decide

/- 《黑龙江省实施《中华人民共和国人民防空法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41
原文节选
第十三条（节选）　城市地下空间开发利用应当实行与人民防空相结合的原则。
公共事项、地方职责及规范适用范围
-/
-- 应当相结合的事项。第一项取「城市地下空间开发利用」这类主体或条件，第二项取「人民防空」这类对应事项。
def listedPair_93bd5f27463b_13 (scope item : String) : Bool :=
  (["城市地下空间开发利用"] : List String).contains scope && (["人民防空"] : List String).contains item
theorem rule_93bd5f27463b_13 (s i : String) :
    listedPair_93bd5f27463b_13 s i = true ↔ s ∈ (["城市地下空间开发利用"] : List String) ∧ i ∈ (["人民防空"] : List String) := by
  simp only [listedPair_93bd5f27463b_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_93bd5f27463b_13 "城市地下空间开发利用" "人民防空" = true := by decide
example : listedPair_93bd5f27463b_13 "城市地下空间开发利用" "人民防空" = true := by decide
example : listedPair_93bd5f27463b_13 "城市地下空间开发利用" "未列事项" = false := by decide
example : listedPair_93bd5f27463b_13 "未列对象" "人民防空" = false := by decide

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第二十六条（节选）　省级审计机关财经违纪举报中心，市（行署）、县（市）审计机关专、兼职人员，负责办理财政、财务收支违纪行为以及其他财经违纪行为的举报事项。
公共事项、地方职责及规范适用范围
-/
-- 省级机构负责的部分举报事项。第一项取「省级审计机关财经违纪举报中心」这类主体或条件，第二项取「财务收支违纪行为」这类对应事项。
def listedPair_b8b5bce993c6_26 (scope item : String) : Bool :=
  (["省级审计机关财经违纪举报中心"] : List String).contains scope && (["财务收支违纪行为", "其他财经违纪行为"] : List String).contains item
theorem rule_b8b5bce993c6_26 (s i : String) :
    listedPair_b8b5bce993c6_26 s i = true ↔ s ∈ (["省级审计机关财经违纪举报中心"] : List String) ∧ i ∈ (["财务收支违纪行为", "其他财经违纪行为"] : List String) := by
  simp only [listedPair_b8b5bce993c6_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b8b5bce993c6_26 "省级审计机关财经违纪举报中心" "财务收支违纪行为" = true := by decide
example : listedPair_b8b5bce993c6_26 "省级审计机关财经违纪举报中心" "其他财经违纪行为" = true := by decide
example : listedPair_b8b5bce993c6_26 "省级审计机关财经违纪举报中心" "未列事项" = false := by decide
example : listedPair_b8b5bce993c6_26 "未列对象" "其他财经违纪行为" = false := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第十二条（节选）　建设工程项目在建设过程中，公安消防、人民防空、环境保护、燃气、供热、给排水、电气、信息、智能、电梯等专项配套建设工程应当与建设项目主体建设工程同步设计、同步施工、同步验收。
公共事项、地方职责及规范适用范围
-/
-- 列举配套工程与主体工程须同步的三个环节。第一项取「环境保护」这类主体或条件，第二项取「同步设计」这类对应事项。
def listedPair_751d72f078e2_12 (scope item : String) : Bool :=
  (["环境保护", "燃气", "供热", "给排水", "电气", "信息", "智能", "电梯"] : List String).contains scope && (["同步设计", "同步施工", "同步验收"] : List String).contains item
theorem rule_751d72f078e2_12 (s i : String) :
    listedPair_751d72f078e2_12 s i = true ↔ s ∈ (["环境保护", "燃气", "供热", "给排水", "电气", "信息", "智能", "电梯"] : List String) ∧ i ∈ (["同步设计", "同步施工", "同步验收"] : List String) := by
  simp only [listedPair_751d72f078e2_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_751d72f078e2_12 "环境保护" "同步设计" = true := by decide
example : listedPair_751d72f078e2_12 "电梯" "同步验收" = true := by decide
example : listedPair_751d72f078e2_12 "环境保护" "未列事项" = false := by decide
example : listedPair_751d72f078e2_12 "未列对象" "同步验收" = false := by decide

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第八条（节选）　技术市场交易形式：通过开办常设的技术开发、技术转让、技术咨询和技术服务贸易机构（以下简称技术贸易机构）举办技术交易会、招标会以及买卖双方进行技术交易活动等。
公共事项、地方职责及规范适用范围
-/
-- 明列的交易组织方式。第一项取「技术市场交易形式」这类主体或条件，第二项取「技术交易会」这类对应事项。
def listedPair_67b1e7f64844_8 (scope item : String) : Bool :=
  (["技术市场交易形式"] : List String).contains scope && (["技术交易会", "招标会"] : List String).contains item
theorem rule_67b1e7f64844_8 (s i : String) :
    listedPair_67b1e7f64844_8 s i = true ↔ s ∈ (["技术市场交易形式"] : List String) ∧ i ∈ (["技术交易会", "招标会"] : List String) := by
  simp only [listedPair_67b1e7f64844_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_67b1e7f64844_8 "技术市场交易形式" "技术交易会" = true := by decide
example : listedPair_67b1e7f64844_8 "技术市场交易形式" "招标会" = true := by decide
example : listedPair_67b1e7f64844_8 "技术市场交易形式" "未列事项" = false := by decide
example : listedPair_67b1e7f64844_8 "未列对象" "招标会" = false := by decide

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第五条（节选）　民族乡应发挥本地优势，自力更生、艰苦创业，不断增强自身发展活力。
公共事项、地方职责及规范适用范围
-/
-- 增强发展活力的要求。第一项取「民族乡」这类主体或条件，第二项取「自力更生」这类对应事项。
def listedPair_8d80eb2d91e9_5 (scope item : String) : Bool :=
  (["民族乡"] : List String).contains scope && (["自力更生", "艰苦创业"] : List String).contains item
theorem rule_8d80eb2d91e9_5 (s i : String) :
    listedPair_8d80eb2d91e9_5 s i = true ↔ s ∈ (["民族乡"] : List String) ∧ i ∈ (["自力更生", "艰苦创业"] : List String) := by
  simp only [listedPair_8d80eb2d91e9_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8d80eb2d91e9_5 "民族乡" "自力更生" = true := by decide
example : listedPair_8d80eb2d91e9_5 "民族乡" "艰苦创业" = true := by decide
example : listedPair_8d80eb2d91e9_5 "民族乡" "未列事项" = false := by decide
example : listedPair_8d80eb2d91e9_5 "未列对象" "艰苦创业" = false := by decide

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第七条（节选）　民族乡保障各民族都有使用本民族语言文字的自由，保持或改革风俗习惯的自由，信仰宗教的自由。
公共事项、地方职责及规范适用范围
-/
-- 民族乡保障的自由。第一项取「各民族」这类主体或条件，第二项取「使用本民族语言文字」这类对应事项。
def listedPair_8d80eb2d91e9_7 (scope item : String) : Bool :=
  (["各民族"] : List String).contains scope && (["使用本民族语言文字", "保持或改革风俗习惯", "信仰宗教"] : List String).contains item
theorem rule_8d80eb2d91e9_7 (s i : String) :
    listedPair_8d80eb2d91e9_7 s i = true ↔ s ∈ (["各民族"] : List String) ∧ i ∈ (["使用本民族语言文字", "保持或改革风俗习惯", "信仰宗教"] : List String) := by
  simp only [listedPair_8d80eb2d91e9_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8d80eb2d91e9_7 "各民族" "使用本民族语言文字" = true := by decide
example : listedPair_8d80eb2d91e9_7 "各民族" "信仰宗教" = true := by decide
example : listedPair_8d80eb2d91e9_7 "各民族" "未列事项" = false := by decide
example : listedPair_8d80eb2d91e9_7 "未列对象" "信仰宗教" = false := by decide

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第十八条（节选）　以牧业生产为主的民族乡生产的粮食主要用于自食和发展畜牧业，有定购任务的，积极完成任务。
公共事项、地方职责及规范适用范围
-/
-- 所产粮食的主要用途。第一项取「以牧业生产为主的民族乡」这类主体或条件，第二项取「自食」这类对应事项。
def listedPair_8d80eb2d91e9_18 (scope item : String) : Bool :=
  (["以牧业生产为主的民族乡"] : List String).contains scope && (["自食", "发展畜牧业"] : List String).contains item
theorem rule_8d80eb2d91e9_18 (s i : String) :
    listedPair_8d80eb2d91e9_18 s i = true ↔ s ∈ (["以牧业生产为主的民族乡"] : List String) ∧ i ∈ (["自食", "发展畜牧业"] : List String) := by
  simp only [listedPair_8d80eb2d91e9_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8d80eb2d91e9_18 "以牧业生产为主的民族乡" "自食" = true := by decide
example : listedPair_8d80eb2d91e9_18 "以牧业生产为主的民族乡" "发展畜牧业" = true := by decide
example : listedPair_8d80eb2d91e9_18 "以牧业生产为主的民族乡" "未列事项" = false := by decide
example : listedPair_8d80eb2d91e9_18 "未列对象" "发展畜牧业" = false := by decide

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第二十四条（节选）　信贷部门应对经济发展滞后的民族乡用于生产建设、资源开发、兴办企业和少数民族用品生产方面的贷款应用优先安排\"。
公共事项、地方职责及规范适用范围
-/
-- 信贷部门优先安排贷款的用途。第一项取「经济发展滞后的民族乡」这类主体或条件，第二项取「生产建设」这类对应事项。
def listedPair_8d80eb2d91e9_24 (scope item : String) : Bool :=
  (["经济发展滞后的民族乡"] : List String).contains scope && (["生产建设", "资源开发", "兴办企业", "少数民族用品生产"] : List String).contains item
theorem rule_8d80eb2d91e9_24 (s i : String) :
    listedPair_8d80eb2d91e9_24 s i = true ↔ s ∈ (["经济发展滞后的民族乡"] : List String) ∧ i ∈ (["生产建设", "资源开发", "兴办企业", "少数民族用品生产"] : List String) := by
  simp only [listedPair_8d80eb2d91e9_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8d80eb2d91e9_24 "经济发展滞后的民族乡" "生产建设" = true := by decide
example : listedPair_8d80eb2d91e9_24 "经济发展滞后的民族乡" "少数民族用品生产" = true := by decide
example : listedPair_8d80eb2d91e9_24 "经济发展滞后的民族乡" "未列事项" = false := by decide
example : listedPair_8d80eb2d91e9_24 "未列对象" "少数民族用品生产" = false := by decide

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第二十六条（节选）　民族乡应重视科学技术普及工作，引进和推广先进科学技术，不断提高少数民族的科技素质。
公共事项、地方职责及规范适用范围
-/
-- 针对先进科学技术的行动。第一项取「民族乡」这类主体或条件，第二项取「引进」这类对应事项。
def listedPair_8d80eb2d91e9_26 (scope item : String) : Bool :=
  (["民族乡"] : List String).contains scope && (["引进", "推广"] : List String).contains item
theorem rule_8d80eb2d91e9_26 (s i : String) :
    listedPair_8d80eb2d91e9_26 s i = true ↔ s ∈ (["民族乡"] : List String) ∧ i ∈ (["引进", "推广"] : List String) := by
  simp only [listedPair_8d80eb2d91e9_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8d80eb2d91e9_26 "民族乡" "引进" = true := by decide
example : listedPair_8d80eb2d91e9_26 "民族乡" "推广" = true := by decide
example : listedPair_8d80eb2d91e9_26 "民族乡" "未列事项" = false := by decide
example : listedPair_8d80eb2d91e9_26 "未列对象" "推广" = false := by decide

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第三十条（节选）　民族乡要丰富民族文化生活，努力继承发掘、整理和提高民族文化遗产，办好文化站、电影院、广播站等文化事业。
公共事项、地方职责及规范适用范围
-/
-- 应办好的文化事业。第一项取「民族乡」这类主体或条件，第二项取「文化站」这类对应事项。
def listedPair_8d80eb2d91e9_30 (scope item : String) : Bool :=
  (["民族乡"] : List String).contains scope && (["文化站", "电影院", "广播站"] : List String).contains item
theorem rule_8d80eb2d91e9_30 (s i : String) :
    listedPair_8d80eb2d91e9_30 s i = true ↔ s ∈ (["民族乡"] : List String) ∧ i ∈ (["文化站", "电影院", "广播站"] : List String) := by
  simp only [listedPair_8d80eb2d91e9_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8d80eb2d91e9_30 "民族乡" "文化站" = true := by decide
example : listedPair_8d80eb2d91e9_30 "民族乡" "广播站" = true := by decide
example : listedPair_8d80eb2d91e9_30 "民族乡" "未列事项" = false := by decide
example : listedPair_8d80eb2d91e9_30 "未列对象" "广播站" = false := by decide

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第十八条（节选）　不准擅自在河滩、湖泊、蓄滞洪区、行洪区及水库库区内围垦造田、修建建筑物和其他工程设施。
公共事项、地方职责及规范适用范围
-/
-- 禁止擅自实施的部分活动及地域。第一项取「河滩」这类主体或条件，第二项取「围垦造田」这类对应事项。
def listedPair_8db6c6f9919e_18 (scope item : String) : Bool :=
  (["河滩", "湖泊", "蓄滞洪区", "行洪区", "水库库区"] : List String).contains scope && (["围垦造田", "修建建筑物"] : List String).contains item
theorem rule_8db6c6f9919e_18 (s i : String) :
    listedPair_8db6c6f9919e_18 s i = true ↔ s ∈ (["河滩", "湖泊", "蓄滞洪区", "行洪区", "水库库区"] : List String) ∧ i ∈ (["围垦造田", "修建建筑物"] : List String) := by
  simp only [listedPair_8db6c6f9919e_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8db6c6f9919e_18 "河滩" "围垦造田" = true := by decide
example : listedPair_8db6c6f9919e_18 "水库库区" "修建建筑物" = true := by decide
example : listedPair_8db6c6f9919e_18 "河滩" "未列事项" = false := by decide
example : listedPair_8db6c6f9919e_18 "未列对象" "修建建筑物" = false := by decide

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第十八条（节选）　国家通用语言文字以《汉语拼音方案》作为拼写和注音工具。
公共事项、地方职责及规范适用范围
-/
-- 国家通用语言文字的工具和用途。第一项取「汉语拼音方案」这类主体或条件，第二项取「拼写」这类对应事项。
def listedPair_eb04d6a5d824_18 (scope item : String) : Bool :=
  (["汉语拼音方案"] : List String).contains scope && (["拼写", "注音"] : List String).contains item
theorem rule_eb04d6a5d824_18 (s i : String) :
    listedPair_eb04d6a5d824_18 s i = true ↔ s ∈ (["汉语拼音方案"] : List String) ∧ i ∈ (["拼写", "注音"] : List String) := by
  simp only [listedPair_eb04d6a5d824_18, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_eb04d6a5d824_18 "汉语拼音方案" "拼写" = true := by decide
example : listedPair_eb04d6a5d824_18 "汉语拼音方案" "注音" = true := by decide
example : listedPair_eb04d6a5d824_18 "汉语拼音方案" "未列事项" = false := by decide
example : listedPair_eb04d6a5d824_18 "未列对象" "注音" = false := by decide

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第五条（节选）　参加爱国卫生活动是每个公民的权利和义务。
公共事项、地方职责及规范适用范围
-/
-- 对每个公民并存的两重性质。第一项取「参加爱国卫生活动」这类主体或条件，第二项取「权利」这类对应事项。
def listedPair_7ef417de5629_5 (scope item : String) : Bool :=
  (["参加爱国卫生活动"] : List String).contains scope && (["权利", "义务"] : List String).contains item
theorem rule_7ef417de5629_5 (s i : String) :
    listedPair_7ef417de5629_5 s i = true ↔ s ∈ (["参加爱国卫生活动"] : List String) ∧ i ∈ (["权利", "义务"] : List String) := by
  simp only [listedPair_7ef417de5629_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7ef417de5629_5 "参加爱国卫生活动" "权利" = true := by decide
example : listedPair_7ef417de5629_5 "参加爱国卫生活动" "义务" = true := by decide
example : listedPair_7ef417de5629_5 "参加爱国卫生活动" "未列事项" = false := by decide
example : listedPair_7ef417de5629_5 "未列对象" "义务" = false := by decide

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第三条（节选）　油气田治安保卫工作实行政府、社会和油气企业相结合，预防、宣传和奖惩相结合的原则。
公共事项、地方职责及规范适用范围
-/
-- 主体相结合原则，不涉及具体措施。第一项取「政府」这类主体或条件，第二项取「油气田治安保卫工作」这类对应事项。
def listedPair_99e94f673fd2_3 (scope item : String) : Bool :=
  (["政府", "社会", "油气企业"] : List String).contains scope && (["油气田治安保卫工作"] : List String).contains item
theorem rule_99e94f673fd2_3 (s i : String) :
    listedPair_99e94f673fd2_3 s i = true ↔ s ∈ (["政府", "社会", "油气企业"] : List String) ∧ i ∈ (["油气田治安保卫工作"] : List String) := by
  simp only [listedPair_99e94f673fd2_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_99e94f673fd2_3 "政府" "油气田治安保卫工作" = true := by decide
example : listedPair_99e94f673fd2_3 "油气企业" "油气田治安保卫工作" = true := by decide
example : listedPair_99e94f673fd2_3 "政府" "未列事项" = false := by decide
example : listedPair_99e94f673fd2_3 "未列对象" "油气田治安保卫工作" = false := by decide

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第八条（节选）　科协表彰奖励本团体的科学技术工作者中的先进模范人物，并向社会广泛宣传，积极发现人才、举荐人才。
公共事项、地方职责及规范适用范围
-/
-- 人才工作事项。第一项取「科协」这类主体或条件，第二项取「发现人才」这类对应事项。
def listedPair_c65493e8105c_8 (scope item : String) : Bool :=
  (["科协"] : List String).contains scope && (["发现人才", "举荐人才"] : List String).contains item
theorem rule_c65493e8105c_8 (s i : String) :
    listedPair_c65493e8105c_8 s i = true ↔ s ∈ (["科协"] : List String) ∧ i ∈ (["发现人才", "举荐人才"] : List String) := by
  simp only [listedPair_c65493e8105c_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c65493e8105c_8 "科协" "发现人才" = true := by decide
example : listedPair_c65493e8105c_8 "科协" "举荐人才" = true := by decide
example : listedPair_c65493e8105c_8 "科协" "未列事项" = false := by decide
example : listedPair_c65493e8105c_8 "未列对象" "举荐人才" = false := by decide

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第四十一条（节选）　构建结构合理、布局优化、功能配套、运作高效的现代化物流网络体系，提高运输效率和车辆实载率，降低空驶率。
公共事项、地方职责及规范适用范围
-/
-- 构建物流体系的目标特征。第一项取「现代化物流网络体系」这类主体或条件，第二项取「结构合理」这类对应事项。
def listedPair_bfb2189f743e_41 (scope item : String) : Bool :=
  (["现代化物流网络体系"] : List String).contains scope && (["结构合理", "布局优化", "功能配套", "运作高效"] : List String).contains item
theorem rule_bfb2189f743e_41 (s i : String) :
    listedPair_bfb2189f743e_41 s i = true ↔ s ∈ (["现代化物流网络体系"] : List String) ∧ i ∈ (["结构合理", "布局优化", "功能配套", "运作高效"] : List String) := by
  simp only [listedPair_bfb2189f743e_41, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bfb2189f743e_41 "现代化物流网络体系" "结构合理" = true := by decide
example : listedPair_bfb2189f743e_41 "现代化物流网络体系" "运作高效" = true := by decide
example : listedPair_bfb2189f743e_41 "现代化物流网络体系" "未列事项" = false := by decide
example : listedPair_bfb2189f743e_41 "未列对象" "运作高效" = false := by decide

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第三十七条（节选）　本条例第二十条、第二十六条、第二十七条第一款、第二十八条关于邮政企业的规定，适用于快递企业。
公共事项、地方职责及规范适用范围
-/
-- 仅引用所列条款中关于邮政企业的规定。第一项取「第二十条」这类主体或条件，第二项取「快递企业」这类对应事项。
def listedPair_1189bf0ba1b8_37 (scope item : String) : Bool :=
  (["第二十条", "第二十六条", "第二十七条第一款", "第二十八条"] : List String).contains scope && (["快递企业"] : List String).contains item
theorem rule_1189bf0ba1b8_37 (s i : String) :
    listedPair_1189bf0ba1b8_37 s i = true ↔ s ∈ (["第二十条", "第二十六条", "第二十七条第一款", "第二十八条"] : List String) ∧ i ∈ (["快递企业"] : List String) := by
  simp only [listedPair_1189bf0ba1b8_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1189bf0ba1b8_37 "第二十条" "快递企业" = true := by decide
example : listedPair_1189bf0ba1b8_37 "第二十八条" "快递企业" = true := by decide
example : listedPair_1189bf0ba1b8_37 "第二十条" "未列事项" = false := by decide
example : listedPair_1189bf0ba1b8_37 "未列对象" "快递企业" = false := by decide

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第四条（节选）　野生药材资源实行保护、繁育和合理利用并重的方针，坚持植物药材采集与培育相结合，动物药材猎捕与饲养相结合的原则。
公共事项、地方职责及规范适用范围
-/
-- 并重方针列明的方面。第一项取「野生药材资源」这类主体或条件，第二项取「保护」这类对应事项。
def listedPair_37a3203e9b91_4 (scope item : String) : Bool :=
  (["野生药材资源"] : List String).contains scope && (["保护", "繁育", "合理利用"] : List String).contains item
theorem rule_37a3203e9b91_4 (s i : String) :
    listedPair_37a3203e9b91_4 s i = true ↔ s ∈ (["野生药材资源"] : List String) ∧ i ∈ (["保护", "繁育", "合理利用"] : List String) := by
  simp only [listedPair_37a3203e9b91_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_37a3203e9b91_4 "野生药材资源" "保护" = true := by decide
example : listedPair_37a3203e9b91_4 "野生药材资源" "合理利用" = true := by decide
example : listedPair_37a3203e9b91_4 "野生药材资源" "未列事项" = false := by decide
example : listedPair_37a3203e9b91_4 "未列对象" "合理利用" = false := by decide

end LocalLaw.Supplement
