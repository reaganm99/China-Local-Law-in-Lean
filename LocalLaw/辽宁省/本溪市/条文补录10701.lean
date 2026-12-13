import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第十三条（节选）　符合本条例第十一条、第十二条规定的建设行为，应当避免破坏山体，保护山体自然风貌。
主语或事项与履行记录
-/
def check_3672ba66ac04_13 : Rule :=
  ⟨"符合本条例第十一条、第十二条规定的建设行为，", .subject, "应当避免破坏山体，保护山体自然风貌"⟩
theorem rule_3672ba66ac04_13 (e : Evidence) :
    review check_3672ba66ac04_13 e = .supports ↔ e.scope check_3672ba66ac04_13.lead = .yes ∧
      e.subject check_3672ba66ac04_13.lead = .yes ∧ frameMatches check_3672ba66ac04_13 e = .yes ∧ e.excepted = .no ∧
      found check_3672ba66ac04_13 e true = true ∧ found check_3672ba66ac04_13 e false = false :=
  support_iff check_3672ba66ac04_13 e
example : tests check_3672ba66ac04_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第十五条（节选）　新建住宅用水应当一户一表，水表须出户安装。
主语或事项与履行记录
-/
def check_2e50890532d3_15 : Rule :=
  ⟨"新建住宅用水", .subject, "应当一户一表，水表须出户安装"⟩
theorem rule_2e50890532d3_15 (e : Evidence) :
    review check_2e50890532d3_15 e = .supports ↔ e.scope check_2e50890532d3_15.lead = .yes ∧
      e.subject check_2e50890532d3_15.lead = .yes ∧ frameMatches check_2e50890532d3_15 e = .yes ∧ e.excepted = .no ∧
      found check_2e50890532d3_15 e true = true ∧ found check_2e50890532d3_15 e false = false :=
  support_iff check_2e50890532d3_15 e
example : tests check_2e50890532d3_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第三十五条（节选）　市民使用公共厕所，应当自觉保持清洁，爱护设施。
主语或事项与履行记录
-/
def check_706c2240a204_35 : Rule :=
  ⟨"市民使用公共厕所，", .subject, "应当自觉保持清洁，爱护设施"⟩
theorem rule_706c2240a204_35 (e : Evidence) :
    review check_706c2240a204_35 e = .supports ↔ e.scope check_706c2240a204_35.lead = .yes ∧
      e.subject check_706c2240a204_35.lead = .yes ∧ frameMatches check_706c2240a204_35 e = .yes ∧ e.excepted = .no ∧
      found check_706c2240a204_35 e true = true ∧ found check_706c2240a204_35 e false = false :=
  support_iff check_706c2240a204_35 e
example : tests check_706c2240a204_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第二十二条（节选）　险情排除后应当恢复绿地原状。
主语或事项与履行记录
-/
def check_ccc165c7283c_22 : Rule :=
  ⟨"险情排除后", .subject, "应当恢复绿地原状"⟩
theorem rule_ccc165c7283c_22 (e : Evidence) :
    review check_ccc165c7283c_22 e = .supports ↔ e.scope check_ccc165c7283c_22.lead = .yes ∧
      e.subject check_ccc165c7283c_22.lead = .yes ∧ frameMatches check_ccc165c7283c_22 e = .yes ∧ e.excepted = .no ∧
      found check_ccc165c7283c_22 e true = true ∧ found check_ccc165c7283c_22 e false = false :=
  support_iff check_ccc165c7283c_22 e
example : tests check_ccc165c7283c_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第九条（节选）　市、自治县、区人民政府制定国民经济和社会发展规划，应当把扩大就业作为经济和社会发展的重要目标，统筹协调产业政策与就业政策。
主语或事项与履行记录
-/
def check_95bc22e31300_9 : Rule :=
  ⟨"市、自治县、区人民政府制定国民经济和社会发展规划，", .subject, "应当把扩大就业作为经济和社会发展的重要目标，统筹协调产业政策与就业政策"⟩
theorem rule_95bc22e31300_9 (e : Evidence) :
    review check_95bc22e31300_9 e = .supports ↔ e.scope check_95bc22e31300_9.lead = .yes ∧
      e.subject check_95bc22e31300_9.lead = .yes ∧ frameMatches check_95bc22e31300_9 e = .yes ∧ e.excepted = .no ∧
      found check_95bc22e31300_9 e true = true ∧ found check_95bc22e31300_9 e false = false :=
  support_iff check_95bc22e31300_9 e
