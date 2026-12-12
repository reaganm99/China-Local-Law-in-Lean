import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第七条（节选）　自贸试验区应当按照统筹协调、分级负责、精简高效的原则，建立与开放型经济相适应的权责明确、运转协调、管理高效、依法行政的管理体制，
依明示要求办理
-/
def check_717d784f77f3_7 : Rule := ⟨"自贸试验区", .instruction, "按照统筹协调、分级负责、精简高效的原则", "建立与开放型经济相适应的权责明确、运转协调、管理高效、依法行政的管理体制"⟩
theorem rule_717d784f77f3_7 (e : Evidence) :
    review check_717d784f77f3_7 e = .missing ↔ gap check_717d784f77f3_7 e :=
  gap_iff check_717d784f77f3_7 e
example : tests check_717d784f77f3_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第四条（节选）　发展改革、经济和信息化、财政、人力资源和社会保障、农业、海洋与渔业、国有资产监管、科学技术等有关行政部门，应当按照各自职责，做好专利管理的相关工作。
依明示要求办理
-/
def check_c68baed0e66b_4 : Rule := ⟨"发展改革、经济和信息化、财政、人力资源和社会保障、农业、海洋与渔业、国有资产监管、科学技术等有关行政部门，", .instruction, "按照各自职责", "做好专利管理的相关工作"⟩
theorem rule_c68baed0e66b_4 (e : Evidence) :
    review check_c68baed0e66b_4 e = .missing ↔ gap check_c68baed0e66b_4 e :=
  gap_iff check_c68baed0e66b_4 e
example : tests check_c68baed0e66b_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第十八条（节选）　工程沿线市、县人民政府应当根据水污染防治需要，调整产业结构，
根据实际情况办理
-/
def check_16a55e2d1ea0_18 : Rule := ⟨"工程沿线市、县人民政府", .circumstance, "根据水污染防治需要", "调整产业结构"⟩
theorem rule_16a55e2d1ea0_18 (e : Evidence) :
    review check_16a55e2d1ea0_18 e = .missing ↔ gap check_16a55e2d1ea0_18 e :=
  gap_iff check_16a55e2d1ea0_18 e
example : tests check_16a55e2d1ea0_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第十二条（节选）　市、县教育、建设、国土资源、发展改革等有关部门，应当根据学校设置规划，合理确定学校布局，
依明示要求办理
-/
def check_97cce4475a5f_12 : Rule := ⟨"市、县教育、建设、国土资源、发展改革等有关部门，", .instruction, "根据学校设置规划", "合理确定学校布局"⟩
theorem rule_97cce4475a5f_12 (e : Evidence) :
    review check_97cce4475a5f_12 e = .missing ↔ gap check_97cce4475a5f_12 e :=
  gap_iff check_97cce4475a5f_12 e
example : tests check_97cce4475a5f_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第三十条（节选）　省、市、县人民政府应当根据本地实际情况，建立向本级人民代表大会常务委员会报告企业国有资产管理情况制度。
根据实际情况办理
-/
def check_67cfe99e8bb9_30 : Rule := ⟨"省、市、县人民政府", .circumstance, "根据本地实际情况", "建立向本级人民代表大会常务委员会报告企业国有资产管理情况制度"⟩
theorem rule_67cfe99e8bb9_30 (e : Evidence) :
    review check_67cfe99e8bb9_30 e = .missing ↔ gap check_67cfe99e8bb9_30 e :=
  gap_iff check_67cfe99e8bb9_30 e
example : tests check_67cfe99e8bb9_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第八条（节选）　省、市、县人民政府及其有关部门应当按照建立统一开放、竞争有序的市场体系要求，及时清理涉及市场准入和与企业生产经营活动相关的行政规范性文件。
依明示要求办理
-/
def check_53e4e1419acc_8 : Rule := ⟨"省、市、县人民政府及其有关部门", .instruction, "按照建立统一开放、竞争有序的市场体系要求", "及时清理涉及市场准入和与企业生产经营活动相关的行政规范性文件"⟩
theorem rule_53e4e1419acc_8 (e : Evidence) :
    review check_53e4e1419acc_8 e = .missing ↔ gap check_53e4e1419acc_8 e :=
  gap_iff check_53e4e1419acc_8 e
example : tests check_53e4e1419acc_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第四条（节选）　各级机关和有关部门、单位应当按照各自职责，共同做好优化营商环境工作。
依明示要求办理
-/
def check_40647c718fb4_4 : Rule := ⟨"各级机关和有关部门、单位", .instruction, "按照各自职责", "共同做好优化营商环境工作"⟩
theorem rule_40647c718fb4_4 (e : Evidence) :
    review check_40647c718fb4_4 e = .missing ↔ gap check_40647c718fb4_4 e :=
  gap_iff check_40647c718fb4_4 e
example : tests check_40647c718fb4_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第二十八条（节选）　省、市、县人民政府应当根据养老服务需求，促进兜底保障型、普惠支持型、完全市场型等不同类型养老机构发展，
根据实际情况办理
-/
def check_a83ad8cdf931_28 : Rule := ⟨"省、市、县人民政府", .circumstance, "根据养老服务需求", "促进兜底保障型、普惠支持型、完全市场型等不同类型养老机构发展"⟩
theorem rule_a83ad8cdf931_28 (e : Evidence) :
    review check_a83ad8cdf931_28 e = .missing ↔ gap check_a83ad8cdf931_28 e :=
  gap_iff check_a83ad8cdf931_28 e
example : tests check_a83ad8cdf931_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第十五条（节选）　发包方应当依照国家法律、法规和政策，维护承包方的合法权益；
依明示要求办理
-/
def check_77494c24e603_15 : Rule := ⟨"发包方", .instruction, "依照国家法律、法规和政策", "维护承包方的合法权益"⟩
theorem rule_77494c24e603_15 (e : Evidence) :
    review check_77494c24e603_15 e = .missing ↔ gap check_77494c24e603_15 e :=
  gap_iff check_77494c24e603_15 e
