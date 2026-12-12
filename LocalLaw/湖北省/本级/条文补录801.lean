import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第五条（节选）　省、市人民政府相关部门应当按照各自职责，推进示范区的建设和发展。
职责分工事项
-/
def check_db4bbb9103b7_5 : Rule := ⟨.allocated, "省、市人民政府相关部门", "推进示范区的建设和发展"⟩
theorem rule_db4bbb9103b7_5 (x : Record) :
    assess check_db4bbb9103b7_5 x = .missing ↔
      x.inScope check_db4bbb9103b7_5.office check_db4bbb9103b7_5.matter = .yes ∧
      allocation check_db4bbb9103b7_5 x = .yes ∧ x.performed check_db4bbb9103b7_5.office check_db4bbb9103b7_5.matter = .no :=
  missing_iff _ _
example : tests check_db4bbb9103b7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第五条（节选）　有关部门按照各自职责，做好专利相关工作。
职责分工事项
-/
def check_5516b293877e_5 : Rule := ⟨.allocated, "有关部门", "做好专利相关工作"⟩
theorem rule_5516b293877e_5 (x : Record) :
    assess check_5516b293877e_5 x = .missing ↔
      x.inScope check_5516b293877e_5.office check_5516b293877e_5.matter = .yes ∧
      allocation check_5516b293877e_5 x = .yes ∧ x.performed check_5516b293877e_5.office check_5516b293877e_5.matter = .no :=
  missing_iff _ _
example : tests check_5516b293877e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第六条（节选）　县级以上人民政府中医药主管部门负责本行政区域的中医药管理工作。
直接负责事项
-/
def check_b4d0975baf0a_6 : Rule := ⟨.direct, "县级以上人民政府中医药主管部门", "本行政区域的中医药管理工作"⟩
theorem rule_b4d0975baf0a_6 (x : Record) :
    assess check_b4d0975baf0a_6 x = .missing ↔
      x.inScope check_b4d0975baf0a_6.office check_b4d0975baf0a_6.matter = .yes ∧
      allocation check_b4d0975baf0a_6 x = .yes ∧ x.performed check_b4d0975baf0a_6.office check_b4d0975baf0a_6.matter = .no :=
  missing_iff _ _
example : tests check_b4d0975baf0a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内乡村振兴的协调指导、推动落实和监督检查等具体工作；
直接负责事项
-/
def check_e980e999d395_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内乡村振兴的协调指导、推动落实和监督检查等具体工作"⟩
theorem rule_e980e999d395_5 (x : Record) :
    assess check_e980e999d395_5 x = .missing ↔
      x.inScope check_e980e999d395_5.office check_e980e999d395_5.matter = .yes ∧
      allocation check_e980e999d395_5 x = .yes ∧ x.performed check_e980e999d395_5.office check_e980e999d395_5.matter = .no :=
  missing_iff _ _
example : tests check_e980e999d395_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省交通建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a77142905
原文节选
第三条（节选）　省交通主管部门负责本省交通建设管理工作；
直接负责事项
-/
def check_23f9fa0dddb8_3 : Rule := ⟨.direct, "省交通主管部门", "本省交通建设管理工作"⟩
theorem rule_23f9fa0dddb8_3 (x : Record) :
    assess check_23f9fa0dddb8_3 x = .missing ↔
      x.inScope check_23f9fa0dddb8_3.office check_23f9fa0dddb8_3.matter = .yes ∧
      allocation check_23f9fa0dddb8_3 x = .yes ∧ x.performed check_23f9fa0dddb8_3.office check_23f9fa0dddb8_3.matter = .no :=
  missing_iff _ _
example : tests check_23f9fa0dddb8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c25aaf
原文节选
第八条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内人体器官捐献的管理和监督工作。
直接负责事项
-/
def check_f66958f37e39_8 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内人体器官捐献的管理和监督工作"⟩
theorem rule_f66958f37e39_8 (x : Record) :
    assess check_f66958f37e39_8 x = .missing ↔
      x.inScope check_f66958f37e39_8.office check_f66958f37e39_8.matter = .yes ∧
      allocation check_f66958f37e39_8 x = .yes ∧ x.performed check_f66958f37e39_8.office check_f66958f37e39_8.matter = .no :=
  missing_iff _ _
example : tests check_f66958f37e39_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第六条（节选）　省人民政府人力资源和社会保障主管部门负责全省人力资源市场的统筹规划和服务管理工作。
直接负责事项
-/
def check_e89c8cff8cf9_6 : Rule := ⟨.direct, "省人民政府人力资源和社会保障主管部门", "全省人力资源市场的统筹规划和服务管理工作"⟩
theorem rule_e89c8cff8cf9_6 (x : Record) :
    assess check_e89c8cff8cf9_6 x = .missing ↔
      x.inScope check_e89c8cff8cf9_6.office check_e89c8cff8cf9_6.matter = .yes ∧
      allocation check_e89c8cff8cf9_6 x = .yes ∧ x.performed check_e89c8cff8cf9_6.office check_e89c8cff8cf9_6.matter = .no :=
  missing_iff _ _
example : tests check_e89c8cff8cf9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第五条（节选）　县级以上人民政府价格主管部门负责本行政区域内的价格工作。
直接负责事项
-/
def check_6de1381e0511_5 : Rule := ⟨.direct, "县级以上人民政府价格主管部门", "本行政区域内的价格工作"⟩
theorem rule_6de1381e0511_5 (x : Record) :
    assess check_6de1381e0511_5 x = .missing ↔
      x.inScope check_6de1381e0511_5.office check_6de1381e0511_5.matter = .yes ∧
      allocation check_6de1381e0511_5 x = .yes ∧ x.performed check_6de1381e0511_5.office check_6de1381e0511_5.matter = .no :=
  missing_iff _ _
example : tests check_6de1381e0511_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第四条（节选）　县级以上人民政府及其有关部门按照各自职责，对企业民主管理进行检查和监督；
职责分工事项
-/
def check_b9e68fa0a43b_4 : Rule := ⟨.allocated, "县级以上人民政府及其有关部门", "对企业民主管理进行检查和监督"⟩
theorem rule_b9e68fa0a43b_4 (x : Record) :
    assess check_b9e68fa0a43b_4 x = .missing ↔
      x.inScope check_b9e68fa0a43b_4.office check_b9e68fa0a43b_4.matter = .yes ∧
      allocation check_b9e68fa0a43b_4 x = .yes ∧ x.performed check_b9e68fa0a43b_4.office check_b9e68fa0a43b_4.matter = .no :=
  missing_iff _ _
example : tests check_b9e68fa0a43b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第四条（节选）　发展改革、财政、生态环境、自然资源、科技、商务、文化和旅游、卫生健康、市场监督管理等部门依照各自职责，做好促进茶产业发展的相关工作。
职责分工事项
-/
def check_77bfe32ea24e_4 : Rule := ⟨.allocated, "发展改革、财政、生态环境、自然资源、科技、商务、文化和旅游、卫生健康、市场监督管理等部门", "做好促进茶产业发展的相关工作"⟩
theorem rule_77bfe32ea24e_4 (x : Record) :
    assess check_77bfe32ea24e_4 x = .missing ↔
      x.inScope check_77bfe32ea24e_4.office check_77bfe32ea24e_4.matter = .yes ∧
      allocation check_77bfe32ea24e_4 x = .yes ∧ x.performed check_77bfe32ea24e_4.office check_77bfe32ea24e_4.matter = .no :=
  missing_iff _ _
example : tests check_77bfe32ea24e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第五条（节选）　有关部门按照各自职责，做好本部门、本行业扶持革命老区工作。
职责分工事项
-/
def check_c07c8100ec8d_5 : Rule := ⟨.allocated, "有关部门", "做好本部门、本行业扶持革命老区工作"⟩
theorem rule_c07c8100ec8d_5 (x : Record) :
    assess check_c07c8100ec8d_5 x = .missing ↔
      x.inScope check_c07c8100ec8d_5.office check_c07c8100ec8d_5.matter = .yes ∧
      allocation check_c07c8100ec8d_5 x = .yes ∧ x.performed check_c07c8100ec8d_5.office check_c07c8100ec8d_5.matter = .no :=
  missing_iff _ _
