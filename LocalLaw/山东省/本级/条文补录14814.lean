import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第十九条（节选）　劳动和社会保障监察人员在监察过程中与当事人有直接利害关系的，应当回避。
完整前件与应办分支
-/
def check_87fc29f19990_19 : Rule :=
  ⟨"劳动和社会保障监察人员在监察过程中与当事人有直接利害关系的", "应当回避", .duty⟩
theorem rule_87fc29f19990_19 (e : Evidence) :
    applyRule check_87fc29f19990_19 e = result check_87fc29f19990_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87fc29f19990_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87fc29f19990_19.response = .yes :=
  triggered_iff check_87fc29f19990_19 e
example : tests check_87fc29f19990_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四十八条（节选）　因建设活动需要临时使用土地的，应当取得城市、县城乡规划主管部门核发的临时建设用地规划许可证，并依法办理临时用地批准手续。
完整前件与应办分支
-/
def check_7633544400d9_48 : Rule :=
  ⟨"因建设活动需要临时使用土地的", "应当取得城市、县城乡规划主管部门核发的临时建设用地规划许可证，并依法办理临时用地批准手续", .duty⟩
theorem rule_7633544400d9_48 (e : Evidence) :
    applyRule check_7633544400d9_48 e = result check_7633544400d9_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7633544400d9_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7633544400d9_48.response = .yes :=
  triggered_iff check_7633544400d9_48 e
example : tests check_7633544400d9_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第十二条（节选）　招标人采用公开招标方式的，应当发布招标公告。
完整前件与应办分支
-/
def check_6abcebca8cd5_12 : Rule :=
  ⟨"招标人采用公开招标方式的", "应当发布招标公告", .duty⟩
theorem rule_6abcebca8cd5_12 (e : Evidence) :
    applyRule check_6abcebca8cd5_12 e = result check_6abcebca8cd5_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6abcebca8cd5_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6abcebca8cd5_12.response = .yes :=
  triggered_iff check_6abcebca8cd5_12 e
example : tests check_6abcebca8cd5_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第十三条（节选）　招标人采用邀请招标方式的，应当向三个以上具备承担招标项目能力、资信良好的特定法人或者其他组织发出投标邀请书。
完整前件与应办分支
-/
def check_6abcebca8cd5_13 : Rule :=
  ⟨"招标人采用邀请招标方式的", "应当向三个以上具备承担招标项目能力、资信良好的特定法人或者其他组织发出投标邀请书", .duty⟩
theorem rule_6abcebca8cd5_13 (e : Evidence) :
    applyRule check_6abcebca8cd5_13 e = result check_6abcebca8cd5_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6abcebca8cd5_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6abcebca8cd5_13.response = .yes :=
  triggered_iff check_6abcebca8cd5_13 e
example : tests check_6abcebca8cd5_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第十八条（节选）　招标项目进行有标底招标的，招标人应当根据项目设计方案、有关标准与定额、资金概算以及市场价格等情况合理编制和确定标底。
完整前件与应办分支
-/
def check_6abcebca8cd5_18 : Rule :=
  ⟨"招标项目进行有标底招标的", "招标人应当根据项目设计方案、有关标准与定额、资金概算以及市场价格等情况合理编制和确定标底", .duty⟩
theorem rule_6abcebca8cd5_18 (e : Evidence) :
    applyRule check_6abcebca8cd5_18 e = result check_6abcebca8cd5_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6abcebca8cd5_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6abcebca8cd5_18.response = .yes :=
  triggered_iff check_6abcebca8cd5_18 e
example : tests check_6abcebca8cd5_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第二十二条（节选）　以联合体形式参加投标的，投标文件中必须有联合体各方的印章和法定代表人的签字或者法定代表人委托人的签字。
完整前件与应办分支
-/
def check_6abcebca8cd5_22 : Rule :=
  ⟨"以联合体形式参加投标的", "投标文件中必须有联合体各方的印章和法定代表人的签字或者法定代表人委托人的签字", .duty⟩
theorem rule_6abcebca8cd5_22 (e : Evidence) :
    applyRule check_6abcebca8cd5_22 e = result check_6abcebca8cd5_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6abcebca8cd5_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6abcebca8cd5_22.response = .yes :=
  triggered_iff check_6abcebca8cd5_22 e
