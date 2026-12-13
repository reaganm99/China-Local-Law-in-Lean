import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第二十四条（节选）　主席团其他成员的人选，由上一次人民代表大会主席团提出，人民代表大会预备会议通过。
明列事项的承办核对
-/
def check_7056a9596333_24 : Rule :=
  ⟨"主席团其他成员的人选", .matter, "上一次人民代表大会主席团提出，人民代表大会预备会议通过"⟩
theorem rule_7056a9596333_24 (e : Evidence) :
    review check_7056a9596333_24 e = .recorded ↔ e.scope check_7056a9596333_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7056a9596333_24 e = .yes ∧ e.office check_7056a9596333_24.handling = .yes ∧
      e.action check_7056a9596333_24.handling = .yes :=
  recorded_iff check_7056a9596333_24 e
example : tests check_7056a9596333_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第十二条（节选）　各级保护区以及外围保护地带的具体界线，由井冈山管理局依据井冈山风景名胜区总体规划确定的范围划定，设立界碑（桩），并和保护要求一同向社会公布。
明列事项的承办核对
-/
def check_764ab554921e_12 : Rule :=
  ⟨"各级保护区以及外围保护地带的具体界线", .matter, "井冈山管理局依据井冈山风景名胜区总体规划确定的范围划定，设立界碑（桩），并和保护要求一同向社会公布"⟩
theorem rule_764ab554921e_12 (e : Evidence) :
    review check_764ab554921e_12 e = .recorded ↔ e.scope check_764ab554921e_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_764ab554921e_12 e = .yes ∧ e.office check_764ab554921e_12.handling = .yes ∧
      e.action check_764ab554921e_12.handling = .yes :=
  recorded_iff check_764ab554921e_12 e
example : tests check_764ab554921e_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第十九条（节选）　工程项目有多个勘察、设计单位的，由建设单位确定的勘察、设计牵头单位负责整个工程项目勘察、设计的总体协调，统一勘察、设计标准，审查勘察、设计文件，并对勘察、设计的质量负总责。
明示前提的承办核对
-/
def check_27bf1934bd0d_19 : Rule :=
  ⟨"工程项目有多个勘察、设计单位的", .ifCase, "建设单位确定的勘察、设计牵头单位负责整个工程项目勘察、设计的总体协调，统一勘察、设计标准，审查勘察、设计文件，并对勘察、设计的质量负总责"⟩
theorem rule_27bf1934bd0d_19 (e : Evidence) :
    review check_27bf1934bd0d_19 e = .recorded ↔ e.scope check_27bf1934bd0d_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_27bf1934bd0d_19 e = .yes ∧ e.office check_27bf1934bd0d_19.handling = .yes ∧
      e.action check_27bf1934bd0d_19.handling = .yes :=
  recorded_iff check_27bf1934bd0d_19 e
example : tests check_27bf1934bd0d_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第七条（节选）　主任会议的议题，由秘书长征求常务委员会主任、副主任和省人民代表大会专门委员会、常务委员会工作机构的意见后提出，常务委员会主任或者受其委托的副主任确定。
明列事项的承办核对
-/
def check_cd2936a0c4cb_7 : Rule :=
  ⟨"主任会议的议题", .matter, "秘书长征求常务委员会主任、副主任和省人民代表大会专门委员会、常务委员会工作机构的意见后提出，常务委员会主任或者受其委托的副主任确定"⟩
theorem rule_cd2936a0c4cb_7 (e : Evidence) :
    review check_cd2936a0c4cb_7 e = .recorded ↔ e.scope check_cd2936a0c4cb_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cd2936a0c4cb_7 e = .yes ∧ e.office check_cd2936a0c4cb_7.handling = .yes ∧
      e.action check_cd2936a0c4cb_7.handling = .yes :=
  recorded_iff check_cd2936a0c4cb_7 e
example : tests check_cd2936a0c4cb_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第三条（节选）　在省人民代表大会闭会期间，省长因故不能担任职务的时候，根据主任会议的提名，由省人民代表大会常务委员会从省人民政府副省长中决定代理省长的人选。
明列事项的承办核对
-/
def check_ee171fc82013_3 : Rule :=
  ⟨"在省人民代表大会闭会期间，省长因故不能担任职务的时候，根据主任会议的提名", .matter, "省人民代表大会常务委员会从省人民政府副省长中决定代理省长的人选"⟩
