import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第二十一条（节选）　乡、民族乡、镇人民代表大会举行会议时，主席团和人民政府可以提出属于本级人民代表大会职权范围内的议案，由主席团决定提交大会审议。
明列经办方与办理记录
-/
def check_6407868738d0_21 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会举行会议时，主席团和人民政府可以提出属于本级人民代表大会职权范围内的议案，", "主席团", .listed, "决定提交大会审议"⟩
theorem rule_6407868738d0_21 (e : Evidence) :
    recorded check_6407868738d0_21 e = true ↔ e.inScope check_6407868738d0_21.context = true ∧
      e.sameMatter = true ∧ required check_6407868738d0_21 e :=
  recorded_iff check_6407868738d0_21 e
example : tests check_6407868738d0_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第三十八条（节选）　代表资格审查委员会对代表辞职被接受、代表职务被罢免、代表迁出或者调离本行政区域等终止代表资格的情形以及暂停、恢复执行代表职务的情况，向乡、民族乡、镇人民代表大会报告，并由乡、民族乡、镇人民代表大会予以公告。
明列经办方与办理记录
-/
def check_6407868738d0_38 : Rule :=
  ⟨"代表资格审查委员会对代表辞职被接受、代表职务被罢免、代表迁出或者调离本行政区域等终止代表资格的情形以及暂停、恢复执行代表职务的情况，向乡、民族乡、镇人民代表大会报告，并", "乡、民族乡、镇人民代表大会", .listed, "予以公告"⟩
theorem rule_6407868738d0_38 (e : Evidence) :
    recorded check_6407868738d0_38 e = true ↔ e.inScope check_6407868738d0_38.context = true ∧
      e.sameMatter = true ∧ required check_6407868738d0_38 e :=
  recorded_iff check_6407868738d0_38 e
example : tests check_6407868738d0_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四十八条（节选）　常务委员会会议作出的决议、决定，通过的地方性法规及有关补选、辞职、罢免、人事任免等事项，及其发布的各类公告，由常务委员会予以公布，并应当在常务委员会公报和新疆日报、新疆广播电视台等媒体上及时刊登和发布。
明列经办方与办理记录
-/
def check_f9fdba8a2601_48 : Rule :=
  ⟨"常务委员会会议作出的决议、决定，通过的地方性法规及有关补选、辞职、罢免、人事任免等事项，及其发布的各类公告，", "常务委员会", .listed, "予以公布，并应当在常务委员会公报和新疆日报、新疆广播电视台等媒体上及时刊登和发布"⟩
theorem rule_f9fdba8a2601_48 (e : Evidence) :
    recorded check_f9fdba8a2601_48 e = true ↔ e.inScope check_f9fdba8a2601_48.context = true ∧
      e.sameMatter = true ∧ required check_f9fdba8a2601_48 e :=
  recorded_iff check_f9fdba8a2601_48 e
example : tests check_f9fdba8a2601_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第三十九条（节选）　县级以上地方人民政府对人民调解工作所需经费应当给予支持和保障，适当安排人民调解员补贴经费，补贴标准由县级以上人民政府司法行政部门与同级财政部门会商确定。
明列经办方与办理记录
-/
def check_9d83558788e6_39 : Rule :=
  ⟨"县级以上地方人民政府对人民调解工作所需经费应当给予支持和保障，适当安排人民调解员补贴经费，补贴标准", "县级以上人民政府司法行政部门与同级财政部门", .listed, "会商确定"⟩
theorem rule_9d83558788e6_39 (e : Evidence) :
    recorded check_9d83558788e6_39 e = true ↔ e.inScope check_9d83558788e6_39.context = true ∧
      e.sameMatter = true ∧ required check_9d83558788e6_39 e :=
  recorded_iff check_9d83558788e6_39 e
example : tests check_9d83558788e6_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第五十六条（节选）　违反行业规范的投诉、举报事项，由司法鉴定行业协会调查处理。
明列经办方与办理记录
-/
def check_4a59f2d6ac94_56 : Rule :=
  ⟨"违反行业规范的投诉、举报事项，", "司法鉴定行业协会", .listed, "调查处理"⟩
theorem rule_4a59f2d6ac94_56 (e : Evidence) :
    recorded check_4a59f2d6ac94_56 e = true ↔ e.inScope check_4a59f2d6ac94_56.context = true ∧
      e.sameMatter = true ∧ required check_4a59f2d6ac94_56 e :=
  recorded_iff check_4a59f2d6ac94_56 e
example : tests check_4a59f2d6ac94_56 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第十二条（节选）　保修期自供热设施竣工验收合格并投入运行之日起计算，未履行或者拖延履行供热设施保修责任的，保修期顺延，期间产生的费用由建设单位承担。
明列经办方与办理记录
-/
def check_ce80f8961a30_12 : Rule :=
  ⟨"保修期自供热设施竣工验收合格并投入运行之日起计算，未履行或者拖延履行供热设施保修责任的，保修期顺延，期间产生的费用", "建设单位", .listed, "承担"⟩
