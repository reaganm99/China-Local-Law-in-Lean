import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第三十条（节选）　通过招标方式进行政府采购的，评标规则中应当对示范区创新创业主体的创新产品给予一定的价格扣除或者加分。
义务限定核对·所涉对象
-/
def check_735b9808b856_30 : Rule :=
  ⟨"通过招标方式进行政府采购的，评标规则中应当", .target, "对示范区创新创业主体的创新产品给予一定的价格扣除或者加分"⟩
theorem rule_735b9808b856_30 (e : Evidence) :
    (review check_735b9808b856_30 e = .matched ↔
      e.scope check_735b9808b856_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_735b9808b856_30.conduct = .yes ∧ e.qualification check_735b9808b856_30.aspect check_735b9808b856_30.conduct = .yes) ∧
    (review check_735b9808b856_30 e = .wrongQualification ↔
      e.scope check_735b9808b856_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_735b9808b856_30.conduct = .yes ∧ e.qualification check_735b9808b856_30.aspect check_735b9808b856_30.conduct = .no) :=
  outcomes check_735b9808b856_30 e
example : tests check_735b9808b856_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第二十八条（节选）　城市副中心应当围绕规划确定的行政办公、商务服务、文化旅游、科技创新主导功能，引导高端要素和创新资源向城市副中心布局，培育新质生产力，构建高精尖产业结构，打造北京发展新高地。
义务限定核对·所涉对象
-/
def check_a6bfe7439702_28 : Rule :=
  ⟨"城市副中心应当", .target, "围绕规划确定的行政办公、商务服务、文化旅游、科技创新主导功能，引导高端要素和创新资源向城市副中心布局，培育新质生产力，构建高精尖产业结构，打造北京发展新高地"⟩
theorem rule_a6bfe7439702_28 (e : Evidence) :
    (review check_a6bfe7439702_28 e = .matched ↔
      e.scope check_a6bfe7439702_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_a6bfe7439702_28.conduct = .yes ∧ e.qualification check_a6bfe7439702_28.aspect check_a6bfe7439702_28.conduct = .yes) ∧
    (review check_a6bfe7439702_28 e = .wrongQualification ↔
      e.scope check_a6bfe7439702_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_a6bfe7439702_28.conduct = .yes ∧ e.qualification check_a6bfe7439702_28.aspect check_a6bfe7439702_28.conduct = .no) :=
  outcomes check_a6bfe7439702_28 e
example : tests check_a6bfe7439702_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第二十五条（节选）　市、区体育总会应当把组织和推动全民健身作为重要职责。
义务限定核对·处置对象
-/
def check_a0ef8dd9b933_25 : Rule :=
  ⟨"市、区体育总会应当", .subjectMatter, "把组织和推动全民健身作为重要职责"⟩
theorem rule_a0ef8dd9b933_25 (e : Evidence) :
    (review check_a0ef8dd9b933_25 e = .matched ↔
      e.scope check_a0ef8dd9b933_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_a0ef8dd9b933_25.conduct = .yes ∧ e.qualification check_a0ef8dd9b933_25.aspect check_a0ef8dd9b933_25.conduct = .yes) ∧
    (review check_a0ef8dd9b933_25 e = .wrongQualification ↔
      e.scope check_a0ef8dd9b933_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_a0ef8dd9b933_25.conduct = .yes ∧ e.qualification check_a0ef8dd9b933_25.aspect check_a0ef8dd9b933_25.conduct = .no) :=
  outcomes check_a0ef8dd9b933_25 e
example : tests check_a0ef8dd9b933_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第十六条（节选）　新建、改建、扩建公园应当符合本市公园事业发展规划。
义务限定核对·依据或标准
-/
def check_ddf273c16e37_16 : Rule :=
  ⟨"新建、改建、扩建公园应当", .basis, "符合本市公园事业发展规划"⟩
theorem rule_ddf273c16e37_16 (e : Evidence) :
    (review check_ddf273c16e37_16 e = .matched ↔
      e.scope check_ddf273c16e37_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_ddf273c16e37_16.conduct = .yes ∧ e.qualification check_ddf273c16e37_16.aspect check_ddf273c16e37_16.conduct = .yes) ∧
    (review check_ddf273c16e37_16 e = .wrongQualification ↔
      e.scope check_ddf273c16e37_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_ddf273c16e37_16.conduct = .yes ∧ e.qualification check_ddf273c16e37_16.aspect check_ddf273c16e37_16.conduct = .no) :=
  outcomes check_ddf273c16e37_16 e
