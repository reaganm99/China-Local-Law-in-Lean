import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第七条（节选）　市、县（市、区）卫生健康主管部门负责居家老年人医疗卫生服务的指导和监督管理工作。
直接负责事项
-/
def check_d74f3835b931_7 : Rule := ⟨.direct, "市、县（市、区）卫生健康主管部门", "居家老年人医疗卫生服务的指导和监督管理工作"⟩
theorem rule_d74f3835b931_7 (x : Record) :
    assess check_d74f3835b931_7 x = .missing ↔
      x.inScope check_d74f3835b931_7.office check_d74f3835b931_7.matter = .yes ∧
      allocation check_d74f3835b931_7 x = .yes ∧ x.performed check_d74f3835b931_7.office check_d74f3835b931_7.matter = .no :=
  missing_iff _ _
example : tests check_d74f3835b931_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第五条（节选）　市（地）、县（市、区）人事行政部门负责本辖区继续教育的组织、管理、协调、指导、检查和监督工作。
直接负责事项
-/
def check_60835743f05b_5 : Rule := ⟨.direct, "市（地）、县（市、区）人事行政部门", "本辖区继续教育的组织、管理、协调、指导、检查和监督工作"⟩
theorem rule_60835743f05b_5 (x : Record) :
    assess check_60835743f05b_5 x = .missing ↔
      x.inScope check_60835743f05b_5.office check_60835743f05b_5.matter = .yes ∧
      allocation check_60835743f05b_5 x = .yes ∧ x.performed check_60835743f05b_5.office check_60835743f05b_5.matter = .no :=
  missing_iff _ _
example : tests check_60835743f05b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第三十六条（节选）　管理专利工作的部门负责对展览会、推广会、交易会等会展中涉及专利的监督管理。
直接负责事项
-/
def check_cb3d125c8f0f_36 : Rule := ⟨.direct, "管理专利工作的部门", "对展览会、推广会、交易会等会展中涉及专利的监督管理"⟩
theorem rule_cb3d125c8f0f_36 (x : Record) :
    assess check_cb3d125c8f0f_36 x = .missing ↔
      x.inScope check_cb3d125c8f0f_36.office check_cb3d125c8f0f_36.matter = .yes ∧
      allocation check_cb3d125c8f0f_36 x = .yes ∧ x.performed check_cb3d125c8f0f_36.office check_cb3d125c8f0f_36.matter = .no :=
  missing_iff _ _
example : tests check_cb3d125c8f0f_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第三条（节选）　县级以上地方人民政府人事行政部门负责本行政区域内的人事争议处理的指导和监督。
直接负责事项
-/
def check_5182caef76ce_3 : Rule := ⟨.direct, "县级以上地方人民政府人事行政部门", "本行政区域内的人事争议处理的指导和监督"⟩
theorem rule_5182caef76ce_3 (x : Record) :
    assess check_5182caef76ce_3 x = .missing ↔
      x.inScope check_5182caef76ce_3.office check_5182caef76ce_3.matter = .yes ∧
      allocation check_5182caef76ce_3 x = .yes ∧ x.performed check_5182caef76ce_3.office check_5182caef76ce_3.matter = .no :=
  missing_iff _ _
example : tests check_5182caef76ce_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第五条（节选）　省人大常委会代表工作机构负责代表建议、批评和意见的交办、督办。
直接负责事项
-/
def check_99fcf72dac5d_5 : Rule := ⟨.direct, "省人大常委会代表工作机构", "代表建议、批评和意见的交办、督办"⟩
theorem rule_99fcf72dac5d_5 (x : Record) :
    assess check_99fcf72dac5d_5 x = .missing ↔
      x.inScope check_99fcf72dac5d_5.office check_99fcf72dac5d_5.matter = .yes ∧
      allocation check_99fcf72dac5d_5 x = .yes ∧ x.performed check_99fcf72dac5d_5.office check_99fcf72dac5d_5.matter = .no :=
  missing_iff _ _
example : tests check_99fcf72dac5d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第五条（节选）　省人民政府住房和城乡建设主管部门负责全省传统风貌建筑的保护管理工作。
直接负责事项
-/
def check_541ff0189d65_5 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "全省传统风貌建筑的保护管理工作"⟩
theorem rule_541ff0189d65_5 (x : Record) :
    assess check_541ff0189d65_5 x = .missing ↔
      x.inScope check_541ff0189d65_5.office check_541ff0189d65_5.matter = .yes ∧
      allocation check_541ff0189d65_5 x = .yes ∧ x.performed check_541ff0189d65_5.office check_541ff0189d65_5.matter = .no :=
  missing_iff _ _
example : tests check_541ff0189d65_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第三十条（节选）　县级以上地方人民政府发展和改革主管部门负责将传统风貌建筑保护纳入国民经济和社会发展规划。
直接负责事项
-/
def check_541ff0189d65_30 : Rule := ⟨.direct, "县级以上地方人民政府发展和改革主管部门", "将传统风貌建筑保护纳入国民经济和社会发展规划"⟩
theorem rule_541ff0189d65_30 (x : Record) :
    assess check_541ff0189d65_30 x = .missing ↔
      x.inScope check_541ff0189d65_30.office check_541ff0189d65_30.matter = .yes ∧
      allocation check_541ff0189d65_30 x = .yes ∧ x.performed check_541ff0189d65_30.office check_541ff0189d65_30.matter = .no :=
  missing_iff _ _
example : tests check_541ff0189d65_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第三条（节选）　县级以上地方人民政府体育行政管理部门负责本行政区域内体育经营活动的管理和监督工作。
直接负责事项
-/
def check_a3a2749317dd_3 : Rule := ⟨.direct, "县级以上地方人民政府体育行政管理部门", "本行政区域内体育经营活动的管理和监督工作"⟩
theorem rule_a3a2749317dd_3 (x : Record) :
    assess check_a3a2749317dd_3 x = .missing ↔
      x.inScope check_a3a2749317dd_3.office check_a3a2749317dd_3.matter = .yes ∧
      allocation check_a3a2749317dd_3 x = .yes ∧ x.performed check_a3a2749317dd_3.office check_a3a2749317dd_3.matter = .no :=
  missing_iff _ _
example : tests check_a3a2749317dd_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省促进两岸标准共通条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b43c82f556d05
原文节选
第五条（节选）　县级以上地方人民政府标准化主管部门负责本行政区域内两岸标准共通的组织、协调、管理及其他有关工作。
直接负责事项
-/
def check_2447ad7fab9c_5 : Rule := ⟨.direct, "县级以上地方人民政府标准化主管部门", "本行政区域内两岸标准共通的组织、协调、管理及其他有关工作"⟩
theorem rule_2447ad7fab9c_5 (x : Record) :
    assess check_2447ad7fab9c_5 x = .missing ↔
      x.inScope check_2447ad7fab9c_5.office check_2447ad7fab9c_5.matter = .yes ∧
      allocation check_2447ad7fab9c_5 x = .yes ∧ x.performed check_2447ad7fab9c_5.office check_2447ad7fab9c_5.matter = .no :=
  missing_iff _ _
example : tests check_2447ad7fab9c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第四条（节选）　县级以上地方人民政府其他有关行政管理部门在各自职责范围内对中小企业进行指导和服务。
职责分工事项
-/
def check_26a4d8af53d9_4 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关行政管理部门", "对中小企业进行指导和服务"⟩
theorem rule_26a4d8af53d9_4 (x : Record) :
    assess check_26a4d8af53d9_4 x = .missing ↔
      x.inScope check_26a4d8af53d9_4.office check_26a4d8af53d9_4.matter = .yes ∧
      allocation check_26a4d8af53d9_4 x = .yes ∧ x.performed check_26a4d8af53d9_4.office check_26a4d8af53d9_4.matter = .no :=
  missing_iff _ _
