import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第三条（节选）　本市对北京中轴线及其环境实行整体保护，保护对象包括：（一）由钟鼓楼、万宁桥、景山、故宫、太庙、社稷坛、端门、天安门、外金水桥、天安门广场及建筑群、正阳门、天坛、先农坛、中轴线南段道路遗存、永定门共同构成的建筑与遗址组合体；（二）以北京中轴线为骨架对称展开的历史城廓、历史街巷、城市标志物或者标志性建筑群；
列举前两项归类核对
-/
def check_b7cac74d8305_3 : Rule :=
  ⟨"本市对北京中轴线及其环境实行整体保护，保护对象包括", .member, "由钟鼓楼、万宁桥、景山、故宫、太庙、社稷坛、端门、天安门、外金水桥、天安门广场及建筑群、正阳门、天坛、先农坛、中轴线南段道路遗存、永定门共同构成的建筑与遗址组合体", "以北京中轴线为骨架对称展开的历史城廓、历史街巷、城市标志物或者标志性建筑群"⟩
theorem rule_b7cac74d8305_3 (e : Evidence) (i : Position) :
    review check_b7cac74d8305_3 e i = .listed ↔
    e.applies check_b7cac74d8305_3 i (words check_b7cac74d8305_3 i) = .yes ∧
    e.fact check_b7cac74d8305_3 i (words check_b7cac74d8305_3 i) = .yes :=
  positive_iff check_b7cac74d8305_3 e i
example : tests check_b7cac74d8305_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第九条（节选）　乡联社、村合作社的集体资产包括：（一）乡联社、村合作社集体所有的土地、山场、森林、草原、水面等自然资源；（二）乡联社、村合作社投资形成的建筑物、构筑物、机械、设备、产畜、役畜、林木和农田水利设施等；
列举前两项归类核对
-/
def check_e89f1cef2b5d_9 : Rule :=
  ⟨"乡联社、村合作社的集体资产包括", .member, "乡联社、村合作社集体所有的土地、山场、森林、草原、水面等自然资源", "乡联社、村合作社投资形成的建筑物、构筑物、机械、设备、产畜、役畜、林木和农田水利设施等"⟩
theorem rule_e89f1cef2b5d_9 (e : Evidence) (i : Position) :
    review check_e89f1cef2b5d_9 e i = .listed ↔
    e.applies check_e89f1cef2b5d_9 i (words check_e89f1cef2b5d_9 i) = .yes ∧
    e.fact check_e89f1cef2b5d_9 i (words check_e89f1cef2b5d_9 i) = .yes :=
  positive_iff check_e89f1cef2b5d_9 e i
example : tests check_e89f1cef2b5d_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第十九条（节选）　乡联社、村合作社管理委员会负责集体资产的管理工作，主要职责是：（一）组织实施社员大会或者社员代表大会关于集体资产管理的决定，保障集体资产保值增值；（二）依法制定、执行集体资产管理制度；
列举前两项归类核对
-/
def check_e89f1cef2b5d_19 : Rule :=
  ⟨"乡联社、村合作社管理委员会负责集体资产的管理工作，主要职责是", .member, "组织实施社员大会或者社员代表大会关于集体资产管理的决定，保障集体资产保值增值", "依法制定、执行集体资产管理制度"⟩
theorem rule_e89f1cef2b5d_19 (e : Evidence) (i : Position) :
    review check_e89f1cef2b5d_19 e i = .listed ↔
    e.applies check_e89f1cef2b5d_19 i (words check_e89f1cef2b5d_19 i) = .yes ∧
    e.fact check_e89f1cef2b5d_19 i (words check_e89f1cef2b5d_19 i) = .yes :=
  positive_iff check_e89f1cef2b5d_19 e i
example : tests check_e89f1cef2b5d_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第十六条（节选）　选区工作组的职责是：（一）宣传有关选举的法律、法规和政策规定；（二）办理选民登记和选民名单核对；
列举前两项归类核对
-/
def check_ca5e1d356da0_16 : Rule :=
  ⟨"选区工作组的职责是", .member, "宣传有关选举的法律、法规和政策规定", "办理选民登记和选民名单核对"⟩
