import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第二十六条（节选）　违反本条例第十四条规定的，由有关行政主管部门按照相关法律、法规进行处罚。
同版引条前件
-/
def check_66a9e790836c_26 : Rule :=
  ⟨⟨"66a9e790836c", 14, 0, 0⟩, "由有关行政主管部门按照相关法律、法规进行处罚"⟩
theorem rule_66a9e790836c_26 (e : Evidence) :
    review check_66a9e790836c_26 e = .triggerMatched ↔
      e.basis = check_66a9e790836c_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_66a9e790836c_26.remainder = .yes :=
  trigger_iff check_66a9e790836c_26 e
example : tests check_66a9e790836c_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第十八条（节选）　违反本条例第十四条规定，侵占公共体育设施或者经批准征用体育设施，但不按规定先行择地新建偿还的，由县级以上体育行政部门会同土地管理部门和建设规划部门责令限期改正，并依法承担民事责任。
同版引条前件
-/
def check_700b1c6fe47b_18 : Rule :=
  ⟨⟨"700b1c6fe47b", 14, 0, 0⟩, "侵占公共体育设施或者经批准征用体育设施，但不按规定先行择地新建偿还的，由县级以上体育行政部门会同土地管理部门和建设规划部门责令限期改正，并依法承担民事责任"⟩
theorem rule_700b1c6fe47b_18 (e : Evidence) :
    review check_700b1c6fe47b_18 e = .triggerMatched ↔
      e.basis = check_700b1c6fe47b_18.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_700b1c6fe47b_18.remainder = .yes :=
  trigger_iff check_700b1c6fe47b_18 e
example : tests check_700b1c6fe47b_18 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第二十四条（节选）　违反本条例第十四条第一款规定的，由县级以上新型墙体材料行政主管部门报请本级人民政府依法取缔。
同版引款前件
-/
def check_224995b3831f_24 : Rule :=
  ⟨⟨"224995b3831f", 14, 1, 0⟩, "由县级以上新型墙体材料行政主管部门报请本级人民政府依法取缔"⟩
theorem rule_224995b3831f_24 (e : Evidence) :
    review check_224995b3831f_24 e = .triggerMatched ↔
      e.basis = check_224995b3831f_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_224995b3831f_24.remainder = .yes :=
  trigger_iff check_224995b3831f_24 e
example : tests check_224995b3831f_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第四十八条（节选）　违反本办法第二十四条规定，向未成年人提供文身服务的，相关部门依照有关规定予以处罚。
同版引条前件
-/
def check_56303d26da9f_48 : Rule :=
  ⟨⟨"56303d26da9f", 24, 0, 0⟩, "向未成年人提供文身服务的，相关部门依照有关规定予以处罚"⟩
theorem rule_56303d26da9f_48 (e : Evidence) :
    review check_56303d26da9f_48 e = .triggerMatched ↔
      e.basis = check_56303d26da9f_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_56303d26da9f_48.remainder = .yes :=
  trigger_iff check_56303d26da9f_48 e
example : tests check_56303d26da9f_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第三十三条（节选）　违反本条例第二十五条规定的，应当依法承担民事责任，并对主管人员和直接责任人员给予行政处分。
同版引条前件
-/
def check_4491ad461c80_33 : Rule :=
  ⟨⟨"4491ad461c80", 25, 0, 0⟩, "应当依法承担民事责任，并对主管人员和直接责任人员给予行政处分"⟩
theorem rule_4491ad461c80_33 (e : Evidence) :
    review check_4491ad461c80_33 e = .triggerMatched ↔
      e.basis = check_4491ad461c80_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4491ad461c80_33.remainder = .yes :=
  trigger_iff check_4491ad461c80_33 e
example : tests check_4491ad461c80_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第二十七条（节选）　违反本条例第十一条规定的，由工商行政主管部门依照广告法律、法规的规定予以处罚。
同版引条前件
-/
def check_89cfef37425b_27 : Rule :=
  ⟨⟨"89cfef37425b", 11, 0, 0⟩, "由工商行政主管部门依照广告法律、法规的规定予以处罚"⟩
theorem rule_89cfef37425b_27 (e : Evidence) :
    review check_89cfef37425b_27 e = .triggerMatched ↔
      e.basis = check_89cfef37425b_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_89cfef37425b_27.remainder = .yes :=
  trigger_iff check_89cfef37425b_27 e
example : tests check_89cfef37425b_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第十七条（节选）　违反本条例第九条规定的，由县级以上人民政府节能行政主管部门报请同级人民政府，按照国家规定的权限，责令停止建设或者停止使用。
同版引条前件
-/
def check_cd5dce7ffe4d_17 : Rule :=
  ⟨⟨"cd5dce7ffe4d", 9, 0, 0⟩, "由县级以上人民政府节能行政主管部门报请同级人民政府，按照国家规定的权限，责令停止建设或者停止使用"⟩
theorem rule_cd5dce7ffe4d_17 (e : Evidence) :
    review check_cd5dce7ffe4d_17 e = .triggerMatched ↔
      e.basis = check_cd5dce7ffe4d_17.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_cd5dce7ffe4d_17.remainder = .yes :=
  trigger_iff check_cd5dce7ffe4d_17 e
example : tests check_cd5dce7ffe4d_17 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第二十条（节选）　违反本条例第十条规定，拒不进行更新改造或者更新改造后仍达不到国家规定的，由县级以上人民政府节能行政主管部门，依法报请同级人民政府，按照国家的规定，责令停止使用。
同版引条前件
-/
def check_cd5dce7ffe4d_20 : Rule :=
  ⟨⟨"cd5dce7ffe4d", 10, 0, 0⟩, "拒不进行更新改造或者更新改造后仍达不到国家规定的，由县级以上人民政府节能行政主管部门，依法报请同级人民政府，按照国家的规定，责令停止使用"⟩
theorem rule_cd5dce7ffe4d_20 (e : Evidence) :
    review check_cd5dce7ffe4d_20 e = .triggerMatched ↔
      e.basis = check_cd5dce7ffe4d_20.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_cd5dce7ffe4d_20.remainder = .yes :=
  trigger_iff check_cd5dce7ffe4d_20 e
example : tests check_cd5dce7ffe4d_20 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第五十八条（节选）　违反本条例第四十六条规定的，依照有关法律、法规的规定处罚。
同版引条前件
-/
def check_517a249f2352_58 : Rule :=
  ⟨⟨"517a249f2352", 46, 0, 0⟩, "依照有关法律、法规的规定处罚"⟩
theorem rule_517a249f2352_58 (e : Evidence) :
    review check_517a249f2352_58 e = .triggerMatched ↔
      e.basis = check_517a249f2352_58.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_517a249f2352_58.remainder = .yes :=
  trigger_iff check_517a249f2352_58 e
example : tests check_517a249f2352_58 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
