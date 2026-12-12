import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第十条（节选）　编制县级、乡级国土空间规划时，应当安排不少于10%的建设用地指标，重点用于保障乡村产业发展用地。
当时履责分支核对
-/
def check_3d4c7a530326_10 : Rule := ⟨"编制县级、乡级国土空间规划时", .atEvent, "", .duty, "安排不少于10%的建设用地指标，重点用于保障乡村产业发展用地"⟩
theorem rule_3d4c7a530326_10 (e : Evidence) :
    favorable (review check_3d4c7a530326_10 e) ↔ supported check_3d4c7a530326_10 e :=
  review_iff check_3d4c7a530326_10 e
example : tests check_3d4c7a530326_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251
原文节选
第十五条（节选）　常务委员会会议举行前，常务委员会组成人员应当就会议议题进行调查研究，做好审议准备。
事前履责分支核对
-/
def check_b80d1f16d747_15 : Rule := ⟨"常务委员会会议举行前", .before, "常务委员会组成人员", .duty, "就会议议题进行调查研究，做好审议准备"⟩
theorem rule_b80d1f16d747_15 (e : Evidence) :
    favorable (review check_b80d1f16d747_15 e) ↔ supported check_b80d1f16d747_15 e :=
  review_iff check_b80d1f16d747_15 e
example : tests check_b80d1f16d747_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第二十九条（节选）　常务委员会审议报告时，应当就属于常务委员会职权范围内的事项进行审议，提出审议意见。
当时履责分支核对
-/
def check_8e9648ee3ad4_29 : Rule := ⟨"常务委员会审议报告时", .atEvent, "", .duty, "就属于常务委员会职权范围内的事项进行审议，提出审议意见"⟩
theorem rule_8e9648ee3ad4_29 (e : Evidence) :
    favorable (review check_8e9648ee3ad4_29 e) ↔ supported check_8e9648ee3ad4_29 e :=
  review_iff check_8e9648ee3ad4_29 e
example : tests check_8e9648ee3ad4_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三十一条（节选）　常务委员会审议议案或者报告时，省人民政府、省监察委员会、省高级人民法院、省人民检察院、省人民政府有关部门应当派负责人员和熟悉情况的相关人员到会听取意见、回答询问。
当时履责分支核对
-/
def check_8e9648ee3ad4_31 : Rule := ⟨"常务委员会审议议案或者报告时", .atEvent, "省人民政府、省监察委员会、省高级人民法院、省人民检察院、省人民政府有关部门", .duty, "派负责人员和熟悉情况的相关人员到会听取意见、回答询问"⟩
theorem rule_8e9648ee3ad4_31 (e : Evidence) :
    favorable (review check_8e9648ee3ad4_31 e) ↔ supported check_8e9648ee3ad4_31 e :=
  review_iff check_8e9648ee3ad4_31 e
example : tests check_8e9648ee3ad4_31 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第二十七条（节选）　企业事务公开主要通过职工（代表）大会进行，在职工（代表）大会闭会期间，应当通过企业事务公开栏、企业情况发布会和企业内部信息网络等形式进行。
期间履责分支核对
-/
def check_4217b32fbe9f_27 : Rule := ⟨"企业事务公开主要通过职工（代表）大会进行，在职工（代表）大会闭会期间", .during, "", .duty, "通过企业事务公开栏、企业情况发布会和企业内部信息网络等形式进行"⟩
theorem rule_4217b32fbe9f_27 (e : Evidence) :
    favorable (review check_4217b32fbe9f_27 e) ↔ supported check_4217b32fbe9f_27 e :=
  review_iff check_4217b32fbe9f_27 e
example : tests check_4217b32fbe9f_27 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第四十六条（节选）　检察机关发现在优秀民族文化保护工作中负有监督管理职责的行政机关违法行使职权或者不作为，致使国家利益或者社会公共利益受到侵害的，应当向行政机关提出检察建议。
条件履责分支核对
-/
def check_e4d9db9a20ae_46 : Rule := ⟨"检察机关发现在优秀民族文化保护工作中负有监督管理职责的行政机关违法行使职权或者不作为，致使国家利益或者社会公共利益受到侵害的", .caseFact, "", .duty, "向行政机关提出检察建议"⟩
theorem rule_e4d9db9a20ae_46 (e : Evidence) :
    favorable (review check_e4d9db9a20ae_46 e) ↔ supported check_e4d9db9a20ae_46 e :=
  review_iff check_e4d9db9a20ae_46 e
example : tests check_e4d9db9a20ae_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第十二条（节选）　鼓励非财政资金资助项目的承担者提交科技报告，将科技成果和相关知识产权信息汇交到科技成果信息系统的，县级以上人民政府相关部门应当为其提供便利。
条件履责分支核对
-/
def check_cbe903034ad2_12 : Rule := ⟨"鼓励非财政资金资助项目的承担者提交科技报告，将科技成果和相关知识产权信息汇交到科技成果信息系统的", .caseFact, "县级以上人民政府相关部门", .duty, "为其提供便利"⟩
theorem rule_cbe903034ad2_12 (e : Evidence) :
    favorable (review check_cbe903034ad2_12 e) ↔ supported check_cbe903034ad2_12 e :=
  review_iff check_cbe903034ad2_12 e
