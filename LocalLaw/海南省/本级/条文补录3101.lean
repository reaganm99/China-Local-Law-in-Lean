import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第十八条（节选）　国家公园管理机构按照依法、自愿、有偿的原则，可以通过租赁、置换、赎买、合作、设立地役权等方式对海南热带雨林国家公园内集体所有土地及其附属资源实施保护和管理。
可选办理方式
-/
def check_498efbd5e64d_18 : Rule := ⟨"国家公园管理机构按照依法、自愿、有偿的原则，", none, none, .method, "通过", "租赁、置换、赎买、合作、设立地役权等方式对海南热带雨林国家公园内集体所有土地及其附属资源实施保护和管理"⟩
theorem rule_498efbd5e64d_18 (e : Evidence) (c : Claim) :
    review check_498efbd5e64d_18 e c = .supported ↔ supported check_498efbd5e64d_18 e c :=
  supported_iff check_498efbd5e64d_18 e c
example : tests check_498efbd5e64d_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第十六条（节选）　其他有关单位负责人、本行政区域内的上级人民代表大会代表，经主席团决定可以列席会议。
可选议事与提交程序
-/
def check_3763467d367c_16 : Rule := ⟨"其他有关单位负责人、本行政区域内的上级人民代表大会代表，经主席团决定", some "经主席团决定", none, .convene, "列席", "会议"⟩
theorem rule_3763467d367c_16 (e : Evidence) (c : Claim) :
    review check_3763467d367c_16 e c = .supported ↔ supported check_3763467d367c_16 e c :=
  supported_iff check_3763467d367c_16 e c
example : tests check_3763467d367c_16 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第三条（节选）　在省人民代表大会会议期间，代表团或者代表10人以上联名，可以提出质询案。
可选申请及提议
-/
def check_f3291d371061_3 : Rule := ⟨"在省人民代表大会会议期间，代表团或者代表10人以上联名，", none, none, .request, "提出", "质询案"⟩
theorem rule_f3291d371061_3 (e : Evidence) (c : Claim) :
    review check_f3291d371061_3 e c = .supported ↔ supported check_f3291d371061_3 e c :=
  supported_iff check_f3291d371061_3 e c
example : tests check_f3291d371061_3 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第十五条（节选）　对质询中发现的重大问题，省人民代表大会、省人大常委会可以依法决定组织特定问题调查委员会进行调查。
可选决策程序
-/
def check_f3291d371061_15 : Rule := ⟨"对质询中发现的重大问题，省人民代表大会、省人大常委会", none, some "依法", .decision, "决定", "组织特定问题调查委员会进行调查"⟩
theorem rule_f3291d371061_15 (e : Evidence) (c : Claim) :
    review check_f3291d371061_15 e c = .supported ↔ supported check_f3291d371061_15 e c :=
  supported_iff check_f3291d371061_15 e c
example : tests check_f3291d371061_15 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第十六条（节选）　批准任命各市、县、自治县人民检察院检察长，可以合并表决。
可选办理方式
-/
def check_172da9795a45_16 : Rule := ⟨"批准任命各市、县、自治县人民检察院检察长，", none, none, .method, "合并", "表决"⟩
theorem rule_172da9795a45_16 (e : Evidence) (c : Claim) :
    review check_172da9795a45_16 e c = .supported ↔ supported check_172da9795a45_16 e c :=
  supported_iff check_172da9795a45_16 e c
example : tests check_172da9795a45_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第十六条（节选）　省人大常委会办事机构和工作机构办理议案，在听取汇报、进行调查研究时，可以邀请省人大代表参加，
可选委托、授权及邀请
-/
def check_fcd7e591397f_16 : Rule := ⟨"省人大常委会办事机构和工作机构办理议案，在听取汇报、进行调查研究时，", none, none, .entrust, "邀请", "省人大代表参加"⟩
theorem rule_fcd7e591397f_16 (e : Evidence) (c : Claim) :
    review check_fcd7e591397f_16 e c = .supported ↔ supported check_fcd7e591397f_16 e c :=
  supported_iff check_fcd7e591397f_16 e c
example : tests check_fcd7e591397f_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第六条（节选）　有特殊需要的时候，可以临时召集会议。
可选议事与提交程序
-/
def check_03894ebd38e9_6 : Rule := ⟨"有特殊需要的时候，", none, some "临时", .convene, "召集", "会议"⟩
theorem rule_03894ebd38e9_6 (e : Evidence) (c : Claim) :
    review check_03894ebd38e9_6 e c = .supported ↔ supported check_03894ebd38e9_6 e c :=
  supported_iff check_03894ebd38e9_6 e c
example : tests check_03894ebd38e9_6 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二十五条（节选）　常务委员会认为必要的时候，可以组织特定问题的调查委员会进行调查。
可选组织及规划
-/
def check_03894ebd38e9_25 : Rule := ⟨"常务委员会认为必要的时候，", none, none, .organization, "组织", "特定问题的调查委员会进行调查"⟩
theorem rule_03894ebd38e9_25 (e : Evidence) (c : Claim) :
    review check_03894ebd38e9_25 e c = .supported ↔ supported check_03894ebd38e9_25 e c :=
  supported_iff check_03894ebd38e9_25 e c
example : tests check_03894ebd38e9_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二十七条（节选）　常务委员会听取和审议报告前，主任会议可以组织常务委员会组成人员、省人民代表大会代表对有关工作进行视察或者专题调查研究，
可选组织及规划
-/
def check_03894ebd38e9_27 : Rule := ⟨"常务委员会听取和审议报告前，主任会议", none, none, .organization, "组织", "常务委员会组成人员、省人民代表大会代表对有关工作进行视察或者专题调查研究"⟩
theorem rule_03894ebd38e9_27 (e : Evidence) (c : Claim) :
    review check_03894ebd38e9_27 e c = .supported ↔ supported check_03894ebd38e9_27 e c :=
  supported_iff check_03894ebd38e9_27 e c
