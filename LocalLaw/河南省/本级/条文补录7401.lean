import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第七条（节选）　举行集会、游行、示威，必须依照《集会游行示威法》和本办法规定，向主管机关提出申请并获得许可。
明列依据与办理记录核对
-/
def check_8fdd60fcc0de_7 : Rule :=
  ⟨"举行集会、游行、示威，", .duty, .rule, "依照《集会游行示威法》和本办法规定", "向主管机关提出申请并获得许可"⟩
theorem rule_8fdd60fcc0de_7 (e : Evidence) :
    review check_8fdd60fcc0de_7 e = .matched ↔ confirmed check_8fdd60fcc0de_7 e :=
  matched_iff check_8fdd60fcc0de_7 e
example : tests check_8fdd60fcc0de_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第十六条（节选）　义务栽植树木的采伐更新和林地保护管理，按照《中华人民共和国森林法》及有关法律、法规的规定执行。
明列依据与办理记录核对
-/
def check_cc9f9c34a959_16 : Rule :=
  ⟨"义务栽植树木的采伐更新和林地保护管理，", .record, .rule, "按照《中华人民共和国森林法》及有关法律、法规的规定", "执行"⟩
theorem rule_cc9f9c34a959_16 (e : Evidence) :
    review check_cc9f9c34a959_16 e = .matched ↔ confirmed check_cc9f9c34a959_16 e :=
  matched_iff check_cc9f9c34a959_16 e
example : tests check_cc9f9c34a959_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0149d896ae4
原文节选
第十九条（节选）　驻豫部队按照国务院和中央军委的有关规定参加义务植树活动。
明列依据与办理记录核对
-/
def check_cc9f9c34a959_19 : Rule :=
  ⟨"驻豫部队", .record, .rule, "按照国务院和中央军委的有关规定", "参加义务植树活动"⟩
theorem rule_cc9f9c34a959_19 (e : Evidence) :
    review check_cc9f9c34a959_19 e = .matched ↔ confirmed check_cc9f9c34a959_19 e :=
  matched_iff check_cc9f9c34a959_19 e
example : tests check_cc9f9c34a959_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第十二条（节选）　省人民政府自然资源、住房和城乡建设、农业农村主管部门按照职责分工，制定村庄规划编制导则，
明列依据与办理记录核对
-/
def check_5f8b6588fa94_12 : Rule :=
  ⟨"省人民政府自然资源、住房和城乡建设、农业农村主管部门", .record, .division, "按照职责分工", "制定村庄规划编制导则"⟩
theorem rule_5f8b6588fa94_12 (e : Evidence) :
    review check_5f8b6588fa94_12 e = .matched ↔ confirmed check_5f8b6588fa94_12 e :=
  matched_iff check_5f8b6588fa94_12 e
example : tests check_5f8b6588fa94_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《河南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128459f9104df
原文节选
第十条（节选）　乡镇人民代表大会主席团应当根据需要配备工作人员。
实际情况和需要核对
-/
def check_5e05bcc8fbce_10 : Rule :=
  ⟨"乡镇人民代表大会主席团", .duty, .need, "根据需要", "配备工作人员"⟩
theorem rule_5e05bcc8fbce_10 (e : Evidence) :
    review check_5e05bcc8fbce_10 e = .matched ↔ confirmed check_5e05bcc8fbce_10 e :=
  matched_iff check_5e05bcc8fbce_10 e
example : tests check_5e05bcc8fbce_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二十三条（节选）　生产者、销售者应当按照《中华人民共和国产品质量法》和本条例的规定承担产品质量责任和义务。
明列依据与办理记录核对
-/
def check_b58a1ca4ad30_23 : Rule :=
  ⟨"生产者、销售者", .duty, .rule, "按照《中华人民共和国产品质量法》和本条例的规定", "承担产品质量责任和义务"⟩
theorem rule_b58a1ca4ad30_23 (e : Evidence) :
    review check_b58a1ca4ad30_23 e = .matched ↔ confirmed check_b58a1ca4ad30_23 e :=
  matched_iff check_b58a1ca4ad30_23 e
