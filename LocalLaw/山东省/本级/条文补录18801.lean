import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第二十八条（节选）　县级以上人民政府有关部门及其工作人员不履行本条例规定职责的，根据情节轻重，由本级人民政府对部门直接负责的主管人员和其他直接责任人员给予批评教育或者行政处分。
事项与原文指定办理方
-/
def check_fcd91a0acfee_28 : Rule :=
  ⟨"县级以上人民政府有关部门及其工作人员不履行本条例规定职责的，根据情节轻重，", "由本级人民政府对部门直接负责的主管人员和其他直接责任人员给予批评教育或者行政处分", .assignment⟩
theorem rule_fcd91a0acfee_28 (e : Evidence) :
    applyRule check_fcd91a0acfee_28 e = result check_fcd91a0acfee_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fcd91a0acfee_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fcd91a0acfee_28.response = .yes :=
  triggered_iff check_fcd91a0acfee_28 e
example : tests check_fcd91a0acfee_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第五条（节选）　对农村集体经济的审计监督权，依照本条例规定，由有关机关独立行使，不受任何行政机关、社会团体和个人的干涉。
事项与原文指定办理方
-/
def check_7333a7e5c99c_5 : Rule :=
  ⟨"对农村集体经济的审计监督权，依照本条例规定，", "由有关机关独立行使，不受任何行政机关、社会团体和个人的干涉", .assignment⟩
theorem rule_7333a7e5c99c_5 (e : Evidence) :
    applyRule check_7333a7e5c99c_5 e = result check_7333a7e5c99c_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7333a7e5c99c_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7333a7e5c99c_5.response = .yes :=
  triggered_iff check_7333a7e5c99c_5 e
example : tests check_7333a7e5c99c_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第二十二条（节选）　职业安全监察、矿山安全监察、职业卫生监察、特种设备安全监察，由其主管部门按照各自职责，依照有关法律、法规的规定执行。
事项与原文指定办理方
-/
def check_87fc29f19990_22 : Rule :=
  ⟨"职业安全监察、矿山安全监察、职业卫生监察、特种设备安全监察，", "由其主管部门按照各自职责，依照有关法律、法规的规定执行", .assignment⟩
theorem rule_87fc29f19990_22 (e : Evidence) :
    applyRule check_87fc29f19990_22 e = result check_87fc29f19990_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87fc29f19990_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87fc29f19990_22.response = .yes :=
  triggered_iff check_87fc29f19990_22 e
example : tests check_87fc29f19990_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第四条（节选）　县乡两级人民代表大会的代表，由选民直接选举。
事项与原文指定办理方
-/
def check_1e09e07284c3_4 : Rule :=
  ⟨"县乡两级人民代表大会的代表，", "由选民直接选举", .assignment⟩
theorem rule_1e09e07284c3_4 (e : Evidence) :
    applyRule check_1e09e07284c3_4 e = result check_1e09e07284c3_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e09e07284c3_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e09e07284c3_4.response = .yes :=
  triggered_iff check_1e09e07284c3_4 e
example : tests check_1e09e07284c3_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第十一条（节选）　不设区的市、市辖区、县的人民代表大会代表的具体名额，由省人民代表大会常务委员会依照本细则确定，报全国人民代表大会常务委员会备案；
事项与原文指定办理方
-/
def check_1e09e07284c3_11 : Rule :=
  ⟨"不设区的市、市辖区、县的人民代表大会代表的具体名额，", "由省人民代表大会常务委员会依照本细则确定，报全国人民代表大会常务委员会备案", .assignment⟩
theorem rule_1e09e07284c3_11 (e : Evidence) :
    applyRule check_1e09e07284c3_11 e = result check_1e09e07284c3_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e09e07284c3_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e09e07284c3_11.response = .yes :=
  triggered_iff check_1e09e07284c3_11 e
example : tests check_1e09e07284c3_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第二十条（节选）　选区下设若干选民小组，组长由选民推选。
事项与原文指定办理方
-/
def check_1e09e07284c3_20 : Rule :=
  ⟨"选区下设若干选民小组，组长", "由选民推选", .assignment⟩
theorem rule_1e09e07284c3_20 (e : Evidence) :
    applyRule check_1e09e07284c3_20 e = result check_1e09e07284c3_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e09e07284c3_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e09e07284c3_20.response = .yes :=
  triggered_iff check_1e09e07284c3_20 e
example : tests check_1e09e07284c3_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第五十二条（节选）　对有不良信息记录的加害人，由有关部门或者机构依法对其个人采取惩戒措施。
事项与原文指定办理方
-/
def check_056e36bc6b07_52 : Rule :=
  ⟨"对有不良信息记录的加害人，", "由有关部门或者机构依法对其个人采取惩戒措施", .assignment⟩
theorem rule_056e36bc6b07_52 (e : Evidence) :
    applyRule check_056e36bc6b07_52 e = result check_056e36bc6b07_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_056e36bc6b07_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_056e36bc6b07_52.response = .yes :=
  triggered_iff check_056e36bc6b07_52 e
example : tests check_056e36bc6b07_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第十四条（节选）　国家机关、社会团体、企业事业单位，招收和录用有拒绝和逃避服兵役行为的公民，由县级兵役机关责令改正；
事项与原文指定办理方
-/
def check_75da99fbd1ba_14 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位，招收和录用有拒绝和逃避服兵役行为的公民，", "由县级兵役机关责令改正", .assignment⟩
theorem rule_75da99fbd1ba_14 (e : Evidence) :
    applyRule check_75da99fbd1ba_14 e = result check_75da99fbd1ba_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75da99fbd1ba_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75da99fbd1ba_14.response = .yes :=
  triggered_iff check_75da99fbd1ba_14 e
