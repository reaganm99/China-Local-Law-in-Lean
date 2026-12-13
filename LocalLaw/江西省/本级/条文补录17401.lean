import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第十条（节选）　主任会议决定的事项需要行文时，由常务委员会办公厅草拟，常务委员会主任或者分管的副主任签发。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_cd2936a0c4cb_10 : Rule :=
  ⟨"主任会议决定的事项需要行文时", "由常务委员会办公厅草拟，常务委员会主任或者分管的副主任签发", .assignment⟩
theorem rule_cd2936a0c4cb_10 (e : Evidence) :
    applyRule check_cd2936a0c4cb_10 e = result check_cd2936a0c4cb_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd2936a0c4cb_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd2936a0c4cb_10.response = .yes :=
  triggered_iff check_cd2936a0c4cb_10 e
example : tests check_cd2936a0c4cb_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第十二条（节选）　设区的市人民检察院检察长由本级人民代表大会选举和罢免后，由设区的市人民代表大会常务委员会报省人民检察院检察长提请省人民代表大会常务委员会批准。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ee171fc82013_12 : Rule :=
  ⟨"设区的市人民检察院检察长由本级人民代表大会选举和罢免后", "由设区的市人民代表大会常务委员会报省人民检察院检察长提请省人民代表大会常务委员会批准", .assignment⟩
theorem rule_ee171fc82013_12 (e : Evidence) :
    applyRule check_ee171fc82013_12 e = result check_ee171fc82013_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee171fc82013_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee171fc82013_12.response = .yes :=
  triggered_iff check_ee171fc82013_12 e
example : tests check_ee171fc82013_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第五十五条（节选）　违反本条例规定，违法生产、销售剧毒、高毒、高残留农药，重金属等有毒有害物质超标的肥料、土壤改良剂或者添加物以及不符合标准的农膜的，由县级以上人民政府农业主管部门或者法律、行政法规规定的其他有关部门责令停止生产、销售，没收实物，并依照有关法律、行政法规的规定予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9daca2d18a89_55 : Rule :=
  ⟨"违反本条例规定，违法生产、销售剧毒、高毒、高残留农药，重金属等有毒有害物质超标的肥料、土壤改良剂或者添加物以及不符合标准的农膜的", "由县级以上人民政府农业主管部门或者法律、行政法规规定的其他有关部门责令停止生产、销售，没收实物，并依照有关法律、行政法规的规定予以处罚", .assignment⟩
theorem rule_9daca2d18a89_55 (e : Evidence) :
    applyRule check_9daca2d18a89_55 e = result check_9daca2d18a89_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9daca2d18a89_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9daca2d18a89_55.response = .yes :=
  triggered_iff check_9daca2d18a89_55 e
example : tests check_9daca2d18a89_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第三十二条（节选）　不具备国家规定的补检条件的，由农业农村主管部门予以收缴销毁。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e318118f0e45_32 : Rule :=
  ⟨"不具备国家规定的补检条件的", "由农业农村主管部门予以收缴销毁", .assignment⟩
theorem rule_e318118f0e45_32 (e : Evidence) :
    applyRule check_e318118f0e45_32 e = result check_e318118f0e45_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e318118f0e45_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e318118f0e45_32.response = .yes :=
  triggered_iff check_e318118f0e45_32 e
example : tests check_e318118f0e45_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第二十七条（节选）　本办法未规定的，按当地人民政府的规定予以解决。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_cd1eb8dfc463_27 : Rule :=
  ⟨"本办法未规定的", "按当地人民政府的规定予以解决", .referral⟩
theorem rule_cd1eb8dfc463_27 (e : Evidence) :
    applyRule check_cd1eb8dfc463_27 e = result check_cd1eb8dfc463_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd1eb8dfc463_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd1eb8dfc463_27.response = .yes :=
  triggered_iff check_cd1eb8dfc463_27 e
example : tests check_cd1eb8dfc463_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第六十八条（节选）　情节严重的，由工商行政管理部门吊销营业执照。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_db8c38cd5f79_68 : Rule :=
  ⟨"情节严重的", "由工商行政管理部门吊销营业执照", .assignment⟩
theorem rule_db8c38cd5f79_68 (e : Evidence) :
    applyRule check_db8c38cd5f79_68 e = result check_db8c38cd5f79_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db8c38cd5f79_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db8c38cd5f79_68.response = .yes :=
  triggered_iff check_db8c38cd5f79_68 e
example : tests check_db8c38cd5f79_68 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第二十五条（节选）　拒不解散的，人民警察现场负责人有权依照国家有关规定决定采取必要手段强行驱散，并对拒不服从的人员强行带离现场或者立即予以拘留。
条件或办理时点对应的完整前件与行权分支
-/
def check_406dceff1c4c_25 : Rule :=
  ⟨"拒不解散的", "人民警察现场负责人有权依照国家有关规定决定采取必要手段强行驱散，并对拒不服从的人员强行带离现场或者立即予以拘留", .right⟩
theorem rule_406dceff1c4c_25 (e : Evidence) :
    applyRule check_406dceff1c4c_25 e = result check_406dceff1c4c_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_406dceff1c4c_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_406dceff1c4c_25.response = .yes :=
  triggered_iff check_406dceff1c4c_25 e
