import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第十七条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_337714c0de42_17 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_337714c0de42_17 (e : Evidence) :
    review check_337714c0de42_17 e = .unmet ↔ deficient check_337714c0de42_17 e :=
  gap_iff check_337714c0de42_17 e
example : tests check_337714c0de42_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第三十三条（节选）　人力资源服务机构接受用人单位委托招聘人员，双方应当签订协议。
签署事项核对
-/
def check_e3d8dc5376ba_33 : Rule := ⟨"人力资源服务机构接受用人单位委托招聘人员，双方", .sign, none, "签订", "协议", []⟩
theorem rule_e3d8dc5376ba_33 (e : Evidence) :
    review check_e3d8dc5376ba_33 e = .unmet ↔ deficient check_e3d8dc5376ba_33 e :=
  gap_iff check_e3d8dc5376ba_33 e
example : tests check_e3d8dc5376ba_33 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二十九条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_896b435b3e96_29 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_896b435b3e96_29 (e : Evidence) :
    review check_896b435b3e96_29 e = .unmet ↔ deficient check_896b435b3e96_29 e :=
  gap_iff check_896b435b3e96_29 e
example : tests check_896b435b3e96_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第七条（节选）　自治条例、单行条例的说明应当包括制定该自治条例、单行条例的必要性、可行性、立法依据、主要内容以及需要特别说明的问题。
明确事项核对
-/
def check_43fe1e81f13c_7 : Rule := ⟨"自治条例、单行条例的说明", .specify, none, "包括", "制定该自治条例、单行条例的必要性、可行性、立法依据、主要内容以及需要特别说明的问题", []⟩
theorem rule_43fe1e81f13c_7 (e : Evidence) :
    review check_43fe1e81f13c_7 e = .unmet ↔ deficient check_43fe1e81f13c_7 e :=
  gap_iff check_43fe1e81f13c_7 e
example : tests check_43fe1e81f13c_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第三十六条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_f38deb8c9401_36 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_f38deb8c9401_36 (e : Evidence) :
    review check_f38deb8c9401_36 e = .unmet ↔ deficient check_f38deb8c9401_36 e :=
  gap_iff check_f38deb8c9401_36 e
example : tests check_f38deb8c9401_36 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二十六条（节选）　提出的地方性法规案，应当附有地方性法规草案及说明；
附件内容核对
-/
def check_d63fdf5fb53d_26 : Rule := ⟨"提出的地方性法规案，", .attach, none, "附有", "地方性法规草案及说明", []⟩
theorem rule_d63fdf5fb53d_26 (e : Evidence) :
    review check_d63fdf5fb53d_26 e = .unmet ↔ deficient check_d63fdf5fb53d_26 e :=
  gap_iff check_d63fdf5fb53d_26 e
example : tests check_d63fdf5fb53d_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五十七条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_d63fdf5fb53d_57 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_d63fdf5fb53d_57 (e : Evidence) :
    review check_d63fdf5fb53d_57 e = .unmet ↔ deficient check_d63fdf5fb53d_57 e :=
  gap_iff check_d63fdf5fb53d_57 e
example : tests check_d63fdf5fb53d_57 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第二十三条（节选）　保健用品使用说明书应当注明产品名称、产品配方、保健功能、适宜人群、不适宜人群、规格、使用方法、注意事项、贮存方法、执行标准、批准文号、生产企业、生产企业地址、电话号码、邮政编码、生产日期、有效期。
明示记载内容核对
-/
def check_ab354f853351_23 : Rule := ⟨"保健用品使用说明书", .record, none, "注明", "产品名称、产品配方、保健功能、适宜人群、不适宜人群、规格、使用方法、注意事项、贮存方法、执行标准、批准文号、生产企业、生产企业地址、电话号码、邮政编码、生产日期、有效期", []⟩
theorem rule_ab354f853351_23 (e : Evidence) :
    review check_ab354f853351_23 e = .unmet ↔ deficient check_ab354f853351_23 e :=
  gap_iff check_ab354f853351_23 e
