import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第四条（节选）　乡镇人民政府、街道办事处按照规定的职责做好相关的义务教育实施工作。
指定主体实际经办的核对
-/
def check_605d6b3b40ef_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "按照规定的职责做好相关的义务教育实施工作", .routine⟩
theorem rule_605d6b3b40ef_4 (e : Evidence) :
    completed check_605d6b3b40ef_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_605d6b3b40ef_4.scope = .yes ∧
    e.identity check_605d6b3b40ef_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_605d6b3b40ef_4.office check_605d6b3b40ef_4.task = .yes ∧
    e.recorded check_605d6b3b40ef_4.office check_605d6b3b40ef_4.task = .yes ∧ routeCheck check_605d6b3b40ef_4.route e = .yes :=
  completed_iff check_605d6b3b40ef_4 e
example : tests check_605d6b3b40ef_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第十条（节选）　适龄儿童、少年入学,由其父母或者其他法定监护人持本人及儿童、少年的户籍证明,到县级人民政府教育行政部门公布的学区对应学校办理入学手续。
指定主体实际经办的核对
-/
def check_605d6b3b40ef_10 : Rule :=
  ⟨"适龄儿童、少年入学,由", "其父母或者其他法定监护人持本人及儿童、少年的户籍证明,到县级人民政府教育行政部门", "公布的学区对应学校办理入学手续", .routine⟩
theorem rule_605d6b3b40ef_10 (e : Evidence) :
    completed check_605d6b3b40ef_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_605d6b3b40ef_10.scope = .yes ∧
    e.identity check_605d6b3b40ef_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_605d6b3b40ef_10.office check_605d6b3b40ef_10.task = .yes ∧
    e.recorded check_605d6b3b40ef_10.office check_605d6b3b40ef_10.task = .yes ∧ routeCheck check_605d6b3b40ef_10.route e = .yes :=
  completed_iff check_605d6b3b40ef_10 e
example : tests check_605d6b3b40ef_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第九条（节选）　省、设区的市、自治州的人民代表大会常务委员会主持本级人民代表大会代表的选举，指导本行政区域内县级以下人民代表大会代表的选举工作，并可设立选举指导机构，负责办理选举事宜。
指定主体实际经办的核对
-/
def check_9dd5f7b353fc_9 : Rule :=
  ⟨"省、设区的市、自治州的人民代表大会常务委员会", "省、设区的市、自治州的人民代表大会常务委员会", "主持本级人民代表大会代表的选举，指导本行政区域内县级以下人民代表大会代表的选举工作，并可设立选举指导机构，负责办理选举事宜", .routine⟩
theorem rule_9dd5f7b353fc_9 (e : Evidence) :
    completed check_9dd5f7b353fc_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_9dd5f7b353fc_9.scope = .yes ∧
    e.identity check_9dd5f7b353fc_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9dd5f7b353fc_9.office check_9dd5f7b353fc_9.task = .yes ∧
    e.recorded check_9dd5f7b353fc_9.office check_9dd5f7b353fc_9.task = .yes ∧ routeCheck check_9dd5f7b353fc_9.route e = .yes :=
  completed_iff check_9dd5f7b353fc_9 e
example : tests check_9dd5f7b353fc_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第三十六条（节选）　农民专业合作社依法享受各级人民政府关于农业农村发展的其他扶持和优惠政策。
指定主体实际经办的核对
-/
def check_9c84d3cee64d_36 : Rule :=
  ⟨"农民专业合作社", "农民专业合作社", "依法享受各级人民政府关于农业农村发展的其他扶持和优惠政策", .routine⟩
theorem rule_9c84d3cee64d_36 (e : Evidence) :
    completed check_9c84d3cee64d_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c84d3cee64d_36.scope = .yes ∧
    e.identity check_9c84d3cee64d_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c84d3cee64d_36.office check_9c84d3cee64d_36.task = .yes ∧
    e.recorded check_9c84d3cee64d_36.office check_9c84d3cee64d_36.task = .yes ∧ routeCheck check_9c84d3cee64d_36.route e = .yes :=
  completed_iff check_9c84d3cee64d_36 e
example : tests check_9c84d3cee64d_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第三条（节选）　常务委员会在本行政区域内保证宪法、法律、法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威。
指定主体实际经办的核对
-/
def check_c8f68368cb0a_3 : Rule :=
  ⟨"常务委员会", "常务委员会", "在本行政区域内保证宪法、法律、法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威", .routine⟩
theorem rule_c8f68368cb0a_3 (e : Evidence) :
    completed check_c8f68368cb0a_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_c8f68368cb0a_3.scope = .yes ∧
    e.identity check_c8f68368cb0a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c8f68368cb0a_3.office check_c8f68368cb0a_3.task = .yes ∧
    e.recorded check_c8f68368cb0a_3.office check_c8f68368cb0a_3.task = .yes ∧ routeCheck check_c8f68368cb0a_3.route e = .yes :=
  completed_iff check_c8f68368cb0a_3 e
example : tests check_c8f68368cb0a_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第六条（节选）　常务委员会按照民主集中制的原则，集体行使监督职权。
指定主体实际经办的核对
-/
def check_c8f68368cb0a_6 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照民主集中制的原则，集体行使监督职权", .routine⟩
theorem rule_c8f68368cb0a_6 (e : Evidence) :
    completed check_c8f68368cb0a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_c8f68368cb0a_6.scope = .yes ∧
    e.identity check_c8f68368cb0a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c8f68368cb0a_6.office check_c8f68368cb0a_6.task = .yes ∧
    e.recorded check_c8f68368cb0a_6.office check_c8f68368cb0a_6.task = .yes ∧ routeCheck check_c8f68368cb0a_6.route e = .yes :=
  completed_iff check_c8f68368cb0a_6 e
example : tests check_c8f68368cb0a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四十六条（节选）　常务委员会按照监督工作计划对有关法律、法规或者相关法律制度实施情况组织执法检查。
指定主体实际经办的核对
-/
def check_c8f68368cb0a_46 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照监督工作计划对有关法律、法规或者相关法律制度实施情况组织执法检查", .routine⟩
theorem rule_c8f68368cb0a_46 (e : Evidence) :
    completed check_c8f68368cb0a_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_c8f68368cb0a_46.scope = .yes ∧
    e.identity check_c8f68368cb0a_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c8f68368cb0a_46.office check_c8f68368cb0a_46.task = .yes ∧
    e.recorded check_c8f68368cb0a_46.office check_c8f68368cb0a_46.task = .yes ∧ routeCheck check_c8f68368cb0a_46.route e = .yes :=
  completed_iff check_c8f68368cb0a_46 e
example : tests check_c8f68368cb0a_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第十七条（节选）　上级人民政府对下级人民政府耕地保护责任目标落实情况进行考核。
指定主体实际经办的核对
-/
def check_151546df6503_17 : Rule :=
  ⟨"上级人民政府", "上级人民政府", "对下级人民政府耕地保护责任目标落实情况进行考核", .routine⟩
theorem rule_151546df6503_17 (e : Evidence) :
    completed check_151546df6503_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_151546df6503_17.scope = .yes ∧
    e.identity check_151546df6503_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_151546df6503_17.office check_151546df6503_17.task = .yes ∧
    e.recorded check_151546df6503_17.office check_151546df6503_17.task = .yes ∧ routeCheck check_151546df6503_17.route e = .yes :=
  completed_iff check_151546df6503_17 e