example : tests check_77494c24e603_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第十六条（节选）　承包方应当按照国家法律、法规和政策，维护集体经济利益，
依明示要求办理
-/
def check_77494c24e603_16 : Rule := ⟨"承包方", .instruction, "按照国家法律、法规和政策", "维护集体经济利益"⟩
theorem rule_77494c24e603_16 (e : Evidence) :
    review check_77494c24e603_16 e = .missing ↔ gap check_77494c24e603_16 e :=
  gap_iff check_77494c24e603_16 e
example : tests check_77494c24e603_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第三条（节选）　财政、税务、工商、公安、经济贸易等行政部门应当依据各自职责，做好劳动监督管理工作。
依明示要求办理
-/
def check_507fe8d4dca0_3 : Rule := ⟨"财政、税务、工商、公安、经济贸易等行政部门", .instruction, "依据各自职责", "做好劳动监督管理工作"⟩
theorem rule_507fe8d4dca0_3 (e : Evidence) :
    review check_507fe8d4dca0_3 e = .missing ↔ gap check_507fe8d4dca0_3 e :=
  gap_iff check_507fe8d4dca0_3 e
example : tests check_507fe8d4dca0_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第四条（节选）　公安、工商、文化、科技、环保、海关等部门，应当按照各自职责，共同做好化石保护的管理工作。
依明示要求办理
-/
def check_936531c486b1_4 : Rule := ⟨"公安、工商、文化、科技、环保、海关等部门，", .instruction, "按照各自职责", "共同做好化石保护的管理工作"⟩
theorem rule_936531c486b1_4 (e : Evidence) :
    review check_936531c486b1_4 e = .missing ↔ gap check_936531c486b1_4 e :=
  gap_iff check_936531c486b1_4 e
example : tests check_936531c486b1_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第二十七条（节选）　市、县人民政府应当按照产生者付费的原则，建立健全生活垃圾处理收费制度，
依明示要求办理
-/
def check_4ccffeecb6d9_27 : Rule := ⟨"市、县人民政府", .instruction, "按照产生者付费的原则", "建立健全生活垃圾处理收费制度"⟩
theorem rule_4ccffeecb6d9_27 (e : Evidence) :
    review check_4ccffeecb6d9_27 e = .missing ↔ gap check_4ccffeecb6d9_27 e :=
  gap_iff check_4ccffeecb6d9_27 e
example : tests check_4ccffeecb6d9_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第五十三条（节选）　邮政、市场监管等有关部门应当按照各自职责，加强对包装物使用的监督管理，
依明示要求办理
-/
def check_4ccffeecb6d9_53 : Rule := ⟨"邮政、市场监管等有关部门", .instruction, "按照各自职责", "加强对包装物使用的监督管理"⟩
theorem rule_4ccffeecb6d9_53 (e : Evidence) :
    review check_4ccffeecb6d9_53 e = .missing ↔ gap check_4ccffeecb6d9_53 e :=
  gap_iff check_4ccffeecb6d9_53 e
example : tests check_4ccffeecb6d9_53 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第六条（节选）　省、市、县人民政府及其有关部门应当按照规模适度的原则，推动供热行业规模化、集约化、跨地区经营，
依明示要求办理
-/
def check_0020b69fd860_6 : Rule := ⟨"省、市、县人民政府及其有关部门", .instruction, "按照规模适度的原则", "推动供热行业规模化、集约化、跨地区经营"⟩
theorem rule_0020b69fd860_6 (e : Evidence) :
    review check_0020b69fd860_6 e = .missing ↔ gap check_0020b69fd860_6 e :=
  gap_iff check_0020b69fd860_6 e
example : tests check_0020b69fd860_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第十二条（节选）　省、市、县人民政府应当按照国家有关要求，建立健全燃气应急储备制度，
依明示要求办理
-/
def check_94644be9d427_12 : Rule := ⟨"省、市、县人民政府", .instruction, "按照国家有关要求", "建立健全燃气应急储备制度"⟩
theorem rule_94644be9d427_12 (e : Evidence) :
    review check_94644be9d427_12 e = .missing ↔ gap check_94644be9d427_12 e :=
  gap_iff check_94644be9d427_12 e
example : tests check_94644be9d427_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第四十二条（节选）　燃气经营者应当按照有关安全生产的法律、法规和标准规范的规定，建立健全安全生产的规章制度，
依明示要求办理
-/
def check_94644be9d427_42 : Rule := ⟨"燃气经营者", .instruction, "按照有关安全生产的法律、法规和标准规范的规定", "建立健全安全生产的规章制度"⟩
theorem rule_94644be9d427_42 (e : Evidence) :
    review check_94644be9d427_42 e = .missing ↔ gap check_94644be9d427_42 e :=
  gap_iff check_94644be9d427_42 e
example : tests check_94644be9d427_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第二十一条（节选）　生态环境、水行政等部门和饮用水水源管理单位、供水单位，应当按照各自职责建立巡查制度，组织对水源保护区、准保护区及相关设施进行巡查，
依明示要求办理
-/
def check_0d76753d5ac8_21 : Rule := ⟨"生态环境、水行政等部门和饮用水水源管理单位、供水单位，", .instruction, "按照各自职责建立巡查制度", "组织对水源保护区、准保护区及相关设施进行巡查"⟩
theorem rule_0d76753d5ac8_21 (e : Evidence) :
    review check_0d76753d5ac8_21 e = .missing ↔ gap check_0d76753d5ac8_21 e :=
  gap_iff check_0d76753d5ac8_21 e
example : tests check_0d76753d5ac8_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第四条（节选）　其他有关部门和单位应当按照各自职责，依法做好大数据发展的相关工作。
依明示要求办理
-/
def check_7cf02a14d973_4 : Rule := ⟨"其他有关部门和单位", .instruction, "按照各自职责", "依法做好大数据发展的相关工作"⟩
theorem rule_7cf02a14d973_4 (e : Evidence) :
    review check_7cf02a14d973_4 e = .missing ↔ gap check_7cf02a14d973_4 e :=
  gap_iff check_7cf02a14d973_4 e
