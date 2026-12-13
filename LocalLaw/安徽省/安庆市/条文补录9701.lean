import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第三条（节选）　传统村落保护应当坚持政府引导、村民主体、社会参与、保护优先、合理利用、活态传承的原则，整体保护，兼顾发展。
应为事项正反记录核对
-/
def check_1e79e6de61e2_3 : Rule :=
  ⟨"传统村落保护", .duty, "坚持政府引导、村民主体、社会参与、保护优先、合理利用、活态传承的原则，整体保护，兼顾发展"⟩
theorem rule_1e79e6de61e2_3 (e : Evidence) :
    (review check_1e79e6de61e2_3 e = present check_1e79e6de61e2_3.mode ↔ eligible check_1e79e6de61e2_3 e ∧
      e.confirms check_1e79e6de61e2_3.conduct = .yes ∧ e.refutes check_1e79e6de61e2_3.conduct = .no) ∧
    (review check_1e79e6de61e2_3 e = absent check_1e79e6de61e2_3.mode ↔ eligible check_1e79e6de61e2_3 e ∧
      e.confirms check_1e79e6de61e2_3.conduct = .no ∧ e.refutes check_1e79e6de61e2_3.conduct = .yes) ∧
    (review check_1e79e6de61e2_3 e = .conflict ↔ eligible check_1e79e6de61e2_3 e ∧
      e.confirms check_1e79e6de61e2_3.conduct = .yes ∧ e.refutes check_1e79e6de61e2_3.conduct = .yes) :=
  outcomes check_1e79e6de61e2_3 e
example : tests check_1e79e6de61e2_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第三十二条（节选）　制止无效的，应当及时报乡镇人民政府、街道办事处或者有关部门依法处理。
应为事项正反记录核对
-/
def check_469875f9e9c1_32 : Rule :=
  ⟨"制止无效的，", .duty, "及时报乡镇人民政府、街道办事处或者有关部门依法处理"⟩
theorem rule_469875f9e9c1_32 (e : Evidence) :
    (review check_469875f9e9c1_32 e = present check_469875f9e9c1_32.mode ↔ eligible check_469875f9e9c1_32 e ∧
      e.confirms check_469875f9e9c1_32.conduct = .yes ∧ e.refutes check_469875f9e9c1_32.conduct = .no) ∧
    (review check_469875f9e9c1_32 e = absent check_469875f9e9c1_32.mode ↔ eligible check_469875f9e9c1_32 e ∧
      e.confirms check_469875f9e9c1_32.conduct = .no ∧ e.refutes check_469875f9e9c1_32.conduct = .yes) ∧
    (review check_469875f9e9c1_32 e = .conflict ↔ eligible check_469875f9e9c1_32 e ∧
      e.confirms check_469875f9e9c1_32.conduct = .yes ∧ e.refutes check_469875f9e9c1_32.conduct = .yes) :=
  outcomes check_469875f9e9c1_32 e
example : tests check_469875f9e9c1_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第二十条（节选）　犬只收留场所应当建立犬只领养制度，允许单位和个人按照规定领养犬只。
应为事项正反记录核对
-/
def check_0c9fa7fb8606_20 : Rule :=
  ⟨"犬只收留场所", .duty, "建立犬只领养制度，允许单位和个人按照规定领养犬只"⟩
theorem rule_0c9fa7fb8606_20 (e : Evidence) :
    (review check_0c9fa7fb8606_20 e = present check_0c9fa7fb8606_20.mode ↔ eligible check_0c9fa7fb8606_20 e ∧
      e.confirms check_0c9fa7fb8606_20.conduct = .yes ∧ e.refutes check_0c9fa7fb8606_20.conduct = .no) ∧
    (review check_0c9fa7fb8606_20 e = absent check_0c9fa7fb8606_20.mode ↔ eligible check_0c9fa7fb8606_20 e ∧
      e.confirms check_0c9fa7fb8606_20.conduct = .no ∧ e.refutes check_0c9fa7fb8606_20.conduct = .yes) ∧
    (review check_0c9fa7fb8606_20 e = .conflict ↔ eligible check_0c9fa7fb8606_20 e ∧
      e.confirms check_0c9fa7fb8606_20.conduct = .yes ∧ e.refutes check_0c9fa7fb8606_20.conduct = .yes) :=
  outcomes check_0c9fa7fb8606_20 e
example : tests check_0c9fa7fb8606_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第十六条（节选）　管理机构应当对风景名胜区内的奇峰、异石、古树、名木、溪流、泉水、深潭、瀑布和寺庙、摩崖石刻、古建筑、古遗址等，建立档案，设置标牌，严格保护。
应为事项正反记录核对
-/
def check_1477b432ceba_16 : Rule :=
  ⟨"管理机构", .duty, "对风景名胜区内的奇峰、异石、古树、名木、溪流、泉水、深潭、瀑布和寺庙、摩崖石刻、古建筑、古遗址等，建立档案，设置标牌，严格保护"⟩
theorem rule_1477b432ceba_16 (e : Evidence) :
    (review check_1477b432ceba_16 e = present check_1477b432ceba_16.mode ↔ eligible check_1477b432ceba_16 e ∧
      e.confirms check_1477b432ceba_16.conduct = .yes ∧ e.refutes check_1477b432ceba_16.conduct = .no) ∧
    (review check_1477b432ceba_16 e = absent check_1477b432ceba_16.mode ↔ eligible check_1477b432ceba_16 e ∧
      e.confirms check_1477b432ceba_16.conduct = .no ∧ e.refutes check_1477b432ceba_16.conduct = .yes) ∧
    (review check_1477b432ceba_16 e = .conflict ↔ eligible check_1477b432ceba_16 e ∧
      e.confirms check_1477b432ceba_16.conduct = .yes ∧ e.refutes check_1477b432ceba_16.conduct = .yes) :=
  outcomes check_1477b432ceba_16 e
example : tests check_1477b432ceba_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文节选
第十六条（节选）　经批准在风景区内从事经营活动的经营者，应当在指定地点、区域和规定的营业范围内依法经营。
应为事项正反记录核对
-/
def check_fd76dc0af5b4_16 : Rule :=
  ⟨"经批准在风景区内从事经营活动的经营者，", .duty, "在指定地点、区域和规定的营业范围内依法经营"⟩
theorem rule_fd76dc0af5b4_16 (e : Evidence) :
    (review check_fd76dc0af5b4_16 e = present check_fd76dc0af5b4_16.mode ↔ eligible check_fd76dc0af5b4_16 e ∧
      e.confirms check_fd76dc0af5b4_16.conduct = .yes ∧ e.refutes check_fd76dc0af5b4_16.conduct = .no) ∧
    (review check_fd76dc0af5b4_16 e = absent check_fd76dc0af5b4_16.mode ↔ eligible check_fd76dc0af5b4_16 e ∧
      e.confirms check_fd76dc0af5b4_16.conduct = .no ∧ e.refutes check_fd76dc0af5b4_16.conduct = .yes) ∧
    (review check_fd76dc0af5b4_16 e = .conflict ↔ eligible check_fd76dc0af5b4_16 e ∧
      e.confirms check_fd76dc0af5b4_16.conduct = .yes ∧ e.refutes check_fd76dc0af5b4_16.conduct = .yes) :=
  outcomes check_fd76dc0af5b4_16 e
example : tests check_fd76dc0af5b4_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