theorem rule_ce80f8961a30_12 (e : Evidence) :
    recorded check_ce80f8961a30_12 e = true ↔ e.inScope check_ce80f8961a30_12.context = true ∧
      e.sameMatter = true ∧ required check_ce80f8961a30_12 e :=
  recorded_iff check_ce80f8961a30_12 e
example : tests check_ce80f8961a30_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第十七条（节选）　在其他源流建设依法应当编制可行性研究报告的水工程，由有关水行政主管部门或者流域管理机构按照权限签署审查意见，并向塔管局备案。
备选经办方的同案记录
-/
def check_8786994bacf9_17 : Rule :=
  ⟨"在其他源流建设依法应当编制可行性研究报告的水工程，", "有关水行政主管部门", .either "流域管理机构", "按照权限签署审查意见，并向塔管局备案"⟩
theorem rule_8786994bacf9_17 (e : Evidence) :
    recorded check_8786994bacf9_17 e = true ↔ e.inScope check_8786994bacf9_17.context = true ∧
      e.sameMatter = true ∧ required check_8786994bacf9_17 e :=
  recorded_iff check_8786994bacf9_17 e
example : tests check_8786994bacf9_17 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第十四条（节选）　因城市规划和发展需要，将公路调整为城镇道路的，公路管理机构应当向市政建设主管部门办理该路段的移交手续，并由市政建设主管部门负责养护、管理。
明列经办方与办理记录
-/
def check_abedd4760fa5_14 : Rule :=
  ⟨"因城市规划和发展需要，将公路调整为城镇道路的，公路管理机构应当向市政建设主管部门办理该路段的移交手续，并", "市政建设主管部门", .listed, "负责养护、管理"⟩
theorem rule_abedd4760fa5_14 (e : Evidence) :
    recorded check_abedd4760fa5_14 e = true ↔ e.inScope check_abedd4760fa5_14.context = true ∧
      e.sameMatter = true ∧ required check_abedd4760fa5_14 e :=
  recorded_iff check_abedd4760fa5_14 e
example : tests check_abedd4760fa5_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第四十六条（节选）　对执法检查中发现的涉嫌违法问题和收到的群众来信，由常务委员会办事机构统一转交有关机关研究处理。
明列经办方与办理记录
-/
def check_6b08f83b555a_46 : Rule :=
  ⟨"对执法检查中发现的涉嫌违法问题和收到的群众来信，", "常务委员会办事机构", .listed, "统一转交有关机关研究处理"⟩
theorem rule_6b08f83b555a_46 (e : Evidence) :
    recorded check_6b08f83b555a_46 e = true ↔ e.inScope check_6b08f83b555a_46.context = true ∧
      e.sameMatter = true ∧ required check_6b08f83b555a_46 e :=
  recorded_iff check_6b08f83b555a_46 e
example : tests check_6b08f83b555a_46 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第四十四条（节选）　城乡规划行政主管部门受理临时建设规划许可申请时，应当明确告知申请人批准临时建设的条件、临时建设的使用期限以及使用期限届满前自行拆除的法律义务等，由申请人作出书面承诺。
明列经办方与办理记录
-/
def check_751548831eca_44 : Rule :=
  ⟨"城乡规划行政主管部门受理临时建设规划许可申请时，应当明确告知申请人批准临时建设的条件、临时建设的使用期限以及使用期限届满前自行拆除的法律义务等，", "申请人", .listed, "作出书面承诺"⟩
theorem rule_751548831eca_44 (e : Evidence) :
    recorded check_751548831eca_44 e = true ↔ e.inScope check_751548831eca_44.context = true ∧
      e.sameMatter = true ∧ required check_751548831eca_44 e :=
  recorded_iff check_751548831eca_44 e
example : tests check_751548831eca_44 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第六条（节选）　居民委员会的设立、撤销和规模调整，由镇人民政府、街道办事处提出，报不设区的市、市辖区、县人民政府批准。
明列经办方与办理记录
-/
def check_e7cb6bfaa6d1_6 : Rule :=
  ⟨"居民委员会的设立、撤销和规模调整，", "镇人民政府、街道办事处", .listed, "提出，报不设区的市、市辖区、县人民政府批准"⟩
theorem rule_e7cb6bfaa6d1_6 (e : Evidence) :
    recorded check_e7cb6bfaa6d1_6 e = true ↔ e.inScope check_e7cb6bfaa6d1_6.context = true ∧
      e.sameMatter = true ∧ required check_e7cb6bfaa6d1_6 e :=
  recorded_iff check_e7cb6bfaa6d1_6 e