example : tests check_26a4d8af53d9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门依照各自职责做好促进公平竞争的相关工作。
职责分工事项
-/
def check_189e56389d61_5 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "做好促进公平竞争的相关工作"⟩
theorem rule_189e56389d61_5 (x : Record) :
    assess check_189e56389d61_5 x = .missing ↔
      x.inScope check_189e56389d61_5.office check_189e56389d61_5.matter = .yes ∧
      allocation check_189e56389d61_5 x = .yes ∧ x.performed check_189e56389d61_5.office check_189e56389d61_5.matter = .no :=
  missing_iff _ _
example : tests check_189e56389d61_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第三条（节选）　农业农村、自然资源、工信、商务、卫健、市场监管、林业、海关等部门依照各自职责，做好促进茶产业发展的相关工作。
职责分工事项
-/
def check_f3dcf22360fa_3 : Rule := ⟨.allocated, "农业农村、自然资源、工信、商务、卫健、市场监管、林业、海关等部门", "做好促进茶产业发展的相关工作"⟩
theorem rule_f3dcf22360fa_3 (x : Record) :
    assess check_f3dcf22360fa_3 x = .missing ↔
      x.inScope check_f3dcf22360fa_3.office check_f3dcf22360fa_3.matter = .yes ∧
      allocation check_f3dcf22360fa_3 x = .yes ∧ x.performed check_f3dcf22360fa_3.office check_f3dcf22360fa_3.matter = .no :=
  missing_iff _ _
example : tests check_f3dcf22360fa_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文节选
第六条（节选）　县级以上地方人民政府主管闽台农业合作工作的部门负责本行政区域内闽台农业合作的组织、协调和服务工作。
直接负责事项
-/
def check_ef0f175013c2_6 : Rule := ⟨.direct, "县级以上地方人民政府主管闽台农业合作工作的部门", "本行政区域内闽台农业合作的组织、协调和服务工作"⟩
theorem rule_ef0f175013c2_6 (x : Record) :
    assess check_ef0f175013c2_6 x = .missing ↔
      x.inScope check_ef0f175013c2_6.office check_ef0f175013c2_6.matter = .yes ∧
      allocation check_ef0f175013c2_6 x = .yes ∧ x.performed check_ef0f175013c2_6.office check_ef0f175013c2_6.matter = .no :=
  missing_iff _ _
example : tests check_ef0f175013c2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第六条（节选）　县级以上地方人民政府教育行政部门负责本行政区域内闽台职业教育合作的规划、管理及其他相关工作。
直接负责事项
-/
def check_52a10519b3e4_6 : Rule := ⟨.direct, "县级以上地方人民政府教育行政部门", "本行政区域内闽台职业教育合作的规划、管理及其他相关工作"⟩
theorem rule_52a10519b3e4_6 (x : Record) :
    assess check_52a10519b3e4_6 x = .missing ↔
      x.inScope check_52a10519b3e4_6.office check_52a10519b3e4_6.matter = .yes ∧
      allocation check_52a10519b3e4_6 x = .yes ∧ x.performed check_52a10519b3e4_6.office check_52a10519b3e4_6.matter = .no :=
  missing_iff _ _
example : tests check_52a10519b3e4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第六条（节选）　县级以上地方人民政府体育主管部门负责本行政区域内的全民健身工作。
直接负责事项
-/
def check_5c63d7728e3c_6 : Rule := ⟨.direct, "县级以上地方人民政府体育主管部门", "本行政区域内的全民健身工作"⟩
theorem rule_5c63d7728e3c_6 (x : Record) :
    assess check_5c63d7728e3c_6 x = .missing ↔
      x.inScope check_5c63d7728e3c_6.office check_5c63d7728e3c_6.matter = .yes ∧
      allocation check_5c63d7728e3c_6 x = .yes ∧ x.performed check_5c63d7728e3c_6.office check_5c63d7728e3c_6.matter = .no :=
  missing_iff _ _
example : tests check_5c63d7728e3c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第四条（节选）　省人民政府交通主管部门负责全省公路路政管理工作；
直接负责事项
-/
def check_aafcd7199ffd_4 : Rule := ⟨.direct, "省人民政府交通主管部门", "全省公路路政管理工作"⟩
theorem rule_aafcd7199ffd_4 (x : Record) :
    assess check_aafcd7199ffd_4 x = .missing ↔
      x.inScope check_aafcd7199ffd_4.office check_aafcd7199ffd_4.matter = .yes ∧
      allocation check_aafcd7199ffd_4 x = .yes ∧ x.performed check_aafcd7199ffd_4.office check_aafcd7199ffd_4.matter = .no :=
  missing_iff _ _
example : tests check_aafcd7199ffd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第五条（节选）　各级市场监督管理、工业和信息化、公安、交通运输等部门按照各自职责做好农业机械管理工作。
职责分工事项
-/
def check_258f51bbffcd_5 : Rule := ⟨.allocated, "各级市场监督管理、工业和信息化、公安、交通运输等部门", "做好农业机械管理工作"⟩
theorem rule_258f51bbffcd_5 (x : Record) :
    assess check_258f51bbffcd_5 x = .missing ↔
      x.inScope check_258f51bbffcd_5.office check_258f51bbffcd_5.matter = .yes ∧
      allocation check_258f51bbffcd_5 x = .yes ∧ x.performed check_258f51bbffcd_5.office check_258f51bbffcd_5.matter = .no :=
  missing_iff _ _
example : tests check_258f51bbffcd_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第四条（节选）　县级以上地方人民政府其他有关部门在各自职责范围内负责本行政区域的农产品质量安全相关工作。
职责分工事项
-/
def check_7638779670e2_4 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "负责本行政区域的农产品质量安全相关工作"⟩
theorem rule_7638779670e2_4 (x : Record) :
    assess check_7638779670e2_4 x = .missing ↔
      x.inScope check_7638779670e2_4.office check_7638779670e2_4.matter = .yes ∧
      allocation check_7638779670e2_4 x = .yes ∧ x.performed check_7638779670e2_4.office check_7638779670e2_4.matter = .no :=
  missing_iff _ _
example : tests check_7638779670e2_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第五条（节选）　县级以上地方人民政府农业行政主管部门负责本行政区域内农民专业合作社建设和发展的综合指导、扶持、服务。
直接负责事项
-/
def check_a8884e08eb54_5 : Rule := ⟨.direct, "县级以上地方人民政府农业行政主管部门", "本行政区域内农民专业合作社建设和发展的综合指导、扶持、服务"⟩
theorem rule_a8884e08eb54_5 (x : Record) :
    assess check_a8884e08eb54_5 x = .missing ↔
      x.inScope check_a8884e08eb54_5.office check_a8884e08eb54_5.matter = .yes ∧
      allocation check_a8884e08eb54_5 x = .yes ∧ x.performed check_a8884e08eb54_5.office check_a8884e08eb54_5.matter = .no :=
  missing_iff _ _
example : tests check_a8884e08eb54_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第三条（节选）　福建省农业行政主管部门负责本省行政区域内农民负担的监督管理工作。
直接负责事项
-/
def check_0e82387f850e_3 : Rule := ⟨.direct, "福建省农业行政主管部门", "本省行政区域内农民负担的监督管理工作"⟩
theorem rule_0e82387f850e_3 (x : Record) :
    assess check_0e82387f850e_3 x = .missing ↔
      x.inScope check_0e82387f850e_3.office check_0e82387f850e_3.matter = .yes ∧
      allocation check_0e82387f850e_3 x = .yes ∧ x.performed check_0e82387f850e_3.office check_0e82387f850e_3.matter = .no :=
  missing_iff _ _
