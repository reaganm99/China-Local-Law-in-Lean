import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三十六条（节选）　在南沙就业创业的港澳居民，可以参照当地居民标准缴存住房公积金或者以灵活就业人员身份参加住房公积金制度，与当地居民享受同等提取、贷款政策。
参照依据与可比性记录
-/
def check_c761efce7b55_36 : Rule :=
  ⟨"在南沙就业创业的港澳居民，可以", "当地居民标准", "缴存住房公积金或者以灵活就业人员身份参加住房公积金制度，与当地居民享受同等提取、贷款政策", .reference⟩
theorem rule_c761efce7b55_36 (e : Evidence) :
    documented check_c761efce7b55_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_c761efce7b55_36.matter = .yes ∧
      e.identified check_c761efce7b55_36.basis = .yes ∧ e.fits check_c761efce7b55_36.matter check_c761efce7b55_36.basis = .yes ∧
      condition check_c761efce7b55_36.mode e = true ∧ e.performed check_c761efce7b55_36.basis check_c761efce7b55_36.action = .yes :=
  documented_iff check_c761efce7b55_36 e
example : tests check_c761efce7b55_36 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第五十八条（节选）　市、县、区人民政府按照全省统一的工作规范建立本地区企业投诉和维权服务平台，受理对侵害中小企业合法权益违法行为的投诉、举报。
转引依据与办理记录
-/
def check_319a5831a2b3_58 : Rule :=
  ⟨"市、县、区人民政府", "全省统一的工作规范", "建立本地区企业投诉和维权服务平台，受理对侵害中小企业合法权益违法行为的投诉、举报", .direct⟩
theorem rule_319a5831a2b3_58 (e : Evidence) :
    documented check_319a5831a2b3_58 e = true ↔ e.sameVersion = true ∧ e.inScope check_319a5831a2b3_58.matter = .yes ∧
      e.identified check_319a5831a2b3_58.basis = .yes ∧ e.fits check_319a5831a2b3_58.matter check_319a5831a2b3_58.basis = .yes ∧
      condition check_319a5831a2b3_58.mode e = true ∧ e.performed check_319a5831a2b3_58.basis check_319a5831a2b3_58.action = .yes :=
  documented_iff check_319a5831a2b3_58 e
example : tests check_319a5831a2b3_58 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第二十六条（节选）　违反本条例规定的行为，依照《农业机械安全监督管理条例》等法律、法规的规定予以处理。
转引依据与办理记录
-/
def check_4180d4cc159d_26 : Rule :=
  ⟨"违反本条例规定的行为，", "《农业机械安全监督管理条例》等法律、法规的规定", "予以处理", .direct⟩
theorem rule_4180d4cc159d_26 (e : Evidence) :
    documented check_4180d4cc159d_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_4180d4cc159d_26.matter = .yes ∧
      e.identified check_4180d4cc159d_26.basis = .yes ∧ e.fits check_4180d4cc159d_26.matter check_4180d4cc159d_26.basis = .yes ∧
      condition check_4180d4cc159d_26.mode e = true ∧ e.performed check_4180d4cc159d_26.basis check_4180d4cc159d_26.action = .yes :=
  documented_iff check_4180d4cc159d_26 e
example : tests check_4180d4cc159d_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第二十六条（节选）　所有人、运营管理人或者驾驶、操控人员利用跨境交通运输工具实施违反本条例第十四条规定行为的，有关执法部门可以通报跨境交通运输工具的相关主管部门，由其按照国家和省的有关规定对交通运输工具跨境通行采取相应限制措施。
转引依据与办理记录
-/
def check_88046a98248f_26 : Rule :=
  ⟨"所有人、运营管理人或者驾驶、操控人员利用跨境交通运输工具实施违反本条例第十四条规定行为的，有关执法部门可以通报跨境交通运输工具的相关主管部门，由其", "国家和省的有关规定", "对交通运输工具跨境通行采取相应限制措施", .direct⟩