example : tests check_ddf273c16e37_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第四十条（节选）　政府还贷收费公路应当由依法设立的不以营利为目的的专门组织进行建设和管理。
义务限定核对·实施方
-/
def check_45c91a7b44e6_40 : Rule :=
  ⟨"政府还贷收费公路应当", .executor, "由依法设立的不以营利为目的的专门组织进行建设和管理"⟩
theorem rule_45c91a7b44e6_40 (e : Evidence) :
    (review check_45c91a7b44e6_40 e = .matched ↔
      e.scope check_45c91a7b44e6_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_45c91a7b44e6_40.conduct = .yes ∧ e.qualification check_45c91a7b44e6_40.aspect check_45c91a7b44e6_40.conduct = .yes) ∧
    (review check_45c91a7b44e6_40 e = .wrongQualification ↔
      e.scope check_45c91a7b44e6_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_45c91a7b44e6_40.conduct = .yes ∧ e.qualification check_45c91a7b44e6_40.aspect check_45c91a7b44e6_40.conduct = .no) :=
  outcomes check_45c91a7b44e6_40 e
example : tests check_45c91a7b44e6_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第十一条（节选）　制定地方性法规应当坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。
义务限定核对·原则要求
-/
def check_8d2ac0144783_11 : Rule :=
  ⟨"制定地方性法规应当", .principle, "坚持党委领导、人大主导、政府依托、各方参与的立法工作格局"⟩
theorem rule_8d2ac0144783_11 (e : Evidence) :
    (review check_8d2ac0144783_11 e = .matched ↔
      e.scope check_8d2ac0144783_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_8d2ac0144783_11.conduct = .yes ∧ e.qualification check_8d2ac0144783_11.aspect check_8d2ac0144783_11.conduct = .yes) ∧
    (review check_8d2ac0144783_11 e = .wrongQualification ↔
      e.scope check_8d2ac0144783_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_8d2ac0144783_11.conduct = .yes ∧ e.qualification check_8d2ac0144783_11.aspect check_8d2ac0144783_11.conduct = .no) :=
  outcomes check_8d2ac0144783_11 e
example : tests check_8d2ac0144783_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第四十七条（节选）　各选区应当按照选举委员会确定的投票选举日进行选举。
义务限定核对·依据或标准
-/
def check_ca5e1d356da0_47 : Rule :=
  ⟨"各选区应当", .basis, "按照选举委员会确定的投票选举日进行选举"⟩
theorem rule_ca5e1d356da0_47 (e : Evidence) :
    (review check_ca5e1d356da0_47 e = .matched ↔
      e.scope check_ca5e1d356da0_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca5e1d356da0_47.conduct = .yes ∧ e.qualification check_ca5e1d356da0_47.aspect check_ca5e1d356da0_47.conduct = .yes) ∧
    (review check_ca5e1d356da0_47 e = .wrongQualification ↔
      e.scope check_ca5e1d356da0_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca5e1d356da0_47.conduct = .yes ∧ e.qualification check_ca5e1d356da0_47.aspect check_ca5e1d356da0_47.conduct = .no) :=
  outcomes check_ca5e1d356da0_47 e
example : tests check_ca5e1d356da0_47 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第二十三条（节选）　存管银行应当按照要求接入存管信息平台。
义务限定核对·依据或标准
-/
def check_490acade2619_23 : Rule :=
  ⟨"存管银行应当", .basis, "按照要求接入存管信息平台"⟩
theorem rule_490acade2619_23 (e : Evidence) :
    (review check_490acade2619_23 e = .matched ↔
      e.scope check_490acade2619_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_490acade2619_23.conduct = .yes ∧ e.qualification check_490acade2619_23.aspect check_490acade2619_23.conduct = .yes) ∧
    (review check_490acade2619_23 e = .wrongQualification ↔
      e.scope check_490acade2619_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_490acade2619_23.conduct = .yes ∧ e.qualification check_490acade2619_23.aspect check_490acade2619_23.conduct = .no) :=
  outcomes check_490acade2619_23 e