theorem rule_ca5e1d356da0_16 (e : Evidence) (i : Position) :
    review check_ca5e1d356da0_16 e i = .listed ↔
    e.applies check_ca5e1d356da0_16 i (words check_ca5e1d356da0_16 i) = .yes ∧
    e.fact check_ca5e1d356da0_16 i (words check_ca5e1d356da0_16 i) = .yes :=
  positive_iff check_ca5e1d356da0_16 e i
example : tests check_ca5e1d356da0_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第五十二条（节选）　对规范性文件应当重点审查以下内容：（一）是否符合党中央重大决策部署和国家重大改革方向；（二）是否超越权限，减损公民、法人和其他组织权利或者增加其义务；
列举前两项分别核对
-/
def check_40a96db71e92_52 : Rule :=
  ⟨"对规范性文件应当重点审查以下内容", .must, "是否符合党中央重大决策部署和国家重大改革方向", "是否超越权限，减损公民、法人和其他组织权利或者增加其义务"⟩
theorem rule_40a96db71e92_52 (e : Evidence) (i : Position) :
    review check_40a96db71e92_52 e i = .fulfilled ↔
    e.applies check_40a96db71e92_52 i (words check_40a96db71e92_52 i) = .yes ∧
    e.fact check_40a96db71e92_52 i (words check_40a96db71e92_52 i) = .yes :=
  positive_iff check_40a96db71e92_52 e i
example : tests check_40a96db71e92_52 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第十四条（节选）　对规范性文件进行审查，应当重点审查以下内容：（一）是否符合党中央的重大决策部署和国家重大改革方向；（二）是否超越权限，减损公民、法人和其他组织权利或者增加其义务；
列举前两项分别核对
-/
def check_7b82e8237dfb_14 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查以下内容", .must, "是否符合党中央的重大决策部署和国家重大改革方向", "是否超越权限，减损公民、法人和其他组织权利或者增加其义务"⟩
theorem rule_7b82e8237dfb_14 (e : Evidence) (i : Position) :
    review check_7b82e8237dfb_14 e i = .fulfilled ↔
    e.applies check_7b82e8237dfb_14 i (words check_7b82e8237dfb_14 i) = .yes ∧
    e.fact check_7b82e8237dfb_14 i (words check_7b82e8237dfb_14 i) = .yes :=
  positive_iff check_7b82e8237dfb_14 e i
example : tests check_7b82e8237dfb_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第四十九条（节选）　能源审计主要包括下列内容：（一）查阅用能系统、设备台账资料，核对能源消耗计量记录；（二）检查用能系统、设备及能源计量器具的运行状况，审查节能管理制度及能源消耗定额执行情况；
列举前两项归类核对
-/
def check_5f0023bddd78_49 : Rule :=
  ⟨"能源审计主要包括下列内容", .member, "查阅用能系统、设备台账资料，核对能源消耗计量记录", "检查用能系统、设备及能源计量器具的运行状况，审查节能管理制度及能源消耗定额执行情况"⟩
theorem rule_5f0023bddd78_49 (e : Evidence) (i : Position) :
    review check_5f0023bddd78_49 e i = .listed ↔
    e.applies check_5f0023bddd78_49 i (words check_5f0023bddd78_49 i) = .yes ∧
    e.fact check_5f0023bddd78_49 i (words check_5f0023bddd78_49 i) = .yes :=
  positive_iff check_5f0023bddd78_49 e i
example : tests check_5f0023bddd78_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第七十条（节选）　工程质量监督执法包括下列内容：（一）建设工程有关单位执行法律法规和工程建设强制性标准的情况；（二）抽查、抽测涉及工程结构安全和主要使用功能的工程实体质量；
列举前两项归类核对
-/
def check_635dcb8af2d1_70 : Rule :=
  ⟨"工程质量监督执法包括下列内容", .member, "建设工程有关单位执行法律法规和工程建设强制性标准的情况", "抽查、抽测涉及工程结构安全和主要使用功能的工程实体质量"⟩
