import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第二十一条（节选）　大会秘书处应当将主席团通过的议案处理意见印发代表。
义务限定核对·处置对象
-/
def check_50fde4d989b9_21 : Rule :=
  ⟨"大会秘书处应当", .subjectMatter, "将主席团通过的议案处理意见印发代表"⟩
theorem rule_50fde4d989b9_21 (e : Evidence) :
    (review check_50fde4d989b9_21 e = .matched ↔
      e.scope check_50fde4d989b9_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_50fde4d989b9_21.conduct = .yes ∧ e.qualification check_50fde4d989b9_21.aspect check_50fde4d989b9_21.conduct = .yes) ∧
    (review check_50fde4d989b9_21 e = .wrongQualification ↔
      e.scope check_50fde4d989b9_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_50fde4d989b9_21.conduct = .yes ∧ e.qualification check_50fde4d989b9_21.aspect check_50fde4d989b9_21.conduct = .no) :=
  outcomes check_50fde4d989b9_21 e
example : tests check_50fde4d989b9_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第四条（节选）　公证机构办理公证必须由公证员进行。
义务限定核对·实施方
-/
def check_a9b8c7ab3dbf_4 : Rule :=
  ⟨"公证机构办理公证必须", .executor, "由公证员进行"⟩
theorem rule_a9b8c7ab3dbf_4 (e : Evidence) :
    (review check_a9b8c7ab3dbf_4 e = .matched ↔
      e.scope check_a9b8c7ab3dbf_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_a9b8c7ab3dbf_4.conduct = .yes ∧ e.qualification check_a9b8c7ab3dbf_4.aspect check_a9b8c7ab3dbf_4.conduct = .yes) ∧
    (review check_a9b8c7ab3dbf_4 e = .wrongQualification ↔
      e.scope check_a9b8c7ab3dbf_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_a9b8c7ab3dbf_4.conduct = .yes ∧ e.qualification check_a9b8c7ab3dbf_4.aspect check_a9b8c7ab3dbf_4.conduct = .no) :=
  outcomes check_a9b8c7ab3dbf_4 e
example : tests check_a9b8c7ab3dbf_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第三十九条（节选）　车辆超限检测应当采取固定检测为主。
义务限定核对·行为方式
-/
def check_fe13ece2359a_39 : Rule :=
  ⟨"车辆超限检测应当", .means, "采取固定检测为主"⟩
theorem rule_fe13ece2359a_39 (e : Evidence) :
    (review check_fe13ece2359a_39 e = .matched ↔
      e.scope check_fe13ece2359a_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_fe13ece2359a_39.conduct = .yes ∧ e.qualification check_fe13ece2359a_39.aspect check_fe13ece2359a_39.conduct = .yes) ∧
    (review check_fe13ece2359a_39 e = .wrongQualification ↔
      e.scope check_fe13ece2359a_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_fe13ece2359a_39.conduct = .yes ∧ e.qualification check_fe13ece2359a_39.aspect check_fe13ece2359a_39.conduct = .no) :=
  outcomes check_fe13ece2359a_39 e
example : tests check_fe13ece2359a_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第四条（节选）　推广农业技术应当坚持技术服务为主，并与科技信息服务、经营服务相结合的原则，因地制宜地进行产前、产中、产后服务。
义务限定核对·原则要求
-/
def check_84fb2e1917f4_4 : Rule :=
  ⟨"推广农业技术应当", .principle, "坚持技术服务为主，并与科技信息服务、经营服务相结合的原则，因地制宜地进行产前、产中、产后服务"⟩
theorem rule_84fb2e1917f4_4 (e : Evidence) :
    (review check_84fb2e1917f4_4 e = .matched ↔
      e.scope check_84fb2e1917f4_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_84fb2e1917f4_4.conduct = .yes ∧ e.qualification check_84fb2e1917f4_4.aspect check_84fb2e1917f4_4.conduct = .yes) ∧
    (review check_84fb2e1917f4_4 e = .wrongQualification ↔
      e.scope check_84fb2e1917f4_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_84fb2e1917f4_4.conduct = .yes ∧ e.qualification check_84fb2e1917f4_4.aspect check_84fb2e1917f4_4.conduct = .no) :=
  outcomes check_84fb2e1917f4_4 e
