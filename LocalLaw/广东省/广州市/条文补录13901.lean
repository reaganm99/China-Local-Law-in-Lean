import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三十六条（节选）　政务数据资源管理和信息共享的具体办法，由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_0b518ae15e59_36 : Rule :=
  ⟨"政务数据资源管理和信息共享的具体办法，由", "市人民政府", "另行制定", .routine⟩
theorem rule_0b518ae15e59_36 (e : Evidence) :
    completed check_0b518ae15e59_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_0b518ae15e59_36.scope = .yes ∧
    e.identity check_0b518ae15e59_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0b518ae15e59_36.office check_0b518ae15e59_36.task = .yes ∧
    e.recorded check_0b518ae15e59_36.office check_0b518ae15e59_36.task = .yes ∧ routeCheck check_0b518ae15e59_36.route e = .yes :=
  completed_iff check_0b518ae15e59_36 e
example : tests check_0b518ae15e59_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第十二条（节选）　因不满足国家规定的安全距离和环保标准，确需拆除线路通道内原有房屋等建筑物的，由区人民政府依法组织实施征收和补偿工作。
指定主体实际经办的核对
-/
def check_29dd1a75d8ad_12 : Rule :=
  ⟨"因不满足国家规定的安全距离和环保标准，确需拆除线路通道内原有房屋等建筑物的，由", "区人民政府", "依法组织实施征收和补偿工作", .routine⟩
theorem rule_29dd1a75d8ad_12 (e : Evidence) :
    completed check_29dd1a75d8ad_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_29dd1a75d8ad_12.scope = .yes ∧
    e.identity check_29dd1a75d8ad_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_29dd1a75d8ad_12.office check_29dd1a75d8ad_12.task = .yes ∧
    e.recorded check_29dd1a75d8ad_12.office check_29dd1a75d8ad_12.task = .yes ∧ routeCheck check_29dd1a75d8ad_12.route e = .yes :=
  completed_iff check_29dd1a75d8ad_12 e
example : tests check_29dd1a75d8ad_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市公共场所外语标识管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e65df1c0e84
原文节选
第四条（节选）　区人民政府负责外事工作的部门负责本行政区域内公共场所外语标识设置的监督，组织开展公共场所外语标识有关法规、标准的宣传。
指定主体实际经办的核对
-/
def check_6b5e15663763_4 : Rule :=
  ⟨"区人民政府", "区人民政府", "负责外事工作的部门负责本行政区域内公共场所外语标识设置的监督，组织开展公共场所外语标识有关法规、标准的宣传", .routine⟩
theorem rule_6b5e15663763_4 (e : Evidence) :
    completed check_6b5e15663763_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b5e15663763_4.scope = .yes ∧
    e.identity check_6b5e15663763_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b5e15663763_4.office check_6b5e15663763_4.task = .yes ∧
    e.recorded check_6b5e15663763_4.office check_6b5e15663763_4.task = .yes ∧ routeCheck check_6b5e15663763_4.route e = .yes :=
  completed_iff check_6b5e15663763_4 e
example : tests check_6b5e15663763_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第三十一条（节选）　镇、街道建立三方协商会议制度，参照执行本规定。
指定主体实际经办的核对
-/
def check_a711f98c7327_31 : Rule :=
  ⟨"镇、街道", "镇、街道", "建立三方协商会议制度，参照执行本规定", .routine⟩
theorem rule_a711f98c7327_31 (e : Evidence) :
    completed check_a711f98c7327_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_a711f98c7327_31.scope = .yes ∧
    e.identity check_a711f98c7327_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a711f98c7327_31.office check_a711f98c7327_31.task = .yes ∧
    e.recorded check_a711f98c7327_31.office check_a711f98c7327_31.task = .yes ∧ routeCheck check_a711f98c7327_31.route e = .yes :=
  completed_iff check_a711f98c7327_31 e
example : tests check_a711f98c7327_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第五十九条（节选）　南沙新区鼓励社会组织、征信机构在南沙新区开展人才信用评价和管理，建立人才信用记录，推广使用人才信用报告等信用产品。
指定主体实际经办的核对
-/
def check_2779f59e98d6_59 : Rule :=
  ⟨"南沙新区鼓励社会组织、征信机构", "南沙新区鼓励社会组织、征信机构", "在南沙新区开展人才信用评价和管理，建立人才信用记录，推广使用人才信用报告等信用产品", .routine⟩
