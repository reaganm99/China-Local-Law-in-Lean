import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第六条（节选）　各县（区）公安机关负责本行政区域内停车场管理的相关工作；
直接负责事项
-/
def check_3a606ca755fe_6 : Rule := ⟨.direct, "各县（区）公安机关", "本行政区域内停车场管理的相关工作"⟩
theorem rule_3a606ca755fe_6 (x : Record) :
    assess check_3a606ca755fe_6 x = .missing ↔
      x.inScope check_3a606ca755fe_6.office check_3a606ca755fe_6.matter = .yes ∧
      allocation check_3a606ca755fe_6 x = .yes ∧ x.performed check_3a606ca755fe_6.office check_3a606ca755fe_6.matter = .no :=
  missing_iff _ _
example : tests check_3a606ca755fe_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第五条（节选）　农业农村主管部门负责对农业投入品科学使用实施监督管理以及畜禽粪污、废旧农膜、农作物秸秆等农业废弃物资源化利用的指导和服务；
直接负责事项
-/
def check_81b68c1c9d14_5 : Rule := ⟨.direct, "农业农村主管部门", "对农业投入品科学使用实施监督管理以及畜禽粪污、废旧农膜、农作物秸秆等农业废弃物资源化利用的指导和服务"⟩
theorem rule_81b68c1c9d14_5 (x : Record) :
    assess check_81b68c1c9d14_5 x = .missing ↔
      x.inScope check_81b68c1c9d14_5.office check_81b68c1c9d14_5.matter = .yes ∧
      allocation check_81b68c1c9d14_5 x = .yes ∧ x.performed check_81b68c1c9d14_5.office check_81b68c1c9d14_5.matter = .no :=
  missing_iff _ _
example : tests check_81b68c1c9d14_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第十一条（节选）　常务委员会法制工作机构负责编制立法规划和拟订年度立法计划。
直接负责事项
-/
def check_cc8a510eee99_11 : Rule := ⟨.direct, "常务委员会法制工作机构", "编制立法规划和拟订年度立法计划"⟩
theorem rule_cc8a510eee99_11 (x : Record) :
    assess check_cc8a510eee99_11 x = .missing ↔
      x.inScope check_cc8a510eee99_11.office check_cc8a510eee99_11.matter = .yes ∧
      allocation check_cc8a510eee99_11 x = .yes ∧ x.performed check_cc8a510eee99_11.office check_cc8a510eee99_11.matter = .no :=
  missing_iff _ _
example : tests check_cc8a510eee99_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
原文节选
第六条（节选）　市旅游主管部门负责协调落实促进全市国际一流旅游城市建设工作。
直接负责事项
-/
def check_c2c9a1e27bee_6 : Rule := ⟨.direct, "市旅游主管部门", "协调落实促进全市国际一流旅游城市建设工作"⟩
theorem rule_c2c9a1e27bee_6 (x : Record) :
    assess check_c2c9a1e27bee_6 x = .missing ↔
      x.inScope check_c2c9a1e27bee_6.office check_c2c9a1e27bee_6.matter = .yes ∧
      allocation check_c2c9a1e27bee_6 x = .yes ∧ x.performed check_c2c9a1e27bee_6.office check_c2c9a1e27bee_6.matter = .no :=
  missing_iff _ _
example : tests check_c2c9a1e27bee_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第四条（节选）　市、县级人民政府城镇排水与污水处理主管部门负责城镇排水与污水处理监督管理工作。
直接负责事项
-/
def check_fad214dbd945_4 : Rule := ⟨.direct, "市、县级人民政府城镇排水与污水处理主管部门", "城镇排水与污水处理监督管理工作"⟩
theorem rule_fad214dbd945_4 (x : Record) :
    assess check_fad214dbd945_4 x = .missing ↔
      x.inScope check_fad214dbd945_4.office check_fad214dbd945_4.matter = .yes ∧
      allocation check_fad214dbd945_4 x = .yes ∧ x.performed check_fad214dbd945_4.office check_fad214dbd945_4.matter = .no :=
  missing_iff _ _
