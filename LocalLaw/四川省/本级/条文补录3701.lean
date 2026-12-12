import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第二十条（节选）　人口数不足选出一名代表的，可以按行业划分，或者按相邻单位联合划分。
条件授权分支核对
-/
def check_9dd5f7b353fc_20 : Rule := ⟨"人口数不足选出一名代表的", .caseFact, "", .permission, "按行业划分，或者按相邻单位联合划分"⟩
theorem rule_9dd5f7b353fc_20 (e : Evidence) :
    favorable (review check_9dd5f7b353fc_20 e) ↔ supported check_9dd5f7b353fc_20 e :=
  review_iff check_9dd5f7b353fc_20 e
example : tests check_9dd5f7b353fc_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第二十四条（节选）　旅居国外的中华人民共和国公民在县级和乡级人民代表大会代表选举期间在国内的，可以在原籍地或者出国前居住地登记，并参加选举。
条件授权分支核对
-/
def check_9dd5f7b353fc_24 : Rule := ⟨"旅居国外的中华人民共和国公民在县级和乡级人民代表大会代表选举期间在国内的", .caseFact, "", .permission, "在原籍地或者出国前居住地登记，并参加选举"⟩
theorem rule_9dd5f7b353fc_24 (e : Evidence) :
    favorable (review check_9dd5f7b353fc_24 e) ↔ supported check_9dd5f7b353fc_24 e :=
  review_iff check_9dd5f7b353fc_24 e
example : tests check_9dd5f7b353fc_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第十三条（节选）　保修责任期以外、设计使用年限以内出现的影响交通安全和畅通的重大质量问题，经交通行政主管部门组织鉴定，确属建设管理、设计、监理、施工所致的，有关单位应当承担相应的责任。
条件履责分支核对
-/
def check_2767d51d3de0_13 : Rule := ⟨"保修责任期以外、设计使用年限以内出现的影响交通安全和畅通的重大质量问题，经交通行政主管部门组织鉴定，确属建设管理、设计、监理、施工所致的", .caseFact, "有关单位", .duty, "承担相应的责任"⟩
theorem rule_2767d51d3de0_13 (e : Evidence) :
    favorable (review check_2767d51d3de0_13 e) ↔ supported check_2767d51d3de0_13 e :=
  review_iff check_2767d51d3de0_13 e
example : tests check_2767d51d3de0_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第三十二条（节选）　以家庭承包方式承包农村土地的，承包方可以依法采取出租（转包）、入股或者其他方式流转土地经营权，并向发包方备案。
条件授权分支核对
-/
def check_80fe59cdfa5f_32 : Rule := ⟨"以家庭承包方式承包农村土地的", .caseFact, "承包方", .permission, "依法采取出租（转包）、入股或者其他方式流转土地经营权，并向发包方备案"⟩
theorem rule_80fe59cdfa5f_32 (e : Evidence) :
    favorable (review check_80fe59cdfa5f_32 e) ↔ supported check_80fe59cdfa5f_32 e :=
  review_iff check_80fe59cdfa5f_32 e
example : tests check_80fe59cdfa5f_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第四十五条（节选）　农村土地承包过程中侵害妇女合法权益，导致社会公共利益受损的，检察机关可以发出检察建议或者依法提起公益诉讼。
条件授权分支核对
-/
def check_80fe59cdfa5f_45 : Rule := ⟨"农村土地承包过程中侵害妇女合法权益，导致社会公共利益受损的", .caseFact, "检察机关", .permission, "发出检察建议或者依法提起公益诉讼"⟩
theorem rule_80fe59cdfa5f_45 (e : Evidence) :
    favorable (review check_80fe59cdfa5f_45 e) ↔ supported check_80fe59cdfa5f_45 e :=
  review_iff check_80fe59cdfa5f_45 e
example : tests check_80fe59cdfa5f_45 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第三条（节选）　台湾同胞在大陆投资设立的企业、其他经济组织作为投资者在本省再投资的，可以视同台湾同胞投资。
条件授权分支核对
-/
def check_831bb188b522_3 : Rule := ⟨"台湾同胞在大陆投资设立的企业、其他经济组织作为投资者在本省再投资的", .caseFact, "", .permission, "视同台湾同胞投资"⟩
theorem rule_831bb188b522_3 (e : Evidence) :
    favorable (review check_831bb188b522_3 e) ↔ supported check_831bb188b522_3 e :=
  review_iff check_831bb188b522_3 e
example : tests check_831bb188b522_3 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第十六条（节选）　在常务委员会听取和审议专项工作报告三十日前，有关专门委员会或者常务委员会有关工作机构、办事机构应当将视察或者专题调查研究中发现的问题以及有关国家机关或者公民、法人和其他组织等各方面对该项工作的意见进行汇总，交由报告机关研究并在专项工作报告中作出回应。
事前履责分支核对
-/
def check_c8f68368cb0a_16 : Rule := ⟨"在常务委员会听取和审议专项工作报告三十日前", .before, "有关专门委员会或者常务委员会有关工作机构、办事机构", .duty, "将视察或者专题调查研究中发现的问题以及有关国家机关或者公民、法人和其他组织等各方面对该项工作的意见进行汇总，交由报告机关研究并在专项工作报告中作出回应"⟩
theorem rule_c8f68368cb0a_16 (e : Evidence) :
    favorable (review check_c8f68368cb0a_16 e) ↔ supported check_c8f68368cb0a_16 e :=
  review_iff check_c8f68368cb0a_16 e
example : tests check_c8f68368cb0a_16 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第六十五条（节选）　常务委员会会议审议议案或者有关报告时，常务委员会组成人员可以就议案或者有关报告中不清楚、不理解或者不满意的有关事项，向本级人民政府或者有关部门、监察委员会、人民法院、人民检察院提出询问。
当时授权分支核对
-/
def check_c8f68368cb0a_65 : Rule := ⟨"常务委员会会议审议议案或者有关报告时", .atEvent, "常务委员会组成人员", .permission, "就议案或者有关报告中不清楚、不理解或者不满意的有关事项，向本级人民政府或者有关部门、监察委员会、人民法院、人民检察院提出询问"⟩
theorem rule_c8f68368cb0a_65 (e : Evidence) :
    favorable (review check_c8f68368cb0a_65 e) ↔ supported check_c8f68368cb0a_65 e :=
  review_iff check_c8f68368cb0a_65 e
example : tests check_c8f68368cb0a_65 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第七十六条（节选）　常务委员会组成人员提出询问、质询案时，要求有关单位提供相关材料的，有关单位应当如实提供。
条件履责分支核对
-/
def check_c8f68368cb0a_76 : Rule := ⟨"常务委员会组成人员提出询问、质询案时，要求有关单位提供相关材料的", .caseFact, "有关单位", .duty, "如实提供"⟩
theorem rule_c8f68368cb0a_76 (e : Evidence) :
    favorable (review check_c8f68368cb0a_76 e) ↔ supported check_c8f68368cb0a_76 e :=
  review_iff check_c8f68368cb0a_76 e
example : tests check_c8f68368cb0a_76 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第七十一条（节选）　村（居）民委员会发现本区域内土地违法行为的，应当予以劝阻，并及时向乡镇人民政府或者县（市、区）人民政府自然资源、农业农村等部门报告。
条件履责分支核对
-/
def check_151546df6503_71 : Rule := ⟨"村（居）民委员会发现本区域内土地违法行为的", .caseFact, "", .duty, "予以劝阻，并及时向乡镇人民政府或者县（市、区）人民政府自然资源、农业农村等部门报告"⟩
theorem rule_151546df6503_71 (e : Evidence) :
    favorable (review check_151546df6503_71 e) ↔ supported check_151546df6503_71 e :=
  review_iff check_151546df6503_71 e
example : tests check_151546df6503_71 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第四十二条（节选）　基层工会委员会召开会议或者组织职工活动，需要占用生产或者工作时间的，应当事先征得企业、事业单位的同意。
条件履责分支核对
-/
def check_77dc3832dd4d_42 : Rule := ⟨"基层工会委员会召开会议或者组织职工活动，需要占用生产或者工作时间的", .caseFact, "", .duty, "事先征得企业、事业单位的同意"⟩
theorem rule_77dc3832dd4d_42 (e : Evidence) :
    favorable (review check_77dc3832dd4d_42 e) ↔ supported check_77dc3832dd4d_42 e :=
  review_iff check_77dc3832dd4d_42 e
example : tests check_77dc3832dd4d_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第五十九条（节选）　违反本实施办法的规定，侵占工会经费和财产拒不返还的，工会可以向人民法院提起诉讼，要求返还，并赔偿损失。
条件授权分支核对
-/
def check_77dc3832dd4d_59 : Rule := ⟨"违反本实施办法的规定，侵占工会经费和财产拒不返还的", .caseFact, "工会", .permission, "向人民法院提起诉讼，要求返还，并赔偿损失"⟩
theorem rule_77dc3832dd4d_59 (e : Evidence) :
    favorable (review check_77dc3832dd4d_59 e) ↔ supported check_77dc3832dd4d_59 e :=
  review_iff check_77dc3832dd4d_59 e
example : tests check_77dc3832dd4d_59 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第十条（节选）　因私获准短期出境仍保留公职的归侨、侨眷，按照有关规定签订租赁合同后，可以保留原租住公房，并按当地标准缴纳房租。
事后授权分支核对
-/
def check_140b3322df49_10 : Rule := ⟨"因私获准短期出境仍保留公职的归侨、侨眷，按照有关规定签订租赁合同后", .after, "", .permission, "保留原租住公房，并按当地标准缴纳房租"⟩
theorem rule_140b3322df49_10 (e : Evidence) :
    favorable (review check_140b3322df49_10 e) ↔ supported check_140b3322df49_10 e :=
  review_iff check_140b3322df49_10 e
example : tests check_140b3322df49_10 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第十三条（节选）　到四川工作和投资的归侨，其子女就读公办幼儿园、小学和中学的，应当视同当地居民子女办理就学和收费手续。
条件履责分支核对
-/
def check_140b3322df49_13 : Rule := ⟨"到四川工作和投资的归侨，其子女就读公办幼儿园、小学和中学的", .caseFact, "", .duty, "视同当地居民子女办理就学和收费手续"⟩
theorem rule_140b3322df49_13 (e : Evidence) :
    favorable (review check_140b3322df49_13 e) ↔ supported check_140b3322df49_13 e :=
  review_iff check_140b3322df49_13 e