theorem rule_ee171fc82013_3 (e : Evidence) :
    review check_ee171fc82013_3 e = .recorded ↔ e.scope check_ee171fc82013_3.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ee171fc82013_3 e = .yes ∧ e.office check_ee171fc82013_3.handling = .yes ∧
      e.action check_ee171fc82013_3.handling = .yes :=
  recorded_iff check_ee171fc82013_3 e
example : tests check_ee171fc82013_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第六条（节选）　在省人民代表大会闭会期间，省监察委员会主任因故不能担任职务的时候，根据主任会议的提名，由省人民代表大会常务委员会从省监察委员会副主任中决定代理主任的人选。
明列事项的承办核对
-/
def check_ee171fc82013_6 : Rule :=
  ⟨"在省人民代表大会闭会期间，省监察委员会主任因故不能担任职务的时候，根据主任会议的提名", .matter, "省人民代表大会常务委员会从省监察委员会副主任中决定代理主任的人选"⟩
theorem rule_ee171fc82013_6 (e : Evidence) :
    review check_ee171fc82013_6 e = .recorded ↔ e.scope check_ee171fc82013_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ee171fc82013_6 e = .yes ∧ e.office check_ee171fc82013_6.handling = .yes ∧
      e.action check_ee171fc82013_6.handling = .yes :=
  recorded_iff check_ee171fc82013_6 e
example : tests check_ee171fc82013_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第八条（节选）　在省人民代表大会闭会期间，省高级人民法院院长因故不能担任职务的时候，根据主任会议的提名，由省人民代表大会常务委员会从省高级人民法院副院长中决定代理院长的人选。
明列事项的承办核对
-/
def check_ee171fc82013_8 : Rule :=
  ⟨"在省人民代表大会闭会期间，省高级人民法院院长因故不能担任职务的时候，根据主任会议的提名", .matter, "省人民代表大会常务委员会从省高级人民法院副院长中决定代理院长的人选"⟩
theorem rule_ee171fc82013_8 (e : Evidence) :
    review check_ee171fc82013_8 e = .recorded ↔ e.scope check_ee171fc82013_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ee171fc82013_8 e = .yes ∧ e.office check_ee171fc82013_8.handling = .yes ∧
      e.action check_ee171fc82013_8.handling = .yes :=
  recorded_iff check_ee171fc82013_8 e
example : tests check_ee171fc82013_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第九条（节选）　省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，由省高级人民法院院长提请省人民代表大会常务委员会任免。
明列事项的承办核对
-/
def check_ee171fc82013_9 : Rule :=
  ⟨"省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员", .matter, "省高级人民法院院长提请省人民代表大会常务委员会任免"⟩
theorem rule_ee171fc82013_9 (e : Evidence) :
    review check_ee171fc82013_9 e = .recorded ↔ e.scope check_ee171fc82013_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ee171fc82013_9 e = .yes ∧ e.office check_ee171fc82013_9.handling = .yes ∧
      e.action check_ee171fc82013_9.handling = .yes :=
  recorded_iff check_ee171fc82013_9 e
example : tests check_ee171fc82013_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第十一条（节选）　省人民检察院副检察长、检察委员会委员、检察员，由省人民检察院检察长提请省人民代表大会常务委员会任免。
明列事项的承办核对
-/
def check_ee171fc82013_11 : Rule :=
  ⟨"省人民检察院副检察长、检察委员会委员、检察员", .matter, "省人民检察院检察长提请省人民代表大会常务委员会任免"⟩
theorem rule_ee171fc82013_11 (e : Evidence) :
    review check_ee171fc82013_11 e = .recorded ↔ e.scope check_ee171fc82013_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ee171fc82013_11 e = .yes ∧ e.office check_ee171fc82013_11.handling = .yes ∧
      e.action check_ee171fc82013_11.handling = .yes :=
  recorded_iff check_ee171fc82013_11 e
example : tests check_ee171fc82013_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第二十条（节选）　省人民代表大会常务委员会主任因为健康情况不能工作或者缺位的时候，由常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止。
明列事项的承办核对
-/
def check_ee171fc82013_20 : Rule :=
  ⟨"省人民代表大会常务委员会主任因为健康情况不能工作或者缺位的时候", .matter, "常务委员会在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止"⟩