example : tests check_151546df6503_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第四条（节选）　各级人民政府的民政部门对实施《中华人民共和国城市居民委员会组织法》和本办法负有督促检查的职责。
指定主体实际经办的核对
-/
def check_28a1b24ab163_4 : Rule :=
  ⟨"各级人民政府的民政部门", "各级人民政府的民政部门", "对实施《中华人民共和国城市居民委员会组织法》和本办法负有督促检查的职责", .routine⟩
theorem rule_28a1b24ab163_4 (e : Evidence) :
    completed check_28a1b24ab163_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_28a1b24ab163_4.scope = .yes ∧
    e.identity check_28a1b24ab163_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_28a1b24ab163_4.office check_28a1b24ab163_4.task = .yes ∧
    e.recorded check_28a1b24ab163_4.office check_28a1b24ab163_4.task = .yes ∧ routeCheck check_28a1b24ab163_4.route e = .yes :=
  completed_iff check_28a1b24ab163_4 e
example : tests check_28a1b24ab163_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三十二条（节选）　地方各级人民政府对贯彻《教师法》及本实施办法的先进个人和先进集体进行表彰奖励。
指定主体实际经办的核对
-/
def check_76e25cb8a3bc_32 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "对贯彻《教师法》及本实施办法的先进个人和先进集体进行表彰奖励", .routine⟩
theorem rule_76e25cb8a3bc_32 (e : Evidence) :
    completed check_76e25cb8a3bc_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_76e25cb8a3bc_32.scope = .yes ∧
    e.identity check_76e25cb8a3bc_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_76e25cb8a3bc_32.office check_76e25cb8a3bc_32.task = .yes ∧
    e.recorded check_76e25cb8a3bc_32.office check_76e25cb8a3bc_32.task = .yes ∧ routeCheck check_76e25cb8a3bc_32.route e = .yes :=
  completed_iff check_76e25cb8a3bc_32 e
example : tests check_76e25cb8a3bc_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第三十一条（节选）　民办学校在水、电、气等公用事业性收费方面，执行与同类公办学校同等的价格政策。
指定主体实际经办的核对
-/
def check_2d6dc5288e99_31 : Rule :=
  ⟨"民办学校", "民办学校", "在水、电、气等公用事业性收费方面，执行与同类公办学校同等的价格政策", .routine⟩
theorem rule_2d6dc5288e99_31 (e : Evidence) :
    completed check_2d6dc5288e99_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_2d6dc5288e99_31.scope = .yes ∧
    e.identity check_2d6dc5288e99_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2d6dc5288e99_31.office check_2d6dc5288e99_31.task = .yes ∧
    e.recorded check_2d6dc5288e99_31.office check_2d6dc5288e99_31.task = .yes ∧ routeCheck check_2d6dc5288e99_31.route e = .yes :=
  completed_iff check_2d6dc5288e99_31 e
example : tests check_2d6dc5288e99_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第五条（节选）　县级以上地方人民政府根据当地社会经济发展的需要所建设的地方气象事业项目，其投资主要由本级财政承担。
指定主体实际经办的核对
-/
def check_d23a15aa40df_5 : Rule :=
  ⟨"县级以上地方人民政府根据当地社会经济发展的需要所建设的地方气象事业项目，其投资主要由", "本级财政", "承担", .routine⟩
theorem rule_d23a15aa40df_5 (e : Evidence) :
    completed check_d23a15aa40df_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_d23a15aa40df_5.scope = .yes ∧
    e.identity check_d23a15aa40df_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d23a15aa40df_5.office check_d23a15aa40df_5.task = .yes ∧
    e.recorded check_d23a15aa40df_5.office check_d23a15aa40df_5.task = .yes ∧ routeCheck check_d23a15aa40df_5.route e = .yes :=
  completed_iff check_d23a15aa40df_5 e
example : tests check_d23a15aa40df_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第十条（节选）　编制流域和区域水资源综合规划所需经费列入有关部门预算，由同级财政予以保障。
指定主体实际经办的核对
-/
def check_86573cdf3649_10 : Rule :=
  ⟨"编制流域和区域水资源综合规划所需经费列入有关部门预算，由", "同级财政", "予以保障", .routine⟩
theorem rule_86573cdf3649_10 (e : Evidence) :
    completed check_86573cdf3649_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_86573cdf3649_10.scope = .yes ∧
    e.identity check_86573cdf3649_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_86573cdf3649_10.office check_86573cdf3649_10.task = .yes ∧
    e.recorded check_86573cdf3649_10.office check_86573cdf3649_10.task = .yes ∧ routeCheck check_86573cdf3649_10.route e = .yes :=
  completed_iff check_86573cdf3649_10 e
example : tests check_86573cdf3649_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第五条（节选）　跨行政区域的世界遗产，由世界遗产所在行政区域人民政府共同的上一级人民政府协调保护管理工作。
指定主体共同办理的核对
-/
def check_bd567fc22f64_5 : Rule :=
  ⟨"跨行政区域的世界遗产，由", "世界遗产所在行政区域人民政府", "共同的上一级人民政府协调保护管理工作", .coordination⟩
theorem rule_bd567fc22f64_5 (e : Evidence) :
    completed check_bd567fc22f64_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_bd567fc22f64_5.scope = .yes ∧
    e.identity check_bd567fc22f64_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bd567fc22f64_5.office check_bd567fc22f64_5.task = .yes ∧
    e.recorded check_bd567fc22f64_5.office check_bd567fc22f64_5.task = .yes ∧ routeCheck check_bd567fc22f64_5.route e = .yes :=
  completed_iff check_bd567fc22f64_5 e
example : tests check_bd567fc22f64_5 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第二条（节选）　主席团对乡、民族乡、镇人民代表大会负责并报告工作。
指定主体实际经办的核对
-/
def check_f551fca05c1d_2 : Rule :=
  ⟨"主席团", "主席团", "对乡、民族乡、镇人民代表大会负责并报告工作", .routine⟩
theorem rule_f551fca05c1d_2 (e : Evidence) :
    completed check_f551fca05c1d_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_f551fca05c1d_2.scope = .yes ∧
    e.identity check_f551fca05c1d_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f551fca05c1d_2.office check_f551fca05c1d_2.task = .yes ∧
    e.recorded check_f551fca05c1d_2.office check_f551fca05c1d_2.task = .yes ∧ routeCheck check_f551fca05c1d_2.route e = .yes :=
  completed_iff check_f551fca05c1d_2 e
example : tests check_f551fca05c1d_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第九条（节选）　省人民代表大会常务委员会对设区的市和自治州的人民代表大会及其常务委员会协同制定地方性法规给予指导。
指定主体实际经办的核对
-/
def check_1760ab9b4aa8_9 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "对设区的市和自治州的人民代表大会及其常务委员会协同制定地方性法规给予指导", .routine⟩
theorem rule_1760ab9b4aa8_9 (e : Evidence) :
    completed check_1760ab9b4aa8_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_1760ab9b4aa8_9.scope = .yes ∧
    e.identity check_1760ab9b4aa8_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1760ab9b4aa8_9.office check_1760ab9b4aa8_9.task = .yes ∧
    e.recorded check_1760ab9b4aa8_9.office check_1760ab9b4aa8_9.task = .yes ∧ routeCheck check_1760ab9b4aa8_9.route e = .yes :=
  completed_iff check_1760ab9b4aa8_9 e
