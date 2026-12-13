import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第五条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_2b25cd94db11_5 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_2b25cd94db11_5 (e : Evidence) :
    (review check_2b25cd94db11_5 e = present check_2b25cd94db11_5.mode ↔ eligible check_2b25cd94db11_5 e ∧
      e.confirms check_2b25cd94db11_5.conduct = .yes ∧ e.refutes check_2b25cd94db11_5.conduct = .no) ∧
    (review check_2b25cd94db11_5 e = absent check_2b25cd94db11_5.mode ↔ eligible check_2b25cd94db11_5 e ∧
      e.confirms check_2b25cd94db11_5.conduct = .no ∧ e.refutes check_2b25cd94db11_5.conduct = .yes) ∧
    (review check_2b25cd94db11_5 e = .conflict ↔ eligible check_2b25cd94db11_5 e ∧
      e.confirms check_2b25cd94db11_5.conduct = .yes ∧ e.refutes check_2b25cd94db11_5.conduct = .yes) :=
  outcomes check_2b25cd94db11_5 e
example : tests check_2b25cd94db11_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第七条（节选）　地方立法应当坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局。
应为事项正反记录核对
-/
def check_2b25cd94db11_7 : Rule :=
  ⟨"地方立法", .duty, "坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局"⟩
theorem rule_2b25cd94db11_7 (e : Evidence) :
    (review check_2b25cd94db11_7 e = present check_2b25cd94db11_7.mode ↔ eligible check_2b25cd94db11_7 e ∧
      e.confirms check_2b25cd94db11_7.conduct = .yes ∧ e.refutes check_2b25cd94db11_7.conduct = .no) ∧
    (review check_2b25cd94db11_7 e = absent check_2b25cd94db11_7.mode ↔ eligible check_2b25cd94db11_7 e ∧
      e.confirms check_2b25cd94db11_7.conduct = .no ∧ e.refutes check_2b25cd94db11_7.conduct = .yes) ∧
    (review check_2b25cd94db11_7 e = .conflict ↔ eligible check_2b25cd94db11_7 e ∧
      e.confirms check_2b25cd94db11_7.conduct = .yes ∧ e.refutes check_2b25cd94db11_7.conduct = .yes) :=
  outcomes check_2b25cd94db11_7 e
example : tests check_2b25cd94db11_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第三十四条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
应为事项正反记录核对
-/
def check_2b25cd94db11_34 : Rule :=
  ⟨"常务委员会会议审议地方性法规案时，", .duty, "邀请有关的市人民代表大会代表列席会议"⟩
theorem rule_2b25cd94db11_34 (e : Evidence) :
    (review check_2b25cd94db11_34 e = present check_2b25cd94db11_34.mode ↔ eligible check_2b25cd94db11_34 e ∧
      e.confirms check_2b25cd94db11_34.conduct = .yes ∧ e.refutes check_2b25cd94db11_34.conduct = .no) ∧
    (review check_2b25cd94db11_34 e = absent check_2b25cd94db11_34.mode ↔ eligible check_2b25cd94db11_34 e ∧
      e.confirms check_2b25cd94db11_34.conduct = .no ∧ e.refutes check_2b25cd94db11_34.conduct = .yes) ∧
    (review check_2b25cd94db11_34 e = .conflict ↔ eligible check_2b25cd94db11_34 e ∧
      e.confirms check_2b25cd94db11_34.conduct = .yes ∧ e.refutes check_2b25cd94db11_34.conduct = .yes) :=
  outcomes check_2b25cd94db11_34 e
example : tests check_2b25cd94db11_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第二十二条（节选）　自产食用农产品销售者应当服从管理，保证销售产品质量安全，遵守市场经营秩序。
应为事项正反记录核对
-/
def check_e89975e9bbcb_22 : Rule :=
  ⟨"自产食用农产品销售者", .duty, "服从管理，保证销售产品质量安全，遵守市场经营秩序"⟩
theorem rule_e89975e9bbcb_22 (e : Evidence) :
    (review check_e89975e9bbcb_22 e = present check_e89975e9bbcb_22.mode ↔ eligible check_e89975e9bbcb_22 e ∧
      e.confirms check_e89975e9bbcb_22.conduct = .yes ∧ e.refutes check_e89975e9bbcb_22.conduct = .no) ∧
    (review check_e89975e9bbcb_22 e = absent check_e89975e9bbcb_22.mode ↔ eligible check_e89975e9bbcb_22 e ∧
      e.confirms check_e89975e9bbcb_22.conduct = .no ∧ e.refutes check_e89975e9bbcb_22.conduct = .yes) ∧
    (review check_e89975e9bbcb_22 e = .conflict ↔ eligible check_e89975e9bbcb_22 e ∧
      e.confirms check_e89975e9bbcb_22.conduct = .yes ∧ e.refutes check_e89975e9bbcb_22.conduct = .yes) :=
  outcomes check_e89975e9bbcb_22 e