example : tests check_7cf02a14d973_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第六条（节选）　省、市、县人民政府应当按照立足长远、适度超前、科学规划、多轮驱动、注重效益的原则，编制新型基础设施建设规划，
依明示要求办理
-/
def check_7cf02a14d973_6 : Rule := ⟨"省、市、县人民政府", .instruction, "按照立足长远、适度超前、科学规划、多轮驱动、注重效益的原则", "编制新型基础设施建设规划"⟩
theorem rule_7cf02a14d973_6 (e : Evidence) :
    review check_7cf02a14d973_6 e = .missing ↔ gap check_7cf02a14d973_6 e :=
  gap_iff check_7cf02a14d973_6 e
example : tests check_7cf02a14d973_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第三十条（节选）　省、市人民政府应当按照建立全国统一的产权保护、市场准入和公平竞争等制度要求，加快培育数据要素市场，
依明示要求办理
-/
def check_7cf02a14d973_30 : Rule := ⟨"省、市人民政府", .instruction, "按照建立全国统一的产权保护、市场准入和公平竞争等制度要求", "加快培育数据要素市场"⟩
theorem rule_7cf02a14d973_30 (e : Evidence) :
    review check_7cf02a14d973_30 e = .missing ↔ gap check_7cf02a14d973_30 e :=
  gap_iff check_7cf02a14d973_30 e
example : tests check_7cf02a14d973_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第三十九条（节选）　省、市、县人民政府及其有关部门应当按照数据分类分级保护制度，确定本地区、本部门以及相关行业、领域的重要数据具体目录，
依明示要求办理
-/
def check_7cf02a14d973_39 : Rule := ⟨"省、市、县人民政府及其有关部门", .instruction, "按照数据分类分级保护制度", "确定本地区、本部门以及相关行业、领域的重要数据具体目录"⟩
theorem rule_7cf02a14d973_39 (e : Evidence) :
    review check_7cf02a14d973_39 e = .missing ↔ gap check_7cf02a14d973_39 e :=
  gap_iff check_7cf02a14d973_39 e
example : tests check_7cf02a14d973_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第八条（节选）　省、市、县人民政府应当根据本行政区域环境资源承载能力，合理确定重点产业和能源结构，
根据实际情况办理
-/
def check_c35d5f74b45e_8 : Rule := ⟨"省、市、县人民政府", .circumstance, "根据本行政区域环境资源承载能力", "合理确定重点产业和能源结构"⟩
theorem rule_c35d5f74b45e_8 (e : Evidence) :
    review check_c35d5f74b45e_8 e = .missing ↔ gap check_c35d5f74b45e_8 e :=
  gap_iff check_c35d5f74b45e_8 e
example : tests check_c35d5f74b45e_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第十五条（节选）　向大气排放污染物的单位，应当按照国家和省有关规定，设置大气污染物排放口及其标志。
依明示要求办理
-/
def check_c35d5f74b45e_15 : Rule := ⟨"向大气排放污染物的单位，", .instruction, "按照国家和省有关规定", "设置大气污染物排放口及其标志"⟩
theorem rule_c35d5f74b45e_15 (e : Evidence) :
    review check_c35d5f74b45e_15 e = .missing ↔ gap check_c35d5f74b45e_15 e :=
  gap_iff check_c35d5f74b45e_15 e
example : tests check_c35d5f74b45e_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第二十七条（节选）　市、县人民政府应当根据区域煤炭消费总量控制目标，制定本地区煤炭消费总量控制计划并组织实施。
根据实际情况办理
-/
def check_c35d5f74b45e_27 : Rule := ⟨"市、县人民政府", .circumstance, "根据区域煤炭消费总量控制目标", "制定本地区煤炭消费总量控制计划并组织实施"⟩
theorem rule_c35d5f74b45e_27 (e : Evidence) :
    review check_c35d5f74b45e_27 e = .missing ↔ gap check_c35d5f74b45e_27 e :=
  gap_iff check_c35d5f74b45e_27 e
example : tests check_c35d5f74b45e_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第四十五条（节选）　矿产资源开采、加工企业应当按照国家和省有关规定，实施矿山生态环境保护与恢复治理，
依明示要求办理
-/
def check_c35d5f74b45e_45 : Rule := ⟨"矿产资源开采、加工企业", .instruction, "按照国家和省有关规定", "实施矿山生态环境保护与恢复治理"⟩
theorem rule_c35d5f74b45e_45 (e : Evidence) :
    review check_c35d5f74b45e_45 e = .missing ↔ gap check_c35d5f74b45e_45 e :=
  gap_iff check_c35d5f74b45e_45 e
example : tests check_c35d5f74b45e_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第二十三条（节选）　幼儿园应当按照保育与教育相结合的原则，实施德、智、体、美等方面全面发展的教育；
依明示要求办理
-/
def check_c9f258317277_23 : Rule := ⟨"幼儿园", .instruction, "按照保育与教育相结合的原则", "实施德、智、体、美等方面全面发展的教育"⟩
theorem rule_c9f258317277_23 (e : Evidence) :
    review check_c9f258317277_23 e = .missing ↔ gap check_c9f258317277_23 e :=
  gap_iff check_c9f258317277_23 e
example : tests check_c9f258317277_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第三十四条（节选）　市、县人民政府应当根据本地区实际需要，完善公办幼儿园布局，
根据实际情况办理
-/
def check_c9f258317277_34 : Rule := ⟨"市、县人民政府", .circumstance, "根据本地区实际需要", "完善公办幼儿园布局"⟩
theorem rule_c9f258317277_34 (e : Evidence) :
    review check_c9f258317277_34 e = .missing ↔ gap check_c9f258317277_34 e :=
  gap_iff check_c9f258317277_34 e