theorem rule_88046a98248f_26 (e : Evidence) :
    documented check_88046a98248f_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_88046a98248f_26.matter = .yes ∧
      e.identified check_88046a98248f_26.basis = .yes ∧ e.fits check_88046a98248f_26.matter check_88046a98248f_26.basis = .yes ∧
      condition check_88046a98248f_26.mode e = true ∧ e.performed check_88046a98248f_26.basis check_88046a98248f_26.action = .yes :=
  documented_iff check_88046a98248f_26 e
example : tests check_88046a98248f_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第八条（节选）　人大常委会讨论、决定重大事项，应当按照人大常委会议事规则和法定程序，由法定提请机关和人员提请审议。
转引依据与办理记录
-/
def check_5feec32a7dcd_8 : Rule :=
  ⟨"人大常委会讨论、决定重大事项，应当", "人大常委会议事规则和法定程序", "由法定提请机关和人员提请审议", .direct⟩
theorem rule_5feec32a7dcd_8 (e : Evidence) :
    documented check_5feec32a7dcd_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_5feec32a7dcd_8.matter = .yes ∧
      e.identified check_5feec32a7dcd_8.basis = .yes ∧ e.fits check_5feec32a7dcd_8.matter check_5feec32a7dcd_8.basis = .yes ∧
      condition check_5feec32a7dcd_8.mode e = true ∧ e.performed check_5feec32a7dcd_8.basis check_5feec32a7dcd_8.action = .yes :=
  documented_iff check_5feec32a7dcd_8 e
example : tests check_5feec32a7dcd_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第十一条（节选）　台湾同胞投资企业所需的水、电、通讯设施和货物运输，按照本省企业收费标准收费。
转引依据与办理记录
-/
def check_96c1fcec6903_11 : Rule :=
  ⟨"台湾同胞投资企业所需的水、电、通讯设施和货物运输，", "本省企业收费标准", "收费", .direct⟩
theorem rule_96c1fcec6903_11 (e : Evidence) :
    documented check_96c1fcec6903_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_96c1fcec6903_11.matter = .yes ∧
      e.identified check_96c1fcec6903_11.basis = .yes ∧ e.fits check_96c1fcec6903_11.matter check_96c1fcec6903_11.basis = .yes ∧
      condition check_96c1fcec6903_11.mode e = true ∧ e.performed check_96c1fcec6903_11.basis check_96c1fcec6903_11.action = .yes :=
  documented_iff check_96c1fcec6903_11 e
example : tests check_96c1fcec6903_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第十二条（节选）　台湾同胞投资企业在本省委托公证机关及会计师事务所、审计师事务所等社会中介服务机构办理有关事务，按照本省企业收费标准收费。
转引依据与办理记录
-/
def check_96c1fcec6903_12 : Rule :=
  ⟨"台湾同胞投资企业在本省委托公证机关及会计师事务所、审计师事务所等社会中介服务机构办理有关事务，", "本省企业收费标准", "收费", .direct⟩
theorem rule_96c1fcec6903_12 (e : Evidence) :
    documented check_96c1fcec6903_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_96c1fcec6903_12.matter = .yes ∧
      e.identified check_96c1fcec6903_12.basis = .yes ∧ e.fits check_96c1fcec6903_12.matter check_96c1fcec6903_12.basis = .yes ∧
      condition check_96c1fcec6903_12.mode e = true ∧ e.performed check_96c1fcec6903_12.basis check_96c1fcec6903_12.action = .yes :=
  documented_iff check_96c1fcec6903_12 e
example : tests check_96c1fcec6903_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第三十九条（节选）　民办教育行业组织依照其章程，开展民办学校之间的交流与合作，加强民办教育行业自律制度建设，促进民办学校依法规范办学。
转引依据与办理记录
-/
def check_3af66db4b8d8_39 : Rule :=
  ⟨"民办教育行业组织", "其章程", "开展民办学校之间的交流与合作，加强民办教育行业自律制度建设，促进民办学校依法规范办学", .direct⟩
