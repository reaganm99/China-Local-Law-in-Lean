import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第十六条（节选）　室温连续四十八小时以上不达标的,应当按照合同约定减收热费。
义务限定核对·依据或标准
-/
def check_cd7fc4f3f073_16 : Rule :=
  ⟨"室温连续四十八小时以上不达标的,应当", .basis, "按照合同约定减收热费"⟩
theorem rule_cd7fc4f3f073_16 (e : Evidence) :
    (review check_cd7fc4f3f073_16 e = .matched ↔
      e.scope check_cd7fc4f3f073_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_cd7fc4f3f073_16.conduct = .yes ∧ e.qualification check_cd7fc4f3f073_16.aspect check_cd7fc4f3f073_16.conduct = .yes) ∧
    (review check_cd7fc4f3f073_16 e = .wrongQualification ↔
      e.scope check_cd7fc4f3f073_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_cd7fc4f3f073_16.conduct = .yes ∧ e.qualification check_cd7fc4f3f073_16.aspect check_cd7fc4f3f073_16.conduct = .no) :=
  outcomes check_cd7fc4f3f073_16 e
example : tests check_cd7fc4f3f073_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第十五条（节选）　承包方应当按照土地承包合同的约定合理利用和保护土地，维持土地的农业用途。
义务限定核对·依据或标准
-/
def check_178af47c225c_15 : Rule :=
  ⟨"承包方应当", .basis, "按照土地承包合同的约定合理利用和保护土地，维持土地的农业用途"⟩
theorem rule_178af47c225c_15 (e : Evidence) :
    (review check_178af47c225c_15 e = .matched ↔
      e.scope check_178af47c225c_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_178af47c225c_15.conduct = .yes ∧ e.qualification check_178af47c225c_15.aspect check_178af47c225c_15.conduct = .yes) ∧
    (review check_178af47c225c_15 e = .wrongQualification ↔
      e.scope check_178af47c225c_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_178af47c225c_15.conduct = .yes ∧ e.qualification check_178af47c225c_15.aspect check_178af47c225c_15.conduct = .no) :=
  outcomes check_178af47c225c_15 e
example : tests check_178af47c225c_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第四十七条（节选）　义务教育的教科书必须在国务院教育行政部门和省人民政府教育行政部门制定的中小学教学用书目录中选定。
义务限定核对·时间地点或场合
-/
def check_f9114d1f9da8_47 : Rule :=
  ⟨"义务教育的教科书必须", .occasion, "在国务院教育行政部门和省人民政府教育行政部门制定的中小学教学用书目录中选定"⟩
theorem rule_f9114d1f9da8_47 (e : Evidence) :
    (review check_f9114d1f9da8_47 e = .matched ↔
      e.scope check_f9114d1f9da8_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9114d1f9da8_47.conduct = .yes ∧ e.qualification check_f9114d1f9da8_47.aspect check_f9114d1f9da8_47.conduct = .yes) ∧
    (review check_f9114d1f9da8_47 e = .wrongQualification ↔
      e.scope check_f9114d1f9da8_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9114d1f9da8_47.conduct = .yes ∧ e.qualification check_f9114d1f9da8_47.aspect check_f9114d1f9da8_47.conduct = .no) :=
  outcomes check_f9114d1f9da8_47 e
example : tests check_f9114d1f9da8_47 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第十四条（节选）　推广的农业技术，必须在推广地区经过试验、示范，证明具有先进性、适用性和经济合理性，并经推广地区的农业技术推广行政部门组织有关专家论证确定。
义务限定核对·时间地点或场合
-/
def check_f2771b2e03d4_14 : Rule :=
  ⟨"推广的农业技术，必须", .occasion, "在推广地区经过试验、示范，证明具有先进性、适用性和经济合理性，并经推广地区的农业技术推广行政部门组织有关专家论证确定"⟩