example : tests check_c9f258317277_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第四十二条（节选）　学校未尽职责而发生的人身伤害事故，应当按照国家有关规定，承担相应的赔偿责任。
依明示要求办理
-/
def check_343cf70ce6f5_42 : Rule := ⟨"学校未尽职责而发生的人身伤害事故，", .instruction, "按照国家有关规定", "承担相应的赔偿责任"⟩
theorem rule_343cf70ce6f5_42 (e : Evidence) :
    review check_343cf70ce6f5_42 e = .missing ↔ gap check_343cf70ce6f5_42 e :=
  gap_iff check_343cf70ce6f5_42 e
example : tests check_343cf70ce6f5_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第六条（节选）　省、市、县人民政府应当根据国民经济和社会发展规划制定安全生产规划，建立和完善安全生产责任制度和考核制度，
依明示要求办理
-/
def check_bc112a34703f_6 : Rule := ⟨"省、市、县人民政府", .instruction, "根据国民经济和社会发展规划制定安全生产规划", "建立和完善安全生产责任制度和考核制度"⟩
theorem rule_bc112a34703f_6 (e : Evidence) :
    review check_bc112a34703f_6 e = .missing ↔ gap check_bc112a34703f_6 e :=
  gap_iff check_bc112a34703f_6 e
example : tests check_bc112a34703f_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第十二条（节选）　商业性银行、政策性银行应当根据国家产业政策和运作要求，保证上级银行下达的科技开发专项贷款规模足额落实，
依明示要求办理
-/
def check_41c39ffe8a20_12 : Rule := ⟨"商业性银行、政策性银行", .instruction, "根据国家产业政策和运作要求", "保证上级银行下达的科技开发专项贷款规模足额落实"⟩
theorem rule_41c39ffe8a20_12 (e : Evidence) :
    review check_41c39ffe8a20_12 e = .missing ↔ gap check_41c39ffe8a20_12 e :=
  gap_iff check_41c39ffe8a20_12 e
example : tests check_41c39ffe8a20_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第十六条（节选）　县级以上农业农村、林业草原等行政主管部门和乡（镇）人民政府应当根据需要，建立农村土地承包经营权流转信息库，
根据实际情况办理
-/
def check_06a8b8388e5b_16 : Rule := ⟨"县级以上农业农村、林业草原等行政主管部门和乡（镇）人民政府", .circumstance, "根据需要", "建立农村土地承包经营权流转信息库"⟩
theorem rule_06a8b8388e5b_16 (e : Evidence) :
    review check_06a8b8388e5b_16 e = .missing ↔ gap check_06a8b8388e5b_16 e :=
  gap_iff check_06a8b8388e5b_16 e
example : tests check_06a8b8388e5b_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第十条（节选）　城市、县、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_13dc0411ae5a_10 : Rule := ⟨"城市、县、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_13dc0411ae5a_10 (e : Evidence) :
    review check_13dc0411ae5a_10 e = .missing ↔ gap check_13dc0411ae5a_10 e :=
  gap_iff check_13dc0411ae5a_10 e
example : tests check_13dc0411ae5a_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第二十四条（节选）　省、市、县人民政府应当按照重点保障和特殊扶助相结合的要求，建立分类施保、覆盖城乡的残疾人生活保障救助机制，
依明示要求办理
-/
def check_2bc7a145b9b5_24 : Rule := ⟨"省、市、县人民政府", .instruction, "按照重点保障和特殊扶助相结合的要求", "建立分类施保、覆盖城乡的残疾人生活保障救助机制"⟩
theorem rule_2bc7a145b9b5_24 (e : Evidence) :
    review check_2bc7a145b9b5_24 e = .missing ↔ gap check_2bc7a145b9b5_24 e :=
  gap_iff check_2bc7a145b9b5_24 e
example : tests check_2bc7a145b9b5_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第十三条（节选）　其他部门所属的气象台站和有关单位，应当根据有关气象主管机构的要求，及时提供预报气象灾害所需的气象探测信息和水情、雪情、旱情、风暴潮、气象灾情等信息。
依明示要求办理
-/
def check_65e28550e7d9_13 : Rule := ⟨"其他部门所属的气象台站和有关单位，", .instruction, "根据有关气象主管机构的要求", "及时提供预报气象灾害所需的气象探测信息和水情、雪情、旱情、风暴潮、气象灾情等信息"⟩
theorem rule_65e28550e7d9_13 (e : Evidence) :
    review check_65e28550e7d9_13 e = .missing ↔ gap check_65e28550e7d9_13 e :=
  gap_iff check_65e28550e7d9_13 e
example : tests check_65e28550e7d9_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第四条（节选）　省发改、科技、商务和农业等主管部门应当按照职责分工，负责开发区的审查、统筹、协调、指导、服务、监督工作。
依明示要求办理
-/
def check_520b224087ac_4 : Rule := ⟨"省发改、科技、商务和农业等主管部门", .instruction, "按照职责分工", "负责开发区的审查、统筹、协调、指导、服务、监督工作"⟩
theorem rule_520b224087ac_4 (e : Evidence) :
    review check_520b224087ac_4 e = .missing ↔ gap check_520b224087ac_4 e :=
  gap_iff check_520b224087ac_4 e
example : tests check_520b224087ac_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第十三条（节选）　开发区应当根据省、市开发区发展规划，编制本开发区发展规划，
依明示要求办理
-/
def check_520b224087ac_13 : Rule := ⟨"开发区", .instruction, "根据省、市开发区发展规划", "编制本开发区发展规划"⟩
theorem rule_520b224087ac_13 (e : Evidence) :
    review check_520b224087ac_13 e = .missing ↔ gap check_520b224087ac_13 e :=
  gap_iff check_520b224087ac_13 e