example : tests check_03894ebd38e9_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第四条（节选）　遇有特殊情况，常务委员会可以决定适当提前或者推迟召开会议。
可选决策程序
-/
def check_0b5ffb63b6d9_4 : Rule := ⟨"遇有特殊情况，常务委员会", none, none, .decision, "决定", "适当提前或者推迟召开会议"⟩
theorem rule_0b5ffb63b6d9_4 (e : Evidence) (c : Claim) :
    review check_0b5ffb63b6d9_4 e c = .supported ↔ supported check_0b5ffb63b6d9_4 e c :=
  supported_iff check_0b5ffb63b6d9_4 e c
example : tests check_0b5ffb63b6d9_4 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第十三条（节选）　主席团第一次会议由常务委员会主任召集，如果主任不能出席，可以委托副主任召集；
可选委托、授权及邀请
-/
def check_0b5ffb63b6d9_13 : Rule := ⟨"主席团第一次会议由常务委员会主任召集，如果主任不能出席，", none, none, .entrust, "委托", "副主任召集"⟩
theorem rule_0b5ffb63b6d9_13 (e : Evidence) (c : Claim) :
    review check_0b5ffb63b6d9_13 e c = .supported ↔ supported check_0b5ffb63b6d9_13 e c :=
  supported_iff check_0b5ffb63b6d9_13 e c
example : tests check_0b5ffb63b6d9_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第二十二条（节选）　省人民代表大会在必要的时候，由主席团决定，可以举行秘密会议。
可选议事与提交程序
-/
def check_0b5ffb63b6d9_22 : Rule := ⟨"省人民代表大会在必要的时候，由主席团决定，", none, none, .convene, "举行", "秘密会议"⟩
theorem rule_0b5ffb63b6d9_22 (e : Evidence) (c : Claim) :
    review check_0b5ffb63b6d9_22 e c = .supported ↔ supported check_0b5ffb63b6d9_22 e c :=
  supported_iff check_0b5ffb63b6d9_22 e c
example : tests check_0b5ffb63b6d9_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第五十条（节选）　提出质询案的代表或者代表团对答复质询不满意的，可以要求受质询机关再作答复，
可选申请及提议
-/
def check_0b5ffb63b6d9_50 : Rule := ⟨"提出质询案的代表或者代表团对答复质询不满意的，", none, none, .request, "要求", "受质询机关再作答复"⟩
theorem rule_0b5ffb63b6d9_50 (e : Evidence) (c : Claim) :
    review check_0b5ffb63b6d9_50 e c = .supported ↔ supported check_0b5ffb63b6d9_50 e c :=
  supported_iff check_0b5ffb63b6d9_50 e c
example : tests check_0b5ffb63b6d9_50 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第八条（节选）　企业和企业经营者或者工商业联合会（总商会）、企业联合会（企业家协会）和其他行业协会，认为市、县、自治县人民政府有关部门制定的规范性文件侵害企业和企业经营者合法权益的，可以建议上一级人民政府有关部门或者同级人民政府予以审查；
可选申请及提议
-/
def check_a1b660aa61e4_8 : Rule := ⟨"企业和企业经营者或者工商业联合会（总商会）、企业联合会（企业家协会）和其他行业协会，认为市、县、自治县人民政府有关部门制定的规范性文件侵害企业和企业经营者合法权益的，", none, none, .request, "建议", "上一级人民政府有关部门或者同级人民政府予以审查"⟩
theorem rule_a1b660aa61e4_8 (e : Evidence) (c : Claim) :
    review check_a1b660aa61e4_8 e c = .supported ↔ supported check_a1b660aa61e4_8 e c :=
  supported_iff check_a1b660aa61e4_8 e c
example : tests check_a1b660aa61e4_8 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第十六条（节选）　职工代表十人以上联名可以提出职工代表大会职权范围内的议题，
可选申请及提议
-/
def check_3d9a3046d31d_16 : Rule := ⟨"职工代表十人以上联名", none, none, .request, "提出", "职工代表大会职权范围内的议题"⟩
theorem rule_3d9a3046d31d_16 (e : Evidence) (c : Claim) :
    review check_3d9a3046d31d_16 e c = .supported ↔ supported check_3d9a3046d31d_16 e c :=
  supported_iff check_3d9a3046d31d_16 e c
example : tests check_3d9a3046d31d_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第八条（节选）　省人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省级地方性法规的部分规定。
可选决策程序
-/
def check_f96c7ddec92d_8 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省级地方性法规的部分规定"⟩
theorem rule_f96c7ddec92d_8 (e : Evidence) (c : Claim) :
    review check_f96c7ddec92d_8 e c = .supported ↔ supported check_f96c7ddec92d_8 e c :=
  supported_iff check_f96c7ddec92d_8 e c
example : tests check_f96c7ddec92d_8 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第十条（节选）　设区的市、民族自治地方的人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，
可选组织及规划
-/
def check_f96c7ddec92d_10 : Rule := ⟨"设区的市、民族自治地方的人民代表大会及其常务委员会根据区域协调发展的需要，", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_f96c7ddec92d_10 (e : Evidence) (c : Claim) :
    review check_f96c7ddec92d_10 e c = .supported ↔ supported check_f96c7ddec92d_10 e c :=
  supported_iff check_f96c7ddec92d_10 e c
