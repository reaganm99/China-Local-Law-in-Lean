import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第十二条（节选）　对设在南沙先行启动区符合条件的鼓励类产业企业，按照国家规定减按百分之十五的税率征收企业所得税。
单类引用要求核对
-/
def check_c761efce7b55_12 : Rule :=
  ⟨"对设在南沙先行启动区符合条件的鼓励类产业企业，", "按照国家规定", .national, none, "减按百分之十五的税率征收企业所得税"⟩
theorem rule_c761efce7b55_12 (e : Evidence) :
    review check_c761efce7b55_12 e = .conforms ↔ aligned check_c761efce7b55_12 e :=
  aligned_iff check_c761efce7b55_12 e
example : tests check_c761efce7b55_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第二十九条（节选）　省人民政府自然资源、市场监督管理等有关部门支持南沙与港澳开展城市规划领域合作，按照国家和省的有关规定引入港澳地区城市规划专业企业、专业人士参与规划编制、设计研究。
两类引用要求核对
-/
def check_c761efce7b55_29 : Rule :=
  ⟨"省人民政府自然资源、市场监督管理等有关部门支持南沙与港澳开展城市规划领域合作，", "按照国家和省的有关规定", .national, (some .provincial), "引入港澳地区城市规划专业企业、专业人士参与规划编制、设计研究"⟩
theorem rule_c761efce7b55_29 (e : Evidence) :
    review check_c761efce7b55_29 e = .conforms ↔ aligned check_c761efce7b55_29 e :=
  aligned_iff check_c761efce7b55_29 e
example : tests check_c761efce7b55_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三十五条（节选）　在南沙工作的港澳居民，按照国家规定享受个人所得税优惠政策，免征其个人所得税税负超过港澳税负的部分。
单类引用要求核对
-/
def check_c761efce7b55_35 : Rule :=
  ⟨"在南沙工作的港澳居民，", "按照国家规定", .national, none, "享受个人所得税优惠政策，免征其个人所得税税负超过港澳税负的部分"⟩
theorem rule_c761efce7b55_35 (e : Evidence) :
    review check_c761efce7b55_35 e = .conforms ↔ aligned check_c761efce7b55_35 e :=
  aligned_iff check_c761efce7b55_35 e
example : tests check_c761efce7b55_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第三十七条（节选）　省人民政府教育部门支持南沙按照国家有关规定建立和完善与境外高等教育合作交流的机制，支持在南沙的高等学校开展研究生联合培养、特定课程学分互认以及交换生安排等事项。
单类引用要求核对
-/
def check_c761efce7b55_37 : Rule :=
  ⟨"省人民政府教育部门支持南沙", "按照国家有关规定", .national, none, "建立和完善与境外高等教育合作交流的机制，支持在南沙的高等学校开展研究生联合培养、特定课程学分互认以及交换生安排等事项"⟩
theorem rule_c761efce7b55_37 (e : Evidence) :
    review check_c761efce7b55_37 e = .conforms ↔ aligned check_c761efce7b55_37 e :=
  aligned_iff check_c761efce7b55_37 e
example : tests check_c761efce7b55_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第二十八条（节选）　本省行政区域内东江、西江、北江、韩江流域的水污染防治以及从事防洪活动，依照有关法律法规的规定执行。
两类引用要求核对
-/
def check_7ddfa9096da2_28 : Rule :=
  ⟨"本省行政区域内东江、西江、北江、韩江流域的水污染防治以及从事防洪活动，", "依照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_7ddfa9096da2_28 (e : Evidence) :
    review check_7ddfa9096da2_28 e = .conforms ↔ aligned check_7ddfa9096da2_28 e :=
  aligned_iff check_7ddfa9096da2_28 e
example : tests check_7ddfa9096da2_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第三十八条（节选）　省人民代表大会会议的选举办法和专门委员会人选表决的具体办法，由主席团根据法律法规的规定提出，提请省人民代表大会全体会议通过。
两类引用要求核对
-/
def check_716516e12e56_38 : Rule :=
  ⟨"省人民代表大会会议的选举办法和专门委员会人选表决的具体办法，由主席团", "根据法律法规的规定", .laws, (some .regulations), "提出，提请省人民代表大会全体会议通过"⟩
theorem rule_716516e12e56_38 (e : Evidence) :
    review check_716516e12e56_38 e = .conforms ↔ aligned check_716516e12e56_38 e :=
  aligned_iff check_716516e12e56_38 e
example : tests check_716516e12e56_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第三条（节选）　港澳青年在内地九市就业创业享受当地居民同等待遇，并按照国家和本省的规定享受优惠政策。
两类引用要求核对
-/
def check_7f7d8a5744a6_3 : Rule :=
  ⟨"港澳青年在内地九市就业创业享受当地居民同等待遇，并", "按照国家和本省的规定", .national, (some .provincial), "享受优惠政策"⟩
theorem rule_7f7d8a5744a6_3 (e : Evidence) :
    review check_7f7d8a5744a6_3 e = .conforms ↔ aligned check_7f7d8a5744a6_3 e :=
  aligned_iff check_7f7d8a5744a6_3 e
example : tests check_7f7d8a5744a6_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第三十三条（节选）　企业、高等院校和科学技术研究开发机构进行技术转让所得，以及在技术转让过程中发生的与技术转让项目密切相关的技术咨询、技术服务和技术培训所得，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_2f3252d08cc9_33 : Rule :=
  ⟨"企业、高等院校和科学技术研究开发机构进行技术转让所得，以及在技术转让过程中发生的与技术转让项目密切相关的技术咨询、技术服务和技术培训所得，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_2f3252d08cc9_33 (e : Evidence) :
    review check_2f3252d08cc9_33 e = .conforms ↔ aligned check_2f3252d08cc9_33 e :=
  aligned_iff check_2f3252d08cc9_33 e
example : tests check_2f3252d08cc9_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2126b84617ef
原文节选
第六条（节选）　国有企业、事业单位等应当按照国家和省的有关规定，根据自身优势，在资金、项目、人才、技术上对革命老区振兴发展给予支持。
两类引用要求核对
-/
def check_559d4d0ca74f_6 : Rule :=
  ⟨"国有企业、事业单位等应当", "按照国家和省的有关规定", .national, (some .provincial), "根据自身优势，在资金、项目、人才、技术上对革命老区振兴发展给予支持"⟩
theorem rule_559d4d0ca74f_6 (e : Evidence) :
    review check_559d4d0ca74f_6 e = .conforms ↔ aligned check_559d4d0ca74f_6 e :=
  aligned_iff check_559d4d0ca74f_6 e
