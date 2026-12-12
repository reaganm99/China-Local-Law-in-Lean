import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第六条（节选）　通过依法出让或转让，境内外投资者可以取得土地的使用权。
可选办理方式
-/
def check_c878bac02b72_6 : Rule := ⟨"通过依法出让或转让，境内外投资者", none, none, .method, "取得", "土地的使用权"⟩
theorem rule_c878bac02b72_6 (e : Evidence) (c : Claim) :
    review check_c878bac02b72_6 e c = .supported ↔ supported check_c878bac02b72_6 e c :=
  supported_iff check_c878bac02b72_6 e c
example : tests check_c878bac02b72_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第十九条（节选）　发生在本行政区域外的专利侵权纠纷，专利权人可以请求市管理专利工作的部门提供指导帮助，
可选申请及提议
-/
def check_515045575a24_19 : Rule := ⟨"发生在本行政区域外的专利侵权纠纷，专利权人", none, none, .request, "请求", "市管理专利工作的部门提供指导帮助"⟩
theorem rule_515045575a24_19 (e : Evidence) (c : Claim) :
    review check_515045575a24_19 e c = .supported ↔ supported check_515045575a24_19 e c :=
  supported_iff check_515045575a24_19 e c
example : tests check_515045575a24_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第二十条（节选）　市管理专利工作的部门处理专利纠纷时，根据工作需要或当事人的请求，可以组织专家咨询或委托有关单位进行技术鉴定。
可选组织及规划
-/
def check_515045575a24_20 : Rule := ⟨"市管理专利工作的部门处理专利纠纷时，根据工作需要或当事人的请求，", none, none, .organization, "组织", "专家咨询或委托有关单位进行技术鉴定"⟩
theorem rule_515045575a24_20 (e : Evidence) (c : Claim) :
    review check_515045575a24_20 e c = .supported ↔ supported check_515045575a24_20 e c :=
  supported_iff check_515045575a24_20 e c
example : tests check_515045575a24_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第十五条（节选）　人民调解委员会根据需要，经设立该人民调解委员会的组织同意，可以聘任调解员和调解信息员。
可选办理方式
-/
def check_dffff1f9936f_15 : Rule := ⟨"人民调解委员会根据需要，经设立该人民调解委员会的组织同意，", some "经设立该人民调解委员会的组织同意", none, .method, "聘任", "调解员和调解信息员"⟩
theorem rule_dffff1f9936f_15 (e : Evidence) (c : Claim) :
    review check_dffff1f9936f_15 e c = .supported ↔ supported check_dffff1f9936f_15 e c :=
  supported_iff check_dffff1f9936f_15 e c
example : tests check_dffff1f9936f_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第十九条（节选）　人民调解员依法调解民间纠纷，受到非法干涉、打击报复的，可以请求司法机关和有关部门依法予以保护。
可选申请及提议
-/
def check_dffff1f9936f_19 : Rule := ⟨"人民调解员依法调解民间纠纷，受到非法干涉、打击报复的，", none, none, .request, "请求", "司法机关和有关部门依法予以保护"⟩
theorem rule_dffff1f9936f_19 (e : Evidence) (c : Claim) :
    review check_dffff1f9936f_19 e c = .supported ↔ supported check_dffff1f9936f_19 e c :=
  supported_iff check_dffff1f9936f_19 e c
example : tests check_dffff1f9936f_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第三十二条（节选）　人民调解委员会调解民间纠纷，可以邀请有关单位或者个人参加，
可选委托、授权及邀请
-/
def check_dffff1f9936f_32 : Rule := ⟨"人民调解委员会调解民间纠纷，", none, none, .entrust, "邀请", "有关单位或者个人参加"⟩
theorem rule_dffff1f9936f_32 (e : Evidence) (c : Claim) :
    review check_dffff1f9936f_32 e c = .supported ↔ supported check_dffff1f9936f_32 e c :=
  supported_iff check_dffff1f9936f_32 e c