example : tests check_cbe903034ad2_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第二十八条（节选）　因城乡建设确需拆除全民阅读设施，或者改变其功能、用途的，应当坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_7fc973665ef2_28 : Rule := ⟨"因城乡建设确需拆除全民阅读设施，或者改变其功能、用途的", .caseFact, "", .duty, "坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_7fc973665ef2_28 (e : Evidence) :
    favorable (review check_7fc973665ef2_28 e) ↔ supported check_7fc973665ef2_28 e :=
  review_iff check_7fc973665ef2_28 e
example : tests check_7fc973665ef2_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第三十三条（节选）　受赠单位接受全民阅读捐赠款物的，应当专款专用，负责管理和维护受赠出版物以及阅读设施、设备。
条件履责分支核对
-/
def check_7fc973665ef2_33 : Rule := ⟨"受赠单位接受全民阅读捐赠款物的", .caseFact, "", .duty, "专款专用，负责管理和维护受赠出版物以及阅读设施、设备"⟩
theorem rule_7fc973665ef2_33 (e : Evidence) :
    favorable (review check_7fc973665ef2_33 e) ↔ supported check_7fc973665ef2_33 e :=
  review_iff check_7fc973665ef2_33 e
example : tests check_7fc973665ef2_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第四十六条（节选）　农村公路建设项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，符合国家和省工程建设项目招标范围和规模标准规定的，应当进行招标。
条件履责分支核对
-/
def check_fe13ece2359a_46 : Rule := ⟨"农村公路建设项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，符合国家和省工程建设项目招标范围和规模标准规定的", .caseFact, "", .duty, "进行招标"⟩
theorem rule_fe13ece2359a_46 (e : Evidence) :
    favorable (review check_fe13ece2359a_46 e) ↔ supported check_fe13ece2359a_46 e :=
  review_iff check_fe13ece2359a_46 e
example : tests check_fe13ece2359a_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第十三条（节选）　捐赠建设的工程项目，因公共利益需要被拆迁、撤销、合并的，应当在作出拆迁、撤销、合并决定前向捐赠人说明情况，并按照法律法规的规定和城乡规划的要求予以重建或者依法予以货币补偿，用于原捐赠目的和用途。
条件履责分支核对
-/
def check_003ff34e21d9_13 : Rule := ⟨"捐赠建设的工程项目，因公共利益需要被拆迁、撤销、合并的", .caseFact, "", .duty, "在作出拆迁、撤销、合并决定前向捐赠人说明情况，并按照法律法规的规定和城乡规划的要求予以重建或者依法予以货币补偿，用于原捐赠目的和用途"⟩
theorem rule_003ff34e21d9_13 (e : Evidence) :
    favorable (review check_003ff34e21d9_13 e) ↔ supported check_003ff34e21d9_13 e :=
  review_iff check_003ff34e21d9_13 e
example : tests check_003ff34e21d9_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第三十一条（节选）　因国家重点工程项目建设、科学研究确实无法避让古树名木的，可以移植，并按照规定向古树名木大树主管部门申请办理审批手续。
条件授权分支核对
-/
def check_e79eae5b1b8a_31 : Rule := ⟨"因国家重点工程项目建设、科学研究确实无法避让古树名木的", .caseFact, "", .permission, "移植，并按照规定向古树名木大树主管部门申请办理审批手续"⟩
theorem rule_e79eae5b1b8a_31 (e : Evidence) :
    favorable (review check_e79eae5b1b8a_31 e) ↔ supported check_e79eae5b1b8a_31 e :=
  review_iff check_e79eae5b1b8a_31 e
example : tests check_e79eae5b1b8a_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第三十三条（节选）　移植古树名木大树的，应当办理移植登记，变更养护责任主体，更新古树名木大树电子信息数据库。
条件履责分支核对
-/
def check_e79eae5b1b8a_33 : Rule := ⟨"移植古树名木大树的", .caseFact, "", .duty, "办理移植登记，变更养护责任主体，更新古树名木大树电子信息数据库"⟩
theorem rule_e79eae5b1b8a_33 (e : Evidence) :
    favorable (review check_e79eae5b1b8a_33 e) ↔ supported check_e79eae5b1b8a_33 e :=
  review_iff check_e79eae5b1b8a_33 e
example : tests check_e79eae5b1b8a_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第二十四条（节选）　办案机关需要对本条例第十条规定的鉴定事项进行司法鉴定的，应当依法委托司法鉴定机构。
条件履责分支核对
-/
def check_7c4598d5db53_24 : Rule := ⟨"办案机关需要对本条例第十条规定的鉴定事项进行司法鉴定的", .caseFact, "", .duty, "依法委托司法鉴定机构"⟩
theorem rule_7c4598d5db53_24 (e : Evidence) :
    favorable (review check_7c4598d5db53_24 e) ↔ supported check_7c4598d5db53_24 e :=
  review_iff check_7c4598d5db53_24 e
