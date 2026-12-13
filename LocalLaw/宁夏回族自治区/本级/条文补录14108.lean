import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第二十八条（节选）　县级以上人民政府应当根据区域面积、路网规模、管理对象数量等因素，配备或者配置与交通运输综合行政执法工作实际需要相适应的行政执法人员以及办公场所、执法服装、装备设施等。
义务限定核对·依据或标准
-/
def check_8c9d85b768dd_28 : Rule :=
  ⟨"县级以上人民政府应当", .basis, "根据区域面积、路网规模、管理对象数量等因素，配备或者配置与交通运输综合行政执法工作实际需要相适应的行政执法人员以及办公场所、执法服装、装备设施等"⟩
theorem rule_8c9d85b768dd_28 (e : Evidence) :
    (review check_8c9d85b768dd_28 e = .matched ↔
      e.scope check_8c9d85b768dd_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_8c9d85b768dd_28.conduct = .yes ∧ e.qualification check_8c9d85b768dd_28.aspect check_8c9d85b768dd_28.conduct = .yes) ∧
    (review check_8c9d85b768dd_28 e = .wrongQualification ↔
      e.scope check_8c9d85b768dd_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_8c9d85b768dd_28.conduct = .yes ∧ e.qualification check_8c9d85b768dd_28.aspect check_8c9d85b768dd_28.conduct = .no) :=
  outcomes check_8c9d85b768dd_28 e
example : tests check_8c9d85b768dd_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第二十七条（节选）　经人民调解委员会调解达成的口头或者书面调解协议，具有法律约束力，当事人应当按照约定履行。
义务限定核对·依据或标准
-/
def check_ccf5c4647fde_27 : Rule :=
  ⟨"经人民调解委员会调解达成的口头或者书面调解协议，具有法律约束力，当事人应当", .basis, "按照约定履行"⟩
theorem rule_ccf5c4647fde_27 (e : Evidence) :
    (review check_ccf5c4647fde_27 e = .matched ↔
      e.scope check_ccf5c4647fde_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_ccf5c4647fde_27.conduct = .yes ∧ e.qualification check_ccf5c4647fde_27.aspect check_ccf5c4647fde_27.conduct = .yes) ∧
    (review check_ccf5c4647fde_27 e = .wrongQualification ↔
      e.scope check_ccf5c4647fde_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_ccf5c4647fde_27.conduct = .yes ∧ e.qualification check_ccf5c4647fde_27.aspect check_ccf5c4647fde_27.conduct = .no) :=
  outcomes check_ccf5c4647fde_27 e
example : tests check_ccf5c4647fde_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第十条（节选）　市场主体应当遵守法律、法规和社会公德、商业道德，诚实守信、公平竞争，履行法定义务，承担社会责任，共同推进营商环境优化提升。
义务限定核对·依据或标准
-/
def check_5c38f80eb4a8_10 : Rule :=
  ⟨"市场主体应当", .basis, "遵守法律、法规和社会公德、商业道德，诚实守信、公平竞争，履行法定义务，承担社会责任，共同推进营商环境优化提升"⟩
theorem rule_5c38f80eb4a8_10 (e : Evidence) :
    (review check_5c38f80eb4a8_10 e = .matched ↔
      e.scope check_5c38f80eb4a8_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_5c38f80eb4a8_10.conduct = .yes ∧ e.qualification check_5c38f80eb4a8_10.aspect check_5c38f80eb4a8_10.conduct = .yes) ∧
    (review check_5c38f80eb4a8_10 e = .wrongQualification ↔
      e.scope check_5c38f80eb4a8_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_5c38f80eb4a8_10.conduct = .yes ∧ e.qualification check_5c38f80eb4a8_10.aspect check_5c38f80eb4a8_10.conduct = .no) :=
  outcomes check_5c38f80eb4a8_10 e
example : tests check_5c38f80eb4a8_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第五十一条（节选）　建设单位或者个人应当在施工现场对外公示建设工程规划许可证、乡村建设规划许可证及附件、附图，接受社会监督。
义务限定核对·时间地点或场合
-/
def check_2621b1950e60_51 : Rule :=
  ⟨"建设单位或者个人应当", .occasion, "在施工现场对外公示建设工程规划许可证、乡村建设规划许可证及附件、附图，接受社会监督"⟩
theorem rule_2621b1950e60_51 (e : Evidence) :
    (review check_2621b1950e60_51 e = .matched ↔
      e.scope check_2621b1950e60_51.context = .yes ∧ e.linked = .yes ∧
      e.action check_2621b1950e60_51.conduct = .yes ∧ e.qualification check_2621b1950e60_51.aspect check_2621b1950e60_51.conduct = .yes) ∧
    (review check_2621b1950e60_51 e = .wrongQualification ↔
      e.scope check_2621b1950e60_51.context = .yes ∧ e.linked = .yes ∧
      e.action check_2621b1950e60_51.conduct = .yes ∧ e.qualification check_2621b1950e60_51.aspect check_2621b1950e60_51.conduct = .no) :=
  outcomes check_2621b1950e60_51 e
