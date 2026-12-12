import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第十三条（节选）　海南热带雨林国家公园保护对象包括：（一）热带雨林、热带季雨林等自然生态系统；（二）海南长臂猿、坡垒等野生动植物及其生境；
列举前两项归类核对
-/
def check_498efbd5e64d_13 : Rule :=
  ⟨"海南热带雨林国家公园保护对象包括", .member, "热带雨林、热带季雨林等自然生态系统", "海南长臂猿、坡垒等野生动植物及其生境"⟩
theorem rule_498efbd5e64d_13 (e : Evidence) (i : Position) :
    review check_498efbd5e64d_13 e i = .listed ↔
    e.applies check_498efbd5e64d_13 i (words check_498efbd5e64d_13 i) = .yes ∧
    e.fact check_498efbd5e64d_13 i (words check_498efbd5e64d_13 i) = .yes :=
  positive_iff check_498efbd5e64d_13 e i
example : tests check_498efbd5e64d_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第四条（节选）　省人大常委会联系省人大代表的主要内容：（一）听取省人大代表对宪法、法律法规和全国人大及其常委会决议、决定在本行政区域内贯彻实施情况的意见和建议；（二）听取省人大代表对省人大及其常委会决议、决定贯彻执行情况的意见和建议；
列举前两项归类核对
-/
def check_fcd7e591397f_4 : Rule :=
  ⟨"省人大常委会联系省人大代表的主要内容", .member, "听取省人大代表对宪法、法律法规和全国人大及其常委会决议、决定在本行政区域内贯彻实施情况的意见和建议", "听取省人大代表对省人大及其常委会决议、决定贯彻执行情况的意见和建议"⟩
theorem rule_fcd7e591397f_4 (e : Evidence) (i : Position) :
    review check_fcd7e591397f_4 e i = .listed ↔
    e.applies check_fcd7e591397f_4 i (words check_fcd7e591397f_4 i) = .yes ∧
    e.fact check_fcd7e591397f_4 i (words check_fcd7e591397f_4 i) = .yes :=
  positive_iff check_fcd7e591397f_4 e i
example : tests check_fcd7e591397f_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第十八条（节选）　对预算执行情况监督重点包括下列内容：（一）执行预算法等法律法规和本级人大及其常委会有关预算决议、决定情况；（二）预算批复和公开情况；
列举前两项归类核对
-/
def check_3becb9c2f46d_18 : Rule :=
  ⟨"对预算执行情况监督重点包括下列内容", .member, "执行预算法等法律法规和本级人大及其常委会有关预算决议、决定情况", "预算批复和公开情况"⟩
theorem rule_3becb9c2f46d_18 (e : Evidence) (i : Position) :
    review check_3becb9c2f46d_18 e i = .listed ↔
    e.applies check_3becb9c2f46d_18 i (words check_3becb9c2f46d_18 i) = .yes ∧
    e.fact check_3becb9c2f46d_18 i (words check_3becb9c2f46d_18 i) = .yes :=
  positive_iff check_3becb9c2f46d_18 e i
example : tests check_3becb9c2f46d_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第二十八条（节选）　县级以上人民政府应当在预算草案、预算调整方案、决算草案以及相关报告和说明中编报有关政府债务的内容：（一）在预算草案及报告中，应当包括上一年度本地区和本级政府债券发行、资金使用和偿还、债务风险情况，本年度本级举借政府债务的主要用途、偿债计划等情况；（二）预算执行情况报告应当包括本地区和本级政府债券发行、使用和管理、偿还以及风险管控情况，重大建设项目的实施进度和资金拨付使用情况；
列举前两项分别核对
-/
def check_3becb9c2f46d_28 : Rule :=
  ⟨"县级以上人民政府应当在预算草案、预算调整方案、决算草案以及相关报告和说明中编报有关政府债务的内容", .must, "在预算草案及报告中，应当包括上一年度本地区和本级政府债券发行、资金使用和偿还、债务风险情况，本年度本级举借政府债务的主要用途、偿债计划等情况", "预算执行情况报告应当包括本地区和本级政府债券发行、使用和管理、偿还以及风险管控情况，重大建设项目的实施进度和资金拨付使用情况"⟩
theorem rule_3becb9c2f46d_28 (e : Evidence) (i : Position) :
    review check_3becb9c2f46d_28 e i = .fulfilled ↔
    e.applies check_3becb9c2f46d_28 i (words check_3becb9c2f46d_28 i) = .yes ∧
    e.fact check_3becb9c2f46d_28 i (words check_3becb9c2f46d_28 i) = .yes :=
  positive_iff check_3becb9c2f46d_28 e i