theorem rule_ee171fc82013_20 (e : Evidence) :
    review check_ee171fc82013_20 e = .recorded ↔ e.scope check_ee171fc82013_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ee171fc82013_20 e = .yes ∧ e.office check_ee171fc82013_20.handling = .yes ∧
      e.action check_ee171fc82013_20.handling = .yes :=
  recorded_iff check_ee171fc82013_20 e
example : tests check_ee171fc82013_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第二十一条（节选）　省人民代表大会常务委员会副秘书长、办公厅和工作委员会主任、副主任的任免，由主任会议提名，常务委员会会议决定。
明列事项的承办核对
-/
def check_ee171fc82013_21 : Rule :=
  ⟨"省人民代表大会常务委员会副秘书长、办公厅和工作委员会主任、副主任的任免", .matter, "主任会议提名，常务委员会会议决定"⟩
theorem rule_ee171fc82013_21 (e : Evidence) :
    review check_ee171fc82013_21 e = .recorded ↔ e.scope check_ee171fc82013_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ee171fc82013_21 e = .yes ∧ e.office check_ee171fc82013_21.handling = .yes ∧
      e.action check_ee171fc82013_21.handling = .yes :=
  recorded_iff check_ee171fc82013_21 e
example : tests check_ee171fc82013_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第三十九条（节选）　省人民代表大会常务委员会组成人员，省长、副省长，省高级人民法院院长，省人民检察院检察长的人选，由主席团或者代表三十人以上书面联名提出。
明列事项的承办核对
-/
def check_c00bf9c04d49_39 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员，省长、副省长，省高级人民法院院长，省人民检察院检察长的人选", .matter, "主席团或者代表三十人以上书面联名提出"⟩
theorem rule_c00bf9c04d49_39 (e : Evidence) :
    review check_c00bf9c04d49_39 e = .recorded ↔ e.scope check_c00bf9c04d49_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c00bf9c04d49_39 e = .yes ∧ e.office check_c00bf9c04d49_39.handling = .yes ∧
      e.action check_c00bf9c04d49_39.handling = .yes :=
  recorded_iff check_c00bf9c04d49_39 e
example : tests check_c00bf9c04d49_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第四十一条（节选）　省人民代表大会常务委员会组成人员，由省人民代表大会在省人民代表大会代表中选举产生。
明列事项的承办核对
-/
def check_c00bf9c04d49_41 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员", .matter, "省人民代表大会在省人民代表大会代表中选举产生"⟩
theorem rule_c00bf9c04d49_41 (e : Evidence) :
    review check_c00bf9c04d49_41 e = .recorded ↔ e.scope check_c00bf9c04d49_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c00bf9c04d49_41 e = .yes ∧ e.office check_c00bf9c04d49_41.handling = .yes ∧
      e.action check_c00bf9c04d49_41.handling = .yes :=
  recorded_iff check_c00bf9c04d49_41 e
example : tests check_c00bf9c04d49_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第四十八条（节选）　大会闭会期间，向省人民代表大会常务委员会提出辞职的，由省人民代表大会常务委员会主任会议将其辞职请求提请省人民代表大会常务委员会会议审议决定。
明示前提的承办核对
-/
def check_c00bf9c04d49_48 : Rule :=
  ⟨"大会闭会期间，向省人民代表大会常务委员会提出辞职的", .ifCase, "省人民代表大会常务委员会主任会议将其辞职请求提请省人民代表大会常务委员会会议审议决定"⟩
theorem rule_c00bf9c04d49_48 (e : Evidence) :
    review check_c00bf9c04d49_48 e = .recorded ↔ e.scope check_c00bf9c04d49_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c00bf9c04d49_48 e = .yes ∧ e.office check_c00bf9c04d49_48.handling = .yes ∧
      e.action check_c00bf9c04d49_48.handling = .yes :=
  recorded_iff check_c00bf9c04d49_48 e
example : tests check_c00bf9c04d49_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第二条（节选）　在本省行政区域内对与劳动者形成劳动关系的国家机关、事业组织、社会团体实施劳动保障监察，由人力资源和社会保障主管部门依照本条例执行。
明列事项的承办核对
-/
def check_03cd4416a7de_2 : Rule :=
  ⟨"在本省行政区域内对与劳动者形成劳动关系的国家机关、事业组织、社会团体实施劳动保障监察", .matter, "人力资源和社会保障主管部门依照本条例执行"⟩
