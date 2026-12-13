import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第二十三条（节选）　询问笔录、检查笔录应当由行政执法人员、当事人、证人签名或者盖章。
义务限定核对·实施方
-/
def check_d04c90d55be5_23 : Rule :=
  ⟨"询问笔录、检查笔录应当", .executor, "由行政执法人员、当事人、证人签名或者盖章"⟩
theorem rule_d04c90d55be5_23 (e : Evidence) :
    (review check_d04c90d55be5_23 e = .matched ↔
      e.scope check_d04c90d55be5_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_d04c90d55be5_23.conduct = .yes ∧ e.qualification check_d04c90d55be5_23.aspect check_d04c90d55be5_23.conduct = .yes) ∧
    (review check_d04c90d55be5_23 e = .wrongQualification ↔
      e.scope check_d04c90d55be5_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_d04c90d55be5_23.conduct = .yes ∧ e.qualification check_d04c90d55be5_23.aspect check_d04c90d55be5_23.conduct = .no) :=
  outcomes check_d04c90d55be5_23 e
example : tests check_d04c90d55be5_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第二十八条（节选）　重新订立工资集体合同的应当按照本条例规定程序进行新一轮工资集体协商。
义务限定核对·依据或标准
-/
def check_044effc70ce4_28 : Rule :=
  ⟨"重新订立工资集体合同的应当", .basis, "按照本条例规定程序进行新一轮工资集体协商"⟩
theorem rule_044effc70ce4_28 (e : Evidence) :
    (review check_044effc70ce4_28 e = .matched ↔
      e.scope check_044effc70ce4_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_044effc70ce4_28.conduct = .yes ∧ e.qualification check_044effc70ce4_28.aspect check_044effc70ce4_28.conduct = .yes) ∧
    (review check_044effc70ce4_28 e = .wrongQualification ↔
      e.scope check_044effc70ce4_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_044effc70ce4_28.conduct = .yes ∧ e.qualification check_044effc70ce4_28.aspect check_044effc70ce4_28.conduct = .no) :=
  outcomes check_044effc70ce4_28 e
example : tests check_044effc70ce4_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第二十一条（节选）　农业机械技术应当通过试验、示范、培训、指导以及咨询服务等方式进行推广应用。
义务限定核对·行为方式
-/
def check_5659c0141131_21 : Rule :=
  ⟨"农业机械技术应当", .means, "通过试验、示范、培训、指导以及咨询服务等方式进行推广应用"⟩
theorem rule_5659c0141131_21 (e : Evidence) :
    (review check_5659c0141131_21 e = .matched ↔
      e.scope check_5659c0141131_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_5659c0141131_21.conduct = .yes ∧ e.qualification check_5659c0141131_21.aspect check_5659c0141131_21.conduct = .yes) ∧
    (review check_5659c0141131_21 e = .wrongQualification ↔
      e.scope check_5659c0141131_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_5659c0141131_21.conduct = .yes ∧ e.qualification check_5659c0141131_21.aspect check_5659c0141131_21.conduct = .no) :=
  outcomes check_5659c0141131_21 e
example : tests check_5659c0141131_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第十一条（节选）　依法收回的承包地应当用于调整承包土地或承包给新增人口，在此之前参照机动地管理。
义务限定核对·用途限定
-/
def check_a225ee1f527c_11 : Rule :=
  ⟨"依法收回的承包地应当", .purpose, "用于调整承包土地或承包给新增人口，在此之前参照机动地管理"⟩
theorem rule_a225ee1f527c_11 (e : Evidence) :
    (review check_a225ee1f527c_11 e = .matched ↔
      e.scope check_a225ee1f527c_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_a225ee1f527c_11.conduct = .yes ∧ e.qualification check_a225ee1f527c_11.aspect check_a225ee1f527c_11.conduct = .yes) ∧
    (review check_a225ee1f527c_11 e = .wrongQualification ↔
      e.scope check_a225ee1f527c_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_a225ee1f527c_11.conduct = .yes ∧ e.qualification check_a225ee1f527c_11.aspect check_a225ee1f527c_11.conduct = .no) :=
  outcomes check_a225ee1f527c_11 e
