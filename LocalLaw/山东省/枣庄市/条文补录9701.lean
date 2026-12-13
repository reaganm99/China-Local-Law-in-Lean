import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第三十一条（节选）　有关部门应当对与市场主体密切相关的重点领域和办件量较大的高频事项，推动跨部门、跨行业、跨层级办理，在政务服务平台设置网上办事入口，实现一口申报、数据共享、协同办理、统一出件。
应为事项正反记录核对
-/
def check_41a42e14d482_31 : Rule :=
  ⟨"有关部门", .duty, "对与市场主体密切相关的重点领域和办件量较大的高频事项，推动跨部门、跨行业、跨层级办理，在政务服务平台设置网上办事入口，实现一口申报、数据共享、协同办理、统一出件"⟩
theorem rule_41a42e14d482_31 (e : Evidence) :
    (review check_41a42e14d482_31 e = present check_41a42e14d482_31.mode ↔ eligible check_41a42e14d482_31 e ∧
      e.confirms check_41a42e14d482_31.conduct = .yes ∧ e.refutes check_41a42e14d482_31.conduct = .no) ∧
    (review check_41a42e14d482_31 e = absent check_41a42e14d482_31.mode ↔ eligible check_41a42e14d482_31 e ∧
      e.confirms check_41a42e14d482_31.conduct = .no ∧ e.refutes check_41a42e14d482_31.conduct = .yes) ∧
    (review check_41a42e14d482_31 e = .conflict ↔ eligible check_41a42e14d482_31 e ∧
      e.confirms check_41a42e14d482_31.conduct = .yes ∧ e.refutes check_41a42e14d482_31.conduct = .yes) :=
  outcomes check_41a42e14d482_31 e
example : tests check_41a42e14d482_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第二十六条（节选）　限高、限宽设施应当有明显标志和夜间反光标识。
应为事项正反记录核对
-/
def check_896bd4a8338d_26 : Rule :=
  ⟨"限高、限宽设施", .duty, "有明显标志和夜间反光标识"⟩
theorem rule_896bd4a8338d_26 (e : Evidence) :
    (review check_896bd4a8338d_26 e = present check_896bd4a8338d_26.mode ↔ eligible check_896bd4a8338d_26 e ∧
      e.confirms check_896bd4a8338d_26.conduct = .yes ∧ e.refutes check_896bd4a8338d_26.conduct = .no) ∧
    (review check_896bd4a8338d_26 e = absent check_896bd4a8338d_26.mode ↔ eligible check_896bd4a8338d_26 e ∧
      e.confirms check_896bd4a8338d_26.conduct = .no ∧ e.refutes check_896bd4a8338d_26.conduct = .yes) ∧
    (review check_896bd4a8338d_26 e = .conflict ↔ eligible check_896bd4a8338d_26 e ∧
      e.confirms check_896bd4a8338d_26.conduct = .yes ∧ e.refutes check_896bd4a8338d_26.conduct = .yes) :=
  outcomes check_896bd4a8338d_26 e
example : tests check_896bd4a8338d_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，适应经济社会发展和全面深化改革的要求，突出枣庄特色，为推进本市经济发展和社会建设提供法治保障。
应为事项正反记录核对
-/
def check_1a1ff0c24bb8_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，适应经济社会发展和全面深化改革的要求，突出枣庄特色，为推进本市经济发展和社会建设提供法治保障"⟩
theorem rule_1a1ff0c24bb8_7 (e : Evidence) :
    (review check_1a1ff0c24bb8_7 e = present check_1a1ff0c24bb8_7.mode ↔ eligible check_1a1ff0c24bb8_7 e ∧
      e.confirms check_1a1ff0c24bb8_7.conduct = .yes ∧ e.refutes check_1a1ff0c24bb8_7.conduct = .no) ∧
    (review check_1a1ff0c24bb8_7 e = absent check_1a1ff0c24bb8_7.mode ↔ eligible check_1a1ff0c24bb8_7 e ∧
      e.confirms check_1a1ff0c24bb8_7.conduct = .no ∧ e.refutes check_1a1ff0c24bb8_7.conduct = .yes) ∧
    (review check_1a1ff0c24bb8_7 e = .conflict ↔ eligible check_1a1ff0c24bb8_7 e ∧
      e.confirms check_1a1ff0c24bb8_7.conduct = .yes ∧ e.refutes check_1a1ff0c24bb8_7.conduct = .yes) :=
  outcomes check_1a1ff0c24bb8_7 e
example : tests check_1a1ff0c24bb8_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第四十六条（节选）　地方性法规被修改的，经省人民代表大会常务委员会批准后，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_1a1ff0c24bb8_46 : Rule :=
  ⟨"地方性法规被修改的，经省人民代表大会常务委员会批准后，", .duty, "公布新的地方性法规文本"⟩