example : tests check_490acade2619_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第三条（节选）　举办图书馆应当坚持为人民服务、为社会主义服务的方向，积累和传播有益于提高民族素质、有益于经济发展和社会进步的科学文化知识，丰富人民群众的精神生活。
义务限定核对·原则要求
-/
def check_f4d13b260f20_3 : Rule :=
  ⟨"举办图书馆应当", .principle, "坚持为人民服务、为社会主义服务的方向，积累和传播有益于提高民族素质、有益于经济发展和社会进步的科学文化知识，丰富人民群众的精神生活"⟩
theorem rule_f4d13b260f20_3 (e : Evidence) :
    (review check_f4d13b260f20_3 e = .matched ↔
      e.scope check_f4d13b260f20_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_f4d13b260f20_3.conduct = .yes ∧ e.qualification check_f4d13b260f20_3.aspect check_f4d13b260f20_3.conduct = .yes) ∧
    (review check_f4d13b260f20_3 e = .wrongQualification ↔
      e.scope check_f4d13b260f20_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_f4d13b260f20_3.conduct = .yes ∧ e.qualification check_f4d13b260f20_3.aspect check_f4d13b260f20_3.conduct = .no) :=
  outcomes check_f4d13b260f20_3 e
example : tests check_f4d13b260f20_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第二十条（节选）　村庄规划在报送审批前应当依法经村民会议或者村民代表会议讨论同意。
义务限定核对·依据或标准
-/
def check_6265f046b122_20 : Rule :=
  ⟨"村庄规划在报送审批前应当", .basis, "依法经村民会议或者村民代表会议讨论同意"⟩
theorem rule_6265f046b122_20 (e : Evidence) :
    (review check_6265f046b122_20 e = .matched ↔
      e.scope check_6265f046b122_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_6265f046b122_20.conduct = .yes ∧ e.qualification check_6265f046b122_20.aspect check_6265f046b122_20.conduct = .yes) ∧
    (review check_6265f046b122_20 e = .wrongQualification ↔
      e.scope check_6265f046b122_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_6265f046b122_20.conduct = .yes ∧ e.qualification check_6265f046b122_20.aspect check_6265f046b122_20.conduct = .no) :=
  outcomes check_6265f046b122_20 e
example : tests check_6265f046b122_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第六十四条（节选）　建设单位应当在施工现场对外公示建设工程规划许可证、临时建设工程规划许可证、乡村建设规划许可证、临时乡村建设规划许可证及附件、附图，方便公众查阅，接受社会监督。
义务限定核对·时间地点或场合
-/
def check_6265f046b122_64 : Rule :=
  ⟨"建设单位应当", .occasion, "在施工现场对外公示建设工程规划许可证、临时建设工程规划许可证、乡村建设规划许可证、临时乡村建设规划许可证及附件、附图，方便公众查阅，接受社会监督"⟩
theorem rule_6265f046b122_64 (e : Evidence) :
    (review check_6265f046b122_64 e = .matched ↔
      e.scope check_6265f046b122_64.context = .yes ∧ e.linked = .yes ∧
      e.action check_6265f046b122_64.conduct = .yes ∧ e.qualification check_6265f046b122_64.aspect check_6265f046b122_64.conduct = .yes) ∧
    (review check_6265f046b122_64 e = .wrongQualification ↔
      e.scope check_6265f046b122_64.context = .yes ∧ e.linked = .yes ∧
      e.action check_6265f046b122_64.conduct = .yes ∧ e.qualification check_6265f046b122_64.aspect check_6265f046b122_64.conduct = .no) :=
  outcomes check_6265f046b122_64 e
example : tests check_6265f046b122_64 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第四十五条（节选）　能源消耗定额标准应当根据经济社会发展状况定期调整。
义务限定核对·依据或标准
-/
def check_5f0023bddd78_45 : Rule :=
  ⟨"能源消耗定额标准应当", .basis, "根据经济社会发展状况定期调整"⟩