example : tests check_84fb2e1917f4_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第四十二条（节选）　在规划区内进行开矿采石、挖砂取土、掘坑填塘等改变地形地貌活动的，申请人办理相关许可时应当依法报城乡规划主管部门和其他有关部门同意。
义务限定核对·依据或标准
-/
def check_92bb440979f4_42 : Rule :=
  ⟨"在规划区内进行开矿采石、挖砂取土、掘坑填塘等改变地形地貌活动的，申请人办理相关许可时应当", .basis, "依法报城乡规划主管部门和其他有关部门同意"⟩
theorem rule_92bb440979f4_42 (e : Evidence) :
    (review check_92bb440979f4_42 e = .matched ↔
      e.scope check_92bb440979f4_42.context = .yes ∧ e.linked = .yes ∧
      e.action check_92bb440979f4_42.conduct = .yes ∧ e.qualification check_92bb440979f4_42.aspect check_92bb440979f4_42.conduct = .yes) ∧
    (review check_92bb440979f4_42 e = .wrongQualification ↔
      e.scope check_92bb440979f4_42.context = .yes ∧ e.linked = .yes ∧
      e.action check_92bb440979f4_42.conduct = .yes ∧ e.qualification check_92bb440979f4_42.aspect check_92bb440979f4_42.conduct = .no) :=
  outcomes check_92bb440979f4_42 e
example : tests check_92bb440979f4_42 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第四十三条（节选）　各级人民政府每年应当向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督。
义务限定核对·接收方
-/
def check_92bb440979f4_43 : Rule :=
  ⟨"各级人民政府每年应当", .recipient, "向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督"⟩
theorem rule_92bb440979f4_43 (e : Evidence) :
    (review check_92bb440979f4_43 e = .matched ↔
      e.scope check_92bb440979f4_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_92bb440979f4_43.conduct = .yes ∧ e.qualification check_92bb440979f4_43.aspect check_92bb440979f4_43.conduct = .yes) ∧
    (review check_92bb440979f4_43 e = .wrongQualification ↔
      e.scope check_92bb440979f4_43.context = .yes ∧ e.linked = .yes ∧
      e.action check_92bb440979f4_43.conduct = .yes ∧ e.qualification check_92bb440979f4_43.aspect check_92bb440979f4_43.conduct = .no) :=
  outcomes check_92bb440979f4_43 e
example : tests check_92bb440979f4_43 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第六十条（节选）　财政专项扶贫资金实行谁使用谁报账的原则，扶贫开发部门负责支出审核，财政部门负责复核审核，以乡级报账为主，财政、扶贫开发部门应当按照扶贫项目实施进度及时拨付财政专项扶贫资金。
义务限定核对·依据或标准
-/
def check_fbfe4831ebdb_60 : Rule :=
  ⟨"财政专项扶贫资金实行谁使用谁报账的原则，扶贫开发部门负责支出审核，财政部门负责复核审核，以乡级报账为主，财政、扶贫开发部门应当", .basis, "按照扶贫项目实施进度及时拨付财政专项扶贫资金"⟩
theorem rule_fbfe4831ebdb_60 (e : Evidence) :
    (review check_fbfe4831ebdb_60 e = .matched ↔
      e.scope check_fbfe4831ebdb_60.context = .yes ∧ e.linked = .yes ∧
      e.action check_fbfe4831ebdb_60.conduct = .yes ∧ e.qualification check_fbfe4831ebdb_60.aspect check_fbfe4831ebdb_60.conduct = .yes) ∧
    (review check_fbfe4831ebdb_60 e = .wrongQualification ↔
      e.scope check_fbfe4831ebdb_60.context = .yes ∧ e.linked = .yes ∧
      e.action check_fbfe4831ebdb_60.conduct = .yes ∧ e.qualification check_fbfe4831ebdb_60.aspect check_fbfe4831ebdb_60.conduct = .no) :=
  outcomes check_fbfe4831ebdb_60 e
example : tests check_fbfe4831ebdb_60 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第三条（节选）　数据流通交易应当坚持政府引导、市场主导，合法合规、优质供给，鼓励创新、释放价值，保障安全、包容审慎的原则。
义务限定核对·原则要求
-/
def check_10153274ecca_3 : Rule :=
  ⟨"数据流通交易应当", .principle, "坚持政府引导、市场主导，合法合规、优质供给，鼓励创新、释放价值，保障安全、包容审慎的原则"⟩