example : tests check_1760ab9b4aa8_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第六十三条（节选）　省人民代表大会常务委员会审议报请批准的地方性法规，一般经一次常务委员会会议审议即交付表决。
指定主体实际经办的核对
-/
def check_1760ab9b4aa8_63 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "审议报请批准的地方性法规，一般经一次常务委员会会议审议即交付表决", .routine⟩
theorem rule_1760ab9b4aa8_63 (e : Evidence) :
    completed check_1760ab9b4aa8_63 e = true ↔ e.sameMatter = true ∧ e.conditions check_1760ab9b4aa8_63.scope = .yes ∧
    e.identity check_1760ab9b4aa8_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1760ab9b4aa8_63.office check_1760ab9b4aa8_63.task = .yes ∧
    e.recorded check_1760ab9b4aa8_63.office check_1760ab9b4aa8_63.task = .yes ∧ routeCheck check_1760ab9b4aa8_63.route e = .yes :=
  completed_iff check_1760ab9b4aa8_63 e
example : tests check_1760ab9b4aa8_63 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第十八条（节选）　省人民政府企业技术创新主管部门对省级产业技术研究与开发专项资金资助的企业技术创新项目，实行合同管理。
指定主体实际经办的核对
-/
def check_6672fb9fa0a5_18 : Rule :=
  ⟨"省人民政府企业技术创新主管部门", "省人民政府企业技术创新主管部门", "对省级产业技术研究与开发专项资金资助的企业技术创新项目，实行合同管理", .routine⟩
theorem rule_6672fb9fa0a5_18 (e : Evidence) :
    completed check_6672fb9fa0a5_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_6672fb9fa0a5_18.scope = .yes ∧
    e.identity check_6672fb9fa0a5_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6672fb9fa0a5_18.office check_6672fb9fa0a5_18.task = .yes ∧
    e.recorded check_6672fb9fa0a5_18.office check_6672fb9fa0a5_18.task = .yes ∧ routeCheck check_6672fb9fa0a5_18.route e = .yes :=
  completed_iff check_6672fb9fa0a5_18 e
example : tests check_6672fb9fa0a5_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第五条（节选）　乡(镇)人民政府和城市街道办事处组织开展本区域内的全民健身活动。
指定主体实际经办的核对
-/
def check_b9927828a38e_5 : Rule :=
  ⟨"乡(镇)人民政府和城市街道办事处", "乡(镇)人民政府和城市街道办事处", "组织开展本区域内的全民健身活动", .routine⟩
theorem rule_b9927828a38e_5 (e : Evidence) :
    completed check_b9927828a38e_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_b9927828a38e_5.scope = .yes ∧
    e.identity check_b9927828a38e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b9927828a38e_5.office check_b9927828a38e_5.task = .yes ∧
    e.recorded check_b9927828a38e_5.office check_b9927828a38e_5.task = .yes ∧ routeCheck check_b9927828a38e_5.route e = .yes :=
  completed_iff check_b9927828a38e_5 e
example : tests check_b9927828a38e_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第十九条（节选）　推动公共图书馆、文化馆、博物馆、美术馆、科技馆等公共文化设施管理单位根据功能定位建立健全法人治理结构，吸收有关方面代表、专业人士和公众参与管理。
指定主体实际经办的核对
-/
def check_82476df2b9e5_19 : Rule :=
  ⟨"推动公共图书馆、文化馆、博物馆、美术馆、科技馆等公共文化设施管理单位", "推动公共图书馆、文化馆、博物馆、美术馆、科技馆等公共文化设施管理单位", "根据功能定位建立健全法人治理结构，吸收有关方面代表、专业人士和公众参与管理", .routine⟩
theorem rule_82476df2b9e5_19 (e : Evidence) :
    completed check_82476df2b9e5_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_82476df2b9e5_19.scope = .yes ∧
    e.identity check_82476df2b9e5_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_82476df2b9e5_19.office check_82476df2b9e5_19.task = .yes ∧
    e.recorded check_82476df2b9e5_19.office check_82476df2b9e5_19.task = .yes ∧ routeCheck check_82476df2b9e5_19.route e = .yes :=
  completed_iff check_82476df2b9e5_19 e
example : tests check_82476df2b9e5_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第四条（节选）　农村集体经济组织在遵守法律的前提下，有独立进行经济活动的自主权，自主决定经营管理的重大问题，享有与其他市场主体平等的法律地位。
指定主体实际经办的核对
-/
def check_54a20cbc41e7_4 : Rule :=
  ⟨"农村集体经济组织", "农村集体经济组织", "在遵守法律的前提下，有独立进行经济活动的自主权，自主决定经营管理的重大问题，享有与其他市场主体平等的法律地位", .routine⟩
theorem rule_54a20cbc41e7_4 (e : Evidence) :
    completed check_54a20cbc41e7_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_54a20cbc41e7_4.scope = .yes ∧
    e.identity check_54a20cbc41e7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_54a20cbc41e7_4.office check_54a20cbc41e7_4.task = .yes ∧
    e.recorded check_54a20cbc41e7_4.office check_54a20cbc41e7_4.task = .yes ∧ routeCheck check_54a20cbc41e7_4.route e = .yes :=
  completed_iff check_54a20cbc41e7_4 e
example : tests check_54a20cbc41e7_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第四十条（节选）　农村集体经济组织依法享受国家规定的对农业生产、加工、流通、服务等方面的税收优惠。
指定主体实际经办的核对
-/
def check_54a20cbc41e7_40 : Rule :=
  ⟨"农村集体经济组织", "农村集体经济组织", "依法享受国家规定的对农业生产、加工、流通、服务等方面的税收优惠", .routine⟩
theorem rule_54a20cbc41e7_40 (e : Evidence) :
    completed check_54a20cbc41e7_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_54a20cbc41e7_40.scope = .yes ∧
    e.identity check_54a20cbc41e7_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_54a20cbc41e7_40.office check_54a20cbc41e7_40.task = .yes ∧
    e.recorded check_54a20cbc41e7_40.office check_54a20cbc41e7_40.task = .yes ∧ routeCheck check_54a20cbc41e7_40.route e = .yes :=
  completed_iff check_54a20cbc41e7_40 e
example : tests check_54a20cbc41e7_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第七条（节选）　嘉陵江流域地方人民政府生态环境主管部门对本行政区域内生态环境保护实施统一监督管理。
指定主体实际经办的核对
-/
def check_2776517efd7d_7 : Rule :=
  ⟨"嘉陵江流域地方人民政府生态环境主管部门", "嘉陵江流域地方人民政府生态环境主管部门", "对本行政区域内生态环境保护实施统一监督管理", .routine⟩
theorem rule_2776517efd7d_7 (e : Evidence) :
    completed check_2776517efd7d_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_2776517efd7d_7.scope = .yes ∧
    e.identity check_2776517efd7d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2776517efd7d_7.office check_2776517efd7d_7.task = .yes ∧
    e.recorded check_2776517efd7d_7.office check_2776517efd7d_7.task = .yes ∧ routeCheck check_2776517efd7d_7.route e = .yes :=
  completed_iff check_2776517efd7d_7 e