theorem rule_635dcb8af2d1_70 (e : Evidence) (i : Position) :
    review check_635dcb8af2d1_70 e i = .listed ↔
    e.applies check_635dcb8af2d1_70 i (words check_635dcb8af2d1_70 i) = .yes ∧
    e.fact check_635dcb8af2d1_70 i (words check_635dcb8af2d1_70 i) = .yes :=
  positive_iff check_635dcb8af2d1_70 e i
example : tests check_635dcb8af2d1_70 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第四十三条（节选）　专项稽察包括以下内容：（一）招标投标当事人和行政监督部门有关招标投标的行为是否符合法律、法规规定的权限和程序；（二）对招标投标的有关文件、资料的合法性、真实性进行核实；
列举前两项归类核对
-/
def check_2acedd4bc502_43 : Rule :=
  ⟨"专项稽察包括以下内容", .member, "招标投标当事人和行政监督部门有关招标投标的行为是否符合法律、法规规定的权限和程序", "对招标投标的有关文件、资料的合法性、真实性进行核实"⟩
theorem rule_2acedd4bc502_43 (e : Evidence) (i : Position) :
    review check_2acedd4bc502_43 e i = .listed ↔
    e.applies check_2acedd4bc502_43 i (words check_2acedd4bc502_43 i) = .yes ∧
    e.fact check_2acedd4bc502_43 i (words check_2acedd4bc502_43 i) = .yes :=
  positive_iff check_2acedd4bc502_43 e i
example : tests check_2acedd4bc502_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第二十二条（节选）　工作时间协商内容主要包括：（一）工时制度；（二）加班、加点办法；
列举前两项归类核对
-/
def check_6c4a53bd9021_22 : Rule :=
  ⟨"工作时间协商内容主要包括", .member, "工时制度", "加班、加点办法"⟩
theorem rule_6c4a53bd9021_22 (e : Evidence) (i : Position) :
    review check_6c4a53bd9021_22 e i = .listed ↔
    e.applies check_6c4a53bd9021_22 i (words check_6c4a53bd9021_22 i) = .yes ∧
    e.fact check_6c4a53bd9021_22 i (words check_6c4a53bd9021_22 i) = .yes :=
  positive_iff check_6c4a53bd9021_22 e i
example : tests check_6c4a53bd9021_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第二十三条（节选）　休息休假协商内容主要包括：（一）周休息日安排；（二）实行非标准工时制职工的休息日安排；
列举前两项归类核对
-/
def check_6c4a53bd9021_23 : Rule :=
  ⟨"休息休假协商内容主要包括", .member, "周休息日安排", "实行非标准工时制职工的休息日安排"⟩
theorem rule_6c4a53bd9021_23 (e : Evidence) (i : Position) :
    review check_6c4a53bd9021_23 e i = .listed ↔
    e.applies check_6c4a53bd9021_23 i (words check_6c4a53bd9021_23 i) = .yes ∧
    e.fact check_6c4a53bd9021_23 i (words check_6c4a53bd9021_23 i) = .yes :=
  positive_iff check_6c4a53bd9021_23 e i
example : tests check_6c4a53bd9021_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第二十四条（节选）　劳动定额标准协商内容主要包括：（一）生产定额的确定及调整；（二）计件工资标准的确定。
列举前两项归类核对
-/
def check_6c4a53bd9021_24 : Rule :=
  ⟨"劳动定额标准协商内容主要包括", .member, "生产定额的确定及调整", "计件工资标准的确定"⟩
theorem rule_6c4a53bd9021_24 (e : Evidence) (i : Position) :
    review check_6c4a53bd9021_24 e i = .listed ↔
    e.applies check_6c4a53bd9021_24 i (words check_6c4a53bd9021_24 i) = .yes ∧
    e.fact check_6c4a53bd9021_24 i (words check_6c4a53bd9021_24 i) = .yes :=
  positive_iff check_6c4a53bd9021_24 e i