theorem rule_5f0023bddd78_45 (e : Evidence) :
    (review check_5f0023bddd78_45 e = .matched ↔
      e.scope check_5f0023bddd78_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_5f0023bddd78_45.conduct = .yes ∧ e.qualification check_5f0023bddd78_45.aspect check_5f0023bddd78_45.conduct = .yes) ∧
    (review check_5f0023bddd78_45 e = .wrongQualification ↔
      e.scope check_5f0023bddd78_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_5f0023bddd78_45.conduct = .yes ∧ e.qualification check_5f0023bddd78_45.aspect check_5f0023bddd78_45.conduct = .no) :=
  outcomes check_5f0023bddd78_45 e
example : tests check_5f0023bddd78_45 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第五十条（节选）　通信工程、有线广播电视传输覆盖网、环境保护设施、特种设备等交付使用前应当按照规定验收。
义务限定核对·依据或标准
-/
def check_635dcb8af2d1_50 : Rule :=
  ⟨"通信工程、有线广播电视传输覆盖网、环境保护设施、特种设备等交付使用前应当", .basis, "按照规定验收"⟩
theorem rule_635dcb8af2d1_50 (e : Evidence) :
    (review check_635dcb8af2d1_50 e = .matched ↔
      e.scope check_635dcb8af2d1_50.context = .yes ∧ e.linked = .yes ∧
      e.action check_635dcb8af2d1_50.conduct = .yes ∧ e.qualification check_635dcb8af2d1_50.aspect check_635dcb8af2d1_50.conduct = .yes) ∧
    (review check_635dcb8af2d1_50 e = .wrongQualification ↔
      e.scope check_635dcb8af2d1_50.context = .yes ∧ e.linked = .yes ∧
      e.action check_635dcb8af2d1_50.conduct = .yes ∧ e.qualification check_635dcb8af2d1_50.aspect check_635dcb8af2d1_50.conduct = .no) :=
  outcomes check_635dcb8af2d1_50 e
example : tests check_635dcb8af2d1_50 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第二十条（节选）　依法转让、出租房屋建筑的，转让人、出租人应当将房屋建筑主体和承重结构变动情况等与房屋建筑使用安全相关的事项，如实告知受让人、承租人。
义务限定核对·处置对象
-/
def check_0358d2cfdd3e_20 : Rule :=
  ⟨"依法转让、出租房屋建筑的，转让人、出租人应当", .subjectMatter, "将房屋建筑主体和承重结构变动情况等与房屋建筑使用安全相关的事项，如实告知受让人、承租人"⟩
theorem rule_0358d2cfdd3e_20 (e : Evidence) :
    (review check_0358d2cfdd3e_20 e = .matched ↔
      e.scope check_0358d2cfdd3e_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_0358d2cfdd3e_20.conduct = .yes ∧ e.qualification check_0358d2cfdd3e_20.aspect check_0358d2cfdd3e_20.conduct = .yes) ∧
    (review check_0358d2cfdd3e_20 e = .wrongQualification ↔
      e.scope check_0358d2cfdd3e_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_0358d2cfdd3e_20.conduct = .yes ∧ e.qualification check_0358d2cfdd3e_20.aspect check_0358d2cfdd3e_20.conduct = .no) :=
  outcomes check_0358d2cfdd3e_20 e
example : tests check_0358d2cfdd3e_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第七条（节选）　土葬改革区内死者的遗体应当在当地人民政府指定的区域内深葬。
义务限定核对·时间地点或场合
-/
def check_fcc798a40ffb_7 : Rule :=
  ⟨"土葬改革区内死者的遗体应当", .occasion, "在当地人民政府指定的区域内深葬"⟩
theorem rule_fcc798a40ffb_7 (e : Evidence) :
    (review check_fcc798a40ffb_7 e = .matched ↔
      e.scope check_fcc798a40ffb_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_fcc798a40ffb_7.conduct = .yes ∧ e.qualification check_fcc798a40ffb_7.aspect check_fcc798a40ffb_7.conduct = .yes) ∧
    (review check_fcc798a40ffb_7 e = .wrongQualification ↔
      e.scope check_fcc798a40ffb_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_fcc798a40ffb_7.conduct = .yes ∧ e.qualification check_fcc798a40ffb_7.aspect check_fcc798a40ffb_7.conduct = .no) :=
  outcomes check_fcc798a40ffb_7 e
