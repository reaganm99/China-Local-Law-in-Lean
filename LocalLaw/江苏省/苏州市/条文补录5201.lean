import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第十六条（节选）　按照国家和省有关规定，通过省企业注销网上一体化平台，集中受理市场主体办理营业执照、税务、社会保险、海关等各类注销业务申请，由有关部门分类处置、同步办理、一次办结。
两类引用要求核对
-/
def check_2395f509a9ed_16 : Rule :=
  ⟨"", "按照国家和省有关规定", .national, (some .provincial), "通过省企业注销网上一体化平台，集中受理市场主体办理营业执照、税务、社会保险、海关等各类注销业务申请，由有关部门分类处置、同步办理、一次办结"⟩
theorem rule_2395f509a9ed_16 (e : Evidence) :
    review check_2395f509a9ed_16 e = .conforms ↔ aligned check_2395f509a9ed_16 e :=
  aligned_iff check_2395f509a9ed_16 e
example : tests check_2395f509a9ed_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第三十二条（节选）　低空航空器的实名登记和操控员身份识别按照国家有关规定执行。
单类引用要求核对
-/
def check_5960372a926a_32 : Rule :=
  ⟨"低空航空器的实名登记和操控员身份识别", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5960372a926a_32 (e : Evidence) :
    review check_5960372a926a_32 e = .conforms ↔ aligned check_5960372a926a_32 e :=
  aligned_iff check_5960372a926a_32 e
example : tests check_5960372a926a_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第十八条（节选）　在航道、航道沿岸设置水上加油（气）站点，按照国家有关规定执行。
单类引用要求核对
-/
def check_633b3e8c3d07_18 : Rule :=
  ⟨"在航道、航道沿岸设置水上加油（气）站点，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_633b3e8c3d07_18 (e : Evidence) :
    review check_633b3e8c3d07_18 e = .conforms ↔ aligned check_633b3e8c3d07_18 e :=
  aligned_iff check_633b3e8c3d07_18 e
example : tests check_633b3e8c3d07_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第三十三条（节选）　具体推荐、申报程序按照国家和省有关规定执行。
两类引用要求核对
-/
def check_4b4dd3722bfd_33 : Rule :=
  ⟨"具体推荐、申报程序", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_4b4dd3722bfd_33 (e : Evidence) :
    review check_4b4dd3722bfd_33 e = .conforms ↔ aligned check_4b4dd3722bfd_33 e :=
  aligned_iff check_4b4dd3722bfd_33 e
example : tests check_4b4dd3722bfd_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第五十一条（节选）　镇人民政府、街道办事处承接市容环卫管理有关职权的，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_de15729894bf_51 : Rule :=
  ⟨"镇人民政府、街道办事处承接市容环卫管理有关职权的，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_de15729894bf_51 (e : Evidence) :
    review check_de15729894bf_51 e = .conforms ↔ aligned check_de15729894bf_51 e :=
  aligned_iff check_de15729894bf_51 e
example : tests check_de15729894bf_51 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第二十一条（节选）　城市更新项目实施主体实施多地块并宗、更新后交易的，按照国家和省有关规定，享受有关税费支持政策。
两类引用要求核对
-/
def check_58fa8103b34b_21 : Rule :=
  ⟨"城市更新项目实施主体实施多地块并宗、更新后交易的，", "按照国家和省有关规定", .national, (some .provincial), "享受有关税费支持政策"⟩
theorem rule_58fa8103b34b_21 (e : Evidence) :
    review check_58fa8103b34b_21 e = .conforms ↔ aligned check_58fa8103b34b_21 e :=
  aligned_iff check_58fa8103b34b_21 e