example : tests check_140b3322df49_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第十四条（节选）　归侨、侨眷申请自费出国留学的，在职职工或高等学校在校学生在取得前往国入境签证前，所在单位或学校不得因其申请自费出国留学而要求其退职或退学。
事前禁令分支核对
-/
def check_140b3322df49_14 : Rule := ⟨"归侨、侨眷申请自费出国留学的，在职职工或高等学校在校学生在取得前往国入境签证前", .before, "所在单位或学校", .ban, "因其申请自费出国留学而要求其退职或退学"⟩
theorem rule_140b3322df49_14 (e : Evidence) :
    favorable (review check_140b3322df49_14 e) ↔ supported check_140b3322df49_14 e :=
  review_iff check_140b3322df49_14 e
example : tests check_140b3322df49_14 =
    [.pending, .forbiddenAct, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第十九条（节选）　机动车所有人、管理人办理机动车登记、申领检验合格标志时，应当先行办理其所有或者管理的报废机动车注销登记，以及未按期进行安全技术检验车辆的检验。
当时履责分支核对
-/
def check_89eb25c392be_19 : Rule := ⟨"机动车所有人、管理人办理机动车登记、申领检验合格标志时", .atEvent, "", .duty, "先行办理其所有或者管理的报废机动车注销登记，以及未按期进行安全技术检验车辆的检验"⟩
theorem rule_89eb25c392be_19 (e : Evidence) :
    favorable (review check_89eb25c392be_19 e) ↔ supported check_89eb25c392be_19 e :=
  review_iff check_89eb25c392be_19 e
example : tests check_89eb25c392be_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第二十一条（节选）　沙化土地治理后被划为生态公益林的，县级以上地方人民政府应当组织评估，给予治理者合理的经济补偿。
条件履责分支核对
-/
def check_5b0557a60770_21 : Rule := ⟨"沙化土地治理后被划为生态公益林的", .caseFact, "县级以上地方人民政府", .duty, "组织评估，给予治理者合理的经济补偿"⟩
theorem rule_5b0557a60770_21 (e : Evidence) :
    favorable (review check_5b0557a60770_21 e) ↔ supported check_5b0557a60770_21 e :=
  review_iff check_5b0557a60770_21 e
example : tests check_5b0557a60770_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第十八条（节选）　专业技术人员不服从本单位继续教育学习安排或者无正当理由未完成规定学习任务的，在聘任、晋职、职（执）业资格注册时，应当进行相应补课、缓聘或者不予注册。
当时履责分支核对
-/
def check_0330694142d5_18 : Rule := ⟨"专业技术人员不服从本单位继续教育学习安排或者无正当理由未完成规定学习任务的，在聘任、晋职、职（执）业资格注册时", .atEvent, "", .duty, "进行相应补课、缓聘或者不予注册"⟩
theorem rule_0330694142d5_18 (e : Evidence) :
    favorable (review check_0330694142d5_18 e) ↔ supported check_0330694142d5_18 e :=
  review_iff check_0330694142d5_18 e
example : tests check_0330694142d5_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第十三条（节选）　政府采购及其他使用财政性资金进行采购的，应当按照国家要求，在同等条件下优先采购自主创新产品。
条件履责分支核对
-/
def check_f1f6318e690d_13 : Rule := ⟨"政府采购及其他使用财政性资金进行采购的", .caseFact, "", .duty, "按照国家要求，在同等条件下优先采购自主创新产品"⟩
theorem rule_f1f6318e690d_13 (e : Evidence) :
    favorable (review check_f1f6318e690d_13 e) ↔ supported check_f1f6318e690d_13 e :=
  review_iff check_f1f6318e690d_13 e
example : tests check_f1f6318e690d_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二十七条（节选）　以联营或者代销等形式生产、销售产品的，应当承担与本条例规定的生产者、销售者同样的产品质量责任。
条件履责分支核对
-/
def check_cbb4cd943c9c_27 : Rule := ⟨"以联营或者代销等形式生产、销售产品的", .caseFact, "", .duty, "承担与本条例规定的生产者、销售者同样的产品质量责任"⟩
theorem rule_cbb4cd943c9c_27 (e : Evidence) :
    favorable (review check_cbb4cd943c9c_27 e) ↔ supported check_cbb4cd943c9c_27 e :=
  review_iff check_cbb4cd943c9c_27 e
example : tests check_cbb4cd943c9c_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第三十一条（节选）　当事人不愿通过协商、调解解决或者协商、调解不成的，或者没有达成仲裁协议的，可以向人民法院起诉。
条件授权分支核对
-/
def check_cbb4cd943c9c_31 : Rule := ⟨"当事人不愿通过协商、调解解决或者协商、调解不成的，或者没有达成仲裁协议的", .caseFact, "", .permission, "向人民法院起诉"⟩
theorem rule_cbb4cd943c9c_31 (e : Evidence) :
    favorable (review check_cbb4cd943c9c_31 e) ↔ supported check_cbb4cd943c9c_31 e :=
  review_iff check_cbb4cd943c9c_31 e
example : tests check_cbb4cd943c9c_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第十二条（节选）　代表提交建议、批评和意见时，应当同时提交与纸质件内容一致的电子文档，通过省人民代表大会代表建议、批评和意见网上办理系统提交。
当时履责分支核对
-/
def check_fd90b509d8b8_12 : Rule := ⟨"代表提交建议、批评和意见时", .atEvent, "", .duty, "同时提交与纸质件内容一致的电子文档，通过省人民代表大会代表建议、批评和意见网上办理系统提交"⟩
theorem rule_fd90b509d8b8_12 (e : Evidence) :
    favorable (review check_fd90b509d8b8_12 e) ↔ supported check_fd90b509d8b8_12 e :=
  review_iff check_fd90b509d8b8_12 e
example : tests check_fd90b509d8b8_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第四十一条（节选）　列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_1760ab9b4aa8_41 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_1760ab9b4aa8_41 (e : Evidence) :
    favorable (review check_1760ab9b4aa8_41 e) ↔ supported check_1760ab9b4aa8_41 e :=
  review_iff check_1760ab9b4aa8_41 e
example : tests check_1760ab9b4aa8_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第五十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_1760ab9b4aa8_51 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_1760ab9b4aa8_51 (e : Evidence) :
    favorable (review check_1760ab9b4aa8_51 e) ↔ supported check_1760ab9b4aa8_51 e :=
  review_iff check_1760ab9b4aa8_51 e
example : tests check_1760ab9b4aa8_51 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七十三条（节选）　省人民代表大会专门委员会、常务委员会工作机构在审查中认为省、设区的市、自治州人民政府制定的规章同宪法、法律、行政法规和本省的地方性法规相抵触，或者存在其他合法性问题的，可以向制定机关提出书面审查意见；
条件授权分支核对
-/
def check_1760ab9b4aa8_73 : Rule := ⟨"省人民代表大会专门委员会、常务委员会工作机构在审查中认为省、设区的市、自治州人民政府制定的规章同宪法、法律、行政法规和本省的地方性法规相抵触，或者存在其他合法性问题的", .caseFact, "", .permission, "向制定机关提出书面审查意见"⟩
theorem rule_1760ab9b4aa8_73 (e : Evidence) :
    favorable (review check_1760ab9b4aa8_73 e) ↔ supported check_1760ab9b4aa8_73 e :=
  review_iff check_1760ab9b4aa8_73 e
example : tests check_1760ab9b4aa8_73 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第十二条（节选）　提请省人民代表大会常务委员会任命的国家机关工作人员人选，两次未获通过的，不得再提请本届省人民代表大会常务委员会任命为同一职务。
条件禁令分支核对
-/
def check_18882679a19f_12 : Rule := ⟨"提请省人民代表大会常务委员会任命的国家机关工作人员人选，两次未获通过的", .caseFact, "", .ban, "再提请本届省人民代表大会常务委员会任命为同一职务"⟩
theorem rule_18882679a19f_12 (e : Evidence) :
    favorable (review check_18882679a19f_12 e) ↔ supported check_18882679a19f_12 e :=
  review_iff check_18882679a19f_12 e
example : tests check_18882679a19f_12 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第十七条（节选）　列入省人民代表大会常务委员会会议议程讨论、决定的重大事项，经省人民代表大会常务委员会讨论后，省人民代表大会常务委员会应当作出决定。
事后履责分支核对
-/
def check_efa39aeb7dc5_17 : Rule := ⟨"列入省人民代表大会常务委员会会议议程讨论、决定的重大事项，经省人民代表大会常务委员会讨论后", .after, "省人民代表大会常务委员会", .duty, "作出决定"⟩
theorem rule_efa39aeb7dc5_17 (e : Evidence) :
    favorable (review check_efa39aeb7dc5_17 e) ↔ supported check_efa39aeb7dc5_17 e :=
  review_iff check_efa39aeb7dc5_17 e
example : tests check_efa39aeb7dc5_17 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第三十九条（节选）　常务委员会会议审议议案和有关报告时，省人民政府或者有关部门、省监察委员会、省高级人民法院、省人民检察院应当派有关负责人员到会，听取意见，回答询问。
当时履责分支核对
-/
def check_ccd1be703674_39 : Rule := ⟨"常务委员会会议审议议案和有关报告时", .atEvent, "省人民政府或者有关部门、省监察委员会、省高级人民法院、省人民检察院", .duty, "派有关负责人员到会，听取意见，回答询问"⟩
theorem rule_ccd1be703674_39 (e : Evidence) :
    favorable (review check_ccd1be703674_39 e) ↔ supported check_ccd1be703674_39 e :=
  review_iff check_ccd1be703674_39 e
example : tests check_ccd1be703674_39 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二十三条（节选）　省人民代表大会会议期间，秘书处和有关的代表团应当为少数民族代表提供口头翻译和重要文件的民族文字译本。
期间履责分支核对
-/
def check_9e9f764b8b56_23 : Rule := ⟨"省人民代表大会会议期间", .during, "秘书处和有关的代表团", .duty, "为少数民族代表提供口头翻译和重要文件的民族文字译本"⟩
theorem rule_9e9f764b8b56_23 (e : Evidence) :
    favorable (review check_9e9f764b8b56_23 e) ↔ supported check_9e9f764b8b56_23 e :=
  review_iff check_9e9f764b8b56_23 e
example : tests check_9e9f764b8b56_23 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第五十七条（节选）　在专门委员会会议或者代表团会议上答复的，有关的专门委员会或者代表团应当将答复质询案的情况向主席团报告。
条件履责分支核对
-/
def check_9e9f764b8b56_57 : Rule := ⟨"在专门委员会会议或者代表团会议上答复的", .caseFact, "有关的专门委员会或者代表团", .duty, "将答复质询案的情况向主席团报告"⟩
theorem rule_9e9f764b8b56_57 (e : Evidence) :
    favorable (review check_9e9f764b8b56_57 e) ↔ supported check_9e9f764b8b56_57 e :=
  review_iff check_9e9f764b8b56_57 e
example : tests check_9e9f764b8b56_57 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第二十三条（节选）　人民调解委员会调解矛盾纠纷，当事人未达成调解协议的，或者当事人在调解过程中撤回申请以及自行和解的，应当终止调解。
条件履责分支核对
-/
def check_93e482a949c5_23 : Rule := ⟨"人民调解委员会调解矛盾纠纷，当事人未达成调解协议的，或者当事人在调解过程中撤回申请以及自行和解的", .caseFact, "", .duty, "终止调解"⟩
theorem rule_93e482a949c5_23 (e : Evidence) :
    favorable (review check_93e482a949c5_23 e) ↔ supported check_93e482a949c5_23 e :=
  review_iff check_93e482a949c5_23 e
example : tests check_93e482a949c5_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第三十二条（节选）　以金钱、有价证券为给付内容的调解协议，一方当事人不履行的，另一方当事人可以向人民法院申请支付令。
条件授权分支核对
-/
def check_93e482a949c5_32 : Rule := ⟨"以金钱、有价证券为给付内容的调解协议，一方当事人不履行的", .caseFact, "另一方当事人", .permission, "向人民法院申请支付令"⟩
theorem rule_93e482a949c5_32 (e : Evidence) :
    favorable (review check_93e482a949c5_32 e) ↔ supported check_93e482a949c5_32 e :=
  review_iff check_93e482a949c5_32 e
example : tests check_93e482a949c5_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第四十四条（节选）　对有价格违法行为的单位和个人，因违法行为致使消费者或其他经营者多付价款的，应当退还多付的价款；
条件履责分支核对
-/
def check_b18bf3acba7a_44 : Rule := ⟨"对有价格违法行为的单位和个人，因违法行为致使消费者或其他经营者多付价款的", .caseFact, "", .duty, "退还多付的价款"⟩
theorem rule_b18bf3acba7a_44 (e : Evidence) :
    favorable (review check_b18bf3acba7a_44 e) ↔ supported check_b18bf3acba7a_44 e :=
  review_iff check_b18bf3acba7a_44 e
example : tests check_b18bf3acba7a_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六十四条（节选）　确需实施行政强制的，应当限定在所必需的范围内，尽可能减少对市场主体正常生产经营活动的影响。
条件履责分支核对
-/
def check_09cb5b8524e2_64 : Rule := ⟨"确需实施行政强制的", .caseFact, "", .duty, "限定在所必需的范围内，尽可能减少对市场主体正常生产经营活动的影响"⟩
theorem rule_09cb5b8524e2_64 (e : Evidence) :
    favorable (review check_09cb5b8524e2_64 e) ↔ supported check_09cb5b8524e2_64 e :=
  review_iff check_09cb5b8524e2_64 e
example : tests check_09cb5b8524e2_64 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第二十一条（节选）　因城乡建设确需拆除公共文化设施或者改变其功能、用途的，有关地方人民政府在作出决定前，应当组织专家论证，并征得上一级人民政府相关主管部门同意，报上一级人民政府批准。
事前履责分支核对
-/
def check_82476df2b9e5_21 : Rule := ⟨"因城乡建设确需拆除公共文化设施或者改变其功能、用途的，有关地方人民政府在作出决定前", .before, "", .duty, "组织专家论证，并征得上一级人民政府相关主管部门同意，报上一级人民政府批准"⟩
theorem rule_82476df2b9e5_21 (e : Evidence) :
    favorable (review check_82476df2b9e5_21 e) ↔ supported check_82476df2b9e5_21 e :=
  review_iff check_82476df2b9e5_21 e
example : tests check_82476df2b9e5_21 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第十一条（节选）　新建住宅项目配套建设的养老服务设施按约定属于政府所有的，建设单位应当将设施移交至所在地的县（市、区）人民政府民政部门或者乡镇人民政府、街道办事处，并办理不动产权属转移登记。
条件履责分支核对
-/
def check_45cf83735c66_11 : Rule := ⟨"新建住宅项目配套建设的养老服务设施按约定属于政府所有的", .caseFact, "建设单位", .duty, "将设施移交至所在地的县（市、区）人民政府民政部门或者乡镇人民政府、街道办事处，并办理不动产权属转移登记"⟩
theorem rule_45cf83735c66_11 (e : Evidence) :
    favorable (review check_45cf83735c66_11 e) ↔ supported check_45cf83735c66_11 e :=
  review_iff check_45cf83735c66_11 e
example : tests check_45cf83735c66_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第四十八条（节选）　用水、用电、用气、用热，按照规定执行居民生活类价格标准，暂不具备单独计量条件的，可以采取定量、定比等方式计费。
条件授权分支核对
-/
def check_45cf83735c66_48 : Rule := ⟨"用水、用电、用气、用热，按照规定执行居民生活类价格标准，暂不具备单独计量条件的", .caseFact, "", .permission, "采取定量、定比等方式计费"⟩
theorem rule_45cf83735c66_48 (e : Evidence) :
    favorable (review check_45cf83735c66_48 e) ↔ supported check_45cf83735c66_48 e :=
  review_iff check_45cf83735c66_48 e
example : tests check_45cf83735c66_48 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第四十七条（节选）　危及人身财产安全的农业机械达到报废条件的，应当停止使用，予以报废。
条件履责分支核对
-/
def check_bd4995be051a_47 : Rule := ⟨"危及人身财产安全的农业机械达到报废条件的", .caseFact, "", .duty, "停止使用，予以报废"⟩
theorem rule_bd4995be051a_47 (e : Evidence) :
    favorable (review check_bd4995be051a_47 e) ↔ supported check_bd4995be051a_47 e :=
  review_iff check_bd4995be051a_47 e
example : tests check_bd4995be051a_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第三十八条（节选）　建设工程重载车辆确需通过农村公路特定路段的，建设单位应当合理规划行车线路，控制车辆荷载，减少对农村公路质量安全的影响。
条件履责分支核对
-/
def check_a98e25c936a4_38 : Rule := ⟨"建设工程重载车辆确需通过农村公路特定路段的", .caseFact, "建设单位", .duty, "合理规划行车线路，控制车辆荷载，减少对农村公路质量安全的影响"⟩
theorem rule_a98e25c936a4_38 (e : Evidence) :
    favorable (review check_a98e25c936a4_38 e) ↔ supported check_a98e25c936a4_38 e :=
  review_iff check_a98e25c936a4_38 e
example : tests check_a98e25c936a4_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第二十七条（节选）　农村集体经济组织的名称、住所、法定代表人等登记事项发生变更的，应当按照规定向登记机关申请变更登记，并提交《农村集体经济组织事项变更申请表》、成员大会或者成员代表大会作出的变更决议、修改后的组织章程、乡镇人民政府（街道办事处）批复的文件等材料。
条件履责分支核对
-/
def check_54a20cbc41e7_27 : Rule := ⟨"农村集体经济组织的名称、住所、法定代表人等登记事项发生变更的", .caseFact, "", .duty, "按照规定向登记机关申请变更登记，并提交《农村集体经济组织事项变更申请表》、成员大会或者成员代表大会作出的变更决议、修改后的组织章程、乡镇人民政府（街道办事处）批复的文件等材料"⟩
theorem rule_54a20cbc41e7_27 (e : Evidence) :
    favorable (review check_54a20cbc41e7_27 e) ↔ supported check_54a20cbc41e7_27 e :=
  review_iff check_54a20cbc41e7_27 e
example : tests check_54a20cbc41e7_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第四十七条（节选）　农村集体经济组织认为其他单位或者个人侵害本集体经济组织合法权益的，或者农村集体经济组织成员及其利害关系人认为农村集体经济组织侵害其合法权益的，可以向地方各级人民政府及其有关主管部门举报投诉或者依法提起诉讼。
条件授权分支核对
-/
def check_54a20cbc41e7_47 : Rule := ⟨"农村集体经济组织认为其他单位或者个人侵害本集体经济组织合法权益的，或者农村集体经济组织成员及其利害关系人认为农村集体经济组织侵害其合法权益的", .caseFact, "", .permission, "向地方各级人民政府及其有关主管部门举报投诉或者依法提起诉讼"⟩
theorem rule_54a20cbc41e7_47 (e : Evidence) :
    favorable (review check_54a20cbc41e7_47 e) ↔ supported check_54a20cbc41e7_47 e :=
  review_iff check_54a20cbc41e7_47 e
example : tests check_54a20cbc41e7_47 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第二十六条（节选）　监督检查部门发现国家机关、相关单位及其工作人员支持、包庇、参与不正当竞争行为的，可以通报该机关、单位，同时抄告该机关、单位的上级或者主管部门。
条件授权分支核对
-/
def check_4b3d5bda42de_26 : Rule := ⟨"监督检查部门发现国家机关、相关单位及其工作人员支持、包庇、参与不正当竞争行为的", .caseFact, "", .permission, "通报该机关、单位，同时抄告该机关、单位的上级或者主管部门"⟩
theorem rule_4b3d5bda42de_26 (e : Evidence) :
    favorable (review check_4b3d5bda42de_26 e) ↔ supported check_4b3d5bda42de_26 e :=
  review_iff check_4b3d5bda42de_26 e
example : tests check_4b3d5bda42de_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第二十条（节选）　古树名木日常养护责任人发生变更的，应当按照本条例相关规定重新签订日常养护责任书。
条件履责分支核对
-/
def check_b4d576b45b1a_20 : Rule := ⟨"古树名木日常养护责任人发生变更的", .caseFact, "", .duty, "按照本条例相关规定重新签订日常养护责任书"⟩
theorem rule_b4d576b45b1a_20 (e : Evidence) :
    favorable (review check_b4d576b45b1a_20 e) ↔ supported check_b4d576b45b1a_20 e :=
  review_iff check_b4d576b45b1a_20 e
example : tests check_b4d576b45b1a_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第三十四条（节选）　古树名木保护措施影响文物保护的，古树名木主管部门应当与文物行政部门协商，采取相应保护措施。
条件履责分支核对
-/
def check_b4d576b45b1a_34 : Rule := ⟨"古树名木保护措施影响文物保护的", .caseFact, "古树名木主管部门", .duty, "与文物行政部门协商，采取相应保护措施"⟩
theorem rule_b4d576b45b1a_34 (e : Evidence) :
    favorable (review check_b4d576b45b1a_34 e) ↔ supported check_b4d576b45b1a_34 e :=
  review_iff check_b4d576b45b1a_34 e
example : tests check_b4d576b45b1a_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第四十五条（节选）　当事人对鉴定意见有异议的，应当依法通过申请司法鉴定人出庭作证，或者通过申请补充鉴定、重新鉴定等法定途径解决。
条件履责分支核对
-/
def check_7268988f6dfc_45 : Rule := ⟨"当事人对鉴定意见有异议的", .caseFact, "", .duty, "依法通过申请司法鉴定人出庭作证，或者通过申请补充鉴定、重新鉴定等法定途径解决"⟩
theorem rule_7268988f6dfc_45 (e : Evidence) :
    favorable (review check_7268988f6dfc_45 e) ↔ supported check_7268988f6dfc_45 e :=
  review_iff check_7268988f6dfc_45 e
example : tests check_7268988f6dfc_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第十二条（节选）　规范性文件有效期届满拟继续实施的，制定机关应当在有效期届满前重新发布，并依照本条例第九条、第十条的规定报送备案。
条件履责分支核对
-/
def check_7247cfc6f78e_12 : Rule := ⟨"规范性文件有效期届满拟继续实施的", .caseFact, "制定机关", .duty, "在有效期届满前重新发布，并依照本条例第九条、第十条的规定报送备案"⟩
theorem rule_7247cfc6f78e_12 (e : Evidence) :
    favorable (review check_7247cfc6f78e_12 e) ↔ supported check_7247cfc6f78e_12 e :=
  review_iff check_7247cfc6f78e_12 e
example : tests check_7247cfc6f78e_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第二十五条（节选）　对规范性文件进行审查，发现规范性文件存在与党中央重大决策部署不相符或者与国家重大改革方向不一致问题的，应当提出意见。
条件履责分支核对
-/
def check_7247cfc6f78e_25 : Rule := ⟨"对规范性文件进行审查，发现规范性文件存在与党中央重大决策部署不相符或者与国家重大改革方向不一致问题的", .caseFact, "", .duty, "提出意见"⟩
theorem rule_7247cfc6f78e_25 (e : Evidence) :
    favorable (review check_7247cfc6f78e_25 e) ↔ supported check_7247cfc6f78e_25 e :=
  review_iff check_7247cfc6f78e_25 e
example : tests check_7247cfc6f78e_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第三十五条（节选）　备案审查工作机构、相关专工委对规范性文件进行审查，存在较大意见分歧的，应当进行沟通研究。
条件履责分支核对
-/
def check_7247cfc6f78e_35 : Rule := ⟨"备案审查工作机构、相关专工委对规范性文件进行审查，存在较大意见分歧的", .caseFact, "", .duty, "进行沟通研究"⟩
theorem rule_7247cfc6f78e_35 (e : Evidence) :
    favorable (review check_7247cfc6f78e_35 e) ↔ supported check_7247cfc6f78e_35 e :=
  review_iff check_7247cfc6f78e_35 e
example : tests check_7247cfc6f78e_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第五十条（节选）　不具备外引条件的，应当通过农田灌溉、植树、造林等方式回用，或者排入人工湿地进行二次处理。
条件履责分支核对
-/
def check_2776517efd7d_50 : Rule := ⟨"不具备外引条件的", .caseFact, "", .duty, "通过农田灌溉、植树、造林等方式回用，或者排入人工湿地进行二次处理"⟩
theorem rule_2776517efd7d_50 (e : Evidence) :
    favorable (review check_2776517efd7d_50 e) ↔ supported check_2776517efd7d_50 e :=
  review_iff check_2776517efd7d_50 e
example : tests check_2776517efd7d_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第二十九条（节选）　在评标过程中，评标委员会发现投标人的报价明显低于其他投标报价或者在设有标底时明显低于标底，不能作出合理说明并提供相关证明材料的，评标委员会可以认定其报价低于成本，投标无效。
条件授权分支核对
-/
def check_14484e8f536d_29 : Rule := ⟨"在评标过程中，评标委员会发现投标人的报价明显低于其他投标报价或者在设有标底时明显低于标底，不能作出合理说明并提供相关证明材料的", .caseFact, "评标委员会", .permission, "认定其报价低于成本，投标无效"⟩
theorem rule_14484e8f536d_29 (e : Evidence) :
    favorable (review check_14484e8f536d_29 e) ↔ supported check_14484e8f536d_29 e :=
  review_iff check_14484e8f536d_29 e
example : tests check_14484e8f536d_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第三十一条（节选）　经评估专家委员会鉴定，评估报告不存在技术问题的，应当维持评估报告；
条件履责分支核对
-/
def check_22082081f069_31 : Rule := ⟨"经评估专家委员会鉴定，评估报告不存在技术问题的", .caseFact, "", .duty, "维持评估报告"⟩
theorem rule_22082081f069_31 (e : Evidence) :
    favorable (review check_22082081f069_31 e) ↔ supported check_22082081f069_31 e :=
  review_iff check_22082081f069_31 e
example : tests check_22082081f069_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第三十六条（节选）　征收住宅，被征收人、公租房承租人符合城镇住房保障条件的，作出房屋征收决定的市、县级人民政府应当依据城镇住房保障相关法律、法规规定和被征收人实际分类实施住房保障。
条件履责分支核对
-/
def check_22082081f069_36 : Rule := ⟨"征收住宅，被征收人、公租房承租人符合城镇住房保障条件的", .caseFact, "作出房屋征收决定的市、县级人民政府", .duty, "依据城镇住房保障相关法律、法规规定和被征收人实际分类实施住房保障"⟩
theorem rule_22082081f069_36 (e : Evidence) :
    favorable (review check_22082081f069_36 e) ↔ supported check_22082081f069_36 e :=
  review_iff check_22082081f069_36 e
example : tests check_22082081f069_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第五十三条（节选）　土壤污染责任人不明确或者存在争议的，应当综合考虑污染地块历史使用情况、污染行为、污染贡献等因素，农用地由所在地农业农村、林业草原主管部门会同生态环境、自然资源主管部门组织认定，建设用地由所在地生态环境主管部门会同自然资源主管部门组织认定。
条件履责分支核对
-/
def check_bc2c28dcaf05_53 : Rule := ⟨"土壤污染责任人不明确或者存在争议的", .caseFact, "", .duty, "综合考虑污染地块历史使用情况、污染行为、污染贡献等因素，农用地由所在地农业农村、林业草原主管部门会同生态环境、自然资源主管部门组织认定，建设用地由所在地生态环境主管部门会同自然资源主管部门组织认定"⟩
theorem rule_bc2c28dcaf05_53 (e : Evidence) :
    favorable (review check_bc2c28dcaf05_53 e) ↔ supported check_bc2c28dcaf05_53 e :=
  review_iff check_bc2c28dcaf05_53 e
example : tests check_bc2c28dcaf05_53 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第三十三条（节选）　严格控制通过切削山坡建设农村住房，确因选址困难需切削山坡的，应当在乡镇人民政府（街道办事处）的指导下，按照有关技术规范做好边坡防护，确保安全。
条件履责分支核对
-/
def check_8e7ec063d542_33 : Rule := ⟨"严格控制通过切削山坡建设农村住房，确因选址困难需切削山坡的", .caseFact, "", .duty, "在乡镇人民政府（街道办事处）的指导下，按照有关技术规范做好边坡防护，确保安全"⟩
theorem rule_8e7ec063d542_33 (e : Evidence) :
    favorable (review check_8e7ec063d542_33 e) ↔ supported check_8e7ec063d542_33 e :=
  review_iff check_8e7ec063d542_33 e
example : tests check_8e7ec063d542_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第四十三条（节选）　对受地质灾害威胁严重的区域，经评估不宜采取工程治理措施的，县级以上地方人民政府应当在尊重群众意愿和风俗习惯的基础上，实施村（居）民避险搬迁。
条件履责分支核对
-/
def check_8e7ec063d542_43 : Rule := ⟨"对受地质灾害威胁严重的区域，经评估不宜采取工程治理措施的", .caseFact, "县级以上地方人民政府", .duty, "在尊重群众意愿和风俗习惯的基础上，实施村（居）民避险搬迁"⟩
theorem rule_8e7ec063d542_43 (e : Evidence) :
    favorable (review check_8e7ec063d542_43 e) ↔ supported check_8e7ec063d542_43 e :=
  review_iff check_8e7ec063d542_43 e
example : tests check_8e7ec063d542_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第五十二条（节选）　在乡、村规划区内国有土地上，按照国家和省规定需要有关部门批准、核准的建设项目，以划拨方式取得国有建设用地使用权的，建设单位应当按照本条例第四十条和第四十二条的规定，办理选址意见书和建设用地规划许可证；
条件履责分支核对
-/
def check_8797dac80494_52 : Rule := ⟨"在乡、村规划区内国有土地上，按照国家和省规定需要有关部门批准、核准的建设项目，以划拨方式取得国有建设用地使用权的", .caseFact, "建设单位", .duty, "按照本条例第四十条和第四十二条的规定，办理选址意见书和建设用地规划许可证"⟩
theorem rule_8797dac80494_52 (e : Evidence) :
    favorable (review check_8797dac80494_52 e) ↔ supported check_8797dac80494_52 e :=
  review_iff check_8797dac80494_52 e
example : tests check_8797dac80494_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第七十三条（节选）　居民委员会、村民委员会和物业服务企业发现本区域内违法建设行为的，应当予以劝阻，并及时向城乡规划主管部门或者镇、乡人民政府报告。
条件履责分支核对
-/
def check_8797dac80494_73 : Rule := ⟨"居民委员会、村民委员会和物业服务企业发现本区域内违法建设行为的", .caseFact, "", .duty, "予以劝阻，并及时向城乡规划主管部门或者镇、乡人民政府报告"⟩
theorem rule_8797dac80494_73 (e : Evidence) :
    favorable (review check_8797dac80494_73 e) ↔ supported check_8797dac80494_73 e :=
  review_iff check_8797dac80494_73 e
example : tests check_8797dac80494_73 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二十条（节选）　工程建设项目的附属园林绿化工程设计，按照基本建设程序审批时，必须有城市人民政府城市园林绿化行政主管部门参加审查。
当时履责分支核对
-/
def check_69c6da57150c_20 : Rule := ⟨"工程建设项目的附属园林绿化工程设计，按照基本建设程序审批时", .atEvent, "", .duty, "有城市人民政府城市园林绿化行政主管部门参加审查"⟩
theorem rule_69c6da57150c_20 (e : Evidence) :
    favorable (review check_69c6da57150c_20 e) ↔ supported check_69c6da57150c_20 e :=
  review_iff check_69c6da57150c_20 e
example : tests check_69c6da57150c_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第三十一条（节选）　如果票数相等，不能确定当选人时，应当就票数相等的再次投票，以得票多的当选。
当时履责分支核对
-/
def check_460ad363fe79_31 : Rule := ⟨"如果票数相等，不能确定当选人时", .atEvent, "", .duty, "就票数相等的再次投票，以得票多的当选"⟩
theorem rule_460ad363fe79_31 (e : Evidence) :
    favorable (review check_460ad363fe79_31 e) ↔ supported check_460ad363fe79_31 e :=
  review_iff check_460ad363fe79_31 e
example : tests check_460ad363fe79_31 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第二十三条（节选）　移民安置规划审核批复后，大型水利水电工程项目两年内、中型水利水电工程项目一年内末核准的，在项目核准启动实施移民安置工作前，项目法人或者项目主管部门应当组织重新编制移民安置规划，按照程序报批。
事前履责分支核对
-/
def check_eec87d4dc73c_23 : Rule := ⟨"移民安置规划审核批复后，大型水利水电工程项目两年内、中型水利水电工程项目一年内末核准的，在项目核准启动实施移民安置工作前", .before, "项目法人或者项目主管部门", .duty, "组织重新编制移民安置规划，按照程序报批"⟩
theorem rule_eec87d4dc73c_23 (e : Evidence) :
    favorable (review check_eec87d4dc73c_23 e) ↔ supported check_eec87d4dc73c_23 e :=
  review_iff check_eec87d4dc73c_23 e
example : tests check_eec87d4dc73c_23 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第二十六条（节选）　需要先移民后建设的项目，移民安置规划审核后，工程项目核准前，项目法人可以报省人民政府发展改革行政主管部门核准，会同项目所在地人民政府启动先移民后建设项目移民安置相关工作。
事前授权分支核对
-/
def check_eec87d4dc73c_26 : Rule := ⟨"需要先移民后建设的项目，移民安置规划审核后，工程项目核准前", .before, "项目法人", .permission, "报省人民政府发展改革行政主管部门核准，会同项目所在地人民政府启动先移民后建设项目移民安置相关工作"⟩
theorem rule_eec87d4dc73c_26 (e : Evidence) :
    favorable (review check_eec87d4dc73c_26 e) ↔ supported check_eec87d4dc73c_26 e :=
  review_iff check_eec87d4dc73c_26 e
example : tests check_eec87d4dc73c_26 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二十六条（节选）　依照本条例第十六条规定，在天然林保护范围内采伐林木的，必须依法办理林木采伐许可证，实施低强度择伐，并采取防止水土流失的措施。
条件履责分支核对
-/
def check_0b15e21c1158_26 : Rule := ⟨"依照本条例第十六条规定，在天然林保护范围内采伐林木的", .caseFact, "", .duty, "依法办理林木采伐许可证，实施低强度择伐，并采取防止水土流失的措施"⟩
theorem rule_0b15e21c1158_26 (e : Evidence) :
    favorable (review check_0b15e21c1158_26 e) ↔ supported check_0b15e21c1158_26 e :=
  review_iff check_0b15e21c1158_26 e
example : tests check_0b15e21c1158_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第三十条（节选）　符合法人条件的宗教活动场所，经宗教团体同意，并报县级人民政府宗教事务部门审查同意后，可以到县级人民政府民政部门办理法人登记。
事后授权分支核对
-/
def check_41b71eea06fb_30 : Rule := ⟨"符合法人条件的宗教活动场所，经宗教团体同意，并报县级人民政府宗教事务部门审查同意后", .after, "", .permission, "到县级人民政府民政部门办理法人登记"⟩
theorem rule_41b71eea06fb_30 (e : Evidence) :
    favorable (review check_41b71eea06fb_30 e) ↔ supported check_41b71eea06fb_30 e :=
  review_iff check_41b71eea06fb_30 e
example : tests check_41b71eea06fb_30 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第六十九条（节选）　外国人在寺观教堂或者临时地点集体进行宗教活动时，应当由县级以上地方人民政府宗教事务部门负责管理，按照国家相关规定办理。
当时履责分支核对
-/
def check_41b71eea06fb_69 : Rule := ⟨"外国人在寺观教堂或者临时地点集体进行宗教活动时", .atEvent, "", .duty, "由县级以上地方人民政府宗教事务部门负责管理，按照国家相关规定办理"⟩
theorem rule_41b71eea06fb_69 (e : Evidence) :
    favorable (review check_41b71eea06fb_69 e) ↔ supported check_41b71eea06fb_69 e :=
  review_iff check_41b71eea06fb_69 e
example : tests check_41b71eea06fb_69 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第七十条（节选）　国家机关、企业事业单位以及社会团体在进行对外经贸、文化、教育、卫生、体育及其他交往活动中，涉及宗教事务时，应当接受县级以上地方人民政府宗教事务部门的监督检查。
当时履责分支核对
-/
def check_41b71eea06fb_70 : Rule := ⟨"国家机关、企业事业单位以及社会团体在进行对外经贸、文化、教育、卫生、体育及其他交往活动中，涉及宗教事务时", .atEvent, "", .duty, "接受县级以上地方人民政府宗教事务部门的监督检查"⟩
theorem rule_41b71eea06fb_70 (e : Evidence) :
    favorable (review check_41b71eea06fb_70 e) ↔ supported check_41b71eea06fb_70 e :=
  review_iff check_41b71eea06fb_70 e
example : tests check_41b71eea06fb_70 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第三十五条（节选）　用人单位违反《中华人民共和国劳动合同法》等法律法规规定，工伤职工提出解除劳动合同的，用人单位应当全额支付一次性伤残就业补助金。
条件履责分支核对
-/
def check_0b3ea3538ae3_35 : Rule := ⟨"用人单位违反《中华人民共和国劳动合同法》等法律法规规定，工伤职工提出解除劳动合同的", .caseFact, "用人单位", .duty, "全额支付一次性伤残就业补助金"⟩
theorem rule_0b3ea3538ae3_35 (e : Evidence) :
    favorable (review check_0b3ea3538ae3_35 e) ↔ supported check_0b3ea3538ae3_35 e :=
  review_iff check_0b3ea3538ae3_35 e
example : tests check_0b3ea3538ae3_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第十三条（节选）　建设单位在取得建设工程施工许可证后因故不能按期开工需要申请延期的，或者在建工程中止施工、恢复施工的，应当依法执行相关管理规定。
条件履责分支核对
-/
def check_c7d575a98049_13 : Rule := ⟨"建设单位在取得建设工程施工许可证后因故不能按期开工需要申请延期的，或者在建工程中止施工、恢复施工的", .caseFact, "", .duty, "依法执行相关管理规定"⟩
theorem rule_c7d575a98049_13 (e : Evidence) :
    favorable (review check_c7d575a98049_13 e) ↔ supported check_c7d575a98049_13 e :=
  review_iff check_c7d575a98049_13 e
example : tests check_c7d575a98049_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第二十一条（节选）　志愿服务活动的组织者在招募志愿者时，应当尊重志愿者本人的意愿，根据其年龄、智力、体力、技能、时间等条件，安排从事相应的志愿服务活动。
当时履责分支核对
-/
def check_1daca8618902_21 : Rule := ⟨"志愿服务活动的组织者在招募志愿者时", .atEvent, "", .duty, "尊重志愿者本人的意愿，根据其年龄、智力、体力、技能、时间等条件，安排从事相应的志愿服务活动"⟩
theorem rule_1daca8618902_21 (e : Evidence) :
    favorable (review check_1daca8618902_21 e) ↔ supported check_1daca8618902_21 e :=
  review_iff check_1daca8618902_21 e
example : tests check_1daca8618902_21 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第七十七条（节选）　俱乐部、车友会、教育机构、培训中介机构以及其他召集旅游者的法人、非法人组织和自然人，未取得旅行社业务经营许可的，不得从事旅行社业务。
条件禁令分支核对
-/
def check_c49cfdfca5ba_77 : Rule := ⟨"俱乐部、车友会、教育机构、培训中介机构以及其他召集旅游者的法人、非法人组织和自然人，未取得旅行社业务经营许可的", .caseFact, "", .ban, "从事旅行社业务"⟩
theorem rule_c49cfdfca5ba_77 (e : Evidence) :
    favorable (review check_c49cfdfca5ba_77 e) ↔ supported check_c49cfdfca5ba_77 e :=
  review_iff check_c49cfdfca5ba_77 e
example : tests check_c49cfdfca5ba_77 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第九十条（节选）　对具有法定情形，需要为未成年人指定监护人的，居民委员会、村民委员会、民政部门或者人民法院应当依法尊重未成年人的意愿，按照最有利于未成年人的原则，在依法具有监护资格的人中指定监护人。
条件履责分支核对
-/
def check_fc14fff78fca_90 : Rule := ⟨"对具有法定情形，需要为未成年人指定监护人的", .caseFact, "居民委员会、村民委员会、民政部门或者人民法院", .duty, "依法尊重未成年人的意愿，按照最有利于未成年人的原则，在依法具有监护资格的人中指定监护人"⟩
theorem rule_fc14fff78fca_90 (e : Evidence) :
    favorable (review check_fc14fff78fca_90 e) ↔ supported check_fc14fff78fca_90 e :=
  review_iff check_fc14fff78fca_90 e
example : tests check_fc14fff78fca_90 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第二十四条（节选）　村务公开监督小组成员对村务公开监督不力或者连续3个月以上不履行职责的，村民会议或者村民代表会议应当终止其职务。
条件履责分支核对
-/
def check_818dbe345820_24 : Rule := ⟨"村务公开监督小组成员对村务公开监督不力或者连续3个月以上不履行职责的", .caseFact, "村民会议或者村民代表会议", .duty, "终止其职务"⟩
theorem rule_818dbe345820_24 (e : Evidence) :
    favorable (review check_818dbe345820_24 e) ↔ supported check_818dbe345820_24 e :=
  review_iff check_818dbe345820_24 e
example : tests check_818dbe345820_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第三十三条（节选）　如果票数相等，不能确定当选人时，应当就票数相等的再次投票，以得票多的当选。
当时履责分支核对
-/
def check_68b2532774be_33 : Rule := ⟨"如果票数相等，不能确定当选人时", .atEvent, "", .duty, "就票数相等的再次投票，以得票多的当选"⟩
theorem rule_68b2532774be_33 (e : Evidence) :
    favorable (review check_68b2532774be_33 e) ↔ supported check_68b2532774be_33 e :=
  review_iff check_68b2532774be_33 e
example : tests check_68b2532774be_33 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第十九条（节选）　申请政府资助的发展项目或者高新技术项目，有国际标准、国外先进标准的，应当采用国际标准、国外先进标准。
条件履责分支核对
-/
def check_69bcf05b0150_19 : Rule := ⟨"申请政府资助的发展项目或者高新技术项目，有国际标准、国外先进标准的", .caseFact, "", .duty, "采用国际标准、国外先进标准"⟩
theorem rule_69bcf05b0150_19 (e : Evidence) :
    favorable (review check_69bcf05b0150_19 e) ↔ supported check_69bcf05b0150_19 e :=
  review_iff check_69bcf05b0150_19 e
example : tests check_69bcf05b0150_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三十九条（节选）　水电站、水库管理单位或者其他调水作业单位未及时发布水情信息，导致人员伤亡和船舶设施损毁的，应当依法予以赔偿或者补偿。
条件履责分支核对
-/
def check_034771c40f9d_39 : Rule := ⟨"水电站、水库管理单位或者其他调水作业单位未及时发布水情信息，导致人员伤亡和船舶设施损毁的", .caseFact, "", .duty, "依法予以赔偿或者补偿"⟩
theorem rule_034771c40f9d_39 (e : Evidence) :
    favorable (review check_034771c40f9d_39 e) ↔ supported check_034771c40f9d_39 e :=
  review_iff check_034771c40f9d_39 e
example : tests check_034771c40f9d_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四十三条（节选）　取水许可证有效期限内，取水量、取水用途、取水水源、供水范围等取水许可规定条件发生较大变更的，取水单位或者个人应当重新提出取水申请。
条件履责分支核对
-/
def check_f870708159c4_43 : Rule := ⟨"取水许可证有效期限内，取水量、取水用途、取水水源、供水范围等取水许可规定条件发生较大变更的", .caseFact, "取水单位或者个人", .duty, "重新提出取水申请"⟩
theorem rule_f870708159c4_43 (e : Evidence) :
    favorable (review check_f870708159c4_43 e) ↔ supported check_f870708159c4_43 e :=
  review_iff check_f870708159c4_43 e
example : tests check_f870708159c4_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第四十一条（节选）　县级以上地方人民政府水行政主管部门在查处违法河道采砂行为时，发现违法行为涉嫌犯罪的，应当移送司法机关。
条件履责分支核对
-/
def check_eed328498255_41 : Rule := ⟨"县级以上地方人民政府水行政主管部门在查处违法河道采砂行为时，发现违法行为涉嫌犯罪的", .caseFact, "", .duty, "移送司法机关"⟩
theorem rule_eed328498255_41 (e : Evidence) :
    favorable (review check_eed328498255_41 e) ↔ supported check_eed328498255_41 e :=
  review_iff check_eed328498255_41 e
example : tests check_eed328498255_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第五十八条（节选）　省、自治州、县人民政府及其有关部门在编制涉及泸沽湖保护的相关规划时，应当加强与云南省同级人民政府及其有关部门的沟通，做好相关规划目标的协调统一和规划措施的相互衔接。
当时履责分支核对
-/
def check_1c156a77d699_58 : Rule := ⟨"省、自治州、县人民政府及其有关部门在编制涉及泸沽湖保护的相关规划时", .atEvent, "", .duty, "加强与云南省同级人民政府及其有关部门的沟通，做好相关规划目标的协调统一和规划措施的相互衔接"⟩
theorem rule_1c156a77d699_58 (e : Evidence) :
    favorable (review check_1c156a77d699_58 e) ↔ supported check_1c156a77d699_58 e :=
  review_iff check_1c156a77d699_58 e
example : tests check_1c156a77d699_58 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第五条（节选）　因建设、城市规划和科学研究的需要，中小城市和本省大型重点工程建设项目确需建立相对独立的平面坐标系统的，应当与国家坐标系统相联系，并报省人民政府测绘地理信息主管部门批准。
条件履责分支核对
-/
def check_1e26ca2df728_5 : Rule := ⟨"因建设、城市规划和科学研究的需要，中小城市和本省大型重点工程建设项目确需建立相对独立的平面坐标系统的", .caseFact, "", .duty, "与国家坐标系统相联系，并报省人民政府测绘地理信息主管部门批准"⟩
theorem rule_1e26ca2df728_5 (e : Evidence) :
    favorable (review check_1e26ca2df728_5 e) ↔ supported check_1e26ca2df728_5 e :=
  review_iff check_1e26ca2df728_5 e
example : tests check_1e26ca2df728_5 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第十一条（节选）　确实无法避开，需要拆迁永久性测量标志或者使永久性测量标志失去效能的，工程建设单位应当依法办理批准手续，迁建工作在当地人民政府测绘地理信息主管部门的监督下进行。
条件履责分支核对
-/
def check_1e26ca2df728_11 : Rule := ⟨"确实无法避开，需要拆迁永久性测量标志或者使永久性测量标志失去效能的", .caseFact, "工程建设单位", .duty, "依法办理批准手续，迁建工作在当地人民政府测绘地理信息主管部门的监督下进行"⟩
theorem rule_1e26ca2df728_11 (e : Evidence) :
    favorable (review check_1e26ca2df728_11 e) ↔ supported check_1e26ca2df728_11 e :=
  review_iff check_1e26ca2df728_11 e
example : tests check_1e26ca2df728_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第二十六条（节选）　不符合质量要求的，应当根据消费者的要求退还费用，或者免费重新拍摄、冲印。
条件履责分支核对
-/
def check_4ba3cd5029e6_26 : Rule := ⟨"不符合质量要求的", .caseFact, "", .duty, "根据消费者的要求退还费用，或者免费重新拍摄、冲印"⟩
theorem rule_4ba3cd5029e6_26 (e : Evidence) :
    favorable (review check_4ba3cd5029e6_26 e) ↔ supported check_4ba3cd5029e6_26 e :=
  review_iff check_4ba3cd5029e6_26 e
example : tests check_4ba3cd5029e6_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第五十四条（节选）　无故拖延或者拒不答复的，保护消费者权益委员会可以向其上级或者主管机关反映，要求答复。
条件授权分支核对
-/
def check_4ba3cd5029e6_54 : Rule := ⟨"无故拖延或者拒不答复的", .caseFact, "保护消费者权益委员会", .permission, "向其上级或者主管机关反映，要求答复"⟩
theorem rule_4ba3cd5029e6_54 (e : Evidence) :
    favorable (review check_4ba3cd5029e6_54 e) ↔ supported check_4ba3cd5029e6_54 e :=
  review_iff check_4ba3cd5029e6_54 e
example : tests check_4ba3cd5029e6_54 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第十条（节选）　安全控制区域内的建设项目，未取得涉及国家安全事项的建设项目许可的，不得开工建设。
条件禁令分支核对
-/
def check_728a3ac85c09_10 : Rule := ⟨"安全控制区域内的建设项目，未取得涉及国家安全事项的建设项目许可的", .caseFact, "", .ban, "开工建设"⟩
theorem rule_728a3ac85c09_10 (e : Evidence) :
    favorable (review check_728a3ac85c09_10 e) ↔ supported check_728a3ac85c09_10 e :=
  review_iff check_728a3ac85c09_10 e
example : tests check_728a3ac85c09_10 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第十四条（节选）　价格鉴证机构受理价格鉴证后，应当指定两名以上价格鉴证人员，依法开展价格鉴证工作。
事后履责分支核对
-/
def check_c5d6f5f885ee_14 : Rule := ⟨"价格鉴证机构受理价格鉴证后", .after, "", .duty, "指定两名以上价格鉴证人员，依法开展价格鉴证工作"⟩
theorem rule_c5d6f5f885ee_14 (e : Evidence) :
    favorable (review check_c5d6f5f885ee_14 e) ↔ supported check_c5d6f5f885ee_14 e :=
  review_iff check_c5d6f5f885ee_14 e
example : tests check_c5d6f5f885ee_14 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第十二条（节选）　港口建设项目完工后，应当进行交工验收，按照国家有关规定进行试运行，并在试运行前向港口行政管理部门备案。
事后履责分支核对
-/
def check_23adc7135764_12 : Rule := ⟨"港口建设项目完工后", .after, "", .duty, "进行交工验收，按照国家有关规定进行试运行，并在试运行前向港口行政管理部门备案"⟩
theorem rule_23adc7135764_12 (e : Evidence) :
    favorable (review check_23adc7135764_12 e) ↔ supported check_23adc7135764_12 e :=
  review_iff check_23adc7135764_12 e
example : tests check_23adc7135764_12 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第二十九条（节选）　港口水域内的沉船、沉物、漂浮物可能影响港口安全或者有碍通航安全的，其所有人或者责任人必须按规定设置标志，向所在地的港口行政管理部门、海事管理机构报告，并在限定时间内打捞清除。
条件履责分支核对
-/
def check_23adc7135764_29 : Rule := ⟨"港口水域内的沉船、沉物、漂浮物可能影响港口安全或者有碍通航安全的", .caseFact, "其所有人或者责任人", .duty, "按规定设置标志，向所在地的港口行政管理部门、海事管理机构报告，并在限定时间内打捞清除"⟩
theorem rule_23adc7135764_29 (e : Evidence) :
    favorable (review check_23adc7135764_29 e) ↔ supported check_23adc7135764_29 e :=
  review_iff check_23adc7135764_29 e
example : tests check_23adc7135764_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第三十三条（节选）　因生态保护等公共利益需要，造成湿地所有者或者使用者合法权益损害的，县级以上地方人民政府应当依法给予补偿。
条件履责分支核对
-/
def check_885e8e373a45_33 : Rule := ⟨"因生态保护等公共利益需要，造成湿地所有者或者使用者合法权益损害的", .caseFact, "县级以上地方人民政府", .duty, "依法给予补偿"⟩
theorem rule_885e8e373a45_33 (e : Evidence) :
    favorable (review check_885e8e373a45_33 e) ↔ supported check_885e8e373a45_33 e :=
  review_iff check_885e8e373a45_33 e
example : tests check_885e8e373a45_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第二十四条（节选）　管道燃气经营依法采取特许经营模式的，县级以上地方人民政府应当按照公开、公平、公正的原则，通过公开招标的方式，依法确定新建管道燃气特许经营者。
条件履责分支核对
-/
def check_ce5c5d4d2554_24 : Rule := ⟨"管道燃气经营依法采取特许经营模式的", .caseFact, "县级以上地方人民政府", .duty, "按照公开、公平、公正的原则，通过公开招标的方式，依法确定新建管道燃气特许经营者"⟩
theorem rule_ce5c5d4d2554_24 (e : Evidence) :
    favorable (review check_ce5c5d4d2554_24 e) ↔ supported check_ce5c5d4d2554_24 e :=
  review_iff check_ce5c5d4d2554_24 e
example : tests check_ce5c5d4d2554_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第五十五条（节选）　建设单位在房屋销售前，应当参照省人民政府住房城乡建设主管部门制作的示范文本，制定临时管理规约和前期物业服务合同，向县（市、区）人民政府住房城乡建设主管部门备案。
事前履责分支核对
-/
def check_c3961b007c34_55 : Rule := ⟨"建设单位在房屋销售前", .before, "", .duty, "参照省人民政府住房城乡建设主管部门制作的示范文本，制定临时管理规约和前期物业服务合同，向县（市、区）人民政府住房城乡建设主管部门备案"⟩
theorem rule_c3961b007c34_55 (e : Evidence) :
    favorable (review check_c3961b007c34_55 e) ↔ supported check_c3961b007c34_55 e :=
  review_iff check_c3961b007c34_55 e
example : tests check_c3961b007c34_55 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第七十八条（节选）　业主装饰装修房屋的，应当事先告知物业服务人，遵守物业服务人提示的合理注意事项，并配合其进行必要的现场检查。
条件履责分支核对
-/
def check_c3961b007c34_78 : Rule := ⟨"业主装饰装修房屋的", .caseFact, "", .duty, "事先告知物业服务人，遵守物业服务人提示的合理注意事项，并配合其进行必要的现场检查"⟩
theorem rule_c3961b007c34_78 (e : Evidence) :
    favorable (review check_c3961b007c34_78 e) ↔ supported check_c3961b007c34_78 e :=
  review_iff check_c3961b007c34_78 e
example : tests check_c3961b007c34_78 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第二十九条（节选）　现代农业园区内经营主体使用集体资产的，应当与农村集体经济组织签订协议，明确使用管理职责权限和收益分配方式，接受群众监督。
条件履责分支核对
-/
def check_2bb447e90871_29 : Rule := ⟨"现代农业园区内经营主体使用集体资产的", .caseFact, "", .duty, "与农村集体经济组织签订协议，明确使用管理职责权限和收益分配方式，接受群众监督"⟩
theorem rule_2bb447e90871_29 (e : Evidence) :
    favorable (review check_2bb447e90871_29 e) ↔ supported check_2bb447e90871_29 e :=
  review_iff check_2bb447e90871_29 e
example : tests check_2bb447e90871_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第二十三条（节选）　下级生态环境主管部门的生态环境影响评价审批行为发生重大失误或者因监管失职引发重大污染事故的，上级生态环境主管部门可以停止该级生态环境主管部门的生态环境影响评价审批工作，直接受理审批。
条件授权分支核对
-/
def check_138321ee86d2_23 : Rule := ⟨"下级生态环境主管部门的生态环境影响评价审批行为发生重大失误或者因监管失职引发重大污染事故的", .caseFact, "上级生态环境主管部门", .permission, "停止该级生态环境主管部门的生态环境影响评价审批工作，直接受理审批"⟩
theorem rule_138321ee86d2_23 (e : Evidence) :
    favorable (review check_138321ee86d2_23 e) ↔ supported check_138321ee86d2_23 e :=
  review_iff check_138321ee86d2_23 e
example : tests check_138321ee86d2_23 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第四十条（节选）　电力设施突发事件发生后，电力设施产权人应当采取有效措施消除或者减轻事故危害，并向当地县级人民政府电力管理部门及其他有关部门报告。
事后履责分支核对
-/
def check_3d0f2a230e2c_40 : Rule := ⟨"电力设施突发事件发生后", .after, "电力设施产权人", .duty, "采取有效措施消除或者减轻事故危害，并向当地县级人民政府电力管理部门及其他有关部门报告"⟩
theorem rule_3d0f2a230e2c_40 (e : Evidence) :
    favorable (review check_3d0f2a230e2c_40 e) ↔ supported check_3d0f2a230e2c_40 e :=
  review_iff check_3d0f2a230e2c_40 e
example : tests check_3d0f2a230e2c_40 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第四十一条（节选）　在遭遇自然灾害或者突发性事件等危及电力设施安全的紧急情况时，电力设施产权人、管理人可以依法先行采取紧急措施，防止危害电力设施安全的事故发生或者最大程度减轻事故的危害。
当时授权分支核对
-/
def check_3d0f2a230e2c_41 : Rule := ⟨"在遭遇自然灾害或者突发性事件等危及电力设施安全的紧急情况时", .atEvent, "电力设施产权人、管理人", .permission, "依法先行采取紧急措施，防止危害电力设施安全的事故发生或者最大程度减轻事故的危害"⟩
theorem rule_3d0f2a230e2c_41 (e : Evidence) :
    favorable (review check_3d0f2a230e2c_41 e) ↔ supported check_3d0f2a230e2c_41 e :=
  review_iff check_3d0f2a230e2c_41 e
example : tests check_3d0f2a230e2c_41 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第二十四条（节选）　采矿权人在采矿许可证有效期内或有效期满，停办、关闭矿山的，应当自停办或关闭矿山之日前30日内到原登记管理机关办理采矿许可证注销手续。
条件履责分支核对
-/
def check_0f49f4e0d995_24 : Rule := ⟨"采矿权人在采矿许可证有效期内或有效期满，停办、关闭矿山的", .caseFact, "", .duty, "自停办或关闭矿山之日前30日内到原登记管理机关办理采矿许可证注销手续"⟩
theorem rule_0f49f4e0d995_24 (e : Evidence) :
    favorable (review check_0f49f4e0d995_24 e) ↔ supported check_0f49f4e0d995_24 e :=
  review_iff check_0f49f4e0d995_24 e
example : tests check_0f49f4e0d995_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第二十五条（节选）　非国有红色物质资源有损毁危险，保护责任人不具备修缮能力的，县级以上地方人民政府应当给予帮助，或者通过购买、置换等方式进行保护。
条件履责分支核对
-/
def check_0896c3aaf8a9_25 : Rule := ⟨"非国有红色物质资源有损毁危险，保护责任人不具备修缮能力的", .caseFact, "县级以上地方人民政府", .duty, "给予帮助，或者通过购买、置换等方式进行保护"⟩
theorem rule_0896c3aaf8a9_25 (e : Evidence) :
    favorable (review check_0896c3aaf8a9_25 e) ↔ supported check_0896c3aaf8a9_25 e :=
  review_iff check_0896c3aaf8a9_25 e
example : tests check_0896c3aaf8a9_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三十三条（节选）　依照本条例规定移栽树木的，不得破坏林地植被。
条件禁令分支核对
-/
def check_1da57659e7a6_33 : Rule := ⟨"依照本条例规定移栽树木的", .caseFact, "", .ban, "破坏林地植被"⟩
theorem rule_1da57659e7a6_33 (e : Evidence) :
    favorable (review check_1da57659e7a6_33 e) ↔ supported check_1da57659e7a6_33 e :=
  review_iff check_1da57659e7a6_33 e
example : tests check_1da57659e7a6_33 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第十六条（节选）　赡养人不能亲自护理和照料的，可以按照老年人的意愿委托他人或者养老机构等进行护理和照料，并按时支付所需费用。
条件授权分支核对
-/
def check_8a406e4094cf_16 : Rule := ⟨"赡养人不能亲自护理和照料的", .caseFact, "", .permission, "按照老年人的意愿委托他人或者养老机构等进行护理和照料，并按时支付所需费用"⟩
theorem rule_8a406e4094cf_16 (e : Evidence) :
    favorable (review check_8a406e4094cf_16 e) ↔ supported check_8a406e4094cf_16 e :=
  review_iff check_8a406e4094cf_16 e
example : tests check_8a406e4094cf_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第二十九条（节选）　水工程需要大幅度减流或者大流量泄水的，水工程管理单位应当提前告知交通运输主管部门，并及时对影响时段和范围内产生的水位变幅及可能造成的危害发出通报和预警，给船舶避让留出合理的时间。
条件履责分支核对
-/
def check_ffaa3a4b6ce0_29 : Rule := ⟨"水工程需要大幅度减流或者大流量泄水的", .caseFact, "水工程管理单位", .duty, "提前告知交通运输主管部门，并及时对影响时段和范围内产生的水位变幅及可能造成的危害发出通报和预警，给船舶避让留出合理的时间"⟩
theorem rule_ffaa3a4b6ce0_29 (e : Evidence) :
    favorable (review check_ffaa3a4b6ce0_29 e) ↔ supported check_ffaa3a4b6ce0_29 e :=
  review_iff check_ffaa3a4b6ce0_29 e
example : tests check_ffaa3a4b6ce0_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第十六条（节选）　县级以上地方人民代表大会常务委员会要求就财政收支事项进行审计或者审计调查的，本级人民政府应当责成审计机关组织实施，并向同级人民代表大会常务委员会报告审计或者审计调查结果。
条件履责分支核对
-/
def check_1efee7485f97_16 : Rule := ⟨"县级以上地方人民代表大会常务委员会要求就财政收支事项进行审计或者审计调查的", .caseFact, "本级人民政府", .duty, "责成审计机关组织实施，并向同级人民代表大会常务委员会报告审计或者审计调查结果"⟩
theorem rule_1efee7485f97_16 (e : Evidence) :
    favorable (review check_1efee7485f97_16 e) ↔ supported check_1efee7485f97_16 e :=
  review_iff check_1efee7485f97_16 e
example : tests check_1efee7485f97_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第二条（节选）　在四川省行政区域内从事道路运输经营以及道路运输相关业务的，应当遵守本条例。
条件履责分支核对
-/
def check_64d4165d6897_2 : Rule := ⟨"在四川省行政区域内从事道路运输经营以及道路运输相关业务的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_64d4165d6897_2 (e : Evidence) :
    favorable (review check_64d4165d6897_2 e) ↔ supported check_64d4165d6897_2 e :=
  review_iff check_64d4165d6897_2 e
example : tests check_64d4165d6897_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三十条（节选）　灌区内地方各级人民政府在编制水资源综合规划和专业规划时，凡涉及到灌区水源、用水管理或者都江堰水利工程的，应当服从都江堰灌区总体规划。
条件履责分支核对
-/
def check_5cd03b01ac95_30 : Rule := ⟨"灌区内地方各级人民政府在编制水资源综合规划和专业规划时，凡涉及到灌区水源、用水管理或者都江堰水利工程的", .caseFact, "", .duty, "服从都江堰灌区总体规划"⟩
theorem rule_5cd03b01ac95_30 (e : Evidence) :
    favorable (review check_5cd03b01ac95_30 e) ↔ supported check_5cd03b01ac95_30 e :=
  review_iff check_5cd03b01ac95_30 e
example : tests check_5cd03b01ac95_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三十三条（节选）　新增生活用水、农业用水、工业用水、自来水厂用水和生态环境用水等用水户，以及用水户改变取水地点、取水方式或者取水量的，应当征求省都江堰水利工程管理单位意见，并报有管辖权的水行政主管部门批准后方能用水。
条件履责分支核对
-/
def check_5cd03b01ac95_33 : Rule := ⟨"新增生活用水、农业用水、工业用水、自来水厂用水和生态环境用水等用水户，以及用水户改变取水地点、取水方式或者取水量的", .caseFact, "", .duty, "征求省都江堰水利工程管理单位意见，并报有管辖权的水行政主管部门批准后方能用水"⟩
theorem rule_5cd03b01ac95_33 (e : Evidence) :
    favorable (review check_5cd03b01ac95_33 e) ↔ supported check_5cd03b01ac95_33 e :=
  review_iff check_5cd03b01ac95_33 e
example : tests check_5cd03b01ac95_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第二十三条（节选）　在铁路线路安全保护区外五十米范围内堆放弃土、填埋湿地、钻探以及在铁路隧道上方中心线两侧各五十米范围内钻探等，可能危害铁路安全的，应当事前与铁路运输企业协商一致，采取必要的安全防护措施，保证铁路安全。
条件履责分支核对
-/
def check_48c372b2187b_23 : Rule := ⟨"在铁路线路安全保护区外五十米范围内堆放弃土、填埋湿地、钻探以及在铁路隧道上方中心线两侧各五十米范围内钻探等，可能危害铁路安全的", .caseFact, "", .duty, "事前与铁路运输企业协商一致，采取必要的安全防护措施，保证铁路安全"⟩
theorem rule_48c372b2187b_23 (e : Evidence) :
    favorable (review check_48c372b2187b_23 e) ↔ supported check_48c372b2187b_23 e :=
  review_iff check_48c372b2187b_23 e
example : tests check_48c372b2187b_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第十五条（节选）　任何单位和个人在江河两岸成片开发非耕地种植农作物的，必须报经县级以上国土管理部门审核，同级人民政府批准。
条件履责分支核对
-/
def check_7a3dcbde77b3_15 : Rule := ⟨"任何单位和个人在江河两岸成片开发非耕地种植农作物的", .caseFact, "", .duty, "报经县级以上国土管理部门审核，同级人民政府批准"⟩
theorem rule_7a3dcbde77b3_15 (e : Evidence) :
    favorable (review check_7a3dcbde77b3_15 e) ↔ supported check_7a3dcbde77b3_15 e :=
  review_iff check_7a3dcbde77b3_15 e
example : tests check_7a3dcbde77b3_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第十六条（节选）　有关项目审批部门在审批或者核准本条例第十三条、第十五条规定的建设工程的可行性研究报告或者立项申请报告时，应当征求同级防震减灾工作主管部门或者机构对该工程专用地震监测台网建设方案或者强震动设施设置方案的意见。
当时履责分支核对
-/
def check_e6dde9287e30_16 : Rule := ⟨"有关项目审批部门在审批或者核准本条例第十三条、第十五条规定的建设工程的可行性研究报告或者立项申请报告时", .atEvent, "", .duty, "征求同级防震减灾工作主管部门或者机构对该工程专用地震监测台网建设方案或者强震动设施设置方案的意见"⟩
theorem rule_e6dde9287e30_16 (e : Evidence) :
    favorable (review check_e6dde9287e30_16 e) ↔ supported check_e6dde9287e30_16 e :=
  review_iff check_e6dde9287e30_16 e
example : tests check_e6dde9287e30_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第五十条（节选）　预报期内未发生地震的，原发布机关应当做出撤销或者延期的决定，向社会公布，并妥善处理善后事宜。
条件履责分支核对
-/
def check_e6dde9287e30_50 : Rule := ⟨"预报期内未发生地震的", .caseFact, "原发布机关", .duty, "做出撤销或者延期的决定，向社会公布，并妥善处理善后事宜"⟩
theorem rule_e6dde9287e30_50 (e : Evidence) :
    favorable (review check_e6dde9287e30_50 e) ↔ supported check_e6dde9287e30_50 e :=
  review_iff check_e6dde9287e30_50 e
example : tests check_e6dde9287e30_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第十七条（节选）　县级以上地方人民代表大会有关专门委员会、常务委员会有关工作机构，对本级预算草案初步方案及上一年预算执行情况进行初步审查或者研究时，应当结合本级人民代表大会常务委员会年度监督工作重点、人大代表和人民群众关心的热点难点问题、审计查出的突出问题等，充分听取本级人民代表大会代表和社会各界的意见。
当时履责分支核对
-/
def check_d224da2c6165_17 : Rule := ⟨"县级以上地方人民代表大会有关专门委员会、常务委员会有关工作机构，对本级预算草案初步方案及上一年预算执行情况进行初步审查或者研究时", .atEvent, "", .duty, "结合本级人民代表大会常务委员会年度监督工作重点、人大代表和人民群众关心的热点难点问题、审计查出的突出问题等，充分听取本级人民代表大会代表和社会各界的意见"⟩
theorem rule_d224da2c6165_17 (e : Evidence) :
    favorable (review check_d224da2c6165_17 e) ↔ supported check_d224da2c6165_17 e :=
  review_iff check_d224da2c6165_17 e
example : tests check_d224da2c6165_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第六十一条（节选）　住所地在本省外的网络食品交易第三方平台提供者，在本省设立分支机构的，应当在设立分支机构后三十个工作日内，向分支机构所在地县级人民政府市场监督管理部门备案。
条件履责分支核对
-/
def check_d040942681ff_61 : Rule := ⟨"住所地在本省外的网络食品交易第三方平台提供者，在本省设立分支机构的", .caseFact, "", .duty, "在设立分支机构后三十个工作日内，向分支机构所在地县级人民政府市场监督管理部门备案"⟩
theorem rule_d040942681ff_61 (e : Evidence) :
    favorable (review check_d040942681ff_61 e) ↔ supported check_d040942681ff_61 e :=
  review_iff check_d040942681ff_61 e
example : tests check_d040942681ff_61 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四十六条（节选）　企业、高等院校、科研院所及科学技术人员等依法开展国际科学技术合作与交流，合作设立研究开发机构的，省人民政府及其有关部门、成都市人民政府及其有关部门、管委会应当在出入境管理、注册登记、信息服务等方面提供便利条件。
条件履责分支核对
-/
def check_98d30541d00d_46 : Rule := ⟨"企业、高等院校、科研院所及科学技术人员等依法开展国际科学技术合作与交流，合作设立研究开发机构的", .caseFact, "省人民政府及其有关部门、成都市人民政府及其有关部门、管委会", .duty, "在出入境管理、注册登记、信息服务等方面提供便利条件"⟩
theorem rule_98d30541d00d_46 (e : Evidence) :
    favorable (review check_98d30541d00d_46 e) ↔ supported check_98d30541d00d_46 e :=
  review_iff check_98d30541d00d_46 e
example : tests check_98d30541d00d_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