theorem rule_2779f59e98d6_59 (e : Evidence) :
    completed check_2779f59e98d6_59 e = true ↔ e.sameMatter = true ∧ e.conditions check_2779f59e98d6_59.scope = .yes ∧
    e.identity check_2779f59e98d6_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2779f59e98d6_59.office check_2779f59e98d6_59.task = .yes ∧
    e.recorded check_2779f59e98d6_59.office check_2779f59e98d6_59.task = .yes ∧ routeCheck check_2779f59e98d6_59.route e = .yes :=
  completed_iff check_2779f59e98d6_59 e
example : tests check_2779f59e98d6_59 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第六十八条（节选）　法制工作委员会编制本市地方立法指引。
指定主体实际经办的核对
-/
def check_c864b564e634_68 : Rule :=
  ⟨"法制工作委员会", "法制工作委员会", "编制本市地方立法指引", .routine⟩
theorem rule_c864b564e634_68 (e : Evidence) :
    completed check_c864b564e634_68 e = true ↔ e.sameMatter = true ∧ e.conditions check_c864b564e634_68.scope = .yes ∧
    e.identity check_c864b564e634_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c864b564e634_68.office check_c864b564e634_68.task = .yes ∧
    e.recorded check_c864b564e634_68.office check_c864b564e634_68.task = .yes ∧ routeCheck check_c864b564e634_68.route e = .yes :=
  completed_iff check_c864b564e634_68 e
example : tests check_c864b564e634_68 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第七条（节选）　居民委员会、村民委员会和农村集体经济组织在街道办事处、镇人民政府的指导下，了解、反映居民、村民的改造需求，组织居民、村民有序参与城中村改造。
指定主体实际经办的核对
-/
def check_b0f3d1000090_7 : Rule :=
  ⟨"居民委员会、村民委员会和农村集体经济组织", "居民委员会、村民委员会和农村集体经济组织", "在街道办事处、镇人民政府的指导下，了解、反映居民、村民的改造需求，组织居民、村民有序参与城中村改造", .routine⟩
theorem rule_b0f3d1000090_7 (e : Evidence) :
    completed check_b0f3d1000090_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_b0f3d1000090_7.scope = .yes ∧
    e.identity check_b0f3d1000090_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b0f3d1000090_7.office check_b0f3d1000090_7.task = .yes ∧
    e.recorded check_b0f3d1000090_7.office check_b0f3d1000090_7.task = .yes ∧ routeCheck check_b0f3d1000090_7.route e = .yes :=
  completed_iff check_b0f3d1000090_7 e
example : tests check_b0f3d1000090_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第四条（节选）　市城市管理综合执法机关负责本条例的组织实施。
指定主体实际经办的核对
-/
def check_cc21165aaf13_4 : Rule :=
  ⟨"市城市管理综合执法机关", "市城市管理综合执法机关", "负责本条例的组织实施", .routine⟩
theorem rule_cc21165aaf13_4 (e : Evidence) :
    completed check_cc21165aaf13_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_cc21165aaf13_4.scope = .yes ∧
    e.identity check_cc21165aaf13_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cc21165aaf13_4.office check_cc21165aaf13_4.task = .yes ∧
    e.recorded check_cc21165aaf13_4.office check_cc21165aaf13_4.task = .yes ∧ routeCheck check_cc21165aaf13_4.route e = .yes :=
  completed_iff check_cc21165aaf13_4 e
example : tests check_cc21165aaf13_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第十八条（节选）　市、区人民政府设立见义勇为专项经费，并制定经费的管理和使用办法，用于奖励和保护见义勇为人员。
指定主体实际经办的核对
-/
def check_c3c0c3cf606d_18 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "设立见义勇为专项经费，并制定经费的管理和使用办法，用于奖励和保护见义勇为人员", .routine⟩
theorem rule_c3c0c3cf606d_18 (e : Evidence) :
    completed check_c3c0c3cf606d_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_c3c0c3cf606d_18.scope = .yes ∧
    e.identity check_c3c0c3cf606d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c3c0c3cf606d_18.office check_c3c0c3cf606d_18.task = .yes ∧
    e.recorded check_c3c0c3cf606d_18.office check_c3c0c3cf606d_18.task = .yes ∧ routeCheck check_c3c0c3cf606d_18.route e = .yes :=
  completed_iff check_c3c0c3cf606d_18 e