theorem rule_3af66db4b8d8_39 (e : Evidence) :
    documented check_3af66db4b8d8_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_3af66db4b8d8_39.matter = .yes ∧
      e.identified check_3af66db4b8d8_39.basis = .yes ∧ e.fits check_3af66db4b8d8_39.matter check_3af66db4b8d8_39.basis = .yes ∧
      condition check_3af66db4b8d8_39.mode e = true ∧ e.performed check_3af66db4b8d8_39.basis check_3af66db4b8d8_39.action = .yes :=
  documented_iff check_3af66db4b8d8_39 e
example : tests check_3af66db4b8d8_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第六十五条（节选）　用人单位为职工办理工伤保险参保手续次日起，在规定的缴费周期内缴纳工伤保险费的，该参保职工发生工伤，由工伤保险基金按照本条例规定的工伤保险待遇项目和标准支付费用。
转引依据与办理记录
-/
def check_bc79c915c2e6_65 : Rule :=
  ⟨"用人单位为职工办理工伤保险参保手续次日起，在规定的缴费周期内缴纳工伤保险费的，该参保职工发生工伤，由工伤保险基金", "本条例规定的工伤保险待遇项目和标准", "支付费用", .direct⟩
theorem rule_bc79c915c2e6_65 (e : Evidence) :
    documented check_bc79c915c2e6_65 e = true ↔ e.sameVersion = true ∧ e.inScope check_bc79c915c2e6_65.matter = .yes ∧
      e.identified check_bc79c915c2e6_65.basis = .yes ∧ e.fits check_bc79c915c2e6_65.matter check_bc79c915c2e6_65.basis = .yes ∧
      condition check_bc79c915c2e6_65.mode e = true ∧ e.performed check_bc79c915c2e6_65.basis check_bc79c915c2e6_65.action = .yes :=
  documented_iff check_bc79c915c2e6_65 e
example : tests check_bc79c915c2e6_65 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第二十九条（节选）　施工图审查单位违反本条例规定的行为，依照相关法律、法规、规章的规定予以处理。
转引依据与办理记录
-/
def check_7dc95508f848_29 : Rule :=
  ⟨"施工图审查单位违反本条例规定的行为，", "相关法律、法规、规章的规定", "予以处理", .direct⟩
theorem rule_7dc95508f848_29 (e : Evidence) :
    documented check_7dc95508f848_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_7dc95508f848_29.matter = .yes ∧
      e.identified check_7dc95508f848_29.basis = .yes ∧ e.fits check_7dc95508f848_29.matter check_7dc95508f848_29.basis = .yes ∧
      condition check_7dc95508f848_29.mode e = true ∧ e.performed check_7dc95508f848_29.basis check_7dc95508f848_29.action = .yes :=
  documented_iff check_7dc95508f848_29 e
example : tests check_7dc95508f848_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第三十一条（节选）　对前款规定不予受理的情形，以及涉及水库移民等林权争议且国家和省已明确规定受理部门的，调处机构应当书面告知申请人按照相关法律法规、国家和省的有关规定向有权机关提出申请。
转引依据与办理记录
-/
def check_49b213a3db02_31 : Rule :=
  ⟨"对前款规定不予受理的情形，以及涉及水库移民等林权争议且国家和省已明确规定受理部门的，调处机构应当书面告知申请人", "相关法律法规、国家和省的有关规定", "向有权机关提出申请", .direct⟩
theorem rule_49b213a3db02_31 (e : Evidence) :
    documented check_49b213a3db02_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_49b213a3db02_31.matter = .yes ∧
      e.identified check_49b213a3db02_31.basis = .yes ∧ e.fits check_49b213a3db02_31.matter check_49b213a3db02_31.basis = .yes ∧
      condition check_49b213a3db02_31.mode e = true ∧ e.performed check_49b213a3db02_31.basis check_49b213a3db02_31.action = .yes :=
  documented_iff check_49b213a3db02_31 e
example : tests check_49b213a3db02_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第三十三条（节选）　本省行政区域以外的社会力量参与本省救灾活动，依照本条例执行。
转引依据与办理记录
-/
def check_2602c837660d_33 : Rule :=
  ⟨"本省行政区域以外的社会力量参与本省救灾活动，", "本条例", "执行", .direct⟩
