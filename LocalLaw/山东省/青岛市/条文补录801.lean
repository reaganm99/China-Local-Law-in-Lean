import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第三条（节选）　科技、经贸、公安、工商行政管理等有关部门应当按照各自职责,共同做好专利保护工作。
职责分工事项
-/
def check_46af0c27b3cf_3 : Rule := ⟨.allocated, "科技、经贸、公安、工商行政管理等有关部门", ",共同做好专利保护工作"⟩
theorem rule_46af0c27b3cf_3 (x : Record) :
    assess check_46af0c27b3cf_3 x = .missing ↔
      x.inScope check_46af0c27b3cf_3.office check_46af0c27b3cf_3.matter = .yes ∧
      allocation check_46af0c27b3cf_3 x = .yes ∧ x.performed check_46af0c27b3cf_3.office check_46af0c27b3cf_3.matter = .no :=
  missing_iff _ _
example : tests check_46af0c27b3cf_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第十九条（节选）　教育行政部门、建设行政主管部门负责中小学校规划建设的组织实施。
直接负责事项
-/
def check_ac34d7313b31_19 : Rule := ⟨.direct, "教育行政部门、建设行政主管部门", "中小学校规划建设的组织实施"⟩
theorem rule_ac34d7313b31_19 (x : Record) :
    assess check_ac34d7313b31_19 x = .missing ↔
      x.inScope check_ac34d7313b31_19.office check_ac34d7313b31_19.matter = .yes ∧
      allocation check_ac34d7313b31_19 x = .yes ∧ x.performed check_ac34d7313b31_19.office check_ac34d7313b31_19.matter = .no :=
  missing_iff _ _
example : tests check_ac34d7313b31_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第四条（节选）　发展改革、人力资源和社会保障、教育、科学技术、工业和信息化、司法行政、财政、应急管理、国有资产监督管理等部门按照各自职责，负责产业工人队伍建设相关工作。
职责分工事项
-/
def check_e801fdbc44eb_4 : Rule := ⟨.allocated, "发展改革、人力资源和社会保障、教育、科学技术、工业和信息化、司法行政、财政、应急管理、国有资产监督管理等部门", "负责产业工人队伍建设相关工作"⟩
theorem rule_e801fdbc44eb_4 (x : Record) :
    assess check_e801fdbc44eb_4 x = .missing ↔
      x.inScope check_e801fdbc44eb_4.office check_e801fdbc44eb_4.matter = .yes ∧
      allocation check_e801fdbc44eb_4 x = .yes ∧ x.performed check_e801fdbc44eb_4.office check_e801fdbc44eb_4.matter = .no :=
  missing_iff _ _
example : tests check_e801fdbc44eb_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第四条（节选）　其他有关行政管理部门在各自职责范围内，配合价格主管部门做好价格监测工作。
职责分工事项
-/
def check_daec50664faf_4 : Rule := ⟨.allocated, "其他有关行政管理部门", "配合价格主管部门做好价格监测工作"⟩
theorem rule_daec50664faf_4 (x : Record) :
    assess check_daec50664faf_4 x = .missing ↔
      x.inScope check_daec50664faf_4.office check_daec50664faf_4.matter = .yes ∧
      allocation check_daec50664faf_4 x = .yes ∧ x.performed check_daec50664faf_4.office check_daec50664faf_4.matter = .no :=
  missing_iff _ _
example : tests check_daec50664faf_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第二条（节选）　城乡建设行政主管部门负责供热设施建设、维护的管理工作。
直接负责事项
-/
def check_9ebeece0cf03_2 : Rule := ⟨.direct, "城乡建设行政主管部门", "供热设施建设、维护的管理工作"⟩
theorem rule_9ebeece0cf03_2 (x : Record) :
    assess check_9ebeece0cf03_2 x = .missing ↔
      x.inScope check_9ebeece0cf03_2.office check_9ebeece0cf03_2.matter = .yes ∧
      allocation check_9ebeece0cf03_2 x = .yes ∧ x.performed check_9ebeece0cf03_2.office check_9ebeece0cf03_2.matter = .no :=
  missing_iff _ _
example : tests check_9ebeece0cf03_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第五条（节选）　自然资源和规划部门负责停车场的规划和用地管理工作。
直接负责事项
-/
def check_709e18a77cb9_5 : Rule := ⟨.direct, "自然资源和规划部门", "停车场的规划和用地管理工作"⟩
theorem rule_709e18a77cb9_5 (x : Record) :
    assess check_709e18a77cb9_5 x = .missing ↔
      x.inScope check_709e18a77cb9_5.office check_709e18a77cb9_5.matter = .yes ∧
      allocation check_709e18a77cb9_5 x = .yes ∧ x.performed check_709e18a77cb9_5.office check_709e18a77cb9_5.matter = .no :=
  missing_iff _ _
example : tests check_709e18a77cb9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第五十七条（节选）　发展改革、公安、市场监管、行政审批、综合执法等部门应当根据各自职责，建立停车场经营者、管理者、使用者的信用记录。
职责分工事项
-/
def check_709e18a77cb9_57 : Rule := ⟨.allocated, "发展改革、公安、市场监管、行政审批、综合执法等部门", "建立停车场经营者、管理者、使用者的信用记录"⟩
theorem rule_709e18a77cb9_57 (x : Record) :
    assess check_709e18a77cb9_57 x = .missing ↔
      x.inScope check_709e18a77cb9_57.office check_709e18a77cb9_57.matter = .yes ∧
      allocation check_709e18a77cb9_57 x = .yes ∧ x.performed check_709e18a77cb9_57.office check_709e18a77cb9_57.matter = .no :=
  missing_iff _ _
