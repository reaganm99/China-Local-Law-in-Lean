import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第十二条（节选）　鼓励企业增加研究开发专利的投入，其专利研究开发费用按照国家有关规定计入成本费用，享受相应税收优惠政策。
单类引用要求核对
-/
def check_a0df11f840b3_12 : Rule :=
  ⟨"鼓励企业增加研究开发专利的投入，其专利研究开发费用", "按照国家有关规定", .national, none, "计入成本费用，享受相应税收优惠政策"⟩
theorem rule_a0df11f840b3_12 (e : Evidence) :
    review check_a0df11f840b3_12 e = .conforms ↔ aligned check_a0df11f840b3_12 e :=
  aligned_iff check_a0df11f840b3_12 e
example : tests check_a0df11f840b3_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第二十一条（节选）　单位和个人提供技术转让、技术开发和与之相关的技术咨询、技术服务取得的收入，按照国家有关规定免征增值税。
单类引用要求核对
-/
def check_a0df11f840b3_21 : Rule :=
  ⟨"单位和个人提供技术转让、技术开发和与之相关的技术咨询、技术服务取得的收入，", "按照国家有关规定", .national, none, "免征增值税"⟩
theorem rule_a0df11f840b3_21 (e : Evidence) :
    review check_a0df11f840b3_21 e = .conforms ↔ aligned check_a0df11f840b3_21 e :=
  aligned_iff check_a0df11f840b3_21 e
example : tests check_a0df11f840b3_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第八条（节选）　对在候鸟保护和科学研究方面成绩显著的组织和个人，由县级以上人民政府或者其林业主管部门按照国家和本省有关规定给予表彰或者奖励。
两类引用要求核对
-/
def check_8654a3aeaf9c_8 : Rule :=
  ⟨"对在候鸟保护和科学研究方面成绩显著的组织和个人，由县级以上人民政府或者其林业主管部门", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰或者奖励"⟩
theorem rule_8654a3aeaf9c_8 (e : Evidence) :
    review check_8654a3aeaf9c_8 e = .conforms ↔ aligned check_8654a3aeaf9c_8 e :=
  aligned_iff check_8654a3aeaf9c_8 e
example : tests check_8654a3aeaf9c_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第十九条（节选）　对侵占、毁坏、盗伐、滥伐、擅自砍伐树木，或者哄抢、侵占、盗窃、毁坏绿化设施的单位和个人，依照有关法律、法规规定处罚。
两类引用要求核对
-/
def check_2928b3afe208_19 : Rule :=
  ⟨"对侵占、毁坏、盗伐、滥伐、擅自砍伐树木，或者哄抢、侵占、盗窃、毁坏绿化设施的单位和个人，", "依照有关法律、法规规定", .laws, (some .regulations), "处罚"⟩
theorem rule_2928b3afe208_19 (e : Evidence) :
    review check_2928b3afe208_19 e = .conforms ↔ aligned check_2928b3afe208_19 e :=
  aligned_iff check_2928b3afe208_19 e
example : tests check_2928b3afe208_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第二十四条（节选）　具体办法按照国家有关规定执行。
单类引用要求核对
-/
def check_da1a1e9ed21e_24 : Rule :=
  ⟨"具体办法", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_da1a1e9ed21e_24 (e : Evidence) :
    review check_da1a1e9ed21e_24 e = .conforms ↔ aligned check_da1a1e9ed21e_24 e :=
  aligned_iff check_da1a1e9ed21e_24 e
example : tests check_da1a1e9ed21e_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第二十六条（节选）　农民专业合作社应当依照法律、法规的规定，向乡镇人民政府农村经营管理机构报送统计、财务等报表。
两类引用要求核对
-/
def check_b3e0c991adfe_26 : Rule :=
  ⟨"农民专业合作社应当", "依照法律、法规的规定", .laws, (some .regulations), "向乡镇人民政府农村经营管理机构报送统计、财务等报表"⟩
theorem rule_b3e0c991adfe_26 (e : Evidence) :
    review check_b3e0c991adfe_26 e = .conforms ↔ aligned check_b3e0c991adfe_26 e :=
  aligned_iff check_b3e0c991adfe_26 e
example : tests check_b3e0c991adfe_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第四十条（节选）　农民专业合作社从事种植养殖和农产品初级加工环节的用电，按照国家和本省的有关规定享受涉农电价优惠。
两类引用要求核对
-/
def check_b3e0c991adfe_40 : Rule :=
  ⟨"农民专业合作社从事种植养殖和农产品初级加工环节的用电，", "按照国家和本省的有关规定", .national, (some .provincial), "享受涉农电价优惠"⟩
theorem rule_b3e0c991adfe_40 (e : Evidence) :
    review check_b3e0c991adfe_40 e = .conforms ↔ aligned check_b3e0c991adfe_40 e :=
  aligned_iff check_b3e0c991adfe_40 e
