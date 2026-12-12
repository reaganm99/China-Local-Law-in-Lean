import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第五十一条（节选）　地方各级人民政府及其有关部门应当履行依法依规作出的政策承诺和签订的合同，不得以行政区划调整、政府换届、部门或者人员更替、政策调整等为由违约。
义务与禁止
-/
def check_34ba5e16deec_51 : Branch := ⟨.db, "", "地方各级人民政府及其有关部门", "履行依法依规作出的政策承诺和签订的合同", "以行政区划调整、政府换届、部门或者人员更替、政策调整等为由违约"⟩
theorem rule_34ba5e16deec_51 (e) :
    evaluate check_34ba5e16deec_51 e = .opposed ↔ Violated check_34ba5e16deec_51 e :=
  conflict_iff _ _
example : tests check_34ba5e16deec_51 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第十九条（节选）　县级人民代表大会的代表不能全程出席人民代表大会会议的，应当在会前向县级人民代表大会常务委员会请假；
分句条件义务
-/
def check_2b47bed82cb9_19 : Branch := ⟨.d, "县级人民代表大会的代表不能全程出席人民代表大会会议的", "", "在会前向县级人民代表大会常务委员会请假", ""⟩
theorem rule_2b47bed82cb9_19 (e) :
    evaluate check_2b47bed82cb9_19 e = .opposed ↔ Violated check_2b47bed82cb9_19 e :=
  conflict_iff _ _
example : tests check_2b47bed82cb9_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三十九条（节选）　在该级人民代表大会闭会期间，应当书面报经该级人民代表大会常务委员会许可。
分句条件义务
-/
def check_2b47bed82cb9_39 : Branch := ⟨.d, "在该级人民代表大会闭会期间", "", "书面报经该级人民代表大会常务委员会许可", ""⟩
theorem rule_2b47bed82cb9_39 (e) :
    evaluate check_2b47bed82cb9_39 e = .opposed ↔ Violated check_2b47bed82cb9_39 e :=
  conflict_iff _ _
example : tests check_2b47bed82cb9_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第五十三条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益。
义务与禁止
-/
def check_2b47bed82cb9_53 : Branch := ⟨.db, "", "代表", "正确处理从事个人职业活动与执行代表职务的关系", "利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益"⟩
theorem rule_2b47bed82cb9_53 (e) :
    evaluate check_2b47bed82cb9_53 e = .opposed ↔ Violated check_2b47bed82cb9_53 e :=
  conflict_iff _ _
example : tests check_2b47bed82cb9_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第四十三条（节选）　对选民登记后有迁入、迁出等变动的，应当予以补登或者除名；
分句条件义务
-/
def check_9dd5f7b353fc_43 : Branch := ⟨.d, "对选民登记后有迁入、迁出等变动的", "", "予以补登或者除名", ""⟩
theorem rule_9dd5f7b353fc_43 (e) :
    evaluate check_9dd5f7b353fc_43 e = .opposed ↔ Violated check_9dd5f7b353fc_43 e :=
  conflict_iff _ _
example : tests check_9dd5f7b353fc_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第二十七条（节选）　经检测超限运输且未经批准的，公路管理机构应当责令承运人自行卸载超限物品；
分句条件义务
-/
def check_2767d51d3de0_27 : Branch := ⟨.d, "经检测超限运输且未经批准的", "公路管理机构", "责令承运人自行卸载超限物品", ""⟩
theorem rule_2767d51d3de0_27 (e) :
    evaluate check_2767d51d3de0_27 e = .opposed ↔ Violated check_2767d51d3de0_27 e :=
  conflict_iff _ _
example : tests check_2767d51d3de0_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第二十九条（节选）　任何单位或者个人不得截留、挤占、挪用农业技术推广资金，不得侵占、挤占农业技术推广机构的办公场所、设施设备、试验示范场所、生产资料等资产。
两项禁止
-/
def check_ad07597c7608_29 : Branch := ⟨.bb, "", "任何单位或者个人", "截留、挤占、挪用农业技术推广资金", "侵占、挤占农业技术推广机构的办公场所、设施设备、试验示范场所、生产资料等资产"⟩
theorem rule_ad07597c7608_29 (e) :
    evaluate check_ad07597c7608_29 e = .opposed ↔ Violated check_ad07597c7608_29 e :=
  conflict_iff _ _
example : tests check_ad07597c7608_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第十四条（节选）　发包方审查同意合并的，应当与合并后的农村承包经营户签订承包合同；
分句条件义务
-/
def check_80fe59cdfa5f_14 : Branch := ⟨.d, "发包方审查同意合并的", "", "与合并后的农村承包经营户签订承包合同", ""⟩
theorem rule_80fe59cdfa5f_14 (e) :
    evaluate check_80fe59cdfa5f_14 e = .opposed ↔ Violated check_80fe59cdfa5f_14 e :=
  conflict_iff _ _
example : tests check_80fe59cdfa5f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第十五条（节选）　章程未作规定的，应当经成员（代表）大会同意或者农民专业合作社理事长（会）审核确定。
分句条件义务
-/
def check_9c84d3cee64d_15 : Branch := ⟨.d, "章程未作规定的", "", "经成员（代表）大会同意或者农民专业合作社理事长（会）审核确定", ""⟩
theorem rule_9c84d3cee64d_15 (e) :
    evaluate check_9c84d3cee64d_15 e = .opposed ↔ Violated check_9c84d3cee64d_15 e :=
  conflict_iff _ _
example : tests check_9c84d3cee64d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第十七条（节选）　未作修改的，应当说明理由。
分句条件义务
-/
def check_c8f68368cb0a_17 : Branch := ⟨.d, "未作修改的", "", "说明理由", ""⟩
theorem rule_c8f68368cb0a_17 (e) :
    evaluate check_c8f68368cb0a_17 e = .opposed ↔ Violated check_c8f68368cb0a_17 e :=
  conflict_iff _ _
example : tests check_c8f68368cb0a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第二十六条（节选）　有关单位相关工作的测评结果为不满意的，该单位应当向常务委员会报告整改情况，并接受满意度测评。
条件下的两项义务
-/
def check_c8f68368cb0a_26 : Branch := ⟨.dd, "有关单位相关工作的测评结果为不满意的", "该单位", "向常务委员会报告整改情况", "接受满意度测评"⟩
theorem rule_c8f68368cb0a_26 (e) :
    evaluate check_c8f68368cb0a_26 e = .opposed ↔ Violated check_c8f68368cb0a_26 e :=
  conflict_iff _ _
example : tests check_c8f68368cb0a_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第三十一条（节选）　决算草案未获得常务委员会会议通过的，人民政府应当依法重新编制决算草案，提请下一次常务委员会会议审查和批准。
分句条件义务
-/
def check_c8f68368cb0a_31 : Branch := ⟨.d, "决算草案未获得常务委员会会议通过的", "人民政府", "依法重新编制决算草案，提请下一次常务委员会会议审查和批准", ""⟩
theorem rule_c8f68368cb0a_31 (e) :
    evaluate check_c8f68368cb0a_31 e = .opposed ↔ Violated check_c8f68368cb0a_31 e :=
  conflict_iff _ _
example : tests check_c8f68368cb0a_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五十二条（节选）　执法检查方案要求自查的，人民政府、监察委员会、人民法院、人民检察院应当对照法律、法规或者相关法律制度规定的执法责任，认真组织自查。
分句条件义务
-/
def check_c8f68368cb0a_52 : Branch := ⟨.d, "执法检查方案要求自查的", "人民政府、监察委员会、人民法院、人民检察院", "对照法律、法规或者相关法律制度规定的执法责任，认真组织自查", ""⟩
theorem rule_c8f68368cb0a_52 (e) :
    evaluate check_c8f68368cb0a_52 e = .opposed ↔ Violated check_c8f68368cb0a_52 e :=
  conflict_iff _ _
example : tests check_c8f68368cb0a_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第十八条（节选）　耕地总量减少的，上一级人民政府应当责令在规定期限内组织开垦与所减少耕地的数量和质量相当的耕地；
分句条件义务
-/
def check_151546df6503_18 : Branch := ⟨.d, "耕地总量减少的", "上一级人民政府", "责令在规定期限内组织开垦与所减少耕地的数量和质量相当的耕地", ""⟩
theorem rule_151546df6503_18 (e) :
    evaluate check_151546df6503_18 e = .opposed ↔ Violated check_151546df6503_18 e :=
  conflict_iff _ _
example : tests check_151546df6503_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第十九条（节选）　非农业建设经依法批准占用耕地的，应当由占用耕地的单位负责开垦与所占耕地数量和质量相当的耕地；
分句条件义务
-/
def check_151546df6503_19 : Branch := ⟨.d, "非农业建设经依法批准占用耕地的", "", "由占用耕地的单位负责开垦与所占耕地数量和质量相当的耕地", ""⟩
theorem rule_151546df6503_19 (e) :
    evaluate check_151546df6503_19 e = .opposed ↔ Violated check_151546df6503_19 e :=
  conflict_iff _ _
example : tests check_151546df6503_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二十六条（节选）　确需占用耕地的，应当采取措施加强耕作层保护；
分句条件义务
-/
def check_151546df6503_26 : Branch := ⟨.d, "确需占用耕地的", "", "采取措施加强耕作层保护", ""⟩
theorem rule_151546df6503_26 (e) :
    evaluate check_151546df6503_26 e = .opposed ↔ Violated check_151546df6503_26 e :=
  conflict_iff _ _
example : tests check_151546df6503_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第三十一条（节选）　涉及农用地转为建设用地的，应当依法办理转用审批手续；
分句条件义务
-/
def check_151546df6503_31 : Branch := ⟨.d, "涉及农用地转为建设用地的", "", "依法办理转用审批手续", ""⟩
theorem rule_151546df6503_31 (e) :
    evaluate check_151546df6503_31 e = .opposed ↔ Violated check_151546df6503_31 e :=
  conflict_iff _ _
example : tests check_151546df6503_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第五十五条（节选）　农村村民申请宅基地的，应当以户为单位向所在的农村集体经济组织提出申请；
分句条件义务
-/
def check_151546df6503_55 : Branch := ⟨.d, "农村村民申请宅基地的", "", "以户为单位向所在的农村集体经济组织提出申请", ""⟩
theorem rule_151546df6503_55 (e) :
    evaluate check_151546df6503_55 e = .opposed ↔ Violated check_151546df6503_55 e :=
  conflict_iff _ _