example : tests check_7c4598d5db53_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第二十一条（节选）　国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的，县级以上人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_dd21c7ed0347_21 : Rule := ⟨"国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的", .caseFact, "县级以上人民政府", .duty, "将调整方案提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_dd21c7ed0347_21 (e : Evidence) :
    favorable (review check_dd21c7ed0347_21 e) ↔ supported check_dd21c7ed0347_21 e :=
  review_iff check_dd21c7ed0347_21 e
example : tests check_dd21c7ed0347_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第三十七条（节选）　各级人民代表大会常务委员会会议审议议案和有关报告时，本级人民政府或者有关部门、监察委员会、人民法院或者人民检察院应当派有关负责人员到会，听取意见，回答询问。
当时履责分支核对
-/
def check_dd21c7ed0347_37 : Rule := ⟨"各级人民代表大会常务委员会会议审议议案和有关报告时", .atEvent, "本级人民政府或者有关部门、监察委员会、人民法院或者人民检察院", .duty, "派有关负责人员到会，听取意见，回答询问"⟩
theorem rule_dd21c7ed0347_37 (e : Evidence) :
    favorable (review check_dd21c7ed0347_37 e) ↔ supported check_dd21c7ed0347_37 e :=
  review_iff check_dd21c7ed0347_37 e
example : tests check_dd21c7ed0347_37 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第十四条（节选）　每年1月31日前，规范性文件制定机关应当将上一年度制定、修改和废止的规范性文件目录报送相应的备案审查工作机构，并附电子文本。
事前履责分支核对
-/
def check_934a29169caa_14 : Rule := ⟨"每年1月31日前", .before, "规范性文件制定机关", .duty, "将上一年度制定、修改和废止的规范性文件目录报送相应的备案审查工作机构，并附电子文本"⟩
theorem rule_934a29169caa_14 (e : Evidence) :
    favorable (review check_934a29169caa_14 e) ↔ supported check_934a29169caa_14 e :=
  review_iff check_934a29169caa_14 e
example : tests check_934a29169caa_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第十五条（节选）　对规范性文件进行审查，发现规范性文件与党中央重大决策部署不相符或者与国家重大改革方向不一致的，应当提出意见。
条件履责分支核对
-/
def check_934a29169caa_15 : Rule := ⟨"对规范性文件进行审查，发现规范性文件与党中央重大决策部署不相符或者与国家重大改革方向不一致的", .caseFact, "", .duty, "提出意见"⟩
theorem rule_934a29169caa_15 (e : Evidence) :
    favorable (review check_934a29169caa_15 e) ↔ supported check_934a29169caa_15 e :=
  review_iff check_934a29169caa_15 e
example : tests check_934a29169caa_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第三十七条（节选）　制定机关根据书面审查意见修改、废止规范性文件的，应当将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定，报送备案。
条件履责分支核对
-/
def check_934a29169caa_37 : Rule := ⟨"制定机关根据书面审查意见修改、废止规范性文件的", .caseFact, "", .duty, "将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定，报送备案"⟩
theorem rule_934a29169caa_37 (e : Evidence) :
    favorable (review check_934a29169caa_37 e) ↔ supported check_934a29169caa_37 e :=
  review_iff check_934a29169caa_37 e
example : tests check_934a29169caa_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第三十八条（节选）　制定机关收到书面审查意见后逾期未报送书面处理意见的，备案审查工作机构、专门委员会、常委会其他工作机构可以向制定机关发函督促或者约谈制定机关有关负责人，要求制定机关限期报送书面处理意见。
条件授权分支核对
-/
def check_934a29169caa_38 : Rule := ⟨"制定机关收到书面审查意见后逾期未报送书面处理意见的", .caseFact, "备案审查工作机构、专门委员会、常委会其他工作机构", .permission, "向制定机关发函督促或者约谈制定机关有关负责人，要求制定机关限期报送书面处理意见"⟩
theorem rule_934a29169caa_38 (e : Evidence) :
    favorable (review check_934a29169caa_38 e) ↔ supported check_934a29169caa_38 e :=
  review_iff check_934a29169caa_38 e
example : tests check_934a29169caa_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第二十条（节选）　合同当事人一方认为格式条款违反本条例第十七条至第十九条规定，损害其合法权益的，可以向市场监管部门投诉。
条件授权分支核对
-/
def check_a9fce0a19e17_20 : Rule := ⟨"合同当事人一方认为格式条款违反本条例第十七条至第十九条规定，损害其合法权益的", .caseFact, "", .permission, "向市场监管部门投诉"⟩
theorem rule_a9fce0a19e17_20 (e : Evidence) :
    favorable (review check_a9fce0a19e17_20 e) ↔ supported check_a9fce0a19e17_20 e :=
  review_iff check_a9fce0a19e17_20 e
example : tests check_a9fce0a19e17_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第二十一条（节选）　其他行业主管部门或者行业组织提供的格式条款违反本条例规定的，市场监管部门应当提请有关行业主管部门或者行业组织予以修改。
条件履责分支核对
-/
def check_a9fce0a19e17_21 : Rule := ⟨"其他行业主管部门或者行业组织提供的格式条款违反本条例规定的", .caseFact, "市场监管部门", .duty, "提请有关行业主管部门或者行业组织予以修改"⟩
theorem rule_a9fce0a19e17_21 (e : Evidence) :
    favorable (review check_a9fce0a19e17_21 e) ↔ supported check_a9fce0a19e17_21 e :=
  review_iff check_a9fce0a19e17_21 e