example : tests check_75da99fbd1ba_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第十六条（节选）　对未完成征兵任务的单位，由其上级人民政府或者上级兵役机关给予通报批评，取消当年评选双拥模范单位或者征兵工作先进单位的资格；
事项与原文指定办理方
-/
def check_75da99fbd1ba_16 : Rule :=
  ⟨"对未完成征兵任务的单位，", "由其上级人民政府或者上级兵役机关给予通报批评，取消当年评选双拥模范单位或者征兵工作先进单位的资格", .assignment⟩
theorem rule_75da99fbd1ba_16 (e : Evidence) :
    applyRule check_75da99fbd1ba_16 e = result check_75da99fbd1ba_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_75da99fbd1ba_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_75da99fbd1ba_16.response = .yes :=
  triggered_iff check_75da99fbd1ba_16 e
example : tests check_75da99fbd1ba_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第十五条（节选）　具体办法由省人民政府生态环境主管部门会同公安机关制定。
事项与原文指定办理方
-/
def check_8020718a9deb_15 : Rule :=
  ⟨"具体办法", "由省人民政府生态环境主管部门会同公安机关制定", .assignment⟩
theorem rule_8020718a9deb_15 (e : Evidence) :
    applyRule check_8020718a9deb_15 e = result check_8020718a9deb_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8020718a9deb_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8020718a9deb_15.response = .yes :=
  triggered_iff check_8020718a9deb_15 e
example : tests check_8020718a9deb_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第十二条（节选）　新兴行业、领域的消防安全行业管理，由县级以上人民政府确定的主管部门负责。
事项与原文指定办理方
-/
def check_ca9dd422bfcd_12 : Rule :=
  ⟨"新兴行业、领域的消防安全行业管理，", "由县级以上人民政府确定的主管部门负责", .assignment⟩
theorem rule_ca9dd422bfcd_12 (e : Evidence) :
    applyRule check_ca9dd422bfcd_12 e = result check_ca9dd422bfcd_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca9dd422bfcd_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca9dd422bfcd_12.response = .yes :=
  triggered_iff check_ca9dd422bfcd_12 e
example : tests check_ca9dd422bfcd_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第三十条（节选）　患有职业病的劳动者没有参加工伤保险的，其检查和治疗费用，由造成该职业病的用人单位承担。
事项与原文指定办理方
-/
def check_35c975c35eb8_30 : Rule :=
  ⟨"患有职业病的劳动者没有参加工伤保险的，其检查和治疗费用，", "由造成该职业病的用人单位承担", .assignment⟩
theorem rule_35c975c35eb8_30 (e : Evidence) :
    applyRule check_35c975c35eb8_30 e = result check_35c975c35eb8_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35c975c35eb8_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35c975c35eb8_30.response = .yes :=
  triggered_iff check_35c975c35eb8_30 e
example : tests check_35c975c35eb8_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第二十五条（节选）　著作权纠纷由设区的市著作权行政管理部门管辖；
事项与原文指定办理方
-/
def check_db26ec271489_25 : Rule :=
  ⟨"著作权纠纷", "由设区的市著作权行政管理部门管辖", .assignment⟩
theorem rule_db26ec271489_25 (e : Evidence) :
    applyRule check_db26ec271489_25 e = result check_db26ec271489_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db26ec271489_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db26ec271489_25.response = .yes :=
  triggered_iff check_db26ec271489_25 e
example : tests check_db26ec271489_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第二十六条（节选）　申请调解著作权纠纷，由被申请人住所地或者侵权行为地的著作权行政管理部门管辖；
事项与原文指定办理方
-/
def check_db26ec271489_26 : Rule :=
  ⟨"申请调解著作权纠纷，", "由被申请人住所地或者侵权行为地的著作权行政管理部门管辖", .assignment⟩
theorem rule_db26ec271489_26 (e : Evidence) :
    applyRule check_db26ec271489_26 e = result check_db26ec271489_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db26ec271489_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db26ec271489_26.response = .yes :=
  triggered_iff check_db26ec271489_26 e
example : tests check_db26ec271489_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第八条（节选）　保税港区的治安、消防、港航等事项，由相关部门按照有关法律、法规、规章实施管理。
事项与原文指定办理方
-/
def check_39e54b726faf_8 : Rule :=
  ⟨"保税港区的治安、消防、港航等事项，", "由相关部门按照有关法律、法规、规章实施管理", .assignment⟩
theorem rule_39e54b726faf_8 (e : Evidence) :
    applyRule check_39e54b726faf_8 e = result check_39e54b726faf_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39e54b726faf_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39e54b726faf_8.response = .yes :=
  triggered_iff check_39e54b726faf_8 e
example : tests check_39e54b726faf_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第十一条（节选）　黄河专业防汛队伍由各级黄河河务部门负责组织管理。
事项与原文指定办理方
-/
def check_cf0311615987_11 : Rule :=
  ⟨"黄河专业防汛队伍", "由各级黄河河务部门负责组织管理", .assignment⟩
theorem rule_cf0311615987_11 (e : Evidence) :
    applyRule check_cf0311615987_11 e = result check_cf0311615987_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf0311615987_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf0311615987_11.response = .yes :=
  triggered_iff check_cf0311615987_11 e
example : tests check_cf0311615987_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
