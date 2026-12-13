import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四十五条（节选）　违反本条例第十四条规定，转让房地产的，分别由县级以上房产管理部门、土地管理部门责令改正或补办登记手续，没收违法所得，并可分别处以转让的房地产价款1%～5%的罚款。
同版引条前件
-/
def check_08a127f5685d_45 : Rule :=
  ⟨⟨"08a127f5685d", 14, 0, 0⟩, "转让房地产的，分别由县级以上房产管理部门、土地管理部门责令改正或补办登记手续，没收违法所得，并可分别处以转让的房地产价款1%～5%的罚款"⟩
theorem rule_08a127f5685d_45 (e : Evidence) :
    review check_08a127f5685d_45 e = .triggerMatched ↔
      e.basis = check_08a127f5685d_45.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_08a127f5685d_45.remainder = .yes :=
  trigger_iff check_08a127f5685d_45 e
example : tests check_08a127f5685d_45 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四十七条（节选）　违反本条例第二十二条规定，不申报或瞒报房地产成交价格的，分别由县级以上房产管理部门、土地管理部门责令申报，并可分别处以二千元至二万元的罚款。
同版引条前件
-/
def check_08a127f5685d_47 : Rule :=
  ⟨⟨"08a127f5685d", 22, 0, 0⟩, "不申报或瞒报房地产成交价格的，分别由县级以上房产管理部门、土地管理部门责令申报，并可分别处以二千元至二万元的罚款"⟩
theorem rule_08a127f5685d_47 (e : Evidence) :
    review check_08a127f5685d_47 e = .triggerMatched ↔
      e.basis = check_08a127f5685d_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_08a127f5685d_47.remainder = .yes :=
  trigger_iff check_08a127f5685d_47 e
example : tests check_08a127f5685d_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四十八条（节选）　违反本条例第二十五条规定，不办理抵押登记的，分别由县级以上房产管理部门、土地管理部门责令补办登记手续，并可分别处以抵押的房屋价款和土地使用权价款1%～5%的罚款。
同版引条前件
-/
def check_08a127f5685d_48 : Rule :=
  ⟨⟨"08a127f5685d", 25, 0, 0⟩, "不办理抵押登记的，分别由县级以上房产管理部门、土地管理部门责令补办登记手续，并可分别处以抵押的房屋价款和土地使用权价款1%～5%的罚款"⟩
theorem rule_08a127f5685d_48 (e : Evidence) :
    review check_08a127f5685d_48 e = .triggerMatched ↔
      e.basis = check_08a127f5685d_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_08a127f5685d_48.remainder = .yes :=
  trigger_iff check_08a127f5685d_48 e
example : tests check_08a127f5685d_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第三十二条（节选）　违反本办法第十七条第二款规定，造成地下水水位下降、地表塌陷和植被枯死，对其他单位和个人的生活、生产造成损失的，采矿单位或者建设单位应当采取补救措施，依法赔偿损失。
同版引款前件
-/
def check_b330a62c6896_32 : Rule :=
  ⟨⟨"b330a62c6896", 17, 2, 0⟩, "造成地下水水位下降、地表塌陷和植被枯死，对其他单位和个人的生活、生产造成损失的，采矿单位或者建设单位应当采取补救措施，依法赔偿损失"⟩
theorem rule_b330a62c6896_32 (e : Evidence) :
    review check_b330a62c6896_32 e = .triggerMatched ↔
      e.basis = check_b330a62c6896_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b330a62c6896_32.remainder = .yes :=
  trigger_iff check_b330a62c6896_32 e
example : tests check_b330a62c6896_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第六十九条（节选）　违反本条例第二十条第三款规定，建设单位将备案受理单位决定重新组织竣工验收的工程，在重新组织竣工验收前，擅自使用的，由备案受理单位责令停止使用，处工程合同价款百分之二以上百分之四以下罚款。
同版引款前件
-/
def check_942a65b11222_69 : Rule :=
  ⟨⟨"942a65b11222", 20, 3, 0⟩, "建设单位将备案受理单位决定重新组织竣工验收的工程，在重新组织竣工验收前，擅自使用的，由备案受理单位责令停止使用，处工程合同价款百分之二以上百分之四以下罚款"⟩