example : tests check_a225ee1f527c_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第十九条（节选）　财政直接补助或者他人捐赠形成的财产应当按照成员人数平均量化到每个成员。
义务限定核对·依据或标准
-/
def check_9b3e29d2d188_19 : Rule :=
  ⟨"财政直接补助或者他人捐赠形成的财产应当", .basis, "按照成员人数平均量化到每个成员"⟩
theorem rule_9b3e29d2d188_19 (e : Evidence) :
    (review check_9b3e29d2d188_19 e = .matched ↔
      e.scope check_9b3e29d2d188_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_9b3e29d2d188_19.conduct = .yes ∧ e.qualification check_9b3e29d2d188_19.aspect check_9b3e29d2d188_19.conduct = .yes) ∧
    (review check_9b3e29d2d188_19 e = .wrongQualification ↔
      e.scope check_9b3e29d2d188_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_9b3e29d2d188_19.conduct = .yes ∧ e.qualification check_9b3e29d2d188_19.aspect check_9b3e29d2d188_19.conduct = .no) :=
  outcomes check_9b3e29d2d188_19 e
example : tests check_9b3e29d2d188_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第三十九条（节选）　博物馆应当根据不同参观群体编写科学、准确、生动的讲解词，提供优质的讲解服务，定期组织博物馆馆长、相关领域专家学者、科研人员或者策展团队开展公益讲解活动。
义务限定核对·依据或标准
-/
def check_c585ace03d55_39 : Rule :=
  ⟨"博物馆应当", .basis, "根据不同参观群体编写科学、准确、生动的讲解词，提供优质的讲解服务，定期组织博物馆馆长、相关领域专家学者、科研人员或者策展团队开展公益讲解活动"⟩
theorem rule_c585ace03d55_39 (e : Evidence) :
    (review check_c585ace03d55_39 e = .matched ↔
      e.scope check_c585ace03d55_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_c585ace03d55_39.conduct = .yes ∧ e.qualification check_c585ace03d55_39.aspect check_c585ace03d55_39.conduct = .yes) ∧
    (review check_c585ace03d55_39 e = .wrongQualification ↔
      e.scope check_c585ace03d55_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_c585ace03d55_39.conduct = .yes ∧ e.qualification check_c585ace03d55_39.aspect check_c585ace03d55_39.conduct = .no) :=
  outcomes check_c585ace03d55_39 e
example : tests check_c585ace03d55_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第八条（节选）　用电计量装置应当由供电企业安装或者验收。
义务限定核对·实施方
-/
def check_43d2f3050348_8 : Rule :=
  ⟨"用电计量装置应当", .executor, "由供电企业安装或者验收"⟩
theorem rule_43d2f3050348_8 (e : Evidence) :
    (review check_43d2f3050348_8 e = .matched ↔
      e.scope check_43d2f3050348_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_43d2f3050348_8.conduct = .yes ∧ e.qualification check_43d2f3050348_8.aspect check_43d2f3050348_8.conduct = .yes) ∧
    (review check_43d2f3050348_8 e = .wrongQualification ↔
      e.scope check_43d2f3050348_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_43d2f3050348_8.conduct = .yes ∧ e.qualification check_43d2f3050348_8.aspect check_43d2f3050348_8.conduct = .no) :=
  outcomes check_43d2f3050348_8 e
example : tests check_43d2f3050348_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第九条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划，服从规划管理。
义务限定核对·依据或标准
-/
def check_65f2c8c814b3_9 : Rule :=
  ⟨"任何单位和个人都应当", .basis, "遵守经依法批准并公布的城乡规划，服从规划管理"⟩
theorem rule_65f2c8c814b3_9 (e : Evidence) :
    (review check_65f2c8c814b3_9 e = .matched ↔
      e.scope check_65f2c8c814b3_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_65f2c8c814b3_9.conduct = .yes ∧ e.qualification check_65f2c8c814b3_9.aspect check_65f2c8c814b3_9.conduct = .yes) ∧
    (review check_65f2c8c814b3_9 e = .wrongQualification ↔
      e.scope check_65f2c8c814b3_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_65f2c8c814b3_9.conduct = .yes ∧ e.qualification check_65f2c8c814b3_9.aspect check_65f2c8c814b3_9.conduct = .no) :=
  outcomes check_65f2c8c814b3_9 e