example : tests check_559d4d0ca74f_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第六十一条（节选）　按社会服务机构登记的养老服务组织安装固定电话、有线（数字）电视、宽带互联网，按照国家和省的有关规定减免收费。
两类引用要求核对
-/
def check_5097f06455cc_61 : Rule :=
  ⟨"按社会服务机构登记的养老服务组织安装固定电话、有线（数字）电视、宽带互联网，", "按照国家和省的有关规定", .national, (some .provincial), "减免收费"⟩
theorem rule_5097f06455cc_61 (e : Evidence) :
    review check_5097f06455cc_61 e = .conforms ↔ aligned check_5097f06455cc_61 e :=
  aligned_iff check_5097f06455cc_61 e
example : tests check_5097f06455cc_61 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第七十二条（节选）　审计机关、财政部门按照国家和省的有关规定，对政府设立或者接受政府补贴、补助的养老服务组织的财务状况、政府补贴资金使用情况进行监督，并依法向社会公布。
两类引用要求核对
-/
def check_5097f06455cc_72 : Rule :=
  ⟨"审计机关、财政部门", "按照国家和省的有关规定", .national, (some .provincial), "对政府设立或者接受政府补贴、补助的养老服务组织的财务状况、政府补贴资金使用情况进行监督，并依法向社会公布"⟩
theorem rule_5097f06455cc_72 (e : Evidence) :
    review check_5097f06455cc_72 e = .conforms ↔ aligned check_5097f06455cc_72 e :=
  aligned_iff check_5097f06455cc_72 e
example : tests check_5097f06455cc_72 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第十五条（节选）　对在华侨捐赠兴办公益事业中作出突出贡献的捐赠人，按照国家有关规定予以表彰。
单类引用要求核对
-/
def check_6653551a691d_15 : Rule :=
  ⟨"对在华侨捐赠兴办公益事业中作出突出贡献的捐赠人，", "按照国家有关规定", .national, none, "予以表彰"⟩
theorem rule_6653551a691d_15 (e : Evidence) :
    review check_6653551a691d_15 e = .conforms ↔ aligned check_6653551a691d_15 e :=
  aligned_iff check_6653551a691d_15 e
example : tests check_6653551a691d_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第九条（节选）　具备《历史文化名城名镇名村保护条例》规定条件的镇、村庄，可以按照国家和省的有关规定申报历史文化名镇、名村。
两类引用要求核对
-/
def check_4d2c208bd80d_9 : Rule :=
  ⟨"具备《历史文化名城名镇名村保护条例》规定条件的镇、村庄，可以", "按照国家和省的有关规定", .national, (some .provincial), "申报历史文化名镇、名村"⟩
theorem rule_4d2c208bd80d_9 (e : Evidence) :
    review check_4d2c208bd80d_9 e = .conforms ↔ aligned check_4d2c208bd80d_9 e :=
  aligned_iff check_4d2c208bd80d_9 e
example : tests check_4d2c208bd80d_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第二十三条（节选）　执法部门没收、收缴或者先行处理的涉案财物，应当按照国家有关规定拍卖；
单类引用要求核对
-/
def check_88046a98248f_23 : Rule :=
  ⟨"执法部门没收、收缴或者先行处理的涉案财物，应当", "按照国家有关规定", .national, none, "拍卖"⟩
theorem rule_88046a98248f_23 (e : Evidence) :
    review check_88046a98248f_23 e = .conforms ↔ aligned check_88046a98248f_23 e :=
  aligned_iff check_88046a98248f_23 e
example : tests check_88046a98248f_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第五十七条（节选）　代表职务被罢免后，其所担任的按照法律规定必须在本级人民代表大会代表中提名选举或者任命的职务相应撤销，由人民代表大会主席团或者常务委员会予以公告。
单类引用要求核对
-/
def check_de57a38d7235_57 : Rule :=
  ⟨"代表职务被罢免后，其所担任的", "按照法律规定", .laws, none, "必须在本级人民代表大会代表中提名选举或者任命的职务相应撤销，由人民代表大会主席团或者常务委员会予以公告"⟩
theorem rule_de57a38d7235_57 (e : Evidence) :
    review check_de57a38d7235_57 e = .conforms ↔ aligned check_de57a38d7235_57 e :=
  aligned_iff check_de57a38d7235_57 e
example : tests check_de57a38d7235_57 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第十五条（节选）　预售的商品房项目竣工后，主管部门应当按照法律、法规的规定组织竣工验收，验收合格后，方可交付预购人使用。
两类引用要求核对
-/
def check_104061040fa4_15 : Rule :=
  ⟨"预售的商品房项目竣工后，主管部门应当", "按照法律、法规的规定", .laws, (some .regulations), "组织竣工验收，验收合格后，方可交付预购人使用"⟩
theorem rule_104061040fa4_15 (e : Evidence) :
    review check_104061040fa4_15 e = .conforms ↔ aligned check_104061040fa4_15 e :=
  aligned_iff check_104061040fa4_15 e
example : tests check_104061040fa4_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第二十六条（节选）　县级以上人民政府地方志工作机构可以依照国家有关规定，对提供有关地方志资料的公民、法人或者其他组织给予报酬。
单类引用要求核对
-/
def check_86e00acbdc40_26 : Rule :=
  ⟨"县级以上人民政府地方志工作机构可以", "依照国家有关规定", .national, none, "对提供有关地方志资料的公民、法人或者其他组织给予报酬"⟩
theorem rule_86e00acbdc40_26 (e : Evidence) :
    review check_86e00acbdc40_26 e = .conforms ↔ aligned check_86e00acbdc40_26 e :=
  aligned_iff check_86e00acbdc40_26 e
example : tests check_86e00acbdc40_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第十一条（节选）　城市人均公共绿地面积、绿化覆盖率和各类用地绿地率等绿化指标，按照国家规定执行。
单类引用要求核对
-/
def check_1048d414593e_11 : Rule :=
  ⟨"城市人均公共绿地面积、绿化覆盖率和各类用地绿地率等绿化指标，", "按照国家规定", .national, none, "执行"⟩
theorem rule_1048d414593e_11 (e : Evidence) :
    review check_1048d414593e_11 e = .conforms ↔ aligned check_1048d414593e_11 e :=
  aligned_iff check_1048d414593e_11 e
example : tests check_1048d414593e_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第十五条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者安装的自动监测设备列入强制检定计量器具目录的，按照国家和省的有关规定进行计量检定；
两类引用要求核对
-/
def check_2365ca7868c5_15 : Rule :=
  ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者安装的自动监测设备列入强制检定计量器具目录的，", "按照国家和省的有关规定", .national, (some .provincial), "进行计量检定"⟩
theorem rule_2365ca7868c5_15 (e : Evidence) :
    review check_2365ca7868c5_15 e = .conforms ↔ aligned check_2365ca7868c5_15 e :=
  aligned_iff check_2365ca7868c5_15 e
