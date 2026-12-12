import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第十七条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_7056a9596333_17 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_7056a9596333_17 (e : Evidence) :
    review check_7056a9596333_17 e = .unmet ↔ deficient check_7056a9596333_17 e :=
  gap_iff check_7056a9596333_17 e
example : tests check_7056a9596333_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第二十条（节选）　对关系人体健康和人身、财产安全的产品，应当附有中文说明书；
附件内容核对
-/
def check_4fa737f7272e_20 : Rule := ⟨"对关系人体健康和人身、财产安全的产品，", .attach, none, "附有", "中文说明书", []⟩
theorem rule_4fa737f7272e_20 (e : Evidence) :
    review check_4fa737f7272e_20 e = .unmet ↔ deficient check_4fa737f7272e_20 e :=
  gap_iff check_4fa737f7272e_20 e
example : tests check_4fa737f7272e_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第十五条（节选）　对任免案，提请任免的机关应当提交书面报告，
文书及材料核对
-/
def check_5b9d75f7c1e4_15 : Rule := ⟨"对任免案，提请任免的机关", .submit, none, "提交", "书面报告", []⟩
theorem rule_5b9d75f7c1e4_15 (e : Evidence) :
    review check_5b9d75f7c1e4_15 e = .unmet ↔ deficient check_5b9d75f7c1e4_15 e :=
  gap_iff check_5b9d75f7c1e4_15 e
example : tests check_5b9d75f7c1e4_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第二十六条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_5b9d75f7c1e4_26 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_5b9d75f7c1e4_26 (e : Evidence) :
    review check_5b9d75f7c1e4_26 e = .unmet ↔ deficient check_5b9d75f7c1e4_26 e :=
  gap_iff check_5b9d75f7c1e4_26 e
example : tests check_5b9d75f7c1e4_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第五十一条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_c00bf9c04d49_51 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_c00bf9c04d49_51 (e : Evidence) :
    review check_c00bf9c04d49_51 e = .unmet ↔ deficient check_c00bf9c04d49_51 e :=
  gap_iff check_c00bf9c04d49_51 e
example : tests check_c00bf9c04d49_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第五十五条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_c00bf9c04d49_55 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_c00bf9c04d49_55 (e : Evidence) :
    review check_c00bf9c04d49_55 e = .unmet ↔ deficient check_c00bf9c04d49_55 e :=
  gap_iff check_c00bf9c04d49_55 e
example : tests check_c00bf9c04d49_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省保护人民代表大会代表人身自由的规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920a9d7e8d243d
原文节选
第六条（节选）　请示报告应当写明拟实施限制人身自由措施的种类及其理由和依据。
明示记载内容核对
-/
def check_884a6399b243_6 : Rule := ⟨"请示报告", .record, none, "写明", "拟实施限制人身自由措施的种类及其理由和依据", []⟩
theorem rule_884a6399b243_6 (e : Evidence) :
    review check_884a6399b243_6 e = .unmet ↔ deficient check_884a6399b243_6 e :=
  gap_iff check_884a6399b243_6 e
example : tests check_884a6399b243_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第四十二条（节选）　专家出具的书面咨询意见应当明确医患双方的责任。
明确事项核对
-/
def check_6bc161365c4e_42 : Rule := ⟨"专家出具的书面咨询意见", .specify, none, "明确", "医患双方的责任", []⟩
theorem rule_6bc161365c4e_42 (e : Evidence) :
    review check_6bc161365c4e_42 e = .unmet ↔ deficient check_6bc161365c4e_42 e :=
  gap_iff check_6bc161365c4e_42 e
example : tests check_6bc161365c4e_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第五十三条（节选）　罢免要求应当写明罢免理由。
明示记载内容核对
-/
def check_a29e12877af3_53 : Rule := ⟨"罢免要求", .record, none, "写明", "罢免理由", []⟩
theorem rule_a29e12877af3_53 (e : Evidence) :
    review check_a29e12877af3_53 e = .unmet ↔ deficient check_a29e12877af3_53 e :=
  gap_iff check_a29e12877af3_53 e
example : tests check_a29e12877af3_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第五十四条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_a29e12877af3_54 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_a29e12877af3_54 (e : Evidence) :
    review check_a29e12877af3_54 e = .unmet ↔ deficient check_a29e12877af3_54 e :=
  gap_iff check_a29e12877af3_54 e
