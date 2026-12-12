import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第四条（节选）　其主要职责是：（一）宣传贯彻执行国家有关自然保护的法律、法规和方针、政策；（二）制定保护区的各项管理制度；
列举前两项归类核对
-/
def check_812a4f9f750c_4 : Rule :=
  ⟨"其主要职责是", .member, "宣传贯彻执行国家有关自然保护的法律、法规和方针、政策", "制定保护区的各项管理制度"⟩
theorem rule_812a4f9f750c_4 (e : Evidence) (i : Position) :
    review check_812a4f9f750c_4 e i = .listed ↔
    e.applies check_812a4f9f750c_4 i (words check_812a4f9f750c_4 i) = .yes ∧
    e.fact check_812a4f9f750c_4 i (words check_812a4f9f750c_4 i) = .yes :=
  positive_iff check_812a4f9f750c_4 e i
example : tests check_812a4f9f750c_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第六条（节选）　保护局的主要职责是：（一）贯彻执行国家有关自然保护的法律、法规和方针、政策；（二）制定保护区的各项管理制度，统一管理保护区；
列举前两项归类核对
-/
def check_a52e78b2d8da_6 : Rule :=
  ⟨"保护局的主要职责是", .member, "贯彻执行国家有关自然保护的法律、法规和方针、政策", "制定保护区的各项管理制度，统一管理保护区"⟩
theorem rule_a52e78b2d8da_6 (e : Evidence) (i : Position) :
    review check_a52e78b2d8da_6 e i = .listed ↔
    e.applies check_a52e78b2d8da_6 i (words check_a52e78b2d8da_6 i) = .yes ∧
    e.fact check_a52e78b2d8da_6 i (words check_a52e78b2d8da_6 i) = .yes :=
  positive_iff check_a52e78b2d8da_6 e i
example : tests check_a52e78b2d8da_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第八条（节选）　乡镇和街道综合行政执法事项包括：（一）法律、法规、规章规定由乡镇人民政府和街道办事处行使的行政执法事项；（二）省人民政府赋予乡镇人民政府和街道办事处县级行政权力事项指导目录中的行政执法事项。
列举前两项归类核对
-/
def check_d04c90d55be5_8 : Rule :=
  ⟨"乡镇和街道综合行政执法事项包括", .member, "法律、法规、规章规定由乡镇人民政府和街道办事处行使的行政执法事项", "省人民政府赋予乡镇人民政府和街道办事处县级行政权力事项指导目录中的行政执法事项"⟩
theorem rule_d04c90d55be5_8 (e : Evidence) (i : Position) :
    review check_d04c90d55be5_8 e i = .listed ↔
    e.applies check_d04c90d55be5_8 i (words check_d04c90d55be5_8 i) = .yes ∧
    e.fact check_d04c90d55be5_8 i (words check_d04c90d55be5_8 i) = .yes :=
  positive_iff check_d04c90d55be5_8 e i
example : tests check_d04c90d55be5_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第三十一条（节选）　企业需要报送的主要材料包括：（一）工资集体合同审查登记备案表；（二）工资集体合同正式文本一式五份；
列举前两项归类核对
-/
def check_044effc70ce4_31 : Rule :=
  ⟨"企业需要报送的主要材料包括", .member, "工资集体合同审查登记备案表", "工资集体合同正式文本一式五份"⟩
theorem rule_044effc70ce4_31 (e : Evidence) (i : Position) :
    review check_044effc70ce4_31 e i = .listed ↔
    e.applies check_044effc70ce4_31 i (words check_044effc70ce4_31 i) = .yes ∧
    e.fact check_044effc70ce4_31 i (words check_044effc70ce4_31 i) = .yes :=
  positive_iff check_044effc70ce4_31 e i
example : tests check_044effc70ce4_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第十二条（节选）　承包合同应当具备以下主要条款：（一）承包项目的名称、规模、期限和生产经营方式；（二）发包方提供的生产资料和生产经营条件的数量、质量、期限；
列举前两项分别核对
-/
def check_4d9ebb1a4ac5_12 : Rule :=
  ⟨"承包合同应当具备以下主要条款", .must, "承包项目的名称、规模、期限和生产经营方式", "发包方提供的生产资料和生产经营条件的数量、质量、期限"⟩
theorem rule_4d9ebb1a4ac5_12 (e : Evidence) (i : Position) :
    review check_4d9ebb1a4ac5_12 e i = .fulfilled ↔
    e.applies check_4d9ebb1a4ac5_12 i (words check_4d9ebb1a4ac5_12 i) = .yes ∧
    e.fact check_4d9ebb1a4ac5_12 i (words check_4d9ebb1a4ac5_12 i) = .yes :=
  positive_iff check_4d9ebb1a4ac5_12 e i