example : tests check_2365ca7868c5_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第六条（节选）　失业保险基金按照国家和省的规定实行省级统筹。
两类引用要求核对
-/
def check_9a248f14b8e5_6 : Rule :=
  ⟨"失业保险基金", "按照国家和省的规定", .national, (some .provincial), "实行省级统筹"⟩
theorem rule_9a248f14b8e5_6 (e : Evidence) :
    review check_9a248f14b8e5_6 e = .conforms ↔ aligned check_9a248f14b8e5_6 e :=
  aligned_iff check_9a248f14b8e5_6 e
example : tests check_9a248f14b8e5_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第九条（节选）　省人民政府根据国家规定，结合本省经济社会发展形势、失业人员数量、失业保险基金数额等情况，合理调整失业保险费的费率。
单类引用要求核对
-/
def check_9a248f14b8e5_9 : Rule :=
  ⟨"省人民政府", "根据国家规定", .national, none, "结合本省经济社会发展形势、失业人员数量、失业保险基金数额等情况，合理调整失业保险费的费率"⟩
theorem rule_9a248f14b8e5_9 (e : Evidence) :
    review check_9a248f14b8e5_9 e = .conforms ↔ aligned check_9a248f14b8e5_9 e :=
  aligned_iff check_9a248f14b8e5_9 e
example : tests check_9a248f14b8e5_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第二十五条（节选）　按照国家规定，在我省领取失业保险金的失业人员，其在本省最后参保地是其失业保险金领取地。
单类引用要求核对
-/
def check_9a248f14b8e5_25 : Rule :=
  ⟨"", "按照国家规定", .national, none, "在我省领取失业保险金的失业人员，其在本省最后参保地是其失业保险金领取地"⟩
theorem rule_9a248f14b8e5_25 (e : Evidence) :
    review check_9a248f14b8e5_25 e = .conforms ↔ aligned check_9a248f14b8e5_25 e :=
  aligned_iff check_9a248f14b8e5_25 e
example : tests check_9a248f14b8e5_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第二十七条（节选）　跨省、自治区、直辖市转移失业保险关系或者享受失业保险待遇的，按照国家有关规定执行。
单类引用要求核对
-/
def check_9a248f14b8e5_27 : Rule :=
  ⟨"跨省、自治区、直辖市转移失业保险关系或者享受失业保险待遇的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_9a248f14b8e5_27 (e : Evidence) :
    review check_9a248f14b8e5_27 e = .conforms ↔ aligned check_9a248f14b8e5_27 e :=
  aligned_iff check_9a248f14b8e5_27 e
example : tests check_9a248f14b8e5_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三十六条（节选）　宗教团体和宗教界人士应邀出访，邀请外国宗教界人士或者香港特别行政区、澳门特别行政区、台湾地区宗教组织和宗教界人士来访，宗教教职人员出境留学、进修，按照国家有关规定办理手续。
单类引用要求核对
-/
def check_64a6d65d61f0_36 : Rule :=
  ⟨"宗教团体和宗教界人士应邀出访，邀请外国宗教界人士或者香港特别行政区、澳门特别行政区、台湾地区宗教组织和宗教界人士来访，宗教教职人员出境留学、进修，", "按照国家有关规定", .national, none, "办理手续"⟩
theorem rule_64a6d65d61f0_36 (e : Evidence) :
    review check_64a6d65d61f0_36 e = .conforms ↔ aligned check_64a6d65d61f0_36 e :=
  aligned_iff check_64a6d65d61f0_36 e
example : tests check_64a6d65d61f0_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第四十二条（节选）　宗教团体、宗教活动场所可以按照国家有关规定从事经营活动，将非用于宗教活动的房屋及其他不动产出租。
单类引用要求核对
-/
def check_64a6d65d61f0_42 : Rule :=
  ⟨"宗教团体、宗教活动场所可以", "按照国家有关规定", .national, none, "从事经营活动，将非用于宗教活动的房屋及其他不动产出租"⟩
theorem rule_64a6d65d61f0_42 (e : Evidence) :
    review check_64a6d65d61f0_42 e = .conforms ↔ aligned check_64a6d65d61f0_42 e :=
  aligned_iff check_64a6d65d61f0_42 e
example : tests check_64a6d65d61f0_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第九条（节选）　县级以上人民政府按照国家和省的有关规定，对保障妇女合法权益成绩显著的组织和个人给予表彰和奖励。
两类引用要求核对
-/
def check_085a7ebd5578_9 : Rule :=
  ⟨"县级以上人民政府", "按照国家和省的有关规定", .national, (some .provincial), "对保障妇女合法权益成绩显著的组织和个人给予表彰和奖励"⟩
theorem rule_085a7ebd5578_9 (e : Evidence) :
    review check_085a7ebd5578_9 e = .conforms ↔ aligned check_085a7ebd5578_9 e :=
  aligned_iff check_085a7ebd5578_9 e
example : tests check_085a7ebd5578_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e10a581feb
原文节选
第九条（节选）　在确保各项失业保险待遇按时足额支付的基础上，县级以上人民政府可以按照国家和省的规定提取一定比例的失业保险基金，用于促进就业和稳定就业。
两类引用要求核对
-/
def check_2445601d2c54_9 : Rule :=
  ⟨"在确保各项失业保险待遇按时足额支付的基础上，县级以上人民政府可以", "按照国家和省的规定", .national, (some .provincial), "提取一定比例的失业保险基金，用于促进就业和稳定就业"⟩
theorem rule_2445601d2c54_9 (e : Evidence) :
    review check_2445601d2c54_9 e = .conforms ↔ aligned check_2445601d2c54_9 e :=
  aligned_iff check_2445601d2c54_9 e
example : tests check_2445601d2c54_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第五条（节选）　工会依照法律规定通过职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督。
单类引用要求核对
-/
def check_9aa041a76dfb_5 : Rule :=
  ⟨"工会", "依照法律规定", .laws, none, "通过职工代表大会或者其他形式，组织职工参与本单位的民主选举、民主协商、民主决策、民主管理和民主监督"⟩
theorem rule_9aa041a76dfb_5 (e : Evidence) :
    review check_9aa041a76dfb_5 e = .conforms ↔ aligned check_9aa041a76dfb_5 e :=
  aligned_iff check_9aa041a76dfb_5 e
example : tests check_9aa041a76dfb_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第二十八条（节选）　工会依照国家规定对新建、扩建企业和技术改造工程中劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用的情况进行监督，并提出意见和建议。
单类引用要求核对
-/
def check_9aa041a76dfb_28 : Rule :=
  ⟨"工会", "依照国家规定", .national, none, "对新建、扩建企业和技术改造工程中劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用的情况进行监督，并提出意见和建议"⟩
