import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第六十九条（节选）　违反本条例第四十九条第一款规定，拒交、逃交、少交车辆通行费的，处应交通行费五倍罚款。
同版引款前件
-/
def check_831da815302e_69 : Rule :=
  ⟨⟨"831da815302e", 49, 1, 0⟩, "拒交、逃交、少交车辆通行费的，处应交通行费五倍罚款"⟩
theorem rule_831da815302e_69 (e : Evidence) :
    review check_831da815302e_69 e = .triggerMatched ↔
      e.basis = check_831da815302e_69.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_831da815302e_69.remainder = .yes :=
  trigger_iff check_831da815302e_69 e
example : tests check_831da815302e_69 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第四十六条（节选）　违反本条例第二十一条规定的，由市场监督管理部门依法予以处罚。
同版引条前件
-/
def check_da1a1e9ed21e_46 : Rule :=
  ⟨⟨"da1a1e9ed21e", 21, 0, 0⟩, "由市场监督管理部门依法予以处罚"⟩
theorem rule_da1a1e9ed21e_46 (e : Evidence) :
    review check_da1a1e9ed21e_46 e = .triggerMatched ↔
      e.basis = check_da1a1e9ed21e_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_da1a1e9ed21e_46.remainder = .yes :=
  trigger_iff check_da1a1e9ed21e_46 e
example : tests check_da1a1e9ed21e_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第三十五条（节选）　违反本条例第二十条规定，未经有批准权的人民政府批准，擅自将以划拨方式取得的土地使用权转让的，由县级以上人民政府土地主管部门责令其缴纳土地使用权出让金，没收其非法所得，并按出让金的百分之五十处以罚款。
同版引条前件
-/
def check_0a05f7f7fd9a_35 : Rule :=
  ⟨⟨"0a05f7f7fd9a", 20, 0, 0⟩, "未经有批准权的人民政府批准，擅自将以划拨方式取得的土地使用权转让的，由县级以上人民政府土地主管部门责令其缴纳土地使用权出让金，没收其非法所得，并按出让金的百分之五十处以罚款"⟩
theorem rule_0a05f7f7fd9a_35 (e : Evidence) :
    review check_0a05f7f7fd9a_35 e = .triggerMatched ↔
      e.basis = check_0a05f7f7fd9a_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0a05f7f7fd9a_35.remainder = .yes :=
  trigger_iff check_0a05f7f7fd9a_35 e
example : tests check_0a05f7f7fd9a_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第六十八条（节选）　违反本条例第二十二条第一款规定，建设单位未将防治扬尘污染的费用列入工程造价即开工建设的，由住房和城乡建设、交通运输、水利等扬尘监督管理部门按照职责分工，责令停止施工。
同版引款前件
-/
def check_22c0a992b1de_68 : Rule :=
  ⟨⟨"22c0a992b1de", 22, 1, 0⟩, "建设单位未将防治扬尘污染的费用列入工程造价即开工建设的，由住房和城乡建设、交通运输、水利等扬尘监督管理部门按照职责分工，责令停止施工"⟩
theorem rule_22c0a992b1de_68 (e : Evidence) :
    review check_22c0a992b1de_68 e = .triggerMatched ↔
      e.basis = check_22c0a992b1de_68.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_22c0a992b1de_68.remainder = .yes :=
  trigger_iff check_22c0a992b1de_68 e
example : tests check_22c0a992b1de_68 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第三十条（节选）　违反本办法第十二条第二款规定的，由同级人民政府责令有关部门改正。
同版引款前件
-/
def check_f9cd050fb1b9_30 : Rule :=
  ⟨⟨"f9cd050fb1b9", 12, 2, 0⟩, "由同级人民政府责令有关部门改正"⟩
theorem rule_f9cd050fb1b9_30 (e : Evidence) :
    review check_f9cd050fb1b9_30 e = .triggerMatched ↔
      e.basis = check_f9cd050fb1b9_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f9cd050fb1b9_30.remainder = .yes :=
  trigger_iff check_f9cd050fb1b9_30 e
