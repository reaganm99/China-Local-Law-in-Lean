import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第五十九条（节选）　违反本条例第二十七条规定，在中药材种植养殖过程中使用剧毒、高毒农药的，由农业农村部门依法查处。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d630eb2dfddc_59 : Rule :=
  ⟨"违反本条例第二十七条规定，在中药材种植养殖过程中使用剧毒、高毒农药的", "由农业农村部门依法查处", .assignment⟩
theorem rule_d630eb2dfddc_59 (e : Evidence) :
    applyRule check_d630eb2dfddc_59 e = result check_d630eb2dfddc_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d630eb2dfddc_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d630eb2dfddc_59.response = .yes :=
  triggered_iff check_d630eb2dfddc_59 e
example : tests check_d630eb2dfddc_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第五十一条（节选）　法律、法规对警车、消防车、救护车、工程救险车等特种车辆通行公路另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_bd6e978d743a_51 : Rule :=
  ⟨"法律、法规对警车、消防车、救护车、工程救险车等特种车辆通行公路另有规定的", "从其规定", .referral⟩
theorem rule_bd6e978d743a_51 (e : Evidence) :
    applyRule check_bd6e978d743a_51 e = result check_bd6e978d743a_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd6e978d743a_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd6e978d743a_51.response = .yes :=
  triggered_iff check_bd6e978d743a_51 e
example : tests check_bd6e978d743a_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第三十九条（节选）　违反本条例规定，出售、饲养烈性犬等危险犬只的，由公安机关处警告；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_94ba3c592b64_39 : Rule :=
  ⟨"违反本条例规定，出售、饲养烈性犬等危险犬只的", "由公安机关处警告", .assignment⟩
theorem rule_94ba3c592b64_39 (e : Evidence) :
    applyRule check_94ba3c592b64_39 e = result check_94ba3c592b64_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94ba3c592b64_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94ba3c592b64_39.response = .yes :=
  triggered_iff check_94ba3c592b64_39 e
example : tests check_94ba3c592b64_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第三十一条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次书面提出审查建议的，经备案审查工作机构研究，认为确有必要重新审查的，依照本条例的有关规定启动审查程序。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_db50c4654fe3_31 : Rule :=
  ⟨"审查建议提起人对审查结论有异议，补充新的理由后再次书面提出审查建议的，经备案审查工作机构研究，认为确有必要重新审查的", "依照本条例的有关规定启动审查程序", .referral⟩
theorem rule_db50c4654fe3_31 (e : Evidence) :
    applyRule check_db50c4654fe3_31 e = result check_db50c4654fe3_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db50c4654fe3_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db50c4654fe3_31.response = .yes :=
  triggered_iff check_db50c4654fe3_31 e
example : tests check_db50c4654fe3_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第六十一条（节选）　经人大常委会依法作出纠正决定的，或者经审查，规范性文件明显违反法律、法规规定并造成严重后果的，依照相关法律法规规定追究直接负责的主管人员和其他直接责任人员的责任，或者建议有权机关依法给予处分。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_db50c4654fe3_61 : Rule :=
  ⟨"经人大常委会依法作出纠正决定的，或者经审查，规范性文件明显违反法律、法规规定并造成严重后果的", "依照相关法律法规规定追究直接负责的主管人员和其他直接责任人员的责任，或者建议有权机关依法给予处分", .referral⟩
theorem rule_db50c4654fe3_61 (e : Evidence) :
    applyRule check_db50c4654fe3_61 e = result check_db50c4654fe3_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db50c4654fe3_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db50c4654fe3_61.response = .yes :=
  triggered_iff check_db50c4654fe3_61 e
example : tests check_db50c4654fe3_61 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第十四条（节选）　对他人捐赠的财产另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e7d876fb22de_14 : Rule :=
  ⟨"对他人捐赠的财产另有约定的", "从其约定", .referral⟩
theorem rule_e7d876fb22de_14 (e : Evidence) :
    applyRule check_e7d876fb22de_14 e = result check_e7d876fb22de_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e7d876fb22de_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e7d876fb22de_14.response = .yes :=
  triggered_iff check_e7d876fb22de_14 e
example : tests check_e7d876fb22de_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第六十条（节选）　特定问题调查委员会在调查中，遇到阻力或者受到干扰时，有权要求有关机关予以排除。
条件或办理时点对应的完整前件与行权分支
-/
def check_5da8a2c44507_60 : Rule :=
  ⟨"特定问题调查委员会在调查中，遇到阻力或者受到干扰时", "有权要求有关机关予以排除", .right⟩