theorem rule_10153274ecca_3 (e : Evidence) :
    (review check_10153274ecca_3 e = .matched ↔
      e.scope check_10153274ecca_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_10153274ecca_3.conduct = .yes ∧ e.qualification check_10153274ecca_3.aspect check_10153274ecca_3.conduct = .yes) ∧
    (review check_10153274ecca_3 e = .wrongQualification ↔
      e.scope check_10153274ecca_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_10153274ecca_3.conduct = .yes ∧ e.qualification check_10153274ecca_3.aspect check_10153274ecca_3.conduct = .no) :=
  outcomes check_10153274ecca_3 e
example : tests check_10153274ecca_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第三十二条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作。
义务限定核对·依据或标准
-/
def check_89d8fa268aac_32 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当", .basis, "参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作"⟩
theorem rule_89d8fa268aac_32 (e : Evidence) :
    (review check_89d8fa268aac_32 e = .matched ↔
      e.scope check_89d8fa268aac_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_89d8fa268aac_32.conduct = .yes ∧ e.qualification check_89d8fa268aac_32.aspect check_89d8fa268aac_32.conduct = .yes) ∧
    (review check_89d8fa268aac_32 e = .wrongQualification ↔
      e.scope check_89d8fa268aac_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_89d8fa268aac_32.conduct = .yes ∧ e.qualification check_89d8fa268aac_32.aspect check_89d8fa268aac_32.conduct = .no) :=
  outcomes check_89d8fa268aac_32 e
example : tests check_89d8fa268aac_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第二十四条（节选）　保洁和垃圾、污水处理费应当专门用于乡村清洁工作，每年定期公布收支使用情况，接受群众监督。
义务限定核对·用途限定
-/
def check_11dd5901e280_24 : Rule :=
  ⟨"保洁和垃圾、污水处理费应当", .purpose, "专门用于乡村清洁工作，每年定期公布收支使用情况，接受群众监督"⟩
theorem rule_11dd5901e280_24 (e : Evidence) :
    (review check_11dd5901e280_24 e = .matched ↔
      e.scope check_11dd5901e280_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_11dd5901e280_24.conduct = .yes ∧ e.qualification check_11dd5901e280_24.aspect check_11dd5901e280_24.conduct = .yes) ∧
    (review check_11dd5901e280_24 e = .wrongQualification ↔
      e.scope check_11dd5901e280_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_11dd5901e280_24.conduct = .yes ∧ e.qualification check_11dd5901e280_24.aspect check_11dd5901e280_24.conduct = .no) :=
  outcomes check_11dd5901e280_24 e
example : tests check_11dd5901e280_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第十三条（节选）　基础测绘成果应当依法定期更新，更新周期根据不同地区国民经济和社会发展的需要确定。
义务限定核对·依据或标准
-/
def check_67148e06e594_13 : Rule :=
  ⟨"基础测绘成果应当", .basis, "依法定期更新，更新周期根据不同地区国民经济和社会发展的需要确定"⟩
theorem rule_67148e06e594_13 (e : Evidence) :
    (review check_67148e06e594_13 e = .matched ↔
      e.scope check_67148e06e594_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_67148e06e594_13.conduct = .yes ∧ e.qualification check_67148e06e594_13.aspect check_67148e06e594_13.conduct = .yes) ∧
    (review check_67148e06e594_13 e = .wrongQualification ↔
      e.scope check_67148e06e594_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_67148e06e594_13.conduct = .yes ∧ e.qualification check_67148e06e594_13.aspect check_67148e06e594_13.conduct = .no) :=
  outcomes check_67148e06e594_13 e
example : tests check_67148e06e594_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第三十七条（节选）　因开采矿产资源导致矿区生态破坏的，采矿权人应当依法履行生态修复义务。
义务限定核对·依据或标准
-/
def check_7d8b127ab40a_37 : Rule :=
  ⟨"因开采矿产资源导致矿区生态破坏的，采矿权人应当", .basis, "依法履行生态修复义务"⟩
theorem rule_7d8b127ab40a_37 (e : Evidence) :
    (review check_7d8b127ab40a_37 e = .matched ↔
      e.scope check_7d8b127ab40a_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_7d8b127ab40a_37.conduct = .yes ∧ e.qualification check_7d8b127ab40a_37.aspect check_7d8b127ab40a_37.conduct = .yes) ∧
    (review check_7d8b127ab40a_37 e = .wrongQualification ↔
      e.scope check_7d8b127ab40a_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_7d8b127ab40a_37.conduct = .yes ∧ e.qualification check_7d8b127ab40a_37.aspect check_7d8b127ab40a_37.conduct = .no) :=
  outcomes check_7d8b127ab40a_37 e