theorem rule_9aa041a76dfb_28 (e : Evidence) :
    review check_9aa041a76dfb_28 e = .conforms ↔ aligned check_9aa041a76dfb_28 e :=
  aligned_iff check_9aa041a76dfb_28 e
example : tests check_9aa041a76dfb_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第二十九条（节选）　国有企业和国有控股、其他实行职工代表大会的企业，职工代表大会是其实行民主管理的基本形式，是职工行使民主管理权力的机构，依照法律规定行使职权。
单类引用要求核对
-/
def check_9aa041a76dfb_29 : Rule :=
  ⟨"国有企业和国有控股、其他实行职工代表大会的企业，职工代表大会是其实行民主管理的基本形式，是职工行使民主管理权力的机构，", "依照法律规定", .laws, none, "行使职权"⟩
theorem rule_9aa041a76dfb_29 (e : Evidence) :
    review check_9aa041a76dfb_29 e = .conforms ↔ aligned check_9aa041a76dfb_29 e :=
  aligned_iff check_9aa041a76dfb_29 e
example : tests check_9aa041a76dfb_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第三条（节选）　依法必须进行招标的工程建设项目和其他项目的具体范围和规模标准，按照国家有关规定执行。
单类引用要求核对
-/
def check_5a53884468f0_3 : Rule :=
  ⟨"依法必须进行招标的工程建设项目和其他项目的具体范围和规模标准，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5a53884468f0_3 (e : Evidence) :
    review check_5a53884468f0_3 e = .conforms ↔ aligned check_5a53884468f0_3 e :=
  aligned_iff check_5a53884468f0_3 e
example : tests check_5a53884468f0_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第十九条（节选）　国家有关部门直接管理的项目，其评标专家的选择按照国家有关规定执行。
单类引用要求核对
-/
def check_5a53884468f0_19 : Rule :=
  ⟨"国家有关部门直接管理的项目，其评标专家的选择", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5a53884468f0_19 (e : Evidence) :
    review check_5a53884468f0_19 e = .conforms ↔ aligned check_5a53884468f0_19 e :=
  aligned_iff check_5a53884468f0_19 e
example : tests check_5a53884468f0_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第二十三条（节选）　文物保护单位的原址保护、迁移、拆除，按照有关法律法规的规定执行。
两类引用要求核对
-/
def check_796684305ebc_23 : Rule :=
  ⟨"文物保护单位的原址保护、迁移、拆除，", "按照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_796684305ebc_23 (e : Evidence) :
    review check_796684305ebc_23 e = .conforms ↔ aligned check_796684305ebc_23 e :=
  aligned_iff check_796684305ebc_23 e
example : tests check_796684305ebc_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第四十五条（节选）　在工商行政管理部门登记注册的经营性的民办培训机构的管理，按照国家的规定执行。
单类引用要求核对
-/
def check_3af66db4b8d8_45 : Rule :=
  ⟨"在工商行政管理部门登记注册的经营性的民办培训机构的管理，", "按照国家的规定", .national, none, "执行"⟩
theorem rule_3af66db4b8d8_45 (e : Evidence) :
    review check_3af66db4b8d8_45 e = .conforms ↔ aligned check_3af66db4b8d8_45 e :=
  aligned_iff check_3af66db4b8d8_45 e
example : tests check_3af66db4b8d8_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第六条（节选）　国家法定计量单位的名称、符号按照国家有关规定执行。
单类引用要求核对
-/
def check_ee598fe0c04e_6 : Rule :=
  ⟨"国家法定计量单位的名称、符号", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_ee598fe0c04e_6 (e : Evidence) :
    review check_ee598fe0c04e_6 e = .conforms ↔ aligned check_ee598fe0c04e_6 e :=
  aligned_iff check_ee598fe0c04e_6 e
example : tests check_ee598fe0c04e_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第七条（节选）　进出口商品，出版古籍、文学书籍以及其他需要使用非国家法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_ee598fe0c04e_7 : Rule :=
  ⟨"进出口商品，出版古籍、文学书籍以及其他需要使用非国家法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_ee598fe0c04e_7 (e : Evidence) :
    review check_ee598fe0c04e_7 e = .conforms ↔ aligned check_ee598fe0c04e_7 e :=
  aligned_iff check_ee598fe0c04e_7 e
example : tests check_ee598fe0c04e_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第十一条（节选）　县级以上人民政府按照国家和省的有关规定，对在家庭教育工作中做出突出贡献的组织和个人予以表彰、奖励。
两类引用要求核对
-/
def check_b7f049e921a7_11 : Rule :=
  ⟨"县级以上人民政府", "按照国家和省的有关规定", .national, (some .provincial), "对在家庭教育工作中做出突出贡献的组织和个人予以表彰、奖励"⟩
theorem rule_b7f049e921a7_11 (e : Evidence) :
    review check_b7f049e921a7_11 e = .conforms ↔ aligned check_b7f049e921a7_11 e :=
  aligned_iff check_b7f049e921a7_11 e
example : tests check_b7f049e921a7_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第十七条（节选）　劳动能力鉴定及职工工伤与职业病致残等级标准按照国家有关规定执行。
单类引用要求核对
-/
def check_bc79c915c2e6_17 : Rule :=
  ⟨"劳动能力鉴定及职工工伤与职业病致残等级标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_bc79c915c2e6_17 (e : Evidence) :
    review check_bc79c915c2e6_17 e = .conforms ↔ aligned check_bc79c915c2e6_17 e :=
  aligned_iff check_bc79c915c2e6_17 e
example : tests check_bc79c915c2e6_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第四十五条（节选）　工伤保险基金按照国家和省的规定实行省级统筹。
两类引用要求核对
-/
def check_bc79c915c2e6_45 : Rule :=
  ⟨"工伤保险基金", "按照国家和省的规定", .national, (some .provincial), "实行省级统筹"⟩
theorem rule_bc79c915c2e6_45 (e : Evidence) :
    review check_bc79c915c2e6_45 e = .conforms ↔ aligned check_bc79c915c2e6_45 e :=
  aligned_iff check_bc79c915c2e6_45 e
example : tests check_bc79c915c2e6_45 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第六条（节选）　县级以上人民政府按照国家和省有关规定，对在工艺美术保护和发展中作出突出贡献的组织和个人予以表彰奖励。
两类引用要求核对
-/
def check_b2616f76cfd7_6 : Rule :=
  ⟨"县级以上人民政府", "按照国家和省有关规定", .national, (some .provincial), "对在工艺美术保护和发展中作出突出贡献的组织和个人予以表彰奖励"⟩