example : tests check_151546df6503_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第二十九条（节选）　企业、事业单位、社会组织发生职工因工伤亡事故和严重危害职工健康问题时，应当立即报告有关部门和同级工会；
分句条件义务
-/
def check_77dc3832dd4d_29 : Branch := ⟨.d, "企业、事业单位、社会组织发生职工因工伤亡事故和严重危害职工健康问题时", "", "立即报告有关部门和同级工会", ""⟩
theorem rule_77dc3832dd4d_29 (e) :
    evaluate check_77dc3832dd4d_29 e = .opposed ↔ Violated check_77dc3832dd4d_29 e :=
  conflict_iff _ _
example : tests check_77dc3832dd4d_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第五条（节选）　符合最低生活保障条件的，民政部门应当将其纳入最低生活保障范围。
分句条件义务
-/
def check_140b3322df49_5 : Branch := ⟨.d, "符合最低生活保障条件的", "民政部门", "将其纳入最低生活保障范围", ""⟩
theorem rule_140b3322df49_5 (e) :
    evaluate check_140b3322df49_5 e = .opposed ↔ Violated check_140b3322df49_5 e :=
  conflict_iff _ _
example : tests check_140b3322df49_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第十一条（节选）　符合购买经济适用房条件的，有关部门应当优先安排。
分句条件义务
-/
def check_140b3322df49_11 : Branch := ⟨.d, "符合购买经济适用房条件的", "有关部门", "优先安排", ""⟩
theorem rule_140b3322df49_11 (e) :
    evaluate check_140b3322df49_11 e = .opposed ↔ Violated check_140b3322df49_11 e :=
  conflict_iff _ _
example : tests check_140b3322df49_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第二十条（节选）　在其取得定居国入境签证前，不得因其申请出境而对其免职、辞退、解除劳动人事关系、停发工资，不得收取保证金、抵押金。
条件下的两项禁止
-/
def check_140b3322df49_20 : Branch := ⟨.bb, "在其取得定居国入境签证前", "", "因其申请出境而对其免职、辞退、解除劳动人事关系、停发工资", "收取保证金、抵押金"⟩
theorem rule_140b3322df49_20 (e) :
    evaluate check_140b3322df49_20 e = .opposed ↔ Violated check_140b3322df49_20 e :=
  conflict_iff _ _
example : tests check_140b3322df49_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三十八条（节选）　行政机关作出申诉处理决定后，应当将申诉处理决定书发送给申诉当事人，申诉处理决定书自送达之日起发生效力。
分句条件义务
-/
def check_76e25cb8a3bc_38 : Branch := ⟨.d, "行政机关作出申诉处理决定后", "", "将申诉处理决定书发送给申诉当事人，申诉处理决定书自送达之日起发生效力", ""⟩
theorem rule_76e25cb8a3bc_38 (e) :
    evaluate check_76e25cb8a3bc_38 e = .opposed ↔ Violated check_76e25cb8a3bc_38 e :=
  conflict_iff _ _
example : tests check_76e25cb8a3bc_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第十三条（节选）　使用境外教材的，应当符合国家有关规定。
分句条件义务
-/
def check_2d6dc5288e99_13 : Branch := ⟨.d, "使用境外教材的", "", "符合国家有关规定", ""⟩
theorem rule_2d6dc5288e99_13 (e) :
    evaluate check_2d6dc5288e99_13 e = .opposed ↔ Violated check_2d6dc5288e99_13 e :=
  conflict_iff _ _
example : tests check_2d6dc5288e99_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第十七条（节选）　成片种植面积五万平方米以上的，应当编制水土保持方案，并经县级人民政府水行政主管部门同意。
条件下的两项义务
-/
def check_6442fbee8fb4_17 : Branch := ⟨.dd, "成片种植面积五万平方米以上的", "", "编制水土保持方案", "经县级人民政府水行政主管部门同意"⟩
theorem rule_6442fbee8fb4_17 (e) :
    evaluate check_6442fbee8fb4_17 e = .opposed ↔ Violated check_6442fbee8fb4_17 e :=
  conflict_iff _ _
example : tests check_6442fbee8fb4_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第二十六条（节选）　在二十五度以下的坡耕地上开垦种植农作物的，应当根据不同情况，采取修建梯田、坡面水系整治、蓄水保土耕作或者退耕等措施。
分句条件义务
-/
def check_6442fbee8fb4_26 : Branch := ⟨.d, "在二十五度以下的坡耕地上开垦种植农作物的", "", "根据不同情况，采取修建梯田、坡面水系整治、蓄水保土耕作或者退耕等措施", ""⟩
theorem rule_6442fbee8fb4_26 (e) :
    evaluate check_6442fbee8fb4_26 e = .opposed ↔ Violated check_6442fbee8fb4_26 e :=
  conflict_iff _ _
example : tests check_6442fbee8fb4_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第十九条（节选）　已经围垦的，必须按照防洪标准、水库设计蓄水标准和县级以上人民政府确定的计划，退地还湖、还库。
分句条件义务
-/
def check_86573cdf3649_19 : Branch := ⟨.d, "已经围垦的", "", "按照防洪标准、水库设计蓄水标准和县级以上人民政府确定的计划，退地还湖、还库", ""⟩
theorem rule_86573cdf3649_19 (e) :
    evaluate check_86573cdf3649_19 e = .opposed ↔ Violated check_86573cdf3649_19 e :=
  conflict_iff _ _
example : tests check_86573cdf3649_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第三十四条（节选）　超计划用水的，应当按规定缴纳超计划用水水费。
分句条件义务
-/
def check_86573cdf3649_34 : Branch := ⟨.d, "超计划用水的", "", "按规定缴纳超计划用水水费", ""⟩
theorem rule_86573cdf3649_34 (e) :
    evaluate check_86573cdf3649_34 e = .opposed ↔ Violated check_86573cdf3649_34 e :=
  conflict_iff _ _
example : tests check_86573cdf3649_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第十六条（节选）　能源生产经营单位不得向本单位职工无偿或者低于政府定价、市场价格提供能源，不得向本单位职工按照能源消费量给予补贴。
两项禁止
-/
def check_085d916a94dc_16 : Branch := ⟨.bb, "", "能源生产经营单位", "向本单位职工无偿或者低于政府定价、市场价格提供能源", "向本单位职工按照能源消费量给予补贴"⟩
theorem rule_085d916a94dc_16 (e) :
    evaluate check_085d916a94dc_16 e = .opposed ↔ Violated check_085d916a94dc_16 e :=
  conflict_iff _ _
example : tests check_085d916a94dc_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第三十一条（节选）　发现已经施划的临时泊位停车影响行人、车辆通行时，应当及时将其取消。
分句条件义务
-/
def check_89eb25c392be_31 : Branch := ⟨.d, "发现已经施划的临时泊位停车影响行人、车辆通行时", "", "及时将其取消", ""⟩
theorem rule_89eb25c392be_31 (e) :
    evaluate check_89eb25c392be_31 e = .opposed ↔ Violated check_89eb25c392be_31 e :=
  conflict_iff _ _
example : tests check_89eb25c392be_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第四十六条（节选）　需要查阅、调取或者复制与道路交通事故有关资料的，相关单位和人员应当协助。
分句条件义务
-/
def check_89eb25c392be_46 : Branch := ⟨.d, "需要查阅、调取或者复制与道路交通事故有关资料的", "相关单位和人员", "协助", ""⟩
theorem rule_89eb25c392be_46 (e) :
    evaluate check_89eb25c392be_46 e = .opposed ↔ Violated check_89eb25c392be_46 e :=
  conflict_iff _ _
example : tests check_89eb25c392be_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第五十七条（节选）　处理交通技术监控设备记录的交通安全违法行为的，应当向当事人出示相关证据；
分句条件义务
-/
def check_89eb25c392be_57 : Branch := ⟨.d, "处理交通技术监控设备记录的交通安全违法行为的", "", "向当事人出示相关证据", ""⟩
theorem rule_89eb25c392be_57 (e) :
    evaluate check_89eb25c392be_57 e = .opposed ↔ Violated check_89eb25c392be_57 e :=
  conflict_iff _ _
example : tests check_89eb25c392be_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第六十二条（节选）　道路交通安全相关主管部门、道路经营管理组织或者相关设施产权所有人或者管理人违反本实施办法关于道路通行条件以及其他管理职责规定的，应当依法追究相关主管人员和直接责任人的责任；
分句条件义务
-/
def check_89eb25c392be_62 : Branch := ⟨.d, "道路交通安全相关主管部门、道路经营管理组织或者相关设施产权所有人或者管理人违反本实施办法关于道路通行条件以及其他管理职责规定的", "", "依法追究相关主管人员和直接责任人的责任", ""⟩
theorem rule_89eb25c392be_62 (e) :
    evaluate check_89eb25c392be_62 e = .opposed ↔ Violated check_89eb25c392be_62 e :=
  conflict_iff _ _
example : tests check_89eb25c392be_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第十六条（节选）　不适宜放归的，应当按照有关规定依法处置。
分句条件义务
-/
def check_03e2e02345c9_16 : Branch := ⟨.d, "不适宜放归的", "", "按照有关规定依法处置", ""⟩
theorem rule_03e2e02345c9_16 (e) :
    evaluate check_03e2e02345c9_16 e = .opposed ↔ Violated check_03e2e02345c9_16 e :=
  conflict_iff _ _
example : tests check_03e2e02345c9_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二十四条（节选）　导致死亡的，应当交由当地人民政府野生动物保护主管部门依法处置。
分句条件义务
-/
def check_03e2e02345c9_24 : Branch := ⟨.d, "导致死亡的", "", "交由当地人民政府野生动物保护主管部门依法处置", ""⟩
theorem rule_03e2e02345c9_24 (e) :
    evaluate check_03e2e02345c9_24 e = .opposed ↔ Violated check_03e2e02345c9_24 e :=
  conflict_iff _ _