example : tests check_f96c7ddec92d_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第二十一条（节选）　专门委员会和常委会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_f96c7ddec92d_21 : Rule := ⟨"专门委员会和常委会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_f96c7ddec92d_21 (e : Evidence) (c : Claim) :
    review check_f96c7ddec92d_21 e c = .supported ↔ supported check_f96c7ddec92d_21 e c :=
  supported_iff check_f96c7ddec92d_21 e c
example : tests check_f96c7ddec92d_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第二十六条（节选）　审议地方性法规案中对重大问题有分歧意见的，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_f96c7ddec92d_26 : Rule := ⟨"审议地方性法规案中对重大问题有分歧意见的，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_f96c7ddec92d_26 (e : Evidence) (c : Claim) :
    review check_f96c7ddec92d_26 e c = .supported ↔ supported check_f96c7ddec92d_26 e c :=
  supported_iff check_f96c7ddec92d_26 e c
example : tests check_f96c7ddec92d_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第二十七条（节选）　审议地方性法规案中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权省人大常委会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_f96c7ddec92d_27 : Rule := ⟨"审议地方性法规案中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "省人大常委会根据代表的意见进一步审议"⟩
theorem rule_f96c7ddec92d_27 (e : Evidence) (c : Claim) :
    review check_f96c7ddec92d_27 e c = .supported ↔ supported check_f96c7ddec92d_27 e c :=
  supported_iff check_f96c7ddec92d_27 e c
example : tests check_f96c7ddec92d_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第三十九条（节选）　有关专门委员会、常委会有关工作机构审议或者审查地方性法规案时，可以邀请其他专门委员会或者常委会有关工作机构的成员、人民代表大会代表、专家列席会议，
可选委托、授权及邀请
-/
def check_f96c7ddec92d_39 : Rule := ⟨"有关专门委员会、常委会有关工作机构审议或者审查地方性法规案时，", none, none, .entrust, "邀请", "其他专门委员会或者常委会有关工作机构的成员、人民代表大会代表、专家列席会议"⟩
theorem rule_f96c7ddec92d_39 (e : Evidence) (c : Claim) :
    review check_f96c7ddec92d_39 e c = .supported ↔ supported check_f96c7ddec92d_39 e c :=
  supported_iff check_f96c7ddec92d_39 e c
example : tests check_f96c7ddec92d_39 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第四十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f96c7ddec92d_48 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f96c7ddec92d_48 (e : Evidence) (c : Claim) :
    review check_f96c7ddec92d_48 e c = .supported ↔ supported check_f96c7ddec92d_48 e c :=
  supported_iff check_f96c7ddec92d_48 e c
example : tests check_f96c7ddec92d_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第八条（节选）　华侨可以参加原户籍所在村（居）的村（居）民委员会选举。
可选议事与提交程序
-/
def check_ce186ae79d0c_8 : Rule := ⟨"华侨", none, none, .convene, "参加", "原户籍所在村（居）的村（居）民委员会选举"⟩
theorem rule_ce186ae79d0c_8 (e : Evidence) (c : Claim) :
    review check_ce186ae79d0c_8 e c = .supported ↔ supported check_ce186ae79d0c_8 e c :=
  supported_iff check_ce186ae79d0c_8 e c
example : tests check_ce186ae79d0c_8 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第十三条（节选）　华侨在本省从事专业技术工作，可以参加相关专业技术资格考试或者评审，
可选议事与提交程序
-/
def check_ce186ae79d0c_13 : Rule := ⟨"华侨在本省从事专业技术工作，", none, none, .convene, "参加", "相关专业技术资格考试或者评审"⟩
theorem rule_ce186ae79d0c_13 (e : Evidence) (c : Claim) :
    review check_ce186ae79d0c_13 e c = .supported ↔ supported check_ce186ae79d0c_13 e c :=
  supported_iff check_ce186ae79d0c_13 e c
example : tests check_ce186ae79d0c_13 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第十九条（节选）　房屋被拆除或者坍塌，原宅基地未安排其他使用的，华侨可以申请依法继续使用原宅基地。
可选申请及提议
-/
def check_ce186ae79d0c_19 : Rule := ⟨"房屋被拆除或者坍塌，原宅基地未安排其他使用的，华侨", none, none, .request, "申请", "依法继续使用原宅基地"⟩
theorem rule_ce186ae79d0c_19 (e : Evidence) (c : Claim) :
    review check_ce186ae79d0c_19 e c = .supported ↔ supported check_ce186ae79d0c_19 e c :=
  supported_iff check_ce186ae79d0c_19 e c
example : tests check_ce186ae79d0c_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第二十六条（节选）　旅居国外的中华人民共和国公民在人民代表大会代表选举期间在国内的，可以参加原籍地或者出国前居住地的选举，
可选议事与提交程序
-/
def check_0c99e12c1a6d_26 : Rule := ⟨"旅居国外的中华人民共和国公民在人民代表大会代表选举期间在国内的，", none, none, .convene, "参加", "原籍地或者出国前居住地的选举"⟩
theorem rule_0c99e12c1a6d_26 (e : Evidence) (c : Claim) :
    review check_0c99e12c1a6d_26 e c = .supported ↔ supported check_0c99e12c1a6d_26 e c :=
  supported_iff check_0c99e12c1a6d_26 e c
example : tests check_0c99e12c1a6d_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第二十三条（节选）　国家安全机关因反间谍工作需要，根据国家有关规定，经过严格的批准手续，可以采取技术侦察措施和身份保护措施。
可选办理方式
-/
def check_6023e6f6b01e_23 : Rule := ⟨"国家安全机关因反间谍工作需要，根据国家有关规定，经过严格的批准手续，", none, none, .method, "采取", "技术侦察措施和身份保护措施"⟩
theorem rule_6023e6f6b01e_23 (e : Evidence) (c : Claim) :
    review check_6023e6f6b01e_23 e c = .supported ↔ supported check_6023e6f6b01e_23 e c :=
  supported_iff check_6023e6f6b01e_23 e c