example : tests check_b58a1ca4ad30_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四十四条（节选）　省人大常委会任命的地方国家机关工作人员，依照《河南省国家工作人员宪法宣誓办法》的有关规定，进行宪法宣誓。
明列依据与办理记录核对
-/
def check_a3d9d05d8c08_44 : Rule :=
  ⟨"省人大常委会任命的地方国家机关工作人员，", .record, .rule, "依照《河南省国家工作人员宪法宣誓办法》的有关规定", "进行宪法宣誓"⟩
theorem rule_a3d9d05d8c08_44 (e : Evidence) :
    review check_a3d9d05d8c08_44 e = .matched ↔ confirmed check_a3d9d05d8c08_44 e :=
  matched_iff check_a3d9d05d8c08_44 e
example : tests check_a3d9d05d8c08_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第三十七条（节选）　地方性法规案的提出和审议，按照《河南省地方立法条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_f58f26040028_37 : Rule :=
  ⟨"地方性法规案的提出和审议，", .record, .rule, "按照《河南省地方立法条例》的有关规定", "执行"⟩
theorem rule_f58f26040028_37 (e : Evidence) :
    review check_f58f26040028_37 e = .matched ↔ confirmed check_f58f26040028_37 e :=
  matched_iff check_f58f26040028_37 e
example : tests check_f58f26040028_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第四十三条（节选）　国有企业和事业单位依照国家和本省有关规定对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入工资总额，
明列依据与办理记录核对
-/
def check_42ea0b1b1720_43 : Rule :=
  ⟨"国有企业和事业单位", .record, .rule, "依照国家和本省有关规定", "对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入工资总额"⟩
theorem rule_42ea0b1b1720_43 (e : Evidence) :
    review check_42ea0b1b1720_43 e = .matched ↔ confirmed check_42ea0b1b1720_43 e :=
  matched_iff check_42ea0b1b1720_43 e
example : tests check_42ea0b1b1720_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第二十八条（节选）　对非营利性科研机构和高校因科技成果转化向科技人员发放的现金奖励，按照规定享受个人所得税优惠政策。
明列依据与办理记录核对
-/
def check_79443357d75e_28 : Rule :=
  ⟨"对非营利性科研机构和高校因科技成果转化向科技人员发放的现金奖励，", .record, .rule, "按照规定", "享受个人所得税优惠政策"⟩
theorem rule_79443357d75e_28 (e : Evidence) :
    review check_79443357d75e_28 e = .matched ↔ confirmed check_79443357d75e_28 e :=
  matched_iff check_79443357d75e_28 e
example : tests check_79443357d75e_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第三十九条（节选）　养老服务收费应当按照国家和地方价格管理的有关规定执行，
明列依据与办理记录核对
-/
def check_6c7ad6bbc85f_39 : Rule :=
  ⟨"养老服务收费", .duty, .rule, "按照国家和地方价格管理的有关规定", "执行"⟩
theorem rule_6c7ad6bbc85f_39 (e : Evidence) :
    review check_6c7ad6bbc85f_39 e = .matched ↔ confirmed check_6c7ad6bbc85f_39 e :=
  matched_iff check_6c7ad6bbc85f_39 e
example : tests check_6c7ad6bbc85f_39 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第十七条（节选）　非货币出资的，按照章程规定进行评估作价；
明列依据与办理记录核对
-/
def check_7d6005b5c16f_17 : Rule :=
  ⟨"非货币出资的，", .record, .rule, "按照章程规定", "进行评估作价"⟩
theorem rule_7d6005b5c16f_17 (e : Evidence) :
    review check_7d6005b5c16f_17 e = .matched ↔ confirmed check_7d6005b5c16f_17 e :=
  matched_iff check_7d6005b5c16f_17 e
example : tests check_7d6005b5c16f_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第五十条（节选）　农民专业合作社按照规定享受国家和本省有关扶持中小企业、民营经济发展等优惠政策。
明列依据与办理记录核对
-/
def check_7d6005b5c16f_50 : Rule :=
  ⟨"农民专业合作社", .record, .rule, "按照规定", "享受国家和本省有关扶持中小企业、民营经济发展等优惠政策"⟩
