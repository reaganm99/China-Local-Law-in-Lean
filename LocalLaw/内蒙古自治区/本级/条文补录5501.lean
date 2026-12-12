import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第二十条（节选）　旗县级以上人民政府绿化委员会办公室可以依法接受专项用于义务植树和造林绿化的社会捐赠资金和物资。
依法许可事项核对
-/
def check_8070c128766c_20 : Rule := ⟨"", "旗县级以上人民政府绿化委员会办公室", .permission, "接受专项用于义务植树和造林绿化的社会捐赠资金和物资"⟩
theorem rule_8070c128766c_20 (e : Evidence) :
    review check_8070c128766c_20 e = .confirmed ↔ verified check_8070c128766c_20 e :=
  verified_iff check_8070c128766c_20 e
example : tests check_8070c128766c_20 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f0fa0bc753f
原文节选
第六条（节选）　代表所在单位应当依法为代表建议、批评和意见工作提供保障。
依法履行事项核对
-/
def check_9fc243516b90_6 : Rule := ⟨"", "代表所在单位", .duty, "为代表建议、批评和意见工作提供保障"⟩
theorem rule_9fc243516b90_6 (e : Evidence) :
    review check_9fc243516b90_6 e = .confirmed ↔ verified check_9fc243516b90_6 e :=
  verified_iff check_9fc243516b90_6 e
example : tests check_9fc243516b90_6 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第十条（节选）　实行计件工资制的，工资支付周期由双方依法约定。
依法办理主体核对
-/
def check_fc13c1e6f29c_10 : Rule := ⟨"实行计件工资制的，工资支付周期", "双方", .assigned, "约定"⟩
theorem rule_fc13c1e6f29c_10 (e : Evidence) :
    review check_fc13c1e6f29c_10 e = .confirmed ↔ verified check_fc13c1e6f29c_10 e :=
  verified_iff check_fc13c1e6f29c_10 e
example : tests check_fc13c1e6f29c_10 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第三十九条（节选）　旗县级以上人民政府及其有关部门应当依法为地方金融组织开展相关抵（质）押融资业务提供服务，及时为其办理抵（质）押登记；
依法履行事项核对
-/
def check_a9879d8c88d0_39 : Rule := ⟨"", "旗县级以上人民政府及其有关部门", .duty, "为地方金融组织开展相关抵（质）押融资业务提供服务，及时为其办理抵（质）押登记"⟩
theorem rule_a9879d8c88d0_39 (e : Evidence) :
    review check_a9879d8c88d0_39 e = .confirmed ↔ verified check_a9879d8c88d0_39 e :=
  verified_iff check_a9879d8c88d0_39 e
example : tests check_a9879d8c88d0_39 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第三十九条（节选）　承包方、土地经营权人违法将承包地用于非农建设的，由旗县级以上人民政府有关主管部门依法予以处罚。
依法办理主体核对
-/
def check_b4e427d19eb2_39 : Rule := ⟨"承包方、土地经营权人违法将承包地用于非农建设的，", "旗县级以上人民政府有关主管部门", .assigned, "予以处罚"⟩
theorem rule_b4e427d19eb2_39 (e : Evidence) :
    review check_b4e427d19eb2_39 e = .confirmed ↔ verified check_b4e427d19eb2_39 e :=
  verified_iff check_b4e427d19eb2_39 e
example : tests check_b4e427d19eb2_39 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第二十五条（节选）　逾期不改正的，由有关部门依法处理。
依法办理主体核对
-/
def check_8b478eeaee30_25 : Rule := ⟨"逾期不改正的，", "有关部门", .assigned, "处理"⟩
theorem rule_8b478eeaee30_25 (e : Evidence) :
    review check_8b478eeaee30_25 e = .confirmed ↔ verified check_8b478eeaee30_25 e :=
  verified_iff check_8b478eeaee30_25 e