example : tests check_6023e6f6b01e_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第八条（节选）　承办单位处理不当的，可以要求其重新调查并提出处理意见，
可选申请及提议
-/
def check_c556b32112ac_8 : Rule := ⟨"承办单位处理不当的，", none, none, .request, "要求", "其重新调查并提出处理意见"⟩
theorem rule_c556b32112ac_8 (e : Evidence) (c : Claim) :
    review check_c556b32112ac_8 e c = .supported ↔ supported check_c556b32112ac_8 e c :=
  supported_iff check_c556b32112ac_8 e c
example : tests check_c556b32112ac_8 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第十九条（节选）　《村镇条例》实施之前农村集体经济组织成员建房占用的宅基地，超过当地政府规定的面积，在《村镇条例》实施之后未经拆迁、改建、翻建的，可以按现有实际使用面积确定集体土地建设用地使用权。
可选办理方式
-/
def check_21ef2179a007_19 : Rule := ⟨"《村镇条例》实施之前农村集体经济组织成员建房占用的宅基地，超过当地政府规定的面积，在《村镇条例》实施之后未经拆迁、改建、翻建的，", none, some "按现有实际", .method, "使用", "面积确定集体土地建设用地使用权"⟩
theorem rule_21ef2179a007_19 (e : Evidence) (c : Claim) :
    review check_21ef2179a007_19 e c = .supported ↔ supported check_21ef2179a007_19 e c :=
  supported_iff check_21ef2179a007_19 e c
example : tests check_21ef2179a007_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第二十三条（节选）　非农业户口居民原有或者合法继承的农村房屋，房屋产权没有变化的，可以依法确定其房屋宅基地的集体土地建设用地使用权。
可选决策程序
-/
def check_21ef2179a007_23 : Rule := ⟨"非农业户口居民原有或者合法继承的农村房屋，房屋产权没有变化的，", none, some "依法", .decision, "确定", "其房屋宅基地的集体土地建设用地使用权"⟩
theorem rule_21ef2179a007_23 (e : Evidence) (c : Claim) :
    review check_21ef2179a007_23 e c = .supported ↔ supported check_21ef2179a007_23 e c :=
  supported_iff check_21ef2179a007_23 e c
example : tests check_21ef2179a007_23 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第二十四条（节选）　继承房屋取得的宅基地，可以确定集体土地建设用地使用权。
可选决策程序
-/
def check_21ef2179a007_24 : Rule := ⟨"继承房屋取得的宅基地，", none, none, .decision, "确定", "集体土地建设用地使用权"⟩
theorem rule_21ef2179a007_24 (e : Evidence) (c : Claim) :
    review check_21ef2179a007_24 e c = .supported ↔ supported check_21ef2179a007_24 e c :=
  supported_iff check_21ef2179a007_24 e c
example : tests check_21ef2179a007_24 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第十四条（节选）　工会、共青团、妇女联合会、归国华侨联合会、残疾人联合会、工商业联合会、消费者委员会、法学会和行业协会等可以设立行业性、专业性调解组织，
可选组织及规划
-/
def check_efdd6ec6e3bf_14 : Rule := ⟨"工会、共青团、妇女联合会、归国华侨联合会、残疾人联合会、工商业联合会、消费者委员会、法学会和行业协会等", none, none, .organization, "设立", "行业性、专业性调解组织"⟩
theorem rule_efdd6ec6e3bf_14 (e : Evidence) (c : Claim) :
    review check_efdd6ec6e3bf_14 e c = .supported ↔ supported check_efdd6ec6e3bf_14 e c :=
  supported_iff check_efdd6ec6e3bf_14 e c
example : tests check_efdd6ec6e3bf_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二十九条（节选）　行政复议机关对依法受理的行政复议申请，符合法定条件的，可以进行调解；
可选办理方式
-/
def check_efdd6ec6e3bf_29 : Rule := ⟨"行政复议机关对依法受理的行政复议申请，符合法定条件的，", none, none, .method, "进行", "调解"⟩
theorem rule_efdd6ec6e3bf_29 (e : Evidence) (c : Claim) :
    review check_efdd6ec6e3bf_29 e c = .supported ↔ supported check_efdd6ec6e3bf_29 e c :=
  supported_iff check_efdd6ec6e3bf_29 e c
example : tests check_efdd6ec6e3bf_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第三十二条（节选）　人民检察院办理符合和解法定条件的案件，可以建议当事人进行和解。
可选申请及提议
-/
def check_efdd6ec6e3bf_32 : Rule := ⟨"人民检察院办理符合和解法定条件的案件，", none, none, .request, "建议", "当事人进行和解"⟩
theorem rule_efdd6ec6e3bf_32 (e : Evidence) (c : Claim) :
    review check_efdd6ec6e3bf_32 e c = .supported ↔ supported check_efdd6ec6e3bf_32 e c :=
  supported_iff check_efdd6ec6e3bf_32 e c
example : tests check_efdd6ec6e3bf_32 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第二十四条（节选）　人民调解员在征得当事人同意后，可以邀请当事人的亲属、邻里、同事或者当事人所在单位派员协助调解，
可选委托、授权及邀请
-/
def check_78e0ec4873ab_24 : Rule := ⟨"人民调解员在征得当事人同意后，", none, none, .entrust, "邀请", "当事人的亲属、邻里、同事或者当事人所在单位派员协助调解"⟩
theorem rule_78e0ec4873ab_24 (e : Evidence) (c : Claim) :
    review check_78e0ec4873ab_24 e c = .supported ↔ supported check_78e0ec4873ab_24 e c :=
  supported_iff check_78e0ec4873ab_24 e c