example : tests check_dffff1f9936f_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第三十条（节选）　行业集聚或者小企业比较集中的区域，可以开展行业性、区域性工资集体协商，
可选组织及规划
-/
def check_e54f0ca5cc62_30 : Rule := ⟨"行业集聚或者小企业比较集中的区域，", none, none, .organization, "开展", "行业性、区域性工资集体协商"⟩
theorem rule_e54f0ca5cc62_30 (e : Evidence) (c : Claim) :
    review check_e54f0ca5cc62_30 e c = .supported ↔ supported check_e54f0ca5cc62_30 e c :=
  supported_iff check_e54f0ca5cc62_30 e c
example : tests check_e54f0ca5cc62_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第三十三条（节选）　行业性、区域性工资专项集体合同草案可以组织召开行业、区域职工代表大会，
可选议事与提交程序
-/
def check_e54f0ca5cc62_33 : Rule := ⟨"行业性、区域性工资专项集体合同草案", none, none, .convene, "组织召开", "行业、区域职工代表大会"⟩
theorem rule_e54f0ca5cc62_33 (e : Evidence) (c : Claim) :
    review check_e54f0ca5cc62_33 e c = .supported ↔ supported check_e54f0ca5cc62_33 e c :=
  supported_iff check_e54f0ca5cc62_33 e c
example : tests check_e54f0ca5cc62_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第十五条（节选）　经市或者县（市）人民政府批准，在确保公共汽车客运服务设施用地功能及规模的基础上，对公共汽车客运服务设施用地可以依法进行综合利用。
可选办理方式
-/
def check_817154cf3755_15 : Rule := ⟨"经市或者县（市）人民政府批准，在确保公共汽车客运服务设施用地功能及规模的基础上，对公共汽车客运服务设施用地", none, some "依法", .method, "进行", "综合利用"⟩
theorem rule_817154cf3755_15 (e : Evidence) (c : Claim) :
    review check_817154cf3755_15 e c = .supported ↔ supported check_817154cf3755_15 e c :=
  supported_iff check_817154cf3755_15 e c
example : tests check_817154cf3755_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文节选
第十七条（节选）　已经公布的历史风貌区、历史建筑，因保护不力致使其历史文化价值受到严重影响的，经市、县（市）历史文化名城保护委员会审议后，市、县（市）名城保护主管部门可以提请本级人民政府将其列入濒危名单，
可选议事与提交程序
-/
def check_f480ea87c881_17 : Rule := ⟨"已经公布的历史风貌区、历史建筑，因保护不力致使其历史文化价值受到严重影响的，经市、县（市）历史文化名城保护委员会审议后，市、县（市）名城保护主管部门", none, none, .convene, "提请", "本级人民政府将其列入濒危名单"⟩
theorem rule_f480ea87c881_17 (e : Evidence) (c : Claim) :
    review check_f480ea87c881_17 e c = .supported ↔ supported check_f480ea87c881_17 e c :=
  supported_iff check_f480ea87c881_17 e c
example : tests check_f480ea87c881_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第四十条（节选）　导致二人以下（含）重伤的一般事故，区、县（市）人民政府可以委托乡（镇）人民政府、街道办事处进行调查。
可选委托、授权及邀请
-/
def check_818fff0eb814_40 : Rule := ⟨"导致二人以下（含）重伤的一般事故，区、县（市）人民政府", none, none, .entrust, "委托", "乡（镇）人民政府、街道办事处进行调查"⟩
theorem rule_818fff0eb814_40 (e : Evidence) (c : Claim) :
    review check_818fff0eb814_40 e c = .supported ↔ supported check_818fff0eb814_40 e c :=
  supported_iff check_818fff0eb814_40 e c