example : tests check_e7cb6bfaa6d1_6 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第十八条（节选）　按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织应当落实档案工作责任制，建立由分管档案工作的单位负责人、档案管理机构以及相关机构负责人组成的档案工作协调机制，协调处理本单位、本系统档案工作重要事项。
明列经办方与办理记录
-/
def check_0a95932082e7_18 : Rule :=
  ⟨"按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织应当落实档案工作责任制，建立", "分管档案工作的单位", .listed, "负责人、档案管理机构以及相关机构负责人组成的档案工作协调机制，协调处理本单位、本系统档案工作重要事项"⟩
theorem rule_0a95932082e7_18 (e : Evidence) :
    recorded check_0a95932082e7_18 e = true ↔ e.inScope check_0a95932082e7_18.context = true ∧
      e.sameMatter = true ∧ required check_0a95932082e7_18 e :=
  recorded_iff check_0a95932082e7_18 e
example : tests check_0a95932082e7_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第七条（节选）　对在水土保持工作中成绩显著的单位和个人，由县级以上人民政府给予表彰和奖励。
明列经办方与办理记录
-/
def check_8e3612cdba1d_7 : Rule :=
  ⟨"对在水土保持工作中成绩显著的单位和个人，", "县级以上人民政府", .listed, "给予表彰和奖励"⟩
theorem rule_8e3612cdba1d_7 (e : Evidence) :
    recorded check_8e3612cdba1d_7 e = true ↔ e.inScope check_8e3612cdba1d_7.context = true ∧
      e.sameMatter = true ∧ required check_8e3612cdba1d_7 e :=
  recorded_iff check_8e3612cdba1d_7 e
example : tests check_8e3612cdba1d_7 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第二十六条（节选）　具体投票方式由村民代表会议讨论决定。
明列经办方与办理记录
-/
def check_dbf913d3f972_26 : Rule :=
  ⟨"具体投票方式", "村民代表会议", .listed, "讨论决定"⟩
theorem rule_dbf913d3f972_26 (e : Evidence) :
    recorded check_dbf913d3f972_26 e = true ↔ e.inScope check_dbf913d3f972_26.context = true ∧
      e.sameMatter = true ∧ required check_dbf913d3f972_26 e :=
  recorded_iff check_dbf913d3f972_26 e
example : tests check_dbf913d3f972_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第十条（节选）　河道整治规划按河道主管权限由各级河道主管机关会同有关部门编制，报同级人民政府批准后实施。
牵头方与会同方的同案记录
-/
def check_4345d7e6c99b_10 : Rule :=
  ⟨"河道整治规划按河道主管权限", "各级河道主管机关", .joined "有关部门", "编制，报同级人民政府批准后实施"⟩
theorem rule_4345d7e6c99b_10 (e : Evidence) :
    recorded check_4345d7e6c99b_10 e = true ↔ e.inScope check_4345d7e6c99b_10.context = true ∧
      e.sameMatter = true ∧ required check_4345d7e6c99b_10 e :=
  recorded_iff check_4345d7e6c99b_10 e
example : tests check_4345d7e6c99b_10 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八十条（节选）　老旧住宅区的范围，由县（市、区）人民政府确定。
明列经办方与办理记录
-/
def check_4ff48313a194_80 : Rule :=
  ⟨"老旧住宅区的范围，", "县（市、区）人民政府", .listed, "确定"⟩
theorem rule_4ff48313a194_80 (e : Evidence) :
    recorded check_4ff48313a194_80 e = true ↔ e.inScope check_4ff48313a194_80.context = true ∧
      e.sameMatter = true ∧ required check_4ff48313a194_80 e :=
  recorded_iff check_4ff48313a194_80 e
example : tests check_4ff48313a194_80 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第十五条（节选）　申请进行下列地质矿产勘查的，由自治区地质矿产主管部门办理勘查登记、颁发勘查许可证。
明列经办方与办理记录
-/
def check_262cd64c1084_15 : Rule :=
  ⟨"申请进行下列地质矿产勘查的，", "自治区地质矿产主管部门", .listed, "办理勘查登记、颁发勘查许可证"⟩
theorem rule_262cd64c1084_15 (e : Evidence) :
    recorded check_262cd64c1084_15 e = true ↔ e.inScope check_262cd64c1084_15.context = true ∧
      e.sameMatter = true ∧ required check_262cd64c1084_15 e :=
  recorded_iff check_262cd64c1084_15 e
example : tests check_262cd64c1084_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e8fa32dd
原文节选
第十三条（节选）　计量监督检查由县级以上市场监督管理部门组织实施。
明列经办方与办理记录
-/
def check_5b2bb085cd4e_13 : Rule :=
  ⟨"计量监督检查", "县级以上市场监督管理部门", .listed, "组织实施"⟩
