import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第十九条（节选）　没有土地使用者的，由区、县人民政府确定所有权。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_89eb8488d368_19 : Rule :=
  ⟨"没有土地使用者的", "由区、县人民政府确定所有权", .assignment⟩
theorem rule_89eb8488d368_19 (e : Evidence) :
    applyRule check_89eb8488d368_19 e = result check_89eb8488d368_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89eb8488d368_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89eb8488d368_19.response = .yes :=
  triggered_iff check_89eb8488d368_19 e
example : tests check_89eb8488d368_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第二十二条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f6cb13ad1e55_22 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关依法予以处罚", .assignment⟩
theorem rule_f6cb13ad1e55_22 (e : Evidence) :
    applyRule check_f6cb13ad1e55_22 e = result check_f6cb13ad1e55_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f6cb13ad1e55_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f6cb13ad1e55_22.response = .yes :=
  triggered_iff check_f6cb13ad1e55_22 e
example : tests check_f6cb13ad1e55_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第二十七条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经法制工作委员会研究，认为确有必要重新审查的，依照本条例有关规定启动审查程序。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_0c36f6d1d318_27 : Rule :=
  ⟨"审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经法制工作委员会研究，认为确有必要重新审查的", "依照本条例有关规定启动审查程序", .referral⟩
theorem rule_0c36f6d1d318_27 (e : Evidence) :
    applyRule check_0c36f6d1d318_27 e = result check_0c36f6d1d318_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c36f6d1d318_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c36f6d1d318_27.response = .yes :=
  triggered_iff check_0c36f6d1d318_27 e
example : tests check_0c36f6d1d318_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第二十九条（节选）　法律、法规另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_14204e7dde11_29 : Rule :=
  ⟨"法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_14204e7dde11_29 (e : Evidence) :
    applyRule check_14204e7dde11_29 e = result check_14204e7dde11_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_14204e7dde11_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_14204e7dde11_29.response = .yes :=
  triggered_iff check_14204e7dde11_29 e
example : tests check_14204e7dde11_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第五十五条（节选）　违反本条例规定，违法开展旅游经营和服务的，法律、行政法规已有处罚规定的，依照其规定予以处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_5945dc7423fb_55 : Rule :=
  ⟨"违反本条例规定，违法开展旅游经营和服务的，法律、行政法规已有处罚规定的", "依照其规定予以处罚", .referral⟩
theorem rule_5945dc7423fb_55 (e : Evidence) :
    applyRule check_5945dc7423fb_55 e = result check_5945dc7423fb_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5945dc7423fb_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5945dc7423fb_55.response = .yes :=
  triggered_iff check_5945dc7423fb_55 e
example : tests check_5945dc7423fb_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第二十五条（节选）　气象主管机构及其所属气象台站的工作人员由于玩忽职守，导致重大漏报、错报公众气象预报、灾害性天气警报的，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的，应当给予行政处分；
条件或办理时点对应的完整前件与应办分支
-/
def check_791c271d9640_25 : Rule :=
  ⟨"气象主管机构及其所属气象台站的工作人员由于玩忽职守，导致重大漏报、错报公众气象预报、灾害性天气警报的，以及丢失或者毁坏原始气象探测资料、伪造气象资料等事故的", "应当给予行政处分", .duty⟩
theorem rule_791c271d9640_25 (e : Evidence) :
    applyRule check_791c271d9640_25 e = result check_791c271d9640_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_791c271d9640_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_791c271d9640_25.response = .yes :=
  triggered_iff check_791c271d9640_25 e
example : tests check_791c271d9640_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第三十二条（节选）　造成渔业资源损失的，经取得国家资格认定的渔业环境监测机构评估后，由有关县级以上人民政府责令赔偿。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d30e0f7c973c_32 : Rule :=
  ⟨"造成渔业资源损失的，经取得国家资格认定的渔业环境监测机构评估后", "由有关县级以上人民政府责令赔偿", .assignment⟩
theorem rule_d30e0f7c973c_32 (e : Evidence) :
    applyRule check_d30e0f7c973c_32 e = result check_d30e0f7c973c_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d30e0f7c973c_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d30e0f7c973c_32.response = .yes :=
  triggered_iff check_d30e0f7c973c_32 e
example : tests check_d30e0f7c973c_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第三十八条（节选）　供用气合同另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_df29656f29ec_38 : Rule :=
  ⟨"供用气合同另有约定的", "从其约定", .referral⟩
theorem rule_df29656f29ec_38 (e : Evidence) :
    applyRule check_df29656f29ec_38 e = result check_df29656f29ec_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df29656f29ec_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df29656f29ec_38.response = .yes :=
  triggered_iff check_df29656f29ec_38 e
example : tests check_df29656f29ec_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第七十条（节选）　没有工作单位的，由突发事件发生地人民政府或者有关部门根据实际给予适当补助。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_17aebc376d83_70 : Rule :=
  ⟨"没有工作单位的", "由突发事件发生地人民政府或者有关部门根据实际给予适当补助", .assignment⟩
theorem rule_17aebc376d83_70 (e : Evidence) :
    applyRule check_17aebc376d83_70 e = result check_17aebc376d83_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_17aebc376d83_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_17aebc376d83_70.response = .yes :=
  triggered_iff check_17aebc376d83_70 e
example : tests check_17aebc376d83_70 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第二十五条（节选）　构成违反治安管理行为的，由公安机关依法给予治安处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_65f63c8970f6_25 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予治安处罚", .assignment⟩
theorem rule_65f63c8970f6_25 (e : Evidence) :
    applyRule check_65f63c8970f6_25 e = result check_65f63c8970f6_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65f63c8970f6_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65f63c8970f6_25.response = .yes :=
  triggered_iff check_65f63c8970f6_25 e
example : tests check_65f63c8970f6_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第五十条（节选）　非救护车喷涂救护车标志图案或者安装救护车警报器、标志灯具的，由公安机关交通管理部门依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_846e66bfed8a_50 : Rule :=
  ⟨"非救护车喷涂救护车标志图案或者安装救护车警报器、标志灯具的", "由公安机关交通管理部门依法处理", .assignment⟩
theorem rule_846e66bfed8a_50 (e : Evidence) :
    applyRule check_846e66bfed8a_50 e = result check_846e66bfed8a_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_846e66bfed8a_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_846e66bfed8a_50.response = .yes :=
  triggered_iff check_846e66bfed8a_50 e
example : tests check_846e66bfed8a_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第四十二条（节选）　教唆、胁迫、引诱、帮助学生实施校园欺凌，或者侵犯学生隐私，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7c815777aa26_42 : Rule :=
  ⟨"教唆、胁迫、引诱、帮助学生实施校园欺凌，或者侵犯学生隐私，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_7c815777aa26_42 (e : Evidence) :
    applyRule check_7c815777aa26_42 e = result check_7c815777aa26_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c815777aa26_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c815777aa26_42.response = .yes :=
  triggered_iff check_7c815777aa26_42 e
example : tests check_7c815777aa26_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