example : tests check_520b224087ac_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第三十三条（节选）　开发区应当根据国家和省相关规定，制定人才培养和高层次人才引进使用的具体政策，
依明示要求办理
-/
def check_520b224087ac_33 : Rule := ⟨"开发区", .instruction, "根据国家和省相关规定", "制定人才培养和高层次人才引进使用的具体政策"⟩
theorem rule_520b224087ac_33 (e : Evidence) :
    review check_520b224087ac_33 e = .missing ↔ gap check_520b224087ac_33 e :=
  gap_iff check_520b224087ac_33 e
example : tests check_520b224087ac_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第三十五条（节选）　松科植物经营者、管理者应当按照相关技术要求，开展松材线虫病媒介昆虫防治，
依明示要求办理
-/
def check_a57b32c2d1d4_35 : Rule := ⟨"松科植物经营者、管理者", .instruction, "按照相关技术要求", "开展松材线虫病媒介昆虫防治"⟩
theorem rule_a57b32c2d1d4_35 (e : Evidence) :
    review check_a57b32c2d1d4_35 e = .missing ↔ gap check_a57b32c2d1d4_35 e :=
  gap_iff check_a57b32c2d1d4_35 e
example : tests check_a57b32c2d1d4_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第七条（节选）　县级以上林业行政主管部门应当根据本地区林木种子发展规划和林木良种选育、生产能力制定和组织实施林木良种推广计划，建立林木良种示范基地；
依明示要求办理
-/
def check_ad0f5e45c51b_7 : Rule := ⟨"县级以上林业行政主管部门", .instruction, "根据本地区林木种子发展规划和林木良种选育、生产能力制定和组织实施林木良种推广计划", "建立林木良种示范基地"⟩
theorem rule_ad0f5e45c51b_7 (e : Evidence) :
    review check_ad0f5e45c51b_7 e = .missing ↔ gap check_ad0f5e45c51b_7 e :=
  gap_iff check_ad0f5e45c51b_7 e
example : tests check_ad0f5e45c51b_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第六条（节选）　省、市、县人民政府应当根据本级气象灾害防御规划和本行政区域的实际情况，组织气象主管机构和有关部门依法制定气象灾害应急预案，
根据实际情况办理
-/
def check_bb2b6795256d_6 : Rule := ⟨"省、市、县人民政府", .circumstance, "根据本级气象灾害防御规划和本行政区域的实际情况", "组织气象主管机构和有关部门依法制定气象灾害应急预案"⟩
theorem rule_bb2b6795256d_6 (e : Evidence) :
    review check_bb2b6795256d_6 e = .missing ↔ gap check_bb2b6795256d_6 e :=
  gap_iff check_bb2b6795256d_6 e
example : tests check_bb2b6795256d_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第十六条（节选）　省、市、县人民政府应当根据气象灾害防御的需要，加强大型农业园区、示范区气象观测站网建设，
根据实际情况办理
-/
def check_bb2b6795256d_16 : Rule := ⟨"省、市、县人民政府", .circumstance, "根据气象灾害防御的需要", "加强大型农业园区、示范区气象观测站网建设"⟩
theorem rule_bb2b6795256d_16 (e : Evidence) :
    review check_bb2b6795256d_16 e = .missing ↔ gap check_bb2b6795256d_16 e :=
  gap_iff check_bb2b6795256d_16 e
example : tests check_bb2b6795256d_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第二十二条（节选）　省、市、县人民政府应当根据气象主管机构所属气象台站提供的气象灾害监测、预报、预警信息以及气象灾害的严重性、紧急程度和灾情变化情况，及时作出启动相应级别应急预案的决定，
根据实际情况办理
-/
def check_bb2b6795256d_22 : Rule := ⟨"省、市、县人民政府", .circumstance, "根据气象主管机构所属气象台站提供的气象灾害监测、预报、预警信息以及气象灾害的严重性、紧急程度和灾情变化情况", "及时作出启动相应级别应急预案的决定"⟩
theorem rule_bb2b6795256d_22 (e : Evidence) :
    review check_bb2b6795256d_22 e = .missing ↔ gap check_bb2b6795256d_22 e :=
  gap_iff check_bb2b6795256d_22 e
example : tests check_bb2b6795256d_22 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第八条（节选）　省、市、县人民政府应当依据水土流失调查结果、上一级水土流失重点预防区和重点治理区的划定结果，及时组织水行政主管部门和其他有关部门，
根据实际情况办理
-/
def check_f7223c0aa50d_8 : Rule := ⟨"省、市、县人民政府", .circumstance, "依据水土流失调查结果、上一级水土流失重点预防区和重点治理区的划定结果", "及时组织水行政主管部门和其他有关部门"⟩
theorem rule_f7223c0aa50d_8 (e : Evidence) :
    review check_f7223c0aa50d_8 e = .missing ↔ gap check_f7223c0aa50d_8 e :=
  gap_iff check_f7223c0aa50d_8 e
example : tests check_f7223c0aa50d_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第二十三条（节选）　省、市、县人民政府及其有关部门应当依据水污染防治规划、城镇污水处理及再生利用设施建设规划，坚持雨污分流、泥水并治的原则，
依明示要求办理
-/
def check_759fe2726129_23 : Rule := ⟨"省、市、县人民政府及其有关部门", .instruction, "依据水污染防治规划、城镇污水处理及再生利用设施建设规划", "坚持雨污分流、泥水并治的原则"⟩
theorem rule_759fe2726129_23 (e : Evidence) :
    review check_759fe2726129_23 e = .missing ↔ gap check_759fe2726129_23 e :=
  gap_iff check_759fe2726129_23 e
example : tests check_759fe2726129_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第二十七条（节选）　市、县人民政府及有关企业事业单位应当根据道路交通、降雪量等情况，组织制定融雪剂使用标准和方案，
根据实际情况办理
-/
def check_759fe2726129_27 : Rule := ⟨"市、县人民政府及有关企业事业单位", .circumstance, "根据道路交通、降雪量等情况", "组织制定融雪剂使用标准和方案"⟩
theorem rule_759fe2726129_27 (e : Evidence) :
    review check_759fe2726129_27 e = .missing ↔ gap check_759fe2726129_27 e :=
  gap_iff check_759fe2726129_27 e