example : tests check_03e2e02345c9_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第十一条（节选）　有关机关或者单位接到主管机关通知后，应当立即同集会、游行、示威负责人协商解决有关问题，并将协商情况及时告知主管机关。
条件下的两项义务
-/
def check_0e2e798f30d7_11 : Branch := ⟨.dd, "有关机关或者单位接到主管机关通知后", "", "立即同集会、游行、示威负责人协商解决有关问题", "将协商情况及时告知主管机关"⟩
theorem rule_0e2e798f30d7_11 (e) :
    evaluate check_0e2e798f30d7_11 e = .opposed ↔ Violated check_0e2e798f30d7_11 e :=
  conflict_iff _ _
example : tests check_0e2e798f30d7_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第十三条（节选）　确需变更的，应当依法按程序报批。
分句条件义务
-/
def check_510d09dfe268_13 : Branch := ⟨.d, "确需变更的", "", "依法按程序报批", ""⟩
theorem rule_510d09dfe268_13 (e) :
    evaluate check_510d09dfe268_13 e = .opposed ↔ Violated check_510d09dfe268_13 e :=
  conflict_iff _ _
example : tests check_510d09dfe268_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第二十五条（节选）　相关行业主管部门在作出行政许可前，应当书面征求省人民政府世界遗产主管部门和世界遗产保护管理机构的意见。
分句条件义务
-/
def check_bd567fc22f64_25 : Branch := ⟨.d, "相关行业主管部门在作出行政许可前", "", "书面征求省人民政府世界遗产主管部门和世界遗产保护管理机构的意见", ""⟩
theorem rule_bd567fc22f64_25 (e) :
    evaluate check_bd567fc22f64_25 e = .opposed ↔ Violated check_bd567fc22f64_25 e :=
  conflict_iff _ _
example : tests check_bd567fc22f64_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第八条（节选）　合并、撤销政府举办的中医医疗机构或者改变其性质的，应当征求上一级人民政府中医药主管部门意见，并向省人民政府中医药主管部门报告。
条件下的两项义务
-/
def check_269e820c5cf3_8 : Branch := ⟨.dd, "合并、撤销政府举办的中医医疗机构或者改变其性质的", "", "征求上一级人民政府中医药主管部门意见", "向省人民政府中医药主管部门报告"⟩
theorem rule_269e820c5cf3_8 (e) :
    evaluate check_269e820c5cf3_8 e = .opposed ↔ Violated check_269e820c5cf3_8 e :=
  conflict_iff _ _
example : tests check_269e820c5cf3_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第十九条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_97e1d47f77c0_19 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_97e1d47f77c0_19 (e) :
    evaluate check_97e1d47f77c0_19 e = .opposed ↔ Violated check_97e1d47f77c0_19 e :=
  conflict_iff _ _
example : tests check_97e1d47f77c0_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第二十九条（节选）　代表要求书面答复的，应当同时书面答复，并附省人民代表大会代表建议、批评和意见办理答复征求意见表。
条件下的两项义务
-/
def check_fd90b509d8b8_29 : Branch := ⟨.dd, "代表要求书面答复的", "", "同时书面答复", "附省人民代表大会代表建议、批评和意见办理答复征求意见表"⟩
theorem rule_fd90b509d8b8_29 (e) :
    evaluate check_fd90b509d8b8_29 e = .opposed ↔ Violated check_fd90b509d8b8_29 e :=
  conflict_iff _ _
example : tests check_fd90b509d8b8_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第十六条（节选）　因病或者其他特殊原因不能出席的，应当向会议秘书处书面请假。
分句条件义务
-/
def check_9e9f764b8b56_16 : Branch := ⟨.d, "因病或者其他特殊原因不能出席的", "", "向会议秘书处书面请假", ""⟩
theorem rule_9e9f764b8b56_16 (e) :
    evaluate check_9e9f764b8b56_16 e = .opposed ↔ Violated check_9e9f764b8b56_16 e :=
  conflict_iff _ _
example : tests check_9e9f764b8b56_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二十七条（节选）　提案人向省人民代表大会提出议案时，应当写明议案的案由、案据和方案；
分句条件义务
-/
def check_9e9f764b8b56_27 : Branch := ⟨.d, "提案人向省人民代表大会提出议案时", "", "写明议案的案由、案据和方案", ""⟩
theorem rule_9e9f764b8b56_27 (e) :
    evaluate check_9e9f764b8b56_27 e = .opposed ↔ Violated check_9e9f764b8b56_27 e :=
  conflict_iff _ _
example : tests check_9e9f764b8b56_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第三十五条（节选）　需要两个以上单位分别办理的，各有关承办单位应当依照各自的职责认真研究办理，并分别答复代表。
条件下的两项义务
-/
def check_9e9f764b8b56_35 : Branch := ⟨.dd, "需要两个以上单位分别办理的", "各有关承办单位", "依照各自的职责认真研究办理", "分别答复代表"⟩
theorem rule_9e9f764b8b56_35 (e) :
    evaluate check_9e9f764b8b56_35 e = .opposed ↔ Violated check_9e9f764b8b56_35 e :=
  conflict_iff _ _
example : tests check_9e9f764b8b56_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第三十条（节选）　当事人向人民法院起诉请求确认调解协议的效力或者请求另一方当事人履行调解协议的，人民法院应当依法确认调解协议的效力，并以此作为确定当事人权利义务的依据。
条件下的两项义务
-/
def check_93e482a949c5_30 : Branch := ⟨.dd, "当事人向人民法院起诉请求确认调解协议的效力或者请求另一方当事人履行调解协议的", "人民法院", "依法确认调解协议的效力", "以此作为确定当事人权利义务的依据"⟩
theorem rule_93e482a949c5_30 (e) :
    evaluate check_93e482a949c5_30 e = .opposed ↔ Violated check_93e482a949c5_30 e :=
  conflict_iff _ _
example : tests check_93e482a949c5_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第十七条（节选）　国家机关在处置涉案财物时，应当依法区分企业财产和经营者个人财产、经营者个人财产和家庭财产、非法所得和合法财产，保护企业、企业经营者个人及其家庭合法财产权益。
分句条件义务
-/
def check_858059421c4d_17 : Branch := ⟨.d, "国家机关在处置涉案财物时", "", "依法区分企业财产和经营者个人财产、经营者个人财产和家庭财产、非法所得和合法财产，保护企业、企业经营者个人及其家庭合法财产权益", ""⟩
theorem rule_858059421c4d_17 (e) :
    evaluate check_858059421c4d_17 e = .opposed ↔ Violated check_858059421c4d_17 e :=
  conflict_iff _ _
example : tests check_858059421c4d_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第二十一条（节选）　对以阻碍、堵塞企业人员或者物资出入通道等方式妨碍企业生产经营的，公安机关应当及时制止、查处。
分句条件义务
-/
def check_858059421c4d_21 : Branch := ⟨.d, "对以阻碍、堵塞企业人员或者物资出入通道等方式妨碍企业生产经营的", "公安机关", "及时制止、查处", ""⟩
theorem rule_858059421c4d_21 (e) :
    evaluate check_858059421c4d_21 e = .opposed ↔ Violated check_858059421c4d_21 e :=
  conflict_iff _ _
example : tests check_858059421c4d_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第二十八条（节选）　国家机关、事业单位不得违约拖欠货物、工程、服务等账款，不得变相延长付款期限。
两项禁止
-/
def check_09cb5b8524e2_28 : Branch := ⟨.bb, "", "国家机关、事业单位", "违约拖欠货物、工程、服务等账款", "变相延长付款期限"⟩
theorem rule_09cb5b8524e2_28 (e) :
    evaluate check_09cb5b8524e2_28 e = .opposed ↔ Violated check_09cb5b8524e2_28 e :=
  conflict_iff _ _
example : tests check_09cb5b8524e2_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第三十三条（节选）　确因国家利益、公共利益或者其他法定事由需要改变政策承诺和合同约定的，应当按照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_09cb5b8524e2_33 : Branch := ⟨.dd, "确因国家利益、公共利益或者其他法定事由需要改变政策承诺和合同约定的", "", "按照法定权限和程序进行", "依法对市场主体因此受到的损失予以补偿"⟩
theorem rule_09cb5b8524e2_33 (e) :
    evaluate check_09cb5b8524e2_33 e = .opposed ↔ Violated check_09cb5b8524e2_33 e :=
  conflict_iff _ _
example : tests check_09cb5b8524e2_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第五十二条（节选）　申请人承诺符合办理条件的，有关审批机关应当直接作出行政审批决定；
分句条件义务
-/
def check_09cb5b8524e2_52 : Branch := ⟨.d, "申请人承诺符合办理条件的", "有关审批机关", "直接作出行政审批决定", ""⟩
theorem rule_09cb5b8524e2_52 (e) :
    evaluate check_09cb5b8524e2_52 e = .opposed ↔ Violated check_09cb5b8524e2_52 e :=
  conflict_iff _ _
example : tests check_09cb5b8524e2_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第十六条（节选）　职工因见义勇为完全丧失劳动能力的，应当按因工致残办理伤残、退休手续，享受相应的待遇。
分句条件义务
-/
def check_4596a561c399_16 : Branch := ⟨.d, "职工因见义勇为完全丧失劳动能力的", "", "按因工致残办理伤残、退休手续，享受相应的待遇", ""⟩
theorem rule_4596a561c399_16 (e) :
    evaluate check_4596a561c399_16 e = .opposed ↔ Violated check_4596a561c399_16 e :=
  conflict_iff _ _
example : tests check_4596a561c399_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第十七条（节选）　县级以上地方各级人民政府在组织编制城乡建设规划时，应当根据国家对城乡建设规划有关体育设施用地规划定额指标的规定，将公共体育场馆及健身设施场地纳入城乡建设总体规划、控制性详细规划。
分句条件义务
-/
def check_b9927828a38e_17 : Branch := ⟨.d, "县级以上地方各级人民政府在组织编制城乡建设规划时", "", "根据国家对城乡建设规划有关体育设施用地规划定额指标的规定，将公共体育场馆及健身设施场地纳入城乡建设总体规划、控制性详细规划", ""⟩
theorem rule_b9927828a38e_17 (e) :
    evaluate check_b9927828a38e_17 e = .opposed ↔ Violated check_b9927828a38e_17 e :=
  conflict_iff _ _