example : tests check_a9fce0a19e17_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第二十八条（节选）　从事动物经营活动或者饲养动物的，应当采取有效措施，防止产生噪声干扰他人正常生活。
条件履责分支核对
-/
def check_b581e6e7ef0b_28 : Rule := ⟨"从事动物经营活动或者饲养动物的", .caseFact, "", .duty, "采取有效措施，防止产生噪声干扰他人正常生活"⟩
theorem rule_b581e6e7ef0b_28 (e : Evidence) :
    favorable (review check_b581e6e7ef0b_28 e) ↔ supported check_b581e6e7ef0b_28 e :=
  review_iff check_b581e6e7ef0b_28 e
example : tests check_b581e6e7ef0b_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第二十七条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_3f94a88eb82f_27 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_3f94a88eb82f_27 (e : Evidence) :
    favorable (review check_3f94a88eb82f_27 e) ↔ supported check_3f94a88eb82f_27 e :=
  review_iff check_3f94a88eb82f_27 e
example : tests check_3f94a88eb82f_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第三十四条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_3f94a88eb82f_34 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_3f94a88eb82f_34 (e : Evidence) :
    favorable (review check_3f94a88eb82f_34 e) ↔ supported check_3f94a88eb82f_34 e :=
  review_iff check_3f94a88eb82f_34 e
example : tests check_3f94a88eb82f_34 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第三十九条（节选）　房地产开发项目的工程质量、公共服务设施和市政公用基础设施竣工验收合格后，房地产开发企业申请住房和城乡建设、城乡规划等有关主管部门出具认可文件或者准许使用文件的，有关部门应当在法定期限内出具认可文件或者准许使用文件。
条件履责分支核对
-/
def check_ccc6e08697fc_39 : Rule := ⟨"房地产开发项目的工程质量、公共服务设施和市政公用基础设施竣工验收合格后，房地产开发企业申请住房和城乡建设、城乡规划等有关主管部门出具认可文件或者准许使用文件的", .caseFact, "有关部门", .duty, "在法定期限内出具认可文件或者准许使用文件"⟩
theorem rule_ccc6e08697fc_39 (e : Evidence) :
    favorable (review check_ccc6e08697fc_39 e) ↔ supported check_ccc6e08697fc_39 e :=
  review_iff check_ccc6e08697fc_39 e
example : tests check_ccc6e08697fc_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第四十四条（节选）　对到贫困地区兴办符合国家和本省产业政策的扶贫开发项目的公民、法人和其他组织，实现贫困人口脱贫的，有关部门应当依照国家有关规定优先给予税收优惠、社会保险补贴、职业培训补贴、贷款贴息、资金补助、风险补偿等优惠政策，并依照有关规定减免行政事业性收费。
条件履责分支核对
-/
def check_fbfe4831ebdb_44 : Rule := ⟨"对到贫困地区兴办符合国家和本省产业政策的扶贫开发项目的公民、法人和其他组织，实现贫困人口脱贫的", .caseFact, "有关部门", .duty, "依照国家有关规定优先给予税收优惠、社会保险补贴、职业培训补贴、贷款贴息、资金补助、风险补偿等优惠政策，并依照有关规定减免行政事业性收费"⟩
theorem rule_fbfe4831ebdb_44 (e : Evidence) :
    favorable (review check_fbfe4831ebdb_44 e) ↔ supported check_fbfe4831ebdb_44 e :=
  review_iff check_fbfe4831ebdb_44 e
example : tests check_fbfe4831ebdb_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第三十八条（节选）　因学校教职工在履行职务中故意或者重大过失造成的学生伤害事故，学校予以赔偿后，可以向有关责任人员追偿。
事后授权分支核对
-/
def check_df810be7c986_38 : Rule := ⟨"因学校教职工在履行职务中故意或者重大过失造成的学生伤害事故，学校予以赔偿后", .after, "", .permission, "向有关责任人员追偿"⟩
theorem rule_df810be7c986_38 (e : Evidence) :
    favorable (review check_df810be7c986_38 e) ↔ supported check_df810be7c986_38 e :=
  review_iff check_df810be7c986_38 e
example : tests check_df810be7c986_38 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第四十五条（节选）　村（居）民委员会发现其所在辖区内存在安全生产违法行为或者事故隐患的，应当进行劝导和制止，并向所在地乡镇人民政府、街道办事处或者有关部门报告。
条件履责分支核对
-/
def check_440172a91365_45 : Rule := ⟨"村（居）民委员会发现其所在辖区内存在安全生产违法行为或者事故隐患的", .caseFact, "", .duty, "进行劝导和制止，并向所在地乡镇人民政府、街道办事处或者有关部门报告"⟩
theorem rule_440172a91365_45 (e : Evidence) :
    favorable (review check_440172a91365_45 e) ↔ supported check_440172a91365_45 e :=
  review_iff check_440172a91365_45 e
