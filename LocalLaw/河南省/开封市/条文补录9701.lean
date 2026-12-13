import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第二十六条（节选）　对非国有历史建筑进行修缮和维护，市、区人民政府应当给予资金补助和技术支持。
应为事项正反记录核对
-/
def check_fdace2a45291_26 : Rule :=
  ⟨"对非国有历史建筑进行修缮和维护，市、区人民政府", .duty, "给予资金补助和技术支持"⟩
theorem rule_fdace2a45291_26 (e : Evidence) :
    (review check_fdace2a45291_26 e = present check_fdace2a45291_26.mode ↔ eligible check_fdace2a45291_26 e ∧
      e.confirms check_fdace2a45291_26.conduct = .yes ∧ e.refutes check_fdace2a45291_26.conduct = .no) ∧
    (review check_fdace2a45291_26 e = absent check_fdace2a45291_26.mode ↔ eligible check_fdace2a45291_26 e ∧
      e.confirms check_fdace2a45291_26.conduct = .no ∧ e.refutes check_fdace2a45291_26.conduct = .yes) ∧
    (review check_fdace2a45291_26 e = .conflict ↔ eligible check_fdace2a45291_26 e ∧
      e.confirms check_fdace2a45291_26.conduct = .yes ∧ e.refutes check_fdace2a45291_26.conduct = .yes) :=
  outcomes check_fdace2a45291_26 e
example : tests check_fdace2a45291_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第十条（节选）　经批准的中小学校、幼儿园布局专项规划应当作为强制性内容纳入城市、镇控制性详细规划予以落实，纳入乡规划、村庄规划统筹实施。
应为事项正反记录核对
-/
def check_07ae270b0e0c_10 : Rule :=
  ⟨"经批准的中小学校、幼儿园布局专项规划", .duty, "作为强制性内容纳入城市、镇控制性详细规划予以落实，纳入乡规划、村庄规划统筹实施"⟩
theorem rule_07ae270b0e0c_10 (e : Evidence) :
    (review check_07ae270b0e0c_10 e = present check_07ae270b0e0c_10.mode ↔ eligible check_07ae270b0e0c_10 e ∧
      e.confirms check_07ae270b0e0c_10.conduct = .yes ∧ e.refutes check_07ae270b0e0c_10.conduct = .no) ∧
    (review check_07ae270b0e0c_10 e = absent check_07ae270b0e0c_10.mode ↔ eligible check_07ae270b0e0c_10 e ∧
      e.confirms check_07ae270b0e0c_10.conduct = .no ∧ e.refutes check_07ae270b0e0c_10.conduct = .yes) ∧
    (review check_07ae270b0e0c_10 e = .conflict ↔ eligible check_07ae270b0e0c_10 e ∧
      e.confirms check_07ae270b0e0c_10.conduct = .yes ∧ e.refutes check_07ae270b0e0c_10.conduct = .yes) :=
  outcomes check_07ae270b0e0c_10 e
example : tests check_07ae270b0e0c_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第二十二条（节选）　市人民政府住房城乡建设、交通运输、城市管理等部门应当制定并公布各类工程建设项目的风险划分标准和风险等级，会同市人民政府发展改革、自然资源和规划等部门实行差异化审批、监督和管理。
应为事项正反记录核对
-/
def check_d65569935e14_22 : Rule :=
  ⟨"市人民政府住房城乡建设、交通运输、城市管理等部门", .duty, "制定并公布各类工程建设项目的风险划分标准和风险等级，会同市人民政府发展改革、自然资源和规划等部门实行差异化审批、监督和管理"⟩
theorem rule_d65569935e14_22 (e : Evidence) :
    (review check_d65569935e14_22 e = present check_d65569935e14_22.mode ↔ eligible check_d65569935e14_22 e ∧
      e.confirms check_d65569935e14_22.conduct = .yes ∧ e.refutes check_d65569935e14_22.conduct = .no) ∧
    (review check_d65569935e14_22 e = absent check_d65569935e14_22.mode ↔ eligible check_d65569935e14_22 e ∧
      e.confirms check_d65569935e14_22.conduct = .no ∧ e.refutes check_d65569935e14_22.conduct = .yes) ∧
    (review check_d65569935e14_22 e = .conflict ↔ eligible check_d65569935e14_22 e ∧
      e.confirms check_d65569935e14_22.conduct = .yes ∧ e.refutes check_d65569935e14_22.conduct = .yes) :=
  outcomes check_d65569935e14_22 e