example : tests check_0e82387f850e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第十六条（节选）　省国防动员委员会负责组织协调全省国防动员潜力统计调查工作。
直接负责事项
-/
def check_d3a595e3c30e_16 : Rule := ⟨.direct, "省国防动员委员会", "组织协调全省国防动员潜力统计调查工作"⟩
theorem rule_d3a595e3c30e_16 (x : Record) :
    assess check_d3a595e3c30e_16 x = .missing ↔
      x.inScope check_d3a595e3c30e_16.office check_d3a595e3c30e_16.matter = .yes ∧
      allocation check_d3a595e3c30e_16 x = .yes ∧ x.performed check_d3a595e3c30e_16.office check_d3a595e3c30e_16.matter = .no :=
  missing_iff _ _
example : tests check_d3a595e3c30e_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第三条（节选）　地、市、县土地管理部门负责本行政区域内土地监察工作。
直接负责事项
-/
def check_358088361cfc_3 : Rule := ⟨.direct, "地、市、县土地管理部门", "本行政区域内土地监察工作"⟩
theorem rule_358088361cfc_3 (x : Record) :
    assess check_358088361cfc_3 x = .missing ↔
      x.inScope check_358088361cfc_3.office check_358088361cfc_3.matter = .yes ∧
      allocation check_358088361cfc_3 x = .yes ∧ x.performed check_358088361cfc_3.office check_358088361cfc_3.matter = .no :=
  missing_iff _ _
example : tests check_358088361cfc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第六条（节选）　发展改革、财政、公安、市场监督管理、税务、网信、通信管理等部门以及人民法院、人民检察院按照各自职责，开展地方金融监督管理以及金融风险防范、化解与处置工作。
职责分工事项
-/
def check_1559be5bd051_6 : Rule := ⟨.allocated, "发展改革、财政、公安、市场监督管理、税务、网信、通信管理等部门以及人民法院、人民检察院", "开展地方金融监督管理以及金融风险防范、化解与处置工作"⟩
theorem rule_1559be5bd051_6 (x : Record) :
    assess check_1559be5bd051_6 x = .missing ↔
      x.inScope check_1559be5bd051_6.office check_1559be5bd051_6.matter = .yes ∧
      allocation check_1559be5bd051_6 x = .yes ∧ x.performed check_1559be5bd051_6.office check_1559be5bd051_6.matter = .no :=
  missing_iff _ _
example : tests check_1559be5bd051_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第五条（节选）　省、设区的市人民政府住房和城乡建设（市政公用）主管部门负责本行政区域内城市和城市供水管网覆盖范围内的供水管理工作。
直接负责事项
-/
def check_0188c5294eeb_5 : Rule := ⟨.direct, "省、设区的市人民政府住房和城乡建设（市政公用）主管部门", "本行政区域内城市和城市供水管网覆盖范围内的供水管理工作"⟩
theorem rule_0188c5294eeb_5 (x : Record) :
    assess check_0188c5294eeb_5 x = .missing ↔
      x.inScope check_0188c5294eeb_5.office check_0188c5294eeb_5.matter = .yes ∧
      allocation check_0188c5294eeb_5 x = .yes ∧ x.performed check_0188c5294eeb_5.office check_0188c5294eeb_5.matter = .no :=
  missing_iff _ _
example : tests check_0188c5294eeb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第五条（节选）　省人民政府住房和城乡建设主管部门负责全省城乡生活垃圾的监督管理工作。
直接负责事项
-/
def check_d29a035b8004_5 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "全省城乡生活垃圾的监督管理工作"⟩
theorem rule_d29a035b8004_5 (x : Record) :
    assess check_d29a035b8004_5 x = .missing ↔
      x.inScope check_d29a035b8004_5.office check_d29a035b8004_5.matter = .yes ∧
      allocation check_d29a035b8004_5 x = .yes ∧ x.performed check_d29a035b8004_5.office check_d29a035b8004_5.matter = .no :=
  missing_iff _ _
example : tests check_d29a035b8004_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第八条（节选）　县级以上人民政府劳动保障行政部门负责本行政区域内企业职工基本养老保险的行政管理工作。
直接负责事项
-/
def check_ba140424a521_8 : Rule := ⟨.direct, "县级以上人民政府劳动保障行政部门", "本行政区域内企业职工基本养老保险的行政管理工作"⟩
theorem rule_ba140424a521_8 (x : Record) :
    assess check_ba140424a521_8 x = .missing ↔
      x.inScope check_ba140424a521_8.office check_ba140424a521_8.matter = .yes ∧
      allocation check_ba140424a521_8 x = .yes ∧ x.performed check_ba140424a521_8.office check_ba140424a521_8.matter = .no :=
  missing_iff _ _
example : tests check_ba140424a521_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第六条（节选）　乡级人民政府负责本行政区域内基本农田的保护、管理工作。
直接负责事项
-/
def check_bd5961d96c6d_6 : Rule := ⟨.direct, "乡级人民政府", "本行政区域内基本农田的保护、管理工作"⟩
theorem rule_bd5961d96c6d_6 (x : Record) :
    assess check_bd5961d96c6d_6 x = .missing ↔
      x.inScope check_bd5961d96c6d_6.office check_bd5961d96c6d_6.matter = .yes ∧
      allocation check_bd5961d96c6d_6 x = .yes ∧ x.performed check_bd5961d96c6d_6.office check_bd5961d96c6d_6.matter = .no :=
  missing_iff _ _
example : tests check_bd5961d96c6d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第五条（节选）　县级以上地方人民政府其他有关主管部门在各自职责范围内对大气污染防治实施监督管理。
职责分工事项
-/
def check_451fcd34a361_5 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关主管部门", "对大气污染防治实施监督管理"⟩
theorem rule_451fcd34a361_5 (x : Record) :
    assess check_451fcd34a361_5 x = .missing ↔
      x.inScope check_451fcd34a361_5.office check_451fcd34a361_5.matter = .yes ∧
      allocation check_451fcd34a361_5 x = .yes ∧ x.performed check_451fcd34a361_5.office check_451fcd34a361_5.matter = .no :=
  missing_iff _ _
example : tests check_451fcd34a361_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第四条（节选）　省人民政府城乡规划主管部门负责全省的城乡规划管理工作。
直接负责事项
-/
def check_8bb9819fece5_4 : Rule := ⟨.direct, "省人民政府城乡规划主管部门", "全省的城乡规划管理工作"⟩
theorem rule_8bb9819fece5_4 (x : Record) :
    assess check_8bb9819fece5_4 x = .missing ↔
      x.inScope check_8bb9819fece5_4.office check_8bb9819fece5_4.matter = .yes ∧
      allocation check_8bb9819fece5_4 x = .yes ∧ x.performed check_8bb9819fece5_4.office check_8bb9819fece5_4.matter = .no :=
  missing_iff _ _
example : tests check_8bb9819fece5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第五条（节选）　县级以上地方人民政府负责侨务工作的机构和各级归国华侨联合会参与归侨、侨眷代表候选人的推荐工作。
直接负责事项
-/
def check_1d876f5b6e0a_5 : Rule := ⟨.direct, "县级以上地方人民政府", "侨务工作的机构和各级归国华侨联合会参与归侨、侨眷代表候选人的推荐工作"⟩
theorem rule_1d876f5b6e0a_5 (x : Record) :
    assess check_1d876f5b6e0a_5 x = .missing ↔
      x.inScope check_1d876f5b6e0a_5.office check_1d876f5b6e0a_5.matter = .yes ∧
      allocation check_1d876f5b6e0a_5 x = .yes ∧ x.performed check_1d876f5b6e0a_5.office check_1d876f5b6e0a_5.matter = .no :=
  missing_iff _ _