theorem rule_7d6005b5c16f_50 (e : Evidence) :
    review check_7d6005b5c16f_50 e = .matched ↔ confirmed check_7d6005b5c16f_50 e :=
  matched_iff check_7d6005b5c16f_50 e
example : tests check_7d6005b5c16f_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第二十九条（节选）　技术开发、技术咨询、技术服务等活动的奖酬金提取按照科技成果转化有关规定执行。
明列依据与办理记录核对
-/
def check_10eb2a81027e_29 : Rule :=
  ⟨"技术开发、技术咨询、技术服务等活动的奖酬金提取", .record, .rule, "按照科技成果转化有关规定", "执行"⟩
theorem rule_10eb2a81027e_29 (e : Evidence) :
    review check_10eb2a81027e_29 e = .matched ↔ confirmed check_10eb2a81027e_29 e :=
  matched_iff check_10eb2a81027e_29 e
example : tests check_10eb2a81027e_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第十九条（节选）　科技人员、高等院校和中等专业学校毕业生到民营科技企业工作的，其工龄计算按国家有关规定执行，
明列依据与办理记录核对
-/
def check_dbcb42a5546b_19 : Rule :=
  ⟨"科技人员、高等院校和中等专业学校毕业生到民营科技企业工作的，其工龄计算", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_dbcb42a5546b_19 (e : Evidence) :
    review check_dbcb42a5546b_19 e = .matched ↔ confirmed check_dbcb42a5546b_19 e :=
  matched_iff check_dbcb42a5546b_19 e
example : tests check_dbcb42a5546b_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第十七条（节选）　代表持证视察时，各级人民代表大会常务委员会和乡（镇）人民代表大会主席团根据代表的要求，联系安排本级或者上级的代表就地进行视察。
明列依据与办理记录核对
-/
def check_79487aff9e8d_17 : Rule :=
  ⟨"代表持证视察时，各级人民代表大会常务委员会和乡（镇）人民代表大会主席团", .record, .requirement, "根据代表的要求", "联系安排本级或者上级的代表就地进行视察"⟩
theorem rule_79487aff9e8d_17 (e : Evidence) :
    review check_79487aff9e8d_17 e = .matched ↔ confirmed check_79487aff9e8d_17 e :=
  matched_iff check_79487aff9e8d_17 e
example : tests check_79487aff9e8d_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第五条（节选）　县（市、区）相关专委、工委按照各自职责开展同步审查。
明列依据与办理记录核对
-/
def check_d76a9909748f_5 : Rule :=
  ⟨"县（市、区）相关专委、工委", .record, .division, "按照各自职责", "开展同步审查"⟩
theorem rule_d76a9909748f_5 (e : Evidence) :
    review check_d76a9909748f_5 e = .matched ↔ confirmed check_d76a9909748f_5 e :=
  matched_iff check_d76a9909748f_5 e
example : tests check_d76a9909748f_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第九十一条（节选）　地方政府规章的审查程序，按照《河南省实施〈中华人民共和国各级人民代表大会常务委员会监督法〉办法》的有关规定执行。
明列依据与办理记录核对
-/
def check_8f72b9c1c125_91 : Rule :=
  ⟨"地方政府规章的审查程序，", .record, .rule, "按照《河南省实施〈中华人民共和国各级人民代表大会常务委员会监督法〉办法》的有关规定", "执行"⟩
theorem rule_8f72b9c1c125_91 (e : Evidence) :
    review check_8f72b9c1c125_91 e = .matched ↔ confirmed check_8f72b9c1c125_91 e :=
  matched_iff check_8f72b9c1c125_91 e