example : tests check_d65569935e14_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第二十三条（节选）　市、县、区人民政府应当依托一体化政务服务平台和政务数据平台，建立惠企政策统一服务平台。
应为事项正反记录核对
-/
def check_d65569935e14_23 : Rule :=
  ⟨"市、县、区人民政府", .duty, "依托一体化政务服务平台和政务数据平台，建立惠企政策统一服务平台"⟩
theorem rule_d65569935e14_23 (e : Evidence) :
    (review check_d65569935e14_23 e = present check_d65569935e14_23.mode ↔ eligible check_d65569935e14_23 e ∧
      e.confirms check_d65569935e14_23.conduct = .yes ∧ e.refutes check_d65569935e14_23.conduct = .no) ∧
    (review check_d65569935e14_23 e = absent check_d65569935e14_23.mode ↔ eligible check_d65569935e14_23 e ∧
      e.confirms check_d65569935e14_23.conduct = .no ∧ e.refutes check_d65569935e14_23.conduct = .yes) ∧
    (review check_d65569935e14_23 e = .conflict ↔ eligible check_d65569935e14_23 e ∧
      e.confirms check_d65569935e14_23.conduct = .yes ∧ e.refutes check_d65569935e14_23.conduct = .yes) :=
  outcomes check_d65569935e14_23 e
example : tests check_d65569935e14_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第三十条（节选）　经市、县、区人民政府市场监管部门告知先行确认法律文书送达地址以及承诺相关责任等事项后，经营主体应当承诺对填报的住所地地址、电话、邮箱真实性负责，以及时有效接受行政管理、行政执法、司法和仲裁部门送达的法律文书。
应为事项正反记录核对
-/
def check_d65569935e14_30 : Rule :=
  ⟨"经市、县、区人民政府市场监管部门告知先行确认法律文书送达地址以及承诺相关责任等事项后，经营主体", .duty, "承诺对填报的住所地地址、电话、邮箱真实性负责，以及时有效接受行政管理、行政执法、司法和仲裁部门送达的法律文书"⟩
theorem rule_d65569935e14_30 (e : Evidence) :
    (review check_d65569935e14_30 e = present check_d65569935e14_30.mode ↔ eligible check_d65569935e14_30 e ∧
      e.confirms check_d65569935e14_30.conduct = .yes ∧ e.refutes check_d65569935e14_30.conduct = .no) ∧
    (review check_d65569935e14_30 e = absent check_d65569935e14_30.mode ↔ eligible check_d65569935e14_30 e ∧
      e.confirms check_d65569935e14_30.conduct = .no ∧ e.refutes check_d65569935e14_30.conduct = .yes) ∧
    (review check_d65569935e14_30 e = .conflict ↔ eligible check_d65569935e14_30 e ∧
      e.confirms check_d65569935e14_30.conduct = .yes ∧ e.refutes check_d65569935e14_30.conduct = .yes) :=
  outcomes check_d65569935e14_30 e
example : tests check_d65569935e14_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第二十六条（节选）　确需改变的，应当向城市公共供水单位提出申请。
应为事项正反记录核对
-/
def check_d585e90fe0a9_26 : Rule :=
  ⟨"确需改变的，", .duty, "向城市公共供水单位提出申请"⟩
theorem rule_d585e90fe0a9_26 (e : Evidence) :
    (review check_d585e90fe0a9_26 e = present check_d585e90fe0a9_26.mode ↔ eligible check_d585e90fe0a9_26 e ∧
      e.confirms check_d585e90fe0a9_26.conduct = .yes ∧ e.refutes check_d585e90fe0a9_26.conduct = .no) ∧
    (review check_d585e90fe0a9_26 e = absent check_d585e90fe0a9_26.mode ↔ eligible check_d585e90fe0a9_26 e ∧
      e.confirms check_d585e90fe0a9_26.conduct = .no ∧ e.refutes check_d585e90fe0a9_26.conduct = .yes) ∧
    (review check_d585e90fe0a9_26 e = .conflict ↔ eligible check_d585e90fe0a9_26 e ∧
      e.confirms check_d585e90fe0a9_26.conduct = .yes ∧ e.refutes check_d585e90fe0a9_26.conduct = .yes) :=
  outcomes check_d585e90fe0a9_26 e
