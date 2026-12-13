import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第三十五条（节选）　区域、行业职工代表大会可以由小型企业工会协商联合建立，或者由乡镇、街道、村、社区、开发区、科技园区、工业园区等地区工会负责组织和建立。
可选行为记录
-/
def check_441b8cf717e2_35 : Rule :=
  ⟨"区域、行业职工代表大会", "由小型企业工会协商联合建立，或者由乡镇、街道、村、社区、开发区、科技园区、工业园区等地区工会负责组织和建立", .ordinary⟩
theorem rule_441b8cf717e2_35 (e : Evidence) :
    (review check_441b8cf717e2_35 e = success check_441b8cf717e2_35.mode ↔
      e.scope check_441b8cf717e2_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_441b8cf717e2_35 e = .yes ∧ e.actionRecord check_441b8cf717e2_35.action = .yes) ∧
    (review check_441b8cf717e2_35 e = .unused ↔
      e.scope check_441b8cf717e2_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_441b8cf717e2_35 e, unused_iff check_441b8cf717e2_35 e⟩
example : tests check_441b8cf717e2_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第四十六条（节选）　企业职工一方与企业通过平等协商，可以就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项订立集体合同。
可选行为记录
-/
def check_441b8cf717e2_46 : Rule :=
  ⟨"企业职工一方与企业通过平等协商，", "就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项订立集体合同", .ordinary⟩
theorem rule_441b8cf717e2_46 (e : Evidence) :
    (review check_441b8cf717e2_46 e = success check_441b8cf717e2_46.mode ↔
      e.scope check_441b8cf717e2_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_441b8cf717e2_46 e = .yes ∧ e.actionRecord check_441b8cf717e2_46.action = .yes) ∧
    (review check_441b8cf717e2_46 e = .unused ↔
      e.scope check_441b8cf717e2_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_441b8cf717e2_46 e, unused_iff check_441b8cf717e2_46 e⟩
example : tests check_441b8cf717e2_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第二十六条（节选）　参加居民基本养老保险的重度残疾人经本人自愿申请，经审核后可以提前五年开始享受居民基本养老保险待遇。
可选行为记录
-/
def check_1f90cda263ef_26 : Rule :=
  ⟨"参加居民基本养老保险的重度残疾人经本人自愿申请，经审核后", "提前五年开始享受居民基本养老保险待遇", .ordinary⟩
theorem rule_1f90cda263ef_26 (e : Evidence) :
    (review check_1f90cda263ef_26 e = success check_1f90cda263ef_26.mode ↔
      e.scope check_1f90cda263ef_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1f90cda263ef_26 e = .yes ∧ e.actionRecord check_1f90cda263ef_26.action = .yes) ∧
    (review check_1f90cda263ef_26 e = .unused ↔
      e.scope check_1f90cda263ef_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1f90cda263ef_26 e, unused_iff check_1f90cda263ef_26 e⟩
example : tests check_1f90cda263ef_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第十二条（节选）　有条件的农村可以根据本地情况，将未承包的集体所有的部分土地、山林、水面、滩涂、荒山、草场等作为养老基地，收益供老年人养老及解决老年人其他方面的困难。
可选行为记录
-/
def check_a7c6648bb08a_12 : Rule :=
  ⟨"有条件的农村", "根据本地情况，将未承包的集体所有的部分土地、山林、水面、滩涂、荒山、草场等作为养老基地，收益供老年人养老及解决老年人其他方面的困难", .ordinary⟩
theorem rule_a7c6648bb08a_12 (e : Evidence) :
    (review check_a7c6648bb08a_12 e = success check_a7c6648bb08a_12.mode ↔
      e.scope check_a7c6648bb08a_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a7c6648bb08a_12 e = .yes ∧ e.actionRecord check_a7c6648bb08a_12.action = .yes) ∧
    (review check_a7c6648bb08a_12 e = .unused ↔
      e.scope check_a7c6648bb08a_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a7c6648bb08a_12 e, unused_iff check_a7c6648bb08a_12 e⟩
example : tests check_a7c6648bb08a_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第三十条（节选）　鼓励住宅建筑设计时在入户门框两侧预留不小于二十厘米可以张贴楹联的空间。
可选行为记录
-/
def check_bf198918c95b_30 : Rule :=
  ⟨"鼓励住宅建筑设计时在入户门框两侧预留不小于二十厘米", "张贴楹联的空间", .ordinary⟩
theorem rule_bf198918c95b_30 (e : Evidence) :
    (review check_bf198918c95b_30 e = success check_bf198918c95b_30.mode ↔
      e.scope check_bf198918c95b_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bf198918c95b_30 e = .yes ∧ e.actionRecord check_bf198918c95b_30.action = .yes) ∧
    (review check_bf198918c95b_30 e = .unused ↔
      e.scope check_bf198918c95b_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bf198918c95b_30 e, unused_iff check_bf198918c95b_30 e⟩
example : tests check_bf198918c95b_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第三十二条（节选）　城市更新项目经批准利用存量房产和土地，用于发展国家、省、市支持的新业态，在不改变用地主体的条件下，在国家规定的过渡期内，可以享受按照原用途、原土地权利类型使用土地的过渡期政策。
可选行为记录
-/
def check_ee104240cedd_32 : Rule :=
  ⟨"城市更新项目经批准利用存量房产和土地，用于发展国家、省、市支持的新业态，在不改变用地主体的条件下，在国家规定的过渡期内，", "享受按照原用途、原土地权利类型使用土地的过渡期政策", .ordinary⟩
theorem rule_ee104240cedd_32 (e : Evidence) :
    (review check_ee104240cedd_32 e = success check_ee104240cedd_32.mode ↔
      e.scope check_ee104240cedd_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ee104240cedd_32 e = .yes ∧ e.actionRecord check_ee104240cedd_32.action = .yes) ∧
    (review check_ee104240cedd_32 e = .unused ↔
      e.scope check_ee104240cedd_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ee104240cedd_32 e, unused_iff check_ee104240cedd_32 e⟩
example : tests check_ee104240cedd_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第十五条（节选）　城市轨道交通建设用地使用权可以在地上、地表、地下分别设立，城市轨道交通经营单位按照土地使用情况依法办理用地手续和权属登记。
可选行为记录
-/
def check_43b306a64e48_15 : Rule :=
  ⟨"城市轨道交通建设用地使用权", "在地上、地表、地下分别设立，城市轨道交通经营单位按照土地使用情况依法办理用地手续和权属登记", .ordinary⟩
theorem rule_43b306a64e48_15 (e : Evidence) :
    (review check_43b306a64e48_15 e = success check_43b306a64e48_15.mode ↔
      e.scope check_43b306a64e48_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_43b306a64e48_15 e = .yes ∧ e.actionRecord check_43b306a64e48_15.action = .yes) ∧
    (review check_43b306a64e48_15 e = .unused ↔
      e.scope check_43b306a64e48_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_43b306a64e48_15 e, unused_iff check_43b306a64e48_15 e⟩
example : tests check_43b306a64e48_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第九十三条（节选）　全体业主或者执行机构可以参照本条例业主大会、业主委员会相关组织制度、议事规则、财务管理、信息公开等规定，依法决定共同事项和实施物业管理。
可选行为记录
-/
def check_6a0924ef5b6d_93 : Rule :=
  ⟨"全体业主或者执行机构", "参照本条例业主大会、业主委员会相关组织制度、议事规则、财务管理、信息公开等规定，依法决定共同事项和实施物业管理", .ordinary⟩
theorem rule_6a0924ef5b6d_93 (e : Evidence) :
    (review check_6a0924ef5b6d_93 e = success check_6a0924ef5b6d_93.mode ↔
      e.scope check_6a0924ef5b6d_93.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6a0924ef5b6d_93 e = .yes ∧ e.actionRecord check_6a0924ef5b6d_93.action = .yes) ∧
    (review check_6a0924ef5b6d_93 e = .unused ↔
      e.scope check_6a0924ef5b6d_93.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6a0924ef5b6d_93 e, unused_iff check_6a0924ef5b6d_93 e⟩
example : tests check_6a0924ef5b6d_93 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第四十四条（节选）　国家机关，法律、法规授权的具有社会公共事务管理职能的组织，以及纳入行政编制管理且经费由财政负担的群团组织，可以通过政府购买服务方式，将符合条件的矛盾纠纷化解工作委托社会力量办理，所需服务纳入本级政府购买服务指导性目录。
可选行为记录
-/
def check_dab875d950e5_44 : Rule :=
  ⟨"国家机关，法律、法规授权的具有社会公共事务管理职能的组织，以及纳入行政编制管理且经费由财政负担的群团组织，", "通过政府购买服务方式，将符合条件的矛盾纠纷化解工作委托社会力量办理，所需服务纳入本级政府购买服务指导性目录", .ordinary⟩
theorem rule_dab875d950e5_44 (e : Evidence) :
    (review check_dab875d950e5_44 e = success check_dab875d950e5_44.mode ↔
      e.scope check_dab875d950e5_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_dab875d950e5_44 e = .yes ∧ e.actionRecord check_dab875d950e5_44.action = .yes) ∧
    (review check_dab875d950e5_44 e = .unused ↔
      e.scope check_dab875d950e5_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_dab875d950e5_44 e, unused_iff check_dab875d950e5_44 e⟩
example : tests check_dab875d950e5_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第十条（节选）　组织和个人可以在高新区投资、设立企业或者机构，从事高新技术及其产品的研究、开发、生产、经营和咨询服务活动。
可选行为记录
-/
def check_83f3af86cb9d_10 : Rule :=
  ⟨"组织和个人", "在高新区投资、设立企业或者机构，从事高新技术及其产品的研究、开发、生产、经营和咨询服务活动", .ordinary⟩
theorem rule_83f3af86cb9d_10 (e : Evidence) :
    (review check_83f3af86cb9d_10 e = success check_83f3af86cb9d_10.mode ↔
      e.scope check_83f3af86cb9d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_83f3af86cb9d_10 e = .yes ∧ e.actionRecord check_83f3af86cb9d_10.action = .yes) ∧
    (review check_83f3af86cb9d_10 e = .unused ↔
      e.scope check_83f3af86cb9d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_83f3af86cb9d_10 e, unused_iff check_83f3af86cb9d_10 e⟩
example : tests check_83f3af86cb9d_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第二十一条（节选）　高新区具备进出口经营条件的高新技术企业及其他生产企业和科研机构，经外贸行政主管部门批准可以从事自营进出口活动。
可选行为记录
-/
def check_83f3af86cb9d_21 : Rule :=
  ⟨"高新区具备进出口经营条件的高新技术企业及其他生产企业和科研机构，经外贸行政主管部门批准", "从事自营进出口活动", .ordinary⟩
theorem rule_83f3af86cb9d_21 (e : Evidence) :
    (review check_83f3af86cb9d_21 e = success check_83f3af86cb9d_21.mode ↔
      e.scope check_83f3af86cb9d_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_83f3af86cb9d_21 e = .yes ∧ e.actionRecord check_83f3af86cb9d_21.action = .yes) ∧
    (review check_83f3af86cb9d_21 e = .unused ↔
      e.scope check_83f3af86cb9d_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_83f3af86cb9d_21 e, unused_iff check_83f3af86cb9d_21 e⟩
example : tests check_83f3af86cb9d_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
