import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第二十九条（节选）　对能产生显著经济、社会或环境效益的项目，企业通过向金融机构贷款等方式融资时，市财政和开发区财政可以给予一定补贴。
可选办理方式
-/
def check_da0d7566ae59_29 : Rule := ⟨"对能产生显著经济、社会或环境效益的项目，企业通过向金融机构贷款等方式融资时，市财政和开发区财政", none, none, .method, "给予", "一定补贴"⟩
theorem rule_da0d7566ae59_29 (e : Evidence) (c : Claim) :
    review check_da0d7566ae59_29 e c = .supported ↔ supported check_da0d7566ae59_29 e c :=
  supported_iff check_da0d7566ae59_29 e c
example : tests check_da0d7566ae59_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第三十条（节选）　开发区经依法批准可以建立保税仓库和保税加工区。
可选组织及规划
-/
def check_da0d7566ae59_30 : Rule := ⟨"开发区经依法批准", none, none, .organization, "建立", "保税仓库和保税加工区"⟩
theorem rule_da0d7566ae59_30 (e : Evidence) (c : Claim) :
    review check_da0d7566ae59_30 e c = .supported ↔ supported check_da0d7566ae59_30 e c :=
  supported_iff check_da0d7566ae59_30 e c
example : tests check_da0d7566ae59_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第二十条（节选）　村（居）民委员会、住宅小区业主委员会可以组织制定公约，
可选组织及规划
-/
def check_858182c09009_20 : Rule := ⟨"村（居）民委员会、住宅小区业主委员会", none, none, .organization, "组织", "制定公约"⟩
theorem rule_858182c09009_20 (e : Evidence) (c : Claim) :
    review check_858182c09009_20 e c = .supported ↔ supported check_858182c09009_20 e c :=
  supported_iff check_858182c09009_20 e c
example : tests check_858182c09009_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_1cf7b48db569_28 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_1cf7b48db569_28 (e : Evidence) (c : Claim) :
    review check_1cf7b48db569_28 e c = .supported ↔ supported check_1cf7b48db569_28 e c :=
  supported_iff check_1cf7b48db569_28 e c
example : tests check_1cf7b48db569_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第三十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_1cf7b48db569_30 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_1cf7b48db569_30 (e : Evidence) (c : Claim) :
    review check_1cf7b48db569_30 e c = .supported ↔ supported check_1cf7b48db569_30 e c :=
  supported_iff check_1cf7b48db569_30 e c
example : tests check_1cf7b48db569_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第三十六条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_1cf7b48db569_36 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_1cf7b48db569_36 (e : Evidence) (c : Claim) :
    review check_1cf7b48db569_36 e c = .supported ↔ supported check_1cf7b48db569_36 e c :=
  supported_iff check_1cf7b48db569_36 e c
example : tests check_1cf7b48db569_36 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第五十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_1cf7b48db569_50 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_1cf7b48db569_50 (e : Evidence) (c : Claim) :
    review check_1cf7b48db569_50 e c = .supported ↔ supported check_1cf7b48db569_50 e c :=
  supported_iff check_1cf7b48db569_50 e c
example : tests check_1cf7b48db569_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第五十一条（节选）　列入常务委员会会议审议的法规案，因重大问题存在较大分歧意见搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_1cf7b48db569_51 : Rule := ⟨"列入常务委员会会议审议的法规案，因重大问题存在较大分歧意见搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_1cf7b48db569_51 (e : Evidence) (c : Claim) :
    review check_1cf7b48db569_51 e c = .supported ↔ supported check_1cf7b48db569_51 e c :=
  supported_iff check_1cf7b48db569_51 e c
example : tests check_1cf7b48db569_51 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第六十二条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人可以同时提出修改或者废止本市其他地方性法规相关规定的议案。
可选申请及提议
-/
def check_1cf7b48db569_62 : Rule := ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", none, some "同时", .request, "提出", "修改或者废止本市其他地方性法规相关规定的议案"⟩
theorem rule_1cf7b48db569_62 (e : Evidence) (c : Claim) :
    review check_1cf7b48db569_62 e c = .supported ↔ supported check_1cf7b48db569_62 e c :=
  supported_iff check_1cf7b48db569_62 e c
