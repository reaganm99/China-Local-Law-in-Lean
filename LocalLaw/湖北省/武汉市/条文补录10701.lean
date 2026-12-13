import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二十六条（节选）　公积金管理中心应当与受委托银行联名，为缴存住房公积金的职工发放住房公积金卡或者住房公积金存折，作为缴存住房公积金的有效凭证。
主语或事项与履行记录
-/
def check_e181b4e11718_26 : Rule :=
  ⟨"公积金管理中心", .subject, "应当与受委托银行联名，为缴存住房公积金的职工发放住房公积金卡或者住房公积金存折，作为缴存住房公积金的有效凭证"⟩
theorem rule_e181b4e11718_26 (e : Evidence) :
    review check_e181b4e11718_26 e = .supports ↔ e.scope check_e181b4e11718_26.lead = .yes ∧
      e.subject check_e181b4e11718_26.lead = .yes ∧ frameMatches check_e181b4e11718_26 e = .yes ∧ e.excepted = .no ∧
      found check_e181b4e11718_26 e true = true ∧ found check_e181b4e11718_26 e false = false :=
  support_iff check_e181b4e11718_26 e
example : tests check_e181b4e11718_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第十八条（节选）　涉及专利的广告应当标明或者说明专利类别和专利号。
主语或事项与履行记录
-/
def check_fdfd0380d46d_18 : Rule :=
  ⟨"涉及专利的广告", .subject, "应当标明或者说明专利类别和专利号"⟩
theorem rule_fdfd0380d46d_18 (e : Evidence) :
    review check_fdfd0380d46d_18 e = .supports ↔ e.scope check_fdfd0380d46d_18.lead = .yes ∧
      e.subject check_fdfd0380d46d_18.lead = .yes ∧ frameMatches check_fdfd0380d46d_18 e = .yes ∧ e.excepted = .no ∧
      found check_fdfd0380d46d_18 e true = true ∧ found check_fdfd0380d46d_18 e false = false :=
  support_iff check_fdfd0380d46d_18 e
example : tests check_fdfd0380d46d_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第三十一条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会以及其他社会组织开展公益性就业服务，应当核实招聘信息的真实性、合法性。
主语或事项与履行记录
-/
def check_c217686a9158_31 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会以及其他社会组织开展公益性就业服务，", .subject, "应当核实招聘信息的真实性、合法性"⟩
theorem rule_c217686a9158_31 (e : Evidence) :
    review check_c217686a9158_31 e = .supports ↔ e.scope check_c217686a9158_31.lead = .yes ∧
      e.subject check_c217686a9158_31.lead = .yes ∧ frameMatches check_c217686a9158_31 e = .yes ∧ e.excepted = .no ∧
      found check_c217686a9158_31 e true = true ∧ found check_c217686a9158_31 e false = false :=
  support_iff check_c217686a9158_31 e
example : tests check_c217686a9158_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第七条（节选）　革命老区应当发挥自身优势和潜力，充分利用扶持政策，提高自我发展能力。
主语或事项与履行记录
-/
def check_c3fad2fc045b_7 : Rule :=
  ⟨"革命老区", .subject, "应当发挥自身优势和潜力，充分利用扶持政策，提高自我发展能力"⟩
theorem rule_c3fad2fc045b_7 (e : Evidence) :
    review check_c3fad2fc045b_7 e = .supports ↔ e.scope check_c3fad2fc045b_7.lead = .yes ∧
      e.subject check_c3fad2fc045b_7.lead = .yes ∧ frameMatches check_c3fad2fc045b_7 e = .yes ∧ e.excepted = .no ∧
      found check_c3fad2fc045b_7 e true = true ∧ found check_c3fad2fc045b_7 e false = false :=
  support_iff check_c3fad2fc045b_7 e
example : tests check_c3fad2fc045b_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文节选
第四条（节选）　专职主任或者专职副主任应当为区人大代表。
主语或事项与履行记录
-/
def check_e756dbbe1a81_4 : Rule :=
  ⟨"专职主任或者专职副主任", .subject, "应当为区人大代表"⟩