example : tests check_c07c8100ec8d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第三十一条（节选）　财政、审计、监察等部门应当根据各自职责，对革命老区发展资金的管理使用情况进行监督检查、审计和监察。
职责分工事项
-/
def check_c07c8100ec8d_31 : Rule := ⟨.allocated, "财政、审计、监察等部门", "对革命老区发展资金的管理使用情况进行监督检查、审计和监察"⟩
theorem rule_c07c8100ec8d_31 (x : Record) :
    assess check_c07c8100ec8d_31 x = .missing ↔
      x.inScope check_c07c8100ec8d_31.office check_c07c8100ec8d_31.matter = .yes ∧
      allocation check_c07c8100ec8d_31 x = .yes ∧ x.performed check_c07c8100ec8d_31.office check_c07c8100ec8d_31.matter = .no :=
  missing_iff _ _
example : tests check_c07c8100ec8d_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第五条（节选）　县级以上人民政府信息化主管部门负责本行政区域内信息化发展的统一规划、组织协调和监督管理等工作。
直接负责事项
-/
def check_fc111b2819ed_5 : Rule := ⟨.direct, "县级以上人民政府信息化主管部门", "本行政区域内信息化发展的统一规划、组织协调和监督管理等工作"⟩
theorem rule_fc111b2819ed_5 (x : Record) :
    assess check_fc111b2819ed_5 x = .missing ↔
      x.inScope check_fc111b2819ed_5.office check_fc111b2819ed_5.matter = .yes ∧
      allocation check_fc111b2819ed_5 x = .yes ∧ x.performed check_fc111b2819ed_5.office check_fc111b2819ed_5.matter = .no :=
  missing_iff _ _
example : tests check_fc111b2819ed_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第六条（节选）　县级以上人民政府文化主管部门负责本行政区域内公共图书馆的管理工作。
直接负责事项
-/
def check_50741d75a530_6 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内公共图书馆的管理工作"⟩
theorem rule_50741d75a530_6 (x : Record) :
    assess check_50741d75a530_6 x = .missing ↔
      x.inScope check_50741d75a530_6.office check_50741d75a530_6.matter = .yes ∧
      allocation check_50741d75a530_6 x = .yes ∧ x.performed check_50741d75a530_6.office check_50741d75a530_6.matter = .no :=
  missing_iff _ _
example : tests check_50741d75a530_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第四条（节选）　其他有关部门在各自职责范围内做好公共文化服务相关工作。
职责分工事项
-/
def check_944564c8d6fe_4 : Rule := ⟨.allocated, "其他有关部门", "做好公共文化服务相关工作"⟩
theorem rule_944564c8d6fe_4 (x : Record) :
    assess check_944564c8d6fe_4 x = .missing ↔
      x.inScope check_944564c8d6fe_4.office check_944564c8d6fe_4.matter = .yes ∧
      allocation check_944564c8d6fe_4 x = .yes ∧ x.performed check_944564c8d6fe_4.office check_944564c8d6fe_4.matter = .no :=
  missing_iff _ _
example : tests check_944564c8d6fe_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第四条（节选）　县级以上人民政府其他有关部门按照各自职责，依法做好公路路政管理的相关工作。
职责分工事项
-/
def check_90ef4a6a5fc5_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "依法做好公路路政管理的相关工作"⟩
theorem rule_90ef4a6a5fc5_4 (x : Record) :
    assess check_90ef4a6a5fc5_4 x = .missing ↔
      x.inScope check_90ef4a6a5fc5_4.office check_90ef4a6a5fc5_4.matter = .yes ∧
      allocation check_90ef4a6a5fc5_4 x = .yes ∧ x.performed check_90ef4a6a5fc5_4.office check_90ef4a6a5fc5_4.matter = .no :=
  missing_iff _ _
example : tests check_90ef4a6a5fc5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第五条（节选）　卫生健康部门负责推进老年健康服务体系建设和医养结合工作。
直接负责事项
-/
def check_1fe3565e0c3c_5 : Rule := ⟨.direct, "卫生健康部门", "推进老年健康服务体系建设和医养结合工作"⟩
theorem rule_1fe3565e0c3c_5 (x : Record) :
    assess check_1fe3565e0c3c_5 x = .missing ↔
      x.inScope check_1fe3565e0c3c_5.office check_1fe3565e0c3c_5.matter = .yes ∧
      allocation check_1fe3565e0c3c_5 x = .yes ∧ x.performed check_1fe3565e0c3c_5.office check_1fe3565e0c3c_5.matter = .no :=
  missing_iff _ _
example : tests check_1fe3565e0c3c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第五条（节选）　县级以上人民政府农业（农业机械）主管部门负责本行政区域的农业机械管理工作；
直接负责事项
-/
def check_8b7b746f2e6a_5 : Rule := ⟨.direct, "县级以上人民政府农业（农业机械）主管部门", "本行政区域的农业机械管理工作"⟩
theorem rule_8b7b746f2e6a_5 (x : Record) :
    assess check_8b7b746f2e6a_5 x = .missing ↔
      x.inScope check_8b7b746f2e6a_5.office check_8b7b746f2e6a_5.matter = .yes ∧
      allocation check_8b7b746f2e6a_5 x = .yes ∧ x.performed check_8b7b746f2e6a_5.office check_8b7b746f2e6a_5.matter = .no :=
  missing_iff _ _
example : tests check_8b7b746f2e6a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4a0737df8
原文节选
第六条（节选）　县级以上人民政府林业、水行政等有关行政主管部门根据各自的职责，协助做好农业生态环境保护的有关工作。
职责分工事项
-/
def check_aefc36a52986_6 : Rule := ⟨.allocated, "县级以上人民政府林业、水行政等有关行政主管部门", "协助做好农业生态环境保护的有关工作"⟩
theorem rule_aefc36a52986_6 (x : Record) :
    assess check_aefc36a52986_6 x = .missing ↔
      x.inScope check_aefc36a52986_6.office check_aefc36a52986_6.matter = .yes ∧
      allocation check_aefc36a52986_6 x = .yes ∧ x.performed check_aefc36a52986_6.office check_aefc36a52986_6.matter = .no :=
  missing_iff _ _
example : tests check_aefc36a52986_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责源于种植业、畜牧业和渔业等的农产品从种植养殖环节到进入批发、零售市场或者生产加工企业前的质量安全监督管理。
直接负责事项
-/
def check_c543ab12af9d_5 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "源于种植业、畜牧业和渔业等的农产品从种植养殖环节到进入批发、零售市场或者生产加工企业前的质量安全监督管理"⟩
theorem rule_c543ab12af9d_5 (x : Record) :
    assess check_c543ab12af9d_5 x = .missing ↔
      x.inScope check_c543ab12af9d_5.office check_c543ab12af9d_5.matter = .yes ∧
      allocation check_c543ab12af9d_5 x = .yes ∧ x.performed check_c543ab12af9d_5.office check_c543ab12af9d_5.matter = .no :=
  missing_iff _ _
example : tests check_c543ab12af9d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第六条（节选）　县级以上人民政府其他有关部门依照各自职责，做好农村土地承包经营管理相关工作。
职责分工事项
-/
def check_5f82e110aae9_6 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好农村土地承包经营管理相关工作"⟩
theorem rule_5f82e110aae9_6 (x : Record) :
    assess check_5f82e110aae9_6 x = .missing ↔
      x.inScope check_5f82e110aae9_6.office check_5f82e110aae9_6.matter = .yes ∧
      allocation check_5f82e110aae9_6 x = .yes ∧ x.performed check_5f82e110aae9_6.office check_5f82e110aae9_6.matter = .no :=
  missing_iff _ _
