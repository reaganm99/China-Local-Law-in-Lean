import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第二十六条（节选）　违反本条例第十九条规定，销售的散装水泥、预拌混凝土和预拌砂浆质量不合格、计量不准确的，由县级以上地方人民政府有关行政主管部门依法给予处罚。
同版引条前件
-/
def check_c40d9fef15ef_26 : Rule :=
  ⟨⟨"c40d9fef15ef", 19, 0, 0⟩, "销售的散装水泥、预拌混凝土和预拌砂浆质量不合格、计量不准确的，由县级以上地方人民政府有关行政主管部门依法给予处罚"⟩
theorem rule_c40d9fef15ef_26 (e : Evidence) :
    review check_c40d9fef15ef_26 e = .triggerMatched ↔
      e.basis = check_c40d9fef15ef_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c40d9fef15ef_26.remainder = .yes :=
  trigger_iff check_c40d9fef15ef_26 e
example : tests check_c40d9fef15ef_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第三十条（节选）　违反本办法第六条第二款规定，未按照规定期限出具归侨、侨眷身份认定书的，对直接负责的主管人员和其他直接责任人员依法追究责任。
同版引款前件
-/
def check_1d876f5b6e0a_30 : Rule :=
  ⟨⟨"1d876f5b6e0a", 6, 2, 0⟩, "未按照规定期限出具归侨、侨眷身份认定书的，对直接负责的主管人员和其他直接责任人员依法追究责任"⟩
theorem rule_1d876f5b6e0a_30 (e : Evidence) :
    review check_1d876f5b6e0a_30 e = .triggerMatched ↔
      e.basis = check_1d876f5b6e0a_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1d876f5b6e0a_30.remainder = .yes :=
  trigger_iff check_1d876f5b6e0a_30 e
example : tests check_1d876f5b6e0a_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第四十七条（节选）　违反本办法第二十五条第一款规定，任何单位或者个人使用未核定渔业船名、未登记船籍港或者未取得相应渔业船舶证书的船舶，从事捕捞作业及其辅助活动的，没收船舶和渔具，可以并处二万元至十万元的罚款。
同版引款前件
-/
def check_8324ad2d5752_47 : Rule :=
  ⟨⟨"8324ad2d5752", 25, 1, 0⟩, "任何单位或者个人使用未核定渔业船名、未登记船籍港或者未取得相应渔业船舶证书的船舶，从事捕捞作业及其辅助活动的，没收船舶和渔具，可以并处二万元至十万元的罚款"⟩
theorem rule_8324ad2d5752_47 (e : Evidence) :
    review check_8324ad2d5752_47 e = .triggerMatched ↔
      e.basis = check_8324ad2d5752_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8324ad2d5752_47.remainder = .yes :=
  trigger_iff check_8324ad2d5752_47 e
example : tests check_8324ad2d5752_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第五十条（节选）　违反本条例第二十三条第一款规定，施工单位使用不符合室内环境质量标准的材料进行装修的，责令改正，并处以装修工程合同价款百分之二以上百分之四以下的罚款。
同版引款前件
-/
def check_e9cdd2da3691_50 : Rule :=
  ⟨⟨"e9cdd2da3691", 23, 1, 0⟩, "施工单位使用不符合室内环境质量标准的材料进行装修的，责令改正，并处以装修工程合同价款百分之二以上百分之四以下的罚款"⟩
theorem rule_e9cdd2da3691_50 (e : Evidence) :
    review check_e9cdd2da3691_50 e = .triggerMatched ↔
      e.basis = check_e9cdd2da3691_50.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e9cdd2da3691_50.remainder = .yes :=
  trigger_iff check_e9cdd2da3691_50 e
example : tests check_e9cdd2da3691_50 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第二十六条（节选）　违反本条例第七条规定，水利工程未经验收或者验收不合格投入使用的，由县级以上地方人民政府水行政主管部门责令停止使用，并责令建设单位采取补救措施，限期验收，对建设单位处水利工程合同价款百分之二以上百分之四以下罚款。
同版引条前件
-/
def check_9d12f80c5e90_26 : Rule :=
  ⟨⟨"9d12f80c5e90", 7, 0, 0⟩, "水利工程未经验收或者验收不合格投入使用的，由县级以上地方人民政府水行政主管部门责令停止使用，并责令建设单位采取补救措施，限期验收，对建设单位处水利工程合同价款百分之二以上百分之四以下罚款"⟩
