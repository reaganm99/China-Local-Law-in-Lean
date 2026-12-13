import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第三十五条（节选）　高等学校、科研院所的职务科技成果转化、转让后，由单位对科技成果完成人、科技成果转化重要贡献人员按照规定给予奖励。
按明文援引核对办理
-/
def check_fd0676113048_35 : Rule :=
  ⟨"高等学校、科研院所的职务科技成果转化、转让后，由单位对科技成果完成人、科技成果转化重要贡献人员", "按照", "规定", "给予奖励", .direct⟩
theorem rule_fd0676113048_35 (e : Evidence) :
    review check_fd0676113048_35 e = success check_fd0676113048_35.mode ↔
    e.scope check_fd0676113048_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fd0676113048_35.authority = .yes ∧ e.version check_fd0676113048_35.authority = .yes ∧
    route check_fd0676113048_35 e = .yes ∧ e.performed check_fd0676113048_35.act = .yes ∧
    e.conformity check_fd0676113048_35.authority check_fd0676113048_35.act = .yes :=
  success_iff check_fd0676113048_35 e
example : tests check_fd0676113048_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第四十六条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整参照本章有关规定执行。
按参照援引核对办理
-/
def check_ba56b5dabdff_46 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_ba56b5dabdff_46 (e : Evidence) :
    review check_ba56b5dabdff_46 e = success check_ba56b5dabdff_46.mode ↔
    e.scope check_ba56b5dabdff_46.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ba56b5dabdff_46.authority = .yes ∧ e.version check_ba56b5dabdff_46.authority = .yes ∧
    route check_ba56b5dabdff_46 e = .yes ∧ e.performed check_ba56b5dabdff_46.act = .yes ∧
    e.conformity check_ba56b5dabdff_46.authority check_ba56b5dabdff_46.act = .yes :=
  success_iff check_ba56b5dabdff_46 e
example : tests check_ba56b5dabdff_46 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七十四条（节选）　企业因重整取得的债务重组收入，依照国家有关规定适用企业所得税相关政策。
按明文援引核对办理
-/
def check_45549668c7df_74 : Rule :=
  ⟨"企业因重整取得的债务重组收入，", "依照", "国家有关规定", "适用企业所得税相关政策", .direct⟩
theorem rule_45549668c7df_74 (e : Evidence) :
    review check_45549668c7df_74 e = success check_45549668c7df_74.mode ↔
    e.scope check_45549668c7df_74.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_45549668c7df_74.authority = .yes ∧ e.version check_45549668c7df_74.authority = .yes ∧
    route check_45549668c7df_74 e = .yes ∧ e.performed check_45549668c7df_74.act = .yes ∧
    e.conformity check_45549668c7df_74.authority check_45549668c7df_74.act = .yes :=
  success_iff check_45549668c7df_74 e
example : tests check_45549668c7df_74 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第二十六条（节选）　应当采取措施不断改善和提高专业技术人员的生活条件和待遇，依照规定给予补贴，及时评定技术职称。
按明文援引核对办理
-/
def check_f2cfa542b52f_26 : Rule :=
  ⟨"应当采取措施不断改善和提高专业技术人员的生活条件和待遇，", "依照", "规定", "给予补贴，及时评定技术职称", .direct⟩
theorem rule_f2cfa542b52f_26 (e : Evidence) :
    review check_f2cfa542b52f_26 e = success check_f2cfa542b52f_26.mode ↔
    e.scope check_f2cfa542b52f_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f2cfa542b52f_26.authority = .yes ∧ e.version check_f2cfa542b52f_26.authority = .yes ∧
    route check_f2cfa542b52f_26 e = .yes ∧ e.performed check_f2cfa542b52f_26.act = .yes ∧
    e.conformity check_f2cfa542b52f_26.authority check_f2cfa542b52f_26.act = .yes :=
  success_iff check_f2cfa542b52f_26 e
example : tests check_f2cfa542b52f_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长春市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b5f30d427ff
原文节选
第十七条（节选）　建设系统各专业管理部门形成的具有永久保存价值的业务管理和业务技术档案，应当在单位保管使用一至五年后按照规定向城建档案管理机构移交。
按明文援引核对办理
-/
def check_36271675561a_17 : Rule :=
  ⟨"建设系统各专业管理部门形成的具有永久保存价值的业务管理和业务技术档案，应当在单位保管使用一至五年后", "按照", "规定", "向城建档案管理机构移交", .direct⟩
theorem rule_36271675561a_17 (e : Evidence) :
    review check_36271675561a_17 e = success check_36271675561a_17.mode ↔
    e.scope check_36271675561a_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_36271675561a_17.authority = .yes ∧ e.version check_36271675561a_17.authority = .yes ∧
    route check_36271675561a_17 e = .yes ∧ e.performed check_36271675561a_17.act = .yes ∧
    e.conformity check_36271675561a_17.authority check_36271675561a_17.act = .yes :=
  success_iff check_36271675561a_17 e