example : tests check_759fe2726129_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第二十九条（节选）　省、市、县人民政府应当根据水环境质量改善和水污染防治等要求，科学确定畜禽养殖品种、规模和总量，
依明示要求办理
-/
def check_759fe2726129_29 : Rule := ⟨"省、市、县人民政府", .instruction, "根据水环境质量改善和水污染防治等要求", "科学确定畜禽养殖品种、规模和总量"⟩
theorem rule_759fe2726129_29 (e : Evidence) :
    review check_759fe2726129_29 e = .missing ↔ gap check_759fe2726129_29 e :=
  gap_iff check_759fe2726129_29 e
example : tests check_759fe2726129_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第十六条（节选）　省、市、县人民政府应当根据河湖管理权限，组织相关部门按照一河一策、一湖一策的原则编制本行政区河湖管理、保护和治理规划、方案，
依明示要求办理
-/
def check_a4039624d036_16 : Rule := ⟨"省、市、县人民政府", .instruction, "根据河湖管理权限", "组织相关部门按照一河一策、一湖一策的原则编制本行政区河湖管理、保护和治理规划、方案"⟩
theorem rule_a4039624d036_16 (e : Evidence) :
    review check_a4039624d036_16 e = .missing ↔ gap check_a4039624d036_16 e :=
  gap_iff check_a4039624d036_16 e
example : tests check_a4039624d036_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第九条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当按照谁主管谁负责的原则，坚持法治思维，
依明示要求办理
-/
def check_5723ff26baf8_9 : Rule := ⟨"国家机关、人民团体、企业事业单位和其他社会组织", .instruction, "按照谁主管谁负责的原则", "坚持法治思维"⟩
theorem rule_5723ff26baf8_9 (e : Evidence) :
    review check_5723ff26baf8_9 e = .missing ↔ gap check_5723ff26baf8_9 e :=
  gap_iff check_5723ff26baf8_9 e
example : tests check_5723ff26baf8_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第三十二条（节选）　省、市、县人民政府应当根据国家和省鼓励支持企业创新发展的规定，制定财政、金融、科技、人才等方面的激励措施，
依明示要求办理
-/
def check_fa85c2912a87_32 : Rule := ⟨"省、市、县人民政府", .instruction, "根据国家和省鼓励支持企业创新发展的规定", "制定财政、金融、科技、人才等方面的激励措施"⟩
theorem rule_fa85c2912a87_32 (e : Evidence) :
    review check_fa85c2912a87_32 e = .missing ↔ gap check_fa85c2912a87_32 e :=
  gap_iff check_fa85c2912a87_32 e
example : tests check_fa85c2912a87_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第四条（节选）　公安、工业和信息化、应急管理等部门应当按照职责分工，做好海洋渔业船舶安全管理相关工作。
依明示要求办理
-/
def check_5b40b9fb44f8_4 : Rule := ⟨"公安、工业和信息化、应急管理等部门", .instruction, "按照职责分工", "做好海洋渔业船舶安全管理相关工作"⟩
theorem rule_5b40b9fb44f8_4 (e : Evidence) :
    review check_5b40b9fb44f8_4 e = .missing ↔ gap check_5b40b9fb44f8_4 e :=
  gap_iff check_5b40b9fb44f8_4 e
example : tests check_5b40b9fb44f8_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第二十三条（节选）　市、县人民政府应当结合当地生活饮用水供水状况，组织编制输供水管网建设和改造规划，
结合特定情况办理
-/
def check_cbdfd8f27e8b_23 : Rule := ⟨"市、县人民政府", .consider, "结合当地生活饮用水供水状况", "组织编制输供水管网建设和改造规划"⟩
theorem rule_cbdfd8f27e8b_23 (e : Evidence) :
    review check_cbdfd8f27e8b_23 e = .missing ↔ gap check_cbdfd8f27e8b_23 e :=
  gap_iff check_cbdfd8f27e8b_23 e
example : tests check_cbdfd8f27e8b_23 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第二十三条（节选）　县以上工业和信息化、发展改革、公安、财政、国土资源、环保、住房城乡建设、交通、林业、商务、税务、工商、金融等行政管理部门，应当按照各自职责，做好电信设施建设和保护的相关工作。
依明示要求办理
-/
def check_d7c453eee350_23 : Rule := ⟨"县以上工业和信息化、发展改革、公安、财政、国土资源、环保、住房城乡建设、交通、林业、商务、税务、工商、金融等行政管理部门，", .instruction, "按照各自职责", "做好电信设施建设和保护的相关工作"⟩
theorem rule_d7c453eee350_23 (e : Evidence) :
    review check_d7c453eee350_23 e = .missing ↔ gap check_d7c453eee350_23 e :=
  gap_iff check_d7c453eee350_23 e
example : tests check_d7c453eee350_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第九条（节选）　新建电力设施建设项目取得建设项目规划选址意见后，市、县人民政府相关部门应当根据建设项目规划选址意见和电力设施保护范围的要求，依法划定电力设施保护范围，
依明示要求办理
-/
def check_28c7987d7db7_9 : Rule := ⟨"新建电力设施建设项目取得建设项目规划选址意见后，市、县人民政府相关部门", .instruction, "根据建设项目规划选址意见和电力设施保护范围的要求", "依法划定电力设施保护范围"⟩
theorem rule_28c7987d7db7_9 (e : Evidence) :
    review check_28c7987d7db7_9 e = .missing ↔ gap check_28c7987d7db7_9 e :=
  gap_iff check_28c7987d7db7_9 e