theorem rule_5da8a2c44507_60 (e : Evidence) :
    applyRule check_5da8a2c44507_60 e = result check_5da8a2c44507_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5da8a2c44507_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5da8a2c44507_60.response = .yes :=
  triggered_iff check_5da8a2c44507_60 e
example : tests check_5da8a2c44507_60 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第四十条（节选）　阻碍渔业行政执法人员依法执行公务的，盗窃、哄抢或者破坏渔具、渔船、渔获物的，由公安机关依照《中华人民共和国治安管理处罚法》处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d8770e9b5b00_40 : Rule :=
  ⟨"阻碍渔业行政执法人员依法执行公务的，盗窃、哄抢或者破坏渔具、渔船、渔获物的", "由公安机关依照《中华人民共和国治安管理处罚法》处罚", .assignment⟩
theorem rule_d8770e9b5b00_40 (e : Evidence) :
    applyRule check_d8770e9b5b00_40 e = result check_d8770e9b5b00_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d8770e9b5b00_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d8770e9b5b00_40.response = .yes :=
  triggered_iff check_d8770e9b5b00_40 e
example : tests check_d8770e9b5b00_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第十七条（节选）　游行队伍在行进中遇有前方路段临时发生自然灾害事故、交通事故及其他治安灾害事故，或者游行队伍之间、游行队伍与围观群众之间发生严重冲突和混乱，以及突然发生其他不可预料的情况，致使游行队伍不能按照许可的路线行进时，人民警察现场负责人有权临时决定改变游行队伍的行进路线。
条件或办理时点对应的完整前件与行权分支
-/
def check_bdcd4dad9c90_17 : Rule :=
  ⟨"游行队伍在行进中遇有前方路段临时发生自然灾害事故、交通事故及其他治安灾害事故，或者游行队伍之间、游行队伍与围观群众之间发生严重冲突和混乱，以及突然发生其他不可预料的情况，致使游行队伍不能按照许可的路线行进时", "人民警察现场负责人有权临时决定改变游行队伍的行进路线", .right⟩
theorem rule_bdcd4dad9c90_17 (e : Evidence) :
    applyRule check_bdcd4dad9c90_17 e = result check_bdcd4dad9c90_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bdcd4dad9c90_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bdcd4dad9c90_17.response = .yes :=
  triggered_iff check_bdcd4dad9c90_17 e
example : tests check_bdcd4dad9c90_17 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第五十一条（节选）　违反治安管理规定的，由公安机关依法处理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5dc78122069b_51 : Rule :=
  ⟨"违反治安管理规定的", "由公安机关依法处理", .assignment⟩
theorem rule_5dc78122069b_51 (e : Evidence) :
    applyRule check_5dc78122069b_51 e = result check_5dc78122069b_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5dc78122069b_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5dc78122069b_51.response = .yes :=
  triggered_iff check_5dc78122069b_51 e
example : tests check_5dc78122069b_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第五十三条（节选）　违反治安管理规定的，由公安机关依法处理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_8932e57a0540_53 : Rule :=
  ⟨"违反治安管理规定的", "由公安机关依法处理", .assignment⟩
theorem rule_8932e57a0540_53 (e : Evidence) :
    applyRule check_8932e57a0540_53 e = result check_8932e57a0540_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8932e57a0540_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8932e57a0540_53.response = .yes :=
  triggered_iff check_8932e57a0540_53 e
example : tests check_8932e57a0540_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第六条（节选）　以营利为目的，为赌博提供条件，或者参与赌博，屡教不改的，按照《中华人民共和国治安管理处罚法》的规定处理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e75967f0f818_6 : Rule :=
  ⟨"以营利为目的，为赌博提供条件，或者参与赌博，屡教不改的", "按照《中华人民共和国治安管理处罚法》的规定处理", .referral⟩
theorem rule_e75967f0f818_6 (e : Evidence) :
    applyRule check_e75967f0f818_6 e = result check_e75967f0f818_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e75967f0f818_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e75967f0f818_6.response = .yes :=
  triggered_iff check_e75967f0f818_6 e
example : tests check_e75967f0f818_6 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三十一条（节选）　标准化工作中涉及国家秘密的，适用《中华人民共和国保守国家秘密法》的规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_3439c55e06f6_31 : Rule :=
  ⟨"标准化工作中涉及国家秘密的", "适用《中华人民共和国保守国家秘密法》的规定", .referral⟩
