import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第四条（节选）　鼓励、支持和保护公民、法人或者其他组织对产品质量进行社会监督。
指定主体实际经办的核对
-/
def check_c211ec5f449d_4 : Rule :=
  ⟨"鼓励、支持和保护公民、法人或者其他组织", "鼓励、支持和保护公民、法人或者其他组织", "对产品质量进行社会监督", .routine⟩
theorem rule_c211ec5f449d_4 (e : Evidence) :
    completed check_c211ec5f449d_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_c211ec5f449d_4.scope = .yes ∧
    e.identity check_c211ec5f449d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c211ec5f449d_4.office check_c211ec5f449d_4.task = .yes ∧
    e.recorded check_c211ec5f449d_4.office check_c211ec5f449d_4.task = .yes ∧ routeCheck check_c211ec5f449d_4.route e = .yes :=
  completed_iff check_c211ec5f449d_4 e
example : tests check_c211ec5f449d_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第十七条（节选）　保护消费者权益的社会组织依法对产品生产、销售进行监督，受理消费者就产品质量问题的投诉，参与有关行政管理部门对产品质量的监督检查。
指定主体实际经办的核对
-/
def check_c211ec5f449d_17 : Rule :=
  ⟨"保护消费者权益的社会组织", "保护消费者权益的社会组织", "依法对产品生产、销售进行监督，受理消费者就产品质量问题的投诉，参与有关行政管理部门对产品质量的监督检查", .routine⟩
theorem rule_c211ec5f449d_17 (e : Evidence) :
    completed check_c211ec5f449d_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_c211ec5f449d_17.scope = .yes ∧
    e.identity check_c211ec5f449d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c211ec5f449d_17.office check_c211ec5f449d_17.task = .yes ∧
    e.recorded check_c211ec5f449d_17.office check_c211ec5f449d_17.task = .yes ∧ routeCheck check_c211ec5f449d_17.route e = .yes :=
  completed_iff check_c211ec5f449d_17 e
example : tests check_c211ec5f449d_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第三十五条（节选）　交通运输主管部门对公路和公路用地、建筑控制区以及公路附属设施依法实施管理和保护，并采用科学的管理方法和先进的技术手段，提高公路管理水平，逐步完善公路服务设施，保障公路的完好、安全和畅通。
指定主体实际经办的核对
-/
def check_583625fa1c80_35 : Rule :=
  ⟨"交通运输主管部门", "交通运输主管部门", "对公路和公路用地、建筑控制区以及公路附属设施依法实施管理和保护，并采用科学的管理方法和先进的技术手段，提高公路管理水平，逐步完善公路服务设施，保障公路的完好、安全和畅通", .routine⟩
theorem rule_583625fa1c80_35 (e : Evidence) :
    completed check_583625fa1c80_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_583625fa1c80_35.scope = .yes ∧
    e.identity check_583625fa1c80_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_583625fa1c80_35.office check_583625fa1c80_35.task = .yes ∧
    e.recorded check_583625fa1c80_35.office check_583625fa1c80_35.task = .yes ∧ routeCheck check_583625fa1c80_35.route e = .yes :=
  completed_iff check_583625fa1c80_35 e
example : tests check_583625fa1c80_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第四十条（节选）　新建、改建、扩建的道路、桥梁、隧道、广场地名标志由建设单位设置后移交有关管理责任人管理。
指定主体实际经办的核对
-/
def check_38bfce2b8504_40 : Rule :=
  ⟨"新建、改建、扩建的道路、桥梁、隧道、广场地名标志由", "建设单位", "设置后移交有关管理责任人管理", .routine⟩
theorem rule_38bfce2b8504_40 (e : Evidence) :
    completed check_38bfce2b8504_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_38bfce2b8504_40.scope = .yes ∧
    e.identity check_38bfce2b8504_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_38bfce2b8504_40.office check_38bfce2b8504_40.task = .yes ∧
    e.recorded check_38bfce2b8504_40.office check_38bfce2b8504_40.task = .yes ∧ routeCheck check_38bfce2b8504_40.route e = .yes :=
  completed_iff check_38bfce2b8504_40 e
example : tests check_38bfce2b8504_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第十六条（节选）　市人民政府、两河沿岸区人民政府、园区管理机构依法确定高水平专业团队参与滨水公共空间建设的设计咨询和管理。
指定主体实际经办的核对
-/
def check_411d801f030f_16 : Rule :=
  ⟨"市人民政府、两河沿岸区人民政府、园区管理机构", "市人民政府、两河沿岸区人民政府、园区管理机构", "依法确定高水平专业团队参与滨水公共空间建设的设计咨询和管理", .routine⟩
theorem rule_411d801f030f_16 (e : Evidence) :
    completed check_411d801f030f_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_411d801f030f_16.scope = .yes ∧
    e.identity check_411d801f030f_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_411d801f030f_16.office check_411d801f030f_16.task = .yes ∧
    e.recorded check_411d801f030f_16.office check_411d801f030f_16.task = .yes ∧ routeCheck check_411d801f030f_16.route e = .yes :=
  completed_iff check_411d801f030f_16 e