example : tests check_28c7987d7db7_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第二十七条（节选）　市、县人民政府有关部门应当按照简化、便民的原则，及时办理相关手续。
依明示要求办理
-/
def check_e5f1bc90fe6c_27 : Rule := ⟨"市、县人民政府有关部门", .instruction, "按照简化、便民的原则", "及时办理相关手续"⟩
theorem rule_e5f1bc90fe6c_27 (e : Evidence) :
    review check_e5f1bc90fe6c_27 e = .missing ↔ gap check_e5f1bc90fe6c_27 e :=
  gap_iff check_e5f1bc90fe6c_27 e
example : tests check_e5f1bc90fe6c_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第八条（节选）　省、市、县人民政府应当根据本地区实际情况，制定畜禽产品无害化处理建设规划，
根据实际情况办理
-/
def check_95a90ad40c50_8 : Rule := ⟨"省、市、县人民政府", .circumstance, "根据本地区实际情况", "制定畜禽产品无害化处理建设规划"⟩
theorem rule_95a90ad40c50_8 (e : Evidence) :
    review check_95a90ad40c50_8 e = .missing ↔ gap check_95a90ad40c50_8 e :=
  gap_iff check_95a90ad40c50_8 e
example : tests check_95a90ad40c50_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第二十七条（节选）　畜牧兽医主管部门应当根据畜禽产品质量安全需要，制定并组织实施畜禽产品质量安全抽样检测计划，
根据实际情况办理
-/
def check_95a90ad40c50_27 : Rule := ⟨"畜牧兽医主管部门", .circumstance, "根据畜禽产品质量安全需要", "制定并组织实施畜禽产品质量安全抽样检测计划"⟩
theorem rule_95a90ad40c50_27 (e : Evidence) :
    review check_95a90ad40c50_27 e = .missing ↔ gap check_95a90ad40c50_27 e :=
  gap_iff check_95a90ad40c50_27 e
example : tests check_95a90ad40c50_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第十条（节选）　省、市、县人民政府及其部门应当按照国家和省有关规定，健全重大决策风险评估机制，
依明示要求办理
-/
def check_6eb7027b236e_10 : Rule := ⟨"省、市、县人民政府及其部门", .instruction, "按照国家和省有关规定", "健全重大决策风险评估机制"⟩
theorem rule_6eb7027b236e_10 (e : Evidence) :
    review check_6eb7027b236e_10 e = .missing ↔ gap check_6eb7027b236e_10 e :=
  gap_iff check_6eb7027b236e_10 e
example : tests check_6eb7027b236e_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）人民政府应当根据本地矿产资源特点和实际需要，组织制定相关规划、建立协调机制、严格规范管理。
根据实际情况办理
-/
def check_df5549b40c7b_4 : Rule := ⟨"省、市、县（含县级市、区，下同）人民政府", .circumstance, "根据本地矿产资源特点和实际需要", "组织制定相关规划、建立协调机制、严格规范管理"⟩
theorem rule_df5549b40c7b_4 (e : Evidence) :
    review check_df5549b40c7b_4 e = .missing ↔ gap check_df5549b40c7b_4 e :=
  gap_iff check_df5549b40c7b_4 e
example : tests check_df5549b40c7b_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第二十一条（节选）　乡镇人民政府、街道办事处和其他机关、企业事业单位应当结合实际，组织开展应急演练和应急知识普及活动。
结合特定情况办理
-/
def check_d8ce8b1f2201_21 : Rule := ⟨"乡镇人民政府、街道办事处和其他机关、企业事业单位", .consider, "结合实际", "组织开展应急演练和应急知识普及活动"⟩
theorem rule_d8ce8b1f2201_21 (e : Evidence) :
    review check_d8ce8b1f2201_21 e = .missing ↔ gap check_d8ce8b1f2201_21 e :=
  gap_iff check_d8ce8b1f2201_21 e
example : tests check_d8ce8b1f2201_21 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第二十四条（节选）　省、市、县人民政府应当根据国家统一要求，建立综合应急平台，
依明示要求办理
-/
def check_d8ce8b1f2201_24 : Rule := ⟨"省、市、县人民政府", .instruction, "根据国家统一要求", "建立综合应急平台"⟩
theorem rule_d8ce8b1f2201_24 (e : Evidence) :
    review check_d8ce8b1f2201_24 e = .missing ↔ gap check_d8ce8b1f2201_24 e :=
  gap_iff check_d8ce8b1f2201_24 e
example : tests check_d8ce8b1f2201_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第三十九条（节选）　省、市、县人民政府应当根据本地区的实际情况和老年人的特殊需要，逐步完善优待政策，
根据实际情况办理
-/
def check_02b3454c6206_39 : Rule := ⟨"省、市、县人民政府", .circumstance, "根据本地区的实际情况和老年人的特殊需要", "逐步完善优待政策"⟩
theorem rule_02b3454c6206_39 (e : Evidence) :
    review check_02b3454c6206_39 e = .missing ↔ gap check_02b3454c6206_39 e :=
  gap_iff check_02b3454c6206_39 e
example : tests check_02b3454c6206_39 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第四十六条（节选）　市、县人民政府及其住房城乡建设等有关部门应当按照国家无障碍设施工程建设标准，实施居住区缘石坡道、轮椅坡道、人行通道，
依明示要求办理
-/
def check_02b3454c6206_46 : Rule := ⟨"市、县人民政府及其住房城乡建设等有关部门", .instruction, "按照国家无障碍设施工程建设标准", "实施居住区缘石坡道、轮椅坡道、人行通道"⟩
theorem rule_02b3454c6206_46 (e : Evidence) :
    review check_02b3454c6206_46 e = .missing ↔ gap check_02b3454c6206_46 e :=
  gap_iff check_02b3454c6206_46 e
