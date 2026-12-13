import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第三十条（节选）　居家养老服务机构依法享受税费优惠，使用水、电、燃气、有线电视、宽带网络等应当按照居民生活类价格执行。
义务限定核对·依据或标准
-/
def check_d74f3835b931_30 : Rule :=
  ⟨"居家养老服务机构依法享受税费优惠，使用水、电、燃气、有线电视、宽带网络等应当", .basis, "按照居民生活类价格执行"⟩
theorem rule_d74f3835b931_30 (e : Evidence) :
    (review check_d74f3835b931_30 e = .matched ↔
      e.scope check_d74f3835b931_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_d74f3835b931_30.conduct = .yes ∧ e.qualification check_d74f3835b931_30.aspect check_d74f3835b931_30.conduct = .yes) ∧
    (review check_d74f3835b931_30 e = .wrongQualification ↔
      e.scope check_d74f3835b931_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_d74f3835b931_30.conduct = .yes ∧ e.qualification check_d74f3835b931_30.aspect check_d74f3835b931_30.conduct = .no) :=
  outcomes check_d74f3835b931_30 e
example : tests check_d74f3835b931_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第五条（节选）　专门委员会成员的人选，必须在省人民代表大会代表中提名。
义务限定核对·时间地点或场合
-/
def check_810702b3ed5d_5 : Rule :=
  ⟨"专门委员会成员的人选，必须", .occasion, "在省人民代表大会代表中提名"⟩
theorem rule_810702b3ed5d_5 (e : Evidence) :
    (review check_810702b3ed5d_5 e = .matched ↔
      e.scope check_810702b3ed5d_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_810702b3ed5d_5.conduct = .yes ∧ e.qualification check_810702b3ed5d_5.aspect check_810702b3ed5d_5.conduct = .yes) ∧
    (review check_810702b3ed5d_5 e = .wrongQualification ↔
      e.scope check_810702b3ed5d_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_810702b3ed5d_5.conduct = .yes ∧ e.qualification check_810702b3ed5d_5.aspect check_810702b3ed5d_5.conduct = .no) :=
  outcomes check_810702b3ed5d_5 e
example : tests check_810702b3ed5d_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省保护华侨投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286422002315
原文节选
第六条（节选）　各级政府及其职能部门对设立华侨投资企业的审批登记，必须在受理申请人按规定报送的全部文件之日起，在规定的工作日内完成审批登记手续。
义务限定核对·时间地点或场合
-/
def check_00e72ec6a4c3_6 : Rule :=
  ⟨"各级政府及其职能部门对设立华侨投资企业的审批登记，必须", .occasion, "在受理申请人按规定报送的全部文件之日起，在规定的工作日内完成审批登记手续"⟩
theorem rule_00e72ec6a4c3_6 (e : Evidence) :
    (review check_00e72ec6a4c3_6 e = .matched ↔
      e.scope check_00e72ec6a4c3_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_00e72ec6a4c3_6.conduct = .yes ∧ e.qualification check_00e72ec6a4c3_6.aspect check_00e72ec6a4c3_6.conduct = .yes) ∧
    (review check_00e72ec6a4c3_6 e = .wrongQualification ↔
      e.scope check_00e72ec6a4c3_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_00e72ec6a4c3_6.conduct = .yes ∧ e.qualification check_00e72ec6a4c3_6.aspect check_00e72ec6a4c3_6.conduct = .no) :=
  outcomes check_00e72ec6a4c3_6 e
example : tests check_00e72ec6a4c3_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第三十九条（节选）　土地使用权人应当按照合同规定的规划条件和期限开发、利用集体经营性建设用地。
义务限定核对·依据或标准
-/
def check_a6764ba02342_39 : Rule :=
  ⟨"土地使用权人应当", .basis, "按照合同规定的规划条件和期限开发、利用集体经营性建设用地"⟩
theorem rule_a6764ba02342_39 (e : Evidence) :
    (review check_a6764ba02342_39 e = .matched ↔
      e.scope check_a6764ba02342_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_a6764ba02342_39.conduct = .yes ∧ e.qualification check_a6764ba02342_39.aspect check_a6764ba02342_39.conduct = .yes) ∧
    (review check_a6764ba02342_39 e = .wrongQualification ↔
      e.scope check_a6764ba02342_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_a6764ba02342_39.conduct = .yes ∧ e.qualification check_a6764ba02342_39.aspect check_a6764ba02342_39.conduct = .no) :=
  outcomes check_a6764ba02342_39 e
example : tests check_a6764ba02342_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第七条（节选）　总质量不小于一万二千千克的货车和总质量大于三千五百千克的挂车应当在后部设置车身反光标识，反光标识应能体现机动车后部宽度。
义务限定核对·时间地点或场合
-/
def check_cfc84faa2a5f_7 : Rule :=
  ⟨"总质量不小于一万二千千克的货车和总质量大于三千五百千克的挂车应当", .occasion, "在后部设置车身反光标识，反光标识应能体现机动车后部宽度"⟩
