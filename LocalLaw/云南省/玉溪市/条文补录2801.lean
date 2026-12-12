import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_9585e9b28bbf_17 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_9585e9b28bbf_17 (e : Evidence) :
    review check_9585e9b28bbf_17 e = .met ↔ fulfilled check_9585e9b28bbf_17 e :=
  met_iff check_9585e9b28bbf_17 e
example : tests check_9585e9b28bbf_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第三十条（节选）　提案人、有关委员会应当派人听取审议意见。
派员职责核对
-/
def check_9585e9b28bbf_30 : Rule := ⟨"提案人、有关委员会", .delegation, "派人", "听取审议意见"⟩
theorem rule_9585e9b28bbf_30 (e : Evidence) :
    review check_9585e9b28bbf_30 e = .met ↔ fulfilled check_9585e9b28bbf_30 e :=
  met_iff check_9585e9b28bbf_30 e
example : tests check_9585e9b28bbf_30 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第十三条（节选）　市、县（市、区）、乡（镇）人民政府和街道办事处应当加强农村饮用水水源保护，
加强工作力度核对
-/
def check_2d4b794c1475_13 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府和街道办事处", .strengthen, "加强", "农村饮用水水源保护"⟩
theorem rule_2d4b794c1475_13 (e : Evidence) :
    review check_2d4b794c1475_13 e = .met ↔ fulfilled check_2d4b794c1475_13 e :=
  met_iff check_2d4b794c1475_13 e
example : tests check_2d4b794c1475_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第十八条（节选）　实施主体应当加强城市更新项目质量和安全管理。
加强工作力度核对
-/
def check_bf961083adc0_18 : Rule := ⟨"实施主体", .strengthen, "加强", "城市更新项目质量和安全管理"⟩
theorem rule_bf961083adc0_18 (e : Evidence) :
    review check_bf961083adc0_18 e = .met ↔ fulfilled check_bf961083adc0_18 e :=
  met_iff check_bf961083adc0_18 e
example : tests check_bf961083adc0_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第二十三条（节选）　实施老旧小区更新改造的，街道办事处应当组织建立以基层党组织领导，
组织职责核对
-/
def check_bf961083adc0_23 : Rule := ⟨"实施老旧小区更新改造的，街道办事处", .coordination, "组织", "建立以基层党组织领导"⟩
theorem rule_bf961083adc0_23 (e : Evidence) :
    review check_bf961083adc0_23 e = .met ↔ fulfilled check_bf961083adc0_23 e :=
  met_iff check_bf961083adc0_23 e
example : tests check_bf961083adc0_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第二十五条（节选）　实施低效产业园区更新的，应当推动传统产业转型升级，
推动职责核对
-/
def check_bf961083adc0_25 : Rule := ⟨"实施低效产业园区更新的，", .promotion, "推动", "传统产业转型升级"⟩
theorem rule_bf961083adc0_25 (e : Evidence) :
    review check_bf961083adc0_25 e = .met ↔ fulfilled check_bf961083adc0_25 e :=
  met_iff check_bf961083adc0_25 e
example : tests check_bf961083adc0_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第二十九条（节选）　实施城市更新，应当加强对历史文化名城、历史文化街区、历史建筑等的保护和活化利用，
加强工作力度核对
-/
def check_bf961083adc0_29 : Rule := ⟨"实施城市更新，", .strengthen, "加强", "对历史文化名城、历史文化街区、历史建筑等的保护和活化利用"⟩
theorem rule_bf961083adc0_29 (e : Evidence) :
    review check_bf961083adc0_29 e = .met ↔ fulfilled check_bf961083adc0_29 e :=
  met_iff check_bf961083adc0_29 e
example : tests check_bf961083adc0_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第十九条（节选）　未列入名录的泉域，县（市、区）人民政府水行政等有关部门应当加强日常管理和监督。
加强工作力度核对
-/
def check_aa6ea792ce09_19 : Rule := ⟨"未列入名录的泉域，县（市、区）人民政府水行政等有关部门", .strengthen, "加强", "日常管理和监督"⟩
theorem rule_aa6ea792ce09_19 (e : Evidence) :
    review check_aa6ea792ce09_19 e = .met ↔ fulfilled check_aa6ea792ce09_19 e :=
  met_iff check_aa6ea792ce09_19 e
example : tests check_aa6ea792ce09_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第六条（节选）　市、县人民政府及其有关部门、乡（镇）人民政府和街道办事处应当组织开展名城保护的宣传教育，
组织开展职责核对
-/
def check_6b0a80e7f27c_6 : Rule := ⟨"市、县人民政府及其有关部门、乡（镇）人民政府和街道办事处", .combined, "组织开展", "名城保护的宣传教育"⟩
theorem rule_6b0a80e7f27c_6 (e : Evidence) :
    review check_6b0a80e7f27c_6 e = .met ↔ fulfilled check_6b0a80e7f27c_6 e :=
  met_iff check_6b0a80e7f27c_6 e
example : tests check_6b0a80e7f27c_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第十条（节选）　县人民政府应当组织相关部门开展历史文化资源普查工作。
组织职责核对
-/
def check_6b0a80e7f27c_10 : Rule := ⟨"县人民政府", .coordination, "组织", "相关部门开展历史文化资源普查工作"⟩
theorem rule_6b0a80e7f27c_10 (e : Evidence) :
    review check_6b0a80e7f27c_10 e = .met ↔ fulfilled check_6b0a80e7f27c_10 e :=
  met_iff check_6b0a80e7f27c_10 e
example : tests check_6b0a80e7f27c_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第四条（节选）　跨县（市、区）的集中式饮用水水源地按照行政区划管辖范围开展水源地保护和管理，受益地区人民政府应当支持配合属地人民政府进行保护和管理。
支持职责核对
-/
def check_db6e3f0fe175_4 : Rule := ⟨"跨县（市、区）的集中式饮用水水源地按照行政区划管辖范围开展水源地保护和管理，受益地区人民政府", .assistance, "支持", "配合属地人民政府进行保护和管理"⟩
theorem rule_db6e3f0fe175_4 (e : Evidence) :
    review check_db6e3f0fe175_4 e = .met ↔ fulfilled check_db6e3f0fe175_4 e :=
  met_iff check_db6e3f0fe175_4 e
example : tests check_db6e3f0fe175_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第二十九条（节选）　市、县（市、区）、乡（镇）人民政府和街道办事处应当加强革命遗址周边区域的生态环境保护，
加强工作力度核对
-/
def check_5db6512e4cd0_29 : Rule := ⟨"市、县（市、区）、乡（镇）人民政府和街道办事处", .strengthen, "加强", "革命遗址周边区域的生态环境保护"⟩
theorem rule_5db6512e4cd0_29 (e : Evidence) :
    review check_5db6512e4cd0_29 e = .met ↔ fulfilled check_5db6512e4cd0_29 e :=
  met_iff check_5db6512e4cd0_29 e
example : tests check_5db6512e4cd0_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
