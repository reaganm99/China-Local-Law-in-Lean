import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_6debdb6cee23_6 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_6debdb6cee23_6 (e : Evidence) :
    (review check_6debdb6cee23_6 e = present check_6debdb6cee23_6.mode ↔ eligible check_6debdb6cee23_6 e ∧
      e.confirms check_6debdb6cee23_6.conduct = .yes ∧ e.refutes check_6debdb6cee23_6.conduct = .no) ∧
    (review check_6debdb6cee23_6 e = absent check_6debdb6cee23_6.mode ↔ eligible check_6debdb6cee23_6 e ∧
      e.confirms check_6debdb6cee23_6.conduct = .no ∧ e.refutes check_6debdb6cee23_6.conduct = .yes) ∧
    (review check_6debdb6cee23_6 e = .conflict ↔ eligible check_6debdb6cee23_6 e ∧
      e.confirms check_6debdb6cee23_6.conduct = .yes ∧ e.refutes check_6debdb6cee23_6.conduct = .yes) :=
  outcomes check_6debdb6cee23_6 e
example : tests check_6debdb6cee23_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
应为事项正反记录核对
-/
def check_6debdb6cee23_39 : Rule :=
  ⟨"常务委员会会议审议地方性法规案时，", .duty, "邀请有关的市人民代表大会代表列席会议"⟩
theorem rule_6debdb6cee23_39 (e : Evidence) :
    (review check_6debdb6cee23_39 e = present check_6debdb6cee23_39.mode ↔ eligible check_6debdb6cee23_39 e ∧
      e.confirms check_6debdb6cee23_39.conduct = .yes ∧ e.refutes check_6debdb6cee23_39.conduct = .no) ∧
    (review check_6debdb6cee23_39 e = absent check_6debdb6cee23_39.mode ↔ eligible check_6debdb6cee23_39 e ∧
      e.confirms check_6debdb6cee23_39.conduct = .no ∧ e.refutes check_6debdb6cee23_39.conduct = .yes) ∧
    (review check_6debdb6cee23_39 e = .conflict ↔ eligible check_6debdb6cee23_39 e ∧
      e.confirms check_6debdb6cee23_39.conduct = .yes ∧ e.refutes check_6debdb6cee23_39.conduct = .yes) :=
  outcomes check_6debdb6cee23_39 e
example : tests check_6debdb6cee23_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第十一条（节选）　南广河流域县级人民政府应当对超过取用水总量控制指标，或者未达到水功能区水质管理目标等水资源超载地区制定超载治理方案，依法采取削减不合理用水、停止审批新增取水许可、强化节水及优化产业结构、开展水生态修复和水环境治理等措施，实施系统治理。
应为事项正反记录核对
-/
def check_3e0cae0666fa_11 : Rule :=
  ⟨"南广河流域县级人民政府", .duty, "对超过取用水总量控制指标，或者未达到水功能区水质管理目标等水资源超载地区制定超载治理方案，依法采取削减不合理用水、停止审批新增取水许可、强化节水及优化产业结构、开展水生态修复和水环境治理等措施，实施系统治理"⟩
theorem rule_3e0cae0666fa_11 (e : Evidence) :
    (review check_3e0cae0666fa_11 e = present check_3e0cae0666fa_11.mode ↔ eligible check_3e0cae0666fa_11 e ∧
      e.confirms check_3e0cae0666fa_11.conduct = .yes ∧ e.refutes check_3e0cae0666fa_11.conduct = .no) ∧
    (review check_3e0cae0666fa_11 e = absent check_3e0cae0666fa_11.mode ↔ eligible check_3e0cae0666fa_11 e ∧
      e.confirms check_3e0cae0666fa_11.conduct = .no ∧ e.refutes check_3e0cae0666fa_11.conduct = .yes) ∧
    (review check_3e0cae0666fa_11 e = .conflict ↔ eligible check_3e0cae0666fa_11 e ∧
      e.confirms check_3e0cae0666fa_11.conduct = .yes ∧ e.refutes check_3e0cae0666fa_11.conduct = .yes) :=
  outcomes check_3e0cae0666fa_11 e
example : tests check_3e0cae0666fa_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第四十六条（节选）　市人民政府、南广河流域县级人民政府及其农业农村、林业等有关部门应当根据南广河流域生态资源、产业基础、特色优势，加快酿酒专用粮以及竹、茶、蚕桑、油樟等特色优势农业产业发展，培育新材料、新能源、新食品等新优势，推动产业延链补链、集群集聚发展。
应为事项正反记录核对
-/
def check_3e0cae0666fa_46 : Rule :=
  ⟨"市人民政府、南广河流域县级人民政府及其农业农村、林业等有关部门", .duty, "根据南广河流域生态资源、产业基础、特色优势，加快酿酒专用粮以及竹、茶、蚕桑、油樟等特色优势农业产业发展，培育新材料、新能源、新食品等新优势，推动产业延链补链、集群集聚发展"⟩
