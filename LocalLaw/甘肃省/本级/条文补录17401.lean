import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第五十九条（节选）　法律、行政法规对中医药领域执业医师、药品和医疗机构管理等另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_67c369af68a3_59 : Rule :=
  ⟨"法律、行政法规对中医药领域执业医师、药品和医疗机构管理等另有规定的", "从其规定", .referral⟩
theorem rule_67c369af68a3_59 (e : Evidence) :
    applyRule check_67c369af68a3_59 e = result check_67c369af68a3_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67c369af68a3_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67c369af68a3_59.response = .yes :=
  triggered_iff check_67c369af68a3_59 e
example : tests check_67c369af68a3_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第五十四条（节选）　学校教职工未依法履行职责的，由学校给予批评教育；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a5c6ea98f137_54 : Rule :=
  ⟨"学校教职工未依法履行职责的", "由学校给予批评教育", .assignment⟩
theorem rule_a5c6ea98f137_54 (e : Evidence) :
    applyRule check_a5c6ea98f137_54 e = result check_a5c6ea98f137_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5c6ea98f137_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5c6ea98f137_54.response = .yes :=
  triggered_iff check_a5c6ea98f137_54 e
example : tests check_a5c6ea98f137_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、行政法规已有处罚规定的，依照其规定执行。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_8a8a1fd97796_41 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、行政法规已有处罚规定的", "依照其规定执行", .referral⟩
theorem rule_8a8a1fd97796_41 (e : Evidence) :
    applyRule check_8a8a1fd97796_41 e = result check_8a8a1fd97796_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8a8a1fd97796_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8a8a1fd97796_41.response = .yes :=
  triggered_iff check_8a8a1fd97796_41 e
example : tests check_8a8a1fd97796_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二十五条（节选）　无工作单位基本生活受到影响且发生困难的，由民政部门按照规定纳入相应社会救助范围。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_17d1838a5481_25 : Rule :=
  ⟨"无工作单位基本生活受到影响且发生困难的", "由民政部门按照规定纳入相应社会救助范围", .assignment⟩
theorem rule_17d1838a5481_25 (e : Evidence) :
    applyRule check_17d1838a5481_25 e = result check_17d1838a5481_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_17d1838a5481_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_17d1838a5481_25.response = .yes :=
  triggered_iff check_17d1838a5481_25 e
example : tests check_17d1838a5481_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第七十九条（节选）　尚不构成犯罪的，由有关部门依法给予行政处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4bc68c1b298e_79 : Rule :=
  ⟨"尚不构成犯罪的", "由有关部门依法给予行政处罚", .assignment⟩
theorem rule_4bc68c1b298e_79 (e : Evidence) :
    applyRule check_4bc68c1b298e_79 e = result check_4bc68c1b298e_79.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4bc68c1b298e_79.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4bc68c1b298e_79.response = .yes :=
  triggered_iff check_4bc68c1b298e_79 e
example : tests check_4bc68c1b298e_79 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第八十六条（节选）　情节严重的，由宗教事务部门建议有关宗教团体、宗教院校或者宗教活动场所暂停其主持教务活动或者取消其宗教教职人员身份，并追究有关宗教团体、宗教院校或者宗教活动场所负责人的责任；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4bc68c1b298e_86 : Rule :=
  ⟨"情节严重的", "由宗教事务部门建议有关宗教团体、宗教院校或者宗教活动场所暂停其主持教务活动或者取消其宗教教职人员身份，并追究有关宗教团体、宗教院校或者宗教活动场所负责人的责任", .assignment⟩
theorem rule_4bc68c1b298e_86 (e : Evidence) :
    applyRule check_4bc68c1b298e_86 e = result check_4bc68c1b298e_86.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4bc68c1b298e_86.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4bc68c1b298e_86.response = .yes :=
  triggered_iff check_4bc68c1b298e_86 e
example : tests check_4bc68c1b298e_86 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第十二条（节选）　选区选举领导小组成员应由上一级选举工作机构与选区各单位、居民委员会或者村民委员会、村民小组民主协商产生后，由选举委员会决定。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c41837ddbaee_12 : Rule :=
  ⟨"选区选举领导小组成员应由上一级选举工作机构与选区各单位、居民委员会或者村民委员会、村民小组民主协商产生后", "由选举委员会决定", .assignment⟩
theorem rule_c41837ddbaee_12 (e : Evidence) :
    applyRule check_c41837ddbaee_12 e = result check_c41837ddbaee_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c41837ddbaee_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c41837ddbaee_12.response = .yes :=
  triggered_iff check_c41837ddbaee_12 e
