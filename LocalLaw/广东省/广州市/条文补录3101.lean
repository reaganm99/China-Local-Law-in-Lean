import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第二十三条（节选）　为了核对当事人信息、查明案件事实，仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构可以按照规定的条件和程序查询人口信息库、法人单位信息库等政务数据库中的相关数据，
可选申请及提议
-/
def check_30f6a0731878_23 : Rule := ⟨"为了核对当事人信息、查明案件事实，仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构", none, some "按照规定的条件和程序", .request, "查询", "人口信息库、法人单位信息库等政务数据库中的相关数据"⟩
theorem rule_30f6a0731878_23 (e : Evidence) (c : Claim) :
    review check_30f6a0731878_23 e c = .supported ↔ supported check_30f6a0731878_23 e c :=
  supported_iff check_30f6a0731878_23 e c
example : tests check_30f6a0731878_23 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第二十八条（节选）　当事人对组庭等事项没有约定或者约定不明确，导致组庭程序无法进行的，可以请求南沙国际仲裁中心等提供必要的组庭协助服务。
可选申请及提议
-/
def check_30f6a0731878_28 : Rule := ⟨"当事人对组庭等事项没有约定或者约定不明确，导致组庭程序无法进行的，", none, none, .request, "请求", "南沙国际仲裁中心等提供必要的组庭协助服务"⟩
theorem rule_30f6a0731878_28 (e : Evidence) (c : Claim) :
    review check_30f6a0731878_28 e c = .supported ↔ supported check_30f6a0731878_28 e c :=
  supported_iff check_30f6a0731878_28 e c
example : tests check_30f6a0731878_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第七条（节选）　不动产登记机构办理不动产登记业务时，可以委托专业机构开展实地查看、不动产权籍调查成果技术审查、不动产单元号编制、辅助调查等工作，
可选委托、授权及邀请
-/
def check_7def60b050f4_7 : Rule := ⟨"不动产登记机构办理不动产登记业务时，", none, none, .entrust, "委托", "专业机构开展实地查看、不动产权籍调查成果技术审查、不动产单元号编制、辅助调查等工作"⟩
theorem rule_7def60b050f4_7 (e : Evidence) (c : Claim) :
    review check_7def60b050f4_7 e c = .supported ↔ supported check_7def60b050f4_7 e c :=
  supported_iff check_7def60b050f4_7 e c
example : tests check_7def60b050f4_7 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第三十三条（节选）　国有建设用地出让或者划拨后，经批准的保护规划或者详细规划确定需要保护保留的建筑物、构筑物，原不动产权利人放弃保护保留建筑物、构筑物不动产权利的，国有建设用地使用权人可以申请办理保护保留建筑物、构筑物的首次登记。
可选申请及提议
-/
def check_7def60b050f4_33 : Rule := ⟨"国有建设用地出让或者划拨后，经批准的保护规划或者详细规划确定需要保护保留的建筑物、构筑物，原不动产权利人放弃保护保留建筑物、构筑物不动产权利的，国有建设用地使用权人", none, none, .request, "申请", "办理保护保留建筑物、构筑物的首次登记"⟩
theorem rule_7def60b050f4_33 (e : Evidence) (c : Claim) :
    review check_7def60b050f4_33 e c = .supported ↔ supported check_7def60b050f4_33 e c :=
  supported_iff check_7def60b050f4_33 e c
example : tests check_7def60b050f4_33 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第三十四条（节选）　历史遗留的不动产登记问题，市人民政府可以制定具体办法，
可选组织及规划
-/
def check_7def60b050f4_34 : Rule := ⟨"历史遗留的不动产登记问题，市人民政府", none, none, .organization, "制定", "具体办法"⟩
theorem rule_7def60b050f4_34 (e : Evidence) (c : Claim) :
    review check_7def60b050f4_34 e c = .supported ↔ supported check_7def60b050f4_34 e c :=
  supported_iff check_7def60b050f4_34 e c
