import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第六十一条（节选）　发挥工会在维护职工权益、促进劳动关系和谐稳定方面的作用。
指定主体实际经办的核对
-/
def check_8238a70eabf2_61 : Rule :=
  ⟨"发挥工会", "发挥工会", "在维护职工权益、促进劳动关系和谐稳定方面的作用", .routine⟩
theorem rule_8238a70eabf2_61 (e : Evidence) :
    completed check_8238a70eabf2_61 e = true ↔ e.sameMatter = true ∧ e.conditions check_8238a70eabf2_61.scope = .yes ∧
    e.identity check_8238a70eabf2_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8238a70eabf2_61.office check_8238a70eabf2_61.task = .yes ∧
    e.recorded check_8238a70eabf2_61.office check_8238a70eabf2_61.task = .yes ∧ routeCheck check_8238a70eabf2_61.route e = .yes :=
  completed_iff check_8238a70eabf2_61 e
example : tests check_8238a70eabf2_61 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第七条（节选）　收费办法由省人民政府制定。
指定主体实际经办的核对
-/
def check_2b5ab6ebacc1_7 : Rule :=
  ⟨"收费办法由", "省人民政府", "制定", .routine⟩
theorem rule_2b5ab6ebacc1_7 (e : Evidence) :
    completed check_2b5ab6ebacc1_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_2b5ab6ebacc1_7.scope = .yes ∧
    e.identity check_2b5ab6ebacc1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2b5ab6ebacc1_7.office check_2b5ab6ebacc1_7.task = .yes ∧
    e.recorded check_2b5ab6ebacc1_7.office check_2b5ab6ebacc1_7.task = .yes ∧ routeCheck check_2b5ab6ebacc1_7.route e = .yes :=
  completed_iff check_2b5ab6ebacc1_7 e
example : tests check_2b5ab6ebacc1_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第十二条（节选）　学校根据教育行政部门核定的招生范围、办学规模和班生额招收学生，招生情况向社会公布，接受社会监督。
指定主体实际经办的核对
-/
def check_6d460a97e7f6_12 : Rule :=
  ⟨"学校", "学校", "根据教育行政部门核定的招生范围、办学规模和班生额招收学生，招生情况向社会公布，接受社会监督", .routine⟩
theorem rule_6d460a97e7f6_12 (e : Evidence) :
    completed check_6d460a97e7f6_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_6d460a97e7f6_12.scope = .yes ∧
    e.identity check_6d460a97e7f6_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6d460a97e7f6_12.office check_6d460a97e7f6_12.task = .yes ∧
    e.recorded check_6d460a97e7f6_12.office check_6d460a97e7f6_12.task = .yes ∧ routeCheck check_6d460a97e7f6_12.route e = .yes :=
  completed_iff check_6d460a97e7f6_12 e
example : tests check_6d460a97e7f6_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第六条（节选）　事业单位设立人事争议调解委员会，负责调解本单位发生的人事争议。
指定主体实际经办的核对
-/
def check_5182caef76ce_6 : Rule :=
  ⟨"事业单位", "事业单位", "设立人事争议调解委员会，负责调解本单位发生的人事争议", .routine⟩
theorem rule_5182caef76ce_6 (e : Evidence) :
    completed check_5182caef76ce_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_5182caef76ce_6.scope = .yes ∧
    e.identity check_5182caef76ce_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5182caef76ce_6.office check_5182caef76ce_6.task = .yes ∧
    e.recorded check_5182caef76ce_6.office check_5182caef76ce_6.task = .yes ∧ routeCheck check_5182caef76ce_6.route e = .yes :=
  completed_iff check_5182caef76ce_6 e
example : tests check_5182caef76ce_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第十九条（节选）　施工单位对交通建设工程施工质量安全负责。
指定主体实际经办的核对
-/
def check_88fe87251209_19 : Rule :=
  ⟨"施工单位", "施工单位", "对交通建设工程施工质量安全负责", .routine⟩