example : tests check_709e18a77cb9_57 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第四十三条（节选）　体育行政部门和有关部门应当按照各自职责，对高危险性体育项目经营活动和高风险性体育赛事活动加强监督管理。
职责分工事项
-/
def check_ee8c890a4a03_43 : Rule := ⟨.allocated, "体育行政部门和有关部门", "对高危险性体育项目经营活动和高风险性体育赛事活动加强监督管理"⟩
theorem rule_ee8c890a4a03_43 (x : Record) :
    assess check_ee8c890a4a03_43 x = .missing ↔
      x.inScope check_ee8c890a4a03_43.office check_ee8c890a4a03_43.matter = .yes ∧
      allocation check_ee8c890a4a03_43 x = .yes ∧ x.performed check_ee8c890a4a03_43.office check_ee8c890a4a03_43.matter = .no :=
  missing_iff _ _
example : tests check_ee8c890a4a03_43 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第三条（节选）　公安、规划、土地等有关部门应当按照各自职责,协同交通主管部门及公路管理机构做好有关管理工作。
职责分工事项
-/
def check_f40cfcc2e551_3 : Rule := ⟨.allocated, "公安、规划、土地等有关部门", ",协同交通主管部门及公路管理机构做好有关管理工作"⟩
theorem rule_f40cfcc2e551_3 (x : Record) :
    assess check_f40cfcc2e551_3 x = .missing ↔
      x.inScope check_f40cfcc2e551_3.office check_f40cfcc2e551_3.matter = .yes ∧
      allocation check_f40cfcc2e551_3 x = .yes ∧ x.performed check_f40cfcc2e551_3.office check_f40cfcc2e551_3.matter = .no :=
  missing_iff _ _
example : tests check_f40cfcc2e551_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第三条（节选）　工商、卫生等部门按照各自职责，做好养犬管理相关工作。
职责分工事项
-/
def check_6c7afb5ef876_3 : Rule := ⟨.allocated, "工商、卫生等部门", "做好养犬管理相关工作"⟩
theorem rule_6c7afb5ef876_3 (x : Record) :
    assess check_6c7afb5ef876_3 x = .missing ↔
      x.inScope check_6c7afb5ef876_3.office check_6c7afb5ef876_3.matter = .yes ∧
      allocation check_6c7afb5ef876_3 x = .yes ∧ x.performed check_6c7afb5ef876_3.office check_6c7afb5ef876_3.matter = .no :=
  missing_iff _ _
example : tests check_6c7afb5ef876_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第三条（节选）　市、区(市)农业行政管理部门和乡级人民政府负责对农村集体资产管理工作的指导、监督及相关行政管理工作。
直接负责事项
-/
def check_1673aa77b109_3 : Rule := ⟨.direct, "市、区(市)农业行政管理部门和乡级人民政府", "对农村集体资产管理工作的指导、监督及相关行政管理工作"⟩
theorem rule_1673aa77b109_3 (x : Record) :
    assess check_1673aa77b109_3 x = .missing ↔
      x.inScope check_1673aa77b109_3.office check_1673aa77b109_3.matter = .yes ∧
      allocation check_1673aa77b109_3 x = .yes ∧ x.performed check_1673aa77b109_3.office check_1673aa77b109_3.matter = .no :=
  missing_iff _ _
example : tests check_1673aa77b109_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第三条（节选）　公安、市场监督管理、应急管理、卫生健康等部门按照各自职责，协助人力资源和社会保障行政部门开展劳动保障监察工作。
职责分工事项
-/
def check_fd76a97fb452_3 : Rule := ⟨.allocated, "公安、市场监督管理、应急管理、卫生健康等部门", "协助人力资源和社会保障行政部门开展劳动保障监察工作"⟩
theorem rule_fd76a97fb452_3 (x : Record) :
    assess check_fd76a97fb452_3 x = .missing ↔
      x.inScope check_fd76a97fb452_3.office check_fd76a97fb452_3.matter = .yes ∧
      allocation check_fd76a97fb452_3 x = .yes ∧ x.performed check_fd76a97fb452_3.office check_fd76a97fb452_3.matter = .no :=
  missing_iff _ _
example : tests check_fd76a97fb452_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第四条（节选）　市、区（市）人民政府负责本行政区域的房屋征收与补偿工作。
直接负责事项
-/
def check_a5073362bb07_4 : Rule := ⟨.direct, "市、区（市）人民政府", "本行政区域的房屋征收与补偿工作"⟩
theorem rule_a5073362bb07_4 (x : Record) :
    assess check_a5073362bb07_4 x = .missing ↔
      x.inScope check_a5073362bb07_4.office check_a5073362bb07_4.matter = .yes ∧
      allocation check_a5073362bb07_4 x = .yes ∧ x.performed check_a5073362bb07_4.office check_a5073362bb07_4.matter = .no :=
  missing_iff _ _
example : tests check_a5073362bb07_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第六条（节选）　自然资源和规划主管部门负责地下空间的规划、用地和不动产登记管理工作。
直接负责事项
-/
def check_6ec6308781b3_6 : Rule := ⟨.direct, "自然资源和规划主管部门", "地下空间的规划、用地和不动产登记管理工作"⟩
theorem rule_6ec6308781b3_6 (x : Record) :
    assess check_6ec6308781b3_6 x = .missing ↔
      x.inScope check_6ec6308781b3_6.office check_6ec6308781b3_6.matter = .yes ∧
      allocation check_6ec6308781b3_6 x = .yes ∧ x.performed check_6ec6308781b3_6.office check_6ec6308781b3_6.matter = .no :=
  missing_iff _ _
example : tests check_6ec6308781b3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第三条（节选）　土地、建设、城管执法、环境保护、海洋、人民防空、文物等部门按照各自职责，做好城乡规划管理的相关工作。
职责分工事项
-/
def check_01de1bcc0d36_3 : Rule := ⟨.allocated, "土地、建设、城管执法、环境保护、海洋、人民防空、文物等部门", "做好城乡规划管理的相关工作"⟩
theorem rule_01de1bcc0d36_3 (x : Record) :
    assess check_01de1bcc0d36_3 x = .missing ↔
      x.inScope check_01de1bcc0d36_3.office check_01de1bcc0d36_3.matter = .yes ∧
      allocation check_01de1bcc0d36_3 x = .yes ∧ x.performed check_01de1bcc0d36_3.office check_01de1bcc0d36_3.matter = .no :=
  missing_iff _ _