example : tests check_78e0ec4873ab_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第十五条（节选）　人大常委会听取和审议国民经济和社会发展计划、预算执行情况报告前，有关专门委员会或者人大常委会有关工作机构可以听取本级人民政府有关部门的专题汇报，
可选议事与提交程序
-/
def check_2bb9efee1002_15 : Rule := ⟨"人大常委会听取和审议国民经济和社会发展计划、预算执行情况报告前，有关专门委员会或者人大常委会有关工作机构", none, none, .convene, "听取", "本级人民政府有关部门的专题汇报"⟩
theorem rule_2bb9efee1002_15 (e : Evidence) (c : Claim) :
    review check_2bb9efee1002_15 e c = .supported ↔ supported check_2bb9efee1002_15 e c :=
  supported_iff check_2bb9efee1002_15 e c
example : tests check_2bb9efee1002_15 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第十八条（节选）　人大常委会认为必要时，可以听取本级人民政府关于上级财政转移支付使用情况、政府债务情况和专项资金使用情况的专项报告。
可选议事与提交程序
-/
def check_2bb9efee1002_18 : Rule := ⟨"人大常委会认为必要时，", none, none, .convene, "听取", "本级人民政府关于上级财政转移支付使用情况、政府债务情况和专项资金使用情况的专项报告"⟩
theorem rule_2bb9efee1002_18 (e : Evidence) (c : Claim) :
    review check_2bb9efee1002_18 e c = .supported ↔ supported check_2bb9efee1002_18 e c :=
  supported_iff check_2bb9efee1002_18 e c
example : tests check_2bb9efee1002_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第二十四条（节选）　执法检查报告经人大常委会审议后，执法检查组可以召开反馈会，
可选议事与提交程序
-/
def check_2bb9efee1002_24 : Rule := ⟨"执法检查报告经人大常委会审议后，执法检查组", none, none, .convene, "召开", "反馈会"⟩
theorem rule_2bb9efee1002_24 (e : Evidence) (c : Claim) :
    review check_2bb9efee1002_24 e c = .supported ↔ supported check_2bb9efee1002_24 e c :=
  supported_iff check_2bb9efee1002_24 e c
example : tests check_2bb9efee1002_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第四十四条（节选）　如会议期间无法查实的，主任会议可以决定中止审议、继续调查或者组织特定问题调查委员会，
可选决策程序
-/
def check_2bb9efee1002_44 : Rule := ⟨"如会议期间无法查实的，主任会议", none, none, .decision, "决定", "中止审议、继续调查或者组织特定问题调查委员会"⟩
theorem rule_2bb9efee1002_44 (e : Evidence) (c : Claim) :
    review check_2bb9efee1002_44 e c = .supported ↔ supported check_2bb9efee1002_44 e c :=
  supported_iff check_2bb9efee1002_44 e c
example : tests check_2bb9efee1002_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第五条（节选）　本省政府集中采购目录和采购限额标准，属于省级预算的，省人民政府可以授权省财政部门确定并公布；
可选委托、授权及邀请
-/
def check_fcd4a79e07d1_5 : Rule := ⟨"本省政府集中采购目录和采购限额标准，属于省级预算的，省人民政府", none, none, .entrust, "授权", "省财政部门确定并公布"⟩
theorem rule_fcd4a79e07d1_5 (e : Evidence) (c : Claim) :
    review check_fcd4a79e07d1_5 e c = .supported ↔ supported check_fcd4a79e07d1_5 e c :=
  supported_iff check_fcd4a79e07d1_5 e c
example : tests check_fcd4a79e07d1_5 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第二条（节选）　民族自治地方的自治机关在不违背宪法和法律的原则下，依照本地实际，可以采取特殊政策和灵活措施，
可选办理方式
-/
def check_682abff5c0bc_2 : Rule := ⟨"民族自治地方的自治机关在不违背宪法和法律的原则下，依照本地实际，", none, none, .method, "采取", "特殊政策和灵活措施"⟩
theorem rule_682abff5c0bc_2 (e : Evidence) (c : Claim) :
    review check_682abff5c0bc_2 e c = .supported ↔ supported check_682abff5c0bc_2 e c :=
  supported_iff check_682abff5c0bc_2 e c
example : tests check_682abff5c0bc_2 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第十八条（节选）　国土空间规划确定用于渔业养殖的海域，经沿海市、县、自治县人民政府批准，可以优先安排给当地农村集体经济组织成员用于发展养殖生产。
可选组织及规划
-/
def check_8cd26a304bbc_18 : Rule := ⟨"国土空间规划确定用于渔业养殖的海域，经沿海市、县、自治县人民政府批准，", some "经沿海市、县、自治县人民政府批准", some "优先", .organization, "安排", "给当地农村集体经济组织成员用于发展养殖生产"⟩
theorem rule_8cd26a304bbc_18 (e : Evidence) (c : Claim) :
    review check_8cd26a304bbc_18 e c = .supported ↔ supported check_8cd26a304bbc_18 e c :=
  supported_iff check_8cd26a304bbc_18 e c
