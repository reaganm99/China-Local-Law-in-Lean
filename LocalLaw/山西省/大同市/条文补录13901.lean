import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第七条（节选）　由上次人民代表大会主席团召集。
指定主体实际经办的核对
-/
def check_5b8472ceeae1_7 : Rule :=
  ⟨"上次人民代表大会主席团", "上次人民代表大会主席团", "召集", .routine⟩
theorem rule_5b8472ceeae1_7 (e : Evidence) :
    completed check_5b8472ceeae1_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b8472ceeae1_7.scope = .yes ∧
    e.identity check_5b8472ceeae1_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b8472ceeae1_7.office check_5b8472ceeae1_7.task = .yes ∧
    e.recorded check_5b8472ceeae1_7.office check_5b8472ceeae1_7.task = .yes ∧ routeCheck check_5b8472ceeae1_7.route e = .yes :=
  completed_iff check_5b8472ceeae1_7 e
example : tests check_5b8472ceeae1_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第三十三条（节选）　代表资格审查委员会对代表资格的审查，主要是审查代表的当选是否符合法律规定。
指定主体实际经办的核对
-/
def check_5b8472ceeae1_33 : Rule :=
  ⟨"代表资格审查委员会", "代表资格审查委员会", "对代表资格的审查，主要是审查代表的当选是否符合法律规定", .routine⟩
theorem rule_5b8472ceeae1_33 (e : Evidence) :
    completed check_5b8472ceeae1_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b8472ceeae1_33.scope = .yes ∧
    e.identity check_5b8472ceeae1_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b8472ceeae1_33.office check_5b8472ceeae1_33.task = .yes ∧
    e.recorded check_5b8472ceeae1_33.office check_5b8472ceeae1_33.task = .yes ∧ routeCheck check_5b8472ceeae1_33.route e = .yes :=
  completed_iff check_5b8472ceeae1_33 e
example : tests check_5b8472ceeae1_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第二条（节选）　市人民代表大会常务委员会依法行使监督职权。
指定主体实际经办的核对
-/
def check_d204bd00ac2f_2 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "依法行使监督职权", .routine⟩
theorem rule_d204bd00ac2f_2 (e : Evidence) :
    completed check_d204bd00ac2f_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_d204bd00ac2f_2.scope = .yes ∧
    e.identity check_d204bd00ac2f_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d204bd00ac2f_2.office check_d204bd00ac2f_2.task = .yes ∧
    e.recorded check_d204bd00ac2f_2.office check_d204bd00ac2f_2.task = .yes ∧ routeCheck check_d204bd00ac2f_2.route e = .yes :=
  completed_iff check_d204bd00ac2f_2 e
example : tests check_d204bd00ac2f_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第四条（节选）　市人民代表大会常务委员会对市人民政府、市中级人民法院和市人民检察院的工作实施监督，促进依法行政、公正司法。
指定主体实际经办的核对
-/
def check_d204bd00ac2f_4 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对市人民政府、市中级人民法院和市人民检察院的工作实施监督，促进依法行政、公正司法", .routine⟩
theorem rule_d204bd00ac2f_4 (e : Evidence) :
    completed check_d204bd00ac2f_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_d204bd00ac2f_4.scope = .yes ∧
    e.identity check_d204bd00ac2f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d204bd00ac2f_4.office check_d204bd00ac2f_4.task = .yes ∧
    e.recorded check_d204bd00ac2f_4.office check_d204bd00ac2f_4.task = .yes ∧ routeCheck check_d204bd00ac2f_4.route e = .yes :=
  completed_iff check_d204bd00ac2f_4 e
example : tests check_d204bd00ac2f_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第四条（节选）　常务委员会审议议案、决定事项，实行民主集中制原则。
指定主体实际经办的核对
-/
def check_37b178b023ed_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定事项，实行民主集中制原则", .routine⟩
theorem rule_37b178b023ed_4 (e : Evidence) :
    completed check_37b178b023ed_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_37b178b023ed_4.scope = .yes ∧
    e.identity check_37b178b023ed_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_37b178b023ed_4.office check_37b178b023ed_4.task = .yes ∧
    e.recorded check_37b178b023ed_4.office check_37b178b023ed_4.task = .yes ∧ routeCheck check_37b178b023ed_4.route e = .yes :=
  completed_iff check_37b178b023ed_4 e
