import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第十条（节选）　城市排水设施的保护范围为：（一）排水及其再生水干线管道边缘两侧各五米以内，排水支线管道边缘两侧各一点五米以内；（二）排水沟护坡两侧各一米以内，排水渠护坡两侧各三米以内。
列举事项的分项归属
-/
def check_b6fa0ff1c522_10 : Rule :=
  ⟨"城市排水设施的保护范围为：", .candidate, ["排水及其再生水干线管道边缘两侧各五米以内，排水支线管道边缘两侧各一点五米以内", "排水沟护坡两侧各一米以内，排水渠护坡两侧各三米以内"]⟩
theorem rule_b6fa0ff1c522_10 (e : Evidence) :
    confirmed check_b6fa0ff1c522_10 e = true ↔ e.sameCase = true ∧ e.common check_b6fa0ff1c522_10.head = .yes ∧
      (∃ s ∈ check_b6fa0ff1c522_10.items, matched check_b6fa0ff1c522_10 e s = true) ∧
      (requiresAll check_b6fa0ff1c522_10.mode = true → ∀ s ∈ check_b6fa0ff1c522_10.items, accounted check_b6fa0ff1c522_10 e s = true) :=
  confirmed_iff check_b6fa0ff1c522_10 e
set_option maxRecDepth 4096 in
example : tests check_b6fa0ff1c522_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市磁州窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664
原文节选
第十一条（节选）　本条例第十条规定范围以外的下列磁州窑文化资源，可以经申请列入保护名录：（一）磁州窑特色制瓷工艺和流程；（二）能够反映磁州窑陶瓷传统制作技艺且保存完好的窑炉、作坊和矿址等；（三）具有磁州窑文化价值的重要实物、文献、手稿、图书资料、影像资料等；（四）具有磁州窑文化价值的磁州窑传统制作技艺项目及能够熟练掌握、运用和传承相关技艺的专业人员或者团体（称为“技艺代表人”）；（五）具有磁州窑文化价值的民间文学、艺术和民俗等；（六）其他需要保护的磁州窑文化资源。
列举事项的分项归属
-/
def check_d3dc80683c58_11 : Rule :=
  ⟨"本条例第十条规定范围以外的下列磁州窑文化资源，可以经申请列入保护名录：", .candidate, ["磁州窑特色制瓷工艺和流程", "能够反映磁州窑陶瓷传统制作技艺且保存完好的窑炉、作坊和矿址等", "具有磁州窑文化价值的重要实物、文献、手稿、图书资料、影像资料等", "具有磁州窑文化价值的磁州窑传统制作技艺项目及能够熟练掌握、运用和传承相关技艺的专业人员或者团体（称为“技艺代表人”）", "具有磁州窑文化价值的民间文学、艺术和民俗等", "其他需要保护的磁州窑文化资源"]⟩
theorem rule_d3dc80683c58_11 (e : Evidence) :
    confirmed check_d3dc80683c58_11 e = true ↔ e.sameCase = true ∧ e.common check_d3dc80683c58_11.head = .yes ∧
      (∃ s ∈ check_d3dc80683c58_11.items, matched check_d3dc80683c58_11 e s = true) ∧
      (requiresAll check_d3dc80683c58_11.mode = true → ∀ s ∈ check_d3dc80683c58_11.items, accounted check_d3dc80683c58_11 e s = true) :=
  confirmed_iff check_d3dc80683c58_11 e
set_option maxRecDepth 4096 in
example : tests check_d3dc80683c58_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第八条（节选）　依法成立的见义勇为工作协会，在承担平安建设职能的领导机构指导下，按照相关法律法规和章程规定，协助做好见义勇为人员确认、奖励和保障的下列工作：（一）褒扬奖励见义勇为人员；（二）保障见义勇为人员相关权益；（三）慰问见义勇为伤残人员和死亡人员遗属等；（四）帮扶生活困难的见义勇为人员家庭；（五）宣传见义勇为事迹；（六）章程规定的其他工作。
列举事项的分项归属
-/
def check_4c1e339b97ca_8 : Rule :=
  ⟨"依法成立的见义勇为工作协会，在承担平安建设职能的领导机构指导下，按照相关法律法规和章程规定，协助做好见义勇为人员确认、奖励和保障的下列工作：", .candidate, ["褒扬奖励见义勇为人员", "保障见义勇为人员相关权益", "慰问见义勇为伤残人员和死亡人员遗属等", "帮扶生活困难的见义勇为人员家庭", "宣传见义勇为事迹", "章程规定的其他工作"]⟩
theorem rule_4c1e339b97ca_8 (e : Evidence) :
    confirmed check_4c1e339b97ca_8 e = true ↔ e.sameCase = true ∧ e.common check_4c1e339b97ca_8.head = .yes ∧
      (∃ s ∈ check_4c1e339b97ca_8.items, matched check_4c1e339b97ca_8 e s = true) ∧
      (requiresAll check_4c1e339b97ca_8.mode = true → ∀ s ∈ check_4c1e339b97ca_8.items, accounted check_4c1e339b97ca_8 e s = true) :=
  confirmed_iff check_4c1e339b97ca_8 e
set_option maxRecDepth 4096 in
example : tests check_4c1e339b97ca_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