example : tests check_95bc22e31300_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第三十四条（节选）　公共办事机构，社会服务场所应当配套建设无障碍设施。
主语或事项与履行记录
-/
def check_c08150552c65_34 : Rule :=
  ⟨"公共办事机构，社会服务场所", .subject, "应当配套建设无障碍设施"⟩
theorem rule_c08150552c65_34 (e : Evidence) :
    review check_c08150552c65_34 e = .supports ↔ e.scope check_c08150552c65_34.lead = .yes ∧
      e.subject check_c08150552c65_34.lead = .yes ∧ frameMatches check_c08150552c65_34 e = .yes ∧ e.excepted = .no ∧
      found check_c08150552c65_34 e true = true ∧ found check_c08150552c65_34 e false = false :=
  support_iff check_c08150552c65_34 e
example : tests check_c08150552c65_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四条（节选）　生态立市是本市经济社会发展的基本战略，应当稳步推进、长期坚持。
主语或事项与履行记录
-/
def check_bc8565d3c73d_4 : Rule :=
  ⟨"生态立市是本市经济社会发展的基本战略，", .subject, "应当稳步推进、长期坚持"⟩
theorem rule_bc8565d3c73d_4 (e : Evidence) :
    review check_bc8565d3c73d_4 e = .supports ↔ e.scope check_bc8565d3c73d_4.lead = .yes ∧
      e.subject check_bc8565d3c73d_4.lead = .yes ∧ frameMatches check_bc8565d3c73d_4 e = .yes ∧ e.excepted = .no ∧
      found check_bc8565d3c73d_4 e true = true ∧ found check_bc8565d3c73d_4 e false = false :=
  support_iff check_bc8565d3c73d_4 e
example : tests check_bc8565d3c73d_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第十三条（节选）　各级人民政府和企事业单位应坚持科学决策的原则，重大科学技术、经济、社会决策必须经过有关专家论证，严格决策程序，提高决策水平。
主语或事项与履行记录
-/
def check_01507dc4aa16_13 : Rule :=
  ⟨"各级人民政府和企事业单位应坚持科学决策的原则，重大科学技术、经济、社会决策", .subject, "必须经过有关专家论证，严格决策程序，提高决策水平"⟩
theorem rule_01507dc4aa16_13 (e : Evidence) :
    review check_01507dc4aa16_13 e = .supports ↔ e.scope check_01507dc4aa16_13.lead = .yes ∧
      e.subject check_01507dc4aa16_13.lead = .yes ∧ frameMatches check_01507dc4aa16_13 e = .yes ∧ e.excepted = .no ∧
      found check_01507dc4aa16_13 e true = true ∧ found check_01507dc4aa16_13 e false = false :=
  support_iff check_01507dc4aa16_13 e
example : tests check_01507dc4aa16_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第二十二条（节选）　本溪湖工业遗产群利用与发展，应当以文物保护为中心，按照保护规划和旅游发展规划，合理、科学的展示利用。
主语或事项与履行记录
-/
def check_316188302870_22 : Rule :=
  ⟨"本溪湖工业遗产群利用与发展，", .subject, "应当以文物保护为中心，按照保护规划和旅游发展规划，合理、科学的展示利用"⟩
theorem rule_316188302870_22 (e : Evidence) :
    review check_316188302870_22 e = .supports ↔ e.scope check_316188302870_22.lead = .yes ∧
      e.subject check_316188302870_22.lead = .yes ∧ frameMatches check_316188302870_22 e = .yes ∧ e.excepted = .no ∧
      found check_316188302870_22 e true = true ∧ found check_316188302870_22 e false = false :=
  support_iff check_316188302870_22 e
example : tests check_316188302870_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第十二条（节选）　环城森林公园的森林营造和培育应当以公益林为主，形成树种、林种的多样性，体现森林公园特色。
主语或事项与履行记录
-/
def check_98ce71ba8d75_12 : Rule :=
  ⟨"环城森林公园的森林营造和培育", .subject, "应当以公益林为主，形成树种、林种的多样性，体现森林公园特色"⟩
theorem rule_98ce71ba8d75_12 (e : Evidence) :
    review check_98ce71ba8d75_12 e = .supports ↔ e.scope check_98ce71ba8d75_12.lead = .yes ∧
      e.subject check_98ce71ba8d75_12.lead = .yes ∧ frameMatches check_98ce71ba8d75_12 e = .yes ∧ e.excepted = .no ∧
      found check_98ce71ba8d75_12 e true = true ∧ found check_98ce71ba8d75_12 e false = false :=
  support_iff check_98ce71ba8d75_12 e
example : tests check_98ce71ba8d75_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