example : tests check_b3e0c991adfe_40 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第三十一条（节选）　出版物发行单位和个人申请通过互联网从事出版物发行业务的，按照国家规定办理。
单类引用要求核对
-/
def check_246ea1019564_31 : Rule :=
  ⟨"出版物发行单位和个人申请通过互联网从事出版物发行业务的，", "按照国家规定", .national, none, "办理"⟩
theorem rule_246ea1019564_31 (e : Evidence) :
    review check_246ea1019564_31 e = .conforms ↔ aligned check_246ea1019564_31 e :=
  aligned_iff check_246ea1019564_31 e
example : tests check_246ea1019564_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第三十七条（节选）　对涉嫌间谍行为的人员，省国家安全机关可以通知移民管理机构不准其出境，移民管理机构应当按照国家有关规定执行，并将执行情况报送省国家安全机关。
单类引用要求核对
-/
def check_a2d805f53855_37 : Rule :=
  ⟨"对涉嫌间谍行为的人员，省国家安全机关可以通知移民管理机构不准其出境，移民管理机构应当", "按照国家有关规定", .national, none, "执行，并将执行情况报送省国家安全机关"⟩
theorem rule_a2d805f53855_37 (e : Evidence) :
    review check_a2d805f53855_37 e = .conforms ↔ aligned check_a2d805f53855_37 e :=
  aligned_iff check_a2d805f53855_37 e
example : tests check_a2d805f53855_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第四十二条（节选）　国家安全机关因依法调查间谍行为需要，向金融机构、特定非金融机构查询或者要求冻结、停止支付单位或者个人涉案财产的，按照国家有关规定依法办理。
单类引用要求核对
-/
def check_a2d805f53855_42 : Rule :=
  ⟨"国家安全机关因依法调查间谍行为需要，向金融机构、特定非金融机构查询或者要求冻结、停止支付单位或者个人涉案财产的，", "按照国家有关规定", .national, none, "依法办理"⟩
theorem rule_a2d805f53855_42 (e : Evidence) :
    review check_a2d805f53855_42 e = .conforms ↔ aligned check_a2d805f53855_42 e :=
  aligned_iff check_a2d805f53855_42 e
example : tests check_a2d805f53855_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第十条（节选）　地质灾害易发区和重点防治区的划分标准按照国家有关规定执行。
单类引用要求核对
-/
def check_7ae6630cecfb_10 : Rule :=
  ⟨"地质灾害易发区和重点防治区的划分标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_7ae6630cecfb_10 (e : Evidence) :
    review check_7ae6630cecfb_10 e = .conforms ↔ aligned check_7ae6630cecfb_10 e :=
  aligned_iff check_7ae6630cecfb_10 e
example : tests check_7ae6630cecfb_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第十二条（节选）　县级以上人民政府及其有关部门对在改善安全生产条件、防止生产安全事故、参加抢险救护等方面取得显著成绩或者安全生产目标考核优秀的单位和个人，按照国家和本省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_3dc590c7f321_12 : Rule :=
  ⟨"县级以上人民政府及其有关部门对在改善安全生产条件、防止生产安全事故、参加抢险救护等方面取得显著成绩或者安全生产目标考核优秀的单位和个人，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_3dc590c7f321_12 (e : Evidence) :
    review check_3dc590c7f321_12 e = .conforms ↔ aligned check_3dc590c7f321_12 e :=
  aligned_iff check_3dc590c7f321_12 e
example : tests check_3dc590c7f321_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第二十八条（节选）　农业技术推广机构、农业科研单位和有关学校，可以按照国家有关规定，举办为农业技术推广服务的经济组织，采取多种形式开展农业技术指导与物资供应相结合的经营服务。
单类引用要求核对
-/
def check_87477599c5d5_28 : Rule :=
  ⟨"农业技术推广机构、农业科研单位和有关学校，可以", "按照国家有关规定", .national, none, "举办为农业技术推广服务的经济组织，采取多种形式开展农业技术指导与物资供应相结合的经营服务"⟩
theorem rule_87477599c5d5_28 (e : Evidence) :
    review check_87477599c5d5_28 e = .conforms ↔ aligned check_87477599c5d5_28 e :=
  aligned_iff check_87477599c5d5_28 e
example : tests check_87477599c5d5_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第二条（节选）　台湾同胞在大陆和台湾地区以外投资设立的公司、企业、其他经济组织作为投资者在本省的投资，可以按照国家有关规定认定为台湾同胞投资。
单类引用要求核对
-/
def check_287fae14f6aa_2 : Rule :=
  ⟨"台湾同胞在大陆和台湾地区以外投资设立的公司、企业、其他经济组织作为投资者在本省的投资，可以", "按照国家有关规定", .national, none, "认定为台湾同胞投资"⟩
theorem rule_287fae14f6aa_2 (e : Evidence) :
    review check_287fae14f6aa_2 e = .conforms ↔ aligned check_287fae14f6aa_2 e :=
  aligned_iff check_287fae14f6aa_2 e
example : tests check_287fae14f6aa_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第八条（节选）　台湾同胞在本省投资的，按照国家和本省有关规定，享受促进民营经济高质量发展相关政策，比照享受外商投资相关支持政策。
两类引用要求核对
-/
def check_287fae14f6aa_8 : Rule :=
  ⟨"台湾同胞在本省投资的，", "按照国家和本省有关规定", .national, (some .provincial), "享受促进民营经济高质量发展相关政策，比照享受外商投资相关支持政策"⟩