example : tests check_fcc798a40ffb_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第十七条（节选）　规划测绘应当按照市规划行政主管部门依据本市城市总体规划、详细规划和专业规划提出的规划条件进行。
义务限定核对·依据或标准
-/
def check_c48ba73bd3a9_17 : Rule :=
  ⟨"规划测绘应当", .basis, "按照市规划行政主管部门依据本市城市总体规划、详细规划和专业规划提出的规划条件进行"⟩
theorem rule_c48ba73bd3a9_17 (e : Evidence) :
    (review check_c48ba73bd3a9_17 e = .matched ↔
      e.scope check_c48ba73bd3a9_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_c48ba73bd3a9_17.conduct = .yes ∧ e.qualification check_c48ba73bd3a9_17.aspect check_c48ba73bd3a9_17.conduct = .yes) ∧
    (review check_c48ba73bd3a9_17 e = .wrongQualification ↔
      e.scope check_c48ba73bd3a9_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_c48ba73bd3a9_17.conduct = .yes ∧ e.qualification check_c48ba73bd3a9_17.aspect check_c48ba73bd3a9_17.conduct = .no) :=
  outcomes check_c48ba73bd3a9_17 e
example : tests check_c48ba73bd3a9_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第十八条（节选）　物业服务用房的面积、位置应当在规划许可证、房屋买卖合同中载明。
义务限定核对·时间地点或场合
-/
def check_f6387d871123_18 : Rule :=
  ⟨"物业服务用房的面积、位置应当", .occasion, "在规划许可证、房屋买卖合同中载明"⟩
theorem rule_f6387d871123_18 (e : Evidence) :
    (review check_f6387d871123_18 e = .matched ↔
      e.scope check_f6387d871123_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_f6387d871123_18.conduct = .yes ∧ e.qualification check_f6387d871123_18.aspect check_f6387d871123_18.conduct = .yes) ∧
    (review check_f6387d871123_18 e = .wrongQualification ↔
      e.scope check_f6387d871123_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_f6387d871123_18.conduct = .yes ∧ e.qualification check_f6387d871123_18.aspect check_f6387d871123_18.conduct = .no) :=
  outcomes check_f6387d871123_18 e
example : tests check_f6387d871123_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第二十条（节选）　广播、电视、报刊等新闻媒体应当向公众开展精神卫生知识的公益性宣传。
义务限定核对·接收方
-/
def check_20a816d10e6c_20 : Rule :=
  ⟨"广播、电视、报刊等新闻媒体应当", .recipient, "向公众开展精神卫生知识的公益性宣传"⟩
theorem rule_20a816d10e6c_20 (e : Evidence) :
    (review check_20a816d10e6c_20 e = .matched ↔
      e.scope check_20a816d10e6c_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_20a816d10e6c_20.conduct = .yes ∧ e.qualification check_20a816d10e6c_20.aspect check_20a816d10e6c_20.conduct = .yes) ∧
    (review check_20a816d10e6c_20 e = .wrongQualification ↔
      e.scope check_20a816d10e6c_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_20a816d10e6c_20.conduct = .yes ∧ e.qualification check_20a816d10e6c_20.aspect check_20a816d10e6c_20.conduct = .no) :=
  outcomes check_20a816d10e6c_20 e
example : tests check_20a816d10e6c_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第十九条（节选）　长城保护员应当对负责的长城点段进行日常巡查、看护，协助做好长城日常养护、保护宣传等工作。
义务限定核对·所涉对象
-/
def check_d89de885c8e2_19 : Rule :=
  ⟨"长城保护员应当", .target, "对负责的长城点段进行日常巡查、看护，协助做好长城日常养护、保护宣传等工作"⟩
theorem rule_d89de885c8e2_19 (e : Evidence) :
    (review check_d89de885c8e2_19 e = .matched ↔
      e.scope check_d89de885c8e2_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_d89de885c8e2_19.conduct = .yes ∧ e.qualification check_d89de885c8e2_19.aspect check_d89de885c8e2_19.conduct = .yes) ∧
    (review check_d89de885c8e2_19 e = .wrongQualification ↔
      e.scope check_d89de885c8e2_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_d89de885c8e2_19.conduct = .yes ∧ e.qualification check_d89de885c8e2_19.aspect check_d89de885c8e2_19.conduct = .no) :=
  outcomes check_d89de885c8e2_19 e
example : tests check_d89de885c8e2_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