example : tests check_3becb9c2f46d_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第九条（节选）　下列规范性文件，应当报送本级人大常委会备案：（一）省人民政府，海口市、三亚市、三沙市和儋州市人民政府制定的规章；（二）县级以上人民政府及其办公厅（室）制定的决定、命令、规定、办法、细则、意见、通知、通告等规范性文件；
列举前两项分别核对
-/
def check_df5c3177541b_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人大常委会备案", .must, "省人民政府，海口市、三亚市、三沙市和儋州市人民政府制定的规章", "县级以上人民政府及其办公厅（室）制定的决定、命令、规定、办法、细则、意见、通知、通告等规范性文件"⟩
theorem rule_df5c3177541b_9 (e : Evidence) (i : Position) :
    review check_df5c3177541b_9 e i = .fulfilled ↔
    e.applies check_df5c3177541b_9 i (words check_df5c3177541b_9 i) = .yes ∧
    e.fact check_df5c3177541b_9 i (words check_df5c3177541b_9 i) = .yes :=
  positive_iff check_df5c3177541b_9 e i
example : tests check_df5c3177541b_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人大常委会备案：（一）市、县（区）、自治县人民代表大会及其常委会作出的决议、决定等规范性文件；（二）乡、镇人民代表大会作出的决议、决定等规范性文件；
列举前两项分别核对
-/
def check_df5c3177541b_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人大常委会备案", .must, "市、县（区）、自治县人民代表大会及其常委会作出的决议、决定等规范性文件", "乡、镇人民代表大会作出的决议、决定等规范性文件"⟩
theorem rule_df5c3177541b_10 (e : Evidence) (i : Position) :
    review check_df5c3177541b_10 e i = .fulfilled ↔
    e.applies check_df5c3177541b_10 i (words check_df5c3177541b_10 i) = .yes ∧
    e.fact check_df5c3177541b_10 i (words check_df5c3177541b_10 i) = .yes :=
  positive_iff check_df5c3177541b_10 e i
example : tests check_df5c3177541b_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第五条（节选）　设立失业保险基金，其来源包括：（一）用人单位缴纳的失业保险费；（二）从业人员缴纳的失业保险费；
列举前两项归类核对
-/
def check_5be887f8ce9a_5 : Rule :=
  ⟨"设立失业保险基金，其来源包括", .member, "用人单位缴纳的失业保险费", "从业人员缴纳的失业保险费"⟩
theorem rule_5be887f8ce9a_5 (e : Evidence) (i : Position) :
    review check_5be887f8ce9a_5 e i = .listed ↔
    e.applies check_5be887f8ce9a_5 i (words check_5be887f8ce9a_5 i) = .yes ∧
    e.fact check_5be887f8ce9a_5 i (words check_5be887f8ce9a_5 i) = .yes :=
  positive_iff check_5be887f8ce9a_5 e i
example : tests check_5be887f8ce9a_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第二十三条（节选）　省、市、县、自治县失业保险经办机构具体办理失业保险业务，其主要职责是：（一）发放失业保险金及其他费用；（二）管理失业保险基金；
列举前两项归类核对
-/
def check_5be887f8ce9a_23 : Rule :=
  ⟨"省、市、县、自治县失业保险经办机构具体办理失业保险业务，其主要职责是", .member, "发放失业保险金及其他费用", "管理失业保险基金"⟩
theorem rule_5be887f8ce9a_23 (e : Evidence) (i : Position) :
    review check_5be887f8ce9a_23 e i = .listed ↔
    e.applies check_5be887f8ce9a_23 i (words check_5be887f8ce9a_23 i) = .yes ∧
    e.fact check_5be887f8ce9a_23 i (words check_5be887f8ce9a_23 i) = .yes :=
  positive_iff check_5be887f8ce9a_23 e i
example : tests check_5be887f8ce9a_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第十三条（节选）　通过申请审批方式取得海域使用权的，用海申请人应当按照规定向有审批权的人民政府自然资源和规划主管部门提交以下材料：（一）海域使用申请书；（二）海域使用论证材料；
列举前两项分别核对
-/
def check_8cd26a304bbc_13 : Rule :=
  ⟨"通过申请审批方式取得海域使用权的，用海申请人应当按照规定向有审批权的人民政府自然资源和规划主管部门提交以下材料", .must, "海域使用申请书", "海域使用论证材料"⟩