theorem rule_3e0cae0666fa_46 (e : Evidence) :
    (review check_3e0cae0666fa_46 e = present check_3e0cae0666fa_46.mode ↔ eligible check_3e0cae0666fa_46 e ∧
      e.confirms check_3e0cae0666fa_46.conduct = .yes ∧ e.refutes check_3e0cae0666fa_46.conduct = .no) ∧
    (review check_3e0cae0666fa_46 e = absent check_3e0cae0666fa_46.mode ↔ eligible check_3e0cae0666fa_46 e ∧
      e.confirms check_3e0cae0666fa_46.conduct = .no ∧ e.refutes check_3e0cae0666fa_46.conduct = .yes) ∧
    (review check_3e0cae0666fa_46 e = .conflict ↔ eligible check_3e0cae0666fa_46 e ∧
      e.confirms check_3e0cae0666fa_46.conduct = .yes ∧ e.refutes check_3e0cae0666fa_46.conduct = .yes) :=
  outcomes check_3e0cae0666fa_46 e
example : tests check_3e0cae0666fa_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第十五条（节选）　市、县级人民政府自然资源主管部门应当依据国土空间详细规划，将海绵城市建设主要指标纳入城市建设用地规划条件。
应为事项正反记录核对
-/
def check_bc812ecb41d5_15 : Rule :=
  ⟨"市、县级人民政府自然资源主管部门", .duty, "依据国土空间详细规划，将海绵城市建设主要指标纳入城市建设用地规划条件"⟩
theorem rule_bc812ecb41d5_15 (e : Evidence) :
    (review check_bc812ecb41d5_15 e = present check_bc812ecb41d5_15.mode ↔ eligible check_bc812ecb41d5_15 e ∧
      e.confirms check_bc812ecb41d5_15.conduct = .yes ∧ e.refutes check_bc812ecb41d5_15.conduct = .no) ∧
    (review check_bc812ecb41d5_15 e = absent check_bc812ecb41d5_15.mode ↔ eligible check_bc812ecb41d5_15 e ∧
      e.confirms check_bc812ecb41d5_15.conduct = .no ∧ e.refutes check_bc812ecb41d5_15.conduct = .yes) ∧
    (review check_bc812ecb41d5_15 e = .conflict ↔ eligible check_bc812ecb41d5_15 e ∧
      e.confirms check_bc812ecb41d5_15.conduct = .yes ∧ e.refutes check_bc812ecb41d5_15.conduct = .yes) :=
  outcomes check_bc812ecb41d5_15 e
example : tests check_bc812ecb41d5_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第三十八条（节选）　蜀南竹海风景名胜区管理机构和长宁县、江安县人民政府应当坚持绿水青山就是金山银山的理念，根据风景名胜区规划，在优先保护的前提下，统筹开展风景名胜资源管理利用，促进生态环境、文化旅游和特色产业融合发展。
应为事项正反记录核对
-/
def check_f07a1a038f03_38 : Rule :=
  ⟨"蜀南竹海风景名胜区管理机构和长宁县、江安县人民政府", .duty, "坚持绿水青山就是金山银山的理念，根据风景名胜区规划，在优先保护的前提下，统筹开展风景名胜资源管理利用，促进生态环境、文化旅游和特色产业融合发展"⟩
theorem rule_f07a1a038f03_38 (e : Evidence) :
    (review check_f07a1a038f03_38 e = present check_f07a1a038f03_38.mode ↔ eligible check_f07a1a038f03_38 e ∧
      e.confirms check_f07a1a038f03_38.conduct = .yes ∧ e.refutes check_f07a1a038f03_38.conduct = .no) ∧
    (review check_f07a1a038f03_38 e = absent check_f07a1a038f03_38.mode ↔ eligible check_f07a1a038f03_38 e ∧
      e.confirms check_f07a1a038f03_38.conduct = .no ∧ e.refutes check_f07a1a038f03_38.conduct = .yes) ∧
    (review check_f07a1a038f03_38 e = .conflict ↔ eligible check_f07a1a038f03_38 e ∧
      e.confirms check_f07a1a038f03_38.conduct = .yes ∧ e.refutes check_f07a1a038f03_38.conduct = .yes) :=
  outcomes check_f07a1a038f03_38 e
example : tests check_f07a1a038f03_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