example : tests check_4d9ebb1a4ac5_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第七条（节选）　集体资产范围包括：（一）集体经济组织所有的土地、森林、山岭、草原、荒地、水面、滩涂等资源；（二）集体经济组织投资或者投劳（不含国家使用的义务工，下同）所形成的固定资产；
列举前两项归类核对
-/
def check_4837add5bd72_7 : Rule :=
  ⟨"集体资产范围包括", .member, "集体经济组织所有的土地、森林、山岭、草原、荒地、水面、滩涂等资源", "集体经济组织投资或者投劳（不含国家使用的义务工，下同）所形成的固定资产"⟩
theorem rule_4837add5bd72_7 (e : Evidence) (i : Position) :
    review check_4837add5bd72_7 e i = .listed ↔
    e.applies check_4837add5bd72_7 i (words check_4837add5bd72_7 i) = .yes ∧
    e.fact check_4837add5bd72_7 i (words check_4837add5bd72_7 i) = .yes :=
  positive_iff check_4837add5bd72_7 e i
example : tests check_4837add5bd72_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第十四条（节选）　包括：（一）集体经济组织直接经营；（二）承包经营；
列举前两项归类核对
-/
def check_4837add5bd72_14 : Rule :=
  ⟨"包括", .member, "集体经济组织直接经营", "承包经营"⟩
theorem rule_4837add5bd72_14 (e : Evidence) (i : Position) :
    review check_4837add5bd72_14 e i = .listed ↔
    e.applies check_4837add5bd72_14 i (words check_4837add5bd72_14 i) = .yes ∧
    e.fact check_4837add5bd72_14 i (words check_4837add5bd72_14 i) = .yes :=
  positive_iff check_4837add5bd72_14 e i
example : tests check_4837add5bd72_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第十条（节选）　下列规范性文件，应当报送本级人大常委会备案：（一）省人民政府及设区的市、自治州人民政府制定的规章；（二）县级以上人民政府及其办公厅（室）制定的行政规范性文件；
列举前两项分别核对
-/
def check_cb0b626188a9_10 : Rule :=
  ⟨"下列规范性文件，应当报送本级人大常委会备案", .must, "省人民政府及设区的市、自治州人民政府制定的规章", "县级以上人民政府及其办公厅（室）制定的行政规范性文件"⟩
theorem rule_cb0b626188a9_10 (e : Evidence) (i : Position) :
    review check_cb0b626188a9_10 e i = .fulfilled ↔
    e.applies check_cb0b626188a9_10 i (words check_cb0b626188a9_10 i) = .yes ∧
    e.fact check_cb0b626188a9_10 i (words check_cb0b626188a9_10 i) = .yes :=
  positive_iff check_cb0b626188a9_10 e i
example : tests check_cb0b626188a9_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第十一条（节选）　下列规范性文件，应当报送上一级人大常委会备案：（一）设区的市、自治州和县（市、区）人大及其常委会制定的规范性文件；（二）设区的市、自治州人民政府制定的规章；
列举前两项分别核对
-/
def check_cb0b626188a9_11 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人大常委会备案", .must, "设区的市、自治州和县（市、区）人大及其常委会制定的规范性文件", "设区的市、自治州人民政府制定的规章"⟩
theorem rule_cb0b626188a9_11 (e : Evidence) (i : Position) :
    review check_cb0b626188a9_11 e i = .fulfilled ↔
    e.applies check_cb0b626188a9_11 i (words check_cb0b626188a9_11 i) = .yes ∧
    e.fact check_cb0b626188a9_11 i (words check_cb0b626188a9_11 i) = .yes :=
  positive_iff check_cb0b626188a9_11 e i
example : tests check_cb0b626188a9_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第二十四条（节选）　对规范性文件进行审查，应当重点审查以下内容：（一）是否符合党中央的重大决策部署和国家重大改革方向；（二）是否超越权限，减损公民、法人和其他组织权利或者增加其义务；
列举前两项分别核对
-/
def check_cb0b626188a9_24 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查以下内容", .must, "是否符合党中央的重大决策部署和国家重大改革方向", "是否超越权限，减损公民、法人和其他组织权利或者增加其义务"⟩
theorem rule_cb0b626188a9_24 (e : Evidence) (i : Position) :
    review check_cb0b626188a9_24 e i = .fulfilled ↔
    e.applies check_cb0b626188a9_24 i (words check_cb0b626188a9_24 i) = .yes ∧
    e.fact check_cb0b626188a9_24 i (words check_cb0b626188a9_24 i) = .yes :=
  positive_iff check_cb0b626188a9_24 e i