example : tests check_1d876f5b6e0a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第十七条（节选）　地方各级人民政府负责侨务工作的机构参与华侨房屋拆迁安置补偿等工作的协调。
直接负责事项
-/
def check_1d876f5b6e0a_17 : Rule := ⟨.direct, "地方各级人民政府", "侨务工作的机构参与华侨房屋拆迁安置补偿等工作的协调"⟩
theorem rule_1d876f5b6e0a_17 (x : Record) :
    assess check_1d876f5b6e0a_17 x = .missing ↔
      x.inScope check_1d876f5b6e0a_17.office check_1d876f5b6e0a_17.matter = .yes ∧
      allocation check_1d876f5b6e0a_17 x = .yes ∧ x.performed check_1d876f5b6e0a_17.office check_1d876f5b6e0a_17.matter = .no :=
  missing_iff _ _
example : tests check_1d876f5b6e0a_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第四条（节选）　各级人民政府有关部门在各自职责范围内，负责有关教师工作。
职责分工事项
-/
def check_cff8c7c62e58_4 : Rule := ⟨.allocated, "各级人民政府有关部门", "负责有关教师工作"⟩
theorem rule_cff8c7c62e58_4 (x : Record) :
    assess check_cff8c7c62e58_4 x = .missing ↔
      x.inScope check_cff8c7c62e58_4.office check_cff8c7c62e58_4.matter = .yes ∧
      allocation check_cff8c7c62e58_4 x = .yes ∧ x.performed check_cff8c7c62e58_4.office check_cff8c7c62e58_4.matter = .no :=
  missing_iff _ _
example : tests check_cff8c7c62e58_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第三条（节选）　计划、财政、民政、计划生育、教育、物价、公安等部门在各自职责范围内，配合卫生行政部门开展母婴保健工作。
职责分工事项
-/
def check_66e0ce365311_3 : Rule := ⟨.allocated, "计划、财政、民政、计划生育、教育、物价、公安等部门", "配合卫生行政部门开展母婴保健工作"⟩
theorem rule_66e0ce365311_3 (x : Record) :
    assess check_66e0ce365311_3 x = .missing ↔
      x.inScope check_66e0ce365311_3.office check_66e0ce365311_3.matter = .yes ∧
      allocation check_66e0ce365311_3 x = .yes ∧ x.performed check_66e0ce365311_3.office check_66e0ce365311_3.matter = .no :=
  missing_iff _ _
example : tests check_66e0ce365311_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第十七条（节选）　有产科的医疗保健机构负责新生儿疾病筛查的取样和送检工作。
直接负责事项
-/
def check_66e0ce365311_17 : Rule := ⟨.direct, "有产科的医疗保健机构", "新生儿疾病筛查的取样和送检工作"⟩
theorem rule_66e0ce365311_17 (x : Record) :
    assess check_66e0ce365311_17 x = .missing ↔
      x.inScope check_66e0ce365311_17.office check_66e0ce365311_17.matter = .yes ∧
      allocation check_66e0ce365311_17 x = .yes ∧ x.performed check_66e0ce365311_17.office check_66e0ce365311_17.matter = .no :=
  missing_iff _ _
example : tests check_66e0ce365311_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第五条（节选）　县级以上地方各级人民政府负责组织实施本办法。
直接负责事项
-/
def check_daa5c4dc28a9_5 : Rule := ⟨.direct, "县级以上地方各级人民政府", "组织实施本办法"⟩
theorem rule_daa5c4dc28a9_5 (x : Record) :
    assess check_daa5c4dc28a9_5 x = .missing ↔
      x.inScope check_daa5c4dc28a9_5.office check_daa5c4dc28a9_5.matter = .yes ∧
      allocation check_daa5c4dc28a9_5 x = .yes ∧ x.performed check_daa5c4dc28a9_5.office check_daa5c4dc28a9_5.matter = .no :=
  missing_iff _ _
example : tests check_daa5c4dc28a9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第四条（节选）　县级以上地方人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_cfc84faa2a5f_4 : Rule := ⟨.direct, "县级以上地方人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_cfc84faa2a5f_4 (x : Record) :
    assess check_cfc84faa2a5f_4 x = .missing ↔
      x.inScope check_cfc84faa2a5f_4.office check_cfc84faa2a5f_4.matter = .yes ∧
      allocation check_cfc84faa2a5f_4 x = .yes ∧ x.performed check_cfc84faa2a5f_4.office check_cfc84faa2a5f_4.matter = .no :=
  missing_iff _ _
example : tests check_cfc84faa2a5f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第十八条（节选）　省人民政府公安机关交通管理部门负责对考试场地的设置标准进行考核、评定。
直接负责事项
-/
def check_cfc84faa2a5f_18 : Rule := ⟨.direct, "省人民政府公安机关交通管理部门", "对考试场地的设置标准进行考核、评定"⟩
theorem rule_cfc84faa2a5f_18 (x : Record) :
    assess check_cfc84faa2a5f_18 x = .missing ↔
      x.inScope check_cfc84faa2a5f_18.office check_cfc84faa2a5f_18.matter = .yes ∧
      allocation check_cfc84faa2a5f_18 x = .yes ∧ x.performed check_cfc84faa2a5f_18.office check_cfc84faa2a5f_18.matter = .no :=
  missing_iff _ _
example : tests check_cfc84faa2a5f_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第十二条（节选）　县级以上地方人民政府野生动物保护主管部门负责受伤、受困或者执法没收的野生动物收容救护工作。
直接负责事项
-/
def check_428e7be28098_12 : Rule := ⟨.direct, "县级以上地方人民政府野生动物保护主管部门", "受伤、受困或者执法没收的野生动物收容救护工作"⟩
theorem rule_428e7be28098_12 (x : Record) :
    assess check_428e7be28098_12 x = .missing ↔
      x.inScope check_428e7be28098_12.office check_428e7be28098_12.matter = .yes ∧
      allocation check_428e7be28098_12 x = .yes ∧ x.performed check_428e7be28098_12.office check_428e7be28098_12.matter = .no :=
  missing_iff _ _
example : tests check_428e7be28098_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第三条（节选）　县级以上地方人民政府建设行政主管部门负责对本行政区域内的建设工程质量的监督管理。
直接负责事项
-/
def check_e9cdd2da3691_3 : Rule := ⟨.direct, "县级以上地方人民政府建设行政主管部门", "对本行政区域内的建设工程质量的监督管理"⟩
theorem rule_e9cdd2da3691_3 (x : Record) :
    assess check_e9cdd2da3691_3 x = .missing ↔
      x.inScope check_e9cdd2da3691_3.office check_e9cdd2da3691_3.matter = .yes ∧
      allocation check_e9cdd2da3691_3 x = .yes ∧ x.performed check_e9cdd2da3691_3.office check_e9cdd2da3691_3.matter = .no :=
  missing_iff _ _
example : tests check_e9cdd2da3691_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第五条（节选）　县级以上地方人民政府民政部门负责本行政区域内志愿服务行政管理工作。
直接负责事项
-/
def check_6a930fcade2b_5 : Rule := ⟨.direct, "县级以上地方人民政府民政部门", "本行政区域内志愿服务行政管理工作"⟩
theorem rule_6a930fcade2b_5 (x : Record) :
    assess check_6a930fcade2b_5 x = .missing ↔
      x.inScope check_6a930fcade2b_5.office check_6a930fcade2b_5.matter = .yes ∧
      allocation check_6a930fcade2b_5 x = .yes ∧ x.performed check_6a930fcade2b_5.office check_6a930fcade2b_5.matter = .no :=
  missing_iff _ _