example : tests check_b9927828a38e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第二十条（节选）　任何单位和个人不得擅自改变体育健身设施建设项目和功能，不得缩小建设规模和降低用地指标。
两项禁止
-/
def check_b9927828a38e_20 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变体育健身设施建设项目和功能", "缩小建设规模和降低用地指标"⟩
theorem rule_b9927828a38e_20 (e) :
    evaluate check_b9927828a38e_20 e = .opposed ↔ Violated check_b9927828a38e_20 e :=
  conflict_iff _ _
example : tests check_b9927828a38e_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第二十一条（节选）　分馆与其他文化设施合建的，应当满足图书馆的使用功能和环境要求，并设置独立的服务区域。
条件下的两项义务
-/
def check_34b61cae5968_21 : Branch := ⟨.dd, "分馆与其他文化设施合建的", "", "满足图书馆的使用功能和环境要求", "设置独立的服务区域"⟩
theorem rule_34b61cae5968_21 (e) :
    evaluate check_34b61cae5968_21 e = .opposed ↔ Violated check_34b61cae5968_21 e :=
  conflict_iff _ _
example : tests check_34b61cae5968_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第二十五条（节选）　确需对公共图书馆进行迁址、拆除或者改变功能、用途的，应当依法重建、改建，并坚持先建设后拆除的原则。
条件下的两项义务
-/
def check_34b61cae5968_25 : Branch := ⟨.dd, "确需对公共图书馆进行迁址、拆除或者改变功能、用途的", "", "依法重建、改建", "坚持先建设后拆除的原则"⟩
theorem rule_34b61cae5968_25 (e) :
    evaluate check_34b61cae5968_25 e = .opposed ↔ Violated check_34b61cae5968_25 e :=
  conflict_iff _ _
example : tests check_34b61cae5968_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第二十七条（节选）　公共文化设施开放收取费用的，应当报经县级以上地方人民政府有关部门批准；
分句条件义务
-/
def check_82476df2b9e5_27 : Branch := ⟨.d, "公共文化设施开放收取费用的", "", "报经县级以上地方人民政府有关部门批准", ""⟩
theorem rule_82476df2b9e5_27 (e) :
    evaluate check_82476df2b9e5_27 e = .opposed ↔ Violated check_82476df2b9e5_27 e :=
  conflict_iff _ _
example : tests check_82476df2b9e5_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第二十八条（节选）　临时停止开放的，应当及时公告。
分句条件义务
-/
def check_82476df2b9e5_28 : Branch := ⟨.d, "临时停止开放的", "", "及时公告", ""⟩
theorem rule_82476df2b9e5_28 (e) :
    evaluate check_82476df2b9e5_28 e = .opposed ↔ Violated check_82476df2b9e5_28 e :=
  conflict_iff _ _
example : tests check_82476df2b9e5_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第二十一条（节选）　因工程建设等原因可能影响公共消防设施使用或者妨碍消防车通行的，建设单位应当在施工前四十八小时书面通知当地消防救援机构，并落实相应的应急保障措施；
条件下的两项义务
-/
def check_bb0f49ef4a59_21 : Branch := ⟨.dd, "因工程建设等原因可能影响公共消防设施使用或者妨碍消防车通行的", "建设单位", "在施工前四十八小时书面通知当地消防救援机构", "落实相应的应急保障措施"⟩
theorem rule_bb0f49ef4a59_21 (e) :
    evaluate check_bb0f49ef4a59_21 e = .opposed ↔ Violated check_bb0f49ef4a59_21 e :=
  conflict_iff _ _
example : tests check_bb0f49ef4a59_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第十二条（节选）　老旧城区和已建成的居住区无养老服务设施或者现有设施未达到标准的，县级以上地方人民政府应当按照社区养老服务设施规划，通过新建、改建、购置、置换、租赁等方式予以补充和完善。
分句条件义务
-/
def check_45cf83735c66_12 : Branch := ⟨.d, "老旧城区和已建成的居住区无养老服务设施或者现有设施未达到标准的", "县级以上地方人民政府", "按照社区养老服务设施规划，通过新建、改建、购置、置换、租赁等方式予以补充和完善", ""⟩
theorem rule_45cf83735c66_12 (e) :
    evaluate check_45cf83735c66_12 e = .opposed ↔ Violated check_45cf83735c66_12 e :=
  conflict_iff _ _
example : tests check_45cf83735c66_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第十一条（节选）　单位应当支持和保障内部审计机构和人员依法独立履行职责，不得安排内部审计机构和人员从事财务管理、资产管理、工程建设以及招投标管理、政府采购管理等可能影响其独立、客观履行内部审计职责的工作。
义务与禁止
-/
def check_d6cd9254226c_11 : Branch := ⟨.db, "", "单位", "支持和保障内部审计机构和人员依法独立履行职责", "安排内部审计机构和人员从事财务管理、资产管理、工程建设以及招投标管理、政府采购管理等可能影响其独立、客观履行内部审计职责的工作"⟩
theorem rule_d6cd9254226c_11 (e) :
    evaluate check_d6cd9254226c_11 e = .opposed ↔ Violated check_d6cd9254226c_11 e :=
  conflict_iff _ _
example : tests check_d6cd9254226c_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第十二条（节选）　任何组织和个人不得干涉、阻碍内部审计工作，不得打击、报复、陷害内部审计人员。
两项禁止
-/
def check_d6cd9254226c_12 : Branch := ⟨.bb, "", "任何组织和个人", "干涉、阻碍内部审计工作", "打击、报复、陷害内部审计人员"⟩
theorem rule_d6cd9254226c_12 (e) :
    evaluate check_d6cd9254226c_12 e = .opposed ↔ Violated check_d6cd9254226c_12 e :=
  conflict_iff _ _
example : tests check_d6cd9254226c_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第十六条（节选）　给用户造成损失的，应当依法赔偿损失。
分句条件义务
-/
def check_bd4995be051a_16 : Branch := ⟨.d, "给用户造成损失的", "", "依法赔偿损失", ""⟩
theorem rule_bd4995be051a_16 (e) :
    evaluate check_bd4995be051a_16 e = .opposed ↔ Violated check_bd4995be051a_16 e :=
  conflict_iff _ _
example : tests check_bd4995be051a_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第三十三条（节选）　任何单位和个人不得截留、挪用农业机械补贴资金，不得以虚报、冒领等手段骗取农业机械补贴资金。
两项禁止
-/
def check_bd4995be051a_33 : Branch := ⟨.bb, "", "任何单位和个人", "截留、挪用农业机械补贴资金", "以虚报、冒领等手段骗取农业机械补贴资金"⟩
theorem rule_bd4995be051a_33 (e) :
    evaluate check_bd4995be051a_33 e = .opposed ↔ Violated check_bd4995be051a_33 e :=
  conflict_iff _ _
example : tests check_bd4995be051a_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第十五条（节选）　确需修改的，应当按照原程序报批和备案。
分句条件义务
-/
def check_a98e25c936a4_15 : Branch := ⟨.d, "确需修改的", "", "按照原程序报批和备案", ""⟩
theorem rule_a98e25c936a4_15 (e) :
    evaluate check_a98e25c936a4_15 e = .opposed ↔ Violated check_a98e25c936a4_15 e :=
  conflict_iff _ _
example : tests check_a98e25c936a4_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第二十八条（节选）　农村公路与城市道路共线的，县（市、区）人民政府城市道路管理部门应当按照城市道路标准，配套建设市政公用设施。
分句条件义务
-/
def check_a98e25c936a4_28 : Branch := ⟨.d, "农村公路与城市道路共线的", "县（市、区）人民政府城市道路管理部门", "按照城市道路标准，配套建设市政公用设施", ""⟩
theorem rule_a98e25c936a4_28 (e) :
    evaluate check_a98e25c936a4_28 e = .opposed ↔ Violated check_a98e25c936a4_28 e :=
  conflict_iff _ _
example : tests check_a98e25c936a4_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第三十三条（节选）　确需在县道、乡道开展涉路施工活动或者更新采伐护路林的，应当经县（市、区）人民政府交通运输主管部门批准；
分句条件义务
-/
def check_a98e25c936a4_33 : Branch := ⟨.d, "确需在县道、乡道开展涉路施工活动或者更新采伐护路林的", "", "经县（市、区）人民政府交通运输主管部门批准", ""⟩
theorem rule_a98e25c936a4_33 (e) :
    evaluate check_a98e25c936a4_33 e = .opposed ↔ Violated check_a98e25c936a4_33 e :=
  conflict_iff _ _
example : tests check_a98e25c936a4_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第三十五条（节选）　影响交通安全的，应当征求公安机关交通管理部门的意见。
分句条件义务
-/
def check_a98e25c936a4_35 : Branch := ⟨.d, "影响交通安全的", "", "征求公安机关交通管理部门的意见", ""⟩
theorem rule_a98e25c936a4_35 (e) :
    evaluate check_a98e25c936a4_35 e = .opposed ↔ Violated check_a98e25c936a4_35 e :=
  conflict_iff _ _
example : tests check_a98e25c936a4_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第四十四条（节选）　利用养护机械作业时，应当在机械设备上设置明显的作业标志，提醒、警示其他车辆避让。
分句条件义务
-/
def check_a98e25c936a4_44 : Branch := ⟨.d, "利用养护机械作业时", "", "在机械设备上设置明显的作业标志，提醒、警示其他车辆避让", ""⟩
theorem rule_a98e25c936a4_44 (e) :
    evaluate check_a98e25c936a4_44 e = .opposed ↔ Violated check_a98e25c936a4_44 e :=
  conflict_iff _ _
example : tests check_a98e25c936a4_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第七十条（节选）　依法交由能够有效承接的乡（镇）人民政府、街道办事处行使的，县（市、区）人民政府及其交通运输主管部门应当加强组织协调、业务指导和执法监督。
分句条件义务
-/
def check_a98e25c936a4_70 : Branch := ⟨.d, "依法交由能够有效承接的乡（镇）人民政府、街道办事处行使的", "县（市、区）人民政府及其交通运输主管部门", "加强组织协调、业务指导和执法监督", ""⟩
theorem rule_a98e25c936a4_70 (e) :
    evaluate check_a98e25c936a4_70 e = .opposed ↔ Violated check_a98e25c936a4_70 e :=
  conflict_iff _ _