example : tests check_65f2c8c814b3_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第十九条（节选）　法学会、律师协会等应当根据章程的规定，结合本地区实际，为多元化解纠纷提供法律帮助和支持。
义务限定核对·依据或标准
-/
def check_7e9aa5386f95_19 : Rule :=
  ⟨"法学会、律师协会等应当", .basis, "根据章程的规定，结合本地区实际，为多元化解纠纷提供法律帮助和支持"⟩
theorem rule_7e9aa5386f95_19 (e : Evidence) :
    (review check_7e9aa5386f95_19 e = .matched ↔
      e.scope check_7e9aa5386f95_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_7e9aa5386f95_19.conduct = .yes ∧ e.qualification check_7e9aa5386f95_19.aspect check_7e9aa5386f95_19.conduct = .yes) ∧
    (review check_7e9aa5386f95_19 e = .wrongQualification ↔
      e.scope check_7e9aa5386f95_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_7e9aa5386f95_19.conduct = .yes ∧ e.qualification check_7e9aa5386f95_19.aspect check_7e9aa5386f95_19.conduct = .no) :=
  outcomes check_7e9aa5386f95_19 e
example : tests check_7e9aa5386f95_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第六十四条（节选）　撤职案应当以书面形式提出，写明撤职的对象和理由，并提供有关材料。
义务限定核对·行为方式
-/
def check_8c311be551e7_64 : Rule :=
  ⟨"撤职案应当", .means, "以书面形式提出，写明撤职的对象和理由，并提供有关材料"⟩
theorem rule_8c311be551e7_64 (e : Evidence) :
    (review check_8c311be551e7_64 e = .matched ↔
      e.scope check_8c311be551e7_64.context = .yes ∧ e.linked = .yes ∧
      e.action check_8c311be551e7_64.conduct = .yes ∧ e.qualification check_8c311be551e7_64.aspect check_8c311be551e7_64.conduct = .yes) ∧
    (review check_8c311be551e7_64 e = .wrongQualification ↔
      e.scope check_8c311be551e7_64.context = .yes ∧ e.linked = .yes ∧
      e.action check_8c311be551e7_64.conduct = .yes ∧ e.qualification check_8c311be551e7_64.aspect check_8c311be551e7_64.conduct = .no) :=
  outcomes check_8c311be551e7_64 e
example : tests check_8c311be551e7_64 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第十三条（节选）　民族自治地方因执行上级人民政府减免税政策造成的财政减收，上级财政应当在测算转移支付时作为因素给予照顾。
义务限定核对·时间地点或场合
-/
def check_a412bed22c86_13 : Rule :=
  ⟨"民族自治地方因执行上级人民政府减免税政策造成的财政减收，上级财政应当", .occasion, "在测算转移支付时作为因素给予照顾"⟩
theorem rule_a412bed22c86_13 (e : Evidence) :
    (review check_a412bed22c86_13 e = .matched ↔
      e.scope check_a412bed22c86_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_a412bed22c86_13.conduct = .yes ∧ e.qualification check_a412bed22c86_13.aspect check_a412bed22c86_13.conduct = .yes) ∧
    (review check_a412bed22c86_13 e = .wrongQualification ↔
      e.scope check_a412bed22c86_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_a412bed22c86_13.conduct = .yes ∧ e.qualification check_a412bed22c86_13.aspect check_a412bed22c86_13.conduct = .no) :=
  outcomes check_a412bed22c86_13 e
example : tests check_a412bed22c86_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第六十三条（节选）　在没有划设人行道的道路上，行人应当在距离道路边缘线内侧1米的范围内行走。
义务限定核对·时间地点或场合
-/
def check_cf489207f45e_63 : Rule :=
  ⟨"在没有划设人行道的道路上，行人应当", .occasion, "在距离道路边缘线内侧1米的范围内行走"⟩
theorem rule_cf489207f45e_63 (e : Evidence) :
    (review check_cf489207f45e_63 e = .matched ↔
      e.scope check_cf489207f45e_63.context = .yes ∧ e.linked = .yes ∧
      e.action check_cf489207f45e_63.conduct = .yes ∧ e.qualification check_cf489207f45e_63.aspect check_cf489207f45e_63.conduct = .yes) ∧
    (review check_cf489207f45e_63 e = .wrongQualification ↔
      e.scope check_cf489207f45e_63.context = .yes ∧ e.linked = .yes ∧
      e.action check_cf489207f45e_63.conduct = .yes ∧ e.qualification check_cf489207f45e_63.aspect check_cf489207f45e_63.conduct = .no) :=
  outcomes check_cf489207f45e_63 e