example : tests check_37b178b023ed_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第四条（节选）　代表大会审议议案、决定事项，实行民主集中制原则。
指定主体实际经办的核对
-/
def check_c1021ec9d121_4 : Rule :=
  ⟨"代表大会", "代表大会", "审议议案、决定事项，实行民主集中制原则", .routine⟩
theorem rule_c1021ec9d121_4 (e : Evidence) :
    completed check_c1021ec9d121_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1021ec9d121_4.scope = .yes ∧
    e.identity check_c1021ec9d121_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1021ec9d121_4.office check_c1021ec9d121_4.task = .yes ∧
    e.recorded check_c1021ec9d121_4.office check_c1021ec9d121_4.task = .yes ∧ routeCheck check_c1021ec9d121_4.route e = .yes :=
  completed_iff check_c1021ec9d121_4 e
example : tests check_c1021ec9d121_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第十九条（节选）　未列入本次大会会议议程的代表议案，由大会主席团交市人民代表大会常务委员会或者市人民代表大会有关专门委员会在大会闭会后审议办理。
指定主体实际经办的核对
-/
def check_d7a4c312e6e7_19 : Rule :=
  ⟨"未列入本次大会会议议程的代表议案，由", "大会主席团交市人民代表大会常务委员会或者市人民代表大会有关专门委员会", "在大会闭会后审议办理", .routine⟩
theorem rule_d7a4c312e6e7_19 (e : Evidence) :
    completed check_d7a4c312e6e7_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_d7a4c312e6e7_19.scope = .yes ∧
    e.identity check_d7a4c312e6e7_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d7a4c312e6e7_19.office check_d7a4c312e6e7_19.task = .yes ∧
    e.recorded check_d7a4c312e6e7_19.office check_d7a4c312e6e7_19.task = .yes ∧ routeCheck check_d7a4c312e6e7_19.route e = .yes :=
  completed_iff check_d7a4c312e6e7_19 e
example : tests check_d7a4c312e6e7_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第五条（节选）　市、县（区）人力资源社会保障行政部门依法监督集体合同的履行。
指定主体实际经办的核对
-/
def check_2c095083ca06_5 : Rule :=
  ⟨"市、县（区）人力资源社会保障行政部门", "市、县（区）人力资源社会保障行政部门", "依法监督集体合同的履行", .routine⟩
theorem rule_2c095083ca06_5 (e : Evidence) :
    completed check_2c095083ca06_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2c095083ca06_5.scope = .yes ∧
    e.identity check_2c095083ca06_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2c095083ca06_5.office check_2c095083ca06_5.task = .yes ∧
    e.recorded check_2c095083ca06_5.office check_2c095083ca06_5.task = .yes ∧ routeCheck check_2c095083ca06_5.route e = .yes :=
  completed_iff check_2c095083ca06_5 e
example : tests check_2c095083ca06_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第四十六条（节选）　市人民代表大会常务委员会对地方性法规的解释同地方性法规具有同等效力。
指定主体实际经办的核对
-/
def check_96651660d287_46 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对地方性法规的解释同地方性法规具有同等效力", .routine⟩
theorem rule_96651660d287_46 (e : Evidence) :
    completed check_96651660d287_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_96651660d287_46.scope = .yes ∧
    e.identity check_96651660d287_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_96651660d287_46.office check_96651660d287_46.task = .yes ∧
    e.recorded check_96651660d287_46.office check_96651660d287_46.task = .yes ∧ routeCheck check_96651660d287_46.route e = .yes :=
  completed_iff check_96651660d287_46 e
example : tests check_96651660d287_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第三条（节选）　市热电联产集中供热单位负责所属供热区域内的城市供热、公共供热设施的维护和管理。
指定主体实际经办的核对
-/
def check_972a537b5bc5_3 : Rule :=
  ⟨"市热电联产集中供热单位", "市热电联产集中供热单位", "负责所属供热区域内的城市供热、公共供热设施的维护和管理", .routine⟩
theorem rule_972a537b5bc5_3 (e : Evidence) :
    completed check_972a537b5bc5_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_972a537b5bc5_3.scope = .yes ∧
    e.identity check_972a537b5bc5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_972a537b5bc5_3.office check_972a537b5bc5_3.task = .yes ∧
    e.recorded check_972a537b5bc5_3.office check_972a537b5bc5_3.task = .yes ∧ routeCheck check_972a537b5bc5_3.route e = .yes :=
  completed_iff check_972a537b5bc5_3 e
