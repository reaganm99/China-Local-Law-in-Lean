import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第四十八条（节选）　违反本条例第四十条第一款规定，因城市建设擅自填堵原有河道沟汊、贮水湖塘洼淀和废除原有防洪围堤的，市、县、自治县人民政府应当责令停止违法行为，限期恢复原状或者采取其他补救措施。
同版引款前件
-/
def check_814bb514de71_48 : Rule :=
  ⟨⟨"814bb514de71", 40, 1, 0⟩, "因城市建设擅自填堵原有河道沟汊、贮水湖塘洼淀和废除原有防洪围堤的，市、县、自治县人民政府应当责令停止违法行为，限期恢复原状或者采取其他补救措施"⟩
theorem rule_814bb514de71_48 (e : Evidence) :
    review check_814bb514de71_48 e = .triggerMatched ↔
      e.basis = check_814bb514de71_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_814bb514de71_48.remainder = .yes :=
  trigger_iff check_814bb514de71_48 e
example : tests check_814bb514de71_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第六十五条（节选）　违反本办法第十二条第一款规定的，责令改正，对车辆所有人处1000元罚款，对非法改装的单位或者个人处5000元罚款。
同版引款前件
-/
def check_e83476478a4d_65 : Rule :=
  ⟨⟨"e83476478a4d", 12, 1, 0⟩, "责令改正，对车辆所有人处1000元罚款，对非法改装的单位或者个人处5000元罚款"⟩
theorem rule_e83476478a4d_65 (e : Evidence) :
    review check_e83476478a4d_65 e = .triggerMatched ↔
      e.basis = check_e83476478a4d_65.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e83476478a4d_65.remainder = .yes :=
  trigger_iff check_e83476478a4d_65 e
example : tests check_e83476478a4d_65 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第六十七条（节选）　违反本办法第十七条规定的，处200元罚款。
同版引条前件
-/
def check_e83476478a4d_67 : Rule :=
  ⟨⟨"e83476478a4d", 17, 0, 0⟩, "处200元罚款"⟩
theorem rule_e83476478a4d_67 (e : Evidence) :
    review check_e83476478a4d_67 e = .triggerMatched ↔
      e.basis = check_e83476478a4d_67.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e83476478a4d_67.remainder = .yes :=
  trigger_iff check_e83476478a4d_67 e
example : tests check_e83476478a4d_67 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第三十三条（节选）　违反本条例第十四条第二款规定，保护责任单位无正当理由不履行保护职责并拒不改正的，省人民政府文化主管部门应当撤销其保护单位资格，对直接负责的主管人员和其他人员依法给予处分。
同版引款前件
-/
def check_a301548b3d4d_33 : Rule :=
  ⟨⟨"a301548b3d4d", 14, 2, 0⟩, "保护责任单位无正当理由不履行保护职责并拒不改正的，省人民政府文化主管部门应当撤销其保护单位资格，对直接负责的主管人员和其他人员依法给予处分"⟩
theorem rule_a301548b3d4d_33 (e : Evidence) :
    review check_a301548b3d4d_33 e = .triggerMatched ↔
      e.basis = check_a301548b3d4d_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a301548b3d4d_33.remainder = .yes :=
  trigger_iff check_a301548b3d4d_33 e
example : tests check_a301548b3d4d_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第三十六条（节选）　违反本条例第十一条规定，未经考核合格的公正计量服务机构、未取得计量认证合格证书的检测机构和未经考核合格、授权的计量检定机构，擅自对外营业的，责令其停止营业，可并处一千元的罚款。
同版引条前件
-/
def check_80853f44d315_36 : Rule :=
  ⟨⟨"80853f44d315", 11, 0, 0⟩, "未经考核合格的公正计量服务机构、未取得计量认证合格证书的检测机构和未经考核合格、授权的计量检定机构，擅自对外营业的，责令其停止营业，可并处一千元的罚款"⟩
theorem rule_80853f44d315_36 (e : Evidence) :
    review check_80853f44d315_36 e = .triggerMatched ↔
      e.basis = check_80853f44d315_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_80853f44d315_36.remainder = .yes :=
  trigger_iff check_80853f44d315_36 e
example : tests check_80853f44d315_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第三十七条（节选）　违反本条例第十二条规定，未依法检定或者经检定不合格继续使用计量器具的，责令其停止使用，处以一千元的罚款。
同版引条前件
-/
def check_80853f44d315_37 : Rule :=
  ⟨⟨"80853f44d315", 12, 0, 0⟩, "未依法检定或者经检定不合格继续使用计量器具的，责令其停止使用，处以一千元的罚款"⟩
theorem rule_80853f44d315_37 (e : Evidence) :
    review check_80853f44d315_37 e = .triggerMatched ↔
      e.basis = check_80853f44d315_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_80853f44d315_37.remainder = .yes :=
  trigger_iff check_80853f44d315_37 e
example : tests check_80853f44d315_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第三十九条（节选）　违反本条例第十八条规定，未按规定正确、清晰地标明商品净含量的，责令改正，处以一千元的罚款。
同版引条前件
-/
def check_80853f44d315_39 : Rule :=
  ⟨⟨"80853f44d315", 18, 0, 0⟩, "未按规定正确、清晰地标明商品净含量的，责令改正，处以一千元的罚款"⟩
theorem rule_80853f44d315_39 (e : Evidence) :
    review check_80853f44d315_39 e = .triggerMatched ↔
      e.basis = check_80853f44d315_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_80853f44d315_39.remainder = .yes :=
  trigger_iff check_80853f44d315_39 e
example : tests check_80853f44d315_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