example : tests check_2776517efd7d_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第五条（节选）　市、州、县（市、区）人民政府发展计划部门依法对本行政区域内的招标投标活动进行指导和协调。
指定主体实际经办的核对
-/
def check_14484e8f536d_5 : Rule :=
  ⟨"市、州、县（市、区）人民政府发展计划部门", "市、州、县（市、区）人民政府发展计划部门", "依法对本行政区域内的招标投标活动进行指导和协调", .routine⟩
theorem rule_14484e8f536d_5 (e : Evidence) :
    completed check_14484e8f536d_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_14484e8f536d_5.scope = .yes ∧
    e.identity check_14484e8f536d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14484e8f536d_5.office check_14484e8f536d_5.task = .yes ∧
    e.recorded check_14484e8f536d_5.office check_14484e8f536d_5.task = .yes ∧ routeCheck check_14484e8f536d_5.route e = .yes :=
  completed_iff check_14484e8f536d_5 e
example : tests check_14484e8f536d_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第三十五条（节选）　招标投标活动的行政监督，按照项目的隶属关系分别由省、市、州、县（市、区）有关行政主管部门分级进行。
指定主体实际经办的核对
-/
def check_14484e8f536d_35 : Rule :=
  ⟨"招标投标活动的行政监督，按照项目的隶属关系分别由", "省、市、州、县（市、区）有关行政主管部门", "分级进行", .routine⟩
theorem rule_14484e8f536d_35 (e : Evidence) :
    completed check_14484e8f536d_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_14484e8f536d_35.scope = .yes ∧
    e.identity check_14484e8f536d_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14484e8f536d_35.office check_14484e8f536d_35.task = .yes ∧
    e.recorded check_14484e8f536d_35.office check_14484e8f536d_35.task = .yes ∧ routeCheck check_14484e8f536d_35.route e = .yes :=
  completed_iff check_14484e8f536d_35 e
example : tests check_14484e8f536d_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第五条（节选）　省、市（州）人民政府生态环境主管部门对本行政区域土壤污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_bc2c28dcaf05_5 : Rule :=
  ⟨"省、市（州）人民政府生态环境主管部门", "省、市（州）人民政府生态环境主管部门", "对本行政区域土壤污染防治工作实施统一监督管理", .routine⟩
theorem rule_bc2c28dcaf05_5 (e : Evidence) :
    completed check_bc2c28dcaf05_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc2c28dcaf05_5.scope = .yes ∧
    e.identity check_bc2c28dcaf05_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc2c28dcaf05_5.office check_bc2c28dcaf05_5.task = .yes ∧
    e.recorded check_bc2c28dcaf05_5.office check_bc2c28dcaf05_5.task = .yes ∧ routeCheck check_bc2c28dcaf05_5.route e = .yes :=
  completed_iff check_bc2c28dcaf05_5 e
example : tests check_bc2c28dcaf05_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第二十九条（节选）　省地质矿产行政主管部门根据地质环境监测资料，发布全省地质环境和地质灾害公报。
指定主体实际经办的核对
-/
def check_875e9e82cd67_29 : Rule :=
  ⟨"省地质矿产行政主管部门", "省地质矿产行政主管部门", "根据地质环境监测资料，发布全省地质环境和地质灾害公报", .routine⟩
theorem rule_875e9e82cd67_29 (e : Evidence) :
    completed check_875e9e82cd67_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_875e9e82cd67_29.scope = .yes ∧
    e.identity check_875e9e82cd67_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_875e9e82cd67_29.office check_875e9e82cd67_29.task = .yes ∧
    e.recorded check_875e9e82cd67_29.office check_875e9e82cd67_29.task = .yes ∧ routeCheck check_875e9e82cd67_29.route e = .yes :=
  completed_iff check_875e9e82cd67_29 e
example : tests check_875e9e82cd67_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第五十七条（节选）　上级人民政府及其城乡环境综合治理主管部门对下级人民政府及其城乡环境综合治理主管部门的城乡环境综合治理工作进行监督检查。
指定主体实际经办的核对
-/
def check_3b3cf57934b0_57 : Rule :=
  ⟨"上级人民政府及其城乡环境综合治理主管部门", "上级人民政府及其城乡环境综合治理主管部门", "对下级人民政府及其城乡环境综合治理主管部门的城乡环境综合治理工作进行监督检查", .routine⟩
theorem rule_3b3cf57934b0_57 (e : Evidence) :
    completed check_3b3cf57934b0_57 e = true ↔ e.sameMatter = true ∧ e.conditions check_3b3cf57934b0_57.scope = .yes ∧
    e.identity check_3b3cf57934b0_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3b3cf57934b0_57.office check_3b3cf57934b0_57.task = .yes ∧
    e.recorded check_3b3cf57934b0_57.office check_3b3cf57934b0_57.task = .yes ∧ routeCheck check_3b3cf57934b0_57.route e = .yes :=
  completed_iff check_3b3cf57934b0_57 e
example : tests check_3b3cf57934b0_57 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第五十条（节选）　辖有社区的乡、民族乡、镇人民政府，在居民委员会选举中履行本条例规定的由街道办事处履行的职责。
指定主体实际经办的核对
-/
def check_460ad363fe79_50 : Rule :=
  ⟨"辖有社区的乡、民族乡、镇人民政府，在居民委员会选举中履行本条例规定的由", "街道办事处", "履行的职责", .routine⟩
theorem rule_460ad363fe79_50 (e : Evidence) :
    completed check_460ad363fe79_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_460ad363fe79_50.scope = .yes ∧
    e.identity check_460ad363fe79_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_460ad363fe79_50.office check_460ad363fe79_50.task = .yes ∧
    e.recorded check_460ad363fe79_50.office check_460ad363fe79_50.task = .yes ∧ routeCheck check_460ad363fe79_50.route e = .yes :=
  completed_iff check_460ad363fe79_50 e
example : tests check_460ad363fe79_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第二十九条（节选）　设区的市（自治州）人民政府司法行政部门对基层法律服务所、基层法律服务工作者进行年度考核。
指定主体实际经办的核对
-/
def check_fa60f12b1b44_29 : Rule :=
  ⟨"设区的市（自治州）人民政府司法行政部门", "设区的市（自治州）人民政府司法行政部门", "对基层法律服务所、基层法律服务工作者进行年度考核", .routine⟩
theorem rule_fa60f12b1b44_29 (e : Evidence) :
    completed check_fa60f12b1b44_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa60f12b1b44_29.scope = .yes ∧
    e.identity check_fa60f12b1b44_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa60f12b1b44_29.office check_fa60f12b1b44_29.task = .yes ∧
    e.recorded check_fa60f12b1b44_29.office check_fa60f12b1b44_29.task = .yes ∧ routeCheck check_fa60f12b1b44_29.route e = .yes :=
  completed_iff check_fa60f12b1b44_29 e
example : tests check_fa60f12b1b44_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第七条（节选）　项目法人负责移民安置规划大纲和移民安置规划的编制工作，落实移民资金，参与移民工作。
指定主体实际经办的核对
-/
def check_eec87d4dc73c_7 : Rule :=
  ⟨"项目法人", "项目法人", "负责移民安置规划大纲和移民安置规划的编制工作，落实移民资金，参与移民工作", .routine⟩
