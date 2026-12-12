import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第十一条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划草案和年度立法计划草案。
直接负责事项
-/
def check_2b25cd94db11_11 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作机构", "编制立法规划草案和年度立法计划草案"⟩
theorem rule_2b25cd94db11_11 (x : Record) :
    assess check_2b25cd94db11_11 x = .missing ↔
      x.inScope check_2b25cd94db11_11.office check_2b25cd94db11_11.matter = .yes ∧
      allocation check_2b25cd94db11_11 x = .yes ∧ x.performed check_2b25cd94db11_11.office check_2b25cd94db11_11.matter = .no :=
  missing_iff _ _
example : tests check_2b25cd94db11_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第四条（节选）　市、县（市、区）人民政府民政主管部门负责养老机构的指导、监督、管理和服务。
直接负责事项
-/
def check_5c7da169b3a0_4 : Rule := ⟨.direct, "市、县（市、区）人民政府民政主管部门", "养老机构的指导、监督、管理和服务"⟩
theorem rule_5c7da169b3a0_4 (x : Record) :
    assess check_5c7da169b3a0_4 x = .missing ↔
      x.inScope check_5c7da169b3a0_4.office check_5c7da169b3a0_4.matter = .yes ∧
      allocation check_5c7da169b3a0_4 x = .yes ∧ x.performed check_5c7da169b3a0_4.office check_5c7da169b3a0_4.matter = .no :=
  missing_iff _ _
example : tests check_5c7da169b3a0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第六条（节选）　公安机关交通管理部门负责道路停车泊位施划管理以及机动车停放秩序管理工作。
直接负责事项
-/
def check_fe72df39421f_6 : Rule := ⟨.direct, "公安机关交通管理部门", "道路停车泊位施划管理以及机动车停放秩序管理工作"⟩
theorem rule_fe72df39421f_6 (x : Record) :
    assess check_fe72df39421f_6 x = .missing ↔
      x.inScope check_fe72df39421f_6.office check_fe72df39421f_6.matter = .yes ∧
      allocation check_fe72df39421f_6 x = .yes ∧ x.performed check_fe72df39421f_6.office check_fe72df39421f_6.matter = .no :=
  missing_iff _ _
example : tests check_fe72df39421f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遂宁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d73be0e9a
原文节选
第七条（节选）　生态环境部门负责对有害垃圾的收集、运输、利用、处理实施监督管理。
直接负责事项
-/
def check_b6a3b6533ec8_7 : Rule := ⟨.direct, "生态环境部门", "对有害垃圾的收集、运输、利用、处理实施监督管理"⟩
theorem rule_b6a3b6533ec8_7 (x : Record) :
    assess check_b6a3b6533ec8_7 x = .missing ↔
      x.inScope check_b6a3b6533ec8_7.office check_b6a3b6533ec8_7.matter = .yes ∧
      allocation check_b6a3b6533ec8_7 x = .yes ∧ x.performed check_b6a3b6533ec8_7.office check_b6a3b6533ec8_7.matter = .no :=
  missing_iff _ _
example : tests check_b6a3b6533ec8_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第五条（节选）　住房和城乡建设、城乡规划、公安、环境保护、交通运输、食品药品监督、质量技术监督、经济和信息化、工商行政管理、国土资源等部门应当按照各自的职责，做好城市管理相关工作。
职责分工事项
-/
def check_7a4e2b8569ae_5 : Rule := ⟨.allocated, "住房和城乡建设、城乡规划、公安、环境保护、交通运输、食品药品监督、质量技术监督、经济和信息化、工商行政管理、国土资源等部门", "做好城市管理相关工作"⟩
theorem rule_7a4e2b8569ae_5 (x : Record) :
    assess check_7a4e2b8569ae_5 x = .missing ↔
      x.inScope check_7a4e2b8569ae_5.office check_7a4e2b8569ae_5.matter = .yes ∧
      allocation check_7a4e2b8569ae_5 x = .yes ∧ x.performed check_7a4e2b8569ae_5.office check_7a4e2b8569ae_5.matter = .no :=
  missing_iff _ _
example : tests check_7a4e2b8569ae_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第三十三条（节选）　公安机关负责查处在违法建设治理中妨碍执行公务、扰乱社会治安秩序等违法行为。
直接负责事项
-/
def check_7a4e2b8569ae_33 : Rule := ⟨.direct, "公安机关", "查处在违法建设治理中妨碍执行公务、扰乱社会治安秩序等违法行为"⟩
theorem rule_7a4e2b8569ae_33 (x : Record) :
    assess check_7a4e2b8569ae_33 x = .missing ↔
      x.inScope check_7a4e2b8569ae_33.office check_7a4e2b8569ae_33.matter = .yes ∧
      allocation check_7a4e2b8569ae_33 x = .yes ∧ x.performed check_7a4e2b8569ae_33.office check_7a4e2b8569ae_33.matter = .no :=
  missing_iff _ _