example : tests check_fad214dbd945_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第五条（节选）　山海关区人民政府负责山海关古城保护的具体工作。
直接负责事项
-/
def check_0dc296fb761a_5 : Rule := ⟨.direct, "山海关区人民政府", "山海关古城保护的具体工作"⟩
theorem rule_0dc296fb761a_5 (x : Record) :
    assess check_0dc296fb761a_5 x = .missing ↔
      x.inScope check_0dc296fb761a_5.office check_0dc296fb761a_5.matter = .yes ∧
      allocation check_0dc296fb761a_5 x = .yes ∧ x.performed check_0dc296fb761a_5.office check_0dc296fb761a_5.matter = .no :=
  missing_iff _ _
example : tests check_0dc296fb761a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第四条（节选）　其他有关行政主管部门应当按照各自职责做好市容管理相关工作。
职责分工事项
-/
def check_8187ee855d7d_4 : Rule := ⟨.allocated, "其他有关行政主管部门", "做好市容管理相关工作"⟩
theorem rule_8187ee855d7d_4 (x : Record) :
    assess check_8187ee855d7d_4 x = .missing ↔
      x.inScope check_8187ee855d7d_4.office check_8187ee855d7d_4.matter = .yes ∧
      allocation check_8187ee855d7d_4 x = .yes ∧ x.performed check_8187ee855d7d_4.office check_8187ee855d7d_4.matter = .no :=
  missing_iff _ _
example : tests check_8187ee855d7d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第十三条（节选）　城市管理综合执法部门负责户外广告的设置管理。
直接负责事项
-/
def check_8187ee855d7d_13 : Rule := ⟨.direct, "城市管理综合执法部门", "户外广告的设置管理"⟩
theorem rule_8187ee855d7d_13 (x : Record) :
    assess check_8187ee855d7d_13 x = .missing ↔
      x.inScope check_8187ee855d7d_13.office check_8187ee855d7d_13.matter = .yes ∧
      allocation check_8187ee855d7d_13 x = .yes ∧ x.performed check_8187ee855d7d_13.office check_8187ee855d7d_13.matter = .no :=
  missing_iff _ _
example : tests check_8187ee855d7d_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第五条（节选）　市、县（区）人民政府有关部门应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_c340d8a07de7_5 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "做好文明行为促进工作"⟩
theorem rule_c340d8a07de7_5 (x : Record) :
    assess check_c340d8a07de7_5 x = .missing ↔
      x.inScope check_c340d8a07de7_5.office check_c340d8a07de7_5.matter = .yes ∧
      allocation check_c340d8a07de7_5 x = .yes ∧ x.performed check_c340d8a07de7_5.office check_c340d8a07de7_5.matter = .no :=
  missing_iff _ _
example : tests check_c340d8a07de7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第六条（节选）　市、县（区）林业行政主管部门负责本行政区域内的沿海防护林的规划、建设、管理和保护工作。
直接负责事项
-/
def check_ca4279ab4aa8_6 : Rule := ⟨.direct, "市、县（区）林业行政主管部门", "本行政区域内的沿海防护林的规划、建设、管理和保护工作"⟩
theorem rule_ca4279ab4aa8_6 (x : Record) :
    assess check_ca4279ab4aa8_6 x = .missing ↔
      x.inScope check_ca4279ab4aa8_6.office check_ca4279ab4aa8_6.matter = .yes ∧
      allocation check_ca4279ab4aa8_6 x = .yes ∧ x.performed check_ca4279ab4aa8_6.office check_ca4279ab4aa8_6.matter = .no :=
  missing_iff _ _
example : tests check_ca4279ab4aa8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第五条（节选）　住建、资源规划、行政审批、发改、财政、水务、林业、海洋渔业、交通运输、生态环境、气象等主管部门应当按照各自职责，做好海绵城市建设管理相关工作。
职责分工事项
-/
def check_0b9e448314bf_5 : Rule := ⟨.allocated, "住建、资源规划、行政审批、发改、财政、水务、林业、海洋渔业、交通运输、生态环境、气象等主管部门", "做好海绵城市建设管理相关工作"⟩
theorem rule_0b9e448314bf_5 (x : Record) :
    assess check_0b9e448314bf_5 x = .missing ↔
      x.inScope check_0b9e448314bf_5.office check_0b9e448314bf_5.matter = .yes ∧
      allocation check_0b9e448314bf_5 x = .yes ∧ x.performed check_0b9e448314bf_5.office check_0b9e448314bf_5.matter = .no :=
  missing_iff _ _