theorem rule_e756dbbe1a81_4 (e : Evidence) :
    review check_e756dbbe1a81_4 e = .supports ↔ e.scope check_e756dbbe1a81_4.lead = .yes ∧
      e.subject check_e756dbbe1a81_4.lead = .yes ∧ frameMatches check_e756dbbe1a81_4 e = .yes ∧ e.excepted = .no ∧
      found check_e756dbbe1a81_4 e true = true ∧ found check_e756dbbe1a81_4 e false = false :=
  support_iff check_e756dbbe1a81_4 e
example : tests check_e756dbbe1a81_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第二十九条（节选）　游客应当文明游园，爱护公园绿化及设施，遵守公园管理规定，服从管理。
主语或事项与履行记录
-/
def check_2312fd1bb6b7_29 : Rule :=
  ⟨"游客", .subject, "应当文明游园，爱护公园绿化及设施，遵守公园管理规定，服从管理"⟩
theorem rule_2312fd1bb6b7_29 (e : Evidence) :
    review check_2312fd1bb6b7_29 e = .supports ↔ e.scope check_2312fd1bb6b7_29.lead = .yes ∧
      e.subject check_2312fd1bb6b7_29.lead = .yes ∧ frameMatches check_2312fd1bb6b7_29 e = .yes ∧ e.excepted = .no ∧
      found check_2312fd1bb6b7_29 e true = true ∧ found check_2312fd1bb6b7_29 e false = false :=
  support_iff check_2312fd1bb6b7_29 e
example : tests check_2312fd1bb6b7_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第三十条（节选）　经公园管理机构同意进入公园的车辆，应当在划定地点停放。
主语或事项与履行记录
-/
def check_2312fd1bb6b7_30 : Rule :=
  ⟨"经公园管理机构同意进入公园的车辆，", .subject, "应当在划定地点停放"⟩
theorem rule_2312fd1bb6b7_30 (e : Evidence) :
    review check_2312fd1bb6b7_30 e = .supports ↔ e.scope check_2312fd1bb6b7_30.lead = .yes ∧
      e.subject check_2312fd1bb6b7_30.lead = .yes ∧ frameMatches check_2312fd1bb6b7_30 e = .yes ∧ e.excepted = .no ∧
      found check_2312fd1bb6b7_30 e true = true ∧ found check_2312fd1bb6b7_30 e false = false :=
  support_iff check_2312fd1bb6b7_30 e
example : tests check_2312fd1bb6b7_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第十七条（节选）　编制建设工程项目修建性详细规划或者建筑总平面方案，应当根据控制性详细规划确定配套绿地率，制订绿化配置方案。
主语或事项与履行记录
-/
def check_141d63126827_17 : Rule :=
  ⟨"编制建设工程项目修建性详细规划或者建筑总平面方案，", .subject, "应当根据控制性详细规划确定配套绿地率，制订绿化配置方案"⟩
theorem rule_141d63126827_17 (e : Evidence) :
    review check_141d63126827_17 e = .supports ↔ e.scope check_141d63126827_17.lead = .yes ∧
      e.subject check_141d63126827_17.lead = .yes ∧ frameMatches check_141d63126827_17 e = .yes ∧ e.excepted = .no ∧
      found check_141d63126827_17 e true = true ∧ found check_141d63126827_17 e false = false :=
  support_iff check_141d63126827_17 e
example : tests check_141d63126827_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第四十六条（节选）　在绿地范围内进行地下设施建设的，在符合有关技术标准和规范的前提下，地下设施上缘应当留有符合植物生长要求的覆土层。
前件与履行记录
-/
def check_141d63126827_46 : Rule :=
  ⟨"在绿地范围内进行地下设施建设的，在符合有关技术标准和规范的前提下，地下设施上缘", .condition, "应当留有符合植物生长要求的覆土层"⟩
theorem rule_141d63126827_46 (e : Evidence) :
    review check_141d63126827_46 e = .supports ↔ e.scope check_141d63126827_46.lead = .yes ∧
      e.subject check_141d63126827_46.lead = .yes ∧ frameMatches check_141d63126827_46 e = .yes ∧ e.excepted = .no ∧
      found check_141d63126827_46 e true = true ∧ found check_141d63126827_46 e false = false :=
  support_iff check_141d63126827_46 e
example : tests check_141d63126827_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第三十四条（节选）　车辆、行人应当各行其道。
主语或事项与履行记录
-/
def check_d0d85bf6baa2_34 : Rule :=
  ⟨"车辆、行人", .subject, "应当各行其道"⟩