theorem rule_f2771b2e03d4_14 (e : Evidence) :
    (review check_f2771b2e03d4_14 e = .matched ↔
      e.scope check_f2771b2e03d4_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_f2771b2e03d4_14.conduct = .yes ∧ e.qualification check_f2771b2e03d4_14.aspect check_f2771b2e03d4_14.conduct = .yes) ∧
    (review check_f2771b2e03d4_14 e = .wrongQualification ↔
      e.scope check_f2771b2e03d4_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_f2771b2e03d4_14.conduct = .yes ∧ e.qualification check_f2771b2e03d4_14.aspect check_f2771b2e03d4_14.conduct = .no) :=
  outcomes check_f2771b2e03d4_14 e
example : tests check_f2771b2e03d4_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第二十五条（节选）　工业固体废弃物集中贮存、处置的设施、场所和生活垃圾填埋场应当采取防扬散、防流失、防渗漏或者其他符合水污染防治要求的措施，防止污染水环境。
义务限定核对·行为方式
-/
def check_2fc163dd2369_25 : Rule :=
  ⟨"工业固体废弃物集中贮存、处置的设施、场所和生活垃圾填埋场应当", .means, "采取防扬散、防流失、防渗漏或者其他符合水污染防治要求的措施，防止污染水环境"⟩
theorem rule_2fc163dd2369_25 (e : Evidence) :
    (review check_2fc163dd2369_25 e = .matched ↔
      e.scope check_2fc163dd2369_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_2fc163dd2369_25.conduct = .yes ∧ e.qualification check_2fc163dd2369_25.aspect check_2fc163dd2369_25.conduct = .yes) ∧
    (review check_2fc163dd2369_25 e = .wrongQualification ↔
      e.scope check_2fc163dd2369_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_2fc163dd2369_25.conduct = .yes ∧ e.qualification check_2fc163dd2369_25.aspect check_2fc163dd2369_25.conduct = .no) :=
  outcomes check_2fc163dd2369_25 e
example : tests check_2fc163dd2369_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第二十三条（节选）　进入港口、码头的船舶应当在有关行政部门或者港口、码头的经营管理单位划定的停泊区集中、有序停泊。
义务限定核对·时间地点或场合
-/
def check_5fe9abf6c46b_23 : Rule :=
  ⟨"进入港口、码头的船舶应当", .occasion, "在有关行政部门或者港口、码头的经营管理单位划定的停泊区集中、有序停泊"⟩
theorem rule_5fe9abf6c46b_23 (e : Evidence) :
    (review check_5fe9abf6c46b_23 e = .matched ↔
      e.scope check_5fe9abf6c46b_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_5fe9abf6c46b_23.conduct = .yes ∧ e.qualification check_5fe9abf6c46b_23.aspect check_5fe9abf6c46b_23.conduct = .yes) ∧
    (review check_5fe9abf6c46b_23 e = .wrongQualification ↔
      e.scope check_5fe9abf6c46b_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_5fe9abf6c46b_23.conduct = .yes ∧ e.qualification check_5fe9abf6c46b_23.aspect check_5fe9abf6c46b_23.conduct = .no) :=
  outcomes check_5fe9abf6c46b_23 e
example : tests check_5fe9abf6c46b_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第四十一条（节选）　社会信用信息平台应当根据信用主体的变化情况，及时更新或者注销信用主体的信用信息。
义务限定核对·依据或标准
-/
def check_c80fa973b298_41 : Rule :=
  ⟨"社会信用信息平台应当", .basis, "根据信用主体的变化情况，及时更新或者注销信用主体的信用信息"⟩
theorem rule_c80fa973b298_41 (e : Evidence) :
    (review check_c80fa973b298_41 e = .matched ↔
      e.scope check_c80fa973b298_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_c80fa973b298_41.conduct = .yes ∧ e.qualification check_c80fa973b298_41.aspect check_c80fa973b298_41.conduct = .yes) ∧
    (review check_c80fa973b298_41 e = .wrongQualification ↔
      e.scope check_c80fa973b298_41.context = .yes ∧ e.linked = .yes ∧
      e.action check_c80fa973b298_41.conduct = .yes ∧ e.qualification check_c80fa973b298_41.aspect check_c80fa973b298_41.conduct = .no) :=
  outcomes check_c80fa973b298_41 e