example : tests check_01de1bcc0d36_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第十一条（节选）　市和县级市人民政府负责组织编制总体规划的具体工作由城乡规划主管部门承担。
直接负责事项
-/
def check_01de1bcc0d36_11 : Rule := ⟨.direct, "市和县级市人民政府", "组织编制总体规划的具体工作由城乡规划主管部门承担"⟩
theorem rule_01de1bcc0d36_11 (x : Record) :
    assess check_01de1bcc0d36_11 x = .missing ↔
      x.inScope check_01de1bcc0d36_11.office check_01de1bcc0d36_11.matter = .yes ∧
      allocation check_01de1bcc0d36_11 x = .yes ∧ x.performed check_01de1bcc0d36_11.office check_01de1bcc0d36_11.matter = .no :=
  missing_iff _ _
example : tests check_01de1bcc0d36_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第三条（节选）　市道路运输管理机构负责市南区、市北区、四方区、李沧区、崂山区、城阳区范围内的城市公共汽车客运管理工作。
直接负责事项
-/
def check_aad1d9883f2f_3 : Rule := ⟨.direct, "市道路运输管理机构", "市南区、市北区、四方区、李沧区、崂山区、城阳区范围内的城市公共汽车客运管理工作"⟩
theorem rule_aad1d9883f2f_3 (x : Record) :
    assess check_aad1d9883f2f_3 x = .missing ↔
      x.inScope check_aad1d9883f2f_3.office check_aad1d9883f2f_3.matter = .yes ∧
      allocation check_aad1d9883f2f_3 x = .yes ∧ x.performed check_aad1d9883f2f_3.office check_aad1d9883f2f_3.matter = .no :=
  missing_iff _ _
example : tests check_aad1d9883f2f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第五条（节选）　城乡规划主管部门负责地下管线的规划管理工作。
直接负责事项
-/
def check_73108cbece54_5 : Rule := ⟨.direct, "城乡规划主管部门", "地下管线的规划管理工作"⟩
theorem rule_73108cbece54_5 (x : Record) :
    assess check_73108cbece54_5 x = .missing ↔
      x.inScope check_73108cbece54_5.office check_73108cbece54_5.matter = .yes ∧
      allocation check_73108cbece54_5 x = .yes ∧ x.performed check_73108cbece54_5.office check_73108cbece54_5.matter = .no :=
  missing_iff _ _
example : tests check_73108cbece54_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第三条（节选）　市房屋行政主管部门负责全市房地产经营的管理工作。
直接负责事项
-/
def check_3758a3a7b6e2_3 : Rule := ⟨.direct, "市房屋行政主管部门", "全市房地产经营的管理工作"⟩
theorem rule_3758a3a7b6e2_3 (x : Record) :
    assess check_3758a3a7b6e2_3 x = .missing ↔
      x.inScope check_3758a3a7b6e2_3.office check_3758a3a7b6e2_3.matter = .yes ∧
      allocation check_3758a3a7b6e2_3 x = .yes ∧ x.performed check_3758a3a7b6e2_3.office check_3758a3a7b6e2_3.matter = .no :=
  missing_iff _ _
example : tests check_3758a3a7b6e2_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第三条（节选）　市城市园林绿化行政主管部门负责全市的城市绿化工作。
直接负责事项
-/
def check_12abdb80a507_3 : Rule := ⟨.direct, "市城市园林绿化行政主管部门", "全市的城市绿化工作"⟩
theorem rule_12abdb80a507_3 (x : Record) :
    assess check_12abdb80a507_3 x = .missing ↔
      x.inScope check_12abdb80a507_3.office check_12abdb80a507_3.matter = .yes ∧
      allocation check_12abdb80a507_3 x = .yes ∧ x.performed check_12abdb80a507_3.office check_12abdb80a507_3.matter = .no :=
  missing_iff _ _
example : tests check_12abdb80a507_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第六条（节选）　其他相关行政管理部门应当按照各自职责，做好城市风貌保护的有关工作。
职责分工事项
-/
def check_f8e0212388ad_6 : Rule := ⟨.allocated, "其他相关行政管理部门", "做好城市风貌保护的有关工作"⟩
theorem rule_f8e0212388ad_6 (x : Record) :
    assess check_f8e0212388ad_6 x = .missing ↔
      x.inScope check_f8e0212388ad_6.office check_f8e0212388ad_6.matter = .yes ∧
      allocation check_f8e0212388ad_6 x = .yes ∧ x.performed check_f8e0212388ad_6.office check_f8e0212388ad_6.matter = .no :=
  missing_iff _ _
example : tests check_f8e0212388ad_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第四条（节选）　市排水主管部门负责本市排水监督管理工作。
直接负责事项
-/
def check_4b3429cc2146_4 : Rule := ⟨.direct, "市排水主管部门", "本市排水监督管理工作"⟩
theorem rule_4b3429cc2146_4 (x : Record) :
    assess check_4b3429cc2146_4 x = .missing ↔
      x.inScope check_4b3429cc2146_4.office check_4b3429cc2146_4.matter = .yes ∧
      allocation check_4b3429cc2146_4 x = .yes ∧ x.performed check_4b3429cc2146_4.office check_4b3429cc2146_4.matter = .no :=
  missing_iff _ _
