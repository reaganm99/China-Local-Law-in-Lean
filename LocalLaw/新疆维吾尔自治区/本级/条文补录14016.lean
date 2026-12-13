import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第二十三条（节选）　任何单位或者个人不得非法实施他人专利，不得假冒专利，不得为非法实施他人专利和假冒专利提供运输、展示、广告、仓储、邮寄和隐匿等便利条件。
并列禁止记录核对
-/
def check_eed0a35e25bf_23 : Rule :=
  ⟨"任何单位或者个人", ["不得非法实施他人专利", "不得假冒专利", "不得为非法实施他人专利和假冒专利提供运输、展示、广告、仓储、邮寄和隐匿等便利条件"]⟩
theorem rule_eed0a35e25bf_23 (e : Evidence) :
    (review check_eed0a35e25bf_23 e = .noneOccurred ↔
      check_eed0a35e25bf_23.prohibitions ≠ [] ∧ e.scope check_eed0a35e25bf_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eed0a35e25bf_23.prohibitions, e.occurred s = .no) ∧
    (review check_eed0a35e25bf_23 e = .prohibitedSeen ↔
      check_eed0a35e25bf_23.prohibitions ≠ [] ∧ e.scope check_eed0a35e25bf_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eed0a35e25bf_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_eed0a35e25bf_23 e
example : tests check_eed0a35e25bf_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第十三条（节选）　在国家禁止使用实心粘土砖的城市，除修缮古建筑、文物等特殊建筑物外，不得使用实心粘土砖。
并列禁止记录核对
-/
def check_81bfcdd69b4b_13 : Rule :=
  ⟨"在国家", ["禁止使用实心粘土砖的城市，除修缮古建筑、文物等特殊建筑物外", "不得使用实心粘土砖"]⟩
theorem rule_81bfcdd69b4b_13 (e : Evidence) :
    (review check_81bfcdd69b4b_13 e = .noneOccurred ↔
      check_81bfcdd69b4b_13.prohibitions ≠ [] ∧ e.scope check_81bfcdd69b4b_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_81bfcdd69b4b_13.prohibitions, e.occurred s = .no) ∧
    (review check_81bfcdd69b4b_13 e = .prohibitedSeen ↔
      check_81bfcdd69b4b_13.prohibitions ≠ [] ∧ e.scope check_81bfcdd69b4b_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_81bfcdd69b4b_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_81bfcdd69b4b_13 e
example : tests check_81bfcdd69b4b_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第九条（节选）　拖拉机、联合收割机牌证禁止转借、涂改、伪造。
单项禁止记录核对
-/
def check_b1ab13f06661_9 : Rule :=
  ⟨"拖拉机、联合收割机牌证", ["禁止转借、涂改、伪造"]⟩
theorem rule_b1ab13f06661_9 (e : Evidence) :
    (review check_b1ab13f06661_9 e = .noneOccurred ↔
      check_b1ab13f06661_9.prohibitions ≠ [] ∧ e.scope check_b1ab13f06661_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b1ab13f06661_9.prohibitions, e.occurred s = .no) ∧
    (review check_b1ab13f06661_9 e = .prohibitedSeen ↔
      check_b1ab13f06661_9.prohibitions ≠ [] ∧ e.scope check_b1ab13f06661_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b1ab13f06661_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_b1ab13f06661_9 e
example : tests check_b1ab13f06661_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第三十八条（节选）　公民参加人民代表大会代表的选举，不得直接或间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
单项禁止记录核对
-/
def check_2661f2031802_38 : Rule :=
  ⟨"公民参加人民代表大会代表的选举，", ["不得直接或间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"]⟩
theorem rule_2661f2031802_38 (e : Evidence) :
    (review check_2661f2031802_38 e = .noneOccurred ↔
      check_2661f2031802_38.prohibitions ≠ [] ∧ e.scope check_2661f2031802_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2661f2031802_38.prohibitions, e.occurred s = .no) ∧
    (review check_2661f2031802_38 e = .prohibitedSeen ↔
      check_2661f2031802_38.prohibitions ≠ [] ∧ e.scope check_2661f2031802_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2661f2031802_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_2661f2031802_38 e
example : tests check_2661f2031802_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第九条（节选）　天山自然遗产资源属国家或者集体所有，禁止以任何名义和方式出让或者变相出让。
单项禁止记录核对
-/
def check_9ad033b7f82c_9 : Rule :=
  ⟨"天山自然遗产资源属国家或者集体所有，", ["禁止以任何名义和方式出让或者变相出让"]⟩
theorem rule_9ad033b7f82c_9 (e : Evidence) :
    (review check_9ad033b7f82c_9 e = .noneOccurred ↔
      check_9ad033b7f82c_9.prohibitions ≠ [] ∧ e.scope check_9ad033b7f82c_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9ad033b7f82c_9.prohibitions, e.occurred s = .no) ∧
    (review check_9ad033b7f82c_9 e = .prohibitedSeen ↔
      check_9ad033b7f82c_9.prohibitions ≠ [] ∧ e.scope check_9ad033b7f82c_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9ad033b7f82c_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_9ad033b7f82c_9 e
example : tests check_9ad033b7f82c_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
原文节选
第十条（节选）　农民专业合作社成员不得以对该社或者其他成员的债权充抵出资。
单项禁止记录核对
-/
def check_1bb28c7ffae0_10 : Rule :=
  ⟨"农民专业合作社成员", ["不得以对该社或者其他成员的债权充抵出资"]⟩
theorem rule_1bb28c7ffae0_10 (e : Evidence) :
    (review check_1bb28c7ffae0_10 e = .noneOccurred ↔
      check_1bb28c7ffae0_10.prohibitions ≠ [] ∧ e.scope check_1bb28c7ffae0_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1bb28c7ffae0_10.prohibitions, e.occurred s = .no) ∧
    (review check_1bb28c7ffae0_10 e = .prohibitedSeen ↔
      check_1bb28c7ffae0_10.prohibitions ≠ [] ∧ e.scope check_1bb28c7ffae0_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1bb28c7ffae0_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_1bb28c7ffae0_10 e
example : tests check_1bb28c7ffae0_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第十五条（节选）　取得清真标志牌的企业和个体生产经营者，不得生产经营非清真食品。
单项禁止记录核对
-/
def check_570a15be391c_15 : Rule :=
  ⟨"取得清真标志牌的企业和个体生产经营者，", ["不得生产经营非清真食品"]⟩
theorem rule_570a15be391c_15 (e : Evidence) :
    (review check_570a15be391c_15 e = .noneOccurred ↔
      check_570a15be391c_15.prohibitions ≠ [] ∧ e.scope check_570a15be391c_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_570a15be391c_15.prohibitions, e.occurred s = .no) ∧
    (review check_570a15be391c_15 e = .prohibitedSeen ↔
      check_570a15be391c_15.prohibitions ≠ [] ∧ e.scope check_570a15be391c_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_570a15be391c_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_570a15be391c_15 e
example : tests check_570a15be391c_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二十八条（节选）　在非禁止吸烟场所吸烟时合理避开他人。
单项禁止记录核对
-/
def check_a50b22545b23_28 : Rule :=
  ⟨"在非", ["禁止吸烟场所吸烟时合理避开他人"]⟩
theorem rule_a50b22545b23_28 (e : Evidence) :
    (review check_a50b22545b23_28 e = .noneOccurred ↔
      check_a50b22545b23_28.prohibitions ≠ [] ∧ e.scope check_a50b22545b23_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a50b22545b23_28.prohibitions, e.occurred s = .no) ∧
    (review check_a50b22545b23_28 e = .prohibitedSeen ↔
      check_a50b22545b23_28.prohibitions ≠ [] ∧ e.scope check_a50b22545b23_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a50b22545b23_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_a50b22545b23_28 e
example : tests check_a50b22545b23_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七十六条（节选）　业主交存的住宅专项维修资金属于业主所有，专项用于住宅共有部分、共用设施设备保修期满后的维修、更新和改造，不得挪作他用。
单项禁止记录核对
-/
def check_4ff48313a194_76 : Rule :=
  ⟨"业主交存的住宅专项维修资金属于业主所有，专项用于住宅共有部分、共用设施设备保修期满后的维修、更新和改造，", ["不得挪作他用"]⟩
theorem rule_4ff48313a194_76 (e : Evidence) :
    (review check_4ff48313a194_76 e = .noneOccurred ↔
      check_4ff48313a194_76.prohibitions ≠ [] ∧ e.scope check_4ff48313a194_76.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4ff48313a194_76.prohibitions, e.occurred s = .no) ∧
    (review check_4ff48313a194_76 e = .prohibitedSeen ↔
      check_4ff48313a194_76.prohibitions ≠ [] ∧ e.scope check_4ff48313a194_76.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4ff48313a194_76.prohibitions, e.occurred s = .yes) :=
  outcomes check_4ff48313a194_76 e
example : tests check_4ff48313a194_76 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三十九条（节选）　严重失信主体名单的认定标准和程序，执行法律、法规、规章或者国家规定，不得擅自增加和扩展。
单项禁止记录核对
-/
def check_e1a22fb29741_39 : Rule :=
  ⟨"严重失信主体名单的认定标准和程序，执行法律、法规、规章或者国家规定，", ["不得擅自增加和扩展"]⟩
theorem rule_e1a22fb29741_39 (e : Evidence) :
    (review check_e1a22fb29741_39 e = .noneOccurred ↔
      check_e1a22fb29741_39.prohibitions ≠ [] ∧ e.scope check_e1a22fb29741_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e1a22fb29741_39.prohibitions, e.occurred s = .no) ∧
    (review check_e1a22fb29741_39 e = .prohibitedSeen ↔
      check_e1a22fb29741_39.prohibitions ≠ [] ∧ e.scope check_e1a22fb29741_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e1a22fb29741_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_e1a22fb29741_39 e
example : tests check_e1a22fb29741_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