example : tests check_8f72b9c1c125_91 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第九十五条（节选）　地方政府规章的制定、修改和废止，依照《中华人民共和国立法法》和国务院的有关规定执行。
明列依据与办理记录核对
-/
def check_8f72b9c1c125_95 : Rule :=
  ⟨"地方政府规章的制定、修改和废止，", .record, .rule, "依照《中华人民共和国立法法》和国务院的有关规定", "执行"⟩
theorem rule_8f72b9c1c125_95 (e : Evidence) :
    review check_8f72b9c1c125_95 e = .matched ↔ confirmed check_8f72b9c1c125_95 e :=
  matched_iff check_8f72b9c1c125_95 e
example : tests check_8f72b9c1c125_95 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第二十条（节选）　如发生违约或争议的，按《铁路法》和国家有关规定处理。
明列依据与办理记录核对
-/
def check_0a94fb1f6351_20 : Rule :=
  ⟨"如发生违约或争议的，", .record, .rule, "按《铁路法》和国家有关规定", "处理"⟩
theorem rule_0a94fb1f6351_20 (e : Evidence) :
    review check_0a94fb1f6351_20 e = .matched ↔ confirmed check_0a94fb1f6351_20 e :=
  matched_iff check_0a94fb1f6351_20 e
example : tests check_0a94fb1f6351_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第十八条（节选）　土地复垦费的征收标准和使用管理办法按省人民政府规定执行。
明列依据与办理记录核对
-/
def check_f35c2731f1ab_18 : Rule :=
  ⟨"土地复垦费的征收标准和使用管理办法", .record, .rule, "按省人民政府规定", "执行"⟩
theorem rule_f35c2731f1ab_18 (e : Evidence) :
    review check_f35c2731f1ab_18 e = .matched ↔ confirmed check_f35c2731f1ab_18 e :=
  matched_iff check_f35c2731f1ab_18 e
example : tests check_f35c2731f1ab_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第二十条（节选）　具体办法按照省人民政府的相关规定执行。
明列依据与办理记录核对
-/
def check_770015c23e98_20 : Rule :=
  ⟨"具体办法", .record, .rule, "按照省人民政府的相关规定", "执行"⟩
theorem rule_770015c23e98_20 (e : Evidence) :
    review check_770015c23e98_20 e = .matched ↔ confirmed check_770015c23e98_20 e :=
  matched_iff check_770015c23e98_20 e
example : tests check_770015c23e98_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第二十八条（节选）　失业人员符合最低生活保障条件的，按照规定享受最低生活保障待遇，
明列依据与办理记录核对
-/
def check_7cb307de9bd4_28 : Rule :=
  ⟨"失业人员符合最低生活保障条件的，", .record, .rule, "按照规定", "享受最低生活保障待遇"⟩
theorem rule_7cb307de9bd4_28 (e : Evidence) :
    review check_7cb307de9bd4_28 e = .matched ↔ confirmed check_7cb307de9bd4_28 e :=
  matched_iff check_7cb307de9bd4_28 e
example : tests check_7cb307de9bd4_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第四十二条（节选）　人民代表大会专门委员会或者常务委员会工作机构按照职责分工，在每年十一月底前向常务委员会提出下一年度执法检查的议题建议。
明列依据与办理记录核对
-/
def check_139da42093eb_42 : Rule :=
  ⟨"人民代表大会专门委员会或者常务委员会工作机构", .record, .division, "按照职责分工", "在每年十一月底前向常务委员会提出下一年度执法检查的议题建议"⟩
theorem rule_139da42093eb_42 (e : Evidence) :
    review check_139da42093eb_42 e = .matched ↔ confirmed check_139da42093eb_42 e :=
  matched_iff check_139da42093eb_42 e
example : tests check_139da42093eb_42 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第五十条（节选）　县级以上人民政府自然资源主管部门按照国家有关规定进行审查，
明列依据与办理记录核对
-/
def check_c587b7d92cc5_50 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", .record, .rule, "按照国家有关规定", "进行审查"⟩
theorem rule_c587b7d92cc5_50 (e : Evidence) :
    review check_c587b7d92cc5_50 e = .matched ↔ confirmed check_c587b7d92cc5_50 e :=
  matched_iff check_c587b7d92cc5_50 e