example : tests check_440172a91365_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第五十条（节选）　因安全生产违法行为造成重大事故隐患或者导致重大事故，致使国家利益或者社会公共利益受到侵害的，人民检察院可以提起公益诉讼。
条件授权分支核对
-/
def check_440172a91365_50 : Rule := ⟨"因安全生产违法行为造成重大事故隐患或者导致重大事故，致使国家利益或者社会公共利益受到侵害的", .caseFact, "人民检察院", .permission, "提起公益诉讼"⟩
theorem rule_440172a91365_50 (e : Evidence) :
    favorable (review check_440172a91365_50 e) ↔ supported check_440172a91365_50 e :=
  review_iff check_440172a91365_50 e
example : tests check_440172a91365_50 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第二十八条（节选）　用人单位拒不改正的，县级以上总工会可以向当地人民政府有关部门发出工会劳动法律监督建议书，建议依法处理。
条件授权分支核对
-/
def check_43176c0f8570_28 : Rule := ⟨"用人单位拒不改正的", .caseFact, "县级以上总工会", .permission, "向当地人民政府有关部门发出工会劳动法律监督建议书，建议依法处理"⟩
theorem rule_43176c0f8570_28 (e : Evidence) :
    favorable (review check_43176c0f8570_28 e) ↔ supported check_43176c0f8570_28 e :=
  review_iff check_43176c0f8570_28 e
example : tests check_43176c0f8570_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第四十四条（节选）　因城乡建设确需拆除工人文化宫、工人疗养院等职工活动场所，或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_43176c0f8570_44 : Rule := ⟨"因城乡建设确需拆除工人文化宫、工人疗养院等职工活动场所，或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_43176c0f8570_44 (e : Evidence) :
    favorable (review check_43176c0f8570_44 e) ↔ supported check_43176c0f8570_44 e :=
  review_iff check_43176c0f8570_44 e
example : tests check_43176c0f8570_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第二十条（节选）　特许经营者经营期满或者提前终止特许经营权的，在移交市政公用设施时，市政公用事业主管部门应当按照特许经营协议做好原特许经营者与新特许经营者的交接工作，以保证市政公用产品供应或者服务的连续性与稳定性。
当时履责分支核对
-/
def check_68dfe638cb55_20 : Rule := ⟨"特许经营者经营期满或者提前终止特许经营权的，在移交市政公用设施时", .atEvent, "市政公用事业主管部门", .duty, "按照特许经营协议做好原特许经营者与新特许经营者的交接工作，以保证市政公用产品供应或者服务的连续性与稳定性"⟩
theorem rule_68dfe638cb55_20 (e : Evidence) :
    favorable (review check_68dfe638cb55_20 e) ↔ supported check_68dfe638cb55_20 e :=
  review_iff check_68dfe638cb55_20 e
example : tests check_68dfe638cb55_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第三十六条（节选）　广播电视台（站）因虚假报道，侵犯公民、法人和其他组织合法权益造成损失的，应当依法赔偿。
条件履责分支核对
-/
def check_375899f30040_36 : Rule := ⟨"广播电视台（站）因虚假报道，侵犯公民、法人和其他组织合法权益造成损失的", .caseFact, "", .duty, "依法赔偿"⟩
theorem rule_375899f30040_36 (e : Evidence) :
    favorable (review check_375899f30040_36 e) ↔ supported check_375899f30040_36 e :=
  review_iff check_375899f30040_36 e
example : tests check_375899f30040_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第二十二条（节选）　承包人承接工程后，应当按照工程规模和技术复杂程度组建相应的项目管理机构，配备相应的技术人员和管理人员，对工程进行管理。
事后履责分支核对
-/
def check_314e16b7b217_22 : Rule := ⟨"承包人承接工程后", .after, "", .duty, "按照工程规模和技术复杂程度组建相应的项目管理机构，配备相应的技术人员和管理人员，对工程进行管理"⟩
theorem rule_314e16b7b217_22 (e : Evidence) :
    favorable (review check_314e16b7b217_22 e) ↔ supported check_314e16b7b217_22 e :=
  review_iff check_314e16b7b217_22 e
example : tests check_314e16b7b217_22 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第二十四条（节选）　发包人依法将勘察、设计分别发包给多个勘察、设计单位的，应当选定一个勘察、设计单位作为主承包单位，负责整个项目勘察设计的总体协调及资料汇总工作；
条件履责分支核对
-/
def check_314e16b7b217_24 : Rule := ⟨"发包人依法将勘察、设计分别发包给多个勘察、设计单位的", .caseFact, "", .duty, "选定一个勘察、设计单位作为主承包单位，负责整个项目勘察设计的总体协调及资料汇总工作"⟩
theorem rule_314e16b7b217_24 (e : Evidence) :
    favorable (review check_314e16b7b217_24 e) ↔ supported check_314e16b7b217_24 e :=
  review_iff check_314e16b7b217_24 e
example : tests check_314e16b7b217_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第三十六条（节选）　申请人主要申请材料具备、仅办事指南确定的容缺受理申请材料欠缺的，政务服务机构可以先予受理，并当场一次性告知需要补正或者更正的内容，以及补正或者更正的期限。
条件授权分支核对
-/
def check_8c04426c8c57_36 : Rule := ⟨"申请人主要申请材料具备、仅办事指南确定的容缺受理申请材料欠缺的", .caseFact, "政务服务机构", .permission, "先予受理，并当场一次性告知需要补正或者更正的内容，以及补正或者更正的期限"⟩
theorem rule_8c04426c8c57_36 (e : Evidence) :
    favorable (review check_8c04426c8c57_36 e) ↔ supported check_8c04426c8c57_36 e :=
  review_iff check_8c04426c8c57_36 e