theorem rule_8cd26a304bbc_13 (e : Evidence) (i : Position) :
    review check_8cd26a304bbc_13 e i = .fulfilled ↔
    e.applies check_8cd26a304bbc_13 i (words check_8cd26a304bbc_13 i) = .yes ∧
    e.fact check_8cd26a304bbc_13 i (words check_8cd26a304bbc_13 i) = .yes :=
  positive_iff check_8cd26a304bbc_13 e i
example : tests check_8cd26a304bbc_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第二十三条（节选）　审计机关对本级预算执行、决算草案进行审计监督的主要内容：（一）财政部门按照本级人民代表大会批准的本级预算向本级各部门（含直属单位）批复预算的情况、本级预算执行中调整情况和预算收支变化情况；（二）财政、税务等预算收入征收部门，依照有关法律、法规和国家其他有关规定，征收预算收入情况；
列举前两项归类核对
-/
def check_c1ad6430e66b_23 : Rule :=
  ⟨"审计机关对本级预算执行、决算草案进行审计监督的主要内容", .member, "财政部门按照本级人民代表大会批准的本级预算向本级各部门（含直属单位）批复预算的情况、本级预算执行中调整情况和预算收支变化情况", "财政、税务等预算收入征收部门，依照有关法律、法规和国家其他有关规定，征收预算收入情况"⟩
theorem rule_c1ad6430e66b_23 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_23 e i = .listed ↔
    e.applies check_c1ad6430e66b_23 i (words check_c1ad6430e66b_23 i) = .yes ∧
    e.fact check_c1ad6430e66b_23 i (words check_c1ad6430e66b_23 i) = .yes :=
  positive_iff check_c1ad6430e66b_23 e i
example : tests check_c1ad6430e66b_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第二十四条（节选）　审计机关对本级其他财政收支进行审计监督的主要内容：（一）财政部门管理和使用的财政资金中未纳入预算管理的收入和支出；（二）本级各部门（含直属单位）管理和使用的财政资金中未纳入预算管理的收入和支出；
列举前两项归类核对
-/
def check_c1ad6430e66b_24 : Rule :=
  ⟨"审计机关对本级其他财政收支进行审计监督的主要内容", .member, "财政部门管理和使用的财政资金中未纳入预算管理的收入和支出", "本级各部门（含直属单位）管理和使用的财政资金中未纳入预算管理的收入和支出"⟩
theorem rule_c1ad6430e66b_24 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_24 e i = .listed ↔
    e.applies check_c1ad6430e66b_24 i (words check_c1ad6430e66b_24 i) = .yes ∧
    e.fact check_c1ad6430e66b_24 i (words check_c1ad6430e66b_24 i) = .yes :=
  positive_iff check_c1ad6430e66b_24 e i
example : tests check_c1ad6430e66b_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第二十六条（节选）　审计机关对与本级财政部门直接发生预算缴款、拨款关系的部门、单位预算执行情况和决算以及其他财政收支情况进行审计监督的主要内容：（一）预算经费收支、结余和专项资金的管理、使用情况；（二）各项行政事业性收费、罚没收入、经营收入和其他收入的真实、合法和管理情况；
列举前两项归类核对
-/
def check_c1ad6430e66b_26 : Rule :=
  ⟨"审计机关对与本级财政部门直接发生预算缴款、拨款关系的部门、单位预算执行情况和决算以及其他财政收支情况进行审计监督的主要内容", .member, "预算经费收支、结余和专项资金的管理、使用情况", "各项行政事业性收费、罚没收入、经营收入和其他收入的真实、合法和管理情况"⟩
theorem rule_c1ad6430e66b_26 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_26 e i = .listed ↔
    e.applies check_c1ad6430e66b_26 i (words check_c1ad6430e66b_26 i) = .yes ∧
    e.fact check_c1ad6430e66b_26 i (words check_c1ad6430e66b_26 i) = .yes :=
  positive_iff check_c1ad6430e66b_26 e i
example : tests check_c1ad6430e66b_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第三十一条（节选）　审计的主要内容：（一）项目开工前的审批程序、开工条件、建设单位资信及财务状况、资金来源及到位等情况；（二）项目招标投标情况；
列举前两项归类核对
-/
def check_c1ad6430e66b_31 : Rule :=
  ⟨"审计的主要内容", .member, "项目开工前的审批程序、开工条件、建设单位资信及财务状况、资金来源及到位等情况", "项目招标投标情况"⟩