example : tests check_4b3429cc2146_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第四条（节选）　其他有关管理部门按照各自职责，协同做好对大气污染防治的监督管理工作。
职责分工事项
-/
def check_1f8d1c09cb9c_4 : Rule := ⟨.allocated, "其他有关管理部门", "协同做好对大气污染防治的监督管理工作"⟩
theorem rule_1f8d1c09cb9c_4 (x : Record) :
    assess check_1f8d1c09cb9c_4 x = .missing ↔
      x.inScope check_1f8d1c09cb9c_4.office check_1f8d1c09cb9c_4.matter = .yes ∧
      allocation check_1f8d1c09cb9c_4 x = .yes ∧ x.performed check_1f8d1c09cb9c_4.office check_1f8d1c09cb9c_4.matter = .no :=
  missing_iff _ _
example : tests check_1f8d1c09cb9c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第四条（节选）　市、区（市）人民政府有关主管部门按照各自职责，做好学前教育相关工作。
职责分工事项
-/
def check_a2ace94286c2_4 : Rule := ⟨.allocated, "市、区（市）人民政府有关主管部门", "做好学前教育相关工作"⟩
theorem rule_a2ace94286c2_4 (x : Record) :
    assess check_a2ace94286c2_4 x = .missing ↔
      x.inScope check_a2ace94286c2_4.office check_a2ace94286c2_4.matter = .yes ∧
      allocation check_a2ace94286c2_4 x = .yes ∧ x.performed check_a2ace94286c2_4.office check_a2ace94286c2_4.matter = .no :=
  missing_iff _ _
example : tests check_a2ace94286c2_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第七条（节选）　其他负有安全生产监督管理职责的部门在各自职责范围内，对有关行业、领域的安全生产工作实施监督管理。
职责分工事项
-/
def check_95956739203e_7 : Rule := ⟨.allocated, "其他负有安全生产监督管理职责的部门", "对有关行业、领域的安全生产工作实施监督管理"⟩
theorem rule_95956739203e_7 (x : Record) :
    assess check_95956739203e_7 x = .missing ↔
      x.inScope check_95956739203e_7.office check_95956739203e_7.matter = .yes ∧
      allocation check_95956739203e_7 x = .yes ∧ x.performed check_95956739203e_7.office check_95956739203e_7.matter = .no :=
  missing_iff _ _
example : tests check_95956739203e_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第四条（节选）　市、区（市）人民政府教育、公安、民政、司法行政、财政、人力资源和社会保障、农业、卫生、人口和计划生育、统计等有关行政部门应当按照各自的职责，依法保障和维护妇女权益。
职责分工事项
-/
def check_aecad8dee743_4 : Rule := ⟨.allocated, "市、区（市）人民政府教育、公安、民政、司法行政、财政、人力资源和社会保障、农业、卫生、人口和计划生育、统计等有关行政部门", "依法保障和维护妇女权益"⟩
theorem rule_aecad8dee743_4 (x : Record) :
    assess check_aecad8dee743_4 x = .missing ↔
      x.inScope check_aecad8dee743_4.office check_aecad8dee743_4.matter = .yes ∧
      allocation check_aecad8dee743_4 x = .yes ∧ x.performed check_aecad8dee743_4.office check_aecad8dee743_4.matter = .no :=
  missing_iff _ _
example : tests check_aecad8dee743_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第三条（节选）　市教育行政部门负责本市教师队伍建设规划的实施和教师队伍的宏观管理。
直接负责事项
-/
def check_95d79d4d917f_3 : Rule := ⟨.direct, "市教育行政部门", "本市教师队伍建设规划的实施和教师队伍的宏观管理"⟩
theorem rule_95d79d4d917f_3 (x : Record) :
    assess check_95d79d4d917f_3 x = .missing ↔
      x.inScope check_95d79d4d917f_3.office check_95d79d4d917f_3.matter = .yes ∧
      allocation check_95d79d4d917f_3 x = .yes ∧ x.performed check_95d79d4d917f_3.office check_95d79d4d917f_3.matter = .no :=
  missing_iff _ _
example : tests check_95d79d4d917f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第三条（节选）　市烟草专卖行政主管部门负责本市行政区域内的烟草专卖管理工作。
直接负责事项
-/
def check_0c68bfe09d54_3 : Rule := ⟨.direct, "市烟草专卖行政主管部门", "本市行政区域内的烟草专卖管理工作"⟩
theorem rule_0c68bfe09d54_3 (x : Record) :
    assess check_0c68bfe09d54_3 x = .missing ↔
      x.inScope check_0c68bfe09d54_3.office check_0c68bfe09d54_3.matter = .yes ∧
      allocation check_0c68bfe09d54_3 x = .yes ∧ x.performed check_0c68bfe09d54_3.office check_0c68bfe09d54_3.matter = .no :=
  missing_iff _ _
example : tests check_0c68bfe09d54_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第三条（节选）　市、区（市）卫生健康行政部门负责对辖区内献血工作的监督管理。
直接负责事项
-/
def check_64e46ae96f62_3 : Rule := ⟨.direct, "市、区（市）卫生健康行政部门", "对辖区内献血工作的监督管理"⟩
theorem rule_64e46ae96f62_3 (x : Record) :
    assess check_64e46ae96f62_3 x = .missing ↔
      x.inScope check_64e46ae96f62_3.office check_64e46ae96f62_3.matter = .yes ∧
      allocation check_64e46ae96f62_3 x = .yes ∧ x.performed check_64e46ae96f62_3.office check_64e46ae96f62_3.matter = .no :=
  missing_iff _ _
example : tests check_64e46ae96f62_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第十八条（节选）　市、区（市）卫生健康行政部门负责辖区内医疗机构临床用血的监督管理。
直接负责事项
-/
def check_64e46ae96f62_18 : Rule := ⟨.direct, "市、区（市）卫生健康行政部门", "辖区内医疗机构临床用血的监督管理"⟩
theorem rule_64e46ae96f62_18 (x : Record) :
    assess check_64e46ae96f62_18 x = .missing ↔
      x.inScope check_64e46ae96f62_18.office check_64e46ae96f62_18.matter = .yes ∧
      allocation check_64e46ae96f62_18 x = .yes ∧ x.performed check_64e46ae96f62_18.office check_64e46ae96f62_18.matter = .no :=
  missing_iff _ _