theorem rule_03cd4416a7de_2 (e : Evidence) :
    review check_03cd4416a7de_2 e = .recorded ↔ e.scope check_03cd4416a7de_2.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_03cd4416a7de_2 e = .yes ∧ e.office check_03cd4416a7de_2.handling = .yes ∧
      e.action check_03cd4416a7de_2.handling = .yes :=
  recorded_iff check_03cd4416a7de_2 e
example : tests check_03cd4416a7de_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第七条（节选）　选举委员会设主任委员一人，副主任委员一人至二人，委员若干人，由县级人民代表大会常务委员会主任会议提名，常务委员会任命。
明列事项的承办核对
-/
def check_a29e12877af3_7 : Rule :=
  ⟨"选举委员会设主任委员一人，副主任委员一人至二人，委员若干人", .matter, "县级人民代表大会常务委员会主任会议提名，常务委员会任命"⟩
theorem rule_a29e12877af3_7 (e : Evidence) :
    review check_a29e12877af3_7 e = .recorded ↔ e.scope check_a29e12877af3_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a29e12877af3_7 e = .yes ∧ e.office check_a29e12877af3_7.handling = .yes ∧
      e.action check_a29e12877af3_7.handling = .yes :=
  recorded_iff check_a29e12877af3_7 e
example : tests check_a29e12877af3_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第十一条（节选）　地方各级人民代表大会代表名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
明列事项的承办核对
-/
def check_a29e12877af3_11 : Rule :=
  ⟨"地方各级人民代表大会代表名额", .matter, "本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配"⟩
theorem rule_a29e12877af3_11 (e : Evidence) :
    review check_a29e12877af3_11 e = .recorded ↔ e.scope check_a29e12877af3_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a29e12877af3_11 e = .yes ∧ e.office check_a29e12877af3_11.handling = .yes ∧
      e.action check_a29e12877af3_11.handling = .yes :=
  recorded_iff check_a29e12877af3_11 e
example : tests check_a29e12877af3_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第十八条（节选）　依照《中华人民共和国城市房地产管理法》规定无偿收回土地使用权，给当事人的地上建筑物、其他附着物造成损失的，由收回该幅土地的市、县人民政府给予相应补偿。
明示前提的承办核对
-/
def check_0a05f7f7fd9a_18 : Rule :=
  ⟨"依照《中华人民共和国城市房地产管理法》规定无偿收回土地使用权，给当事人的地上建筑物、其他附着物造成损失的", .ifCase, "收回该幅土地的市、县人民政府给予相应补偿"⟩
theorem rule_0a05f7f7fd9a_18 (e : Evidence) :
    review check_0a05f7f7fd9a_18 e = .recorded ↔ e.scope check_0a05f7f7fd9a_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0a05f7f7fd9a_18 e = .yes ∧ e.office check_0a05f7f7fd9a_18.handling = .yes ∧
      e.action check_0a05f7f7fd9a_18.handling = .yes :=
  recorded_iff check_0a05f7f7fd9a_18 e
example : tests check_0a05f7f7fd9a_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第八条（节选）　居民委员会的换届选举工作，按市、区人民政府或者上级人民政府的部署，在当地人民政府民政主管部门和街道办事处指导下，由选举领导小组组织进行。
明列事项的承办核对
-/
def check_cd1eb8dfc463_8 : Rule :=
  ⟨"居民委员会的换届选举工作，按市、区人民政府或者上级人民政府的部署，在当地人民政府民政主管部门和街道办事处指导下", .matter, "选举领导小组组织进行"⟩
theorem rule_cd1eb8dfc463_8 (e : Evidence) :
    review check_cd1eb8dfc463_8 e = .recorded ↔ e.scope check_cd1eb8dfc463_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cd1eb8dfc463_8 e = .yes ∧ e.office check_cd1eb8dfc463_8.handling = .yes ∧
      e.action check_cd1eb8dfc463_8.handling = .yes :=
  recorded_iff check_cd1eb8dfc463_8 e
example : tests check_cd1eb8dfc463_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第十六条（节选）　居民委员会成员因故出缺的，由居民会议补选。
明示前提的承办核对
-/
def check_cd1eb8dfc463_16 : Rule :=
  ⟨"居民委员会成员因故出缺的", .ifCase, "居民会议补选"⟩