example : tests check_6a930fcade2b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第五条（节选）　县级以上地方人民政府住房和城乡建设主管部门负责指导、协调和监督本行政区域内的房屋使用安全管理工作。
直接负责事项
-/
def check_acc8978a5a84_5 : Rule := ⟨.direct, "县级以上地方人民政府住房和城乡建设主管部门", "指导、协调和监督本行政区域内的房屋使用安全管理工作"⟩
theorem rule_acc8978a5a84_5 (x : Record) :
    assess check_acc8978a5a84_5 x = .missing ↔
      x.inScope check_acc8978a5a84_5.office check_acc8978a5a84_5.matter = .yes ∧
      allocation check_acc8978a5a84_5 x = .yes ∧ x.performed check_acc8978a5a84_5.office check_acc8978a5a84_5.matter = .no :=
  missing_iff _ _
example : tests check_acc8978a5a84_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第五十五条（节选）　省人民政府发展改革部门负责指导和协调全省招标投标工作。
直接负责事项
-/
def check_e6718b0a6d5c_55 : Rule := ⟨.direct, "省人民政府发展改革部门", "指导和协调全省招标投标工作"⟩
theorem rule_e6718b0a6d5c_55 (x : Record) :
    assess check_e6718b0a6d5c_55 x = .missing ↔
      x.inScope check_e6718b0a6d5c_55.office check_e6718b0a6d5c_55.matter = .yes ∧
      allocation check_e6718b0a6d5c_55 x = .yes ∧ x.performed check_e6718b0a6d5c_55.office check_e6718b0a6d5c_55.matter = .no :=
  missing_iff _ _
example : tests check_e6718b0a6d5c_55 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第四条（节选）　县级以上地方人民政府有关部门在各自的职责范围内，做好拥军优属工作。
职责分工事项
-/
def check_e28281b09d7b_4 : Rule := ⟨.allocated, "县级以上地方人民政府有关部门", "做好拥军优属工作"⟩
theorem rule_e28281b09d7b_4 (x : Record) :
    assess check_e28281b09d7b_4 x = .missing ↔
      x.inScope check_e28281b09d7b_4.office check_e28281b09d7b_4.matter = .yes ∧
      allocation check_e28281b09d7b_4 x = .yes ∧ x.performed check_e28281b09d7b_4.office check_e28281b09d7b_4.matter = .no :=
  missing_iff _ _
example : tests check_e28281b09d7b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第五条（节选）　地方各级人民政府台湾事务办公室负责对台湾同胞捐赠的指导和管理。
直接负责事项
-/
def check_7cdcbcab7822_5 : Rule := ⟨.direct, "地方各级人民政府台湾事务办公室", "对台湾同胞捐赠的指导和管理"⟩
theorem rule_7cdcbcab7822_5 (x : Record) :
    assess check_7cdcbcab7822_5 x = .missing ↔
      x.inScope check_7cdcbcab7822_5.office check_7cdcbcab7822_5.matter = .yes ∧
      allocation check_7cdcbcab7822_5 x = .yes ∧ x.performed check_7cdcbcab7822_5.office check_7cdcbcab7822_5.matter = .no :=
  missing_iff _ _
example : tests check_7cdcbcab7822_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第三条（节选）　地方各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_a0463a945a8f_3 : Rule := ⟨.direct, "地方各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_a0463a945a8f_3 (x : Record) :
    assess check_a0463a945a8f_3 x = .missing ↔
      x.inScope check_a0463a945a8f_3.office check_a0463a945a8f_3.matter = .yes ∧
      allocation check_a0463a945a8f_3 x = .yes ∧ x.performed check_a0463a945a8f_3.office check_a0463a945a8f_3.matter = .no :=
  missing_iff _ _
example : tests check_a0463a945a8f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第五条（节选）　县级以上地方人民政府旅游主管部门负责本行政区域内旅游业的指导、协调、管理和监督工作；
直接负责事项
-/
def check_50df47bf24e8_5 : Rule := ⟨.direct, "县级以上地方人民政府旅游主管部门", "本行政区域内旅游业的指导、协调、管理和监督工作"⟩
theorem rule_50df47bf24e8_5 (x : Record) :
    assess check_50df47bf24e8_5 x = .missing ↔
      x.inScope check_50df47bf24e8_5.office check_50df47bf24e8_5.matter = .yes ∧
      allocation check_50df47bf24e8_5 x = .yes ∧ x.performed check_50df47bf24e8_5.office check_50df47bf24e8_5.matter = .no :=
  missing_iff _ _
example : tests check_50df47bf24e8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第五十二条（节选）　有关部门应当按照各自职责对旅游经营者安全保障工作实施监督管理。
职责分工事项
-/
def check_50df47bf24e8_52 : Rule := ⟨.allocated, "有关部门", "对旅游经营者安全保障工作实施监督管理"⟩
theorem rule_50df47bf24e8_52 (x : Record) :
    assess check_50df47bf24e8_52 x = .missing ↔
      x.inScope check_50df47bf24e8_52.office check_50df47bf24e8_52.matter = .yes ∧
      allocation check_50df47bf24e8_52 x = .yes ∧ x.performed check_50df47bf24e8_52.office check_50df47bf24e8_52.matter = .no :=
  missing_iff _ _
example : tests check_50df47bf24e8_52 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第六条（节选）　乡级人民政府负责本乡（镇）行政区域的村镇规划建设管理工作。
直接负责事项
-/
def check_75a7ddc08d4e_6 : Rule := ⟨.direct, "乡级人民政府", "本乡（镇）行政区域的村镇规划建设管理工作"⟩
theorem rule_75a7ddc08d4e_6 (x : Record) :
    assess check_75a7ddc08d4e_6 x = .missing ↔
      x.inScope check_75a7ddc08d4e_6.office check_75a7ddc08d4e_6.matter = .yes ∧
      allocation check_75a7ddc08d4e_6 x = .yes ∧ x.performed check_75a7ddc08d4e_6.office check_75a7ddc08d4e_6.matter = .no :=
  missing_iff _ _
example : tests check_75a7ddc08d4e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第三条（节选）　县级以上地方人民政府国土资源、农业、水利、海洋、渔业、民政、公安、信访等有关部门依照各自职责，协助做好林木林地权属争议处理工作。
职责分工事项
-/
def check_4d05489d519a_3 : Rule := ⟨.allocated, "县级以上地方人民政府国土资源、农业、水利、海洋、渔业、民政、公安、信访等有关部门", "协助做好林木林地权属争议处理工作"⟩
theorem rule_4d05489d519a_3 (x : Record) :
    assess check_4d05489d519a_3 x = .missing ↔
      x.inScope check_4d05489d519a_3.office check_4d05489d519a_3.matter = .yes ∧
      allocation check_4d05489d519a_3 x = .yes ∧ x.performed check_4d05489d519a_3.office check_4d05489d519a_3.matter = .no :=
  missing_iff _ _