example : tests check_0b9e448314bf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第二十二条（节选）　市、县（区）卫生健康行政主管部门负责生活饮用水的二次供水卫生监督监测管理工作。
直接负责事项
-/
def check_56ab34e53f30_22 : Rule := ⟨.direct, "市、县（区）卫生健康行政主管部门", "生活饮用水的二次供水卫生监督监测管理工作"⟩
theorem rule_56ab34e53f30_22 (x : Record) :
    assess check_56ab34e53f30_22 x = .missing ↔
      x.inScope check_56ab34e53f30_22.office check_56ab34e53f30_22.matter = .yes ∧
      allocation check_56ab34e53f30_22 x = .yes ∧ x.performed check_56ab34e53f30_22.office check_56ab34e53f30_22.matter = .no :=
  missing_iff _ _
example : tests check_56ab34e53f30_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第五条（节选）　市住建主管部门负责全市物业管理活动的监督管理工作。
直接负责事项
-/
def check_a896823fe225_5 : Rule := ⟨.direct, "市住建主管部门", "全市物业管理活动的监督管理工作"⟩
theorem rule_a896823fe225_5 (x : Record) :
    assess check_a896823fe225_5 x = .missing ↔
      x.inScope check_a896823fe225_5.office check_a896823fe225_5.matter = .yes ∧
      allocation check_a896823fe225_5 x = .yes ∧ x.performed check_a896823fe225_5.office check_a896823fe225_5.matter = .no :=
  missing_iff _ _
example : tests check_a896823fe225_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第七条（节选）　教育、民政、卫生健康、住房和城乡建设等行业主管部门负责学校以及托幼托育机构、养老机构、医疗机构、建筑工地等集中用餐单位食堂的餐厨废弃物相关监督管理工作。
直接负责事项
-/
def check_20ee58507ca0_7 : Rule := ⟨.direct, "教育、民政、卫生健康、住房和城乡建设等行业主管部门", "学校以及托幼托育机构、养老机构、医疗机构、建筑工地等集中用餐单位食堂的餐厨废弃物相关监督管理工作"⟩
theorem rule_20ee58507ca0_7 (x : Record) :
    assess check_20ee58507ca0_7 x = .missing ↔
      x.inScope check_20ee58507ca0_7.office check_20ee58507ca0_7.matter = .yes ∧
      allocation check_20ee58507ca0_7 x = .yes ∧ x.performed check_20ee58507ca0_7.office check_20ee58507ca0_7.matter = .no :=
  missing_iff _ _
example : tests check_20ee58507ca0_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第十九条（节选）　市、县级人民政府市容和环境卫生主管部门负责组织开展餐厨废弃物无害化处理和资源化利用工作。
直接负责事项
-/
def check_20ee58507ca0_19 : Rule := ⟨.direct, "市、县级人民政府市容和环境卫生主管部门", "组织开展餐厨废弃物无害化处理和资源化利用工作"⟩
theorem rule_20ee58507ca0_19 (x : Record) :
    assess check_20ee58507ca0_19 x = .missing ↔
      x.inScope check_20ee58507ca0_19.office check_20ee58507ca0_19.matter = .yes ∧
      allocation check_20ee58507ca0_19 x = .yes ∧ x.performed check_20ee58507ca0_19.office check_20ee58507ca0_19.matter = .no :=
  missing_iff _ _
example : tests check_20ee58507ca0_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第八条（节选）　卫生健康、发展改革、财政、资源规划、住房城乡建设、工业和信息化、城管执法、农业农村、林业、行政审批、应急管理、公安等主管部门在各自职责范围内加强饮用水水源地保护的监督管理。
职责分工事项
-/
def check_52659eff2075_8 : Rule := ⟨.allocated, "卫生健康、发展改革、财政、资源规划、住房城乡建设、工业和信息化、城管执法、农业农村、林业、行政审批、应急管理、公安等主管部门", "加强饮用水水源地保护的监督管理"⟩
theorem rule_52659eff2075_8 (x : Record) :
    assess check_52659eff2075_8 x = .missing ↔
      x.inScope check_52659eff2075_8.office check_52659eff2075_8.matter = .yes ∧
      allocation check_52659eff2075_8 x = .yes ∧ x.performed check_52659eff2075_8.office check_52659eff2075_8.matter = .no :=
  missing_iff _ _
example : tests check_52659eff2075_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
