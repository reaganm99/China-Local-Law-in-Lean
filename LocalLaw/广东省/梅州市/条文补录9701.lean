import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第四十五条（节选）　市人民政府应当组织有关部门建立健全优化要素配置促进创新创业的尽职免责工作机制。
应为事项正反记录核对
-/
def check_ca920355f6b8_45 : Rule :=
  ⟨"市人民政府", .duty, "组织有关部门建立健全优化要素配置促进创新创业的尽职免责工作机制"⟩
theorem rule_ca920355f6b8_45 (e : Evidence) :
    (review check_ca920355f6b8_45 e = present check_ca920355f6b8_45.mode ↔ eligible check_ca920355f6b8_45 e ∧
      e.confirms check_ca920355f6b8_45.conduct = .yes ∧ e.refutes check_ca920355f6b8_45.conduct = .no) ∧
    (review check_ca920355f6b8_45 e = absent check_ca920355f6b8_45.mode ↔ eligible check_ca920355f6b8_45 e ∧
      e.confirms check_ca920355f6b8_45.conduct = .no ∧ e.refutes check_ca920355f6b8_45.conduct = .yes) ∧
    (review check_ca920355f6b8_45 e = .conflict ↔ eligible check_ca920355f6b8_45 e ∧
      e.confirms check_ca920355f6b8_45.conduct = .yes ∧ e.refutes check_ca920355f6b8_45.conduct = .yes) :=
  outcomes check_ca920355f6b8_45 e
example : tests check_ca920355f6b8_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_91a94061c1d1_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_91a94061c1d1_7 (e : Evidence) :
    (review check_91a94061c1d1_7 e = present check_91a94061c1d1_7.mode ↔ eligible check_91a94061c1d1_7 e ∧
      e.confirms check_91a94061c1d1_7.conduct = .yes ∧ e.refutes check_91a94061c1d1_7.conduct = .no) ∧
    (review check_91a94061c1d1_7 e = absent check_91a94061c1d1_7.mode ↔ eligible check_91a94061c1d1_7 e ∧
      e.confirms check_91a94061c1d1_7.conduct = .no ∧ e.refutes check_91a94061c1d1_7.conduct = .yes) ∧
    (review check_91a94061c1d1_7 e = .conflict ↔ eligible check_91a94061c1d1_7 e ∧
      e.confirms check_91a94061c1d1_7.conduct = .yes ∧ e.refutes check_91a94061c1d1_7.conduct = .yes) :=
  outcomes check_91a94061c1d1_7 e
example : tests check_91a94061c1d1_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第六十三条（节选）　报请批准报告应当附报请批准的法规文本及说明。
应为事项正反记录核对
-/
def check_91a94061c1d1_63 : Rule :=
  ⟨"报请批准报告", .duty, "附报请批准的法规文本及说明"⟩
theorem rule_91a94061c1d1_63 (e : Evidence) :
    (review check_91a94061c1d1_63 e = present check_91a94061c1d1_63.mode ↔ eligible check_91a94061c1d1_63 e ∧
      e.confirms check_91a94061c1d1_63.conduct = .yes ∧ e.refutes check_91a94061c1d1_63.conduct = .no) ∧
    (review check_91a94061c1d1_63 e = absent check_91a94061c1d1_63.mode ↔ eligible check_91a94061c1d1_63 e ∧
      e.confirms check_91a94061c1d1_63.conduct = .no ∧ e.refutes check_91a94061c1d1_63.conduct = .yes) ∧
    (review check_91a94061c1d1_63 e = .conflict ↔ eligible check_91a94061c1d1_63 e ∧
      e.confirms check_91a94061c1d1_63.conduct = .yes ∧ e.refutes check_91a94061c1d1_63.conduct = .yes) :=
  outcomes check_91a94061c1d1_63 e
example : tests check_91a94061c1d1_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第十三条（节选）　依本条第二款规定实施河道采砂的，应当严格遵守相关法律法规规定。
应为事项正反记录核对
-/
def check_bb723ed03acb_13 : Rule :=
  ⟨"依本条第二款规定实施河道采砂的，", .duty, "严格遵守相关法律法规规定"⟩