example : tests check_5f82e110aae9_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第六条（节选）　政府有关部门应当按照各自职责，做好农村扶贫工作。
职责分工事项
-/
def check_26c40f5c1c83_6 : Rule := ⟨.allocated, "政府有关部门", "做好农村扶贫工作"⟩
theorem rule_26c40f5c1c83_6 (x : Record) :
    assess check_26c40f5c1c83_6 x = .missing ↔
      x.inScope check_26c40f5c1c83_6.office check_26c40f5c1c83_6.matter = .yes ∧
      allocation check_26c40f5c1c83_6 x = .yes ∧ x.performed check_26c40f5c1c83_6.office check_26c40f5c1c83_6.matter = .no :=
  missing_iff _ _
example : tests check_26c40f5c1c83_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第七条（节选）　各级人民政府农村经济经营管理部门负责本行政区域内的农村集体资产管理工作的指导和监督。
直接负责事项
-/
def check_bf2ee9bb75b2_7 : Rule := ⟨.direct, "各级人民政府农村经济经营管理部门", "本行政区域内的农村集体资产管理工作的指导和监督"⟩
theorem rule_bf2ee9bb75b2_7 (x : Record) :
    assess check_bf2ee9bb75b2_7 x = .missing ↔
      x.inScope check_bf2ee9bb75b2_7.office check_bf2ee9bb75b2_7.matter = .yes ∧
      allocation check_bf2ee9bb75b2_7 x = .yes ∧ x.performed check_bf2ee9bb75b2_7.office check_bf2ee9bb75b2_7.matter = .no :=
  missing_iff _ _
example : tests check_bf2ee9bb75b2_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第五条（节选）　县级以上人民政府的发展改革、财政、价格、监察、工商、审计、信访等有关部门应当按照各自的职责，配合农民负担主管部门依法做好农民负担监督管理工作。
职责分工事项
-/
def check_b9f8042eab38_5 : Rule := ⟨.allocated, "县级以上人民政府的发展改革、财政、价格、监察、工商、审计、信访等有关部门", "配合农民负担主管部门依法做好农民负担监督管理工作"⟩
theorem rule_b9f8042eab38_5 (x : Record) :
    assess check_b9f8042eab38_5 x = .missing ↔
      x.inScope check_b9f8042eab38_5.office check_b9f8042eab38_5.matter = .yes ∧
      allocation check_b9f8042eab38_5 x = .yes ∧ x.performed check_b9f8042eab38_5.office check_b9f8042eab38_5.matter = .no :=
  missing_iff _ _
example : tests check_b9f8042eab38_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第二十三条（节选）　乡（镇）人民政府和村民委员会负责居民的转移与安置工作。
直接负责事项
-/
def check_65e679f0a48d_23 : Rule := ⟨.direct, "乡（镇）人民政府和村民委员会", "居民的转移与安置工作"⟩
theorem rule_65e679f0a48d_23 (x : Record) :
    assess check_65e679f0a48d_23 x = .missing ↔
      x.inScope check_65e679f0a48d_23.office check_65e679f0a48d_23.matter = .yes ∧
      allocation check_65e679f0a48d_23 x = .yes ∧ x.performed check_65e679f0a48d_23.office check_65e679f0a48d_23.matter = .no :=
  missing_iff _ _
example : tests check_65e679f0a48d_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第九条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内的建设用地土壤污染防治和城乡生活垃圾处理等方面的监督管理。
直接负责事项
-/
def check_b306c911ce54_9 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内的建设用地土壤污染防治和城乡生活垃圾处理等方面的监督管理"⟩
theorem rule_b306c911ce54_9 (x : Record) :
    assess check_b306c911ce54_9 x = .missing ↔
      x.inScope check_b306c911ce54_9.office check_b306c911ce54_9.matter = .yes ∧
      allocation check_b306c911ce54_9 x = .yes ∧ x.performed check_b306c911ce54_9.office check_b306c911ce54_9.matter = .no :=
  missing_iff _ _
example : tests check_b306c911ce54_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第三条（节选）　市、州、县人民政府地质矿产管理部门负责本行政区域内地质矿产勘查的监督管理工作。
直接负责事项
-/
def check_f9b96ddbc9d3_3 : Rule := ⟨.direct, "市、州、县人民政府地质矿产管理部门", "本行政区域内地质矿产勘查的监督管理工作"⟩
theorem rule_f9b96ddbc9d3_3 (x : Record) :
    assess check_f9b96ddbc9d3_3 x = .missing ↔
      x.inScope check_f9b96ddbc9d3_3.office check_f9b96ddbc9d3_3.matter = .yes ∧
      allocation check_f9b96ddbc9d3_3 x = .yes ∧ x.performed check_f9b96ddbc9d3_3.office check_f9b96ddbc9d3_3.matter = .no :=
  missing_iff _ _
example : tests check_f9b96ddbc9d3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第十三条（节选）　城市人民政府负责组织编制城市总体规划。
直接负责事项
-/
def check_8182a9dcd187_13 : Rule := ⟨.direct, "城市人民政府", "组织编制城市总体规划"⟩
theorem rule_8182a9dcd187_13 (x : Record) :
    assess check_8182a9dcd187_13 x = .missing ↔
      x.inScope check_8182a9dcd187_13.office check_8182a9dcd187_13.matter = .yes ∧
      allocation check_8182a9dcd187_13 x = .yes ∧ x.performed check_8182a9dcd187_13.office check_8182a9dcd187_13.matter = .no :=
  missing_iff _ _
example : tests check_8182a9dcd187_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第三条（节选）　省人民政府住房和城乡建设主管部门负责本省的市容环境卫生管理工作；
直接负责事项
-/
def check_9cd7a1ce2d4c_3 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "本省的市容环境卫生管理工作"⟩
theorem rule_9cd7a1ce2d4c_3 (x : Record) :
    assess check_9cd7a1ce2d4c_3 x = .missing ↔
      x.inScope check_9cd7a1ce2d4c_3.office check_9cd7a1ce2d4c_3.matter = .yes ∧
      allocation check_9cd7a1ce2d4c_3 x = .yes ∧ x.performed check_9cd7a1ce2d4c_3.office check_9cd7a1ce2d4c_3.matter = .no :=
  missing_iff _ _
example : tests check_9cd7a1ce2d4c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自职责，共同做好城镇供水、用水、节水的相关工作。
职责分工事项
-/
def check_8d89cff50cae_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "共同做好城镇供水、用水、节水的相关工作"⟩
theorem rule_8d89cff50cae_5 (x : Record) :
    assess check_8d89cff50cae_5 x = .missing ↔
      x.inScope check_8d89cff50cae_5.office check_8d89cff50cae_5.matter = .yes ∧
      allocation check_8d89cff50cae_5 x = .yes ∧ x.performed check_8d89cff50cae_5.office check_8d89cff50cae_5.matter = .no :=
  missing_iff _ _
example : tests check_8d89cff50cae_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第六条（节选）　县级以上人民政府林业主管部门负责本行政区域内天然林的保护和管理工作。
直接负责事项
-/
def check_a4ed74d30762_6 : Rule := ⟨.direct, "县级以上人民政府林业主管部门", "本行政区域内天然林的保护和管理工作"⟩
theorem rule_a4ed74d30762_6 (x : Record) :
    assess check_a4ed74d30762_6 x = .missing ↔
      x.inScope check_a4ed74d30762_6.office check_a4ed74d30762_6.matter = .yes ∧
      allocation check_a4ed74d30762_6 x = .yes ∧ x.performed check_a4ed74d30762_6.office check_a4ed74d30762_6.matter = .no :=
  missing_iff _ _
example : tests check_a4ed74d30762_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第五条（节选）　县级以上人民政府教育部门负责对本行政区域内的学校安全工作进行统筹协调、监督和指导。
直接负责事项
-/
def check_baff3bd55a11_5 : Rule := ⟨.direct, "县级以上人民政府教育部门", "对本行政区域内的学校安全工作进行统筹协调、监督和指导"⟩
theorem rule_baff3bd55a11_5 (x : Record) :
    assess check_baff3bd55a11_5 x = .missing ↔
      x.inScope check_baff3bd55a11_5.office check_baff3bd55a11_5.matter = .yes ∧
      allocation check_baff3bd55a11_5 x = .yes ∧ x.performed check_baff3bd55a11_5.office check_baff3bd55a11_5.matter = .no :=
  missing_iff _ _
