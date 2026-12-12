import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第八条（节选）　职工按照市人民政府规定的最低工资标准领取工资或者工资收入高于最低工资标准但仍属最低生活保障家庭或者低收入家庭的，公积金管委会可以制定相应的办法和标准，适当降低职工个人住房公积金缴存比例，职工所在单位为该职工缴存住房公积金的比例不变。
条件授权分支核对
-/
def check_e181b4e11718_8 : Rule := ⟨"职工按照市人民政府规定的最低工资标准领取工资或者工资收入高于最低工资标准但仍属最低生活保障家庭或者低收入家庭的", .caseFact, "公积金管委会", .permission, "制定相应的办法和标准，适当降低职工个人住房公积金缴存比例，职工所在单位为该职工缴存住房公积金的比例不变"⟩
theorem rule_e181b4e11718_8 (e : Evidence) :
    favorable (review check_e181b4e11718_8 e) ↔ supported check_e181b4e11718_8 e :=
  review_iff check_e181b4e11718_8 e
example : tests check_e181b4e11718_8 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第四十四条（节选）　当事人对公积金管理中心的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_e181b4e11718_44 : Rule := ⟨"当事人对公积金管理中心的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_e181b4e11718_44 (e : Evidence) :
    favorable (review check_e181b4e11718_44 e) ↔ supported check_e181b4e11718_44 e :=
  review_iff check_e181b4e11718_44 e
example : tests check_e181b4e11718_44 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第三十条（节选）　发现发布虚假信息或者其他违法行为的，应当依法采取措施消除或者降低影响，保存相关记录，并及时向有关监督管理部门报告。
条件履责分支核对
-/
def check_c217686a9158_30 : Rule := ⟨"发现发布虚假信息或者其他违法行为的", .caseFact, "", .duty, "依法采取措施消除或者降低影响，保存相关记录，并及时向有关监督管理部门报告"⟩
theorem rule_c217686a9158_30 (e : Evidence) :
    favorable (review check_c217686a9158_30 e) ↔ supported check_c217686a9158_30 e :=
  review_iff check_c217686a9158_30 e
example : tests check_c217686a9158_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第十六条（节选）　代表提出的建议涉及检举、控告或者申诉的，在有关部门调查处理时，应当提供其所知的事实依据或者线索。
当时履责分支核对
-/
def check_17f5b6d06518_16 : Rule := ⟨"代表提出的建议涉及检举、控告或者申诉的，在有关部门调查处理时", .atEvent, "", .duty, "提供其所知的事实依据或者线索"⟩
theorem rule_17f5b6d06518_16 (e : Evidence) :
    favorable (review check_17f5b6d06518_16 e) ↔ supported check_17f5b6d06518_16 e :=
  review_iff check_17f5b6d06518_16 e
example : tests check_17f5b6d06518_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第二十六条（节选）　企业经营者涉嫌违法犯罪，被依法采取限制人身自由的强制措施的，有关国家机关应当允许企业经营者依照法律、法规或者企业章程的相关规定，临时委托他人代为行使经营权。
条件履责分支核对
-/
def check_eea03cf3f952_26 : Rule := ⟨"企业经营者涉嫌违法犯罪，被依法采取限制人身自由的强制措施的", .caseFact, "有关国家机关", .duty, "允许企业经营者依照法律、法规或者企业章程的相关规定，临时委托他人代为行使经营权"⟩
theorem rule_eea03cf3f952_26 (e : Evidence) :
    favorable (review check_eea03cf3f952_26 e) ↔ supported check_eea03cf3f952_26 e :=
  review_iff check_eea03cf3f952_26 e
example : tests check_eea03cf3f952_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第二十一条（节选）　生产、生活产生的废水、废气或废渣等危害古树、名木和古树后续资源正常生长的，责任单位或者个人应当采取措施，消除危害。
条件履责分支核对
-/
def check_c600f3dcce7b_21 : Rule := ⟨"生产、生活产生的废水、废气或废渣等危害古树、名木和古树后续资源正常生长的", .caseFact, "责任单位或者个人", .duty, "采取措施，消除危害"⟩
theorem rule_c600f3dcce7b_21 (e : Evidence) :
    favorable (review check_c600f3dcce7b_21 e) ↔ supported check_c600f3dcce7b_21 e :=
  review_iff check_c600f3dcce7b_21 e
example : tests check_c600f3dcce7b_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第十三条（节选）　确因国家、省、市重大项目建设需要或者上位规划调整，对生态底线区进行调整的，必须事先提请市人民代表大会常务委员会审议。
条件履责分支核对
-/
def check_052e8e0f0cf3_13 : Rule := ⟨"确因国家、省、市重大项目建设需要或者上位规划调整，对生态底线区进行调整的", .caseFact, "", .duty, "事先提请市人民代表大会常务委员会审议"⟩
theorem rule_052e8e0f0cf3_13 (e : Evidence) :
    favorable (review check_052e8e0f0cf3_13 e) ↔ supported check_052e8e0f0cf3_13 e :=
  review_iff check_052e8e0f0cf3_13 e
