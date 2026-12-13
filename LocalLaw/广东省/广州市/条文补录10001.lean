import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第三十八条（节选）　市、区人民政府及其行政管理部门应当利用电子信息手段依法公开政府信息，在公共场所提供无线上网和电子触摸屏等设施，方便公众查询信息，为公众生活提供便利。
义务限定核对·行为方式
-/
def check_ee33a9bef93f_38 : Rule :=
  ⟨"市、区人民政府及其行政管理部门应当", .means, "利用电子信息手段依法公开政府信息，在公共场所提供无线上网和电子触摸屏等设施，方便公众查询信息，为公众生活提供便利"⟩
theorem rule_ee33a9bef93f_38 (e : Evidence) :
    (review check_ee33a9bef93f_38 e = .matched ↔
      e.scope check_ee33a9bef93f_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_ee33a9bef93f_38.conduct = .yes ∧ e.qualification check_ee33a9bef93f_38.aspect check_ee33a9bef93f_38.conduct = .yes) ∧
    (review check_ee33a9bef93f_38 e = .wrongQualification ↔
      e.scope check_ee33a9bef93f_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_ee33a9bef93f_38.conduct = .yes ∧ e.qualification check_ee33a9bef93f_38.aspect check_ee33a9bef93f_38.conduct = .no) :=
  outcomes check_ee33a9bef93f_38 e
example : tests check_ee33a9bef93f_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第三十八条（节选）　区域总馆应当根据村、社区居民的年龄结构、文化程度、就业状况等，有针对性地配置村、社区图书室的文献信息资源，改善阅读环境，提高服务水平。
义务限定核对·依据或标准
-/
def check_c0555304d246_38 : Rule :=
  ⟨"区域总馆应当", .basis, "根据村、社区居民的年龄结构、文化程度、就业状况等，有针对性地配置村、社区图书室的文献信息资源，改善阅读环境，提高服务水平"⟩
theorem rule_c0555304d246_38 (e : Evidence) :
    (review check_c0555304d246_38 e = .matched ↔
      e.scope check_c0555304d246_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0555304d246_38.conduct = .yes ∧ e.qualification check_c0555304d246_38.aspect check_c0555304d246_38.conduct = .yes) ∧
    (review check_c0555304d246_38 e = .wrongQualification ↔
      e.scope check_c0555304d246_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0555304d246_38.conduct = .yes ∧ e.qualification check_c0555304d246_38.aspect check_c0555304d246_38.conduct = .no) :=
  outcomes check_c0555304d246_38 e
example : tests check_c0555304d246_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第四十条（节选）　中心馆、区域总馆及其分馆应当在2020年前实现文献信息资源的通借通还。
义务限定核对·时间地点或场合
-/
def check_c0555304d246_40 : Rule :=
  ⟨"中心馆、区域总馆及其分馆应当", .occasion, "在2020年前实现文献信息资源的通借通还"⟩
theorem rule_c0555304d246_40 (e : Evidence) :
    (review check_c0555304d246_40 e = .matched ↔
      e.scope check_c0555304d246_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0555304d246_40.conduct = .yes ∧ e.qualification check_c0555304d246_40.aspect check_c0555304d246_40.conduct = .yes) ∧
    (review check_c0555304d246_40 e = .wrongQualification ↔
      e.scope check_c0555304d246_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_c0555304d246_40.conduct = .yes ∧ e.qualification check_c0555304d246_40.aspect check_c0555304d246_40.conduct = .no) :=
  outcomes check_c0555304d246_40 e
example : tests check_c0555304d246_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第四十四条（节选）　首末站、枢纽站的公共汽车电车应当在指定位置停车候客。
义务限定核对·时间地点或场合
-/
def check_ac70a1a9a5c4_44 : Rule :=
  ⟨"首末站、枢纽站的公共汽车电车应当", .occasion, "在指定位置停车候客"⟩