example : tests check_8c04426c8c57_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第三十五条（节选）　法人或者其他组织对政府数据开展脱敏、清洗、加工、建模、分析等数据服务时，应当构建安全可靠的数据开发环境，依照法律、法规履行安全管理责任，保护政府数据免受泄露、窃取、篡改、毁损与非法使用。
当时履责分支核对
-/
def check_edf5d9e01731_35 : Rule := ⟨"法人或者其他组织对政府数据开展脱敏、清洗、加工、建模、分析等数据服务时", .atEvent, "", .duty, "构建安全可靠的数据开发环境，依照法律、法规履行安全管理责任，保护政府数据免受泄露、窃取、篡改、毁损与非法使用"⟩
theorem rule_edf5d9e01731_35 (e : Evidence) :
    favorable (review check_edf5d9e01731_35 e) ↔ supported check_edf5d9e01731_35 e :=
  review_iff check_edf5d9e01731_35 e
example : tests check_edf5d9e01731_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第十八条（节选）　取得认定证书的新型墙体材料生产企业，符合规定条件的，可以按照规定向税务机关申请办理有关税收优惠。
条件授权分支核对
-/
def check_4a6f1fae5f98_18 : Rule := ⟨"取得认定证书的新型墙体材料生产企业，符合规定条件的", .caseFact, "", .permission, "按照规定向税务机关申请办理有关税收优惠"⟩
theorem rule_4a6f1fae5f98_18 (e : Evidence) :
    favorable (review check_4a6f1fae5f98_18 e) ↔ supported check_4a6f1fae5f98_18 e :=
  review_iff check_4a6f1fae5f98_18 e
example : tests check_4a6f1fae5f98_18 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第十三条（节选）　林地承包期内，当事人不履行合同义务或者履行义务不符合约定的，应当依法承担违约责任。
条件履责分支核对
-/
def check_8c6fef6b2cdb_13 : Rule := ⟨"林地承包期内，当事人不履行合同义务或者履行义务不符合约定的", .caseFact, "", .duty, "依法承担违约责任"⟩
theorem rule_8c6fef6b2cdb_13 (e : Evidence) :
    favorable (review check_8c6fef6b2cdb_13 e) ↔ supported check_8c6fef6b2cdb_13 e :=
  review_iff check_8c6fef6b2cdb_13 e
example : tests check_8c6fef6b2cdb_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第十三条（节选）　确需占用的，应当提供占用必要性说明、占用后对林木种质资源的影响及恢复或者补救方案，并经原设立机关同意。
条件履责分支核对
-/
def check_bf9b91065aed_13 : Rule := ⟨"确需占用的", .caseFact, "", .duty, "提供占用必要性说明、占用后对林木种质资源的影响及恢复或者补救方案，并经原设立机关同意"⟩
theorem rule_bf9b91065aed_13 (e : Evidence) :
    favorable (review check_bf9b91065aed_13 e) ↔ supported check_bf9b91065aed_13 e :=
  review_iff check_bf9b91065aed_13 e
example : tests check_bf9b91065aed_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第十条（节选）　森林、林木、林地权属明确，并依法取得国家统一式样林权证书的，可以依法流转。
条件授权分支核对
-/
def check_99079c04de67_10 : Rule := ⟨"森林、林木、林地权属明确，并依法取得国家统一式样林权证书的", .caseFact, "", .permission, "依法流转"⟩
theorem rule_99079c04de67_10 (e : Evidence) :
    favorable (review check_99079c04de67_10 e) ↔ supported check_99079c04de67_10 e :=
  review_iff check_99079c04de67_10 e
example : tests check_99079c04de67_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第十四条（节选）　单位或者个人通过招标、拍卖、公开协商等方式依法有偿取得宜林荒山荒地的林地经营权、使用权，经依法登记取得权属证书的，可以依法采取转让、出租、入股、抵押或者其他方式流转。
条件授权分支核对
-/
def check_99079c04de67_14 : Rule := ⟨"单位或者个人通过招标、拍卖、公开协商等方式依法有偿取得宜林荒山荒地的林地经营权、使用权，经依法登记取得权属证书的", .caseFact, "", .permission, "依法采取转让、出租、入股、抵押或者其他方式流转"⟩
theorem rule_99079c04de67_14 (e : Evidence) :
    favorable (review check_99079c04de67_14 e) ↔ supported check_99079c04de67_14 e :=
  review_iff check_99079c04de67_14 e
example : tests check_99079c04de67_14 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第四十条（节选）　森林火灾扑灭后，县级以上人民政府林业主管部门应当组织有关单位或者个人在当年或者次年采取更新造林措施，恢复火烧迹地森林植被。
事后履责分支核对
-/
def check_ac5a545a3520_40 : Rule := ⟨"森林火灾扑灭后", .after, "县级以上人民政府林业主管部门", .duty, "组织有关单位或者个人在当年或者次年采取更新造林措施，恢复火烧迹地森林植被"⟩
theorem rule_ac5a545a3520_40 (e : Evidence) :
    favorable (review check_ac5a545a3520_40 e) ↔ supported check_ac5a545a3520_40 e :=
  review_iff check_ac5a545a3520_40 e