theorem rule_88fe87251209_19 (e : Evidence) :
    completed check_88fe87251209_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_88fe87251209_19.scope = .yes ∧
    e.identity check_88fe87251209_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_88fe87251209_19.office check_88fe87251209_19.task = .yes ∧
    e.recorded check_88fe87251209_19.office check_88fe87251209_19.task = .yes ∧ routeCheck check_88fe87251209_19.route e = .yes :=
  completed_iff check_88fe87251209_19 e
example : tests check_88fe87251209_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第十七条（节选）　省人大常委会的办事机构和工作机构承担执法检查监督的具体工作，并对被检查的单位贯彻执行省人大常委会关于执法检查监督决议、决定和改进工作的情况进行跟踪、督查。
指定主体实际经办的核对
-/
def check_7567bd1001b7_17 : Rule :=
  ⟨"省人大常委会的办事机构和工作机构", "省人大常委会的办事机构和工作机构", "承担执法检查监督的具体工作，并对被检查的单位贯彻执行省人大常委会关于执法检查监督决议、决定和改进工作的情况进行跟踪、督查", .routine⟩
theorem rule_7567bd1001b7_17 (e : Evidence) :
    completed check_7567bd1001b7_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_7567bd1001b7_17.scope = .yes ∧
    e.identity check_7567bd1001b7_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7567bd1001b7_17.office check_7567bd1001b7_17.task = .yes ∧
    e.recorded check_7567bd1001b7_17.office check_7567bd1001b7_17.task = .yes ∧ routeCheck check_7567bd1001b7_17.route e = .yes :=
  completed_iff check_7567bd1001b7_17 e
example : tests check_7567bd1001b7_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_4a0f2003a56d_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_4a0f2003a56d_4 (e : Evidence) :
    completed check_4a0f2003a56d_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a0f2003a56d_4.scope = .yes ∧
    e.identity check_4a0f2003a56d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a0f2003a56d_4.office check_4a0f2003a56d_4.task = .yes ∧
    e.recorded check_4a0f2003a56d_4.office check_4a0f2003a56d_4.task = .yes ∧ routeCheck check_4a0f2003a56d_4.route e = .yes :=
  completed_iff check_4a0f2003a56d_4 e
example : tests check_4a0f2003a56d_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第二十条（节选）　代表团审议议案和报告，采取代表团全体会议或者代表小组会议的形式。
指定主体实际经办的核对
-/
def check_5c39907991c8_20 : Rule :=
  ⟨"代表团", "代表团", "审议议案和报告，采取代表团全体会议或者代表小组会议的形式", .routine⟩
theorem rule_5c39907991c8_20 (e : Evidence) :
    completed check_5c39907991c8_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_5c39907991c8_20.scope = .yes ∧
    e.identity check_5c39907991c8_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5c39907991c8_20.office check_5c39907991c8_20.task = .yes ∧
    e.recorded check_5c39907991c8_20.office check_5c39907991c8_20.task = .yes ∧ routeCheck check_5c39907991c8_20.route e = .yes :=
  completed_iff check_5c39907991c8_20 e
example : tests check_5c39907991c8_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第十三条（节选）　住院伙食费由企业按当地规定的标准补贴。
指定主体实际经办的核对
-/
def check_f623fb229e98_13 : Rule :=
  ⟨"住院伙食费由", "企业", "按当地规定的标准补贴", .routine⟩
theorem rule_f623fb229e98_13 (e : Evidence) :
    completed check_f623fb229e98_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_f623fb229e98_13.scope = .yes ∧
    e.identity check_f623fb229e98_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f623fb229e98_13.office check_f623fb229e98_13.task = .yes ∧
    e.recorded check_f623fb229e98_13.office check_f623fb229e98_13.task = .yes ∧ routeCheck check_f623fb229e98_13.route e = .yes :=
  completed_iff check_f623fb229e98_13 e
