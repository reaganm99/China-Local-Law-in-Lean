import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第三条（节选）　乡村振兴示范带工作应当坚持中国共产党的领导，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，遵循规划先行、统筹推进、建管并重、全域美丽、共建共治共享原则，推进人居环境整治、全域风貌提升、绿美生态建设、产业融合发展。
应为事项正反记录核对
-/
def check_39234059e347_3 : Rule :=
  ⟨"乡村振兴示范带工作", .duty, "坚持中国共产党的领导，按照产业兴旺、生态宜居、乡风文明、治理有效、生活富裕的总要求，遵循规划先行、统筹推进、建管并重、全域美丽、共建共治共享原则，推进人居环境整治、全域风貌提升、绿美生态建设、产业融合发展"⟩
theorem rule_39234059e347_3 (e : Evidence) :
    (review check_39234059e347_3 e = present check_39234059e347_3.mode ↔ eligible check_39234059e347_3 e ∧
      e.confirms check_39234059e347_3.conduct = .yes ∧ e.refutes check_39234059e347_3.conduct = .no) ∧
    (review check_39234059e347_3 e = absent check_39234059e347_3.mode ↔ eligible check_39234059e347_3 e ∧
      e.confirms check_39234059e347_3.conduct = .no ∧ e.refutes check_39234059e347_3.conduct = .yes) ∧
    (review check_39234059e347_3 e = .conflict ↔ eligible check_39234059e347_3 e ∧
      e.confirms check_39234059e347_3.conduct = .yes ∧ e.refutes check_39234059e347_3.conduct = .yes) :=
  outcomes check_39234059e347_3 e
example : tests check_39234059e347_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第六条（节选）　市、县级人民政府及其有关部门应当实行涉企政策集成服务模式，编制并公布涉企政策清单，建立政策发布、解读、宣传同步机制，主动向企业精准推送惠企政策，提供咨询、在线申请、应享未享提醒等便利化服务。
应为事项正反记录核对
-/
def check_485ca466dd1f_6 : Rule :=
  ⟨"市、县级人民政府及其有关部门", .duty, "实行涉企政策集成服务模式，编制并公布涉企政策清单，建立政策发布、解读、宣传同步机制，主动向企业精准推送惠企政策，提供咨询、在线申请、应享未享提醒等便利化服务"⟩
theorem rule_485ca466dd1f_6 (e : Evidence) :
    (review check_485ca466dd1f_6 e = present check_485ca466dd1f_6.mode ↔ eligible check_485ca466dd1f_6 e ∧
      e.confirms check_485ca466dd1f_6.conduct = .yes ∧ e.refutes check_485ca466dd1f_6.conduct = .no) ∧
    (review check_485ca466dd1f_6 e = absent check_485ca466dd1f_6.mode ↔ eligible check_485ca466dd1f_6 e ∧
      e.confirms check_485ca466dd1f_6.conduct = .no ∧ e.refutes check_485ca466dd1f_6.conduct = .yes) ∧
    (review check_485ca466dd1f_6 e = .conflict ↔ eligible check_485ca466dd1f_6 e ∧
      e.confirms check_485ca466dd1f_6.conduct = .yes ∧ e.refutes check_485ca466dd1f_6.conduct = .yes) :=
  outcomes check_485ca466dd1f_6 e
example : tests check_485ca466dd1f_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第六条（节选）　地方立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利和义务、地方国家机关的权力和责任。
应为事项正反记录核对
-/
def check_689b32c685c6_6 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利和义务、地方国家机关的权力和责任"⟩
theorem rule_689b32c685c6_6 (e : Evidence) :
    (review check_689b32c685c6_6 e = present check_689b32c685c6_6.mode ↔ eligible check_689b32c685c6_6 e ∧
      e.confirms check_689b32c685c6_6.conduct = .yes ∧ e.refutes check_689b32c685c6_6.conduct = .no) ∧
    (review check_689b32c685c6_6 e = absent check_689b32c685c6_6.mode ↔ eligible check_689b32c685c6_6 e ∧
      e.confirms check_689b32c685c6_6.conduct = .no ∧ e.refutes check_689b32c685c6_6.conduct = .yes) ∧
    (review check_689b32c685c6_6 e = .conflict ↔ eligible check_689b32c685c6_6 e ∧
      e.confirms check_689b32c685c6_6.conduct = .yes ∧ e.refutes check_689b32c685c6_6.conduct = .yes) :=
  outcomes check_689b32c685c6_6 e