example : tests check_a98e25c936a4_70 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第三十三条（节选）　扶贫开发项目确定实施后，任何单位和个人不得擅自变更；
分句条件禁止
-/
def check_e3cbfb10407a_33 : Branch := ⟨.b, "扶贫开发项目确定实施后", "任何单位和个人", "擅自变更", ""⟩
theorem rule_e3cbfb10407a_33 (e) :
    evaluate check_e3cbfb10407a_33 e = .opposed ↔ Violated check_e3cbfb10407a_33 e :=
  conflict_iff _ _
example : tests check_e3cbfb10407a_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第十六条（节选）　农药生产企业不得擅自改变经核准的农药标签内容，不得在农药标签中标注虚假、误导使用者的内容。
两项禁止
-/
def check_feb8921bf9fd_16 : Branch := ⟨.bb, "", "农药生产企业", "擅自改变经核准的农药标签内容", "在农药标签中标注虚假、误导使用者的内容"⟩
theorem rule_feb8921bf9fd_16 (e) :
    evaluate check_feb8921bf9fd_16 e = .opposed ↔ Violated check_feb8921bf9fd_16 e :=
  conflict_iff _ _
example : tests check_feb8921bf9fd_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第三十七条（节选）　发现违法生产、经营农药的行为涉嫌犯罪的，应当依法移送公安机关查处。
分句条件义务
-/
def check_feb8921bf9fd_37 : Branch := ⟨.d, "发现违法生产、经营农药的行为涉嫌犯罪的", "", "依法移送公安机关查处", ""⟩
theorem rule_feb8921bf9fd_37 (e) :
    evaluate check_feb8921bf9fd_37 e = .opposed ↔ Violated check_feb8921bf9fd_37 e :=
  conflict_iff _ _
example : tests check_feb8921bf9fd_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第十二条（节选）　政府举办的医疗机构不得与其他组织投资设立非独立法人资格的医疗机构，不得与社会资本合作举办营利性医疗机构。
两项禁止
-/
def check_c250768a7f1e_12 : Branch := ⟨.bb, "", "政府举办的医疗机构", "与其他组织投资设立非独立法人资格的医疗机构", "与社会资本合作举办营利性医疗机构"⟩
theorem rule_c250768a7f1e_12 (e) :
    evaluate check_c250768a7f1e_12 e = .opposed ↔ Violated check_c250768a7f1e_12 e :=
  conflict_iff _ _
example : tests check_c250768a7f1e_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第四十条（节选）　需要实施手术、特殊检查、特殊治疗的，应当及时向患者具体说明医疗风险、替代医疗方案等情况，并取得其明确同意；
条件下的两项义务
-/
def check_c250768a7f1e_40 : Branch := ⟨.dd, "需要实施手术、特殊检查、特殊治疗的", "", "及时向患者具体说明医疗风险、替代医疗方案等情况", "取得其明确同意"⟩
theorem rule_c250768a7f1e_40 (e) :
    evaluate check_c250768a7f1e_40 e = .opposed ↔ Violated check_c250768a7f1e_40 e :=
  conflict_iff _ _
example : tests check_c250768a7f1e_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第四十四条（节选）　医疗机构发生医疗事故或者重大医疗纠纷的，应当按照有关规定及时报告并依法处理；
分句条件义务
-/
def check_c250768a7f1e_44 : Branch := ⟨.d, "医疗机构发生医疗事故或者重大医疗纠纷的", "", "按照有关规定及时报告并依法处理", ""⟩
theorem rule_c250768a7f1e_44 (e) :
    evaluate check_c250768a7f1e_44 e = .opposed ↔ Violated check_c250768a7f1e_44 e :=
  conflict_iff _ _
example : tests check_c250768a7f1e_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第三十条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对华侨投资者和华侨投资企业因此受到的损失予以补偿。
条件下的两项义务
-/
def check_3b792411e3e0_30 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对华侨投资者和华侨投资企业因此受到的损失予以补偿"⟩
theorem rule_3b792411e3e0_30 (e) :
    evaluate check_3b792411e3e0_30 e = .opposed ↔ Violated check_3b792411e3e0_30 e :=
  conflict_iff _ _
example : tests check_3b792411e3e0_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第二十三条（节选）　未获批准的，应当立即解除强制措施。
分句条件义务
-/
def check_4b3d5bda42de_23 : Branch := ⟨.d, "未获批准的", "", "立即解除强制措施", ""⟩
theorem rule_4b3d5bda42de_23 (e) :
    evaluate check_4b3d5bda42de_23 e = .opposed ↔ Violated check_4b3d5bda42de_23 e :=
  conflict_iff _ _
example : tests check_4b3d5bda42de_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第二十五条（节选）　监督检查部门及其工作人员应当对调查涉嫌不正当竞争行为过程中知悉的商业秘密予以保密，不得泄露或者非法向他人提供。
义务与禁止
-/
def check_4b3d5bda42de_25 : Branch := ⟨.db, "", "监督检查部门及其工作人员", "对调查涉嫌不正当竞争行为过程中知悉的商业秘密予以保密", "泄露或者非法向他人提供"⟩
theorem rule_4b3d5bda42de_25 (e) :
    evaluate check_4b3d5bda42de_25 e = .opposed ↔ Violated check_4b3d5bda42de_25 e :=
  conflict_iff _ _
example : tests check_4b3d5bda42de_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第二十八条（节选）　建设项目影响古树名木正常生长的，建设单位应当采取避让措施；
分句条件义务
-/
def check_b4d576b45b1a_28 : Branch := ⟨.d, "建设项目影响古树名木正常生长的", "建设单位", "采取避让措施", ""⟩
theorem rule_b4d576b45b1a_28 (e) :
    evaluate check_b4d576b45b1a_28 e = .opposed ↔ Violated check_b4d576b45b1a_28 e :=
  conflict_iff _ _
example : tests check_b4d576b45b1a_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第三十条（节选）　移植后，古树名木所在地县（市、区）人民政府古树名木主管部门应当及时更新古树名木档案、办理移植登记并变更日常养护责任人。
分句条件义务
-/
def check_b4d576b45b1a_30 : Branch := ⟨.d, "移植后", "古树名木所在地县（市、区）人民政府古树名木主管部门", "及时更新古树名木档案、办理移植登记并变更日常养护责任人", ""⟩
theorem rule_b4d576b45b1a_30 (e) :
    evaluate check_b4d576b45b1a_30 e = .opposed ↔ Violated check_b4d576b45b1a_30 e :=
  conflict_iff _ _
example : tests check_b4d576b45b1a_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第三十七条（节选）　对不属于本部门职责范围的，应当及时移交相关部门依法查处。
分句条件义务
-/
def check_b4d576b45b1a_37 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交相关部门依法查处", ""⟩
theorem rule_b4d576b45b1a_37 (e) :
    evaluate check_b4d576b45b1a_37 e = .opposed ↔ Violated check_b4d576b45b1a_37 e :=
  conflict_iff _ _
example : tests check_b4d576b45b1a_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第三十四条（节选）　诉讼中需要重新鉴定的，应当委托原司法鉴定机构以外的其他司法鉴定机构进行；
分句条件义务
-/
def check_7268988f6dfc_34 : Branch := ⟨.d, "诉讼中需要重新鉴定的", "", "委托原司法鉴定机构以外的其他司法鉴定机构进行", ""⟩
theorem rule_7268988f6dfc_34 (e) :
    evaluate check_7268988f6dfc_34 e = .opposed ↔ Violated check_7268988f6dfc_34 e :=
  conflict_iff _ _
example : tests check_7268988f6dfc_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第六十五条（节选）　委托他人对畜禽养殖废弃物代为综合利用和无害化处理的，应当建设配套的暂存设施。
分句条件义务
-/
def check_2776517efd7d_65 : Branch := ⟨.d, "委托他人对畜禽养殖废弃物代为综合利用和无害化处理的", "", "建设配套的暂存设施", ""⟩
theorem rule_2776517efd7d_65 (e) :
    evaluate check_2776517efd7d_65 e = .opposed ↔ Violated check_2776517efd7d_65 e :=
  conflict_iff _ _
example : tests check_2776517efd7d_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第二十二条（节选）　尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后，矿山企业应当按照国家有关规定进行封场、覆土绿化，防止造成环境污染和生态破坏。
分句条件义务
-/
def check_4c3f3d7c25e8_22 : Branch := ⟨.d, "尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后", "矿山企业", "按照国家有关规定进行封场、覆土绿化，防止造成环境污染和生态破坏", ""⟩
theorem rule_4c3f3d7c25e8_22 (e) :
    evaluate check_4c3f3d7c25e8_22 e = .opposed ↔ Violated check_4c3f3d7c25e8_22 e :=
  conflict_iff _ _
example : tests check_4c3f3d7c25e8_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第三十二条（节选）　中标人确定后，招标人应当向中标人发出中标通知书；
分句条件义务
-/
def check_14484e8f536d_32 : Branch := ⟨.d, "中标人确定后", "招标人", "向中标人发出中标通知书", ""⟩
theorem rule_14484e8f536d_32 (e) :
    evaluate check_14484e8f536d_32 e = .opposed ↔ Violated check_14484e8f536d_32 e :=
  conflict_iff _ _
example : tests check_14484e8f536d_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第十七条（节选）　半数以上被征收人认为征收补偿方案不符合规定或者不公平的，市、县级人民政府应当组织被征收人和公众代表参加听证会，并根据听证会情况修改方案。
条件下的两项义务
-/
def check_22082081f069_17 : Branch := ⟨.dd, "半数以上被征收人认为征收补偿方案不符合规定或者不公平的", "市、县级人民政府", "组织被征收人和公众代表参加听证会", "根据听证会情况修改方案"⟩
theorem rule_22082081f069_17 (e) :
    evaluate check_22082081f069_17 e = .opposed ↔ Violated check_22082081f069_17 e :=
  conflict_iff _ _