theorem rule_287fae14f6aa_8 (e : Evidence) :
    review check_287fae14f6aa_8 e = .conforms ↔ aligned check_287fae14f6aa_8 e :=
  aligned_iff check_287fae14f6aa_8 e
example : tests check_287fae14f6aa_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第十四条（节选）　常务委员会根据法律、法规规定，听取和审议本级人民政府关于环境状况和环境保护目标完成情况等报告。
两类引用要求核对
-/
def check_269aa5382a83_14 : Rule :=
  ⟨"常务委员会", "根据法律、法规规定", .laws, (some .regulations), "听取和审议本级人民政府关于环境状况和环境保护目标完成情况等报告"⟩
theorem rule_269aa5382a83_14 (e : Evidence) :
    review check_269aa5382a83_14 e = .conforms ↔ aligned check_269aa5382a83_14 e :=
  aligned_iff check_269aa5382a83_14 e
example : tests check_269aa5382a83_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第五条（节选）　工会依照法律规定通过职工(代表)大会或者其他形式，组织职工参与本单位的民主决策、民主管理和民主监督，保障职工民主权利的实现。
单类引用要求核对
-/
def check_3d0fd4af6e80_5 : Rule :=
  ⟨"工会", "依照法律规定", .laws, none, "通过职工(代表)大会或者其他形式，组织职工参与本单位的民主决策、民主管理和民主监督，保障职工民主权利的实现"⟩
theorem rule_3d0fd4af6e80_5 (e : Evidence) :
    review check_3d0fd4af6e80_5 e = .conforms ↔ aligned check_3d0fd4af6e80_5 e :=
  aligned_iff check_3d0fd4af6e80_5 e
example : tests check_3d0fd4af6e80_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第十六条（节选）　任何企业、事业单位及个体工商户需在其名称中使用表明归侨、侨眷身份字词的，须经县级以上人民政府侨务行政主管部门出具证明，由工商行政管理部门按照国家规定办理登记注册。
单类引用要求核对
-/
def check_4fac66943432_16 : Rule :=
  ⟨"任何企业、事业单位及个体工商户需在其名称中使用表明归侨、侨眷身份字词的，须经县级以上人民政府侨务行政主管部门出具证明，由工商行政管理部门", "按照国家规定", .national, none, "办理登记注册"⟩
theorem rule_4fac66943432_16 (e : Evidence) :
    review check_4fac66943432_16 e = .conforms ↔ aligned check_4fac66943432_16 e :=
  aligned_iff check_4fac66943432_16 e
example : tests check_4fac66943432_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第二十三条（节选）　归侨、侨眷职工经批准出境探亲的，按照国家有关规定报销境内路费，享受假期工资和福利待遇。
单类引用要求核对
-/
def check_4fac66943432_23 : Rule :=
  ⟨"归侨、侨眷职工经批准出境探亲的，", "按照国家有关规定", .national, none, "报销境内路费，享受假期工资和福利待遇"⟩
theorem rule_4fac66943432_23 (e : Evidence) :
    review check_4fac66943432_23 e = .conforms ↔ aligned check_4fac66943432_23 e :=
  aligned_iff check_4fac66943432_23 e
example : tests check_4fac66943432_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第四十三条（节选）　设区的市、县级人民政府可以根据国家和省有关规定，对慈善事业做出突出贡献、社会影响较大的自然人、法人或者其他组织给予表彰。
两类引用要求核对
-/
def check_b7594f51f245_43 : Rule :=
  ⟨"设区的市、县级人民政府可以", "根据国家和省有关规定", .national, (some .provincial), "对慈善事业做出突出贡献、社会影响较大的自然人、法人或者其他组织给予表彰"⟩
theorem rule_b7594f51f245_43 (e : Evidence) :
    review check_b7594f51f245_43 e = .conforms ↔ aligned check_b7594f51f245_43 e :=
  aligned_iff check_b7594f51f245_43 e
example : tests check_b7594f51f245_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第五十条（节选）　电子招标投标的其他活动，依照国家有关规定执行。
单类引用要求核对
-/
def check_db8c38cd5f79_50 : Rule :=
  ⟨"电子招标投标的其他活动，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_db8c38cd5f79_50 (e : Evidence) :
    review check_db8c38cd5f79_50 e = .conforms ↔ aligned check_db8c38cd5f79_50 e :=
  aligned_iff check_db8c38cd5f79_50 e
example : tests check_db8c38cd5f79_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第五条（节选）　学校以及其他教育机构根据国家和本省的有关规定，自主进行本单位教师管理工作。
两类引用要求核对
-/
def check_653be1cb680f_5 : Rule :=
  ⟨"学校以及其他教育机构", "根据国家和本省的有关规定", .national, (some .provincial), "自主进行本单位教师管理工作"⟩
