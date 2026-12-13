import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第二十三条（节选）　市人大常委会任命、决定任命的国家机关工作人员，由市人大常委会主任或者其委托的副主任在市人大常委会会议上颁发任命书。
明列事项的承办核对
-/
def check_06b594e3f5ab_23 : Rule :=
  ⟨"市人大常委会任命、决定任命的国家机关工作人员", .matter, "市人大常委会主任或者其委托的副主任在市人大常委会会议上颁发任命书"⟩
theorem rule_06b594e3f5ab_23 (e : Evidence) :
    review check_06b594e3f5ab_23 e = .recorded ↔ e.scope check_06b594e3f5ab_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_06b594e3f5ab_23 e = .yes ∧ e.office check_06b594e3f5ab_23.handling = .yes ∧
      e.action check_06b594e3f5ab_23.handling = .yes :=
  recorded_iff check_06b594e3f5ab_23 e
example : tests check_06b594e3f5ab_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第六条（节选）　公民、法人或者其他组织向常委会提出举行听证会的建议，由有关的专门委员会或者常委会工作机构受理。
明列事项的承办核对
-/
def check_71a1000ee845_6 : Rule :=
  ⟨"公民、法人或者其他组织向常委会提出举行听证会的建议", .matter, "有关的专门委员会或者常委会工作机构受理"⟩
theorem rule_71a1000ee845_6 (e : Evidence) :
    review check_71a1000ee845_6 e = .recorded ↔ e.scope check_71a1000ee845_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_71a1000ee845_6 e = .yes ∧ e.office check_71a1000ee845_6.handling = .yes ∧
      e.action check_71a1000ee845_6.handling = .yes :=
  recorded_iff check_71a1000ee845_6 e
example : tests check_71a1000ee845_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第八条（节选）　在常委会会议对法规案第一次审议前，听证会的组织，由有关的专门委员会或者常委会工作机构负责。
明列事项的承办核对
-/
def check_71a1000ee845_8 : Rule :=
  ⟨"在常委会会议对法规案第一次审议前，听证会的组织", .matter, "有关的专门委员会或者常委会工作机构负责"⟩
theorem rule_71a1000ee845_8 (e : Evidence) :
    review check_71a1000ee845_8 e = .recorded ↔ e.scope check_71a1000ee845_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_71a1000ee845_8 e = .yes ∧ e.office check_71a1000ee845_8.handling = .yes ∧
      e.action check_71a1000ee845_8.handling = .yes :=
  recorded_iff check_71a1000ee845_8 e
example : tests check_71a1000ee845_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第十五条（节选）　常委会举行的听证会，由常委会主任、副主任或者秘书长主持。
明列事项的承办核对
-/
def check_71a1000ee845_15 : Rule :=
  ⟨"常委会举行的听证会", .matter, "常委会主任、副主任或者秘书长主持"⟩
theorem rule_71a1000ee845_15 (e : Evidence) :
    review check_71a1000ee845_15 e = .recorded ↔ e.scope check_71a1000ee845_15.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_71a1000ee845_15 e = .yes ∧ e.office check_71a1000ee845_15.handling = .yes ∧
      e.action check_71a1000ee845_15.handling = .yes :=
  recorded_iff check_71a1000ee845_15 e
example : tests check_71a1000ee845_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第四十二条（节选）　常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长和市人民检察院检察长的人选，由主席团或者市人民代表大会代表二十人以上书面联合提名。
明列事项的承办核对
-/
def check_89354d4785b3_42 : Rule :=
  ⟨"常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长和市人民检察院检察长的人选", .matter, "主席团或者市人民代表大会代表二十人以上书面联合提名"⟩
theorem rule_89354d4785b3_42 (e : Evidence) :
    review check_89354d4785b3_42 e = .recorded ↔ e.scope check_89354d4785b3_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_89354d4785b3_42 e = .yes ∧ e.office check_89354d4785b3_42.handling = .yes ∧
      e.action check_89354d4785b3_42.handling = .yes :=
  recorded_iff check_89354d4785b3_42 e