theorem rule_eec87d4dc73c_7 (e : Evidence) :
    completed check_eec87d4dc73c_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_eec87d4dc73c_7.scope = .yes ∧
    e.identity check_eec87d4dc73c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eec87d4dc73c_7.office check_eec87d4dc73c_7.task = .yes ∧
    e.recorded check_eec87d4dc73c_7.office check_eec87d4dc73c_7.task = .yes ∧ routeCheck check_eec87d4dc73c_7.route e = .yes :=
  completed_iff check_eec87d4dc73c_7 e
example : tests check_eec87d4dc73c_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第九条（节选）　移民个人、农村集体经济组织及迁建或者复建的机关企事业单位依法享有相应权利并履行相关义务。
指定主体实际经办的核对
-/
def check_eec87d4dc73c_9 : Rule :=
  ⟨"移民个人、农村集体经济组织及迁建或者复建的机关企事业单位", "移民个人、农村集体经济组织及迁建或者复建的机关企事业单位", "依法享有相应权利并履行相关义务", .routine⟩
theorem rule_eec87d4dc73c_9 (e : Evidence) :
    completed check_eec87d4dc73c_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_eec87d4dc73c_9.scope = .yes ∧
    e.identity check_eec87d4dc73c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eec87d4dc73c_9.office check_eec87d4dc73c_9.task = .yes ∧
    e.recorded check_eec87d4dc73c_9.office check_eec87d4dc73c_9.task = .yes ∧ routeCheck check_eec87d4dc73c_9.route e = .yes :=
  completed_iff check_eec87d4dc73c_9 e
example : tests check_eec87d4dc73c_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第二十八条（节选）　县（市、区）人民政府根据移民安置规划，与移民户签订搬迁安置或者生产安置协议，与被迁建或者补偿单位签订搬迁安置或者补偿协议。
指定主体实际经办的核对
-/
def check_eec87d4dc73c_28 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "根据移民安置规划，与移民户签订搬迁安置或者生产安置协议，与被迁建或者补偿单位签订搬迁安置或者补偿协议", .routine⟩
theorem rule_eec87d4dc73c_28 (e : Evidence) :
    completed check_eec87d4dc73c_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_eec87d4dc73c_28.scope = .yes ∧
    e.identity check_eec87d4dc73c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eec87d4dc73c_28.office check_eec87d4dc73c_28.task = .yes ∧
    e.recorded check_eec87d4dc73c_28.office check_eec87d4dc73c_28.task = .yes ∧ routeCheck check_eec87d4dc73c_28.route e = .yes :=
  completed_iff check_eec87d4dc73c_28 e
example : tests check_eec87d4dc73c_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第五十四条（节选）　监督（监测）评估单位对移民安置工作开展监督（监测）评估。
指定主体实际经办的核对
-/
def check_eec87d4dc73c_54 : Rule :=
  ⟨"监督（监测）评估单位", "监督（监测）评估单位", "对移民安置工作开展监督（监测）评估", .routine⟩
theorem rule_eec87d4dc73c_54 (e : Evidence) :
    completed check_eec87d4dc73c_54 e = true ↔ e.sameMatter = true ∧ e.conditions check_eec87d4dc73c_54.scope = .yes ∧
    e.identity check_eec87d4dc73c_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eec87d4dc73c_54.office check_eec87d4dc73c_54.task = .yes ∧
    e.recorded check_eec87d4dc73c_54.office check_eec87d4dc73c_54.task = .yes ∧ routeCheck check_eec87d4dc73c_54.route e = .yes :=
  completed_iff check_eec87d4dc73c_54 e
example : tests check_eec87d4dc73c_54 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第十六条（节选）　省、市（州）人民政府生态环境主管部门负责组织建设与管理本行政区域大气环境质量和大气污染源监测网络，设置大气环境质量监测站（点），加强监测能力建设，开展大气环境质量和大气污染源监测。
指定主体实际经办的核对
-/
def check_f8489137bad8_16 : Rule :=
  ⟨"省、市（州）人民政府生态环境主管部门", "省、市（州）人民政府生态环境主管部门", "负责组织建设与管理本行政区域大气环境质量和大气污染源监测网络，设置大气环境质量监测站（点），加强监测能力建设，开展大气环境质量和大气污染源监测", .routine⟩
theorem rule_f8489137bad8_16 (e : Evidence) :
    completed check_f8489137bad8_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_f8489137bad8_16.scope = .yes ∧
    e.identity check_f8489137bad8_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f8489137bad8_16.office check_f8489137bad8_16.task = .yes ∧
    e.recorded check_f8489137bad8_16.office check_f8489137bad8_16.task = .yes ∧ routeCheck check_f8489137bad8_16.route e = .yes :=
  completed_iff check_f8489137bad8_16 e
example : tests check_f8489137bad8_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第二十条（节选）　失业保险金由失业保险经办机构按月发放，失业人员凭失业保险经办机构开具的领取失业保险金的单证到指定银行领取。
指定主体实际经办的核对
-/
def check_de1a15ab58c6_20 : Rule :=
  ⟨"失业保险金由", "失业保险经办机构", "按月发放，失业人员凭失业保险经办机构开具的领取失业保险金的单证到指定银行领取", .routine⟩
theorem rule_de1a15ab58c6_20 (e : Evidence) :
    completed check_de1a15ab58c6_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_de1a15ab58c6_20.scope = .yes ∧
    e.identity check_de1a15ab58c6_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_de1a15ab58c6_20.office check_de1a15ab58c6_20.task = .yes ∧
    e.recorded check_de1a15ab58c6_20.office check_de1a15ab58c6_20.task = .yes ∧ routeCheck check_de1a15ab58c6_20.route e = .yes :=
  completed_iff check_de1a15ab58c6_20 e
example : tests check_de1a15ab58c6_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第四条（节选）　人大街道工委主任、副主任和委员由常务委员会任免。
指定主体实际经办的核对
-/
def check_ea068b789041_4 : Rule :=
  ⟨"人大街道工委主任、副主任和委员由", "常务委员会", "任免", .routine⟩
theorem rule_ea068b789041_4 (e : Evidence) :
    completed check_ea068b789041_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_ea068b789041_4.scope = .yes ∧
    e.identity check_ea068b789041_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ea068b789041_4.office check_ea068b789041_4.task = .yes ∧
    e.recorded check_ea068b789041_4.office check_ea068b789041_4.task = .yes ∧ routeCheck check_ea068b789041_4.route e = .yes :=
  completed_iff check_ea068b789041_4 e
example : tests check_ea068b789041_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第三十条（节选）　建设工程质量实行企业保证、社会监理、政府监督、用户评价相结合的质量管理体制。
指定主体实际经办的核对
-/
def check_c7d575a98049_30 : Rule :=
  ⟨"建设工程质量实行企业保证、社会监理、政府", "建设工程质量实行企业保证、社会监理、政府", "监督、用户评价相结合的质量管理体制", .routine⟩
theorem rule_c7d575a98049_30 (e : Evidence) :
    completed check_c7d575a98049_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_c7d575a98049_30.scope = .yes ∧
    e.identity check_c7d575a98049_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c7d575a98049_30.office check_c7d575a98049_30.task = .yes ∧
    e.recorded check_c7d575a98049_30.office check_c7d575a98049_30.task = .yes ∧ routeCheck check_c7d575a98049_30.route e = .yes :=
  completed_iff check_c7d575a98049_30 e
