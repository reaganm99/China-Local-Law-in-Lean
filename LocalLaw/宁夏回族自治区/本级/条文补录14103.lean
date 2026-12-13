import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《宁夏回族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128445a1e03c9
原文节选
第六条（节选）　鼓励和支持农机安全协会或者农业机械操作人员参加技能培训，依法成立安全互助组织，提高农业机械安全操作水平。
两项政策用词核对
-/
def check_d56eaefacec4_6 : Rule :=
  ⟨"", "农机安全协会或者农业机械操作人员参加技能培训，依法成立安全互助组织，提高农业机械安全操作水平", .encourage, (some .support)⟩
theorem rule_d56eaefacec4_6 (e : Evidence) (t : Term) :
    review check_d56eaefacec4_6 e t = .stated ↔
    e.applies check_d56eaefacec4_6 = .yes ∧ e.matchesTopic check_d56eaefacec4_6 = .yes ∧
    (t = check_d56eaefacec4_6.main ∨ check_d56eaefacec4_6.paired = some t) :=
  stated_iff check_d56eaefacec4_6 e t
example : tests check_d56eaefacec4_6 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第十七条（节选）　鼓励公民、法人和其他组织参与固体废物污染环境防治公益性活动。
单项政策用词核对
-/
def check_81eb94a0b204_17 : Rule :=
  ⟨"", "公民、法人和其他组织参与固体废物污染环境防治公益性活动", .encourage, none⟩
theorem rule_81eb94a0b204_17 (e : Evidence) (t : Term) :
    review check_81eb94a0b204_17 e t = .stated ↔
    e.applies check_81eb94a0b204_17 = .yes ∧ e.matchesTopic check_81eb94a0b204_17 = .yes ∧
    (t = check_81eb94a0b204_17.main ∨ check_81eb94a0b204_17.paired = some t) :=
  stated_iff check_81eb94a0b204_17 e t
example : tests check_81eb94a0b204_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第二十七条（节选）　鼓励生产经营单位投保安全生产责任保险；
单项政策用词核对
-/
def check_8f7023be3ad0_27 : Rule :=
  ⟨"", "生产经营单位投保安全生产责任保险", .encourage, none⟩
theorem rule_8f7023be3ad0_27 (e : Evidence) (t : Term) :
    review check_8f7023be3ad0_27 e t = .stated ↔
    e.applies check_8f7023be3ad0_27 = .yes ∧ e.matchesTopic check_8f7023be3ad0_27 = .yes ∧
    (t = check_8f7023be3ad0_27.main ∨ check_8f7023be3ad0_27.paired = some t) :=
  stated_iff check_8f7023be3ad0_27 e t
example : tests check_8f7023be3ad0_27 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三十五条（节选）　支持清洁能源在城市公交和环卫特种车辆等方面的应用和推广。
单项政策用词核对
-/
def check_cc38368cd389_35 : Rule :=
  ⟨"", "清洁能源在城市公交和环卫特种车辆等方面的应用和推广", .support, none⟩
theorem rule_cc38368cd389_35 (e : Evidence) (t : Term) :
    review check_cc38368cd389_35 e t = .stated ↔
    e.applies check_cc38368cd389_35 = .yes ∧ e.matchesTopic check_cc38368cd389_35 = .yes ∧
    (t = check_cc38368cd389_35.main ∨ check_cc38368cd389_35.paired = some t) :=
  stated_iff check_cc38368cd389_35 e t
example : tests check_cc38368cd389_35 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第八条（节选）　鼓励单位和个人对散装水泥推广应用技术和配套设施设备进行资金投入。
单项政策用词核对
-/
def check_d29709da019b_8 : Rule :=
  ⟨"", "单位和个人对散装水泥推广应用技术和配套设施设备进行资金投入", .encourage, none⟩
theorem rule_d29709da019b_8 (e : Evidence) (t : Term) :
    review check_d29709da019b_8 e t = .stated ↔
    e.applies check_d29709da019b_8 = .yes ∧ e.matchesTopic check_d29709da019b_8 = .yes ∧
    (t = check_d29709da019b_8.main ∨ check_d29709da019b_8.paired = some t) :=
  stated_iff check_d29709da019b_8 e t
example : tests check_d29709da019b_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第十四条（节选）　支持高等学校、科研机构等单位加强对中华民族共同体重大基础性问题和民族团结进步实践研究。
单项政策用词核对
-/
def check_486237c3273b_14 : Rule :=
  ⟨"", "高等学校、科研机构等单位加强对中华民族共同体重大基础性问题和民族团结进步实践研究", .support, none⟩