example : tests check_ab354f853351_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第二十三条（节选）　居家社区养老服务应当提供政府发布的基本养老服务清单内的服务项目，
文书及材料核对
-/
def check_7b8e5a0b6768_23 : Rule := ⟨"居家社区养老服务", .submit, none, "提供", "政府发布的基本养老服务清单内的服务项目", []⟩
theorem rule_7b8e5a0b6768_23 (e : Evidence) :
    review check_7b8e5a0b6768_23 e = .unmet ↔ deficient check_7b8e5a0b6768_23 e :=
  gap_iff check_7b8e5a0b6768_23 e
example : tests check_7b8e5a0b6768_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第三十九条（节选）　销售的种子应当附有标签和使用说明，
附件内容核对
-/
def check_77ac511e913e_39 : Rule := ⟨"销售的种子", .attach, none, "附有", "标签和使用说明", []⟩
theorem rule_77ac511e913e_39 (e : Evidence) :
    review check_77ac511e913e_39 e = .unmet ↔ deficient check_77ac511e913e_39 e :=
  gap_iff check_77ac511e913e_39 e
example : tests check_77ac511e913e_39 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第三十条（节选）　供水用水双方应当签订供水用水合同，
签署事项核对
-/
def check_14a4fb4679e8_30 : Rule := ⟨"供水用水双方", .sign, none, "签订", "供水用水合同", []⟩
theorem rule_14a4fb4679e8_30 (e : Evidence) :
    review check_14a4fb4679e8_30 e = .unmet ↔ deficient check_14a4fb4679e8_30 e :=
  gap_iff check_14a4fb4679e8_30 e
example : tests check_14a4fb4679e8_30 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第三条（节选）　凡承包集体经济组织的生产资料以及依法确定由集体经济组织长期使用的国有自然资源，进行生产经营活动的单位和个人，必须签订承包合同。
签署事项核对
-/
def check_4d9ebb1a4ac5_3 : Rule := ⟨"凡承包集体经济组织的生产资料以及依法确定由集体经济组织长期使用的国有自然资源，进行生产经营活动的单位和个人，", .sign, none, "签订", "承包合同", []⟩
theorem rule_4d9ebb1a4ac5_3 (e : Evidence) :
    review check_4d9ebb1a4ac5_3 e = .unmet ↔ deficient check_4d9ebb1a4ac5_3 e :=
  gap_iff check_4d9ebb1a4ac5_3 e
example : tests check_4d9ebb1a4ac5_3 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第十七条（节选）　集体经济组织直接经营集体资产的，必须明确经营责任，
明确事项核对
-/
def check_4837add5bd72_17 : Rule := ⟨"集体经济组织直接经营集体资产的，", .specify, none, "明确", "经营责任", []⟩
theorem rule_4837add5bd72_17 (e : Evidence) :
    review check_4837add5bd72_17 e = .unmet ↔ deficient check_4837add5bd72_17 e :=
  gap_iff check_4837add5bd72_17 e
example : tests check_4837add5bd72_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第十一条（节选）　建立劳动关系应当以书面形式订立劳动合同。
签署事项核对
-/
def check_3d8c3a79e706_11 : Rule := ⟨"建立劳动关系", .sign, some "以书面形式", "订立", "劳动合同", []⟩
theorem rule_3d8c3a79e706_11 (e : Evidence) :
    review check_3d8c3a79e706_11 e = .unmet ↔ deficient check_3d8c3a79e706_11 e :=
  gap_iff check_3d8c3a79e706_11 e
example : tests check_3d8c3a79e706_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第二十四条（节选）　委托运营应当签订协议，
签署事项核对
-/
def check_c585ace03d55_24 : Rule := ⟨"委托运营", .sign, none, "签订", "协议", []⟩
theorem rule_c585ace03d55_24 (e : Evidence) :
    review check_c585ace03d55_24 e = .unmet ↔ deficient check_c585ace03d55_24 e :=
  gap_iff check_c585ace03d55_24 e
