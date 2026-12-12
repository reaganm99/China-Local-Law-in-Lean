import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第九条（节选）　现有中小学、幼儿园用地面积、校舍建筑面积未达到国家规定标准的，在城乡建设改造时，城乡规划行政主管部门应当结合中小学、幼儿园建设布点、布局专项规划，按照国家标准统筹优先解决。
当时履责分支核对
-/
def check_2bcc2f292a39_9 : Rule := ⟨"现有中小学、幼儿园用地面积、校舍建筑面积未达到国家规定标准的，在城乡建设改造时", .atEvent, "城乡规划行政主管部门", .duty, "结合中小学、幼儿园建设布点、布局专项规划，按照国家标准统筹优先解决"⟩
theorem rule_2bcc2f292a39_9 (e : Evidence) :
    favorable (review check_2bcc2f292a39_9 e) ↔ supported check_2bcc2f292a39_9 e :=
  review_iff check_2bcc2f292a39_9 e
example : tests check_2bcc2f292a39_9 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第十六条（节选）　学校在组织学生进行体育活动时，应当开展安全教育，确保场地、设备、器材的安全可靠，落实安全防护措施。
当时履责分支核对
-/
def check_72f7661f52a4_16 : Rule := ⟨"学校在组织学生进行体育活动时", .atEvent, "", .duty, "开展安全教育，确保场地、设备、器材的安全可靠，落实安全防护措施"⟩
theorem rule_72f7661f52a4_16 (e : Evidence) :
    favorable (review check_72f7661f52a4_16 e) ↔ supported check_72f7661f52a4_16 e :=
  review_iff check_72f7661f52a4_16 e
example : tests check_72f7661f52a4_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第十三条（节选）　议案审查委员会、有关专门委员会在大会闭会后审议主席团交付审议的代表议案，认为所涉及的问题属于常委会职权范围内的，议案审查委员会、有关专门委员会应当在审议结果报告中提出明确意见，提请常委会主任会议决定是否列入常委会议程。
条件履责分支核对
-/
def check_d6e0292b4402_13 : Rule := ⟨"议案审查委员会、有关专门委员会在大会闭会后审议主席团交付审议的代表议案，认为所涉及的问题属于常委会职权范围内的", .caseFact, "议案审查委员会、有关专门委员会", .duty, "在审议结果报告中提出明确意见，提请常委会主任会议决定是否列入常委会议程"⟩
theorem rule_d6e0292b4402_13 (e : Evidence) :
    favorable (review check_d6e0292b4402_13 e) ↔ supported check_d6e0292b4402_13 e :=
  review_iff check_d6e0292b4402_13 e
example : tests check_d6e0292b4402_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第十五条（节选）　列入大会议程，经大会表决通过的代表议案，在大会闭会后，常委会应当将市人民代表大会关于议案的相关决议或者决定，连同议案文本，分别交有关专门委员会、常委会有关工作机构、市人民政府、市中级人民法院、市人民检察院以及其他有关机关实施。
事后履责分支核对
-/
def check_d6e0292b4402_15 : Rule := ⟨"列入大会议程，经大会表决通过的代表议案，在大会闭会后", .after, "常委会", .duty, "将市人民代表大会关于议案的相关决议或者决定，连同议案文本，分别交有关专门委员会、常委会有关工作机构、市人民政府、市中级人民法院、市人民检察院以及其他有关机关实施"⟩
theorem rule_d6e0292b4402_15 (e : Evidence) :
    favorable (review check_d6e0292b4402_15 e) ↔ supported check_d6e0292b4402_15 e :=
  review_iff check_d6e0292b4402_15 e
example : tests check_d6e0292b4402_15 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二十八条（节选）　市人民代表大会举行会议期间，大会秘书处和有关的代表团应当根据需要为少数民族代表在语言文字、生活习惯等方面提供必要的服务。
期间履责分支核对
-/
def check_2a43a59234a9_28 : Rule := ⟨"市人民代表大会举行会议期间", .during, "大会秘书处和有关的代表团", .duty, "根据需要为少数民族代表在语言文字、生活习惯等方面提供必要的服务"⟩
theorem rule_2a43a59234a9_28 (e : Evidence) :
    favorable (review check_2a43a59234a9_28 e) ↔ supported check_2a43a59234a9_28 e :=
  review_iff check_2a43a59234a9_28 e