example : tests check_1cf7b48db569_62 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第六十九条（节选）　立法调研、立法评估、法规清理等立法相关工作可以委托有关专家、教学科研单位、社会组织进行。
可选委托、授权及邀请
-/
def check_1cf7b48db569_69 : Rule := ⟨"立法调研、立法评估、法规清理等立法相关工作", none, none, .entrust, "委托", "有关专家、教学科研单位、社会组织进行"⟩
theorem rule_1cf7b48db569_69 (e : Evidence) (c : Claim) :
    review check_1cf7b48db569_69 e c = .supported ↔ supported check_1cf7b48db569_69 e c :=
  supported_iff check_1cf7b48db569_69 e c
example : tests check_1cf7b48db569_69 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第三条（节选）　生态保护地带内可以根据需要设立自然保护小区。
可选组织及规划
-/
def check_594d0714b7a3_3 : Rule := ⟨"生态保护地带内", none, some "根据需要", .organization, "设立", "自然保护小区"⟩
theorem rule_594d0714b7a3_3 (e : Evidence) (c : Claim) :
    review check_594d0714b7a3_3 e c = .supported ↔ supported check_594d0714b7a3_3 e c :=
  supported_iff check_594d0714b7a3_3 e c
example : tests check_594d0714b7a3_3 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第五条（节选）　市人民政府根据道路和交通流量、环境承载能力的具体状况，可以实施车辆保有量及种类调控等交通管理措施。
可选办理方式
-/
def check_c0ea741b3101_5 : Rule := ⟨"市人民政府根据道路和交通流量、环境承载能力的具体状况，", none, none, .method, "实施", "车辆保有量及种类调控等交通管理措施"⟩
theorem rule_c0ea741b3101_5 (e : Evidence) (c : Claim) :
    review check_c0ea741b3101_5 e c = .supported ↔ supported check_c0ea741b3101_5 e c :=
  supported_iff check_c0ea741b3101_5 e c
example : tests check_c0ea741b3101_5 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第十四条（节选）　经济技术开发区的土地使用权可以依法采取出让、出租、作价入股等方式有偿使用；
可选办理方式
-/
def check_be165f0c0486_14 : Rule := ⟨"经济技术开发区的土地使用权", none, some "依法", .method, "采取", "出让、出租、作价入股等方式有偿使用"⟩
theorem rule_be165f0c0486_14 (e : Evidence) (c : Claim) :
    review check_be165f0c0486_14 e c = .supported ↔ supported check_be165f0c0486_14 e c :=
  supported_iff check_be165f0c0486_14 e c
example : tests check_be165f0c0486_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第十九条（节选）　鼓励在经济技术开发区投资兴建和经营供水、供气、供电、排水、道路、环境污染防治以及其他基础设施，对经济技术开发区基础设施建设项目可以实行贷款贴息政策。
可选办理方式
-/
def check_be165f0c0486_19 : Rule := ⟨"鼓励在经济技术开发区投资兴建和经营供水、供气、供电、排水、道路、环境污染防治以及其他基础设施，对经济技术开发区基础设施建设项目", none, none, .method, "实行", "贷款贴息政策"⟩
theorem rule_be165f0c0486_19 (e : Evidence) (c : Claim) :
    review check_be165f0c0486_19 e c = .supported ↔ supported check_be165f0c0486_19 e c :=
  supported_iff check_be165f0c0486_19 e c
example : tests check_be165f0c0486_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第三十二条（节选）　市人民政府可以安排专项经费或者以其他形式，
可选组织及规划
-/
def check_be165f0c0486_32 : Rule := ⟨"市人民政府", none, none, .organization, "安排", "专项经费或者以其他形式"⟩
theorem rule_be165f0c0486_32 (e : Evidence) (c : Claim) :
    review check_be165f0c0486_32 e c = .supported ↔ supported check_be165f0c0486_32 e c :=
  supported_iff check_be165f0c0486_32 e c
example : tests check_be165f0c0486_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