example : tests check_02b3454c6206_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第十条（节选）　省教育、人力资源社会保障行政部门应当按照国家关于职业学校课程和教材建设与管理相关规定以及专业教学标准、课程标准等教育教学相关标准，做好职业学校课程和教材建设的统筹指导、规划建设和监督管理，
依明示要求办理
-/
def check_b0b24fbeb586_10 : Rule := ⟨"省教育、人力资源社会保障行政部门", .instruction, "按照国家关于职业学校课程和教材建设与管理相关规定以及专业教学标准、课程标准等教育教学相关标准", "做好职业学校课程和教材建设的统筹指导、规划建设和监督管理"⟩
theorem rule_b0b24fbeb586_10 (e : Evidence) :
    review check_b0b24fbeb586_10 e = .missing ↔ gap check_b0b24fbeb586_10 e :=
  gap_iff check_b0b24fbeb586_10 e
example : tests check_b0b24fbeb586_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第三十八条（节选）　教育、人力资源社会保障行政部门应当按照国家关于各级各类学校教育与职业培训学分、资历以及其他学习成果认证、积累和转换的有关规定，推动学习成果可追溯、可查询、可转换，
依明示要求办理
-/
def check_b0b24fbeb586_38 : Rule := ⟨"教育、人力资源社会保障行政部门", .instruction, "按照国家关于各级各类学校教育与职业培训学分、资历以及其他学习成果认证、积累和转换的有关规定", "推动学习成果可追溯、可查询、可转换"⟩
theorem rule_b0b24fbeb586_38 (e : Evidence) :
    review check_b0b24fbeb586_38 e = .missing ↔ gap check_b0b24fbeb586_38 e :=
  gap_iff check_b0b24fbeb586_38 e
example : tests check_b0b24fbeb586_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第十五条（节选）　省、市、县人民政府应当根据本行政区域水资源条件，优化农业生产布局，
根据实际情况办理
-/
def check_cb89febb3c18_15 : Rule := ⟨"省、市、县人民政府", .circumstance, "根据本行政区域水资源条件", "优化农业生产布局"⟩
theorem rule_cb89febb3c18_15 (e : Evidence) :
    review check_cb89febb3c18_15 e = .missing ↔ gap check_cb89febb3c18_15 e :=
  gap_iff check_cb89febb3c18_15 e
example : tests check_cb89febb3c18_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第十三条（节选）　省、市人民政府发展和改革部门和县级人民政府主管节能工作部门应当根据重点用能单位分级管理规定，加强对重点用能单位的管理，
依明示要求办理
-/
def check_4aae65160395_13 : Rule := ⟨"省、市人民政府发展和改革部门和县级人民政府主管节能工作部门", .instruction, "根据重点用能单位分级管理规定", "加强对重点用能单位的管理"⟩
theorem rule_4aae65160395_13 (e : Evidence) :
    review check_4aae65160395_13 e = .missing ↔ gap check_4aae65160395_13 e :=
  gap_iff check_4aae65160395_13 e
example : tests check_4aae65160395_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第五条（节选）　省、市、县人民政府及其行政审批部门、行业主管部门应当按照各自职责，加强中介服务的监督检查，
依明示要求办理
-/
def check_01a393f85d34_5 : Rule := ⟨"省、市、县人民政府及其行政审批部门、行业主管部门", .instruction, "按照各自职责", "加强中介服务的监督检查"⟩
theorem rule_01a393f85d34_5 (e : Evidence) :
    review check_01a393f85d34_5 e = .missing ↔ gap check_01a393f85d34_5 e :=
  gap_iff check_01a393f85d34_5 e
example : tests check_01a393f85d34_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第九条（节选）　信息系统运营、使用单位应当按照国家信息系统安全等级保护的有关技术规范，建立安全管理制度，
依明示要求办理
-/
def check_f66d40c6aacc_9 : Rule := ⟨"信息系统运营、使用单位", .instruction, "按照国家信息系统安全等级保护的有关技术规范", "建立安全管理制度"⟩
theorem rule_f66d40c6aacc_9 (e : Evidence) :
    review check_f66d40c6aacc_9 e = .missing ↔ gap check_f66d40c6aacc_9 e :=
  gap_iff check_f66d40c6aacc_9 e
example : tests check_f66d40c6aacc_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第八条（节选）　省及铁路沿线市、县人民政府及其有关部门、铁路监督管理部门、铁路运输企业应当按照各自职责，落实护路联防责任制，
依明示要求办理
-/
def check_6c13638bc8ac_8 : Rule := ⟨"省及铁路沿线市、县人民政府及其有关部门、铁路监督管理部门、铁路运输企业", .instruction, "按照各自职责", "落实护路联防责任制"⟩
theorem rule_6c13638bc8ac_8 (e : Evidence) :
    review check_6c13638bc8ac_8 e = .missing ↔ gap check_6c13638bc8ac_8 e :=
  gap_iff check_6c13638bc8ac_8 e
example : tests check_6c13638bc8ac_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第十三条（节选）　省、市、县文化主管部门应当根据专家评审意见和公示结果，拟订本级代表性项目名录，
根据实际情况办理
-/
def check_2465e5b3a339_13 : Rule := ⟨"省、市、县文化主管部门", .circumstance, "根据专家评审意见和公示结果", "拟订本级代表性项目名录"⟩
theorem rule_2465e5b3a339_13 (e : Evidence) :
    review check_2465e5b3a339_13 e = .missing ↔ gap check_2465e5b3a339_13 e :=
  gap_iff check_2465e5b3a339_13 e
example : tests check_2465e5b3a339_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第三条（节选）　属于集体所有的风景名胜资源，必须按照国家有关规定，统一进行保护和管理。
依明示要求办理
-/
def check_0fb4fa168b77_3 : Rule := ⟨"属于集体所有的风景名胜资源，", .instruction, "按照国家有关规定", "统一进行保护和管理"⟩
theorem rule_0fb4fa168b77_3 (e : Evidence) :
    review check_0fb4fa168b77_3 e = .missing ↔ gap check_0fb4fa168b77_3 e :=
  gap_iff check_0fb4fa168b77_3 e
example : tests check_0fb4fa168b77_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