example : tests check_8cd26a304bbc_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第七条（节选）　县级以上人民政府渔业行政主管部门，可以根据需要设置渔政渔港监督管理机构，
可选组织及规划
-/
def check_0e1f08581592_7 : Rule := ⟨"县级以上人民政府渔业行政主管部门，", none, some "根据需要", .organization, "设置", "渔政渔港监督管理机构"⟩
theorem rule_0e1f08581592_7 (e : Evidence) (c : Claim) :
    review check_0e1f08581592_7 e c = .supported ↔ supported check_0e1f08581592_7 e c :=
  supported_iff check_0e1f08581592_7 e c
example : tests check_0e1f08581592_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第十一条（节选）　贫困地区、少数民族地区可以根据本地实际开展初等职业教育。
可选组织及规划
-/
def check_467d15cffff0_11 : Rule := ⟨"贫困地区、少数民族地区", none, some "根据本地实际", .organization, "开展", "初等职业教育"⟩
theorem rule_467d15cffff0_11 (e : Evidence) (c : Claim) :
    review check_467d15cffff0_11 e c = .supported ↔ supported check_467d15cffff0_11 e c :=
  supported_iff check_467d15cffff0_11 e c
example : tests check_467d15cffff0_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第十五条（节选）　本省对部分小型汽车号牌号码可以采用公开竞价的方式实行有偿使用。
可选办理方式
-/
def check_e83476478a4d_15 : Rule := ⟨"本省对部分小型汽车号牌号码", none, none, .method, "采用", "公开竞价的方式实行有偿使用"⟩
theorem rule_e83476478a4d_15 (e : Evidence) (c : Claim) :
    review check_e83476478a4d_15 e c = .supported ↔ supported check_e83476478a4d_15 e c :=
  supported_iff check_e83476478a4d_15 e c
example : tests check_e83476478a4d_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第十四条（节选）　审计机关开展审计业务，可以聘请具有相关专业技术资格的人员参与审计或者委托法定专业鉴定机构、中介机构进行鉴定、审计、审核，
可选委托、授权及邀请
-/
def check_c1ad6430e66b_14 : Rule := ⟨"审计机关开展审计业务，", none, none, .entrust, "聘请", "具有相关专业技术资格的人员参与审计或者委托法定专业鉴定机构、中介机构进行鉴定、审计、审核"⟩
theorem rule_c1ad6430e66b_14 (e : Evidence) (c : Claim) :
    review check_c1ad6430e66b_14 e c = .supported ↔ supported check_c1ad6430e66b_14 e c :=
  supported_iff check_c1ad6430e66b_14 e c
example : tests check_c1ad6430e66b_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第二十五条（节选）　经县级以上人民政府批准，具备条件的市、县、自治县可以设立少数民族文化产业开发示范园，
可选组织及规划
-/
def check_a301548b3d4d_25 : Rule := ⟨"经县级以上人民政府批准，具备条件的市、县、自治县", some "经县级以上人民政府批准", none, .organization, "设立", "少数民族文化产业开发示范园"⟩
theorem rule_a301548b3d4d_25 (e : Evidence) (c : Claim) :
    review check_a301548b3d4d_25 e c = .supported ↔ supported check_a301548b3d4d_25 e c :=
  supported_iff check_a301548b3d4d_25 e c
example : tests check_a301548b3d4d_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第二十七条（节选）　志愿服务活动的组织者、志愿者、志愿服务对象在志愿服务活动中发生争议的，可以协商解决，
可选办理方式
-/
def check_6f1dcee04ca7_27 : Rule := ⟨"志愿服务活动的组织者、志愿者、志愿服务对象在志愿服务活动中发生争议的，", none, none, .method, "协商", "解决"⟩
theorem rule_6f1dcee04ca7_27 (e : Evidence) (c : Claim) :
    review check_6f1dcee04ca7_27 e c = .supported ↔ supported check_6f1dcee04ca7_27 e c :=
  supported_iff check_6f1dcee04ca7_27 e c
example : tests check_6f1dcee04ca7_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第八条（节选）　省人民政府所属部门的档案机构可以制订本系统专业档案工作的业务标准和技术规范，
可选组织及规划
-/
def check_68bc4ca3ed03_8 : Rule := ⟨"省人民政府所属部门的档案机构", none, none, .organization, "制订", "本系统专业档案工作的业务标准和技术规范"⟩
theorem rule_68bc4ca3ed03_8 (e : Evidence) (c : Claim) :
    review check_68bc4ca3ed03_8 e c = .supported ↔ supported check_68bc4ca3ed03_8 e c :=
  supported_iff check_68bc4ca3ed03_8 e c
example : tests check_68bc4ca3ed03_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第十八条（节选）　市县（区）或者乡镇可以根据实际情况聘请村级河湖专管员或巡查员，
可选委托、授权及邀请
-/
def check_74a952cfd2f9_18 : Rule := ⟨"市县（区）或者乡镇", none, some "根据实际情况", .entrust, "聘请", "村级河湖专管员或巡查员"⟩
theorem rule_74a952cfd2f9_18 (e : Evidence) (c : Claim) :
    review check_74a952cfd2f9_18 e c = .supported ↔ supported check_74a952cfd2f9_18 e c :=
  supported_iff check_74a952cfd2f9_18 e c
example : tests check_74a952cfd2f9_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第二十四条（节选）　对于专业性较强的问题，企业可以提出由律师、会计师等专业人员提供相关情况。
可选申请及提议
-/
def check_ea681ae97780_24 : Rule := ⟨"对于专业性较强的问题，企业", none, none, .request, "提出", "由律师、会计师等专业人员提供相关情况"⟩
theorem rule_ea681ae97780_24 (e : Evidence) (c : Claim) :
    review check_ea681ae97780_24 e c = .supported ↔ supported check_ea681ae97780_24 e c :=
  supported_iff check_ea681ae97780_24 e c