example : tests check_ac5a545a3520_40 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第三十八条（节选）　建设单位组织绿色建筑项目竣工验收时，对达不到绿色建筑标准的，不得出具绿色建筑项目竣工验收合格报告。
条件禁令分支核对
-/
def check_0149c14be79d_38 : Rule := ⟨"建设单位组织绿色建筑项目竣工验收时，对达不到绿色建筑标准的", .caseFact, "", .ban, "出具绿色建筑项目竣工验收合格报告"⟩
theorem rule_0149c14be79d_38 (e : Evidence) :
    favorable (review check_0149c14be79d_38 e) ↔ supported check_0149c14be79d_38 e :=
  review_iff check_0149c14be79d_38 e
example : tests check_0149c14be79d_38 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第二条（节选）　在本省行政区域内从事气候资源开发利用和保护等相关活动的，应当遵守本条例。
条件履责分支核对
-/
def check_d084b077a4f8_2 : Rule := ⟨"在本省行政区域内从事气候资源开发利用和保护等相关活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_d084b077a4f8_2 (e : Evidence) :
    favorable (review check_d084b077a4f8_2 e) ↔ supported check_d084b077a4f8_2 e :=
  review_iff check_d084b077a4f8_2 e
example : tests check_d084b077a4f8_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第十九条（节选）　现有资料不能满足需求，需要使用非气象主管机构提供的气候资源监测资料的，应当经省气象主管机构审查。
条件履责分支核对
-/
def check_d084b077a4f8_19 : Rule := ⟨"现有资料不能满足需求，需要使用非气象主管机构提供的气候资源监测资料的", .caseFact, "", .duty, "经省气象主管机构审查"⟩
theorem rule_d084b077a4f8_19 (e : Evidence) :
    favorable (review check_d084b077a4f8_19 e) ↔ supported check_d084b077a4f8_19 e :=
  review_iff check_d084b077a4f8_19 e
example : tests check_d084b077a4f8_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第二十二条（节选）　在通航水域上进行施工作业，可能影响通航或者暂时中断通航的，建设单位应当按照国家有关规定和技术要求设置航标等设施，并负责维护管理。
条件履责分支核对
-/
def check_0b4121f8d584_22 : Rule := ⟨"在通航水域上进行施工作业，可能影响通航或者暂时中断通航的", .caseFact, "建设单位", .duty, "按照国家有关规定和技术要求设置航标等设施，并负责维护管理"⟩
theorem rule_0b4121f8d584_22 (e : Evidence) :
    favorable (review check_0b4121f8d584_22 e) ↔ supported check_0b4121f8d584_22 e :=
  review_iff check_0b4121f8d584_22 e
example : tests check_0b4121f8d584_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第四十条（节选）　确实无法避让，需要拆迁永久性测量标志或者使永久性测量标志失去使用效能的，建设单位应当按照国家和省有关规定报批。
条件履责分支核对
-/
def check_67148e06e594_40 : Rule := ⟨"确实无法避让，需要拆迁永久性测量标志或者使永久性测量标志失去使用效能的", .caseFact, "建设单位", .duty, "按照国家和省有关规定报批"⟩
theorem rule_67148e06e594_40 (e : Evidence) :
    favorable (review check_67148e06e594_40 e) ↔ supported check_67148e06e594_40 e :=
  review_iff check_67148e06e594_40 e
example : tests check_67148e06e594_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第二十九条（节选）　因生态保护等公共利益需要，造成湿地所有者或者使用者合法权益受到损害的，县级以上人民政府应当给予补偿。
条件履责分支核对
-/
def check_e9596a42e5c3_29 : Rule := ⟨"因生态保护等公共利益需要，造成湿地所有者或者使用者合法权益受到损害的", .caseFact, "县级以上人民政府", .duty, "给予补偿"⟩
theorem rule_e9596a42e5c3_29 (e : Evidence) :
    favorable (review check_e9596a42e5c3_29 e) ↔ supported check_e9596a42e5c3_29 e :=
  review_iff check_e9596a42e5c3_29 e
example : tests check_e9596a42e5c3_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第十二条（节选）　新建住宅安装电梯、既有住宅加装电梯和公众聚集场所的电梯，供电系统未设置双回路供电的，应当配置备用电源或者安装电梯应急平层装置。
条件履责分支核对
-/
def check_66b9ba44518c_12 : Rule := ⟨"新建住宅安装电梯、既有住宅加装电梯和公众聚集场所的电梯，供电系统未设置双回路供电的", .caseFact, "", .duty, "配置备用电源或者安装电梯应急平层装置"⟩
theorem rule_66b9ba44518c_12 (e : Evidence) :
    favorable (review check_66b9ba44518c_12 e) ↔ supported check_66b9ba44518c_12 e :=
  review_iff check_66b9ba44518c_12 e
