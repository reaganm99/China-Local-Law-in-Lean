import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第三条（节选）　本条例所称定窑，是指创烧于隋代，宋代位列五大名窑之一，窑址主要位于保定市曲阳县（古属定州）的北镇村、涧磁村、野北村及东燕川村、西燕川村一带，开创覆烧法等烧造技术，采用划花、刻花、印花、剔花等独特装饰手法，以精细白瓷为主要代表的古代陶瓷文化遗址及其生产业态。
本法规术语与完整定义的双向比对
-/
def check_269d24d62c1c_3 : Rule :=
  ⟨"定窑", "创烧于隋代，宋代位列五大名窑之一，窑址主要位于保定市曲阳县（古属定州）的北镇村、涧磁村、野北村及东燕川村、西燕川村一带，开创覆烧法等烧造技术，采用划花、刻花、印花、剔花等独特装饰手法，以精细白瓷为主要代表的古代陶瓷文化遗址及其生产业态"⟩
theorem rule_269d24d62c1c_3 (e : Review) :
    assess check_269d24d62c1c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_269d24d62c1c_3.term = .yes ∧
      ((e.description check_269d24d62c1c_3.meaning = .yes ∧ e.usage check_269d24d62c1c_3.term = .no) ∨
       (e.description check_269d24d62c1c_3.meaning = .no ∧ e.usage check_269d24d62c1c_3.term = .yes)) :=
  conflict_iff check_269d24d62c1c_3 e
example : tests check_269d24d62c1c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《保定市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018407e413b86600
原文节选
第二条（节选）　本条例所称热线，是指由12345电话及配套设置的网站、APP等多渠道共同组成的为民服务平台。
本法规术语与完整定义的双向比对
-/
def check_4ef4e43f5313_2 : Rule :=
  ⟨"热线", "由12345电话及配套设置的网站、APP等多渠道共同组成的为民服务平台"⟩
theorem rule_4ef4e43f5313_2 (e : Review) :
    assess check_4ef4e43f5313_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4ef4e43f5313_2.term = .yes ∧
      ((e.description check_4ef4e43f5313_2.meaning = .yes ∧ e.usage check_4ef4e43f5313_2.term = .no) ∨
       (e.description check_4ef4e43f5313_2.meaning = .no ∧ e.usage check_4ef4e43f5313_2.term = .yes)) :=
  conflict_iff check_4ef4e43f5313_2 e
example : tests check_4ef4e43f5313_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