theorem rule_cd1eb8dfc463_16 (e : Evidence) :
    review check_cd1eb8dfc463_16 e = .recorded ↔ e.scope check_cd1eb8dfc463_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cd1eb8dfc463_16 e = .yes ∧ e.office check_cd1eb8dfc463_16.handling = .yes ∧
      e.action check_cd1eb8dfc463_16.handling = .yes :=
  recorded_iff check_cd1eb8dfc463_16 e
example : tests check_cd1eb8dfc463_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三十二条（节选）　企业、事业单位以及机关工会委员会的专职工作人员的工资、奖励、补贴，由所在单位行政统一列支。
明列事项的承办核对
-/
def check_3d0fd4af6e80_32 : Rule :=
  ⟨"企业、事业单位以及机关工会委员会的专职工作人员的工资、奖励、补贴", .matter, "所在单位行政统一列支"⟩
theorem rule_3d0fd4af6e80_32 (e : Evidence) :
    review check_3d0fd4af6e80_32 e = .recorded ↔ e.scope check_3d0fd4af6e80_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3d0fd4af6e80_32 e = .yes ∧ e.office check_3d0fd4af6e80_32.handling = .yes ∧
      e.action check_3d0fd4af6e80_32.handling = .yes :=
  recorded_iff check_3d0fd4af6e80_32 e
example : tests check_3d0fd4af6e80_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第二十条（节选）　游行、示威队伍在道路上行进时的横排宽度，由主管机关在审批集会、游行、示威申请时根据实际情况决定。
明列事项的承办核对
-/
def check_406dceff1c4c_20 : Rule :=
  ⟨"游行、示威队伍在道路上行进时的横排宽度", .matter, "主管机关在审批集会、游行、示威申请时根据实际情况决定"⟩
theorem rule_406dceff1c4c_20 (e : Evidence) :
    review check_406dceff1c4c_20 e = .recorded ↔ e.scope check_406dceff1c4c_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_406dceff1c4c_20 e = .yes ∧ e.office check_406dceff1c4c_20.handling = .yes ∧
      e.action check_406dceff1c4c_20.handling = .yes :=
  recorded_iff check_406dceff1c4c_20 e
example : tests check_406dceff1c4c_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第二十七条（节选）　政府非税收入涉及省与市、县（区）分成的，按照就地缴款、分级划解、及时结算的原则，由财政主管部门按照有关规定及时上解下拨和结算。
明列事项的承办核对
-/
def check_1034aad14dff_27 : Rule :=
  ⟨"政府非税收入涉及省与市、县（区）分成的，按照就地缴款、分级划解、及时结算的原则", .matter, "财政主管部门按照有关规定及时上解下拨和结算"⟩
theorem rule_1034aad14dff_27 (e : Evidence) :
    review check_1034aad14dff_27 e = .recorded ↔ e.scope check_1034aad14dff_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1034aad14dff_27 e = .yes ∧ e.office check_1034aad14dff_27.handling = .yes ∧
      e.action check_1034aad14dff_27.handling = .yes :=
  recorded_iff check_1034aad14dff_27 e
example : tests check_1034aad14dff_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第十六条（节选）　村民委员会的候选人，由登记参加选举的村民直接提名产生。
明列事项的承办核对
-/
def check_996a48c15d98_16 : Rule :=
  ⟨"村民委员会的候选人", .matter, "登记参加选举的村民直接提名产生"⟩
theorem rule_996a48c15d98_16 (e : Evidence) :
    review check_996a48c15d98_16 e = .recorded ↔ e.scope check_996a48c15d98_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_996a48c15d98_16 e = .yes ∧ e.office check_996a48c15d98_16.handling = .yes ∧
      e.action check_996a48c15d98_16.handling = .yes :=
  recorded_iff check_996a48c15d98_16 e
example : tests check_996a48c15d98_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第十八条（节选）　经营性水利工程管理单位管理的水利工程的运行、管理和日常维修养护经费，由水利工程管理单位自行负担。
明列事项的承办核对
-/
def check_1719c6a94816_18 : Rule :=
  ⟨"经营性水利工程管理单位管理的水利工程的运行、管理和日常维修养护经费", .matter, "水利工程管理单位自行负担"⟩