example : tests check_66b9ba44518c_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第四十五条（节选）　出现矿产品供需严重失衡、经济社会发展和人民生活受到重大影响等矿产资源应急状态时，省人民政府应当按照职责权限及时启动应急响应，依法采取应急处置措施，维护市场秩序。
当时履责分支核对
-/
def check_7d8b127ab40a_45 : Rule := ⟨"出现矿产品供需严重失衡、经济社会发展和人民生活受到重大影响等矿产资源应急状态时", .atEvent, "省人民政府", .duty, "按照职责权限及时启动应急响应，依法采取应急处置措施，维护市场秩序"⟩
theorem rule_7d8b127ab40a_45 (e : Evidence) :
    favorable (review check_7d8b127ab40a_45 e) ↔ supported check_7d8b127ab40a_45 e :=
  review_iff check_7d8b127ab40a_45 e
example : tests check_7d8b127ab40a_45 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第六条（节选）　公民、法人及其他组织承认《中国红十字会章程》并缴纳会费的，可以自愿参加红十字会，成为红十字会的个人会员或者团体会员。
条件授权分支核对
-/
def check_3f23b75b7416_6 : Rule := ⟨"公民、法人及其他组织承认《中国红十字会章程》并缴纳会费的", .caseFact, "", .permission, "自愿参加红十字会，成为红十字会的个人会员或者团体会员"⟩
theorem rule_3f23b75b7416_6 (e : Evidence) :
    favorable (review check_3f23b75b7416_6 e) ↔ supported check_3f23b75b7416_6 e :=
  review_iff check_3f23b75b7416_6 e
example : tests check_3f23b75b7416_6 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第十八条（节选）　属于可移动红色资源的，应当登记建档，并在符合保护要求的专门场所或者设施妥善保管。
条件履责分支核对
-/
def check_de3c6091d0b1_18 : Rule := ⟨"属于可移动红色资源的", .caseFact, "", .duty, "登记建档，并在符合保护要求的专门场所或者设施妥善保管"⟩
theorem rule_de3c6091d0b1_18 (e : Evidence) :
    favorable (review check_de3c6091d0b1_18 e) ↔ supported check_de3c6091d0b1_18 e :=
  review_iff check_de3c6091d0b1_18 e
example : tests check_de3c6091d0b1_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第三十二条（节选）　见义勇为人员及其近亲属遭受人身伤害、精神伤害或者财产损失，符合法律援助条件的，法律援助机构应当优先提供法律援助。
条件履责分支核对
-/
def check_fd11b7e61055_32 : Rule := ⟨"见义勇为人员及其近亲属遭受人身伤害、精神伤害或者财产损失，符合法律援助条件的", .caseFact, "法律援助机构", .duty, "优先提供法律援助"⟩
theorem rule_fd11b7e61055_32 (e : Evidence) :
    favorable (review check_fd11b7e61055_32 e) ↔ supported check_fd11b7e61055_32 e :=
  review_iff check_fd11b7e61055_32 e
example : tests check_fd11b7e61055_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第三十二条（节选）　因国家和本省重点工程项目，以及县级以上人民政府及其有关部门批准的基础设施、公共事业和民生项目建设确需占用或者征收、征用国家二级公益林和地方公益林的，应当依法办理审批手续。
条件履责分支核对
-/
def check_346715be7abf_32 : Rule := ⟨"因国家和本省重点工程项目，以及县级以上人民政府及其有关部门批准的基础设施、公共事业和民生项目建设确需占用或者征收、征用国家二级公益林和地方公益林的", .caseFact, "", .duty, "依法办理审批手续"⟩
theorem rule_346715be7abf_32 (e : Evidence) :
    favorable (review check_346715be7abf_32 e) ↔ supported check_346715be7abf_32 e :=
  review_iff check_346715be7abf_32 e
example : tests check_346715be7abf_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第六条（节选）　编制土地利用总体规划、城市总体规划和其他涉及防洪的综合性、专业性规划以及进行重大建设项目布局时，必须进行防洪除涝方面的专项规划或者论证，确保防洪安全。
当时履责分支核对
-/
def check_a817a50ad380_6 : Rule := ⟨"编制土地利用总体规划、城市总体规划和其他涉及防洪的综合性、专业性规划以及进行重大建设项目布局时", .atEvent, "", .duty, "进行防洪除涝方面的专项规划或者论证，确保防洪安全"⟩
theorem rule_a817a50ad380_6 (e : Evidence) :
    favorable (review check_a817a50ad380_6 e) ↔ supported check_a817a50ad380_6 e :=
  review_iff check_a817a50ad380_6 e
example : tests check_a817a50ad380_6 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第四十八条（节选）　特许经营期间，因不可抗力无法正常经营时，可以提前终止特许经营权。
当时授权分支核对
-/
def check_5398ec2875e1_48 : Rule := ⟨"特许经营期间，因不可抗力无法正常经营时", .atEvent, "", .permission, "提前终止特许经营权"⟩
theorem rule_5398ec2875e1_48 (e : Evidence) :
    favorable (review check_5398ec2875e1_48 e) ↔ supported check_5398ec2875e1_48 e :=
  review_iff check_5398ec2875e1_48 e
example : tests check_5398ec2875e1_48 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