example : tests check_22082081f069_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第三十三条（节选）　被征收人选择房屋产权调换的，市、县级人民政府应当提供用于产权调换的房屋，并与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价。
条件下的两项义务
-/
def check_22082081f069_33 : Branch := ⟨.dd, "被征收人选择房屋产权调换的", "市、县级人民政府", "提供用于产权调换的房屋", "与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价"⟩
theorem rule_22082081f069_33 (e) :
    evaluate check_22082081f069_33 e = .opposed ↔ Violated check_22082081f069_33 e :=
  conflict_iff _ _
example : tests check_22082081f069_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第四十三条（节选）　市、县级人民政府作出房屋补偿决定前，应当对房屋征收部门提交的材料进行核查，告知被征收人就拟作出补偿决定事项进行陈述和申辩的权利和时限。
分句条件义务
-/
def check_22082081f069_43 : Branch := ⟨.d, "市、县级人民政府作出房屋补偿决定前", "", "对房屋征收部门提交的材料进行核查，告知被征收人就拟作出补偿决定事项进行陈述和申辩的权利和时限", ""⟩
theorem rule_22082081f069_43 (e) :
    evaluate check_22082081f069_43 e = .opposed ↔ Violated check_22082081f069_43 e :=
  conflict_iff _ _
example : tests check_22082081f069_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第二十九条（节选）　国土资源行政主管部门及其土地监察人员在行政执法中侵犯当事人合法权益的，应当及时纠正；
分句条件义务
-/
def check_adafe324f6f5_29 : Branch := ⟨.d, "国土资源行政主管部门及其土地监察人员在行政执法中侵犯当事人合法权益的", "", "及时纠正", ""⟩
theorem rule_adafe324f6f5_29 (e) :
    evaluate check_adafe324f6f5_29 e = .opposed ↔ Violated check_adafe324f6f5_29 e :=
  conflict_iff _ _
example : tests check_adafe324f6f5_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第五十一条（节选）　已经开工建设的，应当立即停止施工。
分句条件义务
-/
def check_bc2c28dcaf05_51 : Branch := ⟨.d, "已经开工建设的", "", "立即停止施工", ""⟩
theorem rule_bc2c28dcaf05_51 (e) :
    evaluate check_bc2c28dcaf05_51 e = .opposed ↔ Violated check_bc2c28dcaf05_51 e :=
  conflict_iff _ _
example : tests check_bc2c28dcaf05_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第十条（节选）　承担地方志工作任务的国家机关、社会团体、企业事业单位和其他组织应当接受同级负责地方志工作的机构的业务指导与监督检查，应当在规定的时间内按照要求完成地方志编纂或者资料报送工作。
两项明确义务
-/
def check_aae3b2e48026_10 : Branch := ⟨.dd, "", "承担地方志工作任务的国家机关、社会团体、企业事业单位和其他组织", "接受同级负责地方志工作的机构的业务指导与监督检查", "在规定的时间内按照要求完成地方志编纂或者资料报送工作"⟩
theorem rule_aae3b2e48026_10 (e) :
    evaluate check_aae3b2e48026_10 e = .opposed ↔ Violated check_aae3b2e48026_10 e :=
  conflict_iff _ _
example : tests check_aae3b2e48026_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第二十条（节选）　地方金融组织解散或者被宣告破产的，应当依法注销业务经营许可证，并向社会公告。
条件下的两项义务
-/
def check_11fdf6b33132_20 : Branch := ⟨.dd, "地方金融组织解散或者被宣告破产的", "", "依法注销业务经营许可证", "向社会公告"⟩
theorem rule_11fdf6b33132_20 (e) :
    evaluate check_11fdf6b33132_20 e = .opposed ↔ Violated check_11fdf6b33132_20 e :=
  conflict_iff _ _
example : tests check_11fdf6b33132_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第二十一条（节选）　因工程建设等人为活动可能引发地质灾害的，工程建设单位、管理维护单位或者责任单位应当开展地质灾害监测，并及时向有关部门报告。
条件下的两项义务
-/
def check_8e7ec063d542_21 : Branch := ⟨.dd, "因工程建设等人为活动可能引发地质灾害的", "工程建设单位、管理维护单位或者责任单位", "开展地质灾害监测", "及时向有关部门报告"⟩
theorem rule_8e7ec063d542_21 (e) :
    evaluate check_8e7ec063d542_21 e = .opposed ↔ Violated check_8e7ec063d542_21 e :=
  conflict_iff _ _
example : tests check_8e7ec063d542_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第二十九条（节选）　可行性研究报告未包含地质灾害危险性评估结果的，不得批准其可行性研究报告。
分句条件禁止
-/
def check_8e7ec063d542_29 : Branch := ⟨.b, "可行性研究报告未包含地质灾害危险性评估结果的", "", "批准其可行性研究报告", ""⟩
theorem rule_8e7ec063d542_29 (e) :
    evaluate check_8e7ec063d542_29 e = .opposed ↔ Violated check_8e7ec063d542_29 e :=
  conflict_iff _ _
example : tests check_8e7ec063d542_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第四十一条（节选）　任何单位、个人不得侵占、损毁、损坏地质灾害治理工程设施，不得阻挠地质灾害治理工程实施。
两项禁止
-/
def check_8e7ec063d542_41 : Branch := ⟨.bb, "", "任何单位、个人", "侵占、损毁、损坏地质灾害治理工程设施", "阻挠地质灾害治理工程实施"⟩
theorem rule_8e7ec063d542_41 (e) :
    evaluate check_8e7ec063d542_41 e = .opposed ↔ Violated check_8e7ec063d542_41 e :=
  conflict_iff _ _
example : tests check_8e7ec063d542_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第十二条（节选）　未经审核同意的，不得作为规划或建设项目选址定点的依据。
分句条件禁止
-/
def check_875e9e82cd67_12 : Branch := ⟨.b, "未经审核同意的", "", "作为规划或建设项目选址定点的依据", ""⟩
theorem rule_875e9e82cd67_12 (e) :
    evaluate check_875e9e82cd67_12 e = .opposed ↔ Violated check_875e9e82cd67_12 e :=
  conflict_iff _ _
example : tests check_875e9e82cd67_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第三十七条（节选）　地下空间与地面建设工程一并开发利用的，应当与地面建设工程一并办理规划许可；
分句条件义务
-/
def check_8797dac80494_37 : Branch := ⟨.d, "地下空间与地面建设工程一并开发利用的", "", "与地面建设工程一并办理规划许可", ""⟩
theorem rule_8797dac80494_37 (e) :
    evaluate check_8797dac80494_37 e = .opposed ↔ Violated check_8797dac80494_37 e :=
  conflict_iff _ _
example : tests check_8797dac80494_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第七十四条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_8797dac80494_74 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_8797dac80494_74 (e) :
    evaluate check_8797dac80494_74 e = .opposed ↔ Violated check_8797dac80494_74 e :=
  conflict_iff _ _
example : tests check_8797dac80494_74 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第三十条（节选）　在公共供水输配管道保护区范围内埋设其他地下管线的，应当符合国家和省的有关技术标准和规范，并遵守管线工程规划和施工管理的有关规定。
条件下的两项义务
-/
def check_c9d1e62c7bd2_30 : Branch := ⟨.dd, "在公共供水输配管道保护区范围内埋设其他地下管线的", "", "符合国家和省的有关技术标准和规范", "遵守管线工程规划和施工管理的有关规定"⟩
theorem rule_c9d1e62c7bd2_30 (e) :
    evaluate check_c9d1e62c7bd2_30 e = .opposed ↔ Violated check_c9d1e62c7bd2_30 e :=
  conflict_iff _ _
example : tests check_c9d1e62c7bd2_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第二十二条（节选）　提名推荐为居民委员会成员候选人的人数超过规定差额数的，居民选举委员会应当按照选举办法确定的选举方式，组织过半数选民或者户的代表或者超过三分之二的居民代表进行预选。
分句条件义务
-/
def check_460ad363fe79_22 : Branch := ⟨.d, "提名推荐为居民委员会成员候选人的人数超过规定差额数的", "居民选举委员会", "按照选举办法确定的选举方式，组织过半数选民或者户的代表或者超过三分之二的居民代表进行预选", ""⟩
theorem rule_460ad363fe79_22 (e) :
    evaluate check_460ad363fe79_22 e = .opposed ↔ Violated check_460ad363fe79_22 e :=
  conflict_iff _ _
example : tests check_460ad363fe79_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第九条（节选）　逾期未组建的，应当向省人民政府书面说明理由，并重新履行申报手续。
条件下的两项义务
-/
def check_4e3d0b87b23a_9 : Branch := ⟨.dd, "逾期未组建的", "", "向省人民政府书面说明理由", "重新履行申报手续"⟩
theorem rule_4e3d0b87b23a_9 (e) :
    evaluate check_4e3d0b87b23a_9 e = .opposed ↔ Violated check_4e3d0b87b23a_9 e :=
  conflict_iff _ _
example : tests check_4e3d0b87b23a_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第十五条（节选）　执法部门实施查封、扣押措施的，应当依照法律、法规规定的条件、程序和期限执行，向当事人出具查封、扣押决定书和查封、扣押财物清单。
分句条件义务
-/
def check_4e3d0b87b23a_15 : Branch := ⟨.d, "执法部门实施查封、扣押措施的", "", "依照法律、法规规定的条件、程序和期限执行，向当事人出具查封、扣押决定书和查封、扣押财物清单", ""⟩
theorem rule_4e3d0b87b23a_15 (e) :
    evaluate check_4e3d0b87b23a_15 e = .opposed ↔ Violated check_4e3d0b87b23a_15 e :=
  conflict_iff _ _
example : tests check_4e3d0b87b23a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第十七条（节选）　权利人不明的，应当发布招领公告；
分句条件义务
-/
def check_4e3d0b87b23a_17 : Branch := ⟨.d, "权利人不明的", "", "发布招领公告", ""⟩
theorem rule_4e3d0b87b23a_17 (e) :
    evaluate check_4e3d0b87b23a_17 e = .opposed ↔ Violated check_4e3d0b87b23a_17 e :=
  conflict_iff _ _
example : tests check_4e3d0b87b23a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第二十九条（节选）　相关单位和个人应当予以支持，不得阻挠。
义务与禁止
-/
def check_54a1352e089c_29 : Branch := ⟨.db, "", "相关单位和个人", "予以支持", "阻挠"⟩
theorem rule_54a1352e089c_29 (e) :
    evaluate check_54a1352e089c_29 e = .opposed ↔ Violated check_54a1352e089c_29 e :=
  conflict_iff _ _