example : tests check_f623fb229e98_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第十四条（节选）　人民法院依法审理涉及妨碍公平竞争的诉讼案件。
指定主体实际经办的核对
-/
def check_189e56389d61_14 : Rule :=
  ⟨"人民法院", "人民法院", "依法审理涉及妨碍公平竞争的诉讼案件", .routine⟩
theorem rule_189e56389d61_14 (e : Evidence) :
    completed check_189e56389d61_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_189e56389d61_14.scope = .yes ∧
    e.identity check_189e56389d61_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_189e56389d61_14.office check_189e56389d61_14.task = .yes ∧
    e.recorded check_189e56389d61_14.office check_189e56389d61_14.task = .yes ∧ routeCheck check_189e56389d61_14.route e = .yes :=
  completed_iff check_189e56389d61_14 e
example : tests check_189e56389d61_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第二十八条（节选）　审计部门依法对农业资金的投入部门、使用部门的财务收支的真实、合法和效益进行审计监督，并将审计结果向同级人大常委会报告。
指定主体实际经办的核对
-/
def check_f9c95c2d7e41_28 : Rule :=
  ⟨"审计部门", "审计部门", "依法对农业资金的投入部门、使用部门的财务收支的真实、合法和效益进行审计监督，并将审计结果向同级人大常委会报告", .routine⟩
theorem rule_f9c95c2d7e41_28 (e : Evidence) :
    completed check_f9c95c2d7e41_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_f9c95c2d7e41_28.scope = .yes ∧
    e.identity check_f9c95c2d7e41_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f9c95c2d7e41_28.office check_f9c95c2d7e41_28.task = .yes ∧
    e.recorded check_f9c95c2d7e41_28.office check_f9c95c2d7e41_28.task = .yes ∧ routeCheck check_f9c95c2d7e41_28.route e = .yes :=
  completed_iff check_f9c95c2d7e41_28 e
example : tests check_f9c95c2d7e41_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第二十一条（节选）　具体办法由省人民政府制定。
指定主体实际经办的核对
-/
def check_c793095b1b84_21 : Rule :=
  ⟨"具体办法由", "省人民政府", "制定", .routine⟩
theorem rule_c793095b1b84_21 (e : Evidence) :
    completed check_c793095b1b84_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_c793095b1b84_21.scope = .yes ∧
    e.identity check_c793095b1b84_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c793095b1b84_21.office check_c793095b1b84_21.task = .yes ∧
    e.recorded check_c793095b1b84_21.office check_c793095b1b84_21.task = .yes ∧ routeCheck check_c793095b1b84_21.route e = .yes :=
  completed_iff check_c793095b1b84_21 e
example : tests check_c793095b1b84_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第六条（节选）　未列入文物、档案、历史建筑、传统风貌建筑以及烈士纪念设施的华侨历史文化遗存，由设区的市、县（市、区）人民政府组织做好保护管理工作。
指定主体实际经办的核对
-/
def check_b7c73e090ffa_6 : Rule :=
  ⟨"未列入文物、档案、历史建筑、传统风貌建筑以及烈士纪念设施的华侨历史文化遗存，由", "设区的市、县（市、区）人民政府", "组织做好保护管理工作", .routine⟩
theorem rule_b7c73e090ffa_6 (e : Evidence) :
    completed check_b7c73e090ffa_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b7c73e090ffa_6.scope = .yes ∧
    e.identity check_b7c73e090ffa_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b7c73e090ffa_6.office check_b7c73e090ffa_6.task = .yes ∧
    e.recorded check_b7c73e090ffa_6.office check_b7c73e090ffa_6.task = .yes ∧ routeCheck check_b7c73e090ffa_6.route e = .yes :=
  completed_iff check_b7c73e090ffa_6 e