example : tests check_36271675561a_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第二十九条（节选）　妇女在经期、孕期、产期、哺乳期受特殊保护，并依照国家、省、市的相关规定享受相应的待遇。
按明文援引核对办理
-/
def check_9f45e7c83c59_29 : Rule :=
  ⟨"妇女在经期、孕期、产期、哺乳期受特殊保护，并", "依照", "国家、省、市的相关规定", "享受相应的待遇", .direct⟩
theorem rule_9f45e7c83c59_29 (e : Evidence) :
    review check_9f45e7c83c59_29 e = success check_9f45e7c83c59_29.mode ↔
    e.scope check_9f45e7c83c59_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9f45e7c83c59_29.authority = .yes ∧ e.version check_9f45e7c83c59_29.authority = .yes ∧
    route check_9f45e7c83c59_29 e = .yes ∧ e.performed check_9f45e7c83c59_29.act = .yes ∧
    e.conformity check_9f45e7c83c59_29.authority check_9f45e7c83c59_29.act = .yes :=
  success_iff check_9f45e7c83c59_29 e
example : tests check_9f45e7c83c59_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文节选
第三十一条（节选）　收费按照本条例第二十条的规定执行。
按明文援引核对办理
-/
def check_a13915b9f595_31 : Rule :=
  ⟨"收费", "按照", "本条例第二十条的规定", "执行", .direct⟩
theorem rule_a13915b9f595_31 (e : Evidence) :
    review check_a13915b9f595_31 e = success check_a13915b9f595_31.mode ↔
    e.scope check_a13915b9f595_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a13915b9f595_31.authority = .yes ∧ e.version check_a13915b9f595_31.authority = .yes ∧
    route check_a13915b9f595_31 e = .yes ∧ e.performed check_a13915b9f595_31.act = .yes ∧
    e.conformity check_a13915b9f595_31.authority check_a13915b9f595_31.act = .yes :=
  success_iff check_a13915b9f595_31 e
example : tests check_a13915b9f595_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第二十九条（节选）　林木补偿费、林地补偿费的补偿标准，按照吉林省有关规定执行。
按明文援引核对办理
-/
def check_08b28a7c83e7_29 : Rule :=
  ⟨"林木补偿费、林地补偿费的补偿标准，", "按照", "吉林省有关规定", "执行", .direct⟩
theorem rule_08b28a7c83e7_29 (e : Evidence) :
    review check_08b28a7c83e7_29 e = success check_08b28a7c83e7_29.mode ↔
    e.scope check_08b28a7c83e7_29.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_08b28a7c83e7_29.authority = .yes ∧ e.version check_08b28a7c83e7_29.authority = .yes ∧
    route check_08b28a7c83e7_29 e = .yes ∧ e.performed check_08b28a7c83e7_29.act = .yes ∧
    e.conformity check_08b28a7c83e7_29.authority check_08b28a7c83e7_29.act = .yes :=
  success_iff check_08b28a7c83e7_29 e
example : tests check_08b28a7c83e7_29 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第二十五条（节选）　度假区财政收入除按照规定上缴的部分外，其余部分用于支持度假区发展建设。
按明文援引核对办理
-/
def check_1be11c7ab170_25 : Rule :=
  ⟨"度假区财政收入除", "按照", "规定", "上缴的部分外，其余部分用于支持度假区发展建设", .direct⟩
theorem rule_1be11c7ab170_25 (e : Evidence) :
    review check_1be11c7ab170_25 e = success check_1be11c7ab170_25.mode ↔
    e.scope check_1be11c7ab170_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1be11c7ab170_25.authority = .yes ∧ e.version check_1be11c7ab170_25.authority = .yes ∧
    route check_1be11c7ab170_25 e = .yes ∧ e.performed check_1be11c7ab170_25.act = .yes ∧
    e.conformity check_1be11c7ab170_25.authority check_1be11c7ab170_25.act = .yes :=
  success_iff check_1be11c7ab170_25 e
example : tests check_1be11c7ab170_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三十六条（节选）　高新区内以高新技术成果作价出资占企业注册资本的比例，可以由出资各方协商约定，但以国有资产出资的，应当按照国家有关国有资产管理的规定办理。
按明文援引核对办理
-/
def check_4604e8b75234_36 : Rule :=
  ⟨"高新区内以高新技术成果作价出资占企业注册资本的比例，可以由出资各方协商约定，但以国有资产出资的，应当", "按照", "国家有关国有资产管理的规定", "办理", .direct⟩
theorem rule_4604e8b75234_36 (e : Evidence) :
    review check_4604e8b75234_36 e = success check_4604e8b75234_36.mode ↔
    e.scope check_4604e8b75234_36.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4604e8b75234_36.authority = .yes ∧ e.version check_4604e8b75234_36.authority = .yes ∧
    route check_4604e8b75234_36 e = .yes ∧ e.performed check_4604e8b75234_36.act = .yes ∧
    e.conformity check_4604e8b75234_36.authority check_4604e8b75234_36.act = .yes :=
  success_iff check_4604e8b75234_36 e
example : tests check_4604e8b75234_36 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
