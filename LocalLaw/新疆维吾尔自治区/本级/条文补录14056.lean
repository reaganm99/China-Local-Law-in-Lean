import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第五条（节选）　经开区管理委员会（以下简称管委会）作为阿克苏地区行政公署的派出机构，依法履行下列职责：（一）贯彻执行法律、法规、规章和有关规定，制定和实施经开区各项管理制度；（二）组织编制经开区国土空间总体规划、详细规划及各类专项规划，经批准后组织实施；
列举前两项归类核对
-/
def check_97bf0be8645e_5 : Rule :=
  ⟨"经开区管理委员会（以下简称管委会）作为阿克苏地区行政公署的派出机构，依法履行下列职责", .member, "贯彻执行法律、法规、规章和有关规定，制定和实施经开区各项管理制度", "组织编制经开区国土空间总体规划、详细规划及各类专项规划，经批准后组织实施"⟩
theorem rule_97bf0be8645e_5 (e : Evidence) (i : Position) :
    review check_97bf0be8645e_5 e i = .listed ↔
    e.applies check_97bf0be8645e_5 i (words check_97bf0be8645e_5 i) = .yes ∧
    e.fact check_97bf0be8645e_5 i (words check_97bf0be8645e_5 i) = .yes :=
  positive_iff check_97bf0be8645e_5 e i
example : tests check_97bf0be8645e_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第二十九条（节选）　从事特殊体育项目经营活动应当具备下列条件：（一）可行性论证报告；（二）有与经营项目相适应的场地、设施、器材；
列举前两项分别核对
-/
def check_bd907d978046_29 : Rule :=
  ⟨"从事特殊体育项目经营活动应当具备下列条件", .must, "可行性论证报告", "有与经营项目相适应的场地、设施、器材"⟩
theorem rule_bd907d978046_29 (e : Evidence) (i : Position) :
    review check_bd907d978046_29 e i = .fulfilled ↔
    e.applies check_bd907d978046_29 i (words check_bd907d978046_29 i) = .yes ∧
    e.fact check_bd907d978046_29 i (words check_bd907d978046_29 i) = .yes :=
  positive_iff check_bd907d978046_29 e i
example : tests check_bd907d978046_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第三十九条（节选）　交通运输主管部门履行监督检查职责时，应当采取下列一项或者多项措施：（一）进入被检查单位或者施工现场进行检查；（二）要求被检查单位提供有关工程质量的文件和资料及情况说明；
列举前两项分别核对
-/
def check_296239ff5565_39 : Rule :=
  ⟨"交通运输主管部门履行监督检查职责时，应当采取下列一项或者多项措施", .must, "进入被检查单位或者施工现场进行检查", "要求被检查单位提供有关工程质量的文件和资料及情况说明"⟩
theorem rule_296239ff5565_39 (e : Evidence) (i : Position) :
    review check_296239ff5565_39 e i = .fulfilled ↔
    e.applies check_296239ff5565_39 i (words check_296239ff5565_39 i) = .yes ∧
    e.fact check_296239ff5565_39 i (words check_296239ff5565_39 i) = .yes :=
  positive_iff check_296239ff5565_39 e i
example : tests check_296239ff5565_39 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第六条（节选）　农村集体经济组织资产范围包括：（一）法律规定为集体所有的土地、森林、草原、水面、荒地、荒山、滩涂等；（二）农村集体经济组织投资、投劳形成的固定资产；
列举前两项归类核对
-/
def check_381786643e01_6 : Rule :=
  ⟨"农村集体经济组织资产范围包括", .member, "法律规定为集体所有的土地、森林、草原、水面、荒地、荒山、滩涂等", "农村集体经济组织投资、投劳形成的固定资产"⟩
theorem rule_381786643e01_6 (e : Evidence) (i : Position) :
    review check_381786643e01_6 e i = .listed ↔
    e.applies check_381786643e01_6 i (words check_381786643e01_6 i) = .yes ∧
    e.fact check_381786643e01_6 i (words check_381786643e01_6 i) = .yes :=
  positive_iff check_381786643e01_6 e i
example : tests check_381786643e01_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第三十条（节选）　司法鉴定人执业履行下列义务：（一）遵守法律、法规、规章、职业纪律、职业道德和技术规范；（二）按照规定或者约定时限作出司法鉴定意见，制作司法鉴定文书并对鉴定意见负责；
列举前两项归类核对
-/
def check_4a59f2d6ac94_30 : Rule :=
  ⟨"司法鉴定人执业履行下列义务", .member, "遵守法律、法规、规章、职业纪律、职业道德和技术规范", "按照规定或者约定时限作出司法鉴定意见，制作司法鉴定文书并对鉴定意见负责"⟩
