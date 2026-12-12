import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第十二条（节选）　农村应当合理配备保洁员，
办理程度核对
-/
def check_b3804afb5945_12 : Rule := ⟨"农村", .quality, "合理", "配备保洁员"⟩
theorem rule_b3804afb5945_12 (e : Evidence) :
    review check_b3804afb5945_12 e = .met ↔ fulfilled check_b3804afb5945_12 e :=
  met_iff check_b3804afb5945_12 e
example : tests check_b3804afb5945_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第十五条（节选）　市、县（区）人民政府应当逐步推进农村户用无害化卫生厕所改造和建设。
办理程度核对
-/
def check_b3804afb5945_15 : Rule := ⟨"市、县（区）人民政府", .quality, "逐步", "推进农村户用无害化卫生厕所改造和建设"⟩
theorem rule_b3804afb5945_15 (e : Evidence) :
    review check_b3804afb5945_15 e = .met ↔ fulfilled check_b3804afb5945_15 e :=
  met_iff check_b3804afb5945_15 e
example : tests check_b3804afb5945_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第三十四条（节选）　采暖供热和生产用热并用的供热企业，在居民用热和生产用热发生矛盾时，应当优先保证居民供热。
行动优先性核对
-/
def check_8899824e13c3_34 : Rule := ⟨"采暖供热和生产用热并用的供热企业，在居民用热和生产用热发生矛盾时，", .priority, "优先", "保证居民供热"⟩
theorem rule_8899824e13c3_34 (e : Evidence) :
    review check_8899824e13c3_34 e = .met ↔ fulfilled check_8899824e13c3_34 e :=
  met_iff check_8899824e13c3_34 e
example : tests check_8899824e13c3_34 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第十二条（节选）　建设单位应当按照批准通过的设计方案进行建设。
行动与明示依据核对
-/
def check_d5bbabc1c327_12 : Rule := ⟨"建设单位", .reference, "按照批准通过的设计方案", "进行建设"⟩
theorem rule_d5bbabc1c327_12 (e : Evidence) :
    review check_d5bbabc1c327_12 e = .met ↔ fulfilled check_d5bbabc1c327_12 e :=
  met_iff check_d5bbabc1c327_12 e
example : tests check_d5bbabc1c327_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第五条（节选）　市、县（区）人民政府及其有关部门，乡（镇）人民政府、街道办事处、居民委员会、村民委员会应当按照各自职责做好文明行为促进工作。
行动与明示依据核对
-/
def check_4bd7faafca9d_5 : Rule := ⟨"市、县（区）人民政府及其有关部门，乡（镇）人民政府、街道办事处、居民委员会、村民委员会", .reference, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_4bd7faafca9d_5 (e : Evidence) :
    review check_4bd7faafca9d_5 e = .met ↔ fulfilled check_4bd7faafca9d_5 e :=
  met_iff check_4bd7faafca9d_5 e
example : tests check_4bd7faafca9d_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第二十九条（节选）　基层群众性自治组织、业主委员会、行业协会应当依法组织制定社区公约、村规民约、业主规约、行业协会章程对文明行为相关内容进行约定。
行动合法性核对
-/
def check_4bd7faafca9d_29 : Rule := ⟨"基层群众性自治组织、业主委员会、行业协会", .lawful, "依法", "组织制定社区公约、村规民约、业主规约、行业协会章程对文明行为相关内容进行约定"⟩
theorem rule_4bd7faafca9d_29 (e : Evidence) :
    review check_4bd7faafca9d_29 e = .met ↔ fulfilled check_4bd7faafca9d_29 e :=
  met_iff check_4bd7faafca9d_29 e
example : tests check_4bd7faafca9d_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第十条（节选）　梅花鹿产业发展重点县（区）人民政府以及所属乡镇人民政府编制国土空间规划和村庄规划，应当合理安排畜禽养殖用地，
办理程度核对
-/
def check_4376fc22870e_10 : Rule := ⟨"梅花鹿产业发展重点县（区）人民政府以及所属乡镇人民政府编制国土空间规划和村庄规划，", .quality, "合理", "安排畜禽养殖用地"⟩
theorem rule_4376fc22870e_10 (e : Evidence) :
    review check_4376fc22870e_10 e = .met ↔ fulfilled check_4376fc22870e_10 e :=
  met_iff check_4376fc22870e_10 e
example : tests check_4376fc22870e_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第十二条（节选）　煤矿文化遗产的记录档案，应当充分利用文字、音像制品、图画、电子文本等形式，
办理程度核对
-/
def check_734a06b70d45_12 : Rule := ⟨"煤矿文化遗产的记录档案，", .quality, "充分", "利用文字、音像制品、图画、电子文本等形式"⟩
theorem rule_734a06b70d45_12 (e : Evidence) :
    review check_734a06b70d45_12 e = .met ↔ fulfilled check_734a06b70d45_12 e :=
  met_iff check_734a06b70d45_12 e
example : tests check_734a06b70d45_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文节选
第十三条（节选）　在辽河流域河道管理范围内从事水利工程和其他工程建设的，应当严格落实环保措施，
办理程度核对
-/
def check_a357b84ef0d0_13 : Rule := ⟨"在辽河流域河道管理范围内从事水利工程和其他工程建设的，", .quality, "严格", "落实环保措施"⟩
theorem rule_a357b84ef0d0_13 (e : Evidence) :
    review check_a357b84ef0d0_13 e = .met ↔ fulfilled check_a357b84ef0d0_13 e :=
  met_iff check_a357b84ef0d0_13 e
example : tests check_a357b84ef0d0_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