example : tests check_c3c0c3cf606d_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第五条（节选）　人民法院、人民检察院依法支持本市学校安全工作。
指定主体实际经办的核对
-/
def check_ae4730b3c2da_5 : Rule :=
  ⟨"人民法院、人民检察院", "人民法院、人民检察院", "依法支持本市学校安全工作", .routine⟩
theorem rule_ae4730b3c2da_5 (e : Evidence) :
    completed check_ae4730b3c2da_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_ae4730b3c2da_5.scope = .yes ∧
    e.identity check_ae4730b3c2da_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ae4730b3c2da_5.office check_ae4730b3c2da_5.task = .yes ∧
    e.recorded check_ae4730b3c2da_5.office check_ae4730b3c2da_5.task = .yes ∧ routeCheck check_ae4730b3c2da_5.route e = .yes :=
  completed_iff check_ae4730b3c2da_5 e
example : tests check_ae4730b3c2da_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第四十三条（节选）　各级人民政府设立的安全生产委员会由本级人民政府、下级人民政府或者本级人民政府派出机关、本级人民政府负有安全生产监督管理职责的部门以及其他相关单位的负责人组成。
指定主体实际经办的核对
-/
def check_bf01e52da037_43 : Rule :=
  ⟨"各级人民政府设立的安全生产委员会由", "本级人民政府、下级人民政府或者本级人民政府", "派出机关、本级人民政府负有安全生产监督管理职责的部门以及其他相关单位的负责人组成", .routine⟩
theorem rule_bf01e52da037_43 (e : Evidence) :
    completed check_bf01e52da037_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_bf01e52da037_43.scope = .yes ∧
    e.identity check_bf01e52da037_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bf01e52da037_43.office check_bf01e52da037_43.task = .yes ∧
    e.recorded check_bf01e52da037_43.office check_bf01e52da037_43.task = .yes ∧ routeCheck check_bf01e52da037_43.route e = .yes :=
  completed_iff check_bf01e52da037_43 e
example : tests check_bf01e52da037_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第五条（节选）　市教育行政部门主管全市幼儿园工作，并组织实施本条例。
指定主体实际经办的核对
-/
def check_9d783a2744d0_5 : Rule :=
  ⟨"市教育行政部门", "市教育行政部门", "主管全市幼儿园工作，并组织实施本条例", .routine⟩
theorem rule_9d783a2744d0_5 (e : Evidence) :
    completed check_9d783a2744d0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9d783a2744d0_5.scope = .yes ∧
    e.identity check_9d783a2744d0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9d783a2744d0_5.office check_9d783a2744d0_5.task = .yes ∧
    e.recorded check_9d783a2744d0_5.office check_9d783a2744d0_5.task = .yes ∧ routeCheck check_9d783a2744d0_5.route e = .yes :=
  completed_iff check_9d783a2744d0_5 e
example : tests check_9d783a2744d0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第十九条（节选）　学生托管服务机构和民办非学历教育机构的管理办法由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_d166b0c88325_19 : Rule :=
  ⟨"学生托管服务机构和民办非学历教育机构的管理办法由", "市人民政府", "另行制定", .routine⟩
theorem rule_d166b0c88325_19 (e : Evidence) :
    completed check_d166b0c88325_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_d166b0c88325_19.scope = .yes ∧
    e.identity check_d166b0c88325_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d166b0c88325_19.office check_d166b0c88325_19.task = .yes ∧
    e.recorded check_d166b0c88325_19.office check_d166b0c88325_19.task = .yes ∧ routeCheck check_d166b0c88325_19.route e = .yes :=
  completed_iff check_d166b0c88325_19 e