theorem rule_486237c3273b_14 (e : Evidence) (t : Term) :
    review check_486237c3273b_14 e t = .stated ↔
    e.applies check_486237c3273b_14 = .yes ∧ e.matchesTopic check_486237c3273b_14 = .yes ∧
    (t = check_486237c3273b_14.main ∨ check_486237c3273b_14.paired = some t) :=
  stated_iff check_486237c3273b_14 e t
example : tests check_486237c3273b_14 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四十九条（节选）　鼓励水污染防治、市政建设等专业企业，通过委托管理、特许经营、政府和社会资本合作等模式，经营管理政府投资建设的污水处理设施。
单项政策用词核对
-/
def check_5481e0afd7a1_49 : Rule :=
  ⟨"", "水污染防治、市政建设等专业企业，通过委托管理、特许经营、政府和社会资本合作等模式，经营管理政府投资建设的污水处理设施", .encourage, none⟩
theorem rule_5481e0afd7a1_49 (e : Evidence) (t : Term) :
    review check_5481e0afd7a1_49 e t = .stated ↔
    e.applies check_5481e0afd7a1_49 = .yes ∧ e.matchesTopic check_5481e0afd7a1_49 = .yes ∧
    (t = check_5481e0afd7a1_49.main ∨ check_5481e0afd7a1_49.paired = some t) :=
  stated_iff check_5481e0afd7a1_49 e t
example : tests check_5481e0afd7a1_49 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第八条（节选）　鼓励单位和个人依法保护、开发、利用、节约水资源和参与防治水害的技术研究、推广和应用，并保护其合法权益。
单项政策用词核对
-/
def check_6c459d7cdb52_8 : Rule :=
  ⟨"", "单位和个人依法保护、开发、利用、节约水资源和参与防治水害的技术研究、推广和应用，并保护其合法权益", .encourage, none⟩
theorem rule_6c459d7cdb52_8 (e : Evidence) (t : Term) :
    review check_6c459d7cdb52_8 e t = .stated ↔
    e.applies check_6c459d7cdb52_8 = .yes ∧ e.matchesTopic check_6c459d7cdb52_8 = .yes ∧
    (t = check_6c459d7cdb52_8.main ∨ check_6c459d7cdb52_8.paired = some t) :=
  stated_iff check_6c459d7cdb52_8 e t
example : tests check_6c459d7cdb52_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第三十条（节选）　鼓励信用主体以自主申报、声明、承诺等形式，向信用信息共享平台、非公共信用信息归集单位提供或者补充自身信用信息，并对所提供信用信息的合法性、真实性、准确性负责。
单项政策用词核对
-/
def check_54615066a49c_30 : Rule :=
  ⟨"", "信用主体以自主申报、声明、承诺等形式，向信用信息共享平台、非公共信用信息归集单位提供或者补充自身信用信息，并对所提供信用信息的合法性、真实性、准确性负责", .encourage, none⟩
theorem rule_54615066a49c_30 (e : Evidence) (t : Term) :
    review check_54615066a49c_30 e t = .stated ↔
    e.applies check_54615066a49c_30 = .yes ∧ e.matchesTopic check_54615066a49c_30 = .yes ∧
    (t = check_54615066a49c_30.main ∨ check_54615066a49c_30.paired = some t) :=
  stated_iff check_54615066a49c_30 e t
example : tests check_54615066a49c_30 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第三十七条（节选）　鼓励和支持在高效节水灌溉、高耗水行业节水改造、供水管网漏损控制和水环境治理等领域优先推行合同节水管理。
两项政策用词核对
-/
def check_fb7cbc8ec7c5_37 : Rule :=
  ⟨"", "在高效节水灌溉、高耗水行业节水改造、供水管网漏损控制和水环境治理等领域优先推行合同节水管理", .encourage, (some .support)⟩
theorem rule_fb7cbc8ec7c5_37 (e : Evidence) (t : Term) :
    review check_fb7cbc8ec7c5_37 e t = .stated ↔
    e.applies check_fb7cbc8ec7c5_37 = .yes ∧ e.matchesTopic check_fb7cbc8ec7c5_37 = .yes ∧
    (t = check_fb7cbc8ec7c5_37.main ∨ check_fb7cbc8ec7c5_37.paired = some t) :=
  stated_iff check_fb7cbc8ec7c5_37 e t
example : tests check_fb7cbc8ec7c5_37 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
