import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第三条（节选）　本条例所称邢窑，是指创烧于北朝晚期、发展于隋朝、兴盛于唐朝，窑址主要位于内丘县、临城县、信都区、襄都区（古属邢州），创制使用匣钵组合装烧法等陶瓷烧造技术，烧制品以粗白瓷、细白瓷、透影白瓷、化妆白瓷等为主要代表，器型规整简约、胎质坚实细腻、釉色类银类雪、风格朴素淡雅，奠定“南青北白”时代格局，对彩瓷的出现和发展产生深远影响的古代陶瓷文化遗址及其生产业态。
本法规术语与完整定义的双向比对
-/
def check_fe77a4f81f68_3 : Rule :=
  ⟨"邢窑", "创烧于北朝晚期、发展于隋朝、兴盛于唐朝，窑址主要位于内丘县、临城县、信都区、襄都区（古属邢州），创制使用匣钵组合装烧法等陶瓷烧造技术，烧制品以粗白瓷、细白瓷、透影白瓷、化妆白瓷等为主要代表，器型规整简约、胎质坚实细腻、釉色类银类雪、风格朴素淡雅，奠定“南青北白”时代格局，对彩瓷的出现和发展产生深远影响的古代陶瓷文化遗址及其生产业态"⟩
theorem rule_fe77a4f81f68_3 (e : Review) :
    assess check_fe77a4f81f68_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fe77a4f81f68_3.term = .yes ∧
      ((e.description check_fe77a4f81f68_3.meaning = .yes ∧ e.usage check_fe77a4f81f68_3.term = .no) ∨
       (e.description check_fe77a4f81f68_3.meaning = .no ∧ e.usage check_fe77a4f81f68_3.term = .yes)) :=
  conflict_iff check_fe77a4f81f68_3 e
example : tests check_fe77a4f81f68_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