example : tests check_8b478eeaee30_25 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第四十一条（节选）　黄河流域范围内的旗县级以上人民政府应当依法对所有沿黄固定排污源进行排污许可或者排污登记，建立覆盖所有排污口的监测体系。
依法履行事项核对
-/
def check_32c322bcd58d_41 : Rule := ⟨"", "黄河流域范围内的旗县级以上人民政府", .duty, "对所有沿黄固定排污源进行排污许可或者排污登记，建立覆盖所有排污口的监测体系"⟩
theorem rule_32c322bcd58d_41 (e : Evidence) :
    review check_32c322bcd58d_41 e = .confirmed ↔ verified check_32c322bcd58d_41 e :=
  verified_iff check_32c322bcd58d_41 e
example : tests check_32c322bcd58d_41 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892076548a6
原文节选
第四十七条（节选）　旅行社、旅游住宿企业、旅游交通企业应当依法投保相应责任险。
依法履行事项核对
-/
def check_0a3696357db0_47 : Rule := ⟨"", "旅行社、旅游住宿企业、旅游交通企业", .duty, "投保相应责任险"⟩
theorem rule_0a3696357db0_47 (e : Evidence) :
    review check_0a3696357db0_47 e = .confirmed ↔ verified check_0a3696357db0_47 e :=
  verified_iff check_0a3696357db0_47 e
example : tests check_0a3696357db0_47 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第十一条（节选）　未成年人的父母或者其他监护人应当依法履行监护职责，保护未成年人合法权益。
依法履行事项核对
-/
def check_061993441a02_11 : Rule := ⟨"", "未成年人的父母或者其他监护人", .duty, "履行监护职责，保护未成年人合法权益"⟩
theorem rule_061993441a02_11 (e : Evidence) :
    review check_061993441a02_11 e = .confirmed ↔ verified check_061993441a02_11 e :=
  verified_iff check_061993441a02_11 e
example : tests check_061993441a02_11 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f22bfe3fc0edb
原文节选
第二十一条（节选）　自治区鼓励社会组织和个人对科普事业捐赠款物或者投资建设科普场所、设施，各级人民政府应当依法减免其相关费用。
依法履行事项核对
-/
def check_f6e0eb5eba3b_21 : Rule := ⟨"自治区鼓励社会组织和个人对科普事业捐赠款物或者投资建设科普场所、设施，", "各级人民政府", .duty, "减免其相关费用"⟩
theorem rule_f6e0eb5eba3b_21 (e : Evidence) :
    review check_f6e0eb5eba3b_21 e = .confirmed ↔ verified check_f6e0eb5eba3b_21 e :=
  verified_iff check_f6e0eb5eba3b_21 e
example : tests check_f6e0eb5eba3b_21 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
原文节选
第十二条（节选）　赡养人应当依法履行对老年人经济上供养、生活上照料和精神上慰藉的义务。
依法履行事项核对
-/
def check_bbafc62abd6b_12 : Rule := ⟨"", "赡养人", .duty, "履行对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_bbafc62abd6b_12 (e : Evidence) :
    review check_bbafc62abd6b_12 e = .confirmed ↔ verified check_bbafc62abd6b_12 e :=
  verified_iff check_bbafc62abd6b_12 e
example : tests check_bbafc62abd6b_12 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第五十二条（节选）　因保护生态的特殊要求，沙化土地治理后被批准划为自然保护区或者沙化土地封禁保护区的，批准机关应当依法给予治理者合理的经济补偿。
依法履行事项核对
-/
def check_25760ed43daa_52 : Rule := ⟨"因保护生态的特殊要求，沙化土地治理后被批准划为自然保护区或者沙化土地封禁保护区的，", "批准机关", .duty, "给予治理者合理的经济补偿"⟩
theorem rule_25760ed43daa_52 (e : Evidence) :
    review check_25760ed43daa_52 e = .confirmed ↔ verified check_25760ed43daa_52 e :=
  verified_iff check_25760ed43daa_52 e
example : tests check_25760ed43daa_52 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