example : tests check_c585ace03d55_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第五十条（节选）　报请批准地方性法规，报请机关应当提交报请批准的书面报告、地方性法规文本及其合法性说明，
文书及材料核对
-/
def check_cd18224d19e5_50 : Rule := ⟨"报请批准地方性法规，报请机关", .submit, none, "提交", "报请批准的书面报告、地方性法规文本及其合法性说明", []⟩
theorem rule_cd18224d19e5_50 (e : Evidence) :
    review check_cd18224d19e5_50 e = .unmet ↔ deficient check_cd18224d19e5_50 e :=
  gap_iff check_cd18224d19e5_50 e
example : tests check_cd18224d19e5_50 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第三十二条（节选）　属于有条件共享的公共数据，数据提供者应当明确公共数据的共享条件、共享范围和使用用途。
明确事项核对
-/
def check_d64efb7df639_32 : Rule := ⟨"属于有条件共享的公共数据，数据提供者", .specify, none, "明确", "公共数据的共享条件、共享范围和使用用途", []⟩
theorem rule_d64efb7df639_32 (e : Evidence) :
    review check_d64efb7df639_32 e = .unmet ↔ deficient check_d64efb7df639_32 e :=
  gap_iff check_d64efb7df639_32 e
example : tests check_d64efb7df639_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第六十七条（节选）　数据交易场所应当提供数据产品开发、发布、承销和数据资产的合规化、标准化服务，
文书及材料核对
-/
def check_d64efb7df639_67 : Rule := ⟨"数据交易场所", .submit, none, "提供", "数据产品开发、发布、承销和数据资产的合规化、标准化服务", []⟩
theorem rule_d64efb7df639_67 (e : Evidence) :
    review check_d64efb7df639_67 e = .unmet ↔ deficient check_d64efb7df639_67 e :=
  gap_iff check_d64efb7df639_67 e
example : tests check_d64efb7df639_67 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第三十九条（节选）　儿童的监护人办理儿童入园手续，应当出具儿童有效体检健康证明材料。
文书及材料核对
-/
def check_fa9cb7ce2361_39 : Rule := ⟨"儿童的监护人办理儿童入园手续，", .submit, none, "出具", "儿童有效体检健康证明材料", []⟩
theorem rule_fa9cb7ce2361_39 (e : Evidence) :
    review check_fa9cb7ce2361_39 e = .unmet ↔ deficient check_fa9cb7ce2361_39 e :=
  gap_iff check_fa9cb7ce2361_39 e
example : tests check_fa9cb7ce2361_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第三十八条（节选）　执法检查结束后，执法检查组应当提出执法检查报告，
文书及材料核对
-/
def check_8c311be551e7_38 : Rule := ⟨"执法检查结束后，执法检查组", .submit, none, "提出", "执法检查报告", []⟩
theorem rule_8c311be551e7_38 (e : Evidence) :
    review check_8c311be551e7_38 e = .unmet ↔ deficient check_8c311be551e7_38 e :=
  gap_iff check_8c311be551e7_38 e
example : tests check_8c311be551e7_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第五十四条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_8c311be551e7_54 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_8c311be551e7_54 (e : Evidence) :
    review check_8c311be551e7_54 e = .unmet ↔ deficient check_8c311be551e7_54 e :=
  gap_iff check_8c311be551e7_54 e
example : tests check_8c311be551e7_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第二十六条（节选）　建设项目水资源论证报告书应当包括取水水源、用水合理性以及对生态与环境的影响等内容。
明确事项核对
-/
def check_417957edae3a_26 : Rule := ⟨"建设项目水资源论证报告书", .specify, none, "包括", "取水水源、用水合理性以及对生态与环境的影响等内容", []⟩
theorem rule_417957edae3a_26 (e : Evidence) :
    review check_417957edae3a_26 e = .unmet ↔ deficient check_417957edae3a_26 e :=
  gap_iff check_417957edae3a_26 e
example : tests check_417957edae3a_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第三十六条（节选）　因抢救人员需移动现场物品时，必须作出标记，
文书及材料核对
-/
def check_6661b50fcd3a_36 : Rule := ⟨"因抢救人员需移动现场物品时，", .submit, none, "作出", "标记", []⟩
theorem rule_6661b50fcd3a_36 (e : Evidence) :
    review check_6661b50fcd3a_36 e = .unmet ↔ deficient check_6661b50fcd3a_36 e :=
  gap_iff check_6661b50fcd3a_36 e