example : tests check_c587b7d92cc5_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第九条（节选）　1985年1月1日以后发生的森林、林木、林地权属争议，依照森林法律、法规的规定处理。
明列依据与办理记录核对
-/
def check_e22dfacb51db_9 : Rule :=
  ⟨"1985年1月1日以后发生的森林、林木、林地权属争议，", .record, .rule, "依照森林法律、法规的规定", "处理"⟩
theorem rule_e22dfacb51db_9 (e : Evidence) :
    review check_e22dfacb51db_9 e = .matched ↔ confirmed check_e22dfacb51db_9 e :=
  matched_iff check_e22dfacb51db_9 e
example : tests check_e22dfacb51db_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第五十条（节选）　林地的保护管理，依照《河南省林地保护管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_e22dfacb51db_50 : Rule :=
  ⟨"林地的保护管理，", .record, .rule, "依照《河南省林地保护管理条例》的规定", "执行"⟩
theorem rule_e22dfacb51db_50 (e : Evidence) :
    review check_e22dfacb51db_50 e = .matched ↔ confirmed check_e22dfacb51db_50 e :=
  matched_iff check_e22dfacb51db_50 e
example : tests check_e22dfacb51db_50 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第二十三条（节选）　手语翻译、从事特殊教育工作的教职工和聋儿听力语言训练的教师，按照有关规定，享受特殊教育津贴。
明列依据与办理记录核对
-/
def check_69a281abd2c7_23 : Rule :=
  ⟨"手语翻译、从事特殊教育工作的教职工和聋儿听力语言训练的教师，", .record, .rule, "按照有关规定", "享受特殊教育津贴"⟩
theorem rule_69a281abd2c7_23 (e : Evidence) :
    review check_69a281abd2c7_23 e = .matched ↔ confirmed check_69a281abd2c7_23 e :=
  matched_iff check_69a281abd2c7_23 e
example : tests check_69a281abd2c7_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第十七条（节选）　国家和省重点保护以外的水生野生动物的捕捉，依照《中华人民共和国渔业法》以及有关法规的规定办理。
明列依据与办理记录核对
-/
def check_e509b97f3bfb_17 : Rule :=
  ⟨"国家和省重点保护以外的水生野生动物的捕捉，", .record, .rule, "依照《中华人民共和国渔业法》以及有关法规的规定", "办理"⟩
theorem rule_e509b97f3bfb_17 (e : Evidence) :
    review check_e509b97f3bfb_17 e = .matched ↔ confirmed check_e509b97f3bfb_17 e :=
  matched_iff check_e509b97f3bfb_17 e
example : tests check_e509b97f3bfb_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第六条（节选）　黄河防洪规划的编制，按照《防洪法》第十条第一款规定执行。
明列依据与办理记录核对
-/
def check_2c856d295ec0_6 : Rule :=
  ⟨"黄河防洪规划的编制，", .record, .rule, "按照《防洪法》第十条第一款规定", "执行"⟩
theorem rule_2c856d295ec0_6 (e : Evidence) :
    review check_2c856d295ec0_6 e = .matched ↔ confirmed check_2c856d295ec0_6 e :=
  matched_iff check_2c856d295ec0_6 e
example : tests check_2c856d295ec0_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第十四条（节选）　登记失业人员和残疾人从事个体经营的，按照有关规定享受税收优惠政策，
明列依据与办理记录核对
-/
def check_c4e74e50d9c5_14 : Rule :=
  ⟨"登记失业人员和残疾人从事个体经营的，", .record, .rule, "按照有关规定", "享受税收优惠政策"⟩
theorem rule_c4e74e50d9c5_14 (e : Evidence) :
    review check_c4e74e50d9c5_14 e = .matched ↔ confirmed check_c4e74e50d9c5_14 e :=
  matched_iff check_c4e74e50d9c5_14 e