theorem rule_c1ad6430e66b_31 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_31 e i = .listed ↔
    e.applies check_c1ad6430e66b_31 i (words check_c1ad6430e66b_31 i) = .yes ∧
    e.fact check_c1ad6430e66b_31 i (words check_c1ad6430e66b_31 i) = .yes :=
  positive_iff check_c1ad6430e66b_31 e i
example : tests check_c1ad6430e66b_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第三十五条（节选）　审计机关对公众资金审计的主要内容：（一）资金行政主管部门、征收机构、经办机构、财政专户管理机构执行国家有关法律、法规、规章和政策情况；（二）资金管理部门和机构内部控制制度建立和执行情况；
列举前两项归类核对
-/
def check_c1ad6430e66b_35 : Rule :=
  ⟨"审计机关对公众资金审计的主要内容", .member, "资金行政主管部门、征收机构、经办机构、财政专户管理机构执行国家有关法律、法规、规章和政策情况", "资金管理部门和机构内部控制制度建立和执行情况"⟩
theorem rule_c1ad6430e66b_35 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_35 e i = .listed ↔
    e.applies check_c1ad6430e66b_35 i (words check_c1ad6430e66b_35 i) = .yes ∧
    e.fact check_c1ad6430e66b_35 i (words check_c1ad6430e66b_35 i) = .yes :=
  positive_iff check_c1ad6430e66b_35 e i
example : tests check_c1ad6430e66b_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第三十七条（节选）　审计机关对审计管辖范围内的地方国有及国有资本占控股地位或者主导地位的企业进行审计监督的主要内容：（一）内部控制制度的建立健全及其有效情况；（二）资产、负债、所有者权益的真实、合法情况；
列举前两项归类核对
-/
def check_c1ad6430e66b_37 : Rule :=
  ⟨"审计机关对审计管辖范围内的地方国有及国有资本占控股地位或者主导地位的企业进行审计监督的主要内容", .member, "内部控制制度的建立健全及其有效情况", "资产、负债、所有者权益的真实、合法情况"⟩
theorem rule_c1ad6430e66b_37 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_37 e i = .listed ↔
    e.applies check_c1ad6430e66b_37 i (words check_c1ad6430e66b_37 i) = .yes ∧
    e.fact check_c1ad6430e66b_37 i (words check_c1ad6430e66b_37 i) = .yes :=
  positive_iff check_c1ad6430e66b_37 e i
example : tests check_c1ad6430e66b_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第三十八条（节选）　审计机关对审计管辖范围内的地方国有及国有资本占控股地位或者主导地位的金融机构进行审计监督的主要内容：（一）内部控制制度的建立健全及其有效情况；（二）资产、负债、所有者权益的真实、合法情况；
列举前两项归类核对
-/
def check_c1ad6430e66b_38 : Rule :=
  ⟨"审计机关对审计管辖范围内的地方国有及国有资本占控股地位或者主导地位的金融机构进行审计监督的主要内容", .member, "内部控制制度的建立健全及其有效情况", "资产、负债、所有者权益的真实、合法情况"⟩
theorem rule_c1ad6430e66b_38 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_38 e i = .listed ↔
    e.applies check_c1ad6430e66b_38 i (words check_c1ad6430e66b_38 i) = .yes ∧
    e.fact check_c1ad6430e66b_38 i (words check_c1ad6430e66b_38 i) = .yes :=
  positive_iff check_c1ad6430e66b_38 e i
example : tests check_c1ad6430e66b_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第四十一条（节选）　市、县（区）、自治县、乡镇主要负责人经济责任审计的主要内容包括：（一）本市、县（区）、自治县、乡镇财政收支的真实、合法、效益情况；（二）国有资产的管理和使用情况；
列举前两项归类核对
-/
def check_c1ad6430e66b_41 : Rule :=
  ⟨"市、县（区）、自治县、乡镇主要负责人经济责任审计的主要内容包括", .member, "本市、县（区）、自治县、乡镇财政收支的真实、合法、效益情况", "国有资产的管理和使用情况"⟩
theorem rule_c1ad6430e66b_41 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_41 e i = .listed ↔
    e.applies check_c1ad6430e66b_41 i (words check_c1ad6430e66b_41 i) = .yes ∧
    e.fact check_c1ad6430e66b_41 i (words check_c1ad6430e66b_41 i) = .yes :=
  positive_iff check_c1ad6430e66b_41 e i