example : tests check_c80fa973b298_41 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第十九条（节选）　社区矫正对象应当按照有关规定和社区矫正机构的要求，通过当面、书面、电话、微信、手机APP等方式，向社区矫正机构报告其遵纪守法、接受监督管理、参加教育学习、公益活动和社会活动等情况。
义务限定核对·依据或标准
-/
def check_6a4ee9848080_19 : Rule :=
  ⟨"社区矫正对象应当", .basis, "按照有关规定和社区矫正机构的要求，通过当面、书面、电话、微信、手机APP等方式，向社区矫正机构报告其遵纪守法、接受监督管理、参加教育学习、公益活动和社会活动等情况"⟩
theorem rule_6a4ee9848080_19 (e : Evidence) :
    (review check_6a4ee9848080_19 e = .matched ↔
      e.scope check_6a4ee9848080_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_6a4ee9848080_19.conduct = .yes ∧ e.qualification check_6a4ee9848080_19.aspect check_6a4ee9848080_19.conduct = .yes) ∧
    (review check_6a4ee9848080_19 e = .wrongQualification ↔
      e.scope check_6a4ee9848080_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_6a4ee9848080_19.conduct = .yes ∧ e.qualification check_6a4ee9848080_19.aspect check_6a4ee9848080_19.conduct = .no) :=
  outcomes check_6a4ee9848080_19 e
example : tests check_6a4ee9848080_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第三十二条（节选）　生产经营农作物种子应当依法取得生产经营许可证。
义务限定核对·依据或标准
-/
def check_072129e34398_32 : Rule :=
  ⟨"生产经营农作物种子应当", .basis, "依法取得生产经营许可证"⟩
theorem rule_072129e34398_32 (e : Evidence) :
    (review check_072129e34398_32 e = .matched ↔
      e.scope check_072129e34398_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_072129e34398_32.conduct = .yes ∧ e.qualification check_072129e34398_32.aspect check_072129e34398_32.conduct = .yes) ∧
    (review check_072129e34398_32 e = .wrongQualification ↔
      e.scope check_072129e34398_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_072129e34398_32.conduct = .yes ∧ e.qualification check_072129e34398_32.aspect check_072129e34398_32.conduct = .no) :=
  outcomes check_072129e34398_32 e
example : tests check_072129e34398_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第四十三条（节选）　生产经营种畜禽应当依法取得生产经营许可证。
义务限定核对·依据或标准
-/
def check_072129e34398_43 : Rule :=
  ⟨"生产经营种畜禽应当", .basis, "依法取得生产经营许可证"⟩
theorem rule_072129e34398_43 (e : Evidence) :
    (review check_072129e34398_43 e = .matched ↔
      e.scope check_072129e34398_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_072129e34398_43.conduct = .yes ∧ e.qualification check_072129e34398_43.aspect check_072129e34398_43.conduct = .yes) ∧
    (review check_072129e34398_43 e = .wrongQualification ↔
      e.scope check_072129e34398_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_072129e34398_43.conduct = .yes ∧ e.qualification check_072129e34398_43.aspect check_072129e34398_43.conduct = .no) :=
  outcomes check_072129e34398_43 e
example : tests check_072129e34398_43 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第四十九条（节选）　生产水产苗种应当依法取得生产许可证。
义务限定核对·依据或标准
-/
def check_072129e34398_49 : Rule :=
  ⟨"生产水产苗种应当", .basis, "依法取得生产许可证"⟩