example : tests check_54a1352e089c_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第三十一条（节选）　在城镇排水设施安全防护范围内埋设其他管线的，应当征求城镇排水行政主管部门的意见，并按照城镇管线统一规划进行施工。
条件下的两项义务
-/
def check_54a1352e089c_31 : Branch := ⟨.dd, "在城镇排水设施安全防护范围内埋设其他管线的", "", "征求城镇排水行政主管部门的意见", "按照城镇管线统一规划进行施工"⟩
theorem rule_54a1352e089c_31 (e) :
    evaluate check_54a1352e089c_31 e = .opposed ↔ Violated check_54a1352e089c_31 e :=
  conflict_iff _ _
example : tests check_54a1352e089c_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第二十一条（节选）　举报、投诉的违法行为属于本部门职责范围的，应当及时核实、处理；
分句条件义务
-/
def check_f8489137bad8_21 : Branch := ⟨.d, "举报、投诉的违法行为属于本部门职责范围的", "", "及时核实、处理", ""⟩
theorem rule_f8489137bad8_21 (e) :
    evaluate check_f8489137bad8_21 e = .opposed ↔ Violated check_f8489137bad8_21 e :=
  conflict_iff _ _
example : tests check_f8489137bad8_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第六十七条（节选）　预警信息发布后，地方人民政府及其有关部门应当通过电视、广播、网络、短信等途径及时告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动。
分句条件义务
-/
def check_f8489137bad8_67 : Branch := ⟨.d, "预警信息发布后", "地方人民政府及其有关部门", "通过电视、广播、网络、短信等途径及时告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动", ""⟩
theorem rule_f8489137bad8_67 (e) :
    evaluate check_f8489137bad8_67 e = .opposed ↔ Violated check_f8489137bad8_67 e :=
  conflict_iff _ _
example : tests check_f8489137bad8_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第二十七条（节选）　施工结束后，应当及时清理场地；
分句条件义务
-/
def check_a918762fe453_27 : Branch := ⟨.d, "施工结束后", "", "及时清理场地", ""⟩
theorem rule_a918762fe453_27 (e) :
    evaluate check_a918762fe453_27 e = .opposed ↔ Violated check_a918762fe453_27 e :=
  conflict_iff _ _
example : tests check_a918762fe453_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第十七条（节选）　未经审查或者审查不合格的，不得办理行政许可，不得开工建设；
条件下的两项禁止
-/
def check_57de30009e03_17 : Branch := ⟨.bb, "未经审查或者审查不合格的", "", "办理行政许可", "开工建设"⟩
theorem rule_57de30009e03_17 (e) :
    evaluate check_57de30009e03_17 e = .opposed ↔ Violated check_57de30009e03_17 e :=
  conflict_iff _ _
example : tests check_57de30009e03_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三十八条（节选）　生产经营单位应当建立健全机械设备使用、检查、维修、保养制度，不得超温、超压、超负荷和带故障运行机械设备。
义务与禁止
-/
def check_57de30009e03_38 : Branch := ⟨.db, "", "生产经营单位", "建立健全机械设备使用、检查、维修、保养制度", "超温、超压、超负荷和带故障运行机械设备"⟩
theorem rule_57de30009e03_38 (e) :
    evaluate check_57de30009e03_38 e = .opposed ↔ Violated check_57de30009e03_38 e :=
  conflict_iff _ _
example : tests check_57de30009e03_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_41b71eea06fb_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_41b71eea06fb_3 (e) :
    evaluate check_41b71eea06fb_3 e = .opposed ↔ Violated check_41b71eea06fb_3 e :=
  conflict_iff _ _
example : tests check_41b71eea06fb_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第三十五条（节选）　县级人民政府宗教事务部门在指定宗教临时活动地点前，应当征求宗教团体和所在地的乡（镇）人民政府或者街道办事处意见；
分句条件义务
-/
def check_41b71eea06fb_35 : Branch := ⟨.d, "县级人民政府宗教事务部门在指定宗教临时活动地点前", "", "征求宗教团体和所在地的乡（镇）人民政府或者街道办事处意见", ""⟩
theorem rule_41b71eea06fb_35 (e) :
    evaluate check_41b71eea06fb_35 e = .opposed ↔ Violated check_41b71eea06fb_35 e :=
  conflict_iff _ _
example : tests check_41b71eea06fb_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第五十五条（节选）　任何组织和个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产，不得损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物。
两项禁止
-/
def check_41b71eea06fb_55 : Branch := ⟨.bb, "", "任何组织和个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产", "损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物"⟩
theorem rule_41b71eea06fb_55 (e) :
    evaluate check_41b71eea06fb_55 e = .opposed ↔ Violated check_41b71eea06fb_55 e :=
  conflict_iff _ _
example : tests check_41b71eea06fb_55 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第十条（节选）　家庭教育中存在亲子激烈冲突的，应当积极寻求学校、社区、专业机构的帮助。
分句条件义务
-/
def check_d190300b76ac_10 : Branch := ⟨.d, "家庭教育中存在亲子激烈冲突的", "", "积极寻求学校、社区、专业机构的帮助", ""⟩
theorem rule_d190300b76ac_10 (e) :
    evaluate check_d190300b76ac_10 e = .opposed ↔ Violated check_d190300b76ac_10 e :=
  conflict_iff _ _
example : tests check_d190300b76ac_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第二十九条（节选）　公民、法人和其他组织应当依法开展川剧活动，不得侵犯其他权利人的知识产权。
义务与禁止
-/
def check_4f733ee067d6_29 : Branch := ⟨.db, "", "公民、法人和其他组织", "依法开展川剧活动", "侵犯其他权利人的知识产权"⟩
theorem rule_4f733ee067d6_29 (e) :
    evaluate check_4f733ee067d6_29 e = .opposed ↔ Violated check_4f733ee067d6_29 e :=
  conflict_iff _ _
example : tests check_4f733ee067d6_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第二十五条（节选）　社会保险行政部门及其工作人员在进行工伤认定时，应当保守有关单位商业秘密和个人隐私，并为提供情况和相关材料的人员保密。
条件下的两项义务
-/
def check_0b3ea3538ae3_25 : Branch := ⟨.dd, "社会保险行政部门及其工作人员在进行工伤认定时", "", "保守有关单位商业秘密和个人隐私", "为提供情况和相关材料的人员保密"⟩
theorem rule_0b3ea3538ae3_25 (e) :
    evaluate check_0b3ea3538ae3_25 e = .opposed ↔ Violated check_0b3ea3538ae3_25 e :=
  conflict_iff _ _
example : tests check_0b3ea3538ae3_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第四十六条（节选）　造成上述人员伤残的，应当进行劳动能力鉴定。
分句条件义务
-/
def check_0b3ea3538ae3_46 : Branch := ⟨.d, "造成上述人员伤残的", "", "进行劳动能力鉴定", ""⟩
theorem rule_0b3ea3538ae3_46 (e) :
    evaluate check_0b3ea3538ae3_46 e = .opposed ↔ Violated check_0b3ea3538ae3_46 e :=
  conflict_iff _ _
example : tests check_0b3ea3538ae3_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第九条（节选）　不属于本街道职权范围内的，应当向常务委员会报告并按照有关规定办理。
分句条件义务
-/
def check_ea068b789041_9 : Branch := ⟨.d, "不属于本街道职权范围内的", "", "向常务委员会报告并按照有关规定办理", ""⟩
theorem rule_ea068b789041_9 (e) :
    evaluate check_ea068b789041_9 e = .opposed ↔ Violated check_ea068b789041_9 e :=
  conflict_iff _ _
example : tests check_ea068b789041_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第十九条（节选）　承包方不得以带资承包作为竞争手段承揽工程，也不得用拖欠建材和设备生产厂家货款的方法转嫁由此造成的资金缺口。
两项禁止
-/
def check_c7d575a98049_19 : Branch := ⟨.bb, "", "承包方", "以带资承包作为竞争手段承揽工程", "用拖欠建材和设备生产厂家货款的方法转嫁由此造成的资金缺口"⟩
theorem rule_c7d575a98049_19 (e) :
    evaluate check_c7d575a98049_19 e = .opposed ↔ Violated check_c7d575a98049_19 e :=
  conflict_iff _ _
example : tests check_c7d575a98049_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第四十七条（节选）　没有设计方案的，不得施工。
分句条件禁止
-/
def check_c7d575a98049_47 : Branch := ⟨.b, "没有设计方案的", "", "施工", ""⟩
theorem rule_c7d575a98049_47 (e) :
    evaluate check_c7d575a98049_47 e = .opposed ↔ Violated check_c7d575a98049_47 e :=
  conflict_iff _ _
example : tests check_c7d575a98049_47 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第十二条（节选）　建设工程勘察、设计单位在其资质证书规定的等级和业务范围内跨地区承揽勘察、设计业务的，有关地方人民政府及其部门不得设置障碍，不得违反国家规定收取任何费用。
条件下的两项禁止
-/
def check_0173abf23bc5_12 : Branch := ⟨.bb, "建设工程勘察、设计单位在其资质证书规定的等级和业务范围内跨地区承揽勘察、设计业务的", "有关地方人民政府及其部门", "设置障碍", "违反国家规定收取任何费用"⟩
theorem rule_0173abf23bc5_12 (e) :
    evaluate check_0173abf23bc5_12 e = .opposed ↔ Violated check_0173abf23bc5_12 e :=
  conflict_iff _ _
example : tests check_0173abf23bc5_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第三十三条（节选）　依法开展监督检查或者要求建设工程勘察、设计单位协助调查的，应当避免或者尽量减少对其正常生产经营活动产生影响。
分句条件义务
-/
def check_0173abf23bc5_33 : Branch := ⟨.d, "依法开展监督检查或者要求建设工程勘察、设计单位协助调查的", "", "避免或者尽量减少对其正常生产经营活动产生影响", ""⟩
theorem rule_0173abf23bc5_33 (e) :
    evaluate check_0173abf23bc5_33 e = .opposed ↔ Violated check_0173abf23bc5_33 e :=
  conflict_iff _ _