example : tests check_cb0b626188a9_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第六条（节选）　哲学社会科学普及的主要形式包括：（一）举办公益性哲学社会科学讲座、论坛、研讨会、座谈会、咨询活动，组织哲学社会科学知识竞赛、展览、文艺演出等活动；（二）编写、制作、出版、评选和推荐哲学社会科学普及书刊、音像制品和电子出版物；
列举前两项归类核对
-/
def check_1496b6826732_6 : Rule :=
  ⟨"哲学社会科学普及的主要形式包括", .member, "举办公益性哲学社会科学讲座、论坛、研讨会、座谈会、咨询活动，组织哲学社会科学知识竞赛、展览、文艺演出等活动", "编写、制作、出版、评选和推荐哲学社会科学普及书刊、音像制品和电子出版物"⟩
theorem rule_1496b6826732_6 (e : Evidence) (i : Position) :
    review check_1496b6826732_6 e i = .listed ↔
    e.applies check_1496b6826732_6 i (words check_1496b6826732_6 i) = .yes ∧
    e.fact check_1496b6826732_6 i (words check_1496b6826732_6 i) = .yes :=
  positive_iff check_1496b6826732_6 e i
example : tests check_1496b6826732_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第九条（节选）　国土空间规划包括：（一）省、市（州）、县（市）、乡（镇）国土空间总体规划；（二）省、市（州）、县（市）国土空间相关专项规划；
列举前两项归类核对
-/
def check_818527fe48c0_9 : Rule :=
  ⟨"国土空间规划包括", .member, "省、市（州）、县（市）、乡（镇）国土空间总体规划", "省、市（州）、县（市）国土空间相关专项规划"⟩
theorem rule_818527fe48c0_9 (e : Evidence) (i : Position) :
    review check_818527fe48c0_9 e i = .listed ↔
    e.applies check_818527fe48c0_9 i (words check_818527fe48c0_9 i) = .yes ∧
    e.fact check_818527fe48c0_9 i (words check_818527fe48c0_9 i) = .yes :=
  positive_iff check_818527fe48c0_9 e i
example : tests check_818527fe48c0_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第八条（节选）　各级农业技术推广机构的职责是：（一）参与制定农业技术推广长远规划和年度计划，并组织实施；（二）组织农业技术的专业培训和技术交流，宣传普及农业科技知识；
列举前两项归类核对
-/
def check_d713a09afa9a_8 : Rule :=
  ⟨"各级农业技术推广机构的职责是", .member, "参与制定农业技术推广长远规划和年度计划，并组织实施", "组织农业技术的专业培训和技术交流，宣传普及农业科技知识"⟩
theorem rule_d713a09afa9a_8 (e : Evidence) (i : Position) :
    review check_d713a09afa9a_8 e i = .listed ↔
    e.applies check_d713a09afa9a_8 i (words check_d713a09afa9a_8 i) = .yes ∧
    e.fact check_d713a09afa9a_8 i (words check_d713a09afa9a_8 i) = .yes :=
  positive_iff check_d713a09afa9a_8 e i
example : tests check_d713a09afa9a_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第九条（节选）　保护局的职责是：（一）宣传贯彻有关保护自然资源和环境的法律、法规、方针政策；（二）监督检查保护自然资源的法律、法规、方针政策贯彻执行情况，制止违法行为；
列举前两项归类核对
-/
def check_bed2be018281_9 : Rule :=
  ⟨"保护局的职责是", .member, "宣传贯彻有关保护自然资源和环境的法律、法规、方针政策", "监督检查保护自然资源的法律、法规、方针政策贯彻执行情况，制止违法行为"⟩
theorem rule_bed2be018281_9 (e : Evidence) (i : Position) :
    review check_bed2be018281_9 e i = .listed ↔
    e.applies check_bed2be018281_9 i (words check_bed2be018281_9 i) = .yes ∧
    e.fact check_bed2be018281_9 i (words check_bed2be018281_9 i) = .yes :=
  positive_iff check_bed2be018281_9 e i
example : tests check_bed2be018281_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第四十三条（节选）　法律援助人员应当承担下列义务：（一）依法履行法律援助职责，维护受援人的合法权益；（二）保守国家秘密和商业秘密，不得泄露受援人的个人隐私；
列举前两项分别核对
-/
def check_b04da6b8ebff_43 : Rule :=
  ⟨"法律援助人员应当承担下列义务", .must, "依法履行法律援助职责，维护受援人的合法权益", "保守国家秘密和商业秘密，不得泄露受援人的个人隐私"⟩