theorem rule_4a59f2d6ac94_30 (e : Evidence) (i : Position) :
    review check_4a59f2d6ac94_30 e i = .listed ↔
    e.applies check_4a59f2d6ac94_30 i (words check_4a59f2d6ac94_30 i) = .yes ∧
    e.fact check_4a59f2d6ac94_30 i (words check_4a59f2d6ac94_30 i) = .yes :=
  positive_iff check_4a59f2d6ac94_30 e i
example : tests check_4a59f2d6ac94_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第二十条（节选）　供热单位应当履行下列义务：（一）按照安全生产法律法规和行业安全生产标准规范，组织安全生产；（二）参与供热设施项目设计、施工、竣工验收，并提出意见建议；
列举前两项分别核对
-/
def check_ce80f8961a30_20 : Rule :=
  ⟨"供热单位应当履行下列义务", .must, "按照安全生产法律法规和行业安全生产标准规范，组织安全生产", "参与供热设施项目设计、施工、竣工验收，并提出意见建议"⟩
theorem rule_ce80f8961a30_20 (e : Evidence) (i : Position) :
    review check_ce80f8961a30_20 e i = .fulfilled ↔
    e.applies check_ce80f8961a30_20 i (words check_ce80f8961a30_20 i) = .yes ∧
    e.fact check_ce80f8961a30_20 i (words check_ce80f8961a30_20 i) = .yes :=
  positive_iff check_ce80f8961a30_20 e i
example : tests check_ce80f8961a30_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第六条（节选）　天山自然遗产管理机构应当履行下列职责：（一）宣传、贯彻、执行有关自然遗产保护的法律、法规和方针、政策；（二）制定自然遗产保护的各项管理制度，组织实施天山自然遗产地保护规划；
列举前两项分别核对
-/
def check_9ad033b7f82c_6 : Rule :=
  ⟨"天山自然遗产管理机构应当履行下列职责", .must, "宣传、贯彻、执行有关自然遗产保护的法律、法规和方针、政策", "制定自然遗产保护的各项管理制度，组织实施天山自然遗产地保护规划"⟩
theorem rule_9ad033b7f82c_6 (e : Evidence) (i : Position) :
    review check_9ad033b7f82c_6 e i = .fulfilled ↔
    e.applies check_9ad033b7f82c_6 i (words check_9ad033b7f82c_6 i) = .yes ∧
    e.fact check_9ad033b7f82c_6 i (words check_9ad033b7f82c_6 i) = .yes :=
  positive_iff check_9ad033b7f82c_6 e i
example : tests check_9ad033b7f82c_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第二十三条（节选）　生鲜乳运输车辆必须配置奶罐，并应当具备下列条件：（一）奶罐内壁由防腐蚀材料制造，隔热、保温，对生鲜乳质量安全没有影响；（二）奶罐外壁由坚硬光滑、防腐、可冲洗的防水材料制造；
列举前两项分别核对
-/
def check_501be4bbe817_23 : Rule :=
  ⟨"生鲜乳运输车辆必须配置奶罐，并应当具备下列条件", .must, "奶罐内壁由防腐蚀材料制造，隔热、保温，对生鲜乳质量安全没有影响", "奶罐外壁由坚硬光滑、防腐、可冲洗的防水材料制造"⟩
theorem rule_501be4bbe817_23 (e : Evidence) (i : Position) :
    review check_501be4bbe817_23 e i = .fulfilled ↔
    e.applies check_501be4bbe817_23 i (words check_501be4bbe817_23 i) = .yes ∧
    e.fact check_501be4bbe817_23 i (words check_501be4bbe817_23 i) = .yes :=
  positive_iff check_501be4bbe817_23 e i
example : tests check_501be4bbe817_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第四条（节选）　各级工会依法履行下列职责：（一）密切联系职工，听取和反映职工的意见和要求，关心职工生活，帮助职工解决困难，全心全意为职工服务；（二）依照法律规定，通过职工（代表）大会、厂务公开等形式，组织职工参与本单位的民主决策、民主管理和民主监督，依法行使民主权利；
列举前两项归类核对
-/
def check_f78c1d920c4d_4 : Rule :=
  ⟨"各级工会依法履行下列职责", .member, "密切联系职工，听取和反映职工的意见和要求，关心职工生活，帮助职工解决困难，全心全意为职工服务", "依照法律规定，通过职工（代表）大会、厂务公开等形式，组织职工参与本单位的民主决策、民主管理和民主监督，依法行使民主权利"⟩
theorem rule_f78c1d920c4d_4 (e : Evidence) (i : Position) :
    review check_f78c1d920c4d_4 e i = .listed ↔
    e.applies check_f78c1d920c4d_4 i (words check_f78c1d920c4d_4 i) = .yes ∧
    e.fact check_f78c1d920c4d_4 i (words check_f78c1d920c4d_4 i) = .yes :=
  positive_iff check_f78c1d920c4d_4 e i