theorem rule_3439c55e06f6_31 (e : Evidence) :
    applyRule check_3439c55e06f6_31 e = result check_3439c55e06f6_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3439c55e06f6_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3439c55e06f6_31.response = .yes :=
  triggered_iff check_3439c55e06f6_31 e
example : tests check_3439c55e06f6_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第四十二条（节选）　被决定强制隔离戒毒的人员涉嫌犯罪被拘留、逮捕的，可以由公安机关执行。
条件或办理时点对应的完整前件与可选分支
-/
def check_ed1e06f43f4a_42 : Rule :=
  ⟨"被决定强制隔离戒毒的人员涉嫌犯罪被拘留、逮捕的", "可以由公安机关执行", .option⟩
theorem rule_ed1e06f43f4a_42 (e : Evidence) :
    applyRule check_ed1e06f43f4a_42 e = result check_ed1e06f43f4a_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed1e06f43f4a_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed1e06f43f4a_42.response = .yes :=
  triggered_iff check_ed1e06f43f4a_42 e
example : tests check_ed1e06f43f4a_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第五十五条（节选）　娱乐场所、旅馆、会所、洗浴等经营服务场所未建立内部禁毒责任制和巡查制度的，由公安机关给予警告，并责令限期改正；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ed1e06f43f4a_55 : Rule :=
  ⟨"娱乐场所、旅馆、会所、洗浴等经营服务场所未建立内部禁毒责任制和巡查制度的", "由公安机关给予警告，并责令限期改正", .assignment⟩
theorem rule_ed1e06f43f4a_55 (e : Evidence) :
    applyRule check_ed1e06f43f4a_55 e = result check_ed1e06f43f4a_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed1e06f43f4a_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed1e06f43f4a_55.response = .yes :=
  triggered_iff check_ed1e06f43f4a_55 e
example : tests check_ed1e06f43f4a_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第二十八条（节选）　确实无法清退的，按照有关规定上缴国库。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_c7cd60342733_28 : Rule :=
  ⟨"确实无法清退的", "按照有关规定上缴国库", .referral⟩
theorem rule_c7cd60342733_28 (e : Evidence) :
    applyRule check_c7cd60342733_28 e = result check_c7cd60342733_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7cd60342733_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7cd60342733_28.response = .yes :=
  triggered_iff check_c7cd60342733_28 e
example : tests check_c7cd60342733_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第二十四条（节选）　未构成犯罪的，由所在单位给予行政处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_8424cf1e4166_24 : Rule :=
  ⟨"未构成犯罪的", "由所在单位给予行政处分", .assignment⟩
theorem rule_8424cf1e4166_24 (e : Evidence) :
    applyRule check_8424cf1e4166_24 e = result check_8424cf1e4166_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8424cf1e4166_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8424cf1e4166_24.response = .yes :=
  triggered_iff check_8424cf1e4166_24 e
example : tests check_8424cf1e4166_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第七十四条（节选）　被依法处罚三次以上的，由公安机关交通管理部门暂扣六个月机动车驾驶证。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_054a00526d21_74 : Rule :=
  ⟨"被依法处罚三次以上的", "由公安机关交通管理部门暂扣六个月机动车驾驶证", .assignment⟩
theorem rule_054a00526d21_74 (e : Evidence) :
    applyRule check_054a00526d21_74 e = result check_054a00526d21_74.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_054a00526d21_74.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_054a00526d21_74.response = .yes :=
  triggered_iff check_054a00526d21_74 e
example : tests check_054a00526d21_74 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第五十四条（节选）　违反本条例规定，父母或者其他监护人不依法履行监护职责，放任未成年人实施严重不良行为或者犯罪行为的，由公安机关、人民检察院、人民法院予以训诫，并可以通过告诫书、督促监护令、家庭教育指导令等形式责令其接受家庭教育指导，督促其履行监护职责。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_da9d7d22325c_54 : Rule :=
  ⟨"违反本条例规定，父母或者其他监护人不依法履行监护职责，放任未成年人实施严重不良行为或者犯罪行为的", "由公安机关、人民检察院、人民法院予以训诫，并可以通过告诫书、督促监护令、家庭教育指导令等形式责令其接受家庭教育指导，督促其履行监护职责", .assignment⟩
theorem rule_da9d7d22325c_54 (e : Evidence) :
    applyRule check_da9d7d22325c_54 e = result check_da9d7d22325c_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da9d7d22325c_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da9d7d22325c_54.response = .yes :=
  triggered_iff check_da9d7d22325c_54 e
example : tests check_da9d7d22325c_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