theorem rule_5b2bb085cd4e_13 (e : Evidence) :
    recorded check_5b2bb085cd4e_13 e = true ↔ e.inScope check_5b2bb085cd4e_13.context = true ∧
      e.sameMatter = true ∧ required check_5b2bb085cd4e_13 e :=
  recorded_iff check_5b2bb085cd4e_13 e
example : tests check_5b2bb085cd4e_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第十条（节选）　提供邮政普遍服务的邮政设施用地，由县级以上人民政府按照国家有关规定划拨。
明列经办方与办理记录
-/
def check_2a37d639f7de_10 : Rule :=
  ⟨"提供邮政普遍服务的邮政设施用地，", "县级以上人民政府", .listed, "按照国家有关规定划拨"⟩
theorem rule_2a37d639f7de_10 (e : Evidence) :
    recorded check_2a37d639f7de_10 e = true ↔ e.inScope check_2a37d639f7de_10.context = true ∧
      e.sameMatter = true ∧ required check_2a37d639f7de_10 e :=
  recorded_iff check_2a37d639f7de_10 e
example : tests check_2a37d639f7de_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第十三条（节选）　县（市）野生植物行政主管部门应当根据野生植物资源保护发展规划，于每年年底以前向州、市(地)野生植物行政主管部门提出下年度适宜采集的野生植物的种类、数量的方案，经州、市(地)野生植物行政主管部门审核后上报，由自治区野生植物行政主管部门确定自治区野生植物年度采集限额，并向社会公布。
明列经办方与办理记录
-/
def check_e2f21b789202_13 : Rule :=
  ⟨"县（市）野生植物行政主管部门应当根据野生植物资源保护发展规划，于每年年底以前向州、市(地)野生植物行政主管部门提出下年度适宜采集的野生植物的种类、数量的方案，经州、市(地)野生植物行政主管部门审核后上报，", "自治区野生植物行政主管部门", .listed, "确定自治区野生植物年度采集限额，并向社会公布"⟩
theorem rule_e2f21b789202_13 (e : Evidence) :
    recorded check_e2f21b789202_13 e = true ↔ e.inScope check_e2f21b789202_13.context = true ∧
      e.sameMatter = true ∧ required check_e2f21b789202_13 e :=
  recorded_iff check_e2f21b789202_13 e
example : tests check_e2f21b789202_13 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第二十三条（节选）　协商不成的，由县级人民政府依法处理。
明列经办方与办理记录
-/
def check_4dbc59060259_23 : Rule :=
  ⟨"协商不成的，", "县级人民政府", .listed, "依法处理"⟩
theorem rule_4dbc59060259_23 (e : Evidence) :
    recorded check_4dbc59060259_23 e = true ↔ e.inScope check_4dbc59060259_23.context = true ∧
      e.sameMatter = true ∧ required check_4dbc59060259_23 e :=
  recorded_iff check_4dbc59060259_23 e
example : tests check_4dbc59060259_23 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第三十三条（节选）　对有严重不良行为的未成年人，其父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育行政部门提出申请，经专门教育指导委员会评估同意后，由教育行政部门决定送入专门学校（班级）接受专门教育。
明列经办方与办理记录
-/
def check_6ebf0ceac28a_33 : Rule :=
  ⟨"对有严重不良行为的未成年人，其父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育行政部门提出申请，经专门教育指导委员会评估同意后，", "教育行政部门", .listed, "决定送入专门学校（班级）接受专门教育"⟩
theorem rule_6ebf0ceac28a_33 (e : Evidence) :
    recorded check_6ebf0ceac28a_33 e = true ↔ e.inScope check_6ebf0ceac28a_33.context = true ∧
      e.sameMatter = true ∧ required check_6ebf0ceac28a_33 e :=
  recorded_iff check_6ebf0ceac28a_33 e
example : tests check_6ebf0ceac28a_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第十二条（节选）　开发区内的规划、建设、房产、土地等管理中应当收取的各项费用由开发区管委会收取，除依法应上缴国家外，用于开发区范围内基础设施建设。
明列经办方与办理记录
-/
def check_a07bc7351f03_12 : Rule :=
  ⟨"开发区内的规划、建设、房产、土地等管理中应当收取的各项费用", "开发区管委会", .listed, "收取，除依法应上缴国家外，用于开发区范围内基础设施建设"⟩
theorem rule_a07bc7351f03_12 (e : Evidence) :
    recorded check_a07bc7351f03_12 e = true ↔ e.inScope check_a07bc7351f03_12.context = true ∧
      e.sameMatter = true ∧ required check_a07bc7351f03_12 e :=
  recorded_iff check_a07bc7351f03_12 e
example : tests check_a07bc7351f03_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