example : tests check_c7d575a98049_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第四十八条（节选）　建筑安全实行企业负责、行业管理、国家监察、群众监督的安全生产管理体制。
指定主体实际经办的核对
-/
def check_c7d575a98049_48 : Rule :=
  ⟨"建筑安全实行企业", "建筑安全实行企业", "负责、行业管理、国家监察、群众监督的安全生产管理体制", .routine⟩
theorem rule_c7d575a98049_48 (e : Evidence) :
    completed check_c7d575a98049_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_c7d575a98049_48.scope = .yes ∧
    e.identity check_c7d575a98049_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c7d575a98049_48.office check_c7d575a98049_48.task = .yes ∧
    e.recorded check_c7d575a98049_48.office check_c7d575a98049_48.task = .yes ∧ routeCheck check_c7d575a98049_48.route e = .yes :=
  completed_iff check_c7d575a98049_48 e
example : tests check_c7d575a98049_48 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第六条（节选）　审计机关依照被审计单位的财政、财务隶属关系或者项目监督管理关系，确定审计管辖范围。
指定主体实际经办的核对
-/
def check_cf9894ad5548_6 : Rule :=
  ⟨"审计机关", "审计机关", "依照被审计单位的财政、财务隶属关系或者项目监督管理关系，确定审计管辖范围", .routine⟩
theorem rule_cf9894ad5548_6 (e : Evidence) :
    completed check_cf9894ad5548_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_cf9894ad5548_6.scope = .yes ∧
    e.identity check_cf9894ad5548_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cf9894ad5548_6.office check_cf9894ad5548_6.task = .yes ∧
    e.recorded check_cf9894ad5548_6.office check_cf9894ad5548_6.task = .yes ∧ routeCheck check_cf9894ad5548_6.route e = .yes :=
  completed_iff check_cf9894ad5548_6 e
example : tests check_cf9894ad5548_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第七十八条（节选）　交通运输主管部门按照规定审定并公布具有旅游客运资质的经营者和车辆的名录。
指定主体实际经办的核对
-/
def check_c49cfdfca5ba_78 : Rule :=
  ⟨"交通运输主管部门", "交通运输主管部门", "按照规定审定并公布具有旅游客运资质的经营者和车辆的名录", .routine⟩
theorem rule_c49cfdfca5ba_78 (e : Evidence) :
    completed check_c49cfdfca5ba_78 e = true ↔ e.sameMatter = true ∧ e.conditions check_c49cfdfca5ba_78.scope = .yes ∧
    e.identity check_c49cfdfca5ba_78.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c49cfdfca5ba_78.office check_c49cfdfca5ba_78.task = .yes ∧
    e.recorded check_c49cfdfca5ba_78.office check_c49cfdfca5ba_78.task = .yes ∧ routeCheck check_c49cfdfca5ba_78.route e = .yes :=
  completed_iff check_c49cfdfca5ba_78 e
example : tests check_c49cfdfca5ba_78 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第五十二条（节选）　辖有村的街道办事处，在村民委员会选举中履行本条例规定的由乡、民族乡、镇人民政府履行的职责。
指定主体实际经办的核对
-/
def check_68b2532774be_52 : Rule :=
  ⟨"辖有村的街道办事处，在村民委员会选举中履行本条例规定的由", "乡、民族乡、镇人民政府", "履行的职责", .routine⟩
theorem rule_68b2532774be_52 (e : Evidence) :
    completed check_68b2532774be_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_68b2532774be_52.scope = .yes ∧
    e.identity check_68b2532774be_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68b2532774be_52.office check_68b2532774be_52.task = .yes ∧
    e.recorded check_68b2532774be_52.office check_68b2532774be_52.task = .yes ∧ routeCheck check_68b2532774be_52.route e = .yes :=
  completed_iff check_68b2532774be_52 e
example : tests check_68b2532774be_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第四条（节选）　标准化工作的任务是制订标准、组织实施标准和对标准的实施进行监督。
指定主体实际经办的核对
-/
def check_69bcf05b0150_4 : Rule :=
  ⟨"标准化工作的任务是制订标准、组织", "标准化工作的任务是制订标准、组织", "实施标准和对标准的实施进行监督", .routine⟩
theorem rule_69bcf05b0150_4 (e : Evidence) :
    completed check_69bcf05b0150_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_69bcf05b0150_4.scope = .yes ∧
    e.identity check_69bcf05b0150_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_69bcf05b0150_4.office check_69bcf05b0150_4.task = .yes ∧
    e.recorded check_69bcf05b0150_4.office check_69bcf05b0150_4.task = .yes ∧ routeCheck check_69bcf05b0150_4.route e = .yes :=
  completed_iff check_69bcf05b0150_4 e
example : tests check_69bcf05b0150_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第四十条（节选）　省人民政府根据民族团结进步事业发展需要和自身财力，加大对民族团结进步事业发展的投入力度，促进各民族共同繁荣发展。
指定主体实际经办的核对
-/
def check_3442ad3a94db_40 : Rule :=
  ⟨"省人民政府", "省人民政府", "根据民族团结进步事业发展需要和自身财力，加大对民族团结进步事业发展的投入力度，促进各民族共同繁荣发展", .routine⟩
theorem rule_3442ad3a94db_40 (e : Evidence) :
    completed check_3442ad3a94db_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_3442ad3a94db_40.scope = .yes ∧
    e.identity check_3442ad3a94db_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3442ad3a94db_40.office check_3442ad3a94db_40.task = .yes ∧
    e.recorded check_3442ad3a94db_40.office check_3442ad3a94db_40.task = .yes ∧ routeCheck check_3442ad3a94db_40.route e = .yes :=
  completed_iff check_3442ad3a94db_40 e
example : tests check_3442ad3a94db_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第十条（节选）　水库、风景名胜区、自然保护区、城市园林等封闭水域的管理机构或者业主负责所辖水域内的水上交通安全日常管理和维护工作。
指定主体实际经办的核对
-/
def check_034771c40f9d_10 : Rule :=
  ⟨"水库、风景名胜区、自然保护区、城市园林等封闭水域的管理机构或者业主", "水库、风景名胜区、自然保护区、城市园林等封闭水域的管理机构或者业主", "负责所辖水域内的水上交通安全日常管理和维护工作", .routine⟩
theorem rule_034771c40f9d_10 (e : Evidence) :
    completed check_034771c40f9d_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_034771c40f9d_10.scope = .yes ∧
    e.identity check_034771c40f9d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_034771c40f9d_10.office check_034771c40f9d_10.task = .yes ∧
    e.recorded check_034771c40f9d_10.office check_034771c40f9d_10.task = .yes ∧ routeCheck check_034771c40f9d_10.route e = .yes :=
  completed_iff check_034771c40f9d_10 e
example : tests check_034771c40f9d_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第四条（节选）　地方各级人民政府对本行政区域内沱江流域水生态环境质量负责。
指定主体实际经办的核对
-/
def check_faf4e3e98b56_4 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "对本行政区域内沱江流域水生态环境质量负责", .routine⟩
theorem rule_faf4e3e98b56_4 (e : Evidence) :
    completed check_faf4e3e98b56_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_faf4e3e98b56_4.scope = .yes ∧
    e.identity check_faf4e3e98b56_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_faf4e3e98b56_4.office check_faf4e3e98b56_4.task = .yes ∧
    e.recorded check_faf4e3e98b56_4.office check_faf4e3e98b56_4.task = .yes ∧ routeCheck check_faf4e3e98b56_4.route e = .yes :=
  completed_iff check_faf4e3e98b56_4 e