theorem rule_653be1cb680f_5 (e : Evidence) :
    review check_653be1cb680f_5 e = .conforms ↔ aligned check_653be1cb680f_5 e :=
  aligned_iff check_653be1cb680f_5 e
example : tests check_653be1cb680f_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第八条（节选）　煤矿建设应当贯彻保护耕地、合理利用土地的原则，使用土地应当依照有关法律、法规的规定办理。
两类引用要求核对
-/
def check_837e4969f6ce_8 : Rule :=
  ⟨"煤矿建设应当贯彻保护耕地、合理利用土地的原则，使用土地应当", "依照有关法律、法规的规定", .laws, (some .regulations), "办理"⟩
theorem rule_837e4969f6ce_8 (e : Evidence) :
    review check_837e4969f6ce_8 e = .conforms ↔ aligned check_837e4969f6ce_8 e :=
  aligned_iff check_837e4969f6ce_8 e
example : tests check_837e4969f6ce_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第十六条（节选）　红十字会兴办或者参与兴办与其宗旨相符的社会福利事业，各级人民政府及有关部门应当予以扶持，并按照国家有关规定减免税费。
单类引用要求核对
-/
def check_161d08e058a3_16 : Rule :=
  ⟨"红十字会兴办或者参与兴办与其宗旨相符的社会福利事业，各级人民政府及有关部门应当予以扶持，并", "按照国家有关规定", .national, none, "减免税费"⟩
theorem rule_161d08e058a3_16 (e : Evidence) :
    review check_161d08e058a3_16 e = .conforms ↔ aligned check_161d08e058a3_16 e :=
  aligned_iff check_161d08e058a3_16 e
example : tests check_161d08e058a3_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第二十七条（节选）　拒绝停止使用的，红十字会可以提请人民政府按照有关法律、法规的规定予以处罚。
两类引用要求核对
-/
def check_161d08e058a3_27 : Rule :=
  ⟨"拒绝停止使用的，红十字会可以提请人民政府", "按照有关法律、法规的规定", .laws, (some .regulations), "予以处罚"⟩
theorem rule_161d08e058a3_27 (e : Evidence) :
    review check_161d08e058a3_27 e = .conforms ↔ aligned check_161d08e058a3_27 e :=
  aligned_iff check_161d08e058a3_27 e
example : tests check_161d08e058a3_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第二十条（节选）　省人民政府按照国家有关规定建立基本养老金正常调整机制。
单类引用要求核对
-/
def check_a0a3e8b3a550_20 : Rule :=
  ⟨"省人民政府", "按照国家有关规定", .national, none, "建立基本养老金正常调整机制"⟩
theorem rule_a0a3e8b3a550_20 (e : Evidence) :
    review check_a0a3e8b3a550_20 e = .conforms ↔ aligned check_a0a3e8b3a550_20 e :=
  aligned_iff check_a0a3e8b3a550_20 e
example : tests check_a0a3e8b3a550_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第四十三条（节选）　储备的防汛物资应当服从上级防汛指挥机构的统一调度，调用的物资按照国家和省的规定进行补偿。
两类引用要求核对
-/
def check_b5d1a5ca8b9e_43 : Rule :=
  ⟨"储备的防汛物资应当服从上级防汛指挥机构的统一调度，调用的物资", "按照国家和省的规定", .national, (some .provincial), "进行补偿"⟩
theorem rule_b5d1a5ca8b9e_43 (e : Evidence) :
    review check_b5d1a5ca8b9e_43 e = .conforms ↔ aligned check_b5d1a5ca8b9e_43 e :=
  aligned_iff check_b5d1a5ca8b9e_43 e
example : tests check_b5d1a5ca8b9e_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第六条（节选）　河长、湖长的具体设立和调整，按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_87b30ca91a15_6 : Rule :=
  ⟨"河长、湖长的具体设立和调整，", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_87b30ca91a15_6 (e : Evidence) :
    review check_87b30ca91a15_6 e = .conforms ↔ aligned check_87b30ca91a15_6 e :=
  aligned_iff check_87b30ca91a15_6 e
example : tests check_87b30ca91a15_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第四条（节选）　审计机关对地方国家机关和依法属于审计机关审计监督对象的其他单位的主要负责人，在任职期间的经济责任审计，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_b27ad4300a79_4 : Rule :=
  ⟨"审计机关对地方国家机关和依法属于审计机关审计监督对象的其他单位的主要负责人，在任职期间的经济责任审计，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_b27ad4300a79_4 (e : Evidence) :
    review check_b27ad4300a79_4 e = .conforms ↔ aligned check_b27ad4300a79_4 e :=
  aligned_iff check_b27ad4300a79_4 e
example : tests check_b27ad4300a79_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第八条（节选）　审计机关依照法律、法规规定独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉。
两类引用要求核对
-/
def check_b27ad4300a79_8 : Rule :=
  ⟨"审计机关", "依照法律、法规规定", .laws, (some .regulations), "独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉"⟩
theorem rule_b27ad4300a79_8 (e : Evidence) :
    review check_b27ad4300a79_8 e = .conforms ↔ aligned check_b27ad4300a79_8 e :=
  aligned_iff check_b27ad4300a79_8 e