example : tests check_2621b1950e60_51 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二十条（节选）　房地产开发企业应当按照土地使用权出让合同约定的土地用途、动工开发期限进行项目开发建设。
义务限定核对·依据或标准
-/
def check_e556c6cd0450_20 : Rule :=
  ⟨"房地产开发企业应当", .basis, "按照土地使用权出让合同约定的土地用途、动工开发期限进行项目开发建设"⟩
theorem rule_e556c6cd0450_20 (e : Evidence) :
    (review check_e556c6cd0450_20 e = .matched ↔
      e.scope check_e556c6cd0450_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_e556c6cd0450_20.conduct = .yes ∧ e.qualification check_e556c6cd0450_20.aspect check_e556c6cd0450_20.conduct = .yes) ∧
    (review check_e556c6cd0450_20 e = .wrongQualification ↔
      e.scope check_e556c6cd0450_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_e556c6cd0450_20.conduct = .yes ∧ e.qualification check_e556c6cd0450_20.aspect check_e556c6cd0450_20.conduct = .no) :=
  outcomes check_e556c6cd0450_20 e
example : tests check_e556c6cd0450_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第二十条（节选）　宗教活动场所应当在建筑、雕塑、绘画、装饰等方面融汇中华文化、体现中国风格，与周边环境相协调。
义务限定核对·时间地点或场合
-/
def check_cb084507879e_20 : Rule :=
  ⟨"宗教活动场所应当", .occasion, "在建筑、雕塑、绘画、装饰等方面融汇中华文化、体现中国风格，与周边环境相协调"⟩
theorem rule_cb084507879e_20 (e : Evidence) :
    (review check_cb084507879e_20 e = .matched ↔
      e.scope check_cb084507879e_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_cb084507879e_20.conduct = .yes ∧ e.qualification check_cb084507879e_20.aspect check_cb084507879e_20.conduct = .yes) ∧
    (review check_cb084507879e_20 e = .wrongQualification ↔
      e.scope check_cb084507879e_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_cb084507879e_20.conduct = .yes ∧ e.qualification check_cb084507879e_20.aspect check_cb084507879e_20.conduct = .no) :=
  outcomes check_cb084507879e_20 e
example : tests check_cb084507879e_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第三十七条（节选）　社区慈善组织应当通过社区公示栏等便于公众知晓的方式，依法公开慈善项目的使用管理、执行情况、开展成效等。
义务限定核对·行为方式
-/
def check_7d1cdf90eea6_37 : Rule :=
  ⟨"社区慈善组织应当", .means, "通过社区公示栏等便于公众知晓的方式，依法公开慈善项目的使用管理、执行情况、开展成效等"⟩
theorem rule_7d1cdf90eea6_37 (e : Evidence) :
    (review check_7d1cdf90eea6_37 e = .matched ↔
      e.scope check_7d1cdf90eea6_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_7d1cdf90eea6_37.conduct = .yes ∧ e.qualification check_7d1cdf90eea6_37.aspect check_7d1cdf90eea6_37.conduct = .yes) ∧
    (review check_7d1cdf90eea6_37 e = .wrongQualification ↔
      e.scope check_7d1cdf90eea6_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_7d1cdf90eea6_37.conduct = .yes ∧ e.qualification check_7d1cdf90eea6_37.aspect check_7d1cdf90eea6_37.conduct = .no) :=
  outcomes check_7d1cdf90eea6_37 e
example : tests check_7d1cdf90eea6_37 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三十四条（节选）　数据交易应当遵循自愿、平等、公平和诚实守信原则，遵守法律法规和商业道德，保障数据安全，保护个人信息和知识产权等。
义务限定核对·依据或标准
-/
def check_a517d136b85e_34 : Rule :=
  ⟨"数据交易应当", .basis, "遵循自愿、平等、公平和诚实守信原则，遵守法律法规和商业道德，保障数据安全，保护个人信息和知识产权等"⟩
theorem rule_a517d136b85e_34 (e : Evidence) :
    (review check_a517d136b85e_34 e = .matched ↔
      e.scope check_a517d136b85e_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_a517d136b85e_34.conduct = .yes ∧ e.qualification check_a517d136b85e_34.aspect check_a517d136b85e_34.conduct = .yes) ∧
    (review check_a517d136b85e_34 e = .wrongQualification ↔
      e.scope check_a517d136b85e_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_a517d136b85e_34.conduct = .yes ∧ e.qualification check_a517d136b85e_34.aspect check_a517d136b85e_34.conduct = .no) :=
  outcomes check_a517d136b85e_34 e
