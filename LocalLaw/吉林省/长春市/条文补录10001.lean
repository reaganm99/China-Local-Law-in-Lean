import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第十三条（节选）　参加主任会议的组成人员和列席人员，发言应当针对议题，简明扼要，提高议事效率。
义务限定核对·所涉对象
-/
def check_9cd8f479527a_13 : Rule :=
  ⟨"参加主任会议的组成人员和列席人员，发言应当", .target, "针对议题，简明扼要，提高议事效率"⟩
theorem rule_9cd8f479527a_13 (e : Evidence) :
    (review check_9cd8f479527a_13 e = .matched ↔
      e.scope check_9cd8f479527a_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_9cd8f479527a_13.conduct = .yes ∧ e.qualification check_9cd8f479527a_13.aspect check_9cd8f479527a_13.conduct = .yes) ∧
    (review check_9cd8f479527a_13 e = .wrongQualification ↔
      e.scope check_9cd8f479527a_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_9cd8f479527a_13.conduct = .yes ∧ e.qualification check_9cd8f479527a_13.aspect check_9cd8f479527a_13.conduct = .no) :=
  outcomes check_9cd8f479527a_13 e
example : tests check_9cd8f479527a_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第七条（节选）　市人大专门委员会组成人员的人选必须在本届市人大代表中提名。
义务限定核对·时间地点或场合
-/
def check_ca8334b4bb06_7 : Rule :=
  ⟨"市人大专门委员会组成人员的人选必须", .occasion, "在本届市人大代表中提名"⟩
theorem rule_ca8334b4bb06_7 (e : Evidence) :
    (review check_ca8334b4bb06_7 e = .matched ↔
      e.scope check_ca8334b4bb06_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca8334b4bb06_7.conduct = .yes ∧ e.qualification check_ca8334b4bb06_7.aspect check_ca8334b4bb06_7.conduct = .yes) ∧
    (review check_ca8334b4bb06_7 e = .wrongQualification ↔
      e.scope check_ca8334b4bb06_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca8334b4bb06_7.conduct = .yes ∧ e.qualification check_ca8334b4bb06_7.aspect check_ca8334b4bb06_7.conduct = .no) :=
  outcomes check_ca8334b4bb06_7 e
example : tests check_ca8334b4bb06_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第八条（节选）　代表资格审查委员会组成人员的人选必须在本届市人大常委会组成人员中提名。
义务限定核对·时间地点或场合
-/
def check_ca8334b4bb06_8 : Rule :=
  ⟨"代表资格审查委员会组成人员的人选必须", .occasion, "在本届市人大常委会组成人员中提名"⟩
theorem rule_ca8334b4bb06_8 (e : Evidence) :
    (review check_ca8334b4bb06_8 e = .matched ↔
      e.scope check_ca8334b4bb06_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca8334b4bb06_8.conduct = .yes ∧ e.qualification check_ca8334b4bb06_8.aspect check_ca8334b4bb06_8.conduct = .yes) ∧
    (review check_ca8334b4bb06_8 e = .wrongQualification ↔
      e.scope check_ca8334b4bb06_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_ca8334b4bb06_8.conduct = .yes ∧ e.qualification check_ca8334b4bb06_8.aspect check_ca8334b4bb06_8.conduct = .no) :=
  outcomes check_ca8334b4bb06_8 e
example : tests check_ca8334b4bb06_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第二十五条（节选）　更换水表应当事先告知用户。
义务限定核对·时机与频次
-/
def check_7b8391d0e3f8_25 : Rule :=
  ⟨"更换水表应当", .timing, "事先告知用户"⟩
theorem rule_7b8391d0e3f8_25 (e : Evidence) :
    (review check_7b8391d0e3f8_25 e = .matched ↔
      e.scope check_7b8391d0e3f8_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_7b8391d0e3f8_25.conduct = .yes ∧ e.qualification check_7b8391d0e3f8_25.aspect check_7b8391d0e3f8_25.conduct = .yes) ∧
    (review check_7b8391d0e3f8_25 e = .wrongQualification ↔
      e.scope check_7b8391d0e3f8_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_7b8391d0e3f8_25.conduct = .yes ∧ e.qualification check_7b8391d0e3f8_25.aspect check_7b8391d0e3f8_25.conduct = .no) :=
  outcomes check_7b8391d0e3f8_25 e
example : tests check_7b8391d0e3f8_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第三十一条（节选）　公园的开放时间、收费标准应当在公园入口处公示。
义务限定核对·时间地点或场合
-/
def check_5dd8178d2b35_31 : Rule :=
  ⟨"公园的开放时间、收费标准应当", .occasion, "在公园入口处公示"⟩