example : tests check_b7c73e090ffa_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第八条（节选）　省人民政府侨务主管部门设立华侨历史文化遗存保护专家库，为华侨历史文化遗存保护提供评审、论证、咨询、技术指导等服务。
指定主体实际经办的核对
-/
def check_b7c73e090ffa_8 : Rule :=
  ⟨"省人民政府侨务主管部门", "省人民政府侨务主管部门", "设立华侨历史文化遗存保护专家库，为华侨历史文化遗存保护提供评审、论证、咨询、技术指导等服务", .routine⟩
theorem rule_b7c73e090ffa_8 (e : Evidence) :
    completed check_b7c73e090ffa_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_b7c73e090ffa_8.scope = .yes ∧
    e.identity check_b7c73e090ffa_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b7c73e090ffa_8.office check_b7c73e090ffa_8.task = .yes ∧
    e.recorded check_b7c73e090ffa_8.office check_b7c73e090ffa_8.task = .yes ∧ routeCheck check_b7c73e090ffa_8.route e = .yes :=
  completed_iff check_b7c73e090ffa_8 e
example : tests check_b7c73e090ffa_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第十一条（节选）　华侨要求回本省定居的，由拟定居地的县级人民政府侨务主管部门受理。
指定主体实际经办的核对
-/
def check_adcfa1acd905_11 : Rule :=
  ⟨"华侨要求回本省定居的，由", "拟定居地的县级人民政府侨务主管部门", "受理", .routine⟩
theorem rule_adcfa1acd905_11 (e : Evidence) :
    completed check_adcfa1acd905_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_adcfa1acd905_11.scope = .yes ∧
    e.identity check_adcfa1acd905_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_adcfa1acd905_11.office check_adcfa1acd905_11.task = .yes ∧
    e.recorded check_adcfa1acd905_11.office check_adcfa1acd905_11.task = .yes ∧ routeCheck check_adcfa1acd905_11.route e = .yes :=
  completed_iff check_adcfa1acd905_11 e
example : tests check_adcfa1acd905_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第十六条（节选）　县、乡两级人民代表大会代表名额，由本级选举委员会根据本行政区域所辖各选区的人口数，按照每一代表所代表的城乡人口数相同的原则进行分配。
指定主体实际经办的核对
-/
def check_27c48bbf3fdd_16 : Rule :=
  ⟨"县、乡两级人民代表大会代表名额，由", "本级选举委员会", "根据本行政区域所辖各选区的人口数，按照每一代表所代表的城乡人口数相同的原则进行分配", .routine⟩
theorem rule_27c48bbf3fdd_16 (e : Evidence) :
    completed check_27c48bbf3fdd_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_27c48bbf3fdd_16.scope = .yes ∧
    e.identity check_27c48bbf3fdd_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_27c48bbf3fdd_16.office check_27c48bbf3fdd_16.task = .yes ∧
    e.recorded check_27c48bbf3fdd_16.office check_27c48bbf3fdd_16.task = .yes ∧ routeCheck check_27c48bbf3fdd_16.route e = .yes :=
  completed_iff check_27c48bbf3fdd_16 e
example : tests check_27c48bbf3fdd_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第四十七条（节选）　省人民政府对设区的市、县（市、区）人民政府土地利用和土地管理情况进行督察。
指定主体实际经办的核对
-/
def check_a6764ba02342_47 : Rule :=
  ⟨"省人民政府", "省人民政府", "对设区的市、县（市、区）人民政府土地利用和土地管理情况进行督察", .routine⟩
theorem rule_a6764ba02342_47 (e : Evidence) :
    completed check_a6764ba02342_47 e = true ↔ e.sameMatter = true ∧ e.conditions check_a6764ba02342_47.scope = .yes ∧
    e.identity check_a6764ba02342_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a6764ba02342_47.office check_a6764ba02342_47.task = .yes ∧
    e.recorded check_a6764ba02342_47.office check_a6764ba02342_47.task = .yes ∧ routeCheck check_a6764ba02342_47.route e = .yes :=
  completed_iff check_a6764ba02342_47 e