theorem rule_ac70a1a9a5c4_44 (e : Evidence) :
    (review check_ac70a1a9a5c4_44 e = .matched ↔
      e.scope check_ac70a1a9a5c4_44.context = .yes ∧ e.linked = .yes ∧
      e.action check_ac70a1a9a5c4_44.conduct = .yes ∧ e.qualification check_ac70a1a9a5c4_44.aspect check_ac70a1a9a5c4_44.conduct = .yes) ∧
    (review check_ac70a1a9a5c4_44 e = .wrongQualification ↔
      e.scope check_ac70a1a9a5c4_44.context = .yes ∧ e.linked = .yes ∧
      e.action check_ac70a1a9a5c4_44.conduct = .yes ∧ e.qualification check_ac70a1a9a5c4_44.aspect check_ac70a1a9a5c4_44.conduct = .no) :=
  outcomes check_ac70a1a9a5c4_44 e
example : tests check_ac70a1a9a5c4_44 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第二十六条（节选）　南沙新区应当在产业发展、社会治理、综合服务、环境保护、人才培养等方面加强与港澳地区的全方位合作，以金融保险、商业服务、休闲旅游、航运物流、科技创新、研发设计、法律服务、文化创意、教育培训等为重点合作领域，提升区域产业核心竞争力。
义务限定核对·时间地点或场合
-/
def check_2779f59e98d6_26 : Rule :=
  ⟨"南沙新区应当", .occasion, "在产业发展、社会治理、综合服务、环境保护、人才培养等方面加强与港澳地区的全方位合作，以金融保险、商业服务、休闲旅游、航运物流、科技创新、研发设计、法律服务、文化创意、教育培训等为重点合作领域，提升区域产业核心竞争力"⟩
theorem rule_2779f59e98d6_26 (e : Evidence) :
    (review check_2779f59e98d6_26 e = .matched ↔
      e.scope check_2779f59e98d6_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_2779f59e98d6_26.conduct = .yes ∧ e.qualification check_2779f59e98d6_26.aspect check_2779f59e98d6_26.conduct = .yes) ∧
    (review check_2779f59e98d6_26 e = .wrongQualification ↔
      e.scope check_2779f59e98d6_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_2779f59e98d6_26.conduct = .yes ∧ e.qualification check_2779f59e98d6_26.aspect check_2779f59e98d6_26.conduct = .no) :=
  outcomes check_2779f59e98d6_26 e
example : tests check_2779f59e98d6_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第四条（节选）　本市城中村改造应当坚持政府主导、市场运作，规划先行、依法征收，公众参与、共建共治的原则。
义务限定核对·原则要求
-/
def check_b0f3d1000090_4 : Rule :=
  ⟨"本市城中村改造应当", .principle, "坚持政府主导、市场运作，规划先行、依法征收，公众参与、共建共治的原则"⟩
theorem rule_b0f3d1000090_4 (e : Evidence) :
    (review check_b0f3d1000090_4 e = .matched ↔
      e.scope check_b0f3d1000090_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_b0f3d1000090_4.conduct = .yes ∧ e.qualification check_b0f3d1000090_4.aspect check_b0f3d1000090_4.conduct = .yes) ∧
    (review check_b0f3d1000090_4 e = .wrongQualification ↔
      e.scope check_b0f3d1000090_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_b0f3d1000090_4.conduct = .yes ∧ e.qualification check_b0f3d1000090_4.aspect check_b0f3d1000090_4.conduct = .no) :=
  outcomes check_b0f3d1000090_4 e
example : tests check_b0f3d1000090_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第十二条（节选）　城中村改造应当依法严格落实国土空间规划中城镇开发边界、生态保护红线、历史文化保护、城市安全韧性等刚性管控要求，在资源环境承载能力和国土空间开发适宜性评价的基础上确定规划指标。
义务限定核对·依据或标准
-/
def check_b0f3d1000090_12 : Rule :=
  ⟨"城中村改造应当", .basis, "依法严格落实国土空间规划中城镇开发边界、生态保护红线、历史文化保护、城市安全韧性等刚性管控要求，在资源环境承载能力和国土空间开发适宜性评价的基础上确定规划指标"⟩