example : tests check_baff3bd55a11_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四十条（节选）　举办地的乡镇人民政府、街道办事处和县级以上人民政府有关部门应当按照各自职责做好大型宗教活动的相关协调、管理工作。
职责分工事项
-/
def check_eb60720ae008_40 : Rule := ⟨.allocated, "举办地的乡镇人民政府、街道办事处和县级以上人民政府有关部门", "做好大型宗教活动的相关协调、管理工作"⟩
theorem rule_eb60720ae008_40 (x : Record) :
    assess check_eb60720ae008_40 x = .missing ↔
      x.inScope check_eb60720ae008_40.office check_eb60720ae008_40.matter = .yes ∧
      allocation check_eb60720ae008_40 x = .yes ∧ x.performed check_eb60720ae008_40.office check_eb60720ae008_40.matter = .no :=
  missing_iff _ _
example : tests check_eb60720ae008_40 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754404adc21549
原文节选
第四条（节选）　县级以上人民政府其他有关部门在各自职责范围内做好中小企业促进工作。
职责分工事项
-/
def check_d76a19df33c5_4 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "做好中小企业促进工作"⟩
theorem rule_d76a19df33c5_4 (x : Record) :
    assess check_d76a19df33c5_4 x = .missing ↔
      x.inScope check_d76a19df33c5_4.office check_d76a19df33c5_4.matter = .yes ∧
      allocation check_d76a19df33c5_4 x = .yes ∧ x.performed check_d76a19df33c5_4.office check_d76a19df33c5_4.matter = .no :=
  missing_iff _ _
example : tests check_d76a19df33c5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第三条（节选）　县级以上人民政府有关部门在各自的职责范围内负责产品质量监督工作。
职责分工事项
-/
def check_eb8144c73feb_3 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责产品质量监督工作"⟩
theorem rule_eb8144c73feb_3 (x : Record) :
    assess check_eb8144c73feb_3 x = .missing ↔
      x.inScope check_eb8144c73feb_3.office check_eb8144c73feb_3.matter = .yes ∧
      allocation check_eb8144c73feb_3 x = .yes ∧ x.performed check_eb8144c73feb_3.office check_eb8144c73feb_3.matter = .no :=
  missing_iff _ _
example : tests check_eb8144c73feb_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第三条（节选）　财政部门的会计机构负责会计管理的具体工作。
直接负责事项
-/
def check_b2205d435db5_3 : Rule := ⟨.direct, "财政部门的会计机构", "会计管理的具体工作"⟩
theorem rule_b2205d435db5_3 (x : Record) :
    assess check_b2205d435db5_3 x = .missing ↔
      x.inScope check_b2205d435db5_3.office check_b2205d435db5_3.matter = .yes ∧
      allocation check_b2205d435db5_3 x = .yes ∧ x.performed check_b2205d435db5_3.office check_b2205d435db5_3.matter = .no :=
  missing_iff _ _
example : tests check_b2205d435db5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第三条（节选）　市、州、县（区）人民政府市场监督管理部门负责对本行政区域内的广告活动进行监督管理。
直接负责事项
-/
def check_926344260f0c_3 : Rule := ⟨.direct, "市、州、县（区）人民政府市场监督管理部门", "对本行政区域内的广告活动进行监督管理"⟩
theorem rule_926344260f0c_3 (x : Record) :
    assess check_926344260f0c_3 x = .missing ↔
      x.inScope check_926344260f0c_3.office check_926344260f0c_3.matter = .yes ∧
      allocation check_926344260f0c_3 x = .yes ∧ x.performed check_926344260f0c_3.office check_926344260f0c_3.matter = .no :=
  missing_iff _ _
example : tests check_926344260f0c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第二十八条（节选）　县以上妇幼保健机构负责本行政区域内的母婴保健监测和技术指导。
直接负责事项
-/
def check_55aa4e3a1c75_28 : Rule := ⟨.direct, "县以上妇幼保健机构", "本行政区域内的母婴保健监测和技术指导"⟩
theorem rule_55aa4e3a1c75_28 (x : Record) :
    assess check_55aa4e3a1c75_28 x = .missing ↔
      x.inScope check_55aa4e3a1c75_28.office check_55aa4e3a1c75_28.matter = .yes ∧
      allocation check_55aa4e3a1c75_28 x = .yes ∧ x.performed check_55aa4e3a1c75_28.office check_55aa4e3a1c75_28.matter = .no :=
  missing_iff _ _
example : tests check_55aa4e3a1c75_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第五条（节选）　省人民政府水行政主管部门负责全省水资源的统一管理和监督工作。
直接负责事项
-/
def check_516d8b90dda1_5 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省水资源的统一管理和监督工作"⟩
theorem rule_516d8b90dda1_5 (x : Record) :
    assess check_516d8b90dda1_5 x = .missing ↔
      x.inScope check_516d8b90dda1_5.office check_516d8b90dda1_5.matter = .yes ∧
      allocation check_516d8b90dda1_5 x = .yes ∧ x.performed check_516d8b90dda1_5.office check_516d8b90dda1_5.matter = .no :=
  missing_iff _ _
example : tests check_516d8b90dda1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第二十八条（节选）　省人民政府发展改革主管部门和水行政主管部门负责全省水资源的宏观调配。
直接负责事项
-/
def check_516d8b90dda1_28 : Rule := ⟨.direct, "省人民政府发展改革主管部门和水行政主管部门", "全省水资源的宏观调配"⟩
theorem rule_516d8b90dda1_28 (x : Record) :
    assess check_516d8b90dda1_28 x = .missing ↔
      x.inScope check_516d8b90dda1_28.office check_516d8b90dda1_28.matter = .yes ∧
      allocation check_516d8b90dda1_28 x = .yes ∧ x.performed check_516d8b90dda1_28.office check_516d8b90dda1_28.matter = .no :=
  missing_iff _ _
example : tests check_516d8b90dda1_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第五条（节选）　县级以上人民政府教育行政部门负责本行政区域内职业教育工作的统筹规划、综合协调和宏观管理；
直接负责事项
-/
def check_f1126cabf11c_5 : Rule := ⟨.direct, "县级以上人民政府教育行政部门", "本行政区域内职业教育工作的统筹规划、综合协调和宏观管理"⟩
theorem rule_f1126cabf11c_5 (x : Record) :
    assess check_f1126cabf11c_5 x = .missing ↔
      x.inScope check_f1126cabf11c_5.office check_f1126cabf11c_5.matter = .yes ∧
      allocation check_f1126cabf11c_5 x = .yes ∧ x.performed check_f1126cabf11c_5.office check_f1126cabf11c_5.matter = .no :=
  missing_iff _ _
example : tests check_f1126cabf11c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第四条（节选）　县级以上各级人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_c95c89e21102_4 : Rule := ⟨.direct, "县级以上各级人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_c95c89e21102_4 (x : Record) :
    assess check_c95c89e21102_4 x = .missing ↔
      x.inScope check_c95c89e21102_4.office check_c95c89e21102_4.matter = .yes ∧
      allocation check_c95c89e21102_4 x = .yes ∧ x.performed check_c95c89e21102_4.office check_c95c89e21102_4.matter = .no :=
  missing_iff _ _
example : tests check_c95c89e21102_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第七条（节选）　环保、农牧、工商、公安、海关、铁路、交通、民航、邮政、旅游等部门按照各自的职责协同做好野生动物的保护管理工作。
职责分工事项
-/
def check_5354f9d80627_7 : Rule := ⟨.allocated, "环保、农牧、工商、公安、海关、铁路、交通、民航、邮政、旅游等部门", "协同做好野生动物的保护管理工作"⟩
theorem rule_5354f9d80627_7 (x : Record) :
    assess check_5354f9d80627_7 x = .missing ↔
      x.inScope check_5354f9d80627_7.office check_5354f9d80627_7.matter = .yes ∧
      allocation check_5354f9d80627_7 x = .yes ∧ x.performed check_5354f9d80627_7.office check_5354f9d80627_7.matter = .no :=
  missing_iff _ _