example : tests check_cf489207f45e_63 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第二十九条（节选）　工程监理单位、造价单位、质量检测机构、施工图审查机构等应当依法履行职责，按照有关标准规范、设计文件要求完成承揽或者受委托事务，并对提供的信息、数据、结论以及出具的证明、报告或者其他文件的合法性、真实性、准确性负责。
义务限定核对·依据或标准
-/
def check_251b2e9bf458_29 : Rule :=
  ⟨"工程监理单位、造价单位、质量检测机构、施工图审查机构等应当", .basis, "依法履行职责，按照有关标准规范、设计文件要求完成承揽或者受委托事务，并对提供的信息、数据、结论以及出具的证明、报告或者其他文件的合法性、真实性、准确性负责"⟩
theorem rule_251b2e9bf458_29 (e : Evidence) :
    (review check_251b2e9bf458_29 e = .matched ↔
      e.scope check_251b2e9bf458_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_251b2e9bf458_29.conduct = .yes ∧ e.qualification check_251b2e9bf458_29.aspect check_251b2e9bf458_29.conduct = .yes) ∧
    (review check_251b2e9bf458_29 e = .wrongQualification ↔
      e.scope check_251b2e9bf458_29.context = .yes ∧ e.linked = .yes ∧
      e.action check_251b2e9bf458_29.conduct = .yes ∧ e.qualification check_251b2e9bf458_29.aspect check_251b2e9bf458_29.conduct = .no) :=
  outcomes check_251b2e9bf458_29 e
example : tests check_251b2e9bf458_29 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第六十三条（节选）　旅游团队的领队应当事先向旅游者介绍旅游目的地国家相关的法律规定、风俗习惯、宗教信仰等事宜。
义务限定核对·时机与频次
-/
def check_919056f00d1e_63 : Rule :=
  ⟨"旅游团队的领队应当", .timing, "事先向旅游者介绍旅游目的地国家相关的法律规定、风俗习惯、宗教信仰等事宜"⟩
theorem rule_919056f00d1e_63 (e : Evidence) :
    (review check_919056f00d1e_63 e = .matched ↔
      e.scope check_919056f00d1e_63.context = .yes ∧ e.linked = .yes ∧
      e.action check_919056f00d1e_63.conduct = .yes ∧ e.qualification check_919056f00d1e_63.aspect check_919056f00d1e_63.conduct = .yes) ∧
    (review check_919056f00d1e_63 e = .wrongQualification ↔
      e.scope check_919056f00d1e_63.context = .yes ∧ e.linked = .yes ∧
      e.action check_919056f00d1e_63.conduct = .yes ∧ e.qualification check_919056f00d1e_63.aspect check_919056f00d1e_63.conduct = .no) :=
  outcomes check_919056f00d1e_63 e
example : tests check_919056f00d1e_63 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第二十七条（节选）　森林发生病虫鼠害时，其林权所有者除向当地林业和草原主管部门报告外，必须立即进行除治。
义务限定核对·时机与频次
-/
def check_686679d1da66_27 : Rule :=
  ⟨"森林发生病虫鼠害时，其林权所有者除向当地林业和草原主管部门报告外，必须", .timing, "立即进行除治"⟩
theorem rule_686679d1da66_27 (e : Evidence) :
    (review check_686679d1da66_27 e = .matched ↔
      e.scope check_686679d1da66_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_686679d1da66_27.conduct = .yes ∧ e.qualification check_686679d1da66_27.aspect check_686679d1da66_27.conduct = .yes) ∧
    (review check_686679d1da66_27 e = .wrongQualification ↔
      e.scope check_686679d1da66_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_686679d1da66_27.conduct = .yes ∧ e.qualification check_686679d1da66_27.aspect check_686679d1da66_27.conduct = .no) :=
  outcomes check_686679d1da66_27 e