example : tests check_64e46ae96f62_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第四条（节选）　市、区（市）人民政府老龄工作机构负责本规定的组织实施,并对有关部门的老年人权益保障工作进行督促、检查。
直接负责事项
-/
def check_18ac2ae92b39_4 : Rule := ⟨.direct, "市、区（市）人民政府老龄工作机构", "本规定的组织实施,并对有关部门的老年人权益保障工作进行督促、检查"⟩
theorem rule_18ac2ae92b39_4 (x : Record) :
    assess check_18ac2ae92b39_4 x = .missing ↔
      x.inScope check_18ac2ae92b39_4.office check_18ac2ae92b39_4.matter = .yes ∧
      allocation check_18ac2ae92b39_4 x = .yes ∧ x.performed check_18ac2ae92b39_4.office check_18ac2ae92b39_4.matter = .no :=
  missing_iff _ _
example : tests check_18ac2ae92b39_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第四条（节选）　发展改革、工业和信息化、公安、市场监管、行政审批、税务、综合执法等部门按照各自职责，做好出租汽车管理相关工作。
职责分工事项
-/
def check_ad6801cd932a_4 : Rule := ⟨.allocated, "发展改革、工业和信息化、公安、市场监管、行政审批、税务、综合执法等部门", "做好出租汽车管理相关工作"⟩
theorem rule_ad6801cd932a_4 (x : Record) :
    assess check_ad6801cd932a_4 x = .missing ↔
      x.inScope check_ad6801cd932a_4.office check_ad6801cd932a_4.matter = .yes ∧
      allocation check_ad6801cd932a_4 x = .yes ∧ x.performed check_ad6801cd932a_4.office check_ad6801cd932a_4.matter = .no :=
  missing_iff _ _
example : tests check_ad6801cd932a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第四条（节选）　市、区（市）市容和环境卫生主管部门负责本行政区域内市容和环境卫生管理工作。
直接负责事项
-/
def check_eabe4aa2086b_4 : Rule := ⟨.direct, "市、区（市）市容和环境卫生主管部门", "本行政区域内市容和环境卫生管理工作"⟩
theorem rule_eabe4aa2086b_4 (x : Record) :
    assess check_eabe4aa2086b_4 x = .missing ↔
      x.inScope check_eabe4aa2086b_4.office check_eabe4aa2086b_4.matter = .yes ∧
      allocation check_eabe4aa2086b_4 x = .yes ∧ x.performed check_eabe4aa2086b_4.office check_eabe4aa2086b_4.matter = .no :=
  missing_iff _ _
example : tests check_eabe4aa2086b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第四条（节选）　市住房城乡建设主管部门负责全市建筑废弃物资源化利用的管理工作。
直接负责事项
-/
def check_47a0a6bebe7d_4 : Rule := ⟨.direct, "市住房城乡建设主管部门", "全市建筑废弃物资源化利用的管理工作"⟩
theorem rule_47a0a6bebe7d_4 (x : Record) :
    assess check_47a0a6bebe7d_4 x = .missing ↔
      x.inScope check_47a0a6bebe7d_4.office check_47a0a6bebe7d_4.matter = .yes ∧
      allocation check_47a0a6bebe7d_4 x = .yes ∧ x.performed check_47a0a6bebe7d_4.office check_47a0a6bebe7d_4.matter = .no :=
  missing_iff _ _
example : tests check_47a0a6bebe7d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第三条（节选）　区（市）房屋行政主管部门负责本辖区内的房屋使用安全监督管理工作。
直接负责事项
-/
def check_967f3f687f43_3 : Rule := ⟨.direct, "区（市）房屋行政主管部门", "本辖区内的房屋使用安全监督管理工作"⟩
theorem rule_967f3f687f43_3 (x : Record) :
    assess check_967f3f687f43_3 x = .missing ↔
      x.inScope check_967f3f687f43_3.office check_967f3f687f43_3.matter = .yes ∧
      allocation check_967f3f687f43_3 x = .yes ∧ x.performed check_967f3f687f43_3.office check_967f3f687f43_3.matter = .no :=
  missing_iff _ _
example : tests check_967f3f687f43_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第三十一条（节选）　市白蚁防治机构和各县级市房屋行政主管部门负责白蚁防治的组织实施。
直接负责事项
-/
def check_967f3f687f43_31 : Rule := ⟨.direct, "市白蚁防治机构和各县级市房屋行政主管部门", "白蚁防治的组织实施"⟩
theorem rule_967f3f687f43_31 (x : Record) :
    assess check_967f3f687f43_31 x = .missing ↔
      x.inScope check_967f3f687f43_31.office check_967f3f687f43_31.matter = .yes ∧
      allocation check_967f3f687f43_31 x = .yes ∧ x.performed check_967f3f687f43_31.office check_967f3f687f43_31.matter = .no :=
  missing_iff _ _
example : tests check_967f3f687f43_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第五十六条（节选）　文化和旅游、商务、外事、金融、公安等部门应当按照各自职责，提升入境通关、涉外预定、金融服务等方面的旅游便利化、国际化水平。
职责分工事项
-/
def check_bf7935d78eee_56 : Rule := ⟨.allocated, "文化和旅游、商务、外事、金融、公安等部门", "提升入境通关、涉外预定、金融服务等方面的旅游便利化、国际化水平"⟩
theorem rule_bf7935d78eee_56 (x : Record) :
    assess check_bf7935d78eee_56 x = .missing ↔
      x.inScope check_bf7935d78eee_56.office check_bf7935d78eee_56.matter = .yes ∧
      allocation check_bf7935d78eee_56 x = .yes ∧ x.performed check_bf7935d78eee_56.office check_bf7935d78eee_56.matter = .no :=
  missing_iff _ _
