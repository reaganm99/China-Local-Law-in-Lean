import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第十条（节选）　土地管理部门应及时向同级人民代表大会常务委员会、人民政府和上级土地管理部门报告辖区内土地管理法律、法规的实施情况以及重大土地违法案件的查处情况。
单字义务词与主语或事项与履行记录
-/
def check_148161758c79_10 : Rule :=
  ⟨"土地管理部门", .subject, "应及时向同级人民代表大会常务委员会、人民政府和上级土地管理部门报告辖区内土地管理法律、法规的实施情况以及重大土地违法案件的查处情况"⟩
theorem rule_148161758c79_10 (e : Evidence) :
    review check_148161758c79_10 e = .supports ↔ e.scope check_148161758c79_10.lead = .yes ∧
      e.subject check_148161758c79_10.lead = .yes ∧ frameMatches check_148161758c79_10 e = .yes ∧ e.excepted = .no ∧
      found check_148161758c79_10 e true = true ∧ found check_148161758c79_10 e false = false :=
  support_iff check_148161758c79_10 e
example : tests check_148161758c79_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三十六条（节选）　依法没收的非法财物应依法公开拍卖或按国家有关规定处理。
单字义务词与主语或事项与履行记录
-/
def check_148161758c79_36 : Rule :=
  ⟨"依法没收的非法财物", .subject, "应依法公开拍卖或按国家有关规定处理"⟩
theorem rule_148161758c79_36 (e : Evidence) :
    review check_148161758c79_36 e = .supports ↔ e.scope check_148161758c79_36.lead = .yes ∧
      e.subject check_148161758c79_36.lead = .yes ∧ frameMatches check_148161758c79_36 e = .yes ∧ e.excepted = .no ∧
      found check_148161758c79_36 e true = true ∧ found check_148161758c79_36 e false = false :=
  support_iff check_148161758c79_36 e
example : tests check_148161758c79_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第十条（节选）　业主应按规定配备相应的工程管理人员或委托建设监理机构，对建设工程质量、进度、投资等进行管理。
单字义务词与主语或事项与履行记录
-/
def check_f1f575bc8621_10 : Rule :=
  ⟨"业主", .subject, "应按规定配备相应的工程管理人员或委托建设监理机构，对建设工程质量、进度、投资等进行管理"⟩
theorem rule_f1f575bc8621_10 (e : Evidence) :
    review check_f1f575bc8621_10 e = .supports ↔ e.scope check_f1f575bc8621_10.lead = .yes ∧
      e.subject check_f1f575bc8621_10.lead = .yes ∧ frameMatches check_f1f575bc8621_10 e = .yes ∧ e.excepted = .no ∧
      found check_f1f575bc8621_10 e true = true ∧ found check_f1f575bc8621_10 e false = false :=
  support_iff check_f1f575bc8621_10 e
example : tests check_f1f575bc8621_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第十四条（节选）　在工程建设过程中，由于业主或其他不属承包商的原因造成承包商增加工程费用或延误工期，业主应按合同约定或国家有关规定给予相应赔偿。
单字义务词与办理场合与履行记录
-/
def check_f1f575bc8621_14 : Rule :=
  ⟨"在工程建设过程中，由于业主或其他不属承包商的原因造成承包商增加工程费用或延误工期，业主", .event, "应按合同约定或国家有关规定给予相应赔偿"⟩
theorem rule_f1f575bc8621_14 (e : Evidence) :
    review check_f1f575bc8621_14 e = .supports ↔ e.scope check_f1f575bc8621_14.lead = .yes ∧
      e.subject check_f1f575bc8621_14.lead = .yes ∧ frameMatches check_f1f575bc8621_14 e = .yes ∧ e.excepted = .no ∧
      found check_f1f575bc8621_14 e true = true ∧ found check_f1f575bc8621_14 e false = false :=
  support_iff check_f1f575bc8621_14 e
example : tests check_f1f575bc8621_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第十六条（节选）　设立建筑企业应按规定向建设行政主管部门申领资质证书，并向工商行政管理部门申领营业执照。
单字义务词与主语或事项与履行记录
-/
def check_f1f575bc8621_16 : Rule :=
  ⟨"设立建筑企业", .subject, "应按规定向建设行政主管部门申领资质证书，并向工商行政管理部门申领营业执照"⟩