example : tests check_faf4e3e98b56_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第十四条（节选）　省级重要湿地的认定办法由省人民政府林业草原主管部门会同有关部门制定并发布。
指定主体共同办理的核对
-/
def check_885e8e373a45_14 : Rule :=
  ⟨"省级重要湿地的认定办法由", "省人民政府林业草原主管部门", "会同有关部门制定并发布", .coordination⟩
theorem rule_885e8e373a45_14 (e : Evidence) :
    completed check_885e8e373a45_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_885e8e373a45_14.scope = .yes ∧
    e.identity check_885e8e373a45_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_885e8e373a45_14.office check_885e8e373a45_14.task = .yes ∧
    e.recorded check_885e8e373a45_14.office check_885e8e373a45_14.task = .yes ∧ routeCheck check_885e8e373a45_14.route e = .yes :=
  completed_iff check_885e8e373a45_14 e
example : tests check_885e8e373a45_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第十八条（节选）　物业使用人根据法律、法规、管理规约、业主大会依法作出的决定，以及其与业主的约定，享有相应权利，承担相应义务。
指定主体实际经办的核对
-/
def check_c3961b007c34_18 : Rule :=
  ⟨"物业使用人", "物业使用人", "根据法律、法规、管理规约、业主大会依法作出的决定，以及其与业主的约定，享有相应权利，承担相应义务", .routine⟩
theorem rule_c3961b007c34_18 (e : Evidence) :
    completed check_c3961b007c34_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_c3961b007c34_18.scope = .yes ∧
    e.identity check_c3961b007c34_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c3961b007c34_18.office check_c3961b007c34_18.task = .yes ∧
    e.recorded check_c3961b007c34_18.office check_c3961b007c34_18.task = .yes ∧ routeCheck check_c3961b007c34_18.route e = .yes :=
  completed_iff check_c3961b007c34_18 e
example : tests check_c3961b007c34_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第十条（节选）　理事会按照中国红十字会章程的规定民主选举产生会长、常务副会长、副会长，聘请红十字会名誉会长和名誉副会长。
指定主体实际经办的核对
-/
def check_1228c84fcc44_10 : Rule :=
  ⟨"理事会", "理事会", "按照中国红十字会章程的规定民主选举产生会长、常务副会长、副会长，聘请红十字会名誉会长和名誉副会长", .routine⟩
theorem rule_1228c84fcc44_10 (e : Evidence) :
    completed check_1228c84fcc44_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_1228c84fcc44_10.scope = .yes ∧
    e.identity check_1228c84fcc44_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1228c84fcc44_10.office check_1228c84fcc44_10.task = .yes ∧
    e.recorded check_1228c84fcc44_10.office check_1228c84fcc44_10.task = .yes ∧ routeCheck check_1228c84fcc44_10.route e = .yes :=
  completed_iff check_1228c84fcc44_10 e
example : tests check_1228c84fcc44_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第九条（节选）　市（州）、县（市、区）人民政府的统计机构对本行政区域内的统计工作履行组织、协调、管理、监督的职责，负责组织实施本行政区域国民经济核算。
指定主体实际经办的核对
-/
def check_931a7814ace7_9 : Rule :=
  ⟨"市（州）、县（市、区）人民政府的统计机构", "市（州）、县（市、区）人民政府的统计机构", "对本行政区域内的统计工作履行组织、协调、管理、监督的职责，负责组织实施本行政区域国民经济核算", .routine⟩
theorem rule_931a7814ace7_9 (e : Evidence) :
    completed check_931a7814ace7_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_931a7814ace7_9.scope = .yes ∧
    e.identity check_931a7814ace7_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_931a7814ace7_9.office check_931a7814ace7_9.task = .yes ∧
    e.recorded check_931a7814ace7_9.office check_931a7814ace7_9.task = .yes ∧ routeCheck check_931a7814ace7_9.route e = .yes :=
  completed_iff check_931a7814ace7_9 e
example : tests check_931a7814ace7_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第五条（节选）　水源所在地的地方人民政府生态环境主管部门对本行政区域内老鹰水库饮用水水源污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_e9444439b58a_5 : Rule :=
  ⟨"水源所在地的地方人民政府生态环境主管部门", "水源所在地的地方人民政府生态环境主管部门", "对本行政区域内老鹰水库饮用水水源污染防治实施统一监督管理", .routine⟩
theorem rule_e9444439b58a_5 (e : Evidence) :
    completed check_e9444439b58a_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e9444439b58a_5.scope = .yes ∧
    e.identity check_e9444439b58a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e9444439b58a_5.office check_e9444439b58a_5.task = .yes ∧
    e.recorded check_e9444439b58a_5.office check_e9444439b58a_5.task = .yes ∧ routeCheck check_e9444439b58a_5.route e = .yes :=
  completed_iff check_e9444439b58a_5 e
example : tests check_e9444439b58a_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第二十五条（节选）　职工代表大会开展工作的经费由企业、事业单位在行政经费中列支。
指定主体实际经办的核对
-/
def check_74559b725473_25 : Rule :=
  ⟨"职工代表大会开展工作的经费由", "企业、事业单位", "在行政经费中列支", .routine⟩
theorem rule_74559b725473_25 (e : Evidence) :
    completed check_74559b725473_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_74559b725473_25.scope = .yes ∧
    e.identity check_74559b725473_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_74559b725473_25.office check_74559b725473_25.task = .yes ∧
    e.recorded check_74559b725473_25.office check_74559b725473_25.task = .yes ∧ routeCheck check_74559b725473_25.route e = .yes :=
  completed_iff check_74559b725473_25 e
example : tests check_74559b725473_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第十五条（节选）　地质矿产行政主管部门主管地质遗迹类型自然保护区。
指定主体实际经办的核对
-/
def check_b90efb018fd0_15 : Rule :=
  ⟨"地质矿产行政主管部门", "地质矿产行政主管部门", "主管地质遗迹类型自然保护区", .routine⟩
theorem rule_b90efb018fd0_15 (e : Evidence) :
    completed check_b90efb018fd0_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_b90efb018fd0_15.scope = .yes ∧
    e.identity check_b90efb018fd0_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b90efb018fd0_15.office check_b90efb018fd0_15.task = .yes ∧
    e.recorded check_b90efb018fd0_15.office check_b90efb018fd0_15.task = .yes ∧ routeCheck check_b90efb018fd0_15.route e = .yes :=
  completed_iff check_b90efb018fd0_15 e
example : tests check_b90efb018fd0_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第十五条（节选）　全省蚕种场和蚕种冷库的建设，由省农业行政主管部门统一规划。
指定主体实际经办的核对
-/
def check_d25c6b33b03c_15 : Rule :=
  ⟨"全省蚕种场和蚕种冷库的建设，由", "省农业行政主管部门", "统一规划", .routine⟩