example : tests check_c1ad6430e66b_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第四十二条（节选）　部门（系统）、单位主要负责人经济责任审计的主要内容包括：（一）本部门（系统）、本单位预算执行和其他财政收支、财务收支的真实、合法、效益情况；（二）重要投资项目的建设和管理情况；
列举前两项归类核对
-/
def check_c1ad6430e66b_42 : Rule :=
  ⟨"部门（系统）、单位主要负责人经济责任审计的主要内容包括", .member, "本部门（系统）、本单位预算执行和其他财政收支、财务收支的真实、合法、效益情况", "重要投资项目的建设和管理情况"⟩
theorem rule_c1ad6430e66b_42 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_42 e i = .listed ↔
    e.applies check_c1ad6430e66b_42 i (words check_c1ad6430e66b_42 i) = .yes ∧
    e.fact check_c1ad6430e66b_42 i (words check_c1ad6430e66b_42 i) = .yes :=
  positive_iff check_c1ad6430e66b_42 e i
example : tests check_c1ad6430e66b_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第四十三条（节选）　国有及国有资本占控股或主导地位的企业、金融机构的法定代表人、主要负责人经济责任审计的主要内容包括：（一）本企业、金融机构财务收支的真实、合法、效益情况；（二）有关内部控制制度的建立和执行情况；
列举前两项归类核对
-/
def check_c1ad6430e66b_43 : Rule :=
  ⟨"国有及国有资本占控股或主导地位的企业、金融机构的法定代表人、主要负责人经济责任审计的主要内容包括", .member, "本企业、金融机构财务收支的真实、合法、效益情况", "有关内部控制制度的建立和执行情况"⟩
theorem rule_c1ad6430e66b_43 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_43 e i = .listed ↔
    e.applies check_c1ad6430e66b_43 i (words check_c1ad6430e66b_43 i) = .yes ∧
    e.fact check_c1ad6430e66b_43 i (words check_c1ad6430e66b_43 i) = .yes :=
  positive_iff check_c1ad6430e66b_43 e i
example : tests check_c1ad6430e66b_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第四十四条（节选）　审计机关在进行经济责任审计时，应当重点审查被审计对象履行经济责任过程中的下列情况：（一）贯彻落实科学发展观，推动经济社会科学发展情况；（二）遵守有关经济法律、法规，贯彻执行国家有关经济工作方针政策和决策部署情况；
列举前两项分别核对
-/
def check_c1ad6430e66b_44 : Rule :=
  ⟨"审计机关在进行经济责任审计时，应当重点审查被审计对象履行经济责任过程中的下列情况", .must, "贯彻落实科学发展观，推动经济社会科学发展情况", "遵守有关经济法律、法规，贯彻执行国家有关经济工作方针政策和决策部署情况"⟩
theorem rule_c1ad6430e66b_44 (e : Evidence) (i : Position) :
    review check_c1ad6430e66b_44 e i = .fulfilled ↔
    e.applies check_c1ad6430e66b_44 i (words check_c1ad6430e66b_44 i) = .yes ∧
    e.fact check_c1ad6430e66b_44 i (words check_c1ad6430e66b_44 i) = .yes :=
  positive_iff check_c1ad6430e66b_44 e i
example : tests check_c1ad6430e66b_44 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第六条（节选）　河道采砂规划主要包括下列内容：（一）开采河段、河流、航道和航道保护范围现状；（二）砂石储量、分布、补给分析；
列举前两项归类核对
-/
def check_b021d08ccdaf_6 : Rule :=
  ⟨"河道采砂规划主要包括下列内容", .member, "开采河段、河流、航道和航道保护范围现状", "砂石储量、分布、补给分析"⟩
theorem rule_b021d08ccdaf_6 (e : Evidence) (i : Position) :
    review check_b021d08ccdaf_6 e i = .listed ↔
    e.applies check_b021d08ccdaf_6 i (words check_b021d08ccdaf_6 i) = .yes ∧
    e.fact check_b021d08ccdaf_6 i (words check_b021d08ccdaf_6 i) = .yes :=
  positive_iff check_b021d08ccdaf_6 e i