theorem rule_b2616f76cfd7_6 (e : Evidence) :
    review check_b2616f76cfd7_6 e = .conforms ↔ aligned check_b2616f76cfd7_6 e :=
  aligned_iff check_b2616f76cfd7_6 e
example : tests check_b2616f76cfd7_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第二十七条（节选）　交通运输、水利等专业建设工程的竣工验收备案，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_fd2496bc8ea2_27 : Rule :=
  ⟨"交通运输、水利等专业建设工程的竣工验收备案，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_fd2496bc8ea2_27 (e : Evidence) :
    review check_fd2496bc8ea2_27 e = .conforms ↔ aligned check_fd2496bc8ea2_27 e :=
  aligned_iff check_fd2496bc8ea2_27 e
example : tests check_fd2496bc8ea2_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第三十三条（节选）　从事工程质量监督的机构应当经省住房城乡建设主管部门或者交通运输、水行政等主管部门依照国家和省的规定进行考核。
两类引用要求核对
-/
def check_fd2496bc8ea2_33 : Rule :=
  ⟨"从事工程质量监督的机构应当经省住房城乡建设主管部门或者交通运输、水行政等主管部门", "依照国家和省的规定", .national, (some .provincial), "进行考核"⟩
theorem rule_fd2496bc8ea2_33 (e : Evidence) :
    review check_fd2496bc8ea2_33 e = .conforms ↔ aligned check_fd2496bc8ea2_33 e :=
  aligned_iff check_fd2496bc8ea2_33 e
example : tests check_fd2496bc8ea2_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省征收农民集体所有土地各项补偿费管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e2f4e0ce0
原文节选
第四条（节选）　有关社会保障费用的筹集、使用和管理，按照国家和省的有关规定执行。
两类引用要求核对
-/
def check_62d26dceae56_4 : Rule :=
  ⟨"有关社会保障费用的筹集、使用和管理，", "按照国家和省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_62d26dceae56_4 (e : Evidence) :
    review check_62d26dceae56_4 e = .conforms ↔ aligned check_62d26dceae56_4 e :=
  aligned_iff check_62d26dceae56_4 e
example : tests check_62d26dceae56_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第十六条（节选）　普通中学招收散居少数民族学生的相关政策，按照国家有关规定执行。
单类引用要求核对
-/
def check_6476eff2df5f_16 : Rule :=
  ⟨"普通中学招收散居少数民族学生的相关政策，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_6476eff2df5f_16 (e : Evidence) :
    review check_6476eff2df5f_16 e = .conforms ↔ aligned check_6476eff2df5f_16 e :=
  aligned_iff check_6476eff2df5f_16 e
example : tests check_6476eff2df5f_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第三条（节选）　文明行为促进工作按照国家和省的规定纳入文明城市、文明村镇、文明单位、文明家庭、文明校园考评体系。
两类引用要求核对
-/
def check_74e9b18dd9da_3 : Rule :=
  ⟨"文明行为促进工作", "按照国家和省的规定", .national, (some .provincial), "纳入文明城市、文明村镇、文明单位、文明家庭、文明校园考评体系"⟩
theorem rule_74e9b18dd9da_3 (e : Evidence) :
    review check_74e9b18dd9da_3 e = .conforms ↔ aligned check_74e9b18dd9da_3 e :=
  aligned_iff check_74e9b18dd9da_3 e
example : tests check_74e9b18dd9da_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第二十二条（节选）　林木林地权属证书登记、发放、变更、注销等，依照国家有关规定办理。
单类引用要求核对
-/
def check_49b213a3db02_22 : Rule :=
  ⟨"林木林地权属证书登记、发放、变更、注销等，", "依照国家有关规定", .national, none, "办理"⟩
theorem rule_49b213a3db02_22 (e : Evidence) :
    review check_49b213a3db02_22 e = .conforms ↔ aligned check_49b213a3db02_22 e :=
  aligned_iff check_49b213a3db02_22 e
example : tests check_49b213a3db02_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第二十五条（节选）　跨省（区）的林权争议，按照国家的有关规定调处。
单类引用要求核对
-/
def check_49b213a3db02_25 : Rule :=
  ⟨"跨省（区）的林权争议，", "按照国家的有关规定", .national, none, "调处"⟩
theorem rule_49b213a3db02_25 (e : Evidence) :
    review check_49b213a3db02_25 e = .conforms ↔ aligned check_49b213a3db02_25 e :=
  aligned_iff check_49b213a3db02_25 e
example : tests check_49b213a3db02_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文节选
第二十条（节选）　考核具体办法和考核结果运用，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_bbca3833c592_20 : Rule :=
  ⟨"考核具体办法和考核结果运用，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_bbca3833c592_20 (e : Evidence) :
    review check_bbca3833c592_20 e = .conforms ↔ aligned check_bbca3833c592_20 e :=
  aligned_iff check_bbca3833c592_20 e
example : tests check_bbca3833c592_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第二十六条（节选）　团体标准、企业标准的制定程序按照国家有关规定执行，一般包括立项、起草、征求意见、技术审查、编号、发布等环节。
单类引用要求核对
-/
def check_847b7b9ab5dc_26 : Rule :=
  ⟨"团体标准、企业标准的制定程序", "按照国家有关规定", .national, none, "执行，一般包括立项、起草、征求意见、技术审查、编号、发布等环节"⟩
theorem rule_847b7b9ab5dc_26 (e : Evidence) :
    review check_847b7b9ab5dc_26 e = .conforms ↔ aligned check_847b7b9ab5dc_26 e :=
  aligned_iff check_847b7b9ab5dc_26 e
example : tests check_847b7b9ab5dc_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第五条（节选）　属于国家所有、集体所有、个人所有以及其他不属于国家所有的档案的具体范围，按照国家有关规定确定。
单类引用要求核对
-/
def check_a0809deadbb0_5 : Rule :=
  ⟨"属于国家所有、集体所有、个人所有以及其他不属于国家所有的档案的具体范围，", "按照国家有关规定", .national, none, "确定"⟩
theorem rule_a0809deadbb0_5 (e : Evidence) :
    review check_a0809deadbb0_5 e = .conforms ↔ aligned check_a0809deadbb0_5 e :=
  aligned_iff check_a0809deadbb0_5 e
example : tests check_a0809deadbb0_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第十二条（节选）　企业事业单位应当指定专人保管本单位的档案，有条件的，可以按照国家有关规定设置档案馆。
单类引用要求核对
-/
def check_a0809deadbb0_12 : Rule :=
  ⟨"企业事业单位应当指定专人保管本单位的档案，有条件的，可以", "按照国家有关规定", .national, none, "设置档案馆"⟩
theorem rule_a0809deadbb0_12 (e : Evidence) :
    review check_a0809deadbb0_12 e = .conforms ↔ aligned check_a0809deadbb0_12 e :=
  aligned_iff check_a0809deadbb0_12 e