example : tests check_d585e90fe0a9_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第三条（节选）　居家社区养老服务应当以老年人需求为导向，遵循政府主导、家庭尽责、社会参与、统筹发展、保障基本、普惠多样的原则。
应为事项正反记录核对
-/
def check_31f37b2dcf2a_3 : Rule :=
  ⟨"居家社区养老服务", .duty, "以老年人需求为导向，遵循政府主导、家庭尽责、社会参与、统筹发展、保障基本、普惠多样的原则"⟩
theorem rule_31f37b2dcf2a_3 (e : Evidence) :
    (review check_31f37b2dcf2a_3 e = present check_31f37b2dcf2a_3.mode ↔ eligible check_31f37b2dcf2a_3 e ∧
      e.confirms check_31f37b2dcf2a_3.conduct = .yes ∧ e.refutes check_31f37b2dcf2a_3.conduct = .no) ∧
    (review check_31f37b2dcf2a_3 e = absent check_31f37b2dcf2a_3.mode ↔ eligible check_31f37b2dcf2a_3 e ∧
      e.confirms check_31f37b2dcf2a_3.conduct = .no ∧ e.refutes check_31f37b2dcf2a_3.conduct = .yes) ∧
    (review check_31f37b2dcf2a_3 e = .conflict ↔ eligible check_31f37b2dcf2a_3 e ∧
      e.confirms check_31f37b2dcf2a_3.conduct = .yes ∧ e.refutes check_31f37b2dcf2a_3.conduct = .yes) :=
  outcomes check_31f37b2dcf2a_3 e
example : tests check_31f37b2dcf2a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第二十七条（节选）　拥有固定场所从事农作物脱粒、脱壳的经营者应当封闭作业空间，配备抑尘、除尘、防尘设备。
应为事项正反记录核对
-/
def check_c89daa6b24a1_27 : Rule :=
  ⟨"拥有固定场所从事农作物脱粒、脱壳的经营者", .duty, "封闭作业空间，配备抑尘、除尘、防尘设备"⟩
theorem rule_c89daa6b24a1_27 (e : Evidence) :
    (review check_c89daa6b24a1_27 e = present check_c89daa6b24a1_27.mode ↔ eligible check_c89daa6b24a1_27 e ∧
      e.confirms check_c89daa6b24a1_27.conduct = .yes ∧ e.refutes check_c89daa6b24a1_27.conduct = .no) ∧
    (review check_c89daa6b24a1_27 e = absent check_c89daa6b24a1_27.mode ↔ eligible check_c89daa6b24a1_27 e ∧
      e.confirms check_c89daa6b24a1_27.conduct = .no ∧ e.refutes check_c89daa6b24a1_27.conduct = .yes) ∧
    (review check_c89daa6b24a1_27 e = .conflict ↔ eligible check_c89daa6b24a1_27 e ∧
      e.confirms check_c89daa6b24a1_27.conduct = .yes ∧ e.refutes check_c89daa6b24a1_27.conduct = .yes) :=
  outcomes check_c89daa6b24a1_27 e
example : tests check_c89daa6b24a1_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第二十二条（节选）　市、县、区人民政府应当科学规划、合理布局，建设完善公共交通、公共卫生、公共停车场、公共文化体育、公园绿地等城乡公共设施，为践行文明行为提供保障。
应为事项正反记录核对
-/
def check_5f2e532f03ce_22 : Rule :=
  ⟨"市、县、区人民政府", .duty, "科学规划、合理布局，建设完善公共交通、公共卫生、公共停车场、公共文化体育、公园绿地等城乡公共设施，为践行文明行为提供保障"⟩
theorem rule_5f2e532f03ce_22 (e : Evidence) :
    (review check_5f2e532f03ce_22 e = present check_5f2e532f03ce_22.mode ↔ eligible check_5f2e532f03ce_22 e ∧
      e.confirms check_5f2e532f03ce_22.conduct = .yes ∧ e.refutes check_5f2e532f03ce_22.conduct = .no) ∧
    (review check_5f2e532f03ce_22 e = absent check_5f2e532f03ce_22.mode ↔ eligible check_5f2e532f03ce_22 e ∧
      e.confirms check_5f2e532f03ce_22.conduct = .no ∧ e.refutes check_5f2e532f03ce_22.conduct = .yes) ∧
    (review check_5f2e532f03ce_22 e = .conflict ↔ eligible check_5f2e532f03ce_22 e ∧
      e.confirms check_5f2e532f03ce_22.conduct = .yes ∧ e.refutes check_5f2e532f03ce_22.conduct = .yes) :=
  outcomes check_5f2e532f03ce_22 e