example : tests check_7def60b050f4_34 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第二十五条（节选）　社区可以聘请心理咨询师或者通过精神科执业医师对存在严重心理行为问题的中小学生提供随访服务。
可选委托、授权及邀请
-/
def check_bdab1d75184a_25 : Rule := ⟨"社区", none, none, .entrust, "聘请", "心理咨询师或者通过精神科执业医师对存在严重心理行为问题的中小学生提供随访服务"⟩
theorem rule_bdab1d75184a_25 (e : Evidence) (c : Claim) :
    review check_bdab1d75184a_25 e c = .supported ↔ supported check_bdab1d75184a_25 e c :=
  supported_iff check_bdab1d75184a_25 e c
example : tests check_bdab1d75184a_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第二十二条（节选）　常务委员会可以根据需要组织市人民代表大会代表，
可选组织及规划
-/
def check_9fcdfb0695fa_22 : Rule := ⟨"常务委员会", none, some "根据需要", .organization, "组织", "市人民代表大会代表"⟩
theorem rule_9fcdfb0695fa_22 (e : Evidence) (c : Claim) :
    review check_9fcdfb0695fa_22 e c = .supported ↔ supported check_9fcdfb0695fa_22 e c :=
  supported_iff check_9fcdfb0695fa_22 e c
example : tests check_9fcdfb0695fa_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第三十三条（节选）　向全民健身事业捐赠资金、设施和器材的，捐赠人可以依法享有留名纪念和税收优惠等权利。
可选办理方式
-/
def check_f8e710213dd4_33 : Rule := ⟨"向全民健身事业捐赠资金、设施和器材的，捐赠人", none, some "依法", .method, "享有", "留名纪念和税收优惠等权利"⟩
theorem rule_f8e710213dd4_33 (e : Evidence) (c : Claim) :
    review check_f8e710213dd4_33 e c = .supported ↔ supported check_f8e710213dd4_33 e c :=
  supported_iff check_f8e710213dd4_33 e c
example : tests check_f8e710213dd4_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第四十七条（节选）　将老年服务相关专业纳入本市职业教育扶持专业，就读老年服务相关专业或者方向的全日制学生可以享受免学费政策。
可选办理方式
-/
def check_9082bdd79955_47 : Rule := ⟨"将老年服务相关专业纳入本市职业教育扶持专业，就读老年服务相关专业或者方向的全日制学生", none, none, .method, "享受", "免学费政策"⟩
theorem rule_9082bdd79955_47 (e : Evidence) (c : Claim) :
    review check_9082bdd79955_47 e c = .supported ↔ supported check_9082bdd79955_47 e c :=
  supported_iff check_9082bdd79955_47 e c
example : tests check_9082bdd79955_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第九条（节选）　遇有重大事项，经过三方协商会议中的两方以上同意，可以召开临时会议。
可选议事与提交程序
-/
def check_a711f98c7327_9 : Rule := ⟨"遇有重大事项，经过三方协商会议中的两方以上同意，", some "经过三方协商会议中的两方以上同意", none, .convene, "召开", "临时会议"⟩
theorem rule_a711f98c7327_9 (e : Evidence) (c : Claim) :
    review check_a711f98c7327_9 e c = .supported ↔ supported check_a711f98c7327_9 e c :=
  supported_iff check_a711f98c7327_9 e c
example : tests check_a711f98c7327_9 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第十一条（节选）　三方协商会议根据议题涉及的具体内容，经三方协商会议中的两方以上同意，可以邀请相关行政管理部门、社会团体或者研究机构等方面的人员列席会议。
可选委托、授权及邀请
-/
def check_a711f98c7327_11 : Rule := ⟨"三方协商会议根据议题涉及的具体内容，经三方协商会议中的两方以上同意，", some "经三方协商会议中的两方以上同意", none, .entrust, "邀请", "相关行政管理部门、社会团体或者研究机构等方面的人员列席会议"⟩
theorem rule_a711f98c7327_11 (e : Evidence) (c : Claim) :
    review check_a711f98c7327_11 e c = .supported ↔ supported check_a711f98c7327_11 e c :=
  supported_iff check_a711f98c7327_11 e c
example : tests check_a711f98c7327_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第十九条（节选）　市、区三方协商会议办公室收到调停申请后，根据争议的实际情况，可以指定一名或者数名调停员进行调停。
可选委托、授权及邀请
-/
def check_a711f98c7327_19 : Rule := ⟨"市、区三方协商会议办公室收到调停申请后，根据争议的实际情况，", none, none, .entrust, "指定", "一名或者数名调停员进行调停"⟩
theorem rule_a711f98c7327_19 (e : Evidence) (c : Claim) :
    review check_a711f98c7327_19 e c = .supported ↔ supported check_a711f98c7327_19 e c :=
  supported_iff check_a711f98c7327_19 e c
