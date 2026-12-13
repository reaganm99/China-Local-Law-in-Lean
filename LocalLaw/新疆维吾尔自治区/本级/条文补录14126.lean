import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第十二条（节选）　禁止违法拼装、改装农业机械。
直接禁止行为
-/
def check_b1ab13f06661_12 : Rule := ⟨.direct, "", "", "违法拼装、改装农业机械"⟩
theorem rule_b1ab13f06661_12 (e : Evidence) :
    review check_b1ab13f06661_12 e = .conflict ↔ conflictFacts check_b1ab13f06661_12 e :=
  conflict_iff check_b1ab13f06661_12 e
example : tests check_b1ab13f06661_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第二十五条（节选）　受到停止执业处罚期满后未到三年的，不得担任司法鉴定机构负责人。
直接禁止行为
-/
def check_4a59f2d6ac94_25 : Rule := ⟨.direct, "受到停止执业处罚期满后未到三年的，", "", "担任司法鉴定机构负责人"⟩
theorem rule_4a59f2d6ac94_25 (e : Evidence) :
    review check_4a59f2d6ac94_25 e = .conflict ↔ conflictFacts check_4a59f2d6ac94_25 e :=
  conflict_iff check_4a59f2d6ac94_25 e
example : tests check_4a59f2d6ac94_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第十六条（节选）　任何单位和个人不得侵占、损毁、损坏地质灾害监测设施、地质灾害治理工程设施；
直接禁止行为
-/
def check_0f91cdb3f4e2_16 : Rule := ⟨.direct, "任何单位和个人", "", "侵占、损毁、损坏地质灾害监测设施、地质灾害治理工程设施"⟩
theorem rule_0f91cdb3f4e2_16 (e : Evidence) :
    review check_0f91cdb3f4e2_16 e = .conflict ↔ conflictFacts check_0f91cdb3f4e2_16 e :=
  conflict_iff check_0f91cdb3f4e2_16 e
example : tests check_0f91cdb3f4e2_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第十八条（节选）　不得采用不正当竞争的方式承接规划编制业务。
直接禁止行为
-/
def check_751548831eca_18 : Rule := ⟨.direct, "", "", "采用不正当竞争的方式承接规划编制业务"⟩
theorem rule_751548831eca_18 (e : Evidence) :
    review check_751548831eca_18 e = .conflict ↔ conflictFacts check_751548831eca_18 e :=
  conflict_iff check_751548831eca_18 e
example : tests check_751548831eca_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第八十九条（节选）　逾期不改正的，禁止其机动车上道路行驶。
直接禁止行为
-/
def check_bed1f4886268_89 : Rule := ⟨.direct, "逾期不改正的，", "", "其机动车上道路行驶"⟩
theorem rule_bed1f4886268_89 (e : Evidence) :
    review check_bed1f4886268_89 e = .conflict ↔ conflictFacts check_bed1f4886268_89 e :=
  conflict_iff check_bed1f4886268_89 e
example : tests check_bed1f4886268_89 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二十三条（节选）　对于身份不明或者拒绝身份查验的，不得提供服务。
直接禁止行为
-/
def check_3daff42bd4b6_23 : Rule := ⟨.direct, "对于身份不明或者拒绝身份查验的，", "", "提供服务"⟩
theorem rule_3daff42bd4b6_23 (e : Evidence) :
    review check_3daff42bd4b6_23 e = .conflict ↔ conflictFacts check_3daff42bd4b6_23 e :=
  conflict_iff check_3daff42bd4b6_23 e
example : tests check_3daff42bd4b6_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第三十三条（节选）　网络产品和服务提供者不得以打赏、虚假宣传等方式诱导未成年人盲目追星、盲目消费；
直接禁止行为
-/
def check_5206f77c34a1_33 : Rule := ⟨.direct, "网络产品和服务提供者", "", "以打赏、虚假宣传等方式诱导未成年人盲目追星、盲目消费"⟩
theorem rule_5206f77c34a1_33 (e : Evidence) :
    review check_5206f77c34a1_33 e = .conflict ↔ conflictFacts check_5206f77c34a1_33 e :=
  conflict_iff check_5206f77c34a1_33 e
example : tests check_5206f77c34a1_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第十六条（节选）　禁止在棉花生产经营活动中掺杂掺假、以次充好、以假充真。
直接禁止行为
-/
def check_f236b964ad48_16 : Rule := ⟨.direct, "", "", "在棉花生产经营活动中掺杂掺假、以次充好、以假充真"⟩
theorem rule_f236b964ad48_16 (e : Evidence) :
    review check_f236b964ad48_16 e = .conflict ↔ conflictFacts check_f236b964ad48_16 e :=
  conflict_iff check_f236b964ad48_16 e
example : tests check_f236b964ad48_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第十一条（节选）　不得使用印有清真标识的包装物包装非清真食品。
直接禁止行为
-/
def check_570a15be391c_11 : Rule := ⟨.direct, "", "", "使用印有清真标识的包装物包装非清真食品"⟩
theorem rule_570a15be391c_11 (e : Evidence) :
    review check_570a15be391c_11 e = .conflict ↔ conflictFacts check_570a15be391c_11 e :=
  conflict_iff check_570a15be391c_11 e
example : tests check_570a15be391c_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第二十七条（节选）　不得藏匿、使役、买卖或者宰杀。
直接禁止行为
-/
def check_a83d2f297a4a_27 : Rule := ⟨.direct, "", "", "藏匿、使役、买卖或者宰杀"⟩
theorem rule_a83d2f297a4a_27 (e : Evidence) :
    review check_a83d2f297a4a_27 e = .conflict ↔ conflictFacts check_a83d2f297a4a_27 e :=
  conflict_iff check_a83d2f297a4a_27 e
example : tests check_a83d2f297a4a_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第十二条（节选）　禁止在禁采期、禁采区和封育期内采挖野生植物。
直接禁止行为
-/
def check_e2f21b789202_12 : Rule := ⟨.direct, "", "", "在禁采期、禁采区和封育期内采挖野生植物"⟩
theorem rule_e2f21b789202_12 (e : Evidence) :
    review check_e2f21b789202_12 e = .conflict ↔ conflictFacts check_e2f21b789202_12 e :=
  conflict_iff check_e2f21b789202_12 e
example : tests check_e2f21b789202_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四十二条（节选）　禁止在高速公路及其用地范围内非法设置棚屋、维修场、加水站、洗车点以及其他临时设施。
直接禁止行为
-/
def check_da3c012ad40b_42 : Rule := ⟨.direct, "", "", "在高速公路及其用地范围内非法设置棚屋、维修场、加水站、洗车点以及其他临时设施"⟩
theorem rule_da3c012ad40b_42 (e : Evidence) :
    review check_da3c012ad40b_42 e = .conflict ↔ conflictFacts check_da3c012ad40b_42 e :=
  conflict_iff check_da3c012ad40b_42 e
example : tests check_da3c012ad40b_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五十二条（节选）　故障车辆原则上拖移至最近的高速公路出口处或者服务区，不得强行拖移至指定场所进行维修。
直接禁止行为
-/
def check_da3c012ad40b_52 : Rule := ⟨.direct, "故障车辆原则上拖移至最近的高速公路出口处或者服务区，", "", "强行拖移至指定场所进行维修"⟩
theorem rule_da3c012ad40b_52 (e : Evidence) :
    review check_da3c012ad40b_52 e = .conflict ↔ conflictFacts check_da3c012ad40b_52 e :=
  conflict_iff check_da3c012ad40b_52 e
example : tests check_da3c012ad40b_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