example : tests check_4d05489d519a_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第五条（节选）　武夷山国家公园管理机构负责国家公园自然资源资产管理、生态保护修复、特许经营管理、社会参与管理、科研监测、科普宣教等工作。
直接负责事项
-/
def check_3111ea86d4ef_5 : Rule := ⟨.direct, "武夷山国家公园管理机构", "国家公园自然资源资产管理、生态保护修复、特许经营管理、社会参与管理、科研监测、科普宣教等工作"⟩
theorem rule_3111ea86d4ef_5 (x : Record) :
    assess check_3111ea86d4ef_5 x = .missing ↔
      x.inScope check_3111ea86d4ef_5.office check_3111ea86d4ef_5.matter = .yes ∧
      allocation check_3111ea86d4ef_5 x = .yes ∧ x.performed check_3111ea86d4ef_5.office check_3111ea86d4ef_5.matter = .no :=
  missing_iff _ _
example : tests check_3111ea86d4ef_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第五条（节选）　省人民政府发展改革部门负责统筹、协调、指导本省促进民营经济发展工作。
直接负责事项
-/
def check_7598e0f34fdd_5 : Rule := ⟨.direct, "省人民政府发展改革部门", "统筹、协调、指导本省促进民营经济发展工作"⟩
theorem rule_7598e0f34fdd_5 (x : Record) :
    assess check_7598e0f34fdd_5 x = .missing ↔
      x.inScope check_7598e0f34fdd_5.office check_7598e0f34fdd_5.matter = .yes ∧
      allocation check_7598e0f34fdd_5 x = .yes ∧ x.performed check_7598e0f34fdd_5.office check_7598e0f34fdd_5.matter = .no :=
  missing_iff _ _
example : tests check_7598e0f34fdd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第五条（节选）　县级以上地方人民政府林业、农业农村、自然资源、交通运输、生态环境等有关部门按照各自职责，做好有关的水土流失预防和治理工作。
职责分工事项
-/
def check_2b2492101078_5 : Rule := ⟨.allocated, "县级以上地方人民政府林业、农业农村、自然资源、交通运输、生态环境等有关部门", "做好有关的水土流失预防和治理工作"⟩
theorem rule_2b2492101078_5 (x : Record) :
    assess check_2b2492101078_5 x = .missing ↔
      x.inScope check_2b2492101078_5.office check_2b2492101078_5.matter = .yes ∧
      allocation check_2b2492101078_5 x = .yes ∧ x.performed check_2b2492101078_5.office check_2b2492101078_5.matter = .no :=
  missing_iff _ _
example : tests check_2b2492101078_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第三条（节选）　各市、县、区水行政主管部门负责本行政区域内水政监察工作。
直接负责事项
-/
def check_5bae0adced72_3 : Rule := ⟨.direct, "各市、县、区水行政主管部门", "本行政区域内水政监察工作"⟩
theorem rule_5bae0adced72_3 (x : Record) :
    assess check_5bae0adced72_3 x = .missing ↔
      x.inScope check_5bae0adced72_3.office check_5bae0adced72_3.matter = .yes ∧
      allocation check_5bae0adced72_3 x = .yes ∧ x.performed check_5bae0adced72_3.office check_5bae0adced72_3.matter = .no :=
  missing_iff _ _
example : tests check_5bae0adced72_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第五条（节选）　省人民政府水行政主管部门负责全省水资源的统一管理和监督工作。
直接负责事项
-/
def check_2cd644869775_5 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省水资源的统一管理和监督工作"⟩
theorem rule_2cd644869775_5 (x : Record) :
    assess check_2cd644869775_5 x = .missing ↔
      x.inScope check_2cd644869775_5.office check_2cd644869775_5.matter = .yes ∧
      allocation check_2cd644869775_5 x = .yes ∧ x.performed check_2cd644869775_5.office check_2cd644869775_5.matter = .no :=
  missing_iff _ _
example : tests check_2cd644869775_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第五条（节选）　省和沿海设区的市、县（市、区）人民政府林业主管部门负责本行政区域内防护林的规划、建设、保护和管理工作；
直接负责事项
-/
def check_dadd7591e1dd_5 : Rule := ⟨.direct, "省和沿海设区的市、县（市、区）人民政府林业主管部门", "本行政区域内防护林的规划、建设、保护和管理工作"⟩
theorem rule_dadd7591e1dd_5 (x : Record) :
    assess check_dadd7591e1dd_5 x = .missing ↔
      x.inScope check_dadd7591e1dd_5.office check_dadd7591e1dd_5.matter = .yes ∧
      allocation check_dadd7591e1dd_5 x = .yes ∧ x.performed check_dadd7591e1dd_5.office check_dadd7591e1dd_5.matter = .no :=
  missing_iff _ _
example : tests check_dadd7591e1dd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第五条（节选）　沿海县级以上人民政府渔业行政主管部门负责浅海、滩涂水产增养殖的监督管理工作。
直接负责事项
-/
def check_c9b5488f0aca_5 : Rule := ⟨.direct, "沿海县级以上人民政府渔业行政主管部门", "浅海、滩涂水产增养殖的监督管理工作"⟩
theorem rule_c9b5488f0aca_5 (x : Record) :
    assess check_c9b5488f0aca_5 x = .missing ↔
      x.inScope check_c9b5488f0aca_5.office check_c9b5488f0aca_5.matter = .yes ∧
      allocation check_c9b5488f0aca_5 x = .yes ∧ x.performed check_c9b5488f0aca_5.office check_c9b5488f0aca_5.matter = .no :=
  missing_iff _ _
example : tests check_c9b5488f0aca_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第四条（节选）　县级以上地方人民政府测绘地理信息主管部门负责本行政区域测绘地理信息工作的统一监督管理。
直接负责事项
-/
def check_5ca802163610_4 : Rule := ⟨.direct, "县级以上地方人民政府测绘地理信息主管部门", "本行政区域测绘地理信息工作的统一监督管理"⟩
theorem rule_5ca802163610_4 (x : Record) :
    assess check_5ca802163610_4 x = .missing ↔
      x.inScope check_5ca802163610_4.office check_5ca802163610_4.matter = .yes ∧
      allocation check_5ca802163610_4 x = .yes ∧ x.performed check_5ca802163610_4.office check_5ca802163610_4.matter = .no :=
  missing_iff _ _
example : tests check_5ca802163610_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第四条（节选）　沿海县级以上地方人民政府海洋行政主管部门负责本行政区毗邻海域使用的监督管理。
直接负责事项
-/
def check_5d90097a694d_4 : Rule := ⟨.direct, "沿海县级以上地方人民政府海洋行政主管部门", "本行政区毗邻海域使用的监督管理"⟩
theorem rule_5d90097a694d_4 (x : Record) :
    assess check_5d90097a694d_4 x = .missing ↔
      x.inScope check_5d90097a694d_4.office check_5d90097a694d_4.matter = .yes ∧
      allocation check_5d90097a694d_4 x = .yes ∧ x.performed check_5d90097a694d_4.office check_5d90097a694d_4.matter = .no :=
  missing_iff _ _
example : tests check_5d90097a694d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第五条（节选）　沿海县级以上地方人民政府公安机关负责海岸治安管理工作。
直接负责事项
-/
def check_2a297d8fe7c6_5 : Rule := ⟨.direct, "沿海县级以上地方人民政府公安机关", "海岸治安管理工作"⟩
theorem rule_2a297d8fe7c6_5 (x : Record) :
    assess check_2a297d8fe7c6_5 x = .missing ↔
      x.inScope check_2a297d8fe7c6_5.office check_2a297d8fe7c6_5.matter = .yes ∧
      allocation check_2a297d8fe7c6_5 x = .yes ∧ x.performed check_2a297d8fe7c6_5.office check_2a297d8fe7c6_5.matter = .no :=
  missing_iff _ _
