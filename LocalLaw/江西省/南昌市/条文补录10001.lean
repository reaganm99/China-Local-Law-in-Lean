import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第三十五条（节选）　管理中心应当在每年3月底前将上一年度全市住房公积金归集、使用计划执行情况，包括住房公积金资产负债、损益、增值收益分配等内容的财务报告，在新闻媒体上公布，接受社会监督。
义务限定核对·时间地点或场合
-/
def check_f9e05c0efb2a_35 : Rule :=
  ⟨"管理中心应当", .occasion, "在每年3月底前将上一年度全市住房公积金归集、使用计划执行情况，包括住房公积金资产负债、损益、增值收益分配等内容的财务报告，在新闻媒体上公布，接受社会监督"⟩
theorem rule_f9e05c0efb2a_35 (e : Evidence) :
    (review check_f9e05c0efb2a_35 e = .matched ↔
      e.scope check_f9e05c0efb2a_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9e05c0efb2a_35.conduct = .yes ∧ e.qualification check_f9e05c0efb2a_35.aspect check_f9e05c0efb2a_35.conduct = .yes) ∧
    (review check_f9e05c0efb2a_35 e = .wrongQualification ↔
      e.scope check_f9e05c0efb2a_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9e05c0efb2a_35.conduct = .yes ∧ e.qualification check_f9e05c0efb2a_35.aspect check_f9e05c0efb2a_35.conduct = .no) :=
  outcomes check_f9e05c0efb2a_35 e
example : tests check_f9e05c0efb2a_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第十一条（节选）　实施现场监察应当由两名以上节能监察人员共同进行，并出示合法有效的行政执法证件。
义务限定核对·实施方
-/
def check_91690f3dd64b_11 : Rule :=
  ⟨"实施现场监察应当", .executor, "由两名以上节能监察人员共同进行，并出示合法有效的行政执法证件"⟩
theorem rule_91690f3dd64b_11 (e : Evidence) :
    (review check_91690f3dd64b_11 e = .matched ↔
      e.scope check_91690f3dd64b_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_91690f3dd64b_11.conduct = .yes ∧ e.qualification check_91690f3dd64b_11.aspect check_91690f3dd64b_11.conduct = .yes) ∧
    (review check_91690f3dd64b_11 e = .wrongQualification ↔
      e.scope check_91690f3dd64b_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_91690f3dd64b_11.conduct = .yes ∧ e.qualification check_91690f3dd64b_11.aspect check_91690f3dd64b_11.conduct = .no) :=
  outcomes check_91690f3dd64b_11 e
example : tests check_91690f3dd64b_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第九条（节选）　燃气设施建设工程应当符合燃气发展规划。
义务限定核对·依据或标准
-/
def check_dfc427545f59_9 : Rule :=
  ⟨"燃气设施建设工程应当", .basis, "符合燃气发展规划"⟩
theorem rule_dfc427545f59_9 (e : Evidence) :
    (review check_dfc427545f59_9 e = .matched ↔
      e.scope check_dfc427545f59_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_dfc427545f59_9.conduct = .yes ∧ e.qualification check_dfc427545f59_9.aspect check_dfc427545f59_9.conduct = .yes) ∧
    (review check_dfc427545f59_9 e = .wrongQualification ↔
      e.scope check_dfc427545f59_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_dfc427545f59_9.conduct = .yes ∧ e.qualification check_dfc427545f59_9.aspect check_dfc427545f59_9.conduct = .no) :=
  outcomes check_dfc427545f59_9 e
example : tests check_dfc427545f59_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第十五条（节选）　在省有关部门规定的运距范围内，单位或者个人生产建筑材料及其制品，进行筑路、筑坝、建桥等工程建设以及回填、复垦造地、改良土壤、生产肥料等，必须根据技术要求掺用一定比例的粉煤灰。
义务限定核对·依据或标准
-/
def check_9c8449e245f8_15 : Rule :=
  ⟨"在省有关部门规定的运距范围内，单位或者个人生产建筑材料及其制品，进行筑路、筑坝、建桥等工程建设以及回填、复垦造地、改良土壤、生产肥料等，必须", .basis, "根据技术要求掺用一定比例的粉煤灰"⟩
theorem rule_9c8449e245f8_15 (e : Evidence) :
    (review check_9c8449e245f8_15 e = .matched ↔
      e.scope check_9c8449e245f8_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_9c8449e245f8_15.conduct = .yes ∧ e.qualification check_9c8449e245f8_15.aspect check_9c8449e245f8_15.conduct = .yes) ∧
    (review check_9c8449e245f8_15 e = .wrongQualification ↔
      e.scope check_9c8449e245f8_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_9c8449e245f8_15.conduct = .yes ∧ e.qualification check_9c8449e245f8_15.aspect check_9c8449e245f8_15.conduct = .no) :=
  outcomes check_9c8449e245f8_15 e
example : tests check_9c8449e245f8_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第三十七条（节选）　职业学校和职业培训机构毕业生在本市就业的，市、县人民政府应当按照毕业生就业人数对职业学校和职业培训机构予以奖励，具体办法由市教育、劳动行政部门会同财政部门制定，报市人民政府批准。
义务限定核对·依据或标准
-/
def check_d4e08f31507b_37 : Rule :=
  ⟨"职业学校和职业培训机构毕业生在本市就业的，市、县人民政府应当", .basis, "按照毕业生就业人数对职业学校和职业培训机构予以奖励，具体办法由市教育、劳动行政部门会同财政部门制定，报市人民政府批准"⟩
theorem rule_d4e08f31507b_37 (e : Evidence) :
    (review check_d4e08f31507b_37 e = .matched ↔
      e.scope check_d4e08f31507b_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_d4e08f31507b_37.conduct = .yes ∧ e.qualification check_d4e08f31507b_37.aspect check_d4e08f31507b_37.conduct = .yes) ∧
    (review check_d4e08f31507b_37 e = .wrongQualification ↔
      e.scope check_d4e08f31507b_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_d4e08f31507b_37.conduct = .yes ∧ e.qualification check_d4e08f31507b_37.aspect check_d4e08f31507b_37.conduct = .no) :=
  outcomes check_d4e08f31507b_37 e
example : tests check_d4e08f31507b_37 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第十条（节选）　开发区管委会应当按照合法、准确、可靠、完整、及时和有利监督的原则，通过各种有效途径向社会公开政务信息。
义务限定核对·依据或标准
-/
def check_7a9ee90f8115_10 : Rule :=
  ⟨"开发区管委会应当", .basis, "按照合法、准确、可靠、完整、及时和有利监督的原则，通过各种有效途径向社会公开政务信息"⟩
theorem rule_7a9ee90f8115_10 (e : Evidence) :
    (review check_7a9ee90f8115_10 e = .matched ↔
      e.scope check_7a9ee90f8115_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_7a9ee90f8115_10.conduct = .yes ∧ e.qualification check_7a9ee90f8115_10.aspect check_7a9ee90f8115_10.conduct = .yes) ∧
    (review check_7a9ee90f8115_10 e = .wrongQualification ↔
      e.scope check_7a9ee90f8115_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_7a9ee90f8115_10.conduct = .yes ∧ e.qualification check_7a9ee90f8115_10.aspect check_7a9ee90f8115_10.conduct = .no) :=
  outcomes check_7a9ee90f8115_10 e
example : tests check_7a9ee90f8115_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