example : tests check_a711f98c7327_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第二十五条（节选）　南沙新区可以依法申请使用符合海洋功能区划和土地利用总体规划的海域，
可选申请及提议
-/
def check_2779f59e98d6_25 : Rule := ⟨"南沙新区", none, some "依法", .request, "申请", "使用符合海洋功能区划和土地利用总体规划的海域"⟩
theorem rule_2779f59e98d6_25 (e : Evidence) (c : Claim) :
    review check_2779f59e98d6_25 e c = .supported ↔ supported check_2779f59e98d6_25 e c :=
  supported_iff check_2779f59e98d6_25 e c
example : tests check_2779f59e98d6_25 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第三十二条（节选）　南沙新区可以采用政策引导、资金资助等方式支持港澳企业在南沙新区开展清洁发展机制项目，
可选办理方式
-/
def check_2779f59e98d6_32 : Rule := ⟨"南沙新区", none, none, .method, "采用", "政策引导、资金资助等方式支持港澳企业在南沙新区开展清洁发展机制项目"⟩
theorem rule_2779f59e98d6_32 (e : Evidence) (c : Claim) :
    review check_2779f59e98d6_32 e c = .supported ↔ supported check_2779f59e98d6_32 e c :=
  supported_iff check_2779f59e98d6_32 e c
example : tests check_2779f59e98d6_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第四十五条（节选）　南沙新区可以通过风险投资、股权投资、设立创业投资引导基金等方式支持中小企业技术创新和促进创新企业的设立。
可选办理方式
-/
def check_2779f59e98d6_45 : Rule := ⟨"南沙新区", none, none, .method, "通过", "风险投资、股权投资、设立创业投资引导基金等方式支持中小企业技术创新和促进创新企业的设立"⟩
theorem rule_2779f59e98d6_45 (e : Evidence) (c : Claim) :
    review check_2779f59e98d6_45 e c = .supported ↔ supported check_2779f59e98d6_45 e c :=
  supported_iff check_2779f59e98d6_45 e c
example : tests check_2779f59e98d6_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第五十七条（节选）　南沙新区对本区产业发展产生重要推动作用的科研项目，可以给予相关研究机构或者人员奖励。
可选办理方式
-/
def check_2779f59e98d6_57 : Rule := ⟨"南沙新区对本区产业发展产生重要推动作用的科研项目，", none, none, .method, "给予", "相关研究机构或者人员奖励"⟩
theorem rule_2779f59e98d6_57 (e : Evidence) (c : Claim) :
    review check_2779f59e98d6_57 e c = .supported ↔ supported check_2779f59e98d6_57 e c :=
  supported_iff check_2779f59e98d6_57 e c
example : tests check_2779f59e98d6_57 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第三十一条（节选）　利用或者主要利用财政性资金设立的博物馆可以通过交换、申请调拨等方式依法交流藏品，
可选办理方式
-/
def check_a7d4bffbd845_31 : Rule := ⟨"利用或者主要利用财政性资金设立的博物馆", none, none, .method, "通过", "交换、申请调拨等方式依法交流藏品"⟩
theorem rule_a7d4bffbd845_31 (e : Evidence) (c : Claim) :
    review check_a7d4bffbd845_31 e c = .supported ↔ supported check_a7d4bffbd845_31 e c :=
  supported_iff check_a7d4bffbd845_31 e c
example : tests check_a7d4bffbd845_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第十一条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市的地方性法规的部分规定。
可选决策程序
-/
def check_c864b564e634_11 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市的地方性法规的部分规定"⟩
theorem rule_c864b564e634_11 (e : Evidence) (c : Claim) :
    review check_c864b564e634_11 e c = .supported ↔ supported check_c864b564e634_11 e c :=
  supported_iff check_c864b564e634_11 e c
