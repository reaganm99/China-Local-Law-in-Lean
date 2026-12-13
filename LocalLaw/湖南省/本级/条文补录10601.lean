import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第十三条（节选）　在省人民代表大会闭会期间，常务委员会主任因为健康情况不能工作或者缺位的时候，由常务委员会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止。
明列事项的承办核对
-/
def check_6b30b4b9e108_13 : Rule :=
  ⟨"在省人民代表大会闭会期间，常务委员会主任因为健康情况不能工作或者缺位的时候", .matter, "常务委员会根据主任会议提名，在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止"⟩
theorem rule_6b30b4b9e108_13 (e : Evidence) :
    review check_6b30b4b9e108_13 e = .recorded ↔ e.scope check_6b30b4b9e108_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6b30b4b9e108_13 e = .yes ∧ e.office check_6b30b4b9e108_13.handling = .yes ∧
      e.action check_6b30b4b9e108_13.handling = .yes :=
  recorded_iff check_6b30b4b9e108_13 e
example : tests check_6b30b4b9e108_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第六十条（节选）　报请批准的地方性法规和自治条例、单行条例经常务委员会批准后，由报请批准机关发布公告予以公布，并在公告上注明批准机关和批准时间。
所列节点之后的承办核对
-/
def check_fc8a9b27dd84_60 : Rule :=
  ⟨"报请批准的地方性法规和自治条例、单行条例经常务委员会批准后", .later, "报请批准机关发布公告予以公布，并在公告上注明批准机关和批准时间"⟩
theorem rule_fc8a9b27dd84_60 (e : Evidence) :
    review check_fc8a9b27dd84_60 e = .recorded ↔ e.scope check_fc8a9b27dd84_60.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fc8a9b27dd84_60 e = .yes ∧ e.office check_fc8a9b27dd84_60.handling = .yes ∧
      e.action check_fc8a9b27dd84_60.handling = .yes :=
  recorded_iff check_fc8a9b27dd84_60 e
example : tests check_fc8a9b27dd84_60 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第二十条（节选）　扩大规模或者提高标准增加的投资，由当地人民政府自行解决。
明列事项的承办核对
-/
def check_154248f7cd84_20 : Rule :=
  ⟨"扩大规模或者提高标准增加的投资", .matter, "当地人民政府自行解决"⟩
theorem rule_154248f7cd84_20 (e : Evidence) :
    review check_154248f7cd84_20 e = .recorded ↔ e.scope check_154248f7cd84_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_154248f7cd84_20 e = .yes ∧ e.office check_154248f7cd84_20.handling = .yes ∧
      e.action check_154248f7cd84_20.handling = .yes :=
  recorded_iff check_154248f7cd84_20 e
example : tests check_154248f7cd84_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第四十四条（节选）　对本条例实施以前以农业生产安置、缺乏基本生存条件的农村移民，通过采取本条例第四十二条、第四十三条规定的办法仍不能脱贫的，由省人民政府制定规划，积极创造条件，分步组织异地重新安置。
明示前提的承办核对
-/
def check_154248f7cd84_44 : Rule :=
  ⟨"对本条例实施以前以农业生产安置、缺乏基本生存条件的农村移民，通过采取本条例第四十二条、第四十三条规定的办法仍不能脱贫的", .ifCase, "省人民政府制定规划，积极创造条件，分步组织异地重新安置"⟩
theorem rule_154248f7cd84_44 (e : Evidence) :
    review check_154248f7cd84_44 e = .recorded ↔ e.scope check_154248f7cd84_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_154248f7cd84_44 e = .yes ∧ e.office check_154248f7cd84_44.handling = .yes ∧
      e.action check_154248f7cd84_44.handling = .yes :=
  recorded_iff check_154248f7cd84_44 e
example : tests check_154248f7cd84_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第二十九条（节选）　宗教教职人员到省外主持或者参与主持宗教活动以及外省宗教教职人员来本省主持或者参与主持宗教活动，由其所属的宗教团体报省宗教团体同意，并报省人民政府宗教事务部门备案。
明列事项的承办核对
-/
def check_39a4b2aab65b_29 : Rule :=
  ⟨"宗教教职人员到省外主持或者参与主持宗教活动以及外省宗教教职人员来本省主持或者参与主持宗教活动", .matter, "其所属的宗教团体报省宗教团体同意，并报省人民政府宗教事务部门备案"⟩
theorem rule_39a4b2aab65b_29 (e : Evidence) :
    review check_39a4b2aab65b_29 e = .recorded ↔ e.scope check_39a4b2aab65b_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_39a4b2aab65b_29 e = .yes ∧ e.office check_39a4b2aab65b_29.handling = .yes ∧
      e.action check_39a4b2aab65b_29.handling = .yes :=
  recorded_iff check_39a4b2aab65b_29 e
example : tests check_39a4b2aab65b_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第十四条（节选）　经省人民政府认定的省级历史文化名城、名镇、名村、历史文化街区的保护规划，由所在地城市、县人民政府负责组织编制，报省人民政府审批。
明列事项的承办核对
-/
def check_b1c5fb2e22f5_14 : Rule :=
  ⟨"经省人民政府认定的省级历史文化名城、名镇、名村、历史文化街区的保护规划", .matter, "所在地城市、县人民政府负责组织编制，报省人民政府审批"⟩