theorem rule_072129e34398_49 (e : Evidence) :
    (review check_072129e34398_49 e = .matched ↔
      e.scope check_072129e34398_49.context = .yes ∧ e.linked = .yes ∧
      e.action check_072129e34398_49.conduct = .yes ∧ e.qualification check_072129e34398_49.aspect check_072129e34398_49.conduct = .yes) ∧
    (review check_072129e34398_49 e = .wrongQualification ↔
      e.scope check_072129e34398_49.context = .yes ∧ e.linked = .yes ∧
      e.action check_072129e34398_49.conduct = .yes ∧ e.qualification check_072129e34398_49.aspect check_072129e34398_49.conduct = .no) :=
  outcomes check_072129e34398_49 e
example : tests check_072129e34398_49 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第二十八条（节选）　大宗物料交易应当按照国家或者省规定的计量方法进行计量和结算。
义务限定核对·依据或标准
-/
def check_e319d6a5d829_28 : Rule :=
  ⟨"大宗物料交易应当", .basis, "按照国家或者省规定的计量方法进行计量和结算"⟩
theorem rule_e319d6a5d829_28 (e : Evidence) :
    (review check_e319d6a5d829_28 e = .matched ↔
      e.scope check_e319d6a5d829_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_e319d6a5d829_28.conduct = .yes ∧ e.qualification check_e319d6a5d829_28.aspect check_e319d6a5d829_28.conduct = .yes) ∧
    (review check_e319d6a5d829_28 e = .wrongQualification ↔
      e.scope check_e319d6a5d829_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_e319d6a5d829_28.conduct = .yes ∧ e.qualification check_e319d6a5d829_28.aspect check_e319d6a5d829_28.conduct = .no) :=
  outcomes check_e319d6a5d829_28 e
example : tests check_e319d6a5d829_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第二十条（节选）　用户交寄邮件应当符合国家邮政管理部门规定的准寄内容、封装规格、书写格式，正确书写邮政编码，使用标准信封和法律、行政法规规定的邮资凭证。
义务限定核对·依据或标准
-/
def check_65ee4754b1f2_20 : Rule :=
  ⟨"用户交寄邮件应当", .basis, "符合国家邮政管理部门规定的准寄内容、封装规格、书写格式，正确书写邮政编码，使用标准信封和法律、行政法规规定的邮资凭证"⟩
theorem rule_65ee4754b1f2_20 (e : Evidence) :
    (review check_65ee4754b1f2_20 e = .matched ↔
      e.scope check_65ee4754b1f2_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_65ee4754b1f2_20.conduct = .yes ∧ e.qualification check_65ee4754b1f2_20.aspect check_65ee4754b1f2_20.conduct = .yes) ∧
    (review check_65ee4754b1f2_20 e = .wrongQualification ↔
      e.scope check_65ee4754b1f2_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_65ee4754b1f2_20.conduct = .yes ∧ e.qualification check_65ee4754b1f2_20.aspect check_65ee4754b1f2_20.conduct = .no) :=
  outcomes check_65ee4754b1f2_20 e
example : tests check_65ee4754b1f2_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七条（节选）　雄安新区应当根据国家和省赋予的自主权，按照优化、协同、高效的原则依规调整机构设置，完善大部门制运行模式，构建系统完备、科学规范、运行高效的机构职能体系。
义务限定核对·依据或标准
-/
def check_c3cbbfd622d8_7 : Rule :=
  ⟨"雄安新区应当", .basis, "根据国家和省赋予的自主权，按照优化、协同、高效的原则依规调整机构设置，完善大部门制运行模式，构建系统完备、科学规范、运行高效的机构职能体系"⟩
theorem rule_c3cbbfd622d8_7 (e : Evidence) :
    (review check_c3cbbfd622d8_7 e = .matched ↔
      e.scope check_c3cbbfd622d8_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3cbbfd622d8_7.conduct = .yes ∧ e.qualification check_c3cbbfd622d8_7.aspect check_c3cbbfd622d8_7.conduct = .yes) ∧
    (review check_c3cbbfd622d8_7 e = .wrongQualification ↔
      e.scope check_c3cbbfd622d8_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3cbbfd622d8_7.conduct = .yes ∧ e.qualification check_c3cbbfd622d8_7.aspect check_c3cbbfd622d8_7.conduct = .no) :=
  outcomes check_c3cbbfd622d8_7 e