theorem rule_cfc84faa2a5f_7 (e : Evidence) :
    (review check_cfc84faa2a5f_7 e = .matched ↔
      e.scope check_cfc84faa2a5f_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_cfc84faa2a5f_7.conduct = .yes ∧ e.qualification check_cfc84faa2a5f_7.aspect check_cfc84faa2a5f_7.conduct = .yes) ∧
    (review check_cfc84faa2a5f_7 e = .wrongQualification ↔
      e.scope check_cfc84faa2a5f_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_cfc84faa2a5f_7.conduct = .yes ∧ e.qualification check_cfc84faa2a5f_7.aspect check_cfc84faa2a5f_7.conduct = .no) :=
  outcomes check_cfc84faa2a5f_7 e
example : tests check_cfc84faa2a5f_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第十三条（节选）　每次选举前应当对上届选民登记以后新满十八周岁的、新迁入本社区具有选民资格的和被剥夺政治权利期满后恢复政治权利的人员，予以补充登记。
义务限定核对·所涉对象
-/
def check_0e1c11fbaba7_13 : Rule :=
  ⟨"每次选举前应当", .target, "对上届选民登记以后新满十八周岁的、新迁入本社区具有选民资格的和被剥夺政治权利期满后恢复政治权利的人员，予以补充登记"⟩
theorem rule_0e1c11fbaba7_13 (e : Evidence) :
    (review check_0e1c11fbaba7_13 e = .matched ↔
      e.scope check_0e1c11fbaba7_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_0e1c11fbaba7_13.conduct = .yes ∧ e.qualification check_0e1c11fbaba7_13.aspect check_0e1c11fbaba7_13.conduct = .yes) ∧
    (review check_0e1c11fbaba7_13 e = .wrongQualification ↔
      e.scope check_0e1c11fbaba7_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_0e1c11fbaba7_13.conduct = .yes ∧ e.qualification check_0e1c11fbaba7_13.aspect check_0e1c11fbaba7_13.conduct = .no) :=
  outcomes check_0e1c11fbaba7_13 e
example : tests check_0e1c11fbaba7_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第二十一条（节选）　建设工程项目技术负责人和施工管理负责人应当对建设工程的施工质量承担相应的责任。
义务限定核对·所涉对象
-/
def check_e9cdd2da3691_21 : Rule :=
  ⟨"建设工程项目技术负责人和施工管理负责人应当", .target, "对建设工程的施工质量承担相应的责任"⟩
theorem rule_e9cdd2da3691_21 (e : Evidence) :
    (review check_e9cdd2da3691_21 e = .matched ↔
      e.scope check_e9cdd2da3691_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_e9cdd2da3691_21.conduct = .yes ∧ e.qualification check_e9cdd2da3691_21.aspect check_e9cdd2da3691_21.conduct = .yes) ∧
    (review check_e9cdd2da3691_21 e = .wrongQualification ↔
      e.scope check_e9cdd2da3691_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_e9cdd2da3691_21.conduct = .yes ∧ e.qualification check_e9cdd2da3691_21.aspect check_e9cdd2da3691_21.conduct = .no) :=
  outcomes check_e9cdd2da3691_21 e
example : tests check_e9cdd2da3691_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第二十六条（节选）　鼓励依法设立志愿服务基金，志愿服务基金应当用于资助志愿服务项目开展、志愿者培训、志愿者表彰、志愿者权益保障、志愿者救助等。
义务限定核对·用途限定
-/
def check_6a930fcade2b_26 : Rule :=
  ⟨"鼓励依法设立志愿服务基金，志愿服务基金应当", .purpose, "用于资助志愿服务项目开展、志愿者培训、志愿者表彰、志愿者权益保障、志愿者救助等"⟩
theorem rule_6a930fcade2b_26 (e : Evidence) :
    (review check_6a930fcade2b_26 e = .matched ↔
      e.scope check_6a930fcade2b_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_6a930fcade2b_26.conduct = .yes ∧ e.qualification check_6a930fcade2b_26.aspect check_6a930fcade2b_26.conduct = .yes) ∧
    (review check_6a930fcade2b_26 e = .wrongQualification ↔
      e.scope check_6a930fcade2b_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_6a930fcade2b_26.conduct = .yes ∧ e.qualification check_6a930fcade2b_26.aspect check_6a930fcade2b_26.conduct = .no) :=
  outcomes check_6a930fcade2b_26 e