example : tests check_5354f9d80627_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第六条（节选）　县级以上人民政府负责妇女儿童工作的机构具体承担组织、协调、指导、督促有关部门和单位做好家庭教育工作。
直接负责事项
-/
def check_ab603a8d45d2_6 : Rule := ⟨.direct, "县级以上人民政府", "妇女儿童工作的机构具体承担组织、协调、指导、督促有关部门和单位做好家庭教育工作"⟩
theorem rule_ab603a8d45d2_6 (x : Record) :
    assess check_ab603a8d45d2_6 x = .missing ↔
      x.inScope check_ab603a8d45d2_6.office check_ab603a8d45d2_6.matter = .yes ∧
      allocation check_ab603a8d45d2_6 x = .yes ∧ x.performed check_ab603a8d45d2_6.office check_ab603a8d45d2_6.matter = .no :=
  missing_iff _ _
example : tests check_ab603a8d45d2_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第八条（节选）　公安、民政、司法行政、财政、卫生健康、审计等部门和人民法院、人民检察院在各自职责范围内，协同做好居民委员会选举相关工作。
职责分工事项
-/
def check_a588f2b4c5d3_8 : Rule := ⟨.allocated, "公安、民政、司法行政、财政、卫生健康、审计等部门和人民法院、人民检察院", "协同做好居民委员会选举相关工作"⟩
theorem rule_a588f2b4c5d3_8 (x : Record) :
    assess check_a588f2b4c5d3_8 x = .missing ↔
      x.inScope check_a588f2b4c5d3_8.office check_a588f2b4c5d3_8.matter = .yes ∧
      allocation check_a588f2b4c5d3_8 x = .yes ∧ x.performed check_a588f2b4c5d3_8.office check_a588f2b4c5d3_8.matter = .no :=
  missing_iff _ _
example : tests check_a588f2b4c5d3_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第五条（节选）　县级以上人民政府广播电视行政部门负责本行政区域内广播电视管理和相关公共服务工作。
直接负责事项
-/
def check_361ff688f952_5 : Rule := ⟨.direct, "县级以上人民政府广播电视行政部门", "本行政区域内广播电视管理和相关公共服务工作"⟩
theorem rule_361ff688f952_5 (x : Record) :
    assess check_361ff688f952_5 x = .missing ↔
      x.inScope check_361ff688f952_5.office check_361ff688f952_5.matter = .yes ∧
      allocation check_361ff688f952_5 x = .yes ∧ x.performed check_361ff688f952_5.office check_361ff688f952_5.matter = .no :=
  missing_iff _ _
example : tests check_361ff688f952_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第六条（节选）　其他相关部门依照各自职责，共同做好建筑市场的监督管理工作。
职责分工事项
-/
def check_6f4ef5f0be3e_6 : Rule := ⟨.allocated, "其他相关部门", "共同做好建筑市场的监督管理工作"⟩
theorem rule_6f4ef5f0be3e_6 (x : Record) :
    assess check_6f4ef5f0be3e_6 x = .missing ↔
      x.inScope check_6f4ef5f0be3e_6.office check_6f4ef5f0be3e_6.matter = .yes ∧
      allocation check_6f4ef5f0be3e_6 x = .yes ∧ x.performed check_6f4ef5f0be3e_6.office check_6f4ef5f0be3e_6.matter = .no :=
  missing_iff _ _
example : tests check_6f4ef5f0be3e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第三十五条（节选）　县级以上人民政府征兵办公室负责协调并组织实施新兵交接运输等工作。
直接负责事项
-/
def check_968c326561c4_35 : Rule := ⟨.direct, "县级以上人民政府征兵办公室", "协调并组织实施新兵交接运输等工作"⟩
theorem rule_968c326561c4_35 (x : Record) :
    assess check_968c326561c4_35 x = .missing ↔
      x.inScope check_968c326561c4_35.office check_968c326561c4_35.matter = .yes ∧
      allocation check_968c326561c4_35 x = .yes ∧ x.performed check_968c326561c4_35.office check_968c326561c4_35.matter = .no :=
  missing_iff _ _
example : tests check_968c326561c4_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第七条（节选）　公安机关、国家安全机关以及网信等部门在各自职责范围内负责数据安全监督管理、个人信息保护工作。
职责分工事项
-/
def check_20f8718c0a5b_7 : Rule := ⟨.allocated, "公安机关、国家安全机关以及网信等部门", "负责数据安全监督管理、个人信息保护工作"⟩
theorem rule_20f8718c0a5b_7 (x : Record) :
    assess check_20f8718c0a5b_7 x = .missing ↔
      x.inScope check_20f8718c0a5b_7.office check_20f8718c0a5b_7.matter = .yes ∧
      allocation check_20f8718c0a5b_7 x = .yes ∧ x.performed check_20f8718c0a5b_7.office check_20f8718c0a5b_7.matter = .no :=
  missing_iff _ _
example : tests check_20f8718c0a5b_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第五条（节选）　县级以上人民政府旅游主管部门负责本行政区域旅游业的管理、监督和服务工作。
直接负责事项
-/
def check_f1ee77ccddae_5 : Rule := ⟨.direct, "县级以上人民政府旅游主管部门", "本行政区域旅游业的管理、监督和服务工作"⟩
theorem rule_f1ee77ccddae_5 (x : Record) :
    assess check_f1ee77ccddae_5 x = .missing ↔
      x.inScope check_f1ee77ccddae_5.office check_f1ee77ccddae_5.matter = .yes ∧
      allocation check_f1ee77ccddae_5 x = .yes ∧ x.performed check_f1ee77ccddae_5.office check_f1ee77ccddae_5.matter = .no :=
  missing_iff _ _
example : tests check_f1ee77ccddae_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第八条（节选）　公安、民政、司法行政、财政、农业农村、卫生健康、审计等部门和人民法院、人民检察院在各自职责范围内，协同做好村民委员会选举相关工作。
职责分工事项
-/
def check_1fce0984abe0_8 : Rule := ⟨.allocated, "公安、民政、司法行政、财政、农业农村、卫生健康、审计等部门和人民法院、人民检察院", "协同做好村民委员会选举相关工作"⟩
theorem rule_1fce0984abe0_8 (x : Record) :
    assess check_1fce0984abe0_8 x = .missing ↔
      x.inScope check_1fce0984abe0_8.office check_1fce0984abe0_8.matter = .yes ∧
      allocation check_1fce0984abe0_8 x = .yes ∧ x.performed check_1fce0984abe0_8.office check_1fce0984abe0_8.matter = .no :=
  missing_iff _ _
example : tests check_1fce0984abe0_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第五条（节选）　县级以上气象主管机构负责本行政区域内气象灾害的监测、预报、预警、评估及人工影响天气管理工作；
直接负责事项
-/
def check_8d472559ef07_5 : Rule := ⟨.direct, "县级以上气象主管机构", "本行政区域内气象灾害的监测、预报、预警、评估及人工影响天气管理工作"⟩
theorem rule_8d472559ef07_5 (x : Record) :
    assess check_8d472559ef07_5 x = .missing ↔
      x.inScope check_8d472559ef07_5.office check_8d472559ef07_5.matter = .yes ∧
      allocation check_8d472559ef07_5 x = .yes ∧ x.performed check_8d472559ef07_5.office check_8d472559ef07_5.matter = .no :=
  missing_iff _ _
example : tests check_8d472559ef07_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第十四条（节选）　省人民政府生态环境、住房和城乡建设、农业农村、交通运输等主管部门应当按照各自职责，根据汉江流域水生态环境保护规划编制饮用水水源保护、城乡污水处理、黑臭水体治理、磷污染防治、船舶污染防治、农业农村污染防治、抗生素和内分泌干扰物的监测及污染防治等专项规划或者实施方案。
职责分工事项
-/
def check_c678db679fa1_14 : Rule := ⟨.allocated, "省人民政府生态环境、住房和城乡建设、农业农村、交通运输等主管部门", "根据汉江流域水生态环境保护规划编制饮用水水源保护、城乡污水处理、黑臭水体治理、磷污染防治、船舶污染防治、农业农村污染防治、抗生素和内分泌干扰物的监测及污染防治等专项规划或者实施方案"⟩
theorem rule_c678db679fa1_14 (x : Record) :
    assess check_c678db679fa1_14 x = .missing ↔
      x.inScope check_c678db679fa1_14.office check_c678db679fa1_14.matter = .yes ∧
      allocation check_c678db679fa1_14 x = .yes ∧ x.performed check_c678db679fa1_14.office check_c678db679fa1_14.matter = .no :=
  missing_iff _ _