example : tests check_c3cbbfd622d8_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五十六条（节选）　雄安新区应当运用现代信息技术，推进政务信息共享和业务协同，提高政务服务信息化、智能化、精准化、便利化水平。
义务限定核对·行为方式
-/
def check_c3cbbfd622d8_56 : Rule :=
  ⟨"雄安新区应当", .means, "运用现代信息技术，推进政务信息共享和业务协同，提高政务服务信息化、智能化、精准化、便利化水平"⟩
theorem rule_c3cbbfd622d8_56 (e : Evidence) :
    (review check_c3cbbfd622d8_56 e = .matched ↔
      e.scope check_c3cbbfd622d8_56.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3cbbfd622d8_56.conduct = .yes ∧ e.qualification check_c3cbbfd622d8_56.aspect check_c3cbbfd622d8_56.conduct = .yes) ∧
    (review check_c3cbbfd622d8_56 e = .wrongQualification ↔
      e.scope check_c3cbbfd622d8_56.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3cbbfd622d8_56.conduct = .yes ∧ e.qualification check_c3cbbfd622d8_56.aspect check_c3cbbfd622d8_56.conduct = .no) :=
  outcomes check_c3cbbfd622d8_56 e
example : tests check_c3cbbfd622d8_56 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七十条（节选）　雄安新区应当坚持依法决策、依法行政，严格规范执法行为，营造公平公正的法治环境，构建符合高质量发展要求的法治保障制度体系，推进法治雄安和廉洁雄安建设。
义务限定核对·原则要求
-/
def check_c3cbbfd622d8_70 : Rule :=
  ⟨"雄安新区应当", .principle, "坚持依法决策、依法行政，严格规范执法行为，营造公平公正的法治环境，构建符合高质量发展要求的法治保障制度体系，推进法治雄安和廉洁雄安建设"⟩
theorem rule_c3cbbfd622d8_70 (e : Evidence) :
    (review check_c3cbbfd622d8_70 e = .matched ↔
      e.scope check_c3cbbfd622d8_70.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3cbbfd622d8_70.conduct = .yes ∧ e.qualification check_c3cbbfd622d8_70.aspect check_c3cbbfd622d8_70.conduct = .yes) ∧
    (review check_c3cbbfd622d8_70 e = .wrongQualification ↔
      e.scope check_c3cbbfd622d8_70.context = .yes ∧ e.linked = .yes ∧
      e.action check_c3cbbfd622d8_70.conduct = .yes ∧ e.qualification check_c3cbbfd622d8_70.aspect check_c3cbbfd622d8_70.conduct = .no) :=
  outcomes check_c3cbbfd622d8_70 e
example : tests check_c3cbbfd622d8_70 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第三条（节选）　衡水湖保护和治理应当坚持生态优先、绿色发展，统筹规划、系统治理，属地负责、协同共治的原则。
义务限定核对·原则要求
-/
def check_98953e5f8e97_3 : Rule :=
  ⟨"衡水湖保护和治理应当", .principle, "坚持生态优先、绿色发展，统筹规划、系统治理，属地负责、协同共治的原则"⟩
theorem rule_98953e5f8e97_3 (e : Evidence) :
    (review check_98953e5f8e97_3 e = .matched ↔
      e.scope check_98953e5f8e97_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_98953e5f8e97_3.conduct = .yes ∧ e.qualification check_98953e5f8e97_3.aspect check_98953e5f8e97_3.conduct = .yes) ∧
    (review check_98953e5f8e97_3 e = .wrongQualification ↔
      e.scope check_98953e5f8e97_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_98953e5f8e97_3.conduct = .yes ∧ e.qualification check_98953e5f8e97_3.aspect check_98953e5f8e97_3.conduct = .no) :=
  outcomes check_98953e5f8e97_3 e
example : tests check_98953e5f8e97_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