example : tests check_58fa8103b34b_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第二十八条（节选）　市、县级市（区）住房城乡建设部门应当根据国家和省有关规定，通过建立健全房屋安全鉴定机构诚信体系建设、完善行业准入和退出机制等方式，加强房屋安全鉴定机构的管理，推进房屋安全鉴定工作市场化。
两类引用要求核对
-/
def check_5d58f81c4c83_28 : Rule :=
  ⟨"市、县级市（区）住房城乡建设部门应当", "根据国家和省有关规定", .national, (some .provincial), "通过建立健全房屋安全鉴定机构诚信体系建设、完善行业准入和退出机制等方式，加强房屋安全鉴定机构的管理，推进房屋安全鉴定工作市场化"⟩
theorem rule_5d58f81c4c83_28 (e : Evidence) :
    review check_5d58f81c4c83_28 e = .conforms ↔ aligned check_5d58f81c4c83_28 e :=
  aligned_iff check_5d58f81c4c83_28 e
example : tests check_5d58f81c4c83_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第二十三条（节选）　按照国家和省有关规定开展智能车联网先行先试的县级市（区）新建、改建、扩建道路建设工程，根据实际情况同步规划车路协同基础设施，同步建设或者预留通信、供电、杆件等安装条件。
两类引用要求核对
-/
def check_e722230d3549_23 : Rule :=
  ⟨"", "按照国家和省有关规定", .national, (some .provincial), "开展智能车联网先行先试的县级市（区）新建、改建、扩建道路建设工程，根据实际情况同步规划车路协同基础设施，同步建设或者预留通信、供电、杆件等安装条件"⟩
theorem rule_e722230d3549_23 (e : Evidence) :
    review check_e722230d3549_23 e = .conforms ↔ aligned check_e722230d3549_23 e :=
  aligned_iff check_e722230d3549_23 e
example : tests check_e722230d3549_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三十二条（节选）　开展道路测试、示范应用、商业化应用的智能网联汽车，应当按照国家和省有关规定具备记录、存储以及在线监控车辆状态等功能，并以显著的车身标识进行安全提示，用于载客的还应当在车辆内部通过播放语音等方式进行提示。
两类引用要求核对
-/
def check_e722230d3549_32 : Rule :=
  ⟨"开展道路测试、示范应用、商业化应用的智能网联汽车，应当", "按照国家和省有关规定", .national, (some .provincial), "具备记录、存储以及在线监控车辆状态等功能，并以显著的车身标识进行安全提示，用于载客的还应当在车辆内部通过播放语音等方式进行提示"⟩
theorem rule_e722230d3549_32 (e : Evidence) :
    review check_e722230d3549_32 e = .conforms ↔ aligned check_e722230d3549_32 e :=
  aligned_iff check_e722230d3549_32 e
example : tests check_e722230d3549_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五十一条（节选）　苏州市知识产权保护中心应当发挥专业技术支撑作用，推动知识产权快速审查服务能力建设，按照国家有关规定配合做好专利快速预审工作，推进知识产权快速审查、确权、维权协同保护工作。
单类引用要求核对
-/
def check_89dce6e46fe9_51 : Rule :=
  ⟨"苏州市知识产权保护中心应当发挥专业技术支撑作用，推动知识产权快速审查服务能力建设，", "按照国家有关规定", .national, none, "配合做好专利快速预审工作，推进知识产权快速审查、确权、维权协同保护工作"⟩
theorem rule_89dce6e46fe9_51 (e : Evidence) :
    review check_89dce6e46fe9_51 e = .conforms ↔ aligned check_89dce6e46fe9_51 e :=
  aligned_iff check_89dce6e46fe9_51 e
example : tests check_89dce6e46fe9_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第二十五条（节选）　机动车综合性能检测经营者应当按照国家规定通过计量认证。
单类引用要求核对
-/
def check_03489d847355_25 : Rule :=
  ⟨"机动车综合性能检测经营者应当", "按照国家规定", .national, none, "通过计量认证"⟩
theorem rule_03489d847355_25 (e : Evidence) :
    review check_03489d847355_25 e = .conforms ↔ aligned check_03489d847355_25 e :=
  aligned_iff check_03489d847355_25 e
example : tests check_03489d847355_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