example : tests check_c4e74e50d9c5_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第四十条（节选）　职工因工死亡，其近亲属按照国务院《工伤保险条例》规定享受相关待遇，
明列依据与办理记录核对
-/
def check_8c347c7af640_40 : Rule :=
  ⟨"职工因工死亡，其近亲属", .record, .rule, "按照国务院《工伤保险条例》规定", "享受相关待遇"⟩
theorem rule_8c347c7af640_40 (e : Evidence) :
    review check_8c347c7af640_40 e = .matched ↔ confirmed check_8c347c7af640_40 e :=
  matched_iff check_8c347c7af640_40 e
example : tests check_8c347c7af640_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第十六条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_e57ef731a3a7_16 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_e57ef731a3a7_16 (e : Evidence) :
    review check_e57ef731a3a7_16 e = .matched ↔ confirmed check_e57ef731a3a7_16 e :=
  matched_iff check_e57ef731a3a7_16 e
example : tests check_e57ef731a3a7_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三十八条（节选）　县级以上人民政府或者精神文明建设指导机构按照法律、法规和有关规定对贡献突出的志愿者、志愿服务组织进行表彰和奖励。
明列依据与办理记录核对
-/
def check_e57ef731a3a7_38 : Rule :=
  ⟨"县级以上人民政府或者精神文明建设指导机构", .record, .rule, "按照法律、法规和有关规定", "对贡献突出的志愿者、志愿服务组织进行表彰和奖励"⟩
theorem rule_e57ef731a3a7_38 (e : Evidence) :
    review check_e57ef731a3a7_38 e = .matched ↔ confirmed check_e57ef731a3a7_38 e :=
  matched_iff check_e57ef731a3a7_38 e
example : tests check_e57ef731a3a7_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第二十条（节选）　技术贸易价款、报酬或使用费结算支付办法，按国家有关规定执行。
明列依据与办理记录核对
-/
def check_d08c58887238_20 : Rule :=
  ⟨"技术贸易价款、报酬或使用费结算支付办法，", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_d08c58887238_20 (e : Evidence) :
    review check_d08c58887238_20 e = .matched ↔ confirmed check_d08c58887238_20 e :=
  matched_iff check_d08c58887238_20 e
example : tests check_d08c58887238_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第二十二条（节选）　经认定登记的技术合同，当事人可以按国家和省有关规定，在科技贷款、减免税收等方面申请优惠。
明列依据与可选行为核对
-/
def check_d08c58887238_22 : Rule :=
  ⟨"经认定登记的技术合同，当事人", .option, .rule, "按国家和省有关规定", "在科技贷款、减免税收等方面申请优惠"⟩
theorem rule_d08c58887238_22 (e : Evidence) :
    review check_d08c58887238_22 e = .matched ↔ confirmed check_d08c58887238_22 e :=
  matched_iff check_d08c58887238_22 e
example : tests check_d08c58887238_22 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第三十九条（节选）　森林火灾信息由县级以上人民政府森林防灭火指挥机构按照有关规定向社会发布。
明列依据与办理记录核对
-/
def check_af5eaa2da33e_39 : Rule :=
  ⟨"森林火灾信息由县级以上人民政府森林防灭火指挥机构", .record, .rule, "按照有关规定", "向社会发布"⟩
theorem rule_af5eaa2da33e_39 (e : Evidence) :
    review check_af5eaa2da33e_39 e = .matched ↔ confirmed check_af5eaa2da33e_39 e :=
  matched_iff check_af5eaa2da33e_39 e
example : tests check_af5eaa2da33e_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第二十五条（节选）　托儿所、幼儿园儿童的健康检查和卫生保健工作，按照国务院卫生行政部门的规定执行。
明列依据与办理记录核对
-/
def check_e2026acef7d8_25 : Rule :=
  ⟨"托儿所、幼儿园儿童的健康检查和卫生保健工作，", .record, .rule, "按照国务院卫生行政部门的规定", "执行"⟩
theorem rule_e2026acef7d8_25 (e : Evidence) :
    review check_e2026acef7d8_25 e = .matched ↔ confirmed check_e2026acef7d8_25 e :=
  matched_iff check_e2026acef7d8_25 e