example : tests check_c41837ddbaee_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第二十二条（节选）　情节严重，构成犯罪的，由司法机关依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3ffcf0a7a46a_22 : Rule :=
  ⟨"情节严重，构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_3ffcf0a7a46a_22 (e : Evidence) :
    applyRule check_3ffcf0a7a46a_22 e = result check_3ffcf0a7a46a_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3ffcf0a7a46a_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3ffcf0a7a46a_22.response = .yes :=
  triggered_iff check_3ffcf0a7a46a_22 e
example : tests check_3ffcf0a7a46a_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第七十八条（节选）　对违法犯罪的未成年人依法处罚后，在升学、就业等方面不得歧视。
条件或办理时点对应的完整前件与禁止分支
-/
def check_48f5db816f89_78 : Rule :=
  ⟨"对违法犯罪的未成年人依法处罚后", "在升学、就业等方面不得歧视", .ban⟩
theorem rule_48f5db816f89_78 (e : Evidence) :
    applyRule check_48f5db816f89_78 e = result check_48f5db816f89_78.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_48f5db816f89_78.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_48f5db816f89_78.response = .yes :=
  triggered_iff check_48f5db816f89_78 e
example : tests check_48f5db816f89_78 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第二十四条（节选）　省属及中央在甘矿山企业的，由管理矿山企业的省级主管部门写出《报告书》，以上两种《报告书》均应当报省劳动行政主管部门审查批复结案，并由省劳动行政主管部门报省人民政府和国务院劳动行政主管部门备案；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_921601252106_24 : Rule :=
  ⟨"省属及中央在甘矿山企业的", "由管理矿山企业的省级主管部门写出《报告书》，以上两种《报告书》均应当报省劳动行政主管部门审查批复结案，并由省劳动行政主管部门报省人民政府和国务院劳动行政主管部门备案", .assignment⟩
theorem rule_921601252106_24 (e : Evidence) :
    applyRule check_921601252106_24 e = result check_921601252106_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_921601252106_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_921601252106_24.response = .yes :=
  triggered_iff check_921601252106_24 e
example : tests check_921601252106_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第四十五条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_844369fb9bf6_45 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关依法处理", .assignment⟩
theorem rule_844369fb9bf6_45 (e : Evidence) :
    applyRule check_844369fb9bf6_45 e = result check_844369fb9bf6_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_844369fb9bf6_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_844369fb9bf6_45.response = .yes :=
  triggered_iff check_844369fb9bf6_45 e
example : tests check_844369fb9bf6_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第四十五条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_6171613955d9_45 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关依法处理", .assignment⟩
theorem rule_6171613955d9_45 (e : Evidence) :
    applyRule check_6171613955d9_45 e = result check_6171613955d9_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6171613955d9_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6171613955d9_45.response = .yes :=
  triggered_iff check_6171613955d9_45 e
example : tests check_6171613955d9_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第六条（节选）　医学上确有需要鉴定胎儿性别的，应当由省卫生行政部门批准的从事医学需要鉴定胎儿性别业务的医疗保健机构或者计划生育技术服务机构实施，并由实施机构组织三名以上的专家进行集体审核、诊断，出具医学鉴定证明。
条件或办理时点对应的完整前件与应办分支
-/
def check_53e39423bf9b_6 : Rule :=
  ⟨"医学上确有需要鉴定胎儿性别的", "应当由省卫生行政部门批准的从事医学需要鉴定胎儿性别业务的医疗保健机构或者计划生育技术服务机构实施，并由实施机构组织三名以上的专家进行集体审核、诊断，出具医学鉴定证明", .duty⟩
theorem rule_53e39423bf9b_6 (e : Evidence) :
    applyRule check_53e39423bf9b_6 e = result check_53e39423bf9b_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_53e39423bf9b_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_53e39423bf9b_6.response = .yes :=
  triggered_iff check_53e39423bf9b_6 e
example : tests check_53e39423bf9b_6 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第二十九条（节选）　有关鼠疫的预防和控制，法律、行政法规已有或者另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_56fc0a052800_29 : Rule :=
  ⟨"有关鼠疫的预防和控制，法律、行政法规已有或者另有规定的", "从其规定", .referral⟩
theorem rule_56fc0a052800_29 (e : Evidence) :
    applyRule check_56fc0a052800_29 e = result check_56fc0a052800_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_56fc0a052800_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_56fc0a052800_29.response = .yes :=
  triggered_iff check_56fc0a052800_29 e
example : tests check_56fc0a052800_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