example : tests check_052e8e0f0cf3_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第四十三条（节选）　以出让方式提供国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位应当持国有土地使用权出让合同和建设项目的批准、核准或者备案文件，向城乡规划主管部门申请办理建设用地规划许可证。
事后履责分支核对
-/
def check_052e8e0f0cf3_43 : Rule := ⟨"以出让方式提供国有土地使用权的建设项目，在签订国有土地使用权出让合同后", .after, "建设单位", .duty, "持国有土地使用权出让合同和建设项目的批准、核准或者备案文件，向城乡规划主管部门申请办理建设用地规划许可证"⟩
theorem rule_052e8e0f0cf3_43 (e : Evidence) :
    favorable (review check_052e8e0f0cf3_43 e) ↔ supported check_052e8e0f0cf3_43 e :=
  review_iff check_052e8e0f0cf3_43 e
example : tests check_052e8e0f0cf3_43 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第二十七条（节选）　基本生态控制线范围内确需建设的项目，区城乡规划主管部门在核发选址意见书、提出规划条件前，应当报经市城乡规划主管部门审查同意。
事前履责分支核对
-/
def check_2d0221cc7fc0_27 : Rule := ⟨"基本生态控制线范围内确需建设的项目，区城乡规划主管部门在核发选址意见书、提出规划条件前", .before, "", .duty, "报经市城乡规划主管部门审查同意"⟩
theorem rule_2d0221cc7fc0_27 (e : Evidence) :
    favorable (review check_2d0221cc7fc0_27 e) ↔ supported check_2d0221cc7fc0_27 e :=
  review_iff check_2d0221cc7fc0_27 e
example : tests check_2d0221cc7fc0_27 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三十六条（节选）　民事纠纷经行政调解无法达成协议或者当事人要求终止调解的，行政机关或者法律、法规、规章授权的组织应当终止调解，出具终止调解通知书，告知当事人通过仲裁、诉讼等途径解决。
条件履责分支核对
-/
def check_a15f76180be2_36 : Rule := ⟨"民事纠纷经行政调解无法达成协议或者当事人要求终止调解的", .caseFact, "行政机关或者法律、法规、规章授权的组织", .duty, "终止调解，出具终止调解通知书，告知当事人通过仲裁、诉讼等途径解决"⟩
theorem rule_a15f76180be2_36 (e : Evidence) :
    favorable (review check_a15f76180be2_36 e) ↔ supported check_a15f76180be2_36 e :=
  review_iff check_a15f76180be2_36 e
example : tests check_a15f76180be2_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第五十条（节选）　调解组织或者调解员在调解过程中，发现当事人存在恶意串通、捏造事实、伪造证据等情形，损害公共利益或者第三人合法权益的，应当终止调解，并如实记载调解终止理由。
条件履责分支核对
-/
def check_a15f76180be2_50 : Rule := ⟨"调解组织或者调解员在调解过程中，发现当事人存在恶意串通、捏造事实、伪造证据等情形，损害公共利益或者第三人合法权益的", .caseFact, "", .duty, "终止调解，并如实记载调解终止理由"⟩
theorem rule_a15f76180be2_50 (e : Evidence) :
    favorable (review check_a15f76180be2_50 e) ↔ supported check_a15f76180be2_50 e :=
  review_iff check_a15f76180be2_50 e
example : tests check_a15f76180be2_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第二十九条（节选）　在废物再利用和资源化过程中，应当保障生产安全，保证产品质量，并防止产生再次污染。
期间履责分支核对
-/
def check_f13be06f7fe1_29 : Rule := ⟨"在废物再利用和资源化过程中", .during, "", .duty, "保障生产安全，保证产品质量，并防止产生再次污染"⟩
theorem rule_f13be06f7fe1_29 (e : Evidence) :
    favorable (review check_f13be06f7fe1_29 e) ↔ supported check_f13be06f7fe1_29 e :=
  review_iff check_f13be06f7fe1_29 e
example : tests check_f13be06f7fe1_29 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第四十九条（节选）　使用财政性资金进行采购的，应当优先采购经有关部门认定的节能、节水、节材、环保和资源综合利用产品，清洁生产企业标志产品，环境标志产品和再生产品。
条件履责分支核对
-/
def check_f13be06f7fe1_49 : Rule := ⟨"使用财政性资金进行采购的", .caseFact, "", .duty, "优先采购经有关部门认定的节能、节水、节材、环保和资源综合利用产品，清洁生产企业标志产品，环境标志产品和再生产品"⟩
theorem rule_f13be06f7fe1_49 (e : Evidence) :
    favorable (review check_f13be06f7fe1_49 e) ↔ supported check_f13be06f7fe1_49 e :=
  review_iff check_f13be06f7fe1_49 e