example : tests check_686679d1da66_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第十二条（节选）　水网建设规划应当坚持山水林田湖草沙一体化保护和系统治理，充分考虑河湖基本生态流量，因地制宜开展水生态保护和修复，完善河湖生态系统保护治理体系。
义务限定核对·原则要求
-/
def check_c24229e3dc52_12 : Rule :=
  ⟨"水网建设规划应当", .principle, "坚持山水林田湖草沙一体化保护和系统治理，充分考虑河湖基本生态流量，因地制宜开展水生态保护和修复，完善河湖生态系统保护治理体系"⟩
theorem rule_c24229e3dc52_12 (e : Evidence) :
    (review check_c24229e3dc52_12 e = .matched ↔
      e.scope check_c24229e3dc52_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_c24229e3dc52_12.conduct = .yes ∧ e.qualification check_c24229e3dc52_12.aspect check_c24229e3dc52_12.conduct = .yes) ∧
    (review check_c24229e3dc52_12 e = .wrongQualification ↔
      e.scope check_c24229e3dc52_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_c24229e3dc52_12.conduct = .yes ∧ e.qualification check_c24229e3dc52_12.aspect check_c24229e3dc52_12.conduct = .no) :=
  outcomes check_c24229e3dc52_12 e
example : tests check_c24229e3dc52_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第三条（节选）　实施河湖长制应当坚持生态优先、绿色发展，分级负责、部门联动，问题导向、因地制宜，强化监督、依法追责的原则，构建责任明确、协调有序、监管严格、保护有力的河湖管理保护体系。
义务限定核对·原则要求
-/
def check_9a0e18412545_3 : Rule :=
  ⟨"实施河湖长制应当", .principle, "坚持生态优先、绿色发展，分级负责、部门联动，问题导向、因地制宜，强化监督、依法追责的原则，构建责任明确、协调有序、监管严格、保护有力的河湖管理保护体系"⟩
theorem rule_9a0e18412545_3 (e : Evidence) :
    (review check_9a0e18412545_3 e = .matched ↔
      e.scope check_9a0e18412545_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a0e18412545_3.conduct = .yes ∧ e.qualification check_9a0e18412545_3.aspect check_9a0e18412545_3.conduct = .yes) ∧
    (review check_9a0e18412545_3 e = .wrongQualification ↔
      e.scope check_9a0e18412545_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a0e18412545_3.conduct = .yes ∧ e.qualification check_9a0e18412545_3.aspect check_9a0e18412545_3.conduct = .no) :=
  outcomes check_9a0e18412545_3 e
example : tests check_9a0e18412545_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第四十条（节选）　畜禽屠宰厂应当按照国家统计调查制度的要求，向县级以上人民政府畜禽屠宰主管部门报送畜禽屠宰、畜禽产品销售等相关信息。
义务限定核对·依据或标准
-/
def check_4345d502c9a6_40 : Rule :=
  ⟨"畜禽屠宰厂应当", .basis, "按照国家统计调查制度的要求，向县级以上人民政府畜禽屠宰主管部门报送畜禽屠宰、畜禽产品销售等相关信息"⟩
theorem rule_4345d502c9a6_40 (e : Evidence) :
    (review check_4345d502c9a6_40 e = .matched ↔
      e.scope check_4345d502c9a6_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_4345d502c9a6_40.conduct = .yes ∧ e.qualification check_4345d502c9a6_40.aspect check_4345d502c9a6_40.conduct = .yes) ∧
    (review check_4345d502c9a6_40 e = .wrongQualification ↔
      e.scope check_4345d502c9a6_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_4345d502c9a6_40.conduct = .yes ∧ e.qualification check_4345d502c9a6_40.aspect check_4345d502c9a6_40.conduct = .no) :=
  outcomes check_4345d502c9a6_40 e
example : tests check_4345d502c9a6_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第十三条（节选）　评审机构和评审专家应当坚持客观、公正和科学的原则评审矿产资源储量，真实、完整地反映矿产资源储量的情况。
义务限定核对·原则要求
-/
def check_958672ca2485_13 : Rule :=
  ⟨"评审机构和评审专家应当", .principle, "坚持客观、公正和科学的原则评审矿产资源储量，真实、完整地反映矿产资源储量的情况"⟩