example : tests check_0173abf23bc5_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第九条（节选）　征兵工作有关部门及其工作人员应当对收集的个人信息依法予以保密，不得泄露或者向他人非法提供。
义务与禁止
-/
def check_426e0aff018a_9 : Branch := ⟨.db, "", "征兵工作有关部门及其工作人员", "对收集的个人信息依法予以保密", "泄露或者向他人非法提供"⟩
theorem rule_426e0aff018a_9 (e) :
    evaluate check_426e0aff018a_9 e = .opposed ↔ Violated check_426e0aff018a_9 e :=
  conflict_iff _ _
example : tests check_426e0aff018a_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第二十条（节选）　志愿服务活动的组织者向社会招募志愿者时，应当将志愿服务活动项目的相关内容予以公布，并告知在志愿服务过程中可能存在的风险。
条件下的两项义务
-/
def check_1daca8618902_20 : Branch := ⟨.dd, "志愿服务活动的组织者向社会招募志愿者时", "", "将志愿服务活动项目的相关内容予以公布", "告知在志愿服务过程中可能存在的风险"⟩
theorem rule_1daca8618902_20 (e) :
    evaluate check_1daca8618902_20 e = .opposed ↔ Violated check_1daca8618902_20 e :=
  conflict_iff _ _
example : tests check_1daca8618902_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第三十七条（节选）　利用或者变相利用志愿者、志愿者组织名义、标志等进行营利性或者违法活动的，志愿者组织和有关部门应当予以制止；
分句条件义务
-/
def check_1daca8618902_37 : Branch := ⟨.d, "利用或者变相利用志愿者、志愿者组织名义、标志等进行营利性或者违法活动的", "志愿者组织和有关部门", "予以制止", ""⟩
theorem rule_1daca8618902_37 (e) :
    evaluate check_1daca8618902_37 e = .opposed ↔ Violated check_1daca8618902_37 e :=
  conflict_iff _ _
example : tests check_1daca8618902_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第十八条（节选）　被审计单位及其负责人应当对所提供资料的真实性、完整性作出书面承诺，不得拒绝、拖延、谎报。
义务与禁止
-/
def check_cf9894ad5548_18 : Branch := ⟨.db, "", "被审计单位及其负责人", "对所提供资料的真实性、完整性作出书面承诺", "拒绝、拖延、谎报"⟩
theorem rule_cf9894ad5548_18 (e) :
    evaluate check_cf9894ad5548_18 e = .opposed ↔ Violated check_cf9894ad5548_18 e :=
  conflict_iff _ _
example : tests check_cf9894ad5548_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第十五条（节选）　考核优秀的，应当按照相关规定给予表彰奖励；
分句条件义务
-/
def check_caffaa55116a_15 : Branch := ⟨.d, "考核优秀的", "", "按照相关规定给予表彰奖励", ""⟩
theorem rule_caffaa55116a_15 (e) :
    evaluate check_caffaa55116a_15 e = .opposed ↔ Violated check_caffaa55116a_15 e :=
  conflict_iff _ _
example : tests check_caffaa55116a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第十一条（节选）　已经建成的，应当按照规定进行整合。
分句条件义务
-/
def check_183c35c39f87_11 : Branch := ⟨.d, "已经建成的", "", "按照规定进行整合", ""⟩
theorem rule_183c35c39f87_11 (e) :
    evaluate check_183c35c39f87_11 e = .opposed ↔ Violated check_183c35c39f87_11 e :=
  conflict_iff _ _
example : tests check_183c35c39f87_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第十七条（节选）　使用期限届满后，应当依法及时对数据进行删除、封存、匿名化处理等方式妥善处理，并关停相关数据应用。
条件下的两项义务
-/
def check_183c35c39f87_17 : Branch := ⟨.dd, "使用期限届满后", "", "依法及时对数据进行删除、封存、匿名化处理等方式妥善处理", "关停相关数据应用"⟩
theorem rule_183c35c39f87_17 (e) :
    evaluate check_183c35c39f87_17 e = .opposed ↔ Violated check_183c35c39f87_17 e :=
  conflict_iff _ _
example : tests check_183c35c39f87_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第五十六条（节选）　政务部门和公共服务组织依法委托第三方服务机构开展平台建设以及运行维护的，应当按照国家和省有关规定对服务提供方进行安全审查；
分句条件义务
-/
def check_183c35c39f87_56 : Branch := ⟨.d, "政务部门和公共服务组织依法委托第三方服务机构开展平台建设以及运行维护的", "", "按照国家和省有关规定对服务提供方进行安全审查", ""⟩
theorem rule_183c35c39f87_56 (e) :
    evaluate check_183c35c39f87_56 e = .opposed ↔ Violated check_183c35c39f87_56 e :=
  conflict_iff _ _
example : tests check_183c35c39f87_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第十一条（节选）　对不属于本部门职责范围的，应当及时移送相关部门，并告知相关单位和人员。
条件下的两项义务
-/
def check_fc14fff78fca_11 : Branch := ⟨.dd, "对不属于本部门职责范围的", "", "及时移送相关部门", "告知相关单位和人员"⟩
theorem rule_fc14fff78fca_11 (e) :
    evaluate check_fc14fff78fca_11 e = .opposed ↔ Violated check_fc14fff78fca_11 e :=
  conflict_iff _ _
example : tests check_fc14fff78fca_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第五十六条（节选）　难以判明是否是未成年人的，应当要求其出示身份证件；
分句条件义务
-/
def check_fc14fff78fca_56 : Branch := ⟨.d, "难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_fc14fff78fca_56 (e) :
    evaluate check_fc14fff78fca_56 e = .opposed ↔ Violated check_fc14fff78fca_56 e :=
  conflict_iff _ _
example : tests check_fc14fff78fca_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第五十七条（节选）　任何企业、组织和个人不得向未成年人提供文身服务，不得胁迫、引诱、教唆未成年人文身；
两项禁止
-/
def check_fc14fff78fca_57 : Branch := ⟨.bb, "", "任何企业、组织和个人", "向未成年人提供文身服务", "胁迫、引诱、教唆未成年人文身"⟩
theorem rule_fc14fff78fca_57 (e) :
    evaluate check_fc14fff78fca_57 e = .opposed ↔ Violated check_fc14fff78fca_57 e :=
  conflict_iff _ _
example : tests check_fc14fff78fca_57 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第五十八条（节选）　发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时，应当优先救护未成年人，不得组织或者安排未成年人参与突发事件应急救援工作。
条件下的义务与禁止
-/
def check_fc14fff78fca_58 : Branch := ⟨.db, "发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时", "", "优先救护未成年人", "组织或者安排未成年人参与突发事件应急救援工作"⟩
theorem rule_fc14fff78fca_58 (e) :
    evaluate check_fc14fff78fca_58 e = .opposed ↔ Violated check_fc14fff78fca_58 e :=
  conflict_iff _ _
example : tests check_fc14fff78fca_58 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第七十条（节选）　未作出提示的，不得传输相关信息。
分句条件禁止
-/
def check_fc14fff78fca_70 : Branch := ⟨.b, "未作出提示的", "", "传输相关信息", ""⟩
theorem rule_fc14fff78fca_70 (e) :
    evaluate check_fc14fff78fca_70 e = .opposed ↔ Violated check_fc14fff78fca_70 e :=
  conflict_iff _ _
example : tests check_fc14fff78fca_70 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第十六条（节选）　任何单位和个人必须严格执行，不得擅自修改或者变更。
义务与禁止
-/
def check_2ae89507143a_16 : Branch := ⟨.db, "", "任何单位和个人", "严格执行", "擅自修改或者变更"⟩
theorem rule_2ae89507143a_16 (e) :
    evaluate check_2ae89507143a_16 e = .opposed ↔ Violated check_2ae89507143a_16 e :=
  conflict_iff _ _
example : tests check_2ae89507143a_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第三十八条（节选）　任何单位和个人应当保护村镇内的古树名木、文物古迹、风景名胜等设施，不得损坏。
义务与禁止
-/
def check_2ae89507143a_38 : Branch := ⟨.db, "", "任何单位和个人", "保护村镇内的古树名木、文物古迹、风景名胜等设施", "损坏"⟩
theorem rule_2ae89507143a_38 (e) :
    evaluate check_2ae89507143a_38 e = .opposed ↔ Violated check_2ae89507143a_38 e :=
  conflict_iff _ _
example : tests check_2ae89507143a_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第二十一条（节选）　没有相关标准的，应当与造林绿化作业设计等要求相符。
分句条件义务
-/
def check_87c33af3c91a_21 : Branch := ⟨.d, "没有相关标准的", "", "与造林绿化作业设计等要求相符", ""⟩
theorem rule_87c33af3c91a_21 (e) :
    evaluate check_87c33af3c91a_21 e = .opposed ↔ Violated check_87c33af3c91a_21 e :=
  conflict_iff _ _
example : tests check_87c33af3c91a_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第十六条（节选）　任何单位和个人不得以租用、借用等名义变相侵占、挪用地方国家档案馆的馆舍，不得擅自改变地方国家档案馆馆舍的功能和用途。
两项禁止
-/
def check_0228fd29d47e_16 : Branch := ⟨.bb, "", "任何单位和个人", "以租用、借用等名义变相侵占、挪用地方国家档案馆的馆舍", "擅自改变地方国家档案馆馆舍的功能和用途"⟩
theorem rule_0228fd29d47e_16 (e) :
    evaluate check_0228fd29d47e_16 e = .opposed ↔ Violated check_0228fd29d47e_16 e :=
  conflict_iff _ _
example : tests check_0228fd29d47e_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第十八条（节选）　机关、团体、企业事业单位和其他组织向地方国家档案馆移交档案时，应当对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作。
分句条件义务
-/
def check_0228fd29d47e_18 : Branch := ⟨.d, "机关、团体、企业事业单位和其他组织向地方国家档案馆移交档案时", "", "对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作", ""⟩
theorem rule_0228fd29d47e_18 (e) :
    evaluate check_0228fd29d47e_18 e = .opposed ↔ Violated check_0228fd29d47e_18 e :=
  conflict_iff _ _
example : tests check_0228fd29d47e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