example : tests check_6c4a53bd9021_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第二十七条（节选）　女职工和未成年工特殊保护协商内容主要包括：（一）女职工和未成年工禁忌从事的劳动；（二）女职工的经期、孕期、产期和哺乳期的劳动保护；
列举前两项归类核对
-/
def check_6c4a53bd9021_27 : Rule :=
  ⟨"女职工和未成年工特殊保护协商内容主要包括", .member, "女职工和未成年工禁忌从事的劳动", "女职工的经期、孕期、产期和哺乳期的劳动保护"⟩
theorem rule_6c4a53bd9021_27 (e : Evidence) (i : Position) :
    review check_6c4a53bd9021_27 e i = .listed ↔
    e.applies check_6c4a53bd9021_27 i (words check_6c4a53bd9021_27 i) = .yes ∧
    e.fact check_6c4a53bd9021_27 i (words check_6c4a53bd9021_27 i) = .yes :=
  positive_iff check_6c4a53bd9021_27 e i
example : tests check_6c4a53bd9021_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第二十八条（节选）　职业技能培训协商内容主要包括：（一）职业技能培训项目规划；（二）职业技能培训费用的提取和使用；
列举前两项归类核对
-/
def check_6c4a53bd9021_28 : Rule :=
  ⟨"职业技能培训协商内容主要包括", .member, "职业技能培训项目规划", "职业技能培训费用的提取和使用"⟩
theorem rule_6c4a53bd9021_28 (e : Evidence) (i : Position) :
    review check_6c4a53bd9021_28 e i = .listed ↔
    e.applies check_6c4a53bd9021_28 i (words check_6c4a53bd9021_28 i) = .yes ∧
    e.fact check_6c4a53bd9021_28 i (words check_6c4a53bd9021_28 i) = .yes :=
  positive_iff check_6c4a53bd9021_28 e i
example : tests check_6c4a53bd9021_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第二十九条（节选）　劳动合同管理协商内容主要包括：（一）试用期的条件和期限；（二）确定劳动合同期限的条件；
列举前两项归类核对
-/
def check_6c4a53bd9021_29 : Rule :=
  ⟨"劳动合同管理协商内容主要包括", .member, "试用期的条件和期限", "确定劳动合同期限的条件"⟩
theorem rule_6c4a53bd9021_29 (e : Evidence) (i : Position) :
    review check_6c4a53bd9021_29 e i = .listed ↔
    e.applies check_6c4a53bd9021_29 i (words check_6c4a53bd9021_29 i) = .yes ∧
    e.fact check_6c4a53bd9021_29 i (words check_6c4a53bd9021_29 i) = .yes :=
  positive_iff check_6c4a53bd9021_29 e i
example : tests check_6c4a53bd9021_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第三十条（节选）　规章制度协商内容主要包括：（一）劳动纪律；（二）考核制度；
列举前两项归类核对
-/
def check_6c4a53bd9021_30 : Rule :=
  ⟨"规章制度协商内容主要包括", .member, "劳动纪律", "考核制度"⟩
theorem rule_6c4a53bd9021_30 (e : Evidence) (i : Position) :
    review check_6c4a53bd9021_30 e i = .listed ↔
    e.applies check_6c4a53bd9021_30 i (words check_6c4a53bd9021_30 i) = .yes ∧
    e.fact check_6c4a53bd9021_30 i (words check_6c4a53bd9021_30 i) = .yes :=
  positive_iff check_6c4a53bd9021_30 e i
example : tests check_6c4a53bd9021_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第三十一条（节选）　职工就业保障协商内容主要包括：（一）招收录用人员的程序；（二）裁减人员的条件和程序。
列举前两项归类核对
-/
def check_6c4a53bd9021_31 : Rule :=
  ⟨"职工就业保障协商内容主要包括", .member, "招收录用人员的程序", "裁减人员的条件和程序"⟩
theorem rule_6c4a53bd9021_31 (e : Evidence) (i : Position) :
    review check_6c4a53bd9021_31 e i = .listed ↔
    e.applies check_6c4a53bd9021_31 i (words check_6c4a53bd9021_31 i) = .yes ∧
    e.fact check_6c4a53bd9021_31 i (words check_6c4a53bd9021_31 i) = .yes :=
  positive_iff check_6c4a53bd9021_31 e i
example : tests check_6c4a53bd9021_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
