import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第五条（节选）　市场主体应当遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、劳动者权益保护、消费者权益保护等方面的法定义务。
应为事项正反记录核对
-/
def check_6504949c0f4e_5 : Rule :=
  ⟨"市场主体", .duty, "遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、劳动者权益保护、消费者权益保护等方面的法定义务"⟩
theorem rule_6504949c0f4e_5 (e : Evidence) :
    (review check_6504949c0f4e_5 e = present check_6504949c0f4e_5.mode ↔ eligible check_6504949c0f4e_5 e ∧
      e.confirms check_6504949c0f4e_5.conduct = .yes ∧ e.refutes check_6504949c0f4e_5.conduct = .no) ∧
    (review check_6504949c0f4e_5 e = absent check_6504949c0f4e_5.mode ↔ eligible check_6504949c0f4e_5 e ∧
      e.confirms check_6504949c0f4e_5.conduct = .no ∧ e.refutes check_6504949c0f4e_5.conduct = .yes) ∧
    (review check_6504949c0f4e_5 e = .conflict ↔ eligible check_6504949c0f4e_5 e ∧
      e.confirms check_6504949c0f4e_5.conduct = .yes ∧ e.refutes check_6504949c0f4e_5.conduct = .yes) :=
  outcomes check_6504949c0f4e_5 e
example : tests check_6504949c0f4e_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第十五条（节选）　公园游乐设施应当在娱乐活动区集中设置并符合有关技术规范和安全标准。
应为事项正反记录核对
-/
def check_ad63e44c3c02_15 : Rule :=
  ⟨"公园游乐设施", .duty, "在娱乐活动区集中设置并符合有关技术规范和安全标准"⟩
theorem rule_ad63e44c3c02_15 (e : Evidence) :
    (review check_ad63e44c3c02_15 e = present check_ad63e44c3c02_15.mode ↔ eligible check_ad63e44c3c02_15 e ∧
      e.confirms check_ad63e44c3c02_15.conduct = .yes ∧ e.refutes check_ad63e44c3c02_15.conduct = .no) ∧
    (review check_ad63e44c3c02_15 e = absent check_ad63e44c3c02_15.mode ↔ eligible check_ad63e44c3c02_15 e ∧
      e.confirms check_ad63e44c3c02_15.conduct = .no ∧ e.refutes check_ad63e44c3c02_15.conduct = .yes) ∧
    (review check_ad63e44c3c02_15 e = .conflict ↔ eligible check_ad63e44c3c02_15 e ∧
      e.confirms check_ad63e44c3c02_15.conduct = .yes ∧ e.refutes check_ad63e44c3c02_15.conduct = .yes) :=
  outcomes check_ad63e44c3c02_15 e
example : tests check_ad63e44c3c02_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第八条（节选）　单位和从事生产经营的个人应当缴纳垃圾处理费。
应为事项正反记录核对
-/
def check_224267fe70b0_8 : Rule :=
  ⟨"单位和从事生产经营的个人", .duty, "缴纳垃圾处理费"⟩
theorem rule_224267fe70b0_8 (e : Evidence) :
    (review check_224267fe70b0_8 e = present check_224267fe70b0_8.mode ↔ eligible check_224267fe70b0_8 e ∧
      e.confirms check_224267fe70b0_8.conduct = .yes ∧ e.refutes check_224267fe70b0_8.conduct = .no) ∧
    (review check_224267fe70b0_8 e = absent check_224267fe70b0_8.mode ↔ eligible check_224267fe70b0_8 e ∧
      e.confirms check_224267fe70b0_8.conduct = .no ∧ e.refutes check_224267fe70b0_8.conduct = .yes) ∧
    (review check_224267fe70b0_8 e = .conflict ↔ eligible check_224267fe70b0_8 e ∧
      e.confirms check_224267fe70b0_8.conduct = .yes ∧ e.refutes check_224267fe70b0_8.conduct = .yes) :=
  outcomes check_224267fe70b0_8 e
