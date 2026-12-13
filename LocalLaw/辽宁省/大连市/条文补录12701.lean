import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第三条（节选）　本条例所称水土保持，是指对自然因素和人为活动造成水土流失所采取的预防和治理措施。
本法规术语与完整定义的双向比对
-/
def check_fe93f5db987d_3 : Rule :=
  ⟨"水土保持", "对自然因素和人为活动造成水土流失所采取的预防和治理措施"⟩
theorem rule_fe93f5db987d_3 (e : Review) :
    assess check_fe93f5db987d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fe93f5db987d_3.term = .yes ∧
      ((e.description check_fe93f5db987d_3.meaning = .yes ∧ e.usage check_fe93f5db987d_3.term = .no) ∨
       (e.description check_fe93f5db987d_3.meaning = .no ∧ e.usage check_fe93f5db987d_3.term = .yes)) :=
  conflict_iff check_fe93f5db987d_3 e
example : tests check_fe93f5db987d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第二条（节选）　本条例所称海域，是指由本市管理的内水、领海的水面、水体、海床和底土。
本法规术语与完整定义的双向比对
-/
def check_b0d9c219fc9c_2 : Rule :=
  ⟨"海域", "由本市管理的内水、领海的水面、水体、海床和底土"⟩
theorem rule_b0d9c219fc9c_2 (e : Review) :
    assess check_b0d9c219fc9c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b0d9c219fc9c_2.term = .yes ∧
      ((e.description check_b0d9c219fc9c_2.meaning = .yes ∧ e.usage check_b0d9c219fc9c_2.term = .no) ∨
       (e.description check_b0d9c219fc9c_2.meaning = .no ∧ e.usage check_b0d9c219fc9c_2.term = .yes)) :=
  conflict_iff check_b0d9c219fc9c_2 e
example : tests check_b0d9c219fc9c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第二条（节选）　本条例所称特种海产品，是指大连沿海海域特有的具有较高经济价值的刺参、皱纹盘鲍、栉孔扇贝、光棘球海胆(紫海胆)、海刺猬(黄海胆)、香螺、脉红螺(红里子)、魁蚶(赤贝)、栉江珧(簸萁蛤)等地方名贵海产品。
本法规术语与完整定义的双向比对
-/
def check_dd30426d3c99_2 : Rule :=
  ⟨"特种海产品", "大连沿海海域特有的具有较高经济价值的刺参、皱纹盘鲍、栉孔扇贝、光棘球海胆(紫海胆)、海刺猬(黄海胆)、香螺、脉红螺(红里子)、魁蚶(赤贝)、栉江珧(簸萁蛤)等地方名贵海产品"⟩
theorem rule_dd30426d3c99_2 (e : Review) :
    assess check_dd30426d3c99_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dd30426d3c99_2.term = .yes ∧
      ((e.description check_dd30426d3c99_2.meaning = .yes ∧ e.usage check_dd30426d3c99_2.term = .no) ∨
       (e.description check_dd30426d3c99_2.meaning = .no ∧ e.usage check_dd30426d3c99_2.term = .yes)) :=
  conflict_iff check_dd30426d3c99_2 e
example : tests check_dd30426d3c99_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
