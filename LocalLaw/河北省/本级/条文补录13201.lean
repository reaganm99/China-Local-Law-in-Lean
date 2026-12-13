import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第二十八条（节选）　经营性人力资源服务机构从事劳务派遣业务的，执行国家有关劳务派遣的规定。
完整前件与适用依据分支
-/
def check_5e84e09d7002_28 : Rule :=
  ⟨"经营性人力资源服务机构从事劳务派遣业务的", "执行国家有关劳务派遣的规定", .referral⟩
theorem rule_5e84e09d7002_28 (e : Evidence) :
    applyRule check_5e84e09d7002_28 e = result check_5e84e09d7002_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5e84e09d7002_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5e84e09d7002_28.response = .yes :=
  triggered_iff check_5e84e09d7002_28 e
example : tests check_5e84e09d7002_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第六十五条（节选）　违反本条例规定，供电、供水、供热、供气、广电、通信等公用企业事业单位滥用市场支配地位，强迫经营主体接受不合理条件或者向经营主体收取不合理费用的，由有关行政机关依据《中华人民共和国反垄断法》等法律法规进行查处。
完整前件与指定办理分支
-/
def check_3fa898fd068d_65 : Rule :=
  ⟨"违反本条例规定，供电、供水、供热、供气、广电、通信等公用企业事业单位滥用市场支配地位，强迫经营主体接受不合理条件或者向经营主体收取不合理费用的", "由有关行政机关依据《中华人民共和国反垄断法》等法律法规进行查处", .assignment⟩
theorem rule_3fa898fd068d_65 (e : Evidence) :
    applyRule check_3fa898fd068d_65 e = result check_3fa898fd068d_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3fa898fd068d_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3fa898fd068d_65.response = .yes :=
  triggered_iff check_3fa898fd068d_65 e
example : tests check_3fa898fd068d_65 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第四十一条（节选）　本省户籍的人员在本省行政区域以外实施见义勇为行为并被确认的，适用本条例第四章的有关规定。
完整前件与适用依据分支
-/
def check_98777e5c8912_41 : Rule :=
  ⟨"本省户籍的人员在本省行政区域以外实施见义勇为行为并被确认的", "适用本条例第四章的有关规定", .referral⟩
theorem rule_98777e5c8912_41 (e : Evidence) :
    applyRule check_98777e5c8912_41 e = result check_98777e5c8912_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98777e5c8912_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98777e5c8912_41.response = .yes :=
  triggered_iff check_98777e5c8912_41 e
example : tests check_98777e5c8912_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四十六条（节选）　违反本条例规定，对被约谈的用人单位,在约定期限内拒不改正的，妇女联合会可以通过媒体公布，并报送劳动保障行政部门依法查处,或者向所在地人民法院提起诉讼。
完整前件与可选分支
-/
def check_efb3addc320f_46 : Rule :=
  ⟨"违反本条例规定，对被约谈的用人单位,在约定期限内拒不改正的", "妇女联合会可以通过媒体公布，并报送劳动保障行政部门依法查处,或者向所在地人民法院提起诉讼", .option⟩
theorem rule_efb3addc320f_46 (e : Evidence) :
    applyRule check_efb3addc320f_46 e = result check_efb3addc320f_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_efb3addc320f_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_efb3addc320f_46.response = .yes :=
  triggered_iff check_efb3addc320f_46 e
example : tests check_efb3addc320f_46 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第五十一条（节选）　违反本条例规定，侵害妇女合法权益，其他法律、行政法规已有处理规定的，从其规定。
完整前件与适用依据分支
-/
def check_efb3addc320f_51 : Rule :=
  ⟨"违反本条例规定，侵害妇女合法权益，其他法律、行政法规已有处理规定的", "从其规定", .referral⟩
theorem rule_efb3addc320f_51 (e : Evidence) :
    applyRule check_efb3addc320f_51 e = result check_efb3addc320f_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_efb3addc320f_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_efb3addc320f_51.response = .yes :=
  triggered_iff check_efb3addc320f_51 e
example : tests check_efb3addc320f_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第四十三条（节选）　工会对违反工会法及本办法规定侵犯其合法权益的，有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼。
完整前件与行权分支
-/
def check_a3679e52960b_43 : Rule :=
  ⟨"工会对违反工会法及本办法规定侵犯其合法权益的", "有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼", .right⟩
theorem rule_a3679e52960b_43 (e : Evidence) :
    applyRule check_a3679e52960b_43 e = result check_a3679e52960b_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3679e52960b_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3679e52960b_43.response = .yes :=
  triggered_iff check_a3679e52960b_43 e