theorem rule_958672ca2485_13 (e : Evidence) :
    (review check_958672ca2485_13 e = .matched ↔
      e.scope check_958672ca2485_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_958672ca2485_13.conduct = .yes ∧ e.qualification check_958672ca2485_13.aspect check_958672ca2485_13.conduct = .yes) ∧
    (review check_958672ca2485_13 e = .wrongQualification ↔
      e.scope check_958672ca2485_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_958672ca2485_13.conduct = .yes ∧ e.qualification check_958672ca2485_13.aspect check_958672ca2485_13.conduct = .no) :=
  outcomes check_958672ca2485_13 e
example : tests check_958672ca2485_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第九条（节选）　探矿权和采矿权必须依法有偿取得。
义务限定核对·依据或标准
-/
def check_14d6367da2ce_9 : Rule :=
  ⟨"探矿权和采矿权必须", .basis, "依法有偿取得"⟩
theorem rule_14d6367da2ce_9 (e : Evidence) :
    (review check_14d6367da2ce_9 e = .matched ↔
      e.scope check_14d6367da2ce_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_14d6367da2ce_9.conduct = .yes ∧ e.qualification check_14d6367da2ce_9.aspect check_14d6367da2ce_9.conduct = .yes) ∧
    (review check_14d6367da2ce_9 e = .wrongQualification ↔
      e.scope check_14d6367da2ce_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_14d6367da2ce_9.conduct = .yes ∧ e.qualification check_14d6367da2ce_9.aspect check_14d6367da2ce_9.conduct = .no) :=
  outcomes check_14d6367da2ce_9 e
example : tests check_14d6367da2ce_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第十五条（节选）　统计机构、统计人员组织实施统计调查,应当就统计调查对象的法定填报义务、统计调查表的指标涵义和有关填报要求等,向统计调查对象作出说明。
义务限定核对·所涉对象
-/
def check_b0296096f321_15 : Rule :=
  ⟨"统计机构、统计人员组织实施统计调查,应当", .target, "就统计调查对象的法定填报义务、统计调查表的指标涵义和有关填报要求等,向统计调查对象作出说明"⟩
theorem rule_b0296096f321_15 (e : Evidence) :
    (review check_b0296096f321_15 e = .matched ↔
      e.scope check_b0296096f321_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_b0296096f321_15.conduct = .yes ∧ e.qualification check_b0296096f321_15.aspect check_b0296096f321_15.conduct = .yes) ∧
    (review check_b0296096f321_15 e = .wrongQualification ↔
      e.scope check_b0296096f321_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_b0296096f321_15.conduct = .yes ∧ e.qualification check_b0296096f321_15.aspect check_b0296096f321_15.conduct = .no) :=
  outcomes check_b0296096f321_15 e
example : tests check_b0296096f321_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第三十七条（节选）　对公益性养老机构建设免征有关行政事业性收费，对经营性养老机构建设减半征收有关行政事业性收费，对养老机构提供养老服务应当按照标准下限征收行政事业性收费。
义务限定核对·依据或标准
-/
def check_d20e77ef9e0b_37 : Rule :=
  ⟨"对公益性养老机构建设免征有关行政事业性收费，对经营性养老机构建设减半征收有关行政事业性收费，对养老机构提供养老服务应当", .basis, "按照标准下限征收行政事业性收费"⟩
theorem rule_d20e77ef9e0b_37 (e : Evidence) :
    (review check_d20e77ef9e0b_37 e = .matched ↔
      e.scope check_d20e77ef9e0b_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_d20e77ef9e0b_37.conduct = .yes ∧ e.qualification check_d20e77ef9e0b_37.aspect check_d20e77ef9e0b_37.conduct = .yes) ∧
    (review check_d20e77ef9e0b_37 e = .wrongQualification ↔
      e.scope check_d20e77ef9e0b_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_d20e77ef9e0b_37.conduct = .yes ∧ e.qualification check_d20e77ef9e0b_37.aspect check_d20e77ef9e0b_37.conduct = .no) :=
  outcomes check_d20e77ef9e0b_37 e
example : tests check_d20e77ef9e0b_37 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第十六条（节选）　行政机关作出具体行政行为时，没有制作或者送达法律文书，公民、法人或者其他组织对行政机关作出的具体行政行为不服提出行政复议申请的，只要能证明具体行政行为存在，行政复议机关应当依法受理。
义务限定核对·依据或标准
-/
def check_f7e7571aa064_16 : Rule :=
  ⟨"行政机关作出具体行政行为时，没有制作或者送达法律文书，公民、法人或者其他组织对行政机关作出的具体行政行为不服提出行政复议申请的，只要能证明具体行政行为存在，行政复议机关应当", .basis, "依法受理"⟩
