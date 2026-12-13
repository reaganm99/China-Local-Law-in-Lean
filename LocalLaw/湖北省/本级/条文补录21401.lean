import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第二十七条（节选）　董事会、监事会中的职工代表与董事会、监事会中的其他董事、监事享有同等权利，履行相应义务。
特定人享有权益或待遇的条件
-/
def check_b9e68fa0a43b_27 : Rule :=
  ⟨"董事会、监事会中的职工代表与董事会、监事会中的其他董事、监事", "本分句依上下文确定的适用主体", "", "同等权利", .right⟩
theorem rule_b9e68fa0a43b_27 (e : Evidence) :
    review check_b9e68fa0a43b_27 e = outcome check_b9e68fa0a43b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9e68fa0a43b_27.context = .yes ∧ e.party check_b9e68fa0a43b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9e68fa0a43b_27.action = .yes ∧ qualification check_b9e68fa0a43b_27 e = .yes :=
  review_iff check_b9e68fa0a43b_27 e
example : tests check_b9e68fa0a43b_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第五十七条（节选）　养老机构依法设立的医疗卫生机构，其从业的医师、护士、医技等专业技术人员，在执业资格、继续教育、职称评定等方面，与其他医疗卫生机构同类专业技术人员享受同等待遇。
特定人享有权益或待遇的条件
-/
def check_1fe3565e0c3c_57 : Rule :=
  ⟨"养老机构依法设立的医疗卫生机构，其从业的医师、护士、医技等专业技术人员，在执业资格、继续教育、职称评定等方面", "与其他医疗卫生机构同类专业技术人员", "", "同等待遇", .right⟩
theorem rule_1fe3565e0c3c_57 (e : Evidence) :
    review check_1fe3565e0c3c_57 e = outcome check_1fe3565e0c3c_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fe3565e0c3c_57.context = .yes ∧ e.party check_1fe3565e0c3c_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fe3565e0c3c_57.action = .yes ∧ qualification check_1fe3565e0c3c_57 e = .yes :=
  review_iff check_1fe3565e0c3c_57 e
example : tests check_1fe3565e0c3c_57 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第八条（节选）　农村集体经济组织对其所有的集体资产依法享有占有、使用、收益和处分的权利。
特定人享有权益或待遇的条件
-/
def check_bf2ee9bb75b2_8 : Rule :=
  ⟨"农村集体经济组织对其所有的集体资产依法", "本分句依上下文确定的适用主体", "", "占有、使用、收益和处分的权利", .right⟩
theorem rule_bf2ee9bb75b2_8 (e : Evidence) :
    review check_bf2ee9bb75b2_8 e = outcome check_bf2ee9bb75b2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf2ee9bb75b2_8.context = .yes ∧ e.party check_bf2ee9bb75b2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf2ee9bb75b2_8.action = .yes ∧ qualification check_bf2ee9bb75b2_8 e = .yes :=
  review_iff check_bf2ee9bb75b2_8 e
example : tests check_bf2ee9bb75b2_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第十四条（节选）　在本省投资或者受聘于本省企业的台湾同胞及其随行眷属，在本省购物、住宿、就医、参观旅游、乘坐交通工具等，享受本省居民同等待遇。
特定人享有权益或待遇的条件
-/
def check_fad502b8d07c_14 : Rule :=
  ⟨"在本省投资或者受聘于本省企业的台湾同胞及其随行眷属，在本省购物、住宿、就医、参观旅游、乘坐交通工具等，", "本分句依上下文确定的适用主体", "", "本省居民同等待遇", .right⟩
theorem rule_fad502b8d07c_14 (e : Evidence) :
    review check_fad502b8d07c_14 e = outcome check_fad502b8d07c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_fad502b8d07c_14.context = .yes ∧ e.party check_fad502b8d07c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fad502b8d07c_14.action = .yes ∧ qualification check_fad502b8d07c_14 e = .yes :=
  review_iff check_fad502b8d07c_14 e
example : tests check_fad502b8d07c_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第十五条（节选）　各级师范院校和非师范院校学生接受师范专业教育，享受专业奖学金。
特定人享有权益或待遇的条件
-/
def check_db3efb96d407_15 : Rule :=
  ⟨"各级师范院校和非师范院校学生接受师范专业教育，", "本分句依上下文确定的适用主体", "", "专业奖学金", .right⟩
theorem rule_db3efb96d407_15 (e : Evidence) :
    review check_db3efb96d407_15 e = outcome check_db3efb96d407_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_db3efb96d407_15.context = .yes ∧ e.party check_db3efb96d407_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db3efb96d407_15.action = .yes ∧ qualification check_db3efb96d407_15 e = .yes :=
  review_iff check_db3efb96d407_15 e
example : tests check_db3efb96d407_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第三十六条（节选）　民族乡（镇）国家机关及事业单位的职工，享受生活补贴。
特定人享有权益或待遇的条件
-/
def check_862d13e5b518_36 : Rule :=
  ⟨"民族乡（镇）国家机关及事业单位的职工，", "本分句依上下文确定的适用主体", "", "生活补贴", .right⟩
theorem rule_862d13e5b518_36 (e : Evidence) :
    review check_862d13e5b518_36 e = outcome check_862d13e5b518_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_862d13e5b518_36.context = .yes ∧ e.party check_862d13e5b518_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_862d13e5b518_36.action = .yes ∧ qualification check_862d13e5b518_36 e = .yes :=
  review_iff check_862d13e5b518_36 e
example : tests check_862d13e5b518_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