example : tests check_c678db679fa1_14 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第五条（节选）　县级以上人民政府河道采砂主管部门负责本行政区域内河道采砂的管理和监督检查工作。
直接负责事项
-/
def check_4eae8bf072a2_5 : Rule := ⟨.direct, "县级以上人民政府河道采砂主管部门", "本行政区域内河道采砂的管理和监督检查工作"⟩
theorem rule_4eae8bf072a2_5 (x : Record) :
    assess check_4eae8bf072a2_5 x = .missing ↔
      x.inScope check_4eae8bf072a2_5.office check_4eae8bf072a2_5.matter = .yes ∧
      allocation check_4eae8bf072a2_5 x = .yes ∧ x.performed check_4eae8bf072a2_5.office check_4eae8bf072a2_5.matter = .no :=
  missing_iff _ _
example : tests check_4eae8bf072a2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第六条（节选）　县级以上社会管理综合治理委员会负责组织、协调、指导、督促、检查本行政区域内流动人口服务和管理工作。
直接负责事项
-/
def check_176346ce7c47_6 : Rule := ⟨.direct, "县级以上社会管理综合治理委员会", "组织、协调、指导、督促、检查本行政区域内流动人口服务和管理工作"⟩
theorem rule_176346ce7c47_6 (x : Record) :
    assess check_176346ce7c47_6 x = .missing ↔
      x.inScope check_176346ce7c47_6.office check_176346ce7c47_6.matter = .yes ∧
      allocation check_176346ce7c47_6 x = .yes ∧ x.performed check_176346ce7c47_6.office check_176346ce7c47_6.matter = .no :=
  missing_iff _ _
example : tests check_176346ce7c47_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第五条（节选）　其他有关部门在各自职责范围内依法做好消防工作。
职责分工事项
-/
def check_0292a1a33743_5 : Rule := ⟨.allocated, "其他有关部门", "依法做好消防工作"⟩
theorem rule_0292a1a33743_5 (x : Record) :
    assess check_0292a1a33743_5 x = .missing ↔
      x.inScope check_0292a1a33743_5.office check_0292a1a33743_5.matter = .yes ∧
      allocation check_0292a1a33743_5 x = .yes ∧ x.performed check_0292a1a33743_5.office check_0292a1a33743_5.matter = .no :=
  missing_iff _ _
example : tests check_0292a1a33743_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第八条（节选）　县级以上人民政府发展改革、财政、住房和城乡建设、自然资源、公安、交通运输、文化和旅游等其他主管部门按照各自职责做好湖泊保护工作。
职责分工事项
-/
def check_a6386d3bf255_8 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、住房和城乡建设、自然资源、公安、交通运输、文化和旅游等其他主管部门", "做好湖泊保护工作"⟩
theorem rule_a6386d3bf255_8 (x : Record) :
    assess check_a6386d3bf255_8 x = .missing ↔
      x.inScope check_a6386d3bf255_8.office check_a6386d3bf255_8.matter = .yes ∧
      allocation check_a6386d3bf255_8 x = .yes ∧ x.performed check_a6386d3bf255_8.office check_a6386d3bf255_8.matter = .no :=
  missing_iff _ _
example : tests check_a6386d3bf255_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第五条（节选）　省人民政府住房和城乡建设主管部门负责全省的燃气管理工作；
直接负责事项
-/
def check_1b1bd60fbc4c_5 : Rule := ⟨.direct, "省人民政府住房和城乡建设主管部门", "全省的燃气管理工作"⟩
theorem rule_1b1bd60fbc4c_5 (x : Record) :
    assess check_1b1bd60fbc4c_5 x = .missing ↔
      x.inScope check_1b1bd60fbc4c_5.office check_1b1bd60fbc4c_5.matter = .yes ∧
      allocation check_1b1bd60fbc4c_5 x = .yes ∧ x.performed check_1b1bd60fbc4c_5.office check_1b1bd60fbc4c_5.matter = .no :=
  missing_iff _ _
example : tests check_1b1bd60fbc4c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第七条（节选）　各委员部门在各自的职责范围内做好爱国卫生工作。
职责分工事项
-/
def check_9b9720f8ac2b_7 : Rule := ⟨.allocated, "各委员部门", "做好爱国卫生工作"⟩
theorem rule_9b9720f8ac2b_7 (x : Record) :
    assess check_9b9720f8ac2b_7 x = .missing ↔
      x.inScope check_9b9720f8ac2b_7.office check_9b9720f8ac2b_7.matter = .yes ∧
      allocation check_9b9720f8ac2b_7 x = .yes ∧ x.performed check_9b9720f8ac2b_7.office check_9b9720f8ac2b_7.matter = .no :=
  missing_iff _ _
example : tests check_9b9720f8ac2b_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第五条（节选）　其他有关部门按照各自职责，做好电力设施建设与保护的相关工作。
职责分工事项
-/
def check_1bdfdbe77caf_5 : Rule := ⟨.allocated, "其他有关部门", "做好电力设施建设与保护的相关工作"⟩
theorem rule_1bdfdbe77caf_5 (x : Record) :
    assess check_1bdfdbe77caf_5 x = .missing ↔
      x.inScope check_1bdfdbe77caf_5.office check_1bdfdbe77caf_5.matter = .yes ∧
      allocation check_1bdfdbe77caf_5 x = .yes ∧ x.performed check_1bdfdbe77caf_5.office check_1bdfdbe77caf_5.matter = .no :=
  missing_iff _ _
example : tests check_1bdfdbe77caf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责电梯安全监督管理工作。
直接负责事项
-/
def check_12ea15f0c5c4_5 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "电梯安全监督管理工作"⟩
theorem rule_12ea15f0c5c4_5 (x : Record) :
    assess check_12ea15f0c5c4_5 x = .missing ↔
      x.inScope check_12ea15f0c5c4_5.office check_12ea15f0c5c4_5.matter = .yes ∧
      allocation check_12ea15f0c5c4_5 x = .yes ∧ x.performed check_12ea15f0c5c4_5.office check_12ea15f0c5c4_5.matter = .no :=
  missing_iff _ _
example : tests check_12ea15f0c5c4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第五条（节选）　知识产权主管部门负责本行政区域内知识产权促进和保护工作的统筹协调。
直接负责事项
-/
def check_770b46c47394_5 : Rule := ⟨.direct, "知识产权主管部门", "本行政区域内知识产权促进和保护工作的统筹协调"⟩
theorem rule_770b46c47394_5 (x : Record) :
    assess check_770b46c47394_5 x = .missing ↔
      x.inScope check_770b46c47394_5.office check_770b46c47394_5.matter = .yes ∧
      allocation check_770b46c47394_5 x = .yes ∧ x.performed check_770b46c47394_5.office check_770b46c47394_5.matter = .no :=
  missing_iff _ _
example : tests check_770b46c47394_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第三十条（节选）　省人民政府知识产权主管部门负责涉外专利侵权纠纷以及跨设区的市、自治州的重大专利侵权纠纷的行政裁决；
直接负责事项
-/
def check_770b46c47394_30 : Rule := ⟨.direct, "省人民政府知识产权主管部门", "涉外专利侵权纠纷以及跨设区的市、自治州的重大专利侵权纠纷的行政裁决"⟩
theorem rule_770b46c47394_30 (x : Record) :
    assess check_770b46c47394_30 x = .missing ↔
      x.inScope check_770b46c47394_30.office check_770b46c47394_30.matter = .yes ∧
      allocation check_770b46c47394_30 x = .yes ∧ x.performed check_770b46c47394_30.office check_770b46c47394_30.matter = .no :=
  missing_iff _ _