theorem rule_5dd8178d2b35_31 (e : Evidence) :
    (review check_5dd8178d2b35_31 e = .matched ↔
      e.scope check_5dd8178d2b35_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_5dd8178d2b35_31.conduct = .yes ∧ e.qualification check_5dd8178d2b35_31.aspect check_5dd8178d2b35_31.conduct = .yes) ∧
    (review check_5dd8178d2b35_31 e = .wrongQualification ↔
      e.scope check_5dd8178d2b35_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_5dd8178d2b35_31.conduct = .yes ∧ e.qualification check_5dd8178d2b35_31.aspect check_5dd8178d2b35_31.conduct = .no) :=
  outcomes check_5dd8178d2b35_31 e
example : tests check_5dd8178d2b35_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第十四条（节选）　销售农业机械的单位和个人对其销售的农业机械应当在国家或者生产单位规定的保证期内对用户实行包修、包换、包退。
义务限定核对·时间地点或场合
-/
def check_9a302beea501_14 : Rule :=
  ⟨"销售农业机械的单位和个人对其销售的农业机械应当", .occasion, "在国家或者生产单位规定的保证期内对用户实行包修、包换、包退"⟩
theorem rule_9a302beea501_14 (e : Evidence) :
    (review check_9a302beea501_14 e = .matched ↔
      e.scope check_9a302beea501_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a302beea501_14.conduct = .yes ∧ e.qualification check_9a302beea501_14.aspect check_9a302beea501_14.conduct = .yes) ∧
    (review check_9a302beea501_14 e = .wrongQualification ↔
      e.scope check_9a302beea501_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a302beea501_14.conduct = .yes ∧ e.qualification check_9a302beea501_14.aspect check_9a302beea501_14.conduct = .no) :=
  outcomes check_9a302beea501_14 e
example : tests check_9a302beea501_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第三十条（节选）　农业机械技术应当通过试验、示范、培训、指导以及咨询服务等方式进行推广应用。
义务限定核对·行为方式
-/
def check_9a302beea501_30 : Rule :=
  ⟨"农业机械技术应当", .means, "通过试验、示范、培训、指导以及咨询服务等方式进行推广应用"⟩
theorem rule_9a302beea501_30 (e : Evidence) :
    (review check_9a302beea501_30 e = .matched ↔
      e.scope check_9a302beea501_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a302beea501_30.conduct = .yes ∧ e.qualification check_9a302beea501_30.aspect check_9a302beea501_30.conduct = .yes) ∧
    (review check_9a302beea501_30 e = .wrongQualification ↔
      e.scope check_9a302beea501_30.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a302beea501_30.conduct = .yes ∧ e.qualification check_9a302beea501_30.aspect check_9a302beea501_30.conduct = .no) :=
  outcomes check_9a302beea501_30 e
example : tests check_9a302beea501_30 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第三十八条（节选）　架空线缆和杆架应当按照规划逐步改造入地埋设或者采取隐蔽措施。
义务限定核对·依据或标准
-/
def check_b66879de6dcf_38 : Rule :=
  ⟨"架空线缆和杆架应当", .basis, "按照规划逐步改造入地埋设或者采取隐蔽措施"⟩
theorem rule_b66879de6dcf_38 (e : Evidence) :
    (review check_b66879de6dcf_38 e = .matched ↔
      e.scope check_b66879de6dcf_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_b66879de6dcf_38.conduct = .yes ∧ e.qualification check_b66879de6dcf_38.aspect check_b66879de6dcf_38.conduct = .yes) ∧
    (review check_b66879de6dcf_38 e = .wrongQualification ↔
      e.scope check_b66879de6dcf_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_b66879de6dcf_38.conduct = .yes ∧ e.qualification check_b66879de6dcf_38.aspect check_b66879de6dcf_38.conduct = .no) :=
  outcomes check_b66879de6dcf_38 e
example : tests check_b66879de6dcf_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第三十九条（节选）　保护对象主管部门和其他相关部门在历史文化名城保护工作中应当运用数字化等新技术、新方法，开展保护对象的信息采集和分析，实现数据高效归集、共享，并为公众查询历史文化信息等相关内容提供便利。
义务限定核对·行为方式
-/
def check_f7ea3c4dc2b8_39 : Rule :=
  ⟨"保护对象主管部门和其他相关部门在历史文化名城保护工作中应当", .means, "运用数字化等新技术、新方法，开展保护对象的信息采集和分析，实现数据高效归集、共享，并为公众查询历史文化信息等相关内容提供便利"⟩