theorem rule_bb723ed03acb_13 (e : Evidence) :
    (review check_bb723ed03acb_13 e = present check_bb723ed03acb_13.mode ↔ eligible check_bb723ed03acb_13 e ∧
      e.confirms check_bb723ed03acb_13.conduct = .yes ∧ e.refutes check_bb723ed03acb_13.conduct = .no) ∧
    (review check_bb723ed03acb_13 e = absent check_bb723ed03acb_13.mode ↔ eligible check_bb723ed03acb_13 e ∧
      e.confirms check_bb723ed03acb_13.conduct = .no ∧ e.refutes check_bb723ed03acb_13.conduct = .yes) ∧
    (review check_bb723ed03acb_13 e = .conflict ↔ eligible check_bb723ed03acb_13 e ∧
      e.confirms check_bb723ed03acb_13.conduct = .yes ∧ e.refutes check_bb723ed03acb_13.conduct = .yes) :=
  outcomes check_bb723ed03acb_13 e
example : tests check_bb723ed03acb_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第三条（节选）　海绵城市建设管理应当结合本市的地理特征和人文历史，遵循生态为本、自然循环，规划引领、统筹推进，政府主导、社会参与的原则。
应为事项正反记录核对
-/
def check_28e0f18d3994_3 : Rule :=
  ⟨"海绵城市建设管理", .duty, "结合本市的地理特征和人文历史，遵循生态为本、自然循环，规划引领、统筹推进，政府主导、社会参与的原则"⟩
theorem rule_28e0f18d3994_3 (e : Evidence) :
    (review check_28e0f18d3994_3 e = present check_28e0f18d3994_3.mode ↔ eligible check_28e0f18d3994_3 e ∧
      e.confirms check_28e0f18d3994_3.conduct = .yes ∧ e.refutes check_28e0f18d3994_3.conduct = .no) ∧
    (review check_28e0f18d3994_3 e = absent check_28e0f18d3994_3.mode ↔ eligible check_28e0f18d3994_3 e ∧
      e.confirms check_28e0f18d3994_3.conduct = .no ∧ e.refutes check_28e0f18d3994_3.conduct = .yes) ∧
    (review check_28e0f18d3994_3 e = .conflict ↔ eligible check_28e0f18d3994_3 e ∧
      e.confirms check_28e0f18d3994_3.conduct = .yes ∧ e.refutes check_28e0f18d3994_3.conduct = .yes) :=
  outcomes check_28e0f18d3994_3 e
example : tests check_28e0f18d3994_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第八条（节选）　海绵城市规划与建设应当顺应自然地势地貌和天然沟渠，维持原有山水林田湖草沙等自然生态系统，推进生态修复，保护自然生态空间格局，提高水资源的积蓄、净化和涵养能力。
应为事项正反记录核对
-/
def check_28e0f18d3994_8 : Rule :=
  ⟨"海绵城市规划与建设", .duty, "顺应自然地势地貌和天然沟渠，维持原有山水林田湖草沙等自然生态系统，推进生态修复，保护自然生态空间格局，提高水资源的积蓄、净化和涵养能力"⟩
theorem rule_28e0f18d3994_8 (e : Evidence) :
    (review check_28e0f18d3994_8 e = present check_28e0f18d3994_8.mode ↔ eligible check_28e0f18d3994_8 e ∧
      e.confirms check_28e0f18d3994_8.conduct = .yes ∧ e.refutes check_28e0f18d3994_8.conduct = .no) ∧
    (review check_28e0f18d3994_8 e = absent check_28e0f18d3994_8.mode ↔ eligible check_28e0f18d3994_8 e ∧
      e.confirms check_28e0f18d3994_8.conduct = .no ∧ e.refutes check_28e0f18d3994_8.conduct = .yes) ∧
    (review check_28e0f18d3994_8 e = .conflict ↔ eligible check_28e0f18d3994_8 e ∧
      e.confirms check_28e0f18d3994_8.conduct = .yes ∧ e.refutes check_28e0f18d3994_8.conduct = .yes) :=
  outcomes check_28e0f18d3994_8 e
example : tests check_28e0f18d3994_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