example : tests check_2a297d8fe7c6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第五条（节选）　省人民政府发展和改革部门负责牵头本省海洋经济促进工作。
直接负责事项
-/
def check_94ce44fbded7_5 : Rule := ⟨.direct, "省人民政府发展和改革部门", "牵头本省海洋经济促进工作"⟩
theorem rule_94ce44fbded7_5 (x : Record) :
    assess check_94ce44fbded7_5 x = .missing ↔
      x.inScope check_94ce44fbded7_5.office check_94ce44fbded7_5.matter = .yes ∧
      allocation check_94ce44fbded7_5 x = .yes ∧ x.performed check_94ce44fbded7_5.office check_94ce44fbded7_5.matter = .no :=
  missing_iff _ _
example : tests check_94ce44fbded7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第四条（节选）　县级以上地方人民政府渔业行政主管部门负责本行政区域内渔港和渔业船舶管理工作。
直接负责事项
-/
def check_e15f6fdb746a_4 : Rule := ⟨.direct, "县级以上地方人民政府渔业行政主管部门", "本行政区域内渔港和渔业船舶管理工作"⟩
theorem rule_e15f6fdb746a_4 (x : Record) :
    assess check_e15f6fdb746a_4 x = .missing ↔
      x.inScope check_e15f6fdb746a_4.office check_e15f6fdb746a_4.matter = .yes ∧
      allocation check_e15f6fdb746a_4 x = .yes ∧ x.performed check_e15f6fdb746a_4.office check_e15f6fdb746a_4.matter = .no :=
  missing_iff _ _
example : tests check_e15f6fdb746a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第五条（节选）　省人民政府住房和城乡建设主管部门负责全省燃气管理工作。
直接负责事项
-/
def check_1289ae3a3fe4_5 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "全省燃气管理工作"⟩
theorem rule_1289ae3a3fe4_5 (x : Record) :
    assess check_1289ae3a3fe4_5 x = .missing ↔
      x.inScope check_1289ae3a3fe4_5.office check_1289ae3a3fe4_5.matter = .yes ∧
      allocation check_1289ae3a3fe4_5 x = .yes ∧ x.performed check_1289ae3a3fe4_5.office check_1289ae3a3fe4_5.matter = .no :=
  missing_iff _ _
example : tests check_1289ae3a3fe4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第五条（节选）　县级以上地方人民政府农业农村主管部门负责本行政区域内牲畜屠宰活动的监督管理工作。
直接负责事项
-/
def check_f61940fa982d_5 : Rule := ⟨.direct, "县级以上地方人民政府农业农村主管部门", "本行政区域内牲畜屠宰活动的监督管理工作"⟩
theorem rule_f61940fa982d_5 (x : Record) :
    assess check_f61940fa982d_5 x = .missing ↔
      x.inScope check_f61940fa982d_5.office check_f61940fa982d_5.matter = .yes ∧
      allocation check_f61940fa982d_5 x = .yes ∧ x.performed check_f61940fa982d_5.office check_f61940fa982d_5.matter = .no :=
  missing_iff _ _
example : tests check_f61940fa982d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第四条（节选）　县级以上地方人民政府财政、教育、公安、市场监督管理、人力资源和社会保障、广播电视、文化和旅游等部门应当按照各自的职责，协同做好献血工作。
职责分工事项
-/
def check_87af5dab2e76_4 : Rule := ⟨.allocated, "县级以上地方人民政府财政、教育、公安、市场监督管理、人力资源和社会保障、广播电视、文化和旅游等部门", "协同做好献血工作"⟩
theorem rule_87af5dab2e76_4 (x : Record) :
    assess check_87af5dab2e76_4 x = .missing ↔
      x.inScope check_87af5dab2e76_4.office check_87af5dab2e76_4.matter = .yes ∧
      allocation check_87af5dab2e76_4 x = .yes ∧ x.performed check_87af5dab2e76_4.office check_87af5dab2e76_4.matter = .no :=
  missing_iff _ _
example : tests check_87af5dab2e76_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第四条（节选）　省电信主管部门负责全省电信设施建设与保护的组织协调和监督管理。
直接负责事项
-/
def check_fdf5f53d1ffe_4 : Rule := ⟨.direct, "省电信主管部门", "全省电信设施建设与保护的组织协调和监督管理"⟩
theorem rule_fdf5f53d1ffe_4 (x : Record) :
    assess check_fdf5f53d1ffe_4 x = .missing ↔
      x.inScope check_fdf5f53d1ffe_4.office check_fdf5f53d1ffe_4.matter = .yes ∧
      allocation check_fdf5f53d1ffe_4 x = .yes ∧ x.performed check_fdf5f53d1ffe_4.office check_fdf5f53d1ffe_4.matter = .no :=
  missing_iff _ _
example : tests check_fdf5f53d1ffe_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第四条（节选）　县级以上地方人民政府有关行政管理部门以及电力监管机构按照各自职责依法承担电力设施建设、监督管理等相关工作。
职责分工事项
-/
def check_e3195043a382_4 : Rule := ⟨.allocated, "县级以上地方人民政府有关行政管理部门以及电力监管机构", "依法承担电力设施建设、监督管理等相关工作"⟩
theorem rule_e3195043a382_4 (x : Record) :
    assess check_e3195043a382_4 x = .missing ↔
      x.inScope check_e3195043a382_4.office check_e3195043a382_4.matter = .yes ∧
      allocation check_e3195043a382_4 x = .yes ∧ x.performed check_e3195043a382_4.office check_e3195043a382_4.matter = .no :=
  missing_iff _ _
example : tests check_e3195043a382_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第五条（节选）　县级以上地方人民政府市场监督管理（知识产权）部门负责组织、协调、实施知识产权保护和促进工作；
直接负责事项
-/
def check_1a181ee11d8c_5 : Rule := ⟨.direct, "县级以上地方人民政府市场监督管理（知识产权）部门", "组织、协调、实施知识产权保护和促进工作"⟩
theorem rule_1a181ee11d8c_5 (x : Record) :
    assess check_1a181ee11d8c_5 x = .missing ↔
      x.inScope check_1a181ee11d8c_5.office check_1a181ee11d8c_5.matter = .yes ∧
      allocation check_1a181ee11d8c_5 x = .yes ∧ x.performed check_1a181ee11d8c_5.office check_1a181ee11d8c_5.matter = .no :=
  missing_iff _ _
example : tests check_1a181ee11d8c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第六条（节选）　县级以上地质矿产主管部门负责本行政区域内矿产资源勘查、开发的监督管理工作。
直接负责事项
-/
def check_db10386e0afb_6 : Rule := ⟨.direct, "县级以上地质矿产主管部门", "本行政区域内矿产资源勘查、开发的监督管理工作"⟩
theorem rule_db10386e0afb_6 (x : Record) :
    assess check_db10386e0afb_6 x = .missing ↔
      x.inScope check_db10386e0afb_6.office check_db10386e0afb_6.matter = .yes ∧
      allocation check_db10386e0afb_6 x = .yes ∧ x.performed check_db10386e0afb_6.office check_db10386e0afb_6.matter = .no :=
  missing_iff _ _
example : tests check_db10386e0afb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第八条（节选）　省人民政府其他行政部门按照各自的职责范围，负责有关的科普工作。
职责分工事项
-/
def check_d253e906b541_8 : Rule := ⟨.allocated, "省人民政府其他行政部门", "负责有关的科普工作"⟩
theorem rule_d253e906b541_8 (x : Record) :
    assess check_d253e906b541_8 x = .missing ↔
      x.inScope check_d253e906b541_8.office check_d253e906b541_8.matter = .yes ∧
      allocation check_d253e906b541_8 x = .yes ∧ x.performed check_d253e906b541_8.office check_d253e906b541_8.matter = .no :=
  missing_iff _ _