example : tests check_f13be06f7fe1_49 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三十五条（节选）　企业、事业单位、机关和其他单位不按规定拨缴工会经费或者不按本条例第九条的规定缴纳工会筹备金的，上级工会应当督促缴纳，并按欠缴金额每日千分之五加收滞纳金。
条件履责分支核对
-/
def check_045fd4103b9f_35 : Rule := ⟨"企业、事业单位、机关和其他单位不按规定拨缴工会经费或者不按本条例第九条的规定缴纳工会筹备金的", .caseFact, "上级工会", .duty, "督促缴纳，并按欠缴金额每日千分之五加收滞纳金"⟩
theorem rule_045fd4103b9f_35 (e : Evidence) :
    favorable (review check_045fd4103b9f_35 e) ↔ supported check_045fd4103b9f_35 e :=
  review_iff check_045fd4103b9f_35 e
example : tests check_045fd4103b9f_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第四十三条（节选）　违反法律法规和本条例规定，侵占、挪用或者任意调拨工会经费、财产，拒不返还或者补偿的，工会可以向人民法院提起诉讼。
条件授权分支核对
-/
def check_045fd4103b9f_43 : Rule := ⟨"违反法律法规和本条例规定，侵占、挪用或者任意调拨工会经费、财产，拒不返还或者补偿的", .caseFact, "工会", .permission, "向人民法院提起诉讼"⟩
theorem rule_045fd4103b9f_43 (e : Evidence) :
    favorable (review check_045fd4103b9f_43 e) ↔ supported check_045fd4103b9f_43 e :=
  review_iff check_045fd4103b9f_43 e
example : tests check_045fd4103b9f_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第五十三条（节选）　当事人对城市管理主管部门、城市管理执法部门以及相关职能部门作出的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_9ac0f760eb03_53 : Rule := ⟨"当事人对城市管理主管部门、城市管理执法部门以及相关职能部门作出的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_9ac0f760eb03_53 (e : Evidence) :
    favorable (review check_9ac0f760eb03_53 e) ↔ supported check_9ac0f760eb03_53 e :=
  review_iff check_9ac0f760eb03_53 e
example : tests check_9ac0f760eb03_53 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四十一条（节选）　志愿者参加志愿服务组织安排的志愿服务活动，对志愿服务对象造成人身财产损失或者其他损害的，志愿服务组织应当依法承担民事责任；
条件履责分支核对
-/
def check_365b5dc7a592_41 : Rule := ⟨"志愿者参加志愿服务组织安排的志愿服务活动，对志愿服务对象造成人身财产损失或者其他损害的", .caseFact, "志愿服务组织", .duty, "依法承担民事责任"⟩
theorem rule_365b5dc7a592_41 (e : Evidence) :
    favorable (review check_365b5dc7a592_41 e) ↔ supported check_365b5dc7a592_41 e :=
  review_iff check_365b5dc7a592_41 e
example : tests check_365b5dc7a592_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第二十二条（节选）　房屋以栋为单位进行安全鉴定的，可以由房屋所在住宅小区的业主委员会或者社区居民委员会委托鉴定。
条件授权分支核对
-/
def check_de65460be91e_22 : Rule := ⟨"房屋以栋为单位进行安全鉴定的", .caseFact, "", .permission, "由房屋所在住宅小区的业主委员会或者社区居民委员会委托鉴定"⟩
theorem rule_de65460be91e_22 (e : Evidence) :
    favorable (review check_de65460be91e_22 e) ↔ supported check_de65460be91e_22 e :=
  review_iff check_de65460be91e_22 e
example : tests check_de65460be91e_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第五十条（节选）　农村特殊困难家庭的房屋需要应急排险或者出现严重蚁害的，街道办事处、乡（镇）人民政府应当给予救助，采取措施治理房屋险情和蚁害。
条件履责分支核对
-/
def check_de65460be91e_50 : Rule := ⟨"农村特殊困难家庭的房屋需要应急排险或者出现严重蚁害的", .caseFact, "街道办事处、乡（镇）人民政府", .duty, "给予救助，采取措施治理房屋险情和蚁害"⟩
theorem rule_de65460be91e_50 (e : Evidence) :
    favorable (review check_de65460be91e_50 e) ↔ supported check_de65460be91e_50 e :=
  review_iff check_de65460be91e_50 e