example : tests check_6abcebca8cd5_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第二十四条（节选）　招标文件要求投标人缴纳投标保证金或者提供其他形式担保的，投标人应当在提交投标文件截止之日前向招标人缴纳投标保证金或者提供其他形式的担保。
完整前件与应办分支
-/
def check_6abcebca8cd5_24 : Rule :=
  ⟨"招标文件要求投标人缴纳投标保证金或者提供其他形式担保的", "投标人应当在提交投标文件截止之日前向招标人缴纳投标保证金或者提供其他形式的担保", .duty⟩
theorem rule_6abcebca8cd5_24 (e : Evidence) :
    applyRule check_6abcebca8cd5_24 e = result check_6abcebca8cd5_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6abcebca8cd5_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6abcebca8cd5_24.response = .yes :=
  triggered_iff check_6abcebca8cd5_24 e
example : tests check_6abcebca8cd5_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三十五条（节选）　评标过程中，评标委员会发现投标文件没有对招标文件提出的实质性要求和条件作出响应，或者明显不符合招标文件规定的技术标准，或者附有招标人不能接受的条件的，评标委员会可以否决该投标。
完整前件与可选分支
-/
def check_6abcebca8cd5_35 : Rule :=
  ⟨"评标过程中，评标委员会发现投标文件没有对招标文件提出的实质性要求和条件作出响应，或者明显不符合招标文件规定的技术标准，或者附有招标人不能接受的条件的", "评标委员会可以否决该投标", .option⟩
theorem rule_6abcebca8cd5_35 (e : Evidence) :
    applyRule check_6abcebca8cd5_35 e = result check_6abcebca8cd5_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6abcebca8cd5_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6abcebca8cd5_35.response = .yes :=
  triggered_iff check_6abcebca8cd5_35 e
example : tests check_6abcebca8cd5_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第十八条（节选）　在港口规划区内需要临时使用港口岸线的，应当向所在地设区的市人民政府交通港口管理部门提出书面申请。
完整前件与应办分支
-/
def check_4d5da570eeed_18 : Rule :=
  ⟨"在港口规划区内需要临时使用港口岸线的", "应当向所在地设区的市人民政府交通港口管理部门提出书面申请", .duty⟩
theorem rule_4d5da570eeed_18 (e : Evidence) :
    applyRule check_4d5da570eeed_18 e = result check_4d5da570eeed_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d5da570eeed_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d5da570eeed_18.response = .yes :=
  triggered_iff check_4d5da570eeed_18 e
example : tests check_4d5da570eeed_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二十九条（节选）　港口经营人需要变更港口经营许可证载明事项的，应当按规定办理变更手续。
完整前件与应办分支
-/
def check_4d5da570eeed_29 : Rule :=
  ⟨"港口经营人需要变更港口经营许可证载明事项的", "应当按规定办理变更手续", .duty⟩
theorem rule_4d5da570eeed_29 (e : Evidence) :
    applyRule check_4d5da570eeed_29 e = result check_4d5da570eeed_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d5da570eeed_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d5da570eeed_29.response = .yes :=
  triggered_iff check_4d5da570eeed_29 e
example : tests check_4d5da570eeed_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第四十六条（节选）　遇有旅客滞留、货物积压而阻塞港口的，港口经营人应当立即报告所在地交通港口管理部门。
完整前件与应办分支
-/
def check_4d5da570eeed_46 : Rule :=
  ⟨"遇有旅客滞留、货物积压而阻塞港口的", "港口经营人应当立即报告所在地交通港口管理部门", .duty⟩
theorem rule_4d5da570eeed_46 (e : Evidence) :
    applyRule check_4d5da570eeed_46 e = result check_4d5da570eeed_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d5da570eeed_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d5da570eeed_46.response = .yes :=
  triggered_iff check_4d5da570eeed_46 e
example : tests check_4d5da570eeed_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第六十五条（节选）　在石油、化工、电力、邮电、粮油、造船、煤炭等专用码头从事港口经营业务以及在渔业港口从事经营性货物运输服务的，适用本条例。
完整前件与适用依据分支
-/
def check_4d5da570eeed_65 : Rule :=
  ⟨"在石油、化工、电力、邮电、粮油、造船、煤炭等专用码头从事港口经营业务以及在渔业港口从事经营性货物运输服务的", "适用本条例", .referral⟩