example : tests check_a517d136b85e_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四十三条（节选）　直接或者间接排放水污染物的企业事业单位和其他生产经营者应当配合生态环境主管部门的监督检查，如实反映情况，提供必要的资料。
义务限定核对·共同参与
-/
def check_5481e0afd7a1_43 : Rule :=
  ⟨"直接或者间接排放水污染物的企业事业单位和其他生产经营者应当", .joint, "配合生态环境主管部门的监督检查，如实反映情况，提供必要的资料"⟩
theorem rule_5481e0afd7a1_43 (e : Evidence) :
    (review check_5481e0afd7a1_43 e = .matched ↔
      e.scope check_5481e0afd7a1_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_5481e0afd7a1_43.conduct = .yes ∧ e.qualification check_5481e0afd7a1_43.aspect check_5481e0afd7a1_43.conduct = .yes) ∧
    (review check_5481e0afd7a1_43 e = .wrongQualification ↔
      e.scope check_5481e0afd7a1_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_5481e0afd7a1_43.conduct = .yes ∧ e.qualification check_5481e0afd7a1_43.aspect check_5481e0afd7a1_43.conduct = .no) :=
  outcomes check_5481e0afd7a1_43 e
example : tests check_5481e0afd7a1_43 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二十四条（节选）　企业事业单位和其他生产经营者应当配合生态环境主管部门的监督检查，如实反映情况，提供必要的资料。
义务限定核对·共同参与
-/
def check_bed5e5192b3f_24 : Rule :=
  ⟨"企业事业单位和其他生产经营者应当", .joint, "配合生态环境主管部门的监督检查，如实反映情况，提供必要的资料"⟩
theorem rule_bed5e5192b3f_24 (e : Evidence) :
    (review check_bed5e5192b3f_24 e = .matched ↔
      e.scope check_bed5e5192b3f_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_bed5e5192b3f_24.conduct = .yes ∧ e.qualification check_bed5e5192b3f_24.aspect check_bed5e5192b3f_24.conduct = .yes) ∧
    (review check_bed5e5192b3f_24 e = .wrongQualification ↔
      e.scope check_bed5e5192b3f_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_bed5e5192b3f_24.conduct = .yes ∧ e.qualification check_bed5e5192b3f_24.aspect check_bed5e5192b3f_24.conduct = .no) :=
  outcomes check_bed5e5192b3f_24 e
example : tests check_bed5e5192b3f_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三十四条（节选）　临时占用湿地期限届满后一年内，用地单位应当按照湿地恢复方案及时恢复湿地。
义务限定核对·依据或标准
-/
def check_d54ad78be947_34 : Rule :=
  ⟨"临时占用湿地期限届满后一年内，用地单位应当", .basis, "按照湿地恢复方案及时恢复湿地"⟩
theorem rule_d54ad78be947_34 (e : Evidence) :
    (review check_d54ad78be947_34 e = .matched ↔
      e.scope check_d54ad78be947_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_d54ad78be947_34.conduct = .yes ∧ e.qualification check_d54ad78be947_34.aspect check_d54ad78be947_34.conduct = .yes) ∧
    (review check_d54ad78be947_34 e = .wrongQualification ↔
      e.scope check_d54ad78be947_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_d54ad78be947_34.conduct = .yes ∧ e.qualification check_d54ad78be947_34.aspect check_d54ad78be947_34.conduct = .no) :=
  outcomes check_d54ad78be947_34 e
example : tests check_d54ad78be947_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第十二条（节选）　行政执法机关应当通过一定载体和方式，在行政执法事前、事中、事后环节，主动向当事人或者社会公众公开、公布有关行政执法信息，接受监督。
义务限定核对·行为方式
-/
def check_59a581020a34_12 : Rule :=
  ⟨"行政执法机关应当", .means, "通过一定载体和方式，在行政执法事前、事中、事后环节，主动向当事人或者社会公众公开、公布有关行政执法信息，接受监督"⟩
theorem rule_59a581020a34_12 (e : Evidence) :
    (review check_59a581020a34_12 e = .matched ↔
      e.scope check_59a581020a34_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_59a581020a34_12.conduct = .yes ∧ e.qualification check_59a581020a34_12.aspect check_59a581020a34_12.conduct = .yes) ∧
    (review check_59a581020a34_12 e = .wrongQualification ↔
      e.scope check_59a581020a34_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_59a581020a34_12.conduct = .yes ∧ e.qualification check_59a581020a34_12.aspect check_59a581020a34_12.conduct = .no) :=
  outcomes check_59a581020a34_12 e
example : tests check_59a581020a34_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