example : tests check_e2026acef7d8_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第四条（节选）　民用航空管理机构按照法律、法规和国家有关规定对机场实施行业监督管理。
明列依据与办理记录核对
-/
def check_4f52c375c26f_4 : Rule :=
  ⟨"民用航空管理机构", .record, .rule, "按照法律、法规和国家有关规定", "对机场实施行业监督管理"⟩
theorem rule_4f52c375c26f_4 (e : Evidence) :
    review check_4f52c375c26f_4 e = .matched ↔ confirmed check_4f52c375c26f_4 e :=
  matched_iff check_4f52c375c26f_4 e
example : tests check_4f52c375c26f_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第十二条（节选）　境外组织、机构和个人需要进行气候资源探测的，按照国务院气象主管机构有关涉外气象探测和资料管理规定执行。
明列依据与办理记录核对
-/
def check_aa763e748043_12 : Rule :=
  ⟨"境外组织、机构和个人需要进行气候资源探测的，", .record, .rule, "按照国务院气象主管机构有关涉外气象探测和资料管理规定", "执行"⟩
theorem rule_aa763e748043_12 (e : Evidence) :
    review check_aa763e748043_12 e = .matched ↔ confirmed check_aa763e748043_12 e :=
  matched_iff check_aa763e748043_12 e
example : tests check_aa763e748043_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第二十一条（节选）　实行水生态保护补偿制度，具体办法按照省人民政府的相关规定执行。
明列依据与办理记录核对
-/
def check_59572cad7cb7_21 : Rule :=
  ⟨"实行水生态保护补偿制度，具体办法", .record, .rule, "按照省人民政府的相关规定", "执行"⟩
theorem rule_59572cad7cb7_21 (e : Evidence) :
    review check_59572cad7cb7_21 e = .matched ↔ confirmed check_59572cad7cb7_21 e :=
  matched_iff check_59572cad7cb7_21 e
example : tests check_59572cad7cb7_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第十三条（节选）　交通运输综合执法机构根据需要，在货运主通道、重要桥梁入口以及货运流量较大的路段和节点，
实际情况和需要核对
-/
def check_980af972a570_13 : Rule :=
  ⟨"交通运输综合执法机构", .record, .need, "根据需要", "在货运主通道、重要桥梁入口以及货运流量较大的路段和节点"⟩
theorem rule_980af972a570_13 (e : Evidence) :
    review check_980af972a570_13 e = .matched ↔ confirmed check_980af972a570_13 e :=
  matched_iff check_980af972a570_13 e
example : tests check_980af972a570_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第三十五条（节选）　按照有关规定建立社会科学普及与应用成果评价机制。
明列依据与办理记录核对
-/
def check_6dc7fcfb8e83_35 : Rule :=
  ⟨"", .record, .rule, "按照有关规定", "建立社会科学普及与应用成果评价机制"⟩
theorem rule_6dc7fcfb8e83_35 (e : Evidence) :
    review check_6dc7fcfb8e83_35 e = .matched ↔ confirmed check_6dc7fcfb8e83_35 e :=
  matched_iff check_6dc7fcfb8e83_35 e
example : tests check_6dc7fcfb8e83_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第三条（节选）　本省行政区域内各级国家机关、社会团体、企业事业单位、农村基层组织及其他组织，应当按照国家科普法律、法规和本条例的规定开展科普工作。
明列依据与办理记录核对
-/
def check_0f80bf35f19a_3 : Rule :=
  ⟨"本省行政区域内各级国家机关、社会团体、企业事业单位、农村基层组织及其他组织，", .duty, .rule, "按照国家科普法律、法规和本条例的规定", "开展科普工作"⟩
theorem rule_0f80bf35f19a_3 (e : Evidence) :
    review check_0f80bf35f19a_3 e = .matched ↔ confirmed check_0f80bf35f19a_3 e :=
  matched_iff check_0f80bf35f19a_3 e