example : tests check_f9cd050fb1b9_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第三十四条（节选）　违反本办法第六条规定，未取得资质等级证书承担工程设计、施工的，或者委托无设计、施工资格单位承担工程设计和施工的，由建设主管部门按照有关法律、法规处理。
同版引条前件
-/
def check_ff68e9000a86_34 : Rule :=
  ⟨⟨"ff68e9000a86", 6, 0, 0⟩, "未取得资质等级证书承担工程设计、施工的，或者委托无设计、施工资格单位承担工程设计和施工的，由建设主管部门按照有关法律、法规处理"⟩
theorem rule_ff68e9000a86_34 (e : Evidence) :
    review check_ff68e9000a86_34 e = .triggerMatched ↔
      e.basis = check_ff68e9000a86_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ff68e9000a86_34.remainder = .yes :=
  trigger_iff check_ff68e9000a86_34 e
example : tests check_ff68e9000a86_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第五十一条（节选）　违反本办法第三十三条第一款规定，拒不服从防汛指挥机构的监督管理和防汛调度的，由防汛指挥机构报请县级以上人民政府批准后，予以强制执行。
同版引款前件
-/
def check_b5d1a5ca8b9e_51 : Rule :=
  ⟨⟨"b5d1a5ca8b9e", 33, 1, 0⟩, "拒不服从防汛指挥机构的监督管理和防汛调度的，由防汛指挥机构报请县级以上人民政府批准后，予以强制执行"⟩
theorem rule_b5d1a5ca8b9e_51 (e : Evidence) :
    review check_b5d1a5ca8b9e_51 e = .triggerMatched ↔
      e.basis = check_b5d1a5ca8b9e_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b5d1a5ca8b9e_51.remainder = .yes :=
  trigger_iff check_b5d1a5ca8b9e_51 e
example : tests check_b5d1a5ca8b9e_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第三十三条（节选）　违反本条例第二十九条第一款规定的，按照有关法律、法规的规定处理。
同版引款前件
-/
def check_6cb481994a2c_33 : Rule :=
  ⟨⟨"6cb481994a2c", 29, 1, 0⟩, "按照有关法律、法规的规定处理"⟩
theorem rule_6cb481994a2c_33 (e : Evidence) :
    review check_6cb481994a2c_33 e = .triggerMatched ↔
      e.basis = check_6cb481994a2c_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6cb481994a2c_33.remainder = .yes :=
  trigger_iff check_6cb481994a2c_33 e
example : tests check_6cb481994a2c_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第四十五条（节选）　违反本条例第十八条第二款规定，擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施的，依据《中华人民共和国无障碍环境建设法》第六十五条规定予以处罚。
同版引款前件
-/
def check_5a223fca4f85_45 : Rule :=
  ⟨⟨"5a223fca4f85", 18, 2, 0⟩, "擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施的，依据《中华人民共和国无障碍环境建设法》第六十五条规定予以处罚"⟩
theorem rule_5a223fca4f85_45 (e : Evidence) :
    review check_5a223fca4f85_45 e = .triggerMatched ↔
      e.basis = check_5a223fca4f85_45.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5a223fca4f85_45.remainder = .yes :=
  trigger_iff check_5a223fca4f85_45 e
example : tests check_5a223fca4f85_45 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第三十三条（节选）　违反本条例第二十二条规定，不按期缴纳水费的，按供水合同约定承担违约责任。
同版引条前件
-/
def check_8b6d3b098901_33 : Rule :=
  ⟨⟨"8b6d3b098901", 22, 0, 0⟩, "不按期缴纳水费的，按供水合同约定承担违约责任"⟩
theorem rule_8b6d3b098901_33 (e : Evidence) :
    review check_8b6d3b098901_33 e = .triggerMatched ↔
      e.basis = check_8b6d3b098901_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8b6d3b098901_33.remainder = .yes :=
  trigger_iff check_8b6d3b098901_33 e
example : tests check_8b6d3b098901_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