theorem rule_d0d85bf6baa2_34 (e : Evidence) :
    review check_d0d85bf6baa2_34 e = .supports ↔ e.scope check_d0d85bf6baa2_34.lead = .yes ∧
      e.subject check_d0d85bf6baa2_34.lead = .yes ∧ frameMatches check_d0d85bf6baa2_34 e = .yes ∧ e.excepted = .no ∧
      found check_d0d85bf6baa2_34 e true = true ∧ found check_d0d85bf6baa2_34 e false = false :=
  support_iff check_d0d85bf6baa2_34 e
example : tests check_d0d85bf6baa2_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第八条（节选）　工会组织的建立，应当报上一级工会批准。
主语或事项与履行记录
-/
def check_045fd4103b9f_8 : Rule :=
  ⟨"工会组织的建立，", .subject, "应当报上一级工会批准"⟩
theorem rule_045fd4103b9f_8 (e : Evidence) :
    review check_045fd4103b9f_8 e = .supports ↔ e.scope check_045fd4103b9f_8.lead = .yes ∧
      e.subject check_045fd4103b9f_8.lead = .yes ∧ frameMatches check_045fd4103b9f_8 e = .yes ∧ e.excepted = .no ∧
      found check_045fd4103b9f_8 e true = true ∧ found check_045fd4103b9f_8 e false = false :=
  support_iff check_045fd4103b9f_8 e
example : tests check_045fd4103b9f_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第六条（节选）　府澴河流域各级河湖长应当分级分段组织领导本辖区内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复以及相关执法与监管工作。
主语或事项与履行记录
-/
def check_adeab8e113c9_6 : Rule :=
  ⟨"府澴河流域各级河湖长", .subject, "应当分级分段组织领导本辖区内河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复以及相关执法与监管工作"⟩
theorem rule_adeab8e113c9_6 (e : Evidence) :
    review check_adeab8e113c9_6 e = .supports ↔ e.scope check_adeab8e113c9_6.lead = .yes ∧
      e.subject check_adeab8e113c9_6.lead = .yes ∧ frameMatches check_adeab8e113c9_6 e = .yes ∧ e.excepted = .no ∧
      found check_adeab8e113c9_6 e true = true ∧ found check_adeab8e113c9_6 e false = false :=
  support_iff check_adeab8e113c9_6 e
example : tests check_adeab8e113c9_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第三十二条（节选）　府澴河流域河道的整治和建设，应当兼顾防洪安全和生态环境保护需要，符合防洪标准和其他有关技术要求，维持河流自然流向和河道自然形态，保持河势稳定和行洪畅通。
主语或事项与履行记录
-/
def check_adeab8e113c9_32 : Rule :=
  ⟨"府澴河流域河道的整治和建设，", .subject, "应当兼顾防洪安全和生态环境保护需要，符合防洪标准和其他有关技术要求，维持河流自然流向和河道自然形态，保持河势稳定和行洪畅通"⟩
theorem rule_adeab8e113c9_32 (e : Evidence) :
    review check_adeab8e113c9_32 e = .supports ↔ e.scope check_adeab8e113c9_32.lead = .yes ∧
      e.subject check_adeab8e113c9_32.lead = .yes ∧ frameMatches check_adeab8e113c9_32 e = .yes ∧ e.excepted = .no ∧
      found check_adeab8e113c9_32 e true = true ∧ found check_adeab8e113c9_32 e false = false :=
  support_iff check_adeab8e113c9_32 e
example : tests check_adeab8e113c9_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第四十四条（节选）　市人民政府及其有关部门制定关于府澴河流域保护的政府规章和规范性文件，应当加强与孝感市、随州市人民政府及其有关部门沟通协商。
主语或事项与履行记录
-/
def check_adeab8e113c9_44 : Rule :=
  ⟨"市人民政府及其有关部门制定关于府澴河流域保护的政府规章和规范性文件，", .subject, "应当加强与孝感市、随州市人民政府及其有关部门沟通协商"⟩
theorem rule_adeab8e113c9_44 (e : Evidence) :
    review check_adeab8e113c9_44 e = .supports ↔ e.scope check_adeab8e113c9_44.lead = .yes ∧
      e.subject check_adeab8e113c9_44.lead = .yes ∧ frameMatches check_adeab8e113c9_44 e = .yes ∧ e.excepted = .no ∧
      found check_adeab8e113c9_44 e true = true ∧ found check_adeab8e113c9_44 e false = false :=
  support_iff check_adeab8e113c9_44 e