example : tests check_ea681ae97780_24 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第四条（节选）　科协所属科技团体可以依法取得社会团体法人资格。
可选办理方式
-/
def check_6ad3129aa173_4 : Rule := ⟨"科协所属科技团体", none, some "依法", .method, "取得", "社会团体法人资格"⟩
theorem rule_6ad3129aa173_4 (e : Evidence) (c : Claim) :
    review check_6ad3129aa173_4 e c = .supported ↔ supported check_6ad3129aa173_4 e c :=
  supported_iff check_6ad3129aa173_4 e c
example : tests check_6ad3129aa173_4 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第五条（节选）　企业、事业单位和乡镇、街道可以根据需要建立基层科协或者科普协会，
可选组织及规划
-/
def check_6ad3129aa173_5 : Rule := ⟨"企业、事业单位和乡镇、街道", none, some "根据需要", .organization, "建立", "基层科协或者科普协会"⟩
theorem rule_6ad3129aa173_5 (e : Evidence) (c : Claim) :
    review check_6ad3129aa173_5 e c = .supported ↔ supported check_6ad3129aa173_5 e c :=
  supported_iff check_6ad3129aa173_5 e c
example : tests check_6ad3129aa173_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第八条（节选）　科协可以组织科技工作者参与科学技术政策、法规的制定工作，
可选组织及规划
-/
def check_6ad3129aa173_8 : Rule := ⟨"科协", none, none, .organization, "组织", "科技工作者参与科学技术政策、法规的制定工作"⟩
theorem rule_6ad3129aa173_8 (e : Evidence) (c : Claim) :
    review check_6ad3129aa173_8 e c = .supported ↔ supported check_6ad3129aa173_8 e c :=
  supported_iff check_6ad3129aa173_8 e c
example : tests check_6ad3129aa173_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第九条（节选）　科协协助人民政府开展科学技术的有关工作，可以组织科技工作者参与重大建设项目和科学技术项目的科学论证和技术咨询，
可选组织及规划
-/
def check_6ad3129aa173_9 : Rule := ⟨"科协协助人民政府开展科学技术的有关工作，", none, none, .organization, "组织", "科技工作者参与重大建设项目和科学技术项目的科学论证和技术咨询"⟩
theorem rule_6ad3129aa173_9 (e : Evidence) (c : Claim) :
    review check_6ad3129aa173_9 e c = .supported ↔ supported check_6ad3129aa173_9 e c :=
  supported_iff check_6ad3129aa173_9 e c
example : tests check_6ad3129aa173_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第十三条（节选）　科协可以组织科技工作者建立农村科技示范基地，
可选组织及规划
-/
def check_6ad3129aa173_13 : Rule := ⟨"科协", none, none, .organization, "组织", "科技工作者建立农村科技示范基地"⟩
theorem rule_6ad3129aa173_13 (e : Evidence) (c : Claim) :
    review check_6ad3129aa173_13 e c = .supported ↔ supported check_6ad3129aa173_13 e c :=
  supported_iff check_6ad3129aa173_13 e c
example : tests check_6ad3129aa173_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第十七条（节选）　对侵犯科协和科技工作者合法权益的行为，科协可以参与调查并建议有关部门处理。
可选组织及规划
-/
def check_6ad3129aa173_17 : Rule := ⟨"对侵犯科协和科技工作者合法权益的行为，科协", none, none, .organization, "参与", "调查并建议有关部门处理"⟩
theorem rule_6ad3129aa173_17 (e : Evidence) (c : Claim) :
    review check_6ad3129aa173_17 e c = .supported ↔ supported check_6ad3129aa173_17 e c :=
  supported_iff check_6ad3129aa173_17 e c
example : tests check_6ad3129aa173_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e9ee24efe
原文节选
第十八条（节选）　对在科学技术工作和科协工作中做出突出成绩的组织和个人，科协可以建议人民政府给予表彰和奖励。
可选申请及提议
-/
def check_6ad3129aa173_18 : Rule := ⟨"对在科学技术工作和科协工作中做出突出成绩的组织和个人，科协", none, none, .request, "建议", "人民政府给予表彰和奖励"⟩
theorem rule_6ad3129aa173_18 (e : Evidence) (c : Claim) :
    review check_6ad3129aa173_18 e c = .supported ↔ supported check_6ad3129aa173_18 e c :=
  supported_iff check_6ad3129aa173_18 e c
example : tests check_6ad3129aa173_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第四条（节选）　乡（镇）、街道、企业事业单位、社会团体、学校等可以按照《中国红十字会章程》的规定，建立基层红十字会组织。
可选组织及规划
-/
def check_71b23470f524_4 : Rule := ⟨"乡（镇）、街道、企业事业单位、社会团体、学校等", none, some "按照《中国红十字会章程》的规定", .organization, "建立", "基层红十字会组织"⟩
theorem rule_71b23470f524_4 (e : Evidence) (c : Claim) :
    review check_71b23470f524_4 e c = .supported ↔ supported check_71b23470f524_4 e c :=
  supported_iff check_71b23470f524_4 e c
example : tests check_71b23470f524_4 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第八条（节选）　公民、法人或者其他组织承认《中国红十字会章程》并按期缴纳会费，可以申请加入红十字会，
可选申请及提议
-/
def check_71b23470f524_8 : Rule := ⟨"公民、法人或者其他组织承认《中国红十字会章程》并按期缴纳会费，", none, none, .request, "申请", "加入红十字会"⟩
theorem rule_71b23470f524_8 (e : Evidence) (c : Claim) :
    review check_71b23470f524_8 e c = .supported ↔ supported check_71b23470f524_8 e c :=
  supported_iff check_71b23470f524_8 e c