example : tests check_a6764ba02342_47 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第四条（节选）　省、设区的市人民政府生态环境主管部门对本行政区域内的土壤污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_6460a94dc013_4 : Rule :=
  ⟨"省、设区的市人民政府生态环境主管部门", "省、设区的市人民政府生态环境主管部门", "对本行政区域内的土壤污染防治工作实施统一监督管理", .routine⟩
theorem rule_6460a94dc013_4 (e : Evidence) :
    completed check_6460a94dc013_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_6460a94dc013_4.scope = .yes ∧
    e.identity check_6460a94dc013_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6460a94dc013_4.office check_6460a94dc013_4.task = .yes ∧
    e.recorded check_6460a94dc013_4.office check_6460a94dc013_4.task = .yes ∧ routeCheck check_6460a94dc013_4.route e = .yes :=
  completed_iff check_6460a94dc013_4 e
example : tests check_6460a94dc013_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第十九条（节选）　施工单位对施工现场的园林绿化负有保护责任。
指定主体实际经办的核对
-/
def check_437065f75dd8_19 : Rule :=
  ⟨"施工单位", "施工单位", "对施工现场的园林绿化负有保护责任", .routine⟩
theorem rule_437065f75dd8_19 (e : Evidence) :
    completed check_437065f75dd8_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_437065f75dd8_19.scope = .yes ∧
    e.identity check_437065f75dd8_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_437065f75dd8_19.office check_437065f75dd8_19.task = .yes ∧
    e.recorded check_437065f75dd8_19.office check_437065f75dd8_19.task = .yes ∧ routeCheck check_437065f75dd8_19.route e = .yes :=
  completed_iff check_437065f75dd8_19 e
example : tests check_437065f75dd8_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第十九条（节选）　本条例由各级地方总工会、产业工会监督实施。
指定主体实际经办的核对
-/
def check_397580c0f0a6_19 : Rule :=
  ⟨"本条例由", "各级地方总工会、产业工会", "监督实施", .routine⟩
theorem rule_397580c0f0a6_19 (e : Evidence) :
    completed check_397580c0f0a6_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_397580c0f0a6_19.scope = .yes ∧
    e.identity check_397580c0f0a6_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_397580c0f0a6_19.office check_397580c0f0a6_19.task = .yes ∧
    e.recorded check_397580c0f0a6_19.office check_397580c0f0a6_19.task = .yes ∧ routeCheck check_397580c0f0a6_19.route e = .yes :=
  completed_iff check_397580c0f0a6_19 e
example : tests check_397580c0f0a6_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第四十条（节选）　工会依法为所属工会和劳动者提供法律援助等法律服务。
指定主体实际经办的核对
-/
def check_e6a3cf3b0c02_40 : Rule :=
  ⟨"工会", "工会", "依法为所属工会和劳动者提供法律援助等法律服务", .routine⟩
theorem rule_e6a3cf3b0c02_40 (e : Evidence) :
    completed check_e6a3cf3b0c02_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6a3cf3b0c02_40.scope = .yes ∧
    e.identity check_e6a3cf3b0c02_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6a3cf3b0c02_40.office check_e6a3cf3b0c02_40.task = .yes ∧
    e.recorded check_e6a3cf3b0c02_40.office check_e6a3cf3b0c02_40.task = .yes ∧ routeCheck check_e6a3cf3b0c02_40.route e = .yes :=
  completed_iff check_e6a3cf3b0c02_40 e
example : tests check_e6a3cf3b0c02_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第六条（节选）　组织领导集会、游行、示威活动的人是集会、游行、示威的负责人。
指定主体实际经办的核对
-/
def check_1f0192212018_6 : Rule :=
  ⟨"组织", "组织", "领导集会、游行、示威活动的人是集会、游行、示威的负责人", .routine⟩
theorem rule_1f0192212018_6 (e : Evidence) :
    completed check_1f0192212018_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_1f0192212018_6.scope = .yes ∧
    e.identity check_1f0192212018_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1f0192212018_6.office check_1f0192212018_6.task = .yes ∧
    e.recorded check_1f0192212018_6.office check_1f0192212018_6.task = .yes ∧ routeCheck check_1f0192212018_6.route e = .yes :=
  completed_iff check_1f0192212018_6 e