example : tests check_a0809deadbb0_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第十五条（节选）　综合档案馆收集档案的范围，由档案行政管理部门按照国家有关规定制订，报同级人民政府批准公布实施。
单类引用要求核对
-/
def check_a0809deadbb0_15 : Rule :=
  ⟨"综合档案馆收集档案的范围，由档案行政管理部门", "按照国家有关规定", .national, none, "制订，报同级人民政府批准公布实施"⟩
theorem rule_a0809deadbb0_15 (e : Evidence) :
    review check_a0809deadbb0_15 e = .conforms ↔ aligned check_a0809deadbb0_15 e :=
  aligned_iff check_a0809deadbb0_15 e
example : tests check_a0809deadbb0_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第三十六条（节选）　利用档案的收费标准，按照国家有关规定执行。
单类引用要求核对
-/
def check_a0809deadbb0_36 : Rule :=
  ⟨"利用档案的收费标准，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a0809deadbb0_36 (e : Evidence) :
    review check_a0809deadbb0_36 e = .conforms ↔ aligned check_a0809deadbb0_36 e :=
  aligned_iff check_a0809deadbb0_36 e
example : tests check_a0809deadbb0_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第十四条（节选）　从事气候资源探测的气象台站、其他组织和个人，应当按照国家有关规定汇交所获得的气候资源探测资料。
单类引用要求核对
-/
def check_c97c41010556_14 : Rule :=
  ⟨"从事气候资源探测的气象台站、其他组织和个人，应当", "按照国家有关规定", .national, none, "汇交所获得的气候资源探测资料"⟩
theorem rule_c97c41010556_14 (e : Evidence) :
    review check_c97c41010556_14 e = .conforms ↔ aligned check_c97c41010556_14 e :=
  aligned_iff check_c97c41010556_14 e
example : tests check_c97c41010556_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第八条（节选）　建立气瓶安全责任保险制度，鼓励和支持按照国家和省的有关规定投保气瓶安全责任保险。
两类引用要求核对
-/
def check_77abbe477540_8 : Rule :=
  ⟨"建立气瓶安全责任保险制度，鼓励和支持", "按照国家和省的有关规定", .national, (some .provincial), "投保气瓶安全责任保险"⟩
theorem rule_77abbe477540_8 (e : Evidence) :
    review check_77abbe477540_8 e = .conforms ↔ aligned check_77abbe477540_8 e :=
  aligned_iff check_77abbe477540_8 e
example : tests check_77abbe477540_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第五条（节选）　水利工程勘测、设计、施工、监理单位的资质按照国家的有关规定认定。
单类引用要求核对
-/
def check_986893156eb5_5 : Rule :=
  ⟨"水利工程勘测、设计、施工、监理单位的资质", "按照国家的有关规定", .national, none, "认定"⟩
theorem rule_986893156eb5_5 (e : Evidence) :
    review check_986893156eb5_5 e = .conforms ↔ aligned check_986893156eb5_5 e :=
  aligned_iff check_986893156eb5_5 e
example : tests check_986893156eb5_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第三十六条（节选）　大、中、小型水库、灌区、闸坝、水电站等水利工程的划分，按照国家的有关规定执行。
单类引用要求核对
-/
def check_986893156eb5_36 : Rule :=
  ⟨"大、中、小型水库、灌区、闸坝、水电站等水利工程的划分，", "按照国家的有关规定", .national, none, "执行"⟩
theorem rule_986893156eb5_36 (e : Evidence) :
    review check_986893156eb5_36 e = .conforms ↔ aligned check_986893156eb5_36 e :=
  aligned_iff check_986893156eb5_36 e
example : tests check_986893156eb5_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第十七条（节选）　土地权属证书和房屋权属证书中的权属界址点、界址线附图，应当由具有相应测绘资质的测绘单位按照国家和省的有关规定测绘。
两类引用要求核对
-/
def check_ba3a17fc959b_17 : Rule :=
  ⟨"土地权属证书和房屋权属证书中的权属界址点、界址线附图，应当由具有相应测绘资质的测绘单位", "按照国家和省的有关规定", .national, (some .provincial), "测绘"⟩
theorem rule_ba3a17fc959b_17 (e : Evidence) :
    review check_ba3a17fc959b_17 e = .conforms ↔ aligned check_ba3a17fc959b_17 e :=
  aligned_iff check_ba3a17fc959b_17 e
example : tests check_ba3a17fc959b_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第二十条（节选）　测绘资质审查和测绘资质证书发放的具体条件、程序和期限按照国家的有关规定执行。
单类引用要求核对
-/
def check_ba3a17fc959b_20 : Rule :=
  ⟨"测绘资质审查和测绘资质证书发放的具体条件、程序和期限", "按照国家的有关规定", .national, none, "执行"⟩
theorem rule_ba3a17fc959b_20 (e : Evidence) :
    review check_ba3a17fc959b_20 e = .conforms ↔ aligned check_ba3a17fc959b_20 e :=
  aligned_iff check_ba3a17fc959b_20 e
example : tests check_ba3a17fc959b_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第五十条（节选）　合作区可以根据国家和省有关规定，结合自身经济社会发展情况，制定有利于各类人才干事创业、扎根奋斗的人事和住房等政策，报深圳市人民政府批准后实施。
两类引用要求核对
-/
def check_4b047e1ff6a9_50 : Rule :=
  ⟨"合作区可以", "根据国家和省有关规定", .national, (some .provincial), "结合自身经济社会发展情况，制定有利于各类人才干事创业、扎根奋斗的人事和住房等政策，报深圳市人民政府批准后实施"⟩
theorem rule_4b047e1ff6a9_50 (e : Evidence) :
    review check_4b047e1ff6a9_50 e = .conforms ↔ aligned check_4b047e1ff6a9_50 e :=
  aligned_iff check_4b047e1ff6a9_50 e
example : tests check_4b047e1ff6a9_50 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第三十三条（节选）　渔业船舶普通船员应当按照国家规定取得相应的专业训练合格证或基础训练合格证后，方可上岗作业。
单类引用要求核对
-/
def check_1f04223f90c3_33 : Rule :=
  ⟨"渔业船舶普通船员应当", "按照国家规定", .national, none, "取得相应的专业训练合格证或基础训练合格证后，方可上岗作业"⟩
theorem rule_1f04223f90c3_33 (e : Evidence) :
    review check_1f04223f90c3_33 e = .conforms ↔ aligned check_1f04223f90c3_33 e :=
  aligned_iff check_1f04223f90c3_33 e
