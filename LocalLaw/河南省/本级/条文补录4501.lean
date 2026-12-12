import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第九条（节选）　省辖市、县（市、区）产品质量监督抽查和定期监督检查计划，逐级报省产品质量监督部门批准后实施。
报批后单项程序核对
-/
def check_b58a1ca4ad30_9 : Rule := ⟨"省辖市、县（市、区）产品质量监督抽查和定期监督检查计划，逐级", "报", "省产品质量监督部门", .approval, .implement, none⟩
theorem rule_b58a1ca4ad30_9 (e : Evidence) : review check_b58a1ca4ad30_9 e = .met ↔ inOrder check_b58a1ca4ad30_9 e :=
  ordered_iff check_b58a1ca4ad30_9 e
example : tests check_b58a1ca4ad30_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第八条（节选）　保护区、准保护区范围的调整，由信阳市人民政府提出方案，报省人民政府批准后公布实施。
报批后两项程序核对
-/
def check_396681e8ad0c_8 : Rule := ⟨"保护区、准保护区范围的调整，由信阳市人民政府提出方案，", "报", "省人民政府", .approval, .publish, some .implement⟩
theorem rule_396681e8ad0c_8 (e : Evidence) : review check_396681e8ad0c_8 e = .met ↔ inOrder check_396681e8ad0c_8 e :=
  ordered_iff check_396681e8ad0c_8 e
example : tests check_396681e8ad0c_8 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第六十六条（节选）　设区的市的人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规相抵触的前提下，制定地方性法规，报省人民代表大会常务委员会批准后施行。
报批后单项程序核对
-/
def check_8f72b9c1c125_66 : Rule := ⟨"设区的市的人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规相抵触的前提下，制定地方性法规，", "报", "省人民代表大会常务委员会", .approval, .commence, none⟩
theorem rule_8f72b9c1c125_66 (e : Evidence) : review check_8f72b9c1c125_66 e = .met ↔ inOrder check_8f72b9c1c125_66 e :=
  ordered_iff check_8f72b9c1c125_66 e
example : tests check_8f72b9c1c125_66 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第八条（节选）　县级以上人民政府自然资源主管部门会同发展改革、环境保护、水利、交通运输、旅游、农业、林业、文物等部门和气象主管机构，根据本地区地质环境现状和上一级地质环境保护规划，编制本行政区域的地质环境保护规划以及矿山地质环境保护、地质灾害防治、地质遗迹保护、地质环境监测等专项规划，报本级人民政府批准后公布实施，
报批后两项程序核对
-/
def check_c9dd69faef50_8 : Rule := ⟨"县级以上人民政府自然资源主管部门会同发展改革、环境保护、水利、交通运输、旅游、农业、林业、文物等部门和气象主管机构，根据本地区地质环境现状和上一级地质环境保护规划，编制本行政区域的地质环境保护规划以及矿山地质环境保护、地质灾害防治、地质遗迹保护、地质环境监测等专项规划，", "报", "本级人民政府", .approval, .publish, some .implement⟩
theorem rule_c9dd69faef50_8 (e : Evidence) : review check_c9dd69faef50_8 e = .met ↔ inOrder check_c9dd69faef50_8 e :=
  ordered_iff check_c9dd69faef50_8 e
example : tests check_c9dd69faef50_8 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第二十二条（节选）　县级以上人民政府自然资源主管部门会同发展改革、建设、水利、交通运输等部门和气象主管机构，依据地质灾害防治规划，拟订年度地质灾害防治方案，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_c9dd69faef50_22 : Rule := ⟨"县级以上人民政府自然资源主管部门会同发展改革、建设、水利、交通运输等部门和气象主管机构，依据地质灾害防治规划，拟订年度地质灾害防治方案，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_c9dd69faef50_22 (e : Evidence) : review check_c9dd69faef50_22 e = .met ↔ inOrder check_c9dd69faef50_22 e :=
  ordered_iff check_c9dd69faef50_22 e
example : tests check_c9dd69faef50_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第十条（节选）　失业保险基金缺口分担办法由省人民政府财政部门会同省人民政府人力资源社会保障部门制定，报省人民政府同意后实施。
报批后单项程序核对
-/
def check_7cb307de9bd4_10 : Rule := ⟨"失业保险基金缺口分担办法由省人民政府财政部门会同省人民政府人力资源社会保障部门制定，", "报", "省人民政府", .consent, .implement, none⟩
theorem rule_7cb307de9bd4_10 (e : Evidence) : review check_7cb307de9bd4_10 e = .met ↔ inOrder check_7cb307de9bd4_10 e :=
  ordered_iff check_7cb307de9bd4_10 e