example : tests check_f78c1d920c4d_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三十七条（节选）　县级以上档案主管部门应当对下列档案收集、整理、保管、移交等情况进行重点监督检查：（一）具有永久保存价值的档案；（二）反映新疆特色的具有保存价值的档案；
列举前两项分别核对
-/
def check_0a95932082e7_37 : Rule :=
  ⟨"县级以上档案主管部门应当对下列档案收集、整理、保管、移交等情况进行重点监督检查", .must, "具有永久保存价值的档案", "反映新疆特色的具有保存价值的档案"⟩
theorem rule_0a95932082e7_37 (e : Evidence) (i : Position) :
    review check_0a95932082e7_37 e i = .fulfilled ↔
    e.applies check_0a95932082e7_37 i (words check_0a95932082e7_37 i) = .yes ∧
    e.fact check_0a95932082e7_37 i (words check_0a95932082e7_37 i) = .yes :=
  positive_iff check_0a95932082e7_37 e i
example : tests check_0a95932082e7_37 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第九条（节选）　县级以上人民政府开展民族团结进步工作职责：（一）贯彻落实党的民族政策和国家、自治区有关法律法规；（二）研究和制定民族团结进步事业的发展规划，制定民族团结进步工作目标责任，建立和完善民族团结进步事业的长效机制；
列举前两项归类核对
-/
def check_8a20a2d4bd7c_9 : Rule :=
  ⟨"县级以上人民政府开展民族团结进步工作职责", .member, "贯彻落实党的民族政策和国家、自治区有关法律法规", "研究和制定民族团结进步事业的发展规划，制定民族团结进步工作目标责任，建立和完善民族团结进步事业的长效机制"⟩
theorem rule_8a20a2d4bd7c_9 (e : Evidence) (i : Position) :
    review check_8a20a2d4bd7c_9 e i = .listed ↔
    e.applies check_8a20a2d4bd7c_9 i (words check_8a20a2d4bd7c_9 i) = .yes ∧
    e.fact check_8a20a2d4bd7c_9 i (words check_8a20a2d4bd7c_9 i) = .yes :=
  positive_iff check_8a20a2d4bd7c_9 e i
example : tests check_8a20a2d4bd7c_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三十条（节选）　业主委员会的主要职责：（一）召集并主持业主大会会议、临时会议，报告物业管理的实施情况以及业主委员会的履职情况；（二）执行业主大会的决议、决定，维护业主共同利益；
列举前两项归类核对
-/
def check_4ff48313a194_30 : Rule :=
  ⟨"业主委员会的主要职责", .member, "召集并主持业主大会会议、临时会议，报告物业管理的实施情况以及业主委员会的履职情况", "执行业主大会的决议、决定，维护业主共同利益"⟩
theorem rule_4ff48313a194_30 (e : Evidence) (i : Position) :
    review check_4ff48313a194_30 e i = .listed ↔
    e.applies check_4ff48313a194_30 i (words check_4ff48313a194_30 i) = .yes ∧
    e.fact check_4ff48313a194_30 i (words check_4ff48313a194_30 i) = .yes :=
  positive_iff check_4ff48313a194_30 e i
example : tests check_4ff48313a194_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第二十七条（节选）　记录、采集、归集、存储、披露社会信用信息，应当履行下列社会信用信息安全管理职责：（一）建立社会信用信息安全管理机制；（二）建立社会信用信息查询制度规范，明确查询权限和程序；
列举前两项分别核对
-/
def check_e1a22fb29741_27 : Rule :=
  ⟨"记录、采集、归集、存储、披露社会信用信息，应当履行下列社会信用信息安全管理职责", .must, "建立社会信用信息安全管理机制", "建立社会信用信息查询制度规范，明确查询权限和程序"⟩
theorem rule_e1a22fb29741_27 (e : Evidence) (i : Position) :
    review check_e1a22fb29741_27 e i = .fulfilled ↔
    e.applies check_e1a22fb29741_27 i (words check_e1a22fb29741_27 i) = .yes ∧
    e.fact check_e1a22fb29741_27 i (words check_e1a22fb29741_27 i) = .yes :=
  positive_iff check_e1a22fb29741_27 e i
example : tests check_e1a22fb29741_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第十四条（节选）　社会科学界联合会是社会科学普及工作的重要力量，自治区、州（市、地）、县（市、区）社会科学界联合会具体履行下列职责：（一）协助本级人民政府制定社会科学普及规划、计划和政策措施；（二）组织和推动本行政区域内社会科学普及活动、相关学术研究、对外交流和人才培训；
列举前两项归类核对
-/
def check_2908167ed3f8_14 : Rule :=
  ⟨"社会科学界联合会是社会科学普及工作的重要力量，自治区、州（市、地）、县（市、区）社会科学界联合会具体履行下列职责", .member, "协助本级人民政府制定社会科学普及规划、计划和政策措施", "组织和推动本行政区域内社会科学普及活动、相关学术研究、对外交流和人才培训"⟩