theorem rule_b04da6b8ebff_43 (e : Evidence) (i : Position) :
    review check_b04da6b8ebff_43 e i = .fulfilled ↔
    e.applies check_b04da6b8ebff_43 i (words check_b04da6b8ebff_43 i) = .yes ∧
    e.fact check_b04da6b8ebff_43 i (words check_b04da6b8ebff_43 i) = .yes :=
  positive_iff check_b04da6b8ebff_43 e i
example : tests check_b04da6b8ebff_43 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第四条（节选）　有关单位应当按照下列分工协助计划生育行政管理部门和所在地乡（镇）人民政府或者街道办事处做好计划生育的具体工作：（一）持有个体工商户营业执照的已婚育龄流动人口，由颁发营业执照的工商行政管理部门负责；（二）与用人单位形成劳动关系的已婚育龄流动人口，由用人单位负责；
列举前两项分别核对
-/
def check_8531d98ee642_4 : Rule :=
  ⟨"有关单位应当按照下列分工协助计划生育行政管理部门和所在地乡（镇）人民政府或者街道办事处做好计划生育的具体工作", .must, "持有个体工商户营业执照的已婚育龄流动人口，由颁发营业执照的工商行政管理部门负责", "与用人单位形成劳动关系的已婚育龄流动人口，由用人单位负责"⟩
theorem rule_8531d98ee642_4 (e : Evidence) (i : Position) :
    review check_8531d98ee642_4 e i = .fulfilled ↔
    e.applies check_8531d98ee642_4 i (words check_8531d98ee642_4 i) = .yes ∧
    e.fact check_8531d98ee642_4 i (words check_8531d98ee642_4 i) = .yes :=
  positive_iff check_8531d98ee642_4 e i
example : tests check_8531d98ee642_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第三十九条（节选）　各级渔政渔港监督管理机构的职责是：（一）监督检查本辖区执行渔业法律、法规的情况，查处渔业违法案件；（二）监督检查国际渔业协定的执行情况，协助有关部门处理渔政管理方面的涉外事宜；
列举前两项归类核对
-/
def check_cd30c5ab4628_39 : Rule :=
  ⟨"各级渔政渔港监督管理机构的职责是", .member, "监督检查本辖区执行渔业法律、法规的情况，查处渔业违法案件", "监督检查国际渔业协定的执行情况，协助有关部门处理渔政管理方面的涉外事宜"⟩
theorem rule_cd30c5ab4628_39 (e : Evidence) (i : Position) :
    review check_cd30c5ab4628_39 e i = .listed ↔
    e.applies check_cd30c5ab4628_39 i (words check_cd30c5ab4628_39 i) = .yes ∧
    e.fact check_cd30c5ab4628_39 i (words check_cd30c5ab4628_39 i) = .yes :=
  positive_iff check_cd30c5ab4628_39 e i
example : tests check_cd30c5ab4628_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第二十二条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守业主大会议事规则、临时管理规约、管理规约；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的管理、维护等方面的规章制度；
列举前两项归类核对
-/
def check_98bb4f2a7df6_22 : Rule :=
  ⟨"业主在物业管理活动中，履行下列义务", .member, "遵守业主大会议事规则、临时管理规约、管理规约", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的管理、维护等方面的规章制度"⟩
theorem rule_98bb4f2a7df6_22 (e : Evidence) (i : Position) :
    review check_98bb4f2a7df6_22 e i = .listed ↔
    e.applies check_98bb4f2a7df6_22 i (words check_98bb4f2a7df6_22 i) = .yes ∧
    e.fact check_98bb4f2a7df6_22 i (words check_98bb4f2a7df6_22 i) = .yes :=
  positive_iff check_98bb4f2a7df6_22 e i
example : tests check_98bb4f2a7df6_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二十一条（节选）　绿化资金主要包括：（一）财政拨款；（二）林地占用费中用于造林部分；
列举前两项归类核对
-/
def check_7d0bac280339_21 : Rule :=
  ⟨"绿化资金主要包括", .member, "财政拨款", "林地占用费中用于造林部分"⟩
theorem rule_7d0bac280339_21 (e : Evidence) (i : Position) :
    review check_7d0bac280339_21 e i = .listed ↔
    e.applies check_7d0bac280339_21 i (words check_7d0bac280339_21 i) = .yes ∧
    e.fact check_7d0bac280339_21 i (words check_7d0bac280339_21 i) = .yes :=
  positive_iff check_7d0bac280339_21 e i