example : tests check_972a537b5bc5_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第十二条（节选）　市城市节约用水行政主管部门根据城市年度用水计划，结合行业综合用水定额，下达用水单位节约用水的年、季、月度的用水计划，并定期考核。
指定主体实际经办的核对
-/
def check_f0669015943f_12 : Rule :=
  ⟨"市城市节约用水行政主管部门", "市城市节约用水行政主管部门", "根据城市年度用水计划，结合行业综合用水定额，下达用水单位节约用水的年、季、月度的用水计划，并定期考核", .routine⟩
theorem rule_f0669015943f_12 (e : Evidence) :
    completed check_f0669015943f_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_f0669015943f_12.scope = .yes ∧
    e.identity check_f0669015943f_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f0669015943f_12.office check_f0669015943f_12.task = .yes ∧
    e.recorded check_f0669015943f_12.office check_f0669015943f_12.task = .yes ∧ routeCheck check_f0669015943f_12.route e = .yes :=
  completed_iff check_f0669015943f_12 e
example : tests check_f0669015943f_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第六条（节选）　市人民政府生态环境主管部门对大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_6937638dab03_6 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对大气污染防治实施统一监督管理", .routine⟩
theorem rule_6937638dab03_6 (e : Evidence) :
    completed check_6937638dab03_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6937638dab03_6.scope = .yes ∧
    e.identity check_6937638dab03_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6937638dab03_6.office check_6937638dab03_6.task = .yes ∧
    e.recorded check_6937638dab03_6.office check_6937638dab03_6.task = .yes ∧ routeCheck check_6937638dab03_6.route e = .yes :=
  completed_iff check_6937638dab03_6 e
example : tests check_6937638dab03_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第十七条（节选）　市、县（区）人民政府有关部门和社会组织对公民参加慈善公益、志愿服务、文明行为宣传教育等活动予以记录，并作为表彰奖励的依据。
指定主体实际经办的核对
-/
def check_bfb042dda410_17 : Rule :=
  ⟨"市、县（区）人民政府有关部门和社会组织", "市、县（区）人民政府有关部门和社会组织", "对公民参加慈善公益、志愿服务、文明行为宣传教育等活动予以记录，并作为表彰奖励的依据", .routine⟩
theorem rule_bfb042dda410_17 (e : Evidence) :
    completed check_bfb042dda410_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_bfb042dda410_17.scope = .yes ∧
    e.identity check_bfb042dda410_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bfb042dda410_17.office check_bfb042dda410_17.task = .yes ∧
    e.recorded check_bfb042dda410_17.office check_bfb042dda410_17.task = .yes ∧ routeCheck check_bfb042dda410_17.route e = .yes :=
  completed_iff check_bfb042dda410_17 e
example : tests check_bfb042dda410_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第七条（节选）　具有管理公共事务职能的组织依照法律、法规的授权，取得行政执法主体资格。
指定主体实际经办的核对
-/
def check_5fe93e8bc769_7 : Rule :=
  ⟨"具有管理公共事务职能的组织", "具有管理公共事务职能的组织", "依照法律、法规的授权，取得行政执法主体资格", .routine⟩
theorem rule_5fe93e8bc769_7 (e : Evidence) :
    completed check_5fe93e8bc769_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fe93e8bc769_7.scope = .yes ∧
    e.identity check_5fe93e8bc769_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fe93e8bc769_7.office check_5fe93e8bc769_7.task = .yes ∧
    e.recorded check_5fe93e8bc769_7.office check_5fe93e8bc769_7.task = .yes ∧ routeCheck check_5fe93e8bc769_7.route e = .yes :=
  completed_iff check_5fe93e8bc769_7 e
example : tests check_5fe93e8bc769_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第三十五条（节选）　市、县（区）人民政府对本行政区域内所属行政执法机关的执法责任制工作实施层级监督和考核评议。
指定主体实际经办的核对
-/
def check_5fe93e8bc769_35 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "对本行政区域内所属行政执法机关的执法责任制工作实施层级监督和考核评议", .routine⟩
theorem rule_5fe93e8bc769_35 (e : Evidence) :
    completed check_5fe93e8bc769_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fe93e8bc769_35.scope = .yes ∧
    e.identity check_5fe93e8bc769_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fe93e8bc769_35.office check_5fe93e8bc769_35.task = .yes ∧
    e.recorded check_5fe93e8bc769_35.office check_5fe93e8bc769_35.task = .yes ∧ routeCheck check_5fe93e8bc769_35.route e = .yes :=
  completed_iff check_5fe93e8bc769_35 e
example : tests check_5fe93e8bc769_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