example : tests check_7d8b127ab40a_37 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第二十一条（节选）　科协的经费应当用于本条例和科协章程规定的业务活动和事业发展，提高经费使用效益，并接受有关部门的审计、检查和监督。
义务限定核对·用途限定
-/
def check_bd5939e331e1_21 : Rule :=
  ⟨"科协的经费应当", .purpose, "用于本条例和科协章程规定的业务活动和事业发展，提高经费使用效益，并接受有关部门的审计、检查和监督"⟩
theorem rule_bd5939e331e1_21 (e : Evidence) :
    (review check_bd5939e331e1_21 e = .matched ↔
      e.scope check_bd5939e331e1_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd5939e331e1_21.conduct = .yes ∧ e.qualification check_bd5939e331e1_21.aspect check_bd5939e331e1_21.conduct = .yes) ∧
    (review check_bd5939e331e1_21 e = .wrongQualification ↔
      e.scope check_bd5939e331e1_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd5939e331e1_21.conduct = .yes ∧ e.qualification check_bd5939e331e1_21.aspect check_bd5939e331e1_21.conduct = .no) :=
  outcomes check_bd5939e331e1_21 e
example : tests check_bd5939e331e1_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第二十二条（节选）　育林基金应当用于绿化。
义务限定核对·用途限定
-/
def check_e9f8a6ff89a5_22 : Rule :=
  ⟨"育林基金应当", .purpose, "用于绿化"⟩
theorem rule_e9f8a6ff89a5_22 (e : Evidence) :
    (review check_e9f8a6ff89a5_22 e = .matched ↔
      e.scope check_e9f8a6ff89a5_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_e9f8a6ff89a5_22.conduct = .yes ∧ e.qualification check_e9f8a6ff89a5_22.aspect check_e9f8a6ff89a5_22.conduct = .yes) ∧
    (review check_e9f8a6ff89a5_22 e = .wrongQualification ↔
      e.scope check_e9f8a6ff89a5_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_e9f8a6ff89a5_22.conduct = .yes ∧ e.qualification check_e9f8a6ff89a5_22.aspect check_e9f8a6ff89a5_22.conduct = .no) :=
  outcomes check_e9f8a6ff89a5_22 e
example : tests check_e9f8a6ff89a5_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第十三条（节选）　本省用水定额应当根据水资源状况、技术进步和经济社会发展水平适时修订。
义务限定核对·依据或标准
-/
def check_ee156d4894e9_13 : Rule :=
  ⟨"本省用水定额应当", .basis, "根据水资源状况、技术进步和经济社会发展水平适时修订"⟩
theorem rule_ee156d4894e9_13 (e : Evidence) :
    (review check_ee156d4894e9_13 e = .matched ↔
      e.scope check_ee156d4894e9_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_ee156d4894e9_13.conduct = .yes ∧ e.qualification check_ee156d4894e9_13.aspect check_ee156d4894e9_13.conduct = .yes) ∧
    (review check_ee156d4894e9_13 e = .wrongQualification ↔
      e.scope check_ee156d4894e9_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_ee156d4894e9_13.conduct = .yes ∧ e.qualification check_ee156d4894e9_13.aspect check_ee156d4894e9_13.conduct = .no) :=
  outcomes check_ee156d4894e9_13 e
example : tests check_ee156d4894e9_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第三十六条（节选）　快递企业提供的详情单应当在显著位置标明影响用户权益的相关内容。
义务限定核对·时间地点或场合
-/
def check_9f258ebe6e1e_36 : Rule :=
  ⟨"快递企业提供的详情单应当", .occasion, "在显著位置标明影响用户权益的相关内容"⟩
theorem rule_9f258ebe6e1e_36 (e : Evidence) :
    (review check_9f258ebe6e1e_36 e = .matched ↔
      e.scope check_9f258ebe6e1e_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_9f258ebe6e1e_36.conduct = .yes ∧ e.qualification check_9f258ebe6e1e_36.aspect check_9f258ebe6e1e_36.conduct = .yes) ∧
    (review check_9f258ebe6e1e_36 e = .wrongQualification ↔
      e.scope check_9f258ebe6e1e_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_9f258ebe6e1e_36.conduct = .yes ∧ e.qualification check_9f258ebe6e1e_36.aspect check_9f258ebe6e1e_36.conduct = .no) :=
  outcomes check_9f258ebe6e1e_36 e
example : tests check_9f258ebe6e1e_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