example : tests check_224267fe70b0_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第二十条（节选）　政府投资建设的各类绿化工程，城镇绿化行政主管部门应当跟踪监督工程质量。
应为事项正反记录核对
-/
def check_1f22c159645e_20 : Rule :=
  ⟨"政府投资建设的各类绿化工程，城镇绿化行政主管部门", .duty, "跟踪监督工程质量"⟩
theorem rule_1f22c159645e_20 (e : Evidence) :
    (review check_1f22c159645e_20 e = present check_1f22c159645e_20.mode ↔ eligible check_1f22c159645e_20 e ∧
      e.confirms check_1f22c159645e_20.conduct = .yes ∧ e.refutes check_1f22c159645e_20.conduct = .no) ∧
    (review check_1f22c159645e_20 e = absent check_1f22c159645e_20.mode ↔ eligible check_1f22c159645e_20 e ∧
      e.confirms check_1f22c159645e_20.conduct = .no ∧ e.refutes check_1f22c159645e_20.conduct = .yes) ∧
    (review check_1f22c159645e_20 e = .conflict ↔ eligible check_1f22c159645e_20 e ∧
      e.confirms check_1f22c159645e_20.conduct = .yes ∧ e.refutes check_1f22c159645e_20.conduct = .yes) :=
  outcomes check_1f22c159645e_20 e
example : tests check_1f22c159645e_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第四十一条（节选）　鼓励、支持公民、法人和其他组织参与淮海战役红色资源保护相关志愿服务活动，淮海战役红色资源相关管理单位应当为志愿服务活动提供便利。
应为事项正反记录核对
-/
def check_194f2de6a466_41 : Rule :=
  ⟨"鼓励、支持公民、法人和其他组织参与淮海战役红色资源保护相关志愿服务活动，淮海战役红色资源相关管理单位", .duty, "为志愿服务活动提供便利"⟩
theorem rule_194f2de6a466_41 (e : Evidence) :
    (review check_194f2de6a466_41 e = present check_194f2de6a466_41.mode ↔ eligible check_194f2de6a466_41 e ∧
      e.confirms check_194f2de6a466_41.conduct = .yes ∧ e.refutes check_194f2de6a466_41.conduct = .no) ∧
    (review check_194f2de6a466_41 e = absent check_194f2de6a466_41.mode ↔ eligible check_194f2de6a466_41 e ∧
      e.confirms check_194f2de6a466_41.conduct = .no ∧ e.refutes check_194f2de6a466_41.conduct = .yes) ∧
    (review check_194f2de6a466_41 e = .conflict ↔ eligible check_194f2de6a466_41 e ∧
      e.confirms check_194f2de6a466_41.conduct = .yes ∧ e.refutes check_194f2de6a466_41.conduct = .yes) :=
  outcomes check_194f2de6a466_41 e
example : tests check_194f2de6a466_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第二十一条（节选）　必要时，应当在保护区外围划定一定的区域作为准保护区。
应为事项正反记录核对
-/
def check_3287b0b949c7_21 : Rule :=
  ⟨"必要时，", .duty, "在保护区外围划定一定的区域作为准保护区"⟩
theorem rule_3287b0b949c7_21 (e : Evidence) :
    (review check_3287b0b949c7_21 e = present check_3287b0b949c7_21.mode ↔ eligible check_3287b0b949c7_21 e ∧
      e.confirms check_3287b0b949c7_21.conduct = .yes ∧ e.refutes check_3287b0b949c7_21.conduct = .no) ∧
    (review check_3287b0b949c7_21 e = absent check_3287b0b949c7_21.mode ↔ eligible check_3287b0b949c7_21 e ∧
      e.confirms check_3287b0b949c7_21.conduct = .no ∧ e.refutes check_3287b0b949c7_21.conduct = .yes) ∧
    (review check_3287b0b949c7_21 e = .conflict ↔ eligible check_3287b0b949c7_21 e ∧
      e.confirms check_3287b0b949c7_21.conduct = .yes ∧ e.refutes check_3287b0b949c7_21.conduct = .yes) :=
  outcomes check_3287b0b949c7_21 e
example : tests check_3287b0b949c7_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