example : tests check_adeab8e113c9_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第二十三条（节选）　房屋安全鉴定应当依据国家现行的规范和标准进行。
主语或事项与履行记录
-/
def check_de65460be91e_23 : Rule :=
  ⟨"房屋安全鉴定", .subject, "应当依据国家现行的规范和标准进行"⟩
theorem rule_de65460be91e_23 (e : Evidence) :
    review check_de65460be91e_23 e = .supports ↔ e.scope check_de65460be91e_23.lead = .yes ∧
      e.subject check_de65460be91e_23.lead = .yes ∧ frameMatches check_de65460be91e_23 e = .yes ∧ e.excepted = .no ∧
      found check_de65460be91e_23 e true = true ∧ found check_de65460be91e_23 e false = false :=
  support_iff check_de65460be91e_23 e
example : tests check_de65460be91e_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第二十五条（节选）　《房屋安全鉴定书》应当由鉴定负责人、技术负责人、单位负责人签字。
主语或事项与履行记录
-/
def check_de65460be91e_25 : Rule :=
  ⟨"《房屋安全鉴定书》", .subject, "应当由鉴定负责人、技术负责人、单位负责人签字"⟩
theorem rule_de65460be91e_25 (e : Evidence) :
    review check_de65460be91e_25 e = .supports ↔ e.scope check_de65460be91e_25.lead = .yes ∧
      e.subject check_de65460be91e_25.lead = .yes ∧ frameMatches check_de65460be91e_25 e = .yes ∧ e.excepted = .no ∧
      found check_de65460be91e_25 e true = true ∧ found check_de65460be91e_25 e false = false :=
  support_iff check_de65460be91e_25 e
example : tests check_de65460be91e_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第二十七条（节选）　对房屋安全鉴定单位出具的处理意见为整体拆除房屋的《房屋安全鉴定书》，市房屋主管部门应当予以审查。
主语或事项与履行记录
-/
def check_de65460be91e_27 : Rule :=
  ⟨"对房屋安全鉴定单位出具的处理意见为整体拆除房屋的《房屋安全鉴定书》，市房屋主管部门", .subject, "应当予以审查"⟩
theorem rule_de65460be91e_27 (e : Evidence) :
    review check_de65460be91e_27 e = .supports ↔ e.scope check_de65460be91e_27.lead = .yes ∧
      e.subject check_de65460be91e_27.lead = .yes ∧ frameMatches check_de65460be91e_27 e = .yes ∧ e.excepted = .no ∧
      found check_de65460be91e_27 e true = true ∧ found check_de65460be91e_27 e false = false :=
  support_iff check_de65460be91e_27 e
example : tests check_de65460be91e_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第三十三条（节选）　旅游从业人员从事旅游服务，应当举止文明、语言规范，服务质量符合国家标准。
主语或事项与履行记录
-/
def check_8ae7d6606ffe_33 : Rule :=
  ⟨"旅游从业人员从事旅游服务，", .subject, "应当举止文明、语言规范，服务质量符合国家标准"⟩
theorem rule_8ae7d6606ffe_33 (e : Evidence) :
    review check_8ae7d6606ffe_33 e = .supports ↔ e.scope check_8ae7d6606ffe_33.lead = .yes ∧
      e.subject check_8ae7d6606ffe_33.lead = .yes ∧ frameMatches check_8ae7d6606ffe_33 e = .yes ∧ e.excepted = .no ∧
      found check_8ae7d6606ffe_33 e true = true ∧ found check_8ae7d6606ffe_33 e false = false :=
  support_iff check_8ae7d6606ffe_33 e
example : tests check_8ae7d6606ffe_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第二十条（节选）　城市水土流失治理应当以采取生态措施为主，种植林草，恢复植被，改善生态环境。
主语或事项与履行记录
-/
def check_e86d94a9dbed_20 : Rule :=
  ⟨"城市水土流失治理", .subject, "应当以采取生态措施为主，种植林草，恢复植被，改善生态环境"⟩
theorem rule_e86d94a9dbed_20 (e : Evidence) :
    review check_e86d94a9dbed_20 e = .supports ↔ e.scope check_e86d94a9dbed_20.lead = .yes ∧
      e.subject check_e86d94a9dbed_20.lead = .yes ∧ frameMatches check_e86d94a9dbed_20 e = .yes ∧ e.excepted = .no ∧
      found check_e86d94a9dbed_20 e true = true ∧ found check_e86d94a9dbed_20 e false = false :=
  support_iff check_e86d94a9dbed_20 e