example : tests check_bf7935d78eee_56 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第四条（节选）　市和沿海区（市）海洋主管部门负责所管辖海域内无居民海岛的管理工作。
直接负责事项
-/
def check_73d64131dfb5_4 : Rule := ⟨.direct, "市和沿海区（市）海洋主管部门", "所管辖海域内无居民海岛的管理工作"⟩
theorem rule_73d64131dfb5_4 (x : Record) :
    assess check_73d64131dfb5_4 x = .missing ↔
      x.inScope check_73d64131dfb5_4.office check_73d64131dfb5_4.matter = .yes ∧
      allocation check_73d64131dfb5_4 x = .yes ∧ x.performed check_73d64131dfb5_4.office check_73d64131dfb5_4.matter = .no :=
  missing_iff _ _
example : tests check_73d64131dfb5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第三条（节选）　各县级市和崂山区、黄岛区、城阳区交通运输行政主管部门负责本辖区内的机动车驾驶员培训管理工作。
直接负责事项
-/
def check_9b9ed1827e16_3 : Rule := ⟨.direct, "各县级市和崂山区、黄岛区、城阳区交通运输行政主管部门", "本辖区内的机动车驾驶员培训管理工作"⟩
theorem rule_9b9ed1827e16_3 (x : Record) :
    assess check_9b9ed1827e16_3 x = .missing ↔
      x.inScope check_9b9ed1827e16_3.office check_9b9ed1827e16_3.matter = .yes ∧
      allocation check_9b9ed1827e16_3 x = .yes ∧ x.performed check_9b9ed1827e16_3.office check_9b9ed1827e16_3.matter = .no :=
  missing_iff _ _
example : tests check_9b9ed1827e16_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四条（节选）　市、区（市）人民政府残疾人工作委员会负责组织、协调、指导、督促有关部门做好残疾人工作。
直接负责事项
-/
def check_99d386e0fb91_4 : Rule := ⟨.direct, "市、区（市）人民政府残疾人工作委员会", "组织、协调、指导、督促有关部门做好残疾人工作"⟩
theorem rule_99d386e0fb91_4 (x : Record) :
    assess check_99d386e0fb91_4 x = .missing ↔
      x.inScope check_99d386e0fb91_4.office check_99d386e0fb91_4.matter = .yes ∧
      allocation check_99d386e0fb91_4 x = .yes ∧ x.performed check_99d386e0fb91_4.office check_99d386e0fb91_4.matter = .no :=
  missing_iff _ _
example : tests check_99d386e0fb91_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第四条（节选）　崂山区、城阳区、黄岛区、即墨区和各县级市建设主管部门负责本辖区的民用建筑节能监督管理工作。
直接负责事项
-/
def check_f571ba7bf12b_4 : Rule := ⟨.direct, "崂山区、城阳区、黄岛区、即墨区和各县级市建设主管部门", "本辖区的民用建筑节能监督管理工作"⟩
theorem rule_f571ba7bf12b_4 (x : Record) :
    assess check_f571ba7bf12b_4 x = .missing ↔
      x.inScope check_f571ba7bf12b_4.office check_f571ba7bf12b_4.matter = .yes ∧
      allocation check_f571ba7bf12b_4 x = .yes ∧ x.performed check_f571ba7bf12b_4.office check_f571ba7bf12b_4.matter = .no :=
  missing_iff _ _
example : tests check_f571ba7bf12b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第六条（节选）　其设置的区浮山森林公园管理机构负责辖区内浮山森林公园保护管理的具体工作。
直接负责事项
-/
def check_a10912f5ae98_6 : Rule := ⟨.direct, "其设置的区浮山森林公园管理机构", "辖区内浮山森林公园保护管理的具体工作"⟩
theorem rule_a10912f5ae98_6 (x : Record) :
    assess check_a10912f5ae98_6 x = .missing ↔
      x.inScope check_a10912f5ae98_6.office check_a10912f5ae98_6.matter = .yes ∧
      allocation check_a10912f5ae98_6 x = .yes ∧ x.performed check_a10912f5ae98_6.office check_a10912f5ae98_6.matter = .no :=
  missing_iff _ _
example : tests check_a10912f5ae98_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第六条（节选）　自然资源和规划主管部门负责海岸带资源调查和确权登记管理、海岸带规划管理以及海岸带陆域范围内国土资源保护与利用管理。
直接负责事项
-/
def check_c4af96de9cfd_6 : Rule := ⟨.direct, "自然资源和规划主管部门", "海岸带资源调查和确权登记管理、海岸带规划管理以及海岸带陆域范围内国土资源保护与利用管理"⟩
theorem rule_c4af96de9cfd_6 (x : Record) :
    assess check_c4af96de9cfd_6 x = .missing ↔
      x.inScope check_c4af96de9cfd_6.office check_c4af96de9cfd_6.matter = .yes ∧
      allocation check_c4af96de9cfd_6 x = .yes ∧ x.performed check_c4af96de9cfd_6.office check_c4af96de9cfd_6.matter = .no :=
  missing_iff _ _
example : tests check_c4af96de9cfd_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第三条（节选）　各区（市）渔业行政主管部门负责本行政区域的海洋渔业管理工作。
直接负责事项
-/
def check_0072a0012f50_3 : Rule := ⟨.direct, "各区（市）渔业行政主管部门", "本行政区域的海洋渔业管理工作"⟩
theorem rule_0072a0012f50_3 (x : Record) :
    assess check_0072a0012f50_3 x = .missing ↔
      x.inScope check_0072a0012f50_3.office check_0072a0012f50_3.matter = .yes ∧
      allocation check_0072a0012f50_3 x = .yes ∧ x.performed check_0072a0012f50_3.office check_0072a0012f50_3.matter = .no :=
  missing_iff _ _