theorem rule_f1f575bc8621_16 (e : Evidence) :
    review check_f1f575bc8621_16 e = .supports ↔ e.scope check_f1f575bc8621_16.lead = .yes ∧
      e.subject check_f1f575bc8621_16.lead = .yes ∧ frameMatches check_f1f575bc8621_16 e = .yes ∧ e.excepted = .no ∧
      found check_f1f575bc8621_16 e true = true ∧ found check_f1f575bc8621_16 e false = false :=
  support_iff check_f1f575bc8621_16 e
example : tests check_f1f575bc8621_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第十八条（节选）　承包商应按核准的资质等级和经营范围从事经营活动。
单字义务词与主语或事项与履行记录
-/
def check_f1f575bc8621_18 : Rule :=
  ⟨"承包商", .subject, "应按核准的资质等级和经营范围从事经营活动"⟩
theorem rule_f1f575bc8621_18 (e : Evidence) :
    review check_f1f575bc8621_18 e = .supports ↔ e.scope check_f1f575bc8621_18.lead = .yes ∧
      e.subject check_f1f575bc8621_18.lead = .yes ∧ frameMatches check_f1f575bc8621_18 e = .yes ∧ e.excepted = .no ∧
      found check_f1f575bc8621_18 e true = true ∧ found check_f1f575bc8621_18 e false = false :=
  support_iff check_f1f575bc8621_18 e
example : tests check_f1f575bc8621_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第二十一条（节选）　承包商应建立健全生产安全保障制度，改善劳动条件，消除事故隐患，保证安全生产。
单字义务词与主语或事项与履行记录
-/
def check_f1f575bc8621_21 : Rule :=
  ⟨"承包商", .subject, "应建立健全生产安全保障制度，改善劳动条件，消除事故隐患，保证安全生产"⟩
theorem rule_f1f575bc8621_21 (e : Evidence) :
    review check_f1f575bc8621_21 e = .supports ↔ e.scope check_f1f575bc8621_21.lead = .yes ∧
      e.subject check_f1f575bc8621_21.lead = .yes ∧ frameMatches check_f1f575bc8621_21 e = .yes ∧ e.excepted = .no ∧
      found check_f1f575bc8621_21 e true = true ∧ found check_f1f575bc8621_21 e false = false :=
  support_iff check_f1f575bc8621_21 e
example : tests check_f1f575bc8621_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第二十六条（节选）　在工程建设过程中，由于承包商的原因造成业主增加工程费用或延误工期，承包商应按合同约定或国家有关规定给予相应赔偿。
单字义务词与办理场合与履行记录
-/
def check_f1f575bc8621_26 : Rule :=
  ⟨"在工程建设过程中，由于承包商的原因造成业主增加工程费用或延误工期，承包商", .event, "应按合同约定或国家有关规定给予相应赔偿"⟩
theorem rule_f1f575bc8621_26 (e : Evidence) :
    review check_f1f575bc8621_26 e = .supports ↔ e.scope check_f1f575bc8621_26.lead = .yes ∧
      e.subject check_f1f575bc8621_26.lead = .yes ∧ frameMatches check_f1f575bc8621_26 e = .yes ∧ e.excepted = .no ∧
      found check_f1f575bc8621_26 e true = true ∧ found check_f1f575bc8621_26 e false = false :=
  support_iff check_f1f575bc8621_26 e
example : tests check_f1f575bc8621_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三十三条（节选）　承包商将建设工程分包给其他单位的，应签订分包合同，明确双方权利和义务。
单字义务词与前件与履行记录
-/
def check_f1f575bc8621_33 : Rule :=
  ⟨"承包商将建设工程分包给其他单位的，", .condition, "应签订分包合同，明确双方权利和义务"⟩
theorem rule_f1f575bc8621_33 (e : Evidence) :
    review check_f1f575bc8621_33 e = .supports ↔ e.scope check_f1f575bc8621_33.lead = .yes ∧
      e.subject check_f1f575bc8621_33.lead = .yes ∧ frameMatches check_f1f575bc8621_33 e = .yes ∧ e.excepted = .no ∧
      found check_f1f575bc8621_33 e true = true ∧ found check_f1f575bc8621_33 e false = false :=
  support_iff check_f1f575bc8621_33 e
example : tests check_f1f575bc8621_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二十二条（节选）　施工过程中发生质量事故的，施工承包商应按规定向业主、当地工程质量监督机构和有关部门报告，接受调查处理，并采取措施防止事故扩大。
单字义务词与前件与履行记录
-/
def check_8ef5f872e704_22 : Rule :=
  ⟨"施工过程中发生质量事故的，施工承包商", .condition, "应按规定向业主、当地工程质量监督机构和有关部门报告，接受调查处理，并采取措施防止事故扩大"⟩