example : tests check_e86d94a9dbed_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第七条（节选）　承办法律援助事务，应当以事实为根据，以法律为准绳，恪守职业道德，遵守执业纪律。
主语或事项与履行记录
-/
def check_f08b8d734dc0_7 : Rule :=
  ⟨"承办法律援助事务，", .subject, "应当以事实为根据，以法律为准绳，恪守职业道德，遵守执业纪律"⟩
theorem rule_f08b8d734dc0_7 (e : Evidence) :
    review check_f08b8d734dc0_7 e = .supports ↔ e.scope check_f08b8d734dc0_7.lead = .yes ∧
      e.subject check_f08b8d734dc0_7.lead = .yes ∧ frameMatches check_f08b8d734dc0_7 e = .yes ∧ e.excepted = .no ∧
      found check_f08b8d734dc0_7 e true = true ∧ found check_f08b8d734dc0_7 e false = false :=
  support_iff check_f08b8d734dc0_7 e
example : tests check_f08b8d734dc0_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第八条（节选）　城市旧城改造、新区开发和新（改、扩）建城市道路，应当按照国家有关规定和本市燃气发展规划配套建设燃气设施。
主语或事项与履行记录
-/
def check_6d4f35d209c5_8 : Rule :=
  ⟨"城市旧城改造、新区开发和新（改、扩）建城市道路，", .subject, "应当按照国家有关规定和本市燃气发展规划配套建设燃气设施"⟩
theorem rule_6d4f35d209c5_8 (e : Evidence) :
    review check_6d4f35d209c5_8 e = .supports ↔ e.scope check_6d4f35d209c5_8.lead = .yes ∧
      e.subject check_6d4f35d209c5_8.lead = .yes ∧ frameMatches check_6d4f35d209c5_8 e = .yes ∧ e.excepted = .no ∧
      found check_6d4f35d209c5_8 e true = true ∧ found check_6d4f35d209c5_8 e false = false :=
  support_iff check_6d4f35d209c5_8 e
example : tests check_6d4f35d209c5_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第十五条（节选）　农村生活垃圾收集和中转、生活污水处理、公厕等卫生基础设施的用地布局和建设要求，应当纳入镇总体规划、乡规划、村庄规划。
主语或事项与履行记录
-/
def check_bdb807bda002_15 : Rule :=
  ⟨"农村生活垃圾收集和中转、生活污水处理、公厕等卫生基础设施的用地布局和建设要求，", .subject, "应当纳入镇总体规划、乡规划、村庄规划"⟩
theorem rule_bdb807bda002_15 (e : Evidence) :
    review check_bdb807bda002_15 e = .supports ↔ e.scope check_bdb807bda002_15.lead = .yes ∧
      e.subject check_bdb807bda002_15.lead = .yes ∧ frameMatches check_bdb807bda002_15 e = .yes ∧ e.excepted = .no ∧
      found check_bdb807bda002_15 e true = true ∧ found check_bdb807bda002_15 e false = false :=
  support_iff check_bdb807bda002_15 e
example : tests check_bdb807bda002_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第二十四条（节选）　市民应当自觉参加所在单位和居民委员会、村民委员会组织的爱国卫生活动。
主语或事项与履行记录
-/
def check_bdb807bda002_24 : Rule :=
  ⟨"市民", .subject, "应当自觉参加所在单位和居民委员会、村民委员会组织的爱国卫生活动"⟩
theorem rule_bdb807bda002_24 (e : Evidence) :
    review check_bdb807bda002_24 e = .supports ↔ e.scope check_bdb807bda002_24.lead = .yes ∧
      e.subject check_bdb807bda002_24.lead = .yes ∧ frameMatches check_bdb807bda002_24 e = .yes ∧ e.excepted = .no ∧
      found check_bdb807bda002_24 e true = true ∧ found check_bdb807bda002_24 e false = false :=
  support_iff check_bdb807bda002_24 e