example : tests check_71b23470f524_8 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第十条（节选）　县级以上红十字会可以通过组织义演、义卖、义拍等形式进行募捐；
可选办理方式
-/
def check_71b23470f524_10 : Rule := ⟨"县级以上红十字会", none, none, .method, "通过", "组织义演、义卖、义拍等形式进行募捐"⟩
theorem rule_71b23470f524_10 (e : Evidence) (c : Claim) :
    review check_71b23470f524_10 e c = .supported ↔ supported check_71b23470f524_10 e c :=
  supported_iff check_71b23470f524_10 e c
example : tests check_71b23470f524_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第十六条（节选）　县级以上红十字会可以依法建立红十字基金会或者设立红十字基金，
可选组织及规划
-/
def check_71b23470f524_16 : Rule := ⟨"县级以上红十字会", none, some "依法", .organization, "建立", "红十字基金会或者设立红十字基金"⟩
theorem rule_71b23470f524_16 (e : Evidence) (c : Claim) :
    review check_71b23470f524_16 e c = .supported ↔ supported check_71b23470f524_16 e c :=
  supported_iff check_71b23470f524_16 e c
example : tests check_71b23470f524_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第十六条（节选）　市、县、自治县人民政府根据饮用水水源开采年限、水质状况或者供水变化等情况，可以提出调整饮用水水源保护区、准保护区及其范围的方案。
可选申请及提议
-/
def check_b5843ebd5bd0_16 : Rule := ⟨"市、县、自治县人民政府根据饮用水水源开采年限、水质状况或者供水变化等情况，", none, none, .request, "提出", "调整饮用水水源保护区、准保护区及其范围的方案"⟩
theorem rule_b5843ebd5bd0_16 (e : Evidence) (c : Claim) :
    review check_b5843ebd5bd0_16 e c = .supported ↔ supported check_b5843ebd5bd0_16 e c :=
  supported_iff check_b5843ebd5bd0_16 e c
example : tests check_b5843ebd5bd0_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第六条（节选）　经授权的船舶检验机构可以开展国际船舶法定检验及相应证书的签发工作。
可选组织及规划
-/
def check_b4a055744cc3_6 : Rule := ⟨"经授权的船舶检验机构", none, none, .organization, "开展", "国际船舶法定检验及相应证书的签发工作"⟩
theorem rule_b4a055744cc3_6 (e : Evidence) (c : Claim) :
    review check_b4a055744cc3_6 e c = .supported ↔ supported check_b4a055744cc3_6 e c :=
  supported_iff check_b4a055744cc3_6 e c
example : tests check_b4a055744cc3_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第十八条（节选）　船舶所有人申请办理国际船舶国籍登记，暂时无法提交船舶注销登记证明书的，可以使用上一船籍港船舶登记机关出具的同意注销证明；
可选办理方式
-/
def check_b4a055744cc3_18 : Rule := ⟨"船舶所有人申请办理国际船舶国籍登记，暂时无法提交船舶注销登记证明书的，", none, none, .method, "使用", "上一船籍港船舶登记机关出具的同意注销证明"⟩
theorem rule_b4a055744cc3_18 (e : Evidence) (c : Claim) :
    review check_b4a055744cc3_18 e c = .supported ↔ supported check_b4a055744cc3_18 e c :=
  supported_iff check_b4a055744cc3_18 e c
example : tests check_b4a055744cc3_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第二十三条（节选）　超出国家规定的进口船舶船龄限制的国际船舶，经国务院交通运输主管部门同意，并经授权的船舶检验机构检验合格后，可以申请办理国际船舶登记。
可选申请及提议
-/
def check_b4a055744cc3_23 : Rule := ⟨"超出国家规定的进口船舶船龄限制的国际船舶，经国务院交通运输主管部门同意，并经授权的船舶检验机构检验合格后，", some "经国务院交通运输主管部门同意", none, .request, "申请", "办理国际船舶登记"⟩
theorem rule_b4a055744cc3_23 (e : Evidence) (c : Claim) :
    review check_b4a055744cc3_23 e c = .supported ↔ supported check_b4a055744cc3_23 e c :=
  supported_iff check_b4a055744cc3_23 e c
example : tests check_b4a055744cc3_23 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第二十八条（节选）　境外人员在海南自由贸易港参加国家规定的船员培训项目，经考试合格的，可以按照有关规定申请相应的船员适任证书和培训合格证书。
可选申请及提议
-/
def check_b4a055744cc3_28 : Rule := ⟨"境外人员在海南自由贸易港参加国家规定的船员培训项目，经考试合格的，", none, some "按照有关规定", .request, "申请", "相应的船员适任证书和培训合格证书"⟩
theorem rule_b4a055744cc3_28 (e : Evidence) (c : Claim) :
    review check_b4a055744cc3_28 e c = .supported ↔ supported check_b4a055744cc3_28 e c :=
  supported_iff check_b4a055744cc3_28 e c
example : tests check_b4a055744cc3_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四十一条（节选）　在海南自由贸易港设立的融资租赁企业开展境内融资租赁业务，可以按照有关规定收取外币租金。
可选办理方式
-/
def check_b4a055744cc3_41 : Rule := ⟨"在海南自由贸易港设立的融资租赁企业开展境内融资租赁业务，", none, some "按照有关规定", .method, "收取", "外币租金"⟩
theorem rule_b4a055744cc3_41 (e : Evidence) (c : Claim) :
    review check_b4a055744cc3_41 e c = .supported ↔ supported check_b4a055744cc3_41 e c :=
  supported_iff check_b4a055744cc3_41 e c
example : tests check_b4a055744cc3_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