example : tests check_b27ad4300a79_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第二十九条（节选）　县级以上人民政府对在家庭教育工作中作出突出成绩和贡献的家庭、单位、社会组织和个人，依照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_54b4d3be4eb1_29 : Rule :=
  ⟨"县级以上人民政府对在家庭教育工作中作出突出成绩和贡献的家庭、单位、社会组织和个人，", "依照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_54b4d3be4eb1_29 (e : Evidence) :
    review check_54b4d3be4eb1_29 e = .conforms ↔ aligned check_54b4d3be4eb1_29 e :=
  aligned_iff check_54b4d3be4eb1_29 e
example : tests check_54b4d3be4eb1_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第十二条（节选）　设置户外广告设施应当依照法律、法规的规定到有关部门办理审批手续。
两类引用要求核对
-/
def check_c1007b3c4dc5_12 : Rule :=
  ⟨"设置户外广告设施应当", "依照法律、法规的规定", .laws, (some .regulations), "到有关部门办理审批手续"⟩
theorem rule_c1007b3c4dc5_12 (e : Evidence) :
    review check_c1007b3c4dc5_12 e = .conforms ↔ aligned check_c1007b3c4dc5_12 e :=
  aligned_iff check_c1007b3c4dc5_12 e
example : tests check_c1007b3c4dc5_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第十九条（节选）　依照法律、法规的规定需经有关行政主管部门进行审查的广告，广告发布者还应当提供有关行政主管部门出具的批准文件。
两类引用要求核对
-/
def check_c1007b3c4dc5_19 : Rule :=
  ⟨"", "依照法律、法规的规定", .laws, (some .regulations), "需经有关行政主管部门进行审查的广告，广告发布者还应当提供有关行政主管部门出具的批准文件"⟩
theorem rule_c1007b3c4dc5_19 (e : Evidence) :
    review check_c1007b3c4dc5_19 e = .conforms ↔ aligned check_c1007b3c4dc5_19 e :=
  aligned_iff check_c1007b3c4dc5_19 e
example : tests check_c1007b3c4dc5_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第三十三条（节选）　政府非税收入由税务部门执收的，按照国家和省有关规定办理。
两类引用要求核对
-/
def check_1034aad14dff_33 : Rule :=
  ⟨"政府非税收入由税务部门执收的，", "按照国家和省有关规定", .national, (some .provincial), "办理"⟩
theorem rule_1034aad14dff_33 (e : Evidence) :
    review check_1034aad14dff_33 e = .conforms ↔ aligned check_1034aad14dff_33 e :=
  aligned_iff check_1034aad14dff_33 e
example : tests check_1034aad14dff_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第十一条（节选）　国家历史文化名城、村镇的申报和确定，依照国家有关规定执行。
单类引用要求核对
-/
def check_bd47c9e6c64a_11 : Rule :=
  ⟨"国家历史文化名城、村镇的申报和确定，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_bd47c9e6c64a_11 (e : Evidence) :
    review check_bd47c9e6c64a_11 e = .conforms ↔ aligned check_bd47c9e6c64a_11 e :=
  aligned_iff check_bd47c9e6c64a_11 e
example : tests check_bd47c9e6c64a_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第二十五条（节选）　考古调查、勘探、发掘所需经费的范围和标准，按照国家有关规定执行。
单类引用要求核对
-/
def check_bd47c9e6c64a_25 : Rule :=
  ⟨"考古调查、勘探、发掘所需经费的范围和标准，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_bd47c9e6c64a_25 (e : Evidence) :
    review check_bd47c9e6c64a_25 e = .conforms ↔ aligned check_bd47c9e6c64a_25 e :=
  aligned_iff check_bd47c9e6c64a_25 e
example : tests check_bd47c9e6c64a_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第四十三条（节选）　旅游景区质量等级评定范围、标准和程序以及标识使用，按照国家和本省的有关规定执行。
两类引用要求核对
-/
def check_d2e73a7c2a80_43 : Rule :=
  ⟨"旅游景区质量等级评定范围、标准和程序以及标识使用，", "按照国家和本省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_d2e73a7c2a80_43 (e : Evidence) :
    review check_d2e73a7c2a80_43 e = .conforms ↔ aligned check_d2e73a7c2a80_43 e :=
  aligned_iff check_d2e73a7c2a80_43 e
example : tests check_d2e73a7c2a80_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第四十三条（节选）　鼓励对无线电频谱资源的科学研究和技术推广，对在无线电管理工作和科学研究中做出突出贡献的单位和个人，按照国家和省有关规定予以表彰、奖励。
两类引用要求核对
-/
def check_7afb6123e475_43 : Rule :=
  ⟨"鼓励对无线电频谱资源的科学研究和技术推广，对在无线电管理工作和科学研究中做出突出贡献的单位和个人，", "按照国家和省有关规定", .national, (some .provincial), "予以表彰、奖励"⟩