example : tests check_bdb807bda002_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三十六条（节选）　本市逐步提高科技研发经费投入的总体水平，市、区科技研发经费投入年增长幅度应当高于本级财政经常性收入的年增长幅度。
主语或事项与履行记录
-/
def check_7255433f243b_36 : Rule :=
  ⟨"本市逐步提高科技研发经费投入的总体水平，市、区科技研发经费投入年增长幅度", .subject, "应当高于本级财政经常性收入的年增长幅度"⟩
theorem rule_7255433f243b_36 (e : Evidence) :
    review check_7255433f243b_36 e = .supports ↔ e.scope check_7255433f243b_36.lead = .yes ∧
      e.subject check_7255433f243b_36.lead = .yes ∧ frameMatches check_7255433f243b_36 e = .yes ∧ e.excepted = .no ∧
      found check_7255433f243b_36 e true = true ∧ found check_7255433f243b_36 e false = false :=
  support_iff check_7255433f243b_36 e
example : tests check_7255433f243b_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第五条（节选）　自然人捐献遗体的意愿应当受到尊重，捐献人的人格尊严受法律保护。
主语或事项与履行记录
-/
def check_40e4c52f193b_5 : Rule :=
  ⟨"自然人捐献遗体的意愿", .subject, "应当受到尊重，捐献人的人格尊严受法律保护"⟩
theorem rule_40e4c52f193b_5 (e : Evidence) :
    review check_40e4c52f193b_5 e = .supports ↔ e.scope check_40e4c52f193b_5.lead = .yes ∧
      e.subject check_40e4c52f193b_5.lead = .yes ∧ frameMatches check_40e4c52f193b_5 e = .yes ∧ e.excepted = .no ∧
      found check_40e4c52f193b_5 e true = true ∧ found check_40e4c52f193b_5 e false = false :=
  support_iff check_40e4c52f193b_5 e
example : tests check_40e4c52f193b_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第四条（节选）　全市防汛抗洪必须严格按照武汉市防洪预案执行。
主语或事项与履行记录
-/
def check_2c2158b685c1_4 : Rule :=
  ⟨"全市防汛抗洪", .subject, "必须严格按照武汉市防洪预案执行"⟩
theorem rule_2c2158b685c1_4 (e : Evidence) :
    review check_2c2158b685c1_4 e = .supports ↔ e.scope check_2c2158b685c1_4.lead = .yes ∧
      e.subject check_2c2158b685c1_4.lead = .yes ∧ frameMatches check_2c2158b685c1_4 e = .yes ∧ e.excepted = .no ∧
      found check_2c2158b685c1_4 e true = true ∧ found check_2c2158b685c1_4 e false = false :=
  support_iff check_2c2158b685c1_4 e
example : tests check_2c2158b685c1_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第三十条（节选）　市人民政府及其市财政部门负责人应当到会进行说明，回答询问。
主语或事项与履行记录
-/
def check_335eeeeaddca_30 : Rule :=
  ⟨"市人民政府及其市财政部门负责人", .subject, "应当到会进行说明，回答询问"⟩
theorem rule_335eeeeaddca_30 (e : Evidence) :
    review check_335eeeeaddca_30 e = .supports ↔ e.scope check_335eeeeaddca_30.lead = .yes ∧
      e.subject check_335eeeeaddca_30.lead = .yes ∧ frameMatches check_335eeeeaddca_30 e = .yes ∧ e.excepted = .no ∧
      found check_335eeeeaddca_30 e true = true ∧ found check_335eeeeaddca_30 e false = false :=
  support_iff check_335eeeeaddca_30 e
example : tests check_335eeeeaddca_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第四十三条（节选）　市人民政府及市审计、财政部门的负责人应当到会听取意见，回答询问。
主语或事项与履行记录
-/
def check_335eeeeaddca_43 : Rule :=
  ⟨"市人民政府及市审计、财政部门的负责人", .subject, "应当到会听取意见，回答询问"⟩
theorem rule_335eeeeaddca_43 (e : Evidence) :
    review check_335eeeeaddca_43 e = .supports ↔ e.scope check_335eeeeaddca_43.lead = .yes ∧
      e.subject check_335eeeeaddca_43.lead = .yes ∧ frameMatches check_335eeeeaddca_43 e = .yes ∧ e.excepted = .no ∧
      found check_335eeeeaddca_43 e true = true ∧ found check_335eeeeaddca_43 e false = false :=
  support_iff check_335eeeeaddca_43 e
example : tests check_335eeeeaddca_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