example : tests check_818fff0eb814_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第三十条（节选）　对从事居民委员会工作三届以上，因正常原因离职后无固定收入的居民委员会成员，不设区的市、市辖区人民政府可以给予适当补助，
可选办理方式
-/
def check_ce621314ae84_30 : Rule := ⟨"对从事居民委员会工作三届以上，因正常原因离职后无固定收入的居民委员会成员，不设区的市、市辖区人民政府", none, none, .method, "给予", "适当补助"⟩
theorem rule_ce621314ae84_30 (e : Evidence) (c : Claim) :
    review check_ce621314ae84_30 e c = .supported ↔ supported check_ce621314ae84_30 e c :=
  supported_iff check_ce621314ae84_30 e c
example : tests check_ce621314ae84_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第三十五条（节选）　市人民政府因维护公共利益需要，经报请省人民政府批准后可以依法采取价格干预措施。
可选办理方式
-/
def check_4aceeae286f2_35 : Rule := ⟨"市人民政府因维护公共利益需要，经报请省人民政府批准后", some "经报请省人民政府批准后", some "依法", .method, "采取", "价格干预措施"⟩
theorem rule_4aceeae286f2_35 (e : Evidence) (c : Claim) :
    review check_4aceeae286f2_35 e c = .supported ↔ supported check_4aceeae286f2_35 e c :=
  supported_iff check_4aceeae286f2_35 e c
example : tests check_4aceeae286f2_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第二十三条（节选）　实行物业管理的居住区，业主可以委托物业服务企业管理；
可选委托、授权及邀请
-/
def check_19a52761a995_23 : Rule := ⟨"实行物业管理的居住区，业主", none, none, .entrust, "委托", "物业服务企业管理"⟩
theorem rule_19a52761a995_23 (e : Evidence) (c : Claim) :
    review check_19a52761a995_23 e c = .supported ↔ supported check_19a52761a995_23 e c :=
  supported_iff check_19a52761a995_23 e c
example : tests check_19a52761a995_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第十一条（节选）　对于特别复杂的市政公用特许经营项目，采用招标方式无法确定特许经营者的，可以采用招募方式确定特许经营者。
可选办理方式
-/
def check_e7856c8760e3_11 : Rule := ⟨"对于特别复杂的市政公用特许经营项目，采用招标方式无法确定特许经营者的，", none, none, .method, "采用", "招募方式确定特许经营者"⟩
theorem rule_e7856c8760e3_11 (e : Evidence) (c : Claim) :
    review check_e7856c8760e3_11 e c = .supported ↔ supported check_e7856c8760e3_11 e c :=
  supported_iff check_e7856c8760e3_11 e c
example : tests check_e7856c8760e3_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第二十三条（节选）　经市政府同意，特许经营者可以获得市政府投资建设或者属于市政府所有的市政公用设施的使用权；
可选办理方式
-/
def check_e7856c8760e3_23 : Rule := ⟨"经市政府同意，特许经营者", some "经市政府同意", none, .method, "获得", "市政府投资建设或者属于市政府所有的市政公用设施的使用权"⟩
theorem rule_e7856c8760e3_23 (e : Evidence) (c : Claim) :
    review check_e7856c8760e3_23 e c = .supported ↔ supported check_e7856c8760e3_23 e c :=
  supported_iff check_e7856c8760e3_23 e c
example : tests check_e7856c8760e3_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第十九条（节选）　市和区、县（市）人民政府认为确有必要予以法律援助的案件，可以指定法律援助机构提供法律援助。
可选委托、授权及邀请
-/
def check_d8f27f9cc890_19 : Rule := ⟨"市和区、县（市）人民政府认为确有必要予以法律援助的案件，", none, none, .entrust, "指定", "法律援助机构提供法律援助"⟩
theorem rule_d8f27f9cc890_19 (e : Evidence) (c : Claim) :
    review check_d8f27f9cc890_19 e c = .supported ↔ supported check_d8f27f9cc890_19 e c :=
  supported_iff check_d8f27f9cc890_19 e c