example : tests check_2a43a59234a9_28 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六十条（节选）　市人民代表大会闭会期间，市人民政府市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长缺位的，市人民代表大会常务委员会可以分别在市人民政府副市长、市监察委员会副主任、市中级人民法院副院长、市人民检察院副检察长中决定代理人选。
条件授权分支核对
-/
def check_2a43a59234a9_60 : Rule := ⟨"市人民代表大会闭会期间，市人民政府市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长缺位的", .caseFact, "市人民代表大会常务委员会", .permission, "分别在市人民政府副市长、市监察委员会副主任、市中级人民法院副院长、市人民检察院副检察长中决定代理人选"⟩
theorem rule_2a43a59234a9_60 (e : Evidence) :
    favorable (review check_2a43a59234a9_60 e) ↔ supported check_2a43a59234a9_60 e :=
  review_iff check_2a43a59234a9_60 e
example : tests check_2a43a59234a9_60 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第二十七条（节选）　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有建设用地使用权的，建设单位在报送有关部门批准或者核准前，应当向城乡规划主管部门申请核发建设项目选址意见书。
事前履责分支核对
-/
def check_56aa018d56cd_27 : Rule := ⟨"按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有建设用地使用权的，建设单位在报送有关部门批准或者核准前", .before, "", .duty, "向城乡规划主管部门申请核发建设项目选址意见书"⟩
theorem rule_56aa018d56cd_27 (e : Evidence) :
    favorable (review check_56aa018d56cd_27 e) ↔ supported check_56aa018d56cd_27 e :=
  review_iff check_56aa018d56cd_27 e
example : tests check_56aa018d56cd_27 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第四十五条（节选）　建设单位或者个人在对建设工程组织竣工验收前，应当清理施工场地、拆除临时设施，申请规划核实。
事前履责分支核对
-/
def check_56aa018d56cd_45 : Rule := ⟨"建设单位或者个人在对建设工程组织竣工验收前", .before, "", .duty, "清理施工场地、拆除临时设施，申请规划核实"⟩
theorem rule_56aa018d56cd_45 (e : Evidence) :
    favorable (review check_56aa018d56cd_45 e) ↔ supported check_56aa018d56cd_45 e :=
  review_iff check_56aa018d56cd_45 e
example : tests check_56aa018d56cd_45 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第十八条（节选）　因城市建设需要进行城市地下管线迁改的，管线权属和使用单位应当积极配合，按照规划批准的要求完成迁改工作。
条件履责分支核对
-/
def check_7ada2b8e38d2_18 : Rule := ⟨"因城市建设需要进行城市地下管线迁改的", .caseFact, "管线权属和使用单位", .duty, "积极配合，按照规划批准的要求完成迁改工作"⟩
theorem rule_7ada2b8e38d2_18 (e : Evidence) :
    favorable (review check_7ada2b8e38d2_18 e) ↔ supported check_7ada2b8e38d2_18 e :=
  review_iff check_7ada2b8e38d2_18 e
example : tests check_7ada2b8e38d2_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第十八条（节选）　对先行登记的证据进行保存时，执法人员应当会同当事人或者证人对证据的名称、数量、特征等进行登记，开具先行登记保存证据清单。
当时履责分支核对
-/
def check_e0b7f11ad147_18 : Rule := ⟨"对先行登记的证据进行保存时", .atEvent, "执法人员", .duty, "会同当事人或者证人对证据的名称、数量、特征等进行登记，开具先行登记保存证据清单"⟩
theorem rule_e0b7f11ad147_18 (e : Evidence) :
    favorable (review check_e0b7f11ad147_18 e) ↔ supported check_e0b7f11ad147_18 e :=
  review_iff check_e0b7f11ad147_18 e
example : tests check_e0b7f11ad147_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第三十六条（节选）　城市管理综合行政执法部门及其执法人员在执法过程中违法行使职权，侵害公民、法人或者其他组织合法权益的，应当依法赔偿。
条件履责分支核对
-/
def check_e0b7f11ad147_36 : Rule := ⟨"城市管理综合行政执法部门及其执法人员在执法过程中违法行使职权，侵害公民、法人或者其他组织合法权益的", .caseFact, "", .duty, "依法赔偿"⟩
theorem rule_e0b7f11ad147_36 (e : Evidence) :
    favorable (review check_e0b7f11ad147_36 e) ↔ supported check_e0b7f11ad147_36 e :=
  review_iff check_e0b7f11ad147_36 e
example : tests check_e0b7f11ad147_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第三十一条（节选）　从事洗车、洗浴、游泳、水上娱乐等业务的，应当安装节约用水设施、设备，提高水的利用率。
条件履责分支核对
-/
def check_07a174633bef_31 : Rule := ⟨"从事洗车、洗浴、游泳、水上娱乐等业务的", .caseFact, "", .duty, "安装节约用水设施、设备，提高水的利用率"⟩
theorem rule_07a174633bef_31 (e : Evidence) :
    favorable (review check_07a174633bef_31 e) ↔ supported check_07a174633bef_31 e :=
  review_iff check_07a174633bef_31 e