example : tests check_5f2e532f03ce_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第十三条（节选）　海绵城市设施应当与主体工程同步设计、同步建设、同步验收、同步投入使用。
应为事项正反记录核对
-/
def check_572b128e372c_13 : Rule :=
  ⟨"海绵城市设施", .duty, "与主体工程同步设计、同步建设、同步验收、同步投入使用"⟩
theorem rule_572b128e372c_13 (e : Evidence) :
    (review check_572b128e372c_13 e = present check_572b128e372c_13.mode ↔ eligible check_572b128e372c_13 e ∧
      e.confirms check_572b128e372c_13.conduct = .yes ∧ e.refutes check_572b128e372c_13.conduct = .no) ∧
    (review check_572b128e372c_13 e = absent check_572b128e372c_13.mode ↔ eligible check_572b128e372c_13 e ∧
      e.confirms check_572b128e372c_13.conduct = .no ∧ e.refutes check_572b128e372c_13.conduct = .yes) ∧
    (review check_572b128e372c_13 e = .conflict ↔ eligible check_572b128e372c_13 e ∧
      e.confirms check_572b128e372c_13.conduct = .yes ∧ e.refutes check_572b128e372c_13.conduct = .yes) :=
  outcomes check_572b128e372c_13 e
example : tests check_572b128e372c_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第四十条（节选）　市、尉氏县、祥符区人民政府应当根据淮河流域防洪规划和国家、省规定的防洪标准，结合防洪工程实际状况，科学编制本辖区贾鲁河流域防御洪水预案，并及时修订完善，依法向社会公布。
应为事项正反记录核对
-/
def check_f66a9407ccef_40 : Rule :=
  ⟨"市、尉氏县、祥符区人民政府", .duty, "根据淮河流域防洪规划和国家、省规定的防洪标准，结合防洪工程实际状况，科学编制本辖区贾鲁河流域防御洪水预案，并及时修订完善，依法向社会公布"⟩
theorem rule_f66a9407ccef_40 (e : Evidence) :
    (review check_f66a9407ccef_40 e = present check_f66a9407ccef_40.mode ↔ eligible check_f66a9407ccef_40 e ∧
      e.confirms check_f66a9407ccef_40.conduct = .yes ∧ e.refutes check_f66a9407ccef_40.conduct = .no) ∧
    (review check_f66a9407ccef_40 e = absent check_f66a9407ccef_40.mode ↔ eligible check_f66a9407ccef_40 e ∧
      e.confirms check_f66a9407ccef_40.conduct = .no ∧ e.refutes check_f66a9407ccef_40.conduct = .yes) ∧
    (review check_f66a9407ccef_40 e = .conflict ↔ eligible check_f66a9407ccef_40 e ∧
      e.confirms check_f66a9407ccef_40.conduct = .yes ∧ e.refutes check_f66a9407ccef_40.conduct = .yes) :=
  outcomes check_f66a9407ccef_40 e
example : tests check_f66a9407ccef_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第四十六条（节选）　市、尉氏县、祥符区人民政府及其有关部门应当根据贾鲁河流域文化遗产特色和优势，制定文化旅游方案，积极发展文化旅游业。
应为事项正反记录核对
-/
def check_f66a9407ccef_46 : Rule :=
  ⟨"市、尉氏县、祥符区人民政府及其有关部门", .duty, "根据贾鲁河流域文化遗产特色和优势，制定文化旅游方案，积极发展文化旅游业"⟩
theorem rule_f66a9407ccef_46 (e : Evidence) :
    (review check_f66a9407ccef_46 e = present check_f66a9407ccef_46.mode ↔ eligible check_f66a9407ccef_46 e ∧
      e.confirms check_f66a9407ccef_46.conduct = .yes ∧ e.refutes check_f66a9407ccef_46.conduct = .no) ∧
    (review check_f66a9407ccef_46 e = absent check_f66a9407ccef_46.mode ↔ eligible check_f66a9407ccef_46 e ∧
      e.confirms check_f66a9407ccef_46.conduct = .no ∧ e.refutes check_f66a9407ccef_46.conduct = .yes) ∧
    (review check_f66a9407ccef_46 e = .conflict ↔ eligible check_f66a9407ccef_46 e ∧
      e.confirms check_f66a9407ccef_46.conduct = .yes ∧ e.refutes check_f66a9407ccef_46.conduct = .yes) :=
  outcomes check_f66a9407ccef_46 e
example : tests check_f66a9407ccef_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