example : tests check_e89975e9bbcb_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第十八条（节选）　餐饮服务经营者应当将餐厨垃圾交给有资质的回收单位处置，市容环卫管理机构负责组织相关单位对餐厨垃圾进行回收和处置，市容环卫行政主管部门负责对餐厨垃圾处置情况进行监督管理。
应为事项正反记录核对
-/
def check_7a4e2b8569ae_18 : Rule :=
  ⟨"餐饮服务经营者", .duty, "将餐厨垃圾交给有资质的回收单位处置，市容环卫管理机构负责组织相关单位对餐厨垃圾进行回收和处置，市容环卫行政主管部门负责对餐厨垃圾处置情况进行监督管理"⟩
theorem rule_7a4e2b8569ae_18 (e : Evidence) :
    (review check_7a4e2b8569ae_18 e = present check_7a4e2b8569ae_18.mode ↔ eligible check_7a4e2b8569ae_18 e ∧
      e.confirms check_7a4e2b8569ae_18.conduct = .yes ∧ e.refutes check_7a4e2b8569ae_18.conduct = .no) ∧
    (review check_7a4e2b8569ae_18 e = absent check_7a4e2b8569ae_18.mode ↔ eligible check_7a4e2b8569ae_18 e ∧
      e.confirms check_7a4e2b8569ae_18.conduct = .no ∧ e.refutes check_7a4e2b8569ae_18.conduct = .yes) ∧
    (review check_7a4e2b8569ae_18 e = .conflict ↔ eligible check_7a4e2b8569ae_18 e ∧
      e.confirms check_7a4e2b8569ae_18.conduct = .yes ∧ e.refutes check_7a4e2b8569ae_18.conduct = .yes) :=
  outcomes check_7a4e2b8569ae_18 e
example : tests check_7a4e2b8569ae_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第十二条（节选）　旧城区海绵城市建设应当统一规划、分步实施，避免无序开挖。
应为事项正反记录核对
-/
def check_e854c666f069_12 : Rule :=
  ⟨"旧城区海绵城市建设", .duty, "统一规划、分步实施，避免无序开挖"⟩
theorem rule_e854c666f069_12 (e : Evidence) :
    (review check_e854c666f069_12 e = present check_e854c666f069_12.mode ↔ eligible check_e854c666f069_12 e ∧
      e.confirms check_e854c666f069_12.conduct = .yes ∧ e.refutes check_e854c666f069_12.conduct = .no) ∧
    (review check_e854c666f069_12 e = absent check_e854c666f069_12.mode ↔ eligible check_e854c666f069_12 e ∧
      e.confirms check_e854c666f069_12.conduct = .no ∧ e.refutes check_e854c666f069_12.conduct = .yes) ∧
    (review check_e854c666f069_12 e = .conflict ↔ eligible check_e854c666f069_12 e ∧
      e.confirms check_e854c666f069_12.conduct = .yes ∧ e.refutes check_e854c666f069_12.conduct = .yes) :=
  outcomes check_e854c666f069_12 e
example : tests check_e854c666f069_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第二十二条（节选）　海绵城市设施应当确定运营维护单位。
应为事项正反记录核对
-/
def check_e854c666f069_22 : Rule :=
  ⟨"海绵城市设施", .duty, "确定运营维护单位"⟩
theorem rule_e854c666f069_22 (e : Evidence) :
    (review check_e854c666f069_22 e = present check_e854c666f069_22.mode ↔ eligible check_e854c666f069_22 e ∧
      e.confirms check_e854c666f069_22.conduct = .yes ∧ e.refutes check_e854c666f069_22.conduct = .no) ∧
    (review check_e854c666f069_22 e = absent check_e854c666f069_22.mode ↔ eligible check_e854c666f069_22 e ∧
      e.confirms check_e854c666f069_22.conduct = .no ∧ e.refutes check_e854c666f069_22.conduct = .yes) ∧
    (review check_e854c666f069_22 e = .conflict ↔ eligible check_e854c666f069_22 e ∧
      e.confirms check_e854c666f069_22.conduct = .yes ∧ e.refutes check_e854c666f069_22.conduct = .yes) :=
  outcomes check_e854c666f069_22 e
example : tests check_e854c666f069_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