example : tests check_d166b0c88325_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第四条（节选）　广州市民政部门主管全市殡葬管理工作。
指定主体实际经办的核对
-/
def check_32b2fa54186e_4 : Rule :=
  ⟨"广州市民政部门", "广州市民政部门", "主管全市殡葬管理工作", .routine⟩
theorem rule_32b2fa54186e_4 (e : Evidence) :
    completed check_32b2fa54186e_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_32b2fa54186e_4.scope = .yes ∧
    e.identity check_32b2fa54186e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32b2fa54186e_4.office check_32b2fa54186e_4.task = .yes ∧
    e.recorded check_32b2fa54186e_4.office check_32b2fa54186e_4.task = .yes ∧ routeCheck check_32b2fa54186e_4.route e = .yes :=
  completed_iff check_32b2fa54186e_4 e
example : tests check_32b2fa54186e_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第四十一条（节选）　街道办事处、镇人民政府在上级防汛指挥机构统一指挥下，做好本辖区防汛抗洪的具体工作。
指定主体实际经办的核对
-/
def check_ec3525720597_41 : Rule :=
  ⟨"街道办事处、镇人民政府", "街道办事处、镇人民政府", "在上级防汛指挥机构统一指挥下，做好本辖区防汛抗洪的具体工作", .routine⟩
theorem rule_ec3525720597_41 (e : Evidence) :
    completed check_ec3525720597_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_ec3525720597_41.scope = .yes ∧
    e.identity check_ec3525720597_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ec3525720597_41.office check_ec3525720597_41.task = .yes ∧
    e.recorded check_ec3525720597_41.office check_ec3525720597_41.task = .yes ∧ routeCheck check_ec3525720597_41.route e = .yes :=
  completed_iff check_ec3525720597_41 e
example : tests check_ec3525720597_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第四条（节选）　市城市管理行政主管部门负责本市行政区域内的水域市容环境卫生管理工作，组织实施本条例。
指定主体实际经办的核对
-/
def check_d3b001ac09d2_4 : Rule :=
  ⟨"市城市管理行政主管部门", "市城市管理行政主管部门", "负责本市行政区域内的水域市容环境卫生管理工作，组织实施本条例", .routine⟩
theorem rule_d3b001ac09d2_4 (e : Evidence) :
    completed check_d3b001ac09d2_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_d3b001ac09d2_4.scope = .yes ∧
    e.identity check_d3b001ac09d2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d3b001ac09d2_4.office check_d3b001ac09d2_4.task = .yes ∧
    e.recorded check_d3b001ac09d2_4.office check_d3b001ac09d2_4.task = .yes ∧ routeCheck check_d3b001ac09d2_4.route e = .yes :=
  completed_iff check_d3b001ac09d2_4 e
example : tests check_d3b001ac09d2_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第三十三条（节选）　尚未明确行业主管部门的新业态，由市、区人民政府结合本地机构设置情况，明确具体行业主管部门以及监管职责分工。
指定主体实际经办的核对
-/
def check_6ed59a425910_33 : Rule :=
  ⟨"尚未明确行业主管部门的新业态，由", "市、区人民政府结合本地机构", "设置情况，明确具体行业主管部门以及监管职责分工", .routine⟩
theorem rule_6ed59a425910_33 (e : Evidence) :
    completed check_6ed59a425910_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ed59a425910_33.scope = .yes ∧
    e.identity check_6ed59a425910_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ed59a425910_33.office check_6ed59a425910_33.task = .yes ∧
    e.recorded check_6ed59a425910_33.office check_6ed59a425910_33.task = .yes ∧ routeCheck check_6ed59a425910_33.route e = .yes :=
  completed_iff check_6ed59a425910_33 e
example : tests check_6ed59a425910_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第四条（节选）　市林业行政主管部门负责本市湿地保护的组织、协调、指导和监督工作，并组织实施本规定。
指定主体实际经办的核对
-/
def check_67d15eb20b3b_4 : Rule :=
  ⟨"市林业行政主管部门", "市林业行政主管部门", "负责本市湿地保护的组织、协调、指导和监督工作，并组织实施本规定", .routine⟩