theorem rule_1a1ff0c24bb8_46 (e : Evidence) :
    (review check_1a1ff0c24bb8_46 e = present check_1a1ff0c24bb8_46.mode ↔ eligible check_1a1ff0c24bb8_46 e ∧
      e.confirms check_1a1ff0c24bb8_46.conduct = .yes ∧ e.refutes check_1a1ff0c24bb8_46.conduct = .no) ∧
    (review check_1a1ff0c24bb8_46 e = absent check_1a1ff0c24bb8_46.mode ↔ eligible check_1a1ff0c24bb8_46 e ∧
      e.confirms check_1a1ff0c24bb8_46.conduct = .no ∧ e.refutes check_1a1ff0c24bb8_46.conduct = .yes) ∧
    (review check_1a1ff0c24bb8_46 e = .conflict ↔ eligible check_1a1ff0c24bb8_46 e ∧
      e.confirms check_1a1ff0c24bb8_46.conduct = .yes ∧ e.refutes check_1a1ff0c24bb8_46.conduct = .yes) :=
  outcomes check_1a1ff0c24bb8_46 e
example : tests check_1a1ff0c24bb8_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第十四条（节选）　在大运河物质文化遗产保护范围和建设控制地带内进行工程建设的，应当遵守《中华人民共和国文物保护法》和有关法律法规的规定。
应为事项正反记录核对
-/
def check_fbddfb168f8a_14 : Rule :=
  ⟨"在大运河物质文化遗产保护范围和建设控制地带内进行工程建设的，", .duty, "遵守《中华人民共和国文物保护法》和有关法律法规的规定"⟩
theorem rule_fbddfb168f8a_14 (e : Evidence) :
    (review check_fbddfb168f8a_14 e = present check_fbddfb168f8a_14.mode ↔ eligible check_fbddfb168f8a_14 e ∧
      e.confirms check_fbddfb168f8a_14.conduct = .yes ∧ e.refutes check_fbddfb168f8a_14.conduct = .no) ∧
    (review check_fbddfb168f8a_14 e = absent check_fbddfb168f8a_14.mode ↔ eligible check_fbddfb168f8a_14 e ∧
      e.confirms check_fbddfb168f8a_14.conduct = .no ∧ e.refutes check_fbddfb168f8a_14.conduct = .yes) ∧
    (review check_fbddfb168f8a_14 e = .conflict ↔ eligible check_fbddfb168f8a_14 e ∧
      e.confirms check_fbddfb168f8a_14.conduct = .yes ∧ e.refutes check_fbddfb168f8a_14.conduct = .yes) :=
  outcomes check_fbddfb168f8a_14 e
example : tests check_fbddfb168f8a_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第十三条（节选）　环城绿道建设应当利用和依托现有设施，与村庄整治、农林水利工程、生态环境修复治理工程、园林绿化工程等相结合，避免对自然生态环境和历史人文资源造成破坏。
应为事项正反记录核对
-/
def check_dfeeb3f234f6_13 : Rule :=
  ⟨"环城绿道建设", .duty, "利用和依托现有设施，与村庄整治、农林水利工程、生态环境修复治理工程、园林绿化工程等相结合，避免对自然生态环境和历史人文资源造成破坏"⟩
theorem rule_dfeeb3f234f6_13 (e : Evidence) :
    (review check_dfeeb3f234f6_13 e = present check_dfeeb3f234f6_13.mode ↔ eligible check_dfeeb3f234f6_13 e ∧
      e.confirms check_dfeeb3f234f6_13.conduct = .yes ∧ e.refutes check_dfeeb3f234f6_13.conduct = .no) ∧
    (review check_dfeeb3f234f6_13 e = absent check_dfeeb3f234f6_13.mode ↔ eligible check_dfeeb3f234f6_13 e ∧
      e.confirms check_dfeeb3f234f6_13.conduct = .no ∧ e.refutes check_dfeeb3f234f6_13.conduct = .yes) ∧
    (review check_dfeeb3f234f6_13 e = .conflict ↔ eligible check_dfeeb3f234f6_13 e ∧
      e.confirms check_dfeeb3f234f6_13.conduct = .yes ∧ e.refutes check_dfeeb3f234f6_13.conduct = .yes) :=
  outcomes check_dfeeb3f234f6_13 e
example : tests check_dfeeb3f234f6_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第二十一条（节选）　电梯使用单位无法确定的，由电梯所在地镇人民政府、街道办事处协调确定，特种设备安全监督管理部门应当给予指导。
应为事项正反记录核对
-/
def check_89b9dfa76827_21 : Rule :=
  ⟨"电梯使用单位无法确定的，由电梯所在地镇人民政府、街道办事处协调确定，特种设备安全监督管理部门", .duty, "给予指导"⟩
theorem rule_89b9dfa76827_21 (e : Evidence) :
    (review check_89b9dfa76827_21 e = present check_89b9dfa76827_21.mode ↔ eligible check_89b9dfa76827_21 e ∧
      e.confirms check_89b9dfa76827_21.conduct = .yes ∧ e.refutes check_89b9dfa76827_21.conduct = .no) ∧
    (review check_89b9dfa76827_21 e = absent check_89b9dfa76827_21.mode ↔ eligible check_89b9dfa76827_21 e ∧
      e.confirms check_89b9dfa76827_21.conduct = .no ∧ e.refutes check_89b9dfa76827_21.conduct = .yes) ∧
    (review check_89b9dfa76827_21 e = .conflict ↔ eligible check_89b9dfa76827_21 e ∧
      e.confirms check_89b9dfa76827_21.conduct = .yes ∧ e.refutes check_89b9dfa76827_21.conduct = .yes) :=
  outcomes check_89b9dfa76827_21 e
example : tests check_89b9dfa76827_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