example : tests check_0f80bf35f19a_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第十九条（节选）　河南省科学院应当根据经济社会发展需要，在全省构建科学的研发体系、转化体系、支撑服务体系，
实际情况和需要核对
-/
def check_beedab703199_19 : Rule :=
  ⟨"河南省科学院", .duty, .need, "根据经济社会发展需要", "在全省构建科学的研发体系、转化体系、支撑服务体系"⟩
theorem rule_beedab703199_19 (e : Evidence) :
    review check_beedab703199_19 e = .matched ↔ confirmed check_beedab703199_19 e :=
  matched_iff check_beedab703199_19 e
example : tests check_beedab703199_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第十四条（节选）　企业事业单位和其他组织根据统计任务的需要，设置统计岗位，
实际情况和需要核对
-/
def check_13b32714f667_14 : Rule :=
  ⟨"企业事业单位和其他组织", .record, .need, "根据统计任务的需要", "设置统计岗位"⟩
theorem rule_13b32714f667_14 (e : Evidence) :
    review check_13b32714f667_14 e = .matched ↔ confirmed check_13b32714f667_14 e :=
  matched_iff check_13b32714f667_14 e
example : tests check_13b32714f667_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第三十一条（节选）　无法直接送达的，送达程序依照《中华人民共和国民事诉讼法》有关规定执行。
明列依据与办理记录核对
-/
def check_65b80b004d44_31 : Rule :=
  ⟨"无法直接送达的，送达程序", .record, .rule, "依照《中华人民共和国民事诉讼法》有关规定", "执行"⟩
theorem rule_65b80b004d44_31 (e : Evidence) :
    review check_65b80b004d44_31 e = .matched ↔ confirmed check_65b80b004d44_31 e :=
  matched_iff check_65b80b004d44_31 e
example : tests check_65b80b004d44_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第五条（节选）　法定计量单位的名称、符号的使用和非法定计量单位的废除，按照国务院有关规定执行。
明列依据与办理记录核对
-/
def check_12406aee531a_5 : Rule :=
  ⟨"法定计量单位的名称、符号的使用和非法定计量单位的废除，", .record, .rule, "按照国务院有关规定", "执行"⟩
theorem rule_12406aee531a_5 (e : Evidence) :
    review check_12406aee531a_5 e = .matched ↔ confirmed check_12406aee531a_5 e :=
  matched_iff check_12406aee531a_5 e
example : tests check_12406aee531a_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第二十七条（节选）　快件无法投递又无法退回的，依照有关规定处理。
明列依据与办理记录核对
-/
def check_4bce119aadf3_27 : Rule :=
  ⟨"快件无法投递又无法退回的，", .record, .rule, "依照有关规定", "处理"⟩
theorem rule_4bce119aadf3_27 (e : Evidence) :
    review check_4bce119aadf3_27 e = .matched ↔ confirmed check_4bce119aadf3_27 e :=
  matched_iff check_4bce119aadf3_27 e
example : tests check_4bce119aadf3_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第六十五条（节选）　三门峡、小浪底等库区的管理工作，按照有关规定执行。
明列依据与办理记录核对
-/
def check_af5bc69ebd3e_65 : Rule :=
  ⟨"三门峡、小浪底等库区的管理工作，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_af5bc69ebd3e_65 (e : Evidence) :
    review check_af5bc69ebd3e_65 e = .matched ↔ confirmed check_af5bc69ebd3e_65 e :=
  matched_iff check_af5bc69ebd3e_65 e
example : tests check_af5bc69ebd3e_65 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第十四条（节选）　管理委员会经依法委托，依据国土空间规划，对管理区域内的土地利用实施统一管理。
明列依据与办理记录核对
-/
def check_031ee4911312_14 : Rule :=
  ⟨"管理委员会经依法委托，", .record, .plan, "依据国土空间规划", "对管理区域内的土地利用实施统一管理"⟩
theorem rule_031ee4911312_14 (e : Evidence) :
    review check_031ee4911312_14 e = .matched ↔ confirmed check_031ee4911312_14 e :=
  matched_iff check_031ee4911312_14 e
example : tests check_031ee4911312_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