theorem rule_b1c5fb2e22f5_14 (e : Evidence) :
    review check_b1c5fb2e22f5_14 e = .recorded ↔ e.scope check_b1c5fb2e22f5_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b1c5fb2e22f5_14 e = .yes ∧ e.office check_b1c5fb2e22f5_14.handling = .yes ∧
      e.action check_b1c5fb2e22f5_14.handling = .yes :=
  recorded_iff check_b1c5fb2e22f5_14 e
example : tests check_b1c5fb2e22f5_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第六条（节选）　居民委员会的设立、撤销、规模调整，由不设区的市、市辖区、县人民政府决定，报省民政部门备案。
明列事项的承办核对
-/
def check_6751b24836d2_6 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整", .matter, "不设区的市、市辖区、县人民政府决定，报省民政部门备案"⟩
theorem rule_6751b24836d2_6 (e : Evidence) :
    review check_6751b24836d2_6 e = .recorded ↔ e.scope check_6751b24836d2_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6751b24836d2_6 e = .yes ∧ e.office check_6751b24836d2_6.handling = .yes ∧
      e.action check_6751b24836d2_6.handling = .yes :=
  recorded_iff check_6751b24836d2_6 e
example : tests check_6751b24836d2_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第十条（节选）　国家支付工资的中小学教师自然减员，由县级以上人民政府教育、人事行政部门从国家补助、集体支付工资的合格教师和具有相应学历、经过培训的合格人员中补充。
明列事项的承办核对
-/
def check_971b2ff5f8e6_10 : Rule :=
  ⟨"国家支付工资的中小学教师自然减员", .matter, "县级以上人民政府教育、人事行政部门从国家补助、集体支付工资的合格教师和具有相应学历、经过培训的合格人员中补充"⟩
theorem rule_971b2ff5f8e6_10 (e : Evidence) :
    review check_971b2ff5f8e6_10 e = .recorded ↔ e.scope check_971b2ff5f8e6_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_971b2ff5f8e6_10 e = .yes ∧ e.office check_971b2ff5f8e6_10.handling = .yes ∧
      e.action check_971b2ff5f8e6_10.handling = .yes :=
  recorded_iff check_971b2ff5f8e6_10 e
example : tests check_971b2ff5f8e6_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第九条（节选）　洞庭湖、湘江、资江、沅江、澧水干流和汨罗江、新墙河以及省人民政府确认的其他重要江河、湖泊的水功能区划，由省人民政府水行政主管部门会同省生态环境行政主管部门和有关部门拟定，报省人民政府批准，并报国务院水行政主管部门和生态环境行政主管部门备案。
明列事项的承办核对
-/
def check_85db4955626b_9 : Rule :=
  ⟨"洞庭湖、湘江、资江、沅江、澧水干流和汨罗江、新墙河以及省人民政府确认的其他重要江河、湖泊的水功能区划", .matter, "省人民政府水行政主管部门会同省生态环境行政主管部门和有关部门拟定，报省人民政府批准，并报国务院水行政主管部门和生态环境行政主管部门备案"⟩
theorem rule_85db4955626b_9 (e : Evidence) :
    review check_85db4955626b_9 e = .recorded ↔ e.scope check_85db4955626b_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_85db4955626b_9 e = .yes ∧ e.office check_85db4955626b_9.handling = .yes ∧
      e.action check_85db4955626b_9.handling = .yes :=
  recorded_iff check_85db4955626b_9 e
example : tests check_85db4955626b_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省林业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478de8c5076a
原文节选
第十一条（节选）　树龄在一百年以上或者珍稀名贵、具有历史价值、重要纪念意义的古树名木，由县级以上人民政府林业主管部门或者其他有关主管部门按照职责进行登记，建立档案，设立标志，落实管护责任单位。
明列事项的承办核对
-/
def check_fd04f3864540_11 : Rule :=
  ⟨"树龄在一百年以上或者珍稀名贵、具有历史价值、重要纪念意义的古树名木", .matter, "县级以上人民政府林业主管部门或者其他有关主管部门按照职责进行登记，建立档案，设立标志，落实管护责任单位"⟩
theorem rule_fd04f3864540_11 (e : Evidence) :
    review check_fd04f3864540_11 e = .recorded ↔ e.scope check_fd04f3864540_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fd04f3864540_11 e = .yes ∧ e.office check_fd04f3864540_11.handling = .yes ∧
      e.action check_fd04f3864540_11.handling = .yes :=
  recorded_iff check_fd04f3864540_11 e
example : tests check_fd04f3864540_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第二十八条（节选）　韶山风景名胜区内的交通、服务等项目，由韶山市人民政府依照有关法律法规和韶山风景名胜区规划，实行特许经营。
明列事项的承办核对
-/
def check_0810c7e216df_28 : Rule :=
  ⟨"韶山风景名胜区内的交通、服务等项目", .matter, "韶山市人民政府依照有关法律法规和韶山风景名胜区规划，实行特许经营"⟩
theorem rule_0810c7e216df_28 (e : Evidence) :
    review check_0810c7e216df_28 e = .recorded ↔ e.scope check_0810c7e216df_28.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0810c7e216df_28 e = .yes ∧ e.office check_0810c7e216df_28.handling = .yes ∧
      e.action check_0810c7e216df_28.handling = .yes :=
  recorded_iff check_0810c7e216df_28 e
example : tests check_0810c7e216df_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