example : tests check_d253e906b541_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第五条（节选）　省人民政府科学技术行政部门负责全省科学技术进步工作的宏观管理和统筹协调。
直接负责事项
-/
def check_4463078aba46_5 : Rule := ⟨.direct, "省人民政府科学技术行政部门", "全省科学技术进步工作的宏观管理和统筹协调"⟩
theorem rule_4463078aba46_5 (x : Record) :
    assess check_4463078aba46_5 x = .missing ↔
      x.inScope check_4463078aba46_5.office check_4463078aba46_5.matter = .yes ∧
      allocation check_4463078aba46_5 x = .yes ∧ x.performed check_4463078aba46_5.office check_4463078aba46_5.matter = .no :=
  missing_iff _ _
example : tests check_4463078aba46_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第五条（节选）　县级以上地方人民政府住房和城乡建设主管部门负责本行政区域内绿色建筑活动的指导和监督管理工作。
直接负责事项
-/
def check_86fe564a3c5e_5 : Rule := ⟨.direct, "县级以上地方人民政府住房和城乡建设主管部门", "本行政区域内绿色建筑活动的指导和监督管理工作"⟩
theorem rule_86fe564a3c5e_5 (x : Record) :
    assess check_86fe564a3c5e_5 x = .missing ↔
      x.inScope check_86fe564a3c5e_5.office check_86fe564a3c5e_5.matter = .yes ∧
      allocation check_86fe564a3c5e_5 x = .yes ∧ x.performed check_86fe564a3c5e_5.office check_86fe564a3c5e_5.matter = .no :=
  missing_iff _ _
example : tests check_86fe564a3c5e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第六条（节选）　省人民政府城乡规划主管部门负责指导、监督全省违法建设处置工作。
直接负责事项
-/
def check_bb9214469b24_6 : Rule := ⟨.direct, "省人民政府城乡规划主管部门", "指导、监督全省违法建设处置工作"⟩
theorem rule_bb9214469b24_6 (x : Record) :
    assess check_bb9214469b24_6 x = .missing ↔
      x.inScope check_bb9214469b24_6.office check_bb9214469b24_6.matter = .yes ∧
      allocation check_bb9214469b24_6 x = .yes ∧ x.performed check_bb9214469b24_6.office check_bb9214469b24_6.matter = .no :=
  missing_iff _ _
example : tests check_bb9214469b24_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第五条（节选）　县级以上地方人民政府交通运输主管部门负责组织领导本行政区域内的道路运输管理工作；
直接负责事项
-/
def check_5a4237eca946_5 : Rule := ⟨.direct, "县级以上地方人民政府交通运输主管部门", "组织领导本行政区域内的道路运输管理工作"⟩
theorem rule_5a4237eca946_5 (x : Record) :
    assess check_5a4237eca946_5 x = .missing ↔
      x.inScope check_5a4237eca946_5.office check_5a4237eca946_5.matter = .yes ∧
      allocation check_5a4237eca946_5 x = .yes ∧ x.performed check_5a4237eca946_5.office check_5a4237eca946_5.matter = .no :=
  missing_iff _ _
example : tests check_5a4237eca946_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第五十条（节选）　县级以上地方人民政府交通运输主管部门负责对同级道路运输管理机构实施道路运输安全管理工作进行指导监督。
直接负责事项
-/
def check_5a4237eca946_50 : Rule := ⟨.direct, "县级以上地方人民政府交通运输主管部门", "对同级道路运输管理机构实施道路运输安全管理工作进行指导监督"⟩
theorem rule_5a4237eca946_50 (x : Record) :
    assess check_5a4237eca946_50 x = .missing ↔
      x.inScope check_5a4237eca946_50.office check_5a4237eca946_50.matter = .yes ∧
      allocation check_5a4237eca946_50 x = .yes ∧ x.performed check_5a4237eca946_50.office check_5a4237eca946_50.matter = .no :=
  missing_iff _ _
example : tests check_5a4237eca946_50 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第五条（节选）　民政、司法、公安、教育、科技等部门按照各自职责，做好遗体、器官捐献的相关工作。
职责分工事项
-/
def check_4c08378a8bc7_5 : Rule := ⟨.allocated, "民政、司法、公安、教育、科技等部门", "做好遗体、器官捐献的相关工作"⟩
theorem rule_4c08378a8bc7_5 (x : Record) :
    assess check_4c08378a8bc7_5 x = .missing ↔
      x.inScope check_4c08378a8bc7_5.office check_4c08378a8bc7_5.matter = .yes ∧
      allocation check_4c08378a8bc7_5 x = .yes ∧ x.performed check_4c08378a8bc7_5.office check_4c08378a8bc7_5.matter = .no :=
  missing_iff _ _
example : tests check_4c08378a8bc7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第六条（节选）　其他有关部门按照各自职责做好闽台关系档案保护工作。
职责分工事项
-/
def check_ed8422b99659_6 : Rule := ⟨.allocated, "其他有关部门", "做好闽台关系档案保护工作"⟩
theorem rule_ed8422b99659_6 (x : Record) :
    assess check_ed8422b99659_6 x = .missing ↔
      x.inScope check_ed8422b99659_6.office check_ed8422b99659_6.matter = .yes ∧
      allocation check_ed8422b99659_6 x = .yes ∧ x.performed check_ed8422b99659_6.office check_ed8422b99659_6.matter = .no :=
  missing_iff _ _
example : tests check_ed8422b99659_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第十五条（节选）　省人民政府自然资源主管部门负责统筹闽江、九龙江流域新增建设用地总量控制和计划安排。
直接负责事项
-/
def check_c69bb6a47609_15 : Rule := ⟨.direct, "省人民政府自然资源主管部门", "统筹闽江、九龙江流域新增建设用地总量控制和计划安排"⟩
theorem rule_c69bb6a47609_15 (x : Record) :
    assess check_c69bb6a47609_15 x = .missing ↔
      x.inScope check_c69bb6a47609_15.office check_c69bb6a47609_15.matter = .yes ∧
      allocation check_c69bb6a47609_15 x = .yes ∧ x.performed check_c69bb6a47609_15.office check_c69bb6a47609_15.matter = .no :=
  missing_iff _ _
example : tests check_c69bb6a47609_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第十三条（节选）　省地震工作主管部门负责建设全省地震烈度速报系统。
直接负责事项
-/
def check_184ed64d7549_13 : Rule := ⟨.direct, "省地震工作主管部门", "建设全省地震烈度速报系统"⟩
theorem rule_184ed64d7549_13 (x : Record) :
    assess check_184ed64d7549_13 x = .missing ↔
      x.inScope check_184ed64d7549_13.office check_184ed64d7549_13.matter = .yes ∧
      allocation check_184ed64d7549_13 x = .yes ∧ x.performed check_184ed64d7549_13.office check_184ed64d7549_13.matter = .no :=
  missing_iff _ _
example : tests check_184ed64d7549_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第七条（节选）　其他有关部门按照各自职责做好非物质文化遗产保护、保存的相关工作。
职责分工事项
-/
def check_a7b32e078eb1_7 : Rule := ⟨.allocated, "其他有关部门", "做好非物质文化遗产保护、保存的相关工作"⟩
theorem rule_a7b32e078eb1_7 (x : Record) :
    assess check_a7b32e078eb1_7 x = .missing ↔
      x.inScope check_a7b32e078eb1_7.office check_a7b32e078eb1_7.matter = .yes ∧
      allocation check_a7b32e078eb1_7 x = .yes ∧ x.performed check_a7b32e078eb1_7.office check_a7b32e078eb1_7.matter = .no :=
  missing_iff _ _
example : tests check_a7b32e078eb1_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