theorem rule_67d15eb20b3b_4 (e : Evidence) :
    completed check_67d15eb20b3b_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_67d15eb20b3b_4.scope = .yes ∧
    e.identity check_67d15eb20b3b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_67d15eb20b3b_4.office check_67d15eb20b3b_4.task = .yes ∧
    e.recorded check_67d15eb20b3b_4.office check_67d15eb20b3b_4.task = .yes ∧ routeCheck check_67d15eb20b3b_4.route e = .yes :=
  completed_iff check_67d15eb20b3b_4 e
example : tests check_67d15eb20b3b_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第六条（节选）　市生态环境主管部门对本市生态环境保护工作实施统一监督管理，组织实施本条例。
指定主体实际经办的核对
-/
def check_369481497de3_6 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "对本市生态环境保护工作实施统一监督管理，组织实施本条例", .routine⟩
theorem rule_369481497de3_6 (e : Evidence) :
    completed check_369481497de3_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_369481497de3_6.scope = .yes ∧
    e.identity check_369481497de3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_369481497de3_6.office check_369481497de3_6.task = .yes ∧
    e.recorded check_369481497de3_6.office check_369481497de3_6.task = .yes ∧ routeCheck check_369481497de3_6.route e = .yes :=
  completed_iff check_369481497de3_6 e
example : tests check_369481497de3_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第四条（节选）　市、区人民政府领导本行政区域内的科技创新工作，将科技创新纳入国民经济和社会发展规划，贯彻落实促进科技创新的法律、法规和政策，完善科技创新的制度和机制。
指定主体实际经办的核对
-/
def check_ff3556877d73_4 : Rule :=
  ⟨"市、区人民政府", "市、区人民政府", "领导本行政区域内的科技创新工作，将科技创新纳入国民经济和社会发展规划，贯彻落实促进科技创新的法律、法规和政策，完善科技创新的制度和机制", .routine⟩
theorem rule_ff3556877d73_4 (e : Evidence) :
    completed check_ff3556877d73_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff3556877d73_4.scope = .yes ∧
    e.identity check_ff3556877d73_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff3556877d73_4.office check_ff3556877d73_4.task = .yes ∧
    e.recorded check_ff3556877d73_4.office check_ff3556877d73_4.task = .yes ∧ routeCheck check_ff3556877d73_4.route e = .yes :=
  completed_iff check_ff3556877d73_4 e
example : tests check_ff3556877d73_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第五条（节选）　城市管理综合执法部门、规划和自然资源部门、镇人民政府统称查处机关，其职责分工由市人民政府另行制定。
指定主体实际经办的核对
-/
def check_a4f4e0273283_5 : Rule :=
  ⟨"城市管理综合执法部门、规划和自然资源部门、镇人民政府统称查处机关，其职责分工由", "市人民政府", "另行制定", .routine⟩
theorem rule_a4f4e0273283_5 (e : Evidence) :
    completed check_a4f4e0273283_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a4f4e0273283_5.scope = .yes ∧
    e.identity check_a4f4e0273283_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a4f4e0273283_5.office check_a4f4e0273283_5.task = .yes ∧
    e.recorded check_a4f4e0273283_5.office check_a4f4e0273283_5.task = .yes ∧ routeCheck check_a4f4e0273283_5.route e = .yes :=
  completed_iff check_a4f4e0273283_5 e
example : tests check_a4f4e0273283_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第三条（节选）　邮政管理部门负责邮政普遍服务和邮政市场的监督管理工作，并组织实施本条例。
指定主体实际经办的核对
-/
def check_34af9452b85c_3 : Rule :=
  ⟨"邮政管理部门", "邮政管理部门", "负责邮政普遍服务和邮政市场的监督管理工作，并组织实施本条例", .routine⟩
theorem rule_34af9452b85c_3 (e : Evidence) :
    completed check_34af9452b85c_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_34af9452b85c_3.scope = .yes ∧
    e.identity check_34af9452b85c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_34af9452b85c_3.office check_34af9452b85c_3.task = .yes ∧
    e.recorded check_34af9452b85c_3.office check_34af9452b85c_3.task = .yes ∧ routeCheck check_34af9452b85c_3.route e = .yes :=
  completed_iff check_34af9452b85c_3 e
example : tests check_34af9452b85c_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