example : tests check_c864b564e634_11 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_c864b564e634_24 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_c864b564e634_24 (e : Evidence) (c : Claim) :
    review check_c864b564e634_24 e c = .supported ↔ supported check_c864b564e634_24 e c :=
  supported_iff check_c864b564e634_24 e c
example : tests check_c864b564e634_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第二十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人大代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_c864b564e634_26 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据市人大代表的意见进一步审议"⟩
theorem rule_c864b564e634_26 (e : Evidence) (c : Claim) :
    review check_c864b564e634_26 e c = .supported ↔ supported check_c864b564e634_26 e c :=
  supported_iff check_c864b564e634_26 e c
example : tests check_c864b564e634_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第四十八条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧的，有关的专门委员会可以提出搁置审议建议，
可选申请及提议
-/
def check_c864b564e634_48 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧的，有关的专门委员会", none, none, .request, "提出", "搁置审议建议"⟩
theorem rule_c864b564e634_48 (e : Evidence) (c : Claim) :
    review check_c864b564e634_48 e c = .supported ↔ supported check_c864b564e634_48 e c :=
  supported_iff check_c864b564e634_48 e c
example : tests check_c864b564e634_48 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第四十九条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_c864b564e634_49 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_c864b564e634_49 (e : Evidence) (c : Claim) :
    review check_c864b564e634_49 e c = .supported ↔ supported check_c864b564e634_49 e c :=
  supported_iff check_c864b564e634_49 e c
example : tests check_c864b564e634_49 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第五十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_c864b564e634_50 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_c864b564e634_50 (e : Evidence) (c : Claim) :
    review check_c864b564e634_50 e c = .supported ↔ supported check_c864b564e634_50 e c :=
  supported_iff check_c864b564e634_50 e c
example : tests check_c864b564e634_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第十九条（节选）　城市管理综合执法机关在证据可能灭失或者以后难以取得的情况下，经机关负责人批准，可以先行登记保存。
可选办理方式
-/
def check_cc21165aaf13_19 : Rule := ⟨"城市管理综合执法机关在证据可能灭失或者以后难以取得的情况下，经机关负责人批准，", some "经机关负责人批准", some "先行", .method, "登记", "保存"⟩
theorem rule_cc21165aaf13_19 (e : Evidence) (c : Claim) :
    review check_cc21165aaf13_19 e c = .supported ↔ supported check_cc21165aaf13_19 e c :=
  supported_iff check_cc21165aaf13_19 e c
example : tests check_cc21165aaf13_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第十三条（节选）　按份共有人对其享有的份额可以单独申请转移登记、他项权登记。
可选申请及提议
-/
def check_05334fdfe300_13 : Rule := ⟨"按份共有人对其享有的份额", none, some "单独", .request, "申请", "转移登记、他项权登记"⟩
theorem rule_05334fdfe300_13 (e : Evidence) (c : Claim) :
    review check_05334fdfe300_13 e c = .supported ↔ supported check_05334fdfe300_13 e c :=
  supported_iff check_05334fdfe300_13 e c
example : tests check_05334fdfe300_13 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第十八条（节选）　申请人在自然资源行政主管部门核准登记前可以撤回登记申请。
可选决策程序
-/
def check_05334fdfe300_18 : Rule := ⟨"申请人在自然资源行政主管部门核准登记前", none, none, .decision, "撤回", "登记申请"⟩
theorem rule_05334fdfe300_18 (e : Evidence) (c : Claim) :
    review check_05334fdfe300_18 e c = .supported ↔ supported check_05334fdfe300_18 e c :=
  supported_iff check_05334fdfe300_18 e c
example : tests check_05334fdfe300_18 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第三十六条（节选）　妇女认为农村集体经济组织侵害其合法权益的，可以请求镇人民政府或者街道办事处进行处理，
可选申请及提议
-/
def check_9b8b8c0ce158_36 : Rule := ⟨"妇女认为农村集体经济组织侵害其合法权益的，", none, none, .request, "请求", "镇人民政府或者街道办事处进行处理"⟩
theorem rule_9b8b8c0ce158_36 (e : Evidence) (c : Claim) :
    review check_9b8b8c0ce158_36 e c = .supported ↔ supported check_9b8b8c0ce158_36 e c :=
  supported_iff check_9b8b8c0ce158_36 e c