example : tests check_6a930fcade2b_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第十三条（节选）　每次选举前应当对上届选民登记以后新满十八周岁的、新迁入本村具有选民资格的和被剥夺政治权利期满后恢复政治权利的选民，予以补充登记。
义务限定核对·所涉对象
-/
def check_ef70b5ebcc81_13 : Rule :=
  ⟨"每次选举前应当", .target, "对上届选民登记以后新满十八周岁的、新迁入本村具有选民资格的和被剥夺政治权利期满后恢复政治权利的选民，予以补充登记"⟩
theorem rule_ef70b5ebcc81_13 (e : Evidence) :
    (review check_ef70b5ebcc81_13 e = .matched ↔
      e.scope check_ef70b5ebcc81_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_ef70b5ebcc81_13.conduct = .yes ∧ e.qualification check_ef70b5ebcc81_13.aspect check_ef70b5ebcc81_13.conduct = .yes) ∧
    (review check_ef70b5ebcc81_13 e = .wrongQualification ↔
      e.scope check_ef70b5ebcc81_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_ef70b5ebcc81_13.conduct = .yes ∧ e.qualification check_ef70b5ebcc81_13.aspect check_ef70b5ebcc81_13.conduct = .no) :=
  outcomes check_ef70b5ebcc81_13 e
example : tests check_ef70b5ebcc81_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第二十五条（节选）　投票结束后，所有投票箱应当于当日集中在选举大会会场或者中心投票站开箱计票。
义务限定核对·时间地点或场合
-/
def check_ef70b5ebcc81_25 : Rule :=
  ⟨"投票结束后，所有投票箱应当", .occasion, "于当日集中在选举大会会场或者中心投票站开箱计票"⟩
theorem rule_ef70b5ebcc81_25 (e : Evidence) :
    (review check_ef70b5ebcc81_25 e = .matched ↔
      e.scope check_ef70b5ebcc81_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_ef70b5ebcc81_25.conduct = .yes ∧ e.qualification check_ef70b5ebcc81_25.aspect check_ef70b5ebcc81_25.conduct = .yes) ∧
    (review check_ef70b5ebcc81_25 e = .wrongQualification ↔
      e.scope check_ef70b5ebcc81_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_ef70b5ebcc81_25.conduct = .yes ∧ e.qualification check_ef70b5ebcc81_25.aspect check_ef70b5ebcc81_25.conduct = .no) :=
  outcomes check_ef70b5ebcc81_25 e
example : tests check_ef70b5ebcc81_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第八条（节选）　村集体应当依法、合理组织资金收入。
义务限定核对·依据或标准
-/
def check_a4e5b9f52cc8_8 : Rule :=
  ⟨"村集体应当", .basis, "依法、合理组织资金收入"⟩
theorem rule_a4e5b9f52cc8_8 (e : Evidence) :
    (review check_a4e5b9f52cc8_8 e = .matched ↔
      e.scope check_a4e5b9f52cc8_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_a4e5b9f52cc8_8.conduct = .yes ∧ e.qualification check_a4e5b9f52cc8_8.aspect check_a4e5b9f52cc8_8.conduct = .yes) ∧
    (review check_a4e5b9f52cc8_8 e = .wrongQualification ↔
      e.scope check_a4e5b9f52cc8_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_a4e5b9f52cc8_8.conduct = .yes ∧ e.qualification check_a4e5b9f52cc8_8.aspect check_a4e5b9f52cc8_8.conduct = .no) :=
  outcomes check_a4e5b9f52cc8_8 e
example : tests check_a4e5b9f52cc8_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第四条（节选）　调处林木林地权属争议应当坚持尊重历史和现实情况，互谅互让，公开公正的原则。
义务限定核对·原则要求
-/
def check_4d05489d519a_4 : Rule :=
  ⟨"调处林木林地权属争议应当", .principle, "坚持尊重历史和现实情况，互谅互让，公开公正的原则"⟩
theorem rule_4d05489d519a_4 (e : Evidence) :
    (review check_4d05489d519a_4 e = .matched ↔
      e.scope check_4d05489d519a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_4d05489d519a_4.conduct = .yes ∧ e.qualification check_4d05489d519a_4.aspect check_4d05489d519a_4.conduct = .yes) ∧
    (review check_4d05489d519a_4 e = .wrongQualification ↔
      e.scope check_4d05489d519a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_4d05489d519a_4.conduct = .yes ∧ e.qualification check_4d05489d519a_4.aspect check_4d05489d519a_4.conduct = .no) :=
  outcomes check_4d05489d519a_4 e
example : tests check_4d05489d519a_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第二十六条（节选）　社会科学普及宣传周期间，社会各界应当根据活动主题开展社会科学普及活动。
义务限定核对·依据或标准
-/
def check_aa9f8bfcad5f_26 : Rule :=
  ⟨"社会科学普及宣传周期间，社会各界应当", .basis, "根据活动主题开展社会科学普及活动"⟩