theorem rule_9d12f80c5e90_26 (e : Evidence) :
    review check_9d12f80c5e90_26 e = .triggerMatched ↔
      e.basis = check_9d12f80c5e90_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9d12f80c5e90_26.remainder = .yes :=
  trigger_iff check_9d12f80c5e90_26 e
example : tests check_9d12f80c5e90_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第四十七条（节选）　违反本条例第二十四条规定，无证采砂、未在指定的区域开采或者超许可总量开采的，由省人民政府及沿海设区的市、县（市、区）人民政府海洋与渔业、国土资源行政主管部门按照各自职责，依照《中华人民共和国海域使用管理法》《中华人民共和国矿产资源法》等法律、法规予以处罚。
同版引条前件
-/
def check_f2574a4b8563_47 : Rule :=
  ⟨⟨"f2574a4b8563", 24, 0, 0⟩, "无证采砂、未在指定的区域开采或者超许可总量开采的，由省人民政府及沿海设区的市、县（市、区）人民政府海洋与渔业、国土资源行政主管部门按照各自职责，依照《中华人民共和国海域使用管理法》《中华人民共和国矿产资源法》等法律、法规予以处罚"⟩
theorem rule_f2574a4b8563_47 (e : Evidence) :
    review check_f2574a4b8563_47 e = .triggerMatched ↔
      e.basis = check_f2574a4b8563_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f2574a4b8563_47.remainder = .yes :=
  trigger_iff check_f2574a4b8563_47 e
example : tests check_f2574a4b8563_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第四十条（节选）　违反本条例第二十一条第二款规定，未凭《渔业船网工具指标批准书》制造渔业捕捞船舶的，责令停止制造，没收违法所得，并处以所制造渔业船舶造价的百分之五以下的罚款，但罚款数额最高不得超过五万元。
同版引款前件
-/
def check_e15f6fdb746a_40 : Rule :=
  ⟨⟨"e15f6fdb746a", 21, 2, 0⟩, "未凭《渔业船网工具指标批准书》制造渔业捕捞船舶的，责令停止制造，没收违法所得，并处以所制造渔业船舶造价的百分之五以下的罚款，但罚款数额最高不得超过五万元"⟩
theorem rule_e15f6fdb746a_40 (e : Evidence) :
    review check_e15f6fdb746a_40 e = .triggerMatched ↔
      e.basis = check_e15f6fdb746a_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e15f6fdb746a_40.remainder = .yes :=
  trigger_iff check_e15f6fdb746a_40 e
example : tests check_e15f6fdb746a_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第四十一条（节选）　违反本条例第三十条规定，雇用不符合从业条件的人员上船作业的，责令改正，并可按照每雇用一人罚款一千元对船舶经营者予以处罚。
同版引条前件
-/
def check_e15f6fdb746a_41 : Rule :=
  ⟨⟨"e15f6fdb746a", 30, 0, 0⟩, "雇用不符合从业条件的人员上船作业的，责令改正，并可按照每雇用一人罚款一千元对船舶经营者予以处罚"⟩
theorem rule_e15f6fdb746a_41 (e : Evidence) :
    review check_e15f6fdb746a_41 e = .triggerMatched ↔
      e.basis = check_e15f6fdb746a_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e15f6fdb746a_41.remainder = .yes :=
  trigger_iff check_e15f6fdb746a_41 e
example : tests check_e15f6fdb746a_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第四十四条（节选）　违反本条例第二十七条规定，未经批准采伐生态公益林的，依照森林法律、法规的规定处罚。
同版引条前件
-/
def check_f4396bc09c9d_44 : Rule :=
  ⟨⟨"f4396bc09c9d", 27, 0, 0⟩, "未经批准采伐生态公益林的，依照森林法律、法规的规定处罚"⟩
theorem rule_f4396bc09c9d_44 (e : Evidence) :
    review check_f4396bc09c9d_44 e = .triggerMatched ↔
      e.basis = check_f4396bc09c9d_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f4396bc09c9d_44.remainder = .yes :=
  trigger_iff check_f4396bc09c9d_44 e
example : tests check_f4396bc09c9d_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