theorem rule_f7e7571aa064_16 (e : Evidence) :
    (review check_f7e7571aa064_16 e = .matched ↔
      e.scope check_f7e7571aa064_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_f7e7571aa064_16.conduct = .yes ∧ e.qualification check_f7e7571aa064_16.aspect check_f7e7571aa064_16.conduct = .yes) ∧
    (review check_f7e7571aa064_16 e = .wrongQualification ↔
      e.scope check_f7e7571aa064_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_f7e7571aa064_16.conduct = .yes ∧ e.qualification check_f7e7571aa064_16.aspect check_f7e7571aa064_16.conduct = .no) :=
  outcomes check_f7e7571aa064_16 e
example : tests check_f7e7571aa064_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第三条（节选）　西部地区生态环境的保护与建设，必须坚持以保护为前提，统一规划、建管并举、多元投入、积极恢复与治理的原则。
义务限定核对·原则要求
-/
def check_2aea0b61f66b_3 : Rule :=
  ⟨"西部地区生态环境的保护与建设，必须", .principle, "坚持以保护为前提，统一规划、建管并举、多元投入、积极恢复与治理的原则"⟩
theorem rule_2aea0b61f66b_3 (e : Evidence) :
    (review check_2aea0b61f66b_3 e = .matched ↔
      e.scope check_2aea0b61f66b_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_2aea0b61f66b_3.conduct = .yes ∧ e.qualification check_2aea0b61f66b_3.aspect check_2aea0b61f66b_3.conduct = .yes) ∧
    (review check_2aea0b61f66b_3 e = .wrongQualification ↔
      e.scope check_2aea0b61f66b_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_2aea0b61f66b_3.conduct = .yes ∧ e.qualification check_2aea0b61f66b_3.aspect check_2aea0b61f66b_3.conduct = .no) :=
  outcomes check_2aea0b61f66b_3 e
example : tests check_2aea0b61f66b_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第十八条（节选）　旅游客车应当按照批准的线路或者区域行驶和停靠，不准擅自设点停靠，干扰道路运输秩序。
义务限定核对·依据或标准
-/
def check_116a26f32e0c_18 : Rule :=
  ⟨"旅游客车应当", .basis, "按照批准的线路或者区域行驶和停靠，不准擅自设点停靠，干扰道路运输秩序"⟩
theorem rule_116a26f32e0c_18 (e : Evidence) :
    (review check_116a26f32e0c_18 e = .matched ↔
      e.scope check_116a26f32e0c_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_116a26f32e0c_18.conduct = .yes ∧ e.qualification check_116a26f32e0c_18.aspect check_116a26f32e0c_18.conduct = .yes) ∧
    (review check_116a26f32e0c_18 e = .wrongQualification ↔
      e.scope check_116a26f32e0c_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_116a26f32e0c_18.conduct = .yes ∧ e.qualification check_116a26f32e0c_18.aspect check_116a26f32e0c_18.conduct = .no) :=
  outcomes check_116a26f32e0c_18 e
example : tests check_116a26f32e0c_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第十七条（节选）　高速公路建筑控制区应当按照保障高速公路运行安全和节约用地的原则划定。
义务限定核对·依据或标准
-/
def check_b7611b55c640_17 : Rule :=
  ⟨"高速公路建筑控制区应当", .basis, "按照保障高速公路运行安全和节约用地的原则划定"⟩
theorem rule_b7611b55c640_17 (e : Evidence) :
    (review check_b7611b55c640_17 e = .matched ↔
      e.scope check_b7611b55c640_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_b7611b55c640_17.conduct = .yes ∧ e.qualification check_b7611b55c640_17.aspect check_b7611b55c640_17.conduct = .yes) ∧
    (review check_b7611b55c640_17 e = .wrongQualification ↔
      e.scope check_b7611b55c640_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_b7611b55c640_17.conduct = .yes ∧ e.qualification check_b7611b55c640_17.aspect check_b7611b55c640_17.conduct = .no) :=
  outcomes check_b7611b55c640_17 e
example : tests check_b7611b55c640_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