example : tests check_770b46c47394_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第五条（节选）　县级以上人民政府其他有关行政部门按照各自的职责，负责有关的科普工作。
职责分工事项
-/
def check_b4ddbfb06af1_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关行政部门", "负责有关的科普工作"⟩
theorem rule_b4ddbfb06af1_5 (x : Record) :
    assess check_b4ddbfb06af1_5 x = .missing ↔
      x.inScope check_b4ddbfb06af1_5.office check_b4ddbfb06af1_5.matter = .yes ∧
      allocation check_b4ddbfb06af1_5 x = .yes ∧ x.performed check_b4ddbfb06af1_5.office check_b4ddbfb06af1_5.matter = .no :=
  missing_iff _ _
example : tests check_b4ddbfb06af1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第十一条（节选）　县级以上人民政府统计部门负责本级统计基本单位名录库的建立、维护和动态管理。
直接负责事项
-/
def check_a92d71086f35_11 : Rule := ⟨.direct, "县级以上人民政府统计部门", "本级统计基本单位名录库的建立、维护和动态管理"⟩
theorem rule_a92d71086f35_11 (x : Record) :
    assess check_a92d71086f35_11 x = .missing ↔
      x.inScope check_a92d71086f35_11.office check_a92d71086f35_11.matter = .yes ∧
      allocation check_a92d71086f35_11 x = .yes ∧ x.performed check_a92d71086f35_11.office check_a92d71086f35_11.matter = .no :=
  missing_iff _ _
example : tests check_a92d71086f35_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内绿色建筑发展和相关活动的指导和监督管理工作。
直接负责事项
-/
def check_eae75f59858a_5 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内绿色建筑发展和相关活动的指导和监督管理工作"⟩
theorem rule_eae75f59858a_5 (x : Record) :
    assess check_eae75f59858a_5 x = .missing ↔
      x.inScope check_eae75f59858a_5.office check_eae75f59858a_5.matter = .yes ∧
      allocation check_eae75f59858a_5 x = .yes ∧ x.performed check_eae75f59858a_5.office check_eae75f59858a_5.matter = .no :=
  missing_iff _ _
example : tests check_eae75f59858a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第五条（节选）　县级以上人民政府教育行政部门负责老年教育工作的统筹规划、指导协调和综合管理。
直接负责事项
-/
def check_f8543bf344ec_5 : Rule := ⟨.direct, "县级以上人民政府教育行政部门", "老年教育工作的统筹规划、指导协调和综合管理"⟩
theorem rule_f8543bf344ec_5 (x : Record) :
    assess check_f8543bf344ec_5 x = .missing ↔
      x.inScope check_f8543bf344ec_5.office check_f8543bf344ec_5.matter = .yes ∧
      allocation check_f8543bf344ec_5 x = .yes ∧ x.performed check_f8543bf344ec_5.office check_f8543bf344ec_5.matter = .no :=
  missing_iff _ _
example : tests check_f8543bf344ec_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第五条（节选）　县级以上人民政府自然资源主管部门负责土地整治、土地复垦实施中的耕地质量保护工作。
直接负责事项
-/
def check_bfd734c6c040_5 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "土地整治、土地复垦实施中的耕地质量保护工作"⟩
theorem rule_bfd734c6c040_5 (x : Record) :
    assess check_bfd734c6c040_5 x = .missing ↔
      x.inScope check_bfd734c6c040_5.office check_bfd734c6c040_5.matter = .yes ∧
      allocation check_bfd734c6c040_5 x = .yes ∧ x.performed check_bfd734c6c040_5.office check_bfd734c6c040_5.matter = .no :=
  missing_iff _ _
example : tests check_bfd734c6c040_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第五条（节选）　生态环境、自然资源、卫生健康、教育、财政、科技、市场监督管理、机关事务管理等部门在各自的职责范围内，做好节约用水相关工作。
职责分工事项
-/
def check_bc94d2a8ca32_5 : Rule := ⟨.allocated, "生态环境、自然资源、卫生健康、教育、财政、科技、市场监督管理、机关事务管理等部门", "做好节约用水相关工作"⟩
theorem rule_bc94d2a8ca32_5 (x : Record) :
    assess check_bc94d2a8ca32_5 x = .missing ↔
      x.inScope check_bc94d2a8ca32_5.office check_bc94d2a8ca32_5.matter = .yes ∧
      allocation check_bc94d2a8ca32_5 x = .yes ∧ x.performed check_bc94d2a8ca32_5.office check_bc94d2a8ca32_5.matter = .no :=
  missing_iff _ _
example : tests check_bc94d2a8ca32_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第四条（节选）　其他相关部门在各自的职责范围内负责与药品有关的监督管理工作。
职责分工事项
-/
def check_85d358200c7f_4 : Rule := ⟨.allocated, "其他相关部门", "负责与药品有关的监督管理工作"⟩
theorem rule_85d358200c7f_4 (x : Record) :
    assess check_85d358200c7f_4 x = .missing ↔
      x.inScope check_85d358200c7f_4.office check_85d358200c7f_4.matter = .yes ∧
      allocation check_85d358200c7f_4 x = .yes ∧ x.performed check_85d358200c7f_4.office check_85d358200c7f_4.matter = .no :=
  missing_iff _ _
example : tests check_85d358200c7f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第四十三条（节选）　卫生健康主管部门负责本行政区域内医疗卫生机构中与实施药品不良反应报告制度有关的管理工作。
直接负责事项
-/
def check_85d358200c7f_43 : Rule := ⟨.direct, "卫生健康主管部门", "本行政区域内医疗卫生机构中与实施药品不良反应报告制度有关的管理工作"⟩
theorem rule_85d358200c7f_43 (x : Record) :
    assess check_85d358200c7f_43 x = .missing ↔
      x.inScope check_85d358200c7f_43.office check_85d358200c7f_43.matter = .yes ∧
      allocation check_85d358200c7f_43 x = .yes ∧ x.performed check_85d358200c7f_43.office check_85d358200c7f_43.matter = .no :=
  missing_iff _ _
example : tests check_85d358200c7f_43 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第四条（节选）　省人民政府市场监督管理部门负责全省的计量监督管理工作。
直接负责事项
-/
def check_419863ec2cee_4 : Rule := ⟨.direct, "省人民政府市场监督管理部门", "全省的计量监督管理工作"⟩
theorem rule_419863ec2cee_4 (x : Record) :
    assess check_419863ec2cee_4 x = .missing ↔
      x.inScope check_419863ec2cee_4.office check_419863ec2cee_4.matter = .yes ∧
      allocation check_419863ec2cee_4 x = .yes ∧ x.performed check_419863ec2cee_4.office check_419863ec2cee_4.matter = .no :=
  missing_iff _ _
example : tests check_419863ec2cee_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第二十二条（节选）　省市场监督管理部门负责组织计量器具产品质量监督检查和重点定量包装商品的定期跟踪检查。
直接负责事项
-/
def check_419863ec2cee_22 : Rule := ⟨.direct, "省市场监督管理部门", "组织计量器具产品质量监督检查和重点定量包装商品的定期跟踪检查"⟩
theorem rule_419863ec2cee_22 (x : Record) :
    assess check_419863ec2cee_22 x = .missing ↔
      x.inScope check_419863ec2cee_22.office check_419863ec2cee_22.matter = .yes ∧
      allocation check_419863ec2cee_22 x = .yes ∧ x.performed check_419863ec2cee_22.office check_419863ec2cee_22.matter = .no :=
  missing_iff _ _
example : tests check_419863ec2cee_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第五条（节选）　县级以上人民政府市场监督管理部门负责质量促进的具体组织、协调、指导等工作。
直接负责事项
-/
def check_6d187b069b10_5 : Rule := ⟨.direct, "县级以上人民政府市场监督管理部门", "质量促进的具体组织、协调、指导等工作"⟩
theorem rule_6d187b069b10_5 (x : Record) :
    assess check_6d187b069b10_5 x = .missing ↔
      x.inScope check_6d187b069b10_5.office check_6d187b069b10_5.matter = .yes ∧
      allocation check_6d187b069b10_5 x = .yes ∧ x.performed check_6d187b069b10_5.office check_6d187b069b10_5.matter = .no :=
  missing_iff _ _