example : tests check_7a4e2b8569ae_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第四十五条（节选）　工商行政管理部门负责电动车销售的监督管理；
直接负责事项
-/
def check_7a4e2b8569ae_45 : Rule := ⟨.direct, "工商行政管理部门", "电动车销售的监督管理"⟩
theorem rule_7a4e2b8569ae_45 (x : Record) :
    assess check_7a4e2b8569ae_45 x = .missing ↔
      x.inScope check_7a4e2b8569ae_45.office check_7a4e2b8569ae_45.matter = .yes ∧
      allocation check_7a4e2b8569ae_45 x = .yes ∧ x.performed check_7a4e2b8569ae_45.office check_7a4e2b8569ae_45.matter = .no :=
  missing_iff _ _
example : tests check_7a4e2b8569ae_45 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第七条（节选）　住房城乡建设部门负责海绵城市建设管理的统筹协调、技术指导、监督考核等工作。
直接负责事项
-/
def check_e854c666f069_7 : Rule := ⟨.direct, "住房城乡建设部门", "海绵城市建设管理的统筹协调、技术指导、监督考核等工作"⟩
theorem rule_e854c666f069_7 (x : Record) :
    assess check_e854c666f069_7 x = .missing ↔
      x.inScope check_e854c666f069_7.office check_e854c666f069_7.matter = .yes ∧
      allocation check_e854c666f069_7 x = .yes ∧ x.performed check_e854c666f069_7.office check_e854c666f069_7.matter = .no :=
  missing_iff _ _
example : tests check_e854c666f069_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第十九条（节选）　住房城乡建设、自然资源和规划、市场监管等部门应当按照各自职责，加强对海绵城市建设工程原材料、工艺、施工质量、工程验收等方面的监督管理。
职责分工事项
-/
def check_e854c666f069_19 : Rule := ⟨.allocated, "住房城乡建设、自然资源和规划、市场监管等部门", "加强对海绵城市建设工程原材料、工艺、施工质量、工程验收等方面的监督管理"⟩
theorem rule_e854c666f069_19 (x : Record) :
    assess check_e854c666f069_19 x = .missing ↔
      x.inScope check_e854c666f069_19.office check_e854c666f069_19.matter = .yes ∧
      allocation check_e854c666f069_19 x = .yes ∧ x.performed check_e854c666f069_19.office check_e854c666f069_19.matter = .no :=
  missing_iff _ _
example : tests check_e854c666f069_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第六条（节选）　自然资源和规划主管部门负责对物业服务区域内建设项目的规划设计以及调整变更的审批、监督。
直接负责事项
-/
def check_8fcc0df56b5b_6 : Rule := ⟨.direct, "自然资源和规划主管部门", "对物业服务区域内建设项目的规划设计以及调整变更的审批、监督"⟩
theorem rule_8fcc0df56b5b_6 (x : Record) :
    assess check_8fcc0df56b5b_6 x = .missing ↔
      x.inScope check_8fcc0df56b5b_6.office check_8fcc0df56b5b_6.matter = .yes ∧
      allocation check_8fcc0df56b5b_6 x = .yes ∧ x.performed check_8fcc0df56b5b_6.office check_8fcc0df56b5b_6.matter = .no :=
  missing_iff _ _
example : tests check_8fcc0df56b5b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第二十一条（节选）　市住房城乡建设主管部门负责建立业主委员会及其成员履职评价制度。
直接负责事项
-/
def check_8fcc0df56b5b_21 : Rule := ⟨.direct, "市住房城乡建设主管部门", "建立业主委员会及其成员履职评价制度"⟩
theorem rule_8fcc0df56b5b_21 (x : Record) :
    assess check_8fcc0df56b5b_21 x = .missing ↔
      x.inScope check_8fcc0df56b5b_21.office check_8fcc0df56b5b_21.matter = .yes ∧
      allocation check_8fcc0df56b5b_21 x = .yes ∧ x.performed check_8fcc0df56b5b_21.office check_8fcc0df56b5b_21.matter = .no :=
  missing_iff _ _
example : tests check_8fcc0df56b5b_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第二十五条（节选）　生态环境、水行政、住房城乡建设、卫生健康等主管部门应当按照各自职责，对集中式饮用水水源、供水和末梢水水质进行监测。
职责分工事项
-/
def check_8b097fe53623_25 : Rule := ⟨.allocated, "生态环境、水行政、住房城乡建设、卫生健康等主管部门", "对集中式饮用水水源、供水和末梢水水质进行监测"⟩
theorem rule_8b097fe53623_25 (x : Record) :
    assess check_8b097fe53623_25 x = .missing ↔
      x.inScope check_8b097fe53623_25.office check_8b097fe53623_25.matter = .yes ∧
      allocation check_8b097fe53623_25 x = .yes ∧ x.performed check_8b097fe53623_25.office check_8b097fe53623_25.matter = .no :=
  missing_iff _ _
example : tests check_8b097fe53623_25 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