example : tests check_b021d08ccdaf_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第六条（节选）　县级以上人民政府应当设立由同级人民政府有关部门和相关单位组成的爱国卫生运动委员会（以下简称爱卫会），爱卫会是同级人民政府的议事机构，负责统一领导、统筹协调本行政区域内的爱国卫生工作，其主要职责是：（一）宣传、组织贯彻有关爱国卫生工作的法律、法规和政策；（二）规划、部署和协调本行政区域内的爱国卫生工作；
列举前两项归类核对
-/
def check_1e8dbf9f5a46_6 : Rule :=
  ⟨"县级以上人民政府应当设立由同级人民政府有关部门和相关单位组成的爱国卫生运动委员会（以下简称爱卫会），爱卫会是同级人民政府的议事机构，负责统一领导、统筹协调本行政区域内的爱国卫生工作，其主要职责是", .member, "宣传、组织贯彻有关爱国卫生工作的法律、法规和政策", "规划、部署和协调本行政区域内的爱国卫生工作"⟩
theorem rule_1e8dbf9f5a46_6 (e : Evidence) (i : Position) :
    review check_1e8dbf9f5a46_6 e i = .listed ↔
    e.applies check_1e8dbf9f5a46_6 i (words check_1e8dbf9f5a46_6 i) = .yes ∧
    e.fact check_1e8dbf9f5a46_6 i (words check_1e8dbf9f5a46_6 i) = .yes :=
  positive_iff check_1e8dbf9f5a46_6 e i
example : tests check_1e8dbf9f5a46_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第二十六条（节选）　自然保护区管理机构应当加强对自然保护区的保护和管理，履行以下主要职责：（一）贯彻执行国家和本省有关自然保护区的法律、法规、规章和政策；（二）制定自然保护区的各项管理制度，统一管理自然保护区；
列举前两项归类核对
-/
def check_91fccf5c65b4_26 : Rule :=
  ⟨"自然保护区管理机构应当加强对自然保护区的保护和管理，履行以下主要职责", .member, "贯彻执行国家和本省有关自然保护区的法律、法规、规章和政策", "制定自然保护区的各项管理制度，统一管理自然保护区"⟩
theorem rule_91fccf5c65b4_26 (e : Evidence) (i : Position) :
    review check_91fccf5c65b4_26 e i = .listed ↔
    e.applies check_91fccf5c65b4_26 i (words check_91fccf5c65b4_26 i) = .yes ∧
    e.fact check_91fccf5c65b4_26 i (words check_91fccf5c65b4_26 i) = .yes :=
  positive_iff check_91fccf5c65b4_26 e i
example : tests check_91fccf5c65b4_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南省非物质文化遗产规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a482b7ce3455
原文节选
第二条（节选）　包括：（一）琼侨歌谣等传统口头文学以及作为其载体的语言；（二）琼剧、儋州调声、临高渔歌、崖州民歌、黎族民歌、苗族民歌、海南八音器乐、黎族竹木器乐、黎族打柴舞、苗族盘皇舞、海南椰雕等传统戏剧、音乐、舞蹈、美术；
列举前两项归类核对
-/
def check_bd265aa28a01_2 : Rule :=
  ⟨"包括", .member, "琼侨歌谣等传统口头文学以及作为其载体的语言", "琼剧、儋州调声、临高渔歌、崖州民歌、黎族民歌、苗族民歌、海南八音器乐、黎族竹木器乐、黎族打柴舞、苗族盘皇舞、海南椰雕等传统戏剧、音乐、舞蹈、美术"⟩
theorem rule_bd265aa28a01_2 (e : Evidence) (i : Position) :
    review check_bd265aa28a01_2 e i = .listed ↔
    e.applies check_bd265aa28a01_2 i (words check_bd265aa28a01_2 i) = .yes ∧
    e.fact check_bd265aa28a01_2 i (words check_bd265aa28a01_2 i) = .yes :=
  positive_iff check_bd265aa28a01_2 e i
example : tests check_bd265aa28a01_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第十一条（节选）　国际船舶登记种类包括：（一）船舶所有权登记；（二）船舶国籍登记；
列举前两项归类核对
-/
def check_b4a055744cc3_11 : Rule :=
  ⟨"国际船舶登记种类包括", .member, "船舶所有权登记", "船舶国籍登记"⟩
theorem rule_b4a055744cc3_11 (e : Evidence) (i : Position) :
    review check_b4a055744cc3_11 e i = .listed ↔
    e.applies check_b4a055744cc3_11 i (words check_b4a055744cc3_11 i) = .yes ∧
    e.fact check_b4a055744cc3_11 i (words check_b4a055744cc3_11 i) = .yes :=
  positive_iff check_b4a055744cc3_11 e i
example : tests check_b4a055744cc3_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