theorem rule_1719c6a94816_18 (e : Evidence) :
    review check_1719c6a94816_18 e = .recorded ↔ e.scope check_1719c6a94816_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1719c6a94816_18 e = .yes ∧ e.office check_1719c6a94816_18.handling = .yes ∧
      e.action check_1719c6a94816_18.handling = .yes :=
  recorded_iff check_1719c6a94816_18 e
example : tests check_1719c6a94816_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第五条（节选）　河道的具体管理范围未划定或者需要变动的，由县级以上人民政府河道主管机关会同有关部门提出，报同级人民政府批准，并立桩定界。
明示前提的承办核对
-/
def check_228549236539_5 : Rule :=
  ⟨"河道的具体管理范围未划定或者需要变动的", .ifCase, "县级以上人民政府河道主管机关会同有关部门提出，报同级人民政府批准，并立桩定界"⟩
theorem rule_228549236539_5 (e : Evidence) :
    review check_228549236539_5 e = .recorded ↔ e.scope check_228549236539_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_228549236539_5 e = .yes ∧ e.office check_228549236539_5.handling = .yes ∧
      e.action check_228549236539_5.handling = .yes :=
  recorded_iff check_228549236539_5 e
example : tests check_228549236539_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第二十四条（节选）　河道清淤和加固堤防取土以及按照防洪规划进行河道整治需占用的土地，由县级以上人民政府调剂解决。
明列事项的承办核对
-/
def check_228549236539_24 : Rule :=
  ⟨"河道清淤和加固堤防取土以及按照防洪规划进行河道整治需占用的土地", .matter, "县级以上人民政府调剂解决"⟩
theorem rule_228549236539_24 (e : Evidence) :
    review check_228549236539_24 e = .recorded ↔ e.scope check_228549236539_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_228549236539_24 e = .yes ∧ e.office check_228549236539_24.handling = .yes ∧
      e.action check_228549236539_24.handling = .yes :=
  recorded_iff check_228549236539_24 e
example : tests check_228549236539_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三十九条（节选）　河道整治和建设工程所需资金除国家安排的部分资金外，按照谁受益谁负担的原则，由受益单位和个人合理负担。
明列事项的承办核对
-/
def check_228549236539_39 : Rule :=
  ⟨"河道整治和建设工程所需资金除国家安排的部分资金外，按照谁受益谁负担的原则", .matter, "受益单位和个人合理负担"⟩
theorem rule_228549236539_39 (e : Evidence) :
    review check_228549236539_39 e = .recorded ↔ e.scope check_228549236539_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_228549236539_39 e = .yes ∧ e.office check_228549236539_39.handling = .yes ∧
      e.action check_228549236539_39.handling = .yes :=
  recorded_iff check_228549236539_39 e
example : tests check_228549236539_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第七条（节选）　配套设施不齐全、环境质量较差且未实行物业管理的原有住宅小区，由所在地的市、县（区）人民政府区分情况采取措施进行整治改造，逐步实行物业管理。
明列事项的承办核对
-/
def check_6f620ce6e5e2_7 : Rule :=
  ⟨"配套设施不齐全、环境质量较差且未实行物业管理的原有住宅小区", .matter, "所在地的市、县（区）人民政府区分情况采取措施进行整治改造，逐步实行物业管理"⟩
theorem rule_6f620ce6e5e2_7 (e : Evidence) :
    review check_6f620ce6e5e2_7 e = .recorded ↔ e.scope check_6f620ce6e5e2_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6f620ce6e5e2_7 e = .yes ∧ e.office check_6f620ce6e5e2_7.handling = .yes ∧
      e.action check_6f620ce6e5e2_7.handling = .yes :=
  recorded_iff check_6f620ce6e5e2_7 e
example : tests check_6f620ce6e5e2_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第十四条（节选）　在本省行政区域内勘查矿产资源，由省人民政府地质矿产主管部门审批登记，颁发勘查许可证。
明列事项的承办核对
-/
def check_bf45389dc0e3_14 : Rule :=
  ⟨"在本省行政区域内勘查矿产资源", .matter, "省人民政府地质矿产主管部门审批登记，颁发勘查许可证"⟩