example : tests check_9b8b8c0ce158_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第二十五条（节选）　宗教活动场所可以根据信教公民的需求，举行法会、道场、开经、洗礼、婚礼、追思等宗教仪式。
可选议事与提交程序
-/
def check_e73e734fcea9_25 : Rule := ⟨"宗教活动场所", none, some "根据信教公民的需求", .convene, "举行", "法会、道场、开经、洗礼、婚礼、追思等宗教仪式"⟩
theorem rule_e73e734fcea9_25 (e : Evidence) (c : Claim) :
    review check_e73e734fcea9_25 e c = .supported ↔ supported check_e73e734fcea9_25 e c :=
  supported_iff check_e73e734fcea9_25 e c
example : tests check_e73e734fcea9_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第二十五条（节选）　行业龙头企业、平台企业等市场主体可以建设安全可信的行业数据空间，
可选组织及规划
-/
def check_97846c2bffa8_25 : Rule := ⟨"行业龙头企业、平台企业等市场主体", none, none, .organization, "建设", "安全可信的行业数据空间"⟩
theorem rule_97846c2bffa8_25 (e : Evidence) (c : Claim) :
    review check_97846c2bffa8_25 e c = .supported ↔ supported check_97846c2bffa8_25 e c :=
  supported_iff check_97846c2bffa8_25 e c
example : tests check_97846c2bffa8_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第三十五条（节选）　对有严重不良行为、学校和父母或者其他监护人无力管教或者管教无效的未成年人，经其父母或者其他监护人同意，学校可以依照相关规定申请将其送往专门学校。
可选申请及提议
-/
def check_d166b0c88325_35 : Rule := ⟨"对有严重不良行为、学校和父母或者其他监护人无力管教或者管教无效的未成年人，经其父母或者其他监护人同意，学校", none, some "依照相关规定", .request, "申请", "将其送往专门学校"⟩
theorem rule_d166b0c88325_35 (e : Evidence) (c : Claim) :
    review check_d166b0c88325_35 e c = .supported ↔ supported check_d166b0c88325_35 e c :=
  supported_iff check_d166b0c88325_35 e c
example : tests check_d166b0c88325_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第二十四条（节选）　受残疾人联合会委托开展残疾人成人继续教育和残疾人职业技术培训的教育、培训机构，可以按照规定享受优惠待遇。
可选办理方式
-/
def check_44d37c6babfb_24 : Rule := ⟨"受残疾人联合会委托开展残疾人成人继续教育和残疾人职业技术培训的教育、培训机构，", none, some "按照规定", .method, "享受", "优惠待遇"⟩
theorem rule_44d37c6babfb_24 (e : Evidence) (c : Claim) :
    review check_44d37c6babfb_24 e c = .supported ↔ supported check_44d37c6babfb_24 e c :=
  supported_iff check_44d37c6babfb_24 e c
example : tests check_44d37c6babfb_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第三十六条（节选）　住房困难的农村贫困残疾人，按照规定经区残疾人联合会和有关行政管理部门确认，可以申请政府资助新建住宅或者维修危房。
可选申请及提议
-/
def check_44d37c6babfb_36 : Rule := ⟨"住房困难的农村贫困残疾人，按照规定经区残疾人联合会和有关行政管理部门确认，", none, none, .request, "申请", "政府资助新建住宅或者维修危房"⟩
theorem rule_44d37c6babfb_36 (e : Evidence) (c : Claim) :
    review check_44d37c6babfb_36 e c = .supported ↔ supported check_44d37c6babfb_36 e c :=
  supported_iff check_44d37c6babfb_36 e c
example : tests check_44d37c6babfb_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第三十三条（节选）　单位或者个人可以建设符合规划和安全要求的电动自行车停车场，
可选组织及规划
-/
def check_4d4de3aad202_33 : Rule := ⟨"单位或者个人", none, none, .organization, "建设", "符合规划和安全要求的电动自行车停车场"⟩
theorem rule_4d4de3aad202_33 (e : Evidence) (c : Claim) :
    review check_4d4de3aad202_33 e c = .supported ↔ supported check_4d4de3aad202_33 e c :=
  supported_iff check_4d4de3aad202_33 e c
example : tests check_4d4de3aad202_33 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