example : tests check_7d0bac280339_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第八条（节选）　行政执法监督主要包括下列内容：（一）贯彻实施法律、法规、规章情况；（二）行政执法主体、行政执法权限、行政执法程序的合法性；
列举前两项归类核对
-/
def check_bf93147cfd79_8 : Rule :=
  ⟨"行政执法监督主要包括下列内容", .member, "贯彻实施法律、法规、规章情况", "行政执法主体、行政执法权限、行政执法程序的合法性"⟩
theorem rule_bf93147cfd79_8 (e : Evidence) (i : Position) :
    review check_bf93147cfd79_8 e i = .listed ↔
    e.applies check_bf93147cfd79_8 i (words check_bf93147cfd79_8 i) = .yes ∧
    e.fact check_bf93147cfd79_8 i (words check_bf93147cfd79_8 i) = .yes :=
  positive_iff check_bf93147cfd79_8 e i
example : tests check_bf93147cfd79_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第七条（节选）　防汛指挥机构的主要职责：（一）贯彻执行国家防汛工作方针、政策和法律、法规、规章，制定各项防汛抗洪措施；（二）向所辖范围内的抢险力量发出抢险调度命令；
列举前两项归类核对
-/
def check_b7f3355d82a7_7 : Rule :=
  ⟨"防汛指挥机构的主要职责", .member, "贯彻执行国家防汛工作方针、政策和法律、法规、规章，制定各项防汛抗洪措施", "向所辖范围内的抢险力量发出抢险调度命令"⟩
theorem rule_b7f3355d82a7_7 (e : Evidence) (i : Position) :
    review check_b7f3355d82a7_7 e i = .listed ↔
    e.applies check_b7f3355d82a7_7 i (words check_b7f3355d82a7_7 i) = .yes ∧
    e.fact check_b7f3355d82a7_7 i (words check_b7f3355d82a7_7 i) = .yes :=
  positive_iff check_b7f3355d82a7_7 e i
example : tests check_b7f3355d82a7_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第八条（节选）　主要职责是：（一）开展文物资源调查、监测、评价、登记；（二）依法制定管理制度，组织落实保护措施；
列举前两项归类核对
-/
def check_37f9f0266aea_8 : Rule :=
  ⟨"主要职责是", .member, "开展文物资源调查、监测、评价、登记", "依法制定管理制度，组织落实保护措施"⟩
theorem rule_37f9f0266aea_8 (e : Evidence) (i : Position) :
    review check_37f9f0266aea_8 e i = .listed ↔
    e.applies check_37f9f0266aea_8 i (words check_37f9f0266aea_8 i) = .yes ∧
    e.fact check_37f9f0266aea_8 i (words check_37f9f0266aea_8 i) = .yes :=
  positive_iff check_37f9f0266aea_8 e i
example : tests check_37f9f0266aea_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第三十四条（节选）　省人民政府交通运输主管部门在监督检查时，行使以下职权：（一）调阅有关资料，调查了解情况；（二）对检查中发现的违反高速公路管理规定的行为，当场及时纠正或者要求限期改正，并依法处理；
列举前两项归类核对
-/
def check_b7611b55c640_34 : Rule :=
  ⟨"省人民政府交通运输主管部门在监督检查时，行使以下职权", .member, "调阅有关资料，调查了解情况", "对检查中发现的违反高速公路管理规定的行为，当场及时纠正或者要求限期改正，并依法处理"⟩
theorem rule_b7611b55c640_34 (e : Evidence) (i : Position) :
    review check_b7611b55c640_34 e i = .listed ↔
    e.applies check_b7611b55c640_34 i (words check_b7611b55c640_34 i) = .yes ∧
    e.fact check_b7611b55c640_34 i (words check_b7611b55c640_34 i) = .yes :=
  positive_iff check_b7611b55c640_34 e i
example : tests check_b7611b55c640_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第六条（节选）　其主要职责是：（一）贯彻执行有关法律法规、方针政策；（二）负责保护区总体规划的编制和实施；
列举前两项归类核对
-/
def check_9c86af92abd7_6 : Rule :=
  ⟨"其主要职责是", .member, "贯彻执行有关法律法规、方针政策", "负责保护区总体规划的编制和实施"⟩
theorem rule_9c86af92abd7_6 (e : Evidence) (i : Position) :
    review check_9c86af92abd7_6 e i = .listed ↔
    e.applies check_9c86af92abd7_6 i (words check_9c86af92abd7_6 i) = .yes ∧
    e.fact check_9c86af92abd7_6 i (words check_9c86af92abd7_6 i) = .yes :=
  positive_iff check_9c86af92abd7_6 e i
example : tests check_9c86af92abd7_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