example : tests check_de65460be91e_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第二十六条（节选）　企业为开发新技术、研制新产品所购置的试制用关键设备和测试仪器，每台价值在国家规定标准内的，可以一次或者分次摊入成本；
条件授权分支核对
-/
def check_95c40482375e_26 : Rule := ⟨"企业为开发新技术、研制新产品所购置的试制用关键设备和测试仪器，每台价值在国家规定标准内的", .caseFact, "", .permission, "一次或者分次摊入成本"⟩
theorem rule_95c40482375e_26 (e : Evidence) :
    favorable (review check_95c40482375e_26 e) ↔ supported check_95c40482375e_26 e :=
  review_iff check_95c40482375e_26 e
example : tests check_95c40482375e_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第三十三条（节选）　当事人对有关行政机关的具体行政行为不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_95c40482375e_33 : Rule := ⟨"当事人对有关行政机关的具体行政行为不服的", .caseFact, "", .permission, "依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼"⟩
theorem rule_95c40482375e_33 (e : Evidence) :
    favorable (review check_95c40482375e_33 e) ↔ supported check_95c40482375e_33 e :=
  review_iff check_95c40482375e_33 e
example : tests check_95c40482375e_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第十八条（节选）　市、区人民政府根据保护、利用国有不可移动文物的需要，将国有不可移动文物辟为博物馆、纪念馆或者参观游览场所的，应当采取合理安置或者补偿等方式安排国有不可移动文物的使用人迁出。
条件履责分支核对
-/
def check_11341d9b6433_18 : Rule := ⟨"市、区人民政府根据保护、利用国有不可移动文物的需要，将国有不可移动文物辟为博物馆、纪念馆或者参观游览场所的", .caseFact, "", .duty, "采取合理安置或者补偿等方式安排国有不可移动文物的使用人迁出"⟩
theorem rule_11341d9b6433_18 (e : Evidence) :
    favorable (review check_11341d9b6433_18 e) ↔ supported check_11341d9b6433_18 e :=
  review_iff check_11341d9b6433_18 e
example : tests check_11341d9b6433_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第二十一条（节选）　在用机动车的排放检验结果不符合排放标准的，机动车所有人或者使用人应当在规定的检验期限内进行维修或者采用控制技术，并到检验机构复检。
条件履责分支核对
-/
def check_3e1c0df76e8c_21 : Rule := ⟨"在用机动车的排放检验结果不符合排放标准的", .caseFact, "机动车所有人或者使用人", .duty, "在规定的检验期限内进行维修或者采用控制技术，并到检验机构复检"⟩
theorem rule_3e1c0df76e8c_21 (e : Evidence) :
    favorable (review check_3e1c0df76e8c_21 e) ↔ supported check_3e1c0df76e8c_21 e :=
  review_iff check_3e1c0df76e8c_21 e
example : tests check_3e1c0df76e8c_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第三十二条（节选）　在燃气设施保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的，应当进行安全风险评估，与燃气经营者共同制定燃气设施保护方案，并采取相应的安全保护措施。
条件履责分支核对
-/
def check_6d4f35d209c5_32 : Rule := ⟨"在燃气设施保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的", .caseFact, "", .duty, "进行安全风险评估，与燃气经营者共同制定燃气设施保护方案，并采取相应的安全保护措施"⟩
theorem rule_6d4f35d209c5_32 (e : Evidence) :
    favorable (review check_6d4f35d209c5_32 e) ↔ supported check_6d4f35d209c5_32 e :=
  review_iff check_6d4f35d209c5_32 e
example : tests check_6d4f35d209c5_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第三十九条（节选）　因气源短缺不能正常供气，造成燃气供求状况重大失衡的，市人民政府应当启动燃气应急储备方案。
条件履责分支核对
-/
def check_6d4f35d209c5_39 : Rule := ⟨"因气源短缺不能正常供气，造成燃气供求状况重大失衡的", .caseFact, "市人民政府", .duty, "启动燃气应急储备方案"⟩
theorem rule_6d4f35d209c5_39 (e : Evidence) :
    favorable (review check_6d4f35d209c5_39 e) ↔ supported check_6d4f35d209c5_39 e :=
  review_iff check_6d4f35d209c5_39 e
example : tests check_6d4f35d209c5_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第五十六条（节选）　物业服务企业发现有违反本条例第五十三条、第五十五条规定行为的，应当予以劝阻并报告街道办事处、乡镇人民政府。
条件履责分支核对
-/
def check_e20e554c4e88_56 : Rule := ⟨"物业服务企业发现有违反本条例第五十三条、第五十五条规定行为的", .caseFact, "", .duty, "予以劝阻并报告街道办事处、乡镇人民政府"⟩
theorem rule_e20e554c4e88_56 (e : Evidence) :
    favorable (review check_e20e554c4e88_56 e) ↔ supported check_e20e554c4e88_56 e :=
  review_iff check_e20e554c4e88_56 e
example : tests check_e20e554c4e88_56 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