example : tests check_07a174633bef_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第二十一条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门对违反法律、法规规定排放大气污染物，造成或者可能造成严重大气污染、破坏生态等后果，或者有关证据可能灭失、被隐匿的，可以依法查封、扣押企业事业单位和其他生产经营者的有关场所、船舶、设施、设备、工具、物品。
条件授权分支核对
-/
def check_2de1d706e95b_21 : Rule := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门对违反法律、法规规定排放大气污染物，造成或者可能造成严重大气污染、破坏生态等后果，或者有关证据可能灭失、被隐匿的", .caseFact, "", .permission, "依法查封、扣押企业事业单位和其他生产经营者的有关场所、船舶、设施、设备、工具、物品"⟩
theorem rule_2de1d706e95b_21 (e : Evidence) :
    favorable (review check_2de1d706e95b_21 e) ↔ supported check_2de1d706e95b_21 e :=
  review_iff check_2de1d706e95b_21 e
example : tests check_2de1d706e95b_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第三十一条（节选）　用人单位单方解除与劳动者的劳动关系，引起劳动争议，经劳动争议仲裁委员会或者人民法院裁决撤销单位原决定的，用人单位应当按照该劳动者原工资标准支付其在仲裁、诉讼期间的工资。
条件履责分支核对
-/
def check_3aa9a383fe68_31 : Rule := ⟨"用人单位单方解除与劳动者的劳动关系，引起劳动争议，经劳动争议仲裁委员会或者人民法院裁决撤销单位原决定的", .caseFact, "用人单位", .duty, "按照该劳动者原工资标准支付其在仲裁、诉讼期间的工资"⟩
theorem rule_3aa9a383fe68_31 (e : Evidence) :
    favorable (review check_3aa9a383fe68_31 e) ↔ supported check_3aa9a383fe68_31 e :=
  review_iff check_3aa9a383fe68_31 e
example : tests check_3aa9a383fe68_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第二十一条（节选）　村务公开监督小组和民主理财小组成员失职的，可以由村民会议、村民小组会议或者村民代表会议决定终止其成员资格。
条件授权分支核对
-/
def check_b486ba50a4e7_21 : Rule := ⟨"村务公开监督小组和民主理财小组成员失职的", .caseFact, "", .permission, "由村民会议、村民小组会议或者村民代表会议决定终止其成员资格"⟩
theorem rule_b486ba50a4e7_21 (e : Evidence) :
    favorable (review check_b486ba50a4e7_21 e) ↔ supported check_b486ba50a4e7_21 e :=
  review_iff check_b486ba50a4e7_21 e
example : tests check_b486ba50a4e7_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第十三条（节选）　本市国家机关、事业单位、国有企业招录（聘）工作人员时，应当按照残疾人就业安置规定，在残疾人中依照公开、公平、公正、竞争择优的原则和程序，招录(聘)符合岗位要求的残疾人。
当时履责分支核对
-/
def check_dce70bc5af7f_13 : Rule := ⟨"本市国家机关、事业单位、国有企业招录（聘）工作人员时", .atEvent, "", .duty, "按照残疾人就业安置规定，在残疾人中依照公开、公平、公正、竞争择优的原则和程序，招录(聘)符合岗位要求的残疾人"⟩
theorem rule_dce70bc5af7f_13 (e : Evidence) :
    favorable (review check_dce70bc5af7f_13 e) ↔ supported check_dce70bc5af7f_13 e :=
  review_iff check_dce70bc5af7f_13 e
example : tests check_dce70bc5af7f_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二十一条（节选）　已成立业主大会、选举产生业主委员会的，乡（镇）人民政府、街道办事处应当解散物业管理委员会。
条件履责分支核对
-/
def check_d9b6de488bcc_21 : Rule := ⟨"已成立业主大会、选举产生业主委员会的", .caseFact, "乡（镇）人民政府、街道办事处", .duty, "解散物业管理委员会"⟩
theorem rule_d9b6de488bcc_21 (e : Evidence) :
    favorable (review check_d9b6de488bcc_21 e) ↔ supported check_d9b6de488bcc_21 e :=
  review_iff check_d9b6de488bcc_21 e
example : tests check_d9b6de488bcc_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第二十八条（节选）　机动车转弯、变更车道、超车、掉头、靠路边停车的，应当提前在30米以外开启转向灯，同时确认安全。
条件履责分支核对
-/
def check_fbea430a187b_28 : Rule := ⟨"机动车转弯、变更车道、超车、掉头、靠路边停车的", .caseFact, "", .duty, "提前在30米以外开启转向灯，同时确认安全"⟩
theorem rule_fbea430a187b_28 (e : Evidence) :
    favorable (review check_fbea430a187b_28 e) ↔ supported check_fbea430a187b_28 e :=
  review_iff check_fbea430a187b_28 e
example : tests check_fbea430a187b_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