theorem rule_8ef5f872e704_22 (e : Evidence) :
    review check_8ef5f872e704_22 e = .supports ↔ e.scope check_8ef5f872e704_22.lead = .yes ∧
      e.subject check_8ef5f872e704_22.lead = .yes ∧ frameMatches check_8ef5f872e704_22 e = .yes ∧ e.excepted = .no ∧
      found check_8ef5f872e704_22 e true = true ∧ found check_8ef5f872e704_22 e false = false :=
  support_iff check_8ef5f872e704_22 e
example : tests check_8ef5f872e704_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二十三条（节选）　建设工程在施工中出现质量问题或经竣工验收不合格的，施工承包商应予以返修。
单字义务词与前件与履行记录
-/
def check_8ef5f872e704_23 : Rule :=
  ⟨"建设工程在施工中出现质量问题或经竣工验收不合格的，施工承包商", .condition, "应予以返修"⟩
theorem rule_8ef5f872e704_23 (e : Evidence) :
    review check_8ef5f872e704_23 e = .supports ↔ e.scope check_8ef5f872e704_23.lead = .yes ∧
      e.subject check_8ef5f872e704_23.lead = .yes ∧ frameMatches check_8ef5f872e704_23 e = .yes ∧ e.excepted = .no ∧
      found check_8ef5f872e704_23 e true = true ∧ found check_8ef5f872e704_23 e false = false :=
  support_iff check_8ef5f872e704_23 e
example : tests check_8ef5f872e704_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二十四条（节选）　施工承包商应建立工程技术档案，及时、准确、完整地记录施工过程中的质量、技术控制情况。
单字义务词与主语或事项与履行记录
-/
def check_8ef5f872e704_24 : Rule :=
  ⟨"施工承包商", .subject, "应建立工程技术档案，及时、准确、完整地记录施工过程中的质量、技术控制情况"⟩
theorem rule_8ef5f872e704_24 (e : Evidence) :
    review check_8ef5f872e704_24 e = .supports ↔ e.scope check_8ef5f872e704_24.lead = .yes ∧
      e.subject check_8ef5f872e704_24.lead = .yes ∧ frameMatches check_8ef5f872e704_24 e = .yes ∧ e.excepted = .no ∧
      found check_8ef5f872e704_24 e true = true ∧ found check_8ef5f872e704_24 e false = false :=
  support_iff check_8ef5f872e704_24 e
example : tests check_8ef5f872e704_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二十五条（节选）　需要分包的工程，总包商应按规定将建设工程分包给资质符合工程要求的单位；
单字义务词与主语或事项与履行记录
-/
def check_8ef5f872e704_25 : Rule :=
  ⟨"需要分包的工程，总包商", .subject, "应按规定将建设工程分包给资质符合工程要求的单位"⟩
theorem rule_8ef5f872e704_25 (e : Evidence) :
    review check_8ef5f872e704_25 e = .supports ↔ e.scope check_8ef5f872e704_25.lead = .yes ∧
      e.subject check_8ef5f872e704_25.lead = .yes ∧ frameMatches check_8ef5f872e704_25 e = .yes ∧ e.excepted = .no ∧
      found check_8ef5f872e704_25 e true = true ∧ found check_8ef5f872e704_25 e false = false :=
  support_iff check_8ef5f872e704_25 e
example : tests check_8ef5f872e704_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第十条（节选）　依法制定的水生态环境保护规划是防治水污染的基本依据，规划的修订须经原批准机关批准。
单字义务词与主语或事项与履行记录
-/
def check_f995474ca4e9_10 : Rule :=
  ⟨"依法制定的水生态环境保护规划是防治水污染的基本依据，规划的修订", .subject, "须经原批准机关批准"⟩
theorem rule_f995474ca4e9_10 (e : Evidence) :
    review check_f995474ca4e9_10 e = .supports ↔ e.scope check_f995474ca4e9_10.lead = .yes ∧
      e.subject check_f995474ca4e9_10.lead = .yes ∧ frameMatches check_f995474ca4e9_10 e = .yes ∧ e.excepted = .no ∧
      found check_f995474ca4e9_10 e true = true ∧ found check_f995474ca4e9_10 e false = false :=
  support_iff check_f995474ca4e9_10 e
example : tests check_f995474ca4e9_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
