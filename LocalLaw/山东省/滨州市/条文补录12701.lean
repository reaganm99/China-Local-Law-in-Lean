import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第四十二条（节选）　本条例所称市属开发区，是指滨州经济技术开发区、滨州高新技术产业开发区、滨州北海经济开发区。
本法规术语与完整定义的双向比对
-/
def check_0c9ba6bfcf7f_42 : Rule :=
  ⟨"市属开发区", "滨州经济技术开发区、滨州高新技术产业开发区、滨州北海经济开发区"⟩
theorem rule_0c9ba6bfcf7f_42 (e : Review) :
    assess check_0c9ba6bfcf7f_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0c9ba6bfcf7f_42.term = .yes ∧
      ((e.description check_0c9ba6bfcf7f_42.meaning = .yes ∧ e.usage check_0c9ba6bfcf7f_42.term = .no) ∨
       (e.description check_0c9ba6bfcf7f_42.meaning = .no ∧ e.usage check_0c9ba6bfcf7f_42.term = .yes)) :=
  conflict_iff check_0c9ba6bfcf7f_42 e
example : tests check_0c9ba6bfcf7f_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第三十二条（节选）　本条例所称绿地率，是指建成区各类城市绿地面积与建成区面积的比例。
本法规术语与完整定义的双向比对
-/
def check_2047fc9d98bc_32 : Rule :=
  ⟨"绿地率", "建成区各类城市绿地面积与建成区面积的比例"⟩
theorem rule_2047fc9d98bc_32 (e : Review) :
    assess check_2047fc9d98bc_32 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2047fc9d98bc_32.term = .yes ∧
      ((e.description check_2047fc9d98bc_32.meaning = .yes ∧ e.usage check_2047fc9d98bc_32.term = .no) ∨
       (e.description check_2047fc9d98bc_32.meaning = .no ∧ e.usage check_2047fc9d98bc_32.term = .yes)) :=
  conflict_iff check_2047fc9d98bc_32 e
example : tests check_2047fc9d98bc_32 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