theorem rule_2908167ed3f8_14 (e : Evidence) (i : Position) :
    review check_2908167ed3f8_14 e i = .listed ↔
    e.applies check_2908167ed3f8_14 i (words check_2908167ed3f8_14 i) = .yes ∧
    e.fact check_2908167ed3f8_14 i (words check_2908167ed3f8_14 i) = .yes :=
  positive_iff check_2908167ed3f8_14 e i
example : tests check_2908167ed3f8_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第十七条（节选）　对行政执法责任制落实情况的监督主要包括下列内容：（一）执法事项梳理情况；（二）执法职权分解情况；
列举前两项归类核对
-/
def check_a1852eeacfb2_17 : Rule :=
  ⟨"对行政执法责任制落实情况的监督主要包括下列内容", .member, "执法事项梳理情况", "执法职权分解情况"⟩
theorem rule_a1852eeacfb2_17 (e : Evidence) (i : Position) :
    review check_a1852eeacfb2_17 e i = .listed ↔
    e.applies check_a1852eeacfb2_17 i (words check_a1852eeacfb2_17 i) = .yes ∧
    e.fact check_a1852eeacfb2_17 i (words check_a1852eeacfb2_17 i) = .yes :=
  positive_iff check_a1852eeacfb2_17 e i
example : tests check_a1852eeacfb2_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第十六条（节选）　在铁路线路安全保护区内，禁止实施下列危害行为：（一）焚烧草木、垃圾、祭品等容易产生烟雾、粉尘、火焰的物质；（二）实施危及铁路安全的开垦土地行为；
列举前两项禁止核对
-/
def check_4dbc59060259_16 : Rule :=
  ⟨"在铁路线路安全保护区内，禁止实施下列危害行为", .ban, "焚烧草木、垃圾、祭品等容易产生烟雾、粉尘、火焰的物质", "实施危及铁路安全的开垦土地行为"⟩
theorem rule_4dbc59060259_16 (e : Evidence) (i : Position) :
    review check_4dbc59060259_16 e i = .prohibited ↔
    e.applies check_4dbc59060259_16 i (words check_4dbc59060259_16 i) = .yes ∧
    e.fact check_4dbc59060259_16 i (words check_4dbc59060259_16 i) = .yes :=
  positive_iff check_4dbc59060259_16 e i
example : tests check_4dbc59060259_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第六条（节选）　县级以上人民政府应当履行下列预防未成年人犯罪工作职责：（一）制定预防未成年人犯罪工作规划和年度计划；（二）建立预防未成年人犯罪工作统筹机制，根据实际情况确定具体牵头部门，并组织有关部门、人民团体和社会组织协同开展预防未成年人犯罪工作；
列举前两项分别核对
-/
def check_6ebf0ceac28a_6 : Rule :=
  ⟨"县级以上人民政府应当履行下列预防未成年人犯罪工作职责", .must, "制定预防未成年人犯罪工作规划和年度计划", "建立预防未成年人犯罪工作统筹机制，根据实际情况确定具体牵头部门，并组织有关部门、人民团体和社会组织协同开展预防未成年人犯罪工作"⟩
theorem rule_6ebf0ceac28a_6 (e : Evidence) (i : Position) :
    review check_6ebf0ceac28a_6 e i = .fulfilled ↔
    e.applies check_6ebf0ceac28a_6 i (words check_6ebf0ceac28a_6 i) = .yes ∧
    e.fact check_6ebf0ceac28a_6 i (words check_6ebf0ceac28a_6 i) = .yes :=
  positive_iff check_6ebf0ceac28a_6 e i
example : tests check_6ebf0ceac28a_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第八条（节选）　开发区管委会履行下列职责：（一）贯彻执行国家法律、法规和政策，制定和实施开发区有关管理规定；（二）根据石河子市经济和社会发展规划，编制开发区的发展规划，经市人民政府批准后组织实施；
列举前两项归类核对
-/
def check_a07bc7351f03_8 : Rule :=
  ⟨"开发区管委会履行下列职责", .member, "贯彻执行国家法律、法规和政策，制定和实施开发区有关管理规定", "根据石河子市经济和社会发展规划，编制开发区的发展规划，经市人民政府批准后组织实施"⟩
theorem rule_a07bc7351f03_8 (e : Evidence) (i : Position) :
    review check_a07bc7351f03_8 e i = .listed ↔
    e.applies check_a07bc7351f03_8 i (words check_a07bc7351f03_8 i) = .yes ∧
    e.fact check_a07bc7351f03_8 i (words check_a07bc7351f03_8 i) = .yes :=
  positive_iff check_a07bc7351f03_8 e i
example : tests check_a07bc7351f03_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