example : tests check_a29e12877af3_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第二十四条（节选）　预售商品房，应当签订预售合同，
签署事项核对
-/
def check_8f8537c30b88_24 : Rule := ⟨"预售商品房，", .sign, none, "签订", "预售合同", []⟩
theorem rule_8f8537c30b88_24 (e : Evidence) :
    review check_8f8537c30b88_24 e = .unmet ↔ deficient check_8f8537c30b88_24 e :=
  gap_iff check_8f8537c30b88_24 e
example : tests check_8f8537c30b88_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第十条（节选）　城市更新专项规划应当明确总体目标、重点区域、重点任务、片区指引、项目库等内容。
明确事项核对
-/
def check_17ff11528cde_10 : Rule := ⟨"城市更新专项规划", .specify, none, "明确", "总体目标、重点区域、重点任务、片区指引、项目库等内容", []⟩
theorem rule_17ff11528cde_10 (e : Evidence) :
    review check_17ff11528cde_10 e = .unmet ↔ deficient check_17ff11528cde_10 e :=
  gap_iff check_17ff11528cde_10 e
example : tests check_17ff11528cde_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第十一条（节选）　城市更新片区策划方案应当明确更新目标、功能业态、主要项目、设计引导等内容。
明确事项核对
-/
def check_17ff11528cde_11 : Rule := ⟨"城市更新片区策划方案", .specify, none, "明确", "更新目标、功能业态、主要项目、设计引导等内容", []⟩
theorem rule_17ff11528cde_11 (e : Evidence) :
    review check_17ff11528cde_11 e = .unmet ↔ deficient check_17ff11528cde_11 e :=
  gap_iff check_17ff11528cde_11 e
example : tests check_17ff11528cde_11 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第十条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_edbfb52739d6_10 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_edbfb52739d6_10 (e : Evidence) :
    review check_edbfb52739d6_10 e = .unmet ↔ deficient check_edbfb52739d6_10 e :=
  gap_iff check_edbfb52739d6_10 e
example : tests check_edbfb52739d6_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第十一条（节选）　罢免案应当写明罢免的理由，
明示记载内容核对
-/
def check_edbfb52739d6_11 : Rule := ⟨"罢免案", .record, none, "写明", "罢免的理由", []⟩
theorem rule_edbfb52739d6_11 (e : Evidence) :
    review check_edbfb52739d6_11 e = .unmet ↔ deficient check_edbfb52739d6_11 e :=
  gap_iff check_edbfb52739d6_11 e
example : tests check_edbfb52739d6_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第十九条（节选）　参加母婴保健保偿的医疗、保健机构和投保者应当签订保健保偿服务合同，
签署事项核对
-/
def check_930992925cd6_19 : Rule := ⟨"参加母婴保健保偿的医疗、保健机构和投保者", .sign, none, "签订", "保健保偿服务合同", []⟩
theorem rule_930992925cd6_19 (e : Evidence) :
    review check_930992925cd6_19 e = .unmet ↔ deficient check_930992925cd6_19 e :=
  gap_iff check_930992925cd6_19 e
example : tests check_930992925cd6_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第九条（节选）　省家畜屠宰行业发展规划应当包括发展目标、屠宰厂（点）设置、政策措施等内容。
明确事项核对
-/
def check_8049c53ef6ec_9 : Rule := ⟨"省家畜屠宰行业发展规划", .specify, none, "包括", "发展目标、屠宰厂（点）设置、政策措施等内容", []⟩
theorem rule_8049c53ef6ec_9 (e : Evidence) :
    review check_8049c53ef6ec_9 e = .unmet ↔ deficient check_8049c53ef6ec_9 e :=
  gap_iff check_8049c53ef6ec_9 e
example : tests check_8049c53ef6ec_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第二十六条（节选）　应急水量调度实施方案应当包括旱情、区域水量、区界流量、区界水质等指标和保障措施，
明确事项核对
-/
def check_71cb889bf1d7_26 : Rule := ⟨"应急水量调度实施方案", .specify, none, "包括", "旱情、区域水量、区界流量、区界水质等指标和保障措施", []⟩
theorem rule_71cb889bf1d7_26 (e : Evidence) :
    review check_71cb889bf1d7_26 e = .unmet ↔ deficient check_71cb889bf1d7_26 e :=
  gap_iff check_71cb889bf1d7_26 e