example : tests check_7cb307de9bd4_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第三十三条（节选）　国有林场管理的国有森林、林木以国有林场为单位，机关、团体、学校、部队和其他国有企事业单位，以及集体所有和农村居民自留山的森林、林木以县（市、区）为单位，铁路、公路、城建等部门组织营造并管理的森林、林木以省级系统主管部门为单位，编制森林年采伐限额，由省人民政府林业主管部门汇总平衡，经省人民政府审核，报国务院批准后施行。
报批后单项程序核对
-/
def check_e22dfacb51db_33 : Rule := ⟨"国有林场管理的国有森林、林木以国有林场为单位，机关、团体、学校、部队和其他国有企事业单位，以及集体所有和农村居民自留山的森林、林木以县（市、区）为单位，铁路、公路、城建等部门组织营造并管理的森林、林木以省级系统主管部门为单位，编制森林年采伐限额，由省人民政府林业主管部门汇总平衡，经省人民政府审核，", "报", "国务院", .approval, .commence, none⟩
theorem rule_e22dfacb51db_33 (e : Evidence) : review check_e22dfacb51db_33 e = .met ↔ inOrder check_e22dfacb51db_33 e :=
  ordered_iff check_e22dfacb51db_33 e
example : tests check_e22dfacb51db_33 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第十条（节选）　县级以上人民政府水行政主管部门会同有关部门根据开发利用水资源和防治水害的区域综合规划或流域综合规划，制定实施计划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_3241d34b8d9a_10 : Rule := ⟨"县级以上人民政府水行政主管部门会同有关部门根据开发利用水资源和防治水害的区域综合规划或流域综合规划，制定实施计划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_3241d34b8d9a_10 (e : Evidence) : review check_3241d34b8d9a_10 e = .met ↔ inOrder check_3241d34b8d9a_10 e :=
  ordered_iff check_3241d34b8d9a_10 e
example : tests check_3241d34b8d9a_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第四条（节选）　省地质矿产主管部门根据全国矿产资源规划组织有关部门编制省矿产资源地区开发规划，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_82a48a07c49f_4 : Rule := ⟨"省地质矿产主管部门根据全国矿产资源规划组织有关部门编制省矿产资源地区开发规划，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_82a48a07c49f_4 (e : Evidence) : review check_82a48a07c49f_4 e = .met ↔ inOrder check_82a48a07c49f_4 e :=
  ordered_iff check_82a48a07c49f_4 e
example : tests check_82a48a07c49f_4 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第二十七条（节选）　乡镇行政区域界线的标准画法图，由省人民政府民政部门和测绘地理信息主管部门共同拟定，报省人民政府批准后公布。
报批后单项程序核对
-/
def check_8d56befcd458_27 : Rule := ⟨"乡镇行政区域界线的标准画法图，由省人民政府民政部门和测绘地理信息主管部门共同拟定，", "报", "省人民政府", .approval, .publish, none⟩
theorem rule_8d56befcd458_27 (e : Evidence) : review check_8d56befcd458_27 e = .met ↔ inOrder check_8d56befcd458_27 e :=
  ordered_iff check_8d56befcd458_27 e
example : tests check_8d56befcd458_27 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第十条（节选）　省煤炭管理部门根据全国和省矿产资源规划，组织编制全省煤炭生产开发规划，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_8ea8d7d183af_10 : Rule := ⟨"省煤炭管理部门根据全国和省矿产资源规划，组织编制全省煤炭生产开发规划，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_8ea8d7d183af_10 (e : Evidence) : review check_8ea8d7d183af_10 e = .met ↔ inOrder check_8ea8d7d183af_10 e :=
  ordered_iff check_8ea8d7d183af_10 e
example : tests check_8ea8d7d183af_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第十二条（节选）　省级地震监测台网规划，由省人民政府地震工作主管部门根据全国地震监测台网总体规划和本省实际制定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_8ce0bf711ffe_12 : Rule := ⟨"省级地震监测台网规划，由省人民政府地震工作主管部门根据全国地震监测台网总体规划和本省实际制定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_8ce0bf711ffe_12 (e : Evidence) : review check_8ce0bf711ffe_12 e = .met ↔ inOrder check_8ce0bf711ffe_12 e :=
  ordered_iff check_8ce0bf711ffe_12 e
example : tests check_8ce0bf711ffe_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第二十三条（节选）　县级以上人民政府文化主管部门根据专家评审委员会的审议意见和公示结果，拟定本级非物质文化遗产代表性项目名录，报本级人民政府批准后向社会公布，
报批后单项程序核对
-/
def check_29e69fa4323d_23 : Rule := ⟨"县级以上人民政府文化主管部门根据专家评审委员会的审议意见和公示结果，拟定本级非物质文化遗产代表性项目名录，", "报", "本级人民政府", .approval, .publicNotice, none⟩
theorem rule_29e69fa4323d_23 (e : Evidence) : review check_29e69fa4323d_23 e = .met ↔ inOrder check_29e69fa4323d_23 e :=
  ordered_iff check_29e69fa4323d_23 e
example : tests check_29e69fa4323d_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