theorem rule_f7ea3c4dc2b8_39 (e : Evidence) :
    (review check_f7ea3c4dc2b8_39 e = .matched ↔
      e.scope check_f7ea3c4dc2b8_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_f7ea3c4dc2b8_39.conduct = .yes ∧ e.qualification check_f7ea3c4dc2b8_39.aspect check_f7ea3c4dc2b8_39.conduct = .yes) ∧
    (review check_f7ea3c4dc2b8_39 e = .wrongQualification ↔
      e.scope check_f7ea3c4dc2b8_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_f7ea3c4dc2b8_39.conduct = .yes ∧ e.qualification check_f7ea3c4dc2b8_39.aspect check_f7ea3c4dc2b8_39.conduct = .no) :=
  outcomes check_f7ea3c4dc2b8_39 e
example : tests check_f7ea3c4dc2b8_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第五十四条（节选）　建设工程设计单位进行建设工程设计时应当按照城乡规划主管部门提出的规划条件进行设计。
义务限定核对·依据或标准
-/
def check_5152916e18a2_54 : Rule :=
  ⟨"建设工程设计单位进行建设工程设计时应当", .basis, "按照城乡规划主管部门提出的规划条件进行设计"⟩
theorem rule_5152916e18a2_54 (e : Evidence) :
    (review check_5152916e18a2_54 e = .matched ↔
      e.scope check_5152916e18a2_54.context = .yes ∧ e.linked = .yes ∧
      e.action check_5152916e18a2_54.conduct = .yes ∧ e.qualification check_5152916e18a2_54.aspect check_5152916e18a2_54.conduct = .yes) ∧
    (review check_5152916e18a2_54 e = .wrongQualification ↔
      e.scope check_5152916e18a2_54.context = .yes ∧ e.linked = .yes ∧
      e.action check_5152916e18a2_54.conduct = .yes ∧ e.qualification check_5152916e18a2_54.aspect check_5152916e18a2_54.conduct = .no) :=
  outcomes check_5152916e18a2_54 e
example : tests check_5152916e18a2_54 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第十三条（节选）　建设单位被撤销或者注销的，建设工程档案应当向其主管部门或者城建档案管理机构移交。
义务限定核对·接收方
-/
def check_36271675561a_13 : Rule :=
  ⟨"建设单位被撤销或者注销的，建设工程档案应当", .recipient, "向其主管部门或者城建档案管理机构移交"⟩
theorem rule_36271675561a_13 (e : Evidence) :
    (review check_36271675561a_13 e = .matched ↔
      e.scope check_36271675561a_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_36271675561a_13.conduct = .yes ∧ e.qualification check_36271675561a_13.aspect check_36271675561a_13.conduct = .yes) ∧
    (review check_36271675561a_13 e = .wrongQualification ↔
      e.scope check_36271675561a_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_36271675561a_13.conduct = .yes ∧ e.qualification check_36271675561a_13.aspect check_36271675561a_13.conduct = .no) :=
  outcomes check_36271675561a_13 e
example : tests check_36271675561a_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第三十一条（节选）　幼儿园应当依法与教职工签订劳动合同或者聘用合同，依法保障教职工的工资、福利待遇和其他合法权益，并为教职工缴纳社会保险费。
义务限定核对·依据或标准
-/
def check_d9106782bc39_31 : Rule :=
  ⟨"幼儿园应当", .basis, "依法与教职工签订劳动合同或者聘用合同，依法保障教职工的工资、福利待遇和其他合法权益，并为教职工缴纳社会保险费"⟩
theorem rule_d9106782bc39_31 (e : Evidence) :
    (review check_d9106782bc39_31 e = .matched ↔
      e.scope check_d9106782bc39_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_d9106782bc39_31.conduct = .yes ∧ e.qualification check_d9106782bc39_31.aspect check_d9106782bc39_31.conduct = .yes) ∧
    (review check_d9106782bc39_31 e = .wrongQualification ↔
      e.scope check_d9106782bc39_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_d9106782bc39_31.conduct = .yes ∧ e.qualification check_d9106782bc39_31.aspect check_d9106782bc39_31.conduct = .no) :=
  outcomes check_d9106782bc39_31 e
example : tests check_d9106782bc39_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第四条（节选）　凡获奖成果，必须坚持以马克思列宁主义、毛泽东思想和邓小平理论为指导，坚持党的基本纲领和基本路线，理论联系实际，具有较高学术水平或者应用价值。
义务限定核对·原则要求
-/
def check_bc76fff56a18_4 : Rule :=
  ⟨"凡获奖成果，必须", .principle, "坚持以马克思列宁主义、毛泽东思想和邓小平理论为指导，坚持党的基本纲领和基本路线，理论联系实际，具有较高学术水平或者应用价值"⟩