theorem rule_7afb6123e475_43 (e : Evidence) :
    review check_7afb6123e475_43 e = .conforms ↔ aligned check_7afb6123e475_43 e :=
  aligned_iff check_7afb6123e475_43 e
example : tests check_7afb6123e475_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第七条（节选）　对保护未成年人有显著成绩的组织和个人，按照国家和本省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_83579ad42747_7 : Rule :=
  ⟨"对保护未成年人有显著成绩的组织和个人，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_83579ad42747_7 (e : Evidence) :
    review check_83579ad42747_7 e = .conforms ↔ aligned check_83579ad42747_7 e :=
  aligned_iff check_83579ad42747_7 e
example : tests check_83579ad42747_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第二十四条（节选）　珍贵树木和林区内具有特殊价值的植物资源的认定，依照国家和省有关规定执行。
两类引用要求核对
-/
def check_793c1186639c_24 : Rule :=
  ⟨"珍贵树木和林区内具有特殊价值的植物资源的认定，", "依照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_793c1186639c_24 (e : Evidence) :
    review check_793c1186639c_24 e = .conforms ↔ aligned check_793c1186639c_24 e :=
  aligned_iff check_793c1186639c_24 e
example : tests check_793c1186639c_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第三十七条（节选）　因森林防火责任不落实，防控措施不力，造成野外火源失控、森林火灾频发、发生人员伤亡或者重大以上的森林火灾的县（市、区），由省人民政府森林防火指挥机构依照省有关规定将其确定为森林防火重点管理县（市、区），予以督促整改。
单类引用要求核对
-/
def check_06fceebdb4c2_37 : Rule :=
  ⟨"因森林防火责任不落实，防控措施不力，造成野外火源失控、森林火灾频发、发生人员伤亡或者重大以上的森林火灾的县（市、区），由省人民政府森林防火指挥机构", "依照省有关规定", .provincial, none, "将其确定为森林防火重点管理县（市、区），予以督促整改"⟩
theorem rule_06fceebdb4c2_37 (e : Evidence) :
    review check_06fceebdb4c2_37 e = .conforms ↔ aligned check_06fceebdb4c2_37 e :=
  aligned_iff check_06fceebdb4c2_37 e
example : tests check_06fceebdb4c2_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第三十五条（节选）　国务院教育行政部门承认学历的大专以上全日制民办高等学校进口国内不能生产的直接用于科学研究或者教学的科研、教学用品，按照国家有关规定，享受与公办高等学校同等的税收优惠政策。
单类引用要求核对
-/
def check_f367c1328ca0_35 : Rule :=
  ⟨"国务院教育行政部门承认学历的大专以上全日制民办高等学校进口国内不能生产的直接用于科学研究或者教学的科研、教学用品，", "按照国家有关规定", .national, none, "享受与公办高等学校同等的税收优惠政策"⟩
theorem rule_f367c1328ca0_35 (e : Evidence) :
    review check_f367c1328ca0_35 e = .conforms ↔ aligned check_f367c1328ca0_35 e :=
  aligned_iff check_f367c1328ca0_35 e
example : tests check_f367c1328ca0_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第十条（节选）　县级以上气象主管机构应当根据国家有关规定，与其他从事气候资源探测工作的机构交换有关气候资源探测资料。
单类引用要求核对
-/
def check_0e237a72c83b_10 : Rule :=
  ⟨"县级以上气象主管机构应当", "根据国家有关规定", .national, none, "与其他从事气候资源探测工作的机构交换有关气候资源探测资料"⟩
theorem rule_0e237a72c83b_10 (e : Evidence) :
    review check_0e237a72c83b_10 e = .conforms ↔ aligned check_0e237a72c83b_10 e :=
  aligned_iff check_0e237a72c83b_10 e
example : tests check_0e237a72c83b_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第二十二条（节选）　水利工程部分功能或者基本功能丧失，确需降低等级使用或者报废的，由县级以上人民政府水行政主管部门按照国家有关规定，组织安全鉴定和技术论证，并按审批权限审批。
单类引用要求核对
-/
def check_1719c6a94816_22 : Rule :=
  ⟨"水利工程部分功能或者基本功能丧失，确需降低等级使用或者报废的，由县级以上人民政府水行政主管部门", "按照国家有关规定", .national, none, "组织安全鉴定和技术论证，并按审批权限审批"⟩
theorem rule_1719c6a94816_22 (e : Evidence) :
    review check_1719c6a94816_22 e = .conforms ↔ aligned check_1719c6a94816_22 e :=
  aligned_iff check_1719c6a94816_22 e
example : tests check_1719c6a94816_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第五条（节选）　排污单位应当自行承担自动监测设备采购、安装、使用、联网、维护等经费，可以按照国家有关规定申请政府资金和政策支持。
单类引用要求核对
-/
def check_323badb83ed1_5 : Rule :=
  ⟨"排污单位应当自行承担自动监测设备采购、安装、使用、联网、维护等经费，可以", "按照国家有关规定", .national, none, "申请政府资金和政策支持"⟩
theorem rule_323badb83ed1_5 (e : Evidence) :
    review check_323badb83ed1_5 e = .conforms ↔ aligned check_323badb83ed1_5 e :=
  aligned_iff check_323badb83ed1_5 e