example : tests check_689b32c685c6_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第七条（节选）　地方立法应当丰富立法形式，增强立法的针对性、适用性、可操作性。
应为事项正反记录核对
-/
def check_689b32c685c6_7 : Rule :=
  ⟨"地方立法", .duty, "丰富立法形式，增强立法的针对性、适用性、可操作性"⟩
theorem rule_689b32c685c6_7 (e : Evidence) :
    (review check_689b32c685c6_7 e = present check_689b32c685c6_7.mode ↔ eligible check_689b32c685c6_7 e ∧
      e.confirms check_689b32c685c6_7.conduct = .yes ∧ e.refutes check_689b32c685c6_7.conduct = .no) ∧
    (review check_689b32c685c6_7 e = absent check_689b32c685c6_7.mode ↔ eligible check_689b32c685c6_7 e ∧
      e.confirms check_689b32c685c6_7.conduct = .no ∧ e.refutes check_689b32c685c6_7.conduct = .yes) ∧
    (review check_689b32c685c6_7 e = .conflict ↔ eligible check_689b32c685c6_7 e ∧
      e.confirms check_689b32c685c6_7.conduct = .yes ∧ e.refutes check_689b32c685c6_7.conduct = .yes) :=
  outcomes check_689b32c685c6_7 e
example : tests check_689b32c685c6_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_689b32c685c6_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_689b32c685c6_8 (e : Evidence) :
    (review check_689b32c685c6_8 e = present check_689b32c685c6_8.mode ↔ eligible check_689b32c685c6_8 e ∧
      e.confirms check_689b32c685c6_8.conduct = .yes ∧ e.refutes check_689b32c685c6_8.conduct = .no) ∧
    (review check_689b32c685c6_8 e = absent check_689b32c685c6_8.mode ↔ eligible check_689b32c685c6_8 e ∧
      e.confirms check_689b32c685c6_8.conduct = .no ∧ e.refutes check_689b32c685c6_8.conduct = .yes) ∧
    (review check_689b32c685c6_8 e = .conflict ↔ eligible check_689b32c685c6_8 e ∧
      e.confirms check_689b32c685c6_8.conduct = .yes ∧ e.refutes check_689b32c685c6_8.conduct = .yes) :=
  outcomes check_689b32c685c6_8 e
example : tests check_689b32c685c6_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汕尾市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237
原文节选
第十四条（节选）　一级、二级山体保护范围内的建设活动应当符合山体保护规划的要求。
应为事项正反记录核对
-/
def check_d1635d5953e7_14 : Rule :=
  ⟨"一级、二级山体保护范围内的建设活动", .duty, "符合山体保护规划的要求"⟩
theorem rule_d1635d5953e7_14 (e : Evidence) :
    (review check_d1635d5953e7_14 e = present check_d1635d5953e7_14.mode ↔ eligible check_d1635d5953e7_14 e ∧
      e.confirms check_d1635d5953e7_14.conduct = .yes ∧ e.refutes check_d1635d5953e7_14.conduct = .no) ∧
    (review check_d1635d5953e7_14 e = absent check_d1635d5953e7_14.mode ↔ eligible check_d1635d5953e7_14 e ∧
      e.confirms check_d1635d5953e7_14.conduct = .no ∧ e.refutes check_d1635d5953e7_14.conduct = .yes) ∧
    (review check_d1635d5953e7_14 e = .conflict ↔ eligible check_d1635d5953e7_14 e ∧
      e.confirms check_d1635d5953e7_14.conduct = .yes ∧ e.refutes check_d1635d5953e7_14.conduct = .yes) :=
  outcomes check_d1635d5953e7_14 e
example : tests check_d1635d5953e7_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