example : tests check_71cb889bf1d7_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第二十五条（节选）　使用添加剂的，还应当标明添加剂的名称。
明示记载内容核对
-/
def check_cf7acbb8e847_25 : Rule := ⟨"使用添加剂的，还", .record, none, "标明", "添加剂的名称", []⟩
theorem rule_cf7acbb8e847_25 (e : Evidence) :
    review check_cf7acbb8e847_25 e = .unmet ↔ deficient check_cf7acbb8e847_25 e :=
  gap_iff check_cf7acbb8e847_25 e
example : tests check_cf7acbb8e847_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第十五条（节选）　转让国有森林资源的，还应当同时提交拟转让森林资源的资产评估报告。
文书及材料核对
-/
def check_9b197cccc512_15 : Rule := ⟨"转让国有森林资源的，还", .submit, some "同时", "提交", "拟转让森林资源的资产评估报告", []⟩
theorem rule_9b197cccc512_15 (e : Evidence) :
    review check_9b197cccc512_15 e = .unmet ↔ deficient check_9b197cccc512_15 e :=
  gap_iff check_9b197cccc512_15 e
example : tests check_9b197cccc512_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第十九条（节选）　转让森林资源必须签订转让合同。
签署事项核对
-/
def check_9b197cccc512_19 : Rule := ⟨"转让森林资源", .sign, none, "签订", "转让合同", []⟩
theorem rule_9b197cccc512_19 (e : Evidence) :
    review check_9b197cccc512_19 e = .unmet ↔ deficient check_9b197cccc512_19 e :=
  gap_iff check_9b197cccc512_19 e
example : tests check_9b197cccc512_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第十五条（节选）　湖泊保护规划应当包括湖泊主要功能，
明确事项核对
-/
def check_9fd83f97aa05_15 : Rule := ⟨"湖泊保护规划", .specify, none, "包括", "湖泊主要功能", []⟩
theorem rule_9fd83f97aa05_15 (e : Evidence) :
    review check_9fd83f97aa05_15 e = .unmet ↔ deficient check_9fd83f97aa05_15 e :=
  gap_iff check_9fd83f97aa05_15 e
example : tests check_9fd83f97aa05_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第三十五条（节选）　对不能通过全省一体化政务大数据平台共享的涉税涉费信息，信息提供部门应当说明情况，
说明与告知内容核对
-/
def check_10edd4804f41_35 : Rule := ⟨"对不能通过全省一体化政务大数据平台共享的涉税涉费信息，信息提供部门", .explain, none, "说明", "情况", []⟩
theorem rule_10edd4804f41_35 (e : Evidence) :
    review check_10edd4804f41_35 e = .unmet ↔ deficient check_10edd4804f41_35 e :=
  gap_iff check_10edd4804f41_35 e
example : tests check_10edd4804f41_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第四十条（节选）　采用加盟方式建立经营网络的快递企业，加盟双方应当以书面形式订立加盟协议。
签署事项核对
-/
def check_16f0dc247c9c_40 : Rule := ⟨"采用加盟方式建立经营网络的快递企业，加盟双方", .sign, some "以书面形式", "订立", "加盟协议", []⟩
theorem rule_16f0dc247c9c_40 (e : Evidence) :
    review check_16f0dc247c9c_40 e = .unmet ↔ deficient check_16f0dc247c9c_40 e :=
  gap_iff check_16f0dc247c9c_40 e
example : tests check_16f0dc247c9c_40 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第二十八条（节选）　检查中发现问题，应当以书面形式提交双方首席代表。
文书及材料核对
-/
def check_a9f5c93d8fb4_28 : Rule := ⟨"检查中发现问题，", .submit, some "以书面形式", "提交", "双方首席代表", []⟩
theorem rule_a9f5c93d8fb4_28 (e : Evidence) :
    review check_a9f5c93d8fb4_28 e = .unmet ↔ deficient check_a9f5c93d8fb4_28 e :=
  gap_iff check_a9f5c93d8fb4_28 e
example : tests check_a9f5c93d8fb4_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
