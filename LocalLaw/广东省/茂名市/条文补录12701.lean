import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第四十三条（节选）　本条例所称荔枝农业文化遗产核心保护区，是指高州根子柏桥、高州泗水滩底、电白霞洞上河和茂南羊角禄段等四个古荔枝种植园。
本法规术语与完整定义的双向比对
-/
def check_d84363101a41_43 : Rule :=
  ⟨"荔枝农业文化遗产核心保护区", "高州根子柏桥、高州泗水滩底、电白霞洞上河和茂南羊角禄段等四个古荔枝种植园"⟩
theorem rule_d84363101a41_43 (e : Review) :
    assess check_d84363101a41_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d84363101a41_43.term = .yes ∧
      ((e.description check_d84363101a41_43.meaning = .yes ∧ e.usage check_d84363101a41_43.term = .no) ∨
       (e.description check_d84363101a41_43.meaning = .no ∧ e.usage check_d84363101a41_43.term = .yes)) :=
  conflict_iff check_d84363101a41_43 e
example : tests check_d84363101a41_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第四十一条（节选）　本条例所称年例，是指粤西地区一项盛大的集祭祀、聚会、游乐为一体的传统民俗文化活动，于2012年被列入广东省第四批省级非物质文化遗产名录。
本法规术语与完整定义的双向比对
-/
def check_e8afcb552413_41 : Rule :=
  ⟨"年例", "粤西地区一项盛大的集祭祀、聚会、游乐为一体的传统民俗文化活动，于2012年被列入广东省第四批省级非物质文化遗产名录"⟩
theorem rule_e8afcb552413_41 (e : Review) :
    assess check_e8afcb552413_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e8afcb552413_41.term = .yes ∧
      ((e.description check_e8afcb552413_41.meaning = .yes ∧ e.usage check_e8afcb552413_41.term = .no) ∨
       (e.description check_e8afcb552413_41.meaning = .no ∧ e.usage check_e8afcb552413_41.term = .yes)) :=
  conflict_iff check_e8afcb552413_41 e
example : tests check_e8afcb552413_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第三十八条（节选）　本条例所称年例，是指粤西地区一项盛大的集祭祀、聚会、游乐为一体的传统民俗文化活动，于2012年被列入广东省第四批省级非物质文化遗产名录。
本法规术语与完整定义的双向比对
-/
def check_c7d9b1925f80_38 : Rule :=
  ⟨"年例", "粤西地区一项盛大的集祭祀、聚会、游乐为一体的传统民俗文化活动，于2012年被列入广东省第四批省级非物质文化遗产名录"⟩
theorem rule_c7d9b1925f80_38 (e : Review) :
    assess check_c7d9b1925f80_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c7d9b1925f80_38.term = .yes ∧
      ((e.description check_c7d9b1925f80_38.meaning = .yes ∧ e.usage check_c7d9b1925f80_38.term = .no) ∨
       (e.description check_c7d9b1925f80_38.meaning = .no ∧ e.usage check_c7d9b1925f80_38.term = .yes)) :=
  conflict_iff check_c7d9b1925f80_38 e
example : tests check_c7d9b1925f80_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