example : tests check_1f0192212018_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第六十四条（节选）　审计机关依法对招标投标活动实行审计监督。
指定主体实际经办的核对
-/
def check_e6718b0a6d5c_64 : Rule :=
  ⟨"审计机关", "审计机关", "依法对招标投标活动实行审计监督", .routine⟩
theorem rule_e6718b0a6d5c_64 (e : Evidence) :
    completed check_e6718b0a6d5c_64 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6718b0a6d5c_64.scope = .yes ∧
    e.identity check_e6718b0a6d5c_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6718b0a6d5c_64.office check_e6718b0a6d5c_64.task = .yes ∧
    e.recorded check_e6718b0a6d5c_64.office check_e6718b0a6d5c_64.task = .yes ∧ routeCheck check_e6718b0a6d5c_64.route e = .yes :=
  completed_iff check_e6718b0a6d5c_64 e
example : tests check_e6718b0a6d5c_64 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第三十八条（节选）　网信部门负责统筹协调未成年人网络保护工作，并按照职责做好未成年人网络保护工作。
指定主体实际经办的核对
-/
def check_db4030f7699c_38 : Rule :=
  ⟨"网信部门", "网信部门", "负责统筹协调未成年人网络保护工作，并按照职责做好未成年人网络保护工作", .routine⟩
theorem rule_db4030f7699c_38 (e : Evidence) :
    completed check_db4030f7699c_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_db4030f7699c_38.scope = .yes ∧
    e.identity check_db4030f7699c_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db4030f7699c_38.office check_db4030f7699c_38.task = .yes ∧
    e.recorded check_db4030f7699c_38.office check_db4030f7699c_38.task = .yes ∧ routeCheck check_db4030f7699c_38.route e = .yes :=
  completed_iff check_db4030f7699c_38 e
example : tests check_db4030f7699c_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第八条（节选）　各级机关领导班子对机关效能建设工作负有全面领导责任，主要负责人承担主要领导责任，班子其他成员在分管工作范围内承担领导责任。
指定主体实际经办的核对
-/
def check_711703063382_8 : Rule :=
  ⟨"各级机关", "各级机关", "领导班子对机关效能建设工作负有全面领导责任，主要负责人承担主要领导责任，班子其他成员在分管工作范围内承担领导责任", .routine⟩
theorem rule_711703063382_8 (e : Evidence) :
    completed check_711703063382_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_711703063382_8.scope = .yes ∧
    e.identity check_711703063382_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_711703063382_8.office check_711703063382_8.task = .yes ∧
    e.recorded check_711703063382_8.office check_711703063382_8.task = .yes ∧ routeCheck check_711703063382_8.route e = .yes :=
  completed_iff check_711703063382_8 e
example : tests check_711703063382_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第六条（节选）　鼓励测绘单位依法建立行业协会，发挥服务、协调和行业自律作用，加强行业与政府、社会的联系，引导测绘单位依法经营、公平竞争，促进行业健康发展。
指定主体实际经办的核对
-/
def check_5ca802163610_6 : Rule :=
  ⟨"鼓励测绘单位", "鼓励测绘单位", "依法建立行业协会，发挥服务、协调和行业自律作用，加强行业与政府、社会的联系，引导测绘单位依法经营、公平竞争，促进行业健康发展", .routine⟩
theorem rule_5ca802163610_6 (e : Evidence) :
    completed check_5ca802163610_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_5ca802163610_6.scope = .yes ∧
    e.identity check_5ca802163610_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5ca802163610_6.office check_5ca802163610_6.task = .yes ∧
    e.recorded check_5ca802163610_6.office check_5ca802163610_6.task = .yes ∧ routeCheck check_5ca802163610_6.route e = .yes :=
  completed_iff check_5ca802163610_6 e
