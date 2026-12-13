import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第十一条（节选）　公共停车场应当在出入方便的位置设置残疾人车辆停车专用泊位和明显标志，配备必要的无障碍设施。
义务限定核对·时间地点或场合
-/
def check_26dac7a75827_11 : Rule :=
  ⟨"公共停车场应当", .occasion, "在出入方便的位置设置残疾人车辆停车专用泊位和明显标志，配备必要的无障碍设施"⟩
theorem rule_26dac7a75827_11 (e : Evidence) :
    (review check_26dac7a75827_11 e = .matched ↔
      e.scope check_26dac7a75827_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_26dac7a75827_11.conduct = .yes ∧ e.qualification check_26dac7a75827_11.aspect check_26dac7a75827_11.conduct = .yes) ∧
    (review check_26dac7a75827_11 e = .wrongQualification ↔
      e.scope check_26dac7a75827_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_26dac7a75827_11.conduct = .yes ∧ e.qualification check_26dac7a75827_11.aspect check_26dac7a75827_11.conduct = .no) :=
  outcomes check_26dac7a75827_11 e
example : tests check_26dac7a75827_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第三条（节选）　相关建设单位或者使用者应当依法申请命名。
义务限定核对·依据或标准
-/
def check_f0863ea7d5ca_3 : Rule :=
  ⟨"相关建设单位或者使用者应当", .basis, "依法申请命名"⟩
theorem rule_f0863ea7d5ca_3 (e : Evidence) :
    (review check_f0863ea7d5ca_3 e = .matched ↔
      e.scope check_f0863ea7d5ca_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_f0863ea7d5ca_3.conduct = .yes ∧ e.qualification check_f0863ea7d5ca_3.aspect check_f0863ea7d5ca_3.conduct = .yes) ∧
    (review check_f0863ea7d5ca_3 e = .wrongQualification ↔
      e.scope check_f0863ea7d5ca_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_f0863ea7d5ca_3.conduct = .yes ∧ e.qualification check_f0863ea7d5ca_3.aspect check_f0863ea7d5ca_3.conduct = .no) :=
  outcomes check_f0863ea7d5ca_3 e
example : tests check_f0863ea7d5ca_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第三十二条（节选）　档案馆应当利用馆藏档案资源，举办陈列、展览等活动，建立爱国主义教育基地。
义务限定核对·行为方式
-/
def check_3cae32e0732e_32 : Rule :=
  ⟨"档案馆应当", .means, "利用馆藏档案资源，举办陈列、展览等活动，建立爱国主义教育基地"⟩
theorem rule_3cae32e0732e_32 (e : Evidence) :
    (review check_3cae32e0732e_32 e = .matched ↔
      e.scope check_3cae32e0732e_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_3cae32e0732e_32.conduct = .yes ∧ e.qualification check_3cae32e0732e_32.aspect check_3cae32e0732e_32.conduct = .yes) ∧
    (review check_3cae32e0732e_32 e = .wrongQualification ↔
      e.scope check_3cae32e0732e_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_3cae32e0732e_32.conduct = .yes ∧ e.qualification check_3cae32e0732e_32.aspect check_3cae32e0732e_32.conduct = .no) :=
  outcomes check_3cae32e0732e_32 e
example : tests check_3cae32e0732e_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第十七条（节选）　公墓、公益性墓地应当按照节约土地、保护山林、美化环境的原则建设，实现规范化、园林化。
义务限定核对·依据或标准
-/
def check_75aea8d96bfc_17 : Rule :=
  ⟨"公墓、公益性墓地应当", .basis, "按照节约土地、保护山林、美化环境的原则建设，实现规范化、园林化"⟩
theorem rule_75aea8d96bfc_17 (e : Evidence) :
    (review check_75aea8d96bfc_17 e = .matched ↔
      e.scope check_75aea8d96bfc_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_75aea8d96bfc_17.conduct = .yes ∧ e.qualification check_75aea8d96bfc_17.aspect check_75aea8d96bfc_17.conduct = .yes) ∧
    (review check_75aea8d96bfc_17 e = .wrongQualification ↔
      e.scope check_75aea8d96bfc_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_75aea8d96bfc_17.conduct = .yes ∧ e.qualification check_75aea8d96bfc_17.aspect check_75aea8d96bfc_17.conduct = .no) :=
  outcomes check_75aea8d96bfc_17 e