theorem rule_4d5da570eeed_65 (e : Evidence) :
    applyRule check_4d5da570eeed_65 e = result check_4d5da570eeed_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d5da570eeed_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d5da570eeed_65.response = .yes :=
  triggered_iff check_4d5da570eeed_65 e
example : tests check_4d5da570eeed_65 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第三十二条（节选）　暂予监外执行的社区矫正对象死亡的，社区矫正机构还应当将有关情况告知有关监狱、看守所。
完整前件与应办分支
-/
def check_510e976a94a3_32 : Rule :=
  ⟨"暂予监外执行的社区矫正对象死亡的", "社区矫正机构还应当将有关情况告知有关监狱、看守所", .duty⟩
theorem rule_510e976a94a3_32 (e : Evidence) :
    applyRule check_510e976a94a3_32 e = result check_510e976a94a3_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_510e976a94a3_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_510e976a94a3_32.response = .yes :=
  triggered_iff check_510e976a94a3_32 e
example : tests check_510e976a94a3_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第二十八条（节选）　从事国内快件寄递、集邮票品经营和仿印邮票图案活动的，必须取得省邮政管理部门的批准。
完整前件与应办分支
-/
def check_e6384622f691_28 : Rule :=
  ⟨"从事国内快件寄递、集邮票品经营和仿印邮票图案活动的", "必须取得省邮政管理部门的批准", .duty⟩
theorem rule_e6384622f691_28 (e : Evidence) :
    applyRule check_e6384622f691_28 e = result check_e6384622f691_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6384622f691_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6384622f691_28.response = .yes :=
  triggered_iff check_e6384622f691_28 e
example : tests check_e6384622f691_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第十八条（节选）　相同的非物质文化遗产项目，其形式和内涵在两个以上地区均保持完整的，可以同时列入上一级非物质文化遗产代表性项目名录。
完整前件与可选分支
-/
def check_362e5db5185c_18 : Rule :=
  ⟨"相同的非物质文化遗产项目，其形式和内涵在两个以上地区均保持完整的", "可以同时列入上一级非物质文化遗产代表性项目名录", .option⟩
theorem rule_362e5db5185c_18 (e : Evidence) :
    applyRule check_362e5db5185c_18 e = result check_362e5db5185c_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_362e5db5185c_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_362e5db5185c_18.response = .yes :=
  triggered_iff check_362e5db5185c_18 e
example : tests check_362e5db5185c_18 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第三十八条（节选）　文化生态保护区内的非物质文化遗产资源遭受严重破坏，不再符合文化生态保护区条件的，由县级以上人民政府予以撤销并向社会公布。
完整前件与指定办理分支
-/
def check_362e5db5185c_38 : Rule :=
  ⟨"文化生态保护区内的非物质文化遗产资源遭受严重破坏，不再符合文化生态保护区条件的", "由县级以上人民政府予以撤销并向社会公布", .assignment⟩
theorem rule_362e5db5185c_38 (e : Evidence) :
    applyRule check_362e5db5185c_38 e = result check_362e5db5185c_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_362e5db5185c_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_362e5db5185c_38.response = .yes :=
  triggered_iff check_362e5db5185c_38 e
example : tests check_362e5db5185c_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第四十五条（节选）　违反本条例规定，非物质文化遗产代表性项目的代表性传承人无正当理由不履行规定义务的，县级以上人民政府文化主管部门可以取消其代表性传承人资格，重新认定该项目的代表性传承人。
完整前件与可选分支
-/
def check_362e5db5185c_45 : Rule :=
  ⟨"违反本条例规定，非物质文化遗产代表性项目的代表性传承人无正当理由不履行规定义务的", "县级以上人民政府文化主管部门可以取消其代表性传承人资格，重新认定该项目的代表性传承人", .option⟩
theorem rule_362e5db5185c_45 (e : Evidence) :
    applyRule check_362e5db5185c_45 e = result check_362e5db5185c_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_362e5db5185c_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_362e5db5185c_45.response = .yes :=
  triggered_iff check_362e5db5185c_45 e
example : tests check_362e5db5185c_45 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