theorem rule_bc76fff56a18_4 (e : Evidence) :
    (review check_bc76fff56a18_4 e = .matched ↔
      e.scope check_bc76fff56a18_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc76fff56a18_4.conduct = .yes ∧ e.qualification check_bc76fff56a18_4.aspect check_bc76fff56a18_4.conduct = .yes) ∧
    (review check_bc76fff56a18_4 e = .wrongQualification ↔
      e.scope check_bc76fff56a18_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc76fff56a18_4.conduct = .yes ∧ e.qualification check_bc76fff56a18_4.aspect check_bc76fff56a18_4.conduct = .no) :=
  outcomes check_bc76fff56a18_4 e
example : tests check_bc76fff56a18_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第十二条（节选）　新建城镇居民楼的信报箱应当由建设单位按照国家规定的标准设置，并纳入建筑工程统一规划、设计、施工和验收，与建筑工程同时投入使用。
义务限定核对·实施方
-/
def check_ecc38452e79c_12 : Rule :=
  ⟨"新建城镇居民楼的信报箱应当", .executor, "由建设单位按照国家规定的标准设置，并纳入建筑工程统一规划、设计、施工和验收，与建筑工程同时投入使用"⟩
theorem rule_ecc38452e79c_12 (e : Evidence) :
    (review check_ecc38452e79c_12 e = .matched ↔
      e.scope check_ecc38452e79c_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_ecc38452e79c_12.conduct = .yes ∧ e.qualification check_ecc38452e79c_12.aspect check_ecc38452e79c_12.conduct = .yes) ∧
    (review check_ecc38452e79c_12 e = .wrongQualification ↔
      e.scope check_ecc38452e79c_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_ecc38452e79c_12.conduct = .yes ∧ e.qualification check_ecc38452e79c_12.aspect check_ecc38452e79c_12.conduct = .no) :=
  outcomes check_ecc38452e79c_12 e
example : tests check_ecc38452e79c_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第九条（节选）　汽开区管委会应当根据实际需要，按照精简、高效的原则设立职能部门，具体负责汽开区的管理事务。
义务限定核对·依据或标准
-/
def check_9a4f77c01dfc_9 : Rule :=
  ⟨"汽开区管委会应当", .basis, "根据实际需要，按照精简、高效的原则设立职能部门，具体负责汽开区的管理事务"⟩
theorem rule_9a4f77c01dfc_9 (e : Evidence) :
    (review check_9a4f77c01dfc_9 e = .matched ↔
      e.scope check_9a4f77c01dfc_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a4f77c01dfc_9.conduct = .yes ∧ e.qualification check_9a4f77c01dfc_9.aspect check_9a4f77c01dfc_9.conduct = .yes) ∧
    (review check_9a4f77c01dfc_9 e = .wrongQualification ↔
      e.scope check_9a4f77c01dfc_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a4f77c01dfc_9.conduct = .yes ∧ e.qualification check_9a4f77c01dfc_9.aspect check_9a4f77c01dfc_9.conduct = .no) :=
  outcomes check_9a4f77c01dfc_9 e
example : tests check_9a4f77c01dfc_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第十三条（节选）　汽开区管委会应当依据城市总体规划和土地利用总体规划，按照支持和服务汽车产业发展的需要，编制汽开区分区规划，经市人民政府批准后组织实施。
义务限定核对·依据或标准
-/
def check_9a4f77c01dfc_13 : Rule :=
  ⟨"汽开区管委会应当", .basis, "依据城市总体规划和土地利用总体规划，按照支持和服务汽车产业发展的需要，编制汽开区分区规划，经市人民政府批准后组织实施"⟩
theorem rule_9a4f77c01dfc_13 (e : Evidence) :
    (review check_9a4f77c01dfc_13 e = .matched ↔
      e.scope check_9a4f77c01dfc_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a4f77c01dfc_13.conduct = .yes ∧ e.qualification check_9a4f77c01dfc_13.aspect check_9a4f77c01dfc_13.conduct = .yes) ∧
    (review check_9a4f77c01dfc_13 e = .wrongQualification ↔
      e.scope check_9a4f77c01dfc_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a4f77c01dfc_13.conduct = .yes ∧ e.qualification check_9a4f77c01dfc_13.aspect check_9a4f77c01dfc_13.conduct = .no) :=
  outcomes check_9a4f77c01dfc_13 e
example : tests check_9a4f77c01dfc_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