example : tests check_323badb83ed1_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第二十一条（节选）　招标和政府采购的测绘项目按照国家有关规定实行监理制度。
单类引用要求核对
-/
def check_7233263cad29_21 : Rule :=
  ⟨"招标和政府采购的测绘项目", "按照国家有关规定", .national, none, "实行监理制度"⟩
theorem rule_7233263cad29_21 (e : Evidence) :
    review check_7233263cad29_21 e = .conforms ↔ aligned check_7233263cad29_21 e :=
  aligned_iff check_7233263cad29_21 e
example : tests check_7233263cad29_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第六十一条（节选）　国家综合性消防救援队、专职消防救援队、综合性应急救援队在县级以上人民政府的统一领导下，按照国家和本省有关规定承担重大灾害事故和其他以抢救人员生命为主的应急救援工作。
两类引用要求核对
-/
def check_af7a4912421b_61 : Rule :=
  ⟨"国家综合性消防救援队、专职消防救援队、综合性应急救援队在县级以上人民政府的统一领导下，", "按照国家和本省有关规定", .national, (some .provincial), "承担重大灾害事故和其他以抢救人员生命为主的应急救援工作"⟩
theorem rule_af7a4912421b_61 (e : Evidence) :
    review check_af7a4912421b_61 e = .conforms ↔ aligned check_af7a4912421b_61 e :=
  aligned_iff check_af7a4912421b_61 e
example : tests check_af7a4912421b_61 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第三十八条（节选）　无公害水产品产地认定和产品认证按照国家规定执行。
单类引用要求核对
-/
def check_1aa3b7c3a431_38 : Rule :=
  ⟨"无公害水产品产地认定和产品认证", "按照国家规定", .national, none, "执行"⟩
theorem rule_1aa3b7c3a431_38 (e : Evidence) :
    review check_1aa3b7c3a431_38 e = .conforms ↔ aligned check_1aa3b7c3a431_38 e :=
  aligned_iff check_1aa3b7c3a431_38 e
example : tests check_1aa3b7c3a431_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第七条（节选）　湖长的具体设立、职责确定和工作机制，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_9fd83f97aa05_7 : Rule :=
  ⟨"湖长的具体设立、职责确定和工作机制，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_9fd83f97aa05_7 (e : Evidence) :
    review check_9fd83f97aa05_7 e = .conforms ↔ aligned check_9fd83f97aa05_7 e :=
  aligned_iff check_9fd83f97aa05_7 e
example : tests check_9fd83f97aa05_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第八条（节选）　特种设备生产单位、移动式压力容器充装单位、气瓶充装单位和特种设备检验、检测机构，应当按照国家有关规定取得相应许可。
单类引用要求核对
-/
def check_b111b306bc3f_8 : Rule :=
  ⟨"特种设备生产单位、移动式压力容器充装单位、气瓶充装单位和特种设备检验、检测机构，应当", "按照国家有关规定", .national, none, "取得相应许可"⟩
theorem rule_b111b306bc3f_8 (e : Evidence) :
    review check_b111b306bc3f_8 e = .conforms ↔ aligned check_b111b306bc3f_8 e :=
  aligned_iff check_b111b306bc3f_8 e
example : tests check_b111b306bc3f_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第三十三条（节选）　经省人民政府科学技术主管部门按照国家有关规定认定的科普基地开展科普活动的有关收入、科普类出版物等，依法享受税收优惠。
单类引用要求核对
-/
def check_3e9b7ef3c1a1_33 : Rule :=
  ⟨"经省人民政府科学技术主管部门", "按照国家有关规定", .national, none, "认定的科普基地开展科普活动的有关收入、科普类出版物等，依法享受税收优惠"⟩
theorem rule_3e9b7ef3c1a1_33 (e : Evidence) :
    review check_3e9b7ef3c1a1_33 e = .conforms ↔ aligned check_3e9b7ef3c1a1_33 e :=
  aligned_iff check_3e9b7ef3c1a1_33 e
example : tests check_3e9b7ef3c1a1_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第八条（节选）　鼓励组织或者个人按照国家和本省有关规定在本省设立科学技术奖项，支持科技创新活动。
两类引用要求核对
-/
def check_c0971a342a03_8 : Rule :=
  ⟨"鼓励组织或者个人", "按照国家和本省有关规定", .national, (some .provincial), "在本省设立科学技术奖项，支持科技创新活动"⟩
theorem rule_c0971a342a03_8 (e : Evidence) :
    review check_c0971a342a03_8 e = .conforms ↔ aligned check_c0971a342a03_8 e :=
  aligned_iff check_c0971a342a03_8 e