example : tests check_0072a0012f50_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第五条（节选）　渔业行政主管部门负责海洋牧场的综合管理工作。
直接负责事项
-/
def check_639bd327ba7c_5 : Rule := ⟨.direct, "渔业行政主管部门", "海洋牧场的综合管理工作"⟩
theorem rule_639bd327ba7c_5 (x : Record) :
    assess check_639bd327ba7c_5 x = .missing ↔
      x.inScope check_639bd327ba7c_5.office check_639bd327ba7c_5.matter = .yes ∧
      allocation check_639bd327ba7c_5 x = .yes ∧ x.performed check_639bd327ba7c_5.office check_639bd327ba7c_5.matter = .no :=
  missing_iff _ _
example : tests check_639bd327ba7c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第五条（节选）　发展改革、科技、工业和信息化、自然资源和规划、生态环境、交通运输、文化和旅游、大数据等部门按照各自职责，做好海洋经济促进相关工作。
职责分工事项
-/
def check_911482436ee2_5 : Rule := ⟨.allocated, "发展改革、科技、工业和信息化、自然资源和规划、生态环境、交通运输、文化和旅游、大数据等部门", "做好海洋经济促进相关工作"⟩
theorem rule_911482436ee2_5 (x : Record) :
    assess check_911482436ee2_5 x = .missing ↔
      x.inScope check_911482436ee2_5.office check_911482436ee2_5.matter = .yes ∧
      allocation check_911482436ee2_5 x = .yes ∧ x.performed check_911482436ee2_5.office check_911482436ee2_5.matter = .no :=
  missing_iff _ _
example : tests check_911482436ee2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第四条（节选）　市城市管理部门负责本行政区域内的燃气行业管理以及燃气设施维护维修管理工作。
直接负责事项
-/
def check_802428894222_4 : Rule := ⟨.direct, "市城市管理部门", "本行政区域内的燃气行业管理以及燃气设施维护维修管理工作"⟩
theorem rule_802428894222_4 (x : Record) :
    assess check_802428894222_4 x = .missing ↔
      x.inScope check_802428894222_4.office check_802428894222_4.matter = .yes ∧
      allocation check_802428894222_4 x = .yes ∧ x.performed check_802428894222_4.office check_802428894222_4.matter = .no :=
  missing_iff _ _
example : tests check_802428894222_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第五条（节选）　市、区（市）物业主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_8eaa158c8689_5 : Rule := ⟨.direct, "市、区（市）物业主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_8eaa158c8689_5 (x : Record) :
    assess check_8eaa158c8689_5 x = .missing ↔
      x.inScope check_8eaa158c8689_5.office check_8eaa158c8689_5.matter = .yes ∧
      allocation check_8eaa158c8689_5 x = .yes ∧ x.performed check_8eaa158c8689_5.office check_8eaa158c8689_5.matter = .no :=
  missing_iff _ _
example : tests check_8eaa158c8689_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第四条（节选）　市、区（市）畜牧兽医主管部门负责本行政区域内畜禽屠宰行业的监督管理。
直接负责事项
-/
def check_9e90c60df0fb_4 : Rule := ⟨.direct, "市、区（市）畜牧兽医主管部门", "本行政区域内畜禽屠宰行业的监督管理"⟩
theorem rule_9e90c60df0fb_4 (x : Record) :
    assess check_9e90c60df0fb_4 x = .missing ↔
      x.inScope check_9e90c60df0fb_4.office check_9e90c60df0fb_4.matter = .yes ∧
      allocation check_9e90c60df0fb_4 x = .yes ∧ x.performed check_9e90c60df0fb_4.office check_9e90c60df0fb_4.matter = .no :=
  missing_iff _ _
example : tests check_9e90c60df0fb_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1045dd8b07b3
原文节选
第七条（节选）　公安机关负责烟花爆竹的公共安全管理。
直接负责事项
-/
def check_927fb20ea6c5_7 : Rule := ⟨.direct, "公安机关", "烟花爆竹的公共安全管理"⟩
theorem rule_927fb20ea6c5_7 (x : Record) :
    assess check_927fb20ea6c5_7 x = .missing ↔
      x.inScope check_927fb20ea6c5_7.office check_927fb20ea6c5_7.matter = .yes ∧
      allocation check_927fb20ea6c5_7 x = .yes ∧ x.performed check_927fb20ea6c5_7.office check_927fb20ea6c5_7.matter = .no :=
  missing_iff _ _
example : tests check_927fb20ea6c5_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第五条（节选）　市、区（市）科学技术行政部门负责本行政区域内科技创新工作的统筹协调、服务保障和监督管理。
直接负责事项
-/
def check_ab0717cf7995_5 : Rule := ⟨.direct, "市、区（市）科学技术行政部门", "本行政区域内科技创新工作的统筹协调、服务保障和监督管理"⟩
theorem rule_ab0717cf7995_5 (x : Record) :
    assess check_ab0717cf7995_5 x = .missing ↔
      x.inScope check_ab0717cf7995_5.office check_ab0717cf7995_5.matter = .yes ∧
      allocation check_ab0717cf7995_5 x = .yes ∧ x.performed check_ab0717cf7995_5.office check_ab0717cf7995_5.matter = .no :=
  missing_iff _ _
example : tests check_ab0717cf7995_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第五条（节选）　区(市)人民政府负责本辖区内突发事件应对工作。
直接负责事项
-/
def check_4cd48f082797_5 : Rule := ⟨.direct, "区(市)人民政府", "本辖区内突发事件应对工作"⟩
theorem rule_4cd48f082797_5 (x : Record) :
    assess check_4cd48f082797_5 x = .missing ↔
      x.inScope check_4cd48f082797_5.office check_4cd48f082797_5.matter = .yes ∧
      allocation check_4cd48f082797_5 x = .yes ∧ x.performed check_4cd48f082797_5.office check_4cd48f082797_5.matter = .no :=
  missing_iff _ _