theorem rule_2602c837660d_33 (e : Evidence) :
    documented check_2602c837660d_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_2602c837660d_33.matter = .yes ∧
      e.identified check_2602c837660d_33.basis = .yes ∧ e.fits check_2602c837660d_33.matter check_2602c837660d_33.basis = .yes ∧
      condition check_2602c837660d_33.mode e = true ∧ e.performed check_2602c837660d_33.basis check_2602c837660d_33.action = .yes :=
  documented_iff check_2602c837660d_33 e
example : tests check_2602c837660d_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第四条（节选）　股份合作企业股东按照本条例的规定享有资产受益、重大决策和选择管理者等权利，以其所持股份对企业承担责任。
转引依据与办理记录
-/
def check_6cddcc966663_4 : Rule :=
  ⟨"股份合作企业股东", "本条例的规定", "享有资产受益、重大决策和选择管理者等权利，以其所持股份对企业承担责任", .direct⟩
theorem rule_6cddcc966663_4 (e : Evidence) :
    documented check_6cddcc966663_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_6cddcc966663_4.matter = .yes ∧
      e.identified check_6cddcc966663_4.basis = .yes ∧ e.fits check_6cddcc966663_4.matter check_6cddcc966663_4.basis = .yes ∧
      condition check_6cddcc966663_4.mode e = true ∧ e.performed check_6cddcc966663_4.basis check_6cddcc966663_4.action = .yes :=
  documented_iff check_6cddcc966663_4 e
example : tests check_6cddcc966663_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第十三条（节选）　对重大行政执法决定法制审核制度落实情况的监督，包括行政执法主体作出重大行政执法决定前，经其负责法制工作的机构对行政执法的法定权限、法律依据、法定程序进行合法性审核的情况。
转引依据与办理记录
-/
def check_c63a87e21e80_13 : Rule :=
  ⟨"对重大行政执法决定法制审核制度落实情况的监督，包括行政执法主体作出重大行政执法决定前，经其负责法制工作的机构对行政执法的法定权限、法律", "、法定程序", "进行合法性审核的情况", .direct⟩
theorem rule_c63a87e21e80_13 (e : Evidence) :
    documented check_c63a87e21e80_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_c63a87e21e80_13.matter = .yes ∧
      e.identified check_c63a87e21e80_13.basis = .yes ∧ e.fits check_c63a87e21e80_13.matter check_c63a87e21e80_13.basis = .yes ∧
      condition check_c63a87e21e80_13.mode e = true ∧ e.performed check_c63a87e21e80_13.basis check_c63a87e21e80_13.action = .yes :=
  documented_iff check_c63a87e21e80_13 e
example : tests check_c63a87e21e80_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第十二条（节选）　第二级以上计算机信息系统建设完成后，运营、使用单位或者其主管部门应当选择符合国家规定的安全等级测评机构，依据国家规定的技术标准，对计算机信息系统安全等级状况开展等级测评，测评合格后方可投入使用。
转引依据与办理记录
-/
def check_ff0f08617738_12 : Rule :=
  ⟨"第二级以上计算机信息系统建设完成后，运营、使用单位或者其主管部门应当选择符合国家规定的安全等级测评机构，", "国家规定的技术标准", "对计算机信息系统安全等级状况开展等级测评，测评合格后方可投入使用", .direct⟩
theorem rule_ff0f08617738_12 (e : Evidence) :
    documented check_ff0f08617738_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_ff0f08617738_12.matter = .yes ∧
      e.identified check_ff0f08617738_12.basis = .yes ∧ e.fits check_ff0f08617738_12.matter check_ff0f08617738_12.basis = .yes ∧
      condition check_ff0f08617738_12.mode e = true ∧ e.performed check_ff0f08617738_12.basis check_ff0f08617738_12.action = .yes :=
  documented_iff check_ff0f08617738_12 e
example : tests check_ff0f08617738_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