example : tests check_a3679e52960b_43 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第十三条（节选）　根据防洪规划进行河道整治需要征收、征用土地的，由建设单位有关征收、征用手续。
完整前件与指定办理分支
-/
def check_b1dc87ef592f_13 : Rule :=
  ⟨"根据防洪规划进行河道整治需要征收、征用土地的", "由建设单位有关征收、征用手续", .assignment⟩
theorem rule_b1dc87ef592f_13 (e : Evidence) :
    applyRule check_b1dc87ef592f_13 e = result check_b1dc87ef592f_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1dc87ef592f_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1dc87ef592f_13.response = .yes :=
  triggered_iff check_b1dc87ef592f_13 e
example : tests check_b1dc87ef592f_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第四十六条（节选）　国家机关及其工作人员、法律援助机构及其工作人员，律师事务所、基层法律服务所、律师、基层法律服务工作者在法律援助工作中违反规定的，依照有关法律、法规承担相应的法律责任。
完整前件与适用依据分支
-/
def check_78fa0e06bc4f_46 : Rule :=
  ⟨"国家机关及其工作人员、法律援助机构及其工作人员，律师事务所、基层法律服务所、律师、基层法律服务工作者在法律援助工作中违反规定的", "依照有关法律、法规承担相应的法律责任", .referral⟩
theorem rule_78fa0e06bc4f_46 (e : Evidence) :
    applyRule check_78fa0e06bc4f_46 e = result check_78fa0e06bc4f_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_78fa0e06bc4f_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_78fa0e06bc4f_46.response = .yes :=
  triggered_iff check_78fa0e06bc4f_46 e
example : tests check_78fa0e06bc4f_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第二十三条（节选）　沿海农村集体经济组织或者村民委员会依据海域使用管理法第二十二条规定取得海域使用权的，该海域应当由本集体经济组织的成员承包，用于渔业养殖。
完整前件与应办分支
-/
def check_67c069c82dd8_23 : Rule :=
  ⟨"沿海农村集体经济组织或者村民委员会依据海域使用管理法第二十二条规定取得海域使用权的", "该海域应当由本集体经济组织的成员承包，用于渔业养殖", .duty⟩
theorem rule_67c069c82dd8_23 (e : Evidence) :
    applyRule check_67c069c82dd8_23 e = result check_67c069c82dd8_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67c069c82dd8_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67c069c82dd8_23.response = .yes :=
  triggered_iff check_67c069c82dd8_23 e
example : tests check_67c069c82dd8_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第二十一条（节选）　网络信息服务提供者违反本规定，未履行网络用户身份管理、网络信息内容管理、网络虚假信息处置、网络虚假信息投诉举报等主体责任的，按照有关法律、法规和国家规定予以处理。
完整前件与适用依据分支
-/
def check_995bdd4c388d_21 : Rule :=
  ⟨"网络信息服务提供者违反本规定，未履行网络用户身份管理、网络信息内容管理、网络虚假信息处置、网络虚假信息投诉举报等主体责任的", "按照有关法律、法规和国家规定予以处理", .referral⟩
theorem rule_995bdd4c388d_21 (e : Evidence) :
    applyRule check_995bdd4c388d_21 e = result check_995bdd4c388d_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_995bdd4c388d_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_995bdd4c388d_21.response = .yes :=
  triggered_iff check_995bdd4c388d_21 e
example : tests check_995bdd4c388d_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第十三条（节选）　司法、行政执法机关的负责人指使或者授意承办人违法办案的，由该负责人承担主要责任。
完整前件与指定办理分支
-/
def check_cf68aa3299a4_13 : Rule :=
  ⟨"司法、行政执法机关的负责人指使或者授意承办人违法办案的", "由该负责人承担主要责任", .assignment⟩
theorem rule_cf68aa3299a4_13 (e : Evidence) :
    applyRule check_cf68aa3299a4_13 e = result check_cf68aa3299a4_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf68aa3299a4_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf68aa3299a4_13.response = .yes :=
  triggered_iff check_cf68aa3299a4_13 e
example : tests check_cf68aa3299a4_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律、法规的有关规定。
完整前件与适用依据分支
-/
def check_0930f9e5febf_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律、法规的有关规定", .referral⟩
theorem rule_0930f9e5febf_3 (e : Evidence) :
    applyRule check_0930f9e5febf_3 e = result check_0930f9e5febf_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0930f9e5febf_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0930f9e5febf_3.response = .yes :=
  triggered_iff check_0930f9e5febf_3 e
example : tests check_0930f9e5febf_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