theorem rule_aa9f8bfcad5f_26 (e : Evidence) :
    (review check_aa9f8bfcad5f_26 e = .matched ↔
      e.scope check_aa9f8bfcad5f_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_aa9f8bfcad5f_26.conduct = .yes ∧ e.qualification check_aa9f8bfcad5f_26.aspect check_aa9f8bfcad5f_26.conduct = .yes) ∧
    (review check_aa9f8bfcad5f_26 e = .wrongQualification ↔
      e.scope check_aa9f8bfcad5f_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_aa9f8bfcad5f_26.conduct = .yes ∧ e.qualification check_aa9f8bfcad5f_26.aspect check_aa9f8bfcad5f_26.conduct = .no) :=
  outcomes check_aa9f8bfcad5f_26 e
example : tests check_aa9f8bfcad5f_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第十四条（节选）　主要农作物和主要林木品种在推广应用前应当依法通过国家级或者省级审定。
义务限定核对·依据或标准
-/
def check_8bdf4ba8a836_14 : Rule :=
  ⟨"主要农作物和主要林木品种在推广应用前应当", .basis, "依法通过国家级或者省级审定"⟩
theorem rule_8bdf4ba8a836_14 (e : Evidence) :
    (review check_8bdf4ba8a836_14 e = .matched ↔
      e.scope check_8bdf4ba8a836_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_8bdf4ba8a836_14.conduct = .yes ∧ e.qualification check_8bdf4ba8a836_14.aspect check_8bdf4ba8a836_14.conduct = .yes) ∧
    (review check_8bdf4ba8a836_14 e = .wrongQualification ↔
      e.scope check_8bdf4ba8a836_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_8bdf4ba8a836_14.conduct = .yes ∧ e.qualification check_8bdf4ba8a836_14.aspect check_8bdf4ba8a836_14.conduct = .no) :=
  outcomes check_8bdf4ba8a836_14 e
example : tests check_8bdf4ba8a836_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第五十七条（节选）　食品生产加工小作坊应当在食品的容器或者包装上标明食品的名称、生产日期、保质期、成分或者配料表，以及生产者名称、地址、联系方式、登记证书编号。
义务限定核对·时间地点或场合
-/
def check_13c31f72871c_57 : Rule :=
  ⟨"食品生产加工小作坊应当", .occasion, "在食品的容器或者包装上标明食品的名称、生产日期、保质期、成分或者配料表，以及生产者名称、地址、联系方式、登记证书编号"⟩
theorem rule_13c31f72871c_57 (e : Evidence) :
    (review check_13c31f72871c_57 e = .matched ↔
      e.scope check_13c31f72871c_57.context = .yes ∧ e.linked = .yes ∧
      e.action check_13c31f72871c_57.conduct = .yes ∧ e.qualification check_13c31f72871c_57.aspect check_13c31f72871c_57.conduct = .yes) ∧
    (review check_13c31f72871c_57 e = .wrongQualification ↔
      e.scope check_13c31f72871c_57.context = .yes ∧ e.linked = .yes ∧
      e.action check_13c31f72871c_57.conduct = .yes ∧ e.qualification check_13c31f72871c_57.aspect check_13c31f72871c_57.conduct = .no) :=
  outcomes check_13c31f72871c_57 e
example : tests check_13c31f72871c_57 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第二十五条（节选）　省人民政府教育、人力资源社会保障、财政等部门应当根据就业状况和产业发展趋势，制定与人力资源市场需求相适应的教育政策和职业教育发展计划，定期组织开展高等学校、中等职业学校、技工院校毕业生就业状况评估，评估结果作为办学资源配置、学科专业设置调整、教育质量评估、招生计划安排的重要依据。
义务限定核对·依据或标准
-/
def check_b5b6bf305be7_25 : Rule :=
  ⟨"省人民政府教育、人力资源社会保障、财政等部门应当", .basis, "根据就业状况和产业发展趋势，制定与人力资源市场需求相适应的教育政策和职业教育发展计划，定期组织开展高等学校、中等职业学校、技工院校毕业生就业状况评估，评估结果作为办学资源配置、学科专业设置调整、教育质量评估、招生计划安排的重要依据"⟩
theorem rule_b5b6bf305be7_25 (e : Evidence) :
    (review check_b5b6bf305be7_25 e = .matched ↔
      e.scope check_b5b6bf305be7_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_b5b6bf305be7_25.conduct = .yes ∧ e.qualification check_b5b6bf305be7_25.aspect check_b5b6bf305be7_25.conduct = .yes) ∧
    (review check_b5b6bf305be7_25 e = .wrongQualification ↔
      e.scope check_b5b6bf305be7_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_b5b6bf305be7_25.conduct = .yes ∧ e.qualification check_b5b6bf305be7_25.aspect check_b5b6bf305be7_25.conduct = .no) :=
  outcomes check_b5b6bf305be7_25 e
example : tests check_b5b6bf305be7_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