example : tests check_411d801f030f_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第六条（节选）　建设工程质量管理实行政府监管、企业负责、行业自律、社会监督的工作机制。
指定主体实际经办的核对
-/
def check_baea46f1855e_6 : Rule :=
  ⟨"建设工程质量管理实行政府监管、企业", "建设工程质量管理实行政府监管、企业", "负责、行业自律、社会监督的工作机制", .routine⟩
theorem rule_baea46f1855e_6 (e : Evidence) :
    completed check_baea46f1855e_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_baea46f1855e_6.scope = .yes ∧
    e.identity check_baea46f1855e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_baea46f1855e_6.office check_baea46f1855e_6.task = .yes ∧
    e.recorded check_baea46f1855e_6.office check_baea46f1855e_6.task = .yes ∧ routeCheck check_baea46f1855e_6.route e = .yes :=
  completed_iff check_baea46f1855e_6 e
example : tests check_baea46f1855e_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第六条（节选）　开发区所在地的镇人民代表大会和县级市、区人民代表大会常务委员会街道工作委员会依法负责联系辖区内的代表，围绕开发区相关工作，组织代表开展活动，反映代表和群众的建议、批评和意见，并依照法定职责做好监督和其他工作。
指定主体实际经办的核对
-/
def check_c940665d0840_6 : Rule :=
  ⟨"开发区所在地的镇人民代表大会和县级市、区人民代表大会常务委员会街道工作委员会", "开发区所在地的镇人民代表大会和县级市、区人民代表大会常务委员会街道工作委员会", "依法负责联系辖区内的代表，围绕开发区相关工作，组织代表开展活动，反映代表和群众的建议、批评和意见，并依照法定职责做好监督和其他工作", .routine⟩
theorem rule_c940665d0840_6 (e : Evidence) :
    completed check_c940665d0840_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_c940665d0840_6.scope = .yes ∧
    e.identity check_c940665d0840_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c940665d0840_6.office check_c940665d0840_6.task = .yes ∧
    e.recorded check_c940665d0840_6.office check_c940665d0840_6.task = .yes ∧ routeCheck check_c940665d0840_6.route e = .yes :=
  completed_iff check_c940665d0840_6 e
example : tests check_c940665d0840_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第五条（节选）　数据主管部门负责本行政区域内数据工作，建立健全数据工作相关制度并组织实施，推动数据要素市场建设，促进数据资源的整合、共享以及开发利用。
指定主体实际经办的核对
-/
def check_e2b87a45285a_5 : Rule :=
  ⟨"数据主管部门", "数据主管部门", "负责本行政区域内数据工作，建立健全数据工作相关制度并组织实施，推动数据要素市场建设，促进数据资源的整合、共享以及开发利用", .routine⟩
theorem rule_e2b87a45285a_5 (e : Evidence) :
    completed check_e2b87a45285a_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e2b87a45285a_5.scope = .yes ∧
    e.identity check_e2b87a45285a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e2b87a45285a_5.office check_e2b87a45285a_5.task = .yes ∧
    e.recorded check_e2b87a45285a_5.office check_e2b87a45285a_5.task = .yes ∧ routeCheck check_e2b87a45285a_5.route e = .yes :=
  completed_iff check_e2b87a45285a_5 e
example : tests check_e2b87a45285a_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第四十一条（节选）　数据主管部门会同有关部门合理规划数据基础设施建设，工业和信息化部门协调重大信息基础设施建设，牵头推进算力产业发展，统筹算力资源优化调度。
指定主体共同办理的核对
-/
def check_e2b87a45285a_41 : Rule :=
  ⟨"数据主管部门", "数据主管部门", "会同有关部门合理规划数据基础设施建设，工业和信息化部门协调重大信息基础设施建设，牵头推进算力产业发展，统筹算力资源优化调度", .coordination⟩
theorem rule_e2b87a45285a_41 (e : Evidence) :
    completed check_e2b87a45285a_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_e2b87a45285a_41.scope = .yes ∧
    e.identity check_e2b87a45285a_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e2b87a45285a_41.office check_e2b87a45285a_41.task = .yes ∧
    e.recorded check_e2b87a45285a_41.office check_e2b87a45285a_41.task = .yes ∧ routeCheck check_e2b87a45285a_41.route e = .yes :=
  completed_iff check_e2b87a45285a_41 e
example : tests check_e2b87a45285a_41 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第九条（节选）　各级各类开发区的档案机构管理本开发区形成的档案，并对开发区所属单位的档案工作实行业务指导。
指定主体实际经办的核对
-/
def check_494774c1e335_9 : Rule :=
  ⟨"各级各类开发区的档案机构", "各级各类开发区的档案机构", "管理本开发区形成的档案，并对开发区所属单位的档案工作实行业务指导", .routine⟩
theorem rule_494774c1e335_9 (e : Evidence) :
    completed check_494774c1e335_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_494774c1e335_9.scope = .yes ∧
    e.identity check_494774c1e335_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_494774c1e335_9.office check_494774c1e335_9.task = .yes ∧
    e.recorded check_494774c1e335_9.office check_494774c1e335_9.task = .yes ∧ routeCheck check_494774c1e335_9.route e = .yes :=
  completed_iff check_494774c1e335_9 e