example : tests check_6d187b069b10_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869dad2286e
原文节选
第三条（节选）　县级以上人民政府有关部门按照各自的职责分工，协助资源综合利用行政主管部门做好资源综合利用管理工作。
职责分工事项
-/
def check_1e422418cc69_3 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "协助资源综合利用行政主管部门做好资源综合利用管理工作"⟩
theorem rule_1e422418cc69_3 (x : Record) :
    assess check_1e422418cc69_3 x = .missing ↔
      x.inScope check_1e422418cc69_3.office check_1e422418cc69_3.matter = .yes ∧
      allocation check_1e422418cc69_3 x = .yes ∧ x.performed check_1e422418cc69_3.office check_1e422418cc69_3.matter = .no :=
  missing_iff _ _
example : tests check_1e422418cc69_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第三条（节选）　县级以上人民政府交通主管部门负责组织领导本行政区域的道路运输管理工作。
直接负责事项
-/
def check_6c94a8a8a5c2_3 : Rule := ⟨.direct, "县级以上人民政府交通主管部门", "组织领导本行政区域的道路运输管理工作"⟩
theorem rule_6c94a8a8a5c2_3 (x : Record) :
    assess check_6c94a8a8a5c2_3 x = .missing ↔
      x.inScope check_6c94a8a8a5c2_3.office check_6c94a8a8a5c2_3.matter = .yes ∧
      allocation check_6c94a8a8a5c2_3 x = .yes ∧ x.performed check_6c94a8a8a5c2_3.office check_6c94a8a8a5c2_3.matter = .no :=
  missing_iff _ _
example : tests check_6c94a8a8a5c2_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第三条（节选）　省邮政管理部门负责全省邮政普遍服务和邮政市场的监督管理工作。
直接负责事项
-/
def check_2c9507505cfe_3 : Rule := ⟨.direct, "省邮政管理部门", "全省邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_2c9507505cfe_3 (x : Record) :
    assess check_2c9507505cfe_3 x = .missing ↔
      x.inScope check_2c9507505cfe_3.office check_2c9507505cfe_3.matter = .yes ∧
      allocation check_2c9507505cfe_3 x = .yes ∧ x.performed check_2c9507505cfe_3.office check_2c9507505cfe_3.matter = .no :=
  missing_iff _ _
example : tests check_2c9507505cfe_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第四条（节选）　县级以上人民政府交通运输主管部门负责地方铁路运营安全监督管理等工作。
直接负责事项
-/
def check_de1fa597a792_4 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "地方铁路运营安全监督管理等工作"⟩
theorem rule_de1fa597a792_4 (x : Record) :
    assess check_de1fa597a792_4 x = .missing ↔
      x.inScope check_de1fa597a792_4.office check_de1fa597a792_4.matter = .yes ∧
      allocation check_de1fa597a792_4 x = .yes ∧ x.performed check_de1fa597a792_4.office check_de1fa597a792_4.matter = .no :=
  missing_iff _ _
example : tests check_de1fa597a792_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第七条（节选）　县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域内的抗震救灾工作,其日常工作由本级人民政府地震工作主管部门承担。
直接负责事项
-/
def check_2a344d7569b3_7 : Rule := ⟨.direct, "县级以上人民政府抗震救灾指挥机构", "统一领导、指挥和协调本行政区域内的抗震救灾工作,其日常工作由本级人民政府地震工作主管部门承担"⟩
theorem rule_2a344d7569b3_7 (x : Record) :
    assess check_2a344d7569b3_7 x = .missing ↔
      x.inScope check_2a344d7569b3_7.office check_2a344d7569b3_7.matter = .yes ∧
      allocation check_2a344d7569b3_7 x = .yes ∧ x.performed check_2a344d7569b3_7.office check_2a344d7569b3_7.matter = .no :=
  missing_iff _ _
example : tests check_2a344d7569b3_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第二十二条（节选）　县级以上人民政府地震工作主管部门负责本行政区域内抗震设防要求和地震安全性评价的监督管理工作。
直接负责事项
-/
def check_2a344d7569b3_22 : Rule := ⟨.direct, "县级以上人民政府地震工作主管部门", "本行政区域内抗震设防要求和地震安全性评价的监督管理工作"⟩
theorem rule_2a344d7569b3_22 (x : Record) :
    assess check_2a344d7569b3_22 x = .missing ↔
      x.inScope check_2a344d7569b3_22.office check_2a344d7569b3_22.matter = .yes ∧
      allocation check_2a344d7569b3_22 x = .yes ∧ x.performed check_2a344d7569b3_22.office check_2a344d7569b3_22.matter = .no :=
  missing_iff _ _
example : tests check_2a344d7569b3_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第八条（节选）　县级以上人民政府文化主管部门负责本行政区域内非物质文化遗产的保护、保存工作。
直接负责事项
-/
def check_2bdfbe7f95fd_8 : Rule := ⟨.direct, "县级以上人民政府文化主管部门", "本行政区域内非物质文化遗产的保护、保存工作"⟩
theorem rule_2bdfbe7f95fd_8 (x : Record) :
    assess check_2bdfbe7f95fd_8 x = .missing ↔
      x.inScope check_2bdfbe7f95fd_8.office check_2bdfbe7f95fd_8.matter = .yes ∧
      allocation check_2bdfbe7f95fd_8 x = .yes ∧ x.performed check_2bdfbe7f95fd_8.office check_2bdfbe7f95fd_8.matter = .no :=
  missing_iff _ _
example : tests check_2bdfbe7f95fd_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第四十五条（节选）　城市管理部门负责对食品摊贩在确定的区域和时段经营进行监督管理。
直接负责事项
-/
def check_73230c315ebb_45 : Rule := ⟨.direct, "城市管理部门", "对食品摊贩在确定的区域和时段经营进行监督管理"⟩
theorem rule_73230c315ebb_45 (x : Record) :
    assess check_73230c315ebb_45 x = .missing ↔
      x.inScope check_73230c315ebb_45.office check_73230c315ebb_45.matter = .yes ∧
      allocation check_73230c315ebb_45 x = .yes ∧ x.performed check_73230c315ebb_45.office check_73230c315ebb_45.matter = .no :=
  missing_iff _ _
example : tests check_73230c315ebb_45 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第四条（节选）　省公安机关交通管理部门负责全省高速公路交通安全管理工作。
直接负责事项
-/
def check_b3ba3e7c2f82_4 : Rule := ⟨.direct, "省公安机关交通管理部门", "全省高速公路交通安全管理工作"⟩
theorem rule_b3ba3e7c2f82_4 (x : Record) :
    assess check_b3ba3e7c2f82_4 x = .missing ↔
      x.inScope check_b3ba3e7c2f82_4.office check_b3ba3e7c2f82_4.matter = .yes ∧
      allocation check_b3ba3e7c2f82_4 x = .yes ∧ x.performed check_b3ba3e7c2f82_4.office check_b3ba3e7c2f82_4.matter = .no :=
  missing_iff _ _
example : tests check_b3ba3e7c2f82_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第四十条（节选）　公安机关交通管理、市场监督管理等部门在各自职责范围内依法对清障施救服务进行监督管理。
职责分工事项
-/
def check_b3ba3e7c2f82_40 : Rule := ⟨.allocated, "公安机关交通管理、市场监督管理等部门", "依法对清障施救服务进行监督管理"⟩
theorem rule_b3ba3e7c2f82_40 (x : Record) :
    assess check_b3ba3e7c2f82_40 x = .missing ↔
      x.inScope check_b3ba3e7c2f82_40.office check_b3ba3e7c2f82_40.matter = .yes ∧
      allocation check_b3ba3e7c2f82_40 x = .yes ∧ x.performed check_b3ba3e7c2f82_40.office check_b3ba3e7c2f82_40.matter = .no :=
  missing_iff _ _
example : tests check_b3ba3e7c2f82_40 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