example : tests check_1f04223f90c3_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第九条（节选）　湿地保护按照国家规定实行湿地面积总量管控制度。
单类引用要求核对
-/
def check_282842e0aa2d_9 : Rule :=
  ⟨"湿地保护", "按照国家规定", .national, none, "实行湿地面积总量管控制度"⟩
theorem rule_282842e0aa2d_9 (e : Evidence) :
    review check_282842e0aa2d_9 e = .conforms ↔ aligned check_282842e0aa2d_9 e :=
  aligned_iff check_282842e0aa2d_9 e
example : tests check_282842e0aa2d_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第五十八条（节选）　住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，应当按照国家规定交存住宅专项维修资金。
单类引用要求核对
-/
def check_ed8512bba398_58 : Rule :=
  ⟨"住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，应当", "按照国家规定", .national, none, "交存住宅专项维修资金"⟩
theorem rule_ed8512bba398_58 (e : Evidence) :
    review check_ed8512bba398_58 e = .conforms ↔ aligned check_ed8512bba398_58 e :=
  aligned_iff check_ed8512bba398_58 e
example : tests check_ed8512bba398_58 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第四条（节选）　纯碱、烧碱工业用盐依照国家有关规定进行管理。
单类引用要求核对
-/
def check_c7a0b5ac66f3_4 : Rule :=
  ⟨"纯碱、烧碱工业用盐", "依照国家有关规定", .national, none, "进行管理"⟩
theorem rule_c7a0b5ac66f3_4 (e : Evidence) :
    review check_c7a0b5ac66f3_4 e = .conforms ↔ aligned check_c7a0b5ac66f3_4 e :=
  aligned_iff check_c7a0b5ac66f3_4 e
example : tests check_c7a0b5ac66f3_4 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第十一条（节选）　从事食盐生产和碘盐加工的企业，应当按照国家规定领取定点生产企业证书。
单类引用要求核对
-/
def check_c7a0b5ac66f3_11 : Rule :=
  ⟨"从事食盐生产和碘盐加工的企业，应当", "按照国家规定", .national, none, "领取定点生产企业证书"⟩
theorem rule_c7a0b5ac66f3_11 (e : Evidence) :
    review check_c7a0b5ac66f3_11 e = .conforms ↔ aligned check_c7a0b5ac66f3_11 e :=
  aligned_iff check_c7a0b5ac66f3_11 e
example : tests check_c7a0b5ac66f3_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第二条（节选）　社会保障卡包括实体社会保障卡和电子社会保障卡，由省和地级以上市人民政府人力资源社会保障部门按照国家和省有关规定发行。
两类引用要求核对
-/
def check_c0f52610da60_2 : Rule :=
  ⟨"社会保障卡包括实体社会保障卡和电子社会保障卡，由省和地级以上市人民政府人力资源社会保障部门", "按照国家和省有关规定", .national, (some .provincial), "发行"⟩
theorem rule_c0f52610da60_2 (e : Evidence) :
    review check_c0f52610da60_2 e = .conforms ↔ aligned check_c0f52610da60_2 e :=
  aligned_iff check_c0f52610da60_2 e
example : tests check_c0f52610da60_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第十七条（节选）　基本养老金每年按照国家和省的规定调整。
两类引用要求核对
-/
def check_dbc68c29efae_17 : Rule :=
  ⟨"基本养老金每年", "按照国家和省的规定", .national, (some .provincial), "调整"⟩
theorem rule_dbc68c29efae_17 (e : Evidence) :
    review check_dbc68c29efae_17 e = .conforms ↔ aligned check_dbc68c29efae_17 e :=
  aligned_iff check_dbc68c29efae_17 e
example : tests check_dbc68c29efae_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第三十八条（节选）　县级以上人民政府对在学前教育、义务教育、高中教育（含中等职业教育）、普通高等教育阶段就学的最低生活保障家庭成员、特困供养人员，不能入学接受义务教育的残疾儿童，以及其他家庭经济困难学生，根据国家和省的有关规定给予相应的教育救助。
两类引用要求核对
-/
def check_8df9b92c80c1_38 : Rule :=
  ⟨"县级以上人民政府对在学前教育、义务教育、高中教育（含中等职业教育）、普通高等教育阶段就学的最低生活保障家庭成员、特困供养人员，不能入学接受义务教育的残疾儿童，以及其他家庭经济困难学生，", "根据国家和省的有关规定", .national, (some .provincial), "给予相应的教育救助"⟩
theorem rule_8df9b92c80c1_38 (e : Evidence) :
    review check_8df9b92c80c1_38 e = .conforms ↔ aligned check_8df9b92c80c1_38 e :=
  aligned_iff check_8df9b92c80c1_38 e
example : tests check_8df9b92c80c1_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第七十四条（节选）　社会力量参与社会救助，按照国家和省有关规定享受财政补贴、税收优惠、费用减免等政策。
两类引用要求核对
-/
def check_8df9b92c80c1_74 : Rule :=
  ⟨"社会力量参与社会救助，", "按照国家和省有关规定", .national, (some .provincial), "享受财政补贴、税收优惠、费用减免等政策"⟩
theorem rule_8df9b92c80c1_74 (e : Evidence) :
    review check_8df9b92c80c1_74 e = .conforms ↔ aligned check_8df9b92c80c1_74 e :=
  aligned_iff check_8df9b92c80c1_74 e
example : tests check_8df9b92c80c1_74 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第十五条（节选）　县级以上人民政府根据国家规定建立健全本行政区域的应急预案体系，负责领导本行政区域内应急预案体系建设和管理工作。
单类引用要求核对
-/
def check_200647ffa78f_15 : Rule :=
  ⟨"县级以上人民政府", "根据国家规定", .national, none, "建立健全本行政区域的应急预案体系，负责领导本行政区域内应急预案体系建设和管理工作"⟩
theorem rule_200647ffa78f_15 (e : Evidence) :
    review check_200647ffa78f_15 e = .conforms ↔ aligned check_200647ffa78f_15 e :=
  aligned_iff check_200647ffa78f_15 e
example : tests check_200647ffa78f_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第二十六条（节选）　红十字会应当将捐赠财产和其他财产分开管理，并依照法律法规的有关规定处分捐赠财产。
两类引用要求核对
-/
def check_fc2036c8f60a_26 : Rule :=
  ⟨"红十字会应当将捐赠财产和其他财产分开管理，并", "依照法律法规的有关规定", .laws, (some .regulations), "处分捐赠财产"⟩
theorem rule_fc2036c8f60a_26 (e : Evidence) :
    review check_fc2036c8f60a_26 e = .conforms ↔ aligned check_fc2036c8f60a_26 e :=
  aligned_iff check_fc2036c8f60a_26 e