example : tests check_75aea8d96bfc_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第四十三条（节选）　燃气计量表和加气机等计量器具在安装前应当由燃气经营者向计量检定机构申请首次强制检定。
义务限定核对·实施方
-/
def check_96e9ff15fea7_43 : Rule :=
  ⟨"燃气计量表和加气机等计量器具在安装前应当", .executor, "由燃气经营者向计量检定机构申请首次强制检定"⟩
theorem rule_96e9ff15fea7_43 (e : Evidence) :
    (review check_96e9ff15fea7_43 e = .matched ↔
      e.scope check_96e9ff15fea7_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_96e9ff15fea7_43.conduct = .yes ∧ e.qualification check_96e9ff15fea7_43.aspect check_96e9ff15fea7_43.conduct = .yes) ∧
    (review check_96e9ff15fea7_43 e = .wrongQualification ↔
      e.scope check_96e9ff15fea7_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_96e9ff15fea7_43.conduct = .yes ∧ e.qualification check_96e9ff15fea7_43.aspect check_96e9ff15fea7_43.conduct = .no) :=
  outcomes check_96e9ff15fea7_43 e
example : tests check_96e9ff15fea7_43 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第十条（节选）　新区管委会应当按照城乡规划，结合服务当地产业和居民、带动新区城市发展要求，推进城市规划和建设。
义务限定核对·依据或标准
-/
def check_434b2668630b_10 : Rule :=
  ⟨"新区管委会应当", .basis, "按照城乡规划，结合服务当地产业和居民、带动新区城市发展要求，推进城市规划和建设"⟩
theorem rule_434b2668630b_10 (e : Evidence) :
    (review check_434b2668630b_10 e = .matched ↔
      e.scope check_434b2668630b_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_434b2668630b_10.conduct = .yes ∧ e.qualification check_434b2668630b_10.aspect check_434b2668630b_10.conduct = .yes) ∧
    (review check_434b2668630b_10 e = .wrongQualification ↔
      e.scope check_434b2668630b_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_434b2668630b_10.conduct = .yes ∧ e.qualification check_434b2668630b_10.aspect check_434b2668630b_10.conduct = .no) :=
  outcomes check_434b2668630b_10 e
example : tests check_434b2668630b_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第十五条（节选）　新区管委会应当按照产业政策导向，执行国家、省有关产业政策确定项目的产业准入标准。
义务限定核对·依据或标准
-/
def check_434b2668630b_15 : Rule :=
  ⟨"新区管委会应当", .basis, "按照产业政策导向，执行国家、省有关产业政策确定项目的产业准入标准"⟩
theorem rule_434b2668630b_15 (e : Evidence) :
    (review check_434b2668630b_15 e = .matched ↔
      e.scope check_434b2668630b_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_434b2668630b_15.conduct = .yes ∧ e.qualification check_434b2668630b_15.aspect check_434b2668630b_15.conduct = .yes) ∧
    (review check_434b2668630b_15 e = .wrongQualification ↔
      e.scope check_434b2668630b_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_434b2668630b_15.conduct = .yes ∧ e.qualification check_434b2668630b_15.aspect check_434b2668630b_15.conduct = .no) :=
  outcomes check_434b2668630b_15 e
example : tests check_434b2668630b_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二十六条（节选）　新区管委会应当通过资金投入和政策引导，完善城市生活服务功能，提供优质的教育、卫生、文化、体育等公共服务。
义务限定核对·行为方式
-/
def check_434b2668630b_26 : Rule :=
  ⟨"新区管委会应当", .means, "通过资金投入和政策引导，完善城市生活服务功能，提供优质的教育、卫生、文化、体育等公共服务"⟩
theorem rule_434b2668630b_26 (e : Evidence) :
    (review check_434b2668630b_26 e = .matched ↔
      e.scope check_434b2668630b_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_434b2668630b_26.conduct = .yes ∧ e.qualification check_434b2668630b_26.aspect check_434b2668630b_26.conduct = .yes) ∧
    (review check_434b2668630b_26 e = .wrongQualification ↔
      e.scope check_434b2668630b_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_434b2668630b_26.conduct = .yes ∧ e.qualification check_434b2668630b_26.aspect check_434b2668630b_26.conduct = .no) :=
  outcomes check_434b2668630b_26 e
example : tests check_434b2668630b_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