example : tests check_494774c1e335_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第十三条（节选）　本市各级检察机关设立举报中心，设置接待室、举报箱和举报电话，并公布电话号码、地址和邮政编码，随时受理举报。
指定主体实际经办的核对
-/
def check_814abf84965b_13 : Rule :=
  ⟨"本市各级检察机关", "本市各级检察机关", "设立举报中心，设置接待室、举报箱和举报电话，并公布电话号码、地址和邮政编码，随时受理举报", .routine⟩
theorem rule_814abf84965b_13 (e : Evidence) :
    completed check_814abf84965b_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_814abf84965b_13.scope = .yes ∧
    e.identity check_814abf84965b_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_814abf84965b_13.office check_814abf84965b_13.task = .yes ∧
    e.recorded check_814abf84965b_13.office check_814abf84965b_13.task = .yes ∧ routeCheck check_814abf84965b_13.route e = .yes :=
  completed_iff check_814abf84965b_13 e
example : tests check_814abf84965b_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第二十一条（节选）　相关部门按照分工履行职责，落实河长制有关工作。
指定主体实际经办的核对
-/
def check_5aba2b9d4b26_21 : Rule :=
  ⟨"相关部门", "相关部门", "按照分工履行职责，落实河长制有关工作", .routine⟩
theorem rule_5aba2b9d4b26_21 (e : Evidence) :
    completed check_5aba2b9d4b26_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_5aba2b9d4b26_21.scope = .yes ∧
    e.identity check_5aba2b9d4b26_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5aba2b9d4b26_21.office check_5aba2b9d4b26_21.task = .yes ∧
    e.recorded check_5aba2b9d4b26_21.office check_5aba2b9d4b26_21.task = .yes ∧ routeCheck check_5aba2b9d4b26_21.route e = .yes :=
  completed_iff check_5aba2b9d4b26_21 e
example : tests check_5aba2b9d4b26_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第二十二条（节选）　市、县级市（区）、镇人民政府、街道办事处承担河长制具体工作的机构，根据本级总河长、河长决策事项拟定河长制年度工作要求，并定期将河道治理情况报送相应河长。
指定主体实际经办的核对
-/
def check_5aba2b9d4b26_22 : Rule :=
  ⟨"市、县级市（区）、镇人民政府、街道办事处", "市、县级市（区）、镇人民政府、街道办事处", "承担河长制具体工作的机构，根据本级总河长、河长决策事项拟定河长制年度工作要求，并定期将河道治理情况报送相应河长", .routine⟩
theorem rule_5aba2b9d4b26_22 (e : Evidence) :
    completed check_5aba2b9d4b26_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_5aba2b9d4b26_22.scope = .yes ∧
    e.identity check_5aba2b9d4b26_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5aba2b9d4b26_22.office check_5aba2b9d4b26_22.task = .yes ∧
    e.recorded check_5aba2b9d4b26_22.office check_5aba2b9d4b26_22.task = .yes ∧ routeCheck check_5aba2b9d4b26_22.route e = .yes :=
  completed_iff check_5aba2b9d4b26_22 e
example : tests check_5aba2b9d4b26_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第五条（节选）　版权、文广旅游部门依法负责著作权的促进和保护工作。
指定主体实际经办的核对
-/
def check_dbbea5e914b4_5 : Rule :=
  ⟨"版权、文广旅游部门", "版权、文广旅游部门", "依法负责著作权的促进和保护工作", .routine⟩
theorem rule_dbbea5e914b4_5 (e : Evidence) :
    completed check_dbbea5e914b4_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_dbbea5e914b4_5.scope = .yes ∧
    e.identity check_dbbea5e914b4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dbbea5e914b4_5.office check_dbbea5e914b4_5.task = .yes ∧
    e.recorded check_dbbea5e914b4_5.office check_dbbea5e914b4_5.task = .yes ∧ routeCheck check_dbbea5e914b4_5.route e = .yes :=
  completed_iff check_dbbea5e914b4_5 e
example : tests check_dbbea5e914b4_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三十九条（节选）　市、县级市、区人民政府根据区域定位及其发展优势，完善科技创新核心区、科技创新基地等空间布局，深化区域合作，畅通创新要素流动。
指定主体实际经办的核对
-/
def check_89eadd110cc4_39 : Rule :=
  ⟨"市、县级市、区人民政府", "市、县级市、区人民政府", "根据区域定位及其发展优势，完善科技创新核心区、科技创新基地等空间布局，深化区域合作，畅通创新要素流动", .routine⟩
theorem rule_89eadd110cc4_39 (e : Evidence) :
    completed check_89eadd110cc4_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_89eadd110cc4_39.scope = .yes ∧
    e.identity check_89eadd110cc4_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_89eadd110cc4_39.office check_89eadd110cc4_39.task = .yes ∧
    e.recorded check_89eadd110cc4_39.office check_89eadd110cc4_39.task = .yes ∧ routeCheck check_89eadd110cc4_39.route e = .yes :=
  completed_iff check_89eadd110cc4_39 e
example : tests check_89eadd110cc4_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