theorem rule_bf45389dc0e3_14 (e : Evidence) :
    review check_bf45389dc0e3_14 e = .recorded ↔ e.scope check_bf45389dc0e3_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bf45389dc0e3_14 e = .yes ∧ e.office check_bf45389dc0e3_14.handling = .yes ∧
      e.action check_bf45389dc0e3_14.handling = .yes :=
  recorded_iff check_bf45389dc0e3_14 e
example : tests check_bf45389dc0e3_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第十九条（节选）　省人民代表大会常务委员会立法规划和年度立法计划在实施中需要根据经济社会发展、全面深化改革要求、国家立法情况以及人大代表议案和建议等实际情况进行调整的，由常务委员会法制工作机构根据省人民代表大会专门委员会、常务委员会工作机构和有关方面的意见建议，提出意见，报请主任会议决定。
明示前提的承办核对
-/
def check_797d3d25c0f4_19 : Rule :=
  ⟨"省人民代表大会常务委员会立法规划和年度立法计划在实施中需要根据经济社会发展、全面深化改革要求、国家立法情况以及人大代表议案和建议等实际情况进行调整的", .ifCase, "常务委员会法制工作机构根据省人民代表大会专门委员会、常务委员会工作机构和有关方面的意见建议，提出意见，报请主任会议决定"⟩
theorem rule_797d3d25c0f4_19 (e : Evidence) :
    review check_797d3d25c0f4_19 e = .recorded ↔ e.scope check_797d3d25c0f4_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_797d3d25c0f4_19 e = .yes ∧ e.office check_797d3d25c0f4_19.handling = .yes ∧
      e.action check_797d3d25c0f4_19.handling = .yes :=
  recorded_iff check_797d3d25c0f4_19 e
example : tests check_797d3d25c0f4_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第二十五条（节选）　职工代表大会闭会期间，除确需提交职工代表大会讨论审议的事项外，其他需要临时决定的重要问题，由企业、事业单位以及其他组织工会召集职工代表团（组）长和专门委员会或者专门小组负责人联席会议协商处理，并提请下一次职工代表大会确认。
明列事项的承办核对
-/
def check_e4717c4274ad_25 : Rule :=
  ⟨"职工代表大会闭会期间，除确需提交职工代表大会讨论审议的事项外，其他需要临时决定的重要问题", .matter, "企业、事业单位以及其他组织工会召集职工代表团（组）长和专门委员会或者专门小组负责人联席会议协商处理，并提请下一次职工代表大会确认"⟩
theorem rule_e4717c4274ad_25 (e : Evidence) :
    review check_e4717c4274ad_25 e = .recorded ↔ e.scope check_e4717c4274ad_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e4717c4274ad_25 e = .yes ∧ e.office check_e4717c4274ad_25.handling = .yes ∧
      e.action check_e4717c4274ad_25.handling = .yes :=
  recorded_iff check_e4717c4274ad_25 e
example : tests check_e4717c4274ad_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第十六条（节选）　尚未建立工会的企业，由职工推举的代表与企业签订。
明列事项的承办核对
-/
def check_a9f5c93d8fb4_16 : Rule :=
  ⟨"尚未建立工会的企业", .matter, "职工推举的代表与企业签订"⟩
theorem rule_a9f5c93d8fb4_16 (e : Evidence) :
    review check_a9f5c93d8fb4_16 e = .recorded ↔ e.scope check_a9f5c93d8fb4_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a9f5c93d8fb4_16 e = .yes ∧ e.office check_a9f5c93d8fb4_16.handling = .yes ∧
      e.action check_a9f5c93d8fb4_16.handling = .yes :=
  recorded_iff check_a9f5c93d8fb4_16 e
example : tests check_a9f5c93d8fb4_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第二十四条（节选）　情节严重的，由省盐业主管机构取消其食盐定点生产资格或者食盐批发资格。
明示前提的承办核对
-/
def check_b01f28c022a5_24 : Rule :=
  ⟨"情节严重的", .ifCase, "省盐业主管机构取消其食盐定点生产资格或者食盐批发资格"⟩
theorem rule_b01f28c022a5_24 (e : Evidence) :
    review check_b01f28c022a5_24 e = .recorded ↔ e.scope check_b01f28c022a5_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b01f28c022a5_24 e = .yes ∧ e.office check_b01f28c022a5_24.handling = .yes ∧
      e.action check_b01f28c022a5_24.handling = .yes :=
  recorded_iff check_b01f28c022a5_24 e
example : tests check_b01f28c022a5_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