theorem rule_942a65b11222_69 (e : Evidence) :
    review check_942a65b11222_69 e = .triggerMatched ↔
      e.basis = check_942a65b11222_69.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_942a65b11222_69.remainder = .yes :=
  trigger_iff check_942a65b11222_69 e
example : tests check_942a65b11222_69 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第二十四条（节选）　违反本条例第十七条第二款规定，黏土实心砖生产企业未按要求取土的，由自然资源行政主管部门依照土地管理法律、法规予以处罚。
同版引款前件
-/
def check_0dc05f45e9b9_24 : Rule :=
  ⟨⟨"0dc05f45e9b9", 17, 2, 0⟩, "黏土实心砖生产企业未按要求取土的，由自然资源行政主管部门依照土地管理法律、法规予以处罚"⟩
theorem rule_0dc05f45e9b9_24 (e : Evidence) :
    review check_0dc05f45e9b9_24 e = .triggerMatched ↔
      e.basis = check_0dc05f45e9b9_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0dc05f45e9b9_24.remainder = .yes :=
  trigger_iff check_0dc05f45e9b9_24 e
example : tests check_0dc05f45e9b9_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第四十二条（节选）　违反本条例第二十二条规定，在森林公园内违法从事建设活动的，依法由县级以上林业、自然资源、住房和城乡建设、生态环境等有关主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，依照有关法律、法规处罚。
同版引条前件
-/
def check_47c4715ba7f8_42 : Rule :=
  ⟨⟨"47c4715ba7f8", 22, 0, 0⟩, "在森林公园内违法从事建设活动的，依法由县级以上林业、自然资源、住房和城乡建设、生态环境等有关主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，依照有关法律、法规处罚"⟩
theorem rule_47c4715ba7f8_42 (e : Evidence) :
    review check_47c4715ba7f8_42 e = .triggerMatched ↔
      e.basis = check_47c4715ba7f8_42.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_47c4715ba7f8_42.remainder = .yes :=
  trigger_iff check_47c4715ba7f8_42 e
example : tests check_47c4715ba7f8_42 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第四十七条（节选）　违反本条例第二十五条第二款规定，利用报废或者应当报废的船舶和浮动设施在内河航行或者作业的，由县级以上交通运输主管部门责令停止航行或者作业，并对船舶、浮动设施予以没收。
同版引款前件
-/
def check_6a6d80b280cc_47 : Rule :=
  ⟨⟨"6a6d80b280cc", 25, 2, 0⟩, "利用报废或者应当报废的船舶和浮动设施在内河航行或者作业的，由县级以上交通运输主管部门责令停止航行或者作业，并对船舶、浮动设施予以没收"⟩
theorem rule_6a6d80b280cc_47 (e : Evidence) :
    review check_6a6d80b280cc_47 e = .triggerMatched ↔
      e.basis = check_6a6d80b280cc_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6a6d80b280cc_47.remainder = .yes :=
  trigger_iff check_6a6d80b280cc_47 e
example : tests check_6a6d80b280cc_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第三十七条（节选）　违反本条例第二十七条规定，高速公路经营管理单位放行违法超限超载货物运输车辆驶入高速公路的，由县级以上交通运输综合执法机构没收放行车辆通行其管辖高速公路的通行费，并按照每车（辆）次处二千元罚款。
同版引条前件
-/
def check_11747e6df200_37 : Rule :=
  ⟨⟨"11747e6df200", 27, 0, 0⟩, "高速公路经营管理单位放行违法超限超载货物运输车辆驶入高速公路的，由县级以上交通运输综合执法机构没收放行车辆通行其管辖高速公路的通行费，并按照每车（辆）次处二千元罚款"⟩
theorem rule_11747e6df200_37 (e : Evidence) :
    review check_11747e6df200_37 e = .triggerMatched ↔
      e.basis = check_11747e6df200_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_11747e6df200_37.remainder = .yes :=
  trigger_iff check_11747e6df200_37 e
example : tests check_11747e6df200_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