example : tests check_5ca802163610_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第四条（节选）　省人民政府交通主管部门主管全省港口工作，并可委托其所属的港口管理机构负责日常工作。
指定主体实际经办的核对
-/
def check_5ab1fd097ab2_4 : Rule :=
  ⟨"省人民政府交通主管部门", "省人民政府交通主管部门", "主管全省港口工作，并可委托其所属的港口管理机构负责日常工作", .routine⟩
theorem rule_5ab1fd097ab2_4 (e : Evidence) :
    completed check_5ab1fd097ab2_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_5ab1fd097ab2_4.scope = .yes ∧
    e.identity check_5ab1fd097ab2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5ab1fd097ab2_4.office check_5ab1fd097ab2_4.task = .yes ∧
    e.recorded check_5ab1fd097ab2_4.office check_5ab1fd097ab2_4.task = .yes ∧ routeCheck check_5ab1fd097ab2_4.route e = .yes :=
  completed_iff check_5ab1fd097ab2_4 e
example : tests check_5ab1fd097ab2_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第十八条（节选）　具体认定办法由省人民政府农业农村主管部门规定。
指定主体实际经办的核对
-/
def check_8bdf4ba8a836_18 : Rule :=
  ⟨"具体认定办法由", "省人民政府农业农村主管部门", "规定", .routine⟩
theorem rule_8bdf4ba8a836_18 (e : Evidence) :
    completed check_8bdf4ba8a836_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_8bdf4ba8a836_18.scope = .yes ∧
    e.identity check_8bdf4ba8a836_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8bdf4ba8a836_18.office check_8bdf4ba8a836_18.task = .yes ∧
    e.recorded check_8bdf4ba8a836_18.office check_8bdf4ba8a836_18.task = .yes ∧ routeCheck check_8bdf4ba8a836_18.route e = .yes :=
  completed_iff check_8bdf4ba8a836_18 e
example : tests check_8bdf4ba8a836_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第十条（节选）　地方各级人民政府、各类社会组织对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，以及对参与社会发展做出突出贡献的老年人，给予表彰或者奖励，并纳入道德模范等评选。
指定主体实际经办的核对
-/
def check_852b3b54a213_10 : Rule :=
  ⟨"地方各级人民政府、各类社会组织", "地方各级人民政府、各类社会组织", "对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，以及对参与社会发展做出突出贡献的老年人，给予表彰或者奖励，并纳入道德模范等评选", .routine⟩
theorem rule_852b3b54a213_10 (e : Evidence) :
    completed check_852b3b54a213_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_852b3b54a213_10.scope = .yes ∧
    e.identity check_852b3b54a213_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_852b3b54a213_10.office check_852b3b54a213_10.task = .yes ∧
    e.recorded check_852b3b54a213_10.office check_852b3b54a213_10.task = .yes ∧ routeCheck check_852b3b54a213_10.route e = .yes :=
  completed_iff check_852b3b54a213_10 e
example : tests check_852b3b54a213_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第六条（节选）　对突发食品安全事件处置中监督管理职责存在争议、尚未明确的事项，由地方各级食品安全委员会确定。
指定主体实际经办的核对
-/
def check_13c31f72871c_6 : Rule :=
  ⟨"对突发食品安全事件处置中监督管理职责存在争议、尚未明确的事项，由", "地方各级食品安全委员会", "确定", .routine⟩
theorem rule_13c31f72871c_6 (e : Evidence) :
    completed check_13c31f72871c_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_13c31f72871c_6.scope = .yes ∧
    e.identity check_13c31f72871c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_13c31f72871c_6.office check_13c31f72871c_6.task = .yes ∧
    e.recorded check_13c31f72871c_6.office check_13c31f72871c_6.task = .yes ∧ routeCheck check_13c31f72871c_6.route e = .yes :=
  completed_iff check_13c31f72871c_6 e
example : tests check_13c31f72871c_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