example : tests check_6661b50fcd3a_36 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第三十八条（节选）　使用船舶采砂的，应当提供船舶证书，
文书及材料核对
-/
def check_01dab53e3469_38 : Rule := ⟨"使用船舶采砂的，", .submit, none, "提供", "船舶证书", []⟩
theorem rule_01dab53e3469_38 (e : Evidence) :
    review check_01dab53e3469_38 e = .unmet ↔ deficient check_01dab53e3469_38 e :=
  gap_iff check_01dab53e3469_38 e
example : tests check_01dab53e3469_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第二十三条（节选）　经营者应当标明其真实名称和标记。
明示记载内容核对
-/
def check_e9cd50e8c94a_23 : Rule := ⟨"经营者", .record, none, "标明", "其真实名称和标记", []⟩
theorem rule_e9cd50e8c94a_23 (e : Evidence) :
    review check_e9cd50e8c94a_23 e = .unmet ↔ deficient check_e9cd50e8c94a_23 e :=
  gap_iff check_e9cd50e8c94a_23 e
example : tests check_e9cd50e8c94a_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第十六条（节选）　住宅小区的规划设计中，应当明确物业服务用房的具体位置和面积。
明确事项核对
-/
def check_98bb4f2a7df6_16 : Rule := ⟨"住宅小区的规划设计中，", .specify, none, "明确", "物业服务用房的具体位置和面积", []⟩
theorem rule_98bb4f2a7df6_16 (e : Evidence) :
    review check_98bb4f2a7df6_16 e = .unmet ↔ deficient check_98bb4f2a7df6_16 e :=
  gap_iff check_98bb4f2a7df6_16 e
example : tests check_98bb4f2a7df6_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第二十三条（节选）　经过肉品品质检验合格的畜禽产品，畜禽屠宰厂应当出具肉品品质检验合格证明。
文书及材料核对
-/
def check_4345d502c9a6_23 : Rule := ⟨"经过肉品品质检验合格的畜禽产品，畜禽屠宰厂", .submit, none, "出具", "肉品品质检验合格证明", []⟩
theorem rule_4345d502c9a6_23 (e : Evidence) :
    review check_4345d502c9a6_23 e = .unmet ↔ deficient check_4345d502c9a6_23 e :=
  gap_iff check_4345d502c9a6_23 e
example : tests check_4345d502c9a6_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第十五条（节选）　保护标识应当包含名称、保护级别、史实介绍、设置机关、设置日期等内容。
明确事项核对
-/
def check_72d025b3457e_15 : Rule := ⟨"保护标识", .specify, none, "包含", "名称、保护级别、史实介绍、设置机关、设置日期等内容", []⟩
theorem rule_72d025b3457e_15 (e : Evidence) :
    review check_72d025b3457e_15 e = .unmet ↔ deficient check_72d025b3457e_15 e :=
  gap_iff check_72d025b3457e_15 e
example : tests check_72d025b3457e_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第十条（节选）　草原保护、建设、利用规划应当明确草原保护、建设、利用的目标和管理措施，
明确事项核对
-/
def check_85509be71e2d_10 : Rule := ⟨"草原保护、建设、利用规划", .specify, none, "明确", "草原保护、建设、利用的目标和管理措施", []⟩
theorem rule_85509be71e2d_10 (e : Evidence) :
    review check_85509be71e2d_10 e = .unmet ↔ deficient check_85509be71e2d_10 e :=
  gap_iff check_85509be71e2d_10 e
example : tests check_85509be71e2d_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第二十八条（节选）　预算调整方案应当说明调整预算的原因、数额、资金来源、资金用途、政策依据和绩效目标。
说明与告知内容核对
-/
def check_18f635aab24a_28 : Rule := ⟨"预算调整方案", .explain, none, "说明", "调整预算的原因、数额、资金来源、资金用途、政策依据和绩效目标", []⟩
theorem rule_18f635aab24a_28 (e : Evidence) :
    review check_18f635aab24a_28 e = .unmet ↔ deficient check_18f635aab24a_28 e :=
  gap_iff check_18f635aab24a_28 e
example : tests check_18f635aab24a_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