example : tests check_c0971a342a03_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第五十五条（节选）　省人民政府建立促进技术和资本相结合的对接融合机制，引导商业银行、担保机构、保险机构、创业投资服务机构和小额贷款机构面向科技型企业开展知识产权质押融资、信用贷款、信用保险、贸易融资、产业链融资等融资服务，并按照本省有关规定给予政策支持。
单类引用要求核对
-/
def check_c0971a342a03_55 : Rule :=
  ⟨"省人民政府建立促进技术和资本相结合的对接融合机制，引导商业银行、担保机构、保险机构、创业投资服务机构和小额贷款机构面向科技型企业开展知识产权质押融资、信用贷款、信用保险、贸易融资、产业链融资等融资服务，并", "按照本省有关规定", .provincial, none, "给予政策支持"⟩
theorem rule_c0971a342a03_55 (e : Evidence) :
    review check_c0971a342a03_55 e = .conforms ↔ aligned check_c0971a342a03_55 e :=
  aligned_iff check_c0971a342a03_55 e
example : tests check_c0971a342a03_55 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第五十一条（节选）　实行全国统一考核鉴定的职业，其考核鉴定工作按照国家有关规定执行。
单类引用要求核对
-/
def check_1ca409835cf5_51 : Rule :=
  ⟨"实行全国统一考核鉴定的职业，其考核鉴定工作", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_1ca409835cf5_51 (e : Evidence) :
    review check_1ca409835cf5_51 e = .conforms ↔ aligned check_1ca409835cf5_51 e :=
  aligned_iff check_1ca409835cf5_51 e
example : tests check_1ca409835cf5_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第七条（节选）　省、设区的市人民政府部门在本级人民政府行政执法监督机构的指导下，依照有关法律规定对下级人民政府相应部门的行政执法工作进行督促指导。
单类引用要求核对
-/
def check_a6f93a69e05a_7 : Rule :=
  ⟨"省、设区的市人民政府部门在本级人民政府行政执法监督机构的指导下，", "依照有关法律规定", .laws, none, "对下级人民政府相应部门的行政执法工作进行督促指导"⟩
theorem rule_a6f93a69e05a_7 (e : Evidence) :
    review check_a6f93a69e05a_7 e = .conforms ↔ aligned check_a6f93a69e05a_7 e :=
  aligned_iff check_a6f93a69e05a_7 e
example : tests check_a6f93a69e05a_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第六条（节选）　进出口商品、出版古籍、文学书籍及其他需要使用非法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_43fb2cfbb66b_6 : Rule :=
  ⟨"进出口商品、出版古籍、文学书籍及其他需要使用非法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_43fb2cfbb66b_6 (e : Evidence) :
    review check_43fb2cfbb66b_6 e = .conforms ↔ aligned check_43fb2cfbb66b_6 e :=
  aligned_iff check_43fb2cfbb66b_6 e
example : tests check_43fb2cfbb66b_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第十七条（节选）　经认定的资源综合利用电厂(机组)，在并网、电量计划、电力价格、调峰等方面按照国家规定享受优惠政策。
单类引用要求核对
-/
def check_2df9c29578e6_17 : Rule :=
  ⟨"经认定的资源综合利用电厂(机组)，在并网、电量计划、电力价格、调峰等方面", "按照国家规定", .national, none, "享受优惠政策"⟩
theorem rule_2df9c29578e6_17 (e : Evidence) :
    review check_2df9c29578e6_17 e = .conforms ↔ aligned check_2df9c29578e6_17 e :=
  aligned_iff check_2df9c29578e6_17 e
example : tests check_2df9c29578e6_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第二十三条（节选）　农业用水按照国家和省有关规定计费。
两类引用要求核对
-/
def check_8b6d3b098901_23 : Rule :=
  ⟨"农业用水", "按照国家和省有关规定", .national, (some .provincial), "计费"⟩
theorem rule_8b6d3b098901_23 (e : Evidence) :
    review check_8b6d3b098901_23 e = .conforms ↔ aligned check_8b6d3b098901_23 e :=
  aligned_iff check_8b6d3b098901_23 e
example : tests check_8b6d3b098901_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第三十五条（节选）　本省行政区域内特别重大地震灾害事件的抗震救灾工作按照国家规定由国务院抗震救灾指挥机构统一领导、指挥和协调；
单类引用要求核对
-/
def check_ee0c0e3e8790_35 : Rule :=
  ⟨"本省行政区域内特别重大地震灾害事件的抗震救灾工作", "按照国家规定", .national, none, "由国务院抗震救灾指挥机构统一领导、指挥和协调"⟩
theorem rule_ee0c0e3e8790_35 (e : Evidence) :
    review check_ee0c0e3e8790_35 e = .conforms ↔ aligned check_ee0c0e3e8790_35 e :=
  aligned_iff check_ee0c0e3e8790_35 e
example : tests check_ee0c0e3e8790_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第五十六条（节选）　网络食品经营者和网络食品交易第三方平台的监督管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_b335a1bc4d0c_56 : Rule :=
  ⟨"网络食品经营者和网络食品交易第三方平台的监督管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_b335a1bc4d0c_56 (e : Evidence) :
    review check_b335a1bc4d0c_56 e = .conforms ↔ aligned check_b335a1bc4d0c_56 e :=
  aligned_iff check_b335a1bc4d0c_56 e
example : tests check_b335a1bc4d0c_56 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