theorem rule_d25c6b33b03c_15 (e : Evidence) :
    completed check_d25c6b33b03c_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_d25c6b33b03c_15.scope = .yes ∧
    e.identity check_d25c6b33b03c_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d25c6b33b03c_15.office check_d25c6b33b03c_15.task = .yes ∧
    e.recorded check_d25c6b33b03c_15.office check_d25c6b33b03c_15.task = .yes ∧ routeCheck check_d25c6b33b03c_15.route e = .yes :=
  completed_iff check_d25c6b33b03c_15 e
example : tests check_d25c6b33b03c_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第三十二条（节选）　组织开展中国品牌日、世界计量日、世界标准日、世界认可日、国际消费者权益保护日、世界知识产权日和全国“质量月”等活动，弘扬质量精神，提升全民质量、诚信、责任意识。
指定主体实际经办的核对
-/
def check_c52b15759124_32 : Rule :=
  ⟨"组织", "组织", "开展中国品牌日、世界计量日、世界标准日、世界认可日、国际消费者权益保护日、世界知识产权日和全国“质量月”等活动，弘扬质量精神，提升全民质量、诚信、责任意识", .routine⟩
theorem rule_c52b15759124_32 (e : Evidence) :
    completed check_c52b15759124_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_c52b15759124_32.scope = .yes ∧
    e.identity check_c52b15759124_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c52b15759124_32.office check_c52b15759124_32.task = .yes ∧
    e.recorded check_c52b15759124_32.office check_c52b15759124_32.task = .yes ∧ routeCheck check_c52b15759124_32.route e = .yes :=
  completed_iff check_c52b15759124_32 e
example : tests check_c52b15759124_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第十九条（节选）　非税收入征收管理经费由同级财政部门纳入政府预算予以保障。
指定主体实际经办的核对
-/
def check_9285a0a8458d_19 : Rule :=
  ⟨"非税收入征收管理经费由", "同级财政部门", "纳入政府预算予以保障", .routine⟩
theorem rule_9285a0a8458d_19 (e : Evidence) :
    completed check_9285a0a8458d_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_9285a0a8458d_19.scope = .yes ∧
    e.identity check_9285a0a8458d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9285a0a8458d_19.office check_9285a0a8458d_19.task = .yes ∧
    e.recorded check_9285a0a8458d_19.office check_9285a0a8458d_19.task = .yes ∧ routeCheck check_9285a0a8458d_19.route e = .yes :=
  completed_iff check_9285a0a8458d_19 e
example : tests check_9285a0a8458d_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第五条（节选）　县级人民代表大会常务委员会对本级预算草案初步方案及上一年预算执行情况进行初步审查，并提出初步审查意见。
指定主体实际经办的核对
-/
def check_d224da2c6165_5 : Rule :=
  ⟨"县级人民代表大会常务委员会", "县级人民代表大会常务委员会", "对本级预算草案初步方案及上一年预算执行情况进行初步审查，并提出初步审查意见", .routine⟩
theorem rule_d224da2c6165_5 (e : Evidence) :
    completed check_d224da2c6165_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_d224da2c6165_5.scope = .yes ∧
    e.identity check_d224da2c6165_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d224da2c6165_5.office check_d224da2c6165_5.task = .yes ∧
    e.recorded check_d224da2c6165_5.office check_d224da2c6165_5.task = .yes ∧ routeCheck check_d224da2c6165_5.route e = .yes :=
  completed_iff check_d224da2c6165_5 e
example : tests check_d224da2c6165_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第三条（节选）　地方各级人民政府对预防控制狂犬病工作要加强组织领导和督促检查。
指定主体实际经办的核对
-/
def check_875c5f4972a4_3 : Rule :=
  ⟨"地方各级人民政府", "地方各级人民政府", "对预防控制狂犬病工作要加强组织领导和督促检查", .routine⟩
theorem rule_875c5f4972a4_3 (e : Evidence) :
    completed check_875c5f4972a4_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_875c5f4972a4_3.scope = .yes ∧
    e.identity check_875c5f4972a4_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_875c5f4972a4_3.office check_875c5f4972a4_3.task = .yes ∧
    e.recorded check_875c5f4972a4_3.office check_875c5f4972a4_3.task = .yes ∧ routeCheck check_875c5f4972a4_3.route e = .yes :=
  completed_iff check_875c5f4972a4_3 e
example : tests check_875c5f4972a4_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第十二条（节选）　成都市人民政府根据示范区发展需要优先保障并单列下达新增规划建设用地指标和新增建设用地年度计划指标。
指定主体实际经办的核对
-/
def check_98d30541d00d_12 : Rule :=
  ⟨"成都市人民政府", "成都市人民政府", "根据示范区发展需要优先保障并单列下达新增规划建设用地指标和新增建设用地年度计划指标", .routine⟩
theorem rule_98d30541d00d_12 (e : Evidence) :
    completed check_98d30541d00d_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_98d30541d00d_12.scope = .yes ∧
    e.identity check_98d30541d00d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_98d30541d00d_12.office check_98d30541d00d_12.task = .yes ∧
    e.recorded check_98d30541d00d_12.office check_98d30541d00d_12.task = .yes ∧ routeCheck check_98d30541d00d_12.route e = .yes :=
  completed_iff check_98d30541d00d_12 e
example : tests check_98d30541d00d_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第四十九条（节选）　管委会在机构编制管理部门核定的编制和员额限额内，可按规定实施分类改革和岗位聘用制等人事管理制度，创新符合示范区实际的选人用人机制、薪酬激励机制和人才交流机制。
指定主体实际经办的核对
-/
def check_98d30541d00d_49 : Rule :=
  ⟨"管委会在机构", "管委会在机构", "编制管理部门核定的编制和员额限额内，可按规定实施分类改革和岗位聘用制等人事管理制度，创新符合示范区实际的选人用人机制、薪酬激励机制和人才交流机制", .routine⟩
theorem rule_98d30541d00d_49 (e : Evidence) :
    completed check_98d30541d00d_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_98d30541d00d_49.scope = .yes ∧
    e.identity check_98d30541d00d_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_98d30541d00d_49.office check_98d30541d00d_49.task = .yes ∧
    e.recorded check_98d30541d00d_49.office check_98d30541d00d_49.task = .yes ∧ routeCheck check_98d30541d00d_49.route e = .yes :=
  completed_iff check_98d30541d00d_49 e
example : tests check_98d30541d00d_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第五十二条（节选）　省人民政府及其相关部门根据示范区创新发展需要，按照有关规定向示范区下放项目审批、商事登记、环境影响评价等经济和社会管理权限。
指定主体实际经办的核对
-/
def check_98d30541d00d_52 : Rule :=
  ⟨"省人民政府及其相关部门", "省人民政府及其相关部门", "根据示范区创新发展需要，按照有关规定向示范区下放项目审批、商事登记、环境影响评价等经济和社会管理权限", .routine⟩
theorem rule_98d30541d00d_52 (e : Evidence) :
    completed check_98d30541d00d_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_98d30541d00d_52.scope = .yes ∧
    e.identity check_98d30541d00d_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_98d30541d00d_52.office check_98d30541d00d_52.task = .yes ∧
    e.recorded check_98d30541d00d_52.office check_98d30541d00d_52.task = .yes ∧ routeCheck check_98d30541d00d_52.route e = .yes :=
  completed_iff check_98d30541d00d_52 e
example : tests check_98d30541d00d_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