example : tests check_d8f27f9cc890_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第三十九条（节选）　区、县（市）人民政府可以建立农村地区生活垃圾收集运输队伍，
可选组织及规划
-/
def check_29d522835563_39 : Rule := ⟨"区、县（市）人民政府", none, none, .organization, "建立", "农村地区生活垃圾收集运输队伍"⟩
theorem rule_29d522835563_39 (e : Evidence) (c : Claim) :
    review check_29d522835563_39 e c = .supported ↔ supported check_29d522835563_39 e c :=
  supported_iff check_29d522835563_39 e c
example : tests check_29d522835563_39 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第二十五条（节选）　行业协会、商事仲裁机构以及其他组织或者个人经司法行政部门同意，可以设立商事调解组织，
可选组织及规划
-/
def check_903ecd00d8eb_25 : Rule := ⟨"行业协会、商事仲裁机构以及其他组织或者个人经司法行政部门同意，", none, none, .organization, "设立", "商事调解组织"⟩
theorem rule_903ecd00d8eb_25 (e : Evidence) (c : Claim) :
    review check_903ecd00d8eb_25 e c = .supported ↔ supported check_903ecd00d8eb_25 e c :=
  supported_iff check_903ecd00d8eb_25 e c
example : tests check_903ecd00d8eb_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第三十七条（节选）　市人民政府可以根据本条例有关规定制定具体实施办法。
可选组织及规划
-/
def check_0c87d3256e78_37 : Rule := ⟨"市人民政府", none, some "根据本条例有关规定", .organization, "制定", "具体实施办法"⟩
theorem rule_0c87d3256e78_37 (e : Evidence) (c : Claim) :
    review check_0c87d3256e78_37 e c = .supported ↔ supported check_0c87d3256e78_37 e c :=
  supported_iff check_0c87d3256e78_37 e c
example : tests check_0c87d3256e78_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第八条（节选）　预备项目是法规草案基本成熟，在具备立法条件时，可以提请常务委员会会议审议的项目。
可选议事与提交程序
-/
def check_5a09125f22fb_8 : Rule := ⟨"预备项目是法规草案基本成熟，在具备立法条件时，", none, none, .convene, "提请", "常务委员会会议审议的项目"⟩
theorem rule_5a09125f22fb_8 (e : Evidence) (c : Claim) :
    review check_5a09125f22fb_8 e c = .supported ↔ supported check_5a09125f22fb_8 e c :=
  supported_iff check_5a09125f22fb_8 e c
example : tests check_5a09125f22fb_8 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_5a09125f22fb_21 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_5a09125f22fb_21 (e : Evidence) (c : Claim) :
    review check_5a09125f22fb_21 e c = .supported ↔ supported check_5a09125f22fb_21 e c :=
  supported_iff check_5a09125f22fb_21 e c
example : tests check_5a09125f22fb_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第二十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_5a09125f22fb_23 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_5a09125f22fb_23 (e : Evidence) (c : Claim) :
    review check_5a09125f22fb_23 e c = .supported ↔ supported check_5a09125f22fb_23 e c :=
  supported_iff check_5a09125f22fb_23 e c
example : tests check_5a09125f22fb_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第三十四条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_5a09125f22fb_34 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_5a09125f22fb_34 (e : Evidence) (c : Claim) :
    review check_5a09125f22fb_34 e c = .supported ↔ supported check_5a09125f22fb_34 e c :=
  supported_iff check_5a09125f22fb_34 e c
example : tests check_5a09125f22fb_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第四十五条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_5a09125f22fb_45 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_5a09125f22fb_45 (e : Evidence) (c : Claim) :
    review check_5a09125f22fb_45 e c = .supported ↔ supported check_5a09125f22fb_45 e c :=
  supported_iff check_5a09125f22fb_45 e c
example : tests check_5a09125f22fb_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