example : tests check_fc2036c8f60a_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第三十七条（节选）　职业学校自办的、以服务学生实习实训为主要目的的企业或者经营活动，按照国家有关规定享受税收等优惠。
单类引用要求核对
-/
def check_dcad5e46f835_37 : Rule :=
  ⟨"职业学校自办的、以服务学生实习实训为主要目的的企业或者经营活动，", "按照国家有关规定", .national, none, "享受税收等优惠"⟩
theorem rule_dcad5e46f835_37 (e : Evidence) :
    review check_dcad5e46f835_37 e = .conforms ↔ aligned check_dcad5e46f835_37 e :=
  aligned_iff check_dcad5e46f835_37 e
example : tests check_dcad5e46f835_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第二十六条（节选）　用电负荷在一千千瓦以上或年用电量在五百万千瓦时以上的用能单位需要进行电平衡测试的，按照国家有关规定执行。
单类引用要求核对
-/
def check_50409fafc431_26 : Rule :=
  ⟨"用电负荷在一千千瓦以上或年用电量在五百万千瓦时以上的用能单位需要进行电平衡测试的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_50409fafc431_26 (e : Evidence) :
    review check_50409fafc431_26 e = .conforms ↔ aligned check_50409fafc431_26 e :=
  aligned_iff check_50409fafc431_26 e
example : tests check_50409fafc431_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第二十八条（节选）　国家机关办公建筑和大型公共建筑的所有权人应当对建筑的能源利用效率进行测评和标识，并按照国家有关规定将测评结果予以公示，接受社会监督。
单类引用要求核对
-/
def check_50409fafc431_28 : Rule :=
  ⟨"国家机关办公建筑和大型公共建筑的所有权人应当对建筑的能源利用效率进行测评和标识，并", "按照国家有关规定", .national, none, "将测评结果予以公示，接受社会监督"⟩
theorem rule_50409fafc431_28 (e : Evidence) :
    review check_50409fafc431_28 e = .conforms ↔ aligned check_50409fafc431_28 e :=
  aligned_iff check_50409fafc431_28 e
example : tests check_50409fafc431_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第四十八条（节选）　本省按照国家规定实行有利于节能的价格政策，运用价格手段引导用能单位和个人节能。
单类引用要求核对
-/
def check_50409fafc431_48 : Rule :=
  ⟨"本省", "按照国家规定", .national, none, "实行有利于节能的价格政策，运用价格手段引导用能单位和个人节能"⟩
theorem rule_50409fafc431_48 (e : Evidence) :
    review check_50409fafc431_48 e = .conforms ↔ aligned check_50409fafc431_48 e :=
  aligned_iff check_50409fafc431_48 e
example : tests check_50409fafc431_48 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第二十七条（节选）　对因见义勇为牺牲人员的遗属，按照国家有关规定给予抚恤或者补助。
单类引用要求核对
-/
def check_7bee37c14c0c_27 : Rule :=
  ⟨"对因见义勇为牺牲人员的遗属，", "按照国家有关规定", .national, none, "给予抚恤或者补助"⟩
theorem rule_7bee37c14c0c_27 (e : Evidence) :
    review check_7bee37c14c0c_27 e = .conforms ↔ aligned check_7bee37c14c0c_27 e :=
  aligned_iff check_7bee37c14c0c_27 e
example : tests check_7bee37c14c0c_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第七十三条（节选）　出租车客运、城市公共汽（电）车客运管理、拖拉机驾驶培训和维修经营，按照相关法律、法规规定执行。
两类引用要求核对
-/
def check_853061e5b1f4_73 : Rule :=
  ⟨"出租车客运、城市公共汽（电）车客运管理、拖拉机驾驶培训和维修经营，", "按照相关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_853061e5b1f4_73 (e : Evidence) :
    review check_853061e5b1f4_73 e = .conforms ↔ aligned check_853061e5b1f4_73 e :=
  aligned_iff check_853061e5b1f4_73 e
example : tests check_853061e5b1f4_73 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第二十五条（节选）　对于既有的铁路、道路平交道口，铁路运输企业应当依照相关法律法规规定及实际需要，与道路管理部门或者道路经营单位协商，采取封闭或者立交改造等措施处理。
两类引用要求核对
-/
def check_e0da50bc38ba_25 : Rule :=
  ⟨"对于既有的铁路、道路平交道口，铁路运输企业应当", "依照相关法律法规规定", .laws, (some .regulations), "及实际需要，与道路管理部门或者道路经营单位协商，采取封闭或者立交改造等措施处理"⟩
theorem rule_e0da50bc38ba_25 (e : Evidence) :
    review check_e0da50bc38ba_25 e = .conforms ↔ aligned check_e0da50bc38ba_25 e :=
  aligned_iff check_e0da50bc38ba_25 e
example : tests check_e0da50bc38ba_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第五十一条（节选）　铁路交通事故的应急救援和调查处理，依照国家有关规定执行。
单类引用要求核对
-/
def check_e0da50bc38ba_51 : Rule :=
  ⟨"铁路交通事故的应急救援和调查处理，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_e0da50bc38ba_51 (e : Evidence) :
    review check_e0da50bc38ba_51 e = .conforms ↔ aligned check_e0da50bc38ba_51 e :=
  aligned_iff check_e0da50bc38ba_51 e
example : tests check_e0da50bc38ba_51 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第二十二条（节选）　学校、医院、机场、车站、体育场馆、大型娱乐场所等人员密集场所的建设工程，应当按照国家有关规定，以高于当地房屋建筑的抗震设防要求进行设计和施工。
单类引用要求核对
-/
def check_eb38f7e91d65_22 : Rule :=
  ⟨"学校、医院、机场、车站、体育场馆、大型娱乐场所等人员密集场所的建设工程，应当", "按照国家有关规定", .national, none, "以高于当地房屋建筑的抗震设防要求进行设计和施工"⟩
theorem rule_eb38f7e91d65_22 (e : Evidence) :
    review check_eb38f7e91d65_22 e = .conforms ↔ aligned check_eb38f7e91d65_22 e :=
  aligned_iff check_eb38f7e91d65_22 e
example : tests check_eb38f7e91d65_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第五十三条（节选）　对企业接收学生和毕业生实习、见习并支付实习报酬、见习补贴的，按照国家规定给予税收优惠。
单类引用要求核对
-/
def check_ba9d2c273243_53 : Rule :=
  ⟨"对企业接收学生和毕业生实习、见习并支付实习报酬、见习补贴的，", "按照国家规定", .national, none, "给予税收优惠"⟩
theorem rule_ba9d2c273243_53 (e : Evidence) :
    review check_ba9d2c273243_53 e = .conforms ↔ aligned check_ba9d2c273243_53 e :=
  aligned_iff check_ba9d2c273243_53 e
example : tests check_ba9d2c273243_53 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