example : tests check_89354d4785b3_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第十四条（节选）　业主大会成立后，由业主大会决定住宅专项维修资金自行管理或者继续委托代为管理。
所列节点之后的承办核对
-/
def check_a7b399073dfb_14 : Rule :=
  ⟨"业主大会成立后", .later, "业主大会决定住宅专项维修资金自行管理或者继续委托代为管理"⟩
theorem rule_a7b399073dfb_14 (e : Evidence) :
    review check_a7b399073dfb_14 e = .recorded ↔ e.scope check_a7b399073dfb_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a7b399073dfb_14 e = .yes ∧ e.office check_a7b399073dfb_14.handling = .yes ∧
      e.action check_a7b399073dfb_14.handling = .yes :=
  recorded_iff check_a7b399073dfb_14 e
example : tests check_a7b399073dfb_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第十四条（节选）　申请认定三级古树，由县（市、区）古树名木主管部门提出，报市古树名木主管部门认定公布。
明列事项的承办核对
-/
def check_b3096f3b2d62_14 : Rule :=
  ⟨"申请认定三级古树", .matter, "县（市、区）古树名木主管部门提出，报市古树名木主管部门认定公布"⟩
theorem rule_b3096f3b2d62_14 (e : Evidence) :
    review check_b3096f3b2d62_14 e = .recorded ↔ e.scope check_b3096f3b2d62_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b3096f3b2d62_14 e = .yes ∧ e.office check_b3096f3b2d62_14.handling = .yes ∧
      e.action check_b3096f3b2d62_14.handling = .yes :=
  recorded_iff check_b3096f3b2d62_14 e
example : tests check_b3096f3b2d62_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第五条（节选）　实行火葬和允许土葬的地区，由市人民政府报省人民政府划定后公布实行。
明列事项的承办核对
-/
def check_76ae26ece708_5 : Rule :=
  ⟨"实行火葬和允许土葬的地区", .matter, "市人民政府报省人民政府划定后公布实行"⟩
theorem rule_76ae26ece708_5 (e : Evidence) :
    review check_76ae26ece708_5 e = .recorded ↔ e.scope check_76ae26ece708_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_76ae26ece708_5 e = .yes ∧ e.office check_76ae26ece708_5.handling = .yes ∧
      e.action check_76ae26ece708_5.handling = .yes :=
  recorded_iff check_76ae26ece708_5 e
example : tests check_76ae26ece708_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第三十条（节选）　开发区内企业的机构设置和人员编制，由企业自行确定。
明列事项的承办核对
-/
def check_de5e858c9b1f_30 : Rule :=
  ⟨"开发区内企业的机构设置和人员编制", .matter, "企业自行确定"⟩
theorem rule_de5e858c9b1f_30 (e : Evidence) :
    review check_de5e858c9b1f_30 e = .recorded ↔ e.scope check_de5e858c9b1f_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_de5e858c9b1f_30 e = .yes ∧ e.office check_de5e858c9b1f_30.handling = .yes ∧
      e.action check_de5e858c9b1f_30.handling = .yes :=
  recorded_iff check_de5e858c9b1f_30 e
example : tests check_de5e858c9b1f_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第十九条（节选）　开发区内企业的机构设置和人员编制，由企业自主确定。
明列事项的承办核对
-/
def check_30687452a989_19 : Rule :=
  ⟨"开发区内企业的机构设置和人员编制", .matter, "企业自主确定"⟩
theorem rule_30687452a989_19 (e : Evidence) :
    review check_30687452a989_19 e = .recorded ↔ e.scope check_30687452a989_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_30687452a989_19 e = .yes ∧ e.office check_30687452a989_19.handling = .yes ∧
      e.action check_30687452a989_19.handling = .yes :=
  recorded_iff check_30687452a989_19 e
example : tests check_30687452a989_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