example : tests check_406dceff1c4c_25 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第三十三条（节选）　违反本办法第五条规定，或者煽动、教唆、策划、指挥他人违反本办法第五条规定的，属于违反《中华人民共和国治安管理处罚法》的，由公安机关予以处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a044e6e804ab_33 : Rule :=
  ⟨"违反本办法第五条规定，或者煽动、教唆、策划、指挥他人违反本办法第五条规定的，属于违反《中华人民共和国治安管理处罚法》的", "由公安机关予以处罚", .assignment⟩
theorem rule_a044e6e804ab_33 (e : Evidence) :
    applyRule check_a044e6e804ab_33 e = result check_a044e6e804ab_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a044e6e804ab_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a044e6e804ab_33.response = .yes :=
  triggered_iff check_a044e6e804ab_33 e
example : tests check_a044e6e804ab_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第三十五条（节选）　触犯刑律的，由司法机关追究其刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a044e6e804ab_35 : Rule :=
  ⟨"触犯刑律的", "由司法机关追究其刑事责任", .assignment⟩
theorem rule_a044e6e804ab_35 (e : Evidence) :
    applyRule check_a044e6e804ab_35 e = result check_a044e6e804ab_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a044e6e804ab_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a044e6e804ab_35.response = .yes :=
  triggered_iff check_a044e6e804ab_35 e
example : tests check_a044e6e804ab_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第五十四条（节选）　重点防火期、高森林火险等级期间，可以要求暂停野外科研、调研等活动。
条件或办理时点对应的完整前件与可选分支
-/
def check_48e7f3ed55fa_54 : Rule :=
  ⟨"重点防火期、高森林火险等级期间", "可以要求暂停野外科研、调研等活动", .option⟩
theorem rule_48e7f3ed55fa_54 (e : Evidence) :
    applyRule check_48e7f3ed55fa_54 e = result check_48e7f3ed55fa_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_48e7f3ed55fa_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_48e7f3ed55fa_54.response = .yes :=
  triggered_iff check_48e7f3ed55fa_54 e
example : tests check_48e7f3ed55fa_54 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第五十二条（节选）　没有约定或者约定不明确的，由街道办事处或者乡镇人民政府组织业主按照房屋权属证书登记的面积占建筑物总面积的比例承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_af7a4912421b_52 : Rule :=
  ⟨"没有约定或者约定不明确的", "由街道办事处或者乡镇人民政府组织业主按照房屋权属证书登记的面积占建筑物总面积的比例承担", .assignment⟩
theorem rule_af7a4912421b_52 (e : Evidence) :
    applyRule check_af7a4912421b_52 e = result check_af7a4912421b_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af7a4912421b_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af7a4912421b_52.response = .yes :=
  triggered_iff check_af7a4912421b_52 e
example : tests check_af7a4912421b_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第三十二条（节选）　造成渔业资源损失的，由有关县级以上人民政府责令赔偿。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1aa3b7c3a431_32 : Rule :=
  ⟨"造成渔业资源损失的", "由有关县级以上人民政府责令赔偿", .assignment⟩
theorem rule_1aa3b7c3a431_32 (e : Evidence) :
    applyRule check_1aa3b7c3a431_32 e = result check_1aa3b7c3a431_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1aa3b7c3a431_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1aa3b7c3a431_32.response = .yes :=
  triggered_iff check_1aa3b7c3a431_32 e
example : tests check_1aa3b7c3a431_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第二十五条（节选）　构成犯罪的，由司法部门追究其刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d7b5c707d80f_25 : Rule :=
  ⟨"构成犯罪的", "由司法部门追究其刑事责任", .assignment⟩
theorem rule_d7b5c707d80f_25 (e : Evidence) :
    applyRule check_d7b5c707d80f_25 e = result check_d7b5c707d80f_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d7b5c707d80f_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d7b5c707d80f_25.response = .yes :=
  triggered_iff check_d7b5c707d80f_25 e
example : tests check_d7b5c707d80f_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第五十四条（节选）　本章未作规定的，适用有关法律、法规和本条例其他有关规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_65e1f07e5d9b_54 : Rule :=
  ⟨"本章未作规定的", "适用有关法律、法规和本条例其他有关规定", .referral⟩
theorem rule_65e1f07e5d9b_54 (e : Evidence) :
    applyRule check_65e1f07e5d9b_54 e = result check_65e1f07e5d9b_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65e1f07e5d9b_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65e1f07e5d9b_54.response = .yes :=
  triggered_iff check_65e1f07e5d9b_54 e
example : tests check_65e1f07e5d9b_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第十九条（节选）　违反本办法第六条规定，在禁采区范围内采石取土的，法律法规已有处罚规定的，按照有关规定进行处罚；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_def7f30fb3e0_19 : Rule :=
  ⟨"违反本办法第六条规定，在禁采区范围内采石取土的，法律法规已有处罚规定的", "按照有关规定进行处罚", .referral⟩
theorem rule_def7f30fb3e0_19 (e : Evidence) :
    applyRule check_def7f30fb3e0_19 e = result check_def7f30fb3e0_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_def7f30fb3e0_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_def7f30fb3e0_19.response = .yes :=
  triggered_iff check_def7f30fb3e0_19 e
example : tests check_def7f30fb3e0_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