example : tests check_4cd48f082797_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第九条（节选）　市人民政府负责胶州湾保护工作。
直接负责事项
-/
def check_d42550b1628a_9 : Rule := ⟨.direct, "市人民政府", "胶州湾保护工作"⟩
theorem rule_d42550b1628a_9 (x : Record) :
    assess check_d42550b1628a_9 x = .missing ↔
      x.inScope check_d42550b1628a_9.office check_d42550b1628a_9.matter = .yes ∧
      allocation check_d42550b1628a_9 x = .yes ∧ x.performed check_d42550b1628a_9.office check_d42550b1628a_9.matter = .no :=
  missing_iff _ _
example : tests check_d42550b1628a_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第十一条（节选）　生态环境主管部门负责监督、指导胶州湾海洋生态环境保护工作。
直接负责事项
-/
def check_d42550b1628a_11 : Rule := ⟨.direct, "生态环境主管部门", "监督、指导胶州湾海洋生态环境保护工作"⟩
theorem rule_d42550b1628a_11 (x : Record) :
    assess check_d42550b1628a_11 x = .missing ↔
      x.inScope check_d42550b1628a_11.office check_d42550b1628a_11.matter = .yes ∧
      allocation check_d42550b1628a_11 x = .yes ∧ x.performed check_d42550b1628a_11.office check_d42550b1628a_11.matter = .no :=
  missing_iff _ _
example : tests check_d42550b1628a_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第五条（节选）　市城乡建设行政主管部门负责轨道交通建设的监督管理。
直接负责事项
-/
def check_b80a31a8a63a_5 : Rule := ⟨.direct, "市城乡建设行政主管部门", "轨道交通建设的监督管理"⟩
theorem rule_b80a31a8a63a_5 (x : Record) :
    assess check_b80a31a8a63a_5 x = .missing ↔
      x.inScope check_b80a31a8a63a_5.office check_b80a31a8a63a_5.matter = .yes ∧
      allocation check_b80a31a8a63a_5 x = .yes ∧ x.performed check_b80a31a8a63a_5.office check_b80a31a8a63a_5.matter = .no :=
  missing_iff _ _
example : tests check_b80a31a8a63a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第五条（节选）　区（市）人民政府、镇人民政府负责组织开展本辖区内违法建设治理工作。
直接负责事项
-/
def check_c24146af72c0_5 : Rule := ⟨.direct, "区（市）人民政府、镇人民政府", "组织开展本辖区内违法建设治理工作"⟩
theorem rule_c24146af72c0_5 (x : Record) :
    assess check_c24146af72c0_5 x = .missing ↔
      x.inScope check_c24146af72c0_5.office check_c24146af72c0_5.matter = .yes ∧
      allocation check_c24146af72c0_5 x = .yes ∧ x.performed check_c24146af72c0_5.office check_c24146af72c0_5.matter = .no :=
  missing_iff _ _
example : tests check_c24146af72c0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第六条（节选）　住房城乡建设、农业农村、公安、生态环境、交通运输、水务、海洋、园林和林业、文化和旅游、市场监管、人防、消防救援等部门按照各自职责，协同做好违法建设治理相关工作。
职责分工事项
-/
def check_c24146af72c0_6 : Rule := ⟨.allocated, "住房城乡建设、农业农村、公安、生态环境、交通运输、水务、海洋、园林和林业、文化和旅游、市场监管、人防、消防救援等部门", "协同做好违法建设治理相关工作"⟩
theorem rule_c24146af72c0_6 (x : Record) :
    assess check_c24146af72c0_6 x = .missing ↔
      x.inScope check_c24146af72c0_6.office check_c24146af72c0_6.matter = .yes ∧
      allocation check_c24146af72c0_6 x = .yes ∧ x.performed check_c24146af72c0_6.office check_c24146af72c0_6.matter = .no :=
  missing_iff _ _
example : tests check_c24146af72c0_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第四条（节选）　市、区（市）人民政府有关行政管理部门应当按照各自职责，做好促进金融发展的相关工作。
职责分工事项
-/
def check_c7aa265ed432_4 : Rule := ⟨.allocated, "市、区（市）人民政府有关行政管理部门", "做好促进金融发展的相关工作"⟩
theorem rule_c7aa265ed432_4 (x : Record) :
    assess check_c7aa265ed432_4 x = .missing ↔
      x.inScope check_c7aa265ed432_4.office check_c7aa265ed432_4.matter = .yes ∧
      allocation check_c7aa265ed432_4 x = .yes ∧ x.performed check_c7aa265ed432_4.office check_c7aa265ed432_4.matter = .no :=
  missing_iff _ _
example : tests check_c7aa265ed432_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第五条（节选）　各预算部门负责本部门及其所属单位的预算绩效管理工作。
直接负责事项
-/
def check_a4cb8e30f921_5 : Rule := ⟨.direct, "各预算部门", "本部门及其所属单位的预算绩效管理工作"⟩
theorem rule_a4cb8e30f921_5 (x : Record) :
    assess check_a4cb8e30f921_5 x = .missing ↔
      x.inScope check_a4cb8e30f921_5.office check_a4cb8e30f921_5.matter = .yes ∧
      allocation check_a4cb8e30f921_5 x = .yes ∧ x.performed check_a4cb8e30f921_5.office check_a4cb8e30f921_5.matter = .no :=
  missing_iff _ _
example : tests check_a4cb8e30f921_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第六条（节选）　园林和林业部门负责饮用水水源保护地区森林、草原（地）和湿地资源的监督管理和生态保护修复等工作。
直接负责事项
-/
def check_018cd44129b4_6 : Rule := ⟨.direct, "园林和林业部门", "饮用水水源保护地区森林、草原（地）和湿地资源的监督管理和生态保护修复等工作"⟩
theorem rule_018cd44129b4_6 (x : Record) :
    assess check_018cd44129b4_6 x = .missing ↔
      x.inScope check_018cd44129b4_6.office check_018cd44129b4_6.matter = .yes ∧
      allocation check_018cd44129b4_6 x = .yes ∧ x.performed check_018cd44129b4_6.office check_018cd44129b4_6.matter = .no :=
  missing_iff _ _
example : tests check_018cd44129b4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