theorem rule_b0f3d1000090_12 (e : Evidence) :
    (review check_b0f3d1000090_12 e = .matched ↔
      e.scope check_b0f3d1000090_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_b0f3d1000090_12.conduct = .yes ∧ e.qualification check_b0f3d1000090_12.aspect check_b0f3d1000090_12.conduct = .yes) ∧
    (review check_b0f3d1000090_12 e = .wrongQualification ↔
      e.scope check_b0f3d1000090_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_b0f3d1000090_12.conduct = .yes ∧ e.qualification check_b0f3d1000090_12.aspect check_b0f3d1000090_12.conduct = .no) :=
  outcomes check_b0f3d1000090_12 e
example : tests check_b0f3d1000090_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第四条（节选）　市、区县级人民政府每年应当将教育经费在财政预算中单独列项或者列表，经同级人民代表大会审查和批准后执行，并向同级人民代表大会报告执行情况，接受监督。
义务限定核对·处置对象
-/
def check_82e2f0530a7e_4 : Rule :=
  ⟨"市、区县级人民政府每年应当", .subjectMatter, "将教育经费在财政预算中单独列项或者列表，经同级人民代表大会审查和批准后执行，并向同级人民代表大会报告执行情况，接受监督"⟩
theorem rule_82e2f0530a7e_4 (e : Evidence) :
    (review check_82e2f0530a7e_4 e = .matched ↔
      e.scope check_82e2f0530a7e_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_82e2f0530a7e_4.conduct = .yes ∧ e.qualification check_82e2f0530a7e_4.aspect check_82e2f0530a7e_4.conduct = .yes) ∧
    (review check_82e2f0530a7e_4 e = .wrongQualification ↔
      e.scope check_82e2f0530a7e_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_82e2f0530a7e_4.conduct = .yes ∧ e.qualification check_82e2f0530a7e_4.aspect check_82e2f0530a7e_4.conduct = .no) :=
  outcomes check_82e2f0530a7e_4 e
example : tests check_82e2f0530a7e_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第十三条（节选）　户籍在允许土葬的地区内的人员在当地死亡后，提倡实行火葬，土葬的必须在当地农村的公益性墓地埋葬。
义务限定核对·时间地点或场合
-/
def check_32b2fa54186e_13 : Rule :=
  ⟨"户籍在允许土葬的地区内的人员在当地死亡后，提倡实行火葬，土葬的必须", .occasion, "在当地农村的公益性墓地埋葬"⟩
theorem rule_32b2fa54186e_13 (e : Evidence) :
    (review check_32b2fa54186e_13 e = .matched ↔
      e.scope check_32b2fa54186e_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_32b2fa54186e_13.conduct = .yes ∧ e.qualification check_32b2fa54186e_13.aspect check_32b2fa54186e_13.conduct = .yes) ∧
    (review check_32b2fa54186e_13 e = .wrongQualification ↔
      e.scope check_32b2fa54186e_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_32b2fa54186e_13.conduct = .yes ∧ e.qualification check_32b2fa54186e_13.aspect check_32b2fa54186e_13.conduct = .no) :=
  outcomes check_32b2fa54186e_13 e
example : tests check_32b2fa54186e_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第三十四条（节选）　使用财政资金购买社会工作服务的项目实施效果评估结果应当作为购买方决定继续、中止项目或者再次委托项目的重要依据。
义务限定核对·用途限定
-/
def check_6b7cfa451e48_34 : Rule :=
  ⟨"使用财政资金购买社会工作服务的项目实施效果评估结果应当", .purpose, "作为购买方决定继续、中止项目或者再次委托项目的重要依据"⟩
theorem rule_6b7cfa451e48_34 (e : Evidence) :
    (review check_6b7cfa451e48_34 e = .matched ↔
      e.scope check_6b7cfa451e48_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_6b7cfa451e48_34.conduct = .yes ∧ e.qualification check_6b7cfa451e48_34.aspect check_6b7cfa451e48_34.conduct = .yes) ∧
    (review check_6b7cfa451e48_34 e = .wrongQualification ↔
      e.scope check_6b7cfa451e48_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_6b7cfa451e48_34.conduct = .yes ∧ e.qualification check_6b7cfa451e48_34.aspect check_6b7cfa451e48_34.conduct = .no) :=
  outcomes check_6b7cfa451e48_34 e
example : tests check_6b7cfa451e48_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

end LocalLaw.Supplement
